#!/bin/bash
set -e

# Default configurations
EMULATOR_AVD="Pixel_9_API_36"
ENABLE_VIDEO=true
ENABLE_LOGS=true
ENABLE_SNAPSHOTS=true
ENABLE_UI_DUMP=true
ENABLE_LOG_VALIDATION=true
HOOKS_FILE="scripts/ai_e2e_hooks.sh"
CONFIG_FILE="scripts/ai_e2e_config.env"
RESULTS_DIR="test_results"

# Load project configuration if it exists
if [ -f "$CONFIG_FILE" ]; then
    echo "--> Loading project configuration from $CONFIG_FILE"
    source "$CONFIG_FILE"
fi

# Parse arguments (override config)
while getopts "e:" opt; do
  case $opt in
    e) EMULATOR_AVD="$OPTARG" ;;
    \?) echo "Invalid option -$OPTARG" >&2; exit 1 ;;
  esac
done

export ANDROID_DEVICE_UDID=""
export E2E_TIMESTAMP=$(date +"%H%M%S")

# Source hooks file if it exists
if [ -f "$HOOKS_FILE" ]; then
    echo "--> Loading project hooks from $HOOKS_FILE"
    source "$HOOKS_FILE"
fi

# Wrapper to execute hook if defined, else default
execute_phase() {
    local phase=$1
    if type "hook_${phase}" &>/dev/null; then
        echo "--> [HOOK OVERRIDE] Executing custom hook_${phase}..."
        "hook_${phase}"
    else
        echo "--> [DEFAULT] Executing default_${phase}..."
        "default_${phase}"
    fi
}

# --- DEFAULT IMPLEMENTATIONS ---

default_start_emulator() {
    local dev_id=$(adb devices | grep -v "List of devices attached" | grep "device$" | head -n 1 | awk '{print $1}')
    if [ -z "$dev_id" ]; then
        echo "No active device found. Starting emulator '$EMULATOR_AVD' in FOREGROUND..."
        emulator -avd "$EMULATOR_AVD" -no-snapshot-load -no-audio &
        
        echo "Waiting for device to connect..."
        adb wait-for-device
        
        echo "Waiting for device to finish booting..."
        while [ "$(adb shell getprop sys.boot_completed | tr -d '\r')" != "1" ]; do
            sleep 5
        done
        
        dev_id=$(adb devices | grep -v "List of devices attached" | grep "device$" | head -n 1 | awk '{print $1}')
        echo "Emulator started: $dev_id"
    else
        echo "Found active device: $dev_id"
    fi
    export ANDROID_DEVICE_UDID="$dev_id"
}

default_start_recording() {
    local dev_id="$ANDROID_DEVICE_UDID"
    mkdir -p "$RESULTS_DIR"
    
    if [ "$ENABLE_LOGS" = true ]; then
        echo "Clearing logcat and capturing..."
        adb -s "$dev_id" logcat -c
        adb -s "$dev_id" logcat > "/tmp/e2e_logcat_output_$E2E_TIMESTAMP.txt" &
        export LOG_PID=$!
    fi

    if [ "$ENABLE_VIDEO" = true ]; then
        echo "Starting background video recording..."
        adb -s "$dev_id" shell screenrecord /sdcard/e2e_test.mp4 &
    fi
}

default_run_e2e() {
    if [ -f "scripts/run_e2e_android.sh" ]; then
        echo "Running standard E2E tests via scripts/run_e2e_android.sh..."
        chmod +x scripts/run_e2e_android.sh
        ./scripts/run_e2e_android.sh || { echo "WARNING: Tests failed, continuing to collect artifacts..."; }
    else
        echo "No default E2E script found at scripts/run_e2e_android.sh."
    fi
}

default_capture_artifacts() {
    local dev_id="$ANDROID_DEVICE_UDID"
    
    if [ "$ENABLE_SNAPSHOTS" = true ]; then
        echo "Capturing final snapshot..."
        adb -s "$dev_id" shell screencap -p /sdcard/snapshot.png
        adb -s "$dev_id" pull /sdcard/snapshot.png "$RESULTS_DIR/snapshot_$E2E_TIMESTAMP.png"
        adb -s "$dev_id" shell rm /sdcard/snapshot.png || true
    fi

    if [ "$ENABLE_UI_DUMP" = true ]; then
        echo "Capturing UI dump..."
        adb -s "$dev_id" shell uiautomator dump /sdcard/window_dump.xml
        adb -s "$dev_id" pull /sdcard/window_dump.xml "$RESULTS_DIR/current_dump_$E2E_TIMESTAMP.xml"
        adb -s "$dev_id" shell rm /sdcard/window_dump.xml || true
    fi
}

default_stop_recording() {
    local dev_id="$ANDROID_DEVICE_UDID"
    
    if [ "$ENABLE_VIDEO" = true ]; then
        echo "Stopping video recording..."
        adb -s "$dev_id" shell pkill -2 screenrecord || true
        sleep 3
        adb -s "$dev_id" pull /sdcard/e2e_test.mp4 "$RESULTS_DIR/e2e_test_evidence_$E2E_TIMESTAMP.mp4"
        adb -s "$dev_id" shell rm /sdcard/e2e_test.mp4 || true
    fi

    if [ "$ENABLE_LOGS" = true ] && [ -n "$LOG_PID" ]; then
        echo "Stopping logcat capture..."
        kill $LOG_PID || true
        mv "/tmp/e2e_logcat_output_$E2E_TIMESTAMP.txt" "$RESULTS_DIR/logcat_output_$E2E_TIMESTAMP.txt"
    fi
}

default_validate_logs() {
    if [ "$ENABLE_LOG_VALIDATION" = true ] && [ -f "$RESULTS_DIR/logcat_output_$E2E_TIMESTAMP.txt" ]; then
        echo "Validating logs for exceptions..."
        if grep -i "Exception\|Error" "$RESULTS_DIR/logcat_output_$E2E_TIMESTAMP.txt" > "$RESULTS_DIR/logcat_errors_$E2E_TIMESTAMP.txt"; then
            echo "WARNING: Found exceptions/errors in logcat. Check $RESULTS_DIR/logcat_errors_$E2E_TIMESTAMP.txt"
        else
            echo "SUCCESS: No obvious exceptions found in logcat."
            rm "$RESULTS_DIR/logcat_errors_$E2E_TIMESTAMP.txt"
        fi
    fi
}

# --- LIFECYCLE EXECUTION ---
echo "=== Starting AI Foreground Android E2E Testing (Hookable) ==="
execute_phase "start_emulator"
execute_phase "start_recording"
execute_phase "run_e2e"
execute_phase "capture_artifacts"
execute_phase "stop_recording"
execute_phase "validate_logs"
echo "=== Foreground E2E Testing Complete. Check $RESULTS_DIR/ ==="

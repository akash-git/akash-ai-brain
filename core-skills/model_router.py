#!/usr/bin/env python3
import json
import re
import argparse
import os
import sys

STATE_PATH = "/apps/Akash-brain/cache/router_state.json"

def load_state():
    if os.path.exists(STATE_PATH):
        try:
            with open(STATE_PATH, 'r') as f:
                return json.load(f)
        except:
            pass
    return {"last_model": "Basic", "success_rate": 1.0, "quota_hit": False, "total_tasks": 0}

def save_state(state):
    os.makedirs(os.path.dirname(STATE_PATH), exist_ok=True)
    with open(STATE_PATH, 'w') as f:
        json.dump(state, f, indent=2)

def parse_plan(plan_path):
    if not os.path.exists(plan_path):
        print(f"Error: Plan not found at {plan_path}")
        return []
    
    with open(plan_path, 'r') as f:
        content = f.read()
    
    # Match patterns like [Expert], [Advanced], [Basic] or old [L1-3]
    raw_tasks = re.findall(r'\[(Expert|Advanced|Basic|L[1-3]|.*-L[1-3])\]\s*(.*)', content)
    
    # Map L1-3 to usage-based names
    mapping = {"L3": "Expert", "L2": "Advanced", "L1": "Basic"}
    tasks = []
    for tier, desc in raw_tasks:
        mapped_tier = mapping.get(tier, tier)
        tasks.append((mapped_tier, desc))
    return tasks

def load_config():
    config_path = "/apps/Akash-brain/config/router.json"
    config = {"tiers": {}}
    
    # 1. Load from file
    if os.path.exists(config_path):
        try:
            with open(config_path, 'r') as f:
                config = json.load(f)
        except:
            pass
    
    # 2. Environment overrides (Highest priority)
    env_skip_router = os.getenv("ANTIGRAVITY_SKIP_ROUTER")
    if env_skip_router is not None:
        config["skip_router"] = env_skip_router.lower() == "true"
    elif "skip_router" not in config:
        config["skip_router"] = False

    env_skip_local = os.getenv("ANTIGRAVITY_SKIP_LOCAL")
    if env_skip_local is not None:
        config["skip_local"] = env_skip_local.lower() == "true"
    elif "skip_local" not in config:
        config["skip_local"] = False
        
    return config

def route_task(tier, description, quota_limit, skip_router=False, skip_local=False):
    config = load_config()
    
    # Use provided overrides OR config/env defaults
    do_skip_router = skip_router or config.get("skip_router", False)
    do_skip_local = skip_local or config.get("skip_local", False)

    if do_skip_router:
        tier_info = config.get("tiers", {}).get(tier, {})
        model_name = tier_info.get("cloud", "unknown")
        return tier, model_name, "Skipped Router"

    state = load_state()
    actual_tier = tier
    status = "Direct"

    # 1. Determine if we can use cloud
    is_cloud = do_skip_local or not (state['quota_hit'] or quota_limit < 10)
    
    # 2. Performance-Aware Fallback (e.g. Expert -> Advanced)
    if tier == "Expert" and state['success_rate'] < 0.5:
        actual_tier = "Advanced"
        status = "Fallback (Low Accuracy)"
    
    # 3. If cloud is restricted, use local model for the (possibly fallen back) tier
    if not is_cloud:
        status = "Local Mode" if status == "Direct" else f"{status} + Local"
    
    # 4. Fetch model name from config
    tier_info = config.get("tiers", {}).get(actual_tier, {})
    model_name = tier_info.get("cloud" if is_cloud else "local", "unknown")
    
    # Record usage
    state['last_model'] = f"{actual_tier} ({'Cloud' if is_cloud else 'Local'})"
    state['total_tasks'] += 1
    save_state(state)
    
    return actual_tier, model_name, status

def run_mcp_server():
    """Minimal MCP server implementation for JSON-RPC over stdio."""
    while True:
        try:
            line = sys.stdin.readline()
            if not line:
                break
            
            request = json.loads(line)
            req_id = request.get("id")
            method = request.get("method")
            
            if method == "initialize":
                response = {
                    "jsonrpc": "2.0",
                    "id": req_id,
                    "result": {
                        "protocolVersion": "2024-11-05",
                        "capabilities": {
                            "tools": {}
                        },
                        "serverInfo": {
                            "name": "antigravity-local-bridge",
                            "version": "1.0.0"
                        }
                    }
                }
            elif method == "notifications/initialized":
                continue # No response needed
            elif method == "tools/list":
                response = {
                    "jsonrpc": "2.0",
                    "id": req_id,
                    "result": {
                        "tools": [
                            {
                                "name": "route_plan",
                                "description": "Parse an implementation plan and route tasks to model tiers",
                                "inputSchema": {
                                    "type": "object",
                                    "properties": {
                                        "plan_path": {
                                            "type": "string",
                                            "description": "Path to the implementation plan markdown file"
                                        },
                                        "quota_limit": {
                                            "type": "integer",
                                            "description": "Quota threshold for fallback"
                                        },
                                        "skip_router": {
                                            "type": "boolean",
                                            "description": "Bypass routing logic and use cloud tier"
                                        },
                                        "skip_local": {
                                            "type": "boolean",
                                            "description": "Force cloud model regardless of quota"
                                        }
                                    },
                                    "required": ["plan_path"]
                                }
                            },
                            {
                                "name": "get_router_stats",
                                "description": "Get current model routing statistics and last model usage",
                                "inputSchema": {
                                    "type": "object",
                                    "properties": {}
                                }
                            }
                        ]
                    }
                }
            elif method == "tools/call":
                params = request.get("params", {})
                tool_name = params.get("name")
                tool_args = params.get("arguments", {})
                
                if tool_name == "route_plan":
                    plan_path = tool_args.get("plan_path")
                    quota_limit = tool_args.get("quota_limit", 80)
                    tasks = parse_plan(plan_path)
                    
                    if not tasks:
                        content = "No tasks found or plan not found."
                    else:
                        skip_router = tool_args.get("skip_router")
                        skip_local = tool_args.get("skip_local")
                        routed_results = []
                        for t, d in tasks:
                            actual, model, status = route_task(t, d, quota_limit, skip_router, skip_local)
                            routed_results.append(f"- [{t}] -> {actual} ({model}) [{status}]: {d[:50]}...")
                        content = f"Routed {len(tasks)} tasks:\n" + "\n".join(routed_results)
                    
                    response = {
                        "jsonrpc": "2.0",
                        "id": req_id,
                        "result": {
                            "content": [{"type": "text", "text": content}]
                        }
                    }
                elif tool_name == "get_router_stats":
                    state = load_state()
                    content = f"### Router Statistics\n- **Last Model**: {state['last_model']}\n- **Success Rate**: {state['success_rate']*100}%\n- **Quota Hit**: {state['quota_hit']}\n- **Total Tasks Routed**: {state['total_tasks']}"
                    response = {
                        "jsonrpc": "2.0",
                        "id": req_id,
                        "result": {
                            "content": [{"type": "text", "text": content}]
                        }
                    }
                else:
                    response = {
                        "jsonrpc": "2.0",
                        "id": req_id,
                        "error": {"code": -32601, "message": "Method not found"}
                    }
            else:
                response = {
                    "jsonrpc": "2.0",
                    "id": req_id,
                    "error": {"code": -32601, "message": "Method not found"}
                }
            
            sys.stdout.write(json.dumps(response) + "\n")
            sys.stdout.flush()
        except Exception as e:
            # sys.stderr.write(f"Error: {e}\n")
            break

def main():
    # If no arguments and stdin is not a TTY, assume MCP mode
    if len(sys.argv) == 1 and not sys.stdin.isatty():
        run_mcp_server()
        return

    parser = argparse.ArgumentParser(description="Antigravity Model Router")
    parser.add_argument("--plan", help="Path to the implementation plan markdown file")
    parser.add_argument("--quota-limit", type=int, default=80, help="Cloud quota threshold for fallback (percent)")
    parser.add_argument("--skip-router", action="store_true", help="Bypass routing logic")
    parser.add_argument("--skip-local", action="store_true", help="Skip local models and force cloud")
    
    args = parser.parse_args()
    
    if not args.plan:
        print("Antigravity Model Router: No plan provided. Usage: model_router.py --plan <path>")
        return

    tasks = parse_plan(args.plan)
    
    if not tasks:
        print("No tagged tasks found in the plan. Ensure tasks are prefixed with [L1], [L2], or [L3].")
        return

    print(f"🚀 Routing {len(tasks)} tasks from {args.plan}...")
    
    for tier, description in tasks:
        actual, model, status = route_task(tier, description, args.quota_limit, args.skip_router, args.skip_local)
        print(f"  - [{tier}] -> Delegated to {actual} ({model}) [{status}]: {description[:50]}...")

if __name__ == "__main__":
    main()

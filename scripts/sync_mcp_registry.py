import urllib.request
import json
import os

REGISTRY_URLS = [
    "https://raw.githubusercontent.com/punkpeye/mcp-market/main/data.json",
    "https://raw.githubusercontent.com/modelcontextprotocol/servers/main/package.json" # Fallback to check connectivity
]
CACHE_PATH = "/apps/Akash-brain/cache/mcp_registry.json"

def sync():
    for url in REGISTRY_URLS:
        print(f"Attempting to fetch MCP registry from {url}...")
        try:
            with urllib.request.urlopen(url) as response:
                data = json.loads(response.read().decode())
                os.makedirs(os.path.dirname(CACHE_PATH), exist_ok=True)
                with open(CACHE_PATH, 'w') as f:
                    json.dump(data, f, indent=2)
                print(f"✅ Cached registry data to {CACHE_PATH}")
                return
        except Exception as e:
            print(f"⚠️ Failed to sync from {url}: {e}")
    
    print("❌ All registry sync attempts failed. Using local fallback.")
    # Initialize with empty structure if nothing else works
    if not os.path.exists(CACHE_PATH):
        with open(CACHE_PATH, 'w') as f:
            json.dump({"servers": {}}, f)

if __name__ == "__main__":
    sync()

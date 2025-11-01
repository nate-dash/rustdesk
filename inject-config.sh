#!/bin/bash
# Auto-generated configuration injection script

# Server settings
ID_SERVER="10.217.64.214:21116"
RELAY_SERVER="10.217.64.214:21117"
ENCRYPTION_KEY=""
APP_NAME="FreeLantz"

echo "Injecting custom configuration..."

# Create custom default configuration module
mkdir -p src/platform
cat > src/platform/custom_defaults.rs << 'RUSTEOF'
// Auto-generated custom defaults

pub const CUSTOM_ID_SERVER: &str = "10.217.64.214:21116";
pub const CUSTOM_RELAY_SERVER: &str = "10.217.64.214:21117";
pub const CUSTOM_KEY: &str = "";

pub fn apply_defaults() {
    use hbb_common::config::Config;

    // Set custom rendezvous server if not already set
    let current = Config::get_rendezvous_server();
    if current.is_empty() || current == Config::get_rendezvous_servers().join(",") {
        Config::set_option(
            "custom-rendezvous-server".to_owned(),
            CUSTOM_ID_SERVER.to_owned(),
        );
    }

    // Set relay server
    let relay = Config::get_option("relay-server");
    if relay.is_empty() {
        Config::set_option("relay-server".to_owned(), CUSTOM_RELAY_SERVER.to_owned());
    }

    // Set key
    let key = Config::get_option("key");
    if key.is_empty() {
        Config::set_option("key".to_owned(), CUSTOM_KEY.to_owned());
    }
}
RUSTEOF

# Add module to lib.rs or main.rs
if [ -f "src/lib.rs" ]; then
    if ! grep -q "custom_defaults" src/lib.rs; then
        echo "" >> src/lib.rs
        echo "// Custom configuration" >> src/lib.rs
        echo "#[path = \"platform/custom_defaults.rs\"]" >> src/lib.rs
        echo "pub mod custom_defaults;" >> src/lib.rs
    fi
fi

# Inject into main startup
if [ -f "src/main.rs" ]; then
    # Look for fn main() and add our init call
    if ! grep -q "custom_defaults::apply_defaults" src/main.rs; then
        # This is a simple injection - may need adjustment based on actual code structure
        sed -i.bak '/fn main()/a\    #[cfg(not(any(target_os = "android", target_os = "ios")))]\n    crate::custom_defaults::apply_defaults();' src/main.rs
        rm src/main.rs.bak 2>/dev/null || true
    fi
fi

echo "✓ Configuration injected into source code"

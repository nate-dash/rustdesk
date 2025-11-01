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

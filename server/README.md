# Host agent

Initial Rust API scaffold. It intentionally exposes only a basic status endpoint; remote control is not implemented yet.

## Run

Install Rust, then set the host's Tailscale IP and start the service:

```powershell
$env:DSM_REMOTE_BIND="100.x.y.z:8787"
cargo run --manifest-path server/Cargo.toml
```

On Linux:

```sh
DSM_REMOTE_BIND="100.x.y.z:8787" cargo run --manifest-path server/Cargo.toml
```

Replace the example IP with the PC's actual Tailscale IPv4 address. Do not use `0.0.0.0` or forward this port from your router. The status endpoint is currently unauthenticated and must not be exposed beyond a trusted tailnet; authenticated TLS/session setup is a prerequisite for control features.

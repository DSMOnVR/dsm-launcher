use axum::{routing::get, Json, Router};
use serde::Serialize;
use std::{env, net::SocketAddr, process::Command};
use tracing_subscriber::EnvFilter;

const PORT: u16 = 8787;

#[tokio::main]
async fn main() {
    tracing_subscriber::fmt()
        .with_env_filter(
            EnvFilter::try_from_default_env().unwrap_or_else(|_| EnvFilter::new("info")),
        )
        .init();

    // Prefer an explicit address, otherwise discover the Tailscale IPv4 address.
    // Never bind to 0.0.0.0: the host API must stay inside the private tailnet.
    let tailscale_ip = env::var("DSM_REMOTE_BIND_IP").unwrap_or_else(|_| {
        let output = Command::new("tailscale")
            .args(["ip", "-4"])
            .output()
            .expect("Tailscale is required. Install and sign in to Tailscale first.");
        if !output.status.success() {
            panic!("Could not read Tailscale IP. Make sure Tailscale is running.");
        }
        String::from_utf8(output.stdout)
            .expect("Tailscale returned a non-UTF8 address")
            .trim()
            .to_string()
    });

    let bind: SocketAddr = format!("{tailscale_ip}:{PORT}")
        .parse()
        .expect("Tailscale returned an invalid IPv4 address");
    let app = Router::new().route("/v1/status", get(status));

    tracing::info!(%bind, "DSM Remote host status endpoint starting");
    let listener = tokio::net::TcpListener::bind(bind)
        .await
        .expect("Could not bind to the Tailscale address");

    axum::serve(listener, app)
        .await
        .expect("Host server failed");
}

async fn status() -> Json<HostStatus> {
    Json(HostStatus {
        name: "DSM Remote".to_string(),
        version: env!("CARGO_PKG_VERSION").to_string(),
        stage: "host-online".to_string(),
        remote_control_ready: false,
    })
}

#[derive(Serialize)]
struct HostStatus {
    name: String,
    version: String,
    stage: String,
    remote_control_ready: bool,
}

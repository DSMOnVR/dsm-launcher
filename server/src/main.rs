use axum::{routing::get, Json, Router};
use std::{env, net::SocketAddr};
use tracing_subscriber::EnvFilter;

#[tokio::main]
async fn main() {
    tracing_subscriber::fmt()
        .with_env_filter(
            EnvFilter::try_from_default_env().unwrap_or_else(|_| EnvFilter::new("info")),
        )
        .init();

    // Deliberately require an explicit bind address. Set this to the host's
    // Tailscale interface IP; do not use 0.0.0.0 on an internet-facing machine.
    let bind: SocketAddr = env::var("DSM_REMOTE_BIND")
        .expect("Set DSM_REMOTE_BIND to this computer's Tailscale IP and port (example: 100.x.y.z:8787)")
        .parse()
        .expect("DSM_REMOTE_BIND must be a valid socket address");

    let app = Router::new().route("/v1/status", get(status));
    tracing::info!(%bind, "DSM Remote host scaffold starting; API is not authenticated yet");
    let listener = tokio::net::TcpListener::bind(bind)
        .await
        .expect("Could not bind DSM_REMOTE_BIND");

    axum::serve(listener, app)
        .await
        .expect("Host server failed");
}

async fn status() -> Json<Status> {
    Json(Status {
        name: "DSM Remote".to_string(),
        version: env!("CARGO_PKG_VERSION").to_string(),
        stage: "scaffold".to_string(),
        remote_control_ready: false,
    })
}

#[derive(serde::Serialize)]
struct Status {
    name: String,
    version: String,
    stage: String,
    remote_control_ready: bool,
}

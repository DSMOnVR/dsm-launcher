# Architecture

## Topology

```
iOS / Android DSM Remote ─┐
                         ├── Tailscale tailnet ── DSM Remote host agent (Windows/Linux)
Desktop DSM Remote ──────┘
```

There is no public rendezvous service or relay in this deployment. Each device joins the same tailnet. Clients address a host by its Tailscale IPv4 address or MagicDNS name.

## Components

- **Host agent (Rust):** runs on the computer being controlled. Future modules: pairing/authentication, screen capture, input dispatch, clipboard, and file transfer.
- **Desktop client (Tauri + React):** discovers/configures hosts and displays remote sessions.
- **Mobile client (Flutter):** iOS and Android UI, touch controls, and a configurable modifier-key toolbar.
- **Network:** Tailscale handles private routing. App-level authentication remains mandatory.

## Security boundaries

1. Bind the host listener only to its Tailscale interface/address. Do not bind to a public interface.
2. Restrict access with Tailscale ACLs/grants and device approval.
3. Add app-level pairing and authenticated, encrypted sessions before implementing remote input or file transfer.
4. Do not put Tailscale auth keys in the app, source tree, or CI.
5. Screen capture and input control must be user-authorized and respect OS permission prompts.

## Implementation phases

1. Repository scaffold and host health endpoint.
2. Secure pairing and authenticated session protocol.
3. Windows/Linux screen capture and input backends.
4. Flutter iOS/Android and Tauri desktop connection flows.
5. WebRTC screen/audio transport, clipboard, and file transfer.
6. Release packaging and platform-specific signing.

## Platform constraints

iOS apps cannot take arbitrary control of the entire iPhone UI. DSM Remote on iOS is a client for controlling authorized PCs and can only expose phone-side features permitted by iOS. Android phone-as-host support requires explicit user-granted accessibility and MediaProjection permissions.

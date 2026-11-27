# DSM Remote

Cross-platform remote access for devices you own or are authorized to administer.

## Selected design

- **Name:** DSM Remote
- **Clients:** Windows, Linux, iOS, and Android
- **Network:** Tailscale (private tailnet; no public relay or inbound port forwarding)
- **Host model:** a small agent runs on each computer you want to control
- **Mobile networking:** install and sign in to the official Tailscale app on the phone, then connect DSM Remote to the host's Tailscale IP or MagicDNS name

## Repository layout

- `server/` — Rust host-side service/API scaffold
- `desktop/` — desktop client scaffold (Tauri + React)
- `mobile/` — Flutter client scaffold for iOS and Android
- `.github/workflows/` — CI build checks

## Current status

This is the initial implementation scaffold. It establishes the project layout and secure-networking assumptions; it is **not yet a complete remote desktop product**. Screen capture, input injection, pairing, and live streaming must be implemented and tested per operating system.

## Network setup

1. Install Tailscale on each PC and phone and sign in to the same tailnet.
2. On each PC, run the DSM Remote host service and bind it to the PC's Tailscale interface/address.
3. In the mobile or desktop client, enter the host's Tailscale IP or MagicDNS name.
4. Do not expose the service to the public internet or configure router port forwarding.

Tailscale provides private connectivity; DSM Remote must still authenticate and authorize every control session. Do not treat possession of a tailnet address as application-level authorization.

## Security

- Use a unique pairing secret and short-lived session credentials.
- Restrict the host listener to the Tailscale interface.
- Keep OS-level permission prompts enabled for screen recording and input control.
- Never commit private keys, pairing secrets, Apple certificates, provisioning profiles, or Tailscale auth keys.
- Prefer Tailscale device approval and ACL/grant policies to limit which devices can reach host ports.

## Platform limitations

- Windows/Linux hosts can provide full control subject to OS permissions and desktop-session constraints.
- Android control requires Android's explicit accessibility/screen-capture permissions and user-granted consent.
- iOS does not permit a third-party app to freely control the entire iPhone UI remotely. DSM Remote can support permitted features (such as viewing/sharing within Apple's APIs), but cannot bypass iOS restrictions.

## Development

See [docs/architecture.md](docs/architecture.md).
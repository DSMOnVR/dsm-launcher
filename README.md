# DSM Remote

Private remote access between your Windows PC and **iPhone**, using your Tailscale network.

## Supported devices

- **Windows PC:** host you can connect to from iPhone, and desktop client.
- **iPhone:** connect to and control an authorized PC; optionally share the iPhone screen to a PC using Apple's supported screen-broadcast APIs.
- **Android:** not part of this project.

## Network

Install and sign in to the official Tailscale app on the iPhone and install Tailscale on the PC. Both devices must be signed in to the same tailnet. Use the PC's Tailscale IPv4 address or MagicDNS name.

DSM Remote will not use a public relay or require router port forwarding. Tailscale provides private routing, but DSM Remote still needs its own authenticated pairing and session authorization.

## Current implementation status

The repository currently contains an early UI and a Rust host status endpoint. It is **not yet a complete remote desktop product**: live screen capture, video transport, remote mouse/keyboard input, secure pairing, and file transfer still need implementation and end-to-end testing. A successful app build does not mean remote control is working.

## Important iPhone limitations

iOS does not let third-party apps freely inject touches or control the entire iPhone UI, nor can an app run an unrestricted always-on host service in the background. The supported phone-to-PC direction is the primary control mode. PC-to-iPhone can be implemented as user-started screen sharing/viewing, not unrestricted remote control.

## PC startup

The intended PC host should be installable as a Windows startup task so it launches when you sign in. Do not expose host ports to the public internet.

## Security

- Bind the host listener only to the Tailscale interface.
- Use authenticated pairing and short-lived session credentials before allowing remote input or file transfer.
- Keep OS permission prompts enabled for screen recording and input control.
- Never commit private keys, pairing secrets, Apple signing certificates, provisioning profiles, or Tailscale auth keys.

## Development

See [docs/architecture.md](docs/architecture.md).

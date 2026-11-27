# Architecture

## Topology

```
iPhone DSM Remote ────── Tailscale tailnet ────── Windows DSM Remote host
                                                   │
                                                   └── Windows desktop client
```

Both devices join the same private tailnet. The iPhone connects to the PC by Tailscale IPv4 address or MagicDNS name. No public rendezvous service, relay, or router port forwarding is required.

## Components

- **Windows host agent (Rust):** host API, then Windows screen capture, input dispatch, clipboard, and file transfer.
- **Windows desktop app (Tauri + React):** host status, startup settings, and a desktop-side viewer/client.
- **iPhone app (Flutter):** connects to Windows hosts and provides touch/keyboard controls. A separate ReplayKit broadcast extension can provide user-started iPhone screen sharing to a PC.

## Security boundaries

1. Bind the host listener only to the Tailscale interface/address.
2. Restrict access with Tailscale ACLs/grants and device approval.
3. Require app-level pairing and authenticated, encrypted sessions before remote input or file transfer.
4. Never put Tailscale auth keys in the app, source tree, or CI.
5. Screen capture and input control must be user-authorized and respect OS permission prompts.

## Implementation phases

1. Host health endpoint and iPhone IPA build.
2. Windows startup host installation and authenticated pairing.
3. Windows screen capture and mouse/keyboard input backend.
4. iPhone live viewer and touch/keyboard transport.
5. Optional iPhone ReplayKit screen broadcast to Windows (view-only).
6. Clipboard/file transfer and release packaging.

## iPhone platform constraints

iOS does not permit third-party apps to take arbitrary control of the entire iPhone UI or run an unrestricted always-on background server. iPhone-to-PC remote control is supported; PC-to-iPhone is limited to user-started screen broadcast/viewing and other APIs Apple permits. Android is outside this project's scope.

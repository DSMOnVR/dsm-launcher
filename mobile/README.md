# Mobile client

Planned stack: Flutter, targeting iOS and Android from one codebase.

The mobile client will connect to a PC by its Tailscale IP or MagicDNS name. Install and sign in to the official Tailscale app on the phone first. A custom modifier toolbar (Ctrl, Alt, Shift, Win, Esc, Tab, Fn where supported) is planned.

iOS and Android have different OS-level capabilities. iOS cannot be remotely controlled as an unrestricted host; Android host mode will require explicit accessibility and screen-capture permissions. No remote-control functionality is implemented in this initial scaffold.

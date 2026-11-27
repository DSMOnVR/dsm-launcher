import { useState } from "react";

export default function App() {
  const [address, setAddress] = useState("");
  const [copied, setCopied] = useState(false);

  async function copyAddress() {
    if (!address.trim()) return;
    await navigator.clipboard.writeText(address.trim());
    setCopied(true);
    window.setTimeout(() => setCopied(false), 1600);
  }

  return (
    <main className="shell">
      <aside className="sidebar">
        <div className="brand"><div className="brand-mark">D</div><div><strong>DSM Remote</strong><small>PRIVATE CONNECTION</small></div></div>
        <div className="nav active">⌂ <span>Overview</span></div>
        <div className="nav muted">▣ <span>Devices</span></div>
        <div className="nav muted">⚙ <span>Settings</span></div>
        <div className="sidebar-bottom"><span className="pulse" /> Desktop app preview</div>
      </aside>
      <section className="content">
        <header><div><p className="eyebrow">WINDOWS DESKTOP</p><h1>Remote access, made simple.</h1><p className="sub">Connect your phone to this PC over your private Tailscale network.</p></div><div className="avatar">DSM</div></header>
        <section className="status-card">
          <div className="status-top"><div><span className="status-dot" /> <b>Desktop app installed</b></div><span className="pill">SETUP NEEDED</span></div>
          <h2>Your PC is almost ready</h2>
          <p>DSM Remote's Windows interface is being prepared. The remote screen and keyboard/mouse control features are not active yet.</p>
          <div className="progress"><span /></div><small className="muted-text">Setup stage · Desktop interface</small>
        </section>
        <section className="panel">
          <div className="panel-heading"><div><h3>Connect to a device</h3><p>Enter the Tailscale IP address or MagicDNS name of your host PC.</p></div><span className="lock">⌑ PRIVATE</span></div>
          <label htmlFor="host">HOST ADDRESS</label>
          <div className="input-row"><input id="host" value={address} onChange={e => setAddress(e.target.value)} placeholder="100.x.y.z or my-pc" /><button onClick={copyAddress} disabled={!address.trim()}>{copied ? "Copied" : "Copy"}</button></div>
          <button className="connect" disabled>Connect <span>Coming soon</span></button>
          <p className="hint">Both devices must be signed into the same Tailscale network.</p>
        </section>
        <div className="bottom-grid"><div className="mini-panel"><span className="mini-icon">⌁</span><div><b>Private by design</b><p>Connections are intended to stay inside your tailnet.</p></div></div><div className="mini-panel"><span className="mini-icon">▤</span><div><b>Remote controls</b><p>Screen streaming and input are still under development.</p></div></div></div>
        <footer>DSM REMOTE <span>VERSION 0.1.0 · EARLY DEVELOPMENT</span></footer>
      </section>
    </main>
  );
}
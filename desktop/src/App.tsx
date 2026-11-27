import { useState } from "react";

export default function App() {
  const [address, setAddress] = useState("");
  const [copied, setCopied] = useState(false);

  async function copyAddress() {
    if (!address.trim()) return;
    try {
      await navigator.clipboard.writeText(address.trim());
      setCopied(true);
      window.setTimeout(() => setCopied(false), 1600);
    } catch {
      setCopied(false);
    }
  }

  return (
    <main className="app-shell">
      <aside className="rail">
        <div className="brand-mark">D</div>
        <button className="rail-button selected" title="Overview">⌂</button>
        <button className="rail-button" title="Devices">▣</button>
        <button className="rail-button" title="Activity">⌁</button>
        <div className="rail-spacer" />
        <button className="rail-button" title="Settings">⚙</button>
        <div className="rail-avatar">DSM</div>
      </aside>

      <section className="workspace">
        <header className="topbar">
          <div className="breadcrumbs"><span>DSM Remote</span><i>/</i><b>Overview</b></div>
          <div className="top-actions">
            <span className="privacy-chip"><span className="tiny-lock">◆</span> PRIVATE NETWORK</span>
            <span className="profile-dot">D</span>
          </div>
        </header>

        <div className="page-heading">
          <div>
            <p className="eyebrow">YOUR PERSONAL REMOTE DESKTOP</p>
            <h1>Operations Dashboard</h1>
            <p className="subtitle">Manage your devices and connect securely across your tailnet.</p>
          </div>
          <div className="heading-actions"><span className="build-tag">EARLY ACCESS</span></div>
        </div>

        <div className="status-strip">
          <div className="status-item"><span className="status-light amber" /><span>Remote session</span><b>Not connected</b></div>
          <div className="status-divider" />
          <div className="status-item"><span className="status-light green" /><span>Network</span><b>Private setup</b></div>
          <div className="status-spacer" />
          <span className="status-note">REMOTE CONTROL IN DEVELOPMENT</span>
        </div>

        <div className="dashboard-grid">
          <section className="screen-panel">
            <div className="panel-top">
              <div><span className="panel-kicker">WORKSPACE</span><h2>Remote screen</h2></div>
              <span className="offline-pill"><span className="status-light amber" /> PREVIEW</span>
            </div>
            <div className="screen-stage">
              <div className="screen-toolbar"><span>◉ &nbsp; DSM Remote Viewer</span><span>— &nbsp; □ &nbsp; ×</span></div>
              <div className="screen-content">
                <div className="screen-glow" />
                <div className="monitor-icon"><div className="monitor-display"><span className="monitor-mark">D</span></div><div className="monitor-stand" /></div>
                <h3>Your workspace appears here</h3>
                <p>Connect to a host PC to start a remote session.</p>
                <span className="preview-label">LIVE SCREEN STREAM NOT AVAILABLE YET</span>
              </div>
              <div className="screen-footer"><span>● &nbsp; Waiting for host</span><span>Resolution — &nbsp; FPS —</span></div>
            </div>
            <div className="screen-bottom">
              <div><span className="metric-label">SESSION STATUS</span><b>Ready for setup</b></div>
              <div><span className="metric-label">LATENCY</span><b>— ms</b></div>
              <div><span className="metric-label">QUALITY</span><b>Not available</b></div>
            </div>
          </section>

          <aside className="side-stack">
            <section className="device-card">
              <div className="card-heading"><div><span className="panel-kicker">DEVICE</span><h2>Connect a computer</h2></div><span className="device-symbol">▣</span></div>
              <p className="card-copy">Enter the Tailscale address or MagicDNS name for your host PC.</p>
              <label htmlFor="host">HOST ADDRESS</label>
              <input id="host" value={address} onChange={e => setAddress(e.target.value)} placeholder="100.x.y.z or my-pc" />
              <button className="primary-button" disabled>Connect to device <span>↗</span></button>
              <button className="copy-button" onClick={copyAddress} disabled={!address.trim()}>{copied ? "Address copied" : "Copy address"}</button>
              <div className="card-foot"><span className="status-light amber" /> Connection feature coming soon</div>
            </section>

            <section className="quick-card">
              <div className="card-heading"><div><span className="panel-kicker">CONNECTION</span><h2>Network status</h2></div><span className="network-icon">⌁</span></div>
              <div className="network-row"><span>Connection type</span><b> Tailscale</b></div>
              <div className="network-row"><span>Privacy</span><b className="good">Private</b></div>
              <div className="network-row"><span>Host availability</span><b>Not checked</b></div>
            </section>
          </aside>
        </div>

        <section className="bottom-section">
          <div className="section-title"><div><span className="panel-kicker">TOOLS</span><h2>Remote workspace</h2></div><span className="muted-caption">FEATURES IN DEVELOPMENT</span></div>
          <div className="tool-grid">
            <div className="tool-card"><span className="tool-icon purple">▤</span><div><b>Multiple monitors</b><p>Switch between connected displays.</p></div><span className="coming">SOON</span></div>
            <div className="tool-card"><span className="tool-icon blue">⌨</span><div><b>Keyboard & mouse</b><p>Control your computer remotely.</p></div><span className="coming">SOON</span></div>
            <div className="tool-card"><span className="tool-icon violet">⇄</span><div><b>File transfer</b><p>Move files between your devices.</p></div><span className="coming">SOON</span></div>
          </div>
        </section>
        <footer><span>DSM REMOTE</span><span>VERSION 0.1.0 &nbsp;·&nbsp; PRIVATE BY DESIGN</span></footer>
      </section>
    </main>
  );
}

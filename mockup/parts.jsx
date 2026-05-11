// Shared sketchy primitives for all wireframe screens
// Bottom tab nav, status bar, disclaimer banner, etc.

const Status = ({ time = "9:41" }) => (
  <div className="status">
    <span>{time}</span>
    <span style={{ display: 'flex', gap: 4 }}>
      <span>•••</span><span>◷</span><span>▮▮▮</span>
    </span>
  </div>
);

const Tabs = ({ active = "home" }) => {
  const items = [
    { k: "home", l: "Home", g: "⌂" },
    { k: "chat", l: "Analysis", g: "◌" },
    { k: "hist", l: "History", g: "≡" },
    { k: "edu",  l: "Learn", g: "❀" },
    { k: "me",   l: "Profile", g: "○" },
  ];
  return (
    <div className="tabs">
      {items.map(i => (
        <div key={i.k} className={"tab " + (active === i.k ? "active" : "")}>
          <div className="glyph">{i.g}</div>
          <div>{i.l}</div>
        </div>
      ))}
    </div>
  );
};

const Disclaim = ({ text = "Not a diagnosis · early insights only" }) => (
  <div className="disclaim">{text}</div>
);

const TopBar = ({ title, sub, left = "‹", right }) => (
  <div className="topbar">
    <div className="ico">{left}</div>
    <div>
      <div className="ttl">{title}</div>
      {sub && <div className="sub">{sub}</div>}
    </div>
    <div style={{ flex: 1 }} />
    {right && <div className="ico">{right}</div>}
  </div>
);

// Phone-screen wrapper: header + scroll + tabs in a fixed frame.
const Screen = ({ children, tab, status = true, style }) => (
  <div className="screen" style={style}>
    <div className="wf">
      {status && <Status />}
      {children}
      {tab && <Tabs active={tab} />}
    </div>
  </div>
);

// Caption shown under each artboard
const Cap = ({ tone, note }) => (
  <div className="caption">
    <b>{tone}</b> · {note}
  </div>
);

Object.assign(window, { Status, Tabs, Disclaim, TopBar, Screen, Cap });

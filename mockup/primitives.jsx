// Shared sketchy primitives + screen scaffolding for wireframes

const StatusBar = () => (
  <div className="status">
    <span>9:41</span>
    <span>●●●  ◐  ▮▮▯</span>
  </div>
);

const Tabs = ({ active = 'home' }) => {
  const items = [
    ['home', 'Home', '⌂'],
    ['chat', 'Analysis', '◌'],
    ['hist', 'History', '☷'],
    ['edu',  'Learn',   '✎'],
    ['prof', 'Profile', '☺'],
  ];
  return (
    <div className="tabs">
      {items.map(([k, l, g]) => (
        <div key={k} className={`tab ${active === k ? 'active' : ''}`}>
          <div className="glyph">{g}</div>
          <span>{l}</span>
        </div>
      ))}
    </div>
  );
};

const TopBar = ({ title, sub, leading = '←', trailing }) => (
  <div className="topbar">
    <div className="ico">{leading}</div>
    <div style={{ flex: 1 }}>
      <div className="ttl">{title}</div>
      {sub && (
        <div className="sub row" style={{ gap: 6 }}>
          <span className="dot" /> {sub}
        </div>
      )}
    </div>
    {trailing && <div className="ico">{trailing}</div>}
  </div>
);

const Screen = ({ children, label, sub, w = 320, h = 640 }) => (
  <div style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 8 }}>
    <div className="screen" style={{ width: w, height: h }}>
      <div className="wf">{children}</div>
    </div>
    {label && (
      <div className="caption"><b>{label}</b>{sub ? ` · ${sub}` : ''}</div>
    )}
  </div>
);

const Disclaim = ({ short }) => (
  <div className="disclaim">
    <span>
      {short
        ? 'Not a medical diagnosis — for guidance only.'
        : 'This app does not replace professional medical diagnosis. Seek a clinician for urgent symptoms.'}
    </span>
  </div>
);

const Scribble = ({ h = 80, label = 'illustration', style }) => (
  <div className="scribble" style={{ height: h, ...style }}>
    {label}
  </div>
);

Object.assign(window, { StatusBar, Tabs, TopBar, Screen, Disclaim, Scribble });

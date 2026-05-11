// History — 3 variants. User chose reverse-chrono list, but tone varies.

const HistoryClinical = () => (
  <Screen label="A · Clinical" sub="Dense list · clear data">
    <StatusBar />
    <TopBar title="History" sub="12 sessions" trailing="⌕" />
    <div className="scroll" style={{ gap: 8 }}>
      <div className="row" style={{ gap: 6, flexWrap: 'wrap' }}>
        <div className="pill on">All</div>
        <div className="pill">This month</div>
        <div className="pill">Flagged</div>
      </div>

      {[
        ['Apr 28', 'Burning, upper stomach', 'Gastritis', 65],
        ['Apr 24', 'Bloating after meals', 'IBS-like', 48],
        ['Apr 19', 'Acid reflux at night', 'GERD', 72],
        ['Apr 12', 'Cramping, irregular bowel', 'Functional', 41],
        ['Apr 06', 'Mild nausea, fatigue', 'Inconclusive', 22],
      ].map(([d, s, r, p], i) => (
        <div key={i} className="box" style={{ padding: 10 }}>
          <div className="row" style={{ justifyContent: 'space-between' }}>
            <div className="tiny muted">{d}</div>
            <div className="tiny accent">{p}%</div>
          </div>
          <div style={{ fontSize: 14, marginTop: 2 }}>{r}</div>
          <div className="small muted">{s}</div>
          <div className="bar" style={{ marginTop: 6 }}>
            <i style={{ width: `${p}%` }} />
          </div>
        </div>
      ))}
    </div>
    <Tabs active="hist" />
  </Screen>
);

const HistoryWarm = () => (
  <Screen label="B · Warm" sub="Card stack · friendlier copy">
    <StatusBar />
    <div style={{ padding: '14px 16px 8px' }}>
      <div className="huge">Your check-ins</div>
      <div className="small muted">12 conversations so far</div>
    </div>
    <div className="scroll" style={{ gap: 12 }}>
      {[
        ['2 days ago', 'Mon · Apr 28', 'Gastritis', '65%', 'Upper-stomach burn after meals'],
        ['Last week',  'Thu · Apr 24', 'IBS-like',  '48%', 'Bloating, irregular bowel'],
        ['Last week',  'Sat · Apr 19', 'GERD',      '72%', 'Reflux waking at night'],
      ].map(([w, d, r, p, s], i) => (
        <div key={i} className="box-emph" style={{ padding: 14 }}>
          <div className="row" style={{ justifyContent: 'space-between' }}>
            <div className="tiny muted">{w}</div>
            <div className="tiny muted">{d}</div>
          </div>
          <div className="big" style={{ marginTop: 4 }}>
            {r} <span className="accent">· {p}</span>
          </div>
          <div className="small muted" style={{ marginTop: 2 }}>"{s}"</div>
          <div className="row" style={{ gap: 6, marginTop: 10 }}>
            <div className="chip">Open →</div>
            <div className="chip">Re-run</div>
          </div>
        </div>
      ))}
    </div>
    <Tabs active="hist" />
  </Screen>
);

const HistoryPlayful = () => (
  <Screen label="C · Playful" sub="Timeline · grouped · doodly">
    <StatusBar />
    <TopBar title="History" sub="streak: 3 wks" trailing="⌕" />
    <div className="scroll" style={{ gap: 8 }}>
      <div className="lbl">This week</div>
      {[
        ['Mon', 'Gastritis', '65%', '🔥'],
        ['Wed', 'Mild', '22%', '🌿'],
      ].map(([d, r, p, e], i) => (
        <div key={i} className="row" style={{ alignItems: 'stretch', gap: 10 }}>
          <div className="tiny muted" style={{ width: 28, paddingTop: 10 }}>{d}</div>
          <div
            style={{
              width: 0, borderLeft: '1.5px dashed var(--ink-soft)',
              position: 'relative', flexShrink: 0,
            }}
          >
            <div
              style={{
                position: 'absolute', left: -5, top: 12,
                width: 9, height: 9, borderRadius: '50%',
                background: 'var(--accent)',
              }}
            />
          </div>
          <div className="box" style={{ padding: 10, flex: 1 }}>
            <div className="row" style={{ justifyContent: 'space-between' }}>
              <div style={{ fontSize: 14 }}>{e} {r}</div>
              <div className="tiny accent">{p}</div>
            </div>
            <div className="tiny muted">tap to expand</div>
          </div>
        </div>
      ))}

      <div className="lbl" style={{ marginTop: 6 }}>Last week</div>
      {[
        ['Sat', 'GERD', '72%', '🔥'],
        ['Tue', 'Functional', '41%', '🌀'],
      ].map(([d, r, p, e], i) => (
        <div key={i} className="row" style={{ alignItems: 'stretch', gap: 10 }}>
          <div className="tiny muted" style={{ width: 28, paddingTop: 10 }}>{d}</div>
          <div
            style={{
              width: 0, borderLeft: '1.5px dashed var(--ink-soft)',
              position: 'relative', flexShrink: 0,
            }}
          >
            <div
              style={{
                position: 'absolute', left: -5, top: 12,
                width: 9, height: 9, borderRadius: '50%',
                background: 'var(--paper)', border: '2px solid var(--ink)',
              }}
            />
          </div>
          <div className="box" style={{ padding: 10, flex: 1 }}>
            <div className="row" style={{ justifyContent: 'space-between' }}>
              <div style={{ fontSize: 14 }}>{e} {r}</div>
              <div className="tiny muted">{p}</div>
            </div>
          </div>
        </div>
      ))}
    </div>
    <Tabs active="hist" />
  </Screen>
);

Object.assign(window, { HistoryClinical, HistoryWarm, HistoryPlayful });

// Education — 3 variants

const EduClinical = () => (
  <Screen label="A · Clinical" sub="Categories + list · scannable">
    <StatusBar />
    <TopBar title="Learn" trailing="⌕" />
    <div className="scroll" style={{ gap: 10 }}>
      <div className="row" style={{ gap: 6, flexWrap: 'wrap' }}>
        <div className="pill on">All</div>
        <div className="pill">Gastritis</div>
        <div className="pill">GERD</div>
        <div className="pill">IBS</div>
        <div className="pill">Diarrhea</div>
      </div>

      {[
        ['Understanding gastritis', 'Causes, triggers, what helps.', '4 min'],
        ['When reflux is more than heartburn', 'Spotting GERD early.', '6 min'],
        ['Foods that calm the gut', 'Evidence-backed list.', '3 min'],
        ['Stress & your stomach', 'The gut-brain link.', '5 min'],
      ].map(([t, p, m], i) => (
        <div key={i} className="box" style={{ padding: 12 }}>
          <div className="row" style={{ justifyContent: 'space-between', marginBottom: 4 }}>
            <div className="tiny muted">ARTICLE</div>
            <div className="tiny muted">{m}</div>
          </div>
          <div style={{ fontSize: 15 }}>{t}</div>
          <div className="small muted">{p}</div>
        </div>
      ))}
    </div>
    <Tabs active="edu" />
  </Screen>
);

const EduWarm = () => (
  <Screen label="B · Warm" sub="Featured hero + chips">
    <StatusBar />
    <div style={{ padding: '14px 16px 6px' }}>
      <div className="huge">Learn</div>
      <div className="small muted">bite-size, plain-language</div>
    </div>
    <div className="scroll" style={{ gap: 12 }}>
      <div className="box-emph" style={{ padding: 0, overflow: 'hidden' }}>
        <Scribble h={110} label="hero illustration" style={{ borderRadius: 0, border: 'none', borderBottom: '1.5px solid var(--ink)' }} />
        <div style={{ padding: 14 }}>
          <div className="tiny accent">FEATURED · 5 MIN</div>
          <div className="big" style={{ marginTop: 4 }}>What is gastritis, really?</div>
          <div className="small muted" style={{ marginTop: 4 }}>
            A gentle walk-through of causes, signs, and when to worry.
          </div>
        </div>
      </div>

      <div className="row" style={{ gap: 6, flexWrap: 'wrap' }}>
        <div className="pill accent">Gastritis</div>
        <div className="pill">GERD</div>
        <div className="pill">IBS</div>
        <div className="pill">Diet</div>
      </div>

      {[
        ['Foods that calm', '3 min'],
        ['Stress & your gut', '5 min'],
      ].map(([t, m], i) => (
        <div key={i} className="row" style={{ gap: 10 }}>
          <Scribble h={56} label="img" style={{ width: 64, flexShrink: 0 }} />
          <div style={{ flex: 1 }}>
            <div style={{ fontSize: 14 }}>{t}</div>
            <div className="tiny muted">{m} read</div>
          </div>
        </div>
      ))}
    </div>
    <Tabs active="edu" />
  </Screen>
);

const EduPlayful = () => (
  <Screen label="C · Playful" sub="Topic grid · iconic">
    <StatusBar />
    <TopBar title="Learn" trailing="⌕" />
    <div className="scroll" style={{ gap: 10 }}>
      <div className="lbl">Pick a topic</div>
      <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: 10 }}>
        {[
          ['🔥', 'Gastritis', '4 reads'],
          ['💨', 'GERD', '3 reads'],
          ['🌀', 'IBS', '5 reads'],
          ['💧', 'Diarrhea', '2 reads'],
        ].map(([e, t, m], i) => (
          <div key={i} className="box-emph" style={{ padding: 12, textAlign: 'center' }}>
            <div style={{ fontSize: 28 }}>{e}</div>
            <div style={{ fontSize: 15, marginTop: 4 }}>{t}</div>
            <div className="tiny muted">{m}</div>
          </div>
        ))}
      </div>

      <div className="lbl" style={{ marginTop: 6 }}>Today's pick</div>
      <div className="box" style={{ padding: 12 }}>
        <div className="tiny accent">QUICK READ</div>
        <div style={{ fontSize: 15, marginTop: 2 }}>3 myths about heartburn</div>
        <div className="small muted">2 min</div>
      </div>
    </div>
    <Tabs active="edu" />
  </Screen>
);

Object.assign(window, { EduClinical, EduWarm, EduPlayful });

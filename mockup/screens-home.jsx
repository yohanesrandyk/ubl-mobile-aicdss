// Home screen — 3 variants exploring tone (clinical / warm / playful)

// ── A · Clinical ─────────────────────────────────────────────
const HomeClinical = () => (
  <Screen label="A · Clinical" sub="Single CTA · trust-forward">
    <StatusBar />
    <div className="scroll">
      <div className="row" style={{ justifyContent: 'space-between' }}>
        <div>
          <div className="tiny muted">MONDAY · APR 30</div>
          <div className="greet">Hello, Alex.</div>
          <div className="small muted">How are you feeling today?</div>
        </div>
        <div className="avi">A</div>
      </div>

      <Disclaim short />

      <div className="box-emph" style={{ padding: 16 }}>
        <div className="tiny muted">SYMPTOM ANALYSIS</div>
        <div className="big" style={{ marginTop: 6, marginBottom: 12 }}>
          Describe what you're feeling — get early insights in minutes.
        </div>
        <div className="cta">▶  Start Symptom Analysis</div>
      </div>

      <div className="box-soft" style={{ padding: 12 }}>
        <div className="tiny muted" style={{ marginBottom: 4 }}>LAST RESULT</div>
        <div className="row" style={{ justifyContent: 'space-between' }}>
          <div>
            <div style={{ fontSize: 16 }}>Gastritis · likely</div>
            <div className="small muted">2 days ago · 65%</div>
          </div>
          <div className="pill">View →</div>
        </div>
      </div>

      <div className="tiny muted" style={{ marginTop: 4 }}>HEALTH TIPS</div>
      <div className="box" style={{ padding: 10 }}>
        <div className="small">💧 Drink water before meals, not during.</div>
      </div>
    </div>
    <Tabs active="home" />
  </Screen>
);

// ── B · Warm ─────────────────────────────────────────────────
const HomeWarm = () => (
  <Screen label="B · Warm" sub="Conversational · soft hierarchy">
    <StatusBar />
    <div className="scroll">
      <div className="huge" style={{ marginTop: 8 }}>
        Hi Alex 👋
      </div>
      <div style={{ fontSize: 17 }} className="muted">
        How are you feeling <span className="squiggle accent">today?</span>
      </div>

      <div className="box-emph" style={{ padding: 18, marginTop: 4 }}>
        <Scribble h={70} label="calm illustration" />
        <div className="big" style={{ marginTop: 12 }}>Talk it through</div>
        <div className="small muted" style={{ marginBottom: 14 }}>
          Tell us what's bothering you — no forms, just a chat.
        </div>
        <div className="cta">Start Symptom Analysis →</div>
      </div>

      <div className="row" style={{ gap: 8 }}>
        <div className="box" style={{ padding: 10, flex: 1 }}>
          <div className="tiny muted">LAST</div>
          <div style={{ fontSize: 14 }}>Gastritis</div>
          <div className="tiny accent">2 days ago</div>
        </div>
        <div className="box" style={{ padding: 10, flex: 1 }}>
          <div className="tiny muted">STREAK</div>
          <div style={{ fontSize: 14 }}>3 check-ins</div>
          <div className="tiny muted">this week</div>
        </div>
      </div>

      <div className="lbl" style={{ marginTop: 4 }}>Tips for your gut</div>
      <div className="box" style={{ padding: 10 }}>
        <div className="row">
          <div className="scribble" style={{ width: 36, height: 36 }}>icn</div>
          <div className="small">Eat slowly — chew 20× per bite.</div>
        </div>
      </div>

      <Disclaim short />
    </div>
    <Tabs active="home" />
  </Screen>
);

// ── C · Playful ──────────────────────────────────────────────
const HomePlayful = () => (
  <Screen label="C · Playful" sub="Mascot · big CTA · encouraging">
    <StatusBar />
    <div className="scroll" style={{ gap: 10 }}>
      <div className="row" style={{ justifyContent: 'space-between' }}>
        <div className="tiny muted">good morning ☀</div>
        <div className="row" style={{ gap: 6 }}>
          <div className="pill">🔔</div>
          <div className="avi" style={{ width: 32, height: 32 }}>A</div>
        </div>
      </div>

      <div
        className="box-emph"
        style={{
          padding: 16,
          background: 'var(--accent-soft)',
          borderColor: 'var(--accent)',
          boxShadow: '3px 3px 0 var(--accent)',
        }}
      >
        <div style={{ display: 'flex', justifyContent: 'center', marginBottom: 6 }}>
          <div
            className="scribble"
            style={{ width: 78, height: 78, borderRadius: '50%', borderColor: 'var(--accent)' }}
          >
            mascot
          </div>
        </div>
        <div className="huge" style={{ textAlign: 'center', lineHeight: 1.05 }}>
          How's your<br />tummy today?
        </div>
        <div className="small muted" style={{ textAlign: 'center', margin: '6px 0 14px' }}>
          Tap to start a quick chat ↓
        </div>
        <div className="cta" style={{ borderRadius: 999 }}>● Start Symptom Analysis</div>
      </div>

      <div className="row" style={{ gap: 6, flexWrap: 'wrap' }}>
        <div className="pill">🤢 nausea</div>
        <div className="pill">🔥 heartburn</div>
        <div className="pill">💩 …</div>
        <div className="pill accent">+ more</div>
      </div>

      <div className="box" style={{ padding: 10 }}>
        <div className="row" style={{ justifyContent: 'space-between' }}>
          <div>
            <div className="tiny muted">LAST CHECK-IN</div>
            <div style={{ fontSize: 14 }}>Gastritis · 65%</div>
          </div>
          <div className="tiny muted">2d ago</div>
        </div>
      </div>

      <Disclaim short />
    </div>
    <Tabs active="home" />
  </Screen>
);

Object.assign(window, { HomeClinical, HomeWarm, HomePlayful });

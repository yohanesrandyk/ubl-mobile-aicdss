// Analysis (Chat) — 3 variants on hybrid guided + free-text

// ── A · Clinical (transcript style with structured cards) ────
const ChatClinical = () => (
  <Screen label="A · Clinical" sub="Structured cards · system left, user right">
    <StatusBar />
    <TopBar title="Symptom Analysis" sub="Active session" trailing="⋯" />
    <div className="scroll" style={{ gap: 10, paddingTop: 10 }}>
      <div className="disclaim" style={{ fontSize: 9 }}>
        Not a diagnosis · informational only
      </div>

      <div className="bubble sys">When did the discomfort start?</div>

      <div className="row" style={{ flexWrap: 'wrap', gap: 6 }}>
        <div className="chip">Today</div>
        <div className="chip">2–3 days</div>
        <div className="chip accent">A week+</div>
        <div className="chip">Other…</div>
      </div>

      <div className="bubble usr">About a week ago. Burning in upper stomach.</div>

      <div className="bubble sys">
        Got it. On a 1–10 scale, how intense?
      </div>

      <div
        className="box-soft"
        style={{ padding: 10, alignSelf: 'flex-start', maxWidth: '80%' }}
      >
        <div className="tiny muted">SEVERITY</div>
        <div className="row" style={{ gap: 4, marginTop: 6 }}>
          {[1,2,3,4,5,6,7,8,9,10].map(n => (
            <div
              key={n}
              className="pill"
              style={{
                padding: '2px 6px',
                fontSize: 11,
                background: n === 6 ? 'var(--accent)' : '',
                color: n === 6 ? 'white' : '',
                borderColor: n === 6 ? 'var(--accent)' : '',
              }}
            >{n}</div>
          ))}
        </div>
      </div>

      <div className="bubble typing"><span /><span /><span /></div>
    </div>

    <div style={{ borderTop: '1.5px solid var(--ink)', padding: 10 }}>
      <div className="row" style={{ gap: 6, marginBottom: 8 }}>
        <div className="chip">Yes</div>
        <div className="chip">No</div>
        <div className="chip">Skip</div>
      </div>
      <div className="row" style={{ gap: 6 }}>
        <div className="box" style={{ flex: 1, padding: '8px 12px', fontSize: 13, color: 'var(--ink-faint)' }}>
          Describe your symptoms…
        </div>
        <div className="box accent-fill" style={{ padding: '8px 12px', borderColor: 'var(--accent)' }}>↑</div>
      </div>
    </div>
    <Tabs active="chat" />
  </Screen>
);

// ── B · Warm (doctor-like, full-bleed bubbles, single guided q) ──
const ChatWarm = () => (
  <Screen label="B · Warm" sub="Conversational · big bubbles · guided focus">
    <StatusBar />
    <div className="topbar">
      <div className="avi" style={{ width: 36, height: 36 }}>Dr</div>
      <div style={{ flex: 1 }}>
        <div className="ttl">Symptom Chat</div>
        <div className="sub row" style={{ gap: 6 }}>
          <span className="dot" /> listening…
        </div>
      </div>
      <div className="ico">✕</div>
    </div>

    <div className="scroll" style={{ gap: 14 }}>
      <div className="tiny muted" style={{ textAlign: 'center' }}>— today, 9:41 —</div>

      <div className="bubble sys">
        Hi Alex. Take your time.<br />Where does it hurt?
      </div>

      <div className="bubble usr">Upper stomach, especially after meals.</div>

      <div className="bubble sys">
        Thanks. Anything else with it — like nausea or bloating?
      </div>

      <div className="col" style={{ gap: 6, alignSelf: 'flex-end', alignItems: 'flex-end' }}>
        <div className="tiny muted">QUICK PICK · choose any</div>
        <div className="row" style={{ flexWrap: 'wrap', gap: 6, justifyContent: 'flex-end' }}>
          <div className="chip accent">Nausea</div>
          <div className="chip">Bloating</div>
          <div className="chip">Heartburn</div>
          <div className="chip">None</div>
        </div>
      </div>

      <div className="bubble typing"><span /><span /><span /></div>
    </div>

    <div style={{ borderTop: '1.5px solid var(--ink)', padding: 10 }}>
      <div className="row" style={{ gap: 6 }}>
        <div className="ico">🎤</div>
        <div
          className="box"
          style={{
            flex: 1,
            padding: '10px 14px',
            fontSize: 13,
            color: 'var(--ink-faint)',
            borderRadius: 999,
          }}
        >
          or type your answer…
        </div>
        <div className="ico accent-fill" style={{ borderColor: 'var(--accent)', borderRadius: 999, width: 36, height: 36 }}>↑</div>
      </div>
    </div>
    <Tabs active="chat" />
  </Screen>
);

// ── C · Playful (step-driven, progress bar, body map quick pick) ──
const ChatPlayful = () => (
  <Screen label="C · Playful" sub="Step-by-step · body picker · progress">
    <StatusBar />
    <div className="topbar">
      <div className="ico">←</div>
      <div style={{ flex: 1 }}>
        <div className="ttl">Question 3 of ~6</div>
        <div className="bar" style={{ marginTop: 6, width: '70%' }}>
          <i style={{ width: '50%' }} />
        </div>
      </div>
      <div className="ico">⋯</div>
    </div>

    <div className="scroll" style={{ gap: 12 }}>
      <div className="bubble sys" style={{ alignSelf: 'flex-start', maxWidth: '90%' }}>
        Tap where it hurts most 👇
      </div>

      <div
        className="box"
        style={{
          padding: 12,
          display: 'flex',
          justifyContent: 'center',
          background: 'var(--accent-soft)',
          borderColor: 'var(--accent)',
        }}
      >
        <div style={{ position: 'relative', width: 110, height: 150 }}>
          <Scribble h={150} label="body map" style={{ width: 110, borderColor: 'var(--accent)' }} />
          <div
            style={{
              position: 'absolute', top: 56, left: 38,
              width: 22, height: 22, borderRadius: '50%',
              border: '2px solid var(--accent)',
              background: 'rgba(217,74,42,0.4)',
            }}
          />
        </div>
      </div>

      <div className="row" style={{ gap: 6, flexWrap: 'wrap', justifyContent: 'center' }}>
        <div className="chip accent">Upper</div>
        <div className="chip">Middle</div>
        <div className="chip">Lower</div>
        <div className="chip">All over</div>
      </div>

      <div className="bubble usr" style={{ alignSelf: 'center' }}>or describe →</div>
    </div>

    <div style={{ borderTop: '1.5px solid var(--ink)', padding: 10, display: 'flex', gap: 6 }}>
      <div
        className="box"
        style={{ flex: 1, padding: '10px 14px', fontSize: 13, color: 'var(--ink-faint)' }}
      >
        Type more details…
      </div>
      <div
        className="cta"
        style={{ padding: '10px 16px', fontSize: 14, boxShadow: '2px 2px 0 var(--ink)' }}
      >
        Next →
      </div>
    </div>
    <Tabs active="chat" />
  </Screen>
);

Object.assign(window, { ChatClinical, ChatWarm, ChatPlayful });

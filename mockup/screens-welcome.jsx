// Welcome / Splash — first screen on app open. 3 variants.

// ── A · Clinical (clean, branded, two clear actions) ───────
const WelcomeClinical = () => (
  <Screen label="A · Clinical" sub="Logo · tagline · two CTAs">
    <StatusBar />
    <div className="scroll" style={{ gap: 14, paddingTop: 60, alignItems: 'center' }}>
      <div
        style={{
          width: 64, height: 64, borderRadius: 16,
          border: '2px solid var(--ink)',
          display: 'flex', alignItems: 'center', justifyContent: 'center',
          fontFamily: 'var(--hand)', fontWeight: 700, fontSize: 28,
          background: 'var(--accent-soft)', color: 'var(--accent)',
        }}
      >+</div>

      <div style={{ textAlign: 'center', marginTop: 4 }}>
        <div className="huge">yortech<span className="accent">.</span>ai</div>
        <div className="small muted" style={{ marginTop: 4 }}>
          Conversational support for digestive health
        </div>
      </div>

      <div style={{ flex: 1 }} />

      <div className="col" style={{ alignSelf: 'stretch', gap: 10 }}>
        <div className="cta">Get started</div>
        <div className="cta cta-ghost">I already have an account</div>
      </div>

      <Disclaim short />
    </div>
  </Screen>
);

// ── B · Warm (3-slide intro carousel, current slide 1/3) ───
const WelcomeWarm = () => (
  <Screen label="B · Warm" sub="Onboarding carousel · 1 of 3">
    <StatusBar />
    <div className="scroll" style={{ gap: 16, paddingTop: 24, alignItems: 'center' }}>
      <div className="row" style={{ alignSelf: 'stretch', justifyContent: 'flex-end' }}>
        <span className="tiny muted">Skip</span>
      </div>

      <Scribble h={180} label="illustration · listening doctor" style={{ alignSelf: 'stretch' }} />

      <div style={{ textAlign: 'center', marginTop: 4 }}>
        <div className="huge" style={{ lineHeight: 1.05 }}>
          Talk through<br />your symptoms
        </div>
        <div className="small muted" style={{ marginTop: 8, lineHeight: 1.4 }}>
          Describe how you feel in your<br />own words. We'll guide you.
        </div>
      </div>

      <div className="row" style={{ gap: 6, marginTop: 4 }}>
        <div style={{ width: 18, height: 6, borderRadius: 3, background: 'var(--accent)' }} />
        <div style={{ width: 6, height: 6, borderRadius: 3, background: 'var(--ink-soft)' }} />
        <div style={{ width: 6, height: 6, borderRadius: 3, background: 'var(--ink-soft)' }} />
      </div>

      <div style={{ flex: 1 }} />

      <div className="cta" style={{ alignSelf: 'stretch' }}>Next →</div>
      <div className="small muted">
        Have an account? <span className="accent squiggle">Sign in</span>
      </div>
    </div>
  </Screen>
);

// ── C · Playful (mascot + value props at a glance) ────────
const WelcomePlayful = () => (
  <Screen label="C · Playful" sub="Mascot · value props · single CTA">
    <StatusBar />
    <div className="scroll" style={{ gap: 12, paddingTop: 24, alignItems: 'center' }}>
      <div
        className="scribble"
        style={{
          width: 110, height: 110, borderRadius: '50%',
          borderColor: 'var(--accent)', color: 'var(--accent)',
          fontSize: 11,
        }}
      >mascot</div>

      <div style={{ textAlign: 'center' }}>
        <div className="huge" style={{ lineHeight: 1.05 }}>
          Hey, I'm Gus 🌱
        </div>
        <div className="small muted" style={{ marginTop: 6 }}>
          Your gut-health buddy.
        </div>
      </div>

      <div className="col" style={{ alignSelf: 'stretch', gap: 8, marginTop: 4 }}>
        {[
          ['💬', 'Chat about symptoms'],
          ['📊', 'Track patterns over time'],
          ['📚', 'Learn what helps'],
        ].map(([e, l], i) => (
          <div key={i} className="li" style={{ borderRadius: 999 }}>
            <div style={{ width: 24 }}>{e}</div>
            <div className="l">{l}</div>
          </div>
        ))}
      </div>

      <div style={{ flex: 1 }} />

      <div
        className="cta"
        style={{ alignSelf: 'stretch', borderRadius: 999 }}
      >Let's go →</div>
      <div className="tiny muted">
        Returning? <span className="accent">Sign in</span>
      </div>
      <Disclaim short />
    </div>
  </Screen>
);

Object.assign(window, { WelcomeClinical, WelcomeWarm, WelcomePlayful });

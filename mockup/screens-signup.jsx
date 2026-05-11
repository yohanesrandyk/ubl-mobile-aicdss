// Sign Up — 3 wireframe variants

// ── A · Clinical (single form, all fields visible) ─────────
const SignupClinical = () => (
  <Screen label="A · Clinical" sub="Single form · medical context fields">
    <StatusBar />
    <div className="topbar">
      <div className="ico">←</div>
      <div className="ttl">Create account</div>
    </div>
    <div className="scroll" style={{ gap: 10 }}>
      <div className="small muted">Step 1 of 1 · takes ~1 min</div>

      <div className="tiny muted">FULL NAME</div>
      <div className="box" style={{ padding: '10px 12px', fontSize: 13, color: 'var(--ink-faint)' }}>
        Alex Doe
      </div>

      <div className="tiny muted">EMAIL</div>
      <div className="box" style={{ padding: '10px 12px', fontSize: 13, color: 'var(--ink-faint)' }}>
        alex@example.com
      </div>

      <div className="tiny muted">PASSWORD</div>
      <div className="box" style={{ padding: '10px 12px', fontSize: 13, color: 'var(--ink-faint)' }}>
        ••••••••
      </div>
      <div className="bar"><i style={{ width: '60%' }} /></div>
      <div className="tiny muted">8+ characters · mix of letters &amp; numbers</div>

      <div className="row" style={{ gap: 8, marginTop: 4 }}>
        <div style={{ flex: 1 }}>
          <div className="tiny muted">AGE</div>
          <div className="box" style={{ padding: '10px 12px', fontSize: 13, color: 'var(--ink-faint)' }}>32</div>
        </div>
        <div style={{ flex: 1 }}>
          <div className="tiny muted">SEX</div>
          <div className="box row" style={{ padding: '10px 12px', fontSize: 13, color: 'var(--ink-faint)', justifyContent: 'space-between' }}>
            <span>Female</span><span>▾</span>
          </div>
        </div>
      </div>

      <div className="row" style={{ gap: 6, alignItems: 'flex-start', marginTop: 4 }}>
        <div style={{ width: 14, height: 14, border: '1.4px solid var(--ink)', borderRadius: 3, flexShrink: 0, marginTop: 2 }} />
        <span className="tiny" style={{ lineHeight: 1.4 }}>
          I agree to the <span className="accent">Terms</span> &amp; <span className="accent">Privacy</span>, and understand this app does not replace medical diagnosis.
        </span>
      </div>

      <div className="cta" style={{ marginTop: 6 }}>Create account →</div>
    </div>
  </Screen>
);

// ── B · Warm (multi-step, one question at a time) ─────────
const SignupWarm = () => (
  <Screen label="B · Warm" sub="Step 2 of 4 · one question at a time">
    <StatusBar />
    <div className="topbar">
      <div className="ico">←</div>
      <div style={{ flex: 1 }}>
        <div className="ttl">Almost there</div>
        <div className="bar" style={{ marginTop: 6, width: '70%' }}>
          <i style={{ width: '50%' }} />
        </div>
      </div>
      <div className="tiny muted">2/4</div>
    </div>

    <div className="scroll" style={{ gap: 14, paddingTop: 24 }}>
      <div>
        <div className="tiny accent">A FEW BASICS</div>
        <div className="huge" style={{ marginTop: 4 }}>
          What should we<br />call you?
        </div>
        <div className="small muted" style={{ marginTop: 6 }}>
          Just a first name is fine.
        </div>
      </div>

      <div className="box" style={{ padding: '14px 14px', fontSize: 16, color: 'var(--ink-faint)', marginTop: 6 }}>
        Alex|
      </div>

      <div className="tiny muted" style={{ marginTop: 4 }}>
        ↑ this is private to you · you can change it later
      </div>

      <div style={{ flex: 1 }} />

      <div className="row" style={{ gap: 8 }}>
        <div className="cta cta-ghost" style={{ flex: 1, padding: 12 }}>Skip</div>
        <div className="cta" style={{ flex: 2, padding: 12 }}>Next →</div>
      </div>
    </div>
  </Screen>
);

// ── C · Playful (mascot-led onboarding · name/age/conditions) ───
const SignupPlayful = () => (
  <Screen label="C · Playful" sub="Step 2 of 4 · mascot-guided onboarding">
    <StatusBar />
    <div className="topbar">
      <div className="ico">←</div>
      <div style={{ flex: 1 }}>
        <div className="ttl">Getting to know you</div>
        <div className="bar" style={{ marginTop: 6, width: '70%' }}>
          <i style={{ width: '50%' }} />
        </div>
      </div>
      <div className="tiny muted">2/4</div>
    </div>

    <div className="scroll" style={{ gap: 12, paddingTop: 18, alignItems: 'stretch' }}>
      <div className="row" style={{ gap: 10, alignItems: 'flex-start' }}>
        <div
          className="scribble"
          style={{
            width: 56, height: 56, borderRadius: '50%',
            borderColor: 'var(--accent)', color: 'var(--accent)',
            fontSize: 9, flexShrink: 0,
          }}
        >Gus</div>
        <div className="bubble sys" style={{ marginTop: 4 }}>
          Great, Alex! Quick basics so I can help you better. 🌱
        </div>
      </div>

      <div className="tiny muted" style={{ marginTop: 4 }}>HOW OLD ARE YOU?</div>
      <div className="row" style={{ gap: 6, flexWrap: 'wrap' }}>
        <div className="pill">&lt;18</div>
        <div className="pill">18–24</div>
        <div className="pill accent">25–34</div>
        <div className="pill">35–49</div>
        <div className="pill">50+</div>
      </div>

      <div className="tiny muted" style={{ marginTop: 4 }}>SEX AT BIRTH</div>
      <div className="row" style={{ gap: 6 }}>
        <div className="pill" style={{ flex: 1, textAlign: 'center' }}>Male</div>
        <div className="pill accent" style={{ flex: 1, textAlign: 'center' }}>Female</div>
        <div className="pill" style={{ flex: 1, textAlign: 'center' }}>Prefer not</div>
      </div>

      <div className="tiny muted" style={{ marginTop: 4 }}>HEIGHT / WEIGHT · OPTIONAL</div>
      <div className="row" style={{ gap: 8 }}>
        <div className="box" style={{ flex: 1, padding: '10px 12px', fontSize: 13, color: 'var(--ink-faint)' }}>168 cm</div>
        <div className="box" style={{ flex: 1, padding: '10px 12px', fontSize: 13, color: 'var(--ink-faint)' }}>62 kg</div>
      </div>

      <div style={{ flex: 1 }} />

      <div className="row" style={{ gap: 8 }}>
        <div className="cta cta-ghost" style={{ flex: 1, padding: 12, borderRadius: 999 }}>Skip</div>
        <div className="cta" style={{ flex: 2, padding: 12, borderRadius: 999 }}>Next →</div>
      </div>
    </div>
  </Screen>
);

Object.assign(window, { SignupClinical, SignupWarm, SignupPlayful });

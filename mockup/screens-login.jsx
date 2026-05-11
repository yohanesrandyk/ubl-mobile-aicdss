// Auth — split by user type. Each tone has TWO screens:
//   *New  → first-time entry (sign up + sign in choice)
//   *Returning → re-entry (recognize the user, fast path)

// ─────────────────────────────────────────────────────────
// CLINICAL · NEW user — clear "Create account" / "Sign in"
// ─────────────────────────────────────────────────────────
const AuthClinicalNew = () => (
  <Screen label="A · Clinical · New" sub="First-time · choose path">
    <StatusBar />
    <div className="scroll" style={{ gap: 14, paddingTop: 36 }}>
      <div>
        <div className="huge">Welcome</div>
        <div className="small muted">Conversational support for digestive health.</div>
      </div>

      <Scribble h={120} label="brand mark / illustration" style={{ marginTop: 8 }} />

      <div className="col" style={{ gap: 10, marginTop: 8 }}>
        <div className="cta">Create an account</div>
        <div className="cta cta-ghost">I already have an account</div>
      </div>

      <div className="row" style={{ alignItems: 'center', gap: 8, margin: '4px 0' }}>
        <div style={{ flex: 1, borderTop: '1.5px dashed var(--ink-soft)' }} />
        <span className="tiny muted">OR CONTINUE WITH</span>
        <div style={{ flex: 1, borderTop: '1.5px dashed var(--ink-soft)' }} />
      </div>

      <div className="row" style={{ gap: 8, justifyContent: 'center' }}>
        {['', 'G', '✉'].map((g, i) => (
          <div key={i} className="box" style={{ width: 64, height: 44, borderRadius: 12, display: 'flex', alignItems: 'center', justifyContent: 'center', fontSize: 16 }}>{g}</div>
        ))}
      </div>

      <Disclaim short />
    </div>
  </Screen>
);

// ─────────────────────────────────────────────────────────
// CLINICAL · RETURNING — pre-filled email, password focus
// ─────────────────────────────────────────────────────────
const AuthClinicalReturning = () => (
  <Screen label="A · Clinical · Returning" sub="Pre-filled · 3 unlock methods">
    <StatusBar />
    <div className="topbar">
      <div className="ico">←</div>
      <div className="ttl">Sign in</div>
    </div>
    <div className="scroll" style={{ gap: 12, paddingTop: 18 }}>
      <div className="row" style={{ gap: 12 }}>
        <div className="avi" style={{ width: 44, height: 44 }}>A</div>
        <div>
          <div style={{ fontSize: 15 }}>Welcome back, Alex</div>
          <div className="tiny muted">alex@example.com · <span className="accent">switch</span></div>
        </div>
      </div>

      <div className="tiny muted" style={{ marginTop: 8 }}>UNLOCK METHOD</div>
      <div className="row" style={{ gap: 6 }}>
        <div className="pill on" style={{ flex: 1, textAlign: 'center' }}>Password</div>
        <div className="pill" style={{ flex: 1, textAlign: 'center' }}>PIN</div>
        <div className="pill" style={{ flex: 1, textAlign: 'center' }}>Face ID</div>
      </div>

      <div className="tiny muted" style={{ marginTop: 8 }}>PASSWORD</div>
      <div className="box row" style={{ padding: '10px 12px', fontSize: 13, color: 'var(--ink-faint)', justifyContent: 'space-between' }}>
        <span>••••••••</span>
        <span className="tiny muted">show</span>
      </div>
      <div className="row" style={{ justifyContent: 'space-between' }}>
        <span className="tiny muted">Remember me · ☑</span>
        <span className="tiny accent">Forgot password?</span>
      </div>

      <div className="cta" style={{ marginTop: 4 }}>Sign in →</div>

      <div className="small muted" style={{ textAlign: 'center', marginTop: 8 }}>
        Not you? <span className="accent">Sign in with another account</span>
      </div>
    </div>
  </Screen>
);

// ─────────────────────────────────────────────────────────
// WARM · NEW user — illustration + value prop, social-first
// ─────────────────────────────────────────────────────────
const AuthWarmNew = () => (
  <Screen label="B · Warm · New" sub="Illustration · social-first signup">
    <StatusBar />
    <div className="scroll" style={{ gap: 14, paddingTop: 18, alignItems: 'stretch' }}>
      <Scribble h={150} label="calm illustration" />

      <div style={{ textAlign: 'center', marginTop: 4 }}>
        <div className="huge">Get started</div>
        <div className="small muted" style={{ marginTop: 4 }}>
          A friendlier way to track digestive health.
        </div>
      </div>

      <div className="col" style={{ gap: 10, marginTop: 4 }}>
        <div className="cta cta-ghost"> Sign up with Apple</div>
        <div className="cta cta-ghost">G  Sign up with Google</div>
        <div className="cta">✉  Sign up with email</div>
      </div>

      <div className="small muted" style={{ textAlign: 'center' }}>
        Already a member? <span className="accent squiggle">Sign in</span>
      </div>

      <div className="tiny muted" style={{ textAlign: 'center', lineHeight: 1.4 }}>
        By continuing, you agree to the <span className="accent">Terms</span> &amp; <span className="accent">Privacy</span>.
      </div>
    </div>
  </Screen>
);

// ─────────────────────────────────────────────────────────
// WARM · RETURNING — recognized user · 3 ways to unlock
// ─────────────────────────────────────────────────────────
const AuthWarmReturning = () => (
  <Screen label="B · Warm · Returning" sub="Recognized · 3 ways to unlock">
    <StatusBar />
    <div className="scroll" style={{ gap: 14, paddingTop: 36, alignItems: 'center' }}>
      <div className="avi" style={{ width: 80, height: 80, fontSize: 28 }}>A</div>
      <div style={{ textAlign: 'center' }}>
        <div className="huge">Hi again, Alex 👋</div>
        <div className="small muted" style={{ marginTop: 4 }}>
          How would you like to sign in?
        </div>
      </div>

      <div className="col" style={{ alignSelf: 'stretch', gap: 10, marginTop: 6 }}>
        <div className="li" style={{ padding: '14px 14px', borderRadius: 14 }}>
          <div style={{ width: 28, fontSize: 18 }}>☺</div>
          <div className="l">
            <div style={{ fontSize: 14 }}>Use Face ID</div>
            <div className="tiny muted">fastest</div>
          </div>
          <div className="r accent">›</div>
        </div>
        <div className="li" style={{ padding: '14px 14px', borderRadius: 14 }}>
          <div style={{ width: 28, fontSize: 16 }}>⊞</div>
          <div className="l">
            <div style={{ fontSize: 14 }}>Enter PIN</div>
            <div className="tiny muted">4 digits</div>
          </div>
          <div className="r accent">›</div>
        </div>
        <div className="li" style={{ padding: '14px 14px', borderRadius: 14 }}>
          <div style={{ width: 28, fontSize: 16 }}>⚷</div>
          <div className="l">
            <div style={{ fontSize: 14 }}>Use password</div>
            <div className="tiny muted">classic sign-in</div>
          </div>
          <div className="r accent">›</div>
        </div>
      </div>

      <div style={{ flex: 1 }} />

      <div
        style={{
          alignSelf: 'stretch',
          borderTop: '1.5px dashed var(--ink-soft)',
          paddingTop: 12,
          textAlign: 'center',
        }}
      >
        <div className="small muted">
          Not Alex? <span className="accent squiggle">Use a different account</span>
        </div>
      </div>
    </div>
  </Screen>
);

// ─────────────────────────────────────────────────────────
// PLAYFUL · NEW user — mascot welcome + signup options
// ─────────────────────────────────────────────────────────
const AuthPlayfulNew = () => (
  <Screen label="C · Playful · New" sub="Mascot · social-first">
    <StatusBar />
    <div className="scroll" style={{ gap: 14, paddingTop: 24, alignItems: 'center' }}>
      <div
        className="scribble"
        style={{ width: 100, height: 100, borderRadius: '50%', borderColor: 'var(--accent)', color: 'var(--accent)', fontSize: 11 }}
      >mascot</div>
      <div style={{ textAlign: 'center' }}>
        <div className="huge">Hey, I'm Gus 🌱</div>
        <div className="small muted" style={{ marginTop: 4 }}>Your gut-health buddy</div>
      </div>

      <div className="col" style={{ alignSelf: 'stretch', gap: 8, marginTop: 6 }}>
        <div className="cta" style={{ borderRadius: 999 }}>✨ Create my account</div>
        <div className="row" style={{ alignItems: 'center', gap: 8, margin: '4px 0' }}>
          <div style={{ flex: 1, borderTop: '1.5px dashed var(--ink-soft)' }} />
          <span className="tiny muted">or</span>
          <div style={{ flex: 1, borderTop: '1.5px dashed var(--ink-soft)' }} />
        </div>
        <div className="row" style={{ gap: 8, justifyContent: 'center' }}>
          {['', 'G', '✉'].map((g, i) => (
            <div key={i} className="box" style={{ width: 64, height: 44, borderRadius: 999, display: 'flex', alignItems: 'center', justifyContent: 'center', fontSize: 16 }}>{g}</div>
          ))}
        </div>
      </div>

      <div style={{ flex: 1 }} />

      <div
        style={{
          alignSelf: 'stretch',
          borderTop: '1.5px dashed var(--ink-soft)',
          paddingTop: 12,
          textAlign: 'center',
        }}
      >
        <div className="small">
          Returning? <span className="accent squiggle">Sign in</span>
        </div>
      </div>
    </div>
  </Screen>
);

// ─────────────────────────────────────────────────────────
// PLAYFUL · RETURNING — biometric primary + PIN + password
// ─────────────────────────────────────────────────────────
const AuthPlayfulReturning = () => (
  <Screen label="C · Playful · Returning" sub="Biometric primary · PIN · password">
    <StatusBar />
    <div className="scroll" style={{ gap: 14, paddingTop: 28, alignItems: 'center' }}>
      <div className="avi" style={{ width: 64, height: 64, fontSize: 22, borderColor: 'var(--accent)' }}>A</div>
      <div style={{ textAlign: 'center' }}>
        <div className="big">Welcome back, Alex</div>
        <div className="small muted">Pick your unlock</div>
      </div>

      <div
        className="box-emph"
        style={{
          padding: 18, textAlign: 'center', alignSelf: 'stretch',
          background: 'var(--accent-soft)', borderColor: 'var(--accent)',
        }}
      >
        <div
          style={{
            width: 80, height: 80, borderRadius: '50%',
            border: '2.5px solid var(--accent)',
            display: 'flex', alignItems: 'center', justifyContent: 'center',
            margin: '0 auto', fontSize: 34, color: 'var(--accent)',
          }}
        >☺</div>
        <div className="big" style={{ marginTop: 10 }}>Tap to use Face ID</div>
        <div className="tiny muted" style={{ marginTop: 4 }}>fastest · or pick another way ↓</div>
      </div>

      <div className="row" style={{ gap: 8, alignSelf: 'stretch' }}>
        <div
          className="box"
          style={{ flex: 1, padding: 12, textAlign: 'center', borderRadius: 14 }}
        >
          <div style={{ fontSize: 22 }}>⊞</div>
          <div style={{ fontSize: 13, marginTop: 4 }}>PIN</div>
          <div className="tiny muted">4 digits</div>
        </div>
        <div
          className="box"
          style={{ flex: 1, padding: 12, textAlign: 'center', borderRadius: 14 }}
        >
          <div style={{ fontSize: 22 }}>⚷</div>
          <div style={{ fontSize: 13, marginTop: 4 }}>Password</div>
          <div className="tiny muted">classic</div>
        </div>
      </div>

      <div style={{ flex: 1 }} />

      <div
        style={{
          alignSelf: 'stretch',
          borderTop: '1.5px dashed var(--ink-soft)',
          paddingTop: 12,
          textAlign: 'center',
        }}
      >
        <div className="tiny muted">
          Not you? <span className="accent">Sign out</span>
        </div>
      </div>
    </div>
  </Screen>
);

// Back-compat with old names referenced from index
const LoginClinical = AuthClinicalReturning;
const LoginWarm = AuthWarmReturning;
const LoginPlayful = AuthPlayfulReturning;

Object.assign(window, {
  AuthClinicalNew, AuthClinicalReturning,
  AuthWarmNew, AuthWarmReturning,
  AuthPlayfulNew, AuthPlayfulReturning,
  LoginClinical, LoginWarm, LoginPlayful,
});

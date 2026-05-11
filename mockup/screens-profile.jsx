// Profile — 3 variants

const ProfileClinical = () => (
  <Screen label="A · Clinical" sub="List · disclaimer prominent">
    <StatusBar />
    <TopBar title="Profile" trailing="⚙" />
    <div className="scroll" style={{ gap: 10 }}>
      <div className="box" style={{ padding: 14 }}>
        <div className="row">
          <div className="avi" style={{ width: 48, height: 48 }}>A</div>
          <div>
            <div style={{ fontSize: 16 }}>Alex Doe</div>
            <div className="small muted">32 · Female</div>
          </div>
        </div>
        <div className="row" style={{ gap: 6, marginTop: 10, flexWrap: 'wrap' }}>
          <div className="pill">Lactose-int.</div>
          <div className="pill">No smoking</div>
          <div className="pill accent">+ add</div>
        </div>
      </div>

      <div className="tiny muted">SETTINGS</div>
      {[
        ['Notifications', 'On'],
        ['Language', 'English'],
        ['Privacy & data', '→'],
        ['Export history', '→'],
        ['Sign out', '→'],
      ].map(([l, r], i) => (
        <div key={i} className="li">
          <div className="l">{l}</div>
          <div className="r">{r}</div>
        </div>
      ))}

      <Disclaim />
    </div>
    <Tabs active="prof" />
  </Screen>
);

const ProfileWarm = () => (
  <Screen label="B · Warm" sub="Cards · grouped softly">
    <StatusBar />
    <div style={{ padding: '14px 16px 6px' }}>
      <div className="huge">You</div>
    </div>
    <div className="scroll" style={{ gap: 12 }}>
      <div className="box-emph" style={{ padding: 14 }}>
        <div className="row" style={{ gap: 12 }}>
          <div className="avi" style={{ width: 54, height: 54, fontSize: 18 }}>A</div>
          <div style={{ flex: 1 }}>
            <div style={{ fontSize: 17 }}>Alex Doe</div>
            <div className="small muted">32 · Female · 168cm</div>
          </div>
          <div className="pill">edit</div>
        </div>
      </div>

      <div className="lbl">Health info</div>
      <div className="box" style={{ padding: 12 }}>
        <div className="row" style={{ justifyContent: 'space-between' }}>
          <div className="small">Conditions</div>
          <div className="tiny muted">2 added →</div>
        </div>
      </div>
      <div className="box" style={{ padding: 12 }}>
        <div className="row" style={{ justifyContent: 'space-between' }}>
          <div className="small">Allergies</div>
          <div className="tiny muted">none</div>
        </div>
      </div>

      <div className="lbl">Settings</div>
      {[['🔔', 'Notifications'], ['🌐', 'Language'], ['🔒', 'Privacy']].map(([e, l], i) => (
        <div key={i} className="li">
          <div style={{ width: 24 }}>{e}</div>
          <div className="l">{l}</div>
          <div className="r">›</div>
        </div>
      ))}

      <Disclaim />
    </div>
    <Tabs active="prof" />
  </Screen>
);

const ProfilePlayful = () => (
  <Screen label="C · Playful" sub="Hero card · stats up top">
    <StatusBar />
    <div className="scroll" style={{ gap: 12, paddingTop: 18 }}>
      <div
        className="box-emph"
        style={{ padding: 16, textAlign: 'center', background: 'var(--accent-soft)', borderColor: 'var(--accent)' }}
      >
        <div style={{ display: 'flex', justifyContent: 'center' }}>
          <div className="avi" style={{ width: 70, height: 70, fontSize: 24, borderColor: 'var(--accent)' }}>A</div>
        </div>
        <div style={{ fontSize: 18, marginTop: 8 }}>Alex Doe</div>
        <div className="small muted">32 · Female</div>

        <div className="row" style={{ marginTop: 12, gap: 8 }}>
          {[['12', 'check-ins'], ['3', 'wks streak'], ['4', 'reads']].map(([n, l], i) => (
            <div key={i} className="box" style={{ padding: 8, flex: 1, background: 'var(--paper)' }}>
              <div style={{ fontSize: 18 }}>{n}</div>
              <div className="tiny muted">{l}</div>
            </div>
          ))}
        </div>
      </div>

      <div className="lbl">Settings</div>
      {[
        ['🔔', 'Notifications', 'on'],
        ['🌐', 'Language', 'EN'],
        ['🔒', 'Privacy', '→'],
        ['📤', 'Export', '→'],
      ].map(([e, l, r], i) => (
        <div key={i} className="li" style={{ borderRadius: 999 }}>
          <div style={{ width: 24 }}>{e}</div>
          <div className="l">{l}</div>
          <div className="r">{r}</div>
        </div>
      ))}

      <Disclaim />
    </div>
    <Tabs active="prof" />
  </Screen>
);

Object.assign(window, { ProfileClinical, ProfileWarm, ProfilePlayful });

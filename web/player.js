// CandyCatch 2600 player: a small console around the Javatari core.
// The jt.AudioSignal stand-in hands every TIA sample to the player's own ring buffer.
jt.AudioSignal = function (name, source) { this.source = source; };

function createConsole(romBytes) {
  const W = 228, FIRST = 68, VW = 160, TOP = 30, VH = 212;
  const C = jt.ConsoleControls;
  const frame = new Uint32Array(VW * VH);
  const cpu = new jt.M6502(), pia = new jt.Pia(), tia = new jt.Tia(cpu, pia), ram = new jt.Ram();
  const bus = new jt.Bus(cpu, tia, pia, ram);
  let line = 0, src = null;
  const ring = new Float32Array(16384); let wr = 0, rd = 0;

  tia.getVideoOutput().connectMonitor({
    nextLine(px, vsync) {
      const y = line - TOP;
      if (y >= 0 && y < VH) frame.set(px.subarray(FIRST, W), y * VW);
      line++;
      if ((vsync && line > 200) || line > 320) { line = 0; return true; }
      return false;
    },
    refresh() {}, videoSignalOff() {}, setVideoStandard() {}, showOSD() {}
  });
  tia.getAudioOutput().connectAudioSocket({
    connectAudioSignal(s) { src = s.source; }, disconnectAudioSignal() { src = null; },
    audioClockPulse() {
      if (!src) return;
      const v = src.nextSample();
      if (wr - rd < ring.length) ring[wr++ % ring.length] = v;
    }
  });
  tia.setVideoStandard(jt.VideoStandard.NTSC);
  bus.setCartridge(new jt.Cartridge4K({ content: romBytes }));
  bus.powerOn();

  const press = (c, on) => { pia.controlStateChanged(c, on); tia.controlStateChanged(c, on); };
  return {
    VW, VH, frame, ram, ring,
    step() { tia.frame(); },
    paddle(pos) { tia.controlValueChanged(C.PADDLE0_POSITION, Math.round(pos)); },   // 380 = left, 0 = right
    button(on) { press(C.PADDLE0_BUTTON, on); },
    reset(on) { press(C.RESET, on); },
    toggleDifficulty(n) { press(n ? C.DIFFICULTY1 : C.DIFFICULTY0, true); },
    difficulty(n) { const r = {}; pia.controlsStateReport(r); return r[n ? C.DIFFICULTY1 : C.DIFFICULTY0]; },
    buffered() { return wr - rd; },
    sample() { return rd < wr ? ring[rd++ % ring.length] : null; },
    dropTo(n) { if (wr - rd > n) rd = wr - n; }
  };
}
if (typeof module !== 'undefined') module.exports = createConsole;

"use strict";

class PreviewMusic {
  constructor(report) {
    this.report = report;
    this.enabled = false;
    this.revision = 0;
    this.active = null;
    this.pending = null;
    this.outgoing = null;
    this.frame = 0;
  }

  toggle(url) {
    this.enabled = !this.enabled;
    if (this.enabled) this.select(url);
    else this.silence("off");
  }

  release(audio) {
    if (!audio) return;
    audio.pause();
    audio.removeAttribute("src");
    audio.load();
  }

  settleFade() {
    cancelAnimationFrame(this.frame);
    this.release(this.outgoing);
    this.outgoing = null;
    this.frame = 0;
  }

  silence(status) {
    this.revision++;
    this.settleFade();
    this.release(this.pending);
    this.release(this.active);
    this.pending = null;
    this.active = null;
    this.report(status);
  }

  select(url) {
    if (!this.enabled) return;
    const revision = ++this.revision;
    this.release(this.pending);
    const next = new Audio(url);
    next.loop = true;
    next.volume = 0;
    this.pending = next;
    this.report("loading");

    next.play().then(() => {
      if (revision !== this.revision) return;
      this.settleFade();
      const previous = this.active;
      this.active = next;
      this.pending = null;
      this.outgoing = previous;
      this.report("playing");
      this.fadeTo(next, previous);
    }).catch((error) => {
      if (revision !== this.revision) return;
      if (error.name === "NotAllowedError") {
        this.enabled = false;
        this.silence("blocked");
      } else {
        this.silence("unavailable");
      }
    });
  }

  fadeTo(next, previous) {
    const started = performance.now();
    const previousVolume = previous?.volume ?? 0;
    const targetVolume = 0.56;
    const tick = (time) => {
      const progress = Math.min(1, Math.max(0, (time - started) / 420));
      next.volume = targetVolume * progress;
      if (previous) previous.volume = previousVolume * (1 - progress);
      if (progress < 1) this.frame = requestAnimationFrame(tick);
      else this.settleFade();
    };
    this.frame = requestAnimationFrame(tick);
  }
}

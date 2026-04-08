import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["audio", "play"]

  play(event) {
    const url = event.currentTarget?.dataset?.url
    if (!url) return
    this.audioTarget.src = url
    try { this.audioTarget.play() } catch (e) {}
    this.highlight(event.currentTarget)
  }

  highlight(btn) {
    this.playTargets.forEach(b => b.classList.remove("bg-emerald-600", "text-white"))
    btn.classList.add("bg-emerald-600", "text-white")
  }
}

import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "track", "slide" ]

  connect() {
    this.show(0)
  }

  next() {
    this.show(this.index + 1)
  }

  previous() {
    this.show(this.index - 1)
  }

  show(index) {
    const count = this.slideTargets.length
    if (count === 0) return

    this.index = (index + count) % count
    this.trackTarget.style.transform = `translateX(-${this.index * 100}%)`
  }
}

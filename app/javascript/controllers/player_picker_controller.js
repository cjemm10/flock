import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["query", "playerId"]
  static values = { players: Array }

  connect() {
    this.sync()
  }

  sync() {
    const query = this.queryTarget.value.trim()
    const match = this.playersValue.find((player) => player.label === query)

    if (match) {
      this.playerIdTarget.value = match.id
    } else {
      this.playerIdTarget.value = ""
    }
  }
}

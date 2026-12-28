import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container", "template"]
  // Nested templates need their own placeholder, otherwise adding the outer item also replaces the inner one.
  static values = { placeholder: { type: String, default: "new-item" } }

  add(event) {
    event.preventDefault()

    const uniqueId = crypto.randomUUID()
    const content = this.templateTarget.innerHTML.replaceAll(this.placeholderValue, uniqueId)

    this.containerTarget.insertAdjacentHTML("beforeend", content)
  }

  remove(event) {
    event.preventDefault()

    const wrapper = event.target.closest(".nested-fields")
    if (wrapper) {
      wrapper.remove()
    }
  }
}

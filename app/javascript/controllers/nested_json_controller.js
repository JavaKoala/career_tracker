import { Controller } from "@hotwired/stimulus"
import { v4 as uuidv4 } from 'uuid'

export default class extends Controller {
  static targets = ["container", "template"]
  static values = { placeholder: { type: String, default: "new-item" } }

  add(event) {
    event.preventDefault()

    const uniqueId = uuidv4()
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

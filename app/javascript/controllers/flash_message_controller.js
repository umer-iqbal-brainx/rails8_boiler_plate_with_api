import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="flash-message"
export default class extends Controller {
  connect() {
    debugger
    let that = this
    if (this.element.innerHTML != '\n' && this.element.innerHTML != "") {
      this.element.classList.remove('d-none')
      setInterval(function () {
        that.element.innerHTML = ""
        that.element.classList.add('d-none')
      }, 3000);
    }
  }
}

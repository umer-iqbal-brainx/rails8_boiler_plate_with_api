import {Controller} from "@hotwired/stimulus";

// Connects to data-controller="modal"
export default class extends Controller {
  static values = {
    show: Boolean,
    static: Boolean,
    emptyStreamWrapper: Boolean,
    multipleModal: Boolean,
  };

  connect() {
    if (this.showValue) {
      $(this.element).modal('show')
    }

    let that = this
    if (this.emptyStreamWrapperValue) {
      document.addEventListener('hidden.bs.modal', (event) => {
        if(!this.multipleModalValue){
          that.closeModal()
        }
      });
    }
  }

  closeModal() {
    $(this.element).modal('hide')
    document.getElementById('generalModal').innerHTML = ''
  }

  closePreviousModal() {
    let modals = document.querySelectorAll('.modal');
    if (modals.length > 1) {
      for (let i = 0; i < modals.length - 1; i++) {
        $(modals[i]).modal('hide')
        modals[i].remove()
      }
    }
  }
}

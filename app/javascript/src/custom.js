import * as bootstrap from "bootstrap";
const closeAllModals = window.closeAllModals = () => {
  let modals = document.querySelectorAll('.modal');
  modals.forEach(modal => {
    $(modal).modal('hide'); // For Bootstrap's modal
  });
  document.getElementById('generalModal').innerHTML = ''
}

window.displayFlashMessage = (type, message) => {
  document.getElementById('flash').remove()
  const flashHtml = `<div class='flash-message-wrapper' id='flash' data-controller='flash-message'>
      <div class='flash flash-${type}'>
        ${message}
      </div>`

  document.body.insertAdjacentHTML('beforeend', flashHtml)
}

window.initSelect2 = (selector, parent = null, options = {}) => {
  $(selector).not('.select2-hidden-accessible').select2({
    allowClear: true,
    dropdownParent: parent,
    ...options,
    sorter: data => data.sort((a, b) => {
      if (!isNaN(parseInt(a.text))) {
        return parseFloat(a.text) > parseFloat(b.text)
      }
      return a.text.localeCompare(b.text)
    }),
  })
}

const init = () => {
  const noSearchOptions = {minimumResultsForSearch: Infinity};
  $('.select2').each(function () {
    const parent = this.closest('.select2-search-off')
    window.initSelect2(this, parent || null, parent ? noSearchOptions : {});
  });

  window.enableTooltip()
}

window.enableTooltip = () => {
  var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'))
  var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
    return new bootstrap.Tooltip(tooltipTriggerEl)
  })
}

window.init = init
$(document).on('turbo:load', init)
$(document).on('turbo:before-cache', () => {
  $('.select2-hidden-accessible').select2('destroy')
})
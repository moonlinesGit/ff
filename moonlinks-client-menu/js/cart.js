document.addEventListener('DOMContentLoaded', function () {

  const cartBtn = document.querySelector('.cart-btn')
  const cartContainer = document.querySelector('.cart-container')
  const cartMain = document.querySelector('.main-cart-body')
  cartBtn.addEventListener('click', function () {
    cartContainer.classList.toggle('cart-visible')
  })
  const cartClose = document.querySelector('.cart-close')
  cartClose.addEventListener('click', function () {
    cartContainer.classList.remove('cart-visible')
  })
  cartContainer.addEventListener('click', function (e) {
    if (!cartMain.contains(e.target)) {
      cartContainer.classList.remove('cart-visible')
    }
  })

  let orderDiv = document.querySelector('.order-div')
  let orderCont = document.querySelector('.order-cont')
  document.querySelector('.check').onclick = () => {
    orderDiv.classList.add('order-visible')
    cartContainer.classList.remove('cart-visible')
  }
  orderDiv.addEventListener('click', function (e) {
    if (!orderCont.contains(e.target)) {
      orderDiv.classList.remove('order-visible')
    }
  })

  const content = JSON.parse(localStorage.getItem('menu_payload'))
  let sendOrder = document.querySelector('.send-order')
  let nameInput = document.querySelector('#name')
  let locationInput = document.querySelector('#location')
  let extraInput = document.querySelector('#extra-info')
  let error = document.querySelector('.error')

  // ── Country-Branch Dropdown ──────────────────────────────────────────────
  const countryBranch = content['country-branch']
  let selectedBranchPhone = null 

  if (countryBranch?.enabled && countryBranch.countries?.length > 0) {

    // Build the dropdown HTML
    const wrapper = document.createElement('div')
    wrapper.classList.add('branch-dropdown-wrapper')

    const select = document.createElement('select')
    select.id = 'branch-select'

    // Placeholder option
    const placeholder = document.createElement('option')
    placeholder.value = ''
    placeholder.textContent = 'Select Country / Branch'
    placeholder.disabled = true
    placeholder.selected = true
    select.appendChild(placeholder)

    countryBranch.countries.forEach(countryObj => {
      // Optgroup acts as the country header
      const group = document.createElement('optgroup')
      group.label = countryObj.country_name

      countryObj.branches.forEach(branch => {
        const option = document.createElement('option')
        option.textContent = branch.branch_name
        // Store phone data as a JSON string in a data attribute
        option.dataset.phone = JSON.stringify(branch.branch_phone)
        group.appendChild(option)
      })

      select.appendChild(group)
    })

    // Listen for selection and cache the chosen branch phone
    select.addEventListener('change', function () {
      const chosen = this.options[this.selectedIndex]
      selectedBranchPhone = JSON.parse(chosen.dataset.phone)
    })

    wrapper.appendChild(select)

    sendOrder.parentNode.insertBefore(wrapper, sendOrder)
  }
  // ────────────────────────────────────────────────────────────────────────

  sendOrder.addEventListener('click', function () {
    let nameValue = nameInput.value.trim()
    let locationValue = locationInput.value.trim()
    let extraValue = extraInput.value.trim()

    if (nameValue === '' || locationValue === '') {
      error.classList.add('error-show')
      setTimeout(() => error.classList.remove('error-show'), 2000)
      return
    }

    const cart = JSON.parse(localStorage.getItem('moon_links_menu_cart'))
    let waNumber
    if (selectedBranchPhone) {
      let code = selectedBranchPhone.countryCode.toString().split('+').pop()
      waNumber = `${code}${selectedBranchPhone.number}`
    } else {
      let number = content['order']['number']
      let code = content['order']['countryCode'].toString().split('+').pop()
      waNumber = `${code}${number}`
    }

    let currency = cart.currency
    let items = cart.items
    let itemsMessage = ''
    let total = 0
const rtl = '\u200F';
const ltr = '\u200E';

    items.forEach(item => {
      let price = item.prices[item.selectedPriceIndex].amount
      let qty = item.qty
      let subTotal = price * qty
      total += subTotal
      itemsMessage += `${rtl}${item.title}${ltr} : ${currency}${price} x ${qty} = ${currency}${subTotal}  \n`
    })

    let fullMessage = `*New Order*\nName: ${nameValue}\nAddress: ${locationValue}\nExtra info: ${extraValue}\n\nOrdered Items:\n${itemsMessage}Total: ${currency}${total}`
    let encodedMessage = encodeURIComponent(fullMessage)
    let url = `https://wa.me/${waNumber}?text=${encodedMessage}`

    window.open(url, '_blank')
  })
})
document.addEventListener('DOMContentLoaded', function () {
  const cartBtn = document.querySelector('.cart-btn');
  const cartContainer = document.querySelector('.cart-container');
  const cartMain = document.querySelector('.main-cart-body');
  cartBtn.addEventListener('click', function () {
    cartContainer.classList.toggle('cart-visible');
  });
  const cartClose = document.querySelector('.cart-close');
  cartClose.addEventListener('click', function () {
    cartContainer.classList.remove('cart-visible');
  });
  cartContainer.addEventListener('click', function (e) {
    if (!cartMain.contains(e.target)) cartContainer.classList.remove('cart-visible');
  });

  let orderDiv = document.querySelector('.order-div');
  let orderCont = document.querySelector('.order-cont');
  document.querySelector('.check').onclick = () => {
    orderDiv.classList.add('order-visible');
    cartContainer.classList.remove('cart-visible');
  };
  orderDiv.addEventListener('click', function (e) {
    if (!orderCont.contains(e.target)) orderDiv.classList.remove('order-visible');
  });

  const content = window.catalogueContent || JSON.parse(localStorage.getItem('catalogue_payload'));
  const CART_KEY = 'moon_links_catalogue_cart';

  function getCart() {
    return window.getCatalogueCart ? window.getCatalogueCart() : (JSON.parse(localStorage.getItem(CART_KEY)) || { currency: content.currency, items: [] });
  }
  function saveCart(cart) {
    if (window.saveCatalogueCart) { window.saveCatalogueCart(cart); }
    else { localStorage.setItem(CART_KEY, JSON.stringify(cart)); }
  }

  let sendOrder = document.querySelector('.send-order');
  let nameInput = document.querySelector('#name');
  let locationInput = document.querySelector('#location');
  let extraInput = document.querySelector('#extra-info');
  let error = document.querySelector('.error');

  // ── Country-Branch Dropdown ──────────────────────────────────────────────
  const countryBranch = content['country-branch'];
  let selectedBranchPhone = null;

  if (countryBranch?.enabled && countryBranch.countries?.length > 0) {
    const wrapper = document.createElement('div');
    wrapper.classList.add('branch-dropdown-wrapper');
    const select = document.createElement('select');
    select.id = 'branch-select';

    const placeholder = document.createElement('option');
    placeholder.value = '';
    placeholder.textContent = 'Select Country / Branch';
    placeholder.disabled = true;
    placeholder.selected = true;
    select.appendChild(placeholder);

    countryBranch.countries.forEach(countryObj => {
      const group = document.createElement('optgroup');
      group.label = countryObj.country_name;
      countryObj.branches.forEach(branch => {
        const option = document.createElement('option');
        option.textContent = branch.branch_name;
        option.dataset.phone = JSON.stringify(branch.branch_phone);
        group.appendChild(option);
      });
      select.appendChild(group);
    });

    select.addEventListener('change', function () {
      const chosen = this.options[this.selectedIndex];
      selectedBranchPhone = JSON.parse(chosen.dataset.phone);
    });

    wrapper.appendChild(select);
    sendOrder.parentNode.insertBefore(wrapper, sendOrder);
  }
  // ────────────────────────────────────────────────────────────────────────

  sendOrder.addEventListener('click', function () {
    let nameValue = nameInput.value.trim();
    let locationValue = locationInput.value.trim();
    let extraValue = extraInput.value.trim();

    if (nameValue === '' || locationValue === '') {
      error.classList.add('error-show');
      setTimeout(() => error.classList.remove('error-show'), 2000);
      return;
    }

    const cart = getCart();
    let waNumber;
    if (selectedBranchPhone) {
      let code = selectedBranchPhone.countryCode.toString().split('+').pop();
      waNumber = `${code}${selectedBranchPhone.number}`;
    } else {
      let number = content['order']['number'];
      let code = content['order']['countryCode'].toString().split('+').pop();
      waNumber = `${code}${number}`;
    }

    let currency = cart.currency;
    let items = cart.items;
    let itemsMessage = '';
    let total = 0;

    items.forEach(item => {
      let subTotal = item.price * item.qty;
      total += subTotal;
      let variant = item.variantLabels && item.variantLabels.length ? ` (${item.variantLabels.join(', ')})` : '';
      itemsMessage += `${item.title}${variant}: ${currency}${item.price} x ${item.qty} = ${currency}${subTotal} | \n`;
    });

    let fullMessage = `*New Order*\nName: ${nameValue}\nAddress: ${locationValue}\nExtra info: ${extraValue}\n\nOrdered Items:\n${itemsMessage}Total: ${currency}${total}`;
    let encodedMessage = encodeURIComponent(fullMessage);
    let url = `https://wa.me/${waNumber}?text=${encodedMessage}`;
    window.open(url, '_blank');
  });

  function renderCart() {
    const cart = getCart();
    const container = document.querySelector('.cart-items');
    container.innerHTML = '';

    if (!cart.items.length) {
      container.innerHTML = '<p>Cart is empty</p>';
      document.querySelector('.cart-total').innerHTML = `Total: ${cart.currency} 0`;
      document.querySelector('.cart-btn').setAttribute('data-count', 0);
      return;
    }

    let totalQuantity = 0;
    cart.items.forEach((item, itemIndex) => {
      totalQuantity += item.qty;
      const row = document.createElement('div');
      row.className = 'cart-row';

      const variantText = item.variantLabels && item.variantLabels.length
        ? `<p class="cart-variant">${item.variantLabels.join(' / ')}</p>` : '';

      row.innerHTML = `
        <strong>${item.title}</strong>
        <img src="${item.image}">
        ${variantText}
        <p>Price: ${item.price} ${cart.currency}</p>
        <div class="qty">
          <button data-item-index="${itemIndex}" class="dec">−</button>
          <span>${item.qty}</span>
          <button data-item-index="${itemIndex}" class="inc">+</button>
        </div>
        <p>Total: ${item.price * item.qty} ${cart.currency}</p>
      `;
      container.appendChild(row);
    });

    bindQtyButtons();

    let total = cart.items.reduce((sum, item) => sum + item.price * item.qty, 0);
    document.querySelector('.cart-total').innerHTML = `Total: ${cart.currency} ${total}`;
    document.querySelector('.cart-btn').setAttribute('data-count', totalQuantity);
  }

  function bindQtyButtons() {
    document.querySelectorAll('.inc').forEach(btn => {
      btn.onclick = (e) => { e.stopPropagation(); updateQty(Number(btn.dataset.itemIndex), 1); };
    });
    document.querySelectorAll('.dec').forEach(btn => {
      btn.onclick = (e) => { e.stopPropagation(); updateQty(Number(btn.dataset.itemIndex), -1); };
    });
  }

  function updateQty(itemIndex, delta) {
    const cart = getCart();
    const item = cart.items[itemIndex];
    if (!item) return;
    item.qty += delta;
    if (item.qty <= 0) cart.items.splice(itemIndex, 1);
    saveCart(cart);
    renderCart();
  }

  document.querySelector('.clear-cart').onclick = () => {
    localStorage.removeItem(CART_KEY);
    renderCart();
  };

  window.renderCatalogueCart = renderCart;
  renderCart();
});

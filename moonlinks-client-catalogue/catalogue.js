document.addEventListener('DOMContentLoaded', () => {
  const content = JSON.parse(localStorage.getItem('catalogue_payload'));

  // ===== LANGUAGE SYSTEM (unchanged pattern from menu.js) =====
  function getInitialLanguage(content) {
    const saved = localStorage.getItem("selected_lang");
    if (saved) return saved;
    const first = Object.values(content.languages).find(l => l.active);
    return first?.code || "en";
  }
  function ensureTranslateContainer() {
    if (!document.getElementById("google_translate_element")) {
      const el = document.createElement("div");
      el.id = "google_translate_element";
      el.style.display = "none";
      document.body.appendChild(el);
    }
  }
  function loadGoogleTranslate(initialLang, content) {
    return new Promise((resolve) => {
      if (window.google && window.google.translate) { resolve(); return; }
      window.googleTranslateElementInit = function () {
        new google.translate.TranslateElement({
          pageLanguage: initialLang,
          includedLanguages: Object.values(content.languages).map(l => l.code).join(","),
          autoDisplay: false
        }, "google_translate_element");
        resolve();
      };
      const script = document.createElement("script");
      script.src = "https://translate.google.com/translate_a/element.js?cb=googleTranslateElementInit";
      script.async = true;
      document.body.appendChild(script);
    });
  }
  function getGoogleSelect() { return document.querySelector(".goog-te-combo"); }
  function waitForGoogleSelect(callback) {
    const interval = setInterval(() => {
      const select = getGoogleSelect();
      if (select && select.options.length > 1) { clearInterval(interval); callback(select); }
    }, 100);
  }
  function changeLanguage(langCode) {
    const apply = (select) => {
      select.value = langCode;
      select.dispatchEvent(new Event("change"));
      localStorage.setItem("selected_lang", langCode);
    };
    const select = getGoogleSelect();
    if (select) apply(select); else waitForGoogleSelect(apply);
  }
  function buildLanguageUI(content, initialLang) {
    if (document.getElementById("lang-switcher")) return;
    const wrapper = document.createElement("div");
    wrapper.id = "lang-switcher";
    wrapper.innerHTML = `<button id="current-lang">Language ▼</button><div id="lang-menu" style="display:none;"></div>`;
    document.body.appendChild(wrapper);
    const menu = document.getElementById("lang-menu");
    const button = document.getElementById("current-lang");
    Object.values(content.languages).forEach((lang) => {
      if (!lang.active) return;
      const btn = document.createElement("button");
      btn.innerText = lang.name;
      btn.onclick = () => changeLanguage(lang.code);
      menu.appendChild(btn);
    });
    button.onclick = () => { menu.style.display = menu.style.display === "block" ? "none" : "block"; };
  }
  if (content.languages && Object.keys(content.languages).length > 1) {
    ensureTranslateContainer();
    const initialLang = content.languages.lang0.code;
    loadGoogleTranslate(initialLang, content).then(() => {
      waitForGoogleSelect(() => {
        buildLanguageUI(content, initialLang);
        const savedLang = localStorage.getItem("selected_lang");
        if (savedLang && savedLang !== initialLang) changeLanguage(savedLang);
      });
    });
  }

  const params = new URLSearchParams(window.location.search);
  const categoryUuid = params.get('uuid');
  const deepLinkItemUuid = params.get('item');

  if (!categoryUuid || !content || !content.categories) {
    window.location.href = '../';
    return;
  }
  const categoryA = content.categories.find(c => c.uuid === categoryUuid);
  document.querySelector('#title').innerText = `${categoryA.title} | MOON LINKS`;

  function argbToHex(argbInt) {
    if (!argbInt) return null;
    const hex = argbInt.toString(16).padStart(8, '0');
    return `#${hex.substring(2)}`;
  }
  function loadFont(fontName, fontUrl) {
    const style = document.createElement('style');
    style.innerHTML = `
      @font-face { font-family: '${fontName}'; src: url('${fontUrl}') format('woff2'); font-display: swap; }
      :root { --app-font: '${fontName}'; }
      html, body { font-family: var(--app-font), system-ui, -apple-system, BlinkMacSystemFont, sans-serif; }
      * { font-family: inherit; }
    `;
    document.head.appendChild(style);
  }
  function loadScript(src) {
    return new Promise((resolve, reject) => {
      const s = document.createElement('script');
      s.src = src; s.type = 'text/javascript';
      s.onload = resolve; s.onerror = reject;
      document.head.appendChild(s);
    });
  }
  async function loadAnimation(animationName) {
    if (!window.gsap) await loadScript('https://cdn.jsdelivr.net/npm/gsap@3.13.0/dist/gsap.min.js');
    if (!window.ScrollTrigger) await loadScript('https://cdn.jsdelivr.net/npm/gsap@3.13.0/dist/ScrollTrigger.min.js');
    if (window.gsap && window.ScrollTrigger) gsap.registerPlugin(ScrollTrigger);
    await loadScript(`js/${animationName}-2.js`);
    if (typeof window.initAnimation === 'function') window.initAnimation();
  }

  const root = document.documentElement;
  root.style.setProperty('--primary-color', argbToHex(content.design['primary-color']));
  root.style.setProperty('--secondary-color', argbToHex(content.design['secondary-color']));
  root.style.setProperty('--title-color', argbToHex(content.design['title-color']));
  root.style.setProperty('--text-color', argbToHex(content.design['text-color']));
  root.style.setProperty('--category-primary', argbToHex(content.design['category-primary']));
  root.style.setProperty('--category-secondary', argbToHex(content.design['category-secondary']));

  // logo
  const logo = document.querySelector('.logo');
  if (content['logo'] != '') {
    logo.classList.add('logo-visible');
    logo.setAttribute('src', `https://api.moonlinks.me${content['logo']}`);
  }
  // fonts
  loadFont(content.font, `https://cdn.moonlinks.me/fonts/${content.font}.woff2`);
  // animation
  if (content['animation'] && content['animation'] != 'none') {
    loadAnimation(content['animation']).catch(err => console.error('Animation load failed:', err));
  }
  // inner banner
  if (content['inner-banner'] && content['inner-banner'] != '') {
    const banner = document.querySelector('.banner');
    banner.classList.add('banner-visible');
    const bannerImg = document.querySelector('.banner img');
    bannerImg.setAttribute('src', `https://api.moonlinks.me${content['inner-banner']}`);
    if (content['logo'] != '') logo.classList.add('logo-banner');
  }

  // ============================================================
  // COMBINATION / PRICING HELPERS
  // ============================================================
  // Signature = sorted, comma-joined "paramId|valueId" pairs.
  // Both `combo.ids` and `image.combination` are expected to resolve
  // to this same signature - if the builder stores `image.combination`
  // in a different shape, this matching function is the only place
  // that needs to change.
  function comboSignature(ids) {
    return [...ids].sort().join(',');
  }
  function findComboBySelection(item, selectedValues) {
    const combos = item.pricing_config?.combinations || [];
    if (combos.length === 0) return null;
    const ids = Object.entries(selectedValues).map(([paramId, valId]) => `${paramId}|${valId}`);
    const sig = comboSignature(ids);
    return combos.find(c => comboSignature(c.ids) === sig) || null;
  }
  function defaultCombo(item) {
    const combos = item.pricing_config?.combinations || [];
    return combos.length > 0 ? combos[0] : null;
  }
  function selectionFromCombo(combo) {
    if (!combo) return {};
    const sel = {};
    combo.ids.forEach(pair => {
      const [paramId, valId] = pair.split('|');
      sel[paramId] = valId;
    });
    return sel;
  }
  function resolvePrice(item, combo) {
    if (combo) return combo.price ?? item.main_price;
    return item.main_price;
  }
  function resolveImageForCombo(item, combo) {
    if (!item.images || item.images.length === 0) return null;
    if (!combo) return null;
    const sig = comboSignature(combo.ids);
    return item.images.find(img => img.combination === sig) || null;
  }
  function priceLabelForCard(item) {
    const combos = item.pricing_config?.combinations || [];
    if (combos.length === 0) return `${content.currency}${item.main_price}`;
    const prices = combos.map(c => c.price ?? item.main_price);
    const min = Math.min(...prices);
    const max = Math.max(...prices);
    if (min === max) return `${content.currency}${min}`;
    return `<span class="price-from">From</span>${content.currency}${min}`;
  }
  function mainImageUrl(item) {
    return item.main_image_url ? `https://api.moonlinks.me${item.main_image_url}` : (content.logo ? `https://api.moonlinks.me${content.logo}` : '');
  }

  // ============================================================
  // CATEGORY CHIPS (top swiper - identical role to menu.js)
  // ============================================================
  const categorySwiper = document.querySelector('.category-swiper .swiper-wrapper');
  for (const category of content.categories) {
    let slide = document.createElement('div');
    slide.classList.add('swiper-slide');
    slide.onclick = () => { window.location.href = `catalogue?uuid=${category.uuid}`; };
    if (category.uuid === categoryUuid) slide.classList.add('cat-active');
    let url;
    if (category.image_url != '' && category.image_url != null) {
      url = `https://api.moonlinks.me/${category.image_url}`;
    } else if (category.icon_key != '') {
      url = `https://cdn.moonlinks.me/category/${category.icon_key}`;
    }
    const container = document.createElement('div');
    container.className = 'category-container';
    if (url) {
      const img = document.createElement('img');
      img.src = url;
      container.appendChild(img);
    }
    const h2 = document.createElement('h2');
    h2.innerText = category.title;
    container.appendChild(h2);
    slide.appendChild(container);
    categorySwiper.appendChild(slide);
  }
  requestAnimationFrame(() => {
    new Swiper('.category-swiper', { slidesPerView: 'auto', spaceBetween: 10, freeMode: true, grabCursor: true });
  });

  // ============================================================
  // ITEM GRID RENDERING
  // ============================================================
  const itemsContainer = document.querySelector('.items');
  let activeSubcategory = null;

  function renderProductCard(item) {
    const card = document.createElement('div');
    card.className = 'product-card';
    card.id = item.uuid;

    const imageWrap = document.createElement('div');
    imageWrap.className = 'product-image';
    const img = document.createElement('img');
    img.src = mainImageUrl(item);
    img.loading = 'lazy';
    imageWrap.appendChild(img);

    if (item.starred === true) {
      const ribbon = document.createElement('div');
      ribbon.className = 'starred-badge';
      ribbon.innerText = 'FEATURED';
      imageWrap.appendChild(ribbon);
    }
    (item.badges || []).forEach(badge => {
      if (!badge.value) return;
      const span = document.createElement('span');
      span.className = `badge badge-${badge.type}`;
      span.innerText = badge.type === 'offer' ? `${badge.percent}%` : 'NEW';
      imageWrap.appendChild(span);
    });

    const quickAddBtn = document.createElement('div');
    quickAddBtn.className = 'quick-add';
    quickAddBtn.innerHTML = `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 640"><path fill="var(--secondary-color)" d="M0 72C0 58.7 10.7 48 24 48L69.3 48C96.4 48 119.6 67.4 124.4 94L124.8 96L537.5 96C557.5 96 572.6 114.2 568.9 133.9L537.8 299.8C532.1 330.1 505.7 352 474.9 352L171.3 352L176.4 380.3C178.5 391.7 188.4 400 200 400L456 400C469.3 400 480 410.7 480 424C480 437.3 469.3 448 456 448L200.1 448C165.3 448 135.5 423.1 129.3 388.9L77.2 102.6C76.5 98.8 73.2 96 69.3 96L24 96C10.7 96 0 85.3 0 72zM160 528C160 501.5 181.5 480 208 480C234.5 480 256 501.5 256 528C256 554.5 234.5 576 208 576C181.5 576 160 554.5 160 528zM384 528C384 501.5 405.5 480 432 480C458.5 480 480 501.5 480 528C480 554.5 458.5 576 432 576C405.5 576 384 554.5 384 528zM336 142.4C322.7 142.4 312 153.1 312 166.4L312 200L278.4 200C265.1 200 254.4 210.7 254.4 224C254.4 237.3 265.1 248 278.4 248L312 248L312 281.6C312 294.9 322.7 305.6 336 305.6C349.3 305.6 360 294.9 360 281.6L360 248L393.6 248C406.9 248 417.6 237.3 417.6 224C417.6 210.7 406.9 200 393.6 200L360 200L360 166.4C360 153.1 349.3 142.4 336 142.4z"/></svg>`;
    quickAddBtn.onclick = (e) => {
      e.stopPropagation();
      const combo = defaultCombo(item);
      addItemToCart(item, combo);
    };
    imageWrap.appendChild(quickAddBtn);

    const contentCont = document.createElement('div');
    contentCont.className = 'product-content';
    const title = document.createElement('h3');
    title.innerText = item.title;
    const price = document.createElement('div');
    price.className = 'price';
    price.innerHTML = priceLabelForCard(item);
    contentCont.append(title, price);

    card.append(imageWrap, contentCont);
    card.onclick = () => openProductModal(item);
    itemsContainer.appendChild(card);
  }

  function renderSubcategoryGroup(sub) {
    sub.items
      .filter(item => item.is_active === 1)
      .sort((a, b) => a.display_order - b.display_order)
      .forEach(item => renderProductCard(item));
  }

  function renderItems(sub) {
    itemsContainer.innerHTML = '';
    renderSubcategoryGroup(sub);
  }

  function subCategoryClicked(slideEl, subcategory) {
    document.querySelectorAll('.subcategory-swiper .swiper-wrapper .swiper-slide').forEach(s => s.classList.remove('sub-active'));
    slideEl.classList.add('sub-active');
    activeSubcategory = subcategory;
    renderItems(subcategory);
  }

  // subcategory tabs
  const subcategorySwiper = document.querySelector('.subcategory-swiper .swiper-wrapper');
  const category = content.categories.find(c => c.uuid === categoryUuid);

  if (category.subcategories && category.subcategories.length > 1) {
    let allSlide = document.createElement('div');
    allSlide.classList.add('swiper-slide');
    allSlide.innerHTML = `<h3>All</h3>`;
    allSlide.onclick = () => {
      document.querySelectorAll('.subcategory-swiper .swiper-wrapper .swiper-slide').forEach(s => s.classList.remove('sub-active'));
      allSlide.classList.add('sub-active');
      itemsContainer.innerHTML = '';
      category.subcategories.forEach(sub => {
        const h3 = document.createElement('h3');
        h3.className = 'group-title';
        h3.innerText = sub.title;
        itemsContainer.appendChild(h3);
        renderSubcategoryGroup(sub);
      });
      activeSubcategory = { title: 'All', subcategories: category.subcategories };
    };
    subcategorySwiper.appendChild(allSlide);
  }

  for (const subcategory of category.subcategories) {
    let slide = document.createElement('div');
    slide.classList.add('swiper-slide');
    slide.innerHTML = `<h3>${subcategory.title}</h3>`;
    slide.onclick = () => subCategoryClicked(slide, subcategory);
    subcategorySwiper.appendChild(slide);
  }
  requestAnimationFrame(() => {
    new Swiper('.subcategory-swiper', { slidesPerView: 'auto', spaceBetween: 10, freeMode: true, grabCursor: true });
  });

  if (category.subcategories.length === 1) {
    const sub = category.subcategories[0];
    activeSubcategory = sub;
    renderItems(sub);
  } else {
    const firstSlide = subcategorySwiper.querySelector('.swiper-slide');
    if (firstSlide) firstSlide.classList.add('sub-active');
    itemsContainer.innerHTML = '';
    category.subcategories.forEach(sub => {
      const h3 = document.createElement('h3');
      h3.className = 'group-title';
      h3.innerText = sub.title;
      itemsContainer.appendChild(h3);
      renderSubcategoryGroup(sub);
    });
    activeSubcategory = { title: 'All', subcategories: category.subcategories };
  }

  // ============================================================
  // PRODUCT DETAIL MODAL (combination picker)
  // ============================================================
  const modalContainer = document.querySelector('.product-modal-container');
  const modalBody = document.querySelector('.product-modal-body');
  const modalClose = document.querySelector('.product-modal-close');
  modalClose.onclick = () => modalContainer.classList.remove('product-modal-visible');
  modalContainer.addEventListener('click', (e) => {
    if (e.target === modalContainer) modalContainer.classList.remove('product-modal-visible');
  });

  let pmSwiperInstance = null;

  function openProductModal(item) {
    modalBody.innerHTML = '';
    const parameters = (item.pricing_config?.parameters || []).slice().sort((a, b) => a.display_order - b.display_order);
    let selection = selectionFromCombo(defaultCombo(item));
    let qty = 1;

    // image carousel
    const swiperEl = document.createElement('div');
    swiperEl.className = 'swiper pm-swiper';
    const swiperWrap = document.createElement('div');
    swiperWrap.className = 'swiper-wrapper';
    const allImages = [{ url: item.main_image_url, combination: null }, ...(item.images || [])];
    allImages.forEach(imgObj => {
      const slide = document.createElement('div');
      slide.className = 'swiper-slide';
      const imgTag = document.createElement('img');
      imgTag.src = imgObj.url ? `https://api.moonlinks.me${imgObj.url}` : mainImageUrl(item);
      slide.appendChild(imgTag);
      swiperWrap.appendChild(slide);
    });
    swiperEl.appendChild(swiperWrap);
    const pagination = document.createElement('div');
    pagination.className = 'swiper-pagination';
    swiperEl.appendChild(pagination);

    const titleEl = document.createElement('h2');
    titleEl.className = 'pm-title';
    titleEl.innerText = item.title;

    const priceEl = document.createElement('div');
    priceEl.className = 'pm-price';

    const descEl = document.createElement('p');
    descEl.className = 'pm-desc';
    descEl.innerText = item.description || '';

    const paramsContainer = document.createElement('div');

    const qtyWrap = document.createElement('div');
    qtyWrap.className = 'pm-qty';
    const qtyDec = document.createElement('button');
    qtyDec.innerText = '−';
    const qtySpan = document.createElement('span');
    qtySpan.innerText = qty;
    const qtyInc = document.createElement('button');
    qtyInc.innerText = '+';
    qtyDec.onclick = () => { if (qty > 1) { qty--; qtySpan.innerText = qty; } };
    qtyInc.onclick = () => { qty++; qtySpan.innerText = qty; };
    qtyWrap.append(qtyDec, qtySpan, qtyInc);

    const addBtn = document.createElement('div');
    addBtn.className = 'pm-add-btn';
    addBtn.innerText = 'Add to Cart';

    const unavailableNote = document.createElement('p');
    unavailableNote.className = 'pm-unavailable-note';
    unavailableNote.style.display = 'none';
    unavailableNote.innerText = "This combination isn't available - showing base price.";

    function currentCombo() {
      return findComboBySelection(item, selection);
    }

    function refresh() {
      const combo = currentCombo();
      const price = resolvePrice(item, combo);
      priceEl.innerText = `${content.currency}${price}`;

      // combo may be null if parameters exist but no matching combination
      // was defined yet in the builder - fall back to main_price and flag it
      unavailableNote.style.display = (parameters.length > 0 && !combo) ? 'block' : 'none';

      // sync carousel to the image tagged for this combination, if any
      const matchedImage = resolveImageForCombo(item, combo);
      if (matchedImage && pmSwiperInstance) {
        const sig = comboSignature(combo.ids);
        const idx = allImages.findIndex(i => i.combination === sig);
        if (idx >= 0) pmSwiperInstance.slideTo(idx);
      }

      addBtn.onclick = () => {
        addItemToCart(item, combo, qty);
        modalContainer.classList.remove('product-modal-visible');
      };
    }

    parameters.forEach(param => {
      const paramWrap = document.createElement('div');
      paramWrap.className = 'pm-param';
      const nameEl = document.createElement('div');
      nameEl.className = 'pm-param-name';
      nameEl.innerText = param.name;
      paramWrap.appendChild(nameEl);

      const values = (param.values || []).slice().sort((a, b) => a.display_order - b.display_order);

      if (param.type === 'color') {
        const row = document.createElement('div');
        row.className = 'pm-swatch-row';
        values.forEach(val => {
          const sw = document.createElement('div');
          sw.className = 'pm-swatch';
          sw.style.backgroundColor = val.hex || '#ccc';
          sw.title = val.label;
          if (selection[param.id] === val.id) sw.classList.add('pm-active');
          sw.onclick = () => {
            selection[param.id] = val.id;
            row.querySelectorAll('.pm-swatch').forEach(s => s.classList.remove('pm-active'));
            sw.classList.add('pm-active');
            refresh();
          };
          row.appendChild(sw);
        });
        paramWrap.appendChild(row);
      } else {
        const row = document.createElement('div');
        row.className = 'pm-values';
        values.forEach(val => {
          const pill = document.createElement('div');
          pill.className = 'pm-value';
          pill.innerText = val.label;
          if (selection[param.id] === val.id) pill.classList.add('pm-active');
          pill.onclick = () => {
            selection[param.id] = val.id;
            row.querySelectorAll('.pm-value').forEach(p => p.classList.remove('pm-active'));
            pill.classList.add('pm-active');
            refresh();
          };
          row.appendChild(pill);
        });
        paramWrap.appendChild(row);
      }
      paramsContainer.appendChild(paramWrap);
    });

    modalBody.append(swiperEl, titleEl, priceEl, descEl, paramsContainer, qtyWrap, addBtn, unavailableNote);
    modalContainer.classList.add('product-modal-visible');

    requestAnimationFrame(() => {
      pmSwiperInstance = new Swiper(swiperEl, {
        slidesPerView: 1,
        pagination: { el: '.pm-swiper .swiper-pagination', clickable: true },
      });
      refresh();
    });
  }

  // deep link from the home page "starred" rail
  if (deepLinkItemUuid) {
    for (const sub of category.subcategories) {
      const found = sub.items.find(i => i.uuid === deepLinkItemUuid);
      if (found) { openProductModal(found); break; }
    }
  }

  // ============================================================
  // SEARCH
  // ============================================================
  const searchBtn = document.querySelector('.search-btn');
  const searchWrapper = document.querySelector('.search-wrapper');
  searchBtn.addEventListener('click', function () {
    let closed = searchWrapper.classList.contains('search-hidden');
    let icon = !closed
      ? `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 640"><path fill="var(--secondary-color)" d="M480 272C480 317.9 465.1 360.3 440 394.7L566.6 521.4C579.1 533.9 579.1 554.2 566.6 566.7C554.1 579.2 533.8 579.2 521.3 566.7L394.7 440C360.3 465.1 317.9 480 272 480C157.1 480 64 386.9 64 272C64 157.1 157.1 64 272 64C386.9 64 480 157.1 480 272zM272 416C351.5 416 416 351.5 416 272C416 192.5 351.5 128 272 128C192.5 128 128 192.5 128 272C128 351.5 192.5 416 272 416z"/></svg>`
      : `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 640"><path fill="var(--secondary-color)" d="M504.6 148.5C515.9 134.9 514.1 114.7 500.5 103.4C486.9 92.1 466.7 93.9 455.4 107.5L320 270L184.6 107.5C173.3 93.9 153.1 92.1 139.5 103.4C125.9 114.7 124.1 134.9 135.4 148.5L278.3 320L135.4 491.5C124.1 505.1 125.9 525.3 139.5 536.6C153.1 547.9 173.3 546.1 184.6 532.5L320 370L455.4 532.5C466.7 546.1 486.9 547.9 500.5 536.6C514.1 525.3 515.9 505.1 504.6 491.5L361.7 320L504.6 148.5z"/></svg>`;
    searchBtn.innerHTML = icon;
    searchWrapper.classList.toggle('search-hidden');
  });
  const searchInput = document.querySelector('.search-bar');
  searchInput.addEventListener('input', () => {
    const term = searchInput.value.trim().toLowerCase();
    if (!activeSubcategory) return;
    itemsContainer.innerHTML = '';
    const subs = activeSubcategory.subcategories ? activeSubcategory.subcategories : [activeSubcategory];
    subs.forEach(sub => {
      const matches = sub.items
        .filter(item => item.is_active === 1 && item.title.toLowerCase().includes(term))
        .sort((a, b) => a.display_order - b.display_order);
      if (matches.length === 0) return;
      if (subs.length > 1) {
        const h3 = document.createElement('h3');
        h3.className = 'group-title';
        h3.innerText = sub.title;
        itemsContainer.appendChild(h3);
      }
      matches.forEach(item => renderProductCard(item));
    });
  });

  // ============================================================
  // CART DATA (mirrors menu.js's cart section, adapted for
  // combination-locked line items instead of a price array)
  // ============================================================
  const CART_KEY = 'moon_links_catalogue_cart';

  function getCart() {
    return JSON.parse(localStorage.getItem(CART_KEY)) || { currency: content.currency, items: [] };
  }
  function saveCart(cart) {
    localStorage.setItem(CART_KEY, JSON.stringify(cart));
  }

  window.addItemToCart = function (item, combo, qty = 1) {
    const cart = getCart();
    const sig = combo ? comboSignature(combo.ids) : 'no-variant';
    const existing = cart.items.find(i => i.uuid === item.uuid && i.variantSig === sig);

    if (existing) {
      existing.qty += qty;
    } else {
      const matchedImage = resolveImageForCombo(item, combo);
      cart.items.push({
        uuid: item.uuid,
        title: item.title,
        variantSig: sig,
        variantLabels: combo ? combo.labels : [],
        price: resolvePrice(item, combo),
        qty: qty,
        image: matchedImage
          ? `https://api.moonlinks.me${matchedImage.url}`
          : mainImageUrl(item)
      });
    }
    saveCart(cart);
    if (typeof window.renderCatalogueCart === 'function') window.renderCatalogueCart();
  };

  window.getCatalogueCart = getCart;
  window.saveCatalogueCart = saveCart;
  window.catalogueContent = content;

  const rateLink = document.querySelector('.rate-link');
  if (rateLink) { rateLink.setAttribute('href', content['google']); rateLink.setAttribute('target', '_blank'); }
});

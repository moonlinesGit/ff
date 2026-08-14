document.addEventListener('DOMContentLoaded', () => {
  /* fetch('https://api.moonlinks.me/api/catalogue/catalogue-client')
  .then(response => {
    if (!response.ok) throw new Error('Network response was not ok');
    return response.json();
  })
  .then(data => {
    localStorage.setItem('catalogue_payload', JSON.stringify(data.payload));
    initializeCatalogueUI();
  })
  .catch(error => console.error('Error fetching catalogue:', error)); */

  // ---- TEST PAYLOAD (matches the builder's catalogue schema) ----
  const payload = {
    "categories": [
      {
        "uuid": "cat-apparel-001",
        "title": "Apparel",
        "icon_key": "",
        "image_url": "",
        "display_order": 0,
        "subcategories": [
          {
            "uuid": "sub-apparel-tshirts",
            "title": "T-Shirts",
            "display_order": 0,
            "items": [
              {
                "uuid": "item-tshirt-classic",
                "title": "Classic Tee",
                "description": "100% cotton, relaxed fit everyday t-shirt.",
                "main_image_url": "",
                "badges": [{ "type": "isNew", "value": true }],
                "starred": true,
                "is_active": 1,
                "display_order": 0,
                "main_price": 18,
                "images": [
                  { "url": "", "combination": "prm_001|val_001,prm_002|val_001" },
                  { "url": "", "combination": "prm_001|val_002,prm_002|val_001" }
                ],
                "pricing_config": {
                  "parameters": [
                    {
                      "id": "prm_001", "name": "Color", "type": "color", "display_order": 0,
                      "values": [
                        { "id": "val_001", "label": "White", "hex": "#ffffff", "display_order": 0 },
                        { "id": "val_002", "label": "Black", "hex": "#111111", "display_order": 1 }
                      ]
                    },
                    {
                      "id": "prm_002", "name": "Size", "type": "text", "display_order": 1,
                      "values": [
                        { "id": "val_001", "label": "S", "display_order": 0 },
                        { "id": "val_002", "label": "M", "display_order": 1 },
                        { "id": "val_003", "label": "L", "display_order": 2 }
                      ]
                    }
                  ],
                  "combinations": [
                    { "ids": ["prm_001|val_001", "prm_002|val_001"], "labels": ["White", "S"], "price": 18, "quantity": null },
                    { "ids": ["prm_001|val_001", "prm_002|val_002"], "labels": ["White", "M"], "price": 18, "quantity": null },
                    { "ids": ["prm_001|val_001", "prm_002|val_003"], "labels": ["White", "L"], "price": 19, "quantity": null },
                    { "ids": ["prm_001|val_002", "prm_002|val_001"], "labels": ["Black", "S"], "price": 18, "quantity": null },
                    { "ids": ["prm_001|val_002", "prm_002|val_002"], "labels": ["Black", "M"], "price": 18, "quantity": null },
                    { "ids": ["prm_001|val_002", "prm_002|val_003"], "labels": ["Black", "L"], "price": 19, "quantity": null }
                  ]
                }
              },
              {
                "uuid": "item-tshirt-graphic",
                "title": "Graphic Print Tee",
                "description": "Printed graphic tee, unisex fit.",
                "main_image_url": "",
                "badges": [{ "type": "offer", "value": true, "percent": 20 }],
                "starred": false,
                "is_active": 1,
                "display_order": 1,
                "main_price": 22,
                "images": [],
                "pricing_config": {
                  "parameters": [
                    {
                      "id": "prm_001", "name": "Size", "type": "text", "display_order": 0,
                      "values": [
                        { "id": "val_001", "label": "S", "display_order": 0 },
                        { "id": "val_002", "label": "M", "display_order": 1 },
                        { "id": "val_003", "label": "L", "display_order": 2 }
                      ]
                    }
                  ],
                  "combinations": [
                    { "ids": ["prm_001|val_001"], "labels": ["S"], "price": 22, "quantity": null },
                    { "ids": ["prm_001|val_002"], "labels": ["M"], "price": 22, "quantity": null },
                    { "ids": ["prm_001|val_003"], "labels": ["L"], "price": 22, "quantity": null }
                  ]
                }
              }
            ]
          },
          {
            "uuid": "sub-apparel-outerwear",
            "title": "Outerwear",
            "display_order": 1,
            "items": [
              {
                "uuid": "item-jacket-denim",
                "title": "Denim Jacket",
                "description": "Classic washed denim jacket.",
                "main_image_url": "",
                "badges": [],
                "starred": true,
                "is_active": 1,
                "display_order": 0,
                "main_price": 65,
                "images": [],
                "pricing_config": { "parameters": [], "combinations": [] }
              }
            ]
          }
        ]
      },
      {
        "uuid": "cat-footwear-001",
        "title": "Footwear",
        "icon_key": "",
        "image_url": "",
        "display_order": 1,
        "subcategories": [
          {
            "uuid": "sub-footwear-sneakers",
            "title": "Sneakers",
            "display_order": 0,
            "items": [
              {
                "uuid": "item-sneaker-runner",
                "title": "Runner Sneaker",
                "description": "Lightweight everyday running sneaker.",
                "main_image_url": "",
                "badges": [{ "type": "isNew", "value": true }],
                "starred": true,
                "is_active": 1,
                "display_order": 0,
                "main_price": 54,
                "images": [],
                "pricing_config": {
                  "parameters": [
                    {
                      "id": "prm_001", "name": "Size", "type": "text", "display_order": 0,
                      "values": [
                        { "id": "val_001", "label": "40", "display_order": 0 },
                        { "id": "val_002", "label": "42", "display_order": 1 },
                        { "id": "val_003", "label": "44", "display_order": 2 }
                      ]
                    }
                  ],
                  "combinations": [
                    { "ids": ["prm_001|val_001"], "labels": ["40"], "price": 54, "quantity": null },
                    { "ids": ["prm_001|val_002"], "labels": ["42"], "price": 54, "quantity": null },
                    { "ids": ["prm_001|val_003"], "labels": ["44"], "price": 56, "quantity": null }
                  ]
                }
              }
            ]
          }
        ]
      }
    ],
    "logo": "",
    "bio": "",
    "banner": "",
    "offer": "",
    "loader": "",
    "font": "NotoSans",
    "google": "",
    "order": { "countryCode": "", "countryISOCode": "", "number": "", "platforms": [] },
    "analytics": 0,
    "animation": "none",
    "design": {
      "primary-color": 4294967295, "secondary-color": 4278190080,
      "title-color": 4278190080, "text-color": 4278190080,
      "category-primary": 4293980400, "category-secondary": 4278190080
    },
    "status": "active",
    "currency": "$",
    "feedback": true,
    "openclose": { "enabled": false, "hours": [] },
    "country-branch": { "enabled": false, "countries": [] },
    "social_media": { "enabled": false, "media": [] },
    "languages": { "lang0": { "name": "English", "code": "en", "active": true } }
  };

  localStorage.setItem('catalogue_payload', JSON.stringify(payload));
  initializeCatalogueUI();

  // ---- helpers (mirrors main.js) ----
  function argbToHex(argbInt) {
    if (!argbInt) return null;
    const hex = argbInt.toString(16).padStart(8, '0');
    return `#${hex.substring(2)}`;
  }
  function argbToHexWithOpacity(argbInt, alphaPercent = 100) {
    if (!argbInt) return null;
    const hex = argbInt.toString(16).padStart(8, '0');
    const colorHex = hex.substring(2);
    const alphaHex = Math.round((alphaPercent / 100) * 255).toString(16).padStart(2, '0');
    return `#${colorHex}${alphaHex}`;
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
  async function loadAnimation(content, animationName) {
    if (content['animation'] && content['animation'] != 'none') {
      if (!window.gsap) await loadScript('https://cdn.jsdelivr.net/npm/gsap@3.13.0/dist/gsap.min.js');
      if (!window.ScrollTrigger) await loadScript('https://cdn.jsdelivr.net/npm/gsap@3.13.0/dist/ScrollTrigger.min.js');
      if (window.gsap && window.ScrollTrigger) gsap.registerPlugin(ScrollTrigger);
      await loadScript(`js/${animationName}.js`);
    }
    if (content.loader && content.loader != '') {
      let loaderW = document.querySelector('.loader-wrap');
      let loader = document.querySelector('.loader');
      loaderW.classList.add('loader-wrap-visible');
      loader.setAttribute('src', `https://api.moonlinks.me${content.loader}`);
      setTimeout(function () {
        loaderW.classList.remove('loader-wrap-visible');
        if (typeof window.initAnimation === 'function' && content['animation'] && content['animation'] != 'none') { window.initAnimation(); }
      }, 3000);
    } else {
      if (typeof window.initAnimation === 'function' && content['animation'] && content['animation'] != 'none') { window.initAnimation(); }
    }
  }

  // ---- collect starred items across the whole catalogue ----
  function collectStarredItems(content) {
    const starred = [];
    for (const cat of content.categories) {
      for (const sub of cat.subcategories) {
        for (const item of sub.items) {
          if (item.is_active === 1 && item.starred === true) {
            starred.push({ item, categoryUuid: cat.uuid });
          }
        }
      }
    }
    return starred;
  }

  function resolveItemPriceLabel(item, currency) {
    const combos = item.pricing_config?.combinations || [];
    if (combos.length === 0) {
      return `${currency}${item.main_price}`;
    }
    const prices = combos.map(c => c.price ?? item.main_price);
    const min = Math.min(...prices);
    const max = Math.max(...prices);
    if (min === max) return `${currency}${min}`;
    return `<span class="price-from">From</span>${currency}${min}`;
  }

  function initializeCatalogueUI() {
    const content = JSON.parse(localStorage.getItem('catalogue_payload'));

    loadAnimation(content, content['animation']).catch(err => console.error('Animation load failed:', err));

    // logo
    const logo = document.querySelector('.logo');
    if (content['logo'] != '') {
      logo.classList.add('logo-visible');
      logo.setAttribute('src', `https://api.moonlinks.me${content['logo']}`);
    }
    // bio
    if (content['bio'] != '') {
      const bio = document.querySelector('.bio');
      let p = document.createElement('p');
      p.className = 'bio-text';
      p.innerText = content['bio'].toString();
      bio.appendChild(p);
    }
    // banner
    if (content['banner'] && content['banner'] != '') {
      const banner = document.querySelector('.banner');
      banner.classList.add('banner-visible');
      const bannerImg = document.querySelector('.banner img');
      bannerImg.setAttribute('src', `https://api.moonlinks.me${content['banner']}`);
      if (content['logo'] != '') logo.classList.add('logo-banner');
    }
    // offer
    if (content['offer'] != '') {
      const offer = document.querySelector('.offer');
      offer.classList.add('offer-visible');
      const primaryHexWithOpacity = argbToHexWithOpacity(content.design['primary-color'], 40);
      const style = document.createElement('style');
      style.innerHTML = `.offer { background-color: ${primaryHexWithOpacity}; }`;
      document.head.appendChild(style);
      const offerImg = document.querySelector('.offer-img');
      offerImg.setAttribute('src', `https://api.moonlinks.me/${content['offer']}`);
      offer.addEventListener('click', (e) => {
        if (e.target != offerImg) offer.classList.remove('offer-visible');
      });
    }
    // design tokens
    const root = document.documentElement;
    root.style.setProperty('--primary-color', argbToHex(content.design['primary-color']));
    root.style.setProperty('--secondary-color', argbToHex(content.design['secondary-color']));
    root.style.setProperty('--title-color', argbToHex(content.design['title-color']));
    root.style.setProperty('--text-color', argbToHex(content.design['text-color']));
    root.style.setProperty('--category-primary', argbToHex(content.design['category-primary']));
    root.style.setProperty('--category-secondary', argbToHex(content.design['category-secondary']));

    // ---- Starred / Featured rail ----
    const starredItems = collectStarredItems(content);
    if (starredItems.length > 0) {
      const wrap = document.querySelector('.starred-wrap');
      wrap.classList.remove('hidden');
      const scroll = document.querySelector('.starred-scroll');
      starredItems.forEach(({ item, categoryUuid }) => {
        const card = document.createElement('a');
        card.href = `catalogue?uuid=${categoryUuid}&item=${item.uuid}`;
        card.className = 'starred-card';

        const imgWrap = document.createElement('div');
        imgWrap.className = 'starred-img-wrap';
        const img = document.createElement('img');
        img.src = item.main_image_url ? `https://api.moonlinks.me${item.main_image_url}` : (content.logo ? `https://api.moonlinks.me${content.logo}` : '');
        imgWrap.appendChild(img);
        const ribbon = document.createElement('div');
        ribbon.className = 'starred-ribbon';
        ribbon.innerText = 'FEATURED';
        imgWrap.appendChild(ribbon);

        const info = document.createElement('div');
        info.className = 'starred-info';
        const h3 = document.createElement('h3');
        h3.innerText = item.title;
        const price = document.createElement('div');
        price.className = 'price';
        price.innerHTML = resolveItemPriceLabel(item, content.currency);
        info.append(h3, price);

        card.append(imgWrap, info);
        scroll.appendChild(card);
      });
    }

    // ---- Category grid ----
    const categoriesDiv = document.querySelector('.categories');
    for (const cat of content.categories) {
      let imageUrl;
      if (cat.image_url != '' && cat.image_url != null) {
        imageUrl = `https://api.moonlinks.me/${cat.image_url}`;
      } else if (cat.icon_key != '') {
        imageUrl = `https://cdn.moonlinks.me/category/${cat.icon_key}`;
      } else {
        imageUrl = 'images/box-021.svg';
      }

      let h2 = document.createElement('h2');
      h2.innerHTML = cat.title;

      let category = document.createElement('a');
      category.setAttribute('href', `catalogue?uuid=${cat.uuid}`);
      category.classList.add('category');

      if (imageUrl.toLowerCase().endsWith('.svg')) {
        fetch(imageUrl).then(response => response.text()).then(svgText => {
          let div = document.createElement('div');
          div.className = 'cat-svg-cont';
          div.innerHTML = svgText;
          category.appendChild(div);
          const svg = div.querySelector('svg');
          svg.querySelectorAll('path').forEach(p => p.setAttribute('fill', 'var(--category-secondary)'));
          category.appendChild(h2);
        });
      } else {
        let img = document.createElement('img');
        img.setAttribute('src', imageUrl);
        category.appendChild(img);
        category.appendChild(h2);
      }
      categoriesDiv.appendChild(category);
    }

    // ---- Social Media ----
    const socialmediaDiv = document.querySelector('.socialmedia');
    if (content.social_media.enabled == true) {
      const sortedMedia = [...content.social_media.media].sort((a, b) => a.order - b.order);
      for (const media of sortedMedia) {
        let icon = media.icon != '' ? media.icon : 'call-1.svg';
        let iconUrl = `https://cdn.moonlinks.me/media/${icon}`;
        fetch(iconUrl).then(response => response.text()).then(svgText => {
          let url = media.url;
          let div = document.createElement('div');
          div.className = 'media-link';
          div.onclick = function () { window.open(url, "_blank"); };
          div.innerHTML = svgText;
          socialmediaDiv.appendChild(div);
          const svg = div.querySelector('svg');
          svg.querySelectorAll('path').forEach(p => p.setAttribute('fill', 'var(--title-color)'));
        });
      }
    }

    // fonts
    let fontUrl = `https://cdn.moonlinks.me/fonts/${content.font}.woff2`;
    loadFont(content.font, fontUrl);

    // analytics
    if (content.analytics == 1) {
      fetch('https://api.moonlinks.me/api/catalogue/analytics', { method: "POST" });
    }

    // ---- Open / Close ----
    const opencloseDiv = document.querySelector('.openclose');
    if (content.openclose.enabled == true) {
      let title = document.createElement('h2');
      title.innerText = 'OPEN / CLOSE';
      let table = document.createElement('table');
      const today = new Date().toLocaleDateString('en-US', { weekday: 'long' });
      for (const hours of content.openclose.hours) {
        let tr = document.createElement('tr');
        let th = document.createElement('th');
        th.innerText = hours.day;
        let td = document.createElement('td');
        if (hours.from == null || hours.to == null) {
          td.innerText = 'Closed';
          tr.classList.add('closed');
        } else {
          td.innerText = `${hours.from} TO ${hours.to}`;
        }
        if (hours.day == today) tr.classList.add('today');
        tr.append(th, td);
        table.appendChild(tr);
      }
      opencloseDiv.append(title, table);
    }

    // ---- Feedback (wired to the catalogue feedback API) ----
    if (content.feedback == true) {
      const feedbackDiv = document.querySelector('.feedback');
      feedbackDiv.classList.remove('hidden');
      const stars = document.querySelectorAll('#starRating span');
      let selectedRating = 0;

      stars.forEach(star => {
        star.addEventListener('mouseover', () => highlightStars(parseInt(star.dataset.value)));
        star.addEventListener('mouseout', () => highlightStars(selectedRating));
        star.addEventListener('click', () => { selectedRating = parseInt(star.dataset.value); highlightStars(selectedRating); });
        star.addEventListener('touchstart', () => { selectedRating = parseInt(star.dataset.value); highlightStars(selectedRating); });
      });
      function highlightStars(rating) {
        stars.forEach(star => {
          const val = parseInt(star.dataset.value);
          star.classList.toggle('hover', val <= rating);
        });
      }

      const submitBtn = document.querySelector('.feedback .submit');
      const msgEl = document.querySelector('.feedback-msg');
      submitBtn.addEventListener('click', (e) => {
        e.preventDefault();
        const nameVal = document.querySelector('.feedback input[name="name"]').value.trim();
        const reviewVal = document.querySelector('.feedback #review').value.trim();

        if (selectedRating === 0) {
          msgEl.innerText = 'Please select a rating.';
          return;
        }
        // NOTE: endpoint is a placeholder - update once the Node route is written
        fetch('https://api.moonlinks.me/api/catalogue/feedback', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({ name: nameVal, rating: selectedRating, review: reviewVal })
        })
          .then(res => {
            if (!res.ok) throw new Error('Request failed');
            msgEl.innerText = 'Thank you for your feedback!';
            document.querySelector('.feedback input[name="name"]').value = '';
            document.querySelector('.feedback #review').value = '';
            selectedRating = 0;
            highlightStars(0);
          })
          .catch(() => { msgEl.innerText = 'Could not submit feedback, please try again.'; });
      });
    }

    // ---- Country Branch ----
    const countrybranchDiv = document.querySelector('.country-branch');
    if (content['country-branch'].enabled == true) {
      let title = document.createElement('h2');
      title.innerText = 'Our Branches';
      countrybranchDiv.appendChild(title);
      for (const country of content['country-branch'].countries) {
        let h3 = document.createElement('h3');
        h3.innerText = country.country_name;
        let branches = document.createElement('div');
        branches.className = 'branch';
        for (const branch of country.branches) {
          let branchLink = document.createElement('a');
          branchLink.setAttribute('target', '_blank');
          branchLink.setAttribute('rel', 'noopener');
          branchLink.innerHTML = branch.branch_name;
          branchLink.setAttribute('href', branch.branch_link);
          branches.appendChild(branchLink);
        }
        countrybranchDiv.append(h3, branches);
      }
    }

    // ---- translate (unchanged) ----
    if (Object.keys(content.languages).length > 1) {
      ensureTranslateContainer();
      const initialLang = getInitialLanguage(content);
      loadGoogleTranslate(initialLang, content).then(() => {
        waitForGoogleSelect(() => buildLanguageUI(content, initialLang));
      });
    }
  }

  // ===== LANGUAGE SYSTEM (unchanged from main.js) =====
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
          pageLanguage: content.languages.lang0.code,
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
      select.dispatchEvent(new Event("change", { bubbles: true }));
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
    setTimeout(() => { changeLanguage(initialLang); }, 300);
  }
});

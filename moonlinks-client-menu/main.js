document.addEventListener('DOMContentLoaded', () => {
  /* fetch('https://api.moonlinks.me/api/menu/menu-client')
.then(response => {
if (!response.ok) throw new Error('Network response was not ok');
return response.json();
})
.then(data => {
console.log('Menu payload:', data.payload);
localStorage.setItem('menu_payload', JSON.stringify(data.payload));
initializeMenuUI();
})
.catch(error => console.error('Error fetching menu:', error)); */

  const payload = {
    "categories": [
      {
        "uuid": "cat-food-001",
        "title": "Food test test test",
        "icon_key": "cat-icon-27.svg",
        "image_url": "",
        "subcategories": [
          {
            "uuid": "sub-food-burgers",
            "title": "Burgers test test test",
            "items": [
              {
                "uuid": "item-burger-classic",
                "title": "Classic Beef Burger",
                "description": "Juicy grilled beef patty with lettuce, tomato, and house sauce.",
                "main_image_url": "",
                "badges": [{ "type": "isNew", "value": true }],
                "is_active": 1,
                "display_order": 0,
                "types": [],
                "prices": [{ "uuid": "price-burger-1", "label": "Regular", "amount": 8.5 }],
                "images": []
              },
              {
                "uuid": "item-burger-cheese",
                "title": "Cheeseburger",
                "description": "Beef burger topped with melted cheddar cheese.",
                "main_image_url": "",
                "badges": [],
                "is_active": 1,
                "display_order": 1,
                "types": [
                  {
                    "backColor": 4292401218,
                    "textColor": 4294901502,
                    "title": "Cheese",
                    "uuid": "type-d228ade6-3d6f-49b2-8321-77ca171b4d01"
                  },
                  {
                    "backColor": 4292401218,
                    "textColor": 4294901502,
                    "title": "Cheese",
                    "uuid": "type-d228ade6-3d6f-49b2-8321-77ca171b4d01"
                  },
                  {
                    "backColor": 4292401218,
                    "textColor": 4294901502,
                    "title": "Cheese",
                    "uuid": "type-d228ade6-3d6f-49b2-8321-77ca171b4d01"
                  },
                  {
                    "backColor": 4292401218,
                    "textColor": 4294901502,
                    "title": "Cheese",
                    "uuid": "type-d228ade6-3d6f-49b2-8321-77ca171b4d01"
                  },
                  {
                    "backColor": 4292401218,
                    "textColor": 4294901502,
                    "title": "Cheese",
                    "uuid": "type-d228ade6-3d6f-49b2-8321-77ca171b4d01"
                  },
                ],
                "prices": [{ "uuid": "price-burger-2", "label": "Regular", "amount": 9 }, { "uuid": "price-burger-2", "label": "Large", "amount": 12 }, { "uuid": "price-burger-2", "label": "Supreme", "amount": 16 },],
                "images": []
              },
              {
                "uuid": "item-burger-chicken",
                "title": "Crispy Chicken Burger",
                "description": "Golden fried chicken breast with coleslaw.",
                "main_image_url": "",
                "badges": [{ "type": "offer", "value": true, "percent": 15 }],
                "is_active": 1,
                "display_order": 2,
                "types": [],
                "prices": [{ "uuid": "price-burger-3", "label": "Regular", "amount": 8 }],
                "images": []
              },
              {
                "uuid": "item-burger-veggie",
                "title": "Veggie Burger",
                "description": "Grilled vegetable patty with fresh greens.",
                "main_image_url": "",
                "badges": [],
                "is_active": 1,
                "display_order": 3,
                "types": [],
                "prices": [{ "uuid": "price-burger-4", "label": "Regular", "amount": 7.5 }],
                "images": []
              }
            ]
          },
          {
            "uuid": "sub-food-pizza",
            "title": "Pizza",
            "items": [
              {
                "uuid": "item-pizza-margherita",
                "title": "Margherita",
                "description": "Tomato sauce, mozzarella, and fresh basil.",
                "main_image_url": "",
                "badges": [],
                "is_active": 1,
                "display_order": 0,
                "types": [],
                "prices": [{ "uuid": "price-pizza-1", "label": "Medium", "amount": 10 }],
                "images": []
              },
              {
                "uuid": "item-pizza-pepperoni",
                "title": "Pepperoni",
                "description": "Mozzarella cheese with spicy pepperoni.",
                "main_image_url": "",
                "badges": [{ "type": "isNew", "value": true }],
                "is_active": 1,
                "display_order": 1,
                "types": [],
                "prices": [{ "uuid": "price-pizza-2", "label": "Medium", "amount": 11 }],
                "images": []
              },
              {
                "uuid": "item-pizza-bbq",
                "title": "BBQ Chicken",
                "description": "BBQ sauce, grilled chicken, and onions.",
                "main_image_url": "",
                "badges": [],
                "is_active": 1,
                "display_order": 2,
                "types": [],
                "prices": [{ "uuid": "price-pizza-3", "label": "Medium", "amount": 12 }],
                "images": []
              },
              {
                "uuid": "item-pizza-veggie",
                "title": "Vegetarian",
                "description": "Mixed vegetables with mozzarella cheese.",
                "main_image_url": "",
                "badges": [],
                "is_active": 1,
                "display_order": 3,
                "types": [],
                "prices": [{ "uuid": "price-pizza-4", "label": "Medium", "amount": 10.5 }],
                "images": []
              }
            ]
          }
        ]
      },
      {
        "uuid": "cat-drinks-001",
        "title": "Drinks",
        "icon_key": "",
        "image_url": "",
        "subcategories": [
          {
            "uuid": "sub-drinks-hot",
            "title": "Hot",
            "items": [
              {
                "uuid": "item-coffee-espresso",
                "title": "Espresso",
                "description": "Strong and rich espresso shot.",
                "main_image_url": "",
                "badges": [],
                "is_active": 1,
                "display_order": 0,
                "types": [],
                "prices": [{ "uuid": "price-coffee-1", "label": "Cup", "amount": 2 }],
                "images": []
              },
              {
                "uuid": "item-coffee-latte",
                "title": "Caffè Latte",
                "description": "Smooth espresso with steamed milk.",
                "main_image_url": "",
                "badges": [],
                "is_active": 1,
                "display_order": 1,
                "types": [],
                "prices": [{ "uuid": "price-coffee-2", "label": "Cup", "amount": 3 }],
                "images": []
              },
              {
                "uuid": "item-tea-black",
                "title": "Black Tea",
                "description": "Classic brewed black tea.",
                "main_image_url": "",
                "badges": [],
                "is_active": 1,
                "display_order": 2,
                "types": [],
                "prices": [{ "uuid": "price-tea-1", "label": "Cup", "amount": 1.5 }],
                "images": []
              },
              {
                "uuid": "item-hot-chocolate",
                "title": "Hot Chocolate",
                "description": "Creamy chocolate drink.",
                "main_image_url": "",
                "badges": [{ "type": "isNew", "value": true }],
                "is_active": 1,
                "display_order": 3,
                "types": [],
                "prices": [{ "uuid": "price-choco-1", "label": "Cup", "amount": 3 }],
                "images": []
              }
            ]
          }
        ]
      },
      {
        "uuid": "cat-desserts-001",
        "title": "Desserts",
        "icon_key": "",
        "image_url": "",
        "subcategories": [
          {
            "uuid": "sub-desserts-cakes",
            "title": "Cakes",
            "items": [
              {
                "uuid": "item-cake-chocolate",
                "title": "Chocolate Cake",
                "description": "Rich chocolate sponge with ganache.",
                "main_image_url": "",
                "badges": [],
                "is_active": 1,
                "display_order": 0,
                "types": [],
                "prices": [{ "uuid": "price-cake-1", "label": "Slice", "amount": 4 }],
                "images": []
              },
              {
                "uuid": "item-cake-cheesecake",
                "title": "Cheesecake",
                "description": "Creamy cheesecake with biscuit base.",
                "main_image_url": "",
                "badges": [],
                "is_active": 1,
                "display_order": 1,
                "types": [],
                "prices": [{ "uuid": "price-cake-2", "label": "Slice", "amount": 4.5 }],
                "images": []
              },
              {
                "uuid": "item-cake-carrot",
                "title": "Carrot Cake",
                "description": "Spiced carrot cake with cream cheese frosting.",
                "main_image_url": "",
                "badges": [],
                "is_active": 1,
                "display_order": 2,
                "types": [],
                "prices": [{ "uuid": "price-cake-3", "label": "Slice", "amount": 4 }],
                "images": []
              },
              {
                "uuid": "item-cake-redvelvet",
                "title": "Red Velvet",
                "description": "Classic red velvet cake with frosting.",
                "main_image_url": "",
                "badges": [{ "type": "offer", "value": true, "percent": 10 }],
                "is_active": 1,
                "display_order": 3,
                "types": [],
                "prices": [{ "uuid": "price-cake-4", "label": "Slice", "amount": 4.5 }],
                "images": []
              }
            ]
          }
        ]
      },
      {
        "uuid": "cat-sides-001",
        "title": "Sides",
        "icon_key": "",
        "image_url": "",
        "subcategories": [
          {
            "uuid": "sub-sides-snacks",
            "title": "Snacks",
            "items": [
              {
                "uuid": "item-fries",
                "title": "French Fries",
                "description": "Crispy golden fries.",
                "main_image_url": "",
                "badges": [],
                "is_active": 1,
                "display_order": 0,
                "types": [],
                "prices": [{ "uuid": "price-side-1", "label": "Regular", "amount": 3 }],
                "images": []
              },
              {
                "uuid": "item-onion-rings",
                "title": "Onion Rings",
                "description": "Battered onion rings.",
                "main_image_url": "",
                "badges": [],
                "is_active": 1,
                "display_order": 1,
                "types": [],
                "prices": [{ "uuid": "price-side-2", "label": "Regular", "amount": 3.5 }],
                "images": []
              },
              {
                "uuid": "item-nuggets",
                "title": "Chicken Nuggets",
                "description": "Crispy chicken nuggets.",
                "main_image_url": "",
                "badges": [],
                "is_active": 1,
                "display_order": 2,
                "types": [],
                "prices": [{ "uuid": "price-side-3", "label": "6 pcs", "amount": 4 }],
                "images": []
              },
              {
                "uuid": "item-mozzarella-sticks",
                "title": "Mozzarella Sticks",
                "description": "Fried mozzarella with dipping sauce.",
                "main_image_url": "",
                "badges": [{ "type": "isNew", "value": true }],
                "is_active": 1,
                "display_order": 3,
                "types": [],
                "prices": [{ "uuid": "price-side-4", "label": "6 pcs", "amount": 4.5 }],
                "images": []
              }
            ]
          }
        ]
      }
    ]
    ,
    /* "logo": "", */
    "google": "https://moonlinks.vip",
    "logo": "/menu_generator/clients/14/1000069122-1770275699710-1987.webp",
    "bio": "This is the restauran bio vetc v2uyc v2uycv 2vc 2hxc2cy cv ecu;eyvc uvc uevxbv jvxu etcoxf uerxv  ccx ryxcu dlivd jcveucx etuxe;oih jbecvc xredeol; gxe uedfcx ltu",
    "order": { "countryCode": "+1264", "countryISOCode": "AI", "number": "1111112", "platforms": [] },
    "design": {
      "primary-color": 4294638330,
      "secondary-color": 4278190080,
      "title-color": 4278190335,
      "text-color": 4291611852,
      "category-primary": 4294967295,
      "category-secondary": 4294644242
    },
    "banner": "/menu_generator/clients/14/1000584549-1770106033490-8810.webp",
    "inner-banner": "",
    "loader": "ccwc",
    "status": "inactive",
    "main_lang": "121212",
    "currency": "$",
    "feedback": true,
    "openclose": {
      "enabled": true,
      "hours": [
        {
          "day": "Monday",
          "from": "10:56 AM",
          "to": "10:56 AM"
        },
        {
          "day": "Tuesday",
          "from": "10:56 AM",
          "to": "10:56 AM"
        },
        {
          "day": "Wednesday",
          "from": "10:56 AM",
          "to": "10:56 AM"
        },
        {
          "day": "Thursday",
          "from": "10:56 AM",
          "to": "10:56 AM"
        },
        {
          "day": "Friday",
          "from": "10:56 AM",
          "to": "10:56 AM"
        },
        {
          "day": "Saturday",
          "from": "10:56 AM",
          "to": "10:56 AM"
        },
        {
          "day": "Sunday",
          "from": null,
          "to": null
        }
      ]
    },
    "country-branch": { "enabled": true, "countries": [{ "country_name": "test", "branches": [{ "branch_name": "34343", "branch_link": "3434", "branch_phone": { "countryCode": "+244", "countryISOCode": "AO", "number": "333444444", "platforms": [] } }] }] },
    "social_media": {
      "enabled": true,
      "media": [
        {
          "icon": "telegram-1.svg",
          "url": "1212",
          'order': 1
        },
        {
          "icon": "telegram-2.svg",
          "url": "2221",
          'order': 0
        }
      ]
    },
    "font": "franklin",
    "analytics": 1,
    'animation': '',
    "offer": "/menu_generator/clients/14/196x196-1769069622633-9498.webp",
    "languages": { "lang0": { "name": "english", "code": "en", "active": true }, "lang1": { "name": "arabic", "code": "ar", "active": true } }
  }
  localStorage.setItem('menu_payload', JSON.stringify(payload));
  initializeMenuUI()

  /* */
  function argbToHex(argbInt) {
    if (!argbInt) return null;

    const hex = argbInt.toString(16).padStart(8, '0');
    return `#${hex.substring(2)}`;
  }
  function argbToHexWithOpacity(argbInt, alphaPercent = 100) {
    if (!argbInt) return null;
    const hex = argbInt.toString(16).padStart(8, '0');
    const colorHex = hex.substring(2);
    const alphaHex = Math.round((alphaPercent / 100) * 255)
      .toString(16)
      .padStart(2, '0');
    return `#${colorHex}${alphaHex}`;
  }
  function loadFont(fontName, fontUrl) {
    const style = document.createElement('style');
    style.innerHTML = `
    @font-face {
      font-family: '${fontName}';
      src: url('${fontUrl}') format('woff2');
      font-display: swap;
    }
      :root {
    --app-font: '${fontName}';
  }

  html, body {
    font-family: var(--app-font), system-ui, -apple-system, BlinkMacSystemFont, sans-serif;
  }

  * {
    font-family: inherit;
  }
  `;
    document.head.appendChild(style);
  }
  function loadScript(src) {
    return new Promise((resolve, reject) => {
      const s = document.createElement('script');
      s.src = src;
      s.type = 'text/javascript';
      s.onload = resolve;
      s.onerror = reject;
      document.head.appendChild(s);
    });
  }

  async function loadAnimation(content, animationName) {
    if (content['animation'] && content['animation'] != 'none') {
      if (!window.gsap) {
        await loadScript('https://cdn.jsdelivr.net/npm/gsap@3.13.0/dist/gsap.min.js');
      }
      if (!window.ScrollTrigger) {
        await loadScript('https://cdn.jsdelivr.net/npm/gsap@3.13.0/dist/ScrollTrigger.min.js');
      }
      if (window.gsap && window.ScrollTrigger) {
        gsap.registerPlugin(ScrollTrigger);
      }
      await loadScript(`js/${animationName}.js`);
    }
    if (content.loader && content.loader != '') {
      let loaderW = document.querySelector('.loader-wrap')
      let loader = document.querySelector('.loader')
      loaderW.classList.add('loader-wrap-visible')
      loader.setAttribute('src', `https://api.moonlinks.me${content.loader}`)
      setTimeout(function () {
        loaderW.classList.remove('loader-wrap-visible')
        if (typeof window.initAnimation === 'function' && content['animation'] && content['animation'] != 'none') { window.initAnimation(); }
      }, 3000)
    } else { if (typeof window.initAnimation === 'function' && content['animation'] && content['animation'] != 'none') { window.initAnimation(); } }
  }
  function initializeMenuUI() {
    const content = JSON.parse(localStorage.getItem('menu_payload'));
    //animation

    loadAnimation(content, content['animation'])
      .catch(err => console.error('Animation load failed:', err));

    //logo
    const logo = document.querySelector('.logo')
    if (content['logo'] != '') {

      logo.classList.add('logo-visible')
      logo.setAttribute('src', `https://api.moonlinks.me${content['logo']}`)
    }
    //bio
    if (content['bio'] != '') {
      const bio = document.querySelector('.bio')
      let p = document.createElement('p')
      p.className = 'bio-text'
      p.innerText = content['bio'].toString()
      bio.appendChild(p)
    }
    //banner
    if (content['banner'] && content['banner'] != '') {
      const banner = document.querySelector('.banner')
      banner.classList.add('banner-visible')
      const bannerImg = document.querySelector('.banner img')
      bannerImg.setAttribute('src', `https://api.moonlinks.me${content['banner']}`)
      if (content['logo'] != '') {
        logo.classList.add('logo-banner')
      }
    }
    //offer
    if (content['offer'] != '') {
      const offer = document.querySelector('.offer')
      offer.classList.add('offer-visible')
      const primaryHexWithOpacity = argbToHexWithOpacity(content.design['primary-color'], 40);
      const style = document.createElement('style');
      style.innerHTML = `.offer { background-color: ${primaryHexWithOpacity}; }`;
      document.head.appendChild(style)
      const offerImg = document.querySelector('.offer-img')
      offerImg.setAttribute('src', `https://api.moonlinks.me/${content['offer']}`)
      offer.addEventListener('click', (e) => {
        if (e.target != offerImg) {
          offer.classList.remove('offer-visible')
        }
      })
    }
    //design
    const root = document.documentElement;
    root.style.setProperty('--primary-color', argbToHex(content.design['primary-color']));
    root.style.setProperty('--secondary-color', argbToHex(content.design['secondary-color']));
    root.style.setProperty('--title-color', argbToHex(content.design['title-color']));
    root.style.setProperty('--text-color', argbToHex(content.design['text-color']));
    root.style.setProperty('--category-primary', argbToHex(content.design['category-primary']));
    root.style.setProperty('--category-secondary', argbToHex(content.design['category-secondary']));
    //Category List
    const categoriesDiv = document.querySelector('.categories')
    for (const cat of content.categories) {
      let imageUrl
      if (cat.image_url != '' && cat.image_url != null) {
        imageUrl = `https://api.moonlinks.me/${cat.image_url}`
      } else if (cat.icon_key != '') {
        imageUrl = `https://cdn.moonlinks.me/category/${cat.icon_key}`
      } else {
        imageUrl = 'images/burger-021.svg'
      }

      let title = cat.title
      let h2 = document.createElement('h2')
      h2.innerHTML = title

      let category = document.createElement('a')
      category.setAttribute('href', `menu?uuid=${cat.uuid}`)
      category.classList.add('category')

      if (imageUrl.toLowerCase().endsWith('.svg')) {
        fetch(imageUrl).then(response => response.text()).then(svgText => {
          let div = document.createElement('div')
          div.className = 'cat-svg-cont'
          div.innerHTML = svgText
          category.appendChild(div)
          const svg = div.querySelector('svg');
          svg.querySelectorAll('path').forEach(p => p.setAttribute('fill', 'var(--category-secondary)'));
          category.appendChild(h2)
        })
      } else {
        let img = document.createElement('img')
        img.setAttribute('src', imageUrl)
        category.appendChild(img)
        category.appendChild(h2)
      }

      categoriesDiv.appendChild(category)
    }
    //Social Media
    const socialmediaDiv = document.querySelector('.socialmedia')
    if (content.social_media.enabled == true) {
      const sortedMedia = [...content.social_media.media].sort((a, b) => a.order - b.order);
      for (const media of sortedMedia) {
        let iconUrl
        let icon = media.icon != '' ? media.icon : 'call-1.svg'
        iconUrl = `https://cdn.moonlinks.me/media/${icon}`
        fetch(iconUrl).then(response => response.text()).then(svgText => {
          let url = media.url
          let div = document.createElement('div')
          div.className = 'media-link'
          div.onclick = function () { window.open(url, "_blank"); }
          div.innerHTML = svgText
          socialmediaDiv.appendChild(div)
          const svg = div.querySelector('svg');
          svg.querySelectorAll('path').forEach(p => p.setAttribute('fill', 'var(--title-color)'));
        })
      }
    }
    //fonts
    let font = content.font
    let fontUrl = `https://cdn.moonlinks.me/fonts/${font}.woff2`
    loadFont(font, fontUrl);

    //analytics
    let analytics = content.analytics
    if (analytics == 1) {
      fetch('https://api.moonlinks.me/api/menu/analytics', { method: "POST" })
    }
    //Open Close 
    const opencloseDiv = document.querySelector('.openclose')
    if (content.openclose.enabled == true) {
      let title = document.createElement('h2')
      title.innerText = 'OPEN / CLOSE'
      let table = document.createElement('table')
      const today = new Date().toLocaleDateString('en-US', { weekday: 'long' });
      for (const hours of content.openclose.hours) {
        let day = hours.day
        let from = hours.from
        let to = hours.to
        let tr = document.createElement('tr')
        let th = document.createElement('th')
        th.innerText = day
        let td = document.createElement('td')
        if (from == null || to == null) {
          td.innerText = 'Closed'
          tr.classList.add('closed')
        } else {
          td.innerText = `${from} TO ${to}`
        }
        if (day == today) {
          tr.classList.add('today')
        }
        tr.appendChild(th)
        tr.appendChild(td)
        table.appendChild(tr)
      }
      opencloseDiv.appendChild(title)
      opencloseDiv.appendChild(table)
    }
    //Feedback

    if (content.feedback == true) {
      const feedbackDiv = document.querySelector('.feedback')
      feedbackDiv.classList.remove('hidden')
      const stars = document.querySelectorAll('#starRating span');
      let selectedRating = 0;

      stars.forEach(star => {
        star.addEventListener('mouseover', () => {
          const val = parseInt(star.dataset.value);
          highlightStars(val);
        });
        star.addEventListener('mouseout', () => {
          highlightStars(selectedRating);
        });
        star.addEventListener('click', () => {
          selectedRating = parseInt(star.dataset.value);
        });
        star.addEventListener('touchstart', () => {
          selectedRating = parseInt(star.dataset.value);
        });
      });
      function highlightStars(rating) {
        stars.forEach(star => {
          const val = parseInt(star.dataset.value);
          if (val <= rating) {
            star.classList.add('hover');
          } else {
            star.classList.remove('hover');
          }
        });
      }
    }
    //Country Branch
    const countrybranchDiv = document.querySelector('.country-branch')
    if (content['country-branch'].enabled == true) {
      let title = document.createElement('h2')
      title.innerText = 'Our Branches'
      countrybranchDiv.appendChild(title)
      for (const country of content['country-branch'].countries) {
        let h2 = document.createElement('h3')
        h2.innerText = country.country_name
        let branches = document.createElement('div')
        branches.className = 'branch'
        for (const branch of country.branches) {
          let branchLink = document.createElement('a')
          branchLink.setAttribute('target', '_blank')
          branchLink.setAttribute('rel', 'noopener')
          branchLink.innerHTML = branch.branch_name
          branchLink.setAttribute('href', branch.branch_link)
          branches.appendChild(branchLink)
        }
        countrybranchDiv.appendChild(h2)
        countrybranchDiv.appendChild(branches)
      }
    }
    //translate
    if (Object.keys(content.languages).length > 1) {
      ensureTranslateContainer();

      const initialLang = getInitialLanguage(content);
      loadGoogleTranslate(initialLang, content).then(() => {
        waitForGoogleSelect(() => {
          buildLanguageUI(content, initialLang);
        });
      });
    }
  }
  // ===== LANGUAGE SYSTEM (GOOGLE TRANSLATE + CUSTOM UI) =====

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
      if (window.google && window.google.translate) {
        resolve();
        return;
      }

      window.googleTranslateElementInit = function () {
        new google.translate.TranslateElement(
          {
            pageLanguage: content.languages.lang0.code,
            includedLanguages: Object.values(content.languages)
              .map(l => l.code)
              .join(","),
            autoDisplay: false
          },
          "google_translate_element"
        );
        resolve();
      };

      const script = document.createElement("script");
      script.src =
        "https://translate.google.com/translate_a/element.js?cb=googleTranslateElementInit";
      script.async = true;

      document.body.appendChild(script);
    });
  }

  function getGoogleSelect() {
    return document.querySelector(".goog-te-combo");
  }

  function waitForGoogleSelect(callback) {
    const interval = setInterval(() => {
      const select = getGoogleSelect();

      if (select && select.options.length > 1) {
        clearInterval(interval);
        callback(select)
      }
    }, 100);
  }

  function changeLanguage(langCode) {
    const apply = (select) => {
      select.value = langCode;
      select.dispatchEvent(new Event("change", { bubbles: true }));

      localStorage.setItem("selected_lang", langCode);

      const btn = document.getElementById("current-lang");
      /*  if (btn) {
         btn.innerText = langCode.toUpperCase() + " ▼";
       } */
    };

    const select = getGoogleSelect();

    if (select) {
      apply(select);
    } else {
      waitForGoogleSelect(apply);
    }
  }

  function buildLanguageUI(content, initialLang) {
    if (document.getElementById("lang-switcher")) return;

    const wrapper = document.createElement("div");
    wrapper.id = "lang-switcher";

    wrapper.innerHTML = `
    <button id="current-lang">Language ▼</button>
    <div id="lang-menu" style="display:none;"></div>
  `;

    document.body.appendChild(wrapper);

    const menu = document.getElementById("lang-menu");
    const button = document.getElementById("current-lang");

    // Build language buttons
    Object.values(content.languages).forEach((lang) => {
      if (!lang.active) return;

      const btn = document.createElement("button");
      btn.innerText = lang.name;

      btn.onclick = () => changeLanguage(lang.code);
      menu.appendChild(btn);
    });
    button.onclick = () => {
      menu.style.display =
        menu.style.display === "block" ? "none" : "block";
    };
    setTimeout(() => {
      changeLanguage(initialLang);
    }, 300);
  }

})
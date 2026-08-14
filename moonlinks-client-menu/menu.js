document.addEventListener('DOMContentLoaded', () => {
        const content=JSON.parse(localStorage.getItem('menu_payload'))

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
                        pageLanguage: initialLang,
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
            script.src = "https://translate.google.com/translate_a/element.js?cb=googleTranslateElementInit";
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
                callback(select);
            }
        }, 100);
    }
    
    function changeLanguage(langCode) {
        const apply = (select) => {
            select.value = langCode;
            select.dispatchEvent(new Event("change"));
            localStorage.setItem("selected_lang", langCode);
            
            const btn = document.getElementById("current-lang");
            /* if (btn) {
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
        
        Object.values(content.languages).forEach((lang) => {
            if (!lang.active) return;
            
            const btn = document.createElement("button");
            btn.innerText = lang.name;
            btn.onclick = () => changeLanguage(lang.code);
            menu.appendChild(btn);
        });
        
        button.onclick = () => {
            menu.style.display = menu.style.display === "block" ? "none" : "block";
        };
    }
    
    // Initialize language system if multiple languages exist
    if (content.languages && Object.keys(content.languages).length > 1) {
        ensureTranslateContainer();
        const initialLang = content.languages.lang0.code;
        
        loadGoogleTranslate(initialLang, content).then(() => {
            waitForGoogleSelect(() => {
                buildLanguageUI(content, initialLang);
                // CRITICAL: Apply the saved language after UI is built
                const savedLang = localStorage.getItem("selected_lang");
                if (savedLang && savedLang !== initialLang) {
                    changeLanguage(savedLang);
                }
            });
        });
    }

        
  const params = new URLSearchParams(window.location.search);
  const categoryUuid = params.get('uuid');
          const categoryA=content.categories.find(c=>c.uuid===categoryUuid)
          document.querySelector('#title').innerText=`${categoryA.title} | MOON LINKS`
    if (!categoryUuid || !content || !content.categories) {
        window.location.href = '../';
        return;
    }
function argbToHex(argbInt) {
  if (!argbInt) return null;

  const hex = argbInt.toString(16).padStart(8, '0');
  return `#${hex.substring(2)}`;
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

async function loadAnimation(animationName) {
  // Load GSAP core if not present
  if (!window.gsap) {
    await loadScript('https://cdn.jsdelivr.net/npm/gsap@3.13.0/dist/gsap.min.js');
  }
  if (!window.ScrollTrigger) {
    await loadScript('https://cdn.jsdelivr.net/npm/gsap@3.13.0/dist/ScrollTrigger.min.js');
  }
  if (window.gsap && window.ScrollTrigger) {
    gsap.registerPlugin(ScrollTrigger);
  }
  await loadScript(`js/${animationName}-2.js`);
  if (typeof window.initAnimation === 'function') {
    window.initAnimation();
  }
}
const root = document.documentElement;
  
    root.style.setProperty('--primary-color', argbToHex(content.design['primary-color']));
    root.style.setProperty('--secondary-color', argbToHex(content.design['secondary-color']));
    root.style.setProperty('--title-color', argbToHex(content.design['title-color']));
    root.style.setProperty('--text-color', argbToHex(content.design['text-color']));
    root.style.setProperty('--category-primary', argbToHex(content.design['category-primary']));
    root.style.setProperty('--category-secondary', argbToHex(content.design['category-secondary']));
    //logo
    const logo=document.querySelector('.logo')
    if(content['logo']!=''){
    logo.classList.add('logo-visible')
    logo.setAttribute('src',`https://api.moonlinks.me${content['logo']}`)
    }  
    //fonts
  let font=content.font
  let fontUrl=`https://cdn.moonlinks.me/fonts/${font}.woff2`
  loadFont(font, fontUrl);
    //animation
    if(content['animation'] && content['animation']!='none'){
   loadAnimation(content['animation'])
    .catch(err => console.error('Animation load failed:', err));
}
    //inner banner
    if(content['inner-banner'] && content['inner-banner']!=''){
    const banner=document.querySelector('.banner')
    banner.classList.add('banner-visible')
    const bannerImg=document.querySelector('.banner img')
    bannerImg.setAttribute('src',`https://api.moonlinks.me${content['inner-banner']}`)
   if(content['logo']!=''){
    logo.classList.add('logo-banner')}
    }
    //category 
  const categorySwiper=document.querySelector('.category-swiper .swiper-wrapper')
  for(const category of content.categories){
     let item=document.createElement('div')
     item.classList.add('swiper-slide')
     item.onclick = () => {
       window.location.href = `menu?uuid=${category.uuid}`;
     };
     if(category.uuid===categoryUuid){item.classList.add('cat-active')}
     let url
     if(category.image_url!='' && category.image_url!=null){
      
          url=`https://api.moonlinks.me${category.image_url}`
     }else if(category.icon_key!=''){
          url=`https://cdn.moonlinks.me/category/${category.icon_key}`
     }else{
          url='images/burger-021.svg'
     }
     let h2=document.createElement('h2')
     h2.innerText=category.title
     const div=document.createElement('div')
     div.classList.add('category-container')
     if(url.toLowerCase().endsWith('.svg')){
      fetch(url).then(response=>response.text()).then(svgText=>{
        div.innerHTML=svgText
        const svg = div.querySelector('svg')
        svg.classList.add('cat-svg-cont')
        div.appendChild(svg)
        div.querySelectorAll('path').forEach(p => p.setAttribute('fill', 'var(--category-secondary)'));
        div.appendChild(h2)
      })
    }else{
      let image=document.createElement('img')
     image.setAttribute('src',url)
     div.appendChild(image)
     div.appendChild(h2)
    }
     item.appendChild(div)
     categorySwiper.appendChild(item)
      requestAnimationFrame(() => {
        const categorySwiper =new Swiper('.category-swiper', {
            slidesPerView: 4,
            spaceBetween: 10,
            freeMode: true,
            grabCursor: true,
            breakpoints:{
              600:{
                slidesPerView:4,
                spaceBetween: 10,
              },
              1024:{
                slidesPerView:5
              },
            }
        });
    const slides = document.querySelectorAll('.category-swiper .swiper-slide');
    const activeIndex = Array.from(slides).findIndex(s => s.classList.contains('cat-active'));
    if (activeIndex > 0) {
        categorySwiper.slideTo(activeIndex, 0); 
    }
    });
  }
 const itemsContainer = document.querySelector('.items');

function renderItems(subcategory) {
  itemsContainer.innerHTML = '';
  subcategory.items
    .filter(item => item.is_active === 1)
    .sort((a, b) => a.display_order - b.display_order)
    .forEach(item => {
      const card = document.createElement('div');
      card.className = 'menu-item';
      const imageCont = document.createElement('div');
      imageCont.className = 'item-image';

      // Image
       const swiper=document.createElement('div')
          swiper.classList.add('swiper')
          swiper.classList.add('item-swiper')
          swiper.classList.add(item.uuid)
          const swiperWrap=document.createElement('div')
          swiperWrap.className='swiper-wrapper'
          const mainImage=document.createElement('div')
          mainImage.className='swiper-slide'
          const mainImgTag = document.createElement('img');
mainImgTag.src = item.main_image_url
    ? `https://api.moonlinks.me${item.main_image_url}`
    : `https://api.moonlinks.me${content['logo']}`;

mainImage.appendChild(mainImgTag);
          swiperWrap.appendChild(mainImage)
          if(item.images.length>0){
          item.images.forEach(image => {
               let slide=document.createElement('div')
               slide.className='swiper-slide'
               slide.innerHTML=`<img src='https://api.moonlinks.me${image}'/>`

             swiperWrap.appendChild(slide)
          });
    }
    swiper.appendChild(swiperWrap)
    const pagination=document.createElement('div')
    pagination.className='swiper-pagination'
    swiper.appendChild(pagination)
    imageCont.appendChild(swiper)
    requestAnimationFrame(() => {
        new Swiper(swiper, {
            slidesPerView: 1,
            loop: true,
            pagination: { el: `.item-swiper .swiper-pagination`, clickable: true },
         
        });
    });
      // Title
      const title = document.createElement('h3');
      title.innerText = item.title;

      // Description
      const desc = document.createElement('div');
      desc.classList.add('desc')
      desc.innerText = 'View Ingrediants';
desc.onclick = () => zoomItems(item);
      // Badges

      item.badges.forEach(badge => {
        if (!badge.value) return;

        const span = document.createElement('span');
        span.className = `badge badge-${badge.type}`;

        if (badge.type === 'offer') {
          span.innerText = `${badge.percent}%`;
        } else {
          span.innerText = 'NEW';
        }

        imageCont.appendChild(span);
      });


      const contentCont = document.createElement('div');
      contentCont.className = 'item-content';
      // Types
      const typeWrap = document.createElement('div');
      typeWrap.className = 'types';
      const typeSwiper=document.createElement('div')
      typeSwiper.className='swiper'
      const typeSwiperWrapper=document.createElement('div')
      typeSwiperWrapper.className='swiper-wrapper'
      item.types.forEach(type => {
        const swiperItem=document.createElement('div')
        swiperItem.className='swiper-slide'
        const t = document.createElement('span');
        t.className = 'type';
        t.innerText = type.title;
        t.style.backgroundColor = argbToHex(type.backColor);
        t.style.color = argbToHex(type.textColor);

        swiperItem.appendChild(t);
        typeSwiperWrapper.appendChild(swiperItem);
      });
      typeSwiper.appendChild(typeSwiperWrapper)
      typeWrap.appendChild(typeSwiper);
       new Swiper(typeSwiper, {
            freeMode: true,
            grabCursor: true,
            slidesPerView: 'auto',
           spaceBetween: 10,
          
        });
      // Prices
      const priceWrap = document.createElement('div');
      priceWrap.className = 'prices';
      const priceSwiper=document.createElement('div')
      priceSwiper.className='swiper'
      const priceSwiperWrapper=document.createElement('div')
      priceSwiperWrapper.className='swiper-wrapper'
      item.prices.forEach(price => {
        const swiperItem=document.createElement('div')
        swiperItem.className='swiper-slide'
        const p = document.createElement('div');
        p.className = 'price';
        p.innerHTML = `${price.label} \x20 ${price.amount}${content.currency}`;
        swiperItem.appendChild(p);
        priceSwiperWrapper.appendChild(swiperItem);
      });
      priceSwiper.appendChild(priceSwiperWrapper)
      priceWrap.appendChild(priceSwiper);
       new Swiper(priceSwiper, {
            freeMode: true,
            grabCursor: true,
            slidesPerView: 'auto',
            spaceBetween: 10,
          
        });
      //zoom
      const zoomIcon=document.createElement('div')
      zoomIcon.innerHTML=`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 640"><path fill="var(--secondary-color)" d="M480 272C480 317.9 465.1 360.3 440 394.7L566.6 521.4C579.1 533.9 579.1 554.2 566.6 566.7C554.1 579.2 533.8 579.2 521.3 566.7L394.7 440C360.3 465.1 317.9 480 272 480C157.1 480 64 386.9 64 272C64 157.1 157.1 64 272 64C386.9 64 480 157.1 480 272zM272 416C351.5 416 416 351.5 416 272C416 192.5 351.5 128 272 128C192.5 128 128 192.5 128 272C128 351.5 192.5 416 272 416z"/></svg>`
      zoomIcon.className='zoom'
      zoomIcon.onclick=()=>{zoomItems(item)}

      const addToCart=document.createElement('div')
            addToCart.innerHTML=`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 640"><path fill="var(--secondary-color)" d="M0 72C0 58.7 10.7 48 24 48L69.3 48C96.4 48 119.6 67.4 124.4 94L124.8 96L537.5 96C557.5 96 572.6 114.2 568.9 133.9L537.8 299.8C532.1 330.1 505.7 352 474.9 352L171.3 352L176.4 380.3C178.5 391.7 188.4 400 200 400L456 400C469.3 400 480 410.7 480 424C480 437.3 469.3 448 456 448L200.1 448C165.3 448 135.5 423.1 129.3 388.9L77.2 102.6C76.5 98.8 73.2 96 69.3 96L24 96C10.7 96 0 85.3 0 72zM160 528C160 501.5 181.5 480 208 480C234.5 480 256 501.5 256 528C256 554.5 234.5 576 208 576C181.5 576 160 554.5 160 528zM384 528C384 501.5 405.5 480 432 480C458.5 480 480 501.5 480 528C480 554.5 458.5 576 432 576C405.5 576 384 554.5 384 528zM336 142.4C322.7 142.4 312 153.1 312 166.4L312 200L278.4 200C265.1 200 254.4 210.7 254.4 224C254.4 237.3 265.1 248 278.4 248L312 248L312 281.6C312 294.9 322.7 305.6 336 305.6C349.3 305.6 360 294.9 360 281.6L360 248L393.6 248C406.9 248 417.6 237.3 417.6 224C417.6 210.7 406.9 200 393.6 200L360 200L360 166.4C360 153.1 349.3 142.4 336 142.4z"/></svg>`
      addToCart.className='add-to-cart'
      addToCart.onclick=()=>{addItemToCart(item,0);}

      contentCont.append(title, desc, typeWrap, priceWrap,addToCart)
      imageCont.appendChild(zoomIcon)
      card.append(imageCont,contentCont);
      itemsContainer.appendChild(card);
    });
}

let activeSubcategory = null;

  const subCategoryClicked = (item, subcategory) => {
  const allSub = document.querySelectorAll(
    '.subcategory-swiper .swiper-wrapper .swiper-slide'
  );

  allSub.forEach(sub => sub.classList.remove('sub-active'));
  item.classList.add('sub-active');
  activeSubcategory=subcategory
  renderItems(subcategory);
};
function renderFilteredItems(subcategory, searchText) {
  let itemsToFilter = [];

  if (subcategory.title === 'All' && subcategory.subcategories) {
    // Flatten all items from all subcategories
    subcategory.subcategories.forEach(sub => {
      itemsToFilter = itemsToFilter.concat(sub.items);
    });
  } else {
    itemsToFilter = subcategory.items || [];
  }

  const filteredItems = itemsToFilter.filter(item =>
    item.title.toLowerCase().includes(searchText.toLowerCase())
  );

  if (filteredItems.length === 0) {
    document.querySelector('.items').innerHTML = `<h2>NO ITEMS FOUND</h2>`;
    return;
  }

  // Render filtered items
  document.querySelector('.items').innerHTML = '';
  filteredItems
    .filter(item => item.is_active === 1)
    .sort((a, b) => a.display_order - b.display_order)
    .forEach(item => renderItemCard(item));
}

const zoomContainer=document.querySelector('.zoom-container')
zoomContainer.addEventListener('click',function(e){
    const zoomedContent = document.querySelector('.zoomed-content');
    if (!zoomedContent.contains(e.target)) {
        zoomContainer.classList.remove('zoom-active');
        zoomContainer.innerHTML=''
    }
})
const searchInput = document.querySelector('.search-bar');
searchInput.addEventListener('input', () => {
  const value = searchInput.value.trim().toLowerCase();
  if (!activeSubcategory) return;

  if (value.length < 1) {
    // If ALL is active → re-render ALL items
    if (activeSubcategory.title === 'All') {
      const itemsContainer = document.querySelector('.items');
      itemsContainer.innerHTML = '';

      activeSubcategory.subcategories.forEach(sub => {
        const h3 = document.createElement('h3');
        h3.innerText = sub.title;
        itemsContainer.appendChild(h3);

        sub.items
          .filter(item => item.is_active === 1)
          .sort((a, b) => a.display_order - b.display_order)
          .forEach(item => renderItemCard(item));
      });
    } else {
      // Normal subcategory
      renderItems(activeSubcategory);
    }
    return;
  }

  renderFilteredItems(activeSubcategory, value);
});

function zoomItems(item){
     const zoomContainer=document.querySelector('.zoom-container')
     zoomContainer.classList.toggle('zoom-active')
     if(zoomContainer.classList.contains('zoom-active')){
          const div=document.createElement('div')
          div.className='zoomed-content'
          const swiper=document.createElement('div')
          swiper.classList.add('swiper')
          swiper.classList.add('zoom-swiper')
          const swiperWrap=document.createElement('div')
          swiperWrap.className='swiper-wrapper'
          const mainImage=document.createElement('div')
          mainImage.className='swiper-slide'
          const mainImgTag = document.createElement('img');
mainImgTag.src = item.main_image_url
    ? `https://api.moonlinks.me${item.main_image_url}`
    : `https://api.moonlinks.me${content['logo']}`;

mainImage.appendChild(mainImgTag);
          swiperWrap.appendChild(mainImage)
          if(item.images.length>0){
          item.images.forEach(image => {
               let slide=document.createElement('div')
               slide.className='swiper-slide'
               slide.innerHTML=`<img src='https://api.moonlinks.me${image}'/>`

             swiperWrap.appendChild(slide)
          });
    }
          swiper.appendChild(swiperWrap)
          const title=document.createElement('h3')
          title.innerText=item.title
          
      // Description
      const desc = document.createElement('p');
      desc.innerText = item.description || '';

      // Badges
      item.badges.forEach(badge => {
        if (!badge.value) return;

        const span = document.createElement('span');
        span.className = `badge badge-${badge.type}`;

        if (badge.type === 'offer') {
          span.innerText = `${badge.percent}%`;
        } else {
          span.innerText = 'NEW';
        }
        swiper.appendChild(span);
      });
const typeWrap = document.createElement('div');
      typeWrap.className = 'types';
      item.types.forEach(type => {
        const t = document.createElement('span');
        t.className = 'type';
        t.innerText = type.title;
        t.style.backgroundColor = argbToHex(type.backColor);
        t.style.color = argbToHex(type.textColor);

        typeWrap.appendChild(t);
      });

      // Prices
      const priceWrap = document.createElement('div');
      priceWrap.className = 'prices';

      item.prices.forEach(price => {
        const p = document.createElement('div');
        p.className = 'price';
        p.innerHTML = `<strong>${price.label} </strong> <span>${price.amount} ${content.currency}</span>`;
        priceWrap.appendChild(p);
      });
      const pagination=document.createElement('div')
      pagination.classList.add('swiper-pagination')
      swiper.appendChild(pagination) 
      const addToCart=document.createElement('div')
      addToCart.innerHTML=`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 640"><path fill="var(--secondary-color)" d="M0 72C0 58.7 10.7 48 24 48L69.3 48C96.4 48 119.6 67.4 124.4 94L124.8 96L537.5 96C557.5 96 572.6 114.2 568.9 133.9L537.8 299.8C532.1 330.1 505.7 352 474.9 352L171.3 352L176.4 380.3C178.5 391.7 188.4 400 200 400L456 400C469.3 400 480 410.7 480 424C480 437.3 469.3 448 456 448L200.1 448C165.3 448 135.5 423.1 129.3 388.9L77.2 102.6C76.5 98.8 73.2 96 69.3 96L24 96C10.7 96 0 85.3 0 72zM160 528C160 501.5 181.5 480 208 480C234.5 480 256 501.5 256 528C256 554.5 234.5 576 208 576C181.5 576 160 554.5 160 528zM384 528C384 501.5 405.5 480 432 480C458.5 480 480 501.5 480 528C480 554.5 458.5 576 432 576C405.5 576 384 554.5 384 528zM336 142.4C322.7 142.4 312 153.1 312 166.4L312 200L278.4 200C265.1 200 254.4 210.7 254.4 224C254.4 237.3 265.1 248 278.4 248L312 248L312 281.6C312 294.9 322.7 305.6 336 305.6C349.3 305.6 360 294.9 360 281.6L360 248L393.6 248C406.9 248 417.6 237.3 417.6 224C417.6 210.7 406.9 200 393.6 200L360 200L360 166.4C360 153.1 349.3 142.4 336 142.4z"/></svg>`
      addToCart.className='zoom-add-to-cart'
      addToCart.onclick=()=>{addItemToCart(item, 0);}
          div.append(swiper,title,desc,typeWrap,priceWrap,addToCart)
          zoomContainer.appendChild(div)
          requestAnimationFrame(() => {
        new Swiper('.zoom-swiper', {
            slidesPerView: 1,
            spaceBetween: 10,
            loop: true,
            autoplay: { delay: 2000, disableOnInteraction: false },
            pagination: { el: '.swiper-pagination', clickable: true }
        });
    });
   
      
     }
}
  //sub category 
  const subcategorySwiper=document.querySelector('.subcategory-swiper .swiper-wrapper')
  const category=content.categories.find(c=>c.uuid===categoryUuid)
  if (category.subcategories && category.subcategories.length > 1) {
  let allSlide = document.createElement('div');
allSlide.classList.add('swiper-slide');
allSlide.innerHTML = `<h3>All</h3>`;
allSlide.onclick = () => {
  // Remove active state from other subcategories
  const allSub = document.querySelectorAll(
    '.subcategory-swiper .swiper-wrapper .swiper-slide'
  );
  allSub.forEach(sub => sub.classList.remove('sub-active'));
  allSlide.classList.add('sub-active');

  // Clear items container once
  const items = document.querySelector('.items');
  items.innerHTML = '';

  // Loop through each subcategory
  category.subcategories.forEach(sub => {
    // Subcategory title
    const h3 = document.createElement('h3');
    h3.innerText = sub.title;
    items.appendChild(h3);

    // Render each item individually
    sub.items
      .filter(item => item.is_active === 1)
      .sort((a, b) => a.display_order - b.display_order)
      .forEach(item => renderItemCard(item)); // use your item render function
  });

  // Set activeSubcategory so search still works
  activeSubcategory = { title: 'All', subcategories: category.subcategories };
};

subcategorySwiper.appendChild(allSlide);}
function renderItemCard(item) {
  const card = document.createElement('div');
  card.className = 'menu-item';
  let uuid=item.uuid
  card.setAttribute('id',uuid)
  const imageCont = document.createElement('div');
  imageCont.className = 'item-image';

  // Image swiper
  const swiper = document.createElement('div');
  swiper.classList.add('swiper', 'item-swiper', item.uuid);
  const swiperWrap = document.createElement('div');
  swiperWrap.className = 'swiper-wrapper';

  const mainImage = document.createElement('div');
  mainImage.className = 'swiper-slide';
  const mainImgTag = document.createElement('img');
  mainImgTag.src = item.main_image_url
    ? `https://api.moonlinks.me${item.main_image_url}`
    : `https://api.moonlinks.me${content['logo']}`;
  mainImage.appendChild(mainImgTag);
  swiperWrap.appendChild(mainImage);

  if (item.images.length > 0) {
    item.images.forEach(image => {
      const slide = document.createElement('div');
      slide.className = 'swiper-slide';
      slide.innerHTML = `<img src='https://api.moonlinks.me${image}'/>`;
      swiperWrap.appendChild(slide);
    });
  }

  swiper.appendChild(swiperWrap);
  const pagination = document.createElement('div');
  pagination.className = 'swiper-pagination';
  swiper.appendChild(pagination);
  imageCont.appendChild(swiper);

  requestAnimationFrame(() => {
    new Swiper(swiper, {
      slidesPerView: 1,
      loop: true,
      pagination: { el: `.item-swiper .swiper-pagination`, clickable: true },
    });
  });

  // Title
  const title = document.createElement('h3');
  title.innerText = item.title;

  // Description
  const desc = document.createElement('div');
  desc.classList.add('desc')
  desc.innerText = 'View Ingrediants';
  desc.onclick = () => zoomItems(item);

  // Badges
  item.badges.forEach(badge => {
    if (!badge.value) return;
    const span = document.createElement('span');
    span.className = `badge badge-${badge.type}`;
    span.innerText = badge.type === 'offer' ? `${badge.percent}%` : 'NEW';
    imageCont.appendChild(span);
  });

  // Types
  const typeWrap = document.createElement('div');
  typeWrap.className = 'types';
  const typeSwiper = document.createElement('div');
  typeSwiper.classList.add('swiper');
  const typeSwiperWrapper = document.createElement('div');
  typeSwiperWrapper.className = 'swiper-wrapper';
  item.types.forEach(type => {
    const swiperItem = document.createElement('div');
    swiperItem.className = 'swiper-slide';
    const t = document.createElement('span');
    t.className = 'type';
    t.innerText = type.title;
    t.style.backgroundColor = argbToHex(type.backColor);
    t.style.color = argbToHex(type.textColor);
    swiperItem.appendChild(t);
    typeSwiperWrapper.appendChild(swiperItem);
  });
  typeSwiper.appendChild(typeSwiperWrapper);
  typeWrap.appendChild(typeSwiper);

  new Swiper(typeSwiper, {
    freeMode: true,
    grabCursor: true,
    slidesPerView: 'auto',
    spaceBetween: 10,
  });

  // Prices
  const priceWrap = document.createElement('div');
  priceWrap.className = 'prices';
  const priceSwiper = document.createElement('div');
  priceSwiper.className = 'swiper';
  const priceSwiperWrapper = document.createElement('div');
  priceSwiperWrapper.className = 'swiper-wrapper';
  item.prices.forEach(price => {
    const swiperItem = document.createElement('div');
    swiperItem.className = 'swiper-slide';
    const p = document.createElement('div');
    p.className = 'price';
    p.innerHTML = `${price.label} \x20 ${price.amount}${content.currency}`;
    swiperItem.appendChild(p);
    priceSwiperWrapper.appendChild(swiperItem);
  });
  priceSwiper.appendChild(priceSwiperWrapper);
  priceWrap.appendChild(priceSwiper);
  new Swiper(priceSwiper, {
    freeMode: true,
    grabCursor: true,
    slidesPerView: 'auto',
    spaceBetween: 10,
    
  });

  // Zoom
  const zoomIcon = document.createElement('div');
  zoomIcon.innerHTML = `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 640"><path fill="var(--secondary-color)" d="M480 272C480 317.9 465.1 360.3 440 394.7L566.6 521.4C579.1 533.9 579.1 554.2 566.6 566.7C554.1 579.2 533.8 579.2 521.3 566.7L394.7 440C360.3 465.1 317.9 480 272 480C157.1 480 64 386.9 64 272C64 157.1 157.1 64 272 64C386.9 64 480 157.1 480 272zM272 416C351.5 416 416 351.5 416 272C416 192.5 351.5 128 272 128C192.5 128 128 192.5 128 272C128 351.5 192.5 416 272 416z"/></svg>`;
  zoomIcon.className = 'zoom';
  zoomIcon.onclick = () => zoomItems(item);
 const addToCart=document.createElement('div')
            addToCart.innerHTML=`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 640"><path fill="var(--secondary-color)" d="M0 72C0 58.7 10.7 48 24 48L69.3 48C96.4 48 119.6 67.4 124.4 94L124.8 96L537.5 96C557.5 96 572.6 114.2 568.9 133.9L537.8 299.8C532.1 330.1 505.7 352 474.9 352L171.3 352L176.4 380.3C178.5 391.7 188.4 400 200 400L456 400C469.3 400 480 410.7 480 424C480 437.3 469.3 448 456 448L200.1 448C165.3 448 135.5 423.1 129.3 388.9L77.2 102.6C76.5 98.8 73.2 96 69.3 96L24 96C10.7 96 0 85.3 0 72zM160 528C160 501.5 181.5 480 208 480C234.5 480 256 501.5 256 528C256 554.5 234.5 576 208 576C181.5 576 160 554.5 160 528zM384 528C384 501.5 405.5 480 432 480C458.5 480 480 501.5 480 528C480 554.5 458.5 576 432 576C405.5 576 384 554.5 384 528zM336 142.4C322.7 142.4 312 153.1 312 166.4L312 200L278.4 200C265.1 200 254.4 210.7 254.4 224C254.4 237.3 265.1 248 278.4 248L312 248L312 281.6C312 294.9 322.7 305.6 336 305.6C349.3 305.6 360 294.9 360 281.6L360 248L393.6 248C406.9 248 417.6 237.3 417.6 224C417.6 210.7 406.9 200 393.6 200L360 200L360 166.4C360 153.1 349.3 142.4 336 142.4z"/></svg>`
      addToCart.className='add-to-cart'
      addToCart.onclick=()=>{addItemToCart(item, 0);}
  const contentCont = document.createElement('div');
  contentCont.className = 'item-content';
  contentCont.append(title, desc, typeWrap, priceWrap,addToCart)
      imageCont.appendChild(zoomIcon)
  card.append(imageCont, contentCont);
  itemsContainer.appendChild(card);
}

  for(const subcategory of category.subcategories){
     let item=document.createElement('div')
     item.classList.add('swiper-slide')
     
     item.innerHTML=`<h3>${subcategory.title}</h3>`
     item.onclick = () => subCategoryClicked(item, subcategory);
     subcategorySwiper.appendChild(item)
     requestAnimationFrame(() => {
        new Swiper('.subcategory-swiper', {
            slidesPerView: 'auto',
            spaceBetween: 10,
            freeMode: true,
            grabCursor: true,
             /* breakpoints:{
              1024:{
                slidesPerView:6
              }
            } */
        });
    });
  }
if (category.subcategories.length === 1) {
  // Only ONE subcategory → render normally (no h3)
  const sub = category.subcategories[0];
  activeSubcategory = sub;
  renderItems(sub);
} else {
  // Multiple subcategories → default to All
  const firstSlide = subcategorySwiper.querySelector('.swiper-slide');
  firstSlide.classList.add('sub-active');
  document.querySelector('.items').innerHTML = '';
  category.subcategories.forEach(sub => {
    const h3 = document.createElement('h3');
    h3.innerText = sub.title;
    document.querySelector('.items').appendChild(h3);

    sub.items
      .filter(item => item.is_active === 1)
      .sort((a, b) => a.display_order - b.display_order)
      .forEach(item => renderItemCard(item));
  });

  activeSubcategory = { title: 'All', subcategories: category.subcategories };
}

const searchBtn=document.querySelector('.search-btn')
const searchWrapper=document.querySelector('.search-wrapper')

searchBtn.addEventListener('click',function(){
  let closed=searchWrapper.classList.contains('search-hidden')
  let content=!closed?`
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 640"><path fill="var(--secondary-color)" d="M480 272C480 317.9 465.1 360.3 440 394.7L566.6 521.4C579.1 533.9 579.1 554.2 566.6 566.7C554.1 579.2 533.8 579.2 521.3 566.7L394.7 440C360.3 465.1 317.9 480 272 480C157.1 480 64 386.9 64 272C64 157.1 157.1 64 272 64C386.9 64 480 157.1 480 272zM272 416C351.5 416 416 351.5 416 272C416 192.5 351.5 128 272 128C192.5 128 128 192.5 128 272C128 351.5 192.5 416 272 416z"/></svg>
`:`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 640"><path fill="var(--secondary-color)" d="M504.6 148.5C515.9 134.9 514.1 114.7 500.5 103.4C486.9 92.1 466.7 93.9 455.4 107.5L320 270L184.6 107.5C173.3 93.9 153.1 92.1 139.5 103.4C125.9 114.7 124.1 134.9 135.4 148.5L278.3 320L135.4 491.5C124.1 505.1 125.9 525.3 139.5 536.6C153.1 547.9 173.3 546.1 184.6 532.5L320 370L455.4 532.5C466.7 546.1 486.9 547.9 500.5 536.6C514.1 525.3 515.9 505.1 504.6 491.5L361.7 320L504.6 148.5z"/></svg>`
searchBtn.innerHTML=content
searchWrapper.classList.toggle('search-hidden')
})





const CART_KEY = 'moon_links_menu_cart';

function getCart() {
  return JSON.parse(localStorage.getItem(CART_KEY)) || {
    currency: content.currency,
    items: []
  };
}

function saveCart(cart) {
  localStorage.setItem(CART_KEY, JSON.stringify(cart));
}

function addItemToCart(item,index) {
  const cart = getCart();

  const existing = cart.items.find(i => i.uuid === item.uuid && index===i.selectedPriceIndex);

  if (existing) {
    existing.qty += 1;
  } else {
    cart.items.push({
      uuid: item.uuid,
      title: item.title,
      prices: item.prices,
      selectedPriceIndex: index,
      qty: 1,
      image: item.main_image_url
        ? `https://api.moonlinks.me${item.main_image_url}`
        : `https://api.moonlinks.me${content['logo']}`
    });
  }

  saveCart(cart);
  renderCart();
}


   function renderCart() {
  const cart = getCart();
  const container = document.querySelector('.cart-items');
  container.innerHTML = '';

  if (!cart.items.length) {
    container.innerHTML = '<p>Cart is empty</p>';
    document.querySelector('.cart-total').innerHTML = `Total: ${cart.currency} 0`;
    return;
  }
let totalQuantity=0;
  cart.items.forEach((item, itemIndex) => {
    totalQuantity += item.qty;
    const row = document.createElement('div');
    row.className = 'cart-row';

    const pricesHTML = item.prices.map((p, priceIndex) => `
  <label style="display:block; margin-bottom:4px;">
    <input 
      type="radio"
      name="price-${itemIndex}"
      data-item-index="${itemIndex}"
      data-price-index="${priceIndex}"
      ${priceIndex === item.selectedPriceIndex ? 'checked' : ''}
    >
    ${p.label} – ${p.amount} ${cart.currency}
  </label>
`).join('');


    const selectedPrice = item.prices[item.selectedPriceIndex];

    row.innerHTML = `
      <strong>${item.title}</strong>
      <img src="${item.image}">

      <div class="prices">
        ${pricesHTML}
      </div>

      <p>Price: ${selectedPrice.amount} ${cart.currency}</p>

      <div class="qty">
        <button data-item-index="${itemIndex}" class="dec">−</button>
        <span>${item.qty}</span>
        <button data-item-index="${itemIndex}" class="inc">+</button>
      </div>
      <p>Total: ${selectedPrice.amount * item.qty} ${cart.currency}</p>
      `;
const btn = document.createElement('button');
btn.textContent = 'Duplicate [+]';
btn.classList.add('dup');
btn.addEventListener('click', (e) => {e.stopPropagation();duplicateItem(item)});
row.appendChild(btn);
    container.appendChild(row);
  });

  bindQtyButtons();
  bindPriceRadios();

  // Total
  let total = cart.items.reduce((sum, item) => {
    return sum + item.prices[item.selectedPriceIndex].amount * item.qty;
  }, 0);

  document.querySelector('.cart-total').innerHTML = `Total: ${cart.currency} ${total}`;
  
   const cartBtn = document.querySelector('.cart-btn');

  cartBtn.setAttribute('data-count', totalQuantity);
}
function duplicateItem(item){
  const cart=getCart()
   cart.items.push({
      uuid: item.uuid,
      title: item.title,
      prices: item.prices,
      selectedPriceIndex: 0,
      qty: 1,
      image: item.image
        ? `${item.image}`
        : `https://api.moonlinks.me${content['logo']}`
    });
  saveCart(cart);
  renderCart();
}
function bindQtyButtons() {
  document.querySelectorAll('.inc').forEach(btn => {
    btn.onclick = (e) => {
    e.stopPropagation();  updateQty(Number(btn.dataset.itemIndex), 1);
}});

  document.querySelectorAll('.dec').forEach(btn => {
    btn.onclick = (e) => {
    e.stopPropagation();  updateQty(Number(btn.dataset.itemIndex), -1);}
  });
}

function bindPriceRadios() {
  document.querySelectorAll('input[type="radio"]').forEach(radio => {
    radio.onchange = () => {
      const itemIndex = Number(radio.dataset.itemIndex);
      const priceIndex = Number(radio.dataset.priceIndex);

      const cart = getCart();
      const item = cart.items[itemIndex];
      if (!item) return;

      item.selectedPriceIndex = priceIndex;

      saveCart(cart);
      renderCart();
    };
  });
}

function updateQty(itemIndex, delta) {
  const cart = getCart();
  const item = cart.items[itemIndex];
  if (!item) return;

  item.qty += delta;
  if (item.qty <= 0) {
    cart.items.splice(itemIndex, 1);
  }

  saveCart(cart);
  renderCart();
}

document.querySelector('.clear-cart').onclick = () => {
  localStorage.removeItem(CART_KEY);
  renderCart();
};
const rateLink=document.querySelector('.rate-link')
rateLink.setAttribute('href',content['google'])
rateLink.setAttribute('target','_blank')
 renderCart();
})




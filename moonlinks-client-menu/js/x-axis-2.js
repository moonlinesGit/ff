window.initAnimation = function () {
  const tl = gsap.timeline({
    defaults: { ease: 'sine.inOut' }
  });

  tl.from(['offer-img', '.logo', '.category-swiper', '.subcategory-swiper','.menu-item'], {
    opacity: 0,
    duration: 0.6,
    x:-30,
    stagger: 0.15
  });
};

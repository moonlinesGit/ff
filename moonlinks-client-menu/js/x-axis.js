window.initAnimation = function () {
  const tl = gsap.timeline({
    defaults: { ease: 'sine.inOut' }
  });

  tl.from(['offer-img','.banner img', '.logo', '.media-link svg', '.category','.openclose h2','.openclose table'], {
    opacity: 0,
    duration: 0.6,
    x:-30,
    stagger: 0.15
  });
};

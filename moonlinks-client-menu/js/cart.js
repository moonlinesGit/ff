document.addEventListener('DOMContentLoaded',function(){

    const cartBtn=document.querySelector('.cart-btn')
    const cartContainer=document.querySelector('.cart-container')
    const cartMain=document.querySelector('.main-cart-body')
    cartBtn.addEventListener('click',function(){
        cartContainer.classList.toggle('cart-visible')
    })
    const cartClose=document.querySelector('.cart-close')
    cartClose.addEventListener('click',function(){
        cartContainer.classList.remove('cart-visible')
    })
 cartContainer.addEventListener('click',function(e){
    if (!cartMain.contains(e.target)) {
        cartContainer.classList.remove('cart-visible')
    }
 })
let orderDiv=document.querySelector('.order-div')
let orderCont=document.querySelector('.order-cont')
document.querySelector('.check').onclick = () => {
  orderDiv.classList.add('order-visible')
  cartContainer.classList.remove('cart-visible')
};
orderDiv.addEventListener('click',function(e){
  if(!orderCont.contains(e.target)){
    orderDiv.classList.remove('order-visible')
  }
})
const content=JSON.parse(localStorage.getItem('menu_payload'))
let sendOrder=document.querySelector('.send-order')
let nameInput=document.querySelector('#name')
let locationInput=document.querySelector('#location')
let extraInput=document.querySelector('#extra-info')
let error=document.querySelector('.error')
sendOrder.addEventListener('click',function(){
  let nameValue=nameInput.value.trim()
  let locationValue=locationInput.value.trim()
  let extraValue=extraInput.value.trim()
  if(nameValue == '' || locationValue == ''){
    error.classList.add('error-show')
    setTimeout(() => error.classList.remove('error-show'), 2000)
    return
  }
const cart=JSON.parse(localStorage.getItem('moon_links_menu_cart'))

    let number=content['order']['number']
    let code=content['order']['countryCode'].toString().split('+').pop()
    let waNumber = `${code}${number}`
     let currency = cart.currency
  let items = cart.items
   let itemsMessage = ''
  let total = 0
  items.forEach(item => {
    let price = item.prices[item.selectedPriceIndex].amount
    let qty = item.qty
    let subTotal = price * qty
    total += subTotal
    itemsMessage += `${item.title}: ${currency}${price} x ${qty} = ${currency}${subTotal}\n`
  })

  // Build full message
  let fullMessage = `*New Order*\nName: ${nameValue}\nAddress: ${locationValue}\nExtra info: ${extraValue}\n\nOrdered Items:\n${itemsMessage}Total: ${currency}${total}`

    let url=`https://wa.me/${waNumber}?text=${fullMessage}`

    console.log(fullMessage)
    window.open(url, '_blank')
})
})
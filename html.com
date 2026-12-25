

<!DOCTYPE html>

<html lang="id">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>NOUREA | Hijab Collection</title>

<style>

:root {

  --cream:#f8f5ee;

  --sage:#9aa895;

  --dark:#465548;

  --pink:#ead9d8;

  --white:#fffefa;

}

*{box-sizing:border-box}

body{

  margin:0;background:var(--cream);

  color:#45483f;font-family:Arial,sans-serif;

}

header{

  text-align:center;padding:35px 15px;

  background:var(--white);

}

.logo{

  font-family:Georgia,serif;

  font-size:37px;letter-spacing:7px;

  color:var(--dark);

}

header p{font-size:12px;letter-spacing:3px;color:#8b9385}

.hero{

  text-align:center;padding:55px 20px;

  background:linear-gradient(135deg,#e8e9dd,#f5e8e5);

}

.hero h1{

  font-family:Georgia,serif;font-size:34px;

  font-weight:normal;

}

.hero p{line-height:1.8;font-size:14px}

.section{padding:30px 16px;max-width:1050px;margin:auto}

.section h2{

  font-family:Georgia,serif;font-weight:normal;

  text-align:center;font-size:27px;

}

.products{

  display:grid;grid-template-columns:repeat(2,minmax(0,1fr));

  gap:13px;

}

.product{

  background:var(--white);padding:10px;

  border-radius:12px;

}

.product img{

  width:100%;aspect-ratio:4/5;

  object-fit:cover;background:#e9e5dc;

  border-radius:8px;

}

.product h3{

  font-family:Georgia,serif;font-size:17px;

  font-weight:normal;margin:12px 0 5px;

}

.desc{font-size:11px;color:#888;min-height:28px}

.price{color:var(--dark);font-weight:bold;margin:9px 0}

.colors{display:flex;flex-wrap:wrap;gap:8px;margin:10px 0}

.swatch{

  width:27px;height:27px;border-radius:50%;

  border:2px solid #ddd;cursor:pointer;

  position:relative;

}

.swatch.selected{outline:2px solid var(--dark);outline-offset:2px}

.colorname{font-size:11px;color:#777;margin-bottom:10px}

.qty{display:flex;align-items:center;gap:10px;margin:12px 0}

.qty button{

  border:1px solid #ddd;background:white;

  width:30px;height:30px;border-radius:50%;

}

.qty span{font-size:14px}

.add,.checkout-btn{

  width:100%;border:0;background:var(--dark);

  color:white;padding:13px;border-radius:7px;

  cursor:pointer;font-size:13px;

}

.cart{

  background:var(--white);padding:20px;

  border-radius:12px;margin-top:20px;

}

.cart-row{

  display:flex;justify-content:space-between;

  gap:8px;padding:12px 0;border-bottom:1px solid #eee;

  font-size:13px;

}

.cart-row button{border:0;background:none;color:#a65c5c}

.total{

  display:flex;justify-content:space-between;

  font-weight:bold;padding:17px 0;font-size:17px;

}

input,select,textarea{

  width:100%;padding:13px;margin:7px 0 15px;

  border:1px solid #ddd;border-radius:7px;

  background:white;font:14px Arial;

}

label{font-size:13px;color:#596456}

.form-box{

  background:var(--white);padding:20px;

  border-radius:12px;margin-top:20px;

}

.qris{

  text-align:center;background:white;

  padding:18px;border-radius:10px;margin:15px 0;

}

.qris img{width:100%;max-width:260px;object-fit:contain}

.note{font-size:12px;color:#888;line-height:1.7}

footer{

  text-align:center;padding:35px 15px;

  background:#e8e9df;color:#596456;

  font-size:12px;line-height:2;

}

@media(min-width:650px){

 .products{grid-template-columns:repeat(3,1fr)}

 .hero h1{font-size:46px}

}

</style>

</head>

<body>

<header>

  <div class="logo">NOUREA</div>

  <p>MODESTY IN EVERY DETAIL</p>

</header>

<section class="hero">

  <h1>Discover Your Beauty</h1>

  <p>Elegance, comfort, and beauty in every piece.<br>

  Find your favorite hijab collection with Nourea.</p>

</section>

<section class="section">

<h2>Our Collection</h2>

<p style="text-align:center;font-size:12px;color:#888">

  Choose your favorite collection and colors.

</p>

<div class="products" id="products"></div>

<div class="cart">

  <h3 style="font-family:Georgia,serif;font-weight:normal">

    Your Shopping Bag

  </h3>

  <div id="cartItems">

    <p class="note">Your shopping bag is still empty.</p>

  </div>

  <div class="total">

    <span>Total</span><span id="total">Rp0</span>

  </div>

  <button class="checkout-btn" onclick="goCheckout()">

    CONTINUE TO CHECKOUT

  </button>

</div>

<div class="form-box" id="checkout">

<h2>Order Details</h2>

<p class="note">Please complete your information below.</p>

<label>Full Name</label>

<input id="customer" placeholder="Your name">

<label>WhatsApp Number</label>

<input id="phone" type="tel" placeholder="Your WhatsApp number">

<label>Order Summary</label>

<div id="summary" class="note">Your order will appear here.</div>

<label>Pick-up / Delivery Location</label>

<select id="location">

<option value="">Choose your location</option>

<option>Asir</option>

<option>Salfik</option>

<option>Sabi</option>

<option>Ceode Arabiata</option>

<option>Darosa - Tawsil</option>

<option>Gamalia - Tawsil</option>

<option>Gamalia - Self Pick-up</option>

</select>

<label>Additional Notes</label>

<textarea id="notes" rows="3" placeholder="Additional notes (optional)"></textarea>

<div class="qris">

<h3 style="font-family:Georgia,serif;font-weight:normal">Payment via QRIS</h3>

<img src="qris.png" alt="QRIS payment" onerror="this.style.display='none';document.getElementById('qrisHint').style.display='block'">

<p id="qrisHint" class="note">QRIS image will be uploaded here.</p>

<p class="note">Please scan the QRIS and complete your payment. Send your payment proof through WhatsApp.</p>

</div>

<button class="checkout-btn" onclick="sendOrder()">

ORDER VIA WHATSAPP

</button>

</div>

</section>

<footer>

  <div class="logo" style="font-size:25px">NOUREA</div>

  Thank you for choosing Nourea.<br>

  Made with love for your everyday elegance.

</footer>

<script>

// GANTI DENGAN NOMOR WHATSAPP KAMU.

// Gunakan kode negara, tanpa tanda + atau angka 0 di depan.

const WA_NUMBER = "GANTI_NOMOR_WA";

// DAFTAR PRODUK DAN WARNA

// Kamu bisa mengubah nama warna dan kode warnanya di sini.

const products = [

 {

  name:"Lunia Series",

  desc:"Premium Bergo Hijab",

  price:90000,

  image:"lunia.jpg",

  colors:[

   ["Black","#222222"],["Cream","#e9dfc9"],

   ["Milo","#a88b70"],["Brown","#795b49"],

   ["Grey","#929292"],["Dusty Pink","#c99b9b"]

  ]

 },

 {

  name:"Aurelia Series",

  desc:"Bergo Hijab 2 Tone",

  price:95000,

  image:"aurelia.jpg",

  colors:[

   ["Black","#222222"],["Cream","#e9dfc9"],

   ["Milo","#a88b70"],["Brown","#795b49"],

   ["Rose","#c98f9b"],["Sage","#9aa895"]

  ]

 },

 {

  name:"Elvia Series",

  desc:"Viscose Hijab 120 x 120",

  price:125000,

  image:"elvia.jpg",

  colors:[

   ["Cream","#e9dfc9"],["Milo","#a88b70"],

   ["Sage","#9aa895"],["Black","#222222"],

   ["Grey","#929292"],["Dusty Pink","#c99b9b"]

  ]

 },

 {

  name:"Amelia Series",

  desc:"Pashmina Ceruty Bordir",

  price:135000,

  image:"amelia.jpg",

  colors:[

   ["Black","#222222"],["Cream","#e9dfc9"],

   ["Milo","#a88b70"],["Rose","#c98f9b"],

   ["Brown","#795b49"],["Grey","#929292"]

  ]

 },

 {

  name:"Hijab Segitiga 2 Tone",

  desc:"Elegant Two Tone Collection",

  price:95000,

  image:"segitiga-2tone.jpg",

  colors:[

   ["Black","#222222"],["Cream","#e9dfc9"],

   ["Milo","#a88b70"],["Sage","#9aa895"],

   ["Rose","#c98f9b"],["Brown","#795b49"]

  ]

 },

 {

  name:"Hijab Segitiga Ceruty",

  desc:"Ceruty 115 x 115",

  price:95000,

  image:"segitiga-ceruty.jpg",

  colors:[

   ["Black","#222222"],["Cream","#e9dfc9"],

   ["Milo","#a88b70"],["Grey","#929292"],

   ["Rose","#c98f9b"],["Sage","#9aa895"]

  ]

 },

 {

  name:"Hijab Full Printed",

  desc:"Printed Hijab Collection",

  price:95000,

  image:"full-printed.jpg",

  colors:[

   ["Printed 01","#d6b8a5"],["Printed 02","#aab7a0"],

   ["Printed 03","#c99b9b"],["Printed 04","#b6a7c7"]

  ]

 }

];

let selections = {};

let cart = [];

function rupiah(n){

 return "Rp"+n.toLocaleString("id-ID");

}

function renderProducts(){

 const el=document.getElementById("products");

 el.innerHTML="";

 products.forEach((p,i)=>{

  selections[i]={color:null,qty:1};

  const card=document.createElement("div");

  card.className="product";

  card.innerHTML=`

   <img src="${p.image}" alt="${p.name}"

    onerror="this.style.background='#e9e5dc';this.alt='Foto ${p.name} belum diupload'">

   <h3>${p.name}</h3>

   <div class="desc">${p.desc}</div>

   <div class="price">${rupiah(p.price)}</div>

   <div class="note">Choose your color:</div>

   <div class="colors" id="colors-${i}"></div>

   <div class="colorname" id="colorname-${i}">No color selected</div>

   <div class="qty">

    <button onclick="changeQty(${i},-1)">−</button>

    <span id="qty-${i}">1</span>

    <button onclick="changeQty(${i},1)">+</button>

   </div>

   <button class="add" onclick="addCart(${i})">ADD TO BAG</button>

  `;

  el.appendChild(card);

  const colorBox=card.querySelector(".colors");

  p.colors.forEach(([name,hex])=>{

   const sw=document.createElement("button");

   sw.className="swatch";

   sw.style.background=hex;

   sw.title=name;

   sw.setAttribute("aria-label",name);

   sw.onclick=()=>{

    selections[i].color=name;

    colorBox.querySelectorAll(".swatch").forEach(x=>x.classList.remove("selected"));

    sw.classList.add("selected");

    document.getElementById("colorname-"+i).textContent="Selected: "+name;

   };

   colorBox.appendChild(sw);

  });

 });

}

function changeQty(i,n){

 selections[i].qty=Math.max(1,selections[i].qty+n);

 document.getElementById("qty-"+i).textContent=selections[i].qty;

}

function addCart(i){

 const p=products[i],s=selections[i];

 if(!s.color){

  alert("Please choose a color first.");

  return;

 }

 const found=cart.find(x=>x.name===p.name&&x.color===s.color);

 if(found){found.qty+=s.qty;}

 else{

  cart.push({name:p.name,color:s.color,price:p.price,qty:s.qty});

 }

 renderCart();

 alert("Product added to your bag!");

}

function renderCart(){

 const el=document.getElementById("cartItems");

 if(cart.length===0){

  el.innerHTML='<p class="note">Your shopping bag is still empty.</p>';

 }else{

  el.innerHTML=cart.map((x,i)=>`

   <div class="cart-row">

    <div>${x.name}<br>

    <span class="note">${x.color} × ${x.qty}</span></div>

    <div>${rupiah(x.price*x.qty)}

    <br><button onclick="removeItem(${i})">Remove</button></div>

   </div>

  `).join("");

 }

 document.getElementById("total").textContent=rupiah(getTotal());

}

function removeItem(i){

 cart.splice(i,1);

 renderCart();

}

function getTotal(){

 return cart.reduce((sum,x)=>sum+x.price*x.qty,0);

}

function goCheckout(){

 if(!cart.length){

  alert("Please add a product first.");

  return;

 }

 document.getElementById("summary").innerHTML=

  cart.map(x=>`${x.name} - ${x.color} (${x.qty} pcs) = ${rupiah(x.price*x.qty)}`).join("<br>")+

  `<br><br><b>Total: ${rupiah(getTotal())}</b>`;

 document.getElementById("checkout").scrollIntoView({behavior:"smooth"});

}

function sendOrder(){

 const name=document.getElementById("customer").value.trim();

 const phone=document.getElementById("phone").value.trim();

 const location=document.getElementById("location").value;

 const notes=document.getElementById("notes").value.trim();

 if(!cart.length){alert("Your bag is empty.");return;}

 if(!name||!phone||!location){

  alert("Please complete your name, WhatsApp number, and location.");

  return;

 }

 if(WA_NUMBER==="GANTI_NOMOR_WA"){

  alert("WhatsApp store number has not been set yet.");

  return;

 }

 let message=

 `Assalamu'alaikum, Nourea! Saya ingin memesan:%0A%0A`+

 `Nama: ${name}%0A`+

 `WhatsApp: ${phone}%0A%0A`+

 `ORDER DETAILS:%0A`;

 cart.forEach(x=>{

  message+=`${x.name} | ${x.color} | ${x.qty} pcs | ${rupiah(x.price*x.qty)}%0A`;

 });

 message+=`%0ATotal: ${rupiah(getTotal())}`+

 `%0ALokasi: ${location}`+

 `%0ACatatan: ${notes||"-"}`+

 `%0A%0ASaya akan mengirim bukti pembayaran QRIS melalui WhatsApp.`;

 window.open("https://wa.me/"+WA_NUMBER+"?text="+encodeURIComponent(

  `Assalamu'alaikum, Nourea! Saya ingin memesan:\n\nNama: ${name}\nWhatsApp: ${phone}\n\nORDER DETAILS:\n`+

  cart.map(x=>`${x.name} | ${x.color} | ${x.qty} pcs | ${rupiah(x.price*x.qty)}`).join("\n")+

  `\n\nTotal: ${rupiah(getTotal())}\nLokasi: ${location}\nCatatan: ${notes||"-"}\n\nSaya akan mengirim bukti pembayaran QRIS melalui WhatsApp.`

 ),"_blank");

}

renderProducts();

renderCart();

</script>

</body>

</html>

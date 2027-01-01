<!doctype html>
<html lang="pt-PT">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>$name | $description</title>
<meta name="description" content="$description Consulte a ementa, veja os horários e peça uma reserva.">
<link rel="preload" href="assets/anton.woff2" as="font" type="font/woff2" crossorigin>
<link rel="icon" href="$logo">
<link rel="stylesheet" href="site.css?v=21">
<script defer src="site.js?v=13"></script>
</head>
<body>
<svg aria-hidden="true" style="display:none" xmlns="http://www.w3.org/2000/svg">
<symbol id="phone" viewBox="0 0 24 24"><path d="M4 3h4l2 5-3 2q2 5 7 7l2-3 5 2v4C12 23 1 12 4 3Z"/></symbol>
<symbol id="pin" viewBox="0 0 24 24"><path d="M20 10q0 5-8 12Q4 15 4 10a8 8 0 1 1 16 0"/><circle cx="12" cy="10" r="3"/></symbol>
</svg>
<header id="inicio">
<div class="hero-photo"><img src="$cover" alt="$coverAlt" fetchpriority="high"></div>
<div class="wrap bar">
 <a class="brand" href="#inicio"><img class="logo" src="$logo" alt="$name" width="160" height="90"></a>
 <nav id="links"><a href="#ementa">Ementa</a><a href="#horarios">Especialidades</a><a href="#contactos">Contactos</a></nav>
 <a class="btn outline book" href="tel:+$number"><svg aria-hidden="true"><use href="#phone"/></svg>Ligar</a>
 <button id="toggle" hidden aria-label="Menu" aria-expanded="false" aria-controls="links"><svg aria-hidden="true" viewBox="0 0 24 24"><path d="M2 6h20M2 12h20M2 18h20"/></svg></button>
</div>
<div class="wrap intro">
 <div class="kicker">Francesinhas &nbsp; / &nbsp; Vila do Conde</div><h1>$headline</h1>
 <p>$description</p>
 <div class="actions">
  <a class="btn book" href="#ementa">Ver ementa ↓</a>
  <a class="text-link" href="$maps">Como chegar</a>
 </div>
</div>
</header>
<main>
<section id="horarios" aria-label="Especialidades e localização">
<div class="wrap strip-layout">
<button id="strip-toggle" type="button" aria-controls="details" hidden>
 <svg aria-hidden="true" viewBox="0 0 24 24">
  <path class="pause" d="M8 5v14M16 5v14"/>
  <path class="play" d="M7 4l13 8-13 8z"/>
 </svg>
</button>
<div class="marquee" id="details"><div class="track">
<div class="info"><a href="#ementa" data-meal="0"><span class="print"></span><span><strong>Catraia</strong>Quatro sabores<br>Molho à parte</span></a>
 <a href="#ementa" data-meal="1"><span class="print"></span><span><strong>Francesinha</strong>Meia ou inteira<br>Com molho por cima</span></a>
 <a href="$maps"><span class="print" aria-hidden="true"></span><span><strong>$location</strong>$days<br>Como chegar</span></a>
</div>
</div></div>
</div>
</section>
<section class="wrap menu" id="ementa">
 <h2>Ementa</h2>
 <div class="meals" aria-label="Tipo de pedido" hidden>
<button id="meal-0" aria-controls="panel-0">Catraias</button>
<button id="meal-1" aria-controls="panel-1">Especiais</button>
<button id="meal-2" aria-controls="panel-2">Online</button></div>
<div class="pictures">
<img class="meal-photo" data-photo="0" src="$photo" alt="$alt">
<img class="meal-photo" data-photo="1" src="assets/especial.webp" alt="Francesinha especial com ovo" hidden>
<img class="meal-photo" data-photo="2" src="assets/sandes.webp" alt="Catraia de bife cortada ao meio" hidden>
</div>
<div class="panels">
<article id="panel-0" aria-labelledby="meal-0"><p>Molho à parte para mergulhar. Os menus incluem batatas fritas e bebida.</p><table><thead><tr><th>Opção</th><th>Sanduíche</th><th>Médio</th><th>Grande</th></tr></thead><tbody><tr><th scope="row">Clássica<small>Queijo, chourição e fiambre.</small></th><td>5,90 €</td><td>8,90 €</td><td>9,90 €</td></tr><tr><th scope="row">Bife<small>Bife de vaca, queijo, chourição e fiambre.</small></th><td>8,90 €</td><td>11,90 €</td><td>12,90 €</td></tr><tr><th scope="row">Frango<small>Frango, queijo, chourição e fiambre.</small></th><td>7,90 €</td><td>10,90 €</td><td>11,90 €</td></tr><tr><th scope="row">Cachorro<small>Salsicha, queijo, chourição e fiambre.</small></th><td>6,90 €</td><td>9,90 €</td><td>10,90 €</td></tr></tbody></table></article>
<article id="panel-1" aria-labelledby="meal-1"><p>Francesinhas com queijo, chourição, fiambre e molho Catraia. Incluem batatas fritas e ovo.</p><table><thead><tr><th>Opção</th><th>Meia</th><th>Inteira</th></tr></thead><tbody><tr><th scope="row">Bife<small>Com bife de vaca.</small></th><td>9,90 €</td><td>12,90 €</td></tr><tr><th scope="row">Frango<small>Com frango.</small></th><td>8,90 €</td><td>11,90 €</td></tr></tbody></table><p>Molho extra · 2,00 €</p></article>
<article id="panel-2" aria-labelledby="meal-2"><p>Preços para pedidos online. Confirma a disponibilidade, os preços e as taxas na plataforma.</p><table><thead><tr><th>Opção</th><th>Online</th></tr></thead><tbody><tr><th scope="row">Clássica<small>Queijo, chourição e fiambre.</small></th><td>7,90 €</td></tr><tr><th scope="row">Bife<small>Bife de vaca, queijo, chourição e fiambre.</small></th><td>11,90 €</td></tr><tr><th scope="row">Frango<small>Frango, queijo, chourição e fiambre.</small></th><td>9,90 €</td></tr><tr><th scope="row">Cachorro<small>Salsicha, queijo, chourição e fiambre.</small></th><td>8,90 €</td></tr><tr><th scope="row">Smash Catraia<small>Pão brioche, hambúrguer, fiambre, queijo, chourição e molho Catraia.</small></th><td>9,90 €</td></tr></tbody></table><a class="btn" href="https://www.ubereats.com/pt/store/catraia-francesinhas/6oG-_4pzUZaLrBrDrFc5OQ">Abrir Uber Eats ↗</a></article>
</div></section>
<div class="galeria"><img src="assets/batatas.webp" alt="Batatas fritas Catraia" loading="lazy"><img src="assets/gelado.webp" alt="Gelado Catraia com cobertura crocante" loading="lazy"></div>
<section id="contactos">

 <div class="wrap">
  <h2>Vila do Conde</h2>
  <p>$address<br>$city</p>
  <a class="map" href="$maps"><svg aria-hidden="true"><use href="#pin"/></svg>Abrir no Google Maps</a>
  <div class="direct"><a href="tel:+$number">$phone</a></div>
  <p>$days · Fechado à segunda<br>Confirme o horário por telefone.</p>
 </div>
</section>
</main>
<footer><div class="wrap"><a class="brand" href="#inicio">$name</a><small>Demonstração AraraWeb</small></div></footer>
</body></html>

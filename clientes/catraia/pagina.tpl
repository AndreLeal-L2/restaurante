<!doctype html>
<html lang="pt-PT">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>$name | $description</title>
<meta name="description" content="$description Consulte a ementa, veja os horários e peça uma reserva.">
<link rel="preload" href="assets/bodoni.woff2" as="font" type="font/woff2" crossorigin>
<link rel="icon" href="$logo">
<link rel="stylesheet" href="site.css?v=14">
<script defer src="site.js?v=13"></script>
</head>
<body>
<svg aria-hidden="true" style="display:none" xmlns="http://www.w3.org/2000/svg">
<symbol id="phone" viewBox="0 0 24 24"><path d="M4 3h4l2 5-3 2q2 5 7 7l2-3 5 2v4C12 23 1 12 4 3Z"/></symbol>
<symbol id="pin" viewBox="0 0 24 24"><path d="M20 10q0 5-8 12Q4 15 4 10a8 8 0 1 1 16 0"/><circle cx="12" cy="10" r="3"/></symbol>
</svg>
<header id="inicio">
<img class="cover" src="$cover" alt="$coverAlt" fetchpriority="high" width="1672" height="941">
<div class="wrap bar">
 <a class="brand" href="#inicio"><img class="logo" src="$logo" alt="" width="58" height="58">$name</a>
 <nav id="links"><a href="#ementa">Ementa</a><a href="#horarios">Especialidades</a><a href="#contactos">Contactos</a></nav>
 <a class="btn outline book" href="tel:+$number"><svg aria-hidden="true"><use href="#phone"/></svg>Ligar</a>
 <button id="toggle" hidden aria-label="Menu" aria-expanded="false" aria-controls="links"><svg aria-hidden="true" viewBox="0 0 24 24"><path d="M2 6h20M2 12h20M2 18h20"/></svg></button>
</div>
<div class="wrap intro">
 <h1>$headline</h1>
 <p>$description</p>
 <div class="actions">
  <a class="btn book" href="tel:+$number"><svg aria-hidden="true"><use href="#phone"/></svg>Ligar para reservar</a>
  <a class="text-link" href="#ementa">Ver ementa</a>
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
<div class="info"><a href="#ementa" data-meal="0"><span class="print"></span><span><strong>Catraia</strong>Meia ou inteira<br>Molho à parte</span></a>
 <a href="#ementa" data-meal="1"><span class="print"></span><span><strong>Francesinha</strong>À moda do Porto<br>Com molho por cima</span></a>
 <a href="$maps"><span class="print" aria-hidden="true"></span><span><strong>$location</strong>$days<br>Como chegar</span></a>
</div>
</div></div>
</div>
</section>
<section class="wrap menu" id="ementa">
 <h2>Ementa</h2>
 <div class="meals" aria-label="Refeição" hidden><button id="meal-0" aria-controls="panel-0">Catraia</button><button id="meal-1" aria-controls="panel-1">Francesinha</button></div>
 <div class="pictures"><img class="meal-photo" data-photo="0" src="$photo" alt="$alt"><img class="meal-photo" data-photo="1" src="$cover" alt="$coverAlt" hidden></div>
 <div class="panels"><article id="panel-0" aria-labelledby="meal-0"><h3>Para mergulhar</h3><p class="hours">Meia ou inteira</p><p>A sanduíche chega com ovo, batatas fritas e uma taça de molho Catraia. Mergulhe só a ponta ou a dentada inteira.</p><strong class="price">Molho à parte</strong><a class="btn" href="tel:+$number">Ligar para reservar</a></article>
 <article id="panel-1" aria-labelledby="meal-1"><h3>A clássica</h3><p class="hours">De faca e garfo</p><p>O molho quente cobre o queijo derretido e escorre até ao fundo do prato. Guarde umas batatas para o fim.</p><strong class="price">Molho por cima</strong><a class="btn" href="tel:+$number">Ligar para reservar</a></article></div>
</section>
<section id="contactos">
 <img class="cover" src="assets/molho.webp" alt="Molheira com molho de francesinha, imagem ilustrativa" loading="lazy">
 <div class="wrap">
  <h2>Vila do Conde</h2>
  <p>$address<br>$city</p>
  <a class="map" href="$maps"><svg aria-hidden="true"><use href="#pin"/></svg>Abrir no Google Maps</a>
  <div class="direct"><a href="tel:+$number">$phone</a></div>
  <p>$days · Fechado à segunda<br>Confirme o horário por telefone.</p>
 </div>
</section>
</main>
<footer><div class="wrap"><a class="brand" href="#inicio">$name</a><small>Demonstração AraraWeb · Imagens ilustrativas</small></div></footer>
</body></html>

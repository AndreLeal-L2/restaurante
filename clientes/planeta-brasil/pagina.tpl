<!doctype html>
<html lang="pt-PT">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>$name | $description</title>
<meta name="description" content="$description Consulte a ementa, veja os horários e peça uma reserva.">
<link rel="preload" href="assets/bodoni.woff2" as="font" type="font/woff2" crossorigin>
<link rel="icon" type="image/svg+xml" href="assets/favicon.svg">
<link rel="stylesheet" href="site.css?v=14">
<script type="application/ld+json">$schema</script>
<script type="application/json" id="config">$config</script>
<script defer src="site.js?v=13"></script>
</head>
<body>
<svg aria-hidden="true" style="display:none" xmlns="http://www.w3.org/2000/svg">
<symbol id="chat" viewBox="0 0 24 24"><path d="M4 17a10 10 0 1 1 3 3l-5 2z"/><path d="M8 7q-2 2 2 6t6 2l-2-2-1 1q-3-1-4-4l1-1z"/></symbol>
<symbol id="clock" viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/></symbol>
<symbol id="pin" viewBox="0 0 24 24"><path d="M20 10q0 5-8 12Q4 15 4 10a8 8 0 1 1 16 0"/><circle cx="12" cy="10" r="3"/></symbol>
<symbol id="ig" viewBox="0 0 24 24"><rect x="2" y="2" width="20" height="20" rx="6"/><circle cx="12" cy="12" r="4.5"/><circle cx="18" cy="6" r=".6"/></symbol>
<symbol id="calendar" viewBox="0 0 24 24"><rect x="3" y="5" width="18" height="16" rx="2"/><path d="M7 3v4m10-4v4M3 10h18M8 14h1m3 0h1m3 0h1M8 17h1m3 0h1"/></symbol>
</svg>
<header id="inicio">
<img class="cover" src="$cover" alt="$coverAlt" fetchpriority="high" width="1672" height="941">
<div class="wrap bar">
 <a class="brand" href="#inicio"><img class="logo" src="$logo" alt="" width="58" height="58">$name</a>
 <nav id="links"><a href="#ementa">Ementa</a><a href="#horarios">Horários</a><a href="#contactos">Contactos</a></nav>
 <a class="btn outline book" href="https://wa.me/$number"><svg aria-hidden="true"><use href="#calendar"/></svg>Reservar <span>mesa</span></a>
 <button id="toggle" hidden aria-label="Menu" aria-expanded="false" aria-controls="links"><svg aria-hidden="true" viewBox="0 0 24 24"><path d="M2 6h20M2 12h20M2 18h20"/></svg></button>
</div>
<div class="wrap intro">
 <h1>$headline</h1>
 <p>$description</p>
 <div class="actions">
  <a class="btn book" href="https://wa.me/$number"><svg aria-hidden="true"><use href="#chat"/></svg>Reservar mesa</a>
  <a class="text-link" href="#ementa">Ver ementa</a>
 </div>
 <svg class="sun" aria-hidden="true" viewBox="0 0 160 122">
 <path d="M3 103q29-13 65-5t53 2M29 108q22-4 51 3t41-2M46 116l16 2M26 96a26 26 0 0 1 52 2M15 88l-9-2m14-8-12-6m19-3-7-8m18 2-6-12m17 9-1-16m13 17 2-11m9 16 6-10m1 18 11-7m-6 17 14-4m-9 13h8"/>
 <path d="M132 106Q140 67 124 39Q147 66 138 107M124 39Q104 15 73 23Q91 8 112 22L97 7Q117 10 126 36Q130 12 141 4Q138 23 130 34Q146 21 156 26L132 39Q151 43 154 65Q145 55 130 43M124 39Q102 27 81 49L96 44L91 53Q105 42 119 43Q98 52 103 80L109 64L111 70Q112 54 124 46"/>
 </svg>
</div>
</header>
<main>
<section id="horarios" aria-label="Horários e localização">
<div class="wrap strip-layout">
<button id="strip-toggle" type="button" aria-controls="details" hidden>
 <svg aria-hidden="true" viewBox="0 0 24 24">
  <path class="pause" d="M8 5v14M16 5v14"/>
  <path class="play" d="M7 4l13 8-13 8z"/>
 </svg>
</button>
<div class="marquee" id="details"><div class="track">
<div class="info">$schedule
 <a href="$maps"><span class="print" aria-hidden="true"></span><span><strong>Localização</strong>$location<br>$municipality</span></a>
</div>
</div></div>
</div>
</section>
<section class="wrap menu" id="ementa">
 <h2>Ementa</h2>
 <div class="meals" aria-label="Refeição" hidden>$tabs</div>
 <div class="pictures">$pictures</div>
 <div class="panels">$menu</div>
</section>
<section id="contactos">
 <img class="cover" src="$photo" alt="$alt" loading="lazy">
 <div class="wrap">
  <h2>Visite-nos<br>em $location</h2>
  <p>$address<br>$city</p>
  <a class="map" href="$maps"><svg aria-hidden="true"><use href="#pin"/></svg>Abrir no Google Maps</a>
  <div class="direct"><a href="tel:+$number">$phone</a><a href="https://wa.me/$number">WhatsApp</a></div>
  $rating
 </div>
</section>
</main>
<footer><div class="wrap"><a class="brand" href="#inicio">$name</a><a class="instagram" href="$instagram"><svg aria-hidden="true"><use href="#ig"/></svg>Instagram</a></div></footer>
<dialog aria-labelledby="title">
<form method="dialog"><button aria-label="Fechar" id="close">×</button></form>
<h2 id="title">Reservar mesa</h2>
<p>Escolha uma hora e envie o pedido pelo WhatsApp. A equipa confirma a reserva por mensagem.</p>
<label id="meal-label" hidden>Refeição<select id="service"></select></label>
<form action="https://wa.me/$number">
<label>Data<input type="date" id="date" required></label>
<label>Hora<select id="time" required><option value="">Escolha a data primeiro</option></select></label>
<label>Pessoas<input type="number" min="1" value="2" required id="people"></label>
<p id="notice" role="status"></p>
<input type="hidden" name="text" id="message">
<button class="btn" type="submit">Continuar no WhatsApp</button>
</form>
</dialog>
</body></html>

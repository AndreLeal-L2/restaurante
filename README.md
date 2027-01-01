# Restaurantes · Planeta Brasil

Abrir index.html diretamente. Não exige servidor, instalação ou chave de API.

## Deploy estático

Usar a branch `main` e a raiz do repositório (`.`) como diretório de publicação. Deixar os comandos de instalação e de build em branco. O `index.html` já está gerado e usa caminhos relativos.

Depois de alterar `cliente.json` ou `pagina.tpl`, executar `python3 build.py` e incluir o `index.html` atualizado no mesmo commit. Para testar localmente, executar `python3 -m http.server 8117 --bind 127.0.0.1` e abrir [a página local](http://127.0.0.1:8117/).

## Adaptar a outro restaurante

1. Duplicar a pasta. Substituir logo e fotografia em assets (logótipo quadrado, fotografia horizontal 16:9 com o assunto à direita). Trocar as fontes com as respetivas licenças e as cores em marca.css.
2. Alterar cliente.json. Usar telefone internacional com indicativo e WhatsApp ativo. A nota pode ficar vazia. Os dias vão de 0 (domingo) a 6 (sábado). Usar horas HH:MM no próprio dia. Os pedidos são feitos em intervalos de 30 minutos até meia hora antes do fecho. A zona horária é a do restaurante.
3. Editar pagina.tpl para outros textos ou secções, site.js para o comportamento e site.css para a apresentação. Executar python3 build.py nesta pasta. O index.html é gerado de novo, incluindo os dados estruturados de restaurante.
4. Testar no telemóvel e computador. Publicar apenas index.html, assets, site.js e os quatro ficheiros CSS. Não há base de dados nem verificação de lotação. O restaurante confirma cada pedido via WhatsApp. Sem JavaScript, o botão abre uma conversa direta.

## Fontes e validação antes da publicação

- https://www.instagram.com/planetabrasil_restaurante/ — avatar público de 150 px, nome, self-service e rodízio. Pedir autorização e original vetorial. O feed completo não estava disponível.
- Google Maps, local indicado pelo cliente em 41.3907852, -8.7362343. A fotografia indicada mostra carnes e acompanhamentos. Não foi reproduzida no site. A imagem de picanha é ilustrativa, gerada por IA. Substituir por uma fotografia autorizada e atualizar legenda e alt.
- https://pt.restaurantguru.com/Restaurante-Planeta-Brasil-Povoa-de-Varzim — morada, telefone, reservas, almoços e horário de jantar. Também indica take-away, cartões e acessibilidade, a validar antes de anunciar.
- https://localportugal.net/categoria/cozinha-brasileira-internacional/porto — WhatsApp, buffet, diária, bebida e café, rodízio e nota. Validar o preço, inclusões e outras sessões de rodízio com a equipa.
- https://restaurantes.com.pt/f/planeta-brasil-buffet-brasileiro-30225/ — nota 4,7 e almoços. Omite jantares. A contagem e a pontuação variam por fonte. Rever nota, horários, feriados, ementa, última entrada e número de reservas antes de publicar.

## Imagens e identidade visual

A fotografia de abertura usa cover e coverAlt. A fotografia junto à morada usa photo e alt. O título da secção de contactos usa location e a faixa de horários usa também municipality. A faixa dos horários usa as duas primeiras gravuras de assets/gravuras.webp. A localização usa uma ilustração dos Arcos de Vila do Conde, criada com IA. A morada é em Beiriz, Póvoa de Varzim. Para adaptar a ilustração a outro cliente, alterar a variável --location-art em marca.css.

Para mudar a ementa, editar services. Cada refeição com image e alt mostra a sua própria fotografia. Sem image, o site usa photo e alt. O campo presentation admite buffet e rodizio para os pratos com fundo laranja, circle para imagens transparentes sobre um círculo e plain para fotografias sem moldura. Os ficheiros assets/buffet.webp e assets/rodizio.webp usam o mesmo enquadramento de 976 × 834 px. A máscara de rodizio inclui a ponta do espeto. As ligações de almoço e jantar selecionam a refeição e o formulário sugere um dia compatível com o serviço. O horário só representa pedidos possíveis e não garante mesa.

A direção visual segue MengTo/Skills na revisão e822e1e, com Image to Code, Editorial Service Booking e No AI Design Slop. A tipografia usa Bodoni Moda e Manrope, ambas com licença OFL incluída. As imagens dos pratos são ilustrativas. Confirmar com o restaurante o número de porta, horários e preços antes de divulgar ao público.

## Movimento

A faixa de horários desliza da direita para a esquerda. O botão fixo permite pausar e retomar no mesmo ponto. O movimento suspende-se durante a leitura com o rato ou o teclado e quando a faixa sai do ecrã. É possível deslizar a faixa com o dedo mesmo em pausa.

A preferência de pausa é guardada localmente em `horarios.rotationStopped`. Ao abrir a página com a pausa guardada ou com movimento reduzido, os horários aparecem em formato estático até ativar o movimento. Sem JavaScript as ligações permanecem acessíveis.

# AraraWeb · hub de demonstrações

A raiz conserva o modelo aprovado e a publicação anterior. Cada pasta em
`clientes/` é uma cópia independente. O projeto do Planeta Brasil usa
`clientes/planeta-brasil`. Os ficheiros públicos são idênticos aos da raiz.

## Criar um site

1. Na raiz do repositório Git, execute `python3 hub.py novo pizzaria-roma`.
2. Em `clientes/pizzaria-roma/cliente.json`, substitua todos os dados de exemplo, incluindo contactos, Instagram, Maps, preços, horários, imagens e textos alternativos. Os campos opcionais `seoTitle` e `seoDescription` substituem os metadados automáticos. Use por exemplo `"ocultar": ["horarios", "contactos"]` para esconder secções. Também pode ocultar `ementa`. Mantenha pelo menos um serviço para as reservas.
3. Troque as imagens em `public/assets/`. Em `public/marca.css`, ajuste cores, fontes, `--etchings` (gravuras da faixa, três posições horizontais) e `--location-art` (ilustração local). Ao trocar fontes atualize também o preload em `pagina.tpl`. Edite esse modelo local para outras redes e textos. Remova imagens antigas sem uso.
4. Execute `python3 hub.py gerar pizzaria-roma` e teste com `python3 -m http.server 8117 --bind 127.0.0.1 --directory clientes/pizzaria-roma/public`. Confira a mensagem e o número do WhatsApp antes de publicar. Inclua o HTML gerado no commit.
5. Execute `python3 -m unittest` para confirmar a integridade do original e a criação isolada de um cliente.

## Hub na Vercel

Adicione a pasta do restaurante à lista em `demos.json` apenas quando estiver pronto.
Execute `python3 publicar.py` e `python3 -m http.server 8117 --bind 127.0.0.1 --directory dist`.
A pasta dist é regenerada. A raiz e o erro 404 na Vercel pedem para reabrir o link recebido. Cada restaurante
tem um link direto como `/planeta-brasil/`. Noindex não é controlo de acesso.

Use um único projeto Vercel, com a raiz do repo e preset Other. O vercel.json da
raiz seleciona o comando e a saída. Só o conteúdo de public dos clientes listados
é publicado juntamente com o aviso. Qualquer pessoa com o endereço pode abrir a demonstração. As configurações individuais continuam disponíveis para
publicação separada. Para prospeção comercial use um plano compatível.

## Referência do modelo original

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

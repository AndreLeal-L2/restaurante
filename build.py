import json
from html import escape
from pathlib import Path
from string import Template

root = Path(__file__).parent
data = json.loads((root / 'cliente.json').read_text())
fields = {key: escape(value) for key,value in data.items() if isinstance(value,str)}
fields['number'] = ''.join(filter(str.isdigit, data['phone']))
fields['headline'] = '<br>'.join(map(escape,data['headline']))
fields['rating'] = f'<a class="rating" href="{fields["maps"]}"><span aria-hidden="true">★★★★★</span> {fields["rating"]} no Google</a>' if data.get('rating') else ''
fields['schedule'] = fields['menu'] = fields['tabs'] = fields['pictures'] = ''
for i, service in enumerate(data['services']):
    s = {k:escape(v) for k,v in service.items() if isinstance(v,str)}
    hours = '{when}, das {start} às {end}'.format(**s)
    fields['schedule'] += f"""<a href="#ementa" data-meal="{i}">
        <span class="print" aria-hidden="true"></span>
        <span><strong>{s['label']}</strong>{s['when']}<br>{s['start']} às {s['end']}</span></a>"""
    fields['tabs'] += f'<button type="button" id="meal-{i}" aria-controls="panel-{i}">{s["label"]}</button>'
    fields['menu'] += f"""<article id="panel-{i}" aria-labelledby="meal-{i}">
        <h3>{s['title']}</h3>
        <p class="hours">{hours}</p>
        <p>{s['text']}</p><strong class="price">{s['price']}</strong>
        <a class="btn book" data-service="{i}" href="https://wa.me/{fields['number']}">
        <svg aria-hidden="true"><use href="#chat"/></svg>Reservar mesa</a></article>"""
    image = s.get('image') or fields['photo']
    alt = s.get('alt') or fields['alt']
    hidden = ' hidden' if i else ''
    style = s.get('presentation', 'plain')
    fields['pictures'] += f'<img{hidden} class="meal-photo" data-photo="{i}" data-style="{style}" src="{image}" alt="{alt}" loading="lazy">'
def embed(obj):
    return json.dumps(obj,ensure_ascii=False).replace('<',r'\u003c')
fields['config'] = embed({k:data[k] for k in ('zone','services','name')})
fields['schema'] = embed({'@context':'https://schema.org','@type':'Restaurant','name':data['name'],
    'telephone':data['phone'],'address':data['address']+', '+data['city'],'hasMap':data['maps'],
    'sameAs':[data['instagram']],'servesCuisine':data['cuisine'],'openingHoursSpecification':[
    {'@type':'OpeningHoursSpecification','opens':s['start'],'closes':s['end'],
    'dayOfWeek':['Sunday Monday Tuesday Wednesday Thursday Friday Saturday'.split()[d] for d in s['days']]} for s in data['services']]})
(root/'index.html').write_text(Template((root/'pagina.tpl').read_text()).substitute(fields))

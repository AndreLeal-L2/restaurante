"""Cria sites independentes a partir da versão aprovada na raiz."""
import argparse
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parent
CLIENTS = ROOT / 'clientes'
ORIGINAL = 'planeta-brasil'
PUBLIC = ['index.html', 'base.css', 'site.css', 'marca.css', 'tokens.css', 'site.js']
VERCEL = {
    'framework': None,
    'outputDirectory': 'public',
    'ignoreCommand': 'test -n "$VERCEL_GIT_PREVIOUS_SHA" && git diff --quiet "$VERCEL_GIT_PREVIOUS_SHA" HEAD -- .'
}


def create(slug):
    dest = CLIENTS / slug
    CLIENTS.mkdir(exist_ok=True)
    if dest.exists():
        sys.exit('Cliente já existe. Nenhum ficheiro foi substituído.')
    with tempfile.TemporaryDirectory(dir=CLIENTS) as tmp:
        folder = Path(tmp)
        public = folder / 'public'
        public.mkdir()
        assets = subprocess.check_output(['git', 'ls-files', 'assets/'], cwd=ROOT, text=True)
        for file in PUBLIC + assets.splitlines():
            target = public / file
            target.parent.mkdir(exist_ok=True)
            shutil.copyfile(ROOT / file, target)
        for file in ['cliente.json', 'pagina.tpl']:
            shutil.copyfile(ROOT / file, folder / file)
        (folder / 'vercel.json').write_text(json.dumps(VERCEL, indent=2) + '\n')
        render(folder)
        if (public / 'index.html').read_bytes() != (ROOT / 'index.html').read_bytes():
            sys.exit('A versão gerada difere do original.')
        folder.rename(dest)


def render(folder):
    public = folder / 'public'
    data = json.loads((folder / 'cliente.json').read_text())
    template = (folder / 'pagina.tpl').read_text()
    hidden = set(data.get('ocultar', []))
    if hidden - {'horarios', 'ementa', 'contactos'}:
        sys.exit('Secção desconhecida em ocultar.')
    for section in hidden:
        template = template.replace(f'id="{section}"', f'id="{section}" style="display:none"')
        template = re.sub(f'<a [^>]*href="#{section}">[^<]*</a>', '', template)
    if 'seoTitle' in data:
        template = template.replace('$name | $description', '$seoTitle')
    if 'seoDescription' in data:
        template = re.sub('(<meta name="description" content=")[^"]*', r'\g<1>$seoDescription', template)
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp)
        shutil.copyfile(ROOT / 'build.py', work / 'build.py')
        (work / 'pagina.tpl').write_text(template)
        (work / 'cliente.json').write_text(json.dumps(data))
        subprocess.run([sys.executable, 'build.py'], cwd=work, check=True)
        html = (work / 'index.html').read_text()
    if 'ementa' in hidden:
        html = re.sub(r'href="#ementa" data-meal="\d+"', 'href="https://wa.me/' +
                      ''.join(filter(str.isdigit, data['phone'])) + '"', html)
    for asset in re.findall(r'(?:src|href)="(assets/[^"]+)"', html):
        if not (public / asset).is_file():
            sys.exit(f'Ficheiro em falta: {asset}')
    (public / 'index.html').write_text(html)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('action', choices=['novo', 'gerar'])
    parser.add_argument('cliente')
    args = parser.parse_args()
    if not re.fullmatch('[a-z0-9]+(-[a-z0-9]+)*', args.cliente):
        parser.error('Use letras minúsculas, números e hífen.')
    if args.action == 'novo':
        create(args.cliente)
    elif args.cliente == ORIGINAL:
        parser.error('Versão aprovada protegida.')
    else:
        render(CLIENTS / args.cliente)

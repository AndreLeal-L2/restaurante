"""Empacota apenas as demonstrações selecionadas para a Vercel."""
from html import escape
import json
from pathlib import Path
import re
import shutil
import tempfile

ROOT = Path(__file__).resolve().parent


def publish(root):
    slugs = json.loads((root / 'demos.json').read_text())
    if not isinstance(slugs, list) or not slugs:
        raise ValueError('Selecione pelo menos uma demonstração.')
    cards = []
    with tempfile.TemporaryDirectory(dir=root) as tmp:
        stage = Path(tmp) / 'dist'
        stage.mkdir()
        for slug in slugs:
            if not re.fullmatch('[a-z0-9]+(-[a-z0-9]+)*', slug):
                raise ValueError(slug)
            client = root / 'clientes' / slug
            data = json.loads((client / 'cliente.json').read_text())
            source = client / 'public'
            if not (source / 'index.html').is_file() or source.resolve() != source:
                raise ValueError(slug)
            if any(p.is_symlink() for p in source.rglob('*')):
                raise ValueError('Remova links simbólicos de public.')
            shutil.copytree(source, stage / slug, ignore=shutil.ignore_patterns('.*'))
            name = escape(data['name'])
            cover = escape(data['cover'])
            cards.append(f'<a href="./{slug}/"><img src="./{slug}/{cover}" alt=""><span>{name}</span>↗</a>')
        page = (root / 'catalogo.html').read_text().replace('<!-- sites -->', '\n'.join(cards))
        (stage / 'index.html').write_text(page)
        out = root / 'dist'
        if out.exists():
            out.rename(Path(tmp) / 'anterior')
        stage.rename(out)


if __name__ == '__main__':
    publish(ROOT)

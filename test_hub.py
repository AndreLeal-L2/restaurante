import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

import hub


class HubTest(unittest.TestCase):
    def test_isolation(self):
        original = hub.CLIENTS / hub.ORIGINAL / 'public'
        with tempfile.TemporaryDirectory() as temp, patch.object(hub, 'CLIENTS', Path(temp)):
            hub.create('teste')
            folder = Path(temp) / 'teste'
            for path in original.rglob('*'):
                if path.is_file():
                    relative = path.relative_to(original)
                    self.assertEqual(path.read_bytes(), (hub.ROOT / relative).read_bytes())
                    self.assertEqual(path.read_bytes(), (folder / 'public' / relative).read_bytes())
            config = folder / 'cliente.json'
            data = json.loads(config.read_text())
            data.update(name='Teste & Cia', ocultar=['ementa', 'contactos'],
                        seoTitle='Título', seoDescription='Descrição', phone='+351900000000')
            config.write_text(json.dumps(data))
            hub.render(folder)
            html = (folder / 'public/index.html').read_text()
            for value in ['Teste &amp; Cia', '<title>Título</title>', 'content="Descrição"',
                          'wa.me/351900000000', 'id="contactos" style="display:none"']:
                self.assertIn(value, html)
            self.assertNotIn('href="#ementa"', html)
            with self.assertRaises(SystemExit):
                hub.create('teste')
            self.assertNotIn('Teste &amp; Cia', (original / 'index.html').read_text())


class PublicacaoTest(unittest.TestCase):
    def test_sem_catalogo(self):
        from publicar import publish
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp).resolve()
            (root / 'acesso.html').write_bytes((hub.ROOT / 'acesso.html').read_bytes())
            (root / 'demos.json').write_text('["cliente-teste"]')
            site = root / 'clientes/cliente-teste/public'
            site.mkdir(parents=True)
            (site / 'index.html').write_text('Demonstração')
            publish(root)
            for name in ['index.html', '404.html']:
                page = (root / 'dist' / name).read_text()
                self.assertIn('Volte a abrir o link', page)
                self.assertNotIn('cliente-teste', page)
                self.assertNotIn('<a ', page)
            self.assertEqual((root / 'dist/cliente-teste/index.html').read_text(), 'Demonstração')

#!/usr/bin/env python3
"""Génère les pages web légales ES/IT depuis lib/pages/auth/legal_content_{es,it}.dart.
Sortie : website/{es,it}/ et lexday-web/public/{es,it}/ (servi par lexday.fr).
Usage : python3 tool/gen_legal_web.py   (depuis la racine du repo)"""
import re, html, os

LANGS = {
  'es': dict(lang='es-ES', back='Volver', home='Inicio', fr='Français', en='English',
             titles={'privacy':'Política de Privacidad','terms':'Condiciones de Uso','legal-notice':'Aviso Legal'},
             consts={'privacy':'kPrivacyPolicyEs','terms':'kTermsOfUseEs','legal-notice':'kLegalNoticeEs'},
             desc='para la aplicación LexDay'),
  'it': dict(lang='it-IT', back='Indietro', home='Home', fr='Français', en='English',
             titles={'privacy':'Informativa sulla Privacy','terms':'Condizioni d’Uso','legal-notice':'Note Legali'},
             consts={'privacy':'kPrivacyPolicyIt','terms':'kTermsOfUseIt','legal-notice':'kLegalNoticeIt'},
             desc='per l’app LexDay'),
}
FILES = {'privacy':'privacy','terms':'terms','legal-notice':'legal-notice'}
FR_PATH = {"privacy": "privacy.html", "terms": "cgu.html", "legal-notice": "mentions-legales.html"}
STR = r"'((?:[^'\\]|\\.)*)'"

def unq(s): return re.sub(r"\\(.)", r"\1", s)

def parse(src, const):
    i = src.index(f"const LegalDoc {const} = LegalDoc(")
    j = src.find("\nconst LegalDoc ", i + 10)
    body = src[i: j if j > 0 else len(src)]
    subtitle = unq(re.search(r"subtitle: " + STR, body).group(1))
    sections = []
    for m in re.finditer(r"LegalSection\(" + STR + r", \[(.*?)\n    \]\),", body, re.S):
        title, inner = unq(m.group(1)), m.group(2)
        blocks = []
        for b in re.finditer(r"LegalBlock\.(p|h3)\(" + STR + r"\)|LegalBlock\.ul\(\[(.*?)\]\)", inner, re.S):
            if b.group(1): blocks.append((b.group(1), unq(b.group(2))))
            else: blocks.append(('ul', [unq(x) for x in re.findall(r"^\s*" + STR + ",", b.group(3), re.M)]))
        sections.append((title, blocks))
    return subtitle, sections

def inline(t):
    t = html.escape(t, quote=False)
    return re.sub(r"\*\*(.+?)\*\*", r"<strong>\1</strong>", t)

css = open("website/privacy.html", encoding="utf-8").read()
css = css[css.index("<style>"): css.index("</style>") + 8]
base = "https://www.lexday.fr"

for code, L in LANGS.items():
    src = open(f"lib/pages/auth/legal_content_{code}.dart", encoding="utf-8").read()
    for slug, const in L['consts'].items():
        subtitle, sections = parse(src, const)
        assert sections, (code, slug)
        out = []
        for title, blocks in sections:
            out.append(f"    <h2>{html.escape(title)}</h2>")
            for kind, val in blocks:
                if kind == 'p': out.append(f"    <p>{inline(val)}</p>")
                elif kind == 'h3': out.append(f"    <h3>{inline(val)}</h3>")
                else:
                    out.append("    <ul>"); out += [f"      <li>{inline(i)}</li>" for i in val]; out.append("    </ul>")
        T = L['titles']
        nav = f'<a href="/">{L["home"]}</a>' + "".join(
            f'<a href="{FILES[s]}.html">{T[s]}</a>' for s in T if s != slug)
        alts = "\n".join([
            f'  <link rel="alternate" hreflang="fr" href="{base}/{FR_PATH[slug]}" />',
            f'  <link rel="alternate" hreflang="en-GB" href="{base}/en/{FILES[slug]}.html" />'] +
            [f'  <link rel="alternate" hreflang="{LANGS[c]["lang"].split("-")[0]}" href="{base}/{c}/{FILES[slug]}.html" />' for c in LANGS])
        page = f"""<!DOCTYPE html>
<html lang="{L['lang']}">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>{T[slug]} - LexDay</title>
  <meta name="description" content="{T[slug]} {L['desc']}." />
{alts}
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link href="https://fonts.googleapis.com/css2?family=DM+Sans:ital,opsz,wght@0,9..40,300..800;1,9..40,300..800&display=swap" rel="stylesheet" />
  {css}
</head>
<body>
  <div class="wrap">
    <a class="back" href="/">&larr; {L['back']}</a>

    <h1>{T[slug]}</h1>
    <p class="subtitle">{html.escape(subtitle)}</p>

""" + "\n".join(out) + f"""

    <footer>
      <div>&copy; <span id="y"></span> LexDay</div>
      <div style="display:flex;gap:14px;flex-wrap:wrap;">
        {nav}
        <a href="../{FR_PATH[slug]}" hreflang="fr">{L['fr']}</a><a href="../en/{FILES[slug]}.html" hreflang="en-GB">{L['en']}</a>
      </div>
    </footer>
  </div>
  <script>document.getElementById('y').textContent=new Date().getFullYear();</script>
</body>
</html>
"""
        for root in ("website", "lexday-web/public"):
            os.makedirs(f"{root}/{code}", exist_ok=True)
            open(f"{root}/{code}/{FILES[slug]}.html", "w", encoding="utf-8").write(page)
print("ok")

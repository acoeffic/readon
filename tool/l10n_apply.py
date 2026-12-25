#!/usr/bin/env python3
"""Applique un lot de traductions LexDay (sans lancer flutter gen-l10n).

Usage : python3 tool/l10n_apply.py spec.json [--dry]
Spec  : {"keys": {cle: {"fr","en","es","de","it","pt","ph": {nom: "int"|"String"}}},
         "edits": [{"file","old","new","count"(déf. 1)}]}
- ajoute les clés aux 6 .arb (+ métadonnées placeholders) ET aux classes générées
  lib/l10n/app_localizations*.dart (même format que gen-l10n ; un futur
  `flutter gen-l10n` produira le même résultat) ;
- remplace dans les sources dart (chaque `old` doit exister exactement `count` fois) ;
- tout ou rien : aucune écriture si une vérification échoue.
Clés simples uniquement (pas de plural/select) : mettre ces cas à la main dans les .arb.
"""
import json, re, sys, os
LANGS = ['fr', 'en', 'es', 'de', 'it', 'pt']
D = 'lib/l10n'

def rd(p): return open(p, encoding='utf-8').read()

def dq(s):  # chaîne dart entre quotes simples
    s = s.replace('\\', '\\\\').replace("'", "\\'").replace('$', '\\$').replace('\n', '\\n')
    return s

def dart_value(text, ph):
    s = dq(text)
    for n in ph: s = s.replace('{' + n + '}', '${' + n + '}')
    return s

def sig(key, ph):
    if not ph: return f'String get {key}'
    return f'String {key}(' + ', '.join(f'{t} {n}' for n, t in ph.items()) + ')'

def main():
    spec = json.load(open(sys.argv[1], encoding='utf-8')); dry = '--dry' in sys.argv
    out = {}  # chemin -> nouveau contenu
    arb = {l: rd(f'{D}/app_{l}.arb') for l in LANGS}
    cur = {l: json.loads(arb[l]) for l in LANGS}
    new_keys = {}
    for k, v in spec.get('keys', {}).items():
        assert re.fullmatch(r'[a-z][A-Za-z0-9]*', k), k
        for l in LANGS: assert l in v and v[l].strip(), (k, l)
        ph = v.get('ph', {})
        for l in LANGS:  # mêmes placeholders partout
            found = set(re.findall(r'\{(\w+)\}', v[l])); assert found == set(ph), (k, l, found, ph)
        if k in cur['fr']:
            assert cur['fr'][k] == v['fr'], f'clé existante différente: {k}'
            continue
        new_keys[k] = v
    # arb
    for l in LANGS:
        s = arb[l].rstrip()
        assert s.endswith('}')
        s = s[:-1].rstrip()
        for k, v in new_keys.items():
            s += ',\n  ' + json.dumps(k) + ': ' + json.dumps(v[l], ensure_ascii=False)
            if v.get('ph'):
                meta = {'placeholders': {n: {'type': t} for n, t in v['ph'].items()}}
                s += ',\n  ' + json.dumps('@' + k) + ': ' + json.dumps(meta, indent=2, ensure_ascii=False).replace('\n', '\n  ')
        s += '\n}\n'
        if new_keys: json.loads(s); out[f'{D}/app_{l}.arb'] = s
    # dart généré
    if new_keys:
        p = f'{D}/app_localizations.dart'; s = rd(p)
        i = s.index('abstract class AppLocalizations'); j = s.index('\n}\n', i)
        add = ''
        for k, v in new_keys.items():
            doc = v['fr'].replace('\n', '\\n').replace("'", "\\'")
            add += f"\n  /// No description provided for @{k}.\n  ///\n  /// In fr, this message translates to:\n  /// **'{doc}'**\n  {sig(k, v.get('ph', {}))};\n"
        out[p] = s[:j] + '\n' + add.rstrip('\n') + s[j:] if False else s[:j] + '\n' + add + s[j:]
        for l in LANGS:
            p = f'{D}/app_localizations_{l}.dart'; s = rd(p).rstrip()
            assert s.endswith('}')
            s = s[:-1].rstrip() + '\n'
            for k, v in new_keys.items():
                ph = v.get('ph', {}); val = dart_value(v[l], ph)
                if ph: s += f"\n  @override\n  {sig(k, ph)} {{\n    return '{val}';\n  }}\n"
                else: s += f"\n  @override\n  {sig(k, ph)} =>\n      '{val}';\n"
            out[p] = s + '}\n'
    # sources
    for e in spec.get('edits', []):
        p = e['file']; s = out.get(p) or rd(p)
        n = e.get('count', 1); c = s.count(e['old'])
        assert c == n, f"{p}: attendu {n} occurrence(s), trouvé {c} pour:\n{e['old']}"
        s = s.replace(e['old'], e['new'])
        if 'AppLocalizations' in e['new'] and 'app_localizations.dart' not in s and not p.startswith('lib/l10n'):
            raise AssertionError(f'{p}: import app_localizations.dart manquant')
        out[p] = s
    for p, s in out.items():
        if p.endswith('.dart') and not p.startswith('lib/l10n'):
            o = open(p, encoding='utf-8').read()
            bal = lambda x: tuple(x.count(a) - x.count(b) for a, b in ('{}', '()', '[]'))
            assert bal(s) == bal(o), f'équilibre cassé: {p}'
    print(f"{len(new_keys)} nouvelle(s) clé(s), {len(spec.get('edits', []))} remplacement(s), {len(out)} fichier(s)")
    if dry: print('(dry-run, rien écrit)'); return
    for p, s in out.items(): open(p, 'w', encoding='utf-8').write(s)
    print('OK écrit')

main()

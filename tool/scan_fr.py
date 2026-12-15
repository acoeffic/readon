#!/usr/bin/env python3
"""Liste les littéraux Dart probablement français et visibles (hors debug/log/commentaires)."""
import re, os, sys
SKIP_DIRS=('lib/l10n','lib/debug','lib/pages/debug')
SKIP_FILES=('curated_lists_data','comeback_phrases','legal','terms','privacy','kindle_webview','kindle_notebook','kindle_http','kobo_')
ACC=re.compile(r"[àâäçéèêëîïôöùûüÿœÀÉÈÊÎÔÙÛ]")
WORDS=re.compile(r"\b(le|la|les|des|une?|du|de la|ton|ta|tes|ma|mon|vos?|votre|pour|avec|sans|dans|sur|et|ou|pas|plus|erreur|livres?|lecture|lire|session|ajouter|supprimer|annuler|valider|retour|suivant|terminer|commencer|choisir|aucun|aucune|tous|toutes|merci|bravo|jours?|semaine|mois|année|annee|amis?|profil|objectif|partager|ouvrir|fermer|enregistrer|modifier|chargement|réessayer|reessayer)\b",re.I)
STR=re.compile(r"""(?<![\w$])r?(?:'((?:[^'\\\n]|\\.)*)'|"((?:[^"\\\n]|\\.)*)")""")
out={}
for root,_,fs in os.walk('lib'):
    if any(root.startswith(d) for d in SKIP_DIRS): continue
    for f in fs:
        if not f.endswith('.dart') or any(k in f for k in SKIP_FILES): continue
        p=os.path.join(root,f); lines=open(p,encoding='utf-8').read().split('\n')
        for i,l in enumerate(lines,1):
            s=l.strip()
            if s.startswith(('//','///','import ','export ','part ','*')): continue
            if re.search(r"debugPrint|print\(|log\(|Logger|\.d\(|\.w\(|\.e\(|assert\(|throw |Exception\(|AnalyticsEvent|track\(|properties|'source'|case '|\bkey:|\.from\(|\.rpc\(|\.select\(|\.eq\(|\.invoke\(|Uri\.|http|RegExp|\[''?\w+'\]|\['\w+'\]",l): continue
            for m in STR.finditer(l):
                t=m.group(1) or m.group(2) or ''
                if len(t)<3 or re.fullmatch(r"[\w./:_-]+",t): continue
                if ACC.search(t) or (len(WORDS.findall(t))>=2) or (' ' in t and WORDS.search(t) and re.search(r"[A-Za-z]{4}",t) and not re.search(r"[{}]=|^\W",t) and len(t.split())>=2 and WORDS.search(t)):
                    out.setdefault(p,[]).append((i,t))
tot=sum(len(v) for v in out.values())
if len(sys.argv)>1:
    for p in sys.argv[1:]:
        for i,t in out.get(p,[]): print(f'{i}: {t[:110]}')
else:
    for p,v in sorted(out.items(),key=lambda x:-len(x[1])): print(len(v),p)
    print('TOTAL',tot,'fichiers',len(out))

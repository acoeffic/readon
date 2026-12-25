#!/usr/bin/env python3
"""Détecte les `const` ancêtres d'une expression AppLocalizations.of(context) / l10n (heuristique).
Usage: python3 tool/check_const_l10n.py [fichiers...]  (défaut: fichiers lib/*.dart modifiés selon git)"""
import re, subprocess, sys
files = sys.argv[1:] or subprocess.check_output(['git','diff','--name-only','--','lib'],text=True).split()
files = [f for f in files if f.endswith('.dart') and '/l10n/' not in f]
pat = re.compile(r"deviceL10n\(\)|AppLocalizations\.of\(context\)|\bl10n\.|\bl\.[a-z]|\bl2\.")
def blank_strings(s):
    out=[];i=0;n=len(s)
    while i<n:
        c=s[i]
        if c=='/' and s[i:i+2]=='//':
            j=s.find('\n',i); j=n if j<0 else j
            out.append(' '*(j-i)); i=j; continue
        if c in '\'"':
            q=c; j=i+1
            while j<n and s[j]!=q and s[j]!='\n':
                j+=2 if s[j]=='\\' else 1
            out.append(c+' '*(max(j-i-1,0))+(q if j<n and s[j]==q else '')); i=j+1; continue
        out.append(c); i+=1
    return ''.join(out)
bad=0
for f in files:
    try: raw=open(f,encoding='utf-8').read()
    except FileNotFoundError: continue
    s=blank_strings(raw)
    # on cherche dans le texte brut les usages, mais on analyse la version sans chaînes
    for m in pat.finditer(raw):
        pos=m.start(); depth=0; i=pos-1; found=None
        while i>=0:
            c=s[i]
            if c in ')]}': depth+=1
            elif c in '([{':
                if depth==0:
                    before=s[max(0,i-80):i]
                    if re.search(r'\bconst\s+[\w.<>?, ]*$',before) or re.search(r'\bconst\s*$',before):
                        found=(i,before.strip()[-40:]); break
                else: depth-=1
            elif c==';' and depth==0: break
            i-=1
        if found:
            line=raw.count('\n',0,pos)+1; bad+=1
            print(f'{f}:{line}: ancêtre const -> ...{found[1]}')
print('OK' if not bad else f'{bad} problème(s)')
sys.exit(1 if bad else 0)

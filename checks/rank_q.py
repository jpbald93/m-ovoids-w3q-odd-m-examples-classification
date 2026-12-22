import sys
sys.argv=['x','/tmp/gencode/movoidb/supp/paper/paperB.tex']
src=open('independent_check.py').read().replace("if __name__ == '__main__':\n    main()","")
ns={}; exec(src, ns)
addf, negf, mulf, exp, log = ns['gf81']()
pw=[1]
for _ in range(200): pw.append(mulf(pw[-1], 3))
pairs=[(al,be) for al in range(81) for be in range(81) if addf(ns['gf81_pow'](mulf,al,10), negf(ns['gf81_pow'](mulf,be,10)))==negf(1)]
rows=[]
for al,be in pairs:
    row=[0]*172
    for i in range(10):
        v=addf(al,mulf(be,pw[8*i%80])); row[12+16*i+log[v]%16]+=1
    rows.append(row)
for i in range(10):
    for e in range(2):
        row=[0]*172; row[i]+=1; row[10+e]+=1
        for c in range(16):
            if c%2==(e-i)%2: row[12+16*i+c]+=1
        rows.append(row)
import sympy as sp
from sympy.polys.matrices import DomainMatrix
from sympy.polys.domains import QQ
M=DomainMatrix([[QQ(x) for x in r] for r in rows], (len(rows),172), QQ)
print('rank over Q:', M.rank(), flush=True)

#!/usr/bin/env python3
"""Independent re-implementation (no supplement code imported) of the checks of Paper B:

 (A) the 5-ovoid of W(3,13) (Theorem 8.2, Table 4) and the 7-ovoid of W(3,17)
     (Theorem 8.4, Table 5), rebuilt from the matrix g and the printed point words of
     paperB.tex; W(3,q) is built from the alternating form from the definitions;
 (B) the six arrays of Table 7 (Theorem 9.2): the model equations of Proposition 9.1
     (row equations and the 720 pair equations) with an independent GF(81) arithmetic;
     rank / number of equations; the total size; and the numbers of hyperbolic lines by
     intersection size (computed in the E + E model from the definitions), compared with
     the six lists of Proposition 8.1(d).

Usage: python3 independent_check.py <paperB.tex>
"""
import sys, re, itertools
from collections import defaultdict, Counter

TEX = open(sys.argv[1], encoding='utf-8').read()


# ----------------------------------------------------------------------------------
# (A) W(3,q), q prime: points, totally isotropic lines, matrix action
# ----------------------------------------------------------------------------------
def build_W3_prime(q):
    """Points = normalised nonzero vectors in GF(q)^4, B(x,y) = x0 y1 - x1 y0 + x2 y3 - x3 y2.
    Returns pts, idx, perp masks (int bitmasks), and the t.i. lines as bitmasks."""
    pts = []
    for x in itertools.product(range(q), repeat=4):
        if not any(x):
            continue
        if next(v for v in x if v) != 1:
            continue
        pts.append(x)
    idx = {p: i for i, p in enumerate(pts)}
    n = len(pts)
    P = pts
    perp = [0]*n
    for i in range(n):
        x0, x1, x2, x3 = P[i]
        m = 0
        for j in range(n):
            y = P[j]
            if (x0*y[1] - x1*y[0] + x2*y[3] - x3*y[2]) % q == 0:
                m |= (1 << j)
        perp[i] = m
    lines = set()
    for i in range(n):
        mm = perp[i] >> (i+1)
        base = i + 1
        while mm:
            b = mm & -mm
            j = base + b.bit_length() - 1
            mm ^= b
            lines.add(perp[i] & perp[j])
    return pts, idx, perp, lines


def act_matrix(g, q, v):
    w = [sum(g[i][j]*v[j] for j in range(4)) % q for i in range(4)]
    lead = next(x for x in w if x)
    inv = pow(lead, q-2, q)
    return tuple((x*inv) % q for x in w)


def matmul(A, B, q):
    return [[sum(A[i][k]*B[k][j] for k in range(4)) % q for j in range(4)] for i in range(4)]


def matpow(A, e, q):
    R = [[1 if i == j else 0 for j in range(4)] for i in range(4)]
    for _ in range(e):
        R = matmul(R, A, q)
    return R


def parse_g(tex, q):
    for m in re.finditer(r'g=\\begin\{pmatrix\}([0-9&\\\\]+)\\end\{pmatrix\}\\in\\Sp\(4,%d\)' % q, tex):
        block = m.group(1)
        rows = re.findall(r'((?:\d+&){3}\d+)', block)
        if len(rows) == 4:
            return [[int(x) for x in r.split('&')] for r in rows]
    raise AssertionError(q)


def parse_table_words(tex, label, digits):
    i = tex.index('\\label{%s}' % label)
    start = tex.rfind('\\begin{table}', 0, i)
    blk = tex[start:i]
    words = re.findall(r'\\texttt\{([0-9a-%s]{4})\}' % digits, blk)
    return words


def check_ovoid(q, m, g, words, digits, norb):
    val = {c: 10 + k for k, c in enumerate('abcdefg')}
    def dec(w):
        return tuple(val.get(c, int(c) if c.isdigit() else None) for c in w)
    pts, idx, perp, lines = build_W3_prime(q)
    print(f"q={q}: {len(pts)} points, {len(lines)} totally isotropic lines")
    assert len(pts) == (q+1)*(q*q+1) and len(lines) == (q+1)*(q*q+1)
    assert all(m.bit_count() == q + 1 for m in lines)
    # g: symplectic; projective order r = least k with g^k scalar; g^r = -I
    J = [[0, 1, 0, 0], [-1 % q, 0, 0, 0], [0, 0, 0, 1], [0, 0, -1 % q, 0]]
    Gt = [[g[j][i] for j in range(4)] for i in range(4)]
    assert matmul(matmul(Gt, J, q), g, q) == [[x % q for x in row] for row in J], "not symplectic"
    negI = [[(q-1 if i == j else 0) for j in range(4)] for i in range(4)]
    def is_scalar(M):
        lam = M[0][0]
        if lam % q == 0: return False
        return all(M[i][j] == ((lam if i == j else 0) % q) for i in range(4) for j in range(4))
    r = next(k for k in range(1, (q*q+1)//2 + 1) if is_scalar(matpow(g, k, q)))
    assert not any(is_scalar(matpow(g, k, q)) for k in range(1, r)), "order smaller"
    sc = matpow(g, r, q)[0][0]
    assert sc in (1, q-1), sc
    print(f"  g symplectic; projective order {r} in PGSp(4,{q}); g^{r} = {'-I' if sc == q-1 else '+I'}; no smaller power is scalar")
    # orbits of g on points
    seen = set(); orbcount = 0
    for i in range(len(pts)):
        if i in seen: continue
        cur = pts[i]; orb = set()
        for _ in range(r):
            orb.add(idx[cur]); cur = act_matrix(g, q, cur)
        assert cur == pts[i] and len(orb) == r, ("orbit", i, len(orb))
        seen |= orb; orbcount += 1
    print(f"  {orbcount} orbits of length {r}")
    assert orbcount == norb
    reps = [dec(w) for w in words]
    reps = [r0 for r0 in reps if r0 is not None]
    print(f"  {len(words)} table words parsed")
    O = set(); orbs = set()
    for r0 in reps:
        assert r0 in idx, r0
        cur = r0; orb = set()
        for _ in range(r):
            orb.add(idx[cur]); cur = act_matrix(g, q, cur)
        orb = frozenset(orb)
        assert len(orb) == r, ("short orbit", r0)
        orbs.add(orb)
    assert len(orbs) == len(reps), "repeated orbits"
    O = set().union(*orbs)
    assert len(O) == m*(q*q+1), len(O)
    Omask = 0
    for k in O:
        Omask |= 1 << k
    cnt = Counter((L & Omask).bit_count() for L in lines)
    print(f"  union of the {len(reps)} orbits: {len(O)} points; t.i. lines by intersection size {dict(cnt)}")
    assert cnt == {m: len(lines)}
    return O


# ----------------------------------------------------------------------------------
# (B) GF(81) model for q = 9 (Proposition 9.1, Table 7)
# ----------------------------------------------------------------------------------
def gf81_tables():
    """GF(3)[X]/(X^4 + X + 2); elements are ints 0..80 (base-3 digits = coeffs)."""
    def digs(a): return [(a // 3**i) % 3 for i in range(4)]
    def undig(d): return sum(c*3**i for i, c in enumerate(d))
    def addf(a, b): return undig([(x+y) % 3 for x, y in zip(digs(a), digs(b))])
    def negf(a): return undig([(-x) % 3 for x in digs(a)])
    def mulf(a, b):
        da, db = digs(a), digs(b)
        r = [0]*7
        for i in range(4):
            for j in range(4):
                r[i+j] = (r[i+j] + da[i]*db[j]) % 3
        # X^4 = -X - 2 = 2X + 1 (mod 3)
        for d in range(6, 3, -1):
            c = r[d]
            if c:
                r[d] = 0
                r[d-4] = (r[d-4] + c*1) % 3
                r[d-3] = (r[d-3] + c*2) % 3
        return undig(r[:4])
    return addf, negf, mulf


def gf81():
    addf, negf, mulf = gf81_tables()
    # find a generator and logs
    gen = None
    for a in range(2, 81):
        cur = 1; seen = set()
        for _ in range(80):
            seen.add(cur); cur = mulf(cur, a)
        if len(seen) == 80 and cur == 1:
            gen = a; break
    assert gen is not None
    exp = [1]
    for _ in range(79):
        exp.append(mulf(exp[-1], gen))
    log = {e: i for i, e in enumerate(exp)}
    return addf, negf, mulf, exp, log


def gf81_pow(mulf, a, e):
    r = 1
    for _ in range(e):
        r = mulf(r, a)
    return r


def model_q9_checks(arrays, addf, negf, mulf, exp, log):
    q = 9
    # omega = X = the integer 3 (base-3 digits (0,1,0,0))
    w = 3
    assert gf81_pow(mulf, w, 80) == 1 and all(gf81_pow(mulf, w, k) != 1 for k in (1, 2, 4, 5, 8, 10, 16, 20, 40))
    pw = [1]
    for _ in range(200):
        pw.append(mulf(pw[-1], w))
    def om(i): return pw[i % 80]
    zeta = om(8)            # omega^(q-1), order q+1 = 10
    assert gf81_pow(mulf, zeta, 10) == 1 and all(gf81_pow(mulf, zeta, k) != 1 for k in range(1, 10))
    # GF(9) = fixed field of z -> z^9; norm N(z) = z^10
    def frob9(x): return gf81_pow(mulf, x, 9)
    F9 = sorted(set(x for x in range(81) if frob9(x) == x))
    assert len(F9) == 9
    def is_F9(x): return frob9(x) == x
    def N(x): return gf81_pow(mulf, x, 10)
    # exponent/log table: log_w[x] for nonzero x
    # pairs (alpha, beta) with N(alpha) - N(beta) = -1  <=> N(alpha) + 1 = N(beta)
    pairs = []
    for al in range(81):
        for be in range(81):
            if addf(N(al), negf(N(be))) == negf(1):
                pairs.append((al, be))
    # the second equation is an equation for all pairs; distinct rows as coefficient dicts
    def pair_row(al, be):
        row = [0]*172
        for i in range(10):
            v = addf(al, mulf(be, pw[8*i % 80]))
            assert v != 0
            c = log[v] % 16
            row[12 + 16*i + c] += 1
        return tuple(row)
    rows_pair = [pair_row(al, be) for al, be in pairs]
    distinct_pair = len(set(rows_pair))
    # row equations: unknowns a_i = i (0..9), b_e = 10+e, t(i,c) = 12+16i+c
    rows_row = []
    for i in range(10):
        for e in range(2):
            row = [0]*172
            row[i] += 1; row[10+e] += 1
            for c in range(16):
                if c % 2 == (e - i) % 2:
                    row[12 + 16*i + c] += 1
            rows_row.append(tuple(row))
    M = [list(r) for r in rows_row + rows_pair]
    distinct_all = len(set(rows_row) | set(rows_pair))
    # rank modulo a large prime 1000003
    P = 1000003
    import copy
    A = [[x % P for x in r] for r in M]
    rank = 0; nr = len(A); nc = 172
    for col in range(nc):
        piv = None
        for r in range(rank, nr):
            if A[r][col] % P:
                piv = r; break
        if piv is None: continue
        A[rank], A[piv] = A[piv], A[rank]
        inv = pow(A[rank][col], P-2, P)
        A[rank] = [(x*inv) % P for x in A[rank]]
        for r in range(nr):
            if r != rank and A[r][col]:
                f = A[r][col]
                A[r] = [(x - f*y) % P for x, y in zip(A[r], A[rank])]
        rank += 1
    print(f"model q=9: {len(pairs)} pairs (alpha,beta), {distinct_pair} distinct pair equations, "
          f"{len(rows_row)} row equations, {distinct_all} distinct equations in total, rank {rank} over F_{P}")
    assert len(pairs) == 720 and distinct_pair == 144 and len(rows_row) == 20 and distinct_all == 164
    assert rank == 91
    # additivity of the second family verified for each array: the pair equation must hold
    ok_all = True
    for k, arr in enumerate(arrays, 1):
        a = arr['a']; t = arr['t']
        for e in range(2):
            assert arr['b'][e] == 0, "paper says b0 = b1 = 0"
        for i in range(10):
            for e in range(2):
                s = a[i] + arr['b'][e] + sum(t[i][c] for c in range(16) if c % 2 == (e - i) % 2)
                assert s == 3, (k, i, e, s)
        # evaluate each pair equation on the array
        for al, be in pairs:
            s = 0
            for i in range(10):
                v = addf(al, mulf(be, pw[8*i % 80]))
                s += t[i][log[v] % 16]
            assert s == 3, (k, al, be, s)
        norb_sel = sum(a) + 5*(arr['b'][0] + arr['b'][1]) + 5*sum(sum(r) for r in t)
        assert norb_sel == 246, norb_sel
    print("all six arrays: row equations and all 720 pair equations hold; 246 points each")
    return pw, zeta, addf, negf, mulf, N, F9


def q9_hyperbolic(arrays, addf, negf, mulf, exp, log, pw):
    """Build W(3,9) in the model V = E + E (E = GF(81), GF(9) = fixed field of x -> x^9),
    T(x,x') = Tr(delta x x'^9), B = T + T; all 820 points, t.i. and hyperbolic lines as
    bitmasks; the hyperbolic-line distributions of the six arrays."""
    q = 9
    p9 = [gf81_pow(mulf, x, 9) for x in range(81)]
    def frob9(x): return p9[x]
    F9 = [x for x in range(81) if frob9(x) == x]
    F9set = set(F9)
    assert len(F9) == 9
    X = 3
    assert X not in F9set
    invs = {a: next(b for b in range(1, 81) if mulf(a, b) == 1) for a in range(1, 81)}
    inv2 = invs[2]
    invden = invs[addf(X, negf(frob9(X)))]
    TrX = addf(X, frob9(X))
    def coeffs(z):
        c1 = mulf(addf(z, negf(frob9(z))), invden)
        c0 = mulf(addf(addf(z, frob9(z)), negf(mulf(c1, TrX))), inv2)
        assert addf(c0, mulf(c1, X)) == z and c0 in F9set and c1 in F9set
        return c0, c1
    def normpt(u):
        c = list(coeffs(u[0]) + coeffs(u[1]))
        for v in c:
            if v != 0:
                iv = invs[v]
                c = [mulf(a, iv) for a in c]
                break
        return tuple(c)
    pointset = set()
    for x in range(81):
        for y in range(81):
            if x or y:
                pointset.add(normpt((x, y)))
    pts = sorted(pointset)
    assert len(pts) == 820, len(pts)
    pid = {p: i for i, p in enumerate(pts)}
    def toE(p):
        return (addf(p[0], mulf(p[1], X)), addf(p[2], mulf(p[3], X)))
    E2 = [toE(p) for p in pts]
    delta = pw[5]
    assert frob9(delta) == negf(delta) and delta != 0
    # T(a,b) = Tr(delta a b^9) = delta a b^9 + (delta a b^9)^9
    TT = [[0]*81 for _ in range(81)]
    for a in range(81):
        da = mulf(delta, a)
        for b in range(81):
            v = mulf(da, p9[b])
            TT[a][b] = addf(v, frob9(v))
    perp = [0]*820
    for i in range(820):
        xi, yi = E2[i]
        m = 0
        for j in range(820):
            xj, yj = E2[j]
            if addf(TT[xi][xj], TT[yi][yj]) == 0:
                m |= (1 << j)
        perp[i] = m
    pts_mask = (1 << 820) - 1
    # totally isotropic lines: collinear pairs give the line as P[i] & P[j]
    ti = set(); hyp = set()
    from itertools import combinations
    def bits(m):
        out = []
        while m:
            b = m & -m; out.append(b.bit_length() - 1); m ^= b
        return out
    for i in range(820):
        for j in range(i+1, 820):
            if (perp[i] >> j) & 1:
                ti.add(perp[i] & perp[j])
            else:
                M = perp[i] & perp[j]          # the polar line (10 points)
                zs = bits(M)
                assert len(zs) == 10, len(zs)
                L = pts_mask
                for z in zs:
                    L &= perp[z]
                hyp.add(L)
    assert len(ti) == 820, len(ti)
    assert len(hyp) == 6642, len(hyp)
    assert all(m.bit_count() == 10 for m in ti) and all(m.bit_count() == 10 for m in hyp)
    print(f"independent geometry of W(3,9) in the model E+E: 820 points, {len(ti)} t.i. lines, {len(hyp)} hyperbolic lines")
    result = []
    for k, arr in enumerate(arrays, 1):
        a = arr['a']; t = arr['t']
        sel = []
        for i in range(10):
            if a[i]: sel.append((pw[i % 80], 0))
            for c in range(16):
                if t[i][c]:
                    for j in range(5):                       # the orbit (i,c): k = omega^(16j), j=0..4
                        sel.append((pw[i % 80], pw[(i + c + 16*j) % 80]))
        S = 0
        for u in sel:
            S |= 1 << pid[normpt(u)]
        assert S.bit_count() == 246
        cti = Counter((L & S).bit_count() for L in ti)
        assert cti == {3: 820}, cti
        dist = Counter((L & S).bit_count() for L in hyp)
        result.append(tuple(dist[c] for c in range(0, 4)))
    return result


def parse_arrays(tex):
    blk = tex[tex.rfind('\\begin{table}', 0, tex.index('\\label{tab:arrays}')):tex.index('\\label{tab:arrays}')]
    rows = re.findall(r'\\texttt\{([01])\\ \\ ([1.]{16})\}', blk)
    assert len(rows) == 60, len(rows)
    arrays = []
    for k in range(6):
        a = [0]*10; t = [[0]*16 for _ in range(10)]
        for i, (ai, cells) in enumerate(rows[10*k:10*k+10]):
            a[i] = int(ai)
            for c, ch in enumerate(cells):
                t[i][c] = 1 if ch == '1' else 0
        arrays.append({'a': a, 'b': [0, 0], 't': t})
    return arrays


def main():
    # (A)
    g13 = parse_g(TEX, 13); w13 = parse_table_words(TEX, 'tab:q13', 'c')
    assert len(w13) == 50, len(w13)
    check_ovoid(13, 5, g13, w13, 'c', 140)
    g17 = parse_g(TEX, 17); w17 = parse_table_words(TEX, 'tab:q17', 'g')
    assert len(w17) == 70, len(w17)
    check_ovoid(17, 7, g17, w17, 'g', 180)
    # (B)
    addf, negf, mulf, exp, log = gf81()
    arrays = parse_arrays(TEX)
    pw, zeta, addf, negf, mulf, N, F9 = model_q9_checks(arrays, addf, negf, mulf, exp, log)
    dists = q9_hyperbolic(arrays, addf, negf, mulf, exp, log, pw)
    listed = [(351, 815, 1330, 1650), (321, 885, 1320, 1590), (291, 935, 1390, 1410),
              (306, 935, 1255, 1650), (331, 865, 1310, 1630), (361, 755, 1480, 1450)]
    print("hyperbolic-line distributions (0,1,2,3 points) of the six arrays:")
    for k, (d, e) in enumerate(zip(dists, listed), 1):
        print(f"  class {k} (paper numbering): {d}; equal to the paper list {e}: {d == e}")
    assert sorted(dists) == sorted(listed), (dists, listed)
    print("INDEPENDENT CHECK OK")


if __name__ == '__main__':
    main()

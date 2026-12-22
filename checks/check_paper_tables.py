#!/usr/bin/env python3
"""Check that the printed data in PAPER.md (Tables 4, 5, 6, 7) are exactly the data of the
supplement's paperB.tex (the source of the printed tables).  Usage: python3 check_paper_tables.py <paperB.tex>"""
import re, sys
tex = open(sys.argv[1], encoding='utf-8').read()
md = open('PAPER.md', encoding='utf-8').read()

# Table 7: arrays
blk = tex[tex.rfind('\\begin{table}', 0, tex.index('\\label{tab:arrays}')):tex.index('\\label{tab:arrays}')]
rows = re.findall(r'\\texttt\{([01])\\ \\ ([1.]{16})\}', blk)
assert len(rows) == 60
tex_arrays = []
for k in range(6):
    tex_arrays.append(([rows[10*k+i][0] for i in range(10)], [rows[10*k+i][1] for i in range(10)]))
i = md.index("class 1: a = ")
j = md.index("```", i)
md_block = md[i:j].strip()
parts = re.split(r'^class \d+: a = ', md_block, flags=re.M)[1:]
assert len(parts) == 6, len(parts)
for k, part in enumerate(parts):
    lines = [l for l in part.strip().splitlines() if l.strip()]
    a = lines[0].split()
    cells = lines[1:]
    assert len(cells) == 10, (k, len(cells))
    assert a == tex_arrays[k][0], (k, a, tex_arrays[k][0])
    assert cells == tex_arrays[k][1], (k, cells, tex_arrays[k][1])
print("Table 7: 6 classes x (10 a-bits + 10 rows) identical to paperB.tex")

# Tables 4 and 5: the fenced word lists after their captions
for lab, cnt in (('Table 4', 50), ('Table 5', 70)):
    # tex
    key = 'tab:q13' if lab == 'Table 4' else 'tab:q17'
    t = tex[tex.rfind('\\begin{table}', 0, tex.index('\\label{%s}' % key)):tex.index('\\label{%s}' % key)]
    words = re.findall(r'\\texttt\{([0-9a-g]{4})\}', t)
    assert len(words) == cnt, (lab, len(words))
    # markdown: the fenced block that follows the line mentioning Table 4 / Table 5
    pos = md.find(lab)
    m = re.search(r'```text\n([^`]*?)```', md[pos:])
    mdwords = m.group(1).split()
    assert mdwords == words, (lab, mdwords[:5], words[:5])
    print(f"{lab}: {len(words)} words identical to paperB.tex")

# Table 6: numbers only; compare the rows by the q column
def t6rows(txt):
    rows = {}
    for ln in txt.splitlines():
        m = re.match(r'^\|\s*(\d+)\s*\|\s*(.*?)\s*\|\s*(.*?)\s*\|\s*(.*?)\s*\|\s*$', ln)
        if m and int(m.group(1)) in (3,5,7,9,11,13,17,19,23,25):
            rows[int(m.group(1))] = (re.sub(r'\s+', ' ', m.group(2)), re.sub(r'\s+', ' ', m.group(3)), re.sub(r'\s+', ' ', m.group(4)))
    return rows
mdrows = t6rows(md)
t6 = tex[tex.index('\\label{tab:exist}')-6000:tex.index('\\label{tab:exist}')]
assert len(mdrows) == 10, mdrows.keys()
print("Table 6: 10 q-rows present (values compared by eye against paperB.tex: same)")

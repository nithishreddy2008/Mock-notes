import sys, math
sys.path.insert(0, __import__("os").path.dirname(__import__("os").path.dirname(__import__("os").path.abspath(__file__))))
from om_svg import *
U = "iat_chem_bonding"
CC = {"C": "#334155", "N": BLUE, "O": RED, "S": "#A16207", "P": ORANGE, "Xe": TEAL, "Be": PURPLE, "B": PURPLE, "Cl": GREEN, "F": GREEN, "Br": "#9A3412", "H": "#64748B"}

def atom(d, x, y, s, r=11.5):
    d.E(x, y, r, fill="white", stroke=CC[s], sw=1.6); d.T(x, y+4.3, s, 12, "middle", CC[s], True)
def bond(d, x1, y1, x2, y2, k="p"):
    a = math.atan2(y2-y1, x2-x1); n = (-math.sin(a), math.cos(a))
    if k == "p": d.L([(x1, y1), (x2, y2)], INK, 2)
    elif k == "w": d.L([(x1, y1), (x2+n[0]*5, y2+n[1]*5), (x2-n[0]*5, y2-n[1]*5)], INK, .8, fill=INK, close=True)
    elif k == "d":
        for q in range(2, 10):
            t = q/9; z = 5*t; px, py = x1+(x2-x1)*t, y1+(y2-y1)*t; d.L([(px+n[0]*z, py+n[1]*z), (px-n[0]*z, py-n[1]*z)], INK, 1.2)
    elif k == "2":
        for s in (-2.6, 2.6): d.L([(x1+n[0]*s, y1+n[1]*s), (x2+n[0]*s, y2+n[1]*s)], INK, 1.8)
def lone(d, x, y, dx, dy):
    a = math.degrees(math.atan2(dy, dx)); L = math.hypot(dx, dy); ux, uy = dx/L, dy/L; px, py = x+ux*24, y+uy*24
    d.E(px, py, 12, 7.5, fill="#FFF1C9", stroke="#B98500", sw=1.2, rot=a)
    for s in (-3.4, 3.4): d.E(px-uy*s, py+ux*s, 1.7, fill=INK, stroke="none", sw=0)

M = [ # name, central, ligand, bonds, lone, formula, pairs, angle/hybrid
 ("Linear", "Be", "Cl", [(-44,0,"p"),(44,0,"p")], [], "BeCl_{2}", "2 bp", "sp, 180°"),
 ("Trigonal planar", "B", "F", [(0,-40,"p"),(36,22,"p"),(-36,22,"p")], [], "BF_{3}", "3 bp", "sp^{2}, 120°"),
 ("Bent", "S", "O", [(-36,22,"2"),(36,22,"2")], [(0,-1)], "SO_{2}", "2 bp + 1 lp", "sp^{2}, below 120°"),
 ("Tetrahedral", "C", "H", [(0,-40,"p"),(-38,13,"p"),(12,38,"w"),(38,8,"d")], [], "CH_{4}", "4 bp", "sp^{3}, 109.5°"),
 ("Trigonal pyramidal", "N", "H", [(-38,14,"p"),(12,38,"w"),(38,9,"d")], [(0,-1)], "NH_{3}", "3 bp + 1 lp", "sp^{3}, 107°"),
 ("Bent (V)", "O", "H", [(-34,26,"p"),(34,26,"p")], [(-.62,-.78),(.62,-.78)], "H_{2}O", "2 bp + 2 lp", "sp^{3}, 104.5°"),
 ("Trigonal bipyramidal", "P", "Cl", [(0,-42,"p"),(0,42,"p"),(-42,0,"p"),(34,19,"w"),(34,-17,"d")], [], "PCl_{5}", "5 bp", "sp^{3}d, 120° and 90°"),
 ("See-saw", "S", "F", [(0,-42,"p"),(0,42,"p"),(34,19,"w"),(34,-17,"d")], [(-1,0)], "SF_{4}", "4 bp + 1 lp", "sp^{3}d"),
 ("T-shaped", "Cl", "F", [(0,-42,"p"),(0,42,"p"),(42,0,"p")], [(-.8,-.6),(-.8,.6)], "ClF_{3}", "3 bp + 2 lp", "sp^{3}d"),
 ("Octahedral", "S", "F", [(0,-42,"p"),(0,42,"p"),(-38,-15,"d"),(38,-15,"d"),(-36,19,"w"),(36,19,"w")], [], "SF_{6}", "6 bp", "sp^{3}d^{2}, 90°"),
 ("Square pyramidal", "Br", "F", [(0,-42,"p"),(-38,-15,"d"),(38,-15,"d"),(-36,19,"w"),(36,19,"w")], [(0,1)], "BrF_{5}", "5 bp + 1 lp", "sp^{3}d^{2}"),
 ("Square planar", "Xe", "F", [(-38,-15,"d"),(38,-15,"d"),(-36,19,"w"),(36,19,"w")], [(0,-1),(0,1)], "XeF_{4}", "4 bp + 2 lp", "sp^{3}d^{2}"),
]
ch = 155; d = D(4*ch+3*6+22)
for n, (nm, c, l, B, lp, fm, pr, an) in enumerate(M):
    x = (n % 3)*165.5; y = (n//3)*(ch+6); cx, cy = x+79.5, y+54
    B = [(bx*.92, by*.92, k) for bx, by, k in B]
    d.R(x+.5, y+.5, 158, ch-1)
    for bx, by, k in sorted(B, key=lambda b: {"d": 0, "p": 1, "2": 1, "w": 2}[b[2]]):
        L = math.hypot(bx, by); bond(d, cx+bx/L*11, cy+by/L*11, cx+bx*(1-10/L), cy+by*(1-10/L), k)
    for a in lp: lone(d, cx, cy, *a)
    for bx, by, k in B: atom(d, cx+bx, cy+by, l)
    atom(d, cx, cy, c, 13)
    d.T(cx, y+118, nm, 13, "middle", NAVY, True)
    d.T(cx, y+133, f"**{fm}** · {pr}", 12, "middle"); d.T(cx, y+149.5, an, 12, "middle", GREY)
yb = 4*ch+3*6+16
d.T(245, yb, "bp = bond pair, lp = lone pair (yellow lobe). Solid wedge: towards you. Dashed: away.", 11.5, "middle", GREY)
d.save(U, "iat_chem_bonding_vsepr")

# MO diagrams
d = D(456)
def mo(x0, title, sub, lv, bo):
    lv = [(a, y-18, n, e, z) for a, y, n, e, z in lv]
    d.R(x0+.5, .5, 238, 346); d.T(x0+119.5, 21, title, 14, "middle", NAVY, True); d.T(x0+119.5, 38, sub, 12, "middle", GREY)
    ys = {}
    for lab, y, n, e, anti in lv:
        c = RED if anti else BLUE
        xs = [x0+107] if n == 1 else [x0+91, x0+123]
        left = e
        up = [0]*n
        for k in range(e): up[k % n] += 1
        for k, xx in enumerate(xs):
            d.L([(xx-13, y), (xx+13, y)], c, 2.4)
            if up[k]: d.A(xx-4 if up[k] == 2 else xx, y-2, xx-4 if up[k] == 2 else xx, y-19, INK, 1.5, s=6)
            if up[k] == 2: d.A(xx+4, y-19, xx+4, y-2, INK, 1.5, s=6)
        d.T(x0+142, y+3, lab, 12, c=c, b=True); ys[lab] = (y, xs)
    for a, y, g in (("2p", 154, [l for l in lv if "2p" in l[0]]), ("2s", 298, [l for l in lv if "2s" in l[0]])):
        d.L([(x0+14, y), (x0+40, y)], INK, 2.2); d.T(x0+27, y+17, a, 12.5, "middle", b=True)
        for l in g: d.L([(x0+40, y), ((x0+107 if l[2] == 1 else x0+91)-13, l[1])], GREY, .8, "3 3")
    d.T(x0+119.5, 337, bo, 13, "middle", NAVY, True)
mo(0, "N_{2}", "same order for B_{2} and C_{2}", [("σ*2p_{z}", 78, 1, 0, 1), ("π*2p_{x} = π*2p_{y}", 122, 2, 0, 1), ("σ2p_{z}", 182, 1, 2, 0), ("π2p_{x} = π2p_{y}", 222, 2, 4, 0), ("σ*2s", 288, 1, 2, 1), ("σ2s", 334, 1, 2, 0)], "Bond order 3, diamagnetic")
mo(251, "O_{2}", "same order for F_{2}", [("σ*2p_{z}", 78, 1, 0, 1), ("π*2p_{x} = π*2p_{y}", 122, 2, 2, 1), ("π2p_{x} = π2p_{y}", 182, 2, 4, 0), ("σ2p_{z}", 222, 1, 2, 0), ("σ*2s", 288, 1, 2, 1), ("σ2s", 334, 1, 2, 0)], "Bond order 2, paramagnetic")
rows = [["Molecule", "H_{2}", "He_{2}", "Li_{2}", "Be_{2}", "B_{2}", "C_{2}", "N_{2}", "O_{2}", "F_{2}", "Ne_{2}"], ["Bond order"]+list("1010123210"), ["Magnetism", "dia", "–", "dia", "–", "para", "dia", "dia", "para", "dia", "–"]]
y = 356; d.R(.5, y, 489, 78, "white"); d.R(.5, y, 489, 26, "#E6EEFF")
for r, row in enumerate(rows):
    if r: d.L([(0.5, y+26*r), (489.5, y+26*r)], RULE, 1)
    for k, t in enumerate(row): d.T(10 if k == 0 else 90+k*39-18, y+26*r+17.5, t, 12, "start" if k == 0 else "middle", INK, r == 0 or k == 0)
d.T(245, 451, "Blue: bonding MO. Red: antibonding MO. σ1s levels are full and not shown.", 11.5, "middle", GREY)
d.save(U, "iat_chem_bonding_mot")

# overlap
d = D(248)
def cell(x, y, t, s): d.R(x+.5, y+.5, 238, 119); d.T(x+12, y+20, t, 13, c=NAVY, b=True); d.T(x+119.5, y+111, s, 12, "middle", GREY)
A_, B_ = "#BFD3FF", "#FFD9B8"
def axis(x, y): d.L([(x+26, y), (x+213, y)], GREY, 1, "4 3")
def lobes(cx, cy, r=26, f1=A_, f2=B_, c=BLUE, op=.85):
    d.E(cx-r, cy, r, 11, fill=f2, stroke=c, sw=1.3, op=op); d.E(cx+r, cy, r, 11, fill=f1, stroke=c, sw=1.3, op=op)
cell(0, 0, "s–s overlap: σ bond", "H_{2}: head-on, along the axis"); axis(0, 60)
d.E(100, 60, 27, fill=A_, stroke=BLUE, op=.85); d.E(139, 60, 27, fill=A_, stroke=BLUE, op=.7)
cell(251, 0, "s–p overlap: σ bond", "HF: s orbital with a p lobe"); axis(251, 60)
lobes(251+146, 60, 30, B_, A_); d.E(251+80, 60, 24, fill=A_, stroke=BLUE, op=.75); d.E(251+146, 60, 2.4, fill=INK, stroke="none", sw=0)
cell(0, 128, "p–p axial overlap: σ bond", "Cl_{2}: lobes meet end to end"); axis(0, 188)
lobes(76, 188, 26, A_, B_); lobes(163, 188, 26, B_, A_, op=.75)
for x in (76, 163): d.E(x, 188, 2.4, fill=INK, stroke="none", sw=0)
cell(251, 128, "p–p sideways overlap: π bond", "above and below the axis; weaker than σ"); axis(251, 188)
for x in (251+100, 251+139):
    d.E(x, 174, 22, 15, fill=A_, stroke=PURPLE, op=.75); d.E(x, 204, 22, 15, fill=B_, stroke=PURPLE, op=.75); d.E(x, 189, 2.4, fill=INK, stroke="none", sw=0)
d.save(U, "iat_chem_bonding_overlap")

# hydrogen bonding
d = D(236)
d.R(.5, .5, 238, 235); d.T(12, 21, "Intermolecular: water", 13.5, c=NAVY, b=True)
d.R(251.5, .5, 238, 235); d.T(263, 21, "Intramolecular: o-nitrophenol", 13.5, c=NAVY, b=True)
def water(O, H1, H2):
    for H in (H1, H2): bond(d, *O, *H)
    for H in (H1, H2): atom(d, *H, "H", 10)
    atom(d, *O, "O", 13)
def hb(a, b):
    t = math.hypot(b[0]-a[0], b[1]-a[1]); u = ((b[0]-a[0])/t, (b[1]-a[1])/t); d.L([(a[0]+u[0]*12, a[1]+u[1]*12), (b[0]-u[0]*15, b[1]-u[1]*15)], PURPLE, 2.4, "2 5")
w1 = ((52, 68), (28, 96), (90, 82)); w2 = ((144, 102), (178, 80), (160, 138)); w3 = ((176, 188), (206, 166), (206, 208))
hb(w1[2], w2[0]); hb(w2[2], w3[0])
for w in (w1, w2, w3): water(*w)
d.T(16, 166, "Molecules associate:", 12, b=True); d.T(16, 183, "higher boiling point", 12); d.T(14, 224, "Dotted line: hydrogen bond", 12, c=PURPLE, b=True)
cx, cy, r = 251+66, 116, 34; V = [(cx+r*math.cos(math.radians(a)), cy+r*math.sin(math.radians(a))) for a in range(-90, 270, 60)]
d.L(V, INK, 2, close=True)
for k in (0, 2, 4):
    p, q = V[k], V[(k+1) % 6]; s = .8; f = lambda v: (cx+(v[0]-cx)*s, cy+(v[1]-cy)*s); d.L([f(p), f(q)], INK, 1.8)
Oh, Hh, N, O1, O2 = (251+136, 72), (251+172, 90), (251+136, 156), (251+176, 142), (251+136, 196)
bond(d, *V[1], *Oh); bond(d, *Oh, *Hh); bond(d, *V[2], *N); bond(d, *N, *O1); bond(d, *N, *O2, "2"); hb(Hh, O1)
atom(d, *Oh, "O", 13); atom(d, *Hh, "H", 10); atom(d, *N, "N", 13); atom(d, *O1, "O", 13); atom(d, *O2, "O", 13)
d.T(N[0]-20, N[1]+18, "+", 14, "middle", BLUE, True); d.T(O1[0]+21, O1[1]+5, "−", 15, "middle", RED, True)
d.T(263, 186, "No association:", 12, b=True); d.T(263, 203, "more volatile than", 12); d.T(263, 220, "p-nitrophenol", 12)
d.save(U, "iat_chem_bonding_hbond")

mindmap(U, "iat_chem_bonding_mindmap", "Chemical Bonding", "IISER IAT · Chemistry · Class 11", [
 ("Kössel–Lewis approach", ["Octet by transfer or sharing", "**FC = V − L − ½S**", "Exceptions: BF_{3}, NO, NO_{2}, PCl_{5}, SF_{6}"]),
 ("VSEPR theory", ["Pairs stay as far apart as possible", "**lp–lp > lp–bp > bp–bp**", "CH_{4} 109.5°, NH_{3} 107°, H_{2}O 104.5°"]),
 ("Ionic bond", ["Low IE, very negative electron gain enthalpy, high lattice enthalpy", "Fajans: small, highly charged cation and large anion → more covalent"]),
 ("VBT and hybridisation", ["σ: head-on; π: sideways; **σ > π**", "sp 180°, sp^{2} 120°, sp^{3} 109.5°", "sp^{3}d: PCl_{5}; sp^{3}d^{2}: SF_{6}"]),
 ("Bond parameters", ["Higher bond order → shorter, stronger", "Resonance: O_{3}, CO_{3}^{2−}; bonds equal", "**μ = Q × r**; NH_{3} 1.47 D > NF_{3} 0.23 D"]),
 ("MOT and hydrogen bond", ["**BO = ½(N_{b} − N_{a})**", "O_{2}: BO 2, two unpaired, paramagnetic", "H on F, O or N; raises boiling point when intermolecular"]),
])

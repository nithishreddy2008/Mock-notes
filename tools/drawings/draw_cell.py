import sys, math, random
sys.path.insert(0, __import__("os").path.dirname(__import__("os").path.dirname(__import__("os").path.abspath(__file__))))
from om_svg import *
U = "nest_bio_cell"; random.seed(3)
cos = lambda a: math.cos(math.radians(a)); sin = lambda a: math.sin(math.radians(a))
def ribo(d, pts, c="#7C2D12", r=2):
    for x, y in pts: d.E(x, y, r, fill=c, stroke="none", sw=0)

# 1 ---- prokaryotic cell + comparison
d = D(470)
d.R(.5, .5, 489, 236); d.T(12, 21, "A bacterial (prokaryotic) cell", 14, c=NAVY, b=True)
x, y, w, h = 128, 74, 236, 96
for g, f, c, sw in ((0, "#E3EEDC", "#6B8E4E", 1.4), (7, "#F7E3C4", "#B7791F", 1.6), (14, "#FFF9EC", "#C2500A", 1.8)): d.R(x+g, y+g, w-2*g, h-2*g, f, c, sw, (h-2*g)/2)
d.P("M216 88 q-6 16 6 20 q12 -2 6 -20", "#C2500A", 1.8, fill="#FFF9EC")
d.P("M200 118 c10 -22 30 8 44 -8 c14 -14 34 -6 40 6 c8 14 -14 20 -26 12 c-12 -8 -20 18 -36 12 c-14 -4 -30 -6 -22 -22 z", BLUE, 2.2)
d.E(312, 134, 9, 7, stroke=BLUE, sw=2, fill="none")
ribo(d, [(166, 112), (174, 128), (182, 106), (184, 142), (300, 102), (314, 112), (324, 120), (290, 146), (262, 100), (176, 118), (330, 134), (246, 148)])
d.P("M364 122 c14 -20 22 20 36 0 c14 -20 22 20 36 0 c10 -14 16 4 22 -2", TEAL, 2.4)
for a in (20, 60, 100, 140, 180): d.L([(166+a, 74), (163+a*1.03, 62)], GREY, 1.3)
for a in (30, 90, 150): d.L([(176+a, 170), (174+a*1.02, 184)], GREY, 1.3)
def lab(tx, ty, s, px, py, a, sub=None):
    d.T(tx, ty, s, 12, a, b=True)
    if sub: d.T(tx, ty+14, sub, 11.5, a, GREY)
    W_ = width(s, 12, True); ex = tx+((W_+3 if px > tx else -3) if a == "start" else -W_-3 if a == "end" else 0); d.lead(px, py, ex, ty-4 if a != "middle" else ty+(3 if ty < py else -11))
lab(10, 56, "Glycocalyx", 146, 88, "start"); lab(10, 100, "Cell wall", 137, 112, "start"); lab(10, 140, "Plasma", 143, 128, "start"); d.T(10, 154, "membrane", 12, b=True)
lab(10, 204, "70S ribosomes", 184, 142, "start"); lab(222, 50, "Mesosome", 222, 100, "middle"); lab(350, 50, "Pili, fimbriae", 303, 66, "start")
lab(480, 154, "Flagellum", 420, 124, "end"); lab(480, 204, "Plasmid (circular DNA)", 317, 139, "end"); lab(238, 224, "Nucleoid: naked circular DNA", 238, 135, "middle")
y0 = 248; cols = [(0, "Feature"), (112, "Prokaryotic"), (292, "Eukaryotic")]
rows = [("Nucleus", "No nuclear membrane", "Has a nuclear envelope"), ("DNA", "Circular; plasmids too", "Chromosomes with histones"), ("Organelles", "Only ribosomes", "ER, Golgi, mitochondria…"), ("Ribosomes", "70S = 50S + 30S", "80S = 60S + 40S"), ("Cell wall", "All except mycoplasma", "In plants and fungi"), ("Size", "0.3 µm to about 5 µm", "Larger; human RBC 7 µm")]
rh = 31; d.R(.5, y0, 489, rh*7, "white"); d.R(.5, y0, 489, rh, "#E6EEFF")
for k, (cx, t) in enumerate(cols): d.T(cx+10, y0+20, t, 13, c=NAVY, b=True)
for r, row in enumerate(rows):
    yy = y0+rh*(r+1); d.L([(.5, yy), (489.5, yy)], RULE, 1)
    for k, t in enumerate(row): d.T(cols[k][0]+10, yy+20, t, 12.5, b=k == 0)
for cx, _ in cols[1:]: d.L([(cx, y0), (cx, y0+rh*7)], RULE, 1)
d.save(U, "nest_bio_cell_types")

# 2 ---- plant and animal cells with numbered parts
d = D(420)
d.R(.5, .5, 238, 262); d.R(251.5, .5, 238, 262); d.T(12, 21, "Plant cell", 14, c=GREEN, b=True); d.T(263, 21, "Animal cell", 14, c=ORANGE, b=True)
def num(n, x, y): d.E(x, y, 8.5, fill=NAVY, stroke="white", sw=1); d.T(x, y+4.2, str(n), 12, "middle", "white", True)
def mito(x, y, rot=0):
    d.E(x, y, 17, 9, fill="#FFD9C2", stroke=ORANGE, sw=1.5, rot=rot); c, s = cos(rot), sin(rot)
    P = [(-12, 0), (-8, -5), (-4, 5), (0, -5), (4, 5), (8, -5), (12, 0)]; d.L([(x+a*c-b*s, y+a*s+b*c) for a, b in P], ORANGE, 1.2)
def golgi(x, y):
    for k in range(4): d.P(f"M{x-16+k*2} {y+k*5} q{16-k*2} {7} {32-k*4} 0", PURPLE, 2.6)
    d.E(x+20, y+4, 2.6, fill="#E9DDFF", stroke=PURPLE, sw=1.2); d.E(x+17, y+13, 2.6, fill="#E9DDFF", stroke=PURPLE, sw=1.2)
def nucleus(x, y, r=23):
    d.E(x, y, r, fill="#DDE6FF", stroke=BLUE, sw=2.6); d.E(x+5, y-3, 7, fill="#8FA9F5", stroke="none", sw=0)
    for k in range(3): d.P(f"M{x-r-6-k*6} {y-15+k*2} q-7 {15-k*2} 0 {30-k*4}", BLUE, 1.5)
    ribo(d, [(x-r-13-k*6+ (0 if q != 0 else -1), y+q*7) for k in range(3) for q in (-1, 0, 1)], r=1.5)
def chl(x, y, rot=0):
    d.E(x, y, 18, 10, fill="#CDEFCB", stroke=GREEN, sw=1.6, rot=rot)
    for k in (-8, 0, 8): d.R(x+k-2.6, y-5, 5.2, 10, GREEN, "none", 0, 1)
d.R(14, 36, 210, 212, "#D9EBC8", GREEN, 1.6, 12); d.R(21, 43, 196, 198, "#F6FBF0", "#B7791F", 1.6, 9)
d.R(92, 92, 92, 100, "#D6ECFB", "#0284C7", 1.6, 26); nucleus(76, 70); golgi(140, 58); mito(56, 218, 12); chl(56, 150); chl(196, 208, 0); chl(192, 74, 0); mito(150, 218, -8); chl(102, 216)
for n, x, y in ((1, 17, 118), (2, 24, 180), (3, 138, 142), (4, 56, 134), (5, 88, 54), (6, 44, 102), (7, 168, 54), (8, 150, 234)): num(n, x, y)
B = [(371+104*cos(a)*(1+.012*sin(3*a)), 143+103*sin(a)*(1+.004*cos(4*a))) for a in range(0, 360, 6)]
d.L(B, "#B7791F", 2, fill="#FFF7EC", close=True)
nucleus(366, 142, 29); golgi(414, 84); mito(330, 82, -20); mito(408, 212, 15); mito(312, 190, 30)
for a in (0, 90):
    if a: d.R(431, 166, 16, 7, "#FFE08A", "#92710C", 1.4, 1)
    else: d.R(420, 156, 7, 16, "#FFE08A", "#92710C", 1.4, 1)
for x, y in ((362, 206), (440, 130), (352, 70)): d.E(x, y, 7.5, fill="#F9C6D0", stroke=RED, sw=1.4)
for n, x, y in ((2, 270, 136), (5, 384, 124), (6, 312, 146), (7, 440, 80), (8, 330, 64), (9, 440, 186), (10, 362, 222)): num(n, x, y)
L_ = [(1, "Cell wall", 1), (2, "Plasma membrane", 0), (3, "Large central vacuole", 1), (4, "Chloroplast (plastid)", 1), (5, "Nucleus and nucleolus", 0), (6, "Endoplasmic reticulum", 0), (7, "Golgi apparatus", 0), (8, "Mitochondrion", 0), (9, "Centrioles", 2), (10, "Lysosome", 0)]
for n, t, k in L_:
    c, r = (n-1)//5, (n-1) % 5; x, y = 14+c*251, 286+r*24; num(n, x, y); w_ = d.T(x+16, y+4.5, t, 12.5)
    if k: d.T(x+16+w_+6, y+4.5, "plant only" if k == 1 else "animal only", 12, c=GREEN if k == 1 else ORANGE, b=True)
d.T(245, 412, "Centrioles are absent in almost all plant cells. Lysosome labelled in the animal cell only.", 11.5, "middle", GREY)
d.save(U, "nest_bio_cell_plant_animal")

# 3 ---- organelle structure
d = D(456); H = 222
def pan(x, y, t, s): d.R(x+.5, y+.5, 238, H-1); d.T(x+12, y+21, t, 14, c=NAVY, b=True); d.T(x+119.5, y+H-11, s, 12, "middle", GREY)
def lb(tx, ty, s, px, py, a="start"):
    W_ = width(s, 12, True); d.T(tx, ty, s, 12, a, b=True); d.lead(px, py, tx+(W_/2 if a == "start" else -W_/2 if a == "end" else 0), ty+4 if ty < py else ty-12)
pan(0, 0, "Mitochondrion", "ATP by aerobic respiration")
d.E(119, 114, 92, 42, fill="#FFE7D6", stroke=ORANGE, sw=2.2); d.E(119, 114, 85, 35.5, fill="#FFF8F2", stroke=ORANGE, sw=1.6)
for k, xx in enumerate((60, 84, 108, 132, 156, 178)):
    q = 114+(-1 if k % 2 else 1)*math.sqrt(max(0, 1-((xx-119)/85)**2))*35; z = (1 if k % 2 else -1)*(44 if 70 < xx < 170 else 26)
    d.P(f"M{xx-5} {q:.1f} L{xx-5} {q+z:.1f} q5 {6 if z>0 else -6} 10 0 L{xx+5} {q:.1f}", ORANGE, 1.6, fill="#FFD3B5")
d.E(146, 122, 0.1, stroke="none", sw=0); ribo(d, [(72, 100), (96, 98), (121, 131), (120, 98), (145, 100), (168, 108)]); d.E(96, 134, 5, 3.4, fill="none", stroke=BLUE, sw=1.6)
lb(14, 52, "Outer membrane", 70, 78); lb(226, 52, "Cristae", 156, 104, "end"); lb(14, 184, "DNA, 70S ribosomes", 96, 137); lb(226, 184, "Matrix", 170, 134, "end")
pan(251, 0, "Chloroplast", "Traps light; makes food")
d.E(370, 114, 96, 44, fill="#D5F0D2", stroke=GREEN, sw=2.2); d.E(370, 114, 89, 37.5, fill="#F1FBEF", stroke=GREEN, sw=1.6)
G = [(318, 5), (356, 7), (394, 6), (430, 4)]
for q, (xx, n) in enumerate(G):
    for k in range(n): d.R(xx-12, 114-n*4.4+k*8.8, 24, 7, GREEN, "#0F5B2E", .8, 3)
for (a, n), (b, m) in zip(G, G[1:]): d.R(a+12, 112, b-a-24, 4, "#6FBF73", "none", 0, 1)
lb(263, 52, "Granum (thylakoids)", 356, 88); lb(477, 52, "Stroma", 412, 88, "end"); lb(263, 184, "Stroma lamella", 337, 114); lb(477, 184, "Two membranes", 440, 144, "end")
y0 = 234; pan(0, y0, "Golgi apparatus", "Packs and modifies; makes glycoproteins")
for k in range(5): d.P(f"M{62+k*5} {y0+88+k*14} q{57-k*5} {-26+k*3} {114-k*10} 0", PURPLE, 8); d.P(f"M{62+k*5} {y0+88+k*14} q{57-k*5} {-26+k*3} {114-k*10} 0", "#E9DDFF", 4.6)
for x, y in ((96, 58), (122, 52), (148, 60)): d.E(x, y0+y, 5, fill="#E9DDFF", stroke=PURPLE, sw=1.5)
for x, y in ((92, 164), (118, 170), (146, 163)): d.E(x, y0+y, 6, fill="#E9DDFF", stroke=PURPLE, sw=1.5)
d.T(12, y0+62, "From ER", 12, b=True); d.T(228, y0+58, "cis face", 12, "end", PURPLE, True); d.T(228, y0+73, "(forming)", 12, "end")
d.T(228, y0+160, "trans face", 12, "end", PURPLE, True); d.T(228, y0+175, "(maturing)", 12, "end"); d.T(12, y0+126, "Cisternae", 12, b=True); d.lead(74, y0+116, 66, y0+120)
d.A(24, y0+136, 24, y0+176, PURPLE, 1.8); d.T(32, y0+162, "flow", 12, c=PURPLE)
pan(251, y0, "Nucleus", "Holds DNA; nucleolus makes rRNA")
cx, cy = 370, y0+116
for r, c in ((52, BLUE), (46, BLUE)):
    for a in range(0, 360, 40): d.arc(cx, cy, r, a+4, a+36, c, 2)
for a in range(0, 360, 40): d.L([(cx+46*cos(a+s), cy+46*sin(a+s)), (cx+52*cos(a+s), cy+52*sin(a+s))], BLUE, 1.6) if False else None
d.E(cx+12, cy-8, 12, fill="#8FA9F5", stroke=BLUE, sw=1)
for px, py in ((-34, -12), (-26, 18), (2, 26)): d.P(f"M{cx+px} {cy+py} q6 -10 12 0 q6 10 12 0 q5 -8 8 0", RED, 1.7)
lb(263, y0+50, "Nuclear pore", cx+49*cos(200), cy+49*sin(200)); lb(477, y0+50, "Nucleolus", cx+16, cy-12, "end"); lb(263, y0+190, "Chromatin", cx-10, cy+20); lb(477, y0+190, "Envelope (2 layers)", cx+49*cos(60), cy+49*sin(60), "end")
d.save(U, "nest_bio_cell_organelles")

# 4 ---- fluid mosaic membrane
d = D(222); d.R(.5, .5, 489, 221); d.T(12, 21, "Fluid mosaic model (Singer and Nicolson, 1972)", 14, c=NAVY, b=True)
top, bot = 92, 146; prot = [(150, 34), (330, 40)]
for x in range(20, 476, 13):
    if any(abs(x-p) < w_/2+5 for p, w_ in prot): continue
    for y, s in ((top, 1), (bot, -1)):
        for q in (-2.4, 2.4): d.L([(x+q, y+4*s), (x+q-.8, y+14*s), (x+q+.8, y+24*s)], "#B98500", 1.2)
        d.E(x, y, 5, fill="#8FB4FF", stroke=BLUE, sw=1)
d.R(133, 78, 34, 82, "#D9C8FF", PURPLE, 1.6, 15); d.R(310, 78, 17, 82, "#BFE9DF", TEAL, 1.6, 8); d.R(333, 78, 17, 82, "#BFE9DF", TEAL, 1.6, 8)
d.E(236, 158, 20, 8, fill="#FFD0D0", stroke=RED, sw=1.6)
for x in (72.5, 254.5, 410.5): d.R(x-2.4, 98, 4.8, 18, "#FFB020", "#92710C", 1, 2)
d.A(330, 64, 330, 180, TEAL, 1.6, "4 3")
def l2(tx, ty, s, px, py, a="middle"): d.T(tx, ty, s, 12, a, b=True); d.lead(px, py, tx, ty+4 if ty < py else ty-12)
l2(66, 52, "Polar heads", 59, 88); l2(150, 52, "Integral protein", 150, 84); l2(254, 52, "Cholesterol", 254, 102); l2(400, 52, "Carrier protein", 344, 84)
l2(82, 190, "Hydrophobic tails", 85, 130); l2(236, 190, "Peripheral protein", 236, 163); l2(420, 190, "Phospholipid bilayer", 436, 146)
d.T(245, 211, "Proteins can move sideways in the quasi-fluid lipid: this is fluidity.", 12, "middle", GREY); d.save(U, "nest_bio_cell_membrane")

# 5 ---- axoneme / centriole
d = D(236); d.R(.5, .5, 238, 235); d.R(251.5, .5, 238, 235)
d.T(12, 21, "Cilium or flagellum: 9 + 2", 13.5, c=NAVY, b=True); d.T(263, 21, "Centriole: 9 triplets", 13.5, c=NAVY, b=True)
cx, cy = 119, 116; d.E(cx, cy, 80, fill="#F2FBF8", stroke="#B7791F", sw=2.2); d.E(cx, cy, 20, fill="none", stroke=GREY, sw=1.2)
P = [(cx+58*cos(a), cy+58*sin(a), a) for a in range(-90, 270, 40)]
for k, (x, y, a) in enumerate(P):
    d.L([(cx+21*cos(a), cy+21*sin(a)), (cx+50*cos(a), cy+50*sin(a))], ORANGE, 1.6); q = P[(k+1) % 9]; d.L([(x, y), (q[0], q[1])], GREY, 1)
for x, y, a in P:
    for s in (-1, 1): d.E(x-sin(a)*6.4*s, y+cos(a)*6.4*s, 6.6, fill="#BFE9DF", stroke=TEAL, sw=1.6)
d.L([(cx-3, cy), (cx+3, cy)], TEAL, 2)
for s in (-1, 1): d.E(cx+8*s, cy, 6.4, fill="#BFE9DF", stroke=TEAL, sw=1.6)
d.T(cx, 212, "9 doublets + 2 central tubules,", 12, "middle"); d.T(cx, 227, "9 radial spokes", 12, "middle", ORANGE, True)
cx = 370; d.E(cx, cy, 9, fill="#FFD9B8", stroke=ORANGE, sw=1.6)
for a in range(-90, 270, 40):
    x, y = cx+58*cos(a), cy+58*sin(a); d.L([(cx+9*cos(a), cy+9*sin(a)), (cx+48*cos(a), cy+48*sin(a))], ORANGE, 1.6)
    t = a+90-38
    for s in (-1, 0, 1): d.E(x+cos(t)*11.6*s, y+sin(t)*11.6*s, 6.2, fill="#BFE9DF", stroke=TEAL, sw=1.6)
d.T(cx, 212, "9 triplets, no central tubules,", 12, "middle"); d.T(cx, 227, "protein hub with spokes (cartwheel)", 12, "middle", ORANGE, True)
d.save(U, "nest_bio_cell_axoneme")

# 6 ---- chromosome types
d = D(206); d.R(.5, .5, 489, 205)
T_ = [("Metacentric", .5, "equal arms"), ("Sub-metacentric", .36, "one shorter arm"), ("Acrocentric", .13, "one very short arm"), ("Telocentric", 0, "centromere at tip")]
for k, (n, f, s) in enumerate(T_):
    x = 63+k*121.5; t, Lh = 34, 112; cy = t+Lh*f
    for sd in (-1, 1):
        for a, b in (((t, cy), (cy, t+Lh))):
            if abs(b-a) < 2: continue
            up = a == t and b == cy; e = a if up else b
            d.P(f"M{x} {cy+(5 if f == 0 else 0)} Q{x+sd*11} {cy+(-6 if up else 8)} {x+sd*11} {e}", "#8FA9F5", 11);
    d.E(x, cy+(2 if f == 0 else 0), 6.5, 5, fill=RED, stroke="white", sw=1)
    d.T(x, 172, n, 13, "middle", NAVY, True); d.T(x, 190, s, 12, "middle", GREY)
d.T(12, 21, "Red dot: centromere", 12, c=RED, b=True)
d.save(U, "nest_bio_cell_chromosomes")

mindmap(U, "nest_bio_cell_mindmap", "Cell: The Unit of Life", "NISER NEST · Biology · Class 11", [
 ("Cell theory", ["Schleiden (1838), Schwann (1839)", "Virchow (1855): **cells come from pre-existing cells**"]),
 ("Endomembrane system", ["**ER, Golgi, lysosomes, vacuoles**", "Golgi: cis (forming) → trans (maturing)", "Lysosome enzymes: acidic pH"]),
 ("Prokaryotic cell", ["Glycocalyx, cell wall, membrane", "**Mesosome**, plasmids, 70S ribosomes", "Pili and fimbriae do not give motility"]),
 ("Energy organelles", ["Mitochondria: cristae, matrix, ATP", "Chloroplast: grana, stroma, lamellae", "Both: 2 membranes, DNA, **70S**"]),
 ("Membrane and wall", ["Fluid mosaic (Singer, Nicolson, 1972)", "RBC: 52% protein, 40% lipid", "Middle lamella: **calcium pectate**"]),
 ("Nucleus and skeleton", ["Pores, nucleolus (rRNA), chromatin", "Axoneme **9 + 2**; centriole 9 triplets", "Meta-, sub-meta-, acro-, telocentric"]),
])

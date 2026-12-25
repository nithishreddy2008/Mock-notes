import sys, math
sys.path.insert(0, __import__("os").path.dirname(__import__("os").path.dirname(__import__("os").path.abspath(__file__))))
from om_svg import *
U = "comedk_math_lpp"

d = D(396)
d.T(98, 16, "Step", 13, "middle", GREY, True); d.T(345, 16, "Chairs and tables (Worked Example 2)", 13, "middle", GREY, True)
S = [("1. Name the variables", "What do you choose?", ["x = number of chairs", "y = number of tables"], BLUE),
     ("2. Write the objective", "Profit × units", ["Maximise **Z = 50x + 80y**", "₹50 per chair, ₹80 per table"], PURPLE),
     ("3. Turn limits into ≤", "“at most”, “available”", ["Carpentry: **2x + 3y ≤ 24**", "Finishing: **x + 2y ≤ 14**"], TEAL),
     ("4. Turn needs into ≥", "“at least”, “minimum”", ["None in this problem", "Diet problem: 3x + y ≥ 8"], ORANGE),
     ("5. Add non-negativity", "No negative items", ["**x ≥ 0, y ≥ 0**"], RED)]
for k, (t, s, ex, c) in enumerate(S):
    y = 26+k*74; d.R(1, y, 196, 58, "white", c, 1.6); d.T(99, y+24, t, 13.5, "middle", c, True); d.T(99, y+43, s, 12, "middle")
    d.A(197, y+29, 221, y+29, c, 1.6); d.R(221, y, 268, 58, PAPER, RULE)
    for q, e in enumerate(ex): d.T(236, y+(24 if len(ex) == 2 else 34)+q*19, e, 13)
    if k < 4: d.A(99, y+58, 99, y+74, GREY, 1.6)
d.save(U, "comedk_math_lpp_lpp_formulation")

class G:
    def __init__(s, d, ox, oy, k, xm, ym, tick=1, ky=None):
        s.d, s.ox, s.oy, s.k, s.ky, s.xm, s.ym = d, ox, oy, k, ky or k, xm, ym
        for t in range(tick, int(xm)+1, tick): d.L([s(t, 0), (s(t, 0)[0], oy+4)], GREY, 1)
        for t in range(tick, int(ym)+1, tick): d.L([s(0, t), (ox-4, s(0, t)[1])], GREY, 1)
    def __call__(s, x, y): return (s.ox+x*s.k, s.oy-y*s.ky)
    def axes(s):
        s.d.A(s.ox-6, s.oy, s(s.xm, 0)[0]+14, s.oy, INK, 1.6); s.d.A(s.ox, s.oy+6, s.ox, s(0, s.ym)[1]-14, INK, 1.6)
    def seg(s, a, b, c, w=2, dash=None): s.d.L([s(*a), s(*b)], c, w, dash)
    def poly(s, pts, f="#CFE0FF"): s.d.L([s(*p) for p in pts], "none", 0, fill=f, close=True)
    def dot(s, x, y, c=NAVY, r=4.2): s.d.E(*s(x, y), r, fill=c, stroke="white", sw=1.2)

d = D(372); d.R(.5, .5, 489, 262)
g = G(d, 48, 226, 48, 6, 4)
g.poly([(0, 0), (4, 0), (3, 1), (0, 2)])
g.seg((0, 4), (4.35, -.35), BLUE); g.seg((0, 2), (6, 0), TEAL)
for z in (9, 12): g.seg((max(0, (z-2*4.2)/3), min(4.2, z/2)), (z/3+.1, -.15), ORANGE, 1.8, "6 4")
g.axes()
for t in range(1, 7): d.T(*(g(t, 0)[0]-(0 if t != 4 else 0), 243), str(t), 12, "middle")
for t in range(1, 5): d.T(38, g(0, t)[1]+4, str(t), 12, "end")
d.T(g(6.3, 0)[0]+6, 220, "x", 14, i=True, b=True); d.T(56, 22, "y", 14, i=True, b=True); d.T(38, 243, "O", 12.5, "end", b=True)
for p in ((0, 0), (3, 1), (0, 2)): g.dot(*p)
g.dot(4, 0, RED, 5.5)
d.T(g(3, 1)[0]+20, g(3, 1)[1]-8, "(3, 1)", 12.5, b=True); d.T(g(0, 2)[0]+8, g(0, 2)[1]-9, "(0, 2)", 12.5, b=True)
d.T(g(.35, .42)[0], g(0, .42)[1], "Feasible region", 13, c=NAVY, b=True)
d.T(360, 40, "x + y = 4", 13, c=BLUE, b=True); d.L([(330, 36), (354, 36)], BLUE, 2.4)
d.T(360, 62, "x + 3y = 6", 13, c=TEAL, b=True); d.L([(330, 58), (354, 58)], TEAL, 2.4)
d.T(360, 84, "Z = 3x + 2y", 13, c=ORANGE, b=True); d.L([(330, 80), (354, 80)], ORANGE, 2.2, "6 4")
d.T(330, 106, "Slide the Z line out;", 12); d.T(330, 122, "it leaves last at (4, 0).", 12)
d.lead(*g(4, 0), 330, 176); d.T(332, 168, "Maximum Z = 12", 13, c=RED, b=True); d.T(332, 184, "at (4, 0)", 13, c=RED, b=True)
y = 274; cw = [130, 90, 90, 90, 89]; rows = [["Corner", "(0, 0)", "(4, 0)", "(3, 1)", "(0, 2)"], ["Z = 3x + 2y", "0", "12", "11", "4"]]
d.R(.5, y, 489, 64, "white"); d.R(.5, y, 489, 32, "#E6EEFF"); d.R(131+90, y, 90, 64, "#FFE9E9", RED, 1.6, 4)
for r, row in enumerate(rows):
    x = .5
    for k, t in enumerate(row): d.T(x+(12 if k == 0 else cw[k]/2), y+32*r+21, t, 13, "start" if k == 0 else "middle", RED if k == 2 else INK, k in (0, 2)); x += cw[k]
d.T(245, 360, "Test the origin in each inequality to choose the side to shade.", 12.5, "middle", GREY)
d.save(U, "comedk_math_lpp_lpp_graphical")

# special cases
d = D(232); W = 158
def pan(k, t): x = k*166; d.R(x+.5, .5, W-1, 231); d.T(x+W/2, 21, t, 13.5, "middle", NAVY, True); return x
x = pan(0, "Unbounded region"); g = G(d, x+26, 172, 14.5, 8, 9, 2)
g.poly([(0, 8), (0, 9.4), (8.4, 9.4), (8.4, 0), (6, 0), (2, 2)]); g.seg((0, 8), (2.67, 0), BLUE); g.seg((0, 3), (6, 0), TEAL); g.axes(); g.dot(0, 8); g.dot(6, 0); g.dot(2, 2, RED, 5)
d.T(g(2.3, 2)[0]+4, g(0, 2.7)[1], "(2, 2)", 12.5, c=RED, b=True); d.T(g(4.6, 6.6)[0], g(0, 6.4)[1], "feasible", 12, "middle", NAVY, True)
d.T(x+W/2, 200, "Min Z = 4x + 6y is 20;", 12, "middle"); d.T(x+W/2, 217, "no maximum", 12, "middle", RED, True)
x = pan(1, "Infeasible problem"); g = G(d, x+26, 172, 21, 5.6, 6.2, 1)
g.poly([(0, 0), (2, 0), (0, 2)], "#CFE0FF"); g.poly([(5, 0), (5.8, 0), (5.8, 6.4), (0, 6.4), (0, 5)], "#FFE0C7"); g.seg((0, 2), (2, 0), BLUE); g.seg((0, 5), (5, 0), ORANGE); g.axes()
d.T(g(.85, 1.0)[0], g(0, 1.5)[1], "x + y ≤ 2", 11.5, c=BLUE, b=True); d.T(g(2.0, 4.6)[0], g(0, 4.7)[1], "x + y ≥ 5", 12, c=ORANGE, b=True)
d.T(x+W/2, 200, "No common region:", 12, "middle"); d.T(x+W/2, 217, "no solution", 12, "middle", RED, True)
x = pan(2, "Multiple optima"); g = G(d, x+26, 172, 19.5, 6, 6.6, 1)
g.poly([(0, 0), (6, 0), (2, 4), (0, 5)]); g.seg((2, 4), (6.2, -.2), BLUE); g.seg((0, 5), (2, 4), RED, 4); g.seg((2, 4), (6, 2), TEAL, 1.6, "5 4"); g.axes()
for p in ((0, 0), (6, 0)): g.dot(*p)
g.dot(0, 5, RED, 5); g.dot(2, 4, RED, 5)
d.T(g(0, 5)[0]+7, g(0, 5)[1]-9, "(0, 5)", 12, c=RED, b=True); d.T(g(2, 4)[0]+8, g(2, 4)[1]-5, "(2, 4)", 12, c=RED, b=True)
d.T(x+W/2, 200, "Z = x + 2y is 10 at every", 12, "middle"); d.T(x+W/2, 217, "point of the red edge", 12, "middle", RED, True)
d.save(U, "comedk_math_lpp_lpp_special")

mindmap(U, "comedk_math_lpp_lpp_mindmap", "Linear Programming", "COMEDK UGET · Mathematics · Class 12", [
 ("Variables", ["Name what you choose: x and y", "Always add **x ≥ 0, y ≥ 0**"]),
 ("Feasible region", ["Common part of all constraints", "Test the origin to pick the side"]),
 ("Objective", ["**Z = ax + by**, maximise or minimise", "Must be linear: no x^{2} or xy"]),
 ("Corner points", ["Find Z at **every corner**", "Bounded: maximum and minimum exist"]),
 ("Constraints", ["“At most”, “available”: ≤", "“At least”, “minimum”: ≥"]),
 ("Special cases", ["Unbounded: do the half-plane test", "Z ∥ edge: infinitely many optima", "No common region: infeasible"]),
])

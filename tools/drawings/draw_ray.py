import sys, math
sys.path.insert(0, __import__("os").path.dirname(__import__("os").path.dirname(__import__("os").path.abspath(__file__))))
from om_svg import *
U = "cuet_physics_ray_optics"
sin, cos, tan, rad, asin, deg = math.sin, math.cos, math.tan, math.radians, math.asin, math.degrees

# 1 ---- concave mirror, u=-30 f=-20 v=-60 (6.4 units per cm)
d = D(262); ax = 112; P = 462; k = 6.4
F_, C_, O_, I_ = P - 20*k, P - 40*k, P - 30*k, P - 60*k
d.L([(20, ax), (482, ax)], GREY, 1.1)
Rm = 40*k; pts = [(C_ + math.sqrt(Rm*Rm - y*y), ax + y) for y in range(-84, 85, 4)]
d.L(pts, NAVY, 3)
for x, y in pts[1:-1:2]: d.L([(x+1.5, y), (x+7, y-5)], GREY, .9)
h = 36; m = -2
xh = C_ + math.sqrt(Rm*Rm - h*h)
d.ray(O_, ax-h, xh, ax-h, ORANGE); d.ray(xh, ax-h, I_, ax+72, ORANGE, at=.8)
d.ray(O_, ax-h, P, ax, BLUE); d.ray(P, ax, I_, ax+72, BLUE, at=.62)
d.A(O_, ax, O_, ax-h, GREEN, 3, s=9); d.A(I_, ax, I_, ax+72, RED, 3, s=9)
for x, t in ((F_, "F"), (C_, "C")): d.E(x, ax, 2.8, fill=NAVY, stroke="none", sw=0); d.T(x, ax-9, t, 13, "middle", NAVY, True)
d.T(P+10, ax-6, "P", 13, "start", NAVY, True)
d.T(O_, ax-h-9, "Object", 12.5, "middle", GREEN, True)
d.T(I_, ax-10, "Image", 12.5, "middle", RED, True)
d.T(I_+58, ax+92, "real, inverted, m = −2", 12, "start", RED)
for y, x, t in ((ax+112, F_, "|f| = 20 cm"), (ax+112-0, None, ""),):
    if x: d.A(x, y-14, P, y-14, GREY, 1.1, both=True); d.T((x+P)/2, y-20, t, 12, "middle", halo="white")
d.A(O_, ax+120, P, ax+120, GREY, 1.1, both=True); d.T((O_+P)/2, ax+114, "|u| = 30 cm", 12, "middle", halo="white")
d.A(I_, ax+142, P, ax+142, GREY, 1.1, both=True); d.T((I_+P)/2, ax+136, "|v| = 60 cm", 12, "middle", halo="white")
d.save(U, "ray_optics_concave")

# 2 ---- refraction / apparent depth / TIR / prism
d = D(446); W = 239
def panel(x, y, h, t): d.R(x+.5, y+.5, W-1, h-1); d.T(x+12, y+20, t, 13.5, c=NAVY, b=True)
H = 217
panel(0, 0, H, "Refraction (Snell's law)")
cx, sy = 112, 112
d.R(12, sy, W-24, 72, "#DCEBFF", "none", 0, 0); d.L([(12, sy), (W-12, sy)], BLUE, 1.6)
d.L([(cx, 38), (cx, 180)], GREY, 1, "4 3")
i = 50; r = deg(asin(sin(rad(i))/1.5)); l = 84
d.ray(cx - l*sin(rad(i)), sy - l*cos(rad(i)), cx, sy); d.ray(cx, sy, cx + 76*sin(rad(r)), sy + 76*cos(rad(r)))
d.L([(cx, sy), (cx + 62*sin(rad(i)), sy + 62*cos(rad(i)))], GREY, 1, "3 3")
d.arc(cx, sy, 26, -90-i, -90); d.arc(cx, sy, 32, 90-r, 90)
d.T(cx-13, sy-32, "i", 14, "middle", i=True, b=True); d.T(cx+11, sy+48, "r", 14, "middle", i=True, b=True)
d.T(cx+7, 48, "normal", 12, c=GREY)
d.T(W-14, sy-10, "Air (μ_{1})", 12, "end"); d.T(20, sy+18, "Glass (μ_{2})", 12)
d.T(W/2, H-12, "μ_{1} sin i = μ_{2} sin r", 13, "middle", NAVY, True)

x0 = 251; panel(x0, 0, H, "Real and apparent depth")
sy = 72; cx = x0+92; dep = 100; mu = 4/3
d.R(x0+12, sy, W-24, 112, "#DCEBFF", "none", 0, 0); d.L([(x0+12, sy), (x0+W-12, sy)], BLUE, 1.6)
O = (cx, sy+dep); app = 0
a = 40; ti = math.atan(a/dep); tr = asin(mu*sin(ti)); app = a/tan(tr)
d.L([(cx, sy-24), O], GREY, 1, "4 3")
d.ray(*O, cx+a, sy); d.ray(cx+a, sy, cx+a+38*tan(tr), sy-38, at=.8)
d.L([(cx+a, sy), (cx, sy+app)], ORANGE, 1.3, "4 3")
d.E(*O, 4, fill=NAVY, stroke="none", sw=0); d.E(cx, sy+app, 4, fill=RED, stroke="none", sw=0)
d.T(cx+9, sy+dep+6, "O (object)", 12); d.T(cx-8, sy+app-4, "I", 13, "end", RED, True)
xs = cx-34; d.A(xs, sy, xs, sy+app, RED, 1.2, both=True); d.T(xs-5, sy+app/2+4, "d′", 13, "end", RED, True)
xr = cx+108; d.A(xr, sy, xr, sy+dep, NAVY, 1.2, both=True); d.T(xr+6, sy+dep/2+4, "d", 13, "start", NAVY, True)
d.T(x0+20, sy-9, "Air", 12); d.T(x0+20, sy+dep+6, "Water μ", 12)
d.T(x0+W/2, H-12, "d′ = d / μ", 13, "middle", NAVY, True)

y0 = 229; panel(0, y0, H, "Total internal reflection")
sy = y0+84; S = (32, sy+84)
d.R(12, sy, W-24, 96, "#DCEBFF", "none", 0, 0); d.L([(12, sy), (W-12, sy)], BLUE, 1.6)
def hit(an): return S[0] + 84*tan(rad(an))
h1 = hit(20); r1 = asin(1.5*sin(rad(20))); d.ray(*S, h1, sy, GREEN); d.ray(h1, sy, h1+34*tan(r1), sy-34, GREEN, at=.8)
tc = deg(asin(1/1.5)); h2 = hit(tc); d.ray(*S, h2, sy, ORANGE); d.ray(h2, sy+0, h2+62, sy, ORANGE, w=2.6, at=.9)
h3 = hit(56); d.ray(*S, h3, sy, RED, at=.6); d.ray(h3, sy, h3+30*tan(rad(56)), sy+30, RED, at=.7)
for hh, c in ((h2, ORANGE), (h3, RED)): d.L([(hh, sy-18), (hh, sy+20)], GREY, 1, "3 3")
d.E(*S, 4, fill=NAVY, stroke="none", sw=0); d.T(S[0]-4, S[1]-9, "S", 13, "end", NAVY, True)
d.T(h1+4, sy-30, "i < θ_{c}", 12.5, "end", GREEN, True); d.T(h2+4, sy-24, "i = θ_{c}", 12.5, "middle", ORANGE, True); d.T(h3+6, sy-24, "i > θ_{c}", 12.5, "middle", RED, True)
d.T(W-18, sy+88, "Denser (μ)", 12, "end")
d.T(W/2, y0+H-12, "sin θ_{c} = 1 / μ", 13, "middle", NAVY, True)

panel(x0, y0, H, "Prism at minimum deviation")
ap = (x0+W/2, y0+44); s = 132; bh = s*sin(rad(60)); by = ap[1]+bh
d.L([ap, (ap[0]-s/2, by), (ap[0]+s/2, by)], NAVY, 1.8, fill="#E6EEFF", close=True)
yr = ap[1]+62; dx = 62/tan(rad(60)); A1, A2 = (ap[0]-dx, yr), (ap[0]+dx, yr)
inc = 48.59-30; L = 74
d.ray(A1[0]-L*cos(rad(inc)), yr+L*sin(rad(inc)), *A1); d.ray(*A1, *A2); d.ray(*A2, A2[0]+L*cos(rad(inc)), yr+L*sin(rad(inc)), at=.7)
mx, my = ap[0], yr-dx*tan(rad(inc))
q = (mx+90*cos(rad(inc)), my-90*sin(rad(inc)))
d.L([A1, q], GREY, 1, "4 3"); d.L([(mx, my), A2], GREY, 1, "4 3")
d.arc(mx, my, 80, -inc, inc, RED, 1.4); d.T(mx+85, my+5, "δ_{m}", 13, c=RED, b=True)
for p, sg in ((A1, -1), (A2, 1)):
    n = (sg*cos(rad(30)), -sin(rad(30))); d.L([(p[0]-24*n[0], p[1]-24*n[1]), (p[0]+30*n[0], p[1]+30*n[1])], GREY, 1, "3 3")
d.T(A1[0]-32, yr-1, "i", 14, "middle", i=True, b=True); d.T(A2[0]+22, yr+1, "e", 14, "middle", i=True, b=True)
d.T(A1[0]+25, yr+15, "r_{1}", 12.5, "middle"); d.T(A2[0]-25, yr+15, "r_{2}", 12.5, "middle")
d.T(ap[0], ap[1]+26, "A", 13, "middle", NAVY, True)
d.T(ap[0], by-9, "ray ∥ base", 12, "middle", GREY)
d.T(x0+W/2, y0+H-12, "i = e,  r_{1} = r_{2} = A/2", 13, "middle", NAVY, True)
d.save(U, "physics_ray_optics_refraction_tir_prism")

# 3 ---- thin lenses
def lens(d, x, y, h, w, convex=True):
    if convex: p = f"M{x} {y-h} Q{x+w} {y} {x} {y+h} Q{x-w} {y} {x} {y-h}Z"
    else: p = f"M{x-w*.7} {y-h} L{x+w*.7} {y-h} Q{x} {y} {x+w*.7} {y+h} L{x-w*.7} {y+h} Q{x} {y} {x-w*.7} {y-h}Z"
    d.P(p, BLUE, 1.6, fill="#DCEBFF", op=1)
d = D(214); H = 214
def dot(x, y, t, c=NAVY, dy=17): d.E(x, y, 2.8, fill=c, stroke="none", sw=0); d.T(x, y+dy, t, 12.5, "middle", c, True)
panel(0, 0, H, "Convex lens (u > f)"); ax = 104; X = 98; f = 45; u = 75; v = 1/(1/f-1/u); h = 28; m = v/u
d.L([(10, ax), (W-8, ax)], GREY, 1.1); lens(d, X, ax, 58, 16)
d.ray(X-u, ax-h, X, ax-h); d.ray(X, ax-h, X+v, ax+h*m, at=.7); d.ray(X-u, ax-h, X+v, ax+h*m, BLUE, at=.3)
d.A(X-u, ax, X-u, ax-h, GREEN, 3, s=9); d.A(X+v, ax, X+v, ax+h*m, RED, 3, s=9)
dot(X+f, ax, "F", dy=-8); dot(X-f, ax, "F′")
d.T(12, ax-h-9, "Object", 12, c=GREEN, b=True); d.T(X+v+4, ax-8, "Image", 12, "middle", RED, True)
d.T(W/2, H-31, "Image: real, inverted", 12, "middle"); d.T(W/2, H-12, "f > 0,  P > 0", 13, "middle", NAVY, True)
panel(x0, 0, H, "Concave lens (any u)"); X = x0+136; f = 58; u = 104; v = -1/(1/f+1/u); h = 48; m = -v/u*-1; m = abs(v)/u
d.L([(x0+10, ax), (x0+W-8, ax)], GREY, 1.1); lens(d, X, ax, 58, 14, False)
sl = h/f
d.ray(X-u, ax-h, X, ax-h, at=.4); d.ray(X, ax-h, X+22, ax-h-22*sl, at=.9); d.L([(X, ax-h), (X-f, ax)], ORANGE, 1.2, "4 3")
d.ray(X-u, ax-h, X+70, ax+70*h/u, BLUE, at=.85)
d.A(X-u, ax, X-u, ax-h, GREEN, 3, s=9); d.A(X+v, ax, X+v, ax-h*m, RED, 3, s=7)
d.E(X-f, ax, 2.8, fill=NAVY, stroke="none", sw=0); d.T(X-f+2, ax+17, "F", 12.5, "end", NAVY, True)
d.T(X-u-20, ax-h-9, "Object", 12, c=GREEN, b=True); d.T(X+v+2, ax+17, "Image", 12, "middle", RED, True)
d.T(x0+W/2, H-31, "Image: virtual, erect, smaller", 12, "middle"); d.T(x0+W/2, H-12, "f < 0,  P < 0", 13, "middle", NAVY, True)
d.save(U, "physics_ray_optics_lens")

# 4 ---- instruments
d = D(464); H = 236
d.R(.5, .5, 489, H-1); d.T(12, 21, "Compound microscope", 14, c=NAVY, b=True)
ax = 92; X = 112; fo = 40; uo = 160/3; vo = 160; h = 14; hi = 42; E_ = 352; fe = 144; ue = 80; ve = 180; hf = hi*2.25
d.L([(14, ax), (478, ax)], GREY, 1.1); lens(d, X, ax, 34, 12); lens(d, E_, ax+24, 72, 20)
xi = X+vo; xf = E_-ve; yi = ax+hi; yf = ax+hf
for a, c, at in ((-h, ORANGE, .5), (0, BLUE, .4)):
    d.ray(X-uo, ax-h, X, ax+a, c, at=.6); s = (yi-(ax+a))/vo; ye = ax+a+s*(E_-X); d.ray(X, ax+a, E_, ye, c, at=at)
    q = (ye-yf)/ve; d.ray(E_, ye, 452, ye+q*(452-E_), c, at=.6); d.L([(E_, ye), (xf, yf)], c, 1.1, "4 3")
d.A(X-uo, ax, X-uo, ax-h, GREEN, 3, s=8); d.A(xi, ax, xi, yi, PURPLE, 3, s=8); d.A(xf, ax, xf, yf, RED, 3, s=9)
d.E(X+fo, ax, 2.8, fill=NAVY, stroke="none", sw=0); d.T(X+fo+1, ax-8, "F_{o}", 12.5, "middle", NAVY, True)
d.T(X-uo-2, ax-h-10, "Object", 12, "middle", GREEN, True); d.T(X, ax-40, "Objective (short f_{o})", 12, "start")
d.T(E_, ax-56, "Eyepiece (f_{e})", 12, "middle"); d.T(xi+4, ax-8, "First image A′B′", 12, "middle", PURPLE, True)
d.T(xf-8, yf-12, "Final image A″B″", 12, "end", RED, True); d.T(xf-8, yf+4, "virtual, magnified", 12, "end", RED)
d.T(474, ax+36, "Eye", 12, "end", b=True)
d.T(245, H-13, "Relaxed eye:  M = −(L / f_{o}) (D / f_{e})", 13.5, "middle", NAVY, True)
y0 = 248; H2 = 216
d.R(.5, y0+.5, 489, H2-1); d.T(12, y0+21, "Astronomical telescope (final image at infinity)", 14, c=NAVY, b=True)
ax = y0+102; X = 84; fo = 232; fe = 64; E_ = X+fo+fe; al = .075; yi = ax+fo*al; xi = X+fo
d.L([(14, ax), (478, ax)], GREY, 1.1); lens(d, X, ax, 50, 16); lens(d, E_, ax, 40, 14)
sl = -(yi-ax)/fe
for a in (-36, 0, 36):
    d.ray(16, ax+a-68*al, X, ax+a, at=.5); s = (yi-(ax+a))/fo; ye = yi+s*fe; d.ray(X, ax+a, E_, ye, at=.4); d.ray(E_, ye, 462, ye+sl*(462-E_), at=.7)
d.A(xi, ax, xi, yi, PURPLE, 3, s=7)
d.T(X, ax-54, "Objective (long f_{o}, wide)", 12, "middle" if False else "start"); d.T(E_, ax-46, "Eyepiece (short f_{e})", 12, "middle")
d.T(xi-6, ax+36, "Image at F_{o}, F_{e}", 12, "middle", PURPLE, True)
yy = ax+66; d.A(X, yy, xi, yy, GREY, 1.1, both=True); d.T((X+xi)/2, yy-6, "f_{o}", 13, "middle", b=True)
d.A(xi, yy, E_, yy, GREY, 1.1, both=True); d.T((xi+E_)/2, yy-6, "f_{e}", 13, "middle", b=True)
d.T(245, y0+H2-13, "M = −f_{o} / f_{e}     Tube length L = f_{o} + f_{e}", 13.5, "middle", NAVY, True)
d.save(U, "physics_ray_optics_lenses_instruments")

mindmap(U, "physics_ray_optics_mindmap", "Ray Optics and Optical Instruments", "CUET UG Physics · Unit 6", [
 ("Spherical mirrors", ["**1/v + 1/u = 1/f = 2/R**", "m = −v/u = h′/h", "Real image: m negative, inverted", "Convex mirror: always virtual, erect, smaller"]),
 ("Thin lenses", ["**1/v − 1/u = 1/f**, m = v/u", "1/f = (μ − 1)(1/R_{1} − 1/R_{2})", "P = 1/f in metres; P = P_{1} + P_{2}", "Glass lens in water: f becomes 4 times"]),
 ("Refraction", ["**μ_{1} sin i = μ_{2} sin r**", "Frequency stays the same; λ′ = λ/μ", "Apparent depth d′ = d/μ", "Normal shift = d(1 − 1/μ)"]),
 ("Prism and dispersion", ["A = r_{1} + r_{2}, δ = i + e − A", "**μ = sin[(A + δ_{m})/2] / sin(A/2)**", "Thin prism: δ = (μ − 1)A", "Violet bends most, red least"]),
 ("Total internal reflection", ["Denser to rarer medium, **i > θ_{c}**", "sin θ_{c} = 1/μ", "Glass 42°, water 48.6°, diamond 24.4°", "Optical fibres, prisms, mirage"]),
 ("Optical instruments", ["Simple microscope: M = 1 + D/f", "Compound: **M = −(L/f_{o})(D/f_{e})**", "Telescope: **M = −f_{o}/f_{e}**, L = f_{o} + f_{e}", "Reflecting type: no colour error"]),
])

"""OurMocks print-size SVG kit.

The canvas is 490 units wide = the text width of an A4 notes page, so 1 unit = 1pt
in print when embedded at width: 100%. A 12-unit label is a 12pt label on paper.
Labels are 11.5-14pt; anything under 11pt is rejected (sub/superscripts excepted).

Markup in text: a_{b} subscript, a^{b} superscript, **bold**.
save() writes diagrams/<name>.html, the asset SVG, and reports text that
overlaps other text or leaves the canvas.
"""
import math, os, re
from PIL import ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
F = "/System/Library/Fonts/Supplemental/Arial%s.ttf"
_f = {k: ImageFont.truetype(F % v, 200) for k, v in {(0, 0): "", (1, 0): " Bold", (0, 1): " Italic", (1, 1): " Bold Italic"}.items()}
NAVY, BLUE, INK, GREY = "#071A4D", "#1F5EFF", "#1B2333", "#475569"
TEAL, ORANGE, PURPLE, RED, GREEN = "#0B7A6C", "#C2500A", "#6D28D9", "#C81E1E", "#15803D"
PAPER, RULE = "#F8FAFC", "#CBD5E1"
WIDTH = 490


def esc(s):
    return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")


def runs(s, size, bold=False, italic=False):
    out, b = [], bold
    for tok in re.split(r"(\*\*|_\{[^}]*\}|\^\{[^}]*\})", s):
        if tok == "**":
            b = not b
        elif tok[:2] in ("_{", "^{"):
            out.append((tok[2:-1], size * 0.76, size * (0.22 if tok[0] == "_" else -0.36), b, italic))
        elif tok:  # rupee and parallel signs are not in Arial: keep them in their own run
            out += [(q, size, 0, b, italic) for q in re.split("([₹∥])", tok) if q]
    return out


def width(s, size, bold=False, italic=False):
    return sum(_f[(int(b), int(i))].getlength(t) * z / 200 for t, z, _, b, i in runs(s, size, bold, italic))


class D:
    def __init__(self, h, w=WIDTH):
        self.w, self.h, self.e, self.tb = w, h, [], []

    # shapes
    def R(self, x, y, w, h, fill=PAPER, stroke=RULE, sw=1, r=8, dash=None):
        self.e.append(f'<rect x="{x:.1f}" y="{y:.1f}" width="{w:.1f}" height="{h:.1f}" rx="{r}" fill="{fill}" stroke="{stroke}" stroke-width="{sw}"' + (f' stroke-dasharray="{dash}"' if dash else "") + "/>")

    def L(self, pts, c=INK, w=1.6, dash=None, fill="none", close=False, op=1):
        d = "M" + " L".join(f"{x:.2f} {y:.2f}" for x, y in pts) + (" Z" if close else "")
        self.P(d, c, w, dash, fill, op)

    def P(self, d, c=INK, w=1.6, dash=None, fill="none", op=1):
        self.e.append(f'<path d="{d}" fill="{fill}" stroke="{c}" stroke-width="{w}" stroke-linejoin="round" stroke-linecap="round"' + (f' stroke-dasharray="{dash}"' if dash else "") + (f' opacity="{op}"' if op != 1 else "") + "/>")

    def E(self, x, y, rx, ry=None, fill="white", stroke=INK, sw=1.4, rot=0, op=1):
        self.e.append(f'<ellipse cx="{x:.2f}" cy="{y:.2f}" rx="{rx:.2f}" ry="{(ry or rx):.2f}" fill="{fill}" stroke="{stroke}" stroke-width="{sw}"' + (f' transform="rotate({rot} {x:.2f} {y:.2f})"' if rot else "") + (f' opacity="{op}"' if op != 1 else "") + "/>")

    def head(self, x, y, ang, c=INK, s=7):
        p = [(x, y)] + [(x - s * math.cos(ang + k), y - s * math.sin(ang + k)) for k in (0.42, -0.42)]
        self.e.append('<polygon points="' + " ".join(f"{a:.2f},{b:.2f}" for a, b in p) + f'" fill="{c}"/>')

    def A(self, x1, y1, x2, y2, c=INK, w=1.6, dash=None, both=False, s=7):
        a = math.atan2(y2 - y1, x2 - x1)
        self.L([(x1 + (math.cos(a) * s * .7 if both else 0), y1 + (math.sin(a) * s * .7 if both else 0)), (x2 - math.cos(a) * s * .7, y2 - math.sin(a) * s * .7)], c, w, dash)
        self.head(x2, y2, a, c, s)
        if both:
            self.head(x1, y1, a + math.pi, c, s)

    def ray(self, x1, y1, x2, y2, c=ORANGE, w=1.8, at=0.55):
        self.L([(x1, y1), (x2, y2)], c, w)
        self.head(x1 + (x2 - x1) * at, y1 + (y2 - y1) * at, math.atan2(y2 - y1, x2 - x1), c, 8)

    def arc(self, x, y, r, a1, a2, c=INK, w=1.3):
        n = 24
        self.L([(x + r * math.cos(math.radians(a1 + (a2 - a1) * k / n)), y + r * math.sin(math.radians(a1 + (a2 - a1) * k / n))) for k in range(n + 1)], c, w)

    # text
    def T(self, x, y, s, size=12, a="start", c=INK, b=False, i=False, halo=False):
        assert size >= 11, (s, size)
        W = width(s, size, b, i)
        x0 = x - (W / 2 if a == "middle" else W if a == "end" else 0)
        self.tb.append((x0, y - size * .74, x0 + W, y + size * .2, s))
        if halo:
            self.e.append(f'<rect x="{x0-2:.1f}" y="{y-size*.82:.1f}" width="{W+4:.1f}" height="{size*1.08:.1f}" rx="2" fill="{halo if isinstance(halo, str) else PAPER}"/>')
        for t, z, dy, bb, ii in runs(s, size, b, i):
            sp = ' xml:space="preserve"'
            self.e.append(f'<text x="{x0:.2f}" y="{y+dy:.2f}" font-family="Arial" font-size="{z:.2f}" fill="{c}"' + (' font-weight="700"' if bb else "") + (' font-style="italic"' if ii else "") + f"{sp}>{esc(t)}</text>")
            x0 += _f[(int(bb), int(ii))].getlength(t) * z / 200
        return W

    def wrap(self, s, size, maxw):
        lines, cur, bold = [], "", False
        for w in s.split(" "):
            t = (cur + " " + w).strip()
            if cur and width(t, size) > maxw - 2:
                op = cur.count("**") % 2
                lines.append(cur + ("**" if op else "")); cur = ("**" if op else "") + w
            else:
                cur = t
        return lines + [cur]

    def TW(self, x, y, s, maxw, size=12, lh=1.3, **k):
        for ln in self.wrap(s, size, maxw):
            self.T(x, y, ln, size, **k); y += size * lh
        return y

    def lead(self, x1, y1, x2, y2, c=GREY):
        self.L([(x1, y1), (x2, y2)], c, 0.9); self.E(x1, y1, 1.8, fill=c, stroke="none", sw=0)

    def svg(self):
        return f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {self.w} {self.h}" width="{self.w}" height="{self.h}">\n' + "\n".join(self.e) + "\n</svg>\n"

    def save(self, unit, name):
        bad = []
        for n, p in enumerate(self.tb):
            if p[0] < 0 or p[1] < 0 or p[2] > self.w or p[3] > self.h:
                bad.append(f"off canvas: {p[4]}")
            for q in self.tb[n + 1:]:
                if min(p[2], q[2]) - max(p[0], q[0]) > 1 and min(p[3], q[3]) - max(p[1], q[1]) > 1:
                    bad.append(f"overlap: {p[4]} / {q[4]}")
        s = self.svg()
        open(f"{ROOT}/typst-sources/{unit}/assets/{name}.svg", "w").write(s)
        open(f"{ROOT}/diagrams/{name}.html", "w").write(f'<!DOCTYPE html>\n<html lang="en"><head><meta charset="utf-8"><title>{name}</title><style>html,body{{margin:0;background:#fff}}svg{{display:block;width:980px;height:auto}}</style></head><body>\n{s}</body></html>\n')
        print(("CHECK " if bad else "ok    ") + name, *bad, sep="\n   " if bad else "")


def mindmap(unit, name, root, sub, cards):
    """Root on top, spine down the middle, cards in two columns. 12pt text."""
    cw, gap, pad = 233, 24, 11
    cols = [BLUE, PURPLE, TEAL, GREEN, ORANGE, RED]
    probe = D(10)
    hs = []
    for t, bl in cards:
        n = sum(len(probe.wrap(b, 12, cw - 2 * pad - 12)) for b in bl)
        hs.append(20 + 13 + n * 15.6 + len(bl) * 2.5 + 3)
    top, rows = 66, [(hs[k], hs[k + 1] if k + 1 < len(hs) else 0) for k in range(0, len(hs), 2)]
    H = top + sum(max(r) + 12 for r in rows) - 4
    d = D(round(H))
    y, mids = top, []
    for r in rows:
        mids.append(y + max(r) / 2); y += max(r) + 12
    d.L([(245, 48), (245, mids[-1])], NAVY, 2)
    y = top
    for k, (t, bl) in enumerate(cards):
        x = 0 if k % 2 == 0 else cw + gap
        h = max(rows[k // 2]); c = cols[k % 6]
        ym = y + h / 2
        d.L([(245, ym), (cw if k % 2 == 0 else cw + gap, ym)], NAVY, 2)
        d.R(x + .5, y, cw - 1, h, "white", c, 1.4)
        d.T(x + pad, y + 19, f"{k+1}. {t}", 13.5, c=c, b=True)
        yy = y + 38
        for b in bl:
            d.E(x + pad + 3, yy - 4, 2.1, fill=c, stroke="none", sw=0)
            yy = d.TW(x + pad + 12, yy, b, cw - 2 * pad - 12) + 2.5
        if k % 2:
            y += h + 12
    for m in mids:
        d.E(245, m, 3.6, fill=NAVY, stroke="none", sw=0)
    w = max(width(root, 17, True), width(sub, 12)) + 44
    d.R(245 - w / 2, 1, w, 49, NAVY, NAVY)
    d.T(245, 22, root, 17, "middle", "white", True)
    d.T(245, 40, sub, 12, "middle", "#B8FF34")
    d.save(unit, name)

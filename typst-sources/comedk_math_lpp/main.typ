#import "brand.typ": *

#show: om-doc.with(
  exam: "COMEDK UGET",
  subject: "Mathematics",
  topic-title: "Linear Programming",
  subtitle: "Objective Function and Constraints · Decision Variables · Formulating Problems: Manufacturing, Diet, Investment, Mixture · Graphing Linear Inequalities · Feasible and Infeasible Regions · Bounded and Unbounded Regions · Corner Point Method · Iso-profit Line · Up to Three Non-trivial Constraints · Class 12 NCERT · COMEDK 2027 Cycle Notes",
)


#let part-banner(n, t) = block(width: 100%, fill: om-navy, inset: (x: 14pt, y: 11pt), radius: 4pt, above: 16pt, below: 12pt, breakable: false, sticky: true)[#text(fill: om-lime, weight: "bold", size: 10pt, font: om-display-font)[PART #n] #h(10pt) #text(fill: white, weight: "bold", size: 16pt, font: om-display-font)[#t]]

= Syllabus Alignment

#table(
  columns: (1fr, 1.55fr, 1.3fr),
  table.header[*Sub-topic*][*Official syllabus pointer (COMEDK 2026 syllabus, Mathematics)*][*Skill the questions test*],
  [*Terminology*], [“Introduction, related terminology such as constraints, objective function, optimization”], [Formulating a problem],
  [*Graphical method*], [“graphical method of solution for problems in two variables”], [Plotting constraints; corner points],
  [*Feasible regions*], [“feasible and infeasible regions (bounded or unbounded), feasible and infeasible solutions”], [Testing points; unbounded checks],
  [*Optimal solutions*], [“optimal feasible solutions (up to three non-trivial constraints)”], [Corner point and iso-profit methods],
)

#exam-pointer(title: "COMEDK UGET Pattern (official facts only)")[
  - *Paper:* one online computer-based test of 180 MCQs — 60 each in Physics, Chemistry and Mathematics.
  - *Time:* 3 hours. *Marking:* 1 mark for each correct answer; *no negative marking*, so every question is worth attempting.
  - *Source:* COMEDK UGET 2026 Information Brochure and official syllabus, the current baseline for the 2027 cycle.
]

#part-banner(1, "Linear Programming")

= The Language of Linear Programming

- *Picture it first:* you have limited resources (time, money, material) and want the *best* result (largest profit, smallest cost). Every limit is a straight-line fence on a graph; the fences enclose a region of allowed plans; the best plan always sits at a *corner* of that region.
- *Decision variables:* the quantities you choose, usually x and y (e.g. units of two products).
- *Objective function:* the linear expression to *maximise* or *minimise*, Z = ax + by.
- *Constraints:* linear inequalities (or equations) the variables must satisfy, e.g. 2x + y ≤ 10.
- *Non-negativity:* x ≥ 0, y ≥ 0 — you cannot make negative items.
- *Linear programming problem (LPP):* optimise a linear objective subject to linear constraints.
- *Optimisation:* maximise or minimise. "Linear" means no powers, products or roots of the variables.

#worked-example("Worked Example 1: Identifying the Parts")[
  *Problem:* In "Maximise Z = 3x + 2y subject to x + y ≤ 4, x + 3y ≤ 6, x, y ≥ 0", name the objective function, the constraints and the decision variables. Is "Maximise Z = x² + y" an LPP?

  *Solution:*
  - *Objective:* Z = 3x + 2y (to be maximised). *Decision variables:* x and y.
  - *Constraints:* x + y ≤ 4 and x + 3y ≤ 6, with x ≥ 0, y ≥ 0.
  - Z = x² + y is *not linear*, so that is *not* an LPP.
]

= Formulating a Problem

- *Method:*
  + name the decision variables (what is being chosen?);
  + write the objective (profit per unit × units, or cost per unit × units);
  + turn each resource limit into an inequality: (use per unit × units) ≤ (amount available);
  + turn each requirement into an inequality: (supply per unit × units) ≥ (amount needed);
  + add x ≥ 0, y ≥ 0.
- *Signs:* "at most", "not more than", "available" → ≤. "At least", "minimum requirement" → ≥.

#figure(
  placement: auto,
  image("assets/comedk_math_lpp_lpp_formulation.svg", width: 100%),
  caption: [Five steps from words to a linear programming problem.],
)

#worked-example("Worked Example 2: A Manufacturing Problem")[
  *Problem:* A firm makes chairs and tables. A chair needs 2 hours of carpentry and 1 hour of finishing; a table needs 3 hours of carpentry and 2 hours of finishing. 24 carpentry hours and 14 finishing hours are available. Profit is ₹50 per chair and ₹80 per table. Formulate the LPP.

  *Solution:*
  - x chairs, y tables.
  - *Maximise Z = 50x + 80y*.
  - Carpentry: *2x + 3y ≤ 24*. Finishing: *x + 2y ≤ 14*. *x, y ≥ 0*.
]

#worked-example("Worked Example 3: A Diet Problem")[
  *Problem:* Food P costs ₹4 per kg and contains 3 units of vitamin A and 1 unit of iron per kg. Food Q costs ₹6 per kg and contains 1 unit of vitamin A and 2 units of iron per kg. A diet needs at least 8 units of vitamin A and 6 units of iron. Formulate the LPP to minimise cost.

  *Solution:*
  - x kg of P, y kg of Q.
  - *Minimise Z = 4x + 6y*.
  - Vitamin A: *3x + y ≥ 8*. Iron: *x + 2y ≥ 6*. *x, y ≥ 0*.
]

#worked-example("Worked Example 4: Turning Words into Inequalities")[
  *Problem:* x units of A and y units of B are made. Write each condition as an inequality: (a) at least twice as many A as B; (b) the number of B is at most half the number of A; (c) B exceeds A by not more than 3; (d) a total of at least 10 units; (e) at most 60 machine-hours, with A taking 2 hours and B taking 5.

  *Solution:*
  - *(a)* *x ≥ 2y*, i.e. x − 2y ≥ 0.
  - *(b)* y ≤ x/2 → *x − 2y ≥ 0* (the same as (a) — two wordings, one fence).
  - *(c)* *y − x ≤ 3*.
  - *(d)* *x + y ≥ 10*.
  - *(e)* *2x + 5y ≤ 60*.
]

#worked-example("Worked Example 5: An Investment Problem")[
  *Problem:* ₹50 000 is to be split between bond A (8% a year) and bond B (10% a year). At least ₹10 000 must go into A and at most ₹30 000 into B. Formulate the LPP to maximise the annual interest.

  *Solution:*
  - x rupees in A, y rupees in B.
  - *Maximise Z = 0.08x + 0.10y*.
  - *x + y ≤ 50 000*, *x ≥ 10 000*, *y ≤ 30 000*, *x, y ≥ 0*.
]

= Graphing the Constraints

- *Picture it first:* each inequality ax + by ≤ c cuts the plane along the straight line ax + by = c and keeps *one side*. Test the origin: if (0, 0) satisfies the inequality, shade the side containing O; otherwise shade the other side.
- *Drawing a line quickly:* find its intercepts — put x = 0 to get the y-intercept and y = 0 to get the x-intercept.
- *x ≥ 0, y ≥ 0* keep you in the first quadrant.
- *Feasible region:* the region common to *all* constraints. Any point in it is a *feasible solution*; points outside are *infeasible*.
- *Bounded:* the region can be enclosed in a circle. *Unbounded:* it stretches to infinity in some direction.

#worked-example("Worked Example 6: Drawing a Feasible Region")[
  *Problem:* Find the corner points of the region x + y ≤ 4, x + 3y ≤ 6, x, y ≥ 0.

  *Solution:*
  - x + y = 4 meets the axes at (4, 0) and (0, 4); x + 3y = 6 at (6, 0) and (0, 2). O satisfies both, so shade towards O.
  - Intersection: subtract → 2y = 2 → y = 1, x = 3.
  - *Corner points: (0, 0), (4, 0), (3, 1), (0, 2)* — a bounded region.
]

#worked-example("Worked Example 7: Shading and Describing Regions")[
  *Problem:* (a) Which side of 2x + y = 4 satisfies 2x + y ≥ 4? (b) Which side of x − y = 2 satisfies x − y ≤ 2? (c) Write the inequalities whose region is the triangle with vertices (0, 0), (4, 0) and (0, 2).

  *Solution:*
  - *(a)* Origin: 0 ≥ 4 is false → shade the side *away from O*.
  - *(b)* Origin: 0 ≤ 2 is true → shade the side *containing O*.
  - *(c)* The slanted edge passes through (4, 0) and (0, 2): x/4 + y/2 = 1, i.e. x + 2y = 4, with O inside → *x + 2y ≤ 4, x ≥ 0, y ≥ 0*.
]

= The Corner Point Method

- *Fundamental theorem:* if an LPP has an optimal value and the feasible region is a convex polygon, the optimum occurs at a *corner point* (vertex).
- *Method:*
  + draw the feasible region and find all its corner points;
  + evaluate Z at each corner;
  + *bounded region:* the largest value is the maximum and the smallest the minimum — both always exist;
  + *unbounded region:* a candidate value M may not be the optimum — check it (next section).

#worked-example("Worked Example 8: Maximising on a Bounded Region")[
  *Problem:* Maximise Z = 3x + 2y subject to x + y ≤ 4, x + 3y ≤ 6, x, y ≥ 0.

  *Solution:*
  - Corners from Worked Example 6: Z(0, 0) = 0, Z(4, 0) = 12, Z(3, 1) = 11, Z(0, 2) = 4.
  - *Maximum Z = 12 at (4, 0)*.
]

#figure(
  placement: auto,
  image("assets/comedk_math_lpp_lpp_graphical.svg", width: 100%),
  caption: [The region of Worked Example 6: corner points and the objective line for Z = 3x + 2y.],
)

#worked-example("Worked Example 9: Solving the Manufacturing Problem")[
  *Problem:* Solve the chair-and-table problem from Worked Example 2: maximise Z = 50x + 80y subject to 2x + 3y ≤ 24, x + 2y ≤ 14, x, y ≥ 0.

  *Solution:*
  - Lines: 2x + 3y = 24 through (12, 0) and (0, 8); x + 2y = 14 through (14, 0) and (0, 7).
  - Intersection: double the second, 2x + 4y = 28; subtract → y = 4, x = 6.
  - Corners (0, 0), (12, 0), (6, 4), (0, 7): Z = 0, 600, 620, 560.
  - *Maximum profit ₹620: 6 chairs and 4 tables*.
]

#worked-example("Worked Example 10: Minimising on a Bounded Region")[
  *Problem:* Minimise and maximise Z = 3x + 9y subject to x + 3y ≤ 60, x + y ≥ 10, x ≤ y, x, y ≥ 0.

  *Solution:*
  - Corners: (0, 10), (5, 5), (15, 15), (0, 20).
  - Z = 90, 60, 180, 180.
  - *Minimum 60 at (5, 5)*. *Maximum 180* at both (15, 15) and (0, 20) — and at every point of the edge joining them (multiple optimal solutions).
]

= The Iso-Profit (Iso-Cost) Line Method

- *Picture it first:* every line ax + by = k is a "level line" of Z — all its points give the same Z. Changing k slides the line *parallel* to itself.
- *Method:* draw one level line, then slide it parallel in the direction that increases Z (for a maximum) until it is about to leave the feasible region. The last point it touches is optimal.
- If the last contact is a whole *edge*, there are multiple optimal solutions.

#worked-example("Worked Example 11: Sliding the Level Line")[
  *Problem:* Use the iso-profit line to maximise Z = 3x + 2y on x + y ≤ 4, x + 3y ≤ 6, x, y ≥ 0.

  *Solution:*
  - Draw 3x + 2y = 6 (through (2, 0) and (0, 3)); Z grows as the line moves away from O.
  - Slide it outward: it leaves the region last at the corner *(4, 0)*, where *Z = 12* — the same answer as the corner point method.
]

= More Solved Problems

#worked-example("Worked Example 12: Two Constraints, a Fractional Corner")[
  *Problem:* Maximise Z = 5x + 3y subject to 3x + 5y ≤ 15, 5x + 2y ≤ 10, x, y ≥ 0.

  *Solution:*
  - Intercepts: 3x + 5y = 15 → (5, 0), (0, 3); 5x + 2y = 10 → (2, 0), (0, 5).
  - Intersection: 15x + 25y = 75 and 15x + 6y = 30 → 19y = 45 → y = 45/19, x = 20/19.
  - Corners (0, 0), (2, 0), (20/19, 45/19), (0, 3): Z = 0, 10, 235/19, 9.
  - *Maximum Z = 235/19 ≈ 12.37 at (20/19, 45/19)*.
]

#worked-example("Worked Example 13: A Negative Coefficient in Z")[
  *Problem:* Minimise Z = −3x + 4y subject to x + 2y ≤ 8, 3x + 2y ≤ 12, x, y ≥ 0.

  *Solution:*
  - Intersection: subtract → 2x = 4 → x = 2, y = 3.
  - Corners (0, 0), (4, 0), (2, 3), (0, 4): Z = 0, −12, 6, 16.
  - *Minimum Z = −12 at (4, 0)* — a minimum can be negative.
]

#worked-example("Worked Example 14: A Dealer's Problem")[
  *Problem:* A dealer has ₹5760 to buy fans at ₹360 each and sewing machines at ₹240 each, and room for at most 20 items. Profit is ₹22 on a fan and ₹18 on a machine. How many of each should be bought?

  *Solution:*
  - x fans, y machines. Maximise Z = 22x + 18y.
  - 360x + 240y ≤ 5760 → 3x + 2y ≤ 48; x + y ≤ 20; x, y ≥ 0.
  - Intersection: 3x + 2y = 48 and 2x + 2y = 40 → x = 8, y = 12.
  - Corners (0, 0), (16, 0), (8, 12), (0, 20): Z = 0, 352, 392, 360.
  - *Buy 8 fans and 12 machines; maximum profit ₹392*.
]

#worked-example("Worked Example 15: Solving the Investment Problem")[
  *Problem:* Solve the investment problem from Worked Example 5.

  *Solution:*
  - Corners: (10 000, 0), (50 000, 0), (20 000, 30 000), (10 000, 30 000).
  - Z = 800, 4000, 1600 + 3000 = 4600, 800 + 3000 = 3800.
  - *Invest ₹20 000 in A and ₹30 000 in B; maximum interest ₹4600*.
]

= Unbounded Regions

- *Picture it first:* on an unbounded region Z can keep growing forever in the open direction — so a corner value is only a *candidate*. Draw the half-plane where Z beats the candidate and see if it touches the region.
- *Test for a minimum m* (smallest corner value): draw the open half-plane ax + by < m.
  - If it has *no point in common* with the feasible region, m *is* the minimum.
  - Otherwise there is *no minimum*.
- *Test for a maximum M* (largest corner value): draw ax + by > M; if it shares no point with the region, M is the maximum; otherwise *no maximum*.
- Typical pattern: a *minimisation* with ≥ constraints (diet, cost) on an unbounded region usually *does* have a minimum; the maximum usually does not exist.

#worked-example("Worked Example 16: Solving the Diet Problem")[
  *Problem:* Solve the diet problem from Worked Example 3: minimise Z = 4x + 6y subject to 3x + y ≥ 8, x + 2y ≥ 6, x, y ≥ 0.

  *Solution:*
  - The region lies *away from* O (both are ≥), so it is unbounded.
  - Lines: 3x + y = 8 through (0, 8) and (8/3, 0); x + 2y = 6 through (6, 0) and (0, 3).
  - Intersection: from the first, y = 8 − 3x; x + 16 − 6x = 6 → x = 2, y = 2.
  - Corners (0, 8), (2, 2), (6, 0): Z = 48, 20, 24.
  - Check 4x + 6y < 20: this half-plane lies below the line through (5, 0) and (0, 10/3) and does not reach the region → *minimum cost ₹20 at (2, 2)*.
]

#worked-example("Worked Example 17: An Unbounded Region with No Maximum")[
  *Problem:* Find the minimum and maximum of Z = 3x + 2y subject to x + 2y ≥ 4, x + y ≥ 3, x, y ≥ 0.

  *Solution:*
  - Corners (0, 3), (2, 1), (4, 0): Z = 6, 8, 12.
  - Candidate minimum 6: 3x + 2y < 6 does not meet the region → *minimum 6 at (0, 3)*.
  - 3x + 2y > 12 clearly contains far-out feasible points (e.g. (10, 10)) → *no maximum*.
]

#worked-example("Worked Example 18: A Mixture Problem")[
  *Problem:* Fertiliser F₁ contains 10% nitrogen and 6% phosphoric acid; F₂ contains 5% nitrogen and 10% phosphoric acid. A farmer needs at least 14 kg of nitrogen and 14 kg of phosphoric acid. F₁ costs ₹6 per kg and F₂ ₹5 per kg. Find the cheapest mix.

  *Solution:*
  - x kg of F₁, y kg of F₂. Minimise Z = 6x + 5y.
  - Nitrogen: 0.10x + 0.05y ≥ 14 → 2x + y ≥ 280. Phosphoric acid: 0.06x + 0.10y ≥ 14 → 3x + 5y ≥ 700. x, y ≥ 0.
  - Intersection: y = 280 − 2x → 3x + 1400 − 10x = 700 → x = 100, y = 80.
  - Corners (0, 280), (100, 80), (700/3, 0): Z = 1400, 1000, 1400.
  - 6x + 5y < 1000 has no point in the region → *minimum cost ₹1000 with 100 kg of F₁ and 80 kg of F₂*.
]

#worked-example("Worked Example 19: A Condition on the Objective")[
  *Problem:* Z = px + qy (p, q > 0) takes its maximum at both (3, 0) and (1, 3). Find the relation between p and q.

  *Solution:*
  - Equal values at the two corners: 3p = p + 3q.
  - *2p = 3q* — the level lines of Z are then parallel to the edge joining the two corners.
]

#worked-example("Worked Example 20: Reading the Region Backwards")[
  *Problem:* A feasible region has corners O(0, 0), A(5, 0), B(3, 4) and C(0, 5). (a) Find the maximum and minimum of Z = 4x + y. (b) Find the maximum of Z = x + 3y. (c) For Z = ax + 2y (a > 0), find a so that the maximum occurs at both A and B.

  *Solution:*
  - *(a)* Z = 0, 20, 16, 5 → *maximum 20 at A(5, 0); minimum 0 at O*.
  - *(b)* Z = 0, 5, 15, 15 → *maximum 15 at B and C* — and at every point of the edge BC.
  - *(c)* 5a = 3a + 8 → *a = 4*.
]

#worked-example("Worked Example 21: Three Constraints, Two Objectives")[
  *Problem:* The feasible region is x + 2y ≤ 10, x + y ≤ 6, x ≤ 4, x, y ≥ 0. (a) Find its corner points. (b) Maximise Z₁ = 3x + 2y. (c) Maximise Z₂ = 2x + 3y. (d) Is (3, 3) feasible? Is (4, 3)?

  *Solution:*
  - *(a)*
    - x = 4 meets x + y = 6 at (4, 2); x + y = 6 meets x + 2y = 10 at (2, 4).
    - Check (4, 2) in x + 2y ≤ 10: 8 ≤ 10 ✓. *Corners (0, 0), (4, 0), (4, 2), (2, 4), (0, 5)* — a bounded region.
  - *(b)* Z₁ = 0, 12, 16, 14, 10 → *maximum 16 at (4, 2)*.
  - *(c)* Z₂ = 0, 8, 14, 16, 15 → *maximum 16 at (2, 4)*. The same region, a different objective, a different optimal corner.
  - *(d)* (3, 3): 9 ≤ 10, 6 ≤ 6, 3 ≤ 4 → *feasible* (on the edge). (4, 3): x + y = 7 > 6 → *infeasible*.
]

= Special Cases

- *Infeasible problem:* the constraints have *no common region* — there is no feasible solution at all.
- *Multiple optimal solutions:* when the objective line is *parallel to an edge* of the region and that edge is optimal, every point on the edge gives the same optimum (Worked Examples 10 and 23).
- *Unbounded solution:* Z can be made as large (or small) as we like — no optimum exists.
- *Redundant constraint:* one that does not change the feasible region (it is satisfied automatically).

#figure(
  placement: auto,
  image("assets/comedk_math_lpp_lpp_special.svg", width: 100%),
  caption: [Three special cases: the unbounded diet problem, an infeasible problem, and multiple optimal solutions.],
)

#worked-example("Worked Example 22: An Infeasible Problem")[
  *Problem:* Maximise Z = x + y subject to x + y ≤ 2, x + y ≥ 5, x, y ≥ 0.

  *Solution:*
  - No point can have x + y both ≤ 2 and ≥ 5.
  - The feasible region is *empty*: the problem is *infeasible* and has no solution.
]

#worked-example("Worked Example 23: Multiple Optima and a Redundant Constraint")[
  *Problem:* (a) Maximise Z = x + 2y subject to x + 2y ≤ 10, x + y ≤ 6, x, y ≥ 0. (b) In the region x + y ≤ 4, x ≤ 6, x, y ≥ 0, which constraint is redundant?

  *Solution:*
  - *(a)*
    - Corners (0, 0), (6, 0), (2, 4), (0, 5): Z = 0, 6, 10, 10.
    - *Maximum 10* at (2, 4), (0, 5) and every point of the segment between them — Z is parallel to x + 2y = 10.
  - *(b)* x + y ≤ 4 with y ≥ 0 already forces x ≤ 4 → *x ≤ 6 is redundant*.
]

= Exam Strategy

#table(
  columns: (1.3fr, 1.6fr),
  table.header[*Question says*][*Do this*],
  [Words → LPP], [Variables, objective, ≤ for limits, ≥ for needs, x, y ≥ 0],
  [Which side to shade?], [Origin test],
  [Bounded region], [Evaluate Z at every corner; largest = max, smallest = min],
  [Unbounded region], [Corner candidate, then the open half-plane test],
  [Two corners tie for the best value], [Infinitely many optima along that edge],
  [Constraints contradict], [Infeasible: no solution],
  [Is a point feasible?], [Substitute into every constraint],
  [Quick check of a maximum], [Slide the iso-profit line],
)

#block[#exception-box(title: "Common Errors & Traps")[
  #table(
    columns: (1fr, 1.1fr, 1.1fr, 1.15fr),
    table.header[*Rule*][*Exception or limit*][*Why*][*The trap an MCQ sets*],
    [Optimum anywhere in the region], [At a corner point], [Linear objective], [Testing interior points],
    [Unbounded region → largest corner is the maximum], [Check the half-plane first], [Z can grow without limit], [Quoting a false maximum],
    [Unbounded means no solution], [A minimum may still exist], [Region away from O], [Diet problems],
    [One optimal point only], [A whole edge if Z ∥ edge], [Equal corner values], [Choosing one corner],
    ["At least" → ≤], ["At least" → ≥], [Requirement], [Wrong shading],
    [Forget non-negativity], [Add x, y ≥ 0], [Quantities ≥ 0], [Corners in other quadrants],
    [Every set of constraints has a region], [Can be empty (infeasible)], [Contradictory limits], [Answer "0"],
    [Shade by guess], [Test the origin], [Sign check], [Wrong side],
    [Objective can be x² + y], [Must be linear], [LPP definition], [Non-linear options],
  )
]]

#figure(
  image("assets/comedk_math_lpp_lpp_mindmap.svg", width: 100%),
  caption: [Whole-chapter map: summary mindmap of Linear Programming.],
)

#block[#cheatsheet-box(title: "Formula Cheatsheet")[
  #table(
    columns: (1.5fr, 1.3fr, 1.2fr),
    table.header[*Formula*][*Meaning*][*Use when*],
    [Z = ax + by], [Objective function], [Maximise / minimise],
    [Use per unit × units ≤ available], [Resource constraint], [Formulation],
    [Supply per unit × units ≥ required], [Requirement constraint], [Diet, cost],
    [x, y ≥ 0], [Non-negativity], [Always],
    [Intercepts: x = 0 and y = 0], [Drawing a line], [Graphing],
    [Origin test], [Which side to shade], [Each inequality],
    [Evaluate Z at all corners], [Corner point method], [Every LPP],
    [ax + by < m has no common point → min m], [Unbounded check], [Minimum],
    [ax + by > M has no common point → max M], [Unbounded check], [Maximum],
    [Equal Z at two adjacent corners], [Multiple optima], [Edge parallel to Z],
  )
]]


= COMEDK-Style Practice · Part 1: Linear Programming (15 MCQs)


#mcq(1, [In an LPP, the function to be maximised or minimised is called the:], (
  [objective function],
  [constraint],
  [feasible region],
  [decision variable],
))
#solution(1, [
  *Concept:* definition.
  *Why not the others:* (B) limits the variables; (C) is a set of points; (D) is x or y.
], answer: [A])

#mcq(2, [The feasible region of an LPP is:], (
  [the region satisfying any one constraint],
  [the region common to all the constraints],
  [the whole first quadrant],
  [the set of corner points only],
))
#solution(2, [
  *Concept:* every constraint must hold.
  *Why not the others:* (A), (C) and (D) are wrong.
], answer: [B])

#mcq(3, [For a bounded feasible region, the optimal value of Z occurs:], (
  [at the origin always],
  [at the centre of the region],
  [at a corner point],
  [nowhere],
))
#solution(3, [
  *Concept:* corner point theorem.
  *Why not the others:* (A), (B) and (D) are wrong.
], answer: [C])

#mcq(4, [The corner points of x + y ≤ 4, x, y ≥ 0 are:], (
  [(0, 0), (4, 4)],
  [(4, 0), (0, 4) only],
  [(0, 0), (2, 2), (4, 0)],
  [(0, 0), (4, 0), (0, 4)],
))
#solution(4, [
  *Concept:* a right triangle.
  *Why not the others:* (A), (B) and (C) are wrong.
], answer: [D])

#mcq(5, [Maximum of Z = 3x + 2y on the region with corners (0, 0), (4, 0), (3, 1), (0, 2) is:], (
  [12],
  [11],
  [4],
  [10],
))
#solution(5, [
  *Concept:* Z(4, 0) = 12.
  *Why not the others:* (B) is Z(3, 1); (C) is Z(0, 2); (D) is wrong.
], answer: [A])


#mcq(6, ["At least 8 units of vitamin A" becomes:], (
  [3x + y ≤ 8],
  [3x + y ≥ 8],
  [3x + y = 8],
  [3x + y < 8],
))
#solution(6, [
  *Concept:* "at least" means ≥.
  *Why not the others:* (A) reverses; (C) and (D) are wrong.
], answer: [B])

#mcq(7, [A feasible region that cannot be enclosed in a circle is called:], (
  [infeasible],
  [empty],
  [unbounded],
  [convex],
))
#solution(7, [
  *Concept:* definition.
  *Why not the others:* (A) and (B) mean no points; (D) is a different property.
], answer: [C])

#mcq(8, [The constraints x + y ≤ 2 and x + y ≥ 5 with x, y ≥ 0 give:], (
  [a bounded region],
  [an unbounded region],
  [a single point],
  [no feasible region],
))
#solution(8, [
  *Concept:* no point satisfies both.
  *Why not the others:* (A), (B) and (C) are wrong.
], answer: [D])

#mcq(9, [Z = px + qy has equal maximum values at (3, 0) and (1, 3). Then:], (
  [2p = 3q],
  [p = q],
  [3p = 2q],
  [p = 3q],
))
#solution(9, [
  *Concept:* 3p = p + 3q.
  *Why not the others:* (B), (C) and (D) are wrong.
], answer: [A])

#mcq(10, [Which point is feasible for 2x + 3y ≤ 12, x + y ≤ 5, x, y ≥ 0?], (
  [(6, 1)],
  [(3, 2)],
  [(1, 4)],
  [(5, 1)],
))
#solution(10, [
  *Concept:* 12 ≤ 12 and 5 ≤ 5.
  *Why not the others:* (A), (C) and (D) break a constraint.
], answer: [B])


#mcq(11, [If Z has the same optimum at two adjacent corners of a bounded region, the LPP has:], (
  [no solution],
  [exactly two solutions],
  [infinitely many optimal solutions],
  [an unbounded solution],
))
#solution(11, [
  *Concept:* every point on the edge is optimal.
  *Why not the others:* (A), (B) and (D) are wrong.
], answer: [C])

#mcq(12, [Minimum of Z = 4x + 6y over the region with corners (0, 8), (2, 2), (6, 0) (unbounded, away from O) is:], (
  [24],
  [48],
  [0],
  [20],
))
#solution(12, [
  *Concept:* Z(2, 2) = 20 and the half-plane 4x + 6y < 20 misses the region.
  *Why not the others:* (A) and (B) are other corner values; (C) is not feasible.
], answer: [D])

#mcq(13, [On an unbounded region, the largest corner value M of Z is the maximum only if:], (
  [the half-plane Z > M has no point of the region],
  [the region contains the origin],
  [M is positive],
  [there are three constraints],
))
#solution(13, [
  *Concept:* open half-plane test.
  *Why not the others:* (B), (C) and (D) are irrelevant.
], answer: [A])

#mcq(14, [A constraint that does not change the feasible region is called:], (
  [binding],
  [redundant],
  [infeasible],
  [optimal],
))
#solution(14, [
  *Concept:* definition.
  *Why not the others:* (A), (C) and (D) are wrong.
], answer: [B])

#mcq(15, [Maximum of Z = x + 2y on x + 2y ≤ 10, x + y ≤ 6, x, y ≥ 0 is:], (
  [6],
  [12],
  [10],
  [5],
))
#solution(15, [
  *Concept:* Z = 10 along the edge from (2, 4) to (0, 5).
  *Why not the others:* (A) is Z(6, 0); (B) and (D) are wrong.
], answer: [C])

#v(1fr)
#align(center)[#text(size: 9pt, fill: om-grey)[© OurMocks · www.ourmocks.com · COMEDK UGET Mathematics · Linear Programming · 2027 cycle]]

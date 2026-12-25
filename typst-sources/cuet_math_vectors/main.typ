#import "brand.typ": *

#show: om-doc.with(
  exam: "CUET UG",
  subject: "Mathematics",
  topic-title: "Vectors and Three-Dimensional Geometry",
  subtitle: "Vector Algebra, Products, Direction Cosines, 3D Lines & Shortest Distance · CUET UG Section B1 Unit IV",
)

= Syllabus & Exam Marks Share

In the NTA CUET (UG) Mathematics examination (Section B1, Unit IV), *Vectors and Three-Dimensional Geometry* constitutes one of the most scoring and computationally dense sections of the paper. Typically accounting for *6 to 8 questions* (30 to 40 marks out of 200), this unit assesses algebraic mastery of geometric entities in space. 

#table(
  columns: (1fr, 2.2fr, 1.4fr),
  stroke: 0.5pt + om-navy.lighten(70%),
  fill: (col, row) => if row == 0 { om-navy-soft } else if calc.odd(row) { om-blue-soft.lighten(60%) } else { white },
  table.header[*Sub-Topic*][*Official NTA Syllabus Coverage*][*High-Yield CUET Focus*],
  [*Vector Algebra & Components*], [Scalars, vectors, magnitude, direction cosines & ratios of vectors; unit, equal, zero, collinear & coplanar vectors; position vector, section formula.], [Section formula (internal & external), unit vector along angle bisector, collinearity checks.],
  [*Scalar (Dot) Product*], [Definition, geometric interpretation, properties, projection of a vector on another line/vector, work done, orthogonality condition.], [Orthogonal projection scalar/vector, Cauchy-Schwarz, angle between vectors.],
  [*Vector (Cross) Product*], [Definition, determinant formulation, unit normal vector, area of triangle and parallelogram, Lagrange's identity.], [Area of triangle/parallelogram from diagonals vs sides, Lagrange identity shortcuts.],
  [*Scalar Triple Product (STP)*], [Definition $[arrow(a) space arrow(b) space arrow(c)] = arrow(a) dot (arrow(b) times arrow(c))$, determinant evaluation, coplanarity of 3 vectors, volume of parallelepiped & tetrahedron.], [Volume of parallelepiped, condition of coplanarity with unknown parameter $lambda$.],
  [*Direction Cosines & Ratios*], [Direction angles $alpha, beta, gamma$, relation $l^2 + m^2 + n^2 = 1$, direction ratios $(a, b, c)$, DCs of line joining two points.], [Identity $sin^2 alpha + sin^2 beta + sin^2 gamma = 2$, converting non-standard line forms.],
  [*Equations of Lines in Space*], [Vector and Cartesian forms through a point with given direction, through two points; angle between two lines; collinearity of points.], [Standard form conversion $frac(2x-1, 4) = frac(1-y, 3)$, intersection of lines, foot of perpendicular.],
  [*Shortest Distance (SD)*], [Skew lines vs parallel lines; vector and Cartesian formulas for shortest distance; condition of intersection of two lines in space.], [Determinant formula for SD, verifying intersecting lines (SD = 0), distance between parallel lines.],
)

#info-box(title: "CUET Exam Alert — The Non-Standard Form Trap")[
  CUET test designers routinely disguise direction ratios by giving line equations where the coefficients of $x, y, z$ are not $+1$. For instance, in $frac(2x - 3, 4) = frac(5 - y, 2) = frac(3z + 1, 6)$, students who pick $(4, 2, 6)$ as direction ratios immediately score negative marks. You must normalize each numerator to have a $+1$ leading coefficient:
  $ frac(x - 3/2, 2) = frac(y - 5, -2) = frac(z - (-1/3), 2) quad ==> quad "Direction ratios are" (2, -2, 2) "or" (1, -1, 1). $
]


= Vector Algebra Fundamentals

== Definition, Magnitude & Basic Types

A *vector* is a directed line segment characterized by both magnitude (length) and spatial orientation (direction). If a point $A(x_1, y_1, z_1)$ is the initial point and $B(x_2, y_2, z_2)$ is the terminal point, the directed line segment $arrow(A B)$ represents a vector:
$ arrow(A B) = (x_2 - x_1) hat(i) + (y_2 - y_1) hat(j) + (z_2 - z_1) hat(k) $
Its *magnitude* (length or norm), denoted $|arrow(A B)|$, is the Euclidean distance:
$ |arrow(A B)| = sqrt((x_2 - x_1)^2 + (y_2 - y_1)^2 + (z_2 - z_1)^2) $

#def(title: "Classification of Vector Types")[
  - *Zero (Null) Vector ($arrow(0)$):* Magnitude is $0$; initial and terminal points coincide. Its direction is indeterminate (or arbitrary).
  - *Unit Vector ($hat(a)$):* A vector having unit magnitude ($|hat(a)| = 1$). For any non-zero vector $arrow(a)$, its unit vector is:
    $ hat(a) = frac(arrow(a), |arrow(a)|) $
  - *Collinear (Parallel) Vectors:* Vectors that act along the same straight line or parallel straight lines, regardless of magnitude or sense. Two vectors $arrow(a)$ and $arrow(b)$ are collinear if and only if there exists a scalar $lambda eq.not 0$ such that:
    $ arrow(b) = lambda arrow(a) quad <==> quad frac(b_1, a_1) = frac(b_2, a_2) = frac(b_3, a_3) = lambda $
  - *Co-initial Vectors:* Two or more vectors possessing the exact same initial starting point.
  - *Coplanar Vectors:* Three or more vectors whose line supports are parallel to the same plane.
  - *Equal Vectors:* Vectors possessing identical magnitude and identical direction, regardless of their position in space.
  - *Negative of a Vector ($-arrow(a)$):* Same magnitude as $arrow(a)$, but exactly opposite direction ($arrow(B A) = - arrow(A B)$).
]

== Position Vector and Section Formula

Let $O(0, 0, 0)$ be the fixed origin of reference in three-dimensional space. The *position vector* of any point $P(x, y, z)$ is:
$ arrow(r) = arrow(O P) = x hat(i) + y hat(j) + z hat(k) $
For two distinct points $A$ and $B$ with position vectors $arrow(a)$ and $arrow(b)$ respectively:

#worked-example("Computing Shortest Distance Between Two Skew Lines in 3D Space", [
  *Problem:* Find the shortest distance between the spatial skew lines:
  $ L_1: arrow(r) = (hat(i) + 2 hat(j) + hat(k)) + lambda (hat(i) - hat(j) + hat(k)) $
  $ L_2: arrow(r) = (2 hat(i) - hat(j) - hat(k)) + mu (2 hat(i) + hat(j) + 2 hat(k)) $
  
  *Step 1 (Extract Base Points and Direction Vectors):*
  - $arrow(a)_1 = hat(i) + 2 hat(j) + hat(k)$, $arrow(b)_1 = hat(i) - hat(j) + hat(k)$.
  - $arrow(a)_2 = 2 hat(i) - hat(j) - hat(k)$, $arrow(b)_2 = 2 hat(i) + hat(j) + 2 hat(k)$.
  - Displacement vector: $arrow(a)_2 - arrow(a)_1 = (2 - 1)hat(i) + (-1 - 2)hat(j) + (-1 - 1)hat(k) = hat(i) - 3 hat(j) - 2 hat(k)$.
  
  *Step 2 (Compute Cross Product $arrow(b)_1 times arrow(b)_2$):*
  $ arrow(b)_1 times arrow(b)_2 = mat(delim: "|", hat(i), hat(j), hat(k); 1, -1, 1; 2, 1, 2) = hat(i)(-2 - 1) - hat(j)(2 - 2) + hat(k)(1 - (-2)) = -3 hat(i) + 0 hat(j) + 3 hat(k) $
  - Magnitude: $|arrow(b)_1 times arrow(b)_2| = sqrt((-3)^2 + 0^2 + 3^2) = sqrt(9 + 9) = sqrt(18) = 3 sqrt(2)$.
  
  *Step 3 (Compute Scalar Dot Product):*
  $ (arrow(a)_2 - arrow(a)_1) dot (arrow(b)_1 times arrow(b)_2) = (1)(-3) + (-3)(0) + (-2)(3) = -3 + 0 - 6 = -9 $
  
  *Step 4 (Evaluate Shortest Distance):*
  $ d = frac(|(arrow(a)_2 - arrow(a)_1) dot (arrow(b)_1 times arrow(b)_2)|, |arrow(b)_1 times arrow(b)_2|) = frac(|-9|, 3 sqrt(2)) = frac(9, 3 sqrt(2)) = frac(3, sqrt(2)) = frac(3 sqrt(2), 2) "units" $
  
  *Conclusion:* The shortest distance between the two skew lines is strictly *$frac(3 sqrt(2), 2)$* (or $frac(3, sqrt(2))$) units.
])

#table(
  columns: (1.2fr, 2.8fr),
  stroke: 0.5pt + om-navy.lighten(70%),
  fill: (col, row) => if calc.odd(row) { om-blue-soft.lighten(60%) } else { white },
  [*Configuration*], [*Position Vector of Point $P$*],
  [*Internal Division* ($m : n$)], [$arrow(r) = frac(m arrow(b) + n arrow(a), m + n)$],
  [*External Division* ($m : n$)], [$arrow(r) = frac(m arrow(b) - n arrow(a), m - n) quad (m eq.not n)$],
  [*Mid-point* ($1 : 1$)], [$arrow(r) = frac(arrow(a) + arrow(b), 2)$],
  [*Centroid of Triangle $A B C$*], [$arrow(r)_G = frac(arrow(a) + arrow(b) + arrow(c), 3)$],
  [*Centroid of Tetrahedron $A B C D$*], [$arrow(r)_G = frac(arrow(a) + arrow(b) + arrow(c) + arrow(d), 4)$],
)

#note(title: "Internal Angle Bisector Vector Formula")[
  If $arrow(a)$ and $arrow(b)$ are two non-collinear co-initial vectors defining an angle $theta$, a vector directed along the *internal angle bisector* is given by:
  $ arrow(v)_("bisector") = lambda (hat(a) + hat(b)) = lambda (frac(arrow(a), |arrow(a)|) + frac(arrow(b), |arrow(b)|)) $
  Similarly, a vector directed along the *external angle bisector* is $arrow(v)_("ext") = mu (hat(a) - hat(b))$.
]


= Products of Vectors

== The Scalar (Dot) Product

The *scalar product* (or dot product) of two vectors $arrow(a)$ and $arrow(b)$ separated by an angle $theta$ ($0 <= theta <= pi$) is a scalar quantity defined by:
$ arrow(a) dot arrow(b) = |arrow(a)| |arrow(b)| cos theta $

#table(
  columns: (1.3fr, 2.7fr),
  stroke: 0.5pt + om-navy.lighten(70%),
  fill: (col, row) => if calc.odd(row) { om-navy-soft } else { white },
  [*Fundamental Property*], [*Mathematical Formulation & Interpretation*],
  [*Commutativity*], [$arrow(a) dot arrow(b) = arrow(b) dot arrow(a)$],
  [*Distributivity over Addition*], [$arrow(a) dot (arrow(b) + arrow(c)) = arrow(a) dot arrow(b) + arrow(a) dot arrow(c)$],
  [*Cartesian Component Form*], [$arrow(a) dot arrow(b) = a_1 b_1 + a_2 b_2 + a_3 b_3$ where $arrow(a) = a_1 hat(i) + a_2 hat(j) + a_3 hat(k)$],
  [*Self-Product (Magnitude Squared)*], [$arrow(a) dot arrow(a) = |arrow(a)|^2 ==> |arrow(a)| = sqrt(arrow(a) dot arrow(a))$],
  [*Orthogonality Criterion*], [$arrow(a) perp arrow(b) <==> arrow(a) dot arrow(b) = 0$ (for non-zero vectors)],
  [*Angle Between Two Vectors*], [$cos theta = frac(arrow(a) dot arrow(b), |arrow(a)| |arrow(b)|) = frac(a_1 b_1 + a_2 b_2 + a_3 b_3, sqrt(a_1^2 + a_2^2 + a_3^2) sqrt(b_1^2 + b_2^2 + b_3^2))$],
  [*Orthonormal Unit Vectors*], [$hat(i) dot hat(i) = hat(j) dot hat(j) = hat(k) dot hat(k) = 1$, and $hat(i) dot hat(j) = hat(j) dot hat(k) = hat(k) dot hat(i) = 0$],
)

=== Projections of Vectors

#table(
  columns: (1.5fr, 2.5fr),
  stroke: 0.5pt + om-navy.lighten(70%),
  fill: (col, row) => if calc.odd(row) { om-blue-soft.lighten(50%) } else { white },
  [*Projection Type*], [*Mathematical Formula*],
  [*Scalar Projection of $arrow(a)$ on $arrow(b)$*], [$p_s = arrow(a) dot hat(b) = frac(arrow(a) dot arrow(b), |arrow(b)|)$],
  [*Vector Projection of $arrow(a)$ on $arrow(b)$*], [$arrow(p)_v = (frac(arrow(a) dot arrow(b), |arrow(b)|)) hat(b) = (frac(arrow(a) dot arrow(b), |arrow(b)|^2)) arrow(b)$],
  [*Vector Component of $arrow(a) perp arrow(b)$*], [$arrow(a)_perp = arrow(a) - arrow(p)_v = arrow(a) - (frac(arrow(a) dot arrow(b), |arrow(b)|^2)) arrow(b)$],
)

#exception-box(title: "Classic CUET Traps in Dot Product Expansion")[
  1. *Scalar Projection Sign:* Scalar projection can be negative if $theta > 90^degree$. However, if asked for the "length of projection", take the absolute value $|arrow(a) dot hat(b)|$.
  2. *Dot Product Cannot be Cancelled:* If $arrow(a) dot arrow(b) = arrow(a) dot arrow(c)$, it does *NOT* imply $arrow(b) = arrow(c)$. It merely implies $arrow(a) dot (arrow(b) - arrow(c)) = 0$, meaning $arrow(a)$ is perpendicular to $(arrow(b) - arrow(c))$, or $arrow(a) = arrow(0)$, or $arrow(b) = arrow(c)$.
  3. *Expanding Modulus Sums:* Never write $|arrow(a) + arrow(b)|^2 = a^2 + b^2 + 2 a b$. Always expand via self-dot product:
     $ |arrow(a) + arrow(b)|^2 = (arrow(a) + arrow(b)) dot (arrow(a) + arrow(b)) = |arrow(a)|^2 + |arrow(b)|^2 + 2(arrow(a) dot arrow(b)) $
]

== The Vector (Cross) Product

The *vector product* (or cross product) of two vectors $arrow(a)$ and $arrow(b)$ is a vector quantity perpendicular to the plane containing both vectors:
$ arrow(a) times arrow(b) = (|arrow(a)| |arrow(b)| sin theta) hat(n) $
where $theta$ ($0 <= theta <= pi$) is the angle between them, and $hat(n)$ is a unit vector perpendicular to both $arrow(a)$ and $arrow(b)$ whose sense is governed by the *right-hand thumb rule*.

#table(
  columns: (1.3fr, 2.7fr),
  stroke: 0.5pt + om-navy.lighten(70%),
  fill: (col, row) => if calc.odd(row) { om-navy-soft } else { white },
  [*Property*], [*Mathematical Formula & Implication*],
  [*Anti-Commutativity*], [$arrow(b) times arrow(a) = -(arrow(a) times arrow(b))$],
  [*Collinearity Criterion*], [$arrow(a) times arrow(b) = arrow(0) <==> arrow(a) parallel arrow(b)$ (for non-zero vectors)],
  [*Self-Cross Product*], [$arrow(a) times arrow(a) = arrow(0)$],
  [*Orthonormal Basis Cycle*], [$hat(i) times hat(j) = hat(k)$, $hat(j) times hat(k) = hat(i)$, $hat(k) times hat(i) = hat(j)$; $hat(j) times hat(i) = -hat(k)$, etc.],
  [*Cartesian Determinant Form*], [$arrow(a) times arrow(b) = mat(delim: "|", hat(i), hat(j), hat(k); a_1, a_2, a_3; b_1, b_2, b_3) = (a_2 b_3 - a_3 b_2)hat(i) - (a_1 b_3 - a_3 b_1)hat(j) + (a_1 b_2 - a_2 b_1)hat(k)$],
  [*Unit Vector Perpendicular to Plane*], [$hat(n) = plus.minus frac(arrow(a) times arrow(b), |arrow(a) times arrow(b)|)$],
  [*Sine of Angle Between Vectors*], [$sin theta = frac(|arrow(a) times arrow(b)|, |arrow(a)| |arrow(b)|)$],
)

=== Geometrical Applications & Identities

#table(
  columns: (1.5fr, 2.5fr),
  stroke: 0.5pt + om-navy.lighten(70%),
  fill: (col, row) => if calc.odd(row) { om-blue-soft.lighten(50%) } else { white },
  [*Geometric Figure*], [*Area Formula*],
  [*Parallelogram (Adjacent sides $arrow(a), arrow(b)$)*], [$"Area" = |arrow(a) times arrow(b)|$],
  [*Parallelogram (Diagonals $arrow(d)_1, arrow(d)_2$)*], [$"Area" = frac(1, 2) |arrow(d)_1 times arrow(d)_2|$],
  [*Triangle (Adjacent sides $arrow(a), arrow(b)$)*], [$"Area" = frac(1, 2) |arrow(a) times arrow(b)|$],
  [*Triangle with Vertices $A(arrow(a)), B(arrow(b)), C(arrow(c))$*], [$"Area" = frac(1, 2) |arrow(a) times arrow(b) + arrow(b) times arrow(c) + arrow(c) times arrow(a)|$],
)

#info-box(title: "Lagrange's Identity — Supreme CUET Speed Tool")[
  For any two vectors $arrow(a)$ and $arrow(b)$:
  $ |arrow(a) times arrow(b)|^2 + (arrow(a) dot arrow(b))^2 = |arrow(a)|^2 |arrow(b)|^2 $
  In expanded form: $|arrow(a) times arrow(b)|^2 = |arrow(a)|^2 |arrow(b)|^2 - (arrow(a) dot arrow(b))^2 = mat(delim: "|", arrow(a) dot arrow(a), arrow(a) dot arrow(b); arrow(a) dot arrow(b), arrow(b) dot arrow(b))$. 
  
  *Direct Application:* If $|arrow(a)| = 5$, $|arrow(b)| = 13$, and $arrow(a) dot arrow(b) = 25$, calculate $|arrow(a) times arrow(b)|$ without finding $theta$:
  $ |arrow(a) times arrow(b)|^2 = (5^2)(13^2) - 25^2 = 25 times 169 - 625 = 4225 - 625 = 3600 ==> |arrow(a) times arrow(b)| = 60. $
]

#figure(
  placement: auto,
  image("assets/math_vectors_algebra.pdf", width: 100%),
  caption: [Vector Algebra, Dot vs Cross Products, Geometric Projections, and Lagrange's Identity],
)
#figure(
  placement: auto,
  image("assets/math_vectors_algebra_2.pdf", width: 100%),
  caption: [Vector Algebra, Dot vs Cross Products, Geometric Projections, and Lagrange's Identity (continued).],
)


== Scalar Triple Product (Box Product)

The *scalar triple product* (STP) of three vectors $arrow(a), arrow(b), arrow(c)$ is defined as the dot product of $arrow(a)$ with the cross product of $arrow(b)$ and $arrow(c)$:
$ [arrow(a) space arrow(b) space arrow(c)] = arrow(a) dot (arrow(b) times arrow(c)) $

=== Cartesian Determinant Representation
If $arrow(a) = a_1 hat(i) + a_2 hat(j) + a_3 hat(k)$, $arrow(b) = b_1 hat(i) + b_2 hat(j) + b_3 hat(k)$, and $arrow(c) = c_1 hat(i) + c_2 hat(j) + c_3 hat(k)$, then:
$ [arrow(a) space arrow(b) space arrow(c)] = mat(delim: "|", a_1, a_2, a_3; b_1, b_2, b_3; c_1, c_2, c_3) $

=== Essential Properties of STP
1. *Cyclic Permutations Preserve Value:*
   $ [arrow(a) space arrow(b) space arrow(c)] = [arrow(b) space arrow(c) space arrow(a)] = [arrow(c) space arrow(a) space arrow(b)] $
2. *Non-Cyclic Permutations Flip Sign:*
   $ [arrow(b) space arrow(a) space arrow(c)] = [arrow(a) space arrow(c) space arrow(b)] = [arrow(c) space arrow(b) space arrow(a)] = -[arrow(a) space arrow(b) space arrow(c)] $
3. *Interchange of Dot and Cross:* The positions of dot and cross can be interchanged without altering the result:
   $ arrow(a) dot (arrow(b) times arrow(c)) = (arrow(a) times arrow(b)) dot arrow(c) $
4. *Repeated Vectors Result in Zero:* If any two vectors in a scalar triple product are equal (or parallel), the value is zero:
   $ [arrow(a) space arrow(a) space arrow(b)] = 0, quad [arrow(a) space arrow(b) space arrow(b)] = 0 $
5. *Linearity:* $[arrow(a) + arrow(d) space arrow(b) space arrow(c)] = [arrow(a) space arrow(b) space arrow(c)] + [arrow(d) space arrow(b) space arrow(c)]$, and $[lambda arrow(a) space arrow(b) space arrow(c)] = lambda [arrow(a) space arrow(b) space arrow(c)]$.

#def(title: "Geometric Meaning & Coplanarity Criterion")[
  - *Volume of Parallelepiped:* The volume $V$ of a parallelepiped with coterminous edges represented by $arrow(a), arrow(b), arrow(c)$ is:
    $ V = |[arrow(a) space arrow(b) space arrow(c)]| $
  - *Volume of Tetrahedron:* The volume of a tetrahedron formed by coterminous edges $arrow(a), arrow(b), arrow(c)$ is:
    $ V_("tet") = frac(1, 6) |[arrow(a) space arrow(b) space arrow(c)]| $
  - *Condition for Coplanarity:* Three vectors $arrow(a), arrow(b), arrow(c)$ are *coplanar* if and only if their scalar triple product is zero:
    $ [arrow(a) space arrow(b) space arrow(c)] = 0 quad <==> quad mat(delim: "|", a_1, a_2, a_3; b_1, b_2, b_3; c_1, c_2, c_3) = 0 $
  - *Coplanarity of 4 Points:* Four points $A(arrow(a)), B(arrow(b)), C(arrow(c)), D(arrow(d))$ are coplanar if and only if the three vectors $arrow(A B), arrow(A C), arrow(A D)$ are coplanar:
    $ [arrow(A B) space arrow(A C) space arrow(A D)] = 0 $
]

#cheatsheet-box(title: "High-Frequency STP Identities for CUET")[
  - $[arrow(a) + arrow(b) space arrow(b) + arrow(c) space arrow(c) + arrow(a)] = 2 [arrow(a) space arrow(b) space arrow(c)]$
  - $[arrow(a) - arrow(b) space arrow(b) - arrow(c) space arrow(c) - arrow(a)] = 0$ (vectors are always coplanar)
  - $[arrow(a) times arrow(b) space arrow(b) times arrow(c) space arrow(c) times arrow(a)] = [arrow(a) space arrow(b) space arrow(c)]^2$
]


= Three-Dimensional Geometry

== Direction Angles, Direction Cosines (DCs) & Direction Ratios (DRs)

Let a directed line $L$ in 3D space make angles $alpha, beta, gamma$ with the positive directions of the $x, y, z$ axes respectively ($0 <= alpha, beta, gamma <= pi$). These angles are called *direction angles*.

#worked-example("Computing Shortest Distance Between Two Skew Lines in 3D Space", [
  *Problem:* Find the shortest distance between the spatial skew lines:
  $ L_1: arrow(r) = (hat(i) + 2 hat(j) + hat(k)) + lambda (hat(i) - hat(j) + hat(k)) $
  $ L_2: arrow(r) = (2 hat(i) - hat(j) - hat(k)) + mu (2 hat(i) + hat(j) + 2 hat(k)) $
  
  *Step 1 (Extract Base Points and Direction Vectors):*
  - $arrow(a)_1 = hat(i) + 2 hat(j) + hat(k)$, $arrow(b)_1 = hat(i) - hat(j) + hat(k)$.
  - $arrow(a)_2 = 2 hat(i) - hat(j) - hat(k)$, $arrow(b)_2 = 2 hat(i) + hat(j) + 2 hat(k)$.
  - Displacement vector: $arrow(a)_2 - arrow(a)_1 = (2 - 1)hat(i) + (-1 - 2)hat(j) + (-1 - 1)hat(k) = hat(i) - 3 hat(j) - 2 hat(k)$.
  
  *Step 2 (Compute Cross Product $arrow(b)_1 times arrow(b)_2$):*
  $ arrow(b)_1 times arrow(b)_2 = mat(delim: "|", hat(i), hat(j), hat(k); 1, -1, 1; 2, 1, 2) = hat(i)(-2 - 1) - hat(j)(2 - 2) + hat(k)(1 - (-2)) = -3 hat(i) + 0 hat(j) + 3 hat(k) $
  - Magnitude: $|arrow(b)_1 times arrow(b)_2| = sqrt((-3)^2 + 0^2 + 3^2) = sqrt(9 + 9) = sqrt(18) = 3 sqrt(2)$.
  
  *Step 3 (Compute Scalar Dot Product):*
  $ (arrow(a)_2 - arrow(a)_1) dot (arrow(b)_1 times arrow(b)_2) = (1)(-3) + (-3)(0) + (-2)(3) = -3 + 0 - 6 = -9 $
  
  *Step 4 (Evaluate Shortest Distance):*
  $ d = frac(|(arrow(a)_2 - arrow(a)_1) dot (arrow(b)_1 times arrow(b)_2)|, |arrow(b)_1 times arrow(b)_2|) = frac(|-9|, 3 sqrt(2)) = frac(9, 3 sqrt(2)) = frac(3, sqrt(2)) = frac(3 sqrt(2), 2) "units" $
  
  *Conclusion:* The shortest distance between the two skew lines is strictly *$frac(3 sqrt(2), 2)$* (or $frac(3, sqrt(2))$) units.
])

#table(
  columns: (1.2fr, 2.8fr),
  stroke: 0.5pt + om-navy.lighten(70%),
  fill: (col, row) => if calc.odd(row) { om-blue-soft.lighten(60%) } else { white },
  [*Concept*], [*Definition, Notation & Governing Identities*],
  [*Direction Cosines (DCs)*], [The cosines of direction angles: $l = cos alpha, quad m = cos beta, quad n = cos gamma$.],
  [*Fundamental DC Identity*], [$l^2 + m^2 + n^2 = cos^2 alpha + cos^2 beta + cos^2 gamma = 1$.],
  [*Sine Squared Identity*], [$sin^2 alpha + sin^2 beta + sin^2 gamma = (1 - cos^2 alpha) + (1 - cos^2 beta) + (1 - cos^2 gamma) = 3 - 1 = 2$.],
  [*Direction Ratios (DRs)*], [Any three real numbers $a, b, c$ proportional to the direction cosines $l, m, n$:
  $frac(l, a) = frac(m, b) = frac(n, c) = plus.minus frac(1, sqrt(a^2 + b^2 + c^2))$.],
  [*Converting DRs to DCs*], [$l = frac(a, plus.minus sqrt(a^2 + b^2 + c^2)), quad m = frac(b, plus.minus sqrt(a^2 + b^2 + c^2)), quad n = frac(c, plus.minus sqrt(a^2 + b^2 + c^2))$.],
  [*DCs of Coordinate Axes*], [$x$-axis: $(1, 0, 0)$; $y$-axis: $(0, 1, 0)$; $z$-axis: $(0, 0, 1)$.],
  [*DRs & DCs of Segment $P_1 P_2$*], [For $P_1(x_1, y_1, z_1)$ and $P_2(x_2, y_2, z_2)$: 
  DRs are $(x_2 - x_1, y_2 - y_1, z_2 - z_1)$; 
  DCs are $frac(x_2 - x_1, |P_1 P_2|), frac(y_2 - y_1, |P_1 P_2|), frac(z_2 - z_1, |P_1 P_2|)$ where $|P_1 P_2| = sqrt(sum (x_2 - x_1)^2)$.],
)

#exception-box(title: "Crucial Conceptual Difference: DCs vs DRs")[
  - *Uniqueness:* Direction cosines of a line are unique up to a global sign ($plus.minus l, plus.minus m, plus.minus n$). Direction ratios are *infinitely many* (any non-zero scalar multiple is valid).
  - *Sum of Squares:* For DCs, $l^2 + m^2 + n^2$ is *strictly equal to $1$*. For DRs, $a^2 + b^2 + c^2$ can be any positive real number!
  - *Angle with axes:* If a line makes equal angles with coordinate axes, $cos^2 alpha + cos^2 alpha + cos^2 alpha = 1 ==> 3 cos^2 alpha = 1 ==> cos alpha = plus.minus 1/sqrt(3)$. The DCs are $(plus.minus 1/sqrt(3), plus.minus 1/sqrt(3), plus.minus 1/sqrt(3))$.
]


== Equations of Lines in Space

A straight line in three-dimensional space is uniquely determined if:
1. It passes through a given point and has a given direction vector, OR
2. It passes through two specified distinct points.

#table(
  columns: (1.2fr, 1.4fr, 1.4fr),
  stroke: 0.5pt + om-navy.lighten(70%),
  fill: (col, row) => if row == 0 { om-navy-soft } else if calc.odd(row) { om-blue-soft.lighten(60%) } else { white },
  table.header[*Configuration*][*Vector Formulation*][*Cartesian Formulation*],
  [*Point $A(arrow(a))$ & Parallel to $arrow(b)$*], [
    $arrow(r) = arrow(a) + lambda arrow(b)$ \
    where $arrow(b) = a hat(i) + b hat(j) + c hat(k)$
  ], [
    $frac(x - x_1, a) = frac(y - y_1, b) = frac(z - z_1, c) = lambda$ \
    $P(x_1 + a lambda, y_1 + b lambda, z_1 + c lambda)$
  ],
  [*Two Points $A(arrow(a))$ and $B(arrow(b))$*], [
    $arrow(r) = arrow(a) + lambda (arrow(b) - arrow(a))$
  ], [
    $frac(x - x_1, x_2 - x_1) = frac(y - y_1, y_2 - y_1) = frac(z - z_1, z_2 - z_1) = lambda$
  ],
)

=== Angle Between Two Lines
Let line $L_1$ have direction vector $arrow(b)_1 = a_1 hat(i) + b_1 hat(j) + c_1 hat(k)$ and line $L_2$ have direction vector $arrow(b)_2 = a_2 hat(i) + b_2 hat(j) + c_2 hat(k)$:
$ cos theta = frac(|arrow(b)_1 dot arrow(b)_2|, |arrow(b)_1| |arrow(b)_2|) = frac(|a_1 a_2 + b_1 b_2 + c_1 c_2|, sqrt(a_1^2 + b_1^2 + c_1^2) sqrt(a_2^2 + b_2^2 + c_2^2)) $
- *Perpendicular Lines ($theta = 90^degree$):*
  $ arrow(b)_1 dot arrow(b)_2 = 0 quad <==> quad a_1 a_2 + b_1 b_2 + c_1 c_2 = 0 quad "(or" l_1 l_2 + m_1 m_2 + n_1 n_2 = 0")" $
- *Parallel Lines ($theta = 0^degree$ or $180^degree$):*
  $ arrow(b)_1 times arrow(b)_2 = arrow(0) quad <==> quad frac(a_1, a_2) = frac(b_1, b_2) = frac(c_1, c_2) $

#figure(
  placement: auto,
  image("assets/math_3d_lines_geometry.pdf", width: 100%),
  caption: [3D Lines Architecture, Direction Angles, Skew Lines Shortest Distance vs Parallel Lines],
)
#figure(
  placement: auto,
  image("assets/math_3d_lines_geometry_2.pdf", width: 100%),
  caption: [3D Lines Architecture, Direction Angles, Skew Lines Shortest Distance vs Parallel Lines (continued).],
)


= Shortest Distance Between Lines

In three-dimensional space, two lines can be:
1. *Intersecting:* They lie in the same plane and meet at a single point ($d = 0$).
2. *Parallel:* They lie in the same plane and never meet (distance is constant everywhere).
3. *Skew Lines:* Non-intersecting and non-parallel lines that lie in different, non-parallel planes.

== Shortest Distance Between Skew Lines

Let two skew lines be given by:
$ L_1: arrow(r) = arrow(a)_1 + lambda arrow(b)_1 quad "and" quad L_2: arrow(r) = arrow(a)_2 + mu arrow(b)_2 $
The vector $arrow(b)_1 times arrow(b)_2$ is perpendicular to both lines, representing the direction of the common perpendicular. The shortest distance $d$ is the projection of $(arrow(a)_2 - arrow(a)_1)$ along this common perpendicular unit normal:

#def(title: "Shortest Distance Formulas for Skew Lines")[
  *Vector Formula:*
  $ d = frac(|(arrow(a)_2 - arrow(a)_1) dot (arrow(b)_1 times arrow(b)_2)|, |arrow(b)_1 times arrow(b)_2|) $
  
  *Cartesian Form:* If $L_1: frac(x - x_1, a_1) = frac(y - y_1, b_1) = frac(z - z_1, c_1)$ and $L_2: frac(x - x_2, a_2) = frac(y - y_2, b_2) = frac(z - z_2, c_2)$:
  $ d = frac(mat(delim: "|", x_2 - x_1, y_2 - y_1, z_2 - z_1; a_1, b_1, c_1; a_2, b_2, c_2), sqrt((b_1 c_2 - b_2 c_1)^2 + (c_1 a_2 - c_2 a_1)^2 + (a_1 b_2 - a_2 b_1)^2)) $
]

#note(title: "Criterion for Intersecting (Coplanar) Lines")[
  Two lines $L_1$ and $L_2$ intersect if and only if the shortest distance between them is zero ($d = 0$):
  $ (arrow(a)_2 - arrow(a)_1) dot (arrow(b)_1 times arrow(b)_2) = 0 quad <==> quad mat(delim: "|", x_2 - x_1, y_2 - y_1, z_2 - z_1; a_1, b_1, c_1; a_2, b_2, c_2) = 0 $
]

== Shortest Distance Between Parallel Lines

If two lines $L_1$ and $L_2$ are parallel, their direction vectors are identical or scalar multiples ($arrow(b)_1 = arrow(b)$ and $arrow(b)_2 = arrow(b)$):
$ L_1: arrow(r) = arrow(a)_1 + lambda arrow(b) quad "and" quad L_2: arrow(r) = arrow(a)_2 + mu arrow(b) $
Here, the common perpendicular cannot be obtained from $arrow(b) times arrow(b) = arrow(0)$. Instead, taking the cross product of $(arrow(a)_2 - arrow(a)_1)$ with $arrow(b)$:
$ d = frac(|(arrow(a)_2 - arrow(a)_1) times arrow(b)|, |arrow(b)|) $

#exception-box(title: "Critical Distinction: Skew vs Parallel Distance Formulas")[
  - *Numerator for Skew Lines:* A scalar triple product (dot product with cross product), resulting in an absolute scalar: $|(arrow(a)_2 - arrow(a)_1) dot (arrow(b)_1 times arrow(b)_2)|$.
  - *Numerator for Parallel Lines:* A single vector cross product, followed by finding the magnitude: $|(arrow(a)_2 - arrow(a)_1) times arrow(b)|$.
  - *Mistake:* Using the skew formula on parallel lines gives $0 / 0$ (indeterminate form) because $arrow(b) times arrow(b) = arrow(0)$. Always check if direction ratios are proportional first!
]


= Planes in Space (Syllabus Connections)

Although planes have received varied emphasis in revised boards, CUET retains core conceptual questions involving planes, line-plane intersections, and normal vectors.

#table(
  columns: (1.3fr, 2.7fr),
  stroke: 0.5pt + om-navy.lighten(70%),
  fill: (col, row) => if calc.odd(row) { om-blue-soft.lighten(60%) } else { white },
  [*Plane Equation Form*], [*Vector & Cartesian Form*],
  [*Normal Form*], [$arrow(r) dot hat(n) = d$ where $hat(n)$ is unit normal from origin, and $d$ is perpendicular distance from origin. Cartesian: $l x + m y + n z = d$.],
  [*Through Point $A(arrow(a))$ with Normal $arrow(n)$*], [$(arrow(r) - arrow(a)) dot arrow(n) = 0$. Cartesian: $a(x - x_1) + b(y - y_1) + c(z - z_1) = 0$.],
  [*General First Degree Equation*], [$A x + B y + C z + D = 0$ where $(A, B, C)$ are direction ratios of the normal to the plane.],
  [*Intercept Form*], [$frac(x, a) + frac(y, b) + frac(z, c) = 1$ where $a, b, c$ are non-zero intercepts on $x, y, z$ axes.],
  [*Perpendicular Distance from Point*], [From $P(x_1, y_1, z_1)$ to $A x + B y + C z + D = 0$: $d = frac(|A x_1 + B y_1 + C z_1 + D|, sqrt(A^2 + B^2 + C^2))$.],
  [*Angle Between Line & Plane*], [Angle $theta$ between line $arrow(r) = arrow(a) + lambda arrow(b)$ and plane $arrow(r) dot arrow(n) = d$:
  $sin theta = frac(|arrow(b) dot arrow(n)|, |arrow(b)| |arrow(n)|)$. (Note sine function because $arrow(n) perp$ plane).],
  [*Parallelism & Perpendicularity*], [Line is parallel to plane if $arrow(b) dot arrow(n) = 0$. Line is perpendicular to plane if $arrow(b) parallel arrow(n)$ ($frac(a, A) = frac(b, B) = frac(c, C)$).],
)

#figure(
  placement: auto,
  image("assets/math_vectors_3d_mindmap.pdf", width: 100%),
  caption: [Vectors and 3D Geometry Complete Structural Synthesis Mindmap],
)

#v(4pt)
#exam-pointer(title: "Master Vectors and 3D Geometry Architecture")[
  The synthesis architecture above consolidates the geometric and vector structures of Unit IV:
  - *Vector Products & Dualities:* Dot product measures collinear projection ($arrow(a) dot arrow(b) = 0 <==> arrow(a) perp arrow(b)$); Cross product generates an orthogonal vector ($arrow(a) times arrow(b) = arrow(0) <==> arrow(a) parallel arrow(b)$). Lagrange's identity connects their magnitudes: $|arrow(a) times arrow(b)|^2 + (arrow(a) dot arrow(b))^2 = |arrow(a)|^2 |arrow(b)|^2$.
  - *Scalar Triple Product & Coplanarity:* The box product $[arrow(a) space arrow(b) space arrow(c)]$ represents the signed volume of the parallelepiped spanned by the vectors. Coplanarity of three vectors is equivalent to $[arrow(a) space arrow(b) space arrow(c)] = 0$.
  - *Direction Cosines & Direction Ratios:* Normalized direction cosines satisfy $l^2 + m^2 + n^2 = 1$ and $sin^2 alpha + sin^2 beta + sin^2 gamma = 2$. Direction ratios $(a, b, c)$ must be extracted with strictly positive unit coefficients in numerators ($x - x_1$, $y - y_1$, $z - z_1$).
  - *Lines and Distance Invariants:* Skew lines are non-parallel non-intersecting spatial lines. Their shortest distance $d = |(arrow(a)_2 - arrow(a)_1) dot (arrow(b)_1 times arrow(b)_2)| / |arrow(b)_1 times arrow(b)_2|$ collapses to zero if and only if the lines intersect (coplanar).
]


= High-Yield Formula Cheatsheet & The Seven Fatal Traps

#cheatsheet-box(title: "Master Formula Cheatsheet — Vectors & 3D Geometry")[
  *Vector Algebra:*
  - Unit vector: $hat(a) = frac(arrow(a), |arrow(a)|)$; Section formula: $arrow(r) = frac(m arrow(b) plus.minus n arrow(a), m plus.minus n)$
  - Scalar product: $arrow(a) dot arrow(b) = |arrow(a)| |arrow(b)| cos theta = a_1 b_1 + a_2 b_2 + a_3 b_3$; Projection: $p_s = frac(arrow(a) dot arrow(b), |arrow(b)|)$
  - Vector product: $arrow(a) times arrow(b) = mat(delim: "|", hat(i), hat(j), hat(k); a_1, a_2, a_3; b_1, b_2, b_3)$; Lagrange: $|arrow(a) times arrow(b)|^2 + (arrow(a) dot arrow(b))^2 = |arrow(a)|^2 |arrow(b)|^2$
  - Parallelogram area: $|arrow(a) times arrow(b)|$ (sides), $frac(1, 2) |arrow(d)_1 times arrow(d)_2|$ (diagonals); Triangle: $frac(1, 2) |arrow(a) times arrow(b)|$
  - Scalar triple product: $[arrow(a) space arrow(b) space arrow(c)] = mat(delim: "|", a_1, a_2, a_3; b_1, b_2, b_3; c_1, c_2, c_3)$; Volume: $|[arrow(a) space arrow(b) space arrow(c)]|$; Coplanarity: $[arrow(a) space arrow(b) space arrow(c)] = 0$

  *Three-Dimensional Geometry:*
  - DCs & DRs: $l^2 + m^2 + n^2 = 1$, $sin^2 alpha + sin^2 beta + sin^2 gamma = 2$; Conversion: $l = frac(a, sqrt(a^2 + b^2 + c^2))$
  - Line equation: $arrow(r) = arrow(a) + lambda arrow(b) <==> frac(x - x_1, a) = frac(y - y_1, b) = frac(z - z_1, c)$
  - Line through two points: $frac(x - x_1, x_2 - x_1) = frac(y - y_1, y_2 - y_1) = frac(z - z_1, z_2 - z_1)$
  - Angle between lines: $cos theta = frac(|a_1 a_2 + b_1 b_2 + c_1 c_2|, sqrt(sum a_1^2) sqrt(sum a_2^2))$; Perpendicular: $sum a_1 a_2 = 0$
  - Skew lines shortest distance: $d = frac(|(arrow(a)_2 - arrow(a)_1) dot (arrow(b)_1 times arrow(b)_2)|, |arrow(b)_1 times arrow(b)_2|)$; Parallel lines: $d = frac(|(arrow(a)_2 - arrow(a)_1) times arrow(b)|, |arrow(b)|)$
  - Point distance from plane: $d = frac(|A x_1 + B y_1 + C z_1 + D|, sqrt(A^2 + B^2 + C^2))$; Line-Plane angle: $sin theta = frac(|arrow(b) dot arrow(n)|, |arrow(b)| |arrow(n)|)$
]

#v(2pt)

#exception-box(title: "The Seven Fatal CUET Traps in Vectors & 3D Geometry")[
  1. *Direction Ratios Extraction Trap:* Assuming denominators are DRs without verifying numerator coefficients: $frac(1 - x, 2) ==> a = 2$ is FALSE. Rewrite as $frac(x - 1, -2)$, making $a = -2$. Numerators must strictly have $+1$ coefficient!
  2. *Angle Between Line & Plane Inversion:* Using $cos theta$ instead of $sin theta$. Since the plane's normal vector $arrow(n)$ is perpendicular to the plane surface, the angle $theta$ between line $arrow(b)$ and the plane satisfies $sin theta = frac(|arrow(b) dot arrow(n)|, |arrow(b)| |arrow(n)|)$!
  3. *Parallelogram Area from Diagonals:* Multiplying diagonal cross product directly: $|arrow(d)_1 times arrow(d)_2|$. Area from diagonals requires a factor of one-half: $"Area" = frac(1, 2) |arrow(d)_1 times arrow(d)_2|$!
  4. *Collinearity vs Coplanarity Tool Mismatch:* Using cross product for 3 vectors. Collinearity of 2 vectors is $arrow(a) times arrow(b) = arrow(0)$. Coplanarity of 3 vectors is $[arrow(a) space arrow(b) space arrow(c)] = 0$ (Scalar Triple Product)!
  5. *Shortest Distance Denominator Omission:* Evaluating $(arrow(a)_2 - arrow(a)_1) dot (arrow(b)_1 times arrow(b)_2)$ but omitting the denominator magnitude $|arrow(b)_1 times arrow(b)_2|$. Distance must be a scalar length!
  6. *Direction Cosines Squares Invariant:* Claiming $a^2 + b^2 + c^2 = 1$ for arbitrary direction ratios. Only normalized direction cosines satisfy $l^2 + m^2 + n^2 = 1$. DRs satisfy $a^2 + b^2 + c^2 = lambda^2 != 1$ in general.
  7. *Expanding Modulus Sums Trap:* Writing $|arrow(a) + arrow(b)|^2 = |arrow(a)|^2 + |arrow(b)|^2$. The correct vector identity includes the dot product cross-term: $|arrow(a) + arrow(b)|^2 = |arrow(a)|^2 + |arrow(b)|^2 + 2(arrow(a) dot arrow(b))$!
]


= Practice Questions — Part 1 (Q1 to Q5)

#mcq(1, [If $arrow(a)$ and $arrow(b)$ are two unit vectors such that $|arrow(a) + arrow(b)| = sqrt(3)$, then the value of $(2 arrow(a) - 3 arrow(b)) dot (arrow(a) - arrow(b))$ is:], (
  [$3/2$],
  [$5/2$],
  [$7/2$],
  [$9/2$],
))
#solution(1, [Given $|arrow(a)| = 1$, $|arrow(b)| = 1$, and $|arrow(a) + arrow(b)| = sqrt(3)$. Squaring both sides: $|arrow(a) + arrow(b)|^2 = 1 + 1 + 2(arrow(a) dot arrow(b)) = 3 ==> arrow(a) dot arrow(b) = 1/2$. Now expand: $(2 arrow(a) - 3 arrow(b)) dot (arrow(a) - arrow(b)) = 2 |arrow(a)|^2 - 5(arrow(a) dot arrow(b)) + 3 |arrow(b)|^2 = 2(1) - 5(1/2) + 3(1) = 5 - 2.5 = 5/2$.], answer: [B])

#mcq(2, [If $|arrow(a)| = 4, |arrow(b)| = 2$ and the angle between $arrow(a)$ and $arrow(b)$ is $pi/6$, then the value of $|arrow(a) times arrow(b)|^2$ is:], (
  [$16$],
  [$48$],
  [$64$],
  [$12$],
))
#solution(2, [By definition, $|arrow(a) times arrow(b)| = |arrow(a)| |arrow(b)| sin theta = 4 times 2 times sin(pi/6) = 8 times (1/2) = 4$. Squaring gives $|arrow(a) times arrow(b)|^2 = 4^2 = 16$. Alternatively, by Lagrange's Identity: $|arrow(a) times arrow(b)|^2 = |arrow(a)|^2 |arrow(b)|^2 - (arrow(a) dot arrow(b))^2 = 16 times 4 - (4 times 2 times cos(pi/6))^2 = 64 - 48 = 16$.], answer: [A])

#mcq(3, [The area of a parallelogram whose diagonals are determined by the vectors $arrow(d)_1 = 3 hat(i) + hat(j) - 2 hat(k)$ and $arrow(d)_2 = hat(i) - 3 hat(j) + 4 hat(k)$ is:], (
  [$5 sqrt(3)$ sq units],
  [$10 sqrt(3)$ sq units],
  [$5 sqrt(6)$ sq units],
  [$20$ sq units],
))
#solution(3, [For diagonals $arrow(d)_1$ and $arrow(d)_2$, $"Area" = frac(1, 2) |arrow(d)_1 times arrow(d)_2|$. Evaluating cross product: $arrow(d)_1 times arrow(d)_2 = mat(delim: "|", hat(i), hat(j), hat(k); 3, 1, -2; 1, -3, 4) = -2 hat(i) - 14 hat(j) - 10 hat(k)$. Magnitude: $|arrow(d)_1 times arrow(d)_2| = sqrt((-2)^2 + (-14)^2 + (-10)^2) = sqrt(4 + 196 + 100) = sqrt(300) = 10 sqrt(3)$. Thus, $"Area" = frac(1, 2) (10 sqrt(3)) = 5 sqrt(3)$ sq units.], answer: [A])

#mcq(4, [If the vectors $arrow(a) = 2 hat(i) - hat(j) + hat(k)$, $arrow(b) = hat(i) + 2 hat(j) - 3 hat(k)$ and $arrow(c) = 3 hat(i) + lambda hat(j) + 5 hat(k)$ are coplanar, then the value of $lambda$ is:], (
  [$-4$],
  [$-2$],
  [$4$],
  [$2$],
))
#solution(4, [Three vectors are coplanar if and only if their scalar triple product is zero: $[arrow(a) space arrow(b) space arrow(c)] = 0$. Expanding determinant: $mat(delim: "|", 2, -1, 1; 1, 2, -3; 3, lambda, 5) = 2(10 + 3 lambda) + 1(5 + 9) + 1(lambda - 6) = 20 + 6 lambda + 14 + lambda - 6 = 7 lambda + 28 = 0 ==> lambda = -4$.], answer: [A])

#mcq(5, [The direction cosines of a line making equal angles with the positive coordinate axes are:], (
  [$(1, 1, 1)$],
  [$(1/sqrt(3), 1/sqrt(3), 1/sqrt(3))$],
  [$(1/3, 1/3, 1/3)$],
  [$(1/2, 1/2, 1/2)$],
))
#solution(5, [Let direction angles be $alpha = beta = gamma$. From $cos^2 alpha + cos^2 beta + cos^2 gamma = 1$, we have $3 cos^2 alpha = 1 ==> cos alpha = 1/sqrt(3)$. Hence direction cosines along positive axes are $(1/sqrt(3), 1/sqrt(3), 1/sqrt(3))$. (Note: $(1, 1, 1)$ are direction ratios, not direction cosines).], answer: [B])


= Practice Questions — Part 2 (Q6 to Q10)

#mcq(6, [The direction ratios of the line $frac(2x - 1, 4) = frac(3 - y, 2) = frac(2z + 1, 6)$ are:], (
  [$(4, 2, 6)$],
  [$(2, -2, 3)$],
  [$(2, 2, 3)$],
  [$(4, -2, 6)$],
))
#solution(6, [Convert to standard symmetric Cartesian form where coefficients of $x, y, z$ are $+1$: $frac(2(x - 1/2), 4) = frac(-(y - 3), 2) = frac(2(z + 1/2), 6) ==> frac(x - 1/2, 2) = frac(y - 3, -2) = frac(z - (-1/2), 3)$. The denominators give direction ratios $(2, -2, 3)$.], answer: [B])

#mcq(7, [The projection of the vector $arrow(a) = 2 hat(i) + 3 hat(j) + 2 hat(k)$ on the vector $arrow(b) = hat(i) + 2 hat(j) + hat(k)$ is:], (
  [$5/3$],
  [$5/sqrt(6)$],
  [$10/sqrt(6)$],
  [$sqrt(6)$],
))
#solution(7, [The projection of $arrow(a)$ on $arrow(b)$ is $p = frac(arrow(a) dot arrow(b), |arrow(b)|)$. We calculate $arrow(a) dot arrow(b) = (2)(1) + (3)(2) + (2)(1) = 2 + 6 + 2 = 10$, and $|arrow(b)| = sqrt(1^2 + 2^2 + 1^2) = sqrt(6)$. Hence $p = frac(10, sqrt(6))$.], answer: [C])

#mcq(8, [The angle between the lines $frac(x - 2, 2) = frac(y - 1, 5) = frac(z + 3, -3)$ and $frac(x + 2, 1) = frac(y - 4, 2) = frac(z - 5, 4)$ is:], (
  [$pi/2$],
  [$pi/3$],
  [$pi/4$],
  [$pi/6$],
))
#solution(8, [The direction ratios are $arrow(b)_1 = (2, 5, -3)$ and $arrow(b)_2 = (1, 2, 4)$. Evaluating their dot product: $a_1 a_2 + b_1 b_2 + c_1 c_2 = (2)(1) + (5)(2) + (-3)(4) = 2 + 10 - 12 = 0$. Since the dot product is zero, the lines are mutually perpendicular, so $theta = pi/2$.], answer: [A])

#mcq(9, [The shortest distance between the lines $arrow(r) = (hat(i) + 2 hat(j) + hat(k)) + lambda (hat(i) - hat(j) + hat(k))$ and $arrow(r) = (2 hat(i) - hat(j) - hat(k)) + mu (2 hat(i) + hat(j) + 2 hat(k))$ is:], (
  [$3/sqrt(2)$ units],
  [$3 sqrt(2)$ units],
  [$9 / sqrt(2)$ units],
  [$0$ units],
))
#solution(9, [Here $arrow(a)_1 = hat(i) + 2 hat(j) + hat(k)$ and $arrow(a)_2 = 2 hat(i) - hat(j) - hat(k)$, so $arrow(a)_2 - arrow(a)_1 = hat(i) - 3 hat(j) - 2 hat(k)$. Direction cross product: $arrow(b)_1 times arrow(b)_2 = mat(delim: "|", hat(i), hat(j), hat(k); 1, -1, 1; 2, 1, 2) = -3 hat(i) + 0 hat(j) + 3 hat(k)$, with magnitude $|arrow(b)_1 times arrow(b)_2| = 3 sqrt(2)$. Numerator: $|(arrow(a)_2 - arrow(a)_1) dot (arrow(b)_1 times arrow(b)_2)| = |(1)(-3) + (-3)(0) + (-2)(3)| = |-9| = 9$. Shortest distance $d = frac(9, 3 sqrt(2)) = frac(3, sqrt(2))$ units.], answer: [A])

#mcq(10, [The value of $[arrow(a) - arrow(b) space arrow(b) - arrow(c) space arrow(c) - arrow(a)]$ for any three arbitrary vectors $arrow(a), arrow(b), arrow(c)$ is:], (
  [$[arrow(a) space arrow(b) space arrow(c)]$],
  [$2 [arrow(a) space arrow(b) space arrow(c)]$],
  [$0$],
  [$- [arrow(a) space arrow(b) space arrow(c)]$],
))
#solution(10, [Notice that the sum of the three vectors is $(arrow(a) - arrow(b)) + (arrow(b) - arrow(c)) + (arrow(c) - arrow(a)) = arrow(0)$. Since one vector can be expressed as a linear combination of the other two, the three vectors are linearly dependent and coplanar. The scalar triple product of any coplanar vectors is identically $0$.], answer: [C])


= Practice Questions — Part 3 (Q11 to Q15)

#mcq(11, [If a line makes angles $alpha, beta, gamma$ with the coordinate axes, then the value of $sin^2 alpha + sin^2 beta + sin^2 gamma$ is:], (
  [$1$],
  [$2$],
  [$3$],
  [$0$],
))
#solution(11, [Direction cosines satisfy $cos^2 alpha + cos^2 beta + cos^2 gamma = 1$. Substituting $sin^2 theta = 1 - cos^2 theta$: $sin^2 alpha + sin^2 beta + sin^2 gamma = (1 - cos^2 alpha) + (1 - cos^2 beta) + (1 - cos^2 gamma) = 3 - (cos^2 alpha + cos^2 beta + cos^2 gamma) = 3 - 1 = 2$.], answer: [B])

#mcq(12, [The shortest distance between the parallel lines $arrow(r) = (hat(i) + 2 hat(j) - 4 hat(k)) + lambda (2 hat(i) + 3 hat(j) + 6 hat(k))$ and $arrow(r) = (3 hat(i) + 3 hat(j) - 5 hat(k)) + mu (2 hat(i) + 3 hat(j) + 6 hat(k))$ is:], (
  [$sqrt(293) / 7$],
  [$sqrt(293) / 49$],
  [$1/7$],
  [$sqrt(14) / 7$],
))
#solution(12, [Here $arrow(a)_2 - arrow(a)_1 = 2 hat(i) + hat(j) - hat(k)$ and common vector $arrow(b) = 2 hat(i) + 3 hat(j) + 6 hat(k)$. Cross product: $(arrow(a)_2 - arrow(a)_1) times arrow(b) = mat(delim: "|", hat(i), hat(j), hat(k); 2, 1, -1; 2, 3, 6) = 9 hat(i) - 14 hat(j) + 4 hat(k)$. Magnitude: $sqrt(9^2 + (-14)^2 + 4^2) = sqrt(81 + 196 + 16) = sqrt(293)$. Since $|arrow(b)| = sqrt(4 + 9 + 36) = 7$, shortest distance $d = frac(sqrt(293), 7)$.], answer: [A])

#mcq(13, [If $|arrow(a)| = 3, |arrow(b)| = 4, |arrow(c)| = 5$ and each vector is perpendicular to the sum of the other two vectors, then $|arrow(a) + arrow(b) + arrow(c)|$ is equal to:], (
  [$5 sqrt(2)$],
  [$10$],
  [$5$],
  [$2 sqrt(5)$],
))
#solution(13, [Perpendicularity implies $arrow(a) dot (arrow(b) + arrow(c)) = 0$, $arrow(b) dot (arrow(c) + arrow(a)) = 0$, and $arrow(c) dot (arrow(a) + arrow(b)) = 0$. Adding gives $2(arrow(a) dot arrow(b) + arrow(b) dot arrow(c) + arrow(c) dot arrow(a)) = 0$. Expanding: $|arrow(a) + arrow(b) + arrow(c)|^2 = |arrow(a)|^2 + |arrow(b)|^2 + |arrow(c)|^2 + 2(sum arrow(a) dot arrow(b)) = 3^2 + 4^2 + 5^2 + 0 = 9 + 16 + 25 = 50$. Hence $|arrow(a) + arrow(b) + arrow(c)| = sqrt(50) = 5 sqrt(2)$.], answer: [A])

#mcq(14, [The perpendicular distance of the point $P(2, 3, -5)$ from the plane $arrow(r) dot (hat(i) + 2 hat(j) - 2 hat(k)) = 9$ is:], (
  [$3$ units],
  [$6$ units],
  [$9$ units],
  [$18$ units],
))
#solution(14, [The Cartesian equation of the plane is $x + 2y - 2z - 9 = 0$. Using perpendicular distance formula: $d = frac(|A x_1 + B y_1 + C z_1 + D|, sqrt(A^2 + B^2 + C^2)) = frac(|(1)(2) + (2)(3) - 2(-5) - 9|, sqrt(1^2 + 2^2 + (-2)^2)) = frac(|2 + 6 + 10 - 9|, sqrt(9)) = frac(9, 3) = 3$ units.], answer: [A])

#mcq(15, [If $hat(a)$ and $hat(b)$ are unit vectors and $theta$ is the angle between them, then $sin(theta / 2)$ is equal to:], (
  [$frac(1, 2) |hat(a) - hat(b)|$],
  [$frac(1, 2) |hat(a) + hat(b)|$],
  [$|hat(a) - hat(b)|$],
  [$frac(1, 2) (hat(a) dot hat(b))$],
))
#solution(15, [Expanding: $|hat(a) - hat(b)|^2 = |hat(a)|^2 + |hat(b)|^2 - 2(hat(a) dot hat(b)) = 1 + 1 - 2 cos theta = 2(1 - cos theta) = 4 sin^2(theta / 2)$. Taking positive square root ($0 <= theta <= pi$): $|hat(a) - hat(b)| = 2 sin(theta / 2) ==> sin(theta / 2) = frac(1, 2) |hat(a) - hat(b)|$. (Note: companion formula for cosine is $cos(theta / 2) = frac(1, 2) |hat(a) + hat(b)|$).], answer: [A])

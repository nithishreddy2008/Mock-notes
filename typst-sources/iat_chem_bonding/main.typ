#import "brand.typ": *

#show: om-doc.with(
  exam: "IISER IAT",
  subject: "Chemistry",
  topic-title: "Chemical Bonding and Molecular Structure",
  subtitle: "Kössel–Lewis Approach · Ionic Bond · Bond Parameters · VSEPR Theory · Valence Bond Theory · Hybridisation · Molecular Orbital Theory · Homonuclear Diatomics · Hydrogen Bonding · Class 11 NCERT · IAT 2027 Cycle Notes",
)


= Syllabus Alignment

#table(
  columns: (1fr, 1.55fr, 1.3fr),
  table.header[*Sub-topic*][*Official syllabus pointer (IAT 2026 brochure, Chemistry)*][*Skill the questions test*],
  [*Lewis and ionic*], [“Kössel-Lewis Approach to Chemical Bonding, Ionic or Electrovalent Bond”], [Octet rule and its exceptions; Lewis structures; formal charge; lattice enthalpy],
  [*Parameters*], [“Bond Parameters”], [Length, angle, enthalpy, order; resonance; dipole moment; Fajans' rules],
  [*Shapes*], [“The Valence Shell Electron Pair Repulsion (VSEPR) Theory”], [Shapes and angles from bond pairs and lone pairs],
  [*VBT and hybrids*], [“Valence Bond Theory, Hybridisation”], [σ and π overlap; sp, sp², sp³, sp³d, sp³d²],
  [*MOT*], [“Molecular Orbital Theory, Bonding in Some Homonuclear Diatomic Molecules”], [MO filling, bond order, magnetism, stability],
  [*H-bond*], [“Hydrogen Bonding”], [Inter- vs intramolecular; effect on properties],
)

#exam-pointer(title: "IAT Pattern (official facts only)")[
  - *Paper:* 60 multiple-choice questions, 15 each from Biology, Chemistry, Mathematics and Physics.
  - *Time:* 180 minutes. *Marking:* +4 for a correct answer, −1 for a wrong answer, 0 if left blank.
  - *Source:* IISER IAT 2026 Information Brochure, the current baseline for the 2027 cycle.
]

= Kössel–Lewis Approach to Chemical Bonding

- *Chemical bond:* the attractive force that holds the constituents (atoms, ions) together in a chemical species.
- *Lewis (1916):* atoms reach a *stable octet* (eight valence electrons, like a noble gas) when they bond. The inner core of the atom is the *kernel*; valence electrons are shown as *dots* — *Lewis symbols* (e.g. ·Na, :Ċl:).
  - The number of dots equals the valence electrons; it helps work out the *group valence* (usually equal to the dots, or 8 minus the dots).
- *Kössel (1916) — ionic bonding:*
  + in the periodic table, highly electronegative *halogens* and highly electropositive *alkali metals* are separated by the *noble gases*;
  + a halogen *gains* an electron and an alkali metal *loses* one, each reaching a noble gas configuration;
  + the oppositely charged ions are held by *electrostatic attraction* — the *electrovalent bond*. E.g. Na → Na⁺ + e⁻ ([Ne]); Cl + e⁻ → Cl⁻ ([Ar]); Na⁺ + Cl⁻ → NaCl.

== Octet rule and covalent bonds

- *Octet rule (Kössel and Lewis, 1916):* atoms combine by *transfer* or *sharing* of valence electrons to attain an octet.
- *Covalent bond (Langmuir, 1919 refinement):* formed by *sharing* electron pairs. Each atom contributes one electron to each shared pair. Cl₂: each Cl shares one electron and both attain an octet.
  - *Single bond* = one shared pair; *double bond* = two pairs (O=O; C=C in C₂H₄); *triple bond* = three pairs (N≡N; C≡C in C₂H₂).
- *Writing Lewis structures — steps:*
  + add the *valence electrons* of all atoms (add one for each negative charge, subtract one for each positive charge);
  + put the *least electronegative atom* in the centre (H and F are always terminal);
  + place *one shared pair* between each pair of bonded atoms;
  + use the remaining electrons as *lone pairs* or *multiple bonds* so that every atom gets an octet (H gets two).

== Formal charge

#align(center)[*Formal charge (FC) = V − L − ½S*]
- V = valence electrons of the free atom; L = non-bonding (lone-pair) electrons; S = shared (bonding) electrons.
- *Use:* the *lowest-energy Lewis structure* is the one with the *smallest formal charges* on the atoms.
- *Example — ozone, O₃ (O#sub[1] central, O#sub[2] double-bonded, O#sub[3] single-bonded):*
  - O#sub[1]: 6 − 2 − ½(6) = *+1*;
  - O#sub[2]: 6 − 4 − ½(4) = *0*;
  - O#sub[3]: 6 − 6 − ½(2) = *−1*.

== Limitations of the octet rule

+ *Incomplete octet of the central atom* — fewer than four valence electrons: *LiCl, BeH₂, BCl₃* (Li, Be, B have 2, 4, 6 electrons around them). *AlCl₃ and BF₃* too.
+ *Odd-electron molecules* — the octet cannot be complete for all atoms: *nitric oxide (NO)* and *nitrogen dioxide (NO₂)*.
+ *Expanded octet* — elements of the *third period onwards* can use 3d orbitals and hold more than eight electrons: *PF₅ (10), SF₆ (12), H₂SO₄ (12)*.
+ *Other drawbacks:* it is based on noble-gas inertness, but some noble gases form compounds (*XeF₂, KrF₂, XeOF₂*); it *does not explain shapes*; it says nothing about the *energy* of a molecule.

#worked-example("Worked Example 1: Lewis Structures and Formal Charge")[
  *Problem:* (a) Count the valence electrons for CO₃²⁻ and NH₄⁺. (b) Find the formal charge on each atom of the nitrite ion with structure [O=N–O]⁻ (N has one lone pair). (c) Classify the octet exception: BF₃, NO₂, SF₆, BeCl₂.

  *Solution:*
  - *(a)* CO₃²⁻: 4 + 3(6) + 2 = *24*. NH₄⁺: 5 + 4(1) − 1 = *8*.
  - *(b)* N: 5 − 2 − ½(6) = *0*; O(=): 6 − 4 − ½(4) = *0*; O(–): 6 − 6 − ½(2) = *−1* — total −1, as expected.
  - *(c)* BF₃ — *incomplete octet*; NO₂ — *odd electron*; SF₆ — *expanded octet*; BeCl₂ — *incomplete octet*.
]

= Ionic or Electrovalent Bond

- *What favours it:* ionic bond formation depends on
  + the *ease of forming the positive ion* — *low ionisation enthalpy* of the metal;
  + the *ease of forming the negative ion* — *very negative electron gain enthalpy* of the non-metal;
  + the arrangement of ions in the solid — the *lattice enthalpy*.
- *Why ionic solids form at all:* ionisation is *endothermic*, and for many atoms electron gain is only slightly exothermic; the large energy *released when the crystal lattice forms* makes the overall process favourable.
- *Lattice enthalpy:* the energy needed to *completely separate one mole of a solid ionic compound into gaseous ions*. NaCl: *788 kJ mol⁻¹*.
- *Structure:* ionic compounds in the crystalline state consist of *orderly three-dimensional arrangements* of cations and anions held by Coulombic forces; they do *not* exist as discrete molecules.

= Bond Parameters

== Bond length, angle, enthalpy and order

- *Bond length:* the *equilibrium distance between the nuclei* of two bonded atoms; measured by spectroscopy, X-ray and electron diffraction.
  - *Covalent radius* — half the distance between two like atoms joined by a covalent bond.
  - *van der Waals radius* — half the distance between two similar atoms in separate molecules in a solid; it is *larger* than the covalent radius.
  - Typical bond lengths (pm): C–C 154, C=C 134, C≡C 120, O–H 96, N≡N 109.
- *Bond angle:* the angle between the orbitals containing bonding electron pairs around the central atom; measured by spectroscopy. It gives the *shape* of a molecule.
- *Bond enthalpy:* the energy needed to *break one mole of bonds* of a particular type between two atoms in the gaseous state. Unit: kJ mol⁻¹.
  - H₂: *435.8 kJ mol⁻¹*; O₂ (O=O): *498 kJ mol⁻¹*; N₂ (N≡N): *946.0 kJ mol⁻¹*.
  - *Larger bond enthalpy → stronger bond.*
  - In polyatomic molecules, the same bond (e.g. O–H in H₂O) can have different enthalpies; the *average bond enthalpy* is used. H₂O: 502 and 427 kJ mol⁻¹ for the two O–H bonds → average 464.5 kJ mol⁻¹.
- *Bond order (Lewis view):* the *number of bonds* between two atoms. H₂ 1, O₂ 2, N₂ 3. Isoelectronic species have the same bond order: *F₂ and O₂²⁻ (1); N₂, CO and NO⁺ (3)*.
  - *Higher bond order → higher bond enthalpy → shorter bond.*

== Resonance

- *Need:* sometimes one Lewis structure cannot describe a molecule. In *ozone*, a single and a double O–O bond would have different lengths (148 and 121 pm), but experiment shows *both are equal (128 pm)*.
- *Resonance:* the molecule is represented by *two or more canonical (resonance) structures*; the actual molecule is the *resonance hybrid*, which no single structure shows. Resonance is shown by a double-headed arrow ↔.
- *Examples:* *O₃*; *CO₃²⁻* (three structures; all C–O bonds equal); *CO₂*.
- *Key points:*
  - resonance *stabilises* the molecule — the hybrid has *lower energy* than any canonical structure;
  - it *averages* the bond characteristics;
  - canonical forms *do not exist separately* and the molecule does *not flip* between them.

== Polarity of bonds and dipole moment

- *Non-polar vs polar covalent:* in H₂, O₂, Cl₂ the electron pair is shared equally. In HF the pair shifts towards the *more electronegative* F, giving partial charges H#super[δ+]–F#super[δ−] — a *polar covalent bond*.
- *Dipole moment:* *μ = charge (Q) × distance of separation (r)*; usually in *debye (D)*: *1 D = 3.33564 × 10⁻³⁰ C m*. It is a *vector*, drawn from positive to negative (crossed arrow).
- *In polyatomic molecules* the dipole moment is the *vector sum* of bond dipoles:
  - *zero* for symmetrical molecules: *BeF₂ (linear), BF₃ (trigonal planar), CH₄ (tetrahedral), CO₂*;
  - *H₂O: 1.85 D* (bent, dipoles add);
  - *NH₃ (1.47 D) > NF₃ (0.23 D)*: in NH₃ the lone-pair dipole and the N–H bond dipoles point the *same way*; in NF₃ the N–F bond dipoles point *away* from N and partly cancel the lone-pair dipole.

== Covalent character in ionic bonds: Fajans' rules

- No bond is fully ionic. The cation *polarises* (distorts) the electron cloud of the anion, giving some covalent character.
- *Covalent character is greater when:*
  + the *cation is small* — smaller cation, more polarising power;
  + the *anion is large* — larger anion, more polarisable;
  + the *charge on the cation is high*;
  + the cation has a *pseudo noble gas (n−1)d#super[n]ns⁰* configuration (e.g. Cu⁺, Ag⁺), which shields the nucleus poorly — more polarising than an alkali-metal ion of the same size and charge.

#worked-example("Worked Example 2: Bond Order, Dipoles and Fajans")[
  *Problem:* (a) Which has the shortest bond: C–C, C=C or C≡C? (b) Which of CO₂, H₂O, BF₃ and NH₃ have zero dipole moment? (c) Why is μ(NH₃) greater than μ(NF₃)? (d) Arrange in increasing covalent character: NaCl, MgCl₂, AlCl₃. (e) Which is more covalent, LiCl or LiI?

  *Solution:*
  - *(a) C≡C* (120 pm) — highest bond order.
  - *(b) CO₂ and BF₃* — symmetrical; bond dipoles cancel.
  - *(c)* In NH₃ the lone-pair moment *adds* to the N–H moments; in NF₃ it *opposes* the N–F moments.
  - *(d)* NaCl < MgCl₂ < AlCl₃ — cation charge rises and size falls.
  - *(e) LiI* — the larger I⁻ is more polarisable.
]

= The VSEPR Theory

- *Sidgwick and Powell (1940)*, refined by *Nyholm and Gillespie (1957)*.
- *Postulates:*
  + the *shape* depends on the number of valence-shell *electron pairs (bonded or non-bonded)* around the central atom;
  + electron pairs *repel* each other because their clouds are negatively charged;
  + they take positions that *minimise repulsion* — as far apart as possible;
  + a *multiple bond* is treated as a single *super pair*;
  + if two or more resonance structures exist, VSEPR applies to any of them.
- *Order of repulsion:* *lone pair–lone pair > lone pair–bond pair > bond pair–bond pair*. Lone pairs are held by one nucleus only and spread out more, so they *compress bond angles*.
- *Consequences:* CH₄ 109.5° → NH₃ 107° (one lone pair) → H₂O 104.5° (two lone pairs).
- *Lone pairs in trigonal bipyramids* go to *equatorial* positions (less crowded): SF₄ see-saw, ClF₃ T-shaped, XeF₂ linear.
- *Lone pairs in octahedra:* BrF₅ square pyramidal (one lp); XeF₄ square planar (two lp, opposite each other).

#figure(
  placement: auto,
  image("assets/iat_chem_bonding_vsepr.svg", width: 100%),
  caption: [Molecular shapes from VSEPR theory, with bond pairs, lone pairs and hybridisation.],
)

#worked-example("Worked Example 3: Predict the Shape")[
  *Problem:* Predict the shape of (a) SF₄, (b) ClF₃, (c) XeF₄, (d) SO₂, (e) NH₄⁺, (f) PCl₅.

  *Solution:*
  - *(a)* S: 6 valence e⁻, 4 bonds → 4 bp + 1 lp (5 pairs) → *see-saw*.
  - *(b)* Cl: 7 e⁻, 3 bonds → 3 bp + 2 lp → *T-shaped*.
  - *(c)* Xe: 8 e⁻, 4 bonds → 4 bp + 2 lp (6 pairs) → *square planar*.
  - *(d)* S has 2 bonding regions + 1 lp (3 regions) → *bent*, angle below 120°.
  - *(e)* N: 5 − 1 = 4 e⁻ + 4 from H → 4 bp → *tetrahedral*.
  - *(f)* 5 bp, 0 lp → *trigonal bipyramidal*.
]

= Valence Bond Theory

- *Heitler and London (1927)*, developed by *Pauling* and others. It uses atomic orbitals, electron configurations, overlap and hybridisation.
- *Forming H₂:* as two H atoms approach, new *attractive forces* (nucleus of one – electron of other) and *repulsive forces* (nucleus–nucleus, electron–electron) arise. Attraction is stronger, so energy falls until a *minimum* is reached at the bond length *74 pm*; *435.8 kJ mol⁻¹* is released. Closer approach makes repulsion dominate.
- *Orbital overlap:* the partial merging of atomic orbitals. Electrons with *opposite spins* pair up in the overlap region. *Greater overlap → stronger bond.*
- *Directional properties:* the overlap explains bond formation, but simple overlap of 2s and 2p orbitals *cannot explain* the tetrahedral shape of CH₄ (it would predict three bonds at 90°). *Hybridisation* fixes this.
- *Types of overlap:* positive (same phase, bonding), negative (opposite phase, no bond), zero.

#figure(
  placement: auto,
  image("assets/iat_chem_bonding_overlap.svg", width: 100%),
  caption: [Orbital overlap: three ways to form a σ bond, and sideways overlap forming a π bond.],
)

== Sigma and pi bonds

- *σ bond:* *end-to-end (head-on)* overlap along the *internuclear axis*. Formed by s–s, s–p or p–p (axial) overlap.
- *π bond:* *sideways* overlap of p orbitals, with axes *parallel* to each other and *perpendicular* to the internuclear axis; electron density lies above and below the axis.
- *Strength:* *σ > π* — the overlap in a σ bond is greater.
- *Counting:* a single bond = 1σ; a double bond = 1σ + 1π; a triple bond = 1σ + 2π. A π bond always forms *in addition* to a σ bond.

= Hybridisation

- *Pauling's idea:* atomic orbitals of *slightly different energies* on the same atom *intermix* to give an equal number of *equivalent hybrid orbitals*.
- *Features:*
  + the number of hybrid orbitals = the number of atomic orbitals mixed;
  + hybrid orbitals are *equivalent in energy and shape*;
  + they form *more effective bonds* than pure orbitals;
  + they point in directions that *minimise repulsion*, which decides the geometry.
- *Conditions:* only *valence-shell* orbitals of nearly equal energy hybridise; *promotion* of an electron is not essential; even half-filled or full orbitals can take part.

#block(breakable: false)[#table(
  columns: (0.8fr, 1.2fr, 1fr, 1.5fr),
  table.header[*Type*][*Orbitals mixed*][*Geometry, angle*][*Examples*],
  [sp], [one s + one p], [Linear, 180°], [BeCl₂; C in C₂H₂ (ethyne)],
  [sp²], [one s + two p], [Trigonal planar, 120°], [BCl₃; C in C₂H₄ (ethene)],
  [sp³], [one s + three p], [Tetrahedral, 109.5°], [CH₄, NH₃, H₂O, C₂H₆],
  [sp³d], [s + three p + d#sub[z²]], [Trigonal bipyramidal], [PCl₅],
  [sp³d²], [s + three p + d#sub[z²] + d#sub[x²−y²]], [Octahedral, 90°], [SF₆],
)]

- *Ethane, ethene, ethyne:*
  - *C₂H₆:* each C sp³; C–C σ from sp³–sp³ overlap; bond length 154 pm.
  - *C₂H₄:* each C sp²; C=C is *one σ (sp²–sp²) and one π* (unhybridised 2p–2p); 134 pm.
  - *C₂H₂:* each C sp; C≡C is *one σ and two π*; 120 pm.
- *PCl₅:* three *equatorial* P–Cl bonds (in one plane, 120°) and two *axial* bonds. The axial bonds suffer more repulsion and are *slightly longer and weaker*, so PCl₅ is *very reactive*.
- *SF₆:* six equivalent sp³d² hybrids → octahedral; all bonds 90° apart.

#worked-example("Worked Example 4: Hybridisation and σ/π Count")[
  *Problem:* (a) State the hybridisation of each carbon in CH₂=CH–C≡CH. (b) Count σ and π bonds in it. (c) Give the hybridisation of the central atom in NH₃, BF₃, PCl₅ and SF₆. (d) Why are axial bonds in PCl₅ longer than equatorial bonds?

  *Solution:*
  - *(a)* CH₂= : *sp²*; =CH– : *sp²*; –C≡ : *sp*; ≡CH : *sp*.
  - *(b)* σ: C–H 4 + C=C 1 + C–C 1 + C≡C 1 = *7σ*; π: 1 (C=C) + 2 (C≡C) = *3π*.
  - *(c)* NH₃ *sp³*; BF₃ *sp²*; PCl₅ *sp³d*; SF₆ *sp³d²*.
  - *(d)* Each axial bond pair is repelled by *three* equatorial pairs at 90°, so axial bonds stretch.
]

= Molecular Orbital Theory

- *Hund and Mulliken (1932).* Main features:
  + electrons in a molecule occupy *molecular orbitals (MOs)*, which belong to the *whole molecule*, not to one atom;
  + atomic orbitals of *comparable energy and proper symmetry* combine to form MOs;
  + the *number of MOs formed = number of atomic orbitals combined*; half are *bonding*, half *antibonding*;
  + a *bonding MO* has *lower energy* (more stable) than the parent atomic orbitals; an *antibonding MO* has *higher energy*;
  + MOs are *polycentric* — influenced by two or more nuclei;
  + MOs fill by the *Aufbau principle, Pauli exclusion principle and Hund's rule*.
- *LCAO:* MOs form by the *linear combination of atomic orbitals*. Addition (constructive interference) gives the bonding MO σ; subtraction (destructive) gives the antibonding MO σ\*, which has a *node* between the nuclei.
- *Conditions for combination:* (i) *comparable energies* (1s does not combine with 2s); (ii) *same symmetry* about the molecular axis (2p#sub[z] with 2p#sub[z], not with 2p#sub[x]); (iii) *maximum overlap*.
- *Types:* *σ MOs* are symmetrical about the bond axis; *π MOs* are not — they have electron clouds above and below the axis.

== Energy level order

- *Up to N₂* (B₂, C₂, N₂): σ1s < σ\*1s < σ2s < σ\*2s < (π2p#sub[x] = π2p#sub[y]) < σ2p#sub[z] < (π\*2p#sub[x] = π\*2p#sub[y]) < σ\*2p#sub[z].
- *For O₂ and F₂*: σ2p#sub[z] lies *below* the π2p pair: … σ\*2s < σ2p#sub[z] < (π2p#sub[x] = π2p#sub[y]) < (π\*2p#sub[x] = π\*2p#sub[y]) < σ\*2p#sub[z].

== What the configuration tells us

- *Stability:* N#sub[b] > N#sub[a] → stable molecule; N#sub[b] ≤ N#sub[a] → unstable.
- *Bond order = ½ (N#sub[b] − N#sub[a])*; positive bond order means the molecule exists; *zero* means it does not.
- *Bond length* decreases as bond order increases.
- *Magnetism:* *all electrons paired → diamagnetic*; *one or more unpaired → paramagnetic*.

== Homonuclear diatomic molecules

- *H₂* (2 e⁻): (σ1s)² → bond order 1; diamagnetic; bond dissociation 438 kJ mol⁻¹, bond length 74 pm.
- *He₂* (4 e⁻): (σ1s)²(σ\*1s)² → bond order *0* → *does not exist*.
- *Li₂* (6 e⁻): KK(σ2s)² → bond order 1; diamagnetic; exists in the vapour phase.
- *C₂* (12 e⁻): KK(σ2s)²(σ\*2s)²(π2p#sub[x]² = π2p#sub[y]²) → bond order *2*; diamagnetic; both bonds are *π bonds* (four electrons in two π MOs).
- *O₂* (16 e⁻): KK(σ2s)²(σ\*2s)²(σ2p#sub[z])²(π2p#sub[x]² = π2p#sub[y]²)(π\*2p#sub[x]¹ = π\*2p#sub[y]¹) → bond order *2*; *two unpaired electrons → paramagnetic*. Lewis structures cannot explain this paramagnetism; MOT can.

#figure(
  placement: auto,
  image("assets/iat_chem_bonding_mot.svg", width: 100%),
  caption: [Molecular orbitals of N₂ and O₂, with bond order and magnetism.],
)

#worked-example("Worked Example 5: Bond Orders of Oxygen Species")[
  *Problem:* Find the bond order and magnetic behaviour of O₂⁺, O₂, O₂⁻ and O₂²⁻. Arrange them in order of bond length. Also compare N₂ and N₂⁺.

  *Solution:*
  - Counting all 16 electrons, O₂ has 10 in bonding and 6 in antibonding MOs: BO = ½(10 − 6) = *2*, paramagnetic (2 unpaired).
  - *O₂⁺* (one π\* electron removed): ½(10 − 5) = *2.5*, paramagnetic (1 unpaired).
  - *O₂⁻* (one π\* electron added): ½(10 − 7) = *1.5*, paramagnetic (1 unpaired).
  - *O₂²⁻*: ½(10 − 8) = *1*, diamagnetic.
  - *Bond length:* O₂⁺ < O₂ < O₂⁻ < O₂²⁻ (higher bond order, shorter bond).
  - *N₂*: BO 3, diamagnetic. *N₂⁺* (a bonding electron removed): BO 2.5, paramagnetic — so N₂⁺ is *weaker* than N₂, unlike O₂⁺ vs O₂.
]

= Hydrogen Bonding

- *Cause:* when H is bonded to a *strongly electronegative atom* (*F, O, N*), the shared pair shifts towards that atom; H gets a partial positive charge and is attracted to a lone pair on another electronegative atom. This attraction is the *hydrogen bond*, shown by a dotted line (- - -).
- *Strength:* much *weaker than a covalent bond* but stronger than van der Waals forces. It decides the *physical state* and properties of many compounds.
- *Types:*
  + *Intermolecular* — between *different molecules* of the same or different compounds: *HF*, *H₂O*, alcohols, NH₃. It causes *association* of molecules and *raises boiling points* and solubility (HF is a liquid near room temperature; H₂O is a liquid while H₂S is a gas).
  + *Intramolecular* — *within one molecule*, between H and an electronegative atom in the same molecule: *o-nitrophenol*. It prevents association, so o-nitrophenol is *more volatile* (lower boiling point) than p-nitrophenol, which has intermolecular H-bonds.

#figure(
  placement: auto,
  image("assets/iat_chem_bonding_hbond.svg", width: 100%),
  caption: [Intermolecular hydrogen bonds in water and the intramolecular hydrogen bond in o-nitrophenol.],
)

#worked-example("Worked Example 6: Hydrogen Bonds and Properties")[
  *Problem:* (a) Why is water a liquid but H₂S a gas at room temperature? (b) Which has the higher boiling point, o-nitrophenol or p-nitrophenol? (c) Which molecules can form H-bonds: CH₄, NH₃, HCl, HF, C₂H₅OH?

  *Solution:*
  - *(a)* Water forms extensive *intermolecular H-bonds* (O is highly electronegative); S is not electronegative enough.
  - *(b) p-nitrophenol* — intermolecular H-bonds; ortho has intramolecular H-bonds and is more volatile.
  - *(c) NH₃, HF, C₂H₅OH* — H on N, F or O. (CH₄ no; HCl forms at best very weak ones, as Cl is large.)
]

#figure(
  placement: auto,
  image("assets/iat_chem_bonding_mindmap.svg", width: 100%),
  caption: [Whole-chapter map: summary mindmap of Chemical Bonding and Molecular Structure.],
)

#block[#exception-box(title: "Exceptions & Traps")[
  #table(
    columns: (1fr, 1.1fr, 1.1fr, 1.15fr),
    table.header[*Rule*][*Exception or limit*][*Why*][*The trap an MCQ sets*],
    [Octet rule], [BeCl₂, BF₃ (fewer); NO, NO₂ (odd); PCl₅, SF₆ (more)], [Small atoms; odd electrons; 3d available], [Saying every atom in BF₃ has an octet],
    [Polar bonds → polar molecule], [CO₂, BF₃, CH₄, BeF₂ have μ = 0], [Symmetric bond dipoles cancel], [Calling CO₂ polar because C=O is polar],
    [More electronegative partner → more μ], [NF₃ (0.23 D) < NH₃ (1.47 D)], [Lone-pair dipole opposes N–F dipoles], [Choosing NF₃ as more polar],
    [O₂ has a double bond (Lewis)], [O₂ is paramagnetic], [Two unpaired π\* electrons (MOT)], [Calling O₂ diamagnetic],
    [σ2p below π2p], [Only for O₂, F₂; reversed up to N₂], [s–p mixing in B₂, C₂, N₂], [Using the O₂ order for N₂ or C₂],
    [Removing an electron weakens a bond], [O₂⁺ (2.5) is stronger than O₂ (2)], [Electron comes from antibonding π\*], [Assuming every cation has lower BO],
    [All P–Cl bonds in PCl₅ equal], [Axial bonds longer, weaker], [Three 90° repulsions on each axial pair], [Choosing 'all five bonds identical'],
    [H-bonds raise boiling point], [o-Nitrophenol is more volatile], [Intramolecular H-bond, no association], [Ranking ortho above para in b.p.],
    [C₂ has one σ and one π], [Both bonds in C₂ are π], [Electrons fill π2p before σ2p], [Counting a σ bond in C₂ by MOT],
  )
]]

#block[#cheatsheet-box(title: "Key Rules & Formulae")[
  - *Octet rule* (Kössel–Lewis) · Lewis structures · exceptions: incomplete, odd-electron, expanded.
  - *Formal charge = V − L − ½S;* lowest charges → best structure.
  - *Ionic bond:* low IE + very negative Δ#sub[eg]H + high lattice enthalpy (NaCl 788 kJ mol⁻¹).
  - *Bond parameters:* higher bond order → shorter, stronger · H₂ 435.8, O₂ 498, N₂ 946 kJ mol⁻¹.
  - *Resonance:* O₃, CO₃²⁻ — hybrid is lower in energy; bonds equal.
  - *μ = Q × r;* 1 D = 3.33564 × 10⁻³⁰ C m · μ = 0 for BeF₂, BF₃, CH₄, CO₂ · H₂O 1.85 D · NH₃ 1.47 > NF₃ 0.23.
  - *Fajans:* small, highly charged cation + large anion → more covalent.
  - *VSEPR:* lp–lp > lp–bp > bp–bp · CH₄ 109.5° > NH₃ 107° > H₂O 104.5°.
  - *Hybrids:* sp 180° · sp² 120° · sp³ 109.5° · sp³d TBP · sp³d² octahedral.
  - *σ > π;* double = 1σ + 1π; triple = 1σ + 2π.
  - *MOT:* BO = ½(N#sub[b] − N#sub[a]) · He₂, Be₂, Ne₂ = 0 · O₂, B₂ paramagnetic.
  - *H-bond:* H on F, O, N · intermolecular raises b.p. · intramolecular (o-nitrophenol) lowers it.
]]

= IAT-Style Practice Questions (15 MCQs)


#mcq(1, [Which molecule has an incomplete octet on its central atom?], (
  [BF₃],
  [CH₄],
  [NH₃],
  [SF₆],
))
#solution(1, [
  *Concept:* boron in BF₃ has only six electrons around it.
  *Why not the others:* (B) and (C) obey the octet; (D) is an expanded octet.
], answer: [A])

#mcq(2, [The formal charge on the central oxygen atom in ozone (O₃) is:], (
  [0],
  [−1],
  [+1],
  [+2],
))
#solution(2, [
  *Concept:* FC = V − L − ½S.
  *Working:* central O has one lone pair (2 e⁻) and three bonds (6 shared e⁻): 6 − 2 − 3 = +1.
  *Why not the others:* (A) is the double-bonded terminal O; (B) is the single-bonded terminal O; (D) is not possible here.
], answer: [C])

#mcq(3, [Which of the following molecules has a zero dipole moment?], (
  [H₂O],
  [BF₃],
  [NH₃],
  [SO₂],
))
#solution(3, [
  *Concept:* trigonal planar BF₃ is symmetric; its three B–F dipoles cancel.
  *Why not the others:* (A) and (D) are bent; (C) is pyramidal — their dipoles do not cancel.
], answer: [B])

#mcq(4, [According to Fajans' rules, the compound with the greatest covalent character is:], (
  [NaCl],
  [KCl],
  [MgCl₂],
  [AlCl₃],
))
#solution(4, [
  *Concept:* a small cation of high charge polarises the anion most.
  *Why not the others:* Na⁺, K⁺ and Mg²⁺ are larger or less charged than Al³⁺.
], answer: [D])

#mcq(5, [The shape of ClF₃ according to VSEPR theory is:], (
  [Trigonal planar],
  [T-shaped],
  [Trigonal pyramidal],
  [See-saw],
))
#solution(5, [
  *Concept:* Cl has 3 bond pairs and 2 lone pairs; the lone pairs sit equatorial in a trigonal bipyramid.
  *Why not the others:* (A) has no lone pairs; (C) needs 4 pairs; (D) is SF₄ (4 bp + 1 lp).
], answer: [B])


#mcq(6, [The H–O–H bond angle in water (104.5°) is smaller than the tetrahedral angle because:], (
  [Lone pair–lone pair repulsion is greater than bond pair–bond pair repulsion],
  [Oxygen is sp² hybridised],
  [Water is a linear molecule],
  [Hydrogen bonds pull the H atoms together],
))
#solution(6, [
  *Concept:* two lone pairs on O repel strongly and squeeze the bond angle (CH₄ 109.5° → NH₃ 107° → H₂O 104.5°).
  *Why not the others:* (B) O is sp³; (C) water is bent; (D) H-bonds are between molecules.
], answer: [A])

#mcq(7, [The hybridisation of carbon atoms in ethyne (C₂H₂) is:], (
  [sp³],
  [sp²],
  [sp],
  [sp³d],
))
#solution(7, [
  *Concept:* each C forms two σ bonds and two π bonds — linear sp.
  *Why not the others:* (A) is ethane; (B) is ethene; (D) needs d orbitals.
], answer: [C])

#mcq(8, [The number of σ and π bonds in CH₂=CH–C≡N is:], (
  [5σ, 2π],
  [6σ, 2π],
  [5σ, 3π],
  [6σ, 3π],
))
#solution(8, [
  *Concept:* every bond has one σ; a double adds 1π; a triple adds 2π.
  *Working:* σ: 3 C–H + C=C + C–C + C≡N = 6; π: 1 + 2 = 3.
  *Why not the others:* (A), (B) and (C) miscount one type of bond.
], answer: [D])

#mcq(9, [In PCl₅, the axial P–Cl bonds are:], (
  [Longer and weaker than the equatorial bonds],
  [Shorter and stronger than the equatorial bonds],
  [Identical to the equatorial bonds],
  [π bonds],
))
#solution(9, [
  *Concept:* each axial bond pair feels more repulsion (three equatorial pairs at 90°), so it stretches.
  *Why not the others:* (B) is reversed; (C) ignores the repulsion; (D) all P–Cl bonds are σ.
], answer: [A])

#mcq(10, [Which molecule does NOT exist according to molecular orbital theory?], (
  [Li₂],
  [He₂],
  [B₂],
  [C₂],
))
#solution(10, [
  *Concept:* He₂ has 2 bonding and 2 antibonding electrons; bond order 0.
  *Why not the others:* (A), (C) and (D) have bond orders 1, 1 and 2.
], answer: [B])


#mcq(11, [Molecular orbital theory explains that O₂ is:], (
  [Diamagnetic with bond order 2],
  [Diamagnetic with bond order 3],
  [Paramagnetic with bond order 1],
  [Paramagnetic with bond order 2],
))
#solution(11, [
  *Concept:* O₂ has two unpaired electrons in π\*2p orbitals; BO = ½(10 − 6) = 2.
  *Why not the others:* (A) misses the unpaired electrons; (B) is N₂; (C) has the wrong bond order.
], answer: [D])

#mcq(12, [Which of the following has the highest bond order?], (
  [O₂],
  [O₂⁻],
  [O₂⁺],
  [O₂²⁻],
))
#solution(12, [
  *Concept:* removing an electron from an antibonding π\* orbital raises bond order.
  *Working:* O₂⁺ 2.5; O₂ 2; O₂⁻ 1.5; O₂²⁻ 1.
  *Why not the others:* (A), (B) and (D) have more antibonding electrons.
], answer: [C])

#mcq(13, [Which pair of species has the same bond order?], (
  [N₂ and CO],
  [O₂ and N₂],
  [F₂ and O₂],
  [N₂ and O₂²⁻],
))
#solution(13, [
  *Concept:* N₂ and CO are isoelectronic (14 electrons); both have bond order 3.
  *Why not the others:* (B) 2 vs 3; (C) 1 vs 2; (D) 3 vs 1.
], answer: [A])

#mcq(14, [o-Nitrophenol is more volatile than p-nitrophenol because:], (
  [It has a higher molar mass],
  [It forms intramolecular hydrogen bonds and does not associate],
  [It forms intermolecular hydrogen bonds],
  [It is ionic],
))
#solution(14, [
  *Concept:* intramolecular H-bonding keeps ortho molecules separate, so they evaporate easily.
  *Why not the others:* (A) both have the same molar mass; (C) describes the para isomer; (D) is false.
], answer: [B])

#mcq(15, [The correct order of repulsion between electron pairs in VSEPR theory is:], (
  [bp–bp > lp–bp > lp–lp],
  [lp–bp > lp–lp > bp–bp],
  [bp–bp > lp–lp > lp–bp],
  [lp–lp > lp–bp > bp–bp],
))
#solution(15, [
  *Concept:* lone pairs are held by one nucleus and spread more, so they repel most.
  *Why not the others:* (A) is reversed; (B) and (C) misorder the pairs.
], answer: [D])

#v(1fr)
#align(center)[#text(size: 9pt, fill: om-grey)[© OurMocks · www.ourmocks.com · IISER IAT Chemistry · Chemical Bonding and Molecular Structure · 2027 cycle]]

Verdict: part-ii
Name: EllipticCurveEnvironmentsPartV
Base: EllipticCurveEnvironments
Owner: none

# Elliptic curve environments, Part V: seed points with a Euclidean height, fields of division points of seeds with their degrees and ramification, quadratic twists and the angles, and the existence of environments

Filed as board issue #45856. The filed text (`packages/EllipticCurveEnvironmentsPartV/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict and binds the design to
the conventions C1–C10 and the general statements G1–G3 below. The report
(`reports/TARGET-EllipticCurveEnvironmentsPartV.md`) records the searches, the check of every filed
locator against the formal library, and the consumer census.

## Scope

**The family.** Each part of EllipticCurveEnvironments is filed as its own target. As for Parts II–IV,
a later part is a `part-ii` of Part I.

| Part | Roadmap | Where it stands (2026-12-27) | Ids |
| --- | --- | --- | --- |
| I | EllipticCurveEnvironments | roadmap PR #9292 (draft) | 1.1–1.3, 2.4–2.7, 3.8–3.10, 4.11–4.14 |
| II | EllipticCurveEnvironmentsPartII | board package (`packages/EllipticCurveEnvironmentsPartII/design/README.md`) | 0.17, 1.1–1.6, 2.7, 2.7a, 2.8, 3.9–3.13, 4.14–4.15 |
| III | EllipticCurveEnvironmentsPartIII | board package, accepted (`packages/EllipticCurveEnvironmentsPartIII/design/README.md`) | 1.1, 1.1a, 1.2–1.4, 2.5–2.9, 3.10–3.14, 4.15–4.17 |
| IV | EllipticCurveEnvironmentsPartIV | triaged; DESIGN #46453 | 1.1, 2.2, 2.3, 3.4, 4.5 |
| V | this roadmap | #45856 | 1.1, 1.1a, 2.2, 3.3 (C1) |
| VI–IX | EllipticCurveEnvironmentsPartVI, …PartIX | targets #45857, #45858, #46817, #46987, no file | — |

The filed Scope counts eight parts; a ninth (#46987) has since been filed. The README does not count
the parts and names later parts without their contents or ids (C8).

**What this part owns.** The proof of the existence statement that Part I states with no route
(Part I 4.14(d), status T3 there; Part I's Scope says it does not treat that proof, and Parts II and
III say the same). The filed order is forced by the dependencies: Layer 2 needs 1.1(c), and Layer 3
needs Layers 1–2.

1. **Layer 1, seeds and heights (filed §1, id 1.1, with 1.1a).**
   - (a) Euclidean realisation of a quadratic function with finite sublevel sets on ℤ^r, carried along
     an injective homomorphism into any abelian group; extension of homomorphisms into divisible groups;
     a quadratic function vanishing at the keys vanishes.
   - (b) Rational points and discs: denominators at places over p, finiteness of bounded fixed
     algebraic integers, rationality of multiples and coordinates, a rational d with |d|_w = ρ_w(P),
     independence of the place over p, and a multiple entering the disc at every place over p.
   - (c) Fixed leads, tunes, the deck of level n, field(n) and Fix(n) with their laws.
   - (d) Shoots, prepared shoots and their existence; keys; the gauge change by a bicharacter; primed
     shoots and their existence.
   - (e) Seed heights: planted shoots, δ = ρ and N = 0 over primes, N the same at every archimedean
     place, finiteness of sublevel sets, and the Euclidean form. G2 below adds the identification with
     Tau Ceti's canonical height.
   - 1.1a (G1): (b)(vi) on Mathlib's points over every field with a nonarchimedean absolute value whose
     closed unit ball is compact.
2. **Layer 2, fields of division points (filed §2, id 2.2).** (a) Growth of [Aut : Fix(n)] along
   levels, finiteness of the index, field(n) a number field Galois over ℚ; (b) inertial automorphisms
   and unramifiedness of field(n) outside 𝔅 and the level; (c) inflation of a base and the tower of
   adequate fields, hence an environment with the same a, b, r and radicand.
3. **Layer 3, the angle, the twist and existence (filed §3, id 3.3).** (a) 2√p·cos θ_p = tr(p) at every
   good prime of a theta model; (b) the discriminant of a twist, the trace as a character sum, the trace
   of a twist, the angles of a twisted base; (c) the cutoff, the torsion lower bound over 𝔅, environments
   from primed seeds and from rational points; (d) positive rank, the point (d/4, d²/8) on the twist by
   d = 1 + 16a + 64b, its infinite order, rank zero, and the existence statement of Part I 4.14(d);
   (e) G3, environments for every elliptic curve over ℚ with no hypothesis.
4. **A closing subsection (filed §4)**, "Relation to the manuscript": M1 §2.1, "Proof of Theorem 1.2"
   and Lemma 3.11, one line per difference (C2). Not a `### k.n` target.

**Boundaries.**

- *Not here, the objects of Parts I–III*, cited by their ids: the torus, grids, Hamel projections and the
  phase (Part I 1.1, 1.3); theta data, σ, lead, the gauge and the multipliers (Part I 2.5–2.6); curves of
  type (a, b) and the comparison with Mathlib's points (Part I 3.9); theta models and the action of the
  automorphisms of ℂ (Part I 3.10); places, traces, metrized theta models, bases, levels, adequate
  fields, environments, angles, matching, admissibility and the existence statement (Part I 4.11–4.14);
  absolute values of integers and roots of unity at places (Part II 0.17); the disc function and its laws
  (Part II 2.7, 2.7a); quadratic functions (Part II 2.8); matched pairs and the transport ratio (Part II
  3.11); the existence of the metric datum (Part II 3.13); the estimates and the slack (Part II 4.14);
  the local parameter and the torsion bound (Part III 1.1); heights of seed points of a base (Part III
  2.7); fixed fields of subgroups of finite index (Part III 2.9); W_(a,b) (Part III 3.10); environments
  for every curve over ℚ given the existence statement (Part III 4.17(c)).
- *Not here, Part I 4.14(e).* Part I argues there, for a base and p ∉ 𝔅, that 2√p·cos θ_p = tr(p) and
  that 2√p·cos α_p is (ρ/p)·tr(p), ρ its radicand. 3.3(a) is the statement at every good prime of every
  theta model, of which Part I's is the case of a base; 3.3(b)(iv) is derived from Part I 4.14(e) and
  3.3(b)(iii) (C5).
- *Not here, the library's theorems*, cited by declaration (C3): extension into divisible groups, the
  Euclidean model of a quadratic map with finite sublevel sets, compactness of ℤ_p, inertia at good
  reduction, the Hasse bound, the character sum and the trace of a quadratic twist, Nagell–Lutz, the
  naive and canonical heights.
- *Not here, grid fields and the adelic height on a metrized theta model.* The fields ℚ(E[m]) generated
  by the grids, their inertia at good primes and their ramification, the height −asum(log green_w) of
  algebraic points and its identification with Tau Ceti's canonical height are EllipticCurveTorsorPoints
  (board package; its design ids 2.4, 3.9–3.11, 4.15(c)). field(n) here is a larger field (it also holds
  the division points of the seed group, √rad, roots of unity and leads), and "inertial for A at w" (2.2(b))
  is relative to a subfield A. Those sections are comparisons in Remark or Compare lines, never on a
  *Needs:* line (C7).
- *Comparisons, never inputs:* division fields of elliptic curves (AdelicImagesAndModularCurves §3.6);
  Néron–Ogg–Shafarevich (EllipticCurves §4.3(i)); Néron–Tate heights and Néron functions
  (HeightsRationalPointsAndObstructions §§0.19, 0.24); the Euclidean space of a canonical height
  (HeightsRationalPointsAndObstructionsPartII §5.1).
- *Not here:* the prices, Frobenius on grids, gates and ratios that use environments (later parts), and
  the collection's passage from environments to RankAndOrderOfVanishing §5.3 or to
  ZerosOfEllipticLFunctions.

**Consolidation.** Every open target and design on the board was compared by object (report). None plans
seed points with rational leads, tunes and decks, fields generated by division points of a seed group,
the inflation of a base, environments built from rational points, or the twist by 1 + 16a + 64b. The
nearest objects are in EllipticCurveTorsorPoints I (an accepted board package, not in the open list):
grid fields and their inertia, and the adelic height; they are different objects (Boundaries). Parts VI
and VII of this family state that they use nothing of Parts IV and V, and Parts VIII and IX name Part V
only in their family overview. No merge, and no duplicate.

## Corrections and conventions (binding on the design)

- **C1, section ids.** The filed § number is the minor id and the layer the major id: §1 is 1.1, §2 is
  2.2, §3 is 3.3; clause letters stay as filed, including the roman sub-clauses. The Conventions say
  once that "§n(x)" is clause (x) of the section whose minor id is n. New material takes the next free
  letter or an "a" section, as Parts II and III did: 1.1(f) (G2), 1.1a (G1), 3.3(e) (G3). The filed §4
  is the closing subsection. The only citation of this part by filed letter so far is "Part V §3(d)" in
  the family overviews; no filed id or letter may move.
- **C2, citations of the sources.**
  - M1 is OAI26BSD, cited by printed number and page (checked, report): §2.1 "A weighted sum over prime
    powers" (p. 15), "Proof of Theorem 1.2" (p. 21), Lemma 3.11 "Common field and normalized frames"
    with its proof (p. 32). The closing subsection only.
  - The formal library is OAI26lib (lean/OAI/NumberTheory/RankCircuits/EC at commit 25d68c0), cited by
    path and declaration name, never by line. Every filed "File.lean:N" becomes the declaration the
    filing names beside it: all 87 were checked against the files and all match (report). None of the
    twelve files contains `sorry` or an axiom; EC/Hasse.lean is cited for 3.3(a) only.
  - Lean names in `Suggested.lean` avoid the collection's names (Shoots, Tune, Deck, Fix, Planted, …),
    as the family's packages do; Part I's names are reused (`HamelProjection`, `ThetaModel`,
    `MetrizedThetaModel`, `ThetaBase`).
- **C3, the libraries own these; cite the declaration** (each found in the pinned copies, report):
  - 1.1(a)(i): Mathlib `Module.Baer.of_divisible`, `Module.Baer.extension_property_addMonoidHom`; its
    general form (a homomorphism into a divisible group factors through any map whose kernel it kills)
    is Tau Ceti `AddMonoidHom.exists_comp_eq_iff_ker_le_ker_of_divisibleBy`, with
    `AddMonoidHom.exists_comp_eq_of_injective_of_divisibleBy`. (i) is stated as their corollary.
  - 1.1(a), first clause: Tau Ceti `QuadraticMap.posDef_liftBaseChange_of_northcott`,
    `QuadraticMap.norm_sq_euclideanModelMap`, `QuadraticMap.span_range_euclideanModelMap`,
    `QuadraticMap.finrank_euclideanModel`, `Matrix.IsSymm.posDef_of_northcott`,
    `TauCeti.QuadraticMap.ofParallelogram`; Mathlib `ZSpan.fundamentalDomain_isBounded`. The design may
    route (a) through these (the filed Known results) instead of the collection's induction on r.
  - 1.1(b)(ii), "a fixed element of ℂ is rational": Tau Ceti
    `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`, as in the route of Part I 4.12(a) (C4).
  - 1.1(b)(vi): Mathlib `PadicInt.compactSpace` and the `ProperSpace ℚ_[p]` instance of
    Mathlib/NumberTheory/Padics/ProperSpace.lean. Compare: Tau Ceti `WeierstrassCurve.finiteIndex_kerReduction`
    (finite index of the kernel of reduction of a minimal integral equation over a completion with finite
    residue field), a stronger conclusion for minimal equations.
  - 1.1(e) and G2: Mathlib `WeierstrassCurve.Affine.Point.naiveHeight`,
    `WeierstrassCurve.Affine.Point.naiveHeight_eq_logHeight₁`, `Rat.logHeight₁_eq_log_max`; Tau Ceti
    `WeierstrassCurve.Affine.Point.tendsto_naiveHeight_nsmul_div_sq`, `WeierstrassCurve.Affine.Point.heightO`
    and the Northcott instance for the canonical height (CanonicalHeight/Basic.lean).
  - 2.2(b)(iv), the points: Tau Ceti `WeierstrassCurve.Affine.Point.map_eq_self_of_mem_inertiaSubgroup`,
    read on L = field(n) at the prime of O_L below w; the general form for a field generated by such
    points is `WeierstrassCurve.inertiaSubgroup_eq_bot_of_adjoin_coords_eq_top` (Compare).
  - 2.2(b)(i): Tau Ceti `TauCeti.IsAlgClosed.exists_ringEquiv_extend`, with DeligneWeightsAndPurity §0.5(ii)
    and §0.20 (v)–(vi) (C4).
  - 3.3(a): Tau Ceti `WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card` (or
    `WeierstrassCurve.abs_frobeniusTrace_le_two_mul_sqrt_card`), `WeierstrassCurve.frobeniusTrace_eq_card_point`;
    Mathlib `Real.cos_arccos`. The Hasse bound is pinned, so 3.3 is T1 outright (C9), with EllipticCurves
    Layer 3 as the tree's owner.
  - 3.3(b)(ii)–(iii): Tau Ceti `WeierstrassCurve.frobeniusTrace_eq_neg_sum_quadraticChar_of_isCharNeTwoNF`,
    `WeierstrassCurve.frobeniusTrace_quadraticTwistOf_zero_neg_div_four`,
    `WeierstrassCurve.quadraticTwistOf_zero_shortCurve`, `WeierstrassCurve.frobeniusTrace_eq_card_point`;
    Mathlib `quadraticChar`, `quadraticChar_card_sqrts`. They are the cases a₁ = a₂ = a₃ = 0 of these.
  - 3.3(c)(iv): Mathlib `Nat.exists_infinite_primes`.
  - 3.3(d)(iii): Compare, and an alternative route: Tau Ceti `WeierstrassCurve.lutz_nagell_sharp`
    (Nagell–Lutz on y² = x³ + Ax + B over ℤ, no order-two exception): x(P) = d/4 is not an integer for
    odd d, so P is not torsion. The filed route through Part III 1.1(f) at p = 2 stays valid.
- **C4, citations of Part I fixed.**
  - The filed "Part I §12 remark (rational fixed points)" names no clause of Part I at #9292. The fact is
    in the route of Part I 4.12(a): cite Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`
    (and Part I 4.12(a) for points of a base).
  - "Part I §13(a) Remark" is the clause of Part I 4.13(a) for Galois fields; "Remark of Part I §14" is
    Part I 4.14(e); "Part I §10(d)" is Part I 3.10(d) (g·P = h·P when g, h agree on x(P), y(P)).
  - "DeligneWeightsAndPurity §0.5 with its items (v)–(vii), stated in GlobalAndLocalRegisters Part I §1"
    is DeligneWeightsAndPurity §0.5(ii) (main) and §0.20 (v)–(vi), which GlobalAndLocalRegisters' roadmap
    PR #9167 adds. Cite them as Part I does (its design notes the title form on *Needs:* lines while
    #9167 is open).
- **C5, the overlap with Part I 4.14(e).** 3.3(a) is stated as filed, for every good prime of a theta
  model; its Compare line names Part I 4.14(e). The route of 3.3(b)(iv) cites Part I 4.14(e)
  (2√p·cos α_p = (rad/p)·tr_E(p) at p ∉ 𝔅) and 3.3(b)(iii) at E.a = rad²a, E.b = rad³b, with
  χ_p(rad)² = 1; it does not argue the flipped case again.
- **C6, the Hamel projection.** Every statement holds for every Hamel projection β, and 3.3(d)(v) is the
  existence statement at every β. Part I says its README supports that proposition at no β, and the
  collection's term is about the one β it fixes by choice; this part supplies it at every β. The design
  checks that every route uses β only through Part I 1.3(a)–(b): additivity, β = id on ℤ², a positive
  multiple of β(z) in ℤ², β fixing lifts of torsion points, and φ unchanged under β. No definition of
  this part chooses β.
- **C7, choices and direction of supply.**
  - No definition uses a choice that changes the object. A tune is a datum (a family with properties);
    the deck, field(n), Fix(n), rate, the keys, the cutoff and the inflation are definitions; "prepare",
    "prime", the tower and "build" are existence statements. The Lean's choices (`choose` in the tower)
    sit inside proofs.
  - Suppliers come earlier in the merge order. ORDER.txt lists Part I at position 93, Part II at 173,
    GlobalAndLocalRegisters (626) and Part III (639); it does not list this part. The design job places
    it after Part III and after #9167's DeligneWeightsAndPurity §0.20. Part I must not cite this part
    (4.14(d) keeps its T3 status there), nor Part III (4.17(c) keeps its hypothesis).
  - No *Needs:* line names a consumer or EllipticCurveTorsorPoints.
- **C8, names.** The Conventions record each homonym once and keep the symbols apart within a section:
  - *rad*: the radicand of a base (Part I writes ρ); ρ_w is always the disc function.
  - *places*: write a place over a prime w, as Parts II–III do, and keep e_0, …, e_(r−1) for the unit
    vectors of ℤ^r (the filing writes e for both).
  - *a*: the coefficient of the curve; rename the injective homomorphism a : ℤ^r → T² (or → G in 1.1(a)).
  - *d*: the element of 1.1(b)(iv), the multipliers d_(i,p), the values d_x, the twist parameter of
    3.3(b), d = 1 + 16a + 64b in 3.3(d), and d = ℓ^k in 2.2(c) (Part I's job). At most one keeps d.
  - *N*: the level N of 2.2(c), the exponent N of 2.2(b)(ii)–(iii), and N_w.
  - *C*: the base's constant versus the constants of 1.1(a), (b)(ii), (e); *B*: the bicharacter of 1.1(d)
    versus the bound in {f ≤ B} and the polar B_f; *A*: the subfield of 2.2(b), the bilinear map of the
    gauge, the index [Aut : Fix(n₀)] of 2.2(c), and Part I's coefficients A, B of theta data.
  - *r*: the rank versus the transport ratio r(u, u′) (Part II 3.11); *β_g* of the filed route of
    1.1(c)(i) is Part II's Ω_g; *S*: shoots versus the fields S_k; *s*: the slack s_w, the scale of theta
    data, and σ(S(x)) in G2's route; *K, H, L*: subgroups of Aut in 2.2(a) versus fields.
  - Key, shoots, prepared, primed, planted, tune, deck, cutoff and inflation are the collection's names,
    each defined at first use.
- **C9, statuses.** 1.1, 2.2 and 3.3: T1, every statement restating a declaration proved by a closed
  term (C2). The filed "T1, given EllipticCurves Layer 3" for §3 becomes T1: the Hasse bound is pinned in
  Tau Ceti (C3). G1–G3: T1, argued here.
- **C10, the acceptance test (`Suggested.lean`).**
  - Headlines, each with `sorry`: 3.3(d)(v) at every β; G3; 1.1(a) (Mathlib only); G1 on Mathlib's
    points; 2.2(a)(vi) with 2.2(b)(v) for a tuned base; 3.3(d)(iii).
  - Import Part I's `Suggested` module (and Parts II–III's where they define what a headline needs); define
    nothing of theirs again. Part I's module at #9292 stops at `ThetaBase` and `ThetaBase.rank_bound`: it
    has no adequate field, environment, angle or matching. Define those as simple definitions transcribing
    Part I 4.13(b)–(c) and 4.14(a)–(c), each docstring naming Part I as their owner, unless Part I's module
    has gained them by then.
  - No sorry'd data and no `set_option`; import the Mathlib and Tau Ceti modules used, not all of Mathlib.

## Final targets

Each target is as filed (the whole statement is in `filed.md`, at the filed §), at the declarations of C2.
The Lean's are in OAI26lib EC.

**Layer 1 (filed §1).**

- **1.1.**
  - (a) For an abelian group G, an injective homomorphism j : ℤ^r → G and a quadratic f : ℤ^r → ℝ with
    finite sublevel sets, there are an additive u : G → ℝ^r and C ≥ 0 with f = ‖u∘j‖² and every point of
    ℝ^r within C of u(j(ℤ^r)); with (i) extension into divisible groups and (ii) vanishing at the keys.
    Filed Check: r = 1, f(x) = 4x².
  - (b) (i)–(vi) as filed, at the places of ℂ over primes.
  - (c) (i) fixed leads on a generated subgroup; (ii) lead(z)² = lead(w)² when [β(z)] = 0 and [z] = [w];
    (iii) tunes, the deck of level n, field(n), Fix(n), and their laws as filed.
  - (d) Shoots; prepared shoots exist for every injective j : ℤ^r → T² with rational values and every
    finite set of primes; keys; the gauge change by a bicharacter B : T² × T² → ℂ^× with prescribed
    diagonal values at the keys; primed shoots exist (for some theta model with the same a, b). Filed
    Check: the key e_i + e_j.
  - (e) Seed heights for planted shoots, as filed: δ_w = ρ_w and N_w = 0 over primes; N_g independent of
    the archimedean place g; finite sublevel sets of N_1; the Euclidean form with an additive
    v : T² → ℝ^r.
  - **(f) G2, the seed height is half the canonical height (argued here).** For planted S and x, with P′
    the point of W_(a,b)(ℚ) with the coordinates of [S(x)] (Part I 3.9(d), 4.12(a)):
    N_g([S(x)]) = ĥ(P′)/2 at every archimedean place g, ĥ Tau Ceti's canonical height over ℚ
    (`WeierstrassCurve.Affine.Point.heightO`). Route: the filed Known results of §1 (σ(S(x)) is a nonzero
    rational s with s² = den x(P′); 2N_1 differs from log max(|num|, den) of x(P′) by at most log C_geo;
    N_1(nP) = n²N_1(P); Tau Ceti's limit formula). So the finiteness clause of (e) is Northcott for ĥ
    over ℚ, and the Euclidean form is HeightsRationalPointsAndObstructionsPartII §5.1 on the subgroup of
    the P′ (Compare). What it gives the library: the collection's seed height is the classical one.
  - T1.
- **1.1a G1 (general statement, principle 3): multiples entering the disc over a locally compact field
  (argued here).** Let K be a field with a nonarchimedean absolute value whose closed unit ball is compact
  (for instance ℚ_p and its finite extensions), a, b ∈ K with |a|, |b| ≤ 1 and Δ = −16(4a³ + 27b²) ≠ 0 in
  K, and ρ the disc function of Part II 2.7a on Mathlib's points of y² = x³ + ax + b over K. Then every
  point P has a multiple nP, n ≥ 1, with ρ(nP) < 1: the quotient of the points by the subgroup
  {ρ < 1} (Part II 2.7a(i)) is torsion. Route: the filed route of 1.1(b)(vi), with Part II 2.7a(ii)–(iii)
  in place of 2.7(b)–(c) and compactness of the closed unit ball squared. 1.1(b)(vi) is the case K = ℚ_p,
  read through 1.1(b)(iii) and Part II 0.17(a); the design may route (b)(vi) through 1.1a. No
  minimality, residue field or characteristic hypothesis beyond Δ ≠ 0 (C3 for Tau Ceti's minimal case).

**Layer 2 (filed §2).**

- **2.2.** For a base with a tune on a finite index set, n, m ≥ 1, as filed:
  - (a) Growth: (i) the three m-step laws for g ∈ Fix(n); (ii) a subgroup fixing Γ_(nm) with index
    dividing [Aut : H]·m^(2#ι); (iii) [Aut : Fix(nm)] divides [Aut : H]·m^rate(ι); (iv) the case
    m | n; (v) [Aut : Fix(m)] ≠ 0; (vi) field(n) is a number field, Galois over ℚ, of degree
    [Aut : Fix(n)]; (vii) [Aut : Fix(n·m^j)] divides [Aut : Fix(n)]·m^(j·rate(ι)) for m | n. Filed Check:
    rate = 18 for two indices.
  - (b) Inertia: (i) the inertial criterion for unramifiedness in Part I 4.13(a)'s sense; (ii) roots of
    unity close to 1 at a place over p with |N|_w = 1 are 1 (the route uses only the ultrametric law, so
    the design may state it for every field with a nonarchimedean absolute value); (iii) the three laws
    of inertial automorphisms; (iv) for p ∉ 𝔅 with p ∤ n, an automorphism inertial for field(n) lies in
    Fix(n); (v) field(n) is unramified at every p ∉ 𝔅 with p ∤ n.
  - (c) Tower: the inflation of a base to D ≥ C is a base; some D gives, for every k, a subfield adequate
    for k (Part I 4.13(b)); hence an environment with the same a, b, r and radicand. Filed Check: ℓ = 11.
  - T1.

**Layer 3 (filed §3).**

- **3.3.**
  - (a) For a theta model and a good prime p, 2√p·cos θ_p = tr(p) (C5).
  - (b) (i) 4(d²a)³ + 27(d³b)² = d⁶(4a³ + 27b²); (ii) tr_(a,b)(p) = −Σ_x χ_p(x³ + ax + b) when (a, b) is
    smooth over 𝔽_p; (iii) tr_(d²a,d³b)(p) = χ_p(d)·tr_(a,b)(p) when (d²a, d³b) is smooth over 𝔽_p and
    p ∤ d; (iv) for a base with E.a = rad²a, E.b = rad³b and p ∉ 𝔅, 2√p·cos α_p = tr_(a,b)(p). Filed
    Check: p = 7, a = 0, b = 1, d = 3 (traces −4 and 4).
  - (c) (i) a prime p ≥ cutoff = 11 + |rad| + |4a³ + 27b²| is good, at least 11 and prime to rad;
    (ii) δ_w(P) ≥ 1/C for nonzero torsion P at a place over p ≤ C, when C ≥ C_geo; (iii) from primed seeds
    to an environment with the a, b of E, rank r and radicand rad; (iv) from an injective j : ℤ^r → T²
    with rational values (r ≥ 1, rad ≠ 0) to an environment with the a, b of E, rank r and radicand rad.
  - (d) For a, b ∈ ℤ with 4a³ + 27b² ≠ 0: (i) positive rank, with rank r and radicand 1; (ii) the point
    (d/4, d²/8) on y² = x³ + d²a·x + d³b for d = 1 + 16a + 64b; (iii) a nonzero point with x(P) = d/4,
    d odd, has infinite order; (iv) rank zero, through an environment of rank 1, radicand d, on (d²a, d³b);
    **(v) the existence statement of Part I 4.14(d) holds, at every Hamel projection β (headline; C6).**
    Filed Check: a = 0, b = 1, d = 65.
  - **(e) G3, environments for every elliptic curve over ℚ (argued here).** For every β, every elliptic
    curve E over ℚ and every r ∈ ℕ with r ≤ rk(E): the conclusion of Part III 4.17(c) holds at β, with no
    hypothesis; with Part III 4.17(d), the exceptional set can be taken to be 𝔅 together with the primes
    dividing Δ(W). Route: (d)(v) discharges the hypothesis of Part III 4.17(c). What it gives the library:
    the collection's environments, with the angles giving the Frobenius traces off a finite set, exist for
    every rational elliptic curve and every rank up to the point rank.
  - T1.

**Closing subsection (filed §4).** M1 §2.1 (p. 15), "Proof of Theorem 1.2" (p. 21) and Lemma 3.11 with its
proof (p. 32), in the design's own words, one line per filed difference (seven lines). No statement of M1
is a supplier.

## Suppliers

On main (each section opened at the content checkout, report):

- **EllipticCurves** Layer 3 (the Hasse bound), for 3.3(a), beside the pinned Tau Ceti declarations (C3).
- **DeligneWeightsAndPurity** §0.5(ii) (extension of embeddings into ℂ), for 2.2(b)(i); its §0.20 (v)–(vi)
  (#ℂ_p = 𝔠, isomorphisms extending two embeddings) is added by GlobalAndLocalRegisters' roadmap PR #9167
  (C4, C7).
- Compare only: AdelicImagesAndModularCurves §3.6; EllipticCurves §4.3(i);
  HeightsRationalPointsAndObstructions §§0.19, 0.24; HeightsRationalPointsAndObstructionsPartII §5.1.

The family (earlier in the merge order; ids per C1 and their READMEs):

- **EllipticCurveEnvironments** (Part I, roadmap PR #9292): 1.1(b); 1.3(a)–(b); 2.5 (σ, the gauge, lead);
  2.6(c); 3.9(a), (c)–(e); 3.10(a)–(d); 4.11(a)–(c); 4.12, with the route of (a); 4.13(a)–(d);
  4.14(a)–(e), (d) being the statement proved here.
- **EllipticCurveEnvironmentsPartII** (board package): 0.17(a), (c), (e); 2.7(a)–(d) and 2.7a; 2.8(a);
  3.11(a)–(c); 3.13; 4.14(a)–(c), (e).
- **EllipticCurveEnvironmentsPartIII** (board package, accepted): 1.1(a), (e), (f); 2.7; 2.9(a), (c)–(e);
  3.10; 4.17(c)–(d) for G3.

Mathlib and Tau Ceti (pinned): the declarations of C3, all found (report).

Additions requested of other roadmaps: none. The filing asks for none, and none is needed: every external
fact the routes use is pinned or stated by the roadmaps above.

## Consumers

Census from the full issue texts and the tree (report):

- **Within the family, none by *Needs:*.** Parts VI (#45857) and VII (#45858) each state that they use
  nothing of Parts IV and V. Parts VIII (#46817) and IX (#46987) name Part V only in their family
  overview ("proved in Part V §3(d)").
- **Statements this part discharges, without an edge back:** Part I 4.14(d) (T3 there), and the
  hypothesis of Part III 4.17(c).
- **End goals.** The collection's proofs on zeros and on rank import these files (the filing's "Why").
  RankAndOrderOfVanishing (#7620) §5.3 and ZerosOfEllipticLFunctions (#7622) do not name environments or
  this family today; a later roadmap that plans the collection's passage from environments to
  RankAndOrderOfVanishing §5.3 would cite 3.3(d)(v) or G3.

## Sources

- **OAI26BSD** (M1): OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed. Read from the authors'
  repository openai/math at commit 25d68c0, paper.pdf; Apache-2.0, author-page, certified (manifest).
  Locators: §2.1 (p. 15), "Proof of Theorem 1.2" (p. 21), Lemma 3.11 and its proof (p. 32). For the
  closing subsection only.
- **OAI26lib**: the formal library, lean/OAI/NumberTheory/RankCircuits/EC at commit 25d68c0; Apache-2.0,
  author-page, certified. Keyed by EC/Euclidean.lean; Rational, Tune, Prepare, SeedHeight, Growth,
  Inertia, Tower, Cos, Twist, BuildEnv, Existence, Hasse and Atlas were read through the service at the
  same commit. Cited by path and declaration (C2).
- No book or paper is needed; the classical facts come from Mathlib, Tau Ceti and the roadmaps cited. No
  text was missing, and no references request was written.

## Risks

- **The existence statement at every β** (C6). The collection proves it at its one chosen β. If a route
  uses more of β than Part I 1.3(a)–(b), the headline holds only at a fixed β; the design must check
  1.1(c)–(e), 2.2(a) and 3.3(c) for this.
- **Board-only suppliers.** Parts II and III are board packages, not roadmap PRs; Part I is a draft PR.
  Their ids (C1, Suppliers) follow their READMEs; if a port renumbers, follow it. The section check reports
  citations of board-only parts as UNRESOLVED until they have roadmap PRs; that is sequencing, not an
  error in this part.
- **DeligneWeightsAndPurity §0.20 lives in GlobalAndLocalRegisters' open PR #9167.** If it has not merged
  when the design is ported, cite it in Part I's title form, or route 2.2(b)(i) through Tau Ceti
  `TauCeti.IsAlgClosed.exists_ringEquiv_extend` with §0.5 and #ℂ_p = 𝔠 from Part I 4.11(a)'s route.
- **The acceptance test needs carriers Part I's module lacks** (C10): adequate fields, environments,
  angles and matching. Transcribing them in this part's `Suggested.lean` risks a second definition when
  Part I's module gains them; the docstrings must name Part I as owner, and the port should switch to
  Part I's names when they exist.
- **Long routes with explicit constants** (2.2(a), 2.2(c), 3.3(c)(iii)). The filed routes are complete,
  and the report records spot checks (rate(ι), the divisibility of the degree in the tower, the full level
  dividing N, the twist identity, the traces at p = 7, the point for a = 0, b = 1). The design must still
  write every inequality with its constants.
- **Notation** (C8). The filing reuses a, d, e, N, C, B, A, r, S and s across meanings; a README that
  keeps the filed letters will be ambiguous.
- **Machine-written, unrefereed sources.** The Lean was read as text and not built; the routes are
  self-contained from Mathlib, Tau Ceti and the cited roadmaps.

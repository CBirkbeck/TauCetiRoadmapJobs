<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37172#issuecomment-7805281062 -->
Red team round 2 pass b (claude) of 04139b3

Verdict: accepted

**Source independence:** 10 passages compared with 2 sources, none shared beyond forced formulas; largest share AAC26, 72 of 75 locators; contents compared with AAC26 (its folder structure): independent.

**Research link:** Layers 7–10 state the Hadamard cone of L² filtrations and the canonical filtration built in the Lean development AAC26 (Alpöge, Anonymous, Claude; readable edition Sutherland, 2026, unrefereed); Layer 6 extends Kleiner–Leeb (1997), Lemmas 2.4.2 and 2.4.4; 10.3 extends Harder–Narasimhan filtrations. Rests on the README and on both sources as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). One small correction and two format notes, none blocking. Every line of `packages/ContinuousRankLatticesAndFiltrationsPartII/README.md` (1326 lines) and of `Suggested.lean` (460 lines) was read, and every statement, route step and Check in the tables below was recomputed in this pass. The package makes no supplier addition (`additions.json` is empty) and declares no gap; the pull request changes only the package folder.

## Round 1: the earlier remarks at this head

Round 1 had no finding; its small corrections and format notes are checked here one by one.

| round-1 remark | repaired passage at this head | status | new error? |
| --- | --- | --- | --- |
| pass a C01: "7.2(b)" after "base" in two routes | route of 8.1(a): "Base 4.4 and 5.1(b), and 7.2(b) here."; route of 9.1(a): "by base 7.1, and 7.2(b) here." | repaired | none: base 7.2(b) at its head is m(x ∗ y) = m(x) + m(y), and what is used is this roadmap's 7.2(b) |
| pass a C02: Routes sentence names four suppliers | Conventions, Routes: "the cited sections of CATZeroSpaces, LengthSpacesAndPointedLimitsDictionary and ContinuousRankLatticesAndFiltrations" | repaired | none |
| pass a C03: K assumed nonempty and then characterised | 2.1 opening: "and K_n ⊆ X closed, convex and nonempty"; (a) "Let K ⊆ X be closed, convex and nonempty"; (b) "put K = ⋂_n K_n, which is closed and convex but may be empty" | repaired | none: half-planes v ≥ n give K = ∅ and d(0, p_n) = n; discs of radius 1 + 1/n give d((3, 0), p_n) = 2 − 1/n ≤ 2 |
| pass a C04: CATZeroSpaces 4.2 in the scope list but cited nowhere | 2.3(b): "The existence of a fixed point is the fixed point theorem CATZeroSpaces 4.2; new here are the bound d(q, x) ≤ r and the location of q"; 4.2 is in the needs line of 2.3, the Layer 2 Dependencies and the contracts | repaired | none: 4.2 on main is the bounded-orbit theorem, and d(g·x, x) ≤ r bounds the orbit by 2r |
| pass a C05 and pass b C01: terms attributed to the source | Conventions, Sources: "The terms geodesic point and opposite are the source's, and its box, written ⊞₂ there, is the box sum ⊞ here"; "bundles completeness and the existence of CN points for all pairs"; the version note of AAC26 in `sources.toml` reads likewise | repaired | none: the class at AAC26, SS/CAT0Geometry/IsCompleteCAT0.lean (line 17 of that file's extraction) extends completeness by an existential CN point; `box` and `⊞₂` are at lines 27–28 of RadialMetricAction.lean; `IsOpposite` is at line 42 of SS/L2Filtrations/TopComapBoundConstData.lean |
| pass a C06: who owns "ultralimits of filtrations" | Scope, base 11.4 bullet: "The ultralimits of filtrations that the base leaves to this roadmap are 6.3 for X_i = 𝔉(L_i) … and o_i = const_0"; "Not in this roadmap" gains the comparison with 𝔉 of the ultraproduct lattice | repaired | none: 7.2 makes each 𝔉(L_i) a Hadamard space with cone point const_0, so 6.3(a), (b) apply; the exclusion asks nobody for anything |
| pass a N01: Checks-only uses not marked | needs lines of 4.4, 6.2, 7.2, 8.1 and 10.3 end with "in the Checks only, …" | repaired | none |
| pass b N01: needs lines omit cited sections | 4.6: "4.1, 4.2, 4.4, 4.5"; 7.2 lists base 5.3; 9.2 lists base 4.2; 10.3 lists base 4.3 | repaired | none (two further omissions of the same kind are N01 below) |
| pass b N02: "the first step costs nothing" | route of 10.3(b): "The first step contributes a_0·(val(S) − val(S ⊓ h_(a_0))) = a_0·σ_(h,S)((−∞, a_0)) … it lies between ∫_(t<a_0) t dσ_(h,S)(t) and 0" | repaired | none: in the rank-two example with S = ℓ ≠ ℓ₀ and a_0 = −1 the term is −1/2, between −1 and 0 |

## C01 — The formal statement of 6.3(b) assumes Hadamard factors, and nothing in it uses completeness or CAT(0)

An implementer of `exists_isConeStructure_separationQuotient` will look for the step that uses `[∀ i, CompleteSpace (X i)]` and `[∀ i, IsCATZeroSpace (X i)]` and find none. The three clauses of its conclusion hold for pseudometric factors with cone structures. Coordinatewise scaling is admissible and well defined on classes because d(a·x_i, o_i) = a·d(x_i, o_i) (the axioms give a·o_i = o_i) and d(a·x_i, a·y_i) = a·d(x_i, y_i). The five fields of `IsConeStructure` are identities in distances and pass to 𝒰-limits. For the box sums, if `IsBoxSum (smul i) (x i) (y i) (u i)` holds on a member of 𝒰 with witnesses m_i, then z = x_i in the midpoint inequality gives d(x_i, m_i) ≤ d(x_i, y_i)/2, so the family equal to m_i there and to o_i elsewhere is admissible; the inequality multiplied by s_i² passes to the limit, and 2·m_i = u_i on that member. This is so because the Lean file states box sums as predicates; in the README, 6.3(b) needs CAT(0) only so that x ⊞ y exists as a point. The statement is true as it stands. Would either drop the two instance arguments from this declaration (and say in 6.3 that only the existence of the box sums uses the CAT(0) hypothesis), or leave it and say in its docstring that the hypotheses are those of the README's 6.3(b).

## N01 — Three lines of needs and contracts omit a section that the text beside them uses

7.2(b) states x ⊞ y = x ∗ y, and ⊞ is defined in 4.2, which the needs line of 7.2 (line 770) does not list; the route of 9.2(a) uses 1_⊥ = const_0, which is base 3.2, not on the needs line of 9.2 (line 965); the contract line for base 4.2, 4.3 (line 1313) says "Used in 8.1, Layer 9 and 10.3" while the needs line of 8.2 also lists base 4.2. All three are earlier sections, so no order changes.

## N02 — 6.2 says "pointed metric spaces" and its formal statements take pseudometric factors

`AdmissibleFamily` and `exists_pseudoMetricSpace_admissibleFamily` assume `[∀ i, PseudoMetricSpace (X i)]`, and 6.2(a) holds at that generality by the route written. One word in 6.2 ("pointed pseudometric spaces" for (a), metric for (b) if preferred) would make the two agree.

## Supplier citations

Every section is new, so every cross-roadmap item of every needs line was opened again at this head: CATZeroSpaces on main, ContinuousRankLatticesAndFiltrations ("base") at the head of its open pull request (6bd1b31), LengthSpacesAndPointedLimitsDictionary at the head of its open pull request.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | CATZeroSpaces 1.1 | yes | yes | (ii) ⇒ (i) on a complete pseudometric space |
| 2.1 | CATZeroSpaces 2.1 | yes | yes | Busemann convexity, pseudometric, t ∈ [0, 1], and uniqueness of segments |
| 2.1 | CATZeroSpaces 3.1 | yes | yes | `IsGeodesicallyConvexSet`, the body restated in Lean |
| 2.1 | CATZeroSpaces 3.3 | yes | yes | nearest points; Pythagoras with no completeness |
| 2.2 | CATZeroSpaces 3.2 | yes | yes | variance inequality for every real c; existence for complete F, c > 0 |
| 2.2 | CATZeroSpaces 3.3 | yes | yes | the remark d(p, p′) ≤ d(y, y′) |
| 2.2 | CATZeroSpaces 3.4 | yes | yes | (Σ w)·d(b, b′) ≤ Σ w_i·d(x_i, x′_i) |
| 2.3 | CATZeroSpaces 3.3 | yes | yes | as above |
| 2.3 | CATZeroSpaces 4.1 | yes | yes | unique circumcentre, with r(c)² + d(y, c)² ≤ r(y)² in its route |
| 2.3 | CATZeroSpaces 4.2 | yes | yes | bounded orbit gives a fixed point |
| 4.1 | CATZeroSpaces 1.3 | yes | yes | Reshetnyak in the form used: (z, 0, x, y) gives the line of 4.1(d) |
| 4.2 | CATZeroSpaces 2.1 | yes | yes | at t = 1/2 |
| 4.3 | CATZeroSpaces 2.1, 3.3 | yes | yes | two segments ending at v; Pythagoras |
| 5.1 | CATZeroSpaces 1.3 | yes | yes | ⇒ of the quadrilateral characterisation; ultrametric spaces in its Checks |
| 5.2 | CATZeroSpaces 3.2 | yes | yes | F = X on a geodesic pseudometric space, c = Σ w = 1 |
| 5.3 | CATZeroSpaces 1.3, 3.1, 3.3 | yes | yes | quadrilateral inequality; Pythagoras at v |
| 6.1 | CATZeroSpaces 6.1 | yes | yes | binary product and the remark on convex subsets |
| 6.1 | LengthSpacesAndPointedLimitsDictionary 2.1 | yes (open head) | yes | `Rescaled c X`, dilation of ratio c, complete exactly when X is |
| 6.2 | base 11.4 | yes (open head) | yes | Checks only; total ranks bounded on a member of 𝒰, so every family is admissible with o_i = ⊥ |
| 6.3 | CATZeroSpaces 1.1, 2.1 | yes | yes | |
| 7.1 | base 3.3, 4.4, 5.1 | yes | yes | 3.3(b) dilation; 4.4 scaling bullet; 5.1(c) |
| 7.1 | base 7.1, 7.2 | yes | yes | 7.2(a), 7.2(c) both moment identities |
| 7.1 | base 8.3 | yes | yes | finite-step x, y, every z |
| 7.2 | base 3.3, 4.4, 5.1, 5.3 | yes | yes | 3.3(a), (b); 5.1(b), (c); "d is a metric" |
| 7.2 | base 6.2, 6.4 | yes | yes | completeness; 6.4(a) |
| 7.2 | base 1.4(b) | yes | yes | Checks only |
| 8.1 | base 3.3, 4.3, 4.4, 5.1 | yes | yes | 4.3(c) gives ν([a, ∞) × (−∞, b)) = rel(x_a, y_b) |
| 8.1 | base 6.4 | yes | yes | Checks only: d² = 1/(3n²) |
| 8.2 | base 1.3, 3.1, 3.4 | yes | yes | 3.4 covers val-preserving maps (C = 1) and controlled maps |
| 8.2 | base 4.2, 5.1 | yes | yes | uniqueness of ν; d through integrals of rel |
| 8.2 | base 10.3, 12.1 | yes | yes | rank-preserving morphisms preserve rel, meets and mass |
| 9.1 | base 4.2, 4.3, 7.1 | yes | yes | 4.3(a), (d); μ_(x∗y) as the image of ν under s + t |
| 9.2 | base 1.3, 4.2, 4.3, 8.1 | yes | yes | 8.1(a), (b), (c); 4.3(e) |
| 10.1 | base 3.2, 4.4, 8.1 | yes | yes | shift; 8.1(b) |
| 10.2 | base 1.3 | yes | yes | 1.3(b), (c) |
| 10.3 | base 1.3, 3.1, 3.2, 4.3, 8.1 | yes | yes | 4.3(e) slice measures; 8.1(b), (c) |

Sections 1.1, 3.1, 4.4–4.6, 9.3 and 10.4 cite no other roadmap. The base's Downstream consumers list names exactly the sections cited here. Dependency check, as run:

```
depcheck: 39 roadmaps, 146 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

## Verified sound

**Counts.** 42 declarations of `Suggested.lean` read (19 theorems, 23 definitions and structures) and each compared, binder by binder, with its README statement and with the elaborated types supplied for this head (none has lost a binder; the file has no `variable` or `include` line); 30 README targets read with their routes; the Checks of all 30 sections read (138 bulleted lines, sub-items included), every one that states a value recomputed; 47 pinned declarations found in the files the contracts name (20 Tau Ceti, 27 Mathlib; `NNReal` is in `Mathlib/Basic/NNReal/Defs.lean` at the pin, as the contract says); 36 rows of sibling citations checked (table above); 3 KL97 locators verified on the printed pages (§2.4.2 begins on p. 131, Lemmas 2.4.2 and 2.4.4 are on p. 132: KL97 lines 652–697) and 10 AAC26 files opened in this pass (RadialMetricAction, IsCompleteCAT0, IsClosedConvexNonempty, DistLePow, FilterEqLim, ClosureGtProj, UnivEqProj, PolynomialMvPolynomial, the MU file CompleteSpace, and the declarations on opposites in TopComapBoundConstData and ValueEqZero). No Lean was run in this read-only pass. The ten base definitions restated have the bodies of the base's Lean file at its head (compared textually); the namespaces differ, and the base's theorem for finite-step x, y is `integral_mul_add_integral_mul_le` while 7.3 here is `integral_mul_add_integral_mul_le_supConv`, so no fully qualified name is declared twice.

**Headlines and padding.** The Summary's bullets give: unique geodesic points (1.1); homogeneity and superadditivity of the pairing (4.1(b), 4.2(b)); translation along an opposite pair (4.5(b)); the flat set through compatible pairs (4.6); the cube inequality, inductive means and three sets (5.1–5.3); ultralimits of Hadamard spaces and of cones (6.3, with 6.2(a)); the cone theorem and 7.3; opposite filtrations (9.1(a), 9.2); the canonical filtration with its least bound (10.3(b), (c)). Each is stated on the roadmap's carriers; none is absent or forced through a stand-in, and the module docstring names none as not statable. No declaration follows from the pinned libraries by one lemma: `TauCeti.IsGeodesicSegment.dist_sq_le` gives only the existence half of `existsUnique_isGeodesicPoint`. Every definition is used by a stated theorem. No sorry'd data, no `set_option`, no `lemma`, no `#check`, no line over 100 columns.

**Ownership.** Searched by object on main and at the open heads: ultralimits (operator-algebra ultrapowers only), Enflo type (only Enflo's Banach space in BanachSpaceTheory), inductive means (none), asymptotic cones and Euclidean cones (LengthSpacesAndPointedLimitsDictionary 2.4 and Layer 3, proper limits and the cone over a space, both named in Scope), Busemann functions (a mention in FirstPassagePercolationShapeTheorem). The pinned Tau Ceti has, on CAT(0) spaces, the class, strong convexity, Reshetnyak, Busemann convexity, uniqueness of segments, contractibility, uniqueness of quadratic barycentres and the consistency of empirical barycentres (`TauCeti/MeasureTheory/Measure/FrechetMean/Empirical.lean`, as the Scope says): none of this roadmap's targets.

**Adversarial pass: Lean declarations.** No `variable` block; every binder is in the signature.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `IsGeodesicPoint`, `existsUnique_isGeodesicPoint` | ℝⁿ; x = y; t = 0, 1; second point p′ | Apollonius identity; d(x, p)² ≤ 0; d(p, p′)² ≤ (1 − t)t²D² + t(1 − t)²D² − t(1 − t)D² = 0 | true | none |
| `IsGeodesicPoint.map` | projection ℝ² → ℝ; tripod collapse at t = 1/4 | (1, 0) ↦ 1; d(fx, fy) = 1 ≠ 2 and f(p) = o ≠ point at 1/4 | true; hypothesis needed | none |
| `IsConeStructure`, `basedPairing` | ℝⁿ; half-line; sup-norm plane; a·x = a²x; trivial action | a·o = o from the fields; ⟨x, y⟩ = 1/2, ⟨x/2, y⟩ = 1/8; abs(a² − b²) ≠ abs(a − b) | the fields fix the object | none |
| `IsConeStructure.basedPairing_smul_smul` | a ∈ [0, 1], a > 1, a = 0 | ⟨a·x, y⟩ ≥ a⟨x, y⟩ from 1.1(a) at z = y; a²⟨x, y⟩ ≥ a⟨y, a·x⟩ for the reverse; 1/8 ≠ 1/4 without CAT(0) | true | none |
| `IsBoxSum`, `IsConeStructure.basedPairing_add_le` | inner product; tripod cone, x, y, z at 1, 2, 1 | ‖m‖² = (‖x‖² + ‖y‖²)/2 − D²/4 both ways (CN at 0 and at 2·m); −3 ≤ −1 | true | none |
| `cancellationSet`, `IsConeStructure.boxSum_isometry_of_opposite` | ℝⁿ, x′ = −x; tripod legs 1, 2, z on leg 3 | ‖u ⊞ x′‖² = ‖z‖² + 2g(z), ⟨z, u⟩ + ⟨z, x′⟩ = ‖z‖² + g(z); g(z) = −2s off E | true | none |
| `IsFlatSet`, `IsConeStructure.exists_isFlatSet_of_compatible` | J empty; one pair on the tripod; pairs on legs (1, 2) and (1, 3) | K = {o} is flat; K = legs 1 ∪ 2; y′ on leg 3 has g = −2s, hypothesis fails | true | none |
| `sum_dist_sq_compl_le` | q = 0, 1, 2; ℓ¹ square; 3-point ultrametric | 0 ≤ 0 (one vertex, ∅ᶜ = ∅); 2d² = 2d²; 8 = 8; 16 > 8; 2 ≤ 8; induction step recounted (2·2^q diagonals, last-coordinate edges twice) | true | none |
| `sum_prod_mul_dist_sq_le` | ℝ, z = (0, 1), n = 1; reflection, y = 3; ι empty | 1/8 = V/2; 9/2; Σ w = 1 impossible; a_(k+1) ≤ (1 − t)²a_k + t²V with t = 1/(k + 2) | true | none |
| `IsGeodesicallyConvexSet`, `infDist_sq_le_add_of_nearest_mem` | axes; two-point B, y = (3, 1) | a² + e² both sides; 10 = 1 + 9; C is nonempty because B is and nearest points exist | true | none |
| `AdmissibleFamily`, `exists_pseudoMetricSpace_admissibleFamily` | principal 𝒰; s = 0 on a member; ℚ on ℕ | bounded on a member; one point; ℝ | true | N02 |
| `separationQuotient_admissibleFamily_hadamard` | principal 𝒰; countably complete 𝒰 with complete factors | X_(i₀); diagonal family with abs(s_i)·d(uⁿ_i, v_i) ≤ 2^(1−n) on B_n in both cases | true | none |
| `exists_isConeStructure_separationQuotient` | ℝ with o_i = i; pseudometric factors | 2·x_i = 2i at distance i from o_i, excluded by `hc` at `o i`; all three clauses without CAT(0) | true | C01 |
| restated base definitions (10), `constFiltration`, `filtrationDilation`, `oneStepFiltration`, `filtrationPairing` | base file; t = 0; S = ⊤ | same bodies; 0·x = const_0; `oneStepFiltration ⊤` = const_1 pointwise | agree | none |
| `isCATZeroSpace_squareIntegrableFiltration` | val(⊤) = 0; three lines of K² | one point; CN at z = 1_(ℓ₃): 1/4 ≤ 3/4 | true | none |
| `exists_isConeStructure_squareIntegrableFiltration` | two lines | ‖1_ℓ‖² = 1/2, pairing 0, 1_(ℓ₁) ∗ 1_(ℓ₂) = const_1 of norm² 1 | true | none |
| `integral_mul_add_integral_mul_le_supConv` | z = 1_(ℓ₃); X = ω, Y = ω², Z = X | 0 + 0 < 1/2; 1/3 + 1/4 on both sides | true | none |
| `supConv_eq_constFiltration_zero_iff` | 1_ℓ and shift_(−1)(1_(ℓ′)); ℓ′ = ℓ | masses 0, 1/2, 1/2, 0 at (1, 0), (1, −1), (0, 0), (0, −1); ν(Q(1, 0)) = 1/2 when ℓ′ = ℓ | true both ways | none |
| `integral_mul_add_integral_mul_eq_zero_iff` | S = ℓ, ℓ′, ℓ″ | integrand of D on (0, 1): 0, 0, −1/2; val(x_a) = val(⨆_(c>a) x_c) is μ_x({a}) = 0 | true | none |
| `IsClosedDegree` | chain with deg(u) = u, deg(1) = 0 | S_n = 1 − 1/n → 1 with deg → 1 > deg(1): fails, as intended | fixes the object | none |
| `existsUnique_canonicalFiltration` | deg = 0; deg = c·val; rank-two example; P = {0, K²}; B < 0 | const_0; const_c; jumps at ∓2, ‖h‖ = 2, pairings 1 and −1; const_0; `hB` unsatisfiable when val(⊤) > 0; both integrals of `degreeIntegral` converge for finite-step y because deg ⊥ = 0 | true | none |
| `degreeIntegral_le_mul_of_canonical` | y = const_(±1); P not containing ⊥, ⊤ | ±deg(⊤) ≤ ‖h‖·val(⊤)^(1/2); the values of a finite-step y include ⊤ and ⊥, where `h₃` and `hdeg` give equality | true | none |

**Adversarial pass: README targets not in the Lean file.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b), (c) | t = 1/2; t = 0 | unique metric midpoint; d(x, p) ≤ 0 | true | none |
| 1.2 | ℚ²; circle of length 4 at z = m + 2 | Cauchy bound → (D²/4 + D²/4)/2 − D²/4 = 0; 4 ≤ ((2 − a)² + a²)/2 − 1 ≤ 1 false | true | none |
| 2.1 | half-planes; discs; segments; nets | n unbounded; (1 + 1/n, 0) → (1, 0); (min(n, 5), 0) → (5, 0); routes use no countability | true | none |
| 2.2 | tripod, weights 1/3 | G(o) = 1, G(s) = 1 + (2s + 3s²)/3 | true | none |
| 2.3 | ±1 on ℝ; rotation by π/2; ℤ on ℝ | d(c, x) ≤ r(c) ≤ r(x) ≤ r; G(q) = d(q, y)² on Fix | true | none |
| 3.1 | speeds 1, 2, 0; tripod; ξ-reparametrisation | n; 2n; −d²/(2t) → 0; ∓s; f^ξ_t = ξ·f_(ξt); (c): c² − 2f_t after substitution | true | none |
| 4.1(a), (c)–(e) | half-line; Reshetnyak at (z, 0, x, y) | ⟨z, y⟩ − ⟨z, x⟩ ≤ ‖z‖·d(x, y); f_t(n) = ⟨z, n⟩ − ‖n‖²/(2t) | true | none |
| 4.2(a), (c)–(f) | tripod; general t | d(2·m, x)² = 2‖m‖² − ‖x‖² + D²/2; d(x, w)² ≤ t²D²; d(w, x ⊞ y)² ≤ ‖w‖² − ‖x ⊞ y‖² | true | none |
| 4.3 | half-line; tripod, t ≤ 1 and t ≥ 1 | derivative 2a‖p‖² − 2⟨z, p⟩ at a = 1; 2(1 − t), then 0; (1 + t)·(1 − τ)/(1 − σ) = 1 + s | true | none |
| 4.4 | three points; closure | ‖w‖² = ‖w′‖² = ⟨w, w′⟩; all terms with z cancel in (b) | true | none |
| 4.5(a), (c) | tripod | ⟨x, x′⟩ = −‖x‖²; ⟨u, x′ ⊞ y′⟩ = −‖u‖² | true | none |
| 6.1 | ι empty; one factor; ℓ¹ | one point; Σ(a_i + b_i)² ≤ d² forces a_i = b_i = d_i/2 | true | none |
| 6.2(b) | ℚ on ℕ; principal at ℚ | ℝ; ℚ; "not `CountableInterFilter`" is countable incompleteness for an ultrafilter | true | none |
| 7.1 | two lines; z = 1_(ℓ₃) | d(x, m)² = 1/4; CN defect M(z, w) − M(z, x) − M(z, y) = 1/2 | true | none |
| 8.1 | const_0, const_δ; x = 1_ℓ | δ·val(⊤)^(1/2); sector with d² = ((u − u′)² + (v − v′)²)/2 | true | none |
| 8.2 | three-point measure algebra → K³; doubling | 2/3 → 0, pairing 1/3 → 2/3; 2 → 4 = C·2; ⊤ ↦ ⊤ from equal mass | true | none |
| 9.1(b)–(d) | the two-line pair | val(x_0 ⊓ x′_0) = 1/2 = μ_x({0}); join of rank val(⊤); a ∈ (−t, s) for s + t > 0 | true | none |
| 9.2(c), (d), 9.3 | const_(±1); third line | E(const_1, const_(−1)) everything; 1/2 = 1/2 + 0; D(ℓ″) = −1/2 | true | none |
| 10.1 | 1_ℓ at a = 1/2 and a = 1 | 0, 1/4, −1/4, 0; 0, 0, −1/2, −1/2 | true | none |
| 10.2 | deg = 0; c·val; near-maximisers; a < b | max(0, −a·val(⊤)); kink at c; η·rd(S, T) ≤ f(a − η) + f(a + η) − 2f(a) + 2ε; F_a(S ⊔ T) + F_b(S ⊓ T) ≥ f(a) + f(b) | true | none |
| 10.3(a)–(c), routes | discretisation y; rank-two; √u on the chain | Σ_j δ·deg(h_(jδ)) ≥ δ²Σ(2j − 1)·val(h_(jδ)) = positive part of ‖y‖², mirror likewise; ∫_[b,∞) t dμ_h = b·val(h_b) + f(b); ∫ da/(4a) diverges | true | none |
| 10.4 | −∞ off a chain; −∞ on [1/2, 1) | h of 10.3; B = 2 is admissible there, and sup 1/2 of F_0 is not attained, so no h exists | true | none |

**Wrong models excluded.** Cone structure: the trivial action and a·x = a²x fail the two metric fields. Box sum: the midpoint without the factor 2 fails ‖x ⊞ 0‖ = ‖x‖. Busemann sign: b_γ(γ(s)) = c²s > 0. Canonical filtration: the filtration with a value outside P is excluded by the clause h_a ∈ P. Ultralimit cone: base points other than the cone points are excluded by `hc`.

## Not verifiable

- Whether `Suggested.lean` elaborates at this head: no Lean command was run; the elaborated types supplied for this head were read, not regenerated.
- AAC26: 24 of the 34 cited files were not opened in this pass (round 1 opened 31 of them); what the README says the ten opened files have was confirmed.
- LatticeSystemsWithRealScalingAndPlaces, RealisationOfMatrixRankFunctionals and ArithmeticTensorPricesPartII are board packages without a README at this head. The sentences about them under Downstream consumers and Scope were checked against their design records only: RealisationOfMatrixRankFunctionals lists the base as its one supplier; ArithmeticTensorPricesPartII lists CATZeroSpaces among six suppliers and none of this roadmap's other suppliers.
- Ownership against the open pull requests was checked through the search of their READMEs at the indexed heads, not by reading each roadmap.

## Source issues

- none

## Copyright, licences and scope

Wording: AAC26 is Lean code without prose, so the README's sentences cannot reproduce its wording; eight statements were set beside its declarations (1.1(a), the axioms of 4.1, the flat sets of 4.4, 5.1, the group-orbit form of 5.2, the lemma of 5.3, 2.3(b), 10.3(b)) and each is restated in mathematical prose under other names; what coincides is forced (the three cone axioms, the pairing formula, the midpoint inequality, the shape of the bound ID_deg(y) ≤ B·‖y‖). Two passages were set beside KL97: the definition of §2.4.2 against 6.2 (the README allows any index set and scales and uses a boundedness filter condition) and the proof of Lemma 2.4.2 against the route of 6.2(b), which shares the diagonal choice and no sentence, and treats the complete-factor case the source does not.

Arrangement: AAC26 is arranged as folders of files with machine-made names. Layers 1–5 all draw on one folder, Layers 7–10 each on three, and Layer 6 on a fourth; no layer corresponds to a folder. The layer order is forced by the needs lines (1.1 → 3.1 → 4.1 → 4.2 → 4.5 → 4.6; 1.2 and 4.1 → 7.2 → Layers 8–10).

Reuse: no table, figure or list is taken over.

Source independence: 10 passages compared with 2 sources, none shared beyond forced formulas; largest share AAC26, 72 of 75 locators; contents compared with AAC26 (its folder structure): independent.

Research link: Layers 7–10 state the Hadamard cone of L² filtrations and the canonical filtration built in the Lean development AAC26 (Alpöge, Anonymous, Claude; readable edition Sutherland, 2026, unrefereed); Layer 6 extends Kleiner–Leeb (1997), Lemmas 2.4.2 and 2.4.4; 10.3 extends Harder–Narasimhan filtrations. Rests on the README and on both sources as read.

## For the human reviewers

- **Scope.** 72 of 75 locators point to AAC26, a machine-written, unrefereed Lean repository of 2026 (`sources.toml`); the one refereed source, KL97, is a comparison for 6.2 and 6.3. No refereed source is cited for the headlines of Layers 4 and 7–10.
- **Licence.** AAC26 is recorded with `licence_class = "author-page"` and, in its version note, as Apache-2.0; the repository is A. V. Sutherland's edition of work by Alpöge, Anonymous and Claude (`sources.toml`).
- **Licence.** The hypothesis `hB` of `existsUnique_canonicalFiltration` and the fields of `IsConeStructure` have the shape of AAC26's SS/CAT0Geometry/FilterEqLim.lean (its final theorem) and RadialMetricAction.lean (its class); names and the rest of the statements differ.
- **Not tested.** Parts 1 and 2 of the copyright check covered 10 of the 34 AAC26 files in this pass.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "04139b3b06506c00a5b6b8325e674a533befde6a", "job": "RT-ContinuousRankLatticesAndFiltrationsPartII~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->

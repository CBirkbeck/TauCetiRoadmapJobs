<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37172#issuecomment-7803285603 -->
Red team round 1 pass a (claude) of 0d788a3

Verdict: accepted

**Source independence:** 10 passages compared with 2 sources, none shared beyond forced formulas; largest share AAC26, 30 of 32 section locators; contents compared with AAC26 (folder structure, 9 of its 34 cited files read): independent.

**Research link:** Layers 1–6 are Hadamard-space theory, with ultralimits as in Kleiner–Leeb (1997), §2.4.2; Layers 7–10 are the cone of L² filtrations and the canonical filtration used in the Lean development of Alpöge, Anonymous and Claude (2026, unrefereed); 10.3 extends Harder–Narasimhan filtrations. Rests on the README's sources and on KL97 and AAC26 as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; six small corrections and one format note, none blocking. No statement, Check, route or
Lean signature was found false, vacuous or unowned after recomputation (tables below). The package
makes no supplier addition and declares no gap.

## C01 — Two routes cite "7.2(b)" directly after the word "base", where the section meant is this roadmap's 7.2(b)

In the route of 8.1(a) ("Base 4.4, 5.1(b) and 7.2(b)", line 827) and in the route of 9.1(a) ("by
base 7.1 and 7.2(b)", line 913) a reader takes 7.2(b) for a section of
ContinuousRankLatticesAndFiltrations. That section, at the base's head, is the additivity of the
first moment, m(x ∗ y) = m(x) + m(y), which gives neither the pairing formula of 8.1(a) nor
‖w‖² = ∫ a² dμ_w for 9.1(a). What is used is 7.2(b) of this roadmap (pairing = M, norm² = second
moment); the `*Needs:*` lines of 8.1 and 9.1 are right (they list 7.2 of this roadmap and no base
7.2). Write "base 4.4 and 5.1(b), and 7.2(b) here" and "by base 7.1, and 7.2(b) here".

## C02 — The Conventions say every route is complete from four suppliers, but the route of 6.1(b) uses a fifth

The sentence on routes (line 47) names Mathlib, Tau Ceti, CATZeroSpaces and
ContinuousRankLatticesAndFiltrations. The route of 6.1(b) (line 628) rests on
LengthSpacesAndPointedLimitsDictionary 2.1 (the dilation and the completeness of the rescaled
space), as its `*Needs:*` line and the supplier contracts say. Add that roadmap to the sentence.

## C03 — The standing hypothesis of 2.1 makes K nonempty, and 2.1(b) then characterises when K is nonempty

The opening line of 2.1 (line 130) takes "K, K_n closed, convex and nonempty". In (b) the letter K
is redefined as the intersection of the K_n and the statement is "K is nonempty exactly when
d(x, p_n) is bounded" (line 133); read under the standing hypothesis this is an equivalence about a
set already assumed nonempty. The mathematics is right (the half-plane Check, K_n = {v ≥ n}, has
empty intersection and d(0, p_n) = n). Keep "nonempty" for the K of (a) and for the K_n, and
introduce the intersection in (b) with no standing assumption on it.

## C04 — The scope list says CATZeroSpaces 4.2 is used, and no section cites it; the existence half of 2.3(b) is that theorem

Under "Stated elsewhere and used here" the list for CATZeroSpaces has "circumcentres and the fixed
point theorem (4.1–4.2)" (line 1227). No `*Needs:*` line and no entry of the supplier contracts
cites 4.2; 2.3 cites 4.1 only. The first assertion of 2.3(b), that a group acting by isometries on a
Hadamard space with d(g·x, x) ≤ r has a fixed point, is CATZeroSpaces 4.2 (bounded orbit), and its
route is the route written there. What 2.3(b) adds is the bound d(q, x) ≤ r and that q lies in every
closed convex set containing the orbit; both need that the fixed point is the circumcentre, so the
route through 4.1 is right. Would say in 2.3(b) that existence is CATZeroSpaces 4.2 and that the
bound and the location are new (and add 4.2 to the `*Needs:*` line), or drop 4.2 from the scope list.

## C05 — "Box sum" and the symbol ⊞ are attributed to the source, which writes "box" and ⊞₂

The Conventions (line 49) say the terms geodesic point, box sum (with its symbol ⊞) and opposite are
the source's. In AAC26, SS/CAT0Geometry/RadialMetricAction.lean, the operation is named `box` and its
infix symbol is ⊞₂ (AAC26 lines 27–28 of that file's extraction); "geodesic point" and "opposite" are
its words (`geodesicPoint` in IsClosedConvexNonempty.lean, `IsOpposite` in
TopComapBoundConstData.lean). Say "box (here box sum, ⊞ for its ⊞₂)", or say that the name box sum
is this roadmap's.

## C06 — The base roadmap assigns "ultralimits of filtrations" to this roadmap, and this README does not say whether it states them

The scope section of ContinuousRankLatticesAndFiltrations, at its head, lists as belonging to this
roadmap "Hadamard spaces and cones over them, the CAT(0) cone of L² filtrations, functional calculus,
opposite filtrations, the canonical filtration of a supermodular degree, and ultralimits of
filtrations". Here 6.2–6.3 treat ultralimits of Hadamard spaces and cones in general, the Check of
6.2 identifies the metric of the base's ultraproduct lattice (base 11.4) as an instance, and the
scope section says no second carrier is built; nothing says what happens to the cones 𝔉(L_i). A
reader of the two roadmaps cannot tell who owns the comparison of the ultralimit of the 𝔉(L_i) with
𝔉 of the ultraproduct lattice. Add one sentence to the scope section: 6.3(b) with X_i = 𝔉(L_i) and
o_i = const_0 gives the ultralimit of the cones of filtrations as a Hadamard cone, and its comparison
with 𝔉 of the ultraproduct of base 11.4 is not stated in either roadmap.

## N01 — The Checks of 6.2 and 7.2 use base 11.4 and base 1.4(b), which their `*Needs:*` lines do not list

The supplier contracts list both as "used in the Checks"; the `*Needs:*` lines of 6.2 (line 669) and
7.2 (line 770) could mark them the same way ("base 11.4, Checks only").

## Verified sound

Counts: 42 Lean declarations read (19 theorems, 23 definitions), 30 README targets read (all of
Layers 1–10, every line of both files), 102 Check items read and every one that states a value recomputed, 47 pinned declarations opened (27
Mathlib, 20 Tau Ceti), 46 cross-roadmap citations checked, 12 source locators verified (KL97: 3;
AAC26: 9 files).

Dependency check, as run:

    depcheck: 39 roadmaps, 146 edges, 0 problem(s)

No UPWARD or CYCLE line. CATZeroSpaces is on main; ContinuousRankLatticesAndFiltrations and
LengthSpacesAndPointedLimitsDictionary are open new roadmaps earlier in the merge order (positions
6 and 487 against 497). The pull request changes only the package folder; `additions.json` is empty.

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | CATZeroSpaces 1.1 | yes (main) | yes | (ii) ⇒ (i) on a complete pseudometric space |
| 2.1 | CATZeroSpaces 2.1 | yes | yes | Busemann convexity, with uniqueness of segments |
| 2.1 | CATZeroSpaces 3.1 | yes | yes | `IsGeodesicallyConvexSet`, same body as restated in Lean |
| 2.1 | CATZeroSpaces 3.3 | yes | yes | nearest points; Pythagoras, no completeness |
| 2.2 | CATZeroSpaces 3.2 | yes | yes | variance inequality; existence on complete convex sets |
| 2.2 | CATZeroSpaces 3.3 | yes | yes | remark: nearest points move by at most d(y, y′) |
| 2.2 | CATZeroSpaces 3.4 | yes | yes | `sum_mul_dist_le_of_isMinOn` |
| 2.3 | CATZeroSpaces 3.3 | yes | yes | |
| 2.3 | CATZeroSpaces 4.1 | yes | yes | unique circumcentre of a nonempty bounded set; see C04 |
| 4.1 | CATZeroSpaces 1.3 | yes | yes | Reshetnyak, pseudometric; (z, 0, x, y) gives line 301 |
| 4.2 | CATZeroSpaces 2.1 | yes | yes | |
| 4.3 | CATZeroSpaces 2.1, 3.3 | yes | yes | |
| 5.1 | CATZeroSpaces 1.3 | yes | yes | quadrilateral inequality; ultrametric case is in its Checks |
| 5.2 | CATZeroSpaces 3.2 | yes | yes | geodesic space, F = X, c = Σ w = 1, no completeness |
| 5.3 | CATZeroSpaces 1.3, 3.1, 3.3 | yes | yes | |
| 6.1 | CATZeroSpaces 6.1 | yes | yes | binary product only; the finite product is new here |
| 6.1 | LengthSpacesAndPointedLimitsDictionary 2.1 | yes (open head) | yes | dilation of ratio c; complete exactly when X is |
| 6.3 | CATZeroSpaces 1.1, 2.1 | yes | yes | |
| 7.1 | base 3.3, 4.4, 5.1, 7.1, 7.2, 8.3 | yes (open head) | yes | 5.1(c), 7.2(a), 7.2(c), 8.3 as used |
| 7.2 | base 3.3, 4.4, 5.1, 6.2, 6.4 | yes | yes | 3.3(a), (b); 6.4(a) |
| 8.1 | base 3.3, 4.3, 4.4, 5.1 | yes | yes | 4.3(c) in (f); see C01 |
| 8.2 | base 1.3, 3.1, 3.4, 4.2, 5.1, 10.3, 12.1 | yes | yes | 12.1: meets, joins and mass preserved |
| 9.1 | base 4.2, 4.3, 7.1 | yes | yes | 4.3(a), 4.3(d); see C01 |
| 9.2 | base 1.3, 4.3, 8.1 | yes | yes | 8.1(a), (b), (c); 4.3(e) gives σ ≤ μ |
| 10.1 | base 3.2, 4.4, 8.1 | yes | yes | |
| 10.2 | base 1.3 | yes | yes | 1.3(b), (c) |
| 10.3 | base 1.3, 3.1, 3.2, 8.1 | yes | yes | 8.1(b) with M(1_⊤, x) = m(x); 8.1(c) |

Sections 1.1, 3.1, 4.4–4.6, 6.2, 7.3, 9.3 and 10.4 cite no other roadmap. The ten definitions of
the base restated in `Suggested.lean` have, line for line, the bodies of the base's file at its head;
the namespaces differ, so no fully qualified name is declared twice. Comparison citations checked:
SlopesOfHermitianVectorBundles §§3.1–3.3 and DiophantineApproximationAndTranscendence §2.5 exist on
main with the subjects named; CATZeroSpaces names the boundary at infinity and laws of large numbers
as untreated; the "radial action" of IntegrableSystems is its action variable.

### Ownership

Searched by object, on main and at the open heads: ultralimits of metric spaces (only operator-algebra
ultrapowers and Gromov–Hausdorff asymptotic cones elsewhere), Enflo type and the cube inequality
(none), inductive means (none), finite L² products of CAT(0) spaces (CATZeroSpaces has the binary
one, cited), geodesic points (none), rescaled spaces (LengthSpacesAndPointedLimitsDictionary 2.1,
cited). The pinned Tau Ceti has, on CAT(0) spaces, the class, strong convexity, Reshetnyak, Busemann
convexity, uniqueness of segments, contractibility and uniqueness of quadratic barycentres: none of
this roadmap's targets. No library near-match is a statement of the file.

### Headlines and padding

Headlines of the README: 1.1(a); 4.1(b), 4.2(b), 4.5(b), 4.6; 5.1, 5.2, 5.3; 6.2(a), 6.3(a), 6.3(b);
7.2(a), 7.2(b), 7.3; 9.1(a), 9.2(a)–(b); 10.3(b), 10.3(c). Each is stated in `Suggested.lean`, on the
roadmap's carriers, and the module docstring names none as not statable. No declaration follows by
one tactic or one library lemma, restates a definition, or mirrors a Check; every definition is used
by a stated theorem. No sorry'd data, no `set_option`, no `lemma`, no `#check`, no line over 100
columns; 19 `sorry`, one per theorem.

### The adversarial pass: Lean declarations

Context for all: no `variable` block; every binder is in the signature. The elaborated type of
each declaration was compared with its README statement; none lost a binder.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `existsUnique_isGeodesicPoint` | ℝⁿ; x = y; t = 0, 1; uniqueness in general | identity of Apollonius; at x = y, d(x, p)² ≤ 0; second point p′: d(p, p′)² ≤ (1−t)t²D² + t(1−t)²D² − t(1−t)D² = 0 | true | none |
| `IsGeodesicPoint.map` | projection ℝ² → ℝ; tripod collapse | (1, 0) ↦ 1 = midpoint of 0, 2; collapse: d(fx, fy) = 1 ≠ 2 and f(p_(1/4)) = o ≠ p_(1/4)(o, y), so the hypothesis is needed | true | none |
| `IsConeStructure` | ℝⁿ; half-line; sup-norm plane; a·x = a²x | a·o = o follows; sup norm: ⟨x, y⟩ = 1/2, ⟨x/2, y⟩ = 1/8; a² action: abs(a² − b²) ≠ abs(a − b) | definition fixes the object | none |
| `IsConeStructure.basedPairing_smul_smul` | sup-norm plane without CAT(0); a = 0; a > 1 | 1/8 ≠ 1/4 without CAT(0); with it, ⟨a·x, y⟩ ≥ a⟨x, y⟩ from 1.1(a) at z = y and ≤ from the swapped pair | true | none |
| `IsConeStructure.basedPairing_add_le` | inner product; tripod cone, x, y, z at 1, 2, 1 on three legs | equality; −1 + (−2) = −3 ≤ −1 = ⟨z, x ⊞ y⟩ | true | none |
| `IsConeStructure.boxSum_isometry_of_opposite` | ℝⁿ with x′ = −x; tripod, x, x′ on legs 1, 2 | E = legs 1 ∪ 2, a line; ‖(z ⊞ x) ⊞ x′‖² = ‖z‖² + 2g(z) = ‖z‖² | true | none |
| `IsFlatSet`, `IsConeStructure.exists_isFlatSet_of_compatible` | J empty; one pair on the tripod; incompatible pairs on legs (1, 2), (1, 3) | J empty: K = {o} serves; one pair: K = legs 1 ∪ 2; y′ on leg 3 has g = −2s ≠ 0, so hypothesis fails | true | none |
| `sum_dist_sq_compl_le` | q = 0, 1, 2; ℓ¹ square; three-point ultrametric | 0 ≤ 0; 2d² ≤ 2d²; 8 ≤ 8; ℓ¹: 16 > 8 and 4 + 4 > 4, hypothesis fails; ultrametric: 2 ≤ 8 | true | none |
| `sum_prod_mul_dist_sq_le` | ℝ, z = (0, 1), w = (1/2, 1/2), n = 0, 1; recursion | V = 1/4; n = 1: 1/8 = V/2; a_(k+1) ≤ ((k+1)/(k+2))² a_k + V/(k+2)² | true | none |
| `IsGeodesicallyConvexSet`, `infDist_sq_le_add_of_nearest_mem` | axes of ℝ²; two-point B; C nonempty? | a² + e² both sides; y = (3, 1): 10 = 1 + 9; C contains a projection since B ≠ ∅, so `infDist y ∅ = 0` does not occur | true | none |
| `AdmissibleFamily`, `exists_pseudoMetricSpace_admissibleFamily` | principal 𝒰; s = 0 on a member; ℚ along nonprincipal 𝒰 on ℕ | `IsBoundedUnder (· ≤ ·)` is "bounded on a member"; limits exist in a compact interval; one point; ℝ | true | none |
| `separationQuotient_admissibleFamily_hadamard` | principal 𝒰 at i₀ with s = 1; s_(i₀) = 0; measurable-cardinal case | X_(i₀); one point; complete factors cover every 𝒰 (route of 6.2(b), second case) | true | none |
| `exists_isConeStructure_separationQuotient` | ℝ with o_i = i (not cone points) | 2·x_i = 2i at distance i from o_i: hypothesis `hc` at `o i` is what excludes it | true | none |
| restated base definitions (10), `constFiltration`, `filtrationDilation`, `oneStepFiltration` | compared with the base's file; t = 0 | same bodies; 0·x = const_0 as base 3.3(b) | agree | none |
| `isCATZeroSpace_squareIntegrableFiltration` | val(⊤) = 0; measure algebra; K² | one point; L²; CN at z = 1_(ℓ₃): 1/4 ≤ 3/4 | true | none |
| `exists_isConeStructure_squareIntegrableFiltration` | two lines of K² | ‖1_ℓ‖² = 1/2, ⟨1_(ℓ₁), 1_(ℓ₂)⟩ = 0, 1_(ℓ₁) ∗ 1_(ℓ₂) = const_1 of norm² 1 = 1/2 + 1/2 + 0 | true | none |
| `integral_mul_add_integral_mul_le_supConv` | z = 1_(ℓ₃); X = ω, Y = ω², Z = X | 0 + 0 < 1/2; 1/3 + 1/4 = 7/12 | true | none |
| `supConv_eq_constFiltration_zero_iff` | x = 1_ℓ, x′ = shift_(−1)(1_(ℓ′)); ℓ′ = ℓ; val(⊤) = 0 | ν = (δ_(1,−1) + δ_(0,0))/2; ℓ′ = ℓ gives ν(Q(1, 0)) = 1/2; zero measure, both sides hold | true, both directions | none |
| `integral_mul_add_integral_mul_eq_zero_iff` | S = ℓ, ℓ′, ℓ″ in the same example; atoms a = 0, 1 | D = 0, 0, −1/2; join condition fails for ℓ″ at a = 1/2; `val (x a) = val (⨆ c > a, x c)` is μ_x({a}) = 0 | true | none |
| `IsClosedDegree` | chain [0, 1] with deg(u) = u, deg(1) = 0 | fails closedness, sup F₀ = 1 not attained: the wrong model is excluded | definition fixes the object | none |
| `filtrationPairing`, `existsUnique_canonicalFiltration` | deg = 0; deg = c·val, c < 0; rank-two example; P = {0, K²}; val(⊤) = 0; B < 0 | h = const_0; h = const_c, ‖h‖ = abs(c)·val(⊤)^(1/2); h_a = K², ℓ₀, 0 with jumps at ∓2, m(h) = 0, pairings 1 and −1, ‖h‖ = 2; h = const_0; one filtration; hypothesis `hB` unsatisfiable when val(⊤) > 0 | true; bound max(B, 0) from ‖y‖² ≤ ID ≤ B‖y‖, telescoped on both half-lines | none |
| `degreeIntegral_le_mul_of_canonical` | const_(±1); rank-two example | ±deg(⊤) ≤ ‖h‖·val(⊤)^(1/2); ID ≤ ⟨y, h⟩ ≤ 2‖y‖ | true | none |

### The adversarial pass: README targets not in the Lean file

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(b), (c) | segment points; t = 0 | (c): d(p, p_t)² ≤ 0 | true | none |
| 1.2 | ℚ² ⊆ ℝ²; X = ℚ²; circle of length 4 | Cauchy bound → D²/4 + … − D²/4 = 0; circle: 4 ≤ 1 false | true | none |
| 2.1 | half-planes; discs; segments; arc in a circle | d(0, p_n) = n unbounded; (1 + 1/n, 0) → (1, 0); (min(n, 5), 0) → (5, 0) | true | C03 (wording) |
| 2.2 | tripod, uniform ends | G(o) = 1, G(s) = 1 + (2s + 3s²)/3 | true | none |
| 2.3 | ±1 on ℝ; rotation by π/2; ℤ on ℝ | barycentre 0 = proj; r = 6 gives d ≤ 3; no fixed point without r | true | C04 |
| 3.1 | line, speed 2, plane, tripod, c = 0 | n; 2n; a; ∓s; 0; inequality an equality in each | true; sign fixed by b_γ(γ(s)) = c²s | none |
| 4.1(a), (c)–(e) | half-line; Reshetnyak for (z, 0, x, y) | f_t(n) = ⟨z, n⟩ − ‖n‖²/(2t) | true | none |
| 4.2(a), (c)–(f) | tripod cone | ‖x ⊞ y‖² = 1 = 1 + 4 − 4; d(x, x ⊞ y) = 2; d(x, w)² = t²d² | true | none |
| 4.3 | tripod, t ≤ 1 and t ≥ 1; half-line | 2(1 − t) then 0; ⟨z, p⟩ = 9 = ‖p‖² | true | none |
| 4.4 | open half-line; two legs; three legs | lacks 0; flat; 0 ≠ −2 | true | none |
| 4.5(a), (c) | tripod | opposites on legs 2 and 3: not unique; ⟨u, x′ ⊞ y′⟩ = −‖u‖² | true | none |
| 6.1 | ι empty; one factor; ℓ¹ | one point; Σ(a_i + b_i)² ≤ d² forces a_i = b_i = d_i/2 | true | none |
| 6.2(b) | ℚ on ℕ; principal at ℚ; diagonal v | ℝ, complete; ℚ, not; abs(s_i)·d(uⁿ_i, v_i) ≤ 2^(1−n) on B_n | true | none |
| 7.1 | two lines; measure algebra | d(x, m)² = 1/4; CN defect = M(z, w) − M(z, x) − M(z, y) = 1/2 | true | none |
| 8.1 | const_0, const_δ; uniform; x = 1_ℓ | d = δ·val(⊤)^(1/2); 1/(3n²); ((u − u′)² + (v − v′)²)/2 | true | C01 |
| 8.2 | three-point measure algebra → K³; doubling | d² = 2/3 → 0, pairing 1/3 → 2/3; 2 → 4 = C·2 | true | none |
| 9.1(b)–(d) | same two-line pair; X, −X | x₀ ⊓ x′₀ = ℓ′ of rank 1/2 = μ_x({0}); join has rank val(⊤) | true | C01 |
| 9.2(c), (d), 9.3 | const_(±1); third line | E = everything; shift_1(x′) = 1_(ℓ′); 1/2 = 1/2 + 0; D(ℓ″) = −1/2 | true | none |
| 10.1 | x = 1_ℓ, a = 1/2, 1 | 0, 1/4, −1/4, 0; at the atom: 0, 0, −1/2, −1/2 | true | none |
| 10.2 | deg = 0; deg = c·val; near-maximisers | f = max(0, −a·val(⊤)); kink at c; η·rd(S, T) ≤ f(a − η) + f(a + η) − 2f(a) + 2ε | true (the README's 4ε is weaker and suffices) | none |
| 10.3(a), integral of f, Checks | u^(1/2) on the chain | h_a = 1/(4a²), ∫ a·val(h_a) diverges | true | none |
| 10.4 | −∞ off a chain; deg = −∞ on [1/2, 1) | h as in 10.3; sup 1/2 not attained | true | none |

Wording and arrangement: the README's prose was set beside the nine AAC26 files opened and KL97
§2.4.2. AAC26 is Lean code without prose; what coincides is forced (the three cone axioms, the
pairing formula, the inequality of 1.1(a)). The route of 6.2(b) is a diagonal choice, as is the
four-line proof of KL97 Lemma 2.4.2, but shares no sentence with it and treats two cases the source
does not. AAC26 is arranged as folders of files; Layers 1–5 all draw on one folder and Layers 7–10 on
three, so no layer corresponds to a unit of the source.

Source independence: 10 passages compared with 2 sources, none shared beyond forced formulas; largest share AAC26, 30 of 32 section locators; contents compared with AAC26 (folder structure, 9 of its 34 cited files read): independent.

Research link: Layers 1–6 are Hadamard-space theory, with ultralimits as in Kleiner–Leeb (1997), §2.4.2; Layers 7–10 are the cone of L² filtrations and the canonical filtration used in the Lean development of Alpöge, Anonymous and Claude (2026, unrefereed); 10.3 extends Harder–Narasimhan filtrations. Rests on the README's sources and on KL97 and AAC26 as read.

## Not verifiable

- AAC26: 25 of the 34 cited files were not opened; the nine opened (RadialMetricAction,
  IsClosedConvexNonempty, DistLePow, MaxBound, FilterEqLim, ProdMkLeftHn, TopComapBoundConstData,
  MU CompleteSpace, IioBotMem) contain what the README says of them. The parenthetical remarks on
  what the other files "have" were not checked.
- The sentence that ArithmeticTensorPricesPartII treats Busemann-convex price pseudometrics and
  shares only CATZeroSpaces as a supplier (scope section): that roadmap's text was not among the
  files available; it is not cited as a supplier.
- The statements about LatticeSystemsWithRealScalingAndPlaces and
  RealisationOfMatrixRankFunctionals under "Downstream consumers": both are board packages without a
  README at this head. They are named as planned, not as owners or suppliers.
- No Lean was run in this pass: padding and truth were judged by reading the definitions and the
  pinned libraries, and the elaborated types were read, not regenerated.

## Source issues

- none

## For the human reviewers

- **Scope.** The main source, AAC26, is a machine-written, unrefereed Lean development (`sources.toml`, version note). The filtration-strand headlines (7.2, 9.1–9.2, 10.3) are stated in no refereed source the README cites; KL97 covers only the classical case of 6.2–6.3.
- **Licence.** AAC26 is recorded as Apache-2.0. `IsConeStructure`, `IsFlatSet` and `existsUnique_canonicalFiltration` have the statement shape of its `RadialMetricAction`, `SmulBoxMatrixInfixlData` and `SublatticeBotMemTopMemIioData.filterEqLim` (repository AndrewVSutherland/alpoge-anon-claude, files RadialMetricAction.lean, FilterEqLim.lean), under other names.
- **Not tested.** Parts 1 and 2 of the copyright check covered 9 of the 34 AAC26 files the README cites.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0d788a3c852e23407225cc870f14214197236627", "job": "RT-ContinuousRankLatticesAndFiltrationsPartII~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->

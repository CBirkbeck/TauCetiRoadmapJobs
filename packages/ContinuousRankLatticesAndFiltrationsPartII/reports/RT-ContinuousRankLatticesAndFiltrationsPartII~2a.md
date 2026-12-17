<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37172#issuecomment-7805100078 -->
Red team round 2 pass a (claude) of 04139b3

Verdict: accepted

**Source independence:** 9 passages compared with 2 sources, none shared beyond forced formulas; largest share AAC26, 72 of 75 locators; contents compared with AAC26 (its folder structure, 10 of its 34 cited files opened): independent.

**Research link:** Layers 1–6 extend Hadamard-space theory, with ultralimits as in Kleiner–Leeb (1997), §2.4.2; Layers 7–10 state the cone of L² filtrations and the canonical filtration of the Lean development of Alpöge, Anonymous and Claude (2026, unrefereed), whose finite-dimensional case is the Harder–Narasimhan filtration. Rests on the README's sources and on KL97 and AAC26 as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; one small correction and two format notes, none blocking. This is the second round. Every
remark of the first round is repaired at this head (table below) and no repair introduced an error.
The whole of `packages/ContinuousRankLatticesAndFiltrationsPartII/README.md` (1326 lines) and of
`Suggested.lean` (460 lines) was read again and every statement, route step and Check that states a
value was recomputed; no statement, Check, route or Lean signature was found false, vacuous or
unowned. The package makes no supplier addition (`additions.json` is empty) and states no gap. The
pull request changes only the package folder.

## The repairs of round 1

| round-1 remark | repaired passage at this head | status |
|---|---|---|
| pass a, C01: "7.2(b)" after "base" in two routes | route of 8.1(a), line 827: "Base 4.4 and 5.1(b), and 7.2(b) here."; route of 9.1(a), line 913: "by base 7.1, and 7.2(b) here." | repaired |
| pass a, C02: a fifth supplier of the routes | Conventions, line 47: "the cited sections of CATZeroSpaces, LengthSpacesAndPointedLimitsDictionary and ContinuousRankLatticesAndFiltrations" | repaired |
| pass a, C03: K assumed nonempty and then characterised | 2.1, line 130: "K_n ⊆ X closed, convex and nonempty"; (a), line 132: "Let K ⊆ X be closed, convex and nonempty"; (b), line 133: "put K = ⋂_n K_n, which is closed and convex but may be empty" | repaired; half-planes v ≥ n: K = ∅, d(0, p_n) = n |
| pass a, C04: CATZeroSpaces 4.2 in the scope list and cited nowhere | 2.3(b), line 194: "The existence of a fixed point is the fixed point theorem CATZeroSpaces 4.2; new here are the bound d(q, x) ≤ r and the location of q"; needs line 208 and Dependencies line 225 list 4.2; contract line 1299 | repaired; CATZeroSpaces 4.2 on main is the bounded-orbit theorem, and d(g·x, x) ≤ r bounds the orbit |
| pass a, C05 and pass b, C01: "box sum", ⊞ and the class shape attributed to the source | Conventions, lines 49–50: "its box, written ⊞₂ there, is the box sum ⊞ here"; "bundles completeness and the existence of CN points for all pairs"; the version note of AAC26 in `sources.toml` reads the same | repaired; AAC26, RadialMetricAction.lean, lines 27–28 of its extraction: `box`, `⊞₂` |
| pass a, C06: ultralimits of filtrations | scope, line 1244: "are 6.3 for X_i = 𝔉(L_i), which are Hadamard spaces with cone structures by 7.2, and o_i = const_0"; line 1251 excludes the comparison with base 11.4 | repaired; 6.3(b) needs o_i = cone point, and const_0 is the cone point of 7.2(b) |
| pass a, N01: Checks-only suppliers in the needs lines | needs lines of 4.4 (418), 6.2 (669), 7.2 (770), 8.1 (835), 10.3 (1116): "in the Checks only, …" | repaired |
| pass b, N01: needs lines of 4.6 and 7.2 | 4.6, line 491: "4.1, 4.2, 4.4, 4.5."; 7.2, line 770, lists base 5.3; also 9.2 (965) lists base 4.2 and 10.3 (1116) base 4.3 | repaired; see N01 below for one line the same sweep missed |
| pass b, N02: "the first step costs nothing" | route of 10.3(b), line 1105: "The first step contributes a_0·(val(S) − val(S ⊓ h_(a_0))) = a_0·σ_(h,S)((−∞, a_0)) … it lies between ∫_(t<a_0) t dσ_(h,S)(t) and 0." | repaired; for t < a_0 < 0, ∫_(t<a_0) t dσ ≤ a_0·σ((−∞, a_0)) ≤ 0; rank-two example, S = ℓ, a_0 = −1: −1 ≤ −1/2 ≤ 0 |

## C01 — The scope says 10.3 recovers the Harder–Narasimhan series of Tau Ceti in its Checks, and the Checks treat one lattice of rank two

A reader of the scope section (line 1243: "10.3 recovers them in its Checks, without importing
them") expects a comparison of the canonical filtration with `TauCeti.RankDegree` and its
Harder–Narasimhan series in general. What the Checks of 10.3 contain (line 1130) is the single
example of the subspaces of K² with the degree 0, 1, −1, 0: there the jumps ±2 of h are rank(⊤) = 2
times the slopes ±1 of the series 0 ⊂ ℓ₀ ⊂ K², which I recomputed (F_a takes the values 0, 1 − a/2,
−1 − a/2, −a, so h_a = K², ℓ₀, 0 with changes at −2 and 2; slopes (1 − 0)/1 and (0 − 1)/1 for the
rank dim). No statement of the roadmap relates h to the Harder–Narasimhan series of an arbitrary
`RankDegree` whose degree attains its maxima. The smallest change is in the sentence: "10.3 compares
with them in one example of its Checks, without importing them." If the general comparison is meant
(the values of h are the members of the series and its jumps are rank(⊤) times the slopes), it would
be a Check or a target of 10.3 with its hypotheses.

## N01 — The needs line of 7.2 omits 4.2, whose box sum 7.2(b) is about

7.2(b) states x ⊞ y = x ∗ y and its Check uses 4.2(a), but the needs line (770) and the Layer 7
Dependencies (810) list 4.1 and not 4.2. In the same vein, the contract line for base 7.1, 7.2
(1317) says "Used in 7.1 and 9.1", while x ∗ const_c = shift_c(x) of base 7.2(a) is used only in the
Checks of 9.2 and 9.3.

## N02 — The summary writes V(b) for what 5.2 calls V

In the second headline (line 8) V is the weighted squared-distance sum as a function and the rate is
V(b)/(n + 1); in 5.2 (line 546) the function is G and V is the number G(b). One letter for each would
let the summary be matched to the section.

## Verified sound

Counts: 42 Lean declarations read (19 theorems, 23 definitions and structures); 30 README targets
read (all of Layers 1–10); 102 Check items read, every one that states a value recomputed; 48 pinned
declarations opened (28 Mathlib, 20 Tau Ceti), each in the file the supplier contracts name; 65
cross-roadmap section citations checked (CATZeroSpaces on main; ContinuousRankLatticesAndFiltrations
and LengthSpacesAndPointedLimitsDictionary at the heads of their open pull requests); 13 source
locators verified (KL97: 3; AAC26: 10 files opened, and all 34 cited file names found at the cited
commit).

Dependency check, as run:

    depcheck: 39 roadmaps, 146 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. CATZeroSpaces is on main; ContinuousRankLatticesAndFiltrations
(position 6) and LengthSpacesAndPointedLimitsDictionary (position 487) are earlier in the merge
order than this roadmap (497). SlopesOfHermitianVectorBundles, DiophantineApproximationAndTranscendence
and IntegrableSystems, named as comparisons only, are on main with the sections and subjects named
(§§3.1–3.3 Harder–Narasimhan steps, filtration and polygon; §2.5 twisted heights and subspace
weights; the radial action as an action variable).

### Supplier citations

Every section is new, so every cross-roadmap item of every needs line was opened.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | CATZeroSpaces 1.1 | yes (main) | yes | (ii) ⇒ (i) on a complete pseudometric space |
| 2.1 | CATZeroSpaces 2.1 | yes | yes | Busemann convexity for t ∈ [0, 1] |
| 2.1 | CATZeroSpaces 3.1 | yes | yes | `IsGeodesicallyConvexSet`: every segment between two points stays in the set |
| 2.1 | CATZeroSpaces 3.3 | yes | yes | nearest points in complete convex sets; Pythagoras with no completeness |
| 2.2 | CATZeroSpaces 3.2 | yes | yes | variance inequality G(b) + c·d(y, b)² ≤ G(y), c = 1 for G = Σ w_i d(·, x_i)²; existence on complete F |
| 2.2 | CATZeroSpaces 3.3 | yes | yes | the remark d(p, p′) ≤ d(y, y′) |
| 2.2 | CATZeroSpaces 3.4 | yes | yes | (Σw)·d(b, b′) ≤ Σ w_i d(x_i, x′_i) |
| 2.3 | CATZeroSpaces 3.3 | yes | yes | |
| 2.3 | CATZeroSpaces 4.1 | yes | yes | unique circumcentre of a nonempty bounded set, complete CAT(0) metric space |
| 2.3 | CATZeroSpaces 4.2 | yes | yes | bounded orbit ⇒ fixed point; the existence half of 2.3(b) |
| 4.1 | CATZeroSpaces 1.3 | yes | yes | Reshetnyak for (z, 0, x, y) gives line 301 |
| 4.2 | CATZeroSpaces 2.1 | yes | yes | at t = 1/2 |
| 4.3 | CATZeroSpaces 2.1, 3.3 | yes | yes | |
| 5.1 | CATZeroSpaces 1.3 | yes | yes | quadrilateral inequality; ultrametric spaces in its Checks |
| 5.2 | CATZeroSpaces 3.2 | yes | yes | geodesic space, F = X, no completeness |
| 5.3 | CATZeroSpaces 1.3, 3.1, 3.3 | yes | yes | |
| 6.1 | CATZeroSpaces 6.1 | yes | yes | binary product and the remark on convex subsets |
| 6.1 | LengthSpacesAndPointedLimitsDictionary 2.1 | yes (open head) | yes | `Rescaled c X`, a dilation of ratio c, complete exactly when X is |
| 6.2 | base 11.4 (Checks only) | yes (open head) | yes | quotient by lim rd = 0, total ranks bounded on a member |
| 6.3 | CATZeroSpaces 1.1, 2.1 | yes | yes | |
| 7.1 | base 3.3, 4.4, 5.1, 7.1, 7.2, 8.3 | yes | yes | 5.1(c), 7.2(a), 7.2(c); 8.3 for finite-step x, y and every z |
| 7.2 | base 3.3, 4.4, 5.1, 5.3, 6.2, 6.4; 1.4(b) in the Checks | yes | yes | 3.3(a), (b); 6.4(a) |
| 8.1 | base 3.3, 4.3, 4.4, 5.1; 6.4 in the Checks | yes | yes | 4.3(c) in (f); d² = 1/(3n²) is in the Checks of base 6.4 |
| 8.2 | base 1.3, 3.1, 3.4, 4.2, 5.1, 10.3, 12.1 | yes | yes | 3.4 covers both val′∘f = val and the controlled case; 12.1: rel, meets and mass preserved |
| 9.1 | base 4.2, 4.3, 7.1 | yes | yes | 4.3(a), (d); μ_(x∗y) as the image of ν under s + t |
| 9.2 | base 1.3, 4.2, 4.3, 8.1 | yes | yes | 8.1(a), (b), (c); 4.3(e) |
| 10.1 | base 3.2, 4.4, 8.1 | yes | yes | |
| 10.2 | base 1.3 | yes | yes | 1.3(b), (c) |
| 10.3 | base 1.3, 3.1, 3.2, 4.3, 8.1 | yes | yes | 8.1(b) M(1_⊤, x) = m(x); 8.1(c) |

Sections 1.1, 3.1, 4.4–4.6, 7.3, 9.3 and 10.4 cite no other roadmap. The ten definitions of the base
restated in `Suggested.lean` were compared mechanically with the base's file at its head: the bodies
are identical, and the namespaces differ, so no fully qualified name is declared twice.

### Ownership

Searched by object on main and at the open heads: ultralimits of metric spaces (elsewhere only
operator-algebra ultrapowers, and asymptotic cones as Gromov–Hausdorff limits of proper spaces in
LengthSpacesAndPointedLimitsDictionary 2.4), Enflo type, inductive means, geodesic points, finite L²
products (CATZeroSpaces 6.1 has the binary one, cited), rescaled spaces (cited). The pinned Tau Ceti
has none of this roadmap's targets (no declaration on ultralimits, Enflo type or inductive means; its
CAT(0) files have the class, strong convexity, Reshetnyak, Busemann convexity, uniqueness of
segments and of quadratic barycentres, all cited). The base, at its head, assigns to this roadmap
exactly what it states (cones, functional calculus, opposite filtrations, the canonical filtration,
ultralimits of filtrations).

### Headlines and padding

Headlines of the README: 1.1(a), (d); 4.1(b), 4.2(b), 4.5(b), 4.6; 5.1, 5.2, 5.3; 6.2(a), 6.3(a),
6.3(b); 7.2(a), 7.2(b), 7.3; 9.1(a), 9.2(a)–(b); 10.3(b), (c). Each is stated in `Suggested.lean`
on the roadmap's carriers; the module docstring names none as not statable, correctly. No
declaration follows by one tactic or one library lemma, restates a definition or mirrors a Check;
every definition is used by a stated theorem. No sorry'd data, no `set_option`, no `lemma`, no
`#check`, no line over 100 columns, 19 `sorry`, one per theorem. The file has no `variable` block:
every binder stands in its declaration's own signature, so no declaration can have lost one; I read
each signature against its README statement and ran no Lean.

### The adversarial pass: Lean declarations

Context for all rows: no section variables; instance arguments as written in each signature.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsGeodesicPoint`, `existsUnique_isGeodesicPoint` | ℝⁿ; x = y; t = 0, 1; a second point p′ | Apollonius identity; d(x, p)² ≤ 0; d(p, p′)² ≤ (1−t)t²D² + t(1−t)²D² − t(1−t)D² = 0 | true | none |
| `IsGeodesicPoint.map` | projection ℝ² → ℝ on (0,0), (2,0); tripod collapse | (1,0) ↦ 1; collapse: 1 ≠ 2, hypothesis `hxy` fails and so does the conclusion | true | none |
| `IsConeStructure`, `basedPairing` | ℝⁿ; half-line; a·x = a²x; trivial action | a·o = o from `mul_smul`, `zero_smul`; abs(a² − b²) ≠ abs(a − b); d(a·x, a·y) = d ≠ a·d | fixes the object | none |
| `IsConeStructure.basedPairing_smul_smul` | sup-norm plane, x = (1,0), y = (1,1), a = 1/2; a = 0; a > 1 | without CAT(0): 1/8 ≠ 1/4; with it ⟨a·x, y⟩ ≥ a⟨x, y⟩ and ≤ from the swapped pair; a > 1 by 1/a | true | none |
| `IsBoxSum`, `IsConeStructure.basedPairing_add_le` | inner product; tripod cone, x, y, z at 1, 2, 1 on three legs | equality; −1 − 2 = −3 ≤ −1; ‖m‖² = (‖x‖² + ‖y‖²)/2 − d²/4 from CN at 0 and at 2·m | true | none |
| `cancellationSet`, `IsConeStructure.boxSum_isometry_of_opposite` | ℝⁿ, x′ = −x; tripod, x, x′ on legs 1, 2, z on leg 3 | E = everything; E = legs 1 ∪ 2, g(z) = −2s < 0; ‖(z ⊞ x) ⊞ x′‖² = ‖z‖² + 2g(z) | true | none |
| `IsFlatSet`, `IsConeStructure.exists_isFlatSet_of_compatible` | J empty; one tripod pair; pairs on legs (1,2) and (1,3) | {o} is flat; K = legs 1 ∪ 2; g(y′) = −2 ≠ 0, so `hcompat` fails | true | none |
| `sum_dist_sq_compl_le` | q = 0, 1, 2 in ℝ; ℓ¹ unit square; three-point ultrametric | 0 ≤ 0; 2d² ≤ 2d²; 8 ≤ 8; 16 > 8 with 4 + 4 > 4 so `hquad` fails; 2 ≤ 8 | true | none |
| `sum_prod_mul_dist_sq_le` | ℝ, z = (0,1), w = (1/2,1/2), n = 0, 1; reflection, y = 3 | V = 1/4; 1/8 = V/2; 9/2 = 9/2; a_(k+1) ≤ ((k+1)/(k+2))² a_k + V/(k+2)² | true | none |
| `IsGeodesicallyConvexSet`, `infDist_sq_le_add_of_nearest_mem` | axes of ℝ², y = (a, e); B = {(0, ±1)}, y = (3,1) | a² + e² on both sides; 10 = 1 + 9; C is nonempty because B is and nearest points exist | true | none |
| `AdmissibleFamily`, `exists_pseudoMetricSpace_admissibleFamily` | principal 𝒰; s = 0 on a member; ℚ on ℕ | every family at i₀; one point; ℝ; bounded on a member ⇒ 𝒰-limit exists | true | none |
| `separationQuotient_admissibleFamily_hadamard` | principal at i₀, s = 1; zero scales; any 𝒰 | X_(i₀); one point; complete by the second case of 6.2(b), v_i = lim u^n_i where n(i) = ∞ | true | none |
| `exists_isConeStructure_separationQuotient` | ℝ with o_i = i; representative u agreeing with 2·m on a member only | 2·x_i = 2i at distance i from o_i: excluded by `hc` at `o i`; ρ(u, 2·m) = 0 | true | none |
| ten restated base definitions | diff against the base's file | identical bodies | agree | none |
| `constFiltration`, `filtrationDilation`, `oneStepFiltration` | t = 0; a = 0, 1 | 0·x = const_0 (base 3.3(b)); left-continuous at the jumps | agree | none |
| `isCATZeroSpace_squareIntegrableFiltration` | val(⊤) = 0; K², z = 1_(ℓ₃) | one point; CN reads 1/4 ≤ 3/4 | true | none |
| `exists_isConeStructure_squareIntegrableFiltration` | two lines of K² | ‖1_ℓ‖² = 1/2, pairing 0, 1_(ℓ₁) ∗ 1_(ℓ₂) = const_1, norm² 1 = 1/2 + 1/2 + 0 | true | none |
| `integral_mul_add_integral_mul_le_supConv` | z = 1_(ℓ₃); X = ω, Y = ω², Z = X | 0 + 0 < 1/2; 1/3 + 1/4 = 7/12 | true | none |
| `supConv_eq_constFiltration_zero_iff` | x = 1_ℓ, x′ = shift_(−1)(1_(ℓ′)); ℓ′ = ℓ | ν = (δ_(1,−1) + δ_(0,0))/2; mass 1/2 at (1, 0) | true both ways | none |
| `integral_mul_add_integral_mul_eq_zero_iff` | z = 1_ℓ, 1_(ℓ′), 1_(ℓ″) in that example | D = 0, 0, −1/2; join condition for ℓ and ⊤ at every a ∉ {0, 1}; fails for ℓ″ at a = 1/2 | true both ways | none |
| `IsClosedDegree` | chain [0, 1], deg(u) = u, deg(1) = 0 | S_n = 1 − 1/n → 1, deg → 1 > 0 = deg(1): not closed | excludes the wrong model | none |
| `filtrationPairing`, `existsUnique_canonicalFiltration` | deg = 0; deg = c·val; rank-two example; P = {0, K²}; val(⊤) = 0; B < 0 | const_0; const_c, norm abs(c)·val(⊤)^(1/2); jumps ∓2, m(h) = 0, pairings 1, −1, ‖h‖ = 2; const_0; one filtration; `hB` unsatisfiable since ±deg(⊤) ≤ B·val(⊤)^(1/2) | true | none |
| `degreeIntegral_le_mul_of_canonical` | const_(±1); rank-two example | ±deg(⊤) ≤ ‖h‖·val(⊤)^(1/2); ID ≤ ⟨y, h⟩ ≤ 2‖y‖ | true | none |

### The adversarial pass: README targets not in the Lean file

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(b), (c) | segment points; t = 0 | d(p, p_t)² ≤ t(1−t)D²(t + 1 − t − 1) = 0 | true | none |
| 1.2 | ℚ² ⊆ ℝ²; X = ℚ²; circle of length 4 | Cauchy bound → (D²/4 + D²/4)/2 − D²/4 = 0; circle: 4 ≤ 1 false | true | none |
| 2.1 | half-planes; discs; segments; nets | d(0, p_n) = n; (1 + 1/n, 0) → (1, 0); (min(n, 5), 0) → (5, 0); d(p_n, p_k)² ≤ r_k² − r_n² | true | none |
| 2.2 | tripod, uniform ends | G(o) = 1, G at s: 1 + (2s + 3s²)/3 | true | none |
| 2.3 | ±1 on ℝ; rotation by π/2; ℤ on ℝ | 0 = proj(3), d = 3 ≤ 6; barycentre 0; no bound, no fixed point | true | none |
| 3.1 | line; speed 2; plane; tripod; c = 0 | n; 2n; a; ∓s; 0; (c) from 1.1(a) at time 1/t: c²t − 2f_t − c²(t − 1) | true; sign by b_γ(γ(s)) = c²s | none |
| 4.1(a), (c)–(e) | half-line; Reshetnyak (z, 0, x, y) | f_t(n) = ⟨z, n⟩ − ‖n‖²/(2t) | true | none |
| 4.2(a), (c)–(f) | tripod cone, x, y at 1, 2 | ‖x ⊞ y‖² = 1 = 1 + 4 − 4; d(x, x ⊞ y) = 2; d(x, w)² ≤ t²d² | true | none |
| 4.3 | tripod; half-line | 2(1 − t) then 0; 9 = 9; ⟨z, u⟩ ≤ ⟨p, u⟩ from Pythagoras | true | none |
| 4.4 | open half-line; two legs; three legs | lacks 0; ℝ; 0 ≠ −2; d(x ⊞ z, y ⊞ z)² = ‖x‖² + ‖y‖² − 2⟨x, y⟩ | true | none |
| 4.5(a), (c) | tripod | opposites on legs 2 and 3; ⟨u, x′ ⊞ y′⟩ = −‖x‖² − 2⟨x, y⟩ − ‖y‖² = −‖u‖² | true | none |
| 6.1 | ι empty; one factor; ℓ¹ | one point; equality in Minkowski forces a_i = b_i = d_i/2 | true | none |
| 6.2(b) | ℚ on ℕ; principal at ℚ; diagonal v | ℝ; ℚ; abs(s_i)·d(u^n_i, v_i) ≤ 2^(1−n) on B_n in the three cases of v_i | true | none |
| 7.1 | two lines; measure algebra | d(x, m)² = 1/4; CN defect = M(z, w) − M(z, x) − M(z, y) = 1/2 | true | none |
| 8.1 | const_0, const_δ; uniform; x = 1_ℓ | δ·val(⊤)^(1/2); 1/(3n²); ((u − u′)² + (v − v′)²)/2 | true | none |
| 8.2 | three-point algebra → K³; doubling | d² 2/3 → 0, pairing 1/3 → 2/3; 2 → 4 = C·2 | true | none |
| 9.1(b)–(d) | same pair | x_0 ⊓ x′_0 = ℓ′ of rank 1/2 = μ_x({0}); join rank μ_x([a, ∞)) + μ_x((−∞, a]) − μ_x({a}) | true | none |
| 9.2(c), (d), 9.3 | const_(±1); third line | E = everything; const_1 ∗ x′ = 1_(ℓ′); 1/2 = 1/2 + 0; D(ℓ″) = −1/2 | true | none |
| 10.1 | x = 1_ℓ, a = 1/2, 1 | 0, 1/4, −1/4, 0; at the atom 0, 0, −1/2, −1/2 | true | none |
| 10.2 | deg = 0; deg = c·val; near-maximisers; a < b | max(0, −a·val(⊤)); kink at c; η·rd(S, T) ≤ f(a − η) + f(a + η) − 2f(a) + 2ε; F_a(S ⊔ T) + F_b(S ⊓ T) ≥ F_a(S) + F_b(T) + (b − a)·rel(T, S) | true (the README's 4ε is weaker and suffices) | none |
| 10.3(a), route of (c), integral of f | u^(1/2) on the chain; telescoping | h_a = 1/(4a²), ∫ 1/(4a) da diverges; deg(h_(jδ)) ≥ δ(j·v_j + Σ_(k>j) v_k), sum = δ² Σ (2k − 1) v_k = positive part of ‖y‖²; f(0) = 1 = ∫_0^2 1/2 da in the rank-two example | true | none |
| 10.4 | −∞ off a chain; −∞ on [1/2, 1) | h of 10.3; sup 1/2 not attained, so no h exists by 10.1 | true | none |

### Copyright and arrangement

Nine passages were set beside the sources: the definition of the rescaled ultralimit (6.2, lines
645–647) and the route of 6.2(b) (657–665) beside KL97 §2.4.2 and the proof of Lemma 2.4.2 (KL97
lines 653–666); 6.3(a) beside KL97 Lemma 2.4.4 (KL97 lines 688–694); the cone axioms of 4.1 and
`IsConeStructure` beside the class of AAC26 RadialMetricAction.lean (lines 17–20 of its extraction);
the flat sets of 4.4 and `IsFlatSet` beside the structure at lines 29–33 there; 2.1–2.3 beside
UnivEqProj.lean and ClosureGtProj.lean; 5.1 and its Lean form beside DistLePow.lean (line 30); the
hypothesis of 10.3 beside FilterEqLim.lean (line 117); 6.2(b) beside CompleteSpace.lean of the
ultralimit folder. KL97 shares no run of words with the README beyond the name of the object; the
route of 6.2(b) treats two cases and a choice of representatives the source's proof does not. AAC26
is Lean code without prose: what coincides is forced (three metric axioms, four closure conditions,
one inequality), and the roadmap's binder names, encodings (subsets of `Fin q` for the source's
Boolean vectors, predicates for its chosen points) and declaration names are its own. AAC26 is
arranged as folders of files; its CAT(0) folder feeds Layers 1–5 and 8–10, its ultralimit folders
Layer 6, and its filtration folders Layers 7–10, so no layer corresponds to a unit of the source.

Source independence: 9 passages compared with 2 sources, none shared beyond forced formulas; largest share AAC26, 72 of 75 locators; contents compared with AAC26 (its folder structure, 10 of its 34 cited files opened): independent.

Research link: Layers 1–6 extend Hadamard-space theory, with ultralimits as in Kleiner–Leeb (1997), §2.4.2; Layers 7–10 state the cone of L² filtrations and the canonical filtration of the Lean development of Alpöge, Anonymous and Claude (2026, unrefereed), whose finite-dimensional case is the Harder–Narasimhan filtration. Rests on the README's sources and on KL97 and AAC26 as read.

## Not verifiable

- No Lean was run in this pass. Truth and padding were judged by reading the definitions and the
  pinned libraries; that the file elaborates is taken from the signatures as recorded, not
  regenerated.
- AAC26: 24 of the 34 cited files were not opened in this round (their names exist at the cited
  commit). The ten opened (RadialMetricAction, UnivEqProj, UnivEqProj2, ClosureGtProj, DistLePow,
  FilterEqLim, MaxBound, PolynomialMvPolynomial, MixedMoment, and CompleteSpace of the ultralimit
  folder) contain what the README says of them, including the bound by abs(B) and the completeness
  for complete factors.
- The sentence of the scope section on ArithmeticTensorPricesPartII: that roadmap exists only as a
  design, which names CATZeroSpaces (Busemann convexity) among its suppliers and neither the base
  nor LengthSpacesAndPointedLimitsDictionary; the words "on finite sets" were not checked further.
  It is not cited as a supplier.
- The statements about LatticeSystemsWithRealScalingAndPlaces under "Downstream consumers": it is
  a target description without a README. It is named as planned, not as an owner or a supplier.

## Source issues

- none

## For the human reviewers

- **Scope.** The main source, AAC26, is a machine-written, unrefereed Lean development (`sources.toml`, version note). The filtration headlines (7.2, 9.1–9.2, 10.3) are stated in no refereed source the README cites; KL97 covers the classical case of 6.2–6.3 only.
- **Scope.** Layers 1–6 (18 of the 30 targets) are general CAT(0) theory with no lattice hypothesis, in a roadmap named as Part II of continuous rank lattices; CATZeroSpaces is on main, and the README (line 1183) says a continuation of it could cite them.
- **Licence.** AAC26 is recorded as Apache-2.0. `IsConeStructure`, `IsFlatSet` and the hypothesis of `existsUnique_canonicalFiltration` have the statement shape of its `RadialMetricAction`, `SmulBoxMatrixInfixlData` and `SublatticeBotMemTopMemIioData.filterEqLim` (repository AndrewVSutherland/alpoge-anon-claude, files RadialMetricAction.lean, FilterEqLim.lean), under other names.
- **Not tested.** The wording and arrangement checks covered 10 of the 34 AAC26 files the README cites.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "04139b3b06506c00a5b6b8325e674a533befde6a", "job": "RT-ContinuousRankLatticesAndFiltrationsPartII~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->

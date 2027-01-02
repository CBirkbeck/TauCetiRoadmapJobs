<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/50481#issuecomment-8310056773 -->
Review (claude) of 546883a

Verdict: accepted

**Source independence:** 8 passages compared with 2 sources (Cor18 2.2.3 and 2.2.10; six docstrings of Pairing.lean, Distance.lean and Event.lean), none shared beyond single standard words; largest share OAI26lib, 8 of 11 source paragraphs; contents compared with the file tree of OAI26lib: independent.

**Research link:** Layer 3 extends to arbitrary bounded lattices the sum of ℝ-filtrations and the superadditive extension of a degree function of Cornut (2018, Harder–Narasimhan filtrations and tensor products), cited in 1.1, 3.6 and 3.8; Layers 1 and 2 are statements proved in the OpenAI formal collection toward leading terms of L-functions of abelian varieties (README Summary).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the headline targets, all carried by the OpenAI collection, read at its commit. Field: lattice theory and measure theory, mathematics. No cited author or repository owner matches the author of the change. Fit: built on Mathlib integrals and Tau Ceti Stieltjes measures.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: I found no false statement, no missing hypothesis, no departure from the filed text and no upward or cyclic supply. Every Check was recomputed and agrees with the statements of its section, the Layer 3 lattice statements were also tested by machine on the subspaces of 𝔽₂³ and on the pentagon, and every cited library declaration and supplier section was opened. There is one small correction and there are three format notes, none blocking. One matter is for the board and not for the author: the supplier ContinuousRankLatticesAndFiltrationsPartV is a board design that is not yet in the merge order, so this roadmap cannot be ported before it.

No earlier review exists, and no maintainer notes were left for this roadmap.

## C01 — The witness for the direction of duals points at 3.6(f), which does not state it

In the Conventions, under "Witnesses of the directions" (line 29), the identity `(const_c)^op = const_(−c)` is attributed to 3.6(f). Section 3.6(f) states the levels and values of `x^op`, the involution, the order reversal and `(x ∗ y)^op = x^op ∗ y^op`, but not the dual of a constant, so a reader who follows the pointer finds nothing to check the sign against. The identity is true: `(const_c)_(>−a)` is ⊤ exactly when `−a < c`, that is `a > −c`, and ⊤ of L is the least element of `L^op`, so `x^op` is the top of `L^op` for `a ≤ −c` and its bottom after. It is stated, for bounded posets, in ContinuousRankLatticesAndFiltrationsPartV §1.1(e). Either cite that section in the witness, or add the clause to 3.6(f), where the one-step Check already computes the companion value `(1_S)^op`.

## N01 — K is both a lattice and a Lipschitz constant

In 2.4(e) (line 157) K is the Lipschitz constant of deg, while the Conventions and 2.5 use K for a continuous rank lattice. Another letter for the constant would avoid the clash.

## N02 — The map "every line to ℓ₁" is cited from a Check that states it on 𝔽₂²

The last-but-one Check of 2.4 (line 175) cites ContinuousRankLatticesAndFiltrationsPartIII §6.1, Checks, for the val-preserving map on the subspaces of K². That Check states the map on 𝔽₂²; the K² form is in the Checks of its §2.2. The map and its properties are the same over any field, so nothing is wrong, but the pointer and the field could agree.

## N03 — Three plan targets carry ids no heading has

`design/plan.json` lists the added general forms as targets `2.4e`, `2.5f` and `3.8d`. The README states them as parts (e), (f) and (d) of sections 2.4, 2.5 and 3.8, which is how the sections are cited and scheduled. The plan's summary says so; a reader of the plan alone should not take the three ids for section numbers.

## Questions for the author

- 3.6(c) states that the sum of finite-step filtrations agrees with the convolution of ContinuousRankLatticesAndFiltrationsPartV §3.8 where both are defined, and Part V's design names this roadmap only among its downstream consumers, so there is no cycle. Is it agreed with Part V's author that this agreement is owned here, so that Part V's review does not add it there with a need pointing back?
- GaussianFamiliesOfFlags has a filed text and a triage on the board but no design yet, and its triage records a bound for d₁ on 𝔉(L) under maps that contract gaps. Since 𝔉(L) ⊆ 𝔉¹(L) (1.2(a)), 2.4(d) implies a bound of that shape. Will that design cite 2.4(d) instead of stating the bound again, and are its maps covered by the two classes of 2.4(d)?

## Verified sound

### The adversarial pass (values computed on each side)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(b) translation | c > 0 and c < 0 | `I_(F_c)(t) − I_F(t − c) = Δ_D·([t ≤ c] − [t ≤ 0])`; integral `c·Δ_D` for c > 0 (interval (0, c]) and `−abs(c)·Δ_D = c·Δ_D` for c < 0 | holds | none |
| 1.1(c) box | a = b; a < 0 < b; chain ⊥ < m < ⊤ with D = 0, 2, 1 | const_a: `a·Δ_D`; F = ⊤, m, ⊥ on (−∞,0], (0,1], (1,∞): `0 + 2 = 2`; const_1: `1`; so 2 > 1 although F ≤ const_1 | Check true; monotone D needed in (e) | none |
| 1.1(c) on K² | D(K²) = 1, D(ℓ) = 2, D(0) = 0; K², ℓ, 0 on (−∞,−1], (−1,1], (1,∞) | `−1·1 + ∫_(−1)^1 2 = 3` | agrees with Part IV §5.1, Checks (3) | none |
| 1.1(e) rigidity | F = ⊤ on (−∞,0), ⊥ on [0,∞) against const_0 | both integrated degrees 0, F ≠ const_0, glb of F(s), s < 0, is ⊤ ≠ F(0) | left-continuity needed; route's density step rechecked | none |
| 1.1(a) correction term | D = 0, 1 on ⊥ < ⊤; D ≡ 1 | without `[t ≤ 0]·Δ_D` the integrand of const_0 is 1 on (−∞,0]; without `D(⊥)` it is 1 on (0,∞) | both divergent, as the Check says | none |
| 1.2(a) trace | flag of 𝔽₂²: 𝔽₂², line, 0 on a ≤ 1, (1,4], after | box: `1·2 + 3·1 = 5`; `μ_x = δ_1 + δ_4`, first moment 5 | equal | none |
| 1.2(b) closure | meet and join tails | a > 0: `val(x_a ⊔ y_a) ≤ val(x_a) + val(y_a)`; a ≤ 0: `val(⊤) − val(x_a ⊓ y_a) = τ_x + τ_y − (val(⊤) − val(x_a ⊔ y_a)) ≤ τ_x + τ_y` | holds | none |
| 1.2(c) dual | x = 1_S | `x_(>a)`: ⊤, S, ⊥ on a < 0, [0,1), [1,∞); `x^op`: top of L^op for a ≤ −1, S on (−1,0], bottom after; masses `val(S)` at −1, `val(⊤) − val(S)` at 0; trace `−val(S) = −tr(1_S)` | holds | none |
| 1.2 strict inclusions | density ∝ abs(s)^(−5/2) on abs(s) ≥ 1; Cauchy | `∫ s·s^(−5/2)` finite, `∫ s²·s^(−5/2)` infinite; Cauchy has no first moment | 𝔉 ⊊ 𝔉¹ ⊊ ℛ | none |
| 1.2(d) scaling | c = 0 | `val′(x′_a) = 0` for all a forces `val′(⊤) = 0`; both sides 0 | no 0/0 | none |
| 1.3(b) supermodular | K², normalised dimension, x = 1_(ℓ₁) and 1_(ℓ₃) | `deg_x(U) = val(ℓ ⊓ U)`: for ℓ₁: 1/2, 0, 1/2, 0 at ℓ₁, ℓ₂, K², 0, so 1/2 + 0 = 1/2 + 0; for ℓ₃: 0 + 0 < 1/2 + 0 | holds, strict in the second | none |
| 1.3(b) interval trace | general S ≤ T | `val((x_a ⊓ T) ⊔ S) − val(S) = val(x_a ⊓ T) − val(x_a ⊓ S)` by modularity; the two half-line integrals sum to `deg_x(T) − deg_x(S)` | holds | none |
| 1.3(c) one-sided bounds | x = const_c, a > c | increment `c·(val T − val S)`; lower bound `a·(val T − val S)` fails when val S < val T | negative control true | none |
| 1.3(c) Lipschitz | any S, T | difference lies in `[a·rel(S,T) − b·rel(T,S), b·rel(S,T) − a·rel(T,S)]`, so abs ≤ `max(abs a, abs b)·rd(S,T)` | holds | none |
| 1.3(d) stop-loss | σ_(x,x_a) | tails `val(x_a ⊓ x_t) = μ_x([max(a,t), ∞))`, so σ is μ_x on [a,∞); `∫_([a,∞)) (u − a) dμ_x` | identity and maximality hold | none |
| 1.3(e) | K², x = 1_(ℓ₁), y = 1_(ℓ₂) | x ∗ y = const_1; at ℓ₃: 0 + 0 < 1/2; at ℓ₁: 1/2 + 0 = 1/2 | holds, can be strict | none |
| 2.4(a) four formulas | two lines of K² | `∫ rd = 1`; `tr(const_1) − tr(const_0) = 1`; `ν = (δ_(1,0) + δ_(0,1))/2`, `∫ abs(s − t) dν = 1`; `abs(tr x − tr y) = 0` | all equal; trace difference is not a distance | none |
| 2.4(a) bound by d | const_0, const_c | `d₁ = abs(c)·val(⊤)`, `d = abs(c)·val(⊤)^(1/2)` | bound attained | none |
| 2.4(c) convolution | general | `(x ∗ z) ⊔ (y ∗ z) ≤ (x ⊔ y) ∗ z`, `(x ⊓ y) ∗ z ≤ (x ∗ z) ⊓ (y ∗ z)`, then `tr(u ∗ z) = tr u + tr z` | holds | none |
| 2.4(d) controlled rank | f with constant C | `rd′(f u, f v) ≤ val′(f(u ⊔ v)) − val′(f(u ⊓ v)) ≤ C·rd(u, v)`, against the definition in the base roadmap's §3.4 | holds | none |
| 2.4(e) | deg = −val² on K² | 2-Lipschitz; `deg(ℓ₁) + deg(ℓ₂) = −1/2 > −1 = deg(K²) + deg(0)`; `ID(1_(ℓ₁)) + ID(1_(ℓ₂)) = −1/2 > −1 = ID(const_1)` | supermodularity needed; density route rechecked (bound `2·abs(s) + 1`) | none |
| 2.5(a) | x = y = 1_ℓ in K² | integral of (a) is `deg_x(ℓ) = 1/2` on (0,1]; `M = ∫ s² d((δ_0 + δ_1)/2) = 1/2` | equal | none |
| 2.5(c) | f = const_0, g = const_1, h = const_c; b < 0 | `M(g,h) − M(f,h) = c·val(⊤) = c·(tr g − tr f)`; b < 0 forces val(⊤) = 0 | bounds attained; no sign trap | none |
| 2.5(d) | x = const_0, y = const_1, val(⊤) = v; c < 0; c = 0 | `ν = v·δ_(0,1)`; x ≤ shift_c y iff c ≥ −1; both iff c ≥ 1; `v ≤ c·v` iff c ≥ 1; c < 0: ν carried by two disjoint sets, so v = 0 | holds in both directions | none |
| 2.5(d) interpolation | exponents q, ∞, θ = 1 − q/p | `1/p = (q/p)/q + 0`; p-th power gives `c^(p−q)·∫ abs(s − t)^q` | matches the Tau Ceti statement | none |
| 2.5(e) general statement | μ = δ_2, λ = δ_1; μ = δ_2, λ = 2·δ_1; λ = 0; φ ≡ 1 | `(2 − 1)^p ≤ 2^p − 1`; stop-loss `2·max(1 − r, 0) ≤ max(2 − r, 0)` on r ≥ 0, at r = −1 `4 > 3`; `∫ u² dλ = 2 ≤ 4`; λ = 0 is Jensen; φ ≡ 1 gives 2 > 1 | holds; φ(0) = 0 and the padding are needed | none |
| 2.5(e) moment bound | V > 0 | `∫_0^(g₀/V) p(p−1)·r^(p−2)·(g₀ − V·r) dr = g₀^p/V^(p−1)` | route correct for every p > 1 | none |
| 2.5(e) route | hypotheses of the stop-loss theorem | probability measures after padding at 0 and division by M₀; transforms at t < 0 are mean − t; right derivative of φ̃ ≥ 0 | every hypothesis of the Tau Ceti theorem is met | none |
| 3.6(b) sum | x ∗ const_c; 1_ℓ ∗ 1_ℓ; three lines | `x_(t−c)`; K², ℓ, 0 on t ≤ 0, (0,2], after `= 2·1_ℓ`; `shift_1(1_(ℓ₃)) ≠ shift_1(1_(ℓ₁))` | holds; not associative | none |
| 3.6(e) | tensor of subspaces, 1_U and 1_(U′); B(const_0, const_0) | V ⊗ W, U ⊗ W + V ⊗ U′, U ⊗ U′, 0; const_0 | Check true | none |
| 3.6(f) modular criteria and dual | pentagon; subspaces of 𝔽₂³ by machine | pentagon: `(x ∗ y)_(3/2) = a`, while c lies below every `x_(a′) ⊔ y_(b′)`, a′ + b′ < 3/2, and the meet of those joins is c; 𝔽₂³: criterion and `(x ∗ y)^op = x^op ∗ y^op` on 40 random pairs, 0 failures | modularity needed and sufficient | none |
| 3.7(a)–(c) | const_c; 1_S; chain with D = 0, 2, 1; arbitrary D by machine | `Δ_D·δ_c`; `(D⊤ − D(S))·δ_0 + (D(S) − D⊥)·δ_1`; `−δ_0 + 2·δ_1`; mean `= ID_D`, mixed moment `= ID_g`, marginals: 2000 trials on the pentagon and 𝔽₂³, 0 failures | holds for arbitrary D in any bounded lattice | none |
| 3.7(d) positivity | D = 0 at 0, 1 elsewhere on K²; converse filtrations | mass at (1,1): `1 − 1 − 1 + 0 = −1`; converse mass `D(u ⊔ v) − D(u) − D(v) + D(u ⊓ v)` | iff holds both ways | none |
| 3.7(e) | chain [0,1], 1_(1/2) ∗ 1_(3/10) | 1, 1/2, 3/10, 0; trace `1/2 + 3/10` | additive | none |
| 3.8(a) cuts | pentagon, A = {(1,1), (2,0), (2,1)}; two lines of K²; 𝔽₂³ by machine | pentagon: `a ≤ w ≤ c`, two cuts; K²: cut K², mass `1/2 + 1/2 + 0 = 1`; 𝔽₂³: every subset of every grid of at most 8 points, at most one cut and mass `D(w) − D(⊥)`, 0 failures | uniqueness needs modularity; mass formula holds | none |
| 3.8(b)–(c) | 𝔽₂³ by machine; φ = max, min | law of the sum is the sum image and ID additive on 40 pairs; max gives x ⊔ y, min gives x ⊓ y | holds | none |
| 3.8(d) | pentagon, supermodular h, by hand and by machine; chain P in K² | by hand: the inequality reduces to `h(c) + h(b) ≤ h(1) + h(0)`; machine: 2518 supermodular h, 20 pairs each, 0 failures; chain: `−3/4 = −1/4 − 1/2` | holds without the modular law | none |

The machine tests used exact arithmetic with integer levels and half-integer test points; the lattice of subspaces of 𝔽₂³ is modular and not distributive.

### Sources (the sample is the whole roadmap: all eight sections)

- OAI26lib: every declaration name in the eight source paragraphs was searched in the cached files of the collection at the commit the manifest records; all were found (among them `common_bounds` and `upgrade_one` in P2/Grid/Upgrade.lean and `IsSize.metricSpace`, `LengthLattice` in SharedCat/LatticeDefs.lean). Statements read against the README: `deg_add` (1.3(e)), `deg_delta_abs` (symmetric bounds only, as the README says), `deg_own` and `deg_shift_max` (1.3(d)), `inner_interval` (2.5(b)), `abs_inner_sub_le_d₁` (2.5(c)), `loss_of_excess_le` (2.5(e): d, d₁ and the square, with the total rank of the lattice of the larger pair, as stated), `d₂_sq_le` (p = 2, q = 1) and `pair_aele` (one direction only, as stated; it is a private theorem of that file), `d₁_excess`. The status paragraphs agree with what those files prove.
- Cor18: 2.2.3 (sum as a join of meets, with its rules for constants, dilations and shifts) and 2.2.10 (degree functions, Lemma 3 and the finite-step formula in its proof) read at Cor18 lines 229–245 and 344–375; both support the comparisons as worded. The numbering is that of arXiv v2, as the References say.
- Both cited works are in the manifest; no entry was added.

### Libraries at the pins

Opened, by file: the 24 Mathlib declarations of "From Mathlib" (all present in the files named there) and the 6 Tau Ceti declarations. Read for their hypotheses: `ConvexOn.integral_le_integral_of_integral_max_sub_zero_le` and `ConvexOn.integrable_of_integral_max_sub_zero_le` (TauCeti/MeasureTheory/Integral/StopLoss.lean: probability measures, finite first moments, transforms ordered at every real t, the condition on right derivatives and means), `BoundedVariationOn.stieltjesMeasure_Ioc` and `BoundedVariationOn.eq_stieltjesMeasure_of_apply_Ioc` (TauCeti/MeasureTheory/VectorMeasure/BoundedVariation/Gaps.lean: mass `f.rightLim b − f.rightLim a` on (a, b], which is `f b − f a` for the right-continuous step function of 3.7(a); the bottom clause is empty on ℝ), `MeasureTheory.eLpNorm_le_mul_eLpNorm_rpow_mul_eLpNorm_rpow_of_ae_le` (TauCeti/MeasureTheory/Function/Lp/IntermediateExponent.lean), `TauCeti.IsSubmodular`. The README's descriptions of them are accurate. No backticked name is presented as this roadmap's own.

### Suppliers, resolved as they are now

- ContinuousRankLatticesAndFiltrations (main): §§1.1, 1.2, 1.3(d), (e), 2.1, 2.2, 3.1–3.4, 4.2–4.4, 5.1–5.3, 7.1, 7.2, the opening of Layer 8, 8.1(b), (c), 8.2. Each states what is used; in particular §8.2 asks for deg(⊥) = 0 and supermodularity on a sublattice, which 2.4(e) meets with deg − deg(⊥) and P = L, and §3.4 defines controlled rank with the inequality 2.4(d) uses.
- ContinuousRankLatticesAndFiltrationsPartIII (open head): §§2.1(a), (b), (e), 2.2(a), (f), (i), 2.3(b), 3.1, 3.2, 4.1, 6.1(b). ContinuousRankLatticesAndFiltrationsPartIV (open head): tails in its Conventions, §§1.1(c), 1.2(c), 5.1(a) with the two Checks cited (values 5 and 3), 5.3(b).
- ContinuousRankLatticesAndFiltrationsPartV (board design, head 29f98ed): §§1.1(a), (c), (e), 1.2(b), (c), 1.4(a), (b), 2.5(a)–(d), 2.6(a)–(d), 3.8(a), (d), 3.9(a), (c), and the Checks of its 1.1, 2.6, 3.8 and 3.9 that four Checks here cite. All exist under those ids and state what is used; the same statements are in its filed text.
- HyperfiniteLengthCategoriesPartIV (accepted board design, in the merge order): §3.14(ii) and (iv), whose marked elements are the cuts of 3.8 (`hi(p) = X⁺ ⊔ Y⁺` is `x_(>β) ⊔ y_(>γ)`), and its planned section MatroidOptimization §4.7 (step maps, sum, step integral, superadditivity exactly for supermodular h, in any lattice with ⊥ and ⊤). MatroidOptimization on main ends Layer 4 at §4.6, so §4.7 is the expected id, and the README says throughout that the section is the one that roadmap adds.
- StochasticOrders §4.1 (main): the stop-loss form for probability laws, cited as a comparison only.
- Dependency check: `candidate: ContinuousRankLatticesAndFiltrationsPartVI is not in the merge order yet; checked as if placed after HyperfiniteLengthCategoriesPartIV (the intake inserts it when its design is accepted)` and `depcheck: 158 roadmaps, 1114 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- The plan declares no supplier addition (`gaps` is empty), and the README has no "must provide" line.

### Duplication and overlap

By object, in the roadmaps on main and the open ones: "integrated rank distance" and "L¹ filtration" occur nowhere else; the stop-loss order of probability laws is StochasticOrders §4.1, cited; step maps and their sum are the planned MatroidOptimization §4.7, cited and not restated as a new notion (3.6(a) says a finite-step filtration is such a step map for ℝ); marked elements are HyperfiniteLengthCategoriesPartIV §3.14, cited for the uniqueness and order of cuts. The symmetry of M, M(x, x), d² through M and M(x ∗ y, x ∗ y) are cited in 2.5(a), not restated. No open pull request changes this roadmap or drops an id it cites.

Overlap check: read ContinuousRankLatticesAndFiltrations (main and its open revision), ContinuousRankLatticesAndFiltrationsPartII, PartIII and PartIV, LatticeSystemsWithRealScalingAndPlaces; nothing shared: square-integrable filtrations, d, M and convolution on 𝔉(L) stay with the base roadmap and Part IV, real filtrations with Part V, and the L¹ objects, d₁ and the finite-step measures are new here.

### Completeness and organisation

Every section has its hypotheses, a route, a `*Needs:*` line that lists what the route uses (checked item by item against the routes), Checks that are true and separate a wrong variant, and a source paragraph. The three layers are what the targets need: 2.4 and 2.5 stand on 1.1–1.3, and 3.7 on 1.1, 1.2, 2.4 and 3.6, so the order is forced. The sections do not follow the files of the collection: Trace.lean feeds 1.2 and 2.4, Pairing.lean 1.3 and 2.5, Distance.lean 2.4 and 2.5, and the step-map files, which the collection builds first, are Layer 3 here. No process words, pull-request numbers or machine paths in the README, the plan or the manifest.

Elaboration: not available (this lane does not elaborate); a design has no Lean file, so the headline and padding probes do not apply yet. The four headline theorems of the Summary are each a statement the layers make with the same hypotheses (1.2(b)–(d) with 2.4(a), (c); 1.3(b), (d), (e); 2.5(e); 3.7(d) with 3.8(b), (c)).

Downstream use: trace and distance on L¹ filtrations (`tr(x ∗ y) = tr x + tr y` and `d₁(x ∗ z, y ∗ z) ≤ d₁(x, y)` for x, y, z ∈ 𝔉¹(L)), taken from the filed consumers of §§2 and 4, 5 clauses: continuous rank lattice → ContinuousRankLatticesAndFiltrations §1.1; real filtration → Part V §1.1(a); 𝔉¹ and tr → 1.2(a); ∗ → Part V §3.8; d₁ → 2.4(a).

Downstream use: two pairs of filtrations (2.5(e)), taken from the Summary, 6 clauses: 𝔉(L), 𝔉(K) → base §3.1; I → base §5.1; ν → base §4.2; increasing convex φ with φ(0) = 0 → stated; d → base §5.1, d₁ → 2.4(a); val(⊤) of L → stated.

Downstream use: additivity for finite-step filtrations (3.8(b), (c)), taken from the filed consumers of §§6–8, 6 clauses: bounded modular lattice → Mathlib `IsModularLattice` with a bounded order; finite-step filtration → 3.6(a); sum → 3.6(b); modular D → Conventions; law_D → 3.7(a) on the Tau Ceti Stieltjes vector measure; ID_D → 1.1(a).

### Copyright, fidelity and scope

Source independence: 8 passages compared with 2 sources (Cor18 2.2.3 and 2.2.10; six docstrings of Pairing.lean, Distance.lean and Event.lean), none shared beyond single standard words; largest share OAI26lib, 8 of 11 source paragraphs; contents compared with the file tree of OAI26lib: independent.

Research link: Layer 3 extends to arbitrary bounded lattices the sum of ℝ-filtrations and the superadditive extension of a degree function of Cornut (2018, Harder–Narasimhan filtrations and tensor products), cited in 1.1, 3.6 and 3.8; Layers 1 and 2 are statements proved in the OpenAI formal collection toward leading terms of L-functions of abelian varieties (README Summary).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the headline targets, all carried by the OpenAI collection, read at its commit. Field: lattice theory and measure theory, mathematics. No cited author or repository owner matches the author of the change. Fit: built on Mathlib integrals and Tau Ceti Stieltjes measures.

Filed text: 8 sections compared; departures: none. Every filed statement of §§1–8 is carried with its hypotheses and its status (which parts have a Lean proof at their own generality, which rest on the route); filed citations of Part V §n are written at the ids Part V's design gives them. Added beside the filed statements, and reviewed above: the one-sided increment bounds of 1.3(c), controlled-rank maps in 2.4(d), 2.4(e), 2.5(f), 3.8(d), the citations of MatroidOptimization §4.7 and HyperfiniteLengthCategoriesPartIV §3.14, and the route of 2.5(e) through the Tau Ceti stop-loss theorems in place of the unowned integral representation of a convex function. The filed end goal is the first sentence of the Summary.

## Not verifiable

- GaussianFamiliesOfFlags has no design yet, so the sentence about it under Downstream consumers was checked only against its filed text and triage (see the second question).
- The roadmap named for the end goal, LeadingTermsOfLFunctionsOfAbelianVarieties, is named as the filed text names it; no text of it was available to open.
- The collection's Lean was read, not built.

Automatic checks set aside as false positives: the section check prints 20 `UNRESOLVED: … no roadmap has that name` lines, 19 for ContinuousRankLatticesAndFiltrationsPartV (at the `*Needs:*` lines of 1.2, 1.3, 2.4, 2.5 and 3.6) and 1 for HyperfiniteLengthCategoriesPartIV §3.14 (3.8). Both are board texts the check does not read; I opened both and every cited section is there.

## Source issues

- none

## For the human reviewers

- Sequencing: ContinuousRankLatticesAndFiltrationsPartV, cited by five sections, is a board design (head 29f98ed) with no merge-order entry. This roadmap must enter the order after it, and its citations follow if Part V's review changes an id.
- Licence: OAI26lib is machine-written and unrefereed, under Apache 2.0 (sources manifest, version note); the README cites declaration names only and copies no code.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "546883ad24f91a6fc062d0ac828c73d876d57342", "job": "REV-DESIGN-ContinuousRankLatticesAndFiltrationsPartVI", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->

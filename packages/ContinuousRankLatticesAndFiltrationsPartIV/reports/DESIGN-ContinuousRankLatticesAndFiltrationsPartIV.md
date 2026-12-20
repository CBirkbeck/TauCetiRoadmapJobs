# DESIGN-ContinuousRankLatticesAndFiltrationsPartIV

Design of ContinuousRankLatticesAndFiltrationsPartIV, the fourth part of ContinuousRankLatticesAndFiltrations (the base). The triaged target was filed as MetricLatticesAndFiltrationsWithFiniteSecondMomentPartII (filed §§7–12); its brief is `packages/MetricLatticesAndFiltrationsWithFiniteSecondMomentPartII/target.md`.

Deliverables:

- `packages/ContinuousRankLatticesAndFiltrationsPartIV/design/README.md`;
- `packages/ContinuousRankLatticesAndFiltrationsPartIV/design/plan.json`;
- `packages/ContinuousRankLatticesAndFiltrationsPartIV/sources.toml` (the `roadmap` field renamed from the filed name);
- this report.

Validator: `design.validate_plan` returns no problems. `design_summary`: design of ContinuousRankLatticesAndFiltrationsPartIV: 5 layers, 16 targets, 48 tests, 0 gaps.

## What the design covers

Five layers, sixteen sections. Every section has a complete route from Mathlib, the four suppliers and earlier sections. No section is outlined, and there is no gap.

| Layer | Sections | Content |
| --- | --- | --- |
| 1 Decreasing families and their tails | 1.1–1.4 | one-sided limits, continuity off a countable set, strong measurability, closed conditions a.e. ⇒ everywhere; tails, 𝔉(L) through tails, integrability criteria; integrable differences for Lipschitz functions, Markov inequality; d² = 2∫ of level gaps, truncation formula |
| 2 The sorting inequality of exponent 2 | 2.1–2.3 | chains, Pythagoras and maps keeping a distance in any lattice with such a pseudometric; the inequality for L² points of every shift lattice; for 𝔉(L) with levelwise ⊓, ⊔ |
| 3 Dominated and monotone convergence | 3.1–3.3 | dominated convergence u ≤ w_i ≤ v; monotone convergence of L² points of a shift lattice; of L² filtrations, with the limit formula |
| 4 Convolution as a meet of joins | 4.1–4.3 | square defect = ∫ triangle density, its distance form and shift rule; (x ∗ y)_c = ⨅_a (x_a ⊔ y_(c−a)) with the strong inclusion; two inclusions, least/greatest, join-preserving maps |
| 5 Integrated degrees of arbitrary functions | 5.1–5.3 | finite-step formula, maps, scalars, dilations, shifts; Lipschitz degrees (convergence and Lipschitz continuity in x), additivity, comparison, continuity in deg; weighted subsets and the Lovász extension |

Suppliers: ContinuousRankLatticesAndFiltrations (open new-roadmap pull request, merge order 6), ContinuousRankLatticesAndFiltrationsPartIII (accepted board package, merge order 7), LatticeSystemsWithRealScalingAndPlaces (open new-roadmap pull request, merge order 8) and MatroidOptimization (main). ContinuousRankLatticesAndFiltrationsPartII (merge order 507) is not a supplier: it is named only in Scope prose, without supply words. The gate places this roadmap right after LatticeSystemsWithRealScalingAndPlaces. Mathlib declarations were read at the pin 9a422c5; no Tau Ceti declaration is used.

### Departures from the triaged brief

- **T4's route without Part II, with a corrected step.** The brief's route says that the two inclusions x_a ⊓ y_b ≤ s_(a+b) ≤ x_a ⊔ y_b make the triangle density vanish by ContinuousRankLatticesAndFiltrationsPartIII §2.2(c). They do not: that section needs (a ⊔ c) ⊓ b ≤ c ≤ a ⊔ b, and three distinct lines ℓ₁, ℓ₂, ℓ₃ of K² satisfy the two inclusions with T = 2 + 2 − 2 = 2 (computed in `checks/design_checks.py`). The design proves the strong inclusion (x_a ⊔ s_(a+b)) ⊓ y_b ≤ s_(a+b) directly from the meet of joins (the source's `sup_inf_le_iInf_sup`), and records the three-line configuration as a Check of 4.1. The rest of the route is the brief's: Q(x, y; s) = 0, the shift rule 4.1(c) and the sign of a quadratic give m(s) = m(x) + m(y) = m(x ∗ y) (base §7.2(b)); x ∗ y ≤ s from base §7.1's formula; base §8.1(d) concludes.
- **Leastness without means (4.3(b)).** The source proves that the sum is least among L² filtrations by comparing means. Here x ∗ y is least among all z : ℝ → L with z_c = ⨅_(c′<c) z_(c′), directly from base §7.1's formula; no integrability of z is needed. The greatest property uses 4.2.
- **Dominated convergence generalised (3.1).** The brief's T3(a) dominates by y_a ⊓ x_a and y_a ⊔ x_a. The design takes any u, v ∈ 𝔉(L) with u_a ≤ (w_i)_a ≤ v_a, bounding the level gap of (w_i, x) by G_(v,u) + G_(u,v); the brief's form is the particular case u = x ⊓ y, v = x ⊔ y.
- **The plane form of the distance is a section (1.4).** The brief treats the level-gap form of base §5.1 as a substitution remark. Two sections (3.1 and 4.1) need it with integrability on ℝ², so it is a section with its route (substitution b = a − r and Tonelli). The truncation formula d(x, x^A)² = 2∫ (abs(a) − A)⁺·τ_x(a) da, a Check of T3 in the brief, is 1.4(b), because it is the identity behind the Checks of 1.4 and 3.1; the exponential-tail bound 4·e^(C − A) is a Check.
- **Integrated degrees normalised (Layer 5).** The rules are stated for deg with deg(⊥) = 0, where ID_deg is base Layer 8's integrated degree; the filed step integral of χ is ID_(χ−χ(⊥)), as the brief prescribes. Added beyond the brief: the explicit finite-step formula ID_deg(x) = β₁·deg(⊤) + Σ (β_i − β_(i−1))·deg(S_i) (5.1(a)), from which convergence for finite-step x, linearity, dependence on the values and continuity in deg follow (5.2(c)) without `LipschitzOnWith.extend_real`; the Lipschitz bound abs(ID_deg(x) − ID_deg(y)) ≤ K·val(⊤)^(1/2)·d(x, y) for K-Lipschitz deg (5.2(a)), which contains the continuity of the mean; and comparison of degrees for every x at which both integrated degrees converge (5.2(b)), not only finite-step x.
- **Maps in 5.1(b) need only f(⊤) = ⊤ and f(⊥) = ⊥.** The integrals on the two sides are literally the same; base §3.4 is cited only for f∘x ∈ 𝔉(L′). A Check shows f(⊤) = ⊤ is needed.
- **Closed conditions for any left-continuous decreasing family (1.1(d))**, not only for L² filtrations.
- **2.3(c)** adds the filtration form of the map rigidity of 2.1(c).
- **5.3(a)** adds the Euclidean model of weighted subsets: ν_(x^X, x^Y) = Σ w_i δ_(X_i, Y_i), d² = Σ w_i (X_i − Y_i)², M = Σ w_i X_i Y_i, x^X ∗ x^Y = x^(X+Y). The Checks of several layers use it.
- **The filed → design table** (below) is in this report, not in the README, as in the ContinuousRankLatticesAndFiltrationsPartIII design: the README is timeless and does not refer to the filed text.

### The brief's targets → design sections

| Brief | Design |
| --- | --- |
| T1(a) | 1.1(b), 1.2(a) |
| T1(b) | 1.1(a), (c) |
| T1(c) | 1.2(b) |
| T1(d) | 1.3(a), 1.1(d) |
| T1(e) | 1.3(b) |
| T2(a), (b), (c) | 2.1, 2.2, 2.3 |
| T3(a), (b), (c) | 3.1, 3.2, 3.3 |
| T4(a) | 4.2 |
| T4(b) | 4.3 |
| T4(c) | 4.1(a) |
| T5(a) | 5.1 |
| T5(b) | 5.1(a), 5.2 |
| T5(c) | 5.3 |
| (new) | 1.4, 4.1(b), (c) |

### Filed numbering → design sections and owners

| Filed item | Where it lives |
| --- | --- |
| F7: the definition (F1)–(F3) and F(L) | base §3.1; the equivalence is 1.1(b) with 1.2(a) |
| F7(a)–(d) | 1.1, 1.2 and 1.3(a) |
| F7: stepwise order | base §3.1 |
| F7: stepwise ⊔, ⊓; F7(e); F7(f) for ⊔, ⊓ and truncations | LS §§2.4(a), 1.5(a); the squeeze criterion 1.2(b) |
| F7: integer families, indicators, zero, constants, shifts | base §3.2 |
| F7: images of monotone 1-Lipschitz maps | base §3.4 with C = 1 |
| F7: multiples, truncations; F7(g) composition and order laws | base §3.3(a), (b) |
| F7(g): bounded, steps in a set, finitely many steps | base §§3.2, 6.3(b), 6.4 |
| F8(a), (b): rules of the step integral | 5.1, 5.2 (for deg = χ − χ(⊥)) |
| F8: the mean | base §4.3; LS §2.4(b); base §8.1(b) |
| F8(c) | LS §2.4(a), (b); base §7.2(b) and the Checks of base §§4.3, 4.4 |
| F8(d) | 1.3(b) |
| F8(e) | LS §2.4(a); base §§8.1(d), 5.2 |
| F8(f): Lovász identity | 5.3(b) |
| F9: inner product, F9(a) | base §8.1(b); M(1_⊥, x) = 0 |
| F9: distance, F9(c) | base §§5.1, 5.1(c), 5.3; the level-gap form is 1.4(a) |
| F9(d): truncation error | 1.4(b) and its Check of exponential tails; Part II §8.1(a), (e) for the measure form and the limit |
| F9(e) | base §§5.1(c), 4.3(b), 4.4; Part II §7.2(b); LS §1.4(c) |
| F10(a): two facts on real numbers | route material of 2.1 and 4.2 |
| F10(b) | 2.1; d(x ⊓ y, y) ≤ d(x, x ⊔ y) is ContinuousRankLatticesAndFiltrationsPartIII §1.1(a) |
| F10(c): the square defect | 4.1 |
| F10(d): triangle inequality | base §5.3 |
| F10(e): exponent 2 for filtrations | 2.2, 2.3 |
| F10(f): images do not increase d | Part II §8.2(e) with C = 1 |
| F10(g) | 2.3(a); base §5.2 and LS §1.4(d) (m continuous; also 5.2(a)); base §§5.3, 6.3(a) |
| F11(a): dominated convergence; trunc_R x → x | 3.1 (truncations as a Check); Part II §8.1(e) |
| F11(b): monotone convergence | 3.2, 3.3 |
| F11(c): completeness | base §6.2; a second route by 3.3, 2.3 and ContinuousRankLatticesAndFiltrationsPartIII §1.2 |
| F12(a), (b), (c): meet of joins, inclusions, extremality | 4.2, 4.3 |
| F12(b), (f), (g), monotonicity in F12(c) | base §§7.1, 7.2(b), (c), (e) |
| F12(d): Q(x, y; x ∗ y) = 0 | base §7.2(a), (c); also 4.2 |
| F12(e): Q under shifts | 4.1(c) |
| "Not in this part" | base §3.4 (restriction), Part II §§7.2, 7.3, 8.2, 6.3, base §11.4; integer jumps and rescaling: not in this roadmap |

## Adversarial pass

Every value below was computed by hand and, where marked (script), by `scratch/checks/design_checks.py` (output in `design_checks.out`).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: tail τ_s | 1_S; const_0; the a ≤ 0 branch at a = 0 | τ_(1_S) = 0, val(S), 0 on (−∞,0], (0,1], (1,∞); τ_(const_0) = 0 everywhere; 2∫ abs(a)τ_(1_S) = val(S) = ‖1_S‖² | consistent with base §5.1(c) | witness added to Conventions |
| Conventions: level-gap orientation | x = const_1, y = const_0 | G = v on 0 < b < a ≤ 1; 2∫G = v = d²; reversed orientation: v on {a ≤ 1, b > 0, a < b}, infinite area | orientation b < a is the integrable one | Check of 1.4 |
| Conventions: shift direction | m(shift_c x) | m(x) + c·val(⊤) (base §7.2(b)); ID_deg(shift_c x) − ID_deg(x) = 0.8·1.3 = 1.04 (script) | consistent | witness in Conventions, Check of 5.1 |
| 1.1(a)–(c) one-sided limits | measure algebra s_a = [X ≥ a]; constant s | left limit [X ≥ a], right limit [X > a], rd = P(X = a); constant: all limits equal | holds; jumps countable | Check |
| 1.1(d) closed conditions | chain [0,1], s = 1, 1/2, 0 on a < 0, a = 0, a > 0; K = {0,1} | s_a ∈ K for a ≠ 0, s_0 = 1/2 ∉ K; ⨅_(b<0) s_b = 1 ≠ 1/2 | fails without left-continuity | hypothesis kept, negative-control Check |
| 1.2(a) 𝔉(L) through tails | {⊥ < ⊤}, val ⊤ = v; constant ⊤, constant ⊥; val(⊤) = 0 | const_2: ∫ abs(a)τ = 2v (script: v = 3, 6.0); const_(−3/2): 3.375 = v·c²/2 (script); constant ⊤: τ = v on (0,∞) not integrable; val ⊤ = 0: one filtration | equivalence holds; (3), (4) follow | none |
| 1.2(b) squeeze | weighted subsets; constant ⊤ above const_0 | τ_s ≤ τ_x + τ_y by subadditivity; constant ⊤: upper bound fails, τ = v on (0, ∞) | upper bound needed | Check |
| 1.2(b) exponential criterion | C = 7/10, R = 13/10 | ∫ (abs a − R)⁺ e^(C − abs a) = 1.09762 = 2e^(C−R) (script) | holds | Check of 1.4 |
| 1.2 weighted subsets | w = (1,2,3), X = (3/2, −2, 1/2) | 2∫ abs(a)τ = 11.0 (script) = 9/4 + 8 + 3/4 | holds | Check |
| 1.3(a) Lipschitz integrability | χ = val, x = const_c, y = const_0; χ = u^(1/3) on [0,1], x_a = a^(−5/2) | ∫ = c·val ⊤, ∫ rd = abs(c)·val ⊤ = val(⊤)^(1/2)·d (equality); a^(−5/6) not integrable on (1,∞) while ∫ a·a^(−5/2) < ∞ | Lipschitz needed; bound sharp | two Checks |
| 1.3(b) Markov | {⊥<⊤}, x = const_1, y = const_0, a = 1, b = 0.1, 0.01, 0.001, 0 | left 2.7, 2.97, 2.997 (v = 3) ≤ right 3; b = 0: left 0 | sharp, supremum not attained | Check |
| 1.4(a) plane form | const_1, const_0; weighted subsets | 2∫G = v = d²; Tonelli with nonneg integrands; diagonal null | holds | none |
| 1.4(b) truncation | a > A, a < −A, abs a ≤ A; A = 0 | G = val(x_a) on A < b < a; val ⊤ − val(x_a) on a ≤ b ≤ −A; 0; A = 0: ‖x‖² = 2∫ abs(a)τ | holds; measure algebra gives E[((abs X − A)⁺)²] | none |
| 2.1(a), (b) chains, Pythagoras | ℝⁿ; subsets of {1,2} with the count; with its square root; random R pairs | Pythagoras failures 0/500 (script, weighted); count: 1 + 1 = 2 vs 4; square root: 1 + 1 = 2 | exponent 1 does not give (b); exponent 2 does | Check |
| 2.1(c) map rigidity | diagonal projection of ℝ², x = (1,0), y = (0,1); x ≤ y | φ(x ⊔ y) = (1,1) vs (1/2,1/2), d(φx, φy) = 0 < √2 (script); comparable x ≤ y: trivially true | hypothesis d(x,y) ≤ d(φx,φy) needed | Check |
| 2.2 shift lattices | ℝⁿ coordinatewise, 2000 random quadruples; f,g,f′,g′ = 0,3,2,1; rank 0 | failures 0 (script); 1 + 1 ≤ 8; rank 0: only o | holds | Checks |
| 2.3 exponent 2 for 𝔉(L) | two lines, x′ = y′ = const_0, p = 2, 3, 4 | left 1, right 1.0, 0.7071, 0.5 (script) | sharp: fails for every p > 2 | Check |
| 2.3 Pythagoras for filtrations | two lines, normalised | x ⊓ y = const_0, x ⊔ y = const_1, 1/2 + 1/2 = 1 = d² | holds | Check |
| 2.3 join vs convolution | 1_ℓ with itself; distinct lines | 1_ℓ ⊔ 1_ℓ = 1_ℓ ≠ 2·1_ℓ = 1_ℓ ∗ 1_ℓ; distinct lines: both const_1 | levelwise join ≠ ∗ in general | Check |
| 3.1 dominated convergence | X_n = n·1_[0,1/n²]; truncations; measure algebra | d(w_n, const_0)² = 1; Σ n²(1/n² − 1/(n+1)²) partial sum to 2·10⁵ = 22.92 (script, diverges); truncations squeezed between const_0 ⊓ x and const_0 ⊔ x, equal to x at a once A > abs a | domination needed; at A = abs(a) = −a the truncation is ⊤ (hence A > abs a) | Check text corrected from A ≥ abs(a) to A > abs(a) |
| 3.2 monotone, shift lattice | ℝ with F_n = n; P(X ≥ a) = a^(−2); rank 0; decreasing case | d(F_n,0) = n unbounded, no bound; means 1.5, 1.9, 1.99, 1.9999 < 2 and second moments 2.39, 5.61, 10.21, 19.42 for n = 2, 10, 100, 10⁴ (script); LUB in LS §2.4's lattice is the filtration of X, not L² | bounded d needed; bounded val insufficient | two Checks |
| 3.3 monotone, filtrations | const_(−1/n) ↑ | levelwise join ⊥ at 0, limit const_0 with ⊤ at 0; d = val(⊤)^(1/2)/n | left regularisation needed | Check |
| 4.1(a) integrand identity | all a, b in {−2,−1,−0.5,0,0.5,1,2}, random X,Y,Z in the subsets of a 3-set and in the subspaces of 𝔽₂²; 4000 trials each | failures 0 and 0 (script) | identity holds, including a = 0, b = 0, a = b | none |
| 4.1(a) integral | weighted subsets, 15 random integer triples; w = (1,2,3), X = (1,0,−1), Y = (0,1,1), Z = (1,1,1) | exact ∫T = Σ w (X+Y−Z)² in all 15 (script); 3 = 3 | holds | Check |
| 4.1(a) pointwise inclusions | ℓ₁, ℓ₂, ℓ₃ in K² | inclusions hold, strong inclusion fails, T = 2 (script) | the brief's step was wrong | route corrected, Check |
| 4.1(c) shift rule | measure algebra | E(X + t + Y − Z)² = E(X+Y−Z)² + 2tE(X+Y−Z) + t²·P(Ω) | holds | none |
| 4.2 meet of joins | two lines; weighted subsets 300 random pairs, c on a half-integer grid; X, −X; 1_ℓ twice | const_1 (script: ⊤ for c ≤ 1, 0 for c > 1); all 300 equal x^(X+Y) (script, quarter grid); every join ⊤ at c = 0; 2·1_ℓ (K², ℓ, 0 on c ≤ 0, (0,2], > 2) | holds | Checks (two-line Check text corrected for c > 2) |
| 4.2 degenerate | val(⊤) = 0 | L one point; quadratic 2tD ≥ 0 for all t still forces D = 0 | holds | none |
| 4.3(b) uniqueness | x = y = const_0, z = const_1 and const_(−1) | const_1: lower holds, upper fails at a = 1/2; const_(−1): upper holds, lower fails at a = b = 0 | both inclusions needed | Check |
| 4.3(d) join-preserving maps | f = every line ↦ ℓ₁ on subspaces of K²; f = id | f((1_ℓ₂ ∗ 1_ℓ₃)_1) = K² vs (2·1_ℓ₁)_1 = ℓ₁; id gives base §7.2(e) | join preservation needed | Check |
| 5.1(a) finite-step formula | 𝔽₂² flag; levels −3/2 < 1/2 with deg(⊤) = 1.3, deg(ℓ) = −0.2; deg(K²) = 1, deg(ℓ) = 2, levels −1 < 1; const_c; 1_S | 7 (script 7.0); −2.35 = −2.35 (script); 3 = 3 (script); c·deg ⊤; deg(S) | holds, also for negative levels and non-monotone deg | Checks |
| 5.1(b) maps | inclusion [0,1] ⊂ [0,2], x = const_1 | ID_(deg∘f)(x) = 1; ∫_(a≤0) (1 − 2) diverges | f(⊤) = ⊤ needed | Check |
| 5.1(c) dilations | t = 2.5, levels −3/2 < 1/2 | ID(t x) = −5.875 = t·ID(x) (script); t = 0: ID(const_0) = 0 | holds | none |
| 5.1(d) shifts | c = 0.8 | ID(shift x) − ID(x) = 1.04 = c·deg ⊤ (script) | holds when the integrals converge | none |
| 5.1 normalisation | deg ≡ 1 | positive half-line integral 20 up to 20, 40 up to 40 (script): diverges | deg(⊥) = 0 needed | Checks of 5.3 and base §8.2 |
| 5.2(a) Lipschitz | deg = val; deg = val(S ⊓ ·) | m is val(⊤)^(1/2)-Lipschitz; ID = M(1_S, ·) (base §8.1(b)) | consistent with base | Check |
| 5.2(b) comparison | deg = 0, deg′ = 1 off ⊥, x = const_(−1) | 0 vs −1 (script) | agreement at ⊤ needed | Check |
| 5.2(c) continuity in deg | uniform X, deg_n = n on {x_a : 0 < a < 1/n} | deg_n → 0 pointwise, ID = 1 for all n | fails without finite-step | Check |
| 5.3(a) bijection | α = ∅; X = 0; X = 1_S; t = 0 | one point; x^0 = const_0; x^(1_S) = 1_S; x^(0·X) = const_0 = 0·x^X | holds | indicator notation clarified |
| 5.3(b) Lovász | α = {1,2}, χ = 0,1,1,0; X = (2,0), (1,1), (−1,3); χ = val; χ = 1 | ID = 2, 0, 4 = lovaszExtension 2, 0, 4 (script); Σ w X; 0 = 0 | holds for every χ | Checks |
| 5.3 distances | w = (1,2), X = (0,1), Y = (2,0) | 4 + 2 = 6 (script) | holds | Check |

Generality, both directions: the README's statements and the plan's agree (the plan's statements are the README's). The shift-lattice forms 2.2 and 3.2 are stated at the generality of LatticeSystemsWithRealScalingAndPlaces §1.1 (no ⊥, ⊤ or completeness), which the routes need: base §1.1 (iii), (iv) for 3.2, the isotone valuation for 2.2. Vacuity: no statement quantifies over data unrelated to the construction; 3.1 ties u, v, x to the w_i by the a.e. hypotheses, and 4.3(d) ties f, u, v to x, y. Imported lemmas: every step of every route is a named supplier section, a pinned Mathlib declaration or an earlier section; the source was opened at each step taken from inside a proof (RS lines 40–71 and 241–270, RM lines 296–351 and 414–489).

## Notions moved down from later roadmaps

None. ContinuousRankLatticesAndFiltrationsPartII (order 507) states the cone of filtrations, the superadditivity for all filtrations, the functional calculus and maps of lattices; none of these is needed by a route here, and the README names them only under Scope, without supply words.

## Proposed Part IIs

None. Sections 2.2 and 3.2 concern shift lattices, whose L² points LatticeSystemsWithRealScalingAndPlaces treats in its Layers 1 and 2. They are this roadmap's own sections, as the brief's generality decisions G2 and G3 decided, and each says where it belongs. LatticeSystemsWithRealScalingAndPlaces is an open pull request, so no supplier addition can be made to it, and none of its routes needs them.

## Gaps

None.

## Ownership and overlap

- **Searches** (`roadmaps grep -i --fixed … --limit 100000`, main and all 412 open heads, output in `scratch/grep-ownership.txt`): "Lovász extension", "lovasz", "Choquet", "monotone convergence", "dominated convergence", "Pythagoras", "square-integrable filtration", "L² filtration", "L² point", "x_a ⊔ y", "meets of joins", "second moment", "Markov's inequality", "integrated degree", "shift lattice", and "sorting inequalit" (no match outside the board). The only owners of related objects are the suppliers (base, LatticeSystemsWithRealScalingAndPlaces, MatroidOptimization §4.2, which owns the Lovász extension and is cited), ContinuousRankLatticesAndFiltrationsPartII (cone, functional calculus; not restated) and the family's later roadmaps (EntropyProfilesAndGaussianModels and its Part II, ArithmeticGaussianGeometriesPartII, ArakelovDegreesOnArithmeticGaussianGeometriesPartII, GaussianModelsFromPlanarPricesPartII), which use L² filtrations and integrated degrees of the base but state none of the five groups here. ArakelovDegreesOnArithmeticGaussianGeometriesPartII uses "meet of joins" for the staircase identity of base §2.1, a different object.
- **Board packages:** the board-packages index lists no package under review. A grep of every `packages/*/README.md`, `design/README.md` and `target.md` of the board checkout for the same phrases found the same roadmaps, and five packages (DiophantineApproximationAndTranscendencePartII, DiracScatteringAndNonlinearFourierTransform, EntireCurvesAndGeneralTypePartIII, PeriodsAndSpecialValues, Polylogarithms) that apply Lebesgue's monotone convergence theorem inside routes, an unrelated use.
- **Open pull requests listed in `scratch/open-pull-requests.md`** (54): all are covered by the `roadmaps grep` over the open heads above. Ownership against open pull requests was checked.
- **Overlaps** (`roadmaps overlaps` on the four suppliers, `scratch/overlaps-suppliers.txt`): no open pull request changes any of them, and no id cited here is dropped or defined only by an open revision. This roadmap is not yet a pull request, so it has no overlaps of its own.
- **No Lean name of a roadmap.** The README names no declaration of its own; the plan's proposed names (`supConv_eq_iInf_sup`, …) coincide with no declaration of a roadmap that could be read.

## Sources

- **LSABC26**, same key as ContinuousRankLatticesAndFiltrationsPartIII. The README of the repository is the manifest's fetched file (certified, author-page). The four files cited were read in the worker's cache, raw: RB = RealFiltration/Basic.lean, RL = Lovasz.lean, RM = Metric.lean, RS = Sum.lean; and src/New/Foundations/RankModule/Filtration.lean for the consumer note (its docstring, LSABC26 lines 9–12 of that extraction, says that it sets up the filtrations used in steps 3 to 8). In the extractions, file line = extraction line − 4.
- **Witnesses** (extraction lines): RB `Antitone.tendsto_iff_val` 44, `Antitone.tendsto_nhdsLT_iInf` 51, `Antitone.continuousWithinAt_Iio_of_iInf_le` 59, `Antitone.countable_not_continuousAt_of_val` 66, `Antitone.stronglyMeasurable_of_val` 73, `tail` 83, `tail_eq` 88, `Antitone.integrable_mul_tail` 93, the structure 120, `Antitone.integrable_mul_of_mem_uIcc` 133, `integrable_tail` 195, `integrable_sub_of_lipschitzWith` 201, `tendsto_step_nhdsGT` 209, the lattice instance 233, `step_mem_of_ae` 246, `lovasz` 275, `lovasz_indicator` 279, `lovasz_zero` 285, `lovasz_mapLipschitz` 289, `relVal_step_mul_le` 332, `lovasz_shift` 394, `mean_const` 432, `lovasz_smul` 489; RL `IsFinite.integrable_sub` 38, `lovasz_const_mul` 52, `lovasz_sum` 62, `lovasz_add` 67, `lovasz_mono` 72, `continuous_lovasz` 79; RM `dist_sq_add_dist_sq_le` 46, `dist_inf_sq_add_dist_sup_sq` 57, `map_sup_and_inf` 65, `Real.integral_posPart_mul_exp` 93, `Antitone.integrable_mul_of_tails_le_exp` 120, `levelGap` 135, `integral_levelGap_truncate` 149, `integrable_levelGap` 169, `dist_sq_eq_integral` 213, `dist_truncate_sq_eq_integral` 223, `dist_zero_sq_eq_integral` 230, `dist_truncate_sq_le` 236, `normSqAddSub` 298, `tripleGap` 303, `tripleGap_eq` 309, `integrable_and_integral_tripleGap` 323, `normSqAddSub_nonneg` 349, the exponent-2 instance 371, `continuous_mean` 399, `tendsto_of_tendsto_step` 418, `tendsto_truncate` 441, `exists_tendsto_of_monotone_or_antitone` 453, completeness 492; RS `sup_inf_le_iInf_sup` 41, `iInf_sup_mem_uIcc` 50, the sum 56–71 (its docstring at 55 says the sum is not associative in general), `step_inf_step_le_step_coneAdd` 82, `step_coneAdd_le_sup` 87, `step_coneAdd_le` 93, `le_coneAdd` 98, `map_step_coneAdd_le` 103, `coneAdd_mono` 113, `normSqAddSub_coneAdd` 122, `normSqAddSub_shift` 128, `mean_coneAdd` 135, `coneAdd_le` 263, `eq_coneAdd_of_step_mem_uIcc` 268.
- The source is machine-written and unrefereed; every statement was checked independently (adversarial pass). Where the design states more than the source (2.2 and 3.2 for shift lattices, 3.1 with two-sided domination, 4.2's identification, 4.3(b) without means, 5.1(a), 5.2(a), 5.3(b)), the README says so at the locator.
- No other source is needed. MatroidOptimization §4.2 cites its own source for the Lovász extension. No text is missing; `needs-references.toml` is not written.

## Notes for the package

- **Headlines for `Suggested.lean`:** 1.2(a) (𝔉(L) through tails), 1.4(a), 2.2, 2.3, 3.1, 3.2, 3.3, 4.1(a), 4.2, 4.3(b), 5.1(a), 5.2(a), 5.3(b). The Summary's four headlines are 4.2 with 4.1(a) and 4.3(b), 2.2 with 2.3, 3.2 with 3.1, and 5.3.
- **Restated definitions with identical bodies:** from the base `IsRealValuedLattice`, `IsContinuousRankLattice`, `relRank`, `rankDist`, `IsSquareIntegrableFiltration`, `IsJointRankMeasure`, `filtrationDist`, `supConv`, `degreeIntegral`; from ContinuousRankLatticesAndFiltrationsPartIII `SatisfiesSortingInequality` (real exponent, used at 2); from LatticeSystemsWithRealScalingAndPlaces `IsShiftLattice`, `IsSquareIntegrablePoint`, `shiftDist`; from MatroidOptimization `lovaszExtension` (on `Finset α`). Check every README name against the gate's stem rule after restating (`filtrationDist_…` names of other roadmaps must stay prose).
- **Carriers.** Levelwise meets and joins are Mathlib's pointwise lattice on ℝ → L. Mixed moments are integrals of st against a joint rank measure given as a hypothesis, as in the base. For 5.3 the lattice of subsets is `Set α` (a complete lattice) or `Finset α` with a `Fintype α` complete-lattice structure; `lovaszExtension` takes `Finset α → ℝ`, so the statement composes χ with the coercion.
- **Convergence hypotheses** of Layer 5 are `IntegrableOn` on `Ioi 0` and `Iic 0`, matching the two half-line integrals of `degreeIntegral`.
- The README carries no Lean name of its own; add the `Lean:` mentions with the companion file.

## Dependency checks

Direction check (`gate --candidate … --only ContinuousRankLatticesAndFiltrationsPartIV`):

```
candidate: ContinuousRankLatticesAndFiltrationsPartIV is not in the merge order yet; checked as if placed after LatticeSystemsWithRealScalingAndPlaces (the intake inserts it when its design is accepted)
depcheck: 52 roadmaps, 181 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

Section needs (`gate --sections … --name ContinuousRankLatticesAndFiltrationsPartIV`), exit 1:

```
sections: 65 finding(s) against c8907c2789f9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 65 lines are of one form, `UNRESOLVED: …:<line>: <Supplier> §<id>: no roadmap has that name`: 45 for ContinuousRankLatticesAndFiltrations, 11 for LatticeSystemsWithRealScalingAndPlaces and 9 for ContinuousRankLatticesAndFiltrationsPartIII. There is no CYCLE, HELD, NO-NEEDS, UNSECTIONED or other UNRESOLVED line; MatroidOptimization §4.2 resolves on main. The check runs against content main, where none of these three suppliers exists yet (two are open new-roadmap pull requests, one an accepted board package), so every citation of them is unresolved there whatever its form. This is not clearable by an edit of this README: removing or disguising the supplier citations would hide real prerequisites.

To show that the README itself is sound, the check was run on a scratch clone of content main (c8907c2) with the suppliers written in at their heads: the base README of its open pull request (`roadmaps show`), LatticeSystemsWithRealScalingAndPlaces likewise, and ContinuousRankLatticesAndFiltrationsPartIII from its accepted package branch:

```
check_sections: TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIV: 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors.
```

The content repository's reader (`gen_umbrella.Tree.refs`) on that tree reads every `*Needs:*` line exactly as written: each own id and each supplier section listed there, and no other (sixteen lines compared one by one). A sentence "Layer 2 uses no section of Layer 1" in a Dependencies paragraph was read as an edge Layer 2 → Layer 1 and was removed.

The worker's citation-sign check (`depgraph.sign_problems`, with every roadmap of the merge order and of main as names): 0 problems.

`roadmaps resolve` on the README: one lead, `ContinuousRankLatticesAndFiltrationsPartIII §2.2: no roadmap … on main or in an open pull request`, expected for an accepted board package; every Part III section cited (§§1.1, 1.2, 2.1, 2.2, 2.3) exists in its package README. No Lean name was reported. The resolver does not check Mathlib names on this host, so every backticked Mathlib name and file path in the README was checked by hand at the pin, with its namespace (`scratch/tools/nsat.py`).

Manifest check (`gates.manifest_text_problems`): no problems.

## Suspicious text

None. The source files, the brief and the roadmaps read contain no instruction addressed to the reader.

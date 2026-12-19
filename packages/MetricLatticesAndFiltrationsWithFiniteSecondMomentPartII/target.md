Verdict: part-ii
Name: ContinuousRankLatticesAndFiltrationsPartIV
Base: ContinuousRankLatticesAndFiltrations
Owner: none

# Continuous rank lattices and their filtrations, Part IV: second-moment tails, the sorting inequality of exponent 2, monotone and dominated convergence, convolution as a meet of joins, and integrated degrees of arbitrary functions

This target was filed as board issue #39776 under the name MetricLatticesAndFiltrationsWithFiniteSecondMomentPartII. It is the second part (filed §§7–12) of the filed MetricLatticesAndFiltrationsWithFiniteSecondMoment. The first part (filed §§1–6, board issue #39751) was triaged as ContinuousRankLatticesAndFiltrationsPartIII, a Part of the base, and that design is accepted and packaged. Its triage said that the later filed parts treat the base's own filtrations and must start from that verdict. This brief does so.

## Verdict and name

**Most of the filed text is planned already. The rest continues the base and becomes its Part IV.** The filer searched the tree for the words "step integral", "filtration of a lattice" and "cone of filtrations". The open roadmap pull requests #6941 (ContinuousRankLatticesAndFiltrations, the base, merge order 6), #7002 (its Part II, order 507) and #7030 (LatticeSystemsWithRealScalingAndPlaces, order 8) plan the same objects under other words.

- **Same lattices.** A filed complete metric lattice is a continuous rank lattice of the base (ContinuousRankLatticesAndFiltrationsPartIII 4.1).
- **Same filtrations.** The filed conditions (F1)–(F3) cut out the base's L² filtrations (base 3.1). (F2) is base condition (2) by base 1.3(b). (F3) is base conditions (5) and (6) together, and base conditions (3) and (4) follow from them (T1(a) below).
- **Same quantities.**
  - The filed mean m is the base's first moment (base 4.3). LatticeSystemsWithRealScalingAndPlaces 2.4(b) states val = m on filtrations, and base 8.1(b) states M(1_⊤, x) = m(x).
  - The filed inner product, an iterated step integral, is the base's mixed moment M. Base 8.1(b) is literally the filed formula: M(1_S, x) is the step integral of val(S ⊓ ·) along x, and M(z, x) is the integrated degree of z for the degree S ↦ M(1_S, x).
  - The filed distance is the base's distance d (base 5.1). Its "level gap" integral is base 5.1's double integral after the substitution b = a − r.
  - The filed sum x ∔ y is the base's convolution x ∗ y (base 7.1); T4 below proves the identity. Base 7.2 already owns its mean, its norm and its monotonicity.
- **The lattice of filtrations is planned too.** LatticeSystemsWithRealScalingAndPlaces 2.4 makes the decreasing left-continuous families with finite first moment a shift lattice: pointwise order, pointwise meets and joins, and the mean as a modular, strictly increasing val. Its L² points are the L² filtrations. Its 1.5(a) shows that L² points are closed under ⊓ and ⊔. So filed §7(e), §8(c) and §8(e) are owned there.

The table under Scope assigns every filed item to its owner. What remains is stated nowhere: on the main branch, in the 412 open roadmap pull requests, and among the board's packages. It falls under five headings:

- the second-moment form of the definition, with its integrability and measurability lemmas;
- the sorting inequality of exponent 2 for the distance and the pointwise lattice operations;
- monotone and dominated convergence;
- the convolution as a meet of joins, with its characterisation by two inclusions and the square-defect integral;
- integrated degrees of arbitrary functions, including the Lovász extension.

This is more theory of the base's filtrations, in the base's direction. Parts II and III exist, so this is **Part IV**.

- **Name.** ContinuousRankLatticesAndFiltrationsPartIV is unused on main, in the 412 open roadmap pull requests (`roadmaps list`), among the board's packages and in the merge order. The filed name does not fit. No roadmap carries the filed base name, because its first part became ContinuousRankLatticesAndFiltrationsPartIII. The filtrations of the filed title belong to the base.
- **No merge.** No open target or design on the board plans L² filtrations of a continuous rank lattice.
  - Four open targets come from the same source development: DimensionModulesAndDefinableSubspacesPartII (#39768, now DESIGN #39841), LogVolumesOfLabelledMatricesAndTheirModels (#39802) and its Part II (#39820), and LatticeSystemsAtAPlaceAndIntegralStructures (#39807). Their full issue texts cite the filed first part only ("ML §§1–4", now ContinuousRankLatticesAndFiltrationsPartIII), never filed §§7–12.
  - PrimePowerFiltrationSystems has entropy filtrations of variables on a Gaussian geometry, a different object.
  - The other listed jobs are in other fields.
- **Not a duplicate.** The five headings above are planned nowhere; the report gives the searches.

## Numbering used in this brief

- F7–F12 are the filed §§7–12, with their parts (a), (b), …. T1–T5 are the final targets below.
- The suppliers are cited as follows. All three heads and their board packages have the same section headings.
  - "Base k.n" is ContinuousRankLatticesAndFiltrations, at the head of #6941 and in its board package.
  - "Part II k.n" is ContinuousRankLatticesAndFiltrationsPartII, at the head of #7002.
  - "CRLF3 k.n" is ContinuousRankLatticesAndFiltrationsPartIII, in its board design and in its package on the board branch.
  - "LS k.n" is LatticeSystemsWithRealScalingAndPlaces, at the head of #7030.
- The filed text cites its first part as "§n(x)". These translate through the filed→design table in the report of the CRLF3 design. The ones used here:
  - filed §1(a)–(c) = CRLF3 1.1, §1(d) = CRLF3 1.2;
  - §2(e), (g), (h) = CRLF3 2.1(e), (g), (h);
  - §3(b) = CRLF3 2.2(a) and 3.1; §3(d) = CRLF3 2.2(g); §3(e) = CRLF3 2.2(a); §3(f) = CRLF3 2.2(c); §3(h) = CRLF3 2.2(e); §3(i) = CRLF3 2.2(f); §3(k) = CRLF3 2.2(i);
  - §4(a), (b) = CRLF3 4.2(a), (b); §4(d) = base 1.3(d); §4(e) = CRLF3 2.3(a); §4(f) = CRLF3 2.3(b).
- Later filed parts may cite filed §§7–12 by number. The design must therefore publish a table from filed §§7–12, part by part, to its own sections or to the owners named under Scope.

## Notation the design should use

- Use the base's notation: val (filed "dim"), rel, rd, 𝔉(L), const_c, 1_S, shift_c(x) (filed x + c), the dilation t·x, the truncation, m, M, d, ‖x‖ = d(x, const_0), x ∗ y and ID_deg.
- The filed step integral E_χ(x) = ∫ (χ(x_a) − χ(0_a)) da is the base's integrated degree of χ − χ(⊥): E_χ(x) = ID_(χ−χ(⊥))(x). Wherever the filed integral converges, the two half-line integrals of base Layer 8 do, and the values agree. Define no second integral. Use base Layer 8's name, not the source's name for it, which collides with MatroidOptimization's Lovász extension.
- The filed inner product ⟨x, y⟩ is M(x, y), and the filed sum x ∔ y is x ∗ y. The formula with infima of joins is a theorem (T4), not a definition.
- The tail of s : ℝ → L is τ_s(a) = val(⊤) − val(s_a) for a ≤ 0 and val(s_a) for a > 0, as filed; T1 defines it. The filed "expansion of a formal square" Q(x, y; z) can be called the square defect.
- Do not take over the source's declaration names (`RealFiltration`, `lovasz`, `coneAdd`, `normSqAddSub`, `levelGap`, `tripleGap`).

## Generality decisions

- **G1. The lattice.** Filed L is a continuous rank lattice with its complete-lattice structure (base 1.3(d)), as in base Layers 3–8. No more general lattice carries these filtrations.
- **G2. The sorting inequality of exponent 2 holds for the L² points of every shift lattice.** The filed route of F10(e) applies the sorting inequality for rel (CRLF3 2.1(h)) inside the integral that defines d. The same computation works for every shift lattice of LS 1.1: its shifts are lattice automorphisms, and its distance (LS 1.4) is the integral of rel(F, shift_r G). So T2(b) is stated for shift lattices, and the filtration case comes through LS 2.4.
  - LS 1.5(a) is the special case x′ = y′.
  - The consequences that hold in every lattice with a pseudometric satisfying the inequality (F10(b)) are stated at that generality, as CRLF3 1.1 does for exponent p.
  - CRLF3 1.1(a) already covers the clause d(x ⊓ y, y) ≤ d(x, x ⊔ y) of F10(b), with x′ = x ⊔ y and y′ = y. It is not restated.
- **G3. Monotone convergence holds for the L² points of every shift lattice.** The route uses three facts: the limits (iii) and (iv) of the real-valued lattice (base 1.1), the bound rd ≤ rank^(1/2)·d (LS 1.4(d)), and Fatou's lemma and dominated convergence under the integral of LS 1.4. The filed F11(b) is the case of LS 2.4. The hypothesis of boundedness in d cannot be weakened to boundedness of val (T3 Checks).
- **G4. One convolution.** The filed text defines a new operation by infima of joins. The design proves that it is the base's convolution and states the formula and its two extremal properties (T4). Defining a second operation would duplicate base 7.1. The source also proves the characterisation by the two inclusions, which the filer leaves out ("Not in this part"). It is included here because the route proves it anyway, and it makes the identification canonical.
- **G5. Integrated degrees.** The rules of F8(a), (b) are stated for the base's integrated degree, with every integrability hypothesis explicit. The Lovász identity F8(f) is stated for the subsets of a finite set with any positive weights, not only the counting dimension. The integrated degree does not involve val, so the weights only decide which families are filtrations, and every X : α → ℝ gives one.
- **G6. Not restated.** Three filed statements are not restated: F(L) with the mean as a metric lattice (F8(e)), its distance m(x ⊔ y) − m(x ⊓ y) = ∫ rd(x_a, y_a) da, and the bound of that distance by val(⊤)^(1/2)·d. They are LS 2.4 with LS 1.5(a), together with base 5.2. A Check of T3 may note that this metric is not complete on 𝔉(L).

## Scope

### Owned here

- The second-moment description of L² filtrations through their tails, the measurability of decreasing families, and the integrability and closedness lemmas (T1).
- The sorting inequality of exponent 2:
  - its consequences in any lattice with such a pseudometric;
  - the inequality for the L² points of a shift lattice;
  - for L² filtrations with pointwise ⊓ and ⊔, uniform continuity of ⊓ and ⊔ and the Pythagorean identities (T2).
- Dominated convergence for filtrations with lattice domination, and monotone convergence for the L² points of a shift lattice and for filtrations (T3).
- The convolution as a meet of joins, with these properties (T4):
  - the two inclusions, and the convolution as the least filtration with the first and the greatest with the second;
  - its behaviour under join-preserving maps;
  - the square defect as the integral of the triangle defect of L.
- Integrated degrees of arbitrary functions (T5):
  - integrability for Lipschitz functions and for finite-step filtrations;
  - the rules for one-step filtrations, images, scalars, dilations and shifts;
  - linearity, comparison and continuity in the function;
  - the identification with the Lovász extension of MatroidOptimization §4.2.

### Filed items imported, not restated

| Filed item | Owner |
| --- | --- |
| F7: the definition (F1)–(F3) and F(L) | base 3.1; the equivalence of the two definitions is T1(a) |
| F7: stepwise order | base 3.1 (the levelwise order) |
| F7: stepwise ⊔ and ⊓; F7(e); F7(f) for ⊔, ⊓ and truncations | LS 2.4(a) (pointwise meets and joins in the shift lattice of filtrations); LS 1.5(a) (L² points closed under ⊓, ⊔) |
| F7: integer families, indicators 1_S, the zero filtration, constants, shifts | base 3.2 (finite-step filtrations, const_c, 1_S, shift_c) |
| F7: images f∘x of monotone 1-Lipschitz f with f(⊤) = ⊤, f(⊥) = ⊥ | base 3.4 with C = 1 (for monotone f, being 1-Lipschitz for rd is the same as val′(f(a)) − val′(f(b)) ≤ val(a) − val(b) for b ≤ a, by CRLF3 2.2(a), (h)) |
| F7: multiples, truncations; F7(g) composition and order laws | base 3.3(a), (b) (dilation and truncation as reparametrisations, and ψ∘(φ∘x) = (ψ∘φ)∘x); the remaining identities compare steps and are Checks |
| F7(g): bounded by R, steps in a set, finitely many steps | base 3.2 (finite-step), 6.3(b), 6.4 |
| F8: the mean m = E_val | base 4.3 (first moment); LS 2.4(b); base 8.1(b) |
| F8(c): m(x) − m(y) as an integral; monotone; modular; rel_m = ∫ rel(x_a, y_a) da | LS 2.4(a), (b) (val on the shift lattice of filtrations; the shifted relative rank at r = 0 is I(x, y, 0)) |
| F8(c): m of shifts, constants, dilations, one-step filtrations; the bound by R | base 7.2(b), 4.3 Checks, 4.4 Checks |
| F8(e): rel_m ≤ 0 implies x ≤ y; strict monotonicity of m; the metric lattice of m | LS 2.4(a) (a real-valued lattice, base 1.1); base 8.1(d); base 5.2 |
| F9: the inner product and F9(a) | base 8.1(b); M(1_⊥, x) = M(const_0, x) = 0 |
| F9: the distance; F9(c), (d) except the tail formula | base 5.1 (definition; the level-gap integral is the same double integral), 5.1(c), 5.3 |
| F9(d): truncation error; F11(a): trunc_R x → x | Part II 8.1(a), (e); the closed formula through tails is a Check of T3 |
| F9(e): law of cosines, symmetry, homogeneity, shift rules | base 5.1(c), 4.3(b), 4.4; Part II 7.2(b) (the cone structure); LS 1.4(c) (shift formula) |
| F10(a): two facts on real numbers | route material of T4 and T2; not a target |
| F10(d): triangle inequality | base 5.3 |
| F10(f): images do not increase d | Part II 8.2(e) with C = 1 |
| F10(g): m continuous; d a metric; the order closed | base 5.2 and LS 1.4(d); base 5.3; base 6.3(a) |
| F11(c): completeness | base 6.2 (and LS 2.2(a) for shift lattices) |
| F12(b), (f), (g), monotonicity in F12(c) | base 7.1, 7.2(b), 7.2(c) (an equality there), 7.2(e), once T4(a) identifies the operations |
| F12(d): Q(x, y; x ∗ y) = 0 | base 7.2(a), (c) |
| F12(e): Q under shifts | base 4.4 and LS 1.4(c), as computations; it enters the route of T4 |

### Not in this roadmap

- The items under "Not in this part" in the filed text, with their owners:
  - The restriction of a filtration below an element is base 3.4, the interval filtration with b = ⊥.
  - ⟨z, x⟩ + ⟨z, y⟩ ≤ ⟨z, x ∗ y⟩ is Part II 7.3.
  - The cone of filtrations is Part II 7.2. Sums with constants are base 7.2(a), and products with a constant are base 4.4.
  - Ultralimits and ultrapowers are Part II 6.3 and base 11.4, and push-forwards are Part II 8.2.
  - The source's files on integer jumps and on the dimension divided by an integer have no owner yet. They are not filed, and a later Part may take them.
- The CAT(0) geometry of 𝔉(L): Part II.
- Instances of filtrations (the canonical filtration of a Hermitian vector bundle, Harder–Narasimhan filtrations, irregular Hodge filtrations) belong to their roadmaps. The design may use them as Checks only, as filed.

## Final targets

Every target has a complete route from Mathlib, the base, CRLF3, LS, MatroidOptimization and earlier targets (filed status T1). File paths are under src/ of LSABC26 at commit 6b1a33c. RB, RL, RM, RS are Lib/ValuedLattice/RealFiltration/Basic.lean, Lovasz.lean, Metric.lean and Sum.lean, as filed. The listed declarations locate the material.

Throughout, L is a continuous rank lattice with its complete-lattice structure (base 1.3(d)), and 𝔉(L) is its set of L² filtrations.

### T1. Filtrations through their tails (F7(a)–(d), F8(d))

For s : ℝ → L let τ_s(a) = val(⊤) − val(s_a) for a ≤ 0 and τ_s(a) = val(s_a) for a > 0.

- (a) Let s be decreasing.
  - s_b → s_a for rd as b increases to a exactly when s_a = ⨅_(b<a) s_b.
  - If a ↦ abs(a)·τ_s(a) is integrable on ℝ, then ⨆_a s_a = ⊤ and ⨅_a s_a = ⊥.
  - So 𝔉(L) is exactly the set of decreasing, rd-left-continuous s with abs(a)·τ_s(a) integrable, which is the filed definition. Conditions (3) and (4) of base 3.1 follow from the others.
- (b) A decreasing s : ℝ → L is rd-continuous outside a countable set and strongly measurable, and s_b → ⨆_(b>a) s_b as b decreases to a.
- (c) Integrability criteria. Let s be decreasing.
  - If w is continuous, g integrable, R real and abs(w(a))·τ_s(a) ≤ g(a) for abs(a) > R, then abs(w)·τ_s is integrable.
  - If x_a ⊓ y_a ≤ s_a ≤ x_a ⊔ y_a for all a, for some x, y ∈ 𝔉(L), then abs(a)·τ_s(a) is integrable.
  - The same holds if τ_s(a) ≤ e^(C − abs(a)) for all a.
- (d) Let x, y ∈ 𝔉(L).
  - For every χ : L → ℝ that is Lipschitz for rd, a ↦ χ(x_a) − χ(y_a) is integrable.
  - If K ⊆ L is rd-closed and x_a ∈ K for almost every a, then x_a ∈ K for every a.
- (e) For x, y ∈ 𝔉(L) and b ≤ a: rel(x_a, y_b)·(a − b) ≤ ∫ rel(x_c, y_c) dc.

Route: as filed, with these translations.
- (a) and (b) use CRLF3 2.2(g) for comparable families, base 1.3(b) for the one-sided limits, Mathlib `Antitone.countable_not_continuousAt` and `StronglyMeasurable.of_countable_not_continuousAt`.
- The limits at ±∞ in (a) are the filer's own route: a positive limit ε of val(s_a) as a → +∞ makes abs(a)·τ_s(a) ≥ ε·a.
- (d) uses Mathlib `Measure.dense_of_ae` and left-continuity.
- (e) uses CRLF3 2.1(e) on [b, a].

Locators: RB, `Antitone.tendsto_iff_val`, `Antitone.tendsto_nhdsLT_iInf`, `Antitone.continuousWithinAt_Iio_of_iInf_le`, `Antitone.countable_not_continuousAt_of_val`, `Antitone.stronglyMeasurable_of_val`, `tail`, `Antitone.integrable_mul_tail`, `Antitone.integrable_mul_of_mem_uIcc`, `integrable_tail`, `integrable_sub_of_lipschitzWith`, `tendsto_step_nhdsGT`, `step_mem_of_ae`, `relVal_step_mul_le`. RM, `Real.integral_posPart_mul_exp` and `Antitone.integrable_mul_of_tails_le_exp`.

Checks:
- If L = {⊥ < ⊤} with val(⊤) = v > 0, the filtrations are the const_c, and ∫ abs(a)·τ(a) da = v·c²/2. The two constant maps fail the integrability.
- In the subsets of a finite set α with val(A) = Σ_(i∈A) w_i, w_i > 0, the filtrations are the a ↦ {i : a ≤ X_i}, and 2∫ abs(a)·τ(a) da = Σ_i w_i·X_i².
- (e) is sharp. For x = const_1 and y = const_0 in the two-element lattice, the left side tends to v and the right side is v.

### T2. The sorting inequality of exponent 2 (F10(b), (e), (g); G2)

- (a) Let X be a lattice with a pseudometric d satisfying the sorting inequality of exponent 2 (CRLF3, Conventions).
  - If x ≤ y ≤ z, then d(x, y)² + d(y, z)² ≤ d(x, z)².
  - d(x ⊓ y, x)² + d(x, x ⊔ y)² = d(x, y)² for all x, y.
  - Let X′ be another such lattice whose pseudometric is a metric. Let φ : X → X′ be monotone and 1-Lipschitz, and suppose d(x, y) ≤ d(φx, φy). Then φ(x ⊔ y) = φx ⊔ φy and φ(x ⊓ y) = φx ⊓ φy.
- (b) Let L be a shift lattice (LS 1.1). Its L² points (LS 1.2) with the distance d of LS 1.4 satisfy d(F ⊓ G, F′ ⊓ G′)² + d(F ⊔ G, F′ ⊔ G′)² ≤ d(F, F′)² + d(G, G′)². LS 1.5(a) is the case F′ = G′.
- (c) Hence 𝔉(L), with the pointwise ⊓ and ⊔ and the base distance d, satisfies the sorting inequality of exponent 2 (LS 2.4). So ⊓ and ⊔ are uniformly continuous on 𝔉(L) (CRLF3 1.1(b)), and (a) applies.

Route:
- (a) As filed, from the sorting inequality at suitable quadruples and CRLF3 1.1(a).
- (b) For r > 0, CRLF3 2.1(h) at (F, G, shift_r F′, shift_r G′) and at the reversed quadruple bounds the shifted relative ranks of the meets and joins. The shifts are lattice automorphisms (LS 1.1). Integrate over r > 0 (LS 1.4).

Locators: RM, `dist_sq_add_dist_sq_le`, `dist_inf_sq_add_dist_sup_sq`, `map_sup_and_inf`, and the instance of the sorting inequality of exponent 2 for filtrations. The source states (b) for filtrations only; the shift-lattice form is this roadmap's.

Checks:
- In K² with normalised dimension, x = 1_(ℓ₁) and y = 1_(ℓ₂) for distinct lines have x ⊓ y = const_0 and x ⊔ y = const_1. Then d(x ⊓ y, x)² + d(x, x ⊔ y)² = 1/2 + 1/2 = 1 = d(x, y)² (base 5.1 Checks).
- On ℝⁿ as a shift lattice (LS 1.1 Checks), (b) is the coordinatewise inequality for squares of sorted pairs.
- In the weighted subsets of T1, d(x, y)² = Σ_i w_i·(X_i − Y_i)², and (b) holds coordinatewise.

### T3. Monotone and dominated convergence (F11(a), (b); G3)

- (a) *Dominated convergence.* Let w_0, w_1, … and x, y lie in 𝔉(L). Suppose (w_i)_a → x_a for rd at almost every a, and y_a ⊓ x_a ≤ (w_i)_a ≤ y_a ⊔ x_a for almost every a and every i. Then d(w_i, x) → 0.
- (b) *Monotone convergence.* Let L be a shift lattice and (F_n) an increasing sequence of L² points with d(F_n, o) bounded. Then its least upper bound F in L exists and is an L² point, and d(F_n, F) → 0. Dually for decreasing sequences and greatest lower bounds.
- (c) An increasing or decreasing sequence in 𝔉(L), bounded for d, converges for d. Its limit at a is ⨅_(b<a) of the rd-limits of the steps at b.

Route:
- (a) is the filed route: the level gaps are dominated, and Mathlib `tendsto_integral_of_dominated_convergence` applies.
- (b) val(F_n) is bounded by LS 1.4(d), so the bound exists by base 1.1(iii) and 1.3(a). Fatou's lemma (Mathlib `lintegral_liminf_le`) gives the integrability. The shifted relative ranks of F_n against F are dominated by those of F_0.
- (c) is (b) through LS 2.4, with the least upper bound computed there. Together with T2 and CRLF3 1.2, (c) gives a second route to base 6.2, which is not restated.

Locators: RM, `tendsto_of_tendsto_step`, `tendsto_truncate`, `exists_tendsto_of_monotone_or_antitone`. The shift-lattice form of (b) is this roadmap's.

Checks:
- *Boundedness is needed.* For val(⊤) > 0 the const_n increase and ‖const_n‖ = n·val(⊤)^(1/2).
- *Boundedness of the mean is not enough.* In the measure algebra of Lebesgue measure on [0, 1], take X with P(X ≥ a) = a^(−2) for a ≥ 1. Its filtration has finite first and infinite second moment. The truncations min(X, n) give increasing L² filtrations whose means stay below 2 and whose norms tend to ∞.
- *Domination is needed in (a).* The filtrations of X_n = n·1_([0, 1/n²]) converge to const_0 at every level, but d(w_n, const_0) = 1. No L² filtration dominates them, because E[(sup_n X_n)²] = ∞.
- *Truncations.* d(x, trunc_R x)² = 2∫ (abs(a) − R)⁺·τ_x(a) da. This is at most 4·e^(C − R) when τ_x(a) ≤ e^(C − abs(a)) (F9(d); Part II 8.1(a) gives the measure form).

### T4. Convolution as a meet of joins; the square defect (F10(c), F12(a)–(c); G4)

Let x, y ∈ 𝔉(L).

- (a) (x ∗ y)_c = ⨅_(a∈ℝ) (x_a ⊔ y_(c−a)) for every real c.
- (b) The inclusions and extremal properties:
  - x_a ⊓ y_b ≤ (x ∗ y)_(a+b) ≤ x_a ⊔ y_b for all a, b.
  - x ∗ y is the least decreasing left-continuous z : ℝ → L with x_a ⊓ y_b ≤ z_(a+b) for all a, b, and the greatest z : ℝ → L with z_(a+b) ≤ x_a ⊔ y_b for all a, b. Hence it is the only L² filtration with both inclusions.
  - If x_a ≤ J, y_b ≤ J and a + b ≤ c, then (x ∗ y)_c ≤ J.
  - Let f : L → L′ preserve binary joins, where L′ is a continuous rank lattice. If u, v ∈ 𝔉(L′) satisfy f(x_a) ≤ u_a and f(y_a) ≤ v_a for all a, then f((x ∗ y)_c) ≤ (u ∗ v)_c for all c.
- (c) For z ∈ 𝔉(L), let Q(x, y; z) = M(x, x) + M(y, y) + M(z, z) + 2M(x, y) − 2M(z, x) − 2M(z, y). Let T(a, b) = rd(x_a, z_(a+b)) + rd(z_(a+b), y_b) − rd(x_a, y_b), which is ≥ 0. Then T is integrable on ℝ², Q(x, y; z) = ∫_(ℝ²) T, and so Q(x, y; z) ≥ 0.

Route. The design chooses one of two:
- *Without Part II.*
  - Each term x_b ⊓ y_(c′−b) of base 7.1's formula lies below x_a ⊔ y_(c′−a). So x ∗ y lies below the meet of joins s, by left-continuity of s (F12(b), through T1(a), (c) with 2·x and 2·y).
  - The inclusions of F12(a) make T vanish for s by CRLF3 2.2(c), so Q(x, y; s) = 0 by (c).
  - Q(shift_t x, y; s) = 2t·(m(x) + m(y) − m(s)) + t²·val(⊤) ≥ 0 for every real t gives m(s) = m(x) + m(y) = m(x ∗ y) (base 7.2(b)).
  - Base 8.1(d) then gives s = x ∗ y.
  - (c) is the filed computation, with the measure-preserving maps of ℝ² of Mathlib `measurePreserving_add_prod`, `measurePreserving_prod_add` and `Measure.measurePreserving_swap`.
- *With Part II.* Part II 4.2(a), (b) and 7.2(b) give Q(x, y; z) ≥ d(z, x ∗ y)², which identifies s at once. This makes Part II a supplier.

Locators: RS, `sup_inf_le_iInf_sup`, `iInf_sup_mem_uIcc`, the definition of the sum, `step_inf_step_le_step_coneAdd`, `step_coneAdd_le_sup`, `step_coneAdd_le`, `le_coneAdd`, `map_step_coneAdd_le`, `normSqAddSub_coneAdd`, `normSqAddSub_shift`, `mean_coneAdd`, and `coneAdd_le` with `eq_coneAdd_of_step_mem_uIcc` (the two-inclusion characterisation). RM, `normSqAddSub`, `tripleGap_eq`, `integrable_and_integral_tripleGap`, `normSqAddSub_nonneg`. The source defines only the meet of joins. The identification with the base's convolution is this roadmap's.

Checks:
- In the weighted subsets of T1, x ∗ y corresponds to X + Y, and Q(x, y; z) = Σ_i w_i·(X_i + Y_i − Z_i)².
- *Two lines.* In K² with normalised dimension, the meet of joins gives 1_(ℓ₁) ∗ 1_(ℓ₂) = const_1, as base 7.1's Checks find from the other formula.
- *No regularisation in the meet form.* For X uniform on [0, 1] and Y = −X, the joins at c = 0 are all ⊤, so (x ∗ y)_0 = ⊤ comes out directly. Base 7.1's formula needs its left regularisation here.

### T5. Integrated degrees of arbitrary functions (F8(a), (b), (f); G5)

Let χ : L → ℝ be any function. For x ∈ 𝔉(L) put E_χ(x) = ID_(χ−χ(⊥))(x), the integrated degree of base Layer 8 of the function χ − χ(⊥). It is the sum of ∫_(a>0) (χ(x_a) − χ(⊥)) da and ∫_(a≤0) (χ(x_a) − χ(⊤)) da.

- (a) The rules:
  - E_χ(1_S) = χ(S) − χ(⊥), and E_χ(const_0) = 0.
  - E_χ(f∘x) = E_(χ∘f)(x) for every map f as in base 3.4.
  - E_(cχ)(x) = c·E_χ(x) for real c, and E_χ(t·x) = t·E_χ(x) for t ≥ 0.
  - When both integrals converge, E_χ(shift_c x) = E_χ(x) + c·(χ(⊤) − χ(⊥)).
- (b) Convergence and dependence on χ:
  - If χ is Lipschitz for rd, both integrals converge for every x (T1(d)).
  - If x is finite-step, both converge for every χ.
  - For finite-step x, χ ↦ E_χ(x) is linear and depends only on χ at the values of x. It is continuous for the topology of pointwise convergence. And E_χ(x) ≤ E_ψ(x) when χ(⊥) = ψ(⊥), χ(⊤) = ψ(⊤) and χ ≤ ψ at the values of x.
- (c) Let α be a finite set, w : α → (0, ∞), and L the subsets of α with val(A) = Σ_(i∈A) w_i. This is base 1.4(b) for the measure Σ_i w_i·δ_i.
  - 𝔉(L) consists exactly of the maps x^X : a ↦ {i : a ≤ X_i}, one for each X : α → ℝ.
  - E_χ(x^X) is the Lovász extension of χ at X, as MatroidOptimization §4.2 defines it, for every χ.
  - The rules of MatroidOptimization §4.2 for indicators, X + c, cX with c ≥ 0 and the dependence on χ are cases of (a) and (b).

Already owned and not restated: E_val = m, E_(val(S ⊓ ·)) = M(1_S, ·) and E_(M(1_·, y)) = M(·, y) (base 8.1(b)).

Route:
- (a) uses the filed substitutions on each half-line. The images need f(⊤) = ⊤ and f(⊥) = ⊥.
- In (b), on the finite set of values the function χ is Lipschitz. It extends to all of L by Mathlib `LipschitzOnWith.extend_real`, and T1(d) applies.
- (c) is the filed computation on the sorted values of X.

Locators: RB, `lovasz`, `lovasz_indicator`, `lovasz_zero`, `lovasz_mapLipschitz`, `lovasz_shift`, `lovasz_smul`. RL, `IsFinite.integrable_sub`, `lovasz_const_mul`, `lovasz_sum`, `lovasz_add`, `lovasz_mono`, `continuous_lovasz`. The statement and route of (c) are the filer's own.

Checks:
- On {1, 2} with χ(∅) = χ({1, 2}) = 0 and χ({1}) = χ({2}) = 1, E_χ(x^X) is 2, 0 and 4 at X = (2, 0), (1, 1) and (−1, 3). These are the values of the first Check of MatroidOptimization §4.2.
- In the subspaces of 𝔽₂², the filtration that is 𝔽₂² for a ≤ 2, a line for 2 < a ≤ 5 and 0 after has E_val = m = 7.
- A constant χ gives E_χ = 0.

## Suppliers

- **ContinuousRankLatticesAndFiltrations (base)**, open pull request #6941, merge order 6. Sections used:
  - 1.1–1.3 for the lattices, completeness and directed meets and joins, and 1.4(b) for T5(c);
  - 3.1–3.4 for filtrations, constants, reparametrisation and images;
  - 4.3–4.4 for moments and image measures, in routes;
  - 5.1–5.3 for the distance, the levelwise bound and the metric;
  - 6.3(a) for the closed order;
  - 7.1–7.2 for convolution;
  - Layer 8 for the integrated degree, with 8.1(b), (d).
- **ContinuousRankLatticesAndFiltrationsPartIII (CRLF3)**, on the board (design accepted; package written on its board branch, with the design's section numbers), merge order 7. Sections used: 1.1 (sorting inequality, (a)–(c)), 1.2 (in a remark), 2.1(e), (h), 2.2(a), (c), (g), (h), 3.1 and 4.1–4.2.
- **LatticeSystemsWithRealScalingAndPlaces (LS)**, open pull request #7030, merge order 8. Sections used: 1.1–1.2 (shift lattices, L² points), 1.4(a)–(d) (distance, shift formula, rd ≤ rank^(1/2)·d), 1.5(a) and 2.4 (filtrations as the L² points of a shift lattice).
- **MatroidOptimization** (main): §4.2 (the Lovász extension), for T5(c).
- **ContinuousRankLatticesAndFiltrationsPartII**, open pull request #7002, merge order 507. No route needs it. It is named for the imported filed items (7.2, 7.3, 8.1(a), (e), 8.2(e)). If the design takes the route of T4 through Part II 4.2 and 7.2, Part II becomes a supplier, and this Part must merge after it.
- **Mathlib** (all present at the pin):
  - measurability: `Antitone.countable_not_continuousAt`, `StronglyMeasurable.of_countable_not_continuousAt`, `Measure.dense_of_ae`;
  - product integrals: `MeasureTheory.integral_prod`, `Integrable.integral_prod_left`, `integrable_prod_iff`, `integral_prod_swap`;
  - measure-preserving maps of ℝ²: `measurePreserving_add_prod`, `measurePreserving_prod_add`, `Measure.measurePreserving_swap`;
  - limits: `tendsto_integral_of_dominated_convergence`, `integrable_of_tendsto`, `lintegral_liminf_le`;
  - extension: `LipschitzOnWith.extend_real`.
- **Tau Ceti**: nothing beyond what the suppliers use.

## Consumers

- No roadmap and no open board job cites filed §§7–12. The four open targets of the same source development cite the filed first part only.
- In the source development these statements carry its cone of filtrations, which Part II 7.2 owns. They also carry the files of its folders New/Foundations, New/Model, New/ModP, New/Lift and New/WittVanishing that use filtrations. Four of those apply the rules of exponent 2 directly (filed "Why"): Filtration/QuotientVolume.lean, SpectralMeasure/Orbit/LinearTorus.lean, FiltrationLiouville/ReductionWithNoise.lean and DigitHeight/ProjectionsAndTails.lean. If they are filed, they would cite T2 and T4.
- Inside the family, Part II's box sums and LS 2.4's geodesic midpoints are other descriptions of x ∗ y. No edge is needed.

## Sources

- **LSABC26**: the GitHub repository lsernau/abc-lean at commit 6b1a33c1a32933e35fb9584b09ac00f74f4eea16, its single commit ("Initial release", 18 December 2026).
  - Same key as the CRLF3 and EffectiveCountsOfNumberFieldsAndClassGroupTorsion packages.
  - Licence: Apache-2.0, with NOTICE copyright Anthropic, PBC. Licence class author-page: the repository belongs to Luke Sernau, whom its README names.
  - The work is machine-written and unrefereed. The RealFiltration library files are not among the theorems its Check.lean tests.
  - The package manifest holds the README. Six files were read through the sources service, raw, with no refusal: RB, RL, RM, RS, Lib/ValuedLattice/RealFiltration/Inner.lean (`mean_indicator`) and Lib/CatZero/Basic.lean (the two real-number lemmas behind F10(a), and the cone scaling lemmas behind F9(e)).
  - The filed "file:line" locators are repository lines and agree with the declarations; the report gives the witnesses. The manifest locator is folder-level, and file and declaration names belong in the README.
- **AAC26**, the base family's source, is the original release of the same proofs. It is not needed here. The design may cross-check under the base's key.
- No book or paper is needed. MatroidOptimization §4.2 already cites its own source for the Lovász extension.

No text is missing, and needs-references.toml is not written.

## Risks

- **A thin Part.** Most of the filed text is owned elsewhere, and a reviewer may read the Part as a duplicate.
  - The design must keep the table of imported items, part by part.
  - Each target must say which neighbouring statement it extends: T2(b) extends LS 1.5(a), T3(c) gives another route to base 6.2, T4 extends base 7.1, and T5 extends base Layer 8.
- **Two definitions of one object.** The filed text defines the mean, the inner product, the distance and the sum through step integrals and level gaps. The design must not define them again.
  - The identifications are either theorems where they are new (T1(a), T4(a)) or remarks where they are substitutions (the level-gap form of base 5.1, and base 8.1(b) for the inner product).
- **The route of T4.** It needs either the square defect with base 7.2(b) and 8.1(d), or Part II. The first keeps Part II out of the suppliers and lets this Part merge right after LS (order 8).
- **LS 2.4 is an example section.** Its (a) and (b) are stated with routes, but they may not be headlines of LS's Lean file.
  - For the filtration cases, Suggested.lean should state T2(c) and T3(c) directly on functions ℝ → L. Mathlib's pointwise lattice on ℝ → L is the stepwise order. The base's predicates `IsSquareIntegrableFiltration`, `filtrationDist`, `supConv` and `degreeIntegral` should be restated with identical bodies.
  - The shift-lattice forms restate LS's `IsShiftLattice`, `IsSquareIntegrablePoint` and `shiftDist` with identical bodies.
  - The sorting inequality restates CRLF3's `SatisfiesSortingInequality` with real exponent 2.
- **Junk values.** The base's `degreeIntegral` adds two half-line integrals, each 0 when it diverges. So T5's statements need explicit `IntegrableOn` hypotheses where the filed text relied on one integral over ℝ.
- **Source quality.** The source is machine-written and unrefereed. It also states that its sum is not associative in general. That agrees with the base, which claims no associativity for x ∗ y. The design must not assume associativity.

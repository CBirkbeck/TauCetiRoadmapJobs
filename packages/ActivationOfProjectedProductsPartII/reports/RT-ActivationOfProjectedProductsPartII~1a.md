<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45189#issuecomment-8064768432 -->
Red team round 1 pass a (claude) of 3da26b7

Verdict: accepted

**Source independence:** 11 passages compared with 2 sources (OAI26TSF at nine locators, OAI26lib AX/Spirit.lean at two), none shared beyond formulas and declaration names; largest share OAI26lib, 19 of 25 source mentions; contents compared with OAI26TSF §8.3 (Layer 2, 3.10 and Layer 4 have no counterpart run there): independent; the file order of OAI26lib could not be read.

**Research link:** 4.15(c) is the inequality that OpenAI (2026), Finiteness of Tate–Shafarevich groups of abelian varieties over number fields, assumes as Assumption 8.62 and reduces by Proposition 8.43; the roadmap's calculus formalises its §§8.3.1–8.3.3. Rests on the README Summary and OAI26TSF pp. 184–222.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for OAI26TSF and OAI26lib (repository openai/math, unrefereed, read there). Field: mathematics (convex geometry, entropy inequalities over number fields). Authors: OpenAI, not the pull request's author. Fit: serves TateShafarevichFiniteness; only 3.10(e) is statable at the pins.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; three small corrections and two format notes, none blocking. Every statement, Check and worked example of `packages/ActivationOfProjectedProductsPartII/README.md` was read and recomputed where it has a value; the one declaration of `Suggested.lean` and the two supplier units were checked against the pinned libraries; every cross-roadmap citation that can be opened was opened. The sections of ActivationOfProjectedProducts (Part I of the family) cannot be opened anywhere, which the last repair settled as not actionable in this package; it is listed for the human reviewers and under "Not verifiable".

## C01 — The `*Needs:*` lines of 3.10 and 3.11 cite a whole layer of ConvexAnalysisAndDuality where one section each is used.

A reader of 3.10 (line 363) and 3.11 (line 392) is sent to "ConvexAnalysisAndDuality Layer 1 (its section on Fourier–Motzkin elimination)" and "(its section on cuts of a convex body by hyperplanes)", while the routes of the same sections (lines 356 and 388), the Dependencies paragraph of Layer 3 (line 479) and the supplier contracts (lines 703–704) cite the two units by their ids. The units exist in this package with the ids 1.5 and 1.6 (`additions.json`), so the description in words is no longer needed. Write the two lines as the Dependencies paragraph already does: `ConvexAnalysisAndDuality §1.5` in 3.10 and `ConvexAnalysisAndDuality §1.6` in 3.11.

## C02 — The route of the elimination unit applies a Tau Ceti step whose statement asks for a topology and continuous rows, which the unit's own generality does not have.

The unit `additions/fourier-motzkin-elimination.md` is stated for a real vector space `A` with no topology and arbitrary linear forms on `A × B`, and it advertises that generality in its last sentence. Its route and its `*Needs:*` line rest on `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq`. At the pin that theorem (`TauCeti/Analysis/Convex/Polyhedron/Projection.lean`) stands under `variable {V ι : Type*} [AddCommGroup V] [Module ℝ V] [TopologicalSpace V]` and takes rows `g : ι → (V →ᴬ[ℝ] ℝ)`, continuous affine maps; a linear form on a bare vector space is not one until a topology is chosen. The route goes through after a detour (give `A × B` the coarsest topology making the `Fᵢ` continuous), but an implementer has to find it. The step that applies as it stands is the scalar one, `TauCeti.exists_nonneg_mul_le_iff` in `TauCeti/Analysis/Convex/FourierMotzkin.lean` (any linearly ordered field, finitely many rows `a i * t ≤ b i`, no topology), which the route's own sentence on lower and upper bounds for `t` describes. Either cite that declaration in the route and on the `*Needs:*` line, or add the sentence on the topology. The README's own account of the same theorem (3.10, Known, line 361: "on every real topological vector space") is correct as it stands.

## C03 — The Conventions attribute the word "rig" to PressureLawsAndTaggedPacketsPartIV §2.2, which has the object but not the word, and not the statement that it is a station.

"Stations and prices" (line 38) lists "the rig of a context of a kit's flow (the product of the reels of its desks, with port to Ω_c)" among the notions that "are those of PressureLawsAndTaggedPacketsPartIV §2.2". That section, at the head of the pull request that adds the roadmap, never uses the word: its paragraph on the setup of a kit prices a context by "the product of the reels of its desks, the i-th placed at s_i", and its API says that products of ready reels are ready. So a reader who searches the supplier for "rig" finds nothing, and "rig station" (1.2(c), 1.3(d), 2.6(a), 2.7(b)) needs the readiness of that product, which the README gives only inside the route of 1.2(c) (DT/Kit.lean, Kit.rig_ready). Say in the Conventions that the rig is this roadmap's name for the product of the reels of the desks of a context in the setup of a kit (PressureLawsAndTaggedPacketsPartIV §2.2), and that it is ready, hence a station, by the API clause on products of ready reels there.

## N01 — Two other texts add a section 1.5 to ConvexAnalysisAndDuality.

The open pull request that carries SimultaneousFeasibilityOfPricesPartII adds `### 1.5 Alternatives for convex sets` to ConvexAnalysisAndDuality, and the board package of that name records the same unit; this package adds 1.5 (elimination) and 1.6 (cuts). The second to merge renumbers its addition and its citations (here: lines 356, 388, 479, 614, 637, 662, 703–704 of the README, and the docstring of `polyhedralCone_sandwich`).

## N02 — Two library names in the cuts unit lack their namespace.

`additions/cuts-of-convex-bodies-by-hyperplanes.md` writes `IsConvexPolyhedron` (second bullet and the `*Needs:*` line); the declaration at the pin is `TauCeti.IsConvexPolyhedron` (`TauCeti/Analysis/Convex/Polyhedron/Basic.lean`).

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, angular measure d = 1 | [−1, 1]; [0, 1]; all of ℝ | ∫ (1/2)(1+s²)^(−3/2) = [s/(2√(1+s²))]: 1/√2 = 0.707107; 1/(2√2) = 0.353553; 1 | holds; agrees with PressureLawsAndTaggedPacketsPartIV §5.10 Checks (c₁ = 1/2) | none |
| Conventions, sides | e_∗; −e_∗; p₁ − p_∗ | e_∗(dir s) = 1 so side = ∅; side(−e_∗) = ℝ^ι; {s ≤ 1} | holds | none |
| 1.1 Check, sign of offers | z = 0, monotone q_b | q_b(u) ≤ q_b(u+w) ≤ q_b(u) + c gives c ≥ 0 | holds | none |
| 1.1(b) booth inequality | route with s ∈ (0,1) | (1−s)p + s(p + r/s) = p + r; bound (1−s)q + s·c₀ + s·solo(f, r/s) = (1−s)q + s·c₀ + solo(f, r); s → 0 | holds | none |
| 1.2 Check, sign of types | K = [−1,1], two labels, face e_∗ | solo(id, e_∗) = e(x) = 0.707107·0.693147 = 0.490129 > 0, e_∗ ≥ 0 on K | the opposite sign is excluded | none |
| 1.3(b), (c) | U = {0}, V = {0, p}; p ≤ 0 on K | h_V − h_U = p⁺, price rise_K(p)·rangeLog f; rise = 0 gives solo = 0 | holds | none |
| 1.3 Checks | e_∗, −e_∗, p = m₁ on [−1,1] | mass(K) = 0.707107; 0; (1/2)[−(1+s²)^(−1/2)]₀¹ = (1 − 1/√2)/2 = 0.146447 ≤ 2 | holds | none |
| 1.4(a) | h = \|f\| | √(2π)·E\|⟨m, z⟩\| = 2‖m‖ from w({0, m}) = ‖m‖ (ArithmeticTensorProductFormula §1.3(a)) | holds | none |
| 1.4(b) | A ≤ 0, both signs of A + B; f = 0; f = −e_∗, g = 0; f = m₁ − m_∗, g = e_∗; f = c·e_∗ (c > 0), g = 0 | max(A+B, 0) ≤ \|A+B\| + \|A−B\| + 2A in both cases; n(x+y−2n) ≤ ‖ĝ‖² from (x−n)² + (y−n)² ≥ 0 and the parallelogram law; 0 ≤ 2‖ĝ‖²; 0 ≤ 0; √2·0.146447 = 0.207107 ≤ 2; c²·mass(K) > 0 (hypothesis needed) | holds; negative control correct | none |
| 1.5(b) | set of offered prices unbounded below; infimum m > c | weakening gives c; m offered, a smaller offered price contradicts | holds | none |
| 1.5(c) | Step 1 with g := s·p in 1.4(b); Step 2 with w = −max(B,0)·e_∗; r = 0, f = g = id in ℤ/2 | solo(f, r + sp) ≤ 2s²‖p̂‖²·rangeLog f/‖r̂‖ < s·e for small s; total price (1−s)e + solo < e; w, w + r ≤ 0 on K and L; cost s·solo(f, p − w) → 0; with r = 0: f + g = 0 known, solo(id, e_∗) = 0.490129 > 0 | holds; r ≠ 0 needed | none |
| 1.18 | ι = ∅; K = [−1,1], #A = 2; a redundant nonzero form | log #A; 0.490129 (PressureLawsAndTaggedPacketsPartIV §5.11 Checks gives the same); faces are the nonzero members of the cutting set (PressureLawsAndTaggedPacketsPartIV §5.10), chamber unchanged | holds | none |
| 2.6(c) | split of [−1,1] by m₁ | L = [−1,0], R = [0,1], masses 0.353553 each, e = 0.707107·log 2 = 0.490129 = mass(K)·log 2 | equality, as the Check says | none |
| 2.7(a) | d = 0; d = 1 | solo(f, 0) = 0; solo(id, e_∗) = e(x) > 0 | clause d ≤ 0 sharp | none |
| 2.8 | constants; x − (x + c) | read from the empty family; −c constant, transparent | holds | none |
| 3.10(c) Check | ι = ∅, faces a·e_∗, b·e_∗, c·e_∗ | hypothesis at p + q = 1: c ≤ a·p + b·q for all p, q ≥ 0, i.e. c ≤ min(a, b); f = min(a, b)·e_∗ | holds | none |
| 3.10(b) | [−2,−1] and [1,2] | slope (r₁s₁ + r₂s₂)/(r₁ + r₂) ranges over [−2, 2] | hull = convex hull | none |
| 3.10(d) | disjoint X, Y | hypothesis of (c) vacuous: a level-1 sum of points of cone(X) has slope in X, not in Y | holds | none |
| 3.10(e) and `polyhedralCone_sandwich` | X = Y = {0}, Z = V; X a ray, Y = {0}, Z = V; Z = {0}, X = Y = [0,∞) in ℝ; V = ℝ, X = Z = ℝ, Y = {0}, ℓ = id, a = id, b = c = 0 | f = c; f = c with c(e) ≤ a(e) from the hypothesis; f(1) ≤ min(a(1), b(1)); last: hypothesis 0 ≤ 1 holds, f = id and f = 0 both forced, so ℓ > 0 on X ∖ {0} is needed; route: ℓ(p+q) = 0 forces p = q = 0 since ℓ ≥ 0 on X and Y, (0,−1) ∉ bad, g(m,0) ≤ h·g(0,−1) on bad, bad ∋ (p, a(p)), (q, b(q)), (−r, −c(r)) | true as typed; Lean = README | none |
| 3.11(a) | f = 0; f = c·e_∗ (c < 0, c > 0); ι = ∅; m₁ − 2m_∗, 2m_∗ − m₁, m₁ on [−1,1] | all (none excluded by f ≠ 0); all, none; no split ever for ι = ∅ since f = c·e_∗; s − 2 < 0 all, 2 − s > 0 none, split [−1,0], [0,1] | exactly one alternative | none |
| 3.11(c) | d(t) ≥ max_K P(t)(dir s) | rule move from t ↦ d(t)·e_∗ to P | holds | none |
| 3.12 Checks | K = [−1,−1/2], J = [1/2,1]; K = [−1,1], J = [0,1], both orders of the faces | 1/2 − s ≥ 1 on K: none, trim 0; −m₁ splits into [0,1] and [−1,0], the other faces all: L(x) in either order | holds | none |
| 3.13(a) | a face of L_i that is none on K′ | f ≥ 0 on K′, f > 0 on the interior of cone(K′), f ≤ 0 on cone(L_i) | K′ faces L_i | none |
| 3.13(b), transparent x | L ∩ J = ∅ | 3.10(d): g ≤ t·e_∗ on L, g ≥ Q(t) on J; Q(p+q) ≤ g(p) + g(q) ≤ g(p) + t·q_∗ | holds | none |
| 3.13(c), (e) | cell inside R_i; cell missing all R_i; M ⊆ N | one term survives; no such cell under the cover condition (or both sides transparent); cells inside N or with cone interior off cone(N) | holds | none |
| 3.13 Check, facing | [0,1] vs [−1,1], [−3,−2]; [−1,1] vs [0,2], [−2,0] | inside; cone interiors miss; neither | holds | none |
| 4.14(e) | w = 2, n = 2, z = 0.3; w ≤ 0 | knots ∓1/2; tangent(1/2, 0.3) = 0.05, tangent(−1/2, 0.3) = −0.55; \|w\|/n ≥ w/n, strict clauses vacuous | holds | none |
| 4.14(b), (d) Checks | I = ∅; n = 0 | claim 0, load 0 ≤ q·mass/δ, range vacuous without edges; Wet has no case condition, payoff 0 (ActivationOfProjectedProductsPartIII §2.18) | holds | none |
| 4.15 | no edges; a = b = 1/4, k = 2; b − a = 1/(2k) | left ≤ 0 (factor ≥ 0, c ≤ 0), right ≥ 0 by 4.16(a), (c); factor 1, coefficient 8; factor 0 | holds; statement equals the library's `Spirit` (OAI26lib lines 53–84) | none |
| 4.16 Checks | ι = ∅, k = 3; δ = 0 | xCap = 3·log 2·D/Z = log 8·D/Z; fee 0 | holds | none |
| unit 1.5 (elimination) | A = B = ℝ, F₁ = y − x, F₂ = −y; B = 0; n = 0 | F₁ + F₂ = −x, projection [0, ∞); G = F; both sides A | true as typed | C02 (route) |
| unit 1.6 (cuts) | P = [−1,1], g = x; g = x − 5; g = 0; m = 0; P = (−1,1) open | (−1,0), (0,1); P and ∅; both pieces P, formula gives ∅ (nonconstancy needed); int P = int P, union P; cover still holds | true as typed; "closed" is not used by the conclusion, kept as filed | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes (open head) | yes: reads, tests, exact tests | `widen` is defined in 1.1 itself |
| 1.1 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 | yes (open head) | yes: sites, core, Mix_t; configurations, record, holding, scale_t; costs with cold nonarchimedean and the laws mono, free, convex, copy | |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10 | yes (open head) | yes: horizon, reels, prices, stations, labs with the ten laws, the lab's price (Lab.pay), API Roll.cold_zero, Roll.fin_le, Stock.price_push, Stock.scale; charts in 5.10(f) | C03 on "rig" |
| 1.1 | ArithmeticTensorProductFormulaPartX §2.4 | yes (open head) | yes: sites of a scene recalled from PressureLawsAndTaggedPacketsPartII §1.1 | |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes: copy at nonarchimedean flavours, cold among them, with s ⊆ r finite, s nonempty | |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10 | yes | yes: the desk of a ready reel (desk_H); 5.10(e) for U ⊆ V finite, U nonempty | |
| 1.3 | ArithmeticTensorProductFormula §1.1 | yes (open head) | yes: w(S) = √(2π)·∫ max ⟨g, x⟩ dγ | |
| 1.3 | PressureLawsAndTaggedPackets §§1.7 and 1.9 | yes | yes: ent_c; H_x is the ent of f, e_x = H_x(id) | |
| 1.4 | ArithmeticTensorProductFormula §§1.1 and 1.3 | yes | yes: 1.3(a) has w({x, y}) = ‖x − y‖ | |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: (d) for H ≥ 0 continuous, positively homogeneous | |
| 1.18 | PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11 | yes | yes: the fresh sector station as the promoted crown reel; (a) under WAPI, (b) without; 5.10(f) | |
| 2.6 | PressureLawsAndTaggedPacketsPartII §1.3; PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11 | yes | yes: ht_nonneg, ht_prod; mass; the station | |
| 2.7 | PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8 | yes | yes | |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3 | yes | yes: 1.1(c) translation; 2.3(a) "the flow of the setup of every kit satisfies the flow laws" | |
| 3.10 | ConvexAnalysisAndDuality Layer 1 (elimination) | the unit 1.5 of this package | yes: projection along a finite-dimensional factor, continuity of the G_j | C01, N01 |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: (a) cone(K) = {f ≤ 0 for every face} | |
| 3.11 | ConvexAnalysisAndDuality Layer 1 (cuts) | the unit 1.6 of this package | yes: m = 1, P = K closed convex with interior, g nonconstant | C01 |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: sectors, mass, density of Λ in (c) | |
| 4.14 | ActivationOfProjectedProductsPartIII §2.18 | yes (open head) | yes: chunks, Wet, payoff, fleets, as the contract quotes them; its `*Needs:*` is "nothing beyond the libraries", so no cycle | |
| 4.15 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: mass | |
| 4.16 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.11 | yes | yes | |

The sections of ActivationOfProjectedProducts stand in the text, the Dependencies paragraphs and the contracts, not on `*Needs:*` lines; see "Not verifiable".

## Dependency and section checks

    depcheck: 131 roadmaps, 627 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartX (#8408 at 79e6dc6); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ArithmeticTensorProductFormula (#7719 at ad5954d); ActivationOfProjectedProductsPartIII (#8480 at 872a870)
    sections: 0 finding(s) against c74b331620d3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. In the merge order ActivationOfProjectedProductsPartIII (547), PressureLawsAndTaggedPacketsPartIV (548) and ArithmeticTensorProductFormulaPartX (581) stand before this roadmap (582).

## Verified sound

- Declarations read: 1 of `Suggested.lean` and 2 of the supplier units. `polyhedralCone_sandwich` was compared with its elaborated type: finite dimension, three `DualFG` hypotheses for the pairing `LinearMap.id` on `Module.Dual ℝ V` (Mathlib `PointedCone.DualFG`: `∃ s : Finset M, dual p s = C`, so the cone is `{v | ∀ φ ∈ s, 0 ≤ φ v}`, the pairing Tau Ceti's `PointedCone.fg_iff_dualFG` uses), both positivity hypotheses and the level-1 inequality are in the type; it equals README 3.10(e). No section variable, no `set_option`, no sorry'd data, `theorem` throughout, three existing import modules.
- Headline theorems: capacity, the pivot, the sandwich, the angular projection with the resolution, the activation inequality. Only the sandwich for cones is statable at the pins and it is stated; the module docstring names the other five items and the missing carriers. Nothing in the file is padding: the statement does not follow from one library lemma (the pins have the scalar and one-parameter elimination steps, Minkowski–Weyl and Farkas, not the sandwich).
- Targets read: 17 sections with all their lettered clauses and 4 Examples paragraphs; Checks tested: the 37 of the README and the 6 of the two units (table above). No Check is false, vacuous or a restatement.
- Library names: 12 Mathlib and 10 Tau Ceti names opened at the pins; all exist under the names written (`Filter.limUnder`, `le_of_tendsto_of_tendsto`, `ProbabilityTheory.stdGaussian`, `MeasureTheory.integral_mono_of_nonneg`, `parallelogram_law_with_norm`, `Module.finBasis`, `PointedCone.DualFG`, `Submodule.FG.map`, `Convex.closure_interior_eq_closure_of_nonempty_interior`, `InnerProductSpace.toDual`, `abs_sub_abs_le_abs_sub`, `LinearMap.continuous_of_finiteDimensional`; `TauCeti.exists_nonneg_affine_le_iff`, `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq`, `TauCeti.IsConvexPolyhedron.sweep`, `PointedCone.fg_iff_dualFG`, `Matrix.forall_dotProduct_le_iff_exists_vecMul_add_vecMul_eq`, `TauCeti.Convex.signCell` and its four lemmas), N02 aside.
- Sibling citations checked: 22 rows above, and in prose ActivationOfProjectedProductsPartIII §§1.3, 3.16; ActivationOfProjectedProductsPartV §§1.4, 2.9(d), 3.14(c), (d) and its contract for this roadmap (it uses the sections the Downstream paragraph lists and compares its meshing with the planned cuts section); SimultaneousArithmeticRealizationPartIV (§§1.1, 1.2, 2.6(b)); ConvexAnalysisAndDuality §§1.3, 1.4, 2.4 on main; ScatteringDiagrams §1.1 and TensorProductCombinatorics §1.3 on main; LowRankRandomizedAndTensorApproximation §3.6 at the head that adds it; PressureLawsAndTaggedPackets §§1.1, 2.1, 2.3.
- Supplier units: both are general statements of convex geometry, placed after `### 1.4` at the end of Layer 1 of ConvexAnalysisAndDuality on main, whose README names neither 1.5 nor 1.6; no roadmap, Mathlib or Tau Ceti states either (the pins have the one-parameter steps and the sign cells of an arrangement on the whole space, which the units cite); no record line, no gap wording, no source line; their statements follow from the route written in each. Ownership: no other roadmap on main or open declares `polyhedralCone_sandwich` or either unit's declaration.
- Locators verified: all 19 of OAI26TSF (§8.3 p. 184; §§8.3.1–8.3.5 pp. 185, 187, 189, 191, 192; Definitions 8.24 p. 186, 8.25 p. 187, 8.26–8.28 p. 189; the triple crossing lemma p. 191; Definitions 8.41–8.42 and Proposition 8.43 p. 203; Definition 8.61 and Assumption 8.62 p. 222; §14.2 and Theorem 14.1 p. 387; running heads carry the printed numbers), with the twelve comparisons of 4.17 against the text at Definitions 8.24, 8.26, 8.27, 8.41, 8.42, 8.61, Proposition 8.43, Assumption 8.62 and the scores of §14.2; and AX/Spirit.lean of OAI26lib for 4.15 (slot, output, xCap, yCap, Ready, val, Spirit).
- Policy: the pull request changes only the package folder, its report and the two units; no pull-request number, process narrative, machine path or `lemma` in the README or the Lean file; every section has locators and a `*Needs:*` line.
- Earlier finding F01 of the design rounds (the citations of ActivationOfProjectedProducts), settled as not actionable in this package: the reason still holds and it is not raised again.
- Filed text: 17 numbered sections and the 4 preamble paragraphs compared (board issue 41536); departures: none. The two additions the filed §10 addresses to ConvexAnalysisAndDuality §1.3 are carried as the new sections 1.5 and 1.6 at the end of the same layer; the filed §14(d) is carried as the citation of ActivationOfProjectedProductsPartIII §2.18, whose text agrees with it; the first sentence of the filed §6(c) is 1.18; statuses T1/T2 agree section by section; 3.10(e), 3.12(e), 3.13(e), 4.16(f), the Checks and Zie95 are additions.

Source independence: 11 passages compared with 2 sources (OAI26TSF at nine locators, OAI26lib AX/Spirit.lean at two), none shared beyond formulas and declaration names; largest share OAI26lib, 19 of 25 source mentions; contents compared with OAI26TSF §8.3 (Layer 2, 3.10 and Layer 4 have no counterpart run there): independent; the file order of OAI26lib could not be read.

Research link: 4.15(c) is the inequality that OpenAI (2026), Finiteness of Tate–Shafarevich groups of abelian varieties over number fields, assumes as Assumption 8.62 and reduces by Proposition 8.43; the roadmap's calculus formalises its §§8.3.1–8.3.3. Rests on the README Summary and OAI26TSF pp. 184–222.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for OAI26TSF and OAI26lib (repository openai/math, unrefereed, read there). Field: mathematics (convex geometry, entropy inequalities over number fields). Authors: OpenAI, not the pull request's author. Fit: serves TateShafarevichFiniteness; only 3.10(e) is statable at the pins.

## Not verifiable

- The sections of ActivationOfProjectedProducts (§§1.1, 1.2, 2.4, 2.5, 3.6, 3.7, 3.8, 4.11, 5.12 with their clauses): that roadmap is neither on main, nor an open pull request, nor in the merge order, and the board holds only its filed text and reports, no README. Every statement of Layers 2–4 on signals, charts, traces and feet rests on them. The round-2 design review records having opened each clause in the design; this pass could not.
- ActivationOfProjectedProductsPartIV §§1.1(d), 2.8(b), 3.9, 3.13(b), 4.17 (Downstream consumers, 4.15 route, 4.17 item 10): the board has its filed text only. They are named as consumers and in prose, never as suppliers.
- The declarations of OAI26lib named in the Locators lines other than those of AX/Spirit.lean: only that file's text is held; the "proved in the collection's Lean development" statuses are carried as filed.
- Zie95, Lecture 1: uncertified, cited by its locator without the text.
- Elaboration of the two supplier units: no Lean was run in this pass; their types were read against the pinned definitions only.

## Source issues

- none

## For the human reviewers

- **Not tested.** ActivationOfProjectedProducts (Part I) has no README anywhere; its sections are cited in the text and Dependencies paragraphs but kept off the `*Needs:*` lines. Before the port, Part I must precede this roadmap and those lines be restored.
- **Not tested.** OAI26lib has the largest share of the locators; only `EllipticRank/Apex/Spirit.lean` is held, so the arrangement was compared with the manuscript's contents, not with the library's file order.
- **Licence.** OAI26TSF and OAI26lib: repository openai/math, Apache-2.0 with the copyright placeholder unfilled (`sources.toml`, filed licence paragraph); recorded as author-page copies.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3da26b7e75abcd811b38e7068ec12138afd6b9e5", "job": "RT-ActivationOfProjectedProductsPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->

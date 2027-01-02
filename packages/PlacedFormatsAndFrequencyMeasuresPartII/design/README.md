# Roadmap: placed formats and frequency measures, part II

**Summary.** The programme this roadmap serves ends in a theorem reached from named inputs: for every abelian variety over a number field, the order of vanishing of its L-function at s = 1 equals the rank of its group of rational points, and the leading coefficient is the predicted one (LeadingTermsOfLFunctionsOfAbelianVarieties). It serves that theorem through PlacedFormatsAndFrequencyMeasuresPartIII, which is planned to price positive parts of affine functionals against the frequency laws built here, and through SpectralGatesAndWittVectorTests and the further pressure and price roadmaps of its family; it proves none of these results. It is the second of three parts, and it builds the geometry and the algebra in which those roadmaps localise arrays in frequency.

The geometry is the *placement space* X(B, d) = B × T^d of a base B and d copies of the tripod T, the wedge of three half-lines. A *page* is a choice of one oriented line in each tripod; its placement map carries the *model apartment* E(B, d) = B × ℝ^d isometrically onto an apartment, and any two points lie in one apartment. The fixed space has B = ℝ⁴ and seven tripods. On every finite-dimensional real inner product space the roadmap sets up the frequency measures ν_t and Λ with the Laplace-type law π_V from which they are built, and the *frequency cells*: finite intersections of open half-spaces {⟨x, ·⟩ < b} with b ≠ 0, with their dilations and their finite partitions modulo null sets. On this geometry it defines finitely additive idempotent-valued measures on Boolean algebras, *cell projection systems* on commutative rings, the logarithmic norm filtration, *band algebras* (complete ultrametric normed algebras with power-multiplicative norm and contractive cell projections), transport relations, words and Galois-closed tests, and *reels*, families of the label factors of PlacedFormatsAndFrequencyMeasures indexed along an ultrafilter.

The headline theorems:

- *Extension.* Let 𝔅 be a Boolean algebra, R a ring and 𝒮 ⊆ 𝔅 a family containing ⊤ and closed under meets, of which every element of 𝔅 is a finite join of pairwise disjoint members. Every map 𝒮 → R that sends ⊤ to 1, is multiplicative on meets and is additive on decompositions inside 𝒮 extends uniquely to a finitely additive idempotent-valued measure on 𝔅. Hence, page by page, a cell projection system is the restriction of a unique such measure on finite unions of cells modulo null sets, and it sends 1 to 1 on cells containing the origin and to 0 on the others.
- *Refinement.* Finitely many cells are refined by finitely many pairwise disjoint cells that cover the space up to a null set; in a partition of a cell containing 0, exactly one member contains 0.
- *Bounded tests.* For a nontrivially normed field K, a finite set L, a map s : L → D and a test word w over D, one real b serves every band algebra A over K and every K-algebra homomorphism e : K^L → A: the value of w at f ↦ e(f ∘ s) has norm at most e^(−b).
- *Intermediate points.* In a pseudometric space, for 0 ≤ t ≤ 1, (1 − t)·d(x, z)² + t·d(y, z)² − t(1 − t)·d(x, y)² ≥ 0, with equality exactly when z is a t-intermediate point of x and y; in a real inner product space the left side is ‖(1 − t)·x + t·y − z‖². So in the placement space, translating the base by a, b and (1 − t)·a + t·b keeps t-intermediate points.

ArithmeticTensorProductFormulaPartX gives the tripod and its oriented lines; ArithmeticTensorProductFormulaPartII and ArithmeticTensorProductFormula give ν_t, Λ and the Gaussian width, which Layer 2 identifies with the forms used here; PlacedFormatsAndFrequencyMeasures gives the label factors, records, zero-error recoverability, interpolation and the temperature ultrafilter that reels carry; StandardDistributions and ContinuumRandomTrees receive the symmetric multivariate Laplace law and the metric wedge as general sections.

Layer 1 below builds placement spaces, pages and the fixed space with its affine functionals and adjoints. Layer 2 sets up the frequency laws, open intervals of the positive half-line and integral boxes in a ring of integers. Layer 3 treats frequency cells and their partitions modulo null sets. Layer 4 proves the extension theorem for finitely additive idempotent-valued measures and applies it to cell projection systems. Layer 5 develops the logarithmic norm filtration, band algebras, transport relations, words, contractive homomorphisms, Galois-closed tests and local levels. Layer 6 treats intermediate points in ℓ² products and reels with their recoverability, attachment and interpolation. Layer 7 places the objects against the manuscripts.

## Conventions

- **Sources and statuses.** OAI26lib is the collection's Lean library, read as text at commit 0364b3e of its repository; H stands for its folder lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/H, and its locators are file paths under H followed by declaration names in plain type. OAI26RHE and OAI26AHP are the manuscripts, cited by printed numbers and compared only in 7.18. All three are machine-written and unrefereed. Each section carries a status. *T1*: the route written in the section is complete from what is stated there, earlier sections, and the cited sections and declarations. *definitions*: the section states definitions, alone or before the statements its T1 route covers. *Cited*: the statement is another roadmap's or the pinned library's, at the place named. A *Deduction*, a *General fact* (a short general statement made in place before its instance) and a *General statement* are not claimed as proved in the collection's Lean development; their routes here are complete. A *Comparison* relates an object to another roadmap's or to a manuscript, and no route uses it.
- **Numbering.** The later parts of the family cite this roadmap as §1–§18 with clause letters. Section k.n carries that number n and keeps its clause letters, so "§n(x)" there is clause (x) of the section with minor id n here. Clauses added here take the next free letter.
- **The first part.** PlacedFormatsAndFrequencyMeasures is cited by its own section ids, in which the filed "Part I §n" is the section with minor id n: relocation is PlacedFormatsAndFrequencyMeasures §1.2(f), Freiman homomorphisms of order two §1.3(b), scored layouts §2.5, t-intermediate points and Int_t §2.6, label factors, their operations, records, zero-error recoverability, supports and interpolation §§3.7–3.11, and the temperature ultrafilter with its inverse temperatures §4.12. A needs line names it without ids, and the Dependencies paragraph of each layer lists, section by section, the sections of it that the section uses.
- **Types and universes.** The statements of 1.2(c), of 2.3 and of the sections from 4.9 on take input types in the lowest universe, except J in 4.9(g), all types in 5.10, and the index types of finite sums and products in 5.12–6.17, which may be large; test conjunctions and the targets of zero-error recoverability without records allow arbitrary sorts. Label factors lie one universe higher, as in PlacedFormatsAndFrequencyMeasures.
- **Notation.** ⟨·,·⟩ is an inner product. 𝔽_b is level b of the logarithmic norm filtration (5.10). "𝔷-most i" means all i of a set of the ultrafilter 𝔷.
- **Junk values.** t⁻¹ = 0 for t = 0, so 0∗U is E or ∅ (3.6(d)); log 0 = 0, so every x with N(x) = 0 lies in level −log|N(x)| = 0 (5.10(a)); cut(x, 0) = E (3.6(b)); the factor c_t of ν_t is 0 for t ≤ 0 (2.3(b)); and the push-forward of a measure along a map that is not almost everywhere measurable is 0, Mathlib's value of `MeasureTheory.Measure.map` (2.3(e)).
- **Words for the collection's objects.** The collection calls a cell projection system a prism (not the prisms of prismatic cohomology), an open interval of the positive half-line a band, a transport relation a shuttle and a contractive algebra homomorphism on bounded functions a listener. Here *band* is reserved for band algebras (5.11), and the other three words are not used. *Reels* here are families of label factors (6.16).
- **Planned sections of other roadmaps.** The metric wedge and the symmetric multivariate Laplace law are sections this roadmap plans at the ends of ContinuumRandomTrees Layer 1 and StandardDistributions Layer 11. The first is cited as ContinuumRandomTrees §1.6, the next free id of that layer; the second is cited by its layer and its subject, and takes the next free id of that layer when it is written. A needs line names both by layer. Their statements are under Exact supplier contracts below.

## Layer 1: Placement spaces

### 1.1 Tripods, pages and the placement space

- (a) *The tripod.* T is the tripod of ArithmeticTensorProductFormulaPartX §3.1, the star on {0, 1, 2}. Its points are the origin 0 and the points (i, r) with leg i ∈ {0, 1, 2} and radius r > 0, and (i, 0) also denotes 0; d((i, r), (j, s)) = |r − s| if i = j and r + s otherwise. ray_i(r) = (i, r) for r > 0 and ray_i(r) = 0 for r ≤ 0, and δ_t(i, r) = ray_i(t·r) for every real t, which is the scaling t·x of that section. T is the metric wedge at 0 of three copies of ([0, ∞), 0), and it is a real tree in the sense of ContinuumRandomTrees §1.1, by the metric wedge of ContinuumRandomTrees §1.6.
- (b) *Oriented lines.* An oriented line is a pair L = (i⁺, i⁻) of distinct legs, its positive leg (positive part) i⁺ and its negative leg (negative part) i⁻, read as the map L : ℝ → T with L(x) = ray_(i⁺)(x) for x ≥ 0 and L(x) = ray_(i⁻)(−x) for x ≤ 0; it is line_(i⁺,i⁻) of ArithmeticTensorProductFormulaPartX §3.1. By that section L is an isometric embedding with L(0) = 0; the reversal L̄ = (i⁻, i⁺) is the map x ↦ L(−x), so the negative leg of L̄ is the positive leg of L; δ_t(L(x)) = L(t·x) for t ≥ 0; and any two points of T lie on the image of one oriented line. There are six oriented lines. *Cited.* The same holds for a wedge of copies of ([0, ∞), 0) indexed by any set ρ with at least two elements, which is the star on ρ of ArithmeticTensorProductFormulaPartX §3.1: for legs i ≠ j the line through them is an isometric embedding of ℝ, and any two points lie on one such line (clause (i) there).
- (c) *Placement spaces.* For types B (the base) and d (the index type), the placement space is X(B, d) = B × T^d and the model apartment is E(B, d) = B × ℝ^d, with points written (x₀, (x_i)). For finite d and a pseudometric space B both carry the ℓ² product distance (Mathlib `WithLp` 2 over `PiLp` 2). A *page* is a family P = (P_i)_(i∈d) of oriented lines; its placement map E(B, d) → X(B, d) is P(x₀, (x_i)) = (x₀, (P_i(x_i))), and its image is the apartment of P. P[i ↦ L] replaces the line at i by L. If B has a zero, the origin of either space is (0, (0)); if ℝ acts on B by scalars, the dilation by t is (x₀, (x_i)) ↦ (t·x₀, (δ_t(x_i))) on X(B, d) and (t·x₀, (t·x_i)) on E(B, d).
- (d) (1) For all B and d, any two points of X(B, d) lie in the apartment of one page. (2) *General fact.* For 1 ≤ p ≤ ∞, the coordinatewise product of distance-preserving maps f_k : Y_k → Z_k of finitely many pseudometric spaces preserves the ℓᵖ product distance. Instance p = 2, for finite d and pseudometric B: every placement map preserves distances, and it is injective. (3) If B is an additive abelian group, P(0) = 0; if B is a real vector space and t ≥ 0, the dilation of P(x) by t is P(t·x).
- (e) *Base maps.* ι(x) = (x, (0)) includes B in X(B, d), and f_X(x₀, x) = (f(x₀), x) for f : B → B′. For finite d: f_X is an isometry if f is; and if B is a normed real vector space, ι is an isometric embedding, E(B, d) is a normed space, ι_E(x) = (x, 0) and f_E (defined as f_X, for a linear isometry f) are linear isometries, and for every page P one has P(ι_E(x)) = ι(x), P(y + ι_E(x)) = τ_x(P(y)) with the translation τ_x = (· + x)_X, and P ∘ f_E = f_X ∘ P.

Route. (a) and (b) are ArithmeticTensorProductFormulaPartX §3.1 (clause (i) and its API); T is a real tree by ContinuumRandomTrees §1.6, applied to three copies of the real tree [0, ∞). (d)(1): for each i choose, by (b), an oriented line through the two i-coordinates; the base coordinates are carried unchanged. (d)(2): for finite p the ℓᵖ distance is (Σ_k d(y_k, y′_k)^p)^(1/p) (Mathlib `PiLp.dist_eq_sum`, `WithLp.prod_dist_eq_add`), and each term is kept; for p = ∞ this is Mathlib `Isometry.piMap`, and for two factors Mathlib `Isometry.prodMap` and `Isometry.withLpProdMap`. The placement map is the identity of B times the isometric embeddings P_i, and it is injective because it keeps the base coordinate and each P_i is injective. (d)(3) and (e) are checked coordinate by coordinate with (b); ι = P ∘ ι_E.

OAI26lib: H/Placement.lean (Tripod, Tripod.ray, Tripod.dilate, TLine, TLine.place, TLine.rev, TLine.dilate_place, TLine.two, Space, Span, Pages, Pages.place, Pages.set, Space.dilate, Pages.two, Pages.dist_place, Pages.isometry, Pages.place_zero, Pages.dilate_place, Space.ofBase, Space.map, Space.isometry_map, Span.ofBase, Span.map, Pages.place_ofBase, Pages.place_add_ofBase, Space.isometry_ofBase, Pages.place_map).

*Needs:* ArithmeticTensorProductFormulaPartX §3.1; ContinuumRandomTrees §1.1; ContinuumRandomTrees Layer 1 (its section on metric wedges, at the end of that layer); Mathlib `WithLp`, `PiLp`, `PiLp.dist_eq_sum`, `WithLp.prod_dist_eq_add`, `Isometry.piMap`, `Isometry.prodMap`, `Isometry.withLpProdMap`.

*Status:* definitions; T1. (d)(2) is a general fact.

**Checks.**

- *A placement map keeps distances across the origin.* For B = ℝ, d = {∗} and the page with the line (0, 1), the points (0, 2) and (0, −1) of E(ℝ, {∗}) go to (0, ray_0(2)) and (0, ray_1(1)), at distance 2 + 1 = 3 = |2 − (−1)|.
- *Two points, not three.* The points (0, ray_0(1)), (0, ray_1(1)) and (0, ray_2(1)) of X(ℝ, {∗}) are pairwise at distance 2. An apartment through all three would give three reals pairwise at distance 2, which do not exist; so (d)(1) is a statement about pairs.
- *Dilation is for t ≥ 0.* For L = (0, 1), δ_(−1)(L(1)) = δ_(−1)(0, 1) = 0, while L(−1) = (1, 1); the identity δ_t ∘ L = L(t·) of (b) fails at t = −1.

### 1.2 The fixed space, axes and affine functionals

- (a) Henceforth X = X(ℝ⁴, 7) and E = E(ℝ⁴, 7) = ℝ⁴ × ℝ⁷ with ℝ⁴ Euclidean and seven tripods: X is the placement space, E the model apartment, a real inner product space of dimension 11 with Lebesgue measure vol, and a page is a family of seven oriented lines. An axis is a unit vector e ∈ ℝ⁴; its horizontal coordinate (horizontal part) is the continuous linear form h_e(q) = ⟨ι_E(e), q⟩ = ⟨e, q₀⟩ on E.
- (b) *Continuous affine functionals.* On a real inner product space V a continuous affine functional is a constant plus a continuous linear form (Mathlib `ContinuousAffineMap.decompLinearIsometryEquiv`), and x ∈ V gives the form ⟨x, ·⟩ (Mathlib `InnerProductSpace.toDualMap`). A pair A = (x, a) ∈ V × ℝ is read as the continuous affine functional A(q) = ⟨x, q⟩ + a, so that A(0) = a and A ↦ A(q) is linear on V × ℝ. For a map f, f_*(x, a) = (f(x), a), defined on pairs over arbitrary types.
- (c) *Adjoints.* For a linear isometry f : V → W of finite-dimensional real inner product spaces with adjoint f† (Mathlib `ContinuousLinearMap.adjoint_inner_right`): f† ∘ f = id (Mathlib `LinearIsometry.adjoint_comp_self`), f† = f⁻¹ if f is bijective (Mathlib `LinearIsometryEquiv.adjoint_eq_symm`), and A(f†q) = (f_*A)(q) for every pair A over V and q ∈ W. Moreover ι_E†(q) = q₀, and for e ∈ V (used for unit e) the map ℓ_e : ℝ → V, t ↦ t·e, has ℓ_e†(q) = ⟨e, q⟩ (Mathlib `ContinuousLinearMap.adjoint_toSpanSingleton`, over ℝ).

Route. (a) and (b) by bilinearity of the inner product; (c) from ⟨x, f†q⟩ = ⟨f(x), q⟩, and ι_E† by testing against every x ∈ ℝ⁴.

OAI26lib: H/Placement.lean (Base, Point, Plane, Page, Axis, horizontal, horizontal_apply, horizontal_fst, Pair, Pair.eval, Pair.mapX); H/FrequencyDefs.lean (adj, inner_adj, adj_apply, Pair.eval_adj, adj_equiv, adj_plane, rayIso, adj_rayIso).

*Needs:* 1.1; Mathlib `ContinuousAffineMap.decompLinearIsometryEquiv`, `InnerProductSpace.toDualMap`, `ContinuousLinearMap.adjoint_inner_right`, `LinearIsometry.adjoint_comp_self`, `LinearIsometryEquiv.adjoint_eq_symm`, `ContinuousLinearMap.adjoint_toSpanSingleton`, `EuclideanSpace`.

*Status:* definitions; T1.

**Checks.**

- *The adjoint is a left inverse only.* For ι_E : ℝ⁴ → E, ι_E† ∘ ι_E = id, while ι_E ∘ ι_E† sends q = (q₀, v) to (q₀, 0), which differs from q when v ≠ 0.
- *Pairs along an axis.* For A = (s, a) ∈ ℝ × ℝ and a unit e, (ℓ_e)_*A = (s·e, a), and A(ℓ_e†q) = s·⟨e, q⟩ + a = ⟨s·e, q⟩ + a = ((ℓ_e)_*A)(q), as (c) says.
- *The horizontal coordinate ignores the tripod part.* h_e(q₀, v) = ⟨e, q₀⟩ for every v ∈ ℝ⁷; the pair (ι_E(e), −1) is the affine functional h_e − 1, which vanishes on the hyperplane {h_e = 1}.

### Examples

The tripod and its six oriented lines; X(ℝ, {∗}) = ℝ × T with its pages; the fixed space X = ℝ⁴ × T⁷ with the axes of ℝ⁴ and the pairs (ι_E(e), a).

### Dependencies

1.1 uses ArithmeticTensorProductFormulaPartX §3.1, ContinuumRandomTrees §§1.1 and 1.6 and Mathlib's ℓᵖ products and isometries. 1.2 uses 1.1 and Mathlib's affine maps and adjoints.

## Layer 2: Frequency laws, intervals and integral boxes

### 2.3 The frequency measures

Let V be a finite-dimensional real inner product space with its Borel σ-algebra.

- (a) γ_V is the standard Gaussian measure of V (Mathlib `ProbabilityTheory.stdGaussian`). ρ = chi(2, 1) (Tau Ceti `TauCeti.Probability.chiMeasure` with two degrees of freedom and scale 1) is the Rayleigh law, with density r·e^(−r²/2) on r > 0 and 0 elsewhere. π_V, the standard symmetric multivariate Laplace law of V, is the law of r·g for (r, g) distributed by ρ ⊗ γ_V, that is the image of ρ ⊗ γ_V under (r, g) ↦ r·g.
- (b) For t ∈ ℝ, ν_t is the measure ν_t of ArithmeticTensorProductFormulaPartII §1.1 on V. *Deduction.* ν_t = c_t·Σ_(n≥0) (law of (t/(n + 1))·u, u distributed by π_V), restricted to V ∖ {0}, with c_t = 2/t for t > 0 and c_t = 0 for t ≤ 0.
- (c) Λ = Λ_V is the measure Λ of ArithmeticTensorProductFormulaPartII §1.1 on V. *Deduction.* Λ is √(2π) times the image of Leb|(0,∞) ⊗ γ_V under (r, g) ↦ r⁻¹·g, restricted to V ∖ {0}. *Deduction (unused).* In positive dimension Λ is an isotropic Cauchy Lévy measure: in polar coordinates x = τθ, τ > 0, Λ = √(2π)·E‖G‖·τ⁻²dτ σ(dθ), with σ the uniform law on the unit sphere and G of law γ_V; and ∫ (1 − cos⟨u, x⟩) dΛ(x) = π‖u‖ for every u ∈ V.
- (d) For a finite s ⊆ V, w(s) is the width of ArithmeticTensorProductFormula §1.1: √(2π) times the Gaussian width of LowRankRandomizedAndTensorApproximation §3.1 in orthonormal coordinates for s nonempty, and w(∅) = 0.
- (e) *Push-forward.* Push-forward is Mathlib `MeasureTheory.Measure.map`, computed on almost everywhere measurable maps by `MeasureTheory.Measure.map_apply_of_aemeasurable` and equal to 0 on other maps. The maps used here (scalings, the synthesis map of a basis, (r, g) ↦ r·g, and r ↦ r⁻¹ off 0) are Borel, so the measures of (a)–(d) are honest images; the same formulas define them for every σ-algebra on V, as the collection does. The coordinate law, the image of independent standard real normals under synthesis in the standard orthonormal basis (Mathlib `stdOrthonormalBasis`), is a finite measure, and it is γ_V for the Borel σ-algebra (Mathlib `ProbabilityTheory.stdGaussian_eq_map_pi_orthonormalBasis`).
- (f) *General statement.* Let a compact metrisable group K act continuously and transitively on a nonempty compact metrisable space Y. Then Y has exactly one K-invariant Borel probability σ_Y, the image of the Haar probability of K under any orbit map k ↦ k·y, and every finite K-invariant Borel measure μ on Y equals μ(Y)·σ_Y. Cited: Tau Ceti `MeasureTheory.eq_measure_univ_smul_map_smul_const` with the Haar probability `TauCeti.haarProb`, which is right invariant and a probability, gives the representation of every s-finite, in particular every finite, invariant measure; the image of the Haar probability under an orbit map is invariant because the Haar probability is left invariant (it is a Haar measure, `TauCeti.isHaarMeasure_haarProb`).
- (g) *Deduction.* ρ is the law of the norm of a standard Gaussian vector of a plane (its squared radius has the χ²(2) law). Hence π_V is, in orthonormal coordinates, the symmetric multivariate Laplace law SL(0, id) of the section on that law planned at the end of StandardDistributions Layer 11 (Exact supplier contracts below): its characteristic function is 1/(1 + ‖u‖²), and its image under q ↦ ⟨θ, q⟩ for a unit θ is the centred Laplace law of scale 1 (StandardDistributions §3.1).

Route. (g): Tau Ceti `TauCeti.Probability.stdGaussian_map_norm` at dimension two gives the first claim. Given r, r·g has law N(0, r²·id), whose characteristic function is e^(−r²‖u‖²/2); averaging over ρ (Tau Ceti `TauCeti.Probability.chiMeasure_eq_withDensity`, `TauCeti.Probability.chiPDFReal_of_pos`) gives ∫₀^∞ r·e^(−r²/2)·e^(−r²‖u‖²/2) dr = 1/(1 + ‖u‖²), the characteristic function of SL(0, id); measures with equal characteristic functions are equal (Mathlib `MeasureTheory.Measure.ext_of_charFun`), and the projection has characteristic function 1/(1 + t²), that of the Laplace law of scale 1 (Tau Ceti `TauCeti.Probability.charFun_laplaceMeasure`). (b): ArithmeticTensorProductFormulaPartII §1.1 defines ν_t as the image of γ_V ⊗ ρ_t under (g, s) ↦ s·g off 0, with ρ_t = c_t·Σ_(n≥1) (law of t·R/n) for a Rayleigh variable R; the law of (t/(n + 1))·u is the image of (law of t·R/(n + 1)) ⊗ γ_V under (s, g) ↦ s·g, and push-forward commutes with countable sums and scalar multiples. (c): the change of variables r = √(2π)·s carries Lebesgue measure on (0, ∞) to √(2π) times Lebesgue measure (Mathlib `Real.map_volume_mul_left`) and (√(2π)/r)·g to s⁻¹·g, so the image of γ_V ⊗ Leb|(0,∞) under (g, r) ↦ (√(2π)/r)·g of ArithmeticTensorProductFormulaPartII §1.1 is the measure of (c). For the unused Deduction: g ≠ 0 almost surely; g/‖g‖ has the uniform law on the sphere and is independent of ‖g‖ (Tau Ceti `TauCeti.Probability.stdGaussian_map_sphereDirection_prod_norm`); putting τ = ‖g‖/r in the r-integral gives the density ‖g‖·τ⁻² dτ, and averaging over g gives √(2π)·E‖G‖·τ⁻²dτ σ(dθ); the density of ArithmeticTensorProductFormulaPartII §1.4(g) is the same measure in Cartesian coordinates. Finally ∫₀^∞ (1 − cos(c·s))·s⁻² ds = π|c|/2 and E|⟨u, G⟩| = ‖u‖·√(2/π) give ∫ (1 − cos⟨u, x⟩) dΛ(x) = √(2π)·(π/2)·‖u‖·√(2/π) = π‖u‖. (e): synthesis and scalings are continuous and inversion is Borel off 0, so the almost everywhere measurable representatives keep the mass. (f): as stated.

OAI26lib: H/FrequencyDefs.lean (Frequency.mapOrZero, Frequency.mapOrZero_eq, Frequency.coordinateGaussian, Frequency.coordinateGaussian_eq, Frequency.ray, Frequency.packet, Frequency.packet_eq_map, nu, Lam, Lam_eq_restrict, gwidth, gwidth_eq). The library defines ν_t, Λ and w by these formulas; (f), (g) and the polar form are not in it.

*Needs:* ArithmeticTensorProductFormulaPartII §1.1; ArithmeticTensorProductFormula §1.1; LowRankRandomizedAndTensorApproximation §3.1; StandardDistributions §3.1; StandardDistributions Layer 11 (its section on the symmetric multivariate Laplace law, at the end of that layer); Mathlib `ProbabilityTheory.stdGaussian`, `ProbabilityTheory.stdGaussian_eq_map_pi_orthonormalBasis`, `stdOrthonormalBasis`, `MeasureTheory.Measure.map`, `MeasureTheory.Measure.map_apply_of_aemeasurable`, `MeasureTheory.Measure.ext_of_charFun`, `Real.map_volume_mul_left`; Tau Ceti `TauCeti.Probability.chiMeasure`, `TauCeti.Probability.chiMeasure_eq_withDensity`, `TauCeti.Probability.chiPDFReal_of_pos`, `TauCeti.Probability.stdGaussian_map_norm`, `TauCeti.Probability.charFun_laplaceMeasure`, `MeasureTheory.eq_measure_univ_smul_map_smul_const`, `TauCeti.haarProb`, `TauCeti.Probability.stdGaussian_map_sphereDirection_prod_norm`; and, for the unused Deduction of (c) only, ArithmeticTensorProductFormulaPartII §1.4.

*Status:* definitions; T1. (f) is a general statement, cited from Tau Ceti; the Deductions are as marked, and the one of (c) is used by no route.

**Checks.**

- *The Rayleigh radius is the right one.* On V = ℝ, π_ℝ is the Laplace law of scale 1, with characteristic function 1/2 at u = 1. With an exponential radius of mean 1 in place of ρ the characteristic function at 1 would be ∫₀^∞ e^(−r)·e^(−r²/2) dr = e^(1/2)·√(2π)·(1 − Φ(1)) ≈ 0.6557, and the law would not be a Laplace law.
- *Half-line masses agree with ArithmeticTensorProductFormulaPartII §1.5(e).* On V = ℝ, for a, t > 0, the series of (b) gives ν_t({z > a}) = (2/t)·Σ_(n≥1) e^(−na/t)/2 = q/(t(1 − q)) with q = e^(−a/t); at a = t = 1 this is e^(−1)/(1 − e^(−1)) ≈ 0.5820, the value of that section for x = 1. Λ({z > 1}) = 1, the unit half-space mass.
- *Degenerate cases.* For t ≤ 0, ν_t = 0. For V = {0}, π_V is the Dirac mass at 0 and ν_t and Λ are 0, because V ∖ {0} is empty.

### 2.4 Open intervals of the positive half-line

An open interval of the positive half-line is a pair I = (a, b) of reals with 0 < a < b. Its range is the open interval (a, b); its reciprocal length is 1/a − 1/b > 0, the mass of the range for the measure dx/x²; and its logarithmic length is log(b/a) > 0, the mass of the range for dx/x (Mathlib `integral_inv`). I lies inside J if a_J < a_I and b_I < b_J, and I is a sub-interval of J if a_J ≤ a_I and b_I ≤ b_J. For x in the open interval ((a − b)/2, a), a neighbourhood of 0, the grown interval is I[x] = (a − x, b + x); for every other x, I[x] = I; and I[0] = I.

Route. a − x > 0 because x < a, and a − x < b + x because x > (a − b)/2. Reciprocals decrease on (0, ∞), and b/a > 1. The two masses are ∫_a^b dx/x² and ∫_a^b dx/x.

*Comparison.* These pairs are the bands of the Conventions of PressureLawsAndTaggedPackets, with ℓ_b the logarithmic length, μ_b the reciprocal length and the same relation "inside"; PressureLawsAndTaggedPackets §1.2 computes the mass and the first moment of the corresponding slab for Λ as μ_b and ℓ_b. Sub-intervals and grown intervals are not used there.

OAI26lib: H/HBand.lean (Band, mass, len, range, inside, sub, pos_b, mass_pos, len_pos, interval, zero_mem, grow, grow_a, grow_b, grow_zero, interval_mem).

*Needs:* Mathlib `integral_inv`, `Set.Ioo`; and, for the comparison only, PressureLawsAndTaggedPackets §1.2.

*Status:* definitions; T1.

**Checks.**

- *Lengths.* For I = (1, 2) the reciprocal length is 1 − 1/2 = 1/2 = ∫₁² dx/x², and the logarithmic length is log 2 ≈ 0.6931 = ∫₁² dx/x.
- *Growth.* For I = (1, 2) the growth parameter ranges over (−1/2, 1): I[1/4] = (3/4, 9/4) and I[−1/4] = (5/4, 7/4). At x = −1/2 the formula would give (3/2, 3/2), which is no interval, and at x = 1 it would give (0, 3), whose left end is not positive; in both cases I[x] = I.
- *Inside against sub-interval.* I is a sub-interval of itself and does not lie inside itself.

### 2.5 Integral boxes in a ring of integers

Let K be a field and (β_i) a ℤ-basis of its ring of integers 𝓞, and write x_i for the coordinates of x ∈ 𝓞 in it.

- (a) For a natural number n, Box_n = {x ∈ 𝓞 : 0 ≤ x_i < n for all i}. The boxes increase with n, and 0 ∈ Box_n for n > 0.
- (b) Elements of Box_n that are congruent modulo n𝓞 are equal.
- (c) If K is a number field, the basis is finite, and the least nonnegative residues of the coordinates give a representative in Box_n of every class of 𝓞/n𝓞 for n > 0; so every class has exactly one representative in Box_n. The coordinates identify Box_n with the tuples of residues 0 ≤ r_i < n, and #Box_n = n^[K:ℚ] for every n ≥ 0, n = 0 included.
- (d) When the basis is finite, as for a number field, and f : 𝓞 → ℤ^κ is additive with κ finite, some C ∈ ℤ has |f(x)_j| ≤ C·n for all n, all x ∈ Box_n and all j: take C the maximum of 0 and the row sums Σ_i |f(β_i)_j|.
- (e) *General form.* (a), (b) and the first claim of (c) hold for every free ℤ-module M with a basis (β_i) indexed by any type, with nM in place of n𝓞; #Box_n = n^|ι| for a finite index type ι; and (d) holds for additive f : M → ℤ^κ when ι and κ are finite. (a)–(d) are the case M = 𝓞.

Route. (b): the coordinates of an element of n𝓞 are multiples of n (Mathlib `Module.Basis.equivFun`), and a multiple of n of absolute value below n is 0. (c): for n > 0 the coordinates identify Box_n with the integer points of the fundamental domain [0, n)^ι of the lattice nℤ^ι in ℝ^ι for its basis (n·e_i), so every class has exactly one representative in Box_n, an instance of Mathlib `ZSpan.exist_unique_vadd_mem_fundamentalDomain`; equivalently reduce each coordinate (Mathlib `ZMod.val_intCast`). The tuples are counted by the rank [K:ℚ] of 𝓞 (Mathlib `NumberField.RingOfIntegers.rank`); for n > 0 the count is also the index of n𝓞, computed with the basis (n·β_i) (Mathlib `Submodule.natAbs_det_basis_change`). (d): the case b = 0 of Tau Ceti `Matrix.lipschitzWith_linfty_opNNNorm_mulVec_add` for the integer matrix of f in the basis (β_i), whose operator norm for the sup norms is the largest row sum (Mathlib `Matrix.linfty_opNorm_def`), with coordinates below n. (e): the same arguments, coordinate by coordinate.

OAI26lib: H/Cube.lean (InCube, zero, mono, unique, exists_mod, equiv, finite, card, bound).

*Needs:* Mathlib `Module.Basis.equivFun`, `ZSpan.exist_unique_vadd_mem_fundamentalDomain`, `ZMod.val_intCast`, `Submodule.natAbs_det_basis_change`, `NumberField.RingOfIntegers.rank`, `Matrix.linfty_opNorm_def`; Tau Ceti `Matrix.lipschitzWith_linfty_opNNNorm_mulVec_add`.

*Status:* T1.

**Checks.**

- *Gaussian integers.* For K = ℚ(i) with basis (1, i), Box_2 = {0, 1, i, 1 + i}, four = 2² elements, one in each class of ℤ[i]/2ℤ[i]. Box_0 is empty, with 0² = 0 elements.
- *A bound.* The trace f(a + bi) = 2a has f(1) = 2 and f(i) = 0, so C = 2; on Box_n, |f(a + bi)| = 2a ≤ 2(n − 1) ≤ 2n.
- *The box is half-open.* With coordinates allowed in [0, n] the elements 0 and n of ℤ would both lie in the box and be congruent modulo nℤ, so (b) would fail.

### Examples

The Laplace law on the line and the plane as π_V; ν_t and Λ on half-lines; the intervals (1, 2) and their growth; the boxes of ℤ[i].

### Dependencies

2.3 uses ArithmeticTensorProductFormulaPartII §§1.1 and 1.4, ArithmeticTensorProductFormula §1.1, LowRankRandomizedAndTensorApproximation §3.1, StandardDistributions §3.1 and StandardDistributions Layer 11 (the section on the symmetric multivariate Laplace law at its end), Mathlib's Gaussian measures and characteristic functions, and the Tau Ceti chi, Laplace and uniform-sphere laws, Haar probability and invariant measures. 2.4 uses Mathlib `integral_inv` and PressureLawsAndTaggedPackets §1.2 for its comparison. 2.5 uses Mathlib's bases, lattices and residues and Tau Ceti `Matrix.lipschitzWith_linfty_opNNNorm_mulVec_add`.

## Layer 3: Frequency cells

E is the model apartment of 1.2.

### 3.6 Frequency cells

- (a) *Definition.* A (frequency) cell is a set {q ∈ E : ⟨x_k, q⟩ < b_k for k = 1, …, n} with n ≥ 0, x_k ∈ E (zero allowed) and reals b_k ≠ 0; a member with x_k = 0 contributes E or ∅. A cell is the set, not a presentation. E (n = 0) and ∅ are cells; cells are closed under ∩, and they form a meet-semilattice under ⊆ with ⊤ = E and ⊥ = ∅. Every cell is open, convex and measurable. *Induction.* A property of subsets of E that holds for E and is preserved by U ↦ U ∩ {⟨x, ·⟩ < b} (x ∈ E, b ≠ 0) holds for every cell.
- (b) *Cuts.* cut(x, b) = {q : ⟨x, q⟩ < b} for b ≠ 0, and cut(x, 0) = E. For b ≠ 0, cut(x, b) and cut(−x, −b) are disjoint and vol-almost every q lies in one of them.
- (c) *The origin.* If U is a cell and 0 ∉ U, then U ⊆ cut(x, b) for some x ∈ E and some b < 0; so U misses a neighbourhood of 0.
- (d) *Dilation.* For a cell U and t ∈ ℝ, t∗U = {q : t⁻¹·q ∈ U} is a cell: it is t·U if t ≠ 0, and 0∗U is E if 0 ∈ U and ∅ otherwise. For all s, t: 0 ∈ t∗U if and only if 0 ∈ U; 1∗U = U; t∗E = E and t∗∅ = ∅; disjoint cells have disjoint dilates; U ⊆ V implies t∗U ⊆ t∗V; t∗(U ∩ V) = t∗U ∩ t∗V; and (s·t)∗U = s∗(t∗U). For t ≠ 0, U ↦ t∗U is an order automorphism of the cells with inverse U ↦ t⁻¹∗U. For t > 0, t∗cut(x, b) = cut(x, t·b).
- (e) *Slabs.* slab(x; a, b) = cut(−x, −a) ∩ cut(x, b); it is {a < ⟨x, ·⟩ < b} if a, b ≠ 0, and a zero endpoint omits its cut. For an axis e, slab_e(a, b) = slab(ι_E(e); a, b), which is {a < h_e < b} for a, b ≠ 0. For t > 0, t∗slab(x; a, b) = slab(x; t·a, t·b), and likewise for slab_e. An open interval I = (a_I, b_I) of the positive half-line (2.4) has the cell at e I_e = slab_e(a_I, b_I) = {a_I < h_e < b_I}, and 0 ∉ I_e.
- (f) *General form.* (a)–(d), and the definition and dilation of slab(x; a, b), hold verbatim for every finite-dimensional real inner product space V with its Lebesgue measure in place of E.

Route. (a) Open half-spaces are open and convex (Mathlib `isOpen_lt`, `convex_halfSpace_lt`, `Convex.inter`); ∅ = {⟨0, ·⟩ < −1}; induction over the presentation (Mathlib `Finset.inf_induction`). (b) The level set {⟨x, ·⟩ = b} of a nonzero x is a proper affine subspace, hence null (Mathlib `MeasureTheory.Measure.addHaar_affineSubspace`), and for x = 0 it is empty since b ≠ 0. (c) By induction: E contains 0, and if 0 ∉ U ∩ cut(x, b) then either 0 ∉ U or ⟨x, 0⟩ = 0 ≥ b, so b < 0. (d) ⟨x, t⁻¹·q⟩ = ⟨t⁻¹·x, q⟩, induction on the presentation, and Mathlib `Set.preimage_mono`, `Set.preimage_inter`, `Set.preimage_comp`. (e) By (d). (f) The routes use nothing of E beyond a finite-dimensional real inner product space with an additive Haar measure.

*Comparison.* The cells of PressureLawsAndTaggedPackets §1.1 form the least family containing E and ∅ and containing U ∩ {⟨x, ·⟩ < c} whenever it contains U, with x ≠ 0 and c ≠ 0 if 0 ∈ U. Every cell here is a cell there: cut in the order of a presentation, a member with x_k = 0 giving U or ∅. The converse fails in dimension at least 2 (Checks). OAI26RHE Definition 3.63 (p. 186) has the family of this section.

OAI26lib: H/Cell.lean (IsCell, IsCell.cut, IsCell.inter, IsCell.empty, Cell, Cell.cut, cut_zero, mem_cut, induction_on, convex, isOpen, measurableSet, away_cut, dilate, dilateIso, dilate_cut, disjoint_cut, ae_cut, slab, dilate_slab, band, Band.cell, Band.zero_notMem_cell).

*Needs:* 1.2, 2.4; Mathlib `isOpen_lt`, `convex_halfSpace_lt`, `Convex.inter`, `Finset.inf_induction`, `Set.preimage_mono`, `Set.preimage_inter`, `Set.preimage_comp`, `MeasureTheory.Measure.addHaar_affineSubspace`; and, for the comparison only, PressureLawsAndTaggedPackets §1.1.

*Status:* definitions; T1.

**Checks.**

- *A half-space through the origin is no cell.* {h_e < 0} does not contain 0 but contains −s·ι_E(e) for every s > 0, points tending to 0; by (c) it is no cell. Allowing b = 0 in (a) would admit it.
- *The comparison is strict.* For orthonormal e, f in E, the set {⟨e, ·⟩ > 1, ⟨f, ·⟩ < 0} is a cell of PressureLawsAndTaggedPackets §1.1: cut E by (−e, −1), which avoids 0, then by (f, 0). It is no cell here: it is nonempty, and in a presentation by half-spaces with nonzero intercepts the facet {⟨f, ·⟩ = 0, ⟨e, ·⟩ ≥ 1} of its closure would lie in a hyperplane {⟨x_k, ·⟩ = b_k} with b_k ≠ 0, which cannot contain the hyperplane {⟨f, ·⟩ = 0} through 0 that the facet spans.
- *Dilation by negative and zero factors.* (−1)∗cut(x, b) = {q : ⟨x, −q⟩ < b} = cut(−x, b), not cut(x, −b): the last formula of (d) is for t > 0. 0∗cut(x, 1) = E and 0∗cut(x, −1) = ∅, as t⁻¹ = 0 at t = 0 makes {q : 0 ∈ U}.

### 3.7 Partitions modulo null sets

- (a) *Definition.* Let S be a cell and (U_i)_(i∈s) cells, s finite. They partition S (finitely, measurably, modulo null sets) if U_i ⊆ S for i ∈ s, U_i ∩ U_j = ∅ for i ≠ j in s, and vol-almost every q ∈ S lies in some U_i, i ∈ s. Empty members are allowed. A finite set a of cells partitions S if the family (U)_(U∈a) does.
- (b) *The central cell.* If (U_i)_(i∈s) partitions S and 0 ∈ S, then 0 ∈ U_i for some i ∈ s, and by disjointness for exactly one.
- (c) *Operations.* Let (U_i)_(i∈s) partition S and (V_j)_(j∈r) partition T. Then (U_i ∩ T)_(i∈s) and (U_i ∩ V_j)_((i,j)∈s×r) partition S ∩ T; (t∗U_i)_(i∈s) partitions t∗S for every t ∈ ℝ, 0 included; and {U_i : i ∈ s} partitions S. For b ≠ 0, {cut(x, b), cut(−x, −b)} partitions E; {S} partitions S; and the empty family partitions ∅.
- (d) *Refinement.* *General statement (chamber decomposition).* Let f_1, …, f_n be linear forms and c_1, …, c_n reals on a finite-dimensional real vector space W. The sign regions R_σ = {w : σ_k·(f_k(w) − c_k) > 0 for all k}, σ ∈ {1, −1}^n, are pairwise disjoint open convex polyhedra covering W outside ⋃_k {f_k = c_k}; each {f_k = c_k} with (f_k, c_k) ≠ (0, 0) is Lebesgue-null; and every Boolean combination of the half-spaces {f_k < c_k} and {f_k > c_k} contains or misses each R_σ. *Instance.* For a finite set c of cells, take the cuts of presentations of its members: the regions are cells (their intercepts ±b_k are nonzero), they form a finite set a partitioning E, and V ⊆ T or V ∩ T = ∅ for all V ∈ a and T ∈ c. With c = {U}: every cell lies in a finite set of cells partitioning E.
- (e) *General form.* (a)–(d) hold verbatim for every finite-dimensional real inner product space V with its Lebesgue measure in place of E (3.6(f)).

Route. (b) S minus the closures of the U_i is open and null, hence empty (Mathlib `IsOpen.ae_eq_empty_iff_eq`); so 0 lies in the closure of some U_i, all of whose intercepts are then ≥ 0 at 0, hence > 0 since they are nonzero, and 0 ∈ U_i. (c) Pointwise; for t ≠ 0 by scaling (Mathlib `MeasureTheory.Measure.quasiMeasurePreserving_smul`), for t = 0 by (b); opposite cuts by 3.6(b). (d) R_σ is an intersection of open half-spaces; off the hyperplanes every point lies in the region of its signs; {f_k = c_k} is a proper affine subspace, hence null (Mathlib `MeasureTheory.Measure.addHaar_affineSubspace`), or empty when f_k = 0 ≠ c_k. For the instance, the members of c are intersections of their cuts, and for c = {U} the cuts of one presentation give U as a region. (e) As in 3.6(f).

OAI26lib: H/Cell.lean (Tiling, Tiles, Tiling.exists_mem_zero, Tiling.inter, Tiling.dilate, Tiling.pair, Tiling.cut, tiles, tiles_singleton, Cell.exists_tiles_mem, exists_tiles); H/Prism.lean (proj_bot, for the empty family).

*Needs:* 3.6; Mathlib `IsOpen.ae_eq_empty_iff_eq`, `MeasureTheory.Measure.quasiMeasurePreserving_smul`, `MeasureTheory.Measure.addHaar_affineSubspace`.

*Status:* definitions; T1. The chamber decomposition of (d), before its instance, is a general statement.

**Checks.**

- *Null sets are needed.* E is connected and cells are open, so a family of pairwise disjoint cells whose union is exactly E has at most one nonempty member; {cut(x, 1), cut(−x, −1)} for x ≠ 0 covers E except the null hyperplane {⟨x, ·⟩ = 1}.
- *The excluded pair.* For f_k = 0 and c_k = 0 the set {f_k = c_k} is all of W, which is not null; for f_k = 0 and c_k = 1 it is empty.
- *Dilation by 0.* For a partition of E, 0∗ sends the unique member containing 0 (by (b)) to E and the others to ∅, a partition of 0∗E = E; for a partition of S with 0 ∉ S every member goes to ∅, a partition of ∅.

### Examples

Opposite cuts; the slabs I_e of intervals along an axis; the chambers of finitely many cuts.

### Dependencies

3.6 uses 1.2, 2.4, Mathlib's half-spaces and Haar measure, and PressureLawsAndTaggedPackets §1.1 for its comparison. 3.7 uses 3.6 and Mathlib's open sets and Haar measure.

## Layer 4: Idempotent-valued measures and cell projection systems

### 4.8 Finitely additive idempotent-valued measures

*General statement.* Let 𝔅 be a Boolean algebra and R a ring with 1, not necessarily commutative. A finitely additive idempotent-valued measure (finitely additive spectral measure) on 𝔅 is a map e : 𝔅 → R with e(⊤) = 1, e(a ⊓ b) = e(a)·e(b) for all a, b, and e(a ⊔ b) = e(a) + e(b) whenever a ⊓ b = ⊥. Given the first two conditions, the last is equivalent to e(aᶜ) = 1 − e(a) for all a.

- (a) For a meet-semilattice L, a semigroup M and P : L → M with P(x ⊓ y) = P(x)·P(y) for all x, y: every P(x) is idempotent, any two values commute, and x ≤ y gives P(x)·P(y) = P(x) = P(y)·P(x); dually, for a join-semilattice with P(x ⊔ y) = P(x)·P(y), x ≤ y gives P(x)·P(y) = P(y) = P(y)·P(x). For e: the e(a) are commuting idempotents, e(a)·e(b) = e(a) for a ≤ b, e(⊥) = 0, e(aᶜ) = 1 − e(a), e(a) = e(a ⊓ b) + e(a ⊓ bᶜ), e(a)·e(b) = 0 for disjoint a and b, and e(⊔_i a_i) = Σ_i e(a_i) for finitely many pairwise disjoint a_i. Equivalently, e is a homomorphism of Boolean algebras from 𝔅 to the idempotents of a commutative subring of R, with Mathlib's Boolean algebra on the idempotents of a commutative ring.
- (b) For a left R-module M and m ∈ M: e(a)m = m if and only if e(aᶜ)m = 0, if and only if e(b)m = 0 for every b disjoint from a; for the last, testing finitely many b with join aᶜ suffices. For a ≤ b, e(a)m = m implies e(b)m = m, and e(b)m = 0 implies e(a)m = 0.
- (c) *Extension from a generating semilattice.* Let 𝒮 ⊆ 𝔅 contain ⊤, be closed under ⊓, and be such that every element of 𝔅 is a finite join of pairwise disjoint members of 𝒮. Let e₀ : 𝒮 → R satisfy e₀(⊤) = 1, e₀(U ⊓ V) = e₀(U)·e₀(V), and e₀(S) = Σ_i e₀(U_i) whenever S ∈ 𝒮 is a finite join of pairwise disjoint U_i ∈ 𝒮 (the empty family if S = ⊥). Then e₀ extends uniquely to a finitely additive idempotent-valued measure on 𝔅.

Route. The equivalence: additivity gives e(a) + e(aᶜ) = e(⊤) = 1; conversely e(⊥) = 1 − e(⊤) = 0, and e(a ⊔ b) = 1 − e(aᶜ ⊓ bᶜ) = 1 − (1 − e(a))(1 − e(b)) = e(a) + e(b) − e(a ⊓ b), which is e(a) + e(b) for disjoint a and b. (a) P(x) = P(x ⊓ x); P(x ⊓ y) is symmetric in x and y; e(⊥) = e(⊥) + e(⊥) from ⊥ ⊔ ⊥ = ⊥; split a along b; induct on the number of terms. For the homomorphism form: the values commute, so the subring they generate is commutative, and splitting a ⊔ b into a and b ⊓ aᶜ gives e(a ⊔ b) = e(a) + e(b) − e(a)·e(b), the join of two idempotents there (Mathlib's Boolean algebra on `IsIdempotentElem`); conversely such a homomorphism sends disjoint a, b to idempotents with product 0, whose join is their sum. (b) m = e(a)m + e(aᶜ)m, and e(a) = e(⊓_k b_kᶜ) = ∏_k (1 − e(b_k)) for finitely many b_k with join aᶜ. (c) Put e(⊔_i U_i) = Σ_i e₀(U_i); it is well defined, because two decompositions have the common refinement by the U_i ⊓ V_j and e₀ is additive on it; multiplicativity and additivity follow from the same refinement, and uniqueness from additivity.

*Relation.* Tau Ceti `TauCeti.ProjValMeasure` is the complex Hilbert space, measurable-set, countably additive case; Mathlib `MeasureTheory.AddContent.supClosure` is the additive set version of (c).

OAI26lib: none; the collection has no file for this section, and 4.9(b) applies it.

*Needs:* Mathlib `IsIdempotentElem` with its Boolean algebra on the idempotents of a commutative ring (Algebra/Order/Ring/Idempotent).

*Status:* general statement; T1.

**Checks.**

- *Additivity is a condition.* For R ≠ 0 the constant map e ≡ 1 satisfies e(⊤) = 1 and e(a ⊓ b) = e(a)·e(b), but e(aᶜ) = 1 ≠ 0 = 1 − e(a): it is no finitely additive idempotent-valued measure.
- *A noncommutative ring.* On the subsets of {1, 2} with values in 2 × 2 rational matrices, e({1}) = P with P the matrix with rows (1, 1) and (0, 0), e({2}) = 1 − P, e(∅) = 0 and e({1, 2}) = 1 is such a measure: P² = P, (1 − P)² = 1 − P and P(1 − P) = 0, although P is not symmetric. Its values lie in the commutative subring spanned by 1 and P.
- *Atoms.* On the subsets of {1, 2, 3} with 𝒮 the atoms, ∅ and ⊤, the hypotheses of (c) say that e₀({1}), e₀({2}), e₀({3}) are pairwise orthogonal idempotents with sum 1 and that e₀(∅) = 0; the extension sends a subset to the sum over its points.

### 4.9 Cell projection systems

Let A be a commutative ring.

- (a) *Definition.* A cell projection system on A is a family of additive maps π^P_U : A → A, one for every page P and every cell U, with
  - (P1) π^P_E = id;
  - (P2) π^P_U ∘ π^P_V = π^P_(U∩V);
  - (P3) Σ_(i∈s) π^P_(U_i) = π^P_S for every partition (U_i)_(i∈s) of a cell S (3.7(a));
  - (P4) (product support) if s is finite, V_i are cells and x_i ∈ A with π^P_(V_i)(x_i) = x_i for i ∈ s, and π^P_U(∏_(i∈s) x_i) ≠ 0, then some q_i ∈ V_i (i ∈ s) have Σ_(i∈s) q_i ∈ U;
  - (P5) (absorption) if pages P, Q and d, e ∈ E have P(d) = Q(e) in X, then π^Q_(cut(e,b)) ∘ π^P_(cut(d,b)) = π^P_(cut(d,b)) for every b ∈ ℝ.
- (b) *The first three axioms.* Fix P and let 𝔅 be the Boolean algebra of finite unions of cells modulo vol-null sets, a Boolean subalgebra of the Borel sets of E modulo null sets (germs of indicators along the almost-everywhere filter, Mathlib `Filter.Germ`, `MeasureTheory.ae`). Cells are determined by their classes, each element of 𝔅 is a finite join of pairwise disjoint classes of cells, and (U_i) partitions S if and only if their classes are pairwise disjoint with join the class of S. So (P1)–(P3) are the hypotheses of 4.8(c) for 𝒮 the classes of cells and R the ring of additive endomorphisms of A: U ↦ π^P_U is the restriction to cells of a unique finitely additive idempotent-valued measure on 𝔅, and 4.8(a), (b) give idempotence, the values at empty and disjoint cells, monotonicity of the fixed points and reverse monotonicity of the kernels. For a cell U and x ∈ A, π^P_U(x) = x if and only if π^P_V(x) = 0 for every cell V disjoint from U. For b ≠ 0 the projections on opposite cuts sum to id, and each projection fixes sums of elements it fixes.
- (c) *Scalars.* π^P_U(1) = 1 if 0 ∈ U, and π^P_U(1) = 0 if 0 ∉ U.
- (d) *Change of page.* If P(d) = Q(e) and P(−d) = Q(−e), then π^P_(cut(d,b)) = π^Q_(cut(e,b)) for every b. Hence for x in the base ℝ⁴, π^P_(cut(ι_E(x),b)) does not depend on P, and neither does π^P_(slab_e(a,b)) for an axis e and reals a, b.
- (e) *Products.* If π^P_(V_i)(z_i) = z_i for i in a finite set s, and Σ_(i∈s) q_i ∈ U for every choice of q_i ∈ V_i, then π^P_U(∏_i z_i) = ∏_i z_i. For two factors: if π^P_U(x) = x and π^P_V(y) = y, then π^P_W(x·y) ≠ 0 gives a ∈ U and b ∈ V with a + b ∈ W, and U + V ⊆ W gives π^P_W(x·y) = x·y.
- (f) *Dilates.* Let s be finite and nonempty, w_i > 0 and π^P_(w_i∗U)(z_i) = z_i for i ∈ s. Then π^P_(w∗U)(∏_i z_i) = ∏_i z_i for w = Σ_i w_i. So π^P_U(x) = x gives π^P_(n∗U)(xⁿ) = xⁿ for n ≥ 1, and π^P_(s∗U)(x) = x with π^P_(t∗U)(y) = y for s, t > 0 gives π^P_((s+t)∗U)(x·y) = x·y.
- (g) *Induced systems.* Let B be a commutative ring, (f_j)_(j∈J) ring homomorphisms B → A such that x = y whenever f_j(x) = f_j(y) for all j, w_j > 0 reals, and ε^P_S : B → B maps, for all pages P and cells S, with f_j(ε^P_S(x)) = π^P_(w_j∗S)(f_j(x)) for all j, P, S and x. Then the ε^P_S are additive and form a cell projection system on B.
- (h) *General form.* For a finite-dimensional real inner product space B₀ and a finite type d, the definition and (b)–(g) hold verbatim with the pages of X(B₀, d), the cells of E(B₀, d) and the base B₀ in place of X, E and ℝ⁴. (a)–(g) are the case B₀ = ℝ⁴, d = 7.

Route. (b) Open null sets are empty, so U ⊆ V almost everywhere gives U ⊆ int(cl V) = V for a nonempty cell V (Mathlib `Convex.interior_closure_eq_interior_of_nonempty_interior`), and U = ∅ if V = ∅; the Boolean operations on classes are computed almost everywhere by 3.7(d), the complement of a cell being the union of the other members of a partition of E containing it; then 4.8(a)–(c); opposite cuts by 3.7(c). (c) (P4) with s = ∅ gives π^P_U(1) = 0 when 0 ∉ U; for 0 ∈ U, the other members of a partition of E containing U miss 0 (3.7(b)), so π^P_U(1) = 1 by (b). (d) For b = 0 both sides are id by (P1); otherwise split id over the opposite cuts of Q at e by (b), apply π^P_(cut(d,b)), and use (P5) for (Q, P, e, d) and (Q, P, −e, −d) with the disjointness of opposite cuts; for base points, P(ι_E(x)) = ι(x) for every page (1.1(e)), and a slab is the meet of two cuts. (e) By (b) and (P4) for W disjoint from U. (f) By (e), since (w_i∗U) sum into w∗U by convexity of U (3.6(a)). (g) After each f_j: (P1) and (P2) by 3.6(d); (P5) because w_j∗cut(e, b) = cut(e, w_j·b); (P3) by 3.7(c); (P4) by rescaling the q_i by w_j⁻¹; joint injectivity transports every identity back to B. (h) The routes use nothing of (ℝ⁴, 7).

OAI26lib: H/Prism.lean (Prism, proj_idem, proj_bot, proj_disjoint, proj_eq_iff, proj_one_eq_zero, proj_one, proj_eq_mono, proj_zero_mono, proj_cut_add, proj_cut_eq, proj_cut_base, proj_band, proj_sum_eq, proj_prod_eq, mul_support, proj_dilate_prod, proj_dilate_pow, induce, induce_proj).

*Needs:* 1.1, 1.2, 3.6, 3.7, 4.8; Mathlib `Convex.interior_closure_eq_interior_of_nonempty_interior`, `Filter.Germ`, `MeasureTheory.ae`.

*Status:* definitions; T1.

**Checks.**

- *The point model.* For every commutative ring A, π^P_U = id if 0 ∈ U and π^P_U = 0 otherwise is a cell projection system: (P2) because 0 ∈ U ∩ V exactly when 0 is in both; (P3) by 3.7(b); (P4) with q_i = 0, since a nonzero product has nonzero factors, each then fixed only if 0 ∈ V_i; (P5) because 0 ∈ cut(x, b) exactly when b ≥ 0, whatever x is.
- *The identity family fails.* If A ≠ 0, π^P_U = id for all U violates (P3) for the partition {cut(x, 1), cut(−x, −1)} of E (id + id ≠ id) and violates (c).
- *The zero ring.* On A = 0 every family of maps is a cell projection system, the hypothesis of (P4) never holding; (c) reads 0 = 0.

### Examples

The point model on any commutative ring; the subsets of a finite set with values in a product of copies of a ring; systems induced along jointly injective families of ring homomorphisms with weights p^j (4.9(g)).

### Dependencies

4.8 uses Mathlib's Boolean algebra of idempotents. 4.9 uses 1.1, 1.2, 3.6, 3.7, 4.8 and Mathlib's convex sets and germs along the almost-everywhere filter.

## Layer 5: Band algebras and tests

K is a nontrivially normed field.

### 5.10 The logarithmic norm filtration

- (a) For a real function N on a type, x lies in level b of the logarithmic norm filtration, x ∈ 𝔽_b, if N(x) ≤ exp(−b), b real; for N(x) > 0 this says −log N(x) ≥ b. The levels decrease in b; x lies in 𝔽_0 if and only if N(x) ≤ 1; and x lies in the level b = −log|N(x)| (log 0 = 0). Moreover 𝔽_b = ⋂_(a<b) 𝔽_a. A point y with N(y) ≤ N(x) lies in every level that contains x; conversely, if y lies in every level containing x and N(x) ≥ 0, then N(y) ≤ N(x). Below, N is a (semi)norm ‖·‖.
- (b) In a seminormed abelian group the levels are closed balls about 0 of positive radius, hence closed, containing 0 and stable under negation. In the ultrametric case they are additive subgroups (Mathlib `IsUltrametricDist.closedBall_openSubgroup`, additive form), so membership agrees for elements differing by a member (Mathlib `IsUltrametricDist.closedBall_eq_of_mem`). In a normed abelian group x = y if and only if x − y lies in every level.
- (c) Levels add under products in seminormed rings and under bounded scalar multiplication on seminormed modules: 𝔽_a·𝔽_b ⊆ 𝔽_(a+b). If ‖1‖ = 1, then 1 ∈ 𝔽_b exactly for b ≤ 0, x ∈ 𝔽_b gives xⁿ ∈ 𝔽_(nb) for n ≥ 0, and finite commutative products lie in the level of the sum of the levels of their factors. Even without ‖1‖ = 1, if ‖xⁿ‖ = ‖x‖ⁿ for some n > 0, then xⁿ ∈ 𝔽_(nb) gives x ∈ 𝔽_b. In a normed algebra with ‖1‖ = 1 over a normed field, c·1 lies in exactly the levels of c.

Route. Work at radius exp(−b): radii multiply for products (Mathlib `norm_mul_le`, `norm_pow_le`, `norm_smul_le`), n-th roots give the converse, the ultrametric inequality (Mathlib `IsUltrametricDist.norm_add_le_max`) gives subgroups, continuity of exp gives the intersection, and Mathlib `norm_algebraMap'` gives the last claim.

OAI26lib: H/Deep.lean (Deep, norm_le, mono, of_norm_le, zero_iff, of_log, of_forall_lt, add, sub, sum, eq, mul, one_iff, pow, of_pow, prod, smul, algebraMap_iff).

*Needs:* Mathlib `IsUltrametricDist.norm_add_le_max`, `IsUltrametricDist.closedBall_openSubgroup`, `IsUltrametricDist.closedBall_eq_of_mem`, `norm_mul_le`, `norm_pow_le`, `norm_smul_le`, `norm_algebraMap'`.

*Status:* T1.

*Comparison.* The depth condition Deep_k of PressureLawsAndTaggedPackets §1.4 bounds norms by exp(−level) on the same scale.

**Checks.**

- *A level.* If ‖x‖ = e^(−2), then x ∈ 𝔽_b exactly for b ≤ 2, and 2 = −log‖x‖ is the level of (a); 0 lies in every level.
- *Ultrametricity is needed in (b).* In ℝ with |·|, 𝔽_0 = [−1, 1] and 1 + 1 ∉ 𝔽_0.
- *Power-multiplicativity is needed for roots.* In K[ε]/(ε²) with ‖a + bε‖ = max(‖a‖, ‖b‖) over an ultrametric K, ε² = 0 lies in every level while ‖ε‖ = 1, so ε ∉ 𝔽_1.

### 5.11 Band algebras

- (a) *Definition.* A band algebra over K is a commutative normed K-algebra A (so ‖x·y‖ ≤ ‖x‖·‖y‖ and ‖c·x‖ = ‖c‖·‖x‖) that is complete and ultrametric, with ‖1‖ = 1 and power-multiplicative norm (‖xⁿ‖ = ‖x‖ⁿ for n ≥ 1), together with a cell projection system π on A such that ‖π^P_U(x)‖ ≤ ‖x‖ and π^P_U(c·x) = c·π^P_U(x) for c ∈ K: every π^P_U is a K-linear contraction. *Deduction.* c ↦ c·1 is isometric, so the norm of K is ultrametric.
- (b) A ≠ 0; every π^P_U is continuous and maps 𝔽_b into 𝔽_b; an idempotent lies in 𝔽_0, its norm being 0 or 1.
- (c) For a finite set L and a homomorphism of K-algebras e : K^L → A, ‖e(f)‖ ≤ max_i ‖f(i)‖ for the sup norm of K^L (Mathlib `contraction_of_isPowMul`; e is bounded since e(f) = Σ_i f(i)·e(1_i) for the indicators 1_i). Hence, if every f(i) lies in 𝔽_b, so does e(f).

Route. (b) ‖1‖ = 1 ≠ 0; an additive map with ‖π(x)‖ ≤ ‖x‖ is continuous; ‖x‖ = ‖x²‖ = ‖x‖² for x² = x; membership in 𝔽_b is read from the norm bound of 5.10. (c) As stated, with 5.10.

OAI26lib: H/BandAlg.lean (BandAlg, deep_proj, continuous_proj, deep_idem, deep_listen).

*Needs:* 4.9, 5.10; Mathlib `IsPowMul`, `contraction_of_isPowMul`, `NormOneClass`, `IsUltrametricDist`, `NormedAlgebra`, `CompleteSpace`.

*Status:* definitions; T1.

*Comparison.* A signal model of PressureLawsAndTaggedPackets §1.3 is a complete ultrametric normed commutative ℂ_p-algebra with ‖1‖ ≤ 1, power-multiplicative norm and contractive projections indexed by the frames of a scene and subsets of their momentum spaces, with the laws identity, cut, intersection, unit, products and tandem. A band algebra over ℂ_p has ‖1‖ = 1, projections indexed by the pages of X and the cells of E, and satisfies the identity and intersection laws ((P1), (P2)), the cut law for nonzero intercepts ((P3) with 3.7(c)), the unit law (4.9(c)) and the products law (4.9(e)); (P5) takes the place of the tandem law.

**Checks.**

- *An example.* For K = ℚ_p and a finite nonempty L, A = ℚ_p^L with the sup norm and the point model of 4.9 is a band algebra: the sup of ‖f(i)‖ⁿ is the n-th power of the sup, ‖1‖ = 1, and the projections are id or 0.
- *No band algebra over ℝ or ℂ.* By the Deduction of (a) the norm of K would be ultrametric, and |1 + 1| = 2 > 1 on ℝ and ℂ.
- *No homomorphism from K^∅.* For L = ∅, K^L is the zero ring, and a K-algebra homomorphism to A would force 1 = 0 in A, against (b); (c) is then vacuous.

### 5.12 Transport relations

Let A, B be band algebras over K. A transport relation from A to B is a family of relations R_h ⊆ A × B, h ∈ ℝ, such that: R_h ⊆ R_h′ for h ≤ h′; every R_h is closed in A × B; (0, 0) ∈ R_h for every h, and (1, 1) ∈ R_0; (x, y) ∈ R_h implies (c·x, c·y) ∈ R_h for c ∈ K; (x, y), (x′, y′) ∈ R_h imply (x + x′, y + y′) ∈ R_h; (x, y) ∈ R_h and (x′, y′) ∈ R_h′ imply (x·x′, y·y′) ∈ R_(h+h′); and (loss) if (x, y) ∈ R_h and x ∈ 𝔽_b, then y ∈ 𝔽_(b−h). Without closedness and loss these axioms say that the R_h are K-submodules of A × B forming an increasing multiplicative filtration indexed by ℝ (Mathlib `SetLike.GradedMonoid`). Consequences: R_h is closed under negation, differences and finite sums; (x, y) ∈ R_h gives (xⁿ, yⁿ) ∈ R_(n·h) for n ≥ 0; and (x_i, y_i) ∈ R_(a_i) for i in a finite set gives (∏_i x_i, ∏_i y_i) ∈ R_(Σ_i a_i).

Route. Submodules; induction on n and on the finite set, by the graded-monoid laws.

OAI26lib: H/BandAlg.lean (Shuttle, Shuttle.neg, Shuttle.sub, Shuttle.pow, Shuttle.sum, Shuttle.prod).

*Needs:* 5.10, 5.11; Mathlib `SetLike.GradedMonoid`.

*Status:* definitions; T1.

**Checks.**

- *The identity transport.* On A = B, R_h = {(x, x)} for h ≥ 0 and R_h = {(0, 0)} for h < 0 satisfy all axioms; loss holds because the levels decrease in b.
- *Loss excludes negative weights.* The diagonal at every h, negative included, satisfies all axioms but loss: (1, 1) ∈ R_(−1) and 1 ∈ 𝔽_0, while 1 ∉ 𝔽_1 since ‖1‖ = 1 > e^(−1).

### 5.13 Words

- (a) *Words.* Words over K with atoms in a type α are the terms (Mathlib `FirstOrder.Language.Term`) with variables in α of the language with a constant for each c ∈ K, binary + and ·, and a unary proj_(P,U) for each page P and cell U. A band algebra A is a structure for it, with c ↦ c·1, sums, products and proj_(P,U) ↦ π^P_U. The value w[f] ∈ A at f : α → A is `FirstOrder.Language.Term.realize`. Substituting words g(i) over α for the atoms i ∈ β gives (w ∘ g)[f] = w[i ↦ g(i)[f]] (Mathlib `FirstOrder.Language.Term.realize_subst`). Derived words: c·w (the constant on the left), −w = (−1)·w, u − v = u + (−v), powers by right multiplication from 1, and finite sums as a right fold over a chosen enumeration from 0; evaluation respects them.
- (b) *Lower bounds.* Let M be a structure for this language, φ : M → ℝ ∪ {+∞} with φ(x + y) ≥ min(φ(x), φ(y)), φ(x·y) ≥ φ(x) + φ(y) and φ(proj_(P,U)(x)) ≥ φ(x), and κ : K → ℝ with φ(c) ≥ κ(c) for every constant. ℝ_κ is ℝ with c ↦ κ(c), + ↦ min, · ↦ + and proj_(P,U) ↦ id. For p : α → ℝ, λ_p(w) ∈ ℝ is the value of w in ℝ_κ at p. The pairs (x, r) with φ(x) ≥ r form a substructure (Mathlib `FirstOrder.Language.Substructure`) of M × ℝ_κ, the structure in which the function symbols act coordinatewise and words evaluate coordinatewise. Hence if φ(f(i)) ≥ p(i) for every atom i, then φ(w[f]) ≥ λ_p(w), by Mathlib `FirstOrder.Language.Term.realize_mem` at (f(i), p(i)). *Instance.* For a band algebra, φ(x) = −log‖x‖ (+∞ at 0), κ(c) = −log‖c‖ for c ≠ 0 and κ(0) = 0: f(i) ∈ 𝔽_(p(i)) for all i gives w[f] ∈ 𝔽_(λ_p(w)).
- (c) *Test words.* A test word over a type D is a word whose atoms are the functions D → K. For finite L, s : L → D and a test word w over D there is b ∈ ℝ such that, for every band algebra A over K and every K-algebra homomorphism e : K^L → A, the value of w at the atoms f ↦ e(f ∘ s) lies in 𝔽_b.

Route. (b) The pairs form a substructure by the hypotheses; coordinatewise values by induction on w; the instance by 5.10, 5.11(b) and ‖c·1‖ ≤ ‖c‖. (c) b = λ_p(w) with p(f) = −log max({0} ∪ {‖f(s(i))‖ : i ∈ L}), log 0 = 0, by 5.11(c) and (b).

OAI26lib: H/BandAlg.lean (Word, TestWord, Word.eval, Word.smul, Word.neg, Word.sub, Word.pow, Word.sum, Word.bind, Word.eval_bind, Word.lower, Word.lower_eval, exists_lower_testWord). The library uses an inductive type of words with the same constructors; here words are Mathlib's first-order terms.

*Needs:* 5.10, 5.11; Mathlib `FirstOrder.Language.Term`, `FirstOrder.Language.Term.realize`, `FirstOrder.Language.Term.realize_subst`, `FirstOrder.Language.Substructure`, `FirstOrder.Language.Term.realize_mem`.

*Status:* definitions; T1.

*Comparison.* The words of PressureLawsAndTaggedPackets §1.3 are built from leaves by sums, products and cuts by a frame and a cell, with no constants.

**Checks.**

- *Sums take the minimum.* In the band algebra ℚ_p (the point model, L a point) with the prime p odd, give the atoms x and y the value p each, and take the bound function of (b) equal to log p at x and at y. The word x + y has λ = log p and value 2p of norm 1/p, exactly in 𝔽_(log p); reading + as + in ℝ_κ would claim level 2·log p, which 2p does not have. The word x·y has λ = 2·log p and value p² of norm p⁻², exactly in 𝔽_(2·log p).
- *Constants.* The constant 0 has κ(0) = 0 and value 0, which lies in every level; the constant p has κ(p) = log p and value p·1 of norm 1/p.

### 5.14 Contractive homomorphisms, Galois-closed tests and local levels

A, B are band algebras over K.

- (a) In (a)–(c), F is any type in the lowest universe. For a type D, a contractive algebra homomorphism on bounded functions from D to A is a K-algebra homomorphism l : K^D → A with l(f) ∈ 𝔽_b whenever all f(d) ∈ 𝔽_b (b real); by 5.10, ‖l(f)‖ ≤ sup_d ‖f(d)‖ for bounded f. l and m denote such maps, into any band algebra. For finite D every K-algebra homomorphism K^D → A is one (5.11(c)). For s : D → F, l ∘ s^* : f ↦ l(f ∘ s) is one on F, and (l ∘ s^*) ∘ t^* = l ∘ (t ∘ s)^*. For a test word w over D, l⟨w⟩ is the value of w at the atoms f ↦ l(f); for w over F, the word w ∘ s over D (atoms f ↦ f ∘ s) has l⟨w ∘ s⟩ = (l ∘ s^*)⟨w⟩. For finite D and each w, some b has l⟨w⟩ ∈ 𝔽_b for all l on D.
- (b) A test on D is a property T of such maps l. T is Galois-closed if its set of maps is fixed by `extentClosure` (Mathlib, of `gc_upperPolar_lowerPolar`, from `upperPolar`) for the relation "l⟨w⟩ ∈ 𝔽_b" between maps l and pairs (w, b) of a test word and a real: every l satisfying every pair satisfied by all m with T(m) has T(l); equivalently, T is a conjunction of atomic tests "l⟨w⟩ ∈ 𝔽_b". Galois-closed are the atomic tests and their conjunctions, tests equivalent to one, the tests "l⟨u⟩ = l⟨v⟩", and l ↦ T(l ∘ s^*) on F for a Galois-closed T on D and s : F → D.
- (c) m on D into B refines l on D into A if m satisfies every pair that l satisfies (a preorder, Mathlib `Preorder.lift` along l ↦ its pairs). Then T(l) implies T(m) for Galois-closed T; m ∘ s^* refines l ∘ s^*; and π^P_U(l⟨w⟩) ∈ 𝔽_b implies π^P_U(m⟨w⟩) ∈ 𝔽_b.
- (d) For x ∈ A, a page P and q ∈ E: n_q(x) = inf ‖π^P_U(x)‖ over the cells U ∋ q, and x has local level b at q (on P) if n_q(x) ≤ exp(−b), that is, each a < b has a cell U ∋ q with π^P_U(x) ∈ 𝔽_a. If π^P_U(x) ∈ 𝔽_b and V ⊆ U, then π^P_V(x) ∈ 𝔽_b. Local level b at q: gives local level a ≤ b; holds if π^P_U(x) ∈ 𝔽_b for one cell U ∋ q, so if x ∈ 𝔽_b; holds if it holds at every a < b; passes from x to π^P_U(x) for all U, and back if q ∈ U; holds for x + y if it holds for x and for y; for a < b, gives local level a at every point near q; and passes from l⟨w⟩ to m⟨w⟩ if m refines l.

Route. (a) 5.11(c); 5.13(a); 5.13(c) with s = id. (b) Extents of single pairs; "l⟨u⟩ = l⟨v⟩" is the conjunction over all b of "l⟨u − v⟩ ∈ 𝔽_b" (5.10(b)); pull-backs through the pairs (w_k ∘ s, b_k). (c) Unfold, with the word proj_(P,U)(w). (d) π^P_V = π^P_V ∘ π^P_U; U ∩ V and 5.10(b); a middle threshold between a and b; cells are open; for the passage from l⟨w⟩ to m⟨w⟩, (c) at each a < b.

OAI26lib: H/Listener.lean (Listener, ofFinite, comp, comp_comp, hear, hear_comp, exists_lower, TestWord.comp, MicTest, ClosedTest, ClosedTest.and, ClosedTest.all, ClosedTest.eq, ClosedTest.comp, Refines, Refines.refl, Refines.trans, Refines.test, Refines.comp, Refines.proj, DeepAt, DeepAt.mono, DeepAt.of, DeepAt.of_deep, DeepAt.of_lt, DeepAt.proj, deepAt_proj_iff, DeepAt.add, DeepAt.near, Listener.Refines.deepAt).

*Needs:* 1.1, 3.6, 4.9, 5.10, 5.11, 5.13; Mathlib `upperPolar`, `gc_upperPolar_lowerPolar`, `extentClosure`, `Preorder.lift`.

*Status:* definitions; T1.

*Comparison.* A symbol of PressureLawsAndTaggedPackets §1.3 is a ℂ_p-algebra map from all functions to a signal model bounded by the sup norm; into a band algebra over ℂ_p, the contractive algebra homomorphisms on bounded functions are exactly the maps with that bound.

**Checks.**

- *Local levels in the point model.* In ℚ_p^L with the point model, n_0(x) = ‖x‖, because every cell containing 0 projects by id; for q ≠ 0 the cell {⟨q, ·⟩ > ‖q‖²/2} = cut(−q, −‖q‖²/2) contains q and not 0, so n_q(x) = 0 and x has every local level at q.
- *One point.* For D a point, K^D = K and the only K-algebra homomorphism into A is c ↦ c·1, which lies in 𝔽_b exactly when ‖c‖ ≤ e^(−b) (5.10(c)).

### Examples

ℚ_p^L with the point model; the identity transport; the words x + y and x·y in ℚ_p; local levels at the origin and away from it.

### Dependencies

5.10 uses Mathlib's normed rings and ultrametric norms, and PressureLawsAndTaggedPackets §1.4 for its comparison. 5.11 uses 4.9, 5.10 and Mathlib `contraction_of_isPowMul`, and PressureLawsAndTaggedPackets §1.3 for its comparison. 5.12 uses 5.10, 5.11 and Mathlib `SetLike.GradedMonoid`. 5.13 uses 5.10, 5.11, Mathlib's first-order terms and substructures, and PressureLawsAndTaggedPackets §1.3 for its comparison. 5.14 uses 1.1, 3.6, 4.9, 5.10, 5.11, 5.13, Mathlib's polars and `Preorder.lift`, and PressureLawsAndTaggedPackets §1.3 for its comparison.

## Layer 6: Intermediate points and reels

From 6.16 on, K is a commutative monoid with zero and L, M, D are types; label factors and their operations are those of PlacedFormatsAndFrequencyMeasures, with labels in L, positions in X and coefficients in K.

### 6.15 Intermediate points under ℓ² distances

t-intermediate points in a pseudometric space, for real t, are those of PlacedFormatsAndFrequencyMeasures §2.6(a): z is a t-intermediate point of (x, y) if d(x, z) = t·d(x, y) and d(y, z) = (1 − t)·d(x, y).

- (a) Distance-preserving maps carry t-intermediate points to t-intermediate points (Mathlib `Isometry.dist_eq`); in a seminormed real vector space, for 0 ≤ t ≤ 1, (1 − t)·x + t·y is a t-intermediate point of (x, y) (Mathlib `dist_lineMap_lineMap`).
- (b) Let D_t = (1 − t)·d(x, z)² + t·d(y, z)² − t(1 − t)·d(x, y)². D_t = 0 if z is a t-intermediate point of (x, y). For 0 ≤ t ≤ 1: D_t ≥ (1 − t)·(d(x, z) − t·d(x, y))² + t·(d(y, z) − (1 − t)·d(x, y))² ≥ 0, and D_t = 0 implies that z is a t-intermediate point of (x, y); the collection assumes a metric, and (*Deduction*) a pseudometric suffices. In a real inner product space D_t = ‖(1 − t)·x + t·y − z‖² for every t (Stewart's identity, the two-point case of Mathlib `EuclideanGeometry.dist_affineCombination_const_sq`); so a t-intermediate point z equals (1 − t)·x + t·y.
- (c) Squared ℓ² product distances add for pseudometric factors. For metric spaces Y, Z, the ℓ² distance on Y × Z and 0 ≤ t ≤ 1, z is a t-intermediate point of (x, y) if and only if this holds in each coordinate. This is the case p = 2 of the following *Deduction*: for finitely many pseudometric spaces Y_k, 1 < p < ∞, 0 ≤ t ≤ 1 and the ℓᵖ distance on their product, z is a t-intermediate point of (x, y) if and only if z_k is one of (x_k, y_k) for every k.
- (d) In X (1.2), for 0 ≤ t ≤ 1: if z is a t-intermediate point of (x, y) and c = (1 − t)·a + t·b in ℝ⁴, then τ_c(z) is a t-intermediate point of (τ_a(x), τ_b(y)), with τ the translations of 1.1(e).

Route. (b) With a = d(x, z), b = d(y, z) and c = d(x, y), the two sides differ by 2t(1 − t)·c·(a + b − c) ≥ 0 by the triangle inequality; D_t = 0 kills both squares if 0 < t < 1, and t ∈ {0, 1} is direct. (c) By Mathlib `WithLp.prod_dist_eq_add` at p = 2, D_t is the sum of the coordinate terms, each ≥ 0; apply (b). For general p: the distance vectors satisfy w ≤ u + v coordinatewise and ‖w‖_p ≤ ‖u‖_p + ‖v‖_p = ‖w‖_p, which for p < ∞ forces w = u + v; strict convexity of r ↦ r^p on [0, ∞) (Mathlib `strictConvexOn_rpow`) gives the equality case of Minkowski's inequality, u = t·w and v = (1 − t)·w; the converse by homogeneity. (d) X = ℝ⁴ × T⁷ with the ℓ² distance; (c) and (b) give z₀ = (1 − t)·x₀ + t·y₀; translate the base; then (a) and (c) on the other coordinates.

OAI26lib: H/Reel.lean (defect, defect_ge, defect_nonneg, defect_eq, eq, dist_sq, of_defect, prod, shift, and the facts on isometries and line maps).

*Needs:* 1.1, 1.2; Mathlib `Isometry.dist_eq`, `dist_lineMap_lineMap`, `EuclideanGeometry.dist_affineCombination_const_sq`, `WithLp.prod_dist_eq_add`, `strictConvexOn_rpow`; and the sections of PlacedFormatsAndFrequencyMeasures that the Dependencies of this layer list for this section.

*Status:* T1. The ℓᵖ form of (c) and the pseudometric form of (b) are deductions.

*Comparison.* ArithmeticTensorProductFormulaPartII Layer 4 calls t-intermediate points with t ∈ [0, 1] points at fraction t, and its CN inequality for prices (ArithmeticTensorProductFormulaPartII §4.6(c)) sharpens D_t ≥ 0 to D_t ≥ d(m, z)² for the pair distance d of a price and a point m at fraction t between x and y.

**Checks.**

- *Stewart on the line.* For x = 0, y = 2 and t = 1/4 in ℝ, z = 1/2 gives D_t = (3/4)(1/4) + (1/4)(9/4) − (3/16)·4 = 0, and z = 1 gives D_t = 3/4 + 1/4 − 3/4 = 1/4 = ‖1/2 − 1‖².
- *t outside [0, 1].* For t = 2, x = 0, y = 1 and z = 2 in ℝ, D_2 = (−1)·4 + 2·1 − 2·(−1)·1 = 0 and z = (1 − t)·x + t·y, but z is not a 2-intermediate point: d(y, z) = 1 while (1 − t)·d(x, y) = −1. So the clause of (b) that D_t = 0 gives a t-intermediate point needs 0 ≤ t ≤ 1; the clauses in the other direction hold for every t.
- *The exponent in (c).* In ℝ² with the maximum distance, the product of two lines in ℓ^∞, (1, 1) is a 1/2-intermediate point of (0, 0) and (2, 0) while its second coordinate 1 is not one of (0, 0). In ℓ¹, (1, 0) is a 1/2-intermediate point of (0, 0) and (1, 1) while 1 is not one of (0, 1) in the first coordinate. So (c) needs 1 < p < ∞.

### 6.16 Ultrafilters with witness functions, and reels

J and J′ are index types.

- (a) A countably incomplete ultrafilter with a witness function on J is an ultrafilter 𝔷 on J with a map n : J → positive integers (inverse temperatures, PlacedFormatsAndFrequencyMeasures §4.12) such that n_i → ∞ along 𝔷; the underlying ultrafilter is then countably incomplete in the sense of LengthSpacesAndPointedLimitsDictionary §1.7. The standard one is the temperature ultrafilter 𝔲 of PlacedFormatsAndFrequencyMeasures §4.12(b) on the positive integers with the identity.
- (b) A reel is a family F = (F_i)_(i∈J) of label factors over (X, K, L), X as in 1.2; for the definition K needs only a zero. If K is a commutative monoid with zero, reels form the commutative index-wise product monoid (Mathlib `Pi.commMonoid`). loc(c) = (ι(c_i))_i ∈ X^J for c : J → ℝ⁴ (1.1(e)). Index-wise operations: cash(a) = (cash(a_i))_i for a : J → ℝ; rec_x(s) = (rec_(x_i)(s))_i for x : J → X and s : L → D; f^*F = (f^*F_i)_i for f : M → L; g_*F = ((g_i)_*F_i)_i for g_i : X → X; sh_d F = ((τ_(d_i))_*F_i)_i for d : J → ℝ⁴; and r^*F = (F_(r(j)))_(j∈J′) for r : J′ → J. The last four are monoid homomorphisms (Mathlib `MonoidHom.pi`).
- (c) cash(0) = 1 and cash(a + b) = cash(a)·cash(b); rec_x(s) = 1 for s constant, and rec_x(s) depends only on the fibres of s; f^*, g_* and sh_d fix cash(a); f^*rec_x(s) = rec_x(s ∘ f); g_*rec_x(s) = rec_(g(x))(s) with g(x) = (g_i(x_i))_i; sh_d rec_(loc(c))(s) = rec_(loc(c+d))(s); id^* = id_* = sh_0 = id; f′^*f^* = (f ∘ f′)^*, g′_*g_* = (g′ ∘ g)_* and sh_e sh_d = sh_(d+e); f^* commutes with g_* and sh_d; r^* commutes with all of them, composing a, x, g and d with r.
- (d) *Attachment.* For c : J → ℝ⁴ and s : M → L, att(c, s) = sh_c ∘ s^* maps L-labelled reels to M-labelled reels. att(0, s) = s^*; att(c, id) = sh_c; sh_d ∘ att(c, s) = att(c + d, s); f^* ∘ att(d, s) = att(d, s ∘ f); att(d, s′) ∘ att(c, s) = att(c + d, s ∘ s′); for f : M → L and s : L → D, att(d, f)(rec_(loc(c))(s)) = rec_(loc(c+d))(s ∘ f); and r^*(att(d, f)F) = att(d ∘ r, f)(r^*F).

Route. Index-wise from PlacedFormatsAndFrequencyMeasures §§3.8(b), 3.8(c), 3.9(a) and 3.9(e); τ_d(ι(c)) = ι(c + d), τ_0 = id and τ_e ∘ τ_d = τ_(d+e) (1.1(e)); the laws of r^* by definition. (a): the standard witness tends to infinity by PlacedFormatsAndFrequencyMeasures §4.12(d).

OAI26lib: H/Reel.lean (Zoom, uZoom, Reel, locs, Reel.cash, Reel.record, Reel.pull, Reel.map, Reel.reindex, Reel.shift, Reel.attach, and their lemmas from cash_add to reindex_attach).

*Needs:* 1.1, 1.2; LengthSpacesAndPointedLimitsDictionary §1.7; Mathlib `Ultrafilter`, `Filter.Tendsto`, `Filter.atTop`, `Pi.commMonoid`, `MonoidHom.pi`; and the sections of PlacedFormatsAndFrequencyMeasures that the Dependencies of this layer list for this section.

*Status:* definitions; T1.

*Comparison.* The reels of PressureLawsAndTaggedPacketsPartIV §2.2 are families of shots indexed by clocks, another object with the same name.

**Checks.**

- *Principal ultrafilters have no witness.* Along the principal ultrafilter at i₀, n_i → ∞ would need n_(i₀) ≥ N for every N.
- *Shifts move records.* sh_d rec_(loc(c))(s) = rec_(loc(c+d))(s) because τ_(d_i)(ι(c_i)) = (c_i + d_i, (0)) = ι(c_i + d_i); for c = 0 this is att(d, id) applied to the record at the origin.
- *Attachment composes with the labels reversed.* att(d, s′) ∘ att(c, s) = att(c + d, s ∘ s′): the inner map pulls back along s first, so the composite pulls back along s ∘ s′, not s′ ∘ s.

### 6.17 Eventual recoverability and interpolation of reels

𝔷 is a countably incomplete ultrafilter with a witness function on J; F, G, H are reels; "eventually" means for 𝔷-most i, and limits are along 𝔷 unless said.

- (a) (D and the codomain of s′ are arbitrary sorts.) s : L → D is zero-error recoverable from F at x : J → X if eventually s is zero-error recoverable from F_i at x_i (PlacedFormatsAndFrequencyMeasures §3.9(b)). If so (from F at x unless said), then so are: s′ whenever s(l) = s(m) implies s′(l) = s′(m), for instance f ∘ s; s from G whenever eventually G_i = F_i·F′_i for some F′_i, for instance G = F·F′; s from G at y whenever eventually F_i = G_i and x_i = y_i; s ∘ f from f^*F; s from g_*F at g(x); if x = loc(c), s from sh_d F and s ∘ f from att(d, f)F, at loc(c + d); for such an ultrafilter 𝔴 on J′ and r : J′ → J with r⁻¹(S) ∈ 𝔴 for every S ∈ 𝔷, s from r^*F at x ∘ r along 𝔴; and eventually F_i·rec_(x_i)(s) = F_i. Always: constants from every reel, and s from rec_x(s) at x.
- (b) F is on S ⊆ X if eventually F_i is on S (PlacedFormatsAndFrequencyMeasures §3.10).
- (c) For t ∈ ℝ, Int_t(F, G, H) if eventually Int_t(F_i, G_i, H_i) (PlacedFormatsAndFrequencyMeasures §3.11). It holds for (F, F, F); for (cash(a), cash(b), cash(c)) if eventually c_i = (1 − t)·a_i + t·b_i; for (rec_x(s), rec_y(s), rec_w(s)) if eventually w_i is a t-intermediate point of (x_i, y_i); and for (x_*F, y_*F, w_*F), with x_i, y_i, w_i : X → X, if eventually w_i(p) is a t-intermediate point of (x_i(p), y_i(p)) for every p. It passes to finite products and to label pullbacks.
- (d) Let Y, Z be pseudometric spaces, A, B, C scored layouts or label factors over Y with Int_t(A, B, C), and f, g, k : Y → Z such that k(z) is a t-intermediate point of (f(x), g(y)) whenever z is one of (x, y). Then Int_t(f_*A, g_*B, k_*C). For scored layouts: Int_t(f_*A, f_*B, f_*C) for f isometric; and over X, for t ∈ [0, 1] and c = (1 − t)·a + t·b in ℝ⁴, Int_t((τ_a)_*A, (τ_b)_*B, (τ_c)_*C). For reels: Int_t is kept by g_* when eventually g_i is isometric, and by att(c, s) applied to all three; and if Int_t(F, G, H), t ∈ [0, 1] and c = (1 − t)·a + t·b for a, b, c : J → ℝ⁴, then Int_t(sh_a F, sh_b G, sh_c H) and Int_t(att(a, s)F, att(b, s)G, att(c, s)H).

Route. (a)–(c) index-wise from PlacedFormatsAndFrequencyMeasures §§3.9(c), 3.9(d), 3.11(b), 3.11(c) and 3.11(d); for r, Mathlib `Filter.Tendsto.eventually` with `Filter.tendsto_def`; conjunctions of eventual statements by Mathlib `Filter.Eventually.and`. (d) A witness H₀ of Int_t(A, B, C) over the triples R_t(Y) (PlacedFormatsAndFrequencyMeasures §2.6(a)) is relocated along (x, y, z) ↦ (f(x), g(y), k(z)), which maps R_t(Y) to R_t(Z) by hypothesis (PlacedFormatsAndFrequencyMeasures §1.2(f)), keeping the scores and their Freiman property (PlacedFormatsAndFrequencyMeasures §1.3(b)); then PlacedFormatsAndFrequencyMeasures §§2.5 and 3.11(a) for label factors; isometries by 6.15(a), translations by 6.15(d) and 1.1(e).

OAI26lib: H/Reel.lean (Zoom.Holds, Holds.of, Holds.comp, holds_const, Holds.of_dvd, Holds.mul, Holds.pull, Holds.map, Holds.shift, Holds.attach, Holds.reindex, holds_record, Holds.mul_record, Zoom.On, Zoom.Interp, Interp.refl, Interp.mul, Interp.product, Interp.pull, Interp.map, Interp.cash, Interp.record, Layout.Interp.relocate, Interp.relocate, Interp.isometry, Interp.shift, Interp.attach, attach_same).

*Needs:* 1.1, 6.15, 6.16; Mathlib `Filter.tendsto_def`, `Filter.Tendsto.eventually`, `Filter.Eventually.and`; and the sections of PlacedFormatsAndFrequencyMeasures that the Dependencies of this layer list for this section.

*Status:* definitions; T1.

**Checks.**

- *Eventually, not always.* For a nonprincipal 𝔷 on the positive integers, the reel with F_1 = 1 and F_i = rec_(x_i)(s) for i ≥ 2 makes s zero-error recoverable at x, although s is not recoverable from F_1 = 1 unless it is constant.
- *Interpolated scalar prices.* Int_(1/2)(cash(a), cash(b), cash(c)) holds for a_i = 0, b_i = 2 and c_i = 1 at every i, and fails for c_i = 2 at every i when labels exist and 1 ≠ 0 in K, because Int_t forces σ_N = (1 − t)·σ_L + t·σ_M on the one-point presentations.

### Examples

The temperature ultrafilter with the identity; records at loc(c) and their shifts; attachment of a record along a relabelling; interpolation of scalar prices and of records along a segment of X.

### Dependencies

6.15 uses 1.1, 1.2, PlacedFormatsAndFrequencyMeasures §2.6 and Mathlib's isometries, line maps, Stewart's identity, ℓ² products and `strictConvexOn_rpow`, and ArithmeticTensorProductFormulaPartII §4.6 for its comparison. 6.16 uses 1.1, 1.2, PlacedFormatsAndFrequencyMeasures §§3.7, 3.8, 3.9 and 4.12, LengthSpacesAndPointedLimitsDictionary §1.7 and Mathlib's products of monoids, and PressureLawsAndTaggedPacketsPartIV §2.2 for its comparison. 6.17 uses 1.1, 6.15, 6.16, PlacedFormatsAndFrequencyMeasures §§1.2, 1.3, 2.5, 2.6, 3.8, 3.9, 3.10 and 3.11, and Mathlib's filters.

## Layer 7: The comparison with the manuscripts

### 7.18 Comparison with the manuscripts

This section states nothing; it places the objects above against OAI26RHE and OAI26AHP. OAI26RHE is reference [26] of OAI26AHP (p. 34).

- *Placement.* In OAI26RHE Definition 3.1 (p. 113) a placement is a point of the product of a Euclidean space of dimension at least 1 with a countable family of tripods, all but finitely many of its tripod coordinates being the origin, and the distance is the ℓ² combination of the distances of the factors. An apartment there is fixed by choosing finitely many tripods and two legs of each chosen one, every other tripod coordinate being the origin; two given points occupy at most two legs of each tripod, so some apartment holds both. OAI26AHP, in the paragraph before Definition 3.6 (p. 10), recalls that space and fixes an axis of the base: an oriented horizontal direction with a unit vector. Here 1.1(d)(1) holds for every base and index type, the distance of 1.1(c) is for finitely many tripods, and 1.2 fixes four base coordinates and seven tripods.
- *Width and measures.* OAI26RHE Definition 3.4 (p. 114) gives the width of 2.3(d) for nonempty finite sets. OAI26RHE Definition 3.57 (p. 178) takes U = √(2V)·G with V exponential of mean one and G standard Gaussian, defines ν_t off 0 by the series of 2.3(b) with factor 2/t, and Λ as twice the integral over s > 0 of the laws of U/s. √(2V) has the Rayleigh law ρ, so U has the law π_V. *Deduction.* The mean of ρ is √(π/2) (Tau Ceti `TauCeti.Probability.integral_id_chiMeasure` at two degrees of freedom and scale 1, with Mathlib `Real.Gamma_one` and `Real.Gamma_one_half_eq` through `Real.Gamma_add_one`); substituting s = r·u in that integral and averaging over r gives Λ = √(2π)·∫₀^∞ Law(G/u) du off 0, the form of 2.3(c).
- *Boxes.* OAI26AHP Definition 3.10 (p. 11) requires of a packet that its symbol consist of finitely many, and at least one, integers of the number field whose coordinates in a chosen integral basis lie in a box; 2.5 gives the box.
- *Values.* OAI26RHE §3.4.9.1 (p. 186) attaches to a finite place and a point of the base a ℂ_p-algebra A, commutative with 1 and complete for an ultrametric norm that is power-multiplicative and restricts to the absolute value of ℂ_p; the ℂ_p-valued functions that the point holds go to A under a homomorphism of ℂ_p-algebras that does not increase the sup norm. 5.11 asks this over any nontrivially normed field with ‖1‖ = 1, and 5.14 asks contractivity on all bounded functions of the symbol type.
- *Projections.* OAI26RHE Definition 3.63 (p. 186) takes for frequency cells the whole apartment and the finite intersections of open half-spaces, each bounded by a hyperplane that misses the origin, which is 3.6 (zero normals add only E and ∅); its contractive linear projections satisfy (1) zero and the identity at the extremes, composition as intersection, additivity on subdivisions and scalars supported on the central cell, (2) product support, and (3) equality of projections for cuts from linear forms of a common linear subspace and equal ranges along common rays. Compare (P1)–(P5), 4.9(c) and 4.9(d). After that definition the manuscript evaluates words of the kind of 5.13, built from held functions, whose last operation is the projection to a cell not containing the origin.
- *Witt lifts.* OAI26AHP Definition 3.11 (pp. 11–12) asks intersection and subdivision for projections to horizontal intervals and, on the Witt ring, lifted projections with θ_j ∘ e_U = e_(p^j·U) ∘ θ_j for jointly injective evaluations θ_j, j ∈ ℤ; compare the induced systems of 4.9(g) with w_j = p^j.

*Needs:* 1.1, 1.2, 2.3, 2.5, 3.6, 4.9, 5.11, 5.13, 5.14; Tau Ceti `TauCeti.Probability.integral_id_chiMeasure`; Mathlib `Real.Gamma_one`, `Real.Gamma_add_one`, `Real.Gamma_one_half_eq`.

*Status:* comparison; no statement beyond the marked Deduction.

### Examples

The apartments of two points; the measure ν_t of OAI26RHE Definition 3.57 on the line.

### Dependencies

7.18 uses 1.1, 1.2, 2.3, 2.5, 3.6, 4.9, 5.11, 5.13 and 5.14, Tau Ceti `TauCeti.Probability.integral_id_chiMeasure` and Mathlib's Gamma function.

## Downstream consumers

- **PlacedFormatsAndFrequencyMeasuresPartIII** is planned to compute frequency densities and prices of positive parts of affine functionals, prove convergence and determination off zero, and define polynomial taps and masks, using the pairs and adjoints of 1.2(b) and 1.2(c), the laws π_V, ν_t and Λ of 2.3(a)–(c), and the comparison 7.18.
- **SpectralGatesAndWittVectorTests** is planned to use the oriented lines of 1.1(b) with their legs, reversal, negative part and positive part, the horizontal coordinate and the pairs of 1.2, and the open intervals of the positive half-line of 2.4, which it calls bands.
- The family names further parts planned to use this one: PlacedArraysAndPencilProbesPartII, PressureOfPlacedArrays, PressureOfPlacedArraysPartIII, PressureOfPlacedArraysPartV, RowCostsAndPressure, SignalsAndDigitEstimatesAtFinitePlaces and its Parts II–V, SimultaneousApproximationModel and its Part IV, SpectralGatesAndWittVectorTestsPartII and PartVI, TaggedStocksAndPacketsOverNumberFields and its Parts II, IV and VI, TensorDimensionTheoremAndFlatEnvelopesPartIV, TensorPricesConvexityAndCapacityPartIII, TwistGeometryAndCountingDataPartIII, ZerosAndHolomorphyOfArtinLFunctionsPartII and PencilSectionsAndGlobalRoomCountsPartVI.

## Scope and ownership

This roadmap owns:

- placement spaces X(B, d) and model apartments E(B, d) for every base and index type, with pages, placement maps, apartments, dilations and base maps, and the fixed space with its axes, pairs and adjoints (Layer 1);
- the law π_V with its identification as SL(0, id), the open intervals of the positive half-line with their growth, and the integral boxes of a free ℤ-module (Layer 2);
- frequency cells with nonzero intercepts, cuts, dilations, slabs and partitions modulo null sets, on every finite-dimensional real inner product space (Layer 3);
- finitely additive idempotent-valued measures on Boolean algebras with the extension theorem, and cell projection systems (Layer 4);
- the logarithmic norm filtration, band algebras, transport relations, words and their lower bounds, test words, contractive algebra homomorphisms on bounded functions, Galois-closed tests and local levels (Layer 5);
- the calculus of intermediate points in ℓᵖ products and in the placement space, ultrafilters with witness functions, reels, attachment, eventual recoverability and the interpolation of reels (Layer 6);
- the comparison with the manuscripts (Layer 7).

It states and applies these general facts and statements: the ℓᵖ product of distance-preserving maps (1.1(d)(2)), the chamber decomposition of finitely many affine conditions (3.7(d)), the extension theorem 4.8, and lower bounds through terms of a first-order language (5.13(b)). The metric wedge belongs with ContinuumRandomTrees Layer 1 and is planned there as ContinuumRandomTrees §1.6; the symmetric multivariate Laplace law belongs with StandardDistributions Layer 11 and is planned as a section at the end of that layer. ArithmeticTensorProductFormulaPartX §3.1 identifies its star on a set with a wedge of rays that it takes from CATZeroSpaces, with completeness and nonpositive curvature; as a metric space that wedge is the metric wedge of copies of ([0, ∞), 0), and this roadmap uses of it only the distance, the lines of 1.1(b) and the fact that it is a real tree.

It leaves to named roadmaps, by section:

- the tripod, its rays, scaling and oriented lines: ArithmeticTensorProductFormulaPartX §3.1, recalled in 1.1(a), (b);
- real trees: ContinuumRandomTrees §1.1;
- ν_t and Λ, their half-space masses, tails and densities: ArithmeticTensorProductFormulaPartII §§1.1, 1.4 and 1.5, recalled in 2.3(b), (c);
- the width w: ArithmeticTensorProductFormula §1.1, the Gaussian width itself being LowRankRandomizedAndTensorApproximation §3.1;
- the Laplace law on the line: StandardDistributions §3.1;
- scored layouts, label factors, records, zero-error recoverability, supports, interpolation and the temperature ultrafilter: PlacedFormatsAndFrequencyMeasures §§1.2, 1.3, 2.5, 2.6, 3.7–3.11 and 4.12;
- countable incompleteness of ultrafilters: LengthSpacesAndPointedLimitsDictionary §1.7.

Already in the library: uniqueness of invariant measures on homogeneous spaces of a monoid with a right-invariant probability (Tau Ceti `MeasureTheory.eq_measure_univ_smul_map_smul_const`) and the Haar probability of a compact group (Tau Ceti `TauCeti.haarProb`), which give 2.3(f); the polar decomposition of the standard Gaussian (Tau Ceti `TauCeti.Probability.stdGaussian_map_sphereDirection_prod_norm`); the Boolean algebra of idempotents of a commutative ring (Mathlib, Algebra/Order/Ring/Idempotent); the two-factor ℓᵖ product of isometries (Mathlib `Isometry.withLpProdMap`); first-order terms and substructures (Mathlib ModelTheory); polars and extent closures (Mathlib Order/Concept).

Compared and not used: the cells, bands, signal models, symbols, words and depth of PressureLawsAndTaggedPackets §§1.1–1.4 and its Conventions, and the reels of PressureLawsAndTaggedPacketsPartIV §2.2, a different object with the same name.

## Exact supplier contracts

### From Mathlib

- `WithLp`, `PiLp`, `PiLp.dist_eq_sum`, `WithLp.prod_dist_eq_add`, `Isometry.piMap`, `Isometry.prodMap`, `Isometry.withLpProdMap` (Analysis/Normed/Lp, Topology/MetricSpace/Isometry): ℓᵖ products and their isometries (1.1, 6.15).
- `ContinuousAffineMap.decompLinearIsometryEquiv`, `InnerProductSpace.toDualMap`, `ContinuousLinearMap.adjoint_inner_right`, `LinearIsometry.adjoint_comp_self`, `LinearIsometryEquiv.adjoint_eq_symm`, `ContinuousLinearMap.adjoint_toSpanSingleton`, `EuclideanSpace`: affine functionals and adjoints (1.2).
- `ProbabilityTheory.stdGaussian`, `ProbabilityTheory.stdGaussian_eq_map_pi_orthonormalBasis`, `stdOrthonormalBasis`, `MeasureTheory.Measure.map`, `MeasureTheory.Measure.map_apply_of_aemeasurable`, `MeasureTheory.Measure.ext_of_charFun`, `Real.map_volume_mul_left`: Gaussian laws, push-forwards and characteristic functions (2.3).
- `integral_inv`, `Set.Ioo`: logarithmic length (2.4).
- `Module.Basis.equivFun`, `ZSpan.exist_unique_vadd_mem_fundamentalDomain`, `ZMod.val_intCast`, `Submodule.natAbs_det_basis_change`, `NumberField.RingOfIntegers.rank`, `Matrix.linfty_opNorm_def`: boxes (2.5).
- `isOpen_lt`, `convex_halfSpace_lt`, `Convex.inter`, `Finset.inf_induction`, `Set.preimage_mono`, `Set.preimage_inter`, `Set.preimage_comp`, `MeasureTheory.Measure.addHaar_affineSubspace`, `IsOpen.ae_eq_empty_iff_eq`, `MeasureTheory.Measure.quasiMeasurePreserving_smul`: cells and partitions (3.6, 3.7).
- `IsIdempotentElem` and the Boolean algebra on idempotents (Algebra/Order/Ring/Idempotent): 4.8(a).
- `Convex.interior_closure_eq_interior_of_nonempty_interior`, `Filter.Germ`, `MeasureTheory.ae`: the Boolean algebra of 4.9(b).
- `IsUltrametricDist.norm_add_le_max`, `IsUltrametricDist.closedBall_openSubgroup`, `IsUltrametricDist.closedBall_eq_of_mem`, `norm_mul_le`, `norm_pow_le`, `norm_smul_le`, `norm_algebraMap'`: levels (5.10).
- `IsPowMul`, `contraction_of_isPowMul`, `NormOneClass`, `IsUltrametricDist`, `NormedAlgebra`, `CompleteSpace`: band algebras (5.11).
- `SetLike.GradedMonoid`: transport relations (5.12).
- `FirstOrder.Language.Term`, `FirstOrder.Language.Term.realize`, `FirstOrder.Language.Term.realize_subst`, `FirstOrder.Language.Substructure`, `FirstOrder.Language.Term.realize_mem`: words (5.13).
- `upperPolar`, `gc_upperPolar_lowerPolar`, `extentClosure`, `Preorder.lift`: Galois-closed tests and refinement (5.14).
- `Isometry.dist_eq`, `dist_lineMap_lineMap`, `EuclideanGeometry.dist_affineCombination_const_sq`, `strictConvexOn_rpow`: intermediate points (6.15).
- `Ultrafilter`, `Filter.Tendsto`, `Filter.atTop`, `Pi.commMonoid`, `MonoidHom.pi`, `Filter.tendsto_def`, `Filter.Tendsto.eventually`, `Filter.Eventually.and`: reels (6.16, 6.17).
- `Real.Gamma_one`, `Real.Gamma_add_one`, `Real.Gamma_one_half_eq`: the mean of the Rayleigh law (7.18).

### From Tau Ceti

- `TauCeti.Probability.chiMeasure`, `TauCeti.Probability.chiMeasure_eq_withDensity`, `TauCeti.Probability.chiPDFReal_of_pos` (Probability/Distributions/Chi/Basic), `TauCeti.Probability.stdGaussian_map_norm` (Chi/Gaussian), `TauCeti.Probability.integral_id_chiMeasure` (Chi/Moments): the Rayleigh law as chi(2, 1), the norm law of a Gaussian and its mean (2.3, 7.18).
- `TauCeti.Probability.charFun_laplaceMeasure` (Probability/Distributions/Laplace/Basic): the characteristic function e^(imt)/(1 + b²t²) of the Laplace law (2.3(g)).
- `MeasureTheory.eq_measure_univ_smul_map_smul_const` (MeasureTheory/Group/Action): for a right-invariant probability on a monoid acting transitively and jointly measurably, every s-finite invariant measure is its total mass times the law of an orbit map; `TauCeti.haarProb`, `TauCeti.isHaarMeasure_haarProb` (RepresentationTheory/Compact/Haar): the Haar probability of a compact group, right invariant and a Haar measure (2.3(f)).
- `TauCeti.Probability.stdGaussian_map_sphereDirection_prod_norm` (Probability/Distributions/Uniform/Sphere/Basic): direction and norm of a standard Gaussian are independent, the direction uniform (the unused Deduction of 2.3(c)).
- `Matrix.lipschitzWith_linfty_opNNNorm_mulVec_add` (Analysis/Matrix/Normed): the Lipschitz bound of x ↦ Mx + b for the sup norms (2.5(d)).
- `TauCeti.ProjValMeasure` (Analysis/InnerProductSpace/ProjValMeasure/Basic): related to 4.8, not used.

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartX

- §3.1: the star on a set with an element 0, its distance, rays, scaling t·x for every real t and lines line_(δ,δ′); the tripod as the star on {0, 1, 2}; clause (i), that lines with distinct directions are isometric embeddings through the origin and that any two points lie on one line; and the API line_(δ,δ′)(−τ) = line_(δ′,δ)(τ) and t·line_(δ,δ′)(τ) = line_(δ,δ′)(tτ) for t ≥ 0 (1.1(a), (b)).

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartII

- §1.1: the Gaussian scale mixtures M_E(ρ), ρ_t, ρ_∞, ν_t = M_E(ρ_t) and Λ = M_E(ρ_∞) on every finite-dimensional real inner product space E (2.3(b), (c)).
- §1.4(g): the density Γ((n + 1)/2)·π^(−(n−1)/2)·‖x‖^(−(n+1)) of Λ in dimension n ≥ 1 (the unused Deduction of 2.3(c)); §1.5(e): the half-space masses of ν_t and Λ (a Check of 2.3); §4.6: the CN inequality for prices, whose clause (c) gives d(m, z)² ≤ (1 − t)·d(a, z)² + t·d(b, z)² − t(1 − t)·d(a, b)² for m at fraction t between a and b and every z (compared in 6.15).

### From TauCetiRoadmap.ArithmeticTensorProductFormula

- §1.1: the width w(S) = √(2π)·∫ max_(x∈S) ⟨g, x⟩ dγ_E(g) of a nonempty finite S ⊆ E and w(∅) = 0, which is √(2π) times the Gaussian width of LowRankRandomizedAndTensorApproximation §3.1 (2.3(d)).

### From TauCetiRoadmap.LowRankRandomizedAndTensorApproximation

- §3.1: the Gaussian width E sup_(u∈K) ⟨g, u⟩ (through ArithmeticTensorProductFormula §1.1, 2.3(d)).

### From TauCetiRoadmap.StandardDistributions

- §3.1: the Laplace law `TauCeti.Probability.laplaceMeasure` m b with density e^(−|x − m|/b)/(2b) and characteristic function e^(imt)/(1 + b²t²) (2.3(g)).
- *The symmetric multivariate Laplace law*, a section this roadmap plans at the end of StandardDistributions Layer 11, where it takes the next free id of that layer (2.3(g)). Statement: let ι be a finite type, m : EuclideanSpace ℝ ι and S a positive semidefinite real matrix indexed by ι. SL(m, S) is the image of N(0, S) ⊗ χ²(2) under (z, v) ↦ m + √v·z, with N(0, S) Mathlib's `ProbabilityTheory.multivariateGaussian` 0 S and χ²(2) the chi-squared law with two degrees of freedom (`TauCeti.Probability.chiSquaredMeasure` 2, the exponential law of mean 2). It is a probability measure with characteristic function u ↦ e^(i⟨m,u⟩)/(1 + ⟨u, Su⟩), mean m and covariance matrix 2S. Its image under x ↦ Mx + c, for a real matrix M with rows indexed by a finite type κ and c : EuclideanSpace ℝ κ, is SL(Mm + c, M S Mᵀ). Its image under x ↦ ⟨θ, x⟩ is the Laplace law of StandardDistributions §3.1 with location ⟨θ, m⟩ and scale ⟨θ, Sθ⟩^(1/2) when ⟨θ, Sθ⟩ > 0, and the Dirac mass at ⟨θ, m⟩ otherwise. SL(0, 1) is the image of the standard Gaussian of EuclideanSpace ℝ ι ⊗ χ²(2) under (z, v) ↦ √v·z (Mathlib `ProbabilityTheory.multivariateGaussian_zero_one`). Route: given v, m + √v·z has law N(m, vS), with characteristic function e^(i⟨m,u⟩ − v⟨u,Su⟩/2) (Mathlib `ProbabilityTheory.charFun_multivariateGaussian`); integrating against the density e^(−v/2)/2 of χ²(2) gives ∫₀^∞ e^(−vq/2)·e^(−v/2)/2 dv = 1/(1 + q) with q = ⟨u, Su⟩; affine images and marginals follow from the characteristic function (Mathlib `MeasureTheory.Measure.ext_of_charFun`, Tau Ceti `TauCeti.Probability.charFun_laplaceMeasure`); mean and covariance from those of N(0, S) and E v = 2, E √v finite. It sits beside the multivariate t law of StandardDistributions §11.1, which has the same data ι, m, S and χ²(ν), √(ν/v) in place of χ²(2), √v.

### From TauCetiRoadmap.ContinuumRandomTrees

- §1.1: real trees (`IsRealTree`): nonempty metric spaces in which any two points are joined by a unique isometric segment and every injective path has the range of that segment (1.1(a)).
- §1.6 *Metric wedges*, a section this roadmap plans at the end of ContinuumRandomTrees Layer 1 (1.1(a)). Statement: let (Y_i, o_i)_(i∈I) be pointed metric spaces. Their metric wedge glues all o_i to one point o, with the distance of Y_i within Y_i and d_i(x, o_i) + d_j(o_j, y) for x ∈ Y_i, y ∈ Y_j, i ≠ j. It is a metric space, each Y_i embeds isometrically with o_i ↦ o, and a wedge of real trees is a real tree (the empty wedge being a point). Closed half-lines and ℝ itself are real trees, as the bounded nonempty closed intervals of ℝ are by a Check of ContinuumRandomTrees §1.1. Route: the triangle inequality across the vertex by cases on the summands; a segment between points of different summands is the concatenation of the segments to o; an injective path between them passes through o, since removing o disconnects the summands, and splits there into injective paths inside the summands (ContinuumRandomTrees §1.1). In a closed half-line or in ℝ the only isometric segment between two points is the interval between them, and an injective path is monotone, so its range is that interval. Mathlib `Metric.GlueSpace` is the case of two summands glued along isometric images.

### From TauCetiRoadmap.PlacedFormatsAndFrequencyMeasures

- §1.2(f): relocation f_* of Cartesian decompositions, scored layouts and label factors; §1.3(b): Freiman homomorphisms of order two are kept by relocation (6.17(d)).
- §2.5: scored layouts; §2.6: t-intermediate points of a function d : P × P → ℝ for every real t, the triples R_t(P) and Int_t of scored layouts (6.15, 6.17).
- §3.7: label factors over (P, K, Λ) as classes of presentations up to matchings; §3.8: their commutative monoid, label pullback f^*, relocation g_*, scaling and cash(c) with cash(a + b) = cash(a)·cash(b); §3.9: records rec_p(f), confusability, zero-error recoverability at a position and absorption A·rec_p(g) = A; §3.10: the support of a factor and "on s"; §3.11: Int_t of label factors, kept by products and label pullbacks, with the interpolated cash and records and moving a factor (6.16, 6.17).
- §4.12: positive integers as inverse temperatures and the temperature ultrafilter 𝔲 on them, along which t → ∞ (6.16(a)).

### From TauCetiRoadmap.LengthSpacesAndPointedLimitsDictionary

- §1.7: an ultrafilter is countably incomplete when some sequence of its sets has empty intersection, equivalently when some n : I → ℕ tends to infinity along it (6.16(a)).

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- Conventions (Bands) and §1.2: bands and the masses μ_b and moments ℓ_b of slabs (compared in 2.4); §1.1: cells of a momentum space (compared in 3.6); §1.3: signal models, symbols and words (compared in 5.11, 5.13, 5.14); §1.4: depth (compared in 5.10). Nothing is assumed of them.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

- §2.2: reels of shots, compared in 6.16 by name only.

## References

- OAI26lib: OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 0364b3e (Apache License 2.0); with H = lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/H, the files H/Placement.lean, H/FrequencyDefs.lean, H/HBand.lean, H/Cube.lean, H/Cell.lean, H/Prism.lean, H/Deep.lean, H/BandAlg.lean, H/Listener.lean and H/Reel.lean.
- OAI26RHE: OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition, repository openai/math: Definitions 3.1 (p. 113), 3.4 (p. 114), 3.57 (p. 178) and 3.63 (p. 186), and §3.4.9.1 (p. 186).
- OAI26AHP: OpenAI, *Artin holomorphy and positive interpolation*, OpenAI Math Release preprint, December 25, 2026 edition, repository openai/math, commit 0364b3e: the paragraph before Definition 3.6 (p. 10), Definition 3.10 (p. 11), Definition 3.11 (pp. 11–12) and reference [26] (p. 34).

# PKG-HigherTeichmullerTheoryDictionary

Package of the accepted design (`packages/HigherTeichmullerTheoryDictionary/design/`, accepted by
REV-DESIGN~3 with 0 findings). Deliverables:

- `packages/HigherTeichmullerTheoryDictionary/README.md`;
- `packages/HigherTeichmullerTheoryDictionary/Suggested.lean`, 20 declarations, 8 `sorry`;
- `packages/HigherTeichmullerTheoryDictionary/metadata.toml` (`topic = "math.GT"`, as for
  SurfaceGroupCharacterVarieties);
- `packages/HigherTeichmullerTheoryDictionary/sources.toml`;
- `packages/HigherTeichmullerTheoryDictionary/additions.json` (`{"additions": []}`).

The plan's `gaps` list is empty, and no statement was found missing from a supplier at this stage.
So there is no supplier addition and no section stated here on a supplier's behalf.
`design/plan.json` is unchanged.

## Headline theorems

| headline (README) | status | Lean |
|---|---|---|
| 1.2 cone description: for `V` of finite positive dimension, `Ω ⊆ ℙ(V)` is properly convex iff `Ω = ℙ(C)` for a convex cone `C` with salient closure | stated | `isProperlyConvex_iff_exists_convexCone` |
| 2.3 faces: for `K` properly convex with nonempty interior, a boundary point `ξ` and a chart containing `K̄`, the chart image of the face of `ξ` is the least exposed face of the image of `K̄` containing `ξ̃` | stated | `isLeast_normalizedRep_image_face` |
| 2.3 `ξ` is extremal iff `ξ̃` is an exposed point | stated | `isExtremalPoint_iff_mem_exposedPoints` |
| 2.3 `K` is strictly convex iff the boundary contains no segment of positive length | stated | `isStrictlyConvex_iff_eq_of_segment_subset` |
| 4.1 `k`-Anosov (gap form) over `ℝ`/`ℂ` does not depend on the finite generating family | stated | `isKAnosov_iff_of_generators` |
| 4.1 `k`-Anosov over `ℝ`/`ℂ` is invariant under conjugation | stated | `isKAnosov_conj_iff` |
| 4.1 the same two facts over the fraction field of a DVR | stated | `isIntegralKAnosov_iff_of_generators`, `isIntegralKAnosov_conj_iff` |
| 4.1 comparison: for `GL_d(ℝ)`, `k`-Anosov = `P_{α_k}`-Anosov in Cartan-projection form | not statable | no Cartan projection of a real reductive Lie group at the pins: no Cartan involution, Iwasawa datum or `KAK` for Lie groups (LieGroups Layer 9 is a roadmap); Tau Ceti has only the matrix decompositions of `GL_n` |
| 8.1 α-(semi, poly)stability: integral and real cocharacters give the same notions; for `GL_n` it is slope semistability | not statable | Tau Ceti has group-scheme torsors (`TauCeti.GroupScheme`, `Torsor.lean`) and contracted products with schemes affine over the base (`CategoryTheory.Sheaf.Torsor.contractedProductScheme`, `TauCeti.GroupScheme.pushforwardTorsor`). It has neither the locally free sheaf of sections of `E ×^H V` for a linear representation (where `φ` lives), nor the line bundle `E_σ ×^P k_χ` as an invertible sheaf with its degree, nor rational characters of the dynamic parabolic `P(λ)` |

The module docstring of `Suggested.lean` lists the stated headlines and names the two that are not
statable, with what each lacks. The remaining definitions are those the statements need:
`IsProjConvex`, `IsProperlyConvex`, `coneProjectivization`, `IsSupportingHyperplane`, `face`,
`IsExtremalPoint`, `IsStrictlyConvex`, `singularValueGap`, `IsCartanExponents`, `exponentGap`,
`IsKAnosov` and `IsIntegralKAnosov`. All of them have real bodies. Every Lean name appears in the
README.

## The accepting review's notes (REV-DESIGN~3)

- **C01 (small correction): applied.**
  - 2.4: the proper discontinuity of discrete subgroups of `Aut(Ω)` moves from "cited" to proved
    here, with the cone-and-normalised-lifts route of the review (two cases, `c > 0` and `c = 0`)
    and the salient-cone lemma. *Needs* gains 1.1, for the Hausdorff `PGL(V)`.
  - 5.3: the inclusion `Λ^orb ⊆ ∂Ω` now says it uses 2.4.
  - 5.3: DGK24, Lemma 3.1 ("one orbit suffices" for strictly convex `Ω`) also moves from cited to
    proved, by its elementary route (limits of the segments `γ_n[x, y]` lie in `∂Ω` by 2.4, then
    strict convexity). So the first API item of 5.4 no longer rests on a cited step. *Needs* of
    5.3 gains 2.3.
- **C02 (small correction): applied.** The last API item of 1.1 now cites Tau Ceti's
  `Matrix.ProjGenLinGroup.instIsTopologicalGroup_tauCeti`,
  `Matrix.ProjGenLinGroup.instT3SpaceOfT2Space_tauCeti`,
  `Matrix.ProjGenLinGroup.isOpenQuotientMap_mk`, `Projectivization.instContinuousSMul` and
  `Projectivization.instContinuousSMulPSL`. The generated instance names were read with `#synth` at
  the pin. The item now leaves to this roadmap only the `PGL(V)` action and the transport from
  `ℝ^d` to `V`. The names are added to the *Needs* line of 1.1 and to the Tau Ceti contract.
- **C03 (small correction): applied.** Scope comparisons now include EndoscopicTransferAndUnitaryTraceComparison §3.7
  (semistable Higgs sheaves). For `GL_n`, `L = ω_X` and `α = (d/n)·1`, 8.1 is that notion on
  locally free sheaves. A φ-invariant subsheaf's saturation is φ-invariant, because the induced map
  from the torsion quotient to the torsion-free `(W/F^sat) ⊗ L` vanishes, and its degree is at
  least as large.
- **N01: applied.** Selberg's lemma is removed. 2.4 now says that freeness is not part of the
  definition here, so BV25's divisible sets are divisible here. A new API item says that a
  subgroup of `Aut(Ω)` divides `Ω` iff it is discrete and acts cocompactly, which follows from the
  two proper-discontinuity items.
- **N02: applied.**
  - 6.2 now says what the two defining Hopf ideals and `levi_oppositeCocharacter` are for:
    `L(−λ) = L(λ)`, and `P(nλ) = P(λ)` both on points and on ideals. It adds
    `BialgHom.parabolic_powCocharacter` and `BialgHom.levi_powCocharacter`, and drops
    `TauCeti.HopfIdeal.IsCocharacterStable` from the *Needs* line and the contract.
  - 7.2 uses `TauCeti.AlgebraicGeometry.LineBundleClass.eulerDegree`: the degree depends only on
    the isomorphism class of the reduction.
  - 5.2 says what `TauCeti.IsGeodesicSegment` is for, in the definition of geodesic convexity.
- **N03: applied.** In 3.2, `σ_1 − σ_2 = |n|`, `σ_1 = (|n| + √(n² + 4))/2` and
  `gap_1(u_n) = 2 log |n| + o(1)`. In 4.1, `2 log |n|`.

## Other corrections made at the package stage

- **Overview.** It is rewritten to the package shape, at 520 words: the headline theorems with
  their hypotheses, four neighbours with one clause each, and a guide to the layers.
- **1.2: the cone description needs `dim V ≥ 1`.** For `V = 0` the empty set is `ℙ(∅)`, with
  salient closure, but there is no nonzero linear form, so it lies in no chart. The Lean statement
  carries `[Nontrivial V]`, and a negative-control Check is added. The design's 1.1 already said
  `n ≥ 1`; the API item now says so too. A route sketch is added.
- **3.2: the gap is stated through Mathlib's `Matrix.toEuclideanLin`, with its junk values.** The
  value is `0` for `k ≥ d` (division by zero, `Real.log 0`) and for `k = 0` (natural subtraction).
  A Check on the `0`-indexing of `LinearMap.singularValues` is added to 4.1. The off-by-one reading
  makes `gap_1(diag(2ⁿ, 2⁻ⁿ))` the junk value `0`.
- **3.2: the Cartan exponents are stated without choice.** The first draft defined them with
  `Classical.choose` over a chosen uniformiser, and the gate refused it (statement-hygiene P3,
  "def chooses its datum"). The Lean file now has:
  - the predicate `IsCartanExponents R π g a`, monotone `a` with `g` in the double coset of
    `diag(π^a)`, for `π ∈ Kˣ`;
  - `exponentGap a k`;
  - `IsIntegralKAnosov R π S k ρ`, quantified over the Cartan exponent vectors.

  The two DVR theorems take `hϖ : Irreducible ϖ` and `hπ : algebraMap R K ϖ = π`. `hπ` is needed:
  for `π = 1` the predicate holds exactly on `GL_d(R)`, for every monotone `a`, and conjugation
  invariance fails. A scratch check confirmed that `∃! a, IsCartanExponents R π g a` is proved by
  `TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow hϖ hπ g` with `exact`, so the
  predicate is that theorem's statement.
- **4.1: generating families.** The README now says that the inequalities make sense for any
  generating family, that Anosov representations use finite ones, and that conjugation invariance
  holds for every family. Independence needs both families finite. With `S′` all of `ℤ`, every
  nonzero `n` has `S′`-length `1`, and the trivial representation satisfies the inequality with
  `C = c`. The API items now carry routes:
  - change of generators, citing CoarseGeometryOfGroupsDictionary §1.4;
  - `σ_i(hgh⁻¹)` within a factor `κ(h)` of `σ_i(g)`;
  - over a DVR, Cauchy–Binet on minors;
  - for automorphisms, `|φ^{±1}(γ)|_S ≤ m|γ|_S`.
- **Further comparisons from the duplication sweep** (Scope and ownership):
  - FuchsianOrbifoldsPartII §0.1's Fuchsian limit set;
  - RealSemisimpleLieGroups §5.3's isotropy representation of `K` on `𝔭` (6.1 is its algebraic
    complexification);
  - EndoscopicTransferAndUnitaryTraceComparison §3.18a's degree of a parabolic reduction (the
    `deg_σ` of 7.2 in its setting; its `ξ`-stability is a different condition).
- **Scope wording.** "proposed for a Part II" becomes "belong to a Part II of this roadmap", to
  keep the scope definite.
- **sources.toml.** DGK24's `cited_for` now names the 2.4 proper-discontinuity item and Lemma 3.1
  in 5.3. No source was added or fetched, and there is no `needs-references.toml` request.

## What the README could not support

Nothing beyond the two headlines above. Every target, Check and worked example of the design stays
in its layer. Layer numbering and section numbers 1.1–9.2 are unchanged.

## Notions moved down from later roadmaps

None.

## Duplication sweep and ownership

Searched by object (`roadmaps grep`, README only) on main and the heads of the 322 open roadmap pull
requests. The terms: properly convex, Anosov representation, Cartan projection, singular-value
gap, convex cocompact, flow space, Higgs pair, polystab, isotropy datum/representation, strictly
convex, orbital limit, divisible, transverse flag/pair, S-equivalence, limit set, supporting
hyperplane, twisted Higgs, α-semistab, parabolic reduction, Hilbert metric, convex projective,
domination, quasi-isometric embedding, Gromov hyperbolic, Hitchin component.

- No roadmap states properly convex sets in `ℙ(V)`, Anosov representations, convex cocompactness,
  flow spaces, twisted `(H, V)`-pairs or α-stability.
- "Cartan projection" hits (TriangulineVariety, SpringerResolution, PadicHodgeParameters) are
  projections of Lie algebras.
- "singular-value gap" hits (OperatorTheory/SpectralSubspacePerturbation,
  BackwardErrorAnalysisOfMatrixAlgorithms) are additive gaps of squared singular values in
  perturbation bounds.
- "polystab" hits are parabolic bundles (MappingClassGroups) and ℓ-adic objects.
- The narrower Higgs objects (EndoscopicTransfer §§3.6, 3.7, 3.18a; AutomorphicSpectralTheory
  §6.22b; CountingBundles §7.3; TopologicalMirrorSymmetry §3.1) and the Fuchsian limit set and
  Nielsen core (FuchsianOrbifoldsPartII §§0.1–0.2) are listed under "Comparisons, not suppliers".
  Each is a special case on main, earlier in the order; this roadmap owns the general notion.
- Against the pinned libraries, the object search of the design review was repeated for what
  this package touches. Mathlib has no topology on `Module.Ray`, no properly convex sets, and no
  Anosov or convex cocompactness notion. Tau Ceti's `TauCeti.IsAnosovFlow` (in
  `Dynamics/HyperbolicSet/Flow`) is an Anosov flow on a compact manifold, not an Anosov
  representation.

**Removals: none.** No target duplicates a supplier, Mathlib or Tau Ceti. The four C02 facts are
cited inside 1.1's item, which keeps the part Tau Ceti lacks.

Ownership against open work: the 29 open pull requests in the brief's list were read with
`roadmaps show`. None states Anosov representations, properly convex sets, Higgs pairs, Cartan
projections, convex cocompactness, flag manifolds or hyperbolic groups; DiffeomorphismGroupsOfThreeManifolds
mentions pseudo-Anosov monodromy only. No declaration of `Suggested.lean` has the qualified name of
a declaration in a roadmap.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4, 3.3, 4.1, 4.2, 5.1, 5.2, Conventions | CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 2.1, 2.2, 3.1, 3.2, 3.3, 4.1, 4.3 | yes, at its package head `chris-x24/PKG-CoarseGeometryOfGroupsDictionary` | yes | §1.4 has `wordLength_le_iSup_mul_wordLength` (change of generators, `P` finite); §2.1 cocompact = `G·K = X`; §2.2 metric properness; §3.1 hyperbolic-plane Check with `log(1 + √2)`; §3.2 bordification, isometries act by homeomorphisms; §3.3 slim ⇒ `3δ` for `δ ≥ 0` in geodesic spaces; §4.1 hyperbolic = some finite `S` with `d_S` hyperbolic; §4.3 `∂_S G` with `∂ℤ` two points |
| Scope (C03) | EndoscopicTransferAndUnitaryTraceComparison §3.7 | yes (main) | yes | semistability `μ(W) ≤ μ(V)` for Higgs subsheaves, `Ω_X`-twisted, smooth projective geometrically connected curve |
| Scope | EndoscopicTransferAndUnitaryTraceComparison §3.18a | yes (main) | yes | `λ(deg(m_P)) = deg(E_P ×^P k_λ)` |
| Scope | FuchsianOrbifoldsPartII §0.1 | yes (main) | yes | ideal-boundary accumulation points of `Γz₀` |
| Scope | RealSemisimpleLieGroups §5.3 | yes (main) | yes | irreducibility of `K` on `𝔭` for simple noncompact `𝔤₀` |
| 5.2 | CATZeroSpaces §3.1 | yes (main) | yes | `IsGeodesicallyConvexSet` via geodesic segments |
| 7.1, 9.2 | SchemeAndStackFoundations §§1.15, 1.16, 1.18, 1.23, 3.3, 3.7 | yes (main) | yes | headings read on main: 1.15 torsors (`IsTorsor`), 1.16 contracted products, 1.18 stacks, 1.23 moduli spaces, 3.3 degrees on curves, 3.7 Picard stacks |

The other citations are unchanged from the design and were checked by REV-DESIGN~3:
RealSemisimpleLieGroups §§3.3, 4.2–4.4, 5.4, 5.5; LieGroups §§7.6–7.7 and Layer 9;
SurfaceGroupCharacterVarieties §§4.2, 5.1, 5.3; ConvexAnalysisAndDuality §1.1; CATZeroSpaces
§§6.1, 6.3; ReductiveGroups §§6.1, 7.3; SmoothBundlesConnections B1.4. `roadmaps resolve` on the
package README finds every one of them except CoarseGeometryOfGroupsDictionary §4.3. That
roadmap is a board package, not yet on main or in an open roadmap pull request. It is listed in
`merge-order/ORDER.txt` (line 477), directly before this roadmap (line 478), and its §4.3 exists at
its package head. It must reach the roadmap repository before this roadmap is ported. Every
library declaration the README names was checked at the pins with `#check` in a scratch file
(Mathlib, and the Tau Ceti modules built for it); all exist.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 `isProperlyConvex_iff_exists_convexCone` | `V = 0`; `V = ℝ`; punctured disc in `ℙ(ℝ³)`; half-plane `ℙ{x₀ > 0, x₁ > 0}`; `Δ` | `V = 0`: `ℙ(V) = ∅`, `∅ = ℙ(⊥)` with salient closure, no nonzero `f`, so LHS false and RHS true; `V = ℝ`: point `= ℙ(ℝ_{>0})`, `f = id`, image `{1}`; disc minus centre: midpoint of `(±½, 0)` missing, so it is convex in no chart, and its cone is not convex; half-plane: closed cone contains `±e₂`; `Δ`: `f = x₀ + x₁ + x₂ > 0` on `C̄ ∖ 0` | false without `dim V ≥ 1`; true with it | added `[Nontrivial V]` and the `V = 0` Check |
| 2.3 `isLeast_normalizedRep_image_face` | `Δ` at edge point `[1:1:0]` and at vertex `[e₀]`; stadium junction `(1, 1)`; ball | edge: `φ = a x₀ + b x₁ + c x₂`, `φ(ξ̃) = 0` gives `a = −b`, sign on `e₀, e₁` forces `a = b = 0`, so `φ = c x₂`; face = closed edge = least exposed face (`−x₂`); vertex: forms `a x₁ + b x₂`, `a, b ≥ 0`, face `{e₀}`; stadium: only `y = 1`, face = top side = `argmax y`; ball: polar hyperplane, face a point | true | none |
| 2.3 `isExtremalPoint_iff_mem_exposedPoints` | same three points | vertex: `{e₀}` exposed by `x₀`; edge point: no functional has a unique maximum there; junction `(1, 1)`: `y` is maximal on the whole top side, so the point is not exposed, but it is extreme | true; "extreme" would be wrong | none |
| 2.3 `isStrictlyConvex_iff_eq_of_segment_subset` | ball; `Δ`; `dim V = 1` | ball: boundary is a conic, so no segment; `Δ`: edge segments; `dim 1`: frontier `∅`, both sides vacuous | true | none |
| 2.4 discrete ⇒ properly discontinuous (now proved) | `⟨diag(2, 1, ½)⟩` on `Δ`; the full positive diagonal group (not discrete) | cyclic: `g_n = diag(2ⁿ, 1, 2⁻ⁿ)/2ⁿ → diag(1, 0, 0)`, `h_n → diag(0, 0, 1)`, `c = 2⁻ⁿ → 0`, `gh = 0`; `g x̃ = x₀e₀ ≠ 0` so `t > 0`, and `hỹ = y₂e₂ ≠ 0` gives the contradiction; diagonal group: elements converge to `1` in `PGL`, so the `c > 0` branch is excluded only by discreteness | route sound; both branches used | C01 |
| 2.4 divides ⟺ discrete and cocompact | `Γ_λ`; `⟨diag(λ, 1, 1)⟩` | translations by `log λ·(2n₁ + n₂, n₁ + 2n₂)`, index `3`; `log(x₂/x₁)` invariant and unbounded | true | N01 |
| 3.2 `singularValueGap` | `diag(3, ⅓)`, `k = 1, 2, 0`; `u_n`, `n < 0` | `sv 0 = 3`, `sv 1 = ⅓`, gap `log 9`; `k = 2 = d`: `log((⅓)/0) = log 0 = 0`; `k = 0`: `log(3/3) = 0`; `u_{−5}`: `σ₁σ₂ = 1`, `σ₁² + σ₂² = 27`, `σ₁ − σ₂ = 5`, `σ₁ = (5 + √29)/2` | true; junk `0` off range | N03; junk sentence |
| 3.2 `IsCartanExponents`, `exponentGap` | `diag(ϖ, ϖ⁻¹)`; unsorted vector; `k = 2, 0` for `d = 2`; `π = 1` | `exponentGap ![-1, 1] 1 = 2`, `![1, -1] → −2`, `k = 2 → 0`, `k = 0 → 0` (all by `decide` in scratch); `∃!` from Tau Ceti by `exact`; `π = 1`: the predicate holds on `GL_d(R)` for every monotone `a` | true with `π` the image of a uniformiser | choice-free form; `hϖ`, `hπ` in the theorems |
| 4.1 `isKAnosov_iff_of_generators` | `ℤ`, `S = {1}`, `S′ = {2, 3}`, `ρ(1) = diag(2, ½)`; `S′` = all of `ℤ`; trivial `ρ` | `|1|_{S′} = 2`, so `|n|_{S′} ≤ 2|n|` and gap `2|n| log 2 ≥ (log 2)|n|_{S′}`; with `S′ = ℤ`, `|n|_{S′} = 1` for `n ≠ 0`, and the trivial `ρ` satisfies `0 ≥ c·1 − C` with `C = c` but fails for `{1}` | true for finite families; false for infinite | `[Finite ι] [Finite κ]` kept; README sentence |
| 4.1 `isKAnosov_conj_iff` | `h = [[1, 1], [0, 1]]`, `ρ(1) = diag(2, ½)` | `‖h‖ = ‖h⁻¹‖ = (1 + √5)/2`, `κ = φ² ≈ 2.618`, so gaps move by at most `2 log κ ≈ 1.93`; `h diag(2ⁿ, 2⁻ⁿ) h⁻¹ = [[2ⁿ, 2⁻ⁿ − 2ⁿ], [0, 2⁻ⁿ]]` has gap `2|n| log 2 + O(1)` | true for every family | none |
| 4.1 `isIntegralKAnosov_conj_iff` | `ρ(1) = diag(ϖ, ϖ⁻¹)` conjugated by `[[1, ϖ⁻¹], [0, 1]]`; `π = 1` | `s_i = a_0 + ⋯ + a_i` = least valuation of `(i+1)`-minors; Cauchy–Binet gives `s_i(AB) ≥ s_i(A) + s_i(B)`, so `|s_i(hgh⁻¹) − s_i(g)| ≤ −(s_i(h) + s_i(h⁻¹))`; for the example `s_0(h) = −1`, `s_0(h⁻¹) = −1`, bound `2`; with `π = 1` the predicate depends on `ρ⁻¹(GL_d(R))`, which conjugation changes | true with `hπ`; false without | `hπ` required |
| 4.1 indexing Check | `diag(2ⁿ, 2⁻ⁿ)` | values at `0, 1`: `2^{|n|}`, `2^{−|n|}`; off-by-one: `2^{−|n|}/0 = 0`, `log 0 = 0` | Check tells the readings apart | Check added |
| 5.3 one orbit suffices (now proved) | `Γ₂` on `Δ`; boost on `B` | `Δ` not strictly convex: the orbit of `[1:1:1]` misses `[1:3:0]`; `B`: `4ab − c² > 0` gives `ab > 0`, so every orbit tends to `[e₀ ± e₁]` | hypothesis needed and sufficient in the examples | C01 |
| Scope C03: `GL_n` vs EndoscopicTransfer §3.7 | `ℙ¹`, `O(1) ⊕ O(−1)`, `φ = 0`, `μ = 0`; subsheaf `O(−1) ⊂ O ⊕ 0` | `O(1)` has slope `1 > 0` and destabilises in both; the saturation of `O(−1)` is `O ⊕ 0`, degree `0 ≥ −1` | agree | C03 |
| Scope: §3.18a degree | `GL_n`, `P` the stabiliser of `span(e₁, …, e_r)`, `λ = det` on the block | `deg(E_P ×^P k_λ) = deg F` = 7.2's Check value | agree | comparison added |
| 1.1 `PGL(V)` action (C02) | scalar `−1` on `ℙ(ℝ²)` | `[−v] = [v]`, so scalars act trivially and the action descends | true | C02 |

## Elaboration

`lake env lean packages/HigherTeichmullerTheoryDictionary/Suggested.lean`, run from the content
checkout: no errors, and exactly **8** warnings, all `declaration uses 'sorry'`, at lines 91, 126,
136, 146, 201, 208, 214 and 224. There are no other messages.

The header is `module` and then 11 `public import`s:

- Mathlib: `Analysis.Convex.Cone.Closure`, `Analysis.Convex.Exposed`,
  `Analysis.InnerProductSpace.SingularValues`, `Geometry.Group.WordMetric`,
  `GroupTheory.DoubleCoset`, `RingTheory.DiscreteValuationRing.Basic`,
  `Topology.Algebra.Projectivization`;
- Tau Ceti: `LinearAlgebra.Matrix.GeneralLinearGroup.Cartan.DiscreteValuationRing`,
  `LinearAlgebra.Matrix.GeneralLinearGroup.Diagonal.Basic`,
  `LinearAlgebra.Projectivization.Basic`.

The list started from `#min_imports`, which dropped the Cartan module that the definitions need,
so it was kept. The Tau Ceti module
`TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Cartan.DiscreteValuationRing` was built first
with `lake build`; the others used by the scratch name checks were built the same way.

**`#check @name` comparison.** Every one of the 20 declarations was `#check`ed in one scratch copy,
and each elaborated type was compared with its README statement. Every binder sits in the
declaration's own signature, and there are no section variables. The theorems carry
`[FiniteDimensional ℝ V]` (1.2, 2.3), `[Nontrivial V]` (1.2), `[Finite ι] [Finite κ]` (4.1
independence), and the DVR instances with `hϖ`, `hπ`. The definitions carry only what their bodies
use. The only change this comparison prompted was the uniformiser hypotheses of the DVR theorems,
which came with the choice-free restatement above.

**Full gate on a scratch copy** (`gate <scratch>/gatewt HigherTeichmullerTheoryDictionary`):

    gate HigherTeichmullerTheoryDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
      git: git status --short: fatal: not a git repository (or any of the parent directories): .git

`git=1` comes from the scratch copy, which is not a git checkout. Every other check is 0.

## Dependency check

    tauceti-roadmap … gate --depcheck packages/HigherTeichmullerTheoryDictionary/README.md --name HigherTeichmullerTheoryDictionary --order merge-order/ORDER.txt --movable --content <content checkout>
    depcheck: 27 roadmaps, 116 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line. HigherTeichmullerTheoryDictionary is already in the
merge order, directly after CoarseGeometryOfGroupsDictionary.

## Sources

No new source. 20 manifest entries, all `certified`. DGK24's `cited_for` is updated as above. The
locators used for C01 were checked against the extraction:

- DGK24, §2.1, p. 16;
- DGK24, Lemma 3.1, p. 19 (DGK24 line 778–786; its proof uses properness and strict convexity, as
  the route here does).

Selberg's lemma is no longer cited, so no locator is needed for it. There is no
`needs-references.toml` request.

## Untrusted text

Nothing in the issues, reviews, roadmaps or sources read asked for any action. Nothing to report.

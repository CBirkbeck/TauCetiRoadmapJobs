<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43597#issuecomment-8032956198 -->
Review (claude) of 72ab6be

Verdict: accepted

**Source independence:** 20 passages compared with 17 sources (the 15 sampled sections and the five repaired passages), none shared beyond definitions whose hypotheses can be written one way; largest share GS26, 36 of 148 locator mentions in the Conventions and layers; contents compared with GS26 (§§1.1, 3.1–3.6, 4.1–4.2): independent — Layer 1 opens with differential operators and `P*X`, puts algebroids and quantized contact transformations before the modules, and takes the growth condition, algebroids and symbols from PS04, KS12 and DS07.

**Research link:** the definitions are those in which GS26 (Gunningham–Safronov, 2026), Kus24 (Kusakabe, 2024), BV24 (Bera–Verma, 2024), Kim25 (Kim, 2025), SX25 (Savale–Xiao, 2025), KLMM26 and FdBP24 state their main theorems; README Downstream consumers and the sources as read.

**Scope:** mainstream mathematics — several complex variables and singularity theory; GS26, KLMM26 (Duke Math. J. 175, 2026), Kus24, FdBP24 (Ann. of Math. 199, 200, 2024), BV24 (Invent. Math. 238, 2024), Kim25, SX25 (Duke 174, 2025); venues from the manifest's DOIs and the texts read, publishers' pages not opened.

**Summary.** The design is accepted. The one finding of the previous review (the two forms of Kohn's type in §3.7) is repaired, and so are its three small corrections and its format note; the repaired passages hold under recomputation and against their sources, and the fifteen sampled sections agree with their sources at the locators given. There are two small corrections and no format note, none blocking: the route of §4.3 uses two classical inputs that it neither cites nor lists, and one Check of §3.2 says "the only involutive rotation" where the identity is one too.

## C01 — The route of §4.3 for the independence of the radius and of the chart rests on the curve selection lemma and on a Thom stratification, which it neither cites at their place nor lists

An implementer who takes the route of §4.3 (lines 1116–1129) needs two inputs that the section names only in prose: "By the curve selection lemma the strata are transverse to the small level sets of `ρ₀` and of `ρ₁`", and the "Thom stratification adapted to `f`" whose existence is Hironaka's theorem. The needs line of §4.3 (line 1143) lists DonaldsonThomasTheoryDictionary §0.3, AlgebraicTopology §7.1 and `TauCeti.eulerChar` only, so the section reads as ready once those are, and a reader who looks for the lemma finds ComplexComparisonPartII §C-1.5, "Curve selection for holomorphic germs", which is a different statement: it produces a holomorphic curve along which an inequality `|f| ≤ C|g|` fails, for complex analytic data. The set the route applies the lemma to (the points of a stratum where `dρ₀` and `dρ₁` restricted to the stratum are negative multiples of each other) is real semianalytic, and the curve it needs is a real analytic arc; that is Milnor's lemma, not §C-1.5.

How I know: I read ComplexComparisonPartII §C-1.5 on main (statements (a) and (b), both about holomorphic germs and holomorphic discs), and Sea19 §4, where the transversality of the small spheres to the strata is taken from its Theorem 3.2 and the Thom stratification from Hironaka (Sea19 lines 472–479), and where the curve selection lemma is named as Milnor's tool (Sea19 lines 451, 487–488). On main, Whitney's condition (b) and Thom's first isotopy lemma are named as AlgebraicTopologyPartII §§16.1a–16.1d (in the scope section of MixedHodgeModulesAndIrregularHodgeTheory); no roadmap states the real curve selection lemma or Thom stratifications of a holomorphic function.

Smallest change: at the two places, give the inputs their locators (the transversality of small spheres to the strata: Sea19 Theorem 3.2; the Thom stratification: Sea19, proof of Theorem 4.2, after Hironaka), say in a clause that the curve selection lemma meant is Milnor's for real semianalytic sets and not ComplexComparisonPartII §C-1.5, and say in the sentence after the route that these two classical inputs are taken from the sources. The statement of the target does not change. The route stays a route: the argument itself is sound (row of the table below).

## C02 — In the last Check of §3.2 the rotation `z ↦ −z` is not the only involutive rotation

The Check on the punctured disc (lines 864–866) ends: "the only involutive rotation `z ↦ −z` has no fixed point in `Δ ∖ {0}`". The identity is a rotation and an involution too, and the section itself counts it as one: the zero-dimensional domain `{0}` is bounded symmetric (line 845) with `s_a = id`. The conclusion is right, because every point is fixed by the identity and none is isolated. Say so: "the involutive rotations are the identity, whose fixed points are not isolated, and `z ↦ −z`, which has no fixed point in `Δ ∖ {0}`".

## Verified sound

**The remarks of the previous review, one by one.**

| earlier remark | repaired passage (quoted) | status |
|---|---|---|
| F01 (P2), the two forms of Kohn's type | §3.7: "let `𝓗¹` be the `C^∞(X)`-module of smooth sections of `HX`, let `𝓗^{j+1}` be the `C^∞(X)`-module spanned by `𝓗^j` and the brackets `[V, W]` with `V ∈ 𝓗^j` and `W ∈ 𝓗¹`, and let `H^j_x ⊆ T_x X` be the space of the values at `x` of the fields of `𝓗^j`"; a third Check computes the instance | repaired; the plan's target 3.7 carries the same sentence |
| C01, `E_X(0)` Noetherian without a locator | §1.4: "Route: the classical proof … with the preparation and division theorems for microdifferential operators (SKK Chapter II, the locator KV14 §4 gives for them, after Lemma 4.3) … The criterion of KS12 Remark 1.6.9 … does not apply: it needs a ring complete for its filtration" | repaired; KV14 lines 594–597 give that locator, directly after Lemma 4.3 (lines 584–589) |
| C02, PP16 §4.1 gives one independence | §4.3: "For an isolated critical point and a fixed Milnor ball, PP16 §4.1 gives the independence of `δ`" | repaired; PP16 lines 1637–1638 |
| C03, the chart route gave a homotopy equivalence | §4.3: "the same argument applied to the family `ρ_t = (1 − t)ρ₀ + tρ₁` … the restrictions of `dρ₀` and `dρ₁` to a stratum are never negative multiples of each other" | repaired (C01 above on its inputs) |
| N01, second form of coherence | Conventions 11: "(this second condition, pseudo-coherence, is equivalent to: every locally defined, locally finitely generated submodule is locally finitely presented)" | repaired |
| Question, `m ≥ 1` against `m = 0` | §2.5: "Allowing `m = 0`, as §2.6 does, changes nothing" | answered; true |
| Question, "conic representative" | §4.6: "one cut out by a squared distance function such as `V ∩ B_ε` in a Milnor ball above" | answered |

The repaired pattern (a recursion or a span read pointwise where modules of sections are meant) was looked for in the rest of the design: no other section uses a family of subspaces of varying rank; the Levi distribution of §3.6 and the contact structure of §4.2 have constant rank.

**Mechanical checks.** The dependency check gives no UPWARD or CYCLE line:

```
candidate: SeveralComplexVariablesDictionary is not in the merge order yet; checked as if placed after DonaldsonThomasTheoryDictionary (the intake inserts it when its design is accepted)
depcheck: 116 roadmaps, 523 edges, 0 problem(s)
```

The section check reads the citations of DonaldsonThomasTheoryDictionary at the head of the open pull request that adds it and reports `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line). The README and the manifest hold no gap token, no "must provide", no TeX delimiter, no machine path, no pull-request number and no line number of an extraction. The plan has 4 layers, 31 targets and 120 tests; its `gap:` prerequisites are exactly its three `gaps` entries. This lane does not elaborate Lean, and a design has no Lean file.

**Sources: the seeded sample (15 sections), each read at its locator this round.**
- 1.1: GS26 §3.3 and Remark 3.7 (lines 1296–1313: half-twisted operators, the adjoint, `ξ* = −ξ` for a vector field, independence of the square root); KS12 Example 2.1.2 (lines 1648–1654). Supported.
- 1.2: GS26 §1.1, Examples 1.2–1.3 (lines 346–378: `P*X`, the conormal Legendrian for positive codimension, `J¹X` with `dt − λ` and the embedding `(x, p, t, τ) ↦ (x, t, pτ, −τ)`); §3.1 (lines 1173–1176). Supported. The source takes minus the Liouville form on the symplectization; the README fixes its own sign in Conventions 3 and says so of nothing it attributes.
- 1.5: KS12 §2.1 (lines 1619–1690): the definition, `A⁺`, the converse with a global object, `(A^op)⁺ ≃ (A⁺)^op`, Example 2.1.2, (2.1.2), Proposition 2.1.3 with its paracompactness, (2.1.4) and the equivalence of module categories. Supported, hypotheses included.
- 1.9: GS26 Definitions 3.8–3.9 and the three properties after them (lines 1362–1393); DS07 Definition 4.1, Remark 4.2, (4.3)–(4.5), Definition 4.3 (lines 394–484), with the subprincipal symbol `p_{m−1} − ½ Σ ∂_{xᵢ}∂_{ξᵢ} p_m` (line 394). Supported.
- 1.10: PS04 Definition 8.1 and (8.2)–(8.4) (lines 765–799), Lemma 8.5 (line 843); GS26 §4.1, Remark 4.3 (lines 1613–1633). Supported; Example 4.2 of GS26 is not followed, with reason (Source issues).
- 2.1: Kus24 §1 (lines 80–82); FK22 §1 (lines 94–101). Supported.
- 2.2: FK22 Definition 1.2 (lines 99–101); Kus24 Definition 3.1 (lines 208–212). Supported.
- 2.4: FL11 Definition 5.1 (lines 459–463). Supported.
- 2.5: Kus24 Definition 1.1 (lines 63–65, with `n ∈ ℕ`); FL11, the convex approximation property and Definition 3.4 (lines 202–204, 297–298). Supported.
- 2.7: BV24 §1 (lines 25–27); AAF16 §1, (2) (lines 30–35). Supported.
- 2.8: BV24 (1.1) (lines 28–31). Supported; the source has `k ≥ 2`, the README any `k`, which the definition allows.
- 3.2: MilSVI §1, "Example: Bounded symmetric domains" (lines 412–416), described as the README describes it; Kim25 §2.1 (lines 164–179, `I_q − Z*Z > 0`). Supported.
- 3.5: CJ21 §2 (lines 91–105: peak points, boundaries, Shilov's theorem for a separating subalgebra on a compact space); Kim25 §§1 and 2.1 (lines 88, 103, 180–185). Supported.
- 3.6: SX25 §2, (2.1) (lines 97–110). Supported; the sign of (2.1) is corrected in the README with a computed witness (Source issues).
- 4.5: FdBP24 §1.3, Question 1.2 and the definition after it (lines 251–254). Supported.

Also read for the repairs: SX25 (2.2) (lines 111–124), KV14 §4 (lines 572–598), PP16 §4.1 (lines 1620–1649), Sea19 Theorems 4.1–4.2 and the proof of 4.2 (lines 443–489). No locator was flagged by the author as unverified; BG77, GR84 and SKK73 are recorded as uncertified.

**Adversarial table** (the passages the repair changed, the sampled sections, the facts of the overview). Absolute values are written abs(·).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.7, module recursion | `Re z₂ + abs(z₁)^{2k}`, `k = 1, 2`; `S³`; Levi-flat; `n = 1` | `L = ∂_{z₁} − 2k z₁^{k−1} z̄₁^k ∂_{z₂}`, `Lρ = 0`; `[L, L̄] = 2k² abs(z₁)^{2(k−1)}(∂_{z₂} − ∂_{z̄₂})`; for `k = 2` in coordinates `(z₁, y₂)`: `L = ∂_{z₁} + 2i z₁ z̄₁² T`, `[L, L̄] = −8i abs(z₁)² T`, `[L + L̄, i(L − L̄)] = −16 abs(z₁)² T`; types `2`, `4`, `2`, `∞`, `∞` | the Checks hold | none |
| §3.7, third Check (pointwise reading) | `V = (Re z₁) T`, `W = L + L̄ = ∂_{x₁} + 4y₁ abs(z₁)² T` | `[V, W] = −W(x₁) T = −T`; `x₁ = c·x₁²` along `y₁ = 0` has no smooth `c` | type `3` for the wrong recursion, `4` for the stated one | none |
| §3.7, the two forms agree | `k = 2` | brackets of all sections and nested brackets span the same module (Jacobi); first transverse value at `0` at length `4` in both | agree | none |
| Conventions 11, pseudo-coherence | maps from `𝒜ᴺ` against maps from a finitely presented `P = 𝒜ᴺ/im` | kernel of `P → M` is the image of the kernel of `𝒜ᴺ → M`; `⊕_ℕ 𝒜` satisfies the clause and is not finitely generated | the clause is equivalent to the kernel condition only, as now written | none |
| §1.4, route | `S_N = Σ_{j ≤ N} (j!)² ξ^{−j}` | `S_N ∈ E(0)`, `S_N − S_M ∈ Ê(−M − 1)`, limit not in `E(0)` since `(j!)² R^{−j} ≤ C^{j+1} j!` fails | `E(0)` is not complete; the remark on KS12 1.6.9 is right | none |
| §4.3, chart route | `d(ρ_t)` restricted to a stratum; a selected arc `p(s)` | `(1 − t) dρ₀ + t dρ₁ = 0` forces `dρ₁ = −((1 − t)/t) dρ₀` for `0 < t < 1`, and `dρ₀ = 0` or `dρ₁ = 0` at `t = 1, 0`; along `p(s)`, `d/ds ρ₀ > 0` and `d/ds ρ₁ > 0` for small `s > 0` | no `ρ_t` critical on a stratum near `x` | C01 (its inputs) |
| §2.5, `m = 0` and the empty manifold | `ℂ⁰`; `Y = ∅` | `K` the point, `f` its own approximant; no `f` into `∅` from a nonempty neighbourhood | true | none |
| §1.1 | `(x∂_x)*`; `[∂_x, x²]`; translation `T` | `−∂_x x = −x∂_x − 1`, and `*` again gives `∂_x x − 1 = x∂_x`; `2x = {ξ, x²}`; `[T, x] = T` | true | none |
| §1.2 | chart `η = 1`, `ξ = −p` on `P*ℂ²`; `n = 1`; `J¹X` | `dy − p dx`, `(dy − p dx) ∧ dx ∧ dp ≠ 0`; `P*ℂ ≅ ℂ`, dimension `1`; covector `pτ dx − τ dt = −τ(dt − p dx)` | true; agrees with GS26 Example 1.3 | none |
| §1.5 | a point; all `a_ijk = 1` | a nonempty `K`-linear category with all objects isomorphic; `f_ij f_jk = f_ik` | true | none |
| §1.9 | `E/Ex`, `u`; `∂_x u`; `E/Ex²` | `x∂_x u = −u`; symbol of `∂_x x` is `xξ + 1`, Hamiltonian field `x∂_x − ξ∂_ξ`, subprincipal term `1 − ½`; transport `−ξ∂_ξ + ½` kills `(dξ)^{1/2}`; `θ′u = u/2`; `x∂_x²u = −2∂_x u`, `θ′∂_x u = (3/2)∂_x u`; `−x∂_x u = u` | orders `1/2`, `3/2`; length two | none |
| §1.10 | symbols `τ^j p̃_j(x, ξ/τ)`; `Σ ℏ^k ∂_x^{2k}`; `ℏ*` | `g ξ^a τ^{j − abs(a)} = g ℏ^{abs(a) − j} ∂^a`, so `ord P_k ≤ k + m`; order `2k > k + m`; `−ℏ` | the image along the zero section is proper for `n ≥ 1` | none |
| §2.1 | shear; `z²∂_z`; `∂_z` on the half-plane | `(z₁ + t f(z₂), z₂)`; `z/(1 − tz)`; `z + t` stays for real `t`, `z − is` leaves at `s = Im z` | true | none |
| §2.2, §2.4 | `ℂ`; bounded domain; dimension `0` | `(az + b)∂_z`, closed of dimension `2`; orbits and fibre maps bounded entire, hence constant; zero bundle, `0 → 0` onto | true | none |
| §2.7, §2.8 | `f₁ = z − 1`, `fₙ = id`; `Lz`; `(1 − 1/(n + 1))z` | basin `{1} = f₁⁻¹({0})`; `A abs(z) ≤ abs(Lz) ≤ B abs(z)`; `∏ j/(j + 1) = 1/(N + 1)`; `abs(F_{n+1}) ≤ B abs(Fₙ)`, so the sets `Fₙ⁻¹(B(0, r))` increase | true | none |
| §3.2 | `h = (id + ds∘s)/2`; two symmetries; punctured disc | `ds∘h = h∘s = (s + ds)/2`, `dh = id`; composite has differential `id`, identity by Cartan; involutive rotations `id` and `−z` | true; one sentence imprecise | C02 |
| §3.5 | `∏(1 + āⱼzⱼ)/2`; `(1 + ⟨z, p⟩)/2`; `ℂ⁰` | modulus `1` only at `z = a`; only at `z = p`; `∂D = ∅`, Shilov boundary `{0}` | true | none |
| §3.6 | `ρ = Re z₂ + abs(z₁)²`, `L = ∂_{z₁} − 2z̄₁∂_{z₂}`; general identity | `[L, L̄] = 2(∂_{z₂} − ∂_{z̄₂})`, `∂ρ([L, L̄]) = 1 = ρ_{11̄}`; `∂∂̄ρ(L, L̄) = d(∂̄ρ)(L, L̄) = −∂̄ρ([L, L̄]) = ∂ρ([L, L̄])` | sign `+`, as stated | none |
| §4.5 | `x`, `x²` on `ℂ`; node, cusp | same zero set; `x = Φ(x)²` is two-to-one; `2` and `1` components | true | none |
| overview facts | bidisc; `d_ℂ`; `Σ zᵢ²`; cubic cone, `A₁` | `max` by `ζ ↦ (ζ, (b/a)ζ)`; `ρ(0, 1/R) → 0`; `1 + (−1)ⁿ`; `1`, `0` | each stated in its layer with the same hypotheses | none |
| planned unit, vector fields | `[∂_z, z∂_z]`, `[z∂_z, z²∂_z]`; cusp | `∂_z`, `z²∂_z`; `(2x∂_x + 3y∂_y)(y² − x³) = 6(y² − x³)` | true | none |

For the sections outside the sample that no repair touched (§§1.3, 1.6, 1.7, 1.8, 2.3, 2.6, 3.1, 3.3, 3.4, 4.1, 4.2, 4.4, 4.6) the rows of the two previous rounds carry computed values and are relied on; I recomputed their Checks while reading and found no disagreement (among them `ρ(0, 1/2) = (log 3)/2`, `artanh(1/4) = (log(5/3))/2`, the retraction argument of §2.6, the cone argument of §3.4 and the link of `A₁`).

**Library names opened at the pins** (name and file). Mathlib: `SheafOfModules.IsFiniteType` (Algebra/Category/ModuleCat/Sheaf/Generators.lean), `SheafOfModules.IsFinitePresentation` (Algebra/Category/ModuleCat/Sheaf/Quasicoherent.lean), `CategoryTheory.Pseudofunctor.IsStack` (CategoryTheory/Sites/Descent/IsStack.lean), `Manifold.IsSubmersion` (Geometry/Manifold/Submersion.lean), `IsMIntegralCurve` (Geometry/Manifold/IntegralCurve/Basic.lean), `VectorField.mlieBracket` (Geometry/Manifold/VectorField/LieBracket.lean), `ConvexCone` (Geometry/Convex/Cone/Basic.lean), `Complex.UnitDisc` (Analysis/Complex/UnitDisc/Basic.lean), `Differentiable.apply_eq_apply_of_bounded`, `Complex.eqOn_of_isPreconnected_of_isMaxOn_norm` (Analysis/Complex/AbsMax.lean). Tau Ceti: `TauCeti.IsCompleteVectorField` (Geometry/Manifold/Flow/Complete.lean: the maximal flow domain is everything, for a real model), `lieExp` (Geometry/Lie/Exponential/Basic.lean, in the root namespace, for a real Lie group), `TauCeti.IsPolynomiallyConvex` (Analysis/Complex/PolynomialHull/Basic.lean), `TauCeti.hyperbolicDist` and `TauCeti.hyperbolicDist_map_le` (Analysis/Complex/Conformal/Hyperbolic/Distance.lean), `TauCeti.leviForm` (Analysis/Complex/LeviForm/Basic.lean), `TauCeti.manifoldLeviForm` (Geometry/Manifold/Complex/LeviForm.lean), `TauCeti.eulerChar` (AlgebraicTopology/Cellular/EulerCharacteristic/FiniteCWType.lean), `TauCeti.IsCoherentRing` (RingTheory/Coherent), `TauCeti.ComplexAnalyticSpace.ofManifold` (Geometry/ComplexAnalyticSpace/Manifold.lean), `TauCeti.holomorphicStructureSheaf`. All exist under these names.

**Supplier citations resolved** (on main). ComplexComparisonPartII has "Layer C-1: Analytic local foundations" and "Layer C0: Coherent analytic modules and coherent analytification", and §§C-1.1, C-1.3, C0.1, C0.5, C0.6, C1.9, C5.1; §C0.6 states the locally finite global irreducible components and the finite analytic normalization that §4.6 uses. BallQuotientsAndComplexHyperbolicLattices §2.1 states H. Cartan's uniqueness theorem for every bounded domain, as §§3.2–3.3 use it. WrappedFukayaCategoriesDictionary §10.3 defines complex contact manifolds of dimension `2n − 1` and the symplectization `(TV/H)^∨ ∖ 0`. The other citations resolve by the section check.

**Planned additions.** The three entries (holomorphic vector fields and submersions of complex spaces, at the end of Layer C-1; coherence of proper direct images and resolution of complex analytic germs, at the end of Layer C0) are each general, name ComplexComparisonPartII, which is on main and has both layers, and are listed in the README under that supplier as sections the roadmap adds. Nothing states them: on main and at the open heads, Grauert's direct image theorem occurs only as a reference of PainleveEquations and as a formal-geometry analogue in AInfCohomology; holomorphic vector fields occur only on curves and the sphere; no roadmap states a resolution of analytic germs. No sentence says the supplier states them today.

**Duplication and ownership**, by object, on main and at the open heads: Oka manifolds and the Oka property (no match); Kobayashi pseudodistance (used in a Check of BallQuotientsAndComplexHyperbolicLattices and in EntireCurvesAndGeneralTypePartIV, defined nowhere); Shilov boundary (only the non-archimedean one of AdicSpacesPartV and its consumers); microdifferential operators (SheafConvolutionOnAbelianVarieties asks SpringerResolutionAndCharacteristicCycles for an algebraic localization, another object); Milnor fibration (a reference of SymplecticContactAndFloerTopologyDictionary); bounded symmetric domains (used, not defined, in BallQuotientsAndComplexHyperbolicLattices and HolomorphicDiscreteSeriesOfUnitaryGroups). No second owner. The open pull requests change nothing of this roadmap and drop no id it cites.

Overlap check: read WrappedFukayaCategoriesDictionary, SteinFunctionAlgebras, ContactGeometry, BallQuotientsAndComplexHyperbolicLattices, ComplexComparisonPartII, MixedHodgeModulesAndIrregularHodgeTheory, SingularHermitianMetricsAndL2Methods and SymplecticContactAndFloerTopologyDictionary (the last two at their open heads); complex contact manifolds and symplectizations — owner WrappedFukayaCategoriesDictionary §10.3, cited; the ball and Cartan's theorem — owner BallQuotientsAndComplexHyperbolicLattices §2.1, cited; algebraic differential operators — owner ComplexComparisonPartII §C5.1, cited; nothing owned twice. SingularHermitianMetricsAndL2Methods uses Tau Ceti's Levi form of a function for plurisubharmonicity and defines neither the Levi form of a hypersurface nor any object of Layer 3; ContactGeometry has the real Legendrians that the scope section names as the counterpart of §1.2.

**Completeness and organisation.** Every section has a needs line and every layer its Dependencies; the layers are named by their mathematics and none after a source; the only edge between layers is §4.2 on §3.6, so no order is taken from a source. Every backticked name is a library declaration; the design proposes no Lean name of its own in the README.

Downstream use: a simple `Ê_Y`-module of order `λ` along a Legendrian (GS26 Theorem 3.16, named under Downstream consumers), 7 clauses: complex contact manifold → WrappedFukayaCategoriesDictionary §10.3; Legendrian → §1.2; the algebroid → §§1.5–1.6; coherent module → Conventions 11 with Mathlib `SheafOfModules.IsFiniteType`; regular along `Λ` → §1.9; `μ^{dR}` of rank one → §1.8; order → §1.9.
Downstream use: a holomorphic submersion with the fibred density property has the Oka property (Kus24 Theorem 4.2), 6 clauses: reduced complex spaces → Tau Ceti `TauCeti.ComplexAnalyticSpace`; submersion, vertical fields and their topology → the planned section of ComplexComparisonPartII Layer C-1; `ℂ`-complete → §2.1; density locally over the base → §2.2; Oka property → §2.6; Oka manifold → §2.5.
Downstream use: a smoothly bounded domain of finite type in `ℂ²` (SX25), 4 clauses: real hypersurface and `HX` → §3.6; Lie brackets → Mathlib `VectorField.mlieBracket`; the type → §3.7, now one reading; the maximum over the boundary → §3.7.

Source independence: 20 passages compared with 17 sources (the 15 sampled sections and the five repaired passages), none shared beyond definitions whose hypotheses can be written one way; largest share GS26, 36 of 148 locator mentions in the Conventions and layers; contents compared with GS26 (§§1.1, 3.1–3.6, 4.1–4.2): independent — Layer 1 opens with differential operators and `P*X`, puts algebroids and quantized contact transformations before the modules, and takes the growth condition, algebroids and symbols from PS04, KS12 and DS07.

Research link: the definitions are those in which GS26 (Gunningham–Safronov, 2026), Kus24 (Kusakabe, 2024), BV24 (Bera–Verma, 2024), Kim25 (Kim, 2025), SX25 (Savale–Xiao, 2025), KLMM26 and FdBP24 state their main theorems; README Downstream consumers and the sources as read.

Scope: mainstream mathematics — several complex variables and singularity theory; GS26, KLMM26 (Duke Math. J. 175, 2026), Kus24, FdBP24 (Ann. of Math. 199, 200, 2024), BV24 (Invent. Math. 238, 2024), Kim25, SX25 (Duke 174, 2025); venues from the manifest's DOIs and the texts read, publishers' pages not opened.

Filed text: 29 sections compared (the 29 filed definitions of board issue 41464, with its rules and its "Builds on" list); departures: none. The five sections the repair touched (Kohn finite type, Microdifferential operator, Milnor fiber, Oka manifold, Geometric genus) keep their filed statements and statuses; the filed bracket form of Kohn's type stands as the "equivalently" form of §3.7, and its third Check stands as corrected in the second round (the frame's brackets vanish, not all brackets).

## Not verifiable

- BG77, GR84 and SKK73 are recorded as uncertified and were not read; no remark rests on them. That the preparation and division theorems are in Chapter II of SKK73 is taken from KV14 §4, which I read.
- The Remark of EntireCurvesAndGeneralType §1.2, named under Downstream consumers, was not read; it is a consumer, not a supplier.
- Outside the sample and not re-read this round: Dem20, FKW24, FT24, KLMM26, CNPP06, SY25; the earlier rounds read them at their locators.
- That AlgebraicTopologyPartII §§16.1a–16.1d state Thom's first isotopy lemma is taken from the scope section of MixedHodgeModulesAndIrregularHodgeTheory; I did not open those sections (C01 does not depend on it).
- Venues were not opened at the publishers' pages.
- No Lean was elaborated: this lane does not elaborate, and a design has no Lean file.

## Source issues

- **Gap** in SX25 at (2.2): the source says the spaces `HX^{j+1}` are `HX + [HX^j, HX]` without saying that the recursion is on modules of vector fields; it should define it on sections, the pointwise reading giving type `3` for `Re z₂ + |z₁|⁴ = 0`; affects nothing.
- **Misprint** in SX25 at (2.1): the source says the Levi form `∂∂̄ρ(U, V̄)` equals `−∂ρ([U, V̄])`; it should be `+∂ρ([U, V̄])`, as `ρ = Re z₂ + |z₁|²` shows; affects nothing.
- **Error** in GS26 at Example 4.2, printed page 36: the source says the restriction of the formal WKB operators to the zero section is isomorphic to `D_X((ℏ))`; it should be the subalgebra of series `Σ ℏ^k P_k` with `ord P_k ≤ k + m` and convergent symbols; affects a stated result.
- **Misprint** in Sea19 at Theorem 4.2, printed page 13: the source says the tube is cut out in the open ball and then calls its fibres compact; it should be the closed ball; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "72ab6be571306c31051f88db1f8cec71a8dc894e", "job": "REV-DESIGN-SeveralComplexVariablesDictionary~4", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->

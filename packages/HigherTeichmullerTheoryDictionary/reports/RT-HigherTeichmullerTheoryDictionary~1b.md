<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34715#issuecomment-7721738121 -->
Red team round 1 pass b (claude) of 3bae067

Verdict: accepted

**Source independence:** 30 passages compared with 10 sources, none shared beyond formulas and standard names; largest share GGKW17, 27 of 138 locators; contents compared with GGKW17: independent (its §2.1 flow space, §2.2 parabolics, §2.3 Cartan projection, §2.5 Anosov representations appear here as 3.3, 3.1, 3.2 and 4.3, 4.2 in another order, with the Cartan-projection form first; Layers 1, 2 and 5–9 have no counterpart there).

**Research link:** Layers 3–4 are the definitions in which GGKW17 (Theorem 1.3), BPS19 and KLP17 state their characterisations of Anosov representations; Layers 1–2 and 5 those of DGK24 and BV25; Layers 6–9 those of GGM09 and BCGGO24 for real-group Higgs bundles. This rests on the README's sources, read at the locators above.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; two small corrections and three format notes, none blocking. Every line of
`packages/HigherTeichmullerTheoryDictionary/README.md` (1770 lines), of `Suggested.lean` (234 lines)
and of the supplier addition `additions/associated-coefficient-change-of-group.md` was read. No
statement, Check, route or docstring was found false, and no cited supplier section or pinned
declaration was found missing.

## C01 — For `V = ℝ^d` the action of `PGL_d` on projective space is already in Mathlib; what remains in 1.1 is its continuity

In the last API item of 1.1 (README line 186) the text says that what remains is "the action of
`PGL(V)` itself", and the route then descends the action of `GL(V)` through the scalars. A reader
would build the descended action a second time. The pinned Mathlib has it for `V = ι → K`: the
unnamed instance `MulAction PGL(ι, K) (ℙ K (ι → K))` in
`Mathlib/LinearAlgebra/Projectivization/Action.lean`, built with `mulActionOfGL` exactly as the
route describes. What neither pinned library has is `ContinuousSMul` for that action (Tau Ceti has
it for `PSL`, `Projectivization.instContinuousSMulPSL`, and for a group acting linearly on `V`,
`Projectivization.instContinuousSMul`). The smallest change: say that for `ℝ^d` the action is
Mathlib's instance, that what remains is its joint continuity and the transport to `V` along a
basis, and add the instance to the first bullet of "From Mathlib".

## C02 — Outside `1 ≤ k ≤ d − 1` the predicates `IsKAnosov` and `IsIntegralKAnosov` are not false: they hold exactly when the word length is bounded

3.2 and the docstring of `singularValueGap` record the junk value `0` of the gap for `k = 0` and
`k ≥ d`, but 4.1 and the docstrings of the two predicates do not say what that makes of the
predicate. With gap `0` the inequality reads `c|γ|_S − C ≤ 0` for all `γ`, which holds (take
`C ≥ c·max|γ|_S`) exactly when `|·|_S` is bounded: for every finite `Γ`, and for every `Γ` with the
family of all its elements. So `IsKAnosov S 0 ρ` is true for the trivial representation of `ℤ/2`,
and a consumer who forgets `1 ≤ k ≤ d − 1` gets a true hypothesis, not a false one. The four
theorems of `Suggested.lean` stay true for such `k` (both sides of each equivalence are then the
same statement about word length; computed below). One sentence in 4.1, after "The two
inequalities make sense for any generating family", and in the two docstrings would do: for `k`
outside the range the condition says only that the word length is bounded.

## N01 — Two library instances are cited by generated names that occur in no source file

`Matrix.ProjGenLinGroup.instIsTopologicalGroup_tauCeti` and
`Matrix.ProjGenLinGroup.instT3SpaceOfT2Space_tauCeti` (1.1, its `*Needs:*` line, and "From Tau
Ceti") name the two unnamed instances `IsTopologicalGroup PGL(n, R)` and
`[T2Space R] : T3Space PGL(n, R)` of
`TauCeti/Topology/Algebra/Matrix/GeneralLinearGroup/ProjGenLinGroup.lean`. A reader who searches
for either name finds nothing, and a generated name changes with the toolchain. Citing the
instances by their statements and that file would be stable.

## N02 — The `O(2)` Check of 7.2 uses a normalisation it does not state

"`deg(σ, λ) = deg M`" (README line 1273) holds for `B(1, 1) = 1`, which the `𝔾_m` Check above it
and the `O(2)` Checks of 8.1 state; for a general `B` the value is `B(1, 1)·deg M`. Add
"with `B(1, 1) = 1`".

## N03 — A suggested extra Check for the non-archimedean conjugation bound

4.1 proves conjugation invariance over `F` through minors. A two-term witness would pin the
direction of the estimate: for `g = diag(ϖ, ϖ⁻¹)` and `h = [[1, ϖ⁻¹], [0, 1]]`,
`hgh⁻¹ = [[ϖ, ϖ⁻² − 1], [0, ϖ⁻¹]]` has least entry valuation `−2` and determinant `1`, so Cartan
exponents `(−2, 2)` and `ν_1 = 4`, against `ν_1(g) = 2`. The gap moves by `2`, within the bound
`−2·(a_0(h) + a_0(h⁻¹)) = 4` that superadditivity of the least entry valuation gives (`h` and `h⁻¹`
both have Cartan exponents `(−1, 1)`, and the determinant is unchanged).

## Suggested.lean: declarations, context and computed instances

All declarations carry their binders in their own signatures (no `variable` block); the elaborated
type of each was compared with its README statement, and no hypothesis is lost. No `set_option`, no `lemma`, no sorry'd data, no `True`, no `#eval`.

| declaration | README | binders that matter | instances computed | result |
|---|---|---|---|---|
| `IsProjConvex` | 1.2 | normed `V` | `Ω = ∅`: true iff a nonzero `f` exists, so false for `V = 0`, true for `dim ≥ 1`; `A_f`, `dim V ≥ 2`: true; projective line in `ℙ(ℝ²)`: no chart contains it, false | agrees with 1.2 Checks |
| `IsProperlyConvex` | 1.2 | same | `A_f`: closure is `ℙ(V)`, false; punctured disc: closure convex, set not convex, false | agrees |
| `coneProjectivization` | 1.2 | module only | `C = ∅` and `C = {0}` give `∅` | agrees |
| `isProperlyConvex_iff_exists_convexCone` | 1.2 | `FiniteDimensional`, `Nontrivial V` | `Ω = ∅`: left true (`f ≠ 0` exists), right true with `C = ⊥`; `dim V = 1`, `Ω` the point: `C` the open half-line, closure salient; half-plane cone `{x₀ > 0, x₁ > 0}` in `ℝ³`: closure contains `±e₂`, not salient, and the set is not properly convex; without `Nontrivial`: right side true for `∅`, left false, so the hypothesis is needed and present | true |
| `IsSupportingHyperplane` | 2.2 | normed `V` | with nonempty interior the third clause forces constant sign of `φ` on the chart image (a sign change would vanish at an interior point, by the segment from an interior point); `Δ` at `[e₀]`: `a x₁ + b x₂`, `a, b ≥ 0` | agrees |
| `face` | 2.3 | same | stadium at `(1, 1)`: the one supporting line `y = 1` gives the top side; `Δ` open-edge point: closed edge; ball: `{ξ}` | agrees |
| `IsExtremalPoint`, `IsStrictlyConvex` | 2.3 | same | stadium junction not extremal; ball strictly convex; `K = ℙ(V)`, `dim V = 1`: empty frontier, vacuously strictly convex | agrees |
| `isLeast_normalizedRep_image_face` | 2.3 | `hK`, `hint`, `hf`, `hξ` | `f ≠ 0` follows from `hf` and `hint`; membership: the image is exposed by a form in the relative interior of the supporting cone; minimality: an exposed `B ∋ ξ̃` cut out by `l` not constant gives the supporting form `l − l(ξ̃) f ≠ 0`; `l` constant gives `B` the whole image | true |
| `isExtremalPoint_iff_mem_exposedPoints` | 2.3 | same | stadium junction: face is a segment, and `(1, 1)` is extreme but not exposed, both sides false; `Δ` vertex: both true | true |
| `isStrictlyConvex_iff_eq_of_segment_subset` | 2.3 | `hK`, `hint`, `hf` | empty frontier: left vacuous, right vacuous (a segment is nonempty); `Δ`: both false; ball: both true | true |
| `singularValueGap` | 3.2 | `RCLike 𝕜` | `diag(2, 1/2)ⁿ`, `k = 1`: `2|n| log 2`; `k = 0`: `log(σ_1/σ_1) = 0`; `k ≥ d`: `log(x/0) = 0`; `d = 0`: `0` | agrees with the docstring |
| `IsCartanExponents`, `exponentGap` | 3.2 | `R`, `ϖ : Kˣ` explicit | `diag(ϖ, ϖ⁻¹)`: `(−1, 1)`, `ν_1 = 2`; the statement is Tau Ceti's `TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow` word for word | agrees |
| `IsKAnosov`, `IsIntegralKAnosov` | 4.1 | `S` any family | `ℤ`, `diag(2, 1/2)`: `c = 2 log 2`, `C = 0`; unipotent `u_n`: `2 log σ_1 = 2 log|n| + o(1)`, fails; junk `k`: see C02 | agrees |
| `isKAnosov_iff_of_generators`, `isIntegralKAnosov_iff_of_generators` | 4.1 | `Finite ι`, `Finite κ` | `|γ|_{S′} ≤ m|γ|_S`: constants `(c/max(m, 1), C)`; junk `k`: both sides say the word length is bounded, which does not depend on the finite family; `ι` empty: `Γ` trivial | true |
| `isKAnosov_conj_iff`, `isIntegralKAnosov_conj_iff` | 4.1 | any `S`; DVR, fraction field and uniformiser hypotheses present | real: gap moves by at most `2 log(‖h‖‖h⁻¹‖)`; over `F`: N03; junk `k`: both sides identical | true |

Headline theorems of the README: (1) the cone description, stated; (2) faces as least exposed
faces, extremal as exposed, strict convexity as no boundary segment, stated (three theorems);
(3) independence of the generating family and conjugation invariance of the `k`-Anosov condition,
stated over `ℝ`, `ℂ` and over a discrete valuation ring (four theorems), and the comparison with
the Cartan-projection condition for `GL_d(ℝ)`, named in the module docstring as not statable (no
Cartan projection of a real reductive Lie group at the pins: confirmed, no Cartan involution or
`KAK` datum for Lie groups in either library); (4) integral against real cocharacters and slope
semistability for `GL_n`, named as not statable (no associated sheaf of a torsor and a
representation at the pins: confirmed, AutomorphicBundles §0.4 is "specified in the README
only"). No statable headline is absent, none is forced through a stand-in. One-tactic probe: no
declaration restates a definition, follows from one library lemma or mirrors a Check; nothing is
padding.

## README targets: instances computed

| target | instances tried | values | result |
|---|---|---|---|
| Conventions, parabolic indexing | `SL₃`, `Θ = {α₁}` | `P_Θ = Q_{α₂}` is the block `(1, 2)` group, stabiliser of `ℝe₁`; RealSemisimpleLieGroups §4.4 Checks give the line stabiliser the type `{α₂}` | agree |
| Conventions, cocharacter sign | `SL₂`, `λ = diag(z, z⁻¹)`, `s = diag(1, −1)` | `λgλ⁻¹` has entries `z²b`, `z⁻²c`: upper triangular; `e^{ts}ge^{−ts}` has `e^{2t}b`: lower triangular; `e^{ts} = λ(e^{−t/c})` for `−dλ(1) = cs` | agree, and with RealSemisimpleLieGroups §4.4 |
| Conventions, associated bundles | frame bundle, `χ = det` on `span(e₁..e_r)` | `(ηp, χ(p)⁻¹c) ↦ χ(p)⁻¹c·det(p|)·η(e₁)∧⋯ `: invariant; AutomorphicBundles §0.4 uses `(t, v) ∼ (tg, ρ(g)⁻¹v)`, the same relation; SchemeAndStackFoundations §1.15 has the left action `g·φ = φ∘g⁻¹` | agree |
| 1.2 chart independence, cone description, Checks | `V = 0`, `dim 1`, half-plane, punctured disc | as in the Lean table | true |
| 2.2 dual-cone description | `Δ` vertex and edge point, ball, stadium junction | family `a, b ≥ 0`; unique `x₂ = 0`; polar hyperplane; unique `y = 1` | true |
| 2.3 faces, extremal, strict | stadium, `Δ`, ball | top side; closed edge; points | true |
| 2.4 `Aut`, lifts, proper discontinuity | scalar in `SL(V)` preserving `K`: `c > 0`, `cⁿ = 1`, so `c = 1`; route: `g_nh_n = ‖g_n⁻¹‖⁻¹ ≤ 1`, a cone-preserving map killing an interior point is `0` | each step checked | true |
| 2.4 Check `Γ_λ` | translation vectors `(2n₁ + n₂, n₁ + 2n₂)` | determinant `3` | true |
| 3.1 Checks | `SL₃`: `ϑ(P_Θ)` is the lower block group, stabiliser of `span(e₂, e₃)`; line in plane: full-flag stabiliser | as stated | true |
| 3.2 Checks | `u_n`: `σ_1σ_2 = 1`, `σ_1² + σ_2² = n² + 2`, `σ_1 − σ_2 = |n|`; realification doubles each singular value | as stated | true |
| 3.3 Check | `ι̂φ_t(s, +) = (s + t, −) = φ_{−t}ι̂(s, +)`; orbit space two points, `∂ℤ⁽²⁾` two points | as stated | true |
| 4.1 generating sets, conjugation, automorphisms | above; superadditivity of least minor valuations by Cauchy–Binet | as stated | true |
| 4.2 Check | `[1 : y] ↦ [1 : y/4]`; pairs `(ℝe₁, ℝe₂)`, `(ℝe₂, ℝe₁)` | transverse | true |
| 4.3 Check and Conventions witness | `‖dρ(1)e‖_{(s+1,+)} = 4^{s+1}·|e|/4`; backward flow `4^{−t}`; sheet `−`: `4^{−s−1}·4|e|`, `φ_{−t}(s, −) = (s + t, −)` | equivariant and contracting, `a = 2 log 2`; signs agree with GW12 Definition 2.10 and GGKW17 Definitions 2.30, 2.33 | true |
| 4.4 Check | `|tr| > 2`: `σ_1(gⁿ) ≥ |λ|^{|n|}`; `|tr| ≤ 2`: bounded or linear growth | as stated | true |
| 5.1 Checks | `(2ⁿi|2ᵐi)_i = min(n, m) log 2`, `(2ⁿi|2^{−m}i)_i = 0`; `cosh d(i, i + n) = 1 + n²/2`, product `≈ log(|n||m|/|n − m|) ≥ log min` | as stated | true |
| 5.2 hyperbolic plane | `g·i ↦ ggᵀ` checked entry by entry; `det = 1`; `d(1, diag(eˢ, e^{−s})) = √2·s` in CATZeroSpaces §6.3's `riemDist` | as stated | true |
| 5.3, 5.4 Checks | boost: `x₀ ± x₁ ≠ 0` on `B`; `diag(2ⁿ, 2ⁿ, 2^{−2n})`, exponent sum `0`; orbit of `[1:1:1]` has ratios `2^k` | as stated | true |
| 6.1 Checks | `g·diag(1, −1)·g⁻¹ = [[1, −2], [0, −1]]`; `SL₂(ℝ)` weights `±2`, `PSL₂` `±1`; compact case uses connectedness of `𝐆`, which SurfaceGroupCharacterVarieties §5.1 requires | as stated | true |
| 6.2, 7.2 | `2B(λ, β^∨) = ⟨β, λ⟩B(β^∨, β^∨)` from reflection invariance; `GL_n` cocharacters `diag(z1_r, 1)` and `diag(1_r, z⁻¹)`: same stabiliser, characters `det|_F` and `det(quotient)⁻¹`; `O(2)`: `λ(z)rλ(z)⁻¹ = λ(z²)r` | as stated (N02) | true |
| 8.1 | vortices: `n deg M ≤ nα` for `n > 0` only when `φ ≠ 0`; `GL_n`: Abel summation recomputed; dictionary: `χ_λ = −cχ_s`, so `deg(σ, λ) ≤ ⟨α, λ⟩` is GGM09's `deg − ⟨α, χ⟩ ≥ 0`; real cocharacters: the four steps checked, `O(2)` gives `U = ℝ ∖ {0}` | as stated | true |
| 9.1, 9.2 Checks | extension classes `t·e`; `n = 1`: `φ` constant in an equivariant family, `Pic(X × 𝔸¹) = Pic(X)` | as stated | true |
| addition, AutomorphicBundles §0.11 | `c_f` and its inverse on representatives: `[[t, g′], v] = [[t, 1], ρ′(g′)v]`, `(tg, f(g)⁻¹g′) ↦ [t, ρ′(g′)v]`; `ι(tg) = ι(t)f(g)`; non-example `[t·2, 2g′⁻¹v] = [t, 4g′⁻¹v]` | well defined; the wrong formula is refuted as stated | true |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 3.1 | RealSemisimpleLieGroups Conventions, §§3.3, 4.2, 4.3, 4.4 | yes | yes | `Q_∅ = P`, `Q_Π = G`, `L = Q ∩ Θ(Q)`, open dense big cell, `G/Q` compact, `P_s = dynamicalParabolic (−s)` |
| 3.2 | RealSemisimpleLieGroups §5.5 | yes | yes | `d_𝔞`, `d_𝔞(y, x) = −w₀ d_𝔞(x, y)`, norm equals distance, the `diag(2, 0, −2)` Check |
| 6.1, Scope | RealSemisimpleLieGroups §§5.3, 5.4 | yes | yes | conjugacy of maximal compact subgroups; the `ℂˣ` negative control; irreducibility in §5.3 |
| Conventions, 3.1, 3.2 | LieGroups Layer 9 (§§9.2, 9.4, 9.5) | yes | yes | `CartanInvolution`, `IwasawaData`, `kakDecomposition`, the `GL_n` singular-value Check |
| 6.1 | LieGroups §§7.6–7.7 | yes | yes | headings read; the statements were not compared line by line |
| 3.1, 4.3 | SmoothBundlesConnections B1.4 | yes | yes | slices, quotients and homogeneous spaces |
| Conventions, 3.3, 4.1, 4.2, 5.1, 5.2, 2.4, 5.4, Scope | CoarseGeometryOfGroupsDictionary Conventions, §§1.2, 1.4, 2.1, 2.2, 3.1, 3.2, 3.3, 4.1, 4.3, 5.1 | yes, in the board package (not on main) | yes | read at the package's latest text on the board; same numbering as its design; `M = max_i |P.val i|_Q`, quotient-cocompact, the bordification topology, `∂ℤ`, the `log(1 + √2)` Check |
| 2.2 | ConvexAnalysisAndDuality §1.1 | yes | yes | `exists_support_of_mem_frontier`, finite-dimensional inner product space |
| 5.2 | CATZeroSpaces §§3.1, 6.1, 6.3 | yes | yes | `IsGeodesicallyConvexSet`; `riemDist` with the Frobenius norm of the logarithm |
| 4.4 | SurfaceGroupCharacterVarieties §4.2 | yes | yes | `pointwiseTopology` |
| 6.1 | SurfaceGroupCharacterVarieties §§5.1, 5.3 | yes | yes | connected reductive `𝐆`, open `G^ℝ`; `G^ℝ = K exp(𝔭)` |
| Conventions, 7.1, 7.2, 9.1, 9.2 | SchemeAndStackFoundations §§1.1, 1.1a, 1.15, 1.16, 1.18, 1.23, 3.3, 3.7, Layer 3 | yes | yes | `qcoh_fpqc_descent`, `IsTorsor`, `picEquiv`, `pushforwardTorsor`, `IsCategoricalModuliSpace`, `IsCoarseModuliSpace`, `IsUniform`, the curve convention |
| Conventions, 7.1, 7.2 | AutomorphicBundles §0.4 | yes | yes | the six `associatedCoefficient_*` items and the line-frame Check |
| 7.1, 7.2, 8.1 | AutomorphicBundles §0.11 | the addition of this package | yes | id `0.11` is free in Layer 0 (last unit `0.10`); the two places where the supplier writes "§0.11" follow ShimuraCompactifications by name |
| 0.11 | SchemeAndStackFoundations §§1.1, 1.1a, 1.16 | yes | yes | the unit this package adds to AutomorphicBundles Layer 0: §1.1 `qcoh_fpqc_descent` (data effective, morphisms descend), §1.1a effective descent of a scheme affine over the cover along a flat surjective quasi-compact morphism (the torsor projection of a flat affine `G`), §1.16 `pushforwardTorsor` and `contractedProduct_trivial`; the fpqc torsors of a flat affine group are §1.15's standing case |
| 6.2, 7.2 | ReductiveGroups §§6.1, 7.3 | yes | yes | headings read |
| Scope | ProbabilisticAndMetricNumberTheoryPartII §3.3 | yes | yes | `d_C = log(β/α)`; DGK24 (2.1) is half of it |
| Scope (comparisons) | FuchsianOrbifoldsPartII §§0.1, 0.2; EndoscopicTransferAndUnitaryTraceComparison §§3.6, 3.7, 3.18a; AutomorphicSpectralTheory §6.22b; CountingBundlesAndHallAlgebrasOfCurves §7.3; TopologicalMirrorSymmetryForHitchinSystems §3.1 | yes | yes | each described as it reads |

The addition was reviewed as part of the package: it belongs to AutomorphicBundles Layer 0, is
stated for flat affine group schemes and fpqc torsors as §0.4 is, carries a `*Needs:*` line and no
record line, cites no source and derives its statements visibly by descent along `π`, and is stated
nowhere else (search of main and of the open roadmaps for change of structure group of associated
bundles: nothing).

Dependency check, as run:

    depcheck: 27 roadmaps, 118 edges, 0 problem(s)

No UPWARD or CYCLE line. Ownership: no roadmap on main states properly convex sets, Anosov
representations, convex cocompactness or twisted pairs with α-stability (search by object in the
READMEs on main); the 29 open roadmaps whose files were given are on other subjects.

## Verified sound

- Declarations read: 20 of 20 (12 definitions, 8 theorems), each against its README statement and
  its elaborated type.
- README targets read: all sections 1.1–9.2, the Conventions, Scope and supplier contracts; every
  Check recomputed (tables above).
- Pinned declarations opened: about 40 named in the README, all present with the stated content, among
  them `Projectivization.normalizedRep`, `linearProjectionDomain`,
  `TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow`,
  `Matrix.GeneralLinearGroup.mem_doubleCoset_unitarySubgroup_iff_singularValues_eq`,
  `TauCeti.Cocharacter.parabolic` (limit at `0` of `l(T) g l(T)⁻¹`, the sign of the Conventions),
  `BialgHom.parabolic_powCocharacter` (`0 < n`), `TauCeti.instIsCATZeroSpace`,
  `LineBundleClass.eulerDegree`, `Subgroup.limitSet`, Mathlib `LinearMap.singularValues` (indexed
  from `0`, finitely supported), `Group.Generators.wordLength`, `ProperCone`.
- Locators verified against the texts: 89, in BV25 (Definitions 3.1–3.6, 3.8–3.10, 3.12), DGK24
  (Definitions 1.1, 1.9–1.11, Remark 1.2, Examples 1.3, 1.12, 1.13, 4.1, Lemma 3.1, Corollary
  4.10, §§1.1, 2.1), GGKW17 (Theorem 1.3, Remarks 1.6, §§2.1.3, 2.1.4, 2.2, Definitions 2.10,
  2.30, 2.31, 2.33, Examples 2.13, 2.17, Fact 2.18, Remarks 2.29, 2.32, Fact 2.34, §2.5.3), GW12
  (§2.1, Definitions 2.2, 2.6, 2.10, Theorem 2.9, Remarks 2.4, 2.11, Lemmas 3.1, 3.3, Corollary
  3.4, Theorems 5.3, 5.13), BPS19 ((3.2), Theorem 3.2, Remarks 3.4, 3.5, Propositions 4.5, 4.9,
  §8.5, Theorem 8.4), KLP17 (Theorem 1.1, Remark 1.2), Tso26 (Definition 2.3), Kha26 (§2.1),
  GGM09 (Lemma 2.5, §§2.5–2.7, Definitions 2.7–2.9, 3.1, (3.23), Remarks 3.2, 3.5, Theorem 3.4),
  BCGGO24 (Definitions 5.1, 5.2, 6.1, Example 5.3, (6.1), Remark 6.6), Lan14 (§1, Theorem 1.1),
  SS26, GWZ20, S16, LWW26, LR24, Lab06. Printed pages agree in each.
- Checks tested: all of them, section by section; none false, none vacuous. The negative controls (punctured disc,
  stadium junction, wrong orientation of `τ`, `σ_k` read at `k`, the `O(2)` parabolic) each fail
  for the wrong variant as claimed.
- Supplier citations checked: 17 rows above, covering every `*Needs:*` item that names a roadmap.
- Policy: no pull-request number, process word, machine path, `lemma`, `set_option` or gap token
  in the README, the Lean file or the addition; the change touches only the package folder.

Source independence: 30 passages compared with 10 sources, none shared beyond formulas and
standard names; largest share GGKW17, 27 of 138 locators; contents compared with GGKW17:
independent (its §2.1 flow space, §2.2 parabolics, §2.3 Cartan projection, §2.5 Anosov
representations appear here as 3.3, 3.1, 3.2 and 4.3, 4.2 in another order, with the
Cartan-projection form first; Layers 1, 2 and 5–9 have no counterpart there).

Research link: Layers 3–4 are the definitions in which GGKW17 (Theorem 1.3), BPS19 and KLP17 state
their characterisations of Anosov representations; Layers 1–2 and 5 those of DGK24 and BV25;
Layers 6–9 those of GGM09 and BCGGO24 for real-group Higgs bundles. This rests on the README's
sources, read at the locators above.

## Not verifiable

- The two generated instance names of N01: they occur in no source file, and no elaboration was
  run in this pass.
- CoarseGeometryOfGroupsDictionary is a board package, not on main and not an open roadmap pull
  request; its sections were read in the package's latest text on the board. If its numbering
  changes before it merges, the citations here follow.
- LieGroups §§7.6–7.7 and ReductiveGroups §§6.1, 7.3: existence and subject confirmed, the
  statements not compared line by line with the use in 6.1, 6.2 and 7.2.
- KLP17's standing hypotheses on `G` and the exact wording of the URU condition: Theorem 1.1 and
  Remark 1.2 were read, the definitions they rest on were not.
- Yu23, §3, p. 13, GLW26 and KLM24 (cited only under "Downstream consumers"): locators not
  resolved in the extractions.
- The PDF figures and the published versions' numbering: locators were checked against the arXiv
  versions the README names.

## Source issues

- **Error** in BCGGO24 at Definition 6.1, p. 39: the source says a pair is α-stable when the strict degree inequality holds for every element of the reduced subalgebra, zero included; it should exclude zero (or the kernel directions), since at zero the inequality reads `0 > 0`; affects a stated result.
- **Error** in Lan14 at Theorem 1.1, p. 4: the source says the map from classes of families, taken up to twisting by a line bundle of the base, to points is a bijection at every geometric point; it should say a bijection on S-equivalence classes, as strictly semistable modules show; affects a stated result.

## For the human reviewers

- Scope: the roadmap is a dictionary and proves no research theorem (README lines 3–6); its headline targets are basic facts about the definitions. All twenty sources are published or arXiv research papers.
- Scope: one supplier, CoarseGeometryOfGroupsDictionary, exists only as a board package placed just before this roadmap in the merge order; ten of its sections are cited.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3bae067806825ef29475280add7339352aeb27aa", "job": "RT-HigherTeichmullerTheoryDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->

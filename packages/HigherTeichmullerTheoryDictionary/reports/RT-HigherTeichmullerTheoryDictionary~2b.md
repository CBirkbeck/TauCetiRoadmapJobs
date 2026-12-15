<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34715#issuecomment-7722790688 -->
Red team round 2 pass b (claude) of 32f0e22

Verdict: needs_changes

**Source independence:** 16 passages compared with 8 sources, none shared (formulas, standard names and one-line definitions apart); largest share GGKW17, about 20 of about 120 locators; contents compared with GGKW17: independent (its §2.2, §2.3, §2.1 and §2.5 feed 3.1, 3.2, 3.3 and 4.2–4.3 in another order, its §2.4 has no counterpart, and 4.1 and Layers 1–2 and 5–9 have none there).

**Research link:** Layers 3–4 are the definitions in which GGKW17 (2017), BPS19 (2019), GW12 and Tso26 state their theorems on Anosov representations; Layers 1–2 and 5 those of DGK24 and BV25 (2025); Layers 6–9 those of GGM09 and BCGGO24 (2024). Rests on the README's consumers list and the sources read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The first Check of 1.2 presents the ball as `ℙ` of a set that is not a convex cone, and says that its closure is salient, which is false

   The Check (README lines 255–257) writes `B = ℙ({x : x₀² > x₁² + ⋯ + x_d²})` and justifies proper
   convexity of `Δ` and `B` by "the closures of both cones are salient". The set
   `{x₀² > x₁² + ⋯ + x_d²}` is the union of the two opposite open light cones. It is not a convex
   cone: `e₀ + e₁/2` and `−e₀ + e₁/2` lie in it (`1 > 1/4`) and their sum `e₁` does not (`0 > 1`
   fails). Its closure contains `e₀` and `−e₀`, so it is not salient. Read against the cone
   description of the same section, the sentence says that the criterion applies to this set, and it
   does not: an implementer who uses the Check as the test of
   `isProperlyConvex_iff_exists_convexCone` on the ball is handed a witness that fails both
   hypotheses of the right-hand side. Smallest repair: write
   `B = ℙ({x : x₀ > 0, x₀² > x₁² + ⋯ + x_d²})`. Tested: this is the open future light cone, a convex
   cone; a pair `±v` in its closure needs `x₀ ≥ 0` and `−x₀ ≥ 0`, so `x₀ = 0` and then `v = 0`, so the
   closure is salient; and its projectivisation is the same subset of `ℙ(ℝ^{d+1})`, so 2.2 (the
   polar hyperplane), 2.3 and Layer 5, which use `B`, are unaffected.

One finding (P2, a one-line repair), one small correction, two format notes. Every line of
`packages/HigherTeichmullerTheoryDictionary/README.md` (1791 lines), of `Suggested.lean` (238
lines) and of `additions/associated-coefficient-change-of-group.md` was read again at this head.
All nine remarks of round 1 are repaired, and no repair introduced an error.

## Round 1 remarks at this head

| remark | state | the repaired passage |
| --- | --- | --- |
| pass a, F01 (conjugation invariance of the Anosov locus claimed for every `G`) | repaired | 4.4, first API item: "invariant under precomposition with automorphisms of `Γ`, and, for `G` in the class of GGKW17 (3.2), under conjugation by `G` (4.1)". It now claims what 4.1 supplies; the automorphism half needs no Cartan-projection estimate (`|γ|_S ≤ m|φ(γ)|_S`). |
| pass a, F02 (closed hemisphere in dimension one) | repaired | 1.2, fourth Check: "For `dim V ≥ 2`, the closed hemisphere … For `dim V = 1`, `ker f = 0` and it is the single ray on which `f > 0`, which is properly convex. In every dimension its image under `π` is all of `ℙ(V)`." Recomputed for `V = ℝ`, `f = id`: the hemisphere is `{[1]₊}`, closed, no antipodal pair. |
| pass a, C01 (LWW26 page) | repaired | Downstream consumers: "LWW26, §1, p. 5"; `sources.toml` has "§1 (printed p. 5)". |
| pass a, C02 (`Θ = Π` said of three papers) | repaired | "(LWW26, §1, p. 5) uses Layer 4 with `Θ = Π`. … (KLM24 …) and … (LR24 …) use Layer 4." |
| passes a and b, N01 (generated instance names) | repaired | 1.1 and "From Tau Ceti": "the `IsTopologicalGroup` and `T3Space` instances of the Tau Ceti file `TauCeti/Topology/Algebra/Matrix/GeneralLinearGroup/ProjGenLinGroup.lean`". Both instances are in that file at the pin. |
| pass b, C01 (Mathlib's `PGL` action) | repaired | 1.1, last API item: "Mathlib's `MulAction` instance of `Matrix.ProjGenLinGroup` on the projective space of `ι → K` … What remains here is the joint continuity of the action of `PGL_d(ℝ)`, and the transport from `ℝ^d` to `V` along a basis." `Matrix.ProjGenLinGroup.mulActionOfGL` and `Projectivization.PGL.mk_smul_mk` exist at the pin (`Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/Projective.lean`, `Mathlib/LinearAlgebra/Projectivization/Action.lean`). |
| pass b, C02 (junk `k`) | repaired | 4.1: "for `k` outside `1 ≤ k ≤ d − 1` the gap is the junk value `0` (3.2), and the condition says only that `|·|_S` is bounded on `Γ`. For a finite `S` this means that `Γ` is finite; for the family of all elements of `Γ` it always holds." The docstrings of `IsKAnosov` and `IsIntegralKAnosov` carry the same clause. |
| pass b, N02 (`O(2)` normalisation) | repaired | 7.2: "`T = SO(2) ≅ 𝔾_m` and `B(1, 1) = 1`". |
| pass b, N03 (conjugation witness) | repaired | 4.1, last Check. Recomputed: `hg = [[ϖ, ϖ⁻²], [0, ϖ⁻¹]]`, `hgh⁻¹ = [[ϖ, ϖ⁻² − 1], [0, ϖ⁻¹]]`, entry valuations `1, −2, ∞, −1`, so `a_0 = −2`, `a_0 + a_1 = 0`, `ν_1 = 4`; `a_0(h) = a_0(h⁻¹) = −1`, so `a_0` moves by at most `2` and `ν_1` by at most `4`. |

## C01 — The two generating-set theorems of `Suggested.lean` do not use the gap, and the integral one carries discrete-valuation hypotheses it does not need

`isKAnosov_iff_of_generators` and `isIntegralKAnosov_iff_of_generators` are true for any function
of `γ` in place of the gap: from `c|γ|_S − C ≤ F(γ)` and `|γ|_{S′} ≤ m|γ|_S` one gets
`(c/max(m, 1))|γ|_{S′} − C ≤ F(γ)`, which is the whole argument of the first API item of 4.1. So
the integral statement holds with `R` any commutative ring, `K` any field over it and `ϖ` any
unit (for instance `R = K = ℚ`, `ϖ = 1`): `[IsDomain R]`, `[IsDiscreteValuationRing R]`,
`[IsFractionRing R K]`, `hϖ₀` and `hϖ` are not used, unlike in `isIntegralKAnosov_conj_iff`, where
they are needed (with `ϖ = 1` the exponents exist only on `GL_d(R)`, which conjugation moves). A
reader would take the hypotheses as a sign that the Cartan decomposition enters. The author may
prefer to keep the signature parallel to the conjugation theorem; if so, one clause in the
docstring ("holds for any `R` and `ϖ`; the hypotheses are those of the setting") would say it.

## N01 — 9.2 lets `k` be any field, while the torus, the form `B` and `α` of 7.2 and 8.1 are fixed over an algebraically closed field

The second clause of the predicate (README line 1482) speaks of α-semistable pairs on `X_K` for
every algebraically closed `K ⊇ k`. One sentence saying that `T`, `B` and `α` are chosen for the
base change of `H` to an algebraic closure of `k` and extended to `K` would make the clause
self-contained.

## N02 — The supplier contract for RealSemisimpleLieGroups §4.2 writes `Q_I`, a notation neither that section nor 3.1 uses

Both write `Q_{Π′}`.

## Supplier citations

Every cited section was opened again: on main for the roadmaps there, and for
CoarseGeometryOfGroupsDictionary in the sibling board package at its latest review branch (commit
dbc961b), which is earlier in the merge order.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | CoarseGeometryOfGroupsDictionary Conventions, §§3.2, 4.1, 4.3 | yes (board package) | yes | word length as a function; hyperbolic group = some finite `S` with `d_S` Gromov hyperbolic; `∂_S G`; bordification with neighbourhoods `U(ξ, R)` |
| Conventions | RealSemisimpleLieGroups Conventions, §3.3, §4.4 | yes | yes | `Q_∅ = P`, `Q_Π = G`; `dynamicalParabolic X = Q_{Π′}` for `X ∈ 𝔞̄⁺`, `Π′` the roots vanishing at `X`, so `P_s = dynamicalParabolic (−s)` |
| Conventions | LieGroups Layer 9 (`RepresentationTheory/LieGroups`) | yes | yes | `CartanInvolution` §9.2, `IwasawaData` §9.4 |
| Conventions | SchemeAndStackFoundations §§1.1a, 1.15, 1.16, 3.3, Layer 3 | yes | yes | |
| Conventions | AutomorphicBundles §0.4 | yes | yes | `(t, v) ∼ (tg, ρ(g)⁻¹v)` is the README's `(e·p, m) ∼ (e, p·m)`; its `GL₂` example (`χ` gives `O(−1)`) agrees with the `det F` witness |
| 2.2 | ConvexAnalysisAndDuality §1.1 | yes | yes | `exists_support_of_mem_frontier` |
| 2.4 | CoarseGeometryOfGroupsDictionary §2.1 | yes (board package) | yes | cocompact (`G·K = X`) and quotient-cocompact are distinct there |
| 3.1 | RealSemisimpleLieGroups §§3.3, 4.2, 4.3, 4.4 | yes | yes | §4.2's Check (`Q_{α₁}` and planes of `ℝ³`) agrees with the indexing witness |
| 3.1, 4.3 | SmoothBundlesConnections B1.4 | yes | yes | |
| 3.1, 3.2 | LieGroups Layer 9, §9.5 | yes | yes | `kakDecomposition` |
| 3.2 | RealSemisimpleLieGroups §5.5 | yes | yes | `d_𝔞`, invariance, `d_𝔞(y, x) = −w₀ d_𝔞(x, y)`, norm; its Check gives `diag(2, 0, −2)`, as 3.2 does; no triangle inequality, and 3.2 and 4.1 cite GGKW17 for it |
| 3.3 | CoarseGeometryOfGroupsDictionary §§1.2, 2.1, 2.2, 3.1, 3.2, 4.1, 4.3 | yes (board package) | yes | |
| 4.1 | CoarseGeometryOfGroupsDictionary §1.4 | yes (board package) | yes | `wordLength_le_iSup_mul_wordLength`, for `P` finite |
| 4.2 | CoarseGeometryOfGroupsDictionary §§3.2, 4.3 | yes (board package) | yes | |
| 4.4 | SurfaceGroupCharacterVarieties §4.2 | yes | yes | `pointwiseTopology` |
| 5.1 | CoarseGeometryOfGroupsDictionary §§2.1, 3.1, 3.2 | yes (board package) | yes | Gromov's inequality on `X̄` with the same `δ`; isometries act on `X̄` by homeomorphisms |
| 5.2 | CoarseGeometryOfGroupsDictionary §§2.1, 2.2, 3.1, 3.2, 3.3 | yes (board package) | yes | §3.3: geodesic, `δ ≥ 0`, Rips `δ` gives `3δ` |
| 5.2 | CATZeroSpaces §§3.1, 6.1, 6.3 | yes | yes | |
| 5.4 | CoarseGeometryOfGroupsDictionary §2.1 | yes (board package) | yes | |
| 6.1 | SurfaceGroupCharacterVarieties §§5.1, 5.3 | yes | yes | §5.3 proves `G^ℝ = K exp(𝔭)` with `K = G^ℝ ∩ O(N)`, `𝔭 = 𝔤^ℝ ∩ Sym_N(ℝ)` |
| 6.1 | LieGroups §§7.6–7.7 | yes | yes | |
| 6.1 | RealSemisimpleLieGroups §5.4 | yes | yes | |
| 6.2, 7.2 | ReductiveGroups §§6.1, 7.3 | yes | yes | |
| 7.1 | SchemeAndStackFoundations §§1.1, 1.1a, 1.15, 1.16, 1.18, Layer 3 | yes | yes | `qcoh_fpqc_descent`, `IsTorsor`, `picEquiv`, `pushforwardTorsor` |
| 7.1, 7.2, 8.1 | AutomorphicBundles §§0.4, 0.11 | §0.4 yes; §0.11 is the package's addition | yes | `associatedCoefficient_map`, `_baseChange`, `_tensor`, `_rank`, `_pullback` are named in §0.4 |
| 7.2 | SchemeAndStackFoundations §§1.15, 1.16, 3.3 | yes | yes | `vectorBundleDegree` |
| 9.1, 9.2 | SchemeAndStackFoundations §§1.18, 1.23, 3.7 | yes | yes | `IsCategoricalModuliSpace`, `IsCoarseModuliSpace`, `IsUniform` |
| Scope (comparison) | ProbabilisticAndMetricNumberTheoryPartII §3.3 | yes | yes | `d_C = log(β/α)`, so half of it is the Hilbert metric with the factor `½` |
| Scope (comparisons) | FuchsianOrbifoldsPartII §§0.1, 0.2; EndoscopicTransferAndUnitaryTraceComparison §§3.6, 3.7, 3.18a; AutomorphicSpectralTheory §6.22b; CountingBundlesAndHallAlgebrasOfCurves §7.3; TopologicalMirrorSymmetryForHitchinSystems §3.1; RealSemisimpleLieGroups §5.3; CoarseGeometryOfGroupsDictionary §5.1 | yes | headings and subjects as described | not suppliers |
| 0.11 (addition) | AutomorphicBundles §0.4; SchemeAndStackFoundations §§1.1, 1.1a, 1.16 | yes | yes | `contractedProduct_trivial`, `pushforwardTorsor` in §1.16 |

The addition `additions/associated-coefficient-change-of-group.md`. AutomorphicBundles Layer 0
ends with `### 0.10`, and `0.11` is free; the two `§0.11` in that README stand after the name
ShimuraCompactifications in their sentences. The unit is stated for flat affine `G`, `G′` over
`S₀`, the generality of §0.4. Recomputed: `[[t, g′], v] = [[t, 1]·g′, v] = [[t, 1], ρ′(g′)v]`, so
the stated inverse is the inverse of `[t, v] ↦ [[t, 1], v]`, and it respects
`(t, g′) ∼ (tg, f(g)⁻¹g′)`; the non-example gives `[t·2, 2g′⁻¹v] = [t, 4g′⁻¹v]`; a short exact
sequence of finite locally free modules is locally split, so exactness survives `O_P ⊗ −` and
descends. It has a needs line, no record line and no source line, and its statement follows from
the sections it cites. AutomorphicBundles' `Suggested.lean` has no signature for §0.4, so none is
due. Nothing on main, at the open heads or at the pins states it. No remark.

Dependency check, as run:

    depcheck: 27 roadmaps, 118 edges, 0 problem(s)

## Suggested.lean: declarations, context and computed instances

No `variable` block: every binder is in the declaration's own signature. The elaborated types
recorded for this head agree with the README statements; no hypothesis is lost.

| declaration | README | context that matters | instances and values | result |
| --- | --- | --- | --- | --- |
| `IsProjConvex`, `IsProperlyConvex`, `coneProjectivization` | 1.2 | normed `V`; `normalizedRep f x = (f x.rep)⁻¹ • x.rep`, `0` off the chart | `V = 0`: no `f ≠ 0`, nothing convex; punctured disc: closure convex, set not | as README |
| `isProperlyConvex_iff_exists_convexCone` | 1.2 | `FiniteDimensional`, `Nontrivial V` | `Ω = ∅`: `C = ⊥`, both sides true; `dim 1`: point = `ℙ` of the open half-line; half-plane cone `{x₀ > 0, x₁ > 0}`: closure contains `±e₂`, closure of `Ω` contains a projective line, both sides false; double light cone: not a `ConvexCone` (S01), future light cone: both sides true | true |
| `IsSupportingHyperplane`, `face`, `IsExtremalPoint`, `IsStrictlyConvex` | 2.2, 2.3 | `frontier K`, `closure K` in `ℙ(V)` | `Δ` vertex `[e₀]`: forms `ax₁ + bx₂`, `a, b ≥ 0`, face the vertex; open edge: only `x₂`, face the closed edge; stadium `(1, 1)`: one line, face the top side | as README |
| `isLeast_normalizedRep_image_face` | 2.3 | `hK`, `hint`, `hf`, `hξ` | membership: a form in the relative interior of the cone of supporting forms exposes the face; lower bound: exposing `l` constant gives the whole image, else `l − l(ξ̃)f` is supporting; `dim V = 1`: frontier empty, vacuous | true |
| `isExtremalPoint_iff_mem_exposedPoints` | 2.3 | same | stadium junction: face a segment, not exposed; ball: both hold; uses injectivity of `normalizedRep f` on the chart | true |
| `isStrictlyConvex_iff_eq_of_segment_subset` | 2.3 | same, no `ξ` | `dim V = 1`: frontier empty, a segment is nonempty, both sides true; `dim V = 2`: frontier two points, both sides true; `Δ`: an edge refutes both | true |
| `singularValueGap` | 3.2 | `RCLike 𝕜`, `singularValues : ℕ →₀ ℝ` from `0` | `k = 0`: `log(σ₁/σ₁) = 0`; `k = d`: `log(σ_d/0) = log 0 = 0`; `k > d`: `log(0/0) = 0`; `d = 0`: all `0`; `diag(3, 1/3)`, `k = 1`: `log 9` | as README |
| `IsCartanExponents`, `exponentGap` | 3.2 | any `R`, `K`, `ϖ` | same shape as `TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow` (`Monotone a ∧ g ∈ doubleCoset (diagGL fun i ↦ ϖ ^ a i) …`); `diag(ϖ, ϖ⁻¹)`: `(−1, 1)`, `ν₁ = 2` | as README |
| `IsKAnosov`, `IsIntegralKAnosov` | 4.1 | `S : Group.Generators Γ ι`, `ι` arbitrary | `ℤ`, `diag(2, 1/2)`: `2|n| log 2`; `u_n`: `2 log σ₁`, `σ₁ = (|n| + √(n² + 4))/2`; junk `k`: bounded word length | as README |
| `isKAnosov_iff_of_generators` | 4.1 | `Finite ι`, `Finite κ` | `S = ` all of `ℤ` (infinite): length `≤ 1`, every `ρ` passes, so finiteness is needed and present; junk `k`: both sides "`Γ` finite" | true |
| `isIntegralKAnosov_iff_of_generators` | 4.1 | as above plus DVR data | `R = K = ℚ`, `ϖ = 1`: still true (C01) | true; C01 |
| `isKAnosov_conj_iff` | 4.1 | any `S` | `σ_i(hgh⁻¹) ∈ [σ_i/κ, κσ_i]`, gap moves by `≤ 2 log κ`; `k ≥ d`: both gaps `0`; `SL₂`, `h = diag(2, 1/2)`, `u_n ↦ u_{4n}` | true |
| `isIntegralKAnosov_conj_iff` | 4.1 | `hϖ₀`, `hϖ`, DVR | witness of the last Check of 4.1: `ν₁` goes `2 ↦ 4`, bound `4` | true |

## README targets: instances computed

| statement | instances and values | result |
| --- | --- | --- |
| Conventions witnesses | `SL₃`: `P_{α₁}` fixes `ℝe₁`; `diag(ϖ, ϖ⁻¹)`: `(−1, 1)`; `SL₂`: `λ(z)hλ(z)⁻¹ = [[a, z²b], [z⁻²c, d]]`, upper triangular; frame bundle: `c·(ηp)(e₁) ∧ ⋯ = χ(p)c·η(e₁) ∧ ⋯`, so the line is `det F`; `GL_n`: `⟨α, λ⟩ = μr` | sound |
| 1.1 | `n = 1`: `S(V)` two points, `ℙ(V)` one; open quotient map times identity is a quotient map | sound |
| 1.2 API | chart independence; closure of `C ∩ {f = 1}` is `C̄ ∩ {f = 1}` (`c_n/f(c_n) → x`); intersections claimed for `S(V)` only (in `ℙ(V)` two arcs of a line can meet in two pieces) | sound |
| 1.2 Checks | ball cone (S01); half-plane; punctured disc; `V = 0`; hemisphere in `dim 1` and `dim 2` | S01 |
| 2.1 | two vertices of `Δ`: hull in `Δ` empty | sound |
| 2.2, 2.3 | `Δ`, ball, stadium as in the table above; `frontier K = frontier K̄` since `int K = int K̄` for convex `K` | sound |
| 2.4 | `Aut(Ω)` closed (`gΩ ⊆ int Ω̄ = Ω`); `n` odd: `−g̃` has positive determinant and maps `K` to `−K`; discrete ⇒ properly discontinuous: `c ∈ [0, 1]`, `g(p ± εw) = ±εg(w) ∈ C̄`; `Γ_λ`: translations by `log λ·(2n₁ + n₂, n₁ + 2n₂)`, index `3`; `diag(λ, 1, 1)`: `log(x₂/x₁)` invariant | sound |
| 3.1 | `ϑ(P_{α₁})` fixes `span(e₂, e₃)`; orbit of the base pair has dimension `dim 𝔫⁺ + dim 𝔫⁻`; `Θ = ∅` | sound |
| 3.2 | `μ(g⁻¹) = d_𝔞(g·o, o) = ι(μ(g))`; `σ₁σ₂ = 1`, `σ₁² + σ₂² = 2 + n²`; realification: `s_{2k} = σ_k`, `s_{2k+1} = σ_{k+1}`; `gap_k = ν_k log q` | sound |
| 3.3 | `ι̂φ_t(s, +) = (s + t, −) = φ_{−t}ι̂(s, +)`; orbit space two points; finite group: empty flow space | sound |
| 4.1 | `(c/max(m, 1))|γ|_{S′} − C`; minors superadditive; conjugation witness | sound |
| 4.2, 4.3 | `[1 : y] ↦ [1 : y/4]`; `4^{s+1}·¼ = 4^s`, `‖e‖_{φ_{−t}(s,+)} = 4^{−t}‖e‖`; sheet `−`: `4^{−(s+1)}·4 = 4^{−s}`, `φ_{−t}(s, −) = (s + t, −)`; `E⁻` on the forward flow `4^{−t}`; agrees with GW12, Definition 2.10 | sound |
| 4.4 | `|tr| > 2`; `diag(e^{1/m}, e^{−1/m}) → 1` | sound |
| 5.1 | `(x_n|y_n)_p ≥ d(p, x_n) − d(x_n, y_n)`; `min(n, m) log 2`; `0`; `cosh d(i, i + n) = 1 + n²/2` | sound |
| 5.2 | `g·i ↦ ggᵀ` entrywise: `[[a² + b², ac + bd], [ac + bd, c² + d²]]`; `(i, eˢi) ↦ (1, diag(eˢ, e^{−s}))`, distance `√2·s`; `C′ = C ∩ closure(Hull)` | sound |
| 5.3, 5.4 | boost: component `(x₀ + x₁)/2 ≠ 0` on `B`; `diag(2ⁿ, 2ⁿ, 2^{−2n})[p : q : 1] → [p : q : 0]`; `2^k ≠ 3`; parabolic: core `B ∩ {p} = ∅` | sound |
| 6.1 | `g·diag(1, −1)·g⁻¹ = [[1, −2], [0, −1]]`; weights `±2` for `SL₂(ℝ)` | sound |
| 6.2 | `e^{ts} = λ(e^{−t/c})`; `E, H, F` weights `2, 0, −2` | sound |
| 7.1 | `β : M⁻¹ → M ⊗ L` is a section of `M² ⊗ L` | sound |
| 7.2 | `2B(λ, β^∨) = ⟨β, λ⟩B(β^∨, β^∨)`; `λ(z)hλ(z)⁻¹ = (λ·(hλh⁻¹)⁻¹)(z)·h`; `GL_n`: `χ_λ = det` on the span, the other `λ` gives `−deg(W/F)`; `O(2)`: `λ(z)rλ(z)⁻¹ = λ(z²)r` | sound |
| 8.1 | vortices: `n deg M ≤ nα`, `n > 0` only when `φ ≠ 0`; Abel summation both sides; `O(2)`: `α = 0`, `deg M = 0`; real cocharacters: `N_H(T) ∩ P(λ)` fixes `λ`, a centraliser element is moved into `N_H(T)` by `Z_{H⁰}(λ)`; dictionary: `deg(σ, λ) = −c·deg(E)(σ, χ_s)` and `⟨α, λ⟩ = −c⟨α, s⟩` turn `≤` into GGM09's `≥ 0` | sound |
| 9.1, 9.2 | extension classes `t·e`; sum of stable Higgs bundles of one slope is semisimple; `GL₁`: constant `φ`, `Pic(X × 𝔸¹) = Pic(X)` | sound; N01 |

Headline theorems of the README: the cone description (stated); the three face statements
(stated); independence of the generating set and conjugation invariance over `ℝ`, `ℂ` and a
discretely valued field (stated, four theorems); the comparison with the Cartan-projection
condition for `GL_d(ℝ)` (not statable, named in the module docstring with the missing carrier);
integral against real cocharacter tests and the `GL_n` slope criterion (not statable, named with
the missing carriers). No statable headline is absent. No declaration follows from the library in
one step, restates a definition or mirrors a Check (Mathlib's word-metric file at the pin has
`wordLength_mul_le` and `wordLength_inv`, not the comparison of two generating families).

## Verified sound

- Declarations read: 20 of 20 (12 definitions with bodies, 8 theorems). No `set_option`, no
  `lemma`, no sorry'd data, no `True`, no `#eval`; own namespace; every Lean name is in the
  README.
- Targets read: 24 of 24, with the Conventions, the scope section and the contracts.
- Locators opened in the texts this round: 30, in BV25 (11: Definitions 3.1–3.6, 3.8–3.10, 3.12
  and the remark after 3.1, pp. 21–22), GGKW17 (5: §2.2 and Definition 2.10, p. 14; Remarks
  1.6(a), p. 4; Definition 2.31, p. 22; Fact 2.18 as used on p. 20), BCGGO24 (4: §6.1 with (6.1),
  p. 38; the degree, p. 39; Definition 6.1, p. 39; Remark 6.6, p. 40), GGM09 (3: §2.6 and
  Definition 2.7, p. 9; Definition 2.9, p. 10), DGK24 (3: Definitions 1.9, 1.10, 1.11), Lan14
  (2: §1, p. 4; Theorem 1.1, p. 4), GW12 (1: Definition 2.10), Kha26 (1: §2.1, p. 7). All
  support what the README attributes to them.
- Checks and worked examples recomputed: every Check bullet with a computed value (about 60) and
  the Conventions witnesses; one false (S01).
- Supplier citations checked: 30 rows above.
- Pinned declarations: every Tau Ceti and Mathlib name of the supplier contracts was found at the
  pin in the namespace cited; the convention of `TauCeti.Cocharacter.parabolic` (conjugate
  `l(t)·g·l(t)⁻¹` extends over `t = 0`) is the one the Conventions state.
- Ownership: searched main and the open heads by object (properly convex sets, Anosov
  representations, Cartan projection, convex cocompactness, twisted pairs, α-stability,
  S-equivalence); no second owner; the eight comparison entries describe sections that exist.
- Policy: the change is the package folder with its one addition; no process words, pull-request
  numbers, machine paths, gaps or extraction line numbers in the README, the Lean file, the
  addition or `sources.toml`.

## Not verifiable

- CoarseGeometryOfGroupsDictionary is a board package under review, not on main and not an open
  pull request of the roadmap repository. Its ten cited sections were read at its latest review
  branch; their ids and statements may still move before either roadmap is ported.
- No Lean was run in this pass; the elaborated types are those recorded for this head.
- KLP17's use for representations with kernel (4.1, 4.3) rests on a companion paper that is not
  among the texts; only the attributions to Theorem 1.1 and Remark 1.2 were relied on from the
  earlier pass.
- BPS19, Tso26, Lab06, SS26, GWZ20, S16, Yu23, LWW26, KLM24, LR24 and GLW26 were not reopened
  this round; nothing cited to them changed since the earlier pass verified their locators,
  except the LWW26 page.
- The printed page numbers of the DGK24 and GW12 locators were not reread this round.

Source independence: 16 passages compared with 8 sources, none shared (formulas, standard names and one-line definitions apart); largest share GGKW17, about 20 of about 120 locators; contents compared with GGKW17: independent (its §2.2, §2.3, §2.1 and §2.5 feed 3.1, 3.2, 3.3 and 4.2–4.3 in another order, its §2.4 has no counterpart, and 4.1 and Layers 1–2 and 5–9 have none there).

Research link: Layers 3–4 are the definitions in which GGKW17 (2017), BPS19 (2019), GW12 and Tso26 state their theorems on Anosov representations; Layers 1–2 and 5 those of DGK24 and BV25 (2025); Layers 6–9 those of GGM09 and BCGGO24 (2024). Rests on the README's consumers list and the sources read.

## Source issues

- **Misprint** in BCGGO24 at Definition 6.1, p. 39: the source says a pair is stable when the strict degree inequality holds for every element of the subspace it names, zero included; it should be every nonzero element, since at zero both sides vanish; affects a stated result.
- **Gap** in Kha26 at §2.1, p. 7: the source says a quotient is convex cocompact when the closed unit neighbourhood of its convex core is compact; it should also require the hull of the limit set to be nonempty, or a parabolic cyclic group qualifies; affects nothing.
- **Error** in Lan14 at Theorem 1.1, p. 4: the source says the map from the moduli functor to the moduli scheme is a bijection at geometric points; it should be a bijection on S-equivalence classes, since a non-split semistable extension and its graded object have one image; affects a stated result.

## For the human reviewers

- Scope: a dictionary of definitions; it proves no research theorem (README Summary). The definitions are those of refereed papers (GW12, GGKW17, BV25, BCGGO24); GGM09, source of Layers 7–8, is an arXiv preprint (README References).
- Ordering: ten sections of CoarseGeometryOfGroupsDictionary are cited, and that roadmap exists only as a board package still under review.
- Licence: all 20 entries of `packages/HigherTeichmullerTheoryDictionary/sources.toml` are open-repository (arXiv) copies; nothing unsettled.
- Not tested: nothing; GGKW17, the source with the largest share of locators, was read with its table of contents.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "32f0e22e3c29dfd9ca19ab7e00774c5eeb4ad568", "job": "RT-HigherTeichmullerTheoryDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->

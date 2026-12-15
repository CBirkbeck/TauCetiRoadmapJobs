# Review of HigherTeichmullerTheoryDictionary (pull request #6376 at 503f28b)

**Verdict:** accepted

**Summary.** No statement of the README or of `Suggested.lean` was found false, vacuous, overclaimed or without an owner. The sampled locators hold at the text, the Checks recomputed agree, and the supplier citations, including the new AutomorphicBundles §0.11, state what is used. Three small corrections remain: one sentence of 3.2 uses `gap_k` where it is not defined, one sentence of the description is contradicted by the AutomorphicBundles change, and AutomorphicBundles' own lists do not record the addition.

## C01 — 3.2 writes `gap_k(g) = ν_k(g)·log q` for `g ∈ GL_d(F)`, where `gap_k` is undefined

3.2 defines `gap_k` only for `𝕜 = ℝ` or `ℂ`, through Mathlib's singular values of `Matrix.toEuclideanLin g`, so over the fraction field `F` the left side has no meaning. The locator given, GGKW17, Remarks 1.6(a), p. 4 (GGKW17 lines 182–186), says only that the Cartan projection is defined over a non-archimedean local field; it gives no formula. The identity is true once a norm is fixed: with `|ϖ| = q⁻¹` and the sup norm on `F^d`, `g` has singular values `q^{−a_i}`, so `log(σ_k/σ_{k+1}) = (a_k − a_{k−1})·log q`. Smallest change: replace the sentence with "When `F` is a local field whose residue field has `q` elements and `|ϖ| = q⁻¹`, the singular values of `g` for the sup norm on `F^d` are `q^{−a_0} ≥ ⋯ ≥ q^{−a_{d−1}}`, so `log(σ_k/σ_{k+1}) = ν_k(g)·log q`. GGKW17, Remarks 1.6(a), p. 4, notes that the Cartan projection is also defined over such fields."

## C02 — The description says the pull request changes no file outside the roadmap folder, but it changes `TauCetiRoadmap/AutomorphicBundles/README.md`

The last clause of the description's validation paragraph says that no path outside the roadmap folder changes, so a reader of the description would not look for a change to another roadmap. The head adds 52 lines to `TauCetiRoadmap/AutomorphicBundles/README.md` (the new §0.11), which the paragraph before it announces as a supplier addition. Smallest change: "outside the roadmap folder the diff changes only `TauCetiRoadmap/AutomorphicBundles/README.md`, where it adds §0.11".

## C03 — AutomorphicBundles' lists do not record §0.11: no consumer entry, and §1.1a missing from its supplier table

The new §0.11 needs SchemeAndStackFoundations §1.1a (`TauCetiRoadmap/AutomorphicBundles/README.md` line 576), but the SchemeAndStackFoundations row of AutomorphicBundles' `## Exact supplier contracts` table names §§1.1, 1.15–1.16, 1.22–1.23, 2.6, 2.18 and 4.8–4.9 only. Its `## Downstream consumers` has no entry for this roadmap, which uses 0.4 and 0.11 in 7.1, 7.2 and 8.1. Layer 0's `### Dependencies` already names SchemeAndStackFoundations Layer 1, so nothing is needed there. Smallest change, in AutomorphicBundles' README:

- after the SchemeAndStackFoundations row of the supplier table, the row

  ```text
  | SchemeAndStackFoundations §1.1a | effective descent of affine morphisms, for `P ×^G G′` in 0.11 |
  ```

- at the end of `## Downstream consumers`, the item

  ```text
  - **HigherTeichmullerTheoryDictionary** (7.1, 7.2, 8.1) uses 0.4 and 0.11 for the vector bundle
    of a twisted pair, extension of its structure group and the subbundles given by parabolic
    reductions.
  ```

## N01 — The `Suggested.lean` docstring could name LieGroups' planned carriers for the 4.1 comparison

The docstring explains that the comparison of 4.1 is not statable because Tau Ceti has no Cartan involution datum, Iwasawa datum or `KAK` decomposition of a Lie group. That is accurate, but LieGroups on main declares `CartanInvolution`, `IwasawaData` and `kakDecomposition` in `TauCetiRoadmap/RepresentationTheory/LieGroups/Suggested.lean` (lines 452, 477 and 569), and this file may not import another roadmap's module. One clause saying so ("LieGroups Layer 9 declares them in its own `Suggested.lean`, which this file cannot import") would show the reader where the carrier is planned and why it is still unavailable here.

## Questions for the author

- 8.1 lets `Z_V` contain cocharacters of `Z` that `H` does not fix, so for `H = O(2)`, `V = 0`, the trivial bundle is α-stable (the O(2) Check), though its automorphism group `O(2)` is infinite modulo the centre `{±1}`. Is that intended for disconnected `H`? If the stable points of 9.2 should have finite automorphism groups modulo the centre, `Z_V` would be taken inside `X_*(Z)^H`. If the choice is deliberate, a sentence beside the O(2) Check would settle it.
- The merge-order paragraph puts #4629 (StringOrientation) before #6372. The README cites no StringOrientation section. Why must #4629 merge first?

## Verified sound

| statement | instances tried | values computed, README side | values computed, other side | result | change |
|---|---|---|---|---|---|
| 1.1 | chart `A_f`, `f = e₁*` on `ℝ²` | `[x : y] ↦ y/x` on `ℙ¹ ∖ {[e₂]}`; `S_f`, `S_{−f}` both onto it | half-circles `x > 0`, `x < 0` each map bijectively by `y/x` | agrees | none |
| 1.2, headline 1 | cone description; punctured disc | closure convex in chart, set not convex, so not properly convex | segment `(−½,0)`–`(½,0)` meets the centre; `ℙ(C)`, `C̄` salient, convex in every chart | agrees; `V = 0` fails, Lean has `[Nontrivial V]` | none |
| 2.1 | hull in `Δ` of two vertices | empty | the edge lies in `∂Δ` and `Δ` is open | agrees | none |
| 2.2 | supporting lines of `Δ` at `[e₀]` | `ker(a x₁ + b x₂)`, `a, b ≥ 0` not both zero | `x₁, x₂ ≥ 0` on `Δ̄`, zero set inside `∂Δ` | agrees | none |
| 2.3, headline 2 | stadium junction `(1, 1)` | face is the top side; extreme, not extremal | only supporting line `y = 1`; `K̄ ∩ {y = 1}` is `[(−1,1),(1,1)]`; endpoint, not exposed | agrees with `isExtremalPoint_iff_mem_exposedPoints` | none |
| 2.4 | `Γ_λ` divides `Δ`; `diag(λ,1,1)` does not | translations `(2n₁+n₂, n₁+2n₂)`, index 3 | log-coordinates give the same lattice; cyclic quotient not compact | agrees | none |
| 3.1 | `SL₃`, `Θ = {α₁}` | transverse iff line not in plane; meet `S(GL₁ × GL₂)`, else Borel | block computation of the two stabilisers | agrees | none |
| 3.2 | `gap_1(u_n)` | `2 log\|n\| + o(1)` | `σ₁σ₂ = 1`, `σ₁² + σ₂² = 2 + n²`, `σ₁ = (\|n\| + √(n²+4))/2` | agrees | none |
| 3.2 (C01) | `gap_k = ν_k log q` over `F` | stated with no norm | with `\|ϖ\| = q⁻¹`, singular values `q^{−a_i}`, ratio `q^{ν_k}` | true only for an unstated norm: C01 | C01: state the norm and `\|ϖ\| = q⁻¹` |
| 3.3 | flow space of `ℤ` | `ι̂ φ_t = φ_{−t} ι̂`; orientation | `ι̂(s) = −s`, `φ_t(s) = s + t`: `−s − t` both sides | agrees | none |
| 4.1, headline 3 | conjugation over `F` | `hgh⁻¹ = [[ϖ, ϖ⁻² − 1], [0, ϖ⁻¹]]`, `ν₁ = 4` against `2` | product recomputed; `v(det) = 0`, `a₀ = −2` | agrees, moves by at most 4 | none |
| 4.1, headline 3 | change of generators | constant `c/max(m, 1)` | `\|γ\|_{S′} ≤ m\|γ\|_S`; `m = 0` only for trivial `Γ` | agrees with `isKAnosov_iff_of_generators` | none |
| 4.1, headline 3 | conjugation over `ℝ`, `ℂ` | each gap moves by at most `2 log κ` | `σ_i(AB) ≤ ‖A‖ σ_i(B)` both ways | agrees with `isKAnosov_conj_iff` | none |
| 4.3 | `ρ(1) = diag(2, 1/2)` on the flow space of `ℤ` | norm `4^s` times fixed norm; contraction `4^{−t}` | equivariant norms recomputed; `A = 1`, `a = 2 log 2` | agrees | none |
| 4.4 | locus in `Hom(ℤ, SL₂(ℝ))` | `\|tr ρ(1)\| > 2` | hyperbolic: gap `≥ 2\|n\| log\|λ\|`; parabolic or elliptic: `O(log\|n\|)` | agrees | none |
| 5.1 | `Γ = ⟨z ↦ 2z⟩` on `ℍ²` | `(2ⁿi \| 2ᵐi)_i = min(n, m) log 2` | `d(i, 2ⁿi) = \|n\| log 2` along the imaginary axis | agrees | none |
| 5.2 | `ℍ²` into determinant-one real positive matrices | `g·i ↦ ggᵀ`; distances times `√2` | `eˢi ↦ diag(eˢ, e^{−s})`, `‖diag(s, −s)‖_F = √2 s` | agrees | none |
| 5.4 | parabolic cyclic subgroup of `PO(2,1)` | core empty, not convex cocompact; empty `C` qualifies in DGK24 Cor. 4.10 | `Λ^orb = {p}`, hull in `B` empty, `Λ^con = ∅` | agrees; source gap below | none: the README already requires `C` nonempty |
| 6.1 | isotropy datum of `SL₂(ℝ)` | `H = SO₂(ℂ)`, weights `±2` on `𝔭^ℂ`; Higgs field `[[0, β], [γ, 0]]` | `Ad diag(z, z⁻¹)` on symmetric traceless matrices | agrees | none |
| 6.2 | sign of `P_s` against `P(λ)` in `SL₂` | `λ = diag(z, z⁻¹)` upper; `s = diag(1, −1)` lower | entries `z²g₁₂` and `e^{2t}g₁₂` | agrees | none |
| 7.2 | `O(2)`, `λ = id` | `λ(z) r λ(z)⁻¹ = λ(z²) r`, `P(λ) = SO(2)` | `r λ(z)⁻¹ r⁻¹ = λ(z)` | agrees | none |
| 7.2 | `GL_n`, `λ = diag(z·1_r, 1)` | `χ_λ` the determinant on the first block, degree `deg F` | trace form: `B(λ, μ) = Σ_{i ≤ r} μ_i` | agrees | none |
| 8.1, headline 4 | `GL_n` adjoint against slope semistability | Abel-summation identity | recomputed `Σ (a_j − a_{j+1})(deg F_j − μj) + a_n(deg W − μn)` | agrees | none |
| 8.1 | vortices, weight one | semistable iff `deg M ≤ α` for `φ ≠ 0` | only `λ = n > 0` are test pairs | agrees | none |
| 8.1 | BCGGO24 stable clause at `s = 0` | no pair would be stable | `0 ∈ i𝔨^ℝ_ρ`; `0 > ⟨α, 0⟩` false | agrees; source gap below | none: the README already notes `s = 0` |
| 9.2 | `GL₁` adjoint | `Z_V` everything; stable iff `deg M = α` | weight `0`, every cocharacter acts trivially | agrees | none |
| AutomorphicBundles §0.11 | inverse formula and non-example | `[t·2, 2g′⁻¹v] = [t, 4g′⁻¹v]` | correct inverse sends `(t·2, g′/2)` and `(t, g′)` both to `[t, g′v]` | agrees | none in the unit; its lists: C03 |
| Downstream consumers | Hilbert metric is half | `d_Ω = ½ log` of cross ratio | ProbabilisticAndMetricNumberTheoryPartII §3.3: `log(β/α)` is the full cross-ratio log | agrees | none |

- Source locators checked against the text: 93, in 14 sources (BV25, DGK24, GW12, GGKW17, BPS19, KLP17, Kha26, GGM09, BCGGO24, Lan14, Tso26, SS26, GWZ20, Yu23), covering the 15 seeded targets and Layer 4.
- README Checks recomputed: about 45; adversarial rows above: 28.
- `Suggested.lean` elaborates with `sorry` as the only warning (8 theorems), 20 declarations, every Lean name in the README.
- `#check @name` on all 20 declarations in one file: each elaborated type carries the binders of its README statement (`[FiniteDimensional ℝ V]`, `[Nontrivial V]`, `[Finite ι] [Finite κ]`, the discrete valuation ring hypotheses); nothing dropped.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `exact?`) on a copy: none of the 8 theorems closes.
- Library names cited from Mathlib and Tau Ceti: 56 resolved at the pins (54 by `#check`, the two from `TauCeti/AlgebraicGeometry/GroupScheme/ContractedProduct.lean` in the source).
- Supplier and comparison sections read: 53, in 16 roadmaps.
- Dependency check: `depcheck: 28 roadmaps, 118 edges, 0 problem(s)`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 2.4, 3.3, 4.1–4.2, 5.1–5.2 | CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 2.1, 2.2, 3.1, 3.2, 3.3, 4.1, 4.3 | yes, at the head of #6372 | yes | listed first in the merge order; its line 43 hands Anosov representations here |
| 5.4 | CoarseGeometryOfGroupsDictionary §2.1 | yes, at the head of #6372 | yes | quotient-cocompact means compact orbit space with the quotient topology; 5.4 applies it to `Γ` on the nonempty core |
| 3.1, 3.2 | RealSemisimpleLieGroups Conventions, §§3.3, 4.2–4.4, 5.4, 5.5 | yes | yes | `P_Θ = Q_{Π∖Θ}` matches its `Q_{Π′}` indexing |
| 6.1 | RealSemisimpleLieGroups §5.4 and its Checks | yes, on main | yes | maximal compact subgroups are the conjugates of `K`; its `ℂˣ` Check gives two data fixing `U(1)`, only transpose-inverse algebraic, as 6.1 says |
| 3.1, 3.2, 6.1 | LieGroups §§7.6–7.7, Layer 9 (§§9.2, 9.4, 9.5) | yes | yes | §9.5 identifies `KAK` with the singular value decomposition |
| 4.4, 6.1 | SurfaceGroupCharacterVarieties §§4.2, 5.1, 5.3 | yes | yes | `pointwiseTopology`; `K = G^ℝ ∩ O(N)` |
| 2.2 | ConvexAnalysisAndDuality §1.1 | yes | yes | `exists_support_of_mem_frontier`, transported by an inner product on the chart |
| 5.2 | CATZeroSpaces §§3.1, 6.1, 6.3 | yes | yes | §6.3 is complex; real determinant-one image is geodesically convex |
| 7.1, 7.2, 9.1, 9.2 | SchemeAndStackFoundations §§1.1, 1.1a, 1.15, 1.16, 1.18, 1.23, Layer 3, §§3.3, 3.7 | yes | yes | `qcoh_fpqc_descent`, `IsTorsor`, `picEquiv`, `pushforwardTorsor`, `IsCategoricalModuliSpace`, `IsUniform`, `vectorBundleDegree` |
| 7.1, 7.2, 8.1 | AutomorphicBundles §0.4 | yes | yes | descent datum `(t, v) ∼ (tg, ρ(g)⁻¹v)` matches the right action of Conventions |
| 7.1, 7.2, 8.1 | AutomorphicBundles §0.11 | yes, added here | yes | end of Layer 0, next free id, no record line; lists: C03 |
| 6.2, 7.2 | ReductiveGroups §§6.1, 7.3 | yes | yes | reductive groups; parabolic subgroups and Levi decompositions |
| 3.1, 4.3 | SmoothBundlesConnections B1.4 | yes | yes | `G/H` for a closed subgroup, with its principal bundle |
| Downstream consumers | ProbabilisticAndMetricNumberTheoryPartII §3.3 | yes | yes | comparison only |
| Downstream consumers | FuchsianOrbifoldsPartII §§0.1–0.2; CoarseGeometryOfGroupsDictionary §5.1; RealSemisimpleLieGroups §5.3 | yes | yes | comparisons; the two limit sets are distinguished correctly |
| Downstream consumers | EndoscopicTransferAndUnitaryTraceComparison §§3.6, 3.7, 3.18a; AutomorphicSpectralTheory §6.22b | yes | yes | comparisons; descriptions match the sections |
| Downstream consumers | CountingBundlesAndHallAlgebrasOfCurves §7.3; TopologicalMirrorSymmetryForHitchinSystems §3.1 | yes | yes | comparisons; coprime stable loci |

Downstream use: `ρ : Γ → GL_d(ℝ)` is `k`-Anosov (Tso26, Definition 2.3; LWW26, KLM24, LR24 through 4.1), 5 clauses: finitely generated `Γ` with a finite generating family → Mathlib `Group.Generators` with `[Finite ι]`; word length → Mathlib `Group.Generators.wordLength` (CoarseGeometryOfGroupsDictionary §1.4); homomorphism → Mathlib `Γ →* GL (Fin d) 𝕜`; `gap_k` → 3.2 `singularValueGap` on Mathlib `LinearMap.singularValues`; linear lower bound with `c > 0`, `C ≥ 0` → 4.1 `IsKAnosov`. In Lean: stated and elaborated in `Suggested.lean`.

Downstream use: an `L`-twisted `G^ℝ`-Higgs bundle is α-polystable (BCGGO24, Definition 6.1; GLW26, SS26), 10 clauses: curve `X` → SchemeAndStackFoundations Layer 3; `L` → Tau Ceti `InvertibleSheaf`; `G^ℝ` → SurfaceGroupCharacterVarieties §5.1; `(H, 𝔭^ℂ)` → 6.1; `H`-torsor → SchemeAndStackFoundations §1.15; `φ` → 7.1 with AutomorphicBundles §0.4; `λ`, `P(λ)`, `L(λ)`, `V(λ)`, `V(λ)⁰` → 6.2 with Tau Ceti `TauCeti.Cocharacter.parabolic`, `TauCeti.Cocharacter.levi`; reduction and subbundle of sections → 7.2, 8.1 with AutomorphicBundles §0.11; `deg(σ, λ)` → 7.2 with Tau Ceti `LineBundleClass.eulerDegree` and ReductiveGroups §7.3; `α`, `⟨α, λ⟩` and the three conditions → Conventions, 8.1. In Lean: not statable, as the docstring says; AutomorphicBundles §0.4 has no Lean form and the pinned Tau Ceti has no vector bundle associated with a group-scheme torsor.

Downstream use: `Ω ⊆ ℙ(V)` is divisible (BV25, §3.1), 4 clauses: properly convex open `Ω` → 1.2 `IsProperlyConvex`; `Aut(Ω) ⊆ PGL(V)` → 2.4 with Mathlib `Matrix.ProjGenLinGroup` and Tau Ceti `Matrix.ProjGenLinGroup.instTopologicalSpacePGL`; properly discontinuous → Mathlib `ProperlyDiscontinuousSMul`; cocompact → CoarseGeometryOfGroupsDictionary §2.1. BV25's freeness is left to the consumer, as 2.4 says.

Overlap check: read CoarseGeometryOfGroupsDictionary (#6372), RealSemisimpleLieGroups, LieGroupsPartII, BallQuotientsAndComplexHyperbolicLattices and CATZeroSpaces. Shared: limit sets (CoarseGeometryOfGroupsDictionary §5.1 owns those of convergence actions; this roadmap's 5.1 limit set of metrically proper actions is a different object, kept apart in Downstream consumers, and #6372's README lines 43 and 1165 hand Anosov representations and convex cocompactness here); the Cartan projection is RealSemisimpleLieGroups §5.5's vector-valued distance, owned there and cited; `KAK` is LieGroups Layer 9's, cited. No other roadmap on main or in an open pull request plans Anosov representations, properly convex sets, twisted pairs or α-stability.

Source independence: 93 locators and 7 further passages (3.3 against GGKW17 §2.1.3; 5.4 against DGK24 Definitions 1.9–1.11; 2.4 against BV25 Definitions 3.10–3.12; 8.1 against GGM09 Definition 2.9 and BCGGO24 Definition 6.1; 9.1 against Lan14 §1; 5.2 against Kha26 §2.1; the `IsKAnosov` docstring against Tso26 Definition 2.3) compared with 14 sources, none shared beyond forced formulas and hypothesis lists; largest share GGKW17, 24 of about 134 locators; contents compared with GGKW17 §§1–7: independent (Layer 3 reorders its §§2.1–2.3 and omits §2.4; Layers 1–2 and 5–9 rest on other sources).

Research link: Layers 3–4 and 6–9 give the definitions in which Guichard–Labourie–Wienhard (2026) state Θ-positivity and Bradlow–Collier–García-Prada–Gothen–Oliveira (2024) the general Cayley correspondence; Layers 1–2 those of Blayac–Viaggi (2025) on divisible convex sets. Rests on the README's Downstream consumers and on BCGGO24 §§5–6 and BV25 §3.1, read.

## Not verifiable

- none

## Source issues

- **Gap** in DGK24 at Corollary 4.10, pp. 27–28 (DGK24 line 1467): the source says Γ acts cocompactly on some closed convex subset `C` of `Ω`; it should require `C` nonempty, since for a parabolic cyclic subgroup of `PO(2,1)` and `C = ∅`, parts (2) and (3) fail (`Λ^con = ∅`, `Λ^orb = {p}`); affects 5.4, which adds the condition.
- **Gap** in BCGGO24 at Definition 6.1, p. 39 (BCGGO24 line 1974): the source says the stable inequality holds for any `s ∈ i𝔨^ℝ_ρ`, which includes `s = 0`, where it reads `0 > 0`; it should range over nonzero `s`; affects the dictionary of 8.1, which notes it.
- **Gap** in Kha26 at §2.1, p. 7 (Kha26 line 332): the source says the quotient is convex cocompact when the closed 1-neighbourhood of the convex core is compact; for a parabolic cyclic group the core is empty, so the condition holds vacuously; it should require a nonempty hull or a non-elementary group; affects 5.2, which adds nonemptiness.

## For the human reviewers

- none

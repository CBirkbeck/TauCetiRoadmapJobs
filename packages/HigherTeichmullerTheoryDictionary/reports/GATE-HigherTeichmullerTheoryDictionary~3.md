# GATE-HigherTeichmullerTheoryDictionary~3: answers to human review

Head `7263ed5`. This round answers one comment: roy7, comment-7777548159, an AI-assisted review at
`7263ed5069`. It reports no defect and lists three things it did not check. It makes eight points:
H01–H03 are the unchecked items and H04–H08 are its claims. I ran each unchecked item and verified
each claim at the head. Nothing needed repair, so this round commits nothing and the head stays at
`7263ed5`.

## H01 (roy7) — answered: question

At `7263ed5`, `lake build TauCetiRoadmap.HigherTeichmullerTheoryDictionary.Suggested` ends with
"Build completed successfully (5660 jobs)" and reports no error. The only warnings are eight
`declaration uses 'sorry'`, at lines 92, 127, 137, 147, 206, 213, 221 and 229 of
`TauCetiRoadmap/HigherTeichmullerTheoryDictionary/Suggested.lean`: one for each of the eight
headline theorems and none on a `def`.

## H02 (roy7) — answered: question

I checked the locators in the "Locators" table below against the arXiv versions that README
`## References` lists; all 20 listed sources are covered. Each label is where the README puts it,
with the README's printed page (the two KLP17 locators are on page 8 of the arXiv file, which has no
printed number at that point), so no locator changes.

## H03 (roy7) — answered: question

At the worktree's pins (Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti
`f98bd9c3c208db35fc8f57a4d28b8c152fb83008`), 97 `#check` commands elaborate with no error: 75
library names that the README or `Suggested.lean` uses, 2 instance queries (`IsTopologicalGroup`
and `T3Space` on `Matrix.ProjGenLinGroup (Fin 2) ℝ`), and the 20 `Suggested.lean` declarations.
Two more names are in Tau Ceti `TauCeti/AlgebraicGeometry/GroupScheme/ContractedProduct.lean`,
which has no built olean, so I found them in its source:
`CategoryTheory.Sheaf.Torsor.contractedProductScheme` (line 104) and
`TauCeti.GroupScheme.pushforwardTorsor` (line 229); the "Names at the pins" table records the
semantics the README attributes to the names.

## H04 (roy7) — already satisfied: README `## Scope and ownership` and `## Exact supplier contracts`

Every cross-roadmap section the README cites exists on main at `8cfa2e6e3`, or, for
CoarseGeometryOfGroupsDictionary, at the head of open pull request #6372, and states what the README
uses ("Supplier citations" table). The overlap report, computed from main and 342 open roadmap
pull requests, lists no pull request that changes this roadmap, drops a cited id, or adds the same
id, and a grep of main for this roadmap's objects found only unrelated uses.

## H05 (roy7) — already satisfied: README Conventions, 2.4, 3.2, 4.1–4.3, 8.1, 9.1 (Checks and Examples)

Each Check the review lists recomputes to the value the README states (values in the "Adversarial
pass" table). For example, `diag(8, 2, 1)` has `gap₁ = log 4` and `gap₂ = log 2`, which `g⁻¹` swaps
(4.1, line 737), and `hgh⁻¹ = [[ϖ, ϖ⁻² − 1], [0, ϖ⁻¹]]` has exponents `(−2, 2)` and `ν₁ = 4` (4.1,
line 743).

## H06 (roy7) — already satisfied: README 9.1, lines 1500–1512, and 8.1, real-cocharacter item

The `GL_n` graded-pair argument holds: equality in the Abel-summation identity at every jump gives
`deg F_j = μj`, and preimages of `φ`-invariant subbundles of `F_j/F_i` are `φ`-invariant. The
disconnected-`H` route holds as well: the limit `g₀` centralises `s`, conjugacy of maximal tori in
the connected `Z_{H⁰}(s)` puts `g₀` in `N_H(T)`, and on `H = O(2)`, `V = 0` it gives `P(0) = O(2)`
and `P(λ) = SO(2)` for `λ ≠ 0`.

## H07 (roy7) — already satisfied: `TauCetiRoadmap/HigherTeichmullerTheoryDictionary/Suggested.lean`, all 20 declarations

The elaborated types from `#check @name` for all 20 declarations match the README's names,
binders and argument order. None of the eight theorems fails on the degenerate and boundary inputs
in the "Adversarial pass" table.

## H08 (roy7) — already satisfied: `TauCetiRoadmap/AutomorphicBundles/README.md` §0.11

`c_f[tg, v] = [[t, 1], ρ′(f(g))v]` equals `c_f[t, ρ′(f(g))v]`, so `c_f` is well defined under §0.4's
convention `(t, v) ∼ (tg, ρ(g)⁻¹v)`, and so is its inverse. In the non-example over `ℚ`, the two
values are `[t, 4g′⁻¹v]` and `[t, g′⁻¹v]`, which differ because `4 ≠ 1`.

## Locators

| source | locators checked (README place) | printed page found | witness |
| --- | --- | --- | --- |
| GGKW17 | Theorem 1.3, Remarks 1.6(a) p. 4; §2.1.3 p. 12; Fact 2.4 p. 13; Def. 2.10 p. 14; Example 2.13 p. 15; §2.3.1, (2.6) p. 16; Example 2.17, (2.9) p. 17; Def. 2.25 p. 20; Remark 2.29 p. 21; §2.5.2, Def. 2.30 p. 22; Def. 2.33, Fact 2.34, §2.5.3 p. 23 | all as cited | GGKW17 lines 151, 182, 549, 590, 650, 669, 763, 754, 797, 793, 917, 999, 1025, 1016, 1054, 1078, 1085 |
| GW12 | §2.1, Def. 2.2 p. 11; Remark 2.4, Def. 2.6 p. 12; Theorem 2.9, Def. 2.10, Remark 2.11 p. 13; Lemmas 3.1, 3.3, Cor. 3.4 p. 14; Theorem 5.3 p. 26; Theorem 5.13 p. 28 | all as cited | GW12 lines 471, 488, 528, 540, 569, 580, 590, 605, 618, 622, 1177, 1296 |
| BPS19 | §3.1, (3.2) p. 7; Remarks 3.4, 3.5 p. 8; Prop. 4.5 p. 20; Prop. 4.9 pp. 21–22; §8.5, Theorem 8.4 p. 46 | all as cited | BPS19 lines 301, 313, 334, 343, 1037, 1091, 2249, 2265 |
| DGK24 | Def. 1.1, Remark 1.2, Example 1.3 p. 4; Defs. 1.9–1.11 p. 7; Examples 1.12–1.13 p. 8; (2.1) p. 16; Lemma 3.1 p. 19; Example 4.1 pp. 24–25 | all as cited | DGK24 lines 143, 154, 157, 279, 288, 295, 313, 317, 660, 778, 1319 |
| BV25 | Defs. 3.1, 3.5 p. 21; Defs. 3.8, 3.10, 3.12 p. 22 | all as cited | BV25 lines 828, 851, 865, 881, 894 |
| GGM09 | Lemma 2.5 p. 7; Defs. 2.7, 2.8 p. 9; Def. 2.9 p. 10; (3.23), Def. 3.1 p. 24; Remark 3.2, Theorem 3.4, Remark 3.5 p. 25 | all as cited | GGM09 lines 274, 363, 405, 410, 1085, 1091, 1099, 1127, 1129 |
| BCGGO24 | Theorem B p. 4; Defs. 5.1, 5.2, Example 5.3 p. 33; (6.1) p. 38; Def. 6.1 p. 39; Remark 6.6 p. 40 | all as cited | BCGGO24 lines 147, 1667, 1674, 1688, 1951, 1971, 2012 |
| KLP17 | Theorem 1.1, Remark 1.2 pp. 8–9 | page 8 of the arXiv file, no printed number there | KLP17 lines 297, 309 |
| Tso26 | §2.1 p. 3; Def. 2.3 p. 4 | as cited | Tso26 lines 148, 167 |
| Kha26 | §2.1, limit set and convex cocompactness, p. 7 | as cited | Kha26 lines 325, 333 |
| Lan14 | §1, Jordan–Hölder filtration, p. 4; Theorem 1.1 p. 4 | as cited | Lan14 lines 116, 141 |
| SS26 | §2.4.3, Def. 2.26 p. 17 | as cited | SS26 line 795 |
| Lab06 | §2.0.7 pp. 9–10 | as cited | Lab06 line 358 |
| GWZ20 | Defs. 7.1(b), 7.1(c) p. 42; Def. 7.4 p. 43 | as cited | GWZ20 lines 2236, 2242, 2284 |
| S16 | §6 p. 22 | as cited | S16 line 1731 |
| Yu23 | §3.2.3 p. 16 | as cited | Yu23 line 771 |
| LWW26 | §1 p. 5, Borel Anosov subgroups | as cited (running head on page 5) | LWW26 lines 178, 229 |
| LR24 | §1 p. 3, item (10) | as cited | LR24 line 111 |
| KLM24 | abstract p. 1 | as cited | KLM24 line 9 |
| GLW26 | abstract p. 1, §1 | as cited | GLW26 lines 8, 16 |

## Names at the pins

| name | where | what the README relies on | at the pin |
| --- | --- | --- | --- |
| `LinearMap.singularValues` | Mathlib | zero-indexed, `0` beyond `finrank` | `ℕ →₀ ℝ`; `singularValues_of_finrank_le` gives `0` |
| `ConvexCone` | Mathlib | no pointedness, so `⊥` is a cone | `⊥ = ∅` (`coe_bot`) |
| `Projectivization.mk_eq_mk_iff_of_norm_eq_one` | Tau Ceti | unit representatives are equal or antipodal | as stated |
| `Projectivization.normalizedRep`, `linearProjectionDomain` | Tau Ceti | `(f x.rep)⁻¹ • x.rep`, on the complement of `ℙ(ker f)` | as stated |
| `Projectivization.instContinuousSMul`, `instContinuousSMulPSL` | Tau Ceti | continuous linear action | as stated |
| `Matrix.ProjGenLinGroup.isOpenQuotientMap_mk`, `mulActionOfGL` | Tau Ceti, Mathlib | quotient topology on `PGL`, action on `ℙ` | as stated; `Projectivization.PGL.mk_smul_mk` agrees |
| `TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow` | Tau Ceti | DVR, fraction field, irreducible `ϖ`; the double-coset shape of `IsCartanExponents` | same shape |
| `TauCeti.Cocharacter.parabolic_inf_oppositeCocharacter`, `levi_oppositeCocharacter` | Tau Ceti | `P(λ) ∩ P(−λ) = L(λ)` | as stated |
| `BialgHom.parabolic_powCocharacter`, `levi_powCocharacter` | Tau Ceti | invariance under `λ ↦ λⁿ` | `0 < n` and `n ≠ 0` respectively, as the README says |
| `Group.Generators.wordLength_inv`, `normedGroup` | Mathlib | symmetric word length; `normedGroup` a `def` | as stated |
| `Subgroup.limitSet` | Tau Ceti | `Subgroup PSL(2, ℝ) → Set (OnePoint ℝ)` | as stated |
| `TauCeti.instIsCATZeroSpace` | Tau Ceti | inner product spaces are CAT(0) | as stated |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layers 3–5 | CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 2.1, 2.2, 3.1, 3.2, 3.3, 4.1, 4.3, 5.1 | yes (head of #6372) | yes | §1.4 gives `|g|_Q ≤ M|g|_P`, `M = max |P.val i|_Q`; §3.1 Checks give `log(1 + √2)`; §3.3 gives Rips ⇒ Gromov for geodesic spaces; §5.1 gives accumulation points; it defers Anosov representations and convex cocompactness to this roadmap |
| Conventions, 3.1, 3.2, 6.1 | RealSemisimpleLieGroups §§3.3, 4.2–4.4, 5.3–5.5 | yes (main) | yes | `Q_∅ = P`, `dynamicalParabolic`, irreducible isotropy for simple noncompact `𝔤₀`, `d_𝔞` |
| 3.2, 6.1 | RepresentationTheory/LieGroups §§7.6, 7.7, 9.2, 9.4, 9.5 | yes (main) | yes | complexification and its algebraic realization; `CartanInvolution`, `IwasawaData`, `kakDecomposition` (KAK as the SVD for `GL_d`) |
| 4.4, 6.1 | SurfaceGroupCharacterVarieties §§4.2, 5.1, 5.3 | yes (main) | yes | `pointwiseTopology`; real reductive data; Cartan-compatible realizations |
| 2.2 | ConvexAnalysisAndDuality §1.1 | yes (main) | yes | `exists_support_of_mem_frontier` |
| 5.2 | CATZeroSpaces §§3.1, 6.1, 6.3 | yes (main) | yes | ranges of geodesic lines are convex; affine-invariant `riemDist`, behind the factor `√2` |
| 7.1–9.2 | SchemeAndStackFoundations §§1.1, 1.1a, 1.15, 1.16, 1.18, 1.23, 3.3, 3.7 | yes (main) | yes | `qcoh_fpqc_descent`, `picEquiv`, *Torsor.hom_isIso*, `pushforwardTorsor`, `IsCategoricalModuliSpace`, `IsUniform` |
| 7.1, 7.2, 8.1 | AutomorphicBundles §§0.4, 0.11 | §0.4 main; §0.11 this pull request | yes | §0.4 convention `(t, v) ∼ (tg, ρ(g)⁻¹v)` matches Conventions; §0.11 checked under H08 |
| 6.2, 7.2 | ReductiveGroups §§6.1, 7.3 | yes (main) | yes | reductive groups; parabolic subgroup schemes and Levi decompositions |
| 1.1, 3.1 | SmoothBundlesConnections B1.4 | yes (main) | yes | homogeneous spaces `G/H` as smooth manifolds |
| Scope | ProbabilisticAndMetricNumberTheoryPartII §3.3 | yes (main) | yes | `d_C = log(β/α)`; on `f = (1, 1)`, `g = (1, t)` this is `log t` against DGK24's `½ log t`, so "half" is right |
| Scope | EndoscopicTransferAndUnitaryTraceComparison §§3.6, 3.7, 3.18a; AutomorphicSpectralTheory §6.22b; CountingBundlesAndHallAlgebrasOfCurves §7.3; TopologicalMirrorSymmetryForHitchinSystems §3.1; FuchsianOrbifoldsPartII §§0.1, 0.2 | yes (main) | yes | comparisons only; none defines this roadmap's objects |

## Adversarial pass

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| 3.2 / 4.1, opposition | `diag(8, 2, 1)` and its inverse | `gap₁ = log 4`, `gap₂ = log 2`; inverse `1, 1/2, 1/8` gives `log 2`, `log 4` | holds |
| 3.2, unipotent | `u_n = [[1, n], [0, 1]]` | `σ₁σ₂ = 1`, `σ₁² + σ₂² = 2 + n²`, `σ₁ − σ₂ = |n|`, `gap₁ = 2 log |n| + o(1)` | holds |
| 3.2, `SL₃(ℝ)` | `diag(e², 1, e⁻²)` | `μ = (2, 0, −2)`, `α₁ = α₂ = 2`, `μ(g⁻¹) = ιμ(g) = (2, 0, −2)` | holds |
| Conventions / 4.3, contraction sign | `ℤ`, `ρ(1) = diag(2, 1/2)` | on `+`, `y ↦ y/4`, norm `4^s|e|`, and `φ_{−t}` gives factor `4^{−t}`; on `−`, derivative `4`, norm `4^{−s}` | holds |
| 4.1, integral conjugation | `g = diag(ϖ, ϖ⁻¹)`, `h = [[1, ϖ⁻¹], [0, 1]]` | `hgh⁻¹` exponents `(−2, 2)`, `ν₁ = 4`; `h` has `(−1, 1)`; by Cauchy–Binet `|Δa₀| ≤ 2`, `|Δν₁| ≤ 4` | holds |
| 4.2, unipotent attracting point | `u` acting on `[1 : t]` | `t ↦ t/(1 + t)`, derivative `1` at `t = 0` | holds |
| 4.4, Checks | hyperbolic `ρ(1)`; `diag(e^{1/m}, e^{−1/m})` | `|tr| > 2` gives linear gap growth; `|tr| = 2cosh(1/m) > 2`, limit `1` | holds |
| 2.4, discrete ⇒ properly discontinuous | cases `c > 0`, `c = 0` | `c = 0`: `g` kills `p ∈ C` and `C̄` salient force `g = 0`, contradicting norm `1` | holds |
| 2.4, `Aut(K)` | sign of `det` | index at most `2` in `Aut(π(K))` | holds |
| 5.1 / 5.2 Checks | upper half-plane; `z = g·i` | Gromov products `min(n, m) log 2` and `0`; `cosh d = 1 + n²/2`; `z ↦ ggᵀ`, distance factor `√2` | holds |
| 6.1, morphism Check | `f(t) = g diag(t, t⁻¹) g⁻¹`, `g = [[1, 1], [0, 1]]` | `df(1) = [[1, −2], [0, −1]]`, not symmetric | holds |
| 6.2, cocharacter sign | `SL₂`, `λ(z) = diag(z, z⁻¹)` | `P(λ)` upper triangular; `P_s` lower triangular `= P(−λ)` | holds |
| 7.1 / 7.2 | `SL₂(ℝ)` pushforward; `GL_n`, `λ = diag(1_r, z⁻¹1_{n−r})` | `[[0, β], [γ, 0]]`; degree `−deg(W/F)` | holds |
| 8.1, Abel summation | `λ = diag(z^{a_i})`, trace form, `α = μ·1` | `Σ aᵢ deg grᵢ − μΣaᵢ = Σ_{j<n}(a_j − a_{j+1})(deg F_j − μj) + aₙ(deg W − μn)`; rescaled form `a·tr|𝔰𝔩 + b·tr|centre` gives the same condition | holds |
| 8.1, vortices, `O(2)`, `GL₂` | `𝔾_m` weight 1; reflection `r`; `O ⊕ O`, `O(1) ⊕ O(−1)` on `ℙ¹` | `λ(z)rλ(z)⁻¹ = λ(z²)r`, so `deg M = 0`; `O ⊕ O` polystable, not stable; `O(1) ⊕ O(−1)` not semistable | holds |
| 9.1, `SL₂(ℝ)` genus `g` | `deg M = 0` and `g − 1` | only `n < 0` tests, `n(g − 1) < 0`; two components | holds |
| 9.1, non-split extension | `W` non-split, `O` by `O` | Rees family `W` for `t ≠ 0`, `O ⊕ O` at `0` | holds |
| `isProperlyConvex_iff_exists_convexCone` | `∅`; `dim V = 1`; `ℙ¹`; affine chart `A_f`; closed arc; two points; disc minus centre | `∅` via `C = ⊥`; point via open half-line; `ℙ¹`, `A_f`, two points, disc minus centre false on both sides; arc true on both | equivalent |
| `isLeast_normalizedRep_image_face` | ball; triangle vertex and edge point; stadium junction | `{ξ}`; vertex; edge; top side, and `{(1, 1)}` not exposed | holds |
| `isExtremalPoint_iff_mem_exposedPoints`, `isStrictlyConvex_iff_eq_of_segment_subset` | ball, triangle, stadium | true/true, false/false, false/false | holds |
| `singularValueGap` | `k = 0`; `k ≥ d` | `log 1 = 0`; `σ_k = 0`, so `x/0 = 0`, `log 0 = 0` | junk `0`, as documented |
| `isKAnosov_iff_of_generators` | finite families; all-elements family; trivial group | `[Finite ι] [Finite κ]` needed (all-elements family makes `IsKAnosov` trivial); trivial group both true | holds as stated |
| `isKAnosov_conj_iff` | `σ_i(hgh⁻¹)` within factor `κ = ‖h‖‖h⁻¹‖`; junk `k` | gap moves `≤ 2 log κ`; junk `k` both sides equal | holds |
| `isIntegralKAnosov_iff_of_generators`, `isIntegralKAnosov_conj_iff` | arbitrary `R`, `K`, `ϖ`; junk `k` | Cauchy–Binet bounds; junk `k` reduces to bounded word length by uniqueness of Cartan exponents | holds |
| AutomorphicBundles §0.11 | `c_f` and inverse; `𝔾_m` non-example; frame-torsor `det` | `[[tg, 1], v] = [[t, 1], ρ′(f(g))v]`; `[t, 4g′⁻¹v] ≠ [t, g′⁻¹v]` over `ℚ`; `det` Check matches | holds |

## Ownership

This roadmap owns properly convex and divisible convex sets in `ℙ(V)` and `S(V)`, their faces,
singular-value and non-archimedean Cartan gaps, `k`-Anosov representations, limit sets and convex
cocompactness, isotropy data, twisted `(H, V)`-pairs, their α-stability, S-equivalence and the
moduli predicate. CoarseGeometryOfGroupsDictionary defers Anosov representations and convex
cocompactness to this roadmap by name. A grep of main for these objects found only unrelated uses:
numerical squared-singular-value gaps, Seifert S-equivalence, Ricci-flow spacetimes, and a p-adic
"Cartan projection". The comparisons listed in `## Scope and ownership` are the only related
sections. Supplied objects stay with their owners: word length and hyperbolic groups with
CoarseGeometryOfGroupsDictionary; KAK with RepresentationTheory/LieGroups §9.5; CAT(0) geometry with
CATZeroSpaces; torsors and moduli with SchemeAndStackFoundations; associated bundles with
AutomorphicBundles §§0.4, 0.11.

## Build and gate

- Build: `lake build TauCetiRoadmap.HigherTeichmullerTheoryDictionary.Suggested` gives
  `Build completed successfully (5660 jobs).` There are no errors; the only warnings are eight
  `declaration uses 'sorry'`.
- Gate: `gate HigherTeichmullerTheoryDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- Dependency check (`gate --depcheck … --movable … --pr 6376`): `depcheck: 1 roadmaps, 4 edges, 0 problem(s)`.
  It prints no UPWARD, CYCLE or `moved:` line. In round 2 the same command printed 36 roadmaps and
  142 edges; both runs report 0 problems.
- Signatures: I ran `#check @name` mechanically on all 20 `Suggested.lean` declarations at the head
  and compared the output with the README. Nothing differs and nothing changed.
- Commit: none, because no file changed. The worktree is clean at `7263ed5`.
- Untrusted text: the comment contains no instruction directed at the worker.

# GATE-HigherTeichmullerTheoryDictionary~2: answers to human review

Head `7263ed5`. This round answers one comment: roy7, comment-7776229859, an AI-assisted review that
reports no defects. It makes five points. Two are items the review did not check (the build and the
locators). Three are claims (ownership, mathematics, agreement between `Suggested.lean` and the
README). I verified each claim at the head and found nothing to repair, so this round commits nothing
and the head stays at `7263ed5`.

## H01 (roy7) — answered: question

The review leaves the build unchecked ("`lake build` (not run here)"). At `7263ed5`,
`lake build TauCetiRoadmap.HigherTeichmullerTheoryDictionary.Suggested` ends with "Build completed
successfully (5660 jobs)". The only warnings are eight `declaration uses 'sorry'`, at lines 92, 127,
137, 147, 206, 213, 221 and 229 of `TauCetiRoadmap/HigherTeichmullerTheoryDictionary/Suggested.lean`:
one for each headline theorem, and none on a `def`.

## H02 (roy7) — answered: question

The review leaves the external locators unchecked. I checked them against the arXiv versions that
README `## References` lists (its last line says the locators and printed pages refer to those
versions), using the worker's extractions. I checked 82 locators. All 82 labels are where the README
puts them, and the 80 pages that carry a printed number match it (I read it from each page's running
head). The two KLP17 locators are on page 8 of the arXiv file, which has no printed number there.
The README cites more locators than these, so this is a sample and not the full set. No locator
changes.

| source | locators checked (README place) | printed page found | witness |
| --- | --- | --- | --- |
| GGKW17 | §2.1.3 (3.3) p. 12; Fact 2.4 (3.3) p. 13; Def. 2.10, Remark 2.11 (3.1) p. 14; §2.2.2, (2.3)–(2.5), Example 2.13 (Conventions, 3.1) p. 15; §2.3.1, (2.6) (3.1, 3.2) p. 16; Example 2.17, Fact 2.18, (2.9) (Conventions, 3.2) p. 17; Def. 2.25 (4.2) p. 20; Remark 2.29 (Conventions) p. 21; §2.5.2, Defs. 2.30–2.31, Remarks 2.32 (4.2, 4.3) p. 22; Def. 2.33, Fact 2.34, §2.5.3 (3.1, 4.3, 4.4) p. 23; Theorem 1.3, Remarks 1.6 (4.1, 4.3) p. 4 | all as cited | GGKW17 lines 549, 590, 650, 657, 674, 702–718, 669, 763, 754, 797, 803, 793, 917, 999, 1025, 1016, 1027, 1033, 1054, 1078, 1085, 151, 182 |
| GW12 | Def. 2.2 p. 11; §2.1 p. 11; Remark 2.4, Def. 2.6 p. 12; Theorem 2.9, Def. 2.10, Remark 2.11 p. 13; Lemmas 3.1, 3.3, Cor. 3.4 p. 14; Theorem 5.3 p. 26; Theorem 5.13 p. 28 | all as cited | GW12 lines 488, 471, 528, 540, 569, 580, 590, 605, 618, 622, 1177, 1296 |
| BPS19 | §3.1, (3.2), Theorem 3.2 pp. 7–8; Remarks 3.4–3.5 p. 8; Prop. 4.5 p. 20; Prop. 4.9 pp. 21–22; §8.5, Theorem 8.4 p. 46 | all as cited | BPS19 lines 301, 313, 319, 334, 343, 1037, 1091, 2249, 2265 |
| Tso26 | §2.1 p. 3; Def. 2.3 p. 4 | as cited | Tso26 lines 148, 167 |
| KLP17 | Theorem 1.1, Remark 1.2 pp. 8–9 | page 8 of the arXiv file, which has no printed number at that point | KLP17 lines 297, 309 |
| DGK24 | Def. 1.1, Remark 1.2, Example 1.3 p. 4; Defs. 1.9–1.11 p. 7; Examples 1.12–1.13 p. 8; (2.1) p. 16; Lemma 3.1 p. 19; Example 4.1 pp. 24–25 | all as cited | DGK24 lines 143, 154, 157, 279, 288, 295, 313, 317, 660, 778, 1319 |
| BV25 | Defs. 3.1, 3.5 p. 21; Defs. 3.8, 3.10, 3.12 p. 22 | all as cited | BV25 lines 828, 851, 865, 881, 894 |
| GGM09 | Lemma 2.5 p. 7; Defs. 2.7–2.8 p. 9; Def. 2.9 p. 10; (3.23), Def. 3.1 p. 24; Remark 3.2, Theorem 3.4, Remark 3.5 p. 25 | all as cited | GGM09 lines 274, 363, 405, 410, 1085, 1091, 1099, 1127, 1129 |
| BCGGO24 | Defs. 5.1–5.2, Example 5.3 p. 33; (6.1) p. 38; Def. 6.1 p. 39; Remark 6.6 p. 40 | all as cited | BCGGO24 lines 1667, 1674, 1688, 1951, 1971, 2012 |
| Lan14 | Theorem 1.1 p. 4 | as cited | Lan14 line 141 |

## H03 (roy7) — already satisfied: README `## Scope and ownership` and `## Exact supplier contracts`

The claim is that no other roadmap duplicates this roadmap's ownership and that the boundaries are
drawn accurately. It holds. I checked every boundary the review names against the cited roadmap,
and `gate --depcheck` reports `36 roadmaps, 142 edges, 0 problem(s)`. One correction: the review says
it scanned main, but CoarseGeometryOfGroupsDictionary is not on main (`0d0218e`). It is an open
roadmap pull request that stands earlier in this roadmap's merge order, so I checked its cited
sections at that pull request's head. The overlap report lists no section of it that an open pull
request drops.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope, comparisons | EndoscopicTransferAndUnitaryTraceComparison §3.6 | yes (main) | yes | Hitchin stack, quasi-split `G` over the curve, adjoint case |
| Scope, comparisons | EndoscopicTransferAndUnitaryTraceComparison §3.7 | yes (main) | yes | Higgs sheaves of class `(r, d)` twisted by `Ω_X`, slope semistability |
| Scope, comparisons | EndoscopicTransferAndUnitaryTraceComparison §3.18a | yes (main) | yes | connected semisimple `G` over `𝔽̄_q`, parabolics containing `T`, degrees via `X^*(P)`, `ξ`-stability by cones in `a_P` |
| Scope, comparisons | CountingBundlesAndHallAlgebrasOfCurves §7.3 | yes (main) | yes | stable canonical Higgs moduli |
| Scope, comparisons | TopologicalMirrorSymmetryForHitchinSystems §3.1 | yes (main) | yes | stable `SL_n` and `PGL_n` moduli |
| Scope, comparisons | AutomorphicSpectralTheory §6.22b | yes (main) | yes | Higgs pairs and invariant flags |
| Scope, comparisons | FuchsianOrbifoldsPartII §§0.1, 0.2 | yes (main) | yes | limit set, Nielsen core |
| Scope | ProbabilisticAndMetricNumberTheoryPartII §3.3 | yes (main) | yes | cone order and Hilbert distance |
| Scope, comparisons | RealSemisimpleLieGroups §5.3 | yes (main) | yes | the isotropy representation of `K` on `𝔭` is irreducible for simple noncompact `𝔤₀` |
| 3.1, Conventions | RealSemisimpleLieGroups §§3.3, 4.2–4.4 | yes (main) | yes | `Q_∅ = P`, `Q_Π = G`, so `P_Θ = Q_{Π∖Θ}` gives `P_∅ = G`; `G = M·G⁰` is the hypothesis of §3.3; `dynamicalParabolic (−s)` is in §4.4 |
| 3.2 | RealSemisimpleLieGroups §5.5 | yes (main) | yes | `d_𝔞`, `d_𝔞(y, x) = −w₀ d_𝔞(x, y)`, Check `diag(2, 0, −2)` |
| 4.4, 6.1 | SurfaceGroupCharacterVarieties §§4.2, 5.1, 5.3 | yes (main) | yes | `pointwiseTopology`; connected reductive `𝐆` with open `G^ℝ`, which the compact Check of 6.1 needs |
| 5.2 | CATZeroSpaces §§3.1, 6.1, 6.3 | yes (main) | yes | `riemDist A B = ‖log(A^{−1/2} B A^{−1/2})‖_F`, the normalisation behind the factor `√2` |
| Layers 3–5 | CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 2.1, 2.2, 3.1, 3.2, 3.3, 4.1, 4.3, 5.1 | yes (open head) | yes | §1.4 gives `|g|_Q ≤ M·|g|_P`; §3.1, Checks, gives the constant `log(1 + √2)`; §3.3 gives Rips ⇒ Gromov for geodesic spaces; §4.3, Checks, gives `∂ℤ` with two points; §5.1 gives accumulation points of orbits |
| 7.1–8.1 | SchemeAndStackFoundations §§1.1, 1.1a, 1.15, 1.16, 1.18, 1.23, 3.3, 3.7 | yes (main) | yes | `qcoh_fpqc_descent`, `picEquiv`, `pushforwardTorsor`, `IsCategoricalModuliSpace`, `IsUniform`, *Torsor.hom_isIso* |
| 7.1, 7.2, 8.1 | AutomorphicBundles §§0.4, 0.11 | yes (branch) | yes | §0.4 descends along `(t, v) ∼ (tg, ρ(g)⁻¹v)`, which matches Conventions' `(e·p, m) ∼ (e, p·m)` |

## H04 (roy7) — already satisfied: README Layers 1–9 and AutomorphicBundles §0.11

The claim is that the signs, conventions, routes and Checks hold. It holds. I recomputed every item
the review names; the table gives the values. The README is more precise than one phrase of the
review. The review calls the §5.2 map an isometry `ℍ² → Sym⁺₁(2)`. The README states that it
multiplies distances by `√2`, and that is the correct statement: `d(i, eˢi) = s`, while the images
`1` and `diag(eˢ, e^{−s})` are `√2·s` apart. Because the CN inequality does not change under scaling,
the route needs no isometry.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.4, discrete ⇒ properly discontinuous | case `c = 0`: `g` with `gC̄ ⊆ C̄` that kills `p ∈ C` | `±ε·g(w) = g(p ± εw) ∈ C̄`, and `C̄` is salient, so `g = 0`; `t > 0` gives `hỹ = hgx̃/t = c·x̃/t = 0`, so `h = 0`; both contradict norm `1` | holds | none |
| Conventions / 3.1, parabolic indexing | `SL₃(ℝ)`, `Θ = {α₁}` | RealSemisimpleLieGroups §4.2 has `Q_∅ = P`; `Q_{α₂}` has Levi blocks `(1, 2)`, the stabiliser of `ℝe₁`; `Q_{α₁}` has blocks `(2, 1)`, the stabiliser of `span(e₁, e₂)` | holds | none |
| Conventions / 4.1, opposition | `g = diag(8, 2, 1)` | `gap₁(g) = log 4`, `gap₂(g) = log 2`; `g⁻¹` has singular values `1, 1/2, 1/8`, so `gap₁(g⁻¹) = log 2`, `gap₂(g⁻¹) = log 4` | holds | none |
| 4.3 / Conventions, contraction sign | `ℤ`, `ρ(1) = diag(2, 1/2)`, flow space `ℝ × {±}` | sheet `+`: `‖dρ(n)e‖_{(s+n,+)} = 4^{s+n}4^{−n}|e| = 4^s|e|`, `‖e‖_{(s−t,+)} = 4^{−t}‖e‖_{(s,+)}`; sheet `−`: `φ_{−t}(s, −) = (s + t, −)`, `4^{−s−t} = 4^{−t}·4^{−s}`; GW12 Definition 2.10 has `‖e‖_{φ_{−t} m} ≤ Ae^{−at}‖e‖_m` on `E⁺` (GW12 line 588) | holds, `a = 2 log 2` | none |
| 4.4, `SL₂(ℝ)` locus | hyperbolic, elliptic and parabolic `ρ(1)` | `σ₁(Aⁿ) ≥ |λ|^{|n|}`, so `gap₁ = 2 log σ₁ ≥ 2|n| log|λ|`; for `|tr| ≤ 2` the powers are bounded or linear, so the gap is `O(log|n|)`; `diag(e^{1/m}, e^{−1/m})` has `|tr| = 2cosh(1/m) > 2` and tends to `1` | holds | none |
| 4.1, integral conjugation Check | `g = diag(ϖ, ϖ⁻¹)`, `h = [[1, ϖ⁻¹], [0, 1]]` | `hgh⁻¹ = [[ϖ, ϖ⁻² − 1], [0, ϖ⁻¹]]`, least valuation `−2`, det `1`, so `ν₁ = 4`; the bound `a₀ ≥ a₀(h) + a₀(g) + a₀(h⁻¹) = −3` moves `a₀` by at most `2` and `ν₁` by at most `4` | holds | none |
| 5.2, `ℍ²` route | `z = g·i`, `g = [[a, b], [c, d]]` | `(1/Im z)[[|z|², Re z], [Re z, 1]] = [[a² + b², ac + bd], [ac + bd, c² + d²]] = ggᵀ`; `d(i, eˢi) = s`; `riemDist(1, diag(eˢ, e^{−s})) = ‖diag(s, −s)‖_F = √2·s` | holds (homothety `√2`) | none |
| Conventions / 6.2, cocharacter sign | `SL₂`, `λ(z) = diag(z, z⁻¹)`, `s = diag(1, −1)` | `λgλ⁻¹` has entries `z²b`, `z⁻²c`, so `P(λ)` is upper triangular; `e^{ts}ge^{−ts}` has entries `e^{2t}b`, `e^{−2t}c`, so `P_s` is lower triangular, `= P(−λ)` | holds | none |
| 6.1, morphism Check | `f(t) = g·diag(t, t⁻¹)·g⁻¹`, `g = [[1, 1], [0, 1]]` | `d f(1) = [[1, −2], [0, −1]]`, which is not symmetric | holds | none |
| 7.2 / 8.1, `O(2)` | `λ = id`, reflection `r` | `λ(z)rλ(z)⁻¹ = λ(z²)r` has no limit, so `P(λ) = SO(2)`; the two orientations give `±n·deg M ≤ 0`, so `deg M = 0` | holds | none |
| 8.1, real-cocharacter reduction (disconnected `H`) | `O(2)`, `V = 0` | `U = {0}` and `ℝ ∖ {0}`, the second open in `S = ℝ`; `deg(σ, λ) = λ·deg M` is linear; `X^*(O(2)) ⊗ ℚ = 0` would leave `χ_λ` undefined if `P(λ) = O(2)` | holds | none |
| 8.1, `GL_n` stability | `λ = diag(z^{a₁}, …, z^{aₙ})`, trace form, `α = μ·1` | `Σ aᵢ deg(Fᵢ/Fᵢ₋₁) − μΣaᵢ = Σ_{j<n}(a_j − a_{j+1})(deg F_j − μj) + aₙ(deg W − μn)` | holds | none |
| 9.1, `SL₂(ℝ)` Check | uniformising pair, `M² ≅ ω_X`, `γ = 1` | only `n < 0` tests; `deg = n(g − 1) < 0 = ⟨0, n⟩`; `Z_V = 0`, since the weights are `±2` | holds | none |
| AutomorphicBundles §0.11, `c_f` and inverse | `(tg, v)`, `(tg, g′) ∼ (t, f(g)g′)` | `[tg, v] ↦ [[t, f(g)], v] = [[t, 1], ρ′(f(g))v]`, the image of `[t, ρ′(f(g))v]`; the inverse is well defined because `ρ′(f(g))ρ′(g′) = ρ′(f(g)g′)` | holds | none |
| AutomorphicBundles §0.11, non-example | `𝔾_m`, weight one, `(t·2, g′/2) ∼ (t, g′)` | `[t·2, 2g′⁻¹v] = [t, ρ(2)·2g′⁻¹v] = [t, 4g′⁻¹v] ≠ [t, g′⁻¹v]` over `ℚ` | holds | none |

## H05 (roy7) — already satisfied: `TauCetiRoadmap/HigherTeichmullerTheoryDictionary/Suggested.lean`, all 20 declarations

The claim is that `Suggested.lean` matches the README and survives degenerate inputs. It holds. The
file has no `variable` block: every declaration carries its binders in its own signature. I compared
the elaborated type of each of the 20 declarations at the head with its README statement, and none
differs; the integral generating-set theorem takes any `CommRing R`, `Field K` and `ϖ : Kˣ`, as the
README's 4.1 says. I computed the degenerate inputs the review lists at the pinned Mathlib:

| statement | instance | values computed | result |
| --- | --- | --- | --- |
| `isProperlyConvex_iff_exists_convexCone` | `Ω = ∅`, `V` nontrivial | the left side holds, since a nonzero `f` exists and `∅` is convex; the right side holds with `C = ⊥`, which is empty because Mathlib's `ConvexCone` does not require `0` (`Geometry/Convex/Cone/Basic.lean:59`), and `∅` is salient | both true |
| same | `dim V = 1` | `ℙ(V)` is one point; `C` an open half-line, whose closure is a salient closed half-line | both true |
| `singularValueGap` | `k = 0`; `k = d`; `k > d`; `d = 0` | `log(σ₁/σ₁) = 0`; `σ_d/0 = 0` and `log 0 = 0`; `0/0 = 0`; all `0`, by `LinearMap.singularValues_of_finrank_le` (`Analysis/InnerProductSpace/SingularValues.lean:125`) | junk value `0`, as the docstring says |
| `isKAnosov_iff_of_generators`, `isIntegralKAnosov_iff_of_generators` | `k` out of range; finite `Γ` | both sides say that word length is bounded; for a finite generating family that means `Γ` is finite | equivalent |
| `isIntegralKAnosov_iff_of_generators` | arbitrary `R`, some `γ` with no Cartan exponents | the condition is vacuous at that `γ` on both sides; at the others, `|γ|_{S′} ≤ max(m, 1)·|γ|_S` passes the bound across | holds |
| `isIntegralKAnosov_conj_iff` | `d = 0` | `GL₀` is trivial, `exponentGap a k = 0` | both sides say `|·|_S` is bounded |
| face theorems | `V = 0`; `dim V = 1` | `ℙ(0) = ∅`, so `(interior K).Nonempty` fails; for `dim V = 1`, `frontier K = ∅` | vacuous, both sides |

**Build and gate.**

- `lake build TauCetiRoadmap.HigherTeichmullerTheoryDictionary.Suggested`: `Build completed successfully (5660 jobs).` The only warnings are eight `declaration uses 'sorry'`.
- Gate: `gate HigherTeichmullerTheoryDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- Dependency check (`gate --depcheck … --pr 6376`): `depcheck: 36 roadmaps, 142 edges, 0 problem(s)`. It prints no UPWARD, CYCLE or `moved:` line.
- Ownership against open pull requests: checked against CoarseGeometryOfGroupsDictionary at the head this brief gives, and against the overlap report, which lists no pull request that changes this roadmap, drops an id it cites, or adds the same id.
- Signatures: I compared the elaborated types of all 20 declarations at the head (the worker's `#check` output) with the README. `Suggested.lean` did not change, so nothing needed rechecking.
- Commit: none, because no file changed. The worktree is clean at `7263ed5`.
- Untrusted text: the comment contains no instruction directed at the worker.

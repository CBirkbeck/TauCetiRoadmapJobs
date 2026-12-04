# Review of PDE (pull request #3525 at f6bd5f9)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 37 changed lines since `b03a336`. The new inhomogeneous blocks `P_j = ψ(2^{1−j}D)` do resolve the identity, and the five rewritten Checks of §§7.1–7.3 were recomputed and are correct, as are the untouched square-function, orthogonality and `f = 1` Checks that depend on the blocks. One Check of §7.2 that depends on the redefined `P_1` (the dilation Check) asserts a block contribution that is zero: one finding (P2), repaired by one sentence. There are two small corrections and no format note; one question on untouched text; nothing is left for a human to decide.

## R01 (P2) — The dilation Check of §7.2 says the norm of `f(2·)` picks up `P_1 f(2·)` with the factor `2^s`, but `P_1 f(2·) = 0`

In the Dilation Check of §7.2 (line 3048): "for `f` with `𝓕f` carried by `|ξ| = 1/2`, … whereas `‖f(2·)‖_{B^s_{∞,q}}` involves `P_1 f(2·)` with the factor `2^s`". The pull request redefines `P_1` and updates the Checks that depend on the blocks, and this one is left asserting something false, so an implementer who tests the definition against it gets a mismatch.

The computation: `f(2·)` is carried by `|ξ| = 1`. There `χ = 1`, so `P_0 f(2·) = f(2·)`; and `P_1` has symbol `ψ(ξ) = χ(ξ/2) − χ(ξ)`, which at `|ξ| = 1` is `1 − 1 = 0`; `P_k`, `k ≥ 2`, has symbol `ψ(2^{1−k}ξ)` evaluated at `|η| ≤ 1/2`, also `0`. So `‖f(2·)‖_{B^s_{∞,q}} = ‖f‖_∞`, with no factor `2^s`. (At the merge base, `P_1 = ψ(D/2)` vanishes at `|ξ| = 1` as well.) The conclusion of the Check survives, by a different reason: homogeneity of degree `s − d/p = s` would give `2^s‖f‖_∞`, and the value is `‖f‖_∞`.

The smallest change: replace the "whereas" clause by, for example, "and `f(2·)`, carried by `|ξ| = 1` where `χ = 1` and `ψ = 0`, again has `‖f(2·)‖_{B^s_{∞,q}} = ‖P_0 f(2·)‖_∞ = ‖f‖_∞`, not `2^s‖f‖_∞`".

## C01 — After the change `P_j = Ṗ_{j−1}` for `j ≥ 1`, and nothing says so; a roadmap on `main` cites the first Check of §7.1 for the rule it no longer states

The head defines `P_j = ψ(2^{1−j}D)` and keeps `Ṗ_j = ψ(2^{−j}D)`, so a frequency of size `2^j` is carried by `P_j` and by `Ṗ_{j−1}`. The first Check of §7.1 (line 2992) now states only the first. YangMillsConnectionsAndCaloricGauge on `main` (Conventions, lines 157–158) says "a frequency of size `2^j` is carried by `P_{j−1}` (PDE §7.1, first Check)" for its homogeneous blocks, which stays true but is no longer what the cited Check says; its heat-block reduction to "PDE §7.1's estimate at index `1`" (line 1404) uses the old `P_1 = ψ(D/2)`; and CompressibleEulerEquations on `main` (line 813) quotes the multiplier `ψ(2^{−j}ξ)` for `j ≥ 1`. §8.3's display (line 3233) writes `P_j F` beside homogeneous Besov norms, where the offset now matters to the reader.

Would you add one clause to the first Check, such as "for the homogeneous blocks the same frequency is carried by `Ṗ_{j−1}`, since `Ṗ_k = ψ(2^{−k}D)`; so `P_j = Ṗ_{j−1}` for `j ≥ 1`", and name in the description the two roadmaps whose quotations of the old convention need a follow-up? The description could also say that the change supplies the consistent inhomogeneous partition that YangMillsConnectionsAndCaloricGauge's contract with PDE asks for (there indexed `Δ_{j}`, `j ≥ −1`, with `Δ_j = P_{j+1}`).

## C02 — The description cites a Tau Ceti declaration that the pinned library does not have

The description says the new blocks match "Tau Ceti's `ContDiffBump.inhomogeneousLittlewoodPaley`". That name occurs nowhere in the pinned Tau Ceti (`2fd255d`). What the pin has is `ContDiffBump.littlewoodPaley` (`TauCeti/Analysis/Calculus/BumpFunction/LittlewoodPaley.lean`), `ψⱼ ξ = φ(2^{−j}ξ) − φ(2^{1−j}ξ)` for `j ∈ ℤ`, which equals the README's `ψ(2^{1−j}ξ)`: the new `P_j` for `j ≥ 1`, and the homogeneous `Ṗ_{j−1}`. The right text: "matching the cutoffs `ContDiffBump.littlewoodPaley j` of the pinned Tau Ceti for `j ≥ 1`".

## Questions for the author

- Untouched text, §7.3 (line 3078), unchanged in substance by the index shift: with `χ = 1` on `|ξ| ≤ 1` and `χ = 0` on `|ξ| ≥ 2`, `S_{j−1} = χ(2^{2−j}D)` has spectrum in `|ξ| < 2^{j−1}` and `P_j` in `2^{j−1} < |ξ| < 2^{j+1}`: the two abut, so `S_{j−1}f · P_j g` has spectrum in a ball, not an annulus. The paraproduct bound "for every `β ∈ ℝ`" by the route of Bahouri–Chemin–Danchin Theorem 2.82 needs an annulus; as I recall, their cutoffs have support radius `4/3` and plateau `3/4` (ratio below `2`), which gives the gap. Is a cutoff with ratio below `2` intended, or another route for `β ≤ 0`? I could not open the book to confirm its cutoffs.

## Previous findings

- The previous review of this folder read another pull request and had no finding. Its two small corrections concern §3.4a (not in this head's base text) and four library names in untouched text (lines 353, 380, 2320); this change neither touches nor relies on them.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §7.1 definition, `Σ_{j≥0} P_j = I` | partial sum to `N`; old definition; `ξ = 0`; `|ξ| = 2` | new: `χ(ξ) + Σ_{1}^{N}(χ(2^{−j}ξ) − χ(2^{1−j}ξ)) = χ(2^{−N}ξ) → 1`; old: `1 − ψ(ξ)`, `0` at `|ξ| = 2` | holds at head; base was false | none |
| §7.1 first Check (seeded sample) | `|ξ₀| = 2^j`, `j ≥ 1`; `k = 0, j−1, j, j+1`; `j = 0` | `χ(ξ₀) = 0`; `ψ` at `4, 2, 1`: `0, 1, 0`; `j = 0`: `P_0 f = f`, correctly excluded | holds | C01 (add homogeneous clause) |
| §7.1 Bernstein witness | same `f`, `p = q = ∞`, `|α| = 1` | `|∇f| = 2π·2^j|f|`; spectrum in ball of radius `2^j` | constant `≥ 2π` | none |
| §7.1 `P_jP_k = 0`, `|j−k| ≥ 2` (affected) | supports `P_0`: `|ξ| < 2`; `P_j`: `(2^{j−1}, 2^{j+1})` | `P_0, P_2`: `<2` vs `(2, 8)`; `P_j, P_{j+2}`: `(2^{j−1},2^{j+1})` vs `(2^{j+1},2^{j+3})` | disjoint; holds | none |
| §7.1 `L²` square-function Check (affected) | `ξ` in one or two supports | two consecutive `ψ_j ≥ 0` summing to `1`: `Σψ_j² ∈ [1/2, 1]`; at base sum was `1 − ψ(ξ)`, giving `0` at `|ξ| = 2` | true at head only | none |
| §7.2 annular-block Check | support `[2^j, 2^{j+1}]`, `j ≥ 1`; single size `2^j`; `s: 0 → 1`, `j = 2` | `ψ(2^{1−k}ξ) ≠ 0` iff `2^{k−1} < |ξ| < 2^{k+1}`: `k = j, j+1`; `ψ_j = ψ(2) = 1`, `ψ_{j+1} = ψ(1) = 0`; ratio `4` | holds | none |
| §7.2 Dirac Check | `ψ_j = ψ(·/λ)`, `λ = 2^{j−1}` | `𝓕⁻¹ψ_j = λ^d(𝓕⁻¹ψ)(λ·)`, `L^p` norm `λ^{d−d/p} = 2^{(j−1)d/p'}`; `2^{js}·2^{(j−1)d/p'}` bounded iff `s ≤ −d/p'` | holds | none |
| §7.2 dilation Check (affected) | `𝓕f` on `|ξ| = 1/2`; `f(2·)` on `|ξ| = 1` | `P_0 f = f`; `P_0 f(2·) = f(2·)`, `P_1` symbol `χ(1/2) − χ(1) = 0`; both norms `‖f‖_∞`; homogeneity predicts `2^s‖f‖_∞` | stated reason false | R01 |
| §7.3 first Check | `f = g`, `|ξ₀| = 2^j`, `j ≥ 1`, incl. `j = 1` | only `P_j f ≠ 0`; `S_{j−1}f = Σ_{k≤j−2}P_kf = 0` (`S_0 = 0` at `j = 1`); `R = P_jf·P_jg = fg` | holds | none |
| §7.3 `f = 1` Check (affected) | `P_0 1 = 1`, `P_k 1 = 0` | `T_1g = Σ_{j≥2}P_jg`, `T_g1 = 0`, `R = P_0g + P_1g`; sum `Σ_{j≥0}P_jg = g`, which needs the repaired partition | true at head | none |
| Pinned `ContDiffBump.littlewoodPaley` | `ψⱼ ξ = φ(2^{−j}ξ) − φ(2^{1−j}ξ)` | equals README `ψ(2^{1−j}ξ)` = new `P_j` (`j ≥ 1`) = `Ṗ_{j−1}` | matches; description's name absent | C02 |
| Consumers on `main` | DispersiveHarmonicAnalysis `P_N`; ClassicalApproximationSpaces `Δ_jδ₀`; YangMills; CompressibleEuler | `ψ(2ξ/N)` at `N = 2^j` is new `P_j`; `2^{−(j−1)σ_p}` matches new Dirac value; YangMills cites `P_{j−1}`; Euler quotes `ψ(2^{−j}ξ)`, conclusion unchanged (`ψ(1) = 0`) | two aligned, two quote old form | C01 |

- Source locators checked against the text: 0; the changed passages add no locator, and the two locators of §7.1 are in books that could not be read (below).
- Library declarations opened at the pin: `ContDiffBump.littlewoodPaley`, `littlewoodPaley_eq_zero_of_norm_le`, `littlewoodPaley_eq_zero_of_le_norm`, `hasSum_littlewoodPaley` (`TauCeti/Analysis/Calculus/BumpFunction/LittlewoodPaley.lean`), `ContDiffBump.littlewoodPaleyPiece` (`TauCeti/Analysis/Distribution/SchwartzSpace/LittlewoodPaley.lean`); `inhomogeneousLittlewoodPaley` searched for in both pinned libraries, absent.
- Cross-roadmap citations resolved: the change adds none; the citing passages of §§7.1–7.3 were read in YangMillsConnectionsAndCaloricGauge, DispersiveHarmonicAnalysis, ClassicalApproximationSpaces, CompressibleEulerEquations (all on `main`) and CriticalDispersiveScattering (open; homogeneous blocks only, unaffected).
- Record of the README at the merge base: no layer or heading removed, retitled or added; 18 lines replaced in place in §§7.1–7.3.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed. No file outside the folder is changed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PDE/Suggested.lean` gives 26 warnings, all `declaration uses sorry`, no error. The file is unchanged by the pull request (0 declarations added, removed or restated), so the `#check @name` comparison and the one-tactic probe were not run; its docstring names the dyadic blocks as targets of §7, not statable, which the change does not alter.
- The description against the head: the title, the account of the old defect (`1 − ψ(ξ)`, vanishing at `|ξ| = 2`) and the four listed Check changes agree with the diff; the library name is C02.

Overlap check: read DispersiveHarmonicAnalysis, IncompressibleFluids, ComplexHessianEquations (main) and CriticalDispersiveScattering (open) for the dyadic blocks; the other open roadmaps of the list (WeylsLawForDirichletEigenvalues, NewtonianPotentialAndKelvinTransform, FirstDirichletEigenvalueAndFaberKrahn, IncompressibleFlows) do not mention the blocks; PDE §7.1 is the single owner, DispersiveHarmonicAnalysis defines its `P_N` from PDE's `χ` and cites §7.1; nothing shared. The other open pull request that changes PDE (adding §§3.2a, 3.4a) touches other sections and merges cleanly.

Source independence: changed passages only; 5 passages (the block definition and the four rewritten Checks) are computations in the roadmap's own notation, compared with 0 sources since Bahouri–Chemin–Danchin and Grafakos could not be read; largest share of the README's citations Gilbarg–Trudinger; contents not compared (no layer added, removed or reordered).

Research link: Layer 7 is the Littlewood–Paley, Besov and paraproduct calculus of Bahouri–Chemin–Danchin (2011), consumed by the Strichartz estimates of Layer 8 (Keel–Tao 1998; Tao 2006) and by the dispersive and fluid roadmaps that cite §§7.1–7.3. Rests on the README's Layer 7 text and references.

## Not verifiable

- Bahouri–Chemin–Danchin, Lemma 2.1 and §2.2, Proposition 2.10 (§§7.1, 7.3): a Springer book, not in the sources cache or the manifest, no legal open copy; not opened.
- Grafakos, *Classical Fourier Analysis*, Theorem 6.1.2 (§7.1): likewise.
- The seeded sample targets other than §7.1 (1.3, 1.6, 1.7, 2.4, 3.3, 4.1, 5.1, 5.7, 6.3, 6.6, 6.7, 9.1, 9.2, 9.3) lie in text the change neither touches nor affects.

## Source issues

- none

## For the human reviewers

- none

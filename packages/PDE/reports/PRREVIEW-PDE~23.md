# Review of PDE (pull request #3525 at da6657b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `f6bd5f9`: accepted. The dilation Check of §7.2 now computes `P_1 f(2·) = 0` and the value `‖f‖_∞` correctly, the first Check of §7.1 states `P_j = Ṗ_{j−1}` for `j ≥ 1`, and the description names the pinned declaration that exists; all three earlier remarks are repaired and both rewritten Checks were recomputed. There is one small correction (the dilation witness separates nothing at `s = 0`) and no format note; one question on untouched text is carried over; nothing is left for a human to decide.

## C01 — The dilation witness of §7.2 shows non-homogeneity only for `s ≠ 0`

In the Dilation Check of §7.2 (line 3055) the closing words are "`‖f(2·)‖_{B^s_{∞,q}} = ‖P_0 f(2·)‖_∞ = ‖f‖_∞`, not `2^s‖f‖_∞`", after "for every `s`" in the clause before. At `s = 0` the two values coincide (`2^0‖f‖_∞ = ‖f‖_∞`), so for that exponent the example does not separate the inhomogeneous norm from a homogeneous one, and a reader testing the Check at `s = 0` finds no discrepancy. Homogeneity of degree `s − d/p` at `p = ∞`, `λ = 2` predicts `2^s‖f‖_∞`; the computed value is `‖f‖_∞`; they differ exactly when `s ≠ 0`.

Would you write "which differs from `2^s‖f‖_∞` when `s ≠ 0`" (or "not `2^s‖f‖_∞`, for `s ≠ 0`")?

## Questions for the author

- Untouched text, §7.3 (carried over): with `χ = 1` on `|ξ| ≤ 1` and `χ = 0` on `|ξ| ≥ 2`, `S_{j−1} = χ(2^{2−j}D)` has spectrum in `|ξ| < 2^{j−1}` and `P_j` in `2^{j−1} < |ξ| < 2^{j+1}`: the two abut, so `S_{j−1}f · P_j g` has spectrum in a ball, not an annulus. The paraproduct bound "for every `β ∈ ℝ`" by the route of Bahouri–Chemin–Danchin Theorem 2.82 needs an annulus. Is a cutoff with ratio below `2` intended, or another route for `β ≤ 0`? I could not open the book to confirm its cutoffs.

## Previous findings

- R01 — repaired: "and `f(2·)`, carried by `|ξ| = 1` where `χ = 1` and `ψ = 0`, again has `‖f(2·)‖_{B^s_{∞,q}} = ‖P_0 f(2·)‖_∞ = ‖f‖_∞`, not `2^s‖f‖_∞`" (the `s = 0` scope is C01).
- C01 (previous) — repaired: "for the homogeneous blocks the same frequency is carried by `Ṗ_{j−1}`, since `Ṗ_k = ψ(2^{−k}D)`, so `P_j = Ṗ_{j−1}` for `j ≥ 1`"; the description names both roadmaps needing a follow-up.
- C02 (previous) — repaired: the description now reads "matching the cutoffs `ContDiffBump.littlewoodPaley j` of the pinned Tau Ceti for `j ≥ 1`", which the pin has.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §7.1 first Check, added clause `P_j = Ṗ_{j−1}` | symbols; `|ξ₀| = 2^j`, `k = j−2, j−1, j` | `Ṗ_{j−1}`: `ψ(2^{−(j−1)}ξ) = ψ(2^{1−j}ξ)` = symbol of `P_j`; `ψ(2^{−k}ξ₀)` at `|η| = 4, 2, 1`: `0, 1, 0` | holds | none |
| §7.1 clause at `j = 0` | `P_0 = χ(D)` vs `Ṗ_{−1} = ψ(2D)` | `χ(0) = 1`, `ψ(0) = 0`: unequal, and the clause says `j ≥ 1` | correctly restricted | none |
| §7.2 dilation Check, `f` on `|ξ| = 1/2` (seeded sample 7.2) | `P_0`; `P_k`, `k ≥ 1` | `χ(1/2) = 1`; `ψ` at `|η| = 2^{−k} ≤ 1/2`: `0`; norm `2^{0·s}‖f‖_∞ = ‖f‖_∞` | holds | none |
| §7.2 dilation Check, `f(2·)` on `|ξ| = 1` | `P_0`; `P_1`; `P_k`, `k ≥ 2`; `s = 0, 1` | `χ(1) = 1`; `ψ(1) = χ(1/2) − χ(1) = 0`; `|η| = 2^{1−k} ≤ 1/2`: `0`; norm `‖f‖_∞`; predicted `2^s‖f‖_∞`: `s = 1` gives `2‖f‖_∞`, `s = 0` gives `‖f‖_∞` | holds; no separation at `s = 0` | C01 |
| §7.2 homogeneous dilation (cited by the changed sentence) | `λ = 2`, `p = ∞` | degree `s − d/p = s`, so `2^s` | consistent | none |
| Pinned `ContDiffBump.littlewoodPaley j` | definition at the pin | `φ(2^{−j}ξ) − φ(2^{1−j}ξ)` = README `ψ(2^{1−j}ξ)` = `P_j`, `j ≥ 1` | description's sentence true | none |
| Consumers on `main` of the first Check | YangMillsConnectionsAndCaloricGauge Conventions; CompressibleEulerEquations' Check quoting the multiplier | YangMills: size `2^j` carried by `P_{j−1}` in homogeneous indexing, now stated by the cited Check; Euler quotes `ψ(2^{−j}ξ)`, conclusion unchanged (`ψ(1) = 0`) | description names both as follow-ups | none |

The rows for untouched statements stand as in the previous review, of `f6bd5f9`.

- Source locators checked against the text: 0; the changed passages add no locator. Of the seeded sample only §7.2 and §7.3 lie near the change; their locators are in a book that could not be read (below).
- Library declarations opened at the pin: `ContDiffBump.littlewoodPaley` (`TauCeti/Analysis/Calculus/BumpFunction/LittlewoodPaley.lean`); `inhomogeneousLittlewoodPaley` absent from the pinned Tau Ceti, and no longer cited.
- Cross-roadmap citations resolved: the change adds none; the description's pointers into YangMillsConnectionsAndCaloricGauge (Conventions; its heat-block reduction to PDE §7.1 at index `1`) and CompressibleEulerEquations were opened on `main` and say what the description reports.
- Record of the README at the merge base: no layer or heading removed, retitled or added; 44 lines changed in place in §§7.1–7.3.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed. No file outside the folder is changed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PDE/Suggested.lean` gives 26 warnings, all `declaration uses sorry`, no error. The file is unchanged by the pull request, so the `#check @name` comparison and the one-tactic probe were not rerun.
- The description against the head: title, the old defect, the five listed Check changes (including the dilation Check and `P_j = Ṗ_{j−1}`), the library name and the two follow-up roadmaps agree with the head.

Overlap check: read DispersiveHarmonicAnalysis, IncompressibleFluids, ComplexHessianEquations (main) and CriticalDispersiveScattering (open) as in the previous review; the change adds no object; PDE §7.1 remains the single owner of the dyadic blocks; nothing shared. The other open pull request that changes PDE merges cleanly with this one.

Source independence: changed passages only; 2 passages (the added clause of §7.1 and the rewritten clause of §7.2) are computations in the roadmap's own notation, compared with 0 sources since Bahouri–Chemin–Danchin could not be read; largest share of the README's citations Gilbarg–Trudinger; contents not compared (no layer added, removed or reordered).

Research link: Layer 7 is the Littlewood–Paley, Besov and paraproduct calculus of Bahouri–Chemin–Danchin (2011), consumed by the Strichartz estimates of Layer 8 (Keel–Tao 1998; Tao 2006) and by the dispersive and fluid roadmaps that cite §§7.1–7.3. Rests on the README's Layer 7 text and references.

## Not verifiable

- Bahouri–Chemin–Danchin, Lemma 2.1, Definitions 2.15 and 2.68, Propositions 2.71 and 2.76, Theorem 2.82 (§§7.1–7.3): a Springer book, not in the sources cache, no legal open copy; not opened.
- The seeded sample targets other than §7.2 (1.2, 1.6, 1.8, 2.1, 4.2, 4.3, 4.6, 5.1, 5.5, 6.2, 7.3, 8.3, 9.1, 9.3) lie in text the 11 changed lines neither touch nor affect.

## Source issues

- none

## For the human reviewers

- none

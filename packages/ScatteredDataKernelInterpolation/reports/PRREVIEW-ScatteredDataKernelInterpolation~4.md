# Review of ScatteredDataKernelInterpolation (pull request #3241 at 3aa766d)

**Verdict:** accepted

**Summary.** Accepted: the two findings of the previous review are repaired and the repairs hold on the instances computed. The integral representation in the route of Micchelli's theorem (3.2) now has the weight `s^{−m}` and subtracts Taylor terms only on `(0, 1]`, and the dimension walk in 2.2 and 2.4 carries the factor `(2π)^{−k}`. There is one small correction (the pull request's description still lists SecondOrderRandomFields as an open supplier, and it is on main) and one format note, neither blocking. No source text could be read legally, so the locators, including the new attribution of compactness to Wendland's Theorem 3.14, are left to the human reviewers.

## C01 — The description still lists SecondOrderRandomFields as a supplier in an open pull request; it is on main

The description says "Suppliers, open PRs: - #3226 SecondOrderRandomFields, which owns the semidefinite forms of Askey's and Schoenberg's theorems", and repeats it under "Depends on (suppliers still open; they merge first)". SecondOrderRandomFields is now on the main branch, with §3.1 (strict positive definiteness for `d ≥ 2`), §3.3 (the completely monotone criterion) and §3.4 (truncated powers, `ν ≥ (n + 1)/2`) as the README's supplier contract quotes them, and the README at this head no longer calls it open. A reader of the description would wait for a merge that has happened.

Text that would be right: move the item under "Suppliers, on main" as "SecondOrderRandomFields §§3.1, 3.3, 3.4 (…)", and drop the open-supplier paragraph's first item, keeping the sentence that KernelSupportVectorMachines is a boundary only.

## N01 — Mathlib pull-request numbers and a commit hash remain under "Prior formalization"

README line 876 still names "mathlib4 PR 38584" and "mathlib4 PRs 42003 and 43465", and the paragraph before it a commit of lean-NASC; these go stale when the pull requests merge or close. Naming the Mathlib file or topic would be enough. (The word "open" for the two roadmaps is gone.)

## Previous findings

- R01 — repaired: "plus `∫_{(0,1]} (e^{−st} − T_{m−1}(e^{−st})) s^{−m} dμ(s)` plus `∫_{(1,∞)} e^{−st} s^{−m} dμ(s)`"; weight and split are right, finiteness at `t = 0` argued from continuity of `φ` at `0`.
- R02 — repaired: "the radial transform of `φ_{d,k}` in dimension `d` is `(2π)^{−k}` times that of `(1 − r)₊^{⌊d/2⌋+k+1}` in dimension `d + 2k`"; the route of 2.4 now carries the same factor.
- C01 — repaired: the summary now reads "for `ψ` continuous on `[0, ∞)`" and "for `φ` continuous on `[0, ∞)` and smooth on `(0, ∞)`", as 1.4 and 3.2 do.
- N01 — partly repaired: "the open roadmap" is now "the roadmap" in all five places; "mathlib4 PR 38584 … mathlib4 PRs 42003 and 43465" and the commit hash remain (N01 above).
- Question on 5.2 — answered in the text: "Theorem 11.8, p. 179, which extends Theorem 3.14, p. 33, from compact `Ω` and `n = 0` to bounded `Ω` and derivatives"; not checkable against the book (see Not verifiable).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Summary, Schoenberg (changed) | `ψ(0)=0`, `e^{−t}` for `t>0` | now excluded by continuity; Gram eigenvalues `±e^{−1}` no longer a counterexample; hypotheses equal those of 1.4 | true | none |
| Summary, Micchelli (changed) | `φ(0)=−1`, `0` on `(0,∞)`, `m=0` | form `−‖c‖²`, excluded by continuity; hypotheses equal those of 3.2 (line 401) | true | none |
| 2.2 route, factor (changed) | one step `d=3 → 1`, general `φ` | `2∫Iφ cos(2πrt) dt = (1/(πr))∫tφ sin(2πrt) dt = F₃φ(r)/(2π)` by parts; `k` steps: `(2π)^{−k}`; `⌊(d+2k)/2⌋+1 = ⌊d/2⌋+k+1` | true, agrees with 2.1 | none |
| 2.4 route (changed) | same identity | factor `(2π)^{−k} > 0`, so two-sided bounds and exponent `d+2k+1` unchanged | true | none |
| 3.2 route, `m`-th derivatives (changed) | each of the three terms | atom: `(−1)^m μ({0})`; both integrands: `∂_t^m e^{−st} s^{−m} = (−1)^m e^{−st}`; first integrand `≤ (st)^m s^{−m}/m! = t^m/m!`, `μ((0,1]) < ∞` | true | none |
| 3.2 route, `φ = −t + e^{−t}`, `m = 1` | `μ = δ₀ + δ₁`, `t = 0.7` | formula: `−0.7 + (e^{−0.7} − 1) = −1.2034 = φ(0.7) − φ(0)` | true | none |
| 3.2 route, `φ = −√t`, `m = 2` | density `√s/(2√π)`; `t = 0, 0.5, 1, 1.5, 2` | `φ` minus the two integrals: `−0.564190, −0.846284, −1.128379, −1.410474, −1.692569`, affine (second differences `< 10⁻¹³`), `= −(1+t)/√π`; tail at `0`: `1/√π` | true | none |
| 3.2 route, finiteness at `0` | general `m ≥ 1` | `φ` minus atom term and `(0,1]` integral minus tail is a polynomial on `(0,∞)`; tail increases as `t ↓ 0`, limit finite since `φ` continuous | true | none |
| 3.2 route, resulting form | sum of the two ranges after the side conditions | `(0,1]`: Taylor terms `‖x−y‖^{2j}`, `j ≤ m−1`, vanish; total `∫_{(0,∞)} s^{−m} ∑cc e^{−s‖x−y‖²} dμ ≥ 0` | true | none |
| 5.2 `exists_localPolynomialReproduction` (docstring changed) | `n = 0`; `h = 0` | elaborated type unchanged: `Bornology.IsBounded Ω`; `h^{−0} = 1` so `∑|uⱼ| ≤ C₁`; statement as in the previous review | true | none |

The rows for the untouched statements stand as in the previous review, of `1de6b09`.

- Source locators checked against the text: 0 (no text readable); the one changed locator sentence (5.2) is under Not verifiable.
- Library declarations opened: none new; the `#check` lines of `Suggested.lean` elaborate at the pins.
- Cross-roadmap citations resolved: SecondOrderRandomFields on main, §3.1 (README line 463), §3.3 (line 518), §3.4 (line 557), with the hypotheses the supplier contract states; it names this roadmap as a consumer of its Layer 3 (lines 47–48, 924–925), no cycle.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line; no change outside the roadmap folder.
- Elaboration of `Suggested.lean`: 32 `sorry` warnings and the output of the `#check` lines, nothing else. The diff changes two docstrings and no statement, so the signatures stand as compared in the previous review.
- Automatic checks: two hits, one real (pull-request numbers, N01), one set aside (below).
- Headlines and padding: no declaration added or removed since `1de6b09`.

Overlap check: read SecondOrderRandomFields, KernelsAndSpectralMethods, PositiveDefiniteSequencesAndToeplitzForms, QuasiMonteCarloSparseGridsAndTractability, KernelSupportVectorMachines as in the previous review, and SecondOrderRandomFields again on main; the semidefinite Schoenberg and truncated-power theorems are owned by SecondOrderRandomFields §§3.1, 3.3, 3.4 and cited; the Gaussian and inverse multiquadric kernels by KernelsAndSpectralMethods §8.2 and cited; nothing else shared. SplinesAndMultiresolution, newly listed among the closest open roadmaps, was not read (the change touches no object it could share).

Source independence: changed passages only; 0 passages compared with 0 sources, since none of the three texts could be read; largest share Wendland 2004, about 77 of 82 locators; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: the README's sources: Wendland (2004) for positive definite and compactly supported radial functions with native-space error and stability bounds; Fornberg–Flyer (2015) for radial basis function methods for PDEs. "Downstream consumers" names kernel quadrature, meshless collocation and Gaussian process regression. Rests on the README; no source text read.

## Not verifiable

- The new sentence of 5.2, that Wendland's Theorem 3.14 (p. 33) is stated for compact `Ω` and `n = 0` and Theorem 11.8 (p. 179) for bounded `Ω` with derivatives: the book is behind the publisher's page and no copy is held.
- Every other locator into Wendland (2004), Fornberg–Flyer (2015) and Plonka–Potts–Steidl–Tasche, as in the previous review.

Automatic checks set aside as false positives: the section comment in `Suggested.lean` with no declaration under it heads the list of `#check` lines that pin library declarations, which is its purpose.

## Source issues

- none

## For the human reviewers

- **Not tested.** Wendland's 2004 monograph carries about 77 of the README's 82 page locators and could not be read: wording and arrangement were not compared with it, and no locator was checked, including the new sentence of 5.2 on Theorems 3.14 and 11.8.
- **Licence.** The README names the author's own public formalisation lean-NASC (`NASC/SplinesAndKernels.lean`). Its error bound is an abstract feature-map statement; whether `Suggested.lean` reuses any of it under a compatible licence is yours to read.
- **Source errata.** The README (1.3) reports a misprint in Plonka–Potts–Steidl–Tasche, Remark 4.32 (`t^{d/2−1}` for `t^{d/2}`). The values it gives for the two exponents were recomputed in the previous review (`4.1488`, `2.9768`), but the printed text was not seen.

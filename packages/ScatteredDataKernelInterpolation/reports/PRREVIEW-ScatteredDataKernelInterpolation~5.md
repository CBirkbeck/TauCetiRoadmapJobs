# Review of ScatteredDataKernelInterpolation (pull request #3241 at 28bd002)

**Verdict:** accepted

**Summary.** Accepted. The change since the previous review turns four mentions of SecondOrderRandomFields into links and alters no statement; the sections cited (§§3.1, 3.3, 3.4) are on main with the hypotheses the README quotes, and the description now lists that roadmap among the suppliers on main. One format note remains, not blocking. No source text could be read legally, so the locators are left to the human reviewers.

## N01 — Mathlib pull-request numbers and a commit hash remain under "Prior formalization"

README lines 880–881 still name "mathlib4 PR 38584" and "mathlib4 PRs 42003 and 43465", and line 872 a commit of lean-NASC; these go stale when the pull requests merge or close. Naming the Mathlib file or topic would be enough.

## Previous findings

- C01 — repaired: the description now has, under "Suppliers, on main", "SecondOrderRandomFields §§3.1, 3.3, 3.4, which owns the semidefinite forms of Askey's and Schoenberg's theorems", and the open-supplier paragraph is gone.
- N01 — not repaired: "mathlib4 PR 38584, a submodule constructor; mathlib4 PRs 42003 and 43465" and "commit 8efdbf7" remain (N01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.3 route, strict Askey via SecondOrderRandomFields §3.4 (citation changed to a link) | `d = 1, 2, 3, 4`, `ℓ = ⌊d/2⌋ + 1`; `d = 0` | `ℓ = 1, 2, 2, 3` against `(d+1)/2 = 1, 1.5, 2, 2.5`: §3.4's `ν ≥ (n+1)/2`, `n ≥ 1` holds; `d = 0`: one point, value `1` | true | none |
| 1.3 route, §3.1 for `d ≥ 2` | profile `(1 − t)₊^ℓ` | value `1` at `0`, `0` at `1`: non-constant, as §3.1 requires; §3.1 on main is stated for `d ≥ 2` only, `d = 1` handled by 1.2 | true | none |
| 1.4 converse via §3.3 (citation changed to a link) | `ψ = e^{−t}`; constant `ψ = 1` | `φ(t) = e^{−t²}`, `φ(0) = 1`, `φ(√t) = e^{−t}` completely monotone; constant: form at `(1, −1)` is `1 − 1 − 1 + 1 = 0` | true | none |
| Scope and ownership, SecondOrderRandomFields item (changed to a link) | §§3.1, 3.3, 3.4 on main | §3.1 strictness for `d ≥ 2`; §3.3 criterion "`φ(0) = 1` and `φ(√·)` completely monotone"; §3.4 real exponent `ν > 0`, `n ≥ 1` | agrees | none |

The rows for the untouched statements stand as in the previous review, of `3aa766d`.

- Source locators checked against the text: 0 (no text readable); the diff changes no locator.
- Library declarations opened: none new; the diff touches no library name.
- Cross-roadmap citations resolved: SecondOrderRandomFields on main, §3.1 (README lines 428, 463–473), §3.3 (lines 510, 518–520), §3.4 (lines 551, 557–565); it names this roadmap as a consumer (lines 47, 924), no cycle. The four new relative links point at its README, which is on main though not at this branch's merge base.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line; no change outside the roadmap folder.
- Elaboration of `Suggested.lean`: 32 `sorry` warnings and the output of the `#check` lines, no error. The diff changes the README only, so the signatures stand as compared before.
- Pull request text against this head: 53 declarations = 32 sorried theorems + 17 definitions + 2 proved sanity checks + 2 local copies, as the description says; the pins it names (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`) are those of the manifest.
- Automatic checks: two hits, one real (pull-request numbers, N01), one set aside (below).
- Headlines and padding: no declaration added or removed since `3aa766d`.

Overlap check: read SecondOrderRandomFields, KernelsAndSpectralMethods, PositiveDefiniteSequencesAndToeplitzForms as in the previous reviews, and SecondOrderRandomFields Layer 3 again on main; the semidefinite Schoenberg and truncated-power theorems are owned by SecondOrderRandomFields §§3.1, 3.3, 3.4 and cited; the Gaussian and inverse multiquadric kernels by KernelsAndSpectralMethods §8.2 and cited; nothing else shared. No open pull request changes this roadmap or drops an id it cites. FastAndNonequispacedFourierTransforms and PowerSpectraAndWienerKhinchin, listed among the closest open roadmaps, were not read (the change touches no object they could share).

Source independence: changed passages only; 0 passages compared with 0 sources (the diff adds link syntax and no prose, and none of the three texts could be read); largest share Wendland 2004, about 77 of 82 locators; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: the README's sources: Wendland (2004) for positive definite and compactly supported radial functions with native-space error and stability bounds; Fornberg–Flyer (2015) for radial basis function methods for PDEs. "Downstream consumers" names kernel quadrature, meshless collocation and Gaussian process regression. Rests on the README; no source text read.

## Not verifiable

- Every locator into Wendland (2004), Fornberg–Flyer (2015) and Plonka–Potts–Steidl–Tasche, including those of the sampled sections (1.2, 1.3, 2.3, 3.1–3.4, 4.1–4.3, 5.2, 5.4, 6.1–6.3): the texts are behind the publishers' pages and no copy is held, as in the previous reviews.

Automatic checks set aside as false positives: the section comment in `Suggested.lean` with no declaration under it heads the list of `#check` lines that pin library declarations, which is its purpose.

## Source issues

- none

## For the human reviewers

- **Not tested.** Wendland's 2004 monograph carries about 77 of the README's 82 page locators and could not be read: wording and arrangement were not compared with it, and no locator was checked, including the sentence of 5.2 on Theorems 3.14 and 11.8.
- **Licence.** The README names the author's own public formalisation lean-NASC (`NASC/SplinesAndKernels.lean`). Its error bound is an abstract feature-map statement; whether `Suggested.lean` reuses any of it under a compatible licence is yours to read.
- **Source errata.** The README (1.3) reports a misprint in Plonka–Potts–Steidl–Tasche, Remark 4.32 (`t^{d/2−1}` for `t^{d/2}`). The values it gives for the two exponents were recomputed in an earlier review (`4.1488`, `2.9768`), but the printed text was not seen.

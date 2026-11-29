# Review of SubadditiveAndMultiplicativeErgodicTheorems (pull request #2973 at 1627c1f)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 5 lines changed since `4cb7ac2` finds the one changed passage, the Benoist–Quint locator of Furstenberg's theorem in 6.3, correct. It was read against the authors' draft of the book on Benoist's page: Thm 4.31 is stated for `GL(V)`, its right side is the `δ_μ` of (4.13)–(4.14), and its unboundedness hypothesis is on the image of `Γ_μ` in `PGL(V)`, as the README now says. No finding, no small correction and no format note. The printed page numbers, and the other five books, could not be read; that is left to the human reviewers.

## Questions for the author

- Does Viana's Thm 6.8 give the formula of 6.3 for every stationary measure, or as a maximum over stationary measures? The statement for every stationary measure under strong irreducibility is true (Benoist–Quint draft, Thm 4.28, has it in that form), but Viana's book could not be read, so I could not check that the locator supports that form.

## Previous findings

The previous review, of `4cb7ac2`, had no finding (R), no small correction (C) and no format note (N) open. Its second question (whether (4.13)–(4.14) are the displays that define the mean exponent) is answered by the changed passage and confirmed in the text: (4.13) defines `δ(g) = (1/d) log |det g|` and (4.14) defines `δ_μ = ∫ δ dμ`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.3 Furstenberg, `λ_0 > (1/d) ∫ log |det g| dν` (locator sentence changed) | `ν` on `c·SL(d)`; `{diag(a, 1/a), antidiagonal (a, 1/a)}`; `d = 1`; irrational rotation | scaling: both sides shift by `log |c|`, normalised set unchanged; monomial group: `λ_0 = 0 = δ`, strict fails, excluded (axes permuted); `d = 1`: normalised set `{±1}`, bounded, excluded; rotation: `0 > 0` fails, bounded, excluded | true; agrees with the source's Thm 4.31 | none |
| "unbounded after normalising to determinant `±1`" against the source's "image of `Γ_μ` in `PGL(V)` not bounded" | `g = diag(2ⁿ, 2ⁿ)`; `g = diag(2ⁿ, 2⁻ⁿ)` | scalars: normalised to the identity, bounded on both sides; `diag(2ⁿ, 2⁻ⁿ)`: norm `2ⁿ` after normalisation, unbounded in `PGL` | the two hypotheses agree; taking the closure does not change boundedness | none |
| Lean `lyapunovExponent_zero_gt_iid` against the changed sentence | moment hypothesis; junk value at `det g = 0` | source's `log N(g)`, `N = max(‖g‖, ‖g⁻¹‖)`, integrable iff `log⁺‖g‖ + log⁺‖g⁻¹‖` is; `0 ^ (−1/d) = 0` in Mathlib, so a singular limit point maps to `0` and adds nothing unbounded | Lean matches README and source | none |

The diff changes no theorem statement; the rows for the untouched statements stand as in the previous review, of `4cb7ac2`.

- Source locators checked against the text: 5, all in the authors' draft of Benoist–Quint (author page, `walk.pdf`): §4.7 heading (line 3136), (4.13) (line 3143), (4.14) (line 3167), Thm 4.31 (lines 3169–3176), Cor 4.32 and Remark 4.34 (lines 3178–3203). Numbers agree with the README; the draft's pages (81–82) are not the printed pages (70–71), which were not checked.
- Library declarations opened at the pin: none new; the changed passage names no library declaration.
- Cross-roadmap citations resolved: the diff adds none; no citation is found nowhere, and no open pull request drops a cited id.
- Dependency check: `depcheck: 45 roadmaps, 387 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: 33 `sorry` warnings, no error; the file is unchanged since `4cb7ac2`, so the one-tactic probe and the signature comparison of the earlier reviews stand.
- Automatic checks: all pass except the one on pull-request numbers in the README (set aside below).
- Pull request text against the head: title and description unchanged and still accurate (new roadmap; suppliers ProbabilisticAndMetricNumberTheory §4.1 and EigenvalueAndSingularValueInequalities §2.4 on main; 52 declarations, 33 `sorry`); the 5 changed lines alter nothing they state.

Overlap check: read ClassicalErgodicTheory, BernoulliPercolation, MartingaleCentralLimitTheorem (main, by vocabulary), RandomTelegraphProcess, KestenStigumAndCriticalBranching (open, by vocabulary; neither names Kingman, Lyapunov exponents or Furstenberg); nothing shared. Birkhoff's theorem: owner ProbabilisticAndMetricNumberTheory §4.1; exterior-power norm formula: owner EigenvalueAndSingularValueInequalities §2.4; critical probability: owner BernoulliPercolation §1.3, not consumed. The third list (results and headings) is empty. The diff adds no object.

Source independence: changed passages only; 1 passage compared with 1 source (Benoist–Quint, authors' draft, lines 3143–3176), none shared beyond the names of the objects; largest share Viana 2014, 23 of 64 locators; contents not compared with Viana 2014 (table of contents not read; the diff adds, removes and reorders no layer).

Research link: Layers 4–6 state the Furstenberg–Kesten, Oseledets and Furstenberg theorems on which Pesin theory, one-dimensional Anderson localisation and the limit theorems of Benoist–Quint (2016) build; Layer 7 underlies the shape theorem of first-passage percolation. Rests on the README's Downstream consumers and Beyond sections.

## Not verifiable

- Benoist–Quint 2016, printed edition: paywalled, recorded as uncertified. The theorem, corollary, remark and equation numbers were confirmed in the authors' draft; the printed pages 70–71 were not.
- Kallenberg 2021: paywalled, recorded as uncertified; locators for 2.2–2.5 unverified.
- Viana 2014, Viana–Oliveira 2016, Durrett 2019, Barreira 2017: no legal copy was read in this or the earlier rounds; the sampled locators into these books are unverified (the diff touches none of them).
- The author's repository lean-CKMA at commit `f4bd822`, named in "Prior formalization": not opened.

Automatic checks set aside as false positives: the rule against pull-request numbers in the README flags line 815, where two Mathlib pull-request numbers stand in a parenthesis of "Prior formalization" to identify prior work in another project; they are not references to this project's process.

## Source issues

- none

## For the human reviewers

- **Not tested.** Viana 2014 has the largest share of locators (23 of 64); neither its text nor its table of contents could be read, so wording and arrangement were not compared with it or with Kallenberg, Viana–Oliveira, Durrett and Barreira.
- **Licence.** The README's "Prior formalization" names the author's own repository lean-CKMA (Apache 2.0, commit `f4bd822`) as proving Kingman's `L¹` form; `Suggested.lean` was not compared with that repository.
- **Licence.** Benoist–Quint was checked in the draft on Benoist's own page, not the Springer edition the README cites; statement numbers agree, printed pages were not compared.
- **Scope.** All six sources are published monographs or textbooks (Cambridge, Springer, Birkhäuser); the README names Pesin theory and Anderson localisation as consumers.

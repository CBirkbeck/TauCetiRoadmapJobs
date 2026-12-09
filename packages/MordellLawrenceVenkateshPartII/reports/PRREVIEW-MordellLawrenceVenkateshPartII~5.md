# Review of MordellLawrenceVenkateshPartII (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `7d85c93`. The four Eulerian supplier gaps of Layer 8 are now citations of ClassicalArithmeticCompletion §§2.82–2.85. Those sections were checked at this head against the contracts they replace and against §§8.3 and 8.8, which cite them (recomputed for n ≤ 5, with negative controls). Also checked: the dependency check (no problem), the elaboration (`sorry` the only warning) and the pull request's text. There is no finding. There are two small corrections, neither blocking. The ownership paragraph still lists only §§2.18, 2.39 and 2.56 of ClassicalArithmeticCompletion. In untouched text, 53 locators give line numbers of a text extraction instead of the source's own numbering. Nothing is left for a human to decide.

## Previous findings

- D01 (deferred: the plan did not declare `gap:griffiths-residue-hodge-filtration`) — repaired. The plan's `gaps` now lists that slug with ComplexComparisonPartII §C5.3, matching its use in §8.6 and in the README's ComplexComparisonPartII contract. The previous review raised no other open finding.

## C01 — The ownership paragraph names only three of the seven ClassicalArithmeticCompletion sections that Layer 8 now consumes

A reader of Scope and ownership does not learn that four statements of Layer 8 come from that roadmap: the moments of the descent number, closure of log-concave sequences under convolution and reflection, support and log-concavity of the rows, and the descent central limit theorem. The bullet at line 3135 still reads "**ClassicalArithmeticCompletion** §§2.18, 2.39 and 2.56 own Eulerian numbers, their basic identities and unimodality." But the Layer 8 Dependencies (line 2502) and the supplier contract (lines 3367–3377) now cite §§2.82–2.85 as well. The smallest repair would be: "§§2.18, 2.39, 2.56 and 2.82–2.85 own Eulerian numbers, their basic identities, unimodality and log-concavity of the rows, the mean, variance and central limit theorem of the descent number, and closure of log-concave sequences under convolution and reflection."

## C02 — Untouched text: README, throughout — 53 locators cite a line of a text extraction, which a reader holding the published source cannot resolve

Most stand beside a theorem and a printed page, such as "LS, Lemmas A.2–A.3, p. 91, LS line 4245" in §8.3 (line 2332). There the line number is noise. In §5.8 (line 1810), however, "(LS line 3572)" is the only locator for the step that a unipotent kernel makes `H¹(ℚ_p, P) → H¹(ℚ_p, L)` bijective. A reader cannot find it. The repair is to delete the extraction line numbers where a theorem and page are given. At line 1810, write "LS, proof of Lemma 8.10, p. 78", which is the locator §2.11 gives for the same step at line 1121. The other instances are in the same style: lines 135, 564, 571, 777, 787–788, 1037, 1121, 1190, 1341, 1544, 1771, 1868–1869, 1910, the Source corrections (lines 3002–3070), and the gap contracts at lines 3422, 3445 and 3535.

## Verified sound

| Statement | Instances tried | Roadmap side | Supplier or independent side | Result |
|---|---|---|---|---|
| Contract §2.84: row support, log-concavity for `q ≥ 1` | n = 0, 1, 3, 5; q = 0 under ℕ subtraction | n = 0 supported on {0}; row 5: 26² = 676 ≥ 66, 66² = 4356 ≥ 676; q = n − 1: 1 ≥ 26·0 | §2.84 (a), (c) state the same, no hypothesis on n; at q = 0, ℕ subtraction gives 1 ≥ 1·4 for n = 3, false, so `q ≥ 1` is needed | holds |
| Contract §2.83: convolution and reflection keep the four properties | (1,2,1)∗(1,1); (1,0,0,1)∗(1,1); n = 3 row with its reflection | (1,3,3,1): 9 ≥ 3; internal zero gives (1,1,0,1,1), 0 < 1·1 | §2.83 hypotheses (i)–(iv) are the contract's four; β for n = 3 is (1,8,18,8,1)/36, 64 ≥ 18, 324 ≥ 64 | holds |
| Contract §2.82: mean `(n−1)/2`, variance `(n+1)/12`, `n ≥ 2` | n = 1, 2, 4 | n = 2: Σ q·A = 1, Σ (q − ½)²·A = ½; n = 4: 36 and 10 | 2!·½ = 1, 2!·3/12 = ½; 4!·3/2 = 36, 4!·5/12 = 10; n = 1 gives 0 ≠ 2/12; supplier's mean holds from n ≥ 1 | holds |
| Contract §2.85: descent CLT, `√n` scaling, variance `1/12` | n = 2, 3; the limit | Var Z_n = (n+1)/(12n): 1/8 at n = 2 | Z_2 = ±1/(2√2), square 1/8; n = 3 Bernoulli parameters (3 ± √3)/6 sum to 1, variances to 1/3; limit 1/12 | holds |
| §8.3 second moment `(n+1)/6` and log-concavity (Needs changed) | n = 2, 3, 4 | (n+1)/6 = 1/2, 2/3, 5/6 | n = 4: autocorrelation (244,143,22,1)/576, 2(143+88+9)/576 = 5/6; 143² ≥ 244·22, 22² ≥ 143; LS Lemmas A.2–A.3, p. 91 | holds |
| §8.8 normal-limit estimates (Needs changed) | n = 1, 2; the limit | E[(D/√n)²] = (n+1)/(6n) ≤ 1/4 for n ≥ 2 | n = 2: 1/4 exactly; n = 1: 1/3; E|N(0,1/6)|/2 ≈ 0.163 > 0; 40/√n < ½ iff n > 6400 | holds |
| `integralHypersurfaces_not_zariskiDense` (headline, unchanged) | `#check @` on a copy of the file | ∃ n₀ ∀ n ≥ n₀ ∃ D₀ ∀ d ≥ D₀ ∀ S ∃ homogeneous G ≠ 0 vanishing on good-reduction forms | README §9.3: same quantifier order and hypotheses; no binder lost | holds |
| Scope bullet on ClassicalArithmeticCompletion (C01) | sections Layer 8 cites | Scope, line 3135: §§2.18, 2.39, 2.56 | Layer 8 Dependencies: §§2.18, 2.39, 2.56, 2.82–2.85 | incomplete (C01) |

- Changed passages: the Needs lines of §§8.3 and 8.8, the Layer 8 Dependencies, and four bullets of the ClassicalArithmeticCompletion contract. The merge-base README was compared layer by layer: 11 layers, none removed or retitled, no item or Lean declaration removed.
- Cross-roadmap citations resolved: ClassicalArithmeticCompletion §§2.82–2.85 at this head (this pull request adds them, and no other open head defines those numbers) and §§2.18, 2.39, 2.56 on main. Its new supplier, MathematicalStatisticsAsymptotic §1.2 (Lindeberg–Feller), is on main and cites neither roadmap.
- Source locator checked: LS Lemmas A.2–A.3, p. 91 (LS lines 4245–4254), for §8.3, the only seeded-sample target in the changed text.
- Library declarations opened at the pin: Mathlib `TendstoInDistribution` (`Mathlib/MeasureTheory/Function/ConvergenceInDistribution.lean` line 64), `gaussianReal` (`Mathlib/Probability/Distributions/Gaussian/Real.lean` line 220), `tendstoInDistribution_iff_tendsto_charFun` (`Mathlib/MeasureTheory/Measure/LevyConvergence.lean` line 251).
- Automatic checks: the worker's run passed. A rerun passed every check of this folder; its only failure lists the files of the other folders this pull request revises (set aside below). Dependency check: `depcheck: 48 roadmaps, 202 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. The diff outside the pull request's own folders is empty.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `sorry` at line 94. `#check @` of the four declarations on a copy of the file gives types as in README §§9.1 and 9.3; no binder lost. File unchanged by this pull request.
- Declared gaps: the four Eulerian contracts are now citations, and the six other gaps are unchanged. The board plan still lists the four Eulerian slugs, which the README no longer uses.
- Pull request text: the table row "ClassicalArithmeticCompletion | §§2.82–2.85" and "Every cited roadmap is on `main`" agree with this head. The description states that it revises consumer roadmaps; for this folder it removes no section, headline or declaration and adds no supplier.

Overlap check: read SheafConvolutionOnAbelianVarieties, MordellLawrenceVenkatesh and GaloisSectionsPadicPeriodMaps (the closest lists; none by results). None owns an Eulerian or descent statement. The objects the change touches (Eulerian moments, row log-concavity, log-concave convolution, the descent CLT) have one owner, ClassicalArithmeticCompletion §§2.82–2.85; a search of main and the open heads finds no other. Open pull requests #2772 and #4770 also change ClassicalArithmeticCompletion, and both merge cleanly with this head.

Source independence: changed passages only. Six passages (the four contract bullets and the two Needs lines) were compared with 1 source (LS, Lemmas A.1–A.3, pp. 90–91); nothing is shared beyond forced formulas (`(n + 1)/12`, `(n + 1)/6`). The largest share is LS, 83 of about 120 locators. The change adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layers 0–6 and 10 are the method and main theorems of Lawrence–Sawin (2025, Annals of Mathematics). Layers 7–9 extend Lawrence–Venkatesh (2020, Inventiones), whose §10 Eulerian estimates Layer 8 restates. This rests on the README's overview and references and on the LS text read.

## Not verifiable

- LV, Lemma 10.3 and (10.9)–(10.12), printed pp. 972–974 (cited by §§8.3 and 8.8): recorded as uncertified, with no text in the cache.
- Seeded-sample targets outside the changed text (§§0.5, 1.5, 3.3, 4.5, 5.3, 5.7, 7.8, 9.1, 9.3, 10.3, 10.5, 10.6, 10.9, 10.10): untouched and unaffected by the change, so not checked again in this review.
- Public formalisations outside the pinned libraries matching the `Suggested.lean` declarations: not searched.

Automatic checks set aside as false positives: when rerun by hand, the check for files changed outside the folder listed the 45 files of the 43 other roadmap folders this pull request also revises, each of which has its own review.

## Source issues

- **Misprint** in LS at proof of Lemma A.1, the paragraph after the GO computation, p. 90: the source says the Eulerian distribution is asymptotically normal with variance √n/12; it should be variance (n + 1)/12, standard deviation about √(n/12); affects nothing.

## For the human reviewers

- none

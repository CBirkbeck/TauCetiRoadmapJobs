# Review of MordellLawrenceVenkateshPartII (pull request #4811 at ac43bb3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `7d85c93`. The change turns the four Eulerian supplier gaps of Layer 8 into citations of ClassicalArithmeticCompletion §§2.82–2.85; those sections were read at this head (they changed since the last review, in wording and supplier lines only) and set against the contracts they replace and against §§8.2, 8.3 and 8.8, with the moments, the difference law and log-concavity recomputed for n ≤ 7. The dependency check, the elaboration (`sorry` the only warning) and the pull request's text were checked as well. There is no finding. Two small corrections stand from the previous review, neither blocking: the ownership paragraph names three of the seven ClassicalArithmeticCompletion sections now consumed, and, in untouched text, 53 locators give line numbers of a text extraction. Nothing is left for a human to decide.

## Previous findings

- The previous review raised no finding. Its two small corrections are not repaired, the folder being unchanged since the head it read; they are C01 and C02 below.

## C01 — The ownership paragraph names only three of the seven ClassicalArithmeticCompletion sections that Layer 8 now consumes

A reader of Scope and ownership does not learn that four statements Layer 8 uses belong to that roadmap: the mean and variance of the descent number, closure of log-concave sequences under convolution and reflection, the support and log-concavity of the Eulerian rows, and the central limit theorem for descents. The bullet at line 3135 reads "**ClassicalArithmeticCompletion** §§2.18, 2.39 and 2.56 own Eulerian numbers, their basic identities and unimodality", while the Layer 8 Dependencies (line 2502) and the supplier contract (lines 3364–3377) cite §§2.82–2.85 too. The smallest repair: "§§2.18, 2.39, 2.56 and 2.82–2.85 own Eulerian numbers, their basic identities, unimodality and log-concavity of the rows, the mean, variance and central limit theorem of the descent number, and closure of log-concave sequences under convolution and reflection."

## C02 — Untouched text: README, throughout — 53 locators cite a line of a text extraction, which a reader holding the published source cannot resolve

Most stand beside a theorem and a printed page, as in "LS, Lemmas A.2–A.3, p. 91, LS line 4245" in §8.3 (line 2332), where the line number can simply go. In §5.8 (line 1810) "(LS line 3572)" is the only locator for the step that makes `H¹(ℚ_p, P) → H¹(ℚ_p, L)` bijective; "LS, proof of Lemma 8.10, p. 78", the locator §2.11 gives for the same step (line 1121), would replace it. This is for a separate pull request.

## Verified sound

| Statement | Instances tried | Roadmap side | Supplier or independent side | Result |
|---|---|---|---|---|
| Contract bullet §2.84: support of the rows; `A(n,q)² ≥ A(n,q−1)·A(n,q+1)` for `q ≥ 1` | n = 0…7 by enumeration of permutations; q = 0 with ℕ subtraction | rows (1), (1), (1,1), (1,4,1), (1,11,11,1), (1,26,66,26,1), …; log-concave for every n ≤ 7 | §2.84 (a), (c) say the same; row 5: 676 ≥ 66, 4356 ≥ 676; at q = 0, n = 3, junk `q − 1 = 0` gives 1 ≥ 1·4, false, so `q ≥ 1` is needed | holds |
| Contract bullet §2.83: convolution and reflection keep the four properties | (1,2,1)∗(1,1); (1,0,0,1)∗(1,1); (1,−1,1)∗(1,1) | (1,3,3,1), 9 ≥ 3 | §2.83 (i)–(iv) are the four; internal zero gives (1,1,0,1,1), 0 < 1; negative entry gives (1,0,0,1) | holds |
| Contract bullet §2.82: mean `(n−1)/2`, variance `(n+1)/12`, `n ≥ 2` | n = 0…7 | n = 4: Σq·A = 36, Σ(q−3/2)²·A = 10; n = 7: 15120, 3360 | n!·(n−1)/2 = 36, 15120; n!·(n+1)/12 = 10, 3360; n = 1: 0 ≠ 1/6, so `n ≥ 2` is needed | holds |
| Contract bullet §2.85: descent CLT, `√n` scaling, variance `1/12` | n = 2, 3, 5 | Var Z_n = (n+1)/(12n): 1/8, 1/9, 1/10 | §2.85: Bernoulli product from real roots, Lindeberg–Feller; n = 3 parameters 1/(3 ∓ √3) sum to 1, variances to 1/3; limit 1/12 | holds |
| §8.2 difference law `β_j = Σ_q α_q α_(q−j)` (cited by the changed Needs of §8.3; sampled) | n = 2…7 | n = 2: (1/4, 1/2, 1/4); n = 3: β₀ = 1/2, β_±1 = 2/9, β_±2 = 1/36; sums 1 | LS Lemma A.2, p. 91 (LS lines 4237–4245): same quotient, normalised to sum 1, symmetric | holds |
| §8.3 second moment `(n+1)/6`, log-concavity on `|j| ≤ n−1` (Needs changed) | n = 2…7 | Σ j²β_j = 1/2, 2/3, 5/6, 1, 7/6, 4/3 | (n+1)/6 the same six values; β log-concave and support exactly `[−(n−1), n−1]` for each; LS Lemma A.3, p. 91 (LS line 4250) | holds |
| §8.8 normal-limit estimates (Needs changed; sampled) | n = 1, 2, 7; the limit | E[(D/√n)²] = (n+1)/(6n) ≤ 1/4 for n ≥ 2, 1/3 at n = 1 | Σ_(a>0) a·β_a = 0.25, 0.278, 0.330, 0.365, 0.401, 0.432 for n = 2…7, ratio to √n ≈ 0.163 = √(1/6)·√(2/π)/2; 40/√n < ½ iff n > 6400 | holds |
| §8.4 consumer of β₀ (unchanged; context) | n = 2…7 | β₀ ≤ 1/2 | 1/2, 1/2, 61/144, 571/1440, 47227/129600, 6907/20160 | holds |
| `integralHypersurfaces_not_zariskiDense` (headline, unchanged) | elaborated type read against §9.3 | ∃ n₀ ∀ n ≥ n₀ ∃ D₀ ∀ d ≥ D₀ ∀ S ∃ G ≠ 0 homogeneous, vanishing on good-reduction forms | §9.3: same quantifier order; `n₀, D₀ ≥ 4` in prose follows by enlarging the bounds | holds |
| Scope bullet on ClassicalArithmeticCompletion (C01) | sections Layer 8 cites | line 3135: §§2.18, 2.39, 2.56 | line 2502: §§2.18, 2.39, 2.56, 2.82–2.85 | incomplete (C01) |

- Changed passages reviewed: the Needs lines of §§8.3 and 8.8, the Layer 8 Dependencies, four bullets of the ClassicalArithmeticCompletion contract. Merge-base README against head: 11 layers, none removed, retitled or added; no heading or Lean declaration removed.
- Cross-roadmap citations resolved: ClassicalArithmeticCompletion §§2.82–2.85 at this head (lines 4466–4547 of its README; main ends Layer 2 at §2.81, and a search of the open heads finds these sections in this pull request only); §§2.18, 2.39, 2.56 on main. §2.85's supplier, MathematicalStatisticsAsymptotic §1.2 with `tendstoInDistribution_sum_of_lindeberg`, is on main and cites neither roadmap.
- Source locators checked against the text: LS Lemma A.2 and Lemma A.3, p. 91 (LS lines 4245–4254), for §§8.2 and 8.3; LS proof of Lemma A.1, p. 90 (LS line 4230), for the source issue.
- Dependency check output: `depcheck: 48 roadmaps, 202 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/MordellLawrenceVenkateshPartII/Suggested.lean` gives one warning, `sorry` at line 94. The file is unchanged by this pull request; the elaborated types of its four declarations agree with README §§9.1 and 9.3, no binder lost. No padding probe was rerun on the unchanged file.
- Automatic checks: the worker's run on this head passed every check. Every file the pull request changes lies in a roadmap folder it names as its own.
- Declared gaps: the four Eulerian contracts are now citations and the README no longer uses their slugs (the board plan still lists them); the six other gaps are untouched.
- Pull request text: the row "ClassicalArithmeticCompletion | §§2.82–2.85", the dependency of §2.85 on MathematicalStatisticsAsymptotic §1.2 and "Every cited roadmap is on `main`" agree with this head; for this folder the change removes no section, headline or declaration.

Overlap check: read SheafConvolutionOnAbelianVarieties, MordellLawrenceVenkatesh, GaloisSectionsPadicPeriodMaps; nothing shared. The objects the change touches (descent moments, row log-concavity, log-concave convolution, the descent central limit theorem) have one owner, ClassicalArithmeticCompletion §§2.82–2.85.

Source independence: changed passages only; 6 passages (the four contract bullets, the two Needs lines) compared with 1 source (LS, Lemmas A.1–A.3, pp. 90–91), none shared beyond forced formulas; largest share LS, the majority of the README's locators (count not redone: the change adds no locator); contents not compared, the change adding, removing and reordering no layer.

Research link: Layers 0–6 and 10 carry the method and main theorems of Lawrence–Sawin (2025), Shafarevich finiteness for hypersurfaces in abelian varieties; Layers 7–9 extend Lawrence–Venkatesh (2020), whose §10 Eulerian estimates Layer 8 states. Rests on the README's overview and references and on the LS text read.

## Not verifiable

- LV, Lemma 10.3 and (10.9)–(10.12), printed pp. 972–974 (cited by §§8.3 and 8.8): settled as uncertified, no text to read; the statements were checked by computation instead.
- Seeded-sample targets outside the changed and affected text (§§1.5, 1.9, 2.3, 2.7, 2.8, 2.10, 3.3, 5.9, 7.3, 7.6, 7.8, 10.6, 10.8): untouched by the change and not cited by it, so not checked in this review of the change.
- Public formalisations outside the pinned libraries matching the `Suggested.lean` declarations: not searched; the file is unchanged.

## Source issues

- **Misprint** in LS at proof of Lemma A.1, the paragraph introducing inequality (9), p. 90: the source says the Eulerian numbers are asymptotically normal with variance √n/12; it should be variance (n + 1)/12, that is standard deviation about √(n/12); affects nothing.

## For the human reviewers

- none

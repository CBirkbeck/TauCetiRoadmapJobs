# Review of ProbabilisticAndMetricNumberTheory (pull request #3267 at 517882c)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `517882c`; this round read the pull request's title and description against the head and the folder's change. They describe the change correctly: a revision of the roadmap on main that adds §2.5a and removes nothing, with the theorem stated as the README and `Suggested.lean` state it. No finding. Two small corrections (one about a sentence of the description, one carried, about untouched text and to be settled in another roadmap), no format note; nothing is left for a human to decide.

## C01 — The description says the Checks show that the multiplier q "cannot be improved"; they show that it cannot be dropped

The description's third bullet reads "The Checks show that the multiplier `q` and the power `N^s` cannot be improved." For the power this is what the second Check of §2.5a computes (P(n) = n^s/(4N^s): the sum has modulus at least N/√2 while ‖q • α s‖ = q/(4N^s) ≥ 1/(4N^s) for every 1 ≤ q < 2N^s). For the multiplier the first Check shows less than the sentence says: with P(n) = n(n+1)/2 the sum is N, δ = 1 and ‖α 2‖ = 1/2, so q = 1 fails and q = 2 works. That excludes a statement without q; it says nothing about the size q ≤ Cδ^(−C), which no Check tests. The README's own wording is the accurate one: "The Checks show that the multiplier `q` cannot be dropped and that the power `N^s` is sharp."

## C02 — Untouched text: the finite van der Corput inequality is stated as owned both here (§2.5) and in ExplicitZetaBounds §4.2

Carried from the previous reviews; nothing in this pull request touches it and it need not be settled here. The scope paragraph (README line 7106) says "The finite van der Corput estimate and the entropy-decrement argument belong here", and §2.5 states the inequality for complex b. ExplicitZetaBounds on main states the same inequality in its §4.2 (its README line 1199) and lists "finite van der Corput inequality for complex coefficients" among what it owns (its line 3593), without citing §2.5 here. This roadmap is the earlier one, so the repair is on the other side: ExplicitZetaBounds §4.2 cites §2.5 for the modulus form and keeps its real-part form and corollaries.

## Previous findings

The previous report (of `517882c`) had no finding (no R01); its other remark is accounted for here.

- C01 (two owners of the finite van der Corput inequality) — not repaired, untouched text: "The finite van der Corput estimate and the entropy-decrement argument belong here." Carried as C02 above.

## Verified sound

| Statement | Instances | Values | Result | Change |
|---|---|---|---|---|
| Description's theorem = `weyl_sum_coefficients_inverse` (§2.5a) | s = 0; s = 2, P(n) = n(n+1)/2; q = 1 on the same P | s = 0: range 1 ≤ j ≤ 0 empty, q = 1. s = 2: sum N, δ = 1, q = 2 gives ‖2·½‖ = 0 for j = 1, 2. q = 1: ½ > C/N² once N > √(2C) | description, README and Lean agree; q needed | — |
| Description: "the power N^s cannot be improved" (second Check) | s = 1, N = 10, α 1 = 1/40 | modulus sin(π/4)/sin(π/40) = 0.7071/0.0785 = 9.01 ≥ 10/√2 = 7.07; ‖q/40‖ = q/40 ≥ 1/40 for q < 20 | true | — |
| Description: "the multiplier q cannot be improved" (first Check) | P(n) = n(n+1)/2 | q = 1 fails (‖α 2‖ = ½), q = 2 works; bound q ≤ Cδ^(−C) not tested (δ = 1) | shows "cannot be dropped" only | C01 |
| `weyl_sum_linear_inverse` (cited by the description's list) | N = 2, α = ¼; N = 2, α = ½; N = 1 | α = ¼: \|1 + i\| = √2, δ = √2/2, 1/(2δN) = 0.354 ≥ 0.25. α = ½: sum 0, no δ > 0. N = 1: δ ≤ 1, ‖α‖ ≤ ½ ≤ 1/(2δ) | holds | — |
| Description: "a locator in Tao, §1.1.2" for each of the five statements | Exercise 1.1.19, 1.1.20, Lemma 1.1.14, Exercise 1.1.21, Lemma 1.1.16 | TAO-HOFA-1.1 lines 767, 772, 782, 809, 819; §1.1.2 runs from line 605 to line 963 | all five inside §1.1.2; Lemma 1.1.14's hypotheses as in the README | — |

The rows for the untouched statements stand as in the previous review, of `517882c`.

- Pull request text against the change: title and five description claims read against the diff from the merge base (99 lines; one heading added, none removed; six Lean declarations added, none removed or restated; no layer removed or retitled; nothing outside the folder). The Summary, the Scope paragraph (with the ExplicitZetaBounds Layer 4 boundary), the Mathlib supplier contract and `Suggested.lean` are each changed as the description says; no roadmap supplier is added or dropped.
- "Planned roadmaps on nilsequences and the Gowers inverse theorem consume this section": resolved at the open heads — PolynomialOrbitsAndCubeGroups (README lines 491, 512, 517, 840), NilsequenceEquidistribution (lines 45, 195, 232, 741, 802) and GowersInverseTheorem (lines 171, 173, 782, 862) cite §2.5a by name and section and restate none of its statements.
- Source locators checked against the text: 5 (the five §2.5a locators, for the description's claim); the seeded sample falls in no changed passage (the folder did not change).
- Library declarations opened at the pin: none new; no changed text names one.
- Cross-roadmap citations resolved: ExplicitZetaBounds §4.2 on main (README lines 1199, 3593) for C02; the three consumers above.
- Automatic checks: all passed on this head, run again (every count 0, `OK`). Dependency check with `--movable`: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 71 warnings, all `declaration uses sorry`, no error.
- Overlap check: read PolynomialOrbitsAndCubeGroups, NilsequenceEquidistribution and GowersInverseTheorem (open; they cite §2.5a and do not restate it), ExplicitZetaBounds, SieveMethodsAndPrimePatterns and Equidistribution (main); no other roadmap states Vinogradov's lemma or the Weyl-sum inverse theorems; the finite van der Corput inequality is stated here (§2.5, the earlier owner) and in ExplicitZetaBounds §4.2 (C02, untouched text).
- Source independence: changed passages only — none changed in the folder; the description's statement of the theorem compared with 1 source (TAO-HOFA-1.1 Lemma 1.1.16, line 819), none shared; largest share TAO-HOFA-1.1, 115 of 547 locators; contents not compared again, since no layer was added, removed or reordered.
- Research link: The README's headlines are Erdős–Kac, the Duffin–Schaeffer theorem (Koukoulopoulos–Maynard 2020), mass transference (Beresnevich–Velani 2006), Matomäki–Radziwiłł 2016 and Tao's 2016 logarithmic Chowla theorem; §2.5a is the abelian case of the Green–Tao single-scale nilpotent equidistribution theorem (TAO-HOFA-1.1 Remark 1.1.21, line 940).

## Not verifiable

- none.

## Source issues

- none

## For the human reviewers

- none

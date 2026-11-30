# Review of ProbabilisticAndMetricNumberTheory (pull request #3267 at 517882c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `2bc3877`: the second small-N case in the route for `weyl_sum_leading_coefficient_inverse` (§2.5a) now reads "N ≤ C″δ^(−C″) for some C″ depending on s". The bound was recomputed, including at δ = 1, and is true, so the earlier format note is repaired; no finding. One small correction (carried, about untouched text and to be settled in another roadmap), no format note; nothing is left for a human to decide.

## C01 — Untouched text: the finite van der Corput inequality is stated as owned both here (§2.5) and in ExplicitZetaBounds §4.2

Carried from the two previous reviews; this change does not touch it and it need not be settled in this pull request. The scope paragraph (README line 7106) says "The finite van der Corput estimate and the entropy-decrement argument belong here", and §2.5 states the inequality for complex b. ExplicitZetaBounds on main states the same inequality in its §4.2 (its README line 1199) and lists "finite van der Corput inequality for complex coefficients" among what it owns (its line 3593), without citing §2.5 here. This roadmap is the earlier one, so the repair is on the other side: ExplicitZetaBounds §4.2 cites §2.5 for the modulus form and keeps its real-part form and corollaries.

## Previous findings

The previous report (of `2bc3877`) had no finding (no R01); its other remarks are accounted for here.

- C01 (two owners of the finite van der Corput inequality) — not repaired, untouched text: carried as C01 above.
- N01 (`δ^(−O(1))` beside explicit constants) — repaired: "fail only when N ≤ C″δ^(−C″) for some C″ depending on s, and then q = 1 works".

## Verified sound

| Statement | Instances | Values | Result | Change |
|---|---|---|---|---|
| Route, second small-N case (§2.5a, README line 2960) | failure of H ≥ 100/δ′; failure of ε < δ′/100; δ = 1 | H < 100/δ′ with H = ⌊δ^(C′)N/4⌋ gives N < 4δ^(−C′)(100/δ′ + 1); ε ≥ δ′/100 gives N^(s−1) ≤ 100δ^(−O(1)); δ = 1: N ≤ 4(100/c_s + 1), a constant depending on s | both of the form N ≤ C″δ^(−C″), C″ = C″(s) | — |
| "then q = 1 works" | N ≤ C″δ^(−C″), δ ≤ 1 | N^s ≤ C″^s δ^(−sC″); ‖α s‖ ≤ 1/2 ≤ Cδ^(−C)/N^s once C ≥ max(C″^s, sC″); q = 1 ≤ Cδ^(−C) | holds | — |
| `weyl_sum_leading_coefficient_inverse` (statement the route serves) | s = 0; δ > 1; N = 1 | s = 0: q = 1, ‖x‖ ≤ 1/2; δ > 1: hypothesis fails since \|sum\| ≤ N; N = 1: 1/2 ≤ Cδ^(−C) for C ≥ 1, δ ≤ 1 | statement unchanged, consistent with the route | — |

The rows for the untouched statements stand as in the previous review, of `2bc3877`.

- Source locators checked against the text: none new; the diff adds no locator, and the seeded sample falls in no changed or affected passage.
- Library declarations opened at the pin: none new; the changed sentence names no declaration.
- Cross-roadmap citations resolved: ExplicitZetaBounds §4.2 on main (README lines 1199, 3593) for C01; the changed sentence adds no citation.
- Automatic checks: all passed on this head. Dependency check with `--movable`: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 71 warnings, all `declaration uses sorry`, no error; the file is unchanged since `aef6e3e` (imports `Mathlib` and two `TauCeti.*` modules, no `set_option`).
- Record and pull request text: no layer or heading removed or retitled (0 removed, §2.5a added); nothing outside the folder changes; the title and description still describe the head (the changed line alters no statement, section or supplier).
- Overlap check: read ExplicitZetaBounds (main), SieveMethodsAndPrimePatterns and Equidistribution (main) as in the previous review, and the overlap list for this head (no other pull request changes this roadmap, no cited id dropped); nothing shared in the changed passage; the finite van der Corput inequality is stated here (§2.5) and in ExplicitZetaBounds §4.2 (C01, untouched text).
- Source independence: changed passages only — 1 passage (the small-N sentence of the route) compared with 1 source (TAO-HOFA-1.1, Exercise 1.1.21), none shared; largest share TAO-HOFA-1.1, 115 of 547 locators; contents not compared again, since no layer was added, removed or reordered.
- Research link: The README's headlines are Erdős–Kac, the Duffin–Schaeffer theorem (Koukoulopoulos–Maynard 2020), mass transference (Beresnevich–Velani 2006), Matomäki–Radziwiłł 2016 and Tao's 2016 logarithmic Chowla theorem; §2.5a is the abelian case of the Green–Tao single-scale nilpotent equidistribution theorem (TAO-HOFA-1.1 Remark 1.1.21, line 940).

## Not verifiable

- none in the changed passage.

## Source issues

- none

## For the human reviewers

- none

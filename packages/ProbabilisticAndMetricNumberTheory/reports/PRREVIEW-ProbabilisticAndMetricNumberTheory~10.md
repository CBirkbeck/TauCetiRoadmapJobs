# Review of ProbabilisticAndMetricNumberTheory (pull request #3267 at 2bc3877)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `aef6e3e`: the rewritten route for `weyl_sum_leading_coefficient_inverse` and the new sentence relating `circlePolynomial` to `torusPolynomial` in §2.5a. Every inequality of the new route was recomputed and holds, so the earlier remark on the route and the format note are repaired; no finding. One small correction (carried, about untouched text and mostly for another roadmap) and one format note, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: the finite van der Corput inequality is stated as owned both here (§2.5) and in ExplicitZetaBounds §4.2

Carried from the previous review; this change does not touch it and it need not be settled in this pull request. The scope paragraph (README line 7106) says "The finite van der Corput estimate and the entropy-decrement argument belong here", and §2.5 states the inequality for complex b. ExplicitZetaBounds on main states the same inequality in its §4.2 (its README lines 1196–1202) and lists "the finite van der Corput inequality for complex coefficients" among what it owns (its line 3593), without citing §2.5 here. This roadmap is the earlier one, so the repair is on the other side: ExplicitZetaBounds §4.2 cites §2.5 for the modulus form and keeps its real-part form and corollaries.

## N01 — The new route mixes explicit constants with `δ^(−O(1))`, which read literally at δ = 1 says N ≤ 1

In the route for `weyl_sum_leading_coefficient_inverse` (README line 2960) the first small-N case is written "N ≤ 44δ^(−C′−2)" and the second "fail only when N ≤ δ^(−O(1))"; at δ = 1 the second holds only with a constant in front (H < 100/δ′ allows N up to a constant depending on s). Writing "N ≤ Cδ^(−C)", as the statements do, would remove the ambiguity.

## Previous findings

The previous report (of `aef6e3e`) had no finding (no R01); its other remarks are accounted for here.

- C01 (route of the leading coefficient) — repaired: "fix C′ ≥ 2 and choose H = ⌊δ^(C′)N/4⌋, so that H ≤ δ²N/4. If H < 10δ^(−2), then N ≤ 44δ^(−C′−2) and q = 1 works"; the hypotheses of `vinogradov_lemma` are now named.
- C02 (two owners of the finite van der Corput inequality) — not repaired, untouched text: carried as C01 above.
- N01 (`circlePolynomial` beside `torusPolynomial`) — repaired: "`circlePolynomial` is the circle-valued, natural-index counterpart of the torus-valued, integer-index `torusPolynomial` of §2.6".

## Verified sound

| Statement | Instances | Values | Result | Change |
|---|---|---|---|---|
| Route, choice of H (§2.5a, s ≥ 2) | δ ≤ 1 from \|sum\| ≤ N, N ≥ 1; C′ ≥ 2; δ=1, C′=2; δ=1/2, C′=2 | δ^(C′) ≤ δ², so H ≤ δ²N/4; δ=1: H=⌊N/4⌋ ≤ N/4 (was H=N); δ=1/2: H=⌊N/16⌋ | lag count applies | — |
| Route, case H < 10δ^(−2) | general; δ=1; δ=1/2 | δ^(C′)N/4 < H+1 < 11δ^(−2), N < 44δ^(−C′−2); δ=1: N < 40 ≤ 44; δ=1/2: N < 640 ≤ 704; then N^s ≤ 44^s δ^(−s(C′+2)), ‖α s‖ ≤ 1/2 | q = 1 works | — |
| Route, case H ≥ 10δ^(−2) | δ²H = 10 (boundary); δ²H = 40 | (3/20)·10 − 1/2 = 1 = 10/10 (equality); 6 − 1/2 = 5.5 ≥ 4; H ≥ 10 ≥ 1 | count ≥ δ²H/10 | — |
| Route, induction and `vinogradov_lemma` | scale N−h; size of lag sum; failure of each hypothesis | N−h ≥ 3N/4; δ²N/4 ≥ (δ²/4)(N−h); ε=δ^(−O(1))/N^(s−1) ≥ δ′/100 gives N^(s−1) ≤ 100δ^(−O(1)); H < 100/δ′ gives N ≤ 4δ^(−C′)(100/δ′+1); ε < δ′/100 < 1/100 | both failures force N ≤ Cδ^(−C); q = 1 works | N01 (notation) |
| `weyl_sum_leading_coefficient_inverse` (statement the route serves) | s=0; N=1; δ>1 | q=1, ‖x‖ ≤ 1/2 ≤ Cδ^(−C)/1 for C ≥ 1 and δ ≤ 1; δ>1 vacuous (\|sum\| ≤ N) | holds; statement unchanged | — |
| `circlePolynomial` / `torusPolynomial` sentence | the two Lean definitions | `circlePolynomial (s) (α : ℕ → UnitAddCircle) (n : ℕ)`, line 294; `torusPolynomial (s) (α : ℕ → UnitAddTorus d) (n : ℤ)`, line 258; same sum over `range (s+1)`; `torusPolynomial` defined in §2.6 (README line 3134) | sentence true | — |

The rows for the untouched statements stand as in the previous review, of `aef6e3e`.

- Source locators checked against the text: none new; the diff adds no locator. The seeded sample falls in no changed or affected passage.
- Library declarations opened at the pin: none new; the changed text cites `fourier` and `Finset.range` only, as before.
- Cross-roadmap citations resolved: ExplicitZetaBounds §4.2 on main (README:1196, 1199, 3593) for C01; the changed passages add no citation.
- Automatic checks: all passed on this head. Dependency check with `--movable`: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 71 warnings, all `declaration uses sorry`; the file is unchanged since `aef6e3e` (imports `Mathlib` and two `TauCeti.*` modules, no `set_option`).
- Record and pull request text: no layer or heading removed or retitled; nothing outside the folder changes; the title and description still describe the head (the two changed lines alter no statement, section or supplier).
- Overlap check: read ExplicitZetaBounds (main), SieveMethodsAndPrimePatterns and Equidistribution (main) as in the previous review, and the overlap list for this head (no other pull request changes this roadmap, no cited id dropped); nothing shared in the changed passages; the finite van der Corput inequality is stated here (§2.5) and in ExplicitZetaBounds §4.2 (C01, untouched text).
- Source independence: changed passages only — 2 passages (the route sentence block and the `circlePolynomial` sentence) compared with 1 source (TAO-HOFA-1.1, Exercise 1.1.21 and Lemma 1.1.14), none shared; largest share TAO-HOFA-1.1, 115 of 547 locators; contents not compared again, since no layer was added, removed or reordered.
- Research link: The README's headlines are Erdős–Kac, the Duffin–Schaeffer theorem (Koukoulopoulos–Maynard 2020), mass transference (Beresnevich–Velani 2006), Matomäki–Radziwiłł 2016 and Tao's 2016 logarithmic Chowla theorem; §2.5a is the abelian case of the Green–Tao single-scale nilpotent equidistribution theorem (TAO-HOFA-1.1 Remark 1.1.21, line 940).

## Not verifiable

- none in the changed passages.

## Source issues

- none

## For the human reviewers

- none

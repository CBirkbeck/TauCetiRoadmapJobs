# Review of OrthogonalPolynomialsOnTheUnitCircle (pull request #3502 at 6f638da)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 74 lines changed since `44c00fc`: both remarks of the previous review are repaired, the rewritten harmonic-majorant step of 4.3 is correct and uses only pinned declarations, and the repairs introduce no new problem. There are no findings, no small corrections and no format notes. Four of the five book sources remain unread, which is reported to the human reviewers as before.

## Previous findings

- C01 — repaired: 4.3 now reads "This step is proved here: by the Parseval identity … and the mean value property of `u`", and *Scope and ownership* says the pinned Tau Ceti has the inequality "not the converse".
- N01 — repaired: 2.1 now cites "Simon, (2.4)–(2.5), §2", which is where Simon defines the Schur function of a measure and states its bound (simon lines 134–139).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.3 boundary-values route, rewritten step (harmonic majorant ⇒ Hardy element of squared norm ≤ `u(0)`) | `D = 1 + z`, `u = 2 + 2 Re z`; `D = 1`, `u = 1` | `|D|² = 1 + 2 Re z + |z|² ≤ u` on the disc; `∑|dₖ|² r^{2k} = 1 + r² ≤ 2 = u(0)`, limit `2 = u(0)` (sharp); `1 ≤ 1` | holds; circle mean of `u(r·)` is `u(0)`, monotone limit in `r` | none |
| *Scope and ownership*: "the pinned Tau Ceti has the inequality … not the converse" | `TauCeti/Analysis/Fourier/Hardy/` at the pin | `RadialMean.lean:41, 59` give `‖x‖² ≤ u(0)` from a majorant of a Hardy element's disk function; no `HarmonicMajorant.lean`, no existence statement | true at the pin | none |
| 2.1 locator "Simon, (2.4)–(2.5), §2" | Simon §2 | (2.4) `F = (1 + z f)/(1 − z f)` at simon line 135; (2.5) `|f| ≤ 1` at line 139; §3 starts with the Schur algorithm (line 343) | locator exact | none |
| 2.1–2.3 citations of NevanlinnaPickInterpolation §§1.1–1.3, 2.1, 2.3, 2.4, now by link | that roadmap on main | §2.3 states existence for every Schur sequence; §2.4 the finite-Blaschke criterion with the maximum-modulus argument; `IsSchurFunction`, `schurStep`, `schurParam` byte-identical to its `Suggested.lean` | resolved; the link target exists on main | none |

The rows for the statements the change does not touch stand as in the previous review, of `44c00fc`.

- Source locators checked against the text: 1 (the changed one), Simon (2.4)–(2.5), arXiv:math/0502485v1.
- Library declarations opened at the pin: `TauCeti/Analysis/Fourier/Hardy/RadialMean.lean:41, 59`, `TauCeti/Analysis/Fourier/Hardy/DiskFunction.lean:61` (`diskFunction_def`), `TauCeti/Analysis/Fourier/Hardy/Basic.lean:135` (`hardyBasis`), `TauCeti/Analysis/Complex/Poisson/Integral.lean:81`, `TauCeti/Analysis/Bochner/Herglotz.lean:199, 263` (Herglotz on positive-definite sequences, as the changed sentence says).
- Cross-roadmap citations resolved: NevanlinnaPickInterpolation §§1.1–1.3, 2.1, 2.3, 2.4 and its scope section, on main (it was at an open head in the previous review); the three copied definitions compared by `diff`: identical.
- Overlap check: read NevanlinnaPickInterpolation, PositiveDefiniteSequencesAndToeplitzForms, DiracScatteringAndNonlinearFourierTransform, AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials, StationaryTimeSeriesAndLinearPrediction, JacobiOperatorsAndIndeterminateMomentProblems; nothing shared (NevanlinnaPickInterpolation's scope re-read at this round: it owns Schur functions and Schur's theorem, copied and consumed here; the others as in the previous review, untouched by the change).
- Dependency check output: `depcheck: 23 roadmaps, 113 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder; no layer added, removed or reordered.
- Elaboration: `Suggested.lean` is unchanged since `44c00fc`; it elaborates with 26 `sorry` warnings and no error, and all `#check` lines resolve. The automatic checks report one form hit only (below).
- The pull request's text: the supplier list ("on main" for NevanlinnaPickInterpolation, now true), "not named in the README; no route uses it" for the post-pin harmonic-majorant theorem, the counts and the imports agree with this head; no correction.

Source independence: changed passages only; 3 passages compared with 1 source (Simon), none shared; largest share Simon, as in the previous review (57 of 138 named locators); arrangement not compared again (no layer added, removed or reordered). Golinskii, Khrushchev, Ismail and Nikolski could not be read.

Research link: Layers 2–4 are the base of Simon's OPUC theory (Simon 2005) used for Rakhmanov's theorem, the Szegő mapping, Killip–Simon and Denisov–Rakhmanov, and for Toeplitz-determinant asymptotics of the circular unitary ensemble; rests on the README's *Beyond this roadmap* and *Downstream consumers* and on Simon §§7–11.

## Not verifiable

- Golinskii 2020, Khrushchev 2008, Ismail 2005, Nikolski 2020 and Böttcher–Silbermann 2006: not readable legally, as in the previous review; the change touches one of their locators only by keeping it (Khrushchev, Theorem 8.2, p. 323, in 2.1), which stays unverified.

Automatic checks set aside as false positives: a section comment in `Suggested.lean` was reported as heading no declaration; it heads the block of `#check` lines that pin the library declarations of the supplier contracts, which is what such lines are for.

## Source issues

- none

## For the human reviewers

- **Not tested.** Golinskii (32 mentions), Khrushchev (29), Nikolski (14) and Ismail (6) could not be read; wording and arrangement were compared with Simon's survey only (57 mentions, the largest share).
- **Scope.** The README keeps a section "Beyond this roadmap" (line 946, its former parenthetical removed) listing the general strong Szegő theorem, Rakhmanov's theorem and the Szegő mapping as outside this roadmap; whether such a section belongs in a README is yours to decide.

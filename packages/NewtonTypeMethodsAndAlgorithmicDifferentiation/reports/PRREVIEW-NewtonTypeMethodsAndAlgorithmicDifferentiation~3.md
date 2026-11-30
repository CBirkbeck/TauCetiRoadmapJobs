# Review of NewtonTypeMethodsAndAlgorithmicDifferentiation (pull request #3237 at 94a7dc4)

**Verdict:** accepted

**Summary.** Accepted: the format note of the previous review is repaired (the central-difference Check of 7.2 now gives its step, and its three figures were recomputed and agree), and the reworded sentences on interval analysis agree with the open roadmap on verified enclosures. There is no finding, no small correction and no format note. As before, none of the nine cited books could be read from a legal place, so no locator was checked against its text; that and three points on reuse and scope are left to the human reviewers.

## Previous findings

- N01 — repaired: the Check of 7.2 now reads "agrees with central differences of step `1e-6` to relative accuracy `1.02e-7` (`1.02e-5` and `1.02e-3` for steps `1e-5` and `1e-4` …)"; recomputed `1.024e-7`, `1.024e-5`, `1.025e-3`.

The previous review had no finding (R) and no small correction.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.2 Check, `runTangent_eq_fderiv` against central differences | five-step program of 7.1 at `(0.7, 1.3, 0, 0)`, direction `(1,1,1,1)`, steps `1e-4`, `1e-5`, `1e-6` | `ẏ = (1.4, 11468.27469, 5.309492, -4.309492)`; relative error (Euclidean and max norm) `1.0246e-3`, `1.0236e-5`, `1.0237e-7`; factor 100 per decade, so second order | agrees with `1.02e-3`, `1.02e-5`, `1.02e-7` | none |
| 7.2 Check, `runAdjoint_pairing` (same bullet) | same data | `Σ ẏ = ⟨ȳ, ẏ⟩ = 11470.67469` | agrees with `11470.6747` | none |
| Scope: interval analysis "consume[s] no result of this roadmap" | the open roadmap IntervalArithmeticAndVerifiedEnclosures at its head | its Layer 6 routes name Brouwer, the interval mean value theorem and `ContractingWith.fixedPoint`; no `*Needs:*` line names this roadmap; its scope lists this roadmap's §§1.1 and 2.3 as a boundary | sentence true; §§1.1 and 2.3 exist here with those subjects | none |
| Summary: list of users of the results | the "Downstream consumers" section | that section names no interval or verified-enclosure consumer | the summary and the section now agree | none |

The rows of the previous reviews, of `6adb14c` and `7550273`, stand for every statement the change does not touch; the change touches no Lean statement.

- Source locators checked against the text: 0 (the change touches no locator; no cited book is readable from a legal place, as before).
- Library declarations opened at the pin: none new; `Suggested.lean` is unchanged since `6adb14c`.
- Cross-roadmap citations resolved: 1 (IntervalArithmeticAndVerifiedEnclosures, scope paragraph and Layer 6, at its open head, which cites this roadmap's §§1.1 and 2.3 as a boundary only).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: no error, 38 `sorry` warnings and no other warning.
- Pull request's text read against this head: no sentence contradicted; the description does not mention verified enclosures or the 7.2 figures, so the change leaves it accurate. No change outside the roadmap folder.
- Overlap check: read NewtonAndQuasiNewtonMethods, InteriorPointMethods, DescentSplittingAndPathFollowingMethods, RegularizationOfLinearIllPosedProblems, IntervalArithmeticAndVerifiedEnclosures; nothing shared (the interval Newton and Krawczyk tests are owned by IntervalArithmeticAndVerifiedEnclosures Layer 6 and are not stated here; bisection and the a priori Kantorovich bound are owned here, §§1.1 and 2.3, and only named as a boundary there).

Source independence: changed passages only; 0 passages compared with 0 sources (none of the nine books could be read); the changed passages are the roadmap's own computed figures and two sentences of scope; largest share Griewank–Walther, 20 of about 93 citations; contents not compared (table of contents not read; no layer added, removed or reordered).

Research link: the affine-invariant Newton theory of Deuflhard (2004), inexact and Broyden convergence theory as in Kelley (1995) and Nocedal–Wright (2006), and the reverse-mode complexity bounds of Griewank–Walther (2008); consumers are optimization, implicit ODE solvers and adjoint methods. Rests on the README (References, Downstream consumers), not on a source read.

## Not verifiable

- Gautschi 2012, Quarteroni–Sacco–Saleri 2007, Stoer–Bulirsch 2002, Deuflhard 2011, Deuflhard–Hohmann 2003, Nocedal–Wright 2006 (Springer/Birkhäuser books): not in the sources cache, no open copy known; every locator of 1.1, 1.2, 2.1, 2.2, 3.1, 5.1, 6.1, 6.2 unchecked.
- Kelley 1995: not in the cache; locators of 3.2, 4.1, 4.2 unchecked.
- Griewank–Walther 2008 and Ciarlet 2013 (SIAM): paywalled; locators of 2.3, 7.1, 7.2, 8.1–8.4 unchecked, including that the five work tables of `Suggested.lean` agree with (4.7), (4.16), Table 4.15, (4.20), (4.22).
- The README's statement (6.2) that Deuflhard–Hohmann's printed step bound (4.24) has `max` where `min` is meant: the text was not read.
- The 4.2 Check against Nocedal–Wright's Table 11.1.

Automatic checks set aside as false positives: the rule that a section header of the Lean file must have a declaration under it flagged the last header, which introduces the `#check` lines pinning library declarations; those are allowed and the header describes them.

## Source issues

- none

## For the human reviewers

- **Not tested.** No cited source was read (nine textbooks, none legally fetchable here), so wording and arrangement were not compared with any of them; Griewank–Walther has the largest share (20 of about 93 citations).
- **Licence.** `Suggested.lean` transcribes the per-elemental operation counts of five Griewank–Walther tables ((4.7), (4.16), Table 4.15, (4.20), (4.22)) as `workEval` … `workGradientVec`; the theorems of Layer 8 are stated on these numbers.
- **Licence.** The README's "Prior formalization" section names the author's public repository lean-NASC; `exists_bisection_root` has the same name there. Its licence was not read.
- **Scope.** The subject is textbook numerical analysis; Layer 8's theorems are inequalities on tabulated work vectors over a four-kind trace, not on the programs of Layer 7.

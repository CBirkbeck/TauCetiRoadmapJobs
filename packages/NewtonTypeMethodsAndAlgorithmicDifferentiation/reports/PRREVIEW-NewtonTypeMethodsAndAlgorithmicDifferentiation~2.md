# Review of NewtonTypeMethodsAndAlgorithmicDifferentiation (pull request #3237 at 6adb14c)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the sign in the route of 2.2) is repaired, and so are its three small corrections and its format note; every number the repair put into the Checks of 3.1, 3.2, 4.1, 7.1 and 7.2 was recomputed and agrees. There is no finding and no small correction, and one format note, not blocking. As before, none of the nine cited books could be read from a legal place, so no locator was checked against its text; that and three points on reuse and scope are left to the human reviewers.

## N01 — The central-difference Check of 7.2 does not give its step

The first Check of 7.2 (README line 546) says the forward sweep "agrees with central differences to relative accuracy `1.0e-7`". That figure depends on the step: I get `1.02e-3`, `1.02e-5`, `1.02e-7` for steps `1e-4`, `1e-5`, `1e-6` along `(1, 1, 1, 1)`. Adding "with step `1e-6`" would make it recomputable.

## Previous findings

- R01 — repaired: line 215 now reads "with `h = x⋆ - x_k`, `x_{k+1} - x⋆ = g(1)`"; for `x² - 2` at `x_k = 2` both sides are `0.0858`.
- C01 — repaired: the module docstring now lists "that roadmap's 1.2, 2.1, 2.2 and 4.1", the theorem sections of the README's supplier contract (§1.1 is the copied definitions).
- C02 — repaired: the Check of 8.3 now says "the ratios of a multiplication range over `(2, 5/2]`, …".
- C03 — repaired: the Checks of 3.1, 3.2, 4.1, 7.1 and 7.2 now give the system, the points and the vectors; all values recomputed (table below). One step size is still unstated (N01).
- N01 — repaired: the ownership paragraph reads "HypergradientsAndBilevelOptimization, §1.1, differentiates parametrized fixed points"; no pull-request number remains in the README.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.2 route of `newtonSeq_affineCovariant` | `x² - 2`, `x_k = 2`, `h = x⋆ - x_k = -0.5858` | `g(1) = (0 - 2 + 4·0.5858)/4 = 0.0858`; `x_{k+1} - x⋆ = 1.5 - 1.41421 = 0.0858` | identity holds with `+g(1)` | none |
| 3.1 Check, `fderiv_sqResidual_neg_newtonDir` | `f(a,b) = (a+a³-2, b+b³+a)` at `(1.3, -0.7)`, exact rationals | `f = (1497/1000, 257/1000)`; `-2h = -1153529/250000`; `-2⟨f, Df·d⟩ = -1153529/250000` | agrees | none |
| 3.2 Check, `inexactNewton_weighted` | same system, `x⋆ = (1, -0.682328)`, `x₀ = x⋆ + (0.05, -0.04)`, `η = 1/2`, residual `ηf` and its quarter turn | largest ratio of `‖A e‖`: `0.5188` (`0.5062`; other turn `0.5142`); `‖x₃₀ - x⋆‖ = 6.50e-11` (`5.82e-11`) | agrees; within `t = 0.75 > η̄` | none |
| 4.1 Checks, `broydenUpdate`, `norm_broydenUpdate_sub_le`, `isInvertible_broydenUpdate_iff` | `B = [[2,1],[1,3]]`, `s = (1,1)`, `y = (1,-1)` | `y - Bs = (-2,-5)`; `B₊ = [[1,0],[-3/2,1/2]]`; `B₊s = (1,-1)`; norm `√29·√2/2 = √58/2`; `B⁻¹y = (4/5,-3/5)`, `det B₊ = 1/2 = 5·(1/5)/2` | agrees | none |
| 7.1 Check, `run` | five-step program at `(0.7, 1.3, 0, 0)` | `(0.49, 35.948477, 1.286369, 0.0136306)` | agrees | none |
| 7.2 Checks, `runAdjoint_pairing` | same program, `ẋ = ȳ = (1,1,1,1)` | `ẏ = (1.4, 11468.2747, 5.3095, -4.3095)`; `⟨ȳ,ẏ⟩ = ⟨x̄,ẋ⟩ = 11470.67469`; without reset `23823.15283`; central differences `1.02e-7` at step `1e-6` | agrees | N01 |
| 8.3 Check (multiplication ratios) | wording only | intervals as computed in the previous review: infimum `2`, value `5/2` at `μ = π = 1`; infimum `7/2`, value `4` | agrees | none |

The rows of the previous review, of `7550273`, stand for every statement the change does not touch.

- Source locators checked against the text: 0 (the change touches no locator; no cited book is readable from a legal place, as before).
- Library declarations opened at the pin: none new; the change touches no Lean statement (one docstring line).
- Cross-roadmap citations resolved: HypergradientsAndBilevelOptimization §1.1 ("Differentiation of a parametrized fixed point") at its open head; NewtonAndQuasiNewtonMethods §1.2 on main, as cited in the docstring and at README lines 309 and 685.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: no error, 38 `sorry` warnings and no other warning, as the description says.
- Pull request's text read against this head: no sentence contradicted (38 `sorry`, the five proved and two derived headlines, the suppliers and their sections are as stated). No change outside the roadmap folder.
- Overlap check: read NewtonAndQuasiNewtonMethods, InteriorPointMethods, DescentSplittingAndPathFollowingMethods, RegularizationOfLinearIllPosedProblems, IntervalArithmeticAndVerifiedEnclosures; nothing shared (as in the previous review; the change adds no object, and the README leaves verified enclosures to interval analysis).

Source independence: changed passages only; 0 passages compared with 0 sources (none of the nine books could be read); the changed passages are a sign, the roadmap's own worked numbers and a citation; largest share Griewank–Walther, 20 of about 93 citations; contents not compared (table of contents not read; no layer added, removed or reordered).

Research link: the affine-invariant Newton theory of Deuflhard (2004), inexact and Broyden convergence theory as in Kelley (1995) and Nocedal–Wright (2006), and the reverse-mode complexity bounds of Griewank–Walther (2008); consumers are optimization, implicit ODE solvers and adjoint methods. Rests on the README (References, Downstream consumers), not on a source read.

## Not verifiable

- Gautschi 2012, Quarteroni–Sacco–Saleri 2007, Stoer–Bulirsch 2002, Deuflhard 2011, Deuflhard–Hohmann 2003, Nocedal–Wright 2006 (Springer/Birkhäuser books): not in the sources cache, no open copy known; every locator of 1.1, 1.2, 2.1, 2.2, 3.1, 5.1, 6.1, 6.2 unchecked.
- Kelley 1995: not in the cache and not fetched in the previous round (author's page timed out; the SIAM archive is not an author's page); locators of 3.2, 4.1, 4.2 unchecked.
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

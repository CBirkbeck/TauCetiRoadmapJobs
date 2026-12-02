# Review of FiniteDifferenceStabilityAndMethodOfLines (pull request #3318 at 3aded72)

**Verdict:** accepted

**Summary.** Accepted: the 26 changed lines repair the one small correction of the previous review, and the new sentence in the route of §5.3 is true: the two-stage tableau given for the θ-method has stability function `(1 + (1 − θ)z)/(1 − θz)` under the formula of OneStepMethodsForODEs §5.1. There are no findings, no small corrections and no format notes; the description agrees with this head. The book locators remain unchecked, which is left to the human reviewers.

## Previous findings

The previous report had no finding (no R-numbered point) and no format note. Its one small correction is accounted for here:

- C01 — repaired: §5.3 now names `r` as "the stability function (OneStepMethodsForODEs §5.1) of the θ-method written as a two-stage Runge–Kutta method"; the supplier contracts and the description say "route of §5.3", "route of §5.2", "Check of §6.2", "Check of §7.3", each of which is where the citation stands (README lines 571, 593, 635, 641, 713).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.3 route: `r` is the stability function of the tableau with rows `(0, 0)`, `(1 − θ, θ)`, weights `(1 − θ, θ)` | general `θ`; `θ = 0, 1/2, 1` | `(1 − zA)x = 𝟙`: `x₁ = 1`, `x₂ = (1 + (1 − θ)z)/(1 − θz)`; `bᵀx = 1/(1 − θz)`; `R = 1 + z/(1 − θz) = r(z)`. `θ = 0`: `1 + z`; `1/2`: `(1 + z/2)/(1 − z/2)`; `1`: `1/(1 − z)` | true; agrees with the Checks of OneStepMethodsForODEs §5.1 for Euler, trapezoid, implicit Euler | none |
| §5.3: the tableau is the θ-method | stages `Y₁ = y`, `Y₂ = y + τ((1 − θ)F(Y₁) + θF(Y₂))` | update `y + τ((1 − θ)F(Y₁) + θF(Y₂)) = Y₂`, so `y⁺ = y + τ((1 − θ)F(y) + θF(y⁺))` | true | none |
| §5.3: junk value of the supplier's `R` against `r` | `z = 1/θ`, `θ > 0` | supplier gives `1` where `det(1 − zA) = 0`; route uses only `z ≤ 0`, where `1 − θz ≥ 1` | no conflict on the range used | none |
| Supplier contract, LaxEquivalenceAndFiniteDifferenceSchemes §2.3 and §2.5 | sections on main | §2.3 is "The von Neumann criterion" (periodic, `K = 1`); §2.5 is "Three schemes for the transport equation" (upwind stable iff `0 ≤ ν ≤ 1`); cited at README lines 571 and 635, 641 | agrees | none |
| §5.3 Check `θ = 0` (cited by the changed route) | `θ = 0`, `z = −4dτ/h²` | `r(z) = 1 − 4dτ/h² ≥ −1` iff `dτ/h² ≤ 1/2`, the stated condition `dτ(2 − 4θ) ≤ h²` at `θ = 0` | true | none |

The rows for the untouched statements stand as in the previous review, of `3abbf78`.

- Changed passages: five in the README (the link in Conventions, the route and the *Needs:* line of §5.3, the scope bullet, three supplier-contract entries); `Suggested.lean` is unchanged; nothing outside the folder is changed by the pull request.
- Cross-roadmap citations resolved on main: OneStepMethodsForODEs §5.1 (its definition `1 + z · bᵀ(1 − zA)⁻¹𝟙` read at lines 723–727); LaxEquivalenceAndFiniteDifferenceSchemes §§2.3, 2.5; MatrixFactorizationsAndSparseElimination (the folder is on main, so the new relative links resolve). FiniteVolumeSchemesAndHyperbolicSystems Layer 3 still resolves at its open head; it is a boundary, not a supplier.
- Pull request text against the head: the supplier bullets for OneStepMethodsForODEs and LaxEquivalenceAndFiniteDifferenceSchemes now match the README's placement; counts (16 definitions, two structures, 50 theorems, 48 `sorry`) unchanged and still right.
- Library declarations opened: none new (no statement changed).
- Source locators checked against the text: 0 (the changed passages carry no source locator; none of the sampled sections changed).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 48 `sorry` warnings, no other warning and no error; the file did not change, so the signatures and the one-tactic probe stand as before.
- Automatic checks: all passed at this head, also when run again.

Overlap check: read NonlinearStabilityOfTimeSteppingSchemes, LaxEquivalenceAndFiniteDifferenceSchemes, ConditioningAndPerturbation (main), FiniteVolumeSchemesAndHyperbolicSystems (open) as in the previous review; the Shu–Osher theorem for autonomous fields is owned by NonlinearStabilityOfTimeSteppingSchemes §3.1 and cited here, the extension to time-dependent fields and `α ≤ 0` is owned here; the stencil symbol is owned by LaxEquivalenceAndFiniteDifferenceSchemes §2.1; irreducible diagonal dominance by RegularSplittingsAndMMatrices §3.1; the stability function by OneStepMethodsForODEs §5.1, now cited in §5.3; nothing else shared.

Source independence: changed passages only; 1 changed passage of mathematical prose (the route of §5.3), which cites no source and was compared with OneStepMethodsForODEs §5.1 only, none shared; largest share TE, 19 of 61 locators; contents not compared again (no layer added, removed or reordered), and TE's text and table of contents could not be read.

Research link: Layer 3 is the Kreiss matrix theorem with Spijker's constant as Trefethen and Embree (2005) state it; Layer 8 is the Barles–Souganidis (1991) convergence theorem, which Neilan, Salgado and Zhang (2017) use for schemes for fully nonlinear equations. Rests on the README and on the survey's preprint.

## Not verifiable

- [Is]: the book could not be read, so the third Check of §1.5 (the reported error in Theorem 8.2) remains unchecked against the text; unchanged at this head.
- [TE], [HV], [GKO], [Ha], [LV], [SB], [QSS], [BS] and the published numbering of [NSZ]: as in the previous reviews; none of their locators changed.
- lean-NASC (Prior formalization): not opened, so the description's list of what it proves was compared with the README only.
- The description's remark that the file also compiles with `set_option autoImplicit false`: not tried (the file itself has no `set_option`).

## Source issues

- none

## For the human reviewers

- **Not tested.** [TE] has the largest share of the locators (19) and [HV] the next (16); neither text nor table of contents could be read, so wording and arrangement were not compared with them.
- **Licence.** The README's "Prior formalization" names lean-NASC (Apache-2.0, by the roadmap's author, commit 609a366) as proving six of the targets; `Suggested.lean` was not compared with that repository.
- **Not tested.** §1.5, third Check, reports an error in [Is, Theorem 8.2, p. 154] and its proof (p. 155); the book could not be read to confirm what it states.

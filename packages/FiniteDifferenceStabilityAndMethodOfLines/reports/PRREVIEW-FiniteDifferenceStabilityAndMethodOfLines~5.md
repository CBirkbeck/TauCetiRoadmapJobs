# Review of FiniteDifferenceStabilityAndMethodOfLines (pull request #3318 at 3abbf78)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, and the pull request's title and description, read against this head, agree with it in every count, pin, supplier and section number, with one exception of placement. There are no findings, one small correction (the description says two suppliers are used in Checks that do not cite them) and no format notes. The book locators remain unchecked, which is left to the human reviewers.

## C01 — The description places OneStepMethodsForODEs §5.1 in the Checks of §5.3, and LaxEquivalenceAndFiniteDifferenceSchemes §2.3 in the Checks of §5.2, where neither is cited

A reader who follows the description to see how these suppliers are used finds nothing at the places named. The description says "OneStepMethodsForODEs §5.1 (the stability function), in the Checks of §§5.3 and 7.3" and puts the periodic von Neumann criterion "in the Checks of §§5.2 and 6.2". At this head the only citation of OneStepMethodsForODEs §5.1 in a layer is the Check of §7.3 (README line 709); the three Checks of §5.3 (lines 598–605) name no stability function and no supplier, and the function `r(z) = (1 + (1 − θ)z)/(1 − θz)` appears only in the route of §5.3, uncited. LaxEquivalenceAndFiniteDifferenceSchemes §2.3 is cited once, in the route of the criterion of §5.2 (line 570), not in its Checks; §2.5 is indeed in the Check and the "Not sufficient" bullet of §6.2.

The text that would be right: "OneStepMethodsForODEs §5.1 (the stability function), in the Check of §7.3" and "§2.3 (periodic von Neumann criterion, named in §5.2 as the periodic form) and §2.5 (the transport schemes, in the Check of §6.2 and the CFL non-sufficiency bullet)". The README's supplier contracts carry the same two phrases (lines 907–908 and 924); they would be brought into line the same way, or §5.3 would say in one clause that `r` is the stability function of the θ-method in the sense of OneStepMethodsForODEs §5.1.

## Previous findings

The previous report had no finding (no R-numbered point), no small correction and no format note to account for.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.2 condition number `cot²(πh/2)` (named in the description) | `N = 2`, `h = 1/2`; `N = 3` | `N = 2`: extremes `8 sin²(π/4)/h² = 16 = 8 cos²(π/4)/h²`, `κ = 1 = cot²(π/4)`. `N = 3`: `cot²(π/6) = 3` | true, description agrees | none |
| §5.3 θ-method, step condition `dτ(2 − 4θ) ≤ h²` (touched by C01) | `θ = 0`; `θ = 1/2`; `θ = −1, m = 1, d = h = 1, τ = 1/2` | `θ = 0`: `dτ/h² ≤ 1/2`. `θ = 1/2`: `0 ≤ h²`, always. `θ = −1`: `1 − θτA = 1 + (1/2)(−2) = 0`, singular | true; no Check of §5.3 cites a supplier | C01 |
| §5.2 criterion citing LaxEquivalenceAndFiniteDifferenceSchemes §2.3 (touched by C01) | upwind `a = (1 − ν)δ₀ + νδ₋₁`, `b = δ₀`, `θ = π` | `ρ_a(π) = 1 − 2ν`, `|ρ_a|² = 1 − 4ν(1 − ν)`; `≤ 1` iff `0 ≤ ν ≤ 1`; §2.3 on main is "The von Neumann criterion" | true; citation is in the route | C01 |
| Description: "16 definitions, two structures and 50 theorems: 48 `sorry` targets and two proved Checks" | `Suggested.lean` at head | 16 `def`, 2 `structure`, 50 `theorem`; 48 `sorry` warnings on elaboration; `fivePointLaplacian_add` and `isLocalScheme_id` carry proofs | agrees | none |
| Description: four convention bullets "copied verbatim from main" | README Conventions against MatrixFactorizationsAndSparseElimination on main | Spectral radius, Condition number, Inverses, Order: each found word for word on main; the six further bullets are this roadmap's own | agrees | none |

The rows for the untouched statements stand as in the previous review, of `3abbf78`.

- Changed passages: none in the folder (0 lines since `3abbf78`); nothing outside the folder is changed by the pull request.
- Pull request text against the head: pins Mathlib `1b1ccf4` and Tau Ceti `2fd255d` match the manifest; all 50 theorem names of `Suggested.lean` appear in the README in code font (48 `sorry` targets, two proved); the Prior formalization paragraph matches the README section of that name; "adds a roadmap" is right (the folder is not on main).
- Cross-roadmap citations resolved on main: ConditioningAndPerturbation §3.1; OneStepMethodsForODEs §5.1; BanachAlgebras §2.2; LaxEquivalenceAndFiniteDifferenceSchemes §§2.1, 2.3, 2.5; RegularSplittingsAndMMatrices §§1.3, 3.1, 3.2; HamiltonJacobiAndConservationLaws Layer 4; SymmetricHyperbolicSystems §4.2; NonlinearStabilityOfTimeSteppingSchemes §§3.1, 3.2; MatrixFactorizationsAndSparseElimination Conventions (now on main, as the description says). FiniteVolumeSchemesAndHyperbolicSystems Layer 3 resolved at its open head; it is a boundary, not a supplier.
- Library declarations opened: none new (no statement changed).
- Source locators checked against the text: 0 (no passage changed; the sampled sections cite books that could not be read, as before).
- Dependency check: `depcheck: 41 roadmaps, 333 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 48 `sorry` warnings, no other warning and no error; the file did not change, so the signatures and the one-tactic probe stand as before.
- Automatic checks: all passed at this head, also when run again.

Overlap check: read NonlinearStabilityOfTimeSteppingSchemes, LaxEquivalenceAndFiniteDifferenceSchemes, ConditioningAndPerturbation (main), FiniteVolumeSchemesAndHyperbolicSystems (open) as in the previous review; the Shu–Osher theorem for autonomous fields is owned by NonlinearStabilityOfTimeSteppingSchemes §3.1 and cited here, the extension to time-dependent fields and `α ≤ 0` is owned here; the stencil symbol is owned by LaxEquivalenceAndFiniteDifferenceSchemes §2.1; irreducible diagonal dominance by RegularSplittingsAndMMatrices §3.1; nothing else shared.

Source independence: changed passages only; 0 changed passages, so none compared; largest share TE, 19 of 61 locators; contents not compared again (no layer added, removed or reordered), and TE's text and table of contents could not be read.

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

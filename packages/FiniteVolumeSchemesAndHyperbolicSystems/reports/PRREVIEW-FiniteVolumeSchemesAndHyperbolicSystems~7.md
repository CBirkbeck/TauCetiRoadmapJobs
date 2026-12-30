# Review of FiniteVolumeSchemesAndHyperbolicSystems (pull request #10473 at bd7acc0)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `32a9a1c`. Accepted: the corrected heat-convolution error, its strict upper bound, the rounded values and the sharpness limit agree with direct calculation. The supplier normalization, fingerprint classification, pull-request description and automatic checks agree with the change; there are no findings, small corrections or format notes. The cited Holden–Risebro text remains unavailable for source comparison, as recorded for human reviewers below.

## Previous findings

The supplied previous review says “There are no findings, no small corrections and no format notes”; there is therefore no repair to assess finding by finding. Its source-access limitation is not evidence that the present correction is wrong. This review checks the change against the merge base, including both replaced Checks in §6.3.

## Verified sound

Put `E(δ) = ‖Γ_δ ⋆ 1_[0,1] − 1_[0,1]‖₁` for `δ > 0`. With the pinned normalization `Γ_δ(y) = exp(−y²/(4δ))/√(4πδ)`, splitting the integral at `|y| = 1` gives

`E(δ) = 4√(δ/π)(1 − exp(−1/(4δ))) + 2 erfc(1/(2√δ))`.

Here `erfc(a) = (2/√π)∫_a^∞ exp(−s²) ds`. The strict gap from the former expression is `2∫_{|y|>1} (|y|−1)Γ_δ(y) dy > 0`; floating-point equality at the two smallest parameters does not remove this positive tail.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §6.3 stationary and viscous solutions, README lines 525–526 | `f=0`, `T=1`, interval datum | Inviscid residual `0`; viscous residual `∂ₜ(Γ_{δt}⋆u₀)−δ∂ₓ²(Γ_{δt}⋆u₀)=0` | Both solve their respective equations and have the datum as initial trace | none |
| Pointwise common-sign argument, line 526 | `x=1/2`; `x=2`; all translations | Inside: increments in `{−1,0}`; outside: increments in `{0,1}`; hence `∣∫Γd∣=∫Γ∣d∣` | No sign reversal; zeros are allowed in this common-sign argument | none |
| Length of the symmetric difference, lines 527–528 | `y=0,1/2,1,2,−2` | Direct lengths `0,1,2,2,2`; `2 min(∣y∣,1)=0,1,2,2,2` | Overlap length is `max(1−∣y∣,0)` | none |
| Exact error integral, line 527; description's example | `δ=1` | Truncated Gaussian integral `1.45819342069404`; closed form `1.45819342069404`; old expression `2.25675833419103` | Corrected error lies below the sum of masses, `2` | none |
| Strict upper bound for every positive viscosity, lines 528–529 | `δ=1`; arbitrary `δ>0` | `1.45819342069404<2.25675833419103`; general difference `2∫_{∣y∣>1}(∣y∣−1)Γ_δ>0` | Positive Gaussian tails force strictness | none |
| Rounded errors and theorem bounds, lines 529–530 | `δ=10⁻²,10⁻³,10⁻⁴`; `TV(u₀)=2` | Errors `0.225675833419043,0.071364964646111,0.022567583341910`; bounds `0.8,0.252982212813470,0.08` | Round to the displayed values and satisfy `E(δ)≤8√δ` | none |
| Scaling and monotone convergence, lines 531–532 | `y=√δ z`; `z=2`, `δ=1,1/4,1/16` | Scaled cutoff `min(∣z∣,δ^(−1/2))=1,2,2`; limit `∣z∣=2`; integral limit `4/√π=2.256758334191025` | Cutoffs increase to the integrable Gaussian first moment | none |
| No error bound of order `δ`, lines 532–533 | `δ=10⁻²,10⁻³,10⁻⁴`, then `δ↓0` | `E/δ=22.56758334,71.36496465,225.67583342`; asymptotic `(4/√π)/√δ→∞` | Excludes every fixed `Cδ` bound near zero | none |
| Affected viscosity headline, README line 500; Lean line 537 | Same datum; `δ=T=1` | `‖uδ(1)−u(1)‖₁=1.45819342069404`; `4 TV(u₀)√(Tδ)=8` | Check and unchanged Lean conclusion agree | none |

- Source locators checked against full text: 0; the changed Checks add no locator, and none of the seeded targets changes. HR Example 3.16, p. 134, in the surrounding rate statement is uncertified.
- Pinned library definitions opened: 2, `TauCeti.heatKernel` and `TauCeti.heatKernel_apply`, `TauCeti/Analysis/PDE/HeatKernel/Basic.lean`, lines 97 and 102; their one-dimensional normalization is the one used above.
- Supplier sections resolved on main: 3, HamiltonJacobiAndConservationLaws §§6.2–6.4; details below. No new prerequisite or ownership claim is introduced.
- Record comparison: all 9 layer ids and all headings preserved; no target or Lean declaration removed; one fingerprint transition correctly classified `strengthened`, because the exact error and limiting sharpness argument replace the former claims.
- Automatic checks: the worker reports every check passed, including the targeted build, dependency, section and supplier-gap checks; independent dependency and section runs also pass, with their outputs below.
- Independent elaboration: exit 0, 43 `sorry` warnings, no other diagnostic. The supplied elaborated type of `lintegral_viscous_sub_le` retains the positivity, regularity, initial-trace and solution hypotheses; no Lean statement changes or new padding requires a tactic probe.
- Pull-request text: the title identifies the §6.3 Check repair; the description's `1.45819`, `2.25676`, limiting constant and unchanged Lean file are accurate. No change outside the folder remains after excluding its own fingerprint record.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.3 | HamiltonJacobiAndConservationLaws §6.2 | yes, README lines 904–935 | yes | Contraction, maximum principle and translation/variation bound; its Check gives the stationary solution for zero flux. |
| 6.3 | HamiltonJacobiAndConservationLaws §6.3 | yes, README lines 937–969 | yes | Bounded mild viscous solution and heat-kernel normalization; zero flux gives `Γ_{δt}⋆u₀`. |
| 6.3 | HamiltonJacobiAndConservationLaws §6.4 | yes, README lines 971–1011 | yes | Entropy solution, continuous representative and bounded-variation time estimate. |

Dependency-check output: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`.

Section-check output: `sections: 0 finding(s) against 32a9a1ce1cb7 (CYCLE, UNRESOLVED and HELD block)`.

Overlap check: read HyperbolicSystemsOfConservationLaws, HamiltonJacobiAndConservationLaws, FiniteDifferenceStabilityAndMethodOfLines and LaxEquivalenceAndFiniteDifferenceSchemes on main and the relevant open heads. HamiltonJacobiAndConservationLaws owns scalar entropy and viscous solutions; FiniteVolumeSchemesAndHyperbolicSystems owns their quantitative approximation rates and the Riemann/front-tracking theory consumed by HyperbolicSystemsOfConservationLaws. FiniteDifferenceStabilityAndMethodOfLines owns the CFL necessity and time-stepping stability; LaxEquivalenceAndFiniteDifferenceSchemes owns linear equivalence and periodic Fourier stability. The changed interval-error Check introduces no second owner. The README supplied by #6810 matches main for this folder and does not compete with this correction; no affected id is dropped.

Source independence: changed passages only; 2 changed Check paragraphs examined, 0 full source texts available for comparison. HR has the largest share: 30 of 48 bracket-leading citation groups, excluding bibliography entries. No source wording comparison is certified. Arrangement comparison is outside this change: no layer is added, removed or reordered.

Research link: The README's summary and downstream-consumer list connect the correction to Kuznetsov's viscosity and monotone-scheme error rates, as treated by Holden–Risebro (2015), and to numerical analysis of scalar conservation laws. The repaired Check witnesses sharpness of the viscosity exponent; it adds no new research target.

Scope: mainstream mathematics — correction of existing numerical-analysis Checks, with no new target or source. Holden–Risebro, Springer (2015), verified on the [publisher's page](https://link.springer.com/book/10.1007/978-3-662-47507-2), supplies the surrounding theory; the change uses the pinned heat kernel and introduces no personal mathematics.

## Not verifiable

- HR Example 3.16, p. 134, and the surrounding attribution of a factor-two misprint: the sources service returned uncertified because the Springer citation is paywalled; no full legal text was available. The Check's calculation above does not rely on that attribution.

## Source issues

- none

## For the human reviewers

- Not tested: HR, the most-cited source, was unavailable as full text. Wording of the two changed Checks could not be compared with it; the calculations were checked independently. No arrangement change is under review.

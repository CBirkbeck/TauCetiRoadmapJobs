# Review of FiniteDifferenceStabilityAndMethodOfLines (pull request #3318 at b4eab29)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. The Shu–Osher theorem for autonomous fields now has a single owner, NonlinearStabilityOfTimeSteppingSchemes §3.1, and §7.3 here keeps the extension to time-dependent fields and to `α ≤ 0`; the correspondence of coefficients given in §7.2 is correct, and the new Checks are true. There is one small correction (the description still lists that roadmap as an open pull request; it is on main) and no format note. The book locators remain unchecked, which is left to the human reviewers.

## C01 — The description lists NonlinearStabilityOfTimeSteppingSchemes among the open pull requests; it is on main

Under "Suppliers, open PRs" the description says "#3304 NonlinearStabilityOfTimeSteppingSchemes §3.1 owns the Shu–Osher theorem for autonomous fields". That roadmap has merged: its README on main has §3.1 (the Shu–Osher theorem, `convex_le_of_isSSPWith`) and §3.2 (the barrier on the coefficient) as this README cites them. Move the bullet under "Suppliers, on main" (as a boundary stated in Scope, not a supplier) and name the roadmap without the pull-request number.

## Previous findings

- R01 — repaired: §7.3 says "For an autonomous field and `α > 0` this is the Shu–Osher theorem of NonlinearStabilityOfTimeSteppingSchemes §3.1, which owns that case"; Scope and the Lean docstring say the same; §7.2 gives the correspondence.
- C01 (previous) — repaired: the `N = 1` Check now names the inverse-norm clause (`0` against `1/8`).
- C02 (previous) — repaired: the guide says Layer 5 uses §1.1 for §5.3 only, and the *Needs:* line of §5.1 no longer lists §1.1.
- C03 (previous) — repaired: the introduction of Layer 7 and §7.3 read `τ ≥ 0` and `ατ ≤ 1`, as the Lean statements do.
- C04 (previous) — repaired: the description counts 16 definitions.
- N01 (previous) — repaired: §7.3 cites [GST, §2.2, (2.9) and Lemma 2.1, p. 92], which the authors' copy confirms.
- N02 (previous) — repaired: Conventions, the supplier contract and a comment in the Lean file say that no target consumes the semigroup.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.3 `shuOsher_explicit_le` (docstring and prose changed) | `α > 0` with `τ = 0` and with `p_ij = 0`; `α = 0`, `F = −1`, `Φ = id`; `α < 0`; stage times | `α>0, τ>0, p=0` forces `q=0`; `α=0`: `v₂ = v₀ − 2τ ≤ v₀`; `α<0`: `ατ ≤ 1` for all `τ ≥ 0`, recession direction; `t + c_jτ ≥ 0` from `hc`, `ht`, `hτ` | true | none |
| 7.2 correspondence with NonlinearStabilityOfTimeSteppingSchemes §3.1 | its `Y (i+1) = ∑_{j≤i} (α i j Y j + h β i j F(Y j))`, `IsSSPWith r`, `0 ≤ h ≤ r τ_FE` | `α i j = p_(i+1) j`, `β i j = q_(i+1) j`; `τ_FE = 1/α`, `r = ατ ≥ 0`: `h ≤ r τ_FE` reads `τ ≤ τ`; `r β ≤ α` reads `ατ q ≤ p` | true | none |
| 7.3 negative control and new `α = 0` Check | `F = −αv`, `ατ = 1`; `F = −1` | `v₁ = 0`, `v₂ = 0 + τ(−α·1) = −1`; `p₂₁ = 1`, `p₂₀ = 0`, `q₂₀ = 1`, `0·τ·1 ≤ 0` admitted, `Φ(v₂) = v₀ − 2τ` | true | none |
| Layer 7 forward Euler hypothesis (reworded) | `α < 0`, `α = 0`, `α > 0` | old wording `0 ≤ ατ ≤ 1` allowed only `τ = 0` for `α < 0`; new wording gives every `τ ≥ 0`, hence `F(t, v) ≥ 0` on the cone | true | none |
| 1.2 Check `N = 1` (rewritten) | `h = 1`, empty matrix | norm `0 = 8cos²(π/2)`; `κ = 0 = cot²(π/2)`; inverse norm `0 ≠ 1/(8 sin²(π/2)) = 1/8`; positive definiteness vacuous | true | none |
| 1.5 Check on [Is, Theorem 8.2] (extended) | `(N−1)²` entries of size `h²` and of size `h⁴` | unscaled norms `(N−1)h² ≈ h` and `(N−1)h⁴ ≈ h³`, not `h²` and `h⁴` | arithmetic true; source unread | none |
| 5.1 *Needs:* line (shortened) | the three statements of §5.1 | none mentions a tridiagonal Toeplitz matrix; §5.3 lists 1.1 and 5.1 | consistent | none |

The rows for the untouched statements stand as in the previous review, of `5427ee8`.

- Source locators checked against the text: 1 ([GST] §2.2, (2.9), Lemma 2.1, printed p. 92, at lines 182–202 of the authors' copy; stated there for a norm and an autonomous operator, as the README says).
- Cross-roadmap citations resolved: NonlinearStabilityOfTimeSteppingSchemes §3.1 and §3.2 on main (README, Layer 3; `ShuOsherForm`, `IsStages`, `IsSSPWith`, `convex_le_of_isSSPWith` in its `Suggested.lean`).
- Dependency check: `depcheck: 12 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 48 `sorry` warnings, no error; the one changed declaration changed in its docstring only, so signatures and the one-tactic probe stand as before.
- Automatic checks: all passed at this head, also when run again.

Overlap check: read NonlinearStabilityOfTimeSteppingSchemes (main), ConditioningAndPerturbation, HamiltonJacobiAndConservationLaws, LaxEquivalenceAndFiniteDifferenceSchemes, FiniteVolumeSchemesAndHyperbolicSystems; the Shu–Osher theorem for autonomous fields is owned by NonlinearStabilityOfTimeSteppingSchemes §3.1 and cited here, the extension to time-dependent fields and `α ≤ 0` is owned here; the stencil symbol is owned by LaxEquivalenceAndFiniteDifferenceSchemes; nothing else shared.

Source independence: changed passages only; 3 passages compared with 1 source ([GST]) and with NonlinearStabilityOfTimeSteppingSchemes §3.1, none shared; largest share TE, 19 of 61 locators; contents not compared again (no layer added, removed or reordered), and TE's text and table of contents could not be read.

Research link: Layer 3 is the Kreiss matrix theorem with Spijker's constant as Trefethen and Embree (2005) state it; Layer 8 is the Barles–Souganidis (1991) convergence theorem, which Neilan, Salgado and Zhang (2017) use for schemes for fully nonlinear equations. Rests on the README and on the survey's preprint.

## Not verifiable

- [Is]: the book could not be read, so the two additions to the third Check of §1.5 (that the norm is that of §A.1.3.3, and that the proof on p. 155 bounds the norm of the defect vector by `O(h⁴)`) are unchecked; only the arithmetic was recomputed.
- [TE], [HV], [GKO], [Ha], [LV], [SB], [QSS], [BS] and the published numbering of [NSZ]: as in the previous review; none of their locators changed.
- lean-NASC (Prior formalization): not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** [TE] has the largest share of the locators (19) and [HV] the next (16); neither text nor table of contents could be read, so wording and arrangement were not compared with them.
- **Licence.** The README's "Prior formalization" names lean-NASC (Apache-2.0, by the roadmap's author, commit 609a366) as proving six of the targets; `Suggested.lean` was not compared with that repository.
- **Not tested.** §1.5, third Check, reports an error in [Is, Theorem 8.2, p. 154] and its proof (p. 155); the book could not be read to confirm what it states.

# Review of FiniteDifferenceStabilityAndMethodOfLines (pull request #3318 at 3abbf78)

**Verdict:** accepted

**Summary.** Accepted: the change since the previous review turns the plain-text names of three roadmaps on main into links and alters no statement, hypothesis, locator or section number; the one small correction of the previous review (the description listed NonlinearStabilityOfTimeSteppingSchemes as an open pull request) is repaired. There are no findings, no small corrections and no format notes. The book locators remain unchecked, which is left to the human reviewers.

## Previous findings

- C01 (previous) — repaired: the description now lists "NonlinearStabilityOfTimeSteppingSchemes §3.1 (the Shu–Osher theorem for autonomous fields) and §3.2 (the barrier on the coefficient)" under "Suppliers, on main", as boundaries stated in Scope, without a pull-request number.

The previous review had no finding (no R-numbered point) to account for.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.2 correspondence with NonlinearStabilityOfTimeSteppingSchemes §3.1 (paragraph rewrapped around a link) | its `Y (i+1) = ∑_{j≤i} (α i j Y j + h β i j F(Y j))`, `IsSSPWith r`, `0 ≤ h ≤ r τ_FE`; `α > 0` | `τ_FE = 1/α`, `r = ατ`: `r τ_FE = ατ/α = τ`, so `h ≤ r/α` reads `τ ≤ τ`; `r β ≤ α` reads `ατ q_ij ≤ p_ij` | true, text identical to the previous head apart from the link | none |
| 5.2 `stencilSymbol` "copied verbatim from LaxEquivalenceAndFiniteDifferenceSchemes §2.1" (sentence relinked) | both `Suggested.lean` bodies; `a = δ_1`, `θ = π/2` | both `a.sum fun m c => c * exp (m θ I)`; value `e^{iπ/2} = i` on each side; §2.1 on main is "Stencils and symbols" | identical | none |
| 1.3 `IsIrreduciblyDiagDominant` "copied verbatim from RegularSplittingsAndMMatrices §3.1" (sentence relinked) | both bodies; `A = [[2,−1],[−1,2]]`; `A = [[1,−1],[−1,1]]` | bodies identical token for token; first: row sums `1 ≤ 2` strict, irreducible, holds; second: `1 ≤ 1`, no strict row, fails on both | identical | none |
| 6.2 "Not sufficient" bullet citing LaxEquivalenceAndFiniteDifferenceSchemes §2.5 (relinked) | centred scheme, `ν ≠ 0`, `θ = π/2` | `ρ = 1 − iν sin θ`, `|ρ|² = 1 + ν² > 1`; §2.5 on main is "Three schemes for the transport equation" and states stability only for `ν = 0` | true | none |

The rows for the untouched statements stand as in the previous review, of `b4eab29`.

- Changed passages: 14 hunks of `README.md`, each replacing a roadmap name by a link (inline or through the two reference definitions `[lax]`, `[nss]` added after References) with rewrapping; no other word changed. `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved on main: LaxEquivalenceAndFiniteDifferenceSchemes Conventions (`ZMod N → ℂ`, line 48), Layer 1, §§2.1–2.5; RegularSplittingsAndMMatrices §§1.3, 2.3, 3.1, 3.2; NonlinearStabilityOfTimeSteppingSchemes §§3.1, 3.2. The three link targets exist on main (they are not in this branch's tree, which predates their merge, and resolve once the pull request merges).
- Library declarations opened: none new; the two copied definitions were compared with the supplier roadmaps' `Suggested.lean` on main (lines 94 and 154 there, 512 and 123 here).
- Source locators checked against the text: 0 (no locator is added or changed; the seeded sample falls in no changed passage beyond the relinked sentences of §1.3, whose locators are in books that could not be read).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 48 `sorry` warnings and no error; the file did not change, so signatures and the one-tactic probe stand as before.
- Automatic checks: all passed at this head, also when run again; nothing outside the folder changed.
- Pull request text: title and description agree with the head (16 definitions, two structures, 50 theorems, 48 `sorry`; MatrixFactorizationsAndSparseElimination and FiniteVolumeSchemesAndHyperbolicSystems are still open pull requests, as it says).

Overlap check: read NonlinearStabilityOfTimeSteppingSchemes, LaxEquivalenceAndFiniteDifferenceSchemes, ConditioningAndPerturbation (main), FiniteVolumeSchemesAndHyperbolicSystems, MatrixFactorizationsAndSparseElimination (open) as in the previous review; the Shu–Osher theorem for autonomous fields is owned by NonlinearStabilityOfTimeSteppingSchemes §3.1 and cited here, the extension to time-dependent fields and `α ≤ 0` is owned here; the stencil symbol is owned by LaxEquivalenceAndFiniteDifferenceSchemes §2.1; irreducible diagonal dominance by RegularSplittingsAndMMatrices §3.1; nothing else shared.

Source independence: changed passages only; 14 changed passages compared, none carries source wording (each adds a link to a roadmap name); largest share TE, 19 of 61 locators; contents not compared again (no layer added, removed or reordered), and TE's text and table of contents could not be read.

Research link: Layer 3 is the Kreiss matrix theorem with Spijker's constant as Trefethen and Embree (2005) state it; Layer 8 is the Barles–Souganidis (1991) convergence theorem, which Neilan, Salgado and Zhang (2017) use for schemes for fully nonlinear equations. Rests on the README and on the survey's preprint.

## Not verifiable

- [Is]: the book could not be read, so the third Check of §1.5 (the reported error in Theorem 8.2) remains unchecked against the text; unchanged at this head.
- [TE], [HV], [GKO], [Ha], [LV], [SB], [QSS], [BS] and the published numbering of [NSZ]: as in the previous reviews; none of their locators changed.
- lean-NASC (Prior formalization): not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** [TE] has the largest share of the locators (19) and [HV] the next (16); neither text nor table of contents could be read, so wording and arrangement were not compared with them.
- **Licence.** The README's "Prior formalization" names lean-NASC (Apache-2.0, by the roadmap's author, commit 609a366) as proving six of the targets; `Suggested.lean` was not compared with that repository.
- **Not tested.** §1.5, third Check, reports an error in [Is, Theorem 8.2, p. 154] and its proof (p. 155); the book could not be read to confirm what it states.

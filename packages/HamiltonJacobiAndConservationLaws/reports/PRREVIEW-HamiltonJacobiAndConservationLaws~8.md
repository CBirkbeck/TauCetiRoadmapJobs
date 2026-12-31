# Review of HamiltonJacobiAndConservationLaws (pull request #10651 at bcccdd7)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 32 changed lines since `ea3a862`. The change adds one `*In Tau Ceti:*` paragraph to §1.2 and nothing else; all 28 declarations it names were opened in the pinned Tau Ceti and each states what the paragraph says of it, with the two exceptions the paragraph itself declares (a test function that is also `C^∞` away from the contact point, and the checks `x sin(1/x)` and `√|x|`). Accepted: no findings, no small corrections, one format note, not blocking. Evans' book and Crandall–Evans–Lions could not be read, so the two source locators of §1.2 (untouched text) are left to the human reviewers.

## N01 — "remains open" in the new paragraph of §1.2 reads as an unsolved problem

In the `*In Tau Ceti:*` paragraph of 1.2 (README line 203–204), "choosing one test function at the same point `x` that is also `C^∞` on `V \ {x}` remains open" describes a published result (the bullet above cites it to Evans and Crandall–Evans–Lions) that the library does not have. "is not in these files", as the paragraph's last sentence already says of the two checks, would say that without suggesting an open question.

## Previous findings

- The previous report on this folder was written for another pull request and has no finding, small correction or format note; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.2 definition against `TauCeti.frechetSuperdifferential` / `frechetSubdifferential` (ε-form) | `u = |x|` on ℝ at 0, `p = c`; `V = 0` | limsup of `(|y| − cy)/|y|` is `1 + |c| > 0`: `D⁺ = ∅` both forms; liminf `1 − |c| ≥ 0` iff `|c| ≤ 1`, and `cy − ε|y| ≤ |y|` for all ε iff `|c| ≤ 1` | same sets; on `V = 0` Lean gives `{0}`, README's `d ≥ 1` and Lean's `Nontrivial` exclude it | none |
| `D⁻u = −D⁺(−u)` against `frechetSubdifferential_neg`, `frechetSuperdifferential_neg` | `u = |x|` at 0 | Lean: `D⁻(−u) = −D⁺u`, `D⁺(−u) = −D⁻u`; so `−D⁺(−|x|)(0) = −[−1,1] = [−1,1] = D⁻|x|(0)` | README identity is the Lean one with `u ↦ −u` | none |
| Differentiable iff both nonempty; singletons | `|x|` at 0; `x²` at 0 | `|x|`: `D⁺ = ∅`, not differentiable; `x²`: both `{0}` | matches `differentiableAt_iff_…`, `DifferentiableAt.frechet…_eq` (no dimension hypothesis) | none |
| `C¹` test functions, strict contact, against `mem_frechet…_iff_exists_contDiff` | `u = |x|`, `p = 1 ∈ D⁻u(0)`, `φ = y − y²` | `y > 0`: `y − y² < y`; `y < 0`: `y − y² < −y`; `φ(0) = 0`, `φ'(0) = 1` | Lean: `ContDiff ℝ 1 φ` on all of `V`, `φ x = u x`, strict on `𝓝[≠] x`, `V` finite-dimensional: the README bullet without its `C^∞` clause | none |
| "only approximate `C^∞` contacts at nearby points" (`exists_contDiff_infty_upper_contact`, `…_lower_contact`) | read the conclusion | gives `y ∈ Ω`, `dist y x₀ < δ`, `|u y − u x₀| < δ`, `‖fderiv φ y − p‖ < δ`: contact at `y`, not `x₀`, derivative near `p`, not `p` | does not give the `C^∞`-off-`x` clause; the paragraph says so | none |
| Sums shift both sets (`HasFDerivAt.mem_frechet…_add_iff`) | `u = |x|`, `v = 3x` at 0 | `p ∈ D⁻(u+v)(0)` iff `p − 3 ∈ [−1,1]`: `[2,4]`, the subdifferential of `|x| + 3x` | holds | none |
| Density (`ContinuousOn.subset_closure_setOf_nonempty_frechet…`) | `u = −|x|`, `Ω = ℝ` | `D⁻u ≠ ∅` exactly off 0, dense; Lean: `u` continuous on open `Ω`, `V` finite-dimensional, `Ω ⊆ closure {…}` | the README bullet | none |
| Convex `u` (`ConvexOn.innerSL_mem_…_iff`, `ConvexOn.mem_…_iff_mem_subdifferential`) | `u = |x|` on ℝ | convex subdifferential at 0 is `[−1,1] = D⁻u(0)`; Lean needs `ConvexOn ℝ univ u`, and on finite-dimensional `E` every functional is `⟪p, ·⟫` | the README bullet ("convex `u` on `E`") | none |
| Norm check (`frechetSubdifferential_norm_zero`, `frechetSuperdifferential_norm_zero`) and `−‖x‖` | `V = ℝ`; `V = 0` | `closedBall 0 1` in the dual and `∅` under `Nontrivial V`; for `−‖x‖`: `D⁺ = −closedBall = closedBall`, `D⁻ = −∅ = ∅` | the Check, roles exchanged by the negation lemmas as stated | none |

- Library declarations opened at the pin: 28 of 28 named in the paragraph, in `TauCeti/Analysis/Calculus/FrechetSubdifferential.lean` (24) and `TauCeti/Analysis/Calculus/FrechetSubdifferential/ContDiff.lean` (4); all present with the stated content. The folder's pinned Tau Ceti (`cfcbe3f`) is older than the commit the paragraph names (`38ecd6e`); between the two the first file only moves `frechetSubdifferential_norm_zero` to a seminormed section and the second is unchanged, so the paragraph is true at both.
- Source locators checked against the text: 0. The change adds none; the two of §1.2 (untouched bullet) are under `## Not verifiable`.
- Cross-roadmap citations: the changed section cites no other roadmap, so no citation table is owed. Dependency check: `depcheck: 165 roadmaps, 1140 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against ea3a8629d98c`.
- Record: the README at the merge base against the head: 32 lines added, none removed; no layer, item, heading or id changed; the statement and Checks of §1.2 stand word for word. `Suggested.lean` unchanged; it elaborates with 16 `sorry` warnings and nothing else. Nothing changes outside the folder except the pull request's own fingerprint record.
- Fingerprint change: one unit, `HamiltonJacobiAndConservationLaws.1.2`, recorded `editorial`; read at the merge base and at the head, the unit gains only the record paragraph, with no hypothesis or conclusion changed: `editorial` is right.
- Automatic checks: all passed at this head.
- Pull request text against the head: title and description (what is not in Tau Ceti, the commit checked) agree with the diff; nothing contradicted or left unstated.
- Filed text: none found.

Overlap check: read OptimalControlAndHamiltonJacobi, HyperbolicSystemsOfConservationLaws, FiniteVolumeSchemesAndHyperbolicSystems; nothing shared with the changed section (no other roadmap on main states the Fréchet sub- and superdifferential; OptimalTransport's superdifferentials are the `c`-superdifferentials of a cost, another object).

Source independence: changed passages only; 1 passage (the new paragraph of §1.2) compared with 0 readable sources and with the module docstrings of the two Tau Ceti files it names, no sentence shared beyond declaration names; largest share Evans, 35 of 50 locators (unchanged by this pull request); contents not compared, since no layer is added, removed or reordered and Evans' text could not be read.

Research link: Layer 4 is the first-order viscosity theory of Crandall–Lions (1983), Crandall–Evans–Lions (1984) and Ishii (1987), the base of the second-order theory of Crandall–Ishii–Lions (1992); Layer 6 is Kružkov's (1970) entropy theory of scalar conservation laws. Rests on the README's references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Evans, *Partial Differential Equations*, AMS 2010; Crandall–Lions, Trans. Amer. Math. Soc. 277 (1983); Crandall–Evans–Lions, Trans. Amer. Math. Soc. 282 (1984); venues as the README's reference list and the Tau Ceti file's references give them, the publisher's pages refused the request.

## Filed text

Filed text: none found.

## Not verifiable

- Evans, *Partial Differential Equations*, 2nd ed., §10.1.2, Lemma (the test-function bullet of §1.2, untouched text): no legal copy.
- Crandall–Evans–Lions (1984), Proposition 1.1 (same bullet): the publisher's page for the article's DOI refused the request (HTTP 403); no other legal copy looked for.

## Source issues

- none

## For the human reviewers

- Not tested: the two source locators of README §1.2 (Evans §10.1.2, Lemma; Crandall–Evans–Lions, Proposition 1.1) could not be read; the change adds no locator and rests on the library files alone.

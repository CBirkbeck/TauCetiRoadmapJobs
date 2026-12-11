# Review of NewtonianPotentialAndKelvinTransform (pull request #5420 at 27a7651)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `90c5486`: the scope bullet on CoulombAndRieszGases now names §1.5 alone as the section consuming 4.1, which is what that roadmap shows at this head, so the earlier small correction on it is repaired and the repair introduced nothing new. Accepted: no finding; one small correction, carried over and not blocking (a sentence of untouched text out of step with the `*Needs:*` line of 5.1); no format note. The questions left to a human are those of the earlier reviews (Kellogg's text unread, the textbook character of the subject).

## C01 — Untouched text: the SpecialFunctionsLegendre bullet of the scope section (line 506) still says 5.1 uses 2.1 and 2.3 only

The `*Needs:*` line of 5.1 (line 468), the Dependencies of Layer 5 (line 479) and the supplier contracts all list SpecialFunctionsLegendre 2.2 (the bound `|Pₗ| ≤ 1`) as well, so the README names two different sets of consumed sections. "5.1 uses 2.1, 2.2 and 2.3" makes them agree. This is the second small correction of the previous review, carried over; this pull request does not touch the sentence and need not.

## Previous findings

- The previous review had no finding (no R-numbered point).
- C01 of the previous review — repaired: "consumes 4.1 (Newton's shell theorem) in its §1.5 (radial fields: Newton's theorem for radial measures, uniform balls, radial Coulomb equilibria); it treats the planar logarithmic case itself" (lines 513–515).
- C02 of the previous review — not repaired: "5.1 uses 2.1 and 2.3 and states the expansion in Legendre polynomials only" stands at line 506, in untouched text (C01 above).

## Supplier and consumer citations of the changed passage

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership, CoulombAndRieszGases bullet | CoulombAndRieszGases §1.5 | yes (this pull request, `### 1.5 Radial fields`) | yes | its items "Radial measures", "Uniform balls, Coulomb case", "Newton's theorem", "Radial Coulomb equilibria"; route and `*Needs:*` cite 4.1 for `d ≥ 3`; `d = 2` by Mathlib circle averages, `d = 1` direct |

The citation is of a consumer, not a supplier: the change adds no `*Needs:*` item and no supplier.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.1 Newton's shell theorem, as the consumer named in the changed bullet uses it (`g ∗ σ_r(x) = g(max(‖x‖, r))`, `g = ‖x‖^(2−d)/(d−2)`, `σ_r` a probability measure) | general `n ≥ 3`; `n = 3`, `(‖x‖, R) = (2, 1)`, `(½, 1)`; `n = 4`, `(2, 1)` | `Gₙ = ‖x‖^(2−n)/(n(n−2)ωₙ)` at the pin, so `g = nωₙGₙ`; mean of `g` is `(nωₙ)⁻¹·max^(2−n)/(n−2)·nωₙ = g(max)`; `n=3`: `½`, `1`; `n=4`: `1/8` both sides | the two normalisations agree | none |
| Changed bullet, clause "in its §1.5" | CoulombAndRieszGases at this head, every mention of 4.1 | 5 mentions: §1.5 route (twice), §1.5 `*Needs:*`, Layer 1 Dependencies ("§1.5 uses …"), supplier contracts ("§4.1: … (§1.5)"); 0 mentions outside §1.5's account; §1.1 and §1.7 `*Needs:*` lines: 0 | clause true | none |
| Changed bullet, parenthesis "radial measures, uniform balls, radial Coulomb equilibria" | item labels of §1.5 | "Radial measures", "Uniform balls, Coulomb case", "Newton's theorem", "Radial Coulomb equilibria" are 4 of its 9 items; the three Coulomb ones are routed through 4.1 | description matches | none |
| Changed bullet, clause "treats the planar logarithmic case itself" | §1.5, `d = 2` | route: Mathlib circle averages of `log‖w − ·‖`; `*Needs:*` names `circleAverage_log_norm_sub_const_eq_log_radius_add_posLog`; 4.1 requires `3 ≤ n` in Lean | true | none |

The rows for the statements the change does not touch stand as in the previous review, of `90c5486`.

- Source locators checked against the text: 0 (the changed passage cites no source; none of the seeded sample's targets lies in it or depends on it).
- Library declarations opened at the pin: 1 (`TauCeti.newtonianKernel`, `TauCeti/Analysis/PDE/FundamentalSolution/Euclidean/Basic.lean`), for the normalisation in the first row.
- Cross-roadmap citations resolved at this head: 1 (CoulombAndRieszGases §1.5), plus the 5 places where that roadmap cites 4.1 and its ownership sentence ("NewtonianPotentialAndKelvinTransform owns Newton's shell theorem").
- Record: the README at the merge base has 5 layers; the head keeps all 5 with their titles; no heading and no Lean declaration removed, added or restated; against the base the folder's change is 3 added lines.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/NewtonianPotentialAndKelvinTransform/Suggested.lean` (unchanged since `90c5486`, pins unchanged): 11 `sorry` warnings, nothing else. No file changed outside the roadmap folders the pull request lists as its own.
- Other open pull requests changing this roadmap: one (the marking of the core roadmaps); its head and this one merge cleanly, so no order is needed.
- Pull request text: the description's sentence "CapacityAndFinePotentialTheory and NewtonianPotentialAndKelvinTransform: Scope bullets for what CoulombAndRieszGases consumes" describes this folder's change at this head; nothing in it is contradicted or left unstated for this folder.

Overlap check: read CapacityAndFinePotentialTheory, RieszPotentialTheory, EllipsoidalFiguresOfEquilibrium, PDE, ComplexHessianEquations; nothing shared. CoulombAndRieszGases at this head names this roadmap as the owner of Newton's shell theorem; the change adds no object.

Source independence: changed passages only; 1 changed passage, which cites no source, compared with CoulombAndRieszGases §1.5 for reuse of wording, none shared beyond that section's own item labels; largest share AxlerBourdonRamey2001, 14 of about 20 locators (count of the earlier review, the text being unchanged); no layer added, removed or reordered, so the arrangement was not compared again. Kellogg1929 could not be read.

Research link: 4.1 supplies the Coulomb case of Newton's theorem to CoulombAndRieszGases §1.5 (after Serfaty's lectures on Coulomb and Riesz gases, as that README gives them); Layers 1–2 serve PositiveMass §§1.4, 3.2, and 5.1 is the classical case of Hyperfunctions' multipole expansion. Rests on the README's scope section and those READMEs.

## Not verifiable

- Kellogg, *Foundations of Potential Theory* (Ch. I §4 for 4.1 and 4.2, and the other locators of Layers 4–5 and 1.1): paywalled publisher page, and the scan the README names is not a place this review may read from. Unchanged text; as in the previous reviews.

## Source issues

- none

## For the human reviewers

- **Scope.** Every headline theorem is a textbook result (a 2001 graduate text and a 1929 monograph are the only sources); the link to later theory is through the consuming roadmaps named in the scope section. Unchanged by this pull request.
- **Not tested.** Wording and arrangement of Layers 4–5 against Kellogg, whose text could not be read; the changed lines cite no source.

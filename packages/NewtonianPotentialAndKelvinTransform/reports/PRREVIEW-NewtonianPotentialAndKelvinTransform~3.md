# Review of NewtonianPotentialAndKelvinTransform (pull request #5420 at 90c5486)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 3 changed lines since `d2ef351`. The change is one bullet of the scope section recording CoulombAndRieszGases as a consumer of 4.1; it was read against that roadmap at this head, against the statement of 4.1 and its Lean signature, and against the pull request's description. Accepted: no finding; two small corrections, neither blocking (the new bullet names a consuming section, §1.1, that does not use 4.1 at this head; and one sentence of untouched text is still out of step with the `*Needs:*` line of 5.1). The questions left to a human are the ones of the earlier review (Kellogg's text unread, the textbook character of the subject).

## C01 — The new bullet says CoulombAndRieszGases consumes 4.1 in its §1.1, which does not use it

A reader following the new bullet of the scope section (lines 513–515) to CoulombAndRieszGases §1.1 for "spatial means and ball smearing of the Coulomb kernel" finds no use of the shell theorem there. At this head the `*Needs:*` line of that §1.1 lists RieszPotentialTheory §§1.1, 2.1, 4.1, CapacityAndFinePotentialTheory §1.1 and two Mathlib declarations; its route proves the spatial means by lower semicontinuity and a bound on ball averages "by direct computation", and no item of it is a ball smearing. The Dependencies paragraph of its Layer 1 and its supplier contracts agree: the latter reads "§4.1: `integral_newtonianKernel_sub_smul_sphere` (§1.5)". The uses of 4.1 are all in §1.5 (the route for uniform balls, radial Coulomb equilibria and the bounded density, and its `*Needs:*` line).

The smallest change: "consumes 4.1 (Newton's shell theorem) in its §1.5 (radial fields: Newton's theorem for radial measures, uniform balls, radial Coulomb equilibria); it treats the planar logarithmic case itself." The last clause is true as it stands (§1.5 uses Mathlib's circle averages for `d = 2` and a direct computation for `d = 1`).

## C02 — Untouched text: `README.md`, scope section, SpecialFunctionsLegendre bullet (line 506) still says 5.1 uses 2.1 and 2.3 only

The `*Needs:*` line of 5.1, the Dependencies of Layer 5 and the supplier contracts list SpecialFunctionsLegendre 2.2 (the bound `|Pₙ| ≤ 1`) as well, so the README names two different sets of consumed sections. "5.1 uses 2.1, 2.2 and 2.3" makes them agree. This is the first small correction of the previous review, carried over; it is for a separate pull request and this one need not touch it.

## Previous findings

- The previous review (of the pull request that added the roadmap) had no finding. Its C01 (the scope sentence on SpecialFunctionsLegendre) is not repaired: "5.1 uses 2.1 and 2.3 and states the expansion in Legendre polynomials only" stands at line 506, in text this change does not touch (C02 above). Its C02 concerned the description of that earlier pull request and has no counterpart here.

## Supplier and consumer citations of the changed passage

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership, CoulombAndRieszGases bullet | CoulombAndRieszGases §1.1 | yes (this pull request, `### 1.1 The kernel family`) | no | §1.1 neither cites nor uses 4.1; no ball smearing there (C01) |
| Scope and ownership, CoulombAndRieszGases bullet | CoulombAndRieszGases §1.5 | yes (this pull request, `### 1.5 Radial fields`) | yes | route and `*Needs:*` cite 4.1 for `d ≥ 3`; `d = 2` by Mathlib circle averages, `d = 1` direct |

The citation is of a consumer, not a supplier: the change adds no `*Needs:*` item and no supplier.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.1 Newton's shell theorem, as the new bullet's consumer uses it (`g ∗ σ_r(x) = g(max(‖x‖, r))`, `g = ‖x‖^(2−d)/(d−2)`, `σ_r` a probability measure) | general `n ≥ 3`; `n = 3`, `(‖x‖, R) = (2, 1)`, `(½, 1)`; `n = 4`, `(2, 1)` | `g = nωₙGₙ`, so the mean of `g` is `(nωₙ)⁻¹·nωₙ·max^(2−n)/(n−2) = g(max)`; `n=3`: `½`, `1`; `n=4`: 4.1 gives `1/8`, `g(2) = 2⁻²/2 = 1/8` | the two normalisations agree | none |
| 4.1, README against Lean | `integral_newtonianKernel_sub_smul_sphere` | README: `x ∈ E`, `R ≥ 0`, `n ≥ 3`, value `max(‖x‖,R)^(2−n)/(n−2)`; Lean: `hn : 3 ≤ n`, `hR : 0 ≤ R`, same right side, `volume.toSphere` | same generality; name cited by the consumer exists | none |
| New bullet, clause "in its §1.1" | CoulombAndRieszGases §1.1 at this head | `*Needs:*` there: three RieszPotentialTheory sections, one CapacityAndFinePotentialTheory section, two Mathlib names; 0 mentions of 4.1; 0 occurrences of "smearing" in §1.1 | clause out of step with the consumer | C01 |
| New bullet, clause "treats the planar logarithmic case itself" | CoulombAndRieszGases §1.5, `d = 2` | route: Mathlib circle averages of `log‖w − ·‖`; `*Needs:*` names `circleAverage_log_norm_sub_const_eq_log_radius_add_posLog` | true | none |

- Source locators checked against the text: 0 (the changed passage cites no source; none of the seeded sample's targets lies in it or is affected by it).
- Library declarations opened at the pin: 0 new; the changed passage names none.
- Cross-roadmap citations resolved at this head: 2 (CoulombAndRieszGases §§1.1 and 1.5), plus the 5 places where that roadmap cites 4.1 (its §1.5 route twice, its §1.5 `*Needs:*`, its Layer 1 Dependencies, its supplier contracts).
- Record: the README at the merge base has 5 layers; the head keeps all 5 with their titles; no heading and no Lean declaration removed, added or restated.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. The new bullet names a consumer, and this roadmap's suppliers are unchanged.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/NewtonianPotentialAndKelvinTransform/Suggested.lean` (unchanged): 11 `sorry` warnings, nothing else. No file changed outside the roadmap folders the pull request lists as its own.
- Other open pull requests changing this roadmap: one (the marking of the core roadmaps); its head and this one merge cleanly, so no order is needed.
- Pull request text: "CapacityAndFinePotentialTheory and NewtonianPotentialAndKelvinTransform: Scope bullets for what CoulombAndRieszGases consumes" describes this folder's change exactly.

Overlap check: read CapacityAndFinePotentialTheory, RieszPotentialTheory, EllipsoidalFiguresOfEquilibrium, PDE, ComplexHessianEquations; nothing shared. Each of the first three names this roadmap as the owner of Newton's shell theorem for spheres (RieszPotentialTheory keeps the measure version for every order in its §1.4, EllipsoidalFiguresOfEquilibrium the ellipsoidal shells); the change adds no object.

Source independence: changed passages only; 1 changed passage, which cites no source, compared with CoulombAndRieszGases §§1.1 and 1.5 for reuse of wording, none shared; largest share AxlerBourdonRamey2001, 14 of about 20 locators (count of the previous review, the text being unchanged); no layer added, removed or reordered, so the arrangement was not compared again. Kellogg1929 could not be read.

Research link: 4.1 supplies the Coulomb case of Newton's theorem to CoulombAndRieszGases §1.5 (after Serfaty's lectures on Coulomb and Riesz gases, as that README gives them); Layers 1–2 serve PositiveMass §§1.4, 3.2, and 5.1 is the classical case of Hyperfunctions' multipole expansion. Rests on the README's scope section and those READMEs.

## Not verifiable

- Kellogg, *Foundations of Potential Theory* (Ch. I §4 for 4.1 and 4.2, and the other locators of Layers 4–5 and 1.1): paywalled publisher page, and the scan the README names is not a place this review may read from. Unchanged text; as in the previous review.

## Source issues

- none

## For the human reviewers

- **Scope.** Every headline theorem is a textbook result (a 2001 graduate text and a 1929 monograph are the only sources); the link to later theory is through the consuming roadmaps named in the scope section. Unchanged by this pull request.
- **Not tested.** Wording and arrangement of Layers 4–5 against Kellogg, whose text could not be read; the three changed lines cite no source.

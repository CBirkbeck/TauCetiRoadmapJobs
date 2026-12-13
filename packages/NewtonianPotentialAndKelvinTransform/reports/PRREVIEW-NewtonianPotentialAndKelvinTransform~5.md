# Review of NewtonianPotentialAndKelvinTransform (pull request #5420 at e81d409)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `27a7651`, with the pull request's title and description read against this head: the folder is unchanged, and the description's one sentence about it (a scope bullet for what CoulombAndRieszGases consumes) is what the three added lines are and is true of CoulombAndRieszGases as it stands at this head. Accepted: no finding; one small correction, carried over and not blocking (a sentence of untouched text out of step with the `*Needs:*` line of 5.1); no format note. The questions left to a human are those of the earlier reviews (Kellogg's text unread, the textbook character of the subject).

## C01 — Untouched text: the SpecialFunctionsLegendre bullet of the scope section (line 506) still says 5.1 uses 2.1 and 2.3 only

The `*Needs:*` line of 5.1 (line 468), the Dependencies of Layer 5 (line 479) and the supplier contracts all list SpecialFunctionsLegendre 2.2 (the bound `|Pₗ| ≤ 1`) as well, so the README names two different sets of consumed sections. "5.1 uses 2.1, 2.2 and 2.3" makes them agree. Carried over from the previous review; this pull request does not touch the sentence and need not.

## Previous findings

- The previous review had no finding (no R-numbered point).
- C01 of the previous review — not repaired: "5.1 uses 2.1 and 2.3 and states the expansion in Legendre polynomials only" stands at line 506, in untouched text (C01 above).

## Supplier and consumer citations of the pull request's passage

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership, CoulombAndRieszGases bullet | CoulombAndRieszGases §1.5 | yes (this pull request, `### 1.5 Radial fields`) | yes | route and `*Needs:*` of §1.5 cite 4.1 for `d ≥ 3`; `d = 2` by Mathlib circle averages, `d = 1` direct; its contracts name `integral_newtonianKernel_sub_smul_sphere` |

The citation is of a consumer, not a supplier: the pull request adds no `*Needs:*` item and no supplier to this roadmap.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.1 Newton's shell theorem (`integral_newtonianKernel_sub_smul_sphere`), as the consumer named in the pull request's bullet uses it (`g ∗ σ_r(x) = g(max(‖x‖, r))`, `g = ‖x‖^(2−d)/(d−2)`) | general `n ≥ 3`; `n = 3`, `(‖x‖, R) = (2, 1)`, `(½, 1)`; `n = 4`, `(2, 1)` | Lean right side `max^(2−n)/(n−2)` over the sphere of mass `nωₙ`; mean is `g(max)`. `n=3`: `½`, `1`; `n=4`: `1/8`, both sides | the two normalisations agree | none |
| Description, "NewtonianPotentialAndKelvinTransform: Scope bullets for what CoulombAndRieszGases consumes" | the folder's change against the base | 3 added lines, all in one bullet of the scope section (lines 513–515); 0 headings, 0 Lean declarations changed | sentence true | none |
| The bullet's clause "in its §1.5", against CoulombAndRieszGases at this head (which changed since `27a7651` in §1.7 and §2.2) | every mention of this roadmap there | §1.5 route (twice), §1.5 `*Needs:*`, Layer 1 Dependencies ("§1.5 uses …"), ownership sentence, supplier contracts ("§4.1: … (§1.5)"); 0 outside §1.5's account | clause still true | none |

The rows for the statements the change does not touch stand as in the previous review, of `27a7651`.

- Source locators checked against the text: 0 (no passage changed; none of the seeded sample's targets was changed or depends on a change).
- Library declarations opened at the pin: 1 (`TauCeti.newtonianKernel`, as used in the signature of 4.1), for the normalisation in the first row.
- Cross-roadmap citations resolved at this head: 1 (CoulombAndRieszGases §1.5), plus the 6 places where that roadmap names this one. The name `DLMF.OrthogonalPolynomials.legendre_generating_function` (line 556) is a declaration of an outside repository the README credits, not a library or roadmap name.
- Record: the README at the merge base has 5 layers; the head keeps all 5 with their titles; no heading and no Lean declaration removed, added or restated.
- Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/NewtonianPotentialAndKelvinTransform/Suggested.lean`: 11 `sorry` warnings, nothing else. No file changed outside the roadmap folders the pull request lists as its own (the three-dot diff against main, excluding the seven folders, is empty).
- Other open pull requests changing this roadmap: one (the marking of the core roadmaps); its head and this one merge cleanly, so no order is needed.
- Pull request text: the title names the added roadmap and "its supplier statements"; the description lists this roadmap under "Other roadmaps touched" with the sentence checked above; RieszPotentialTheory, which it says the pull request builds on, is on main. For this folder nothing is contradicted and no change is left unstated (no section, headline or declaration removed or renumbered, no supplier added or dropped).

Overlap check: read CapacityAndFinePotentialTheory, RieszPotentialTheory, EllipsoidalFiguresOfEquilibrium, PDE, ComplexHessianEquations; nothing shared. CoulombAndRieszGases at this head names this roadmap as the owner of Newton's shell theorem.

Source independence: changed passages only; 0 passages changed since `27a7651`, so none compared; largest share AxlerBourdonRamey2001, 14 of about 20 locators (count of the earlier review, the text being unchanged); no layer added, removed or reordered, so the arrangement was not compared again. Kellogg1929 could not be read.

Research link: 4.1 supplies the Coulomb case of Newton's theorem to CoulombAndRieszGases §1.5 (after Serfaty's lectures on Coulomb and Riesz gases, as that README gives them); Layers 1–2 serve PositiveMass §§1.4, 3.2, and 5.1 is the classical case of Hyperfunctions' multipole expansion. Rests on the README's scope section and those READMEs.

## Not verifiable

- Kellogg, *Foundations of Potential Theory* (Ch. I §4 for 4.1 and 4.2, and the other locators of Layers 4–5 and 1.1): paywalled publisher page, and the scan the README names is not a place this review may read from. Unchanged text; as in the previous reviews.

## Source issues

- none

## For the human reviewers

- **Scope.** Every headline theorem is a textbook result (a 2001 graduate text and a 1929 monograph are the only sources); the link to later theory is through the consuming roadmaps named in the scope section. Unchanged by this pull request.
- **Not tested.** Wording and arrangement of Layers 4–5 against Kellogg, whose text could not be read; the pull request's lines cite no source.

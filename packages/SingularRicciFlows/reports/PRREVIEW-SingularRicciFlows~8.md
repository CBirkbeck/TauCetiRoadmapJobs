# Review of SingularRicciFlows (pull request #4719 at 2e2622e)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, and the pull request's title and description, read again against the head, now describe the change correctly; the one sentence the previous review corrected (on Ricci flow spacetimes against singular Ricci flows) has been rewritten as asked. There are no findings, no small corrections and no format notes; two facts are left for the human reviewers, as before.

## Previous findings

- none to account for: the previous review, of `2e2622e`, had no finding. Its small correction C01 is repaired: the description now reads "A singular Ricci flow is a Ricci flow spacetime that is complete away from curvature blow-up and modelled at small scales on three-dimensional κ-solutions", which is §1.4's definition.

## Verified sound

| Statement | Instances tried | Values computed (description / README at the head) | Result | Change |
|---|---|---|---|---|
| §1.4 singular Ricci flow (the description's repaired sentence) | round unit `S³`; a maximal flow with a neckpinch at `T` | `S³`: `Ric = 2g`, `g(t) = (1 − 4t) g`, `R = 6/(1 − 4t) → ∞` at `1/4`, `0`-complete. Neckpinch: far worldline has bounded `R`, no limit; a spacetime of §1.1, not of §1.4. | description says §1.4's two conditions of singular Ricci flows only | none |
| §7.3 item 7 (uniform extinction), cited by the summary | `λ² g_{S³}`, `λ ∈ [1, 2]`; `M = S³` | Flow `(λ² − 4t) g`, extinct at `λ²/4 ≤ 1`. `R₀ = 6/λ² ≥ 3/2`; §4.1's bound `3/(2 R₀) = λ²/4`, sharp; uniform `T_ext = 1`. | agrees: compact sets, connected sums of space forms and `S² × S¹` | none |
| §7.3 item 4 (rounding), cited by the summary | `S³`, `RP³`, a lens space | Description excludes `S³` and `RP³`, as the README overview and item 4 do. | agrees | none |
| §5.3 uniqueness, cited by the summary | compact and noncompact initial slice | Description: noncompact slices under completeness and canonical neighbourhood hypotheses; README overview: "Initial slices need not be compact". | agrees | none |

The rows for the statements of the folder stand as in the previous review, of `2e2622e`.

- Description sentences checked against the head: 12 (the three paragraphs of the summary block and the prose paragraph), against the README's overview, §§1.1, 1.2, 1.4, 5.3, 6.1, 7.3, Downstream consumers, Scope and ownership and the supplier contracts. None is contradicted. The text read is the live one (same title and body as quoted, head `2e2622e`).
- What the description must state and does: it adds a roadmap (the folder is not on main: 1341 insertions, no deletion, 44 headings and 10 declarations added, none removed); Poincare3D and RicciFlow are named as main suppliers; RiemannianGeometry, GeometricTopology and DifferentialGeometry are on main and not contradicted.
- Cross-roadmap citations resolved: DiffeomorphismGroupsOfThreeManifolds at its open head (848ae0b) cites this roadmap 11 times in Layer 6, 5 in Layer 7, 3 in Layer 8 and nowhere in Layers 1–5, as "whose Layers 6–8 rest on it" says. The five supplier folders exist on main; this folder does not (no second copy).
- Elaboration of `Suggested.lean`: `sorry` the only warnings (two, at `ricciFlow_tendsto_hyperbolic` and `ricciFlow_almostFlat_stable`). No declaration changed, so the elaborated signatures and the one-tactic probe stand as in the previous review.
- Automatic checks: all pass. Dependency check: `depcheck: 36 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- No change outside the folder against the base; no other open pull request changes this roadmap; no cited id is dropped by an open pull request.
- Source locators: none in a changed passage (the folder did not change); the seeded sample falls in no changed passage. No locator is flagged unverified by the README.

Overlap check: read DiffeomorphismGroupsOfThreeManifolds (open), Poincare3D (main), RicciFlow (main), RiemannianGeometry (main); nothing shared beyond the cited sections (DiffeomorphismGroupsOfThreeManifolds Layer 6 imports this roadmap's statements and says this roadmap owns them; least sphere area: Poincare3D §9.5; prime decomposition and geometrization: GeometricTopology §§8.2, 8.6).

Source independence: changed passages only; the folder did not change, so 0 passages compared with 0 sources. Largest share Bamler–Kleiner 2019, as in the previous review; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 3, 5 and 6 are Kleiner–Lott's existence theorem (2017), Bamler–Kleiner's uniqueness and stability theorems (2022) and their families theorem (2019), the inputs of Bamler–Kleiner's generalized Smale conjecture papers (2017, 2023) and their contractibility paper (2019). Basis: the README overview and Bamler–Kleiner 2019 §§1, 3, 4 and 8.

## Not verifiable

- Ye 1993, Ehrlich 1974, Bryant's 2005 notes, Kleiner–Lott 2008 §§87–91, Bamler's papers A–D: not opened this round; the passages citing them are unchanged since the previous review.
- The route of §7.2 and §7.3 for items 3 and 7 is in no source; it was checked by argument in the earlier reviews, not against a published proof, and is unchanged.

## Source issues

- none

## For the human reviewers

- The existence and asymptotics of the Bryant soliton (§2.2) rest on R. Bryant's 2005 notes on the author's web page, which are unpublished; the properties used are also in Bamler–Kleiner 2022, Lemma B.1.
- §7.2's uniform time of the first essential surgery and §7.3's induction for items 3 and 7 are the roadmap's own route, in no cited source (the README says so in both places); the earlier reviews checked them and found no error.

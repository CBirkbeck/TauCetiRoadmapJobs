# Review of SingularRicciFlows (pull request #4719 at 57171a6)

**Verdict:** accepted

**Summary.** Accepted: the small correction and the format note of the previous review are both repaired, and the repairs introduce no problem. The new sentence of §7.3, which reduces item 3 for a disconnected initial slice to its components, was checked against §1.4's definition and §5.3's uniqueness and holds. There are no findings, no small corrections and no format notes; two facts are left for the human reviewers, as before.

## Previous findings

- C01 — repaired: "The statement proved for connected `M` is item 3 … For disconnected `𝓜₀`, item 3 follows by applying it to each of the finitely many components: … `𝓜` is by §5.3's uniqueness the disjoint union of their singular Ricci flows."
- N01 — repaired: "*Needs:* §§1.2, 1.4–1.5, 3.3, 4.1, 4.3–4.4, 5.3, 7.1–7.2; RicciFlow §7.1; GeometricTopology §§8.2–8.3, 8.6."

The previous review had no finding (P1 or P2) to carry.

## Verified sound

| Statement | Instances tried | Values computed (README / own computation) | Result | Change |
|---|---|---|---|---|
| §7.3 item 3 for disconnected `𝓜₀`, by components (§1.4 definition, §5.3 canonical flow) | `S³ ⊔ (S² × S¹)`; `L(p,q) ⊔ H` with `H` hyperbolic; `𝓜₀ = ∅`; `k` components | Union of flows: compact initial slice, `0`-complete, scale `min_i r^i_{ε,T} > 0` (finite), so singular; §5.3 has no connectedness hypothesis. Times: `max_i T_i`. Fills: `∅`; `H`; `∅`. | true | none |
| §7.3 induction, statement proved "for connected `M`" against its uses | components `C` of `𝓜_{t₁}`; `M` of item 7; `t*` of §7.2 | each `C` is connected, so the hypothesis applies; item 7's `M` is a connected sum, connected; §7.2's `t*` assumes connected `M` with `π₂ ≠ 0`, now matched | consistent | none |
| §7.3 `*Needs:*` line against the route | each section the route names | route uses §§1.2, 1.4, 1.5, 3.3, 4.1, 4.3, 4.4, 5.3, 7.1, 7.2; line lists the same ten; §1.5 exists (surgery spacetime, slices at surgery times) and precedes §7.3 | complete, no forward edge | none |
| §7.3 item 7, re-wrapped code span `𝓜^h_T = ∅` | — | same text as before, now on one line; no mathematical change | unchanged | none |

The rows for the statements the change does not touch stand as in the previous review, of `8c149ca`.

- Source locators read against the text this round: 1 (Bamler–Kleiner 2017, Theorem 2.16, `A1712.06197` lines 470–484: the source states item 3 with no connectedness assumption, as the README's item 3 does).
- Sections of this README opened for the changed passages: §1.4 (definition of a singular Ricci flow), §1.5 (slices of the surgery spacetime), §5.3 (uniqueness and canonical flow), §7.2 item 2 (hypothesis "let `M` be connected").
- Seeded sample: of its targets the change touches §1.4 (through the disjoint-union argument) and §7.2 (through `t*`); both were read where the changed text cites them. No locator is flagged unverified by the README.
- Elaboration of `Suggested.lean` (unchanged since the previous review): `sorry` the only warnings (two, at the two headline theorems). No Lean statement changed, so signatures and the one-tactic probe stand as before.
- Automatic checks: all pass. Dependency check: `depcheck: 47 roadmaps, 201 edges, 0 problem(s)`; no UPWARD or CYCLE line; the roadmap is not yet in the merge order and is placed after its last supplier (not a defect).
- No change outside the folder; no other open pull request changes this roadmap; no cited id is dropped by an open pull request.
- Pull-request text: title and description agree with the head (a new roadmap; suppliers Poincare3D and RicciFlow; consumer DiffeomorphismGroupsOfThreeManifolds); the change of 16 lines alters nothing they describe.

Overlap check: read DiffeomorphismGroupsOfThreeManifolds (open), Poincare3D (main), RicciFlow (main), RiemannianGeometry (main), as in the previous review; the change adds no object and no supplier; nothing shared beyond the cited sections (least sphere area: Poincare3D §9.5; prime decomposition and the Poincaré conjecture: GeometricTopology §§8.2, 8.6).

Source independence: changed passages only; 2 passages compared with 1 source (Bamler–Kleiner 2017, Theorem 2.16 and its proof), none shared: the reduction to components is the roadmap's own sentence and is not in the source. Largest share Bamler–Kleiner 2019, as in the previous review; the change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layers 3, 5 and 6 are Kleiner–Lott's existence theorem (2017), Bamler–Kleiner's uniqueness and stability theorems (2022) and their families theorem (2019), the inputs of Bamler–Kleiner's generalized Smale conjecture papers (2017, 2023) and their contractibility paper (2019). Basis: the README overview and Bamler–Kleiner 2019 §§1, 3, 4 and 8.

## Not verifiable

- Ye 1993, Ehrlich 1974, Bryant's 2005 notes, Kleiner–Lott 2008 §§87–91, Bamler's papers A–D: not opened this round; the passages citing them are unchanged since the previous review.
- The route of §7.2 and §7.3 for items 3 and 7, including the new reduction to components, is in no source; it was checked by argument, not against a published proof.

## Source issues

- none

## For the human reviewers

- The existence and asymptotics of the Bryant soliton (§2.2) rest on R. Bryant's 2005 notes on the author's web page, which are unpublished; the properties used are also in Bamler–Kleiner 2022, Lemma B.1.
- §7.2's uniform time of the first essential surgery and §7.3's induction for items 3 and 7 are the roadmap's own route, in no cited source (the README says so in both places); this review and the previous one checked them and found no error.

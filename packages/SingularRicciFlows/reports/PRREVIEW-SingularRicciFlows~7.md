# Review of SingularRicciFlows (pull request #4719 at 2e2622e)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, and this round read the pull request's title and description against the head; they describe the change correctly (a new roadmap, its seven layers, its suppliers and its consumer). There are no findings, one small correction (one sentence of the description's summary attributes to every Ricci flow spacetime the two conditions that define a singular Ricci flow) and no format notes; two facts are left for the human reviewers, as before.

## C01 — The description's summary says that Ricci flow spacetimes are complete and modelled on `κ`-solutions, which is the definition of a singular Ricci flow, not a property of spacetimes

The sentence "Ricci flow spacetimes are complete away from curvature blow-up and modelled at small scales on three-dimensional κ-solutions" reads as a statement about the carrier of §1.1. A reader who takes it so expects completeness and canonical neighbourhoods to be available for every spacetime, whereas the uniqueness theorem of §5.3 has both as hypotheses.

In the README a Ricci flow spacetime (§1.1, line 130) is only the tuple `(𝓜, t, ∂_t, g)` with the Ricci flow equation; `0`-completeness and the canonical neighbourhood assumption are the two conditions §1.4 (line 239) adds to define a singular Ricci flow. The README's own Check in §1.2 (line 200) gives a spacetime without them: the product spacetime of a maximal flow with a neckpinch is not `0`-complete.

The smallest change: "A singular Ricci flow is a Ricci flow spacetime that is complete away from curvature blow-up and modelled at small scales on three-dimensional κ-solutions."

## Previous findings

- none to account for: the previous review, of `2e2622e`, had no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed (description / README at the head) | Result | Change |
|---|---|---|---|---|
| §1.1 Ricci flow spacetime against §1.4 singular Ricci flow (the sentence of C01) | product spacetime of round `S³` on `[0, 1/4)`; product spacetime of a maximal flow with a neckpinch at `T` | Round `S³`: `ρ → 0` on every worldline, `0`-complete. Neckpinch: a worldline far from the neck has bounded curvature and no limit, not `0`-complete; still a spacetime of §1.1. | description's sentence false for §1.1, true for §1.4 | C01 |
| §7.3 item 7 (uniform extinction), cited by the summary | round metrics `λ² g_{S³}`, `λ ∈ [1, 2]` (compact set); `M = S³`, zero summands | Flow `(λ² − 4t) g`, extinct at `λ²/4 ≤ 1`: `T_ext = 1` works; `R₀ = 6/λ² ≥ 3/2`, and §4.1 gives `3/(2a) = 1`, the same bound. | description agrees: compact sets, connected sums of space forms and `S² × S¹` | none |
| §7.3 item 4 (rounding), cited by the summary | `S³`; `RP³`; a lens space | Description excludes `S³` and `RP³`, as item 4 does (line 911); for `S³` the Check gives `ω = 0` and empty filling. | agrees | none |
| §5.3 uniqueness, cited by the summary | compact and noncompact initial slice | Description: noncompact slices allowed under completeness and canonical neighbourhood hypotheses; README line 632: slices "need not be compact, complete or of bounded curvature". | agrees (description states less) | none |
| §6.2 families, cited by the summary | `X` a point; `X` arbitrary | README §6.1 line 692: "for a topological space `X`", no further hypothesis; `X` a point gives §5.3's canonical flow. | agrees with "arbitrary topological bases" | none |

The rows for the statements of the folder stand as in the previous review, of `2e2622e`.

- Description sentences checked against the head: 12 (the three paragraphs of the summary block and the prose paragraph), against README lines 16–58, 124–135, 237–262, 496–511, 623–650, 689–736, 894–998, 1000–1101. One wrong (C01); the others agree. The description as quoted is the live one (same text, head `2e2622e`).
- What the description must state and does: it adds a roadmap (the folder is not on main: 1341 insertions, no deletion, 44 headings and 10 declarations added, none removed); its suppliers Poincare3D and RicciFlow are named as "main suppliers", and RiemannianGeometry, GeometricTopology and DifferentialGeometry, all on main, are not contradicted by that wording.
- Cross-roadmap citations resolved: the consumer DiffeomorphismGroupsOfThreeManifolds at its open head has Layers 6, 7 and 8 citing this roadmap's §§1.1–1.4, Layer 2, §§3.3, 4.1, 4.3, 5.3, 6.1–6.2, 7.1–7.3, as the description's "whose Layers 6–8 rest on it" says. The five supplier folders exist on main. No citation of the README is unresolved.
- Elaboration of `Suggested.lean`: `sorry` the only warnings (two, at `ricciFlow_tendsto_hyperbolic` and `ricciFlow_almostFlat_stable`). No declaration changed, so the elaborated signatures and the one-tactic probe stand as in the previous review.
- Automatic checks: all pass. Dependency check: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- No change outside the folder against the base; no other open pull request changes this roadmap; no cited id is dropped by an open pull request; the folder is not on main, so there is no second copy.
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

# Review of ResolutionInPositiveCharacteristicPartVI (pull request #9165 at 00fcf61)
**Verdict:** accepted

**Summary.** Accepted: no finding remains in this folder, which is unchanged since the previous review. The title and description were read against this head and say nothing the head contradicts; the pull request no longer adds a section to DerivedDeRhamCohomology, which settles the one deferred finding on the mathematics. There is one format note, not blocking, no small correction, and one licence question for the human reviewers.

## N01 — A *Needs:* line in the ProfiniteCohomologyPartII addition has no blank line before it

In the addition to ProfiniteCohomologyPartII (§1.7, line 479), the *Needs:* line follows the route with no blank line, so it renders inside the route's paragraph.

## Deferred findings

- D01 — resolved: the pull request no longer changes DerivedDeRhamCohomology; 5.4 cites clause (f) of *p-bases of rings*, which ResolutionInPositiveCharacteristicPartII's open head states.
- D02 — stands

## Previous findings

- R01 — repaired: the diff against the base has no file of DerivedDeRhamCohomology; the description says "The pull request adds nothing to DerivedDeRhamCohomology itself" (D01, resolved).
- C01 (colliding supplier ids) — not repaired: deferred (D02). Two ids still collide (AdicSpacesPartII §R0.23, SchemeAndStackFoundations §0.32); the DerivedDeRhamCohomology §0.27 collision is gone with the addition.
- N01 (the *Needs:* line of ProfiniteCohomologyPartII §1.7) — not repaired: N01 above.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1, entries in a subring through distance `d` (named by the new consumer entry of ProfiniteCohomologyPartII as the user of its §1.7) | `n = 3`, `d = 1` and `d = 2`; `S` the unit ball of an ultrametric ring with `‖1‖ ≤ 1` | `d = 1`: `(gh)_12 − g_12 − h_12 = 0 ∈ S`; `d = 2`: `(gh)_13 − g_13 − h_13 = g_12·h_23 ∈ S·S ⊆ S`; unit ball: closed under sums (ultrametric), products, contains 1 | true; the consumer entry describes 1.1 as it stands | none |
| 2.2, which cites SchemeAndStackFoundations §0.32(b) (the supplier now labels its three statements (a), (b), (c)) | `K = 𝔽_3`, `S = T = 𝔽_9`; `K = 𝔽_p(t)`, `S = T = K(t^(1/p))` | first: `S ⊗ T ≅ 𝔽_9 × 𝔽_9`, nontrivial idempotent of length `r = 2`, `S_s = S`; second: `S ⊗ T ≅ S[x]/(x − s)^p` local, idempotents `0, 1 ∈ K ⊗ T`, `S_s = K` | the label (b) is the statement 2.2 uses; true on both | none |

The rows for the statements the change does not touch stand as in the previous review, of `3bb30fc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ProfiniteCohomologyPartII §1.7 | this pull request | yes | additive subgroup closed under multiplication; a subring is the unital case |
| 1.1 | ResolutionInPositiveCharacteristicPartIV §1.1 | its open head (28f9b8d, moved since the previous review) | yes | frames over a subring |
| 2.2 | SchemeAndStackFoundations §0.32 | this pull request, clause (b) | yes | every idempotent of `S ⊗_K T` lies in the image of `S_s ⊗_K T` |
| 5.4 | DerivedDeRhamCohomology Layer 0, *p-bases of rings* | ResolutionInPositiveCharacteristicPartII's open head (2a39658, moved since the previous review), §0.27 there, clause (f) | yes | `[L : L^p] = [K : K^p]` for finite `L/K`; separable exactly when a p-basis stays p-independent; separable algebraic extensions carry p-bases to p-bases |

- Folder: 0 changed lines since `3bb30fc`; no section, target or source added, so no changed passage to review beyond the citations above.
- Pull request text, read sentence by sentence against this head: new roadmap (README, `Suggested.lean`, `metadata.toml`) — true; five supplier folders, one new section at the end of a layer in each — true (R0.23, 4.2, 1.7, 0.32, 0.33); the consumer entry of ProfiniteCohomologyPartII, the three signatures and three imports of SchemeAndStackFoundations, and the three contract lines of TropicalAndBerkovichArithmetic — each present as described, and nothing else changes in those folders; nothing added to DerivedDeRhamCohomology — true; clause (d) in 4.2, 4.3, 9.2 and clause (f) in 5.4 — matches the *Needs:* lines; ResolutionInPositiveCharacteristicPartIV on the *Needs:* lines of every layer but Layer 2, MetricUltraproductsOfNormedRings in 4.1 — matches; the two colliding ids — match the open heads. The summary block opens with the end goal and chain the README's Summary gives and names two declarations that `Suggested.lean` has.
- Cross-roadmap citations resolved again: 4 (table above); clause (f) and clause (d) read at ResolutionInPositiveCharacteristicPartII's head; *p-bases of local rings and regularity over a perfect field* found at ResolutionInPositiveCharacteristicPartV's head (§0.27 there).
- Lean: `Suggested.lean` unchanged; it elaborates with `sorry` the only warning (four theorems).
- Automatic checks: every check passed, including the supplier-gap check. Dependency check: `depcheck: 166 roadmaps, 945 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8afd7be9a1db (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, with ResolutionInPositiveCharacteristicPartIV (#9179 at 28f9b8d) and MetricUltraproductsOfNormedRings (#7675 at bab5dad) read at their open heads. Against the base, the diff outside the roadmap folder and the five supplier folders is empty. `metadata.toml`: `math.AG`, `core = true`.
- Filed text: no section compared (the folder did not change); departures: none.
- Overlap check: read ResolutionInPositiveCharacteristicPartII (its *p-bases of rings*), ResolutionInPositiveCharacteristicPartIV (§1.1) and ResolutionInPositiveCharacteristicPartV (its addition to DerivedDeRhamCohomology); shared: the p-rank in finite and algebraic extensions, owner ResolutionInPositiveCharacteristicPartII's section, which this roadmap cites. The other closest roadmaps stand as read in the earlier reviews.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared; largest share OAI26lib, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: 4.3, 5.4, 8.4, 10.3 and 10.4 are inputs, in OpenAI's formal library (2026), to the routes to the emptiness of defect fields and the potent-arc theorem behind its log resolution statement in characteristic `p`, the named input for finiteness of Ш over global function fields. Rests on the README's Summary and the OAI26lib files I read. No refereed source states them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for OAI26lib (openai/math, lean/OAI, unrefereed), the only source of the headlines. Field: mathematics (valued fields and frames in characteristic `p`). No cited author or owner matches CBirkbeck. Lowest rung: Tau Ceti's unitriangular group, p-bases and product seminorm.

## Not verifiable

- The section that pull request #4629 adds as AdicSpacesPartII §R0.23: its head was not among those I could read, so its subject was not compared.
- The seeded sample: the folder has no changed passage, so no source locator was opened again this round.
- The description's sentence on the number of review rounds behind the port: a statement about process that the files do not record.

## Source issues

- none

## For the human reviewers

- Licence: the four theorems of `Suggested.lean` carry the names, and in Tau Ceti's carriers the statements, of public theorems of openai/math (`lean/OAI/AlgebraicGeometry/Resolution/Arcs/FrameRatios.lean`, `AlgebraicFrames.lean`). The README records that repository as Apache-2.0.

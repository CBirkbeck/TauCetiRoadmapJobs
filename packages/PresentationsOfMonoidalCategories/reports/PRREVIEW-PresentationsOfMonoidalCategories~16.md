# Review of PresentationsOfMonoidalCategories (pull request #3307 at 7d84234)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `7d84234`; this round reads the pull request's title and description against the head. Every sentence of the description, including its opening summary, agrees with the 29-line change against main, and no change of the pull request is left unstated. There is no finding, no small correction and no format note, and nothing is left for a human to decide.

## Previous findings

- The previous report (at `7d84234`) had no finding (no R01), no small correction and no format note; nothing is carried.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Overview and 4.1: for `ℤ/2` with `F^{111}_1 = −1`, the hexagons force `(R^{11}_0)² = −1` (the braidings the description's consumer sentence cites) | Hexagon at `a=b=c=1`, `r = R^{11}_0`, `R^{10}_1 = 1` | Left `r·F·r = −r²`; right `F·R^{10}_1·F = (−1)(1)(−1) = 1`; so `r² = −1`. Over `ℤ[i]`: `r = ±i`; over `ℤ`: no root | True; R-symbols over `ℤ[i]`, none over `ℤ` | none |
| 4.4, forward reduction through `HexF a b (s ⊗ v)` with `s ∈ S(G)` (the rename the description reports) | `ι = ℤ/2`, `F = 1`, `G = {1}`, `r = R^{11}_0`, `t = R^{10}_1` | Hypothesis at `(1,0,1)`: `r = t·r`, so `t = 1`; at `(1,1,1)`: `r² = t = 1`. Conclusion at `(1,1,0)`, `0 = 1⊗1 ∈ S(G)`: `r = r·t` holds | True; `s` and the index `d` no longer share a letter | none |
| 1.4, first-slot reduction, now described in prose | Faces of `K₅` on `(a, v, b, c, d)` | Six faces: `Pent (a⊗v) b c d` (target); the other five begin with `a` (induction) or `v` (hypothesis): 1 + 5 = 6 | True as the prose states it | none |

The rows for untouched statements stand as in the previous review, of `7d84234`.

- The description against the head, sentence by sentence (summary block: 5 sentences on the change, 2 on why, 2 on what is kept; prose: 5 claims): the supplier contract names `IsSplitSimpleFamily.exists_homDual` in place of `b.homDual`; the overview and Downstream consumers link OcneanuRigidity and no longer say "proposed"; the consumer bullet lists Layers 0–6 with relabeling, the braidings of 4.1, extraction, reconstruction, classification and the Layer 6 double-dual equality; `d` is renamed `s` in both faces of 4.4 with `s ∈ S(G)`; the three proposed names of 1.4 and 4.4 are prose. "No layer, target or Lean declaration changes": 0 headings and 0 declarations removed or added, Layers 0–6 at the merge base and at the head. The "keeps" paragraph matches the README overview (commutative ring, nontrivial for rank arguments, Layers 0–6). The title is true of the head.
- Cross-roadmap citations resolved on main (2): `IsSplitSimpleFamily.exists_homDual` is declared in `TauCetiRoadmap/PivotalSpherical/Suggested.lean` and named in PivotalSpherical 3.3; `TauCetiRoadmap/OcneanuRigidity/README.md` cites this roadmap's Layers 0–6 (its Layer 5), Layers 0–3 and 5 (Layer 6), Layer 0 (Layer 7), Layers 2–3 (Layer 8) and the Layer 6 double-dual equality, as the description says.
- Source locators checked against the text: 0; neither the description nor the folder's change since the previous review touches a locator, so the seeded sample falls in no changed passage.
- Library declarations opened: 0 new; no Lean statement changed. The five backticked names a citation search does not find in the pinned libraries are this roadmap's own declarations and PivotalSpherical's `exists_homDual`.
- Nothing changed outside the folder; no other open pull request changes this roadmap, none drops an id it cites, and it drops none.
- Automatic checks at this head: all pass. Dependency check output: `depcheck: 48 roadmaps, 226 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Lean: `Suggested.lean` elaborates with five `sorry` warnings and nothing else. No declaration changed, so the one-tactic probe and the binder comparison were not repeated.

Overlap check: read OcneanuRigidity, PivotalSpherical, TemperleyLieb (main) and QuantumGroupsAtRootsOfUnity, NonsymmetricTannakaReconstruction and the two open PivotalSpherical revisions (by the overlap list; scope as in the previous review); F-symbols, R-symbols, model, gauge, extraction, classification: owner this roadmap; dual bases of split simple families: owner PivotalSpherical 3.3, cited here; nothing else shared.

Source independence: changed passages only; the folder did not change since the previous review, so 0 passages were compared anew (the description's prose cites no source); largest share Kitaev2006, 17 of 28 bracketed citations; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 1–3 are the skeletal (6j-symbol) presentation of fusion categories and its classification modulo gauge, as in Kitaev 2006, Appendix E, and Etingof–Gelaki–Nikshych–Ostrik 2015; the OcneanuRigidity roadmap on main builds formal rigidity and finiteness on them. Rests on the README overview and the OcneanuRigidity README.

## Not verifiable

- none: nothing changed that cites a source.

## Source issues

- none

## For the human reviewers

- none

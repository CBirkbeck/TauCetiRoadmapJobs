# Review of PresentationsOfMonoidalCategories (pull request #3307 at 7d84234)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `7d84234`; this round reads the pull request's title and description against the head. The description now states the replacement of the three proposed names in 1.4 and 4.4 by prose, which settles the previous small correction, and every sentence of it agrees with the 29-line change against main. There is no finding, no small correction and no format note, and nothing is left for a human to decide.

## Previous findings

- The previous report (at `7d84234`) had no finding (no R01).
- Its C01 (the description did not say that three proposed names leave 1.4 and 4.4) — repaired: "In 1.4 and 4.4 three proposed names that `Suggested.lean` does not declare are replaced by prose descriptions", naming all three and what each stood for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.4, forward reduction through `HexF a b (s ⊗ v)`, `s ∈ S(G)` (the rename the description reports) | Hexagon lemma with `X=a, A=b, B=s, C=v` | Given `HexF a b s` (induction), `HexF a s v` (hypothesis): `HexF a (b⊗s) v` (hypothesis, slot 3 = `v`) ⇔ `HexF a b (s⊗v)` (target) | True; `s` is the element of `S(G)`, no clash with index `d` | none |
| 4.4, reverse reduction through `HexR (s ⊗ v) b c` | Lemma with `A=s, B=v, C=b, Z=c` | Given `HexR s v c` (induction, first slot `s`), `HexR v b c` (hypothesis): `HexR s (v⊗b) c` (induction) ⇔ `HexR (s⊗v) b c` (target) | True | none |
| Same, computed | `ι = ℤ/2`, `F = 1`, `G = {1}`, `R^{11}_0 = r`, `R^{10}_1 = t` | Hypothesis at `(1,0,1)`: `r = t·r`, so `t = 1`; at `(1,1,1)`: `r² = t = 1`. Conclusion at `(1,1,0)`: `r = r·t`, holds. `r = i`: hypothesis fails (`−1 ≠ 1`) | Holds; no contradiction | none |

The rows for untouched statements stand as in the previous review, of `7d84234`.

- The description against the head, sentence by sentence (5 claims): the supplier contract names `IsSplitSimpleFamily.exists_homDual` in place of `b.homDual` (README, From PivotalSpherical); the overview and Downstream consumers link OcneanuRigidity and no longer say "proposed"; the consumer bullet lists Layers 0–6 with the items the description enumerates; `d` is renamed `s` in both faces of 4.4; the three proposed names of 1.4 and 4.4 are prose. "No layer, target or Lean declaration changes": 0 headings and 0 declarations removed or added, 7 layers at the merge base and at the head. The title is true of the head.
- Cross-roadmap citations resolved on main: `IsSplitSimpleFamily.exists_homDual` is declared in `TauCetiRoadmap/PivotalSpherical/Suggested.lean` and named in PivotalSpherical 3.3; `TauCetiRoadmap/OcneanuRigidity/README.md` is on main and its dependency lines of Layers 5–8 cite this roadmap's Layers 0–6, 2–3 and 5, as the description says.
- Source locators checked against the text: 0; neither the description nor the folder's change since the previous review touches a locator.
- Nothing changed outside the folder; no other open pull request changes this roadmap, and none drops an id it cites.
- Automatic checks at this head: all pass. Dependency check output: `depcheck: 49 roadmaps, 239 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Lean: `Suggested.lean` elaborates with five `sorry` warnings (the three generator reductions and the two extraction theorems) and nothing else. No declaration changed, so the one-tactic probe and the binder comparison were not repeated.

Overlap check: read OcneanuRigidity, PivotalSpherical, CategoricalOperatorAlgebras (main) and QuantumGroupsAtRootsOfUnity, TemperleyLieb, NonsymmetricTannakaReconstruction (open, by the overlap list; scope as in the previous review); F-symbols, R-symbols, model, gauge, extraction, classification: owner this roadmap; dual bases of split simple families: owner PivotalSpherical 3.3, cited here; nothing else shared.

Source independence: changed passages only; the folder did not change since the previous review, so 0 passages were compared anew (the description's prose cites no source); largest share Kitaev2006, 17 of 28 bracketed citations; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 1–3 are the skeletal (6j-symbol) presentation of fusion categories and its classification modulo gauge, as in Kitaev 2006, Appendix E, and Etingof–Gelaki–Nikshych–Ostrik 2015; the OcneanuRigidity roadmap on main builds formal rigidity and finiteness on them. Rests on the README overview and the OcneanuRigidity README.

## Not verifiable

- none: nothing changed that cites a source.

## Source issues

- none

## For the human reviewers

- none

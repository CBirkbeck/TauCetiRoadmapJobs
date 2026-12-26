# Review of PotentialAutomorphyInfrastructure (pull request #8424 at 0f7e617)
**Verdict:** accepted

**Summary.** Accepted: the two-line update repairs the missing supplier in Layer 0's dependency summary without changing any mathematical statement. This incremental review has no findings, new small corrections or format notes; the previous nonblocking observations on inherited text stand. The previously reported licence question remains for human review.

## Previous findings

The review of `ff027a9` had no R findings.

- C01 — repaired: Layer 0's Dependencies, line 418, now names HomogeneousBorelWeilBott §§4.5 and 7.1–7.2, agreeing with §§0.4 and 0.6 and the supplier-contract row.

Previous C02, N01 and N02 concern inherited citation lists, proposed identifiers and bibliography entries; this repair does not address them. They remain nonblocking observations from that review, not new remarks here.

## Verified sound

| Statement | Instances tried | Values computed on both sides | Result | Change |
|---|---|---|---|---|
| Layer 0 citation of §4.5: freeness and base change | `GL₂`, weight `0`, `R = ℤ/9ℤ` | `∇_ℤ(0) ⊗ R = ℤ ⊗ R = R = ∇_R(0)`; both ranks `1` | Agrees with §0.4 | Citation only |
| Layer 0 citation of §7.1: closed-alcove simplicity | `GL₂`, `p=3`, weights `(2,0)` and `(3,0)` | Pairings `3,4`; admissibility products `2,9`. First module: simple, dimension `3`; second: dimension `4`, Frobenius submodule dimension `2` | Endpoint included; outside case excluded | Citation only |
| Layer 0 citation of §7.2: integral duality | `GL₂/ℤ₃`, same weights | Dual weights `(0,−2),(0,−3)`; symmetric-to-divided-power determinants `4,144`, respectively a unit and a nonunit | Both §0.6 and supplier preserve the bound | Citation only |

The other adversarial rows stand as in the previous review of `ff027a9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 0 Dependencies | HomogeneousBorelWeilBott §4.5 | yes, README line 1228 at this head | yes | Finite freeness over ℤ and dominant-weight base change give §0.4's coefficient modules. |
| Layer 0 Dependencies | HomogeneousBorelWeilBott §7.1 | yes, README line 1495 at this head | yes | Absolute simplicity for admissible weights; §4.1 supplies admissibility under the closed bound. |
| Layer 0 Dependencies | HomogeneousBorelWeilBott §7.2 | yes, README line 1527 at this head | yes | The canonical Weyl-to-induced isomorphism and affine splitting give the uses in §§0.4 and 0.6. |

- Changed passage: one dependency paragraph; no section, source, target or Lean declaration added or removed. None of the fifteen seeded target statements changes. Three supplier sections and their admissibility definition were reopened; no new external source locator required checking.
- Supplier compatibility: §§0.4 and 0.6 retain the same bound, opposite-Borel convention and dual weight as the cited sections; the supplier's ownership paragraph, lines 1725–1733, expressly identifies these specializations.
- Automatic checks at this head: all passed, including the targeted build, dependency, section and supplier-gap checks; no failure set aside. Independent `lake env lean` elaboration exited 0 without warnings. The unchanged Lean file has zero declarations, so signature and one-tactic probes are inapplicable.
- Independent dependency check, verbatim: `depcheck: 158 roadmaps, 845 edges, 0 problem(s)`.
- Independent section check: `sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprints: all 16 affected units of this folder are classified editorial: two individual records and a 14-unit roadmap record. The receiving branch's README equals the merge-base README; comparing it with the head shows only supplier citations and their summary, with all mathematical hypotheses and conclusions retained.
- Description: “The dependencies of Layer 0 list the new roadmap too” now matches line 418; its claim that existing statements are unchanged is correct. No changes outside the three authorized roadmap folders and two fingerprint records.
- Filed text: none found.

Overlap check: no new object is planned. The audit of `ff027a9` stands for CrystallineLocalGlobalCompatibilityCM, PotentialAutomorphyInfrastructurePartII, ModularityAndLanglandsExtensions, PotentialModularityAndCompatibleSystems, AutomorphicGaloisRepresentationsPartII and GSp4NonregularModularityLifting. Reopened HomogeneousBorelWeilBott §§4.5 and 7.1–7.2: it owns the general split-group statements; this roadmap retains its existing arithmetic specializations. No new dropped-id or conflicting-head overlap is reported.

Source independence: changed passages only. One citation clause compared with one supplier, HomogeneousBorelWeilBott §§4.5 and 7.1–7.2; no copied expression or reused material. Largest share remains `acc`, about 182 of 215 parenthesised locators, as recorded at `ff027a9`. Arrangement not compared again: no layer was added, removed or reordered.

Research link: Layers 1, 3 and 5 are the local–global compatibility and automorphy lifting theorems of Allen–Calegari–Caraiani–Gee–Helm–Le Hung–Newton–Scholze–Taylor–Thorne (2023, Annals §§4–6); Layer 2's rank-two lemmas are those of ACC §7.1, BCGNT §6.1 and BCGP §9.1. Rests on the README's Summary and References and on `acc` §7.1.

Scope: mainstream mathematics — number theory; the headline lifting and compatibility theorems are those of Allen et al., Annals of Mathematics 197 (2023), 897–1113, venue read from the article's title page and running heads; BLGGT (Annals 179, 2014) and Qian (Inventiones 231, 2023) as the README's References give them. No cited author is the pull request's author; the change adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- Jantzen, Part II, 5.5–5.6, pp. 220–221: the previous review's unread-source limitation stands; this update adds no citation to it.
- HomogeneousBorelWeilBott's proof routes are reviewed with that folder; this review verifies that its statements supply what the added dependency clause names.

## Source issues

- none

## For the human reviewers

- Licence: References retain archived snapshots of Geraghty's 2010 manuscript and Larsen's maximality paper from their former author pages (`TauCetiRoadmap/PotentialAutomorphyInfrastructure/README.md`, lines 2340 and 2346). The previous licence question is unchanged.

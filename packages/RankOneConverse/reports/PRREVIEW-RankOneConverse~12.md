# Review of RankOneConverse (pull request #7284 at 7ae4c71)

**Verdict:** accepted

**Summary.** The added supplier citation repairs the earlier mismatch and supports the continuation and functional equation used in §4.1. No finding remains; one small correction concerning inherited supplier requests remains, with no format notes. The earlier licence question remains for human reviewers.

## C01 — Seven inherited supplier requests still lack section citations

The supplier contracts in `TauCetiRoadmap/RankOneConverse/README.md`, lines 498–580, still request the rational Kummer comparison, ordinary parity, strict anticyclotomic control, unramified augmentation divisor, Wan period comparison, full forward theorem and analytic products. These requests were already on main and are unchanged here. State each as a new section at the end of the relevant supplier layer and cite it, or state it here when special to this roadmap. This carries forward the previous C02 and does not block this citation-only revision.

## Previous findings

- The previous report had no R finding.
- C01 — repaired: the contract at line 578 now includes AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, matching the §4.1 prerequisite at line 269.
- C02 — not repaired: the seven inherited requests remain at lines 498, 502, 504, 528, 551, 568 and 580; carried as C01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| AL.3.9.7 functional-equation normalization, cited by the repaired contract | GL₂×GL₁ over ℚ; conductor N=275; s=0 and s=1 | N^(s/2)N^(1/2−s) gives 5√11 and 1; N^((1−s)/2) gives 5√11 and 1 | Correct normalized equation; ranks 2≠1 exclude the pole case | none |

The rows for untouched statements stand as in the previous review, of `79dc593`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier contract, line 578 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 | yes, main and head | yes: local character factors and functional equation | Existing citation; main differs only in a test-vector Check |
| Supplier contract, line 578 | AutomorphicLFunctionsAndLocalFactors §AL.2.4.1 | yes, main and head | yes: standard continuation and functional equation | Same section text |
| Supplier contract, line 578; §4.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes, main and head | yes: local pair factor; rank-one second input gives the character twist | Same section text |
| Supplier contract, line 578; §4.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.2 | yes, main and head | yes: local functional equation and epsilon factor | Same section text |
| Supplier contract, line 578 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes, main and head | yes: global pair functional equation | Same section text |
| Supplier contract, line 578; §4.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 | yes, main and head | yes: continuation, normalized functional equation, root number, all local factors | Same section text; GL₂×GL₁ cannot be a contragredient equal-rank pair |

- Change: one supplier-list insertion, two diff lines; no source, target, layer, definition or Lean statement added or changed. All changed paths outside the folder belong to the pull request's explicitly listed folders or fingerprint record.
- Citations: six supplier sections reopened at head and on main; the new citation already occurs in §4.1. No ownership changes; other §4.1 prerequisites retain the previous review's assessment.
- Sources: skinner-2020 §3, printed pp.350–351, reopened for the quadratic-twist context; bfh-1990 remains uncertified. No new literature locator needs certification.
- Automatic checks at this head: all passed, including the targeted build, dependency, section and supplier-gap checks; seven gaps are inherited. No failed check set aside.
- Independent dependency output: `depcheck: 66 roadmaps, 247 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Direct elaboration of `TauCetiRoadmap/RankOneConverse/Suggested.lean`: exit 0; only two `sorry` warnings, at lines 69 and 84. The three supplied elaborated signatures agree with the unchanged declarations; no changed binder or new padding probe is needed.
- Pull request title and description still describe the section-citation revision; no omitted removal, renumbering or supplier change. `metadata.toml` retains `topic = "math.NT"` and `core = true`.
- Filed text: none found.

Overlap check: the previous assessment of RankZeroOneBSDPartII, CMRankZeroConverse, HeegnerPointEulerSystems and RationalTwoTorsionTwoConverse stands. The changed contract consumes AutomorphicLFunctionsAndLocalFactors' analytic card, already present on main, and creates no second owner; no new overlap is introduced.

Source independence: changed passages only; one supplier-list sentence compared with skinner-2020 §3, no copied expression or reused source material. The largest locator share remains skinner-2020. No layer was added, removed or reordered, so the earlier arrangement assessment stands; bfh-1990 remains unread.

Research link: the headline targets are Theorems A, A′, B, C and E of Skinner (2020), resting on Wan (2020), Bump–Friedberg–Hoffstein (1990) and Burungale–Skinner–Wan (2026); the changed citations supply the functional equation and root number of the quadratic twists in the nonvanishing theorem of §4.1. Rests on skinner-2020 and the README's references.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines are carried by Skinner, Annals of Mathematics 191 (2020), 329–354 (verified from the article's title page) and Bump–Friedberg–Hoffstein, Inventiones Mathematicae 102 (1990), 543–618 (venue from its DOI as the README gives it; text not read).

## Not verifiable

- The fingerprint report could not be made because the head conflicts with its target branch; the record's change kinds were not inferred.
- bfh-1990 remains settled as uncertified; its unchanged theorem was not reopened.
- Seeded targets outside the changed citation and its §4.1 use were not reopened in this incremental review.

## Source issues

- none

## For the human reviewers

- **Licence.** bsw-2026 (arXiv preprint, 2026) is unpublished; §1.2 of `TauCetiRoadmap/RankOneConverse/README.md` rests the eigenlogarithm nonvanishing on its Theorems 1.1 and 2.3. The change does not touch that section.

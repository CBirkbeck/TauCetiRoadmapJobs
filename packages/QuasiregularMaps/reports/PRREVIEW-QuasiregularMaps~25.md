# Review of QuasiregularMaps (pull request #7280 at 89e4dea)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since `61292a5`, and the current title and description accurately describe its revision of the roadmap on main. No blocking finding or small correction remains; one format note is carried forward. All automatic checks passed, and nothing new requires a human decision.

## N01 — Qualify the library names and restore the layer comment

In `TauCetiRoadmap/QuasiregularMaps/README.md`, lines 170, 581, 725, 949–957 and 1022, the bare names `minimalStretch`, `IsQuasiregularOn`, `formalDeriv`, `IsACLOn`, `IsACLpOn` and `isACLpOn_iff_exists_hasWeakFDerivOn` would be clearer with their library namespaces. In `TauCetiRoadmap/QuasiregularMaps/Suggested.lean`, the checks at lines 65 and 74 would fit under the Layer 3 comment; long added prose lines could follow the surrounding wrap. This is the previous N01, unchanged and nonblocking.

## Previous findings

The review of `61292a5` had no R findings or small corrections.

- N01 — not repaired: the same bare names remain in README §§1.1, 2.9, 3.2, 5.1 and 5.2; the two Layer 3 checks still lack their layer comment. Carried above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §5.3 Sobolev–ACL equivalence, cited by the description | On ℝ²: `diag(2,1)`, K=1,2; reflection `diag(−1,1)`, K≥1; both maps are ACL² | Diagonal: `4 ≤ 2K`, false/false at K=1, true/true at K=2. Reflection: `1 ≤ −K`, false/false. | Both directions agree | none |

The rows for untouched statements stand as in the previous review, of `61292a5`.

- Change and description: 0 folder lines changed since `61292a5`; the complete base-to-head diff retains all seven layers and section ids, replaces four admitted theorems with library checks, and removes five helper definitions, as described.
- Sources: no changed passage meets the seeded sample; one additional locator read, MartioRickmanVaisala1969 Definition 2.20 and (2.21), for §5.3 cited in the description.
- Pinned library: opened `TauCeti/Analysis/Quasiregular/Euclidean.lean:81`, `TauCeti/Analysis/Calculus/ACL/Basic.lean:454` and `TauCeti/Analysis/Calculus/ACL/OfWeakDeriv.lean:587`; the native predicates retain continuity, local integrability and the signed determinant inequality.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check; independent reruns returned `depcheck: 168 roadmaps, 1149 edges, 0 problem(s)` and `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` and the scratch copy with `#check @TauCetiRoadmap.QuasiregularMaps.isQuasiregularOn_iff_isACLpOn` passed with only the expected `sorry` warning; its sole target retains `1 ≤ K` and matches README §5.3.
- Fingerprints: all 15 previously explicit entries are unchanged; 34 explicit editorial entries replace the aggregate, with its identical note about the opening. Their own statements are unchanged; all 49 transitions are classified and read correctly.
- Scope of edits: all changed files lie in the named roadmap folders or the PR's fingerprint record; no other change remains against the merge base. `core = true` remains present.
- Filed text: none found.

Overlap check: unchanged from `61292a5`, whose audit read SobolevMapsBetweenManifolds, PlanarQuasiconformalMaps and TeichmullerGeometry; no new object or supplier citation is introduced. The linear Jacobian remains supplied by pinned Tau Ceti. The current overlap report lists no dropped cited id or conflicting merge with #6810.

Source independence: changed passages only; 0 changed roadmap passages and no changed arrangement or reused material. The unchanged §5.3 cited by the description was compared with 1 source, MartioRickmanVaisala1969 Definition 2.20; no copied prose found. The previous largest-share source remains MartioRickmanVaisala1969; contents comparison was not repeated because no layer changed.

Research link: Layers 2 and 7 state the definition under which Bonk–Heinonen (2001), Prywes (2019) and Heikkilä–Pankka (2025) bound the cohomology of closed quasiregularly elliptic manifolds, answering Gromov's question; from the README's sources and HeikkilaPankka2025 §1, pp. 1–2, read.

Scope: mainstream mathematics — Martio–Rickman–Väisälä, Ann. Acad. Sci. Fenn. Ser. A I 448 (1969), read on its title page; Prywes, Ann. of Math. 189 (2019), and Heikkilä–Pankka, Ann. of Math. 201 (2025), confirmed on the journal's article pages; Rickman, Springer Ergebnisse 26 (1993). The change adds no target or source.

## Filed text

Filed text: none found.

## Not verifiable

- The description's historical table entry “accepted, then changed” and its earlier review counts cannot be established from the folder files alone.
- Rickman1993 and Vaisala1971 remain settled as uncertified; this incremental review adds no verification of their texts.

## Source issues

- none

## For the human reviewers

- none

# Review of DehnFunctions (pull request #6801 at ad70fff)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental re-review of the unchanged folder. The title and description match the addition, and the previously outdated description of the section check is corrected. One small correction and one format note remain, neither blocking; the four previously recorded human-review points remain open.

## C01 — The branch still lacks the supplier already present on main

The citations in `TauCetiRoadmap/DehnFunctions/README.md`, line 322, resolve on main but not in this branch's tree. CoarseGeometryOfGroupsDictionary §§1.2 and 1.4 exist on main and supply the quasi-isometries and word metrics used. Bring main into the branch to make those citations resolve locally; the roadmap text needs no change. The description now explains this accurately.

## N01 — Twelve proposed names remain in code font

In `TauCetiRoadmap/DehnFunctions/README.md`, lines 101–111, 140–141, 171–172, 301–302 and 348, proposed names are explicitly marked but still use code font. Writing those proposals in prose would follow the house convention; no additional Lean declarations are requested.

## Previous findings

The preceding report had no blocking findings. Its recorded resolutions and remaining remarks were checked again:

- R01 — repaired: §2.1, lines 197–201, retains the monotonicity hypotheses for reflexivity, pointwise comparison and transitivity; the Lean transitivity signature retains `Monotone h`.
- R02 — repaired: §3.3, line 322, still cites CoarseGeometryOfGroupsDictionary §§1.2 and 1.4; both sections were reopened on main and supply what is used.
- C01 — not repaired: the supplier is still absent from the branch; carried above as C01.
- C02 — repaired: the description now says the two unresolved citations are to CoarseGeometryOfGroupsDictionary, which is on main but absent from the branch.
- N01 — not repaired: the same twelve proposed names remain in code font; carried above as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.1 presentation independence, named in the description | `P = ⟨a∣⟩`, `Q = ⟨a,b∣b⟩`; `n = 0,1,2`; comparison constant `C = 1` | `δP=(0,0,0)`, `δQ=(0,1,2)`; `Q≼P`: `(0,1,2)≤(1,2,3)`; `P≼Q`: `(0,0,0)≤(2,4,6)` | Both comparisons hold | None |

The other adversarial rows stand as in the previous review of `ad70fff`; no mathematical statement changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | CoarseGeometryOfGroupsDictionary §1.2 | Main, README line 129 | Yes | Coarse Lipschitz maps, coarse inverses, quasi-isometries and composition. |
| 3.3 | CoarseGeometryOfGroupsDictionary §1.4 | Main, README line 196 | Yes | Word metrics and independence of finite generating families. |
| 3.3 Check | QuasiIsometries §5.2 | Open pull request #6800 | Yes | Finite-index subgroup inclusion is a quasi-isometry. |

- Change checked: 0 folder lines since `ad70fff`; against the merge base, a new folder with 870 added lines and no outside-folder changes.
- PR text: title and all quoted prose compared with the head; no removed sections, removed declarations or omitted supplier changes; the generated `depends-on` block is outside this text check.
- Sources: 0 new locators or changed source passages; the previous seeded sample and its source-access limitations stand.
- Citations: all 3 supplier citations reopened; 3 nearby main-roadmap overviews read; no new ownership claim introduced.
- Full automatic gate: 12 proposed-name form hits, 2 unresolved supplier citations and a default-order absence notice; no supplier gap or other substantive failure.
- Candidate-order dependency check: `depcheck: 62 roadmaps, 220 edges, 0 problem(s)`.
- Targeted build and direct elaboration: both succeeded, each with only 16 `sorry` warnings.
- Independent `#check @name` probe: all 24 actual declarations elaborated; their signatures agree with the README and lose no required binder. The previous one-tactic results stand.

The section check returned:

```text
UNRESOLVED: TauCetiRoadmap/DehnFunctions/README.md:322: CoarseGeometryOfGroupsDictionary §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/DehnFunctions/README.md:322: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
sections: 2 finding(s) against b6636c4de357 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: the previous audit of CoarseGeometryOfGroupsDictionary, ThompsonGroupF, AsymptoticDimension, HyperbolicGroups, QuasiIsometries, RightAngledArtinGroups, GromovHyperbolicGroups and RelativelyHyperbolicGroupsAndDehnFilling stands. Quasi-isometries and word metrics belong to CoarseGeometryOfGroupsDictionary; finite-index invariance is cited from QuasiIsometries; ordinary area and Dehn functions belong here. The previously noted GromovHyperbolicGroups overlap remains for human review. No folder passage changed.

Source independence: changed passages only—0 roadmap passages compared with 0 sources this round; no layer was added, removed or reordered. The previous largest share remains clayMargalit17, 9 of 14 locators; its text and contents remain unread, so the previous wording and arrangement limitation stands.

Research link: Dehn functions as quasi-isometry invariants of finitely presented groups (Alonso 1990; Gersten 1992, 1993), behind the linear isoperimetric characterisation of hyperbolic groups and the theory of filling invariants; README references and Riley, arXiv:math/0603059, §§2.5–2.7.

Scope: mainstream mathematics — geometric group theory: Riley's chapter in Clay–Margalit (eds.), Princeton University Press 2017 (text unread), Alonso, C. R. Acad. Sci. Paris 311 (1990), Gersten, MSRI Publ. 23, Springer 1992 and LMS Lecture Notes 181, CUP 1993 (venues from Riley's bibliography, arXiv:math/0603059, where the headline theorems are stated).

## Not verifiable

- Carried forward: clayMargalit17, Office Hour 8, including the sampled locators, remains unread; the previous review found no legal copy, so neither its wording nor its table of contents was compared.
- Carried forward: gersten92 was paywalled; fox53 and gersten93 were unavailable through the permitted source service; no legal copy was found for alonso90 or lyndonSchupp77. No source was requested again.
- Carried forward: attribution of the precise lower-bound statement in §4.2 to gersten92 and the bounded-conjugator statement in §6.1 to gersten93 remains unverified.

Automatic checks set aside as false positives: the section check's two unresolved citations to CoarseGeometryOfGroupsDictionary §§1.2 and 1.4 were checked on main and both exist with the required statements; the check instead reads the older branch base.

## Source issues

- none

## For the human reviewers

- Reuse: §§1.1–1.2 and the corresponding Lean definitions repeat mathlib4 pull request 42005, `Mathlib/Geometry/Group/DehnFunction.lean`, by the same GitHub author. The README, lines 663–666, credits H. L. Su and J. Springer; the previous reuse question remains.
- Not tested: the main source, Office Hour 8 of clayMargalit17 (9 of 14 locators), could not be read, so neither the wording nor the arrangement was compared with it.
- Ownership: GromovHyperbolicGroups (open, another author) defines area in its §5.2 and proves the linear bound and its independence of the presentation there, citing neither roadmap; which of the two owns area is undecided.
- Route: the description says the proof of §3.3 is not taken from a source and has no machine check. The previous review followed the sketch and found no gap; the theorem itself is Alonso's.

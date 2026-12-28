# Review of CategoricalOperatorAlgebras (pull request #9794 at e73d0dc)
**Verdict:** accepted

**Summary.** Accepted: the folder has not changed since the previous review, and the pull request's title and description, read sentence by sentence against this head and against the folder's change from main, agree with both. There are no findings; three small corrections remain, two in text inherited from main (for a separate pull request) and one in a paragraph this pull request extends, none blocking, and no format notes. Nothing is left for a human to decide.

## C01 — Untouched text: Suggested.lean, the CA7 and CA8 entries still list operator K-theory as missing

The carrier lists of CA7 and CA8 in the module docstring of `TauCetiRoadmap/CategoricalOperatorAlgebras/Suggested.lean` (lines 42 and 48–49) say the pins have no operator K-theory. The pinned Tau Ceti defines `TauCeti.UnitizationKZero` (`TauCeti/LinearAlgebra/Matrix/ProjectionMonoid/Unitization/Basic.lean`) and `TauCeti.UnitizationKOne` (`TauCeti/Analysis/Matrix/GeneralLinearGroup/Unitization/Basic.lean`). The Cuntz–Pimsner algebra and the planar-algebra carriers are still absent, so neither headline becomes statable. A separate pull request would remove operator K-theory from the two lists. Unchanged from main; carried from the previous review.

## C02 — Untouched text: README.md, the Dependencies of CA1 and the needs line of CA2b list Subfactors sections without a section sign

`TauCetiRoadmap/CategoricalOperatorAlgebras/README.md` writes `Subfactors 1.1–1.2` in the Dependencies of CA1 (line 298) and `Subfactors 5.1, 6.1–6.4, 7.1–7.2` on the needs line of CA2b (line 617). The tools that read these lines can take an id with no sign of its own for a section of this roadmap, should it ever gain one of that number, and the supplier edge is then lost silently. A separate pull request would write `Subfactors §§1.1–1.2` and `Subfactors §§5.1, 6.1–6.4 and 7.1–7.2`. Unchanged from main; carried from the previous review.

## C03 — The Dependencies of CA2, which this pull request extends, keep an unsigned Subfactors list and two layers of PivotalSpherical without its name

The same paragraph that now names the Tau Ceti declarations for CA2e ends (lines 690–691) with "the Frobenius–Schur indicators of Layer 8 and the twist of Layer 10; Subfactors 5.1, 6.1–6.4 and 7.1–7.2". A bare "Layer 8" reads as this roadmap's own, and the unsigned list has the weakness described in C02. Both lines are main's wording and the section check resolves them today (no section of this roadmap carries those numbers), so nothing is wrong at this head; since the paragraph is being edited here anyway, it would be cheap to write `PivotalSpherical Layer 8`, `PivotalSpherical Layer 10` and `Subfactors §§5.1, 6.1–6.4 and 7.1–7.2`. This was part of the previous review's second correction.

## Previous findings

The previous review had no findings. Its two small corrections:

- C01 — not repaired: Suggested.lean lines 42 and 48–49 still read "no operator K-theory"; inherited from main, carried as C01.
- C02 — not repaired: README lines 298, 617 and 690–691 keep the unsigned Subfactors lists and bare Layers 8 and 10; carried as C02 (main's text) and C03 (the paragraph this pull request extends).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| CA7 six-term sequence, whose route cites OperatorKTheory §2.3 | X = B = ℂ, the identity correspondence; O_X = C(𝕋), J_X = ℂ | K₀(J_X)=ℤ, ι_*−[X] = 1−1 = 0; sequence gives K₀(O_X)=ℤ, K₁(O_X)=ℤ; K-theory of C(𝕋) is (ℤ,ℤ) | agree | none |
| CA2 Dependencies: the five Tau Ceti declarations named for CA2e | both pins | five named, five found (full-subcategory C*-instance, positivity iff, idempotent splitting iff, dagger monoidal class, dagger tensor functor structure) | all exist under the cited names | none |
| Overview and docstring: dagger, dagger monoidal, C*-categories present; W*-categories absent | both pins | three classes found in Tau Ceti; W*-category declarations: 0 in Mathlib, 0 in Tau Ceti | matches | none |
| CA7/CA8 carrier lists | pinned unitization K-groups | claimed absent: operator K-theory; found: K₀ and K₁ of the unitization, 2 definitions | lists out of date | C01 |

The rows for all other statements stand as in the previous review, of `e73d0dc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CA7 | OperatorKTheory §2.3 | yes, on main: "2.3 Continuity, Morita invariance and cone sequences" | yes: continuity and Morita invariance | the pull request's relabelling from K2.3; no citation changed since the previous review |

- The pull request's text: title and all six bullets of the description checked against the head. PivotalSpherical 6.1, 6.2, 11.1, 11.2 and 11.7 carry `*In Tau Ceti:*` lines (five found); its Suggested.lean drops three definitions and three theorems and adds one import, as stated; `TauCeti.leftDim_ne_zero_of_surjective` is cited and exists at the pin; for this folder, the OperatorKTheory relabelling (three places), the CA2 Dependencies, the overview sentence and the docstring's CA2a entry are as described; 0 Lean declarations changed. Fingerprint counts as stated: 16 units here, 7 in PivotalSpherical, 23 entries in the record.
- Pinned declarations opened: nine (the five of CA2's Dependencies, `TauCeti.DaggerCategory`, `TauCeti.CStarCategory`, and the two K-groups of C01).
- Automatic checks: all passed at this head, the targeted build and the supplier-gap check included; none set aside. Dependency check rerun: `depcheck: 168 roadmaps, 1152 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against ce70b86c106c (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: exit 0, no output, no warning; the file declares nothing, so there is no signature or one-tactic probe to make.
- Fingerprints: the 16 units of this folder are recorded editorial and read so; the overview sentence, the CA2 inputs and the CA7 label change alter no hypothesis or conclusion. No layer, heading or item removed, retitled or added against the merge base. `core = true` is present.
- Changes outside the folder: only PivotalSpherical (the pull request's own, reviewed separately) and the pull request's fingerprint record.
- Seeded sample: no target fell in changed passages (none changed). Filed text: none found.

Overlap check: read Subfactors, PivotalSpherical and QuantumGroups; nothing new shared. Subfactors owns the subfactor and planar inputs, PivotalSpherical the pivotal structures and universal grading group; as in the previous review. Two other open revisions of this folder conflict with this head and one merges cleanly; the description's merge-order paragraph says the second to merge is rebased on the first.

Source independence: changed passages only — none changed since the previous review, so no passage was compared again; locator shares and arrangement not recounted (no layer added, removed or reordered).

Research link: the changed text serves CA7 (Katsura's six-term sequence for C*-correspondences, J. Funct. Anal. 2004) and CA2e, within the roadmap's programme on Penneys's unitary dual functors (2020), Q-system completion (Chen–Hernández Palomares–Jones–Penneys 2021) and planar-algebra C*-towers (Hartglass–Penneys 2014); rests on the README and Katsura's text as read.

Scope: mainstream mathematics — the change adds no section, target or source. The roadmap's sources include Katsura, J. Funct. Anal. 217 (2004), 366–401, and Penneys, Higher Structures 4 (2020), 22–56; both venues were verified from their Crossref records. Neither author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- none within this incremental review.

## Source issues

- none

## For the human reviewers

- none

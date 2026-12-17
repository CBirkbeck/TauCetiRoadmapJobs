# Review of HyperkahlerAndQuaternionKahlerGeometryDictionary (pull request #6774 at dcb1c3c)
**Verdict:** accepted

**Summary.** Accepted: the two changed lines of the folder repair the one open point about it (the definition of a hyperkähler structure is now cited at Hit92 §1.1, where Hitchin states it), and the title and description, read against this head for the first time, are right except for one clause. There is no finding and one small correction, on the description's validation sentence; it does not block. One question (five works cited without their text) is left to the human reviewers, as before.

## C01 — The description's validation sentence says the diff outside the folder has no path, while the pull request also changes `TauCetiRoadmap/RealSemisimpleLieGroups/README.md`

The validation sentence of the description counts zero paths changed outside the roadmap folder, so a reader expects the pull request to touch one folder only. Against its base the change has four files: the three of this roadmap's folder and `TauCetiRoadmap/RealSemisimpleLieGroups/README.md` (91 lines added: §5.8 and four lines in that README's Ordering paragraph, consumers and supplier contracts). The paragraph "Supplier additions" two paragraphs earlier describes that change correctly, so the two sentences of the description disagree. The clause would read: "outside the roadmap folder the diff changes only `TauCetiRoadmap/RealSemisimpleLieGroups/README.md`, where it adds §5.8 and the lines of its own lists named above".

## Deferred findings

- D01 — resolved: the description's merge-order block now reads "#6314 (LengthSpacesAndPointedLimitsDictionary) → this pull request (#6774)" and names no roadmap that is on main.

## Previous findings

The previous report had no finding (R); its small corrections and format note are accounted for here.

- C01 — repaired: §1.1 (README line 249) and the docstring of `IsHyperkahler` now read "CVZ24, Definition 1.1 …; Hit92 §1.1"; the citations of Hit92 §2.1 for I_u (§1.3) are unchanged and right.
- C02 — repaired (it was deferred as D01): the merge-order block lists only #6314 before this pull request; the task list above it names #6314 alone.
- N01 — repaired: RealSemisimpleLieGroups `## Downstream consumers` now says "HyperkahlerAndQuaternionKahlerGeometryDictionary §6.2 uses §5.6 and §5.8 for quaternionic hyperbolic space and its quotients", which is what §6.2's *Needs:* line cites.

## Verified sound

| target | test | computed | verdict |
|---|---|---|---|
| 1.1 `IsHyperkahler` against Hit92 §1.1 (Hit92 line 43) | Hitchin's identities I² = J² = K² = IJK = −1 against the README's IJ = K; the triple (I, J, −K) | IJK = −1 and K² = −1 give IJ = −K⁻¹ = K; for (I, J, −K): IJ(−K) = −K² = +1 ≠ −1, excluded on both sides | agrees |
| 1.1 locator | Hit92 section numbering | §1 opens with 1.1 (line 28); the definition (lines 43–46) stands before 1.2 (line 51); 2.1 (line 154) only recalls it | supported |
| 1.1 Ricci-flat and closed triples (Lean, unchanged statements whose docstring neighbours the change) | elaboration | four `sorry` warnings at lines 123, 140, 168, 241; no error | consistent |

The rows for the untouched statements stand as in the previous review, of `4c4ca03`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ComplexKahlerGeometry §1.3 | yes (main) | yes | type calculus, Nijenhuis tensor and eigenbundles |
| 1.1 | ComplexKahlerGeometry §6.1 | yes (main) | yes | local Kähler identities; the Kähler condition the equivalence refers to |

- Source locators checked against the text: 1 (Hit92 §1.1), found; Hit92's venue read from its Numdam title page (Astérisque 206 (1992), Séminaire Bourbaki exp. 748, pp. 137–166).
- Library declarations opened at the pin: `TauCeti.SmoothAlmostComplexStructure.hom_eq_zero_iff_isClosed_and_nijenhuis_eq_zero` (Tau Ceti, Geometry/Symplectic/Manifold/Kahler/Connection.lean), named in the changed docstring; present.
- Cross-roadmap citations resolved: ComplexKahlerGeometry §1.3, §6.1 on main; RealSemisimpleLieGroups §5.6 (main) and §5.8 (added by this pull request, present at this head); LengthSpacesAndPointedLimitsDictionary §3.1, §3.5 at the head of its open pull request.
- Description against the head: summary block and prose read sentence by sentence; the four Lean headlines it lists are the four theorems of `Suggested.lean`; the lines it says RealSemisimpleLieGroups gains (§5.8, an Ordering clause, a consumer sentence, Mathlib and Tau Ceti contract entries) are exactly the 91 added lines; one clause wrong (C01).
- Changes outside the two folders of this pull request: none.
- Dependency check: `depcheck: 40 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed (every counter 0); elaboration of `Suggested.lean`: `sorry` the only warning.

Overlap check: read HamiltonianReduction, SmoothBundlesConnections, ComplexKahlerGeometry; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only; 2 passages (the citation in §1.1 and in the docstring of `IsHyperkahler`) compared with 1 source (Hit92), none shared; the change adds no layer, so the arrangement was not compared again (previous review: largest share SZ24, 31 of 161 source mentions, independent).

Research link: the vocabulary of Sun–Zhang's classification of gravitational instantons (SZ24, Theorem 1.2), the Chen–Viaclovsky–Zhang Torelli theorems (CVZ24, Theorems 1.5, 1.10), Kottke–Rochon's L²-cohomology of Nakajima and monopole metrics (KR24, Theorems 4.5, 6.5) and Humbert's entropy rigidity (Hum26 §2.3); rests on the README's Downstream consumers and the sources read.

Scope: mainstream mathematics — differential geometry; Hitchin, Astérisque 206 (1992) (Numdam title page); Chen–Viaclovsky–Zhang, Duke Math. J. 173 (2024), and Freed, Comm. Math. Phys. 203 (1999) (arXiv journal references); Sun–Zhang, arXiv record "to appear in Acta Mathematica". No cited author matches the pull request's author.

## Not verifiable

- HKLR87, Sal82, Bes87, Nak99, AH88: paywalled, cited by locator only, as the README's References say; none is touched by the change.
- The volume and year of SZ24 in Acta Math. (232 (2024) in the README): the arXiv record says only that the paper is to appear there; the publisher's page was not read.

Automatic checks set aside as false positives: the citation search listed three Lean names as found nowhere (`ADHMData.eq_one_of_unitaryAction_eq`, `ADHMData.realMoment`, `IsHyperkahler.ricciTensor_eq_zero`); they are this roadmap's own declarations in `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- Five works (HKLR87, Sal82, Bes87, Nak99, AH88) are cited by locator without their text; the README's References say so. Each supports a result the roadmap does not state or stands beside an open source giving the same statement.

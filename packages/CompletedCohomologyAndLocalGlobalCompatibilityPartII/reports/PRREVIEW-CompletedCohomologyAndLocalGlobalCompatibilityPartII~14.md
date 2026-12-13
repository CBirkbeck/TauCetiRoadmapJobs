# Review of CompletedCohomologyAndLocalGlobalCompatibilityPartII (pull request #5277 at e12f7ae)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `d686040`, so this round reads the pull request's title and description, as they stand now, against the head. No finding and no small correction: the paragraph on this roadmap's declarations, miscounted at the previous round, is now right. One format note is carried over and one question for the author; neither blocks, and nothing is left for a human to decide.

## N01 — The Mathlib and Tau Ceti contracts give line numbers of library files

The contracts "From Mathlib" and "From Tau Ceti" (lines 525–534) give line numbers after declaration names, for example "`Mathlib/RingTheory/Smooth/Basic.lean`, line 290". These drift with the next library commit; the declaration's name and file alone suffice.

## Questions for the author

- In §3.6(b) and §6.4 the tame clause says `ψ|U_E^{m+1}=θ|U_E^{m+1}`. Under which reciprocity map is `W_E^ab` identified with `E^×` there: the geometric one of the Conventions? EP Proposition 3.19 does not say, and Bushnell–Henniart's paper, which its proof cites, is not among the texts available here. The point sets of §§6.4–6.5 do not depend on the answer.

## Deferred findings

- D01 — stands

## Previous findings

- The previous report had no finding (no R item).
- C01 (description: "the other eight declarations") — repaired: the description now reads "The other ten declarations … §§5.13–5.15 (§5.13 for two), … NoncommutativeAndEquivariantIwasawa §0.18 and SmoothRepresentationsOfLocalGroups §SR.5.4", and cites §R2.14 separately as on `main`.
- C02 (two adders of §SR.5.4) — not repaired: deferred (D01).
- N01 (line numbers of library files) — not repaired: "`Algebra.FormallySmooth.iff_split_injection` in `Mathlib/RingTheory/Smooth/Basic.lean`, line 290" stands. Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Title: "Close 37 declared supplier gaps"; description: "37 gap declarations become ordinary citations: 25 … 4 … 1 … 7" | the four classes summed | 25+4+1+7=37; title 37 | Agree | none |
| Description: "closes every declaration of …PartII, thirteen in all" | slugs in the README at the merge base and at the head | merge base: 13 distinct slugs; head: 0 tokens, 0 "must provide" lines | True | none |
| Description: "The other ten declarations" with its list of sections | 13 minus the 3 stated in the consumer; slugs per named unit | 13−3=10; §5.13 (2), §5.14, §5.15, §4.8, §4.9, §1.26, §2.54, §0.18, §SR.5.4: 2+8=10 | True | none (previous C01 repaired) |
| Description: "35 new units in 16 supplier roadmaps" (the table; this folder's suppliers among them) | units per row of the table | 1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1=35; 16 rows | True | none |
| Description: §2.3 cites AdicSpacesPartV §§1.1, 1.3–1.4; §5.2 cites §2.3 with §R2.14; "line-number locators into source extractions become printed ones" | the `*Needs:*` lines at the head; a search for "line N" | §2.3 needs: "AdicSpacesPartIII §§R2.9, R2.14; AdicSpacesPartV §§1.1, 1.3, 1.4"; §5.2 needs has "§R2.14; §2.3"; "line N" only after library files (N01) | True | none |
| AdicSpacesPartIII §R2.14 as the description states it (points of `(Spf A)^rig` = maximal ideals of `A[1/ϖ]`) | `A=O[[x]]/(x²−ϖ²)` | maximal ideals of `A[1/ϖ]`: (x−ϖ), (x+ϖ), 2; points of the fibre: ±ϖ, 2 | Holds | none |

The rows for untouched statements stand as in the previous review, of `d686040`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§3.1, 3.3, 3.5 | CompletedCohomologyAndLocalGlobalCompatibility §5.13 | yes, at this head | yes: formal properties of capture | folder unchanged; opened for the description |
| §3.3 | NoncommutativeAndEquivariantIwasawa §0.18 | yes, at this head | yes: `O[[H]]`, `k[[H]]` domains for torsion-free H | as above |
| §§2.3, 5.2, 6.1 | AdicSpacesPartIII §R2.14 | yes, on `main` | yes: points of `(Spf A)^rig` | on `main`; this pull request does not change that folder |
| §2.3 | AdicSpacesPartV §§1.1, 1.3, 1.4 | yes, on `main` | yes: normalization, connected and irreducible components | as the previous review |

No section of the folder changed; the other rows of this table stand as in the previous review, of `d686040`.

- Folder diff since `d686040`: 0 lines; against the merge base: no heading, layer or Lean declaration removed; headings added §2.3, §3.6, "From TauCetiRoadmap.AdicSpacesPartV".
- Supplier sections the description names for this roadmap, opened at this head or on `main`: 10 units present (§§5.13, 5.14, 5.15; §§4.8, 4.9; §1.26; §2.54; §0.18; §SR.5.4; §R2.14), each cited by the README (§§4.8–4.9 as a range).
- Description read in full on the pull request (the copy supplied was cut in "Notes for review"): the remaining notes on this roadmap (§3.6 from Emerton–Paškūnas §§2–3; the merged addition of §R2.14; the second adder of §SR.5.4) agree with the head.
- Source locators read this round: 0 (no passage changed; the seeded sample stands as in the earlier full review).
- Automatic checks: all passed on this folder. Dependency check output: `depcheck: 36 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/CompletedCohomologyAndLocalGlobalCompatibilityPartII/Suggested.lean` (no declaration; the docstring names the headlines as not statable): exit 0, no messages.
- Changes outside the roadmap folders the pull request names as its own: none.

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, HilbertModularVarietiesAndShimuraCurvesPartII, PotentialAutomorphyInfrastructurePartII; nothing shared beyond what the previous reviews record (the component comparison of `(Spf A)^rig` is stated only here, §2.3). The other open pull request changing this folder merges cleanly with this one.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared this round; largest share EP, roughly 55 of 140 locators, as in the previous review; no layer added, removed or reordered, so contents not compared again.

Research link: Layers 4–6 state the local faithfulness and density theorems of Böckle–Iyengar–Paškūnas (2023) and Emerton–Paškūnas (2020), and the all-prime crystalline density of Böckle–Iyengar–Paškūnas (2022); §3.6 is the pair of capture families of Emerton–Paškūnas §§3.3–3.4. Rests on the README summary and EP §§2–3.

## Not verifiable

- The tame clause of EP Proposition 3.19 rests on Bushnell–Henniart's paper on the essentially tame correspondence, which is not among the cached texts (see the question above).
- The description's statements about other roadmap folders were checked only for their counts (37 declarations, 35 units, 16 suppliers); each folder has its own review.

## Source issues

- none

## For the human reviewers

- none

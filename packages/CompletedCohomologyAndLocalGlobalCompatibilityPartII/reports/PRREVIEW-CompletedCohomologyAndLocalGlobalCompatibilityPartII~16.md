# Review of CompletedCohomologyAndLocalGlobalCompatibilityPartII (pull request #5277 at dee488e)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `e12f7ae`, so this round reads the pull request's title and description, which now count 47 declarations instead of 37, against the head. Every count in them was recomputed and agrees, and what they say about this roadmap is what the head shows; there is no finding and no small correction. One format note is carried over and one question for the author; neither blocks, and nothing is left for a human to decide.

## N01 — The Mathlib and Tau Ceti contracts give line numbers of library files

The contracts "From Mathlib" and "From Tau Ceti" (lines 525–534) give line numbers after declaration names, for example "`Mathlib/RingTheory/Smooth/Basic.lean`, line 290". These drift with the next library commit; the declaration's name and file alone suffice.

## Questions for the author

- In §3.6(b) and §6.4 the tame clause says `ψ|U_E^{m+1}=θ|U_E^{m+1}`. Under which reciprocity map is `W_E^ab` identified with `E^×` there: the geometric one of the Conventions? EP Proposition 3.19 does not say, and Bushnell–Henniart's paper, which its proof cites, is not among the texts available here. The point sets of §§6.4–6.5 do not depend on the answer.

## Deferred findings

- D01 — stands

## Previous findings

- The previous report had no finding (no R item).
- N01 (line numbers of library files) — not repaired: "`Algebra.FormallySmooth.iff_split_injection` in `Mathlib/RingTheory/Smooth/Basic.lean`, line 290" stands. Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Title: "Close 47 declared supplier gaps"; description: "47 gap declarations become ordinary citations: 25 … 4 … 1 … 17" | the four classes summed; distinct slugs at the merge base absent at the head, per README | 25+4+1+17=47; slugs closed: 12+2+13+3+3+4+8+2=47 | Agree | none |
| Description: "Citations in 8 consumer roadmaps" | READMEs that lose at least one slug | 8 (ArithmeticKTheoryPartII, ArithmeticLocallySymmetricSpacesPartII, this roadmap, EllipticCurveModularityPartII, EllipticCurveModularityTotallyReal, InertAnticyclotomicCMMainConjecture, IntegralIwasawaTheoryPartII, ModpRepresentationsOfGL2OverLocalFields) | True | none |
| Description: "closes every declaration of …PartII, thirteen in all"; "keeps no declaration" | slugs in this README at the merge base and at the head | merge base: 13 distinct slugs; head: 0 tokens, 0 "must provide" lines | True | none |
| Description: "Of the 17 stated in a consumer, 3 are …PartII's"; "The other ten declarations" | the 17 by consumer; 13 minus 3; slugs per named unit | 3+1+2+1+10=17; 13−3=10; §5.13 (2), §5.14, §5.15, §4.8, §4.9, §1.26, §2.54, §0.18, §SR.5.4: 2+8=10 | True | none |
| Description: "35 new units in 16 supplier roadmaps"; "README files (24) and four Lean files" | units per row of the table; files the pull request changes | 1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1=35, 16 rows; 24 README files, 4 `Suggested.lean`, 28 files in all | True | none |
| Description: "8 more declarations now have their statement; seven keep their token"; "These 13 stay declared" | the consumers listed; rows of the table | 4+2+1=7, plus 1 closed on `main` = 8; 13 rows | True | none |
| NoncommutativeAndEquivariantIwasawa §0.18, cited by §3.3 and named in the description (`O[[H]]` a domain for torsion-free H) | H=ℤ_p; H=ℤ/p (torsion, excluded) | `O[[ℤ_p]]≅O[[T]]`, a domain; `O[ℤ/p]`: `(x−1)(1+x+…+x^{p−1})=0`, both factors nonzero | Holds; hypothesis needed | none |

The rows for untouched statements stand as in the previous review, of `e12f7ae`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§3.1, 3.3, 3.5 | CompletedCohomologyAndLocalGlobalCompatibility §5.13 | yes, at this head | yes: formal properties of capture | folder unchanged; opened for the description |
| §3.3 | NoncommutativeAndEquivariantIwasawa §0.18 | yes, at this head | yes: `O[[H]]`, `k[[H]]` domains for torsion-free H | as above |
| §6.3 | SmoothRepresentationsOfLocalGroups §SR.5.4 | yes, at this head | yes: K-types of inertial types | second adder of the id: D01 |
| §§2.3, 5.2, 6.1 | AdicSpacesPartIII §R2.14 | yes, on `main` | yes: points of `(Spf A)^rig` | this pull request does not change that folder |
| §2.3 | AdicSpacesPartV §§1.1, 1.3, 1.4 | yes, on `main` | yes: normalization, connected and irreducible components | as the previous review |

No section of the folder changed; the other rows of this table stand as in the previous review, of `e12f7ae`.

- Folder diff since `e12f7ae`: 0 lines; against the merge base: no heading, layer or Lean declaration removed; headings added §2.3, §3.6, "From TauCetiRoadmap.AdicSpacesPartV".
- Supplier sections the description names for this roadmap, opened at this head or on `main`: 10 units present (§§5.13, 5.14, 5.15; §§4.8, 4.9; §1.26; §2.54; §0.18; §SR.5.4; §R2.14), each cited by the README; the `*Needs:*` lines of §2.3 and §5.2 read as the description says.
- Files changed outside the folder since `e12f7ae`: the READMEs of ArithmeticKTheoryPartII and EllipticCurveModularityTotallyReal, both the pull request's own folders; this README cites neither.
- Source locators read this round: 0 (no passage changed; the seeded sample stands as in the earlier full review).
- Automatic checks: all passed on this folder. Dependency check output: `depcheck: 36 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/CompletedCohomologyAndLocalGlobalCompatibilityPartII/Suggested.lean` (no declaration; the docstring names the headlines as not statable): exit 0, no messages.
- Changes outside the roadmap folders the pull request names as its own: none.

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, HilbertModularVarietiesAndShimuraCurvesPartII, PotentialAutomorphyInfrastructurePartII; nothing shared beyond what the previous reviews record (the component comparison of `(Spf A)^rig` is stated only here, §2.3). The other open pull request changing this folder merges cleanly with this one.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared this round; largest share EP, roughly 55 of 140 locators, as in the previous review; no layer added, removed or reordered, so contents not compared again.

Research link: Layers 4–6 state the local faithfulness and density theorems of Böckle–Iyengar–Paškūnas (2023) and Emerton–Paškūnas (2020), and the all-prime crystalline density of Böckle–Iyengar–Paškūnas (2022); §3.6 is the pair of capture families of Emerton–Paškūnas §§3.3–3.4. Rests on the README summary and EP §§2–3.

## Not verifiable

- The tame clause of EP Proposition 3.19 rests on Bushnell–Henniart's paper on the essentially tame correspondence, which is not among the cached texts (see the question above).
- The description was read as supplied, which is cut inside "Notes for review"; what follows the cut was not read this round.
- The description's statements about other roadmap folders were checked only for their counts (47 declarations, 35 units, 16 suppliers, 8 consumers, 13 left declared); each folder has its own review.

## Source issues

- none

## For the human reviewers

- none

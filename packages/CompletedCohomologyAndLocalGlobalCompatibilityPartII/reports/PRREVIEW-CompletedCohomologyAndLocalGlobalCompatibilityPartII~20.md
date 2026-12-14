# Review of CompletedCohomologyAndLocalGlobalCompatibilityPartII (pull request #5277 at 6dc83a9)

**Verdict:** accepted

**Summary.** An incremental re-review: the roadmap folder has not changed since the head the previous review accepted, and this round read the pull request's title and description against this head. Every sentence they write about this roadmap was recomputed and holds, so there is no finding and no small correction. One format note is carried over and one question for the author. Nothing is left for a human to decide.

## N01 — The Mathlib and Tau Ceti contracts give line numbers of library files

The contracts "From Mathlib" and "From Tau Ceti" (lines 525–534) give line numbers after declaration names, for example "`FaithfulSMul` in `Mathlib/Algebra/Group/Action/Faithful.lean`, line 47". These drift with the next library commit; the declaration's name and file alone suffice.

## Questions for the author

- In §3.6(b) and §6.4 the tame clause says `ψ|U_E^{m+1}=θ|U_E^{m+1}`. Under which reciprocity map is `W_E^ab` identified with `E^×` there: the geometric one of the Conventions? EP Proposition 3.19 does not say, and Bushnell–Henniart's paper, which its proof cites, is not among the texts available here. The point sets of §§6.4–6.5 do not depend on the answer.

## Deferred findings

- D01 — stands

## Previous findings

- The previous report had no finding (no R item).
- N01 (line numbers of library files) — not repaired: "`FaithfulSMul` in `Mathlib/Algebra/Group/Action/Faithful.lean`, line 47" stands. Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.3 (cited by the description): components of `(Spf A)^rig` are the images of the `(Spf A_j^ν)^rig`, distinct j distinct | A=O[[x]]/(x(x−ϖ)), torsion free, local | minimal primes (x), (x−ϖ); A_j^ν=O twice; generic fibre the points 0 and ϖ of the open disc: 2 components = 2 primes; Spf A connected: 1 | Holds; counting components of Spf A would give 1 | none |
| §2.3, torsion-freeness | A=O×k, as in its Check | A^ν=O×k; (Spf k)^rig empty; (Spf A)^rig one point: 1 component against 2 factors | Fails without the hypothesis, as the Check says | none |
| Description: "closes every declaration of CompletedCohomologyAndLocalGlobalCompatibilityPartII, thirteen in all", ten cited and three stated | distinct `gap:` slugs at the merge base and at the head | base 13 slugs, 12 "must provide" contracts' suppliers read; head 0 tokens, 0 contracts; 10 = 9 units with §5.13 for capture-formalism and projective-products; 3 = §2.3, §3.6 | Agrees | none |

The rows for untouched statements stand as in the previous review, of `3d2f4bb`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 | AdicSpacesPartIII §§R2.9, R2.14 | yes, on `main` | yes: R2.14 is the point comparison for affine objects of `FS_R` (de Jong, Lemma 7.1.9) | the folder is unchanged; row for the section the description cites |
| §2.3 | AdicSpacesPartV §§1.1, 1.3, 1.4 | yes, on `main` | yes: normalization, connected components, irreducible components as their images | AdicSpacesPartV is not changed by this pull request, as the description says |

- Folder diff since `3d2f4bb`: 0 lines. Against the merge base: 126 insertions, 101 deletions in `README.md`; headings added §2.3, §3.6 and the contract "From TauCetiRoadmap.AdicSpacesPartV"; none removed; no layer removed, retitled or added; no Lean declaration changed.
- The pull request's text against this head, for what it says of this roadmap: the nine supplier units it names (CompletedCohomologyAndLocalGlobalCompatibility §§5.13–5.15, DeformationAndDerivedPatchingAlgebra §§4.8–4.9, LocalGaloisDeformationRings §1.26, ModularityAndLanglandsExtensions §2.54, NoncommutativeAndEquivariantIwasawa §0.18, SmoothRepresentationsOfLocalGroups §SR.5.4) each exist as headings at this head and are cited by the README; AdicSpacesPartIII §R2.14 is on `main`; §2.3 cites CON Theorem 2.3.1 and AdicSpacesPartV §§1.1, 1.3–1.4 and says it belongs at the end of AdicSpacesPartV Layer 1; the `*Needs:*` line of §5.2 lists §2.3 and §R2.14; the two type gaps were declared on SmoothRepresentationsOfLocalGroups at the base and are §3.6 now; source locators by extraction line: 102 at the base, 0 at the head. "README files (24) and eight Lean files": 24 and 8 counted. No sentence is contradicted and no change to this folder is left unstated.
- Cross-roadmap citations resolved this round: 11 section ids (the nine units, §R2.14, AdicSpacesPartV §§1.1/1.3/1.4); the citation resolver finds every citation of the README.
- Source locators read this round: 0 (no passage changed; the seeded sample stands as in the earlier full review).
- Automatic checks: all passed. Dependency check output: `depcheck: 29 roadmaps, 133 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/CompletedCohomologyAndLocalGlobalCompatibilityPartII/Suggested.lean` (no declaration; the docstring names the seven headlines as not statable and what each lacks): exit 0, no messages.
- Changes outside the roadmap folders the pull request names as its own: none (the three-dot diff against `main`, those folders excluded, is empty).

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, HilbertModularVarietiesAndShimuraCurvesPartII, PotentialAutomorphyInfrastructurePartII; nothing shared beyond what the previous reviews record (the component comparison of `(Spf A)^rig` is stated only here, §2.3). The other open pull request changing this folder merges cleanly with this one. SmoothRepresentationsOfLocalGroups §SR.5.4 is added by two open pull requests: the second to merge renumbers its addition and its citations (D01).

Source independence: changed passages only; 0 passages compared (the folder did not change), none shared; largest share EP, roughly 55 of 140 locators, as in the previous review; no layer added, removed or reordered, so contents not compared again.

Research link: Layers 4–6 state the local faithfulness and density theorems of Böckle–Iyengar–Paškūnas (2023) and Emerton–Paškūnas (2020), and the all-prime crystalline density of Böckle–Iyengar–Paškūnas (2022); §3.6 is the pair of capture families of Emerton–Paškūnas §§3.3–3.4. Rests on the README summary and EP §§2–3.

## Not verifiable

- The tame clause of EP Proposition 3.19 rests on Bushnell–Henniart's paper on the essentially tame correspondence, which is not among the cached texts (see the question above).
- The description was read as supplied, which is cut inside "Notes for review"; what follows the cut was not read this round.
- The title's total of 45 and the description's statements about other roadmap folders were not recomputed beyond the file counts and this roadmap's share (13); each folder has its own review.

## Source issues

- none

## For the human reviewers

- none

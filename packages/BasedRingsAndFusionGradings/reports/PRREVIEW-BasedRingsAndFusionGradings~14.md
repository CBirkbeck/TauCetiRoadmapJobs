# Review of BasedRingsAndFusionGradings (pull request #6418 at c6b93de)

**Verdict:** accepted

**Summary.** Accepted: the metadata correction is repaired, and this incremental review found no new defect. There are no findings, small corrections or format notes; the automatic checks pass and fresh Lean elaboration succeeds with only `sorry` warnings. The previous three matters for human consideration remain.

## Previous findings

The review of `158e1d9` had no blocking findings.

- C01 — repaired: `TauCetiRoadmap/BasedRingsAndFusionGradings/metadata.toml`, line 2, now says `core = true`, correctly designating this algebra roadmap.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §4.2 formal codegrees, cited by the current description's ModularDataClassificationCertificates comparison | ℤ[S₃], standard two-dimensional E; c=(123); matrices c=[[0,−1],[1,−1]], s=[[0,1],[1,0]] | z_E=2e−c−c² acts by 3I₂; trivial/sign actions=0; f_E=3; Casimir=6I₂=dim(E)f_E I₂ | Positive integral codegree and both vanishing comparisons agree | none |

The rows for untouched statements stand as in the previous review, of `158e1d9`.

- Change checked: 1 metadata line since `158e1d9`; README and all 27 Lean declarations unchanged; no new section, target or source; no folder fingerprint transition.
- Description and scope: the new core-designation sentence agrees with line 2; the addition claim, 16 targets and §4.2 numerical-comparison ownership agree with the head; the merge-base diff has no changes outside the ten authorized folders and fingerprint record.
- Citations resolved: FiniteTensorAndExactModuleCategories §§0.1–0.2, 0.5, 1.1–1.2 and 2.1 retain the supplier statements; ModularDataClassificationCertificates §3.3.5 still consumes this roadmap's §4.2. No changed section has a supplier citation requiring a new citation-table row.
- Pinned interfaces: read all 27 supplied elaborated signatures; no lost binder found. Reopened TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Character.lean:124, :193, :200 and TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean:128 after the Tau Ceti pin advanced to `9843f4f`.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check; none set aside. Fresh `lake env lean` elaboration of `TauCetiRoadmap/BasedRingsAndFusionGradings/Suggested.lean` exited 0 with 14 `sorry` warnings only.
- Dependency check output: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against 6fe03b714302 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Filed text: none found.

Overlap check: the prior ownership audit stands for FusionCategoriesOverArbitraryFields, PivotalSpherical, TensorMoritaAndCentres, BraidedFusionAndModularData and FusionArithmeticAndLifting; categorical cyclotomic characters belong to BraidedFusionAndModularData §4.7 and abstract formal codegrees to this roadmap §4.2. The current overlap report lists no conflicting revision or dropped cited id; the metadata change alters no ownership.

Source independence: changed passages only; 0 mathematical prose passages changed, 0 new source comparisons. Largest share remains EGNO, 10 of 16 section source lines. No layer was added, removed or reordered; the previous arrangement comparison stands.

Research link: the ring-level theory behind Gelaki–Nikshych 2008 (universal grading, central series, Theorems 4.16 and 5.2, read) and Ostrik 2009 (formal codegrees), as collected in Etingof–Gelaki–Nikshych–Ostrik 2015, Chapter 3; BraidedFusionAndModularData §4.7 uses §§4.1–4.2 for the cyclotomic character theorem. Rests on the README's references and those texts.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205, 2015 (title page read) and Gelaki–Nikshych, Advances in Mathematics 217 (2008) (arXiv record read); Ostrik's venue, Math. Res. Lett. 16 (2009), is as the README gives it. No cited work is by the pull request's author.

## Not verifiable

- The description's historical “35 direct edges” count was not reproduced; the fresh dependency check reports 1166 edges across 169 roadmaps and no problem.
- The previous review used the README's specified Gelaki–Nikshych arXiv v2 numbering, not the journal version; no new source passage required checking.
- The previous review did not confirm Ostrik's publication venue from the publisher; this metadata-only round leaves that verification unchanged.

## Source issues

- none

## For the human reviewers

- Scope/licence: ten of the sixteen section source lines are to one textbook (EGNO, read from an author's page carrying the AMS notice).
- Arrangement: Layers 1–4 follow the order of EGNO §§3.2–3.7 with two merges; judged independent because the *Needs:* lines force Layers 0–3; the place of Layer 4 is not forced.
- Scope: §§0.3 and 2.3 (README lines 44 and 100) state "derived" generalisations that no cited source states (dual-positive rings; the module bound without duality). Their proofs were checked in an earlier review, but no refereed statement backs them; they are auxiliary, not headline targets.

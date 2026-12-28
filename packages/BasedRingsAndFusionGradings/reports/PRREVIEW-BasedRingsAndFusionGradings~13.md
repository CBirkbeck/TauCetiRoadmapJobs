# Review of BasedRingsAndFusionGradings (pull request #6418 at 158e1d9)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains, and the current title and description agree with this roadmap's addition and contents. The folder is unchanged since `831061e`; the dependency and section checks pass, and `Suggested.lean` elaborates with only `sorry` warnings. There is one small correction to the metadata and no format note. The three previous questions for human reviewers remain.

## C01 — The algebra roadmap needs its core designation

Workers choosing core roadmaps will skip this folder: `TauCetiRoadmap/BasedRingsAndFusionGradings/metadata.toml`, line 1, contains only `topic = "math.QA"`. Its targets are based-ring algebra, positive modules and gradings, which fall within the repository's core algebra area. Add `core = true` after the topic.

## Previous findings

The review of `831061e` had no findings, small corrections or format notes; none requires a repair check.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §4.2 formal-codegree integrality, cited in the description's ModularDataClassificationCertificates comparison | ℤ[C₃], trivial E; g³=1; nontrivial character g↦ω, ω²+ω+1=0 | z_E=1+g+g²; trivial action 3; nontrivial action 1+ω+ω²=0; f_E=3; Casimir=3=dim(E)f_E | Positive algebraic integer; vanishing on inequivalent characters agrees | none |

The rows for untouched statements stand as in the previous review, of `831061e`.

- Change checked: 0 folder lines since `831061e`; 449 added lines against the PR base, 16 numbered targets, no removed headings or declarations; no changes outside the ten authorized folders and the authorized fingerprint record.
- Description checked: the addition claim, 16-target count, §0.3 control and §1.2 inverse/support qualifications agree with README lines 38–48 and 62–72; no correction to the title or description is needed for this folder.
- Cross-roadmap text resolved at this head: ModularDataClassificationCertificates §3.3.5 → §4.2; FusionArithmeticAndLifting §0.4 → §§3.5–3.6; BraidedFusionWittAndCores §4.3 → §3.3; BraidedFusionAndModularData §§4.4–4.7 → §§1.2, 3.1–3.2, 3.4, 4.1–4.2. FiniteTensorAndExactModuleCategories §§0.1–0.2, 0.5, 1.1–1.2 and 2.1 retain the cited supplier statements.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check; none set aside. Fresh `lake env lean` elaboration of `TauCetiRoadmap/BasedRingsAndFusionGradings/Suggested.lean` exited successfully with 14 `sorry` warnings only; the library pins are unchanged since `831061e`.
- Dependency check output: `depcheck: 167 roadmaps, 1132 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Filed text: none found.

Overlap check: the unchanged ownership audit of `831061e` stands for FusionCategoriesOverArbitraryFields, PivotalSpherical, TensorMoritaAndCentres, BraidedFusionAndModularData and FusionArithmeticAndLifting; categorical cyclotomic characters belong to BraidedFusionAndModularData §4.7 and abstract formal codegrees to this roadmap §4.2. The current overlap check reports no conflicting revision or dropped cited id.

Source independence: changed passages only; 0 roadmap passages changed, so 0 new source comparisons. Largest share remains EGNO, 10 of 16 section source lines. No layer was added, removed or reordered; the earlier arrangement comparison stands.

Research link: the ring-level theory behind Gelaki–Nikshych 2008 (universal grading, central series, Theorems 4.16 and 5.2, read) and Ostrik 2009 (formal codegrees), as collected in Etingof–Gelaki–Nikshych–Ostrik 2015, Chapter 3; BraidedFusionAndModularData §4.7 uses §§4.1–4.2 for the cyclotomic character theorem. Rests on the README's references and those texts.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205, 2015 (title page read) and Gelaki–Nikshych, Advances in Mathematics 217 (2008) (arXiv record read); Ostrik's venue, Math. Res. Lett. 16 (2009), is as the README gives it. No cited work is by the pull request's author.

## Not verifiable

- The description's historical “35 direct edges” count was not reproduced; the fresh dependency check reports 1132 edges across 167 roadmaps and no problem.
- The previous review did not read the journal version of Gelaki–Nikshych; its source checks used the arXiv v2 numbering specified by this README. No new source passage required checking here.
- The previous review did not confirm Ostrik's publication venue from the publisher; this round leaves that verification unchanged.

## Source issues

- none

## For the human reviewers

- Scope/licence: ten of the sixteen section source lines are to one textbook (EGNO, read from an author's page carrying the AMS notice).
- Arrangement: Layers 1–4 follow the order of EGNO §§3.2–3.7 with two merges; judged independent because the *Needs:* lines force Layers 0–3; the place of Layer 4 is not forced.
- Scope: §§0.3 and 2.3 (README lines 44 and 100) state "derived" generalisations that no cited source states (dual-positive rings; the module bound without duality). Their proofs were checked in an earlier review, but no refereed statement backs them; they are auxiliary, not headline targets.

# Review of ExcursionOperatorsAndSpectralActionPartII (pull request #4856 at 4276caa)

**Verdict:** accepted

**Summary.** An incremental re-review of five replaced lines: after the merge of `main`, the section of EndoscopicTransferAndUnitaryTraceComparison on relatively compact support of orbital integrals on a maximal torus is §2.22, and the five places of this README that cited it as §2.17 now cite §2.22. The renumbering is correct and complete, and the description's two opposite orders with #4629 are repaired. Accepted: no finding, one small correction (the description's list of the READMEs in which #4629 conflicts with this pull request) and one format note carried from the previous review, neither blocking; nothing is left for a human to decide.

## C01 — The description lists ten READMEs in which #4629 conflicts with this pull request; the heads conflict in eleven, and two names differ

The note on #4629 says it "conflicts with this pull request in ten of these READMEs: AdelicAlgebraicGroups, AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheory, CongruenceSpectralGap, …". A reader who prepares the rebase from that list looks for a conflict in AdelicAlgebraicGroups that is not there and misses two that are.

A trial merge of this head with the head of #4629 (`1a9bcd5`) conflicts in eleven READMEs: the nine others of the description's list, and AbelianSurfacesModularity and GeometricSatakeAndFusionPartII; AdelicAlgebraicGroups merges cleanly. The one later commit of the branch (`3ed941d`) gives the same eleven. What the note says of this roadmap is right: the two pull requests share exactly the Layer 0 and Layer 4 dependency lines of this README, and #4629 touches none of the five lines that now cite §2.22.

The sentence would be true as "conflicts with this pull request in eleven of these READMEs: AbelianSurfacesModularity, AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheory, CongruenceSpectralGap, EndoscopicTransferAndUnitaryTraceComparison, ExcursionOperatorsAndSpectralActionPartII, GeometricSatakeAndFusionPartII, IgusaVarietiesAndTorsionConcentrationPartII, LevelOneAutomorphicFormsForClassicalGroups, LocalLanglandsCorrespondenceForG2 and ScholzeFunctorAndModpCohomologyOfTheLubinTateTower".

## N01 — Sources are still cited by line numbers of a private text extraction

64 lines carry "H26 line N", "HKW22 line N", "FS24 line N", "FU25 line N" or "KAL18 line N" beside the published locators. A reader with the papers cannot find these. For a separate pull request: keep the theorem, section and printed page, and drop the line numbers.

## Deferred findings

- D01 — stands

## Previous findings

- The report on `cd43131` had no finding (R).
- C01 (small correction) — repaired: the note on #4629 now ends "Whichever of the two merges second is rebased on the other", and says its §2.17 "meets `main`'s section there, not this pull request's §2.22".
- C02 (small correction) — not repaired: deferred (D01).
- N01 (format note) — not repaired: 64 lines carry "line N" locators; written again as N01 above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.2, route | EndoscopicTransferAndUnitaryTraceComparison §2.22 | yes, at this head | yes | compact closure in `T(F)` of the regular `t` with `O_t(f) ≠ 0`, any maximal torus, `F` local of characteristic 0; §3.2 uses elliptic `T` over p-adic `E` |
| §3.2, *Needs:* | EndoscopicTransferAndUnitaryTraceComparison §§2.1, 2.4, 2.11, 2.16, 2.20, 2.21, 2.22 | yes, each heading at this head | yes | only §2.22 is new on the line; §2.17 there is now twisted weighted orbital terms, which §3.2 does not use |
| §3.2, *Needs:* | SmoothRepresentationsOfLocalGroups §SR.2.2 | yes | yes | unchanged on the line; Jacquet functors and parabolic induction |
| Layer 3 Dependencies | EndoscopicTransferAndUnitaryTraceComparison §§2.1, 2.16, 2.18, 2.20, 2.21, 2.22 | yes | yes | §2.22 for §2.17, nothing else changed |
| Scope and ownership | EndoscopicTransferAndUnitaryTraceComparison §§1.3, 1.13–1.16, 2.1, 2.4, 2.11, 2.16, 2.18–2.22, 4.7 | yes, all fifteen headings | yes | the range now omits §2.17 and names §2.22 for compact elliptic orbital supports |
| Scope and ownership | SmoothRepresentationsOfLocalGroups §§SR.0.4, SR.1.1, SR.2.2, SR.3.1–SR.3.3, SR.3a.1; BunGAndNewtonStrata §§1.46, 1.48, 1.49 | yes | yes | unchanged on the line; headings resolved again |
| Supplier contract for compact orbital supports | EndoscopicTransferAndUnitaryTraceComparison §2.22 | yes | yes | the contract's elliptic case is the "in particular" clause of §2.22 |

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| EndoscopicTransferAndUnitaryTraceComparison §2.22 as cited by §3.2 and the contract | `SL₂(ℚ₃)`, `γ=[[0,−1],[1,0]]`, conjugation by `diag(3^m,3^(−m))`; `GL₂`, `Ω=K`, diagonal torus | conjugate is `[[0,−3^(2m)],[3^(−2m),0]]`, unbounded in `G`; `x²+1` irreducible mod 3, so `T(ℚ₃)` compact. `GL₂`: char. polynomial in `𝒪[x]`, unit constant term, so `T(F)_K=T(𝒪)` | compactness holds in `T(F)`, which is what §3.2 integrates over | none |
| §3.2 estimate, Check on one compact torus piece | measure 2, orbital factor ≤ 3, weighted error ≤ 5/m; `f=0` | `2·3·(5/m)=30/m`; for `f=0` integral 0 and constant 0 | agrees with the stated bound `C/m` | none |
| EndoscopicTransferAndUnitaryTraceComparison §2.17 at this head, the wrong target of the old citation | heading and consumers read | "Twisted weighted orbital terms and weighted distributions"; cited by its §§4.x and 11.0a only | not what §3.2 needs; no citation of it remains in this README | none |

The rows for the other statements stand as in the previous review, of `cd43131`.

- The change since `cd43131`: 5 lines replaced in the README (the route and *Needs:* line of §3.2, the Layer 3 dependencies, one paragraph of Scope and ownership, one supplier contract), each §2.17 → §2.22 (and "2.16–2.21" → "2.16, 2.18–2.22"); `Suggested.lean` unchanged. No "2.17" remains in the README. Against `main` the folder differs by 25 replaced lines; no heading, layer or Lean declaration removed, added or retitled; 7 layers at the merge base and at the head.
- Cross-roadmap citations resolved: 25 section headings (15 of EndoscopicTransferAndUnitaryTraceComparison, 7 of SmoothRepresentationsOfLocalGroups, 3 of BunGAndNewtonStrata) at this head; §2.22 read at its statement, hypotheses, route and Checks; its consumer line names this roadmap for §§2.18–2.22.
- Source locators checked against the text: 1 (the changed contract's H26 §2.3, p. 10: H26 line 486, on the tenth page of the file, states compact closure of the elliptic nonvanishing set). The seeded sample falls in no changed passage. Library declarations opened: 0 (the Lean file is unchanged).
- Title and description read against the head, from the live text: the note on #4172 (§2.17 on `main`, this pull request's section §2.22, citations in both READMEs) is true; the lines shared with #4629 (Layer 0 and Layer 4 dependencies) are the only shared lines; "README files (51) and seven Lean files": 51 and 7 in the diff against `main`, 58 files, none outside the 51 folders of the pull request. The list of READMEs conflicting with #4629: C01.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 164 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration with `lake env lean`: one warning, `declaration uses 'sorry'` at line 51; the one elaborated signature keeps all its binders.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and EndoscopicTransferAndUnitaryTraceComparison (the list by results and headings is empty); nothing shared. No id this README cites is dropped by an open pull request, and none is defined only by an open revision; the conflict with #4629 in this README is stated in the description with its order.

Source independence: changed passages only; 5 changed lines compared with 1 source (H26 §2.3), none shared (the change replaces a section number); largest share H26, as in the previous reviews; no layer added, removed or reordered, so the contents were not compared.

Research link: The roadmap plans Hansen's theorem (H26, Forum of Mathematics, Pi, 2026) that the Fargues–Scholze image of the spectral Bernstein centre is very stable, with the inner-form map τ_G; it uses the character formula of Hansen–Kaletha–Weinstein (HKW22), Fu's weight equidistribution (FU25) and Fargues–Scholze (FS24). Rests on the README's summary and H26 §1.1.

## Not verifiable

- The description's counts for the whole pull request (111 declarations closed, 85 new units in 26 suppliers, 27 consumer roadmaps) were not recounted; only the file counts and the sentences about this roadmap were read against the head.
- The description's statements about the heads of the other open pull requests that add a §2.17 (#4186, #4189, #4349, #4355, #4396, #4628) were not checked against their files; only #4629's head was merged on trial.
- The branch has one commit after the head reviewed (`3ed941d`); it changes neither this folder nor EndoscopicTransferAndUnitaryTraceComparison, and was otherwise not read.

## Source issues

- none

## For the human reviewers

- none

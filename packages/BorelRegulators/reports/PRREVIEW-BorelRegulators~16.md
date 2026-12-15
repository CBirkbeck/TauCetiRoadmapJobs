# Review of BorelRegulators (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `a2703e5`, whose subject is the pull request's title and description as they stand now (154 declarations, 28 consumer roadmaps, 51 README files and twelve Lean files). Where they bear on this roadmap they agree with the head: the counts were recomputed from the diff against the merge base and hold, and this folder's change is still one of the 129 citations (its contract on rational masses is AdelicAlgebraicGroups §2.8, whose statement is unchanged). There is no finding and no small correction. Five format notes remain, all carried from the previous review and none blocking; the manifest question is still left for the human reviewers.

## N01 — The Layer 3 Dependencies paragraph (line 329) and the first sentence of the AdelicAlgebraicGroups contract (line 791) still leave out AdelicAlgebraicGroups §1.2

The *Needs:* line of §3.5 names §1.2; the paragraph lists §§1.4, 2.2–2.5, 2.8, 3.4 and 4.2, and line 791 lists §1.4, §§2.2–2.5, §3.4 and §4.2. Adding §1.2 to both would make them agree with the items.

## N02 — ClassicalArithmeticCompletion has no subsection of its own under the supplier contracts

What it supplies is said in the last sentence of the gap:inner-type-a-structure paragraph under "From TauCetiRoadmap.AdelicAlgebraicGroups" (line 793), so a reader who scans the `### From …` headings for the list of suppliers does not find it. A short "From TauCetiRoadmap.ClassicalArithmeticCompletion" subsection naming §§7.26 and 7.44 would make the list complete.

## N03 — Locators throughout the README also give line numbers of a text extraction

Fifty lines carry such references (for example "proof at poonen2017 line 1435–1444"). A reader holding the book cannot resolve them; the theorem number and printed page suffice.

## N04 — The generated status page still names a contract the README no longer declares

TauCetiRoadmap/BorelRegulators/STATUS.md, in the frontier entry on period equals index (line 38), says the cyclic splitting extension "is the roadmap's gap:cyclic-local-degrees"; the README cites ArithmeticGaloisDuality §R02.4.7 instead. The file is generated and this pull request does not change it, so this is for the tool's next run, not for this pull request.

## N05 — Seven contracts on other roadmaps remain declared, all as on `main`

The README still declares gap:integral-chern-calibration, gap:splitting-degree-index, gap:inner-type-a-structure, gap:graded-indecomposable-api, gap:multiplicative-serre-comparison, gap:universal-deligne and gap:infinitesimal-classifying-comparison. None is introduced by this pull request, which closes an eighth (gap:adelic-rational-masses, now AdelicAlgebraicGroups §2.8) and narrows inner-type-a-structure to absolute almost simplicity. Each would be closed the same way: state it in the supplier named in the contract as a new section at the end of its layer and cite that section, or state it in this roadmap where it is special to it.

## Previous findings

The previous review (of `a2703e5`) had no finding (no R item) and no small correction. Its format notes:

- N01 (§1.2 missing from the Layer 3 dependencies) — not repaired: line 329 reads "AdelicAlgebraicGroups §§1.4,2.2–2.5,2.8,3.4,4.2". Written again as N01.
- N02 (no supplier subsection for ClassicalArithmeticCompletion) — not repaired: no `### From …` heading names it. Written again as N02.
- N03 (extraction line numbers in locators) — not repaired: 50 lines. Written again as N03.
- N04 (generated status page names the closed contract) — not repaired: STATUS.md line 38 is unchanged. Written again as N04.
- N05 (seven contracts inherited from `main`) — not repaired: the same seven are declared. Written again as N05.

## Verified sound

The folder has no changed statement; the rows are for the statements the pull request's change to this folder cites, and for the title. The values were computed again for this report.

| Statement | Instances | Computed (left) | Computed (right) | Result |
|---|---|---|---|---|
| §3.5 Checks against AdelicAlgebraicGroups §2.8 (compact open masses positive, in ℤ[1/p]) | SL₂(ℤ₂), ω=2ω_std; an index-3 subgroup | \|2\|₂·#SL₂(𝔽₂)/2³ = (1/2)(6/8) = 3/8; (3/8)/3 = 1/8 | §2.8: positive element of ℤ[1/2]; \|ω\|(U) = [U:U′]·\|ω\|(U′); \|cω\| = \|c\|·\|ω\| | 3/8 and 1/8 positive, in ℤ[1/2]; index and scaling formulas reproduce both |
| §3.5 Check, q=2, SL₃ | smooth model mass | #SL₃(𝔽₂) = 7·6·4 = 168; 168/2⁸ = 21/32 | (1−2⁻²)(1−2⁻³) = (3/4)(7/8) = 21/32 | equal, and in ℤ[1/2] |
| §3.5, negative control | ω=0 | mass 0, not positive | §2.8 assumes ω nonzero | excluded by the supplier's hypothesis |
| Title: "154 declared supplier gaps" | diff of the 51 READMEs against the merge base | 157 contract declarations removed, in 28 READMEs (154 `gap:` slugs in 27, 3 unlabelled contracts in GSp4NonregularModularityLifting) | 154 + 3 the description names as uncounted (two of CountingBundlesAndHallAlgebrasOfCurves, gross-volume-rationality); 129 + 25 = 154 | holds; "28 consumer roadmaps" holds |
| Description: "51 README files and twelve Lean files" | files changed against the merge base | 63 files: 51 README.md, 12 Suggested.lean | 51 and twelve | holds |

The rows of the previous reviews for untouched statements stand as in the previous review, of `a2703e5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.4, §3.6 | ClassicalArithmeticCompletion §§7.26, 7.44 | yes ("7.26 Norm-one groups of semisimple matrix components", "7.44 Inner forms meet the strong-approximation hypotheses"); the pull request does not change that folder | yes: identification with the §3.4 carrier and simple connectedness, degree >1 | unchanged since the previous review |
| §3.5 | AdelicAlgebraicGroups §§1.2, 2.4, 2.8 | yes, at this head (§2.8 added by this pull request) | yes: positive mass in ℤ[1/p] of every nonempty compact open subset, index and scaling formulas, ω nonzero | that README is unchanged since `a2703e5`; its consumer table has the row "BorelRegulators, §3.5 \| §2.8" |
| Layer 3 dependencies | ArithmeticGaloisDuality R02.4.5b–R02.4.7 | yes, at this head ("R02.4.7 Cyclic extensions with prescribed local degrees") | yes | that README is unchanged since `a2703e5` |

- Change since `a2703e5`: none in the folder. Against the merge base the pull request changes 63 files (51 README.md, 12 Suggested.lean), all in roadmap folders named as its own; nothing else.
- Pull request text against this head (the quoted part; the description is cut in the paragraph on ArithmeticLocallySymmetricSpaces, and what follows was not read). Title and counts as in the table. Per-roadmap counts recomputed from the READMEs and found as stated: GanGrossPrasadUnitaryGroups 34 closed and none left; AutomorphicSpectralTheoryPartII 9 closed, 7 left; ExoticMonoidalStructuresAndAbstractAutomorphicity 4 left; GSp4NonregularModularityLifting 3 closed, 16 left; ScholzeFunctorAndModpCohomologyOfTheLubinTateTower 3 of 7; LevelOneAutomorphicFormsForClassicalGroups, ShimuraVarietiesPartII and CountingBundlesAndHallAlgebrasOfCurves none left. The quoted part names no change of this folder that the head contradicts; it opens with no generated summary block.
- Folder against the base: 14 lines of the README (7 in, 7 out), no heading and no Lean declaration removed or added, 6 layers kept with their ids and titles; one contract (gap:adelic-rational-masses) replaced by the citation of AdelicAlgebraicGroups §2.8.
- Cross-roadmap citations resolved: 6 (AdelicAlgebraicGroups §§1.2, 2.4, 2.8 and ArithmeticGaloisDuality §R02.4.7 at this head; ClassicalArithmeticCompletion §§7.26, 7.44).
- Source locators checked: none; no passage changed, and the seeded sample falls in no changed passage.
- Dependency check: `depcheck: 28 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all pass.
- Elaboration of TauCetiRoadmap/BorelRegulators/Suggested.lean: four `declaration uses sorry` warnings (lines 51, 77, 89, 105), nothing else; the four elaborated signatures lose no binder.

Overlap check: read Polylogarithms, MotivicEtaleKTheory, PeriodsAndSpecialValues (the vocabulary lists; the results list is empty); nothing shared. Rational masses of compact open subgroups: owner AdelicAlgebraicGroups §2.8, cited here. #5417 also changes this roadmap and merges with this head without conflict; no open pull request drops an id it cites, and no other pull request adds AdelicAlgebraicGroups §2.8.

Source independence: changed passages only; none changed, so 0 passages compared; largest share burgos2002, 19 of 46 parenthesised locators as counted in the earlier full review (borel1977 18); contents not compared: no layer added, removed or reordered.

Research link: the headline targets are Borel's regulator and zeta-covolume theorems (Borel 1974, 1977) and the Borel–Beilinson comparison (Burgos 2002; Beilinson 1985); Polylogarithms and PeriodsAndSpecialValues consume them. Rests on the README's summary and its Downstream consumers.

## Not verifiable

- weil1961 (waived) and beilinson1985 (uncertified) are cited by locator only, as the manifest settles.
- The description past the point where its quotation is cut (the table of new units, and any sentence there on this roadmap) was not read. "106 new units in 27 supplier roadmaps" was not recounted unit by unit: the diff adds section headings or numbered labels in 30 READMEs, some of them the consumers' own new sections, which is consistent with the figure but does not establish it.

## Source issues

- none

## For the human reviewers

- **Licence.** borel1980 (Borel's Errata-Corrigé to borel1977) is cited in TauCetiRoadmap/BorelRegulators/README.md (lines 29, 380, 444, 473; reference list line 869) but has no entry in packages/BorelRegulators/sources.toml; this pull request carries no manifest.

# Review of AnticyclotomicLocalUnits (pull request #5277 at a7e3662)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `3d2f4bb` (0 lines), so this round read the pull request's title and description against the head. What the description says of this roadmap holds: it revises a roadmap on `main` by one new unit, §4.6, and one sentence under Downstream consumers, with nothing removed or renumbered. Accepted with no finding, one small correction (the title's count of 47 against the description's and the diff's 45) and two format notes carried over, none blocking. Nothing is left for a human to decide.

## C01 — The title counts 47 closed declarations; the description and the diff give 45

A reader who sets the title beside the description cannot tell how many declarations the pull request closes. The title reads “Close 47 declared supplier gaps”, while the description says “45 gap declarations become ordinary citations: 25 of the new units, 2 of sections that `main` already had, 1 of declarations already in the pinned Tau Ceti, and 17 of sections that their consumers now state themselves”. Counting the distinct `gap:` tokens of each README at the merge base and at this head gives the description's figure, in the eight consumer roadmaps it names: ArithmeticKTheoryPartII 12, CompletedCohomologyAndLocalGlobalCompatibilityPartII 13, IntegralIwasawaTheoryPartII 8, InertAnticyclotomicCMMainConjecture 4, EllipticCurveModularityTotallyReal 3, ArithmeticLocallySymmetricSpacesPartII 2, ModpRepresentationsOfGL2OverLocalFields 2 (7 to 5), EllipticCurveModularityPartII 1; total 45.

If the title's other two are EllipticCurveModularityPartII's declarations on PadicFamilies, the description itself says of them “this pull request does not change them”. The title would be right as “Close 45 declared supplier gaps, …”, or the description would say in one clause which two further declarations the 47 counts.

## N01 — README, throughout: locators into a text extraction

Some fifty lines carry a locator of the form “BKO21 line 270” beside the theorem and printed-page locators (for example under §1.4); a reader holding the published article cannot resolve them. Untouched text; §4.6 has none.

## N02 — The id SmoothRepresentationsOfLocalGroups §SR.5.4 is added by two open pull requests

This pull request adds “SR.5.4 Inertial types and their K-types” and #4856 adds a section under the same id to the same supplier: the second to merge renumbers its addition and its citations. This folder cites neither.

## Previous findings

The previous review, of `3d2f4bb`, had no finding (R); its other remarks are accounted for here.

- N01 (extraction-line locators) — not repaired, untouched text; kept as N01.
- N02 (two adders of §SR.5.4) — still so at this head; kept as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.6, first Check (the unit the description's table names) | p=5, π=−5, n=0, χ=1 | Tr δ_0=(π−1)δ=−6δ; π⁻¹·(−6)=6/5=1−π⁻¹, the δ_1 factor of §1.4; π^(−n)=1 gives −6; p^(−n−1) gives −6/5 | Check agrees with §1.4 and separates both wrong normalisations | none |
| §4.1 class-number estimate (cited by the one Lean declaration's README item) | p=53, \|d\|=424 | supplier's √424(1+log 424)/π≈46.21; README's √424(2+log 424)/π≈52.76<53 | covered by ImaginaryQuadraticClassNumber §2.3 | none |

The folder did not change; the rows of the previous reports for untouched statements stand as in the previous review, of `3d2f4bb`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.6 | PadicHodgeRegulators §1.4 | yes (“1.4 Kato's dual exponential”) | yes: the dual exponential and its adjunction | unchanged since `3d2f4bb` |
| §4.6 | ClassFieldTheory Layer 7 | yes (“the absolute local Artin map, its normalizations, and conductors”) | yes: Art_Φ and its normalisation | unchanged since `3d2f4bb` |
| InertAnticyclotomicCMMainConjecture §2.2 (the consumer the description names) | AnticyclotomicLocalUnits §4.6 | yes | yes: every x∈U∞*⊗_O R, every n≥0, value π^(−n−1)δ_n(x)·ω_F and the character sum, as the consumer restates it | its *Needs:* line lists §§0.5, 1.4, 4.4, 4.6 |

- Folder against `3d2f4bb`: 0 lines. Against the merge base `0d4c554`: 17 lines (16 added, 1 replaced), one heading added (§4.6), one sentence appended under Downstream consumers, no layer or item removed or retitled, `Suggested.lean` untouched, no `gap:` token or “must provide” contract in this README.
- Pull request text against the head: “35 new units in 16 supplier roadmaps” (the table's 16 rows sum to 35, this roadmap's §4.6 among them); “Citations in 8 consumer roadmaps” (8 READMEs lose gap tokens); “README files (24) and seven Lean files” (24 READMEs and 7 `Suggested.lean` changed against the base, nothing outside the 24 folders); “No existing statement of a supplier is moved or renumbered” (true of this folder). InertAnticyclotomicCMMainConjecture's four tokens at the merge base, among them `gap:wiles-reciprocity-every-local-unit`, are gone at the head. The description is cut in the quote inside its Notes for review; what follows the cut was not read.
- Source locators checked: none new; no passage changed.
- Library declarations opened: none new; the name `TauCeti.Iwasawa.exists_completedCoordinate` in the supplier contracts (text `main` has) is a target declared in `TauCetiRoadmap/PadicMeasuresIwasawaAlgebras/Suggested.lean`, cited as that roadmap's §4.5 target, not a pinned declaration; no remark.
- Cross-roadmap citations resolved: 3 rows above.
- Dependency check, run as prescribed: `depcheck: 29 roadmaps, 133 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass (a note on the bare `import Mathlib`, not a remark). `lake env lean` on `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean`: exit 0, `sorry` at line 62 the only warning.

Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts, ModularIwasawaMainConjecturesPartII (as in the review of `3d2f4bb`); the Lubin–Tate dual-exponential law for local units at an inert prime is owned here and consumed by InertAnticyclotomicCMMainConjecture §2.2; the neighbouring-lattice theorem is owned by LubinTateFormalModulesAndQuasiCanonicalLifts §7.6, which leaves the Hecke and local-point recurrences to this roadmap; nothing else shared. No cited id is dropped by an open pull request; #5417, the one other open pull request that changes this folder, merges cleanly with this one.

Source independence: changed passages only; no passage changed, so 0 passages compared with 0 sources this round; largest share BKO21; contents not compared, since no layer is added, removed or reordered.

Research link: the end theorem is Rubin's conjecture (Rubin, 1987) on the signed decomposition of anticyclotomic local units at an inert prime, proved by Burungale, Kobayashi and Ota (2021); §4.6 is Wiles's explicit reciprocity law (1978) in Kato's form (1993), which they use for their (3.6). Rests on the README's Summary and BKO21 §3.0.2.

## Not verifiable

- Kato93, Chapter II, Theorem 2.1.7: settled as uncertified; untouched by this change.
- The part of the description after the cut of the quoted text (the end of Notes for review): outside this check.

## Source issues

- none

## For the human reviewers

- none

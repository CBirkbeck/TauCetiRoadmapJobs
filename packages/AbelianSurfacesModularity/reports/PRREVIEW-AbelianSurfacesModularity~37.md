# Review of AbelianSurfacesModularity (pull request #4856 at e8feaff)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `05a3627` (0 lines), so this round read the pull request's title and description against this head. The folder is accepted with no finding. Every sentence of the description about this roadmap agrees with the README. One small correction concerns the description's counts: the title's 183 closed declarations against 186 counted at this head, and two parentheses that refer to "the 32 above" where no count of 32 stands. Two format notes are carried from the previous review; none blocks. Nothing new is left for a human to decide; one fact about the main source's publication status is recorded for them.

## C01 — The title and the opening sentence say 183 closed declarations; counting at this head gives 186, and two later parentheses refer to a count of 32 that the description no longer has

A reader who checks the description against the change finds three closed declarations it does not account for, and cannot tell which bucket "the 32 above" means. Counting, for each README the pull request changes, the distinct `gap:` slugs at the merge base `5cf9e1b` that this head no longer has gives 179 in 27 roadmaps, none added: AbelianSurfacesModularity 10, AutomorphicSpectralTheoryPartII 9, AutomorphyLiftingBeyondTaylorWiles 1, BorelRegulators 2, CongruenceSpectralGap 5, CountingBundlesAndHallAlgebrasOfCurves 5, ExceptionalThetaCorrespondencesForG2 1, ExcursionOperatorsAndSpectralActionPartII 3, ExoticMonoidalStructuresAndAbstractAutomorphicity 8, GL2ModularityLiftingPartII 2, GanGrossPrasadUnitaryGroups 34, GeometricSatakeAndFusionPartII 15, HodgeClassesForJacquetLanglands 3, IgusaVarietiesAndTorsionConcentrationPartII 4, LevelOneAutomorphicFormsForClassicalGroups 7, LocalLanglandsCorrespondenceForG2 5, LocallyAnalyticRepresentationsOfLocalGroups 7, PadicFamiliesPartII 1, PadicLocalLanglandsForGL2QpPartII 4, PotentialAutomorphyInfrastructurePartII 1, QSeriesPartitionsAndMockModularForms 2, QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups 22, RankOneConverse 3, ScholzeFunctorAndModpCohomologyOfTheLubinTateTower 3, SelmerIwasawaCohomologyPartII 1, ShimuraVarietiesPartII 19, ZagierConjecturePolylogarithms 2. GSp4NonregularModularityLifting, the twenty-eighth consumer, declares its contracts without slugs: 19 "must provide" paragraphs at the merge base, 12 at this head, the seven the description itself names (three citations and the four of §§2.2, 6.2, 10.6 and 11.3). That is 179 + 7 = 186, against the description's 136 + 47 = 183. The description gives no tally for every roadmap, so the three could not be placed; the per-roadmap numbers above are for the author to set beside their own.

Separately, the paragraph on QSeriesPartitionsAndMockModularForms says its removed contract is "one of the 32 above" and the paragraph on IgusaVarietiesAndTorsionConcentrationPartII says its three gaps are "among the 32 above"; the bullet they point to now reads "47 declarations closed by statements of the consumer", as the paragraph on PadicLocalLanglandsForGL2QpPartII ("among the 47 above") has it. Writing 47 in both places, and the reconciled total in the title, the opening sentence and the two sub-counts, would make the text right.

The other counts agree with this head: 51 README files and fifteen `Suggested.lean` files changed, nothing changed outside the 51 roadmap folders, and the list of new units has 106 entries in 27 suppliers. What the description says of AbelianSurfacesModularity itself (ten contracts: three deductions in §§0.3, 8.1, 9.1 and 4.13; three new units, NeronModelsAndSemistableAbelianVarieties §6.15, GSp4NonregularModularityLifting §2.9 and OrdinaryAutomorphicFormsAndModularityLifting §2.16; two citations in §§0.1, 6.2 and 9.4; the statements of §§1.6, 2.7 and 9.3–9.4) agrees with the README.

## N01 — README, line-number locators in Layers 7 to 9, the library contracts and the References

Lines still cite a line of a text extraction ("BCGP25 Lemma 10.3.6 and proof, §10.3, pp. 219–221, line 10182" in §9.3) or give a line number after a library file. A reader holding the arXiv version cannot resolve the first kind and the second drifts with the next commit. Dropping the line numbers and keeping the theorem, section, page, declaration and file fixes both.

## N02 — The same three supplier sections are cited under two numberings

The *Needs:* lines of §§2.3, 2.5, 3.1 and 3.2 cite PotentialAutomorphyInfrastructurePartII §§5.2, 5.4 and 0.9, while the statement of §2.3 (line 283), the route and the parenthesis of §2.5 (lines 317 and 329), Scope and ownership (line 1086) and the supplier contracts (lines 1167 and 1179) still say `PL.4`, `PL.4/relaxed-adequacy` and `PL.0` for the same sections. Writing §5.2, §5.4 and §0.9 there too would give one name each.

## Previous findings

The previous report has no finding (R). Its three remarks:

- C01 (150 closed declarations and eleven Lean files) — partly repaired: the description now says "fifteen Lean files", which is right, and names PadicLocalLanglandsForGL2QpPartII and both changes of QSeriesPartitionsAndMockModularForms; its total, 183, is three short of this head's. Written again as C01 above.
- N01 (line-number locators) — not repaired: the folder is unchanged; §9.3 still has "pp. 219–221, line 10182". Written again as N01 above.
- N02 (two numberings for PotentialAutomorphyInfrastructurePartII) — not repaired: lines 283, 317, 329, 1086, 1167 and 1179 still say `PL.4` or `PL.0`. Written again as N02 above.

## Supplier citations of the changed sections

No section changed since `05a3627`. The rows are the three new supplier units the description names for this roadmap, resolved at this head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§4.13, 5.1–5.3, 9.3 | NeronModelsAndSemistableAbelianVarieties §6.15 | yes: "6.15 Local constancy in `p`-adic families" | yes, as read in the earlier reviews | new unit of this pull request |
| §§0.3, 6.2, 9.4 | GSp4NonregularModularityLifting §2.9 | yes: "2.9 Ordinary local–global compatibility at p" | yes, as read in the earlier reviews | new unit of this pull request |
| §3.1 | OrdinaryAutomorphicFormsAndModularityLifting §2.16 | yes: "2.16 Dyadic Hida families through parallel weight one" | yes, as read in the earlier reviews | new unit of this pull request |

## Verified sound

The diff changes no statement; the rows are for a statement the description cites and for the description itself.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §9.3 (the description's "symmetric Cartier self-duality"): `λ^∨ = −λ`, equivalently `λ^∨ = λ` | `W` killed by 2, so `Hom(W, W^D)` is an `𝔽₂`-module | `−λ = λ + (−2)λ = λ`; the two conditions coincide | true | none |
| Title and opening sentence: 183 closed declarations | distinct `gap:` slugs of each changed README at the merge base `5cf9e1b` absent at this head; slug-less contracts of GSp4NonregularModularityLifting | 179 in 27 roadmaps, 0 added; 19 − 12 = 7 more; total 186; description 136 + 47 = 183 | 3 unaccounted | C01 |
| Description: "(one of the 32 above)", "(among the 32 above)" | the counts stated above those paragraphs | 183, 106, 27, 28, 136, 107, 29, 3, 47; no 32 | stale | C01 |
| Description: "51 README files and fifteen Lean files" | changed files against the merge base | 51 `README.md`, 15 `Suggested.lean`, 0 files outside the 51 roadmap folders | true | none |
| Description: "106 new units in 27 supplier roadmaps" | the entries of its list of new units | 4+2+3+15+15+1+5+2+1+1+16+7+1+2+1+2+6+1+1+1+1+1+2+7+2+2+4 = 106, in 27 roadmaps | true | none |
| Description: this roadmap's ten contracts | the slugs at the merge base | 3 deductions + 3 new units + 2 citations + 2 own statements = 10; 0 `gap:` tokens and no "must provide" at this head | true | none |
| Description: #4629 "conflicts with this one in three" READMEs | trial merges of the head of #4629 with this head and with the merge base | with this head: 10 files; with the merge base alone: 6 of them; the difference is AutomorphicFormsOnReductiveGroups, ExcursionOperatorsAndSpectralActionPartII, IgusaVarietiesAndTorsionConcentrationPartII | true | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `05a3627`.

- Source locators checked against the text: 0 new; no passage changed, so the seeded sample falls in no changed passage.
- Cross-roadmap citations resolved at this head: 3 rows above; the tools' resolution of the README finds every cross-roadmap citation and Lean name.
- Record against the merge base `5cf9e1b`: 10 layers, none removed, retitled or added; headings 0 removed, 3 added (§§1.6, 2.7, the supplier subsection for ArithmeticStatisticsPartVIII); no Lean declaration removed or added.
- Supplier order: `depcheck: 42 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass on the worker's run; the only note is the bare `import Mathlib`, which is form and not raised. Elaboration of `Suggested.lean`: exit 0, no output; the file has no declaration, no `sorry` and no `set_option`, so no signature comparison and no one-tactic probe applies.
- Files changed since `05a3627`: merges of `main` and repair commits in other roadmap folders of this pull request, each with a review of its own; this folder is byte-identical.
- Overlaps: #4629 changes two lines of this README without conflict and #5417 merges cleanly, as the description says; no id this README cites is dropped by an open pull request and this pull request drops none of this roadmap's ids. The ids two pull requests add to suppliers (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10 and 11.11) are not cited by this README: the second to merge renumbers its addition and its citations.
- Pull request text: the title and the whole live description (head `e8feaff`, about 66,000 characters) were read; every sentence naming this roadmap (the sentence in the consumer-statements bullet, the two notes on its gaps, and the paragraphs on #4629, #4628, #5059 and the shared folders) was checked against the README and the heads.

Downstream use: not repeated; this is an incremental re-review and no statement changed.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting and ModularityAndLanglandsExtensionsPartII (the third list is empty); nothing shared.

Source independence: changed passages only; no passage changed, so 0 passages compared with 0 sources. Largest share BCGP25, as in the previous review. No layer added, removed or reordered, so the contents were not compared again.

Research link: Layer 6 states Theorems A and B and Theorems 9.5.1–9.5.5 of Boxer–Calegari–Gee–Pilloni (2025), Layer 7 their Theorem 10.2.1 with the Galois types of Fité–Kedlaya–Rotger–Sutherland (2012), and Layer 9 their Theorem 10.3.9; the roadmap builds on their 2021 potential modularity paper. This rests on the README and the sources read.

Scope: mainstream mathematics — headline theorems are BCGP25's (arXiv 2502.20645v1, a preprint), counted together with refereed literature stating the notions: BCGP21, Publ. Math. IHÉS (2021), pp. 153–501; FKRS12, Compositio Math. 148 (2012); Zarhin, Math. Res. Lett. 7 (2000). Venues verified in the Crossref records of their DOIs.

The previous report has no `Scope:` line, so the check was made in full. The field is number theory (modularity of abelian surfaces over ℚ, the genus-two case of the Langlands reciprocity that the paramodular conjecture predicts). The central notions (weight-two `GSp₄` witnesses, modular abelian surfaces, potential modularity) are stated in BCGP21; the Galois endomorphism types in FKRS12; the endomorphism criterion of §2.7 in Zarhin's article. The authors of the cited works (Boxer, Calegari, Gee, Pilloni, Fité, Kedlaya, Rotger, Sutherland, Zarhin, Whitmore, Kisin, Thorne, Faltings, Chai) do not include the pull request's author, and the roadmap cites no manuscript or repository of theirs. The lowest rung is far above what is formalised: no headline is statable at the pins, and the module docstring of `Suggested.lean` says which carriers each lacks.

## Not verifiable

- KIS99, THORNE17 and FC90: settled as uncertified, no text.
- The three declarations by which the description's total of 183 differs from the 186 counted here: the description gives no tally for every roadmap.

## Source issues

- **Misprint** in BCGP25 at §10.1, condition (3), p. 209: the source says the excluded characteristic polynomial is x⁴ ± x³ + 2x² ± x + 1, both odd signs written alike; it should be x⁴ ± x³ + 2x² ∓ x + 1, the reductions of (x² ∓ x + 2)², since the multiplier is −1 modulo 3; affects nothing.

## For the human reviewers

- Source status: BCGP25, the source with the largest share of the locators and of the headline theorems, is cited as arXiv v1 (2025), a preprint; the README's References give no journal publication for it. The notions it uses are in BCGP21 (Publ. Math. IHÉS, 2021).

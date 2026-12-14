# Review of AbelianSurfacesModularity (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `94f6fb5` (0 lines), so this round read the pull request's title and description against this head. The folder is accepted with no finding. The small correction of the previous review is repaired (the description now names AbelianSchemesAndArithmeticModuli for A4.13). One new small correction concerns the description's counts, which the commits made since no longer match (150 closed declarations and eleven Lean files, against 155 and twelve at this head), and two format notes are carried from the previous review; none blocks. One scope fact is left for the human reviewers.

## C01 — The title and the opening counts say 150 closed declarations and eleven Lean files; this head closes 155 and changes twelve

A reader who checks the description against the change finds five closed declarations and one Lean file that it does not account for. Counting, for each README the pull request changes, the distinct `gap:` slugs at the merge base `72435ad` that this head no longer has gives 155 in 27 roadmaps, none added; the description's own breakdown is 129 + 21 = 150. The five it does not name are the four of PadicLocalLanglandsForGL2QpPartII (`continuous-galois-tensor-comparison`, `fixed-radius-divisibility`, `three-period-line-globalisation`, which its §§4.15, 1.7 and 3.4 now settle, and `cuspidal-projectivity-coefficients`, now a citation of GL2AutomorphicRepresentationsAndTransfer R16.2.16), a roadmap the description names only in its list of shared folders, and `analytic-elliptic-regularity` of QSeriesPartitionsAndMockModularForms, of which the description says "the only change is that MetaplecticAutomorphicForms §2.8a is cited in place of `gap:classical-metaplectic-model`". The changed `Suggested.lean` files are twelve (ArithmeticLocallySymmetricSpaces, AutomorphicSpectralTheoryPartII, CountingBundlesAndHallAlgebrasOfCurves, GeometricSatakeAndFusionPartII, HodgeClassesForJacquetLanglands, IgusaVarietiesAndTorsionConcentrationPartII, PadicLocalLanglandsForGL2QpPartII, QSeriesPartitionsAndMockModularForms, ReductiveGroupsPartII, ReductiveGroupsPartIII, ScholzeFunctorAndModpCohomologyOfTheLubinTateTower, ShimuraVarietiesPartII); the description says nothing of those of IgusaVarietiesAndTorsionConcentrationPartII, PadicLocalLanglandsForGL2QpPartII and QSeriesPartitionsAndMockModularForms.

Writing "155" in the title and the opening sentence, "twelve Lean files", the five added to the two sub-counts they belong to, and a sentence each for PadicLocalLanglandsForGL2QpPartII and for the second change of QSeriesPartitionsAndMockModularForms would make the text right. What the description says of AbelianSurfacesModularity itself (its ten contracts: one deduction in §0.3, two more deductions, three new units, two citations, and the two statements of §§1.6, 2.7 and 9.3–9.4) agrees with this head.

## N01 — README, line-number locators in Layers 7 to 9, the library contracts and the References

Lines still cite a line of a text extraction ("BCGP25 Lemma 10.3.6 and proof, §10.3, pp. 219–221, line 10182" in §9.3) or give a line number after a library file. A reader holding the arXiv version cannot resolve the first kind and the second drifts with the next commit. Dropping the line numbers and keeping the theorem, section, page, declaration and file fixes both.

## N02 — The same three supplier sections are cited under two numberings

The *Needs:* lines of §§2.3, 2.5, 3.1 and 3.2 cite PotentialAutomorphyInfrastructurePartII §§5.2, 5.4 and 0.9, while the statement of §2.3 (line 283), the route and the parenthesis of §2.5 (lines 317 and 329), Scope and ownership (line 1086) and the supplier contracts (lines 1167 and 1179) still say `PL.4`, `PL.4/relaxed-adequacy` and `PL.0` for the same sections. Writing §5.2, §5.4 and §0.9 there too would give one name each.

## Previous findings

The previous report has no finding (R). Its three remarks:

- C01 (a bare "A4.13" in the description) — repaired: "the symmetric Cartier self-duality used by AbelianSchemesAndArithmeticModuli A4.13 and BCGP25 Remark 10.3.2"; that roadmap has the heading "A4.13 Ordinary dyadic finite-level lifting".
- N01 (line-number locators) — not repaired: the folder is unchanged; §9.3 still has "pp. 219–221, line 10182". Written again as N01 above.
- N02 (two numberings for PotentialAutomorphyInfrastructurePartII) — not repaired: lines 283, 317, 329, 1086, 1167 and 1179 still say `PL.4` or `PL.0`. Written again as N02 above.

## Supplier citations of the changed sections

No section changed since `94f6fb5`. The one row is the supplier citation the repaired sentence of the description names, resolved at this head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§9.3–9.4 | AbelianSchemesAndArithmeticModuli A4.13 | yes: "A4.13 Ordinary dyadic finite-level lifting" | yes, as read in the earlier reviews | the unit the previous C01 concerned |

## Verified sound

The diff changes no statement; the rows are for a statement the description cites and for the description itself.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.6, second Check (the description's "§§1.6 and 2.7 state the criteria"): `𝔽₃·1 ⊕ 𝔰𝔭₄` is not a subalgebra | `h = diag(1,0,0,−1)`, `J = (0,S;−S,0)`, `J⁻¹ = −J`, `φ* = −JφᵀJ` | `E_aa* = E_(5−a,5−a)`, so `h* = diag(−1,0,0,1) = −h`; `h² = E₁₁ + E₄₄`, `(h²)* = E₄₄ + E₁₁ = h²`, not scalar | true | none |
| Title and opening sentence: 150 closed declarations | distinct `gap:` slugs of each changed README at the merge base `72435ad` absent at this head | 155 in 27 roadmaps, 0 added; this folder 10 → 0; description 129 + 21 = 150 | 5 unaccounted | C01 |
| Description: "51 README files and eleven Lean files" | changed files against the merge base | 51 `README.md`, 12 `Suggested.lean`, 0 files outside the pull request's 51 roadmap folders | README count true, Lean count off by one | C01 |
| Description: this roadmap's ten contracts | the slugs at the merge base | 1 (forward-singular-spin-transfer) + 2 (deductions) + 7 (3 new units, 2 citations, 2 own statements) = 10; 0 `gap:` tokens at this head | true | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `94f6fb5`.

- Source locators checked against the text: 0 new; no passage changed, so the seeded sample falls in no changed passage.
- Cross-roadmap citations resolved at this head: 1 row above; the tools' resolution of the README finds every cross-roadmap citation and Lean name.
- Record against the merge base `72435ad`: 10 layers, none removed, retitled or added; headings 0 removed, 3 added (§§1.6, 2.7, the supplier subsection for ArithmeticStatisticsPartVIII); no Lean declaration removed or added.
- Supplier order: `depcheck: 25 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass on the worker's run; the only note is the bare `import Mathlib`, which is form and not raised. Elaboration of `Suggested.lean`: exit 0, no output; the file has no declaration, no `sorry` and no `set_option`, so no signature comparison and no one-tactic probe applies.
- Files changed since `94f6fb5`: a merge of `main` and seven repair commits in other roadmap folders of this pull request (QSeriesPartitionsAndMockModularForms, PeriodsAndSpecialValues, AutomorphicSpectralTheoryPartII, GeometricSatakeAndFusionPartII, IgusaVarietiesAndTorsionConcentrationPartII, PadicLocalLanglandsForGL2QpPartII), each with a review of its own; this folder is byte-identical.
- Overlaps: #4629 changes this README without conflict (its conflicts with this pull request are in two other READMEs) and #5417 merges cleanly, as the description says; no id this README cites is dropped by an open pull request and this pull request drops none of this roadmap's ids. The ids two pull requests add to suppliers (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this README: the second to merge renumbers its addition and its citations.
- Pull request text: the title and the whole live description (head `05a3627`, 65,314 characters) were read; every sentence naming this roadmap (the sentence in the consumer-statements bullet, the three notes on its gaps, and the paragraphs on #4629, #5059 and the shared folders) was checked against the README and the heads.

Downstream use: not repeated; this is an incremental re-review and no statement changed.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting and ModularityAndLanglandsExtensionsPartII (the third list is empty); nothing shared.

Source independence: changed passages only; no passage changed, so 0 passages compared with 0 sources. Largest share BCGP25, as in the previous review. No layer added, removed or reordered, so the contents were not compared again.

Research link: Layer 6 states Theorems A and B and Theorems 9.5.1–9.5.5 of Boxer–Calegari–Gee–Pilloni (2025), Layer 7 their Theorem 10.2.1 with the Galois types of Fité–Kedlaya–Rotger–Sutherland (2012), and Layer 9 their Theorem 10.3.9; the roadmap builds on their 2021 potential modularity paper. This rests on the README and the sources read.

## Not verifiable

- KIS99, THORNE17 and FC90: settled as uncertified, no text.

## Source issues

- **Misprint** in BCGP25 at §10.1, condition (3), p. 209: the source says the excluded characteristic polynomial is x⁴ ± x³ + 2x² ± x + 1, both odd signs written alike; it should be x⁴ ± x³ + 2x² ∓ x + 1, the reductions of (x² ∓ x + 2)², since the multiplier is −1 modulo 3; affects nothing.

## For the human reviewers

- Scope: BCGP25, the source with the largest share of the locators, is cited as arXiv v1 (2025), a preprint; the README's References give no journal publication for it.

# Review of AbelianSurfacesModularity (pull request #4856 at 94f6fb5)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `7ca2867` (0 lines), so this round read the pull request's title and description against this head. The folder is accepted with no finding. Both small corrections of the previous review are repaired in the description (its opening counts now give 149, and the sentence on spherical attachment names GSp4NonregularModularityLifting). One small correction remains, to the description (a bare "A4.13" that names no roadmap), and two format notes are carried from the previous review; none blocks. One scope fact is left for the human reviewers.

## C01 — In the description, "the symmetric Cartier self-duality that A4.13 and BCGP25 Remark 10.3.2 use" names no roadmap for A4.13

The sentence stands in the bullet on declarations closed by statements of the consumer and begins "In AbelianSurfacesModularity, §§1.6 and 2.7 state …", so a reader looks for A4.13 in this roadmap, which has no unit of that id (its §4.13 is "Every ordinary local mod-3 module has a distinguished marked seed", another statement). The unit meant is AbelianSchemesAndArithmeticModuli A4.13, "Ordinary dyadic finite-level lifting", as §9.3 of the README cites it (line 1018: "AbelianSchemesAndArithmeticModuli A4.13, applied to λ"). Writing "that AbelianSchemesAndArithmeticModuli A4.13 and BCGP25 Remark 10.3.2 use" would fix it.

## N01 — README, line-number locators in Layers 7 to 9, the library contracts and the References

Lines still cite a line of a text extraction ("BCGP25 Lemma 10.3.6 and proof, §10.3, pp. 219–221, line 10182" in §9.3) or give a line number after a library file. A reader holding the arXiv version cannot resolve the first kind and the second drifts with the next commit. Dropping the line numbers and keeping the theorem, section, page, declaration and file fixes both.

## N02 — The same three supplier sections are cited under two numberings

The *Needs:* lines of §§2.3, 2.5, 3.1 and 3.2 cite PotentialAutomorphyInfrastructurePartII §§5.2, 5.4 and 0.9, while the statement of §2.3 (line 283), the route and the parenthesis of §2.5 (lines 317 and 329), Scope and ownership (line 1086) and the supplier contracts (lines 1167 and 1179) still say `PL.4`, `PL.4/relaxed-adequacy` and `PL.0` for the same sections. Writing §5.2, §5.4 and §0.9 there too would give one name each.

## Previous findings

The previous report has no finding (R). Its four remarks:

- C01 (description's opening counts 142, 124, 18) — repaired: the description now reads "closes 149 of these declarations", "128 gap declarations become ordinary citations" and "21 declarations closed by statements of the consumer"; 128 + 21 = 149.
- C02 ("§§2.6 and 2.9" with no roadmap) — repaired: "GSp4NonregularModularityLifting §§2.6 and 2.9, cited in §§6.2 and 9.4, make π spherical at good ordinary primes (ModularityAndLanglandsExtensions §3.5)".
- N01 (line-number locators) — not repaired: the folder is unchanged; §9.3 still has "pp. 219–221, line 10182". Written again as N01 above.
- N02 (two numberings for PotentialAutomorphyInfrastructurePartII) — not repaired: lines 283, 317, 329, 1086, 1167 and 1179 still say `PL.4` or `PL.0`. Written again as N02 above.

## Supplier citations of the changed sections

No section changed since `7ca2867`. The rows are the supplier sections the description names for this roadmap, resolved again at this head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.3 | ModularityAndLanglandsExtensions §§3.9, 3.26, 3.28 | yes: headings "3.9 Discrete automorphic representations of `GSp₄` …", "3.26 Arthur's classification …", "3.28 Discrete representations of `GSp₄` not of general type have reducible Galois representations" | yes | as the description's note on the deduction says |
| §§0.3, 6.2, 9.4 | GSp4NonregularModularityLifting §§2.5, 2.6, 2.9 | yes: "2.5 Ordinary weight-two Galois representation", "2.6 Pure general-type monodromy upgrade", "2.9 Ordinary local–global compatibility at p" | yes | the sections the repaired sentence of the description names |
| §§4.11, 6.2 | ModularityAndLanglandsExtensions §3.5 | yes: "3.5 The local Langlands correspondence for `GSp₄` (Gan–Takeda)" | yes | README lines 780 and 1052 cite it for the unramified principal series |
| §§4.13, 5.1–5.3, 9.3 | NeronModelsAndSemistableAbelianVarieties §6.15 | yes: "6.15 Local constancy in `p`-adic families" (added by this pull request) | yes, as read in the earlier reviews | |
| §3.1 | OrdinaryAutomorphicFormsAndModularityLifting §2.16 | yes: "2.16 Dyadic Hida families through parallel weight one" (added by this pull request) | yes, as read in the earlier reviews | |
| §0.1 | EndoscopicTransferAndUnitaryTraceComparison §11.0h; ModularityAndLanglandsExtensions §1.11 | yes: "11.0h Symplectic and orthogonal global classification and the rank-four transfers", "1.11 Ramakrishnan: the automorphic tensor product `GL₂ × GL₂ → GL₄`" | yes, as read in the earlier reviews | |
| §§9.3–9.4 | AbelianSchemesAndArithmeticModuli A4.13 | yes, on `main`: "A4.13 Ordinary dyadic finite-level lifting" | yes, as read in the earlier reviews | the unit C01 concerns |

## Verified sound

The diff changes no statement; the rows are for a statement the description cites and for the description itself.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.6, first Check (the description's "§§1.6 and 2.7 state the criteria"): the *-fixed elements are not a subalgebra | `x = E₁₂ + E₃₄`, `y = E₂₁ + E₄₃`, `φ* = J⁻¹φᵀJ` | `xᵀ = E₂₁ + E₄₃ ↦ E₃₄ + E₁₂ = x`; `xy = E₁₁ + E₃₃`, `yx = E₂₂ + E₄₄ = (xy)* ≠ xy` | true | none |
| §1.6: dimension of the decomposition of `End(A[3])` | 4 × 4 matrices over 𝔽₃ | `1 + 5 + 10 = 16`; trace of the identity `4 = 1 ≠ 0` in 𝔽₃ | true | none |
| Title and opening sentence: 149 closed declarations | distinct `gap:` slugs of each changed README at the merge base `66d1f26` absent at this head | 149 in 27 roadmaps, 0 added; this folder 10 → 0 | true | none |
| Description: 128 citations + 21 consumer statements | the 21 as the bullet lists them | 2 + 1 + 3 + 6 + 1 + 2 + 1 (named in the bullet) + 3 + 2 (said to be "counted below") = 21; 128 + 21 = 149 | true | none |
| Description: "51 README files and eight Lean files" | changed files against the merge base | 51 `README.md`, 8 `Suggested.lean`, none outside the pull request's roadmap folders | true | none |
| Description: this roadmap's ten contracts | the slugs at the merge base | 1 (forward-singular-spin-transfer) + 2 (deductions) + 7 (3 new units, 2 citations, 2 own statements) = 10 | true | C01 on one citation |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `7ca2867`.

- Source locators checked against the text: 0 new; no passage changed, so the seeded sample falls in no changed passage.
- Cross-roadmap citations resolved at this head: 7 rows above, in 6 suppliers.
- Record against the merge base: 10 layers, none removed, retitled or added; headings 0 removed, 3 added (§§1.6, 2.7, the supplier subsection for ArithmeticStatisticsPartVIII); no Lean declaration removed or added.
- Supplier order: `depcheck: 24 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass on the worker's run; the only note is the bare `import Mathlib`, which is form and not raised. Elaboration of `Suggested.lean`: exit 0, no output; the file has no declaration, no `sorry` and no `set_option`, so no signature comparison and no one-tactic probe applies.
- Files changed since `7ca2867`: the READMEs of AutomorphicSpectralTheory and GanGrossPrasadUnitaryGroups, both roadmap folders of this pull request with reviews of their own; this README cites nothing they changed. The description states both changes (AL.0.6.1 and AnalyticNumberTheoryPartI §2.3a; NonordinaryCMSpecialValues §1.3 for §3.1).
- Overlaps: #4629 changes this README without conflict (its conflicts with this pull request are in two other READMEs) and #5417 merges cleanly, as the description says; no id this README cites is dropped by an open pull request and this pull request drops none of this roadmap's ids. The ids several pull requests add to suppliers (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this README: the second to merge renumbers its addition and its citations.
- Pull request text: the title and the whole live description (head `94f6fb5`) were read; every sentence naming this roadmap (the three notes on it, the sentence in the consumer-statements bullet, and the paragraphs on #4629, #4628, #5059 and the shared folders) was checked against the README and the heads.

Downstream use: not repeated; this is an incremental re-review and no statement changed.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting and ModularityAndLanglandsExtensionsPartII (the third list is empty); nothing shared.

Source independence: changed passages only; no passage changed, so 0 passages compared with 0 sources. Largest share BCGP25, as in the previous review. No layer added, removed or reordered, so the contents were not compared again.

Research link: Layer 6 states Theorems A and B and Theorems 9.5.1–9.5.5 of Boxer–Calegari–Gee–Pilloni (2025), Layer 7 their Theorem 10.2.1 with the Galois types of Fité–Kedlaya–Rotger–Sutherland (2012), and Layer 9 their Theorem 10.3.9; the roadmap builds on their 2021 potential modularity paper. This rests on the README and the sources read.

## Not verifiable

- KIS99, THORNE17 and FC90: settled as uncertified, no text.

Automatic checks set aside as false positives: run by hand, the check for changes outside the folder lists the other roadmap folders of this pull request (53 files), which are the pull request's own and have reviews of their own; no file outside those folders is changed.

## Source issues

- **Misprint** in BCGP25 at §10.1, condition (3), p. 209: the source says the excluded characteristic polynomial is x⁴ ± x³ + 2x² ± x + 1, both odd signs written alike; it should be x⁴ ± x³ + 2x² ∓ x + 1, the reductions of (x² ∓ x + 2)², since the multiplier is −1 modulo 3; affects nothing.

## For the human reviewers

- Scope: BCGP25, the source with the largest share of the locators, is cited as arXiv v1 (2025), a preprint; the README's References give no journal publication for it.

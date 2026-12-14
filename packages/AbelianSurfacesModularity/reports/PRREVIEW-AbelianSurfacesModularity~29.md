# Review of AbelianSurfacesModularity (pull request #4856 at 7ca2867)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `a3c0f35` (0 lines), so this round read the pull request's title and description against this head. The folder is accepted with no finding. There are two small corrections, both to the description (its opening counts say 142 closed declarations where the title and the head give 149, and one sentence on this roadmap cites "§§2.6 and 2.9" without naming the roadmap they belong to), and two format notes carried from the previous review; none blocks. One scope fact is left for the human reviewers.

## C01 — The description's opening counts (142, 124, 18) no longer agree with its title or with the head (149)

The title says "Close 149 declared supplier gaps", while the first paragraph says "This pull request closes 142 of these declarations", and its breakdown, "124 gap declarations become ordinary citations" plus "18 declarations closed by statements of the consumer", also sums to 142. A reader cannot tell which number describes the change.

Counting the distinct `gap:<slug>` tokens of each changed README at the merge base `66d1f26` that are absent at this head gives 149, in 27 roadmaps, none added; at `a3c0f35` the same count was 139. The ten added since include the seven of QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups (5 → 12 removed there), which the description's own bullet on that roadmap already reports ("Seven more of its contracts are closed"). The opening sentence would read "closes 149 of these declarations", with the two sub-counts raised so that they sum to 149.

## C02 — "§§2.6 and 2.9 make π spherical at good ordinary primes" names no roadmap, and this roadmap's own §2.6 is another statement

In the note "The rest of AbelianSurfacesModularity", the sentence on `gap:ordinary-spherical-attachment` reads as a citation of this roadmap's sections. Its §2.6 is "The residual hypotheses for image A₅(b) after CM base change", and it has no §2.9 (Layer 2 ends at §2.7). The sections meant are GSp4NonregularModularityLifting §2.6 (pure general-type monodromy upgrade) and §2.9 (ordinary local–global compatibility at p), as the README's §§6.2 and 9.4 cite them (line 1052: "GSp4NonregularModularityLifting §2.6 at 2 and §2.9 at 3"). Writing "GSp4NonregularModularityLifting §§2.6 and 2.9, cited in §§6.2 and 9.4, make π spherical …" would fix it.

## N01 — README, line-number locators in Layers 7 to 9, the library contracts and the References

Lines still cite a line of a text extraction ("BCGP25 Lemma 10.3.6 and proof, §10.3, pp. 219–221, line 10182" in §9.3) or give a line number after a library file. A reader holding the arXiv version cannot resolve the first kind and the second drifts with the next commit. Dropping the line numbers and keeping the theorem, section, page, declaration and file fixes both.

## N02 — The same three supplier sections are cited under two numberings

The *Needs:* lines of §§2.3, 2.5, 3.1 and 3.2 cite PotentialAutomorphyInfrastructurePartII §§5.2, 5.4 and 0.9, while the statement of §2.3 (line 283), the route and the parenthesis of §2.5 (lines 317 and 329), Scope and ownership (line 1086) and the supplier contracts (lines 1167 and 1179) still say `PL.4`, `PL.4/relaxed-adequacy` and `PL.0` for the same sections. Writing §5.2, §5.4 and §0.9 there too would give one name each.

## Previous findings

The previous report has no finding (R). Its two remarks:

- N01 (line-number locators) — not repaired: the folder is unchanged; e.g. §9.3 still has "pp. 219–221, line 10182". Written again as N01 above.
- N02 (two numberings for PotentialAutomorphyInfrastructurePartII) — not repaired: lines 283, 317, 329, 1086, 1167 and 1179 still say `PL.4` or `PL.0`. Written again as N02 above.

## Supplier citations of the changed sections

No section changed since `a3c0f35`. The rows are the supplier sections the description names for this roadmap, resolved at this head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.3 | ModularityAndLanglandsExtensions §§3.9, 3.26, 3.28 | yes: "3.28 Discrete representations of `GSp₄` not of general type have reducible Galois representations", "3.9 Discrete automorphic representations of `GSp₄` …" | yes | the description's case `k_v = l_v = 2` lies in the range `k_v ≥ l_v ≥ 2`, `k_v ≡ l_v mod 2` that the contract quotes for §3.28 |
| §0.3 | ArithmeticGaloisRepresentations §5.3 | yes (contract: "Recognition on a dense subset") | yes | in the *Needs:* line of §0.3 and in the contract, as the description says |
| §§0.3, 6.2, 9.4 | GSp4NonregularModularityLifting §§2.6, 2.9 | yes: "2.6 Pure general-type monodromy upgrade", "2.9 Ordinary local–global compatibility at p" (added by this pull request) | yes | the sections C02 concerns |
| §§4.13, 5.1–5.3, 9.3 | NeronModelsAndSemistableAbelianVarieties §6.15 | yes: "6.15 Local constancy in `p`-adic families" (added by this pull request) | yes | as the description says |
| §3.1 | OrdinaryAutomorphicFormsAndModularityLifting §2.16 | yes: "2.16 Dyadic Hida families through parallel weight one" (added by this pull request) | yes | as the description says |
| §0.1 | EndoscopicTransferAndUnitaryTraceComparison §11.0h; ModularityAndLanglandsExtensions §1.11 | yes: "11.0h Symplectic and orthogonal global classification and the rank-four transfers" | yes, as read in the earlier reviews | the description's sentence on the Weil–Deligne witness agrees with the eighth API bullet of §0.1 |
| §§8.1, 9.1 | ArithmeticStatisticsPartVIII, "Mod l hyperelliptic monodromy is symplectic" and "Finite level monodromy of the polynomial family" | yes, both headings on `main` (units without ids) | yes, as read in the earlier reviews | a supplier this pull request adds; the description names it ("with a new one for ArithmeticStatisticsPartVIII"); earlier in the merge order |
| §4.13 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1.20, R07.1.30 | cited in the *Needs:* line of §4.13 and the contract | yes, as read in the earlier reviews | Raynaud at `e = 1 < 2` |

## Verified sound

The diff changes no statement; the rows are for statements the description cites and for the description itself.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §9.1 (the description's "x = 1/X" sentence): the six-branch family restricts to the monic quintic family | `θ₆ = 0`, `c = −(θ₁⋯θ₅)⁻¹`, `x = 1/X`, `y = Y/X³` | `Y²/X⁶ = c·X⁻⁶·∏(1 − θ_iX) = c·(−1)⁵(θ₁⋯θ₅)·X⁻⁶·∏(X − θ_i⁻¹)`; `c·(−θ₁⋯θ₅) = 1`; so `Y² = ∏(X − θ_i⁻¹)` | true | none |
| §9.3, Check: an unramified order-5 image has no ordinary filtration | order of 2 modulo 5 | 2, 4, 3, 1: order 4, so `x⁴+x³+x²+x+1` is irreducible over 𝔽₂ and the 4-dimensional action has no rank-two quotient | true | none |
| §9.3: `λ^∨ = −λ` equivalent to `λ^∨ = λ` | `W` killed by 2 | `−1 = 1` on `Hom(W, W^D)` | true | none |
| Title: 149 closed declarations | merge base `66d1f26` against this head and against `a3c0f35` | 149 slugs gone in 27 roadmaps, 0 added (139 at `a3c0f35`); this folder 10 → 0 | title true; opening paragraph says 142 | C01 |
| Description: "51 README files and eight Lean files" | changed files against the merge base | 51 `README.md`, 8 `Suggested.lean`, all in the pull request's roadmap folders | true | none |
| Description: this roadmap's ten contracts | the slugs at the merge base | 1 (forward-singular-spin-transfer) + 2 (deductions) + 7 (3 new units, 2 citations, 2 own statements in §§1.6, 2.7, 9.3–9.4) = 10; `gap:` count at head 0 | true | none (C02 on one sentence) |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `a3c0f35`.

- Source locators checked against the text: 0 new; no passage changed, so the seeded sample falls in no changed passage.
- Cross-roadmap citations resolved at this head: 8 rows above, in 8 suppliers.
- Record against the merge base: 10 layers, none removed, retitled or added; headings 0 removed, 3 added (§§1.6, 2.7, the supplier subsection for ArithmeticStatisticsPartVIII); no Lean declaration removed or added.
- Supplier order: `depcheck: 29 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass; the only note is the bare `import Mathlib`, which is form and not raised. Changes outside the pull request's own roadmap folders: none. Elaboration of `Suggested.lean`: exit 0, no output; the file has no declaration, no `sorry` and no `set_option`, so no signature comparison and no one-tactic probe applies.
- Overlaps: #4629 conflicts with this pull request in two other READMEs, not this one; #5417 merges cleanly; no id this README cites is dropped by an open pull request and this pull request drops none of this roadmap's ids. The ids several pull requests add to suppliers (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this README: the second to merge renumbers its addition and its citations.
- Pull request text: the title and the whole live description (head `7ca2867`) were read; the four notes on this roadmap ("A gap closed by a deduction", "Two more gaps closed by deductions", "The rest of AbelianSurfacesModularity", and the sentence in the consumer-statements bullet) were each checked against the README's *Needs:* lines and contracts.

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

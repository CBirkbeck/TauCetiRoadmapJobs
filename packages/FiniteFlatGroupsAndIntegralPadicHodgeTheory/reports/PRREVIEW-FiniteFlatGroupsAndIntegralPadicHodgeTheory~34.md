# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #5289 at aa3a6a0)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `ad44e75` (0 lines), so this round read the pull request's title and description against this head. Accepted, with no finding: the title's 51 closed declarations, the 35 units in 12 suppliers, the 29 changed files and every sentence about this roadmap agree with the head. No small correction; two format notes carried from the previous review, neither blocking; nothing is left for a human to decide.

## N01 — Several Checks of the new units cite sections their `*Needs:*` lines do not list

Untouched since the previous review. In §R07.4.42, §R07.1.26 and ProfiniteCohomology Layer 9; in §R07.6.12, §§R07.1.34 and R07.6.1; in §R07.3.22, §§R07.5.6, R07.3.18 and R07.3.20; in §R07.3.20, §§R07.3.9 and R07.1.26; in §R07.5.17, PadicLocalLanglandsForGL2Qp §§2.6–2.7. Add them, or mark them as used by the Checks only.

## N02 — Untouched text: the library-contract headings name older pins

`### From Mathlib (pinned at 1b1ccf4)` and `### From Tau Ceti (pinned at 2fd255d)` (lines 9308, 9333) name older revisions than the repository's pins (`9a422c5`, `f98bd9c`), while the entry this pull request adds under the second states `f98bd9c` (line 9375). Update the headings or drop the pins from them. The description says that this is so.

## Previous findings

The previous review, of `ad44e75`, raised no finding (no R-numbered point) and no small correction. Its format notes at this head:

- N01 — not repaired: the `*Needs:*` lines are unchanged; carried as N01.
- N02 — not repaired: both headings unchanged; carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §R07.4.15 / §R07.4.41, Frobenius of `𝔖{1}` in a basis (untouched; the description's first note cites it) | `E_r = E·φ(E)⋯φ^{r−1}(E)`, `r = 1, 2`; the dual `𝔖{−1}` | `φ(E_1) = φ(E) = E_2/E`; `φ(E_r) = E_{r+1}/E`, so `aE_r ↦ E^{−1}φ(a)E_{r+1}`: a pole, `x ↦ c_E E^{−1}φ(x)`. Dual: `φ(e^∨) = c_E^{−1}Ee^∨`, cokernel `𝔖/E`, height `≤ 1`, not `≤ 0` | holds; line 5851 reads `c_E E^{−1}φ(x)`, as the description says | none |

The rows for the untouched statements stand as in the previous review, of `ad44e75`.

The diff of the folder is empty, so no changed section cites another roadmap and there is no table of supplier citations this round.

- Source locators read against the text: none new; no passage of the folder changed.
- Library declarations opened: none; pins read from `lake-manifest.json` (Tau Ceti `f98bd9c`, Mathlib `9a422c5`), as the description and line 9375 state.
- Cross-roadmap citations resolved: 9 of the description's about this folder, read in the consumers at this head: ModpRepresentationsOfGL2OverLocalFields §1.1 cites R07.5.16 (line 455), §1.4 cites PadicLocalLanglandsForGL2Qp §6.13 (line 552), §2.4 cites R07.5.17 and R07.5.18 (lines 810, 827); SmallRamificationAndAbelianVarietyBaseCasesPartII cites R07.3.20–R07.3.22 and R07.6.11; BreuilKisinModules R07.4.41; LocalGaloisDeformationRingsPartII R07.4.42; ModularityAndLanglandsExtensionsPartII R07.4.43; EnriquesSurfacesAndIntegralNonexistence R07.6.12; PadicPeriodRings (line 900) cites §R07.3.0, which is at line 4155 of this README.
- Dependency check: `depcheck: 36 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note on the bare `import Mathlib`). Elaboration of `Suggested.lean`, unchanged: no error, 7 warnings, all `sorry`. No statement touched, so no one-tactic probe.
- Seeded sample: none of the 15 targets lies in a changed passage (there is none); not re-read.
- The pull request's text against the head. Gap tokens present at the merge base `c62fffa` and absent at the head, per README: 51 in 14 consumers (7+1+1+7+6+2+8+4+2+1+3+3+5+1), as the title says; no README gains a token. The bullets give 35 + 2 + 4 + 5 + 4 + 1 = 51: 35 citations in 13 consumers (3+1+1+2+4+2+8+1+1+3+3+5+1), of which 26 of new units and 9 of statements on main (AdicCoefficientsAndComparisonsPartII 3, LocalGaloisDeformationRingsPartII 2, EnriquesSurfacesAndIntegralNonexistence 1, SmallRamificationAndAbelianVarietyBaseCasesPartII 1, PotentialAutomorphyDworkMotivesPartII 2); 2 stated in EnriquesSurfacesAndIntegralNonexistence; 4 settled in AdicCoefficientsAndComparisonsPartII; 5 closed in CstConjectureForDaggerVarieties; 4 cited in ModpRepresentationsOfGL2OverLocalFields; 1 stated in ModularityAndLanglandsExtensionsPartII. The table of declarations not closed has 19 entries, as its lead sentence says; CstConjectureForDaggerVarieties keeps 16 tokens = 3 + 12 + 1, as stated. The table of new units sums to 35 in 12 suppliers and its row for this roadmap lists exactly the 11 headings the folder gains, with the consumers that cite them. Files: 24 READMEs and 5 `Suggested.lean` files, the five the description names; nothing changes outside the 24 folders. The two notes on §R07.4.15 and the note on the older pins describe this folder at the head. `fl-acris-truncation`, declared against this roadmap, stays in SmallRamificationAndAbelianVarietyBaseCasesPartII (4 mentions), as the table says. The description beyond the quoted part was read as it stands on the pull request; there the branch has one later commit, in CstConjectureForDaggerVarieties only, and the title and that roadmap's bullet (52, six) follow it, which is outside this head.
- Record: 7 layers at the merge base, none removed or retitled; 0 headings removed, 11 added; no Lean declaration removed or restated.

Overlap check: read PadicHodgeTheory, BreuilKisinModules, PadicPeriodRings; nothing shared beyond what the earlier reviews record (PrismaticCohomologyPartII owns the Breuil–Kisin twist, PadicLocalLanglandsForGL2Qp the `ℚ_p` classification; both cited). No open pull request drops an id this README cites; the one other open pull request that changes this folder merges cleanly with this one. AlgebraicModuliForArithmeticGeometry §7.10.3 is added by three open pull requests (the second to merge renumbers its addition and its citations); the description says so.

Source independence: changed passages only. 0 passages compared with 0 sources, since the folder has no changed passage; none shared. Largest share and contents not compared again, since no layer is added, removed or reordered.

Research link: the README places the roadmap in finite flat group schemes and integral `p`-adic Hodge theory (Raynaud 1974, Fontaine–Laffaille 1982, Fontaine 1985, Kisin 2006). The new units are inputs used by Newton–Thorne 2021, Le–Le Hung–Levin–Morra 2023, Barthel–Livné 1994 and Schröer 2021. Rests on the README and the texts read.

## Not verifiable

- Barthel–Livné, Duke Math. J. 75 (1994) and J. Number Theory 55 (1995): both paywalled and not read; Proposition 18 is checked only through Paškūnas, Hu, Breuil–Paškūnas and Colmez–Dospinescu–Nizioł (as in the previous reviews).
- LLHLM23 Lemma 7.2.10(1): its proof refers to LLHLM18, Lemma 3.11, not read (as in the previous reviews).
- Kisin 2006: recorded as uncertified.
- The 15 seeded sample targets: untouched and unaffected, not re-read.
- The description's statements about the mathematics of the other 23 folders, and its counts of the files #4628 and #4629 edit: left to the reviews of those folders.

## Source issues

- none

## For the human reviewers

- none

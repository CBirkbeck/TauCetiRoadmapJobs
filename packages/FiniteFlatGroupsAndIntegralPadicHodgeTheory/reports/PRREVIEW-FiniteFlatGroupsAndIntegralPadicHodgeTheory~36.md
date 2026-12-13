# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #5289 at 39804a1)

**Verdict:** accepted

**Summary.** An incremental re-review: accepted, with no finding. The folder is unchanged since `4afc439` (0 lines), so this round read the pull request's title and description against this head; every sentence checked agrees with it (55 gap tokens gone, 35 new units in 12 suppliers, 24 READMEs and 6 `Suggested.lean` files, the eleven new units of this roadmap and their consumers' citations). No small correction; three format notes carried from the previous review, none blocking; nothing is left for a human to decide.

## N01 — Several Checks of the new units cite sections their `*Needs:*` lines do not list

Untouched since the previous review. In §R07.4.42, §R07.1.26 and ProfiniteCohomology Layer 9; in §R07.6.12, §§R07.1.34 and R07.6.1; in §R07.3.22, §§R07.5.6, R07.3.18 and R07.3.20; in §R07.3.20, §§R07.3.9 and R07.1.26; in §R07.5.17, PadicLocalLanglandsForGL2Qp §§2.6–2.7. Add them, or mark them as used by the Checks only.

## N02 — The library-contract headings name older pins

`### From Mathlib (pinned at 1b1ccf4)` and `### From Tau Ceti (pinned at 2fd255d)` (lines 9308, 9333) name older revisions than the repository's pins (`9a422c5`, `f98bd9c`), while the entry this pull request adds under the second states `f98bd9c` (line 9375). Update the headings or drop the pins from them.

## N03 — ModularCurves is cited by two numberings, sometimes in one line

For example "Layers 0.4 … and `0E`" (§R07.1.2, line 302) and "Layers 0.3, 0.10 and `7E`" (§R07.1.9, line 650). Every former label still resolves through ModularCurves' table of labels used by other roadmaps, and `main` has the same mixture; a later pass could write the new ids throughout.

## Previous findings

The previous review, of `4afc439`, raised no finding (no R-numbered point) and no small correction. Its format notes at this head:

- N01 — not repaired: the `*Needs:*` lines of the new units are unchanged; carried as N01.
- N02 — not repaired: both headings unchanged; carried as N02.
- N03 — not repaired: the mixed ModularCurves labels are unchanged; carried as N03.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §R07.4.41, Frobenius of `𝔖{1}` in a basis (named in the description's table of new units; cited by BreuilKisinModules) | change of basis `e ↦ be`; `𝔖{1} ⊗ 𝔖{−1}`; `n = 0`; `𝔖{−1}`; `p = 2, 3` in the `A_inf` Check | `φ(be) = φ(b)b⁻¹c_E·E⁻¹(be)`; `c_EE⁻¹·c_E⁻¹E = 1`; `c_E⁰E⁰ = 1`; cokernel `𝔖/E`, height 1 not 0; `θ̃(ξ̃)`: `1 + (−1) = 0`, `1 + ζ₃ + ζ₃² = 0` | holds; simple pole, as BreuilKisinModules quotes it (`x ↦ c_E E⁻¹ φ(x)`, `c_E ∈ 𝔖^×`) | none |

The rows for the untouched statements stand as in the previous review, of `4afc439`. No section of this folder changed, so there is no changed supplier citation to tabulate.

- The pull request's text against the head. Title: gap tokens at the merge base `66d1f26` and absent at the head number 55, in 14 consumers (7+2+1+8+6+2+8+4+2+3+3+3+5+1); the description's bullets give 35+2+4+6+4+1+2+1 = 55. Table of new units: 11+6+3+3+2+1+2+1+1+3+1+1 = 35 in 12 suppliers. Files: 30 changed against the merge base, 24 READMEs and the 6 `Suggested.lean` files the description names; nothing outside the 24 folders.
- This folder against the description: 508 insertions, 7 deletions, the 11 headings §§R07.3.20–R07.3.22, R07.4.41–R07.4.43, R07.5.16–R07.5.18, R07.6.11, R07.6.12 added, none removed, no Lean declaration changed, as its row says. §R07.3.0 states the realization comparisons for a `p`-adic field with perfect residue field, as the sentence on PadicPeriodRings §6.2 says.
- Cross-roadmap citations resolved at this head: SmallRamificationAndAbelianVarietyBaseCasesPartII cites §§R07.3.20–R07.3.22 and R07.6.11 and keeps `fl-acris-truncation`; BreuilKisinModules §R07.4.41; LocalGaloisDeformationRingsPartII §R07.4.42; ModularityAndLanglandsExtensionsPartII §R07.4.43; EnriquesSurfacesAndIntegralNonexistence §R07.6.12; ModpRepresentationsOfGL2OverLocalFields §R07.5.16 in its §1.1 and §§R07.5.17–R07.5.18 from its §2.4 on. AutomorphicCongruences keeps 19 declarations against 11 roadmaps, as the description says.
- Library: pins read from `lake-manifest.json` (Tau Ceti `f98bd9c`, Mathlib `9a422c5`), unchanged.
- Dependency check: `depcheck: 29 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note on the bare `import Mathlib`). Elaboration of `Suggested.lean`: no error, 7 warnings, all `sorry`. No statement touched, so no one-tactic probe.
- Seeded sample: the folder is unchanged, so none of the 15 targets lies in a changed passage; not re-read against the sources.
- Record: 7 layers at the merge base, none removed or retitled; 0 headings removed, 11 added.

Overlap check: read PadicHodgeTheory, BreuilKisinModules, PadicDifferentialEquationsAndRigidCohomology; nothing shared beyond what the earlier reviews record (PrismaticCohomologyPartII owns the Breuil–Kisin twist, PadicLocalLanglandsForGL2Qp the `ℚ_p` classification; both cited). No open pull request drops an id this README cites; the one other open pull request that changes this folder merges cleanly with this one. AlgebraicModuliForArithmeticGeometry §7.10.3 is added by three open pull requests (the second to merge renumbers its addition and its citations).

Source independence: changed passages only. 0 changed lines, so 0 passages compared with 0 sources; none shared. Largest share and contents not compared again, since no layer is added, removed or reordered.

Research link: the README places the roadmap in finite flat group schemes and integral `p`-adic Hodge theory (Raynaud 1974, Fontaine–Laffaille 1982, Fontaine 1985, Kisin 2006). The new units are inputs used by Newton–Thorne 2021, Le–Le Hung–Levin–Morra 2023, Barthel–Livné 1994 and Schröer 2021. Rests on the README and the texts read.

## Not verifiable

- Barthel–Livné, Duke Math. J. 75 (1994) and J. Number Theory 55 (1995): both paywalled and not read (as in the previous reviews).
- LLHLM23 Lemma 7.2.10(1): its proof refers to LLHLM18, Lemma 3.11, not read (as in the previous reviews).
- Kisin 2006: recorded as uncertified.
- The 15 seeded sample targets: statements untouched, not re-read against their sources.
- The description beyond the point where its quotation is cut, and its statements about the mathematics of the other 23 folders: outside this check; left to the reviews of those folders.

## Source issues

- none

## For the human reviewers

- none

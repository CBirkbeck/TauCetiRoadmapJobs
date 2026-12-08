# Review of BreuilKisinModules (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `5ae1938` (0 lines), so this round checked the two supplier READMEs that did change (PadicPeriodRings, PadicHodgeTheory) against the citations made here, and the pull request's title and description against this head. The previous report had no findings; its one open question, which roadmap proves the injectivity of `K ⊗_{K₀} B_st → B_dR` for every `K`, is now answered by the suppliers: PadicPeriodRings §5.5 states and owns it, and this roadmap's citation of §§5.4–5.5 points at it. The description agrees with the folder's change and with the head. No findings, no small corrections and no format notes; nothing is left for a human beyond the final approval.

## Previous findings

- (The previous report had no findings R01, …, no small corrections and no format notes.)
- Question for the author (the tensor embedding `K ⊗_{K₀} B_st → B_dR`) — settled: PadicPeriodRings §5.5 now reads "construct and prove injective the `K`-algebra maps `K⊗_{K₀}B_st⁺→B_dR⁺` and `K⊗_{K₀}B_st→B_dR`" for every `K` of its Conventions, with the transcendence of the logarithm as its proof; PadicHodgeTheory §0.5 imports it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| *Conventions*, filtration of `D_st`: embedding of PadicPeriodRings §§5.4–5.5 with `log π = 0` | `π = p`; `π^e = p·v` general; `K = Frac W(𝔽_p(s)^perf)` | §5.5: `u_π ↦ log([π♭]/π) + (c + log v)/e`; `c = −log v ∈ K` gives `log([π♭]/π)`; `π = p`: `v = 1`, `c = 0`, branches agree; general `K` covered | holds |
| *Conventions*, monodromy: `N(log[π♭]) = 1 = −e ·` absolute | absolute value in both suppliers | PadicPeriodRings §5.5 `N_p(u_π) = −1/e_K`; PadicHodgeTheory §0.5 `N(u_π) = −1/e_K`; `−e · (−1/e) = 1` | holds |
| *Conventions*: the branch `log_K(p) = 0` of PadicHodgeTheory §0.5 sends `log[π♭]` to `log([π♭]/π) + log_K(π)` | §0.5 at this head | §0.5: image of `u_π` is "the supplier's `log_dR([π^♭]/π)+log_K(π)`", `log_K(π) = (c + log v)/e`, `c = 0` | holds |
| Supplier contract, PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1, 5.2, 5.4, 5.5, 6.1–6.2, 7.1–7.3, 1.1–1.2, 2.1 | each heading at this head; hunks changed since `5ae1938` | all are headings; changes in 3.2, 4.1–4.2, 5.1–5.2, 7.1–7.3 add text or re-point implementation links, remove no cited statement; 5.5 and 7.2 gain targets | holds |
| Supplier contract, PadicHodgeTheory §§0.5, 0.6, 3.4–3.5 | hunks changed since `5ae1938` | §0.5 keeps `A_max`, absolute monodromy, the logarithm extension; it now imports the tensor embedding from PadicPeriodRings §5.5; §§0.6, 3.4–3.5 untouched | holds |
| Declared gaps | both slugs | README contracts unchanged; PadicHodgeTheory §0.6 and FiniteFlatGroupsAndIntegralPadicHodgeTheory unchanged since `5ae1938` | still declared |

The rows of the previous review, of `5ae1938`, stand for every statement of the folder: the diff changes none.

- Changed passages in the folder: none. Outside it since `5ae1938`: `TauCetiRoadmap/PadicPeriodRings/README.md` (116 lines) and `TauCetiRoadmap/PadicHodgeTheory/README.md` (24 lines), both read hunk by hunk where this roadmap cites them; each has a review of its own.
- Cross-roadmap citations resolved at this head: 13 PadicPeriodRings section ranges and PadicHodgeTheory §§0.5, 0.6; PadicPeriodRings §§5.4–5.5 re-read in full.
- Source locators: the change contains none in this folder; the seeded sample falls in no changed passage.
- Record: 7 layers at the merge base `e13c39f` and at the head, no heading or Lean declaration removed, added or retitled (44 lines of citations against main).
- Pull request text, checked against the head: merge base `e13c39f` and the BreuilKisinModules roadmap on it; "eight layers with 42 numbered sections" (8 layer headings, 42 numbered sections counted); the migration table rows used by this folder (old §1.5 → §§3.1–3.3, old §3 → §§4.1–4.3, old §4.1 → §§3.1–3.3, 5.1–5.5, old §4.2 → §§6.1–6.3, old §4.3 → §§7.1–7.4) agree with every replaced citation of the folder's diff; "Suggested.lean changes … remain documentation only" (here one docstring line); "this repair changes two READMEs" (the two above); the §5.5 branch-parameter and §7.2 period-line sentences agree with those sections. All 48 changed files lie in roadmap folders the pull request owns.
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 162 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/BreuilKisinModules/Suggested.lean` exits 0 with no output; the file declares nothing (its docstring says what each headline lacks), so there is no signature to compare and nothing for the one-tactic probe.
- Overlap check: read PrismaticCohomologyPartIII, CohomologyComparisons, PrismaticCohomologyPartIV and ShortGRH/CrystallineRepresentationsAndKisinModules; nothing shared. The tensor embedding has one owner, PadicPeriodRings §5.5, cited here and by PadicHodgeTheory §0.5.

Source independence: changed passages only: 0 passages changed in the folder, so none compared; largest share DuLiu2026, 31 of about 115 source citations, as in the previous review. Contents not compared: no layer added, removed or reordered.

Research link: Layers 5 and 7 are Liu's classification of semistable lattices by `(φ, Ĝ)`-modules (Liu 2010) in Du–Liu's prismatic form and Du–Liu's log-prismatic F-crystal equivalence (2026), the semistable analogue of Bhatt–Scholze (2023); Layer 6 is Liu's independence of the uniformiser (2018). Rests on the README Summary and its References.

## Not verifiable

- Breuil1997 and Liu2007 are recorded as uncertified and were not opened; no changed passage cites them.
- The description's counts of its own tooling (977 roadmaps, 2,326 parsed citations, the 406-pull-request audit) were not recomputed; they concern no statement of this folder.
- The downstream-use check belongs to a full review and was not repeated; the change alters no statement.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new PadicPeriodRings numbering was applied: each citation of PadicPeriodRings in this folder was checked to point, under the new numbers, at the section stating what is cited; no remark was raised on renumbering.

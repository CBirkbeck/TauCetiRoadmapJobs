# Review of NormsOfThetaLiftsAndExchangeIdentities (pull request #3415 at 06d5fff)
Folder: `TauCetiRoadmap/ShortGRH/NormsOfThetaLiftsAndExchangeIdentities/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `3bbfe1e`. It checked the renaming of 7.3 (a) to "the gluing identity" (Layer 7 introduction, heading and statement of 7.3, module docstring), the new sentence naming what the formal proof calls (a), every passage citing 7.3 (a) and the citations into the other roadmaps this pull request changes: no statement changes, (a) still follows from 7.1 (d), (e) with the constants `c°_i`, the formal proof's docstring at the cited declaration does say "the seesaw identity", and no roadmap links to the renamed heading. Accepted with no finding, one small correction (a wrong item letter in the docstring bullet the change rewords) and no format note; the standing facts about the unpublished formal proof the roadmap follows remain for the human reviewers.

## C01 — The module docstring cites the orthogonality of the glued forms to the false lifts as 7.3 (c); it is 7.3 (b)

The bullet of the module docstring that this change rewords (`Suggested.lean`, lines 29–31) lists "the gluing identity and the orthogonality of the glued forms to the false lifts (7.3 (a), (c))". In the README, 7.3 (b) is the orthogonality of `glue_ϑ(Θ° y)` to the false lifts and 7.3 (c) is the injectivity of `Θ°` (README lines 1739–1743). A reader who follows the locator to find the missing headline therefore lands on the wrong statement. The slip predates this change, but it sits in the parenthesis that locates the renamed identity. Read "(7.3 (a), (b))".

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 7.3 (a), renamed "gluing identity": `c′_ϑ·glue_ϑ^*∘Θ_{j,ϑ} = Θ°` | 7.1 (e) multiplied by `c′_ϑ`, then 7.1 (d) | left: `Σ_i M^{l₁}c_{γ_i}#Γ∫y·(c′_ϑΞ_{ϑ,i})⟨ζ_i,θ°⟩ = Σ_i M^{l₁}c_{γ_i}#Γ·c″∫y𝖥_i⟨ζ_i,θ°⟩`; right: `Σ_i c°_i∫y𝖥_i⟨ζ_i,θ°⟩`, `c°_i = M^{l₁}c_{γ_i}#Γc″` | equal; statement unchanged by the rename |
| 7.3 (a): the scalar passes the inner product unconjugated | `⟨ζ, c′w⟩` with the inner product conjugate-linear in the first slot | `c′⟨ζ,w⟩`; the formal proof uses `inner_smul_right` (GluingMaps.lean line 1055) | consistent |
| 7.3 (a) at `ϑ = 1` and `𝒢(W_j) = 0` | trivial twist; zero space of good forms | `Θ° = c′_1·glue_1^*Θ_{j,1}`, the formal definition of `Θ°` (line 1035); for `𝒢 = 0` both sides are `0` | holds; (d) needs `d_T > 0`, cited (SecondMomentsOfPoincareSeries §5.7 (c)) |
| 7.4 method, which uses 7.3 (a) by number | `⟨Θy′, glue·glue^*Θy⟩` | `⟨glue^*Θy′, glue^*Θy⟩ = conj(c′⁻¹)c′⁻¹⟨Θ°y′,Θ°y⟩ = \|c′_ϑ\|⁻²⟨Θ°y′,Θ°y⟩` | agrees with the README |
| 7.3 (d), which depends on (a) | 7.1 (d) `\|c′_ϑ\|² = C/Γ_j(ϑ)`; `ϑ = 1` | `Γ_j(ϑ)/Γ_j(1) = (C/\|c′_ϑ\|²)/(C/\|c′_1\|²) = \|c′_1\|²/\|c′_ϑ\|²`; at `ϑ = 1`: `1` | holds |
| Layer 7 introduction (changed line): "`c′_ϑ` of Layer 4" | 4.3 (a), line 1061; 7.1 (d), line 1674 | 4.3: `c′_ϑΞ^ex = 𝖥_i`; 7.1: `c′_ϑΞ = c″𝖥_i` with `Ξ = c″Ξ^ex`, so `c′c″Ξ^ex = c″𝖥_i` | the two agree; `c′_ϑ` is Layer 4's |
| New sentence: "[ShortProof] calls (a) the seesaw identity (`New.Rows.twistFactor_smul_adjoint_glue_comp`)" | [ShortProof] `New/OneLift/ComparisonOperator/GluingMaps.lean`, pinned commit | docstring at line 1049 names it "The seesaw identity"; the statement at line 1053 is `twistFactor j ϑ • (glue j ϑ).adjoint ∘ₗ goodLift ϑ j = periodLift j` | accurate; the declaration is already in the pointer line of 7.3 |
| `Suggested.lean` docstring, lines 29–30 | README 7.3 (b), (c) | orthogonality is (b), injectivity is (c); the docstring says "(7.3 (a), (c))" | C01 |
| Renamed heading 7.3: subject and id kept | merge-base README against head | `### 7.3` at line 1719 both sides; Θ°, the identity (a) and orthogonality kept; links to the old anchor on main and at open heads: 0 | no record change |
| Description: "Fifteen headings are retitled"; the row for this roadmap | heading lines of the diff | 4 + 3 + 1 + 5 + 2 = 15; for this roadmap "(seesaw identity)" of 7.3 (a) becomes "the gluing identity" | as stated |
| Description: "in the five `Suggested.lean` files that change, only module docstrings do" | this file's hunk | line 29 lies inside the module docstring (lines 3–36); 0 declarations | as stated |

- Changed passages: 5 (the Layer 7 introduction's sentence, the 7.3 heading, the label of 7.3 (a), the new sentence after 7.3 (d), the docstring bullet); every passage citing 7.3 (a) read (7.4 method, the overview's formula at line 22, the docstring): none uses the old name.
- Source locators checked: 1, [ShortProof] `GluingMaps.lean` lines 999, 1034–1055, read from the worker's sources cache, which fetched it from the named repository at the pinned commit. No target of the seeded sample falls in the changed text.
- Cross-roadmap citations resolved again in the roadmaps this pull request changes: ThetaLiftChainsAndTheSeesawIdentity §§2.5, 2.7, 3.5 (headings at lines 707, 762, 1344, unchanged); DeterminantsOfThetaLiftChains §§2.1, 2.2 (its only change is in 5.9, not cited here); WeilRepresentationsOnBanachSpacesOfData §§5.3, 5.4, 6.9, 8.10, 9.3 (its changes are in 7.4 and 8.8, not cited); SecondMomentsOfPoincareSeries §§2.3, 5.7 (on main, unchanged).
- Library declarations opened: 0 (the change names none at the pins).
- Record: against the merge base, no layer, heading id or item removed; one heading retitled with its subject kept; no Lean declaration removed or added.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ShortGRH/NormsOfThetaLiftsAndExchangeIdentities/Suggested.lean` exits 0 with no output; the file declares nothing, so the `#check` pass and the one-tactic probe were empty.
- Automatic checks: the worker's run passed all. A rerun for this folder alone lists the 14 files of the pull request's other folders and the family index as outside the folder. The brief names them as the pull request's own, and the diff excluding them is empty.

Overlap check: read ThetaLiftsForDefiniteUnitaryGroups, RowTowerAndRallisIdentities, SeesawForThetaChains, ThetaKernelsForUnitaryDualPairs (open), DeterminantsOfThetaLiftChains, ShortGRH, SiegelWeilAndRallisFormulasOnUnitaryGroups (main). The change adds no object. SeesawForThetaChains owns the seesaw identity of its own chain (its 6.14), not the identity of 7.3 (a), which is owned here. The two objects shared earlier are unchanged: the norm of the lift from `U(1)` (owned here, 2.3; general rank in ThetaLiftsForDefiniteUnitaryGroups §§3.2, 5.2) and the congruence module (PadicFamilies §1.7, cited by 8.1).

Source independence: changed passages only. 5 passages compared with 1 source ([ShortProof] `GluingMaps.lean`, module docstring lines 11–20, section header line 999, docstring lines 1049–1051). In the changed lines the longest shared run is 4 words ("The map `Θ°`, the", in the heading), down from 7 at the merge base. "the seesaw identity" in the new sentence is the name it reports. Around the changed line of the Layer 7 introduction, only the notion's name "orthogonal to the false lifts" (5 words) is shared. Largest share [ShortProof], 49 of about 111 locators. The change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: 7.3 is adapted from the published pairing of a lift with integral forms through seesaw identities (Böcherer, Dummigan and Schulze-Pillot 2012; Prasanna 2006), and 7.4 from Hida's congruence method (1981). Layer 2 is a rank-one case of the Rallis inner product formula (Rallis 1984; Li 1992). Rests on the README.

## Not verifiable

- [ShortProof] outside `GluingMaps.lean` lines 1–60 and 990–1096: not needed for the changed text; its licence class is not settled by the sources service.
- The description's counts for the generated target list ("102 areas, 149 roadmaps, 2,705 items") lie outside this folder and were not recomputed.

## Source issues

- none

## For the human reviewers

- Scope: [ShortProof], an unpublished formal development of a proof of the Riemann hypothesis for Dirichlet L-functions (README References), carries 49 of about 111 source citations and every pointer line.
- Licence: one file of [ShortProof] (`GluingMaps.lean`) was read from the worker's sources cache; the repository's licence was not checked.

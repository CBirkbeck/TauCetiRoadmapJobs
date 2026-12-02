# Review of NormsOfThetaLiftsAndExchangeIdentities (pull request #3415 at 06d5fff)
Folder: `TauCetiRoadmap/ShortGRH/NormsOfThetaLiftsAndExchangeIdentities/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `3bbfe1e`. It checked the renaming of 7.3 (a) from "seesaw identity" to "gluing identity" in the four places it occurs (the introduction of Layer 7, the heading and the statement of 7.3, the module docstring), the new sentence that says what the formal proof calls (a), and the passages that depend on 7.3 (a) (the overview's formula, 7.3 (d), the method of 7.4): no statement changes, (a) still follows from 7.1 (d) and (e) with the constants `c°_i`, the cited declaration's docstring does say "the seesaw identity", and nothing links to the retitled heading. Accepted with no finding, one small correction (a wrong item letter in the docstring bullet that the change rewords, raised by the previous review and not repaired, the head being the same) and no format note; the standing facts about the unpublished formal proof are left for the human reviewers.

## C01 — The module docstring locates the orthogonality of the glued forms to the false lifts at 7.3 (c); it is 7.3 (b)

The bullet of the module docstring that this change rewords (`Suggested.lean`, lines 29–31) names "the gluing identity and the orthogonality of the glued forms to the false lifts (7.3 (a), (c))". In the README, 7.3 (b) is the orthogonality of `glue_ϑ(Θ° y)` to the false lifts (line 1739) and 7.3 (c) is the injectivity of `Θ°` (line 1743), so a reader who follows the locator for the headline that is not statable lands on another statement. The letter is as it was at the merge base; it stands in the parenthesis that locates the renamed identity. Read "(7.3 (a), (b))".

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 7.3 (a), now "gluing identity": `c′_ϑ·glue_ϑ^*∘Θ_{j,ϑ} = Θ°` | pair with `ζ`; 7.1 (e), then 7.1 (d) `c′_ϑΞ_{ϑ,i} = c″𝖥_i` | left: `Σ_i M^{l₁}c_{γ_i}#Γ·c″∫y𝖥_i⟨ζ_i,θ°⟩`; right: `Σ_i c°_i∫y𝖥_i⟨ζ_i,θ°⟩`, `c°_i = M^{l₁}c_{γ_i}#Γc″` | equal; statement identical to the merge base |
| 7.3 (a), degenerate cases | `ϑ = 1`; `𝒢(W_j) = 0` | `ϑ = 1`: `c′_1·glue_1^*Θ_{j,1} = Θ°`, twist-free right side; zero space: both sides `0` | holds; (d) excludes the zero space by `d_T > 0` (cited) |
| 7.3 (d), which rests on (a) | 7.1 (d) `\|c′_ϑ\|² = C/Γ_j(ϑ)`; `ϑ = 1` | `(C/\|c′_ϑ\|²)/(C/\|c′_1\|²) = \|c′_1\|²/\|c′_ϑ\|²`; at `ϑ = 1`: `1` | holds |
| Method of 7.4, citing 7.3 (a) by number | `glue^*Θ = c′⁻¹Θ°` | `⟨c′⁻¹Θ°y′, c′⁻¹Θ°y⟩ = \|c′_ϑ\|⁻²⟨Θ°y′,Θ°y⟩` | agrees with the README line |
| Layer 7 introduction (changed sentence): adjoint of gluing applied to the lift is `Θ°` divided by `c′_ϑ` | (a) with (d) `c′_ϑ ≠ 0` | `glue_ϑ^*Θ_{j,ϑ} = Θ°/c′_ϑ`; overview has `c′_ϑ·glue_ϑ^*·Θ_{j,ϑ} = Θ°` | consistent |
| New sentence: "[ShortProof] calls (a) the seesaw identity (`New.Rows.twistFactor_smul_adjoint_glue_comp`)" | [ShortProof] `New/OneLift/ComparisonOperator/GluingMaps.lean` at the pinned commit | docstring line 1049 begins "The seesaw identity"; statement line 1053: `twistFactor j ϑ • (glue j ϑ).adjoint ∘ₗ goodLift ϑ j = periodLift j` | accurate; the name is already in the pointer line of 7.3 |
| Docstring bullet, `Suggested.lean` lines 29–31 | README 7.3 (b), (c) | (b) orthogonality, (c) injectivity; docstring says "(7.3 (a), (c))" | C01 |
| Heading 7.3 retitled | merge-base README against head | id `7.3` and subject kept on both sides; links to the old anchor on main and at open heads: 0 | no change to the record |
| Description: row for this roadmap; "Fifteen section headings are retitled"; "only module docstrings do" | the pull request's diff | this folder: one name, four places, one added sentence; retitled headings counted: 15; this file's hunk is line 29, inside the docstring | as stated |

- Changed passages read: 5 (the sentence of the Layer 7 introduction, the heading of 7.3, the label of 7.3 (a), the sentence added after 7.3 (d), the docstring bullet). Affected passages read: the overview's formula, 7.1 (c)–(e), 7.3 (b)–(d) and its method, the method of 7.4. No target of the seeded sample lies in them.
- Previous review: no finding to repair; its one small correction stands (C01), the head being unchanged.
- Source locators checked: 1, [ShortProof] `GluingMaps.lean` lines 999 and 1049–1055, read in the sources cache as fetched from the repository named in the References at the pinned commit.
- Cross-roadmap citations of 7.3 resolved: ThetaLiftChainsAndTheSeesawIdentity §2.5, §2.7 (at this head); DeterminantsOfThetaLiftChains §2.1 (at this head); SecondMomentsOfPoincareSeries §2.3, §5.7. All present with the subject cited. The family index says nothing of 7.3.
- Library declarations opened: 0 (the change names none at the pins).
- Record: no layer, section id or item removed against the merge base; no Lean declaration added or removed.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ShortGRH/NormsOfThetaLiftsAndExchangeIdentities/Suggested.lean` exits 0 with no output. The file declares nothing, so the `#check` comparison and the one-tactic probe have no subject. The worker's automatic checks all passed. The pull request changes nothing outside the family's folders.

Overlap check: read ThetaLiftsForDefiniteUnitaryGroups, RowTowerAndRallisIdentities, SeesawForThetaChains, ThetaKernelsForUnitaryDualPairs (open), DeterminantsOfThetaLiftChains, ShortGRH, SiegelWeilAndRallisFormulasOnUnitaryGroups (main) as far as the changed text is concerned; nothing shared: the change adds no object, and the name "gluing identity" is used by no other roadmap of the family.

Source independence: changed passages only; 5 passages compared with 1 source ([ShortProof], `GluingMaps.lean`), none shared beyond the 4 words of the heading "The map `Θ°`, the"; "the seesaw identity" in the new sentence is the name it reports. Largest share [ShortProof], 39 pointer lines, every other work being cited by author and year only. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: 7.3 adapts the published pairing of a theta lift with integral forms through seesaw identities (Böcherer, Dummigan and Schulze-Pillot 2012; Prasanna 2006); 7.4 adapts Hida's congruence method (1981); Layer 2 is a rank-one case of the Rallis inner product formula (Rallis 1984; Li 1992). Rests on the README.

## Not verifiable

- [ShortProof] beyond the lines of `GluingMaps.lean` named above: not needed for the changed text, and not read.
- The description's counts for the generated target list ("102 areas, 149 roadmaps, 2,705 items") concern files outside this folder and were not recomputed.

## Source issues

- none

## For the human reviewers

- Scope: [ShortProof], an unpublished formal development of a proof of the Riemann hypothesis for Dirichlet L-functions (README, References), carries every pointer line of the README (39); the published works are cited as origins by author and year.
- Licence: one file of [ShortProof] (`GluingMaps.lean`) was read in the worker's sources cache; the licence of its repository was not checked.

# Review of PotentialModularityAndCompatibleSystems (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 54 lines changed since `84083f4`. Four lines of the README are the pull request's; the rest (`PROGRESS.md`, `STATUS.md`, `metadata.toml`) came in with `main`. The three layer citations that the previous review's small correction named now cite §AG2.P.4, and §1.10 now names §AG2.0.4 for the Galois-side weight; each was read against AutomorphicGaloisRepresentationsPartII and holds. There is no finding. One small correction on text the pull request does not touch, one format note and one question remain, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: nine lists of another roadmap's sections on *Needs:* lines (README lines 531, 922, 946, 958, 974, 1004 and 1187) follow the roadmap's name with no section sign

On these lines a list such as "HilbertModularVarietiesAndShimuraCurves H1.1, H1.8, H2.6, H6.4" (line 974), "ReductiveGroupsPartII RG2.0.1, RG2.0.3" (line 958) or "`HilbertModularVarietiesAndShimuraCurves` R18.3.1, R18.3.3 and R18.3.22" (line 1004) gives only the first id a roadmap's name and none a sign. The repository's tools that build the schedule from these lines are sure only of the first id of such a list; the later ones (H1.8, H2.6, H6.2–H6.4, RG2.0.2, RG2.0.3, R18.3.3, R18.3.22) are kept today only because this roadmap has no section with such an id, so a supplier edge of §§2.2, 3.3, 3.5, 3.6, 4.2 and 4.12a can be lost without notice. None of these lines is changed by this pull request, and `main` has them in the same form, so this is for a separate pull request: write `HilbertModularVarietiesAndShimuraCurves §§H1.1, H1.8, H2.6, H6.4`, `ReductiveGroupsPartII §§RG2.0.1, RG2.0.3`, and so on, with the roadmap's name again before each parenthesised group where a list is interrupted.

## N01 — The §1.3 *Needs:* line (line 104) still has a full stop before its last item, "PadicHodgeTheory Layer 3. AutomorphicGaloisRepresentationsPartII §AG2.6.1, …", where every other item ends with a semicolon.

## Questions for the author

- The §8.4 *Needs:* (line 1427) cites AutomorphicGaloisRepresentationsPartII §AG2.6.10, which assumes `ExtremelyRegularIrreducibility n`. Which clause of §8.4 uses the full comparison at `l`, with monodromy? Clauses (1)–(4) state at `l` only de Rham and crystalline restrictions, which §AG2.6.3 gives without that hypothesis, and the ordinary flag of (3), which the route takes from Geraghty, Corollary 3.1.4. If no clause uses §AG2.6.10, the entry could go. I could not decide this because Geraghty's paper is not among the texts I could read. (Asked in the previous review; the line is unchanged.)

## Previous findings

The previous report (of `84083f4`) had no finding. Its other remarks:

- C01 (three layer citations of the single section §AG2.P.4) — repaired: line 66 "`Strict` from AutomorphicGaloisRepresentationsPartII §AG2.P.4", line 127 "§AG2.P.4 (weak and strict transport)", line 1916 "§AG2.P.4, “Arbitrary-rank compatible data and operations”"; the description now also says that some citations by title still name the layer.
- N01 (full stop on line 104) — not repaired: written again as N01.
- The question on §8.4 — not answered: asked again.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §1.2 prose ← §AG2.P.4 `Strict` (changed citation) | rank-two Steinberg parameter at a multiplicative prime | §AG2.P.4: Strict = Weak + common Frobenius-semisimple WD parameter at every finite `v`, `N` retained; dropping `N` leaves the Frobenius polynomial unchanged, so only Strict sees it | the section defines the cited predicate | none |
| §1.4 *Needs:* ← §AG2.P.4 (changed citation: transport) | induce the trivial character across a quadratic `F′/F`; twist by `ε` | §AG2.P.4 proves preservation of Weak and Strict under the raw operations. Induction: rank 2, `(X−1)²` at split, `X²−1` at inert good primes; `ε`: HT shift −1, weight −2 | agrees with §1.4's Checks | none |
| §1.10 ← §AG2.0.4 `AlgHeckeChar.wt` (changed citation) | `χ=‖·‖` over ℚ; `χ=1` | §AG2.0.4: `|χ|=‖·‖^{−wt/2}` gives wt −2, `r=ε_l`, `a=−1`; §1.10: `a_{cτ}+a_τ=−2`, `|ε_l(Frob_v)|²=q_v^{−2}` for geometric Frobenius; `χ=1`: both 0 | same weight on both sides; the name is in that section's API list | none |
| Owner table row ← §AG2.P.4 (changed citation) | title quoted against the heading | heading reads "AG2.P.4 Arbitrary-rank compatible data and operations"; it defines Weak and Strict and their transport | agree | none |
| §2.5a Lean headline `additiveStrongApproximationAwayFromPlace` (file unchanged) | ℚ, `w=∞`, `S={3}`, `U=1+3ℤ₃`; `w` not exempted | `x=1` lies in `U` and is integral elsewhere; ℤ meets `(1/4,3/4)` in nothing, so exempting `w` is needed | true as stated; elaborates | none |

Every statement the diff does not touch stands as in the previous review, of `84083f4`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.2 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes | yes: defines `Strict` (Weak plus a common Frobenius-semisimple WD parameter at every finite `v`, `N` retained) | changed: layer → section, title quoted as the heading has it |
| §1.2 | AutomorphicGaloisRepresentations §7.1 | yes | yes: the carrier, the rank-two almost-strict predicate, Strict ⇒ almost strict ⇒ weak | unchanged |
| §1.2 | PadicHodgeTheory §§5.3–5.4 | yes | yes: `D_pst`, Fontaine's WD parameter, normalizations and rank-two types | unchanged |
| §1.2 | ArithmeticGaloisRepresentations Layer 2 | yes | yes: decomposition groups, inertia, WD representations | unchanged |
| §1.2 | ArithmeticGaloisRepresentations §§1.7–1.9 | yes | yes: semisimplification, Brauer–Nesbitt, reduction and the residual representation | unchanged |
| §1.2 | ArithmeticGaloisRepresentations §§5.3 and 5.4 | yes | yes: recognition on a dense subset, rank two | unchanged |
| §1.2 | ArithmeticGaloisRepresentations §§1.1 and 1.2 | yes | yes: continuous representations, coefficient extension | unchanged |
| §1.4 | SmallRamificationAndAbelianVarietyBaseCases §5.0d | yes | yes: raw operations on `AutomorphicSystemData` | unchanged |
| §1.4 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes | yes: preservation of Weak and Strict under the raw operations | changed: layer → section |
| §1.4 | AutomorphicGaloisRepresentations §7.1 | yes | yes: carrier, operations, almost-strict predicate | unchanged |
| §1.4 | PadicHodgeTheory §§5.3–5.4 | yes | yes: pst periods, normalizations | unchanged |
| §1.4 | PadicHodgeTheory §5.3 | yes | yes | unchanged |
| §1.4 | PadicHodgeTheory Layer 3 | yes | yes: period functors | unchanged |
| §1.4 | ArithmeticGaloisRepresentations Layer 2 | yes | yes: WD representations | unchanged |
| §1.4 | ArithmeticGaloisRepresentations §§1.7–1.9 and Layer 5 | yes | yes: semisimplification, reduction, recognition by Frobenius polynomials | unchanged |
| §1.4 | ArithmeticGaloisRepresentations Layer 1 | yes | yes | unchanged |
| §1.4 | ArithmeticGaloisRepresentations Layer 7 | yes | yes: dimension-general API | unchanged |
| §1.10 | AutomorphicGaloisRepresentations §3.13 | yes | yes: geometric characters and algebraic Hecke characters | unchanged |
| §1.10 | AutomorphicGaloisRepresentationsPartII Layer AG2.0 | yes | yes: contains §AG2.0.4, which the changed sentence names | unchanged *Needs:* item |
| §1.10 | ClassFieldTheory Layers 5 and 7–12 | yes (Completed) | yes | unchanged |

- Changed README lines since `84083f4`: 4 (lines 66, 127, 270, 1916), all citations of AutomorphicGaloisRepresentationsPartII; §§AG2.P.4 and AG2.0.4 were read at this head, where that README is identical to `main`'s. The other items of the table were checked by heading, on `main` and at this head.
- Library declarations opened at the pin: `TauCeti.GlobalNumberFields.HeckeCharacter.exists_weight` and `.IsAlgebraic.exists_weight_norm_apply` in `TauCeti/NumberTheory/NumberField/Global/HeckeCharacter/Purity.lean`, both present.
- Seeded sample: none of the fifteen targets (1.3, 1.19, 2.2, 2.23, 4.4, 4.6, 4.7, 4.8, 4.10, 8.3, 8.7, 10.5, 10.6, 10.8, 10.10) lies in a passage changed since `84083f4`; no source locator changed, and the README flags none as unverified.
- Record: 13 layers at the merge base, 13 at this head; no heading, item or Lean declaration removed, added or retitled; the change against the merge base is 15 README lines, all citations.
- Dependency check: `depcheck: 124 roadmaps, 593 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: the worker's run passes every check. Elaboration: `lake env lean` on `Suggested.lean` gives the `sorry` warning of `additiveStrongApproximationAwayFromPlace` and nothing else; the file is unchanged since the merge base, so the one-tactic probes were not rerun.
- Other open pull requests: #6810 changes this folder too and the two heads merge without conflict. The three unresolved leads are as in the previous review and are not defects (`AlgebraicModularFormsAndSerreWeights R15.4` is that README's Layer 4; the two `AlgHeckeChar` names are API names of §AG2.0.4).
- Pull request text: the title and description state no removed heading, layer, declaration or supplier for this folder, and none was removed; the sentence on citations ("the rest stay layer citations … About a hundred citations by title still name the layer") holds for this folder at this head. `metadata.toml` has `core = true`, as on `main`.
- Filed text: none found.

Overlap check: read ClassicalSerreModularity, GL2ModularityLifting, PotentialAutomorphyInfrastructurePartII, PotentialAutomorphyInfrastructure and LocalGaloisDeformationRings; the change adds no object. `Weak` and `Strict` are owned by AutomorphicGaloisRepresentationsPartII §AG2.P.4 and the weight of an algebraic Hecke character by its §AG2.0.4; this roadmap only consumes them.

Source independence: 4 changed lines compared (changed passages only); each is a supplier citation with no counterpart in a source, so 0 sources were compared and nothing is shared. The largest share and the contents comparison were not recomputed, because the diff adds, removes and reorders no layer.

Research link: Layers 2–7 develop Moret-Bailly's integral-point theorem (1989) and the field selection behind the potential modularity theorems of Taylor (2002, 2006), Snowden (2009) and Khare–Wintenberger (2009); Layer 1 builds the compatible systems of BLGGT (2014) and ACC+ (2023). This rests on the README's summary and References.

Scope: mainstream mathematics — number theory; the change adds no section, target or source. Headlines rest on Moret-Bailly (Ann. Sci. ENS 22, 1989), Taylor (J. Inst. Math. Jussieu 2002; Doc. Math. 2006), Khare–Wintenberger (Invent. Math. 178, 2009), BLGGT and ACC+ (Annals); venues as the README's References give them, not fetched again.

## Filed text

Filed text: none found.

## Not verifiable

- The worker's fingerprint report could not be made, so the kinds in `goals/fingerprint-changes/section-remaining-layers.toml` were not judged. For what it is worth, the repository's own check, run against the merge base, reports 2468 sections of 86 roadmaps, 2420 editorial and 48 strengthened, none unclassified and no problem with the record; the record's entry for this roadmap is editorial, 9 sections.
- Geraghty, *Modularity lifting theorems for ordinary Galois representations*, Corollary 3.1.4: the text was not among the sources available to this review, which is why the §8.4 point is a question.

## Source issues

- none

## For the human reviewers

- none

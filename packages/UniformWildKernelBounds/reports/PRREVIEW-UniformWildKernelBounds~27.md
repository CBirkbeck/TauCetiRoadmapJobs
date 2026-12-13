# Review of UniformWildKernelBounds (pull request #4629 at 233ef48)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/UniformWildKernelBounds/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `66d1f26`. The change repoints ten citations of AutomorphicGaloisRepresentationsPartII from layer ids to the section ids that main now gives that roadmap. Nine are in routes, statements and the scope; the tenth, in the ModularityAndLanglandsExtensions contract, names the section that defines the irreducibility hypothesis. Every new id exists on main under the title the README quotes, and each section states what the route takes from it, under hypotheses that cover the use (rank, CM or totally real base, polarized or conjugate self-dual, the irreducibility input). Accepted, with no finding, one small correction and no format note: at five places in this README a citation still names a single section of that roadmap by its layer, against the description's account of the change. Nothing is left for a human to decide.

## C01 — Five citations that name one section of AutomorphicGaloisRepresentationsPartII stay layer citations, against the description

The description says "Citations elsewhere that name a single section's title or object now name that section; the rest stay layer citations". In this README the change does that at ten places, but five citations of the same kind keep the layer id. They are in the route of 4.4, line 3113 ("AG2.2, *Twisting an essentially self-dual form into unitary type*", which is §AG2.2.3) and line 3115 ("before AG2.5 gives temperedness", which is §AG2.5.12); in the route of 4.8(0), line 3442 ("AG2.5, *Caraiani's full away-prime compatibility*", which is §AG2.5.3); and in Scope and ownership, line 4037 (the same title, §AG2.5.3). The supplier contract under AutomorphicGaloisRepresentationsPartII (line 4114) also lists "AG2.2 (*Twisting an essentially self-dual form into unitary type*)", a single section. The first four wrap across a line break, and the Caraiani title is spelled with a straight apostrophe where the supplier's heading has `Caraiani’s`, which may be why they were passed over. The layer citations still resolve, and no statement is affected.

The smallest change would be to write §AG2.2.3, §AG2.5.12 and §AG2.5.3 at those places. Alternatively, the description could say that only some of the single-section citations in this README were repointed.

## Verified sound

| Statement (changed citation) | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 3.20(f), §AG2.6.9 domination | `m = 4`, `L` CM, `ρ` attached to RACSDC `π` | twist `abs det^{(1−m)/2} = abs det^{−3/2}`, as README; exponents `(6,4,2,0)`: valuations `0,−2,−4,−6`·`v_ℓ(Q)`, gap `2v_ℓ(Q) > v_ℓ(Q)` | holds; `ExtremelyRegularIrreducibility 4` from MLE §2.43 |
| 3.20(f), §AG2.5.12 temperedness | `n = 4` | Corollary 5.9 range is `n ≥ 2`; "all finite places" contains `v ∣ ℓ` | covers the use |
| 3.23, §AG2.0.4 `ℓ`-adic character | `K = ℚ(i)`, `Y_∞(z) = z^{−1}` | `a_τ = 1, a_{τc} = 0`; `HT(κκ^c) = 1 = HT(χ_ℓ^{−1})` as `HT(ε) = −1`; `Y` on `𝔸_ℚ^×` is `η_K‖·‖^{−1}`, at `c`: `(−1)(−1) = 1 = κ(c²)` | consistent with `galoisChar_norm`, `galoisChar_restrict` |
| 4.2(d), §AG2.6.10 full comparison | `n = 3`, `e = 1` | exponents `(1,0,−1)`, labelled weights `(2,1,0)`, weight `(0,0,0)`; §AG2.6.10 has no Shin-regularity condition | covers `e = 1`, the only case used |
| 4.4 route, §AG2.6.10 polarized branch | `n = 4`, `π` polarized, not CSD | §AG2.6.10 extends to polarized via the AG2.2 twist; `N ≠ 0` ⇒ WD ratio `abs^{±1}` ⇒ `κ_i = κ_jχ_ℓ^{±1}` | excluded by unlinkedness; holds |
| 4.8(0), §AG2.6.9 | `n = 3` (4.8(a)), `n = 4` (4.8(c)), `F` CM | only the semisimple Weil comparison is used; §AG2.6.9 needs `m ≥ 2`, essentially CSD | covers both; `n = 1` never used |
| 4.8(a), §AG2.6.27 totally real descent | `F = ℚ`, `n = 2`, newform of weight `2e + 1 ≥ 3` | regular (`k ≥ 2`); `π^∨ ≅ π ⊗ ω_π^{−1}`; one real place, sign condition vacuous | covers the use; input `n = 2` from MLE §2.43 |
| 5.7 step 5, §AG2.0.3 (iv) | `F = K_χ` imaginary quadratic, `F⁺ = ℚ` | (iii) asks `χ_v(−1)` constant over `v ∣ ∞`: one place, vacuous; no weight clause in (ii)–(iv) | matches "no weight or parity condition on `χ′`" |
| Contract of MLE §2.43 ⇒ §AG2.6.6 | CSD `Π₁` | CSD is polarized with `χ = 1` (`χ_v(−1) = 1`); density-one set nonempty gives one `ℓ′`; both stated for `n ≥ 2` | holds |
| Scope, §AG2.5.12 | — | "above `ℓ`" ⊂ "all finite places" | holds |
| Record | merge base `66d1f26` vs head | 8 layers both sides; headings removed 0, added 0; Lean declarations 0/0 | kept |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.20(f) route | AutomorphicGaloisRepresentationsPartII §AG2.6.9 | yes, on main | yes | semisimplified Weil parts agree, `F` imaginary CM, `m ≥ 2`, under `ExtremelyRegularIrreducibility m` |
| 3.20(f) route | AutomorphicGaloisRepresentationsPartII §AG2.5.12 | yes | yes | RACSDC over CM tempered at every finite place |
| 3.20 needs | AutomorphicGaloisRepresentationsPartII AG2.5, AG2.6 | yes | yes | layers contain §§AG2.5.12, AG2.6.9 |
| 3.20 needs | ModularityAndLanglandsExtensions §2.43 | yes | yes | density-one irreducibility, polarizable, extremely regular; unchanged by this pull request |
| 3.20 needs | IntegralIwasawaTheory §§3.4, 5.6; ArithmeticGaloisDuality R02.5.1; EndoscopicTransferAndUnitaryTraceComparison §6.26 | yes | yes | titles: norm descent; Ferrero–Washington; Greenberg–Wiles; cyclic induction |
| 3.20 needs | ClassFieldTheory Layers 7, 11, 13; Chebotarev Layer 10 (completed) | yes | yes | local Artin map; global reciprocity; class fields; Dirichlet-density Chebotarev |
| 3.20 needs | PotentialAutomorphyInfrastructurePartII §§0.8, 0.9, 7.5; HeckeIdealsAndTaylorWilesRelations §§3.13a, 4.2a, 9.9 | yes | yes | twist invariance; soluble descent; finite restriction; Hecke ideals, patching data, adjoint vanishing |
| 3.23 statement | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes | `r_{l,ι}(χ)` for any number field, norm and transfer laws |
| 3.23 needs | ClassFieldTheory Layers 4, 7, 11; AutomorphicGaloisRepresentationsPartII AG2.0 | yes | yes | abstract Artin map (transfer), local and global reciprocity |
| 4.2(d) route | AutomorphicGaloisRepresentationsPartII §AG2.6.10 | yes | yes | CSD over CM, `n ≥ 2`, with monodromy |
| 4.2 needs | AutomorphicGaloisRepresentationsPartII AG2.0, AG2.3, AG2.6; SmoothRepresentationsOfLocalGroups SR.5.2 | yes | yes | SR.5.2 holds *modular-generic-segments*: generic irreducibles as products of unlinked segments |
| 4.2 needs | ModularityAndLanglandsExtensions §2.43 | yes, on main | yes | proves `ExtremelyRegularIrreducibility n` for every `n ≥ 2`, the hypothesis of AG2.6 used in 4.2(d) for `n = 3` |
| 4.2 needs | ReducibilityIdealsAndUltrafilterPatching §6.12; PotentialAutomorphyInfrastructurePartII §§0.9, 2.1–2.2; HeckeIdealsAndTaylorWilesRelations §§3.13a, 4.2a | yes | yes | propagation; descent; Schur residual data and `P_𝒮` |
| 4.2 needs | PadicFamilies §§1.7, 1.8, 1.8a, 1.9, 4.1; GL2AutomorphicRepresentationsAndTransfer R17.4.13 | yes | yes | §4.1 is Hida's big Galois representation; Gelbart–Jacquet lift |
| 4.4 route | AutomorphicGaloisRepresentationsPartII §AG2.6.10 | yes | yes | polarized branch through the AG2.2 twist |
| 4.4 needs | BernoulliBoundsForClassGroupEigenspaces §6.17; ArithmeticGaloisDuality R02.5.1; LocalGaloisDeformationRings §§1.7, 1.9; AGR PartII AG2.2, AG2.5, AG2.6 | yes | yes | twisted Sha groups; Greenberg–Wiles; ordinary representations and flag scheme |
| 4.4 needs | ModularityAndLanglandsExtensions §2.43 | yes, on main | yes | proves `ExtremelyRegularIrreducibility m` for every `m ≥ 2`, the hypothesis of AG2.6.9 and AG2.6.10 in 4.4 |
| 4.8(0) route | AutomorphicGaloisRepresentationsPartII §AG2.6.9 | yes | yes | as for 3.20(f) |
| 4.8(a) route | AutomorphicGaloisRepresentationsPartII §AG2.6.27 | yes | yes | essentially self-dual over totally real `F`, full WD comparison, `n ≥ 2` under the input |
| 4.8 needs | AGR PartII AG2.0, AG2.5, AG2.6; GL2AutomorphicRepresentationsAndTransfer R17.6.4 | yes | yes | R17.6.4: WD compatibility with `N` away from `ℓ` for newforms |
| 4.8 needs | ModularityAndLanglandsExtensions §2.43 | yes, on main | yes | proves `ExtremelyRegularIrreducibility n` for every `n ≥ 2`, the hypothesis of AG2.6.9 in 4.8(0) and of AG2.6.27 in 4.8(a) |
| 4.8 needs | SmoothRepresentationsOfLocalGroups SR.1.4, SR.2.1–SR.2.3, SR.5.2 | yes, on main | yes | SR.1.4 Iwahori decompositions; SR.2.1–SR.2.2 induction, Jacquet functors; SR.2.3 Jacquet's lemma on invariants; SR.5.2 generic classification, characteristic zero included |
| 5.7 step 5 | AutomorphicGaloisRepresentationsPartII §AG2.0.3 (iv) | yes | yes | polarizable: some polarized `(π, χ)`; clause (iv) as cited |
| 5.7 needs | BernoulliBoundsForClassGroupEigenspaces §§6.17, 6.18; AGR PartII AG2.0; AutomorphicLFunctionsAndLocalFactors AL.3.3.8; AnalyticNumberTheoryPartI §0.32 | yes | yes | character components; Jacquet–Shalika; Siegel–Walfisz |
| Scope | AutomorphicGaloisRepresentationsPartII §AG2.5.12 | yes | yes | as for 3.20(f) |
| Contracts (MLE) | AutomorphicGaloisRepresentationsPartII §AG2.6.6 | yes | yes | defines `ExtremelyRegularIrreducibility n` for `n ≥ 2`, CSD over imaginary CM |

- Cited sections opened: AutomorphicGaloisRepresentationsPartII §§AG2.0.3, AG2.0.4, AG2.5.3, AG2.5.12, AG2.6.6, AG2.6.9, AG2.6.10, AG2.6.27 and the AG2.6 layer text; ModularityAndLanglandsExtensions §2.43; SmoothRepresentationsOfLocalGroups SR.5.2 (*modular-generic-segments*); GL2AutomorphicRepresentationsAndTransfer R17.6.4. Neither supplier README differs between the merge base and main now; this pull request leaves AutomorphicGaloisRepresentationsPartII alone and does not touch §2.43 of ModularityAndLanglandsExtensions.
- Cross-roadmap citations resolved: 10 changed citations, and 61 section or layer ids (repeats counted) in the needs lines of the six sections the change touches (3.20, 3.23, 4.2, 4.4, 4.8, 5.7), across 17 roadmaps, all found.
- Seeded sample: three targets (3.20, 4.2, 4.4) contain changed lines. The changed lines cite only supplier sections and no source locator. The other twelve targets lie outside the change.
- Other open pull requests that change this folder: one keeps main's layer citations at these ten lines and the other merges cleanly, so neither changes these targets differently.
- Automatic checks: all passed for the worker. Dependency check: `depcheck: 35 roadmaps, 174 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, no messages. The file is unchanged and declares nothing (its docstring names the three headline families as not statable: no `ℚ_ℓ/ℤ_ℓ(−e)` representation and no host fields at the pins), so there is nothing to `#check` or probe.
- Files outside the folder: 86 READMEs, all in roadmap folders the brief names as this pull request's own; no family index file and no non-roadmap file changes.

Overlap check: read HeckeIdealsAndTaylorWilesRelations, ReducibilityIdealsAndUltrafilterPatching, BernoulliBoundsForClassGroupEigenspaces (scope and ownership, at this head); nothing shared. The change adds no object; the overlap report lists no dropped or revision-only id.

Source independence: changed passages only; 10 passages compared, with 0 sources, because they hold only roadmap section ids and titles and no source wording; none shared. Largest share of the locators: [FormalProof], 287 file-and-declaration locators. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: the window theorem (7.4–7.6) bounds étale wild kernels of abelian fields uniformly. CongruenceModulesOfThetaLifts §7.11 consumes it in the family's route to the Riemann hypothesis for Dirichlet L-functions ([FormalProof], Alpöge). Its tools extend Skinner–Wiles (1999), with Ferrero–Washington (1979) and Soulé. Rests on the README's Summary, Downstream consumers and References.

## Previous findings

- none: the previous review raised no finding. Its small corrections were addressed to another open pull request that changes this folder, and they concern text this change leaves alone.

## Not verifiable

- [FormalProof] and Soulé (2003) were not opened in this round: no changed line cites them.

Automatic checks set aside as false positives: run by hand, the check for changes outside the folder lists the pull request's 86 other roadmap READMEs. They are its own and have reviews of their own.

## Source issues

- none

## For the human reviewers

- none

# Review of UniformWildKernelBounds (pull request #4629 at 84083f4)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/UniformWildKernelBounds/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `66d1f26`. The change repoints ten citations of AutomorphicGaloisRepresentationsPartII from layer ids to section ids (in the routes of 3.20(f), 4.2(d), 4.4, 4.8 and 5.7, the statement of 3.23, the scope, and the ModularityAndLanglandsExtensions contract). Each new id was opened on main: it exists under the title the README quotes and states what the passage takes from it, with hypotheses that cover the use. Accepted, with no finding, one small correction and no format note: five citations in this README still name a single section of that roadmap by its layer, which the description says does not happen without an entry, and it has no entry for this folder. Nothing is left for a human to decide.

## C01 — Five citations that name one section of AutomorphicGaloisRepresentationsPartII stay layer citations, and the description has no entry saying so

The description says "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise", and it has no entry for this roadmap. A reader of the description therefore expects every such citation here to carry a section id. Ten do, but five of the same kind keep the layer id. Two are in the route of 4.4: line 3113 ("AG2.2, *Twisting an essentially self-dual form into unitary type*", which is §AG2.2.3) and line 3115 ("before AG2.5 gives temperedness", which is §AG2.5.12, cited by that id in 3.20(f)). One is in the route of 4.8(0), line 3442 ("AG2.5, *Caraiani's full away-prime compatibility*", which is §AG2.5.3). One is in Scope and ownership, line 4037 (the same title). The last is the supplier contract's entry "AG2.2 (*Twisting an essentially self-dual form into unitary type*)", line 4114. The layer citations still resolve and no statement is affected.

The smallest change would be to write §AG2.2.3, §AG2.5.12 and §AG2.5.3 at those places. Alternatively, the description could take an entry for this roadmap saying which of its citations stay layer citations.

## Verified sound

| Statement (changed citation) | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 3.20(f), §AG2.6.9 domination | `m = 4`, `L` CM | supplier twist `abs det^{(1−m)/2} = abs det^{−3/2}`, as README; needs `m ≥ 2`, `ExtremelyRegularIrreducibility 4` | holds; semisimplified Weil parts agree |
| 3.20(f) and scope, §AG2.5.12 | `n = 4`, `v ∣ ℓ` | supplier: conjugate self-dual cuspidal over CM, all finite places, Corollary 5.9 for `n ≥ 2` | covers `v ∣ ℓ`, `n = 4` |
| 3.23, §AG2.0.4 | `K` imaginary quadratic, `Y_∞(z) = z^{−1}` | `a = (1, 0)`; `HT(κκ^c) = 1 + 0 = 1 = HT(χ_ℓ^{−1})` as `HT(ε_ℓ) = −1` | consistent; supplier covers any number field |
| 4.2(d), §AG2.6.10 | `n = 3`, `e = 1` | supplier: `n ≥ 2`, with monodromy, no Shin-regularity condition | covers the use |
| 4.4 route, §AG2.6.10 | `n = 4`, `π` polarized, not conjugate self-dual | supplier extends to the polarized branch by the AG2.2 twist | covers the use |
| 4.8(0), §AG2.6.9 | `n = 3` and `n = 4` | only the semisimple Weil comparison is taken; supplier `m ≥ 2` | covers both ranks |
| 4.8(a), §AG2.6.27 | `F = ℚ`, `n = 2` | supplier: essentially self-dual over totally real `F`, full comparison, `n ≥ 2` under the input | covers the use |
| 5.7 step 5, §AG2.0.3 (iv) | exponents `(e+1, e, 1, 0)`, `e ≥ 2` | `a_i = −m_{5−i} − (4 − i)`: `(0−3, −1−2, −e−1, −(e+1)−0) = (−3, −3, −e−1, −e−1)`; dominant iff `e ≥ 2` | weight as stated; (iv) is "some `(π, χ)` polarized", no weight clause |
| MLE contract, §AG2.6.6 | — | §AG2.6.6 defines `ExtremelyRegularIrreducibility n`, `n ≥ 2`; §2.43 gives a density-one set, nonempty, so one `ℓ′` | holds |
| Record | merge base vs head | 8 layers on both sides; headings 0 removed, 0 added; Lean declarations 0/0 | kept |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.20(f) route | AutomorphicGaloisRepresentationsPartII §AG2.6.9 | yes, on main | yes | *Polarized coefficient-prime domination*, `F` imaginary CM, `m ≥ 2` |
| 3.20(f) route | AutomorphicGaloisRepresentationsPartII §AG2.5.12 | yes | yes | *Temperedness of regular unitary-type cuspidal forms* |
| 3.20 needs | AutomorphicGaloisRepresentationsPartII AG2.5, AG2.6; ModularityAndLanglandsExtensions §2.43 | yes | yes | §2.43 unchanged by this pull request and equal to main's |
| 3.20 needs | IntegralIwasawaTheory §§3.4, 5.6; ArithmeticGaloisDuality R02.5.1; EndoscopicTransferAndUnitaryTraceComparison §6.26 | yes | yes | norm descent; Ferrero–Washington; Greenberg–Wiles; cyclic induction |
| 3.20 needs | ClassFieldTheory Layers 7, 11, 13; Chebotarev Layer 10; PotentialAutomorphyInfrastructurePartII §§0.8, 0.9, 7.5; HeckeIdealsAndTaylorWilesRelations §§3.13a, 4.2a, 9.9 | yes | yes | headings found under these ids |
| 3.23 statement | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes | `r_{l,ι}(χ)` of an algebraic Hecke character, any number field |
| 3.23 needs | ClassFieldTheory Layers 4, 7, 11; AutomorphicGaloisRepresentationsPartII AG2.0 | yes | yes | abstract Artin map; local and global reciprocity |
| 4.2(d) route | AutomorphicGaloisRepresentationsPartII §AG2.6.10 | yes | yes | *Full polarized local–global compatibility at `ℓ`* |
| 4.2 needs | AutomorphicGaloisRepresentationsPartII AG2.0, AG2.3, AG2.6; ModularityAndLanglandsExtensions §2.43; SmoothRepresentationsOfLocalGroups SR.5.2 | yes | yes | SR.5.2 holds *modular-generic-segments* (pairwise unlinked segments) |
| 4.2 needs | ReducibilityIdealsAndUltrafilterPatching §6.12; PotentialAutomorphyInfrastructurePartII §§0.9, 2.1–2.2; HeckeIdealsAndTaylorWilesRelations §§3.13a, 4.2a; PadicFamilies §§1.7, 1.8, 1.8a, 1.9, 4.1; GL2AutomorphicRepresentationsAndTransfer R17.4.13 | yes | yes | R17.4.13 is the group R17.4.13a–b |
| 4.4 route | AutomorphicGaloisRepresentationsPartII §AG2.6.10 | yes | yes | polarized branch |
| 4.4 needs | BernoulliBoundsForClassGroupEigenspaces §6.17; ArithmeticGaloisDuality R02.5.1; LocalGaloisDeformationRings §§1.7, 1.9; AutomorphicGaloisRepresentationsPartII AG2.2, AG2.5, AG2.6; ModularityAndLanglandsExtensions §2.43 | yes | yes | ordinary representations of weight `λ`; ordinary flag scheme |
| 4.8(0) route | AutomorphicGaloisRepresentationsPartII §AG2.6.9 | yes | yes | as for 3.20(f) |
| 4.8(a) route | AutomorphicGaloisRepresentationsPartII §AG2.6.27 | yes | yes | *Totally real polarized coefficient-prime descent* |
| 4.8 needs | AutomorphicGaloisRepresentationsPartII AG2.0, AG2.5, AG2.6; ModularityAndLanglandsExtensions §2.43; GL2AutomorphicRepresentationsAndTransfer R17.6.4; SmoothRepresentationsOfLocalGroups SR.1.4, SR.2.1–SR.2.3, SR.5.2 | yes | yes | R17.6.4 states Weil–Deligne compatibility with `N` away from `ℓ` for newforms |
| 5.7 step 5 | AutomorphicGaloisRepresentationsPartII §AG2.0.3 (iv) | yes | yes | clause (iv): polarizable |
| 5.7 needs | BernoulliBoundsForClassGroupEigenspaces §§6.17, 6.18; AutomorphicGaloisRepresentationsPartII AG2.0; AutomorphicLFunctionsAndLocalFactors AL.3.3.8; AnalyticNumberTheoryPartI §0.32 | yes | yes | Jacquet–Shalika Satake bound; Siegel–Walfisz |
| Scope | AutomorphicGaloisRepresentationsPartII §AG2.5.12 | yes | yes | as for 3.20(f) |
| Contracts (ModularityAndLanglandsExtensions) | AutomorphicGaloisRepresentationsPartII §AG2.6.6 | yes | yes | *The extremely regular irreducibility input* |

- Cited sections opened on main: AutomorphicGaloisRepresentationsPartII §§AG2.0.3, AG2.0.4, AG2.2.3, AG2.5.3, AG2.5.12, AG2.6.6, AG2.6.9, AG2.6.10, AG2.6.27; ModularityAndLanglandsExtensions §2.43; GL2AutomorphicRepresentationsAndTransfer R17.6.4; SmoothRepresentationsOfLocalGroups SR.5.2. AutomorphicGaloisRepresentationsPartII is the same at the merge base, this head and main; §2.43 is the same in all three.
- Cross-roadmap citations resolved: the 10 changed citations and the section and layer ids of the needs lines of 3.20, 3.23, 4.2, 4.4, 4.8 and 5.7, across 17 roadmaps; all found.
- Seeded sample: of the fifteen targets only 5.7 contains a changed line; that line cites a supplier section and no source locator. The other fourteen lie in text the change does not affect.
- Source locators checked against a text: 0 (no changed or affected passage carries one). Library declarations opened: 0 (the change names none).
- Other open pull requests that change this folder: one merges cleanly with this head; the other conflicts with this pull request only in another folder of the family.
- Automatic checks: all passed for the worker. Dependency check: `depcheck: 29 roadmaps, 150 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, no messages. The file is unchanged and declares nothing (its docstring names the headline families as not statable and what each lacks), so there is nothing to `#check` or probe.
- Files outside the folder: 86 other READMEs, each in a roadmap folder that is this pull request's own; no non-README file changes.

Overlap check: read HeckeIdealsAndTaylorWilesRelations, ReducibilityIdealsAndUltrafilterPatching, BernoulliBoundsForClassGroupEigenspaces; nothing shared. The change adds no object, and no cited id is dropped or defined only by an open revision.

Source independence: changed passages only; 10 passages compared with 0 sources, since each holds only a roadmap section id beside an unchanged title; none shared. Largest share of the locators: [FormalProof], file-and-declaration locators throughout. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: the window theorem (7.4–7.6) bounds étale wild kernels of abelian fields uniformly, and CongruenceModulesOfThetaLifts consumes it in the family's route to the Riemann hypothesis for Dirichlet L-functions ([FormalProof]). Its tools extend Skinner–Wiles (1999), with Ferrero–Washington (1979) and Soulé. Rests on the README's Summary, Downstream consumers and References.

## Previous findings

- The previous review raised no finding. Its small correction C01 (five single-section citations left as layer citations) is not repaired: the folder is unchanged since the head it read, and the description still has no entry for this roadmap. It is C01 above.

## Not verifiable

- [FormalProof] and the other sources of the sampled targets were not opened: no changed or affected line cites them.

## Source issues

- none

## For the human reviewers

- none

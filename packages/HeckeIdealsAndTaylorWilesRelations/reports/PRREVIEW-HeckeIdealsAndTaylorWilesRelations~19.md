# Review of HeckeIdealsAndTaylorWilesRelations (pull request #4629 at 84083f4)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/HeckeIdealsAndTaylorWilesRelations/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `66d1f26`. The change narrows two citations of AutomorphicGaloisRepresentationsPartII, to §AG2.3.1 in the route of 3.13a (f) and to §AG2.0.3 in 9.9 (a); both sections exist, carry the cited title or definition, and state what the text uses, and the polarized pairs of §AG2.0.3 meet the sign hypothesis of Newton–Thorne's Theorem 5.2 after replacing `χ` by `χδ_{F/F⁺}` where needed. There is no finding: accepted, with one small correction (carried over from the previous review, since neither the folder nor the description has changed) and no format notes. For the human reviewers, as before, the locators into [FormalProof] were not compared with that repository.

## C01 — The description's rule for single-section citations holds for two of this folder's citations and not for four others of the same kind

The description says: "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise", and it has no entry for this folder. In this README the rule holds at line 217 (§AG2.3.1) and line 464 (§AG2.0.3). Four inline citations of the same supplier still cite the layer while naming one section by its title or its object:

- line 188, "§AG2.6, *Full polarized local–global compatibility at `l`*", the heading of §AG2.6.10 (the supplier writes `ℓ`);
- lines 215–216, "§AG2.5, *Caraiani's full away-prime compatibility*", the heading of §AG2.5.3, taken up again by "which §AG2.5 gives here" at line 224;
- lines 553 and 561, "the twist into unitary type (… §AG2.2)", the subject of §AG2.2.3, *Twisting an essentially self-dual form into unitary type*.

The supplier contracts at lines 837–841 likewise describe the subjects of §§AG2.0.3, AG2.2.3, AG2.3.1, AG2.5.3 and AG2.6.10 one by one under the layer ids. Every layer citation resolves, so no statement is affected; but a reader who sets the description beside the folder cannot tell whether these were left at layer level on purpose. Either name §AG2.6.10, §AG2.5.3 and §AG2.2.3 at those lines and in the contract entries, or add an entry to the description, for instance "HeckeIdealsAndTaylorWilesRelations: the route of 3.13a (f) cites §AG2.3.1 and 9.9 (a) cites §AG2.0.3; its other citations of AutomorphicGaloisRepresentationsPartII stay layer citations, among them those that name the titles of §§AG2.5.3 and AG2.6.10 and the subject of §AG2.2.3".

## Previous findings

- The previous review (at `233ef48`) had no finding. Its one small correction is C01 above: the folder is identical at this head and the description's sentence is unchanged, so it is not repaired. It does not block.

## Verified sound

| Statement | Instances tried | This roadmap's side | Other side (source, supplier, library) | Result | Change |
|---|---|---|---|---|---|
| 3.13a route (f), line 217: `ρ` semisimple by §AG2.3.1 (changed citation) | CM `L`, RACSDC cuspidal `Π`; `n = 1`; a nonsplit `ρ′` with `ρ′^ss = ρ` | `ρ` is the representation attached to `Π`; (f) uses its determinant and its restriction to inertia | §AG2.3.1: unique continuous semisimple rank-`n` `r` for any CM `F`, any `ℓ`; `n = 1` by class field theory | `det ρ′ = det ρ`, so choosing the semisimple one loses nothing; hypotheses covered | none |
| 3.13a (f): the trace-form step the citation supports | `n = 2`: `g = diag(1, 1)` in `ρ = 1 ⊕ χ`; `g = [[1, b], [0, 1]]`, `b ≠ 0`, `h` upper triangular | semisimple span `A = E × E`: `tr(h(g − 1)) = 0` for all `h ∈ A` gives `g − 1 = 0` | unipotent: `tr(h(g − 1)) = h₂₁·b = 0` for all `h` in the span, yet `g ≠ 1` | semisimplicity is needed and §AG2.3.1 gives it | none |
| 9.9 (a), line 464: polarized pair as in §AG2.0.3 (changed citation) | `χ = 1`; `χ_v(−1) = (−1)^n` at all `v`; `χ_v(−1) = −(−1)^n` at all `v`; mixed signs | `Π^c ≅ Π^∨ ⊗ (χ∘N∘det)`, `χ_v(−1)` constant in `v ∣ ∞`; `χ = 1` is conjugate self-dual | §AG2.0.3 (i)–(iii): identical. NT23 p. 6 (line 248): `χ_v(−1) = (−1)^n`. `δ_v(−1) = −1` at each real `v`, `δ∘N = 1` | exactly one of `χ`, `χδ` has NT23's sign; mixed signs excluded on both sides | none |
| 9.9 (a) through NT23 Theorem 5.2 and ModularityAndLanglandsExtensions §4.1 | Theorem A, p. 2 (line 57); Theorem 5.2, p. 40 (line 1906); proof line 1910 | twist into unitary type leaves `ad r` unchanged; then §4.1 | NT23: CM `F`, polarized RAC cuspidal, enormous image of `G_{F(ζ_{p^∞})}` ⇒ `H¹_f(F⁺, ad r) = 0`; proof twists to `δⁿ`-polarized | locators, printed pages, hypotheses agree | none |
| `Suggested.lean` | unchanged by the diff | states nothing; docstring names 3.13a, 4.2a, 9.9, 10.1 (b) as not statable, lacking `G_{L,S}` | `Field.absoluteGaloisGroup` (`Mathlib/FieldTheory/AbsoluteGaloisGroup.lean`), `ContinuousCohomology.tateShafarevich` (`Mathlib/RepresentationTheory/Homological/ContCohomology/Sha.lean`) present at the pin | elaborates with no output | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.13a route (f) | AutomorphicGaloisRepresentationsPartII §AG2.3.1 | yes (identical on `main` and at this head) | yes: continuous semisimple `r`, unique up to isomorphism, any CM field | changed citation; the italic title is the heading |
| 9.9 (a) | AutomorphicGaloisRepresentationsPartII §AG2.0.3 | yes | yes: multiplier identity, constant `χ_v(−1)`, `χ = 1` conjugate self-dual | changed citation |
| 3.13a Needs | PotentialAutomorphyInfrastructurePartII §§0.5, 3.5–3.14 | yes (§§0.5, 3.5, 3.12, 3.14 opened by heading) | yes: `ι`-ordinarity, descent to the definite unitary group, Hida classicality, eigensystems to `GL_n` | unchanged; no heading changed there by this pull request |
| 3.13a Needs | IntegralHeckeAndGaloisDeterminants Layers 0–1, §4.1 | yes | yes: uniqueness and gluing of continuous determinants | unchanged |
| 3.13a Needs | LocalGaloisDeformationRings §§1.3, F.2.1, F.2.2, F.2.11 | yes | yes: `Λ_v`, `Λ̃_v`; `Φ_p` and its validity for global and local groups; pseudodeformation rings | unchanged |
| 3.13a Needs | EndoscopicTransferAndUnitaryTraceComparison §6.29 | yes | yes: unitary weak base change and descent | unchanged |
| 3.13a Needs | AutomorphicGaloisRepresentationsPartII §§AG2.3, AG2.5, AG2.6 | yes (layers) | yes, through §§AG2.3.1, AG2.5.3 (Weil–Deligne compatibility with `N` at `v ∤ ℓ`), AG2.6.10 | layer citations; C01 |
| 3.13a Needs | BaseChangeAndGaloisRepresentationsForUnitaryGroups §16.1 | yes, at this head | yes: Galois representations of definite unitary groups | sibling sub-roadmap, the pull request's own; only citation ids change in it |
| 3.13a Needs | ModularityAndLanglandsExtensions §2.43 | yes | yes: irreducibility for density-one `l` | unchanged |
| 3.13a Needs | PadicHodgeTheory §§3.5, 3.6 | yes | yes: crystalline and semistable classification; labelled ordinary flags | unchanged |
| 3.13a Needs | NoncommutativeAndEquivariantIwasawa §F.6.3 | yes | yes: semistabilization | unchanged |
| 3.13a Needs | AutomorphicLFunctionsAndLocalFactors §AL.3.3.8 | yes | yes: Jacquet–Shalika Satake bound | unchanged |
| 9.9 Needs | PotentialAutomorphyInfrastructurePartII §§9.3, 9.8 | yes | yes: adjoint Bloch–Kato Selmer group; ordinary tangent vectors in `H¹_g` | unchanged |
| 9.9 Needs | ModularityAndLanglandsExtensions §4.1 | yes | yes: CM `F`, RAC unitary type, enormous image ⇒ `H¹_f(F⁺, ad r) = 0` | unchanged |
| 9.9 Needs | ArithmeticGaloisRepresentations §§7.4, 7.10 | yes | yes: `𝒢_n` and polarised representations; enormous images | unchanged |
| 9.9 Needs | AutomorphicGaloisRepresentationsPartII §§AG2.0, AG2.2 | yes (layers) | yes, through §AG2.0.3 and §AG2.2.3 (twist of a polarized pair to a conjugate self-dual form) | layer citations; C01 |
| 9.9 Needs | ArithmeticGaloisDuality §R02.5.1 | yes | yes: Greenberg–Wiles formula | unchanged |
| 9.9 Needs | Chebotarev Layer 10 | yes (completed roadmap) | yes | unchanged |

- Source locators checked against the text: 4, all NT23 (arXiv v3): Theorem A (p. 2), the definition of polarized pairs (p. 6), Theorem 5.2 and the first step of its proof (p. 40).
- Library declarations opened at the pin: 2 (`Field.absoluteGaloisGroup`, `ContinuousCohomology.tateShafarevich`); the file declares nothing, so there was no signature comparison and no one-tactic probe.
- Cross-roadmap citations of the changed sections resolved: 18 rows, all present at this head; AutomorphicGaloisRepresentationsPartII is byte-identical to `main`.
- Record kept: no heading, layer or item removed, renumbered or retitled; the change is two citation ids in the README.
- Dependency check: `depcheck: 29 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: no output.
- Files changed outside the folder: all in folders the pull request declares as its own; the family's index files are unchanged against `main`.
- Sample: 3.13a and 9.9 hold the changed citations and were checked as above; 4.2a and 10.1 are untouched and cite neither changed place.

Overlap check: read UniformWildKernelBounds, BaseChangeAndGaloisRepresentationsForUnitaryGroups, ModularityAndLanglandsExtensionsPartII; nothing shared. The change adds no object; UniformWildKernelBounds consumes 3.13a, 4.2a, 9.9 and 10.1, and BaseChangeAndGaloisRepresentationsForUnitaryGroups supplies §16.1. Pull request #3027 also changes this roadmap; the two heads conflict only in BaseChangeAndGaloisRepresentationsForUnitaryGroups, and the description's merge-order block lists this folder with #3027.

Source independence: changed passages only; 2 passages compared with 1 source (NT23, p. 6) and with the two supplier sections they cite, none shared beyond the formula `π^c ≅ π^∨ ⊗ (χ∘N_{F/F⁺})`, which the mathematics forces; largest share [FormalProof], a Lean repository, not compared; contents not compared (no layer added, removed or reordered).

Research link: 9.9 rests on Newton–Thorne (2023), Theorems A and 5.2, on adjoint Selmer vanishing; 3.13a and 4.2a carry big ordinary Hecke algebras and Taylor–Wiles data to reducible residual determinants via Chenevier's determinants (2014); the README presents all four as steps of the announced formal proof [FormalProof]. Rests on the README and NT23 as read.

## Not verifiable

- The [FormalProof] file paths and declaration names (untouched text): that repository was not read in this review of the change.

## Source issues

- none

## For the human reviewers

- Not tested: [FormalProof], a Lean repository, carries most of the README's locators; the wording and arrangement checks were not run against it (changed passages only were compared, with NT23).

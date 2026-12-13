# Review of HeckeIdealsAndTaylorWilesRelations (pull request #4629 at 233ef48)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/HeckeIdealsAndTaylorWilesRelations/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `66d1f26`. The two citations the change narrows, AutomorphicGaloisRepresentationsPartII §AG2.3.1 in the route of 3.13a (f) and §AG2.0.3 in 9.9 (a), name the right sections. Each section states what the text uses, and the polarized pairs of §AG2.0.3 meet the hypothesis of Newton–Thorne's Theorem 5.2 once `χ` is replaced by `χδ_{F/F⁺}` where needed. There is no finding: accepted, with one small correction (the description's rule for single-section citations is applied to only some of the eligible citations in this folder) and no format notes. For the human reviewers, as before, the README's locators into [FormalProof] were not compared with that repository.

## C01 — The description's rule for single-section citations is applied to two of this folder's citations and not to four others of the same kind

The description says: "Citations elsewhere that name a single section's title or object now name that section." In this README that holds at line 217 (§AG2.3.1) and line 464 (§AG2.0.3). Four inline citations of the same supplier name one section by its title or its object and still cite the layer:

- line 188, "§AG2.6, *Full polarized local–global compatibility at `l`*", which is the heading of §AG2.6.10 (the supplier's README writes `ℓ`);
- lines 215–216, "§AG2.5, *Caraiani's full away-prime compatibility*", which is the heading of §AG2.5.3 (the supplier writes a typographic apostrophe), picked up again by "which §AG2.5 gives here" at line 224;
- lines 553 and 561, "the twist into unitary type (… §AG2.2)", which is the subject of §AG2.2.3, *Twisting an essentially self-dual form into unitary type*.

The supplier contracts at lines 837–841 describe the subjects of §§AG2.0.3, AG2.2.3, AG2.3.1, AG2.5.3 and AG2.6.10 one by one, and still name the layers. Every layer citation still resolves, so no statement is affected, but a reader who compares the description with the folder cannot tell whether the citations left at layer level were left on purpose. Two repairs would work. One is to name §AG2.6.10, §AG2.5.3 and §AG2.2.3 at those lines and in the contract entries. The other is to qualify the sentence, for instance "Citations elsewhere whose title matches a section heading exactly now name that section".

## Previous findings

- The previous review of this folder read another pull request's head, #3027 at `61d121e`, and had no finding (no R01). Its small correction (9.9 (a) against Thorne 2022, Theorem 6.1) and its format note (author–year origin labels, the [WWE17] entry, the wrapping of one line of 3.13a) are about text that pull request adds. None of that text is on this head: it cites neither Tho22 nor WWE17 and has no origin labels. Nothing here needs repair.

## Verified sound

| Statement | Instances tried | This roadmap's side | Other side (source, supplier, library) | Result | Change |
|---|---|---|---|---|---|
| 3.13a route (f), line 217: `ρ` semisimple by §AG2.3.1 (changed) | `L` CM, `Π` RACSDC cuspidal; `ρ′` a nonsplit extension with `ρ′^ss = r`; `n = 1` | `ρ` attached to `Π`; only the determinant of `ρ` enters (f) | §AG2.3.1 (line 1371): unique continuous semisimple `r` for every CM field and every `ℓ`; `n = 1` by class field theory | `det ρ′ = det r`, so taking `ρ = r` loses nothing; in scope | none |
| 3.13a (f): the trace-form step that the citation supports | `n = 2`: `ρ = 1 ⊕ χ` with `χ(g) = 1`; `ρ = [[1, b], [0, 1]]`, `b ≠ 0` | semisimple: `tr(h(g − 1)) = 0` for all `h` forces `g − 1 = 0` in the span | unipotent: `g − 1 = [[0, b], [0, 0]]`, `tr(h(g − 1)) = h₂₁b = 0` on upper triangular `h`, yet `g ≠ 1` | semisimplicity is needed; §AG2.3.1 supplies it | none |
| 9.9 (a), line 464: polarized pair as in §AG2.0.3 (changed) | `χ = 1`; constant sign `−(−1)^n`; mixed signs at two real places | `Π^c ≅ Π^∨ ⊗ (χ∘N∘det)`, `χ_v(−1)` independent of `v ∣ ∞`; `χ = 1` conjugate self-dual | §AG2.0.3 (ii)–(iii) the same; NT23 p. 6 (line 248): `χ_v(−1) = (−1)^n`; `δ_v(−1) = −1` at every real `v`, `δ∘N = 1` | one of `χ`, `χδ` meets NT23's sign; mixed signs excluded by both | none |
| 9.9 (a) through NT23 | Theorem A (p. 2, line 57); Theorem 5.2 (p. 40, line 1906), arXiv v3 | unitary type after the twist of §AG2.2, `ad r` unchanged | NT23: CM `F`, RAC cuspidal polarized, enormous image ⇒ `H¹_f(F⁺, ad r) = 0`; proof twists to unitary type (line 1910) | locators, printed pages and hypotheses agree | none |
| 9.9 last Check (lines 628–632) against §AG2.0.3 | `n = 2`, `det W∣_{G_F} = 1`, exponents `e, −e`, `e ≠ 0` | conjugate self-dual `Π` would force `ε^{−2} = 1` | multiplier `ε^{1−n}r_χ` (NT23 line 259) gives `r_χ∣_{G_F} = ε`, so `χ ≠ 1`; §AG2.0.3: `χ = 1` only when `w = 0` | consistent | none |
| Headlines in `Suggested.lean` | file unchanged by the change | no declaration; docstring names 3.13a, 4.2a, 9.9, 10.1 (b) as not statable | elaboration: no output | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.13a route (f), line 217 | AutomorphicGaloisRepresentationsPartII §AG2.3.1 | yes, on `main` and at this head (line 1371) | yes: continuous semisimple `r`, unique up to isomorphism, for RACSDC cuspidal `π` over any CM field | the italic title is its heading; changed citation |
| 9.9 (a), line 464 | AutomorphicGaloisRepresentationsPartII §AG2.0.3 | yes (line 392) | yes: (ii) multiplier identity, (iii) constant `χ_v(−1)`; conjugate self-duality is `χ = 1` | changed citation |
| 3.13a Needs (lines 235–239) | PotentialAutomorphyInfrastructurePartII §§0.5, 3.5–3.14 | yes (lines 156–735); this pull request changes no heading there | yes by headings: `ι`-ordinarity, descent, `r_l(π)`, `U`-operators, big Hecke algebra, freeness, classicality, `Λ`-adic representation, eigensystems | unchanged citation |
| 3.13a Needs | IntegralHeckeAndGaloisDeterminants Layers 0–1, §4.1 | yes (§4.1 line 2754) | yes: determinants; uniqueness and gluing of continuous determinants | unchanged |
| 3.13a Needs | LocalGaloisDeformationRings §§1.3, F.2.1, F.2.2, F.2.11 | yes (lines 1336, 549, 591, 909) | yes: `Λ_v`, `Λ̃_v`; `Φ_p` and its holding for global and local groups; pseudodeformation rings | unchanged |
| 3.13a Needs | EndoscopicTransferAndUnitaryTraceComparison §6.29 | yes (line 2579) | yes: unitary weak base change and descent | unchanged |
| 3.13a Needs | AutomorphicGaloisRepresentationsPartII §§AG2.3, AG2.5, AG2.6 | yes (layers at lines 1365, 1833, 2164) | yes: §§AG2.3.1, AG2.5.3, AG2.6.10 inside them | layer citations; C01 |
| 3.13a Needs | BaseChangeAndGaloisRepresentationsForUnitaryGroups §16.1 | yes, at this head (line 976) | yes; this pull request changes only citation ids inside it (lines 1000–1039) | sibling sub-roadmap, the pull request's own |
| 3.13a Needs | ModularityAndLanglandsExtensions §2.43 | yes (line 1110), heading unchanged | yes: irreducibility for density-one `l`, the premise of §AG2.6.10 | unchanged |
| 3.13a Needs | PadicHodgeTheory §§3.5, 3.6 | yes (lines 659, 681) | yes: crystalline and semistable classification; labelled ordinary flags | unchanged |
| 3.13a Needs | NoncommutativeAndEquivariantIwasawa §F.6.3 | yes (line 3988) | yes: semistabilization after Berger | unchanged |
| 3.13a Needs | AutomorphicLFunctionsAndLocalFactors §AL.3.3.8 | yes (line 1421) | yes: the Jacquet–Shalika Satake bound | unchanged |
| 9.9 Needs (lines 605–607) | PotentialAutomorphyInfrastructurePartII §§9.3, 9.8 | yes (lines 1721, 1808) | yes: adjoint Bloch–Kato Selmer group; ordinary tangent vectors in `H¹_g` | unchanged |
| 9.9 Needs | ModularityAndLanglandsExtensions §4.1 | yes (line 1993) | yes: CM `F`, RAC unitary-type `π`, enormous image ⇒ `H¹_f(F⁺, ad r) = 0` | unchanged |
| 9.9 Needs | ArithmeticGaloisRepresentations §§7.4, 7.10 | yes (lines 4304, 4992) | yes: `𝒢_n`; enormous images | unchanged |
| 9.9 Needs | AutomorphicGaloisRepresentationsPartII §§AG2.0, AG2.2 | yes (layers at lines 330, 1268) | yes: §AG2.0.3 polarized pairs; §AG2.2.3 the twist into unitary type | layer citations; C01 |
| 9.9 Needs | ArithmeticGaloisDuality §R02.5.1 | yes (line 6614) | yes: the Greenberg–Wiles formula | unchanged |
| 9.9 Needs | Chebotarev Layer 10 | yes, completed roadmap (line 410) | yes: Chebotarev in Dirichlet density | unchanged |

- Source locators checked against the text: 6. These are NT23 Theorem A (p. 2), Theorem 5.2 (p. 40), the definition of polarized pairs (p. 6, line 248) and Example 2.29 (line 1074); outside the changed text, spot checks of Che14 Proposition 3.7 (line 1785) and BZ77 §2.12 (line 329).
- Cross-roadmap citations of the changed sections resolved: 18 rows (table above), all present. Pinned library declarations: none needed (the file declares nothing).
- Record kept: no heading, layer or item removed, renumbered or retitled; the folder's change is 2 lines replaced in the README.
- Dependency check: `depcheck: 35 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the one note (a bare `import Mathlib`) is about form.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output. The file declares nothing, so there was no `#check` comparison and no one-tactic probe to run.
- Files changed outside the folder: all are folders the pull request declares as its own; the family indexes are unchanged.
- Sample: 3.13a and 9.9 contain the changed citations and were checked as above. 4.2a and 10.1 are untouched and unaffected by the change.

Overlap check: read UniformWildKernelBounds, BaseChangeAndGaloisRepresentationsForUnitaryGroups and ModularityAndLanglandsExtensionsPartII. The change adds no object. UniformWildKernelBounds consumes 3.13a, 4.2a, 9.9 and 10.1; BaseChangeAndGaloisRepresentationsForUnitaryGroups supplies §16.1; ModularityAndLanglandsExtensionsPartII (symmetric power functoriality) shares nothing. Pull request #3027 also changes this roadmap, and the two conflict only in BaseChangeAndGaloisRepresentationsForUnitaryGroups; the description's merge-order block says the second to merge is rebased.

Source independence: 2 changed passages compared with 1 source (NT23, the definition of polarized pairs, p. 6) and with the supplier sections they cite, changed passages only. The only shared text is the formula `π^c ≅ π^∨ ⊗ (χ∘N_{F/F⁺})`, which the mathematics forces. Largest share of locators: [FormalProof], 67 file locators of about 75, a Lean repository that was not compared. Contents were not compared, since no layer is added, removed or reordered.

Research link: 9.9 (a)–(c) are consequences of Newton–Thorne (2023), Theorem A and Theorem 5.2. 3.13a and 4.2a bring big ordinary Hecke algebras and Taylor–Wiles data to reducible residual determinants through Chenevier's determinants (2014). 10.1 extends Poitou–Tate duality. All of these are steps of the formal proof announced by Alpöge (2026). This rests on the README and on NT23 and Che14 as read.

## Not verifiable

- The [FormalProof] file paths and declaration names (untouched text): the Lean repository was not read, and the pinned libraries do not contain these names, as expected for an external repository.

## Source issues

- none

## For the human reviewers

- Not tested: [FormalProof], a Lean repository, carries about 67 of the README's roughly 75 locators; the wording and arrangement checks were not run against it.

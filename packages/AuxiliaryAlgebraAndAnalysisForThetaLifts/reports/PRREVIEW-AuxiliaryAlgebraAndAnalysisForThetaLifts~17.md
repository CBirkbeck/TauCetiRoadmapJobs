# Review of AuxiliaryAlgebraAndAnalysisForThetaLifts (pull request #3533 at 2580282)
Folder: `TauCetiRoadmap/ShortGRH/AuxiliaryAlgebraAndAnalysisForThetaLifts/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `67bfd4d`, together with the pull request's title and description read against this head. Accepted with no finding. Both small corrections of the previous review are repaired: 2.2 now attributes the product `HeckeCosetModule.mul` to Tau Ceti, and the description states the dropped supplier, the new supplier sections of 4.1 (c) and the retitling of 1.1. Two format notes on untouched text stand, neither blocking. For the human reviewers: Serre (1977) and Amitsur (1980) could not be read.

## N01 — The Origin of 1.1 would be clearer as "equation (1.5), p. 14" of Chenevier

"2014, (1.5)" (line 96) is Amitsur's formula, Chenevier's equation (1.5) on p. 14. Chenevier also has a section 1.5, and IntegralHeckeAndGaloisDeterminants §0.5 cites his §1.10 for the same formula, so the bare "(1.5)" can be read as a section. Untouched by the change.

## N02 — Untouched text: the Origins of 2.2 (line 292) and 4.2 (line 553) cite Tamagawa (1963) without a theorem or page

A theorem or page number would let a reader find the commutativity statement that is meant.

## Previous findings

The previous review (of `67bfd4d`) had no finding (no R-numbered remark). Its other remarks:

- C01 — repaired: "(Mathlib `HeckeRing`, a Hecke pair by `IsHeckeTriple.of_diagonal`, with Tau Ceti's product `HeckeCosetModule.mul`, whose structure constants are the numbers of 4.2 (d))" (line 349–350). The repair introduces no new problem.
- C02 — repaired: the description now has "In AuxiliaryAlgebraAndAnalysisForThetaLifts, 4.1 (c) is derived from ModularInduction §1.3 and §4.6 as well, the roadmap no longer cites ModularCharactersAndBlocks, and 1.1 is retitled under the same number."
- N01 — not repaired: line 96 still reads "2014, (1.5)"; stands as N01.
- N02 — not repaired: lines 292 and 553 unchanged; stands as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.2, library paragraph (changed): the Hecke ring of `(K, Comm_G(K))` with Tau Ceti's product, structure constants those of 4.2 (d) | `G = GL₂(ℚ_p)`, `g = g′ = diag(p,1)`; `h = diag(p,p)` and `h = diag(p²,1)`; `n = 1` | `#{yK ⊆ KgK : y⁻¹h ∈ KgK}` = `p+1` and `1`; degrees `(p+1)² = (p+1)·1 + 1·p(p+1)`; `n = 1`: `1_{ϖK}∗1_{ϖ²K} = 1_{ϖ³K}`, constant `1` | agrees with Shimura's multiplicity in `HeckeCosetModule.structureConstants` |
| 2.2, attribution of the three names | Mathlib and Tau Ceti at the pins | `HeckeRing`, `IsHeckeTriple.of_diagonal`: Mathlib `NumberTheory/HeckeRing/Defs.lean` (its only file there, product "in later files"); `HeckeCosetModule.mul`: Tau Ceti `NumberTheory/HeckeRing/Multiplication.lean` | attribution right |
| Description, table row and sentence for this folder | *Needs:* lines at this head | 1.1: IntegralHeckeAndGaloisDeterminants §0.2, §0.5; 1.2: ModularInduction §0.4, §1.3, §4.7; 4.1: ModularInduction §1.3, §4.6; ModularCharactersAndBlocks named on 0 lines; 1.1 heading retitled, number kept | description agrees with the head |
| Description, "No Lean declaration is removed or restated" (this folder) | change against the merge base | 0 declarations removed, added or restated; 12 declarations elaborate | agrees |

The rows for the untouched statements (1.1, 1.2, 1.3, 2.1, 2.2 (a), 3.1, 3.2, 4.1, 4.2) stand as in the previous review, of `67bfd4d`.

- The change since `67bfd4d`: 2 lines replaced in the README (the library paragraph of 2.2); `Suggested.lean` unchanged, so the 12 elaborated signatures and the one-tactic probe stand.
- Library declarations opened at the pins (5): Mathlib `HeckeRing`, `IsHeckeTriple.of_diagonal` (`Mathlib/NumberTheory/HeckeRing/Defs.lean`); Tau Ceti `HeckeCosetModule.mul`, `HeckeCosetModule.structureConstants` (`TauCeti/NumberTheory/HeckeRing/Multiplication.lean`), `HeckeCosetModule.mul_comm_of_antiInvolution` (`TauCeti/NumberTheory/HeckeRing/Commutativity.lean`). All exist.
- Cross-roadmap citations resolved on main for the description's sentence: RepresentationTheory/ModularInduction §0.4, §1.3, §4.6, §4.7 are headings there.
- Source locators checked against the text: none in the changed passage (it cites no source). Seeded sample: only 2.2 falls in the changed text; its row is above.
- Pull request text: the title, the paragraph on standard theorems, the table row and the sentence for this folder, and the sections "What does not change" as far as they concern this folder, agree with the head. The quoted description is cut in "How it was checked"; what follows the cut was not read. The family index changed since `67bfd4d` only in its sentences on CrystallineRepresentationsAndKisinModules; its statement that this roadmap ends with a comparison layer holds (Layer 4).
- Dependency check: `depcheck: 51 roadmaps, 251 edges, 0 problem(s)`; no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: 12 `sorry` warnings, no error, no other warning. Every automatic check passed. Outside the 25 folders of the family and the family index the pull request changes nothing.
- Overlap check: read ShortGRH (the family index), CongruencesOfTwistedThetaLifts and GaloisRepresentationsOfUnitaryEigenforms; nothing shared. No open pull request changes this roadmap or drops an id it cites; the Hecke ring and its product are the libraries', cited and not restated.
- Record against the merge base: 4 layers at the base and at the head, none removed, retitled or added; one section heading retitled (1.1), number and subject kept.

Source independence: changed passages only; 1 passage compared (the library paragraph of 2.2, against the docstrings of the Mathlib and Tau Ceti Hecke-ring files), with 0 sources, none shared; largest share [ShortProof], 7 of 13 locators, as in the previous review; the arrangement was not compared, no layer being added, removed or reordered. Serre (1977) and Amitsur (1980) could not be read.

Research link: the roadmap collects auxiliary inputs of [ShortProof], the formal proof of a zero-free half-plane for Dirichlet L-functions: 1.1 rests on Amitsur's formula (Amitsur 1980; Chenevier 2014), 1.2 and 4.1 on the modular Artin theorem and the Cartan map (Serre 1977), 2.2 on Gelfand's trick (Tits 1979). Rests on the README and on Chenevier.

## Not verifiable

- Amitsur, *On the characteristic polynomial of a sum of matrices* (1980), in the Origin of 1.1: paywalled and not in the sources cache (untouched text).
- Serre, *Linear Representations of Finite Groups* (1977), Theorem 35, in the Origins of 1.2 and 4.1: a paywalled book, not in the sources cache (untouched text).
- Tits (1979, 3.3.3) and Tamagawa (1963), in the untouched Origins of 2.2 and 4.2: not in the sources cache, not read.

## Source issues

- none

## For the human reviewers

- **Not tested:** Serre (1977, Theorem 35), cited in the Origins of 1.2 and 4.1, and Amitsur (1980), cited in the Origin of 1.1, could not be read legally; their wording was compared only through Chenevier (2014) and the supplier roadmaps.

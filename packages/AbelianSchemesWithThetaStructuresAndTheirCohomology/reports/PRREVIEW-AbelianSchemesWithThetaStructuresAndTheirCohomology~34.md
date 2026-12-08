# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #3533 at a8751b2)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines in the folder since `0773b4c`, which also read the pull request's title and description against this head. Every sentence of the description about this folder, in the part available, agrees with the head, and the supplier sections changed elsewhere in the pull request since `0773b4c` still state what this roadmap cites them for. No findings; one small correction (another open pull request edits five citations of this README and no merge order is stated) and no format notes. Two facts are left for the human reviewers.

## C01 — Pull request #4656 changes five citations in this README, the two heads conflict there, and the description (as far as it was available) states no order

A reader of either pull request cannot tell which is rebased, and whichever merges second fails to merge in this file. #4656 (PadicPeriodRings: layers, numbered sections and period-functor boundaries) renumbers PadicPeriodRings and, in this roadmap's README, repoints `PadicPeriodRings §4.3` to `§7.3` and `§§4.2–4.3` to `§§6.1, 7.2–7.3`: five lines, which at this head are the Conventions entry on "Crystalline" (line 133), the *Needs* of 9.8 (line 2201), 10.11 (lines 2724 and 2771) and the supplier list (line 2894). This head keeps the numbering of `main` there, which is right while PadicPeriodRings on `main` has it, but the same paragraphs are rewritten here, so the two changes do not merge.

The smallest change is one sentence in the description: that #4656 edits these five citations of this roadmap (and files of CrystallineRepresentationsAndKisinModules, GaloisRepresentationsOfUnitaryEigenforms, IdelicReciprocityCountsAndCyclotomicClassGroups and PadicComparisonForFunctorCohomology), and which of the two is rebased. Since #4656 only exchanges section numbers in this file, rebasing it on this pull request and repeating the five replacements would be the lighter order; if #4656 merges first, this branch takes its numbers in the five lines.

## Previous findings

- The previous review (at `0773b4c`) had no findings, small corrections or format notes; there is nothing to repair.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 9.1 (b), with the hypothesis the description names ("`A` is a valuation ring of `Ω`") | `p` odd, `R = ℤ[1/2]`, `Y = Spec ℤ[1/2, i]` (finite étale, so proper and smooth, `d = 0`); `A = ℤ_(p) ⊂ ℚ` against `A` with fraction field `Ω` | `ℤ_(p)`: conjugation preserves `A`, is trivial on `𝔽_p`, swaps the two points of `Y_Ω`, so acts on `V⁰ = ℚ_ℓ²` by the swap. Fraction field `Ω`: `i ≢ −i` in `k`, inertia fixes both points | description's sentence true; README line 1901 has the hypothesis |
| AdelicUnitaryGroupsAndAlgebraicModularForms §8.4 (a), new since `0773b4c`, beside §1.4 (b) cited by 8.1 and 10.5 here | `K = 1`; `K = G` finite | `K = 1`: `a ⋆ 1_K = a`, `𝔄 = ℂ[G]`, acts by `0` everywhere iff `a = 0` (regular representation). `K = G`: `a ⋆ 1_G = (Σ a_g)·1_G`, `a` acts on `W^G` by `Σ a_g` | consistent with §1.4 (a), (b) as 8.1 and 10.5 use them; §1.4 itself unchanged but for its *Needs* line |

The rows of the previous review for untouched statements stand as in the previous review, of `0773b4c`.

- Folder: `git diff 0773b4c a8751b2` over the folder is empty; the folder's change against the merge base `c5393aa` is 553 lines, 10 layers, none removed, renumbered or retitled, one heading retitled under its number (10.4), 0 Lean declarations added, removed or restated.
- Description against the head, sentences about this folder: 10.4 (c) (line 2494) and 10.10 (c) (line 2700) exist in the comparison layer; 9.1 states the valuation-ring hypothesis (line 1901) and its Origin already had it (line 1893); both titles of 10.4 are as quoted; the family has 25 roadmap folders in this pull request; the Hecke algebra is the double-coset ring from 8.1 on (lines 1621, 1659). No sentence is contradicted.
- Suppliers: the set of roadmaps this README cites is the same at the merge base and at the head (18 names), so no supplier is added or dropped.
- Cross-roadmap citations re-resolved after the changes elsewhere in the pull request since `0773b4c`: AdelicUnitaryGroupsAndAlgebraicModularForms §1.4 (a), (b) (statements unchanged; *Needs* gains AutomorphicFormsOnReductiveGroups §0.6), §7.1 (one definition added, none removed), §2; IntegralRepresentationsOfGeneralLinearGroups §§1.1, 1.3, 6.1, 6.3, 6.4 (two anchor lines added, no statement changed). This README cites nothing of the other folders changed since `0773b4c`.
- Changes outside `TauCetiRoadmap/ShortGRH/`: none.
- Elaboration: `lake env lean` on `Suggested.lean` gives the `sorry` warning only; one declaration, `import Mathlib` only, no `set_option`. The worker's automatic checks passed on this head.
- Dependency check: `depcheck: 46 roadmaps, 205 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Decisions of the human reviewers: the head defines `𝓗(𝔑)` as the double-coset ring of the Hecke pair in 8.1, and 10.5 is an index that restores no second interface; nothing in the folder goes beyond the decision.

Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, PadicComparisonForFunctorCohomology, the ShortGRH index and AdelicUnitaryGroupsAndAlgebraicModularForms §§1.4, 7.1, 8.4; the Hecke algebra of a Hecke pair, its coset module and its description in the group algebra are owned by AdelicUnitaryGroupsAndAlgebraicModularForms §1.4 and cited here; nothing else shared. #4656 changes this README (C01) and drops no id it cites.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared; largest share `[ShortProof]`, 50 pointer lines, which are Lean declaration names and not prose; arrangement not compared, as no layer is added, removed or reordered. Shimura (1971), ch. 3, was not read.

Research link: Layers 8–10 construct Galois representations in the cohomology of Kuga–Sato-type families over unitary moduli through an Eichler–Shimura congruence relation (Deligne 1969; Shimura 1971 for Hecke rings), and Layer 1 is the classical theory of theta functions (Frobenius 1884; Mumford 1966); this rests on the README's Origins and References.

## Not verifiable

- The pull request's description was available only up to a cut inside the paragraph on SecondMomentsOfPoincareSeries. Its later sections, among them "The six further changes of the reviewers' list", which by its opening covers the Hecke algebra, and any statement of merge order, were not read; whether they say that 10.5 becomes an index, or name #4656, could not be checked.
- Shimura, *Introduction to the Arithmetic Theory of Automorphic Functions* (1971), ch. 3 and 7–8, cited in the Origins of 8.1 and 8.2: no legal copy held; cited by chapter only.
- Mumford 1966 and *Abelian Varieties*: no text held; they are cited in passages the change does not touch.
- Seeded sample: all fifteen sampled sections lie in text unchanged since `0773b4c` and were not reopened, as an incremental re-review prescribes.
- Ownership against open pull requests was checked from the list of closest roadmaps, #4656's copy of this README and the sibling folders of this pull request only.

## Source issues

- none

## For the human reviewers

- Record: on `main`, 10.5 has two lettered statements (the group-ring algebra maps onto the double-coset ring; its action and kernel). At this head 10.5 is an index; the content is in 8.1 and AdelicUnitaryGroupsAndAlgebraicModularForms §1.4 (a), (b). The decision on the Hecke-algebra interface was applied.
- Not tested: Shimura (1971), the source of the Hecke ring of a pair in 8.1 and 8.2, could not be read; wording was not compared with it.

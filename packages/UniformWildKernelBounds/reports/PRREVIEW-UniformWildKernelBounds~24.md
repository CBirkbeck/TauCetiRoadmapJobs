# Review of UniformWildKernelBounds (pull request #4880 at e0cd262)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/UniformWildKernelBounds/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `a7c9b7b`. Both changed lines narrow the citation in 3.17(a) for "de Rham implies potentially semistable" from NoncommutativeAndEquivariantIwasawa §F.6 to §F.6.3; that subsection exists at this head (the same pull request divides §F.6 into §§F.6.1–F.6.4), states the theorem for every complete discretely valued mixed-characteristic field with perfect residue field, and so covers the finite extensions `F_w/ℚ_ℓ` of 3.17(a). No finding; one small correction (the description does not mention the subdivision of §F.6) and one format note, neither blocking. The scope and the licence of the formal proof stay with the human reviewers.

## C01 — The description does not say that NoncommutativeAndEquivariantIwasawa §F.6 is divided into §§F.6.1–F.6.4 and that consumers are repointed

A reader of the description learns that the base field is generalised, but not that §F.6 gains four numbered subsections and that the roadmaps citing "§F.6" or "§F.6 stage 3" for Berger's theorem (this one in 3.17(a), lines 1403 and 1414; HeckeIdealsAndTaylorWilesRelations 3.13a; BaseChangeAndGaloisRepresentationsForUnitaryGroups 15.1) now cite §F.6.3. The headings `#### F.6.1` to `#### F.6.4` are new at this head (the base has only `### F.6`, with the semistabilization as its bold item 3). One sentence would do: "§F.6 of NoncommutativeAndEquivariantIwasawa is divided into §§F.6.1–F.6.4 (the id F.6 is kept), and the roadmaps that cite its semistabilization theorem now cite §F.6.3."

## N01 — The supplier contract still cites §F.6 where 3.17(a) now cites §F.6.3

Under "From TauCetiRoadmap.NoncommutativeAndEquivariantIwasawa" (line 4147) the contract reads "§F.6 (`deRham_iff_potentiallySemistable`), in 3.17(a)". It still resolves, since §F.6 contains §F.6.3, but the Route and the *Needs:* line of 3.17 now give the subsection, as the sibling contracts in HeckeIdealsAndTaylorWilesRelations and BaseChangeAndGaloisRepresentationsForUnitaryGroups do. Would read "§F.6.3" for consistency.

## Previous findings

- The previous review (of another pull request's change to this folder, at `8c8e887`) had no finding. Its one format note concerns 0.2 and 0.3, text this change neither touches nor affects; it is left to that review.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Cited by the changed lines: a de Rham representation is potentially semistable (NoncommutativeAndEquivariantIwasawa §F.6.3), used at `F_w/ℚ_ℓ` finite | `F_w` finite over `ℚ_ℓ`: complete, discretely valued, mixed characteristic, residue field `𝔽_q` perfect; `ℓ = 2` | §F.6.3 quantifies over every such field and says "including `p=2` and arbitrary Hodge–Tate weights"; 3.17(a) needs only finite `F_w` | covered; the citation is to the right subsection |
| Same theorem, both directions | rank 1: `χ_cyc^s`, `s ∈ ℤ_ℓ ∖ ℤ`; `s ∈ ℤ` | `s ∉ ℤ`: Sen weight `s` not an integer, not Hodge–Tate, so neither de Rham nor potentially semistable; `s ∈ ℤ`: crystalline and de Rham | "iff" consistent on both |
| 3.17(a), whose Route the change edits: de Rham with Weil–Deligne characters `ω_j` pairwise distinct on units implies potentially crystalline | Tate curve over `ℚ_ℓ`, `n = 2`; rank 1 | Tate curve: inertia trivial on the Weil–Deligne representation, `ω_0 = ω_1 = 1` on units, hypothesis fails, `N ≠ 0`: no contradiction. Distinct `ω_j`: `N` preserves the 1-dimensional inertia eigenlines, nilpotent, so `N = 0` | statement unchanged and consistent with the cited theorem |
| The citation resolves | §F.6.3 at this head; §F.6 at the merge base | head: heading "F.6.3 Embedded differential lattice and semistabilization" (line 3988) proves `deRham_iff_potentiallySemistable`; base: the same text as item 3 of §F.6 (line 3963), no F.6.3 heading | resolves at this head; the heading is this pull request's own |

- Source locators checked against the text: none; the changed lines cite a supplier section, not a source, and none of the fifteen sampled sections is changed or cites the changed lines (3.18, the nearest, is untouched).
- Cross-roadmap citations resolved at this head: NoncommutativeAndEquivariantIwasawa §F.6.3 (line 3988) and §F.6.4 (line 4004, the Weil–Deligne functor that PadicHodgeTheory §5.3 imports); PadicHodgeTheory §§3.6, 5.1, 5.3 (lines 676, 909, 943), of which this pull request changes 5.1 and 5.3 by widening the base field and repointing to §§F.6.3–F.6.4, with the Weil parameter kept on finite residue fields, as 3.17(a) uses it.
- Other suppliers this pull request changes and this README cites: LocalGaloisDeformationRings (changed in 0.2 and 0.4; cited here for §§1.3, 1.7, 1.9, F.0.2, F.2.3, unchanged), HeckeIdealsAndTaylorWilesRelations 3.13a and BaseChangeAndGaloisRepresentationsForUnitaryGroups 15.1 (the same §F.6 → §F.6.3 repointing only).
- Library declarations opened: none needed; `Suggested.lean` is unchanged and declares nothing, so there is no declaration to `#check` or to probe.
- Automatic checks: all pass on this head except the outside-folder check of a hand run (set aside below). Dependency check: `depcheck: 36 roadmaps, 184 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, no messages.
- Record: no heading removed, added or retitled; the 8 layers of the README at the merge base keep their ids and subjects; no item is removed. The family's index files are unchanged.
- Other open pull requests changing this folder (#3027, #3292) merge cleanly with this head; no id this README cites is dropped by an open pull request.

Overlap check: read HeckeIdealsAndTaylorWilesRelations, ReducibilityIdealsAndUltrafilterPatching, BaseChangeAndGaloisRepresentationsForUnitaryGroups; nothing shared. The change adds no object: the semistabilization theorem is owned by NoncommutativeAndEquivariantIwasawa §F.6.3 alone, and PadicHodgeTheory §5.1, HeckeIdealsAndTaylorWilesRelations 3.13a and BaseChangeAndGaloisRepresentationsForUnitaryGroups 15.1 cite it there.

Source independence: changed passages only; 2 passages compared with 0 sources (the changed lines are a supplier citation and carry no source wording), none shared. Largest share of the locators: [FormalProof]; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: the window theorem (7.4–7.6) bounds étale wild kernels of abelian fields uniformly, within the family's route to the Riemann hypothesis for Dirichlet L-functions ([FormalProof]); 3.17(a) uses Berger's theorem that de Rham representations are potentially semistable (Berger, 2002) to obtain ordinary flags. Rests on the README's Summary and References.

## Not verifiable

- Berger, *Représentations p-adiques et équations différentielles* (2002): not opened. The changed lines cite the supplier's section, which carries the locators; this folder gives no theorem number for it.

Automatic checks set aside as false positives: a hand run of the checks reports the pull request's other roadmap folders as changes outside this folder; they are the pull request's own, and the diff against `main` excluding them is empty.

## Source issues

- none

## For the human reviewers

- Scope: the main source is [FormalProof], an announced, unrefereed Lean formalisation by one author (README, References); the changed lines do not cite it.
- Licence: the licence of the [FormalProof] repository was not determined; the roadmap cites file paths and declaration names only, no text.

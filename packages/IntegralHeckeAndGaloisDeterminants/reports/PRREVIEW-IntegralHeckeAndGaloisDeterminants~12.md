# Review of IntegralHeckeAndGaloisDeterminants (pull request #3391 at 8297569)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines in the folder since `673e3d9`, this round reading the pull request's title and description against the head. The folder's change against `main` is still the one sentence of §1.2 relating the matrix-family `IsAbsolutelyIrreducible` to ArithmeticGaloisRepresentations §1.7, and the description's statements about this folder (the B2 row, the file counts, the two `Suggested.lean` files it names, neither of them this one) agree with the head. No findings; one small correction and one format note, both carried from the previous review and neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: References, line 5483: the SemisimpleAlgebras Layer 0 link breaks when that roadmap's open revision merges

The link reference `semisimplealgebras0`, used in the *Needs:* lines of §1.2 (lines 1509 and 1520), points to the anchor `#layer-0-the-jacobson-radical-and-the-semisimplicity-criterion-supporting-api-optional`. On main the heading (line 169 of `TauCetiRoadmap/RepresentationTheory/SemisimpleAlgebras/README.md`) carries the parenthesis "(supporting API, optional)"; at the head of the open revision #989 of SemisimpleAlgebras the heading is "Layer 0: the Jacobson radical and the semisimplicity criterion" (line 62 there), with no `<a id>` line keeping the old anchor. Once #989 merges, the link lands at the top of that file.

The cleaner repair is in #989 (keep the old anchor before the renamed heading). If it merges without one, retarget line 5483 to `#layer-0-the-jacobson-radical-and-the-semisimplicity-criterion`. This pull request did not write the line and need not change it.

## N01 — The added sentence of §1.2 sets `ContinuousRep.IsAbsolutelyIrreducible` in code font, but it is a proposed name declared nowhere

Neither the pinned Mathlib nor the pinned Tau Ceti has any `IsAbsolutelyIrreducible`; ArithmeticGaloisRepresentations writes the name in italics as a proposal (README line 627) and its `Suggested.lean` states the condition as `(ρ.baseChange (AlgebraicClosure k)).IsIrreducible` (line 145). It would read more truly in italics, as that roadmap has it. The description's B2 row uses the same code font.

## Previous findings

- The previous report (of `673e3d9`) has no finding R01, R02, …: nothing to repair. Its C02 (the description's "61 insertions, 38 deletions") is repaired: the description now says "a human should read the diff (20 files)", and the head changes 20 files. Its C01 and N01 stand, written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.2, lines 1714–1716 (the pull request's one sentence here; cited by the description's B2 row): the matrix-family predicate is the notion of ArithmeticGaloisRepresentations §1.7 | `Q₈` on `ℍ = ℚ⁴` by left multiplication | Here: `ℍ ⊗ ℂ ≅ M₂(ℂ)`, left regular module = two copies of `ℂ²`, stable plane: false. §1.7: span of image = `ℍ`, dim 4 ≠ 16: false. | Agree (irreducible, not absolutely) | None |
| Same | `Q₈` on `ℂ²` (`i ↦ diag(i, −i)`, `j ↦ (0 −1; 1 0)`) | Here: eigenlines of `i` are `e₁, e₂`, swapped by `j`; no stable line: true. §1.7: `1, i, j, k` independent, span `M₂(ℂ)`, dim 4 = 2²: true. | Agree | None |
| Same | `d = 0`; `1 ⊕ 1` over `𝔽₂` | `0 < 0` false, §1.7 requires `V ≠ 0`. `L·e₁` stable: false; span `k·I`, dim 1 ≠ 4: false. | Agree | None |
| Description, B2 row: "each now names `ContinuousRep.IsAbsolutelyIrreducible` of `ArithmeticGaloisRepresentations` §1.7. No predicate is removed and no bridge lemma is added." | Diff of the three folders against the merge base `e4921d5` | This folder: +3 −1 lines, the sentence above; the name appears in the added lines of SmallRamificationAndAbelianVarietyBaseCases and ArtinRepresentations; 0 Lean declarations changed here. | True at this head | None |
| Description: "Prose fixes to 18 roadmap READMEs"; "the diff (20 files)"; "It changes two `Suggested.lean` files" | `git diff --stat` against the merge base | 20 files: 18 READMEs, `LinearFormsInLogarithms/Suggested.lean`, `ExpanderGraphs/Suggested.lean`; nothing outside `TauCetiRoadmap/`; no `STATUS.md`, `PROGRESS.md`, `umbrellas/`, `.github/`. | True at this head | None |

The rows for the untouched statements stand as in the previous review, of `673e3d9`.

- Source locators checked against the text: 0 new (the folder is unchanged since `673e3d9`; the added sentence carries no locator, and the seeded sample's targets lie outside the changed passages).
- Library declarations opened: `TauCetiRoadmap/IntegralHeckeAndGaloisDeterminants/Suggested.lean` line 218 (`IsAbsolutelyIrreducible`: real body, explicit binders `k G d ρ`, `0 < d` and stable-subspace clause over every algebraically closed `L`); no `IsAbsolutelyIrreducible` in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 2. ArithmeticGaloisRepresentations §1.7 on main (heading line 588, definition lines 627–628, Burnside's form with the `k̄` equivalence); SemisimpleAlgebras Layer 0 on main (line 169) and at the head of #989 (C01).
- Merge-base README against head: no layer, item or heading removed, retitled or added; no Lean declaration removed, added or restated.
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD or CYCLE line. The sentence is a cross-reference to a roadmap on main, not a supplier edge.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 20 `sorry` warnings and no other message. No padding probe: no declaration changed.
- Pull request text: title and the description as quoted (the quote is cut inside "What was verified, and how"; what follows the cut was not read) checked against the head; no sentence about this folder is contradicted, and its change (one cross-reference sentence, no target, declaration, section or supplier added or removed) is stated.

Overlap check: read ArithmeticGaloisRepresentations, LanglandsParameterStacks, DerivedModuleAlgebra, LocalGaloisDeformationRings, DeformationAndDerivedPatchingAlgebra, AmitsurLevitzki, PadicFamilies, SmoothRepresentationsOfLocalGroups, EndoscopicTransferAndUnitaryTraceComparison as in the previous review (the lists are unchanged and the third is empty). The object the change touches is absolute irreducibility: ArithmeticGaloisRepresentations §1.7 owns it for representations, in Burnside's form; this roadmap keeps the matrix-family predicate its Lean headlines are stated with, and the sentence records the relation. Nothing else shared.

Source independence: changed passages only; none changed since `673e3d9`, so 0 further passages compared; the one sentence of the pull request was compared in the previous review with 2 texts, none shared; largest share Chenevier, 67 of 180 linked source citations (count carried, the text being unchanged); no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 1 and 4–5 develop Chenevier's determinants (2014), the algebraic form of Scholze's torsion Hecke-algebra Galois determinants; Layer 6 is the integral Ribet theorem of Dasgupta–Kakde–Silliman–Wang (2023); the henselian uniqueness follows Allen–Newton–Thorne (2020). Rests on the README's summary and references.

## Not verifiable

- The part of the description after the cut of the quoted text (the end of "What was verified, and how"): not read, outside this check.

## Source issues

- **Error** in Chenevier at Definition 2.19, p. 33: the source says a determinant is split when it is the determinant of a representation into `M_d(k)`, and calls this equivalent to `R/ker D` being a finite product of matrix algebras over `k`; it should define split by the product condition alone, since the norm `ℂ → ℝ` satisfies the first and not the second; affects nothing.

## For the human reviewers

- none

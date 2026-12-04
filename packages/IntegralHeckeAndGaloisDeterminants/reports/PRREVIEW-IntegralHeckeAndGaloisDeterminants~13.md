# Review of IntegralHeckeAndGaloisDeterminants (pull request #3391 at 30bbd1b)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines in the folder since `8297569`, this round reading the pull request's title and description, as they stand now, against the head. The folder's change against `main` is still the one sentence of §1.2 relating the matrix-family `IsAbsolutelyIrreducible` to ArithmeticGaloisRepresentations §1.7, and the description's statements that bear on this folder (the B2 row, "18 roadmap READMEs", "the diff (21 files)", the three `Suggested.lean` files it names, none of them this one) agree with the head. No findings and no small corrections; one format note, carried from the previous review and not blocking. Nothing is left for a human to decide.

## N01 — The added sentence of §1.2 sets `ContinuousRep.IsAbsolutelyIrreducible` in code font, but it is a proposed name declared nowhere

Neither the pinned Mathlib nor the pinned Tau Ceti has any `IsAbsolutelyIrreducible`; ArithmeticGaloisRepresentations writes the name in italics as a proposal (README line 627), so a reader who searches for the code-font name of §1.2 (line 1715) finds no declaration. It would read more truly in italics, as that roadmap has it. The description's B2 row uses the same code font.

## Deferred findings

- D01 — stands

## Previous findings

- The previous report (of `8297569`) has no finding R01, R02, …: nothing to repair. Its C01 (the SemisimpleAlgebras Layer 0 anchor) is deferred (D01) and is not written again; its N01 stands, written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.2, lines 1714–1716 (the pull request's one sentence here; cited by the description's B2 row): the matrix-family predicate is the notion of ArithmeticGaloisRepresentations §1.7 | `S₃` on `𝔽₃²` (reduction of the standard representation) | Here: `(1,1,1)` has sum 0 in characteristic 3, a fixed line in the sum-zero plane: false. §1.7: image spans the upper triangular matrices, dim 3 ≠ 4: false. | Agree | None |
| Same | `C₄` on `ℝ²` by rotation | Here: over `ℂ` the eigenline of `i` is stable: false. §1.7: span = `ℝ[i] ≅ ℂ`, dim 2 ≠ 4: false. | Agree (irreducible, not absolutely) | None |
| Same | a character (`d = 1`); `d = 0` | `d = 1`: no proper nonzero subspace, span `k`, dim 1 = 1²: both true. `d = 0`: `0 < 0` false; §1.7 requires `V ≠ 0`: both false. | Agree | None |
| Description, B2 row: "each now names `ContinuousRep.IsAbsolutelyIrreducible` of `ArithmeticGaloisRepresentations` §1.7. No predicate is removed and no bridge lemma is added." | Diff of this folder against the merge base `e4921d5` | +3 −1 lines in the README, the sentence above; 0 headings and 0 Lean declarations changed. | True at this head | None |
| Description: "Prose fixes to 18 roadmap READMEs"; "the diff (21 files)"; "It changes three `Suggested.lean` files" | `git diff --stat` against the merge base | 21 files: 18 READMEs and the `Suggested.lean` of LinearFormsInLogarithms, ExpanderGraphs, LocalVariationalFieldTheory; nothing outside `TauCetiRoadmap/`; no `STATUS.md`, `PROGRESS.md`, `umbrellas/`, `.github/`. | True at this head | None |

The rows for the untouched statements stand as in the previous review, of `8297569`.

- Source locators checked against the text: 0 new (the folder is unchanged since `8297569`; the added sentence carries no locator, and the seeded sample's targets lie outside the changed passages).
- Library declarations opened: `TauCetiRoadmap/IntegralHeckeAndGaloisDeterminants/Suggested.lean` line 218 (`IsAbsolutelyIrreducible`, a real body, used by the headlines at lines 245, 268, 294); no `IsAbsolutelyIrreducible` in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 2. ArithmeticGaloisRepresentations §1.7 on main (heading line 588, definition lines 627–628: Burnside's form, with the `k̄` equivalence); SemisimpleAlgebras Layer 0 on main (line 169, with the parenthesis) and at the head of its open revision (line 63, without it and with no kept anchor line): D01 stands.
- Merge-base README against head: no layer, item or heading removed, retitled or added; no Lean declaration removed, added or restated.
- Automatic checks: all passed on the worker's run; my own run reports only the pull request's other roadmap folders as changes outside this one, and they are its own. Dependency check output: `depcheck: 22 roadmaps, 98 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 20 `sorry` warnings and no other message. No padding probe: no declaration changed.
- Pull request text: the title and the description as quoted (the quote is cut inside the S4 bullet of "Left for a human decision"; what follows was not read) checked against the head; no sentence about this folder is contradicted, and its change (one cross-reference sentence; no target, declaration, section or supplier added or removed) is stated in the B2 row.
- Files changed outside the folder since `8297569` (seven, in AdelicAlgebraicGroups, ArithmeticStatisticsPartV, LinearFormsInLogarithms, LocalVariationalFieldTheory, SatoTateGroups, StableHomotopyKTheory): all in roadmap folders that are the pull request's own, each with its own review; this roadmap cites none of the changed passages.

Overlap check: read ArithmeticGaloisRepresentations, LanglandsParameterStacks, DerivedModuleAlgebra, LocalGaloisDeformationRings, DeformationAndDerivedPatchingAlgebra, AmitsurLevitzki, PadicFamilies, SmoothRepresentationsOfLocalGroups, EndoscopicTransferAndUnitaryTraceComparison as in the previous review (the lists are unchanged and the third is empty). The object the change touches is absolute irreducibility: ArithmeticGaloisRepresentations §1.7 owns it for representations, in Burnside's form; this roadmap keeps the matrix-family predicate its Lean headlines are stated with, and the sentence records the relation. Nothing else shared.

Source independence: changed passages only; none changed since `8297569`, so 0 further passages compared; the one sentence of the pull request was compared in an earlier review with 2 texts, none shared; largest share Chenevier, 67 of 180 linked source citations (count carried, the text being unchanged); no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 1 and 4–5 develop Chenevier's determinants (2014), the algebraic form of Scholze's torsion Hecke-algebra Galois determinants; Layer 6 is the integral Ribet theorem of Dasgupta–Kakde–Silliman–Wang (2023); the henselian uniqueness follows Allen–Newton–Thorne (2020). Rests on the README's summary and references.

## Not verifiable

- The part of the description after the cut of the quoted text (from the S4 bullet of "Left for a human decision" onwards): not read, outside this check.

## Source issues

- **Error** in Chenevier at Definition 2.19, p. 33: the source says a determinant is split when it is the determinant of a representation into `M_d(k)`, and calls this equivalent to `R/ker D` being a finite product of matrix algebras over `k`; it should define split by the product condition alone, since the norm `ℂ → ℝ` satisfies the first and not the second; affects nothing.

## For the human reviewers

- none

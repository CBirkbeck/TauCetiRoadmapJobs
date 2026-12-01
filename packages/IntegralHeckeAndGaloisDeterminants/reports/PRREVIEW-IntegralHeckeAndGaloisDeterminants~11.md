# Review of IntegralHeckeAndGaloisDeterminants (pull request #3391 at 673e3d9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `e4921d5`. The one added sentence (Layer 1, §1.2, after the definition of `IsAbsolutelyIrreducible`) is true: ArithmeticGaloisRepresentations §1.7 on main defines absolute irreducibility in Burnside's form for a nonzero representation over a field, with its equivalence with irreducibility over `k̄`, and the matrix-family predicate agrees with it on every representation I computed. I resolved the citation, recomputed the instances, ran the elaboration and the dependency check, and read the pull request's text against this head. No findings; two small corrections (one on untouched text, one on the description's line counts) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: References, line 5483: the SemisimpleAlgebras Layer 0 link breaks when that roadmap's open revision merges

The link reference `semisimplealgebras0`, used in the *Needs:* lines of §1.2 (lines 1509 and 1520), points to the anchor `#layer-0-the-jacobson-radical-and-the-semisimplicity-criterion-supporting-api-optional`. On main the heading carries the parenthesis "(supporting API, optional)"; at the head of the open revision #989 of SemisimpleAlgebras the heading is "Layer 0: the Jacobson radical and the semisimplicity criterion" (`TauCetiRoadmap/RepresentationTheory/SemisimpleAlgebras/README.md`, line 62 there) and no `<a id>` line keeps the old anchor. Once #989 merges, the link lands at the top of that file.

The cleaner repair is in #989 (keep the old anchor before the renamed heading). If it merges without one, retarget line 5483 to `#layer-0-the-jacobson-radical-and-the-semisimplicity-criterion`. This pull request did not write the line and need not change it.

## C02 — The description's line count is out of date: "the diff (61 insertions, 38 deletions)"

A reader told to read a diff of that size finds a different one: at this head the pull request changes 18 files with 64 insertions and 40 deletions (`git diff --stat` against the merge base `e4921d5`). The later commit to ClassicalArithmeticCompletion and AdelicAlgebraicGroups added the difference. Write "64 insertions, 40 deletions". The description's sentences about this folder (the B2 row; "changes no `Suggested.lean`"; "does not add, remove or restate any target") agree with the head: the folder's change is one sentence of the README.

## N01 — The new sentence sets `ContinuousRep.IsAbsolutelyIrreducible` in code font, but it is a proposed name declared nowhere

Neither the pinned Mathlib nor the pinned Tau Ceti has any `IsAbsolutelyIrreducible`; ArithmeticGaloisRepresentations writes the name in italics as a proposal (README line 627) and its `Suggested.lean` states the condition as `(ρ.baseChange (AlgebraicClosure k)).IsIrreducible` (line 145). A reader who searches for the backticked name finds nothing. It would read more truly in italics, as that roadmap has it, or as "the predicate ArithmeticGaloisRepresentations §1.7 proposes".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| New sentence (lines 1714–1716): the matrix-family `IsAbsolutelyIrreducible` is the notion of ArithmeticGaloisRepresentations §1.7 | `d = 0` | Here: `0 < 0` false. §1.7: defined for `V ≠ 0`; its Check rejects the zero representation. | Agree | None |
| Same | A character, `d = 1` | Here: `L¹` has only `⊥`, `⊤`; true. §1.7: span contains `ρ(1) = 1`, equals `End(k)`, dim 1 = 1²; true. | Agree; matches "every character is" | None |
| Same | `1 ⊕ 1` over `𝔽₂`, `d = 2` | Here: `L·e₁` stable, proper, nonzero; false. §1.7: span `k·I`, dim 1 ≠ 4; false. | Agree | None |
| Same, irreducible not absolutely | `ℤ/4` on `ℚ²` by `J = (0 −1; 1 0)` | Here: `J(1,−i) = (i,1) = i·(1,−i)`, stable line over `ℂ`; false. §1.7: span `ℚ[J]`, dim 2 ≠ 4; false. | Agree | None |
| Same, non-abelian | Standard representation of `S₃` over `ℚ` | Here: 3-cycle eigenlines `(1,ω^{±1})`-type are swapped by a transposition; true. §1.7: image spans `M₂(ℚ)`, dim 4; true. | Agree | None |
| Same, a family that is not a representation | `{E₁₂, E₂₁} ⊂ M₂(k)` | `E₁₂` fixes only the line `ke₁`, `E₂₁` only `ke₂`: predicate true. Span has dim 2 ≠ 4. | Differ off representations; the sentence says "for a representation", every use passes one | None |
| "with its equivalence with irreducibility over the algebraic closure" | §1.7 on main, lines 627–633 | States "equivalently `V ⊗_k k̄` is irreducible"; API lists the comparison with `k̄ ⊗ V` | Present as cited | None |
| §1.2 absolute irreducibility of a determinant, Chenevier Def.-Prop. 2.18, p. 32 (cited by the paragraph before the change) | `det` on `M₂(k)`; reduced norm of `ℍ/ℝ` | `M₂(k̄)/ker = M₂(k̄)`: (ii) holds. `ℍ ⊗ ℂ ≅ M₂(ℂ)`: absolutely irreducible though `ℍ ≇ M₂(ℝ)`, not split | Locator supports the README's "independently of splitness" | None |
| §1.2 splitness, Chenevier Def. 2.19, p. 33 | `N_{ℂ/ℝ}` on `R = ℂ`, `d = 2` | Regular representation `ℂ → M₂(ℝ)` has `det = a² + b²`; `ker D = 0`, `R/ker D = ℂ`, not a product of `M_n(ℝ)` | Source's two forms differ; README uses the product form and says so | Source issue |
| Headline `Determinant.exists_realization_of_henselian`, hypothesis `IsAbsolutelyIrreducible` | `A = ℤ_p`, `G = ℤ`, `ρ₁ = 1 ⊕ 1`, `ρ₂(n) = (1 n; 0 1)` | Both have determinant law `(Σ aₙ)²`, not conjugate; predicate fails (`L·e₁` stable), so nothing is claimed | Hypothesis needed and present | None |

- Source locators checked against the text: 2 (Chenevier lines 1346–1356, p. 32; lines 1377–1387, p. 33). The added sentence carries no locator; the seeded sample's targets (0.3, 0.6, 0.7, 1.4–1.7, 2.1, 2.2, 5.1, 5.3, 6.1, 6.2, 6.6, 6.7) lie outside the changed and affected passages.
- Library declarations opened: `TauCetiRoadmap/IntegralHeckeAndGaloisDeterminants/Suggested.lean` line 218 (`IsAbsolutelyIrreducible`, real body, explicit binders); no `IsAbsolutelyIrreducible` in the pinned Mathlib or Tau Ceti; ArithmeticGaloisRepresentations `Suggested.lean` line 145.
- Cross-roadmap citations resolved: ArithmeticGaloisRepresentations §1.7 (main, heading at line 588, definition at 627; identical in this pull request's tree); SemisimpleAlgebras Layer 0 on main and at the head of #989.
- Previous review: no findings to repair; the folder is unchanged since the head it read. Its small correction (now C01) and format note (N01) stand as written. Merge-base README against head: no layer, item or heading removed, retitled or added; no Lean declaration changed.
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD or CYCLE line. The new sentence is a cross-reference to a roadmap on main, not a supplier edge.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 20 `sorry` warnings and no other message. No padding probe was needed: no declaration changed.
- Pull request text: 18 files changed, all READMEs, all in folders the pull request owns; 64 insertions and 40 deletions against the description's 61 and 38 (C02).

Overlap check: read ArithmeticGaloisRepresentations, LanglandsParameterStacks, DerivedModuleAlgebra, LocalGaloisDeformationRings, DeformationAndDerivedPatchingAlgebra, AmitsurLevitzki, PadicFamilies, SmoothRepresentationsOfLocalGroups, EndoscopicTransferAndUnitaryTraceComparison (the third list is empty). The object the change touches is absolute irreducibility: ArithmeticGaloisRepresentations §1.7 owns it for representations, in Burnside's form; this roadmap keeps the matrix-family predicate its Lean headlines are stated with, and the new sentence records the relation. Nothing else shared.

Source independence: changed passages only; 1 sentence compared with 2 texts (ArithmeticGaloisRepresentations §1.7; Chenevier lines 1346–1387), none shared beyond the standard name "Burnside's form"; largest share Chenevier, 67 of 180 linked source citations (count carried from the previous review, the text being unchanged); no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 1 and 4–5 develop Chenevier's determinants (2014), the algebraic form of Scholze's torsion Hecke-algebra Galois determinants; Layer 6 is the integral Ribet theorem of Dasgupta–Kakde–Silliman–Wang (2023); the henselian uniqueness follows Allen–Newton–Thorne (2020). Rests on the README's summary and references.

## Not verifiable

- Nothing in the changed passage.

## Source issues

- **Error** in Chenevier at Definition 2.19, p. 33: the source says a determinant is split when it is the determinant of a representation into `M_d(k)`, and calls this equivalent to `R/ker D` being a finite product of matrix algebras over `k`; it should define split by the product condition alone, since the norm `ℂ → ℝ` satisfies the first and not the second; affects nothing.

## For the human reviewers

- none

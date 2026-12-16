# Review of AlgebraicTopology (pull request #6414 at f79c257)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `f742325`, together with the pull request's title and description. The change returns three lines of `Suggested.lean` to the text they have on main, so that the folder's whole change against main is the new README section §1.7; no statement changes, the elaborated type of the one theorem touched is the same as before, and the description now says truthfully that nothing but the README changes in this folder. No finding remains, so the folder is accepted; there are three format notes (two carried, one a consequence of the restoration), none blocking, and nothing is left for a human to decide.

## N01 — §1.7 records its inputs and its consumer only in its own *Needs:* line

The Layer 1 Dependencies line, the list of what is taken from Mathlib and Tau Ceti, and the downstream consumers do not mention the Tau Ceti declarations §1.7 consumes or PolyhedralAndCubicalComplexesDictionary 9.2, which uses it. One line in each would complete the record; optional.

## N02 — §1.7 could name the Tau Ceti special case it generalises

The closing sentence of §1.7 on Tau Ceti's presentation complexes describes `TauCeti.PresentationComplex.fundamentalGroupMulEquiv` without naming it. Naming it would show an implementer what to adapt; optional.

## N03 — Main's text of `properStrongDeformationRetract_of_inverse` uses a deprecated Mathlib name

With main's lines restored, lines 489, 492 and 496 of `TauCetiRoadmap/AlgebraicTopology/Suggested.lean` again write `continuous_subtype_val`, which the pinned Mathlib keeps only as a deprecated alias of `continuous_subtypeVal` (`Mathlib/Topology/Constructions.lean`), so elaboration gives three deprecation warnings beside the `sorry` warnings. The file is identical to main's, the statement is unaffected (the term is a proof of continuity of `Subtype.val`), and a supplier addition rightly changes no existing line; the rename belongs in a separate revision of this roadmap.

## Deferred findings

- D01 — stands

## Previous findings

The previous review, of `f742325`, had no finding (no R01); its small correction and format notes are accounted for instead.

- C01 (three undeclared Tau Ceti names in §5.0, §8.8 and the supplier contracts, untouched text) — not repaired: deferred (D01).
- N01 (inputs and consumer of §1.7 recorded only in its *Needs:* line) — not repaired: the README is unchanged since `f742325` and names PolyhedralAndCubicalComplexesDictionary nowhere; restated as N01.
- N02 (name the Tau Ceti special case) — not repaired: the closing sentence of §1.7 is unchanged; restated as N02.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `properStrongDeformationRetract_of_inverse` after the three lines return to main's text | A = X; A = ∅ ≠ X; A = {0} ⊆ ℝ | A = X: g = r = id, holds. A = ∅: no g : C(X, ∅), vacuous. {0} ⊆ ℝ: g constant, preimage of {0} is ℝ, not compact, g not proper: hypotheses fail, as they must | elaborated type unchanged: `continuous_toFun := ⋯` is a proof term, the alias and its target have the same type; `[T2Space X] [LocallyCompactSpace X]` and four properness hypotheses kept | none |
| §1.7 kernel statement (cited by the changed description sentence; README unchanged) | X a point, two cells along the constant loop | Y = S²∨S², π₁ = 1; kernel of 1 → 1 is trivial = normal closure of the trivial class | holds | none |

The rows for the untouched statements stand as in the previous review, of `f742325`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.7 | AlgebraicTopology §1.3, §1.4, §1.5 | yes | yes | this roadmap's own sections; no changed section cites another roadmap; unchanged since `f742325` |

- Source locators checked against the text: 0 this round; the diff changes no README line and no docstring, and no target of the seeded sample falls in the changed passage (the theorem touched belongs to the proper-homotopy material of Layer 7, README lines 3248 and 3379, which is not sampled).
- Library declarations opened at the pin: `continuous_subtypeVal` (Mathlib `Topology/Constructions.lean`), with `continuous_subtype_val` its deprecated alias (since 2026-11-10) in the same file.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AlgebraicTopology/Suggested.lean` exits with 22 `sorry` warnings and the three deprecation warnings of N03, no error.
- Comparison with main: `TauCetiRoadmap/AlgebraicTopology/Suggested.lean` at this head is byte-identical to main's; the folder's change against the merge base `a253abd` is 66 inserted README lines (the heading `### 1.7 Attaching 2-cells along loops` and its text), 0 deletions, 0 layers removed or retitled, 0 declarations removed, added or restated.
- Automatic checks: the one check that reported anything is the build's "only `sorry` warnings" rule, for the three deprecation warnings: the warnings exist but are main's own lines and no build failure, so the check is set aside as a false positive for this change and the warnings are written as N03. Dependency check: `depcheck: 37 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder: none besides the pull request's own roadmap folder PolyhedralAndCubicalComplexesDictionary (README, `Suggested.lean`, `metadata.toml`).
- Title and description against the head: "a new section, §1.7, at the end of its Layer 1, cited from this roadmap; nothing else in that folder changes": true at this head (README only). "the one path outside the roadmap folder is `TauCetiRoadmap/AlgebraicTopology/README.md`": true. The validation sentence on the targeted build speaks of the new roadmap's module. The three other open pull requests that change this folder merge cleanly with this head and the description lists them. No sentence is contradicted, no change of this folder is left unstated.
- Overlap check: read CharacteristicClasses, ClassifyingSpaces, GeneralizedCohomology; nothing shared.
- Cross-roadmap citations resolved: PolyhedralAndCubicalComplexesDictionary cites AlgebraicTopology §1.7 (8 times in its README at this head), and §1.7 stands at README line 284.

Source independence: changed passages only: 3 changed lines of Lean, a library name inside a proof term, no prose and no docstring, so 0 passages compared with 0 sources, none shared; arrangement not compared (no layer added, removed or reordered); largest share hatcher.

Research link: §1.7 computes the fundamental groups of Salvetti complexes, the right-angled Artin groups, for PolyhedralAndCubicalComplexesDictionary 9.2, the setting of Charney (2007) and of special cube complexes; rests on the consumer's README and the README's downstream-consumer lines.

## Not verifiable

- The fifteen targets of the seeded sample (1.3, 1.5, 2.1, 4.3, 4.5, 4.6, 4.9, 5.5, 6.0, 6.1, 7.1, 8.6, 8.10, 8.12, 8.14) lie in untouched text that no changed passage cites; their locators were not opened in this incremental round.

Automatic checks set aside as false positives: the build check reports the Lean file as not building, but elaboration ends with no error; all it found are three deprecation warnings for a renamed Mathlib lemma, in lines of `TauCetiRoadmap/AlgebraicTopology/Suggested.lean` that are identical to main's and that this pull request, whose change to this folder is a supplier addition to the README, may not alter (format note N03 records them).

## Source issues

- none

## For the human reviewers

- none

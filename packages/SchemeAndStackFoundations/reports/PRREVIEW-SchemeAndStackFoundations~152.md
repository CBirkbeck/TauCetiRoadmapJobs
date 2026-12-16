# Review of SchemeAndStackFoundations (pull request #6636 at b8ec068)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `b8ec3cd`, and the one blocking finding of the previous review is repaired, since the pull request no longer touches the generated files under `goals/` and merges cleanly into `main`. The two changed `*Needs:*` lines (§1.1a and §1.9a) remain sound against the pinned Tau Ceti. Accepted; one small correction and one format note are carried over, neither blocking, and nothing is left for a human to decide.

## C01 — §1.1a's `*Needs:*` line names no provider for effective descent of affine morphisms along a quasi-compact `p`, which its text still takes from ModularCurves 0E

The "Affine morphisms" bullet of §1.1a (line 2779) says "For `p` quasi-compact, effectiveness is ModularCurves 0E (its Layer 0.5) … and it is not proved again here", and the quasi-affine and quasi-finite bullets rest on that case. The `*Needs:*` line as this pull request leaves it (line 2844) drops ModularCurves 0E and puts nothing in its place, so a reader of the line finds no source for a step the route uses, while the Dependencies paragraph of Layer 1 (line 4445) still says §1.1a uses ModularCurves 0E.

Dropping the roadmap edge is justified, because the pinned Tau Ceti proves the statement: `TauCeti.DescentDatum.exists_isAffineHom_baseChange_hom_isIso_of_quasiCompact` (`TauCeti/AlgebraicGeometry/Descent/Fpqc.lean`), for `p` surjective, flat and quasi-compact over an arbitrary base and `X ⟶ S'` affine, with a model affine over `S`. Add that declaration to the Tau Ceti list of §1.1a's `*Needs:*`, as the changed line of §1.9a already does for the affine quotient.

## N01 — Untouched text: §1.1a, lines 2783 and 2789, give line numbers of library files that have drifted

`Descent/MorphismProperty.lean:122` is line 125 and `Descent/Affine.lean:532` is line 533 at the pin. The declaration name and file alone do not drift.

## Previous findings

- R01 — repaired: the diff against `main` now touches 20 roadmap READMEs and nothing under `goals/` or `umbrellas/`; a trial merge of this head into `main` at `41cec5b` reports no conflict.
- C01 — not repaired: line 2844 reads "*Needs:* §0.1, §0.2a, §0.6 (for the Hartogs Check); Tau Ceti `TauCeti.DescentDatum` with `Hom`, `baseChange`, …", without the quasi-compact effectiveness theorem. Written again as C01.
- N01 — not repaired: the two `file.lean:NNN` locators stand. Written again as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1a `*Needs:*` without ModularCurves 0E | `p` surjective flat quasi-compact, `S'` not affine, `X ⟶ S'` affine | README: effective, model affine over `S`. Pin (`Descent/Fpqc.lean`): `[Surjective p] [Flat p] [QuasiCompact p] [IsAffineHom X.hom]` gives `IsAffineHom X₀.hom` and an iso of descent data | input proved at the pin; line names no provider | C01 |
| §1.1a affine case, `S` affine, `p` flat quasi-compact, not surjective | `S' = ∅ ⟶ S` | Pin: `exists_isAffine_baseChange_hom_isIso_of_quasiCompact` needs no `Surjective`; existence only (`X₀ = ∅` works), uniqueness is where surjectivity enters | agree with README's "any flat `p` of affine schemes" | none |
| §1.9a `*Needs:*`: affine quotient `U'/R'` | `U'` affine, `R' ⇉ U'` finite étale equivalence relation; `R' = U'` diagonal | Pin (`Quotient/EquivalenceRelation.lean`): `[IsAffine X] [IsEquivalenceRelation p₁ p₂] [IsFinite p₁] [Flat p₁]` + finite presentation; diagonal gives `X/R = X`, kernel pair `X ×_X X = X` | hypotheses cover the use | none |

The rows for the untouched statements stand as in the previous review, of `b8ec3cd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1a (text; `*Needs:*` no longer cites it) | ModularCurves 0E | yes: Layer 0E is Layer 0.5 by ModularCurves' table of labels on `main` | yes: affine schemes over `S'` along a flat surjective quasi-compact `p` | realised at the pin, C01 |
| §1.9a (text; `*Needs:*` no longer cites it) | ModularCurves 0C | yes: Layer 0C is Layer 0.3, item 3 of §0.3 on `main` | yes: finite locally free equivalence relations on an affine scheme | realised at the pin by the three declarations the line names |

- Record: README at the merge base (`fd432a3`) against the head: 0 headings, 0 layers, 0 Lean declarations removed, added or retitled; the folder's change is two `*Needs:*` lines (3 insertions, 2 deletions).
- Library declarations opened at the pin: 6 (`Descent/Fpqc.lean`: `exists_isAffine_baseChange_hom_isIso_of_quasiCompact`, `exists_isAffineHom_baseChange_hom_isIso_of_quasiCompact`; `Descent/Affine.lean`: `exists_isAffine_baseChange_hom_isIso`; `Descent/MorphismProperty.lean`: the `IsAffineHom` descent instance; `Quotient/EquivalenceRelation.lean`: `affineCoequalizerπ`, `isKernelPair_affineCoequalizerπ`, `isColimitFppfYonedaAffineCoequalizerCofork`).
- Cross-roadmap citations resolved: 2 (ModularCurves 0E and 0C on `main`; ModularCurves is not changed by this pull request).
- Source locators checked against the text: 0 (no changed passage carries one; see Not verifiable).
- Dependency check: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` (unchanged by the pull request): exit 0, `sorry` the only warning. The one-tactic probe and the `#check` comparison were not repeated on the unchanged file.
- Automatic checks: all passed at this head. Changes outside the folder: none beyond the pull request's own roadmap folders.
- The pull request's text: "The goal lists are generated by the main-branch sync" and "adds no roadmap targets and introduces no new mathematical statements" agree with the head; the sentences on this folder ("replace retired citations with native declarations") do too.
- Overlap check: read PurityForFlatCohomology, VirtualFundamentalClassPartII, EtaleCohomologyFoundations; nothing shared with the changed lines (EtaleCohomologyFoundations owns effective descent along étale coverings for its own morphism classes, not the fpqc affine case or the affine quotient). The other open pull requests that change this roadmap merge cleanly with this one in this folder; the conflicts reported with the section-division pull request are in other roadmaps' READMEs.
- Source independence: changed passages only; 2 passages compared with 0 sources (the changed lines are lists of section ids and declaration names, with no prose from a source), none shared; arrangement not compared (no layer added, removed or reordered).
- Research link: the roadmap supplies the scheme, algebraic-space and stack foundations (descent, quotients, deformation theory, after the Stacks project and SGA 1/3) that the arithmetic-geometry roadmaps cite; the changed lines serve the dependency closure of the Kato Euler-system goal named in the description. Rests on the README's statement of purpose and the pull request's description.

## Not verifiable

- The seeded sample (§§0.10, 0.28, 0.29, 1.4, 1.14, 1.21, 2.4, 3.1, 4.3, 4.5, 4.6, 4.7, 4.14, 4.18, 4.19): none of these sections is changed or affected by the change, so none was checked in this incremental re-review.
- Stacks locators in the text around the changed lines (Lemma 35.37.1 (0245), Lemma 35.36.2 (02W3)): in untouched text; not opened.
- Ownership against the open pull requests was checked only through the overlap list, not by reading each head.

## Source issues

- none

## For the human reviewers

- none

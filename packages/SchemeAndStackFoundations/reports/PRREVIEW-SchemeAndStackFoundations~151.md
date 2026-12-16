# Review of SchemeAndStackFoundations (pull request #6636 at b8ec3cd)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 5 changed lines since `36dba3e`. The two changed `*Needs:*` lines (§1.1a and §1.9a) were read against the pinned Tau Ceti and against ModularCurves on `main`, and the mathematics of both is sound: every input they drop or add is proved at the pin. One finding blocks: the pull request rewrites three generated files under `goals/`, which lie outside every roadmap folder and now conflict with `main`. There is one small correction (§1.1a's `*Needs:*` line no longer names a provider for the quasi-compact affine case its text relies on) and one format note on untouched text; nothing is left for a human to decide.

## R01 (P2) — The pull request rewrites the generated lists `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md`, which are not roadmap text and now conflict with `main`

These three files are written by the goals generator on `main`; `goals/README.md` ("Pull requests that change a roadmap") says that the author of a roadmap change does not regenerate them. Carrying them makes the pull request unmergeable as it stands and mixes generated output with the citation repairs under review. A trial merge of this head into `main` at `fd432a3` (`git merge-tree --write-tree origin/main HEAD`) reports conflicts in `goals/DIAGNOSTICS.md` and `goals/GRH-items.md`; the diff against the merge base is 35 insertions and 45 deletions across the three files.

The smallest change: restore the three files to their state on `main` (`git checkout origin/main -- goals/DIAGNOSTICS.md goals/GRH-items.md goals/LMFDB-items.md`) and keep the held-item counts in the description, where they already are. The lists regenerate on `main` after the merge.

## C01 — After the change, §1.1a's `*Needs:*` line names no provider for effective descent of affine morphisms along a quasi-compact `p`, which its text still takes from ModularCurves 0E

The "Affine morphisms" bullet of §1.1a (line 2779) says "For `p` quasi-compact, effectiveness is ModularCurves 0E (its Layer 0.5) … and it is not proved again here", and the quasi-affine and quasi-finite bullets rest on that case. The changed `*Needs:*` line (line 2844) drops ModularCurves 0E and puts nothing in its place, so a reader of the line finds no source for a step the route uses, while the Dependencies paragraph of Layer 1 (line 4445) still says §1.1a uses ModularCurves 0E.

Dropping the roadmap edge is justified, because the pinned Tau Ceti proves the statement: `TauCeti.DescentDatum.exists_isAffineHom_baseChange_hom_isIso_of_quasiCompact` (`TauCeti/AlgebraicGeometry/Descent/Fpqc.lean`), for `p` surjective, flat and quasi-compact over an arbitrary base and `X ⟶ S'` affine, with a model affine over `S`. The line should say so, as the changed line of §1.9a does for the affine quotient: add that declaration to the Tau Ceti list of §1.1a's `*Needs:*`. (In §1.9a the same pattern is already complete: the route names ModularCurves 0C and the `*Needs:*` line names the three declarations that realise it.)

## N01 — Untouched text: `README.md` §1.1a, lines 2782 and 2788, give line numbers of library files that have drifted

`Descent/MorphismProperty.lean:122` is now line 125 and `Descent/Affine.lean:532` is line 533 at the pin. The declaration name and file alone do not drift.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1a `*Needs:*` without ModularCurves 0E | `p` surjective flat quasi-compact, `S'` not affine, `X ⟶ S'` affine | README: effective, model affine over `S`. Pin: `exists_isAffineHom_baseChange_hom_isIso_of_quasiCompact` has `[Surjective p] [Flat p] [QuasiCompact p] [IsAffineHom X.hom]`, concludes `IsAffineHom X₀.hom` | input proved at the pin; line names no provider | C01 |
| §1.1a affine case, `S`, `S'`, `X` affine | `p` flat, not assumed surjective | README: Tau Ceti `exists_isAffine_baseChange_hom_isIso`, any flat `p` of affines. Pin: `[IsAffine S] [IsAffine S'] [Flat p] [IsAffine X.left]` | agree | none |
| §1.9a `*Needs:*`: affine quotient `U'/R'` | `U'` affine, `R' ⇉ U'` equivalence relation with finite étale projections | README needs: affine scheme, kernel pair, fppf quotient sheaf. Pin: `[IsAffine X] [IsEquivalenceRelation p₁ p₂] [IsFinite p₁] [Flat p₁] [LocallyOfFinitePresentation p₁]`; finite étale gives all three | hypotheses cover the use | none |
| §1.9a open-subspace step | `U'/R'` as fppf sheaf quotient | README: quotient sheaf of §1.5 is representable by `U'/R'`. Pin: `isColimitFppfYonedaAffineCoequalizerCofork` is a colimit cofork in `Scheme.fppfTopology` sheaves | agree | none |
| ModularCurves §0.3 item 3 against the new §1.9a names | same three declarations | ModularCurves on `main` lists `Scheme.Hom.affineCoequalizerπ`, `isKernelPair_affineCoequalizerπ`, `isColimitFppfYonedaAffineCoequalizerCofork` as realising item 3 | same object, one owner | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1a (text; `*Needs:*` no longer cites it) | ModularCurves 0E | yes: Layer 0E is Layer 0.5 by the table "Labels used by other roadmaps"; §0.5 on `main` | yes: "schemes affine over `S'` along a flat surjective quasi-compact `p` which need not be affine (Stacks, Tag 0245)" | realised at the pin, C01 |
| §1.9a (text; `*Needs:*` no longer cites it) | ModularCurves 0C | yes: Layer 0C is Layer 0.3; item 3 of §0.3 on `main` | yes: finite locally free equivalence relations on an affine scheme, quotient affine and representing the fppf quotient | realised at the pin by the declarations the line now names |

- Record: README at the merge base against the head: 0 headings removed or added, 0 layers removed or retitled, 0 Lean declarations changed; the two hunks change `*Needs:*` lines only.
- Library declarations opened at the pin: 6 (`Descent/Fpqc.lean`, `Descent/Affine.lean`, `Descent/MorphismProperty.lean`, `Quotient/EquivalenceRelation.lean`: `affineCoequalizerπ`, `isKernelPair_affineCoequalizerπ`, `isColimitFppfYonedaAffineCoequalizerCofork`).
- Cross-roadmap citations resolved: 2 (ModularCurves 0E and 0C, on `main` at `fd432a3`).
- Source locators checked against the text: 0 (the changed lines carry none; see Not verifiable).
- Dependency check: `depcheck: 36 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` (unchanged by the pull request): exit 0, `sorry` the only warning. The file is unchanged, so the one-tactic probe and the `#check` comparison were not repeated.
- Automatic checks: one reported, the three files under `goals/`; it is real (R01).
- The pull request's text: its sentences on this folder ("replace retired citations with native declarations", "adds no roadmap targets and introduces no new mathematical statements") agree with the head.
- Overlap check: read PurityForFlatCohomology, VirtualFundamentalClassPartII, EtaleCohomologyFoundations; nothing shared with the changed lines (EtaleCohomologyFoundations owns effective descent along étale coverings for its own morphism classes, not the fpqc affine case or the affine quotient). The four other open pull requests that change this roadmap merge cleanly with this one in this folder; the reported conflict with the section-division pull request is in another roadmap's README.
- Source independence: changed passages only; 2 passages compared with 0 sources (the changed lines are lists of section ids and declaration names, with no prose from a source), none shared; arrangement not compared (no layer added, removed or reordered).
- Research link: the roadmap supplies the scheme, algebraic-space and stack foundations (descent, quotients, deformation theory, after the Stacks project and SGA 1/3) that the arithmetic-geometry roadmaps cite; the changed lines serve the dependency closure of the Kato Euler-system goal named in the description. Rests on the README's statement of purpose and the pull request's description.

## Not verifiable

- The seeded sample (§§0.2, 0.10, 0.21, 1.1, 1.4, 1.8, 1.13, 2.9, 2.21, 2.25, 3.8, 4.3, 4.7, 4.24, 5.10): none of these sections is changed or affected by the change, so none was checked in this review of the change.
- Stacks locators in the text around the changed lines (Lemma 35.37.1 (0245), Proposition 67.50.2 (03XX)): the cached Stacks text is the project's index page only; the locators are in untouched text and were not opened.
- Ownership against the open pull requests was checked only through the overlap list, not by reading each head.

## Source issues

- none

## For the human reviewers

- none

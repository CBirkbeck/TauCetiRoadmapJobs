# Review of SurfacesInFourManifolds (pull request #3781 at 0243e35)

**Verdict:** accepted

**Summary.** Accepted: the only change since the previous review is the wrapping of one over-long line of the module docstring of `Suggested.lean`, which repairs the previous format note; no statement, locator or citation changed, and the file elaborates with `sorry` as its only warning. There are no findings, no small corrections and no format notes. For the human reviewers: Hirsch, which carries most of the locators, could not be read.

## Previous findings

- N01 — repaired: "`TauCeti.SmoothEmbedding.normalSpaceFiberBundle`, but homotopy classes of framings of a / vector bundle and relative Euler classes have no carrier;" the two lines are 90 and 58 characters; no line of the file exceeds 100.

The previous report had no findings (R) and no small corrections (C).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Docstring, §2.4: the normal bundle is `TauCeti.SmoothEmbedding.normalSpaceFiberBundle`; framing classes and relative Euler classes have no carrier | the declaration at the pin; a case-insensitive search of pinned Mathlib and Tau Ceti for relative Euler classes and framing classes | `normalSpaceFiberBundle` is a `def` in `Geometry/Manifold/SmoothEmbedding/NormalSpace/VectorBundle/Basic.lean`; the search returns 0 files | true as written; wording identical before and after the wrap | none |
| Docstring §2.4 agrees with README 2.4 | README 2.4, torsor and obstruction statements | README: framings a torsor under `[S, Circle] = H¹(S; ℤ)`, relative case `H¹(S, ∂S; ℤ)`, extension iff the relative Euler class vanishes; docstring names the same two results | consistent | none |

The rows for untouched statements stand as in the previous review, of `7d763ee`.

- Source locators checked against the text: 0 (the change adds and alters no locator; the seeded sample does not fall in the changed passage, a docstring clause on library carriers).
- Library declarations opened at the pin: `TauCeti.SmoothEmbedding.normalSpaceFiberBundle` (Geometry/Manifold/SmoothEmbedding/NormalSpace/VectorBundle/Basic.lean).
- Cross-roadmap citations in the changed passage: none.
- Automatic checks: every check passes; the dependency check prints `depcheck: 33 roadmaps, 155 edges, 0 problem(s)`, with no UPWARD or CYCLE line; the pull request changes nothing outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else. The change touches no declaration, so the elaborated signatures are those of the previous review; no `set_option`, no `lemma`.
- Pull request text read against this head: no sentence contradicted and no unstated change (the change is a line break in a docstring).
- Overlap check: read KnottedSurfaceMovies, FourDimensionalTorusSurgery, SkeinLasagnaModules (open), GeometricTopology, KhovanovHomology, CerfTheory (main); closed representability is owned by CharacteristicClasses C2.4a and cited; nothing else shared. The change adds, removes and reorders no layer; no open pull request changes this roadmap or drops an id it cites.
- Source independence: changed passages only: 1 passage (the rewrapped docstring clause, wording unchanged) compared with 0 sources, since it rests on library declarations and no source text; largest share Hirsch 1976, 9 of 13 locators; Hirsch's text and contents not readable, so wording and arrangement were not tested against it; the arrangement is unchanged.
- Research link: the README's targets are prerequisites of the SkeinLasagnaModules, FourDimensionalTorusSurgery and KnottedSurfaceMovies roadmaps; it cites Massey 1969 (Whitney's conjecture on normal Euler numbers) and Gompf–Stipsicz 1999, Proposition 1.2.3. Rests on the README and the Gompf–Stipsicz preview.

## Not verifiable

- Rolfsen, *Knots and Links*, Chapter 5, §D (the locator of 3.3): no entry in the roadmap's source manifest and no legal copy found by the earlier reviews; not checked against the text.
- Hirsch, *Differential Topology* (1976), all nine locators: recorded as paywalled and cited by locator alone.
- Massey, *Proof of a conjecture of Whitney*, §2, Theorem: as in the earlier reviews, only the value `±2` was confirmed, through a restatement.

## Source issues

- none

## For the human reviewers

- Not tested: Hirsch 1976 carries 9 of the README's 13 source locators (README References) and could not be read, nor its contents page; wording and arrangement were not compared with it.

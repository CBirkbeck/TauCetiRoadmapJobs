# Review of DGAInfinity (pull request #7019 at 2d49d2d)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `9d49247`, with the pull request's title and description read against this head. The folder is unchanged; the previous review had no findings, no small corrections and no format notes, so there is nothing to carry. The title, the count of fifteen roadmaps, the DGAInfinity row, the checks paragraph and the shared-folder line all agree with the head. Accepted, with no findings, no small corrections and no format notes; nothing is left for a human to decide.

## Previous findings

The previous report (at `9d49247`, accepted) had no findings, no small corrections and no format notes; there is nothing to account for.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.6, compact objects closed under shifts, cones and retracts (the one section the pull request changes, by its *Needs:* line, and the one the description's row cites) | `X = 0`; empty family; `D(k)`, `X = k`, family `(k)_{n ∈ ℕ}`; retract `X` of compact `Y` | `0 → 0`; `0 → Hom(X, 0) = 0`; `⨁ₙ H⁰(k) → H⁰(⨁ₙ k)`, both `⨁_ℕ k`; retract of a bijection is a bijection | holds | none |
| §5.6 *Needs:* line and its contract entry against the pinned Mathlib (what the description's row says was "opened at the pin") | the names the pull request adds | `instance : AB4 AddCommGrpCat` in `Mathlib/Algebra/Category/Grp/AB.lean`; `(preadditiveYoneda.obj B).IsHomological` in `Mathlib/CategoryTheory/Triangulated/Yoneda.lean`; the five lemma in `Mathlib/Algebra/FiveLemma.lean`; `IsStableUnderRetracts` in `Mathlib/CategoryTheory/ObjectProperty/Retract.lean` | all present as cited | none |

The rows of the previous review for untouched statements stand as in the previous review, of `9d49247`.

No section changed since `9d49247`, so no changed section cites another roadmap and the table of supplier citations has no row.

- Change since `9d49247`: 0 lines in the folder (the two commits since then touch PCurvature only). Against the merge base: 15 lines of the README (12 insertions, 3 deletions), all in the *Needs:* line of §5.6 and the Mathlib contract entry for it; no layer, heading or Lean declaration removed, added or retitled.
- Library declarations opened at the pin: 4 files, 4 names (above).
- `Suggested.lean` elaborated with `lake env lean`: three `sorry` warnings, nothing else. The pull request does not change it.
- Dependency check: `depcheck: 51 roadmaps, 182 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against cb366628780b (CYCLE, UNRESOLVED and HELD block)`. Every automatic check passed.
- Seeded sample: none of the 15 targets lies in a passage changed since `9d49247` (there is none). Source locators checked against the text: 0.
- Pull request text, read against this head: the title counts fifteen roadmaps, the table has fifteen rows (fourteen from their last reviews, as the opening sentence says, and PolynomialsOverFiniteFields, which its row sets apart) and the pull request changes fifteen READMEs and three `Suggested.lean` files, of GraphDirectedSystemsAndSchiefsTheorem, PCurvature and PolynomialsOverFiniteFields, as the checks paragraph says; the DGAInfinity row (three Mathlib facts added to the *Needs:* line of §5.6, named in the contract entry for §5.6 as well) is exactly the diff against the base; "Nothing here changes what a target states" holds for this folder; it revises a roadmap on main and says so ("merged roadmaps"); no section, headline or declaration of this folder is removed or renumbered and no supplier roadmap is added or dropped; no change outside the pull request's own folders. `umbrellas/GRH-targets.md` lists §5.6 with a fingerprint and is unchanged by the pull request, as the last sentence of the checks paragraph implies.
- Other open pull requests changing this roadmap: #6850 only; the overlap computation reports that its head and this head merge cleanly, as the description's shared-folder line ("in no fixed order") allows.
- Overlap check: read LocalizationOfDGCategories (open), DGAndStableInfinityCategories (open), HochschildHomologyAndHKR (main), ZigzagPreprojective (main), StablePeriodicCurved (main); the folder is unchanged since the previous review and the pull request adds no statement; nothing shared.

Source independence: changed passages only; none changed since `9d49247`, 0 passages compared; largest share KellerIntro2001; arrangement not compared, as no layer is added, removed or reordered.

Research link: from the README's overview and References: Kadeishvili's minimal models, the `A∞` Whitehead theorem and unit strictification (Keller 2001, 2006), Keller's derived Morita theory (1994), relative Koszul duality; §5.6 is the thickness of compact objects (Neeman 1992) that TensorTriangularGeometryDictionary §5.1 uses.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as in the previous review: Keller, Ann. Sci. Éc. Norm. Supér. 27 (1994); Keller, Homology Homotopy Appl. 3 (2001); Toën, Invent. Math. 167 (2007); venues as the README gives them, not reverified this round.

## Not verifiable

- Neeman 1992, Def 0.2, p. 548, the locator of §5.6, untouched by the pull request: not reopened in this round.
- The description's sentence that one generated line of `umbrellas/GRH-targets.md` will change at the next synchronisation: the regeneration was not run.
- The description's rows for the fourteen other roadmaps were read only for their count and for the files they name; each is checked by that folder's own review.

Automatic checks set aside as false positives: the citation lookup reports the fully qualified name of the grading predicate of §0.1 (README line 235) as declared nowhere; `Suggested.lean` declares it as `InternalGrading.IsHomogeneous` inside the namespace `TauCetiRoadmap.DGAInfinity`.

## Source issues

- none

## For the human reviewers

- none

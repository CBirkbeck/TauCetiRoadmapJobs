# Review of AbelianSchemesAndArithmeticModuli (pull request #3463 at 9421bbc)

**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `997969b`, all in §A1.2 of the README. The rewrite repairs both remarks of the previous review: the four declarations are named instead of a line number, the link has no line anchor, the text says that the file is later than the pinned Tau Ceti, and the requirement is now worded as a lasting rule. Accepted with no finding and no small correction; two format notes, neither blocking; nothing is left for a human to decide.

## N01 — The clause locating the file relative to the pin goes out of date when the pin advances

"(on Tau Ceti's main branch, later than the revision pinned here)" (§A1.2, line 335) is true today: the pinned Tau Ceti `2fd255d` has no `TauCeti/AlgebraicGeometry/AbelianScheme/` directory, and the four declarations are on Tau Ceti's main branch. It stops being true at the next pin bump, and the list of four names stops describing declarations that carry the hypothesis once the rule is applied. The rule in the preceding sentence already stands on its own; the clause and the list would read as an example ("for instance the base-change declarations … of that file") if a wording that survives both events is wanted.

## N02 — "(2) is the canonical commutativity instance" while the Lean file states (2) as a theorem

`TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/Suggested.lean` line 103 declares `AbelianScheme.isCommMonObj` as a `theorem`, which is the right form there, but instance resolution does not find a theorem. "(2) is registered as the canonical commutativity instance" (line 331) would say what the library must do.

## Previous findings

The previous report had no finding (no R-numbered remark). Its two non-blocking remarks:

- C01 — repaired: "In `TauCeti/AlgebraicGeometry/AbelianScheme/BaseChange.lean` (on Tau Ceti's main branch, later than the revision pinned here), this requirement applies in particular to `isCommMonObj_baseChange`, `commGrpMk_baseChange_toOver`, `endBaseChange` and `endBaseChange_apply_asHom_hom_hom_hom`"; the link has no line anchor.
- N01 — repaired: "statements about an abelian scheme `A`, including base change of `A` and of its endomorphism ring, derive commutativity from this instance rather than take `[IsCommMonObj A.toOver]` as an explicit hypothesis". A residue is this report's N01.

## Verified sound

| Statement | Instances tried | Values on the two sides | Result | Change |
|---|---|---|---|---|
| §A1.2(2) as the commutativity instance: `IsCommMonObj A.toOver` for every abelian scheme `A/S` (the statement the changed text cites) | `S = Spec K` with `A` an elliptic curve; relative dimension 0 (`A = S`); `S = ∅`; non-examples constant `S₃`, `GL₂` | Field: pinned `AbelianVariety.isCommMonObj` gives commutative. `A = S`, `S = ∅`: `μ` is the unique map, commutative. `S₃`: fibres disconnected, excluded; `GL₂`: not proper, excluded | True on every admitted case; both excluded groups are non-commutative | none |
| "this requirement applies in particular to" the four named declarations | Each name looked up in the file on Tau Ceti's main branch | Lines 64, 71, 81, 88 each carry `[IsCommMonObj A.toOver]`; all in `TauCeti.AlgebraicGeometry.AbelianScheme`; the file's fifth declaration (line 99) does not carry it | The list is exact: four of four, none omitted | none |
| Deriving the hypothesis from the instance changes no statement | `isCommMonObj_baseChange`: `IsCommMonObj (A.baseChange f).toOver` | Derived twice (pullback of the instance; the instance for `A.baseChange f`): equal by proof irrelevance, `IsCommMonObj` being a `Prop` | No diamond | none |
| The roadmap's `AbelianScheme` versus the library's | Field by field | Both: `toOver`, `grpObj`, `isProper`, `smooth`, `geometricallyConnected`; neither carries commutativity | Same object, so (2) applies to the library's carrier | none |

The rows for every other statement stand as in the previous review, of `997969b`: the diff changes no statement and no Lean declaration.

- Source locators checked against the text: 0. The changed passage has no locator, and none of the thirteen seeded-sample targets lies in it or cites it.
- Library declarations opened: 4 on Tau Ceti's main branch (`TauCeti/AlgebraicGeometry/AbelianScheme/BaseChange.lean` lines 64, 71, 81, 88) and the structure (`Basic.lean` line 72); the directory is absent at the pin `2fd255d`, as the text now says.
- Record: 7 layers at the merge base, 7 at the head; no heading, item or Lean declaration removed, added or restated; no file changed outside the folder.
- Cross-roadmap: the only other mention of that file is NeronModelsAndSemistableAbelianVarieties on main (README line 4145), which cites it and plans no such rule; no overlap with an open pull request is listed for this roadmap.
- Dependency check output: `depcheck: 35 roadmaps, 265 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration of `Suggested.lean`: exit 0, 21 `declaration uses sorry` warnings and nothing else. The file is unchanged since the previous review, so the signature comparison and the one-tactic probe were not repeated.
- Pull request text: the title and the three paragraphs of the description agree with the head (README only; names instead of a line anchor; the file is later than the pin; no target or Lean declaration added).
- Automatic checks: one form check hit, set aside below; all others passed.

Overlap check: read JacobianChallengePartII, FiniteFlatGroupsAndIntegralPadicHodgeTheory, NeronModelsAndSemistableAbelianVarieties (main) and PELModuli (open); nothing shared by the changed passage: automatic commutativity of abelian schemes over an arbitrary base is owned here (§A1.2).

Source independence: changed passages only; 1 passage compared with 0 sources (it cites none), none shared; no layer added, removed or reordered, so shares and arrangement were not reassessed.

Research link: The roadmap builds the general theory of abelian schemes (rigidity, duality, deformation theory, endomorphisms) as in Faltings–Chai, *Degeneration of Abelian Varieties*, and Katz, *Serre–Tate local moduli*, the foundations used for arithmetic moduli of abelian varieties; this rests on the README's statement of purpose and references.

## Not verifiable

- Nothing in the changed passage. The source-access limits recorded by the earlier reviews of this folder (Faltings–Chai, Bosch–Lütkebohmert–Raynaud, Messing, Berthelot–Breen–Messing, Chai–Conrad–Oort) concern untouched text.

Automatic checks set aside as false positives: the rule that a backticked name of the roadmap's own must be declared in the Lean file flagged `isCommMonObj_baseChange`; the sentence presents it, with its namespace, as a declaration of Tau Ceti's main branch after the pin, not as one of this roadmap's, and the scanner cannot resolve it because it looks only at the pinned library.

## Source issues

- none

## For the human reviewers

- none

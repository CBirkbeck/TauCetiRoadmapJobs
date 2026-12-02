# Review of AbelianSchemesAndArithmeticModuli (pull request #3463 at 997969b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `418e313`. The change adds to §A1.2 the requirement that automatic commutativity (2) be registered as an instance and that the explicit commutativity hypotheses of Tau Ceti's base-change file for abelian schemes be removed; the requirement is mathematically sound and consistent with the rest of the section, the Lean file is unchanged and elaborates, and the title and description match the diff. Accepted, with one small correction (the cited file is not in the pinned Tau Ceti and is linked by a line number on a moving branch) and one format note, neither blocking; nothing is left for a human to decide.

## Previous findings

- none: the previous review of this folder recorded no finding.

## C01 — The file whose hypotheses are to be removed does not exist at the pinned Tau Ceti, and the link points at a line of a moving branch

A reader who follows the roadmap's own pin to find "the explicit `[IsCommMonObj A.toOver]` hypotheses" (§A1.2, lines 331–334) finds nothing: at the pinned Tau Ceti commit `2fd255d` there is no `TauCeti/AlgebraicGeometry/AbelianScheme/` directory at all, which is why `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/Suggested.lean` declares its own `AbelianScheme` structure (line 73). The file exists on Tau Ceti's main branch (read at `263327e`; added in `ddda3a3`), where the structure has the same five fields as the roadmap's and four declarations carry the hypothesis, at lines 64, 71, 81 and 88. The link `…/blob/main/…/BaseChange.lean#L64` will point at something else as soon as that file is edited, in particular once this very cleanup is done.

The smallest change: name the four declarations instead of the line (`isCommMonObj_baseChange`, `commGrpMk_baseChange_toOver`, `endBaseChange`, `endBaseChange_apply_asHom_hom_hom_hom` in `TauCeti.AlgebraicGeometry.AbelianScheme`), drop the `#L64` anchor or link a commit, and say in a clause that the file is in Tau Ceti after the roadmap's pin.

## N01 — The added sentences read as a one-off task and go stale when it is done

"As part of implementing it, remove the explicit … hypotheses … and use the derived instance throughout that file" (§A1.2, lines 331–334) describes a state of the library that ceases to exist once the cleanup lands. A timeless wording would be, for example: "(2) is the commutativity instance for abelian schemes; no statement about an abelian scheme `A`, in particular base change of `A` and of its endomorphism ring, takes commutativity of `A` as a hypothesis."

## Verified sound

| Statement | Instances tried | Values on the two sides | Result | Change |
|---|---|---|---|---|
| §A1.2(2) as an instance: `IsCommMonObj A.toOver` for every abelian scheme `A/S` (the statement the changed text cites) | `S = Spec K`, `A` an elliptic curve; relative dimension 0 (`A = S`); `S = ∅`; non-examples: constant `S₃` over `S`, `GL₂` | Field: pinned `AbelianVariety.isCommMonObj` gives commutative. Dim 0, empty base: `μ` unique, commutative. `S₃`: proper smooth, fibres disconnected, excluded; `GL₂`: not proper, excluded | True in all admitted cases; both excluded groups are non-commutative, so properness and connected fibres are used | none |
| "Remove the explicit hypotheses and use the derived instance throughout that file" | The four declarations of Tau Ceti main's `AbelianScheme/BaseChange.lean` (lines 64, 71, 81, 88) | Each uses the hypothesis only to form `CommGrp.mk A.toOver` or `IsCommMonObj` of the pullback; `IsCommMonObj` is a `Prop`, so `commGrpMk_baseChange_toOver` stays `rfl` | Removal is sound once (2) is an instance; two derivations of commutativity for `A.baseChange f` agree by proof irrelevance | C01 on the citation |
| Instance shape `(A : AbelianScheme S) : IsCommMonObj A.toOver` | Pinned precedents | `AbelianVariety.isCommMonObj` (`TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean:144`), `FiniteFlatCommGroupScheme.isCommMonObj` (`TauCeti/AlgebraicGeometry/GroupScheme/FiniteFlat.lean:89`) have the same shape | Consistent with library practice | none |
| `AbelianScheme` in the roadmap versus Tau Ceti main | Field by field | Both: `toOver`, `grpObj`, `isProper`, `smooth`, `geometricallyConnected`; neither has commutativity as data | Same object, so (2) applies verbatim to the library's carrier | none |

- Source locators checked against the text: 0; the changed passage has no locator and none of the seeded-sample targets lies in or is affected by it.
- Library declarations opened: 2 at the pin (above); 4 declarations and the structure on Tau Ceti main at `263327e` (`TauCeti/AlgebraicGeometry/AbelianScheme/BaseChange.lean` lines 64–94, `Basic.lean` line 72); the directory is absent at the pin `2fd255d`.
- Record: 7 layers at the merge base, 7 at the head; no heading, item or Lean declaration removed, added or restated; no file changed outside the folder.
- Cross-roadmap: the only other mention of that file is NeronModelsAndSemistableAbelianVarieties on main (README line 4145), which cites it and does not plan this cleanup; no second owner.
- Automatic checks: all passed. Dependency check output: `depcheck: 35 roadmaps, 265 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration of `Suggested.lean`: exit 0, 21 `declaration uses sorry` warnings and nothing else. The file is unchanged, so signatures and the one-tactic probe stand as in the earlier review.
- Pull request text: title and description agree with the diff (README only, no target or declaration added).

Overlap check: read JacobianChallengePartII, FiniteFlatGroupsAndIntegralPadicHodgeTheory, NeronModelsAndSemistableAbelianVarieties (main) and PELModuli (open); nothing shared by the changed passage: automatic commutativity of abelian schemes over an arbitrary base is owned here (§A1.2), and no other roadmap plans the base-change cleanup.

Source independence: changed passages only; 1 passage compared with 0 sources (it cites none), none shared; no layer added, removed or reordered, so shares and arrangement were not reassessed.

Research link: The roadmap builds the general theory of abelian schemes (rigidity, duality, deformation theory, endomorphisms) as in Faltings–Chai, *Degeneration of Abelian Varieties*, and Katz, *Serre–Tate local moduli*, the foundations used for arithmetic moduli of abelian varieties; this rests on the README's statement of purpose and references.

## Not verifiable

- Nothing in the changed passage. The source-access limits recorded by the earlier review of this folder (Faltings–Chai, Bosch–Lütkebohmert–Raynaud, Messing, Berthelot–Breen–Messing, Chai–Conrad–Oort) concern untouched text.

## Source issues

- none

## For the human reviewers

- none

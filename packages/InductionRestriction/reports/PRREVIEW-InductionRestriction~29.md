# Review of InductionRestriction (pull request #6911 at b2ca7d3)
Folder: `TauCetiRoadmap/RepresentationTheory/InductionRestriction/`
**Verdict:** accepted

**Summary.** An incremental re-review at an unchanged head: the folder has 0 changed lines since the previous review of `b2ca7d3`, and this round read the pull request's title and description, as they stand now, against the head. Every sentence of the description that can be checked holds at this head, including the merge order it now states for the two overlapping revisions; there is no finding. Accepted with one small correction, carried from the previous review and concerning untouched text, and no format notes. Nothing is left for a human to decide beyond final approval.

## C01 — Untouched text: README §5.2 gives six existing declarations the wrong namespace

A reader who searches the library for the names as written finds nothing. In `TauCetiRoadmap/RepresentationTheory/InductionRestriction/README.md`, lines 838–862, 918 and 1673–1686, `conjSubrep`, `conjSubrepOrderIso`, `isAtom_conjSubrep_iff`, `exists_isAtom_forall_nonempty_linearEquiv_conjSubrep`, `isotypicComponents_eq_range` and `isSemisimpleRepresentation_comp_subtype` carry the prefix `TauCeti.Representation`, whereas at the pin they are declared in `namespace Representation` (for instance `conjSubrep` in `TauCeti/RepresentationTheory/Induction/Clifford/Basic.lean`). Dropping the extra `TauCeti.` makes the pointers resolve. These lines are unchanged from main; the description says the correction is left to a separate pull request, which is an acceptable place for it, and nothing here blocks.

## Previous findings

- The previous report (of `b2ca7d3`) had no finding. Its small correction C01 (no stated merge order against #6769 and #3027) is repaired in the description: "land #6911 first. Then #6769 and #3027 should rebase on the main containing this revision". Its C02 is not repaired and is C01 above.

## Verified sound

The diff since `b2ca7d3` changes no statement; the rows below are for statements of §0.2 that the description cites.

| Statement | Instances tried | Values computed on both sides | Result | Change |
|---|---|---|---|---|
| §0.2: restriction along `1 → C₂` is not full (description: "trivial/sign example") | Field of characteristic ≠ 2; then characteristic 2 | Before: `a = −a` forces `a = 0`, Hom dimension 0; after: dimension 1. In characteristic 2 sign = trivial, so the README's hypothesis is needed | Holds as stated | None |
| §0.2: nonsplit extension in characteristic 2 (description: "characteristic-two nonsplit extension") | `ρ(s) = I + N` on `𝔽₂²` | `(I+N)² = I + 2N + N² = I`; lines `e₁, e₂, e₁+e₂`: `ρ(s)e₂ = e₁+e₂`, `ρ(s)(e₁+e₂) = e₂`, so 0 invariant complements; after restriction 2 complements | Holds as stated | None |
| §0.2: tensorator is the identity on pure tensors (description: "consumes Tau Ceti's monoidal restriction") | Sign ⊗ sign of C₂ pulled back along `S₃ → C₂`, a transposition | `(−1)(−1) = 1` on `f*X ⊗ f*Y`; `1` on `f*(X ⊗ Y)` | Agree | None |

The rows of the previous review for the untouched statements stand as in the previous review, of `b2ca7d3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2 (unchanged since `b2ca7d3`) | no other roadmap; Mathlib and Tau Ceti only | yes | yes | no section changed in this round |

- Description against the head, 14 claims checked: one heading added (§0.2, line 176, after Layer 0's Examples and Dependencies at lines 164 and 171); 94 insertions and 0 deletions in the folder against the merge base `a47988c`; 0 Lean declarations changed; no file changed outside the folder; no `metadata.toml` in the folder and `core = true` in the parent's; EGNO reference at line 1733 with Examples 2.3.4 (p. 26) and 2.5.1 (p. 32); ring extension and symmetry named as targets at lines 188–190; the two examples at the end of §0.2; four sections without a needs line, at lines 394, 498, 543 and 594, all in text unchanged from main, as the description says.
- Merge-order paragraph: #6769 and #3027 do change this README and conflict with this head; #6847 merges cleanly; this head merges cleanly into main (`18fd259`), where the folder is unchanged since the merge base. The issue the description closes exists and is open.
- Library declarations opened at the pin, 9: `Action.resMonoidal` and `Action.res_μ_hom` (`TauCeti/CategoryTheory/Action/Monoidal.lean`), `MonoidHom.actionRes_comp` (`TauCeti/CategoryTheory/Action/Restriction.lean`), `MonoidHom.resFunctor_comp`, `Rep.isIntertwiningMap_tensor_res` (`TauCeti/RepresentationTheory/Rep/ChangeOfGroup.lean`), `CategoryTheory.Functor.mapExactPairing`, `mapRightDualIso` (`TauCeti/CategoryTheory/Monoidal/Rigid/Functor.lean`), `Representation.conjSubrep`, `Representation.conjSubrep_one` (`TauCeti/RepresentationTheory/Induction/Clifford/Basic.lean`).
- Automatic checks: all passed at this head, including the targeted build, the dependency check, the section check and the supplier-gap check; none set aside.
- Dependency check, run again: `depcheck: 70 roadmaps, 254 edges, 0 problem(s)`. Section check, run again: `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`, run again: exit 0, 13 `sorry` warnings, no other message.
- Fingerprints: no unit of the folder changes fingerprint, so there is no record to read.
- Filed text: none found.

Overlap check: as in the previous review, read FiniteGroupInvariants (#6060, #3027), CharacterTheory (#6792, #6841), PolynomialGaloisGroupsPartIII (#5447), ModularCharactersAndBlocksPartII, ModularInduction and ArtinRepresentations; nothing shared. The concurrent revisions #6769 and #3027 of this README now have a stated order in the description.

Source independence: changed passages only; the folder has no changed passage since `b2ca7d3`, so 0 passages were compared in this round; the previous review compared 7 passages of §0.2 with 1 source (EGNO, 2 of the 2 added locators), none shared. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: The added tensor restriction and forgetful comparisons are the representation-category examples of Etingof–Gelaki–Nikshych–Ostrik (2015), Examples 2.3.4 and 2.5.1. They connect the roadmap's representation functors to tensor categories and representation-ring operations. This rests on the added reference and the pinned representation-ring use of monoidal action restriction.

Scope: mainstream mathematics — finite-group representation theory; the added section is stated in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories (American Mathematical Society, 2015; publisher read from the copy's own footer). Serre (Springer GTM 42, 1977), Isaacs (Academic Press 1976), Curtis–Reiner (Wiley 1981) as the README gives them, not opened this round.

## Filed text

Filed text: none found.

## Not verifiable

- The description's sentence that the author's own runs of the section reader and of the fingerprint algorithm reported 0 new errors and 0 changed fingerprints describes runs that cannot be repeated here; the checks run for this review agree with both numbers.
- The seeded sample outside §0.2 lies in text unchanged since the previous review and was not read again against its sources.

## Source issues

- none

## For the human reviewers

- none

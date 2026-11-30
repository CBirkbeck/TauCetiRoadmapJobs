# Review of AdelicUnitaryGroupsAndAlgebraicModularForms (pull request #3298 at 2ff7e36)
Folder: `TauCetiRoadmap/ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `1baa1ad`, all in the last definition of 7.1: the group algebra `ℂ[G_f]` now acts on the forms of parameter `l` of all levels, and only the elements of the level algebra for `K` act on `𝒜(V, l, K)`. The new text was recomputed and is correct (the sentence it replaces was false), and the statements that use it (7.7 (b), 7.10 (b), 7.13, 8.5 (c), 8.8) agree with it; the folder is accepted with no finding. There is one small correction (the docstring of `Suggested.lean` still has the old wording) and one format note, neither blocking. The stated merge order after the tooling pull request is left to the human reviewers.

## C01 — The docstring of `Suggested.lean` still lets the group algebra act on `𝒜(V, l, K)`

In the module docstring's bullet on 7.13 (line 38), the headline is said to need "the spaces `𝒜(V, l, K)` … the action of the group algebra of the finite adelic group on them". As 7.1 now says, `ℂ[G_f]` does not act on `𝒜(V, l, K)`: right translation by `g` carries level `K` to level `gKg⁻¹`. In `S₃` with `K = ⟨s⟩`, `g = (123)`, the translate of `1_K` is `1_{{g⁻¹, sg⁻¹}}`, and `g⁻¹s = sg` is not in that set, so it is not right `K`-invariant. An implementer reading the docstring alone would look for an action that does not exist. It would be right as: "the action of the group algebra of the finite adelic group on the forms of all levels, with its level algebra for `K` (7.1)".

## N01 — "Level `gKg⁻¹`" in 7.1 and 8.5 (c) is a level in the sense of 5.1, not of 3.1

In the changed definition of 7.1 (line 1420) and in 8.5 (c) (line 2139), `gKg⁻¹` need not lie in `K₀`, so it is not a level as 3.1 and the table of terms define the word; 5.1 uses "a level of `F`" for any open subgroup of `G_f`. "Forms right invariant under `gKg⁻¹` (5.1)" would remove the double use.

## Previous findings

- The previous review, of `1baa1ad`, had no finding (R) and no small correction.
- N01 (format note, "level `gKg⁻¹`" in 8.5 (c)) — not repaired: 8.5 (c) is unchanged ("`𝒜(V, e_l, gKg⁻¹)` being the forms of level `gKg⁻¹` (5.1)"), and the changed 7.1 uses the same wording; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| 7.1 (changed): `ℂ[G_f]` acts on `𝒜(V, e_l)`, not on `𝒜(V, l, K)` | `S₃`, `K = ⟨s⟩`, `g = (123)`, `F = 1_K` | `F(·g) = 1_{{g⁻¹, sg⁻¹}}`; `g⁻¹s = sg`, outside the set: not `K`-invariant, but invariant under an open subgroup | holds; the replaced sentence was false | C01 (docstring) |
| 7.1 (changed): translation by `g` maps level `K` to level `gKg⁻¹` | same | `g⁻¹·gsg⁻¹ = sg⁻¹`, in the set. Wrong variant `g⁻¹Kg`: `g⁻¹·g⁻¹sg = s`, not in the set | holds | N01 |
| 7.1 (changed): `𝒜(V, l, K)` is the `K`-fixed vectors of `𝒜(V, e_l)` | definition of 5.1 | `F(·k) = F` for all `k ∈ K` iff `K` is a level of `F`; boundedness, `Γ_V`-invariance, `R(e_l)F = F` commute with `G_f` | holds | none |
| 7.1 (changed): level algebra elements act on `𝒜(V, l, K)`; `𝔄(K)` is among them | `S₃`, `K = ⟨s⟩`, `a = g + g⁻¹`, `F = 1_K` | `aF = 1_{Kg⁻¹} + 1_{Kg} = 1_{S₃∖K}`, right `K`-invariant; `a ⋆ 1_K = 1_{gK} + 1_{g⁻¹K} = 1_{S₃∖K}`, left `K`-invariant, so `a ∈ 𝔄(K)` (8.4 (a)); inclusion is the definition (intersection) | holds | none |
| 8.8 (cites the changed text): `a` with right translation preserving `𝒜(V, l, K)` | hypothesis against the new 7.1 | "preserves `𝒜(V, l, K)`" is membership in the level algebra of `𝒜(V, e_l)` for `K`; "for instance `a ∈ 𝔄(K)`" is the stated inclusion | agrees | none |
| 7.7 (b), 7.10 (b), 7.13 (cite the changed text) | "`T` an endomorphism … acting as `a`" | conditional on `T`, so no action of all of `ℂ[G_f]` is asserted; 7.13 takes `a ∈ 𝔄(K)`, which acts | agrees | none |

The rows for the untouched statements stand as in the previous review, of `1baa1ad`.

- Source locators: none in the changed passage (7.1 is definitions and conventions; its pointer to the formal proof's files is unchanged); no target of the seeded sample falls in it; the README flags no locator as unverified.
- Cross-roadmap citations in the changed passage: none. Internal: 5.1 (`𝒜(V, e)` with the action of `G_f`, levels of a form as open subgroups of `G_f`), 3.1, 8.4 (a), 8.5 (c), 8.8, all read.
- Citations of 7.1 from the sibling roadmaps: SecondMomentsOfPoincareSeries (the universal level algebra), unaffected.
- Library declarations opened at the pins: none (no Lean statement changed; `Suggested.lean` has no declaration, so no `#check` comparison and no one-tactic probe).
- Automatic checks: rerun at this head; all pass but the one set aside below. Dependency check: `depcheck: 42 roadmaps, 353 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; one `import Mathlib`, no `set_option`.
- Record check: no heading added, removed or renamed since `1baa1ad`; against the merge base, 7 layers kept with their ids, Layer 8 new, 0 headings removed.
- Overlap check: read HermitianFormsAndLattices, ThetaLiftsForDefiniteUnitaryGroups, ThetaKernelsForUnitaryDualPairs, RowTowerAndRallisIdentities, AdelicAlgebraicGroups (open revisions; none drops an id cited here), and DeterminantsOfThetaLiftChains, SiegelWeilAndRallisFormulasOnUnitaryGroups, WeilRepresentationsOnBanachSpacesOfData (main), as in the previous review; the third list is empty; the change touches no shared object. Shared objects, unchanged: the unitary group scheme `U(J)`, owner HermitianFormsAndLattices §0.1, cited by 8.2; the comparison of the level algebras `𝔄(K)` with Hecke algebras, owner this roadmap (8.4).

Source independence: changed passages only; 1 passage compared (the last definition of 7.1), the roadmap's own wording with no source locator, so with 0 sources and none shared; largest share `[ShortProof]`, as in the previous review; the arrangement was not compared again (no layer added, removed or reordered since `1baa1ad`).

Research link: Layer 8 states the route's objects in the standard theory named on the README's Origin lines and references: cusp forms with a discrete series at infinity (Harish-Chandra 1966; Borel 2007), algebraic modular forms (Gross 1999), and the trace comparison for unitary inner forms (Labesse 2011; Harris–Labesse 2004; Arthur–Clozel 1989) that 7.13 adapts. Rests on the README.

## Not verifiable

- The description's sentences on the umbrella counts and on `exclude_layers` rest on another pull request, which this review did not read.
- The description as quoted to this review is cut in its paragraph on the suppliers of OneSidedPrimeSumBoundsAndAdmissibleData; what follows the cut was not read. Its paragraph on this roadmap was read against this head and stands; the change of 7.1 alters nothing it describes.

Automatic checks set aside as false positives: a rerun of the checks for this folder alone lists the 25 changed files of the 21 other roadmap folders of the family as changes outside the folder; they are the pull request's own folders, each with its own review, and nothing outside the 22 folders changes.

## Source issues

- none

## For the human reviewers

- The description gives the merge order "#3225 → this pull request" (the umbrella key `exclude_layers`). This review did not read #3225; whether that order is kept is for whoever merges.

# Review of AdelicUnitaryGroupsAndAlgebraicModularForms (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 3 lines changed since `2ff7e36`, all in the module docstring of `Suggested.lean`, together with a check of the pull request's title and description against this head. The docstring's bullet on 7.13 now agrees with 7.1 (the group algebra acts on the forms of all levels, `𝔄(K)` on `𝒜(V, l, K)`), which repairs the previous small correction; the title and the description, as far as they were quoted to this review, agree with the head. The folder is accepted with no finding and no small correction; one format note is carried over, not blocking. The stated merge order after the tooling pull request is left to the human reviewers.

## N01 — "Level `gKg⁻¹`" in 7.1 and 8.5 (c) is a level in the sense of 5.1, not of 3.1

In the last definition of 7.1 (line 1420) and in 8.5 (c), `gKg⁻¹` need not lie in `K₀`, so it is not a level as 3.1 and the table of terms define the word; 5.1 uses "a level of `F`" for any open subgroup of `G_f`. "Forms right invariant under `gKg⁻¹` (5.1)" would remove the double use.

## Previous findings

- The previous review, of `2ff7e36`, had no finding (R).
- C01 (small correction, the docstring let the group algebra act on `𝒜(V, l, K)`) — repaired: "the action of the group algebra of the finite adelic group on the forms of all levels, with the universal level algebra `𝔄(K)` acting on `𝒜(V, l, K)`".
- N01 (format note, "level `gKg⁻¹`") — not repaired: 7.1 and 8.5 (c) are unchanged; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| Docstring bullet on 7.13 (changed), against 7.1: `ℂ[G_f]` acts on forms of all levels, not on level `K` | `S₃`, `K = ⟨s⟩`, `g = (123)`, `F = 1_K` | `F(·g) = 1_{{g⁻¹, sg⁻¹}}`; `g⁻¹s = sg`, outside the set: not right `K`-invariant; invariant under `gKg⁻¹` (`g⁻¹·gsg⁻¹ = sg⁻¹`) | docstring agrees with 7.1 | none |
| Same bullet: `𝔄(K)` acts on `𝒜(V, l, K)` | `S₃`, `K = ⟨s⟩`, `a = g + g⁻¹` | `a·1_K = 1_{Kg⁻¹} + 1_{Kg} = 1_{S₃∖K}`, right `K`-invariant; `a ⋆ 1_K = 1_{gK} + 1_{g⁻¹K} = 1_{S₃∖K}`, left `K`-invariant, so `a ∈ 𝔄(K)` | holds | none |
| 7.13 (cited by the changed bullet) | hypothesis read at line 1797 | takes `a ∈ 𝔄(K)`, which acts on `𝒜(V, l, K)` by 7.1; no action of all of `ℂ[G_f]` on level `K` is used | agrees | none |

The rows for the untouched statements stand as in the previous review, of `2ff7e36`.

- Source locators: none in the changed passage (a docstring bullet naming 5.1, 7.1, 7.13); no target of the seeded sample falls in it; the README flags no locator as unverified.
- Internal citations of the changed bullet resolved: 5.1, 7.1 (lines 1400 and 1419–1423, "universal level algebra"), 7.13 (line 1797).
- Library declarations opened at the pins: none (`Suggested.lean` has no declaration, so no `#check` comparison and no one-tactic probe).
- Title and description against the head: 22 roadmap folders carry a last layer "Comparison with the standard theory"; its sections number 122 (counted) and the paragraphs beginning "In standard terms" 243 (counted); this roadmap's Layer 8 has 8.1–8.8 with the subjects the bullet gives; "gap at least `500n³`" is 8.5's hypothesis; SmoothRepresentationsOfLocalGroups §SR.1.2 is cited in 1.4, 7.1 and 8.4 and ReductiveGroupsPartII RG2.4.4 in 8.7, both absent from the README at the merge base and both on main; §6.6 and §8.4 (a), (b), which the bullets on CompositeThetaLiftsAndShortForms and SecondMomentsOfPoincareSeries cite, exist. Against the merge base: 7 layers kept with their ids, Layer 8 new, 0 headings removed, 0 Lean declarations changed; the description says nothing else.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 42 roadmaps, 353 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; one `import Mathlib`, no `set_option`.
- Files changed outside the folder since `2ff7e36`: eight files of six sibling folders of the family and the family's `README.md`, all the pull request's own; nothing outside `TauCetiRoadmap/ShortGRH/` changes against main.
- Overlap check: read HermitianFormsAndLattices, ThetaLiftsForDefiniteUnitaryGroups, ThetaKernelsForUnitaryDualPairs, RowTowerAndRallisIdentities, AdelicAlgebraicGroups (open revisions; none drops an id cited here), and DeterminantsOfThetaLiftChains, SiegelWeilAndRallisFormulasOnUnitaryGroups, WeilRepresentationsOnBanachSpacesOfData (main), as in the previous review; the change touches no shared object. Shared objects, unchanged: the unitary group scheme `U(J)`, owner HermitianFormsAndLattices §0.1, cited by 8.2; the comparison of the level algebras `𝔄(K)` with Hecke algebras, owner this roadmap (8.4).

Source independence: changed passages only; 1 passage compared (the docstring bullet on 7.13), the roadmap's own wording with no source locator, so with 0 sources and none shared; largest share `[ShortProof]`, as in the previous review; the arrangement was not compared again (no layer added, removed or reordered since `2ff7e36`).

Research link: Layer 8 states the route's objects in the standard theory named on the README's Origin lines and references: cusp forms with a discrete series at infinity (Harish-Chandra 1966; Borel 2007), algebraic modular forms (Gross 1999), and the trace comparison for unitary inner forms (Labesse 2011; Harris–Labesse 2004; Arthur–Clozel 1989) that 7.13 adapts. Rests on the README.

## Not verifiable

- The description's sentences on the umbrella counts and on `exclude_layers` rest on another pull request, which this review did not read.
- The description as quoted to this review is cut inside its paragraph on this roadmap's suppliers, after "ReductiveGroupsPartII (RG2.4"; of "gains five suppliers, all on main" only the two new to the text were checked, and what follows the cut was not read.

## Source issues

- none

## For the human reviewers

- The description gives the merge order "#3225 → this pull request" (the umbrella key `exclude_layers`). This review did not read #3225; whether that order is kept is for whoever merges.

# Review of AdelicUnitaryGroupsAndAlgebraicModularForms (pull request #3298 at 1baa1ad)
Folder: `TauCetiRoadmap/ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 35 lines changed since `9b3fcb6`, all in 8.5: statement (c) now says how the bijection onto the forms of parameter `l` commutes with right translation by `G_f` and with the Hecke algebra, and Steps 4 and 5 of the proof route prove it. The new statement and its route were recomputed and hold; the folder is accepted with no finding. The small correction of the previous review (the description's count of suppliers) is repaired; there is no small correction and one format note. The stated merge order after the tooling pull request is left to the human reviewers.

## N01 — In 8.5 (c), "level `gKg⁻¹`" is a level in the sense of 5.1, not of 3.1

In statement (c) of 8.5 (line 2135), `gKg⁻¹` need not lie in `K₀`, so it is not a level as 3.1 defines the word (an open subgroup of `K₀`); the parenthesis "(5.1)" and the proof route's passage through `gKg⁻¹ ∩ K₀` cover this. A reader would be helped by "the forms right invariant under `gKg⁻¹` (5.1)", or by "an open subgroup, not necessarily a level in the sense of 3.1".

## Previous findings

- The previous review, of `9b3fcb6`, had no finding (R).
- C01 (small correction, the description's count of suppliers) — repaired: the description now reads "gains five suppliers, all on main. Two are new to its text … Three it named before on no *Needs:* line, and its Layer 8 now needs them".

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| 8.5 (c): right translation by `g` maps level `K` onto level `gKg⁻¹` | `G = S₃`, `K = ⟨s⟩`, `g = (123)`, `F = 1_K` | `F(·g) = 1_{{g⁻¹, sg⁻¹}}`; `g⁻¹·gsg⁻¹ = sg⁻¹`, in the set: invariant under `gKg⁻¹`. Wrong variant `g⁻¹Kg`: `g⁻¹·g⁻¹sg = s`, not in the set | holds; the conjugate is the right one | none |
| 8.5 (c): `(g∘S)(ζ_l)∘θ_V = (S(ζ_l)∘θ_V)(·g)` | `φ = S(ζ_l)`, `y ∈ G(s)` | left: `φ(θ_V(y)θ_V(g))`; right: `φ(θ_V(yg))`; equal as `θ_V` is a homomorphism. `(ab)∘S = a∘(b∘S)` and `ρ(ab) = ρ(a)ρ(b)`: both left actions | holds | none |
| 8.5 (c): `a` preserving `𝒜(V, e_l, K)` preserves maps into `𝒜_0^{K_V}` | `S₃`, `K = ⟨s⟩`, `a = g + g⁻¹`, `F = 1_K` | `K′ = K ∩ gKg⁻¹ ∩ g⁻¹Kg = 1`, a subgroup of `K`; `aF = 1_{Kg⁻¹} + 1_{Kg} = 1_{S₃∖K}`, right `K`-invariant; `(a∘S)(ζ_l)` then `K`-fixed, so `a∘S` is, `ζ_l` generating | holds | none |
| 8.5 (c): bijection at `gKg⁻¹` when `gKg⁻¹ ⊄ K₀` | `H = gKg⁻¹`, `H ∩ K₀` | `H ∩ K₀` open in `K₀`, a level (3.1), so (b), (c) apply; forms fixed by `H` ↔ maps with `S(ζ_l)` fixed by `θ_V(H)` ↔ maps into `θ_V(H)`-fixed vectors | holds | N01 |
| 8.5 (c): module structure over `ℋ(G_f, K)` | kernel of `𝔄(K) → ℋ(G_f, K)` | acts by `0` on `K`-fixed vectors of every complex representation (8.4 (a), (b)), including `Hom(π_l^{K_∞-fin}, 𝒜_0)` under composition, smooth or not; action well defined on both sides | holds | none |
| 8.5 (d), Step 5 | one summand `Π`; `Π_∞ ≇ π_l` | `Hom(π_l^{fin}, Π_∞ ⊗ Π_f^{K_V}) = Hom(π_l^{fin}, Π_∞) ⊗ Π_f^{K_V}` (`Π_f^{K_V}` finite-dimensional) `= Π_f^{K_V}` or `0` by Schur; cyclic source, so Hom commutes with the direct sum | holds | none |
| 8.4 (a), (c), cited by the changed route | `S₃`, `K = ⟨s⟩`, `a = g + g⁻¹` | `a ⋆ 1_K = 1_{gK} + 1_{g⁻¹K} = 1_{S₃∖K} = 1_{KgK}`, left `K`-invariant, so `a ∈ 𝔄(K)` | holds | none |

The rows for the untouched statements stand as in the previous review, of `9b3fcb6`.

- Source locators: none in the changed passages (8.5 is the roadmap's own formulation, with no source locator); no target of the seeded sample falls in them (8.4, cited by the changed route, is unchanged and has none either); the README flags no locator as unverified.
- Cross-roadmap citations resolved (1 in the changed passages): AutomorphicFormsOnReductiveGroups §4.2 on main (cuspidal module semisimple at a unitary central character, finite multiplicities `m_cusp`, subspaces stable under the Lie and compact actions). Internal: 5.1 (forms of level, defined for open subgroups of `G_f`), 3.1 (level), 5.4 (e), 7.1, 8.4 (a)–(c).
- Citations of 8.5 elsewhere, read against the changed statement: this README (5.1, 5.2, 5.4, 6.4, 8.8) and the sibling roadmaps (HolomorphicDiscreteSeriesOfUnitaryGroups, ThetaLiftChainsAndTheSeesawIdentity, SecondMomentsOfPoincareSeries, WeilRepresentationsOnBanachSpacesOfData: §8.5 (a)–(d)); (a), (b), (d) are unchanged in statement and (c) only gains clauses, so all stand.
- Library declarations opened at the pins: none (no Lean statement changed; `Suggested.lean` has no declaration).
- Automatic checks: rerun at this head; all pass but the one set aside below. Dependency check: `depcheck: 42 roadmaps, 353 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; the file has one `import Mathlib`, no declaration and no `set_option`, so there is no `#check` comparison and no one-tactic probe to make.
- Record check: no heading added, removed or renamed since `9b3fcb6`; against the merge base, 7 layers kept with their ids, Layer 8 new, 0 headings removed.
- Overlap check: read HermitianFormsAndLattices, ThetaLiftsForDefiniteUnitaryGroups, ThetaKernelsForUnitaryDualPairs, RowTowerAndRallisIdentities, AdelicAlgebraicGroups (open revisions; none drops an id cited here), and DeterminantsOfThetaLiftChains, SiegelWeilAndRallisFormulasOnUnitaryGroups, WeilRepresentationsOnBanachSpacesOfData (main); the third list is empty. Shared objects, unchanged: the unitary group scheme `U(J)`, owner HermitianFormsAndLattices §0.1, cited by 8.2; the comparison of the level algebras `𝔄(K)` with Hecke algebras, owner this roadmap (8.4), with the analogue for another algebra in AbelianSchemesWithThetaStructuresAndTheirCohomology §10.5, each naming the other.

Source independence: changed passages only; 2 passages compared (statement (c) and Steps 4–5 of 8.5), both the roadmap's own formulation with no source locator, so with 0 sources and none shared; largest share `[ShortProof]`, as in the previous review; the arrangement was not compared again (no layer added, removed or reordered since `9b3fcb6`).

Research link: Layer 8 states the route's objects in the standard theory named on the README's Origin lines and references: cusp forms with a discrete series at infinity (Harish-Chandra 1966; Borel 2007), algebraic modular forms (Gross 1999), and the trace comparison for unitary inner forms (Labesse 2011; Harris–Labesse 2004; Arthur–Clozel 1989) that 7.13 adapts. Rests on the README.

## Not verifiable

- The description's sentences on the umbrella counts and on `exclude_layers` rest on another pull request, which this review did not read.
- The description as quoted to this review is cut in its paragraph on the suppliers of OneSidedPrimeSumBoundsAndAdmissibleData; what follows the cut was not read. Its paragraphs on the other 21 roadmaps were read only where they name sections of this roadmap.

Automatic checks set aside as false positives: a rerun of the checks for this folder alone lists the 25 changed files of the 21 other roadmap folders of the family as changes outside the folder; they are the pull request's own folders, each with its own review, and nothing outside the 22 folders changes.

## Source issues

- none

## For the human reviewers

- The description gives the merge order "#3225 → this pull request" (the umbrella key `exclude_layers`). This review did not read #3225; whether that order is kept is for whoever merges.

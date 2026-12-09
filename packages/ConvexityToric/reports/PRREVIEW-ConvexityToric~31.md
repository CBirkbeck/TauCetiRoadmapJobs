# Review of ConvexityToric (pull request #4352 at 22651bd)
Folder: `TauCetiRoadmap/SymplecticGeometry/ConvexityToric/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `2279c5e`: main was merged into the branch, and with it two Tau Ceti file paths in the supplier contracts and one import of `Suggested.lean` follow the files' new places at the bumped pins. All three paths exist at the pins and hold the declarations cited from them, the file elaborates with `sorry` as its only warning, and the dependency check reports no problem. Accepted, with no finding, no small correction and no format note. Two points remain for the human reviewers: the choice of terminology and the host of one source.

## Previous findings

The previous review, of `2279c5e`, had no finding (R), no small correction and no format note; there is nothing to account for.

## Verified sound

| Statement (cited by the changed passage) | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `TauCeti.Toric.IsIntegralLattice` "includes finite freeness and real scalar extension, rather than merely an injective additive map with spanning image" (README line 1014–1016) | ℤ² → ℝ, (m,n) ↦ m+n√2; ℤ → ℝ, n ↦ n | first: injective, real span ℝ, but ℝ⊗ℤ² has dimension 2 ≠ 1, so not a base change; second: base change. Structure fields at the pin: `free`, `finite`, `isBaseChange` | true; the sentence describes the declaration in `TauCeti/Geometry/Toric/Algebraic/Lattice/Basic.lean` | none |
| Linear weight model, μ(q,p)=−½Σ(qᵢ²+pᵢ²)αᵢ, image the cone on the −αᵢ (README line 1058–1063) | one weight α, (q,p)=(1,0), (0,0), (√2,0) | μ = −½α, 0, −α: nonnegative multiples of −α; pinned `weightMomentMap` has summand `(-(1/2) * (q i ^ 2 + p i ^ 2)) • α i`, `range_weightMomentMap` gives `PointedCone.hull ℝ (range (-α))` | agrees with `TauCeti/Geometry/Symplectic/Hamiltonian/WeightModel/Basic.lean` | none |
| `DelzantToricData.integralLattice` and `delzant_of_toric` (the Lean statements that use the changed import) | elaboration at the pins | `TauCeti.Toric.IsIntegralLattice latticeMap` resolves through the import `TauCeti.Geometry.Toric.Algebraic.Lattice.Basic`; five `sorry` warnings, nothing else | elaborates | none |

The rows for the untouched statements stand as in the previous review, of `2279c5e`.

- Change read line by line: 3 lines replaced (README lines 1014 and 1058, `Suggested.lean` line 7), each a file path or module name only; against the merge base with main the three lines do not differ, so they are main's own text arriving by the merge.
- Library declarations opened at the pins: `TauCeti.Toric.IsIntegralLattice` (`TauCeti/Geometry/Toric/Algebraic/Lattice/Basic.lean`); `weightRotation`, `weightMomentMap`, `hamiltonianVectorField_weightMomentMap`, `range_weightMomentMap`, `weightRotation_apply_eq_self_iff`, `finrank_range_weightInfinitesimalAction` (all six in `TauCeti/Geometry/Symplectic/Hamiltonian/WeightModel/Basic.lean`).
- Every file path the README names (21, two of Mathlib and nineteen of Tau Ceti) exists at the pins; the four Tau Ceti imports of `Suggested.lean` exist as modules.
- Elaboration of `Suggested.lean` at the pins, after building its four Tau Ceti imports: exit 0, five `sorry` warnings, nothing else; the targeted build of the module also completes.
- Dependency check output: `depcheck: 36 roadmaps, 157 edges, 0 problem(s)`.
- Record kept: the 5 layers of the README at the merge base are at the head with their ids and subjects; 0 Lean declarations removed, added or restated; the three kept anchor lines before Layer 2, 2.1 and 3.3 are in place.
- Changes outside the pull request's own roadmap folders against main: none. Pull request text against the head: the change since `2279c5e` is main merged in and alters nothing the title or description describes; "Lean identifiers and file paths" unchanged still holds (the paths equal main's).
- Overlap facts: no cited id dropped by an open pull request, none defined only by an open revision, none of this roadmap's ids dropped; the other open pull requests reported as conflicting do so in other folders, and the description states the order.

Overlap check: read HamiltonianReduction, GeometricQuantization, SymplecticGeometry (family index); nothing shared: the change moves no ownership and the ids they cite are unchanged.

Source independence: changed passages only; the 3 changed lines are library file paths with no prose and no source locator, so 0 passages were compared with 0 sources; largest share Cannas da Silva, 13 of about 63 locators, as in the previous review; arrangement not compared (the change adds, removes and reorders no layer).

Research link: the headline targets are the convexity theorems of Atiyah (1982), Guillemin–Sternberg (1982) and Kirwan (1984), the Duistermaat–Heckman theorem (1982), and the classifications of Delzant (1988) and Lerman–Tolman (1997); from the README's references and overview.

## Not verifiable

- The Hilgert–Neeb–Plank and Kirwan locators stand in sentences the change does not touch and were not opened.
- The seeded sample of source locators falls in no changed passage (the changed lines carry no locator), so no source was opened in this round.

Automatic checks set aside as false positives: the scan for leftover HTML anchor lines flagged the three `<a id="…"></a>` lines before the Layer 2, 2.1 and 3.3 headings, which hold those headings' former anchors and are the form a kept anchor takes; the build check failed because a compiled file of the pinned Tau Ceti was absent from the build cache, not because of this roadmap: once the imports were built, the module builds with `sorry` as its only warning.

## Source issues

- none

## For the human reviewers

- **Terminology.** The pull request replaces the term "moment map" by "momentum map" across the symplectic roadmaps while Tau Ceti's declarations keep `MomentMap` in their names; README prose and library names then differ. Whether to adopt the term is yours.
- **Licence.** Cannas da Silva's notes were read (in an earlier review) from the ETH page the README links (`~acannas`); the sources service accepted it as an author's page only after the account name was supplied as a name variant. Please confirm the host.

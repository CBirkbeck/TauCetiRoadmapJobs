# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #3298 at 9e43b4f)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 37 lines changed since `6ebb936`, together with the pull request's title and description. The change rewrites 10.6 (neat levels) and one sentence of 8.1 so that the group `G_β` is taken for a signed frame with a reflection while the argument covers every signed frame; I recomputed the argument and it holds. No finding, so this folder is accepted. There is one small correction (a sentence of the description about `Suggested.lean` files) and one format note, neither blocking. For the humans: the scope and licence of [ShortProof], as before.

## C01 — The description says that two `Suggested.lean` files change; the head changes four

The description reads: "the `Suggested.lean` changes are the docstring of CrystallineRepresentationsAndKisinModules described above and that of AuxiliaryAlgebraAndAnalysisForThetaLifts". The change against `main` also edits the module docstrings of `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/Suggested.lean` (a paragraph saying that the readings 10.4–10.6 of its headlines are not statable at the pins) and of `TauCetiRoadmap/ShortGRH/HolomorphicDiscreteSeriesOfUnitaryGroups/Suggested.lean` (a bullet and a sentence on the comparisons of its Layer 9). Both are docstring text only, so "no Lean declaration is added, removed or restated" stays true. The sentence would be right as: "the `Suggested.lean` changes are docstrings only: those of CrystallineRepresentationsAndKisinModules (described above), AuxiliaryAlgebraAndAnalysisForThetaLifts (…), GaloisRepresentationsOfUnitaryEigenforms and HolomorphicDiscreteSeriesOfUnitaryGroups, each of which names its comparison statements among those not statable at the pins".

What the description says of this folder agrees with the head: a tenth layer with twelve sections, no heading removed, no Lean declaration touched, and the five new suppliers with the sections named (ComplexComparisonPartII §C-1.1, AutomorphicFormsOnReductiveGroups §§0.6, 7.4, SmoothRepresentationsOfLocalGroups §§SR.2.1, SR.2.2, SR.3.2, EtaleCohomologyFoundations §§F.4.5, F.4.6, ArithmeticGaloisRepresentations §1.5), with PotentialAutomorphyInfrastructurePartII §3.6 named and not used.

## N01 — Ragged line breaks remain in passages the change did not touch: "integral lattice whose dual" on line 525, "this section give the / unitary data of" on lines 691–692, "is," alone on line 2207, and "`X_β` be the set of reflections" on line 2257

## Previous findings

The previous review, of `6ebb936`, had no finding; its two small corrections and its format note are accounted for here.

- C01 — repaired: 10.6 and 8.1 now take "a signed frame `(x, ℓ)` with `ℓ` a reflection" for `G_β`, and the route takes `y` for "any signed frame `(x′, ℓ′)` … with `ℓ′` not necessarily a reflection".
- C02 — repaired: the description now reads "AbelianSchemesWithThetaStructuresAndTheirCohomology gains five suppliers, all on main", lists them with their sections, and names PotentialAutomorphyInfrastructurePartII §3.6 "without using it".
- N01 — partly repaired: line 20 is whole again; lines 525, 691–692, 2207 and 2257 are as before (N01 above).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 10.6 route, `c = 1` in 8.1 (c) | `k = x′⁻¹yx′ ∈ K(𝔑)` | `c·kᴴk = ε`, `k ∈ GL_n(Ô)` forces `c = 1`; `yᴴβ′y = εβ′`, `ε ∈ ℚ ∩ Ẑ^× = {±1}`, definite `Φ_w(β′)` gives `ε = 1` | holds | none |
| 10.6 route, "`kᴴk = 1`" | from `yᴴβ′y = β′`, `β′ = ε′x′⁻ᴴx′⁻¹` | `kᴴk = x′ᴴ(yᴴβ′y)x′/ε′ = x′ᴴβ′x′/ε′ = 1` | holds | none |
| 10.6 route, multiplier of `xkx⁻¹` in `G_β` | `xᴴβx = ε·1` | `(xkx⁻¹)ᴴβ(xkx⁻¹) = ε·x⁻ᴴkᴴkx⁻¹ = β`: multiplier `1` | holds | none |
| 10.6 route, eigenvalues at `p` | `k_p = x′_p⁻¹ y x′_p` | eigenvalues of `(xkx⁻¹)_p` are those of `y`: roots of unity, in `(ℚ̄^× ∩ Γ_p)_tors` for every `p`; §M2.2 gives `1` | holds | none |
| 10.6 route, conclusion | `y` unipotent, `yᴴΦ_w(β′)y = Φ_w(β′)`, `w ≠ v₀` | unitary for a definite form is semisimple; unipotent and semisimple is `1`; `w ≠ v₀` exists (two infinite places) | holds | none |
| 10.6 statement, frame with no reflection | `n = 2`, `β′ = 1`, frame `(1, 1)`, `ℓ′ = 1` | `G_β` taken for a reflection frame `(x, ℓ)`; `y` for `(1, 1)` covered by the route; 8.1 quantifies over all signed frames | holds | none |
| 10.6, independence of the frame | frames `x`, `x″ = xu` for `β` | `uᴴu = ε″/ε`; `x″Kx″⁻¹` and `xKx⁻¹` differ, eigenvalues and multipliers of both are those of `K` | holds | none |
| 8.1 "In standard terms", last sentence | against 10.6 | same hypothesis (reflection frame), same conclusion | agrees | none |
| 10.6 last paragraph against 8.1 | definition of neat, line 1635 | both: `y ∈ GL_n(E)`, `x⁻¹yx ∈ K(𝔑)`, `y` fixes `ℓ`, any signed frame | agrees | none |

The rows of the previous review for the untouched statements stand as in that review, of `6ebb936`.

- Seeded sample: none of the fifteen sampled sections lies in the changed passages (10.6 and one sentence of 8.1); they were not read again.
- Cross-roadmap citations resolved on main: PELModuli §M2.2 (definition read against the route), §M2.3, and the eleven sections of the six roadmaps the description names (headings found on main at each number).
- Suppliers first cited by this revision, computed from the merge-base README and the head: the six of the description, no other; none dropped.
- Change against `main`: 26 files, all `README.md` or `Suggested.lean` of the 22 folders of the family; nothing outside them, no `metadata.toml`.
- Dependency check: `depcheck: 42 roadmaps, 353 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on the unchanged `Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 46; the elaborated type of its one theorem keeps all binders.
- Automatic checks: all passed.
- Record: the head keeps the 9 layers of the merge-base README with their ids and titles and adds Layer 10; the change since `6ebb936` adds, removes and reorders no layer.

Overlap check: read ProjectiveModelsAndPeriodBoundsOnShimuraVarieties, ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties, GaloisRepresentationsOfUnitaryEigenforms; nothing shared. Neatness of a level is PELModuli §M2.2's, cited; 10.6 owns only its comparison with the neatness of 8.1.

Source independence: changed passages only. 2 passages (the route and statement of 10.6, the sentence of 8.1) compared with 1 supplier text (PELModuli §M2.2), none shared; no source locator occurs in them. Largest share [ShortProof], one closing line per route section, none in Layer 10; arrangement not compared again (no layer added, removed or reordered since `6ebb936`).

Research link: Layers 8–10 state, for a moduli-free construction, the Eichler–Shimura congruence relation and Galois representations in the cohomology of Kuga–Sato varieties over unitary Shimura varieties, the subject of Harris–Taylor (2001), and Layer 10 compares them with PEL moduli and étale cohomology. This rests on the README's Origins of 8.3 and 9.8.

## Not verifiable

- The description's sentence on the generated umbrella (131 areas, 181 roadmaps, 3,799 items after a merge with #3225) and its merge-order paragraph: they concern another pull request and a generated page, neither of which was read here.
- The description's statements about the 21 other folders were read only where they name this roadmap (AdelicUnitaryGroupsAndAlgebraicModularForms naming §10.5, which exists at this head) and for the list of changed `Suggested.lean` files (C01).
- Mumford (1966) and Shimura (1971), as in the previous review: not read; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- Scope: Layers 1–9 follow [ShortProof] (References), a Lean repository presenting a formal proof of GRH for Dirichlet L-functions, not a refereed publication. Layer 10 rests on published theory through the general roadmaps.
- Licence: the licence of [ShortProof], whose file paths and declaration names close every route section, was not checked in this review.
- Not tested: [ShortProof], the source with the largest share of locators, was not read here; its closing lines are untouched by the change, and none occurs in Layer 10.

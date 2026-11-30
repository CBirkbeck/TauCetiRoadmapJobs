# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #3298 at 9b3fcb6)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `9e43b4f`, so this round reads the pull request's title and description against the head. They agree with it: the sentence on the `Suggested.lean` files, the one small correction of the previous review, now names all four files. No finding and no small correction, so this folder is accepted; one format note is carried over, not blocking. For the humans: the scope and licence of [ShortProof], as before.

## N01 — Ragged line breaks remain in untouched passages: "integral lattice whose dual" on line 525, "this section give the / unitary data of" on lines 691–692, "is," alone on line 2207, and "`X_β` be the set of reflections" on line 2257

## Previous findings

The previous review, of `9e43b4f`, had no finding; its small correction and its format note are accounted for here.

- C01 — repaired: the description now reads "four `Suggested.lean` files change, in their module docstrings only", and names CrystallineRepresentationsAndKisinModules, GaloisRepresentationsOfUnitaryEigenforms, HolomorphicDiscreteSeriesOfUnitaryGroups and AuxiliaryAlgebraAndAnalysisForThetaLifts.
- N01 — not repaired: lines 525, 691–692, 2207 and 2257 are as before (N01 above).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 1.2 (a), (c) as `finrank_thetaFunctions_sq_eq_relIndex_dualLattice` | `V = ℂ`, `L = ℤ[i]`, `B(u, v) = π·ū·v`, `χ(a + bi) = (−1)^{ab}` | `E_B(u, v) = Im(ū·v)`, `E_B(u, iu) = ‖u‖² > 0`; `L^⊥ = L`, index `1`; classical theta space of dimension `1`; `1² = 1` | holds | none |
| the same, non-principal case | `B(u, v) = 2π·ū·v`, `χ = 1` on `L` | `E_B = 2·Im(ū·v)`, even on `L` so `χ = 1` is a multiplier; `L^⊥ = ½L`, index `4`; dimension `2` (Pfaffian); `2² = 4` | holds | none |
| the same, direction of the index | Mathlib's `relIndex` | `L.relIndex L^⊥ = [L^⊥ : L ∩ L^⊥] = [L^⊥ : L]`, since `L ⊂ L^⊥` when `E_B` is integral on `L` | agrees with the README | none |
| Description: "gains five suppliers, all on main" | roadmap names followed by a section sign, merge-base README against head | new: the five named and PotentialAutomorphyInfrastructurePartII (§3.6, lines 2156 and 2715, "named beside 9.8 and not used"); dropped: none | agrees | none |
| Description: "four `Suggested.lean` files change, in their module docstrings only" | change against `main`, `.lean` files | 4 files, 22 insertions and 2 deletions; no line beginning `theorem`, `def`, `structure`, `import` or `namespace` added or removed | agrees | none |
| Title: "in 22 roadmaps"; "each … gains a last layer" | folders changed against `main` | 22 folders, 26 files (22 `README.md`, 4 `Suggested.lean`); each README adds exactly one layer heading "Comparison with the standard theory" | agrees | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `9e43b4f`.

- Change since `9e43b4f`: 0 lines in the folder; outside it, 4 lines of `TauCetiRoadmap/ShortGRH/CompositeThetaLiftsAndShortForms/README.md` and 7 of `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/README.md`, both among the pull request's own folders; neither passage names this roadmap, and neither adds a supplier the description leaves out (WeilRepresentationsOnBanachSpacesOfData §9.3 is already on the *Needs:* line of that roadmap's 3.5 on `main`).
- Seeded sample: the fifteen sampled sections are untouched since the head the previous reviews read; not read again.
- Cross-roadmap statements of the description that name this roadmap: AdelicUnitaryGroupsAndAlgebraicModularForms names §10.5 (its line 1997), GaloisRepresentationsOfUnitaryEigenforms names Layer 10 in its Summary (its line 32); §10.5 and Layer 10 exist at this head (lines 2374, 2173).
- Record: the head keeps the 9 layers of the merge-base README with their ids and titles and adds Layer 10 with 12 sections; no heading removed.
- Dependency check: `depcheck: 42 roadmaps, 353 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 46; the elaborated type of its one theorem keeps all its binders.
- Automatic checks: all passed.

Overlap check: read ProjectiveModelsAndPeriodBoundsOnShimuraVarieties, ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties, GaloisRepresentationsOfUnitaryEigenforms; nothing shared (as in the previous review; no text of this folder changed).

Source independence: changed passages only. 0 passages compared with 0 sources: the folder has no changed passage. Largest share [ShortProof], one closing line per route section, none in Layer 10; arrangement not compared again (no layer added, removed or reordered since `9e43b4f`).

Research link: Layers 8–10 state, for a moduli-free construction, the Eichler–Shimura congruence relation and Galois representations in the cohomology of Kuga–Sato varieties over unitary Shimura varieties, the subject of Harris–Taylor (2001), and Layer 10 compares them with PEL moduli and étale cohomology. This rests on the README's Origins of 8.3 and 9.8.

## Not verifiable

- The description's sentence on the generated umbrella (131 areas, 181 roadmaps, 3,799 items after a merge with #3225) and its merge-order paragraph: they concern another pull request and a generated page, neither of which was read here.
- The description's statements about the 21 other folders were read only where they name this roadmap, for the list of changed `Suggested.lean` files, for the count of roadmaps and added layers, and against the two passages changed since `9e43b4f`.
- The end of the description (the list of roadmaps and what follows it) was not read: the quoted text is cut there.
- Mumford (1966) and Shimura (1971), as in the previous reviews: not read; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- Scope: Layers 1–9 follow [ShortProof] (References), a Lean repository presenting a formal proof of GRH for Dirichlet L-functions, not a refereed publication. Layer 10 rests on published theory through the general roadmaps.
- Licence: the licence of [ShortProof], whose file paths and declaration names close every route section, was not checked in this review.
- Not tested: [ShortProof], the source with the largest share of locators, was not read here; its closing lines are untouched by the change, and none occurs in Layer 10.

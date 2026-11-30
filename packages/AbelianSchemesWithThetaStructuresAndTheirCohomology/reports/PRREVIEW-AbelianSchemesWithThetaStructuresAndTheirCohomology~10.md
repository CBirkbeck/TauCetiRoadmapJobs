# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #3298 at 9b3fcb6)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the previous review of `9b3fcb6`, so this round reads the pull request's title and description against the head. The description now states the citations of the sibling layers that the previous review asked for. It still counts five new suppliers where the head has six (PELModuli is the sixth), and two sentences of its summary state an identification where 10.2 and 10.5 state less. No finding, so this folder is accepted; two small corrections and one format note (carried over), none blocking. For the humans: the scope and licence of [ShortProof], as before.

## C01 — The description counts five new suppliers; the head has a sixth, PELModuli, which Layer 10 needs in four sections

The bullet reads "AbelianSchemesWithThetaStructuresAndTheirCohomology gains five suppliers, all on main", and lists them. A reader concludes that the comparison with PEL moduli rests on nothing outside the five. At the merge base PELModuli is named only in the remarks "Relation to PELModuli …" (and in the Summary, which says the route does not use it): it is on none of the 50 *Needs:* lines and is absent from "Results taken from other roadmaps". At this head it is on the *Needs:* lines of 10.1 (§§M0.5, M0.7, M0.10, M5.5; line 2233), 10.2 (§M3.4; line 2272), 10.3 (§§M1.2, M1.4; lines 2334–2337) and 10.6 (§M2.2; line 2428), and has its own entry in "Results taken from other roadmaps" (line 2696). The description's bullets on the other roadmaps state this case ("Three it named before on no *Needs:* line, and its Layer 8 now needs them"). The same new text also cites four sections of AbelianSchemesAndArithmeticModuli that the base does not cite (§§A2.4, A3.7, A3.8, A4.1, in 10.3 and 10.4).

A sentence added to the bullet would do: "PELModuli, on main, which it named before only in remarks and on no *Needs:* line, is now needed by 10.1–10.3 and 10.6 (§§M0.5, M0.7, M0.10, M1.2, M1.4, M2.2, M3.4, M5.5), and Layer 10 cites four more sections of AbelianSchemesAndArithmeticModuli (§§A2.4, A3.7, A3.8, A4.1)."

## C02 — Two sentences of the description's summary state an identification where 10.5 and 10.2 state a surjection and an injection

"Its Hecke algebra is the double-coset ring (10.5)". Section 10.5 (a) gives a surjective homomorphism `h : 𝓗(𝔑) → 𝕋`, and (b) describes its kernel, which is not zero: for `k ∈ K(𝔑)`, `k ≠ 1`, the element `[k] − [1]` of the group ring is supported on `GU⁺`, sends every `K(𝔑)`-fixed vector to `0`, so lies in `𝓗(𝔑)`, and its coset function is `1_{kK} − 1_K = 0`. Section 8.1 (line 1624) and the README's Summary (line 27, "the Hecke algebra maps onto the double-coset ring") say the same. Text that would be right: "Its Hecke algebra maps onto the double-coset ring, compatibly with the actions on invariants (10.5)".

"moduli points are the double cosets that describe the complex points of PEL moduli spaces (10.2)". Section 10.2 (b) gives, for each form `β`, an injection of the isomorphism classes into those double cosets with image an open and closed subset, and adds that the two statements "compare index sets". Text that would be right: "moduli points up to isomorphism inject, form by form, onto open and closed parts of the double coset spaces that describe the complex points of PEL moduli problems (10.2)".

## N01 — Ragged line breaks remain in untouched passages: "integral lattice whose dual" on line 525, "this section give the / unitary data of" on lines 691–692, "is," alone on line 2207, and "`X_β` be the set of reflections" on line 2257

## Previous findings

The previous review, of `9b3fcb6`, had no finding; its small correction and its format note are accounted for here.

- C01 — repaired: the description now reads "Its Conventions and its Layer 10 also cite the layers this pull request adds to CohomologyOfFunctorsOnTestRings (Layer 8; §8.3 …) and CrystallineRepresentationsAndKisinModules (Layer 7; §§7.2–7.4 …)", as the head has it (lines 126–129, 2573, 2610).
- N01 — not repaired: lines 525, 691–692, 2207 and 2257 are as before (N01 above); the folder is unchanged.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 10.5 (a), (b), against the description's "is the double-coset ring" | `a = [k] − [1]`, `k ∈ K(𝔑)`, `k ≠ 1` | `a ≠ 0` in `k[GL_n(𝔸_f)]`; on a `K`-fixed `v`: `π(k)v − v = 0`; coset function `1_{kK} − 1_K = 0`; so `h(a) = 0` | README true (surjection, kernel ≠ 0); description overstates | C02 |
| 10.2 (b), against the description's "are the double cosets" | README statement read at lines 2259–2269 | README: injection of `U_β\(X_β × GU¹/K)`, image the classes with `y ∈ G_β(ℚ)·G_β¹(𝔸_f)`, open and closed; description: equality | description overstates | C02 |
| Description: "gains five suppliers, all on main" | every roadmap name in the README at the merge base `30bd232` against the head; *Needs:* lines and supplier list | new names: the five listed and PotentialAutomorphyInfrastructurePartII (stated); PELModuli: base 0 *Needs:* lines, 0 supplier entries; head 4 *Needs:* lines, 1 entry | one supplier unstated | C01 |
| Description: sections of the five suppliers | grep of the head | §C-1.1 (2343, 2361); §§0.6, 7.4 (2402, 2542); §§SR.2.1, SR.2.2, SR.3.2 (2502–2504); §§F.4.5, F.4.6 (2573–2574); §1.5 (2611) | agrees | none |
| Description: citations of sibling layers added by the pull request | head lines 126–129, 2573, 2610 | CohomologyOfFunctorsOnTestRings Layer 8, §8.3 on *Needs:* of 10.10; CrystallineRepresentationsAndKisinModules Layer 7, §§7.2–7.4 on *Needs:* of 10.11 | agrees | none |
| Description: the summary of Layer 10 (10.1, 10.3, 10.4, 10.6–10.12) | the 12 headings of Layer 10 and 10.1 (a) | 10.1 (a): signature `(1, n − 1)` at `Φ_{v₀}`, `(n, 0)` elsewhere; headings 10.3, 10.4, 10.6–10.12 match the subjects named | agrees | none |
| Title: "in 22 roadmaps"; "Each of the 22 roadmaps gains a last layer" | change against the merge base | 26 files: 22 `README.md`, 4 `Suggested.lean`; 10854 insertions, 541 deletions; none outside the family's folders | agrees | none |
| 1.2 (a), (c) as `finrank_thetaFunctions_sq_eq_relIndex_dualLattice` (the one Lean statement; untouched) | `V = ℂ`, `L = ℤ[i]`, `B(u, v) = π·ū·v`; then `B = 2π·ū·v`, `χ = 1` | first: `L^⊥ = L`, index `1`, dimension `1`, `1² = 1`; second: `L^⊥ = ½L`, index `4`, dimension `2`, `2² = 4` | holds | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `9b3fcb6`.

- Change since the previous review: 0 lines in the folder, none outside it.
- Seeded sample: the fifteen sampled sections are untouched since the heads the earlier reviews read; not read again. Source locators checked this round: 0.
- Cross-roadmap citations resolved this round: 16 on main at `5131b48` (PELModuli §§M0.5, M0.6, M0.7, M0.10, M1.2, M1.4, M2.2, M3.4, M5.5; AbelianSchemesAndArithmeticModuli §§A0.1, A2.4, A3.6, A3.7, A3.8, A4.1, A5.1): each heading exists with the title the README gives.
- Record: the head keeps the 9 layers of the merge-base README with their ids and titles and adds Layer 10 with 12 sections; no heading removed.
- Dependency check: `depcheck: 42 roadmaps, 353 edges, 0 problem(s)`; PELModuli is on main and earlier in the merge order.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 46; the elaborated type of its one theorem keeps all its binders (`FiniteDimensional`, `DiscreteTopology ↥L`, `IsZLattice ℝ L`).
- Automatic checks: all passed in the worker's run; run again here, every text check is at 0.

Overlap check: read ProjectiveModelsAndPeriodBoundsOnShimuraVarieties, ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties, GaloisRepresentationsOfUnitaryEigenforms; nothing shared (as in the previous review; no text of this folder changed).

Source independence: changed passages only. 0 passages compared with 0 sources: the folder has no changed passage. Largest share [ShortProof], one closing line per route section, none in Layer 10; arrangement not compared again (no layer added, removed or reordered since the previous review).

Research link: Layers 8–10 state, for a moduli-free construction, the Eichler–Shimura congruence relation and Galois representations in the cohomology of Kuga–Sato varieties over unitary Shimura varieties, the subject of Harris–Taylor (2001), and Layer 10 compares them with PEL moduli and étale cohomology. This rests on the README's Origins of 8.3 and 9.8.

## Not verifiable

- The part of the description after the point where the quoted text is cut (in the bullet on WeilRepresentationsOnBanachSpacesOfData and beyond) was not read.
- The description's statements about the 21 other folders were read only where they name this roadmap and for the count of roadmaps and added layers.
- Mumford (1966) and Shimura (1971), as in the previous reviews: not read; no changed passage cites them.

Automatic checks set aside as false positives: a run of the checks without the list of the pull request's own folders reports the 25 files of the sibling roadmaps of the family as changes outside the folder; they are the pull request's own folders.

## Source issues

- none

## For the human reviewers

- Scope: Layers 1–9 follow [ShortProof] (References), a Lean repository presenting a formal proof of GRH for Dirichlet L-functions, not a refereed publication. Layer 10 rests on published theory through the general roadmaps.
- Licence: the licence of [ShortProof], whose file paths and declaration names close every route section, was not checked in this review.
- Not tested: [ShortProof], the source with the largest share of locators, was not read here; its closing lines are untouched by the change, and none occurs in Layer 10.

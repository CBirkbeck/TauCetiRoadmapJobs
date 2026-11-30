# Review of CohomologyOfFunctorsOnTestRings (pull request #3298 at 9b3fcb6)
Folder: `TauCetiRoadmap/ShortGRH/CohomologyOfFunctorsOnTestRings/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 lines changed in this folder since `9b3fcb6`, and of the pull request's title and description as they now stand. The folder's files are those the previous review accepted, and every sentence of the description that concerns this roadmap agrees with this head: six suppliers gained, named on *Needs:* lines of Layer 8 only; one more section of ArcTopologyAndDescent; the Layer 8 example; the sibling bullets that cite its Layer 8. No finding, no small correction, one format note carried over, not blocking. The merge order the description states is left to the humans.

## N01 — The route of 8.1 (a) re-argues that `A_𝔭` is strictly henselian; ArcTopologyAndDescent §6.1 states it

Carried from the previous review, unchanged at this head (README, proof route of 8.1, near line 1624). ArcTopologyAndDescent §6.1 gives strict henselianity of an aic valuation domain and its localisations; the route of 8.1 (a) could cite it for that step and keep its own argument for the passage from the local rings to a section over `Spec A`.

## Previous findings

The previous review, of `9b3fcb6`, had no finding and no small correction; its one remark is accounted for here.

- N01 — not repaired: the route of 8.1 (a) still derives henselianity of `A_𝔭` from the splitting of monic polynomials, without citing ArcTopologyAndDescent §6.1. Written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 8.2 (a) (cited by the description's example) | `X = Spec ℝ`, `Λ = ℤ/2`, degree 1; cover `Spec ℂ → Spec ℝ` | Étale: `H¹ = ℝ^×/ℝ^{×2} = ℤ/2`. Test rings: Čech terms `LC(ℂ^{⊗n}) = Λ^{2^{n−1}}`, the cochains of `ℤ/2`; `H¹ = Hom(ℤ/2, ℤ/2) = ℤ/2` | agree; "qcqs, torsion coefficients" matches the description |
| 8.3 (a), (b) (cited by the description's example) | `X = Spec Ω′`, `n = 1`; `X` an elliptic curve, `n = 1` | Point: `H¹(ℤ/ℓ^k) = 0`, limit `0`, `V¹ = 0`. Curve: `H¹(ℤ/ℓ^k) = (ℤ/ℓ^k)²`, limit `ℤ_ℓ²`, `V¹ = ℚ_ℓ²`; `H¹(ℤ/ℓ)` of order `ℓ²`, finite | holds; "follows when the groups modulo `ℓ` are finite" matches |
| 8.4 (cited by the description's example) | `X = 𝔾_m`, `R = k[x, x⁻¹]`, `d = 1`; `X` an elliptic curve | `𝔾_m`: `⋀_R R = R ⊕ R = Ω⁰ ⊕ Ω¹` (`Ω¹ = R·dx`), degree 0 only. Curve: `h^{p,q} = 1` for `p, q ∈ {0,1}`, total 4 | holds; "separated smooth of finite type over a field, Čech" matches |
| Description, suppliers of this roadmap | every *Needs:* block of the README at head; the supplier list at `30bd232` and at head | Layer 8 *Needs:*: PrismaticCohomology §2.0; SchemeAndStackFoundations §§0.8, 0.9, 0.14, 2.2, 2.6, 2.15; EtaleCohomologyFoundations §§F.1, F.3, F.4.2, F.4.4, F.4.5, 0.9; IndexTheory §8.3; ComplexKahlerGeometry §§2.4, 2.5; ComplexComparisonPartII §§C-1.1, C1.9; ArcTopologyAndDescent §3.10. Layers 1–7 *Needs:*: of these only ArcTopologyAndDescent §0.1 (lines 233, 891) | matches sentence for sentence |

The rows of the previous reviews stand for the untouched statements, as in the review of `9b3fcb6`.

- The change since `9b3fcb6`: 0 lines in this folder and no file outside it; the head is the head the previous review read.
- Description against the head: the change against `main` touches 26 files in 22 folders of `TauCetiRoadmap/ShortGRH/`, 4 of them `Suggested.lean` (AuxiliaryAlgebraAndAnalysisForThetaLifts, CrystallineRepresentationsAndKisinModules, GaloisRepresentationsOfUnitaryEigenforms, HolomorphicDiscreteSeriesOfUnitaryGroups, as the description lists), nothing outside the family; the title's "22 roadmaps" agrees. This folder: 547 insertions, 46 deletions, 0 headings removed, 10 added, the 7 layers of `30bd232` kept under their ids, Layer 8 added, `Suggested.lean` unchanged.
- Supplier list ("Results taken from other roadmaps"): at `30bd232` it names PadicComparisonForFunctorCohomology and ArcTopologyAndDescent §0.1 only; at head it adds the six roadmaps of the description and ArcTopologyAndDescent §3.10. At `30bd232` four of the six were already named in remarks on standard counterparts (EtaleCohomologyFoundations §§F.2.1, F.2.2, F.2.6, 0.9; IndexTheory §8.3; PrismaticCohomology §2.0; SchemeAndStackFoundations §2.6), on no *Needs:* line; "gains six suppliers" is right as a statement about suppliers.
- Sibling bullets that name this roadmap, resolved at this head: AbelianSchemesWithThetaStructuresAndTheirCohomology cites Layer 8 (lines 126, 2548) and §8.3 on the *Needs:* line of its 10.10 (line 2573); PadicComparisonForFunctorCohomology cites §§8.2, 8.3 (lines 124, 642, 1269, 1292); GaloisRepresentationsOfUnitaryEigenforms names Layer 8 in its Summary (line 31). All three sections exist here under those numbers. This README cites no section that this pull request adds to a sibling.
- Library declarations opened at the pin: none (the change names none).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` is silent, exit 0; the file (37 lines) declares nothing and has no `set_option` and no `sorry`, so no one-tactic probe and no `#check` comparison applies.
- Overlap check: read PadicComparisonForFunctorCohomology, ArcTopologyAndDescent, ClassicalAdicEtaleCohomology (scopes as in the previous review; nothing in this folder changed); shared: the identification of `Vⁿ` with `ℓ`-adic étale cohomology, owned here (8.3) and consumed by PadicComparisonForFunctorCohomology §8.1; strict henselianity of aic valuation rings, owned by ArcTopologyAndDescent §6.1 (N01). No other open pull request changes this roadmap and none drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder has no changed passage; largest share [ShortProof], as in the previous reviews; no layer added, removed or reordered since `9b3fcb6`, so the arrangement was not compared again. The contents of [ShortProof] were not opened this round.

Research link: Layer 8 identifies the roadmap's cohomology with torsion étale cohomology through the v- and arc-descent of Bhatt–Mathew (2021, Proposition 5.2, Theorem 5.4), and reads Layers 4–7 as proper and smooth base change (SGA 4) and the holomorphic Lefschetz formula (Atiyah–Bott 1968), used in the ShortGRH route to Galois representations. Rests on the README's purpose and BM21 pp. 37–38.

## Not verifiable

- The end of the description: the quoted text is cut in the section on how the change was checked; what follows was not read.
- The pull request the description names as a prerequisite (#3225) is open and was not read; neither this head nor `main` contains an `exclude_layers` key, so the sentences on it and on the umbrella counts were not checked.
- The seeded sample: no sampled section falls in a changed passage, so no source locator was reopened; Stacks Project, Tag 09YQ, and Atiyah–Bott II Theorem 4.12 remain as in the previous reviews.

## Source issues

- none

## For the human reviewers

- The description states a merge order, "#3225 → this pull request", for an `exclude_layers` key that neither this head nor `main` contains; #3225 is open. Whether to hold this merge for that change is a maintainer's decision.
- The source with the largest share of locators is [ShortProof], a public formal-proof repository (`grh` of `lsernau/grh-lean` at `72fead1`), not a refereed text; it was not reopened this round.

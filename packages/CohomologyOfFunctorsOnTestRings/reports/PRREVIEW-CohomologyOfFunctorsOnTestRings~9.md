# Review of CohomologyOfFunctorsOnTestRings (pull request #3298 at 9b3fcb6)
Folder: `TauCetiRoadmap/ShortGRH/CohomologyOfFunctorsOnTestRings/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 lines changed in this folder since `9e43b4f`, and of the pull request's title and description as they now stand. The folder's files are byte for byte those the previous review accepted, and every sentence of the description that concerns this roadmap agrees with this head (six new suppliers, on *Needs:* lines of Layer 8 only; one more section of ArcTopologyAndDescent; the Layer 8 example). No finding, no small correction, one format note carried over, not blocking. The merge order the description states is left to the humans.

## N01 — The route of 8.1 (a) re-argues that `A_𝔭` is strictly henselian; ArcTopologyAndDescent §6.1 states it

Carried from the previous review, unchanged at this head (README line 1624). ArcTopologyAndDescent §6.1 gives strict henselianity of an aic valuation domain and its localisations; the route of 8.1 (a) could cite it for that step and keep its own argument for the passage from the local rings to a section over `Spec A`.

## Previous findings

The previous review, of `9e43b4f`, had no finding and no small correction; its one remark is accounted for here.

- N01 — not repaired: the route of 8.1 (a) still reads "It is henselian, since a monic polynomial over `A_𝔭` splits into linear factors" without citing ArcTopologyAndDescent §6.1. Written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 8.4 (cited by the description's example for Layer 8) | `X = Spec k`; `X = 𝔸¹_k`; `X = ℙ¹_k`; scaling `s_t` | `Spec k`: `⋀ k⁰ = k = H⁰(O)`. `𝔸¹`: `⋀_R R = R ⊕ R = Ω⁰ ⊕ Ω¹`, `s_t = (1, t)`. `ℙ¹`: `q=0`: `k ⊕ 0`; `q=1`: `0 ⊕ k`, `s_t = t` | holds; description's sentence (field, separated, smooth, finite type, Čech) matches |
| 8.3 (a), (b) (cited by the description's example) | `X = Spec R`, `n = 0`; `X = ℙ¹_R`, `n = 2`, `Ω′ = Ω` | `n=0`: `lim ℤ/ℓ^k = ℤ_ℓ`, `V⁰ = ℚ_ℓ`. `ℙ¹`, `n=2`: `H² = ℤ/ℓ^k` each `k`, limit `ℤ_ℓ`, `V² = ℚ_ℓ`; `H²(ℤ/ℓ)` finite as required | holds; "follows when the groups modulo `ℓ` are finite" matches |
| 8.2 (a) (cited by the description's example) | statement read: `X` qcqs, `Λ` torsion; degree 0 on `X` a point over a test ring | degree 0: locally constant `f ↦ (f∘x)`, `LC_Λ(A)` both sides (8.1 (c)) | matches the description |
| Description, suppliers of this roadmap | *Needs:* blocks of 8.1–8.9 at head; Layers 1–7 at head; README at `30bd232` | Layer 8 *Needs:*: PrismaticCohomology §2.0; SchemeAndStackFoundations §§0.8, 0.9, 0.14, 2.2, 2.6, 2.15; EtaleCohomologyFoundations §§F.1, F.3, F.4.2, F.4.4, F.4.5, 0.9; IndexTheory §8.3; ComplexKahlerGeometry §§2.4, 2.5; ComplexComparisonPartII §§C-1.1, C1.9; ArcTopologyAndDescent §3.10. Layers 1–7 *Needs:*: only ArcTopologyAndDescent §0.1 of these (lines 233, 891) | matches sentence for sentence |

The rows of the previous reviews stand for the untouched statements, as in the review of `9e43b4f`.

- The change since `9e43b4f`: 0 lines in this folder; outside it, 4 lines of the CompositeThetaLiftsAndShortForms README and 7 of the CrystallineRepresentationsAndKisinModules README (a *Needs:* attribution and a scope bullet). Neither passage names this roadmap, and this README cites neither passage.
- Description against the head: the change against `main` touches 26 files, 22 READMEs and 4 `Suggested.lean` files, nothing outside `TauCetiRoadmap/ShortGRH/<roadmap>/`; title "22 roadmaps" agrees. This folder: 547 insertions, 46 deletions, 0 headings removed, 10 added, the 7 layers of `30bd232` kept under their ids, Layer 8 added, `Suggested.lean` unchanged.
- The six suppliers of the description and ArcTopologyAndDescent each have a folder on `main`; at `30bd232` the six are named on no line of this README and ArcTopologyAndDescent on six.
- Cross-roadmap citations resolved: none new. Library declarations opened at the pin: none (the change names none).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` is silent, exit 0; the file (37 lines) declares nothing and has no `set_option`, so no one-tactic probe and no `#check` comparison applies.
- Overlap check: read PadicComparisonForFunctorCohomology, ArcTopologyAndDescent, ClassicalAdicEtaleCohomology (scopes as in the previous review; nothing in this folder changed); shared: the identification of `Vⁿ` with `ℓ`-adic étale cohomology, owned here (8.3) and consumed by PadicComparisonForFunctorCohomology §8.1; strict henselianity of aic valuation rings, owned by ArcTopologyAndDescent §6.1 (N01). No other open pull request changes this roadmap and none drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder has no changed passage; largest share [ShortProof], as in the previous reviews; no layer added, removed or reordered since `9e43b4f`, so the arrangement was not compared again. The contents of [ShortProof] were not opened this round.

Research link: Layer 8 identifies the roadmap's cohomology with torsion étale cohomology through the v- and arc-descent of Bhatt–Mathew (2021, Proposition 5.2, Theorem 5.4), and reads Layers 4–7 as proper and smooth base change (SGA 4) and the holomorphic Lefschetz formula (Atiyah–Bott 1968), used in the ShortGRH route to Galois representations. Rests on the README's purpose and BM21 pp. 37–38.

## Not verifiable

- The end of the description: the quoted text is cut in the closing list of roadmap names; what follows was not read.
- The pull request the description names as a prerequisite (#3225): not read; no file of it is in this head or on `main`, so the sentences on `exclude_layers` and the umbrella counts were not checked.
- The seeded sample: no sampled section falls in a changed passage, so no source locator was reopened; Stacks Project, Tag 09YQ, and Atiyah–Bott II Theorem 4.12 remain as in the previous reviews.

## Source issues

- none

## For the human reviewers

- The description states a merge order, "#3225 → this pull request", for an `exclude_layers` key that neither this head nor `main` contains. Whether to hold this merge for that change is a maintainer's decision.
- The source with the largest share of locators is [ShortProof], a public formal-proof repository (`grh` of `lsernau/grh-lean` at `72fead1`), not a refereed text; it was not reopened this round.

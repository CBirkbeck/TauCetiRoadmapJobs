# Review of CohomologyOfFunctorsOnTestRings (pull request #3298 at c985849)
Folder: `TauCetiRoadmap/ShortGRH/CohomologyOfFunctorsOnTestRings/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 lines changed in this folder since `9b3fcb6`, and of the pull request's title and description as they now stand. The folder's files are those the previous review accepted; the description's sentences on this roadmap agree with this head, except that its bullet does not say that this roadmap now cites the layer the same pull request adds to PadicComparisonForFunctorCohomology. No finding, one small correction (to the description only) and one format note carried over, neither blocking. The merge order the description states is left to the humans.

## C01 — The description's bullet on this roadmap omits that it cites the layer this pull request adds to PadicComparisonForFunctorCohomology

The description says, for each sibling, which sections added by this pull request it cites (for PadicComparisonForFunctorCohomology: "It also cites the sections this pull request adds to CohomologyOfFunctorsOnTestRings (§§8.2, 8.3)"). The bullet on CohomologyOfFunctorsOnTestRings ends with ArcTopologyAndDescent §3.10 and has no such sentence, so a reader concludes that this roadmap cites nothing new in a sibling. It does: the paragraph *In standard terms* of 7.5 (README lines 1589–1592), which this pull request adds, cites "PadicComparisonForFunctorCohomology Layer 8 (Comparison with the standard theory)", "in its §§8.1 (c) and 8.2". The README of that roadmap at the merge base (`30bd232`) ends with Layer 7; its Layer 8 is added here (lines 1241, 1253, 1296 at this head). The citation is in a remark, on no *Needs:* line.

Add to the bullet, after the sentence on ArcTopologyAndDescent: "The paragraph *In standard terms* of its 7.5 also cites the layer this pull request adds to PadicComparisonForFunctorCohomology (Layer 8; §§8.1 (c), 8.2), without using it."

## N01 — The route of 8.1 (a) re-argues that `A_𝔭` is strictly henselian; ArcTopologyAndDescent §6.1 states it

Carried from the previous reviews, unchanged at this head (README, proof route of 8.1, near line 1624). The route could cite ArcTopologyAndDescent §6.1 for strict henselianity of the localisations of an aic valuation domain and keep its own argument for the passage from the local rings to a section over `Spec A`.

## Previous findings

The previous review, of `9b3fcb6`, had no finding and no small correction; its one remark is accounted for here.

- N01 — not repaired: the route of 8.1 (a) still derives henselianity of `A_𝔭` from the splitting of monic polynomials, without citing ArcTopologyAndDescent §6.1. Written again above as N01.

The previous report's line "This README cites no section that this pull request adds to a sibling" was wrong (C01).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 7.5, paragraph *In standard terms*, with 8.9 (a)–(c) (the passage C01 concerns) | `Y = ℙ¹`, `u(z) = 2z`, fixed points `0`, `∞` with `du = 2`, `1/2`; `h = 0`, `1` | `h = 0`: local terms `1/(1−2) + 1/(1−½) = 1`; `Σ_q (−1)^q tr(u*|H^q(𝒪)) = 1`. `h = 1`: `−2/(1−2) + (−½)/(½) = 1`; `(−1)¹·(−tr(u*|H¹(Ω¹))) = 1` | agree with 8.9 (b), sign `(−1)^h` included |
| PadicComparisonForFunctorCohomology §8.2 (a), (b), as cited by 7.5 | `Y = ℙ¹`, `q + h = 2`; `h = 1` and `h = 0` | `ℂ_p ⊗ H²_ét = ℂ_p(−1) ⊗ H¹(Ω¹)`. `h = 1`: weight-1 vectors `F(−1) ⊗ H¹(Ω¹)`, dimension 1 over `F`. `h = 0`: `ℂ_p(−1)^{χ⁰} = 0`, and `H²(𝒪) = 0` | "vector of the summand of index `h`" holds; the cited sections exist and say this |
| Description, suppliers of this roadmap | supplier list at `30bd232` and at head; *Needs:* lines of Layers 1–8 | Six roadmaps new on *Needs:* lines, all in Layer 8; ArcTopologyAndDescent §3.10 new, §0.1 before; folder unchanged since `9b3fcb6` | bullet right as far as it goes; omission in C01 |

The rows of the previous reviews stand for the untouched statements, as in the review of `9b3fcb6`.

- The change since `9b3fcb6`: 0 lines in this folder; 8 files of 7 sibling folders changed (288 insertions, 144 deletions), none of them in a passage that cites this roadmap's Layer 8 differently (the one changed line naming this roadmap keeps its citation of §7.5).
- Description against the head: the change against `main` touches 27 files in 22 folders of `TauCetiRoadmap/ShortGRH/`, 5 of them `Suggested.lean`, in agreement with the title's "22 roadmaps" and the description's "five `Suggested.lean` files change"; nothing outside the family. This folder: 547 insertions, 46 deletions, 0 headings removed, 10 added, the 7 layers of `30bd232` kept under their ids, Layer 8 added, `Suggested.lean` unchanged.
- Sibling citations of this roadmap resolved at this head: AbelianSchemesWithThetaStructuresAndTheirCohomology cites Layer 8 (lines 132, 2569) and §8.3 on the *Needs:* line of its 10.10 (line 2594); PadicComparisonForFunctorCohomology cites Layer 8, §§8.2, 8.3; GaloisRepresentationsOfUnitaryEigenforms names Layer 8 in its Summary (line 31). All exist here under those numbers.
- Citations by this README of sections this pull request adds to siblings: one, PadicComparisonForFunctorCohomology Layer 8, §§8.1 (c), 8.2 (line 1590); both opened (lines 1283, 1296–1328 of that README).
- Library declarations opened at the pin: none (the change names none).
- Automatic checks: all passed at this head; a run against `main` lists only the sibling folders' files, which are the pull request's own. Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` is silent, exit 0; the file (37 lines) declares nothing and has no `set_option` and no `sorry`, so no one-tactic probe and no `#check` comparison applies.
- Overlap check: read PadicComparisonForFunctorCohomology, ArcTopologyAndDescent, ClassicalAdicEtaleCohomology (scopes as in the previous review; nothing in this folder changed); shared: the identification of `Vⁿ` with `ℓ`-adic étale cohomology, owned here (8.3) and consumed by PadicComparisonForFunctorCohomology §8.1; strict henselianity of aic valuation rings, owned by ArcTopologyAndDescent §6.1 (N01). No other open pull request changes this roadmap and none drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder has no changed passage; largest share [ShortProof], as in the previous reviews; no layer added, removed or reordered since `9b3fcb6`, so the arrangement was not compared again. The contents of [ShortProof] were not opened this round.

Research link: Layer 8 identifies the roadmap's cohomology with torsion étale cohomology through the v- and arc-descent of Bhatt–Mathew (2021, Proposition 5.2, Theorem 5.4), and reads Layers 4–7 as proper and smooth base change (SGA 4) and the holomorphic Lefschetz formula (Atiyah–Bott 1968), used in the ShortGRH route to Galois representations. Rests on the README's purpose and BM21 pp. 37–38.

## Not verifiable

- The pull request the description names as a prerequisite (#3225) is open and was not read; neither this head nor `main` contains an `exclude_layers` key, so the sentences on it and on the umbrella counts were not checked.
- The seeded sample: no sampled section falls in a changed passage, so no source locator was reopened; Stacks Project, Tag 09YQ, and Atiyah–Bott II Theorem 4.12 remain as in the previous reviews.

## Source issues

- none

## For the human reviewers

- The description states a merge order, "#3225 → this pull request", for an `exclude_layers` key that neither this head nor `main` contains; #3225 is open. Whether to hold this merge for that change is a maintainer's decision.
- The source with the largest share of locators is [ShortProof], a public formal-proof repository (`grh` of `lsernau/grh-lean` at `72fead1`), not a refereed text; it was not reopened this round.

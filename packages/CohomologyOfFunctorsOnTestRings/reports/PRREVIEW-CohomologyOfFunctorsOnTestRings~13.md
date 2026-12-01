# Review of CohomologyOfFunctorsOnTestRings (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/CohomologyOfFunctorsOnTestRings/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 lines changed in this folder since `c985849`, and of the pull request's title and description as they now stand. The description's sentences on this roadmap agree with this head, and the omission the previous review pointed out (the citation of the layer added to PadicComparisonForFunctorCohomology) is now stated. No finding, no small correction, one format note carried over, not blocking. One question on a count in the part of the description that was not read, and the merge order the description states is left to the humans.

## N01 — The route of 8.1 (a) re-argues that `A_𝔭` is henselian; ArcTopologyAndDescent §6.1 states it

Carried from the previous reviews, unchanged at this head (README, proof route of 8.1, lines 1623–1626). The route could cite ArcTopologyAndDescent §6.1 for strict henselianity of the localisations of an aic valuation domain and keep its own argument for the passage from the local rings to a section over `Spec A`.

## Questions for the author

- Does the description still say that five `Suggested.lean` files change? The previous review recorded that sentence. At this head seven differ from `main`: the renaming commit `11fa869` also changed `CongruencesOfTwistedThetaLifts/Suggested.lean` (1 line) and `ThetaFunctionsAndUnitsOfCMLattices/Suggested.lean` (4 lines), which were unchanged at `c985849`. The sentence lies in the part of the description not available to this review, so it could not be checked; if it stands, "seven" would be right. This folder's `Suggested.lean` is not among them.

## Previous findings

The previous review, of `c985849`, had no finding; its two remarks are accounted for here.

- C01 — repaired: the bullet now ends "The paragraph *In standard terms* of its 7.5 also cites the layer this pull request adds to PadicComparisonForFunctorCohomology (Layer 8; §§8.1 …" (the text available to this review stops there).
- N01 — not repaired: the route of 8.1 (a) still derives henselianity of `A_𝔭` from the splitting of monic polynomials, without citing ArcTopologyAndDescent §6.1. Written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 8.9 (a), cited by the description's "local terms of the Woods Hole formula" | `A = diag(2, 3)`, `h = 0, 1, 2, 3` | `det(1 − tA) = 1 − 5t + 6t²`, `det(1 − A) = 2`. Left: `1/2, −5/2, 3, 0`. Right `(−1)^h tr(⋀^h A)/2`: `1/2, −5/2, 3, 0` | agree, vanishing above the dimension included |
| 8.9 (b), (c) with the paragraph *In standard terms* of 7.5 (the passage of the repaired C01) | `Y = ℙ¹`, `u(z) = 3z`, fixed points `0`, `∞`, `du = 3`, `1/3`; `h = 0, 1` | `h = 0`: `1/(1−3) + 1/(1−⅓) = 1`; `Σ_q (−1)^q tr(u*｜H^q(𝒪)) = 1`. `h = 1`: `−3/(−2) + (−⅓)/(⅔) = 1`; `(−1)·(−tr(u*｜H¹(Ω¹))) = 1` | agree, sign `(−1)^h` included |
| 8.3, the vanishing of `lim_k M[ℓ^k]` (description: "when the groups modulo `ℓ` are finite") | `M = ℤ_ℓ`, `ℤ/ℓ`; control `M = ℚ_ℓ/ℤ_ℓ` | `ℤ_ℓ`: `M[ℓ^k] = 0`, `lim M/ℓ^k = ℤ_ℓ`. `ℤ/ℓ`: transitions `·ℓ = 0`, limit `0`. `ℚ_ℓ/ℤ_ℓ` (not derived complete): limit `ℤ_ℓ ≠ 0` | holds; derived completeness (3.4 (b)) is what the route uses |
| Description, counts and suppliers | all READMEs of `TauCetiRoadmap/ShortGRH/` at head and at `30bd232`; *Needs:* lines of this README | 22 folders with a last layer "Comparison with the standard theory", 122 sections in them; 243 line-initial paragraphs *In standard terms* (0 at the base); six roadmaps new on *Needs:* lines, in Layer 8 only, sections as listed; ArcTopologyAndDescent §3.10 new | description agrees with the head |

The rows of the previous reviews stand for the untouched statements, as in the review of `c985849`.

- The change since `c985849`: 0 lines in this folder; 8 files outside it, all in the family (132 insertions, 123 deletions): the renamings in four siblings, an *Origin* line of PadicComparisonForFunctorCohomology 5.5, and the family's index. None changes a line that names this roadmap.
- Description against the head: the bullet on Layer 8 (8.1–8.9) matches the layer's own statements and hypotheses (quasi-compact quasi-separated schemes and torsion coefficients in 8.2; finiteness modulo `ℓ` in 8.3; separated smooth of finite type over a field in 8.4). The supplier sentence matches the *Needs:* lines of 8.1–8.9 section by section; none of the six names stands on a *Needs:* line of Layers 1–7. This folder against `main`: 547 insertions, 46 deletions, 0 headings removed, 10 added, the 7 layers of `30bd232` kept under their ids, Layer 8 added, `Suggested.lean` unchanged. The pull request touches 30 files, all in `TauCetiRoadmap/ShortGRH/`: 22 roadmap folders and the family's index.
- Sibling citations of this roadmap resolved at this head: AbelianSchemesWithThetaStructuresAndTheirCohomology (Layer 8 at lines 132, 2569; §8.3 on the *Needs:* line at 2594), PadicComparisonForFunctorCohomology (Layer 8, §§8.2, 8.3; *Needs:* line at 1293), GaloisRepresentationsOfUnitaryEigenforms (line 31). All exist here under those numbers.
- Citations by this README of sections this pull request adds to siblings: one, PadicComparisonForFunctorCohomology Layer 8, §§8.1 (c), 8.2 (README lines 1590–1591); both opened at this head (lines 1284 and 1297 of that README).
- Library declarations opened at the pin: none (the change names none).
- Automatic checks: all passed at this head; a run against `main` lists only the sibling folders' files, which are the pull request's own. Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` is silent, exit 0; the file (37 lines) declares nothing and has no `set_option` and no `sorry`, so no one-tactic probe and no `#check` comparison applies.
- Overlap check: read PadicComparisonForFunctorCohomology, ArcTopologyAndDescent, ClassicalAdicEtaleCohomology (scopes as in the previous review; nothing in this folder changed); shared: the identification of `Vⁿ` with `ℓ`-adic étale cohomology, owned here (8.3) and consumed by PadicComparisonForFunctorCohomology §8.1; strict henselianity of aic valuation rings, owned by ArcTopologyAndDescent §6.1 (N01). No other open pull request changes this roadmap and none drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder has no changed passage; largest share [ShortProof], as in the previous reviews; no layer added, removed or reordered since `c985849`, so the arrangement was not compared again. The contents of [ShortProof] were not opened this round.

Research link: Layer 8 identifies the roadmap's cohomology with torsion étale cohomology through the v- and arc-descent of Bhatt–Mathew (2021, Proposition 5.2, Theorem 5.4), and reads Layers 4–7 as proper and smooth base change (SGA 4) and the holomorphic Lefschetz formula (Atiyah–Bott 1968), used in the ShortGRH route to Galois representations. Rests on the README's purpose and BM21 pp. 37–38.

## Not verifiable

- The description is longer than the text available to this review, which stops inside the bullet on this roadmap; what follows (the remaining bullets, the count of `Suggested.lean` files, **Follow-ups**, the merge order) was not checked.
- The pull request the description named as a prerequisite (#3225) was not read.
- The seeded sample: no sampled section falls in a changed passage, so no source locator was reopened; Stacks Project, Tag 09YQ, and Atiyah–Bott II Theorem 4.12 remain as in the previous reviews.

## Source issues

- none

## For the human reviewers

- The previous review recorded that the description states a merge order, "#3225 → this pull request", for an `exclude_layers` key that neither this head nor `main` contains. Whether to hold this merge for that change is a maintainer's decision.
- The source with the largest share of locators is [ShortProof], a public formal-proof repository (`grh` of `lsernau/grh-lean` at `72fead1`), not a refereed text; it was not reopened this round.

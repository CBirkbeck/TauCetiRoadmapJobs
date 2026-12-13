# Review of GL2ModularityLifting (pull request #5277 at dee488e)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder has not changed since `17a0a45`, so the round read the pull request's title and description against this head. Every sentence of the description that concerns this roadmap (the closing of `gap:totally-real-weight-two-lifting` through §5.19, the table row for §§5.19–5.22, the "Notes for review" bullet on those sections, and the citations of §5.3) agrees with the README and with EllipticCurveModularityTotallyReal §§2.2, 2.4 and 2.5 as they stand; the title's count of 47 was recomputed. There are no findings, no small corrections and no format notes, and nothing is left for a human to decide beyond the two deferred findings already on record.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- none: the previous report, of `17a0a45`, raised no finding, small correction or format note; its two earlier points (R01, C01) were recorded there as repaired and the passages are unchanged.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Description: §5.19 holds for `p>2`, `ρ̄` modular, irreducible over `F(ζ_p)`; at `p=5` projective image neither `PSL₂(𝔽₅)` nor `PGL₂(𝔽₅)` | `ρ̄(G_F)=GL₂(𝔽₅)`; image of determinant ±1 with `√5∈F` | README §5.19: same hypotheses; first image projects to `PGL₂(𝔽₅)` (order 120), second to `PSL₂(𝔽₅)` (240/4=60): both excluded on each side | agree | none |
| Description: an `𝔽₅`-model with cyclotomic determinant gives Kisin's condition, not the lifts of §5.21 | projective image `S₅` | `S₅^{ab}` of order 2, so no cyclic quotient of order 4; `[F(ζ₅):F]=4`; `ζ₅` outside the projective kernel field; §5.19 says the same | agree | none |
| Description: §5.22 over every finite `K/ℚ_p`, LocalGaloisDeformationRings §§5.6, 8.13 only for unramified K | `K=ℚ_p(ζ_p)`, p odd; `K=ℚ_p`, `μ=1` | ω trivial on `G_K`, scalar `ρ̄` possible (ramification index `p−1`); cocycle rank `2+1=3`, dimension `3+1=4`; README §5.22 identical | agree | none |
| Description: §5.20 allows p ramified in F and D ramified above p | `F=ℚ(√5)`, `p=5` | 5 ramifies, `[F(ζ₅):F]=2`; README §5.20 states Σ "may contain places above p" | agree | none |
| Description: §5.21's proof uses potential modularity and Barnet-Lamb–Gee–Geraghty's lifts, stated by no earlier roadmap | README §5.21 route; its needs line | route names Theorem A and "potential modularity over a totally real field"; the needs line cites no section for either (the deferred D01) | description states the open point truthfully | none |
| Description: soluble `K′` from §5.3 over which the finite-image lift is unramified above 3 | ρ of finite image, `L_v` the local field cut out by `ρ|G_{K_v}` | §5.3: `F′_w ≅ L_v` for `w|v∈S`, so `ρ|G_{F′_w}` trivial, hence unramified; linear disjointness keeps `ρ(G_{K′})=ρ(G_K)` | §5.3 covers the use | none |
| Title and description: 47 declarations closed, 8 consumers, 35 units in 16 suppliers, 24 READMEs and four Lean files | recount at this head against the merge base | gap tokens removed per consumer 12+2+13+3+3+4+8+2 = 47 in 8 READMEs; table rows 16, units 1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1 = 35; diffstat 24 READMEs, 4 Lean files; 25+4+1+17 = 47 | agree | none |

The rows for the untouched statements stand as in the previous review, of `17a0a45`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section of this folder changed) | description: EllipticCurveModularityTotallyReal §2.2 | yes | yes: applies §5.19 for ℓ ≠ 5 and under (a); states (b) itself with the witness, the twist by characters of order 5 and a further soluble base change | as the description says |
| (no section of this folder changed) | description: EllipticCurveModularityTotallyReal §§2.4, 2.5 | yes | yes: §2.4 takes `K′` from §5.3, passes through Wiles' Λ-adic family and descends; §2.5 applies (b) with a switch curve close to `(E, id)` | as the description says |
| (no section of this folder changed) | description: LocalGaloisDeformationRings §§4.16, 5.6, 8.13 | yes | §4.16 is on the base and at this head (trivial residual data over a field containing `ζ_p`); §§5.6 and 8.13 exist under the titles the README relies on | none |

- Pull request text: the title, the "What this does" sentences on `gap:totally-real-weight-two-lifting` and on §5.3, the "New units" row, the "Notes for review" bullet "GL2ModularityLifting §§5.19–5.22" and the shared-folder line were each read in the live description against §§5.3 and 5.19–5.22 and the Layer 5 dependencies at this head; none is contradicted and no change to this folder is left unstated (the added dependency, consumer, supplier-use and reference lines fall under the description's "entries added to their own lists").
- Folder change against the base, re-read: 4 headings added (§§5.19–5.22), none removed; 13 layers at the merge base and at the head; no Lean declaration added, removed or restated.
- Seeded sample: the folder has no changed passage, so none of the fifteen targets falls in one; §5.22, which the description cites, was compared with the description as above (its source locators stand as read in the previous review).
- Library declarations opened at the pin: `TauCeti.ClassFieldTheory.eulerCharacteristic_mixed` (TauCeti/NumberTheory/ClassFieldTheory/Local/EulerCharacteristic/Theorem.lean) and `TauCeti.ClassFieldTheory.tateDualityPairing_perfect_mixed` (TauCeti/NumberTheory/ClassFieldTheory/Local/Duality/Perfect.lean), the two that §5.22 names; both present.
- Dependency check: `depcheck: 35 roadmaps, 163 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- The worker's automatic checks all pass on this head. `lake env lean` on `Suggested.lean`: one `sorry` warning (line 46) and nothing else.
- Files changed outside the folder since `17a0a45`: the READMEs of ArithmeticKTheoryPartII and EllipticCurveModularityTotallyReal, both folders of this pull request with reviews of their own; the passages of the second that cite this roadmap were read as in the table.

Overlap check: read ClassicalSerreModularity, SerreModularityByCompatibleSystems, CompletedCohomologyAndLocalGlobalCompatibility, PotentialModularityAndCompatibleSystems and PotentialAutomorphyInfrastructurePartII as in the previous review; nothing shared, the folder being unchanged. The one other open pull request that changes this folder merges cleanly with this one, and the description's shared-folder line names it.

Source independence: changed passages only: none changed, so 0 passages compared; no layer is added, removed or reordered, so the contents were not compared; the largest share of the locators is kw2, as in the earlier reviews.

Research link: Layers 1–6 are the lifting theorems of Khare–Wintenberger (2009) and Kisin (2009) behind Serre's conjecture. §§5.19–5.22 are Breuil–Diamond's (2014) weight-two theorem with Gee–Kisin's (2014) prescribed-component lifts, which Freitas–Le Hung–Siksek (2015) use for elliptic curves over real quadratic fields. Rests on the README and on the texts read.

## Not verifiable

- Kisin's *Moduli of finite flat group schemes, and modularity* ((3.1.1)–(3.4.11), cited by §5.20) is an author DVI file that the sources service cannot read; nothing read this round rests on it.
- The description's counts for folders other than this one (the 13 declarations that stay, the "8 more" paragraph, the nine corrected supplier sentences) were not recounted here; they belong to the reviews of those folders.

## Source issues

- none

## For the human reviewers

- none

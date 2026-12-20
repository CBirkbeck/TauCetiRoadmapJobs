# Review of TensorProductAlgebrasAndKnotHomology (pull request #4041 at 7ee9bcf)

**Verdict:** accepted

**Summary.** Accepted: the finding of the previous review is repaired and no new one arises. Layer 10 now states the identification of `T̃^λ(ν)` with the reduced quotient `W̄^ϑ_B` of the weighted KLR algebra on one loading for each Stendhal word, says that this is Morita equivalent and in general not isomorphic to `W̄^ϑ(ν̃)` of GeometricKLRAlgebras, and carries the `sl₃` instance as a Check; the ghost convention and the order of the red strands now agree with GeometricKLRAlgebras §7.1; 9.3 lists 9.4 among its needs; the description states the change to Layer 10. There are no small corrections and no format notes; two points remain for the human reviewers.

## Previous findings

- R01 — repaired: Layer 10 reads "Prove, as part of this item, the identification `T̃^λ(ν) ≅ W̄^ϑ_B` with the reduced quotient of the weighted KLR algebra on `B`", `B` one generic loading for each Stendhal word; Morita equivalence with `W̄^ϑ(ν̃)` by GeometricKLRAlgebras §7.3; §§7.1–7.4 on the needs.
- C01 — repaired: "A black `i`-strand at `x` carries its ghost for such an arrow at `x + ϑ_r` … where it passes `x₀ − ϑ_r`, and these positions carry `λ₁, …, λ_ℓ` from left to right", with `ϑ₁ > ⋯ > ϑ_ℓ`.
- C02 — repaired: 9.3 says "The route passes through parabolic category `O` by 9.4", takes Koszulity "from Webster, Prop. 9.14 (stated in 9.4)", and its needs read "Layers 6–8; 9.4; … BGGCategoryO §§6.3, 7.5."
- C03 — repaired: the description now says Layer 10 "proves the identification of `T̃^λ(ν)` with the reduced quotient of the weighted KLR algebra on the loadings of the Stendhal words, which is Morita equivalent to GeometricKLRAlgebras' `W̄^ϑ(ν̃)`."

## Verified sound

| Statement | Instances tried | README side | Computed, library or source side | Result |
| --- | --- | --- | --- | --- |
| Layer 10: `T̃^λ(ν) ≅ W̄^ϑ_B` | `sl₃`, `λ = (ωᵢ)`, `ν = αⱼ`; `A₁ × A₁`, one red, `ν = αᵢ + αⱼ` | isomorphism; idempotents indexed by Stendhal words | `B` has 2 loadings, rank over `𝕜[y]` 4 = 4 (`M₂(𝕜[y])`); 6 loadings against 6 Stendhal words | agree |
| Layer 10: `W̄^ϑ_B` Morita equivalent, not isomorphic, to `W̄^ϑ(ν̃)` | same `sl₃` instance; a generic loading with a black point on `x₀ − ϑ_r`, `λ_r(i) = 0` | every generic loading equivalent to one in `B`; ranks 4 and 1 | no hyperplane for content `α₀ + αⱼ`: one class, `𝕜[y₀, y_j]/(y₀)` of rank 1; perturbed loading has a Stendhal word; `y₀` commutes with all crossings (one `0`-strand) | agree |
| Layer 10: ghosts and the order of the reds | arrows `0 → i`, `h(e) = i`; `ϑ₁ > ϑ₂` | ghost at `x + ϑ_r`; reds at `x₀ − ϑ_r` read `λ₁, λ₂` | GeometricKLRAlgebras §7.1: ghost of the point labelled `h(e)`, `ϑ_e` to its right; `x₀ − ϑ₁ < x₀ − ϑ₂` | agree |
| Layer 10: `ϑ` as a tensor product weighting | reversed sequence `μ_s = λ_{ℓ+1−s}` | "tensor product weighting of §7.4 for `(λ_ℓ, …, λ₁)`" | §7.4: weights increasing along the factors; `μ₁ = λ_ℓ` gets `ϑ_ℓ`, the least | agree |
| Layer 10: red-black bigon | merged arrow `0 → i` of the factor `λ_r`, `Q = (u − v)^{λ_r(i)}` | red-black relations once the dot is `0` | §7.1 relation (2): `Q_e(y_n, y_0) = (y_n − y₀)^{λ_r(i)} ↦ y_n^{λ_r(i)}`; `λ_r(j) = 0` gives `1` | agree |
| 9.3: route through 9.4 | Mackaay–Webster Lemma 4.11, Thm. 3.29 | Cor. 9.10 and parabolic–singular duality; Prop. 9.14; t-exactness from Koszul duality of Zuckerman, inclusion and translation functors | proof of Lemma 4.11 uses Webster 9.10 and BGS duality; proof of Thm. 3.29 uses Webster 9.14 and duality with projective functors; BGGCategoryO §§6.3, 7.5 state both | agree |
| Needs of 9.3, 9.4, Layer 10 | the three lines | 9.3 → Layers 6–8, 9.4; 9.4 → Layers 4–8; Layer 10 → Layers 0, 3, 4, 1.1, 1.3 | 9.4 does not reach 9.3; no section reached from itself | no cycle |
| 9.4 without Enright–Shelton and `gl_{n|m}` | every mention in the README | listed among the subjects not specified; no supplier "not yet written" remains | Prop. 9.20 and Brundan–Losev–Webster occur only in that list and in References; needs of 9.4 name only existing roadmaps | agree |

The rows for the untouched statements stand as in the previous review, of `83e7589`.

- Source locators checked against the text: Webster, *Weighted KLR algebras* (arXiv v4), §3.2 and Thm. 3.5 with its proof (WebsterWeighted lines 972–1002); Mackaay–Webster, Thm. 3.29 with its proof and Lemma 4.11 with its proof (MackaayWebster lines 1766–1772, 2041–2064). The seeded sample falls in the changed passages only at 9.4, whose remaining locators are unchanged.
- Cross-roadmap citations resolved: GeometricKLRAlgebras (main) §§7.1, 7.2, 7.3, 7.4, 8.4; BGGCategoryO (open, new roadmap) §§6.3, 7.5; the unchanged citations of 9.3 and 9.4 were resolved in the previous review.
- Dependency check: `depcheck: 53 roadmaps, 180 edges, 0 problem(s)`; no upward or cyclic supplier.
- Section check: not available in this checkout; the worker's run reports no cycle at this head, only the unresolved lines set aside below.
- Elaboration: `lake env lean` on `TauCetiRoadmap/TensorProductAlgebrasAndKnotHomology/Suggested.lean` gives eight `sorry` warnings and nothing else; the file is unchanged since the previous review.
- The pull request changes nothing outside the folder.
- The pull request's text: title, summary block and prose read against this head; no sentence is contradicted and no change of this round is left unstated.

Overlap check: read TwoKacMoodyAlgebras, GeometricKLRAlgebras, KLRAlgebras (main), CyclotomicHeckeAlgebras, KhovanovArcAlgebras (open); weighted KLR algebras on a set of loadings, their reduced quotients and their geometric realization are owned by GeometricKLRAlgebras, whose §8.4 leaves the identification with `T̃^λ` to this roadmap; nothing owned twice.

Source independence: changed passages only: 2 passages compared with 2 sources (*Weighted KLR algebras*, §3.2 and proof of Thm. 3.5; Mackaay–Webster, proofs of Lemma 4.11 and Thm. 3.29), none shared beyond the formulas and a phrase of eight words the mathematics forces; largest share Webster's memoir, about 135 of 192 locators as counted earlier (not recounted); no layer added, removed or reordered, so the arrangement stands as compared before: independent.

Research link: the headline targets are Webster's categorification of Reshetikhin–Turaev invariants (Webster, Mem. AMS 2017) and Losev–Webster's uniqueness theorem (Selecta 2015), used by Brundan–Losev–Webster (IMRN 2017) for super category `O` and by Mackaay–Webster (Adv. Math. 2018) to compare type A homologies; rests on the README's references and the texts read.

Scope: mainstream mathematics — representation theory and knot homology; Webster, Mem. Amer. Math. Soc. 250 (2017), Losev–Webster, Selecta Math. 21 (2015), Mackaay–Webster, Adv. Math. 330 (2018), verified in Crossref; the added target is Webster, Doc. Math. 24 (2019), Thm. 3.5 (DOI record); no cited author is the pull request author.

## Not verifiable

- Lusztig, *Introduction to quantum groups*, 27.3.1–27.3.2 (0.3, Layer 10): no legal copy read; untouched this round.
- Mackaay–Webster, Thm. 5.10 (9.3): its regrading formula was not compared with the README's; untouched this round.
- Backelin's theorem and the Koszul duality of Zuckerman and translation functors were read only as BGGCategoryO §7.5 states them, not in the primary sources.
- The public formalization named under Provenance was not compared with `Suggested.lean`.
- The section check could not be run in this checkout, which lacks its script.

Automatic checks set aside as false positives: the section check's lines that TwoKacMoodyAlgebras, EquivariantGlNLinkHomology and GeometricKLRAlgebras name no roadmap (all three are on main with the cited sections; the branch's tree predates them), and that KhovanovArcAlgebras, GlNLinkHomologyFunctoriality and CyclotomicHeckeAlgebras name no roadmap (new roadmaps in open pull requests, which the description lists as suppliers that merge first).

## Source issues

- **Gap** in WebsterWeighted at Theorem 3.5: the source says the unreduced tensor product algebra is the reduced quotient of the weighted algebra, which Def. 2.13 builds on one loading per equivalence class; it should be the algebra on one loading per Stendhal word, Morita equivalent to that one; affects a stated result.
- **Misprint** in WebsterWeighted at Theorem 3.5 against §3.1: the source says the red strands replace the ghosts of the strand labelled 0, while §3.1 orients the new edges from 0, so that by Def. 2.1 the ghosts belong to the other strands; it should be new edges oriented into 0, or weights of opposite sign; affects nothing.

## For the human reviewers

- Scope of supply: 9.3 and 9.4 rest on BGGCategoryO and CyclotomicHeckeAlgebras, and 9.2–9.3 on KhovanovArcAlgebras and GlNLinkHomologyFunctoriality, all still open pull requests that the description lists as merging first.
- Licence: the Provenance section names a public Apache-2.0 formalization, `apellis/categorification-lean`, with `Stendhal.TensorProductAlgebra`; `Suggested.lean` declares `TensorProductAlgebra` by a `RingQuot` presentation. The two were not compared.

# Review of TensorProductAlgebrasAndKnotHomology (pull request #4041 at 83e7589)

**Verdict:** needs changes

**Summary.** Needs changes, for one point of mathematics in the passage this round added to Layer 10: the identification `T̃^λ(ν) ≅ W̄^ϑ(ν̃)` it asks to prove is false for the algebra `W̄^ϑ(ν̃)` that GeometricKLRAlgebras defines (one loading for each equivalence class), which is only Morita equivalent to `T̃^λ(ν)`; for `sl₃`, `λ = (ω₁)`, `ν = α₂` the two have ranks 4 and 1 over `k[y]`. The repair is one clause. The finding of the previous review (the two cycles among the needs) and its two format notes are repaired correctly, and the new citations of BGGCategoryO, CyclotomicHeckeAlgebras and GeometricKLRAlgebras all resolve. There are three small corrections, none blocking; two points remain for the human reviewers.

## R01 (P2) — The identification `T̃^λ(ν) ≅ W̄^ϑ(ν̃)` of Layer 10 fails for the reduced quotient GeometricKLRAlgebras defines: the two algebras are Morita equivalent, not isomorphic

An implementer asked to "Prove, as part of this item, the identification `T̃^λ(ν) ≅ W̄^ϑ(ν̃)`" (Layer 10, line 906), by a map that carries the diagram basis "bijectively onto the basis of 1.3" (lines 911–914), is asked for an isomorphism that does not exist.

How I know. GeometricKLRAlgebras §7.3 builds `W^ϑ(ν)` "on a set `B(ν)` of generic representatives" of the equivalence classes of loadings (Webster, *Weighted KLR algebras*, Def. 2.13), and §§7.4 and 8.4 take the reduced quotient of that algebra. The classes are the components of the complement of the hyperplanes `x_m^{(t(e))} − x_n^{(h(e))} = ϑ_e`, one for each arrow `e` and each pair of points labelled by its ends (Prop. 2.12), so two black points whose labels are joined by no arrow may be exchanged inside a class, and a black point whose label `i` has `λ_r(i) = 0` may pass the `r`-th red position. `T̃^λ(ν)` has an idempotent `e(w)` for every Stendhal word. Two instances:

- `sl₃`, `λ = (ω₁)`, `ν = α₂`: no arrow joins `0` to `2`, so there is one class of loadings, `W^ϑ(ν̃) = k[y₂, y₀]` and `W̄^ϑ(ν̃) = k[y]`, commutative of rank 1 over `k[y]`. By the Check of 1.3, `T̃^λ(α₂)` has the basis `y^a e(1, 2)`, `y^a e(2, 1)`, `σ₁y^a e(1, 2)`, `σ₁y^a e(2, 1)`: rank 4 over `k[y]`, and it is the matrix algebra `M₂(k[y])`, the red-black bigon costing `y⁰ = 1`.
- `A₁ × A₁`, one red strand with `λ₁(i), λ₁(j) > 0`, `ν = αᵢ + αⱼ`: two hyperplanes in `ℝ³` give 4 classes; there are 6 Stendhal words, hence 6 orthogonal nonzero idempotents in `T̃^λ(ν)` against 4 in `W̄^ϑ(ν̃)`.

Webster's Thm. 3.5 is stated after the convention that equivalent loadings are not distinguished (the paragraph after Def. 2.13), so the source supports the statement only for a suitable set of loadings.

The smallest change. State the identification for the set `B` of loadings with one loading for each Stendhal word of `ν` (the black points in the order of the word, placed between the red positions): `T̃^λ(ν) ≅ W̄^ϑ_B`, the reduced quotient of the weighted KLR algebra on `B`. `B` contains a representative of every class, so `W̄^ϑ_B` is Morita equivalent to `W̄^ϑ(ν̃)` by a graded equivalence compatible with the duality (GeometricKLRAlgebras §7.3, Webster Prop. 2.11), which carries the Ext description, Verdier duality and mixedness of GeometricKLRAlgebras §8.4 across; add GeometricKLRAlgebras §7.3 to the `*Needs:*` line of Layer 10, and write "the reduced quotient of a weighted KLR algebra on the loadings of the Stendhal words" in the sentence of Scope and ownership (line 936). With `B` in place the sentence on bases is right: the basis elements of `W^ϑ_B` with no dot on the strand labelled `0` map bijectively onto the basis of 1.3.

## C01 — The route of that identification speaks of the ghosts of the strand labelled `0`, which that strand does not have in the supplier's convention, and the order of the red strands comes out reversed

The route (lines 908–911) turns "the ghosts of the strand labelled `0` into red strands". In GeometricKLRAlgebras §7.1 the ghost for an arrow `e` belongs to the strand labelled `h(e)`, and the new arrows of §7.4 run `0 → i`, so the ghosts are those of the black strands and the strand labelled `0` has none. Read in that convention, a black `i`-strand at `x` has its ghost for a new arrow of weight `ϖ_j` at `x + ϖ_j`, so it lies left of the `j`-th red position exactly when `x < x₀ − ϖ_j`: the red strands sit at `x₀ − ϖ_j`, and for `ϖ₁ < ⋯ < ϖ_ℓ` they read `λ_ℓ, …, λ₁` from left to right. Webster's statement of Thm. 3.5 has the same slip against his own §3.1 (under Source issues). Would the route say which it means: either the new arrows reversed by the isomorphism of GeometricKLRAlgebras §7.1 (Webster Prop. 2.5), so that the strand labelled `0` carries the ghosts at `x₀ + ϖ_j`, or the red positions `x₀ − ϖ_j` with the weights taken in decreasing order.

## C02 — The Koszulity item of 9.3 uses the equivalence of 9.4, which its `*Needs:*` line does not list

The item now reads "by the route of Mackaay–Webster, Thm. 3.29, from the Koszulity of the integral blocks of parabolic category `O` (BGGCategoryO §7.5)" (lines 826–827), and the line of needs adds BGGCategoryO §7.5 alone. The proof of Mackaay–Webster, Thm. 3.29, takes Koszulity from Webster, Prop. 9.14, that is, from the graded equivalence of `T^λ`-mod with a sum of blocks of `O^𝔭` (Webster, Cor. 9.10 and Cor. 9.15), which is 9.4; Koszulity of the blocks alone says nothing about `T^λ`. Add 9.4 to the `*Needs:*` line of 9.3 (9.4 needs Layers 4–8 only, so no cycle arises), or move the item to 9.4, which already states Prop. 9.14.

## C03 — The description does not say that Layer 10 now takes its geometric input from GeometricKLRAlgebras and proves the comparison with weighted KLR algebras

The description lists the suppliers of 9.3 and 9.4 but is silent on the change of this round to Layer 10: the roadmap "not yet written" on geometric KLR algebras is replaced by GeometricKLRAlgebras §§7.2, 7.4 and 8.2–8.4 (on main), and Layer 10 gains a target, the identification of `T̃^λ` with a reduced quotient of a weighted KLR algebra (Webster, *Weighted KLR algebras*, Thm. 3.5). One sentence after the paragraph on Layer 9.4 would do, for instance: "For the canonical bases of Layer 10 the geometric realization of weighted KLR algebras and its mixedness come from GeometricKLRAlgebras §§7–8 on main, and Layer 10 proves the identification of `T̃^λ` with the reduced weighted KLR algebra through which they apply."

## Previous findings

- R01 — repaired: 1.3 reads "*Needs:* 1.1; KLRAlgebras Layer 2 …", the graded rank is an item of 1.2, and 0.3 ends "QuantumGroupsAtRootsOfUnity §§2.1, 6.2." with "Layer 10 proves that they do …" as prose outside the needs.
- N01 — repaired: `isIdempotentElem_cyclotomicBlockIdempotent` has the docstring "The block idempotent `e(ν)` is idempotent, so that its corner `R^Λ(ν) = e(ν) R^Λ_n e(ν)` is defined (README §1.4)."
- N02 — repaired: the route of 1.3 now passes from the red-first elements to arbitrary words "up to diagrams with fewer crossings (Webster, Lemma 4.17), so its coefficient vanishes", which is the argument of the source.

## Verified sound

| Statement | Instances tried | README side | Computed, library or source side | Result |
| --- | --- | --- | --- | --- |
| Layer 10: `T̃^λ(ν) ≅ W̄^ϑ(ν̃)` | `sl₃`, `λ = (ω₁)`, `ν = α₂`; `A₁ × A₁`, one red, `ν = αᵢ + αⱼ` | isomorphism, bases in bijection | rank over `k[y]`: 4 (`M₂(k[y])`) against 1 (`k[y]`); idempotents: 6 Stendhal words against 4 classes of loadings | fails; R01 |
| Layer 10: ghosts and the order of the reds | arrows `0 → i`, weights `ϖ₁ < ϖ₂` | ghosts of the `0`-strand become reds `λ₁, λ₂` | ghost of an `i`-strand at `x + ϖ_j`; reds at `x₀ − ϖ_j`, so `λ₂` left of `λ₁` | convention slip; C01 |
| Layer 10: the dot on the `0`-strand | one strand labelled `0`; bigon with `Q = (u − v)^{λ_j(i)}` | reduced quotient spanned by basis elements without that dot; red-black relation up to sign | `y₀` commutes with every crossing (no second `0`-strand), ideal `y₀W`; `(y_k − y₀)^{λ_j(i)} ↦ y_k^{λ_j(i)}`, triple point `Σ y_k^a y_{k+1}^b` | agree |
| 1.3 route: independence over a field | fixed top and bottom words; Bruhat-maximal `w` | red-first elements independent by Cor. 4.15; `ψ_w y^a ↦ ψ_{w,0} y^{a+b}` modulo fewer crossings | Webster Cor. 4.15 (`℘_ν` injective), Lemma 4.17, proof of Prop. 4.16: coefficient `m` of `ψ_{w,0}y^{a+b}e(i, 0)` forces `m = 0`; `a ↦ a + b` injective | agree |
| 1.2: graded rank of `T̃^λ(ν)` | `ν = αᵢ`, `λ = (λ₁)` | read off from the homogeneous basis of 1.3 | degrees `2dᵢa` and `2dᵢa + dᵢλ₁(i)`: `2(1 + q^{dᵢλ₁(i)})/(1 − q^{2dᵢ})` | agree |
| Needs of 0.3, 1.2, 1.3, Layer 10 | the four lines | 1.2 → 1.1, 1.3; 1.3 → 1.1; 0.3 → 0.1, 0.2; Layer 10 → Layers 0, 3, 4, 1.1, 1.3 | no section is reached from itself | no cycle |
| 9.3: Koszulity of `T^λ` | Mackaay–Webster Thm. 3.29 | from Koszulity of blocks of `O^𝔭`, BGGCategoryO §7.5 | proof cites Webster Prop. 9.14, which needs the equivalence of 9.4; BGGCategoryO §7.5 has Backelin's theorem for integral blocks | true; need of 9.4 unlisted, C02 |
| 9.4: what BGGCategoryO and CyclotomicHeckeAlgebras supply | each cited section | blocks, parabolic Vermas, Zuckerman, translation, projective, twisting functors, Koszul gradings; Brundan–Kleshchev and its grading | BGGCategoryO §§0.1, 2.1, 3.1, 3.3, 3.4, 6.2, 7.1–7.5 and its scope (no `gl(m|n)`, no Enright–Shelton); CyclotomicHeckeAlgebras §§1.3, 1.5 | agree |

The rows for the untouched statements stand as in the previous review, of `909d6ef`.

- Source locators checked against the text: Webster's memoir (arXiv v3), Lemma 4.11, Lemma 4.12, Cor. 4.15, Prop. 4.16 with its proof, Lemma 4.17 (WebsterKnot lines 1857–1985); Webster, *Weighted KLR algebras* (arXiv v4), Def. 2.1, Def. 2.9, Prop. 2.11–2.12, Def. 2.13, Prop. 2.14, §3.1, Thm. 3.5 with its proof, Thm. 3.6, Cor. 4.12 (WebsterWeighted lines 160–169, 380–442, 731–766, 972–1013, 1435–1447); Mackaay–Webster (arXiv v1), Thm. 3.29 and its proof (MackaayWebster lines 1766–1771).
- Cross-roadmap citations resolved: BGGCategoryO (open, new roadmap) §§0.1, 2.1, 3.1, 3.3, 3.4, 6.2, 7.1–7.5; CyclotomicHeckeAlgebras (open, new roadmap) §§1.3, 1.5; GeometricKLRAlgebras (main) §§7.2, 7.4, 8.2–8.4; KLRAlgebras (main) Layer 2 (faithfulness and the basis theorem are its second item). None of the three new suppliers cites this roadmap as a supplier; GeometricKLRAlgebras names it as a consumer of §§8.2–8.4, as the README now says.
- Dependency check: `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`; no upward or cyclic supplier.
- Section check: not available in this checkout; the worker's run of the content repository's check reports no cycle at this head, only the unresolved lines set aside below.
- Elaboration: `lake env lean` on `TauCetiRoadmap/TensorProductAlgebrasAndKnotHomology/Suggested.lean` gives eight `sorry` warnings and nothing else; the one change to the file is the docstring.
- The pull request changes nothing outside the folder; `metadata.toml` is unchanged (`core = true` after `topic = "math.RT"`).
- The pull request's text: title, summary block and prose read against this head; no sentence is contradicted; one change is left unstated (C03).

Overlap check: read TwoKacMoodyAlgebras, GeometricKLRAlgebras, KLRAlgebras (main), CyclotomicHeckeAlgebras, KhovanovArcAlgebras (open); weighted KLR algebras, their reduced quotients and their geometric realization are owned by GeometricKLRAlgebras, whose §8.4 leaves the identification with `T̃^λ` to this roadmap, which now states it; the Brundan–Kleshchev isomorphism is owned by CyclotomicHeckeAlgebras; nothing owned twice.

Source independence: changed passages only: 3 passages compared with 3 sources (Webster's memoir, proof of Prop. 4.16; *Weighted KLR algebras*, proof of Thm. 3.5; Mackaay–Webster, Thm. 3.29), none shared beyond the formulas; largest share Webster's memoir, about 135 of 192 locators as counted in the previous review (not recounted; the change adds a handful); no layer added, removed or reordered, so the arrangement stands as compared before: independent.

Research link: the headline targets are Webster's categorification of Reshetikhin–Turaev invariants (Webster, Mem. AMS 2017) and Losev–Webster's uniqueness theorem (Selecta 2015), used by Brundan–Losev–Webster (IMRN 2017) for super category `O` and by Mackaay–Webster (Adv. Math. 2018) to compare type A homologies; rests on the README's references and the texts read.

Scope: mainstream mathematics — representation theory and knot homology; Webster, Mem. Amer. Math. Soc. 250 (2017), Losev–Webster, Selecta Math. 21 (2015), Mackaay–Webster, Adv. Math. 330 (2018), verified in Crossref; the added target is Webster, Doc. Math. 24 (2019), Thm. 3.5 (DOI record); no cited author is the pull request author.

## Not verifiable

- Lusztig, *Introduction to quantum groups*, 27.3.1–27.3.2 (0.3, Layer 10): no legal copy read; untouched this round.
- Mackaay–Webster, Thm. 5.10 (9.3): its regrading formula was not compared with the README's; untouched this round.
- Backelin's theorem and the Brundan–Kleshchev Main Theorem were read only as BGGCategoryO §7.5 and CyclotomicHeckeAlgebras §1.3 state them, not in the primary sources.
- The public formalization named under Provenance was not compared with `Suggested.lean`.
- The section check could not be run in this checkout, which lacks its script.

Automatic checks set aside as false positives: the section check's lines that TwoKacMoodyAlgebras, EquivariantGlNLinkHomology and GeometricKLRAlgebras name no roadmap (all three are on main with the cited sections; the branch's tree predates them), and that KhovanovArcAlgebras, GlNLinkHomologyFunctoriality and CyclotomicHeckeAlgebras name no roadmap (new roadmaps in open pull requests, which the description lists as suppliers that merge first).

## Source issues

- **Gap** in WebsterWeighted at Theorem 3.5: the source says the unreduced tensor product algebra is the reduced quotient of the weighted algebra, which Def. 2.13 builds on one loading per equivalence class; it should be the algebra on one loading per Stendhal word, Morita equivalent to that one; affects a stated result.
- **Misprint** in WebsterWeighted at Theorem 3.5 against §3.1: the source says the red strands replace the ghosts of the strand labelled 0, while §3.1 orients the new edges from 0, so that by Def. 2.1 the ghosts belong to the other strands; it should be new edges oriented into 0, or weights of opposite sign; affects nothing.

## For the human reviewers

- Scope of supply: 9.4 still rests on one roadmap the README lists as not yet written (category `O` for `gl_{n|m}` and Enright–Shelton functors), and on two suppliers that are open pull requests (BGGCategoryO, CyclotomicHeckeAlgebras); README, "From roadmaps not yet written".
- Licence: the Provenance section names a public Apache-2.0 formalization, `apellis/categorification-lean`, with `Stendhal.TensorProductAlgebra`; `Suggested.lean` declares `TensorProductAlgebra` by a `RingQuot` presentation. The two were not compared.

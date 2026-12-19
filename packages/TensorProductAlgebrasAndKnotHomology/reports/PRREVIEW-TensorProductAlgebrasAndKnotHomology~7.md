# Review of TensorProductAlgebrasAndKnotHomology (pull request #4041 at 909d6ef)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason of build order: the stated needs of the sections contain two cycles (1.2 and 1.3 each need the other; 0.3 needs Layers 3 and 10, which need Layer 0), which the content repository's section check reports as errors, so the roadmap cannot be scheduled or merged as it stands. Both lie in text the earlier reviews passed, and each is repaired by moving one clause. The two small corrections of the previous review (9.4 and 8.1) are repaired correctly, and the mathematics of the changed passages was checked against Losev–Webster, Webster's memoir and the pinned Tau Ceti. Two format notes are carried over; two points remain for the human reviewers.

## R01 (P2) — The stated needs of the sections have two cycles: 1.2 ↔ 1.3, and 0.3 ↔ Layers 3 and 10

The project schedules work section by section from the `*Needs:*` lines, and the content repository's section check treats a cycle among them as an error on a pull request; with these two cycles no order of work exists for Layer 0 and Layer 1, and the check fails.

How I know. In 1.2 the line reads "*Needs:* 1.1 (grading, `★`); 1.3 (the two red strand isomorphisms)" (line 315), and in 1.3 "*Needs:* 1.1, 1.2; KLRAlgebras Layer 2 …" (line 338). In 0.3 the paragraph ends "Layer 3 (the map `η`) and Layer 10 (the basis statement for the `p(w_c)`), forward references" (lines 242–243), while Layer 3 needs "Layers 0–2" (line 453) and Layer 10 "Layers 0, 3, 4" (line 894). Every sentence of a `*Needs:*` paragraph is read as a need, and the words "forward references" do not change that.

The smallest changes, neither touching a statement:

- 1.2 ↔ 1.3. The only thing 1.3 takes from 1.2 is the grading, for the last clause of its Consequences ("and the graded rank of `T̃^λ(ν)` for homogeneous parameters"); the polynomial representation and the basis theorem use 1.1 alone. Move that clause to 1.2, which already needs 1.3, and write the line of 1.3 as "*Needs:* 1.1; KLRAlgebras Layer 2 …". (Or, if 1.3 is to keep the graded rank, move the two red strand items of 1.2 to a new section at the end of Layer 1 that needs 1.1–1.3, and repoint the two citations "1.2 (splitting red strands)" in 4.1–4.2.)
- 0.3. Nothing 0.3 defines uses Layer 3 or Layer 10: `p(w)` is defined in 0.1, and `ψ_λ`, the pre-canonical structures and the two standard bases are stated on `V_𝒜(λ)`. End the `*Needs:*` paragraph after "QuantumGroupsAtRootsOfUnity §§2.1, 6.2" and say the rest as an ordinary sentence outside it, for instance after the Stringy bullet: "That the `p(w_c)` form a basis is proved in Layer 10, where `η` of Layer 3 carries Webster's orthodox structure to this one."

## N01 — One declaration of `Suggested.lean` has no docstring

`isIdempotentElem_cyclotomicBlockIdempotent` (line 354) is proved but still carries no docstring; one line saying that the block idempotent `e(ν)` is idempotent, so that the corner `R^Λ(ν)` is defined, would do.

## N02 — The route of the basis theorem in 1.3 skips the step from the red-first words to all words

The route (lines 329–334) cites Webster's Prop. 4.16 and Cor. 4.15 for linear independence over a field; the passage from the words with all red letters first to arbitrary top and bottom words is Webster's Lemma 4.17. Naming it would make the route complete.

## Previous findings

The review of `89d53f1` had no finding. Its other remarks, at this head:

- C01 (9.4 named the whole parabolic category `O`) — repaired: "this sum of blocks `O^𝔭_n`, for `𝔭 ⊂ gl_N` the block upper-triangular parabolic with blocks of sizes `π₁, …, π_ℓ` … is a tensor product categorification of `⋀^{π₁}ℂ^n ⊗ ⋯ ⊗ ⋀^{π_ℓ}ℂ^n`".
- C02 (8.1 and the library's twist of a pivotal structure by a character) — repaired: "it is the twist that `TauCeti.balancedOfBraidedPivotal` attaches to `χ • φ` (`TauCeti.PivotalCategory.instMulAction`) … what remains of the ribbon property is compatibility with duals".
- N01 (missing docstring) — not repaired: written again as N01.
- N02 (Lemma 4.17 in the route of 1.3) — not repaired: written again as N02.

## Verified sound

| Statement | Instances tried | README side | Computed, library or source side | Result |
| --- | --- | --- | --- | --- |
| 8.1, the added sentence: Snyder–Tingley twist = twist of `χ • φ` | general `X`; `sl₂`, `V(ω)` | twist of §2.3 times `χ`; on `V(ω)`: `−v^{3/2}` | library twist of `P` is `φ_X ≫ u_X⁻¹`; `(χ • φ)_X = χ_X ≫ φ_X`, so twist `χ_X ≫ θ_X`; `⟨α^∨, ±ω⟩ = ±1`, sign `−1`, `−v^{3/2}` as in Layer 7 Check | agree |
| 8.1: "balanced once `χ` is a monoidal automorphism of the identity" | `χ(μ) = (−1)^{⟨2ρ^∨, μ⟩}` | `χ` monoidal as `⟨2ρ^∨, αᵢ⟩` is even | action is of `Aut (LaxMonoidalFunctor.of (𝟭 C))`; `⟨2ρ^∨, αᵢ⟩ = 2`, `χ` additive in `μ`, constant on each `V(λ)`; `TauCeti.RibbonCategory` is the one field `twist_rightDual` | agree |
| 9.4, the rewritten sentence | `gl_N`, blocks `π₁, …, π_ℓ`, entries in `{1, …, n}` | sum of blocks `O^𝔭_n` categorifies `⋀^{π₁}ℂ^n ⊗ ⋯ ⊗ ⋀^{π_ℓ}ℂ^n` | Losev–Webster Def. 3.12: blocks spanned by `Δ(λ)`, `λᵢ ∈ {1, …, m}`, categorify `⋀^{m₁}K^m ⊗ ⋯`; Webster §9: `O^𝔭_n` generated by parabolic Vermas with tableau entries in `[1, n]`; `ℓ = 1`, `π₁ = 1`: `n` Vermas, `dim ℂ^n = n` | agree |
| Needs of 1.2, 1.3 (R01) | the two lines | 1.2 needs 1.3; 1.3 needs 1.2 | 1.3 uses 1.2 only for the graded rank clause | cycle; R01 |
| Needs of 0.3 (R01) | the paragraph, Layers 3 and 10 | 0.3 needs Layers 3, 10; they need Layer 0 | `p(w)` defined in 0.1; 0.3 defines nothing through `η` | cycle; R01 |

The rows for the untouched statements stand as in the previous review, of `89d53f1`.

- Source locators checked against the text: Losev–Webster (arXiv v3), Def. 3.12 and the paragraph after it (LW lines 506–522); Webster's memoir (arXiv v3), §9.1 and the definition of `O^𝔭_n` before Cor. 9.10, Cor. 9.10, Prop. 9.11.
- Library declarations opened at the Tau Ceti pin `f98bd9c`: `TauCeti.pivotalOfBalanced` (`TauCeti/CategoryTheory/Monoidal/Pivotal/OfBalanced.lean`), `TauCeti.balancedOfBraidedPivotal` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Balanced.lean`), `TauCeti.PivotalCategory.instMulAction` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Torsor.lean`), `TauCeti.RibbonCategory` (`TauCeti/CategoryTheory/Monoidal/Braided/Ribbon.lean`); all four exist with the meaning 8.1 gives them.
- Cross-roadmap citations: none is found nowhere; no open pull request drops a cited id; TwoKacMoodyAlgebras, EquivariantGlNLinkHomology and SpidersAndWebs are now on main.
- Dependency check: `depcheck: 51 roadmaps, 178 edges, 0 problem(s)`; no upward or cyclic supplier between roadmaps. The pull request changes nothing outside the folder.
- Section check: not available in this checkout (the branch predates the script); the worker's run of the content repository's check reports the two cycles of R01 and the unresolved lines set aside below.
- Elaboration: `lake env lean` on `TauCetiRoadmap/TensorProductAlgebrasAndKnotHomology/Suggested.lean` gives eight `sorry` warnings and nothing else; the file is unchanged since `89d53f1`.
- `metadata.toml`: `core = true` after `topic = "math.RT"`; representation theory is algebra, so the key is right.
- The pull request's text: title, summary block and prose read against this head; no sentence is contradicted and the change of this round (two repairs of wording, the core key) needs no statement there.

Overlap check: read TwoKacMoodyAlgebras, KLRAlgebras, GeometricKLRAlgebras (main), EquivariantGlNLinkHomology, KhovanovArcAlgebras (open), SpidersAndWebs (main); owners as in the previous review; the Snyder–Tingley sign is a convention of SpidersAndWebs and its ribbon property is stated only here, now through the same library action; nothing owned twice.

Source independence: changed passages only: 2 passages compared with 2 sources (Losev–Webster, Def. 3.12; Webster's memoir, §9.1), none shared beyond the formula; largest share Webster's memoir, about 135 of 192 locators; no layer added, removed or reordered, so the arrangement stands as compared before: independent.

Research link: the headline targets are Webster's categorification of Reshetikhin–Turaev invariants (Webster, Mem. AMS 2017) and Losev–Webster's uniqueness theorem (Selecta 2015), used by Brundan–Losev–Webster (IMRN 2017) for super category `O` and by Mackaay–Webster (Adv. Math. 2018) to compare type A homologies; rests on the README's references and the texts read.

Scope: mainstream mathematics — representation theory and knot homology; headlines in Webster, Mem. Amer. Math. Soc. 250 (2017), Losev–Webster, Selecta Math. 21 (2015), Webster, Compos. Math. 151 (2015), Mackaay–Webster, Adv. Math. 330 (2018), each verified in Crossref; no cited author is the pull request's author; built on Tau Ceti's KLR algebras.

## Not verifiable

- Lusztig, *Introduction to quantum groups*, 27.3.1–27.3.2 (0.3, Layer 10): no legal copy read; untouched this round.
- Mackaay–Webster, Thm. 5.10 (9.3): its regrading formula was not compared with the README's; untouched this round.
- The public formalization named under Provenance was not compared with `Suggested.lean`.

Automatic checks set aside as false positives: the section check's lines that TwoKacMoodyAlgebras and EquivariantGlNLinkHomology name no roadmap (both are on main with the cited sections; the branch's tree predates them), and that KhovanovArcAlgebras and GlNLinkHomologyFunctoriality name no roadmap (new roadmaps in open pull requests, which the description lists as suppliers that merge first).

## Source issues

- none

## For the human reviewers

- Scope of supply: 9.4 and the symmetric-type item of Layer 10 rest on three roadmaps the README lists as not yet written (category `O` functors and Koszul grading, the Brundan–Kleshchev isomorphism, geometric KLR algebras); README, "From roadmaps not yet written".
- Licence: the Provenance section names a public Apache-2.0 formalization, `apellis/categorification-lean`, with `Stendhal.TensorProductAlgebra`; `Suggested.lean` declares `TensorProductAlgebra` by a `RingQuot` presentation. The two were not compared.

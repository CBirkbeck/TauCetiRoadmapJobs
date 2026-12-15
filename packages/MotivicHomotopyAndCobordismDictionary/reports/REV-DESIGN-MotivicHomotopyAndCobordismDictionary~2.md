<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35446#issuecomment-7751964155 -->
Review (claude) of 6c4811c

Verdict: needs_changes

**Source independence:** 14 passages compared with 12 sources, none shared beyond clauses the mathematics forces (the axiom labels of 0.1, the four steps of 1.1); largest share Lev02, 23 of 170 locators; contents compared with Lev02 (six sections): independent, since Layer 0 draws on Lev02 §§1–2 together with Vis19 and Vis24, Layer 1 on §§3 and 5, the order 0.1 → 0.2 → 1.1 → 1.2 is forced by the needs lines (1.1 needs 0.2, 1.2 needs 1.1), and Layers 2–12 have no counterpart there.

**Research link:** Layers 7 and 12 are the vocabulary of Röndigs–Spitzweck–Østvær (2024) on the second motivic stable stems; Layers 0–2 that of Vishik (2024) on isotropic and numerical equivalence; Layers 6, 8, 10 that of Du–Vishik (2025) on the Balmer spectrum of SH(k). Rests on the README's consumers section and on RSO24 §1 and Vis24 §§1–3, which I read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The symmetric monoidal extension of a functor from Sm_k to presheaves, on which 3.2 (i) and the motive functor of 11.1 rest, is provided by neither of the sections cited for it.

   An implementer who reaches 11.1 must turn the symmetric monoidal functor X ↦ M(X) on the nerve of Sm_k into a colimit-preserving symmetric monoidal functor on H(k); the commutative algebra structure of MR in 11.2 (i) and the orientation c_MR depend on that. The text of 11.1 says that colimit-preserving functors out of H(k) correspond to functors out of Sm_k with descent "through the extension to presheaves of EnhancedDerivedSheaves §E0.8", and that "the localizations involved are compatible with the cartesian products (Rob15 Remark 5.3; EnhancedDerivedSheaves §E5:abstract.3), so the symmetric monoidal M extends" (lines 1352–1358; the needs line, 1378–1382; the contracts, lines 1743–1745 and 1752–1753). The same two sections are all that 3.2 (i) cites for "H(S) is … presentably symmetric monoidal under the product" (lines 550–551, 560–563).

   I opened both. EnhancedDerivedSheaves §E0.8 states *presheaf_isPresentable* and *isPresentable_iff_accessibleLocalization*; the extension of a functor to presheaves occurs only inside the proof route of the second, for the inclusion of a family of κ-compact generators of a category that already has colimits, with no statement that restriction along Yoneda is an equivalence onto all functors and nothing monoidal. §E5:abstract.3 states tensor-compatible localization with its functor-space universal property: it carries a symmetric monoidal structure from presheaves to the localization H(S), but presupposes the structure on presheaves and the monoidal functor out of them. So the first half of the chain (Rob15's "monoidal universal property of presheaves", used in the proof of its Corollary 5.11, p. 102) has no provider among the cited sections, and the contracts list a proof step of §E0.8 as if it were a stated result. No roadmap on main states the plain universal property of presheaves (HTT Theorem 5.1.5.6) as a result either.

   The monoidal statement does exist on main: GeneralizedCohomology §2.11 (G2.11) constructs Day convolution on space-valued presheaves by operadic left Kan extension, with "the universal property for functors preserving the indicated colimits separately" (HA Proposition 4.8.1.10), and EnhancedDerivedSheaves already cites that section under this id. The smallest repair is therefore a citation and one sentence: in 3.2 (i) say that the product on P(Sm_S) is the Day convolution of the cartesian structure of Sm_S (Yoneda preserves finite products and × preserves colimits in each variable), cite GeneralizedCohomology §2.11 for it and for the symmetric monoidal extension in 11.1, add the section to the two needs lines, the Dependencies of Layers 3 and 11, the supplier contracts and the plan's suppliers, and reword the §E0.8 contract so that it claims only what §E0.8 states. If the author finds that §2.11 does not cover the unary case (restriction Fun^L(P(C), D) → Fun(C, D) is an equivalence), that statement is to be stated, here or in the supplier, not left to a proof route. Tested on the instance that refuted the citation: with the Day convolution universal property, N(Sm_k)^× → DM_eff^∞ extends to P(Sm_k)^×, §E5:abstract.3 then descends it to H(k)^×, and §E5:presentability.7 to H•(k), which is the chain 11.1 describes.

**Summary.** The repair of round 1 is complete: all five findings, eight small corrections and four format notes are repaired, and the repaired passages survive recomputation and a reading of their sources. One finding remains, of the kind the repair itself introduced: the rewritten construction of the motive functor in 11.1 (and, behind it, 3.2 (i)) needs the cartesian symmetric monoidal structure on presheaves of spaces and the symmetric monoidal extension of a functor to presheaves, and the two sections it cites state neither, although a roadmap on main does. There are also five small corrections and two format notes, none blocking.

## C01 — In 2.1 "the formal sum of v_i x^(pⁱ)" must be the sum in the formal group law, and read as an ordinary sum it is false.

In 2.1 (line 425) the p-series is "the formal sum of v_i x^(pⁱ) over i ≥ 0". BordismFormalGroups §1.5, which the sentence cites, writes `[p]_F(x) = Σ^F v_i x^(p^i)`. The two readings differ: for p = 2, Araki's relation gives ℓ₁ = −v₁/2, so a₁₁ = −2ℓ₁ = v₁ and `[2](x) = F(x, x) = 2x + v₁x² + 2v₁²x³ + …`, which has an x³ term that the ordinary sum 2x + v₁x² + v₂x⁴ + … lacks. Write "the sum, in the group law F_BP, of the v_i x^(pⁱ)".

## C02 — The planned §4.21 calls DM_eff^∞(k, R) the accessible localization "at the cones", which read literally is not a stable category.

The contract (lines 1849–1851) and the plan's record localize the enhanced derived category "at the cones of R_tr(X × 𝔸¹) → R_tr(X)". Localizing a stable ∞-category at a set of maps that is not closed under shifts does not give a stable subcategory: in D(ℤ) with the single map 0 → ℤ, the local objects are the E with H^i(E) = 0 for i ≤ 0, so ℤ[−1] is local and its suspension ℤ is not. MotivesAndAlgebraicCycles §4.6 says "the localizing subcategory generated by the same cones"; say the same (or "at all shifts of the maps"), as 7.3 already does by letting p and q run over ℤ.

## C03 — Mathlib's `CategoryTheory.Triangulated.TStructure` is indexed cohomologically, and 12.1 (i) does not say how SH(S)_(≥n) sits in it.

12.1 (i) and the planned §E5:presentability.8 say the t-structure "is" Mathlib's structure. At the pin that structure has predicates `le n` and `ge n` with `le_shift : a + n' = n → le n X → le n' (X⟦a⟧)`, so shifting lowers the index: the connective part SH(S)_(≥0) is `le 0` and SH(S)_(≥n) is `le (−n)`. One sentence with the witness (𝟙 lies in `le 0`, Σ^(1,0)𝟙 in `le (−1)`, and SH(S)_(≤−1) is `ge 1`) pins the convention for the implementer.

## C04 — In 10.1 (i) the prespectrum E is not a colimit of the F_n E_n along maps between them; the diagram is a zigzag.

The route (lines 1225–1227) says "E is the colimit of the F_n E_n in prespectra". There is no nonzero map F_n E_n → F_(n+1)E_(n+1), since level n of the target is ∗. The colimit that works is over the zigzag F_n E_n ← F_(n+1)(T ∧ E_n) → F_(n+1)E_(n+1): at level m its terms are T^∧(m−n) ∧ E_n for n ≤ m and ∗ beyond, the backward maps are identities for n < m, and the colimit is E_m. After spectrification the backward maps become equivalences (6.2 (ii)) and the sequential colimit of (i) results. Name the zigzag.

## C05 — The planned §4.21 does not say from which symmetric monoidal model the tensor product of DM_eff^∞(k, R) comes.

The contract asserts a presentably symmetric monoidal structure inducing "its derived tensor product" and rests it on EnhancedDerivedSheaves §§E1.3 and E5:abstract.3. §E1.3 gives the enhanced derived category of the abelian category of sheaves with transfers but no tensor product, and ⊗_tr does not preserve quasi-isomorphisms of arbitrary complexes: §4.6 derives it "by representable resolutions in PST followed by exact Nisnevich sheafification". When the unit is written, its statement or route should name the symmetric monoidal category to which §E5:abstract.3 is applied (for instance complexes of sums of representable presheaves with transfers, localized at the maps inverted in DM_eff), so that the derivation from the cited sections is visible.

## N01 — The ids §E5:presentability.7 and .8 are also taken by an open revision of EnhancedDerivedSheaves.

On main the layer ends at §E5:presentability.6, so .7 and .8 are the right ids. The open revision of EnhancedDerivedSheaves in pull request 5451 adds "E5:presentability.7 The internal Hom of PrL" and "E5:presentability.8 Spectra as an idempotent algebra of PrL" (its README, lines 1876 and 1890), with other content. The second to merge renumbers its addition and its citations.

## N02 — Two attributions point slightly beside the text.

MV99 Proposition 2.17 is stated on p. 112 (4.2 says pp. 111–112; Definition 2.16 is the item on p. 111). Hov01 Definition 3.1 defines "U-spectra", not Ω-spectra by that name; "(Hov01 Definition 3.1, there called U-spectra)" would spare a reader the search.

## Questions for the author

- 10.1 (iii) fixes z*(th_MGL)|ℙ¹ = −Σ(1) "under 4.1's identification, which is the identification of PPR08". PPR08 pp. 3–4 states its sign for the chain ℙ¹ → ℙ¹/𝔸¹ ← 𝔸¹/(𝔸¹ ∖ 0); I could not check from the texts that the coordinates of 9.1 and the embedding ℙ¹ = Gr(1, 2) ⊂ ℙ^∞ of 8.2 agree with PPR08's up to an automorphism of positive sign. This question of round 1 was not taken up; is the identification a target of 4.1 or of 10.1?
- 10.3 says of the prespectrum with bonding maps β ∪ − through (ℙ¹, ∞) ≃ T: "This is PW18's BO". PW18 §7 (pp. 20–21) builds its structure maps from the Thom class of the trivial line bundle on 𝔸¹, the symmetric complex (7.2) with vertical maps −1 and 1. I could not verify that Schlichting's β restricts to that class rather than to a unit multiple of it. Is the sentence a cited comparison up to isomorphism of T-spectra, and if so by which reference?

## Repairs of round 1

| remark | status | repaired passage |
|---|---|---|
| F01 smash product a gap | repaired | 3.3: "the presentably symmetric monoidal structure on H•(S) that EnhancedDerivedSheaves §E5:presentability.7 gives the pointed objects of a presentably symmetric monoidal ∞-category"; the section is written out in the contracts |
| F02 generated t-structure a gap | repaired | Layer 12: "EnhancedDerivedSheaves §E5:presentability.8 … supplies the following for a small set G in a presentable stable ∞-category C"; the case closed under desuspension is stated and cited in 12.2 |
| F03 ∞-categorical DM_eff a gap | repaired | Layer 11: "MotivesAndAlgebraicCycles §4.21, a section this roadmap adds at the end of that roadmap's Layer 4"; M^eff on H•(k) is built in 11.1 (see R01 for one step of that construction) |
| F04 Mishchenko over any field | repaired | 0.2 (vi): "[ℙ¹]_A = −a₁₁(F_A)" with the diagonal route; the series is "In characteristic 0 … cited, not proved here" (Vis19 §7 and Proposition 7.2, p. 51) |
| F05 "in the sense of 0.1" | repaired | 8.2: "an oriented cohomology theory on Sm_S in Panin's sense … related to that of 0.1 but not the same (Lev02 Remarks 1.2(2), p. 58)" |
| C01 separable | repaired | 5.2: "For a finite separable extension L ≠ k" (Check and Examples) |
| C02 (𝔾_m)₊ | repaired | 11.1: "M(Σ^∞(𝔾_m)₊) ≃ R ⊕ R(1)[1]" |
| C03 A ∧ − without ∧ | repaired | 6.1: "a pointed presentably symmetric monoidal ∞-category with tensor product ∧ and unit S⁰" |
| C04 "a Part II owns them" | repaired | Scope: "No roadmap states them. They are cited in 10.1–10.3 as commutative monoid structures…" |
| C05 γ^* | repaired | 11.1: "Its right adjoint is written ϕ_*, as in CD19 (11.2.16, pp. 317–318)"; 11.2: "MR := ϕ_*(R(0))" |
| C06 five locators | repaired | Lev02 §3, step 4, p. 60; Hoy15 §2, pp. 3–4; MV99 Example 2.20, p. 113; PPR08 §2.1 (p. 8), Definition 2.1.1 (p. 10); AM11 pp. 10–12. All five reread at the source |
| C07 characteristic 0 | repaired | 8.2: "Over a field k of characteristic 0, Levine's comparison sends Ωⁿ(X) to MGL^(2n,n)(X) by the universality of Ω*" |
| C08 m = ∞ | repaired | 2.2: "K(p, ∞)* means P(∞)*, as in Vis24 §1 (p. 3)" |
| N01 line numbers | repaired | no `.lean:NN` suffix remains |
| N02 process phrases | repaired | LM07: "Cited by locator."; no gap token in the README |
| N03 range of m; S ≠ ∅ | repaired | Summary: "for 1 ≤ m < ∞ the maps BP → P(m) → P{m} → K(p, m) are natural"; 9.1: "so b ≠ 0 when S ≠ ∅" |
| N04 (EH) wording and route | repaired | 0.1 (EH) reworded; 0.3 gives the route through (PB) and the localisation sequence |

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.2 (vi), headline 1 | ℙ¹ × ℙ¹; CH*; K₀[β, β⁻¹] | [Δ] = u + v + a₁₁uv with u² = v² = 0; π_*: [ℙ¹] = 2[ℙ¹] + a₁₁, so [ℙ¹] = −a₁₁; CH: 0; K: a₁₁ = −β, π_*(1) = χ(O)β^(0−(−1)) = β | holds over any field | none |
| 0.2 Mishchenko paragraph | r = 1; K-theory; Quillen's residue for O^(r+1), f = 1 | (1 + a₁₁x + …)⁻¹ has x-coefficient −a₁₁ = [ℙ¹]; (1 − βx)⁻¹ = Σβ^r x^r against [ℙ^r]_K = χ(O)β^r = β^r; Res_(t=0) ω/t^(r+1) = coefficient of t^r in ω | consistent with (vi); cited in characteristic 0 | none |
| 0.3 K₀[β, β⁻¹] and (EH) | degrees; ℙ¹; torsor of rank r | f_*(xβⁱ) has degree −i + d = −(i − d); c₁^K in degree 1; π_*c₁^K(O(1)) = (1 − 0)β⁻¹β = 1; i_*(ξ_D^j) = ξ^(j+1) for 0 ≤ j ≤ r − 1, cokernel free on 1 | holds | none |
| 0.4 (EXCI), (i), (ii) | Z = ∅; nonreduced Z; R = 0 | A_*(∅) = 0 so j* is an isomorphism, j = id; maps from smooth V factor through Z_red; colim(A_*(V) ⊗ R) = A_*(Z) ⊗ R | holds | none |
| 1.2 Check | step 4 on ℙ¹ × ℙ¹ | c̃₁(L)² = 0 by steps 2–3; a₁₁·1 + [ℙ¹] + [ℙ¹] = [ℙ¹] | holds | none |
| 2.1, headline 2 | m = 0, 1, ∞; p = 2; K(p, m)_* | I(0) = ⊥; I(1) = (p); Araki with v_i = 0: (p − p^(pⁿ))ℓ_n = 0; p = 2: ℓ₁ = −v₁/2, a₁₁ = v₁, [ℙ¹] = −v₁, [2](x) = 2x + v₁x² + 2v₁²x³ + …; F-sum with one nonzero term is v_m x^(p^m) | holds for the F-sum; the ordinary-sum reading fails at x³ | C01 |
| 3.1 Check | p(s) = s² + 2s over ℚ | p′ = 2s + 2 vanishes only at −1 ∉ V; p⁻¹(0) = {0, −2}, meets V in {0}, residue field ℚ; constant two-point presheaf: squares to pullbacks, F(∅) ≠ ∗ | holds | none |
| 3.2 (i) | provider of the product structure | §E5:abstract.3 localizes a given monoidal structure; none cited gives it on presheaves | unsupported as cited | R01 |
| 3.3 with planned §E5:presentability.7 | C = Spaces; C stable; C = Δ[0]; X₊ | unit ∗ ⊔ ∗ = S⁰; X₊ = X ⊕ 0 = X and C_∗ ≃ C; Δ[0]; extension on X₊: cofib(F(∗) → F(X) ⊔ F(∗)) = F(X) | holds; matches Rob15 Corollary 5.4 and Remark 5.5 | none |
| 4.2 Thom spaces | zero bundle; O on S; S = ∅; V = O in (iv) | X/∅ = X₊; 𝔸¹/𝔾_m = T; ∗; ℙ¹/ℙ⁰ ≃ T | holds | none |
| 6.2 Ω-spectra | local maps; truncated Σ^∞X | Map(F_n X, E) = Map(X, E_n), Map(F_(n+1)(A ∧ X), E) = Map(X, Ω_A E_(n+1)); Map(F_m(A^m ∧ X), E) = Map(X, Ω^m E_m) = Map(X, E₀); level 0 is ∗ against X | holds | none |
| 6.4, headline 3 | (p, q) = (2, 1), (1, 1), (1, 0); S = ∅ | T; S⁻¹ ∧ T = 𝔾_m; S¹; both sides 0; T compact as a cofibre of compact objects | holds | none |
| 7.1 (i), (iii) | Σ^(a,b)E | [Σ^(p,q)𝟙, Σ^(a,b)E] = π_(p−a,q−b)E; [𝟙, Σ^(p,q)E] = π_(−p,−q)E | holds | none |
| 7.2, headline 4 | m = 1, 2, 4; real points | (4m − 1, 2m) − (2m, m) = (1, 1), (3, 2), (7, 4); θ ↦ [cos θ : sin θ] has period π, degree ±2 | holds | none |
| 7.3 Λ-localisation | M = {1}; m_i = μ₁⋯μ_i; shifts | identity; μ_k divides m_j for j ≥ max(k, i); the generating maps run over all p, q ∈ ℤ, so the local objects are shift-closed | holds | none |
| 8.2 orientation and (iii) | PPR08's c; K-theory; zero ring | PPR08: c is the class of O(−1) with c restricted to ℙ¹ equal to −Σ(1); c^P(L) = −c(L^∨), so F^P(x, y) = −F(−x, −y); x + y − βxy ↦ x + y + βxy; Σ(1) = 0, one orientation | holds | none |
| 9.1 Bott class | b on ℙ¹; fibre at ∞ | [O] − [O(−1)] = [O_0]; x ≠ 0 at [1 : 0], complex acyclic there; π_*[O_0] = [O_S]; kernel of (a, b) ↦ a + b on the basis 1, [O(−1)] is spanned by 1 − [O(−1)] | holds | none |
| 10.1 (i) | level m of the zigzag | T^∧m E₀ = … → E_m ← ∗ → ∗; colimit E_m | conclusion holds; diagram misnamed | C04 |
| 10.2, headline 5 | level shift; sign | [Σ^∞X₊, Σ^(2n−i,n)KGL] = [S^i ∧ X₊, K]; (−b)(−1)ⁿ = (−1)^(n+1)b | holds | none |
| 10.3 | (p, q) = (0, 0); F(β); field of characteristic ≠ 2 | π_(2q−p)KO^[q] = GW^[0]_0; [O] − [O(−1)] = b; F∘H = 2 on ℤ; H∘F⟨a⟩ = ⟨a, −a⟩ = ⟨1, −1⟩ | holds | question |
| 11.1 | T, (𝔾_m)₊; telescope; R = 0; monoidal extension | cofib(R ⊕ R(1)[1] → R) = R(1)[2]; R ⊕ R(1)[1]; Map((E(n)), (E′(n))) is a limit of a constant tower when the unit is an equivalence; 0; no provider for the extension to presheaves | (i)–(iii) hold; one step unsupported as cited | R01 |
| planned §4.21 | D(ℤ), the map 0 → ℤ; R(1) compact | ℤ[−1] local, ℤ not; R(1) a summand of M(𝔾_m)[−1], so Hom(R(1), −) preserves colimits and the objects with unit an equivalence are localizing | full faithfulness holds; wording of the localization | C02, C05 |
| 11.2 (iv) | i ≥ 2; i = 1; Spec k | Hom(R(i)[2i], R(1)[2 + s]) = Hom(R(i − 1)[2i − 2], R[s]) = 0; Hom(R(1)[2], R(1)[2]) = R; H^(p,0)(k) = R for p = 0, else 0 | holds given R01 | R01 |
| 12.1 with planned §E5:presentability.8 | G = {Σ^(p,q)Σ^∞X₊ : p − q ≥ 0}; Σ^(±1,±1)𝟙; Mathlib indexing | [Σⁿg, E] = 0 for n ≥ 0 ⇔ [Σ^(a,b)Σ^∞X₊, E] = 0 for a − b ≥ 0; p − q = 0; Σ⁻¹G ⊆ G gives Σ⁻¹C⟨G⟩ ⊆ C⟨G⟩; `le 0` is the connective part | holds | C03 |
| 12.3–12.4, headline 6 | Σ^(−1,0)𝟙 over a field; 𝟙 → kq | π_(−1,0)(Σ^(−1,0)𝟙) = π_(0,0)𝟙 ≠ 0 with s − w = −1; [𝟙, kq] = [𝟙, KQ] = GW(k) | holds | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | BordismFormalGroups §1.2, §1.3 | yes, on main | yes | Lazard ring; invariant differential |
| 0.3 | SchemeAndStackFoundations §§5.1–5.7, §5.13 | yes | yes | §5.2 has the localisation sequence for Chow groups, §5.7 the sequence ending in G₀(U) → 0 used by the (EH) route |
| 0.3 | SchemeKTheoryOperations §5.2, §5.5 | yes | yes | unchanged |
| 2.1 | BordismFormalGroups §1.5, §5.1 | yes | yes | Araki's p-series is written there with Σ^F (C01) |
| 3.3 | EnhancedDerivedSheaves §E5:presentability.7 | planned; the layer on main ends at .6 | as planned in the contracts | next free id; N01 |
| 3.3 | EnhancedDerivedSheaves §E5:presentability.2, §E3.2 | yes | yes | *presentableTensor*, *adjointFunctorTheorem* |
| 6.1 | EnhancedDerivedSheaves §E5:presentability.2, §E3.2, §E0.3 | yes | yes | *presentable_limit_right* |
| 11.1 | EnhancedDerivedSheaves §E0.8 | yes | no | the extension is a step of a proof route, not monoidal: R01 |
| 11.1 | EnhancedDerivedSheaves §E5:abstract.3 | yes | partly | localization half and relative adjunctions only: R01 |
| 11.1 | EnhancedDerivedSheaves §E5:presentability.1, .2 | yes | yes | *compactObjects*, *tensorInversion* with the cyclic condition |
| 11.1 | EnhancedDerivedSheaves §E5:presentability.7 | planned | as planned | the universal property among pointed targets |
| 11.1, 11.2 | MotivesAndAlgebraicCycles §4.4, §4.6, §4.9, §4.11, §4.12 | yes | yes | §4.9 gives cancellation on DM_eff,− and on compact objects; §4.11 the cyclic condition |
| 11.1, 11.2 | MotivesAndAlgebraicCycles §4.21 | planned; Layer 4 on main ends at §4.20 | as planned | next free id; C02, C05 |
| 11.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | *commutativeAlgebras* |
| 12.1–12.3 | EnhancedDerivedSheaves §E5:presentability.8 | planned | as planned | rests on §E3.2's *presentableCoreflector*, which is on main; N01 |
| 12.2 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | compact generation |
| planned §4.21 | MotivesAndAlgebraicCycles §4.3; EnhancedDerivedSheaves §E1.3, §E3.2, §E5:abstract.3, §E5:presentability.1 | yes | yes, except the tensor product | §E1.3 covers Grothendieck abelian categories; C05 |

## Duplication and ownership

Searched by object on main and at the open heads: motivic spectra and SH(S), MGL, very effective spectra, the homotopy t-structure, A¹-connectedness, A¹-homotopy sheaves, oriented cohomology theories, algebraic cobordism, algebraic Morava K-theory, Thom spaces, pointed smash products, HA Proposition 1.4.4.11, Day convolution. No roadmap states the motivic objects. MotivesAndAlgebraicCyclesPartII speaks of motivic spectra and a homotopy t-structure, but for Berkovich motives on arc-stacks and for the étale DM_et(k, ℤ) of its §10.1, which are other objects. The topological Thom spaces, smash products, BP and Morava K-theory of GeneralizedCohomology, BordismFormalGroups and ChromaticHomotopyTheory are other objects. HA 1.4.4.11 is used inline by two roadmaps on main and stated by none; Day convolution on presheaves is stated in GeneralizedCohomology §2.11 and not cited here (R01). No id cited is dropped or defined only by an open revision; no open pull request changes this roadmap; it is not a second copy.

Overlap check: read BordismFormalGroups, MotivesAndAlgebraicCyclesPartII, EnhancedDerivedSheaves, QuasicoherentSheavesOnPrestacks; BP_* and the invariant ideals: BordismFormalGroups; presentability, spectra, formal inversion and (planned) pointed objects and generated t-structures: EnhancedDerivedSheaves; nothing shared with MotivesAndAlgebraicCyclesPartII or QuasicoherentSheavesOnPrestacks.

## Supplier order

    candidate: MotivicHomotopyAndCobordismDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
    depcheck: 33 roadmaps, 131 edges, 0 problem(s)

No UPWARD or CYCLE line. All suppliers are on main, and so is GeneralizedCohomology, which R01 asks to cite. The README has no gap token and no "must provide" line; the three planned supplier sections go to roadmaps on main, at the end of their layers, under the next free ids.

## Verified sound

- Principles: no route-specific shortcut, no re-planned roadmap, no algorithm; the organisation is the roadmap's own.
- Sources, the seeded sample (15 targets) and every repaired locator, read at the text: Lev02 (Examples 1.1 and 2.4, Remarks 1.2, 2.3, 2.5, Theorem 3.6, §3 steps 2–4, Theorem 5.13, §6); Vis19 (Definition 2.1, (EXCI), Remark 2.2, §2.1, Definition 2.4, §7 and Proposition 7.2); Vis24 (§1 p. 3, §2, §3.2); MV99 (Proposition 1.4, Definitions 2.1 and 2.16, Lemmas 2.13 and 2.15, Proposition 2.17, Corollary 2.18, Example 2.20, Proposition 3.7); BH21 (§2.2, §4.1, Proposition A.2 and the paragraph after it); Rob15 (Remark 4.17, Theorem 5.2, Remark 5.3, Corollary 5.4, Remark 5.5, Corollary 5.9, Definition 5.10, Corollary 5.11); HA (Proposition 1.4.4.11, Example 4.8.1.21, Proposition 4.8.2.11); Hoy15 (§2, §2.1, Lemmas 2.1–2.2, Theorem 2.3); PPR08 (§1.1, Definition 1.2.1, Example 1.2.3, §2, §2.1, Definition 2.1.1); PPR09K (Definition 2.1, Remarks 2.2 and 2.5, Definitions A.25, A.28, A.29, Theorem A.30); Hov01 (Definitions 1.1 and 3.1); NSO09 (§6.2, §10); PW18 (Theorem 1.5, §5, §7, Definition 7.1, Theorems 7.2 and 7.5); CD19 (11.2.16, Definition 11.2.17); RSO24 §1; DI13 (Remark 4.3, Definition 4.7, Proposition 4.10); AM11 §2.1. All agree with the text, pages included, except the two slips of N02. No locator was flagged by the author as unverified.
- Adversarial pass: the 25 rows above.
- Library: all 14 Mathlib and 26 Tau Ceti declarations cited exist at the pins in the files named; `FormalGroup.heightIdeal` is generated by the coefficients of the p-series below degree pⁿ, as 2.1 uses; `CategoryTheory.Triangulated.TStructure` has the fields `le`, `ge` and `le_shift` (C03).
- Supplier citations: the 17 rows above, and by the round 1 table for the sections no repair touched.
- Lean form and elaboration: not applicable (a design has no `Suggested.lean`); this lane does not elaborate. Headlines from the Summary: the formal group law of an oriented theory; Brown–Peterson quotients; SH(S) as Ω-T-spectra; the Hopf element; KGL and KQ; very effective covers and kq. For the package: the first two are statable at the pins on `FormalGroup`, `TauCeti.LazardRing.lift` and `FormalGroup.heightIdeal` once a structure for 0.1 is written; the other four have no ∞-categorical carriers at the pins and are to be named in the module docstring.
- Downstream use: RSO24 (1.5), 0 → K^M_(2−n)(F) ⊗ Λ/24 → π_(n+1,n)𝟙_Λ → π_(n+1,n)kq_Λ → 0 for a field F of exponential characteristic c ≠ 2 and Λ = ℤ[1/c], 6 clauses: field base with 1/2 → Conventions and 12.4; Λ and 𝟙_Λ → 7.3; π_(n+1,n) → 7.1; kq_Λ → 12.4 (through 10.3, 9.2, 12.3 and the planned §E5:presentability.8); the unit map 𝟙_Λ → kq_Λ → 10.3 with 12.4 (i); Milnor K-theory → outside this roadmap (stated in K-theory roadmaps on main).
- Downstream use: Vis24 Theorem 1.4, P(m)*_iso = P(m)*_Num and K(m)*_iso = K(m)*_Num for flexible k of characteristic 0 and 1 ≤ m ≤ ∞, 5 clauses: theory with localisation → 0.4; P(m)*, K(p, m)* → 2.2, m = ∞ included; A*_Num → 0.5; anisotropic classes and flexible fields → the consumer's own (Vis24 Definitions 2.1 and 2.7), outside this roadmap by its scope.
- Downstream use: MR as a commutative algebra of SH(k) with H^(2q,q)(X; ℤ) ≅ CH^q(X) (11.2), 4 clauses: SH(k) → 6.3; DM(k, R) and ϕ_* → 11.1 with the planned §4.21; lax monoidality of ϕ_* → EnhancedDerivedSheaves §E5:abstract.3; symmetric monoidality of M → no provider for its extension to presheaves (R01).

Source independence: 14 passages compared with 12 sources, none shared beyond clauses the mathematics forces (the axiom labels of 0.1, the four steps of 1.1); largest share Lev02, 23 of 170 locators; contents compared with Lev02 (six sections): independent, since Layer 0 draws on Lev02 §§1–2 together with Vis19 and Vis24, Layer 1 on §§3 and 5, the order 0.1 → 0.2 → 1.1 → 1.2 is forced by the needs lines (1.1 needs 0.2, 1.2 needs 1.1), and Layers 2–12 have no counterpart there.

Research link: Layers 7 and 12 are the vocabulary of Röndigs–Spitzweck–Østvær (2024) on the second motivic stable stems; Layers 0–2 that of Vishik (2024) on isotropic and numerical equivalence; Layers 6, 8, 10 that of Du–Vishik (2025) on the Balmer spectrum of SH(k). Rests on the README's consumers section and on RSO24 §1 and Vis24 §§1–3, which I read.

## Not verifiable

- LM07 (Levine–Morel's book): recorded as uncertified; its two locators were not read. The definitions they support were checked against Lev02 and Vis19.
- Locators outside the sample and outside the repairs were not opened this round: Sch17, SO12, Bac17, ARO20, Voe02, LP09 and the Introduction locators of Fas25, LS25, DV25, AHI25 (Sch17 was read in round 1).
- The two identifications under "Questions for the author".
- Elaboration: not available in this lane, and the design has no Lean file.

Automatic checks set aside as false positives: the one citation found nowhere, MotivesAndAlgebraicCycles §4.21, is the section this design plans to add there, under the next free id.

## Source issues

- none

## For the human reviewers

- Scope: by its own description the roadmap is "a dictionary": 13 layers of definitions with basic properties, no research theorem proved; its sources are refereed (MV99, PPR08, Hoy15, Sch17, PW18). Whether a dictionary roadmap of this size is wanted is yours to decide.
- Scope: the design plans three new sections in two other roadmaps on main (EnhancedDerivedSheaves §E5:presentability.7–.8, MotivesAndAlgebraicCycles §4.21); the first two ids are also used by the open pull request 5451.
- Licence: LM07 is cited by locator without the text (uncertified in the manifest); Voe02 and HA are recorded from author pages.
- Not tested: nothing; the source with the largest share (Lev02) was read in full.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6c4811c8f4594b29b45d2e0da9c20bdfefc60712", "job": "REV-DESIGN-MotivicHomotopyAndCobordismDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->

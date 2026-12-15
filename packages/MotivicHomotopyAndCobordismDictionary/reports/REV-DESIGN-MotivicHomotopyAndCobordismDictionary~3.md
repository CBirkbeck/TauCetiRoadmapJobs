<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35446#issuecomment-7752940520 -->
Review (claude) of 5ad79ba

Verdict: needs_changes

**Source independence:** 11 passages compared with 10 sources, none shared beyond clauses the mathematics forces (the axiom labels of 0.1, the formula of Sch17 Theorem 9.10); largest share Lev02, 23 of 174 locators; contents compared with Lev02 (six sections): independent, since Layers 0.1–0.2 and 1.1 meet §§1–3 in an order their needs lines force (1.1 needs 0.2, 0.2 needs 0.1) and 0.3–0.5, 1.2 and Layers 2–12 have no counterpart there.

**Research link:** Layers 7 and 12 are the vocabulary of Röndigs–Spitzweck–Østvær (2024) on the second motivic stable stems; Layers 0–2 that of Vishik (2024) on isotropic and numerical equivalence; Layers 6, 8, 10 that of Du–Vishik (2025) on the Balmer spectrum of SH(k). Rests on the README's consumers section and on RSO24 §1 and Vis24 §§1 and 3, which I read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) In 4.3 the direct-sum and stabilisation maps do not commute with the transitions i_N, so they do not pass to Gr(n, ∞) "from strictly commuting diagrams of schemes", and the coherent associativity claimed on that ground is unsupported.

   An implementer of 4.3 (ii) would set out to prove that the squares of schemes commute and would find that they do not; and 10.1 takes its bonding maps T ∧ Th(γ_n^∨) → Th(γ_(n+1)^∨), the base point ℙ⁰ of ℙ^∞ (8.2, 10.1 (ii)) and its first Check from these maps on the colimits.

   The text of 4.3 fixes i_N as composition with "the projection O^(N+1) → O^N", the stabilisation as Q ↦ Q ⊕ O, and the direct sum "through the block decomposition O^(N+M) = O^N ⊕ O^M", and then states in (ii): "The direct-sum and stabilisation maps are compatible with the transitions in N and pass to the colimits. They are associative and unital, coherently, because they come from strictly commuting diagrams of schemes." Compute with the projection that forgets the last coordinate. Stabilisation, n = 0, N = 0: the composite Gr(0, 0) → Gr(1, 1) → Gr(1, 2) is the quotient O² → O that kills e₂, while Gr(0, 0) → Gr(0, 1) → Gr(1, 2) is the quotient of O¹ ⊕ O that kills e₁: two different points of ℙ¹. Direct sum, n = m = 1, N = M = 1: Gr(1, 1) × Gr(1, 1) → Gr(2, 2) → Gr(2, 3) is the quotient of O³ with kernel ⟨e₃⟩, while Gr(1, 1) × Gr(1, 1) → Gr(1, 2) × Gr(1, 1) → Gr(2, 3) has kernel ⟨e₂⟩. For the direct sum no choice of coordinate projections helps: if i_N forgets coordinate j(N), commuting with the transitions of the first factor forces j(N + M) = j(N) for all M, so j ≡ 1, and then the transition of the second factor forgets coordinate N + 1 on one side and coordinate 1 on the other. This is why PPR08 does not use this system: it takes Gr(n, mn) inside (𝔸^m)^n with the transitions applied in each block, for which the product maps do commute (PPR08 §2.1, pp. 8–9; PPR08 lines 310–333).

   The smallest change has two parts. For the stabilisation, fix the conventions so that the squares do commute: i_N forgets the last coordinate and the stabilisation is Q ↦ O ⊕ Q on O^(1+N) = O ⊕ O^N (or the mirror image). On the instance above both composites are then the quotient of O ⊕ O¹ that kills e₂, and in general both kill the last coordinate and send e₁ to the new summand; the bonding maps of 10.1 and the base point ℙ⁰ then pass to the colimits as the text wants. For the direct sum, say what is true and used: the two composites differ by a permutation σ of the coordinates of O^(N+M+1), and on the image of Gr(n + m, K) in Gr(n + m, 2K) the action of σ is that of the block matrix diag(σ, σ⁻¹), a product of elementary matrices, hence A¹-homotopic to the identity (the argument of 4.1 (iv)); so the squares commute up to these homotopies, which is what a map of sequential colimits in H(S) needs, and the sentence "They are associative and unital, coherently, because they come from strictly commuting diagrams of schemes" is replaced by associativity and unitality up to homotopy (or the block system Gr(n, mn) of PPR08 is used, where the diagrams are strict). The first Check of 10.1 ("is the unit isomorphism, which is unit multiplication at the level of Thom spaces (4.3 (ii))") then holds up to the same homotopy and should say so. No stated result outside 4.3 (ii) uses more: the ring structure of MGL is cited, not built.

**Summary.** The repair of round 2 is complete: the one finding and all five small corrections are repaired, and the repaired passages survive recomputation and a reading of the supplier sections and sources they now cite. One finding remains, in a section no earlier round computed: in 4.3 the direct-sum and stabilisation maps of Grassmannians do not commute with the transition maps as the text defines them, so the claim that they pass to the colimits "from strictly commuting diagrams of schemes" is false, and the bonding maps of the Thom prespectrum of 10.1 rest on it. There are also two small corrections and three format notes, none blocking.

## C01 — The planned §4.21 cites CD19 Definition 5.2.16 for the tensor-ideal property, which that definition does not state.

In the contract for §4.21 the second step reads "then on the localization, since §4.6's 𝔸¹ kernel is a tensor ideal (CD19 Definition 5.2.16, p. 190)". Definition 5.2.16 defines the effective 𝔸¹-derived category as the localization of D(A) at the maps M(𝔸¹_X){i} → M(X){i} (CD19 line 8915); it says nothing about a tensor ideal. The property is a target of MotivesAndAlgebraicCycles §4.6 ("that the 𝔸¹ kernel is a tensor ideal", with its generator test in the Checks). Attach the locator to the localization ("the 𝔸¹-localization of CD19 Definition 5.2.16") and leave the tensor ideal to §4.6.

## C02 — In the planned §4.21, "since R(1) is compact" is not by itself why the unit of − ⊗ R(1) is an equivalence on a localizing subcategory.

The objects K at which K → Hom(R(1), K ⊗ R(1)) is an equivalence are closed under colimits when the right adjoint Hom(R(1), −) preserves colimits, that is, when − ⊗ R(1) sends the compact generators to compact objects. Here it does: M(X) ⊗ R(1) is a direct summand of M(X × 𝔾_m)[−1] (§4.12), which is compact. Compactness of R(1) alone gives this only together with the closure of the compact generators under the tensor product (M(X) ⊗ M(Y) ≃ M(X × Y), §4.6). One clause naming that fact makes the derivation from the cited sections visible, as a new unit without a source for this step needs.

## N01 — Two page numbers point one page beside the text.

Voe02 recalls SH^eff in §2 on p. 372 (Voe02 line 80, under the running head of p. 372); p. 373, cited in 12.2, in the References and in the manifest, carries the filtration of the s-stable category. BH21 Proposition A.2 begins at the foot of p. 103 and continues on p. 104 (BH21 lines 5236–5237); "pp. 103–104" would be exact.

## N02 — The ids §E5:presentability.7 and .8 are also taken by an open revision of EnhancedDerivedSheaves.

On main the layer ends at §E5:presentability.6, so .7 and .8 are the right ids for this package. The open revision of EnhancedDerivedSheaves in pull request 5451 adds units under the same two ids with other content; the second to merge renumbers its addition and its citations. The repair report's answer to this note (nothing to change in this package now) is right and is not reopened.

## N03 — "a section this roadmap adds" describes the change, not the mathematics.

The openings of Layers 11 and 12, two bullets of the Scope and two headings of the supplier contracts say that §4.21 and §§E5:presentability.7–.8 are sections "this roadmap adds". Once the units stand in their suppliers, the README can cite them like any other section; the package stage can drop the phrase when it writes the units.

## Questions for the author

- 10.1 (iii) says that z*(th_MGL) restricts on ℙ¹ to −Σ(1) "under 4.1's identification (ℙ¹, ∞) ≃ T, which is the identification of PPR08". This is the third round in which I could not check from the texts that the coordinates of 9.1 and 4.3 (ℙ¹ = Gr(1, 2), with the base point the R01 repair fixes) agree with those of PPR08 pp. 3–4 up to an automorphism of positive sign. The second Check of 10.1 (c₁(O(−1)) is minus the class of a point) supports the sign on ordinary cohomology only. Would the author make the comparison a Check of 4.1 with its computed witness, or weaken the sentence to "−Σ(1) for PPR08's identification"?
- ARO20 Remark 2.2 is cited in 12.3 for f̃₀E ≃ f₀(τ_(≥0)E) over a perfect field; the remark says "working over F", the field of that paper. Is Bac17 (the remark after Proposition 4, SH(k)^eff_(≥0) = SH(k)_(≥0) ∩ SH(k)^eff) meant to carry the perfect-field generality, with ARO20 only for the notation?

## Repairs of round 2

| remark | status | repaired passage |
|---|---|---|
| F01 symmetric monoidal extension to presheaves unsupported | repaired | 3.2 (i): "P(Sm_S) is presentably symmetric monoidal under the Day convolution of the cartesian product of Sm_S (GeneralizedCohomology §2.11; HA Corollary 4.8.1.12 and Remark 4.8.1.13, p. 711), and this tensor product is the product of presheaves"; 11.1: "the universal property of Day convolution (GeneralizedCohomology §2.11; HA Proposition 4.8.1.10, p. 710) extends M uniquely to a colimit-preserving symmetric monoidal functor M̃ on P(Sm_k)"; the §E0.8 contract now claims only its three stated results. I opened §2.11 on main: it constructs Day convolution on space-valued presheaves with the n-ary left Kan extension formula and "the universal property for functors preserving the indicated colimits separately" |
| C01 F-sum | repaired | 2.1: "the p-series is the sum, in the group law F_BP, of the v_i x^(pⁱ) over i ≥ 0, with v₀ = p" |
| C02 localization at the cones | repaired | §4.21: "at the maps R_tr(X × 𝔸¹)[n] → R_tr(X)[n] for X in Sm_k and n ∈ ℤ, so that its kernel is the localizing subcategory generated by the cones" |
| C03 Mathlib's indexing | repaired | 12.1 (i): "its field `le_shift` lowers the index under the shift, so SH(S)_(≥n) is `le (-n)` and SH(S)_(≤n) is `ge (-n)`", with the new Check on 𝟙, Σ^(1,0)𝟙 and Σ^(−1,0)𝟙 |
| C04 zigzag | repaired | 10.1 (i): "E is the colimit in prespectra of the zigzag F₀E₀ ← F₁(T ∧ E₀) → F₁E₁ ← F₂(T ∧ E₁) → F₂E₂ ← ⋯" |
| C05 model of the tensor product | repaired | §4.21: "from the cofibrant complexes of the symmetric monoidal Nisnevich-descent model structure on complexes of Nisnevich sheaves with transfers … (CD19 Proposition 5.1.12, p. 171)"; EnhancedDerivedSheaves §E5:abstract.3 does state the monoidal model localization with the pushout-product and unit axioms. One attribution beside it: C01 |
| N01 shared ids | settled | marked not actionable with a reason that holds (main's layer ends at .6); kept as the one line N02 |
| N02 two attributions | repaired | 4.2: "MV99 §3.2 Proposition 2.17, p. 112"; 6.2: "Hov01 Definition 3.1, there called U-spectra" |
| question on PW18's BO | answered | 10.3: "It is isomorphic, as a T-prespectrum, to PW18's BO … th = u·β for a unit u of GW^[0]_0(S); multiplication by u^n on level n is the isomorphism"; PW18 (7.1), p. 20 read (PW18 line 817) |
| question on the sign of 10.1 (iii) | open | asked again above |

Pattern sweep. The pattern of F01 (a proof step of a supplier section used as if stated) was looked for in every needs line of Layers 3, 6, 11 and 12: none remains. The pattern of C04 (a colimit over maps that do not exist or do not commute) is what R01 finds in 4.3. The pattern of C03 (a library convention left implicit) was checked at `FormalGroup.heightIdeal`, the Lazard grading and the projective-bundle convention, each of which has its witness in the Conventions.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 axioms (sample) | rank-one (PB); ∅; zero theory | ℙ(L) = X, basis {1}; A*(∅) = 0 so (∅ → X)_* = 0; zero functor satisfies (D1)–(EH) | holds; Vis19 Definition 2.1 has the same six items and adds (EXCI), which 0.4 separates | none |
| 0.2 (vi), headline 1 | ℙ¹ × ℙ¹; CH*; K₀[β, β⁻¹] | [Δ] = u + v + a₁₁uv, π_*: [ℙ¹] = 2[ℙ¹] + a₁₁; CH: 0; K: a₁₁ = −β, π_*(1) = χ(O)β^(0+1) = β | holds | none |
| 0.4 (sample) | Z = ∅; Z nonreduced; − ⊗ R | A_*(∅) = 0, j = id; projective V → Z from smooth V factors through Z_red; colim(A_*(V) ⊗ R) = (colim A_*(V)) ⊗ R, right exact | holds | none |
| 2.1–2.2, headline 2 (sample) | m = 0, 1, ∞; p = 2; K(p, m)_* | I(0) = ⊥, I(1) = (p); ℓ₁ = −v₁/2, a₁₁ = v₁, x³-coefficient of the F-sum 2v₁² against 0 for the plain sum; F-sum with one term v_m x^(p^m); BP_*/I(m) = 𝔽_p[v_m, …] | holds with the F-sum | none |
| 3.1 Check (sample) | p(s) = s² + 2s over ℚ | p′ = 2s + 2 vanishes at −1 ∉ V; p⁻¹(0) = {0, −2}, meets V in {0} with residue field ℚ | holds | none |
| 3.2 (i) Day convolution (changed) | index category at X; F = G = j(𝔸¹); S = ∅; unit | (X, X, Δ) receives a unique map from each (X₀, X₁, (f₀, f₁)) in the opposite of the comma category, g_i = f_i; j(𝔸¹)(X)² = Hom(X, 𝔸²); P(Sm_∅) = Spaces; j(S)(X) = ∗ | holds | none |
| 3.2 (i) localization monoidal (changed) | generators × j(Y) | (X × 𝔸¹ → X) × Y is the projection of X × Y; a covering sieve of X times Y is a covering sieve of X × Y | holds | none |
| 3.3 (sample) | S⁰; ∗; (𝔸¹)₊ | ∗ ⊔ ∗ unit; ∗ ∧ A = cofibre of A → A = ∗; (𝔸¹ × X)₊ ≃ X₊ | holds as planned in §E5:presentability.7 | none |
| 4.3 (ii) stabilisation | n = 0, N = 0 | kills e₂ against kills e₁ in Gr(1, 2) = ℙ¹; with Q ↦ O ⊕ Q both kill e₂ | fails as written | R01 |
| 4.3 (ii) direct sum | n = m = 1, N = M = 1; general j(N) | kernels ⟨e₃⟩ against ⟨e₂⟩ in Gr(2, 3); j(N + M) = j(N) forces j ≡ 1, then the M-transition forgets coordinate N + 1 against 1 | fails for every choice of coordinate projections | R01 |
| 5.1–5.2 (sample) | 𝔸ⁿ; Spec L, L/k finite separable; 𝔾_m; conic without point | 𝔸ⁿ ≃ ∗; an element of O(U)[t] separable algebraic over k is constant for reduced U, so Spec L is rigid and π₀ = Spec L has no k-point; units of O(U)[t] are those of O(U); π₀^s(X)(k) → π₀^(A¹)(X)(k) onto, so X(k) ≠ ∅ | holds | none |
| 6.1–6.2 (sample) | left adjoint of (s, t); F_n; right adjoint of ev_m; truncated Σ^∞X | Map((X → X ⊔ Y), f) = Map(X, s f) × Map(Y, t f); Map(F_n X, E) = Map(X, E_n); levels Ω_T^(m−k)X for k ≤ m, ∗ above; Map(F_m(A^m ∧ X), E) = Map(X, Ω^m E_m) = Map(X, E₀) | holds | none |
| 6.4, headline 3 (sample) | (p, q) = (2, 1), (1, 1), (−1, −1); S = ∅ | T; 𝔾_m; (S¹)^∧1 ∧ T^∧(−1); both sides 0 | holds | none |
| 7.2, headline 4 | m = 1, 2, 4; real points | (4m − 1, 2m) − (2m, m) = (2m − 1, m) = (1, 1), (3, 2), (7, 4); θ ↦ [cos θ : sin θ] has period π | holds | none |
| 7.3 (sample) | M = {1}; m_i = μ₁⋯μ_i; (𝟙/m)_Λ | identity; μ_k divides m_j for j ≥ max(i, k); m invertible so the cofibre is 0 | holds | none |
| 9.2 (sample) | reduced group of (ℙ¹, ∞); F∘H; H∘F | GW^[1]_0(ℙ¹_S) = GW^[1]_0(S) ⊕ GW^[0]_0(S)β, β restricts to 0 at ∞, kernel GW^[0]_0(S)β; 1 + duality = 2 on ℤ; ⟨a⟩ ↦ ⟨1, −1⟩ | holds; Sch17 Theorems 9.6–9.10 and Lemma 9.12 have the hypotheses used (regular Noetherian separated X has an ample family) | none |
| 10.1 (i) zigzag (changed) | level m | terms T^∧(m−n) ∧ E_n for n ≤ m, ∗ beyond; backward maps identities for n < m; colimit E_m; right adjoint of ev_m checked above | holds | none |
| 10.1 bonding maps, (ii), Check 1 | Gr(0, ∞) → Gr(1, ∞) | not defined on the colimit by the squares of 4.3 as written | rests on 4.3 (ii) | R01 |
| 10.2, headline 5 | n = 0, i = 0; sign | [Σ^∞X₊, Σ^(2n−i,n)KGL] = [S^i ∧ X₊, K]; (−1)^(n+1)b = (−b)(−1)ⁿ | holds | none |
| 10.3 KQ ≅ BO (changed) | X = S, n = 0 | x ↦ x·th and x ↦ x·β both bijective GW^[0]_0(S) → reduced GW^[1]_0(T) (PW18 (7.1); 9.2 (iii)), so th = uβ with u a unit; u^(n+1)βx = (uβ)(uⁿx) | holds | none |
| 11.1 three steps (changed) | ∅; a square; a projection; right adjoint G; R = 0 | M̃(initial) = 0 = M(∅); M̃ of the pushout is M(U) ⊔_(M(W)) M(V) ≃ M(X); M(X × 𝔸¹) ≃ M(X); Map(v, Gd) = Map(M̃v, d) so Gd is local; DM = 0 | holds | none |
| 11.2 (iv) (sample) | i ≥ 2; i = 1; s = −1 | Hom(R(i)[2i], R(1)[2 + s]) = Hom(R(i − 1)[2i − 2], R[s]), a summand of reduced H^(s−i+1)_Nis(𝔾_m^∧(i−1), R) = 0; Hom(R(1)[2], R(1)[2]) = R; the same for s = −1, so no lim¹ | holds | none |
| planned §4.21 (changed) | D(ℤ) with 0 → ℤ; shifts added; unit at M(X) | ℤ[−1] local and ℤ not; with all n the local objects are shift-closed; Map(G′, G) → Map(G′(1), G(1)) bijective on compacts (§4.9), Hom(R(1), −) preserves colimits because M(X)(1) is a summand of M(X × 𝔾_m)[−1] | holds; two wordings | C01, C02 |
| 12.1 with planned §E5:presentability.8 (sample, changed) | 𝟙, Σ^(±1,0)𝟙; orthogonality | `le_shift` with n = 0: a = 1 gives `le (-1)`, a = −1 gives `le 1`; `zero'` is Hom(`le 0`, `ge 1`) = 0; [Σⁿg, E] over n ≥ 0 and g = Σ^(p,q)Σ^∞X₊ with p − q ≥ 0 is all (a, b) with a − b ≥ 0 | holds | none |
| 12.2 (sample) | Σ^(2,1)Σ^∞X₊; q ≤ 0; E in Σ^(2q+2,q+1)SH^eff | Σ^(1,0)Σ^∞(𝔾_m ∧ X₊), a retract of Σ^(1,0)Σ^∞(𝔾_m × X)₊; f_q E = E; f_(q+1)E = f_q E = E so s_q E = 0 | holds | none |
| 12.3–12.4, headline 6 | Σ^(2,1) on generators; Σ^(−1,0)𝟙 over a field; 𝟙 → kq; kq_Λ | cofibre of Σ^∞(𝔾_m × X)₊ → Σ^∞(𝔸¹ × X)₊; π_(−1,0) = π_(0,0)𝟙 ≠ 0 with s − w = −1, and the group is the section of the sheaf over Spec k; [𝟙, kq] = [𝟙, KQ] = GW(k); f̃₀(colim KQ) = colim f̃₀KQ | holds | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | BordismFormalGroups §1.5, §5.1 | yes, on main | yes | §1.5 writes `[p]_F(x)=Σ^F_(i≥0) v_i x^(p^i), v₀=p` for Araki's generators |
| 3.2 | GeneralizedCohomology §2.11 | yes, on main | yes | Day convolution on space-valued presheaves, n-ary left Kan extension, universal property |
| 3.2 | EnhancedDerivedSheaves §E0.3, §E0.8, §E2.7, §E3.2, §E5:abstract.3, §E5:presentability.1 | yes | yes | §E0.8 is now cited only for its stated results |
| 11.1 | GeneralizedCohomology §2.11 | yes | yes | the monoidal universal property |
| 11.1 | EnhancedDerivedSheaves §E3.2 | yes | yes | *adjointFunctorTheorem*, *localization_mapEquiv* |
| 11.1 | EnhancedDerivedSheaves §E5:abstract.3 | yes | yes | tensor-compatible localization and relative adjunctions |
| 11.1 | EnhancedDerivedSheaves §E5:presentability.1, .2 | yes | yes | *compactObjects*; *tensorInversion* with the cyclic condition and the telescope |
| 11.1 | EnhancedDerivedSheaves §E5:presentability.7 | planned; the layer on main ends at .6 | as planned in the contracts | N02 |
| 11.1 | MotivesAndAlgebraicCycles §4.6, §4.9, §4.11, §4.12 | yes | yes | §4.6 unbounded DM_eff with compact generation; §4.9 cancellation on DM_eff,− and on compact objects; §4.11 DM_gm and the cyclic condition; §4.12 M(𝔾_m) and M(ℙⁿ) |
| 11.1 | MotivesAndAlgebraicCycles §4.21 | planned; Layer 4 on main ends at §4.20 | as planned | C01, C02 |
| planned §4.21 | MotivesAndAlgebraicCycles §4.2, §4.3, §4.6, §4.9, §4.12 | yes | yes | §4.2 ⊗_tr with R_tr(X) ⊗_tr R_tr(Y) = R_tr(X × Y); §4.6 the tensor ideal |
| planned §4.21 | EnhancedDerivedSheaves §E1.3, §E3.2, §E5:abstract.3, §E5:presentability.1 | yes | yes | §E1.3: the nerve of complexes to D∞(A) is a Dwyer–Kan localization at quasi-isomorphisms; §E5:abstract.3: monoidal model localization |
| 12.1 | EnhancedDerivedSheaves §E5:presentability.8 | planned | as planned | N02 |
| planned §E5:presentability.8 | EnhancedDerivedSheaves §E0.4, §E3.2, §E5:presentability.1–.2 | yes | yes | *presentableCoreflector* is in §E3.2 |
| 10.3 | GeometryOfNumbersAndQuadraticArithmetic §6.10; QuadraticFormInvariants §4A | yes | yes | unchanged citations of a changed section |

## Duplication and ownership

Searched again by object on main and at the open heads: very effective spectra, A¹-connected schemes, algebraic cobordism, motivic Thom spaces, T-spectra and SH(S), Day convolution, and the ids E5:presentability.7–.9. No roadmap on main or open states the motivic objects; the mentions of motivic spectra in MotivesAndAlgebraicCyclesPartII concern DM_et and Berkovich motives. Day convolution is owned by GeneralizedCohomology §2.11 and is now cited, not restated. No id this README cites is dropped by an open pull request or defined only by an open revision; no open pull request changes this roadmap; it is not a second copy. The one citation that resolves nowhere, MotivesAndAlgebraicCycles §4.21, is the planned section under the next free id.

Overlap check: read BordismFormalGroups, MotivesAndAlgebraicCyclesPartII, EnhancedDerivedSheaves, QuasicoherentSheavesOnPrestacks; BP_* and the invariant ideals: BordismFormalGroups; presentability, formal inversion and (planned) pointed objects and generated t-structures: EnhancedDerivedSheaves; nothing shared with MotivesAndAlgebraicCyclesPartII or QuasicoherentSheavesOnPrestacks.

## Supplier order

    candidate: MotivicHomotopyAndCobordismDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
    depcheck: 33 roadmaps, 131 edges, 0 problem(s)

No UPWARD or CYCLE line. All ten supplier roadmaps are on main. The README has no gap token and no "must provide" line; the three planned supplier sections go to roadmaps on main, at the end of their layers, under the next free ids.

## Verified sound

- Principles: no route-specific shortcut, no re-planned roadmap, no algorithm, no source's arrangement.
- Sources, the seeded sample (15 targets) and the locators the repair added, read at the text: Vis19 Definition 2.1 (p. 5), (EXCI) (p. 6), Definition 2.4 (p. 7); Vis24 §1 (p. 3), §3.2 (pp. 6–7); BH21 §2.2 (p. 13), §4.1 (p. 19), Remark 15.24 (p. 90), Proposition A.2; Rob15 Theorem 5.2 and Remark 5.3 (p. 98), Corollary 5.4 (p. 99), Corollaries 5.9 and 5.11 (pp. 101–102); HA Propositions 1.4.4.11 and 4.8.1.10 (p. 710), Corollary 4.8.1.12 and Remark 4.8.1.13 (p. 711); Hov01 Definitions 1.1 and 3.1; PPR09K Definitions A.25, A.28, A.29; Hoy15 §2.1, Lemmas 2.1–2.2 (p. 4), Theorem 2.3 (p. 5); AM11 Definition 2.1.8, Corollary 2.1.5, Lemma 2.1.11; RSO24 §1; Sch17 Definition 9.1 (pp. 77–78), Theorems 9.6–9.7 (p. 81), 9.8 (p. 82), 9.10 and Lemma 9.12 (p. 85); CD19 Proposition 5.1.12 (p. 171), Definition 5.2.16 (p. 190), 11.2.16 and Definition 11.2.17 (pp. 317–318); PW18 §7, (7.1) (p. 20), Definition 7.1 and Theorems 7.2, 7.5 (p. 21); Voe02 §§1–2; SO12 Definition 5.5 (p. 21), Lemma 5.6 and Theorem 5.7 (p. 22); Bac17 §3, Proposition 4 and the remark after it; ARO20 (1.6), Definition 2.1 (p. 3), Remark 2.2 (p. 4); PPR08 §2.1 (pp. 8–9). All agree with the text except the two pages of N01 and the attribution of C01. No locator was flagged by the author as unverified.
- Adversarial pass: the 26 rows above; the rows of round 2 that carry computed values were relied on for 0.3, 1.2, 4.2, 7.1, 8.2 and 9.1.
- Library at the pins: `CategoryTheory.Triangulated.TStructure` with `le_shift (n a n' : ℤ) (h : a + n' = n)` and `zero'` (`le 0`, `ge 1`) in `Mathlib/CategoryTheory/Triangulated/TStructure/Basic.lean`; `FormalGroup.heightIdeal` and `FormalGroup.heightIdeal_zero` in `TauCeti/RingTheory/FormalGroup/Height/Ideal.lean`; the files named for `Module.Grassmannian.scheme` and `SSet.coslice` exist. The other names were resolved in round 2 and are unchanged.
- Lean form and elaboration: not available (this lane does not elaborate), and a design has no `Suggested.lean`. Headlines from the Summary: the formal group law of an oriented theory; Brown–Peterson quotients; SH(S) as Ω-T-spectra; the Hopf element; KGL and KQ; very effective covers and kq. For the package: the first two are statable at the pins on `FormalGroup`, `TauCeti.LazardRing.lift` and `FormalGroup.heightIdeal` once a structure for 0.1 is written; the other four have no ∞-categorical carriers at the pins and are to be named in the module docstring.
- Downstream use: RSO24 (1.5), the exact sequence 0 → K^M_(2−n)(F) ⊗ Λ/24 → π_(n+1,n)𝟙_Λ → π_(n+1,n)kq_Λ → 0 for a field F of exponential characteristic c ≠ 2 and Λ = ℤ[1/c], 6 clauses: field base with 1/2 → Conventions and 12.4; Λ and 𝟙_Λ → 7.3; π_(n+1,n) → 7.1; kq_Λ → 12.4 (through 10.3, 9.2, 12.3 and the planned §E5:presentability.8); the unit map 𝟙_Λ → kq_Λ → 10.3 with 12.4 (i); Milnor K-theory → outside this roadmap (K-theory roadmaps on main).
- Downstream use: Vis24 Theorem 1.4, P(m)*_iso = P(m)*_Num and K(m)*_iso = K(m)*_Num for flexible k and 1 ≤ m ≤ ∞, 5 clauses: theory with localisation → 0.4; P(m)*, K(p, m)* → 2.2, m = ∞ included; A*_Num → 0.5; anisotropic classes and flexible fields → the consumer's own, outside this roadmap by its scope.
- Downstream use: MGL as an object of SH(S) with its Thom class and orientation (DV25 §2; 10.1), 4 clauses: SH(S) → 6.3–6.4; levels Th(γ_n^∨) → 4.2–4.3; bonding maps on the colimits → 4.3 (ii), which fails as written (R01); the orientation condition → 8.2 with 10.1 (iii) (see the first question).

Source independence: 11 passages compared with 10 sources, none shared beyond clauses the mathematics forces (the axiom labels of 0.1, the formula of Sch17 Theorem 9.10); largest share Lev02, 23 of 174 locators; contents compared with Lev02 (six sections): independent, since Layers 0.1–0.2 and 1.1 meet §§1–3 in an order their needs lines force (1.1 needs 0.2, 0.2 needs 0.1) and 0.3–0.5, 1.2 and Layers 2–12 have no counterpart there.

Research link: Layers 7 and 12 are the vocabulary of Röndigs–Spitzweck–Østvær (2024) on the second motivic stable stems; Layers 0–2 that of Vishik (2024) on isotropic and numerical equivalence; Layers 6, 8, 10 that of Du–Vishik (2025) on the Balmer spectrum of SH(k). Rests on the README's consumers section and on RSO24 §1 and Vis24 §§1 and 3, which I read.

## Not verifiable

- LM07 (Levine–Morel's book): recorded as uncertified; its two locators were not read. The definitions they support were checked against Lev02 and Vis19.
- Locators outside the sample and outside the repairs were not opened this round: LP09, DI13, NSO09 §6.2, and the Introduction locators of Fas25, LS25, DV25, AHI25; Lev02 was read in full in round 2 and not reopened.
- The identification asked about in the first question.
- Elaboration: not available in this lane, and the design has no Lean file.

Automatic checks set aside as false positives: the one citation found nowhere, MotivesAndAlgebraicCycles §4.21, is the section this design plans to add there, under the next free id.

## Source issues

- **Misprint** in ARO20 at Remark 2.2, p. 4: the source says the very effective cover with index q of E is the effective cover f₀ of the connective cover; it should be the cover with index 0, as Definition 2.1 uses; affects nothing.

## For the human reviewers

- Scope: by its own description the roadmap is "a dictionary": 13 layers of definitions with basic properties and no research theorem proved; its main sources are refereed (MV99, PPR08, Hoy15, Sch17, PW18).
- Scope: the design plans three new sections in two roadmaps on main (EnhancedDerivedSheaves §E5:presentability.7–.8, MotivesAndAlgebraicCycles §4.21); the first two ids are also used by the open pull request 5451.
- Licence: LM07 is cited by locator without the text (uncertified in the manifest); Voe02 and HA are recorded from author pages.
- Not tested: nothing; the source with the largest share (Lev02) was read in full in round 2 and its contents compared again.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5ad79bab2336cf1b67cf03e28164f8606ab323d0", "job": "REV-DESIGN-MotivicHomotopyAndCobordismDictionary~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->

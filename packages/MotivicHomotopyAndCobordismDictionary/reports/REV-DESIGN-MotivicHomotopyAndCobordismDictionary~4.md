<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35446#issuecomment-7754850419 -->
Review (claude) of c1fcc2c

Verdict: accepted

**Source independence:** 10 passages compared with 9 sources (Lev02, Vis24, PPR08, NSO09, SO12, AM11, Rob15, ARO20, MV99), none shared beyond what the mathematics forces (the axioms of 0.1, the four steps of the construction in 1.1); largest share Lev02, 23 of 177 locators; contents compared with Lev02 (six sections): independent, since 0.1–0.2 and 1.1 meet §§1–3 in an order their needs lines force (0.2 needs 0.1, 1.1 needs 0.2) and 0.3–0.5, 1.2 and Layers 2–12 have no counterpart there.

**Research link:** Layers 7 and 12 are the vocabulary of Röndigs–Spitzweck–Østvær (2024) on the second motivic stable stems; Layers 0–2 that of Vishik (2024) on isotropic and numerical equivalence; Layers 6, 8, 10 that of Du–Vishik (2025) on the Balmer spectrum of SH(k). Rests on the README's consumers section and on RSO24 §1 and Vis24 §§1 and 3.2, which I read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted. The one finding of round 3 (the direct-sum and stabilisation
maps of 4.3 did not commute with the transitions) is repaired, and the repaired conventions survive
recomputation on the instances that refuted the earlier text and on the general case; both small
corrections and the two format notes that asked for a change are applied. No finding remains. There
are one small correction and two format notes, none blocking, and one question for the author.

## C01 — "ℤ × Gr(∞, ∞)" in the Checks of 9.1 and 10.2 is a space the README never defines.

A reader who goes from the third Check of 9.1 ("K ≃ ℤ × Gr(∞, ∞) in H•(S)") or the fourth Check of
10.2 back to 4.3 finds only Gr(n, N), Gr(n, ∞) and ℙ^∞ there, so cannot tell which colimit is meant.
The stabilisation maps Gr(n, ∞) → Gr(n + 1, ∞), Q ↦ O ⊕ Q, of 4.3 are exactly what is needed: one
clause in 4.3, or at the first use, saying that Gr(∞, ∞) is the colimit of the Gr(n, ∞) along the
stabilisation maps (the space SchemeKTheoryOperations §6.9 writes Gr) settles it. No stated result
changes: both uses are cited Checks.

## N01 — The ids §E5:presentability.7 and .8 are also used by an open revision of EnhancedDerivedSheaves.

On main the layer ends at §E5:presentability.6, so .7 and .8 are the right ids for the two planned
sections. The open revision of EnhancedDerivedSheaves that accompanies PresentableNCategories adds
units under the same two ids (the internal Hom of PrL; spectra as an idempotent algebra). The second
to merge renumbers its addition and its citations.

## N02 — The fourth Check of 12.3 concludes "SH(S)^veff is not triangulated" from a computation over a field.

The witness (Σ^(−1,0)𝟙 is not very effective) is computed over a field k, so the conclusion it
supports is about SH(k)^veff. Writing "SH(k)^veff" there, or "for S the spectrum of a field", makes
the sentence say what the Check shows.

## Questions for the author

- 10.1 (iii) now says that the identification (ℙ¹, ∞) ≃ T of 4.1 and that of PPR08 are the same
  zigzag of the standard covering and that both point ℙ¹ at ℙ⁰ = ∞; I read PPR08 §1.2, p. 3 (PPR08
  lines 98 and 115–118) and this is what it says. The repair report leaves open the sign of the chart
  coordinate on ℙ¹ ∖ ∞ (x/y or −x/y), which PPR08 does not write. As far as I can see this cannot
  change the statement: the two choices differ by the linear automorphism t ↦ −t of the trivial line
  bundle over S, and the class Σ_T(1) of MGL is the Thom class of that bundle, which a bundle
  automorphism preserves; on K₀ and on ordinary cohomology I computed the restriction of z*(th) to
  ℙ¹ as −b and as minus the class of a point (table below). I did not find the naturality of Thom
  classes under bundle isomorphisms stated with a locator in PPR08 in the pages I read. Would the
  author add that clause with its locator, so that the remaining choice is visibly immaterial?

## Repairs of round 3

| remark | status | repaired passage |
|---|---|---|
| F01 direct-sum and stabilisation maps do not commute with the transitions | repaired | 4.3: "the projection O^(N+1) → O^N that forgets the last coordinate"; "the stabilisation maps Gr(n, N) → Gr(n + 1, 1 + N), Q ↦ O ⊕ Q on O^(1+N) = O ⊕ O^N, with the new coordinate first"; "the direct-sum maps Gr(n, rn) × Gr(m, rm) → Gr(n + m, r(n + m)) for r ≥ 1 … sends the j-th run of n + m to the j-th run of n followed by the j-th run of m"; (ii): "both composites Gr(n, N) → Gr(n + 1, 2 + N) send a quotient q of O^N to the quotient (a, v, b) ↦ (a, q(v))"; 10.1: "T ∧ Th(γ_n^∨) ≃ Th(O ⊕ γ_n^∨) → Th(γ_(n+1)^∨)". Recomputed below |
| C01 tensor ideal attributed to CD19 Definition 5.2.16 | repaired | §4.21 contract: "then on the 𝔸¹-localization of CD19 Definition 5.2.16 (p. 190), since §4.6's 𝔸¹ kernel is a tensor ideal"; §4.6 on main states "that the `𝔸¹` kernel is a tensor ideal" |
| C02 "since R(1) is compact" | repaired | §4.21 contract: "− ⊗ R(1) sends each compact generator M(X) of §4.6 to a compact object, a direct summand of M(X × 𝔾_m)[−1] by §4.12 and M(X) ⊗ M(Y) ≃ M(X × Y) (§4.6), so its right adjoint preserves colimits" |
| N01 two pages | repaired | 12.2 and References: "Voe02 §2, p. 372"; 3.1 and References: "Proposition A.2 and the paragraph after it, pp. 103–104"; manifest agrees |
| N02 shared ids | settled | marked not actionable with a reason that holds (main's layer ends at .6); kept as N01 above, not re-raised |
| N03 "a section this roadmap adds" | repaired | Layer 11: "MotivesAndAlgebraicCycles §4.21, at the end of that roadmap's Layer 4, supplies:"; Layer 12, the two Scope bullets and the two contract headings likewise; the phrase occurs nowhere in the README |
| question on 10.1 (iii) | partly answered | 10.1 (iii) and the new base-point Check of 4.3; the residue is the question above |
| question on ARO20 Remark 2.2 | not taken up, and not needed | the Check of 12.3 cites Bac17 Proposition 4 first; I derived f̃₀E ≃ f₀(τ_(≥0)E) over a perfect field from the statements the Check cites (table below) |

Pattern sweep. The pattern of F01 (a map of colimits defined from squares that do not commute) was
looked for at every other colimit over schemes or levels: the transitions of Th(γ_(n,N)^∨) (pullback
squares along i_N, commute), the classes [O] − [O(−1)] on the ℙ^N in 10.2 (iii) (i_N* γ = γ), the
restrictions of 11.2 (iv), the zigzag of 10.1 (i) and the telescope of 7.3 (i): none has it. The
pattern of C01 (a locator attached to a clause the source does not state) was checked on every
locator of the sample; none found.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.3 stabilisation against i_N (changed) | general q; n = N = 0 | via Gr(n+1, 1+N): O ⊕ O^N ⊕ O → O ⊕ O^N → O ⊕ Q, (a, v, b) ↦ (a, q(v)); via Gr(n, N+1): O ⊕ (O^N ⊕ O) → O ⊕ Q, the same; n = N = 0: both are the quotient of O² with e₁ ↦ 1, e₂ ↦ 0 | holds | none |
| 4.3 negative control Q ↦ Q ⊕ O (new Check) | n = N = 0 | through Gr(1, 1): kills e₂; through Gr(0, 1): O¹ ⊕ O → 0 ⊕ O kills e₁ | Check true | none |
| 4.3 run system against the transitions in r (changed) | n = m = 1, r = 1 → 2; general | via Gr(2, 2): then forget run 2 = (e₃, e₄); via Gr(1, 2)²: run 1 = (e₁, e₂) ↦ first coordinates, run 2 ↦ second coordinates, killed; in general run r + 1 of n + m maps to the runs r + 1 of n and m, killed on both sides | holds | none |
| 4.3 negative control, block sum (new Check) | n = m = N = M = 1 | sum then i₂: kernel ⟨e₃⟩; i₁ on the first factor then O² ⊕ O¹: kernel ⟨e₂⟩ | Check true | none |
| 4.3 cofinality, n = 0, associativity, unit (changed) | n = 2, r = 1 → 2; n = 0; (1, 1, 1), r = 2; unit | Gr(2, 2) → Gr(2, 4) forgets two coordinates = i₃ ∘ i₂; Gr(0, r·0) = Gr(0, 0) = S and Gr(0, N) = S; run j of O⁶ ↦ (run j of n, of m, of l) in both bracketings; Gr(0, 0) × Gr(m, rm) → Gr(m, rm) the identity | holds strictly | none |
| 4.3 against PPR08 (changed) | PPR08 §2.1 | PPR08 lines 310–333: n-planes in a product of n copies of 𝔸^m, transition 𝔸^m × 0 ⊂ 𝔸^(m+1) in each copy, product V × W; reading the j-th coordinates of the n copies as run j gives r = m runs of n, the new coordinates forming the last run | agrees | none |
| 4.3 base point (new Check); 4.1 coordinates (changed) | ℙ¹ = Gr(1, 2) | stabilisation of Gr(0, 1): (a, v) ↦ a, so x = e₁ ↦ 1, y = e₂ ↦ 0, the point [1 : 0] = ∞ of 4.1; forgetting the first coordinate: [0 : 1] = 0; 9.1's x vanishes at [0 : 1] = 0 and is a unit at ∞, so the Koszul complex is acyclic at the base point | consistent in 4.1, 4.3, 8.2, 9.1, 10.1 | none |
| 4.3 (iii) and the bonding map of 10.1 (changed) | n = 0 | pullback of γ₁ along Gr(0, N) → Gr(1, 1 + N) is O = O ⊕ γ₀; Th(O ⊕ γ₀^∨) = Th_S(O) = T = T ∧ S⁰ (4.2 (ii)), the fibre over ℙ⁰ | holds | none |
| 10.1 (iii) sign (changed) | K₀; ordinary cohomology; the law of MGL on ℙ¹ | Koszul Thom class: z*th(L) = 1 − [L^∨], for L = O(−1) on ℙ¹: 1 − [O(1)] = −[O(1)](1 − [O(−1)]) = −b since b² = 0; c₁(O(−1)) = −[pt]; in any oriented theory c₁(O(−1)) = [−1]_F(ξ) = −ξ when ξ² = 0 | −Σ(1) in each | question |
| §4.21 full faithfulness (changed) | M(X); R = 0; compact G, G′ | M(X × 𝔾_m) = M(X) ⊗ (R ⊕ R(1)[1]) = M(X) ⊕ M(X)(1)[1], so M(X)(1) is a summand of M(X × 𝔾_m)[−1]; all zero for R = 0; Map(G′, G) ≅ Map(G′(1), G(1)) = Map(G′, Hom(R(1), G(1))) for compact G′ gives the unit at G; both functors preserve colimits | holds | none |
| 0.2 (vi), 1.2 third Check, headline 1 | ℙ¹ × ℙ¹; CH*; K₀[β, β⁻¹]; Ω_* by its relations | [Δ] = u + v + a₁₁uv pushes to [ℙ¹] = 2[ℙ¹] + a₁₁; CH: 0 = 0; K: π_*(1) = χ(O)β^(0+1) = β = −a₁₁; in Ω_*: c̃₁(L)²(1) has r = 2 > dim W = 1 with W = ℙ¹, so it vanishes by step 2 | holds | none |
| 0.3 (sample) | degrees; ℙ¹; a torsor | xβⁱ has degree −i and f_* adds d: −i + d = −(i − d); π_*(c₁^K(O(1))) = (1 − 0)β⁻¹β = 1; i_*(ξ^j) = ξ^(j+1) for 0 ≤ j ≤ r − 1, so A*(V) = A*(P)/⟨ξ, …, ξ^r⟩ is free on 1 | holds | none |
| 0.2 first Check | ℙ¹ × ℙ¹, K₀ | (1 − [O(−1, 0)])(1 − [O(0, −1)])β⁻² = [O_pt]β⁻², times −β: −[O_pt]β⁻¹ ≠ 0 | holds | none |
| 0.4, 0.5 | Z = ∅; θ surjective; f_*, f* | 0 → A_*(X) → A_*(U) → 0 with j = id; ⟨θx, θy⟩ = θ⟨x, y⟩ = 0; ⟨f_*y, x⟩ = ⟨y, f*x⟩ in both directions | holds | none |
| 1.2 (sample) | ψ = id; ψ to the zero ring; (PB) | Ω ⊗_𝕃 𝕃 = Ω; A = 0; − ⊗_𝕃 R of a free module on 1, …, ξ^(n−1) is free on the same | holds (i) under its stated hypothesis | none |
| 2.1–2.2 (sample), headline 2 | m = 0, 1, ∞; K(p, m)_*; Araki's recursion | `FormalGroup.heightIdeal F p n` is the span of the coefficients of [p]_F below degree pⁿ: n = 0 gives ⊥, n = 1 gives (p); killing v_i, i ≠ m, leaves v_m x^(p^m); pℓ_n = p^(pⁿ)ℓ_n forces ℓ_n = 0 for n ≥ 1; degrees 2(pⁱ − 1) ↔ 1 − pⁱ | holds | none |
| 3.1 second and third Checks | p(s) = s² + 2s over ℚ; constant presheaf on two points | p′ = 2s + 2 vanishes only at −1 ∉ V; p⁻¹(0) ∩ V = {0}; pullback of 2 → 2 ← 2 along identities is 2, F(∅) = 2 ≠ ∗ | holds | none |
| 4.1 (sample) | bidegrees; (iv) | (S¹)^∧(p−2q) ∧ T^∧q = S^(p−q) ∧ 𝔾_m^q; the 3-cycle has determinant 1 and SL₃(ℤ) is generated by elementary matrices | holds | none |
| 5.1–5.2 (sample) | 𝔸ⁿ; discrete sheaf; Spec L; 𝔾_m; real conic | 𝔸ⁿ ≃ ∗; π_i(F(U), x) = 0 for i ≥ 1; a separable algebraic element of K[t] is constant, so Spec L is rigid, and Spec L has no k-point; units of O(U)[t] for reduced U; X(k) → π₀^(A¹)(X)(k) is onto | holds | none |
| 6.1–6.2 (sample) | left adjoint of (s, t); F_n; A = S⁰; truncated Σ^∞X | Map((X → X ⊔ Y), f) = Map(X, sf) × Map(Y, tf); Map(F_nX, E) = Map(X, E_n), Map(F_(n+1)(A ∧ X), E) = Map(X, Ω_A E_(n+1)); Map(F_m(A^m ∧ X), E) = Map(X, Ω^m E_m) = Map(X, E₀) | holds | none |
| 6.3–6.4, headline 3 (sample) | (p, q) = (2, 1), (1, 1), (1, 0); S = ∅ | T; 𝔾_m; S¹; both sides zero | holds | none |
| 7.1 (sample) | Σ^(a,b); S | [Σ^(p,q)𝟙, Σ^(a,b)E] = π_(p−a,q−b)E; [𝟙, Σ^(p,q)E] = π_(−p,−q)E | holds | none |
| 7.2, headline 4 | m = 1, 2, 4; real points | join S^(4m−1,2m) → S^(2m,m): (2m − 1, m) = (1, 1), (3, 2), (7, 4); θ ↦ [cos θ : sin θ] has period π | holds | none |
| 8.2 (sample) | zero ring spectrum; convention change; independence of the map | Σ(1) = 0; −F(−x, −y) for x + y − βxy is x + y + βxy; (ts, (1 − t)s′): O^N ⊕ O^M → L is onto for every t | holds | none |
| 9.2 (sample) | F∘H, H∘F on a field; β at ∞ | 1 + duality = 2 on ℤ; ⟨a⟩(⟨1⟩ + ⟨−1⟩) = ⟨a, −a⟩ ≅ ⟨1, −1⟩; x is a unit at [1 : 0] | holds | none |
| 10.2–10.3, headline 5 | n = 0; sign; (p, q) | [S^i ∧ X₊, K] = K_i(X); (−1)^(n+1)b = (−b)(−1)ⁿ; Σ^(p,q) = Σ^(2q,q)Σ^(p−2q,0), level 0 of Σ^(2q,q)KQ is KO^[q], so [S^(2q−p) ∧ X₊, KO^[q]] | holds | none |
| 11.1–11.2 (sample) | S^(p,q); ℙ^N | S¹ ↦ R[1], 𝔾_m ↦ R(1)[1], so S^(p,q) ↦ R(q)[p]; reduced motive ⊕_(1≤i≤N) R(i)[2i], only i = 1 maps to R(1)[2] | holds | none |
| 12.1 (sample) | Mathlib's `le_shift`; generators | `le n X → le n' (X⟦a⟧)` when a + n′ = n: 𝟙 in `le 0`, Σ^(1,0)𝟙 in `le (-1)`; `zero'` is Hom(`le 0`, `ge 1`) = 0; (p + p′) − (q + q′) ≥ 0; f_♯Σ^(p,q)Σ^∞X₊ = Σ^(p,q)Σ^∞X₊ | holds | none |
| 12.2 (sample) | Σ^(2,1) on a generator; q ≤ 0 | Σ^(1,0)Σ^∞(𝔾_m ∧ X₊), a retract of Σ^(1,0)Σ^∞(𝔾_m × X)₊; Σ^(2q,q)SH^eff ⊇ SH^eff | holds | none |
| 12.3–12.4, headline 6 | Σ^(2,1) on generators; perfect field; kq_Λ | cofibre of Σ^∞(𝔾_m × X)₊ → Σ^∞(𝔸¹ × X)₊; for A very effective Map(A, f₀τ_(≥0)E) = Map(A, τ_(≥0)E) = Map(A, E), and f₀τ_(≥0)E is effective and connective, hence very effective by the equality the Check cites; f̃₀(colim KQ) = colim f̃₀KQ | holds; the conclusion of the fourth Check of 12.3 is over a field | N02 |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | SchemeAndStackFoundations §2.12, §2.13 | yes, on main | yes | §2.13: elementary distinguished squares, the square of an open cover, the sheaf criterion |
| 3.1 | SchemeKTheoryOperations §4.12 | yes | yes | "the empty-value condition and excision on every elementary distinguished square characterize Nisnevich Čech sheaf descent", for presheaves of spectra |
| 3.1 | EnhancedDerivedSheaves §E2.7 | yes | yes | *spaceSheaves* |
| 4.1 | SchemeAndStackFoundations §2.13 | yes | yes | Zariski squares |
| 4.3 | SchemeAndStackFoundations §4.14 | yes | yes | Grassmannians in the section on Hilbert and Quot schemes |
| 4.3 | SchemeKTheoryOperations §6.9 | yes | yes | "For regular Noetherian separated S, construct the pointed A¹-homotopy category, infinite Grassmannian and Morel–Voevodsky K-representability on Sm/S" |
| Layer 11 opening | MotivesAndAlgebraicCycles §4.6, §4.9, §4.12 | yes | yes | §4.6: unbounded DM_eff, compact generation, M(X) ⊗ M(Y) ≃ M(X × Y), the tensor ideal; §4.9: cancellation, also on the unbounded compact subcategory; §4.12: M(𝔾_m) ≃ R ⊕ R(1)[1] over any field |
| Layer 11 opening | MotivesAndAlgebraicCycles §4.21 | planned; Layer 4 on main ends at §4.20 | as planned in the contracts | the next free id |
| planned §4.21 | MotivesAndAlgebraicCycles §4.2, §4.3, §4.6, §4.9, §4.12 | yes | yes | §4.2: ⊗_tr with R_tr(X) ⊗_tr R_tr(Y) = R_tr(X × Y); §4.3: Nisnevich sheaves with transfers |
| planned §4.21 | EnhancedDerivedSheaves §E1.3, §E3.2, §E5:abstract.3, §E5:presentability.1 | yes | yes | §E1.3 *enhancedDerived*; §E5:abstract.3 tensor-compatible and monoidal model localization with the pushout-product and unit axioms |
| Layer 12 opening, 12.2 | EnhancedDerivedSheaves §E5:presentability.8 | planned; the layer on main ends at .6 | as planned in the contracts | N01 |
| 12.2 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | *compactObjects*, *IsCompactlyGenerated* |
| planned §E5:presentability.8 | EnhancedDerivedSheaves §E0.4, §E3.2, §E5:presentability.1–.2 | yes | yes | *presentableCoreflector* is in §E3.2 |
| Scope (two bullets) | MotivesAndAlgebraicCycles §4.21; EnhancedDerivedSheaves §§E5:presentability.7–.8 | planned | as planned | wording only |

## Duplication and ownership

Searched by object on main and at the open heads: very effective spectra, A¹-connected schemes,
algebraic cobordism, motivic spaces and spectra, MGL, Thom spaces, the smash product on pointed
objects, t-structures generated by a set, Grothendieck–Witt spectra, and the ids
E5:presentability.7–.9. No roadmap on main or open states the motivic objects. The pointed smash
product and the generated t-structure are stated nowhere (EnhancedDerivedSheaves mentions pointed
objects only as a need of its spectra); the only other units under E5:presentability.7–.8 are those
of N01, with other content. MotivesAndAlgebraicCycles has no ∞-categorical DM_eff;
MotivesAndAlgebraicCyclesPartII §10.1 defines the étale, transfer-free DM_et(k, ℤ) and says itself
that it is not the Nisnevich category of §4.11. No id this README cites is dropped by an open pull
request or defined only by an open revision; no open pull request changes this roadmap; it is not a
second copy of a roadmap on main. The one citation that resolves nowhere, MotivesAndAlgebraicCycles
§4.21, is the planned section under the next free id.

Overlap check: read BordismFormalGroups, MotivesAndAlgebraicCyclesPartII, EnhancedDerivedSheaves, QuasicoherentSheavesOnPrestacks; BP_*, Araki's generators and the invariant ideals: BordismFormalGroups; presentability, formal inversion and (planned) pointed objects and generated t-structures: EnhancedDerivedSheaves; nothing shared with MotivesAndAlgebraicCyclesPartII or QuasicoherentSheavesOnPrestacks.

## Supplier order

    candidate: MotivicHomotopyAndCobordismDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
    depcheck: 35 roadmaps, 136 edges, 0 problem(s)

No UPWARD or CYCLE line. All ten supplier roadmaps are on main and every cited section heading was
found there. The README has no gap token and no "must provide" line; the three planned supplier
sections go to roadmaps on main, at the end of their layers, under the next free ids, and their
statements stand in full in the supplier contracts for the package stage.

## Verified sound

- Principles: no route-specific shortcut, no re-planned roadmap, no upward or cyclic supply, no
  algorithm, no source's arrangement; no machine path, pull-request number, LaTeX delimiter or
  extraction line number in the README, the plan or the manifest.
- Sources, the seeded sample (15 targets), read at the text: Lev02 §1 and Examples 1.1 (pp. 57–58),
  Remarks 1.2 (p. 58), §2 with Remark 2.3, Examples 2.4 and Remark 2.5 (pp. 58–59), Theorem 3.6 and
  the four steps (pp. 59–60), §5 and Theorem 5.13 (p. 63), §6 (p. 64); Vis24 §1 (p. 3) and §3.2
  (pp. 6–7); MV99 §3.2: Lemma 2.13 and the homotopy sheaves (p. 110), Lemma 2.15 and Definition
  2.16 (p. 111), Proposition 2.17 and Corollary 2.18 (p. 112), Example 2.20 (p. 113), §4
  Propositions 3.7–3.8 (p. 138); PPR08 §1.1 and §1.2 with Definition 1.2.1 (pp. 3–4), §2.1 (pp.
  8–9); AM11 Definitions 2.1.2 and 2.1.4 (p. 10), 2.1.8 (p. 11); Rob15 Remark 4.17 (p. 88), Theorem
  5.2 and Remark 5.3 (p. 98), Remark 5.5 (p. 99), Definition 5.10 (p. 101); BH21 §4.1 (p. 19);
  Hoy15 §2 (p. 4) and Theorem 2.3; NSO09 §6.2 (pp. 16–17); SO12 Definition 5.5 (p. 21), Lemma 5.6
  and Theorem 5.7 (p. 22); ARO20 (1.6), Definition 2.1 (p. 3), Remark 2.2 (p. 4); RSO24 (1.5); DI13
  Remark 4.3. All agree with the README. No locator was flagged by the author as unverified. For
  Sch17, CD19, PW18, HA and Bac17 I relied on round 3, which read them at the same locators; the
  passages citing them are unchanged.
- Adversarial pass: the 29 rows above.
- Library at the pins, each declaration opened in the file the supplier contracts name: the eleven
  Mathlib names of "From Mathlib" (among them `CategoryTheory.Triangulated.TStructure` with
  `le_shift` and `zero'` in `Mathlib/CategoryTheory/Triangulated/TStructure/Basic.lean`) and the
  Tau Ceti names of "From Tau Ceti" (among them `FormalGroup.heightIdeal`, the span of the
  coefficients of the p-series below degree pⁿ, and `FormalGroup.heightIdeal_zero` in
  `TauCeti/RingTheory/FormalGroup/Height/Ideal.lean`; `TauCeti.LazardRing.grading`, whose docstring
  gives a_ij degree 2(i + j − 1); the projective bundle in the quotient convention). All exist.
- Lean form and elaboration: not available (this lane does not elaborate), and a design has no
  `Suggested.lean`. Headlines from the Summary: the formal group law of an oriented theory;
  Brown–Peterson quotients; SH(S) as Ω-T-spectra; the Hopf element; KGL and KQ; very effective
  covers and kq. For the package stage: the first two are statable at the pins on `FormalGroup`,
  `TauCeti.LazardRing.lift` and `FormalGroup.heightIdeal` once a structure for 0.1 is written; the
  other four have no ∞-categorical carriers at the pins and are to be named in the module
  docstring.
- Downstream use: RSO24 (1.5), the exact sequence 0 → K^M_(2−n)(F) ⊗ Λ/24 → π_(n+1,n)𝟙_Λ → π_(n+1,n)kq_Λ → 0 for a field F of exponential characteristic c ≠ 2 and Λ = ℤ[1/c], 6 clauses: field base with 1/2 → Conventions and 12.4; Λ and 𝟙_Λ → 7.3; π_(n+1,n) → 7.1; kq_Λ → 12.4 (through 10.3, 9.2, 12.3 and the planned §E5:presentability.8); the unit map 𝟙_Λ → kq_Λ → 10.3 with 12.4 (i)–(ii); Milnor K-theory → outside this roadmap (the K-theory roadmaps on main).
- Downstream use: Vis24 Theorem 1.4, P(m)*_iso = P(m)*_Num and K(m)*_iso = K(m)*_Num for flexible k and 1 ≤ m ≤ ∞, 5 clauses: theory with localisation → 0.4; P(m)*, K(p, m)* → 2.2, m = ∞ included; A*_Num → 0.5; anisotropic classes and flexible fields → the consumer's own, outside this roadmap by its scope.
- Downstream use: MGL as an object of SH(S) with its Thom class and orientation (DV25 §2; 10.1), 4 clauses: SH(S) → 6.3–6.4; levels Th(γ_n^∨) → 4.2–4.3; bonding maps on the colimits → 4.3 (ii), which now commutes strictly; the orientation condition → 8.2 with 10.1 (iii).

Source independence: 10 passages compared with 9 sources (Lev02, Vis24, PPR08, NSO09, SO12, AM11, Rob15, ARO20, MV99), none shared beyond what the mathematics forces (the axioms of 0.1, the four steps of the construction in 1.1); largest share Lev02, 23 of 177 locators; contents compared with Lev02 (six sections): independent, since 0.1–0.2 and 1.1 meet §§1–3 in an order their needs lines force (0.2 needs 0.1, 1.1 needs 0.2) and 0.3–0.5, 1.2 and Layers 2–12 have no counterpart there.

Research link: Layers 7 and 12 are the vocabulary of Röndigs–Spitzweck–Østvær (2024) on the second motivic stable stems; Layers 0–2 that of Vishik (2024) on isotropic and numerical equivalence; Layers 6, 8, 10 that of Du–Vishik (2025) on the Balmer spectrum of SH(k). Rests on the README's consumers section and on RSO24 §1 and Vis24 §§1 and 3.2, which I read.

## Not verifiable

- LM07 (Levine–Morel's book): recorded as uncertified; its two locators were not read. The
  definitions they support were checked against Lev02.
- Not opened this round: Sch17, CD19, PW18, HA, Bac17, Hov01, PPR09K, Vis19, LP09, and the
  Introduction locators of Fas25, LS25, DV25 and AHI25. The first five were read at their locators
  in round 3 and the passages citing them have not changed.
- The naturality of the Thom class asked about in the question.
- Elaboration: not available in this lane, and the design has no Lean file.

Automatic checks set aside as false positives: the one citation found nowhere, MotivesAndAlgebraicCycles §4.21, is the section this design plans to add there, under the next free id.

## Source issues

- **Misprint** in ARO20 at Remark 2.2, p. 4: the source says the very effective cover with index q of E is the effective cover f₀ of the connective cover; it should be the cover with index 0, as Definition 2.1 uses; affects nothing.

## For the human reviewers

- Scope: by its own description the roadmap is "a dictionary": 13 layers of definitions with basic properties and no research theorem proved; its main sources are refereed (MV99, PPR08, Hoy15, Sch17, PW18).
- Scope: the design plans three new sections in two roadmaps on main (EnhancedDerivedSheaves §E5:presentability.7–.8, MotivesAndAlgebraicCycles §4.21); the first two ids are also used by an open revision of EnhancedDerivedSheaves.
- Licence: LM07 is cited by locator without the text (uncertified in the manifest); Voe02 and HA are recorded from author pages.
- Not tested: nothing; the source with the largest share (Lev02) was read and its contents compared.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c1fcc2c81a17c78aad155179178195b16f19be6a", "job": "REV-DESIGN-MotivicHomotopyAndCobordismDictionary~4", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->

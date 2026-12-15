<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35004#issuecomment-7732621036 -->
Review (claude) of 043f80b

Verdict: needs_changes

**Source independence:** 30 passages compared with 13 sources, none shared beyond lists of conditions (closest: the ample model of 3.4 against BCHM Definition 3.6.4 and the family of pairs of 9.3 (a) against KOL23 Definition 2.2, N02); largest share KOL23, 35 of 186 citations; contents compared with KOL23: independent (it feeds 0.5, 0.6, 1.5, 3.4, 8.1 and Layer 9, from its chapters 1, 2, 3, 4, 6, 10 and 11, in an order of the roadmap's own).

**Research link:** the definitions are those in which BCHM (2006), Birkar (2011), Hacon–Witaszek (2020) and Bhatt et al. (2020) state the relative program, Hu–Keel (2000) Mori dream spaces, Donovan–Wemyss (2013) contraction algebras, Kuznetsov–Shinder (2023) Fano degenerations and Kollár (2023) KSB moduli; rests on those sources, read here.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The sentence of 2.4 that a D-flop is again a flopping contraction is false when K_Y is not ℚ-Cartier

   A reader of 2.4 (line 769) is told, with a citation of a chapter of KM98 that could not be opened, that the flop f⁺ of a flopping contraction satisfies the definition of 2.3 again. That definition asks K_X to be ℚ-Cartier, and nothing in 2.3 makes K_(X⁺) ℚ-Cartier: it is the strict transform of K_X, and it is the pullback of K_Y only when K_Y is ℚ-Cartier. The layer allows every normal Y in the pair setting, and there the sentence fails.

   The instance. Over ℂ let C₁, C₂ be curves of genus 2, w ∈ C₂ a Weierstrass point (so K_(C₂) ∼ 2w) and p ∈ C₁ a point with K_(C₁) − 2p not torsion. Put A = O(p), L = O(w), H = A ⊠ L on V = C₁ × C₂ and Y = Spec ⊕_m H⁰(V, mH), a normal affine threefold. Let X₁ = Spec over C₁ of ⊕_m A^m ⊗ H⁰(C₂, mL) and X₂ = Spec over C₂ of ⊕_m L^m ⊗ H⁰(C₁, mA). Each X_i is a locally trivial family of normal cones, has ring of functions that of Y, and X_i → Y is proper and an isomorphism off the zero section Z_i ≅ C_i, which lies over the vertex; the pullback of A (resp. L) has degree 1 on Z_i, so both maps are projective small contractions. On X₁ the fibre is the cone over (C₂, L), whose dualizing module is the free graded module generated in degree −2, so ω_(X₁) is the pullback of K_(C₁) − 2p from C₁: K_(X₁) is Cartier of degree 0 on Z₁, and X₁ → Y is a flopping contraction in the sense of 2.3. Take D = −π₁^*(p), so −D is ample over Y. The strict transform of π₁^*(p) on X₂ is the divisor of the section s ∈ H⁰(C₁, A) vanishing at p, read as a section of the pullback of L⁻¹; it is Cartier of degree −1 on Z₂, so D⁺ is Cartier and ample over Y and X₂ → Y is the D-flop. But the fibre of X₂ → C₂ is the cone over (C₁, A), whose class group is Pic(C₁)/ℤ·A; its canonical class is ℚ-Cartier only if n·K_(C₁) ∼ 2n·p for some n ≥ 1, which the choice of p excludes. So K_(X₂) is not ℚ-Cartier and X₂ → Y is not a flopping contraction.

   The smallest change is to add the hypothesis under which the sentence is immediate: "When K_Y is ℚ-Cartier (for instance Y Gorenstein, as for the cDV bases of Layer 6), K_(X⁺) = (f⁺)^*K_Y and a D-flop f⁺ is again a flopping contraction." On the instance above this says nothing, as it should, and the Atiyah flop (K_Z = 0) is covered. The instance would serve as a negative-control Check.

2. **F02** (P2) The stable families of 9.3 (a) and (b) ask for slc pairs on schemes over a discrete valuation ring, where 9.1 does not define them

   The definition of a stable family over a reduced base, 9.3 (b) (lines 1776–1779), cannot be evaluated on any family, so the notion that 9.3 exists to compare with (c) is not available. It tests "every discrete valuation ring R and every Spec R → S" and asks the base change to be locally stable in sense (a), that is, (X_R, X_c) slc. But 9.1 (lines 1675–1677) defines nodes, demi-normal schemes, K_X and slc pairs only for "a reduced scheme, locally of finite type over k", a field of characteristic ≠ 2, with ω•_X = p^!k. No discrete valuation ring is of finite type over a field, and for R = k[t]_(t) and X_R proper over R with nonempty generic fibre, the closed points of X_R all lie in the closed fibre, so X_R is not Jacobson and is not locally of finite type over any field. Take S = 𝔸¹_k and X = C₀ × S for a stable curve C₀: the third Check of 9.3 treats this product as stable in sense (c), while in sense (b) the condition "(X_R, X_c) is slc" has no meaning. The same holds in (a) whenever C is not of finite type over a field, and (b) carries no hypothesis on the characteristic at all, while 9.1 needs a ground field of characteristic ≠ 2 and 0.4, applied to the normalization, needs an excellent scheme with a dualizing complex.

   The sources do not have this gap: KOL23 Definition 11.9 is stated for a local k-algebra and Definitions 11.10–11.11 for a demi-normal scheme (p. 404–405; KOL23 lines 20231–20290), and p. 68 says the definitions 2.2–2.3 are meant for arbitrary schemes. The smallest change is in 9.1: let X be a reduced Noetherian excellent scheme of pure dimension with a dualizing complex ω•_X and residue characteristics ≠ 2, with ω_X the lowest cohomology sheaf as in 0.2, keeping "locally of finite type over k with ω•_X = p^!k" as the case of the Checks; and in 9.3 (a)–(b) say which complex is used (ω•_X = f^!ω•_C) and add to (b) that S is a scheme over a field of characteristic 0, or that the test rings R are excellent with residue characteristic ≠ 2. Tested on X = Spec R[x, y]/(xy − t) over R = k[t]_(t): X is regular and excellent, X₀ is two crossing lines, and (X, X₀) is lc by 0.4 (iv), so the family is locally stable, as the first Check of 9.3 finds over 𝔸¹.

**Summary.** All twenty remarks of the first round are repaired, and the repaired passages (the (S₂) lemma of 0.2, the local estimate of 0.4, the relative divisors of 9.3 (c), the comparison of Cox sheaves) survive recomputation. Changes are still needed for two reasons found in text the repairs did not touch: one sentence of 2.4, that a D-flop is again a flopping contraction, is false at the generality of 2.3, and the stable families of 9.3 (a) and (b) apply "slc" to schemes over discrete valuation rings, for which 9.1 does not define it. There are six small corrections and two format notes, none blocking.

Source independence: 30 passages compared with 13 sources, none shared beyond lists of conditions (closest: the ample model of 3.4 against BCHM Definition 3.6.4 and the family of pairs of 9.3 (a) against KOL23 Definition 2.2, N02); largest share KOL23, 35 of 186 citations; contents compared with KOL23: independent (it feeds 0.5, 0.6, 1.5, 3.4, 8.1 and Layer 9, from its chapters 1, 2, 3, 4, 6, 10 and 11, in an order of the roadmap's own).

Research link: the definitions are those in which BCHM (2006), Birkar (2011), Hacon–Witaszek (2020) and Bhatt et al. (2020) state the relative program, Hu–Keel (2000) Mori dream spaces, Donovan–Wemyss (2013) contraction algebras, Kuznetsov–Shinder (2023) Fano degenerations and Kollár (2023) KSB moduli; rests on those sources, read here.

## C01 — In 6.2 (iv) the invariants z and w are exchanged against the algebraic side, so the positive level set is X⁺, not Y

The algebraic map of 6.2 is x = as, y = bt, z = at, w = bs, with ℙ¹-coordinate [s : t] = [x : z]. With (s, t, a, b) = (z₁, z₂, z₃, z₄) this gives z = z₂z₃ and w = z₁z₄, while (iv) (lines 1293–1295) puts z = z₁z₄ and w = z₂z₃. With the invariants as written, [z₁ : z₂] = [x : w], and (x, w) = z₃·(z₁, z₂), so Q_τ → Z for τ on the stated side is Bl_(x,w) Z = X⁺ of 2.4, and (v) gives X. Exchange z and w in (iv); then (i), (iv), (v) and the cited identification of Q_τ with Y(ℂ) agree over Z.

## C02 — The first Check of 8.1 needs char k ≠ 2

The Check (lines 1607–1609) calls V(xy − z² − t) a ℚ-Gorenstein smoothing of the A₁ point with no hypothesis on the field, and 8.1 has none. In characteristic 2 the partial derivatives in x, y, z are (y, x, 0), so the fibre over t = c is singular at (0, 0, √c) and the generic fibre is not smooth. This is the pattern the first round corrected in 6.1 and 7.2; add "for char k ≠ 2" here as well (the use in 8.2 is in characteristic 0).

## C03 — 2.5 uses the log birational models of 3.1, which its needs line does not list

"A log birational model (3.1) (Y, Δ_Y) over S is a Mori fibre space for (X, Δ) when …" (line 806) rests on a definition of the next layer; the needs line of 2.5, the Dependencies of Layer 2 and the plan's prerequisites of 2.5 omit 3.1. No cycle arises (3.1 needs 0.3, 0.4, 1.1 and 1.2 only). List 3.1, or move the two predicates (a) and (b) to 3.1 beside the model conventions they parallel.

## C04 — The pullback g^* of 5.2 (a) and 5.3 is used on numerical classes, which needs the negativity lemma

5.3 defines g^*D′ = p_*q^*D′ on divisors and proves independence of W, then places g^*Nef(X′/S) in N¹(X/S); 5.2 (a) says f_i^* "identifies N¹(X_i) with N¹(X)" (line 1155). That a divisor numerically trivial over S pulls back to one requires B = p^*p_*q^*D′ − q^*D′ = 0 for a p-exceptional, p-numerically trivial B, which is the negativity lemma the Scope lists as stated nowhere. Either define g^*Nef(X′/S) as the set of classes of g^*D′ for D′ nef (then (ii) and (iii) hold as written, (iii) by approximating D′ by ample divisors), or mark the descent to N¹ as cited.

## C05 — 3.1 (i)–(ii) and 4.2 (i) hold by unfolding the definitions

Sense (a) of 3.1 is sense (b) with the clause "φ⁻¹ contracts no divisor" added, so (i) and (ii) (lines 884–888) ask an implementer for nothing; likewise λ_(i+1) ≤ λ_i in 4.2 (i) is the third datum of the definition. If they are sanity checks that the conventions are nested as intended, say so.

## C06 — 9.2 makes a locally stable pair proper, which repeats a redundancy of the draft of KOL23

9.2 (lines 1732–1734) lists "X proper" among the conditions of a *locally stable* pair. The draft does print properness there (KOL23 Definition 2.1, item 2.1.1) and then again as the extra condition for stable pairs (item 2.1.4), and adds that a locally stable pair is the same as an slc pair (KOL23 line 3193). With properness in the local notion, the fibres of the locally stable family V(xy − t) → 𝔸¹ of the first Check of 9.3 are not locally stable pairs. Move "proper" to the definition of a stable pair.

## N01 — "For some unit a" in the definition of a node (9.1, line 1680) does not say of which ring

KOL23 Definition 11.9 takes a unit of the completed local ring, which is what (ii) uses (Hensel's lemma). Say "a unit a of κ(x)[[y₁, y₂]]".

## N02 — The ample model of 3.4 follows BCHM Definition 3.6.4 clause by clause

Lines 958–961 list the conditions in the order of BCHM lines 1328–1333, and the family of pairs of 9.3 (a) (lines 1768–1771) lists those of KOL23 Definition 2.2 in its order. No run of more than five words is shared and the conditions are forced, so this is not a finding; for the first, stating the property of E first ("the fixed part E of p^*(K_X + Δ) over S is such that …") would remove the resemblance.

## Questions for the author

- 3.1 (d) and 2.3 still rest on KM98 by chapter. With R01 in mind: does KM98 state the flop of 2.4 for normal varieties in general, or only where K_Y is ℚ-Cartier (terminal threefolds)? The book could not be opened.
- 7.3: Tau Ceti has an abstract slope formalism for Harder–Narasimhan filtrations, which BridgelandStability cites. I did not open it; is slope stability of 7.3 meant to be an instance of it?

## Repairs of the first round

All repaired; each passage was read at the head reviewed.

| remark | state | repaired passage |
|---|---|---|
| F01 relative Mumford divisors undefined | repaired | 9.3 (c): "A *divisorial subscheme* … is a closed subscheme D such that O_D has no embedded points and Supp D has pure codimension one"; relative effective Cartier, generically Cartier and Mumford divisors follow, with two Checks |
| F02 (S₂) unowned | repaired | 0.2 (iv): "H^i(ω•_A) = 0 for i < −d, and the canonical module K_A … has property (S₂)", with a three-step route |
| C01 `sheafMul` | repaired | 1.5: "the products of sections are `…sectionsMul`, or `…tensorPresheafHom`" |
| C02 δ undefined | repaired | 0.2: "the unique integer δ(x) for which ω•_(X,x)[−δ(x)] is a normalised dualizing complex" |
| C03 ℝ-Cartier ampleness | repaired | Conventions, "Relative ampleness"; 1.3 (iii) |
| C04 ample sheaf on S | repaired | 1.3 (ii): "When S carries an ample invertible sheaf A …" |
| C05 0.5 on ℂ²/Γ | repaired | "run it on a projective compactification: ℙ²/Γ …" |
| C06 5.1 (iii) | repaired | "For two groups K and K′, extend χ to (K + K′)⁰ …" |
| C07 HK00 1.11 | repaired | 5.3 attributes the fan to AAB25 §3.6, the chambers to HK00 1.11 (2) |
| C08 char 2 | repaired in 6.1 and 7.2 | the same pattern remains in 8.1 (C02 above) |
| C09 Check-only needs | repaired | "for the Checks only" entries; one statement-level use remains (C03 above) |
| C10 planned consumers | repaired | "is a planned roadmap outside this one" |
| C11 dlt ⇒ lc | repaired | 0.4 (iv), "The local estimate on the snc locus" |
| C12 cDV attribution | repaired | "This form, in which smooth points are cDV, is the roadmap's choice" |
| C13 excellent, projective | repaired | Conventions name SchemeAndStackFoundations §0.21 and `TauCeti.AlgebraicGeometry.IsProjective` |
| N01–N05 | repaired | no line numbers after declarations; References without reading notes; 1.4 (i) recast; the two "standard" sets distinguished; A given as L̃ + L₁ + L₂ + L₃ |

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.2 δ and ω_X | discrete valuation ring R with ω• = R[3]; integral X | normalised complex R[1], so δ(m) = 2, δ(η) = 3, difference 1 = dim R; δ(η) − δ(x) = dim O_(X,x) ≥ 0, so H^(−δ(η)) is the lowest cohomology, as Stacks §48.22 defines it | holds | none |
| 0.2 (iv), step 2 | d = 1, 2, 3; M of degree j ≥ −d + 1 | Ext^n(C, ω) needs −dim ≤ n + j ≤ 0, so n ≤ d − 1; sequence Ext^n(ω, ω) → Ext^(n−d)(K_A, ω) → Ext^(n+1)(C, ω) vanishes at both ends for n ≥ d − 1, n ≠ 0: k = n − d ≥ −1 (d ≥ 2), k ≥ 0 (d = 1); dual: H⁰_m = H¹_m = 0 | depth ≥ min(2, d) | none |
| 0.2 (iv), step 3 | prime with dim A/𝔭 + dim A_𝔭 < d | (K_A)_𝔭 = H^(−(d − dim A/𝔭)) of a normalised complex over A_𝔭, below −dim A_𝔭: 0 | holds | none |
| Headline 1 / 0.3 (i) | ℙ¹, f = id, B = 0 and [0] − [∞]; blow-up of 𝔸² | both ∼ 0, only B = 0 pushes to 0; f_*Δ_Y = K_X + Δ − K_X = Δ; twisted complex gives −2E, a = 2 | holds | none |
| 0.4 (iv) | 𝔸², one line (c = 2, r = 1); two lines; a second blow-up | K + Δ̃ + E₁ = f^*(K + Δ) + (c − r)E₁: a = 0; −1; toric E of weights w: a + 1 = Σ w_i(1 − d_i) ≥ 0, zero only if all c coefficients are 1 | holds | none |
| 0.5 Du Val | A₁ in every characteristic; ℙ²/C₃; cubic cone; KOL23 2.18 | a = 0; (Σ a_i C_i)·C_j = 0 with a negative definite form forces a_i = 0; a = 2 − 3 = −1; source: canonical with B = ∅ and singular | holds | none |
| 1.1 | flop of 2.4; Bl_p ℙ² → ℙ² and its inverse | exceptional curves of codimension 2 on both sides; E is exceptional for the blow-down, so the inverse is no birational contraction | holds | none |
| 1.3 (ii), (iii) | S affine; E × ℙ¹ with N of degree 0, r = √2; node over Z | π_*O(mD) ≠ 0 has a section; A + √2N = (2 − √2)(A + N) + (√2 − 1)(A + 2N); F′ ∼ −F, Eff = N¹, Nef = ℝ_(≥0)[−F] | holds | none |
| 1.4 (i) | Bl_p ℙ² → ℙ²; identity; curve of genus ≥ 1 | NE(φ) = ℝ_(≥0)[E] = F; NE(id) = 0; K·C = 2g − 2 ≥ 0, no negative face | holds | none |
| 2.2 | Bl_p ℙ² → ℙ²; small resolution of the node | K·E = −1, ρ = 1, Exc = E; Exc a curve of codimension 2 | holds | none |
| Headline 2 / 2.4 (i)–(iv) | charts of Bl_(x,z) Z | z = xu, y = uw; x = zv, w = vy; (x, z) = (x) resp. (z) cuts F; O(1) has degree 1 on ℓ, F·ℓ = −1; div(x) = P + P′, F⁺ ∼ −F′ ample | holds | none |
| 2.4, "a D-flop is again a flopping contraction" | Atiyah; cones over C₁ × C₂ of genus 2, A = O(p), L = O(w) | Atiyah: K_Z = 0, holds. Cones: ω_(X₁) = π^*(K_(C₁) − 2p), degree 0 on Z₁; D⁺ of degree +1 on Z₂; Cl of the cone over (C₁, A) is Pic(C₁)/ℤA and n·K ∼ 2n·p fails | false when K_Y is not ℚ-Cartier | R01 |
| 2.5, 3.1 (a)–(c) | (ℙ², three lines), blow-up of a node; ℙ¹; genus ≥ 1 | K_Y + Δ_Y = f^*(K + Δ) + (1 − 2 + 1)E; (b) yes, (a) no, (c) no; deg K = −2; 2g − 2 ≥ 0 | holds; (i)–(ii) by unfolding | C03, C05 |
| 3.4 | K + Δ ample; ℙ¹; Bl_p of a surface with K ample | R^(m) the section ring of an ample sheaf; R = k, Proj empty; H⁰(mK_Y) = H⁰(mK_X), model X | holds | N02 |
| Headline 3 / 4.2 (ii) | A = L̃ + L₁ + L₂ + L₃; A = 2H − E | class 4H − E; (K + tA)·E = t − 1, ·(H − E) = 3t − 2, λ₀ = 1; (K + A) = H kills E only; λ₁ = 3/4; K_(ℙ²) + λ₀A₁ = H nef. Second: t − 1, t − 2, K + A = −H | holds | C05 |
| Headline 4 / 5.1 | xy = z² over ℝ, χ(2L) = ±x | 1 ∈ O(2L) equals ±x in degree 0: u² = x; u′² = −x, v′² = −y, u′v′ = −z; odd w with w² = −u′² gives w(1, 0)² = −1 | holds | none |
| 5.3 | ℙ¹ × ℙ¹; Bl_p ℙ²; node; D′ ≡ 0 on X′ | one cone; ⟨H, H − E⟩ ∪ ⟨H, E⟩ = ⟨E, H − E⟩; two half-lines; B = p^*p_*q^*D′ − q^*D′ is exceptional and numerically trivial | holds; descent to N¹ uses negativity | C04 |
| 6.2 | invariants against x = as, y = bt, z = at, w = bs | z = z₂z₃, w = z₁z₄ on the algebraic side; as written [z₁ : z₂] = [x : w] | τ-side is X⁺ | C01 |
| 6.3 | small resolution; point blow-up; A₂; A₁ × 𝔸¹ | one ℙ¹; one ℙ¹, a = 1; two ℙ¹; conic fibre, BW25 Corollary 5.2 gives ℂ[[y]] | holds | none |
| 6.4 | Atiyah: L = O(1) on Tot(O(−1)²) | H¹(L⁻¹) = 0, M = L, N_R rank one reflexive; I·I⁻¹ = (x², xz, xw, zw)/x = (x, z, w, y) = m; A_con = k | holds | none |
| 7.4 | genus 4, Q ∩ C; O ⊕ ω | ω = O(2 + 3 − 6) = det U; μ = −(2g − 2)/2 < 0 = μ(O); p(O) − p(O ⊕ ω) = (χ(O(m)) − χ(O(m − 1)))/2 > 0 | holds | none |
| 8.1 Check | xy − z² − t in characteristic 2 | partials (y, x, 0); fibre over c singular at (0, 0, √c) | fails in characteristic 2 | C02 |
| 9.3 (a), (b) | S = 𝔸¹, R = k[t]_(t), X_R proper | closed points of X_R lie over t = 0, X_R not Jacobson, not locally of finite type over a field | slc undefined by 9.1 | R02 |
| 9.3 (c), Checks | V(xy − t), D = V(x − y); V(x², xy) | D ≅ Spec k[x], t = x², free of rank 2; D₀ = k[x]/(x²) at the node; (x², xy) = (x) ∩ (x², y) | holds | none |
| 9.3 (ii) | associated points of D_i ×_S T | flat with fibres without embedded points: associated points are generic points of fibres, of codimension 1 in X_t, hence in U_T | holds | none |
| 9.4 | n = 1; ℙ¹ with four points of weight 2/3; weight 1/2 | 2g − 2; −2 + 8/3 = 2/3; 1/2 ∉ {1 − 1/j : j ≥ 3} ∪ {1}, ∉ (1/2, 1] | holds | none |

## Supplier citations of the sections the repairs changed

The dependency check reports "MinimalModelProgramDictionary is not in the merge order yet; checked as if placed after AlgebraicFoliations (the intake inserts it when its design is accepted)" and "depcheck: 30 roadmaps, 126 edges, 0 problem(s)": no UPWARD and no CYCLE line.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | DeformationAndDerivedPatchingAlgebra §3.9 | yes, main | yes | "its canonical module is K_A = H^(−d)(ω)", read |
| 0.2 | DeformationAndDerivedPatchingAlgebraPartII §K0.7 | yes, main | yes | normalized local duality for finite modules; "Catenarity from dualizing complexes" constructs the dimension function; read |
| 0.2 | SchemeAndStackFoundations §2.21 | yes, main | yes | `NormalizedDualizing`, `shift_unique`, `NormalizedDualizing.localization_shift`, `A → RHom_A(ω, ω)` |
| 0.2 | SchemeAndStackFoundations §2.5, §2.7 | yes, main | yes | Grothendieck vanishing in the heading of §2.5; `depth_localCohomology_vanishing`, `depth_localCohomology_nonvanishing` in §2.7 |
| 0.2, 8.1, 9.3 | SchemeAndStackFoundations §0.6, §2.19, §2.20 | yes, main | yes | as in the first round |
| Conventions | SchemeAndStackFoundations §0.21 | yes, main | yes | heading "Regular maps, G-rings, J-2 rings, excellent rings and schemes" |
| Conventions, 1.3, 9.2, 9.3 | AlgebraicModuliForArithmeticGeometryPartII §1.7 (iv)–(v) | yes, main | yes | read in full: f-ample sheaves, Amp(X/S), dependence on the class only; ℝ-Cartier ampleness for integral X over a field |
| 1.3 | AlgebraicModuliForArithmeticGeometry §1.2 | yes, main | yes, for S proper over a Noetherian affine scheme | `serreGeneration`; the README says so |
| 1.3, 1.4, 1.5, 4.2 | AlgebraicModuliForArithmeticGeometryPartII §1.1, §1.3–§1.6, §3.1–§3.3 | yes, main | yes | headings confirmed; statements as tabled in the first round |
| 0.4 | LogCalabiYauPairs §2.3 | yes, main | the computation, for varieties | 0.4 (iv) owns the regular excellent case |
| 0.3, 0.4 | MultiplierIdealsOfPairsAndPointSeparation §9.10a | yes, main | yes | "Discrepancies of pairs, klt and lc pairs, and the non-klt locus" |
| 0.5, 6.3 | McKaySkewGroup §7.3; AlgebraicModuliForArithmeticGeometryPartII §4.5 | yes, main | yes, Checks only | §4.5 now applied to a proper regular surface |
| 5.1, 7.2 | SchemeAndStackFoundations §3.4, §1.18; AnalyticToricGeometryPartII §0.6 | yes, main | yes | headings confirmed |
| 3.4, 7.4 | CanonicalModelsAndGonality §3.3; AlgebraicModuliForArithmeticGeometry §1.3 | yes, main | Checks only | headings confirmed |
| 9.2–9.4 | SchemeAndStackFoundations §4.15 | yes, main | Checks only | "The moduli stack of stable pointed curves" |
| 6.2 | HamiltonianReduction §R1.3, §R3.0a; AlgebraicVectorBundles §4.1–§4.2 | yes, main | yes | headings confirmed |
| 2.1 | AlgebraicFoliations §7.5 | yes, at the head of the open pull request that adds the roadmap | yes | "Discrete valuation rings and the canonical class" |

Overlap check: read LogCalabiYauPairs, AlgebraicModuliForArithmeticGeometryPartII, MultiplierIdealsOfPairsAndPointSeparation, AlgebraicFoliations and AbundanceStatement; discrepancies and lc, dlt, klt are stated in narrower forms by LogCalabiYauPairs §§2.2–2.3 and MultiplierIdealsOfPairsAndPointSeparation §9.10a, this roadmap owns the general form and keeps them as agreement Checks; nothing else shared. A search of the roadmaps on main and of the open ones for Mori dream spaces, Cox rings, flops, Mori fibre spaces, divisorial contractions, cDV points, contraction algebras of curves, Mukai bundles, prime Fano threefolds, Gieseker stability, ℚ-Gorenstein families, demi-normal schemes and dlt modifications found no second owner.

## Verified sound

- Sources: the 15 sampled targets were read at their locators: KOL23 1.38 (p. 30), 2.1–2.3 (p. 68), 2.18 (p. 75), 2.44 (p. 92), 3.1 (p. 123), 3.26 (pp. 132–133), 3.40 (p. 138), 6.10–6.11 (pp. 226–227), 6.19–6.21 (pp. 229–230), 6.25–6.27 (p. 231), 11.9–11.11 (pp. 404–405); BMP23 §2.1 (p. 10), 2.24, 2.27, 2.28, 2.31, 2.37–2.40 (pp. 19–23); BCHM 3.6.1, 3.6.4, 3.6.6, 3.6.7, 3.10.4, 3.10.6, 3.10.9 (pp. 32–48); LM22 11.5–11.6 (p. 52); HK00 1.8–1.11 (pp. 4–5); AAB25 Remark 3.34, Definition 3.35, §3.6 (pp. 35–36); BW25 §1.5 (p. 6), Corollary 5.2; VDB04 §3.4 (p. 11), (3.10), (3.11) (pp. 14–15); DW16 2.9, 2.12, 3.9, 3.10 (pp. 12–19); KS25 Definitions 1.1–1.3 (p. 3), Conventions (p. 9); BIR12 2.1–2.2 (p. 4); OHT22 2.1 (7) (p. 4); HW23 Corollary 4.7 (p. 22); Stacks Lemmas 48.2.7 and 48.22.3. Every number and page is as cited. The author flagged no locator as unverified.
- Library: the 20 Tau Ceti declarations of the contracts and 6 Mathlib ones were opened at the pin under the cited files; `AlgebraicGeometry.Scheme.IdealSheafData.IsRelativeEffectiveCartier` is "effective Cartier and the closed subscheme flat over the base", as 9.3 (c) says.
- No supplier gap, no machine path, no LaTeX delimiters, no line number after a declaration, no backticked name presented as this roadmap's own; 23 works in the manifest, 20 certified and 3 uncertified.
- Elaboration: not available (this lane does not elaborate), and a design has no `Suggested.lean`; the padding probe and the headline-statement check belong to the package stage. The four headline statements of the Summary are made by 0.3, 2.4, 4.2 and 5.1 with the same hypotheses.
- Downstream use: a klt pair (BMP23 Definition 2.28), 7 clauses: normal integral scheme → Conventions, `TauCeti.AlgebraicGeometry.IsNormalScheme`, `AlgebraicGeometry.IsIntegral`; excellent → SchemeAndStackFoundations §0.21; dualizing complex → §2.21; effective ℝ-divisor → 0.1; K_X + Δ ℝ-Cartier → 0.2 (ii), (iv), 0.1; exceptional divisors over X → 0.3; a(E, X, Δ) > −1 and ⌊Δ⌋ = 0 → 0.3, 0.4.
- Downstream use: the D-flop of a flopping contraction, 6 clauses: projective contraction → Conventions, `TauCeti.AlgebraicGeometry.IsProjective`; small, birational → 1.1; K_X ℚ-Cartier with K_X ≡_Y 0 → 0.2, AlgebraicModuliForArithmeticGeometryPartII §0.7, §1.5; −D ample over Y → Conventions (relative ampleness); strict transform D⁺ → 0.1, 1.1; D⁺ ℝ-Cartier and ample → 0.1, Conventions. The further claim that the flop is a flopping contraction has no provider (R01).
- Downstream use: a KSB-stable family with coefficients in 𝒜 (9.3 (c2), the object of 9.4), 7 clauses: proper flat of pure relative dimension → Mathlib; demi-normal fibres → 9.1; relative Mumford divisors with divisorial fibres → 9.3 (c); reduced normal form, coefficients in 𝒜 → 9.3 (c2); slc geometric fibres → 9.1 (fibres are of finite type over a field, so 9.1 applies); ω^([m])(⌊mΔ⌋) commutes with base change → 9.3 (c), 8.1; ω^([M])(MΔ) ample and invertible → AlgebraicModuliForArithmeticGeometryPartII §1.7 (iv).
- Downstream use: a stable family over a reduced base (9.3 (b)), 4 clauses: flat with reduced (S₂) geometric fibres → SchemeAndStackFoundations §0.17; base change to Spec R → Mathlib `IsDiscreteValuationRing`; (X_R, X_c) slc → no provider, 9.1 does not cover X_R (R02); K_(X_R/R) ample → Conventions.

## Not verifiable

- KM98, REI83 and HL10 are recorded as uncertified; their locators (Chapters 3, 5, 6 and Lemma 2.45; §0; §1.2) were not checked.
- Outside the sample and not read closely: HAS03 §2, HP10 (read in the first round), KOL97, ADHL, BGLM24, CS25 Theorem 1.1, LM22 Definitions 4.13, 5.8 and 5.10, OHT22 Definition 3.1 (its statement was reported by the repair).
- Several supplier sections were confirmed by heading and subject only (the table says which); their statements were tabled in the first round.
- Ownership against open pull requests was checked by searching their READMEs for the objects listed in the overlap check.

## Source issues

- **Misprint** in KOL23 at Definition 10.40, p. 371: the source says an ordinary double point has quadratic part of rank equal to the dimension of the hypersurface; it should be the dimension of the ambient smooth variety; affects nothing.
- **Error** in BMP23 at the remark after Definition 2.28, p. 21: the source says the round-down of the boundary vanishes automatically for terminal pairs; it should assume dimension at least two, since a curve with a reduced point is terminal; affects nothing.
- **Misprint** in KOL23 at Definition 2.1, p. 68: the draft asks properness of X both for locally stable pairs (2.1.1) and again as the extra condition for stable ones (2.1.4); it should ask it in (2.1.4) only; affects nothing.

## For the human reviewers

- Scope: a "dictionary" roadmap of definitions with Checks that proves no theorem of its sources; the sources are refereed papers, their arXiv versions and Kollár's 2023 book in its 2021 author-page draft (`sources.toml`, KOL23).
- Licence: CS25 is recorded with licence class `operator-local` although an arXiv identifier is given (`sources.toml`, CS25).
- Not tested: KM98 underlies 2.3, 2.4, 3.1 (d) and 6.1 by chapter only and could not be read; the false sentence of R01 is attributed to it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "043f80b2b73ef2a572ca85b40b7c4621c729ccce", "job": "REV-DESIGN-MinimalModelProgramDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->

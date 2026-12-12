<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31747#issuecomment-7644575023 -->
Red team round 1 pass b (claude) of 8080544

Verdict: needs_changes

**Source independence:** 22 passages compared with 3 sources (Gest, HA, RC26a), none shared beyond forced statements; largest share Gest, about 70 of about 85 locator citations; contents compared with Gest Lectures VI–VIII: independent (order of Layers 2–4 forced by the *Needs:* lines of §§3.2, 3.4, 4.7).

**Research link:** The targets are the theory of Stefanich rings and Gestalten of Scholze–Stefanich (Gest, lecture notes 2026), used by Rodríguez Camargo (2025, RC26a §2.5) for Cartier duality and by RationalAnalyticPrismatization Layer 0; they strengthen Gaitsgory's 1-affineness (2015). Rests on the README's sources, read at their locators.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Three statements that stand under "Every regular κ" rest on results the roadmap has only for uncountable κ

   The Conventions make the label binding ("a statement marked *every regular κ* holds for all of them"), so an
   implementer reads the following as claims at κ = ℵ₀, where the roadmap gives no proof and its own inputs do
   not apply.

   - In §0.5 (line 227), under the label, "the comparison maps are equivalences for m ≥ n when B is n-affine or
     n-prim over A (§§2.2 (ii), 3.2 (iii))", and the next sentence on n-suave B (§4.3). The three cited sections
     all open with "For κ uncountable".
   - In §2.1, second bullet (line 463), under the label: "for an n-affine Y over X,
     `Y = Gest_X((O(Y)/O(X))_n)`". Write L for the left adjoint `CAlg(A_{n+1}) → StRing_{A/}` of §0.3 and G for
     its right adjoint. For Y = L(R) the claim is that the counit `LGL(R) → L(R)` is an equivalence. The triangle
     identity only makes it a split epimorphism, with section `L(η_R)`; it is an equivalence when the unit `η_R`
     is, that is, when L is fully faithful, which §0.3 asserts for κ uncountable only (its proof, Gest proof of
     Proposition 6.2, p. 48, uses that the forgetful functor `Mod_R(A_n) → A_n` preserves κ-compact objects for
     κ-presented R; at κ = ℵ₀ this fails already for `R = k[x]` in `D(k)`, by the roadmap's own Check in §3.1).
   - §4.2 (label "Every regular κ") uses §4.1 in its second bullet (line 728), and §4.1 carries no label, so by
     the Conventions it is stated for uncountable κ only. Nothing in §4.1 uses uncountability.

   I could not decide the first two statements at κ = ℵ₀ for a Stefanich ring that is not in the image of an
   insertion; that is the point: they are asserted, not owned. The smallest repair: begin the two sentences of
   §0.5 and the clause of §2.1 with "For κ uncountable,", and mark §4.1 "*Every regular κ.*" (its proof inputs,
   PresentableNCategories §§3.5, 6.1, 7.1–7.2, are stated for every regular κ). Tested on the instance: at
   κ = ℵ₀ the repaired §0.5 and §2.1 assert nothing, and the examples the Checks use (`A = Gest(D(R))`, where
   L is `S ↦ Gest(D(S))` for every κ) are unaffected.

2. **F02** (P2) The supplier addition asks to prove a uniqueness that is false as stated: a symmetric monoidal structure on `Cᵒᵖ` is not determined by its tensor product and unit on objects

   The first unit of the addition `EnhancedDerivedSheaves §E5:abstract.6`
   (`packages/StefanichRings/additions/opposite-monoidal-structures-and-oplax-adjoints.md`, line 3) reads: "Prove
   that `Cᵒᵖ` carries a symmetric monoidal structure, unique up to contractible choice, whose tensor product and
   unit on objects are those of C". An implementer who takes this as the target must prove that the space of
   symmetric monoidal structures on `Cᵒᵖ` with the given tensor product on objects is contractible. It is not:
   on the nerve of ℤ/2-graded vector spaces over a field of characteristic ≠ 2, the symmetry `x ⊗ y ↦ y ⊗ x` and
   the Koszul symmetry `x ⊗ y ↦ (−1)^{|x||y|} y ⊗ x` give two symmetric monoidal structures with the same tensor
   product and unit on objects (and on morphisms) that are not equivalent over the identity, since the symmetry
   on the odd line is +1 in one and −1 in the other; passing to opposites gives two such structures on `Cᵒᵖ`.
   The source cited, HA Remark 2.4.2.7 (p. 294), says only that a symmetric monoidal structure on C determines
   one on `Cᵒᵖ`, well defined up to contractible choice (HA line 11127–11140). The smallest repair: replace
   "unique up to contractible choice, whose tensor product and unit on objects are those of C" by "the composite
   of the commutative monoid `N(Fin_∗) → Cat∞` classifying C with the involution of `Cat∞`, well defined up to
   contractible choice; its tensor product and unit on objects are those of C". On the instance above this
   gives, for each of the two structures on C, its own opposite, and claims no more.

Two findings (both P2), five small corrections, four format notes. Everything else that was computed or
opened is listed under "Verified sound" with the values.

## C01 — The same id `E5:abstract.6` is added to EnhancedDerivedSheaves by an open revision of that roadmap

The open revision of EnhancedDerivedSheaves adds `### E5:abstract.6 Bar and cobar resolutions of an
adjunction` (a different subject; no second owner of the opposite monoidal structure, which I searched for in
EnhancedDerivedSheaves on main and at that head, and in the pinned Tau Ceti: not stated). The second to merge
renumbers its addition and its citations (here: the Conventions, §§4.2, 4.3, 4.5, Scope and ownership, the
supplier contracts, the module docstring of `Suggested.lean`, `additions.json`, `sources.toml`).

## C02 — The addition cites HA Remark 5.2.2.19 for commutative coalgebras, and that remark defines associative ones

HA Remark 5.2.2.19 (p. 828; HA line 31404–31412) sets `coAlg(C) = Alg(Cᵒᵖ)ᵒᵖ` for associative algebras of a
monoidal ∞-category, in the course of the bar–cobar adjunction. The addition, the supplier contract (line
1218) and `sources.toml` cite it for "the commutative coalgebras of C are `CAlg(Cᵒᵖ)ᵒᵖ`". The definition
needs no source, so nothing is unsupported; say "by analogy with the associative case of HA Remark 5.2.2.19",
or drop the locator there.

## C03 — The third unit of the addition uses "dualizable" where EnhancedDerivedSheaves has not defined dualizable objects

"…and are equivalences when X or Y is dualizable" (addition, line 23). In EnhancedDerivedSheaves on main,
Layer E5:abstract does not define dualizable objects of a symmetric monoidal ∞-category (the word first
occurs in §E5:presentability.4, a later layer, for presentable categories); the definition this roadmap uses
elsewhere is PresentableNCategories §6.1, a consumer of the supplier. The claim is true (for dualizable X,
`[X ⊗ Y, 1] ≃ [Y, X^∨] ≃ X^∨ ⊗ [Y, 1]`). Add the half sentence that says what is meant ("has a dual with
evaluation and coevaluation satisfying the triangle identities in the homotopy category"), so that the unit
reads on its own inside the supplier.

## C04 — A Check of the addition says that commutative monoids "are not all anima"

First Checks of the addition (line 9): "Taking commutative algebras of `Spaces` instead would give
commutative monoids, which are not all anima." Every commutative monoid in anima has an underlying anima; what
is meant is that the forgetful functor `CAlg(Spaces) → Spaces` is not an equivalence (the two-point set
carries several monoid structures, the empty anima none). Say that.

## C05 — "n-affine truncation" is attributed to Gest §7.4, which does not use the term

§2.1 (line 457) cites Gest §7.4, p. 65, for the notation `Gest_X(R)` and for the n-affine truncation. §7.4
introduces the notation only; the truncation and its name appear in Corollary 8.14 (p. 74) and in the proof of
Proposition 8.1 (p. 67; Gest line 2571, 2843). Add that locator for the term.

## N01 — The Statement-level paragraph says the roadmap states "the notes' numbered results"

Conventions, line 100. The layers are organised by the roadmap's own dependencies (see Source independence
below), so the sentence undersells them and reads as following a source. Would "states definitions and
theorems, each with its locator" do?

## N02 — Layer 0's Dependencies omit PresentableNCategories §5.5, which the Check of §0.4 cites; the Layer 4 Examples cite Gest §§8.1–8.2, 8.6 for `Gest(D(k × k))`, which is §8.3 (finite sets)

Lines 218 and 251; lines 853–854.

## N03 — Three Checks point forward without saying so

The Check of §0.1 uses §5.5 (c), the Check of §4.3 uses §§4.5 (ii) and 5.3 (a), and the Check of §1.2 is used
by §§2.2 and 3.2. No cycle arises (all are Checks); a "(used by the Check only)" on the respective *Needs:*
lines would record it.

## N04 — `Suggested.lean` imports `Mathlib.SetTheory.Cardinal.Regular` and declares nothing

The import serves only the mention of `Cardinal.IsRegular` in the docstring. Harmless; it can stay or go.

## Headline theorems and Suggested.lean

Headlines (README Summary): lowering the level of affineness (§§3.5, 5.2); limits of suave algebras (§4.5);
Gestalten of anima (§§5.3–5.5); the two-level classes (§6.2). Each is a statement about Stefanich rings. At
the pins there are no κ-compact objects, no presentable quasicategories, no `CAlg`/`Mod` of a symmetric
monoidal quasicategory and no homotopy bicategory of an enriched ∞-category (I searched the pinned Tau Ceti
for commutative algebra objects and coalgebras of `SSet.SymmetricMonoidal`: none), so none is statable, and
the module docstring names all four and what each lacks. The file has no declaration: no padding, no
stand-in, no `sorry`'d data, no `set_option`, no `lemma`. Declarations read: 0 (54 lines read). The
elaborated-signature comparison does not apply (no named declaration).

## The adversarial pass (values computed)

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, two Homs | n = 1, M = D(k), X = k, Y = k[1] | `[X,Y] = k[1]`; `Hom_M = Ω^∞(k[1]) = K(k,1)`, π₁ = k | agree | none |
| Conventions, indexing | k → k[x] | `f^*_0 = −⊗k[x]`, `(Y/X)_0 = f_{0,*}(1) = k[x]`, not k | agree | none |
| §0.1 | initial, terminal sequence | `(∗, Ani, 1Pr, …)`, `(∗, 0, 0, …)` as PresentableNCategories §5.3 | agree | none |
| §0.2 | R → S; identity | `(B/A)_0 = S`; `(A/A)_n = 1` | agree | none |
| §0.3 | C = Fun(Δ[1], D(R)); interleaved tower | `End_C(1) = lim_{Δ[1]} R = R`; `B_1 = C ≠ D(R)`; the tower `CAlg(A_{n+1}) → CAlg(Mod_{A_n}(1Pr)) → CAlg(A_n)` is cofinal in both limits | agree | none |
| §0.4 | k[x]; k[x_i], |I| ≥ κ | `⊕_ℕ k` countable colimit of compacts; dimension |I| not κ-compact | agree | none |
| §0.5 | k[x], k[y] over k; κ = ℵ₀ | π₀ of the monoid pushout = products p(x)q(y) (unique factorisation; all zero pairs identified); x + y irreducible, missed. Label: R01 | Check true; scope overclaimed | R01 |
| §1.1 | C = Ani, 1Pr, D(k) | 0-th terms ∗, `(Ani^κ)^≃ = Map_{1Pr}(Ani, Ani)`, k | agree | none |
| §1.2 | empty limit; `lim_j D(k[t]/t^j)` | terminal ring; `(B/A)_0 = k[[t]]`; `k((t)) ⊗ k[t]/t^j = 0` | agree | none |
| §1.3 | K = B(ℤ/2) over D(ℚ); K = ∗ | `D(ℚ[ℤ/2]) = D(ℚ)²`; `ℚ^{hℤ/2} = ℚ`; X | agree | none |
| §1.4 | N = 1Pr, L = two points; N = Ani; L = B(ℤ/2); κ = ℵ₀ | fold ⊣ diagonal, product not cocontinuous; `∗ ⊔ ∗ ≠ ∗ × ∗`; colim = lim = Fun(Bℤ/2, Ani); `(Sⁿ)^{hℤ/2} = ∅` (w^{n+1} = 0 in RPⁿ, ≠ 0 in RP^∞), `(S^∞)^{hℤ/2} = ∗`, so the point is not compact | agree | none |
| §1.5 | A = Gest(V), n = 1 | identity functor; hypothesis `1 → G(1)` iso holds by `A_n ≅ End_{A_{n+1}}(1)` | agree | none |
| §1.6 | C ∈ CAlg(1Pr); C = Ani | σGest(C) = Gest(Mod_C(1Pr)); σ𝟙 = Gest(1Pr) | agree | none |
| §1.7 | (c) two-point I in 1Pr; (a) `D(k[x_1..x_i])` | `F F^R(a) = a ⊔ a`; `F^R F = −⊗k[x_1, x_2, …]`; formulas match Gest Lemmas 6.11, 7.6 | agree | none |
| §2.1 | identity; D(S)/D(R); Sp over 𝟙; ∅ over 𝟙 and over `Ani_∗`; κ = ℵ₀ | `(A/A)_n = 1`; `Mod_S(D(R)) = D(S)`; ∅ ≠ ∗ in `Mod_M(Ani)`; `(∅/𝟙)_0 = ∗`, `Mod_∗(Ani_∗) = 0`. Second bullet: R01 | Checks true; scope overclaimed | R01 |
| §2.2 | base change S, T over R; formal completion | `S ⊗^L_R T`; `Mod_{k[[t]]}(D(k)) → lim_j` kills `k((t))`, so (i) fails | agree | none |
| §3.1 | identity; k[x] at κ = ℵ₀ | restriction sends k[x] to `⊕_ℕ k`, not compact | agree | none |
| §3.2 | G_a; formal completion | restriction linear, cocontinuous; `(t^i)_i ∈ lim_j ⊕_ℕ k[t]/t^j` and `∉ ⊕_ℕ k[[t]]`; reading of (ii) in `CAlg(A_{m+1})` matches the proof (n = 0: m ≥ 0) | agree | none |
| §3.3 | k = 0, 1, 2; Y = X | `Y^{∅/X} = X`; `Y ×_X Y`; `Y ×_{Y×_X Y} Y = Y^{S¹/X}` | agree | none |
| §3.4 | G_a | diagonal k[x, y] → k[x] κ-presented 0-affine | agree | none |
| §3.5 | direction of the section | rings: `f∘g = id_B`; Gestalten: Gest(B) → Gest(A) → Gest(B) = id, so Y → X′ is the section; matches Gest Lemma 6.15 | agree | none |
| §3.6 | D(k[x]); Fun(Δ[1], D(k)) | k[x] perfect over k[x, y]; `δ_*F(a,b) = F(max(a,b))`; lax map at (0,1) for G corepresented by (1,1), F = 1: `0 → k` | agree | none |
| §3.7 | Fun(Δ[1], D(k)) | κ-compact (`D(k) ⊗ Fun(Δ[1], Ani)`); m = 1 is §3.6 (i), m ≥ 2 by §3.2 (i); (ii) fails | agree | none |
| §4.1 | M = 1Pr, Δ : Ani → Ani × Ani | `Δ^∨` = fold; fold ⊣ Δ; no L with `Map(L(∗), (∗,∗)) = ∗ ⊔ ∗` since (∗,∗) is terminal; in `Bᵒᵖ` an adjunction F ⊣ G reads G ⊣ F | agree | none (label: R01) |
| §4.2 | identity; k[x]; k × k | `(A/A)^! = 1`; `(∏k) ⊗ k[x] ≠ ∏ k[x]`; `(B/A)^!_0 = k ⊕ k`, dual k × k; chain `Map(V, [f_♯1, 1]) = Map(V, f_*1)` | agree | none |
| §4.3 | ℕ over D(ℚ), g to D(ℚ[x]) | `(∏_ℕ ℚ) ⊗ ℚ[x]` = bounded degree; `(x^i)_i` missed; m = 1: `⊕_ℕ D(ℚ) = ∏_ℕ D(ℚ)` dualizable | agree | none |
| §4.4 | — | parts of Gest Proposition 6.20 | agree | none |
| §4.5 | empty limit; A × A | `(∅/X)^!_m` initial, `0 → 1` two-sided adjoint of `1 → 0`; `1 ⊔ 1` | agree | none |
| §4.6 | k × k over k; k[x] over k | `f_♯ = f_* = ⊕`; chain `Map(f_♯N ⊗ M, P) = Map(M, f_*(N^∨) ⊗ P)`; restriction of k[x] not dualizable | agree | none |
| §4.7 | G_a at m = 1, m = 0 | restriction two-sided at level 2; no left adjoint at level 1 | agree | none |
| §5.1 | C = V | X | agree | none |
| §5.2 | reindexing used in §5.5 | f n-affine, Δf (n−1)-prim ⇒ Δf (n−1)-affine | agree | none |
| §5.3 | L = ∅; two points over 𝟙; φ = id | (a): the unit `1 → φ_*1` and the counit `φ_!1 → 1` are one adjunction of §1.4; product not cocontinuous | agree | none |
| §5.4 | finite I over D(k); ℕ over D(ℚ); two points over 𝟙 | `e_1 + e_2 = 1` splits modules in a semiadditive category; unit of `Mod_{⊕1}(A_1) ⇄ ∏_I A_1` iso when ∏ = ⊕; `∏ℚ/⊕ℚ` killed by every `e_j`; `∗ × ∗ = ∗` | agree | none |
| §5.5 | n = 0, 1; G = ℤ/3, R = ℚ; R = 0; G = 0 | `R[G]^{hG} = R ≠ R^{|G|}`; reduced R-homology of K(G, j−1) vanishes (|G|-power torsion); `D(ℚ(ζ₃))` with a non-trivial character shows B²(ℤ/3) not 1-affine although ℚ has none; induction and (c) with N = max(n, 1) | agree | none |
| §6.1 | — | `CAlg(A_2) → StRing_{A/}` fully faithful, κ-good; `A_2 = Pr_X` | agree | none |
| §6.2 | Spec ℤ[T] → Spec ℤ; Λ × Λ; identity | (c) reduces to a left adjoint in `h₂^κ(Mod_{Pr_X}(1Pr))`, covered by PresentableNCategories §7.4 with V = `Pr_X`; (d): AnalyticStacks' 0-suave includes 1-étale; verdicts match AnalyticStacks §7.3 Checks | agree | none |
| §6.3 | ℤ → ℤ/p; ℤ → ℤ[1/p] × ℤ_p; Fun(Δ[1], D(k)) | not descendable; fibre sequence ℤ → ℤ[1/p] ⊕ ℤ_p → ℚ_p; `(B/A)_0 = k` | agree | none |
| addition, unit 1 | cartesian `Spaces`; ℤ/2-graded vector spaces | opposite is cocartesian; two structures with one tensor product on objects | uniqueness false as stated | R02 |
| addition, unit 2 | identity; diagonal of `D∞(k)` | sum, coalgebra k ⊕ k with `e_i ↦ e_i ⊗ e_i` | agree | none |
| addition, unit 3 | `X = Y = ⊕_ℕ k` | image = finite-rank matrices, identity missed; iso when X or Y dualizable | agree | C03 |

## Supplier citations of the *Needs:* lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | PresentableNCategories §5.2 | yes (open head) | yes | embeddings `C ↦ Mod_C(nPr)`, right adjoint End(1) |
| 0.1 | PresentableNCategories §5.3 | yes | yes | colimit, limit and sequence descriptions, insertions |
| 0.1 | RationalAnalyticPrismatization §0.1 | yes (main) | yes | StRing, Gestalten, `O(X)_n` for its uncountable κ |
| 0.2 | GeneralizedCohomology §2.11 | yes (main) | yes | relative right adjoint of a monoidal functor preserves inert edges |
| 0.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes (main) | yes | *commutativeAlgebras* |
| 0.2 | PresentableNCategories §3.4 | yes | yes | `CAlg(Mod_A(C)) ≃ CAlg(C)_{A/}` |
| 0.2 | PresentableNCategories §5.1 | yes | yes | tower, structure maps |
| 0.2 | RationalAnalyticPrismatization §0.1 | yes | yes | maps and `(B/A)_n` |
| 0.3 | RationalAnalyticPrismatization §0.1 | yes | yes | Gest Proposition 6.2 |
| 0.3 | PresentableNCategories §1.4 | yes | yes | colimits as limits along right adjoints |
| 0.3 | PresentableNCategories §3.3 | yes | yes | `CAlg` κ-compactly generated |
| 0.3 | PresentableNCategories §3.4 | yes | yes | as above |
| 0.3 | PresentableNCategories §4.1 | yes | yes | module-category embedding, κ-good |
| 0.3 | PresentableNCategories §5.3 | yes | yes | description of StRing |
| 0.3 | PresentableNCategories §6.3 | yes | yes | module categories as κ-filtered colimits of dualizables |
| 0.4 | PresentableNCategories §3.3 | yes | yes | κ-compact algebra iff κ-compact underlying object, κ uncountable |
| 1.1 | PresentableNCategories §§3.4, 5.1, 5.3 | yes | yes | `CAlg((n+1)Pr) ≃ CAlg(1Pr)_{nPr/}`; Check on the initial sequence |
| 1.1 | RationalAnalyticPrismatization §0.1 | yes | yes | laws of the initial ring and of Gest(C) |
| 1.2 | PresentableNCategories §1.3 | yes | yes | limits in `Pr^L_κ` |
| 1.2 | PresentableNCategories §§3.3, 5.3 | yes | yes | |
| 1.2 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *presentable_limit* |
| 1.2 | RationalAnalyticPrismatization §0.1 | yes | yes | law: levelwise limits |
| 1.3 | PresentableNCategories §1.3 | yes | yes | κ-small limits computed in `Cat∞`, κ uncountable |
| 1.4 | PresentableNCategories §§1.3, 1.4, 1.5 | yes | yes | |
| 1.4 | PresentableNCategories §2.2 | yes | yes | Check `Fun(Sᵒᵖ, Ani) ⊗ D ≃ Fun(Sᵒᵖ, D)` |
| 1.4 | PresentableNCategories §§3.4, 5.1 | yes | yes | module base change; `2Pr` |
| 1.4 | PresentableNCategories §§7.1–7.2, 7.4 | yes | yes | `h₂^κ`, pseudofunctors, biequivalence for `1Pr` |
| 1.5 | PresentableNCategories §§5.2, 6.2, 6.3 | yes | yes | §6.2 has the hypothesis `1 → G(1)` iso |
| 1.6 | PresentableNCategories §§3.4, 5.1, 7.1–7.2 | yes | yes | forgetful `(m+1)Pr → mPr`; level independence |
| 1.6 | RationalAnalyticPrismatization §0.1 | yes | yes | law: shifting |
| 1.7 | PresentableNCategories §§1.3–1.4, 3.5, 7.1–7.4 | yes | yes | see Questions |
| 2.1 | RationalAnalyticPrismatization §0.2 | yes | yes | n-affine, `(n+1)`-affine |
| 2.2 | RationalAnalyticPrismatization §0.2 | yes | yes | Proposition 6.6 with (i)–(iii) and the laws |
| 3.1 | PresentableNCategories §§7.1–7.2, 7.4 | yes | yes | |
| 3.1 | RationalAnalyticPrismatization §0.3 | yes | yes | n-prim |
| 3.2 | RationalAnalyticPrismatization §0.3 | yes | yes | (ii) printed with `CAlg(A_m)`; the roadmap says so |
| 3.3 | RationalAnalyticPrismatization §0.3 | yes | yes | n-proper |
| 3.4 | RationalAnalyticPrismatization §0.3 | yes | yes | Proposition 6.13 |
| 3.6 | PresentableNCategories §§3.2, 3.4, 6.4, 7.1, 7.4 | yes | yes | `Pr^L_{κ,st}`; strict linearity |
| 3.6 | EnhancedDerivedSheaves §E5:presentability.4 | yes | yes | *IsRigid* = dualizable, linear cocontinuous right adjoint of the multiplication, compact unit |
| 3.6 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | |
| 3.7 | RationalAnalyticPrismatization §0.3 | yes | yes | last law (rigidity criterion) |
| 4.1 | PresentableNCategories §§3.5, 5.1, 6.1, 7.1–7.2 | yes | yes | the maps of §3.5 are maps of `(n−1)Pr`, so κ-compact 1-cells are preserved |
| 4.2 | PresentableNCategories §§3.5, 7.1–7.4 | yes | yes | |
| 4.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | |
| 4.2 | EnhancedDerivedSheaves §E5:abstract.6 | the package's addition | yes | R02, C01–C04 |
| 4.2 | RationalAnalyticPrismatization §0.4 | yes | yes | n-suave |
| 4.3 | RationalAnalyticPrismatization §0.4 | yes | yes | Proposition 6.18 |
| 4.3 | EnhancedDerivedSheaves §E5:abstract.6 | the package's addition | yes | |
| 4.4 | RationalAnalyticPrismatization §0.4 | yes | yes | n-étale, Proposition 6.20 |
| 4.5 | EnhancedDerivedSheaves §E5:abstract.6 | the package's addition | yes | |
| 4.6 | PresentableNCategories §6.1 | yes | yes | |
| 4.6 | EnhancedDerivedSheaves §§E5:abstract.2, E5:presentability.2 | yes | yes | *PrL* |
| 4.6 | GeneralizedCohomology §2.11 | yes | yes | |
| 4.7 | RationalAnalyticPrismatization §0.4 | yes | yes | Proposition 6.21 and Lemma 6.22 |
| 5.3 | PresentableNCategories §7.4 | yes | yes | |
| 5.4 | PresentableNCategories §§1.5, 6.3 | yes | yes | Check of §6.3 on `1 × 1` |
| 5.5 | PresentableNCategories §3.1 (Checks), Layer 0 (Examples) | yes | yes | `D(R) ∈ CAlg(Pr^L_{ℵ₀})` |
| 5.5 | EnhancedDerivedSheaves §§E1.3, E5:abstract.4 | yes | yes | *enhancedDerived*, *derivedTensor_symmetricMonoidal* |
| 6.1 | PresentableNCategories §§3.4, 4.1 | yes | yes | |
| 6.2 | AnalyticStacks §7.3 | yes (main) | yes | the four definitions and the three Checks used |
| 6.3 | EnhancedDerivedSheaves §E5:descent | yes | yes | *IsDescendable*, *moduleDescent* (composition, intermediate algebra, exact monoidal functors), Examples |

Cited in prose and opened: AnalyticStacks §0.12 (item (d) and the fracture-square Check), §§0.8–0.10, 1.2,
1.5; ChromaticHomotopyTheory §4.2; RationalAnalyticPrismatization §0.5 and Conventions. Pinned names opened:
`CategoryTheory.Bicategory.Adjunction`, `CategoryTheory.Pseudofunctor.mapAdjunction`,
`Bicategory.Opposite.bicategory` (the 1-cell opposite), `Cardinal.IsRegular`, `SSet.Quasicategory`,
`SSet.opFunctor`, `SSet.spaces`, `SSet.catInfty`, `TauCeti.Biequivalence`, `SSet.SymmetricMonoidal`,
`SSet.SymmetricMonoidalFunctor`: all exist with those names.

## Dependency check

```
depcheck: 37 roadmaps, 166 edges, 0 problem(s)
```

No UPWARD or CYCLE line. StefanichRings stands right after PresentableNCategories in the merge order; every
supplier named is on main or earlier in the order; none is on the list of roadmaps never to be cited.

## Ownership

`StRing`, Gestalten and the five classes have one earlier owner, RationalAnalyticPrismatization Layer 0 (on
main), which the roadmap cites by section and whose theorems it does not restate as targets. A search of the
open roadmaps and of main for Stefanich rings and the classes found no other owner (PresentableNCategories
§5.3 proves existence of the colimit and names RationalAnalyticPrismatization as the owner of the name).
§§1.4, 1.7 and 4.1 are not stated in PresentableNCategories at its open head (searched for local systems,
Gest Lemmas 6.11, 7.6 and dualization of adjunctions). ChromaticHomotopyTheory §4.2 treats norms for π-finite
maps in an ∞-category, a different statement from §1.4.

## Verified sound

- Declarations read: 0 (the file states none; docstring read in full). Targets read: 36 sections and the
  three units of the supplier addition, every line.
- Locators opened and read at the text: about 60 (Gest about 50; HA 6; RC26a 3; Gai15 1; Mat16 1). All agree with the README,
  pages included, apart from C02 and C05.
- Checks tested: 80 (the 74 bullets of Checks and Examples in the README and the 6 Checks of the addition),
  each read and evaluated; those that carry a computation have their values in the table above. All are true
  except the wording of C04.
- Sibling citations checked: 62 rows above, plus 9 prose citations.
- `additions.json`: four records, one per planned supplier statement; the three with supplier StefanichRings
  are §§1.4, 1.7, 4.1, each with the sentence saying where it belongs; the fourth is the unit for
  EnhancedDerivedSheaves, placed after `### E5:abstract.5` (the layer's last unit on main), in the form of
  that layer's units, with a needs line whose items (E5:abstract.1–.3, E0.5, E0.7, `SSet.opFunctor`) exist,
  no record line, no gap wording, and HA locators that the README's supplier contracts give.
- Policy: no gap token, no "must provide", no process words, no pull-request numbers, no machine paths in the
  README, the Lean file or the addition; every target has a locator or is marked as stated here.

## Not verifiable

- Boundary citations that are only named as outside the roadmap were checked for existence, not read: Gest
  Theorems 1.9, 4.8, 5.2, Propositions 8.4, 8.6–8.11, Lemma 8.13, Remark 9.6, §§8.8, 8.10; Ste23 Theorems
  1.0.3–1.0.5, 3.3.2, 5.4.2 and Corollaries 3.3.5, 5.4.4; Gai15 Theorems 2.1.1, 2.2.2, 2.2.6 and §9.3.
- Mat16 Definition 3.18 was opened (Mat16 line 933); the page number of the published version was not
  compared (the manifest says so).
- No Lean was elaborated: the file has no declaration.

## Questions for the author

- §1.7: the Conventions say the *Needs:* line lists the inputs of the cited proof. Gest's proof of Lemma 6.11
  (p. 54) reduces to `C = 1Pr` through "1-atomic" objects of an object of `2Pr`, a notion neither this
  roadmap nor PresentableNCategories states; the lemma's last sentence offers the direct route (write unit
  and counit, check the triangles). Is the direct route the one meant? I did not carry it out.

## Source issues

- **Misprint** in Gest at Proposition 6.10 (ii), p. 52: the source says filtered colimits of n-prim algebras commute with the functor to `CAlg(A_m)` for m ≥ n; it should be the relative algebras `(B/A)_m` in `CAlg(A_{m+1})` for m ≥ n, as its proof forms them; affects a stated result.
- **Gap** in Gest at Proposition 8.1 (2), p. 67: the source says the proof may apply Corollary 8.14 to the map to the affine truncation; it should assume that map eventually suave, as Corollary 8.14 does, or justify it; affects the proof.

## Copyright, licences and scope

Wording: 22 passages put beside the sources at their locators (README §§1.7, 2.1, 2.2, 3.1–3.6, 4.2, 4.3, 4.5,
4.6, 4.7, 5.2, 5.4, 5.5, 6.2, the Check of §2.1 on the empty Gestalt, the addition's three units, the module
docstring). Statements of definitions and of labelled parts of propositions coincide with the sources as far
as the mathematics forces (a dozen words each); no sentence of commentary, proof plan or Check is shared.
Arrangement: Gest has by far the largest share. Its Lecture VI runs: definition and maps, 6.1 shifting, 6.2
tensor products, 6.3 affine, 6.4 proper, 6.5 étale, 6.6 ambidexterity; Lectures VII, VIII follow. The
roadmap's Layers 2, 3, 4 come in the order of 6.3, 6.4, 6.5–6.6, which the dependencies force (§3.2 (i) and
§3.4 (i) need §2.1; §4.7 needs §§3.1, 3.3), and their scope is not that of the sections (Layer 3 adds the
comparison of rigidity; Layer 4 merges 6.5, 6.6 and 7.2 and opens with §4.1). Layers 0, 1, 5, 6 draw on
Lectures III, VI, VII, VIII, on RC26a and on the suppliers and map onto no run of sections. Reuse: no table,
figure or list taken over.

Source independence: 22 passages compared with 3 sources (Gest, HA, RC26a), none shared beyond forced statements; largest share Gest, about 70 of about 85 locator citations; contents compared with Gest Lectures VI–VIII: independent (order of Layers 2–4 forced by the *Needs:* lines of §§3.2, 3.4, 4.7).

Research link: The targets are the theory of Stefanich rings and Gestalten of Scholze–Stefanich (Gest, lecture notes 2026), used by Rodríguez Camargo (2025, RC26a §2.5) for Cartier duality and by RationalAnalyticPrismatization Layer 0; they strengthen Gaitsgory's 1-affineness (2015). Rests on the README's sources, read at their locators.

## For the human reviewers

- Scope: the source of nearly every target is Gest, unpublished lecture notes on an author's page (preface February 2026, no arXiv or journal version); no refereed source states the headline theorems. RC26a is an arXiv preprint (`packages/StefanichRings/sources.toml`).
- Scope: §§1.4, 1.7, 4.1 and parts of §§5.3–5.5 are stated in more generality than Gest prints (all κ-small anima, all finite abelian groups); the roadmap gives proof routes, no further source.
- Licence: Gest and HA are read from their authors' pages (licence class author-page in the manifest); no licence statement was found on either file.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "80805441ccf600dc096eae6afa60fe95e6e0c31d", "job": "RT-StefanichRings~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->

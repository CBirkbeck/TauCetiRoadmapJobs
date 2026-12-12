<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31747#issuecomment-7645512383 -->
Red team round 2 pass b (claude) of 57b2477

Verdict: needs_changes

**Source independence:** 16 passages compared with 3 sources (Gest, HA, RC26a), none shared beyond statements the mathematics forces; largest share Gest, 67 of 88 locators; contents compared with Gest Lectures VI–VIII: independent (the order of Layers 2–4 is forced by the *Needs:* lines of §§3.2, 3.4 and 4.7).

**Research link:** The targets are the Stefanich rings and Gestalten of Scholze–Stefanich (Gest, lecture notes of 2026), which Rodríguez Camargo (2025, RC26a §2.5) uses for Cartier duality and RationalAnalyticPrismatization Layer 0 for six functors on Gelfand stacks; they strengthen Gaitsgory's 1-affineness (2015). Rests on the README's sources, read at their locators.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The proof route of §1.4 applies PresentableNCategories §7.2 to a functor that is not a morphism of `2Pr`

   An implementer who follows the route of §1.4 for a general object x is stuck at its last step. The route (README
   line 348–351) transports the adjunctions of the case N = `1Pr` to an arbitrary object x of `Fun(M, N)` "through the
   pseudofunctors it induces on homotopy bicategories (PresentableNCategories §7.2)", where "it" is the functor
   `c ↦ c ⊗ x` from `Fun(M, 1Pr)` to `Fun(M, N)`. PresentableNCategories §7.2 gives pseudofunctors on `h₂` and `h₂^κ`
   only for "a morphism `Φ : M → M′` of `nPr`", that is, for a κ-good functor. The functor `c ↦ c ⊗ x` sends the unit
   (the constant local system at `Ani`, which is κ-compact) to x, so it is κ-good only when x is κ-compact. For
   N = `1Pr`, M = ∗ and x = `∏_I Ani` with `|I| ≥ κ`, x is not κ-compact in `1Pr` (PresentableNCategories §1.5,
   Examples), and `c ↦ c ⊗ x` is not a morphism of `2Pr`. The statement of §1.4 is for every object x, and the first
   bullet (N is pointed and κ-semiadditive, used in §§4.5 and 5.4) needs every object.

   The statement itself is true, and the missing input is in the supplier: PresentableNCategories §3.5, first bullet,
   gives for every linear colimit-preserving functor, "not necessarily κ-good", maps
   `Hom_D(X, Y) → Hom_{D′}(ΦX, ΦY)` compatible with composition and units. For n = 2 these are morphisms of `1Pr`,
   hence κ-good, so they carry κ-compact 1-cells to κ-compact 1-cells and induce a pseudofunctor `h₂^κ → h₂^κ`. On the
   instance above the fold `∏_I Ani × ∏_I Ani → ∏_I Ani` is then the image of the κ-compact fold of `Ani`, and is left
   adjoint to the diagonal. §1.4's *Needs:* line lists §3.4 and §§7.1–7.2 and not §3.5.

   The smallest repair: in the route, replace "(PresentableNCategories §7.2; …)" by a sentence saying that the
   pseudofunctor on `h₂^κ` is built here from the maps of internal Homs of PresentableNCategories §3.5 (first bullet),
   which are morphisms of `1Pr` and so preserve κ-compact 1-cells, in the way §7.2 builds it for morphisms of `2Pr`;
   and add §3.5 to the *Needs:* line of §1.4 and to Layer 1's Dependencies (which already lists §§3.3–3.5).

One finding (P2), two small corrections, two format notes. Every finding of round 1 is repaired at this head, and
no repair introduced an error.

Source independence: 16 passages compared with 3 sources (Gest, HA, RC26a), none shared beyond statements the mathematics forces; largest share Gest, 67 of 88 locators; contents compared with Gest Lectures VI–VIII: independent (the order of Layers 2–4 is forced by the *Needs:* lines of §§3.2, 3.4 and 4.7).

Research link: The targets are the Stefanich rings and Gestalten of Scholze–Stefanich (Gest, lecture notes of 2026), which Rodríguez Camargo (2025, RC26a §2.5) uses for Cartier duality and RationalAnalyticPrismatization Layer 0 for six functors on Gelfand stacks; they strengthen Gaitsgory's 1-affineness (2015). Rests on the README's sources, read at their locators.

## C01 — §5.5 says it proves that invariants agree with orbits "through the norm map", and the norm map has an owner that is not cited

In the proof plan of §5.5 (a) (README line 963–965) the roadmap takes two facts about `D(R)` as proved here; the
first uses "the norm map" of a finite group, which the section neither constructs nor cites.
ChromaticHomotopyTheory §4.2 (on main, earlier in the merge order) constructs the canonical norm `q_! → q_*` for
C-valued local systems in any ∞-category C with the needed limits and colimits, and identifies it for `BG → ∗`
with the finite-group norm `X_{hG} → X^{hG}`; the README's Scope section already compares §1.4 with that section.
Either cite ChromaticHomotopyTheory §4.2 for the norm in §5.5 and keep as this roadmap's own only that it is an
equivalence in `D(R)` when `|G|` is invertible in R, or drop the norm: the trivial module R is a retract of `R[G]`
(by the idempotent `|G|⁻¹ Σ g`), so `X^{hG}` is a retract of the underlying object of X, naturally in X, which
gives colimits, κ-compact objects and `D(R)`-linearity at once. Checked on G = ℤ/2, R = ℚ: `ℚ[ℤ/2] = ℚ × ℚ`, and
invariants are the first factor.

## C02 — The id `E5:abstract.6` is still added to EnhancedDerivedSheaves by an open revision of that roadmap as well

The open revision of EnhancedDerivedSheaves has `### E5:abstract.6 Bar and cobar resolutions of an adjunction` at
its head; on main the layer still ends at `E5:abstract.5`. The second to merge renumbers its addition and its
citations. Settled in the last repair as decided outside the package; listed once, not re-raised.

## N01 — The *Needs:* line of §5.5 omits §3.3

§5.5 (a) asserts 0-properness and proves it by showing every iterated diagonal 0-prim, which is the definition of
§3.3 (and §3.1); the line lists §§1.3, 2.1–2.2, 5.2–5.4 only. Add §§3.1, 3.3.

## N02 — The second Check of §0.4 gives a reason that holds only for uncountable κ

"For `|I| ≥ κ` … not κ-presented: its underlying vector space … is not κ-compact" uses the equivalence that §0.4
proves for κ uncountable; at κ = ℵ₀ the algebra `k[x]` is compact with non-compact underlying space. The first
Check says "κ uncountable"; say it in the second too.

## Round 1 findings at this head

| round-1 remark | state | witness at 57b2477 |
| --- | --- | --- |
| 1b F01 (three statements under "Every regular κ" resting on uncountable κ) | repaired | §0.5: "For κ uncountable, the comparison maps are equivalences for m ≥ n…" and "For κ uncountable and n-suave B…"; §2.1: "for κ uncountable and an n-affine Y over X, `Y = Gest_X(…)`"; §4.1 opens "*Every regular κ.*"; §5.1 bullet and the third Check of §4.2 carry "For κ uncountable". §4.1 at κ = ℵ₀ recomputed below: true. |
| 1b F02 (false uniqueness in the addition) | repaired | addition, first unit: "the symmetric monoidal structure of C determines one on `Cᵒᵖ`, the opposite structure, well defined up to contractible choice"; agrees with HA Remark 2.4.2.7 (HA line 11135–11137). No uniqueness among structures with a given tensor product remains. |
| 1a C01 (§1.4 Check at ℵ₀ used a non-small anima) | repaired | fourth Check of §1.4 now uses `L = S¹`; recomputed below, true. |
| 1a C02 (§0.2, §0.3 needed §1.1) | repaired | §0.2 cites PresentableNCategories §5.1, §0.3 cites §5.3 (Checks); neither *Needs:* line nor Layer 0's Dependencies names §1.1; §1.6's bullet, *Needs:* and Layer 1's Dependencies state the use of the five definitions. No cycle: §§2.1, 3.1, 3.3, 4.2, 4.4 use only Layer 0 and one another. |
| 1a C03, 1b C02 (HA Remark 5.2.2.19 is associative) | repaired | "the commutative analogue of the associative coalgebras `Alg(Cᵒᵖ)ᵒᵖ` of HA Remark 5.2.2.19, p. 828", in the addition and in the supplier contracts. |
| 1a C04, 1b C01 (two adders of `E5:abstract.6`) | settled, still holds | C02 above. |
| 1b C03 ("dualizable" undefined in the supplier's layer) | repaired | addition, third unit: "is dualizable, that is, has a dual with evaluation and coevaluation maps satisfying the triangle identities in the homotopy category of C". |
| 1a N03, 1b C04 (Check on commutative monoids) | repaired | "the empty anima carries no commutative monoid structure, and a two-point set carries several". |
| 1b C05 ("n-affine truncation" attributed to §7.4) | repaired | §2.1: "(Gest §7.4, p. 65, for the notation; the term is that of the proof of Proposition 8.1, p. 67, and of Corollary 8.14, p. 74)"; Gest line 2571 and Gest line 2843 use the term. |
| 1a N01, 1b N03 (forward pointers) | repaired | ", below" in the Checks of §§0.1, 1.1, 1.6, 3.1, 4.2, 4.3 and in §§0.5, 4.3; Checks 3–4 of §2.1 cite PresentableNCategories §5.3. |
| 1a N02 (namespace of the opposite bicategory) | dispute upheld | Mathlib `Mathlib/CategoryTheory/Bicategory/Opposites.lean` opens `namespace Bicategory.Opposite` at the root; the instance is `Bicategory.Opposite.bicategory`. The README's name is right. |
| 1a N04, 1b N02 (locators of Layer 4 Examples, Layer 0 Dependencies) | repaired | "Gest §§8.1–8.3, 8.6, pp. 66–67"; Layer 0 Dependencies list "5.5 (Checks, for the Check of §0.4)". |
| 1b N01 ("the notes' numbered results") | repaired | "states definitions and theorems, each with its locator". |
| 1b N04 (import with no declaration) | dispute upheld | not a finding. |

## Headline theorems and Suggested.lean

Headlines (README Summary): lowering the level of affineness (§§3.5, 5.2); limits of suave algebras (§4.5);
Gestalten of anima (§§5.3–5.5); the two-level classes (§6.2). Each is about Stefanich rings; the pins have
`SSet.Quasicategory`, `SSet.spaces`, `SSet.catInfty`, `SSet.SymmetricMonoidal`, `SSet.SymmetricMonoidalFunctor`,
bicategories and regular cardinals, and no κ-compact objects, presentable quasicategories, `CAlg` or `Mod` of a
symmetric monoidal quasicategory, so none is statable and the module docstring names all four with what each lacks.

| Suggested.lean declaration | section, variables, instances | README target | result |
| --- | --- | --- | --- |
| none (54 lines: header, one import, module docstring, empty namespace `TauCetiRoadmap.StefanichRings`) | no `variable`, no instance | — | nothing to compare; no padding, no stand-in, no `sorry`, no `set_option`, no `lemma` |

## The adversarial pass (values computed in this pass)

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, two Homs | n = 1, `M = D(k)`, X = k, Y = k[1] | `[X, Y] = k[1]`; `Hom_M = Ω^∞ k[1]`, π₁ = k | agree | none |
| §0.2 | n = 0; n ≥ 1 | right adjoint of `Ani → A_1` at `f_{0,*}1`: `Map(1, f_{0,*}1) = End_{B_1}(1) = B_0`; `Hom_{A_{n+1}}(1, f_{n,*}1) = Hom_{B_{n+1}}(1, 1) = B_n` | agree | none |
| §0.3, every κ | interleaved tower; G of `f_*1` | `G(f_*1) = Hom_{A_n}(1, f_*1) = End_D(1)`: the transitions of `StRing_{A/}` factor through `CAlg(A_n)`; left adjoint on `CAlg` induced by a κ-good monoidal functor is κ-good (right adjoint preserves κ-filtered colimits on underlying objects) | agree | none |
| §0.4 | k[x]; `k[x_i]`, `|I| ≥ κ`; κ = ℵ₀ | `⊕_ℕ k` ℵ₁-compact; fully faithful L with G preserving κ-filtered colimits reflects κ-compactness; at ℵ₀ k[x] compact algebra, non-compact module | theorem true; reason of Check 2 needs κ uncountable | N02 |
| §0.5 Check | `k[x] ⊔_k k[y]` in commutative monoids | π₀ = classes `p ⊗ q`, `cp ⊗ q = p ⊗ cq`, `0 ⊗ q = 1 ⊗ 0`; image `p(x)q(y)`; injective by unique factorisation; `x + y` missed | agree | none |
| §1.1 | C = Ani, `1Pr` | `(∗, Ani, 1Pr, …)`; `End_{1Pr}(Ani) = (Ani^κ)^≃`; Gest(1Pr) = (…, 1Pr, 2Pr, 3Pr, …) = σ𝟙 | agree | none |
| §1.2 | empty limit; `lim_j D(k[t]/t^j)` | `(∗, 0, 0, …)`, `Mod_0(1Pr) = 0`; `(B/A)_0 = k[[t]]`, `k((t)) ⊗ k[t]/t^j = 0` | agree | none |
| §1.4 statement | N = `1Pr`, L two points; general x; x = `∏_I Ani`, `|I| ≥ κ` | fold ⊣ diagonal, both κ-good; `Map_N(y, Fun(F, Ani) ⊗ x) = Map_N(Fun(F, Ani) ⊗ y, x) = lim_F Map_N(y, x)` by self-duality of `Fun(F, Ani)`, so `φ_! x = φ_* x`; `c ↦ c ⊗ x` not κ-good for non-κ-compact x | statement true; route cites §7.2 beyond its hypothesis | S01 |
| §1.4 Check 4 (new) | κ = ℵ₀, L = S¹ | `(lim)^ω = Fun(S¹, Ani^ω)`; objects with compact fibres are compact in `Fun(S¹, Ani)` (mapping torus), so the comparison is fully faithful; ℤ with translation compact, fibre ℤ not compact; an equivariant map from a finite ℤ-set with σ of order m gives `f(x) = f(x) + m`; 0-truncated objects: ℤ-sets against ℤ-sets with finite orbits, not equivalent | Check true, `φ_* ≠ φ_!` | none |
| §1.5 | n = 0; A = Gest(V), n = 1 | `G(1) = Map_{A_1}(1, 1) = A_0`, the free module; identity functor | agree | none |
| §1.6 | affine, prim, suave under σ | (n+1)-prim: adjoint of `1 → (B/A)_m` in `A_{m+1}`, m ≥ n + 2; n-prim for σf: `1 → (B/A)_{m′+1}` in `A_{m′+2}`, m′ ≥ n + 1: same conditions; `(σB/σA)^!_{m−1} = (B/A)^!_m` | agree | none |
| §1.7 | (b) two points, diagonal of Ani; (b) I = Δ[1]; (c) two points | `F^L F(a) = a ⊔ a`; `colim_{Iᵒᵖ}` has terminal index 0, giving `F_0^L F_0`; `F F^R(a) = a ⊔ a` | agree with Gest Lemmas 6.11, 7.6 | none |
| §2.1 | bullet 1; Sp over 𝟙; ∅ over 𝟙 and over `Ani_∗` | counits iso ⇔ `(B/A)_m = L^{m−n}(B/A)_n`; ∅ ≠ ∗ in `Mod_M(Ani)`; `(∅/𝟙)_0 = ∗`; `Mod_∗(Ani_∗) = 0` | agree | none |
| §2.2 Check 2 | formal completion | `Mod_{k[[t]]}(D(k)) → lim_j` kills `k((t))` | (i) fails, as stated | none |
| §3.1 | κ = ℵ₀, k[x] | restriction sends k[x] to `⊕_ℕ k`, not compact; first bullet holds for every κ (`Hom(1, −)` of an adjunction of `h₂^κ`) | agree | none |
| §3.2 (ii) | n = 0 | proof forms `(B/A)_m = colim_i (B(i)/A)_m` in `CAlg(A_{m+1})`, m ≥ 0 (Gest line 1986); the printed `CAlg(A_m)`, m ≥ n, would include `CAlg(A_0)` at n = 0 | README's form right | none |
| §3.2 Check 2 | `lim_j ⊕_ℕ k[t]/t^j` | contains `(t^i)_i`, not in `⊕_ℕ k[[t]]`; transitions surjective, no lim¹ | agree | none |
| §3.3 | k = 0, 1, 2 | `Y^{∅/X} = X`; `Y ×_X Y`; `Y ×_{Y ×_X Y} Y` | agree | none |
| §3.5 | direction | rings `f ∘ g = id_B`; Gestalten `Y → X′ → Y = id`; in §5.2 f = Δ, g = projection | agree with Gest Lemma 6.15 | none |
| §3.6 | `M = Mod_{Sp}(1Pr)`; `Fun(Δ[1], D(k))` | (i) ⇔ unit compact and `map(1, −)` preserves κ-compacts (§7.4, V = Sp, strictness automatic); `δ_*F(a, b) = F(max(a, b))`; lax map at (0, 1), G corepresented by (1, 1): `0 → k` | agree | none |
| §3.7 Check | `Fun(Δ[1], D(k))` | `= D(k) ⊗ Fun(Δ[1], Ani)` κ-compact; (ii) of §3.6 is Δf 0-prim at m = 1 | 0-prim, not 0-proper | none |
| Layer 3 Examples | S countably generated over Noetherian R | kernel of `R^{(ℕ)} → S` is a union of finitely generated `K ∩ R^n`, countably generated; resolution by countable frees; ℵ₁-compact | agree | none |
| §4.1 | 1-cell opposite; M = `1Pr`, Δ | η : `𝟙_X ⟶ F ≫ G` reads `𝟙_X ⟶ Gᵒᵖ ≫ Fᵒᵖ`, unit of `Gᵒᵖ ⊣ Fᵒᵖ`; image `G^* ⊣ F^*`; `Δ^∨` = fold, fold ⊣ Δ; evaluation is a point of `Map_M`, hence κ-compact, so the maps on Homs are morphisms of `(n−1)Pr`; ℵ₀: nothing changes | agree, every κ | none |
| §4.2 | first bullet; k × k | `Map(V, [f_♯1, 1]) = Map(f_♯ f^* V, 1) = Map(V, f_*1)`; `(B/A)^!_0 = k ⊕ k`; counit at m = 1 dual to the unit since `(B/A)^!_1` dualizable | agree | none |
| §4.3 Check | ℕ over `D(ℚ)`, g to `D(ℚ[x])` | `(∏_ℕ ℚ) ⊗ ℚ[x]` bounded degree, `(x^i)_i` missed; m = 1 dualizable | agree | none |
| §4.5 | empty limit; A × A | initial coalgebra; `1 ⊔ 1` | agree | none |
| §4.6 | k × k; k[x] | `⊕` both adjoints; restriction of k[x] is `⊕_ℕ k`, not dualizable | agree | none |
| §4.7 | G_a, m = 1, m = 0 | restriction two-sided at level 2; no left adjoint of `− ⊗ k[x]` at level 1 | agree | none |
| §5.2 | Lemma 6.15 on Δf | Δf (n+1)-affine (diagonal of such), n-prim, section of the (n+1)-affine projection | agree | none |
| §5.3 | (a) unit x = 1 (κ-compact); (d) two points over 𝟙 | `(L_X/M_X)^!_m = φ_!1`; unit and counit of §1.4 adjoint; product not cocontinuous | agree | none |
| §5.4 | m = 0 and m ≥ 1; ℕ over `D(ℚ)`; two points over 𝟙 | `M = ⊕_i e_i M` when `⊕_I = ∏_I`; `F(⊔_I A_m) = ⊔_I 1 = ∏_I 1` in `A_{m+1}`; `e_j` kills `∏ℚ/⊕ℚ`; `∗ × ∗ = ∗` | agree | none |
| §5.5 (a) | K = `B^{n+1}G`, diagonals k = 0, …, n + 3 | fibres `Ω^k K = B^{n+1−k}G`; at k = n + 2, `π_0 Map(S^{n+1}, K) = G`, fibres ∅ or ∗; then equivalences; `H̃_*(K(G, m); ℤ)` finite `|G|`-primary, killed by `⊗^L R` | 0-proper | C01, N01 |
| §5.5 (b), (c) | n = 0; n ≥ 1; N = max(n, 1) | `R^{hG} = R`, `R[G]` not a trivial representation; §5.2 reindexed: f n-affine, Δf (n−1)-prim ⇒ Δf (n−1)-affine; point of `ℕ_X` 1-affine by cancellation | agree | none |
| §6.1 | `O(X)_1`, `O(X)_2` | `B_2 = Mod_{D(X)}(Pr_V) = Pr_X`, `B_1 = End_{Pr_X}(1) = D(X)` | agree | none |
| §6.2 | (c), (d) against RC26a Definition 2.5.1; `ℤ[T]` | `f_{1♯}1` dualizable with dual `D(Y)` by §4.6 (linear `f_{1♯}`, `f_{1,*}`), so the two level-one conditions agree; 0-étale ⇔ every diagonal 0-suave and 1-étale; verdicts match AnalyticStacks §7.3 Checks | agree | none |
| §6.3 | ℤ → ℤ/p; fracture square; (b) | thick ideal of ℤ/p is p-power torsion; ℤ = fib(ℤ[1/p] ⊕ ℤ_p → ℚ_p); `(C/A)_0 = f_{0,*}(C/B)_0` | agree | none |
| addition, units 1–3 | cartesian `Spaces`; diagonal of `D∞(k)`; `X = Y = ⊕_ℕ k`; X dualizable | cocartesian opposite; `k ⊕ k`, `e_i ↦ e_i ⊗ e_i`; finite-rank matrices; `X^∨ ⊗ [Y, 1] = [X ⊗ Y, 1]` | agree | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | PresentableNCategories §§5.2–5.3 | yes (open head) | yes | every regular κ; insertions fully faithful, left adjoint to projections |
| 0.1 | RationalAnalyticPrismatization §0.1 | yes (main) | yes | |
| 0.2 | GeneralizedCohomology §2.11 | yes (main) | yes | relative adjunctions, inert-preserving right adjoint |
| 0.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes (main) | yes | *commutativeAlgebras* provided there |
| 0.2 | PresentableNCategories §§3.4, 5.1 | yes | yes | `CAlg((n+1)Pr) ≃ CAlg(1Pr)_{nPr/}` |
| 0.2 | RationalAnalyticPrismatization §0.1 | yes | yes | |
| 0.3 | RationalAnalyticPrismatization §0.1 | yes | yes | Proposition 6.2 |
| 0.3 | PresentableNCategories §§1.4, 3.3, 3.4, 4.1, 5.3, 6.3 | yes | yes | |
| 0.4 | PresentableNCategories §3.3 | yes | yes | uncountable κ |
| 1.1 | PresentableNCategories §§3.4, 5.1, 5.3 | yes | yes | Check on the initial sequence |
| 1.1 | RationalAnalyticPrismatization §0.1 | yes | yes | laws 1–2 |
| 1.2 | PresentableNCategories §§1.3, 3.3, 5.3 | yes | yes | |
| 1.2 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *presentable_limit* is stated there |
| 1.2 | RationalAnalyticPrismatization §0.1 | yes | yes | law 4 |
| 1.3 | PresentableNCategories §1.3 | yes | yes | |
| 1.4 | PresentableNCategories §§1.3, 1.4, 1.5, 2.2, 3.4, 5.1, 7.1, 7.4 | yes | yes | |
| 1.4 | PresentableNCategories §7.2 | yes | no, for non-κ-compact x | S01 |
| 1.5 | PresentableNCategories §§5.2, 6.2, 6.3 | yes | yes | |
| 1.6 | PresentableNCategories §§3.4, 5.1, 7.1–7.2 | yes | yes | level independence of `h₂^κ` |
| 1.6 | RationalAnalyticPrismatization §0.1 | yes | yes | law 5 |
| 1.7 | PresentableNCategories §§1.3–1.4, 3.5, 7.1–7.4 | yes | yes | |
| 2.1 | RationalAnalyticPrismatization §0.2 | yes | yes | |
| 2.2 | RationalAnalyticPrismatization §0.2 | yes | yes | retracts and limits are among its laws |
| 3.1 | PresentableNCategories §§7.1–7.2, 7.4 | yes | yes | |
| 3.1, 3.2, 3.3, 3.4, 3.7 | RationalAnalyticPrismatization §0.3 | yes | yes | (ii) printed with `CAlg(A_m)`, as the README says |
| 3.6 | PresentableNCategories §§3.2, 3.4, 6.4, 7.1, 7.4 | yes | yes | |
| 3.6 | EnhancedDerivedSheaves §E5:presentability.4, §E5:abstract.2 | yes | yes | *IsRigid*: dualizable, bilinear cocontinuous right adjoint of the multiplication, compact unit |
| 4.1 | PresentableNCategories §§3.5, 5.1, 6.1, 7.1–7.2 | yes | yes | §3.5 first bullet covers tensoring with `Y^*` |
| 4.2 | PresentableNCategories §§3.5, 7.1–7.4 | yes | yes | |
| 4.2, 4.3, 4.5 | EnhancedDerivedSheaves §E5:abstract.6 | the package's addition | yes | C02 |
| 4.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | |
| 4.2, 4.3, 4.4, 4.7 | RationalAnalyticPrismatization §0.4 | yes | yes | |
| 4.6 | PresentableNCategories §6.1 | yes | yes | |
| 4.6 | EnhancedDerivedSheaves §§E5:abstract.2, E5:presentability.2 | yes | yes | |
| 4.6 | GeneralizedCohomology §2.11 | yes | yes | |
| 5.3 | PresentableNCategories §7.4 | yes | yes | |
| 5.4 | PresentableNCategories §§1.5, 6.3 | yes | yes | Check on `1 × 1` |
| 5.5 | PresentableNCategories §3.1 (Checks), Layer 0 (Examples) | yes | yes | |
| 5.5 | EnhancedDerivedSheaves §E1.3, §E5:abstract.4 | yes | yes | *enhancedDerived*, *derivedTensor_symmetricMonoidal* |
| 6.1 | PresentableNCategories §§3.4, 4.1 | yes | yes | |
| 6.2 | AnalyticStacks §7.3 | yes (main) | yes | definitions and the three Checks |
| 6.3 | EnhancedDerivedSheaves §E5:descent | yes | yes | *IsDescendable*, *moduleDescent*, Examples |
| 6.3 (Check) | AnalyticStacks §0.12 | yes | yes | fracture-square Check |
| addition | EnhancedDerivedSheaves E5:abstract.1–.3, E0.5, E0.7 | yes | yes | *OMonoidalCategory*, *laxMonoidalFunctors*, relative adjunctions, straightening |

Pinned names opened: `SSet.Quasicategory`, `CategoryTheory.Bicategory.Adjunction`,
`CategoryTheory.Pseudofunctor`, `CategoryTheory.Pseudofunctor.mapAdjunction`, `Bicategory.Opposite.bicategory`,
`Cardinal.IsRegular`, `SSet.opFunctor` (Mathlib); `SSet.spaces`, `SSet.catInfty`, `SSet.SymmetricMonoidal`,
`SSet.SymmetricMonoidalFunctor`, `TauCeti.Biequivalence` (Tau Ceti). All exist under these names.

## Dependency check

```
depcheck: 37 roadmaps, 166 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Every supplier named is on main or earlier in the merge order (PresentableNCategories,
an open new roadmap, stands directly before this one); none is on the list of roadmaps never to be cited.

## Ownership

Stefanich rings, Gestalten and the five classes have one earlier owner, RationalAnalyticPrismatization Layer 0 (on
main); the roadmap cites its theorems by section and keeps the definitions as variants for every regular κ. A
search of main and of the open roadmaps for Stefanich rings, for the opposite symmetric monoidal structure and for
commutative coalgebras of a symmetric monoidal ∞-category found no second owner. EnhancedDerivedSheaves on main
does not state the content of the addition. HabiroCohomologyFoundations (on main) asks EnhancedDerivedSheaves, in
an inherited contract, for oplax symmetric monoidal functors through dual fibrations; that is another formalism
for the notion the addition's second unit reaches through opposites, and nobody states it yet, so there is no
duplication. §§1.4, 1.7 and 4.1 are not stated in PresentableNCategories at its open head. The norm of §5.5 has
an owner (C01).

## Verified sound

- Declarations read: 0 (the file declares none; all 54 lines read). Targets read: 36 sections of the README and
  the 3 units of the supplier addition, every line.
- Locators verified at the text: about 63 (Gest about 55, HA 5, RC26a 2, Gai15 1), pages included; all agree. HA
  Remark 5.2.2.19 was not reopened in this pass (round 1 read it; the citation now says what it supports).
- Checks tested: every bullet of Checks and Examples in the README and the 6 Checks of the addition was read and
  evaluated (80 by round 1's count); those that carry a computation are recomputed in the table above. All are
  true, with N02 on the stated reason of one.
- Sibling citations checked: 45 rows above (several sections each), plus the prose citations of
  ChromaticHomotopyTheory §4.2, RationalAnalyticPrismatization §0.5 and AnalyticStacks §0.12.
- The supplier addition: one unit for EnhancedDerivedSheaves, a `###` heading after `E5:abstract.5`, the layer's
  last unit on main, with a needs line whose items exist, no record line, no gap wording, HA locators that the
  README's contracts give; the three other records of `additions.json` are §§1.4, 1.7, 4.1 of this roadmap, each
  with the sentence saying where it belongs.
- Policy: no gap token, "must provide", process word, pull-request number, machine path, `lemma` or `set_option`
  in the README, the Lean file or the addition.

## Not verifiable

- Boundary citations named only as outside the roadmap were checked for existence and page, not read through:
  Gest Theorems 1.9, 4.8, 5.2, Propositions 8.4, 8.6–8.11, Remark 9.6, §§8.8, 8.10; Ste23 and the Gai15 theorems.
- Mat16 Definition 3.18: the published page was not compared (the manifest says so).
- No Lean was elaborated: the file has no declaration.

## Source issues

- **Misprint** in Gest at Proposition 6.10 (ii), p. 52: the source says filtered colimits of n-prim algebras commute with the functor to `CAlg(A_m)` for m ≥ n; it should be the relative algebras `(B/A)_m` in `CAlg(A_{m+1})` for m ≥ n, as its proof forms them; affects a stated result.
- **Gap** in Gest at Proposition 8.1 (2), p. 67: the source says the proof may apply Corollary 8.14 to the map to the affine truncation; it should assume that map eventually suave, as Corollary 8.14 does, or justify it; affects the proof.

## For the human reviewers

- Scope: nearly every target rests on Gest, unpublished lecture notes on the author's page (February 2026, no arXiv or journal version); no refereed source states the headline theorems; RC26a is an arXiv preprint (`packages/StefanichRings/sources.toml`).
- Scope: §§1.4, 1.7, 4.1 and parts of §§5.3–5.5 are stated more generally than Gest prints them (all κ-small anima, all finite abelian groups), with proof routes and no further source.
- Licence: Gest and HA are read from their authors' pages (class author-page in the manifest); neither file carries a licence statement.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "57b2477d0dce902f44344a159d325802167c5a9c", "job": "RT-StefanichRings~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->

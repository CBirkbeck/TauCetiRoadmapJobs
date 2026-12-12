<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31747#issuecomment-7643750247 -->
Review (claude) of 8080544

Verdict: accepted

**Source independence:** 26 passages compared with 4 sources (Gest, RC26a, Gai15, HA), none copied; the longest shared runs are a theorem's hypothesis clause (8 words, §2.2 (i) against Gest Proposition 6.6 (i)) and a 7-word phrase in §5.1 against Gest Warning 6.8, both inside sentences built differently; largest share Gest, 70 of 83 locators; contents compared with Gest Lectures VI–VIII: independent (order of Layers 2–4 forced by the dependency lines named above).

**Research link:** The headline targets are results of Scholze–Stefanich's theory of Gestalten (Scholze, lecture notes 2026) and its comparison with Rodríguez Camargo (2025), Definition 2.5.1; RationalAnalyticPrismatization Layer 0 uses the classes for transmutation of six-functor formalisms. Rests on the README and on Gest and RC26a as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false statement, no missing hypothesis and no unowned prerequisite. All fifteen sampled targets, and every other Gest, RC26a, Gai15 and HA locator I opened, agree with the sources at their locators; every cross-roadmap citation resolves to a section that states what is used; `Suggested.lean` elaborates with no message and correctly states nothing, since no headline is statable at the pins. There are five small corrections and two format notes, none blocking.

There are no findings.

## C01 — The id `E5:abstract.6` of the supplier addition is also taken by another open pull request on EnhancedDerivedSheaves

The unit this package adds to EnhancedDerivedSheaves, "Opposite symmetric monoidal structures, oplax left adjoints and internal duals", carries the id `E5:abstract.6`, which is the next free id of Layer E5:abstract on main (the last unit there is `E5:abstract.5 Monadicity`). The open pull request 3923 adds a unit with the same id and another subject, "Bar and cobar resolutions of an adjunction", to the same layer. The second of the two to merge renumbers its addition and its citations (here: the Conventions, §§4.2, 4.3, 4.5, the Scope section and the supplier contracts of `packages/StefanichRings/README.md`, the `Suggested.lean` docstring, and `sources.toml`).

## C02 — HA Remark 5.2.2.19 defines coalgebras of a monoidal ∞-category for associative algebras, not commutative ones

The addition (`packages/StefanichRings/additions/opposite-monoidal-structures-and-oplax-adjoints.md`, first paragraph) and the supplier contract of the README cite HA Remark 5.2.2.19, p. 828, for "the ∞-category of commutative coalgebras of C is `CAlg(Cᵒᵖ)ᵒᵖ`". At that locator (HA line 31412) the remark sets `coAlg(C) = Alg(Cᵒᵖ)ᵒᵖ`, for associative algebras of a monoidal ∞-category. A reader who opens the remark does not find the commutative definition. The definition is correct and standard; the smallest change is to say that it is the commutative analogue of the definition of HA Remark 5.2.2.19 (in the addition, in the supplier contract and in the `cited_for` line of `sources.toml`).

## C03 — The Examples of Layer 4 cite Gest §§8.1–8.2 and 8.6 for a statement about a two-point set, which is §8.3

The Examples of Layer 4 say that over `Gest(D(k))` the Gestalt `Gest(D(k × k))` is 0-affine, 0-proper and 0-étale, with the locator "Gest §§8.1–8.2, 8.6, pp. 66–67". Those sections treat the point, the empty set and the affine line. The statement for finite sets over `Gest(D(k))` is in Gest §8.3, p. 66 (Gest line 2535–2536). Add §8.3 to the locator.

## C04 — Three Checks use later sections that their *Needs:* lines neither list nor mark as used by the Check only

The Check of §4.3 uses §5.3 (a) (0-suaveness of `ℕ_X`), §4.5 (ii) and §1.3, while the *Needs:* line of §4.3 lists §§0.5, 4.2 and RationalAnalyticPrismatization §0.4; and §5.3 itself needs §4.3. The third Check of §4.2 uses §§3.4 and 4.7, and the Check of §0.1 uses §5.5 (c). No cycle results, since only the Checks use the later sections, but an implementer reading the *Needs:* lines cannot tell. Add the sections to the lines marked "for the Check only", as the Dependencies of Layer 6 already do for AnalyticStacks §0.12.

## C05 — The third Check of §4.2 stands under an "every regular κ" definition and uses theorems stated for uncountable κ without saying so

§4.2 is marked *Every regular κ*, and its third Check derives the 0-suaveness of `Gest(D(k × k))` over `Gest(D(k))` from §3.4 (i) and §4.7, which are stated for uncountable κ (and from "κ-presented"). The Checks of §§3.1 and 1.4 say which cardinal they use; this one does not, so a reader may take the derivation to hold for κ = ℵ₀. Begin the Check with "For κ uncountable".

## N01 — The addition carries one *Needs:* line for three units

In Layer E5:abstract of EnhancedDerivedSheaves each bold-labelled unit ends with its own *Needs:* line; the added section has three such units (the opposite structure, left adjoints, internal duals) and one line at the end. Splitting it (the first needs E5:abstract.1–.2, E0.5, E0.7 and `SSet.opFunctor`; the second also E5:abstract.3; the third the first two) would match the layer.

## N02 — A suggested Check for §3.5

§3.5 has no Check. One that exercises every hypothesis: the diagonal of `Gest(D(k[x])) → Gest(D(k))`, the map with ring map `k[x, y] → k[x]`, is 1-affine, 0-prim (§3.2 (i)) and a section of the projection, and the lemma returns that it is 0-affine, as §2.2 gives directly.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | PresentableNCategories §§0.2, 5.1 | yes (open head) | yes | `Pr^L_κ`, κ-good, the tower, `End_{nPr}(1) = (n−1)Pr` |
| Conventions | PresentableNCategories §§3.4, 3.5, 5.2 | yes | yes | `Mod_B(Mod_A(C)) ≃ Mod_B(C)`; `Hom_D(X, −)` right adjoint of `− ⊗ X`, internal Hom for D = C (its Check); embeddings with right adjoint `End(1)` |
| Conventions | PresentableNCategories §3.1 (Checks), Layer 0 (Examples) | yes | yes | `D(R) ∈ CAlg(Pr^L_{ℵ₀})`, hence in every `CAlg(Pr^L_κ)` |
| Conventions | PresentableNCategories §§7.1, 7.2, 7.4 | yes | yes | `h₂^κM` for M in `nPr`, n ≥ 2; forgetful pseudofunctor identity on objects and 1-cells; κ-good linear adjoints |
| Conventions | EnhancedDerivedSheaves §E1.3, §E5:abstract.2, §E5:abstract.4 | yes (main) | yes | *enhancedDerived*, *commutativeAlgebras*, *moduleObjects*, *derivedTensor_symmetricMonoidal* |
| Conventions, §§4.2, 4.3, 4.5 | EnhancedDerivedSheaves §E5:abstract.6 | the addition of this package | yes | opposite structure, coalgebras, oplax left adjoint, lax internal dual; see C01, C02 |
| §0.1 | PresentableNCategories §§5.2–5.3 | yes | yes | existence of the colimit for every regular κ, limit and sequence descriptions, fully faithful insertions left adjoint to `A ↦ A_n` |
| §0.1, §1.1, §1.2, §1.6 | RationalAnalyticPrismatization §0.1 | yes (main) | yes | `StRing`, Gestalten, laws of the initial ring, `Gest(C)`, levelwise limits, shifting, for its uncountable κ |
| §0.2, §4.6 | GeneralizedCohomology §2.11 | yes (main) | yes | relative right adjoint of a monoidal functor preserves inert edges (lax) |
| §0.2 | EnhancedDerivedSheaves §E5:abstract.2; PresentableNCategories §§3.4, 5.1 | yes | yes | as above |
| §0.3 | RationalAnalyticPrismatization §0.1 | yes | yes | Gest Proposition 6.2 with both descriptions |
| §0.3 | PresentableNCategories §§1.4, 3.3, 3.4, 4.1, 5.3, 6.3 | yes | yes | colimits as limits along right adjoints; κ-compact generation of `CAlg`; module embedding κ-good |
| §0.4 | PresentableNCategories §3.3, §5.5 (Checks) | yes | yes | algebra κ-compact iff underlying object is, κ uncountable; the Check on `k[x_i : i ∈ I]` |
| §1.2 | PresentableNCategories §§1.3, 3.3, 5.3; EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | limits in `Pr^L_κ`; terminal sequence `(∗, 0, 0, …)`; *presentable_limit* |
| §1.3 | PresentableNCategories §1.3 | yes | yes | κ-small limits created in *PrL* for uncountable κ |
| §1.4 | PresentableNCategories §§1.3, 1.4, 1.5, 2.2, 3.4, 5.1, 7.1–7.2, 7.4 | yes | yes | §2.2 Check `Fun(S^op, Ani) ⊗ D ≃ Fun(S^op, D)`; §1.5 κ-semiadditivity |
| §1.5 | PresentableNCategories §§5.2, 6.2, 6.3 | yes | yes | §6.2 is the lemma with the unit hypothesis; §6.3 κ-filtered colimits of dualizable module categories |
| §1.6 | PresentableNCategories §§3.4, 5.1, 7.1–7.2 | yes | yes | forgetful `(n+1)Pr → nPr`; `CAlg((n+1)Pr) ≃ CAlg(1Pr)_{nPr/}` |
| §1.7 | PresentableNCategories §§1.3–1.4, 3.5, 7.1–7.4, §4.1 (Checks) | yes | yes | the Check of §4.1 there is over ℤ, used here over k |
| §2.1 | RationalAnalyticPrismatization §0.2; PresentableNCategories §5.2 (Checks) | yes | yes | n-affine; the Check that `Sp` is no `Mod_M(Ani)` |
| §2.2 | RationalAnalyticPrismatization §0.2 | yes | yes | Proposition 6.6 with its three parts and the stability laws |
| §3.1 | RationalAnalyticPrismatization §0.3 | yes (main) | yes | n-prim maps (Gest Definition 6.9), with the case κ uncountable |
| §3.2 | RationalAnalyticPrismatization §0.3 | yes (main) | yes | stability of n-prim maps (Gest Proposition 6.10); it prints `CAlg(A_m)` in part (ii), as §3.2 says |
| §3.3 | RationalAnalyticPrismatization §0.3 | yes (main) | yes | n-proper maps (Gest Definition 6.12) |
| §3.4 | RationalAnalyticPrismatization §0.3 | yes (main) | yes | stability of n-proper maps (Gest Proposition 6.13) |
| §3.7 | RationalAnalyticPrismatization §0.3 | yes (main) | yes | the rigidity criterion (Gest Proposition 6.14) |
| §3.1 | PresentableNCategories §§7.1–7.2, 7.4 (and its Checks) | yes | yes | the Check on `ℤ[T]`: no ℵ₀-good right adjoint |
| §3.6 | PresentableNCategories §§3.2, 3.4, 6.4, 7.1, 7.4 | yes | yes | `Pr^L_{κ,st} = Mod_{Sp}(1Pr)`; strict linearity criterion |
| §3.6 | EnhancedDerivedSheaves §E5:presentability.4 | yes | yes | *IsRigid* (dualizable, multiplication an internal left adjoint, atomic unit), *IsDualizablePresentable* |
| §3.7 | PresentableNCategories §§2.1, 3.3 | yes | yes | `Fun(Δ[1], Ani)` κ-compact |
| §4.1 | PresentableNCategories §§3.5, 5.1, 6.1, 7.1–7.2 | yes | yes | §6.1 Check: `Ani^S` self-dual with the diagonal pairing |
| §4.2 | RationalAnalyticPrismatization §0.4 | yes (main) | yes | n-suave maps (Gest Definition 6.16) |
| §4.3 | RationalAnalyticPrismatization §0.4 | yes (main) | yes | stability of n-suave maps (Gest Proposition 6.18) |
| §4.4 | RationalAnalyticPrismatization §0.4 | yes (main) | yes | n-étale maps and their stability (Gest Definition 6.19, Proposition 6.20) |
| §4.7 | RationalAnalyticPrismatization §0.4 | yes (main) | yes | ambidexterity (Gest Proposition 6.21) with the range m ≥ n + 1 |
| §4.6 | PresentableNCategories §6.1; EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | dualizable objects; *PrL* |
| §4.7 | PresentableNCategories §8.2 (and Examples) | yes | yes | criterion for objects of `nPr`, n ≥ 3; the example `k → k[x]` |
| §5.3 | PresentableNCategories §7.4 | yes | yes | adjoints of V-linear functors |
| §5.4 | PresentableNCategories §§1.5, 6.3 (Checks) | yes | yes | splitting `Mod_{1×1}(V) = V × V` for semiadditive V |
| §5.5 | EnhancedDerivedSheaves §§E1.3, E5:abstract.4 | yes | yes | `D(R)` and its tensor product |
| §§6.1–6.2 | AnalyticStacks §7.3; PresentableNCategories §§3.4, 4.1 | yes (main; open head) | yes | the six two-level classes as RC26a Definition 2.5.1; its three Checks |
| §6.3 | EnhancedDerivedSheaves §E5:descent | yes | yes | *IsDescendable*, permanence in *moduleDescent*, the Examples `ℤ → ℤ/p` and Zariski covers |
| §6.3 | AnalyticStacks §0.12 (Check only) | yes | yes | `ℤ → ℤ[1/p] × ℤ_p` descendable |
| Scope | ChromaticHomotopyTheory §4.2 (compared, not consumed) | yes (main) | yes | higher semiadditivity of chromatic local categories |
| addition E5:abstract.6 | EnhancedDerivedSheaves E5:abstract.1, .2, .3, E0.5, E0.7 | yes (main) | yes | *OMonoidalCategory*, *laxMonoidalFunctors*, *commutativeAlgebras*, the supplied relative adjunctions and general straightening, `Cat∞` |

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §0.1 `StRing`, Gestalten | C = `D(k)`; terminal sequence; C = `1Pr` | `(k^×-monoid k, D(k), Mod_{D(k)}(1Pr), …)`; `End_0(1) = ∗`, so `(∗, 0, 0, …)`; `End_{1Pr}(Ani) = Map_{1Pr}(Ani, Ani) = (Ani^κ)^≃ ≠ Ani` | agrees with Gest Definitions 3.13, 6.1 and PresentableNCategories §5.3 | none |
| §0.2 relative algebras, index shift | `R → S`; identity; wrong shift | `f^*_0 = − ⊗_R S`, `f_{0,*}(S) = S ∈ CAlg(D(R))`; `(A/A)_n = 1`; reading the index one lower would put `(B/A)_0` in `CAlg(A_0)`, which is no ∞-category of algebras | direction pinned | none |
| §0.3 Check, not essentially surjective | C = `Fun(Δ[1], D(R))` | `End_C(1) = lim_{Δ[1]} R = R`, image `D(R) ≠ C` | true | none |
| §0.5 Check, pushout not levelwise | `k[x] ← k → k[y]` | π_0 of the pushout of multiplicative monoids maps onto products `p(x)q(y)`; `x + y` is not a product | true | none |
| §1.1 initial ring | C = `Ani`; C = `1Pr` | `(∗, Ani, 1Pr, …)`; shift of it with 0-th term `(Ani^κ)^≃` | agrees with Gest p. 47 | none |
| §1.2 levelwise limits | empty limit; `lim_j k[t]/t^j`; coslice | terminal ring; `(B/A)_0 = k[[t]]`, `k((t)) ⊗ k[t]/t^j = 0` so `B_1 ≠ D(k[[t]])`; the coslice forgetful functor creates limits, the empty one included | true | none |
| §1.4 local systems | L two points, M = ∗, N = `1Pr`; N = `Ani`; κ = ℵ₀, L = `B(ℤ/2)` | fold ⊣ diagonal with both κ-good, product not colimit-preserving; `∗ ⊔ ∗ ≠ ∗ × ∗`; `(S^n)^{hℤ/2} = Map_{ℤ/2}(S^∞, S^n) = ∅`, `(S^∞)^{hℤ/2} ≠ ∅`, so the trivial point is not compact in `Fun(B(ℤ/2), Ani)` but compact in `Ind(Fun(B(ℤ/2), Ani^ω))` | direction of the adjunction and both hypotheses pinned | none |
| §1.5 full faithfulness | A = Gest(V), n = 1; n = 0 | identity functor; `Mod_{A_0}(Ani) → A_1`, which is why the README writes `Mod_{A_n}(nPr)` | agrees with Gest Lemma 6.3 (see Source issues for n = 0) | none |
| §1.6 shifting | C ∈ `CAlg(1Pr)`; n-prim under σ | `(σGest(C)/σ𝟙)_0 = (Gest(C)/𝟙)_1 = C`; `(σB/σA)_m = (B/A)_{m+1}` in `(σA)_{m+1} = A_{m+2}`, so levels m ≥ n + 1 for σf are levels ≥ n + 2 for f | true | none |
| §1.7 (a)–(c) | (c) two-point I, `X_i = Ani`; (a) `D(k[x_1, …, x_i])`; composites | `F` = fold, `F^R` = diagonal, `F F^R(a) = a ⊔ a`; `F^R F = − ⊗_k k[x_1, x_2, …]`; `F^L F` and `F F^R` are endofunctors of Y, `F^R F` of `X_0`, as stated | agrees with Gest Lemmas 6.11, 7.6 | none |
| §2.1–2.2 n-affine | Gest(Sp) over 𝟙; ∅ over 𝟙 and over `Gest(Ani_∗)`; formal completion | `∅ ≠ ∗` in `Mod_M(Ani)`; `(∅/𝟙)_0 = ∗` the unit, and `Mod_∗(Ani_∗) = 0`; `Mod_{k[[t]]}(D(k)) → lim_j D(k[t]/t^j)` kills `k((t))` | true; (i)–(iii) as Gest Proposition 6.6 | none |
| §3.1 n-prim | identity; κ = ℵ₀, `k → k[x]` | restriction sends compact `k[x]` to `⊕_ℕ k`, not compact; levels m ≥ n + 1 ≥ 1 give `A_{m+1}` in `kPr`, k ≥ 2, where `h₂^κ` is defined | true | none |
| §3.2 (ii), `CAlg(A_{m+1})` | n = 0, m = 0 | `CAlg(A_0)` is not a target of Proposition 6.2 (n ≥ 1 there); the proof forms `colim (B(i)/A)_m ∈ CAlg(A_{m+1})`, m ≥ 0 | the README's form is the correct one | none |
| §3.2 Check, limits | `lim_j Gest(D(k[t]/t^j))` | `lim_j ⊕_ℕ k[t]/t^j ∋ (t^i)_i ∉ ⊕_ℕ k[[t]]` | true | none |
| §3.5 lowering along a section | Gestalt reading; application in §5.2 | `f ∘ g = id_B` on rings is `g ∘ f = id_Y` on Gestalten, f a section of g; for Δf the retraction is the projection, a base change of the (n + 1)-affine f | agrees with Gest Lemma 6.15 | none |
| §3.6 rigid | `D(k[x])`; `Fun(Δ[1], D(k))` | `k[x]` perfect over `k[x, y]`; `δ_*F(a, b) = F(max(a, b))`, lax map at (0, 1) for G corepresented by (1, 1), F = 1: `0 → k`; independently, `(0 → k)` is compact and not dualizable (second triangle is `k → 0 → k` at 0) | (i) holds, (ii) fails; consistent with *IsRigid* | none |
| §3.7 criterion | `Fun(Δ[1], D(k))` over `Gest(D(k))` | 0-prim: level 1 is (i), levels ≥ 2 from 1-prim; not 0-proper by (ii) | n-prim ≠ n-proper witnessed | none |
| §4.1 duals | M = `1Pr`, Δ and fold | `Δ^* = ⊔`; `⊔ ⊣ Δ` dualizes to `⊔ ⊣ Δ` (`G^* ⊣ F^*`); a left adjoint L of ⊔ would give `Map(L∗, (∗, ∗)) = ∗ ≠ ∗ ⊔ ∗` | direction pinned | none |
| §4.2 n-suave | `k → k[x]`; `k → k × k`; counit versus unit | `(∏_ℕ k) ⊗_k k[x] ≠ ∏_ℕ k[x]`; left adjoint ⊕, `(B/A)^!_0 = k ⊕ k`, dual `k × k`; `c ⊣ c^R` dualizes to `(c^R)^* ⊣ c^*`, a left adjoint of the unit | agrees with Gest Definition 6.16 | C05 |
| §4.3 base change, Check | `ℕ_X` over `D(ℚ)` to `D(ℚ[x])` | `(∏_ℕ ℚ) ⊗ ℚ[x]` = bounded degree sequences, misses `(x^i)_i ∈ ∏_ℕ ℚ[x]`; at m = 1 `⊕_ℕ D(ℚ) = ∏_ℕ D(ℚ)` dualizable; consistent with §3.2 (iii) for the 1-prim `ℕ_X` | true | C04 |
| §4.5 limits of suave algebras | empty limit; `A × A` | `(∅/X)^!_m` initial; `1 ⊔ 1`, `= 1 × 1` for m ≥ 1 | agrees with Gest Proposition 7.5 | none |
| §4.6 linear adjoints | `k → k × k`; `k → k[x]` | ⊕ preserves perfect pairs; restriction sends `k[x]` to `⊕_ℕ k`, not dualizable, and there is no left adjoint; `Map(f_♯N ⊗ X, Y) = Map(X, f_*(N^∨) ⊗ Y)` by the projection formula | true | none |
| §4.7 ambidexterity | `G_a` over `D(k)`, m = 1 and m = 0 | m = 1: restriction two-sided adjoint; m = 0: no left adjoint, so the range m ≥ n + 1 is sharp | agrees with Gest Proposition 6.21 | none |
| §5.1 1-affine | X = Gest(V), C = V | `O_2 = Mod_V(1Pr)`, the identity | agrees with Gest p. 51 and Warning 6.8 | none |
| §5.2 diagonals | hypotheses of §3.5 | Δf (n + 1)-affine (diagonals of affine maps), n-prim by hypothesis, section of the (n + 1)-affine projection | follows from §3.5 | none |
| §5.3 anima | two points over 𝟙; L = ∅; levels | product `Ani × Ani → Ani` not colimit-preserving, so 0-étale and not 0-prim; `lim_∅ : 0 → Ani` picks `∗`, not initial; `A_{m+1}` is in `2Pr` exactly for m ≥ 1 | consistent with (a), (d) | none |
| §5.4 sets | ℕ over `D(ℚ)`; two points over 𝟙; κ-semiadditive `A_1` | `(∏ℚ/⊕ℚ)·e_j = 0` for all j; `∗ × ∗ = ∗`; `M = (⊕_I 1·e_i) ⊗_R M = ⊕_i e_iM` | true | none |
| §5.5 classifying anima | n = 0; induction; (c); R = 0; G = 0 | `R^{hG} = R` and `Fun(B(G), D(R)) ≠ D(R)`; §5.2 at n − 1 with the 0-prim diagonal, base change to `B^n(G)_X`; summand `B^{N+1}(G)` with N = max(n, 1) is 1-affine in the union; both degenerate cases collapse | true | none |
| §6.2 comparison | `ℤ → ℤ[T]`; `Λ → Λ × Λ`; clause (d) | 0-proper, 1-étale, not 0-suave on both sides; 0-étale and 0-proper on both sides; `f_{1♯}D(Y)` dualizable with dual `D(Y)` by §4.6, so the two level-one conditions agree | agrees with RC26a Definition 2.5.1 and AnalyticStacks §7.3 | none |
| §6.3 descendable | `ℤ → ℤ/p`; `Fun(Δ[1], D(k))` | `I^{⊗m} → ℤ` is `p^m ≠ 0`; `(B/A)_0 = k`, descendable and not an isomorphism | true | none |
| addition E5:abstract.6 | `Spaces`; diagonal of `D∞(k)`; `X = Y = ⊕_ℕ k` | coalgebras of cartesian `Spaces` are `Spaces`; `L(1) = k ⊕ k` with counit the fold and `e_i ↦ e_i ⊗ e_i`; `(∏k) ⊗ (∏k) → ∏_{ℕ×ℕ} k` has image the finite-rank matrices | true; lax and not strong | C02 |
| Headlines 1–4 (Summary, `Suggested.lean` docstring) | each against §§3.5, 5.2; 4.5; 5.3–5.5; 6.2 | hypotheses and conclusions identical clause by clause | README and docstring agree | none |

## Duplication and overlap

RationalAnalyticPrismatization (on main) owns, in its Layer 0, `StRing`, Gestalten, the five classes and Gest Propositions 6.2, 6.6, 6.10, 6.13, 6.14, 6.18, 6.20, 6.21 for its fixed uncountable κ. I compared its §§0.1–0.4 line by line with this README: the propositions are cited by their parts and not proved again (§§0.3, 2.2, 3.2, 3.4, 3.7, 4.3, 4.4, 4.7), and what this roadmap restates is the definitions, each marked as a variant for every regular κ that agrees with the owner's for uncountable κ, with the table of the Scope section saying so row by row. The variant is real: the Checks of §§1.4 and 3.1 compute at κ = ℵ₀ what fails there. PresentableNCategories §5.3 proves the existence of the colimit for every regular κ and names RationalAnalyticPrismatization as the owner of `StRing`; §0.1 cites it. I found no second owner of base change, κ-presented algebras, Gestalten of anima, the coalgebras of suave maps, limits of suave algebras or the two bridges in the roadmaps on main or at the open heads (searched by object: "Stefanich ring", "n-suave", "Gestalt", "oplax", "commutative coalgebra"). No Mathlib or Tau Ceti declaration states any target: the pinned Tau Ceti has ∞-operads, symmetric monoidal quasicategories and κ-filtered colimits (`SSet.InfinityOperad`, `SSet.SymmetricMonoidal`, `SSet.HasCardinalFilteredColimits`) and neither compact objects, presentable quasicategories nor algebra objects. The package drops no id and no open pull request changes this roadmap; the one overlap fact is C01.

Overlap check: read PresentableNCategories, RationalAnalyticPrismatization, AnalyticStacks, EnhancedDerivedSheaves; shared objects: `StRing`, Gestalten, the five classes and their stability and ambidexterity (owner RationalAnalyticPrismatization Layer 0 for uncountable κ; this roadmap keeps the every-regular-κ variants and cites the theorems), the existence of the colimit `StRing` (owner PresentableNCategories §5.3), the two-level classes (owner AnalyticStacks §7.3; this roadmap owns only the comparison), descendable algebras (owner EnhancedDerivedSheaves §E5:descent).

## Supplier order

The dependency check prints `depcheck: 37 roadmaps, 166 edges, 0 problem(s)`: no UPWARD or CYCLE line. PresentableNCategories is an open pull request that adds a new roadmap folder and stands directly before StefanichRings in the merge order; RationalAnalyticPrismatization, AnalyticStacks, EnhancedDerivedSheaves, GeneralizedCohomology and ChromaticHomotopyTheory are on main. No gap token and no "must provide" line occurs in the README, the addition or the manifest. The four statements the design planned for suppliers are each recorded: three as sections of this roadmap (§§1.4, 1.7, 4.1, each saying in which layer of PresentableNCategories it belongs, that roadmap being still a pull request), one as the addition to EnhancedDerivedSheaves, placed after the last unit of its layer on main, in the heading form of that layer, with no record line and with HA locators that the README's supplier contracts give.

## Questions for the author

None.

## Verified sound

- Sources, the seeded sample (15 of 15 verified against the text): §0.1 (Gest Definitions 1.26, p. 14; 3.13, p. 28; 6.1 and footnote 17, p. 47; §7.4, p. 65); §0.2 (paragraph after Definition 6.1 and footnote 18, p. 47); §1.1 (p. 47; Remark 3.14, p. 28); §1.2 (§6.2, p. 50; proofs of Propositions 7.5 and 7.9, pp. 62, 65); §1.5 (Lemma 6.3, p. 49; paragraph after Definition 6.5, p. 51); §1.7 (Lemma 6.11, p. 54; Lemma 7.6, pp. 62–63); §2.2 (Proposition 6.6, p. 51); §3.1 (Definition 6.9, p. 52); §3.2 (Proposition 6.10, pp. 52–53); §3.5 (Lemma 6.15, p. 55); §3.6 and §3.7 (Proposition 6.14, p. 55); §4.7 (Proposition 6.21, p. 58; Lemma 6.22, p. 59; Corollary 4.6, p. 32); §5.1 (Definition 6.5, Warning 6.8, p. 51; Gai15 Definition 1.3.7, p. 13); §6.2 (RC26a §2.5.1, Definition 2.5.1 and Remark 2.5.2, p. 19). Also read: Gest Proposition 6.2, pp. 47–48; Proposition 6.4, p. 49; Definitions 6.12, 6.16, 6.19; Propositions 6.13, 6.18, 6.20; Proposition 7.5, p. 62; §§8.1–8.6, pp. 66–67; Proposition 8.1 (1), p. 67; Corollaries 8.15–8.16, p. 75; Theorem 3.4 and Example 3.5, p. 23; paragraph after Theorem 7.1, p. 60; HA Remarks 2.4.2.7 (p. 294), 5.2.2.19 (p. 828), 5.2.2.25 (p. 830), 5.2.5.8 and 5.2.5.10 (pp. 860–861), Corollary 7.3.2.7 (p. 1292). No locator was flagged by the author as unverified.
- Library declarations opened at the pins (9 of 9 exist under the names cited): `SSet.Quasicategory`; `SSet.spaces` (`TauCeti/AlgebraicTopology/Quasicategory/Spaces/Basic.lean`); `SSet.catInfty` (`TauCeti/AlgebraicTopology/Quasicategory/CatInfty.lean`); `SSet.SymmetricMonoidal` and `SSet.SymmetricMonoidalFunctor` (`TauCeti/AlgebraicTopology/Quasicategory/SymmetricMonoidal.lean`); `TauCeti.Biequivalence` (`TauCeti/CategoryTheory/Bicategory/Biequivalence.lean`); `CategoryTheory.Bicategory.Adjunction` and `CategoryTheory.Pseudofunctor.mapAdjunction` (`Mathlib/CategoryTheory/Bicategory/Adjunction/Basic.lean`); `Bicategory.Opposite.bicategory` (`Mathlib/CategoryTheory/Bicategory/Opposites.lean`, whose namespace is `Bicategory.Opposite` at top level, so the name is complete as written); `Cardinal.IsRegular` (`Mathlib/SetTheory/Cardinal/Regular.lean`); `SSet.opFunctor` (`Mathlib/AlgebraicTopology/SimplicialSet/Op.lean`).
- Elaboration: `lake env lean` on `packages/StefanichRings/Suggested.lean` from the content repository ends with no output (no error, no warning, no `sorry`). The file declares nothing, so the one-tactic probe, the `#check` comparison of signatures and the padding audit have no declaration to act on. No `set_option`, no sorry'd data, one import that exists at the pin.
- Headline theorems (four, from the Summary): lowering the level of affineness (§§3.5, 5.2); limits of suave algebras (§4.5); Gestalten of anima (§§5.3–5.5); the two-level classes (§6.2). None is statable at the pins: each is about Stefanich rings, which need `Pr^L_κ`, `CAlg`, `Mod` and the tower `nPr`; I confirmed that the pinned Tau Ceti has none of these carriers, and each headline is named in the module docstring with what it lacks. No stand-in is stated.
- Backticked names: the README attributes no backticked identifier to this roadmap (targets of other roadmaps are in italics, as the Conventions say), and I found no cited name or section that fails to resolve.
- Downstream use: lowering the level of affineness (Summary; Gest Lemma 6.15 and Proposition 8.1 (1)), 6 clauses: map of Stefanich rings → §0.2; (n + 1)-affine → §2.1; n-prim → §3.1 with adjoints in `h₂^κ` from PresentableNCategories §7.1; section of an (n + 1)-affine map → §2.1; diagonal → Conventions and §3.3; conclusion n-affine → §2.1.
- Downstream use: the two-level comparison (Summary; consumer AnalyticStacks §7.3, RC26a Remark 2.5.2), 7 clauses: V stable in `CAlg(1Pr)` → PresentableNCategories §§3.1, 6.4; `Pr_V`, `1Aff_V`, `Pr_X` → §6.1 and AnalyticStacks §7.3; κ-presented → §0.4; the image Gestalt → §6.1; the six classes there → AnalyticStacks §7.3; the five classes here → §§3.1, 3.3, 4.2, 4.4; the extra 1-étaleness in (d) → §4.4 with §4.6.
- Downstream use: the consumer RationalAnalyticPrismatization §0.5 (transmutation) uses n-affine, n-proper, 0-suave and 0-prim maps of Gestalten over `Gest(D(∗))`: 4 clauses, provided by §§2.1, 3.3, 4.2, 3.1 in the uncountable case, where they are that roadmap's own definitions. A trial statement in Lean was not attempted: no carrier of any clause exists at the pins.
- Completeness: every layer ends with Examples and Dependencies; every theorem has hypotheses and a locator or a stated derivation; the 65 Checks of the README and the 6 of the addition read, all true, each excluding a named wrong variant or a degenerate case.
- Process residue: no machine path, pull-request number, date or hand-off note in the README, the Lean file, the manifest or the addition; no LaTeX delimiters.
- Arrangement: Layers 2, 3 and 4 treat affine, prim and proper, suave and étale maps in the order of Gest §§6.3–6.6. The order is forced: §3.2 (i) and §3.5 need §§2.1–2.2, and §§4.4 and 4.7 need §§3.1 and 3.3. The scopes are not the source's: Layer 1 gathers Gest §§6.1, 6.2, 8.3–8.5 and Lemmas 6.3, 6.11, 7.6; Layer 3 adds the comparison with *IsRigid*; Layer 4 takes in Gest §7.2 and Lemma 6.22; Layer 5 reorders Lecture VIII around Proposition 8.1; Layer 6 has no counterpart in the notes.

Source independence: 26 passages compared with 4 sources (Gest, RC26a, Gai15, HA), none copied; the longest shared runs are a theorem's hypothesis clause (8 words, §2.2 (i) against Gest Proposition 6.6 (i)) and a 7-word phrase in §5.1 against Gest Warning 6.8, both inside sentences built differently; largest share Gest, 70 of 83 locators; contents compared with Gest Lectures VI–VIII: independent (order of Layers 2–4 forced by the dependency lines named above).

Research link: The headline targets are results of Scholze–Stefanich's theory of Gestalten (Scholze, lecture notes 2026) and its comparison with Rodríguez Camargo (2025), Definition 2.5.1; RationalAnalyticPrismatization Layer 0 uses the classes for transmutation of six-functor formalisms. Rests on the README and on Gest and RC26a as read.

## Not verifiable

- Ste23 (compare-only citations in the Scope section: Theorems 1.0.3–1.0.5, 3.3.2, 5.4.2, Corollaries 3.3.5, 5.4.4) and Gai15 Theorems 2.1.1, 2.2.2, 2.2.6 and §9.3 were not opened: they support no target, only the sentences saying what is not consumed. Mat16 Definition 3.18 was not opened; the notion is taken from EnhancedDerivedSheaves §E5:descent, which I read.
- The README's remark that the proof of Gest Proposition 8.1 (2) uses Corollary 8.14 under a hypothesis its statement does not print was not checked beyond seeing that the proof cites Corollary 8.14 (Gest line 2571–2572); the statement is outside the roadmap.
- Ownership against open pull requests was checked through the roadmap search at the indexed heads, not by reading each of the 342 pull requests.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in Gest at Proposition 6.10 (ii), p. 52: the source says filtered colimits of n-prim algebras commute with the functor to `CAlg(A_m)` for m ≥ n; it should be `CAlg(A_{m+1})` for m ≥ n, as its proof on p. 53 forms the colimit of the `(B(i)/A)_m` there; affects a stated result.
- **Misprint** in Gest at Lemma 6.3, p. 49: the source says the functor `Mod_{A_n}(1Pr) → A_{n+1}` for n ≥ 0; it should be modules in `nPr` (in anima for n = 0), since `A_0` is only a commutative monoid in anima; affects nothing.

## For the human reviewers

- Scope: 70 of 83 locators are to Gest, unpublished lecture notes on an author's page (preface February 2026, no arXiv or journal version); the theory is announced there as joint work with Stefanich. `packages/StefanichRings/sources.toml`, entry `Gest`.
- Scope: the definitions of Layers 0, 2, 3, 4 restate, for every regular κ, definitions RationalAnalyticPrismatization Layer 0 owns for uncountable κ (README, Scope and ownership). Whether the ℵ₀ variants merit a second statement is a decision of ownership.
- Not tested: Ste23 and the theorems of Gai15 cited as comparisons only were not opened.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "80805441ccf600dc096eae6afa60fe95e6e0c31d", "job": "REV-PKG-StefanichRings", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->

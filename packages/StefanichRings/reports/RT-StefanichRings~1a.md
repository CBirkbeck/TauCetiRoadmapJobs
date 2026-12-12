<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31747#issuecomment-7644485489 -->
Red team round 1 pass a (claude) of 8080544

Verdict: accepted

**Source independence:** 8 passages compared with 3 sources (Gest: the paragraph after Definition 6.1 against §0.2, §6.2 against §0.5, p. 51 against §2.1, the discussion after Definition 6.16 against §4.2, §8.5 against §5.5, Proposition 6.14 against §3.6; HA Remark 2.4.2.7 against the addition; RC26a Definition 2.5.1 against §6.2), none shared beyond formulas and hypothesis lists; largest share Gest, 67 of 80 locators; contents compared with Gest Lectures VI–VIII: independent (Layer 0 draws on the opening of Lecture VI and §6.2, Layer 1 on Lemma 6.3, §6.1, Lemmas 6.11 and 7.6 and Lecture III, Layer 5 on Lecture VIII, Layer 6 on other sources; Layers 2, 3, 4 follow the order affine, prim and proper, suave and étale of §§6.3–6.6, which §3.2 (i), §3.5 and §4.7 force, and each adds material from elsewhere: §7.4, §7.2, the rigidity comparison, §4.1).

**Research link:** The targets are results of Scholze's 2026 lecture notes on joint work with Stefanich (Gest Lectures VI–VIII); the two-level classes are those Rodríguez Camargo (2025) uses for Cartier duality (RC26a §2.5); 1-affineness compares with Gaitsgory (2015) and Stefanich (2023). Rests on the README's sources, read at their locators.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Four small corrections and four format notes, none blocking. The whole
README (1266 lines), the whole `Suggested.lean` (54 lines), the supplier addition
`additions/opposite-monoidal-structures-and-oplax-adjoints.md` and `additions.json` were read line
by line. No Lean was elaborated (the file declares nothing).

## C01 — The Check of §1.4 that "the uncountability of κ is needed" uses an anima that is not κ-small at κ = ℵ₀, so it does not test the statement at ℵ₀

The statement of §1.4 is about maps of κ-small anima. Its fourth Check (README lines 363–367) takes
κ = ℵ₀ and "the same N, M and L", that is L = `B(ℤ/2)`, which is not a finite anima; at κ = ℵ₀ the
statement says nothing about it, so a reader cannot conclude from this Check that the hypothesis
"κ uncountable" is needed. Every sentence of the Check is true as mathematics (I recomputed it: the
point with trivial action has homotopy fixed points `X^{hℤ/2}`, which do not commute with the
filtered colimit `S^∞ = colim S^n` of free spheres), so this is not a false statement, only a
witness outside the hypothesis.

A witness inside the hypothesis: N = `1Pr`, M = ∗, L = `S¹`, a finite anima. The colimit of the
constant diagram is `Fun(S¹, Ani)`; the limit in `Pr^L_{ℵ₀}` is `Ind(Fun(S¹, Ani^ω))`
(PresentableNCategories §1.3). The free ℤ-torsor (the universal cover `∗ → S¹`) is compact in
`Fun(S¹, Ani)` and has fibre ℤ, which is not a compact anima, and no nonempty pointwise compact
local system maps to it (a finite set with a permutation has no equivariant map to ℤ with
translation), so the comparison `Ind(Fun(S¹, Ani^ω)) → Fun(S¹, Ani)` is not essentially surjective
and `φ_* ≠ φ_!`. Replacing `B(ℤ/2)` by `S¹` in that Check, with this computation, makes it test
the hypothesis.

## C02 — Layer 0 needs §1.1 and Layer 1 needs Layer 0, although the fact §0.2 takes from §1.1 is already a supplier statement

§0.2 (line 150) and §0.3 cite §1.1 for the structure maps `nPr → A_{n+1}` and the initial ring, and
the Dependencies of Layer 0 (line 252) record "§1.1 (for §§0.2–0.3), which needs §0.1 only". At the
level of sections there is no cycle (§0.1 → §1.1 → §0.2 → …), and I checked that §1.1's *Needs:*
line indeed lists only §0.1 of this roadmap. At the level of layers, though, Layer 0 depends on
Layer 1 and Layer 1 on Layer 0, and an implementer who builds layer by layer is stopped at §0.2.

The structure map used in §0.2 is not a result of §1.1: it is the identification
`CAlg(nPr) ≃ CAlg(1Pr)_{(n−1)Pr/}` of PresentableNCategories §5.1 (first bullet), which §0.2's
*Needs:* line already cites. §0.2 could cite that for the structure map, and the bullet of §0.3 on
the initial ring could cite PresentableNCategories §5.3 (Checks) for the initial sequence; or §1.1
could stand in Layer 0 after §0.1. Either removes the backward edge; the choice is the author's.

## C03 — HA Remark 5.2.2.19 is cited for commutative coalgebras, and it writes the definition for associative ones

The supplier addition (first unit, last sentence), the supplier contracts of the README (line 1218)
and `sources.toml` cite HA Remark 5.2.2.19, p. 828, for "the commutative coalgebras of C are
`CAlg(Cᵒᵖ)ᵒᵖ`". At that locator (HA line 31404–31413) the remark concerns the bar and cobar
adjunction of Theorem 5.2.2.17 and writes `coAlg(C) = Alg(Cᵒᵖ)ᵒᵖ` for associative coalgebra objects;
commutative coalgebras are not mentioned there. Nothing is false (the commutative definition is the
evident analogue and is a definition, not a theorem), but a reader who opens the locator does not
find the stated object. Say "the commutative analogue of the convention of HA Remark 5.2.2.19" in
the three places. The other HA locators of the addition were opened and support what is cited
(Verified sound).

## C04 — Two adders of `EnhancedDerivedSheaves §E5:abstract.6`

The open revision of EnhancedDerivedSheaves at pull request 3923 also adds a section
`E5:abstract.6` (bar and cobar resolutions of an adjunction; I read its heading and first three
units: a different subject, no overlap of content with this package's addition). The second to
merge renumbers its addition and its citations. On main the layer's last unit is `E5:abstract.5`,
no heading or sentence of the supplier mentions `E5:abstract.6`, so the id this package carries is
the next free one today.

## N01 — Checks that use later sections do not say so

Several Checks rest on sections that their *Needs:* line does not list and that come later: §0.1
(Check) on §5.5 (c); §2.1 (third and fourth Checks) on §2.2 (i); §4.2 (third Check) on §§3.4, 4.7;
§4.3 (Check) on §§1.3, 4.5 (ii), 5.3 (a); §1.6 (Check) on §2.1. None creates a cycle among
statements. One clause "(used by the Check only)" on each *Needs:* line, as §6 already does for
AnalyticStacks §0.12, would tell an implementer that the statement does not wait for them.

## N02 — One library name is written without its root namespace

`Bicategory.Opposite.bicategory` (lines 683, 701, 860, 1178) is
`CategoryTheory.Bicategory.Opposite.bicategory` in `Mathlib/CategoryTheory/Bicategory/Opposites.lean`;
the other Mathlib names of the README carry `CategoryTheory.`.

## N03 — A clause of the addition's first Check reads backwards

"Taking commutative algebras of `Spaces` instead would give commutative monoids, which are not all
anima" (addition, first Checks). What is meant is that the forgetful functor `CAlg(Spaces) → Spaces`
is not an equivalence (an anima need not carry, and may carry several, commutative monoid
structures). Wording only.

## N04 — The locator of the Layer 4 Examples omits the subsection that gives one of its three facts

"`Gest(D(k × k))` is 0-affine, 0-proper and 0-étale" (line 853) is Gest §8.3 (finite sets over
`Gest(D(k))`, Gest line 2535–2536); the sentence cites §§8.1–8.2, 8.6 only.

## Suggested.lean declarations and README targets

`Suggested.lean` declares nothing: `namespace TauCetiRoadmap.StefanichRings` … `end`, one module
docstring, one import. Table of declarations: empty (0 rows). `#check` comparison: not applicable,
no declaration. The docstring names the four headline theorems and, for each, the missing carriers.

Headline theorems (README lines 19–30) and statability at the pins:

| headline | README section | statable at the pins? | what I checked |
| --- | --- | --- | --- |
| lowering the level of affineness | §§3.5, 5.2 | no | needs `StRing`, `CAlg(nPr)`, `h₂^κ`; the pinned Tau Ceti has `SSet.Quasicategory`, `SSet.spaces`, `SSet.catInfty`, `SSet.SymmetricMonoidal`, `InfinityOperad/{Basic,Assoc,LM,Nerve}`, `CardinalFilteredColimit`, and no κ-compact objects, no presentable quasicategories, no algebra or module objects (grep of `TauCeti/AlgebraicTopology` and `Mathlib/AlgebraicTopology` for presentable, compact object, CommAlg, AlgebraObject: no hit in the quasicategory files) |
| limits of suave algebras | §4.5 | no | same carriers, and commutative coalgebras |
| Gestalten of anima, `B^{n+1}(G)` | §§5.3–5.5 | no | same, and `D(R)` as a commutative algebra of `Pr^L_κ` |
| two-level classes | §6.2 | no | same, and `Pr_V`, `1Aff_V` |

No statable headline is absent, nothing is stated through a stand-in, and there is no padding (no
declaration at all). A purely bicategorical statement on the pinned carriers (an adjunction read in
the 1-cell opposite) would be padding and is rightly not stated.

Bold or headed README targets read: 36 numbered sections (§§0.1–0.5, 1.1–1.7, 2.1–2.2, 3.1–3.7,
4.1–4.7, 5.1–5.5, 6.1–6.3), 37 *Needs:* lines, 32 Checks blocks, 7 Examples blocks, and the three
units of the addition.

## The adversarial pass: instances and computed values

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, two Homs | n = 1, M = `D(k)`, X = k, Y = k[1] | `[X,Y] = k[1]`; `Hom_M = Ω^∞(k[1]) = K(k,1)`, π₁ = k | agrees | none |
| Conventions, indexing | `Gest(D(k))`, `k → k[x]` | `O_0 = Map_{D(k)}(k,k) = (k,·)`; `f^*_0 = −⊗k[x]`; `f_{0,*}(1) = k[x]`, not k | agrees, pins the index shift | none |
| §0.2 relative algebras | identity; `R → S` | `(A/A)_n = 1`; `(B/A)_0 = S`, `(B/A)_1 = D(S)` (right adjoint of `Mod_{D(R)}(1Pr) → Mod_{D(S)}(1Pr)` is restriction, PresentableNCategories §3.2) | agrees | none |
| §0.3 limit description, every regular κ | slice of the limit of PresentableNCategories §5.3; κ = ℵ₀ | the towers `CAlg(nPr)_{A_n/} = CAlg(Mod_{A_n}(1Pr))` and `CAlg(A_n)` interleave (Gest line 1760–1769), a cofinality argument that uses no cardinal | holds for every κ; full faithfulness only claimed for uncountable κ, as the source's proof needs (forgetful functor of a κ-presented algebra κ-good) | none |
| §0.3 Check 2 | C = `Fun(Δ[1], D(R))` | unit = constant functor, right adjoint = limit over Δ[1] = value at the initial vertex 0, so `End_C(1) = R`; image of R is A; `B_1 = C ≠ D(R)` | agrees | none |
| §0.4 | `k[x]`; `k[x_i]`, `|I| ≥ κ` | `⊕_ℕ k` countable colimit of compacts; dimension `|I|` not κ-compact | agrees | none |
| §0.5 Check | `k[x] ⊗_k k[y]` at level 0 | pushout of monoids `(k[x],·) ⊔_{(k,·)} (k[y],·)` = classes `p ⊗ q`, image the products `p(x)q(y)` (injective: `pq = p′q′ ≠ 0` forces `p = cp′`); `x + y` is not a product | agrees | none |
| §1.1 Checks | C = Ani, `1Pr`, `D(k)` | `(∗, Ani, 1Pr, …)`; `End_{1Pr}(Ani) = Map_{Pr^L_κ}(Ani, Ani) = (Ani^κ)^≃` | agrees | none |
| §1.2 levelwise limits and `(lim B_i/A)_n = lim (B_i/A)_n`, every regular κ | κ = ℵ₀, where limits in `Pr^L_κ` are `Ind_κ(lim C_i^κ)` and not limits in `Cat∞` | for κ-compact a: `Map(a, f_*1) = Map_L(f^*a, 1) = lim_i Map(a, f_{i,*}1)` because `f^*a`, 1 lie in `lim C_i^κ`; also the projections of §0.3 are right adjoints | holds for every κ | none |
| §1.2 Check 2 | `lim_j D(k[t]/t^j)` | `(B/A)_0 = k[[t]]`; `k((t)) ⊗ k[t]/t^j = 0` for all j | agrees | none |
| §1.3 Check | `B(ℤ/2)` over `D(ℚ)` | `D(ℚ[ℤ/2]) = D(ℚ) × D(ℚ)`; `ℚ^{hℤ/2} = ℚ` | agrees | none |
| §1.4 statement | L = ∅; two points; `B(ℤ/2)`; N = Ani (not in `2Pr`) | initial = terminal; fold ⊣ diagonal with both κ-good, product not colimit-preserving; `∗ ⊔ ∗ ≠ ∗ × ∗` in Ani | agrees; constant diagrams: `lim_F x` and `colim_F x` both `Fun(F, Ani) ⊗ x` since `Fun(F, Ani)` is self-dual for κ-small F, κ uncountable | none |
| §1.4 Check 4 | κ = ℵ₀, L = `B(ℤ/2)`; L = `S¹` | see C01 | true but outside the hypothesis | C01 |
| §1.5 | n = 0; A = Gest(V), n = 1 | `Mod_{A_0}(Ani) → A_1` has `G(1) = End_{A_1}(1) = A_0`, the unit; identity functor | agrees with PresentableNCategories §6.2 | none |
| §1.6 shifting | C = Ani; Gest(C) | `σ𝟙 = Gest(1Pr)`; `(σB/σA)_0 = (B/A)_1 = C`; 0-th term `End_{Mod_C(1Pr)}(C) = (C^κ)^≃` | agrees | none |
| §1.7 (a)–(c) | (c): two copies of Ani; (a): `D(k[x_1..x_i])` | `F F^R(a) = a ⊔ a`; `F^R F = −⊗k[x_1,x_2,…]` | agrees with Gest Lemmas 6.11, 7.6 | none |
| §2.1 Checks | Gest(Sp) over 𝟙; ∅ over 𝟙 and over `Gest(Ani_∗)` | `Mod_M(Ani)`: ∅ ≠ ∗, Sp pointed; `(∅/𝟙)_0 = ∗` the unit, truncation = 𝟙; `Mod_∗(Ani_∗) = 0` with ∗ ≠ S⁰ | agrees | none |
| §2.2 Check 2 | formal completion | `k((t)) ↦ 0`, so `Mod_{k[[t]]}(D(k)) → lim_j D(k[t]/t^j)` not an equivalence | agrees | none |
| §3.1 Check | κ = ℵ₀, `k → k[x]` | restriction sends `k[x]` to `⊕_ℕ k`, not compact | not 0-prim at ℵ₀, 0-prim for uncountable κ | none |
| §3.2 (ii) index | n = 0 in the source's proof | proof forms `colim (B(i)/A)_m ∈ CAlg(A_{m+1})`, m ≥ 0 (Gest line 1986); the printed `CAlg(A_m)`, m ≥ n, would include `CAlg(A_0)` | README's reading is the correct one | Source issues |
| §3.2 Check 2 | `lim_j ⊕_ℕ k[t]/t^j` | Mittag-Leffler, equals the t-adic completion of `⊕_ℕ k[[t]]`, contains `(t^i)_i ∉ ⊕_ℕ k[[t]]` | agrees | none |
| §3.3 iterated diagonals | k = 0, 1, 2; Y = X | `Y^{∅/X} = X`; `Y ×_X Y`; `Y ×_{Y×_XY} Y = Y^{S¹/X}`; identities | agrees | none |
| §3.5 | direction of the section | `f : A → B`, `g : B → A`, `f∘g = id_B`: in Gestalten `Y → X′ → Y` is the identity | agrees with Gest Lemma 6.15 and with §5.2's use (Δ is a section of a projection) | none |
| §3.6 Check 2 | C = `Fun(Δ[1], D(k))` | `δ_*F(a,b) = F(max(a,b))` (initial object of `{c : (a,b) ≤ (c,c)}`); lax map at (0,1): `G(0,1) ⊗ F(1) → G(1,1) ⊗ F(1)`; for G corepresented by (1,1), F = 1: `0 → k` | (i) holds, (ii) fails | none |
| §3.6 comparison with *IsRigid* | M = `Mod_Sp(1Pr)` | (i) ⇔ `map(1,−)` colimit-preserving (unit compact) and κ-good, Sp-linearity automatic (PresentableNCategories §7.4); *IsRigid* at EnhancedDerivedSheaves §E5:presentability.4 = dualizable + internal left adjoint multiplication + compact unit | the two implications stated follow | none |
| §3.7 Check 1 | `Gest_X(Fun(Δ[1], D(k)))` | level-1 condition of Δf is `R ⊗ R → R` in `Mod_{R⊗R}(A_2)` = (ii) of §3.6, which fails; f itself 0-prim | "its diagonal is not 0-prim" is correct | none |
| §4.1 direction | M = `1Pr`, Δ and fold on Ani, Ani × Ani | fold ⊣ Δ; rule `F ⊣ G ⇒ G^* ⊣ F^*` gives fold ⊣ Δ again; the direction-keeping rule gives Δ ⊣ fold, false since `Map(L(∗), (∗,∗)) = ∗ ≠ ∗ ⊔ ∗` | agrees | none |
| §4.2 dual of the coalgebra | V in `A_{m+1}` | `Map(V, [f_♯1, 1]) = Map(V ⊗ f_♯1, 1) = Map(f_♯f^*V, 1) = Map(f^*V, 1) = Map(V, f_*1)` | agrees | none |
| §4.2 Checks | `k → k[x]`; `k → k × k` | `(∏_ℕ k) ⊗ k[x] ≠ ∏_ℕ k[x]`; diagonal has left adjoint ⊕, `(B/A)^!_0 = k ⊕ k` | agrees | none |
| §4.3 Check | `ℕ_X` over `D(ℚ)`, base change to `D(ℚ[x])` | `(∏_ℕ ℚ) ⊗ ℚ[x]` = sequences of bounded degree, misses `(x^i)_i`; consistent with §3.2 (iii) because `∏_ℕ : ∏_ℕ D(ℚ) → D(ℚ)` does not commute with countable sums, so `ℕ_X` is not 0-prim | agrees with §§3.2, 5.4 | none |
| §4.5 Checks | empty limit; `A × A` | initial coalgebra; `1 ⊔ 1` | agrees | none |
| §4.6 | `k → k × k`; `k → k[x]` | `Map(f_♯N ⊗ X, Y) = Map(X, f_*(N^∨) ⊗ Y)`, so `(f_♯N)^∨ = f_*(N^∨)`; restriction sends `k[x]` to `⊕_ℕ k`, not dualizable, and has no left adjoint partner | agrees | none |
| §4.7 Check | `G_a`, m = 0 and m = 1 | m = 0: `f^*_0` has no left adjoint; m = 1: two-sided | range m ≥ n + 1 sharp | none |
| §5.3 | L = ∅; two points over 𝟙; φ = id | initial; product does not preserve colimits, so not 0-prim | agrees | none |
| §5.4 | `D(k)` finite I; ℕ over `D(ℚ)`; two points over 𝟙 | `k^I`; `(∏ℚ)/(⊕ℚ) ↦ 0`; `∗ × ∗ = ∗` | agrees; with `A_1` κ-semiadditive, `M = ⊕_i e_iM` gives `Mod_{⊕_I 1}(A_1) ≃ ∏_I A_1` | none |
| §5.5 (a) | fibres `B^j(G)`, j = 0, 1, ≥ 2; ∅; ∗ | finite product; `H^*(G; −)` exact, = orbits via the norm; `C_*(B^{j−1}G; R) = R` for j ≥ 2 | 0-prim at each iterated diagonal | none |
| §5.5 (b), (c) | n = 0; induction; N = max(n, 1) | `R^{hG} = R` and `R[G] = R × (≠ 0)`, so `Fun(BG, D(R)) ≠ D(R)`; diagonal (n − 1)-affine by §5.2 reindexed; summand inclusion 1-affine | agrees | none |
| §5.5 hypotheses | R = 0; G = 0 | everything zero; all `B^{n+1}(G)` a point | both needed | none |
| §6.2 (b)–(d) | definitions of AnalyticStacks §7.3 against §§3.1, 4.2 | AS 0-suave = 1-étale + right adjoint of counit; here 0-suave = 1-suave + level-one left adjoint + right adjoint of counit; given 1-suave, `f_{1,♯}D(Y)` dualizable with dual `D(Y)` (§4.6), so the two level-one conditions agree (§4.2, second bullet) | (d) as stated: 0-suave there ⇔ 0-suave and 1-étale here | none |
| §6.2 Check 1 | `ℤ → ℤ[T]` | AS: right adjoint of restriction is `∏_ℕ`, not colimit-preserving; here: `−⊗ℤ[T]` does not preserve products | both sides: not 0-suave | none |
| §6.3 | `ℤ → ℤ/p`; `ℤ → ℤ[1/p] × ℤ_p`; `Fun(Δ[1], D(k))` | not descendable; fracture square; `(B/A)_0 = k` | agrees | none |
| addition, coalgebras | cartesian `Spaces` | opposite is cocartesian, `CAlg(Spacesᵒᵖ) ≃ Spacesᵒᵖ` | agrees | N03 |
| addition, oplax left adjoint | diagonal of `D∞(k)` | L = ⊕; `L(1) = k ⊕ k`, counit the fold, `e_i ↦ e_i ⊗ e_i` | agrees | none |
| addition, internal duals | `X = Y = ⊕_ℕ k` | `(∏k) ⊗ (∏k) → ∏_{ℕ×ℕ} k` injective, image the finite-rank matrices | lax, not strong | none |

## Supplier citations

Checked at: PresentableNCategories at the head of its open pull request;
EnhancedDerivedSheaves, GeneralizedCohomology, AnalyticStacks,
RationalAnalyticPrismatization, ChromaticHomotopyTheory on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | PresentableNCategories §§0.2, 3.4, 5.1, 5.2, 7.1, 7.2, 7.4, 3.5 | yes | yes | `Mod_B(Mod_A(C)) ≃ Mod_B(C)` in §3.4; `h₂^κ` for objects of `nPr`, n ≥ 2 |
| Conventions | EnhancedDerivedSheaves §E1.3, §E5:abstract.2, §E5:abstract.4, §E5:abstract.6 | yes (.6 is the addition) | yes | *enhancedDerived*, *derivedTensor_symmetricMonoidal* found |
| §0.1 | PresentableNCategories §§5.2–5.3, §1.4 (Check) | yes | yes | colimit, limit and sequence descriptions, insertions fully faithful and left adjoint to projections, every regular κ |
| §0.1 | RationalAnalyticPrismatization §0.1 | yes | yes | its κ is a fixed arbitrary uncountable regular cardinal |
| §0.2 | GeneralizedCohomology §2.11 | yes | yes | relative right adjoint of a monoidal functor preserves inert edges (lax) |
| §0.2 | EnhancedDerivedSheaves §E5:abstract.2; PresentableNCategories §§3.4, 5.1; RationalAnalyticPrismatization §0.1 | yes | yes | |
| §0.3 | RationalAnalyticPrismatization §0.1; PresentableNCategories §§1.4, 3.3, 3.4, 4.1, 5.3, 6.3 | yes | yes | Proposition 6.2 stated there |
| §0.4 | PresentableNCategories §3.3, §5.5 (Check) | yes | yes | §3.3: κ-compact algebra ⇔ κ-compact underlying object, uncountable κ; the Check of §5.5 is for κ = ℵ₁, used here as an illustration for general κ |
| §1.1 | PresentableNCategories §§0.2, 3.4, 5.1, 5.3; RationalAnalyticPrismatization §0.1 | yes | yes | |
| §1.2 | PresentableNCategories §§1.3, 3.3, 5.3; EnhancedDerivedSheaves §E5:presentability.2 (*presentable_limit*); RationalAnalyticPrismatization §0.1 | yes | yes | |
| §1.3 | PresentableNCategories §1.3 | yes | yes | κ-small limits created in `PrL` for uncountable κ |
| §1.4 | PresentableNCategories §§1.3, 1.4, 1.5, 2.2, 3.4, 5.1, 7.1–7.2, 7.4 | yes | yes | `Fun(S^op, Ani) ⊗ D ≃ Fun(S^op, D)` is a Check of §2.2 |
| §1.5 | PresentableNCategories §§5.2, 6.2, 6.3 | yes | yes | |
| §1.6 | PresentableNCategories §§3.4, 5.1, 7.1–7.2; RationalAnalyticPrismatization §0.1 | yes | yes | |
| §1.7 | PresentableNCategories §§1.3–1.4, 3.5, 7.1–7.4, §4.1 (Check) | yes | yes | |
| §§2.1–2.2 | RationalAnalyticPrismatization §0.2; PresentableNCategories §5.2 (Check) | yes | yes | laws include retracts and limits of Gestalten over a base |
| §§3.1–3.4, 3.7 | RationalAnalyticPrismatization §0.3; PresentableNCategories §§7.1–7.2, 7.4, 2.1, 3.3 | yes | yes | |
| §3.2 | RationalAnalyticPrismatization §0.3 | yes | yes | Gest Proposition 6.10 is stated there with its proof route, for uncountable κ, which is the generality of §3.2 |
| §3.6 | PresentableNCategories §§3.2, 3.4, 6.4, 7.1, 7.4; EnhancedDerivedSheaves §E5:presentability.4, §E5:abstract.2 | yes | yes | *IsRigid*, *IsDualizablePresentable* found |
| §4.1 | PresentableNCategories §§3.5, 5.1, 6.1, 7.1–7.2 | yes | yes | |
| §§4.2–4.5 | RationalAnalyticPrismatization §0.4; EnhancedDerivedSheaves §E5:abstract.2, §E5:abstract.6; PresentableNCategories §§1.5, 3.5, 6.1, 7.1–7.4 | yes (.6 is the addition) | yes | |
| §4.3 | RationalAnalyticPrismatization §0.4 | yes | yes | the n-suave definition and stability under base change and composition (Gest Proposition 6.18) are there, for uncountable κ as in §4.3 |
| §4.3 | EnhancedDerivedSheaves §E5:abstract.6 | yes (the addition) | yes | *commutativeCoalgebras* and *oplaxLeftAdjoint* are named in the added unit, with left adjoints carrying commutative coalgebras to commutative coalgebras |
| §4.4 | RationalAnalyticPrismatization §0.4 | yes | yes | n-étale maps, their stability, left cancellation and the relation with n-proper maps (Gest Proposition 6.20) are among its laws |
| §4.6 | PresentableNCategories §6.1; EnhancedDerivedSheaves §§E5:abstract.2, E5:presentability.2; GeneralizedCohomology §2.11 | yes | yes | |
| §4.7 | RationalAnalyticPrismatization §0.4; PresentableNCategories §8.2 | yes | yes | criterion for objects of `nPr`, n ≥ 3 |
| §§5.3–5.5 | PresentableNCategories §§1.5, 3.1 (Check), 6.3 (Check), 7.4, Layer 0 (Examples); EnhancedDerivedSheaves §§E1.3, E5:abstract.4 | yes | yes | |
| §5.4 | PresentableNCategories §§1.5, 6.3 | yes | yes | §1.5: `Pr^L_κ` is κ-semiadditive and finite products and coproducts agree for every κ; §6.3 (Checks): `Mod_{1 × 1}(V) = V × V` for semiadditive V, two factors only, as §5.4 says |
| §§6.1–6.2 | AnalyticStacks §7.3; PresentableNCategories §§3.4, 4.1 | yes | yes | the six classes and the three Checks used are there |
| §6.3 | EnhancedDerivedSheaves §E5:descent (*IsDescendable*, *moduleDescent*, Examples); AnalyticStacks §0.12 (Check) | yes | yes | permanence under composition, intermediate algebras and exact monoidal functors |
| Scope | ChromaticHomotopyTheory §4.2; AnalyticStacks §§0.8–0.10, 0.12, 1.2, 1.5 | on main | compared only | not opened section by section (Not verifiable) |
| addition E5:abstract.6 | EnhancedDerivedSheaves E5:abstract.1–.3, E0.5, E0.7 | yes | yes | relative adjunctions and general straightening are the supplied ones named in E5:abstract.3 and E0.7 |

Dependency check, as run:

    depcheck: 37 roadmaps, 166 edges, 0 problem(s)

No UPWARD or CYCLE line. PresentableNCategories is the last supplier and is immediately before this
roadmap in the merge order; GeneralizedCohomology and EnhancedDerivedSheaves are on main.

Ownership. On main, RationalAnalyticPrismatization §§0.1–0.4 own Stefanich rings and the five
classes for its uncountable κ; this README cites those sections for every theorem they state and
keeps the definitions only as the every-regular-κ variants, saying so in each section and in the
Scope table. I checked that each "every regular κ" claim is true at κ = ℵ₀ (rows §0.3, §1.2 above)
and that nothing proved in RationalAnalyticPrismatization is re-proved here. The three sections
that belong with PresentableNCategories (§§1.4, 1.7, 4.1) are not stated at its head (searched for
local systems, Lemma 6.11, Lemma 7.6, internal dual pseudofunctor). A search of the roadmaps on
main for commutative coalgebras of a symmetric monoidal ∞-category, the opposite symmetric monoidal
structure and oplax left adjoints found no section that states them. Ownership was checked against
the 39 open roadmap pull requests whose heads were available to this pass, and no further.

## Verified sound

- Declarations read: 0 (none exist); module docstring read in full; no `set_option`, no `lemma`, no
  sorry'd data, namespace `TauCetiRoadmap.StefanichRings`.
- Targets read: 36 sections and the 3 units of the addition; 43 rows of computed instances above.
- Locators verified against the texts: Gest 46 (Definitions 1.26, 3.13, 6.1 with footnotes 17–18,
  6.5, 6.9, 6.12, 6.16, 6.19; Remarks 3.14, 4.9, 5.6; Theorem 3.4, Example 3.5; Corollary 4.6;
  Propositions 6.2, 6.4, 6.6, 6.10, 6.13, 6.14, 6.18, 6.20, 6.21, 7.5, 7.9, 8.1; Lemmas 6.3, 6.11,
  6.15, 6.22, 7.6; Warnings 6.7, 6.8; §§6.2, 7.4, 8.1–8.6, 8.8; the paragraph after Theorem 7.1;
  Corollaries 8.14–8.16), with every printed page the README gives; HA 6; RC26a 3 (§2.5.1,
  Definition 2.5.1, Remark 2.5.2, p. 19); Mat16 1; Gai15 1 with its page, 4 through the contents
  list; Ste23 6 statements located.
- Checks tested: 32 blocks, every item recomputed (table above); one witness outside its
  hypothesis (C01); none false, none vacuous.
- Sibling citations checked: 27 rows above, all found and all stating what is used.
- Library names opened at the pins: `SSet.Quasicategory`, `Cardinal.IsRegular`
  (`Mathlib/SetTheory/Cardinal/Regular.lean`), `CategoryTheory.Bicategory.Adjunction`,
  `CategoryTheory.Pseudofunctor.mapAdjunction`
  (`Mathlib/CategoryTheory/Bicategory/Adjunction/Basic.lean`), the 1-cell opposite
  (`Mathlib/CategoryTheory/Bicategory/Opposites.lean`: 1-cells reversed, 2-cells kept, as §4.1
  says), `SSet.opFunctor`, `SSet.spaces`, `SSet.catInfty`, `SSet.SymmetricMonoidal`,
  `SSet.SymmetricMonoidalFunctor`, `TauCeti.Biequivalence`.
- The addition: placed after the layer's last unit `E5:abstract.5` with the next free id, a `###`
  heading like the last unit, bold-labelled units with Checks like its neighbours, one *Needs:*
  line citing existing sections, no record line, no gap wording, HA locators all given by the
  README's contracts; its statements were recomputed (last three rows of the table).
  `additions.json` has a record for each of the four planned slugs, three as sections of this
  roadmap (§§1.4, 1.7, 4.1, each with its sentence on where it belongs) and one addition.
- Policy: no pull-request number, no machine path, no source line number, no process narrative in
  the README, the Lean file or the addition; every target has a locator or is stated as proved
  here from named sections.

## Not verifiable

- That the Scope paragraphs describe AnalyticStacks §§0.8–0.10, 1.2, 1.5 and
  ChromaticHomotopyTheory §4.2 accurately: compared-only items, the sections exist, their text was
  not read in full.
- The Ste23 and Gai15 theorem statements beyond their first lines and the contents list:
  compare-only citations, located but not read in full.
- That Adv. Math. and Contemp. Math. numberings of Mat16 and Gai15 agree with the arXiv versions
  cited: the README cites the arXiv numbering and says so.
- The elaboration of `Suggested.lean`: not run; the file has a header, a docstring and an empty
  namespace.

## Questions for the author

- §6.2 (d) adds 1-étaleness to 0-suaveness when translating AnalyticStacks' 0-suave. Is there a
  κ-presented map of `1Aff_V` that is 0-suave in the sense of §4.2 and not 1-étale? If none exists
  the two notions coincide and (d) could say so; I found neither a proof nor an example, and (d) as
  stated is correct either way.

Source independence: 8 passages compared with 3 sources (Gest: the paragraph after Definition 6.1 against §0.2, §6.2 against §0.5, p. 51 against §2.1, the discussion after Definition 6.16 against §4.2, §8.5 against §5.5, Proposition 6.14 against §3.6; HA Remark 2.4.2.7 against the addition; RC26a Definition 2.5.1 against §6.2), none shared beyond formulas and hypothesis lists; largest share Gest, 67 of 80 locators; contents compared with Gest Lectures VI–VIII: independent (Layer 0 draws on the opening of Lecture VI and §6.2, Layer 1 on Lemma 6.3, §6.1, Lemmas 6.11 and 7.6 and Lecture III, Layer 5 on Lecture VIII, Layer 6 on other sources; Layers 2, 3, 4 follow the order affine, prim and proper, suave and étale of §§6.3–6.6, which §3.2 (i), §3.5 and §4.7 force, and each adds material from elsewhere: §7.4, §7.2, the rigidity comparison, §4.1).

Research link: The targets are results of Scholze's 2026 lecture notes on joint work with Stefanich (Gest Lectures VI–VIII); the two-level classes are those Rodríguez Camargo (2025) uses for Cartier duality (RC26a §2.5); 1-affineness compares with Gaitsgory (2015) and Stefanich (2023). Rests on the README's sources, read at their locators.

## Source issues

- **Misprint** in Gest at Proposition 6.10 (ii), p. 52: the source says filtered colimits of n-prim algebras commute with the functor to `CAlg(A_m)` for m ≥ n; it should be the functors `B ↦ (B/A)_m ∈ CAlg(A_{m+1})` for m ≥ n, as its proof forms them; affects a stated result.
- **Gap** in Gest at Proposition 8.1 (2), p. 67: the source says the map to the (n + 1)-affine truncation is surjective by Corollary 8.14; it should assume f eventually suave, which that corollary requires and the proposition does not state; affects the proof.
- **Gap** in Gest at Remark 5.6, p. 46: the source says it will later be seen that the infinite-dimensional affine space is n-affine for no n; it should give or cite the argument, which does not appear later in the notes; affects a stated result.
- **Gap** in RC26a at Remark 2.5.2 (2), p. 19: the source says its 0-suave condition is identical to that of Gest Definition 6.16; it should address that its own definition also requires 1-étaleness, which Gest's does not ask; affects nothing.

## For the human reviewers

- Scope: the main source (Gest, 67 of 80 locators) is unpublished lecture notes of February 2026 on an author's page, with no arXiv or refereed version; RationalAnalyticPrismatization on main already rests on the same notes.
- Licence: Gest and HA are read from their authors' pages (`sources.toml`, class `author-page`); neither file states a licence. No passage is reproduced in the package.
- Scope: `Suggested.lean` states no theorem, since no headline is statable at the pins; the acceptance test of this roadmap is therefore empty until the suppliers' carriers exist.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "80805441ccf600dc096eae6afa60fe95e6e0c31d", "job": "RT-StefanichRings~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->

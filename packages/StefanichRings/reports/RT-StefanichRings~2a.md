<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31747#issuecomment-7645438837 -->
Red team round 2 pass a (claude) of 57b2477

Verdict: accepted

**Source independence:** 19 passages compared with 4 sources (Gest 14: the paragraph after Definition 6.1 against the Conventions and §0.2, Proposition 6.2 against §0.3, Lemma 6.3 against §1.5, §6.2 against §0.5, Definition 6.5 and p. 51 against §2.1, Definition 6.9 against §3.1, Lemma 6.11 and Lemma 7.6 against §1.7, Lemma 6.15 against §3.5, Definition 6.16 and its discussion against §4.2, Lemma 6.22 against §4.6, Proposition 7.5 against §4.5, §§8.2–8.5 against §§2.1, 5.4, 5.5, Proposition 8.1 against §5.2; HA 3 against the addition; RC26a Definition 2.5.1 against §6.2; Gai15 Definition 1.3.7 against §5.1), none shared beyond formulas and forced hypothesis lists; largest share Gest, 68 of 81 locators; contents compared with Gest Lectures VI–VIII: independent (Layer 1 gathers Lemma 6.3, §6.1, Lemmas 6.11 and 7.6 and Lecture III; Layer 4 merges §§6.5, 6.6 and 7.2 with its own §4.1; Layer 5 takes part of Lecture VIII; Layer 6 rests on other sources; the order affine, prim and proper, suave and étale of Layers 2–4 is forced by the *Needs:* lines of §§3.2, 3.5 and 4.7).

**Research link:** The targets are results of Scholze's 2026 lecture notes on joint work with Stefanich (Gest Lectures VI–VIII); Rodríguez Camargo (2025) uses the two-level classes for Cartier duality (RC26a §2.5), and 1-affineness refines Gaitsgory (2015) and Stefanich (2023). Rests on the README's sources, read at their locators.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Two small corrections and three format notes, none blocking. Both findings
of round 1 are repaired at this head and no repair introduced an error. Read line by line: the
whole README (1278 lines), the whole `Suggested.lean` (54 lines), the supplier addition
`packages/StefanichRings/additions/opposite-monoidal-structures-and-oplax-adjoints.md` (30 lines),
`additions.json` and `sources.toml`. No Lean was elaborated: the file declares nothing.

## Round 1: finding by finding

| round-1 remark | state at this head | witness (repaired passage) |
| --- | --- | --- |
| pass b, F01 (P2): statements under "Every regular κ" resting on results for uncountable κ | repaired | §0.5, line 229: "For κ uncountable, the comparison maps are equivalences for m ≥ n when B is n-affine or n-prim"; line 230: "For κ uncountable and n-suave B"; §2.1, lines 470–471: "for κ uncountable and an n-affine Y over X, `Y = Gest_X((O(Y)/O(X))_n)`"; §4.1, line 690: "*Every regular κ.* Let n ≥ 2"; §5.1, line 885; §4.2, line 753 |
| pass b, F02 (P2): false uniqueness of the opposite structure in the addition | repaired | addition, first unit: "the symmetric monoidal structure of C determines one on `Cᵒᵖ`, the opposite structure, well defined up to contractible choice". Recomputed on ℤ/2-graded vector spaces with the plain and the Koszul symmetry: each gets its own opposite, nothing is claimed about structures with a given tensor product on objects. HA Remark 2.4.2.7 (HA line 11135–11137) says exactly this |
| pass a, C01: the ℵ₀ Check of §1.4 used an anima that is not ℵ₀-small | repaired | §1.4, lines 366–371, now `L = S¹`. Recomputed below (table, §1.4 Check 4): the statement at κ = ℵ₀ now tests a finite anima and fails as claimed |
| pass a, C02: Layer 0 cited §1.1 | repaired | §0.2, lines 150–151, cites PresentableNCategories §5.1 for the structure map; §0.3, lines 190–191, cites PresentableNCategories §5.3 (Checks) for the initial ring; neither *Needs:* line lists §1.1; Layer 1's Dependencies (lines 449–450) record the use of the five definitions by §1.6 |
| pass a, C03 and pass b, C02: HA Remark 5.2.2.19 cited for commutative coalgebras | repaired | addition, first unit, and README line 1229: "the commutative analogue of the associative coalgebras `Alg(Cᵒᵖ)ᵒᵖ` of HA Remark 5.2.2.19, p. 828" (HA line 31412 has the associative definition) |
| pass a, C04 and pass b, C01: two adders of `E5:abstract.6` | settled as not actionable; the reason holds | see N01 |
| pass b, C03: "dualizable" undefined in the supplier's layer | repaired | addition, third unit: "that is, has a dual with evaluation and coevaluation maps satisfying the triangle identities in the homotopy category of C" |
| pass a, N03 and pass b, C04: "commutative monoids, which are not all anima" | repaired | addition, first Checks: "the forgetful functor to `Spaces` is not an equivalence: the empty anima carries no commutative monoid structure, and a two-point set carries several" |
| pass b, C05: "n-affine truncation" attributed to Gest §7.4 | repaired | §2.1, lines 463–464: "(Gest §7.4, p. 65, for the notation; the term is that of the proof of Proposition 8.1, p. 67, and of Corollary 8.14, p. 74)"; Gest line 2571 and Gest line 2843 use the term |
| pass a, N01 and pass b, N03: forward pointers in Checks | repaired (applied differently) | ", below" stands at each forward pointer (lines 140, 230, 232, 277, 409, 549, 755, 775–776, 784, 786); the third and fourth Checks of §2.1 now rest on PresentableNCategories §5.3 |
| pass a, N02: `Bicategory.Opposite.bicategory` without `CategoryTheory.` | the repair's dispute is right | `Mathlib/CategoryTheory/Bicategory/Opposites.lean` opens `namespace Bicategory.Opposite` at the root, and the instance is `bicategory`; the README's name is the declaration's name |
| pass a, N04 and pass b, N02: locators | repaired | Layer 4 Examples, line 865: "Gest §§8.1–8.3, 8.6"; Layer 0 Dependencies, line 254, list PresentableNCategories §5.5 (Checks) |
| pass b, N01: "the notes' numbered results" | repaired | line 100: "The roadmap states definitions and theorems, each with its locator." |
| pass b, N04: the single import | left as is; no remark | |

## C01 — Gest §8.6 is cited for "the affine line is not 0-suave", which the notes do not say there

A reader who opens the locator to see why `G_a` fails to be 0-suave finds only that it is 0-affine,
hence 0-proper and 1-étale (Gest line 2591–2593). The failure of 0-suaveness is the README's own
computation, which is correct: `(∏_ℕ k) ⊗_k k[x] → ∏_ℕ k[x]` misses `(x^i)_i`, so `f^*_0` preserves
no infinite products and has no left adjoint. The locator stands after that computation in the
second Check of §4.2 (line 751) and covers "not 0-suave" in the Examples of Layer 4 (lines 864–865).
Put the locator after the name `G_a` where it is introduced (or cite RationalAnalyticPrismatization
§0.4, Checks, which states the same failure), so that it supports what it stands next to.

## C02 — The Examples of Layer 5 do not say over which base `B^{n+1}(ℤ/2)` is 0-proper and not n-affine

The sentence (lines 992–993) opens "Over `Gest(D(k))`", names `Gest(D(ℚ))` for ℕ only, and ends
"`B^{n+1}(ℤ/2)` is 0-proper and not n-affine" with no base. Read with the opening base it is false
for a field k of characteristic 2: `Fun(B(ℤ/2), D(k)) = D(k[ε]/ε²)`, the right adjoint of pullback
is `RHom_{k[ε]/ε²}(k, −)`, and k is not perfect over `k[ε]/ε²`, so it does not commute with
countable sums and `B(ℤ/2)` is not 0-prim. §5.5 has the hypothesis (the order of G invertible in
R). Add "over `Gest(D(ℚ))`" to the last clause, as the Examples of Layer 1 (line 443) already do.

## N01 — Two adders of `EnhancedDerivedSheaves §E5:abstract.6`

The open revision of EnhancedDerivedSheaves adds a section with the same id (bar and cobar
resolutions of an adjunction, a different subject; I searched that head for commutative coalgebras
and the opposite symmetric monoidal structure and found neither). The second to merge renumbers
its addition and its citations. On main the layer ends at `E5:abstract.5`.

## N02 — The addition could say that its lax functor on opposites is an oplax symmetric monoidal functor

HabiroCohomologyFoundations (on main, §5.11 and its supplier contracts) asks the same layer of
EnhancedDerivedSheaves for oplax symmetric monoidal functors through dual fibrations, with unit
comparison `F(1) → 1`. The addition's second unit has the same notion and the same direction
(`L(1) → 1`) but never uses the word for the functor L itself outside its label. One clause, "that
is, L is oplax symmetric monoidal", would let a reader of the supplier see that the two are one
notion.

## N03 — "kept variant" in the Scope table

The relation "kept variant: every regular κ" (line 1092 and six rows of the Scope table, lines 1126–1132) reads as a record of a
decision. Would "stated here for every regular κ; agrees with that section for uncountable κ" do?

## Suggested.lean declarations

| declaration | section, variables, instances | README target | result |
| --- | --- | --- | --- |
| (none) | `namespace TauCetiRoadmap.StefanichRings` is empty; one import, one module docstring | — | nothing to compare; no `#check` comparison applies |

Headline theorems (README lines 19–30) and their statability at the pins:

| headline | sections | statable? | checked at the pins |
| --- | --- | --- | --- |
| lowering the level of affineness | §§3.5, 5.2 | no | Tau Ceti's quasicategory files stop at cardinal-filtered colimits and local smallness, whose docstrings name κ-compact objects and presentable quasicategories as what is still to be defined; no commutative algebra or module objects of `SSet.SymmetricMonoidal` |
| limits of suave algebras | §4.5 | no | the same, and no coalgebras |
| Gestalten of anima, `B^{n+1}(G)` | §§5.3–5.5 | no | the same, and no `D(R)` as an algebra of `Pr^L_κ` |
| two-level classes | §6.2 | no | the same, and no `Pr_V`, `1Aff_V` |

The module docstring names the four and what each lacks. No statable headline is absent, nothing is
stated through a stand-in, nothing is padding.

## The adversarial pass: targets, instances and computed values

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, indexing | `k → k[x]` over `D(k)` | `f^*_0 = − ⊗ k[x] : A_1 → B_1`; `(Y/X)_0 = f_{0,*}(1) = k[x] ∈ CAlg(A_1)`; `(Y/X)_1 = D(k[x])` | agrees | none |
| §0.1 | initial, terminal ring | `(∗, Ani, 1Pr, …)`; `(∗, 0, 0, …)`, `End_0(1) = 0` | as PresentableNCategories §5.3 | none |
| §0.2 transitivity | `A → B → C` | `(C/A)_n = (gf)_{n,*}(1) = f_{n,*}(g_{n,*}1) = f_{n,*}((C/B)_n)` | agrees | none |
| §0.3 transitions | n = 1, A = Gest(D(k)) | `CAlg(Mod_{D(k)}(1Pr)) → CAlg(D(k))`, `R ↦` internal `End_R(1)`; left adjoint `S ↦ Mod_S(D(k))` | agrees with Gest line 1764–1772 | none |
| §0.3 Check 2 | `C = Fun(Δ[1], D(R))` | unit = constant functor, right adjoint = value at 0, `(B/A)_0 = R`; `B_1 = C` | embedding not essentially surjective | none |
| §0.4 | `k[x]`; `k[x_i]`, `\|I\| ≥ κ`; the same at κ = ℵ₀, I = ℕ | `⊕_ℕ k` countable colimit of compacts; dimension `\|I\|`; at ℵ₀: a compact `L(S)` would make S a retract of some `S_i = GL(S_i)` finitely generated | Check 2 holds at every κ | none |
| §0.5 Check | `k[x] ⊗_k k[y]`, level 0 | pushout of monoids = pairs `(p, q)` modulo scalars, all pairs with a zero identified; image `p(x)q(y)`; `x + y` irreducible | not levelwise | none |
| §1.1 Check | C = `1Pr` | `End = Map_{1Pr}(Ani, Ani) = (Ani^κ)^≃ ≠ Ani` | agrees | none |
| §1.2 | empty limit; `lim_j D(k[t]/t^j)` | terminal ring; `(B/A)_0 = k[[t]]`; `k((t)) ⊗ k[t]/t^j = 0` | first term is not `D(k[[t]])` through the comparison | none |
| §1.3 | K = `B(ℤ/2)` over `D(ℚ)` | `Fun = D(ℚ[ℤ/2]) = D(ℚ)²`; `(K_X/X)_0 = ℚ^{hℤ/2} = ℚ` | agrees | none |
| §1.4 statement | L two points, M = ∗, N = `1Pr`; N = Ani | counit = fold, unit = diagonal, fold ⊣ diagonal, both κ-good; in Ani `∗ ⊔ ∗ ≠ ∗ × ∗` | agrees; N ∈ `2Pr` needed | none |
| §1.4 Check 4 (new in round 1) | κ = ℵ₀, L = `S¹` | colimit `Fun(S¹, Ani)`; limit `Ind(Fun(S¹, Ani^ω))`; objects of `Fun(S¹, Ani^ω)` are compact in `Fun(S¹, Ani)` (fixed points for ℤ are a finite limit), so the comparison is fully faithful; ℤ with translation is compact, and a factorisation `ℤ → X_i → ℤ` through a nonempty X_i with `π_0` finite is impossible (`f(x) = f(σ^m x) = f(x) + m`) | not essentially surjective | none |
| §1.5 | n = 0 | `F : Mod_{A_0}(Ani) → A_1`, `G(1) = A_0` the unit; for dualizable Y, `GFY = Y ⊗ G(1) = Y` | holds at n = 0 too | none |
| §1.6 second bullet | (n + 1)-prim against n-prim of σf | conditions at `m ≥ n + 2` on `1 → (B/A)_m` in `A_{m+1}` against `m′ ≥ n + 1` on `1 → (σB/σA)_{m′} = (B/A)_{m′+1}` in `A_{m′+2}` | the same conditions | none |
| §1.7 (a)–(c) | (c): two copies of Ani; (a): `D(k[x_1, …, x_i])` | `FF^R(a) = a ⊔ a`; `F^RF = − ⊗ k[x_1, x_2, …]`; hypotheses (filtered with initial object in (a), any κ-small I in (b), (c)) | as Gest line 2035–2042, 2379–2397 | none |
| §2.1 Check 2, every κ | `S` over `D(R)`, κ = ℵ₀ | `Map(Gest(D(S)), B) = Map_{CAlg(1Pr)_{D(R)/}}(D(S), B_1) = Map_{CAlg(D(R))}(S, (B/A)_0)` | 0-affine with algebra S at every κ | none |
| §2.1 Checks 3–4 | Sp; ∅; base change to `Ani_∗` | `Mod_M(Ani)`: `∅ ≠ ∗`; `(∅/𝟙)_0 = ∗` the unit, truncation 𝟙; `Mod_∗(Ani_∗) = 0`, `∗ ≠ S⁰` | agrees with Gest line 2525–2527 | none |
| §2.2 Check 2 | formal completion | `Mod_{k[[t]]}(D(k)) → lim_j D(k[t]/t^j)` kills `k((t))` | (i) fails | none |
| §3.1 Check | κ = ℵ₀, `k → k[x]` | restriction sends `k[x]` to `⊕_ℕ k` | not ℵ₀-good | none |
| §3.2 Check 2 | `lim_j ⊕_ℕ k[t]/t^j` | surjective tower, no `lim¹`; contains `(t^i)_i ∉ ⊕_ℕ k[[t]]` | right adjoint does not preserve sums | none |
| §3.3 | k = 0, 1, 2 | `Y^{∅/X} = X`; `Y ×_X Y`; `Y ×_{Y ×_X Y} Y = Y^{S¹/X}` | agrees | none |
| §3.5 | direction; redundancy; `X → B(G)_X` over `D(R)` | `f ∘ g = id_B` is `Y → X′ → Y`; (n + 1)-affineness of f follows from that of g by §2.2 (iii); `pt → BG` has fibre G, 0-prim, 1-affine, and `Mod_{Fun(G, R)}(Fun(BG, D(R))) = D(R)` | lemma consistent with the examples | none |
| §3.6 Check 2 | `Fun(Δ[1], D(k))`; the object `h_1 = (0 → k)` | `δ_*F(a, b) = F(max(a, b))`; lax map at (0, 1) for G corepresented by (1, 1): `0 → k`; independently, `h_1` is compact with `[h_1, 1] = 1` and `Nat(1, h_1) = 0`, so not dualizable | (i) holds, (ii) fails | none |
| §3.7 Check 1 | the same algebra | level 1 of Δf is §3.6 (ii) | f is 0-prim, Δf is not | none |
| §4.1 | `F = fold ⊣ G = Δ` on Ani, Ani² | in the 1-cell opposite `G^op : X → Y`, `F^op : Y → X`, unit `id_X → F^op ∘ G^op`, so `G^op ⊣ F^op`; `Δ^∨(a, b) = a ⊔ b`; rule gives fold ⊣ Δ; `Map(L(∗), (∗, ∗)) = ∗ ≠ ∗ ⊔ ∗` | direction correct; `F^*` is a κ-compact 1-cell since the evaluation is a morphism of M | none |
| §4.2 definition | n = 0 against RC26a Definition 2.5.1 (3) | counit condition at m = 1 on `(B/A)^!_1 = f_{1♯}(1) ∈ A_2`; RC26a's `f_! : f_{1,♯}D(Y) → D(X)` in `Pr_X` | the same object and level | none |
| §4.2 Check 3 | `k → k × k` | left adjoint of the diagonal is ⊕; `(B/A)^!_0 = k ⊕ k`, dual `k × k`; `(B/A)^!_1 ≅ (B/A)_1` by §4.7 at `m ≥ 1` | 0-suave | none |
| §4.3 Check | `ℕ_X` over `D(ℚ)`, base change to `D(ℚ[x])` | `(∏_ℕ ℚ) ⊗ ℚ[x]` = bounded degree, misses `(x^i)_i`; `ℕ_X` is not 0-prim (`∏_ℕ` does not commute with sums), so §3.2 (iii) is not contradicted | not an equivalence at m = n | none |
| §4.5 Checks | empty limit; `A × A`; over 𝟙 | `1 → 0` has left adjoint `0 → 1`; `(A × A/A)^!_m = 1 ⊔ 1`; over 𝟙 at m = 1: fold ⊣ Δ in `1Pr` | agrees | none |
| §4.6 | `k → k × k`; `k → k[x]` | `Map(f_♯N ⊗ X, Y) = Map(X, f_*(N^∨) ⊗ Y)`; restriction sends `k[x]` to `⊕_ℕ k` | both adjoints needed | none |
| §4.7 Check | `G_a`, m = 0, 1 | m = 0: no left adjoint; m = 1: two-sided | range sharp | none |
| §5.2 | Δf as a section | `Y → Y ×_X Y → Y`, projection a base change of f | §3.5 applies | none |
| §5.3 (a) | x = 1 in §1.4 | unit `1 → φ_*(1)` has left adjoint the counit `φ_!(1) → 1`, which therefore has a right adjoint | both conditions of 0-suave at `m ≥ 1` | none |
| §5.3 (b), (d) | L = L′ two points over 𝟙; two points over 𝟙 | level 1: `Ani⁴ = Ani² ⊗ Ani²`; product `Ani² → Ani` does not preserve colimits | (b) holds on the instance; not 0-prim | none |
| §5.4 | finite I over `D(k)`; ℕ over `D(ℚ)`; two points over 𝟙 | `Mod_{⊕_I 1}(C) = ∏_I C` by monadicity when ⊕ = ∏; `(∏ℚ)/(⊕ℚ) ↦ 0`; `∗ × ∗ = ∗` | agrees with Gest line 2528–2544 | none |
| §5.5 (a) | `K = B^{n+1}G`, diagonals k = 0, …, n + 3 | fibres `B^{n+1−k}G` for `k ≤ n + 1`; `π_0 Map(S^{n+1}, K) = G`, fibres empty or a point at k = n + 2; then points | each 0-prim by §5.3 (d) | none |
| §5.5 (b), (c) | n = 0; n = 1; N = max(n, 1); R = 0; G = 0; R = 𝔽₂, G = ℤ/2 | `R[G] = R × R′`, `R′ ≠ 0` of rank `\|G\| − 1`; `B²G` 1-affine would make `BG` 0-affine; hypotheses needed: zero ring, point, and in characteristic 2 `B(ℤ/2)` is not 0-prim | agrees | C02 |
| §6.1 | X the unit | `Gest_{Gest(V)}(V) = Gest(V)`; `O_2 = Mod_{D(X)}(Pr_V)` | agrees | none |
| §6.2 (b)–(d) | definitions of AnalyticStacks §7.3 | 1-suave there = level 2 left adjoint, rest from 2-étale and dualizable `(B/A)^!_2`; 0-suave there = 1-étale + counit at level 1; 0-étale there ⇔ all diagonals 0-suave and 1-étale ⇔ 0-étale here | as stated | none |
| §6.2 Check 1 | `ℤ → ℤ[T]` | here: no left adjoint of `− ⊗ ℤ[T]`; there: `∏_ℕ` does not preserve colimits | both: not 0-suave | none |
| §6.3 | `ℤ → ℤ/p`; fracture square; `Fun(Δ[1], D(k))`; (b) for `A → B → C` | `1 → (B/A)_0 → (C/A)_0 = f_{0,*}((C/B)_0)`; `(B/A)_0 = k` | agrees | none |
| addition, unit 1 | cartesian `Spaces`; graded vector spaces | opposite cocartesian; two symmetries, two opposites | agrees | none |
| addition, unit 2 | diagonal of `D∞(k)` | L = ⊕, `L(1) = k ⊕ k`, counit the fold | agrees with HA line 49482–49491 | none |
| addition, unit 3 | X dualizable; `X = Y = ⊕_ℕ k` | `[X ⊗ Y, 1] = X^∨ ⊗ [Y, 1]`; image = finite-rank matrices | lax, strong on dualizables, as HA line 32587–32592 | none |

## Supplier citations

Checked at: PresentableNCategories at the head of its open pull request;
RationalAnalyticPrismatization, AnalyticStacks, EnhancedDerivedSheaves, GeneralizedCohomology and
ChromaticHomotopyTheory on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | PresentableNCategories §§0.2, 3.4, 3.5, 5.1, 5.2, 7.1, 7.2, 7.4 | yes | yes | `Mod_B(Mod_A(C)) ≃ Mod_B(C)`; `h₂^κ` independent of the level (§7.2) |
| Conventions | EnhancedDerivedSheaves §E1.3, §E5:abstract.2, §E5:abstract.4, §E5:abstract.6 | yes (.6 is the addition) | yes | |
| §0.1 | PresentableNCategories §§5.2–5.3, §1.4 (Check); RationalAnalyticPrismatization §0.1 | yes | yes | §5.3 states the colimit, the limit, the sequences and the fully faithful insertions for every regular κ |
| §0.2 | GeneralizedCohomology §2.11; EnhancedDerivedSheaves §E5:abstract.2; PresentableNCategories §§3.4, 5.1; RationalAnalyticPrismatization §0.1 | yes | yes | §5.1, first bullet: `CAlg((n+1)Pr) ≃ CAlg(1Pr)_{nPr/}` |
| §0.3 | RationalAnalyticPrismatization §0.1; PresentableNCategories §§1.4, 3.3, 3.4, 4.1, 5.3, 6.3 | yes | yes | Gest Proposition 6.2 is stated in §0.1 for its uncountable κ |
| §0.4 | PresentableNCategories §3.3, §5.5 (Check) | yes | yes | |
| §1.1 | PresentableNCategories §§0.2, 3.4, 5.1, 5.3; RationalAnalyticPrismatization §0.1 | yes | yes | |
| §1.2 | PresentableNCategories §§1.3, 3.3, 5.3; EnhancedDerivedSheaves §E5:presentability.2; RationalAnalyticPrismatization §0.1 | yes | yes | |
| §1.3 | PresentableNCategories §1.3 | yes | yes | κ-small limits created in *PrL* for uncountable κ |
| §1.4 | PresentableNCategories §§1.3, 1.4, 1.5, 2.2, 3.4, 5.1, 7.1–7.2, 7.4 | yes | yes | |
| §1.5 | PresentableNCategories §§5.2, 6.2, 6.3 | yes | yes | §6.2 is stated for any symmetric monoidal F with `1 ≃ G(1)`, which covers n = 0 |
| §1.6 | PresentableNCategories §§3.4, 5.1, 7.1–7.2; RationalAnalyticPrismatization §0.1 | yes | yes | |
| §1.7 | PresentableNCategories §§1.3–1.4, 3.5, 7.1–7.4, §4.1 (Check) | yes | yes | |
| §§2.1–2.2 | RationalAnalyticPrismatization §0.2; PresentableNCategories §5.2 (Check), §5.3 | yes | yes | laws: composition, base change, diagonals, retracts, limits over a base |
| §§3.1–3.4, 3.7 | RationalAnalyticPrismatization §0.3; PresentableNCategories §§2.1, 3.3, 7.1–7.2, 7.4 | yes | yes | §0.3 prints `CAlg(A_m)` in (ii), as the README says |
| §3.6 | PresentableNCategories §§3.2, 3.4, 6.4, 7.1, 7.4; EnhancedDerivedSheaves §E5:presentability.4, §E5:abstract.2 | yes | yes | |
| §3.2 | RationalAnalyticPrismatization §0.3 | yes | yes | Gest Proposition 6.10 for uncountable κ; covered by the row of §§3.1–3.4, 3.7 |
| §4.1 | PresentableNCategories §§3.5, 5.1, 6.1, 7.1–7.2 | yes | yes | |
| §§4.2–4.5 | RationalAnalyticPrismatization §0.4; EnhancedDerivedSheaves §E5:abstract.2, §E5:abstract.6; PresentableNCategories §§1.5, 3.5, 6.1, 7.1–7.4 | yes (.6 is the addition) | yes | |
| §4.3 | RationalAnalyticPrismatization §0.4 | yes | yes | Gest Proposition 6.18 for uncountable κ; covered by the row of §§4.2–4.5 |
| §4.3 | EnhancedDerivedSheaves §E5:abstract.6 | yes (the addition) | yes | *commutativeCoalgebras*, *oplaxLeftAdjoint*: the coalgebra structures and their naturality |
| §4.4 | RationalAnalyticPrismatization §0.4 | yes | yes | n-étaleness and Gest Proposition 6.20 for uncountable κ |
| §4.6 | PresentableNCategories §6.1; EnhancedDerivedSheaves §§E5:abstract.2, E5:presentability.2; GeneralizedCohomology §2.11 | yes | yes | |
| §4.7 | RationalAnalyticPrismatization §0.4; PresentableNCategories §8.2 | yes | yes | |
| §§5.3–5.5 | PresentableNCategories §§1.5, 3.1 (Check), 6.3 (Check), 7.4, Layer 0 (Examples); EnhancedDerivedSheaves §§E1.3, E5:abstract.4 | yes | yes | §6.3's Check splits modules over `1 × 1` only; §5.4 says so and proves the κ-small case here |
| §5.4 | PresentableNCategories §§1.5, 6.3 | yes | yes | §6.3's Check gives two factors only; covered by the row of §§5.3–5.5 |
| §§6.1–6.2 | AnalyticStacks §7.3; PresentableNCategories §§3.4, 4.1 | yes | yes | the four definitions and the three Checks used are there |
| §6.3 | EnhancedDerivedSheaves §E5:descent; AnalyticStacks §0.12 (Check) | yes | yes | `ℤ → ℤ/p` and Zariski covers in the Examples of §E5:descent; the fracture square in §0.12 |
| Scope | ChromaticHomotopyTheory §4.2; AnalyticStacks §§0.8–0.10, 0.12, 1.2, 1.5 | yes | compared only | §4.2 constructs the Hopkins–Lurie norms for π-finite maps, as described |
| addition `E5:abstract.6` | EnhancedDerivedSheaves E5:abstract.1 (*OMonoidalCategory*, *laxMonoidalFunctors*), E5:abstract.2, E5:abstract.3, E0.5, E0.7 | yes | yes | relative adjunctions and general straightening are the supplied ones those sections name |

Dependency check, as run:

    depcheck: 37 roadmaps, 166 edges, 0 problem(s)

No UPWARD or CYCLE line. PresentableNCategories stands immediately before this roadmap in the merge
order; the other suppliers are on main.

Ownership. RationalAnalyticPrismatization §§0.1–0.4 on main own Stefanich rings and the five
classes for their uncountable κ; the README cites them for every theorem they state and gives the
definitions again only for every regular κ, saying so in each section. §§1.4, 1.7 and 4.1 are
stated at the head of PresentableNCategories nowhere (it is an open pull request, so they are
stated here with the sentence on where they belong). No roadmap on main or among the 39 open heads
available to this pass states commutative coalgebras of a symmetric monoidal ∞-category, the
opposite symmetric monoidal structure or the lax structure on `Lᵒᵖ`; HabiroCohomologyFoundations
asks EnhancedDerivedSheaves for a related construction and states none (N02). Ownership against
other open pull requests was not checked.

## Verified sound

- Declarations read: 0 (none exist). Module docstring read in full: no `set_option`, no `lemma`,
  no sorry'd data, no stand-in; namespace `TauCetiRoadmap.StefanichRings`.
- Targets read: 36 numbered sections, 36 *Needs:* lines, 32 Checks blocks, 7 Examples blocks, the
  3 units of the addition; 44 rows of computed instances above.
- Locators verified against the texts this round: Gest 41 (Definitions 1.26, 3.13, 6.1 with
  footnotes 17–18, 6.5, 6.9, 6.12, 6.16, 6.19; Remark 3.14; Propositions 6.2, 6.4, 6.6, 6.10, 6.13,
  6.14, 6.18, 6.20, 6.21, 7.5, 7.9, 8.1; Lemmas 6.3, 6.11, 6.15, 6.22, 7.6; Warnings 6.7, 6.8; the
  reformulation on p. 51; §§6.2, 7.4, 8.1–8.6, 8.8; the paragraph after Theorem 7.1; Corollaries
  4.6, 8.14–8.16; Remark 5.6), each with the printed page the README gives; HA 6 (Remarks 2.4.2.7,
  5.2.2.19, 5.2.2.25, 5.2.5.8, 5.2.5.10, Corollary 7.3.2.7, pages 294, 828, 830, 860–861, 1292);
  RC26a 3 (§2.5.1, Definition 2.5.1, Remark 2.5.2, p. 19); Gai15 5 (Definition 1.3.7, p. 13;
  Theorems 2.1.1, 2.2.2, 2.2.6; §9.3); Mat16 1 (Definition 3.18); Ste23 7 statements located.
- Checks tested: 32 blocks; none false, none vacuous; one locator that does not cover its
  sentence (C01) and one example without its base (C02).
- Sibling citations checked: 25 rows above, all found and all stating what is used.
- Library names at the pins: `Bicategory.Opposite.bicategory`
  (`Mathlib/CategoryTheory/Bicategory/Opposites.lean`), `CategoryTheory.Bicategory.Adjunction` and
  `CategoryTheory.Pseudofunctor.mapAdjunction`
  (`Mathlib/CategoryTheory/Bicategory/Adjunction/Basic.lean`), `Cardinal.IsRegular`,
  `SSet.opFunctor` (`Mathlib/AlgebraicTopology/SimplicialSet/Op.lean`), `TauCeti.Biequivalence`,
  `SSet.SymmetricMonoidal`, `SSet.SymmetricMonoidalFunctor`.
- The addition: the layer `E5:abstract` of EnhancedDerivedSheaves on main ends at
  `E5:abstract.5`, a `###` heading holding bold-labelled units with "Provide" lines, Checks and a
  *Needs:* line; the added unit has that form and the next free id, cites only sections that exist
  and HA locators that the README's contracts give, carries no record line and no gap wording.
  The supplier's `Suggested.lean` has no signature for this layer, so no declaration is owed.
  `additions.json` has a record for each of the four planned statements (§§1.4, 1.7, 4.1 here, one
  addition).
- Policy: no pull-request number, machine path, extraction line number, HTML comment, hidden
  character or process narrative in the README, the Lean file or the addition.

## Not verifiable

- §5.3 (b), that constant Gestalten commute with pullbacks of κ-small anima, is proved in the
  notes through the topos-theoretic Corollary 7.8, which the roadmap excludes; the README's own
  route (base change of 0-suave maps, duality, §0.3) was checked on one instance and its steps
  read, not carried out in general.
- §1.4 for a general N and a non-constant local system: the route through `c ↦ c ⊗ x` was read and
  is plausible; only N = `1Pr` and constant systems were computed.
- The Ste23 statements beyond their first lines; the agreement of the journal numberings of Mat16
  and Gai15 with the arXiv versions the README cites.
- The elaboration of `Suggested.lean`: not run (a header, a docstring, an empty namespace).

## Questions for the author

- §3.5 assumes f is (n + 1)-affine, as Gest Lemma 6.15 does; by §2.2 (iii) this follows from the
  (n + 1)-affineness of g and `f ∘ g = id`. Is the hypothesis kept to match the source? Nothing is
  wrong either way.
- §6.1 assumes V stable, which its statement does not use (§6.2 inherits it from AnalyticStacks
  §7.3). Is §6.1 meant for every `V ∈ CAlg(1Pr)`?

Source independence: 19 passages compared with 4 sources (Gest 14: the paragraph after Definition 6.1 against the Conventions and §0.2, Proposition 6.2 against §0.3, Lemma 6.3 against §1.5, §6.2 against §0.5, Definition 6.5 and p. 51 against §2.1, Definition 6.9 against §3.1, Lemma 6.11 and Lemma 7.6 against §1.7, Lemma 6.15 against §3.5, Definition 6.16 and its discussion against §4.2, Lemma 6.22 against §4.6, Proposition 7.5 against §4.5, §§8.2–8.5 against §§2.1, 5.4, 5.5, Proposition 8.1 against §5.2; HA 3 against the addition; RC26a Definition 2.5.1 against §6.2; Gai15 Definition 1.3.7 against §5.1), none shared beyond formulas and forced hypothesis lists; largest share Gest, 68 of 81 locators; contents compared with Gest Lectures VI–VIII: independent (Layer 1 gathers Lemma 6.3, §6.1, Lemmas 6.11 and 7.6 and Lecture III; Layer 4 merges §§6.5, 6.6 and 7.2 with its own §4.1; Layer 5 takes part of Lecture VIII; Layer 6 rests on other sources; the order affine, prim and proper, suave and étale of Layers 2–4 is forced by the *Needs:* lines of §§3.2, 3.5 and 4.7).

Research link: The targets are results of Scholze's 2026 lecture notes on joint work with Stefanich (Gest Lectures VI–VIII); Rodríguez Camargo (2025) uses the two-level classes for Cartier duality (RC26a §2.5), and 1-affineness refines Gaitsgory (2015) and Stefanich (2023). Rests on the README's sources, read at their locators.

## Source issues

- **Misprint** in Gest at Proposition 6.10 (ii), p. 52: the source says filtered colimits of n-prim algebras commute with the functor to `CAlg(A_m)` for m ≥ n; it should be `B ↦ (B/A)_m ∈ CAlg(A_{m+1})` for m ≥ n, as its proof forms them; affects a stated result.
- **Misprint** in Gest at Lemma 6.3, p. 49: the source says the functor is `Mod_{A_n}(1Pr) → A_{n+1}` for n ≥ 0; it should be `Mod_{A_n}(nPr) → A_{n+1}`, which for n = 0 is modules in anima; affects nothing.
- **Gap** in Gest at Proposition 8.1 (2), p. 67: the source says the map to the (n + 1)-affine truncation is surjective by Corollary 8.14; it should assume f eventually suave, which that corollary requires and the proposition does not state; affects the proof.
- **Gap** in Gest at Remark 5.6, p. 46: the source says it will later be seen that the infinite-dimensional affine space is n-affine for no n; it should give or cite the argument, which the notes do not contain; affects a stated result.
- **Gap** in RC26a at Remark 2.5.2 (2), p. 19: the source says its 0-suave condition is identical to that of Gest Definition 6.16; it should address that its own definition also requires 1-étaleness, which Gest's does not ask; affects nothing.

## For the human reviewers

- Scope: the main source (Gest, 68 of 81 locators) is unpublished lecture notes of February 2026 on its author's page, with no arXiv or refereed version; RationalAnalyticPrismatization on main rests on the same notes.
- Licence: Gest and HA are read from their authors' pages (`sources.toml`, class `author-page`); neither file states a licence. No passage is reproduced in the package.
- Scope: `Suggested.lean` states no theorem, no headline being statable at the pins; the acceptance test is empty until the suppliers' carriers exist.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "57b2477d0dce902f44344a159d325802167c5a9c", "job": "RT-StefanichRings~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->

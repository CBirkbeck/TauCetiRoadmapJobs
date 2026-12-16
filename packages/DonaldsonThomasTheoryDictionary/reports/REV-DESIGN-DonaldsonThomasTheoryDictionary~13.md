<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35735#issuecomment-7782917366 -->
Review (claude) of 7615c7b

Verdict: needs_changes

**Source independence:** 17 passages compared with 13 sources (BEH09, JS12, JOY15, BBBJ15, BBDJS15, TV07, JOY21, BLM24, PT09, JOY07A, DHSMB, LW15, MR24), none shared beyond formulas, standard names and lists of hypotheses that can be written in one way (the longest common run is the chart conditions of BBBJ15 Proposition 4.5, about a dozen tokens, mostly formulas); largest share KS08, 40 of 354 locators; contents compared with KS08 (chapters 3–6 against 10.1–10.4): independent.

**Research link:** the definitions are those in which Brav–Bussi–Dupont–Joyce–Szendrői (2015) state the DT perverse sheaf, Joyce–Song and Kontsevich–Soibelman (2008) their invariants, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) the BPS sheaves, and Joyce (2021) with Bojko–Lim–Moreira (2024) the vertex algebras; rests on the README and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The comparison of 6.1 equates the rational ring `K(St/K)` of this roadmap with the integral ring `K(Var/K)[[GL_d]⁻¹ : d ≥ 1]`, in which 2 is not invertible

   An implementer who states the bullet "Comparison (cited)" of 6.1 (line 1190) as written states a ring isomorphism that does not exist, and the Checks of 6.3 that divide by 2 in `K(St/𝔐)` would then have no home on the right-hand side.

   How I know. The bullet "Stack functions" of 6.1 defines `S̲F̲(F)` as a ℚ-vector space, and "Relative Grothendieck groups" defines `K(St/F)` as a quotient of it, saying explicitly "This is BRI12 Definition 3.10 with ℚ-coefficients; BRI12 states it over ℤ". So in `K(St/K)` every integer is invertible; the Check of 6.3 uses this (`ε̄^(2) = ½(1 − 𝕃)δ₂`). The comparison bullet then says "`K(St/K)` is `K(Var/K)[[GL_d]⁻¹ : d ≥ 1]`" and cites BRI12 Lemma 3.9. That lemma (p. 12; BRI12 lines 473–474) is about the group of BRI12 Definition 3.6 (p. 11; BRI12 lines 430–435), a free abelian group modulo relations. In `K(Var/ℂ)[[GL_d]⁻¹]` the integer 2 is not a unit: the E-polynomial sends `𝕃` to `uv` and `[GL_d]` to `Π_(0≤i<d)((uv)^d − (uv)^i)`, so it extends to a ring map into `ℤ[u, v]` localised at these products, and that ring modulo 2 is `𝔽₂[u, v]` localised at nonzero elements, which is not the zero ring. A ring in which 2 is not a unit is not isomorphic to a ℚ-algebra.

   The smallest change: read "`K(St/K)` is `K(Var/K)[[GL_d]⁻¹ : d ≥ 1] ⊗ ℚ`" in that bullet, and in the two places of the plan's entry for 6.1 that carry the sentence. Tested on the instance: after tensoring, 2 is invertible on both sides, BRI12 Lemma 3.9 tensored with ℚ gives the statement, and `½(1 − 𝕃)[BGL₂] = −1/(2𝕃(𝕃 − 1)(𝕃 + 1))` of 6.3 lies in the right-hand side. The same reading then makes the Check "for `F = Spec K` and `R` a variety, `[R]` is the class of MotivesAndAlgebraicCycles §4.20" mean the image of that class, and the sentence of 10.4 on the class of a quotient stack (line 1972) needs no change. I looked for the pattern elsewhere: 0.1 (`CF` over ℚ), 6.2 to 6.4 and 10.4 (`D^μ` keeps KS08's integral coefficients and is compared with `K(St/K)` only through the map of that sentence) are consistent.

**Summary.** The finding and the four small corrections of the twelfth round are all repaired, and the repaired passages survive recomputation. Changes are still needed for one finding (P2): the comparison bullet of 6.1 identifies this roadmap's rational `K(St/K)` with the integral ring `K(Var/K)[[GL_d]⁻¹]`, which is false as written and is repaired by a tensor product with ℚ. There is one small correction (a locator in 4.4) and one format note; neither blocks.

## C01 — The local geometricity of the derived stack `M_X` in 4.4 is TV07 Corollary 0.4, not Corollary 0.5

The bullet "The stack" of 4.4 (lines 821–823) says that the derived stack of perfect complexes "is locally geometric and locally of finite presentation (TV07 Corollary 0.5, cited)". Corollary 0.5 (p. 7; TV07 lines 270–273) is about the truncations and says only "locally geometric". The statement about the derived stack `RPerf(X)`, with "locally of finite presentation", is Corollary 0.4 on the same page (TV07 lines 266–267), which is Corollary 3.29 (p. 60; TV07 lines 2223–2225).

Cite "TV07 Corollary 0.4, p. 7 (= Corollary 3.29, p. 60)" there, in the opening list of 4.4 and in the plan's entry. The citation of Corollary 0.5 in the opening list of 4.1 supports nothing stated in 4.1 and may go or stay.

## N01 — The classes `t_j` of 9.2 are pinned by "the class of `ℂP^j`", which leaves their sign open by `(−1)^j`

The bullet "Translation" of 9.2 (line 1739) follows JOY21 (2.2)–(2.3) (pp. 29–30), where neither the README nor the source says whether the weight-one line bundle `L` corresponds to `O(1)` or `O(−1)` on `ℂP^∞`. BLM24 Theorem 4.3 (2) (p. 44) pins it: `t` is dual to `c₁` of the universal line bundle. A Check would settle it: `⟨c₁(L), t₁⟩ = 1`, with `L` the bundle of the weight isomorphisms; the opposite sign replaces `D` by `−D`.

## Verified sound

**The twelfth round's remarks, one by one.**

- F01 (3.2, monodromy for n = 1), repaired: "with n ≥ 1 […] the monodromy acts by (−1)ⁿ on the reduced cohomology H̃^(n−1), the stalk of PV at the origin; for n ≥ 2 this is H^(n−1) (BBDJS15 (2.11)). For n = 1 the Milnor fibre is two points exchanged by the monodromy: on H⁰ = ℚ² it has eigenvalues 1 and −1, and on H̃⁰ = ℚ it is −1." Read against BBDJS15 Example 2.14 (pp. 13–14; BBDJS15 lines 576–603), which takes n > 1 for (2.11) and says (2.12)–(2.13) hold for n = 0, 1. Recomputed (table).
- C01 (1.1, Milnor formula), repaired: "For f regular on a smooth complex scheme U […] at every complex point x of Crit(f) (BEH09 eq. (4), pp. 8–9; JS12 Theorem 4.7, p. 38, with Proposition 4.2 (c), p. 37 […])". BEH09 lines 334–341 and JS12 lines 1770–1773 and 1836–1839 say this. The last Check of 3.2 now reads "For U a smooth complex scheme this is ν_X(x)".
- C02 (10.1, points over the closure), repaired: "the sets S_i(k̄) of points over an algebraic closure k̄ of k of countably many schemes S_i of finite type over k".
- C03 (PT09 locator), repaired: "PT09 §0, p. 3" in 5.1 and 11.1; the two conditions are on p. 3 (PT09 lines 105–111) and §1 begins on p. 6 (PT09 lines 30 and 238).
- C04 (4.5, atlases), repaired: the passage from "That section is stated for schemes and passes to 𝔛 as follows" to "both with that of P_A and with (Spec A)^an". I followed the argument: `𝔛 = colim Spec A` and `P = colim P_A` by universality of colimits; row by row, `P_A ×_A Spec A′_n` is the Čech nerve of the smooth surjection of schemes `U ×_𝔛 Spec A′_n → Spec A′_n`; column by column, `W ×_A Spec A′_•` over each affine `Spec B → W` is the nerve of an étale cover; the two composites to `(Spec A)^an` agree, so two-out-of-three applies.
- The question of the twelfth round (non-reduced schemes): the clause added to the Conventions is true of the supplier. MixedHodgeModulesAndIrregularHodgeTheory says in its Conventions that varieties are separated schemes of finite type over ℂ, and its §1.2 builds `D^b_c(X, Λ)` on `X^an`.
- The repaired patterns elsewhere. An intermediate step true only in the generic case: the 3.3 Check on `(pt, ℂ, z²)` uses n = 1 and only the conclusion; the 10.2 Check on `x²` uses `[μ₂] − 1`, of Euler characteristic 1. An object used where the roadmap does not define it: `ν` occurs only on schemes and stacks of finite type (1.1, 3.2, 3.3, 6.4). Points over `k` where the closure is meant: 4.2 writes `k̄`-points, 10.1 now does. A coefficient ring changed without its consequences: R01.

**Dependency check** (output):

    candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 155 edges, 0 problem(s)

No UPWARD or CYCLE line. No open pull request changes this roadmap or drops an id it cites. The five planned supplier sections keep free ids on main: SchemeAndStackFoundations Layer 1 ends at §1.32 and Layer 5 at §5.13 (also at the head of its open revision, which adds §§1.26–1.27 inside Layer 1); MixedHodgeModulesAndIrregularHodgeTheory Layer 1 ends at §1.5; EtaleHomotopyTypes Layer 5 at §5.3b. None of the five statements is made elsewhere: SchemeAndStackFoundations §5.4 defines Segre classes of vector bundles only and names good moduli spaces only in its references; AlgebraicModuliForArithmeticGeometry uses "a good moduli space in Alper's sense" inside one proof.

**Counts and form.** 12 layers, 39 sections, 39 sources, all certified in the manifest; no locator is flagged unverified. No machine path, LaTeX delimiter, gap token, extraction line number, pull-request number, HTML comment or algorithm in the README. The plan carries the five repaired passages and no old wording. There is no Lean file at the design stage: this lane does not elaborate, nothing was elaborated, and the padding probe does not apply yet.

**Headline statements** (overview): 1.1, 2.1, 3.2, 5.2, recomputed (table). Each is stated with the hypotheses of its section.

**Sampled locators, read at the text this round** (15 sections).

- 1.1: BEH09 §1.1 with Proposition 1.1 (p. 7), §1.2 with (3), Definition 1.4 and Proposition 1.5 (p. 8), eq. (4) (pp. 8–9); JS12 Definition 4.1 (p. 36), Proposition 4.2, Theorem 4.3 and Proposition 4.4 (p. 37), Theorem 4.7 (p. 38).
- 2.3: JOY15 Proposition 2.49 (pp. 29–30), Corollary 2.52 and Definition 2.53 (p. 32), Example 2.55 (p. 33: the correspondence with G-invariant structures), Theorem 2.56 with (2.43)–(2.44) (pp. 33–34), Definition 2.57 (p. 34); BBBJ15 Definition 3.12 (p. 25), Theorem 3.15 (pp. 26–27), Definition 3.16 (p. 27).
- 3.2: BBDJS15 Theorem 2.11 (iii)–(iv) with (2.5) (p. 11), Definition 2.12 with (2.6)–(2.7) (p. 12), Theorem 2.13 (p. 13), Example 2.14 (pp. 13–14).
- 3.3: BBDJS15 Definition 5.2 (pp. 49–50), Theorem 5.4 (a)–(c) (p. 51), (5.17) (p. 52), Theorem 6.9 with (6.6) (p. 62) and (6.9)–(6.10) (p. 63), (2.12) (p. 14), Theorem 3.1 (p. 26). The square (6.10) is the README's compatibility, with `Λ_Φ(s_β) = s_γ ⊗ s_α` exactly when `β = γ∘α`.
- 3.4: BBBJ15 Lemma 3.17 with (3.13) (pp. 27–28), Theorem 4.2 (p. 34), Proposition 4.5 with (4.6)–(4.7) (p. 36), Definition 4.6 (pp. 39–40), the consequences (a)–(c) (p. 40), the comparison with Laszlo–Olsson (p. 41 and the last part of Theorem 4.8, p. 42, for finite and ℓ-adic coefficients only, as the README says).
- 4.4: TV07 Definition 3.28 (p. 60), Corollaries 0.4 and 0.5 (p. 7: C01), the open substack of complexes with no negative self-extensions (pp. 8–9); LIE06 Definition 2.1.8 (p. 5), Proposition 2.1.9 (p. 6), Theorem 4.2.1 (p. 25); JOY21 Assumption 4.4 with (4.3)–(4.6) (pp. 69–70), Definition 4.7 (pp. 71–72); BLM24 Definition 4.1 (p. 43), Definition 4.4 (pp. 44–45).
- 5.1: JS12 Example 3.8 (pp. 27–28: the order, purity of semistable sheaves); JOY07C Definitions 4.1 and 4.2 (p. 15), Definition 4.7 (p. 19), Example 4.16 (pp. 22–23: any projective scheme, an ample line bundle), Theorem 4.20 (p. 24); PT09 p. 3.
- 5.3: BM14 §5 (p. 18: `v = ch·√td`, `(v(E), v(F)) = −χ(E, F)`, the formula of the pairing, primitivity).
- 6.2: BRI12 §3.5 (p. 15), §4.1 (pp. 16–18: `a_i`, `b`), §4.2 with the convolution square and Theorem 4.3 (pp. 18–19), Lemma 4.4 (p. 20); JOY07A Theorem 3.6 (p. 13), (13) (pp. 15–16), Definition 5.1 with (38) (p. 31, under Assumption 3.4 alone), Theorem 5.2 (p. 32, under Assumptions 2.11 and 3.4).
- 6.3: JS12 §3.1 with Proposition 3.4 (p. 26), Definition 3.10 with (3.4) (p. 28), (3.6) and Theorem 3.11 (p. 29); JOY07A Definition 5.5 (p. 33), Definition 5.13 (p. 37), Theorem 5.17 (p. 45); JOY07C Definition 8.1 (pp. 57–58, with (112) on p. 58), Theorem 8.7 (p. 63).
- 6.4: JS12 Definition 3.15 (p. 31, with `H¹(O_X) = 0` from §5 on), Definition 5.13 with (5.4)–(5.6) (pp. 61–62), Theorem 5.14 (p. 62), Definition 5.15 with (5.7)–(5.8) (p. 62), Proposition 5.17 (p. 63).
- 8.1: DHSMB §1.1.2 (p. 3), §3.1.1 with (3.1) (p. 14), §3.2 (p. 14), §3.5.1 (pp. 16–17), §3.5.2 (p. 17), Proposition 3.5 and Definition 3.6 (p. 18).
- 8.2: DHSMB §1.2 (pp. 4–5), Assumptions 1–5 (pp. 20–21), Lemma 5.2 and Propositions 5.3–5.4 (pp. 25–26), Assumption 7 (p. 26), §6.4.3 (p. 30), Definition 7.15 (p. 37); DM20 Theorem A (pp. 5–6), Assumption 2.14 (p. 19), Definition 3.1 with Remarks 3.2–3.3 (p. 27), §4.2 (p. 37); DHSM §1.2.5 (p. 8); PTK3 §8.2.1 with (8.3) (p. 58, for a generic Gieseker stability condition, as the README says).
- 11.1: PT09 p. 3, Lemma 1.3 (p. 7), Lemma 1.6 (p. 8), §1.4 (p. 10); LW15 Definition 2.1 (p. 5), Definitions 2.4–2.5 (p. 8), Definition 3.1 (p. 15), Definitions 3.9 and 3.11 (p. 17), Definitions 4.8 and 4.11 (p. 23); NES25 §6.3 (p. 41) with Proposition 6.4 (p. 42).
- 11.3: MR24 Theorem A (p. 2), §5.4 (pp. 54–55: the sign `(−1)^(k+1)`, `ch_(k+2)` of the ideal sheaf, flatness, properness on the universal subscheme); BLM24 §1.3 (p. 7), §2.2 (pp. 16–18).

Outside the sample I also read JOY21 (2.2)–(2.3) (pp. 29–30) and Definition 4.5 with (4.10)–(4.11) (p. 71) for 9.2: the state-field formula, its sign `(−1)^(χ(α,β))` and the shift by `2χ(α, α)` are as the README writes them.

**Adversarial table** (values computed by me).

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| 6.1 comparison | 2 in `K(Var/ℂ)[[GL_d]⁻¹]` | E-polynomial into `ℤ[u,v]` localised at `Π((uv)^d − (uv)^i)`; mod 2 the ring is not zero | 2 not a unit; `K(St/K)` is a ℚ-algebra | R01 |
| 6.1 with `⊗ ℚ` | `½(1 − 𝕃)[BGL₂]` | `−1/(2𝕃(𝕃 − 1)(𝕃 + 1))` | lies in the right side | R01 |
| 6.1 projections | `BGL₂`; `BB` | `Π₂ = ½[BT]`, `Π₁ = [BGL₂] − ½[BT]`; `Π₁[BB] = [BB] − [BT]` | sum `[BGL₂]`; `Π₁` fixes `[BGL₂] − ½[BB]` | none |
| 6.1 classes | `[GL₂]` | `(𝕃² − 1)(𝕃² − 𝕃) = 𝕃(𝕃 − 1)²(𝕃 + 1)` | ok | none |
| 3.2 repaired | n = 1; 2; 3; 0 | swap on `H̃⁰(S⁰)`: −1; Picard–Lefschetz `T(δ) = (−1)ⁿδ`: +1, −1; point, `M = 1` | `M = (−1)ⁿ`, τ = id | none |
| 3.2 stalk Euler characteristic | `x³`; `f = 0` | `(−1)(1 − 3) = 2`; `(−1)^(dim U)` | ok | none |
| 1.1 (headline) | fat point; node; `B𝔾_m`; product | cone `Spec K[x,t]/(x²)`, `2[0]`, ν = 2; `−[L₁] − [L₂]`, ν(0) = −2; `(−1)¹·1`; 4 | ok | none |
| 0.2 | cusp; node | `(t², t³) = (t²)`, Cartier divisor `2[0]`, Eu = 2; 1 + 1 = 2 | ok | none |
| 0.1 | `[pt/μ₂]`; `B𝔾_m` | `m_φ = 1/2`; `χ(𝔾_m) = 0`, undefined | ok | none |
| 2.1 (headline) | `K[x]/(x²)`, char 3 and char p > 3; `𝔸¹` char p | `d(a + bx + cx² + ex³) ≡ (b + 2cx)dx`: `b = c = 0`; `d(x^p) = 0`, `S⁰ = 0` | ok | none |
| 2.2 | `K[x,y]/(x,y)²` | `dim U − 2` parameters and 3 generators of `m²`: `dim U + 1 > dim U` | no chart | none |
| 2.4, 3.4 | `B𝔾_m`, `K^(1/2) = 𝔤` | pullback `(𝔤^∨)^⊗(−2) = 𝔤^⊗2 = κ`; orientation of pt `𝔤 ⊗ 𝔤^∨ = O` | ok | none |
| 3.3 | `(pt, ℂ, z²)`, `z ↦ −z` | determinant −1 on (2.12) and `dz ↦ −dz` on `P_Φ` | same `Θ_Φ` | none |
| 4.2 | `1 → 2`, `ζ_j = x_j + i`; signs of θ; char 2 | `−x₂ ≤ −(x₁ + x₂)/2 ⇔ x₂ ≥ x₁`; `Ξ(e) ≤ Ξ(d) ⇔ θ(e) ≤ 0`; `β = 1`, `α = 1`, `α = β = 0` | ok | none |
| 4.2 dimensions | `d = (0,1)`, `e = (1,0)` | `−χ_Q(e, d) = 1`; `dim 𝔐_(d,e) − dim 𝔐_(d+e) = χ_Q(d, e)` | ok | none |
| 4.5 repaired | `B𝔾_m`, `U = pt`; `[S/G]` | nerve `𝔾_m^n`, `ℂP^∞`; `U ×_𝔛 Spec A′_n = G × Spec A′_n` | ok | none |
| 4.5 | `BG`; `[𝔸¹/𝔾_m]` trivial action | `H^BM_n = H^(−n − 2 dim G)`; `P_N = ℚ`, `ℋ^(2j+1) = ℚ_(𝔸¹)[1]` | ok | none |
| 5.1 | `F ⊊ E` pure, quotient of lower dimension | `P_F = P_E − P_(E/F)`, same leading term, `p_F < p_E` | both forms of stability agree | none |
| 5.2 (headline) | `ω = αH`, `B = bH` | coefficient of `ch₀H³`: `b² − w = b²/2 − α²/6` | `w = b²/2 + α²/6` only | none |
| 5.3 | `O_S`, `k(x)` | `(1,0,1)`, `(0,0,1)`; pairings −2, −1, 0 | ok | none |
| 6.2 | `1 → 2` | `Ext¹(S₁, S₂) = K`, `Ext¹(S₂, S₁) = 0`: whole stack against `[pt/𝔾_m²]` | subobject first | none |
| 6.3 | `ε̄^(2)` | `δ₂ − ½(1 + 𝕃)δ₂ = ½(1 − 𝕃)δ₂` | ok | none |
| 6.4 | Jacobi; stable = semistable; points | signs `a + b + c` mod 2, `b(a − c) + c(b − a) + a(c − b) = 0`; `−χ(M, −ν_M)`; `−χ(X)` | ok | none |
| 7.1 | one vertex; regrading | `1·1 ∈ H^(−2)(BGL₂) = 0`; `k = k₁ + k₂ + χ(γ₂, γ₁) − χ(γ₁, γ₂)` | ok | none |
| 7.2 | `L_1 * L_(−1)` | `(𝔤𝔩₂/𝔟)^∨` of weight `t₁t₂⁻¹`, `O(−2)`, `RΓ = ℂ[−1]` | ok | none |
| 8.1 | A₂; `−2mn`; zero form | `(m, m) = 2` at `e₁, e₂, e₁ + e₂`, 6 at `(2,1)`, `0 ≯ 0 + 0`; `2 − 2s + 4Σm_im_j ≥ 2(s − 1)²`; `2 ≯ 2s` | ok | none |
| 8.1 Serre relations | `m = n` real | the source's exponent `1 − a_(m,m) = −1`; the README requires `m ≠ n` | README correct | none |
| 8.2 | three-vertex quiver | `(e₃ − e₁ − e₂, e_i) = 0`; `(f₁ + f₂)² = −6`; `8 ≯ 4 + 4` | ok | none |
| 9.1 | `k[x]`, `D(xⁿ) = x^(n+1)` | `D(x²) − x·Dx = 0`, `Dx·x = x³` | covariance fails | none |
| 9.2 | point, `BGL₁ × BGL₁` | `Ext^∨ ⊕ σ^*(Ext^∨)^∨ = (L₁ ⊗ L₂^∨)^⊕2`, `c₁ = 2(h₁ − h₂)`; point class in degree `2n²` | ok | none |
| 9.2 `t_j` | `L = O(1)` or `O(−1)` | `⟨c₁(L)^j, [ℂP^j]⟩ = 1` or `(−1)^j` | not pinned | N01 |
| 10.1 repaired | `k = ℝ`, `S = Spec ℂ` | `S(ℝ) = ∅`, `S(ℂ)` two points | closure needed | none |
| 10.2, 10.4 | `x²`; `xy` | `[μ₂]`; `(n − 1)(𝕃 − 1)𝕃^(−n)`, `MF₀ = 1 − 𝕃`, `1 − MF₀ = 𝕃` | ok | none |
| 10.3 | extension; spherical | `sdet Ext(E₂, E₁) = sdet Ext(E₁, E₂)` by Serre duality; `det(Ext⁰) ⊗ det(Ext³)⁻¹` | ok | none |
| 10.4 | one spherical object | `w = 𝕃^(n²/2)`, integral `𝕃^(n²/2)/[GL(n)]` | ok | none |
| 11.1 | `(O_C(D), s_D)` | `χ = deg D + 1 − g`, `Sym^(n+g−1)C` | ok | none |
| 11.2 | `O_C^⊕2`; lines in `ℙ²` | `Fitt₀ = (f²) = Ann²`; `χ(O_L(k)) = k + 1` | ok | none |
| 11.3 | `τ₀(D)`; `τ₀(1)` | `(−1)¹(−D·β) = D·β`; `H^(−2) = 0` | ok | none |

**Library declarations.** The README cites the same ten declarations as in the twelfth round, opened then at the pin with file names; no repair touched a declaration name, and no name is new.

**Supplier citations of the sections the last repair changed** (Conventions, 1.1, 3.2, 4.5, 5.1, 10.1, 11.1), resolved on main or at the open head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 | yes | yes, read: varieties are separated schemes of finite type over ℂ; `D^b_c(X, Λ)` on `X^an`; duality, `pH^j`, intermediate extension | — |
| Conventions | MixedHodgeModulesAndIrregularHodgeTheory §1.4 | yes | yes, read: `pφ_f = Rφ_f[−1]` | — |
| Conventions | SchemeAndStackFoundations §1.19, §2.11 | yes | yes, headings (algebraic stacks; Kummer sequence and torsors) | — |
| 1.1 | SchemeAndStackFoundations §§1.18–1.21, §5.5 | yes | yes, headings (stacks to quotient stacks; normal cones) | — |
| 1.1 | VirtualFundamentalClass §1.5, §5.3 | yes | yes, headings (normal cones; intrinsic normal cone) | — |
| 3.2 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4 | yes | yes, read | — |
| 4.5 | EtaleHomotopyTypes §5.2 | yes | yes, heading (Betti realization of simplicial varieties) | — |
| 4.5 | EtaleHomotopyTypes §5.4 | planned section, id free (Layer 5 ends at §5.3b) | as the contracts state it: smooth surjections of complex schemes locally of finite type | the new passage uses exactly this |
| 4.5 | QuasicoherentSheavesOnPrestacks §2.1 | yes (open head) | yes, heading (prestacks and their points) | — |
| 4.5 | AlgebraicTopology Layers 2 and 6, §8.8 | yes | yes, headings | — |
| 4.5 | CharacteristicClasses C3.2, C5.2 | yes | yes, headings (Chern classes; Borel's theorem) | — |
| 4.5 | TopologicalKTheory T2 | yes | yes, heading (K-rings) | — |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.2, §1.3 | yes | yes, read (`Rf_!`, `RΓ_Z`, perverse cohomology) | — |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.7 | planned section, id free (Layer 1 ends at §1.5; §1.6 is the other planned section) | as the contracts state it | — |
| 5.1 | SchemeAndStackFoundations §2.6, §4.14 | yes | yes, headings (quasi-coherent cohomology; Hilbert and Quot schemes) | — |
| 5.1 | MinimalModelProgramDictionary §7.3 | yes (open head) | yes, heading (slope stability and Gieseker stability) | — |
| 10.1 | DGAInfinity §2.3, §3.4, §9.2 | yes | yes, headings (`A∞` categories; Kadeishvili's theorem; Calabi–Yau structures) | — |
| 11.1 | SchemeAndStackFoundations §2.18, §4.14 | yes | yes, headings | — |
| 11.1 | EnhancedDerivedSheaves E1.3, E1.8 | yes | yes, headings | — |

Also resolved this round: NashBlowups §§2.1–2.2, K3Surfaces §0.1, BridgelandStability §§0.1, 7.1, 7.2, MotivesAndAlgebraicCycles §4.20, QuasicoherentSheavesOnPrestacks §§1.1, 1.2, 1.4, 7.4, DGAInfinity §§1.2, 1.3, 5.5, SchemeAndStackFoundations §§1.17, 1.22, 1.22a, 3.4, 5.2, 5.4, 5.8, 5.10. All exist under the headings the contracts give.

**Duplication.** Searched main and the open heads by object: the Behrend function (no hit); d-critical loci (the hits are critical points in dynamics and Morse theory); Segre classes (SchemeAndStackFoundations §5.4, vector bundles only); good moduli spaces (above); Betti descent (EtaleHomotopyTypes §5.3a, smooth quasi-projective varieties only, which is why §5.4 is added). No roadmap states this roadmap's objects.

Overlap check: read WeakStabilityConditions, BridgelandStability, VirtualFundamentalClass, VirtualFundamentalClassPartII, AlgebraicGromovWittenTheory; tilts at a torsion pair and slicings are owned by BridgelandStability (§§7.1–7.2, §0.1) and cited by 5.2, 5.4 and 10.4; the intrinsic normal cone by VirtualFundamentalClass §5.3 and cited by 1.1; WeakStabilityConditions owns weak stability conditions and their abstract tilt and names tilt stability on varieties only as the subject of roadmaps it plans, so the tilt slope of 5.2 has no second owner; nothing else shared.

**Organisation.** The layers are the roadmap's own and none is named after a source. KS08 has the largest share of the locators; its chapters 3–6 and the sections 10.1–10.4 come in the same order inside one layer with different scope (10.2 rests on DL01 and takes from KS08 §4.3 the formal germs only; 10.4 draws on KS08 §§2.2, 3.4, 4.1, 4.2, 4.3, 4.5, 5.1, 6.2 and 6.4), and the Needs lines force 10.1 first and 10.4 last.

Downstream use: DT perverse sheaf of an oriented d-critical locus (3.3; first consumer line), 7 clauses: oriented d-critical locus → 2.2, 2.4; perverse sheaf and duality → MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 (§1.6 for analytic spaces); `PV`, `σ`, `τ` → 3.2; `Q_(R,U,f,i)` → 2.4; twist → 3.1; `ω` → 3.3; compatibility → `P_Φ`, `Λ_Φ` of 2.4 and `Θ_Φ` of 3.3.

Downstream use: Joyce's vertex algebra of a smooth projective X (9.2; first consumer line, Virasoro constraints), 7 clauses: `M_X`, Σ, ρ → 4.4; components and class D → 4.5; homology and Chern classes → 4.5 with CharacteristicClasses C3.2; graded vertex algebra → 9.1; the form χ → 4.4 (rank of Ext); the complex `E• = Ext^∨` → 4.4 with 9.2; `Y`, the vacuum and `e^(zD)` → 9.2 (with the sign of `t_j` as in N01).

Downstream use: motivic DT invariant `A^mot_V` (10.4; third consumer line), 9 clauses: category and `W^min_E` → 10.1; `MF(E)` → 10.2; orientation data and `Q_E` → 10.3; motivic functions, integral, `D̄^μ` and `C_(V,Log)` → 10.4; `Mot^coh` → MotivesAndAlgebraicCycles §§1.7, 2.3; quantum torus → `twistedMonoidAlgebra` with ScatteringDiagrams §4.3; stability structure and phases → BridgelandStability §§0.1, 3.1.

Source independence: 17 passages compared with 13 sources (BEH09, JS12, JOY15, BBBJ15, BBDJS15, TV07, JOY21, BLM24, PT09, JOY07A, DHSMB, LW15, MR24), none shared beyond formulas, standard names and lists of hypotheses that can be written in one way (the longest common run is the chart conditions of BBBJ15 Proposition 4.5, about a dozen tokens, mostly formulas); largest share KS08, 40 of 354 locators; contents compared with KS08 (chapters 3–6 against 10.1–10.4): independent.

Research link: the definitions are those in which Brav–Bussi–Dupont–Joyce–Szendrői (2015) state the DT perverse sheaf, Joyce–Song and Kontsevich–Soibelman (2008) their invariants, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) the BPS sheaves, and Joyce (2021) with Bojko–Lim–Moreira (2024) the vertex algebras; rests on the README and the sources read.

## Not verifiable

- The elaboration of a Lean file: there is none at the design stage, and this lane does not elaborate.
- The planned supplier sections are written at the package stage and were reviewed here only as the contracts state them.
- The claim of 4.5 that the proof of DM20 Propositions 2.16–2.17 applies to every perverse sheaf: I did not reread that proof this round and rely on the earlier rounds' reading and on the recomputed Check on `[𝔸¹/𝔾_m]`.
- Ownership against open pull requests was checked through the search of their READMEs at the indexed heads and by reading the open roadmaps named in the overlap line, not by reading each folder.

## Source issues

- **Misprint** in DHSMB at §3.5.2, item (2), p. 17: the source says the Serre relation with exponent 1 − a_(m,n) is set for all n when a_(m,m) = 2; it should exclude n = m, where the exponent is −1; affects nothing.
- **Misprint** in DHSMB at §3.5.1, p. 16: the source says a_(m,n) ≤ 0 whenever a_(m,m) = 2; it should require m ≠ n, as its §3.2 does, since a_(m,m) = 2 is positive; affects nothing.
- **Gap** in JOY21 at (2.2)–(2.3), pp. 29–30: the source says the generators of the homology of the classifying stack are the classes of projective spaces; it should say how the weight-one line bundle of Assumption 4.4 (f) pairs with them; affects a stated result.

## For the human reviewers

- Scope: the roadmap states definitions from 39 arXiv texts, most published in refereed journals (the README's references), and proves only the pushforward statement of 7.2. Whether a dictionary of this breadth is one roadmap is a human's call.
- Scope: the four headline statements of the overview are computed values of the definitions; at the package stage such statements count as padding in a Lean file, so that file may state little.
- Licence: DHSM, DHSMB (arXiv:2212.07668, arXiv:2303.12592) and JOY21 (arXiv:2111.04694) are cited in their arXiv versions with no journal reference in the README; 8.1, 8.2 and 9.2 rest on them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7615c7b35c1d2883418a00e24764ca30c8568b82", "job": "REV-DESIGN-DonaldsonThomasTheoryDictionary~13", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->

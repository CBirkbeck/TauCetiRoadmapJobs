<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35735#issuecomment-7778249580 -->
Review (claude) of 30b25d3

Verdict: needs_changes

**Source independence:** 20 passages compared with 14 sources (JOY06, JOY15, BUS19, BBDJS15, BBBJ15, DAV24, GRO19, JS12, JOY21, BLM24, KS08, MSY25, ALP13, DHSMB), none shared beyond formulas, standard names and lists of data of a definition that can be written in one way (the longest common run, seven words, is in the data of KS08 Definition 8); largest share KS08, 40 of 347 locators; contents compared with KS08 (chapters 3–6 against 10.1–10.4): independent.

**Research link:** the definitions are those in which Brav–Bussi–Dupont–Joyce–Szendrői (2015) state the DT perverse sheaf, Joyce–Song and Kontsevich–Soibelman (2008) their invariants, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) the BPS sheaves, and Joyce (2021) the vertex algebras; rests on the README and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) In 2.5 an L-chart does not determine its function f, so two L-charts of the same Lagrangian intersection give different sections

   An implementer who states 2.5 as written gets a definition under which Bussi's structure does not exist: the bullet "Bussi's structure" (line 424) defines `s_(L,M)` as the d-critical structure for which every L-chart is a critical chart, and the bullet "L-charts" (line 421) admits charts that contradict each other. An L-chart is `(X ∩ V, L ∩ V, f, inclusion)` "with a symplectomorphism of (V, ω|_V) onto an open subset of (T^*L, ω_L) carrying L ∩ V to the zero section and M ∩ V to the graph of df". Nothing says that the symplectomorphism restricts on `L ∩ V` to the zero-section embedding of `L ∩ V ⊆ L`.

   Take the setting of the last Check of 2.5: `S = ℂ²`, `ω = dx ∧ dy`, `L = {y = 0}`, `M = {y = x²}`, `V = S`, and `T^*ℂ` with coordinates `(u, v)` and `ω_L = du ∧ dv`. The identity is a symplectomorphism carrying M to the graph of `d(x³/3)`, so the chart `(X, L, x³/3, inclusion)` gives `s = x³/3 + (x⁴)`. The map `Ψ(x, y) = (2x, y/2)` has `Ψ^*(du ∧ dv) = d(2x) ∧ d(y/2) = dx ∧ dy`, carries L onto the zero section, and carries `(x, x²)` to `(2x, x²/2) = (u, u²/8)`, the graph of `d(u³/24)`. So `(X, L, x³/24, inclusion)` is an L-chart in the sense of the bullet as well: `Crit(x³/24) = Spec ℂ[x]/(x²) = X`, and it gives `s = x³/24 + (x⁴)`. By the first Check of 2.1, `S⁰_X(X) = ℂ·x³`, so the two sections differ and no s makes both charts critical. In BUS19 §2 (p. 14; BUS19 lines 692–697) the chart comes from a polarization `π : S → E ≅ L`, and the identification "identifies L ⊂ S with the zero section": the restriction to L is the identity there, which is what the bullet lost. This is the same kind of slip as the sign of `ω_L` repaired two rounds ago, with a factor in place of a sign.

   The smallest change is one clause and one Check. In the bullet "L-charts", read "carrying L ∩ V to the zero section by the zero-section embedding of L ∩ V ⊆ L (it restricts to the identity of L ∩ V)". Then `Ψ` above is excluded, since `Ψ|_L` is `x ↦ 2x`, and the identity still gives `x³/3 + (x⁴)`; a symplectomorphism that is the identity on L and carries M to a graph is a polarization transverse to L and M, so BUS19 Theorem 3.1 with §3.2 applies to every chart that remains. The instance `Ψ` is the negative-control Check ("the identification of L with the zero section matters"). The entry of the plan for 2.5 carries the same sentence.

**Summary.** The finding and the two small corrections of the ninth round are repaired, and the new hypothesis of 8.2 and the new data of 10.3 survive recomputation and a reading of the sources. Changes are still needed for one finding (P2), in a passage of 2.5 that the earlier rounds did not test: an L-chart is defined through any symplectomorphism that carries L to the zero section, and two such symplectomorphisms give different sections, so the structure "for which every L-chart is a critical chart" does not exist as written. There is one small correction and no format note.

## C01 — 0.2 states the Euler obstruction over any algebraically closed field of characteristic 0 and cites only a source that works over ℂ

0.2 (line 142) takes K algebraically closed of characteristic 0 and cites BEH09 §1.2, eq. (3), p. 8, for the formula and for "Eu is an isomorphism of groups". BEH09 works over ℂ throughout (its conventions, p. 5; BEH09 line 201). The statement at the generality of 0.2 is in a source the roadmap already uses in 1.1: JS12 Definition 4.1 (p. 36; JS12 lines 1730–1735) gives the isomorphism `Eu : Z_*(X) → CF_ℤ(X)` and the Nash blow-up formula over every algebraically closed field of characteristic 0, by Kennedy's algebraic definition. Adding "JS12 Definition 4.1, p. 36" to the locators of 0.2, and 0.2 to the sections JS12 is recorded for in the manifest, makes the citation cover the statement.

## Questions for the author

- 4.5, bullet "Atlases" (line 836): the planned EtaleHomotopyTypes §5.4 states descent for a smooth surjection `U → V` of schemes. The bullet uses more: that Blanc's colimit over affines mapping to the stack 𝔛 is the realisation of the Čech nerve of an atlas. Is the passage from schemes to 𝔛 (the realisation inverts the map from the colimit of the Čech nerve of prestacks to 𝔛) meant to be part of §5.4, or a step of 4.5? I did not derive it and so raise no remark.

## Verified sound

**The ninth round's remarks, one by one.**

- F01 (8.2, generators when cl is not injective), repaired: "Assume also that cl maps Σ_A into Φ⁺_(K(A)), as it does when cl is injective. Then cl maps Φ⁺_A into Φ⁺_(K(A)), every component over a class in Σ_(K(A)) lies in Σ_A, and over a real m ∈ Φ⁺_(K(A)) lies a single component, a point, as 8.1 requires (Checks)", with the Check that derives the three consequences and the three-vertex quiver as negative control. I recomputed each step (table). The totally negative bullet now reads "By the assumption on cl, Σ_A = cl⁻¹(Σ_(K(A))), so these generators are the IC(M_(A,a)), a ∈ Σ_A, of DHSM §1.2.5".
- C01 (2.5, exterior derivative), repaired: the Needs line cites "ComplexKahlerGeometry §1.3 (the exterior derivative of type forms and their pullback along holomorphic maps), §2.5 (the sheaves of holomorphic p-forms)"; both sections read on main, and the Dependencies of Layer 2 and the supplier contracts carry the entry.
- C02 (10.3, equivariance and the isomorphisms as data), repaired: "GL(N_i)-equivariant on each Y_i, with a GL(N_i)-equivariant isomorphism (√D)^⊗2 ≅ D, together with equivariant isomorphisms √D_E ≅ √D_(E₁) ⊗ √D_(E₂) ⊗ sdet Ext^•(E₁, E₂) on the stack of extensions, given as part of the data, whose squares … are the extension isomorphisms". KS08 §5.2 and Definition 15 (p. 81; KS08 lines 2998–3027) read: the triangle `E₁ → E₂ → E₃` there is the extension `E₁ → E → E₂` here, and the exponents agree.
- The repaired patterns elsewhere. A sum over classes where components are meant: 8.2 only; 7.1 and the quiver bullet of 8.2 index by dimension vectors. A datum of a definition left out against its source: 10.1 against KS08 Definition 8 (data 1–3, axioms A1–A3: all present), 6.1 against JS12 Definitions 2.10–2.16 (all three relations present), 3.4 against BBBJ15 Definition 4.6 (cocycle condition present). An operation used with no supplier: d on forms occurs in 2.5 only. An identification left unmarked: R01.

**Dependency check** (output): `candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)`; `depcheck: 37 roadmaps, 155 edges, 0 problem(s)`. No UPWARD or CYCLE line. No open pull request changes this roadmap or drops an id it cites. QuasicoherentSheavesOnPrestacks and MinimalModelProgramDictionary are open pull requests that add new roadmap folders, earlier in the merge order; every other supplier is on main (QuiverRepresentations under `TauCetiRoadmap/RepresentationTheory/`). The five planned supplier sections keep free ids: SchemeAndStackFoundations Layer 1 ends at §1.32 and Layer 5 at §5.13, on main and at the heads of the open pull requests that change it; MixedHodgeModulesAndIrregularHodgeTheory Layer 1 ends at §1.5; EtaleHomotopyTypes Layer 5 ends at §5.3b. No other open roadmap adds a section under one of these ids.

**Counts and form.** 12 layers, 39 sections, 39 sources, all in the manifest as certified; no locator is flagged unverified. 95 cited supplier sections resolved by heading on main or at the open head. No machine path, LaTeX delimiter, gap token, extraction line number or algorithm in the README. There is no Lean file at the design stage: this lane does not elaborate, nothing was elaborated, and the padding probe does not apply yet.

**Headline statements** (overview): 1.1, 2.1, 3.2, 5.2, each recomputed (table).

**Sampled locators, read at the text this round** (15 sections).

- 0.1: JOY06 Definitions 4.1 and 4.3 (p. 12), Proposition 4.6 and 4.7 (p. 14), Definition 4.8 (pp. 14–15), Theorem 4.9 (p. 15), Definition 5.1 with (12)–(13) (pp. 19–20), Definition 5.5 (p. 22). The weight `m_φ` and the two pushforwards are as stated.
- 2.3: JOY15 Proposition 2.49 (p. 29), Corollary 2.52 and Definition 2.53 (p. 32), Example 2.55 (p. 33), Theorem 2.56 with (2.43)–(2.44) (p. 33), Definition 2.57 (p. 34); BBBJ15 Definition 3.12 (p. 25), Theorem 3.15 (p. 26).
- 2.5: BUS19 Definition 1.14 (pp. 11–12, Darboux coordinates with `dy ∧ dx`), Definition 1.15 (p. 12, `ω = Σ dx_i ∧ dy_i = −dα`), Definition 1.16 (p. 12), §2 (p. 14), Theorem 3.1 (p. 25), §3.2 (pp. 27–28); GS26 Definition 1.17 (p. 14). What they leave open is R01.
- 3.1: BBDJS15 §2.1 (p. 6), §2.2 (p. 7), Definition 2.9 (p. 10).
- 3.3: BBDJS15 (2.12) (p. 14), Theorem 3.1 (p. 26), Definition 5.2 (p. 49), Theorem 5.4 (p. 51), (5.17) (p. 52).
- 3.4: BBBJ15 Definition 3.16 with (3.13) and Lemma 3.17 (pp. 27–28), Theorem 4.2 (p. 34), Proposition 4.3 (b) with (4.2) (p. 35), Proposition 4.5 with (4.5)–(4.6) (p. 36), Definition 4.6 (pp. 39–40), §4.3 (a)–(c) (p. 40) and the Laszlo–Olsson comparison (p. 41), Theorem 4.8 (pp. 41–42).
- 4.5: JOY21 Definition 2.2 (p. 29); BLM24 Definition 4.1 (p. 43); DAV24 Definition 2.3 (p. 14) and §2.3.2 (p. 15); DM20 §2.2 (p. 20), Propositions 2.16 (p. 21) and 2.17 (p. 22); GRO19 Definition 4.8 (p. 15).
- 5.1: JS12 Example 3.8 (pp. 27–28: lower degree is larger); JOY07C Definitions 4.1 and 4.2 (p. 15), Definition 4.7 (p. 19), Example 4.16 (pp. 22–23), Theorem 4.20 (p. 24).
- 5.4: LIE06 Definition 2.1.1 (p. 3), Lemma 2.1.4 (p. 4), Definition 2.1.8 (p. 5), Proposition 2.1.9 (p. 6), Theorem 4.2.1 (p. 25); AHLH23 Example 7.22 (p. 65), Examples 7.25–7.26 (pp. 66–67), Theorem 7.27 (p. 67), Examples 7.28–7.29 (p. 68); ALP13 Theorem 4.16 (iv) (p. 2368), Example 8.7 (pp. 2381–2382).
- 6.1: JOY07B Definition 3.1 (p. 8), Definition 3.4 (p. 10), Definition 5.13 (p. 33), Definitions 6.7–6.8 (pp. 44–45); JS12 Definition 2.5 (p. 18), Definition 2.10 with (2.9) and Theorem 2.11 (pp. 20–21), Definition 2.13 and Proposition 2.14 (p. 21), Definitions 2.15–2.16 (pp. 22–23), Proposition 2.17 (p. 23); BRI12 Definition 3.6 (p. 11), Lemma 3.9 (p. 12), Definition 3.10 (p. 14).
- 6.3: JS12 §3.1 (p. 26: algebra stabilisers, the Lie subalgebra, the Lie algebra morphism), Proposition 3.4 (p. 26), Definition 3.10 with (3.4) (p. 28), Theorem 3.11 (p. 29); JOY07C Definition 8.1 (p. 57) with (112) (p. 58), Theorem 8.7 (p. 63); JOY07A Definition 5.5 (p. 33), Definition 5.13 (p. 37), Theorem 5.17 (p. 45).
- 9.1: JOY21 Definition 4.1 (p. 68: axioms (i)–(iii), no covariance); BLM24 Definition 3.1 (p. 31: covariance listed), Theorem 4.3 (p. 44).
- 10.1: KS08 Definitions 6 and 7 (p. 45), Definition 8 (pp. 46–47), §3.2 (from p. 48), Proposition 7 (p. 54), Corollary 2 (p. 55), Example 1 (p. 5).
- 10.4: KS08 §4.1 (p. 60), §4.2 (p. 62), Theorem 6 (p. 68), Definitions 11 and 12 (p. 74), Question 1 (p. 78), §6.2 with `D^μ`, `M^μ(Ob(C))` and the integral (pp. 92–93), Definition 17 (p. 93), Theorem 7 (p. 95), Definition 18 (p. 101), §6.4 (p. 102).
- 11.2: MSY25 §0.3.3 (p. 6), §5.3.1 (p. 48); ALP13 Theorem 6.6 (p. 2375).
- Also for the repaired 8.2: DHSMB Lemma 5.2, Proposition 5.3, Proposition 5.4 (1)–(4) (pp. 25–26), §6.4.3 (p. 30, with the uniqueness of `a = l·a′`). For ALP13 the printed page is the page marker plus 2347, read from the running heads; Definition 4.1 (p. 2362), Examples 8.2 and 8.4 (p. 2380), Remarks 12.2–12.3 (p. 2392), Theorem 11.5 (p. 2388), Theorem 13.6 and Remark 13.7 (p. 2400) carry the pages the README gives.

**Adversarial table** (values computed by me).

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| 2.5 L-charts | `ℂ²`, `L = {y=0}`, `M = {y=x²}`; `Ψ(x,y) = (2x, y/2)` | `Ψ^*(du∧dv) = dx∧dy`; `Ψ(M) = {v = u²/8}`, `f = u³/24`; identity: `f = x³/3`; `S⁰_X(X) = ℂ·x³` | two L-charts, two sections | R01 |
| 2.5 with the repair | same | `Ψ|_L = (x ↦ 2x) ≠ id`: excluded; identity kept | one section `x³/3 + (x⁴)` | R01 |
| 2.5 sign Check | `dx∧dy` against `dy∧dx` | `f = x³/3` against `−x³/3` | distinct | none |
| 0.1 | `[Spec K/μ₂] → pt`; `B𝔾_m → pt`; `⊔_ℕ pt → pt` | `m_φ = 1/2`, `CF^stk(1) = 1/2`, `CF^na(1) = 1`; `χ(Ker) = χ(𝔾_m) = 0`; pullback of 1 not constructible | ok | none |
| 0.1 pullback on LCF | D constructible, level set | `D ∩ φ_*⁻¹(f⁻¹(c)) = pr(Γ ∩ (D × (f⁻¹(c) ∩ φ_*(D))))`, constructible by Proposition 4.6 | ok | none |
| 0.2 | cusp; node; base field | `μ⁻¹(0) = Spec K[t]/(t²)`, degree 2; `1 + 1 = 2`; BEH09 over ℂ, JS12 Definition 4.1 over K | statement true, citation short | C01 |
| 1.1 (headline) | fat point; node; `B𝔾_m` | `c = 2[0]`, `ν = 2 = (−1)(1−3)`; `c = −[L₁]−[L₂]`, `ν(0) = −2`; `(−1)¹·1 = −1` | ok | none |
| 2.1 (headline) | `K[x]/(x²)`; `𝔸¹`, char p | `d(a+bx+cx²+ex³) ≡ (b+2cx)dx`: `b = c = 0`; `d(x^p) = 0`, `S⁰ = 0` | ok | none |
| 2.3, 2.4 | `B𝔾_m`, `s = 0` | pullback formula `(Λ¹𝔤^∨)^⊗(−2) = 𝔤^⊗2`; `κ`: `(Λ¹𝔤)^⊗2` | agree | none |
| 3.1 | `ℂ^×`, `z ↦ z²` | `H⁰(L_Q) = 0`, `H⁰(ℚ) = ℚ` | twist not trivial | none |
| 3.2 (headline) | `f = 0`; `Σz_i²`; `x³` | `pφ₀ = id`, `τ = (−1)^(dim U)`; `M = (−1)ⁿ`, `τ = 1`; stalk `χ = (−1)ⁿ(1 − χ(MF)) = 2` | ok | none |
| 3.3 | smooth X stabilised by `z²`; `z ↦ −z` | `τ = (−1)ⁿ·1` both ways; `−1` on `PV` and on `dz`: product `+1` | consistent | none |
| 3.4 | `B𝔾_m`, `K^(1/2) = 𝔤` | on pt: `𝔤 ⊗ 𝔤^∨ = O`; its square `= t^*K ⊗ (ΛT^*)^⊗2` | ok | none |
| 4.2 | `1 → 2`; char 2, `Sym²` | `−χ_Q(e,d) = 1`, `dim p = χ_Q(d,e)`; `θ(e) ≤ 0 ⇔ Ξ(e) ≤ Ξ(d)`; `β = 1`, `α = 1`, `α = β = 0` | ok | none |
| 4.5 | `BG`; `pt → B𝔾_m`; `𝔸¹ × B𝔾_m` | `H^BM_n = H^(−n−2 dim G)`; class in degree −2 goes to `[pt]`, `n ≤ −4` killed (`H^BM_k(ℂ^M∖0) = 0`, k even `< 2M`); `ℋ^(2j+1) = ℚ[1]` | ok | none |
| 5.1 | `O_C ⊕ O_p`; L on a curve; order | degree 0 above degree 1; `χ(F(n)) < χ(L(n))`; JS12: `deg p > deg p′ ⇒ p ≤ p′` | ok | none |
| 5.2 (headline) | `ω = αH`, `B = bH`; `O(nH)` | both sides `(ch₂H − b ch₁H² + (b²/2 − α²/6)ch₀H³)/(α(ch₁H² − b ch₀H³))` iff `b² − w = b²/2 − α²/6`; `(n²/2 − w)/(n − b)` | one w | none |
| 5.3, 5.4 | `O_S`, `k(x)`; curve, `Z = −deg + i·rk` | `−2, −1, 0` against `χ = 2, 1, 0`; torsion has phase 1 | ok | none |
| 6.1 | `BGL₂`; `pt → B𝔾_m` | `μ₂(T∖Δ) = 1`: `½[BT]`; `μ₁(Δ) = 1`, `μ₁(T∖Δ) = −1`: `[BGL₂] − ½[BT]`; `χ^na = 1` and `0` | ok | none |
| 6.3 | `ε̄^(2)` in `SF(𝔐)` and `K(St/𝔐)` | `Π^vi_1[BB] = [BB] − [BT]`, terms `½[BT]` cancel; `(1−𝕃)[BGL₂] = −1/(𝕃(𝕃−1)(𝕃+1))` | fixed; pole of order 1 | none |
| 6.4 | bracket; point class | `a(b−c)+b(c−a)+c(a−b) = 0`; `ν_X ≡ −1`, `DT̄ = −χ(X)` | ok | none |
| 7.1, 7.2 | degrees; `L_1 * L_(−1)`; `x³/3 − x` | `k = k₁+k₂+χ(γ₂,γ₁)−χ(γ₁,γ₂)`; `RΓ(ℙ¹, O(−2)) = ℂ[−1]`; values `∓2/3`, zeros `0, ±√3`, `W(1)+W(−1) = 0` | ok | none |
| 8.1 | A₂ form; `−2mn`; zero form | `2−2 ≯ 0+0`; difference `≥ 2(s−1)²`; `2 ≯ 2s` | ok | none |
| 8.2 hypothesis | three-vertex `Π_Q`, `cl(i,j,k) = (i+k, j+k)`; two loops, `cl(i,j) = i+2j` | radical `e₃−e₁−e₂`: `0, 0, 0`; `cl(e₃) = f₁+f₂`: `8 > 4+4` fails; `{1, 2} ⊆ ℕ_(≥1)` | first excluded, second admitted | none |
| 8.2 consequences | `a ≠ 0`; `cl(a) ∈ Σ_K`; isotropic `a′`; real m | sum of nonzero classes nonzero; `p(a) = p(m)`, decompositions map to decompositions; `cl(l·a′) = l·l′·m′`; `(a,b) = −ext¹ ≤ 0` against 2 | all hold | none |
| 8.2 totally negative | `(m,n) ≤ −1` | `p(m) − Σp(m_j) ≥ (s−1)(s−2)`: `e₁+e₂ ∉ Σ` when `(e₁,e₂) = −1`; `Σ_A ⊆ cl⁻¹(Σ_K) ⊆ Σ_A` | generators are DHSM's | none |
| 9.1 | `k[x]`, `D(xⁿ) = x^(n+1)` | Joyce's (i)–(iii) hold; `D(x²) − x·Dx = 0` against `Dx·x = x³` | covariance independent | none |
| 10.2, 10.4 | `x²`; `xy` | `Z = [μ₂]u/(1−u)`, `S = [μ₂]`; `(n−1)(𝕃−1)𝕃^(−n)`, `Σ(n−1)uⁿ = u²/(1−u)² → 1`, `MF₀ = 1 − 𝕃`; fibre product gives `(1−[μ₂])² = 1` | convolution needed | none |
| 10.3 | triangle of KS08; two data | `D_E ≅ D_(E₁)⊗D_(E₂)⊗sdet^⊗2` both sides; `L = √D′⊗√D⁻¹`, sdet cancels | ok | none |
| 10.4 examples | one spherical; two orthogonal | `𝕃^(n²/2)/[GL(n)]`; `𝕃/(𝕃−1)² = (𝕃^(1/2)/(𝕃−1))²` | ok | none |
| 11.2, 11.3 | `O_C^(⊕2)`; ideal sheaves; pairs | `Fitt₀ = (f²) = Ann²`; `(−1)¹(−D·β) = D·β`; `(−1)^(k+1)(−1) = (−1)^k` | ok | none |

**Library declarations opened at the pin.** `TauCeti.twistedMonoidAlgebra` (`TauCeti/Algebra/MonoidAlgebra/Twisted/Basic.lean`), `TauCeti.PathAlgebra.cyclicDerivative` (`TauCeti/RepresentationTheory/Quiver/PathAlgebra/Cyclic/Derivative.lean`), `TauCeti.AlgebraicGeometry.isFlasque_tilde_of_injective` (`TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Flasque.lean`), `AlgebraicGeometry.Scheme.Hom.isFinitePresentation_higherDirectImage_of_isProper` (`TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Proper.lean`), `AlgebraicGeometry.Scheme.Modules.fittingIdeal` (`TauCeti/AlgebraicGeometry/Modules/FittingIdeal/Basic.lean`), `TauCeti.fittingIdeal` (`TauCeti/RingTheory/FittingIdeal/Basic.lean`), `TauCeti.ComplexAnalyticSpace` (`TauCeti/Geometry/ComplexAnalyticSpace/Basic.lean`), `FreeLieAlgebra` (`Mathlib/Algebra/Lie/Free.lean`), `KaehlerDifferential` (`Mathlib/RingTheory/Kaehler/Basic.lean`), `DerivedCategory` (`Mathlib/Algebra/Homology/DerivedCategory/Basic.lean`), `TopCat.toSSet` (`Mathlib/AlgebraicTopology/SingularSet.lean`). All exist.

**Supplier citations of the sections the last repair changed** (2.5, 8.2, 10.3), resolved on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 | ComplexManifolds §§7.1–7.5 | yes | yes, §7.5 read: holomorphic cotangent and canonical bundles | — |
| 2.5 | ComplexKahlerGeometry §1.3 | yes | yes, read: type calculus, d by bidegree, pullback along pseudoholomorphic maps | new |
| 2.5 | ComplexKahlerGeometry §2.5 | yes | yes, read: the sheaves `Ω^p` | new |
| 2.5 | ComplexComparisonPartII §C-1.1 | yes | yes, heading (analytic local models) | — |
| 8.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes | yes, heading (middle perverse sheaves) | — |
| 8.2 | SchemeAndStackFoundations §1.33 | planned section, id free | as the contract states it | — |
| 10.3 | AlgebraicVectorBundles §§3.1–3.2 | yes | yes, headings (powers; the determinant of an extension) | — |

Of the other suppliers I read SchemeAndStackFoundations §1.22a (it has *QCoh.flatBaseChange*, used by 7.2) and §2.11 (`H¹_fppf(X, μ_n)` as pairs of a line bundle and a trivialisation of its n-th power, used by 2.4 and 3.1), QuasicoherentSheavesOnPrestacks §7.4 (parts (a)–(d), used by 7.2) and MinimalModelProgramDictionary §7.3 (`p_H = χ/r`, used by the agreement Check of 5.1).

**Duplication.** Searched main and the open heads by object: Behrend function, Euler obstruction (the hits are obstruction classes of bundles in CharacteristicClasses, another notion), d-critical loci, stack functions, BPS sheaves, cohomological Hall algebras, Mukai vectors, tilt stability, stable pairs, motivic Milnor fibres, Segre classes, good moduli spaces. No roadmap states this roadmap's objects; the pinned Tau Ceti has none of them. SchemeAndStackFoundations §5.4 has Segre classes of vector bundles only. Good moduli spaces are defined in general nowhere: WeightedBlowUps, EquivariantIntersectionTheory and AlgebraicModuliForArithmeticGeometry use the notion for tame or diagonalizable quotients and cite Alper.

Overlap check: read BridgelandStability, VirtualFundamentalClass, VirtualFundamentalClassPartII, AlgebraicGromovWittenTheory, Modality, MinimalModelProgramDictionary; tilts, slicings and the support property are owned by BridgelandStability and cited by 5.2, 5.4 and 10.4; the intrinsic normal cone by VirtualFundamentalClass §5.3 and cited by 1.1; Gieseker stability of torsion-free sheaves by MinimalModelProgramDictionary §7.3 and cited by 5.1; nothing else shared.

**Organisation.** The layers are the roadmap's own and none is named after a source. KS08 has the largest share of the locators. Its chapters 3–6 and the sections 10.1–10.4 come in the same order inside one layer, with different scope: 10.2 rests on DL01 and takes from KS08 §4.3 the formal germs only, and 10.4 draws on KS08 §§2.2, 3.4, 4.1–4.5, 5.1 and 6.2. The Needs lines force 10.1 first and 10.4 last.

Downstream use: DT perverse sheaf of an oriented d-critical locus (3.3; first consumer line), 7 clauses: oriented d-critical locus → 2.2, 2.4; perverse sheaf and duality → MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3; `PV`, `σ`, `τ` → 3.2; `Q_(R,U,f,i)` → 2.4; twist → 3.1; `ω` → 3.3; compatibility → `P_Φ`, `Λ_Φ` of 2.4 and `Θ_Φ` of 3.3. For a Lagrangian intersection the first clause rests on 2.5, where the structure is not determined as written (R01).

Downstream use: BPS Lie algebra sheaf of a 2-Calabi–Yau category (8.2; first consumer line), 6 clauses: A with its assumptions and the assumption on cl → 8.2 with 4.1; good moduli space → planned SchemeAndStackFoundations §1.33; roots and Cartan matrix → 8.1; `IC` → MixedHodgeModulesAndIrregularHodgeTheory §1.3; half Kac–Moody object → 8.1; generators `G_A` → 8.2.

Downstream use: motivic DT invariant `A^mot_V` (10.4; third consumer line), 9 clauses: ind-constructible 3CY category → 10.1; `W^min_E` → 10.1; `MF(E)` → 10.2; orientation data and `Q_E` → 10.3; `M^μ(Ob(C))` and the integral → 10.4; `D̄^μ` → 10.4 with MotivesAndAlgebraicCycles §§1.7, 2.3; quantum torus → `TauCeti.twistedMonoidAlgebra`, ScatteringDiagrams §4.3; `C_(V,Log)` → 10.4 with BridgelandStability §0.1; strict sectors and the support property → BridgelandStability §3.1.

Source independence: 20 passages compared with 14 sources (JOY06, JOY15, BUS19, BBDJS15, BBBJ15, DAV24, GRO19, JS12, JOY21, BLM24, KS08, MSY25, ALP13, DHSMB), none shared beyond formulas, standard names and lists of data of a definition that can be written in one way (the longest common run, seven words, is in the data of KS08 Definition 8); largest share KS08, 40 of 347 locators; contents compared with KS08 (chapters 3–6 against 10.1–10.4): independent.

Research link: the definitions are those in which Brav–Bussi–Dupont–Joyce–Szendrői (2015) state the DT perverse sheaf, Joyce–Song and Kontsevich–Soibelman (2008) their invariants, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) the BPS sheaves, and Joyce (2021) the vertex algebras; rests on the README and the sources read.

## Not verifiable

- The elaboration of a Lean file: there is none at the design stage, and this lane does not elaborate.
- Printed page numbers were read from the versions the manifest records; for the arXiv texts the pages carry their own numbers, for ALP13 the journal's.
- That every symplectomorphism admitted after the repair of R01 comes from a polarization in the sense of BUS19 §2 rests on my reading of that section; I did not check the proof of BUS19 Theorem 3.1.
- For the sections outside this round's and the two previous rounds' samples (2.4, 4.4, 9.2, 11.1, 11.3) I recomputed the Checks while reading the whole text and rely on the earlier rounds for their locators.
- The planned supplier sections are written at the package stage and were reviewed here only as the contracts state them (see the question on 4.5).
- Ownership against open pull requests was checked through the search of their READMEs at the indexed heads, and by reading QuasicoherentSheavesOnPrestacks §7.4 and MinimalModelProgramDictionary §7.3.

## Source issues

- **Error** in DHSMB at §6.4.3, p. 30: the source says the generators sum over the simple positive roots of A, then over those of K(A); it should be the first sum throughout, or cl should preserve simple positive roots; affects a stated result.

## For the human reviewers

- Scope: the roadmap states definitions from 39 arXiv texts, most published in refereed journals (the README's references), and proves only the pushforward statement of 7.2. Whether a dictionary of this breadth is one roadmap is a human's call.
- Scope: the four headline statements of the overview are computed values of the definitions; at the package stage such statements count as padding in a Lean file, so that file may state little.
- Licence: DHSM, DHSMB (arXiv:2212.07668, arXiv:2303.12592) and JOY21 (arXiv:2111.04694) are cited in their arXiv versions with no journal reference in the README; 8.1, 8.2 and 9.2 rest on them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "30b25d33239b2df17eda644f0e8f8988c1eb0579", "job": "REV-DESIGN-DonaldsonThomasTheoryDictionary~10", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->

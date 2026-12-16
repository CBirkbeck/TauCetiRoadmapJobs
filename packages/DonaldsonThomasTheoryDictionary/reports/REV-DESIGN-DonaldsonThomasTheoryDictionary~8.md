<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35735#issuecomment-7772677875 -->
Review (claude) of 4841a3b

Verdict: needs_changes

**Source independence:** 16 passages compared with 13 sources (JOY06, JOY15, BUS19, DM20, JS12, BMT14, FT24, BM14, DHSMB, JOY21, BLM24, KS08, MSY25), none shared beyond formulas, standard names and definitions that can be written in one way; largest share KS08, about 40 of about 320 locators; contents compared with KS08 (§6.2 Steps 1–5 against 10.4): independent.

**Research link:** the definitions are those in which Brav–Bussi–Dupont–Joyce–Szendrői (2015) state the DT perverse sheaf, Joyce–Song and Kontsevich–Soibelman (2008) their invariants, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) the BPS sheaves, and Joyce (2021) the vertex algebras; rests on the README and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) 2.5 determines the d-critical structure of a Lagrangian intersection only up to sign, because the symplectic form of `T^*L` is never fixed

   Two implementers of 2.5 can produce different sections `s_(L,M)` for the same `(S, ω, L, M)`, and every later use of an oriented Lagrangian intersection (its critical charts, hence its DT perverse sheaf in 3.3) inherits the choice. In the bullet "L-charts" of 2.5 (line 417) an L-chart is given by "a symplectomorphism of V onto an open subset of T^*L" carrying L to the zero section and M to the graph of df, and "Bussi's structure" is the s for which every L-chart is a critical chart. The first bullet of 2.5 defines a complex symplectic manifold, but nothing in 2.5, in the Conventions or in the cited ComplexManifolds §§7.1–7.5 (which construct the holomorphic cotangent bundle only) says which 2-form `T^*L` carries: `Σ dx_i ∧ dy_i` or `Σ dy_i ∧ dx_i` in cotangent coordinates.

   The two give different objects. Take `S = ℂ²` with `ω = dx ∧ dy`, `L = {y = 0}`, `M = {y = x²}`, so `X = Spec ℂ[x]/(x²)`. If `T^*ℂ` (base q, fibre p) carries `dq ∧ dp`, the symplectomorphism is `(x, y) ↦ (x, y)`, M is the graph of `d(x³/3)` and `s = x³/3 + (x⁴)`. If it carries `dp ∧ dq`, the symplectomorphism is `(x, y) ↦ (x, −y)`, M is the graph of `d(−x³/3)` and `s = −x³/3 + (x⁴)`. By the first Check of 2.1, `S⁰_X(X) = ℂ·x³`, so these are two different d-critical structures. The Checks of 2.5 do not separate them: all four take `S = T^*U` with the same unnamed form, where the identity is a symplectomorphism under either convention. The source does not settle it either: BUS19 Definition 1.14 (p. 12; BUS19 line 583) writes Darboux coordinates with `ω = Σ dy_i ∧ dx_i`, and Definition 1.15 (p. 12; BUS19 lines 591–592) writes the canonical form as `Σ dx_i ∧ dy_i = −dα`.

   The smallest change is one clause and one Check. In "L-charts", say which form is meant, for instance "T^*L with the symplectic form `Σ dx_i ∧ dy_i` in cotangent coordinates (BUS19 Definition 1.15)", and add the instance above as a Check with its value `x³/3 + (x⁴)`, noting that the opposite sign of the form gives `−x³/3 + (x⁴)`. The canonical bundle `K_L|_(X_red) ⊗ K_M|_(X_red)` and the orientation are unaffected. The plan's entry for 2.5 carries the same sentence.

**Summary.** The two findings and three small corrections of the seventh round are all repaired, and the repaired passages of 3.2, 3.4, 6.2 and 7.2 (including the new argument for the proper pushforward on quotient stacks) agree with their sources and survive recomputation. Changes are still needed for one finding (P2), in a section no earlier repair touched: 2.5 defines Bussi's d-critical structure through symplectomorphisms onto `T^*L` without saying which symplectic form `T^*L` carries, and the two standard signs give the structures `s` and `−s`. There is one small correction and no format note.

## C01 — The Check of 6.3 on `ε̄^(2)` for `Vect_K` is an identity in `K(St/𝔐)`, not in `SF(𝔐)` where `ε̄` is defined

In the fourth Check of 6.3 (line 1234), "ε̄^(2) = δ₂ − ½(1 + 𝕃)δ₂ = ½(1 − 𝕃)δ₂" uses `δ₁ * δ₁ = (1 + 𝕃)δ₂`, which the Check of 6.2 states "in K(St/𝔐)". In `SF(𝔐)`, where 6.3 places `ε̄^α(τ)`, the element is `[BGL₂ → 𝔐] − ½[BB → 𝔐]`, and `[BB → 𝔐] ≠ (1 + 𝕃)δ₂` there: the cutting relation preserves the locus of points with stabiliser B, which is one point for BB and empty for `ℙ¹ × BGL₂`. (In `SF(𝔐)` the element is still fixed by `Π^vi_1`: `Π^vi_1[BB] = [BB] − [BT]` and `Π^vi_1[BGL₂] = [BGL₂] − ½[BT]`, so the two `[BT]` terms cancel.) Add "in K(St/𝔐)" to the Check, as 6.2 does; the last line of the Examples of Layer 6 would take the same words.

## Questions for the author

- 8.2, "Generators": for m in `Φ⁺_(K(A))` the text takes `IC(M_(A,m))` or `(u_m)_*IC(M_(A,m′))` following DHSMB §1.2 (p. 4), while DHSMB §6.4.3 (p. 30) defines the generators on the components `a ∈ Φ⁺_A` and then sums over `cl⁻¹(m)`. When cl is not injective, can a component `a ∈ Σ_A` with `(a, a) = 0` have `cl(a) = l·m′` with `l ≥ 2`? Then §6.4.3 would contribute `IC(M_(A,a))` and §1.2 would not. I could not decide this from the two passages; if the two agree under the standing hypotheses, a clause saying why would help.

## Verified sound

**The seventh round's remarks, one by one.**

- F01 (3.4, comparison with Laszlo–Olsson), repaired: "Built instead from étale perverse sheaves on schemes with coefficients ℤ_ℓ, ℚ_ℓ, ℚ̄_ℓ or a ring of positive characteristic, the same category is equivalent to the perverse sheaves on X of Laszlo and Olsson … No such comparison is asserted for the rational coefficients of this layer, and none is used." Read against BBBJ15 §4.3 (p. 41; BBBJ15 lines 1840–1856) and the last paragraph of Theorem 4.8 (p. 42; lines 1893–1898).
- F02 (7.2, derived category of a quotient stack), repaired by a route of its own: "D^b(𝔛) is the full subcategory of Mathlib's `DerivedCategory` of the abelian category of quasi-coherent modules on 𝔛 (SchemeAndStackFoundations §1.22) on the bounded complexes whose cohomology objects are coherent", with the new bullet "Proper pushforward". I checked each step of that bullet: `Y_(d,e) = G_(d+e) ×^(G_(d,e)) Rep_(d,e)` is closed in `(G_(d+e)/G_(d,e)) × Rep_(d+e)`; forgetting the equivariance is exact with exact right adjoint `a_*pr^*` (a affine, pr flat), so coinduced injectives are injective and there are enough injectives; an injective quasi-coherent module on the Noetherian `Y_(d,e)` is a summand of a finite sum of pushforwards of flasque sheaves; the coinduced module is `p̃_*`-acyclic by `p̃∘a = a′∘(id × p̃)` and flat base change; coherence and the bound `Σ d_i e_i` then come from the two cited declarations. Each supplier section used states what is used (table below).
- C01 (6.2, assumptions of JOY07A Theorem 5.2), repaired: "The theorem is stated under JOY07A Assumptions 2.11 and 3.4. Assumption 2.11 … enters only its variants with coefficients Υ, Λ, which are not used here".
- C02 (3.2, duality of vanishing cycles), repaired: "the natural isomorphisms pφ_(f−c)∘𝔻_U ≅ 𝔻_(U_c)∘pφ_(f−c), with U_c = f⁻¹(c) (BBDJS15 Theorem 2.11 (iv), cited)".
- C03 (3.4, gluing maps and induced orientation), repaired: "(T, t^⋆s) carries the orientation t_red^*(K^(1/2)) ⊗ (Λ^top T^*_(T/X))|_(T_red) … it assigns the isomorphism Δ_φ : φ^*[d](P(U, u)) ≅ P(T, t) of BBBJ15 Proposition 4.5". Read against BBBJ15 Lemma 3.17 with the paragraph before it (pp. 27–28; lines 1229–1240), Proposition 4.3 (b) (p. 35; lines 1534–1538), Proposition 4.5 with (4.6)–(4.7) (p. 36; lines 1578–1602) and Theorem 4.8 (a)–(b) (p. 42; lines 1882–1892).
- The repaired patterns elsewhere. A category of sheaves on a stack taken from a section about schemes: 4.4 and 11.1 cite SchemeAndStackFoundations §2.18 for schemes only, and 4.5 defines its own pushforward on approximations; none further. A source's hypothesis dropped in the restatement: looked for in every sampled section; none further. A convention left open is how R01 was found; the other sign conventions of the sample (Hall products, Gieseker order, tilt slopes, Mukai pairing, twisted monodromy) each have a computed witness, recomputed below.

**Dependency check** (output): `candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)`; `depcheck: 38 roadmaps, 156 edges, 0 problem(s)`. No UPWARD or CYCLE line. Every cited roadmap is on main except QuasicoherentSheavesOnPrestacks and MinimalModelProgramDictionary, open pull requests adding new roadmaps, earlier in the merge order. No cited id is dropped by an open pull request and none changes this roadmap. The five planned supplier sections keep free ids on main: SchemeAndStackFoundations Layer 1 ends at §1.32 and Layer 5 at §5.13, MixedHodgeModulesAndIrregularHodgeTheory Layer 1 at §1.5, EtaleHomotopyTypes Layer 5 at §5.3b.

**Counts and form.** 12 layers, 39 sections, 39 sources, all in the manifest; no locator is flagged unverified. No machine path, LaTeX delimiter, gap token, extraction line number or algorithm in the README or the plan. There is no Lean file at the design stage: this lane does not elaborate, nothing was elaborated, and the padding probe does not apply yet.

**Headline statements** (overview): 1.1, 2.1, 3.2, 5.2, all recomputed in the table.

**Sampled locators, read at the text this round** (15 sections).

- 0.1: JOY06 Definitions 4.1 and 4.3 (p. 12), Propositions 4.6 and 4.7 (p. 14), Definition 4.8 (pp. 14–15), Theorem 4.9 (p. 15), Definition 5.1 with (12)–(13) (pp. 19–20), Definition 5.5 (p. 22).
- 2.1, 2.2, 2.3: JOY15 conventions (p. 6), Theorem 2.1 (pp. 7–9), Definition 2.5 (p. 11), Proposition 2.8 (p. 12), Definition 2.18 (p. 16), Corollary 2.52 and Definition 2.53 (p. 32), Proposition 2.54 and Example 2.55 (pp. 32–33).
- 2.5: BUS19 Definitions 1.14–1.16 (pp. 11–12), §1.3 with Lemma 1.21 (p. 13), §2 items (a)–(b) (pp. 14–15), Theorem 3.1 (p. 25), §3.2 (pp. 27–28); GS26 Definition 1.17 (p. 14). What they leave open is R01.
- 4.5: DM20 §2.2 with Propositions 2.16 and 2.17 and their proofs (pp. 20–23).
- 5.1: JS12 Definition 3.7 and Example 3.8 (pp. 27–28); JOY07C Definitions 4.1, 4.2 (p. 15), 4.7 (p. 19), Example 4.16 (pp. 22–23), Theorem 4.20 (p. 24).
- 5.2: BMT14 §3.1 with Definition 3.1.2 (pp. 9–10), Lemma 3.2.1, (7), Definition 3.2.3 and Lemma 3.2.4 (pp. 11–12); FT24 (3)–(8) (p. 4), Definition 1.1 with (9) (p. 5).
- 5.3: BM14 §5 (pp. 17–18).
- 6.3: JS12 §3.1 with Proposition 3.4 (pp. 25–26), Definition 3.10 with (3.4)–(3.7) and Theorem 3.11 (pp. 28–29); JOY07A Definition 5.5 (p. 33), Definition 5.13 (p. 37), Theorem 5.17 (p. 45); JOY07C (112) (p. 58), Theorem 8.7 (p. 63).
- 8.1: DHSMB §3.1.1 and §3.2 (p. 14), §3.5.1 (pp. 16–17), §3.5.2 with Proposition 3.5 and Definition 3.6 (pp. 17–18).
- 8.2: DHSMB §1.2 (pp. 4–5), Assumptions 1–5 (pp. 20–21), Propositions 5.3–5.4 (pp. 25–26), Assumption 7 (p. 26), §6.4.3 (p. 30), Definition 7.15 (p. 37); DHSM §1.2.5 (p. 8); PTK3 §8.2.1 (p. 58).
- 9.1: JOY21 Definition 4.1 (p. 68); BLM24 Definition 3.1 (p. 31).
- 10.4: KS08 §3.4 (p. 59), §6.2 Steps 1–5 with Definition 17 and Theorem 7 (pp. 92–95), §6.4 (pp. 102–103).
- 11.2: MSY25 §0.3.3 (p. 6), §5.3.1 (p. 48).
- Repaired passages: BBBJ15 at the places listed above.

Every locator opened carries the page the README gives; one starts a page earlier than cited and is harmless (JOY07C Definition 8.1 begins on p. 57, its formula (112), which the README cites, is on p. 58).

**Adversarial table** (values computed by me).

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| 2.5 Bussi's structure | `(ℂ², dx∧dy)`, `L = {y=0}`, `M = {y=x²}`; form `dq∧dp` against `dp∧dq` on `T^*ℂ` | `(x,y)↦(x,y)`, `f = x³/3`; `(x,y)↦(x,−y)`, `f = −x³/3`; `S⁰_X(X) = ℂ·x³` | two different s | R01 |
| 2.5 Checks | `L = M`; L, M transverse | `f = 0`, `K = K_L^⊗2`; f Morse, X reduced points | ok under either sign | none |
| 0.1 stack pushforward | `[Spec K/μ₂] → Spec K`; `B𝔾_m → Spec K` | `χ(pt)/χ(μ₂) = 1/2`; `χ(𝔾_m) = 0`, undefined | ok | none |
| 0.1 pullback | `⊔_ℕ Spec K → Spec K` | 1 pulls back to 1 on an infinite set: in LCF, not CF | finite type needed | none |
| 1.1 (headline) | fat point; node | `c = 2[0]`, `ν = 2 = (−1)(1−3)`; `c = −[L₁]−[L₂]`, `ν(0) = −2` | ok | none |
| 2.1 (headline) | `K[x]/(x²)`; `𝔸¹`, char p | `d(a+bx+cx²+ex³) ≡ (b+2cx)dx`: `b = c = 0`; `d(x^p) = 0`, `S⁰ = 0` | ok; JOY15's splitting fails in char p | none |
| 2.2 | `K[x,y]/(x,y)²` in `U` of dimension n | `dim I/𝔪I = (n−2)+3 = n+1 > n` | not d-critical | none |
| 2.3 | `T′ ×_T T_red`, `T′ → T` smooth | smooth over reduced is reduced, same points | `X_red` well defined | none |
| 3.2 (headline) | `Σ z_i²` on `ℂⁿ` | `MF ≃ S^(n−1)`, monodromy `(−1)ⁿ`, `τ = (−1)ⁿ(−1)ⁿ = 1` | ok | none |
| 3.4 orientation (repaired) | `pt → B𝔾_m`; `𝔾_m → pt → B𝔾_m` | `𝔤⊗𝔤^∨ = O`; `Λ² = 𝔤^∨⊗K`, orientation `K_(𝔾_m)`, square `K²` | Q trivial, `P = ℚ[1]` | none |
| 4.5 Borel–Moore | BG, G connected; `pt → B𝔾_m` | `H^BM_n = H^(−n−2 dim G)`; `H^BM_(n+2M)(ℙ^(M−1)) → H^BM_(n+2M+2)(ℂ^M∖0)`, nonzero only for `n = −2` | ok | none |
| 4.5 coefficients | `𝔸¹ × B𝔾_m`, `P = ℚ` | `P_N = ℚ[M][−M]`, `(p_N)_*P_N = ⊕_(j<M) ℚ[−2j]`, `ℋ^(2j+1) = ℚ_(𝔸¹)[1]` | independent of M | none |
| 5.1 | `O_C ⊕ O_p`; `O_X^2`, X integral; `ℙ¹ ⊔ pt` | τ(O_p) of degree 0 > degree 1; a rank-one subsheaf projects injectively to one factor; `O_pt ⊕ 0` destabilises | ok | none |
| 5.2 (headline) | `ω = αH`, `B = bH` | both sides `(ch₂H − b ch₁H² + (b²/2 − α²/6)ch₀H³)/(α(ch₁H² − b ch₀H³))` iff `b² − w = b²/2 − α²/6` | ok, exactly one w | none |
| 5.2 | `O(nH)`, `O_x` | `(n²/2 − w)/(n − b)`; `+∞` | ok | none |
| 5.3 | `O_S`, `k(x)` | `−2, −1, 0` against `χ = 2, 1, 0`; `−∫v^∨w = cc′ − rs′ − r′s` | ok | none |
| 6.2 (repaired) | `Vect_K` | `δ₁*δ₁ = [BB → BGL₂]`, no Υ needed | 2.11 unused | none |
| 6.3 | `Vect_K`, τ constant | `ε̄^(2) = [BGL₂] − ½[BB]`; `Π^vi_1[BB] = [BB] − [BT]`, so `Π^vi_1 ε̄ = ε̄`; in K(St): `½(1−𝕃)δ₂`, pole of order 1 | true in K(St/𝔐) | C01 |
| 7.2 proper pushforward (repaired) | one vertex, `d = e = 1` | `q^*(L_1 ⊠ L_(−1))` has weight `t₁t₂⁻¹ = (𝔤𝔩₂/𝔟)^∨`, bundle `O(−2)`, `RΓ = ℂ[−1]`; `p_*` alone gives 0; bound `Σ d_ie_i = 1` attained | derived functor needed | none |
| 7.2 acyclicity | `p̃∘a = a′∘(id × p̃)` | `R^j p̃_*(a_*pr^*J) = a′_*pr^*R^j p̃_*J = 0` for `j > 0` | ok | none |
| 8.1 roots | `ℕ²` with the A₂ form; `ℕ`, `−2mn`; `ℕ`, zero form | `(m,m) = 2` at `e₁, e₂, e₁+e₂`, `2−2 ≯ 0+0`, `Σ = {e₁,e₂}`; difference `2−2s+4Σm_im_j ≥ 2(s−1)²`; `2 ≯ 2s`, `Σ = {1}` | ok | none |
| 8.1 finiteness | partial sums of a decomposition | equal partial sums give `a ≠ 0` with `−a ∈ 𝕄`, infinite fibre over 0 | ok | none |
| 8.2 totally negative | `m = m₁ + m₂`, `(m₁,m₂) = −1` | difference `2 − 4 + 2 = 0`: m is not primitive | the text claims `Φ⁺ = Σ`, not `Σ = 𝕄∖0`: ok | none |
| 9.1 covariance | `k[x]`, `D(xⁿ) = x^(n+1)` | Joyce's three axioms hold with `N = 0`; `D(x²) − x·Dx = 0` against `Dx·x = x³` | axiom needed | none |
| 9.1 modes | `[D, Y] = ∂_z Y` | `Σ(−n−1)u_n z^(−n−2) = Σ(−n)u_(n−1)z^(−n−1)` | ok | none |
| 10.4 product | `xy` at 0 | n-th coefficient `(n−1)(𝕃−1)𝕃^(−n)`, `Z = (𝕃−1)u²/(1−u)²`, `MF₀ = 1−𝕃`; fibre product gives `(1−[μ₂])² = 1` | convolution needed | none |
| 10.4 invariant | one spherical; two orthogonal | `𝕃^(n²/2)/[GL(n)]`; `𝕃/(𝕃−1)² = (𝕃^(1/2)/(𝕃−1))²` | agrees with KS08 §6.4 and Theorem 7 | none |
| 11.2 | `O_C^(⊕2)`; lines in `ℙ²`; pure F on a surface | `Fitt₀ = (f²) = Ann²`; `χ(O_L(k)) = k+1`; depth 1, projective dimension `2 − 1 = 1` | ok | none |

**Library declarations opened at the pin.** `AlgebraicGeometry.Scheme.Hom.isFinitePresentation_higherDirectImage_of_isProper` (`TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Proper.lean`; hypotheses `IsProper f`, `IsLocallyNoetherian Y`, `M.IsFinitePresentation`), `TauCeti.AlgebraicGeometry.isFlasque_tilde_of_injective` (`TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Flasque.lean`; an instance under `IsNoetherianRing R`, `Module.Injective R M`), `DerivedCategory` (`Mathlib/Algebra/Homology/DerivedCategory/Basic.lean`), `TauCeti.twistedMonoidAlgebra` (`TauCeti/Algebra/MonoidAlgebra/Twisted/Basic.lean`), `AlgebraicGeometry.Scheme.Modules.fittingIdeal` (`TauCeti/AlgebraicGeometry/Modules/FittingIdeal/Basic.lean`), `TauCeti.fittingIdeal` (`TauCeti/RingTheory/FittingIdeal/Basic.lean`), `TopCat.toSSet` (`Mathlib/AlgebraicTopology/SingularSet.lean`). All exist under the names the README gives.

**Supplier citations of the sections the last repair changed** (3.2, 3.4, 6.2, 7.2, Scope), resolved on main and, for QuasicoherentSheavesOnPrestacks, at its open head. "Read" means I read the statement; "heading" that I confirmed the section and its title.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4 | yes | yes, §1.4 read: `pφ_f = Rφ_f[−1]`, t-exactness, monodromy | duality is now cited to BBDJS15 |
| 3.4 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes | yes, heading (six operations) | — |
| 3.4 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes, headings | — |
| 6.2 | ComplexComparisonPartII §C3.2c | yes | yes, heading | — |
| 6.2 | SchemeAndStackFoundations §4.14 | yes | yes, heading | — |
| 7.2 | SchemeAndStackFoundations §1.21 | yes | yes, heading (quotient stacks) | points as torsors |
| 7.2 | SchemeAndStackFoundations §1.22 | yes | yes, read: `Stacks.QCoh` abelian, pullback, pushforward for qcqs morphisms, presentation equivalence | — |
| 7.2 | SchemeAndStackFoundations §1.22a | yes | yes, read: *QCoh.flatBaseChange* for f qcqs and g flat | — |
| 7.2 | SchemeAndStackFoundations §2.6 | yes | yes, read: flat base change of `R^p f_*`; `proper_fibreDimension_vanishing` | — |
| 7.2 | SchemeAndStackFoundations §2.18 | yes | yes, heading | used for schemes only |
| 7.2 | QuasicoherentSheavesOnPrestacks §7.4 | yes, open head | yes, read: (b) the heart is `Stacks.QCoh([X/G])`, (d) `D⁺` of the heart for X affine | G flat affine |
| 7.2 | EnhancedDerivedSheaves E5:presentability.3 | yes | yes, heading (Verdier quotients) | — |
| 7.2 | StablePeriodicCurved §2.4, Layer 7 | yes | yes, headings | — |
| Scope | SchemeAndStackFoundations §1.22a | yes | yes, read: it constructs no higher direct images on stacks | QuasicoherentSheavesOnPrestacks §§4.2, 5.4 push forward along affine and flat schematic maps only |

The other cross-roadmap citations of the README were resolved by heading at main or the open head; none is missing.

**Duplication.** Searched main and the open heads by object: Behrend function, d-critical loci, tilt slopes on threefolds, Mukai vectors, BPS sheaves, stack functions, motivic and cohomological Hall algebras, noncommutative Hilbert schemes, Borel–Moore homology of stacks, graded vertex algebras with Koszul signs. No roadmap states them: the hits are other notions (topological Euler obstructions in CharacteristicClasses, formal vertex algebras in AffineLieAlgebras, which 9.1 cites, bibliography entries). Good moduli spaces occur on main only as a reference and in one proof of AlgebraicModuliForArithmeticGeometry; nothing defines the general notion. SchemeAndStackFoundations §5.4 has Segre classes of vector bundles only.

Overlap check: read BridgelandStability, VirtualFundamentalClass, VirtualFundamentalClassPartII, AlgebraicGromovWittenTheory, Modality, MinimalModelProgramDictionary; tilts of a torsion pair, slicings and the support property are owned by BridgelandStability and cited by 5.2, 5.4 and 10.4 (its §7.2 tilts pre-stability conditions and defines no threefold tilt slope); the intrinsic normal cone by VirtualFundamentalClass §5.3 and cited by 1.1; Gieseker stability of torsion-free sheaves by MinimalModelProgramDictionary §7.3 and cited by 5.1; nothing else shared.

**Organisation.** The layers are the roadmap's own and none is named after a source. KS08 is cited most; 10.4 takes its material from KS08 §§2.2, 3.4, 4.1–4.5, 5.1 and 6.2 in an order of its own (weight, coefficients, functions, integral, torus, invariant, against Steps 1–5 of §6.2), and the *Needs:* lines force 10.1 first and 10.4 last. No one-to-one run of layers.

Downstream use: DT perverse sheaf of an oriented d-critical locus (3.3; first consumer line), 7 clauses: oriented d-critical locus → 2.2, 2.4; perverse sheaf and duality → MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3; `PV`, `σ`, `τ` → 3.2; `Q_(R,U,f,i)` → 2.4; twist → 3.1; `ω` → 3.3; compatibility → `P_Φ`, `Λ_Φ` of 2.4 and `Θ_Φ` of 3.3. For a Lagrangian intersection the first clause rests on 2.5, where the sign is open (R01).

Downstream use: BPS sheaf of a quiver with potential and its comparison with the relative Hall algebra (8.2, 7.1; first consumer line), 7 clauses: stability and slope → 4.2; `M^(ζ-ss)_d` and `JH` → 4.2 with the planned SchemeAndStackFoundations §1.33; `Tr(W)^ζ_d` → 4.2; `IC` → MixedHodgeModulesAndIrregularHodgeTheory §1.3; the stable-point condition → 4.2; `ℋ(JH_*P^W)` → 7.1, 4.5, 3.4; the vanishing cycles → the sum over values in 8.2 and `PV` of 3.2.

Downstream use: motivic DT invariant `A^mot_V` (10.4; third consumer line), 9 clauses: ind-constructible 3CY category → 10.1; `W^min_E` → 10.1; `MF(E)` → 10.2; orientation data and `Q_E` → 10.3; `M^μ(Ob(C))` and the integral → 10.4; `D̄^μ` → 10.4 with MotivesAndAlgebraicCycles §§1.7, 2.3; quantum torus → `TauCeti.twistedMonoidAlgebra`, ScatteringDiagrams §4.3; `C_(V,Log)` → 10.4 with BridgelandStability §0.1; strict sectors and the support property → BridgelandStability §3.1.

Source independence: 16 passages compared with 13 sources (JOY06, JOY15, BUS19, DM20, JS12, BMT14, FT24, BM14, DHSMB, JOY21, BLM24, KS08, MSY25), none shared beyond formulas, standard names and definitions that can be written in one way; largest share KS08, about 40 of about 320 locators; contents compared with KS08 (§6.2 Steps 1–5 against 10.4): independent.

Research link: the definitions are those in which Brav–Bussi–Dupont–Joyce–Szendrői (2015) state the DT perverse sheaf, Joyce–Song and Kontsevich–Soibelman (2008) their invariants, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) the BPS sheaves, and Joyce (2021) the vertex algebras; rests on the README and the sources read.

## Not verifiable

- The elaboration of a Lean file: there is none at the design stage, and this lane does not elaborate.
- Printed page numbers were read from the arXiv versions the manifest records, whose pages carry their own numbers.
- For the sections outside this round's sample (0.2, 0.3, 2.4, 3.1, 3.3, 4.1–4.4, 5.4, 6.1, 6.4, 7.1, 9.2, 10.1–10.3, 11.1, 11.3) I rely on the earlier rounds' tables, whose rows carry computed values, and on the seventh round's list of places read; I recomputed only the Checks listed in the table above.
- The planned supplier sections are written at the package stage and were reviewed here only as the contracts state them; which id the section added to EtaleHomotopyTypes takes after §5.3b is settled when the unit is written.
- Ownership against open pull requests was checked through the search of their READMEs at the indexed heads, not by reading each of them.

## Source issues

- **Error** in JOY15 at Theorem 2.1 (a), pp. 8–9: the source says the sheaf splits as constants plus the reduced-vanishing part for schemes over any field of characteristic not 2; it should be restricted to characteristic 0, as x^p on the affine line in characteristic p shows; affects a stated result.
- **Misprint** in BMT14 at Definition 3.2.3, p. 12: the source says the tilt slope of a subobject is compared with the twisted slope μ of the quotient; it should be the tilt slope ν of the quotient; affects nothing.
- **Misprint** in BUS19 at Definitions 1.14 and 1.15, p. 12: the source says Darboux coordinates have the form with dy before dx, then gives the cotangent form with dx before dy; it should be one sign throughout; affects a stated result.
- **Gap** in JOY21 at Definition 4.1, p. 68: the source says a graded vertex algebra satisfies the vacuum, creation and weak commutativity axioms only; it should also require translation covariance, which these do not imply; affects a stated result.

## For the human reviewers

- Scope: the roadmap states definitions from 39 arXiv texts, most published in refereed journals (references list of the README), and proves only the pushforward statement of 7.2. Whether a dictionary of this breadth is one roadmap is a human's call.
- Scope: the four headline statements of the overview are computed values of the definitions; at the package stage such statements count as padding in a Lean file, so that file may state little.
- Licence: DHSM, DHSMB (arXiv:2212.07668, arXiv:2303.12592) and JOY21 (arXiv:2111.04694) are recorded in the manifest as preprints; 8.1, 8.2 and 9.2 rest on them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4841a3b2264eeb3dd0b64c9f71032be1be3a8657", "job": "REV-DESIGN-DonaldsonThomasTheoryDictionary~8", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->

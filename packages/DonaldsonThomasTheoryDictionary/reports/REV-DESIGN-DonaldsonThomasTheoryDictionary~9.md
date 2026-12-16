<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35735#issuecomment-7776343769 -->
Review (claude) of a7568ab

Verdict: needs_changes

**Source independence:** 18 passages compared with 12 sources (BBDJS15, REI05, TV07, LIE06, KS08, LW15, PT09, NES25, DHSMB, DHSM, JOY21, JS12), none shared beyond formulas, standard names and definitions that can be written in one way; largest share KS08, about 40 of about 320 locators; contents compared with KS08 (chapters 3–6 against 10.1–10.4): independent.

**Research link:** the definitions are those in which Brav–Bussi–Dupont–Joyce–Szendrői (2015) state the DT perverse sheaf, Joyce–Song and Kontsevich–Soibelman (2008) their invariants, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) the BPS sheaves, and Joyce (2021) the vertex algebras; rests on the README and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) For a class map that is not injective, 8.2 loses the generators on the components a ∈ Σ_A whose class cl(a) is not a simple positive root of K(A)

   An implementer of 8.2 who follows the text builds, for such a cl, a Lie algebra object that vanishes on a component of M_A containing simple objects, so `BPS_(A,Lie)` is not the BPS Lie algebra sheaf there. In the bullet "Generators" of 8.2 (line 1554), `G_(A,m)` is the sum of the `G_(A,a)` over `a ∈ Φ⁺_A` with `cl(a) = m`, and then `G_A = ⊕_(m∈Φ⁺_(K(A))) G_(A,m)`. Nothing in the bullet "2-Calabi–Yau categories" (line 1541) makes `cl(Φ⁺_A) ⊆ Φ⁺_(K(A))`: cl is any surjection with finite fibres through which the Euler form descends. The bullet "BPS Lie algebra sheaf" (line 1563) then states, for A totally negative, `BPS_(A,Lie) = Free_⊡-Lie(⊕_(m∈Σ_(K(A))) IC(M_(A,m)))` and compares it with DHSM §1.2.5, "which takes the components a ∈ Σ_A as generators". The two differ.

   Take Q with vertices 1, 2, 3; two loops at 1, two at 2, four at 3; one arrow between 1 and 2, three between 1 and 3, three between 2 and 3; and A = Rep(Π_Q). Then `π₀(M_A) = ℕ³` and the Euler form has `(e₁,e₁) = (e₂,e₂) = −2`, `(e₃,e₃) = 2 − 8 = −6`, `(e₁,e₂) = −1`, `(e₁,e₃) = (e₂,e₃) = −3`. Every entry is negative, so A is totally negative. The vector `e₃ − e₁ − e₂` pairs to `−3 + 2 + 1 = 0`, `−3 + 1 + 2 = 0` and `−6 + 3 + 3 = 0` with `e₁, e₂, e₃`, so the form descends along `cl(i, j, k) = (i + k, j + k)` onto `K(A) = ℕ²`, with `(e₁,e₁) = (e₂,e₂) = −2` and `(e₁,e₂) = −1` there. cl is surjective with finite fibres, ℕ² has the properties of 𝕄 in 8.1, and the Cartan conditions hold (`(m,m) = −2(m₁² + m₁m₂ + m₂²)` is even and negative, so there are no real roots). Now `e₃ ∈ Σ_A`: it has no decomposition, `2 − (e₃,e₃) = 8 ≥ 0`, and the simple module at vertex 3 has this class. But `cl(e₃) = (1, 1)` is not in `Σ_(K(A)) = Φ⁺_(K(A))`: for `(1,1) = e₁ + e₂` the inequality of 8.1 reads `2 − (−6) = 8 > 4 + 4`, which fails. So `G_A` has no summand on `M_(A,e₃) = 𝔸⁸`, and the free Lie algebra of the totally negative bullet is zero there (the component `e₃` is not a sum of two nonzero components), while DHSM's generators include `IC(M_(A,e₃)) = ℚ_(𝔸⁸)[8]` (DHSM §1.2.4, (1.3) with Theorem 1.4, pp. 7–8; DHSM lines 333–350), and DHSMB Lemma 6.5 (p. 28) embeds it in the BPS algebra sheaf. The source has the same slip: DHSMB §6.4.3 (p. 30; DHSMB lines 1453 and 1466) writes G once as a sum over `Φ⁺_A` and once as a sum over `Φ⁺_(K(A))`. The Check added in the last repair (two loops, `cl(i, j) = i + 2j`) does not see it, because there `cl(0,1) = 2` is still a simple positive root of K(A).

   The smallest change is one hypothesis and one Check. In the bullet "2-Calabi–Yau categories", after the Cartan conditions, add "and cl maps Σ_A into Φ⁺_(K(A)), as it does when cl is injective". Then `cl(Φ⁺_A) ⊆ Φ⁺_(K(A))` (a multiple of an isotropic root goes to a multiple of an isotropic primitive root), `G_A` is the sum of all `G_(A,a)`, `a ∈ Φ⁺_A`, as in the first display of DHSMB §6.4.3, and in the totally negative case `⊕_(m∈Σ_(K(A))) IC(M_(A,m))` equals DHSM's `⊕_(a∈Σ_A) IC(M_(A,a))` (a component over a primitive class is primitive, since `p(a) = p(cl a)` and no `cl(a_j)` vanishes). The instance above fails the new hypothesis and is its negative-control Check; the two-loop Check satisfies it (`cl(1,0) = 1`, `cl(0,1) = 2`, both in `Φ⁺_(K(A)) = ℕ_(≥1)`). The entries of the plan for 8.2 carry the same sentences.

**Summary.** The finding and the small correction of the eighth round are repaired, and the new sign convention of 2.5 and the new sentences of 6.3 survive recomputation. Changes are still needed for one finding (P2), in the passage of 8.2 that the last repair rewrote: the generators of the BPS Lie algebra sheaf are summed over the simple positive roots of K(A), and for a class map cl that is not injective this drops components that carry a simple object, also in the totally negative case, where the result then disagrees with the source the bullet cites. There are two small corrections and no format note.

## C01 — 2.5 uses the exterior derivative and the pullback of holomorphic forms, which its Needs line does not cite

In 2.5 the form ω is closed, "dω = 0" (line 412), the new convention is `ω_L = −dλ_L` (line 417), and a symplectomorphism pulls ω_L back to ω. The Needs line (line 432) cites ComplexManifolds §§7.1–7.5, which construct the holomorphic cotangent and canonical bundles and no exterior derivative (§7.5 read; the README of ComplexManifolds has no exterior derivative). A provider exists on main: ComplexKahlerGeometry §1.3 (the type calculus with d and pullback, on Tau Ceti's smooth forms) and §2.5 (the sheaves of holomorphic p-forms). Adding these to the Needs line and to the supplier contracts would let an implementer see where d comes from.

## C02 — 10.3 leaves out two parts of the orientation data of its source

10.3 (line 1815) asks for a super line bundle √D with `(√D)^⊗2 ≅ D` "such that the extension isomorphisms lift to the square roots". KS08 Definition 15 (p. 81; KS08 lines 3011–3027) asks in addition that √D and the isomorphism be GL(N_i)-equivariant on each Y_i, and it gives the isomorphisms `√D_(E₂) ⊗ √D_(E₁)⁻¹ ⊗ √D_(E₃)⁻¹ ≅ sdet Ext^•(E₁, E₃)` on exact triangles as part of the data, with square the canonical one. A lift, when it exists, is determined only up to a sign on each component, and the weight of 10.4 is an equivariant motivic function on the Y_i, so both parts are used. One clause each would do.

## Verified sound

**The eighth round's remarks, one by one.**

- F01 (2.5, sign of the form on `T^*L`), repaired: "T^*L carries the holomorphic symplectic form ω_L = −dλ_L, where λ_L is the Liouville form … In cotangent coordinates (x_i on L, y_i on the fibres) λ_L = Σ y_i dx_i and ω_L = Σ dx_i ∧ dy_i (BUS19 Definition 1.15, p. 12; the Darboux coordinates of its Definition 1.14 carry the opposite sign and are not used here)", with the new Check on `(ℂ², dx ∧ dy)`. The sign agrees with the pinned Tau Ceti: `TauCeti.strongDualCotangentSymplecticForm_real_dq_dp` (`TauCeti/Geometry/Symplectic/Cotangent/SignConvention.lean`) has `ω(∂_q, ∂_p) = 1`.
- C01 (6.3, where the identity holds), repaired: "ε̄^(2) = δ₂ − ½(1 + 𝕃)δ₂ = ½(1 − 𝕃)δ₂ in K(St/𝔐) … In SF(𝔐), where the Zariski-fibration relation of K(St/𝔐) is not imposed, ε̄^(2) = [BGL₂ → 𝔐] − ½[BB → 𝔐]", and the Examples line of Layer 6 has the same words.
- The question on 8.2 (generators on components or on classes): answered by rewriting the bullet after DHSMB §6.4.3, read at the text. The rewritten bullet is where R01 lies.
- The repaired patterns elsewhere. A sign convention left open: the Hall products (6.2), Gieseker order (5.1), tilt slopes (5.2), Mukai pairing (5.3), twisted monodromy (3.2) and the Koszul sign (9.1) each have a computed witness, recomputed below; none further. An identity stated in the wrong ring: the Checks of 6.1 and 6.2 name `K(St/K)` and `K(St/𝔐)`; none further. A sum over classes where components are meant: 8.2 only (R01); 7.1 and 8.2 (quivers) index by dimension vectors, where cl is the identity.

**Dependency check** (output): `candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)`; `depcheck: 38 roadmaps, 156 edges, 0 problem(s)`. No UPWARD or CYCLE line. No open pull request changes this roadmap, and none drops an id it cites. The five planned supplier sections keep free ids on main: SchemeAndStackFoundations Layer 1 ends at §1.32 and Layer 5 at §5.13; MixedHodgeModulesAndIrregularHodgeTheory Layer 1 ends at §1.5, and its README writes `§1.6` and `§1.7` only after the name of another roadmap or a source key; EtaleHomotopyTypes Layer 5 ends at §5.3b.

**Counts and form.** 12 layers, 39 sections, 39 sources, all in the manifest; no locator is flagged unverified. No machine path, LaTeX delimiter, gap token, extraction line number or algorithm in the README. There is no Lean file at the design stage: this lane does not elaborate, nothing was elaborated, and the padding probe does not apply yet.

**Headline statements** (overview): 1.1, 2.1, 3.2, 5.2, all recomputed in the table.

**Sampled locators, read at the text this round** (15 sections).

- 0.3: JOY15 Definition 2.5 (p. 11); JS12 Definition 4.6 (p. 38), Theorem 4.7.
- 2.1: JOY15 Theorem 2.1 as in the eighth round; the Checks recomputed.
- 3.2: BBDJS15 Theorem 2.11 (iv) (p. 11), Definition 2.12 with (2.6)–(2.7) (p. 12), Theorem 2.13 (p. 13), Example 2.14 with (2.12)–(2.13) (pp. 13–14).
- 3.3: BBDJS15 Theorem 3.1 (p. 26), Definition 5.2 (p. 49), Theorem 5.4 (a)–(b) with (5.13)–(5.15) (p. 51), (5.17) (p. 52), Theorem 6.9 with (6.6) (p. 62) and its part (ii) (p. 63).
- 4.1: TV07 Definition 2.7 (p. 21), Definition 3.2 (p. 38), Theorem 0.2 (pp. 6–7), Theorem 3.6 (p. 41), Corollary 0.5 (p. 7); LIE06 Lemma 2.1.4 (p. 4).
- 4.3: REI05 Definition 1.1 with the paragraph after it (p. 2), Lemma 1.2 and the remark after it (pp. 2–3); PT24C3 §2.10 with Definition 2.6 (p. 19); PAD23 §2.3 (p. 14).
- 5.1, 5.3, 6.3, 9.1: the Checks recomputed; JOY21 Definition 4.1 (p. 68) and BM14 (p. 8, the notation `(r, c, s)`) reopened.
- 6.2: BRI12 §3.5 (p. 15), §4.1 (p. 16), §4.2 (p. 18), Theorem 4.3 (p. 19), Lemma 4.4 (p. 20); JOY07A Assumptions 2.11 and 3.4, Theorem 3.6 (p. 13), (13) (p. 15), Definition 5.1 (p. 31); JOY07C Assumption 3.7 (p. 11) and p. 13.
- 7.1: KS11 §2.1 (p. 8), §2.2 with Definition 1 (pp. 9–10), contents for §§2.5–2.7 and §7.6; DM20 (9) (p. 8), Assumption 2.14 (p. 19), (48)–(49) (p. 30), p. 33, §5.1 with Definition 5.2 (pp. 43–46), §5.2 (p. 47).
- 8.1: DHSMB §3.1 with the definition of Σ and Φ⁺, Remark 3.1, §3.5.1 (p. 16), §3.5.2 (p. 17).
- 8.2 (repaired passage): DHSMB §1.2 (pp. 4–5), §4.3–§4.4 (pp. 21–22), §5.2 with Proposition 5.3 (p. 25), §6.3.1, Lemma 6.5 (p. 28), §6.4.3 (p. 30); DHSM §1.2.4–§1.2.5 (pp. 7–8).
- 10.3: KS08 §5.2 (p. 80) and Definition 15 (p. 81); HAI24 §5.1 (p. 41).
- 11.1: PT09 Lemma 1.3 (p. 7), Lemma 1.6 (p. 8), §1.4 (p. 10); LW15 Definitions 2.1 (p. 5), 2.4–2.5 (p. 8), 3.1 (p. 15), 3.9 and 3.11 (p. 17), 4.8 and 4.11 (p. 23); NES25 §6.3 with Proposition 6.4 (pp. 41–42).

Every locator opened carries the page the README gives. What they leave open is R01 and C02.

**Adversarial table** (values computed by me).

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| 8.2 generators | `Π_Q`, loops 2, 2, 4, arrows 1, 3, 3; `cl(i,j,k) = (i+k, j+k)` | radical `e₃−e₁−e₂`: `0, 0, 0`; `e₃ ∈ Σ_A` (`8 ≥ 0`, no decomposition); `cl(e₃) = (1,1)`: `8 > 4+4` fails | `G_A` is 0 on `M_(A,e₃) = 𝔸⁸`; DHSM has `ℚ[8]` | R01 |
| 8.2 with the repair | same; two loops with `cl(i,j) = i+2j`; cl injective | `cl(e₃) ∉ Φ⁺`: excluded; `cl(Σ_A) = {1, 2} ⊆ ℕ_(≥1)`; `Σ_A = Σ_(K(A))` | hypothesis separates | R01 |
| 8.2 new Check | two loops, zero form | `Σ_A = {(1,0),(0,1)}`, `cl⁻¹(2) = {(2,0),(0,1)}`, `(2,0) = 2·(1,0)` | true | none |
| 8.2 relations, K(A) against π₀ | a ≠ b over one class m | m hyperbolic: no relation either way; m isotropic: `(a,b) = 0`, `[G_a, G_b] = 0` both ways; m real: `M_m` a point | relations agree | none |
| 2.5 `ω_L = −dλ_L` | `T^*ℂ`, `λ = y dx` | `dλ = dy∧dx`, `−dλ = dx∧dy`; section of α pulls λ back to α, so graphs of `df` are Lagrangian | ok | none |
| 2.5 sign Check | `(ℂ², dx∧dy)`, `L = {y=0}`, `M = {y=x²}` | identity: `f = x³/3`; for `dy∧dx`, `(x,y)↦(x,−y)`: `f = −x³/3`; `S⁰_X(X) = ℂ·x³` | distinct | none |
| 6.3 in SF(𝔐) | `B ⊂ GL₂`, `T`, `Δ` | `N_B(T) = T`, `W = 1`; `𝒬 = {Δ, T}`; `μ₁(Δ) = 1`, `μ₁(T∖Δ) = −1`; `Π^vi_1[BB] = [BB] − [BT]`; with `Π^vi_1[BGL₂] = [BGL₂] − ½[BT]` the `½[BT]` cancel | fixed by `Π^vi_1` | none |
| 0.3 | `x³`, char 3; `x^p`; `x^k` on ℂ | `Crit = 𝔸¹`; `f` not locally constant; `k` points | ok | none |
| 0.2 | cusp; node | `μ⁻¹(0) = Spec K[t]/(t²)`, degree 2; `1 + 1 = 2` | ok | none |
| 1.1 (headline) | fat point; node | `c = 2[0]`, `ν = 2 = (−1)(1−3)`; `c = −[L₁]−[L₂]`, `ν(0) = −2` | ok | none |
| 2.1 (headline) | `K[x]/(x²)`; `𝔸¹`, char p | `d(a+bx+cx²+ex³) ≡ (b+2cx)dx`; `d(x^p) = 0`, `S⁰ = 0` | ok | none |
| 3.2 (headline) | `f = 0`; `Σ z_i²`; `x³` | `pφ₀ = id`, `τ = (−1)^(dim U)`; `M = (−1)ⁿ`, `τ = 1`; rank 2, stalk `χ = (−1)(1−3) = 2` | ok | none |
| 3.3 | `(pt, pt, 0) ↪ (pt, ℂ, z²)`, `z ↦ −z` | identification changes by `det = −1`, `dz ↦ −dz`: product `+1` | `Θ_Φ` well defined | none |
| 4.1 | `T = k[x]` | `k[x]` perfect, not pseudo-perfect; `k[x]/(x−a)` pseudo-perfect | ok | none |
| 4.2 | `1 → 2`, `d = (0,1)`, `e = (1,0)`; `Sym²` in char 2 | `−χ_Q(e,d) = 1`, `χ_Q(d,e) = 0`; `β = 1`, `α = 1`, `α = β = 0` | ok | none |
| 4.3 | `d = 0`; `d = n = 1`; `m = 1` | point; `𝔸^m`; `nd + (m−1)d² = d`, `𝔸^d` | ok | none |
| 4.5 | `BG`; `𝔸¹ × B𝔾_m` | `H^BM_n = H^(−n−2 dim G)`; `(p_N)_*ℚ = ⊕_(j<M) ℚ[−2j]`, `ℋ^(2j+1) = ℚ[1]` | ok | none |
| 5.1 | `O_C ⊕ O_p`; `L` on a curve; `ℙ¹ ⊔ pt` | degree 0 above degree 1; `χ(F(n)) < χ(L(n))`; `O_pt ⊕ 0` destabilises | ok | none |
| 5.2 (headline) | `ω = αH`, `B = bH` | both sides `(ch₂H − b ch₁H² + (b²/2 − α²/6)ch₀H³)/(α(ch₁H² − b ch₀H³))` | one w | none |
| 5.3 | `O_S`, `k(x)` | `−2, −1, 0` against `χ = 2, 1, 0`; `−∫v^∨w = cc′ − rs′ − r′s` | ok | none |
| 6.1 | `pt → B𝔾_m`, `𝔾_m × B𝔾_m → B𝔾_m` | same fibre `𝔾_m`; `χ^na = 1` and `0` | ok | none |
| 6.2 | `1 → 2` | `𝔐((0,1),(1,0)) ≅ 𝔐_(1,1)`; other order: one point with `𝔾_m²` | not commutative | none |
| 6.4 | point class; bracket | `ν_X ≡ −1`, `DT̄ = −χ(X)`; `a(b−c)+b(c−a)+c(a−b) = 0` | ok | none |
| 7.1 | degrees; one vertex | `k = k₁+k₂+χ(γ₂,γ₁)−χ(γ₁,γ₂)`; `1·1 ∈ H^(−2)(BGL₂) = 0` | ok | none |
| 8.1 | A₂ form; `−2mn`; zero form | `2−2 ≯ 0+0`; difference `≥ 2(s−1)²`; `2 ≯ 2s` | ok | none |
| 9.1 | `k[x]`, `D(xⁿ) = x^(n+1)` | `D(x²) − x·Dx = 0` against `Dx·x = x³` | covariance needed | none |
| 10.2 | `x²` | `Z = [μ₂]u/(1−u)`, `u = 𝕃⁻¹T²`; `S = [μ₂]` | ok | none |
| 10.3 | `E₁ → E → E₂`; spherical | source: `D_(E₂) ≅ D_(E₁)⊗D_(E₃)⊗sdet Ext(E₁,E₃)^⊗2`, same as 10.3; `det k ⊗ det k⁻¹` | ok; C02 on the data | C02 |
| 10.4 | `xy` at 0 | `(n−1)(𝕃−1)𝕃^(−n)`, `MF₀ = 1 − 𝕃`; fibre product gives 1 | convolution needed | none |
| 11.1 | `(O_C(D), s_D)`; `(O_C, 0)` | cokernel `O_D`; cokernel of dimension 1; `χ = deg D + 1 − g` | ok | none |
| 11.2 | `O_C^(⊕2)` | `Fitt₀ = (f²) = Ann²` | ok | none |

**Library declarations opened at the pin.** `AlgebraicGeometry.Scheme.Hom.isFinitePresentation_higherDirectImage_of_isProper` (`TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Proper.lean`), `TauCeti.AlgebraicGeometry.isFlasque_tilde_of_injective` (`TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Flasque.lean`), `TauCeti.twistedMonoidAlgebra` (`TauCeti/Algebra/MonoidAlgebra/Twisted/Basic.lean`), `TauCeti.PathAlgebra.cyclicDerivative` (`TauCeti/RepresentationTheory/Quiver/PathAlgebra/Cyclic/Derivative.lean`), `ComplexAnalyticSpace` (`TauCeti/Geometry/ComplexAnalyticSpace/Basic.lean`), `fittingIdeal` (`TauCeti/AlgebraicGeometry/Modules/FittingIdeal/Basic.lean` and `TauCeti/RingTheory/FittingIdeal/Basic.lean`), `DerivedCategory` (`Mathlib/Algebra/Homology/DerivedCategory/Basic.lean`), `FreeLieAlgebra` (`Mathlib/Algebra/Lie/Free.lean`), `KaehlerDifferential` (`Mathlib/RingTheory/Kaehler/Basic.lean`). All exist.

**Supplier citations of the sections the last repair changed** (2.5, 6.3, the Examples of Layer 6, 8.2), resolved on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 | ComplexManifolds §§7.1–7.5 | yes | yes for the bundles, §7.5 read; not for d and pullback of forms | C01 |
| 2.5 | ComplexComparisonPartII §C-1.1 | yes | yes, heading (analytic local models) | unchanged |
| 8.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes | yes, read: `j_!*` and the perverse heart | — |
| 8.2 | SchemeAndStackFoundations §1.33 | planned section, id free | as the contract states it | — |

6.3 and the Examples of Layer 6 cite no other roadmap.

**Duplication.** Searched main and the open heads by object: Behrend function, d-critical loci, BPS sheaves, cohomological and motivic Hall algebras, stack functions, Mukai vectors, tilt stability, stable pairs (the hits are stable pairs of curves and of the minimal model programme, another notion), complex symplectic manifolds, Segre classes, good moduli spaces. No roadmap states this roadmap's objects. WeightedBlowUps (open) proves the good-moduli-space properties for quotients of affine schemes by diagonalizable groups in its §0.3 and says in its scope that the general notion is not stated there, so the planned SchemeAndStackFoundations §1.33 has no second owner. SchemeAndStackFoundations §5.4 has Segre classes of vector bundles only. The holomorphic Liouville form of 2.5 is stated nowhere else; real cotangent bundles are SymplecticGeometry.

Overlap check: read BridgelandStability, VirtualFundamentalClass, VirtualFundamentalClassPartII, AlgebraicGromovWittenTheory, Modality, WeightedBlowUps; tilts, slicings and the support property are owned by BridgelandStability and cited by 5.2, 5.4 and 10.4; the intrinsic normal cone by VirtualFundamentalClass §5.3 and cited by 1.1; nothing else shared.

**Organisation.** The layers are the roadmap's own and none is named after a source. KS08 is cited most. Its chapters 3–6 and the sections 10.1–10.4 come in the same order, but not with the same scope: 10.2 rests on DL01 and takes from KS08 §4.3 only the formal germs, and 10.4 draws on KS08 §§2.2, 3.4, 4.1–4.5, 5.1 and 6.2; the Needs lines force 10.1 first and 10.4 last.

Downstream use: DT perverse sheaf of an oriented d-critical locus (3.3; first consumer line), 7 clauses: oriented d-critical locus → 2.2, 2.4; perverse sheaf and duality → MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3; `PV`, `σ`, `τ` → 3.2; `Q_(R,U,f,i)` → 2.4; twist → 3.1; `ω` → 3.3; compatibility → `P_Φ`, `Λ_Φ` of 2.4 and `Θ_Φ` of 3.3. For a Lagrangian intersection the first clause rests on 2.5, now with its sign fixed.

Downstream use: BPS Lie algebra sheaf of a 2-Calabi–Yau category (8.2; first consumer line), 6 clauses: A with its assumptions → 8.2 with 4.1; good moduli space → planned SchemeAndStackFoundations §1.33; roots and Cartan matrix → 8.1; `IC` → MixedHodgeModulesAndIrregularHodgeTheory §1.3; half Kac–Moody object → 8.1; generators `G_A` → 8.2, where the clause is not the intended object for some cl (R01).

Downstream use: motivic DT invariant `A^mot_V` (10.4; third consumer line), 9 clauses: ind-constructible 3CY category → 10.1; `W^min_E` → 10.1; `MF(E)` → 10.2; orientation data and `Q_E` → 10.3 (C02); `M^μ(Ob(C))` and the integral → 10.4; `D̄^μ` → 10.4 with MotivesAndAlgebraicCycles §§1.7, 2.3; quantum torus → `TauCeti.twistedMonoidAlgebra`, ScatteringDiagrams §4.3; `C_(V,Log)` → 10.4 with BridgelandStability §0.1; strict sectors and the support property → BridgelandStability §3.1.

Source independence: 18 passages compared with 12 sources (BBDJS15, REI05, TV07, LIE06, KS08, LW15, PT09, NES25, DHSMB, DHSM, JOY21, JS12), none shared beyond formulas, standard names and definitions that can be written in one way; largest share KS08, about 40 of about 320 locators; contents compared with KS08 (chapters 3–6 against 10.1–10.4): independent.

Research link: the definitions are those in which Brav–Bussi–Dupont–Joyce–Szendrői (2015) state the DT perverse sheaf, Joyce–Song and Kontsevich–Soibelman (2008) their invariants, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) the BPS sheaves, and Joyce (2021) the vertex algebras; rests on the README and the sources read.

## Not verifiable

- The elaboration of a Lean file: there is none at the design stage, and this lane does not elaborate.
- Printed page numbers were read from the arXiv versions the manifest records, whose pages carry their own numbers.
- That the object of 8.2 with the hypothesis of R01 added is the BPS Lie algebra sheaf for every admissible cl rests on DHSMB Theorem 1.1, which I did not check beyond the generators and the comparison of relations in the table.
- For the sections outside this round's and the eighth round's samples (2.4, 3.1, 4.4, 5.4, 6.1, 6.4, 9.2, 10.1, 11.3) I recomputed the Checks while reading the whole text and rely on the earlier rounds for their locators.
- The planned supplier sections are written at the package stage and were reviewed here only as the contracts state them.
- Ownership against open pull requests was checked through the search of their READMEs at the indexed heads, and by reading WeightedBlowUps §0.3 and its scope.

## Source issues

- **Error** in DHSMB at §6.4.3, p. 30: the source says the generators sum over the simple positive roots of A, then over those of K(A); it should be the first sum throughout, or cl should preserve simple positive roots; affects a stated result.
- **Gap** in DHSMB at §1.2, p. 4: the source says the generator of a class m is one complex on all components over m; it should distinguish the components, as its §6.4.3 does, when cl is not injective; affects a stated result.

## For the human reviewers

- Scope: the roadmap states definitions from 39 arXiv texts, most published in refereed journals (the README's references), and proves only the pushforward statement of 7.2. Whether a dictionary of this breadth is one roadmap is a human's call.
- Scope: the four headline statements of the overview are computed values of the definitions; at the package stage such statements count as padding in a Lean file, so that file may state little.
- Licence: DHSM, DHSMB (arXiv:2212.07668, arXiv:2303.12592) and JOY21 (arXiv:2111.04694) are recorded in the manifest as preprints; 8.1, 8.2 and 9.2 rest on them, and R01 corrects a slip in DHSMB §6.4.3.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a7568ab5835dc66c17379c5a91661ea84245d266", "job": "REV-DESIGN-DonaldsonThomasTheoryDictionary~9", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->

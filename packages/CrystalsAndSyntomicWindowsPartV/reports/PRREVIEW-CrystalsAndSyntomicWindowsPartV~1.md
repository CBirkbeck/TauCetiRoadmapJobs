# Review of CrystalsAndSyntomicWindowsPartV (pull request #9838 at 2fbda04)
**Verdict:** accepted

**Summary.** Accepted, with no findings: every statement I tested held at its degenerate and sharp instances (§0.3, §0.4, §1.1 (a)–(f), §2.2 (a)–(g) and the four Lean statements), and the sampled locators in the formal library, the manuscript and Stix say what the README attributes to them. Every cited supplier section exists and states what is used, and the two supplier additions (AbelianSchemesAndArithmeticModuli §A6.44 and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45) are correct, sit at the end of their layers and are not stated anywhere else. There are two small corrections (the description calls two suppliers consumers; one citation of CrystalsAndSyntomicWindows points at the wrong clause) and two format notes. Nothing is left for a human to decide.

## C01 — The description says every roadmap the README names off main is a consumer, but two of them are suppliers that must land first

A reader planning the merge would think that only the pull requests in the merge-order paragraph come before this one. The description's sentence "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite" is contradicted by the head, which relies on two suppliers that are neither on main nor in that paragraph:

- CrystalsAndSyntomicWindows, open as #9840. The README cites it in the Conventions, in both layers' Dependencies and under `### From TauCetiRoadmap.CrystalsAndSyntomicWindows`, for example its §3.4 (b) for §1.1 (b), line 461.
- AbelianDualityAndLiftingPartII, a roadmap on the board with no pull request yet. The README cites its §§1.1 (a), (b), (c), 1.2 (c), (e) and 3.5 (e) for the models and for (UV) and (Mod), lines 63–157 and 460–468.

Both come before this roadmap in the merge order, so citing them is legitimate; only the sentence is wrong. Suggested wording: "Besides the pull requests in the merge order below, it needs CrystalsAndSyntomicWindows (#9840) and AbelianDualityAndLiftingPartII, which has no pull request yet; both must reach main first. Everything else the README names off main is a consumer."

## C02 — §2.2 (c) cites CrystalsAndSyntomicWindows §1.1 (f) for weak completeness of `W(k)`, which §1.1 (f) does not state

In the route of §2.2 (c), line 506, the clause "`W` is weakly complete, `p` is a non-zero-divisor on it and `π_W` is a reduction at `p`" is attributed to CrystalsAndSyntomicWindows §1.1 (f). At the head of #9840, item (f)(i) gives the reduction and the regularity of `p`. Weak completeness of `W(R)` for a perfect ring `R` is stated in §1.1 (e) instead (p-adically complete and separated, with AbelianDualityAndLiftingPartII §1.1 (a)(i)). The fix is to cite "§§1.1 (e), (f)" there and to add §1.1 (e) to the line for §2.2 (c) in the Dependencies of Layer 2, line 692.

## N01 — The supplier additions add no entry to their suppliers' Downstream consumers

Neither AbelianSchemesAndArithmeticModuli nor FiniteFlatGroupsAndIntegralPadicHodgeTheory mentions CrystalsAndSyntomicWindowsPartV, so a reader of §A6.44 or §R07.1.45 cannot see who uses it. One line in each `## Downstream consumers` would fix this, for example "CrystalsAndSyntomicWindowsPartV uses §A6.44 (in its §0.4)" and "CrystalsAndSyntomicWindowsPartV uses §R07.1.45 (the order, in its §1.1 (b))".

## N02 — In §2.2 (c) the letter `ρ` names two different maps

Line 501 says "a model `m` over some `ρ`", a ring map, and line 520 applies (b) "with … `ρ = ρ_n`", the matrix realisation. A different letter for the first would avoid the clash.

## Verified sound

**Adversarial table.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.3 `det M ∈ 𝔪^(N−r)` (Lean `det_mem_maximalIdeal_pow_of_rank`) | `N = 0`; `[1]` over ℤ, `𝔪 = 2ℤ`; `diag(1,…,1,p)`, `diag(p,p)` over ℤ_p; `[[2,1],[2,3]]` over ℤ | `1 ∈ 𝔪⁰`; `p ∈ 𝔪∖𝔪²` (r = N−1); `p² ∈ 𝔪²` (r = 0); rank 1 mod 2, det 4 ∈ 2ℤ | holds, exponent sharp, ring need not be local | none |
| §0.3 route | `R/𝔪^k`, `k ≥ 1`; lifted `Z` | a prime containing `𝔪^k` contains `𝔪`, so it is local; `det Z ∉ 𝔪` is a unit there | valid | none |
| §0.4 (Lean `eq_map_of_resultant_tests_of_fixed`) | degree 0; `R = ℤ_p`, `s = id`, `P = X−1`, `Q = X`, `F = X+p`; `Q = X−1/p`, `F = X` | `Res(1,0) = 1`; `Res(Q,F) = p`, `Res(P,F) = 1+p` (unit); `Res = 1/p ∉ ℤ` | each hypothesis needed | none |
| §0.4, ring that is not a domain | `R = W(κ)×W(κ)`, `s(x,y) = (F(y),x)` | fixed elements `(x,x)` with `F(x) = x`, which is ℤ_p by R07.2.18; `n·(a,b) = 0` forces `a = b = 0` | hypotheses hold; s is not onto when κ is imperfect | none |
| §0.4 route: does `s` fix `Res(P,F)`? | `s` need not fix `ι(ℤ_p)` | `Res(P,F)` is an integer polynomial in the coefficients of P (fixed by s) and of F (integers) | valid without `s∘ι = ι` | none |
| §1.1 (a) | p = 2, n = 3, d = 2, in ℤ_(2) and in ℤ; n = 8 | 3 is a unit in ℤ_(2); 3 ∤ 4 in ℤ (π not local); 8 ∤ 4 | locality and `n ≤ p^d` needed | none |
| §1.1 (b) height one (and its Lean form) | `id`; `Fr: E → E^(p)`; `[p]` ordinary and supersingular; `[2]` over ℚ | `1 = p⁰`; `p = p¹`; `deg[p] = p² ≠ p` (`e^p = e ≠ 0`; `u^p ≠ 0` in `k[u]/(u^{p²})`); `4 ≠ 1` | holds; Frobenius and char-p hypotheses needed | none |
| §1.1 (b) route (1) | the two maps `Λ → Λ^(Frob)` | `a ↦ a^p` and `a ↦ ι(a)^p` are both k-linear for the twisted structure and both send x to 0 | uniqueness gives `a^p = ι(a)^p` | none |
| §1.1 (c) | ordinary E/𝔽_p, `K = 𝔽̄_p`, `[p]`, `[p²]` | `#ker = p = p¹`, f_vec = 0 on k¹; `#ker = p² > p`, not killed by p | bound attained; hypothesis needed | none |
| §1.1 (d) | E ordinary, `f = [p]`; `f = Ver` (étale, degree p) | `q` = image of `([p],Fr)`: kernel `ker Fr`, `p ≤ p¹`, `r = V`; `q` = image of `(Ver,p)`: p points, `r` iso | both cases as stated | none |
| §1.1 (e) degree divides determinant | `[n]`; dim 0; Ver via (C4) | `det(n·1) = n^{2g} = deg[n]`; Idx empty, det 1; `det(P·E) = det P·p^g`, `deg Ver = p^g` | consistent | none |
| §1.1 (f) | (b), (c) over any field; étale count over Ω | no step uses finiteness of k once (b) follows R07.1.45 | holds as T2/T1 stated | none |
| §2.2 (a) | `ρ(i) = [[0,−1],[1,0]]`, `F = X`, `X−1` | `det = 1 = i·(−i)`; `det = 2 = (i−1)(−i−1)` | no sign | none |
| §2.2 (b), (f) and the Conventions witness | `E: y² = x³+x+1` over 𝔽_5 | `#E = 9`, `a = −3`, `P_E = X²+(3/5)X+1/5`, `b_E = X²+3X+5`, `trace −3 = 5·(−3/5)`, `det 5 = q^g` | holds | none |
| §2.2 (f): wrong realisations | ordinary E, p split, `ρ' = diag(φ₁,φ₁)`, `ρ'' = diag(φ₂,φ₂)` | `q ∤ φ₁(π)²` (a unit); `q ∤ φ₂(π̂)² = φ₁(π)²`; `diag(φ₁,φ₂)` gives `b_E` | divisibility excludes them | none |
| §2.2 (f) Lean (`charpoly_eq_scaleRoots_of_degree_dvd_det`) | g = 0; uniqueness of the fitted P; τ in algebraically closed Ω | I empty: χ = 1, P = 1, nextCoeff 0, trace 0; Ω perfect, so τ = Frob_q⁻¹ is unique and fixes i | true; `hτ` automatic | none |
| §2.2 (c) Verschiebung condition | `v = π̂_E`, `v = π_E` | `π̂π = 5` holds; `π² = −3π−5 ≠ 5` | singles out the dual | none |
| §2.2 (d) order of factors | `V = [[1,T],[T²,0]]` | `tr V(x)V(y)V(z) − tr V(z)V(y)V(x) = xy²+yz²+x²z−y²z−x²y−xz² = (y−x)(z−x)(z−y)` | nonzero at distinct Teichmüller lifts in W(𝔽_{p³}) | none |
| §2.2 (d) recursion, invariance, twisted conjugation | n = 0; telescoping | `O(0) = 1`, `χ = (X−1)^N`; the factors `e_{a^{p^i}}(U)…e_{a^{p^{i+1}}}(U)⁻¹` telescope to `e_a(U)·O·e_a(U)⁻¹` | holds | none |
| §2.2 (e), (g) constant family | `E×𝔾`, `k = 𝔽_5`, `𝔽_25` | `5·4·(−3/5) = −12 = 4·(−3)`; `#E(𝔽_25) = 27`, tr `−1/25`, `25·24·(−1/25) = −24`; wrong forms give −12/5 and −60 | sides agree | none |
| §2.2 (g) determinants | `det P ↦ det P·u/σGW(u)` | `∏_{i<d} e_{a^{p^i}}(u)/e_{a^{p^{i+1}}}(u) = e_a(u)/e_{a^{p^d}}(u) = 1` | consistent | none |
| A6.44 (addition) | degree 0; `P = X+p, Q = X, F = T+p²`; `P = X, Q = X−1, F = T−1+p`, p = 2 | `p⁻¹ > p⁻²`; `1 > p⁻¹` (1 > 1/2) | hypothesis fails as `P ≠ Q` requires; route checked step by step | none |
| R07.1.45 (addition) | α_p, μ_p, trivial group, Heisenberg Frobenius kernel, `ker F²` on 𝔾_a | r = 1, order p; r = 0, order 1; `Δz = z⊗1+1⊗z+x⊗y`, r = 3, order p³; dim Lie 1, order p², `X^p ≠ 0` | holds; height one needed | none |
| C01 (description) | merge-order paragraph against the suppliers the README cites | #9840 and AbelianDualityAndLiftingPartII absent; cited in Conventions and the Dependencies of both layers | sentence false | small correction |
| C02 (§2.2 (c) citation) | CrystalsAndSyntomicWindows §1.1 (e), (f) at #9840 | (f)(i): reduction, p regular; (e): W(R) weakly complete | pointer to the wrong clause | small correction |

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 | AbelianSchemesAndArithmeticModuli §A6.44 | yes (added in this pull request) | yes | one-sided tests over ℚ_p |
| 1.1 (a) | AbelianDualityAndLiftingPartII §1.1 (b) | yes (board design, accepted) | yes | reduction at p |
| 1.1 (b) | CrystalsAndSyntomicWindows §3.4 (b) | yes (#9840) | yes | kernel algebra, `dim = deg f` |
| 1.1 (b) | AbelianDualityAndLifting §1.1 (g) | yes (#9810) | yes | tangent modules |
| 1.1 (b) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45 | yes (added in this pull request) | yes | order `p^(dim Lie N)` |
| 1.1 (c) | CrystalsAndSyntomicWindows §§2.3 (e), (h), (i) and 3.4 | yes | yes | L_f and ring maps; `pc(i v) = v^(p) − Mv`; `ṽ(Frob x) = p x̃`; ṽ injective |
| 1.1 (c), (e) | AbelianDualityAndLiftingPartII §1.2 (c) | yes | yes | UVE: abelian scheme, rank = dimension |
| 1.1 (d) | CrystalsAndSyntomicWindows §§2.3 (b), 2.3 (g), 3.4 (a) | yes | yes | Fr, base change of Tan, étale ingredient |
| 1.1 (d), (e) | AbelianDualityAndLifting §2.3 | yes | yes | (image), (surjectivity criterion), (dim), (positive degree), (degree of a composite), (rank) |
| 1.1 (d) | AbelianSchemesAndArithmeticModuli §A3.1 | yes (main) | yes | kernel finite locally free of rank deg; torsor |
| 1.1 (d) | SchemeAndStackFoundations §3.8 | yes (main; kept at #6810) | yes | `Ω¹ ≅ f*e*Ω¹` |
| 1.1 (d) | SchemeAndStackFoundations §4.1 | yes (main; kept at #6810) | yes | `etale_iff_formallyEtale` |
| 1.1 (e) | CrystalsAndSyntomicWindows §§2.3 (e), (f), (g) | yes | yes | Lie dims n, 2n; tangent sequence |
| 1.1 (e) | CrystalsAndSyntomicWindowsPartIII §3.3 (d) | yes (#9802) | yes | `Tan(q′)∘Tan(f̃) = Tan(f)∘Tan(q)`, `Tan f̃(i(εv)) = i′(εL_f v)` |
| 1.1 (e) | CrystalsAndSyntomicWindowsPartIV §3.4 (g) | yes (#9807) | yes | (C1)–(C4) |
| 1.1 (e) | AbelianDualityAndLiftingPartII §3.5 (e) | yes | yes | models; (Mod) field clause |
| 1.1, example | AbelianDualityAndLifting §3.5 (c); CrystalsAndSyntomicWindowsPartIV §3.4 (e) | yes | yes | `deg Ver = p^(dim)`; `V = P·E`, P invertible (L3) |
| 2.2 (a) | AbelianSchemesAndArithmeticModuli §A6.9 | yes | yes | second lemma, `det G(M) = ∏ G(a_i)` |
| 2.2 (c) | CrystalsAndSyntomicWindows §1.1 (f) | yes | partly | weak completeness is in §1.1 (e) (C02) |
| 2.2 (c) | AbelianDualityAndLiftingPartII §§1.1 (a), 1.2 (e) | yes | yes | (iv) dagger-finite via a finite quotient; (UV) |
| 2.2 (c) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.18 | yes (main) | yes | ℤ_p = σ-fixed, any field of char p |
| 2.2 (d) | CrystalsAndSyntomicWindows §§1.1 (c), 1.1 (e), 2.3 (b) | yes | yes | GW, σGW; `ev_u∘σ = ev_{u^p}`; `V∘Fr = p` |
| 2.2 (d) | CrystalsAndSyntomicWindowsPartIV §§3.4 (e), (g) | yes | yes | naturality of P for intertwining Frobenius lifts |
| 2.2 (e) | NeronModelsAndHeightsPartII §1.1 (a) | yes (#9835) | yes | fitted polynomial, trace |
| 2.2 (f) | NeronModelsAndHeightsPartII §§1.1 (b), (c), 1.6 | yes | yes | theorem for G; it holds |
| 2.2 (f) | AbelianSchemesAndArithmeticModuli §§A4.1, A6.1, A6.10, A6.11 | yes | yes | T_ℓ rank 2g; deg 0 off isogenies; `P_α = det(X − V_ℓα)`, `P_α(0) = deg α` |
| 2.2 (f) | AbelianDualityAndLifting §2.3 | yes (#9810) | yes | (Isog) over any field: (surjectivity criterion), degree as rank at the origin; covers G over finite k and its endomorphisms |
| A6.44 | AbelianSchemesAndArithmeticModuli A6.9 | yes | yes | two-sided first lemma |
| R07.1.45 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1; SchemeAndStackFoundations §0.29 | yes | yes | F_G; relative scheme Frobenius |

**Downstream use.**
- Downstream use: §2.2 (e), the trace identity (applied by FunctionFieldLeadingTermsPartIII, listed by FunctionFieldLeadingTermsPartIV), 9 clauses: crystal theory → CrystalsAndSyntomicWindowsPartIV §3.4 (g); 𝔾, GW, rGW, σGW → CrystalsAndSyntomicWindows §1.1 (c), Tau Ceti `TauCeti.Dagger.weakCompletion`; A with UVE → AbelianDualityAndLifting §1.1, AbelianDualityAndLiftingPartII §1.2 (c); model over rGW → AbelianDualityAndLiftingPartII §3.5 (e); V_m → CrystalsAndSyntomicWindowsPartIV §3.4 (e); tr(A_x) → NeronModelsAndHeightsPartII §1.1 (a); e_a, [a], W(k) → CrystalsAndSyntomicWindows §1.1 (e), (f), Mathlib `WittVector`; O(V, d, a) → §2.2 (d); six inputs → Conventions (NeronModelsAndHeightsPartII §1.1 (c), AbelianDualityAndLifting §2.3, CrystalsAndSyntomicWindows §3.4, AbelianDualityAndLiftingPartII §§1.2 (e), 3.5 (e)).
- Downstream use: §2.2 (f) in Lean, 8 clauses: G, End, [q], toOverHom → Tau Ceti `AbelianVariety` API; P → `IsFittedToCounts` (the body of NeronModelsAndHeightsPartII §1.1 (a), identical); R, ι, s → Mathlib; ρ, I → Mathlib `Matrix`; degree → Mathlib `Scheme.Hom.finrank` at `zeroPoint`; isogeny → Tau Ceti `AbelianVariety.IsIsogeny`; τ_* → `pointOver`, `transportHom`; b_G, trace → Mathlib `scaleRoots`, `nextCoeff`, `charpoly`. Elaborates; uniqueness of P is NeronModelsAndHeightsPartII §1.6.
- Downstream use: §1.1 (e), degree divides determinant, 7 clauses: local reduction π → AbelianDualityAndLiftingPartII §1.1 (b), Mathlib `IsLocalHom`; model → AbelianDualityAndLiftingPartII §3.5 (e); comparison → CrystalsAndSyntomicWindowsPartIV §3.4 (g); ρ_m → §1.1 (e); deg → AbelianDualityAndLifting §2.3; det → Mathlib; inputs → AbelianDualityAndLifting §2.3, CrystalsAndSyntomicWindows §3.4, AbelianDualityAndLiftingPartII §§1.2 (e), 3.5 (e). Not statable at the pins (no models, packages or comparisons in Mathlib or Tau Ceti; Tau Ceti's `FunctorOfPoints.tangentMapLinear` has infinitesimal linearity only for representable presheaves), as the module docstring says.

Overlap check: read CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII, CrystalsAndSyntomicWindowsPartIII, CrystalsAndSyntomicWindowsPartIV and CrystalsAndSyntomicWindowsPartVI (the open-by-vocabulary list; the other two lists are empty). Nothing is shared: what this roadmap takes from them (GW, Teichmüller evaluation, the Artin–Schreier sequence; good test rings, tangent maps of lifts; packages and crystal theories) is cited from its owner, and none of them states §§0.3, 0.4, 1.1 or 2.2. The downstream lists of CrystalsAndSyntomicWindows, PartIII and PartIV name this roadmap's uses.

Dependency check: `depcheck: 163 roadmaps, 1089 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ece7efb6978e`.

- Source locators checked against the text: 23. OAI26lib (15): Corank `corank`, `cast_dvd_power`; Recover `recovery`, `frobenius_recovery`; Height `degree_height`; VecBound `vec_bound`; SmallFactor `smallFactor`; CDegree `fieldRep`, `field_div`, `detDiv`; Criterion `criterion`, `det_matrix`; CrystalInstance `VCondition`, `fibreTrace`, `realize_one` to `realize`, `instCrystalTrace`; CrystalSpec `orbitProd`, `CrystalTrace`. OAI26TCD (6): §1.2 p. 2, Def. 13.5 p. 64, Def. 13.10 p. 68, (13.2) p. 69, Lemma 13.12 and §13.4.1 p. 70, printed pages read from the running heads. Stix (2): Prop. 48 p. 43, and §8.5 naming Demazure II.5.
- Library declarations opened at the pins: Mathlib `Matrix.exists_rank_normal_form` (LinearAlgebra/Matrix/Rank.lean:444), `charpoly_mul_comm'` (Charpoly/Basic.lean:260), `charpoly_map`, `resultant_eq_prod_eval` (Resultant/Basic.lean:474), `resultant_map_map`, `resultant_mul_left`, `Scheme.Hom.finrank` (Morphisms/FlatRank.lean:89), `PadicAlgCl`, `WittVector.instIsDomain`, `frobeniusEquiv`; Tau Ceti `pow_finrank_residueKer_dvd_det` (ResidueKernel.lean:151), `det_mem_prod_col_ideals`, `rank_map`, `det_aeval_eq_resultant`, `frobenius_eq_self_iff`, `padicConstants_injective`, `GroupScheme.degree`, `finrank_hom_hom_left`, `tangentSpaceMap`, `zeroPoint`, `AbelianVariety.IsIsogeny`, `Scheme.frobenius`, `Monic.eq_of_forall_valuation_resultant_eq`, `derivationLinearEquivTangentKer`, `FunctorOfPoints.tangentMapLinear`.
- Cross-roadmap citations resolved: 29 citation rows over 13 roadmaps, at main or at the open head (#9840, #9802, #9807, #9810, #9835, #8015, #8589, #6810) or in the accepted board design of AbelianDualityAndLiftingPartII; all found, and one points at the wrong clause (C02).
- Automatic checks: the worker's gate passed every check; my runs of the dependency and section checks are above. `lake env lean` on Suggested.lean took about 10 s with four `sorry` warnings and nothing else. A `#check` of the four theorems matches the README (no binder lost). The one-tactic probe (`rfl`, `simp`, `infer_instance`, `aesop`) closes none. The restated `pointOver`, `transportHom` and `IsFittedToCounts` are identical to the bodies in NeronModelsAndHeightsPartII's Suggested.lean.
- Duplication: §0.3, A6.44 and R07.1.45 are not in Mathlib, Tau Ceti or another roadmap. I searched ResidueKernel.lean, IdealDivisibility.lean and ResultantRecognition.lean, ReductiveGroups §10E, FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.13–R07.1.14 (which cite Stix Prop. 48 only inside proofs), and the open heads.
- Filed text: 13 sections compared (§1 (a)–(e), additions (1), (2), §2 (a)–(e) and the recovery lemma); departures: none. The filed additions follow the placement rule to §A6.44 and §R07.1.45, and the filed numbering of the family follows the suppliers' ids. The filed citation of TransferToTheTorus §1(c) is carried by writing the sum out in §2.2 (e), because that roadmap is a board target with a triage only and outside the merge order.
- Beyond the filed text: §0.3, §1.1 (f), §2.2 (f) with its Lean form, §2.2 (g), and the twisted conjugation of §2.2 (d). Each was checked above and each is true, with a complete route from cited sections.

Source independence: 23 locators verified and 6 further passages compared with 3 sources (OAI26lib, OAI26TCD, Stix 2012): the routes of §0.3 and §1.1 (b), §0.4's statement against `frobenius_recovery` and Recover.lean's docstring, R07.1.45's construction against Stix Prop. 48's proof, the OAI26TCD paragraph at the end of §2.2, and the Lean docstring of `isogeny_degree_eq_pow_of_frobenius_kills_kernel` against Height.lean's module note. One 12-word clause is shared with OAI26TCD §1.2 ("at good reduction P_v(1) counts the points of the reduced abelian variety"), a one-line statement of a fact; nothing else is shared. Largest share OAI26lib, 35 of 52 locators. Contents compared with OAI26lib's FrobeniusPolynomials folder: independent. §1.1 (a)–(e) and §2.2 (c)–(e) follow the order their dependency lines force (§1.1 (e) needs (a)–(d), (d) needs (b); §2.2 (e) needs (c) and (d)), and Layer 0, §1.1 (f) and §2.2 (f), (g) have no counterpart there.

Research link: §2.2 (e) is an input of OAI26lib's formal proof of the function-field Birch–Swinnerton-Dyer formula (CrystalSpec, CrystalInstance), which DivisorClassesOnSurfacesOverFiniteFields states given named inputs. §2.2 (b) and (f) follow the degree–determinant–resultant route of AbelianSchemesAndArithmeticModuliPartII §F1.3, and §1.1 (b) is Demazure 1972, Ch. II §5. This rests on the README and on OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by…”) meets the published, personal and fit tests for the degree, trace-identity and realisation headlines and the crystal notions, all in OAI26lib's FunctionFieldBSD folder; field: arithmetic geometry; height one: Demazure, Springer LNM 302, 1972 (checked in Stix's bibliography); no cited source is the pull request author's; lowest rung extends Tau Ceti's determinant bound.

## Not verifiable

- Demazure 1972, Ch. II §5: recorded as uncertified, with no legal copy; I checked only that Stix §8.5 gives it as the reference for characteristic p.
- The OAI26lib files cited in Provenance outside the sample (Spec, DetSpec, IsogenySpec, ASSpec, UVSpec, ModelSpec, Devissage, Assembly/BirchSwinnertonDyer, RingTheory/Frobenius/Finite, AbsoluteDerivation/Evaluation): not opened.

## Source issues

- none

## For the human reviewers

- none

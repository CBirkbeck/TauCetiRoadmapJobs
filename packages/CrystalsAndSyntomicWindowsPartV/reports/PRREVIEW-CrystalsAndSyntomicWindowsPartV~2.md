# Review of CrystalsAndSyntomicWindowsPartV (pull request #9838 at 2fbda04)
**Verdict:** accepted

**Summary.** Accepted, with no findings: the head is the one the previous review read, that review had no findings to repair, and a second independent pass over §§0.3, 0.4, 1.1 (a)–(f), 2.2 (a)–(g) and the four Lean statements found every statement true at its degenerate and sharp instances, every sampled locator in the formal library and the manuscript as described, and every cited supplier section present and stating what is used. Two small corrections stand from the previous review, unchanged because the head is unchanged (the description calls two suppliers consumers; one citation of CrystalsAndSyntomicWindows points at the wrong clause), with two format notes. Nothing is left for a human to decide.

## C01 — The description says everything the README names off main is a consumer, but two of those roadmaps are suppliers

A reader planning the merge would conclude that only the pull requests of the merge-order paragraph come first. The description's sentence "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite" is contradicted by the head: the README takes its rings, Teichmüller evaluations and Artin–Schreier injectivity from CrystalsAndSyntomicWindows (open as #9840, absent from the merge-order chain; for example §3.4 (b) for §1.1 (b), line 461), and its reductions, models, (UV) and (Mod) from AbelianDualityAndLiftingPartII (no pull request yet; §§1.1 (a)–(c), 1.2 (c), (e), 3.5 (e), lines 63–157 and 460–468). Both precede this roadmap in the merge order, so the citations are legitimate; only the sentence is wrong. It would be right as: "Besides the pull requests in the merge order below, it needs CrystalsAndSyntomicWindows (#9840) and AbelianDualityAndLiftingPartII, which has no pull request yet; everything else the README names off main is a consumer."

## C02 — §2.2 (c) cites CrystalsAndSyntomicWindows §1.1 (f) for the weak completeness of `W(k)`, which is stated in its §1.1 (e)

In the route of §2.2 (c), line 506, "`W` is weakly complete, `p` is a non-zero-divisor on it and `π_W` is a reduction at `p` (CrystalsAndSyntomicWindows §1.1 (f))". At the head of #9840, §1.1 (f)(i) gives the reduction and the regularity of `p` only; the weak completeness of `W(R)` for a perfect ring `R` (it is `p`-adically complete and separated) is in §1.1 (e). Cite "§§1.1 (e) and 1.1 (f)" there and add §1.1 (e) to the entry for §2.2 (c) in the Dependencies of Layer 2, line 692.

## N01 — The two supplier sections name no consumer

Neither AbelianSchemesAndArithmeticModuli nor FiniteFlatGroupsAndIntegralPadicHodgeTheory gains a line in its Downstream consumers for §A6.44 or §R07.1.45, so a reader of either section cannot see what uses it. One line each would do ("CrystalsAndSyntomicWindowsPartV uses §A6.44 in its §0.4"; "… uses §R07.1.45 in its §1.1 (b)").

## N02 — In §2.2 (c) the letter `ρ` names two maps

Line 501 has "a model `m` over some `ρ`" (a ring map) and line 520 applies (b) with "`ρ = ρ_n`" (the matrix realisation). Another letter for the first would remove the clash.

## Verified sound

**Earlier findings.** The previous review (same head) had none. Its small corrections C01, C02 and format notes N01, N02 are not repaired, the folder being unchanged; they are repeated above after rechecking each.

**Adversarial table.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.3 / `det_mem_maximalIdeal_pow_of_rank` | `N = 0`; `[[2,1],[2,3]]` over ℤ, `𝔪 = 2ℤ`; `diag(1,p)`, `diag(p,p)` over ℤ_p | det 1 ∈ 𝔪⁰; reduction `[[0,1],[0,1]]` rank 1, det 4 ∈ 2ℤ; `p ∉ 𝔪²` (r = 1); `p² ∈ 𝔪²` (r = 0) | holds; exponent sharp | none |
| §0.3 route | columns of `M·Z` in the zero block; `R/𝔪^k`, k ≥ 1 | `M̄Z̄ = Ȳ⁻¹·(1_r ⊕ 0)` has those columns 0; a prime over `𝔪^k` contains `𝔪`, so `det Z` is a unit there | valid | none |
| §0.4 / `eq_map_of_resultant_tests_of_fixed` | degree 0; `P = X−1`, `Q = X`, `F = X+p` over ℤ_p; `Q = X − 1/p`, `F = X`; `ker ι` | `Res(1,0) = 0⁰ = 1`; `p` against unit `1+p`; `1/p ∉ ℤ`; `ker ι = (pⁿ)` forces `pⁿ = 0`, excluded | each hypothesis used; `ι` injective | none |
| §0.4, `R = W(κ)×W(κ)`, `s(x,y) = (F y, x)` | fixed points | `x = F y, y = x` gives `(x,x)`, `F x = x`: diagonal ℤ_p | hypotheses hold off domains | none |
| AbelianSchemesAndArithmeticModuli §A6.44 (used by §0.4) | irreducible `g` with multiplicities `m` in `Q`, `m′` in `P`, tests `g + c`, `c → 0` | `|c|^(m′·deg g)·C₁ ≤ |c|^(m·deg g)·C₂` forces `m′ ≥ m`; so `Q ∣ P`, equal degree; `P = X+p, Q = X, F = T+p²`: `p⁻¹ > p⁻²` | true; negative control fails as it must | none |
| §1.1 (a) | p = 2, n = 3, d = 2 in ℤ_(2), in ℤ; n = 8 | 3 a unit; 3 ∤ 4 in ℤ (π not local); 8 ∤ 4 | locality and `n ≤ p^d` needed | none |
| §1.1 (b) and its Lean form | `id`; `Fr : E → E^(p)`; `[p]` on E; scheme form of the hypothesis | `1 = p⁰`; `p = p¹`; `deg [p] = p² ≠ p`, kernel ring `k[u]/(u^(p²))` at the origin, `u^p ≠ 0`; `x∘F_T = F_A∘x`, so Lean's hypothesis is `a^p = ι(a)^p` on the kernel | holds; Frobenius hypothesis needed | none |
| FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45 (used by §1.1 (b)) | α_p, μ_p, `ker F²` on 𝔾_a; step (iv) | r = 1, order p (twice); dim Lie 1, order p², `X^p ≠ 0`; invertible `(D_i u_j)` gives `∂g/∂X_j(u) = 0`, minimal degree gives `∂g = 0`, exponents < p give g constant | holds; height one needed | none |
| §1.1 (c) | ordinary E/𝔽_p, `K = 𝔽̄_p`: `[p]`, `[p²]`, `Ver`, `Fr` | kernel ℤ/p, `f_vec = p = 0`, bound p attained; ℤ/p² not killed by p; `Ver`: `f_vec = 0`, kernel p ≤ p; `Fr`: kernel trivial | bound holds; hypothesis needed | none |
| §1.1 (d) | f étale, `p ∣ deg f`; f not étale | `ker q = ker f ∩ A[p]`, nontrivial by Cauchy, étale; `ker q = ker f ∩ ker Fr`, `Lie = ker Tan f ≠ 0`, so `deg q = p^(dim) > 1` | both cases as stated | none |
| §1.1 (e), (f) | `[n]`; dim 0; kernel comparison; Verschiebung | `det(n·1) = n^(2g) = deg [n]`; empty index set, det 1; `dim ker Tan f = dim coker Tan f ≤ dim coker Θ = dim ker Θ`; `det(P·E) = det P·p^g`, `deg Ver = p^g` | holds | none |
| §2.2 (a) | `ρ(i) = [[0,−1],[1,0]]`, `F = X`, `X−1`; Conventions witness `Res(X+p, X+p²)` | det 1 = `i·(−i)`; `det [[−1,−1],[1,−1]] = 2 = (i−1)(−i−1)`; `F(−p) = p² − p` | no sign | none |
| §2.2 (b), (f), Conventions on `P_G` | `E : y² = x³+x+1` over 𝔽_5 | points: 2+0+2+2+2+1 = 9, `a = −3`; `P_E = X² + (3/5)X + 1/5`, `P_E(0) = q⁻¹`; `b_E = X² + 3X + 5`; trace `−3 = 5·(−3/5)`; `π̂ = −3 − π` | holds | none |
| §2.2 (f) / `charpoly_eq_scaleRoots_of_degree_dvd_det` | g = 0; `p ≠ char k`, `ρ = T_ℓ`; `ρ = diag(φ₁, φ₁)` for E ordinary, p split; uniqueness of fitted `P` | both sides 1, trace 0; `deg = det`, χ = `b_G`; `deg f ∤ φ₁(f)²` when `v(φ₂ f) > v(φ₁ f)`; single roots of largest modulus cannot cancel in `∏(1 − βⁿ)`, so `P = P_G` | true; divisibility excludes wrong realisations | none |
| §2.2 (c) Verschiebung condition | `v = π̂_E`, `v = π_E`; passage to (b) | `π̂π = 5`; `π² = −3π − 5 ≠ 5`; apply to `τ_* x`, `φ∘τ = id`, `τ` fixes k | singles out the dual | none |
| §2.2 (d) | recursion; invariance; (C4) at `t_a`, `t_(a^p)`; order of factors with `V = [[1,T],[T²,0]]` | `O(n+1) = e_a(V)σ(O(n)) = O(n)e_(a^(pⁿ))(V)`; `σ(O) = σ(O(n))·e_a(V)` when `a^(p^(n+1)) = a`; `σ_W∘e_a = e_(a^p)`; `tr V(x)V(y)V(z) = 1 + xy² + yz² + x²z`, difference `(y−x)(z−x)(z−y)` | holds; order matters for d ≥ 3 | none |
| §2.2 (e), (g) | constant family `E × 𝔾`, `k = 𝔽_5`, `𝔽_25` | `5·4·(−3/5) = −12 = 4·(−3)`; `#E(𝔽_25) = 26 − (9 − 10) = 27`, trace `−1/25`, `25·24·(−1/25) = −24`; `det O = p^(dg)` from `b_G(0) = q^g` | sides agree | none |
| `isogeny_degree_eq_pow_of_frobenius_kills_kernel`, one-tactic probe | `rfl`, `simp`, `infer_instance`, `aesop` on all four theorems | none closes; `IsIsogeny` unfolds to finite and surjective only | not padding | none |
| C01 | merge-order chain against the README's suppliers | #9840 not in the chain; AbelianDualityAndLiftingPartII has no pull request; both cited in Conventions and Dependencies | sentence false | small correction |
| C02 | CrystalsAndSyntomicWindows §1.1 (e), (f) at #9840 | (f)(i): reduction, `p` regular; (e): `W(R)` weakly complete | wrong clause | small correction |

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 | AbelianSchemesAndArithmeticModuli §A6.44 | yes (added by this pull request) | yes | one-sided tests over ℚ_p, tests in ℤ[T] with `Res(Q,F) ≠ 0` |
| 1.1 | CrystalsAndSyntomicWindowsPartIII §3.3 | yes (#9802) | yes | (d): `Tan(q′)∘Tan(f̃) = Tan(f)∘Tan(q)`, `Tan f̃(i(εv)) = i′(ε L_f v)` |
| 1.1 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes (#9807) | yes | (g): (C1)–(C4); (C4) there also asks `p = 0` in the target, true for the fields used here |
| 1.1 | AbelianDualityAndLifting §§1.1 and 2.3 | yes (#9810) | yes | degree as rank at the origin; (image), (surjectivity criterion), (dim), (positive degree), (degree of a composite), (rank) |
| 1.1 | CrystalsAndSyntomicWindows (§§2.3 (b), (e)–(i), 3.4, 3.4 (a), (b), by the Dependencies) | yes (#9840) | yes | `pc(i v) = v^(p) − Mv`; (1) `ṽ` injective; kernels of isogenies |
| 1.1 | AbelianDualityAndLiftingPartII (§§1.1 (b), 1.2 (c), 3.5 (e), by the Dependencies) | yes (board design, accepted) | yes | reductions; universality; models |
| 1.1 | AbelianSchemesAndArithmeticModuli §A3.1 | yes (main) | yes | kernel finite locally free, torsor, rank of `f` = rank of kernel |
| 1.1 | SchemeAndStackFoundations §§3.8 and 4.1 | yes (main) | yes | `Ω¹ ≅ f^*e^*Ω¹`; étale iff formally étale |
| 1.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45 | yes (added by this pull request) | yes | order `p^(dim Lie N)` |
| 2.2 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | (e) packages, (g) comparisons |
| 2.2 | AbelianDualityAndLifting §2.3 | yes | yes | (Isog) |
| 2.2 | CrystalsAndSyntomicWindows (§§1.1 (c), (e), (f), 2.3 (b)) | yes | partly | weak completeness of `W` is in §1.1 (e), not (f) (C02) |
| 2.2 | AbelianDualityAndLiftingPartII (§§1.1 (a), 1.2 (e), 3.5 (e)) | yes | yes | (a)(iv) dagger-finite over a finite quotient; (UV); (Mod) |
| 2.2 | NeronModelsAndHeightsPartII (§§1.1 (a)–(c), 1.6) | yes (#9835) | yes | fitted polynomial; 1.6 proves the theorem for every good commutative group; Lean bodies identical to the restated three |
| 2.2 | AbelianSchemesAndArithmeticModuli §§A4.1, A6.1, A6.9, A6.10 and A6.11 | yes (main) | yes | rank 2g; degree 0 off isogenies; two polynomial lemmas; `P_α`, constant term `deg α`; `P_α = det(X − V_ℓ α)` |
| 2.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.18 | yes (main) | yes | fixed Witt vectors are ℤ_p, any field of characteristic p |

**Downstream use.**
- Downstream use: §2.2 (e), the trace identity (applied by FunctionFieldLeadingTermsPartIII, listed by FunctionFieldLeadingTermsPartIV; from the Summary and Downstream consumers), 8 clauses: crystal theory → CrystalsAndSyntomicWindowsPartIV §3.4 (g); `GW`, `rGW`, `σGW` → CrystalsAndSyntomicWindows §1.1 (c); abelian scheme with universal vector extension → AbelianDualityAndLiftingPartII §1.2 (c); model over `rGW` → AbelianDualityAndLiftingPartII §3.5 (e); `V_m` → CrystalsAndSyntomicWindowsPartIV §3.4 (e); `tr(A_x)` → NeronModelsAndHeightsPartII §1.1 (a); `e_a`, `W(k)` → CrystalsAndSyntomicWindows §1.1 (e), (f), Mathlib `WittVector`; `O(V, d, a)` → §2.2 (d). Not statable at the pins (no universal vector extensions, models or packages in either library), as the module docstring says.
- Downstream use: §2.2 (f) in Lean, 7 clauses: `G`, `End G`, `[q]` → Tau Ceti `AbelianVariety`, `End`, `mulBy`; `P` → `IsFittedToCounts`; `R`, `ι`, `s`, `ρ` → Mathlib; degree → Mathlib `Scheme.Hom.finrank` at `zeroPoint`; isogeny → Tau Ceti `AbelianVariety.IsIsogeny`; `τ_*` → `transportHom`; `b_G`, trace → Mathlib `scaleRoots`, `nextCoeff`. Elaborates.
- Downstream use: §1.1 (e), 5 clauses: local reduction → AbelianDualityAndLiftingPartII §1.1 (b), Mathlib `IsLocalHom`; model → AbelianDualityAndLiftingPartII §3.5 (e); comparison → CrystalsAndSyntomicWindowsPartIV §3.4 (g); degree → AbelianDualityAndLifting §2.3; inputs → AbelianDualityAndLifting §2.3, CrystalsAndSyntomicWindows §3.4.

Overlap check: read CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII, CrystalsAndSyntomicWindowsPartIII, CrystalsAndSyntomicWindowsPartIV and FunctionFieldLeadingTerms (the open-by-vocabulary list; the other two lists are empty); nothing shared. The first, third and fourth list this roadmap among their consumers with the sections it cites; FunctionFieldLeadingTerms owns trace sums of commutative groups over a scheme, later in the merge order, and this roadmap writes out the one finite sum of §2.2 (e) without owning the notion.

Dependency check: `depcheck: 164 roadmaps, 1106 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ece7efb6978e`.

- Source locators checked against the text: 25. OAI26lib (17): Corank corank, cast_dvd_power; Recover recovery, frobenius_recovery (domain, characteristic 0, injective `i`, `s`, `j`, natural number: as §0.4 says); Height degree_height (the inequality); CDegree detDiv, fieldRep, field_div; Criterion det_matrix (domain), criterion; CrystalSpec orbitProd (factors in the order `a, a^p, …`), CrystalTrace; CrystalInstance VCondition, fibreTrace, realize_one, realize, instCrystalTrace (six class arguments). OAI26TCD (6): §1.2 p. 2, Definition 13.5 p. 64, Definition 13.10 p. 68, (13.2) p. 69, Lemma 13.12 and §13.4.1 p. 70, pages read from the running heads. Stix (2): Proposition 48 and §8.5 naming Demazure II.5.
- Library declarations opened at the pins: Tau Ceti `Matrix.pow_finrank_residueKer_dvd_det` (LinearAlgebra/Matrix/ResidueKernel.lean), `det_mem_prod_col_ideals`, `rank_map`, `det_aeval_eq_resultant`, `formallyEtale_iff_bijective_mapBaseChange`, `padicConstants`, `padicConstants_injective`, `frobenius_eq_self_iff`, `exists_padic_charpoly`, `weakCompletion`, `IsFrobeniusLift`, `tangentSpaceMap`, `derivationLinearEquivTangentKer`, `Monic.eq_of_forall_valuation_resultant_eq`, `finrank_hom_hom_left`, `AbelianVariety.IsIsogeny`, `End`, `mulBy`, `zeroPoint`, `toOverHom`; Mathlib `exists_rank_normal_form`, `charpoly_mul_comm'`, `resultant_map_map`, `resultant_eq_prod_eval`, `resultant_mul_left`, `trace_eq_neg_charpoly_coeff`, `scaleRoots`, `aeval_algHom_apply`. No universal vector extension in either library.
- Cross-roadmap citations resolved: 16 rows over 10 roadmaps, on main, at the open heads (#9840, #9802, #9807, #9810, #9835) or in the accepted board design of AbelianDualityAndLiftingPartII; one points at the wrong clause (C02).
- Automatic checks: every check of the worker passed; my runs of the dependency and section checks are above. Elaboration of `Suggested.lean`: four `sorry` warnings and nothing else. `#check` of the four theorems and two definitions agrees with the README (no binder lost). Changes outside the three folders: none.
- Duplication: §0.3 is not in Mathlib or Tau Ceti (the library has the local principal case only); §A6.44 and §R07.1.45 are stated nowhere else on main (A6.9 is two-sided; R07.1 mentions Stix Proposition 48 only inside a proof).
- Filed text: 13 sections compared (§1 (a)–(e), additions (1), (2), §2 (a)–(e), the recovery lemma); departures: none. The additions sit at the ids the placement rule gives (§A6.44, §R07.1.45); the family's filed numbering follows the suppliers' ids; the filed citation of TransferToTheTorus §1(c) is carried by writing the sum out in §2.2 (e), that roadmap being outside the merge order; the status "proved in the collection's Lean development" of §2 (e) is carried.
- Beyond the filed text: §0.3, §1.1 (f), §2.2 (f) with its form without the inputs and its Lean statement, §2.2 (g), the twisted conjugation of §2.2 (d); each is in the table above.

Source independence: 25 locators verified and 5 further passages compared with 3 sources (OAI26lib, OAI26TCD, Stix 2012): the statement of §0.4 against Recover's header and frobenius_recovery, the route of §1.1 (e) against detDiv, the definition in §2.2 (c) against VCondition and its docstring, §2.2 (b) against criterion and its docstring, the paragraph on the manuscript against OAI26TCD §1.2 and Lemma 13.12; one clause of about a dozen words stating a fact is shared with OAI26TCD §1.2, nothing else. Largest share OAI26lib, about 41 of 49 locators. Contents compared with OAI26lib's FrobeniusPolynomials folder: independent; the order of §1.1 (a)–(e) and §2.2 (c)–(e) is forced ((e) needs (a)–(d), (d) needs (b); §2.2 (e) needs (c), (d)), and Layer 0, §1.1 (f), §2.2 (f), (g) have no counterpart there.

Research link: §2.2 (e) is an input of OAI26lib's formal proof of the Birch–Swinnerton-Dyer formula over function fields (CrystalSpec, CrystalInstance), which DivisorClassesOnSurfacesOverFiniteFields states given named inputs; §2.2 (f) follows the degree, determinant and resultant route of AbelianSchemesAndArithmeticModuliPartII §F1.3; §1.1 (b) is Demazure 1972, Ch. II §5. Rests on the README and OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by…”) meets the published, personal and fit tests for the degree, trace-identity and realisation headlines and the crystal notions, all in OAI26lib's FunctionFieldBSD folder; field: arithmetic geometry; height one: Demazure, Springer LNM 302, 1972 (checked in Stix's bibliography); no cited source is the pull request author's; lowest rung extends Tau Ceti's determinant bound.

## Not verifiable

- Demazure 1972, Ch. II §5: recorded as uncertified, no legal copy; only Stix §8.5's reference to it was read.
- Stix 2012, the printed page of Proposition 48: the text shows no running page number near it; it lies on the 43rd page of the file, which agrees with the "p. 43" cited.
- The OAI26lib files outside the sample (Spec, DetSpec, IsogenySpec, ASSpec, UVSpec, ModelSpec, Devissage, VecBound, SmallFactor, Assembly/BirchSwinnertonDyer, RingTheory/Frobenius/Finite, AbsoluteDerivation/Evaluation): not opened in this round.

## Source issues

- none

## For the human reviewers

- none

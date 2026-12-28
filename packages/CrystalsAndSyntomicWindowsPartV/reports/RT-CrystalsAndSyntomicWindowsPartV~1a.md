<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48393#issuecomment-8148725752 -->
Red team round 1 pass a (claude) of 6752b5f

Verdict: needs_changes

**Source independence:** 9 passages compared with 3 sources (Stix12: Proposition 48 and its proof against §R07.1.45 and §1.1 (b), a different argument, through derivations where the source uses differentials; OAI26TCD: five passages against the last paragraph of §2.2; OAI26lib: `orbitProd` and `CrystalTrace` against §2.2 (d), (e) and the module docstring), none shared beyond formulas and standard names; five further passages of prose (the Conventions on reductions, the routes of §0.3 and §1.1 (c), the docstring of §0.4, the unit §A6.44) have no prose counterpart, the cited source being Lean code; largest share OAI26lib, about 40 of 48 locators; contents compared with OAI26lib by the file names the Provenance gives, its folder listing not being in the cache: §1.1 (a)–(e) and §2.2 (a)–(e) each restate one or two files, in an order that §1.1 (e) "needs (a)–(d)", §1.1 (d) "needs (b)" and §2.2's needs of §0.4 and §1.1 force, while Layer 0, §1.1 (f), §2.2 (f), (g) and the three-layer division are the roadmap's own: independent. Demazure 1972 was not read (uncertified).

**Research link:** §2.2 (e) is an input, at the characteristic, of the formal proof in the OpenAI collection that the Birch–Swinnerton-Dyer formula for abelian varieties over global function fields follows from finiteness of one primary part of Ш, the reduction Kato–Trihan state (Invent. Math., cited at OAI26TCD p. 2); rests on the README Summary and OAI26TCD.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the trace identity, the degree bound and the trace criterion, carried by OAI26lib (github.com/openai/math, not refereed); height one is Demazure, Lecture Notes in Mathematics 302, Springer 1972 (not opened) and Stix's 2012 notes; field arithmetic geometry; no cited author matches the pull request's author; Layer 0 is statable at the pins.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The gloss of the input (Mod) drops "`p` is a non-zero-divisor of `R`", and as written the input is false, so every statement "given the six inputs" would be vacuous

   A reader takes the six inputs from the Conventions, where they are written out so that the statements
   of §§1.1 and 2.2 can say "given (Mod)". The bullet (Mod) (Conventions, Inputs, README lines 161–162)
   reads: models exist over a reduction of a weakly complete dagger-finite ring onto a field. Take
   `R = k = 𝔽_p` and `π = id`. Then `R` is weakly complete at `p` (every ring with `p = 0` is, by
   AbelianDualityAndLiftingPartII §1.1 (a) (i)), dagger-finite at `p` (a quotient of `ℤ† = ℤ_p`), and `π`
   is a reduction at `p` onto a field (onto, with kernel `0 = pR`). But a model over `π` has, as part of
   its data, that `p` is a non-zero-divisor of `R` (the README's own definition of a model, line 90, and
   AbelianDualityAndLiftingPartII §3.5 (e)), and `p = 0` is a zero divisor of `𝔽_p`. So no model over this
   `π` exists, not even for the trivial group, and (Mod) as glossed is false; a theorem that assumes a
   false input asserts nothing. The supplier's class has the hypothesis: AbelianDualityAndLiftingPartII
   §3.5 (e) states (Mod) for "`R` weakly complete at `p` with `p` a nonzerodivisor, `R` dagger-finite at
   `p`, and `π : R → k` a reduction at `p`", and the README's own route of §2.2 (c) checks exactly this
   before it applies (Mod) ("`W` is weakly complete, `p` is a non-zero-divisor on it and `π_W` is a
   reduction at `p` …, and `W` is dagger-finite"). The smallest repair is in the bullet: "(Mod), models
   exist over a reduction at `p`, onto a field, of a ring weakly complete and dagger-finite at `p` on
   which `p` is a non-zero-divisor (AbelianDualityAndLiftingPartII §3.5 (e))". On the instance above the
   repaired input says nothing, as it should, since `p` is a zero divisor of `𝔽_p`.

One finding (P2), four small corrections and two format notes. The finding is a dropped hypothesis in
the gloss of one of the six inputs; every stated theorem, Check and worked example that I recomputed is
correct, the three Lean statements say what the README says, and both mechanical checks are clean.

## C01 — The two consumers are named in the present tense, but both are filed targets with no design

The Summary (lines 7–9) and `## Downstream consumers` (lines 683–685) say that
FunctionFieldLeadingTermsPartIII "applies" §2.2 (e) and that FunctionFieldLeadingTermsPartIV "lists"
it among the inputs of its assembly. On the board both are filed targets only (a filed text and a
triage, no design, no README), and neither is in the merge order, exactly as TransferToTheTorus, which
Scope and ownership already calls "a planned roadmap". A reader who looks for the section that applies
§2.2 (e) finds none. Say "the planned roadmaps FunctionFieldLeadingTermsPartIII and
FunctionFieldLeadingTermsPartIV, by their filed targets, apply … and list …", as the sentence on
TransferToTheTorus does.

## C02 — `TauCeti.derivationLinearEquivTangentKer` is stated for a commutative Hopf algebra, not for a commutative bialgebra

The contract entry under `### From Tau Ceti` (lines 824–826) and step (iii) of the added unit
§R07.1.45 describe the declaration as one "for a commutative bialgebra". At the pin it stands in the
section `Hopf` of `TauCeti/Algebra/AlgebraicGroup/Tangent/Basic.lean`, with the binders
`[CommSemiring A] [HopfAlgebra R A]`: the tangent kernel is a subgroup of the convolution group, which
needs the antipode. The use is sound, because the coordinate ring of a finite group scheme is a Hopf
algebra; only the description is wrong. Write "for a commutative Hopf algebra" in both places.

## C03 — The Example of Layer 0 calls `s(P) = P` "the hypothesis of §R07.2.19 without its conjugating matrix", which is not what §R07.2.19 assumes

FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.19 assumes a matrix identity, `T = B σ(T) B⁻¹`, and
its proof sketch derives from it that the characteristic polynomial of `T` is fixed by `σ`. Dropping the
conjugating matrix from that hypothesis gives `T = σ(T)`, which is stronger than `s(P) = P` and is not
what §0.4 assumes (README line 274). The sentence means the invariance of the characteristic
polynomial; say "the hypothesis `s(P) = P` is then the invariance that the proof of §R07.2.19 derives
from its conjugation hypothesis".

## C04 — The second Example of Layer 1 presents the Verschiebung between two points of one model as a case of §1.1 (e), which is stated at identity points only

Line 452 says the degree `p^(dim A)` of the Verschiebung divides `det(P · E)` "as the divisibility of
(e) has it for homomorphisms between points of models". §1.1 (e) and its general form are about the
identity points `o_m`, `o_n` of models over one reduction `π`; the matrix `c(t_(a^p), t_a)(Ver)` of (C4)
is taken at two different points of one model and is not an instance. The divisibility itself is true
(`det(P · E)` is a unit times `p^(dim A)`, `P` being invertible). Write "in agreement with the
divisibility of (e)".

## N01 — The Summary's sentence on §0.4 (lines 45–47) omits "of the same degree" and reads "with `p`-integral coefficients" as if it were a hypothesis on `Q`; in §0.4 the first is a hypothesis and the second a conclusion.

## N02 — The module docstring and the Acceptance-test bullet say the general form of §1.1 (b) lacks a `k`-linear tangent map at the identity for group schemes over a field. That is true of the pins; a short definition by dual-number points (the kernel of `G(k[ε]) → G(k)` with `c` acting through `ε ↦ cε`, the README's own definition of `Tan`) would make it statable, should the author wish to state the filed generality as well.

## Verified sound

**Declarations of `Suggested.lean` (3 read, every line of the file read).**

| declaration | section | context (binders, instances) | README side | Lean side | result |
|---|---|---|---|---|---|
| `det_mem_maximalIdeal_pow_of_rank` | §0.3 | `[CommRing R]`, `[Fintype n] [DecidableEq n]`, `𝔪` with `[𝔪.IsMaximal]`; no `variable` block | `det M ∈ 𝔪^(N − r)`, `r` the rank over `R/𝔪` | `M.det ∈ 𝔪 ^ (card n − (M.map (Quotient.mk 𝔪)).rank)`; the subtraction is not junk since `rank ≤ card n` | agree |
| `eq_map_of_resultant_tests_of_fixed` | §0.4 | `[Fact p.Prime]`, `[CommRing R] [Nontrivial R]`, `hR`, `ι`, `s`, `hs`, `hP`, `hsP`, `hQ`, `hdeg`, `htest` all own binders | `Q₀ ∈ ℤ_p[X]` with image `Q` in `ℚ_p[X]` and image `P` under `ι`; `j(P) = Q` for every `j` to a `ℚ`-algebra | the same conjunction; resultants at natural degrees (`Polynomial.resultant` defaults), `F` mapped to `ℚ[X]` and `R[X]` | agree |
| `isogeny_degree_eq_pow_of_frobenius_kills_kernel` | §1.1 (b), abelian varieties | `[Field K]`, `[Fact p.Prime] [CharP K p]`, `hf`, `hker` over `T : Scheme.{u}` with `p = 0` in `Γ(T, ⊤)` | `deg f = p^(dim ker Tan f)`; kernel killed by the `p`-power map on every ring of characteristic `p` | rank of `f` at `B.zeroPoint` equals `p ^ finrank K (ker (tangentSpaceMap f))`; the hypothesis says `F_T ≫ x = F_T ≫ t ≫ 0_A`, the zero point over `Frob ∘ t` | agree; README scopes the Lean form to abelian varieties and says so |

No `set_option`, no `lemma`, no sorry'd data, no `variable` block, imports are individual modules. None
of the three follows by one tactic or one library lemma (§0.3 needs the rank normal form and a lift;
the pin has only the local principal case). Headlines of the Summary: degree against determinant (not
statable: no universal vector extensions, models or comparisons at the pins; I searched the pinned Tau
Ceti and Mathlib for them), traces from matrix realisations (not statable: no Frobenius polynomial of a
commutative group and no Tate module of `TauCeti.AlgebraicGeometry.AbelianVariety` at the pins), the
trace identity (not statable, same carriers), height one (stated for abelian varieties). Each
unstatable one is named in the module docstring with what it lacks.

**Adversarial pass (bold README targets and conventions; 17 rows).**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.3 | `N = 0`; `[1]` over `ℤ`, `𝔪 = 2ℤ`; `[[2,1],[2,3]]` over `ℤ`, `𝔪 = 2ℤ`; `diag(1,…,1,p)`, `diag(p,p)` over `ℤ_p`; a field | `1 ∈ 𝔪⁰`; `1 ∈ ℤ`; reduction `[[0,1],[0,1]]` of rank 1, `det = 6 − 2 = 4 ∈ 2ℤ`; `p ∈ 𝔪¹ ∖ 𝔪²`, `p² ∈ 𝔪²`; singular matrix has `det = 0` | true; route sound (`det Z` is a unit modulo `𝔪^(N−r)` because that quotient is local) | none |
| §0.4 | degree 0 with `F = 0`; `R = ℤ_p`, `s = id`, `P = X − 1`, `Q = X`, `F = X + p`; `Q = X − 1/p`, `F = X`; `R = W(κ)²`, `s(x,y) = (F(y), x)` | `Res(1,0) = 0⁰ = 1` on both sides; `Res(Q,F) = p`, `Res(P,F) = 1 + p`, `p ∤ 1 + p`; `Res = 1/p ∉ ℤ`; fixed points `(x,x)` with `F(x) = x` | true; `ι` injective since `p^k ≠ 0` in `R` | none |
| added §A6.44 | degree 0; `P = X + p`, `Q = X`, `F = T + p²`; `P = X`, `Q = X − 1`, `F = T − 1 + p`, also `p = 2` | empty products; `|p² − p| = p⁻¹ > p⁻² = |p²|`; `|p − 1| = 1 > p⁻¹` | true; the induction is sound (the tests `F + p^N` have `Res(Q, ·) ≠ 0` for all but `deg Q` values of `N`, both when extending and after cancelling `Res(d, F)`) | none |
| added §R07.1.45 | `α_p`, `μ_p`, trivial group, unitriangular Frobenius kernel, `ker` of `p²`-power on `𝔾_a` | `r = 1`, order `p`; `u = X − 1`, `u^p = X^p − 1 = 0`; `r = 0`; `r = 3`, order `p³`, `Δ(z)` not cocommutative; `dim Lie = 1`, order `p²`, `X^p ≠ 0` | true; `D_i = (id ⊗ d_i) ∘ Δ` is a derivation with `ι ∘ D_i = d_i` (recomputed from the counit laws), minimal-degree argument sound | none |
| §1.1 (a) | `3 ∣ 4` in `ℤ_(2)` and in `ℤ`; `8 ∣ 4` in `ℤ_(2)`; `p = 0` in `R` | unit `3`; `3 ∤ 4` in `ℤ` (`π` not local); `8 ∤ 4`; `R = k`, `0^(dim ker) ∣ 0` | true | none |
| §1.1 (b) | `id`; relative Frobenius of `E`; `[p]` on `E` ordinary and supersingular; characteristic 0 | `1 = p⁰`; `p = p¹`; `deg = p² ≠ p`, hypothesis fails (`e^p = e ≠ 0`, `u^p ≠ 0` in `k[u]/(u^(p²))`); hypothesis vacuous, `deg [2] = 4`, so the characteristic is needed | true | none |
| §1.1 (c) | `[p]`, `[p²]` on ordinary `E`, `K = 𝔽̄_p`; `f = 0` on `E/𝔽_2` with `E(𝔽_2) = ℤ/2`, `K = 𝔽_2`; étale isogeny with kernel `(ℤ/p)^r` | `#ker = p = p¹`; `ℤ/p²` not killed by `p`; `2 ≤ 2¹`; `dim ker f_vec = dim Lie(μ_p^r) = r`, bound attained | true | none |
| §1.1 (d) | `[p]` on ordinary `E`; `Ver : E^(p) → E` | `q = Fr`, `deg q = p ≤ p¹`, `r = Ver`; `q = Ver` with `p` points, `r` an isomorphism | true | none |
| §1.1 (e), (f) | `[n]`; `dim A = 0`; `p ∤ deg f` | `det(n·1) = n^(2g) = deg [n]`; empty index set, `det = 1`; `deg f` a unit | true; the kernel comparison recomputed (`dim coker Tan f ≤ dim coker Θ`, equal dimensions) | none |
| Frobenius polynomials (Conventions) | `E : y² = x³ + x + 1` over `𝔽_5` | points: `x = 0,2,3,4` give two each, `x = 1` none, with `∞`: `9`; `a = −3`; `P_E = X² + (3/5)X + 1/5`, `P_E(1) = 9/5 = #E/q`; `b_E = X² + 3X + 5` | true | none |
| Resultants (Conventions) | `Res(X + p, X + p²)` | `F(−p) = p² − p`, no sign; Mathlib `Polynomial.resultant_eq_prod_eval` reads `lc(f)^n · ∏ g(roots of f)` | true | none |
| §2.2 (a) | `ρ(i) = [[0,−1],[1,0]]`, `F = X`, `F = X − 1` | `det = 1 = i·(−i)`; `det [[−1,−1],[1,−1]] = 2 = (i − 1)(−i − 1)` | true | none |
| §2.2 (b), (f) | `E` above; `g = 0`; `p ≠ char k` | `χ = X² + 3X + 5`, trace `−3 = 5·(−3/5)`, `det = 5 = q^g`; both sides `1`, traces `0`; `b_G` still integral | true; next coefficient of `q^(2g) P_G(X/q)` is `q` times that of `P_G`, `b_G(0) = q^(2g)·q^(−g)` | none |
| §2.2 (c) | `v = π̂_E`, `v = π_E` | `π̂ π = 5`; `π² = −3π − 5 ≠ 5`; matrix sizes: `B` is `J × I`, `D` is `I × J`, `X^(#I) χ(BD) = X^(#J) χ(DB)` matches `Matrix.charpoly_mul_comm'` | true | none |
| §2.2 (d) | `d = 0, 1, 2`; `V = [[1,T],[T²,0]]` at `x, y, z`; twisted conjugation | `O = 1`; `Ψ²(y) = e_a(V) e_(a^p)(V) σ²(y)`; trace difference `xy² + yz² + x²z − zy² − yx² − z²x = (y − x)(z − x)(z − y)`; product telescopes to `e_a(U) O e_(a^(p^d))(U)⁻¹` | true; (C4) applied with `x = t_a`, `y = t_(a^p)` in the direction of CrystalsAndSyntomicWindowsPartIV §3.4 (g) | none |
| §2.2 (e), (g) | constant family `E × 𝔾`, `k = 𝔽_5` and `𝔽_25` | `5·4·(−3/5) = −12`; `#E(𝔽_25) = 26 − (9 − 10) = 27`, trace `−1/25`, `25·24·(−1/25) = −24`; wrong variants `−12/5`, `−60`; `det O = p^(dg) ∏ e(det P)` | true; product order agrees with OAI26lib line 40 (`List.range d`, factor `i` at `a^(p^i)`), factor `p^d` with OAI26lib line 48 | none |
| the six inputs (Conventions) | `R = k = 𝔽_p` for (Mod); supplier clauses for (UV), (AS), (FP), (Isog) | (Mod) false as glossed; the others agree with their suppliers | one defect | R01 |

Checks tested: 26 (all the Checks of §§0.3, 0.4, 1.1, 2.2 and of the two added units), none false or
vacuous. Targets read: every clause of §§0.3, 0.4, 1.1 (a)–(f), 2.2 (a)–(g), and both added units.

**Pinned declarations opened (27).** Mathlib: `Matrix.exists_rank_normal_form` (square matrix over a
field, a permutation `e`, as the README says), `Matrix.charpoly_mul_comm'`, `Matrix.charpoly_mul_comm`,
`Matrix.charpoly_map`, `Matrix.trace_mul_comm`, `Matrix.trace_eq_neg_charpoly_coeff` (`[Nonempty n]`,
as the contract says), `Polynomial.resultant`, `Polynomial.resultant_eq_prod_eval`,
`Polynomial.resultant_map_map`, `Polynomial.resultant_mul_left`, `Polynomial.aeval_algHom_apply`,
`exists_prime_orderOf_dvd_card`, `WittVector.frobeniusEquiv`, `WittVector.instIsDomain`,
`WittVector.constantCoeff`, `AlgebraicGeometry.Scheme.Hom.finrank`, `PadicAlgCl`. Tau Ceti:
`Matrix.pow_finrank_residueKer_dvd_det` (local ring, `maximalIdeal R = span {ϖ}`),
`Matrix.det_mem_prod_col_ideals`, `Matrix.rank_map`, `Matrix.det_aeval_eq_resultant`,
`TauCeti.formallyEtale_iff_bijective_mapBaseChange`, `TauCeti.WittVector.padicConstants`,
`padicConstants_injective` (`[Nontrivial k]`), `frobenius_eq_self_iff` (`[IsDomain k]`),
`exists_padic_charpoly`, `TauCeti.Dagger.weakCompletion`, `TauCeti.DeltaRing.IsFrobeniusLift`,
`AbelianVariety.IsIsogeny`, `AbelianVariety.tangentSpaceMap`, `Scheme.frobenius`,
`TauCeti.GroupScheme.degree`, `finrank_hom_hom_left`, `derivationLinearEquivTangentKer` (C02),
`Polynomial.Monic.eq_of_forall_valuation_resultant_eq` (two-sided, monic tests over `ℤ_p`: it does not
give §A6.44). No pinned declaration proves §0.3, §0.4 or the Lean form of §1.1 (b).

**Supplier citations.** The six family suppliers (CrystalsAndSyntomicWindows,
CrystalsAndSyntomicWindowsPartIII, CrystalsAndSyntomicWindowsPartIV, AbelianDualityAndLifting,
AbelianDualityAndLiftingPartII, NeronModelsAndHeightsPartII) are accepted designs on the board, earlier
in the merge order; I read each cited clause in the design README. The others are on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 | AbelianSchemesAndArithmeticModuli Layer A6 (§A6.44, added) | the added unit; A6.43 is the last unit of Layer A6 on main and A6.44 is free | yes | one-sided test for monic `P`, `Q` over `ℚ_p`; not stated on main (A6.9 and AbelianSchemesAndArithmeticModuliPartII §F2.3 are two-sided) |
| 1.1 | CrystalsAndSyntomicWindows §2.3 (b), (e), (f), (g), (h), (i) | yes | yes | `V ∘ Fr = p`; unique lift `f̃` with `L_f` commuting with ring maps; dimensions `n`, `2n`; tangent sequence and base change; `pc(i v) = v^(p) − Mv`; `ṽ(A(Frob)(q x)) = p·x` |
| 1.1 | CrystalsAndSyntomicWindows §3.4, §3.4 (a), §3.4 (b) | yes | yes | headline (1): `ṽ` injective; fibrewise criterion; kernel algebra of dimension `deg f` with a universal point |
| 1.1 | CrystalsAndSyntomicWindowsPartIII §3.3 (d) | yes | yes | `Tan(q′) ∘ Tan(f̃) = Tan(f) ∘ Tan(q)` and `Tan(f̃)(i(εv)) = i′(ε L_f(v))` |
| 1.1 | CrystalsAndSyntomicWindowsPartIV §3.4 (g) | yes | yes | (C1)–(C4) word for word in substance; direction of (C4) as the README has it |
| 1.1 | AbelianDualityAndLifting §§1.1 (g), 2.3 | yes | yes | tangent modules with `ε ↦ aε`; degree = `Scheme.Hom.finrank` at the origin; the six clauses of (Isog) are there under those names |
| 1.1 | AbelianDualityAndLiftingPartII §§1.1 (b), 1.2 (c), 3.5 (e) | yes | yes | reduction at `p`; universal vector extension (includes: `A` an abelian scheme of relative dimension `n`); models, (Mod) with `p` a nonzerodivisor (R01) |
| 1.1 | AbelianSchemesAndArithmeticModuli §A3.1 | yes, main | yes | kernel finite locally free of rank the degree; an isogeny is a torsor under its kernel |
| 1.1 | SchemeAndStackFoundations §§3.8 and 4.1 | yes, main | yes | `Ω¹_(G/S) ≅ f^* e^* Ω¹_(G/S)`; `etale_iff_formallyEtale` for morphisms locally of finite presentation |
| 1.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory Layer R07.1 (§R07.1.45, added) | the added unit; R07.1.44 is the last unit of Layer R07.1 on main and R07.1.45 is free | yes | order `p^(dim Lie N)` under trivial Frobenius; not stated on main (§R07.1.14 only uses the count for Frobenius kernels of `p`-divisible groups) |
| 2.2 | CrystalsAndSyntomicWindows §§1.1 (c), (e), (f), 2.3 (b) | yes | yes | `GW`, `σ` a Frobenius lift; `ev_u ∘ σ = ev_(u^p)`, `F ∘ ev_u = ev_u ∘ σ`; `π_W` a reduction, `p` regular |
| 2.2 | CrystalsAndSyntomicWindowsPartIV §§3.4 (e), (g) | yes | yes | (L3) `P` invertible, `V = P·E`, naturality `φ(P_(s,σ)) = P_(φ∘s,σ′)` |
| 2.2 | AbelianDualityAndLifting §2.3 | yes | yes | (surjectivity criterion), (rank) |
| 2.2 | AbelianDualityAndLiftingPartII §§1.1 (a), 1.2 (e), 3.5 (e) | yes | yes | (iv): weakly complete with a reduction onto a finite ring is dagger-finite; (UV) over a principal ideal domain; (Mod) (field) |
| 2.2 | NeronModelsAndHeightsPartII §1.1 (a), (b), (c) | yes | yes | fitted polynomial and trace; (iv) characteristic polynomial of `σ_*` with `σ(x)^q = x`, (v) degree `2d`, (vi) `P_G(0) = q^(−d)`; the hypothesis |
| 2.2 | AbelianSchemesAndArithmeticModuli §A6.9 | yes, main | yes | second lemma, `det G(M) = ∏ G(a_i)` |
| 2.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.18 | yes, main | yes | for every field `k` of characteristic `p`, no perfectness |
| A6.44 (added) | AbelianSchemesAndArithmeticModuli A6.9 | yes, main | yes | the two-sided lemma it stands beside |
| R07.1.45 (added) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 | yes, main | yes | `F_G` |
| R07.1.45 (added) | SchemeAndStackFoundations §0.29 | yes, main | yes | relative scheme Frobenius |

Comparison-only citations, each found on main under the cited id: AbelianSchemesAndArithmeticModuli
§§A6.1, A6.10, A6.11; AbelianSchemesAndArithmeticModuliPartII §§F1.1, F1.3, F2.3;
AbelianVarietiesOverFiniteFields §§1.2, 6.2; PadicDifferentialEquationsAndRigidCohomology §§RD.6.23,
RD.7.7; FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.19; KloostermanSheavesAndBesselIsocrystals
§4.4; DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 (its open head). Sibling citations checked:
33 (20 rows above and 13 comparison ids).

**The two additions.** Each is placed after the last unit of its layer in that layer's own form (a
`###` heading with the next free id; the needs line written as the layer's units write it), is stated
at the supplier's generality (any prime, any monic pair over `ℚ_p`; any field of characteristic `p`,
group not necessarily commutative), carries no record line and no gap, and derives its statement in its
own text. §R07.1.45 cites Stix 2012, Proposition 48, p. 43 and Demazure 1972, Chapter II, §5, both
locators the README's References give; the supplier's README already cites Stix's Proposition 48 for
the same count in §R07.1.14. Neither supplier states its headline sections of these layers in
`Suggested.lean` at this granularity (A6.9 has no declaration there), so no Lean addition is owed.

**Ownership.** Searched main for the height-one structure theorem, the one-sided resultant test and
the determinant bound over a maximal ideal, by object: no owner. I searched the READMEs on main and the board's packages; no declaration of
`Suggested.lean` has the qualified name of another roadmap's.

**Mechanical checks.** Dependency check, output: `depcheck: 160 roadmaps, 1041 edges, 0 problem(s)`
(no UPWARD, CYCLE or moved line). Section check, output:
`sections: 0 finding(s) against 3114d0804d68 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
The earlier repair's reason for keeping the family's ids in the `### Dependencies` paragraphs instead
of on the `*Needs:*` lines (the section check cannot yet resolve roadmaps that are board packages)
holds, and I do not raise it again. No pull-request number, process word, machine path, `gap:` token or
"must provide" in the README, the Lean file or the added units. The pull request changes only the
package folder.

**Sources.** Locators verified: 8. Stix 2012, Proposition 48 with its proof, printed p. 43 (Stix12 line
2269), and the reference to Demazure, Chapter II.5, at the head of its §8.5 (Stix12 line 2219).
OAI26TCD: §1.2, p. 2 (line 52: at good reduction `P_v(1)` counts points); Definition 13.5, p. 64 (line
3199); Definition 13.10, p. 68 (line 3401); (13.2), p. 69 (line 3414); Lemma 13.12 and §13.4.1, p. 70
(lines 3476, 3501). OAI26lib, FrobeniusPolynomials/CrystalSpec.lean: `orbitProd` and the class
`CrystalTrace` (lines 37–50) agree with §2.2 (d) and (e) in the order of the factors, the factor `p^d`
and the fraction field of `W(k)`.

Filed text: 19 sections compared (scope and statuses; owned elsewhere; notation and the crystal; §1 (a)–(e); additions (1) and (2); §2 (a), (b) with "what tr is", the recovery lemma, the class arguments, (c), (d), (e), the comparison; the Needs and Source lines; why it matters); departures: none

Three rows of the package's table were checked in particular: §1 (a) is carried as the citation of Tau Ceti's `Matrix.pow_finrank_residueKer_dvd_det` (the filed first claim is its case `ϖ = p`); the two additions keep their filed statements and move to the end of their layers, as additions must; and the filed citation of TransferToTheTorus §1 (c) for the trace sum is not a supplier citation because that roadmap is a filed target outside the merge order, so the sum is written out in §2.2 (e) and the roadmap named in Scope and ownership, which is how a notion owed to a later roadmap is carried.

Source independence: 9 passages compared with 3 sources (Stix12: Proposition 48 and its proof against §R07.1.45 and §1.1 (b), a different argument, through derivations where the source uses differentials; OAI26TCD: five passages against the last paragraph of §2.2; OAI26lib: `orbitProd` and `CrystalTrace` against §2.2 (d), (e) and the module docstring), none shared beyond formulas and standard names; five further passages of prose (the Conventions on reductions, the routes of §0.3 and §1.1 (c), the docstring of §0.4, the unit §A6.44) have no prose counterpart, the cited source being Lean code; largest share OAI26lib, about 40 of 48 locators; contents compared with OAI26lib by the file names the Provenance gives, its folder listing not being in the cache: §1.1 (a)–(e) and §2.2 (a)–(e) each restate one or two files, in an order that §1.1 (e) "needs (a)–(d)", §1.1 (d) "needs (b)" and §2.2's needs of §0.4 and §1.1 force, while Layer 0, §1.1 (f), §2.2 (f), (g) and the three-layer division are the roadmap's own: independent. Demazure 1972 was not read (uncertified).

Research link: §2.2 (e) is an input, at the characteristic, of the formal proof in the OpenAI collection that the Birch–Swinnerton-Dyer formula for abelian varieties over global function fields follows from finiteness of one primary part of Ш, the reduction Kato–Trihan state (Invent. Math., cited at OAI26TCD p. 2); rests on the README Summary and OAI26TCD.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the trace identity, the degree bound and the trace criterion, carried by OAI26lib (github.com/openai/math, not refereed); height one is Demazure, Lecture Notes in Mathematics 302, Springer 1972 (not opened) and Stix's 2012 notes; field arithmetic geometry; no cited author matches the pull request's author; Layer 0 is statable at the pins.

## Not verifiable

- The Provenance's statements about OAI26lib files other than FrobeniusPolynomials/CrystalSpec.lean
  (which declaration is in which file, what hypotheses `frobenius_recovery`, `degree_height` and
  `det_matrix` have, the closed term `CrystalTrace.functionBSD` and its six arguments): only
  CrystalSpec.lean is in the sources cache. They are carried from the filed text.
- Demazure 1972, Chapter II, §5: uncertified, cited by locator; I checked only that Stix gives it as
  the reference for his §8.5.
- The supplier clauses were checked against accepted designs of the six family roadmaps, not against
  packages: none of them has a package yet, so ids and wording can still move.
- Ownership against the open pull requests was checked by a search of main and of the board's packages
  only, not file by file at every open head.
- Nothing was elaborated in this pass (no Lean command is allowed here): each declaration's type was
  read as written, binder by binder, against the README.

## Questions for the author

- Would you state the general form of §1.1 (b) as well (N02)? The carrier it lacks is small, and the
  README statement is the filed one.

## Source issues

- none

## For the human reviewers

- **Not tested.** OAI26lib has the largest share of the locators (about 40 of 48); only one of its 32
  cited files (FrobeniusPolynomials/CrystalSpec.lean) is in the cache, so wording and arrangement were
  compared against that file and the file names alone.
- **Licence.** OAI26lib and OAI26TCD are Apache-2.0 by the repository's LICENSE (as the filed text
  reports; the copyright placeholder is not filled in). The Lean statements here are on Mathlib and Tau
  Ceti carriers and share no name with the one OAI26lib file read.
- **Licence.** Stix12 is course notes on the author's page (not a refereed publication); it is cited
  for one proposition, with Demazure (Springer, 1972) beside it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6752b5f0f80613325dd98708a4d170e8ad32152f", "job": "RT-CrystalsAndSyntomicWindowsPartV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->

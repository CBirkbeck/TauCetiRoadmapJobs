<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48185#issuecomment-8136627179 -->
Review (claude) of 35a194c

Verdict: needs_changes

**Source independence:** 11 passages compared with 3 sources (eight signatures of OAI26lib, Stix Proposition 48 with its proof, OAI26TCD §1.2 and Lemma 13.12), none shared beyond one twelve-word statement on point counts at good reduction; largest share OAI26lib, about 35 of 43 locators; contents compared with the file list of OAI26lib: independent (five files of the source stand in one section, two in another, and the order is the one the dependencies force).

**Research link:** the trace identity is the input at the characteristic of the formal proof (OAI26lib, 2026) that finiteness of one primary part of Ш gives the Birch–Swinnerton-Dyer formula over function fields, the statement of Kato–Trihan that OAI26TCD §1.1 recalls; this rests on the README's Summary and on OAI26lib's assembly file.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the trace identity, the criterion and the divisibility are carried by github.com/openai/math, unrefereed, which meets the published-mathematics test. Field: arithmetic geometry. No author match found. The height-one theorem is classical; the README cites only Stix's 2012 course notes for it.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The first claim of §1.1 (a) is already Tau Ceti's `Matrix.pow_finrank_residueKer_dvd_det`, and the text says the library lacks it

   An implementer who follows §1.1 (a) and the route of §0.3 would prove again, from `Matrix.det_mem_prod_col_ideals` and the rank normal form, a theorem the pinned library has. At the pin, `TauCeti/LinearAlgebra/Matrix/ResidueKernel.lean` declares, for a commutative local ring `R` (no domain or valuation hypothesis: those enter the file only later), an element `ϖ` with `maximalIdeal R = Ideal.span {ϖ}` and a square matrix `A`, that `ϖ ^ finrank (ResidueField R) A.residueKer ∣ A.det`, where `A.residueKer` is the kernel of the reduction of `A` modulo the maximal ideal. In §1.1 (a) the map `π : R → k` is a surjective local homomorphism onto a field with kernel `pR`, so `R` is local with maximal ideal `pR` and `k` is its residue field: the first claim is that declaration with `ϖ = p`. On the instance of the Check of §0.3 (`ℤ_p`, `diag(1, …, 1, p)`) both give `p ∣ p` with kernel of dimension `1`. The formal library's `corank` (Corank.lean) has the same hypotheses (a reduction and `IsLocalHom π`), so the statement the roadmap restates from its source is the library's as well. The README does not name the declaration: the list "Already in the library" in Scope and ownership (line 700) and "From Tau Ceti" (line 725) omit it, the Provenance line for §0.3 (line 638) presents the case `𝔪 = pR` only as the formal library's, and Scope and ownership (line 673) says §0.3 is owned "as the general form of the determinant bound that §1.1 (a) needs", whereas §1.1 (a) needs only the case the library proves.

   The smallest change: in §1.1 (a) carry the first claim as a citation of Tau Ceti `Matrix.pow_finrank_residueKer_dvd_det` (with the sentence that `R` is local with maximal ideal `pR` and `k` its residue field), add the declaration to the Needs line of §1.1, to the Dependencies line for §1.1 (a), to "Already in the library" and to "From Tau Ceti", and in `design/plan.json` to the prerequisites of target 1.1a. §0.3 may stay as the added general form: it is not in the library (a maximal ideal that is not principal, a ring that is not local; its Check over `ℤ` with `𝔪 = 2ℤ`, `det [[2, 1], [2, 3]] = 4 ∈ 2ℤ`, is outside the declaration's hypotheses). It then says in one clause how it differs from the declaration, and the sentence at line 673 says that §0.3 generalises the bound and that §1.1 (a) uses the library's case. The second claim of §1.1 (a) (`n ∣ p^d`) is not affected. This is no departure from the filed text: a filed statement the pinned Tau Ceti states is carried as its citation.

**Summary.** The design is mathematically sound: every statement, route and Check I recomputed holds, the sampled locators agree with the formal library, the two planned supplier additions are true, general and placed in layers their suppliers have, and the filed text is carried without departure. One finding blocks: the first claim of §1.1 (a), which is also the local principal case of §0.3, is already a theorem of the pinned Tau Ceti and must be cited, not planned again. There are four small corrections and two format notes, none blocking.

## C01 — The second headline of the Summary omits one of the three inputs that §2.2 (f) assumes

The Summary (line 29) says the recovery of `q^(2g) P_G(X/q)` "holds given the Frobenius-polynomial hypothesis and the identity of degrees with determinants on Tate modules". The statement it summarises, §2.2 (f), is "Given (FP), (Det) and (Isog)", and its route uses (Isog) twice (the surjectivity criterion, and rank equal to degree); the formal library's `criterion` carries the class of isogeny theorems too. Add "and the image and degree theorems for isogenies" to that sentence, so that the headline has the hypotheses of the layer.

## C02 — In the Check of §1.1 (b) on `[p]`, the kernel of an ordinary curve contains a constant group `ℤ/p` only over a field where a point of order `p` is rational

The Check (line 377) says that for `E` ordinary the kernel of `[p]` "contains the constant group `ℤ/p`". Over a field that is not algebraically closed the étale part of `E[p]` is a form of `ℤ/p` that need not be constant (an ordinary curve over `𝔽_p` with no rational point of order `p`), and over an imperfect field it is a quotient, not a subgroup. The conclusion of the Check is unaffected: the coordinate ring of `E[p]` has an idempotent `e ≠ 0` with `ι(e) = 0` (the complement of the identity component), so `e^p = e ≠ 0 = ι(e)^p`. Say "its coordinate ring has an idempotent `e` vanishing at the identity (over an algebraic closure the kernel contains the constant group `ℤ/p`)".

## C03 — The sections of the seven family suppliers are cited without a section sign, and this roadmap has a section 1.1 of its own

On the Needs lines and in the Dependencies paragraphs the family suppliers are written `CrystalsAndSyntomicWindows 1.1`, `AbelianDualityAndLifting 1.1`, `AbelianDualityAndLiftingPartII 1.1`, `NeronModelsAndHeightsPartII 1.1` and so on. The roadmap repository's tools read an id with no sign as possibly this roadmap's own, and this roadmap has §1.1; the supplier edges are then not recorded. I checked that the signed form cannot be used today: on a test copy with `CrystalsAndSyntomicWindowsPartIV §3.4`, `AbelianDualityAndLifting §2.3` and `NeronModelsAndHeightsPartII §1.1`, the section check gave five lines `UNRESOLVED: … no roadmap has that name`, because none of these roadmaps is on main or in an open roadmap pull request. So this is not a finding now. The package writes these citations with the full name and a sign (`CrystalsAndSyntomicWindows §§1.1, 2.3 and 3.4`) as soon as the supplier has a README the tools read. I resolved every cited clause by hand in the suppliers' designs as submitted on the board (see Verified sound), with the one exception of C04.

## C04 — The tangent-map clause of CrystalsAndSyntomicWindowsPartIII is cited as 1.3 (d); in that roadmap's design it is 3.3 (d)

§1.1 (e), the Needs and Dependencies lines of Layer 1, Scope and ownership and the supplier contract cite `CrystalsAndSyntomicWindowsPartIII 1.3 (d)` for the tangent map of the lifted homomorphism. The design of that roadmap, as submitted on the board, has sections 1.1, 1.5, 2.2, 3.3, 3.6, 4.4 and 4.7: the filed "Part III §3" is its "3.3 Coordinates", whose clause (d) is "Tangent maps of lifts" and states the two facts used here; it has no section 1.3. Cite 3.3 (d) (and correct `design/plan.json`, supplier list), or follow whatever id that design is accepted with. The other family ids agree with the submitted designs.

## N01 — The structure of height-one group schemes, a headline of the Summary, is cited to course notes only

Stix 2012 is an unrefereed set of course notes (on its author's page), and its Proposition 48 gives the algebra isomorphism but not `r = dim Lie N` as a displayed clause. The route written for §R07.1.45 is complete, so nothing depends on it; a locator in a published textbook beside it would serve a reader.

## N02 — The second example of Layer 1 cites AbelianDualityAndLifting 3.5, which the supplier contracts do not list

The degree of Verschiebung is used only in that example (line 402); either list 3.5 under "From TauCetiRoadmap.AbelianDualityAndLifting" as used by an example, or say so in the example.

## Questions for the author

- In §1.1 (c), step (2), `E → A` is said to be onto on points with values in a field. Which clause of CrystalsAndSyntomicWindows 2.3 gives this (it is the vanishing of `H¹` of a vector group over a field)? I did not find it named; the filed text has the same sentence, so I raise no remark.

## Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.3 | `N = 0`; `R` a field; `diag(1,p)`, `diag(p,p)` over `ℤ_p`; `[[2,1],[2,3]]` over `ℤ`, `𝔪 = 2ℤ`; `N = r` | `1 ∈ 𝔪^0 = R`; `𝔪^(N−r) = 0` iff singular; `r = 1`, `det = p ∉ p²ℤ_p`; `r = 0`, `det = p²`; reduction `[[0,1],[0,1]]` of rank 1, `det = 6 − 2 = 4 ∈ 2ℤ`; for `N = r` the quotient `R/𝔪^0` is the zero ring and the claim is `det M ∈ R` | true | R01 (cite the library's local principal case) |
| §0.4 | degree 0; `R = ℤ_p`, `s = id`, `P = X − 1`, `Q = X`, `F = X + p`; `Q = X − 1/p`, `F = X`; `F` a constant `c`; kernel of `ι` | `1 = 1`; `Res(Q,F) = p`, `Res(P,F) = 1 + p`, `p ∤ 1 + p`; `Res(X − 1/p, X) = 1/p ∉ ℤ`; `c^(deg)` on both sides; `p^n ∈ ker ι` would give `p^n = 0` in `R ≠ 0` | true; `s ∘ ι = ι` is not needed since `Res(P,F) = ι(Res(P₀,F))` | none |
| §A6.44 (planned) | degree 0; `P = X + p`, `Q = X`, `F = X + p²`; `P = X`, `Q = X − 1`, `F = X − 1 + p`; extension step at `F` with `Res(Q,F) = 0` | `1 = 1`; `\|p² − p\| = p⁻¹ > p⁻² `; `\|p − 1\| = 1 > p⁻¹`; `F(b_j) + p^N = 0` for at most one `N` per root, so `Res(Q, F + p^N) ≠ 0` for large `N` and `Res(P,F) = lim = 0` | true; route complete (cancel `Res(d,F) ≠ 0`, re-extend, induct) | none |
| §1.1 (a), second claim | `p = 2`: `n = 3`, `d = 2` in `ℤ_(2)` and in `ℤ`; `n = 8`, `d = 2` | `3` a unit, `3 ∣ 4`; `3 ∤ 4` in `ℤ`; `8 ∤ 4` | true; locality and `n ≤ p^d` needed | none |
| §1.1 (b) and §R07.1.45 (planned) | `id`; `Fr` on `E`; `[p]` on `E`; `α_p`, `μ_p`, `α_(p²)`; trivial group | `1 = p^0`; `deg p = p^1`; `Tan = 0`, `p^1 ≠ p² = deg [p]`, hypothesis fails (idempotent, or `u^p ≠ 0` in `k[u]/(u^(p²))`); `r = 1`, order `p`; `(X−1)^p = X^p − 1`; `dim Lie = 1`, order `p²`, `X^p ≠ 0`; `r = 0`, order 1 | true | C02 (wording of the ordinary case) |
| §1.1 (c) | ordinary `E/𝔽_p`, `K = 𝔽̄_p`, `f = [p]`, `[p²]`; step (5) | `#ker = p`, `f_vec = p = 0`, bound `p^1`; `#ker = p² > p`, not killed by `p`; `Φ(Σ c_z z) = Σ σ(c_z) z` forces `c_z^p = c_z` | true | none |
| §1.1 (d) | `[p]` and `Ver` on ordinary `E/𝔽_p` | `ker q = ker[p] ∩ ker Fr = ker Fr`, `deg q = p ≤ p^1`, `r = Ver`; `ker q = ker Ver`, `p` points killed by `p`, `r` an isomorphism | consistent | none |
| §1.1 (e), (f) | `[n]`; `dim A = 0`; induction step | `det(n·1) = n^(2g) = deg [n]`; empty index set, `1 ∣ 1`; `deg q ≤ p^e`, so `deg q ∣ p^e ∣ det` and `deg r < deg f` | true | none |
| §2.2 (a) | `ρ(i) = [[0,−1],[1,0]]`, `F = X`, `F = X − 1` | `det = 1 = i·(−i)`; `det [[−1,−1],[1,−1]] = 2 = (i−1)(−i−1)` | true, no sign; agrees with `Matrix.det_aeval_eq_resultant` at the pin | none |
| §2.2 (b), (f) | `E : y² = x³ + x + 1` over `𝔽_5`; `g = 0` | 9 points (recounted: 2+0+2+2+2+1), `a = −3`, `P_E = X² + (3/5)X + 1/5`, `b_E = X² + 3X + 5`, `b_E(0) = 5 = q^g`; `π̂ = −3 − π`; both sides `1`, traces `0` | true | C01 (Summary) |
| Verschiebung condition, §2.2 (c) | `v = π̂_E`, `v = π_E`; `τ` with `τ(z)^q = z` | `π̂(πx) = 5x`; `π² = −3π − 5 ≠ 5`; `φ(τ(z)) = z`, so `v(x) = q·τ_*x`; `B·D = c(x,x)(v)`, `D·B = ρ_n(a⁻¹va)`, `X^(#I)χ(BD) = X^(#J)χ(DB)` | true | none |
| §2.2 (d) | `Ψ²`; recursion both ways; `V = [[1,T],[T²,0]]` at four random integer triples; telescoping | `Ψ²(y) = e_a(V)e_(a^p)(V)σ²(y)`; `O(n+1) = e_a(V)σ(O(n)) = O(n)e_(a^(p^n))(V)`; trace differences `6, 308, 84, 624` equal to `(y−x)(z−x)(z−y)` each time; `∏ U_i V_i U_(i+1)⁻¹` collapses with `U_d = U_0` | true; (C4) matches with `x = t_a`, `y = t_(a^p)` | none |
| §2.2 (e), (g) | constant family `E × 𝔾`, `k = 𝔽_5`; determinant | `5·4·(−3/5) = −12 = 4·(−3)`; without `p^d`: `−12/5`; with `a` for `tr`: `−60`; `det O = p^(dg)·∏ e(det P)`, `det E = p^g` | consistent; agrees with the class `CrystalTrace` (product over `i = 0, …, d−1` in that order) | none |

## Supplier and order checks

Dependency check:

    candidate: CrystalsAndSyntomicWindowsPartV is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
    depcheck: 170 roadmaps, 1022 edges, 0 problem(s)

Section check:

    sections: 0 finding(s) against 21904a4b5b90 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. The two citations the citation index lists as found nowhere (AbelianSchemesAndArithmeticModuli §A6.44, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45) are the two planned additions: no defect.

The planned additions, reviewed as statements. *One-sided resultant recognition*: supplier AbelianSchemesAndArithmeticModuli is on main; Layer A6 "Arithmetic Hom and exports" exists and holds §A6.9 (the two-sided lemma over `ℚ_ℓ`, equality for all `F ∈ ℤ[T]`); its last unit is A6.43 and A6.44 occurs nowhere in that README; AbelianSchemesAndArithmeticModuliPartII §F2.3 and Tau Ceti `Polynomial.Monic.eq_of_forall_valuation_resultant_eq` are two-sided, over `ℤ_p`, against monic tests; no one-sided form on main or at the pin; the statement is general (monic polynomials over `ℚ_p`) and listed under its supplier as a section the package adds. *Height one*: FiniteFlatGroupsAndIntegralPadicHodgeTheory is on main; Layer R07.1 exists with last unit R07.1.44; the sketch of §R07.1.13 uses the count "from the structure of Frobenius height one, Stix Proposition 48" and no section states it; nothing at the pin (the tangent kernel as derivations is `TauCeti.derivationLinearEquivTangentKer`, which exists); general (any field of characteristic `p`, not necessarily commutative) and listed as a section the package adds, with a locator this README gives. No other board package plans an addition under either id.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFields, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII (open; TwistedBundlesAndHermitianPencilsPartII searched for universal vector extensions, Verschiebung, Frobenius polynomials and resultants, no match), FiniteFlatGroupsAndIntegralPadicHodgeTheory, AbelianVarietiesOverFiniteFields, PadicDifferentialEquationsAndRigidCohomology (main); nothing shared (the `p`-adic realisation of AbelianSchemesAndArithmeticModuliPartII §§F1.1 and F1.3 and the ordered product of KloostermanSheavesAndBesselIsocrystals §4.4 are other objects, cited as comparisons).

## Verified sound

- Library names: all 31 backticked Mathlib and Tau Ceti names exist at the pins with the content the README gives them, among them `Matrix.exists_rank_normal_form` (Mathlib/LinearAlgebra/Matrix/Rank.lean), `Matrix.charpoly_mul_comm'` and `Matrix.charpoly_mul_comm` (Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean), `Polynomial.resultant_eq_prod_eval` (`lc(f)^n · ∏ g(roots)`, Mathlib/RingTheory/Polynomial/Resultant/Basic.lean), `Matrix.trace_eq_neg_charpoly_coeff` (needs a nonempty index type; the route treats `g = 0` apart), `Matrix.det_mem_prod_col_ideals`, `Matrix.det_aeval_eq_resultant`, `Matrix.rank_map`, `TauCeti.WittVector.padicConstants_injective` and `frobenius_eq_self_iff` (TauCeti/RingTheory/WittVector/PadicConstants.lean), `TauCeti.formallyEtale_iff_bijective_mapBaseChange`, `TauCeti.Dagger.weakCompletion`, `TauCeti.DeltaRing.IsFrobeniusLift`. The pinned Tau Ceti is the plan's baseline.
- Sampled targets against OAI26lib: §0.3 (Corank.lean, `corank`, with `IsLocalHom π`; `cast_dvd_power`); §0.4 (Recover.lean, `frobenius_recovery`, with the stronger hypotheses the README says it weakens; `recovery` is the one-sided lemma); §1.1 (Height.lean `degree_height`, the inequality with `Module.Finite`; VecBound.lean `vec_bound`; SmallFactor.lean `smallFactor`, the same disjunction; CDegree.lean `fieldRep`, `field_div`, `detDiv`); §2.2 (Criterion.lean `criterion`; CrystalInstance.lean `VCondition`, `fibreTrace`, `realize_one`, `orbit_succ`, `orbit_shift`, `fixed_orbit`, `realize`, `instCrystalTrace` with six class arguments; CrystalSpec.lean `orbitProd` and `CrystalTrace`; DetSpec.lean `Determinant`, three clauses as in (Det); the closed term `CrystalTrace.functionBSD` of the assembly file applies the instance to six closed terms). 30 names found, none missing.
- Stix 2012, Proposition 48, printed p. 43: the statement is there. OAI26TCD: §1.2 (p. 2), Definition 13.5 (p. 64), Definition 13.10 (p. 68), (13.2) (p. 69), Lemma 13.12 and §13.4.1 (p. 70), printed numbers as cited.
- Suppliers on main: AbelianSchemesAndArithmeticModuli §A3.1 (kernel finite locally free, torsor) and §A6.9; SchemeAndStackFoundations §3.8 and §4.1 (`etale_iff_formallyEtale`); FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.1, R07.2.18 (every field of characteristic `p`) and R07.2.19; the comparison sections of AbelianSchemesAndArithmeticModuliPartII, AbelianVarietiesOverFiniteFields, PadicDifferentialEquationsAndRigidCohomology and KloostermanSheavesAndBesselIsocrystals exist under the ids cited.
- Family suppliers, read in their designs as submitted on the board: CrystalsAndSyntomicWindows 1.1 (c), (e), (f), (l), 2.3 (b), (e)–(i), 3.4 (a), (b); CrystalsAndSyntomicWindowsPartIV 3.4 (e), (g); AbelianDualityAndLifting 1.1 (g), 2.3, 3.5; AbelianDualityAndLiftingPartII 1.1 (a), (b), 1.2 (c), (e), 3.5 (e); NeronModelsAndHeightsPartII 1.1 (a)–(c): each clause exists with the subject cited. CrystalsAndSyntomicWindowsPartIII: see C04. TransferToTheTorus has no design; its filed §1(c) defines the trace sum.
- Downstream use: the crystalline trace identity §2.2 (e) (the filed headline; what both consumers cite), 12 clauses: crystal theory → CrystalsAndSyntomicWindowsPartIV 3.4 (g); group over `𝔾` with universal vector extension → AbelianDualityAndLifting 1.1, AbelianDualityAndLiftingPartII 1.2 (c); model over `rGW` → AbelianDualityAndLiftingPartII 3.5 (e), CrystalsAndSyntomicWindows 1.1 (c); `W(k)` and its fraction field → Mathlib; `e_a` → CrystalsAndSyntomicWindows 1.1 (e); `V_m` → CrystalsAndSyntomicWindowsPartIV 3.4 (e); ordered product → §2.2 (d); trace sum → TransferToTheTorus 1.3; `tr` → NeronModelsAndHeightsPartII 1.1 (a); (FP) → NeronModelsAndHeightsPartII 1.1 (c); (Det) → Conventions of this README; (Isog), (AS), (UV), (Mod) → AbelianDualityAndLifting 2.3, CrystalsAndSyntomicWindows 3.4, AbelianDualityAndLiftingPartII 1.2 (e) and 3.5 (e).
- Downstream use: degree divides determinant §1.1 (e), 6 clauses: local reduction → AbelianDualityAndLiftingPartII 1.1 (b); model and identity point → AbelianDualityAndLiftingPartII 3.5 (e); comparison at one reduction → CrystalsAndSyntomicWindowsPartIV 3.4 (g); degree → AbelianDualityAndLifting 2.3; (Isog), (AS) → as above; the determinant bound → Tau Ceti (R01) and §1.1 (a).
- Lean: this lane does not elaborate, and a design has no `Suggested.lean`. At the pins only §0.3, §0.4 and the planned §A6.44 are statable on native carriers; the carriers of §§1.1 and 2.2 (groups, models, crystal theories) are the family's and are not at the pins.
- Organisation: three layers in the order the dependencies force (§0.3 → §1.1 → §2.2, §0.4 → §2.2); no layer is named after a source.
- Filed text: 16 sections compared (board issue 45405: scope and statuses, notation and the crystal, §1(a)–(e), additions (1) and (2), §2(a)–(e), the recovery lemma, the comparison paragraph); departures: none. The additions are placed at the end of their layers instead of beside §A6.9 and §R07.1.1, as the rule on additions requires; statuses are as filed.

Source independence: 11 passages compared with 3 sources (eight signatures of OAI26lib, Stix Proposition 48 with its proof, OAI26TCD §1.2 and Lemma 13.12), none shared beyond one twelve-word statement on point counts at good reduction; largest share OAI26lib, about 35 of 43 locators; contents compared with the file list of OAI26lib: independent (five files of the source stand in one section, two in another, and the order is the one the dependencies force).

Research link: the trace identity is the input at the characteristic of the formal proof (OAI26lib, 2026) that finiteness of one primary part of Ш gives the Birch–Swinnerton-Dyer formula over function fields, the statement of Kato–Trihan that OAI26TCD §1.1 recalls; this rests on the README's Summary and on OAI26lib's assembly file.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the trace identity, the criterion and the divisibility are carried by github.com/openai/math, unrefereed, which meets the published-mathematics test. Field: arithmetic geometry. No author match found. The height-one theorem is classical; the README cites only Stix's 2012 course notes for it.

## Not verifiable

- TransferToTheTorus 1.3: that roadmap has no design, so the id is an expectation; I read only its filed text.
- The closed terms of (FP) and (Det) in the formal library were read as text, not built.

## Source issues

- none

## For the human reviewers

- Seven suppliers (CrystalsAndSyntomicWindows, its Parts III and IV, AbelianDualityAndLifting and its Part II, NeronModelsAndHeightsPartII, TransferToTheTorus) are neither on main nor in a roadmap pull request; six are designs under review on the board. The checks place this roadmap without regard to them.
- Licence: OAI26lib and OAI26TCD are under Apache 2.0 with the copyright placeholder unfilled; the repository describes its contents as machine-produced and not refereed (README, References).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "35a194c1fe68b918b38c99c22b7f545bd833377f", "job": "REV-DESIGN-CrystalsAndSyntomicWindowsPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->

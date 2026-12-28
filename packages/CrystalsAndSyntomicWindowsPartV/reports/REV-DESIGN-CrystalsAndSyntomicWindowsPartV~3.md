<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48185#issuecomment-8141995218 -->
Review (claude) of 60889a5

Verdict: accepted

**Source independence:** 13 passages compared with 3 sources (OAI26lib, Stix12, OAI26TCD), none shared; largest share OAI26lib, 30 of 38 locators; contents compared with the file list of OAI26lib, which has no table of contents: independent. Dem72 could not be read and was not compared.

**Research link:** Rests on the README and OAI26lib: §2.2 (e) is the class `CrystalTrace` that the formal proof of the leading-term formula for abelian varieties over global function fields (OpenAI, 2026) takes at the characteristic; §1.1 (b) uses the structure of height-one group schemes (Demazure 1972; Stix 2012, Proposition 48).

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the published-mathematics and personal-mathematics tests for the crystal, degree and trace headlines, carried by OAI26lib (unrefereed formal development, commit 25d68c0). Field: arithmetic geometry. The height-one headline, not in that development, is Demazure, Springer LNM 302 (1972), venue read from Stix12's bibliography, text not opened. No author name matches the sources.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the three findings of the previous round are repaired, and a full pass over the four sections, the two planned supplier sections and every repaired passage found no false or unsupported statement. There are no findings, two small corrections and three format notes, none blocking. The seven suppliers of the same family exist only as designs on the board (six accepted, one at triage), which is recorded for the maintainers and is no defect of this text.

## C01 — The planned section on height-one group schemes cites §R07.1.1 for the Frobenius of a group that need not be commutative, and that section constructs `F_G` for commutative groups only

A reader who follows the citation from the planned §R07.1.45 ("whose Frobenius `F_N : N → N^(p)` (§R07.1.1) is trivial", and `*Needs:* §R07.1.1`, in Exact supplier contracts, lines 841–865) finds a section headed for commutative group schemes: in `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md`, §R07.1.1 upgrades the relative scheme Frobenius to a homomorphism "for an affine commutative group scheme `G` over `k`", and says that the scheme Frobenius itself is supplied by SchemeAndStackFoundations §0.29. The planned statement is stated for `N` "not necessarily commutative". Nothing stated becomes false, because the unit defines triviality by the formula `a^p = ι(a)^p`, which uses no group structure; only the pointer is too narrow.

The smallest change: in the planned unit, cite the relative Frobenius of the scheme `N` from SchemeAndStackFoundations §0.29 (which the supplier's §R07.1.1 itself names), keeping §R07.1.1 for the notation `F_G`, and list that section on the unit's `*Needs:*` line and in the plan's entry. Tested on the upper unitriangular `3 × 3` Frobenius kernel (`Λ = k[x, y, z]/(x^p, y^p, z^p)`, not commutative): §0.29 gives its Frobenius, §R07.1.1 does not.

## C02 — `TransferToTheTorus §1.3` is an id that only that roadmap's triage assigns

The `*Needs:*` line of §2.2 (line 587), the Layer 2 Dependencies and the supplier contract cite the trace sum as TransferToTheTorus §1.3. On the board that roadmap has a triage and no design yet; its triage maps its filed §1(a)–(f) to sections 1.1–1.6, and its filed §1(c) defines the trace sum `Σ_x tr(A_x)` over morphisms `Spec F → U`, so the id is the expected one and the citation follows the filed text. A reader cannot open a §1.3 today. No stated result depends on it: §2.2 (e) writes the sum out over `x ∈ 𝔾(k)`, a finite set.

The smallest change is at the package stage: resolve the id again against the design of TransferToTheTorus when it exists and make the three citations follow the number it takes. The README could also say in the contract subsection that 1.3 is the section the triage of that roadmap gives the trace sum.

## N01 — The plan names target 2.2(a) with the name of the library declaration it cites

`design/plan.json` gives the target 2.2a the name `Matrix.det_aeval_eq_resultant`, which is the pinned Tau Ceti declaration that §2.2 (a) cites (`TauCeti/LinearAlgebra/Matrix/Charpoly/Resultant.lean`). A package that declared a target under that name would redeclare the library. The package states nothing for 2.2 (a); the plan entry would read better with the cited name as a prerequisite only.

## N02 — Family citations carry a sign on the Needs lines and none in the Conventions and routes

The `*Needs:*` lines and Dependencies paragraphs write `CrystalsAndSyntomicWindows §§1.1, 2.3 and 3.4`; the Conventions and the routes write `CrystalsAndSyntomicWindows 2.3 (e)`, `AbelianDualityAndLiftingPartII 1.1 (b)`. One form throughout would be easier to search.

## N03 — Three of the six inputs are located by class name without their file

The Provenance section gives files for (FP), (Det) and (AS) and names "the class IsogenyTheory" and "the classes UVExists and ModelExists" without one. At the recorded commit they are in `AbelianVarieties/IsogenySpec.lean`, `InfinitesimalLifting/UVSpec.lean` and `InfinitesimalLifting/ModelSpec.lean` of the formal library; naming the files (and listing the last two in References and the manifest's locator) lets a reader find them.

## Verified sound

### The previous round, finding by finding

| Earlier finding | Repaired passage | Result |
|---|---|---|
| F01, the quotient `R/𝔪^(N − r)` called local when `r = N` | §0.3, Route, lines 173–180: "If `r = N` (in particular if `N = 0`), then `𝔪^(N − r) = 𝔪^0 = R` and there is nothing to prove; so let `N − r ≥ 1`", then "As `N − r ≥ 1`, the ring `R/𝔪^(N − r)` is nonzero and local … (a prime ideal containing `𝔪^(N − r)` contains `𝔪`)" | Repaired. On the refuting instance `M = [1]`, `R = ℤ`, `𝔪 = 2ℤ`: `r = N = 1`, the first case applies, no quotient is formed; the first Check records the instance. |
| F02, a nonzero resultant said to force a nonzero leading coefficient | §0.4, Route, lines 209–212: "The maps `ℤ → R` … and `ι` are injective, so `F` and its images in `ℤ_p[X]` and `R[X]` have the same natural degree, also when `F = 0` (possible only for `P = Q = 1`, where `Res(Q, 0) = 1`)" | Repaired. On the refuting instance `P = Q = 1`, `F = 0`: all three natural degrees are `0`, `Res(P, 0) = ι(Res(P₀, 0)) = 1`; the first Check of §0.4 records it. |
| F03, family citations without a section sign on the Needs lines | Lines 372–374 and 585–587 and both Dependencies paragraphs: "CrystalsAndSyntomicWindows §§1.1, 2.3 and 3.4; CrystalsAndSyntomicWindowsPartIII §3.3; CrystalsAndSyntomicWindowsPartIV §3.4; AbelianDualityAndLifting §§1.1 and 2.3; AbelianDualityAndLiftingPartII §§1.1, 1.2 and 3.5", "NeronModelsAndHeightsPartII §1.1; TransferToTheTorus §1.3" | Repaired. Every list opens with `§§` and every single section with `§`; no list after a singular opener and no shorthand remains on those lines. The plan's prerequisites are signed the same way. |

The repaired patterns were looked for in the rest of the text. No other route passes to a quotient by a power of an ideal; the other locality claims are about nonzero rings (`R` onto a field in §1.1 (a), `W(k)` in §2.2 (c), `Λ` with a counit in the planned §R07.1.45, whose matrix `(D_i(u_j))` is empty for `r = 0`). No other sentence infers a leading coefficient from a resultant: §2.2 (a) takes any `m` at least the degree of `F_R`, §2.2 (f) at `g = 0` has both sides `1`, and the planned §A6.44 works with `∏ F(a_i)`, which does not see the degree of the test. Unsigned family citations remain only in prose (N02).

### Sources: the sampled targets

All four sections were in the sample; each locator was opened in the cached text of the formal library at commit 25d68c0 (read as text, nothing built), in Stix12 and in OAI26TCD.

| Target | Locator opened | What it holds |
|---|---|---|
| 0.3 | OAI26lib, FrobeniusPolynomials/Corank.lean, `corank` (its line 23) | For a reduction `π` with `IsLocalHom π`: `p^finrank ker(M.map π)` divides `det M`. The local case only, as the Provenance says; the form over a maximal ideal is the design's own, with its own route. |
| 0.4 | Recover.lean, `frobenius_recovery` (lines 179–221), `recovery` (148–171), `test` (37) | `R` a domain of characteristic `0`, `S` a field of characteristic `0`, `i`, `s`, `j` injective, the integer a natural number `n` with `↑n ∣ a.resultant (test R f)`; conclusion `a.map j = b.map …`. The design's weaker hypotheses are labelled as its own. `recovery` is the one-sided statement over `ℚ_[p]` with equal natural degrees, as the planned §A6.44 states it. |
| 1.1 | Corank.lean `cast_dvd_power` (104); Height.lean `degree_height` (83–88); VecBound.lean `vec_bound` (102–106); SmallFactor.lean `smallFactor` (114–119); CDegree.lean `detDiv` (95), `fieldRep` (133), `field_div` (141) | `degree_height` is the inequality `f.degree ≤ p ^ finrank ker(tan)` with the tangent space finite; `vec_bound` needs `PerfectRing K p` and the class `AS`; `smallFactor` has `[Finite k]`, `1 < q.degree` and the two alternatives; `detDiv` is the induction over two models with reindexing and uses `corank`, `cast_dvd_power`, `vec_bound` exactly as (e) describes. Hypotheses agree with (a)–(e); (f) and the equality of (b) are marked as the design's. |
| 2.2 | Criterion.lean `det_matrix` (56), `criterion` (82–95); CrystalInstance.lean `VCondition` (89–92), `fibreTrace` (111–117), `realize_one`, `orbit_succ`, `orbit_shift`, `fixed_orbit`, `realize`, `instCrystalTrace` (204–286); CrystalSpec.lean `orbitProd` (37–40), `CrystalTrace` (42–50); Assembly/BirchSwinnertonDyer.lean `CrystalTrace.functionBSD` (392–400); DetSpec.lean `Determinant` (18–27) | `criterion`: `Fintype.card I = 2*G.dim`, divisibility for isogenies, `v.pt x = Nat.card k • G.map τ x`, conclusion `(Nat.card k) * tr G = j (ρ v).trace`. `orbitProd` multiplies `V.map (evalTeich (a^(p^i)))` for `i = 0, …, d−1` in that order. `CrystalTrace` has `Nat.card k = p^d` and `p^d * traceSum A k = Σ_a trace`. The closed term applies `instCrystalTrace` to six closed terms, in the order (FP), (Det), (Isog), (AS), (Mod), (UV). `Determinant` has the three clauses of (Det). |
| planned §R07.1.45 | Stix12, Proposition 48, printed p. 43 (lines 2269–2285); §8.5 heading with its reference (2219) | For a finite flat group of Frobenius height 1 over a field, `A ≅ k[X_1, …, X_r]/(X_i^p)`, by lifts of a basis of `𝔪/𝔪²`; no perfectness. The design's route (invariant derivations) is a different proof. |
| comparison paragraph of 2.2 | OAI26TCD §1.2; Definition 13.5 (p. 64); Definition 13.10 (p. 68); (13.2) (p. 69); Lemma 13.12 and §13.4.1 (p. 70) | Each is where the README says, with the printed page read from the running head; none states the trace identity, as the README says. |

No locator was flagged by the author as unverified. Dem72 is settled as uncertified and was not read.

### Adversarial pass: computed values

| Statement | Instances | Values on each side | Result | Change |
|---|---|---|---|---|
| 0.3 statement | `[[2,1],[2,3]]` over `ℤ` at `2ℤ`; `diag(1,p)`, `diag(p,p)` over `ℤ_p`; `[1]` over `ℤ`; `N = 0`; `diag(1,0)` over a field | ranks `1, 1, 0, 1, 0, 1`; determinants `4, p, p², 1, 1, 0`; ideals `2ℤ, (p), (p²), ℤ, R, (0)`; `p ∉ (p²)` | true, exponent sharp, non-local case covered | none |
| 0.3 route after the repair | `ℤ/4` (`N − r = 2` at `2ℤ`); `ℤ/ℤ` (`r = N`) | primes of `ℤ/4`: only `(2)`, `3·3 = 1`; `ℤ/ℤ = 0` has no maximal ideal and is no longer used | route sound | none |
| 0.4 statement and Checks | `P = Q = 1`, `F = 0, 3, X`; `P = X − 1`, `Q = X`, `F = X + p`; `Q = X − 1/p`, `F = X`; `R = W(κ)²`, `s(x,y) = (F(y), x)` | `Res = 1, 1, 1`; `Res(Q,F) = p`, `Res(P,F) = 1 + p`, `p ∤ 1 + p`; `Res = 1/p ∉ ℤ`; fixed points `(x, x)` with `F(x) = x`, `(1,0)` not fixed, `n(x,y) = 0 ⇒ x = y = 0` | true; each hypothesis used | none |
| 0.4 route, degrees | `F = 0` with `deg Q = 2`; `F = 2X + 1` in `ℤ_2[X]` | `Res(Q, 0) = 0² = 0`, excluded; leading coefficient `2 ≠ 0` in `ℤ_2`, degree `1` kept | sound | none |
| planned §A6.44 | `P = X + p`, `Q = X`, `F = X + p²` at `p = 2, 3, 5`; `P = X`, `Q = X − 1`, `F = X − 1 + p`; degree `0` | `Res(P,F) = p² − p = 2, 6, 20`, `Res(Q,F) = p² = 4, 9, 25`: norms `p⁻¹ > p⁻²`; `abs(p − 1) = 1 > p⁻¹` (also `p = 2`); `1 = 1` | the wrong `P` fails the hypothesis in the stated direction | none |
| planned §A6.44, route | extension by `F + p^N`; cancellation of `d` | `Res(Q, F + p^N) = ∏(F(b_i) + p^N)` vanishes for at most `deg Q` values of `N`; `Res(dP₁, F) = Res(d, F)·Res(P₁, F)` (Mathlib `resultant_mul_left`) and `Res(d, F) ≠ 0` when `Res(Q, F) ≠ 0` | sound, and the extension step applies again to `(P₁, Q₁)` | none |
| planned §R07.1.45 | `α_p`, `μ_p`, trivial group, `k[X]/(X^(p²))`, unitriangular Frobenius kernel | `(r, order) = (1, p), (1, p), (0, 1)`; `(1, p²)` with `X^p ≠ 0`; `(3, p³)`, non-commutative | true; hypothesis needed; non-commutative scope real | C01 (a pointer) |
| planned §R07.1.45, step (iv) | `g = X^a` in one variable, `1 ≤ a < p` | `D(u^a) = a·u^(a−1)·D(u)`, `D(u)` a unit, `a ≠ 0` in `k`: `u^(a−1) = 0` contradicts minimality down to `a = 1`, where `1 = 0` is false | sound | none |
| 1.1 (a) | `ℤ_(2) → 𝔽_2` and `ℤ → 𝔽_2`; `n = 3, 8`, `d = 2` | `3·(4/3) = 4` in `ℤ_(2)`; `3 ∤ 4` in `ℤ`; `v_2(8) = 3 > 2` | locality and `n ≤ p^d` needed | none |
| 1.1 (b) | `id`; `Fr` on an elliptic curve; `[p]` ordinary and supersingular; `[2]` over `ℚ` | `1 = p^0`; `p = p^1`; `p² ≠ p^1` with `e^p = e ≠ 0` resp. `u^p ≠ 0` in `k[u]/(u^(p²))`; `4 ≠ p^0` | true; both hypotheses needed | none |
| 1.1 (c) | ordinary `E/𝔽_p`, `K = 𝔽̄_p`, `f = [p]`, `[p²]`; `f = 0` on `E` with `E(𝔽_p) ≅ ℤ/p`, `K = 𝔽_p`; `f = id` | `p ≤ p^1`; `p² > p` and the kernel not killed by `p`; `p ≤ p^1`; `1 ≤ p^0` | bound attained; hypothesis needed | none |
| 1.1 (d) | ordinary `E`, `f = [p]`; `f = Ver` | `q = Fr`, `deg q = p ≤ p^1`, `r = Ver`; `q = Ver` up to isomorphism, `p` points killed by `p`, `deg r = 1` | both alternatives occur | none |
| 1.1 (e), (f) | `[n]` in dimension `g`; `g = 0`; Verschiebung | `det(n·1_(2g)) = n^(2g) = deg [n]`; empty determinant `1 = 1`; `det(P·E) = unit·p^g`, `deg Ver = p^g` | consistent | none |
| 2.2 (a) | `J = [[0,−1],[1,0]]`, `F = X`, `X − 1` | `det J = 1 = i·(−i)`; `det(J − 1) = 2 = (i − 1)(−i − 1)` | no sign | none |
| Frobenius normalisation; 2.2 (b), (f) | `E : y² = x³ + x + 1` over `𝔽_5` | points over `x = 0..4`: `2, 0, 2, 2, 2`, `#E = 9`, `a = −3`; `P_E = X² + (3/5)X + 1/5`, `b_E = X² + 3X + 5`, trace `−3 = 5·(−3/5)`, `b_E(0) = 5 = q^g` | consistent with the Conventions | none |
| 2.2 (c) | same curve; a `2 × 1` and `1 × 2` pair `B = (1,0)^t`, `D = (1,0)` | `π̂π = 5`, `π² = −3π − 5 ≠ 5`; `X^1·χ(BD) = X·X(X − 1)`, `X^2·χ(DB) = X²(X − 1)`, equal, as Mathlib `Matrix.charpoly_mul_comm'` states with these exponents | the condition selects `π̂`; exponents right | none |
| 2.2 (d), order and recursion | `V(t) = [[1,t],[t²,0]]` at `(x,y,z) = (0,−7,1), (6,2,0), (9,2,7), (2,−3,−7)` | forward minus reverse trace `−56, −48, 70, −180`, equal to `(y−x)(z−x)(z−y)` each time; `Ψ²(y) = e_a(V)·e_(a^p)(V)·σ²(y)` | order matters from `d = 3`; recursion and semilinear reading agree | none |
| 2.2 (d), first matrix and composites | `x = t_a`, `y = t_(a^p)` in (C4) | `σ_W∘e_a = e_(a^p)`, `Frob∘ev_a = ev_(a^p)`; `c(t_(a^p), t_a)(Ver) = P(e_a, σ_W)·E = e_a(P(id, σGW))·E`; by (C2) `c(t_(a_(n+1)), t_a)(v∘g) = O(n)·e_(a_n)(V_m)` | directions agree with the supplier's (C2), (C4) | none |
| 2.2 (e), (g) | constant family of the same curve, `k = 𝔽_5` and `𝔽_25` | `5·4·(−3/5) = −12 = 4·(−3)`; `a_2 = 9 − 10 = −1`, `25·24·(−1/25) = −24 = 24·(−1)`; determinants `5`, `25`; without `p^d`: `−12/5`; with `a` for `tr E`: `−60` | identity and normalisation hold | none |
| Summary headlines | compared with §1.1 (f), §2.2 (f), §2.2 (e), (g), §1.1 (b) | same hypotheses; `p^(2dg) P(X/p^d)` is `b` with `q = p^d` | each headline is a statement the layers make | none |

Checked further: the zero ring (no maximal ideal in §0.3; excluded in §0.4, where it would make `ι` non-injective); a field of characteristic `p` as `R` in §0.4 (integers are zero divisors, excluded); `p = 2` in every Check above; an imperfect `κ` in the last Check of §0.4 (`s` not onto, statement unaffected); `g = 0` in §2.2 (f) (`I` empty, `χ = 1 = b_G`; Mathlib's `Matrix.trace_eq_neg_charpoly_coeff` needs a nonempty index and the route treats `g = 0` apart).

### Library declarations opened at the pins

Mathlib `9a422c5`, Tau Ceti `f98bd9c`. `Matrix.pow_finrank_residueKer_dvd_det` (`TauCeti/LinearAlgebra/Matrix/ResidueKernel.lean`: `maximalIdeal R = Ideal.span {ϖ}`, conclusion `ϖ ^ finrank (ResidueField R) A.residueKer ∣ A.det`; local and principal, so §0.3 is not in the library); `Matrix.det_mem_prod_col_ideals` (`…/Determinant/IdealDivisibility.lean`; the same file has entrywise forms only, no rank statement); `Matrix.rank_map` (`TauCeti/LinearAlgebra/Matrix/Rank.lean`, both fields); `Matrix.det_aeval_eq_resultant` (`…/Charpoly/Resultant.lean`: any commutative ring, `f.natDegree ≤ m`, degrees `card ι`, `m`); `TauCeti.WittVector.padicConstants`, `padicConstants_injective` (`[Nontrivial k]`), `frobenius_eq_self_iff` (`[IsDomain k]`), `exists_padic_charpoly` (`TauCeti/RingTheory/WittVector/PadicConstants.lean`); `TauCeti.formallyEtale_iff_bijective_mapBaseChange` (`[Algebra.FormallySmooth R T]`); `TauCeti.derivationLinearEquivTangentKer` (a commutative Hopf algebra, with no cocommutativity assumed, so it serves a non-commutative `N`); `TauCeti.DeltaRing.IsFrobeniusLift`; `TauCeti.Dagger.weakCompletion`; `Polynomial.Monic.eq_of_forall_valuation_resultant_eq` (monic over `ℤ_[p]`, equal valuations against monic tests with both resultants nonzero: it needs equality and integrality, so it does not give the one-sided statement over `ℚ_p`). Mathlib: `Matrix.exists_rank_normal_form`, `Polynomial.resultant_map_map`, `resultant_zero_right` (`0 ^ m * f.coeff 0 ^ n`, so `Res(1, 0) = 1` at degrees `0, 0`), `resultant_eq_prod_eval` (`f.leadingCoeff ^ n * ∏ g(roots)`, no sign), `resultant_mul_left`, `Matrix.charpoly_mul_comm'`, `charpoly_mul_comm`, `charpoly_map`, `trace_mul_comm`, `trace_eq_neg_charpoly_coeff`, `Polynomial.aeval_algHom_apply`, `Polynomial.lifts`, `exists_prime_orderOf_dvd_card`, `WittVector.frobeniusEquiv`. Every name the README cites exists at the pins.

### Duplication and ownership

Neither planned section is stated anywhere: no roadmap on main or open states the structure of finite group schemes with trivial Frobenius (FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.13 uses "the structure of Frobenius kernels" in a sketch without a unit for it), and AbelianSchemesAndArithmeticModuli §A6.9 has only the two-sided lemma. Both suppliers are on main; Layer A6 ends at §A6.43 and Layer R07.1 at §R07.1.44, so §A6.44 and §R07.1.45 are free, no other open roadmap takes them, and both statements are in the supplier's generality (any prime and any two monic polynomials; any field of characteristic `p`, any finite group scheme). Both `gaps` entries of the plan name these suppliers and layers, and the README lists each under its supplier as a section it adds. No sentence says a supplier states them today.

Citations of roadmaps on main were resolved at main: AbelianSchemesAndArithmeticModuli §§A3.1, A6.1, A6.9, A6.10, A6.11; SchemeAndStackFoundations §§3.8, 4.1; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.1, R07.1.13, R07.1.14, R07.2.18, R07.2.19; AbelianSchemesAndArithmeticModuliPartII §§F1.1, F1.3, F2.3; AbelianVarietiesOverFiniteFields §§1.2, 6.2; PadicDifferentialEquationsAndRigidCohomology §§RD.6.23, RD.7.7; KloostermanSheavesAndBesselIsocrystals §4.4. Each exists and states what is used (C01 aside). DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 was read at its open head: it says that no statement asserts the identification with the formal library's objects, as the Statuses paragraph reports.

The six family suppliers with a design were read as accepted on the board: CrystalsAndSyntomicWindows §1.1 (c), (e), (f), (l), §2.3 (b), (e)–(i), §3.4 with its headline (1), (a), (b); CrystalsAndSyntomicWindowsPartIII §3.3 (d); CrystalsAndSyntomicWindowsPartIV §3.4 (e) (the law `φ(P_(s,σ)) = P_(φ∘s,σ′)`), (g) ((C1)–(C4), with matrices in `M_(Idx_m′ × Idx_m)(T)` and `c_(y,x)(V) = P·E` at `(s_x, σ)`, the conventions this README uses); AbelianDualityAndLifting §1.1, §2.3 (the six named clauses), §3.5 (c); AbelianDualityAndLiftingPartII §1.1 (a) (iv) (a weakly complete ring onto a finite ring with kernel `pT` is dagger-finite), (b), §1.2 (c), (e), §3.5 (e); NeronModelsAndHeightsPartII §1.1 (a)–(c). Each cited clause exists and states what this roadmap uses of it. TransferToTheTorus: C02.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFields, TwistedBundlesAndHermitianPencilsPartII, FiniteFlatGroupsAndIntegralPadicHodgeTheory, AbelianVarietiesOverFiniteFields, PadicDifferentialEquationsAndRigidCohomology; Frobenius-fixed Witt vectors and finite group schemes: FiniteFlatGroupsAndIntegralPadicHodgeTheory (cited, and receiving §R07.1.45); point counts and slopes: AbelianVarietiesOverFiniteFields (cited as comparison); rigid trace formula: PadicDifferentialEquationsAndRigidCohomology (comparison); nothing else shared.

No open pull request changes this roadmap, drops an id it cites or adds either planned id; there is no copy of it on main.

### Supplier order and sections

The dependency check:

```text
candidate: CrystalsAndSyntomicWindowsPartV is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1068 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The section check printed 20 lines, all of one kind, and no CYCLE, HELD, NO-NEEDS or UNSECTIONED line; the first and the last are

```text
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartV/README.md:372: CrystalsAndSyntomicWindows §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartV/README.md:587: TransferToTheTorus §1.3: no roadmap has that name
sections: 20 finding(s) against 986aaf99e266 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

and the eighteen between them name, at lines 372–374 and 585–587, CrystalsAndSyntomicWindows §§1.1, 2.3, 3.4, CrystalsAndSyntomicWindowsPartIII §3.3, CrystalsAndSyntomicWindowsPartIV §3.4, AbelianDualityAndLifting §§1.1, 2.3, AbelianDualityAndLiftingPartII §§1.1, 1.2, 3.5 and NeronModelsAndHeightsPartII §1.1 with the same message. The check looks for names in the roadmap repository and its open pull requests; these seven roadmaps are on the board (see Not verifiable).

Inside the roadmap the needs are acyclic: §0.4 → §2.2 (f) → (b) → (c); §1.1 (a)–(d) → (e) → §2.2 (c); (c), (d) → (e), (g). Each section has a `*Needs:*` line and each layer a Dependencies paragraph by clause. Layers 0 and 1 do not depend on each other and Layer 2 needs both, so the order of the layers is forced where it matters; no layer is named after a source.

### Headlines and downstream use

Headlines of the Summary: degree against determinant (§1.1 (e), (f)); traces from matrix realisations (§2.2 (f), with (b)); the crystalline trace identity (§2.2 (e), (g)); height one (§1.1 (b)). A design has no `Suggested.lean`: there is nothing to probe, and this lane does not elaborate. For the package: the first three headlines rest on carriers (groups over a base, models, packages, comparisons) that the pinned libraries do not have, so its docstring will have to name them as not statable; §0.3, §0.4 and the two planned supplier sections are statable on native carriers.

Downstream use: the crystalline trace identity §2.2 (e), taken from the plan's consumers (FunctionFieldLeadingTermsPartIII and PartIV), 7 clauses: crystal theory → CrystalsAndSyntomicWindowsPartIV §3.4 (g); `A` over `𝔾` with a universal vector extension → AbelianDualityAndLiftingPartII §1.2 (c); model over `rGW` and `V_m` → AbelianDualityAndLiftingPartII §3.5 (e), CrystalsAndSyntomicWindowsPartIV §3.4 (e), CrystalsAndSyntomicWindows §1.1 (c); `k`, `W(k)`, `e_a` → Mathlib `WittVector`, CrystalsAndSyntomicWindows §1.1 (e), (f); `tr(A_x)` → NeronModelsAndHeightsPartII §1.1 (a); the sum over `𝔾(k)` → written out in (e), TransferToTheTorus §1.3 (C02); `O(V_m, d, a)` → §2.2 (d); the six inputs → Conventions, each with its supplier section.

Downstream use: degree divides determinant §1.1 (e), 5 clauses: local `π` and model → AbelianDualityAndLiftingPartII §§1.1 (b), 3.5 (e); comparison with (C1)–(C3) → CrystalsAndSyntomicWindowsPartIV §3.4 (g); isogeny and degree → AbelianDualityAndLifting §2.3; `ρ_m` → §1.1 (e) itself; the bounds → §1.1 (a)–(d) with the planned §R07.1.45.

Downstream use: the characteristic polynomial from a matrix realisation §2.2 (f), 6 clauses: `R`, `ι`, `s` → §0.4; `G`, `q`, `P_G`, `b_G` → NeronModelsAndHeightsPartII §1.1 (a), (b); `ρ` with the divisibility → hypothesis, supplied by §1.1 (e) in (c); `v` and `τ` → §2.2 (b); (FP), (Det), (Isog) → Conventions; the recognition → §0.4 with the planned §A6.44.

### Copyright, arrangement and scope

Thirteen passages were set beside the sources: the proof of `corank` against the routes of §0.3 and §1.1 (a); the module docstring of Recover.lean against §A6.44; `frobenius_recovery` against §0.4; `degree_height`, `vec_bound`, the docstring of `smallFactor` and `detDiv` against §1.1 (b)–(e); the docstring of `criterion` against §2.2 (b); the docstring of `VCondition` against §2.2 (c); `orbitProd` and `CrystalTrace` against §2.2 (d), (e); Stix12 Proposition 48 with its proof against §R07.1.45; OAI26TCD Lemma 13.12 and Definition 13.10 against the comparison paragraph. No sentence of a source is reproduced or followed clause by clause; what is shared is formulas, standard names and hypothesis lists; no table, list of examples or figure is taken over. The source cited most is a formal library with no table of contents; its files Corank, Height, VecBound, SmallFactor, CDegree correspond to the clauses (a)–(e) of §1.1, which the filed text fixes and of which (e) needs (a)–(d) and (d) needs (b); the three layers and four sections do not map onto its files (Recover feeds §0.4 and §A6.44, Criterion and CrystalInstance are spread over §2.2 (a)–(g), §0.3 and §1.1 (f) have no file).

Source independence: 13 passages compared with 3 sources (OAI26lib, Stix12, OAI26TCD), none shared; largest share OAI26lib, 30 of 38 locators; contents compared with the file list of OAI26lib, which has no table of contents: independent. Dem72 could not be read and was not compared.

Research link: Rests on the README and OAI26lib: §2.2 (e) is the class `CrystalTrace` that the formal proof of the leading-term formula for abelian varieties over global function fields (OpenAI, 2026) takes at the characteristic; §1.1 (b) uses the structure of height-one group schemes (Demazure 1972; Stix 2012, Proposition 48).

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the published-mathematics and personal-mathematics tests for the crystal, degree and trace headlines, carried by OAI26lib (unrefereed formal development, commit 25d68c0). Field: arithmetic geometry. The height-one headline, not in that development, is Demazure, Springer LNM 302 (1972), venue read from Stix12's bibliography, text not opened. No author name matches the sources.

### Filed text

Compared with the filed text of board issue 45405.

| Filed section | In the design | Row |
|---|---|---|
| Scope; what the statuses mean | Summary; Conventions, Statuses | reworded |
| Owned elsewhere | Scope and ownership; supplier contracts | reworded; "Part I" follows that text to CrystalsAndSyntomicWindows, and the filed §-letters to the section ids of the accepted designs |
| Notation; the crystal | Conventions | reworded |
| §1(a) | §1.1 (a) | cited: Tau Ceti `Matrix.pow_finrank_residueKer_dvd_det` for the first claim (the library states it with the intrinsic residue field of a local ring; the filed case is `R/pR ≅ k`); second claim same |
| §1(b) | §1.1 (b) | same |
| §1(c) | §1.1 (c) | same |
| §1(d) | §1.1 (d) | same, T2 as filed |
| §1(e) | §1.1 (e) | same |
| Addition (1) | planned AbelianSchemesAndArithmeticModuli §A6.44 | moved from "beside the first lemma of §A6.9" to the end of Layer A6, where a new unit of that roadmap goes; statement same |
| Addition (2) | planned FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45 | moved from "beside `F_G` in §R07.1.1" to the end of Layer R07.1; statement same |
| §2(a) | §2.2 (a) | cited: Tau Ceti `Matrix.det_aeval_eq_resultant`; no status, as filed |
| §2(b), with "what tr is" | §2.2 (b); Conventions, Frobenius polynomials | same; the route is carried by (f) |
| Recovery lemma | §0.4 | moved; same hypotheses |
| §2(c) | §2.2 (c) | same |
| §2(d) | §2.2 (d) | same; the twisted conjugation is added |
| §2(e), the comparison | §2.2 (e) and the paragraph after (g) | same quantifiers, factor `p^d`, six inputs, status T1 and "proved in the collection's Lean development" with the closed term |

Filed text: 16 sections compared; departures: none.

Beyond the filed text the design states §0.3, §1.1 (f), §2.2 (f) and (g), the twisted conjugation of §2.2 (d), the Checks and the citation of Stix12 and Dem72; each was reviewed above.

## Not verifiable

- Dem72, Chapter II, §5: paywalled and settled as uncertified; cited by its locator, its text not read.
- The formal library was read as text at commit 25d68c0; nothing was built, so "has a closed term" was checked as the presence of the term `CrystalTrace.functionBSD` and of the six terms it applies.
- TransferToTheTorus has no design on the board, only its triage and filed text; §1.3 was checked against those (C02).
- A design has no `Suggested.lean`; this lane does not elaborate, and no probe was run.

Automatic checks set aside as false positives: the 20 UNRESOLVED lines of the section check for CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartIII, CrystalsAndSyntomicWindowsPartIV, AbelianDualityAndLifting, AbelianDualityAndLiftingPartII, NeronModelsAndHeightsPartII and TransferToTheTorus (these roadmaps are designs on the board, six of them accepted and listed before this roadmap in the board's merge order, and every cited section was read there; the citations follow the filed text); the two unresolved ids §A6.44 and §R07.1.45 (planned additions).

## Source issues

- none

## For the human reviewers

- Seven suppliers (the three CrystalsAndSyntomicWindows parts, both AbelianDualityAndLifting parts, NeronModelsAndHeightsPartII, TransferToTheTorus) are board designs, not yet in the roadmap repository; the section check prints 20 UNRESOLVED lines for `design/README.md` lines 372–374 and 585–587 until they are.
- Licence: Dem72 is cited by locator without its text (paywalled); Stix12 is course notes read from its author's page.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "60889a5b1b5a22a321d6b55dbe1f8bf5efc4647d", "job": "REV-DESIGN-CrystalsAndSyntomicWindowsPartV~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->

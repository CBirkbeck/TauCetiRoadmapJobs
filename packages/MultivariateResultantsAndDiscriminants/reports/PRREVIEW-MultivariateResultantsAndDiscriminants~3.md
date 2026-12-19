# Review of MultivariateResultantsAndDiscriminants (pull request #7190 at b32aa7e)
**Verdict:** accepted

**Summary.** Accepted: this head repairs all six findings of the previous review, and the full pass found no false statement, no unowned input and no supplier defect. There are two small corrections (the Koszul target of §1.3 needs "alternating" rather than "antisymmetric" to serve characteristic 2; the sentence of §2.1 on factorial domains claims slightly more than steps 1–5 give) and one format note, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — The Koszul target of §1.3 asks for an antisymmetric matrix, which in characteristic 2 does not give the vanishing that Hurwitz's theorem uses

The target (lines 169–172) produces "an antisymmetric matrix `M`" with `h = M f`, and the proof of Hurwitz's theorem (lines 201–202) then says `∑ gₗ Pₗ = 0` "by antisymmetry". Over a domain in which `2 = 0` an antisymmetric matrix is a symmetric one, and `∑ₗ (M P)ₗ Pₗ = ∑ₗ Mₗₗ Pₗ²`, which is zero only when the diagonal is. An implementer who states the target with `Mᵀ = −M` cannot finish Hurwitz's theorem over `𝔽₂`.

The route already constructs the right object: the bordering step sets `M_{ss} = 0`, so the matrix it builds has zero diagonal. Say "alternating (antisymmetric with zero diagonal)" in the target and "since `M̄` is alternating" at line 202. Busé's own proof has the same gap (see *Source issues*).

## C02 — "Steps 1–5 work verbatim over every factorial domain `k`" (§2.1, step 6) gives a normalized generator over `k`, not yet that it is the image of the integral resultant

Step 6 is the statement that the image `ρ` of `universalResultant d` generates `resultantIdeal (genericForm k d)`. Run over a factorial domain `k`, steps 1–5 give a prime generator `R_k` with value `1` at `(X_i^{d i})`. The image `ρ` lies in the ideal and has the same value there, so `ρ = q R_k` with `q` of value `1` at that point; nothing in steps 1–5 makes `q` a unit. One more input does: the degree of `R_k` in each block of coefficients equals that of the integral resultant, `∏_{j ≠ i} d j`, which is §3.2 run over `k`.

Say what the steps give ("a normalized generator over `k`; it is the image of `universalResultant d` once the degrees of §3.2 are known over `k`"), or leave the whole of step 6 to the citation. The description's sentence "the proof given covers factorial domains" takes the same qualifier.

## N01 — Step 3 of the route of §2.1 uses the primality of §1.2, which needs `n ≥ 1`, while the target is stated for every `n`

For `n = 0` there is no coefficient to choose and the ideal is the unit ideal, so `r = 1` directly; one clause in the route would say so.

## Verified sound

Previous findings, at this head:

- R01 (primality false for empty `σ`): repaired. `[Nonempty σ]` is on all six declarations (`isPrime_inertiaIdeal_genericForm`, `prime_map_universalResultant`, `prime_universalResultant`, `prime_universalDiscriminant`, `prime_map_universalDiscriminant`, `exists_prime_sq_eq_map_universalDiscriminant`); §1.2 and §2.2 say "for `n ≥ 1`", with a negative control for `n = 0`.
- R02 (Check of §3.4): repaired. It now reads `resultant ![n, m] ![X 1 ^ n, X 0 ^ m] = (−1)^{mn}`.
- R03 (own multiplicity, Stickelberger re-derived): repaired. §4.3 uses `MvPolynomial.pointMultiplicity` and cites ZeroDimensionalIdeals §§2.1, 2.3; the scope section lists both as not owned.
- R04 (Bézout count restated): repaired. §4.1 (c) cites GroebnerEliminationAndBezout §6.3; steps (a), (b) kept.
- R05 (§2.1 and §4.5 each needing the other): repaired. The Macaulay matrix is defined in §2.1; §4.4 refers back.
- R06 (unowned inputs of Layer 6): repaired. Primitivity is a target of §6.1 with its own proof; Corollary 4.17 and Theorem 4.18 are targets of §6.3; the inputs of §6.4 are seven targets in prose with locators.
- C01–C07, N01–N02 of the previous review: all applied (the three definitional declarations are gone; locators and names corrected; "Related roadmaps"; Chow forms credited to AlgebraicModuliForArithmeticGeometry §1.6; docstrings on every declaration; published title recorded).

| statement | instances tried | values computed (README / other side) | result | change |
| --- | --- | --- | --- | --- |
| §1.2 inertia forms, one variable, primality | `![X0²,X1²]`; `![X0,X0]`, `j=0`; `n=0` | `resultantIdeal = ⊤`; `X0·1 ∈ (f)`, `X1^N ∉ (X0)`; unit ideal, excluded by `n ≥ 1` | holds; BJ (2.1.1)–(2.1.4) at BJ lines 166–197 | none |
| §1.3 Koszul, regularity, Hurwitz, Cor. 3.12 | `M = [[1]]`, `f = (P)` over `𝔽₂`; induction order on `#S` | `∑ (MP)P = P² ≠ 0` for symmetric `M` with diagonal `1`; route's `M_{ss} = 0` | route sound with alternating `M` | C01 |
| §2.1 existence and uniqueness | `d=(1,1)`, `t=1`; `d=(0,0)`; `σ` empty; `k` factorial | `det M = U00U11 − U01U10`, value `1`; `(U0,U1)` not principal; `r=1`; `ρ = q R_k` | holds over `ℤ`; step 6 by citation | C02, N01 |
| §2.2 irreducibility | `n=1`; `d=(1,1)`; `n=0` | `U` prime; `2×2` determinant irreducible; `1`, excluded by `[Nonempty σ]` | holds | none |
| §3.1 linear forms, multiplicativity | `Res(X0X1, X0+X1)` | `det[[1,0],[1,1]]·det[[0,1],[1,1]] = 1·(−1) = −1` | holds | none |
| §3.2 scaling, multidegree, isobarity | `Res(tX0,X1)`; `Res(X0²,tX1³)`; `d=(1,1)` weight `α₀` | `t`; `t²` (exponent `d₀=2`); both monomials weight `1 = ∏d` | holds; BD (1.7), (1.9) at BD lines 221–247 | none |
| §3.3 divisibility, linear changes | `M=diag(t,1,…)` on `(X_i^{d i})`; `G=(X0X1, X0²+X1²)`, `μ=(2,2)`; `G=0` | `t^{∏d}` both sides; `Res(G) = 1·1`; `Res(F) ∣ 0` | holds; BD (1.8), BM line 233 | none |
| §3.4 permutation | swap, `d=(1,1)`; `![n,m] ![X1ⁿ,X0ᵐ]` | `−1 = (−1)¹`; `(−1)^{mn}`, matching `binaryResultant_X_pow_X_pow_swap` | holds | none |
| §3.5 base change, hyperplane | `n=1`: `aX^d`, `g=bX^e`; `Res(aX0+bX1, X1)`; `n=0` | `ab^d` both sides; `a` both sides; `1 = 1` with `e^{0−1}` junk exponent `e⁰` | holds; BM (2.2) | none |
| §3.6 vanishing, radical | `(X0²+X1², X0³+X0X1²)` over `ℚ`; `(X_i^N a)`; empty `σ` | `Res=0`, zeros `(±i,1)`; `a^{nN^{n−1}}`; `1≠0`, no `x≠0` | holds; BJ Prop. 2.4 at lines 235–261 | none |
| §4.1 chart algebra | `(X0²−X2², X1²−X2²)`; `X0−aX1`; `(X0X1, X0(X1−X2))`; `r=0` | `dim 4`; `p(c)=a−c`, top coefficient `−1`; `ρ₀=0`, `A_F=K[x₁]`; `dim 1` empty product | holds; supplier §6.3 covers the use | none |
| §4.2 norm formula | `X0−aX1` with `X0−cX1`; `F₁=X1`, `G=X0^e`; `r=0`, `F=cX^d` | `a−c` both; left `±1`, right `0` (so `ρ₀≠0` needed); `c = 1·c` | holds | none |
| §4.3 Poisson formula | `(X0−X2, X1−X2, F₃)`; `(X0², X1−X2, F₃)`; `r=0` | `F₃(1,1,1)`; `F₃(0,1,1)²`, multiplicity `2`; `c = c¹` | holds; Stickelberger sign `(−1)^D` cancels | none |
| §4.4 Macaulay's formula | `d=(1,1)`, `t=2`; `d=(1,1,1)`, `t=2`, `a=(1,1,0), b=(1,0,0), c=(0,0,1)`; `n=1` | `a(ae−bc)`, minor `a`; `det M = a0·1`, `Res=−1`, minor `a0(a0b1−a1b0) = −1`; `c=c·1` | holds; D'Andrea §3.4 for all `t > tₙ` | none |
| §5.1 one variable | `5X³`; `d=0` | `5`; generator `U`, value the constant term | holds | none |
| §5.2 two variables | `(aX0+bX1, cX0+eX1)`; `(X0ᵐ, X1ⁿ)`; bidegrees | `ae−bc`; `1 = 1`; both `(n, m)`, so `c ∈ ℤ` | holds | none |
| §6.1 definition, primitivity | `n=1`; `n=d=2`; `p∤d`: `∑Xᵢ^d`; `p∣d`, `d≥3` and `d=2` | `U`; `4ac−b²`; zeros force `X₁..X_{n−1}=0`, then `Xₙ=0`; `X₂..=0` resp. alternating, `f=X₁^d` | holds; `a(n,d)+a(n−1,d)=(d−1)^{n−1}` | none |
| §6.2 scaling, hyperplane, invariance | `n=d=2`; `r=1`: `Res(2aX0+bX1, f)`; `M=diag(t,1)`; empty `σ` | `t²`; `(2a)² f(−b/2a,1) = a(4ac−b²)`; `t²(4ac−b²)`; `1=1` | holds; BJ Prop. 4.7, 4.13 | none |
| §6.3 vanishing criterion | `X0X1+X2²`, `X0²+X1²+X2²` over `𝔽₂`; `X0³+X1³` over `𝔽₃`; `n=1` | `−2/2=−1`; `8/2=4=0`; `27=0`, zero `(1,−1)`; `a=0 ⇔` zero | holds; BJ 4.16–4.18 at lines 2354–2450 | none |
| §6.4 irreducibility | `n=d=2`, `𝔽₂`; `n=2,d=3`, `𝔽₂`; `n=1`; `r ∣ (d−1)^{n−1}` and `+(−1)ⁿ` | `b²`; `(bc+ad)²`; `U`; consecutive integers, `r=1` | holds; BJ 4.19–4.26, 4.31 | none |
| §6.5 binary forms | `d=2`; `d=3`; Mathlib `resultant_deriv` sign | `(−1)(b²−4ac)`; `−formDiscr`; `(−1)^{d(d−1)/2} lc·discr`, `U₀` cancels | holds; BJ Remark 4.8 | none |
| §6.6 base-change divisibility | `g=(X_i)`; `n=1`: `aX^m`, `bX^e` | `Disc(f) ∣ Disc(f)`; `a·b^m ∣ ab^m` | holds; BJ Prop. 4.15 | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.1 | GroebnerEliminationAndBezout §6.3 | yes (main) | yes: finite codimension of the leading forms gives dimension `∏ deg fᵢ` over any field | `deg f̃ᵢ = dᵢ` since `F̄ᵢ ≠ 0` |
| §4.3 | ZeroDimensionalIdeals §§2.1, 2.3 | yes (main) | yes: `pointMultiplicity`; `charpoly_lmul_eq_finprod` for `K` algebraically closed, finite quotient | both realised in Tau Ceti |
| §3.1, §3.3, §5.2 Checks | ArithmeticDynamics §§0.4, 0.9, 0.10, 0.13 | yes | yes | Checks only |
| Related roadmaps | ArithmeticDynamics §§0.12, 0.15; SymmetricPolynomialsAndBinaryForms §5.4; AnalyticNumberTheoryPartII §5.4; ArithmeticStatisticsPartI §0.3 | yes | yes | not suppliers |
| Scope | GroebnerEliminationAndBezout Layer 2; BernsteinKushnirenkoRootCounts Layer 1; AlgebraicModuliForArithmeticGeometry §1.6; ChowFormsAndHeightsOfSubvarieties | yes | yes | deferrals |

- Downstream use: `resultant_eq_zero_iff`, 5 clauses: field → Mathlib `Field`; positive degrees, homogeneous → Mathlib `MvPolynomial.IsHomogeneous`; `resultant d F` → §2.1; common zero over `K̄` → Mathlib `AlgebraicClosure`, `aeval`; proof → §§3.2–3.3, Tau Ceti `TauCeti.exists_homogeneous_coordinate_certificate`.
- Downstream use: `resultant_eq_mul_prod`, 6 clauses: `K` algebraically closed → Mathlib `IsAlgClosed`; no zero at infinity → `eval` hypothesis, `ρ₀ ≠ 0` by §3.6; dehomogenization → Tau Ceti `TauCeti.dehomogenize`; finite `Z` → Tau Ceti `Ideal.finite_zeroLocus` with §4.1; `μ_ξ` → Tau Ceti `MvPolynomial.pointMultiplicity` (ZeroDimensionalIdeals §2.1); `ρ₀` → §3.5.
- Downstream use: `discriminant_eq_zero_iff`, 4 clauses: `d ≥ 2`, homogeneous → Mathlib; `discriminant d f` → §6.1 with its primitivity target; singular point over `K̄` → Mathlib `pderiv`, `AlgebraicClosure`; proof → §6.3 targets, §3.6.
- Source locators checked against the text: 52 (Busé–Jouanolou 31, Busé RR-5918 9, Busé–Dedieu 8, Busé–Mourrain 2 sections with all seven listed rules, D'Andrea 2).
- Library declarations opened at the pins: 22 Tau Ceti declarations of the supplier contracts (all present, in the files named) and 13 Mathlib declarations, among them `Polynomial.resultant_deriv`, `Polynomial.notMem_nonZeroDivisors_iff`, `LinearMap.det_baseChange`, `Algebra.norm_apply`.
- Cross-roadmap citations resolved on main: 14, all present. No roadmap on main or open cites this one.
- Automatic checks: all passed. Dependency check: `depcheck: 48 roadmaps, 160 edges, 0 problem(s)`. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 47 `sorry` warnings and nothing else. The elaborated types of the 68 declarations were compared with the README; the ten flagged binders are on definitions that do not use them (`CoeffIndex`, `coeffEval`, `inertiaIdeal`, the Macaulay definitions), and no theorem loses a hypothesis.
- One-tactic probe: `resultant_X_pow`, `map_coeffEval_genericForm`, `resultant_unique`, `mem_inertiaIdeal_iff`, `resultant_equiv`, `resultant_update_smul` each tried with one `simp` call unfolding the definitions; none closes.
- Headline theorems (existence and uniqueness, irreducibility, multidegree, vanishing criterion, formal rules, Poisson, Macaulay, the discriminant's definition, invariance, hyperplane formula, vanishing criterion, irreducibility, binary comparison): all stated in `Suggested.lean`; none is declared not statable.

Overlap check: read GroebnerEliminationAndBezout, ZeroDimensionalIdeals, PolynomialRemainderSequencesAndResultants; the multiplicity of a point and Stickelberger's formula are owned by ZeroDimensionalIdeals §§2.1, 2.3, the Bézout count by GroebnerEliminationAndBezout §6.3, and this roadmap cites both; nothing else shared. A search of the open roadmaps and main for inertia forms, the Macaulay matrix, the Poisson formula and the discriminant of a form finds no other owner.

Source independence: 12 passages compared with 5 sources, none shared beyond formulas and the step order the proofs force; largest share Busé–Jouanolou, about 47 of 130 locators; contents compared with Busé–Jouanolou: independent (§§6.1–6.4 follow its §§4.2–4.5 in the order the needs lines force: 6.2 and 6.3 need 6.1, 6.4 needs 6.1–6.3; Layers 1–5 and §§6.5–6.6 do not map onto it).

Research link: the universal resultant and discriminant over `ℤ` are the objects of Jouanolou (1991) and Busé–Jouanolou (2014); Busé–Mourrain (2009) use them for iterated resultants and discriminants, Busé–Dedieu for weight properties in projective enumerative geometry. Rests on the README's References and the texts read.

Scope: mainstream mathematics — headline targets stated in Jouanolou, Adv. Math. 90 (1991), per the bibliographies of three sources read; Busé–Jouanolou, Math. Comput. Sci. 8 (2014), arXiv v1 read; Busé–Mourrain, Math. Comp. 78 (2009), arXiv v2 read. Commutative algebra; no source author matches `kim-em`; lowest rung sits on Tau Ceti's binary resultants.

## Not verifiable

- Jouanolou, *Le formalisme du résultant*, Adv. Math. 90 (1991): paywalled. Its locators (§2, Proposition 2.7, Lemma 4.8.9, §§5.6–5.8, 5.11.2, 5.12, 5.13, 6.2) were checked only as Busé–Jouanolou, Busé–Mourrain and Busé–Dedieu cite them; step 6 of §2.1 rests on it.
- Macaulay, *Some formulae in elimination*, Proc. London Math. Soc. 35 (1902): no legal copy; §4.4 checked against D'Andrea §3.4.
- Zariski, Trans. Amer. Math. Soc. 41 (1937): not read; the two Zariski targets of §6.4 were checked against Busé–Dedieu, Theorems (1.15) and (1.19).

## Source issues

- **Gap** in Busé, RR-5918 (HAL inria-00077120v3) at the proof of Proposition 3.11, p. 22: the source deduces that the combination of the forms with the lifted coefficients vanishes from the matrix being skew-symmetric; it should be alternating (zero diagonal), which the Koszul complex gives and characteristic 2 needs; affects the proof.
- **Misprint** in Busé, RR-5918 (HAL inria-00077120v3) at the proof of Theorem 3.8, p. 23: the source cites "corollary 4.4" and "proposition 4.4" for the fact that a nonzero degree-zero inertia form involves the chosen coefficient; it should be Corollary 3.12; affects nothing.
- **Misprint** in Busé–Jouanolou (arXiv:1210.4697v1) at the proof of Proposition 4.7, p. 40: the source gives the sum of the exponents `a(n,d) + a(n−1,d)` as `d(d−1)^{n−1}`; it should be `(d−1)^{n−1}`, as in the proof of Proposition 4.5; affects nothing.
- **Misprint** in Busé–Jouanolou (arXiv:1210.4697v1) at the proof of Example 4.12, p. 42: for `n = 2` the source writes the form with first term `X₁`; it should be `X₁^d`; affects nothing.
- **Misprint** in Busé–Jouanolou (arXiv:1210.4697v1) at the proof of Proposition 4.13, p. 43: the source multiplies the row of partial derivatives by `det(ϕ)`; it should be the matrix `ϕ` itself; affects nothing.
- **Misprint** in Busé–Jouanolou (arXiv:1210.4697v1) at the proof of Theorem 4.26, p. 53: the source cites Lemma 4.27 for the module of differentials; it should be Lemma 4.31; affects nothing.
- **Misprint** in D'Andrea (arXiv:math/0107181) at §3.4, p. 28: in the definition of a reduced monomial the source gives the exponent of the last variable as `j − |α|`; it should be `t − |α|`; affects nothing.

## For the human reviewers

- none

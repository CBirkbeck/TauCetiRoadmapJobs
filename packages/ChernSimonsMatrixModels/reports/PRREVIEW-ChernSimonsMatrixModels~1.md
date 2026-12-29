# Review of ChernSimonsMatrixModels (pull request #9864 at 388adab)
**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons of ownership and none of mathematics: the roadmap plans Andréief's identity and the bialternant Schur polynomials again, although the pinned Tau Ceti already proves both (and RandomMatrices §8.2 owns the first). Every formula, Check and Lean statement I recomputed is correct, including the Morton sum, the Jones, Alexander, Hopf and `U(N)` evaluations and the sign and handedness conventions against the pinned Tau Ceti. There are two small corrections and three format notes, none blocking, and two points for a human reviewer (the `core` key, and two sources that could not be read).

## R01 (P2) — Andréief's identity is planned again in §4.1, though the pinned Tau Ceti proves it over ℂ and RandomMatrices §8.2 owns it

An implementer of §4.1 is asked to prove a theorem the library has, and the Scope paragraph justifies this by a distinction that does not exist. §4.1(1) (README line 486) asks for "the finite-dimensional complex Andréief identity for N-fold integrals of products of two N × N determinants of integrable functions", and the Scope bullet (lines 653–655) says that RandomMatrices §8.2 owns "real-line Andréief" while "§4.1 proves its own self-contained complex-contour Andréief identity".

The pinned Tau Ceti has `MeasureTheory.integral_det_mul_det` (with `MeasureTheory.integrable_det_mul_det`) in `TauCeti/MeasureTheory/Integral/Determinant/Andreief.lean`: for a finite index type, a σ-finite measure `μ`, and `f, g : ι → E → 𝕜` with `𝕜` any `RCLike` field (so `ℂ`), assuming only that each product `f i · g j` is integrable, the integral of `det(f i (x j)) · det(g i (x j))` over the product measure is `(card ι)! · det(∫ f i · g j)`. The integrals of §4.1 are over `ℝ^N` with Lebesgue measure and complex-valued integrands (the rotation is in the integrand, not in the domain), so this is exactly the identity §4.1 uses; there is no separate contour version. RandomMatrices §8.2 on main states the same identity (its first sentence, citing Anderson–Guionnet–Zeitouni Lemma 3.2.3).

Smallest change: remove the Andréief clause from §4.1(1) and the sentence "Keep the finite-dimensional complex Andréief proof self-contained here…" (lines 479–481); cite `MeasureTheory.integral_det_mul_det` on the *Needs:* line of §4.1 and under "From Tau Ceti"; and replace the last Scope bullet by a sentence saying that Andréief's identity is taken from Tau Ceti (stated by RandomMatrices §8.2). The Weyl-denominator expansion and the evaluation of `Z_{U(N)}` stay as they are.

## R02 (P2) — The N-variable Schur polynomial and its bialternant formula are defined again, though the pinned Tau Ceti has both

Conventions 5 (lines 136–138) says the Schur polynomial "is defined by the bialternant identity", and §4.2(1) (line 516) asks to "Define the finite N-variable Schur polynomial s_λ(x_1, …, x_N) by the bialternant identity". The pinned Tau Ceti already has the object and the theorem: `TauCeti.diagramSchurPoly` and `TauCeti.schurPoly` (`TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/Basic.lean`), the alternants `TauCeti.alternant` with `TauCeti.eval_alternant` (`TauCeti/RingTheory/MvPolynomial/Symmetric/Alternant.lean`), and Jacobi's bialternant formula `TauCeti.diagramSchurPoly_mul_alternant` and `TauCeti.schurPoly_mul_alternant` (`…/Schur/Bialternant.lean`), under the hypothesis of at most `N` rows, which is the roadmap's `ℓ(λ) ≤ N`. A second definition would leave the library with two Schur polynomials and a comparison theorem nobody planned; "From Mathlib" (line 667) currently attributes the finite-variable Schur polynomials to `MvPolynomial` alone.

Smallest change: in Conventions 5 and §4.2(1) say that `s_λ` is Tau Ceti's Schur polynomial and that the bialternant identity is the cited theorem; add the three declarations to the *Needs:* line of §4.2 and to "From Tau Ceti". The Adams coefficients `c_{λ,p}^μ`, the divisibility `p ∣ κ_μ` and the evaluation remain this roadmap's targets. In `Suggested.lean`, `schurBialternant` (a quotient of determinants, with value 0 on the diagonals) would then be better replaced by the evaluation of `TauCeti.diagramSchurPoly` at the Young diagram of `λ`, which also removes the "off the measure-zero diagonal" caveat from its docstring; this second part is an offer, not a requirement, since the quotient agrees with the polynomial almost everywhere and at the points `e^{ρ_i g_s}` under the stated hypothesis.

## C01 — The first target of §1.1 is two Mathlib theorems

§1.1 (lines 174–179) asks to "prove absolute Lebesgue integrability" of `y ↦ exp(−a y² + b y)` for `Re a > 0` and to "establish the exact evaluation" `(π/a)^{1/2} e^{b²/(4a)}`. These are `integrable_cexp_quadratic` and `integral_cexp_quadratic` in `Mathlib/Analysis/SpecialFunctions/Gaussian/FourierTransform.lean` (the second with `b.re < 0` and the same principal square root); the *Needs:* line already names the second. Say that these two facts are used from Mathlib, add `integrable_cexp_quadratic` to the *Needs:* line, and keep as targets what is new: linearity over exponential polynomials and the three rotation statements.

## C02 — No section cites a source at its claims

The eleven sections carry no locator; the only two are in the reference list (Jones 1987 and Morton 1995). A reader cannot tell which statement comes from which paper. Locators I read and can confirm: the `U(N)` integral of Conventions 5 and its `SU(2)` case are Brini–Eynard–Mariño, arXiv:1105.2012v1, equations (4.1)–(4.2), p. 19; the Weyl-denominator and Gaussian evaluation of §4.1–§4.2 is their (4.6)–(4.9), p. 20; the Adams-operation sum of §4.2(2) is their (4.10)–(4.12), p. 20, with (2.37) and (2.43), pp. 8–9; the exponent `(p² + q²)/(2pq) · g_s ‖ρ‖²` of §4.1(2) is their (4.13), p. 21. Their coupling is `g_s = 2πi/(k + y)`, the opposite sign to Conventions 2, which is worth one clause. Morton's Theorem 1 belongs at §2.1(1) and §3.2, and Jones's Proposition 11.9 at §2.2(2); I could not read either (below).

## N01 — The README writes its mathematics in TeX

Every formula of the README (lines 8–759) is in `$…$` or `$$…$$` with `\frac`, `\mathbb`, `\operatorname` and the like. The house style is Unicode with ASCII inside code spans, and a display formula as an indented code block; the project site shows the dollar signs literally.

## N02 — `Suggested.lean` imports another roadmap's Lean file

Line 7 imports `TauCetiRoadmap.QuantumGroupModularData.Suggested`, and the two §3.3 theorems on the physical level use its `Labels`, `normalizedS` and `inverseTwist`. A roadmap's Lean file imports Mathlib and Tau Ceti modules only, since the other file's declarations are targets and not library. Both statements can be written against Mathlib alone, with `a b : Fin (k + 1)`, `Real.sqrt (2 / ℓ) * Real.sin ((a + 1) * (b + 1) * π / ℓ)` and `Complex.exp (−π i a (a + 2) / (2ℓ))` written out; the README keeps its citation of QuantumGroupModularData §4.3.

## N03 — "the mirror knot T(p, q)" in Conventions 6

Line 152 says that for `q < 0` the invariants of `γ_p^q` "equal those of the mirror knot T(p, q)". For `q < 0`, `T(p, q)` is itself the mirror of `T(p, |q|)`; "equal those of `T(p, q)`, the mirror of `T(p, |q|)`" says what is meant.

## Questions for the author

- §4.3(2) says this roadmap owns the identification of `RT_red(T(p,q), V_□)` with Tau Ceti's normalised Jimbo reduced trace. DAHAQuantumInvariants §2.3 ends its paragraph on the closed formula with "the λ=(1) uncolored topological comparison consumes GeometricTopology §4.11". Is that the same comparison, so that it has two owners? I could not decide from the two texts which trace model each side uses.

## Citations of other roadmaps

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | GeometricTopology §4.11 | yes, on main | yes | closed Jones formula `(1−t²)V = t^g(1−t^{p+1}−t^{q+1}+t^{p+q})` for coprime `p, q ≥ 1` on the closure of `(σ₁⋯σ_{p−1})^q` |
| 3.2 | GeometricTopology §4.6 | yes, on main | yes | `a = 1`, `z = t^{1/2} − t^{−1/2}` gives the Conway-normalised Alexander polynomial |
| 3.2 | GeometricTopology §4.11 | yes, on main | yes | Alexander polynomial `(t^{pq}−1)(t−1)/((t^p−1)(t^q−1))` up to normalisation, stated for `p, q ≥ 2`; the cases `p = 1` or `q = 1` are its unknot statement |
| 3.3 | QuantumGroupModularData §4.3 | yes, on main | yes | `S_{ab}`, `sMat_{ab} = √(2/ℓ) sin((a+1)(b+1)π/ℓ)`, `T_{aa} = θ_a⁻¹` with `θ_a = exp(πi a(a+2)/(2ℓ))` |
| 4.3 | DAHAQuantumInvariants §2.3 | yes, on main | yes | closed formula for `RT_red`, `N ≥ 2`, coprime `r, s > 0`, `ℓ(λ) ≤ N−1`; equals §4.2(2) divided by `s_λ` at `Q = e^{−g_s}` (computed below) |
| 4.3 | GeometricTopology §4.6 | yes, on main | yes | substituted `P_L = q^{−N w(β)} tr_N(β)/[N]_q` for a braid closure, convention `a P(L₊) − a⁻¹ P(L₋) = z P(L₀)` |

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Gaussian evaluation and rotation | `θ=0, a>0, b=0`; `θ ↦ θ+π`; `g_s=−2πi/ℓ, θ=−π/4` | `√(π/a)`; factor `e^{iθ}` negates, `a` fixed; `Re = ℓ/(2π)` | true | C01 |
| 1.2 `Z_{p,q}` closed form, `Z ≠ 0 ⇔ e^{g_s} ≠ 1` | general `p, q` of either sign; `g_s=2πi, θ=π/4` | four Gaussians give `2e^{iθ}√(π/a)e^{(p²+q²)g/(4pq)}(e^{g/2}−e^{−g/2})`; `Re a = 1/(2πpq)`, `Z = 0` | true | none |
| 1.3 unknot `(1,q)`, `(p,1)` gives `[n]_v` | `(1,5,n=3)`, `(4,1,n=4)`, `n=1,2` by hand | Morton sum equals `[3]`, `[4]`, `1`, `v+v⁻¹` | true | none |
| 1.3 mirror `T(p,−q)` at `θ+π/2` | `(2,−3,n=3)` | sum at `(p,−q; v)` equals sum at `(p,q; v⁻¹)` | true | none |
| 1.3 Checks | `k=0`; `k=3` mirror trefoil | `[2]_i = 0`, `Z ≠ 0`; `t⁻¹+t⁻³−t⁻⁴`, conjugate of `t+t³−t⁴` | true | none |
| 2.1(1) `⟨W_n⟩_can = M_{p,q}^{(n)}(v)` | derived for all `p, q, n` | exponent `pq(n²−1−j²)/2 = pq(n−1+2m(n−1−m))`, bracket `v^{(p−q)k+1} − v^{(p+q)k−1}`, `k = 2m−(n−1)` | equal to `mortonSum` term by term | none |
| 2.1(2) divisibility by `v − v⁻¹`, symmetry | `v=1`, `v=−1`; `(3,5,3)` vs `(5,3,3)`; `(2,2,2)` | summands 0; exponents differ by `2qk−2`; equal; `1+v²+v⁴−v⁶` | true | none |
| 2.1(3) coprime division by `[n]_v`, even powers | `(2,3,6)`, `(3,4,4)`, `(2,5,4)`, `(3,5,6)`, `(5,7,5)`; controls `(2,2,2)`, `(4,6,2)` | exact, integral, even exponents in all five; both controls not divisible | true | none |
| 2.1(4) and Checks | `M̂_{2,3}^{(3)}`; Rosso–Jones expression; `T(3,3)` | `t²+t⁵−t⁷+t⁸−t⁹−t¹⁰+t¹¹` both ways; `t²(1+t²−t⁴)`, value 1 at `t=1` | true | none |
| 2.2 Jones formula | general `p,q`; `(2,3)`, `(2,5)`, `(3,4)`; parity at `t=−1` | `v^{pq−p−q+1}(1−t^{p+1}−t^{q+1}+t^{p+q})/(1−t²)`; `t+t³−t⁴`, `t²+t⁴−t⁵+t⁶−t⁷`, `t³+t⁵−t⁸`; 0 unless both even | true | none |
| 2.2 physical level | `k ≥ 1`, `k = 0` | `e^{2g_s} = e^{−4πi/ℓ} ≠ 1 ⇔ ℓ ≥ 3`; fails at `ℓ = 2` | true, `1 ≤ k` needed | none |
| 3.1 sign and handedness against `jonesTrace` | `σ₀³` at `a = e^{g_s/4}`; unknot | library: `δ(a⁻⁴+a⁻¹²−a⁻¹⁶) = −[2]_v(t+t³−t⁴)`; integral: `[2]_v(t+t³−t⁴)`; `δ = −[2]_v` | minus sign and `t = a⁻⁴` correct | none |
| 3.1(2) diagram Jones at `e^{−g_s/2}` | library statement | `jonesTrace = δ · eval₂ (a⁻²) jonesPolynomial`, `a⁻² = e^{−g_s/2}` | agrees | none |
| 3.2 limit | termwise limit of both ends of the folded sum; trefoil | `−2 sinh(pu/2) sinh(qu/2)/sinh(pqu/2)` over `−2 sinh(u/2)`; `1/(e^u−1+e^{−u})`, poles `u = ±iπ/3` | true; bound `k(n−1−k)/n ≥ (k−1)/2` holds | none |
| 3.3 Hopf evaluation | `(a,b) = (0,0), (0,1), (1,1)` | `1`; `sinh(g)/sinh(g/2)`; `(e^{2g}−e^{−2g})/(2 sinh(g/2))` | equals `sinh((a+1)(b+1)g/2)/sinh(g/2)` | none |
| 3.3 normalisations | `ℓ` general; `k = 0` | `Z_{1,1} = −4πi e^{−πi/4} e^{−πi/ℓ} √(2/ℓ) sin(π/ℓ)`; `−4π e^{−πi/4}` | true | N02 |
| 4.1 `Z_{U(N)}` closed form | `N=1`; `N=2` against `Z_{p,q}`; general | `e^{iθ}√(π/a₁)/(2π)`; ratio `e^{iθ}√(π/a)/(2π)²`; `Σ sgn e^{g ρ_σ·ρ_τ} = N! ∏ 2 sinh((j−i)g/2)` | true | R01 |
| 4.2(1) `p ∣ κ_μ` | general; `λ=(2,0,0), p=2` | `κ_μ = p(p‖w‖² + Σ w_i(1−2i))`; `κ = 12, 0, 4` for `(4), (2,2), (3,1)` | true | R02 |
| 4.2(2) Adams sum | general; `p=1`; `N=1` | prefactor `v^{pqκ_λ + Nq(p−1)|λ|}`, term `v^{−qκ_μ/p}`; `s_λ(e^{ρ g})`; 1 | true; equals DAHAQuantumInvariants §2.3 at `Q = v²` | none |
| 4.2(3) `U(2) → SU(2)` | centre-of-mass split | shift `e^{(n−1)²pq g/4}`; `n(n−1)/2 − (n²−1)/4 = (n−1)²/4` | true | none |
| 4.2(4) Weyl-ratio form | general; `N=3`, `T(2,3)` | `e^{−(N−1)pqg/2} Σ_r e^{qgρ_r} ∏_{j≠r} sinh((j−r+p)g/2)/sinh((j−r)g/2)`; `t²+t⁴−t⁶` after `/[3]` | true | none |
| 4.3 HOMFLY at `a = e^{Ng/2}`, `z = e^{g/2} − e^{−g/2}` | trefoil by the skein, all `N`; `N = 2` against the library's Jones specialisation | `a⁻²(2+z²) − a⁻⁴ = t^N(t+t⁻¹) − t^{2N}`; `a = A⁴`, `z` differs by sign, even in `z` for a knot | true | none |
| 4.3(1) shift invariance `λ ↦ λ + c·1` | general | `ΔC₂ = c|λ| + Nc²/2` cancels the Gaussian shift | true | none |

- Source locators checked against the text: 6 (Brini–Eynard–Mariño (2.37), (2.43), (4.1)–(4.2), (4.6)–(4.9), (4.12), (4.13)); the README itself gives 3, none readable.
- Library declarations opened at the pin: `integral_cexp_quadratic`, `integrable_cexp_quadratic` (Mathlib, `Gaussian/FourierTransform.lean`), `tendsto_tsum_of_dominated_convergence`; Tau Ceti `jonesDelta`, `MarkovBraid.jonesTrace`, `jonesTrace_one_strand`, `jonesTrace_sigma_pow_three`, `BraidWord.jonesTrace_toBraid_eq_eval₂_jonesPolynomial`, `MarkovBraid.reducedHomfly`, `jonesDelta_mul_eval₂_reducedHomfly_jones`, `quantumInteger`, `MarkovBraid`, `integral_det_mul_det`, `schurPoly`, `schurPoly_mul_alternant`, `diagramSchurPoly_mul_alternant`.
- Cross-roadmap citations resolved: 6 of 6 (table above), all on main.
- Dependency check: 0 problems, no UPWARD or CYCLE line. Section check: 0 findings.
- Elaboration: `Suggested.lean` elaborates with 22 `sorry` warnings and nothing else. The file has no `variable` block, so no binder is lost; signatures compared with the README by reading.
- One-tactic probe, decided by reading: no sorried theorem closes by `simp`, `rfl` or one library lemma (each needs an integral evaluation, a finite-sum identity or a supplier); `quantumNat_eq_quantumInteger` is a comparison with the library's notion.
- Downstream use: `Ŵ^{(2)}_{p,q}` equals the Jones polynomial of the torus braid closure, 5 clauses: integral → §1.2; framing and unknot quotient → §1.3; Morton sum → §2.1; `n = 2` → §2.2; `jonesTrace`, `jonesDelta` → Tau Ceti with GeometricTopology §4.11.
- Downstream use: Melvin–Morton–Rozansky limit, 3 clauses: `Ŵ^{(n)}` → §1.3; finite sum → §2.1; Alexander polynomial → GeometricTopology §§4.6, 4.11. Fundamental `U(N)` loop equals `reducedHomfly`, 4 clauses: integral → §4.1 (Andréief from Tau Ceti, R01); Schur insertion → §4.2 (R02); `RT_red` → DAHAQuantumInvariants §2.3; `reducedHomfly`, `homflySpecialization` → Tau Ceti with GeometricTopology §4.6.

Overlap check: read DAHAQuantumInvariants, GeometricTopology, EquivariantGlNLinkHomology, and RandomMatrices and QuantumGroupModularData as cited; Andréief's identity is shared with RandomMatrices §8.2, its owner (R01); the `λ = (1)` comparison with DAHAQuantumInvariants §2.3 is a question for the author; nothing else shared.

Source independence: 6 passages compared with 1 source (Brini–Eynard–Mariño §4.1), none shared beyond formulas; largest share Jones 1987, 2 of 3 locators, text not readable; contents compared with Brini–Eynard–Mariño: independent.

Research link: The integrals are those of Lawrence–Rozansky (1999) and Mariño (2005), derived by Beasley–Witten (2005); the evaluations are Rosso–Jones (1993), Morton (1995) and Brini–Eynard–Mariño (2012), who build the torus-knot spectral curve on them. Rests on Brini–Eynard–Mariño §§2, 4, as read, and the README's references.

Scope: mainstream mathematics — Morton, Math. Proc. Cambridge Philos. Soc. 117 (1995); Rosso–Jones, J. Knot Theory Ramifications 2 (1993); Mariño, Comm. Math. Phys. 253 (2005); Brini–Eynard–Mariño, Ann. Henri Poincaré 13 (2012); all four verified in the Crossref record of the DOI. No cited author matches the pull request's author.

## Not verifiable

- Morton 1995, Theorem 1 and Equation 2: the publisher's page is not an open copy and no author copy was found; the formula of §2.1 was checked by deriving it from the integral instead.
- Jones 1987, Proposition 11.9 and Equation 12.1: the journal copy is not open; the formula of §2.2 was derived from §2.1 and compared with GeometricTopology §4.11.
- The description's statement that 17 of the 22 theorems were proved in a local prototype: no such file is in the pull request.

## Source issues

- none

## For the human reviewers

- **Scope.** `metadata.toml` has `core = true` with topic `math.QA`. The subject is named after a model of mathematical physics; what the roadmap builds is integral evaluations and their equality with knot and quantum-group invariants. Whether that is a core area is a maintainer's call.
- **Not tested.** Jones 1987 carries two of the README's three locators and Morton 1995 the third; neither text could be read, so wording and arrangement were compared with Brini–Eynard–Mariño only.

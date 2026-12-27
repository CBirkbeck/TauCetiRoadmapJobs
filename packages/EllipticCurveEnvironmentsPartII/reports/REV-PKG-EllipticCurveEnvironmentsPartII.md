<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47649#issuecomment-8115854318 -->
Review (codex) of 340b45e

Verdict: needs_changes

**Source independence:** 31 passages compared with 4 sources; no copied expression found. Largest share OAI26lib, 17 of 26 target/comparison locator groups (17 `Locators:` paragraphs, the additional DLMF equation, and eight manuscript comparisons). Its EC module organization, rather than a nonexistent chapter contents, was compared with the roadmap's layers: the grouping is by mathematical dependencies, not a reproduced contents sequence.

**Research link:** The addition, theta-space and all-place metric interfaces supply the elliptic-transfer programme described by OpenAI (2026), OAI26BSD §3.2, and the canonical-metric construction compared with OAI26TSF Definition 2.9. This connection is stated in the README and borne out by those source passages; it does not certify the programme's final theorems.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI mathematical collection's unrefereed formal statements and their research use. The targets concern complex analysis, algebraic curves and arithmetic heights. Their carriers and principal results occur in OAI26lib; the native generalizations use pinned curve and function-field mathematics. DLMF23 (23.6.9) supplies the additional classical sigma comparison.

1. **F01** (P2) The discrete-radius description of a disc ball requires a positive exponent.

   A reader applying the last sentence of the subgroup theorem's docstring at exponent zero obtains the wrong subgroup. In `packages/EllipticCurveEnvironmentsPartII/Suggested.lean`, lines 71–72, the description for `r = |π|^k` has no restriction on `k`. Take the usual absolute value on ℚ₅, π = 5, k = 0, the curve y² = x³ − x, and its affine point P = (0, 0). This point is nonsingular: the x derivative of x³ − x at zero is −1. The coefficients have absolute values at most one, and ρ(P) = max(1, 0)^(−1/2) = 1 ≤ r = 1. However, P is not the point at infinity and |x(P)| = 0 < |π|⁰ = 1. Thus the ball contains P and the asserted description excludes it.

   Add `k ≥ 1` to that sentence, as the comparison in `packages/EllipticCurveEnvironmentsPartII/README.md`, §2.7a, line 300, already does. For this same example and k ≥ 1, both descriptions exclude P; more generally r < 1 gives max(1, |x|) ≥ r⁻² > 1, hence precisely |x| ≥ r⁻². The subgroup theorem's formal statement needs no change. The pinned `WeierstrassCurve.mem_formalPointFiltration_iff_valuation_xCoord`, in `TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/Point/Depth.lean`, line 125, also requires a nonzero natural-number index.

**Summary.** Changes are needed for one missing restriction in a mathematical sentence in the Lean file: its description of a discrete-radius ball fails at radius one. The theorem signatures elaborate, the supplier additions elaborate in their intended context, and the source, dependency and filed-text checks found no further blocking issue. There are no small corrections or format notes.

## Verified sound

This is an independent package review. There is no earlier package review to discharge and no maintainer note in the brief. I read all 17 numbered README targets, both supplier units, their Lean declarations, the manifest and metadata, and the 16 numbered sections of the filed text. Mathematical assertions in routes, comparisons, Checks and docstrings were included. The earlier design corrections were checked where they affect the filed-text comparison below; they were not treated as independent evidence of correctness.

**Elaboration and the acceptance test.** Running `lake env lean` on `packages/EllipticCurveEnvironmentsPartII/Suggested.lean` from the pinned content checkout returned exit 0, with two `sorry` warnings and no other diagnostics. Appending `additions/cmg-base-point-free-pencil-trick.lean` to the main supplier's `Suggested.lean` in a separate probe also returned exit 0, with only `sorry` warnings. The package files were not changed. There are no admitted data definitions, `set_option` commands, prohibited imports or imported roadmap target files.

I elaborated `#check @name` for all three declarations in this package's target file and both appended declarations. The disc theorem retains the field, decidable equality, short normal form, nonarchimedean hypothesis and both coefficient bounds; the ball theorem also retains `0 ≤ r`. The pencil signatures retain the function-field hypothesis, the place-wise base-divisor condition, and, for surjectivity, exact constants, genus one and the degree/nonprincipal alternative. No required binder was lost. `discFunction` has a real body on the native nonsingular-point carrier, which includes infinity and nonsingular affine points even when the cubic is singular.

The one-tactic probes tried `simp`, `rfl` and `infer_instance` on each of the four new sorried theorems, in its elaborating context. None closed. The closest individual library lemmas were opened as well: the formal filtration lemma requires its valued-completion carrier and a positive depth, and the native pencil lemma concerns the pencil 1, z in its high-degree range. Neither is an `exact` proof of the proposed general statement. No padding was found. In particular the general subgroup assertion is neither a boundary case nor an already available ball theorem on an instantiated seminormed group.

The README's headline list and its target-file coverage are:

| Headline | README | Lean coverage at the pins |
| --- | --- | --- |
| Every theta model admits metric data; the distances and quadratic functions are unique | 3.13, 3.9(e), 4.14(g) | Explicitly named as not statable in the module docstring: the theta-model/place/metric carriers are in Part I's target file, not the pinned libraries. |
| Addition law, sections X and Y, and their cubic relation | 1.1 | Explicitly named as not statable on Part I's theta data. The native lattice-sigma laws are cited, not redeclared. |
| Theta-space dimension, pencil trick and Weierstrass basis | 1.4–1.6 | Explicitly named as not statable on S(d, z); the general function-field pencil statements are supplied separately. |
| Ultrametric disc law over a nonarchimedean field, and its subgroup balls | 2.7a | `discFunction_add_le_max` and `exists_addSubgroup_carrier_discFunction_le`, on native points. |

The three owned backticked names in the README resolve to this file's three declarations. The other theta carriers cannot be obtained by importing Part I's proposed target file under the package rules. The pinned theta-section and Appell–Humbert APIs do not bundle Part I's arbitrary Hamel projection, gauge, automorphism action and all-place metric datum; they are correctly used through the comparison, rather than as stand-ins.

**Adversarial computations.** The following records explicit tests of the sampled targets, the headlines, both additions and R01. Finite computations are checks of the statements and conventions, not proofs of the universal assertions; the algebraic routes and their inputs were read separately. The complex decimal checks use the normalized theta Fourier series at τ = 0.3 + 1.1i, scale s = 1.3 − 0.4i and are approximate; the rational-curve and valuation computations use exact fractions.

| Statement | Instances tried | Computed values on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| 0.17 integer bounds, unit criterion and loss | n = 12 at p = 2, 3, 5 and infinity; n = 8 at p = 2 | Norms 1/4, 1/3, 1, 12 all lie in [1/12, 12]; norm of 8 is 1/8. At infinity 1 + 1 has norm 2 = loss(2)·1; at p = 2 it has norm 1/2 ≤ 1. | Nonzero restriction and the two loss factors agree; 5 ∤ 12 and norm = 1. | None |
| 0.17 phase and roots of unity | ±1; a fourth root i | Norm(−1) = 1; norm(i)⁴ = 1 forces norm(i) = 1. Replacing the finite loss by a number below 1 fails on 1 + 0. | Correct normalization. | None |
| 1.1 addition sign | τ = 0.3 + 1.1i, s = 1.3 − 0.4i; real-torus lifts u = (0.2,0.15), v = (0.35,−0.1) | Direct product = 0.03990798993541294 + 0.14429976943307987i; sigma-square times x(v) − x(u) = 0.039907989935412905 + 0.14429976943307976i. | The opposite difference has the opposite sign. | None |
| 1.1 doubling, two-torsion and lattice values | Same τ; u as above; the three nonzero half-periods; u = 0 | Doubling sides ≈ 0.4919272229157997 + 0.09824076512532917i and 0.49192722291579927 + 0.09824076512532912i. At the half-periods, −(3x² + A)σ⁴ ≈ −1, error < 2·10⁻¹⁵. At 0, σ = 0, X = 1, Y = −1, so Y² = X³ = 1. | Signs, exceptional cases and homogeneous equation agree. | None |
| 1.1(g) sigma comparison | Periods 1, τ; DLMF half-period ω₁ = 1/2 | DLMF's exponent is ζ(1/2)w²; θ/σ has exponent −ζ(1/2)w² = αw²/2 with α = −2ζ(1/2). At w = 0 both derivatives are 1. | Factor 2 and multiplicative constant agree. | None |
| 1.2 zeta tail and residue filling | τ = i, s = 1; t = 1, i; n = 0; local σ at zero | tail(1) = 0, tail(i) = 2πi, whereas i·tail(1) = 0. With n = 0 the removable filled term is 0; σ(t)/t tends to σ′(0) = 1. | Real-linear tail is not complex-linear; the total-function case and residue sign agree. | None |
| 1.3 global quotient criterion | Constant f = 2, N = 2, D = 1; empty subset; x off the origin | N = fD gives 2 = 2; replacing f by 1 gives 2 ≠ 1. Empty restriction imposes no pointwise equations. x = X/σ² where σ ≠ 0, while at the origin σ² = 0. | Intended global quotient notion; excluded denominator-zero case is necessary. | None |
| 1.4 dimensions and sampling | d = 0 with zero/nonzero label; d = 1; negative d | Dimensions 1 and 0 at d = 0, respectively; sampling into ℂ⁰ has rank 0, so is not bijective in the first case. For degree one, sampling at the unique zero has rank 0, and away from it rank 1. Negative degree has dimension 0. | Exceptional-label and generic-sampling hypotheses do work. | None |
| 1.5 pencil trick | d = e = 2, same label; equal degrees with nonzero label difference; e = 3 | Same label: kernel dimension 1, image 4 − 1 = 3, target dimension 4. Different labels: kernel 0, image 4 = target 4. For e = 3, image 6 − 1 = 5 = d + e. | The equality-case exclusion is necessary. | None |
| 1.6 weights and leading terms | d = 0,…,7; i = 1, 3, 5, 6 | Weight-set sizes 1, 1, 2, 3, 4, 5, 6, 7. Pairs at weights 3,5,6 are (0,1),(1,1),(3,0), giving 2a + 3b = 3,5,6. The excluded i = 1 would give (0,1) and weight 3. Top values are −1 for odd weights and 1 for even weights; lower terms vanish. | Removing weight 1 and restricting b to 0 or 1 are essential. | None |
| 2.7 disc and doubling | y² = x³ − 2, P = (3,5), p = 5 | 2P = (129/100, −383/1000); ρ(P) = 1, ρ(2P) = 1/5 ≤ 1. At 2P, ρ² max(1, abs(x)) = (1/25)·25 = 1 and ρ³ max(1, abs(y)) = (1/125)·125 = 1. | Ultrametric and coordinate exponents agree. | None |
| 2.7 and 3.10 slope normalization | Same curve and point, p = 5; horizontal chord on y² = x³ − 7x + 10 | Tangent slope 27/10 has norm 5 and ρ(2P)·5 = 1. For (1,2),(2,2), slope = 0, sum = (−3,−2), all three radii are 1. Thus reciprocal max(1,0) = 1; min(1,1/0) would be 0 under total division. | Repaired reciprocal-max formula is necessary and correct. | None |
| 2.7 discriminant/good-prime bounds | y² = x³ + 1, P = (2,3), p = 2 and 3 | Δ = −432; norms are 1/16 and 1/27. At p = 2, max(abs(12),abs(6)) = 1/2; at p = 3 it is 1/3. Their squares, 1/4 and 1/9, bound abs(Δ). | Bad primes 2 and 3 are included in the inequalities, not discarded. | None |
| 2.7a arbitrary-field law and coefficient hypothesis | Cusp y² = x³; nonsingular (1,1) in characteristic 2; nonintegral coefficient over ℚ₅ | In characteristic 2 the point doubles to infinity: ρ(2P) = 0 ≤ 1. For y² = x³ + 5⁻⁶, P = (2/25,3/125), 2P = (0,1/125), so ρ(P) = 1/5 but ρ(2P) = 1. Here abs(b) = 5⁶ > 1. | Singular curves are covered on their nonsingular-point group; integrality cannot be omitted. | None |
| 2.7a balls and the docstring in R01 | r < 0, r = 0, r = 1; k = 0 and P = (0,0) on y² = x³ − x over ℚ₅ | Negative-radius ball is empty; radius zero ball is {∞}; radius one ball is the whole group. At k = 0, ρ(P) = 1 ≤ 1, but abs(x(P)) = 0 < 1. For k = 1, both sides exclude P: 1 > 1/5 and 0 < 25. | Formal theorem is correct; docstring's unrestricted k is false. | R01 |
| 2.8 one-sided limit and safe values | On ℤ, f(0) = 0 and f(x) = x² + 1 otherwise; B = 3 | At x = 1 the iterates are 2, 5/4, 17/16, 65/64, tending to q(1) = 1; f − B = −1 ≤ 1 ≤ 2 = f, and the sharper lower bound f − B/3 = 1 is attained. At 0 all iterates are 0. | Lower doubling and origin conventions are effective. | None |
| 2.8 quadratic and torsion laws | q(x) = x² on ℤ, x = 2, y = 3; any finite cyclic group | 25 + 1 = 2·4 + 2·9 = 26; polar(2,3) = 12; q(−2) = q(2) = 4. On a group of order n, n²q(P) = q(nP) = 0 forces q(P) = 0. | Normalization and real-valued torsion conclusion agree. | None |
| 3.9 exact points, origin and uniqueness | Good finite place; origin; difference h(P) = 1 of proposed quadratic metrics | At a good place D/ρ = 1 off zero and D = ρ = 0 at zero; the x-bound is only imposed off zero. If h(P) = 1, h(nP) = n², giving 1,4,9,…, incompatible with a fixed bounded comparison. | Fields determine the metric; scale changes of N are excluded by bounded comparison. | None |
| 3.10 raw metric and correction | Origin; y² = x³ + 1, P = (2,3), p = 3 | At 0, log(0/0) = 0 and the sigma factorization is 0 = 0·exp(0). Off zero, correction(P) = 1/3, between 1/27 and 1; hence R(2P) − 4R(P) = log(1/3). The formula identifying this exponential with correction excludes P = 0. | No logarithm or division is incorrectly cancelled at zero. | None |
| 3.11 transport and pairing | Identity automorphism with diagonal matches; a lattice shift; n = 0 | Diagonal ratio and polar are 1. With u = (0,1/2), u′ = u + (1,0), the period factor is −i, so r(u,u′) = i, r(2(u,u′)) = 1 = i⁴, and polar(x,x) = −1 = i². At n = 0 the phase powers and pairing are 1 = 1. | Period signs, doubling exponent and zero-level case agree. | None |
| 3.12 archimedean factor and transport | Origin and a real quadratic gauge Q(x) = c x² | Regularized sigma quotient at 0 is 1; its modulus is positive. Q(x + y) + Q(x − y) at x = 1,y = 2 is 10c = 2c + 8c. Transport multiplies sigma by r and the distance by abs(r), leaving the quadratic correction log abs(r). | Positivity and the log sign agree; continuity is used on the original torus, not on an arbitrary field automorphism. | None |
| 3.13 unconditional assembly | a = 0,b = 1, arbitrary archimedean comparison constant A | Δ² = 186624; integer n₀ > max(A,186624) gives n₀ ≥ 186625 and C = n₀ + 0 + 1 + 1 ≥ 186627. Thus C exceeds both place constants and abs(a) + abs(b) = 1. | No good-prime-only or conditional replacement of existence. | None |
| 4.14 slack and coordinate estimates | Good finite place; archimedean s = 2; lattice lift | Good finite slack = 1 and δ = ρ. At s = 2, the cubic estimate gives s³ + 2s⁴ = 40 ≤ s¹⁰ = 1024, and the slope estimate 3s = 6 ≤ s⁴ = 16. At a lattice lift F = H = 1 and abs(Y) = 1. | The two slack regimes and exceptional values fit the inequalities. | None |
| 4.14 Néron comparison and uniqueness | A bounded difference D satisfying D(2P) = 4D(P), with all 2ⁿP ≠ 0 | D(P) = 4⁻ⁿD(2ⁿP); with abs(D) ≤ M the bound is M, M/4, M/16,… → 0. A point killed by a power of 2 leaves the common domain, explaining its exclusion. | Comparison uses precisely its stated domain. | None |
| 4.15 weight identities | N(x) = x², d = 2,z = 3,x = 4,y = −1; m = −2 | Translation exponents: 2·3² + 2·3·3 = 36; on the right, 2·4² + 2·4·1 + 2·1 − 6 = 36. Pullback exponents: 2·64 − 48 = 80 = 8·16 − 48. | Translation sign and square on m agree. | None |
| 4.15 factorization and zero cases | Degree zero constant f = 2; f = 0 at degree −1; one ψ-factor | Constant case: empty product = 1 and c = abs(2), so both sides abs(2). Zero section: k = max(−1,0) = 0, c = 0, both sides 0. A ψ_a factor vanishes at P = −[a], fixing the sign of P_i. | Both nonzero and zero-section clauses work. | None |
| CanonicalModelsAndGonality addition 3.10 | s = 0,t = 1,D = 0; genus one, deg D = deg E = 2 | Kernel is L(E) × {0}, image of c ↦ (c,0). In equal degrees and E = D, image dimension 2·2 − 1 = 3 < 4; if E − D is nonprincipal, dimension is 4 − 0 = 4. | Zero generator permitted, zero pencil excluded; exact-constants hypothesis retained. | None |
| HeightsRationalPointsAndObstructions addition 0.36 | f(x) = x² + 1, A = −2,B = 3; then A = −3 | Doubling error = −3 = −B = 3A/2. At x = 2, q = 4 = f − B/3 = f + A/2. With A = −3 the upper law at 0 reads 2 ≤ 1, false. | Negative constants are correctly allowed when the hypotheses hold; bounds are sharp. | None |

For the disc estimates I also generated 13, 13 and 41 rational points respectively on y² = x³ − 2, y² = x³ − x + 1 and y² = x³ − 7x + 10, and evaluated the relevant expressions at p = 2,3,5,7,11,13,383. Exact counts were 448 coordinate tests, 448 correction tests, 14,133 ultrametric comparisons, 11,168 equal-radius comparisons, 11,484 integral-point pair tests and 12,320 chordal comparisons, with zero failures. The explicit values above make the normalizations independently reproducible without relying on those counts.

**Sources and locators.** All four recorded sources were readable from the legal cache. The source collection was read at commit 25d68c0, by declaration, not by a newer version. No locator was marked unverified, no additional source was needed, and the manifest was left unchanged. The fifteen seeded targets were checked at the following locations; the remaining targets 2.7a and 3.12 and the additions were checked as well.

| Target | Source opened | Hypothesis or conclusion checked |
| --- | --- | --- |
| 0.17 | OAI26lib EC/World.lean, `v_rat_inf`, `v_rat_fin`, `v_int_both`, `loss`, `v_sum`, `v_of_pow` (lines 39–116); EC/MetricAt.lean, `World.v_eps` | Integer nonzero condition; both archimedean and finite places; finite sum loss and roots of unity. |
| 1.1 | EC/Addition.lean, `add_sigma'`, `X`, `Y`, `sigma_double`, `eps_double`, `sec_X`, `sec_Y`, `homogeneous` (lines 22–176); DLMF23 (23.6.9) | Off-lattice assumptions only where division requires them; lattice definitions, two-torsion case and cubic coefficients. DLMF half-period conversion gives the stated α. |
| 1.2 | EC/Zeta.lean, `tail`, `zeta_near`, `withZeta`, `Mild`, `Sec.withZeta`, `residue`, `Sec.diff_mul`, `Sec.zeta_pair` (lines 24–213) | Total value at t = 0, n = 0, removable singularities, degree/label of residue and difference sections. |
| 1.3 | EC/Regular.lean, `Regular`, `Ell`, quotient criterion and `ell_zeta`, `ell_slope` (lines 19–194) | Global theta-section quotients restricted to subsets; denominator conditions, pullbacks and translates. |
| 1.4 | EC/RR.lean, `sample`, finite-dimensional instance, `exists_sample`, `finrank_space`, `rr`, `interpolation` (lines 23–106) | Zero-degree exceptional label, positive-degree dimension and generic property. |
| 1.5 | EC/RR.lean, `multiply`, `pencil_trick` (line 129 and its preceding definition) | No common zero; 0 < d ≤ e; unequal labels when e = d. |
| 1.6 | EC/Weierstrass.lean, `weights`, `xpow`, `sec_mon`, `mon_top`, `monMap_bijective`, `Sec.expansion` (lines 20–157) | All natural degrees, exceptional weight 1, exponent truncation and leading coefficient sign. |
| 2.7 | EC/Disk.lean, `rho`, `rho_x`, `rho_y`, `chord_rule`, `rho_ultra`, `xy_dist`, `jac`, `xy_lower` (lines 29–176); EC/Good.lean, `Good.not_dvd`, `Good.unit`, `Good.smooth` | Nonzero point restrictions; finite-place conditions; discriminant and primes 2,3; origin kept separate. |
| 2.8 | EC/Quadratic.lean, `Quadratic`, `tors`, `exists_of_upper` (lines 19,52,85) | Abelian group, real values, upper law, lower doubling and safe-point clause. |
| 3.9 | EC/MetricAt.lean, `ExactAt`, `MetricAt`, `MetricAt.mono` (lines 31–53) | All seven fields, x-bound only off zero, monotonicity in C. Uniqueness is an explicitly supplied argument, not attributed to a missing source theorem. |
| 3.10 | EC/FiniteMetric.lean, `slope_norm`, `correction`, `raw`, `raw_double`, `finite_metric` (lines 35,60,83,103,147) | Correction law at nonzero points, raw value at zero, all finite places, real square of the integer discriminant as bound. |
| 3.11 | EC/Ratio.lean, `ratio`, `ratio_double`, `ratio_parallelogram`, `cross_add`, `polar`, `ratio_nsmul`, `phase_natural`, `chi_natural` (lines 47–234) | Matching condition, nonzero lead, kernel of projection, halving argument and n : ℕ including zero. |
| 3.13 | EC/MetricExists.lean, `Model.exists_geo` (lines 17–50) | E : Model is the sole model input; choose n₀ above both constants, then assemble every place. No environment-existence hypothesis. |
| 4.14 | EC/Metric.lean, `slack`, `delta_x`, `delta_compare`, `chordal`, `delta_xy`, `slope_three`, `X_bounds`, `Y_bound` (through line 174) | Slack = 1 at good finite places; max(2,C_geo) otherwise; exact and nonzero cases. |
| 4.15 | EC/Weight.lean, `weight`, `weight_translate`, `weight_pull`, `cost_factor`, `cost_bound_factor` (through line 103) | Integer degree, square on pullback multiplier, nonzero factorization and zero-section extension. |

In this table the EC paths are within OAI26lib's `lean/OAI/NumberTheory/RankCircuits/EC`; line references are to that file's cached extraction. For 3.12 I read EC/ArchMetric.lean, `archQ`, `archFactor`, `arch_compare`, `arch_x`, `arch_transport`, `arch_metric`, including the uniform constant preceding the quantifier over field automorphisms. For 2.7a the source only states the complex-place specialization. The README says the arbitrary-field extension is argued here, and its three chord relations are available over every field in the pinned native point API; no unsupported general source attribution is made.

The manuscript comparisons were checked against OAI26BSD §3.2 (printed p. 24), Definitions 3.4–3.6 (p. 25), Theorem 3.7 (pp. 25–26, its clause (iv) on p. 26), and §§3.2.2–3.2.4 (pp. 26–28); OAI26TSF §2.2 and Definition 2.7 (p. 20), Definition 2.9 (p. 22). These are comparisons of scope, not claims that the generic-value sampling theorem supplies jets or that this part proves a transfer theorem. In particular the metric contraction at OAI26TSF Definition 2.9 is accurately distinguished from the all-place model constructed here.

**Pinned library and duplication audit.** I searched by the objects as well as the proposed names: theta multipliers, lattice sigma addition, pole spaces, pencils, formal-point depth, disc radii, upper parallelogram inequalities and Tate limits. The relevant native declarations were opened, not inferred from a search hit. These are the principal signature comparisons; file names below start at the respective library root.

| Pinned declarations opened | File and line | What is already supplied; boundary of the comparison |
| --- | --- | --- |
| `PadicComplex.norm_extends'`, `PadicComplex.isNonarchimedean` | `Mathlib/NumberTheory/Padics/Complex.lean`, 199,206 | Extension of the p-adic norm and nonarchimedeanness. |
| `Padic.norm_p`, `Padic.norm_int_le_one`, `Padic.norm_intCast_lt_one_iff`, `Padic.norm_eq_zpow_neg_valuation` | `Mathlib/NumberTheory/Padics/PadicNumbers.lean`, 866,930,935,1065 | Prime normalization and integer valuation bounds, including the divisibility criterion. |
| `padicValInt_dvd`; `AbsoluteValue`; `IsNonarchimedean` | `Mathlib/NumberTheory/Padics/PadicVal/Basic.lean`, 798; `Mathlib/Algebra/Order/AbsoluteValue/Basic.lean`, 36; `Mathlib/Algebra/Order/Ring/Basic.lean`, 108 | Native valuations and absolute-value hypotheses, not an assumption of discreteness or completeness. |
| `WeierstrassCurve.Affine.Point`, `…Point.add_some` | `Mathlib/AlgebraicGeometry/EllipticCurve/Affine/Point.lean`, 477,674 | Affine constructor carries nonsingularity of its point. The whole cubic need not have invertible discriminant. |
| `WeierstrassCurve.IsShortNF`; `…Affine.slope`, `…Affine.addX`, `…Affine.addPolynomial_slope` | `Mathlib/AlgebraicGeometry/EllipticCurve/NormalForms.lean`, 182; `Mathlib/AlgebraicGeometry/EllipticCurve/Affine/Formula.lean`, 175,245,269 | a₁ = a₂ = a₃ = 0; chord/tangent formulas and the polynomial identity used without division by 2 or 3. |
| `PeriodPair.weierstrassSigma`, `…eq_zero_iff`, `…neg`, `…hasDerivAt_weierstrassSigma_zero`, `…logDeriv_weierstrassSigma`, `…analyticOrderAt_weierstrassSigma_coe` | `TauCeti/Analysis/SpecialFunctions/Elliptic/Weierstrass/Sigma.lean`, 84,135,167,176,206,355 | Native product, zeros, normalization, logarithmic derivative and simple order; cited in 1.1 rather than reproposed. |
| `PeriodPair.weierstrassZeta_add_coe`; `…weierstrassSigma_add_mul_weierstrassSigma_sub`, `…weierstrassSigma_two_mul` | `TauCeti/Analysis/SpecialFunctions/Elliptic/Weierstrass/Zeta.lean`, 193; `…/Addition.lean`, 262,275 | Quasi-periods, addition with ℘(v) − ℘(u), and duplication with −℘′. |
| `PeriodPair.reducedSigma_add_mul_reducedSigma_sub`, `…reducedSigma_two_mul` | `TauCeti/Analysis/SpecialFunctions/Elliptic/Weierstrass/ReducedSigma.lean`, 192,211 | Reduced-sigma comparison; not Part I's arbitrary gauge on ℝ². |
| `TauCeti.finrank_thetaSections` | `TauCeti/NumberTheory/ModularForms/JacobiTheta/Sections.lean`, 372 | Positive integer level, Im τ > 0, real characteristics; transported through Part I 2.7. |
| `ZLattice.finrank_thetaSpace_nsmul_appellHumbertData`; `TauCeti.AppellHumbertData.IsPositive.finrank_thetaSpace_add_ofAddChar` | `TauCeti/Analysis/Complex/AppellHumbert/LatticeSigma.lean`, 120; `…/Frobenius.lean`, 574 | General lattice-multiplier dimensions; cited comparisons rather than duplicate constructions. |
| `TauCeti.mem_riemannRochSpace_add_poles_iff` | `TauCeti/FieldTheory/FunctionField/RiemannRoch/Pencil.lean`, 118 | Pencil 1,z with the high-degree condition on E minus the zero divisor; not the arbitrary-base-divisor kernel statement. |
| `TauCeti.Divisor.dim_eq_degree_of_genus_eq_one` | `TauCeti/FieldTheory/FunctionField/Consequences/HighDegree.lean`, 93 | Exact constants and positive degree, both retained by the new surjectivity declaration. |
| `WeierstrassCurve.Affine.mem_riemannRochSpace_natCast_zsmul_ofPoint_infinity_iff`, `…dim_natCast_zsmul_ofPoint_infinity` | `TauCeti/AlgebraicGeometry/EllipticCurve/Affine/FunctionField/Genus.lean`, 151,220 | Polynomial-plus-y pole basis and dimension n for n ≥ 1; the zero polynomial is handled explicitly. |
| `WeierstrassCurve.formalPointFiltration`, `…mem_formalPointFiltration_iff_valuation_xCoord` | `TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/Point/Depth.lean`, 70,125 | Completed Dedekind-field setting, integral equation, generic ellipticity and nonzero depth. This is less general than 2.7a, and supports R01. |
| `QuadraticMap.polar`, `QuadraticMap.polar_comm`; `TauCeti.QuadraticMap.map_zero_of_parallelogram`, `…map_neg_of_parallelogram`, `…map_zsmul_of_parallelogram`, `…map_add_add_add_map_of_parallelogram`, `…polar_add_left_of_parallelogram`, `…ofParallelogram` | `Mathlib/LinearAlgebra/QuadraticForm/Basic.lean`, 97,115; `TauCeti/LinearAlgebra/QuadraticForm/OfParallelogram.lean`, 112,120,170,188,211,229 | Polar is f(x+y) − f(x) − f(y); doubling must be injective in the target, as it is in ℝ. |
| `TauCeti.tateLimit`, `…abs_tateLimit_sub_le`, `…tateLimit_comp`, `…tendsto_tateLimit`, `…tateLimit_unique` | `TauCeti/NumberTheory/Height/TateLimit.lean`, 82,108,117,161,204 | Two-sided bounded error, convergence and uniqueness; no abstract implication from upper parallelogram to quadraticity. |
| `WeierstrassCurve.Affine.Point.canonicalHeight_parallelogram_law` | `TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Basic.lean`, 207 | A particular elliptic height, not the new arbitrary-abelian-group statement. |
| `WeierstrassCurve.weilPairing_torsionGaloisAction` | `TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/MulByInt/WeilPairing/Galois.lean`, 104 | Native nonzero torsion level; README correctly compares at n ≥ 1 while separately treating its total n = 0 convention. |
| `dslope`; `AnalyticAt`; `Topology.IsQuotientMap.continuous_iff`; `ContinuousLinearMap.le_opNorm` | `Mathlib/Analysis/Calculus/DSlope.lean`, 41; `Mathlib/Analysis/Analytic/Basic.lean`, 109; `Mathlib/Topology/Maps/Basic.lean`, 357; `Mathlib/Analysis/Normed/Operator/Basic.lean`, 234 | Difference quotient, complex analyticity, quotient continuity and operator-norm bound used by the local chart/compactness route. |
| `FiniteDimensional`; `LinearMap.finrank_range_add_finrank_ker`; `tendsto_atTop_ciInf` | `Mathlib/LinearAlgebra/FiniteDimensional/Defs.lean`, 74; `…/Lemmas.lean`, 173; `Mathlib/Topology/Order/MonotoneConvergence.lean`, 155 | Finite-module hypothesis for dimension, rank–nullity, and a decreasing sequence bounded below. |
| `isCompact_closedBall`; `IsCompact.exists_bound_of_continuousOn`; `addOrderOf_nsmul_eq_zero`; `IsAlgClosed.exists_pow_nat_eq` | `Mathlib/Topology/MetricSpace/ProperSpace.lean`, 40; `Mathlib/Analysis/Normed/Group/Bounded.lean`, 94; `Mathlib/GroupTheory/OrderOfElement.lean`, 203; `Mathlib/FieldTheory/IsAlgClosed/Basic.lean`, 81 | Proper-space compactness, the generated additive compact-bound lemma, the generated additive order lemma, and roots for positive exponent. The real two-dimensional chart and complex field meet the required hypotheses. |

No second copy of this roadmap exists on main. The current content head is a61b01ecd; the Part I supplier is the new roadmap in pull request 9292 at 597216f. I used the open-roadmap searches and read the closest scopes, including both open revisions of EllipticFunctionsLiouvilleTheory, rather than treating a similar name as proof of duplication. General elliptic functions, native sigma, general theta dimensions and native Riemann–Roch spaces have earlier owners and are cited. The remaining targets concern the collection's marked theta data and their metrics, or the genuinely more general nonarchimedean disc statement. Neither of the additions is already supplied at its claimed generality.

Overlap check: read EllipticCurveEnvironments (9292), EllipticFunctionsLiouvilleTheory (main, 9292 and 6810), SpecialFunctionsJacobiElliptic (6810), RankAndOrderOfVanishing (7620), ThetaFunctionsAndUnitsOfCMLattices (main), and AbelianSchemesWithThetaStructuresAndTheirCohomology (main). Part I owns the theta carriers, coordinates, places and metric-datum interface; EllipticFunctionsLiouvilleTheory owns ordinary lattice elliptic functions and Liouville/Hermite theory; ThetaFunctionsAndUnitsOfCMLattices owns the native sigma identities and lattice-multiplier dimensions; AbelianSchemesWithThetaStructuresAndTheirCohomology owns the higher-dimensional Frobenius formula. No competing ownership of this part's remaining objects was found in SpecialFunctionsJacobiElliptic or RankAndOrderOfVanishing.

**Suppliers and order.** Every cross-roadmap item of a numbered section's `Needs` line is resolved below. The Part I line numbers refer to `TauCetiRoadmap/EllipticCurveEnvironments/README.md` at 597216f in pull request 9292; the other roadmaps are read on main. A range in the `found` column is not being inferred from a similarly named section: the individual sections were opened. The comparison-only contracts follow the table.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.17 | EllipticCurveEnvironments §1.3 | yes, line 86 | yes | Hamel projection, phase and pairing |
| 0.17 | EllipticCurveEnvironments §2.5 | yes, line 146 | yes | theta data, gauge, frames and spaces |
| 0.17 | EllipticCurveEnvironments §4.11 | yes, line 327 | yes | places, good primes and metric datum |
| 1.1 | EllipticCurveEnvironments §2.4 | yes, line 122 | yes | normalized theta and logarithmic derivative |
| 1.1 | EllipticCurveEnvironments §2.5 | yes, line 146 | yes | theta data, gauge, frames and spaces |
| 1.1 | EllipticCurveEnvironments §2.6 | yes, line 177 | yes | section calculus and sigma laws |
| 1.1 | EllipticCurveEnvironments §2.7 | yes, line 199 | yes | division, gluing, factorization and genericity |
| 1.1 | EllipticCurveEnvironments §3.8 | yes, line 238 | yes | coordinates and chord laws |
| 1.1 | ModularCurvesPartII §1.4a | yes, README line 254 | yes | normalized lattice sigma and quasi-periods |
| 1.1 | SpecialFunctionsLame §5.1 | yes, README line 686 | yes | sigma logarithmic derivative equals zeta |
| 1.1 | ThetaFunctionsAndUnitsOfCMLattices §6.1 | yes, README line 1405 | yes | clause (c), native sigma addition/duplication |
| 1.1 | EllipticFunctionsLiouvilleTheory §2.1 | yes, README line 219 | yes | entire doubly periodic functions are constant |
| 1.2 | EllipticCurveEnvironments §2.4 | yes, line 122 | yes | normalized theta and logarithmic derivative |
| 1.2 | EllipticCurveEnvironments §2.5 | yes, line 146 | yes | theta data, gauge, frames and spaces |
| 1.2 | EllipticCurveEnvironments §2.6 | yes, line 177 | yes | section calculus and sigma laws |
| 1.2 | EllipticCurveEnvironments §2.7 | yes, line 199 | yes | division, gluing, factorization and genericity |
| 1.2 | EllipticCurveEnvironments §3.8 | yes, line 238 | yes | coordinates and chord laws |
| 1.3 | EllipticCurveEnvironments §2.5 | yes, line 146 | yes | theta data, gauge, frames and spaces |
| 1.3 | EllipticCurveEnvironments §2.6 | yes, line 177 | yes | section calculus and sigma laws |
| 1.3 | EllipticCurveEnvironments §2.7 | yes, line 199 | yes | division, gluing, factorization and genericity |
| 1.3 | EllipticCurveEnvironments §3.8 | yes, line 238 | yes | coordinates and chord laws |
| 1.4 | EllipticCurveEnvironments §2.6 | yes, line 177 | yes | section calculus and sigma laws |
| 1.4 | EllipticCurveEnvironments §2.7 | yes, line 199 | yes | division, gluing, factorization and genericity |
| 1.5 | EllipticCurveEnvironments §2.7 | yes, line 199 | yes | division, gluing, factorization and genericity |
| 1.6 | EllipticCurveEnvironments §2.6 | yes, line 177 | yes | section calculus and sigma laws |
| 1.6 | EllipticCurveEnvironments §2.7 | yes, line 199 | yes | division, gluing, factorization and genericity |
| 2.7 | EllipticCurveEnvironments §1.1 | yes, line 43 | yes | torus, lifts and norm |
| 2.7 | EllipticCurveEnvironments §3.8 | yes, line 238 | yes | coordinates and chord laws |
| 2.7 | EllipticCurveEnvironments §3.9 | yes, line 263 | yes | chord/discriminant identities; clause (f) for arbitrary fields |
| 2.7 | EllipticCurveEnvironments §3.10 | yes, line 291 | yes | theta model and automorphism action |
| 2.7 | EllipticCurveEnvironments §4.11 | yes, line 327 | yes | places, good primes and metric datum |
| 2.7a | EllipticCurveEnvironments §3.9 | yes, line 263 | yes | chord/discriminant identities; clause (f) for arbitrary fields |
| 3.9 | EllipticCurveEnvironments §2.6 | yes, line 177 | yes | section calculus and sigma laws |
| 3.9 | EllipticCurveEnvironments §3.10 | yes, line 291 | yes | theta model and automorphism action |
| 3.9 | EllipticCurveEnvironments §4.11 | yes, line 327 | yes | places, good primes and metric datum |
| 3.10 | EllipticCurveEnvironments §2.6 | yes, line 177 | yes | section calculus and sigma laws |
| 3.10 | EllipticCurveEnvironments §3.8 | yes, line 238 | yes | coordinates and chord laws |
| 3.10 | EllipticCurveEnvironments §3.9 | yes, line 263 | yes | chord/discriminant identities; clause (f) for arbitrary fields |
| 3.10 | EllipticCurveEnvironments §4.11 | yes, line 327 | yes | places, good primes and metric datum |
| 3.11 | EllipticCurveEnvironments §1.1 | yes, line 43 | yes | torus, lifts and norm |
| 3.11 | EllipticCurveEnvironments §1.3 | yes, line 86 | yes | Hamel projection, phase and pairing |
| 3.11 | EllipticCurveEnvironments §2.5 | yes, line 146 | yes | theta data, gauge, frames and spaces |
| 3.11 | EllipticCurveEnvironments §2.6 | yes, line 177 | yes | section calculus and sigma laws |
| 3.11 | EllipticCurveEnvironments §3.10 | yes, line 291 | yes | theta model and automorphism action |
| 3.12 | EllipticCurveEnvironments §1.1 | yes, line 43 | yes | torus, lifts and norm |
| 3.12 | EllipticCurveEnvironments §2.4 | yes, line 122 | yes | normalized theta and logarithmic derivative |
| 3.12 | EllipticCurveEnvironments §2.5 | yes, line 146 | yes | theta data, gauge, frames and spaces |
| 3.12 | EllipticCurveEnvironments §2.6 | yes, line 177 | yes | section calculus and sigma laws |
| 3.12 | EllipticCurveEnvironments §3.8 | yes, line 238 | yes | coordinates and chord laws |
| 3.12 | EllipticCurveEnvironments §3.10 | yes, line 291 | yes | theta model and automorphism action |
| 3.13 | EllipticCurveEnvironments §3.10 | yes, line 291 | yes | theta model and automorphism action |
| 3.13 | EllipticCurveEnvironments §4.11 | yes, line 327 | yes | places, good primes and metric datum |
| 4.14 | EllipticCurveEnvironments §2.6 | yes, line 177 | yes | section calculus and sigma laws |
| 4.14 | EllipticCurveEnvironments §3.8 | yes, line 238 | yes | coordinates and chord laws |
| 4.14 | EllipticCurveEnvironments §4.11 | yes, line 327 | yes | places, good primes and metric datum |
| 4.15 | EllipticCurveEnvironments §2.6 | yes, line 177 | yes | section calculus and sigma laws |
| 4.15 | EllipticCurveEnvironments §2.7 | yes, line 199 | yes | division, gluing, factorization and genericity |
| 4.15 | EllipticCurveEnvironments §4.11 | yes, line 327 | yes | places, good primes and metric datum |
| HeightsRationalPointsAndObstructions addition 0.36 | HeightsRationalPointsAndObstructions §0.18 | yes, README line 384 | yes | Tate limit for d = 4 and bounded doubling error; remaining quadraticity is proved in the unit |

The other citations resolve as follows. `TauCetiRoadmap/ShortGRH/ThetaFunctionsAndUnitsOfCMLattices/README.md`, §1.2, line 176, states the lattice multiplier dimension; its §6.1, line 1405, contains the sigma comparison and clause (c). `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/README.md`, §1.2, line 210, states Frobenius' dimension formula. These nested locations were included in the audit. `TauCetiRoadmap/SpecialFunctionsTheta/README.md`, §1.5, line 235, has the theta basis for half-integral characteristics. `TauCetiRoadmap/EllipticFunctionsLiouvilleTheory/README.md`, §3.1, line 384, has Hermite decomposition. `TauCetiRoadmap/ModularCurves/README.md`, §1.3, line 1273, includes the relative pole-space construction and lists the displayed bases at line 1318. `TauCetiRoadmap/EllipticCurves/README.md`, §§1.10 and 4.2, lines 639 and 1117, has the formal group and reduction filtration. These are comparisons, not upward inputs.

`TauCetiRoadmap/CanonicalModelsAndGonality/README.md`, §3.7, line 730, names the pencil trick in the route to Max Noether, but does not state the new general kernel theorem. Its Layer 3 ends with §3.9, line 795; addition §3.10 belongs there and changes no old section. `TauCetiRoadmap/HeightsRationalPointsAndObstructions/README.md`, §§0.18,0.21,0.23,0.24, lines 384,417,440,452, supplies Tate's limit, the polarization, canonical point metrics and the stated Néron normalization. Its Layer 0 ends with §0.35, line 568; addition §0.36 belongs there. The two new units derive their claims from their displayed routes and native inputs, and make no new source attribution requiring an unread book. The Heights supplier's target file states its later arithmetic headlines, not Layer 0 signatures, so no additional Lean unit is required there by its existing practice.

The new pencil unit's hypotheses cover arbitrary function fields, not only genus-one consumers; the genus-one corollary explicitly adds exact constants. Its place-wise base condition implies that at least one generator is nonzero because a function field has places. The new Tate unit allows arbitrary real A,B satisfying the inequalities, and obtains the two-sided error before invoking §0.18. The coordinate generalization 2.7a uses the native nonsingular-point group; it does not silently assume a smooth cubic. The own-roadmap unit 0.17 names the earlier Part I subject to which the place facts belong. All three accepted planned additions have concrete records and statements; no gap is left.

A later design, `packages/EllipticCurveTorsorPoints/design/plan.json`, line 1028, also expects a future HeightsRationalPointsAndObstructions §0.36, for Cauchy–Schwarz. It is not a second written addition at this head. If both additions proceed, the second to merge renumbers its addition and its citations; the present package uses the next free id on main.

The required dependency and section checks returned:

```text
depcheck: 173 roadmaps, 1003 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against a61b01ecd4ff (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

I also read the layer dependencies and each `Needs` line. They contain prerequisites rather than consumer directions; section signs and full supplier names preserve the edges. There is no upward or cyclic supply. The later Parts in the comparison and consumer paragraphs are not treated as prerequisites. Metadata has the appropriate `core = true` for number theory.

**Downstream use.** The three statements tested directly were the unconditional metric existence promised in the filed headline and Summary, the theta-section factorization used by the later Parts, and the general disc law exposed on native points. Their clauses have providers rather than unspecified contracts.

Downstream use: every theta model has unique distances and quadratic metric functions, 7 clauses: input theta model → EllipticCurveEnvironments §3.10; all places and output metric-datum interface → EllipticCurveEnvironments §4.11; finite-place metric and exactness → §3.10 here; uniform archimedean construction → §3.12; single natural constant dominating both constructions and the coefficients → §3.13; sigma factorization and required bounds → §3.9 and the assembly of §3.13; uniqueness of distances and quadratic functions, not uniqueness of the chosen bound → §3.9(e), §4.14(g). The absent native model carriers are correctly identified in the Lean docstring; no existence hypothesis from Part I §4.14 is substituted.

Downstream use: weighted absolute value of a nonzero theta section is a positive constant times distances to its zeros, 6 clauses: f ∈ S(d,z) and its domain → EllipticCurveEnvironments §2.5; factorization and nonnegative degree of a nonzero f → EllipticCurveEnvironments §2.7; real quadratic function and bilinear polar → §2.8 and §4.15(a); positive weight → §4.15(b); normalized ψ-factor and label/translation identities → §4.15(b)–(c); product formula, its sign P_i = −[a_i], positive c, and the separate zero-section extension → §4.15(d). This depends on the same unavailable theta-space carriers, not merely an arbitrary function with an assumed factorization.

Downstream use: disc ultrametricity and subgroup balls over an arbitrary nonarchimedean field, 6 clauses: native field/absolute value → Mathlib `Field`, `AbsoluteValue`; nonarchimedean norm → `IsNonarchimedean`; short curve and integral coefficients → §2.7a's explicit `IsShortNF`, ha,hb; point group including singular-cubic nonsingular points → `WeierstrassCurve.Affine.Point`; actual disc formula → `discFunction`; ultrametricity and all r ≥ 0 subgroup balls → the two elaborated theorems. Their elaborated signatures need decidable equality for the native point operations and explicitly carry it. R01 concerns only the extra discrete-radius explanation.

Filed text: 16 sections compared; departures: none.

## Filed text

The following compares the numbered sections of the filed text, board issue 42588. All T1 statuses remain T1, and the source-development claims remain claims about the declarations proved there. Manuscript-only statements remain identified as such. The opened source signatures support those statuses; this review did not rebuild the separate source development. Part I's former minor-only numbering is resolved to the corresponding full ids, rather than to a different result.

| Filed section, board issue 42588 | Package location | Disposition |
| --- | --- | --- |
| §1 | 1.1(a)–(f) | Reworded; same addition law, lattice values, sections, duplication, two-torsion and cubic statements. Clause (g) is additional. |
| §2 | 1.2(a)–(d) | Reworded; tail, zero-level zeta filling, residue and difference sections retained. |
| §3 | 1.3(a)–(d) | Reworded; global quotient definition and its restricted-set calculus retained. |
| §4 | 1.4(a)–(d) | Same; dimension cited through `TauCeti.finrank_thetaSections` and Part I §2.7, as filed, with the positive-degree and exceptional-label qualifications. |
| §5 | 1.5 and CanonicalModelsAndGonality addition 3.10 | Reworded; theta pencil statement retained; the general function-field addition is placed at its supplier's layer end under the free id, without replacing §3.7. |
| §6 | 1.6(a)–(b) | Reworded; weighted monomials, independence and basis retained. |
| §7 | 2.7(a)–(d) | Reworded; all place-specific bounds retained. The convention-level integer bounds are stated in 0.17 under the ownership/order rule described below. |
| §8 | 2.8 and HeightsRationalPointsAndObstructions addition 0.36 | Same; native quadratic-map laws cited, one-sided limit and safe clause retained; the general addition is appended rather than rewriting supplier §0.18. |
| §9 | 3.9(a)–(d) | Reworded; same exact-point predicate and seven metric fields. Uniqueness clause (e) is additional. |
| §10 | 3.10(a)–(e) | corrected: F04, reciprocal-max identity replaces the filed minimum involving total division; corrected: F03, the safe origin is handled by R(0) = 0. The previously recorded corrections are verified by the horizontal-chord and origin computations above. |
| §11 | 3.11(a)–(d) | Reworded; matched pairs, transport ratio, bicharacter and pairing equivariance, including n = 0, retained. |
| §12 | 3.12(a)–(e) | Reworded; explicit archimedean gauge, compact comparison and uniform transport retained. |
| §13 | 3.13 | Same unconditional existence over every theta model; no weakening to an instance, conjecture or additional hypothesis. |
| §14 | 4.14(a)–(f) and the Néron comparison | Reworded; inequalities and non-2-primary-torsion comparison retained. Uniqueness clause (g) is additional. |
| §15 | 4.15(a)–(d) | Reworded; all weight identities, nonzero factorization and zero-section clause retained. |
| §16 | Relation to the manuscripts, eight numbered paragraphs | Reworded; all eight comparisons retained, with printed locators and the same exclusions of jets, transfers, Cauchy estimates and discriminants. |

The filed conventions cite LocalDifferentsThroughEmbeddings §10 for integer/place bounds. That roadmap is later in the merge order. The accepted addition plan instead places exactly these bounds here in 0.17, says that they belong with Part I's places, and cites the pinned p-adic facts and EC/World.lean. This is the ownership move required by the supplier-order rule, not a replacement by an unrelated theorem. The filed end goals and the chain through the theta-model family remain in the opening Summary. The formal source citation has been made reproducible by file and declaration rather than source-code line numbers.

## Beyond the filed text

The substantive additions are 0.17 as an explicit local owner of the filed place conventions; the normalized theta/lattice-sigma comparison in 1.1(g); the arbitrary-field disc theorem and its balls in 2.7a; metric uniqueness in 3.9(e) and 4.14(g); further boundary Checks and native-library comparisons; and the target signatures on native points and for the general function-field pencil. Each was reviewed above. The two supplier units implement the filed general additions in the required layer-end form. No algorithm, narrowed good-prime-only replacement or second plan of Part I is introduced.

## Source independence and scope

I compared the 17 target-locator passages, the eight manuscript comparison paragraphs, five additional proof passages (the sigma comparison, general chord route, metric uniqueness, uniform archimedean transport and metric assembly), and the disc theorem's docstring against their source material. None reproduces source prose or a proof paragraph with words merely exchanged. Shared expressions are the mathematical formulas, standard terminology and necessary hypotheses. The source is not imported as a table, illustration, exercise sequence or dataset; the computed Checks are appropriate small instances. The new Lean declarations use native point/function-field statements and do not match a source declaration's name, binders and statement.

The largest source is a formal module collection rather than a book with chapter contents. I compared its EC module/import organization with the five layers here. Layer 1 combines Addition, Zeta, Regular, RR and Weierstrass; Layer 2 combines Disk, Good and Quadratic; Layer 3 combines MetricAt, FiniteMetric, Ratio, ArchMetric and MetricExists; Layer 4 combines Metric and Weight; Layer 0 isolates World facts. There is no one-layer-per-source-section sequence. The needed direction is witnessed by 1.3 needing 1.1–1.2, 1.5 needing 1.4, 1.6 needing 1.1 and 1.4, 3.10 needing 1.1,2.7,2.8,3.9, 3.12 needing 3.11, 3.13 needing both place constructions, and 4.15 needing 4.14. The algebraic disc extension and the two general supplier additions have the library's generality rather than the source collection's consumer-specific carrier.

Source independence: 31 passages compared with 4 sources; no copied expression found. Largest share OAI26lib, 17 of 26 target/comparison locator groups (17 `Locators:` paragraphs, the additional DLMF equation, and eight manuscript comparisons). Its EC module organization, rather than a nonexistent chapter contents, was compared with the roadmap's layers: the grouping is by mathematical dependencies, not a reproduced contents sequence.

Research link: The addition, theta-space and all-place metric interfaces supply the elliptic-transfer programme described by OpenAI (2026), OAI26BSD §3.2, and the canonical-metric construction compared with OAI26TSF Definition 2.9. This connection is stated in the README and borne out by those source passages; it does not certify the programme's final theorems.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI mathematical collection's unrefereed formal statements and their research use. The targets concern complex analysis, algebraic curves and arithmetic heights. Their carriers and principal results occur in OAI26lib; the native generalizations use pinned curve and function-field mathematics. DLMF23 (23.6.9) supplies the additional classical sigma comparison.

## Not verifiable

- I did not rebuild the external OpenAI Lean development or verify its entire dependency closure. The source declarations and the proof routes cited here were readable and were checked as text; the package's own and appended Lean signatures were elaborated against the requested pins.
- This review does not establish the final L-function or Tate–Shafarevich claims named as the programme's motivation. The README explicitly excludes those proofs and identifies their named-input status.
- The brief does not name the other operator's personal identity, so no identity comparison with the source author OpenAI can be made. The maintainers' first scope decision covers the specified source collection independently of that comparison.
- No cited text or sampled locator was inaccessible. No missing-reference request is needed. The source collection has no chapter table of contents; its actual module organization was available for the arrangement check.

Automatic checks set aside as false positives: the unresolved citations to CanonicalModelsAndGonality §3.10 and HeightsRationalPointsAndObstructions §0.36 are the two concrete supplier units in this package, not missing contracts. Both statements and their insertion locations were verified above. No dependency or section-check failure was set aside.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "340b45e322b3cfc5fe556adfea87fa80c498a3f7", "job": "REV-PKG-EllipticCurveEnvironmentsPartII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->

# Review of FractionalIntegralsAndAbelIntegralEquations (pull request #5884 at 6321073)

**Verdict:** accepted

**Summary.** Accepted: every stated result was recomputed and none is false or missing a hypothesis, every library and cross-roadmap citation resolves, and no declaration of `Suggested.lean` closes in one tactic. There are six small corrections (companion roadmaps named as owners that exist nowhere, a norm bound credited to a supplier headline that does not state it, a Check whose range of divergence is too narrow, one README/Lean difference in hypotheses, one statement true by unfolding, one missing `*Needs:*` entry) and no format note; none blocks. None of the six cited books could be read legally, so no source locator was checked against its text: that, the dating of the main source, and the relation to the two prior formalizations are left to the human reviewers.

## C01 — Companion roadmaps on the Radon transform and on index transforms are named as consumers and owners, but no such roadmap exists

A reader who looks for the owner of "the Radon transform of radial functions in dimension `n ≥ 3`" finds nothing: no roadmap on the Radon transform or on index (Mehler–Fock) transforms is on main, among the open roadmap pull requests, or among the packages on the board. The sentences are the last one of the Summary (line 42), the two bullets of *Downstream consumers* (lines 727–731) and the last sentence of *Scope and ownership* (lines 788–790). Say there that these subjects are outside this roadmap and planned, not owned. The third companion of that sentence does exist: the homogeneous distributions `|x|^λ` and their principal values are TemperedDistributionsHomogeneousAndPrincipalValue (an open roadmap), which can be cited by name.

## C02 — The `X²_c` bound of 5.1 is credited to the convolution theorem of MellinTransformOnWeightedSpaces §4.3, whose headline does not state a norm inequality

In the second prose target of 5.1 (lines 466–470) the theorem of §4.3 is said to give `‖I^α_− f‖_{X²_c} ≤ B(c, Re α)/|Γ(α)| ‖f‖_{X²_{c+Re α}}`. The headline of §4.3 at that roadmap's open head gives membership of `f ⋆ g` in `X²_c` and the `L²` convergence of the truncated transforms to the product; the inequality `‖f ⋆ g‖_{X²_c} ≤ ‖f‖_{X²_c} ‖g‖_{X_c}` appears only in its route (Young's inequality for `(0, ∞)` with `dx/x`), and its Lean statement has no norm bound. The bound itself is right (`‖x^α f‖_{X²_c} = ‖f‖_{X²_{c+Re α}}` and `‖k_−‖_{X_c} = B(c, Re α)/|Γ(α)|`). Either say that the bound is Young's inequality on `(0, ∞)` with `dx/x`, as in the route of §4.3, or list it as an input of this target in its own right.

## C03 — The Check of 6.1 says `I^α_{−,2} 1` diverges for `Re α ≥ 1/2`; it diverges for every `Re α > 0`

"`I^α_{−,2} 1` diverges for `Re α ≥ 1/2`" (line 554) suggests convergence for smaller orders. The truncation the Check itself gives, `(R² − t²)^α/Γ(α + 1)`, has modulus `(R² − t²)^{Re α}/|Γ(α + 1)|`, unbounded in `R` for every `Re α > 0` (equivalently `I^α_−` of the constant `1` is `Γ(α)⁻¹ ∫_0^∞ s^{α−1} ds`). Replace the range by "for every `Re α > 0`"; the numbers at `α = 0.6` stand.

## C04 — Fractional integration by parts (4.2) carries no hypothesis on `α` in Lean, while the README's convention gives every headline `Re α > 0`

`integral_mul_riemannLiouvilleIntegral_eq_integral_mul_weylIntegral` has no `0 < α.re`, and the README statement (lines 418–421) names none either, so by the Conventions it reads as assuming `Re α > 0`. Both are true: under the stated absolute convergence the identity is Fubini alone, for every complex `α` (both sides are `0` at the poles of `Γ`, and for `Re α ≤ 0` the hypothesis forces `f(x) φ(y)` to vanish near the diagonal). Either add the hypothesis in Lean or say in 4.2 that this identity needs none, so that prose and signature have the same generality.

## C05 — The Weyl form of the Abel transform (7.1) holds by unfolding the two definitions

`euclideanAbelTransform_eq_weylIntegralSq` is, as the route of 7.1 says, "the definition of `I^{1/2}_{−,2}` with `Γ(1/2) = √π`", plus the passage from the real power to the complex one on `r > x > 0`; as a target it asks an implementer for nothing more than the two bridges and the two substitution identities do. The module docstring of `Suggested.lean` names those four as short interface lemmas (lines 34–38) and not this one. Add it to that list.

## C06 — The `*Needs:*` line of 1.2 omits 4.2, which its third prose target uses

Fractional integration by parts on an interval (lines 183–186) is derived "from the half-line identity of 4.2", but the `*Needs:*` line of 1.2 (line 211) lists only 1.1 and Mathlib. No cycle arises (4.2 needs 1.1 and 4.1, not 1.2). Add "4.2 (for integration by parts on an interval)".

## Questions for the author

- The Check of 7.1 "Negative control for the factor `1/2` in Deans (8.132)" (line 666): does Deans print the pair `A [r² e^{−r²}]` without the factor `1/2`, or is the control against a hypothetical slip? The value `(√π/2)(2x² + 1) e^{−x²}` is right (`2 ∫_0^∞ (x² + s²) e^{−x²−s²} ds`); the handbook could not be read, so if it is a misprint there the Check should say so.
- The Radon consumer needs the inverse of `I^{(n−1)/2}_{−,2}` for `n ≥ 3`. 6.2 gives the operator of every order only for the left integral `I^α_η`, and 7.2 covers `n = 2`. Is the right-sided inverse `(−D)^m I^{m−α}_{−,2}` meant to be the consumer's own theorem (from the semigroup law of 6.1), or a target here? No consumer text exists to decide it.
- Rubin's book is cited as the second edition, volume 191 of the Encyclopedia, dated 2027. Are the page numbers (pp. 35–65, 135–136) those of that edition? Neither edition could be read.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 bridge to `TauCeti.fractionalIntegral` | `μ = 1/2, f = 1, x = 1.2`; `x = −1`; `μ = 0`; pin definition | `x^{1/2}/Γ(3/2) = 1.23608` both; at `−1`: `2i/√π` vs `0`; at `μ = 0` both `0`; pin: interval integral `0..x`, real power | true for `x ≥ 0` | none |
| 1.1 Young's bound | `α = 1/2 + 2i` on `(0,1)`; `a ≥ b`; `p = ∞` | kernel `L¹` norm `(b−a)^{Re α}/(Re α |Γ(α)|) = 18.46363`; with `|α|`: `4.47809 < 13.87`; empty interval trivial | true, constant sharp | none |
| 1.1 right integral of `1` and right power rule | `α = 0.4+0.7i, β = 0.6−0.3i, b = 1.5, x = 1.1` | `0.78741−0.59755i`; left control `1.28681−0.21289i`; power `1.40299+0.37827i` | agree with README | none |
| 1.2 power rule | `α = 0.3+0.4i, β = 0.7−0.5i, x − a = 1`; real `μ = 0.3, β = −0.4, x = 1.2` | `Γ(β)/Γ(α+β) = 0.87179+0.41741i`; real case `1.36838` | true | none |
| 1.2 semigroup, a.e. and at a point | Tonelli bound at `x`; `x = a` | `B(Re α, Re β) ∫ (x−t)^{Re α+Re β−1}|f| ≤ B (x−a)^{Re α+Re β−1} ‖f‖₁` when exponent `≥ 0`; at `x = a` both `0` | true | none |
| 2.1 derivative power rule | pole `β + 1 − α = −k`; `α = 0.6+0.3i, β = 0.4`; `α = β+1 = 1/2` | falling factorial `γ⋯(γ−m)` vanishes iff `k ≤ m`, and `Re α > k` gives `m ≥ k`; `Re(γ+1) > 0`; value `0.81048−0.22513i`; `Γ(1/2)/Γ(0) = 0` | true with `1/Γ = 0` | none |
| 2.1 left inverse, injectivity | `Re(m+1−α) + Re α = m+1 ≥ 1`; order `0` | pointwise semigroup gives `I^{m+1} f` on `[a, b]`; `I^0 u = 0` for all `u` | true; `Re β > 0` needed | none |
| 2.2 Marchaud | `φ = 1`; parts on `[a, x−ε]` | `φ = 1`: `(x−a)^{−α}/Γ(1−α)` both; boundary term `O(ε^{1−Re α}) → 0`; total `(x−a)^{−α} φ(x) + α ∫ (φ(x)−φ(y))(x−y)^{−α−1}` | true | none |
| 3.1 solvability iff | both directions; `φ = (x−a)^{α−1}`; `a > b` | forward `g = I^1 f`; backward `f = g′`; control: `I^{1−α} φ = Γ(α) = 1.34198−1.03628i ≠ 0` at `a`; empty interval both sides true | true | none |
| 3.1 explicit solution, composition | constant `φ = c`; `α = 1/2` | `I^α[c (x−a)^{−α}/Γ(1−α)] = c`; `I^{1−α}(x−a)^{α−1} = Γ(α)`; classical form constant `Γ(1/2)^{−2} = 1/π` | true | none |
| 4.1 bridge, convergence, semigroup | pin definition; `f = (1+y)^{−3}`; `f = y^{−0.3}` | pin: `∫_{Ioi c} (w−c)^{a−1} g`; semigroup `Γ(3−α−β)/2 · 1.7^{α+β−3} = 0.16962+0.00146i`; control `∫^∞ y^{−1} = ∞` | true | none |
| 4.2 parts, power and exponential pairs | `α = 0.3+0.2i, μ = 1.4−0.3i, x = 0.7`; `a = 1.2+0.5i`; `α` a pole; `Re α ≤ 0` | power `1.40324−0.02208i`; exponential `0.37454−0.21490i`; poles: both sides `0`; Fubini for all `α` | true | C04 |
| 5.1 multipliers | `α = 0.3+0.2i, s = 0.2+0.5i`; `α = 1, s = −0.5+0.4i` | left `Γ(1−α−s)Γ(s+α)/Γ(1−s) = 0.70123−0.30107i`; `Γ(s) = 0.38321−1.41542i`; right `−0.20665−0.84117i`; `−1/s = 1.21951+0.97561i` | true | C02 (prose target) |
| 6.1 definitions, substitutions, power pairs, composition | `α = 0.4+0.3i, η = 0.2−0.1i, λ = 0.5+0.2i, t = 1.3`; `η = 0.9+0.1i`; powers through composition | left `1.10123−0.05076i`; right `1.70255+0.33223i`; `t^{2α}/Γ(α+1) = 1.43372+0.24829i`; Gamma quotients telescope on both composition laws | true | C03 (a Check) |
| 6.2 operator of every order | `Re α > 0` (`m = 1`); `α = 0`; `α = −m`; inverse | `D[t^{2(α+1+η)} I^{α+1}_η f] = t^{2(α+η)} I^α_η f`; `α = 0` gives `f`; inverse reduces to `d^{m}/du^{m} I^{m}[u^η f(√u)] = u^η f(√u)` | true | none |
| 7.1 Weyl form and pairs | Gaussian; disc `x < a`, `x ≥ a`; `(a²+r²)^{−1}`; `r² e^{−r²}` at `0.6`; `r^{−3/2} 1_{r>1}` | `2 ∫ e^{−π(x²+s²)} ds = e^{−πx²}`; `2√(a²−x²)`, `0`; `π(a²+x²)^{−1/2}`; `1.06348`; `B(1/2,1/4) = 5.24412` | true | C05 |
| 7.2 inversion and derivative form | kernel integral; `f = 1_{[0,1)}` at `1/2`; `f = max(0,1−r²)²`; `f = (1+r²)^{−1/2}` | `∫_r^s x dx/√((x²−r²)(s²−x²)) = π/2`; indicator gives `1`; `A f = (16/15)(1−x²)^{5/2}`; truncation `2 asinh(100/1.118) = 10.37` | true | none |

- Source locators checked against the text: 0 of about 63; none of the six cited books is readable (see below).
- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): 16. `TauCeti.fractionalIntegral`, `fractionalIntegral_rpow` (`TauCeti/Analysis/MellinTransform/FractionalIntegral.lean`); `weylFractionalIntegral`, its semigroup law, `eqOn_of_eqOn_weylFractionalIntegral`, `exists_weylFractionalIntegral_eqOn` (`TauCeti/Analysis/Calculus/WeylFractionalIntegral.lean`); `mellinConv`, `hasMellin_mellinConv`; `MellinConvergent.ae_eq_of_mellin_eq_on_verticalLine`; `integral_cpow_mul_add_cpow`; `eLpNorm_convolution_le`; `integral_eq_sub_of_ae_hasDerivAt` (finite-dimensional values); `TauCeti.abelTransform` (hyperbolic, a different operator); Mathlib `mellin_cpow_smul`, `mellin_comp_inv`, `Complex.Gamma_mul_Gamma_eq_betaIntegral`, `IntervalIntegrable.ae_hasDerivAt_integral`. No complex-order Riemann–Liouville, Erdélyi–Kober or Euclidean Abel operator exists at either pin.
- Cross-roadmap citations resolved: 16 (table below), 9 at open heads and 7 on main.
- Closed-form Checks recomputed numerically: 18, all agreeing to the digits printed.
- Automatic checks: all passed; the dependency check reports `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: a copy of `Suggested.lean` with each `sorry` replaced by `first | rfl | (simp [the definitions]; done) | sorry` elaborated with all 30 theorems still open (29 fell through to `sorry`; on the composition law of 6.1 `rfl` ran out of heartbeats instead of failing); so no declaration closes in one tactic. The elaborated types were compared with the README statements: the nine definitions do not carry `[CompleteSpace E]` and do not need it; every theorem about `E` carries it.
- Downstream use: Abel's equation in `L¹` (Summary, 3.1), 5 clauses: `I^α_{a+}` → 1.1; integrable data and a.e. equality → Conventions; absolutely continuous representative with `g(a) = 0` → Mathlib `AbsolutelyContinuousOnInterval`; explicit solution → `abelSolution` (3.1); uniqueness `f = D^α φ` → 2.1. A statement of uniqueness and of the classical form at `α = 1/2` against the file's definitions elaborated with no extra instance or hypothesis.
- Downstream use: inversion of the Abel transform (7.2), 4 clauses: `A` → 7.1; `r f(r)` integrable → hypothesis; outer integral → Bochner integral on `Ioi r`; derivative a.e. → Mathlib `HasDerivAt`. Radon transform of radial functions (the named consumer), 3 clauses: `I^α_{−,2}` → 6.1; convergence → 7.1 and 4.1; inverse for `n ≥ 3` → no provider here (second question above; the consumer does not exist yet).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | FractionalCalculusAndMittagLeffler §1.1 | yes, open head | yes: `L¹` bound `T^μ/Γ(μ+1)` on `(0, T]` | Check only |
| 1.1 | FractionalCalculusAndMittagLeffler §§1.1–1.3 | yes | yes: theorems on `TauCeti.fractionalIntegral` | reached through the bridge |
| 1.2 | FractionalCalculusAndMittagLeffler §1.1 | yes | yes: semigroup a.e., and at every point when `μ + ν ≥ 1` | Check only |
| 1.2 | FractionalCalculusAndMittagLeffler §1.2 | yes | yes: consumes `TauCeti.fractionalIntegral_rpow` | Check only |
| 2.1 | FractionalCalculusAndMittagLeffler §2.1 | yes | yes: `D^m I^{m−α}`, `m = ⌊α⌋₊ + 1` | prose comparison |
| 3.1 | FractionalCalculusAndMittagLeffler §2.2 | yes | yes: correction term, real `0 < α < 1`, real-valued `f` | Check only |
| 5.1 | MellinTransformOnWeightedSpaces §1.1 | yes, open head | yes: `X_c`, `MellinConvergent` | |
| 5.1 | MellinTransformOnWeightedSpaces §2.1 | yes | yes: integral rule for `Re s < 0` | Check only |
| 5.1 | MellinTransformOnWeightedSpaces §4.3 | yes | membership and multiplier yes; the norm bound only in its route | C02 |
| 6.1 | RieszDistributionsAndFractionalIntegralsOnMatrixCones §2.2 | yes, open head | yes: Riemann–Liouville integral of the cone | Check only |
| 6.1 | RieszDistributionsAndFractionalIntegralsOnMatrixCones §2.3 | yes | yes: `K⁺_(u,a)` and its power rule; at `m = 1`, `h = 1` | Check only |
| Scope | AsymptoticExpansions §9.3 | yes, main | yes: expansions of `I^μ f` | boundary |
| Scope | HardyHilbertAndCarlemanInequalities §2.2 | yes, main | yes: `x^{−r} f_r` with constant `Γ(1−1/p)/Γ(r+1−1/p)` | boundary |
| Scope | SecondKindIntegralEquations §6.2 | yes, main | yes: weakly singular Volterra, second kind | boundary |
| Scope | SpecialFunctionsRankOneSymmetricSpaces §§1.3, 4.2 | yes, main | yes: §1.3 writes the `β = −1/2` transform as a Weyl integral of order `α + 1/2` | boundary |
| Scope | RieszPotentialTheory §§1.1–1.2 | yes, main | yes: potentials, Fourier transform and composition | boundary |

Overlap check: read FractionalCalculusAndMittagLeffler, MellinTransformOnWeightedSpaces, RieszDistributionsAndFractionalIntegralsOnMatrixCones (scope sections), and searched MellinBarnesIntegralsMeijerGAndFoxH and TemperedDistributionsHomogeneousAndPrincipalValue for the operators; the real-order base-`0` integral and derivative are owned by Tau Ceti and FractionalCalculusAndMittagLeffler and appear here only through the bridges and Checks; the complex-order, arbitrary-base operators, the Erdélyi–Kober operators and the Euclidean Abel transform have no other owner; the cone operators are owned by RieszDistributionsAndFractionalIntegralsOnMatrixCones. Ownership was checked against the open roadmaps by search of their heads.

Source independence: 0 passages compared with 0 sources, since none of the six cited books could be read; largest share Rubin, 34 of 63 source mentions in Layers 1–7; contents not compared (its table of contents could not be read). By the README's own locators Layers 1–3 all draw on Rubin §2.1, Layer 4 on §2.2, Layer 6 on §2.6, Layer 7 on §4.3 with Deans and Bracewell, Layer 5 on Sneddon and Debnath–Bhatta, and Rubin §§2.3–2.5 are outside the roadmap, so the layers are not one-to-one with its sections; the order 1 → 2 → 3 and 4 → 5 → 6 → 7 is the one the `*Needs:*` lines give.

Research link: per the README, Rubin's monograph on Radon transforms uses these operators to reduce the Radon transform of radial functions to `I^{(n−1)/2}_{−,2}` and invert it (Lemma 4.17, Theorem 4.20), and Deans and Bracewell use the Abel transform inversion in tomography; rests on the README only, no source was readable.

## Not verifiable

- Rubin, *Introduction to Radon Transforms* (all locators of 1.1–4.2, 6.1–6.2, 7.1–7.2): no legal copy found by the sources service (title search; Cambridge University Press).
- Debnath–Bhatta, *Integral Transforms and Their Applications* (1.1, 1.2, 2.1, 3.1, 4.1, 4.2, 5.1): the DOI leads to a publisher page in no licence class.
- Sneddon, *The Use of Integral Transforms* (1.1, 3.1, 4.1, 5.1, 6.1): no legal copy found.
- Yakubovich–Luchko (6.1, 6.2): Springer DOI, paywalled; cited by locator only.
- Bracewell (7.1, 7.2): the resolved DOI answered HTTP 403.
- Deans in Poularikas (7.1, 7.2): the publisher host did not resolve.
- The two prior formalizations named in the README (lean-SFIT, lean-DLMF) were not opened; what the README says they prove was not checked.

## Source issues

- none

## For the human reviewers

- Not tested: Rubin has the largest share of the locators (34 of 63 source mentions in Layers 1–7); neither its text nor its table of contents could be read, so wording and arrangement were not compared with it or with any other source.
- Licence: the README (*References*) dates Rubin's second edition 2027 and gives volume 191; the edition and its page numbers could not be confirmed from any readable record.
- Licence: the README (*Prior formalization*) says lean-SFIT at `33d8c89` already proves most of these statements; whether `Suggested.lean` is adapted from it, and under which licence, was not checked.
- Scope: Layers 1–3 contain FractionalCalculusAndMittagLeffler §§1.1, 2.1, 2.2 (an open roadmap of the same author) as the case of real order and base point `0`; two derivative definitions would coexist, linked by a prose target of 2.1.

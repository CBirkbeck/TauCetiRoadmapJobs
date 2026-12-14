# Review of MehlerFockAndOtherIndexTransforms (pull request #6148 at 8776424)

**Verdict:** needs changes

**Summary.** Changes are needed for one sentence: the Summary says Mehler's cosine integral is proved at every complex order, while 1.1 proves it, and it only holds, for orders `−μ` with `Re μ > −1/2`. Every stated identity, pair, inversion formula and Check value that I recomputed agrees with the text, the Lean file elaborates with 18 `sorry` warnings, and all supplier citations resolve. There are four small corrections and one format note, none blocking. The four books (Lebedev, Sneddon, Yakubovich, Yakubovich–Luchko) could not be read, so their locators are unverified and a human should note that; only the DLMF locators were checked against the text.

## R01 (P2) — The Summary claims Mehler's cosine integral at every complex order, but it holds only for orders `−μ` with `Re μ > −1/2`

A reader of the Summary takes away a theorem the roadmap does not prove and that is false. The opening paragraph (line 6) says "it proves Mehler's cosine integral at every complex degree and order". The statement in 1.1 (line 82) and its Lean form require `Re μ > −1/2` for `P^{−μ}_ν`, and the restriction is not removable: at `μ = −1/2` the factor `(cosh a − cosh t)^{μ−1/2}` is `(cosh a − cosh t)⁻¹`, not integrable at `t = a`, and `Γ(μ + 1/2)⁻¹ = 0`, while the left side is `P^{1/2}_ν(cosh a) = (2/(π sinh a))^{1/2} cosh((ν + 1/2)a) ≠ 0` (DLMF 14.5.15, quoted in SpecialFunctionsLegendre §1.1). The Scope section already says it correctly ("Mehler's integral at complex order").

The smallest change: in the Summary write "at every complex degree and every complex order `−μ` with `Re μ > −1/2`".

## C01 — SpecialFunctionsHypergeometric §4.1 is cited for Euler's transformation, which it does not state

An implementer who opens §4.1 for the step of the Jacobi form finds the elementary closed forms DLMF 15.4.1–15.4.19 and no transformation. Euler's transformation `F(a, b; c; z) = (1 − z)^{c−a−b} F(c − a, c − b; c; z)` is DLMF 15.8.1, in §5.1 of that roadmap (`regularizedGaussHypergeometric_euler`). The route of 1.1 says "its §4.1 or 5.1" (line 106); the `*Needs:*` lines of 1.1 (line 134) and 4.1 (line 506) list §4.1 and not §5.1; the supplier contract (line 791) lists "§§4.1, 5.1".

Replace §4.1 by §5.1 in those four places (and in the description's supplier list).

## C02 — The Weber–Macdonald integral of 5.1 is DLMF 10.43.26 at order `iτ`, which SpecialFunctionsBessel on main assigns to a roadmap that does not exist; the README mentions neither

A reader cannot tell who owns the general formula. DLMF 10.43.26 is `∫₀^∞ t^{−λ} K_μ(at) J_ν(bt) dt` with the same two Gamma factors and the same `𝐅(…; ν + 1; −b²/a²)`, under `Re(ν + 1 − λ) > |Re μ|`; 5.1's first bullet is its case `a = 1`, order `iτ`, `λ = 1 − α` (I checked the constants: `2^{α−2} x^μ Γ(A) Γ(B)`, and numerically at `(1.4, 0.6, 0.9, 1.1)`). SpecialFunctionsBessel (its *Beyond* list and its "Not owned" list) leaves 10.43.26 to "SpecialFunctionsHypergeometricPartII", which is neither on main nor an open pull request.

Cite DLMF 10.43.26 beside Yakubovich (1.101) in 5.1, and add a line under "Not owned here" saying that SpecialFunctionsBessel leaves 10.43.26 out and that this roadmap owns the case stated. The statement would also cost nothing more at complex order `ν` of `K_ν` with `Re(α + μ) > |Re ν|`: Tau Ceti's `Complex.positiveAxisBesselK` has complex order, its cosh form has `cosh(νu)`, and DLMF 5.12.7 applies with `b = ν/2`; the case `ν = iτ` would then be a corollary.

## C03 — The description repeats the sentence of R01

The first paragraph of the description says "It proves Mehler's cosine integral at every complex degree and order". The head proves it for orders `−μ` with `Re μ > −1/2` (1.1). The right text is the one given in R01.

## C04 — The `*Needs:*` line of 5.1 omits two things its bullets use

The conical form (second bullet) rewrites `𝐅` by the definition of `P^{−μ}_ν`, which is SpecialFunctionsLegendre §1.1, and the composition of order `μ` (fifth bullet) is about `𝓜_{−μ}`, defined in 4.1; the line (line 618) lists neither. Add "4.1; SpecialFunctionsLegendre §1.1".

## N01 — A parameter name in the route of 2.2

The route of 2.2 applies "DLMF 5.12.7 at `c = 1/2`" (line 268); in DLMF and in SpecialFunctionsGamma §2.1 that parameter is `a`. The route of 5.1 uses `c` for it as well.

## Questions for the author

- The Conventions cite Sneddon (7-6-1), p. 390, for the transform of order `0` in the variable `x = cosh α` with the measure `sinh α dα`, while 4.1 says that (7-6-1) "has `P^m` with `m ∈ ℕ`". Is (7-6-1) the transform of integer order `m`, with the order-`0` case read off it? I could not read Sneddon.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 Mehler's integral of order `μ` | `(ν, μ, a) = (1.4, 0.6, 0.8)`; `(0.3+0.7i, 0.2−0.1i, 1.1)`; `a → 0`; `μ = −1/2` | quadrature `0.8575219538458` vs `𝐅` series `0.8575219538460`; complex case `0.88168375+0.28625181i` both; `a → 0`: both `(a/2)^μ/Γ(μ+1)`; `μ = −1/2`: `0·∞` vs nonzero | holds for `Re μ > −1/2`, fails at the boundary | R01 |
| 1.1 sine integral | `(τ, a) = (0.3, 0.4)`; derivation from DLMF 14.20.6 at `μ = 0` | quadrature `0.98653547548` vs series `0.98653547547`; `tan(π(−1/2+iτ)) = i coth(πτ)` | holds | none |
| 1.1 bound, `P_{−1/2} ≤ 1` | `x = 3`, `τ = 1` | `0.31549987815 ≤ 0.83462684167 ≤ 1`; `(2/(π cosh(a/2))) K(tanh(a/2)) ≤ 1` | holds | none |
| 1.1 Jacobi form | `(α, λ, t) = (1.3, 0.7, 0.9)`; `t → 0`; route via 15.8.18 and 15.8.1 | right side `0.72542716598`; both sides `→ 1`; algebra gives `2^α Γ(α+1) (sinh t)^{−α}` | holds | C01 (citation) |
| 1.2 Abel pair | `(τ, t) = (0.8, 1.1)` | nested quadrature `1.36248671949` vs `√2 sin(0.88)/0.8 = 1.36248671948` | holds | none |
| 1.2 cosine inversion | `a = 1.2`, `t = 0, 0.5`; normalisation against cosine inversion with `τ = 2πξ` | formula `0.78535645447`, `0.85558909204`; `(π/2) h(t) = (2(cosh a − cosh t))^{−1/2}` | holds | none |
| 2.1 factorization, measure | `f = e^{−x}`, `τ = 0.5` | `∫ P f sinh α dα = 0.30642199387`; without `sinh`: `0.38707709996`; `(2/π)^{1/2} K_{0.5i}(1) = 0.30642199387` | holds | none |
| 2.2 exponential pair | `(a, τ) = (1, 0.5)`, `(1.3, 0.8)` | `0.30642199387`, `0.16070362012` | holds | none |
| 2.2 Stieltjes pair | `(τ, t) = (0.7, 0.4)`, `(0.7, −0.6)`, `(1.2, 2.5)` | left `0.88186921029` vs right `0.88186921031`; right `1.73208322352`; left `0.038576425479` vs right `0.038576425485` | holds on `t > −1` | none |
| 2.2 expansion of `(x + cos β)^{−1/2}` | `(x, β) = (1.6, 1.1)`; `β = 0` by hand | `0.69781850540` vs `0.69781850540`; `β = 0` gives `(x + 1)^{−1/2}` exactly | holds | none |
| 3.1 Mehler–Fock theorem | `f = e^{−x}` at `x = 1.7`; weight without `tanh`; two-term expansion at `u = 1`, `τ = 20…160` | `0.182683524053` vs `e^{−1.7} = 0.182683524053`; `0.19431351886`; `τ^{5/2} R₁ = −0.04101, −0.00355, 0.03410, 0.02286` | holds on the instance; expansion as stated | none |
| 3.2 inversion under integrability | `f = e^{−x}`; `f = 1_{(1,2)}` | same value `0.182683524053`; `𝓜f = 3P′(2)/(−1/4 − τ²) ~ τ^{−3/2}`, so `τ𝓜f ∉ L¹` | holds; hypothesis genuinely restricts | none |
| 3.3 agreement, Parseval, `cosh³` integral | `(e^{−x}, e^{−2x})`; `(s, t) = (0.2, −0.5)` | `0.016595689456` vs `e^{−3}/3 = 0.016595689456`; `0.126719326729` vs `0.126719326729` | holds | none |
| 4.1 Jacobi reading, factorization, pair | `(μ, p, τ) = (0.3, 1.2, 0.8)`, `(−0.6, 0.9, 1.5)`; substitution constants | `0.19961084098`, `0.16740090608`; `f = 2^{3μ−1} Γ(1−μ)⁻¹ sinh^μ g` recomputed | holds | C01 (citation) |
| 4.2 inversion of order `μ`, weight | `(0.3, 1.2, 1.7)`; `w_μ` at four points; `w_μ` from the `c`-function at `(0.3, 0.8)` | integral `0.11816` vs `0.11819` (my quadrature, 3 digits); `0.93929862325`, `3.23883937239`, `1.29926299285`, `0.45677947976`; `0.93929862325` | holds | none |
| 5.1 Weber–Macdonald, conical form, composition | `(1.4, 0.6, 0.9, 1.1)`; `(μ, x, τ) = (0.3, 0.8, 1.1)`; `g = e^{−x}`, `τ = 2` | right `0.26468272877`; left `0.3647867` vs right `0.3647857424`; printed (3.92) form `0.27507`; `(2/π)^{1/2} K_i(1) = 0.23093` | holds; DLMF 10.43.26 | C02, C04 |
| 6.1 Olevskii bridge | `(a, τ) = (1.3, 0.4)`; `a = 1/2`; measure and constant by hand | ratio `36.7583473599` vs `2^{5.2} = 36.7583473599`; `2τ tanh(πτ)`; `∫|u|²Δ = 2^{1−4a} ∫ y^{1−2a}|f|²` | holds | none |
| `mehlerFockWeight`, `generalizedMehlerFockWeight` | `μ = 0`, `μ = −1/2` | `τ tanh(πτ)`; `w_{−1/2}(1.3) = 1.6900000000` | as intended | none |
| one-tactic probe of the 18 theorems | `first | rfl | simp | infer_instance` on a copy | 18 of 18 fail to close | no padding | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SpecialFunctionsLegendre §§1.1–1.2 | main | yes | definition; conjugation, degree symmetry |
| 1.1 | SpecialFunctionsLegendre §8.3 | main | yes | 14.12.6 at `μ = 0` written out |
| 1.1 | SpecialFunctionsLegendre §11.2 | main | yes | 14.20.6 for `x > 1`, `τ ≠ 0` |
| 1.1 | SpecialFunctionsRankOneSymmetricSpaces §§0.1, 1.3 | main | yes | kernel at `β = −1/2`, `α > −1/2` |
| 1.1 | SpecialFunctionsHypergeometric §§1.4, 7.1 | main | yes | holomorphy; 15.8.18 |
| 1.1 | SpecialFunctionsHypergeometric §4.1 | main | no | Euler's transformation is §5.1 (C01) |
| 1.2 | FourierCosineSineAndHankelTransforms §§1.1–1.2 | open pull request | yes | cosine inversion at `x > 0` |
| 1.2 | FourierTransformPositivityInversionAndClassicalPairs §1.3 | open pull request | yes | local bounded variation |
| 2.1 | FractionalIntegralsAndAbelIntegralEquations §4.1 | open pull request | yes | definition, copied verbatim |
| 2.1 | SpecialFunctionsLegendre §4.5 | main | yes | 14.8.1–14.8.16 |
| 2.2 | KontorovichLebedevTransform §1.1 | open pull request | yes | cosine form of `K_{iτ}` |
| 2.2 | FractionalIntegralsAndAbelIntegralEquations §4.2 | open pull request | yes | power pair `0 < Re α < Re μ`; exponential pair |
| 2.2 | SpecialFunctionsLegendre §8.3 | main | yes | 14.12.4 with both hypotheses |
| 2.2 | SpecialFunctionsHypergeometric §1.4 | main | yes | |
| 2.2 | SpecialFunctionsGamma §2.1 | main | yes | 5.12.7, `Re a > \|Re b\|` |
| 3.1 | SpecialFunctionsSU11MatrixElements §5.2 | main | yes | inversion for smooth compact support |
| 3.1 | AnalyticNumberTheoryPartIII §7.3 | main | yes | Laplace form at `c = 0` |
| 3.1 | SpecialFunctionsBessel §§6.1–6.2 | main | yes | 10.17.3, 10.7.8 |
| 3.1 | FourierTransformPositivityInversionAndClassicalPairs §1.3 | open pull request | yes | |
| 3.2 | SpecialFunctionsSU11MatrixElements §5.2 | main | yes | |
| 3.2 | FractionalIntegralsAndAbelIntegralEquations §4.1 | open pull request | yes | bridge to `TauCeti.weylFractionalIntegral` |
| 3.3 | SpecialFunctionsSU11MatrixElements §5.2 | main | yes | unitary; fourth bullet, variable `x` |
| 4.1 | SpecialFunctionsHypergeometric §7.1 | main | yes | |
| 4.1 | SpecialFunctionsHypergeometric §4.1 | main | no | as above (C01) |
| 4.1 | SpecialFunctionsRankOneSymmetricSpaces §§0.1, 1.2 | main | yes | `α > −1`, `\|β\| ≤ α + 1` |
| 4.1 | FractionalIntegralsAndAbelIntegralEquations §§4.1–4.2 | open pull request | yes | |
| 4.1 | KontorovichLebedevTransform §1.1 | open pull request | yes | |
| 4.2 | SpecialFunctionsRankOneSymmetricSpaces §§0.3, 1.2 | main | yes | growth of `\|c\|⁻²`; inversion |
| 5.1 | KontorovichLebedevTransform §§1.1–1.2, 2.1 | open pull request | yes | cosine form; `\|K_{iτ}\| ≤ K_0`; definition |
| 5.1 | FourierCosineSineAndHankelTransforms §2.1 | open pull request | yes | definition, copied verbatim |
| 5.1 | SpecialFunctionsBessel §11.2 | main | yes | 10.22.49 on `Re(μ + ν) > 0` |
| 5.1 | SpecialFunctionsGamma §2.1 | main | yes | |
| 5.1 | SpecialFunctionsHypergeometric §1.4 | main | yes | |
| 6.1 | SpecialFunctionsRankOneSymmetricSpaces §§0.1, 1.2 | main | yes | |

- Source locators checked against the text: 7, all DLMF (14.20.6, 14.20.11–14.20.14, 14.12.4, 10.43.26); 14.12.6, 5.12.7 and 10.22.49 through the supplier sections that restate them.
- Library declarations opened at the pins: `Complex.positiveAxisBesselK`, `Complex.positiveAxisBesselK_eq_integral_cosh`, `Complex.positiveAxisBesselK_of_nonpos`, `Complex.norm_positiveAxisBesselK_le` (`TauCeti/Analysis/SpecialFunctions/Bessel/PositiveAxisK.lean`); `TauCeti.weylFractionalIntegral`, `TauCeti.weylFractionalIntegral_eq_zero_of_le`, `TauCeti.continuousOn_weylFractionalIntegral` (`TauCeti/Analysis/Calculus/WeylFractionalIntegral.lean`); `Complex.besselJ` (`Mathlib/Analysis/SpecialFunctions/Bessel.lean`); `IsOpen.ae_eq_zero_of_integral_contDiff_smul_eq_zero` (`Mathlib/Analysis/Distribution/AEEqOfIntegralContDiff.lean`, test functions `ContDiff ℝ ∞`). The pinned Tau Ceti has no Legendre function, conical function or Mehler–Fock transform.
- Cross-roadmap citations resolved: 34 rows above, 33 state what is used; the eight copied definitions agree verbatim with their owners' Lean files.
- Dependency check: `depcheck: 24 roadmaps, 101 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at Lean 4.37.0-rc1, Mathlib `9a422c5`, Tau Ceti `f98bd9c`: 18 `sorry` warnings, no error, no other warning. The 32 elaborated signatures were compared with the README statements: no binder lost, generality equal.
- The pull request changes nothing outside the folder (3 files, 1271 insertions).
- Downstream use: the Mehler–Fock theorem (3.1), 8 clauses: bounded variation → Mathlib `BoundedVariationOn`; piecewise continuity → finiteness of the discontinuity set; two weighted integrability conditions → Mathlib `IntegrableOn`; kernel → `conicalP` (Conventions, SpecialFunctionsLegendre §1.1); transform → `mehlerFock` (2.1); weight → explicit; one-sided limits → hypotheses; limit → `Tendsto`. In the Lean file; elaborates.
- Downstream use: the `L²` agreement (3.3), 5 clauses: the two `L²` spaces → Mathlib `Lp` and `mehlerFockWeight` (3.3); existence of `T` → SpecialFunctionsSU11MatrixElements §5.2; agreement on continuous compactly supported functions → hypothesis; the class `L¹(P_{−1/2} dx)` → 2.1; truncated inverse → `eLpNorm`. In the Lean file; elaborates.
- Downstream use: the composition (5.1), 4 clauses: `g` integrable → Mathlib; `𝓚` → KontorovichLebedevTransform §2.1; `H₀` → FourierCosineSineAndHankelTransforms §2.1 (SpecialFunctionsMotionGroupsBessel §5.2); constant `8π⁻¹ cosh(πτ/2)` → recomputed. In the Lean file; elaborates.

Overlap check: read SpecialFunctionsSU11MatrixElements, SpecialFunctionsRankOneSymmetricSpaces, SpecialFunctionsLegendre (main), KontorovichLebedevTransform, FourierCosineSineAndHankelTransforms, FractionalIntegralsAndAbelIntegralEquations (open); the transform on compactly supported functions and its unitary: SpecialFunctionsSU11MatrixElements; the Jacobi transform: SpecialFunctionsRankOneSymmetricSpaces; conical functions: SpecialFunctionsLegendre; `K_{iτ}` and `𝓚`: KontorovichLebedevTransform; the Hankel transform: SpecialFunctionsMotionGroupsBessel; the Weyl integral: FractionalIntegralsAndAbelIntegralEquations; DLMF 10.43.26: no owner on main (C02).

Source independence: 7 passages compared with 1 source (DLMF), none shared; largest share DLMF, 32 of about 70 locators; contents compared with DLMF §14.20(i)–(x): independent (only (vi) corresponds, to Layer 4). Sneddon (19 locators), Yakubovich (10), Lebedev (6) and Yakubovich–Luchko (3) could not be read: wording and contents not compared with them.

Research link: Layer 3 is Lebedev's inversion theorem (Lebedev 1965, (8.9.2)); Layers 4–6 state the generalized Mehler–Fock transformation of DLMF §14.20(vi) and the compositions and inversion of Yakubovich (1996, Ch. 3) and Yakubovich–Luchko (1994, Ch. 7), read as Jacobi transforms; rests on the README's Summary and References and on DLMF §14.20.

## Not verifiable

- Lebedev (8.9.2), footnote 23 and (8.9.3), p. 221, and the remark that the theorem is stated there without proof: no legal copy found by the sources service.
- Sneddon (7-4-1), (7-4-3)–(7-4-5), (7-6-1)–(7-6-3), (7-6-5), (7-6-8)–(7-6-9), (7-6-16)–(7-6-17), (7-6-20)–(7-6-22), (7-6-27)–(7-6-28), (7-7-1), Theorem 3, pp. 381–394, and the reported misprint in (7-6-8): no legal copy found.
- Yakubovich (1.101), (3.1)–(3.2), (3.87), (3.92)–(3.93), Theorems 3.4, 3.6–3.8, pp. 15–96, and the reported misprint in (3.92): the publisher's page refuses access; no open copy.
- Yakubovich–Luchko, Corollary 7.4, (7.139)–(7.141), p. 136: paywalled.
- The Checks of 3.1 for `f = 1_{(1,2)}` (truncated inverse at `T = 20, 40`) and the Hilb-type remainder grid were not recomputed; the algebra of `B(u)` and the consistency of the two expansions were checked by hand.
- The comparison of `Suggested.lean` with lean-SFIT and lean-DLMF was not made.

Automatic checks set aside as false positives: a section comment of the Lean file was reported as having no declaration under it; it is followed by six `#check` lines that pin the library declarations the README names, which is what that section is for.

## Source issues

- none

## For the human reviewers

- **Not tested.** Lebedev, Sneddon, Yakubovich and Yakubovich–Luchko (38 of about 70 locators, `README.md` References) could not be read legally; wording and arrangement were compared with DLMF only.
- **Licence.** `README.md`, "Prior formalization", says the targets are stated in lean-SFIT (Apache 2.0, the author's repository) and partly proved there and in lean-DLMF; `Suggested.lean` was not compared with those files.

# Review of NewtonianPotentialAndKelvinTransform (pull request #3343 at 50f446b)

**Verdict:** needs changes

**Summary.** Needs changes, for one sentence: the first Check of 2.1 justifies a true claim with a false reason (the ball averages of `‖x‖^(2 − n)` about `0` are finite, not infinite). All eleven stated theorems survived the degenerate-case and normalisation computations, the Axler–Bourdon–Ramey locators are all correct, and `Suggested.lean` elaborates with `sorry` as the only warning and no theorem closing in one tactic. There are four small corrections and two format notes, none blocking. Kellogg's text could not be read legally, so the locators of Layers 4–5 are unverified; that and the textbook character of the subject are left to the human reviewers.

## R01 (P2) — The first Check of 2.1 says the ball averages of `‖x‖^(2 − n)` about `0` are infinite; they are finite

In the Checks of 2.1 (README line 151–153) the claim that `u = ‖x‖^(2 − n)` has no harmonic extension across `0` is true, but the reason given in parentheses, "its ball averages about `0` are infinite", is false, and a reader who tries to use it as the argument is stuck. The function is locally integrable: in polar coordinates `∫_{ball 0 r} ‖x‖^(2 − n) dx = nωₙ ∫₀ʳ s^(2 − n) s^(n − 1) ds = nωₙ r²/2`, so the average over `ball 0 r` is `(n/2) r^(2 − n)` (for `n = 3`, `r = 1`: `3/2`). The Check of the PDE roadmap's 3.1 that the sentence points to says something else, namely that the mean-value property fails on balls containing `0`.

Smallest change: replace the parenthesis by a true reason, for example "(it is unbounded near `0`, while a harmonic extension would be continuous there)", or "(its average over `ball 0 r` is `(n/2) r^(2 − n)`, which depends on `r`, so no value at `0` satisfies the mean-value property)".

## C01 — The Conventions say no statement uses `Gₙ(0) = 0`, but 4.1 at `x = 0`, `R = 0` does

The first bullet of the Conventions (line 45) ends "no statement uses that value". Statement 4.1 is asserted for every `x` and every `R ≥ 0`; at `x = 0`, `R = 0` its left side is `σ(S)·Gₙ(0)` and its right side `0^(2 − n)/(n − 2)`, and the equality holds only because both real powers are `0`; the route of 4.1 says so itself ("for `x = 0` both sides are `0`"). The sentence would be right as "no statement depends on it except 4.1 at `x = 0`, `R = 0`, where both sides are `0`".

## C02 — The `C¹` hypothesis of 4.3 is there only to quote a pinned lemma

In 4.3 the density is `C¹` with compact support, while 4.2 and 5.1 take integrable densities. The route uses `ρ` in two ways only: `u = Gₙ ⋆ ρ` is `C¹`, and `ρ` is integrable with compact support. The first holds for every bounded measurable `ρ` with compact support, because `∇Gₙ` is locally integrable (`|∇Gₙ| = c‖x‖^(1 − n)`) and one differentiates under the integral; the pinned `TauCeti.contDiff_newtonianKernel_convolution` is merely the quickest way to get it and needs `ρ` of class `C¹`. Since the README itself notes that the classical statement covers bounded densities, the target would be the stronger and more natural one for continuous (or bounded measurable) compactly supported `ρ`, with the differentiability of the potential as a step of the route; or keep `C¹` and say in one clause that it is the hypothesis of the pinned lemma and not of the theorem.

## C03 — The route of 5.1 proves `|Pₗ| ≤ 1` inline although the scope section assigns it to SpecialFunctionsLegendre 2.2

The scope section says SpecialFunctionsLegendre owns the bound `|Pₙ| ≤ 1` (2.2), and that roadmap's README does state it in 2.2 (line 391, "The bound"). The route of 5.1 (lines 439–443) nevertheless carries its own proof, on the ground that 2.2 has no Lean statement, and the `*Needs:*` line of 5.1 and the supplier contracts list only 2.1 and 2.3. An implementer cannot tell whether to consume 2.2 or to prove the bound a second time. A README item is citable as it stands: adding "SpecialFunctionsLegendre 2.2 (the bound)" to the `*Needs:*` line and to the contracts settles it, and the short argument can stay as an alternative route.

## C04 — "The remark after the proof of 3.9" is the last step of that proof

In the route of 2.2 (line 185) the passage from the dilated ball back to the given domain is attributed to "the remark after the proof of 3.9". In Axler–Bourdon–Ramey there is no such remark: the dilation argument is the final paragraph of the proof of Theorem 3.9 itself (p. 54). "the last step of the proof of 3.9 (p. 54)" would point the reader to the right place.

## N01 — The example closing Layer 2 does not name `Ω`

`v = ‖x − a′‖^(2 − n)` is harmonic on `Ω` only when `a′ ∉ Ω`; "with `Ω` a ball about `a` not containing `a′`" would say so.

## N02 — Three Mathlib names are written without their namespace

`Measure.toSphere_real_apply_univ` and `Measure.measurePreserving_homeomorphUnitSphereProd` (Conventions, 2.2, 4.1, 4.2) are `MeasureTheory.Measure.…`, as the supplier contracts write `MeasureTheory.Measure.toSphere`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `Δ K[u](x) = K[‖·‖⁴Δu](x)` | `n = 1`: `u = y`, `u = y²`; `n = 2`; route re-derived for general `n` | `n=1,u=y²`: `K[u] = 1/‖x‖`, `Δ = 2‖x‖⁻³`; right `‖x‖⁻³·2`. Cross term `2(n−2)‖x‖^(−n−2)Du·x` cancels `p·(−2(n−2)‖x‖⁻⁴Du·x)` | holds | none |
| 1.1 Check, Poisson kernel | general `n`, `‖ζ‖ = 1` | `‖x* − ζ‖ = ‖x − ζ‖/‖x‖`; `−‖x‖^(2−n)(1−‖x‖⁻²)‖x‖ⁿ/‖x−ζ‖ⁿ = (1−‖x‖²)/‖x−ζ‖ⁿ` | holds; ABR (4.3), p. 61 | none |
| 1.1 Check, `u = x₁x₂` | `u∘ι = x₁x₂‖x‖⁻⁴` | `Δ = k(k+2m+n−2)‖x‖^(k−2)u` at `k=−4, m=2`: `−4(n−2)`, zero only for `n = 2` | holds | none |
| 1.2 iff | `n = 0` (vacuous), both directions | `K[K[u]] = u` off `0` since `‖y‖^(2−n)‖y*‖^(2−n) = 1`; converse from first half at `x*` | holds | none |
| Kelvin definition | wrong model `u∘ι`; wrong exponent | Check 2 excludes `u∘ι` for `n ≥ 3`; `K[1] = ‖x‖^(2−n)` pins the exponent | determined | none |
| 2.1 removability | `u = ‖x‖^(2−n)`; `u = x₁‖x‖⁻ⁿ`; route bound | `‖x‖^(n−2)u = 1`; `|x₁|/‖x‖²` unbounded; `w ≥ (ε/2)δ^(2−n) − M − εr^(2−n) ≥ 0` on `sphere a δ` | statement holds; Check 1's reason false | R01 |
| 2.1 Check 1 reason | `n = 3`, `r = 1`; general | ball average `(n/2)r^(2−n)`; `3/2` | false sentence | R01 |
| 2.2 Bôcher | `1 + ‖x‖^(2−n)`; `−‖x‖^(2−n)`; `x₁‖x‖⁻ⁿ` on `(t,0,…)`, `t→0⁻`; non-open `Ω` | `v=1,b=1`; `b=−1`; `−|t|^(1−n) − b|t|^(2−n)` unbounded; `v := u − b‖x−a‖^(2−n)` off `a` is harmonic at each point of `Ω∖{a}` | holds | C04 (route pointer) |
| 2.2 route, mean lemma | radial test `ψ(‖x‖)` | `Δψ = r^(1−n)(r^(n−1)ψ′)′`, so `∫f(r)(r^(n−1)ψ′)′dr = 0`, `f = α′ + β′r^(2−n)` | holds | none |
| 2.2 route, sign of `b` | `w = b′(‖x‖^(2−n) − 1)`, `b′ > 0` | `u = P[u] + (b′−1)(‖x‖^(2−n) − 1)`; `b = b′ − 1 ≥ 0` forced by `u > 0` near `0` | holds | none |
| 2.3 positive harmonic on `E∖{0}` | `2 + 3/‖x‖`; `1 − ‖x‖^(2−n)` | `α=2, β=3`; negative inside the unit ball, `β = −1` | holds | none |
| 3.1 limit at infinity | `R < 0`; `1 + ‖x‖^(2−n)`; `x₁`; `‖x−a‖^(2−n)` | entire and one-sided bounded ⇒ constant; `c=1, C=1`; no limit; `c = 0`. Route: `w(x) = ‖x‖^(2−n)h(x*) + b`, `c = m − 1 + b` | holds | none |
| 3.2 exterior Dirichlet | `f = 1`; drop decay; `n = 2` | `K[1] = ‖x‖^(2−n)`; `1 − ‖x‖^(2−n)` and `0` both solve; hypothesis `3 ≤ n` in scope | holds | none |
| 4.1 shell theorem | `(n,‖x‖,R)`: `(4,2,1)`, `(5,½,1)`, `(n,0,0)`, `(n,≠0,0)`, `R=−1,x=0`, `‖x‖=R` | `2⁻²/2 = 1/8`; `1/3`; `σ(S)Gₙ(0) = 0 = 0^(2−n)/(n−2)`; `‖x‖^(2−n)/(n−2)`; `1/(n−2)` vs `0`; domination `2^(n−2)Gₙ(x−Rθ)` | holds | C01 (convention sentence) |
| 4.2 radial densities | uniform ball `n = 3, 5` at `‖x‖ = ½, 2`; `x = 0` with non-integrable integrand | `11/24`, `1/6`; `17/120`, `1/120`; inside `1/(2(n−2)) − ‖x‖²/(2n)`; at `x=0` integrands identical pointwise | holds | none |
| 4.3 Gauss's law | `ρ = (1−‖y‖²)²`, `R = ½, 1`; sign; convolution convention | mass `4π(R³/3 − 2R⁵/5 + R⁷/7)`: `407π/3360`, `32π/105`; `m′(R) = −R^(1−n)∫_{ball}ρ`; `(f⋆g)(x) = ∫f(t)g(x−t)dt` | holds | C02 |
| 5.1 multipole | `x=(0,0,2), y=(½,0,0)`; `y = 0`; `a < 0`; `l = 1`; Legendre convention `l = 1, 2` | `½(1+1/16)^(−½) = 2/√17 = 1/‖x−y‖`; `0ˡ` kills junk; both sides `0`; `⟪x,p⟫/(4π‖x‖³)`; `1−2X ↦ t`, `1−6X+6X² ↦ (3t²−1)/2` | holds | C03 |
| 5.1 route, `|Pₗ| ≤ 1` | product of two binomial series | `Pₗ(cos γ) = Σ aⱼaₖe^{i(j−k)γ}`, `aⱼ = C(2j,j)/4ʲ ≥ 0`, sum `Pₗ(1) = 1` | holds | C03 |

- Source locators checked against the text: 14 in Axler–Bourdon–Ramey (Theorem 2.3 p. 32; Exercise 2(a) p. 42; 3.9 p. 50; 3.10–3.12 pp. 51–53; 3.14 p. 54; (4.3) and the planar remark p. 61; 4.6 p. 62; 4.7 p. 63; 4.8 p. 64; 4.10 p. 65; 4.11 and its remark p. 66; 9.9 p. 197; 9.10–9.11 pp. 198–199), all correct; 0 of 6 in Kellogg.
- Library declarations opened at the pins: 15 in Tau Ceti (among them `newtonianKernel_def` Basic.lean:64, `laplacian_newtonianKernel` :247, `harmonicOnNhd_newtonianKernel_sub` :337, `newtonianKernel_three` :344, `contDiff_newtonianKernel_convolution` Potential.lean:80, `integral_fderiv_newtonianKernel_sub_sphere_normal` Flux.lean:68, the Poisson solution Ball.lean:386, `le_of_le_frontier` Subharmonic.lean:147, `integral_toSphere_eq` MeanValue/Basic.lean:276, `le_three_pow_mul_of_nonneg` Harnack/Basic.lean:92, `IsCompact.harnack_inequality` :178, `integral_laplacian_smul_eq_zero` WeakDeriv/Laplacian.lean:153, `harmonicAt_comp_homothety_right_iff` Dilation.lean:101, `contDiffAt_inversion` Inversion.lean:77) and 9 in Mathlib (`inversion_inversion` Inversion/Basic.lean:111, `hasFDerivAt_inversion` Calculus.lean:95, `toSphere_real_apply_univ` HaarToSphere.lean:93, `measurePreserving_homeomorphUnitSphereProd` :143, `shiftedLegendre` ShiftedLegendre.lean:40, `HarmonicAt`, `HarmonicOnNhd`, the two dominated-convergence lemmas); all exist with the hypotheses the README states.
- Duplication by object: no Kelvin transform, Bôcher theorem, shell theorem, exterior problem or multipole expansion in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved on main: PDE 3.1, 3.3, 3.4; SpecialFunctionsLegendre Conventions, 2.1, 2.2, 2.3, 3.2 (with `ferrersP_nat_eq_shiftedLegendre` and `hasSum_ferrersP_nat_mul_pow` in its `Suggested.lean`, hypotheses as quoted); PositiveMass §1.4, §3.2; Hyperfunctions' harmonic Runge step.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 11 `sorry` warnings, nothing else; `#check`-level signatures of the 13 declarations compared with the README statements, no binder lost, same generality.
- One-tactic probe (`simp`, `rfl`, `simp` with the two definitions unfolded, `aesop`) on a copy: 0 of 11 theorems close. Headline theorems (1.1, 1.2, 2.1–2.3, 3.1, 3.2, 4.1–4.3, 5.1) all stated; none unstatable.
- Overlap check: read HardyAndRellichInequalitiesInSeveralVariables, PDE (main and its open revision), BoundaryIntegralEquationsAndBoundaryElements, ComplexHessianEquations, SpecialFunctionsLegendre, and also PositiveMass, Hyperfunctions and SelfGravitatingSphericalEquilibria; nothing shared (BoundaryIntegralEquationsAndBoundaryElements lists exterior problems as outside its plan; SelfGravitatingSphericalEquilibria says the potential of a radial density is not treated there; PositiveMass applies Kelvin removability on asymptotically flat ends and Hyperfunctions owns the multipole expansion of distributions in `ℝ^(2n)`, both distinguished in the scope section).

Source independence: 14 passages compared with 1 source (AxlerBourdonRamey2001), none shared beyond formulas and four-word phrases; largest share AxlerBourdonRamey2001, 14 of about 20 locators; contents compared with AxlerBourdonRamey2001: independent (Layer 1 ↔ Ch. 4 §§2–3, Layer 2 ↔ Ch. 2 §3, Ch. 3 §3, Ch. 9 §3, Layer 3 ↔ Ch. 4 §§4–5, Layers 4–5 not in it; the order 1, 2, 3 is forced by the `*Needs:*` lines of 3.1 and 3.2). Kellogg1929 could not be read: its wording and contents were not compared.

Research link: Layers 1–2 are the Euclidean Kelvin-transform and removable-singularity inputs that PositiveMass §§1.4 and 3.2 apply on asymptotically flat ends (Lee–Parker, Theorem 9.2, cited there); 5.1 is the classical case of the multipole expansion in Hyperfunctions' harmonic Runge step. Rests on the README's scope section and those two READMEs; the headline theorems themselves are classical.

## Not verifiable

- Kellogg, *Foundations of Potential Theory*: Ch. I §4 (4.1, 4.2), Ch. II §7 (4.3), Ch. V §§2, 7 (5.1), Ch. IX §2 (1.1). The citation resolves only to a paywalled publisher page; the archive.org scan the README names is not among the places this review may read from. The four statements were checked by computation instead.
- The "Prior formalization" paragraph: the contents of the seven outside repositories at the named commits were not opened.
- The README's exact symbolic Checks of 1.1 (two test functions, `n = 1, …, 5`) and of the dipole to order nine were not rerun; the identities behind them were re-derived by hand.

## Source issues

- **Misprint** in AxlerBourdonRamey2001 at the proof of Theorem 3.9, p. 54: the source says that for `n = 2` the logarithm should be replaced by the power `|x|^(2−n)`; it should be the reverse, the power replaced by `log(1/|x|)`; affects nothing.

## For the human reviewers

- **Scope.** Every headline theorem is a textbook result (a 2001 graduate text and a 1929 monograph are the only sources); no research article is cited. The link to later theory is through PositiveMass and Hyperfunctions on main.
- **Licence.** `README.md` References (line 618–620) points to an archive.org scan of Kellogg (Springer 1929, Ungar and Dover reprints); the status of that copy was not settled and it was not read.
- **Not tested.** Wording and arrangement of Layers 4–5 against Kellogg; `Suggested.lean` 4.1 against PDEAtlas `NewtonShell.lean` (Apache-2.0), which the README credits for the case `n = 3` off the shell.

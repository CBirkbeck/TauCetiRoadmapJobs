# Review of MellinBarnesIntegralsMeijerGAndFoxH (pull request #5882 at 2b0df0f)

**Verdict:** needs changes

**Summary.** Changes are needed, for two sentences rather than for any stated theorem: the negative control of the residue formula (3.2) prints a value that the described variant does not have, and the Downstream consumers section says that 4.1 supplies the harmonic-sum asymptotics Meinardus' theorem needs, although that theorem needs them for complex argument in a sector and 4.1 is for real `x → 0⁺`. Every headline statement was recomputed and found true as stated, and `Suggested.lean` elaborates with `sorry` as its only warning. There are three small corrections and two format notes, none blocking. The five printed books the locators point into could not be read legally, so their locators are unverified; that, and the relation of the Lean file to the two prior formalizations the README names, are left to the human reviewers.

## R01 (P2) — The negative control of the residue formula prints a value that the variant it describes does not have

In the Checks of 3.2 (README line 399) the text says that "with argument `e^w` in place of `(−1)^{p−m−n} e^w` the first value becomes `3.29210 − 0.71842i`". A reader who recomputes the control gets a different number and cannot tell whether the formula, the sign or the control is wrong.

For the `G^{2,1}_{2,3}` of 3.1 at `w = log 0.7 + 0.3i` (`p − m − n = −1`) I evaluated `Σ_k A_k e^{b_k w} ₚF̃_{q−1}(…; ζ)` with the README's `A_k` and parameters. With `ζ = −e^w` the sum is `0.0368561791791907 − 0.152852095025969i`, the value of the line integral at `c = 0.05` (which I also computed, `0.036856179179185 − 0.152852095025972i`). With `ζ = +e^w` and nothing else changed it is `0.782111 − 0.992576i`. The printed `3.292101 − 0.718416i` is what one gets by changing the argument to `e^w` and also the prefactors `e^{b_k w}` to `e^{b_k (w + πi)}`: it is the correct formula evaluated at `w + πi`, that is `G(−z)`, not the wrong-sign variant at `w`.

Smallest change: replace the value by `0.78211 − 0.99258i`.

## R02 (P2) — 4.1 and its route give the harmonic-sum expansion for real `x → 0⁺`; Meinardus' theorem needs it for complex argument in a sector

The Downstream consumers section (README lines 566–568) says that PartitionFunctionAsymptotics lists Meinardus' theorem beyond its scope "for want of the Mellin asymptotics of harmonic sums; 4.1 and its route supply them". A reader planning that theorem would take the analytic input as provided, and it is not.

Meinardus' theorem extracts the coefficients of `∏ (1 − zⁿ)^{−aₙ}` by Cauchy's integral over a circle `|z| = e^{−y}`, so it needs `log ∏ = Σ_k Σ_n (aₙ/k) e^{−knτ}` as `τ → 0` with `τ = y + iθ` complex, uniformly in a sector `|arg τ| ≤ θ₀ < π/2`, through `e^{−τ} = (2πi)⁻¹ ∫ Γ(s) τ^{−s} ds` for `Re τ > 0`. The real-variable expansion gives only the size on the positive axis, from which a Tauberian argument yields `log` asymptotics of the coefficients and not the theorem. In this README the theorem of 4.1 has `x` real and `Λ = ζ`, and the general expansion in its route is built on Mathlib's `mellinInv`, whose argument is real, and on AsymptoticExpansions §8.2, which is also stated for real `x`. So of the clauses of the consumer's statement, the general Dirichlet series `Λ(s) = D(s) ζ(s + 1)` is covered by the route, and the complex argument in a sector has no provider here or in a cited section.

Smallest change, either of: reword the sentence to say that 4.1 and its route supply the expansion for real argument, and that the version in a sector `|arg τ| ≤ θ₀ < π/2` (for a transform decaying like `e^{−θ|Im s|}` with `θ > θ₀`, as `Γ` does) is still needed for Meinardus' theorem; or add that sector version to 4.1 as a target, with AsymptoticExpansions §8.7 (the Cahen–Mellin integral for `Re w > 0`) in its `*Needs:*` line.

## C01 — The route of 1.3 treats a case that the hypothesis of Rule 2 excludes, and calls an infinite set of poles finite

In the route of 1.3 (README lines 178–181): "when it is zero the ray avoids the integers by the hypothesis on the finitely many poles on it". If `Im b + βη = 0` for a pair `(b, β)` of `bTop`, every pole `−(b + k)/β` of that family has imaginary part `η`, and infinitely many of them have real part at most `σ`; the hypothesis of Rule 2 (no pole with real part at most `σ` has imaginary part `η`) then fails. So under the hypothesis `Im b + βη ≠ 0` for every such pair, the sines are bounded below by `|sinh π(Im b + βη)| > 0`, and the second case does not occur. The statement and its Lean form are unaffected. Replace the clause by the remark that the hypothesis excludes `Im b + βη = 0`.

## C02 — The negative control "for the decay hypothesis" in 4.1 also violates the continuity hypothesis

In the Checks of 4.1 (README lines 551–553), `f = 1_(0,1]` is not continuous on `(0, ∞)`, so it does not show that the decay hypothesis is needed once `f` is continuous. A control that satisfies every other hypothesis: `f(x) = max(1 − x, 0)`, with `f₀ = 1`, `α₀ = 1`, `A₀ = −1`, `A_k = 0` for `k ≥ 1`, and transform `1/(s(s + 1))`, which decays only like `|τ|^{−2}`. At `x = 1/M` the sum is exactly `(M − 1)/2`, while the expansion with `N = 1` predicts `(M − 1)/2 + 1/(12M) + O(x²)`: the error is `x/12`, not `O(x²)`.

## C03 — "Consumes only §7.2" of SpecialFunctionsGeneralizedHypergeometric, but no section uses it

Scope and ownership (README line 586) says the roadmap "consumes only §7.2 of that roadmap", and the pull request's description lists SpecialFunctionsGeneralizedHypergeometric §7.2 among the suppliers. No `*Needs:*` line cites it, no route uses it and `## Exact supplier contracts` has no entry for it; what the paragraph describes is a boundary (the `ₚF_q` integrals there are the case `G^{1,p}_{p,q+1}` of 3.1, which I checked: after `s ↦ −s` the kernel has `m = 1`, `n = p`). Either say that §7.2 is a special case stated there and not restated here, and move it out of the description's supplier list, or name the section of this roadmap that uses it and add the contract.

## N01 — A section comment of `Suggested.lean` names a result stated elsewhere

The comment "Layer 2: the separating contour, the Fox `H`-function and Barnes's second lemma" (line 157) heads no statement of that lemma: `barnes_second_lemma` stands under Layer 3 (line 349), as 3.5 does in the README. Drop "and Barnes's second lemma" from the comment.

## N02 — The section comment "Suppliers named in the README" heads only `#check` lines

`Suggested.lean` line 46 opens a section that declares nothing. The `#check` lines could stand directly under the module docstring without a section comment.

## Questions for the author

- 4.1 cites Bertrand–Bertrand–Ovarlez "§12.2.2.6, (12.161)–(12.165), p. 12-16". In the 1995 text of the chapter that its authors deposited on HAL (hal-03152634), the passage on `Σ f(n) = (2πi)⁻¹ ∫ F(s) ζ(s) ds` is the first subsection of "Standard applications", 2.2.1, with equations (2.110)–(2.114), and there is no sixth subsection. Is the section number of the 3rd edition 12.2.2.1 rather than 12.2.2.6? I could not read the 3rd edition.
- 3.5 records a misprint in Paris–Kaminski, proof of Lemma 3.5, p. 104 (`max` for `min`). I could not read the book; is the page and the place as given in the printed edition of 2001?

## Verified sound

Adversarial table (values computed independently, double precision, Stirling/reflection for `Γ`, trapezoid rule on lines):

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 constants, pole sets | `G^{2,1}_{2,3}`; `Γ(βs)`, `β = 1/2`; Barnes parameters | `Δ = 1−1+2−1 = 1 = 2c*`; `ρ = 0.70711`; left `−a−k` meets right `d+l` iff `a+d = −(k+l)` | true | none |
| 1.2 strip bound | Fox kernel `Δ = 1.1`, strip `−0.4 ≤ σ ≤ 0.2`; empty parameter set | max ratio `2.09591, 2.10510, 2.10685` at `τ = 20, 100, 400`; empty: `K = 1`, `Δ = 0` | true | none |
| 1.2 size on lines | `Γ(1/2+τi)`; Fox kernel `σ = 0.1, −0.3`; exponent sum by hand | `2.5066283` at `τ = 10, 40`; `1.98538, 1.98956, 1.99062`, `5.11039` at `−800`; `−0.3`: `1.57775, 1.58394, 1.58549`; `γ = Re(Σb−Σa)+σκ+(p−q)/2` | true | none |
| 1.3 Rule 2 | `κ = 0`, `ρ = 4`, ray `Im s = 1/2`; empty set, `Re w < 0` | `|z| = 3`: `1.08e−3, 9.74e−9, 2.78e−26`; `|z| = 5`: `29.5, 1.99e5, 6.52e18`; exponent `|x|(Re w − log ρ)` | true | C01 (route wording) |
| 2.1 contour and independence | Barnes at `w = 0`, lines `−0.2`, `0.1`; non-separated pole counted on both sides | `2.3386815 − 0.7738717i`; `−0.6397559 + 0.1387277i` minus residue `−2.9784374 + 0.9125994i` gives the same; non-separated: values differ by the residue | true; `Separated` needed | none |
| 2.1 closed form | `β⁻¹ exp(−z^{1/β})`, `β = 1/2, 2` | by hand `0.09886 − 0.06395i`, `0.13466 − 0.03568i` | agrees with README | none |
| 2.2 Mellin transform | `Γ(βs)` at `0.8+1.3i`; `m = 0`; substitution `u = x^{1/β}` | `0.4975876 − 0.8062697i`, `0.0210944 + 0.1220339i`; gap forces `Separated` | true | none |
| 2.3 convolution | `e^{−x} ⋆ e^{−x}` at `0.9`; double pole of `Γ(s)²` | `∫ e^{−y−0.9/y} dy/y = 0.2585343361`; residue `−w − 2γ = −1.0490708`; `Δ`, strip additive | true | none |
| 3.1 residue series, loop, agreement, holomorphy | `G^{2,1}_{2,3}(0.7e^{0.3i})`; `m = 0`; `p = q` cases; loop hypotheses against 1.3 | line `0.036856179179185 − 0.152852095025972i`, series the same to 14 digits; `m = 0`: `2n < p+q`, so `Δ < 0` | true | none |
| 3.2 residue formula | `G^{2,1}_{2,3}`, `G^{2,1}_{2,2}(0.4e^{0.5i})`, `J₀(1)`; regularization identity | `1.6225983185523 − 0.3609822807380i`; `0.7651976866`; `Γ(b_j−b_k)Γ(1+b_k−b_j) = π/sin π(b_j−b_k)`; wrong sign: `0.78211 − 0.99258i` | formula true; control value false | R01 |
| 3.3 inversion, shift | `G^{2,1}_{2,3}(1/z)` by series, `G^{1,2}_{3,2}(z)` by line `c = 0`; `σ = 0.25+0.1i` | both `−0.1270284724285 + 0.0159913243431i`; both `0.0380256531838 − 0.1342889898543i`; `e^{−σw}G = 0.0347174 − 0.1736966i` | true | none |
| 3.4 examples | `Γ(a)(1+z)^{−a}` at three `z` and line `c = 0.3`; `K` line `c = 0.2`; `J_{0.7}(1.9)` | `0.8427883 − 0.6100234i` both; `0.0427756 − 0.1032619i`; `0.5849781030` | true | none |
| 3.5 Barnes's second lemma | `a = 0.7, b = 0.4, c = 0.9+0.2i, d = 0.6`; `e + 0.3`; `Γ(b+c+d)` at a pole | integral `2.33868151021585 − 0.77387171920742i`, formula `2.33868151021583 − 0.77387171920742i`; control `1.83407 − 0.66046i`; junk `0` equals true `0` | true | none |
| 4.1 Euler–Maclaurin form | `e^{−x}`; `e^{−x²}`; divisor weights; `max(1−x, 0)` | `−0.00138856, −0.00138881` (limit `−1/720`); remainder `2.537e−17`; `0.249306, 0.249861`; tent: error `x/12` | true; decay needed | C02 |
| Downstream sentence on Meinardus | clauses of the consumer's statement | real `x`: 4.1; general `Λ`: route; complex `τ` in a sector: none | overclaim | R02 |

Supplier citations of the sections (all sections are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ZerosOfLFunctions §1.3 | yes, main | yes | uniform on compact `σ`-intervals, as used |
| 1.2 | AsymptoticExpansions §8.6 | yes, main | yes | `K : ℕ` there, real `K` here |
| 1.3 | ZerosOfLFunctions §1.2 | yes, main | yes | sector `|ph s| ≤ π − δ` |
| 2.1 | AsymptoticExpansions §8.2 | yes, main | yes | first form allows poles of any order; the simple-pole form is not the one used |
| 2.2 | MellinTransformOnWeightedSpaces §3.2 | yes, open new roadmap | yes | named in the description as a dependency |
| 3.1 | ZerosOfLFunctions §1.2 | yes, main | yes | |
| 3.4 | SpecialFunctionsGamma §9.2 | yes, main | yes | formula as quoted in the contract |
| 3.4 | SpecialFunctionsBessel §5.3 | yes, main | yes | 10.32.13 |
| 3.4 | AsymptoticExpansions §8.7 | yes, main | yes | |
| 3.5 | SpecialFunctionsHypergeometric §4.2 | yes, main | yes | Gauss's sum |
| 3.5 | SpecialFunctionsHypergeometric §6.3 | yes, main | yes | the `n = 0` term has `c = 0`; covered by the pinned form on every separating line |
| 4.1 | AsymptoticExpansions §8.2 | yes, main | yes | |
| 4.1 | AsymptoticExpansions §8.3 | yes, main | yes | principal parts `a_k/(z + α_k)`, `Re α_k → ∞` |

- Source locators checked against the text: 3 (DLMF 16.17.2, 16.19.1, 16.19.2), all correct; 1 compared with an earlier edition (Bertrand–Bertrand–Ovarlez, see Questions).
- Library declarations opened at the pins: `TauCeti.Contour.residue` (`TauCeti/Analysis/Contour/Residue/Basic.lean`, a Laurent coefficient, any pole order), `TauCeti.mellinInv_eq_sum_residue_add` (`…/MellinTransform/LineShift.lean`), `TauCeti.mellinConv`, `TauCeti.hasMellin_mellinConv` (`…/MellinTransform/Convolution.lean`), `MellinConvergent.ae_eq_of_mellin_eq_on_verticalLine` (`…/Uniqueness.lean`), `TauCeti.tsum_smul_comp_mul_right` (`…/Series.lean`), `Complex.integral_Gamma_add_mul_Gamma_add_mul_Gamma_sub_mul_Gamma_sub` (`…/Gamma/MellinBarnes/Basic.lean`), `mellinContAtZero` (`…/Continued.lean`), Mathlib `Complex.regularizedHGFunCoeff`, `Complex.regularizedHGFun_zero_zero`, `Complex.besselJ`, `mellinInv_mellin_eq`, `Complex.Gamma_mul_Gamma_one_sub`. No Meijer `G`, Fox `H` or second-lemma declaration at either pin.
- Cross-roadmap citations resolved: 13 `*Needs:*` citations (table) and 9 in prose (SpecialFunctionsGeneralizedHypergeometric §7.2, consumer line and Beyond; SpecialFunctionsAppell consumer line; SpecialFunctionsConfluent Beyond; PartitionFunctionAsymptotics; MellinTransformOnWeightedSpaces §§6.1, 8.2).
- Dependency check: `depcheck: 29 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/MellinBarnesIntegralsMeijerGAndFoxH/Suggested.lean` exits 0 with 16 `declaration uses sorry` warnings and no other. Elaborated types of all 46 declarations compared with the README statements; every theorem carries its binders explicitly; nothing changed.
- One-tactic probe on a scratch copy (`first | rfl | (simp; done) | sorry` in each of the 16 theorems): none closes. No padding found.
- Headlines: the 16 named results of 1.2–4.1 are stated; the docstring names the prose targets. Two of them written in scratch against the file and elaborated: the Mellin transform of `G` (`HasMellin (fun x : ℝ => meijerGLog P (Real.log x)) s (P.toFoxH.foxHKernel s)` under `0 < P.toFoxH.delta` and the gap conditions) and `meijerGLog ⟨[], [], [ν / 2], [-ν / 2]⟩ (2 * Real.log x - Real.log 4) = Complex.besselJ ν x`; no instance argument or hidden hypothesis appeared.
- Downstream use: the Meijer `G`-function of DLMF §16.17 (SpecialFunctionsGeneralizedHypergeometric, Downstream), 5 clauses: parameters and kernel → 1.1; line contour → 2.1 `foxHContour`; loop contours → 3.1 `meijerGLog`, `foxHLoop`; conditions of convergence and agreement → 1.2–1.3, 3.1; residue expansion 16.17.2 → 3.2.
- Downstream use: Mellin transform and convolution of `G` and `H` (companion transform roadmaps), 4 clauses: `H` on its strip → 2.1; gap between the pole families → 1.1; transform → 2.2 with MellinTransformOnWeightedSpaces §3.2; convolution → 2.3 with `TauCeti.hasMellin_mellinConv` and uniqueness on a line.
- Downstream use: harmonic-sum asymptotics for Meinardus' theorem (PartitionFunctionAsymptotics, Beyond), 3 clauses: general `Λ(s)` → route of 4.1 (Tau Ceti series rule and line shift); real `x → 0⁺` → 4.1; complex argument in a sector → no provider (R02).

Overlap check: read MellinTransformOnWeightedSpaces, SpecialFunctionsGeneralizedHypergeometric, SpecialFunctionsGamma, SpecialFunctionsHypergeometric, and searched FractionalIntegralsAndAbelIntegralEquations and every roadmap on main and at the open heads for the Meijer and Fox functions, Barnes's second lemma and `Σ f(nx)`; nothing shared. Sums `Σ f(nx)`: MellinTransformOnWeightedSpaces §6.1 owns Müntz's formula, this roadmap the expansion at `0⁺`; the `ₚF_q` Mellin–Barnes integrals: SpecialFunctionsGeneralizedHypergeometric §7.2; Barnes's second lemma: listed beyond scope there, owned here; the line shift: AsymptoticExpansions §8.2.

Source independence: 6 passages compared with 2 sources (DLMF §§16.17, 16.19; the 1995 HAL text of Bertrand–Bertrand–Ovarlez), none shared; largest share Paris–Kaminski, about 22 of about 56 locators, text and table of contents not readable; contents compared by the cited section numbers only (Layer 1 and 2.1 ↔ §2.4, 3.5 ↔ §3.3, Layer 4 ↔ §4.1, with 2.2–2.3 and 3.1–3.4 from other sources and `H` before `G`, the reverse of Prudnikov–Brychkov–Marichev §§8.2–8.3): no one-to-one run found, not confirmed against the books.

Research link: the Meijer `G` and Fox `H` functions are the kernels of the transform theory of Yakubovich–Luchko (1994) and the objects of the Mellin–Barnes asymptotics of Paris–Kaminski (2001); the harmonic-sum expansion is the input PartitionFunctionAsymptotics names for Meinardus' theorem. Rests on the README's references and consumers.

## Not verifiable

- Paris–Kaminski, every locator (1.1–1.3, 2.1, 3.1, 3.5, 4.1) and the misprint noted in 3.5: the publisher's page is not an open copy; no legal copy found.
- Prudnikov–Brychkov–Marichev vol. 3, every locator (1.1–1.3, 2.1–2.3, 3.1–3.3): no legal copy found.
- Yakubovich–Luchko (1.46)–(1.53), pp. 6–7: the DOI resolves only to a paywalled page.
- Brychkov–Marichev–Savischenko §3.36, pp. 533–535: the publisher's page is not an open copy.
- Bertrand–Bertrand–Ovarlez in Poularikas, 3rd ed., §12.2.2.6, (12.161)–(12.165), pp. 12-16–12-17: only the 1995 text on HAL was readable; its content supports the `ζ(s) F(s)` representation, its numbering differs.

## Source issues

- none

## For the human reviewers

- Not tested: Paris–Kaminski (largest share, about 22 of 56 locators) and the other four printed sources could not be read; wording and arrangement were compared only with DLMF and the 1995 HAL text of the Poularikas chapter.
- Licence: the README's "Prior formalization" names lean-SFIT (`33d8c89`) and lean-DLMF (`6f46232b`) as holding the same definitions; I did not read those repositories, so whether `Suggested.lean` is adapted from them, and under what licence, is open.
- Scope: three of the five printed sources are tables or handbooks (Prudnikov–Brychkov–Marichev, Brychkov–Marichev–Savischenko, Poularikas); the theorems' proofs rest on Paris–Kaminski and on the supplier roadmaps.

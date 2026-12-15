# Review of ContinuousWaveletAndWeinsteinTransforms (pull request #6136 at d68230b)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired, and the repairs are correct. The uniqueness route of 3.3 now bounds the Volterra kernel in each of the three ranges of `ν`, and the Haar route of 1.4 applies Frullani's theorem to `sin x/x`, which meets its hypotheses. The new Parseval statement of 2.1 is true, agrees with its Lean form, and the supplier sections the changed passages cite exist and state what is used. There are no small corrections and no format notes. The source locators remain unverified (no source could be read legally), and that, with the credited prior formalization, is left to the human reviewers.

## Previous findings

- R01 — repaired: "for `ν > 0`, `K(t, s) ≤ s/(2ν) ≤ T/(2ν)`; for `ν = 0`, `K(t, s) ≤ t/e ≤ T/e`; for `−1/2 < ν < 0`, … `≤ T/(2|ν|)`, since `2|ν| < 1`" (3.3, proof route). Recomputed; all three bounds hold.
- R02 — repaired: "one integration by parts gives `∫₀^∞ sin⁴u/u³ du = ∫₀^∞ (g(2u) − g(4u))/u du` with `g(x) = sin x/x` … `Frullani.integral_Ioi_eq` at `a = 2`, `b = 4` gives `log 2`" (1.4, proof route). The four hypotheses of the Mathlib theorem hold for `g`.
- C01 — repaired: "`ψ` is a wavelet when `ψ ≠ 0` and `C_ψ < ∞`, that is when `0 < C_ψ < ∞`"; the isometry as a map and both weak inversions now say "for a wavelet `ψ`" or "for `0 < C_{ν,ψ} < ∞`".
- C02 — repaired: 2.1 has "**Parseval on `L¹ ∩ L²`** (`integral_hankelTransformNormalized_mul_conj`)", stated in `Suggested.lean`; the module docstring says why the agreement with `H_ν` has no Lean form.
- N01 — repaired: the needs line of 4.4 and the list "From Mathlib" name `MeasureTheory.Integrable.fourierInv_fourier_eq`.

## Verified sound

Cross-roadmap citations of the changed sections:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | SpecialFunctionsMotionGroupsBessel §5.2 | yes, on main | yes | `H_ν` extends to a unitary involution of `L²((0, ∞), r dr)`, route for every real `ν > −1` |
| 2.1 | SpecialFunctionsBessel §6.5 | yes, on main | yes | DLMF 10.14.4 for `ν ≥ −1/2` |
| 2.1 | FourierCosineSineAndHankelTransforms §5.1 | yes, at its open head | yes | the bridge `f̃(k) = k^{−ν} H_ν(r^ν f)(k)` for `k > 0` |
| 2.2 | FourierCosineSineAndHankelTransforms §5.1 | yes, at its open head | yes | `hankelTranslation`: `τ_y f(x) = ∫ f(z) D_ν(x, y, z) dm_ν(z)`, the README's `τ_b g(y)` with `x = y`, `y = b` |
| 2.2 | FourierCosineSineAndHankelTransforms §5.2 | yes, at its open head | yes | symmetry of `D_ν` in its three arguments, used for the translate form |
| 2.2 | FourierCosineSineAndHankelTransforms §5.3 | yes, at its open head | yes | `(τ_y f)~(k) = 𝔧_ν(ky) f̃(k)` for `f ∈ L¹(dm_ν)`, `y > 0`, real `k`; `‖τ_y f‖_p ≤ ‖f‖_p`, `1 ≤ p ≤ ∞` |
| 4.4 | FourierCosineSineAndHankelTransforms §§2.2, 5.1 | yes, at its open head | yes | unchanged citation; only the Mathlib name on the line changed |
| 4.5 | FourierCosineSineAndHankelTransforms §§5.1–5.3 | yes, at its open head | yes | translate rule and contraction (§5.3) now cited for the `x_d` factor; convolution theorem and Young as before |

Adversarial pass (statements the change touches):

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.1 Parseval `integral_hankelTransformNormalized_mul_conj` | `ν = 0.3`, `f = e^{−r²/2}`, `g = e^{−r²}`; `f = g = 0`; `k ≤ 0` | `g̃(1.1) = 0.3001145` both ways; sides `0.2397410`, `0.2397410`, `3^{−1.3} = 0.2397410`; `0 = 0`; measure lives on `(0, ∞)` | true; Lean form equals the README's | none |
| 2.1 negative control | measure `r^{2ν+1} dr`, kernel unchanged, `c = 2^ν Γ(ν+1) = 1.104916` | `c³·3^{−1.3} = 0.3233927`, `c·3^{−1.3} = 0.2648937` | Check true | none |
| 2.1 bridge and unitarity of `U` | general `ν` | `𝔧_ν(kr) r^{2ν+1}/(2^νΓ(ν+1)) = k^{−ν} r^{ν+1} J_ν(kr)`; `|f̃|² dm_ν = |H_ν(r^ν f)|² k dk/(2^νΓ(ν+1))` | true | none |
| 2.2 translate form and route | symmetry `D_ν(b, y, z) = D_ν(y, b, z)`; `ψ ∈ L¹ ∩ L²` | `(τ_b D_aψ)~(k) = 𝔧_ν(bk) a^{ν+1} ψ̃(ak)`; `τ_b D_aψ ∈ L¹ ∩ L²` by contraction at `p = 1, 2`; Parseval gives the stated formula | true; every input cited | none |
| 3.3 uniqueness route | `T = 3`; `ν = 2, 0.2, 0, −0.3, −0.49` on a 200×200 grid | `max K = 0.401, 0.924, 1.1036, 1.629, 2.770`; bounds `0.75, 7.5, 1.1036, 5, 3.061`; `min K = 0`; kernel rederived from `(t^{2ν+1}v′)′` | true | none |
| 1.4 Haar route | `(sin⁴u)′`; quadrature on `(0, 2000)` | `4 sin³u cos u = sin 2u − ½ sin 4u`; `∫ sin⁴u/u³ = 0.6931472`; `∫ (g(2u) − g(4u))/u = 0.6931472`; `log 2 = 0.6931472`; integrand `≈ 2u` at `0` | true | none |
| 1.1 wavelet definition, 1.3 and 2.3 prose with `C⁻¹` | `ψ = 0`; `ψ ≠ 0` in `L²` | `C_ψ = 0` iff `𝓕ψ = 0` a.e. iff `ψ = 0`; range theorem at `ψ = 0`: both sides `F = 0` a.e. | true | none |

The rows of the previous review, of `69726ba`, stand for the untouched statements.

- Source locators checked against the text: 0 (no source readable; the change adds no locator).
- Library declarations opened at the pin: `Frullani.integral_Ioi_eq` (`Mathlib/Analysis/SpecialFunctions/FrullaniIntegral.lean`: `LocallyIntegrableOn f (Ioi 0)`, limits at `𝓝[>] 0` and `atTop`, integrability of the difference quotient), `MeasureTheory.Integrable.fourierInv_fourier_eq` (`Mathlib/Analysis/Fourier/Inversion.lean`). Neither pin has a Hankel-transform Parseval.
- Cross-roadmap citations resolved: 8 (table above); FourierCosineSineAndHankelTransforms lists this roadmap among its consumers for 5.1–5.3 and 2.2.
- Dependency check: `depcheck: 30 roadmaps, 119 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass except the one set aside below; no change outside the folder against the merge base.
- Elaboration: `lake env lean` on `Suggested.lean` gives 31 `sorry` warnings and no other message. The elaborated type of the new theorem carries all five hypotheses of the README statement; the four definitions without unused instance binders are as in the previous review.
- Padding: the new theorem needs the density argument of 2.1 and the supplier's unitarity; it restates no definition and no library lemma closes it (decided by reading).
- Description against the head: 31 theorems, 17 prose headlines, 31 `sorry` warnings, pins `9a422c5` and `f98bd9c`, the supplier lists (§5.1 translation, §5.3 translate rule and contraction) and "the Parseval identity there" all agree with the head.

Overlap check: read FourierCosineSineAndHankelTransforms, FourierTransformPositivityInversionAndClassicalPairs, KontorovichLebedevTransform, SpecialFunctionsMotionGroupsBessel; `𝔧_ν`, `dm_ν`, `D_ν`, the normalized Hankel transform, the Hankel translation and convolution are owned by FourierCosineSineAndHankelTransforms §§5.1–5.3 (five copied here with that ownership stated, the translation consumed); `H_ν` on `L²(r dr)` is owned by SpecialFunctionsMotionGroupsBessel §5.2; the Parseval identity of the normalized transform on `L¹ ∩ L²(dm_ν)` is stated only here; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources (none of the five could be read); largest share Upadhyay–Sartaj, about 28 of 66 citations; contents not compared with Upadhyay–Sartaj: its table of contents could not be read; the change adds, removes and reorders no layer.

Research link: the README's Scope places the isometry 1.3 as the affine-group case of the Duflo–Moore orthogonality relations (DufloMoore §2.1), and its Downstream consumers name Weinstein uncertainty principles and pseudo-differential operators (Upadhyay–Sartaj 2026) and Bessel wavelet frames (Upadhyay–Maurya 2025). Rests on the README alone.

## Not verifiable

- Debnath–Shah, Debnath–Bhatta, Sheng in Poularikas, Upadhyay–Maurya and Upadhyay–Sartaj: no legal copy readable, as in the previous review; the change adds no locator and alters none.

Automatic checks set aside as false positives: the report of a section header in `Suggested.lean` with no declaration under it; the header introduces the block of `#check` lines that pin the Mathlib declarations the README names, which is the allowed use of `#check`.

## Source issues

- none

## For the human reviewers

- **Not tested.** Upadhyay–Sartaj carries the largest share of the locators (about 28 of 66) and could not be read, nor could the other four books: wording and arrangement were compared with no source.
- **Scope.** Layers 2–4 rest on two monographs dated 2025 and 2026 (Upadhyay–Maurya, Upadhyay–Sartaj) that the sources service did not find; the README lists no journal article for the Bessel wavelet or Weinstein transform.
- **Licence.** The README's "Prior formalization" section says the project lean-SFIT (Apache 2.0, commit `33d8c89`) proves many of these targets and that its definitions differ in form; `Suggested.lean` was not compared with that repository.
- **Scope.** The README corrects its sources in five places (1.3, 2.3, 4.1, 4.5 twice); the mathematics of each corrected statement was recomputed and holds, but what the sources print was not seen.

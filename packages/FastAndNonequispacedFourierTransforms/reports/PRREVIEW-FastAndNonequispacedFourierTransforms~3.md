# Review of FastAndNonequispacedFourierTransforms (pull request #3232 at 1d5403d)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 70 lines changed since `b6101a2`; the four small corrections and three format notes of the previous review are all repaired, the repairs introduce no new problem, and the values behind the changed passages were recomputed and agree. There are no small corrections and no format notes. As before, no cited source could be read legally; that, the scope question and the disclosed prior formalization are left to the humans who approve.

## Previous findings

- C01 — repaired: "The discrete Fourier transform itself and its inversion are Mathlib's, as is Poisson summation on the line. Parseval's identity, the convolution theorem and the diagonalization of circulant matrices … come from SamplingAndDiscreteFourierAnalysis"; "Not owned" agrees with the supplier's Scope on main.
- C02 — repaired: "the Hankel sections of real moment sequences and their rank for positive measures (HankelFormsAndRealMomentProblems §§1.1–1.2); §7.2 is the case of complex nodes, nonzero complex weights and rectangular, shifted matrices, and consumes nothing from it".
- C03 — repaired: "the sums h = Aᵀf are the transposed transform …; the adjoint A*f is the conjugate of h at the conjugated data. The bound below holds for both"; the docstring of `nfftAdjointApprox` says the same.
- C04 — repaired: the description now has "Boundaries on main, nothing consumed: QuadratureRulesAndPeanoKernels §5.2 … and HankelFormsAndRealMomentProblems §§1.1–1.2" and "Suppliers, open PRs: none."
- N01 — repaired: "for k < j < N the wrapped index M + k − j lies in the second range, and the two ranges meet at most in t = N − 1 = M − t, which happens when M = 2N − 2".
- N02 — repaired: "If f is continuous and cₙ(f) = 0 for 2|n| ≥ N, then `sampleDFT N f k` = cₖ(f) for 2|k| < N".
- N03 — repaired: "cₖ(u⁽ᵐ⁾) = (ik)ᵐ cₖ(u) is Tau Ceti's `TauCeti.fourierCoeffOn_iteratedDeriv` at period 2π and a = 0"; the lemma is in the Tau Ceti contract, pinned by a `#check`, and its module is imported.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 2.4 Bluestein, the reworded route | (N, M) = (3,4), (4,6), (5,8), (2,2); (3,3), (4,5); all k < j < N | error ≤ 1.7e−15 for M ≥ 2N − 2; 10.0 and 10.3 at M = 2N − 3; M + k − j always in (M − N, M) | true |
| 5.1 band-limited data, with continuity | f = 2 + exp(ix), N = 3, k = 0, 1, −1 | sampleDFT = 2, 1, 0 = c₀, c₁, c₋₁ | true |
| 5.3 seminorm on the physical side, new route | u = exp(2ix) + 3exp(−ix), m = 2; lemma at T = 2π, a = 0 | Σ k⁴\|cₖ\|² = 25; (2π)⁻¹∫\|u″\|² = 25.000; (2πin/T)ʲ = (in)ʲ | true |
| 6.4 transposed against adjoint | nodes 0.3, 1, 2.5, f = (1+2i, −0.5i, 0.7−i), k = −3, 2 | A*f = 0.3062+2.8315i, 2.6575+1.6817i = conj h(conj f) at both; h = 1.4223−0.0483i, −0.6097+1.4685i differ | true |

The rows of the previous review for the untouched statements stand as in the previous review, of `b6101a2`: the diff changes no Lean statement (two docstring lines, one import, two `#check` lines).

- Source locators checked against the text: 0; the one locator the diff adds ([PPST, Algorithm 7.3, p. 382] for the name "transposed NFFT") is in a text that could not be read.
- Library declarations opened at the pin: `TauCeti.fourierCoeffOn_iteratedDeriv` (`TauCeti/Analysis/Fourier/FourierCoeffOn.lean`, line 184; hypotheses `ContDiff ℝ k f`, `Function.Periodic f T`, `j ≤ k`, any `a`; conclusion with the factor `(2πin/T)ʲ`), which matches the hypotheses of `fourierSobolevSeminorm_sq_eq_integral` (`ContDiff ℝ m u`, `Periodic u (2π)`) and the interval `(0, 2π)` of `periodicCoeff`.
- Cross-roadmap citations resolved on main: SamplingAndDiscreteFourierAnalysis Scope and ownership (owns Parseval, the convolution theorem, 2.1–2.4 on circulants, 5.1 the aliasing formula on the line, Layer 6 sampling; lists `ZMod.dft`, its inversion and Mathlib's Poisson summation as already in the libraries); HankelFormsAndRealMomentProblems 1.1 and 1.2; QuadratureRulesAndPeanoKernels §5.2; the two new link targets exist.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 30 `sorry` warnings and nothing else; the new import `TauCeti.Analysis.Fourier.FourierCoeffOn` exists at the pin and the new `#check` prints the type above; no `set_option`, no sorry'd definition.
- The pull request's text against this head: 30 targets and 30 `sorry`, both Tau Ceti imports, the pins (Mathlib 1b1ccf4, Tau Ceti 2fd255d), the suppliers and the two boundaries all agree; nothing left unstated.
- No change outside the roadmap folder; no machine path or pull-request number in the changed passages.

Overlap check: read ParabolicAndSpectralGalerkinMethods, ChebyshevSeriesAndRationalApproximation, ScatteredDataKernelInterpolation, PowerSpectraAndWienerKhinchin, LaxEquivalenceAndFiniteDifferenceSchemes, SamplingAndDiscreteFourierAnalysis and HankelFormsAndRealMomentProblems (as in the previous review; the last two again at this round); the Fourier matrix and the circulant diagonalization: owner SamplingAndDiscreteFourierAnalysis 2.1, cited here; truncation and interpolation errors on the band −N ≤ k < N: owner this roadmap; ranks of Hankel sections: positive real case HankelFormsAndRealMomentProblems 1.2, complex rectangular case here, now named in the scope; nothing shared with the others.

Source independence: changed passages only; 0 passages compared with 0 of 6 sources (none readable); largest share PPST, 55 of 72 bracketed citations at the previous head, to which the diff adds one more to PPST; the diff adds, removes and reorders no layer, so the arrangement was not compared again, and the table of contents of PPST was not read.

Research link: Layers 6 and 7 state the window-method error bounds of the nonequispaced FFT and the Prony and matrix-pencil recovery of exponential sums as in Plonka, Potts, Steidl and Tasche (2018), Chapters 7 and 10; Layer 5 the Fourier interpolation estimates of Canuto, Hussaini, Quarteroni and Zang (2006) used in spectral methods. Rests on the README's sources and its Downstream consumers.

## Not verifiable

- All locators into PPST, including every target of the sample (1.3, 2.2, 2.3, 3.1, 4.1, 4.2, 5.1, 6.1, 6.2, 6.3, 6.4) and the new sentence of §6.4 that Algorithm 7.3 is the transposed NFFT: the book resolves only to the publisher's paywalled page.
- The locators into CHQZ, STW, K and SB (5.1, 5.2, 5.3, 3.1) and into I (1.1, 1.2): no legal copy readable, as in the previous review.

Automatic checks set aside as false positives: the check for a section header in `Suggested.lean` with no declaration under it flagged the header above the block of `#check` lines that pin the library declarations named in the README; the header introduces that block.

## Source issues

- none

## For the human reviewers

- Scope: SamplingAndDiscreteFourierAnalysis on main (Scope and ownership, "Not treated here") excludes fast algorithms for the DFT as "procedures and not theorems"; this roadmap states them as matrix factorizations with an operation-count model (`constMulCost`, `mulVecCost`).
- Scope: all six sources are textbooks or monographs (PPST, SB, I, CHQZ, STW, K); the headline results are textbook numerical analysis.
- Licence: the README's "Prior formalization" section names the author's public repository lean-NASC (Apache-2.0 by its account) as proving parts of §§1.1, 1.2, 1.3, 5.2, 7.1; I did not open it.
- Not tested: PPST carries most of the bracketed citations and neither its text nor its table of contents could be read; wording and arrangement were not compared with it in any round.

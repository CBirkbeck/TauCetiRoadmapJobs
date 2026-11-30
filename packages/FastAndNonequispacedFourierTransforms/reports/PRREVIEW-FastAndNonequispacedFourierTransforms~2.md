# Review of FastAndNonequispacedFourierTransforms (pull request #3232 at b6101a2)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review (the range in the third Check of §5.3) is repaired, and every stated theorem and every numerical Check was recomputed from the Lean definitions and agrees. There are four small corrections and three format notes, none blocking. No cited source could be read legally, so no locator was checked against its text; that, the scope question and the disclosed prior formalization are left to the humans who approve.

## C01 — The Summary and the "Not owned" list give SamplingAndDiscreteFourierAnalysis the transform, its inversion and Poisson summation, which that roadmap lists as Mathlib's

A reader who follows the attribution looks in the supplier for targets it does not have. The Summary (line 21) says "The discrete Fourier transform itself, its inversion, Parseval's identity, the convolution theorem … come from SamplingAndDiscreteFourierAnalysis, which also owns the Poisson summation and sampling theorems", and "Not owned" (line 662) repeats it. The supplier's Scope and ownership lists `ZMod.dft`, `ZMod.dft_dft`, `ZMod.invDFT_apply` and Poisson summation under "Already in the libraries and therefore not targets"; it owns Parseval, the convolution theorem, the circulant diagonalization, the aliasing formula on the line and the sampling theorems. The Conventions and the Mathlib contract of this README already say Mathlib.

Smallest change: in both places give the transform, its inversion and Poisson summation to Mathlib, and leave the rest with the supplier.

## C02 — The rank statement of §7.2 has a neighbour on main, HankelFormsAndRealMomentProblems 1.2, that the scope does not name

HankelFormsAndRealMomentProblems 1.2 (`rank_hankelSection_eq_min`, on main) gives the rank of the square section `(m(i + j))` of the moments of a positive measure on ℝ as `min(n + 1, |supp μ|)`. For real nodes and positive weights the first conjunct of `rank_trajectoryHankel` with L = N − L + 1 is the same fact. Neither contains the other (complex nodes, nonzero complex weights, rectangular and shifted matrices here; infinite supports and sections smaller than the support there), so both stay; but a reader of either cannot tell that the other exists.

Would one clause under "Not owned" do: the Hankel sections of real moment sequences and their rank for positive measures are HankelFormsAndRealMomentProblems 1.1–1.2; §7.2 is the complex, signed, rectangular case and consumes nothing.

## C03 — §6.4 calls the sums Σⱼ fⱼ exp(+ikxⱼ) the adjoint; with the convention of §6.2 they are the transpose

The transform of §6.2 has the matrix A = (exp(ikxⱼ)), rows j and columns k. Its conjugate transpose has entries exp(−ikxⱼ); the sums h(k) = Σⱼ fⱼ exp(ikxⱼ) of §6.4 (line 532, and `nfftAdjointApprox`) are Aᵀf. The README notes the sign itself ("carry the sign exp(+ikxⱼ)", line 551) but keeps the name, so a reader who pairs the two transforms as ⟨Af̂, f⟩ = ⟨f̂, A*f⟩ gets the wrong sign. The bound is unaffected.

Smallest change: one clause in §6.4 saying that this is the transposed transform, the adjoint being its value at conjugated data, conjugated; or call it the transposed transform.

## C04 — The description lists QuadratureRulesAndPeanoKernels under open pull requests; it is on main

The description says "Suppliers, open PRs: none. QuadratureRulesAndPeanoKernels (#3216) §5.2 … is a boundary stated in Scope". That roadmap is on main at this head, with §5.2 "Analytic periodic integrands" as cited. The right text: move the sentence under "on main" without the number, still as a boundary and not a supplier.

## N01 — The route of Bluestein's reduction in §2.4 says "for t < N the wrapped index M + k − j lies in the second range"

The condition meant is k < j (line 236); as written, t is the index being discussed and the clause reads circularly. The mathematics after it (the two ranges meet only in t = N − 1 = M − t, when M = 2N − 2) is right.

## N02 — The band-limited bullet of §5.1 does not repeat that f is continuous

`sampleDFT_eq_of_band` carries `Continuous f`, and needs it; the prose bullet (line 357) inherits it only from the bullet before. Add "for continuous f".

## N03 — The first step of the route of the seminorm identity in §5.3 is already in the pinned Tau Ceti

`fourierCoeffOn_iteratedDeriv` (`TauCeti/Analysis/Fourier/FourierCoeffOn.lean`, line 184) is `c_n(u⁽ʲ⁾) = (2πin/T)ʲ c_n(u)` for a periodic `Cᵏ` function. The route (line 403) rebuilds it from `fourierCoeffOn_of_hasDerivAt` "m times"; it could cite the lemma, and the Tau Ceti contract with it.

## Earlier findings

- R01 (range in the third Check of §5.3): repaired. The Check now reads "between 1.09 and 1.35 for l = 0 and between 1.69 and 2.25 for l = 1 … no cut-off"; I get [1.096, 1.340] and [1.696, 2.246], and 0.670, 2.343, 2.749, 1.096 at N = 1.
- C01 (no relation to `TauCeti.CircleSobolev`): repaired by `fourierSobolevNorm_comparable_circleSobolev`, the Conventions and "From Tau Ceti".
- C02 (shift relation is the supplier's): repaired, "the target is kept as the witness of the direction of the shift".
- C03 (second conjunct of the companion relation): repaired, "has content only for L + M = N", with a third conjunct for that case.
- C04 ("distinct nonzero nodes"): repaired, "For distinct nodes, nonzero weights and M ≤ L".
- C05 (unnamed Galerkin roadmap): repaired, the item is gone.
- C06 (route of §2.3): repaired, "consumed in §1.2".
- N01, N02: repaired (Unicode in running text; the Checks carry values).
- Question on the constant 4 of §6.3: answered in the text; `2(1 + (1 − |u|)/(2m − 1)) ≤ 4m/(2m − 1) ≤ 4` holds, and I get the sum bound by comparing the terms |r| ≥ 2 with an integral.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 1.1 unitarity | N = 1; N = 4, a = (1, 2, 0, 0); N = 2 | F = (1); â = (3, 1−2i, −1, 1+2i), 20 = 4·5; FᴴF = 2·1 | true |
| 1.2 product formula | general expansion; N = 2, a = b = (1, 0) | `(â ⋆ b̂)(k) = N Σ aⱼbⱼwʲᵏ`; (2, 2) = 2·(1, 1) | true |
| 1.2 shift | N = 3, a = δ₁ | transform of Va = (1, w², w⁴) = diag(1, w, w²)·(1, w, w²) | true |
| 1.3 circulants | N = 2, a = (1, 2); N = 3, a = δ₁, column of F | eigenvalues 3, −1 = â₀, â₁; column k of F gives â₋ₖ: w² ≠ w | true |
| 2.1 Cooley–Tukey | (N₁, N₂) = (2,2), (3,2), (2,3), (4,3), (6,4), (1,5), (5,1), (1,1) | both maps bijective, difference 0; without D at (2,2): 1.414; D = diag(1,1,1,−i); F₆a matches | true |
| 2.2 Good–Thomas | (2,3), (3,4), (5,3), (1,4), (4,1); (2,4) | difference 0; images 0,2,4,3,5,1; non-coprime image has 4 elements | true |
| 2.3 Rader | p = 2, 3, 5, 7, 11, 13; p = 7, g = 2 | p = 2: a₀ − a₁; p = 5: −2.5 + 0.8123i both sides; order-3 g: −3.5+2.7912i against 0.9390−9.1147i | true |
| 2.4 Bluestein | N = 1…7, M = 2N−4…2N+2; N = 3, M = 3, 4 | error 0 for M ≥ 2N−2, nonzero at 2N−3 (N ≥ 2); M = 4 reproduces â; M = 3, k = 0: −4 against 6 | true; N01 |
| 3.1 bit reversal | t = 0…6 all k; `bitReverse 1 2` | bound and involution hold; t = 3: 0,4,2,6,1,5,3,7; 0 | true |
| 3.2 radix-2 factorizations | t = 0…6 from the Lean entry formulas | both products equal F to 1e−9; without R at t = 2 difference 2.0; t = 3 stages match | true |
| 4.1 cost model | dense F, N = 4, 8, 16; F₂ ⊗ I₂; constants | (0,24), (32,144), (320,800); (0,8); (0,0), (2,2), (3,3) | true |
| 4.2 radix-2 cost | t = 0…8, both factor lists | t = 1: (0,4), formula (1,5); t = 2…8: (0,16), (4,52), (24,152), (88,408), (264,1032), (712,2504), (1800,5896) | true |
| 5.1 aliasing | N = 1; the README's cₖ, N = 4, k = 2; non-periodic continuous f | f(0) = Σcₙ; 0.5126+0.1176i both, distance 0.3187 ≤ 0.3204; summability forces f(0) = f(2π) | true; N02 |
| 5.2 interpolation | N = 1; u = exp(sin x) + \|sin x\|³, N = 2; symmetric band | (u(0) ± u(π))/2; ũ = −0.7715, 0.5876i, 1.7715, −0.5876i, node values 1, 3.7183, 1, 1.3679; 2i sin(Nx) vanishes at nodes | true |
| 5.3 seminorm, comparison | m = 0; u = 1 + exp(ix), l = 0, 1 | Σ\|cₖ\|²; ‖u‖₀ = 2 = √2·√2; ‖u‖₁ = √3, ‖a‖ = √5 ≤ 2√3 | true |
| 5.3 error bound | \|u\|ₘ = ∞; \|u\|ₘ = 0; cₖ = (1+\|k\|)^−1.6; u = exp(iNx) | ∞; 0 = 0; ratios [1.096, 1.340] and [1.696, 2.246]; √(1+N²ˡ) ≥ Nˡ | true |
| 6.1 B-spline | orders 1, 2, 4; ω = 3, 7.5, π | 1, 1, 2/3; 0.195559 = sinc(1.5)⁴; 0.0232307 = sinc(3.75)²; 2/π against sinc(π) = 0 | true |
| 6.2 window error | n = 0; n′ = 0; zero coefficient on band; Dirichlet kernel | 0 = 0; right side junk 0, claims f = 0; term dropped, bound 0; aliases vanish | true |
| 6.3 B-spline window | (n, n′, m) = (4,16,2), (4,8,1), (1,2,2); k = 3; u ∈ (0, ½], m = 1…6 | 1.756e−3 ≤ 0.0494; 0.1167, 0.5070 ≤ 4; c₃ = 0.0494574 both; ratio ≤ 0.822 | true |
| 6.3 locality | m = 0; 2m > n′; n′ = 0; n′ = 16, m = 2, x = 0.3 | exactly 1; ≤ n′; 0; l = 15, 0, 1, 2 | true |
| 6.4 transposed bound | J = 0; nodes 0.3, 1, 2.5: (4,16,2), (3,6,1) | 0; 8.118e−3 at k = −4 ≤ 0.0494; 0.6536 at k = −3 ≤ 4 | true; C03 |
| 7.1 Prony, uniqueness | M = 0, 1; z = (1, 2), c = (1, 1); a zero node; φ = 0, 2πi | h = 2,3,5,9, det 1, p = (2, −3); V still invertible; same samples | true |
| 7.2 ranks | M = 2, N = 6; nodes 0, 1.5, −0.7, N = 6, 7, 8; M = 0, L = N + 1 | rank 2 for L = 2…5 and 2…4; ranks 3, 3 and 2 for H(1); zero (N+1)×1 matrix | true; C02 |
| 7.2 companion, pencils | repeated and zero nodes, K = N−L = 5, 4, 2; nodes 0, 1.5, L = 3, N = 5; M = 2 square | H(0)C − H(1) = 0; nullity 1 at 0 and 1.5, 0 at 1 and 0.3+0.1i; det −59.67 both sides | true |

- Source locators checked against the text: 0 of 72 bracketed citations (no source readable).
- Library declarations opened at the pin: `TauCeti.CircleSobolev`, `weight`, `norm_sq_eq_tsum` (`TauCeti/Analysis/Sobolev/Circle/Basic.lean`, lines 197, 88, 375); `fourierCoeffOn_iteratedDeriv` (`TauCeti/Analysis/Fourier/FourierCoeffOn.lean`, line 184); the 26 pinned `#check` lines elaborate; object search for bit reversal, B-splines, Prony, companion matrices, Parseval for `ZMod.dft`: none in either library.
- Cross-roadmap citations resolved: SamplingAndDiscreteFourierAnalysis 1.1, 1.2, 2.1, 2.2, 2.4 on main (the `dftMatrix` body is identical); QuadratureRulesAndPeanoKernels §5.2 and PolynomialInterpolationAndBestApproximation (Layer 4) on main.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 30 `sorry` warnings and nothing else; no `set_option`, no sorry'd definition, `import Mathlib` and one `TauCeti` module.
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on a scratch copy: none of the 30 theorems closes.
- Signatures: the only section variables are `{N} [NeZero N]` of Layer 1, used by all five of its theorems; the statements carry `ZMod.decidableEq`, not the local classical instance; the 30 statements were compared with the README, generality agrees (N02).
- No change outside the roadmap folder; no machine path or pull-request number in the files.

Overlap check: read ParabolicAndSpectralGalerkinMethods, ChebyshevSeriesAndRationalApproximation, ScatteredDataKernelInterpolation, PowerSpectraAndWienerKhinchin, LaxEquivalenceAndFiniteDifferenceSchemes, SamplingAndDiscreteFourierAnalysis, and HankelFormsAndRealMomentProblems; the Fourier matrix and the circulant diagonalization: owner SamplingAndDiscreteFourierAnalysis 2.1, cited here; truncation and interpolation errors on the band −N ≤ k < N: owner this roadmap, cited by ParabolicAndSpectralGalerkinMethods §5.2 (its own interpolant is on the symmetric band); ranks of Hankel sections: positive real case HankelFormsAndRealMomentProblems 1.2, complex rectangular case here (C02); nothing shared with the others.

Source independence: 0 passages compared with 0 of 6 sources (none readable); largest share PPST, 55 of 72 bracketed citations; contents compared with PPST only through the README's own section numbers (Layers 1 to 7 draw on §§3.2–3.3, 5.3, 5.2.3, 5.2.5, 3.1 with CHQZ, 7.1–7.2, 10.1–10.2, not in the source's order): no one-to-one run; its table of contents was not read.

Research link: Layers 6 and 7 state the window-method error bounds of the nonequispaced FFT and the Prony and matrix-pencil recovery of exponential sums as in Plonka, Potts, Steidl and Tasche (2018), Chapters 7 and 10; Layer 5 the Fourier interpolation estimates of Canuto, Hussaini, Quarteroni and Zang (2006) used in spectral methods. Rests on the README's sources and its Downstream consumers.

## Not verifiable

- All locators into PPST, including every target of the sample (1.3, 2.1, 2.2, 2.3, 2.4, 3.1, 4.1, 4.2, 5.1, 6.1, 6.2, 6.4, 7.1, 7.2): the book resolves only to the publisher's paywalled page.
- The locators into CHQZ, STW, K and SB (5.1, 5.2, 5.3, 2.1, 3.1, 3.2): the same.
- The locator into I (1.1): the publisher's page is not an open copy, and no other legal copy was found.
- The README's statements about the source (Theorem 5.12 at t = 1 in §4.2; the constant of Lemma 7.6 in §6.3; a misprint in the proof of Lemma 10.9 in §7.2; the range of k in Corollary 3.4): the mathematics on this side was recomputed and agrees, the pages could not be read.

Automatic checks set aside as false positives: the check for a section header in `Suggested.lean` with no declaration under it flagged the header above the block of `#check` lines that pin the library declarations named in the README; the header introduces that block.

## Source issues

- none

## For the human reviewers

- Scope: SamplingAndDiscreteFourierAnalysis on main (Scope and ownership, "Not treated here") excludes fast algorithms for the DFT as "procedures and not theorems"; this roadmap states them as matrix factorizations with an operation-count model (`constMulCost`, `mulVecCost`).
- Scope: all six sources are textbooks or monographs (PPST, SB, I, CHQZ, STW, K); the headline results are textbook numerical analysis.
- Licence: the README's "Prior formalization" section names the author's public repository lean-NASC (Apache-2.0 by its account) as proving parts of §§1.1, 1.2, 1.3, 5.2, 7.1; I did not open it.
- Not tested: PPST carries 55 of 72 citations and neither its text nor its table of contents could be read; wording and arrangement were not compared with it, in this round or the last.

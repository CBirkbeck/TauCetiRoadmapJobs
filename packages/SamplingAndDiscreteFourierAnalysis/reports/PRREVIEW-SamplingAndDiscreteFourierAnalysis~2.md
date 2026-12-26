# Review of SamplingAndDiscreteFourierAnalysis (pull request #9158 at 095dbb5)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 201 changed lines since `85cdec6`. Possibly out of scope: the rank bounds of the added §2.5 cite no source, I found no refereed statement of them, and the consumer cites them only for comparison. Accepted, with no finding. I recomputed every statement, route and Check of the two added sections (§1.3, the transform with values in an abelian group; §2.5, rank bounds for convolutions with linear-map coefficients) and found none false. Their five Lean declarations elaborate with `sorry` as the only warning and agree with the README, and the dependency and section checks are clean. There are three small corrections (one on untouched text), none blocking, and no format notes. Two points are left for the human reviewers: the scope of §2.5, and the fact that the addition reopens a roadmap recorded as complete.

## C01 — The Dependencies of Layers 1 and 2 do not record what the added sections need

A reader who schedules Layer 2 from its Dependencies paragraph would miss that it now rests on 1.3. The paragraph still says "Layer 1 (1.1, 1.2)" (line 359), but the *Needs:* line of 2.5 (line 347) lists 1.3. Layer 1's Dependencies (lines 182–184) also omits the cyclotomic declarations that 1.3 needs, and Layer 2's omits the declarations that 2.5 needs: `LinearMap.pi`, `Module.length_eq_add_of_exact` and `Polynomial.card_roots'`, among others. A supplier addition may append one sentence at the end of each of these paragraphs, for example "1.3 needs Mathlib `Polynomial.cyclotomic`, `Polynomial.cyclotomic.dvd_X_pow_sub_one` and `Polynomial.X_pow_sub_one_mul_prod_cyclotomic_eq_X_pow_sub_one_of_dvd`." for Layer 1, and "2.5 needs 1.3 and the Mathlib declarations on its *Needs:* line." for Layer 2.

## C02 — The roadmap's descriptions of itself do not mention 1.3 and 2.5, and the module docstring now miscounts

Three descriptions no longer cover the content:

- The Summary's guide to the layers (lines 39–42) says that Layer 1 proves Parseval and the convolution theorem and that Layer 2 treats circulant matrices.
- The list of owned targets under Scope and ownership (lines 739–745) ends with oversampling.
- The module docstring of `Suggested.lean` says that the file states the headline theorems "together with the three definitions they need". The file now has five definitions (`dftEnd` and `opConv` added) and three theorems that are not headlines.

The rules for a supplier addition keep these old lines unchanged, so the repair belongs to the roadmap's next revision. It would add one clause to each: the transform with values in an abelian group (1.3), and rank bounds for convolutions with linear-map coefficients (2.5). In the docstring it would read "five definitions" and say that 1.3 and 2.5 are stated as supplier sections.

## C03 — Untouched text: Scope and ownership, lines 751–752, says Parseval and the convolution theorem are absent from the pinned libraries

The sentence "Parseval's identity and the convolution theorem for `ZMod.dft` are not in the pinned libraries" is out of date at the current pin. The pinned Tau Ceti proves both, in `TauCeti/Analysis/Fourier/ZMod.lean`: `ZMod.sum_inner_dft_dft` and `ZMod.sum_norm_sq_dft` (1.1), and `ZMod.dft_addRingConvolution` (1.2). A separate pull request would drop the sentence. It would also name these declarations on *In Tau Ceti:* lines under 1.1 and 1.2, keeping the items, and do the same for the other completed items whose declarations the generated status file lists.

## Questions for the author

- Is there a published statement of the bounds of §2.5? For example, a lower bound on the rank of the block Toeplitz matrix of a polynomial matrix by `T` times its normal rank, or the upper bound by the ranks of the frequency responses for non-cyclic times. A locator would settle the scope question below. I searched the literature on block Toeplitz matrices and minimal indices of polynomial matrices and found no such statement.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.3 `ζ^N = 1`; reading for `N = 2^b` | `N = 1`; `N = 4`; `A = ℤ/7`, `N = 6`, `ζ = 3` | `Φ_1 = X − 1` forces `ζ = 1`; `Φ_4 = X² + 1`, so `ζ² = −1`; `Φ_6(3) = 7 ≡ 0`, `3⁶ = 729 ≡ 1` | true | none |
| 1.3(i) orthogonality | `ℤ/7`, `N = 6`, `ζ = 3`, `a = 1, 2, 3`; `ζ = −1` on `ℤ`, `N = 6`, `a = 2` | `1+3+2+6+4+5 = 21 ≡ 0`; `1+2+4+1+2+4 = 14 ≡ 0`; `1+6+1+6+1+6 = 21 ≡ 0`; `Φ_6(−1) = 3`, sum `6 ≠ 0` | true; `Φ_N(ζ) = 0` needed, as the Check says | none |
| 1.3(ii) inversion, injectivity, bijectivity | `N = 2`, `ζ = −1` on `ℤ`, `ℤ/4`, `ℤ/2`; `N = 1` | `ℤ`: square `(2x₀, 2x₁)`, image the equal-parity pairs; `ℤ/4`: constant `2` ↦ `(4, 0) = 0`; `ℤ/2`: `1 ↦ 0`; `N = 1`: identity | both iffs true in both directions | none |
| 1.3(iii) groups of exponent dividing `N`; FourierDeligneTransform §0.2 | `Γ = (ℤ/2)²`, `N = 2`, `ζ = −1`; `Λ = ℤ/7`, `p = 3`, `ψ(1) = 2` | `χ = g₁`: `1+1−1−1 = 0`; composite `4 = |Γ|`; FourierDeligneTransform's Check `17 ≡ 3 = |W| t(−2)` gives `𝔉_(ψ⁻¹)∘𝔉_ψ = 3` | true; `ℤ/p`, `ζ = 1` satisfies `Φ_p(1) = p = 0` with `ψ(1) − 1 = 0` a non-unit | none |
| 1.3(iv) `ZMod.dft` | `ζ = exp(−2πi/N)` against `ZMod.dft_apply` at the pin | `ζ^((zt).val) = exp(−2πi zt/N) = stdAddChar(−(zt))`; `dftEnd ζ⁻¹ x z = dftEnd ζ x (−z)` | same transform and sign | none |
| `opConv` definition | `f = (1, 1)`, `δ = (0, 1)`, `T = 2`, `N = 3`; `f = (1, −1)`, `δ = (0, 2)`, `T = 4`, `N = 6` | in a probe: `(a, a+b, b)`; `(x₀, x₁, x₂−x₀, x₃−x₁, −x₂, −x₃)`, the product with `1 − s²` | multiplication by `A`, as stated | none |
| 2.5(i) bound at a point | Check at `λ = 1`; `T = 0`; empty index set; `λ = 0` with a unique zero delay | rank `2 ≥ 2·1` (`A(1) = 2`); `0 ≤ 0`; `0 ≤ 0`; `A(0) = f_j`, since `0⁰ = 1` and `0^δ = 0` for `δ > 0` | true (`T ≥ 1` and `T ≤ N` are not needed) | none |
| 2.5(i) the rank `ρ` over `K(s)` | `𝔽_p`, `A = s^p − s`; `K` infinite | `A(λ) = 0` for all `λ ∈ 𝔽_p`, `ρ = 1`, rank `T`, so `T ≤ T`; a nonzero minor is nonzero at some `λ` | true | none |
| 2.5(ii) bound by the transform | Check `N = 6`, `v = −1`; characteristic 2, `N = 2`, `v = 1`, `A = 1 + s`, `T = 1`; cyclic `N = T = 2`, `A = 1 − s` | `4 > 0`, excluded by `Φ_6(−1) = 3`; `1 > 0`, excluded because `N = 0` in `K`; cyclic rank `1 ≤ 0 + 1` (`R = 0, 2`) | true; both hypotheses needed | none |
| 2.5 Check: cyclic times break (i) | `f = (1, −1)`, `δ = (0, 1)`, `N = T = 2`, `λ = 0` | map `(x₀ − x₁, x₁ − x₀)`, rank `1 < 2 = T·dim A(0)(K)` | Check true | none |
| 2.5(iii) finite length | the route over a commutative ring; `Z = ℤ/4`, `N = 2`, `v = −1` | change of basis unitriangular, length additive; `2·2 = 0` makes `dftEnd` non-injective, so the replacement hypothesis is needed | true | none |
| 2.5(iv) bound by values | `A = 1 + s`, `T = 2`, three points including `−1`; `v = ζ·id` | `0 + 1 + 1 = 2 ≥ 2`; `R(z) = Σ_i ζ^(zδ_i) f_i = A(ζ^z)` | true | none |
| 2.5(v) ConvolutionLayersAdjointsAndSpectra §2.1 | `n′ = 1`, `K[p] = Σ_(δ_i ≡ −p) f_i`; `X = Z = ℂ` | `P(u) = Σ_p K[p] e(up/N) = Σ_i e(−uδ_i/N) f_i = R(u)`; `c(m) = Σ_(δ_i ≡ m) f_i`, `R = ĉ` | equality; it is the circulant of 2.1 | none |
| Lean `dftEnd_dftEnd` against the README | `#check @`; `N = 1`; `A = 0` | five conjuncts = `ζ^N = 1`, (i), (ii); `ZMod 1`: identity and `1 • x`; `End 0` is the zero ring, all trivial | agrees | none |
| Lean 2.5(i), 2.5(ii) against the README | `#check @`; `c = 0`, `δ i = 0` | binders: field, finite dimension, `T + δ i ≤ N`, `(N : K) ≠ 0`, `aeval v (cyclotomic N K) = 0`, intertwining, `U.map u ≤ U`; Lean's `0 ^ 0 = 1` | same generality | none |
| 1.2 (sampled) | `N = 2`, `(1, 1)`; `N = 4`, `(1, 2, 0, 0)` | `(2, 2)^ = (4, 0) = (2, 0)²`; `(1, 4, 4, 0)^(1) = −3 − 4i = (1 − 2i)²` | untouched, true | none |
| Headline: circulant (2.1, 2.2, 2.3, sampled) | `N = 2`, `(a, b)`; `N = 4`, `(1, 2, 0, 0)`; `M = E₁₁` | rows `(a+b, a+b)`, `(a−b, b−a)` on both sides; `det = 3·5·(−1) = −15 = 1 − 2⁴`; `MP ≠ PM` | untouched, true | none |
| 2.4 (sampled) | `single a 1 · single b 1`; `single 0 1` | `circulant δ_a · circulant δ_b = circulant δ_(a+b)`; `circulant δ₀ = 1` | untouched, true | none |
| Headline: uncertainty (3.1–3.3, sampled) | `N = 6`, `1_{0,3}`; `N = 4`, `1_{0,2}`; `p = 5`, `δ₀ − δ₁` | `f̂ = (2,0,2,0,2,0)`, `2·3 = 6`; `2 + 2 = 4 < 5`; `2 + 4 = 6 = p + 1` | untouched, true | none |
| Headline: stability (4.1, 4.2, sampled) | `h ≡ 1`, `x ≡ 1`; `h = δ₀ − δ₁`, `x = (−1)^m` | convolution diverges, `h ∉ ℓ¹`; output `2(−1)^n`, gain `2 = Σ|h|` | untouched, true | none |
| 5.1 (sampled) | `sinc²`, `T = 1`, `ξ = 0.3` | `Σ_k (1 − |0.3 + k|)₊ = 0.7 + 0.3 = 1`; samples `δ_(n0)` give `1` | untouched, true | none |
| Headline: sampling (6.1, 6.2, sampled) | `B = 1/2`, `f = sinc` | `𝓕⁻ 1_[−1/2, 1/2] = sinc`; `Σ|f(n)|² = 1 = 1·∫ sinc²`; the series is its `n = 0` term | untouched, true | none |
| 6.5 (sampled) | `B = 1`, `T = 0.4` | cut-off `1/T − B = 1.5 > B`; `2BT = 0.8 < 1` | untouched, true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | FourierDeligneTransform §0.1 | yes, on main | yes: nondegenerate means `ψ(1) − 1` is a unit, and `Φ_p(ψ(1)) = 0` is stated there | comparison, not a need |
| 1.3 | FourierDeligneTransform §0.2 | yes, on main | yes: `𝔉_ψ t(w′) = Σ_w t(w) ψ_k(w′(w))`, inversion `|W|·t(−w)`, `𝔉_(ψ⁻¹) t = (𝔉_ψ t)∘[−1]` | comparison, for `k = 𝔽_p` |
| 2.5 | ConvolutionLayersAdjointsAndSpectra §2.1 | yes, on main | yes: `M(1 ⊗ F) = (1 ⊗ F)·blockDiagonal(P(u, v))` for real cross-correlation kernels; with `n′ = 1` its `P(u)` is `R(u)` | comparison, not a need |

- Source locators: the change adds none. §§1.3 and 2.5 cite no source and derive their statements in their routes, each step of which I checked. The 13 other targets of the seeded sample lie in untouched, unaffected text, and only their Checks were recomputed.
- Library declarations opened at the pin, 14: `Polynomial.cyclotomic.dvd_X_pow_sub_one` and `Polynomial.X_pow_sub_one_mul_prod_cyclotomic_eq_X_pow_sub_one_of_dvd` (`RingTheory/Polynomial/Cyclotomic/Basic.lean`); `IsPrimitiveRoot.isRoot_cyclotomic` (`Cyclotomic/Roots.lean`); `IsPrimitiveRoot.geom_sum_eq_zero` (`RootsOfUnity/PrimitiveRoots.lean`); `ZMod.dft` and `ZMod.dft_dft` (`Analysis/Fourier/ZMod.lean`); `LinearMap.finrank_range_add_finrank_ker`; `Module.length_eq_add_of_exact` (`RingTheory/Length.lean`); `Polynomial.card_roots'`; `Polynomial.eq_zero_of_degree_lt_of_eval_finset_eq_zero` (`LinearAlgebra/Lagrange.lean`, domain coefficients, so it is used coordinatewise over `K`); `AddChar.sum_eq_ite` (domains only); and in Tau Ceti, `ZMod.sum_inner_dft_dft`, `ZMod.sum_norm_sq_dft` and `ZMod.dft_addRingConvolution`.
- Duplication: I found no transform with values in an abelian group twisted by an endomorphism, and no rank bound for convolutions with operator coefficients, in Mathlib or Tau Ceti at the pins (searched cyclotomic evaluations, `AddChar` sums, Toeplitz) or in the roadmaps on main and open (searched root-of-unity transforms, block Toeplitz or circulant, operator coefficients).
- Cross-roadmap citations resolved: 3 on main (FourierDeligneTransform §§0.1, 0.2; ConvolutionLayersAdjointsAndSpectra §2.1). I also read the consumer's use of §§1.3 and 2.5 (SamplingFromExpandingNets 4.19, 4.20 and its Dependencies), which is comparison only.
- Downstream use: SamplingFromExpandingNets 4.20, compared with 2.5, has 5 clauses: operator-coefficient convolution with delays → `opConv` (2.5); twisted response `tuned(z)` → `R(z)`, with `u(N/2) = −1` for `N = 2^b` matching `Φ_N(v) = 0` (2.5(ii)); injective transform → 1.3(ii), `N` invertible; triangular bound for a unique zero delay → 2.5(i) at `λ = 0`; dimension → Mathlib `Module.finrank`. The roadmap's own headlines (circulant, uncertainty, stability, sampling) are untouched, and no clause of theirs changes.
- Elaboration: `Suggested.lean` gives 20 `sorry` warnings and nothing else. I ran `#check @` on the five new declarations; their types match the README and no binder is lost. In a probe, `opConv` agrees with the λ = 1 Check and the `N = 6` Check, and `dftEnd` with the first coordinate of the `N = 2` Check (the second coordinate, `(−1)^[1] x₁ = −x₁`, by hand). In the one-tactic probe, `simp`, `simp_all`, `aesop` and `omega` close none of the new theorems.
- Automatic checks: all passed at this head. My runs: dependency check `depcheck: 153 roadmaps, 790 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 85cdec696334`. My run of the full gate found no supplier gap and nothing else in this folder; its only complaint concerns the three files of `TauCetiRoadmap/SamplingFromExpandingNets/`, the pull request's own new roadmap, which it read as changes outside the folder; that is not a defect. Main and the merge base agree on this folder. #6810 also touches this roadmap, merges cleanly, and leaves the README as on main.
- The previous review raised no finding. Its one format note (a sentence on StructuredBlockOperators in the scope section) concerns untouched text and is not repeated. Filed text: none found.

Overlap check: read ExponentialRieszBasesAndKadec, FastAndNonequispacedFourierTransforms, FourierTransformPositivityInversionAndClassicalPairs and PowerSpectraAndWienerKhinchin (open and on main; the third list is empty). Nothing is shared with §§1.3 and 2.5. FourierDeligneTransform §0.2 owns the finite-field transform, which 1.3(iii) compares with and does not restate. ConvolutionLayersAdjointsAndSpectra §2.1 owns the block diagonalisation of real circular convolution layers, which 2.5(v) compares with.

Source independence: changed passages only. I compared 7 passages (the statements, routes and Checks of §§1.3 and 2.5, and the five new docstrings). They cite no source, and against the two roadmap texts they name (FourierDeligneTransform §§0.1–0.2, ConvolutionLayersAdjointsAndSpectra §2.1) they share formulas only. The largest share of the README's locators is still vkg2014, about half; the change adds no locator. Contents were not compared, since the change adds, removes and reorders no layer.

Research link: Layer 3 states Tao's uncertainty principle for cyclic groups of prime order (Tao, 2005), with its converse, and the Donoho–Stark inequality (1989). Layer 6 is the Shannon sampling theory that Unser's survey (2000) starts from. The added §§1.3 and 2.5 are classical forms of SamplingFromExpandingNets §§4.19–4.20, on the route to its sampling theorem. This rests on the README's references and the consumer's README.

Scope: POSSIBLY OUT OF SCOPE — published mathematics, for what the change adds: the rank bounds of §2.5 cite no source, and I found no refereed statement of them (searched block Toeplitz and polynomial-matrix rank literature); the consumer's analogue rests on the OpenAI collection, machine-written and not refereed; no maintainers' decision covers this roadmap. The roadmap's own headlines are refereed: Tao, Math. Res. Lett. 12 (2005); Vetterli–Kovačević–Goyal, Cambridge University Press (2014); Unser, Proc. IEEE 88 (2000); §1.3 extends Pollard, Math. Comp. 25 (1971).

## Not verifiable

- The 13 sampled targets outside the change were not reread at their locators (no source text is in the cache for this roadmap); only their Checks were recomputed.
- The consumer's locator in the OpenAI collection (SAM/Fourier.lean, SAM/Lead.lean) was not opened; it is the consumer's citation, not this roadmap's.
- I did not run the targeted `lake build`; I elaborated the file with `lake env lean`, and the automatic targeted build passed at this head.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Scope: §2.5 (rank bounds for convolutions with operator coefficients) cites no source, and I found no refereed statement of it. SamplingFromExpandingNets, the consumer, names §§1.3 and 2.5 "for comparison only" (its README, line 1255), and its routes are complete without them.
- The generated status file of this roadmap records all six layers as done. This addition reopens it with two new targets (1.3, 2.5) and five `Suggested.lean` declarations stated with `sorry`.
- Venues verified on publisher, DOI or arXiv pages: Tao, Math. Res. Lett. 12 (2005); Vetterli–Kovačević–Goyal, Cambridge University Press (2014); Unser, Proc. IEEE 88 (2000); Pollard, Math. Comp. 25 (1971), which §1.3's transform extends but does not cite.

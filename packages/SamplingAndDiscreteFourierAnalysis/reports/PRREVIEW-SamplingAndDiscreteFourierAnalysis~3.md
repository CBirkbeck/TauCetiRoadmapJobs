# Review of SamplingAndDiscreteFourierAnalysis (pull request #9158 at 095dbb5)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 201 changed lines since `85cdec6`. Possibly out of scope: the rank bounds of the added §2.5 cite no source, and I found no refereed statement of them; a maintainer has ruled this pull request in scope. Accepted, with no finding: the head is the one the previous review read, and I recomputed every statement, route and Check of the two added sections (§1.3, the transform with values in an abelian group; §2.5, rank bounds for convolutions with linear-map coefficients), elaborated their five Lean declarations and resolved their three cross-roadmap comparisons again, and found nothing false. The three small corrections of the previous review stand unchanged (one on untouched text), none blocking; there are no format notes. Two points are left for the human reviewers.

## C01 — The Dependencies of Layers 1 and 2 do not record what the added sections need

A reader who schedules Layer 2 from its Dependencies paragraph misses that it now rests on 1.3: the paragraph says "Layer 1 (1.1, 1.2)" (line 359), while the *Needs:* line of 2.5 (line 347) begins with 1.3. Layer 1's Dependencies (lines 182–184) likewise omit the cyclotomic declarations of 1.3's *Needs:* line, and Layer 2's omit `LinearMap.pi`, `Submodule.pi`, `Module.length_eq_add_of_exact`, `Polynomial.card_roots'` and the other declarations of 2.5's. A supplier addition may append a sentence at the end of each paragraph, for example "1.3 needs Mathlib `Polynomial.cyclotomic`, `Polynomial.aeval`, `Polynomial.cyclotomic.dvd_X_pow_sub_one` and `Polynomial.X_pow_sub_one_mul_prod_cyclotomic_eq_X_pow_sub_one_of_dvd`." for Layer 1 and "2.5 needs 1.3 and the Mathlib declarations of its *Needs:* line." for Layer 2.

## C02 — The roadmap's descriptions of itself do not mention 1.3 and 2.5, and the module docstring miscounts

The Summary's guide to the layers (lines 39–42) and the list of owned targets under Scope and ownership (lines 739–745) describe Layers 1 and 2 without the two new sections, and the module docstring of `Suggested.lean` says the file states the headline theorems "together with the three definitions they need", while it now has five definitions (`dftEnd` and `opConv` added) and three theorems that are not headlines. The rules for a supplier addition keep these old lines as they are, so the repair belongs to the roadmap's next revision: one clause in each place naming the transform with values in an abelian group (1.3) and the rank bounds for convolutions with linear-map coefficients (2.5), and "five definitions" in the docstring.

## C03 — Untouched text: Scope and ownership, lines 751–752, says Parseval and the convolution theorem are absent from the pinned libraries

The sentence "Parseval's identity and the convolution theorem for `ZMod.dft` are not in the pinned libraries" is out of date: the pinned Tau Ceti has `ZMod.sum_inner_dft_dft`, `ZMod.sum_norm_sq_dft` and `ZMod.dft_addRingConvolution` in `TauCeti/Analysis/Fourier/ZMod.lean`. A separate pull request would drop the sentence and name these declarations on *In Tau Ceti:* lines under 1.1 and 1.2, keeping both items.

## Questions for the author

- Is there a published statement of the bounds of §2.5, for instance the lower bound `T · ρ` for the rank of the finite block Toeplitz matrix of a polynomial matrix of normal rank `ρ`, or the upper bound by the ranks of the frequency responses for non-cyclic times? A locator would settle the scope question below; I found none in the roadmap's references or in the roadmaps that the section compares itself with.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.3 `ζ^N = 1`; `N = 2^b` reading | `N = 1`; `N = 4`; `ℤ/7`, `N = 6`, `ζ = 3` | `Φ_1 = X − 1` gives `ζ = 1`; `Φ_4 = X² + 1` gives `ζ² = −1`; `Φ_6(3) = 7 ≡ 0`, `3⁶ = 729 ≡ 1` | true | none |
| 1.3(i) orthogonality | `ℤ/7`, `N = 6`, `ζ = 3`, `a = 1, 2, 3`; `ζ = −1` on `ℤ`, `N = 6`, `a = 2` | `21 ≡ 0`; `1+2+4+1+2+4 = 14 ≡ 0`; `1+6+1+6+1+6 = 21 ≡ 0`; `Φ_6(−1) = 3`, sum `6 ≠ 0` | true; the Check's counterexample holds | none |
| 1.3(i) route | `N = 6`, `a = 4`: `k = 2`, `d = 3`, `o = 2` | `Ψ = 1 + X² + X⁴ = Φ_3 Φ_6`; divisors of 6 not dividing 2 are 3, 6 | `Φ_N` divides `Ψ` | none |
| 1.3(ii) inversion, both iffs | `N = 2`, `ζ = −1` on `ℤ`, `ℤ/4`, `ℤ/2`; `N = 1` | `ℤ`: square `(2x₀, 2x₁)`, image the equal-parity pairs; `ℤ/4`: constant `2 ↦ (4, 0) = 0`; `ℤ/2`: `1 ↦ (2, 0) = 0`; `N = 1`: identity | true in both directions | none |
| 1.3(iii) exponent dividing `N`; FourierDeligneTransform §0.2 | `Γ = (ℤ/2)²`, `ζ = −1`; `Λ = ℤ/7`, `p = 3`, `ψ(1) = 2` | `1+1−1−1 = 0`, composite `4 = |Γ|`; `Φ_3(2) = 7 ≡ 0`; second map after first gives `|W| t(w)` from `|W| t(−w)` and `[−1]` | true; `ℤ/p`, `ζ = 1`: `Φ_p(1) = p = 0`, `ψ(1) − 1 = 0` not a unit | none |
| 1.3(iv) `ZMod.dft` | `ζ = exp(−2πi/N)` against `ZMod.dft_apply`; `N = 1, 2` | kernel `stdAddChar(−(jk)) = exp(−2πi jk/N) = ζ^(jk)`; `ζ = 1`, `−1` are roots of `Φ_1`, `Φ_2` | same transform, same sign | none |
| `opConv` | `f = (1, 1)`, `δ = (0, 1)`, `T = 2`, `N = 3`; `f = (1, −1)`, `δ = (0, 2)`, `T = 4`, `N = 6` | proved in a probe: `(x₀, x₀+x₁, x₁)`; `(x₀, x₁, x₂−x₀, x₃−x₁, −x₂, −x₃)` | multiplication by `A` | none |
| 2.5(i) bound at a point | `λ = 1` Check; `λ = 0`, unique zero delay; empty index set | rank `2 ≥ 2 · 1`; `A(0) = f_j` (`0⁰ = 1`); `0 ≤ 0`, and `T ≤ N` is then the standing bound | true | none |
| 2.5(i) rank `ρ` over `K(s)` | `𝔽_p`, `A = s^p − s` | `A(λ) = 0` for all `λ`, `ρ = 1`, `dim C(K^T) = T ≥ T · 1` | true | none |
| 2.5(ii) bound by the transform | `N = 6`, `v = u = −1`, `A = 1 − s²`, `T = 4`; characteristic 2, `N = 2`, `v = 1`, `A = 1 + s`, `T = 1` | `4 > 0 = Σ dim R(z)`, excluded by `Φ_6(−1) = 3`; `1 > 0`, excluded by `N = 0` in `K` | true; both hypotheses needed | none |
| 2.5 Check, cyclic times | `f = (1, −1)`, `δ = (0, 1)`, `N = T = 2`, `λ = 0` | map `(x₀ − x₁, x₁ − x₀)`, rank `1 < 2`; cyclic (ii): `R(0) = 0`, `R(1) = 2`, `1 ≤ 1` | Check true | none |
| 2.5(iii) finite length | `Z = ℤ/4`, `N = 2`, `v = −1` | `2 · 2 = 0`, constant `2` has transform `0`: the torsion hypothesis is needed; change of variable has entries `C(r, j) λ^j` in the ring | true | none |
| 2.5(iv) bound by values | `A = 1 + s`, `T = 2`, points `−1, 0, 1` | `0 + 1 + 1 = 2 = dim C(K²)`; `v = ζ · id` gives `R(z) = A(ζ^z)` | true | none |
| 2.5(v) ConvolutionLayersAdjointsAndSpectra §2.1 | `n′ = 1`, kernel at `p` the sum of `f_i` with `δ_i ≡ −p` | `P(u) = Σ_p K[p] e(up/N) = Σ_i e(−uδ_i/N) f_i = R(u)` for `v = exp(−2πi/N)` | equality of ranks | none |
| Lean `dftEnd_dftEnd` against 1.3 | `#check @`; `N = 1` | five conjuncts: `ζ^N = 1`, (i) for `a ≠ 0` in `ZMod N`, both composites `N • x`, two iffs; `N − 1 = 0` gives `ζ⁰ = 1` | agrees | none |
| Lean 2.5(i), 2.5(ii) against the README | `#check @` | binders: field, both finite dimensions, `1 ≤ T`, `T ≤ N`, `T + δ i ≤ N`, `(N : K) ≠ 0`, `aeval v (cyclotomic N K) = 0`, intertwining, `U.map u ≤ U` | same generality, none lost | none |
| 1.2 (cited by the changed text's layer; sampled) | `N = 4`, `Φ = (1, 2, 0, 0)` | `Φ ⋆ Φ = (1, 4, 4, 0)`, transform at 1: `1 − 4i − 4 = −3 − 4i = (1 − 2i)²` | untouched, true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | FourierDeligneTransform §0.1 | yes, on main | yes: nondegenerate means `ψ(1) − 1` a unit; `Φ_p(ψ(1)) = 0` is stated | comparison, not a need |
| 1.3 | FourierDeligneTransform §0.2 | yes, on main | yes: `𝔉_ψ`, inversion `|W| · t(−w)`, `𝔉_(ψ⁻¹) t = (𝔉_ψ t) ∘ [−1]` | comparison, for `k = 𝔽_p` |
| 2.5 | ConvolutionLayersAdjointsAndSpectra §2.1 | yes, on main | yes: `M · (1 ⊗ F) = (1 ⊗ F) · blockDiagonal(P(u, v))` for real kernels | comparison, not a need |

- Previous review: no finding to repair; the head is unchanged, and its three small corrections were checked against the text again and stand (C01–C03).
- Source locators: the change adds none; §§1.3 and 2.5 cite no source and derive their statements in their routes, every step of which I recomputed. The 13 sampled targets outside the change lie in untouched, unaffected text.
- Library declarations opened at the pin, 13: `Polynomial.cyclotomic.dvd_X_pow_sub_one`, `Polynomial.X_pow_sub_one_mul_prod_cyclotomic_eq_X_pow_sub_one_of_dvd` (product over `n.divisors \ d.divisors`), `IsPrimitiveRoot.isRoot_cyclotomic`, `IsPrimitiveRoot.geom_sum_eq_zero`, `ZMod.dft_apply`, `ZMod.dft_dft`, `ZMod.stdAddChar`, `LinearMap.finrank_range_add_finrank_ker`, `Module.length_eq_add_of_exact`, `Polynomial.card_roots'`, `Polynomial.eq_zero_of_degree_lt_of_eval_finset_eq_zero`; Tau Ceti `ZMod.sum_inner_dft_dft`, `ZMod.dft_addRingConvolution`.
- Duplication: no transform twisted by an endomorphism of an abelian group and no rank bound for convolutions with linear-map coefficients in Mathlib or Tau Ceti at the pins (Tau Ceti's `Submodule.sum_addChar_dotProduct` is the domain-valued character sum, neither containing nor contained in 1.3), nor in the roadmaps on main or open (searched root-of-unity transforms over rings, block Toeplitz, operator coefficients, cyclotomic endomorphisms).
- Downstream use: SamplingFromExpandingNets 4.19–4.20 (comparison), 5 clauses: operator convolution with delays → `opConv` (2.5); twisted response → `R(z)` (2.5(ii)); injective transform → 1.3(ii); triangular bound → 2.5(i) at `λ = 0`; dimension → Mathlib `Module.finrank`.
- Elaboration: `Suggested.lean` gives 20 `sorry` warnings and nothing else; `simp`, `simp_all` and `aesop` close none of the new theorems.
- Automatic checks: all passed at this head. My runs: `depcheck: 158 roadmaps, 817 edges, 0 problem(s)`; `sections: 0 finding(s) against 85cdec696334`; no supplier gap. The full run's only complaint is that the three files of the pull request's own new roadmap, SamplingFromExpandingNets, lie outside this folder, which is no defect. Another open pull request (#6810) touches this roadmap and merges cleanly.
- Pull request's text: for this folder it states the two sections, their layers, the five declarations and that nothing else changes; the head agrees. Filed text: none found.

Overlap check: read ExponentialRieszBasesAndKadec, FastAndNonequispacedFourierTransforms, FourierTransformPositivityInversionAndClassicalPairs, PowerSpectraAndWienerKhinchin (the third list is empty); nothing shared with §§1.3 and 2.5. FourierDeligneTransform §0.2 owns the finite-field transform and ConvolutionLayersAdjointsAndSpectra §2.1 the block diagonalisation; both are compared, not restated.

Source independence: changed passages only; 7 passages compared (statements, routes and Checks of §§1.3 and 2.5, the five docstrings) with the 2 roadmap texts they name, formulas only shared; largest share vkg2014, about half of the locators, none added; contents not compared, no layer added, removed or reordered.

Research link: Layer 3 states Tao's uncertainty principle for prime order (Tao, 2005) and Donoho–Stark (1989); Layer 6 is the Shannon sampling theory of Unser's survey (2000). The added §§1.3 and 2.5 are the classical forms of SamplingFromExpandingNets 4.19–4.20, on the way to its sampling theorem. Rests on the README's references and the consumer's README.

Scope: POSSIBLY OUT OF SCOPE — published mathematics, for what the change adds: §2.5's rank bounds cite no source and I found no refereed statement; the consumer's analogue rests on the OpenAI collection's formal library, which carries the form for flags, not this classical one, so decision 1 does not plainly cover it. A maintainer has ruled this pull request in scope. The roadmap's headlines are refereed: Tao, Math. Res. Lett. 12 (2005); Vetterli–Kovačević–Goyal, Cambridge University Press (2014); Unser, Proc. IEEE 88 (2000), venues as the previous review verified them.

## Not verifiable

- The 13 sampled targets outside the change were not reread at their locators: no source text of this roadmap is held, and they lie in untouched, unaffected text.
- The consumer's locator in the OpenAI formal library (SAM/Fourier.lean) was not opened; whether that library also carries the vector-space form of §2.5 is therefore not known.
- The targeted build was not rerun by me; I elaborated the file directly, and the automatic targeted build passed at this head.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Scope: §2.5 cites no source and I found no refereed statement of its bounds; SamplingFromExpandingNets names §§1.3 and 2.5 "for comparison only" (its README, line 1255), its routes being complete without them.
- The generated status file records all six layers of this roadmap as done; the addition reopens it with two targets (1.3, 2.5) and five `Suggested.lean` declarations, three with `sorry`.

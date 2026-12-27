# Review of AdvancedTauberianTheory (pull request #9553 at ec24639)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated result was recomputed by hand (moment sign, Abelian majorant, both halves of `c = m(p)`, the saddle and price in the three regimes, the two model families) and the file elaborates with `sorry` as its only warning. There are two small corrections and two format notes, none blocking. The one source, Bingham–Goldie–Teugels, could not be read legally, so its seven locators are unverified and are left to the human reviewers.

## C01 — Four declarations of `Suggested.lean` ask an implementer for nothing new: one unfolds a definition and two compute explicit models

`tilted_eq_integral` (`TauCetiRoadmap/AdvancedTauberianTheory/Suggested.lean`, line 212) is closed in the file by one `simp only` with `TauCeti.laplaceTransform_apply`: it restates the definition of `tilted`. `power_pair` (line 169) and `mass_model` (line 248) evaluate an explicit kernel and an explicit density; they mirror the worked models at the end of §3.3 and §4.3 and are witnesses that `Data` and `ScaleData` are satisfiable, not headline theorems. A reader who takes the file as the acceptance test counts them with Drasin–Shea and the three equivalences.

The smallest repair is a word in each docstring saying that it is a sanity check on the definitions (sign convention; non-vacuity of `Data`; non-vacuity of `ScaleData` in each regime). They need not be removed.

## C02 — The last sentence of the reference entry does not say whose Sections 2.2 and 3 it means

In `## References` (README line 514): "Sections 2.2 and 3 give alternative proofs of the moment identification and rigidity steps." It follows a list of the book's theorem numbers, so it reads as the book's Sections 2.2 and 3, but the moment identification and the rigidity step are this roadmap's §2.2 and Layer 3. Say which: for instance "§2.2 and Layer 3 of this roadmap prove the moment identification and the rigidity step by routes other than the book's."

## N01 — Mathematics is written in TeX throughout the README

Inline `$…$`, display `$$…$$`, `\frac`, `\int`, `\mathbb`, `\tag` occur from the Summary to §4.3 (several hundred places). The house style is Unicode with ASCII in code spans, and an indented code block for a display; the content need not change.

## N02 — Process words and a commit hash in the text; two docstrings state no mathematics

"The prototype proves" (§1.1, §4.1), "Prototypes use short names in a local namespace" (Conventions), "copied in the prototype" (supplier contracts) and "at a174bcad3" (module docstring of `Suggested.lean`) describe how the files were made, not the mathematics. The docstrings of `IsRegularlyVarying` and `massFunction` read only "Supplier copy."; one clause each stating the predicate and the mass `μ [0, x]` would let them be read alone.

## Questions for the author

- §3.3 attributes `drasin_shea`, with the alternative `BD f ∨ LowerDilation k` and with `Cut f` (zero near the origin), to [BGT, Theorem 5.2.1]. Does the book's statement carry the kernel alternative and exactly this condition at the origin, or is the kernel alternative the roadmap's own reduction (it does follow: commutativity gives `(k⋆f)(xu) ≥ d (k⋆f)(x)`, and `k⋆f ~ c f` then gives bounded decrease of `f`)? If the latter, a clause in §3.3 saying so would keep the attribution exact. The book could not be read for this review.
- §2.3 says the route "adapts the smoothing in [BGT, pp. 269–271]". Are these the printed pages of the proof of Theorem 5.2.1? Not checked, for the same reason.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 sign of `moment` | `k = 1_[1,∞)`, `p > 0`; opposite sign | `∫_1^∞ u^{-p-1} du = 1/p`; with `u^{+p-1}` divergent | Check true, tests the sign | none |
| 1.1 `signed_strip` | `u = e^s`; `e^{h|s|} ≤ e^{hs}+e^{-hs}` | `m(p+r) = ∫ e^{-rs} e^{-ps} k(e^s) ds`; weight integral ≤ `|m|(p-h)+|m|(p+h)` | true | none |
| 1.1 `moment_strip` | `k ≥ 0`, `m(p) > 0` | `r ↦ e^{-rs}` strictly convex for `s ≠ 0`; `{s = 0}` Lebesgue-null | true | none |
| 1.2 `abelian` | `k = 0`; signed `k`; `y = x/u ≤ b` | ratio `0 = m(p)`; `|f(y)| ≤ C b^ε y^{p-ε} ≤ C' f(x) u^{-p} u^{ε}` since `f(x) x^{-p+ε} → ∞` | true; majorant `|k| u^{-p} max(u^{±ε})` integrable for `ε < h` | none |
| 1.2 Check | `k = u e^{-u}`, `f = x^{1/2} 1_[1,∞)` | `conv = x^{1/2} ∫_0^x u^{-1/2} e^{-u} du ≤ Γ(1/2) x^{1/2}`, positive on `(0,1)` | Check true | none |
| 2.1 `peaks` | `f = x^r`; `x^r log x`; `f = 1` off ℕ, `e^{-n}` on ℕ | ratios `1`; `log(xu)/log x → 1`; third has no one-sided bound and no lower peak at `r = 0` | hypothesis `hb` is needed and present | none |
| 2.1 BD ⇔ lower bound | dyadic iteration | `f(y) ≥ d · (y/x)^{log₂ d} f(x)` | true for eventually positive `f` | none |
| 2.2 `identify`, `c ≥ m(p)` | lower peaks on `[1/n, n]` | `k⋆f(x_n) ≥ (1-ε) f(x_n) ∫_{1/n}^{n} k u^{-p} du/u` | true | none |
| 2.2 `identify`, `c ≤ m(p)` | `V = C e^{-rs} + ε e^{rs}` | `K*V ≤ max(m(p±r)) V`; `sup Q/V ≤ max(1, θ·sup)`, `θ < 1`, so `Q ≤ C e^{-rs}` | true; contradicts order witnesses | none |
| 2.2 `integrable_conv` | `Cut`, order | `f(y) ≤ C y^p (1 + y^{h/2})` on `(0,∞)`; integral ≤ `x^p (m(p) + x^{h/2} m(p+h/2))` | true | none |
| 2.3 `bounds` | `f ∈ RV_p` with `Cut`; `xu ∈ [a, b]` | `M ≤ C f(x) x^{-p+ε} y^{p-ε}` for large `x` | follows from 3.3 and Potter; route steps 1–5 read, signs of `M(r) ≷ c` consistent | none |
| 3.1 `rigid` | `H = e^{λs}` with `∫ K e^{-λy} = 1`, `λ ≠ 0` | violates `H ≤ C_ε e^{ε|s|}` for `ε < |λ|` | growth hypothesis excludes the only other positive solutions | none |
| 3.2 `profile` | limit `H ≡ 1` | `K*H_n(s) = [k⋆f/f](x_n e^s) · H_n(s)`; `∫ K/c = 1` by 2.2 | true, consistent with 3.3 | none |
| 3.3 `drasin_shea`, `LowerDilation` | `k = 1_[1,∞)`; `c u^{p-1} 1_[1,∞)` | `d = 1`; `d = min(1, 2^{p-1})`; `(k⋆f)(xu) ≥ d (k⋆f)(x)` | kernel alternative reduces to `BD f` | none |
| 3.3 `power_pair` | all real `p`, `c > 0` | `m(r) = c/(r-p+1)`, `m(p) = c`; `conv = c x^p (1 - 1/x)` | true | C01 |
| 3.3 Check | `k = 1_[1,∞)`, `f = x^p 1_[1,∞)` | `x^p ∫_1^x u^{-p-1} du = (x^p - 1)/p`; ratio → `1/p` | Check true | none |
| 4.1 `optimum` | `a = 2, 1/2, -1`, `B = z = 1` | `q = 1/2, 1/4, 1`; `H = 1/4, 1/4, -2`; `g(q) = Bq(1-1/a)η` in each regime; `H' = κ q^a` | true; Checks true | none |
| 4.1 `tilted_eq_integral` | `laplaceTransform μ t = ∫ e^{-ty}` | argument `-κ z t/φ(t)` gives `∫ e^{κ z t y/φ(t)}` | holds by unfolding | C01 |
| 4.2 `tilted_tendsto_iff_one` | `v = z^{1/(1-a)}` | `q(z) = z^{1/(1-a)} q(1)`, so `H(z) = v H(1)`; `r(vt)/r(t) → v^{1-a} = z` | true by bracketing and monotone `M` | none |
| 4.2 `concentrate` | tilt parameters `z ± h`, `0 < h < z` | rates `H(z±h) - H(z) ∓ h H'(z) - hε < 0` for small `h` | true | none |
| 4.3 `exponential_iff` | `z = B/|a|`; `μ = δ₀` (de Bruijn); bounded support (Kasahara) | `q = 1`, `H - κz = B, -B, -B`; both sides fail for `δ₀` (`0 ≠ -B`, `0 ≠ H(z)`); both fail for bounded support | iff consistent in the degenerate cases; positivity clause needed (`log 0 = 0`) and present | none |
| 4.3 `mass_model` | each regime | derivative of `exp(ηB x^{1/a})` is `(B/|a|) x^{1/a-1} exp(ηB x^{1/a})`; `U(0+) = 1` only for Kohlbecker; exponent `κsx + ηBx^{1/a} → -∞` | true | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | yes, on main | yes | definition of regular variation |
| 1.2 | StableLocalLimitTheorems §1.4 | yes, on main | yes | Potter for measurable functions; `LeftPower` carries measurability |
| 3.3 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | yes, on main | yes | the predicate in the conclusion |
| 4.1 | InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.4 | yes, on main | yes | predicate and `massFunction`; bodies identical to the copies |
| 4.3 | StableLocalLimitTheorems §1.4 | yes, on main | yes | `φ` measurable in `ScaleData` |

- Source locators checked against the text: 0 of 7 (see Not verifiable).
- Library declarations opened at the pin: 12, all present (`TauCeti.mellinConv`, `TauCeti.mellinConv_comm_of_pos`, `TauCeti.mellinConv_exp_neg_eq_convolution` in `TauCeti/Analysis/MellinTransform/Convolution.lean`; `TauCeti.laplaceTransform`, `TauCeti.laplaceTransform_apply` in `TauCeti/Analysis/CompletelyMonotone/Laplace/Representation.lean`; `ProbabilityTheory.iIndepFun_pi`, `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`, `ProbabilityTheory.HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun`, `MeasureTheory.Measure.sub_mem_nhds_zero_of_addHaar_pos` (generated by `to_additive`), `BoundedContinuousFunction.arzela_ascoli`, `Continuous.compMeasurePreservingLp`, `MeasureTheory.L1.dist_eq_integral_dist`). No regular-variation, Pólya-peak or exponential-Tauberian declaration in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 5 of 5 (table above). Dependency check: `depcheck: 180 roadmaps, 1073 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates; 16 `sorry` warnings and nothing else. One-tactic probe (`simp`, `rfl`) on a copy: none of the 16 closes. Elaborated signatures compared with the README: no lost binder; `metadata.toml` has `math.CA`, `core = true`.
- Downstream use: Drasin–Shea, 8 clauses: Mellin convolution → `TauCeti.mellinConv` via `conv`; moment → Mathlib `mellin` via `moment`; strip → `Strip`; cutoff and local bound → `Cut`; order → `OrderAtTop`; bounded decrease or kernel dilation → `BD`, `LowerDilation`; ratio limit → `Data`; regular variation → `IsRegularlyVarying` (InfinitelyDivisibleLawsAndTriangularArrays §6.1).
- Downstream use: exponential equivalences, 6 clauses: regime, signs → `Regime`, `Regime.sign`, `Regime.eta`; mass → `Regime.mass` (§6.4 `massFunction`); transform → `TauCeti.laplaceTransform` via `tilted`; scale → `ScaleData`; limit value → `saddle`, `price` (§4.1); one multiplier → `tilted_tendsto_iff_one`.
- Overlap check: read SecondOrderRegularVariation, DeHaanTheory, MellinTransformOnWeightedSpaces, InfinitelyDivisibleLawsAndTriangularArrays, StableLocalLimitTheorems, LargeDeviations; nothing shared (no roadmap on main or open states Drasin–Shea, Pólya peaks, Kohlbecker, Kasahara or de Bruijn; InfinitelyDivisibleLawsAndTriangularArrays lists Mercerian theorems as beyond its scope). The pull request changes nothing outside the folder.
- Filed text: none found.

Source independence: 0 passages compared with 1 source, its text not readable; largest share BGT, 7 of 7 locators; contents not compared with BGT (by theorem numbers the layers run 4.1, 2.5, 5.2, 4.12, not the book's order).
Research link: The Drasin–Shea Mercerian theorem and the Kohlbecker, Kasahara and de Bruijn exponential Tauberian theorems, as collected in Bingham–Goldie–Teugels (1987), Theorems 5.2.1, 4.12.1, 4.12.7, 4.12.9; the README places them beside LargeDeviations as logarithmic tail asymptotics. Rests on the README.
Scope: mainstream mathematics — headline targets are attributed to Bingham, Goldie, Teugels, Regular Variation, Cambridge University Press, 1987; publisher verified from the DOI's landing page on Cambridge Core; the theorem statements themselves were not readable. Field: classical analysis; no cited work is the pull request author's; lowest rung uses Tau Ceti's Mellin convolution and Laplace transform.

## Not verifiable

- [BGT, Theorems 2.5.2, 4.1.6, 4.12.1, 4.12.7, 4.12.9, 5.2.1 and pp. 269–271], which carry every sampled target (§§1.1–4.3): the book is behind the publisher's paywall, the operator's local texts do not hold it, and no open copy was found through the sources service. Theorem numbers, pages and hypotheses are unverified; the mathematics of each target was checked independently (table above).
- The route of §2.3 (smoothing, steps 1–5) was read for consistency of signs and inputs, not proved; its conclusion follows from §3.3 and Potter's bound.

## Source issues

- none

## For the human reviewers

- Not tested: the only source, Bingham–Goldie–Teugels (Cambridge University Press, 1987), could not be read; its seven locators, its wording and its table of contents were not compared with the README (References, README lines 511–515).

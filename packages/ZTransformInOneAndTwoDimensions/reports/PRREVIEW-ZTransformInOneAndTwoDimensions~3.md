# Review of ZTransformInOneAndTwoDimensions (pull request #9693 at 0c20a8e)
**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired and the repairs introduce no new defect. The complete-Reinhardt target of 5.2 is now stated for the interior of the set of absolute convergence, the realization theorem of 4.4 carries controllability, observability and an entrywise stability notion with their supplier sections, and the citation of 4.5 has its section signs. Two small corrections remain (the pull request's description is still written for the first head; the empty case of the 5.2 target) and one format note, none blocking. No source text could be read legally, so the locators the repair changed are left to the human reviewers.

## C01 — The pull request's description is still written for the first head.

It says the roadmap defers "`Matrix.IsSchurStable` to `LinearSystemsAndControl` §5.1"; the head cites LinearSystemsAndControl §5.6 (`IsSchurStableComplex`) and, since this repair, its §§1.1 and 2.1 (`IsControllable`, `IsObservable`). It does not say that this pull request adds that §5.6 to LinearSystemsAndControl, which a reader must know. It lists `TauCeti.rouche_add` and `TauCeti.polydisc` as used directly and a relation with a Mathlib `ProbabilityTheory.zTransform`; the head uses neither Rouché nor a Mathlib generating function (1.4 relates the transform to `TauCeti.Probability.pgf`). It names "Shanks, Huang, and Goodman" where the head proves Shanks, Huang and the Strintzis–DeCarlo slice test, and it calls the Schur–Cohn reduction part of this roadmap, which the head takes from RouthHurwitzAndStablePolynomials §§4.1 and 4.2.

## C02 — The complete-Reinhardt target of 5.2 does not say what happens when the interior is empty.

The target (README lines 512–515) says the interior of the set of absolute convergence of the delay series "is a complete Reinhardt domain". For `x(n₁, 0) = n₁!` on `n₁ ≥ 0` and `x = 0` elsewhere the series converges absolutely only on the line `w₁ = 0`, whose interior is empty, and a domain is usually nonempty. Every other case is fine: a nonempty interior contains the origin, is open, is closed under shrinking the moduli, and is connected. Would "is empty or a complete Reinhardt domain", or "is an open complete Reinhardt set", suit?

## N01 — Several repaired lines run well past the wrap width of the rest of the README.

For example the lines of 3.2, 4.2, 4.4, 4.5 and 7.1 that the repair rewrote (README lines 89, 315, 389, 427, 463, 621); rewrapping them changes nothing.

## Previous findings

- R01 — repaired: "the interior in `ℂ²` of the set where the delay power series … converges absolutely is a complete Reinhardt domain, and … its points with both coordinates nonzero equal the image of `interior (zROC2D x)`" (empty case: C02).
- R02 — repaired: "`(A, B)` controllable and `(A, C)` observable in the sense of LinearSystemsAndControl §§1.1 and 2.1 … `IsBIBOStable` of every entry of the Markov-parameter sequence of 4.3"; the `*Needs:*` line cites §§1.1, 2.1 and 5.6.
- R03 — repaired: "*Needs:* RouthHurwitzAndStablePolynomials §§4.1 and 4.2; …", and the same form in the Summary, the Conventions, 4.5 and the supplier contracts.
- C01 — repaired: `tsum_mul_tsum_of_summable_norm` and `convexOn_exp`, both found under those names in Mathlib at the pin.
- C02 — repaired: the Check now uses `δ₀`, whose accumulation, the unit step, diverges at `z = 1/2`.
- C03 — repaired: both convolution theorems conclude `DiscreteConvolution.AddConvolutionExists (LinearMap.mul ℂ ℂ) x y ∧ …`.
- C04 — repaired: 4.2 and 7.2 say that `a 0 ≠ 0` and `A(0, 0) ≠ 0` are kept as the natural setting and are not needed by the identities.
- C05 — repaired: "For `n ≥ 2`, there are `n − 1` such first-versus-last inequalities", with the case `n = 1` reduced to `|a_0| < a_1`.
- C06 — repaired: "the total `tsum` is `0` on `0 < ‖z‖ ≤ ‖a‖`".
- C07 — repaired: "Locators are to Oppenheim and Schafer for the one-dimensional theory, …".
- C08 — not repaired: the description is unchanged (C01 above).
- N01 — repaired: the local instance stands above the docstring of `eq_fourierCoeff_comp_toCircle`.
- N02 — repaired: the five sentences are gone or reworded ("the technical-report version of the Proceedings of the IEEE article"; "Jury (1964) §3.9").

## Verified sound

Notation: `δ_k` impulse at `k`, `u` unit step.

| statement | instances tried | left side | right side | result |
|---|---|---|---|---|
| 2.3 `hasZTransform_addRingConvolution` with existence | `u ⋆ u`, `z = 2`; `δ₁ ⋆ δ₁`, `z = 2` | finite sum `n + 1` at each `n ≥ 0`, transform `∑ (n+1) 2^(−n) = 4`; `1/4` | `2 · 2 = 4`; `(1/2)(1/2)` | agrees; existence: `∑_k ‖x k y(n−k)‖ ≤ ‖z‖ⁿ · sup · ∑ ‖x k‖‖z‖^(−k)` |
| 6.2 `has2DZTransform_addRingConvolution` with existence | `δ_(1,0) ⋆ δ_(0,1)`, `z = (2, 3)` | `δ_(1,1)`, transform `1/6` | `(1/2)(1/3)` | agrees |
| 5.2 complete Reinhardt target | `1/(n₁+1)²` on the axis `n₂ = 0`; `n₁!` on that axis; `x = 0` | interior `‖w₁‖ < 1`; ∅; `ℂ²` | nonzero-coordinate part `0 < ‖w₁‖ < 1, w₂ ≠ 0` = image of `interior (zROC2D x)`; ∅ = ∅; `(ℂ∖0)²` | agrees; ∅ case C02 |
| 4.4 realization theorem | `A = (2)`, `B = C = 1`; `A = diag(2, 1/2)`, `B = (0,1)ᵀ`, `C = (0,1)`; no states | `h = 2^(k−1)`, not summable; `h = (1/2)^(k−1)`, summable; `h = (D, 0, …)` | spectrum `{2}`; `{2, 1/2}` but reachable subspace is a line, excluded; empty spectrum | agrees; controllability is needed |
| 4.5 count of inequalities | `n = 1`, `F = a_0 + a_1 z`; `n = 2` | `a_0 + a_1 > 0`, `a_1 − a_0 > 0`; one inequality `\|a_0\| < a_2` | `\|a_0\| < a_1`; `n − 1 = 1`, row `2n − 3 = 1` | agrees |
| 2.2 Check on `1 < ‖z‖` | `δ₀`, `z = 1/2` | `x` converges, value `1` | accumulation `u`: `∑ 2ⁿ` diverges | Check separates the hypotheses |
| 3.2 Check, total sum | `aⁿ u(n)` at `0 < ‖z‖ ≤ ‖a‖` and at `0` | not summable, `tsum = 0`; `x 0 = 1` | README: `0` on `0 < ‖z‖ ≤ ‖a‖` | agrees |
| 7.2 remark on `A(0, 0) ≠ 0` | `A = w₁`; `A = w₁ − w₂` | zero at the origin; zero at `(1, 1)` | Huang face `A(0, 0) = 0`, slice `A(0, 1) = 0`; torus zero at `(1, 1)` | both equivalences hold without it, as the README says |

The rows for the untouched statements stand as in the previous review, of `38a87df`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | SamplingAndDiscreteFourierAnalysis §4.1 | yes, on main | yes | Bounded-input bounded-output stability of `h : ℤ → ℂ` and its summability criterion. |
| 4.4 | LinearSystemsAndControl §§1.1, 2.1 and 5.6 | yes: §§1.1, 2.1 on main, §5.6 added by this pull request | yes | `IsControllable A B` (reachable subspace `⊤`) and `IsObservable A C` (unobservable subspace `0`) over any field; `IsSchurStableComplex` for `Matrix n n ℂ`. |
| 4.5 | RouthHurwitzAndStablePolynomials §§4.1 and 4.2 | yes, at its open head | yes | `IsSchurStablePoly`, `conjReciprocal`, `schurCohnReduce`, `isSchurStablePoly_iff_schurCohnReduce`; that roadmap leaves the Jury table outside its scope. |
| 7.2 | SamplingAndDiscreteFourierAnalysis §4.1 | yes, on main | yes | The one-dimensional criterion `summable_norm_iff_bounded_convolution` (absolute summability iff every bounded input has an existing, bounded convolution), which 7.2 names as the model of its two-dimensional analogue. |

- Source locators checked against the text: 0; the sampled targets whose locators the change touched are 1.1, 1.2, 1.4, 2.4, 3.1, 3.3 and 4.2 (see Not verifiable).
- Library declarations opened at the pinned Mathlib: `DiscreteConvolution.AddConvolutionExists` (`Mathlib/Topology/Algebra/InfiniteSum/DiscreteConvolution.lean`), `tsum_mul_tsum_of_summable_norm` (`Mathlib/Analysis/Normed/Ring/InfiniteSum.lean`), `convexOn_exp` (`Mathlib/Analysis/Convex/SpecificFunctions/Basic.lean`).
- Cross-roadmap citations resolved: 4 `*Needs:*` citations of the changed sections (table).
- Elaboration: the targeted build of this head passed with `sorry` as its only warning, 50 warnings for 50 theorems. The two changed statements gain a conjunct that no single tactic closes (it needs the convergence hypotheses).
- Automatic checks: all passed, including the supplier-gap check. Dependency check: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 6a8afe17b874 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, with RouthHurwitzAndStablePolynomials read at its open head.
- New folder: no layer added, removed or reordered by the change; no unit of the folder changes fingerprint; `core = true` with `math.CA` stands. Changes outside the folder are the addition to LinearSystemsAndControl and the pull request's own fingerprint record.
- Filed text: none found.

Overlap check: read RouthHurwitzAndStablePolynomials (open), SamplingAndDiscreteFourierAnalysis and MinimalRealizationsOfLinearSystems (main); Schur stability of polynomials, the conjugate reciprocal and the Schur–Cohn reduction are owned by RouthHurwitzAndStablePolynomials and cited; BIBO stability on `ℤ` by SamplingAndDiscreteFourierAnalysis §4.1 and cited; controllability and observability by LinearSystemsAndControl and cited; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources, since no cited text could be read legally; the changed passages are corrections of statements and locators in the roadmap's own wording; largest shares Oppenheim–Schafer (Layers 1–4) and Poularikas (Layers 5–7); no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 7 states the stability theorems for two-dimensional recursive filters of Shanks–Treitel–Justice (1972), Huang (1972), Strintzis (1977) and Goodman (1977), as surveyed by Jury (1978); Layers 1–4 are the transform calculus Oppenheim–Schafer (2010) use for discrete-time systems. Rests on the README's references; the texts were not opened.

Scope: mainstream mathematics — Oppenheim–Schafer (Pearson, 2010); Jury (Wiley, 1964; Proceedings of the IEEE 66, 1978); Shanks–Treitel–Justice and Huang (IEEE Trans. Audio Electroacoustics 20, 1972); Goodman (IEEE Trans. Circuits and Systems 24, 1977): venues checked against publisher and Crossref records in the previous round; Poularikas (CRC Press, 1999) not checked.

## Filed text

Filed text: none found.

## Not verifiable

- Oppenheim–Schafer (2010), Chapter 3: no legal copy found. The locators the change rewrote (Eqs. (3.2) and (3.5), pp. 99–100; §§3.1–3.2, pp. 101–115; Table 3.1, p. 110; §§3.4.5–3.4.6, p. 129; Problem 3.57, p. 151, for the initial-value theorem; §3.3, Eq. (3.36), p. 116; §3.6, pp. 135–137) were not checked.
- Jury (1964) §3.9, Poularikas (1999) Chapter 8 and Jury, UCB/ERL M78/7: not read, as in the previous review; the statement that the memo is the technical-report version of the Proceedings article was not checked.
- My own elaboration of `Suggested.lean` could not run: the pinned packages were not available on the review host when I tried. The statement about elaboration above rests on the targeted build of this head.

## Source issues

- none

## For the human reviewers

- Not tested: no cited source could be read legally (Oppenheim–Schafer and Poularikas carry most of the locators; Layers 5–7 cite Poularikas §§8.1–8.5 in the source's order), so wording, arrangement and every locator, including those this change rewrote, remain unchecked against the texts.
- Licence: the README (7.1) cites Jury's survey through the Berkeley report UCB/ERL M78/7, called the technical-report version of the Proceedings of the IEEE article; the host is unclassified and the identity of the two texts was not checked.
- The pull request also rewrites existing lines of LinearSystemsAndControl (Summary, Conventions, scope) beside the new §5.6; that folder has its own review.

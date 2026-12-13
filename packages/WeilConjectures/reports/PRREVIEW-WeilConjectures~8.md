# Review of WeilConjectures (pull request #4629 at ff785d3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The one changed sentence, in the Tau Ceti paragraph of the supplier contracts (README line 2030), now cites the genus-one zeta milestone as EllipticCurves §3.5 instead of EllipticCurves Layer 3. This pull request creates §3.5 by dividing that layer, and at this head it states exactly the five things the listed Tau Ceti declarations realise: the count identity, the trace recurrence, rationality, the functional equation in `ℚ(T)` and the Riemann hypothesis. Accepted: no finding, no small correction, no format note. Nothing is left for a human to decide. Also checked: the untouched citations of EllipticCurves Layer 3 (still valid as layer citations), the pull request's text, the automatic checks, elaboration, the dependency check and the one other open pull request that touches this folder.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| Changed sentence → EllipticCurves §3.5 (ii), trace recurrence (`frobeniusPowTrace_add_two`) | `y² = x³ − x` over `𝔽₅`, `a = −2` | `t₂ = (−2)(−2) − 5·2 = −6`; `N₂ = 25 + 1 + 6 = 32`; directly `26 − (a² − 2q) = 32` | agree |
| §3.5 (i), count identity (`coeff_finrank_logOf_zetaFunction`, `frobeniusPowTrace_finrank`) | `y² = x³ − x` over `𝔽₃` | affine solutions 1+1+1, plus ∞, so 4 points and `a = 0`; `t₂ = −6`; `N₂ = 9 + 1 + 6 = 16 = #E[4]` | agree with §3.5's Check |
| §3.5 functional equation (`mobiusAutOf_zetaRatFunc`) | `(1+2T+5T²)/((1−T)(1−5T))`, `T ↦ 1/(5T)` | numerator → `(5T²+2T+1)/(5T²)`; denominator → `(5T−1)(T−1)/(5T²)`; ratio unchanged | invariant; Δ = 1, χ = 0 as §5.19 says |
| §3.5 Riemann hypothesis (`norm_eq_inv_sqrt_card_…`) | roots of `1 + 2T + 5T²` | `T = (−1 ± 2i)/5`; `|T|² = 5/25 = 1/5` | `|T| = 5^(−1/2)` as stated |
| §5.19 (affected: cites EllipticCurves Layer 3), point-count convention | same curve over `𝔽₅`; affine-only count | with ∞: `N₁ = 8`, `a = −2`; affine only: 7, `a = −1`, first log coefficient 7 ≠ 8 | the convention Check is true |
| §5.19 ellipticity Check | cuspidal `y² = x³` over `𝔽₅` | affine solutions x=0..4: 1, 2, 0, 0, 2 = 5, plus ∞ = 6, `a = 0`; `zetaRatFunc` roots `±i√5`, so `N₂ = 26 + 10 = 36`; actual `N₂ = 26` | the Check is true |
| `weilConjectures_smooth_proper` (headline, WC.7) | elliptic curve over `𝔽₅`, `d = 1` | `P = (1−T, 1+2T+5T², 1−5T)`; root moduli `1 = q⁰`, `5^(−1/2)`, `1/5 = q⁻¹`; degrees of `P₀`, `P₂` are 1 = 1 | holds |
| `functional_equation_of_smooth_proper` (headline, WC.6) | `ℙ¹/𝔽₃`, `d = 1` | `χ = 2`; `Z(1/(3T)) = 3T²·Z`; RHS `(−1)²·Δ·T²·Z`, `Δ² = 9`; `Δ = 3` works, `Δ = −3` gives `−3T²Z` | unique Δ = 3 |
| `normalized_integral_zeta_presentation` (headline, WC.1) | `𝔸¹/𝔽_q` | `N_r = q^r`; `Z = 1/(1 − qT)`; `U = 1`, `V = 1 − qT`, constant terms 1, coprime | holds |
| `arithmeticZeta_absoluteConvergence` (headline, WC.1) | `Spec ℤ` | factor − 1 `= p^(−s)/(1 − p^(−s))`, norm about `p^(−σ)`; summable for `σ > 1`, so `c = 1` | holds |
| `norm_le_of_grouped_moment_bound` (headline, WC.5) | `𝔽₂((t))`, `α = w = (1,1)`; ℂ, `α = (3,3)`, `w = (1,1)` | char 2: fibre weight `1 + 1 = 0`, the hypothesis fails; ℂ: moments `2·3ⁿ`, `C = 2`, `R = 3`, gives `‖3‖ ≤ 3` | holds |
| `graded_polynomial_approximation` (headline, WC.5) | `ℙ¹`: `r = 2`, `b = (1,0,1)`, `α₀ = 1`, `α₂ = p`, `P = 1 + T`, `s = 0` | difference 0; `b₁ = 0`; `P.coeff 0 = 1 = b₀`, `P.coeff 1 = 1 = b₂`, `α₂ = p¹`; higher coefficients 0 | holds |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Exact supplier contracts, Tau Ceti paragraph (changed line 2030) | EllipticCurves §3.5 | yes, at this head (`#### 3.5 The zeta function of E/𝔽_q`); not on main, where Layer 3 has no sections | yes: milestones (i) count identity, (ii) trace sequence with `t₀ = 2`, `t₁ = a_q` and its recurrence, (iii) rationality, the functional equation for the rational function, and RH | added by this same pull request, which divides EllipticCurves Layer 3 into §§3.1–3.6 |
| §5.19 *Needs:* (line 980, untouched, affected) | EllipticCurves Layer 3 | yes (§§3.1–3.6) | yes: a layer citation reaches every section | — |
| WC.5 Dependencies (line 1172, untouched, affected) | EllipticCurves Layer 3 | yes | yes | — |
| Scope and ownership (line 1934, untouched, affected) | EllipticCurves Layer 3 | yes | yes: Hasse is §3.4, zeta is §3.5, the point-count convention is §§3.1–3.2 | spans several sections, so it rightly stays a layer citation |
| Supplier table row (line 1989, untouched, affected) | EllipticCurves Layer 3 | yes | yes | spans §§3.4–3.5 and more, so it rightly stays a layer citation |

Downstream use: a review of the change does not require this check, and no statement changed. For the one statement the changed sentence serves, §5.19's `zetaSeries` of the projective model `= W.zetaFunction`, there are 5 clauses. The model → Tau Ceti `WeierstrassCurve.projModel` and `projModelOver` (`…Scheme.ProjModel`). Base change and points → `isPullback_projModelBaseChange` (`…Scheme.BaseChange`) and `projModelPointsEquiv` (`…Scheme.Points`). The extension of degree `r` → Mathlib `FiniteField.Extension` and `finrank_extension` (`Mathlib.FieldTheory.Finite.Extension`). The logarithmic coefficients → `logOf_zetaFunction` and `coeff_finrank_logOf_zetaFunction`. The owner of the milestone → EllipticCurves §3.5.

Overlap check: read CurvesOverFiniteFields, WeightsInEtaleCohomology, MotivicStructuresInModuliOfCurves; nothing shared. CurvesOverFiniteFields cites the same owner (EllipticCurves §3.5 and Tau Ceti's `WeierstrassCurve.zetaFunction`, its README line 983) for a different comparison, with FunctionFieldArithmetic's zeta function. WeightsInEtaleCohomology cites EllipticCurves §3.4 for Hasse. MotivicStructuresInModuliOfCurves consumes WC.1, WC.5 and WC.6. The other open pull request that changes this roadmap (#5417) leaves this README as it is on main, does not touch EllipticCurves Layer 3, and merges cleanly with this one.

Source independence: changed passages only. The one changed sentence cites no source and restates no source's text, so 0 passages were compared, with 0 sources. Largest share: Deligne (Weil I, Weil II and SGA 4½ together), about 77 of about 150 locator mentions by a rough count. Arrangement not compared, since no layer was added, removed or reordered.

Research link: WC.7's headline is Deligne's theorem (Weil I, 1974; Weil II, 1980). WC.5's polynomial-count criteria are the tools Bergström–Faber–Payne (Annals 2024) use for odd cohomology vanishing on moduli of stable curves; MotivicStructuresInModuliOfCurves consumes WC.1 and WC.5. This rests on the README's References and on that consumer's README.

- Previous review: accepted with no open finding (its R01 and R02 were already repaired), so there is nothing to re-check. The seeded sample: none of the fifteen targets lies in the changed sentence or in a passage the change affects, so no locator was rechecked this round. The README flags no locator as unverified.
- Library declarations opened at the Tau Ceti pin: 11, all named in the changed paragraph. `zetaRatFunc`, `mobiusAutOf_zetaRatFunc`, `zetaFunction`, `logOf_zetaFunction`, `coeff_finrank_logOf_zetaFunction`, `zetaFunction_eq_mul_inv`, `coe_zetaRatFunc` and `norm_eq_inv_sqrt_card_of_one_sub_frobeniusTrace_mul_add_card_mul_sq_eq_zero` are in `TauCeti.AlgebraicGeometry.EllipticCurve.Isogeny.Frobenius.Zeta`. `frobeniusPowTrace`, `frobeniusPowTrace_add_two` and `frobeniusPowTrace_finrank` are in `…Frobenius.PowTrace`, under `[W.IsElliptic]`; `zetaRatFunc` needs no ellipticity, as the README says.
- Cross-roadmap citations resolved: 5 (EllipticCurves §3.5 once and Layer 3 four times, at this head), and 3 roadmaps read for the overlap check.
- Automatic checks: all pass, apart from the one false positive set aside below. The dependency check prints `depcheck: 35 roadmaps, 156 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean TauCetiRoadmap/WeilConjectures/Suggested.lean` gives six `declaration uses sorry` warnings (lines 70, 80, 94, 105, 122, 145) and nothing else. I wrote `#check @name` for all eight declarations in one scratch file and elaborated it without errors. `Suggested.lean` is unchanged since the merge base and no binder is lost.
- Pull request text: the description's sentence that citations naming a single section's object now name that section covers this folder's one change. "3 → 6" for EllipticCurves matches §§3.1–3.6 at this head. "Changes 87 READMEs" matches 86 other folders plus this one. Nothing changed outside the folders the pull request owns.

## Not verifiable

- None this round. No locator lies in the changed or affected text.

Automatic checks set aside as false positives: the check that nothing outside the roadmap folder changes, when I ran it by hand, listed the READMEs of the 86 other roadmap folders this pull request changes. Each is a folder of this pull request with a review of its own, and no file outside those folders changed.

## Source issues

- none

## For the human reviewers

- none

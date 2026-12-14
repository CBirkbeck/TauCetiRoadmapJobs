# Review of PDE (pull request #3027 at 7a67de5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 117 lines changed since `9b33c79`: the six library names that the pinned Tau Ceti did not contain are replaced by names it has, each with a description that matches the pinned statement, and the `simpa` in `Suggested.lean` is now `simp`. No finding: accepted, with one small correction (sentences beside the repaired ones still call the pinned Hölder and oscillation theorems `n ≥ 3` results, which the pin no longer restricts) and one format note carried from the previous review, neither blocking. Nothing is left for a human to decide.

## C01 — The contract bullet and §5.4 still describe the pinned Hölder theorem and oscillation estimates as `n ≥ 3` results, while the pinned declarations hold in every dimension

A reader of the "From Tau Ceti" bullet on De Giorgi's theorem (lines 470–476) and of §5.4 (lines 2402–2404, 2436, 2485) is told that `TauCeti.PDE.exists_holderOnWith_preciseRepresentative` is proved "for a finite Sobolev exponent with `1/2* + 1/n = 1/2` (hence `n ≥ 3`)" and is "the `n ≥ 3` model", and (line 503) that the five oscillation estimates are "all for `n ≥ 3`". The repair corrected the two local-boundedness inputs in the same bullet to "every dimension `n ≥ 1`" and left these sentences, so the bullet now gives the theorem a narrower range than its own inputs. At the pinned Tau Ceti (`f98bd9c`), `exists_holderOnWith_preciseRepresentative` in `Analysis/PDE/Regularity/HolderContinuity.lean` has no Sobolev-exponent hypothesis and no restriction on the dimension (its hypotheses are uniform ellipticity, measurability, the weak equation, `0 < R` and the thickening inside `Ω`), and `exists_ae_value_mem_Icc_add_mul_rpow_mul_rpow_mul_sqrt_setIntegral` with its four companions in `Analysis/PDE/Regularity/Oscillation.lean` carry only `[Nonempty ι]`, that is `n ≥ 1`.

Nothing stated becomes false (a theorem for every `n` is in particular one for `n ≥ 3`), but §5.4's route paragraph then plans separate arguments for `n = 1, 2` that the pin already covers under the operator-bound predicate. The smallest change: in those five places say "in every dimension `n ≥ 1`" as the repaired sentences do, and in §5.4 say that the `n = 1, 2` routes of lines 2445–2449 are alternatives with their own constants.

## N01 — Two line numbers in the Mathlib contract bullet are one off at the pin

In the bullet under "From Mathlib" (lines 242–243), `UpperSemicontinuous` is at line 316 of `Mathlib/Topology/Semicontinuity/Defs.lean` and `EReal` at line 36 of `Mathlib/Data/EReal/Basic.lean` at the pinned Mathlib, not 317 and 35. The name and the file alone would stay true, as the repaired Tau Ceti bullets now do.

## Previous findings

- No finding (P1 or P2) was open: the previous review accepted.
- C01 of the previous review (six library names absent at the pin) — repaired: lines 356–357, 363, 384, 477–479, 603 and 2460–2461 now name declarations the pin has; each was opened and its description compared (table below). What the repair left beside them is C01 above.
- N01 of the previous review (two line numbers one off) — not repaired: lines 242–243 still read `Defs.lean:317` and `Basic.lean:35`; it is N01 above.
- N02 of the previous review (a `simpa` that `simp` closes) — repaired: line 190 of `TauCetiRoadmap/PDE/Suggested.lean` reads `simp`; the file elaborates with `declaration uses sorry` as its only warning.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| One-dimensional energy estimate, `ContDiff.norm_rpow_le_integral_Ioi` (contract bullet, §1.6 `*Needs:*`) | pinned statement; `r = 2`; `r = 1`; Young's inequality for the integrand | pin: `‖g a‖^r ≤ ∫_{Ioi a} (r−1)‖g‖^r + ‖g'‖^r`, `1 ≤ r`, `C¹`, compact support; `r = 2`: `g² + g'²`; `r = 1`: `∫‖g'‖`; `r·x^{r−1}y ≤ (r−1)x^r + y^r` | README formula equals the pin's; `r = 2` case as stated | none |
| Interior Rellich, `TauCeti.W1p.isCompactOperator_value_restrictL` (contract bullet, §§1.6, 5.1) | pinned signature; `p = ∞` branch | `[Fact (1 ≤ p)]`, no `p ≠ ∞`; hypotheses: closure of `V` compact and inside `Ω`; `p = ∞` handled by a private case | "`1 ≤ p ≤ ∞`, every open `Ω`" is the pin's range | none |
| Bessel inclusion, `TemperedDistribution.exists_w1p_value_ae_eq_of_mem_realSobolevFunctions` (contract bullet, §1.3) | pinned signature; `p = 2`, `s = 1`; `p = 1` | `1 < p`, `p ≠ ⊤`, `1 ≤ s`; conclusion: a `W1p volume ⊤ p` element with value a.e. equal to `f`; `p = 1` excluded by `hp` | README range `1 < p < ∞`, `s ≥ 1` and the `H^{1,2} ⊆ W^{1,2}` use agree | none |
| Local boundedness under a Sobolev inequality, `…_of_forall_eLpNorm_le` (contract bullet) | pinned statement; scaling with `S = cR^{1 − n(1/2 − 1/q)}` | pin: `2 < q`, factor `S^{1/α} R^{−1/α}`, `α = 1 − 2/q`; exponent of `R`: `−n(1/2 − 1/q)/α = −n/2` | README factor and `α` as at the pin; reduces to `R^{−n/2}` | none |
| Local boundedness in every dimension (contract bullet, §5.4 bullet) | `exists_ae_value_le_add_mul_rpow_mul_sqrt_setIntegral`, `exists_ae_abs_value_le_mul_rpow_mul_sqrt_setIntegral`; the two `_of_isUniformlyEllipticAE` forms; `R = 2r` | all four carry `[Nonempty ι]` only; bound `D·R^{−card ι/2}·√∫` on `B(x₀, R/2)`; inverse-coercive forms take `Λ ≤ ratio·λ`, `D = D(ratio, n, Haar)`; `R = 2r` gives `C r^{−n/2}‖u‖_{L²(B_{2r})}` | "every `n ≥ 1`", both predicates, constants as stated | none |
| Necessity of `c ≥ 0`, `TauCeti.exists_laplacian_eq_mul_eqOn_zero_frontier_pos_of_neg` (contract bullet) | `u = sin(ax)`, `a = √(−c)`, on `[0, π/a]`; `c = −1` | `u'' = −a² u = cu`; `u(0) = u(π/a) = 0`; `u > 0` inside; `c = −1`: `sin` on `[0, π]`, `Δ sin = −sin` | witness and statement as at the pin (`c < 0` hypothesis) | none |
| Pinned Hölder theorem and oscillation estimates (C01) | signatures at the pin | Hölder: no exponent or dimension hypothesis; oscillation: `[Nonempty ι]` | README's "`n ≥ 3`" is narrower than the pin | C01 |

The rows for the untouched statements stand as in the previous review, of `9b33c79`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§1.3, 1.6, 3.2 contract, 5.1, 5.4 (changed lines) | no other roadmap: only pinned Tau Ceti declarations | — | — | the changed lines add, drop or alter no cross-roadmap citation |

- Source locators checked against the text: 0. Of the seeded sample only §1.3 falls in a changed passage, and the change there is the library name alone; its locator (Stein) could not be opened (below).
- Library declarations opened at the pinned Tau Ceti (`f98bd9c`): 12, in `MeasureTheory/Integral/EndpointEstimates.lean`, `Analysis/Sobolev/W1p/LocalCompactness.lean`, `Analysis/Sobolev/BesselPotential/Basic.lean`, `Analysis/PDE/Regularity/LocalBoundedness/Basic.lean`, `Analysis/PDE/Regularity/InverseCoercive.lean`, `Analysis/InnerProductSpace/Laplacian/SignCondition.lean`, `Analysis/PDE/Regularity/HolderContinuity.lean`, `Analysis/PDE/Regularity/Oscillation.lean`; at the pinned Mathlib: `UpperSemicontinuous`, `EReal`, `MeasureTheory.LocallyIntegrableOn`. None of the six replaced names remains in the README or the Lean file.
- Cross-roadmap citations resolved: 0 in the changed lines; the tools report no cross-roadmap citation of the README that is found nowhere. `CalderonZygmundOperator.weakType_one` is declared in `TauCetiRoadmap/PDE/Suggested.lean`.
- Record of the README at the merge base (`0d4c554`): no layer or item removed, retitled or added by the change; the §5.4 bullet keeps its statements and now names the four declarations that realise them. Against main the folder's change is §§3.2a and 3.4a with their list lines, the library-name corrections and the one-word change in `Suggested.lean`.
- Automatic checks: all passed. Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PDE/Suggested.lean`: no error, `declaration uses sorry` the only warning. The change alters no signature (one tactic in a proof term of `w1pVanishingOnSubmodule`), so the `#check @name` comparison and the one-tactic probe were not run again.
- The description's text on PDE ("PDE gains §3.2a … and §3.4a"; "None of PDE, … loses or renumbers a section or gains a supplier") agrees with this head; the corrections of library names remove no section, headline or supplier.
- `PROGRESS.md` and `STATUS.md` in the folder changed only by taking main's generated text.

Overlap check: read CapacityAndFinePotentialTheory, EllipticSystemsAndElasticity, RealVariableHarmonicAnalysis; nothing shared by the changed passages, which are citations of pinned library declarations. The other open pull request that touches this folder merges cleanly with this one.

Source independence: changed passages only; 6 passages (the changed contract bullets and the §5.4 bullet) compared with 0 sources, since they describe library declarations and carry no source wording; none shared; largest share of the README's citations Gilbarg–Trudinger; contents not compared (no layer added, removed or reordered).

Research link: Layers 3–5 are the classical elliptic theory of Gilbarg–Trudinger (1983). The added §§3.2a and 3.4a supply the subharmonic-function input (Demailly's book, Ch. I §4; Hörmander 1990, Theorem 4.1.9) to the pluripotential theory of ComplexComparisonPartII and to CapacityAndFinePotentialTheory. Rests on the README's overview and references and on `demailly-agbook`.

## Not verifiable

- Stein, *Singular Integrals and Differentiability Properties of Functions*, Chapter V, §3, Theorem 3 (§1.3, a seeded sample target in a changed passage): no legal open copy and no text in the sources cache; the locator itself is unchanged.
- Hörmander, *The Analysis of Linear Partial Differential Operators I*, Theorem 4.1.9 (§3.4a (b)): no legal open copy and no text in the sources cache; not opened, as in the previous review.
- The seeded sample targets other than §1.3 (1.5, 2.1, 2.4, 3.2, 3.2a, 3.4a, 4.5, 5.1, 5.3, 5.6, 6.2, 6.5, 7.3, 8.1) have no changed statement or locator (in §5.1 only a library name in the `*Needs:*` line changed, checked above) and are outside an incremental re-review.

## Source issues

- none

## For the human reviewers

- none

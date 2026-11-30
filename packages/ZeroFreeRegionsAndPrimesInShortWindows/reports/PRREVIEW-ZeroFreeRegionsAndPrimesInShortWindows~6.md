# Review of ZeroFreeRegionsAndPrimesInShortWindows (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/ZeroFreeRegionsAndPrimesInShortWindows/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 356 changed lines since `30bd232`. I recomputed every statement the change adds against the supplier sections it cites on main and against Mathlib at the pin: the new Layer 4 (4.1–4.4), the five *In standard terms* paragraphs and the amended sentences of 1.4, 2.1, 3.2 and 3.5. I also checked the theta transformation of 4.4 (c) numerically for an odd and an even complex character. Nothing is false or unsupported, so the folder is accepted. There are four small corrections, one format note and one question for the author, none of them blocking: the description does not name the suppliers Layer 4 adds; two *Needs:* lines list sections cited only as non-examples; 4.2 makes this roadmap consume one of its own consumers; and the Origins of 4.1 and 4.4 have chapter-level or missing locators. One point is left to the human reviewers: the most-cited source, Montgomery–Vaughan, could not be read legally.

## C01 — The description does not say which suppliers the new Layer 4 brings into this roadmap

A reader of the pull request does not learn that this roadmap now takes inputs from nine more roadmaps. At the merge base its *Needs:* lines named only ClassicalArithmeticCompletion and ExplicitCharacterSumsAndSieves. For this folder the description says only that each comparison section "has a proof route resting on the general roadmaps that own the standard object". The *Needs:* lines of 4.1–4.4 (README lines 651, 707, 759, 819) add the following sections, all on main:

- ZerosOfLFunctions §§4.4, 6.2, 6.4
- AnalyticNumberTheoryPartI §§0.18, 0.30, 0.32, 0.33, 1.7, 3.17
- AnalyticNumberTheoryPartII §5.29
- AnalyticNumberTheoryPartIII §12.1
- ExplicitZetaBounds §§3.2, 8.4
- HalfIntegralWeightModularForms §4.1
- QuadraticTwistSelectionOverPrimes §2.7c
- RiemannHypothesisStatementsAndConsequences §9.4
- OneSidedPrimeSumBoundsAndAdmissibleData §§0.1, 0.2

One line in the description would do, for example: "ZeroFreeRegionsAndPrimesInShortWindows Layer 4 takes as suppliers ZerosOfLFunctions, AnalyticNumberTheoryPartI–III, ExplicitZetaBounds, HalfIntegralWeightModularForms, QuadraticTwistSelectionOverPrimes, RiemannHypothesisStatementsAndConsequences and OneSidedPrimeSumBoundsAndAdmissibleData, all on main."

## C02 — The *Needs:* lines of 4.2 and 4.3 list sections that only serve as non-examples

These sections are named only in part (c) of 4.2 and 4.3, as statements that do not reach the range, and no step of a route uses them:

- 4.2 (line 707) lists AnalyticNumberTheoryPartI §0.18 and AnalyticNumberTheoryPartIII §12.1.
- 4.3 (line 759) lists ExplicitZetaBounds §8.4, QuadraticTwistSelectionOverPrimes §2.7c and AnalyticNumberTheoryPartII §5.29.

As a result, the dependency tools and an implementer read 4.3 as waiting on ExplicitZetaBounds §8.4, which itself assumes numerical verification records. The README's own list "Results taken from other roadmaps" correctly leaves all five out. Removing them from the two *Needs:* lines and keeping the citations in (c) would make the README consistent with itself.

## C03 — 4.2 makes this roadmap a consumer of OneSidedPrimeSumBoundsAndAdmissibleData, which consumes it

The *Needs:* line of 4.2 (line 707) names OneSidedPrimeSumBoundsAndAdmissibleData §§0.1, 0.2. Section 0.2 of that roadmap in turn needs 3.5 here (its README lines 216–217 at this head). The section graph stays acyclic (3.5 → its §0.2 → 4.2), so the dependency check passes. Even so, this background roadmap, which before the change only supplied that roadmap, now also consumes it.

What 4.2 (a) takes from there is the definition of `λ_q`, `G_q`, `c_q` and `R_q`. Two repairs would keep supply in one direction:

- State (a) for `𝓔_q(t) = ψ(t; 1, q) − Σ_{1≤b<d} (b/d)ψ(t; a_b, qd) − t/φ(q)`, which needs nothing from that roadmap, and leave the step to `R_q` to its §6.2, whose method line already sketches it.
- Or move 4.2 (a) into its 7.4, which owns the comparisons for `R_q`.

The family has several such two-way pairs on main, so this is the author's choice.

## C04 — The Origins of 4.1 and 4.4 cite at chapter level or with no locator

4.1 (line 588) cites "Montgomery and Vaughan … chapter 11" for the classical zero-free region. 4.4 (line 768) cites "Montgomery and Vaughan, chapter 10" and, for the theta transformation formula, Davenport's *Multiplicative Number Theory* with no chapter or page. A reader cannot find the theorem these Origins point to. Give the theorem numbers, and for Davenport the chapter and page.

## N01 — 4.4 (c) has no Check that pins the root-number normalisation

The real character `χ₋₄` gives `ε = 1` and cannot tell `ε(χ)` from `ε(χ̄)`. A complex character can. For the odd quartic character modulo 5 with `χ(2) = i`:

- `τ(χ) ≈ −1.1756 + 1.9021i` and `ε(χ) ≈ 0.8507 + 0.5257i`.
- At `t = 0.3` both sides of `θ_χ(1/(5t)) = ε(χ)θ_χ̄(t)` equal `0.13473 + 0.00408i`.
- With `ε(χ̄)` in place of `ε(χ)`, the right side is `0.0639 − 0.1187i`.

This would make a good Check.

## Questions for the author

- 3.5's Origin cites Jutila (1975) and Heath-Brown (1995) for zero-density estimates for quadratic twists derived from mean values over real characters. Does either paper state an estimate, for real characters or for their twists `ψ·(·/d)` by a fixed `ψ`, that saves a power of `X` at every `σ > 1/2`? If so, 4.3 would name it as the published theorem implying 3.5 (b) for every `β > 1/2`. The last sentence of 4.3 (c), and the 3.5 paragraph's "3.3–3.5 are the route", would then say that the roadmap follows the route of [ShortProof], not that no estimate reaches that range. What stopped me: I found no legal copy of either paper (the DOI landing pages are on a host the sources service cannot classify).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.2 *In standard terms*, 4.4 (a): reflection with multiplicities; simple trivial zeros on `Re s < 0` | `χ` trivial mod 1 at `s = −2`; principal mod 2 at `s = 2πi/log 2` | `ζ(−2) = 0`, `s + j = −2`, simple pole of `Γ_ℝ`; the mod-2 zero lies on `Re s = 0`, excluded | holds |
| 4.4 (a), route at `Re s < 0` | Mathlib functional equation, `rootNumber ≠ 0` | completed `ψ̄` at `1 − s` equals `Γ_ℝ(1−s+j)L(1−s, ψ̄) ≠ 0`; `L = completed/Γ_ℝ(s+j)`, `s ≠ 0` | holds; gives 1.2 |
| 4.4 (b) convexity with deleted factors | `q′ ≤ e^l`, `|s| ≤ 3e^l`, `η = 1/l` | exponent ≤ `1/l`, base ≤ `e^{2l}`, so factor ≤ `e²`; `ζ(1+1/l) ≤ 1+l`; deleted ≤ `C·l^{e/log 2}`, `e/log 2 ≈ 3.92` | holds, `κ ≈ 5` |
| 4.4 (c) theta transformation | odd quartic mod 5; `χ₋₄`; even cubic mod 7 | mod 5, `t = 1`: both sides `0.036764 + 0.022713i`; mod 7, `t = 0.4`: both `0.33153 − 0.08932i`; conjugate `ε` fails | holds; `ε` is Mathlib `rootNumber` |
| 4.4 (c) against HalfIntegralWeightModularForms §4.1 | `t = 1`, `z = iy`, `y = t²/2` | Fricke gives `Θ(1/(2q²t²)) = τ(χ)·t·Θ_χ̄(t²/2)`, so `θ_χ(1/(qt)) = (τ(χ)/√q)θ_χ̄(t)` | consistent |
| 4.1 (a) constants | deleted factor `p = 2` at `Re s = 1/2`; window heights | `1/(√2−1) = 2.414 ≤ 3.5`; `log(4/3)/log 3 = 0.262`, so `1.262 ≤ 1.27`; gap `0.454c₀/ℒ ≥ c₀/(3ℒ)` | holds |
| 4.1 (a), principal `χ` | `ψ` trivial | region lies right of §0.33a's curve since `ℒ > log(|t|+2)`, `c₁ ≤ w`; `E′/E = 1/(s−1) + ζ′/ζ + O(log q)` | holds |
| 4.1 (b) | `q ≤ e^l`, `|s| ≤ e^l` | `q(|t|+3) ≤ e^{2l+2}`; `|s − β₁| ≥ 1/l − l^{−25} ≥ 1/(2l)`; `C₁(2l+2)² + 2l ≤ 2l^{25}` | holds for `l ≥ l₁` |
| 4.1 (c) | real `χ` with `β₁ ≥ 1 − l^{−25}`; gap `c₂/l` | `s = β₁` lies in the region of 1.4 (b) and `E_χ(β₁) = 0`; under the gap, bound `C₁(2l+2)² + 2l/c₂` | holds |
| 4.2 (a) | `λ_q = Λ(1 − (·/d))` on `1 mod q` (OneSidedPrimeSumBounds §0.1) | `Σ_{b<d}(b/d) = 0`; `c_q = G_q(1) = ∫𝓔_q t^{−2}` for `A > 1`; `R_q = −∫_y^∞ 𝓔_q t^{−2} = O((log y)^{1−A})` | holds |
| 4.2 (b) | `W ≥ 1`, `n ≤ W^A ≤ U^A` | `Li` gap ≥ `e^{U+W}(1−1/e)/(U+W)` ≥ `e^{U+W}/(4U^{A+1})`; error `O(e^{U+W}U^{−A−2})` | holds, threshold depends on `A` |
| 4.3 (a), (b) | `β = 1/2 + 9δ`, `ε → 0` | `(5+ε)(1/2−9δ) ≤ 1−δ/2` iff `δ ≥ (3+ε)/(89+18ε)`, increasing (derivative `35/(89+18ε)²`), infimum `3/89` | holds |
| 4.3 (c) | `β = 4/5`; `δ = 3/89` | exponent `(5+ε)/5 > 1`; at `δ = 3/89` the inequality fails for every `ε > 0` | holds |
| 3.5 sentence on "zero density" | bad `d` against zeros | each bad `d` gives a zero of the primitive `ψ·(·/d)` of conductor `q′d`; distinct `d` give distinct characters | holds |
| 1.4, 2.1, 2.2 *In standard terms* | as 4.1 (b), 4.2 (c), 4.2 (b) | `l^{−25} ≤ c₁/(2l+2)` for large `l`; §12.1, Newman and Wiener–Ikehara give no rate; `n = m^k ≤ W^A` | holds |
| Headline `trivial_zero_or_LFunction_inv_one_sub_eq_zero` (1.2) | principal mod 2 at `s = 2πi/log 2` | `L(s, χ₀) = 0` through `1 − 2^{−s}`; `L(1−s, χ₀) = (1 − 2^{s−1})ζ(1−s) ≠ 0`; excluded by `Re s ≠ 0` | hypothesis needed; file unchanged |
| Headlines 1.4 (c), nonprincipal and principal | fixed `χ`, `l → ∞` | 4.1 (b) with `β₁ < 1 − 1/l` and `q ≤ e^l` gives both | consistent |
| Headlines 2.2 (c), 3.5 (b) | `m = 4`, `k = 2`; `q = 8`, `a = 7` | 4.2 (b) at `n = 16 ≤ W^A`; 4.3 (b) gives 3.5 (b) for `β > 4/5` only | consistent |

- Source locators checked against a text: none. Montgomery–Vaughan, Jutila and Heath-Brown have no legal copy; Davenport is cited without a locator.
- Cross-roadmap citations resolved: 23 sections, on main (OneSidedPrimeSumBoundsAndAdmissibleData at this head), all found with the statements claimed: ZerosOfLFunctions §§4.4, 6.2, 6.4 (`dirichletLFunction_zeroFreeRegion`, its Suggested.lean line 203); AnalyticNumberTheoryPartI §§0.18, 0.30/0.30a, 0.32 (`siegel_walfisz`, `siegel_walfisz_primeCount`, lines 328 and 336, classical in form), 0.33/0.33a, 0.34, 1.7, 3.17; AnalyticNumberTheoryPartII §5.29; AnalyticNumberTheoryPartIII §12.1; ExplicitZetaBounds §§3.2, 8.4; HalfIntegralWeightModularForms §4.1 (Fricke identity for even characters only); QuadraticTwistSelectionOverPrimes §2.7c; RiemannHypothesisStatementsAndConsequences §9.4; ClassicalArithmeticCompletion §§1.5, 1.6; OneSidedPrimeSumBoundsAndAdmissibleData §§0.1, 0.2, 6.2, 7.4.
- Mathlib declarations opened at the pin (8): `DirichletCharacter.LFunction_changeLevel` (`DirichletContinuation.lean:149`), `LFunction_eq_completed_div_gammaFactor` (:266), `rootNumber` (:279, equal to `τ(χ)/(i^j√q)`), `IsPrimitive.completedLFunction_one_sub` (:291), `LFunction_ne_zero_of_one_le_re` (`Nonvanishing.lean:404`), `norm_gaussSum_stdAddChar` (:460), `LFunction_eq_zero_iff_of_re_nonpos` (:468), `ArithmeticFunction.vonMangoldt.not_summable_residueClass_prime_div` (`PrimesInAP.lean:379`).
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 393 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: six `declaration uses sorry` warnings and nothing else. The file is unchanged by the pull request; its six signatures agree with README 1.2, 1.4 (c), 2.1, 2.2 (c), 3.5 (b), none has lost a binder, and none closes by one tactic.
- Record: the 3 layers at the merge base are kept with their ids and titles; no heading is removed; Layer 4 and 4.1–4.4 are added.
- Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, QuadraticTwistSelectionOverPrimes, RiemannHypothesisStatementsAndConsequences, QuasiRiemannHypothesis, GeneralizedRiemannHypothesisFromWindowBounds; nothing shared. The `L′/L` bound of 4.1 (a) is stated nowhere else: RieszSums 0.30b is a local Taylor expansion, and QuasiRiemannHypothesis 5.3 concerns Hecke L-functions in a zero-free disc. Searches cover main and the open heads.

Source independence: changed passages only; no passage could be compared with a source text, since Montgomery–Vaughan, Jutila and Heath-Brown have no legal copy and Davenport has no locator. The changed text states its results through roadmap sections and Mathlib. Largest share: Montgomery–Vaughan, 11 of 17 source locators. Layer 4's arrangement is forced by Layers 1–3 (4.1 for 1.4, 4.2 for 2.1 and 2.2, 4.3 for 3.5, 4.4 for 1.2, 1.3 and 3.2) and does not follow a source's order; Montgomery–Vaughan's table of contents was not opened.

Research link: Layer 4 places the route's statements against the classical theory: the zero-free region with exceptional zero (Montgomery–Vaughan 2007, ch. 11), Siegel–Walfisz, Selberg/Montgomery zero density (AnalyticNumberTheoryPartI §1.7), Rademacher convexity, theta transformation. The roadmap supplies the analytic inputs of [ShortProof]'s proof of the Riemann hypothesis for Dirichlet L-functions; this rests on the README's opening and references.

## Not verifiable

- Montgomery and Vaughan, *Multiplicative Number Theory I* (2007), cited in the Origins of 4.1, 4.2 and 4.4 (Corollary 11.19, chapters 10 and 11, Corollaries 10.3 and 10.8): no legal copy; the DOI landing page is on the publisher's site, in no licence class.
- Davenport, *Multiplicative Number Theory* (4.4 Origin): no locator to check; not fetched.
- Heath-Brown (1995) and Jutila (1975), needed for the question above: no legal copy; the DOI landing pages are on impan.pl, in no licence class.

## Source issues

- none

## For the human reviewers

- Not tested: Montgomery–Vaughan, *Multiplicative Number Theory I*, has the largest share of the locators (11 of 17) and could not be read legally. The wording of the changed Origins of 4.1, 4.2 and 4.4 was not compared with it.

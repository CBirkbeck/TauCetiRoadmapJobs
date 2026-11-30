# Review of ZeroFreeRegionsAndPrimesInShortWindows (pull request #3298 at b61272b)
Folder: `TauCetiRoadmap/ShortGRH/ZeroFreeRegionsAndPrimesInShortWindows/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 356 changed lines since `30bd232`. The folder's text is the one the previous review read (that review had no finding), and I recomputed it independently: every statement of the new Layer 4 (4.1–4.4), the five *In standard terms* paragraphs and the amended sentences of 1.4, 2.1, 3.2 and 3.5, against the supplier sections on main and Mathlib at the pin, with the theta transformation of 4.4 (c) checked numerically for four complex characters. Nothing is false or unsupported, so the folder is accepted. There are four small corrections, one format note and one question, none blocking: the description does not name the suppliers Layer 4 adds; two *Needs:* lines list sections cited only as statements that fall short; 4.2 makes this roadmap consume a roadmap that consumes it; and two Origins have chapter-level or missing locators. Two points are left to the human reviewers: the most-cited source could not be read legally, and the supposition of 4.1 (c) is a stated target of a roadmap on main.

## C01 — The description does not say which suppliers the new Layer 4 brings into this roadmap

The description lists the suppliers gained by a dozen other roadmaps, section by section, but for this folder a reader learns only that the exclusion of exceptional zeros "is stated with the classical theorem and its hypothesis written out". At the merge base the *Needs:* lines here named two roadmaps, ClassicalArithmeticCompletion and ExplicitCharacterSumsAndSieves. The *Needs:* lines of 4.1–4.4 (README lines 651, 707, 759, 819) add nine, all on main:

- ZerosOfLFunctions §§4.4, 6.2, 6.4
- AnalyticNumberTheoryPartI §§0.18, 0.30, 0.32, 0.33, 1.7, 3.17
- AnalyticNumberTheoryPartII §5.29
- AnalyticNumberTheoryPartIII §12.1
- ExplicitZetaBounds §§3.2, 8.4
- HalfIntegralWeightModularForms §4.1
- QuadraticTwistSelectionOverPrimes §2.7c
- RiemannHypothesisStatementsAndConsequences §9.4
- OneSidedPrimeSumBoundsAndAdmissibleData §§0.1, 0.2

One bullet in the description, in the form of the bullets for the other roadmaps, would do: "ZeroFreeRegionsAndPrimesInShortWindows gains nine suppliers, all on main and named only by its Layer 4: …".

## C02 — The *Needs:* lines of 4.2 and 4.3 list sections that no route uses

An implementer reads a *Needs:* line as what the section waits for. Five of the sections listed are named only in part (c) of 4.2 and 4.3, as statements that do not reach the range:

- 4.2 (line 707): AnalyticNumberTheoryPartI §0.18 and AnalyticNumberTheoryPartIII §12.1.
- 4.3 (line 759): ExplicitZetaBounds §8.4, QuadraticTwistSelectionOverPrimes §2.7c and AnalyticNumberTheoryPartII §5.29.

So 4.3 appears to wait on ExplicitZetaBounds §8.4, which rests on numerical verification records, although its route (b) uses AnalyticNumberTheoryPartI §1.7 only. The README's own list "Results taken from other roadmaps" leaves all five out. Dropping them from the two *Needs:* lines, with the citations kept in (c), would make the two places agree.

## C03 — 4.2 makes this roadmap a consumer of OneSidedPrimeSumBoundsAndAdmissibleData, which consumes it

The *Needs:* line of 4.2 (line 707) names OneSidedPrimeSumBoundsAndAdmissibleData §§0.1, 0.2, for `λ_q`, `G_q`, `c_q` and `R_q`. §0.2 of that roadmap rests on 3.5 here (its Origin and method, README lines 186–200 at this head). The chain of sections is acyclic (3.5 → its §0.2 → 4.2) and the dependency check reports no problem. Even so, a background roadmap that before the change only supplied that roadmap now also takes from it.

Two repairs would keep supply in one direction, at the author's choice:

- State 4.2 (a) for `𝓔_q(t) = ψ(t; 1, q) − Σ_{1≤b<d} (b/d)ψ(t; a_b, qd) − t/φ(q)`, which needs nothing from that roadmap, and leave the step from `𝓔_q` to `R_q` to its §6.2 or §7.4.
- Or move 4.2 (a) to its §7.4, which already owns the comparisons for `R_q`.

## C04 — The Origins of 4.1 and 4.4 cite at chapter level or with no locator

A reader cannot find the theorems these Origins point to. 4.1 (line 589) cites "Montgomery and Vaughan … chapter 11" for the classical zero-free region. 4.4 (line 771) cites "Montgomery and Vaughan, chapter 10" and Davenport's *Multiplicative Number Theory*, with no chapter, page, edition or year, for the theta transformation formula. Give the theorem numbers, and for Davenport the edition and chapter (the entry in the References has neither).

## N01 — 4.4 (c) has no Check that pins the root number against its conjugate

A real character has `ε(χ) = ε(χ̄)` and cannot tell the two apart. A complex one can. For the odd quartic character modulo 5 with `χ(2) = i`, at `t = 0.3`: both sides of `θ_χ(1/(5t)) = ε(χ)θ_χ̄(t)` equal `0.134733 + 0.004081i`, while `ε(χ̄)θ_χ̄(t) = 0.063904 − 0.118684i`. This would make a Check.

## Questions for the author

- 3.4 and 3.5 give Jutila (1975) and Heath-Brown (1995) as Origin. Does either state a zero-density estimate over real primitive characters of conductor at most `D` that saves a power of `D` at every `σ > 1/2`? I recall one of the shape `D^{3(1−σ)/(2−σ)+ε}` in Heath-Brown's paper, which has exponent below `1` exactly when `σ > 1/2`. If so, does it or its method cover the twists `ψ·(·/d)` by a fixed `ψ`? Then 4.3 (c) could name it as the published theorem that reaches the range near `1/2`, at least for real `ξ`. What stopped me: I found no legal copy of either paper, so this is from memory and unverified.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.1 (a), deleted factors and window | `p = 2`, `Re s = 1/2`; `ℒ ≥ log 3` | `log p/(√p − 1) = 2.414·log 2 ≤ 3.5 log 2`; `log(4/3)/log 3 = 0.2619`, so `≤ 1.27ℒ`; gap `(1/1.27 − 1/3)c₀/ℒ = 0.454c₀/ℒ ≥ c₀/(3ℒ)` | holds |
| 4.1 (a), principal `χ` | `q = 1`; `ψ` trivial, `q > 1` | `log(|t|+3) > log(|t|+2)`, so region lies right of the §0.33a curve when `c₁ ≤ w`; `E′/E = 1/(s−1) + ζ′/ζ +` deleted, bounded at `s = 1` | holds |
| 4.1 (a), nonprincipal `ψ` | §0.30a range `−1 ≤ Re s ≤ 2`, distance `≥ 1/2` from trivial zeros | region has `Re s ≥ 1 − c₁/log 3 ≥ 1/2` for `c₁ ≤ (log 3)/2`; three unit discs cover `|Im − T| ≤ 1.866` | holds |
| 4.1 (b) | `q ≤ e^l`, `|s| ≤ e^l`; real `χ` zero-free on `[1 − 1/l, 1)` | `q(|t|+3) ≤ e^{2l+2}`; `|s − β₁| ≥ 1/l − l^{−25} ≥ 1/(2l)`; bound `C₁(2l+2)² + 2l ≤ 2l^{25}` for large `l` | holds |
| 4.1 (c) | `β₁ ≥ 1 − l^{−25}`; supposition with `c₂` | `E_χ(β₁) = 0` inside the region of 1.4 (b); `1 − β₁ ≥ c₂/log q′ ≥ c₂/l`, bound `C₁(2l+2)² + 2l/c₂` | holds |
| 4.2 (a) | `R_q` of OneSidedPrimeSumBounds §0.1; `q = 1` | `Σλ(n)(1/n − 1/y) = ∫₁^y S t^{−2}`, so `R_q = ∫₁^y 𝓔 t^{−2} − c_q`; `G_q(s) = s∫𝓔 t^{−s−1}`; `Σ_b (b/d) = 0`; `R_q = −∫_y^∞ = O((log y)^{1−A})` | holds |
| 4.2 (b) | `W ≥ 1`, `n ≤ W^A ≤ U^A`, `n = 1` | main term `≥ (1 − 1/e)e^{U+W}/((U+W)n) ≥ 0.316e^{U+W}/U^{A+1}`; error `O(e^{U+W}U^{−A−2})` | holds; threshold depends on `A` only |
| 4.2, classical form suffices | signatures `siegel_walfisz`, `siegel_walfisz_primeCount` | both read `∃ C > 0, ∀ᶠ x, ∀ q ≤ (log x)^B`: no effectivity in the type | holds; §0.34 not used |
| 4.3 (a), (b) | `β = 1/2 + 9δ`; `ε = 0.001, 0.1, 1` | `(3+ε)/(89+18ε) = 0.03371, 0.03414, 0.03738`, infimum `3/89 = 0.033708`; `1/2 + 27/89 = 0.8034 > 4/5`; `ν ≤ φ(q)·Σ N` | holds |
| 4.3 (c) | `β = 4/5`; §8.4, §2.7c, §5.29 | exponent `(5+ε)/5 > 1`; `σ ≥ 39/40`; `δ₀ < 1/12`; a mean value, no density | holds |
| 4.4 (a) | trivial mod 1 at `−2`; odd `χ` at `−1`; `s = 0`, `j = 0` | `s + j = −2`: simple zero; `s + j = 0`: simple zero; `s = 0` excluded by `Re s < 0` | holds; gives 1.2 |
| 4.4 (b) | `η = 1/l`, `q′ ≤ e^l`, `|s| ≤ 3e^l` | exponent `≤ 1/l`, base `≤ e^{2l}`, factor `≤ e²`; `ζ(1+1/l) ≤ 1+l`; deleted `≤ C·l^{e/log 2}`, `e/log 2 = 3.92`; Cauchy at radius `1/(2l)` | holds, `κ = 5` suffices |
| 4.4 (c) | mod 5 odd quartic, `t = 0.3`; mod 7 even cubic, `t = 0.4`; mod 7 odd sextic, `t = 0.25`; mod 13 odd, `t = 0.2` | both sides `0.134733+0.004081i`; `0.331535−0.089316i`; `0.147786+0.012468i`; `0.080306+0.027218i`; conjugate `ε` differs in each | holds |
| 4.4 (c) against HalfIntegralWeightModularForms §4.1 | `t = 1`, `z = iu²/2` | Fricke gives `θ_χ(1/(ru)) = g(ψ)r^{−1/2}θ_χ̄(u)`, `g` the Gauss sum: `ε = τ/√r` | consistent |
| 1.2, 1.4, 2.1, 2.2, 3.5 *In standard terms* | as 4.4 (a), 4.1, 4.2, 4.3 | each restates its Layer 4 section with the same range and constants | consistent |
| Headlines 1.2, 1.4 (c) ×2, 2.1, 2.2 (c), 3.5 (b) in `Suggested.lean` | one-tactic probe (`simp`, `rfl`, `infer_instance`) on a copy | 6 of 6 not closed; types agree with README statements; file unchanged by the pull request | no padding |

- Previous review: no finding to repair. Its four small corrections, format note and question concern text this head leaves as it was; each was checked again and stands above.
- Source locators checked against a text: none (see Not verifiable).
- Cross-roadmap citations resolved on main (OneSidedPrimeSumBoundsAndAdmissibleData at this head): 22 sections, all present with the statements claimed, among them AnalyticNumberTheoryPartI §§0.18, 0.30a, 0.32, 0.33a, 0.34, 1.7, 3.17; ZerosOfLFunctions §§4.4, 6.2, 6.4; ExplicitZetaBounds §§3.2, 8.4.
- Library declarations opened at the pin: 12 in Mathlib (`LFunction_changeLevel`, `DirichletContinuation.lean:149`; `rootNumber`, :279; `LFunction_ne_zero_of_one_le_re`, `Nonvanishing.lean:404`; `norm_gaussSum_stdAddChar`, :460; `LFunction_eq_zero_iff_of_re_nonpos`, :468; `not_summable_residueClass_prime_div`, `PrimesInAP.lean:379`; and six more), 4 in Tau Ceti.
- Automatic checks: all passed. Dependency check: `depcheck: 43 roadmaps, 369 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: six `declaration uses sorry` warnings and nothing else; no `set_option`, no `lemma`.
- Record: the three layers of the merge base keep their ids and titles; 15 headings there, 20 here, none removed; Layer 4 and 4.1–4.4 added. No file outside the family's folders is changed.
- Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, QuadraticTwistSelectionOverPrimes, RiemannHypothesisStatementsAndConsequences, QuasiRiemannHypothesis, GeneralizedRiemannHypothesisFromWindowBounds; nothing shared. Layer 4 cites the owners of the classical theorems and states only the implications to 1.2–3.5.

Source independence: changed passages only; 0 passages compared with a source text, since Montgomery–Vaughan, Jutila and Heath-Brown have no legal copy and Davenport has no locator; the changed text states its results through roadmap sections and Mathlib. Largest share: Montgomery–Vaughan, 11 of 20 source citations. Arrangement: Layer 4's sections follow Layers 1–3 (4.1 for 1.4, 4.2 for 2.1–2.2, 4.3 for 3.5, 4.4 for 1.2, 1.3, 3.2), citing chapters 11, 11, none, 10 in that order, not a run of that book's chapters; its table of contents was not opened.

Research link: the roadmap supplies the analytic inputs of [ShortProof]'s route to the Riemann hypothesis for Dirichlet L-functions; Layer 4 ties them to the classical zero-free region with exceptional zero and Siegel–Walfisz (Montgomery–Vaughan 2007), Rademacher's convexity bound and the density estimates of Jutila and Montgomery. Rests on the README and the supplier sections read.

## Not verifiable

- Montgomery and Vaughan, *Multiplicative Number Theory I* (2007): Corollaries 10.3, 10.8, 11.19, Lemma 10.15, Section 6.2, chapters 10 and 11, cited in the Origins of 1.2, 1.3, 1.4, 2.1, 2.2, 3.2, 4.1, 4.2, 4.4. No legal copy: the publisher's page is in no licence class.
- Davenport, *Multiplicative Number Theory* (Origins of 3.2 and 4.4): no locator to check.
- Jutila (1975) and Heath-Brown (1995) (Origins of 3.4, 3.5; the question above): no legal copy found by the previous round or this one.

## Source issues

- none

## For the human reviewers

- Not tested: Montgomery–Vaughan, *Multiplicative Number Theory I*, has the largest share of the source citations (11 of 20) and could not be read legally; the changed Origins of 4.1, 4.2, 4.4 were not compared with it.
- Scope: 4.1 (c) and 4.2 name AnalyticNumberTheoryPartI §0.34, on main, which states as a target `(1 − β)log q ≥ c_LS` for every real primitive character. This README treats it as a supposition and uses it nowhere.

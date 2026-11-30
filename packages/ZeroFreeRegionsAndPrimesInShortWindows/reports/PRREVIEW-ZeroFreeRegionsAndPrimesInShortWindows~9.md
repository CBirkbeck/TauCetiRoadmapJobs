# Review of ZeroFreeRegionsAndPrimesInShortWindows (pull request #3298 at 2d8dc9a)
Folder: `TauCetiRoadmap/ShortGRH/ZeroFreeRegionsAndPrimesInShortWindows/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 16 lines changed since `1baa1ad`; the previous review had no finding. The proof route of 4.2 (a) now carries the passage from the twisted prime sum `𝓔_q` to the prime number theorem for `R_q`, and each step is correct: I rederived the two identities and the choice `A = B + 2`, and recomputed them for three pairs `(q, d)`. The folder is accepted. There is one small correction and there are three format notes, none blocking: the description still does not name the suppliers Layer 4 adds. Two points are left to the human reviewers, as before.

## C01 — The description does not say which suppliers Layer 4 brings into this roadmap

Carried from the previous review. The description lists the suppliers gained by a dozen other roadmaps, section by section, and for this folder has only the bullet that begins "ZeroFreeRegionsAndPrimesInShortWindows (Layer 4). The classical zero-free region …". At the merge base its *Needs:* lines named ClassicalArithmeticCompletion and ExplicitCharacterSumsAndSieves only. At this head the *Needs:* lines of 4.1–4.4 add five roadmaps, all on main:

- ZerosOfLFunctions §§4.4, 6.2, 6.4
- AnalyticNumberTheoryPartI §§0.30, 0.32, 0.33, 1.7, 3.17
- ExplicitZetaBounds §3.2
- HalfIntegralWeightModularForms §4.1
- RiemannHypothesisStatementsAndConsequences §9.4

One bullet in the form of the others would do: "ZeroFreeRegionsAndPrimesInShortWindows gains five suppliers, all on main and named only by the *Needs:* lines of its Layer 4: …".

## N01 — The route of 4.2 (a) now uses the definitions of OneSidedPrimeSumBoundsAndAdmissibleData §0.1, which the *Needs:* line of 4.2 does not name

The new sentences take `λ_q`, `G_q`, `c_q` and `R_q` from that section (README line 670), and the *Needs:* line (line 717) lists 2.1, 2.2, AnalyticNumberTheoryPartI §0.32 and `legendreSym`. That roadmap consumes this one (its §6.2 needs 2.1 and 1.4 here), so naming §0.1 as a need would make the two cite each other. The four definitions are short; would the author write them in a clause of 4.2 (a) ("with `λ_q(n) = Λ(n)(1 − (n/d))` on `n ≡ 1 (mod q)`, …, as in OneSidedPrimeSumBoundsAndAdmissibleData §0.1"), so that the route reads without the later roadmap?

## N02 — 4.4 (c) has no Check that pins the root number against its conjugate

Carried from the previous review. A real character cannot tell `ε(χ)` from `ε(χ̄)`. For the odd quartic character modulo 5 with `χ(2) = i`, at `t = 0.3`, both sides of `θ_χ(1/(5t)) = ε(χ)θ_χ̄(t)` equal `0.134733 + 0.004081i`, while `ε(χ̄)θ_χ̄(t) = 0.063904 − 0.118684i`. This would make a Check.

## N03 — The Origin of 3.2 cites Davenport without the locator that 4.4 gives

Carried from the previous review. 4.4 (line 776) reads "2nd edition (1980), chapter 9"; the Origin of 3.2 (line 409) cites the same book for the same formula with no edition or chapter.

## Questions for the author

- Carried from the previous reviews: does Jutila (1975) or Heath-Brown (1995) state a zero-density estimate over real primitive characters of conductor at most `D` that saves a power of `D` at every `σ > 1/2`, and does it or its method cover the twists `ψ·(·/d)` by a fixed `ψ`? Then 4.3 (c) could name it for the range near `1/2`. What stopped me: no legal copy of either paper.

## Previous findings

The previous review, of `1baa1ad`, had no finding. Its small corrections and format notes:

- C01 — not repaired: the description still has, for this folder, only the bullet "ZeroFreeRegionsAndPrimesInShortWindows (Layer 4). The classical zero-free region …". Written again as C01.
- C02 — repaired: "`R_q(y) = ∫₁^y 𝓔_q(t)t^{−2} dt − c_q` for `y ≥ 1`", "`c_q = Re G_q(1) = G_q(1)` is that integral", "with `A = B + 2`", in the proof route of 4.2 (a); `𝓔_q` is now defined for `t ≥ 1`. The repair raises N01.
- N01 — not repaired: 4.4 (c) has no Check. Written again as N02.
- N02 — not repaired: the Origin of 3.2 reads "adapted from Davenport, *Multiplicative Number Theory*, and Montgomery and Vaughan". Written again as N03.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.2 (a) route, `R_q(y) = ∫₁^y 𝓔_q t^{−2} dt − c_q` | `(q, d, y)` = `(1, 3, 10³)`, `(4, 3, 2·10⁶)`, `(3, 5, 10⁵)`; both sides plus `c_q` | sum form and integral form: `−1.208443`; `−0.950970`; `−1.102366`, equal to six places in each | holds |
| 4.2 (a) route, `G_q(s) = Σ λ_q(n)n^{−s} − s/(φ(q)(s − 1))` | definition of `G_q` in the supplier's §0.1; `ψχ_K` never principal as `d ∤ q` | `φ(q)^{−1}(−1/(s − 1) − 1) = −s/(φ(q)(s − 1))`; only the principal `ψ` contributes `1/(s − 1)` | holds |
| 4.2 (a) route, `G_q(s) = s∫₁^∞ 𝓔_q t^{−s−1} dt` and the limit at `1` | main term; domination for real `s ≥ 1` | `s∫₁^∞ t^{−s} dt/φ(q) = s/(φ(q)(s − 1))`; `|𝓔_q|t^{−s−1} ≤ |𝓔_q|t^{−2}`, integrable for `A > 1` | holds |
| 4.2 (a) route, `c_q = ∫₁^∞ 𝓔_q t^{−2} dt`, so `R_q → 0` | `q = 1`, `d = 3`: `c₁ = −1 − γ + (L′/L)(1, χ₋₃) = −1.208934` | `R₁(10³) = 0.000491`; `R₁(2·10⁶) = 0.000001` | holds |
| 4.2 (a) route, `A = B + 2` and the threshold | `(B, C)` = `(1, 5)`, `(3, 40)` at `log y = C/(B + 1)` | `C(log y)^{−B−1}/(B + 1)` = `0.4`, `0.001`; `(log y)^{−B}` = `0.4`, `0.001`: equality at the threshold | holds |
| 4.2 (a), `𝓔_q` for `t ≥ 1` | `1 ≤ t < 2` | `ψ = 0` there, `𝓔_q(t) = −t/φ(q)`, bounded; the bound is still claimed for `t ≥ 2` only | holds |

The rows for the statements the change does not touch stand as in the previous review, of `1baa1ad`.

- Source locators checked against a text: none (see Not verifiable); the change adds no source locator.
- Cross-roadmap citations resolved: OneSidedPrimeSumBoundsAndAdmissibleData §0.1 at this head (its README lines 142–166: `λ_q`, `E_ψ`, `G_q`, `c_q`, `R_q`, and the continuation of `Σ λ_q(n)n^{−s} − s/(φ(q)(s − 1))`); its §6.2 still cites 4.2 (a) here (line 1147).
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: six `declaration uses sorry` warnings and nothing else; the file is unchanged since `1baa1ad`.
- Record: the change adds, removes or renames no heading; Layers 1–4 keep their ids and titles. No file outside the family's folders is changed; the four sibling READMEs changed since `1baa1ad` do not touch a section this roadmap cites.
- Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, QuadraticTwistSelectionOverPrimes, RiemannHypothesisStatementsAndConsequences, QuasiRiemannHypothesis, GeneralizedRiemannHypothesisFromWindowBounds; nothing shared. The change adds no object: `R_q`, `G_q`, `c_q` stay owned by OneSidedPrimeSumBoundsAndAdmissibleData §0.1.

Source independence: changed passages only; 0 passages compared with a source text, since the added sentences cite no source and derive their identities from a roadmap section; Montgomery–Vaughan and Davenport have no legal copy. Largest share: Montgomery–Vaughan, 11 of 20 source citations. The change adds, removes and reorders no layer, so the arrangement was not compared again; that book's table of contents was not opened.

Research link: the roadmap supplies the analytic inputs of [ShortProof]'s route to the Riemann hypothesis for Dirichlet L-functions; Layer 4 ties them to the classical zero-free region with exceptional zero and Siegel–Walfisz (Montgomery–Vaughan 2007), Rademacher's convexity bound and the density estimates of Jutila and Montgomery. Rests on the README and the supplier sections read.

## Not verifiable

- Montgomery and Vaughan, *Multiplicative Number Theory I* (2007): Theorem 11.3 (4.1), §10.1 (4.4), Corollary 11.19 (4.2). No legal copy.
- Davenport, *Multiplicative Number Theory*, 2nd edition (1980), chapter 9 (4.4): no legal copy.
- Jutila (1975) and Heath-Brown (1995) (the question above): no legal copy.

Automatic checks set aside as false positives: when the checks are run on this folder alone, the check for changes outside the folder lists the sibling folders of the ShortGRH family, which are this pull request's own roadmaps; nothing outside the family is changed.

## Source issues

- none

## For the human reviewers

- Not tested: Montgomery–Vaughan, *Multiplicative Number Theory I*, has the largest share of the source citations (11 of 20) and could not be read legally; the Origins of 4.1, 4.2 and 4.4 were not compared with it.
- Scope: 4.1 (c) and 4.2 name AnalyticNumberTheoryPartI §0.34, on main, which states as a target `(1 − β)log q ≥ c_LS` for every real primitive character. This README treats it as a supposition and uses it nowhere.

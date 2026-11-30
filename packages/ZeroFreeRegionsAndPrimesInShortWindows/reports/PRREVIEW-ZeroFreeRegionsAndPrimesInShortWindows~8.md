# Review of ZeroFreeRegionsAndPrimesInShortWindows (pull request #3298 at 1baa1ad)
Folder: `TauCetiRoadmap/ShortGRH/ZeroFreeRegionsAndPrimesInShortWindows/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 81 lines changed since `b61272b`; the previous review had no finding. The restated 4.2 (a), a bound for the twisted prime sum `𝓔_q` that needs nothing from OneSidedPrimeSumBoundsAndAdmissibleData, is correct: I recomputed the identity with `Σ λ_q(n)` for four pairs `(q, d)` and the tail integral. The new sentences about that roadmap's §3.7 and §6.2 agree with its text at this head, so the folder is accepted. There are two small corrections and two format notes, none blocking: the description still does not name the suppliers Layer 4 adds, and the last step of 4.2 (a), from `𝓔_q` to `R_q`, is now a clause that no section carries in full. Two points are left to the human reviewers, as before.

## C01 — The description does not say which suppliers Layer 4 brings into this roadmap

The description lists the suppliers gained by a dozen other roadmaps, section by section, and none for this folder. At the merge base its *Needs:* lines named ClassicalArithmeticCompletion and ExplicitCharacterSumsAndSieves only. At this head the *Needs:* lines of 4.1–4.4 (README lines 653, 709, 758, 816) add five roadmaps, all on main:

- ZerosOfLFunctions §§4.4, 6.2, 6.4
- AnalyticNumberTheoryPartI §§0.30, 0.32, 0.33, 1.7, 3.17
- ExplicitZetaBounds §3.2
- HalfIntegralWeightModularForms §4.1
- RiemannHypothesisStatementsAndConsequences §9.4

One bullet in the form of the others would do: "ZeroFreeRegionsAndPrimesInShortWindows gains five suppliers, all on main and named only by the *Needs:* lines of its Layer 4: …".

## C02 — The step from `𝓔_q` to the prime number theorem for `R_q` is asserted in 4.2 (a) and carried in full nowhere

A reader who follows the citation of 4.2 (a) from OneSidedPrimeSumBoundsAndAdmissibleData §6.2 ("by orthogonality and partial summation", its README line 1148), or from 2.1 here (line 306), finds the bound for `𝓔_q` proved and the passage to `R_q` in one clause (line 685: "partial summation, with the constant `c_q` fixed by the Dirichlet series of `λ_q`, turns this bound into …"). The claim is true: `R_q(y) = ∫₁^y 𝓔_q(t)t^{−2} dt − c_q` (that roadmap's §0.1, method of (c)), `c_q = G_q(1) = ∫₁^∞ 𝓔_q(t)t^{−2} dt` by its §0.2, so `|R_q(y)| ≤ ∫_y^∞ |𝓔_q|t^{−2} dt ≤ C(log y)^{1−A}/(A − 1)`, and `A = B + 2` gives `(log y)^{−B}` for large `y`. But the two identities are written neither here nor there.

Either roadmap could carry them, at the author's choice: one sentence in OneSidedPrimeSumBoundsAndAdmissibleData §6.2 or §7.4 with the two identities and `A = B + 2`, citing 4.2 (a) for the tail bound (this keeps supply in one direction); or the same sentence here, in the remark after the statement.

## N01 — 4.4 (c) has no Check that pins the root number against its conjugate

Carried from the previous review. A real character cannot tell `ε(χ)` from `ε(χ̄)`. For the odd quartic character modulo 5 with `χ(2) = i`, at `t = 0.3`, both sides of `θ_χ(1/(5t)) = ε(χ)θ_χ̄(t)` equal `0.134733 + 0.004081i`, while `ε(χ̄)θ_χ̄(t) = 0.063904 − 0.118684i`. This would make a Check.

## N02 — The Origin of 3.2 cites Davenport without the locator that 4.4 now gives

The Origin of 4.4 (line 768) now reads "2nd edition (1980), chapter 9"; the Origin of 3.2 (line 409) cites the same book for the same formula with no edition or chapter.

## Questions for the author

- Carried from the previous review: does Jutila (1975) or Heath-Brown (1995) state a zero-density estimate over real primitive characters of conductor at most `D` that saves a power of `D` at every `σ > 1/2`, and does it or its method cover the twists `ψ·(·/d)` by a fixed `ψ`? Then 4.3 (c) could name it for the range near `1/2`. What stopped me: no legal copy of either paper.

## Previous findings

The previous review, of `b61272b`, had no finding. Its small corrections and format note:

- C01 — not repaired: the description still has, for this folder, only the bullet "ZeroFreeRegionsAndPrimesInShortWindows (Layer 4). The classical zero-free region …". Written again as C01, with the list as it is at this head.
- C02 — repaired: "*Needs:* 2.1, 2.2; AnalyticNumberTheoryPartI §0.32 (Siegel–Walfisz theorem); Mathlib `legendreSym`" (4.2); the *Needs:* line of 4.3 no longer names ExplicitZetaBounds §8.4, QuadraticTwistSelectionOverPrimes §2.7c or AnalyticNumberTheoryPartII §5.29.
- C03 — repaired: 4.2 (a) is stated for `𝓔_q(t) = ψ(t; 1, q) − Σ_{1≤b<d} (b/d)·ψ(t; a_b, qd) − t/φ(q)`, and its *Needs:* line names no section of OneSidedPrimeSumBoundsAndAdmissibleData. What the repair leaves open is C02 above.
- C04 — repaired for 4.1 and 4.4: "Theorem 11.3"; "Davenport, *Multiplicative Number Theory*, 2nd edition (1980), chapter 9; Montgomery and Vaughan, §10.1". The same citation in 3.2 is N02.
- N01 — not repaired: 4.4 (c) has no Check. Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.2 (a), `𝓔_q(t) = Σ_{n≤t} λ_q(n) − t/φ(q)` | `(q, d, t)` = `(1, 3, 20000)`, `(4, 3, 20000)`, `(16, 7, 50000)`, `(3, 5, 20000)` | both sums: `19927.580966`; `9992.955697`; `6087.709027`; `10033.637715`. `𝓔_q` = `−72.4`, `−7.0`, `−162.3`, `33.6` | holds |
| 4.2 (a), classes `a_b` and main term | same four pairs; `q = 1` | every `a_b` prime to `qd`; `Σ_{1≤b<d} (b/d) = 0` in each, so the twisted main terms cancel | holds |
| 4.2 (a), tail integral | `(A, y)` = `(2, 3)`, `(3.5, 10)` | `∫_y^∞ (log t)^{−A} dt/t` = `0.910239`, `0.049719`; `(log y)^{1−A}/(A − 1)` = `0.910239`, `0.049719` | holds |
| 4.2 (a), bound for every `t ≥ 2` | `t = 2`; signature `siegel_walfisz` at fixed `q`, `qd` | `log 2 > 0`, `𝓔_q` bounded on `[2, T]`; signature: `∀ᶠ x`, `IsUnit a`, error `C·x·(log x)^{−A}` | holds |
| 4.2 (a), passage to `R_q` | `A = B + 2` | `R_q(y) = −∫_y^∞ 𝓔_q t^{−2}`; bound `C(log y)^{−1−B}/(B + 1) ≤ (log y)^{−B}` for large `y` | holds; see C02 |
| Overview, Conventions, 2.1, Downstream: citations of OneSidedPrimeSumBoundsAndAdmissibleData §3.7, §6.2 | that README at this head, lines 789–827, 1114–1161 | §3.7 uses 2.2 (c) with modulus `q₀d`, `A = n₀ + 7`, for `p₀`, `p₁`, `N ≡ 1 (mod (q₀d)^{2s+12})`; §6.2 uses 2.1 with 1.4 (c) at `q = q₀`, `1` | agree |

The rows for the statements the change does not touch stand as in the previous review, of `b61272b`.

- Source locators checked against a text: none (see Not verifiable).
- Cross-roadmap citations resolved: AnalyticNumberTheoryPartI §0.32 on main (README line 738; `siegel_walfisz`, `siegel_walfisz_primeCount`, its `Suggested.lean` lines 328, 336); OneSidedPrimeSumBoundsAndAdmissibleData §§0.1, 0.2, 3.2, 3.7, 6.2 at this head.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: six `declaration uses sorry` warnings and nothing else; the file is unchanged since `b61272b`.
- Record: the change adds, removes or renames no heading; Layers 1–4 keep their ids and titles. No file outside the family's folders is changed.
- Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, QuadraticTwistSelectionOverPrimes, RiemannHypothesisStatementsAndConsequences, QuasiRiemannHypothesis, GeneralizedRiemannHypothesisFromWindowBounds; nothing shared. The change adds no object; 4.2 (a) cites AnalyticNumberTheoryPartI §0.32 for the Siegel–Walfisz theorem.

Source independence: changed passages only; 0 passages compared with a source text, since Montgomery–Vaughan and Davenport have no legal copy; the changed text states its results through roadmap sections. Largest share: Montgomery–Vaughan, 11 of 20 source citations. The change adds, removes and reorders no layer, so the arrangement was not compared again; that book's table of contents was not opened.

Research link: the roadmap supplies the analytic inputs of [ShortProof]'s route to the Riemann hypothesis for Dirichlet L-functions; Layer 4 ties them to the classical zero-free region with exceptional zero and Siegel–Walfisz (Montgomery–Vaughan 2007), Rademacher's convexity bound and the density estimates of Jutila and Montgomery. Rests on the README and the supplier sections read.

## Not verifiable

- Montgomery and Vaughan, *Multiplicative Number Theory I* (2007): the new locators Theorem 11.3 (4.1) and §10.1 (4.4), and Corollary 11.19 (4.2). No legal copy.
- Davenport, *Multiplicative Number Theory*, 2nd edition (1980), chapter 9 (4.4): no legal copy.
- Jutila (1975) and Heath-Brown (1995) (the question above): no legal copy.

## Source issues

- none

## For the human reviewers

- Not tested: Montgomery–Vaughan, *Multiplicative Number Theory I*, has the largest share of the source citations (11 of 20) and could not be read legally; the changed Origins of 4.1 and 4.4 were not compared with it.
- Scope: 4.1 (c) and 4.2 name AnalyticNumberTheoryPartI §0.34, on main, which states as a target `(1 − β)log q ≥ c_LS` for every real primitive character. This README treats it as a supposition and uses it nowhere.

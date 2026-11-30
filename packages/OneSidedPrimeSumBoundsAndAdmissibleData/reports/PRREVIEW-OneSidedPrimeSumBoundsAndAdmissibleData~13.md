# Review of OneSidedPrimeSumBoundsAndAdmissibleData (pull request #3298 at 1baa1ad)
Folder: `TauCetiRoadmap/ShortGRH/OneSidedPrimeSumBoundsAndAdmissibleData/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 102 lines changed since `7660caf`. The change moves 3.7 and 6.2 off the Siegel–Walfisz theorem onto ZeroFreeRegionsAndPrimesInShortWindows §§2.2 (c), 2.1 and 1.4 (c), states the transform of the remainder in 0.2, and writes out the route of 7.4 (b). I recomputed each changed passage: the transform identity, the hypotheses of the Tauberian theorem for `v ↦ R_q(e^v)` and `F(s) = G_q(s)/s`, the ranges of the windows in 3.7 and the bound of 7.4 (b) all hold as written. Accepted, with no finding; there are two small corrections, both to the description, and four format notes, none blocking. Two points are left to the human reviewers.

## C01 — The description does not say that 6.2 drops its citation of RieszSumsOverPrimesAndExceptionalZeros

The section "One change to the route" of the description says that 3.7 and 6.2 no longer cite AnalyticNumberTheoryPartI §0.32. The *Needs:* line of 6.2 at the merge base also named RieszSumsOverPrimesAndExceptionalZeros §1.4i (the prime number theorem for the Riesz remainder of a character); at this head the README names that roadmap nowhere, so the roadmap loses it as a supplier, together with AnalyticNumberTheoryPartI. The description mentions that roadmap only in the count of items leaving the generated list.

A sentence such as this would complete it: "The *Needs:* line of 6.2 also drops RieszSumsOverPrimesAndExceptionalZeros §1.4i; OneSidedPrimeSumBoundsAndAdmissibleData no longer names AnalyticNumberTheoryPartI or RieszSumsOverPrimesAndExceptionalZeros."

## C02 — The description places the passage from the Chebyshev sum to `R_q` in 6.2, which now only points back to ZeroFreeRegionsAndPrimesInShortWindows §4.2 (a)

In the bullet on ZeroFreeRegionsAndPrimesInShortWindows the description says "the passage from that sum to the remainders `R_q` of that roadmap is in its §6.2". At this head 6.2 does not carry that passage: its paragraph *In standard terms* (line 1146) says that the prime number theorem for `R_q` "also follows from the Siegel–Walfisz theorem … by orthogonality and partial summation (ZeroFreeRegionsAndPrimesInShortWindows §4.2 (a))", and it is §4.2 (a) of that roadmap that states the partial summation, with `c_q` fixed by the Dirichlet series of `λ_q`. The sentence would be right as: "the passage from that sum to the remainders `R_q` is stated in its own 4.2 (a); OneSidedPrimeSumBoundsAndAdmissibleData §6.2 cites it as a comparison and does not use it."

## N01 — The symbol `C_q` is reused for an arbitrary constant

In 7.4 (e) and in its echo in 0.2 the hypothesis is `|R_q(y)| ≤ C_q·y^{β−1}`, while (c) and (d) introduce `C_q` as the constant those items produce. (e) holds for any constant; "for some constant `C`" would say so.

## N02 — The docstring of `Suggested.lean` does not mention Layer 7

The module docstring lists, layer by layer, what the file does not state, and the list stops at Layer 6. A line saying that the comparisons of Layer 7 are not stated there, and why, would keep the list complete.

## N03 — The letter `m` has two meanings within three lines of the method of 3.7

Line 798 says that the modulus `q₀d` is "written `m` there", and the next sentence uses `24m log b` and `m ≤ 2^s` for the rank `m` of the data. Writing "its modulus" for the first, as the *Needs:* line does, would remove the clash.

## N04 — The *Needs:* line of 6.2 keeps a citation for a step that the method now takes from 0.2

The line ends with RiemannHypothesisStatementsAndConsequences §8.4a "for the value of the constant"; the method now obtains `F(1) = G_q(1) = c_q` from the transform stated in 0.2, whose own *Needs:* line names §8.4a.

## Previous findings

The previous report, of `7660caf`, was an acceptance with no finding (no R01). Its other remarks:

- C01 (the description did not name the suppliers this roadmap gains) — repaired: the description now has a sentence naming ArakelovGeometryAndAbelianHeights §§1.1–1.3, DiophantineApproximationAndTranscendence §0.2 and AdelicUnitaryGroupsAndAlgebraicModularForms §8.6 (a), (b).
- N01 (`C_q` in 7.4 (e)) — not repaired: the passage is unchanged; written again as N01.
- N02 (docstring and Layer 7) — not repaired: `Suggested.lean` is unchanged; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 0.2, the transform of the remainder | termwise, `Re s > 2`; `q = 1` | sum: `D(s)/(s(s−1))`, `D = s/(φ(q)(s−1)) + G_q`; log term `−1/(φ(q)(s−1)²)` cancels; constant `−c_q/(s−1)`; total `(G_q(s)/s − c_q)/(s−1)` | holds |
| 0.2, absolute convergence | 0.1 (c) at `y = 1`, `z = e^v` | `|R_q(e^v) − R_q(1)| ≤ 13(e^v − 1)`; integrand `≤ (|R_q(1)| + 13e^v)e^{(1−Re s)v}`, integrable iff `Re s > 2` | holds |
| 0.2, `G_q(1)` real | conjugate pairs | `(ψχ_K)‾ = ψ̄χ_K`, `E_{ψ̄}(1) = conj E_ψ(1) ≠ 0`; the sum over `ψ` is its own conjugate | holds |
| 6.2, hypotheses of ZeroFreeRegionsAndPrimesInShortWindows §2.1 | `R(v) = R_q(e^v)`, `F = G_q/s`, `A = 26` | Lipschitz: `13(e^t − 1) ≤ 26t` on `[0,1]` (`e − 1 ≈ 1.718 ≤ 2`); `(F(s) − F(1))/(s−1)` = transform, as `F(1) = c_q`; conclusion `|R_q(e^u)| ≤ u^{−B}` | holds |
| 6.2, bound for `F` from §1.4 (c) | `φ(q)` characters and `φ(q)` twists | `|G_q| ≤ φ(q)^{−1}(φ(q)·4l^{25} + 1) ≤ 4l^{25} + 1`; `|s| ≥ 1/2`: `|F| ≤ 8l^{25} + 2 ≤ 10l^{25} ≤ l^{26}` for `l ≥ 10`; `l^{−26} ≤ l^{−25}` | holds |
| 6.2, parameters meet the hypotheses | `q = q₀`, `q = 1` | `d > 64` odd (2.1 (a)); `q₀ | q₁(s)`, `gcd(q₁(s), d) = 1` (2.1 (d)); `q = 1` prime to `d` | holds |
| 3.7 (sample), windows of §2.2 (c) with `m = q₀d`, `A = n₀ + 7` | large `x`, `W = x^{ε/6}` | `16 | q₀` so `4 | q₀d`; `k = 2s + 12 ≥ 2`; `log q₂² ≤ (64 log x + 12)·q₀d ≤ 99q₀d log x < log W^{n₀}`; `2^s ≤ 2^{22}x^{11} ≤ W^{n₀}`; `24m(W⁶ + 1) ≤ W^{n₀+7}` for `W ≥ 25`; `U ≥ 10 log b ≥ W` | holds |
| 3.7, the level window | 3.3 (e) | `m log b ≤ log N₋ ≤ 24m log b`, `m ≥ 10⁴`; window length `W ≤ W³ ≤ √(log b)` | holds |
| 7.4 (b), route | `ψ` principal mod 2; general `q′` | difference `Σ_p log p(Σ_{p^k≤y} a^k + yΣ_{p^k>y} a^k p^{−k})`; tail `≤ y p^{−k₀}·p/(p−1) ≤ 2`; total `≤ (log q′/log 2) log y + 2 log q′ ≤ 2(1 + log y) log q′`; mod 2: `log 2(⌊log₂ y⌋ + 2y/2^k)` | holds |
| Headlines 0.2, 6.2 (c), 6.3 conditional (Lean, unchanged) | elaboration | three `declaration uses sorry` warnings, nothing else; file unchanged since `7660caf` | stated |

The rows of the previous review, of `7660caf`, for the untouched statements stand as they are there.

- Formal-proof locators opened at commit `72fead1`: `New.ofReal_re_logDerivMean_one` (New/Reduction/Zeros/PrimeError, odd `d`, `q` prime to `d`: `G_q(1)` real), `New.integral_primeRemainder` (same file, `2 < Re s`, the identity of 0.2), `New.eventually_abs_primeRemainder_le` (New/Reduction/Zeros/PrimeNumberTheorem: the Tauberian theorem applied to `F = G_q/s`, bound `l^26`), `New.exists_prime_modEq_one_log_mem` (Lib/Analytic/Primes, `4 ∣ M`, `1 < k`, used in New/Reduction/Data/Existence with `A = n + 7`).
- 6 cross-roadmap citations resolved at this head and on main: ZeroFreeRegionsAndPrimesInShortWindows §1.4 (c), §2.1, §2.2 (c), §3.5, §4.2 (a) (statements as cited; `4 ∣ m`, `k ≥ 2`, `m^k ≤ W^A`, `W ≤ U ≤ W^A`), and that roadmap's own list of consumers, which names 0.2, 3.7 and 6.2 with the same sections. No new library name in the diff.
- The record: the diff adds, removes or renumbers no layer or item; the statements of 3.7, 6.2 and 7.4 are unchanged, 0.2 gains one displayed identity.
- Overlap check: read ZeroFreeRegionsAndPrimesInShortWindows (head and main), and the scope of RiemannHypothesisStatementsAndConsequences and GeneralizedRiemannHypothesisFromWindowBounds as in the previous review; the prime number theorem for `R_q` is owned here (6.2, by the route), its derivation from Siegel–Walfisz is the comparison ZeroFreeRegionsAndPrimesInShortWindows §4.2 (a), the Tauberian theorem, the zero-free region and the windows are owned there and cited. Nothing else shared.
- Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`. No file outside the ShortGRH family is changed.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` the only warning.
- Source independence: changed passages only: 4 passages (0.2 transform, method of 3.7, method of 6.2, route of 7.4 (b)) compared with 2 texts ([ShortProof] docstrings of the four declarations above; ZeroFreeRegionsAndPrimesInShortWindows §§1.4, 2.1, 2.2, 4.2), none shared beyond formulas; largest share [ShortProof], which carries nearly all external locators of the README; no layer added or reordered, so the arrangement was not compared again.
- Research link: the end theorems 6.3–6.4 are the Riemann hypothesis for Dirichlet L-functions and for `ζ`, by the route of [ShortProof] with Landau's theorem (Landau 1905). Layer 7 ties the route's objects to the explicit formula for Riesz remainders, Arakelov degrees and Weil heights. Rests on the README's overview and References.

## Not verifiable

- "[ShortProof] states no such comparison" (Origins of 7.1, 7.2, 7.4) and "[ShortProof] proves the implications 1.1 (f) and 1.1 (g), and states no comparison" (Origin of 7.3): negative statements about a whole repository, in untouched text; only the four files named above were opened.

## Source issues

- none

## For the human reviewers

- Scope: the route follows [ShortProof], which the References describe as a Lean formalization of RH and GRH in a GitHub repository at commit `72fead1`; no refereed publication is cited for the route. The change replaces citations of Siegel–Walfisz by sections of the family.
- Not tested: [ShortProof], the source with the largest share of locators, was opened only at the four declarations the changed passages cite; its arrangement was not compared with the README's.

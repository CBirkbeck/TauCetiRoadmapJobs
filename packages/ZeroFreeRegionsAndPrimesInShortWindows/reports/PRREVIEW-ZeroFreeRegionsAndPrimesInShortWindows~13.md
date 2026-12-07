# Review of ZeroFreeRegionsAndPrimesInShortWindows (pull request #3533 at 803f4cc)
Folder: `TauCetiRoadmap/ShortGRH/ZeroFreeRegionsAndPrimesInShortWindows/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 15 lines changed since `619b15a`, with the pull request's title and description read against this head. The three small corrections of the previous review that concerned the README (which statements pass through the published theorems, the sentence on Linnik's theorem, the letter used twice in the route of 2.2 (b)) are repaired, each checked against the supplier sections on `main`, and the description now states the changes of Layer 4. There is no finding and no small correction; four format notes are carried, none blocking. Three points are left to the human reviewers.

## N01 — The route of 4.2 (a) uses the definitions of OneSidedPrimeSumBoundsAndAdmissibleData §0.1, which the *Needs:* line of 4.2 does not name

Line 740 reads "With `λ_q`, `G_q`, `c_q` and `R_q` as in OneSidedPrimeSumBoundsAndAdmissibleData §0.1", and the *Needs:* line (line 812) does not name that section; naming it would make the two roadmaps cite each other. The four definitions are short and could be written out in a clause of 4.2 (a).

## N02 — The guides to Layer 4 do not mention 4.2 (d)

The overview's guide (line 50) lists what 4.2 compares as the prime number theorem in progressions and the Siegel–Walfisz theorem; the classification of real primitive characters, which 4.2 (d) compares with 2.2 (a), is named only in the heading of 4.2.

## N03 — Untouched text: 4.4 (c) has no Check that pins the root number against its conjugate

For the odd quartic character modulo 5 with `χ(2) = i`, at `t = 0.3`, both sides of `θ_χ(1/(5t)) = ε(χ)θ_χ̄(t)` equal `0.134733 + 0.004081i`, while `ε(χ̄)θ_χ̄(t) = 0.063904 − 0.118684i`. This would make a Check.

## N04 — Untouched text: the Origin of 3.2, line 455, cites Davenport without the locator that 4.4 gives

4.4 reads "2nd edition (1980), chapter 9" for the same formula.

## Questions for the author

- Carried: does Jutila (1975) or Heath-Brown (1995) state a zero-density estimate over real primitive characters of conductor at most `D` that saves a power of `D` at every `σ > 1/2`, and does it or its method cover the twists `ψ·(·/d)` by a fixed `ψ`? If so, 4.3 (c) could name it for the range near `1/2`. What stopped me: neither text could be read from a host the project lists as legal.

## Previous findings

The previous review had no finding (no R-numbered point). Its small corrections and format notes:

- C01 — repaired: "One of them, 2.2 (b), is derived from … (ZerosOfLFunctions §6.4), and the proof of 2.2 (c) uses it; the proofs of the others do not pass through the published theorems." (lines 40–43).
- C02 — repaired: "Statement (iii) of that section keeps the factor of a possible exceptional pair, which it bounds through the effective gap of AnalyticNumberTheoryPartI §0.12, and its route does not use that exclusion." (lines 407–408). It agrees with RieszSumsOverPrimesAndExceptionalZeros §1.7b (iii) on `main`.
- C03 — repaired: "at each index `r ≥ 0` is, up to the sign `(−1)^{r+1}`, the `r`-th Taylor coefficient at `2`" (line 369); `k` is now the exponent of `m` only, and the supplier contract (lines 999–1000) uses `r` too.
- C04 — repaired: the description has a paragraph "In ZeroFreeRegionsAndPrimesInShortWindows, Layer 4, the comparison layer, … also changes its suppliers", which states the four changes.
- N01–N04 — not repaired; written again under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.2 (b) route, sign `(−1)^{r+1}` (changed) | `g(s) = 1/s` at centre `2`, `u = 2 − s`, `r = 0, 1` | Taylor: `b₀ = 1/2`, `b₁ = −1/4`; `−g(2−u)`: `c₀ = −1/2`, `c₁ = −1/4`; `c_r = (−1)^{r+1}b_r` | holds |
| 2.2 (b) route, bound of `g` (changed) | coefficients `≤ Cℒ2^{−r}`, `|s − 2| ≤ 3/2` | `Σ_{r≥0} (3/4)^r = 4`, so `|g(s)| ≤ 4Cℒ`; needs every index `r`, now said | holds |
| Supplier contract for §0.30b (changed) | RieszSums §0.30b (b) on `main` | bound there `C ℒ_t 2^(−k)` for every `k ∈ ℕ`, `ℒ_t = log(q(|t|+2))`; README's `r` is that `k` | agrees |
| 2.2 Linnik sentence (changed) | RieszSums §1.7b (iii) on `main` | bound has factor `min(1, (1−β₁) log x)`; *Needs:* (ii), Part I §0.12, §0.34a; §0.12 "does not use §0.34" | agrees |
| 2.2 (c) from §1.7b (iii) | `A = 1`, `W = U = 100`, `q = 100` | `c′e^{200}/(100^{7/4}·200) = c′e^{200}/6.3·10⁵` against `e^{100}`: ratio `c′·4.3·10³⁷` | holds for large `W` |
| Overview sentence on 2.2 (c) (changed) | route of 2.2 (c) | method line: "(b), with `2A` for `A`, controls it" | agrees |

The rows for the untouched statements stand as in the previous review, of `619b15a`.

- Cross-roadmap citations resolved on `main`: RieszSumsOverPrimesAndExceptionalZeros §0.30b, §1.7b (iii), (iv); AnalyticNumberTheoryPartI §0.12, §0.34, §0.34a; ZerosOfLFunctions §6.4, §8.7. All exist under those numbers and state what is used.
- The letter `r` is used for nothing else in 2.2; elsewhere (4.2, the supplier contracts) it denotes a modulus in separate passages.
- Description against the head: the table row for 2.2, "ZeroFreeRegions 4.1 (d), 4.2 (d)", and the Layer 4 paragraph (4.2 (a) from ZerosOfLFunctions §8.7 through AnalyticNumberTheoryPartI §0.30; §0.32 off the *Needs:* line of 4.2; AnalyticNumberTheoryPartIII §10.3 new on a *Needs:* line, none at the merge base; the retitling of 4.2) all agree with the head; 25 folders in the family, as it says.
- Record: 4 layers at the merge base, all kept with their titles; one heading retitled under its number (4.2); no Lean declaration removed, added or restated (docstrings only). Nothing outside the family's folders is changed.
- Dependency check: `depcheck: 51 roadmaps, 253 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: six `declaration uses sorry` warnings, nothing else; the Lean file is unchanged since `619b15a`.
- Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, QuadraticTwistSelectionOverPrimes, RiemannHypothesisStatementsAndConsequences; shared objects as in the previous review, each with one owner (the expansion of `L′/L` near `1` and Linnik's theorem: RieszSumsOverPrimesAndExceptionalZeros §0.30b, §1.7b, cited by 2.2). The open pull requests that conflict with this one do so in other folders of the family.

Source independence: changed passages only; 4 changed passages compared with the 3 supplier sections they paraphrase (no published source is cited in them), none shared beyond formulas; largest share Montgomery–Vaughan, 10 of 16 locators, not readable; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap states the analytic inputs (zero-free regions with logarithmic-derivative bounds, primes in progressions in windows, zero density for quadratic twists after Jutila 1975 and Heath-Brown 1995) of [ShortProof]'s route to the Riemann hypothesis for Dirichlet L-functions; Layer 4 ties them to the classical theorems of Montgomery–Vaughan 2007. Rests on the README.

## Not verifiable

- Montgomery and Vaughan, *Multiplicative Number Theory I* (2007): Theorem 11.3, Corollary 11.19 and the sampled locators of chapters 6, 10 and 11: no legal copy.
- Davenport, *Multiplicative Number Theory*, 2nd edition (1980), chapter 9: no legal copy.
- Jutila, Acta Arith. 27 (1975), and Heath-Brown, Acta Arith. 72 (1995): the publisher's host is in no licence class the project lists; not read.

## Source issues

- none

## For the human reviewers

- Scope: the README's purpose names [ShortProof], a Lean repository (`lsernau/grh-lean` at a pinned commit), as a route to the Riemann hypothesis for Dirichlet L-functions that this roadmap serves; the README cites no refereed publication of that route.
- Scope: AnalyticNumberTheoryPartI §0.34, on `main`, states as a target `(1 − β) log q ≥ c_LS` for every real primitive character. This README names it in 1.4, 2.2, 4.1 (c) and 4.2 as a supposition or remark, and on no *Needs:* line.
- Not tested: Montgomery–Vaughan has the largest share of the source locators (10 of 16) and could not be read legally; the wording and arrangement checks were not made against it.

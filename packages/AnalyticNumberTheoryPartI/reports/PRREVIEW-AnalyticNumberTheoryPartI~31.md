# Review of AnalyticNumberTheoryPartI (pull request #4811 at dbb3079)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 17 changed lines since `7d85c93`. The change adds §1.10 (Linnik's theorem) and a downstream-consumer line for GaloisSectionsPadicPeriodMaps. The statement and its proof route are correct; every step was recomputed against §§0.6, 1.4, 1.4c, 1.4d and 1.7. One finding (P2) blocks: Linnik's theorem already has an owner on `main`, RieszSumsOverPrimesAndExceptionalZeros §1.7b (iii), and the author's open revision #3027 moves it into this roadmap as §1.7b. With §1.10 the theorem therefore has two owners, and after both pull requests merge it would appear twice in this README. There are three small corrections (one in untouched text) and two format notes carried over from the previous review, both in untouched text. Nothing is left for a human to decide.

## R01 (P2) — Linnik's theorem already has an owner, so §1.10 gives it a second one, and a third once #3027 merges

Consumers cannot tell which statement to cite, and a later revision would have to reconcile two or three routes to one theorem. §1.10 (lines 1070–1084) states that the least prime `p≡a mod m` is at most `C m^L`. RieszSumsOverPrimesAndExceptionalZeros on `main` already states this as §1.7b (iii) (its README, lines 644–651: "the least prime `p ≡ a (mod q)` is at most `q^L`", with the proposed name `exists_prime_modEq_le`). It also gives the exception-free form through §0.34 in §1.7b (iv). Its Scope and ownership (line 991) lists "Linnik's theorem (1.7b)" as its own. Separately, the open pull request #3027, which revises this roadmap, adds the same theorem here as "§1.7b Linnik's theorem on the least prime in an arithmetic progression" (its head, line 1074; ownership sentence at line 3524) and makes RieszSums cite it. The two pull requests do not conflict textually in this file, so both sections would survive the merge. Neither description states an order between them.

This roadmap is RieszSums's supplier, so it cannot cite RieszSums; the single owner has to be settled from one side. Either of these would do:

- Drop §1.10 and its consumer bullet (line 3394), and have GaloisSectionsPadicPeriodMaps cite RieszSumsOverPrimesAndExceptionalZeros §1.7b (iii). That section is on `main` and states exactly the bound the consumer uses. This is the "stale gap" case the description already applies to 15 other gaps.
- Keep one section of this roadmap as the owner and state the order with #3027, rebasing one pull request on the other so that the README states the theorem once. §1.10's exception-free route and #3027's Deuring–Heilbronn route then become two routes of that one section, and RieszSums §1.7b (iii) cites it for the least-prime bound.

The description's table row for this roadmap, and its counts of new and existing sections, would change to match.

## C01 — §1.10 states a published theorem without a locator

A reader cannot find the theorem in the literature from the README. Bombieri [99], *Le grand crible*, §6, Théorème 13, printed p. 39, states Linnik's theorem with an effectively computable constant. Its proof (pp. 54–56) has the same shape as §1.10's route: an explicit formula, partial summation of the density bound in `σ`, and `x` a fixed power of the modulus. If §1.10 is kept, add for instance "See [99][R99], §6, Théorème 13, p. 39; Linnik (1944)". The References entry [99] currently gives only "§10, Théorème 20".

## C02 — If §1.10 is kept, Linnik's theorem can be stated at the pins but is absent from `Suggested.lean`

The file states the comparable Layer 0–1 targets (`siegel_walfisz`, `landau_page_bounded_height`, `selberg_zero_density`) but not this one. The README's statement elaborates as written, with only `Mathlib.NumberTheory.LSeries.PrimesInAP` and `Mathlib.Analysis.SpecialFunctions.Pow.Real` imported:
`∃ C > (0:ℝ), ∃ L > (0:ℝ), ∀ m : ℕ, 2 ≤ m → ∀ a : ℤ, IsCoprime a (m:ℤ) → ∃ p : ℕ, p.Prime ∧ (p:ℤ) ≡ a [ZMOD m] ∧ (p:ℝ) ≤ C * (m:ℝ) ^ L`.
Stating it there would be the smallest addition; if #3027's `exists_prime_modEq_le` is the one kept, use that name.

## C03 — Untouched text: §0.6 places Bombieri's Landau–Page lemma in the wrong section

§0.6 (line 150) cites "Bombieri §5 p.39". In Bombieri 1987 ([99]) the Landau–Page lemma opens §6, "Applications. Le théorème de Linnik", printed p. 39; §5 begins on p. 29. The repair is "Bombieri §6 p.39". This is for a separate pull request.

## N01 — Untouched text: the Tau Ceti input of §0.34c is listed neither under Exact supplier contracts nor in Layer 0's Dependencies

`Matrix.det_gram_le_prod_norm_sq` appears on lines 792 and 812. The subsection "From Tau Ceti, Multiquadratic and ContourIntegration" (line 3517) and Layer 0's Dependencies (line 820) do not name it. Carried over from the previous review; for a separate pull request.

## N02 — Untouched text: §§0.6 and 0.18 cite Iwaniec–Kowalski, which has no References entry

Lines 150 and 481 cite "Iwaniec–Kowalski Theorem 5.26" and "Theorem 5.27", but the References contain no entry for the book. Carried over from the previous review; for a separate pull request.

## Previous findings

The previous review of this folder (of pull request #3391 at `30bbd1b`) had no finding. Neither of its two format notes is repaired, and both lie in text this change does not touch:

- N01 is not repaired: `Matrix.det_gram_le_prod_norm_sq` is still missing from line 3517 and from Layer 0's Dependencies. It is kept as N01.
- N02 is not repaired: there is still no References entry for Iwaniec–Kowalski. It is kept as N02.

## Verified sound

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| 1 | §1.10 statement | `m=2,a=1`; `m=4,a=3`; `m=10,a=9`; `m=4,a=0` | least primes 3, 3, 19; `C m^L≥` each for `C,L≥1`; class `0 mod 4` has no prime | holds; non-coprime failure matches the first Check |
| 2 | Characters mod `m` ↔ primitive characters of conductor dividing `m` | `m=4`; `m=8` | 2 = 1+0+1; 4 = 1+0+1+2 | holds |
| 3 | Inducing primitive changes inner sum by `≤ω(m)log x` | `m=6`, `χ` from `χ₋₃` | difference only at the power of 2 in `(x/2,x]`: `log 2 ≤ 2 log x` | holds |
| 4 | §1.4 hypotheses at `k=x=m^L`, `T=m²` | `m=2`, `L=15` | `k=32768≥4`, `2≤T=4≤k`; `log²(qx)≤log²(mx)` since `q≤m` | holds |
| 5 | §0.6 at `T=m²` | `m=2`: `q≤2≤4` | `1−c/log T = 1−c/(2 log m)` | holds |
| 6 | Low zeros: `min(1,1/|ρ|)≥1/(T+1)`; total `o(x/φ(m))` | `T=4`; `m=100,L=15` | `√16.25=4.03<5`; `m³log²m≈2.1·10⁷ < √x=10¹⁵` (needs `L>6`) | holds |
| 7 | §1.7 at `Q=m`, `T=m²`, `ε=1` | `σ=1/2` | `(m⁶·m⁸)^(1−σ)=m^(14(1−σ))`; `N(1/2)≤C₁m⁷` | holds |
| 8 | Partial summation bound | `c=0.1`, `C₁=10`, `L=214` | `C₁m⁷x^(−1/2)=C₁m^(7−L/2)`; integral `≤C₁(L/(L−14))e^(−c(L−14)/2)=4.9·10⁻⁴≤1/24` | holds; recomputed in closed form |
| 9 | `S≥x/(6φ(m))` | principal `1/3`, zeros `2·(1/24)` | `1/3−1/12=1/4>1/6` | holds |
| 10 | Prime powers with `j≥2` contribute `≤2√x log²x` | `x=2¹⁵` | `√x·log₂x·log x≈28200 ≤ 2√x log²x≈39100` | holds |
| 11 | Check: `L≥1` forced | `m=10` | least prime `≡9`: 19 `≥9`; `Cm^L≥m−1` for all `m` forces `L≥1` | true |
| 12 | Check: §0.32 is not polynomial | `B=2`, `m=10⁶` | needs `x≥e^(1000)` | true |
| 13 | Check: log-free density needed | `Q=m`, `T=m²` | `(log QT)^A=(3 log m)^A→∞` for fixed `L` | true |
| 14 | Consumer use (GaloisSectionsPadicPeriodMaps) | `m=4∏_(3≤p<r₀)p` | `log m=O(r₀)` by Chebyshev; `log q≤log C+L log m=O(r₀)`; class coprime by CRT | holds |
| 15 | R01: same theorem in RieszSums §1.7b (iii) | `q≥3` versus `m≥2` | `q^L` versus `Cm^L`: equivalent after enlarging `L` (`m=2`: prime 3) | duplicate owner |

- Downstream use: GaloisSectionsPadicPeriodMaps §8 density-one step, 3 clauses: modulus `m≥2` → §1.10; coprime class from the CRT congruences → §1.10's hypothesis; `log q=O(r₀)` → §1.10 with Chebyshev. All are provided; the owner is the issue raised in R01.
- Library declarations opened at the pin: `Nat.forall_exists_prime_gt_and_eq_mod` (`Mathlib/NumberTheory/LSeries/PrimesInAP.lean`, namespace `Nat`), `DirichletCharacter.sum_char_inv_mul_char_eq` (`Mathlib/NumberTheory/DirichletCharacter/Orthogonality.lean`), `DirichletCharacter.primitiveCharacter` (`Mathlib/NumberTheory/DirichletCharacter/Basic.lean`), `TauCeti.primeCount_univ_isEquivalent_div_log` (Tau Ceti `ArithmeticDirichletSeries/Prime/PrimeIdealTheorem.lean`). All four exist and say what §1.10 uses. No Linnik-type statement exists in the pinned Mathlib or Tau Ceti.
- Source locators checked: Bombieri 1987, §6, Théorème 13, p. 39 (`bombieri1987` line 1173ff); its proof at pp. 54–56 (line 1752ff); the Landau–Page lemma at p. 39 (line 1184). None of the fifteen seeded targets lies in the changed text.
- Cross-roadmap citations resolved: RieszSums §1.7b (iii) and (iv) and its Scope and ownership on `main`; #3027's ANTPartI §1.7b and line 3524; GaloisSectionsPadicPeriodMaps at this head, which cites §§0.32 and 1.10.
- Automatic checks: all passed (the only note is the bare `import Mathlib`, which is not a remark). Dependency check: `depcheck: 48 roadmaps, 180 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AnalyticNumberTheoryPartI/Suggested.lean` exits 0 with 62 warnings, all `declaration uses sorry`. The file is unchanged since the merge base, so signatures were not rechecked with `#check`. The Linnik statement given in C02 elaborates.
- PR text read against the head: this folder changed only README.md (17 insertions); no heading, layer or Lean declaration was removed or renamed, and one heading (§1.10) was added, as the table says. Nothing changed outside the folders the pull request names as its own.

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros (main and #3027), ZerosOfLFunctions (main and #3027), ExplicitNumberFields and ExplicitZetaBounds (main), and #3027's revision of this roadmap, looking for the object of the change, Linnik's theorem. RieszSums §1.7b (iii) on main owns it, and #3027 moves it here as §1.7b (R01). ZerosOfLFunctions, ExplicitNumberFields and ExplicitZetaBounds do not state it. ExplicitPrimeCounting §6.5 is a GRH-conditional explicit bound, a different statement, and SieveMethodsAndPrimePatterns §2.9's "Linnik" is the least quadratic non-residue.

Source independence: changed passages only. 4 passages compared (the statement, the route, the Checks and the consumer bullet of §1.10) with 1 source (Bombieri 1987 §6, French; no shared wording) and with RieszSums §1.7b. The `L≥1` Check repeats RieszSums's Check almost word for word, but that is project text, not a source. Largest share: `bennettsiksek2020` ([47]), 20 of 214 bracketed citations. Contents were not compared, since no layer was added, removed or reordered.

Research link: §1.10 is Linnik's theorem (Linnik 1944; Bombieri 1987, Théorème 13). Here it is deduced from the uniform exclusion of Landau–Siegel zeros (§0.34, the OpenAI preprint 2026 [109]) through §0.6, together with the log-free density estimates of Jutila (1977) and Montgomery (§1.7). GaloisSectionsPadicPeriodMaps consumes it. This rests on the README and on `bombieri1987`.

## Not verifiable

- Linnik 1944 I–II and Jutila 1977 [97] were not opened; neither is needed to check the change.

## Source issues

- none

## For the human reviewers

- none

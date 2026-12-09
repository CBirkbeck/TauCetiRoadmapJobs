# Review of AnalyticNumberTheoryPartI (pull request #4811 at 27d4498)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 19 changed lines since `7d85c93`. The change adds §1.10 (Linnik's theorem), its source line and one downstream-consumer bullet; the statement, each step of its route against §§0.6, 1.4, 1.4c, 1.4d and 1.7, its five Checks and the Bombieri locator were recomputed and hold, so no finding remains. The earlier finding on the second owner of Linnik's theorem is deferred to changes outside this folder and is not counted. There are two small corrections (one in untouched text) and three format notes (two in untouched text), none blocking. Nothing is left for a human to decide.

## C01 — Linnik's theorem can be stated at the pins but is absent from `Suggested.lean`

The file states the comparable Layer 0–1 targets (`siegel_walfisz`, `landau_page_bounded_height`, `selberg_zero_density`) but nothing for §1.10, so the new section has no formal counterpart to test against. The README's statement elaborates as written with `Mathlib.NumberTheory.LSeries.PrimesInAP` and `Mathlib.Analysis.SpecialFunctions.Pow.Real`:
`∃ C > (0:ℝ), ∃ L > (0:ℝ), ∀ m : ℕ, 2 ≤ m → ∀ a : ℤ, IsCoprime a (m:ℤ) → ∃ p : ℕ, p.Prime ∧ (p:ℤ) ≡ a [ZMOD m] ∧ (p:ℝ) ≤ C * (m:ℝ) ^ L`.
RieszSumsOverPrimesAndExceptionalZeros already declares the same bound as `exists_prime_modEq_le` in its own `Suggested.lean`, so the statement would be added here only once the single owner of the theorem is settled (the deferred finding), and under a different fully qualified name.

## C02 — Untouched text: §0.6 places Bombieri's Landau–Page lemma in the wrong section

In README.md, §0.6 (line 150) cites "Bombieri §5 p.39". In Bombieri 1987 ([99]) the Landau–Page lemma stands at the opening of §6, "Applications. Le théorème de Linnik", printed p. 39, directly after Théorème 13, which the new source line of §1.10 cites correctly. The repair is "Bombieri §6 p.39". For a separate pull request.

## N01 — The References entry [99] names only "§10, Théorème 20"

§1.10 now cites [99] for §6, Théorème 13, p. 39; the References entry (line 3572) could list both locators.

## N02 — Untouched text: the Tau Ceti input of §0.34c is listed neither under Exact supplier contracts nor in Layer 0's Dependencies

`Matrix.det_gram_le_prod_norm_sq` is used in §0.34c but named in neither place. Carried over; for a separate pull request.

## N03 — Untouched text: §§0.6 and 0.18 cite Iwaniec–Kowalski, which has no References entry

Lines 150 and 481 cite "Iwaniec–Kowalski Theorem 5.26" and "Theorem 5.27"; the References have no entry for the book. Carried over; for a separate pull request.

## Previous findings

- R01 — not repaired: deferred (D01)
- C01 (no locator for §1.10) — repaired: line 1084 now reads "See [99][R99], §6, Théorème 13, p. 39, where the least such prime is at most `m^(C₀)` for every `m≥2`, with an effectively computable `C₀`", which is what the source states there.
- C02 (Linnik absent from `Suggested.lean`) — not repaired; kept as C01.
- C03 (§0.6's "Bombieri §5 p.39") — not repaired; untouched text, kept as C02.
- N01, N02 — not repaired; untouched text, kept as N02 and N03.

## Deferred findings

- D01 — stands

## Verified sound

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| 1 | §1.10 statement | `m=2,a=1`; `m=4,a=3`; `m=10,a=9`; `m=4,a=0` | least primes 3, 3, 19, each `≤C m^L` for `C,L≥1`; class `0 mod 4`: no prime | holds; coprimality needed |
| 2 | §1.4 hypotheses at `k=m^L`, `T=m²` | `m=2`, `L=15` | `k=32768≥k₀=4`; `2≤T=4≤k`; conductor `q≤m` so `log²(qk)≤log²(mx)` | holds |
| 3 | Perron error summed over characters | general `m` | `C′x log²(mx)/m²` against `x/φ(m)≥x/m`: ratio `≤C′(L+1)²log²m/m→0` | `o(x/φ(m))` |
| 4 | §0.6 at `T=m²` | `q≤m≤m²` | `1−c/log T=1−c/(2 log m)` | holds |
| 5 | Low zeros | `T=4` | `|ρ|≤√(1+16)=4.13≤5`; total `O(m²log²m·√x)`, against `x/m` needs `L>6` | holds for `L>14` |
| 6 | §1.7 at `Q=m`, `T=m²`, `ε=1` | `σ=1/2` | `(m⁶·m⁸)^(1−σ)=m^(14(1−σ))`; `N(1/2)≤C₁m⁷` | holds |
| 7 | Partial summation | `η=c/(2 log m)` | `x^(−1/2)N(1/2)≤C₁m^(7−L/2)`; `C₁L log m∫m^(−(L−14)(1−σ))dσ≤C₁(L/(L−14))e^(−c(L−14)/2)` | holds |
| 8 | `S≥x/(6φ(m))` | principal `1/3`, zeros `2·(1/24)` | `1/3−1/12=1/4>1/6`, the rest `o(1)` | holds |
| 9 | Prime powers `j≥2` | `x=2¹⁵` | `≤√x·log x·log₂x/2≈0.72√x log²x≤2√x log²x` | holds |
| 10 | Check `L≥1` | `m=10` | least prime `≡9 mod 10` is 19 `≥9`; `Cm^L≥m−1` for all `m` forces `L≥1` | true |
| 11 | Check on §0.32 | `B=2`, `m=10⁶` | `m≤(log x)²` needs `x≥e^1000` | true |
| 12 | Check on log-free density | `Q=m`, `T=m²` | `(log QT)^A=(3 log m)^A`, unbounded for fixed `L` | true |
| 13 | Source line | Bombieri §6, Théorème 13 | least prime `≤k^(C₀)` for all `k≥2`, `C₀` effective; `k=2`: 3 `≤2^(C₀)` | supports §1.10 with `C=1` |
| 14 | Consumer statement (GaloisSectionsPadicPeriodMaps, its line 1516) | `m≥2`, coprime `a` | "prime `q≤C m^L`, constants independent of `a`, `m`": same as §1.10 | agrees |

- Source locators checked: 1 (Bombieri 1987, §6, Théorème 13, printed p. 39; `bombieri1987` line 1173–1180, where the extraction misreads the number 13, which stands between Théorème 12 at line 1103 and Théorème 14 at line 1208). None of the fifteen seeded targets lies in the changed or affected text.
- Library declarations opened at the pin by `#check`: `Nat.forall_exists_prime_gt_and_eq_mod`, `DirichletCharacter.sum_char_inv_mul_char_eq`, `DirichletCharacter.primitiveCharacter`; all exist and say what §1.10 uses. No Linnik-type statement in the pinned Tau Ceti.
- Cross-roadmap citations resolved: GaloisSectionsPadicPeriodMaps at this head (cites §1.10 with the same statement); RieszSumsOverPrimesAndExceptionalZeros §1.7b on `main` (the deferred second owner).
- Roadmap as a record: 0 layers or items removed, renumbered or retitled; 1 heading added (§1.10); 0 Lean declarations changed.
- Automatic checks: all passed. Dependency check: `depcheck: 48 roadmaps, 180 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AnalyticNumberTheoryPartI/Suggested.lean` gives 62 warnings, all `declaration uses sorry`, no error. The file is unchanged since the merge base, so signatures were not rechecked. The statement of C01 elaborates.
- Pull request text against the head: the table row "AnalyticNumberTheoryPartI | §1.10", the sentence on the Bombieri citation and the note on the second statement of Linnik's theorem all agree with the head; nothing changed outside the folders the pull request names as its own.
- Downstream use: GaloisSectionsPadicPeriodMaps density-one step, 3 clauses: modulus `m≥2` → §1.10; coprime class → §1.10's hypothesis; bound `q≤C m^L` uniform in `a`, `m` → §1.10.

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros (main), ZerosOfLFunctions (main and the open revision #3027) and ExplicitNumberFields (main) for the object of the change; Linnik's theorem is shared with RieszSumsOverPrimesAndExceptionalZeros §1.7b (iii) and with #3027's §1.7b of this roadmap, owner unsettled (D01, deferred); nothing else shared.

Source independence: changed passages only; 5 passages compared (statement, route, Checks, source line, consumer bullet) with 1 source (`bombieri1987` §6, in French), none shared; largest share `bennettsiksek2020`, 20 of 214 bracketed citations; contents not compared, since no layer is added, removed or reordered.

Research link: §1.10 is Linnik's theorem (Linnik 1944; Bombieri 1987, Théorème 13), deduced here from the exclusion of Landau–Siegel zeros (§0.34, the 2026 preprint [109]) and the log-free density estimate of Jutila 1977 and Montgomery 1969 (§1.7); GaloisSectionsPadicPeriodMaps uses it. Rests on the README and `bombieri1987`.

## Not verifiable

- Linnik 1944 and Jutila 1977 [97] were not opened; neither is cited by the changed text.

## Source issues

- none

## For the human reviewers

- none

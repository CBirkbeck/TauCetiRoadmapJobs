# Review of LinearFormsInLogarithms (pull request #3391 at 7e07ecc)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 14 changed lines since `e4921d5`. I checked the three changed passages (3.1, 3.5 and the list of consumer interface names) against the pinned Tau Ceti and Mathlib, the roadmaps on main they cite, and every passage that cites 3.1 or 3.5. One finding blocks: §3.5 now names `NumberField.exists_siegelConstant_linear` as its Lean form and says it is already in Tau Ceti, but the pinned Tau Ceti does not have it. The 3.1 edit is correct: the pinned library proves exactly the roadmap's statement. There are four small corrections and one format note, none of them blocking, and nothing is left for a human to decide.

## R01 (P2) — §3.5 says its Lean form is already in Tau Ceti, but the pinned Tau Ceti has no declaration of that name

The passage at README lines 549–552 reads: "*Lean:* `NumberField.exists_siegelConstant_linear`, already in Tau Ceti (`TauCeti/NumberTheory/NumberField/SiegelsLemma.lean`)". 8.7(b), 8.8 and 8.10 all take "the constant of 3.5". An implementer who reads this treats 3.5 as done and looks for a declaration that the pinned library cannot resolve. The roadmap's record would also show 3.5 as realised when the pinned library does not realise it.

The repository pins Tau Ceti at `2fd255d` (`lake-manifest.json`, the same pin on `main`). At that commit, `SiegelsLemma.lean` has 234 lines. Its only Siegel lemma is `NumberField.exists_ne_zero_int_vec_abs_le_of_house_le`, which has rational-integer unknowns and exponent `d_K M / (N − d_K M)`, so it is a different statement. Elaborating `#check` against that module gives "Unknown constant `NumberField.exists_siegelConstant_linear`", and the same for `NumberField.exists_siegelConstant`. The declaration is on Tau Ceti's main branch on GitHub, in that file, so it entered Tau Ceti after the pin. The pull request's description reads Tau Ceti at a later commit than the pin.

A second effect: the README now names nowhere the declaration that `Suggested.lean` states for 3.5 (`NumberField.house.exists_const_ne_zero_int_vec_house_le`, line 321). The README and its acceptance test therefore disagree on the name of 3.5.

The smallest repair is to keep the *Lean:* name `NumberField.house.exists_const_ne_zero_int_vec_house_le` and turn the rest into a sentence that is true at the pin. For example: "IntegralIwasawaTheory §4.1b specifies the same statement as `exists_siegelConstant_linear`, with `N ≥ 1` in place of at least one equation." Once the Tau Ceti pin includes the declaration, name it on an `*In Tau Ceti:*` line after the statement and replace line 321 of `Suggested.lean` with a `#check`.

## C01 — 3.1 says the inequality "is not proved again under another name", but `Suggested.lean` still states it under another name with `sorry`

README line 501 makes this claim, yet `Suggested.lean` line 289 still declares `NumberField.one_le_norm_embedding_mul_house_pow` with `sorry`. The README now names that declaration only in the provenance table, without its namespace.

The pinned library proves exactly this statement: `NumberField.one_le_norm_mul_house_pow` at `TauCeti/NumberTheory/Height/House.lean` line 402 has the same binders and conclusion. In a copy of the file, the restatement closes with `exact NumberField.one_le_norm_mul_house_pow hint hα σ`, so as a target it asks an implementer for nothing.

This would be fixed by replacing the theorem at line 289 with `#check @NumberField.one_le_norm_mul_house_pow` and adding the import `TauCeti.NumberTheory.Height.House`. This follows the file's practice of pinning library declarations by `#check` and makes the README sentence true.

## C02 — the "Suggested homes" list still places 3.1 (and 3.5) in a directory the changed text contradicts

README lines 101–103 still list 3.1 and 3.5 under `TauCeti/NumberTheory/NumberField/House/`. The changed 3.1 says the result lives in `TauCeti/NumberTheory/Height/House.lean`. Dropping 3.1 from that bullet, or naming the actual file, would make the two agree. 3.5 would follow whichever way R01 is settled.

## C03 — Untouched text: README summary (lines 44–49) and "Downstream consumers" (lines 1197–1219) describe consumers that no longer consume this roadmap

The change edits one name in the Diophantine-approximation bullet, and that name agrees with the consumer. The surrounding claims, however, are out of date on `main`:

- **DiophantineApproximationAndTranscendence.** Its README and `Suggested.lean` name this roadmap nowhere, and none of the other "frozen" names in the list occurs in them as a name of this roadmap. It takes `NumberField.one_le_norm_mul_house_pow` from Tau Ceti (its lines 257 and 3938). Its §3.5 (line 2184) plans the Schneider–Lang criterion and Baker's theorem itself.
- **IntegralIwasawaTheory.** It names this roadmap nowhere. Its §§4.1a–4.1e prove the `p`-adic Baker–Brumer theorem with their own Siegel lemma and Liouville inequality at `p` (its line 1883).

A separate pull request would bring the bullets and the summary sentence "builds on all our layers … uses the theorem over `ℂ_p`" in line with `main`. That pull request is also where to settle a single owner for these shared objects (5.7, 7.x, 8.1, 8.2, 8.10 and 3.5) between the roadmaps on `main`. This change neither creates nor resolves that.

## C04 — the description does not say that the Tau Ceti it read is later than the pin

"Library declarations, read in Tau Ceti at `b16b8b6a77a`" leaves out that the repository pins Tau Ceti at `2fd255d`. At that commit, `NumberField.one_le_norm_mul_house_pow` exists and `NumberField.exists_siegelConstant_linear` does not. A sentence that would be right: "read in Tau Ceti at `b16b8b6a77a`, later than this repository's pin `2fd255d`, which has the first declaration but not the second." The A2 row would change with the repair of R01.

## N01 — the two Tau Ceti names in 3.1 and 3.5 are given in running prose rather than on an `*In Tau Ceti:*` line

The roadmap's record form puts a realising library declaration on a line `` *In Tau Ceti:* `…`. `` after the item's statement. That form tells a reader that the name is a library declaration and not a name this roadmap proposes. It would fit 3.1 now, and 3.5 once the pin has its declaration.

## Verified sound

| Statement (line) | Instance | Values computed on each side | Result |
|---|---|---|---|
| 3.1 Liouville (README 498; Lean 289) | `K = ℚ`, `α = 2` | `‖2‖ · 2⁰ = 2 ≥ 1` | holds |
| 3.1 | `K = ℚ(√2)`, `α = √2 − 1`, `σ` the identity embedding | `0.41421 · house = 0.41421 · 2.41421 = 1.00000 ≥ 1`; norm `−1` | holds with equality: sharp |
| 3.1 | `K = ℚ`, `α = 1/2` | `(1/2) · (1/2)⁰ = 1/2 < 1` | integrality needed, as the ⚠ says |
| 3.1 against pinned Tau Ceti | House.lean:402 | same binders `IsIntegral ℤ x`, `x ≠ 0`, `σ`; conclusion `1 ≤ ‖σ x‖ · house x ^ (finrank ℚ K − 1)`; `exact` closes Lean 289 | C01 |
| 3.5 *Lean:* name (README 550) | Tau Ceti at pin `2fd255d` | `#check`: unknown constant; SiegelsLemma.lean declarations at 68, 88, 107, 127, 151, 230, none of that name | R01 |
| 3.5 statement | `K = ℚ`, one equation `ξ₀ + ξ₁ = 0`, `A = 1`, `N = 2` | `ξ = (1, −1)`: house `1 ≤ C · 2 · 1 = 2C` since `C ≥ 1` | holds |
| 3.5 "also allows a system with no equation" | `M = 0`, `N = 1` | Tau Ceti main form: `1 ≤ N`, `0 ≤ 1`, admitted; README: `M ≥ 1` fails; unit vector, house `1 ≤ C` | sentence true |
| 3.5 boundary | `M = N = 1`, `a = (1)` | `2M = 2 > 1`, excluded by both forms; only `ξ = 0` solves | hypothesis `2M ≤ N` needed |
| 3.5 against IIT §4.1b (main line 566) | bounds compared | IIT: `N ≥ 1`, `2M ≤ N`, bound `C N A`; README: `M ≥ 1`, `2M ≤ N`, `C (N A)`; equal values | consistent |
| 8.7(b) uses 3.5 (affected) | `k = 0`, `h = 1`, `L = 1` | `M = (1+1)·1 = 2`, `N = 2² = 4`, `2M = 4 ≤ 4`; bound `C · 4 · E = C (L+1)^(k+2) E`; `M ≥ 1`, `E ≥ 1` | consistent |
| 8.2 compares with 3.1 (affected, line 933) | `K = ℚ`, `x = p = 3` | ultrametric `3¹ · (1/3) = 1 ≥ 1`; exponent `0` would give `1/3 < 1`; archimedean 3.1: `3 · 3⁰ = 3 ≥ 1` | consistent |
| Consumer list, changed name (README 1206) | DAT on main | name present as Tau Ceti's (lines 257, 3938); 0 occurrences of this roadmap's folder name; of 13 listed names, 12 absent; `transcendental_pi` only as DAT's own `Transcendence.transcendental_pi` | name right; list stale (C03) |
| IIT consumer bullet (README 1217, untouched) | IIT on main | 0 citations of this roadmap; §§4.1a–4.1e own `p`-adic Baker–Brumer (line 1883) | stale (C03) |
| 5.7 Schneider–Lang (Lean 354) | `d₀ = 0`, `n = 1`, `d₁ = 2`, `x = (1, √2)`, `y = log 2` | `exp` values `2`, `2^√2`: the conclusion is Gelfond–Schneider; `d₁ = 1` breaks `n < d₀ + d₁` | holds |
| 6.3 Hermite–Lindemann (Lean 386) | `x = iπ`; `x = 0` | `exp(iπ) = −1` algebraic ⇒ `iπ`, hence `π`, transcendental; `exp 0 = 1` with `0` algebraic | `x ≠ 0` needed and present |
| 6.4 Gelfond–Schneider (Lean 410) | `(2, √2)`, `(2, 1/2)`, `(1, √2)` | `2^√2` transcendental; `2^{1/2} = √2` algebraic; `1^b = 1` | irrationality and `α ≠ 0, 1` needed and present |
| 7.2 Baker (Lean 438) | `l = (log 2, log 4)` | `2 log 2 − log 4 = 0` with `β = (2, −1) ≠ 0` | ℚ-independence needed and present |
| 8.10 `p`-adic Baker (Lean 657) | `p = 3`, `ℓ = log 4`; `p = 2`, `x = 2` | `‖log 4‖ = 1/3 < 3^(−1/2) = 0.5774` admitted; `‖2‖ = 1/2 = ρ₂` excluded by the strict inequality | holds |

- The changed text cites no source locator. Of the 15 sampled targets, none lies in the changed text. The only sampled target in an affected passage is 8.2 (its comparison with 3.1), whose source is "none", so it has no locator to check.
- Library declarations opened at the pins: Tau Ceti `NumberTheory/Height/House.lean` line 402, and `NumberTheory/NumberField/SiegelsLemma.lean` (all six declarations). Mathlib `NumberField.norm_norm_le_norm_mul_house_pow` and `NumberField.house.exists_ne_zero_int_vec_house_le` are pinned by `#check` at Suggested lines 53–54. Tau Ceti main on GitHub was read for `exists_siegelConstant_linear`.
- Cross-roadmap citations resolved: IntegralIwasawaTheory §4.1b (main, heading at line 558, statement at 566, the same at the merge base); DiophantineApproximationAndTranscendence on main, lines 257, 2184 and 3938; IntegralIwasawaTheory line 1883.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. The change adds no `*Needs:*` edge, and IntegralIwasawaTheory is on main.
- The automatic checks' one failure flagged the two new backticked names: one is R01, the other N01.
- `lake env lean` on `TauCetiRoadmap/LinearFormsInLogarithms/Suggested.lean`: exit 0, 73 `sorry` warnings, no error and no other warning. The file is unchanged since the merge base. Elaborated types of lines 289 and 321 were compared with README 3.1 and 3.5: they agree. The two flagged `[CompleteSpace L]` binders (lines 515, 547) are on formal statements that need no completeness.
- Outside the folder, the diff touches only the 17 other roadmap folders that are this pull request's own. Nothing outside the folder belongs to this roadmap, and the folder's layer ids are unchanged (9 at the merge base, 9 at the head).
- The previous review of this folder (pull request #451 at `ce174b2`) raised no finding, so nothing carries over.

Overlap check: read DiophantineApproximationAndTranscendence (main), IntegralIwasawaTheory (main) and SubspaceTheorem (main). `NumberField.one_le_norm_mul_house_pow` belongs to Tau Ceti, and both this roadmap and DAT cite it. Siegel's lemma with a constant (3.5) is stated both here and in IIT §4.1b; Tau Ceti realises it after the pin. Schneider–Lang and Baker (5.7, 7.x) are planned again in DAT §3.5, and `p`-adic Baker–Brumer (8.1, 8.2, 8.10) in IIT §§4.1a–4.1e. All three predate this change (C03). SubspaceTheorem shares nothing. #3027, which revises DAT and IIT, was not read from files.

Source independence: changed passages only. I compared 3 passages (3.1, 3.5, the consumer list) with the pinned Tau Ceti docstring of House.lean:402 and with IIT §4.1b; nothing is shared beyond the forced one-line statement. The largest share of locators is [W00], 19 of 44 `*Source:*` lines. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: the headline targets are Baker's theorem on linear forms in logarithms (Baker 1975, ch. 2), the Schneider–Lang criterion (Waldschmidt 2000, ch. 4) and Brumer's `p`-adic analogue (Brumer 1967). Brumer's analogue gives Leopoldt's conjecture for abelian fields. This line rests on the README's summary and References.

## Not verifiable

- The Tau Ceti commit `b16b8b6a77a` that the description cites is not available locally, so Tau Ceti's main branch on GitHub was read instead.
- The head of #3027 (a revision of DAT and IIT) is not among the checkouts provided. Ownership against it was seen only through the overlap tool, which reports no dropped id of this roadmap.

## Source issues

- none

## For the human reviewers

- none

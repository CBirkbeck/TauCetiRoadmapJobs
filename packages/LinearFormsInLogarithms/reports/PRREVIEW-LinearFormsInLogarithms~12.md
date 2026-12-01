# Review of LinearFormsInLogarithms (pull request #3391 at f45d14a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 37 changed lines since `e4921d5`. I checked the changed passages (3.1 and its `*In Tau Ceti:*` line, the new sentence of 3.5, the list of suggested homes, the consumer interface name, and the import, docstring and `#check` of `Suggested.lean`) against the pinned Tau Ceti and Mathlib, IntegralIwasawaTheory §4.1b on main, Waldschmidt's Proposition 3.14, and every passage that cites 3.1 or 3.5. The previous review's one finding is repaired (3.5 keeps the Lean name that `Suggested.lean` declares and no longer claims a declaration the pin lacks), as are its corrections on 3.1 and the format note. No finding remains; there are two small corrections (the description is written for an earlier head; one concerns untouched text) and no format note, none blocking, and nothing is left for a human to decide.

## C01 — the description says no `Suggested.lean` changes and that 3.5 is renamed; at this head neither is so

A reader of the description expects a prose-only change to this folder and a renamed 3.5. The head shows otherwise in four places:

- "It changes no `Suggested.lean`" and "It does not add, remove or restate any target": `TauCetiRoadmap/LinearFormsInLogarithms/Suggested.lean` now imports `TauCeti.NumberTheory.Height.House`, drops the `sorry` theorem `NumberField.one_le_norm_embedding_mul_house_pow` (3.1 stays in the README with its statement) and pins `NumberField.one_le_norm_mul_house_pow` by `#check`.
- The A2 row, "the *Lean:* name is now `NumberField.exists_siegelConstant_linear`, "already in Tau Ceti"": README line 550 keeps `NumberField.house.exists_const_ne_zero_int_vec_house_le` and only adds a sentence pointing to IntegralIwasawaTheory §4.1b.
- "`LinearFormsInLogarithms/Suggested.lean` still declares both theorems with `sorry` under the old names (lines 289 and 321)": only 3.5 is still declared, at line 322.
- "read in Tau Ceti at `b16b8b6a77a`": the repository pins Tau Ceti at `2fd255d`, which has the first declaration and not `exists_siegelConstant_linear`.

Text that would be right: "In `LinearFormsInLogarithms` it also changes `Suggested.lean`: the restatement of 3.1 is replaced by a `#check` of Tau Ceti's `NumberField.one_le_norm_mul_house_pow` (one import added). §3.5 keeps its Lean name and gains a pointer to `IntegralIwasawaTheory` §4.1b; `exists_siegelConstant_linear` is later than the pin `2fd255d`." The insertion and deletion counts would follow.

## C02 — Untouched text: README summary (lines 44–49) and "Downstream consumers" (lines 1198–1219) describe consumers that do not consume this roadmap

The change edits one name in the Diophantine-approximation bullet, and that name is right (DiophantineApproximationAndTranscendence on main names it as Tau Ceti's, at its lines 257 and 3938). The surrounding claim that the names are "frozen" interfaces of that roadmap's supplier table is out of date: on main neither that roadmap's README nor its `Suggested.lean` names this roadmap, and `mvTaylorCoeff`, `SchneiderLang.…` and `ThueSiegel.…` do not occur there; it has its own `Transcendence.transcendental_pi` (line 2075). IntegralIwasawaTheory names this roadmap nowhere either and proves the `p`-adic Baker–Brumer theorem in its own §§4.1a–4.1e (its line 1883). A separate pull request would bring the two bullets and the summary sentence in line with main, and is the place to settle one owner for the objects the three roadmaps share.

## Verified sound

| Statement (line) | Instance | Values computed on each side | Result |
|---|---|---|---|
| 3.1 Liouville (README 498) | `K = ℚ`, `α = 2` | `‖2‖ · 2⁰ = 2 ≥ 1` | holds |
| 3.1 | `K = ℚ(√2)`, `α = 1 + √2`, `σ` the conjugate embedding | `0.41421 · 2.41421 = 1.00000 ≥ 1`; norm `−1` | holds with equality: exponent `d − 1` sharp |
| 3.1 | `K = ℚ`, `α = 1/2` | `(1/2) · (1/2)⁰ = 1/2 < 1` | integrality needed, as the ⚠ says |
| 3.1 `*In Tau Ceti:*` line (README 503; Lean 69) | Tau Ceti at pin `2fd255d`, `NumberTheory/Height/House.lean` line 402 | `#check` output: `IsIntegral ℤ x → x ≠ 0 → ∀ σ : K →+* ℂ, 1 ≤ ‖σ x‖ * house x ^ (finrank ℚ K − 1)`; README: same | agree |
| 3.1 source (README 494) | W00 line 4526, printed p. 83 | Proposition 3.14: archimedean `v`, `log |f(γ)|_v ≥ −(D−1) log L(f) − D Σ Nᵢ h(…)`; `f = X`, `γ` integral gives exponent `D − 1` | locator and "compare" right |
| 3.5 new sentence (README 550–552) | IntegralIwasawaTheory §4.1b on main, line 566 | there: `N ≥ 1`, `2M ≤ N`, bound `C N A`; here: `M ≥ 1`, `2M ≤ N`, bound `C · (N · A)` | same bound; sentence true |
| 3.5 "also for a system with no equation" | `M = 0`, `N = 1` | §4.1b: `1 ≤ 1`, `0 ≤ 1` admitted, unit vector of house `1 ≤ C·1·A`; here `0 < M` fails | sentence true |
| 3.5 statement (Lean 322) | `K = ℚ`, `ξ₀ + ξ₁ = 0`, `A = 1`, `N = 2`; `M = N = 1`, `a = (1)` | `ξ = (1, −1)`, house `1 ≤ 2C`; second: `2 > 1` excluded, only `ξ = 0` solves | holds; `2M ≤ N` needed |
| 3.5 *Lean:* name (README 550) | `Suggested.lean` line 322 | name declared there; `exists_siegelConstant` absent from pinned Tau Ceti (0 hits) and no longer claimed | previous finding repaired |
| 3.2 needs 3.1 (affected, README 519) | `K = ℚ`, `δ = 2`, `a = 1`, `α = 1/2`, `H = 1` | `δ^a α = 1`: `1 ≤ 2¹ · (1/2) · 1⁰ = 1` | consistent with 3.1 |
| 8.2 compares with 3.1 (affected, README 933) | `K = ℚ`, `x = p = 3` | ultrametric, exponent `1`: `3 · (1/3) = 1`; exponent `0` gives `1/3 < 1`; archimedean 3.1: `3 · 3⁰ = 3` | consistent |
| Consumer list, changed name (README 1206) | DiophantineApproximationAndTranscendence on main | name present at its lines 257, 3938 as Tau Ceti's; 0 occurrences of this roadmap's name | name right; list stale (C02) |

- Earlier findings, against this head: R01 repaired (README 549–552 keeps `NumberField.house.exists_const_ne_zero_int_vec_house_le` and makes no claim about the library); C01 repaired (restatement replaced by `#check`, import added); C02 repaired (3.1 dropped from the `House/` bullet, which keeps 3.2, 3.3, 3.5); C03 not repaired, untouched text (C02 here); C04 not repaired (in C01 here); N01 repaired for 3.1.
- Source locators checked against the text: 1 (W00 Proposition 3.14, W00 line 4526, printed p. 83), the only sampled target in changed or affected text that has a locator (3.1); 5.3 cites the same proposition through 3.2.
- Library declarations opened at the pins: Tau Ceti `NumberTheory/Height/House.lean` lines 73 and 402; `NumberTheory/NumberField/SiegelsLemma.lean` searched; Mathlib `NumberField.norm_norm_le_norm_mul_house_pow` and `NumberField.house.exists_ne_zero_int_vec_house_le` pinned by `#check` in the file.
- Cross-roadmap citations resolved: IntegralIwasawaTheory §4.1b (main, heading at line 558, statement at 566); DiophantineApproximationAndTranscendence and IntegralIwasawaTheory read on main for the consumer bullets.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The change adds no `*Needs:*` edge.
- Automatic checks: all passed. `lake env lean` on `TauCetiRoadmap/LinearFormsInLogarithms/Suggested.lean`: exit 0, 72 `sorry` warnings (73 before the removed restatement), no error, no other warning. The elaborated `#check` type was compared with README 3.1. The diff adds no theorem, so the one-tactic probe has nothing new to try.
- Record: 9 layers at the merge base, 9 at the head; headings identical; 3.1 keeps its statement and names its declaration. One Lean declaration removed (the 3.1 restatement, which the pinned library proves), none added.
- Outside the folder the diff touches only the 17 other roadmap folders that are this pull request's own.

Overlap check: read DiophantineApproximationAndTranscendence (main), IntegralIwasawaTheory (main), SubspaceTheorem (main). Liouville's inequality 3.1: realised by Tau Ceti, cited here and by DiophantineApproximationAndTranscendence. Siegel's lemma with a constant: stated here (3.5) and in IntegralIwasawaTheory §4.1b, now cross-referenced; the double statement predates this change (C02). SubspaceTheorem shares nothing. The revision of the first two in another open pull request was not read from files.

Source independence: changed passages only; 4 passages (3.1 statement, the `*In Tau Ceti:*` line, the 3.5 sentence, the `Suggested.lean` docstring) compared with 3 texts (W00 at line 4526, the Tau Ceti docstring at House.lean line 399, IntegralIwasawaTheory §4.1b), none shared beyond the forced one-line statement; largest share W00, 19 of 44 `*Source:*` lines; arrangement not compared, since no layer is added, removed or reordered.

Research link: the headline targets are Baker's theorem on linear forms in logarithms (Baker 1975, ch. 2), the Schneider–Lang criterion and its corollaries (Waldschmidt 2000, ch. 4) and Brumer's `p`-adic analogue (Brumer 1967), which gives Leopoldt's conjecture for abelian fields. Rests on the README's summary and References.

## Not verifiable

- The Tau Ceti commit `b16b8b6a77a` the description cites is not available locally; only the pin `2fd255d` was read.
- The open revision of DiophantineApproximationAndTranscendence and IntegralIwasawaTheory was not read from files; the overlap tool reports no id of this roadmap that it drops.

## Source issues

- none

## For the human reviewers

- none

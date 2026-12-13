# Review of LargeDeviations (pull request #5420 at ea59dc2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 32 lines changed since `27a7651`. The whole change is the merge of main into the branch: main now states the Cramér–Chernoff tail limit as its own section 4.5, after Cramér's theorem on the line, where it stood in 4.2 before; this pull request's own change to the folder (the four statements of 1.2) is line for line what the previous review read. The moved statement was recomputed on its degenerate cases and its needs now run in one direction. Accepted, with one small correction carried over on text this pull request does not touch and no format note; two points remain for the human reviewers.

## C01 — Untouched text: Layer 1 items that the pinned Tau Ceti proves do not name their declarations

Carried from the two previous reviews, and still not asked of this pull request. The README (1.1, 1.2 and 1.4) presents as open targets statements that the pinned Tau Ceti has for families along a filter at an inverse speed: `IsGoodRateFunction.exists_isMinOn` (`TauCeti/Probability/LargeDeviations/Basic.lean`) and `HasLDP.iInf_eq_zero`, `HasLDP.exists_eq_zero`, `HasLDP.tendsto_log_measure`, `HasLDP.exists_eventually_measure_compl_le`, `HasLDP.unique` (`RateFunction.lean` of the same directory). The README mentions `HasLDP` nowhere, while CoulombAndRieszGases §2.2 states its principles with it. A separate pull request would add an `*In Tau Ceti:*` line to each such item and say in Conventions how `LargeDeviationPrinciple μ a I` reads as `HasLDP atTop ε μ I` with `ε = a⁻¹`.

<details>
<summary>What was checked</summary>

## Previous findings

The previous review had no finding (R) and no format note; its one small correction is accounted for here.

- C01 (Layer 1 items proved in Tau Ceti carry no declaration names) — not repaired, and not asked of this pull request: the README still has no `*In Tau Ceti:*` line and no mention of `HasLDP`; written again as C01 above.

The changed passages: 4.2 keeps Chernoff's bound and its Markov and Jensen route; the limit, its route (essential supremum `M`, the three cases `x < M`, `x = M`, `x > M`) and its needs line are now 4.5, and the Dependencies line of Layer 4 reads 4.1 → 4.2 → 4.3 → 4.5. This text is main's own (the folder's difference from main is unchanged: 66 insertions, 7 deletions, the four statements of 1.2). No layer and no item is removed: the limit keeps its statement, its locator and its Lean name, and the docstring of `tendsto_log_sampleMeanLaw_Ici` now says 4.5. Section 4.3 uses only the bound of 4.2, and 6.2 cites "4.2 (bound)", so nothing in the folder still cites 4.2 for the limit; the roadmaps of this pull request cite LargeDeviations §§1.2, 1.4–1.5 and 6.2 only.

Automatic checks: the targeted build passes; `Suggested.lean` elaborates with 40 `sorry` warnings and the output of its `#check` lines, nothing else; the check of the direction of supply (every roadmap this one cites must come before it in the merge order, and no two may cite each other) read 36 roadmaps and 147 edges and reports no problem: no upward citation and no cycle; nothing changes outside the pull request's own roadmap folders. The pull request's sentence on this folder ("§1.2 gains scaling and normalization … and almost sure convergence from a principle") still describes its change at this head.

Automatic checks set aside as false positives: the rule against TeX-only syntax flagged `inf_{y > x}` in the proof route of 4.5; it stands inside a code span that runs over a line break, which the scanner reads as two lines (keeping the span on one line would silence it). The rule against a section comment with no declaration under it flagged the last heading of `Suggested.lean`; that heading introduces the `#check` lines that pin library declarations, which the form rules allow.

</details>

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.5 `tendsto_log_sampleMeanLaw_Ici` | fair coin at `x = 3/4`, `x = 1 = M`, `x = 2 > M`; `δ₀` at `x = 0`; `N(0,1)` at `x = m`; integrable law with `Λ = ⊤` on `(0, ∞)` | rate `0.130812`, exact values `−0.150820` (100), `−0.133945` (1000); `M`: `2^{−(n+1)}` gives `−log 2` = rate; `x > M`: `⊥ = −⊤` constantly; `δ₀`: `0 = 0`; `m`: `−log 2/(n+1) → 0`; heavy tail: rate `0`, liminf `≥ 0` from 4.3 | true; README equals Lean (`Integrable id ν`, `∫ y dν ≤ x`, both explicit) |
| 4.5 proof route | right-continuity at `x = m`; `ν{M} = 0`; `M = m` | convexity gives `limsup_{y↓m} Λ*(y) ≤ Λ*(m)`, monotonicity `≥`; `ν{M} = 0`: `P = 0` and `−log 0 = ⊤`; `M = m`: only the cases `x = M`, `x > M` occur | sound; inputs are 4.1, 4.2, 4.3 as its needs line says |
| 4.2 `log_sampleMeanLaw_Ici_le` | fair coin `n = 0`, `x = 1`; `λ ≤ 0` | `P = 1/2 = exp(−log 2)`, equality; `λx − Λ(λ) ≤ λ(x − m) ≤ 0` by Jensen | true; route no longer uses 4.3 |
| Layer 4 Dependencies | the needs lines of 4.2, 4.3, 4.4, 4.5 | 4.2 ← 4.1; 4.3 ← 1.3, 4.1, 4.2; 4.4 ← 1.5, 2.1, 4.1, 4.3; 4.5 ← 4.1, 4.2, 4.3 | acyclic; agrees with the line |

The rows for untouched statements stand as in the previous review, of `27a7651`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 (changed) | no other roadmap | n/a | n/a | needs line: 4.1 and Mathlib `measure_ge_le_exp_mul_mgf`, `iIndepFun.mgf_sum` |
| 4.5 (new section number) | no other roadmap | n/a | n/a | needs line: 4.1, 4.2, 4.3 |

- Elaborated signature of `tendsto_log_sampleMeanLaw_Ici` compared with 4.5: no binder lost; it uses no section variable.
- Library declarations confirmed at the pin by the file's own `#check` lines: `iIndepFun.mgf_sum` elaborates; the changed needs lines add no new library name.
- Elaboration: 40 `sorry` warnings, no error. Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`.
- README against the merge base: no layer, section or item removed; the folder against main is unchanged from the previous review (4 Lean declarations added, 0 removed).
- Source locators: 4.5 cites Kallenberg, Theorem 24.3, p. 532, unchanged from the former 4.2 and not readable (below); the fair-coin Example was recomputed.
- Cross-roadmap citations resolved: CoulombAndRieszGases cites LargeDeviations §§1.2, 1.4–1.5, 6.2; none names 4.2 or 4.5.
- Pull request text: its sentence on this folder agrees with the head; the renumbering is main's and needs no mention.

Overlap check: read HopfieldModelThermodynamics, PACBayesBounds, ConvexAnalysisAndDuality; nothing shared (the change adds no object; `fenchelConjugate` is taken from Tau Ceti, as before).

Source independence: changed passages only: 2 passages (4.2 and 4.5, text moved without rewording) compared with 0 readable sources, since Kallenberg and Dembo–Zeitouni are not readable; largest share DemboZeitouni, 55 of about 115 locators, text and contents not readable; the diff adds one section and no layer, and the order 4.3 before 4.5 is forced by the needs line of 4.5.

Research link: the headlines are the theorems of Cramér, Gärtner–Ellis, Sanov, Varadhan, Bryc and Dawson–Gärtner as in Dembo–Zeitouni (1998); the added statements serve the large deviations of Coulomb and Riesz gases after Serfaty's lectures, as CoulombAndRieszGases §2.2 uses them. Rests on the README's Downstream consumers and on that roadmap's text.

## Not verifiable

- 4.5, Kallenberg, Theorem 24.3, p. 532: recorded as paywalled and not read; the locator is the one the former 4.2 carried.
- The locators into Dembo–Zeitouni, Kallenberg, Klenke and Ellis of the other sampled targets: recorded as paywalled and not read; the change alters none of them.

## Source issues

- none

## For the human reviewers

- Licence: the README's "Prior formalization" names files of lean-CKMA as design ideas; that repository was not read, so `Suggested.lean` was not compared with it.
- Not tested: DemboZeitouni carries 55 of about 115 locators and could not be read legally; wording and arrangement were not checked against its text.

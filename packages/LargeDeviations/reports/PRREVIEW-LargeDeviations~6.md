# Review of LargeDeviations (pull request #5420 at 27a7651)

**Verdict:** accepted

**Summary.** An incremental re-review of the 42 lines changed since `90c5486`. The four statements of 1.2 that the README named are now declared in `Suggested.lean` (scaling, the limit of the logarithm of the total mass, renormalization, almost-sure convergence); each was recomputed with its degenerate cases and agrees with the README, and the proof route now says how the total-mass limit relates to the continuity-set limit. Accepted, with one small correction carried over on text this pull request does not touch and no format note; two points remain for the human reviewers.

## C01 — Untouched text: Layer 1 items that the pinned Tau Ceti proves do not name their declarations

Carried from the previous review, and still not asked of this pull request. The README (1.1, 1.2 and 1.4) presents as open targets statements that the pinned Tau Ceti has for families along a filter at an inverse speed: `IsGoodRateFunction.exists_isMinOn` (`TauCeti/Probability/LargeDeviations/Basic.lean`) and `HasLDP.iInf_eq_zero`, `HasLDP.exists_eq_zero`, `HasLDP.tendsto_log_measure`, `HasLDP.exists_eventually_measure_compl_le`, `HasLDP.unique` (`RateFunction.lean` of the same directory). The README mentions `HasLDP` nowhere, while CoulombAndRieszGases §2.2 states its principles with it. A separate pull request would add an `*In Tau Ceti:*` line to each such item and say in Conventions how `LargeDeviationPrinciple μ a I` reads as `HasLDP atTop ε μ I` with `ε = a⁻¹`.

<details>
<summary>What was checked</summary>

## Previous findings

The previous review had no finding (R); its small corrections and format note are accounted for here.

- C01 (four names of 1.2 not declared) — repaired: `Suggested.lean` declares `LargeDeviationPrinciple.smul`, `.tendsto_log_measure_univ`, `.normalize` and `.ae_tendsto_infEDist_zero`, the last with `∀ n, AEMeasurable (Y n) P`.
- C02 (total mass is the continuity-set limit at `univ`) — repaired: "the continuity-set limit at `s = univ` … the upper bound at `F = univ` and the lower bound at `U = univ` give it directly, so `a → ∞` is not needed".
- C03 (Layer 1 items proved in Tau Ceti carry no declaration names) — not repaired, and not asked of this pull request: written again as C01 above.
- N01 ("finite families") — repaired: the bullet and completion criterion 1 read "Scaling, total mass and normalization".

Automatic checks: the targeted build passes; `Suggested.lean` elaborates with 40 `sorry` warnings and the output of its `#check` lines, nothing else; the check of the direction of supply (every roadmap this one cites must come before it in the merge order, and no two may cite each other) read 28 roadmaps and 123 edges and reports no problem: no upward citation and no cycle; nothing changes outside the pull request's own roadmap folders. The pull request's sentence on this folder still describes the head.

Automatic checks set aside as false positives: the rule against a section comment with no declaration under it flagged the last heading of `Suggested.lean`; that heading introduces the `#check` lines that pin library declarations, which the form rules allow.

</details>

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| `LargeDeviationPrinciple.smul` | closed `F`, `F = ∅`, `μₙ(F) ∈ {0, ⊤}`, `I x = ⊤`, `a n = 0` | `r·(log c + log μ) = r·log c + r·log μ` for real `log c`; `limsup = κ + limsup ≤ κ − inf_F I = −inf_F J`; `∅`: `κ + ⊥ = ⊥`; `J = ⊤` where `I = ⊤` | true; equals README |
| `LargeDeviationPrinciple.tendsto_log_measure_univ` | `F = U = univ`; `a ≡ 0`; empty `X` | `limsup ≤ −m ≤ liminf`, so the limit is `−m`; `a ≡ 0`: upper bound at `∅` reads `0 ≤ ⊥`, hypothesis fails; `⨅ x` equals `⨅ x ∈ univ` | true without `a → ∞` |
| `LargeDeviationPrinciple.normalize` | `m < ⊤`; `μₙ(univ) = 0` infinitely often; `I x = ⊤`; `m = 0` | bound at `∅` forces `a n > 0` eventually, so zero mass gives value `⊥`, against limit `−m > ⊥`; `cₙ = μₙ(univ)⁻¹ ∈ (0, ⊤)`; `a⁻¹ log cₙ → m`; `↑(I − m) = ↑I − m` since `I ≥ m`; `⊤ − m = ⊤` | true; equals README |
| `LargeDeviationPrinciple.ae_tendsto_infEDist_zero` | `{I = 0} = ∅`; non-measurable `Yₙ`; `a n = log n` | `Fε = {infEDist ≥ ε}` closed, measurable, no zero; `P(Yₙ ∈ Fε) ≤ exp(−c a n)` eventually, summable at `δ = c`; empty zero set: `0 ≤ −c` fails, hypotheses inconsistent; `log n`: `∑ n^{−δ}` diverges | true with `hY` |
| 1.2 proof route, changed sentence | `s = univ` | `interior univ = closure univ = univ`; the two bounds meet at `−m` with no use of `a → ∞` | sound |

The rows for untouched statements stand as in the previous review, of `90c5486`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 (changed bullet and route) | no other roadmap | n/a | n/a | needs line: 1.1 and Mathlib only |
| Downstream consumers (unchanged bullet) | CoulombAndRieszGases §2.2 | yes, in this pull request | yes: it uses `normalize`, `tendsto_log_measure_univ`, `ae_tendsto_infEDist_zero`, now all declared | a consumer, not a supplier |

- Elaborated signatures compared with the README for the four new declarations: binders complete (`IsFiniteMeasure`, `OpensMeasurableSpace`, `IsProbabilityMeasure`, `AEMeasurable` all explicit); none lost a section variable.
- One-tactic probe on a scratch copy: none of the four closes by `simp` or by `rfl`; the total-mass limit does not follow from the continuity-set statement in one step, since that one assumes `a → ∞`.
- Elaboration: 40 `sorry` warnings, no error. Dependency check: 0 problems.
- README against the merge base: no layer, section or item removed or renumbered; Lean declarations: 4 added, 0 removed.
- Source locators: the changed passages carry none (derived by the proof route); the sampled targets lie outside the change.
- Cross-roadmap citations resolved: the three names CoulombAndRieszGases §2.2 and its supplier contract cite from 1.2 exist in `Suggested.lean`; no other folder of the repository uses the four names.
- Pull request text: "§1.2 gains scaling and normalization of a large deviation principle, the limit of the log-mass, and almost sure convergence from a principle" agrees with the head.

Overlap check: read HopfieldModelThermodynamics, PACBayesBounds, MathematicalStatisticsAsymptotic; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only: 3 passages compared with 1 source (AGZ Appendix D, which states none of them), none shared; largest share DemboZeitouni, 55 of about 115 locators, text and contents not readable; the diff adds, removes or reorders no layer.

Research link: the headlines are the theorems of Cramér, Gärtner–Ellis, Sanov, Varadhan, Bryc and Dawson–Gärtner as in Dembo–Zeitouni (1998); the added statements serve the large deviations of Coulomb and Riesz gases after Serfaty's lectures, as CoulombAndRieszGases §2.2 uses them. Rests on the README's Downstream consumers and on that roadmap's text.

## Not verifiable

- The locators into Dembo–Zeitouni, Kallenberg, Klenke and Ellis of the sampled targets: recorded as paywalled and not read; the change alters none of them.

## Source issues

- none

## For the human reviewers

- Licence: the README's "Prior formalization" names files of lean-CKMA as design ideas; that repository was not read, so `Suggested.lean` was not compared with it.
- Not tested: DemboZeitouni carries 55 of about 115 locators and could not be read legally; wording and arrangement were not checked against its text.

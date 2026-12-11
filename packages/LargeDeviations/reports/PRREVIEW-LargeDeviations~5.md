# Review of LargeDeviations (pull request #5420 at 90c5486)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 39 changed lines since `d2ef351`. The four statements added to 1.2 (scaling by constants, the limit of the logarithm of the total mass, renormalization of finite measures, almost-sure convergence to the zeros of a good rate) were recomputed with their degenerate cases and are true as written; their proof routes, the new Mathlib citations, the consumer bullet and the pull request's sentence on this folder were checked against the head and the pins. Accepted, with three small corrections (one of them on untouched text) and one format note, none blocking; two points are left for the human reviewers.

## C01 — Section 1.2 gives four Lean names that `Suggested.lean` does not declare

A reader who searches for `LargeDeviationPrinciple.smul`, `LargeDeviationPrinciple.tendsto_log_measure_univ`, `LargeDeviationPrinciple.normalize` or `LargeDeviationPrinciple.ae_tendsto_infEDist_zero` (the two new bullets of 1.2, lines 146–158) finds no declaration, although the opening of the README (lines 35–38) and the module docstring of `Suggested.lean` both say that the file states every headline that carries a Lean name. The pull request does not change `Suggested.lean`; CoulombAndRieszGases §2.2 cites three of the four names as if they were declared.

Either declare the four statements in `Suggested.lean`, or give the names in prose as proposed names. All four are statable against the file's own definitions: a scratch copy with the four signatures elaborates with `sorry` as its only warning. One point shows only in Lean: with `μ n = P.map (Y n)`, the almost-sure statement needs `∀ n, AEMeasurable (Y n) P` as an explicit hypothesis. Mathlib's `Measure.map` of a map that is not almost everywhere measurable is the zero measure; the zero family satisfies the principle with `I ≡ ⊤`, which is good, and then `{I = 0}` is empty and `Metric.infEDist (Y n ω) ∅ = ⊤` does not tend to `0`.

## C02 — The limit of the logarithm of the total mass is the continuity-set limit at `s = univ`

The sentence "`(a n)⁻¹ log μₙ(univ) → -m` in `EReal`, with no further hypothesis" (1.2, line 152) is the second bullet of 1.2 applied to `s = univ`, whose interior and closure are both `univ`; the proof route derives it again from the two bounds without saying so, so an implementer cannot see that the target asks for a one-line specialisation. In the scratch copy it closes by `LargeDeviationPrinciple.tendsto_log_measure ha h (by simp)` once `a → ∞` is assumed, and the pinned Tau Ceti proves the continuity-set limit without that assumption (`TauCeti.Probability.HasLDP.tendsto_log_measure`, `TauCeti/Probability/LargeDeviations/RateFunction.lean`). The proof route would say "the continuity-set limit at `s = univ`"; the remark "with no further hypothesis" then records what it adds, namely that `a → ∞` is not needed here.

## C03 — Untouched text: Layer 1 items that the pinned Tau Ceti proves do not name their declarations

The README (1.1, 1.2 and 1.4, lines 123–145 and 186–189) presents as open targets statements that the pinned Tau Ceti has, for families along a filter at an inverse speed: `IsGoodRateFunction.exists_isMinOn` (`TauCeti/Probability/LargeDeviations/Basic.lean`), and `HasLDP.iInf_eq_zero`, `HasLDP.exists_eq_zero`, `HasLDP.tendsto_log_measure`, `HasLDP.exists_eventually_measure_compl_le` and `HasLDP.unique` (`RateFunction.lean` of the same directory). The supplier contracts under "From Tau Ceti" do not mention `HasLDP` at all, while the new consumer CoulombAndRieszGases states its principles with it. A separate pull request would add an `*In Tau Ceti:*` line to each such item and say in Conventions how `LargeDeviationPrinciple μ a I` reads as `HasLDP atTop ε μ I` with `ε = a⁻¹`. This pull request did not write that text and is not asked to change it.

## N01 — "Finite families" in the title of the new bullet reads as families with a finite index set

In "Scaling and normalization of finite families" (1.2, line 146) the families are sequences of finite measures, and only the last sentence of the bullet uses finiteness. "Scaling, total mass and normalization" would say what the bullet holds.

<details>
<summary>What was checked</summary>

Previous findings: the previous review, of an earlier pull request's head, accepted with no finding outstanding; its one finding (the measurable `φ` of the moment condition in 2.2) lies in text this change does not touch and stands repaired (README line 73, `Suggested.lean` line 217).

Automatic checks: the targeted build passes; `Suggested.lean` elaborates with 36 `sorry` warnings and nothing else; the dependency check shows no upward or cyclic supply; nothing changes outside the pull request's own roadmap folders. The rule that a name the README presents as declared is declared in `Suggested.lean` fails for the names of C01.

Automatic checks set aside as false positives: the rule against a section comment with no declaration under it flagged the last heading of `Suggested.lean`; that heading introduces the `#check` lines that pin library declarations, which the form rules allow.

</details>

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.2 scaling: `cₙ • μₙ` has rate `J = I − κ` | closed `F`, `F = ∅`, `μₙ(F) = 0`, `μₙ(F) = ⊤`, `a n ≤ 0` | `log(cμ) = log c + log μ` for `0 < c < ⊤`; `limsup = κ + limsup ≤ κ − inf_F I = −inf_F J`; `∅`: `κ + ⊥ = ⊥` | true |
| 1.2 scaling, lower semicontinuity of `J` | `t ≥ 0`, `t + κ < 0` | `{J > t} = {I > t + κ}`, open; equal to `univ` when `t + κ < 0` | true |
| 1.2 scaling, shift `I + k` and `κ > inf I` | `κ = −k`; probability measures with `cₙ = exp(a n)` | `J = I + k`; for `κ = 1 > inf I = 0` no `ℝ≥0∞`-valued `J` exists, hypothesis empty | consistent |
| 1.2 total mass, "no further hypothesis" | `F = U = univ`; `a n = 0`; `a n < 0`; empty `X` | `limsup ≤ −m ≤ liminf`; upper bound at `∅`: `(a n)⁻¹·⊥` is `0`, `⊤`, `⊥` for `a n = 0, < 0, > 0`, so `a n > 0` eventually; empty: `⊥ → −⊤` | true |
| 1.2 renormalization | `m < ⊤`; `μₙ(univ) = 0` for finitely many `n`; `m = ⊤` (zero measures) | limit `−m > ⊥` and `a n > 0` give `μₙ(univ) > 0` eventually; `cₙ = μₙ(univ)⁻¹`, `(a n)⁻¹ log cₙ → m ∈ ℝ`; rate `I − m ≥ 0` | true |
| 1.2 almost-sure convergence | `a n = n`; `a n = log n`; `{I = 0} = ∅`; non-measurable `Yₙ` | `Fε = {infEDist ≥ ε}` closed, no zero; `P(Yₙ ∈ Fε) ≤ μₙ(Fε) ≤ exp(−c a n)`, summable; `log n`: `∑ n^{−δ}` diverges, hypothesis fails; see C01 | true for random variables |
| 1.2 proof route, the added sentences | decay bullet with `F = Fε`; summability | summability gives `a n → ∞`; `le_map_apply` needs no measurable `Fε`; countably many `ε` | sound |
| Total mass against the continuity-set bullet | `s = univ` | `interior univ = closure univ = univ`; scratch `example` closes by the existing statement and `simp` | special case (C02) |
| Completion criterion 1 and the Mathlib contract lines | the two added clauses | name exactly the two new bullets; both Mathlib names found at the pin | agree |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (new bullet) | CoulombAndRieszGases §2.2 | yes, in this pull request | yes: normalization of the unnormalized Gibbs measures, the limit of the partition function, the law of large numbers | a consumer, not a supplier; cites the names of C01 |

- Library declarations opened at the pin: `MeasureTheory.measure_limsup_atTop_eq_zero` (`Mathlib/MeasureTheory/OuterMeasure/BorelCantelli.lean`), `Metric.infEDist` (`Mathlib/Topology/MetricSpace/HausdorffDistance.lean`), and nine Tau Ceti declarations in `TauCeti/Probability/LargeDeviations/Basic.lean`, `RateFunction.lean` and `Varadhan.lean`; none states the scaling, the renormalization or the almost-sure convergence.
- Scratch elaboration: the four statements of C01 against the definitions of `Suggested.lean`, `sorry` the only warning; `Suggested.lean` itself: 36 `sorry` warnings, no error.
- README at the merge base against the head: no layer, section or item removed or renumbered; 1.2 gains two bullets, its proof route and needs line are extended.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: the sentence on LargeDeviations ("§1.2 gains scaling and normalization of a large deviation principle, the limit of the log-mass, and almost sure convergence from a principle") agrees with the head.
- Source locators: the added passages carry none (they are derived by the proof route); the sampled target 1.2 falls in the change, and its older locators are unchanged.
- Cross-roadmap citations resolved: one (the consumer bullet), in CoulombAndRieszGases §2.2 and its supplier contract.

Overlap check: read HopfieldModelThermodynamics, PACBayesBounds, MathematicalStatisticsAsymptotic; nothing shared (HopfieldModelThermodynamics consumes the principle of RandomMatrices §9.1 and states none of the added facts; the other two do not treat large deviations).

Source independence: changed passages only: 5 passages compared with 1 source (AGZ Appendix D, which states none of the added facts), none shared; largest share DemboZeitouni, 55 of about 115 locators, text and contents not readable; the diff adds, removes or reorders no layer.

Research link: the headlines are the theorems of Cramér, Gärtner–Ellis, Sanov, Varadhan, Bryc and Dawson–Gärtner as in Dembo–Zeitouni (1998); the added statements serve the large deviations of Coulomb and Riesz gases after Serfaty's lectures, as CoulombAndRieszGases §2.2 uses them. Rests on the README's Downstream consumers and on that roadmap's text.

## Not verifiable

- The locators into Dembo–Zeitouni, Kallenberg, Klenke and Ellis of the sampled targets, including the older bullets of 1.2: recorded as paywalled and not read; the change alters none of them.

## Source issues

- none

## For the human reviewers

- Licence: the README's "Prior formalization" names files of lean-CKMA as design ideas; that repository was not read, so `Suggested.lean` was not compared with it.
- Not tested: DemboZeitouni carries 55 of about 115 locators and could not be read legally; wording and arrangement were not checked against its text.

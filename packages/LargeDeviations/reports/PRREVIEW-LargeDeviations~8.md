# Review of LargeDeviations (pull request #5420 at e81d409)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `ea59dc2` (0 lines), so this round read the pull request's title and description against the head. The sentence on this folder describes its change exactly (the four statements added to 1.2, consumed by CoulombAndRieszGases §2.2), and the statements it names were recomputed on degenerate cases. Accepted, with one small correction carried over on text this pull request does not touch and no format note; two points remain for the human reviewers.

## C01 — Untouched text: Layer 1 items that the pinned Tau Ceti proves do not name their declarations

Carried from the previous reviews, and still not asked of this pull request. The README (1.1, 1.2 and 1.4) presents as open targets statements that the pinned Tau Ceti has for families along a filter at an inverse speed: `IsGoodRateFunction.exists_isMinOn` (`TauCeti/Probability/LargeDeviations/Basic.lean`) and `HasLDP.iInf_eq_zero`, `HasLDP.exists_eq_zero`, `HasLDP.tendsto_log_measure`, `HasLDP.exists_eventually_measure_compl_le`, `HasLDP.unique` (`RateFunction.lean` of the same directory). The README mentions `HasLDP` nowhere, while CoulombAndRieszGases §2.2 states its principles with it. A separate pull request would add an `*In Tau Ceti:*` line to each such item and say in Conventions how `LargeDeviationPrinciple μ a I` reads as `HasLDP atTop ε μ I` with `ε = a⁻¹`.

<details>
<summary>What was checked</summary>

## Previous findings

The previous review had no finding (R) and no format note; its one small correction is accounted for here.

- C01 (Layer 1 items proved in Tau Ceti carry no declaration names) — not repaired, and not asked of this pull request: the README still has no `*In Tau Ceti:*` line and no mention of `HasLDP`; written again as C01 above.

The changed passages: none in the folder. The two commits since `ea59dc2` are a merge of main and a commit on CoulombAndRieszGases and MarkovDiffusionOperators; neither touches `TauCetiRoadmap/LargeDeviations/`, and the folder's difference from main is unchanged (66 insertions, 7 deletions: the four statements of 1.2, their route and needs line, one Downstream consumers entry, the completion list and one line of Mathlib contracts).

The pull request's text against this head. The title names the new roadmap "and its supplier statements", which covers this folder. The description's sentence on it, "§1.2 gains scaling and normalization of a large deviation principle, the limit of the log-mass, and almost sure convergence from a principle, consumed by CoulombAndRieszGases §2.2", matches the head: the README adds exactly those items under 1.2, `Suggested.lean` adds `LargeDeviationPrinciple.smul`, `.tendsto_log_measure_univ`, `.normalize` and `.ae_tendsto_infEDist_zero`, no heading or declaration is removed or renumbered, and CoulombAndRieszGases lists the last three under LargeDeviations §1.2 in its supplier contracts, for its §2.2. "Builds on … RieszPotentialTheory, merged" is true of main. The description's sentences on the other folders belong to their own reviews. Nothing changes outside the seven roadmap folders the pull request names.

Automatic checks: the targeted build passes; `Suggested.lean` elaborates with 40 `sorry` warnings and the output of its `#check` lines, nothing else; the check of the direction of supply (every roadmap this one cites must come before it in the merge order, and no two may cite each other) reports no upward citation and no cycle.

Automatic checks set aside as false positives: the rule against TeX-only syntax flagged `inf_{y > x}` in the proof route of 4.5; it stands inside a code span that runs over a line break, which the scanner reads as two lines. The rule against a section comment with no declaration under it flagged the last heading of `Suggested.lean`; that heading introduces the `#check` lines that pin library declarations, which the form rules allow.

</details>

## Verified sound

The diff changes no statement; the rows are for the statements of 1.2 that the description names.

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.2 `LargeDeviationPrinciple.smul` | one-point space, `μₙ = δ`, `a n = n`, `I = 0`; `cₙ = e^{−kn}`, `k ≥ 0`; `κ > 0`; `I x = ⊤` | `κ = −k`, `J = k`, `(1/n) log cₙμₙ(univ) = −k = −inf J`; `κ > 0`: `J = −κ < 0` impossible, as the mass `e^{κn}` requires; `⊤ − κ = ⊤` | true |
| 1.2 `LargeDeviationPrinciple.tendsto_log_measure_univ` | empty space; `a ≡ 0`; `a n = −n` | empty: `log 0 = ⊥ = −⊤ = −inf ∅`; the bound at `F = ∅` forces `(a n)⁻¹·⊥ → ⊥`, so `a n > 0` eventually: `a ≡ 0` gives `0 ≤ ⊥`, `a < 0` gives `⊤ ≤ ⊥` | true with no hypothesis on `a`: limsup ≤ `−m` ≤ liminf at `univ` |
| 1.2 `LargeDeviationPrinciple.normalize` | `μₙ = e^{−n}δ`, `I = 1`; `m = ⊤`; `μₙ(univ) = ⊤` | `m = 1`, normalized `δ`, rate `1 − 1 = 0`; `m = ⊤` excluded by `hm` (`⊤ − ⊤`); infinite mass excluded by `IsFiniteMeasure` (`⊤⁻¹ = 0`) | true; README equals Lean |
| 1.2 `LargeDeviationPrinciple.ae_tendsto_infEDist_zero` | `Yₙ ≡ 1/n`, `I = 0` at `0`, `⊤` elsewhere; independent `Yₙ ∈ {0,1}`, `P(Yₙ = 1) = 1/n`, `a n = log n` | first: `infEDist = 1/n → 0`; second: principle holds with `I(1) = 1`, `∑ n^{−δ} = ∞` for `δ ≤ 1`, and `Yₙ = 1` infinitely often a.s. | true; the summability hypothesis is needed |

The rows for the other statements stand as in the previous review, of `ea59dc2`.

- Elaboration: 40 `sorry` warnings, no error. Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`.
- Library declarations opened: the definition `LargeDeviationPrinciple` in `TauCetiRoadmap/LargeDeviations/Suggested.lean` (closed and open bounds in `EReal`, with `ENNReal.log`), on which the four rows rest.
- Cross-roadmap citations resolved: CoulombAndRieszGases (this pull request) cites LargeDeviations §§1.2, 1.4–1.5, 6.2; all exist at this head with the declarations it names.
- README against the merge base: no layer, section or item removed; 4 Lean declarations added, 0 removed.
- Source locators: none in a changed passage (there is none); the additions to 1.2 carry no source and derive from 1.1 and the two bounds.
- Pull request text: title and the sentence on this folder agree with the head.

Overlap check: read HopfieldModelThermodynamics, PACBayesBounds, ConvexAnalysisAndDuality; nothing shared (the folder is unchanged; `fenchelConjugate` is taken from Tau Ceti, as before). The other open pull request that touches this roadmap (a marking of core roadmaps) merges cleanly with this one.

Source independence: changed passages only: 0 passages changed, so none compared; largest share DemboZeitouni, 55 of about 115 locators, text and contents not readable; the change adds, removes and reorders no layer.

Research link: the headlines are the theorems of Cramér, Gärtner–Ellis, Sanov, Varadhan, Bryc and Dawson–Gärtner as in Dembo–Zeitouni (1998); the added statements serve the large deviations of Coulomb and Riesz gases after Serfaty's lectures, as CoulombAndRieszGases §2.2 uses them. Rests on the README's Downstream consumers and on that roadmap's text.

## Not verifiable

- The locators into Dembo–Zeitouni, Kallenberg, Klenke and Ellis of the sampled targets: recorded as paywalled and not read; no change since the previous review alters any of them.

## Source issues

- none

## For the human reviewers

- Licence: the README's "Prior formalization" names files of lean-CKMA as design ideas; that repository was not read, so `Suggested.lean` was not compared with it.
- Not tested: DemboZeitouni carries 55 of about 115 locators and could not be read legally; wording and arrangement were not checked against its text.

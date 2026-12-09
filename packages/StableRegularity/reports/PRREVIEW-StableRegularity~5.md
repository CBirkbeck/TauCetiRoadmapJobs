# Review of StableRegularity (pull request #4820 at 723931e)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. This is an incremental re-review of the 4 lines changed since `f2c9c06`; the previous review had no finding, and its one small correction is repaired: the Conventions now free `η` and `γ` for §§4.1–4.2 together, which is the generality of the Lean statements. The sampling estimate was recomputed at that generality and holds for every real `η` and every `γ > 0`. Three points remain for the human reviewers, unchanged from the previous review.

## Previous findings

The previous report had no finding (no R item). Its small correction, at this head:

- C01 — repaired: Conventions (README lines 40–41) read "For the sampling estimate and the goodness splitting lemma in §§4.1–4.2, `η` may be any real and `γ` any positive real", matching `card_powersetCard_filter_le` (`η γ : ℝ`, `0 < γ`). No new problem introduced.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §4.1 sampling estimate for `η` real, `γ > 0` (`card_powersetCard_filter_le`), as the Conventions now state it | `n = 0`; `η ≤ 0`; `η > 1`; `r = 1`; `n = 2, r = 2, #E = 1, η = 0.6, γ = 0.4`; all `n ≤ 12`, `r ∣ n`, `#E ≤ n`, `η ∈ {#E/n⁺, 0.3, 0.7, 1.5, 5}`, `γ ∈ {0.01, …, 3}` | `n = 0` or `η ≤ 0`: `#E < ηn` false. `η > 1` or `r = 1`: count `0`. Small case: count `1` against `6e^(−0.16) ≈ 5.11`. Enumeration: `0` violations. In general Hoeffding gives `e^(−2γ²n/r) ≤ e^(−2γ²n/r²)` | true at the stated generality | none |
| §4.2 splitting lemma (`exists_isEquipartition_isGood`), which cites §4.1 with the same `η`, `γ` | `η = 5, γ = 1`; `η ≤ 0` | Route applies §4.1 with `η` real, `γ > 0`; the Conventions now grant exactly that for both sections; Lean binders `{η γ : ℝ} (hγ : 0 < γ)` in both | README and Lean agree | none |

The rows for the statements the change does not touch stand as in the previous review, of `f2c9c06`.

- Source locators checked against the text: 0 new (the changed sentence carries none; §4.1 is the roadmap's own statement; MalliarisShelah2014 line 1109 only names the hypergeometric distribution in a proof).
- Library declarations: the two Lean signatures of Layer 4 read in `TauCetiRoadmap/StableRegularity/Suggested.lean` (unchanged by the diff).
- Cross-roadmap citations: none to resolve; the change adds no supplier and no roadmap citation. Nothing changed outside the folder.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration: `Suggested.lean` elaborates with ten `declaration uses sorry` warnings and nothing else; no `set_option`, no sorried data. The diff changes no Lean line, so the previous probe of the ten targets stands.
- Pull request text against this head: title and description (seven layers, ten admitted targets, "the splitting lemma, which needs only `γ > 0`", the pins) agree with the head; the change alters nothing they describe.

Overlap check: read Regularity, OnlineLearningAndLittlestoneDimension, StatisticalLearningTheory; nothing shared (the change adds no object).

Source independence: changed passages only; 1 passage compared with 2 sources, none shared; largest share MalliarisShelah2014, 11 of 14 locators; contents not compared again (the change adds, removes and reorders no layer).

Research link: The headline targets are Theorem 5.18 and Conclusion 5.19 of Malliaris–Shelah (2014); their Notes (2021) name the later work that builds on it, by Terry–Wolf in the arithmetic setting and by Ackerman et al. for hypergraphs. Rests on the README's sources, as read.

## Not verifiable

- Hodges, *Model Theory*, Lemma 6.7.9: no legal copy was read (as in the previous reviews; the change does not touch it).

## Source issues

- **Error** in MalliarisShelah2014 at Claim 5.13(3), p. 1578: the source says a large `ε`-excellent set splits into `r` equal pieces that are `ε′`-excellent, for every `ε′ > ε` and `r ≥ 1`; it should be that the pieces are `ε′`-good, or excellent with the test tolerance kept at `ε`: already for `r = 1` a `1/3`-excellent set need not be `2/5`-excellent; affects the proof.
- **Error** in MalliarisShelahNotes2021 at Corollary 1.16, p. 421: the source says the same splitting of an `ε`-excellent set into `ζ`-excellent pieces for every `ζ > ε`; it should be as in the previous item (the same seven-type example, which is `8`-edge stable, refutes it); affects the proof.

## For the human reviewers

- Scope: §2.2, §§4.1–4.2, the parameter calculation of §5.2 and the bounds `2(8/ε)^t`, `2(4/ε)^(2t)` of §§5.3, 6.2 are the roadmap's own and stated in no refereed source; the reviews recomputed them by hand and found them correct.
- Scope: the README (§4.2 Checks, References) says that the published Claim 5.13(3) and the Notes' Corollary 1.16 are false. The counterexample was recomputed over every test set and holds for both.
- Licence: the README cites `github.com/cameronfreer/regularity-lemmata` at `8e24d2db` (Apache-2.0 per its file headers; its author opened this pull request) as related work. The roughly 120 lines of proofs in `Suggested.lean` were not compared with it line by line.

# Review of EntropyAndSourceCoding (pull request #7099 at 578e744)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 44 changed lines since `81c55ec`. The change is a supplier addition: section 1.4, the equality case of relabelling, at the end of Layer 1, with its declaration in `Suggested.lean`. Its statement, route, Checks and Lean signature were checked by computation, against the pinned Tau Ceti and against ProbabilisticAndMetricNumberTheory §5.1a on main: it is true as stated, placed and numbered correctly, owned by no other roadmap or library, and elaborates both on this head and merged with the other open revision of this roadmap. Accepted with two small corrections (the inequality half is at the pin in partition-entropy form; the description names the addition only generically) and one format note on untouched text, none blocking; nothing is left for a human to decide.

## C01 — The inequality half of 1.4 is already at the pin; only the equality case is new work

Section 1.4 reads as if both halves need proving. An implementer can take `H(g ∘ X) ≤ H(X)` from the library and spend the effort on the equality case. Tau Ceti has `TauCeti.countablePartitionEntropy_comp_le` (`TauCeti/InformationTheory/PartitionEntropy.lean`): for every measure and every `f`, the partition entropy of `f ∘ a` is at most that of `a`. Tau Ceti also has `TauCeti.countablePartitionEntropy_eq_ofReal_labelEntropy` (`TauCeti/InformationTheory/PartitionEntropy/Finite.lean`): on a finite alphabet, under a probability measure, the partition entropy is `ENNReal.ofReal` of `TauCeti.labelEntropy`. That definition has the same body as this roadmap's `labelEntropy`. Together, with `TauCeti.labelEntropy_nonneg`, they give the inequality. No declaration at the pin gives the equality case: `TauCeti.labelEntropy_comp_of_injective` assumes `Function.Injective`.

A sentence at the start of the route of 1.4 (README line 209) would say so. If it is added, the matching entry would go under `### From Tau Ceti`, which now says nothing is consumed. The statement stays as it is.

## C02 — The description names the supplier addition only as "new sections at the end of a layer"

A reader of this roadmap cannot tell from the description which section was added or that `Suggested.lean` gained a declaration. The description says "Supplier additions: `TauCetiRoadmap/EntropyAndSourceCoding` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)". The head adds exactly one section and one declaration. Text that would be right: "Supplier addition: EntropyAndSourceCoding §1.4, the equality case of relabelling, at the end of its Layer 1, with the declaration `labelEntropy_comp_le_and_eq_iff` in its `Suggested.lean`; nothing else in that folder changes."

## N01 — Untouched text: README, "How to read the build" (line 43) and "Scope and ownership" (line 496)

Both list what Layer 1 proves (submodularity, Shearer's lemma, Fano's inequality) and do not name 1.4. A separate revision could add "the equality case of relabelling" to each. The supplier-addition rules keep these lines out of this pull request.

<details><summary>What was checked</summary>

- Automatic checks: all passed. The only note was the bare `import Mathlib`, which is about form and not a remark.
- The targeted elaboration of `Suggested.lean` gives 16 `sorry` warnings and nothing else. A probe of the file merged with the open revision #6731, which imports `TauCeti.InformationTheory.LabelEntropy` and opens `TauCeti (labelEntropy condLabelEntropy)`, also elaborates. There the new declaration's `labelEntropy` resolves to Tau Ceti's. The two heads merge cleanly and change different sections, so neither needs to be rebased on the other.
- Earlier remarks: the previous report on this folder reviewed #6731, an open revision of this roadmap. Its two small corrections and two format notes concern text that #6731 adds (the `*In Tau Ceti:*` lines, the import of Tau Ceti's entropy, the paragraph on outside formalizations). None of that text is in this head, so none of those remarks applies to this change.
- Not verifiable: Polyanskiy–Wu could not be fetched through the sources service, so no textbook locator for the equality case was read. Section 1.4 cites no source; it derives its statement from 1.1 and §5.1a.

</details>

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4 inequality `H(g ∘ X) ≤ H(X)` | fair bit, `g` constant; uniform on 3, two merged; 20,000 random laws (≤ 5 values, zeros allowed, ≤ 4 targets) | `0 ≤ 0.6931`; `0.6365 ≤ 1.0986`; no violation | true | C01 (half at pin) |
| 1.4 "if": injective on positive values ⇒ equality | uniform on `{0,1}` in `{0,1,2}`, `g 1 = g 2`; constant `X` | `log 2 = log 2`; `0 = 0` | true | none |
| 1.4 "only if": equality ⇒ injective on positive values | two values of mass `1/2` merged; random laws | `0 < log 2`; equality ⟺ injectivity on support in all 20,000 | true | none |
| 1.4 route: `H(X) = H(g∘X) + H(X | g∘X)`, terms `p_a log(p_(g a)/p_a)` | uniform on 3, two merged | `H(X|g∘X) = (2/3) log 2 ≈ 0.4621`; `0.6365 + 0.4621 = 1.0986 = log 3` | true | none |
| 1.4 Check 1 (fair bit, constant `g`) | computed | `0 < log 2 ≈ 0.6931` | true | none |
| 1.4 Check 2 (unused value merged) | computed | both sides `log 2 ≈ 0.6931` | true | none |
| 1.4 Check 3 (`log 3 − (2/3) log 2`) | computed | `0.636514 < 1.098612` | true | none |
| Lean: `hX : Measurable X` needed | non-measurable `X` with two fibres of outer measure `1`, merged | both entropies `0`, `g` not injective on support | iff fails without `hX`; present | none |
| Lean signature vs README | `#check @…labelEntropy_comp_le_and_eq_iff` | probability measure, `Fintype A C`, measurable singletons, `hX`, `Set.InjOn g {a | 0 < μ.real (X ⁻¹' {a})}` | same generality as the README | none |
| One-tactic probe | `simp [labelEntropy]` | goal remains (sums of `negMulLog`) | not padding | none |
| Consumer use (EntropyProfilesAndGaussianModels 3.2) | uniform law on a finite slice | every value positive, so equality forces `g` injective | hypotheses cover the use | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | ProbabilisticAndMetricNumberTheory §5.1a | yes, on main | yes: chain rule `H((X,Y)) = H(Y) + H(X|Y)` for measurable labels into finite types on a probability space; used with `Y = g ∘ X` | `g ∘ X` is measurable, every subset of a finite type with measurable singletons being measurable |
| 1.4 | EntropyAndSourceCoding 1.1 (own) | yes | yes: relabelling by a map injective on the values (`a ↦ (a, g a)`), termwise nonnegativity of `H(X | Y)` | internal |

- Record against the merge base: 44 insertions, 0 deletions; no layer, section, item or `*Needs:*` line removed or renumbered. Id 1.4 is the next free id, at the end of Layer 1 before `### Examples`, as a `###` heading like 1.3. No list line was added, no record line, no gap wording, no hidden characters.
- Library declarations opened at the pin: 6. `TauCeti/InformationTheory/LabelEntropy.lean`: `labelEntropy_comp_of_injective`, `labelEntropy_nonneg`, `labelEntropy_le_labelEntropy_pair`. `TauCeti/InformationTheory/PartitionEntropy.lean`: `countablePartitionEntropy_comp_le`. `TauCeti/InformationTheory/PartitionEntropy/Finite.lean`: `countablePartitionEntropy_eq_ofReal_labelEntropy`, `countablePartitionEntropy_uniformOn_of_injOn`. None states the equality case.
- Cross-roadmap citations resolved: 1 (ProbabilisticAndMetricNumberTheory §5.1a on main). The consumer's three citations of §1.4 resolve to this section.
- Source locators: the seeded sample falls in changed text only at 1.4, which has no locator; 1.1 to 3.3 lie in untouched text and were not re-verified.
- Elaboration: head 16 `sorry` warnings only; merged probe with #6731 elaborates. Signature check of the new declaration done with `#check`, no binder lost. The three flagged definitions (`subLabel`, `mergeLabel`, `blockLabel`) are unchanged and do not use `[MeasurableSpace Ω]`.
- Dependency check: `depcheck: 39 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside the pull request's two roadmap folders changed.
- Overlap check: read ChannelCoding, InformationTheoreticCryptography and ComparisonSortingAndSelection (on main), and EntropyCountingInGraphs, ChannelPolarization, FractionalCoversAndJoinSizeBounds, TransferMatrixMethod and AxiomaticCharacterizationsOfEntropy (open). I also searched every open head and main for the equality case: nothing shared. #6731 changes this roadmap and merges cleanly; no id is added twice.
- Downstream use: not repeated (a review of a change); the consumer's use of 1.4 is the last row of the table.

Source independence: changed passages only; 4 passages (the statement, route and Checks of 1.4, and its Lean docstring) compared with 3 cached sources (Galvin, Gallager, MacKay; none states the equality case) and with the docstrings of the pinned Tau Ceti files above; none shared. Largest share Gallager, 10 of 19 locators. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: Shannon's source coding theorem and the asymptotic equipartition property (1948) are the headlines of Layers 2–3. Shearer's lemma (Chung, Frankl, Graham, Shearer 1986) drives the entropy counting method surveyed by Galvin (2014), and Fano's inequality (1961) gives the converse of channel coding. This rests on the README's references and Galvin's text.

Scope: mainstream mathematics — information theory: MacKay (Cambridge University Press 2003, per the text's copyright line) carries 3.2; Shearer's lemma is from J. Combin. Theory Ser. A (1986), per Galvin's bibliography; Polyanskiy–Wu and Gallager venues unverified. The added §1.4 is a standard entropy property needed by EntropyProfilesAndGaussianModels 3.2.

## Not verifiable

- Polyanskiy–Wu, *Information Theory: From Coding to Learning*: the sources service refused the copy on the first author's MIT host as not shown to be an author's page. It was wanted only to confirm a textbook locator for the equality case, which 1.4 does not cite.

## Source issues

- none

## For the human reviewers

- none

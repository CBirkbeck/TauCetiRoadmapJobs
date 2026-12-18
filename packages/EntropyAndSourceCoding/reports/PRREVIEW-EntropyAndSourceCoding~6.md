# Review of EntropyAndSourceCoding (pull request #7099 at 578e744)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 44 changed lines since `81c55ec`. The change is a supplier addition: section 1.4, the equality case of relabelling, at the end of Layer 1, with its declaration in `Suggested.lean`. Its statement, route, Checks and Lean signature were recomputed and checked against the pinned Tau Ceti and ProbabilisticAndMetricNumberTheory §5.1a on main: it is true as stated, placed and numbered by the rule, stated nowhere else, and elaborates on this head and merged with the other open revision of this roadmap. Accepted with two small corrections (the inequality half is at the pin in partition-entropy form; the description names the addition only generically) and one format note on untouched text, none blocking; nothing is left for a human to decide.

## C01 — The inequality half of 1.4 is already at the pin; only the equality case is new work

Section 1.4 reads as if both halves need proving, so an implementer may redo what the library has. Tau Ceti has `TauCeti.countablePartitionEntropy_comp_le` (`TauCeti/InformationTheory/PartitionEntropy.lean`): for every measure and every `f`, the partition entropy of `f ∘ a` is at most that of `a`. It also has `TauCeti.countablePartitionEntropy_eq_ofReal_labelEntropy` (`TauCeti/InformationTheory/PartitionEntropy/Finite.lean`): on a finite alphabet, under a probability measure, the partition entropy is `ENNReal.ofReal` of `TauCeti.labelEntropy`, whose body is that of this roadmap's `labelEntropy`. With `TauCeti.labelEntropy_nonneg` these give `H(g ∘ X) ≤ H(X)`. Nothing at the pin gives the equality case: `TauCeti.labelEntropy_comp_of_injective` assumes `Function.Injective`.

A sentence at the start of the route of 1.4 (README line 209) would say so; the statement stays as it is.

## C02 — The description names the supplier addition only as "new sections at the end of a layer"

A reader of this roadmap cannot tell from the description which section was added or that `Suggested.lean` gained a declaration. It says "Supplier additions: `TauCetiRoadmap/EntropyAndSourceCoding` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)". The head adds one section and one declaration. Text that would be right: "Supplier addition: EntropyAndSourceCoding §1.4, the equality case of relabelling, at the end of its Layer 1, with the declaration `labelEntropy_comp_le_and_eq_iff` in its `Suggested.lean`; nothing else in that folder changes."

## N01 — Untouched text: README, "How to read the build" (line 43) and "Scope and ownership" (line 496)

Both list what Layer 1 proves (submodularity, Shearer's lemma, Fano's inequality) and do not name 1.4. A separate revision could add "the equality case of relabelling" to each; the rules for a supplier addition keep these lines out of this pull request.

<details><summary>What was checked</summary>

- Automatic checks: all passed on this head; the only note is the bare `import Mathlib`, a matter of form and no remark.
- Elaboration of `Suggested.lean`: 16 `sorry` warnings and nothing else. The file merged with the open revision #6731 (which imports Tau Ceti's entropy) also elaborates with `sorry` warnings only; the two heads merge cleanly and change different sections, so neither needs rebasing on the other. The head also merges cleanly with current main.
- Earlier remarks: the previous review read this same head and had no finding. Its two small corrections and its format note are repeated above, since the text is unchanged: C01 (README line 209, route of 1.4: not changed), C02 (description sentence "Supplier additions: …": not changed), N01 (untouched text).
- Not verifiable: no textbook locator for the equality case was read; section 1.4 cites no source and derives its statement from 1.1 and §5.1a.

</details>

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4 inequality `H(g ∘ X) ≤ H(X)` | fair bit, `g` constant; uniform on 3, two merged; 20,000 random laws (2–5 values, zero masses allowed, 1–4 targets) | `0 ≤ 0.693147`; `0.636514 ≤ 1.098612`; 0 violations | true | C01 |
| 1.4 "if": injective on positive values ⇒ equality | uniform on `{0,1}` in `{0,1,2}`, `g 1 = g 2`; constant `X` | `log 2 = log 2`; `0 = 0` | true | none |
| 1.4 "only if" | two values of mass `1/2` merged; random laws | `0 < log 2`; equality ⟺ injectivity on the support in all 20,000 | true | none |
| 1.4 route: `H(X) = H(g∘X) + H(X | g∘X)`, terms `p_a log(p_(g a)/p_a)` | uniform on 3, two merged | `H(X | g∘X) = (2/3) log 2 = 0.462098`; `0.636514 + 0.462098 = 1.098612` | true | none |
| 1.4 Check 1 | fair bit, constant `g` | `0 < 0.693147` | true | none |
| 1.4 Check 2 | mass `(1/2, 1/2, 0)`, `1` and `2` merged | both sides `0.693147`; `g` not injective on `A` | true, separates from injectivity on all of `A` | none |
| 1.4 Check 3 | masses `(1/3, 2/3)` after merging | `h(1/3)+h(2/3) = log 3 − (2/3) log 2 = 0.636514 < 1.098612` | true | none |
| Lean: hypotheses in scope | elaborated type | probability measure, `Fintype A`, `Fintype C`, measurable singletons on `A`, `Measurable X`, `Set.InjOn g {a | 0 < μ.real (X ⁻¹' {a})}` | same generality as the README; no binder lost | none |
| Lean: `Measurable X` needed | two non-measurable fibres of outer measure 1, merged by `g` | both entropies `0`, `g` not injective on the support | iff fails without it; it is present | none |
| One-tactic probe | `simp [labelEntropy]` | goal remains: two sums of `negMulLog` and the `InjOn` iff | not padding | none |
| Consumer's use (EntropyProfilesAndGaussianModels 3.2) | uniform law on a finite slice | every value has positive mass, so equality gives `g` injective | hypotheses cover the use | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | ProbabilisticAndMetricNumberTheory §5.1a | yes, on main | yes: the chain rule `H((X,Y)) = H(Y) + H(X|Y)` for the joint label, used with the pair `(X, g ∘ X)` | `g ∘ X` is measurable: every subset of a finite type with measurable singletons is measurable |
| 1.4 | 1.1 (this roadmap) | yes | yes: relabelling by a map injective on the values (`a ↦ (a, g a)`); each term of `H(X | Y)` nonnegative | internal |

- Record against the merge base: 44 insertions, 0 deletions; no layer, section, item or needs line removed or renumbered. 1.4 is the next free id, after 1.3 and before `### Examples`, a `###` heading like 1.3. No list line added, no record line, no gap wording, no HTML, link or hidden character in the added lines.
- Library declarations opened at the pin: 6 (`TauCeti/InformationTheory/LabelEntropy.lean`: `labelEntropy`, `labelEntropy_nonneg`, `labelEntropy_comp_of_injective`, `labelEntropy_le_labelEntropy_pair`; `PartitionEntropy.lean`: `countablePartitionEntropy_comp_le`; `PartitionEntropy/Finite.lean`: `countablePartitionEntropy_eq_ofReal_labelEntropy`). None states the equality case; Mathlib has no such statement by search.
- Cross-roadmap citations resolved: 1 (ProbabilisticAndMetricNumberTheory §5.1a on main). The consumer's citations of §1.4 resolve to this section and restate it correctly.
- Source locators: the seeded sample falls in changed text only at 1.4, which has no locator; 1.1–1.3 and 2.1–3.3 are untouched and were not re-verified.
- Elaboration: 16 `sorry` warnings only; merged probe with #6731 elaborates.
- Dependency check: `depcheck: 43 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the pull request's two roadmap folders.
- Overlap check: read ChannelCoding, InformationTheoreticCryptography, ComparisonSortingAndSelection (on main; the first two cite this roadmap's 1.1 and 1.3 and state no relabelling inequality), and searched all open heads and main for the equality case and for `labelEntropy_comp`: nothing shared. #6731 changes this roadmap and merges cleanly; no id is added twice.
- Downstream use: not repeated (a review of a change); the consumer's use of 1.4 is the last row of the first table.

Source independence: changed passages only; 4 passages (statement, route and Checks of 1.4, and its docstring) compared with the 3 cached sources (Galvin, Gallager, MacKay: none states the equality case) and with the docstrings of the pinned Tau Ceti files above; none shared. Largest share Gallager, 10 of 19 locators. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: Shannon's source coding theorem and the asymptotic equipartition property (1948) are the headlines of Layers 2–3. Shearer's lemma (Chung, Frankl, Graham, Shearer 1986) drives the entropy counting method surveyed by Galvin (2014), and Fano's inequality (1961) gives the converse of channel coding. This rests on the README's references and Galvin's text.

Scope: mainstream mathematics — information theory: MacKay (Cambridge University Press 2003, per the text's copyright line) carries 3.2; Shearer's lemma is from J. Combin. Theory Ser. A (1986), per Galvin's bibliography; Polyanskiy–Wu and Gallager venues unverified. The added §1.4 is a standard entropy property needed by EntropyProfilesAndGaussianModels 3.2.

## Not verifiable

- A textbook locator for the equality case of 1.4: none of the three cached sources states it; 1.4 cites no source, so nothing depends on it.

Automatic checks set aside as false positives: a hand run of the checks reports the three files of the pull request's other roadmap folder, EntropyProfilesAndGaussianModels, as changes outside the folder; that folder is the pull request's own new roadmap.

## Source issues

- none

## For the human reviewers

- none

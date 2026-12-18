# Review of EntropyAndSourceCoding (pull request #7099 at a69fee5)
**Verdict:** accepted

**Summary.** An incremental re-review of the 5 lines changed since `578e744`, and of the pull request's title and description. The new opening sentence of the route of 1.4 is true: the two pinned Tau Ceti theorems it names do give `H(g ∘ X) ≤ H(X)` under the hypotheses of 1.4, as a compiled proof confirms, and the equality case is at the pin nowhere. The description now names the supplier addition exactly. Accepted with one small correction (the needs line of 1.4 does not list the two Tau Ceti theorems its route now uses) and one format note on untouched text, neither blocking; nothing is left for a human to decide.

## C01 — The route of 1.4 now uses two Tau Ceti theorems that its needs line does not list, while the supplier contracts say that nothing is consumed from Tau Ceti

A reader who plans 1.4 from its needs line (README lines 229–231) sees 1.1 and the chain rule only, and "From Tau Ceti" (line 613) says "Nothing is consumed", so the shortcut the route announces in lines 209–212 is not visible where dependencies are read. The route cites `TauCeti.labelEntropy_le_labelEntropy_pair` and `TauCeti.labelEntropy_comp_of_injective` (both in `TauCeti/InformationTheory/LabelEntropy.lean`) for the inequality.

The smallest change is inside 1.4: add to its needs line "Tau Ceti `TauCeti.labelEntropy_le_labelEntropy_pair`, `TauCeti.labelEntropy_comp_of_injective` (the inequality, for `TauCeti.labelEntropy`)". The old line under "From Tau Ceti" can then stay as it is; the other open revision of this roadmap rewrites that subsection, so a change there would have to be rebased.

## N01 — Untouched text: README, "How to read the build" (line 43) and "Scope and ownership" (line 499)

Both list what Layer 1 proves (submodularity, Shearer's lemma, Fano's inequality) and do not name 1.4. A separate revision could add "the equality case of relabelling" to each; the rules for a supplier addition keep these lines out of this pull request.

## Previous findings

The previous review, of `578e744`, had no finding (no R item). Its other remarks:

- C01 — repaired: "the pinned Tau Ceti proves the inequality for `TauCeti.labelEntropy` … so only the equality case is new work" (route of 1.4, lines 209–212), by a more direct pair of theorems than the previous report named; checked below. The repair leaves the needs line behind (C01 above).
- C02 — repaired: the description reads "Supplier addition: EntropyAndSourceCoding §1.4, the equality case of relabelling, at the end of its Layer 1, with the declaration `labelEntropy_comp_le_and_eq_iff` in its `Suggested.lean`; nothing else in that folder changes."
- N01 — not changed (untouched text; written again above, not blocking).

<details><summary>What was checked</summary>

- Automatic checks: all passed on this head; the only note is the bare `import Mathlib`, a matter of form and no remark.
- Elaboration of `Suggested.lean`: 16 `sorry` warnings and nothing else.
- The title and description against this head: the folder's change against the base is 47 insertions and no deletion, one heading (1.4) and one declaration (`labelEntropy_comp_le_and_eq_iff`) added, no layer removed or retitled; the description states exactly this. Outside the pull request's two roadmap folders the diff is empty, and the two paths of this folder are the supplier addition the description names. The title names the pull request's new roadmap, of which this folder's change is the supplier addition. No sentence is contradicted by the head.
- The head merges cleanly with main and with the other open revision of this roadmap; the two change different lines.
- Not verifiable: no textbook locator for the equality case was read; 1.4 cites no source and derives its statement from 1.1 and the chain rule.

</details>

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Route of 1.4, new sentence: `H(g ∘ X) ≤ H(X, g ∘ X)` from `TauCeti.labelEntropy_le_labelEntropy_pair` | uniform on 3, `g` merging two; hypotheses at the pin | `0.636514 ≤ 1.098612`; the theorem needs a finite measure and measurable fibres of `X`, both given by 1.4 | true | none |
| Route of 1.4, new sentence: `H(X, g ∘ X) = H(X)` from `TauCeti.labelEntropy_comp_of_injective` | same law; pair law has three atoms of mass `1/3` | `log 3 = log 3 = 1.098612`; `a ↦ (a, g a)` is injective on all of `A`, as the theorem requires | true | none |
| The two together prove the inequality of 1.4 for `TauCeti.labelEntropy` | a scratch proof: the first theorem with `X`, `g ∘ X`, then `le_of_le_of_eq` with the second at `e = fun a ↦ (a, g a)` | elaborates with no error and no `sorry`, under exactly the binders of `labelEntropy_comp_le_and_eq_iff` | true | C01 (needs line) |
| "whose body is that of `labelEntropy`" | both definitions read | each is `∑ a, Real.negMulLog (μ.real (X ⁻¹' {a}))` | true | none |
| "only the equality case is new work" | search of the pinned file for an `InjOn` or equality-case statement | none: `labelEntropy_comp_of_injective` assumes `Function.Injective` | true | none |

The rows for the untouched statements stand as in the previous review, of `578e744`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | ProbabilisticAndMetricNumberTheory §5.1a | yes, on main | yes: the chain rule for the joint label, used with the pair `(X, g ∘ X)` | unchanged since the previous review |
| 1.4 | 1.1 (this roadmap) | yes | yes: relabelling by an injective map, nonnegativity of conditional entropy | internal |

- Library declarations opened at the pin: 3 (`TauCeti/InformationTheory/LabelEntropy.lean`: `labelEntropy`, `labelEntropy_comp_of_injective`, `labelEntropy_le_labelEntropy_pair`).
- Cross-roadmap citations resolved: 1 (ProbabilisticAndMetricNumberTheory §5.1a on main); the consumer's citations of §1.4 (EntropyProfilesAndGaussianModels 3.2 and its supplier contracts) restate it correctly.
- Source locators: the seeded sample falls in changed text only at 1.4, which has no locator; 1.1–1.3 and 2.1–3.3 are untouched and were not re-verified.
- Elaboration: 16 `sorry` warnings only; the diff changes no Lean line.
- Dependency check: `depcheck: 43 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record against the merge base: 47 insertions, 0 deletions; no layer, section, item or needs line removed or renumbered. The added sentence is no record line, no gap wording and no HTML.
- Overlap check: read ChannelCoding, InformationTheoreticCryptography, ComparisonSortingAndSelection; nothing shared (as in the previous review; the diff adds no object). The other open revision of this roadmap merges cleanly with this head and adds no id twice.

Source independence: changed passages only; 1 passage (the new route sentence of 1.4) compared with the 3 cached sources (Galvin, Gallager, MacKay) and with the docstrings of the pinned Tau Ceti file above; none shared. Largest share Gallager, 10 of 19 locators. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: Shannon's source coding theorem and the asymptotic equipartition property (1948) are the headlines of Layers 2–3. Shearer's lemma (Chung, Frankl, Graham, Shearer 1986) drives the entropy counting method surveyed by Galvin (2014), and Fano's inequality (1961) gives the converse of channel coding. This rests on the README's references and Galvin's text.

Scope: mainstream mathematics — information theory: MacKay (Cambridge University Press 2003, per the text's copyright line) carries 3.2; Shearer's lemma is from J. Combin. Theory Ser. A (1986), per Galvin's bibliography; Polyanskiy–Wu and Gallager venues unverified. The added §1.4 is a standard entropy property needed by EntropyProfilesAndGaussianModels 3.2.

## Not verifiable

- A textbook locator for the equality case of 1.4: none of the three cached sources states it; 1.4 cites no source, so nothing depends on it.

## Source issues

- none

## For the human reviewers

- none

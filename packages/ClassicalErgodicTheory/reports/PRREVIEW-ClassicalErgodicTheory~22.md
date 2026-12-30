# Review of ClassicalErgodicTheory (pull request #10412 at c157a51)
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `788d2e9`: the first Check of §3.5 now says that translation on all of `ℝ` is *a* realization of the modified family, which agrees with the uniqueness statement of item 2. The Check was recomputed and holds, and the fingerprint record follows the new text with the right kind. Accepted with no finding and no small correction; three format notes carried from the previous review, two of them on untouched text, none blocking; nothing is left for a human to decide.

## N01 — The uniqueness statement of §3.5 item 2 carries no locator

Carried from the previous review (its N02). The existence statement is attributed to Mackey; the uniqueness statement (README line 1341) names no source. It is true (the derivation is in the table of the previous review), so nothing depends on this; a locator in Mackey's paper or in Ramsay's or Zimmer's treatment of point realizations, if the author has one to hand, would let an implementer compare forms.

## N02 — Untouched text: README §0.11 (line 597), "compact extension of `ℝ` or of `ℤ`" has a second meaning

Carried: the scope section hands "compact extensions" to ExtensionsAndCocyclesOfMeasurePreservingSystems (line 2813), while §0.11 uses the words for a Lie group with a compact normal subgroup. A clause separating the two would do. For a separate pull request.

## N03 — Untouched text: README `## Scope and ownership` (line 2816) does not name the sections HostKraSeminormsAndCubeMeasures uses

Carried: that roadmap uses §§0.1, 0.8, 2.4 and 2.5. For a separate pull request.

## Previous findings

- The previous review (of `788d2e9`) had no finding and no small correction.
- N01 of that review ("its realization" in the first Check of §3.5) — repaired: "translation on all of `ℝ`, which differs from `T` on a null set, is a realization." No new problem introduced.
- N02 of that review (no locator for uniqueness) — not repaired; N01 above.
- N03 and N04 of that review — not repaired; untouched, unaffected text; N02 and N03 above.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| Changed, first Check of §3.5: `T t x = x + t` for `x ≠ 0`, `T t 0 = 0` satisfies the hypotheses of item 2 | `T 0`; group law at `x = 0`, `x = -t`, other `x`; measure | `T 0 = id` everywhere. `x ∉ {0, -t}`: both sides `x + s + t`. `x = 0`: `0 = 0`. `x = -t ≠ 0`: `T (s+t)(-t) = s`, `T s (T t (-t)) = T s 0 = 0`. Exceptional set `{-t}`, null; each `T t` is translation off `{0}` | true |
| Changed, same Check: translation on `ℝ` is a realization | `X₀ = ℝ`, `Φ t x = x + t` | `Φ t x ≠ T t x` only at `x = 0` (`t` vs `0`), a null set for each `t`; `Φ` is a flow on all of `ℝ` preserving Lebesgue measure | true |
| Changed Check against item 2's uniqueness | The swap of `0` and `1` conjugating translation | `σ ∘ (· + t) ∘ σ` differs from `x + t` only at `x ∈ {0, 1, -t, 1 - t}`, so it is a second realization of the same `T`; "a realization" is the correct article | consistent |
| Cited by the changed text: `exists_conullFlow_realization` (Lean) | The Check's instance | `X₀ = univ`, `Φ` = translation: measurable, conull, invariant, `Φ 0 = id`, group law, `Φ t =ᵐ T t` | holds on the instance; statement unchanged |

The rows of the previous review for untouched statements stand as in the previous review, of `788d2e9`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.5 | MathematicalBilliards §§8.2–8.3 | yes, on `main`: `### 8.2 The flow`, `### 8.3 Liouville measure and reversibility` | yes, as in the previous review | used by item 1 only; needs line unchanged by this pull request |

- **Change.** 2 lines added, 2 removed since `788d2e9`, all in the first Check of §3.5; no heading, layer, item, needs line or Lean declaration changes. Against `main` the pull request changes 22 lines, all in §3.5; outside the folder only its own fingerprint record.
- **Fingerprints.** The record's entry for §3.5 has the new fingerprint (`7eedb41d53d8`); the entry for §3.5 item 2 is unchanged, as the Check lies outside the item. Both `strengthened`, which is right for the pull request as a whole (item 2's uniqueness asks for more than at the base); 0 unclassified.
- **Source locators checked: 0.** The change adds no locator and none of the sampled sections (0.2, 0.9, 1.1, 1.3, 2.5b, 3.1, 3.6, 4.0, 4.1, 4.8, 5.1, 8.1, 8.2, 8.7, 8.9) lies in changed or affected text.
- **Elaboration.** `lake env lean` on `TauCetiRoadmap/ClassicalErgodicTheory/Suggested.lean`: 39 `sorry` warnings, no other message.
- **Automatic checks.** All passed; the one note, the bare `import Mathlib`, is never a finding. Dependency check: `depcheck: 163 roadmaps, 1133 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 48c660cd03f8 (CYCLE, UNRESOLVED and HELD block)`. No supplier gap.
- **Pull request text.** Title and description read against this head: the two corrections in §3.5 item 2 and the two instances are as the README has them; the rewording of the Check follows from the second correction and changes nothing a reader must be told. `metadata.toml` has `core = true`.
- Overlap check: read HyperbolicDynamicsAndThermodynamicFormalism, MathematicalBilliards, ExtensionsAndCocyclesOfMeasurePreservingSystems; nothing shared with the change. One other open pull request touches this folder and merges cleanly with this one; no id is dropped or added twice.
- Filed text: none found.
- Source independence: changed passages only. 1 passage (the reworded Check) compared with 0 sources: it is the roadmap's own example and cites none; largest share Sarig2023. No layer added, removed or reordered, so the contents were not compared.
- Research link: §3.5 item 2 is Mackey's point realization theorem (Mackey 1962, as the README cites it), which lets billiard and hard-sphere flows defined almost everywhere be treated as flows; Layers 7–8 carry the variational principle and Bowen's uniqueness of equilibrium states (Bowen 1972; Walters 1982). Rests on the README.
- Scope: mainstream mathematics — the change is a correction and adds no section, target or source. Headline targets rest on Bowen, Trans. Amer. Math. Soc. 164 (1972), and Misiurewicz, Astérisque 40 (1976), verified on their first pages in the previous review, and Walters, Springer GTM 79 (1982), not opened.

## Filed text

Filed text: none found.

## Not verifiable

- Mackey, Illinois J. Math. 6 (1962): not among the texts available to this review, so the attribution of item 2 was not read at the source; the statements were verified by computation and proof.
- The description's sentence that the route and uniqueness statement are those Tau Ceti proves: the pinned Tau Ceti has no such declaration, and the linked library pull request was not read.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none

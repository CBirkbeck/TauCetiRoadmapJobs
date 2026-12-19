# Review of ClassicalErgodicTheory (pull request #7210 at f3055c9)
**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `5e144d1`, all in one sentence of `## Scope and ownership`, together with the pull request's title and description. Accepted with no finding: the change repairs both small corrections of the previous review (the list of sections now includes §0.2, and the factor σ-algebras, inverse limits and cocycles handed to ExtensionsAndCocyclesOfMeasurePreservingSystems are now those of actions of countable groups). The title and description agree with this head. Two format notes carried from the previous review remain, neither blocking; nothing is left for a human to decide.

## N01 — "Compact extensions" has a second meaning in §0.11

§0.11 (README line 597) calls a Lie group `B` with compact normal `K` and `B ⧸ K ≅ ℝ` or `ℤ` a "compact extension of `ℝ` or of `ℤ`". The scope sentence already separates the two meanings of "Kronecker factor" and could separate this homonym in the same clause.

## N02 — The scope sentence names the sections ExtensionsAndCocyclesOfMeasurePreservingSystems uses but not those HostKraSeminormsAndCubeMeasures uses

HostKraSeminormsAndCubeMeasures uses §§0.1, 0.8, 2.4 and 2.5 (its `### From TauCetiRoadmap.ClassicalErgodicTheory`). Naming them here, or listing both new roadmaps in `## Downstream consumers`, would tell a reader of §2.5 who depends on it.

## Previous findings

- The previous review had no finding (no R-numbered remark).
- C01 — repaired: "which is built on §§0.1, 0.2, 0.8, 1.5, 2.3 and 2.4 here" (README lines 2806–2807); the union of the new roadmap's needs lines and its contract list is exactly these six sections.
- C02 — repaired: "Factor σ-algebras of actions of countable groups and inverse limits of sequences of such actions, measurable cocycles of such actions and skew products" (lines 2801–2803); §§0.7 and 4.8 are no longer covered.
- N01 — not repaired: §0.11's "compact extension of `ℝ` or of `ℤ`" is still not separated from the compact extensions handed away; restated above.
- N02 — not repaired: the sections HostKraSeminormsAndCubeMeasures uses are still not named; restated above.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| Changed: the new roadmap is built on §§0.1, 0.2, 0.8, 1.5, 2.3, 2.4 | Its 14 needs lines citing this roadmap and its contract list, at this head | Needs lines: `{0.1, 0.2, 0.8, 1.5, 2.3, 2.4}`; contracts: the same six; sentence: the same six | true |
| Changed: factor σ-algebras and inverse limits "of actions of countable groups" belong to the new roadmap | Doubling map (2-to-1, no `ℤ`-action); a `T`-preserved sub-σ-algebra of an endomorphism (§4.8) | Doubling map is not a countable group action, so §0.7's natural extension and §4.8's realization fall outside the clause and stay here | true |
| Changed: "measurable cocycles of such actions and skew products" belong to the new roadmap | Birkhoff-sum cocycle `S_n r` of §3 (line 1227); the cocycle identities of line 2641; search of this README for skew products | The two cocycles here are sums along one map, not objects handed away; "skew product" occurs only in the scope sentence | true, nothing kept here is handed away |
| Unchanged clause, re-read with the change: §0.11's Kronecker factors are a different notion | New roadmap's Conventions (its line 95) and scope list (its lines 999–1000) | New roadmap: a σ-algebra; §0.11: transitive toral factor maps of smooth `ℝ^k × ℤ^ℓ`-actions; both READMEs say so | consistent |

The rows of the previous review for untouched statements stand as in that review, of `5e144d1`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership (changed sentence) | ExtensionsAndCocyclesOfMeasurePreservingSystems (factor σ-algebras of countable group actions … Furstenberg–Zimmer) | yes, at this head, Layers 0–4 and its scope list | yes | ownership; no supplier edge from here |
| Scope and ownership (changed sentence) | ExtensionsAndCocyclesOfMeasurePreservingSystems, "built on §§0.1, 0.2, 0.8, 1.5, 2.3 and 2.4 here" | yes, its `### From TauCetiRoadmap.ClassicalErgodicTheory` | yes, the same six sections | repairs C01 |
| Scope and ownership (unchanged sentence after it) | HostKraSeminormsAndCubeMeasures (cube measures, seminorms, factors) | yes, at this head | yes | ownership |

- **Change.** 7 lines replaced by 7 in `## Scope and ownership`; no heading, layer, item, Check, needs line or Lean declaration changes. Against the merge base the folder differs by 9 lines; all 9 layers are present with their titles. Nothing changes outside the pull request's own six folders.
- **Source locators checked: 0.** The change cites no source and touches no sampled section.
- **Cross-roadmap citations resolved: 3** (table above); the 14 needs lines of the new roadmap that cite this one were read. The change cites no library declaration.
- **Elaboration.** `lake env lean` on `TauCetiRoadmap/ClassicalErgodicTheory/Suggested.lean`: 39 `sorry` warnings, no other message.
- **Automatic checks.** All passed; the one note, the bare `import Mathlib`, is never a finding. Dependency check: `depcheck: 51 roadmaps, 179 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- **Pull request text.** Title and description read against this head: three roadmaps added, three revised in their boundary sentences; the paragraph on this roadmap (scope section names the two new roadmaps as owners of cocycles, compact extensions, the measure-theoretic Kronecker factor and the Host–Kra factors; §0.11's Kronecker factors separated; no section numbers change) agrees with the 9-line change against the base. No heading, declaration or supplier is removed, so nothing is left unstated.
- Overlap check: read HyperbolicDynamicsAndThermodynamicFormalism, MathematicalBilliards and ProbabilisticAndMetricNumberTheory as in the previous review; nothing shared with the change. No other open pull request changes this folder; no id is dropped or added twice.
- Source independence: changed passages only. 1 passage (the changed sentence) compared with 0 sources: it is a list of notions and owners and cites none; largest share Sarig2023. No layer added, removed or reordered, so the contents were not compared.
- Research link: Layers 7–8 carry the variational principle and Bowen's uniqueness of equilibrium states (Bowen 1972; Walters 1982), used by HyperbolicDynamicsAndThermodynamicFormalism. The changed sentence ties §§0.1, 0.2, 0.8, 1.5, 2.3–2.4 to the Furstenberg–Zimmer and Host–Kra structure theory the two new roadmaps plan. Rests on the README and the two new READMEs.
- Scope: mainstream mathematics — the change adds no section, target or source. The headline targets rest on Bowen, Trans. Amer. Math. Soc. 164 (1972), and Misiurewicz, Astérisque 40 (1976), both checked on their cached first pages, and Walters, Springer GTM 79 (1982), not opened.

## Not verifiable

- none

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none

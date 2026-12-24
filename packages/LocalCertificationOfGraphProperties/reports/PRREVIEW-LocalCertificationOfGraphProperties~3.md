# Review of LocalCertificationOfGraphProperties (pull request #8407 at af8a831)
**Verdict:** accepted

**Summary.** Accepted, with no findings: the ten changed lines repair the earlier small correction on 4.8 correctly (the block statements now hold for every k, and k ≥ 1 is kept only where the rows of 4.5 are the sum scheme), the case k = 0 was recomputed and the file elaborates, and the description's sentence on the roadmaps that are not on main is now right. One format note on the description is carried over; it does not block. Three questions remain for the human reviewers: the licence of the Lean definitions modelled on the OpenAI library, the core key, and that no roadmap yet consumes the k-port forms.

## N01 — A sentence of the description ends in a colon that introduces nothing

"It was written for arithmetic end goals, which are stated given named inputs:" is still followed by the paragraph on the folder. End it with a full stop, or name the end goals there as the summary block does.

## Previous findings

- C01 — repaired: 4.8 opens "Let G be a port map with k ports on a finite V"; after (c), "For k ≥ 1, with S the rows of 4.5 (a sum scheme for (⊤, A) by 4.6), the statements hold"; the `Blocks` section of `Suggested.lean` has no `[NeZero k]`.
- C02 — repaired: the description now reads "The others are not prerequisites: … ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic own the four-port maps and the classes of the diagonal argument; and BooleanCircuitsAndBitArithmetic is named for comparison only."
- N01 — not repaired: "It was written for arithmetic end goals, which are stated given named inputs:" still ends in a colon before the paragraph on the folder (N01 above).

## Verified sound

| target | instances tried | values: README / computed | locator at the text | result |
| --- | --- | --- | --- | --- |
| 4.8(a) `existsUnique_blockSum` at k = 0 | one vertex, p = n; Λ = A, T = "root bit 1 and label = w", t = id; V empty | (U), (S) hold for T; one labelling a(v) = w(v), total w(v) = block sum / same; empty V: the empty labelling only | written in the roadmap; OAI26lib SeparatorBlock.lean has k = 4 | holds without k ≥ 1 |
| 4.8(a) `blockSum_total` at k = 0 | two vertices in one block, n injective | both root bits would be 1, so n(u) = n(v) = p: impossible; no passing labelling, statement vacuous / same | as above | holds |
| 4.8 `BlockSystem.headers_of_test`, `BlockSystem.existsUnique_test` at k = 0 | singleton blocks, parity-of-block-size check, one absent name | headers Hd(i) = 1 on present names, Hd₀(i) = 0 on the absent one, z_i = 0 there; one labelling (Hd(p(v)), w) / same | as above | holds |
| 4.8, rows of 4.5 as S | k = 0 on one vertex; k = 1, M = 1, B = 1 | [k] = ∅, so no row exists and no labelling passes: k ≥ 1 needed for this instance; k = 1: row ((0,0),w,w), 1·1·2² = 4 labels per statistic / same | 4.5 Check on k = 0 (README line 384) agrees | holds; k ≥ 1 rightly kept |
| Supplier contracts, `NeZero` entry | every `NeZero` in `Suggested.lean` | `ParentTest`, the `ParentLabels` section (4.3); `RowCheck`, `SumCheck`, `NameCheck`, the `SumAndNames` section (4.5); none in `SumScheme`, `maskEnv`, `BlockSystem`, `Blocks` / "4.3 and 4.5" | `Suggested.lean` | holds |

The rows for the untouched statements stand as in the previous review, of `9cd1e7d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.8 (changed) | no other roadmap; *Needs:* 1.2, 4.2, 4.5, 4.6, 4.7 | this README | yes: 4.6 defines sum schemes for every k ∈ ℕ, 4.7 masked environments for k ports, 1.2 fixes k ∈ ℕ | no cross-roadmap citation in a changed passage |

Overlap check: the change adds no object, and the three closest-roadmap lists name the same roadmaps as at `9cd1e7d` (NoPatchRuleByDiagonalizationPartIII, NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartVIII, EdgeSeparatorsOfMinorSparseGraphs; GraphSearchStructure, SpanningTreesAndShortestPaths, ExpanderConstructions), whose scopes the previous review read; shared objects and owners as recorded there: the triangular lemma and the four-port, ℕ-valued forms, owner NoPatchRuleByDiagonalizationPartIII (its block systems are stated at k = 4, so dropping k ≥ 1 here shares nothing new); four-port maps, ArithmeticTensorPricesPartII §8.1; rotation maps, ExpanderConstructions §1.1; depth-first forests, GraphSearchStructure; Bellman equations, SpanningTreesAndShortestPaths §3.4.

- Filed text: one section compared (§13 of board issue 40836, the only one the change touches); departures: none. The filed form, rows of §12 on a map with k ≥ 1 ports, is the sentence "For k ≥ 1, with S the rows of 4.5 …"; the form for any sum scheme and any k is the general statement it follows from.
- Changed lines read: 4 of README.md (the headline bullet, the opening and the Prove sentence of 4.8, the `NeZero` entry under From Mathlib) and 1 of `Suggested.lean`; every other occurrence of "k ≥ 1" in the README (4.3, 4.5, 4.6, 2.2(d), 2.6(c)) is about parent labels or rows and stays right.
- Library declarations: none touched by the change; `SumScheme`, `maskEnv`, `BlockSystem.Test` and `PortMap.IsConnectedPartition` read again, all defined for every k.
- Elaboration: `Suggested.lean` gives 17 `sorry` warnings and nothing else; the elaborated types of the four theorems of the `Blocks` section carry no `NeZero` binder and keep `Fintype V`, `DecidableEq I`, `AddCommMonoid A`; `blockSum_total` instantiates at `PortMap 0 V`.
- Automatic checks: all passed at this head; rerun: the dependency check ("depcheck: 102 roadmaps, 456 edges, 0 problem(s)"), the section check ("sections: 0 finding(s)"); nothing changed outside the folder; no unit changes fingerprint.
- The pull request's text against this head: title and each sentence of the prose read; the folder's contents, the supplier listed under the contracts (NoPatchRuleByDiagonalizationPartIII §1.1, on no *Needs:* line), the roadmaps named that are not on main, the six roadmaps cited on main and the validation sentence agree with the head; only N01 remains.
- `metadata.toml`: topic math.CO, no core key (see the human reviewers' section).

Source independence: changed passages only: 4 passages compared with 1 source (OAI26lib SeparatorBlock.lean, the only source 4.8 cites, which fixes four ports and has no counterpart of the changed wording), none shared; largest share GoosSuomela2016, 30 of 56 locators, as at `9cd1e7d`; the arrangement was not compared again, no layer being added, removed or reordered.

Research link: Layers 1–3 state the locally checkable proofs of Göös and Suomela (2016) and Feuilloley's survey (2021): spanning-tree certificates, universal schemes, Ω(log n) and Ω(n²) lower bounds. Layer 4 generalises the uniquely accepted four-port labellings of the OpenAI formal library (2026) used by the NoPatchRuleByDiagonalization roadmaps; rests on the README and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for the headlines of 4.3, 4.5 and 4.8, which OAI26lib (openai/math, Tensor/Diagonal) carries at four ports and values in ℕ; the k-port, monoid forms generalise them. Headlines 2.1, 3.5, 3.6 pass alone: Theory of Computing 12 (2016) art. 19, DMTCS 23:3 (2021) #9, read on first pages. Field: graph theory/TCS; no author matches.

## Not verifiable

- The count of the computed Check of 4.8 (1,982 random cases, k ≤ 4) was not rerun; the hand cases at k = 0 and k = 1 above were computed.
- The description's sentence on the earlier review and red-team rounds describes the board's history and was not checked.

## Source issues

- none

## For the human reviewers

- Licence: in `Suggested.lean`, `ParentTest`, `Row`, `read`, `NameCheck`, `SumScheme`, `maskEnv` and `BlockSystem.Test` follow clause by clause `Parent.Test`, `Row`, `read`, `NameCheck`, `SumScheme`, `Block.mask`, `Block.Test` of openai/math (Apache 2.0, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal), generalised to k ports and monoids.
- Core key: `metadata.toml` has topic math.CO and no `core = true`. The sources are distributed-computing theory (Theory of Computing, DMTCS); the README calls the roadmap general graph theory, and Layers 2.3–2.5, 3.4 and 4 are combinatorics of graphs.
- Use: no roadmap on main or in an open pull request cites this one on a *Needs:* line; NoPatchRuleByDiagonalizationPartIII states the four-port, ℕ-valued cases itself and names this roadmap as the planned owner of the general forms.

# Review of EdgeSeparatorsOfMinorSparseGraphs (pull request #7764 at 35a6ed3)
**Verdict:** accepted

**Summary.** Accepted: no finding. The one changed sentence of the README (the close of the consumer list) is now correct, and the supplier list asked for in the description is there. Reading the description against this head leaves three small corrections, all in the description, and the earlier format note on the random-case Checks stands; none blocks. The planar overlap with SurfaceTopology is still for a maintainer to settle.

## C01 — The description says nothing changes outside the roadmap folder, but the pull request adds to two files of PlanarMaps

The Validation paragraph closes by saying that the diff outside the roadmap folder “has 0 path(s)”. A reader relies on that sentence to know that no other roadmap is touched, and here one is. Against main the pull request changes two paths outside `TauCetiRoadmap/EdgeSeparatorsOfMinorSparseGraphs/`: `TauCetiRoadmap/PlanarMaps/README.md` (110 added lines, all of them §1.8) and `TauCetiRoadmap/PlanarMaps/Suggested.lean` (78 added lines: five definitions and three theorems of §1.8). The “Supplier additions” paragraph names the section but not its Lean statements, so a reader cannot tell from the text that a second `Suggested.lean` changes.

The text that would be right: in the Validation paragraph, “outside the roadmap folder the diff changes only `TauCetiRoadmap/PlanarMaps/README.md` and `TauCetiRoadmap/PlanarMaps/Suggested.lean`, where it adds §1.8 and its Lean statements”; and in the “Supplier additions” paragraph, “a new section, §1.8, at the end of Layer 1, with its Lean statements in that folder's `Suggested.lean`, cited from this roadmap; nothing else in that folder changes”.

## C02 — The description's chain still reads as if Part IX used this roadmap directly

The prose paragraph under the summary block says the goals “are reached through NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalizationPartIII and NoPatchRuleByDiagonalizationPartIX, which use this roadmap's sparse minors and partition inequalities”. The README at this head (Downstream consumers, line 1101) now says “Parts II and III take this roadmap as a supplier; Part IX reaches it through Part III”, and the summary block above the paragraph already says “by way of Part III”. The sentence that agrees with both: “Those goals are reached through NoPatchRuleByDiagonalizationPartII and NoPatchRuleByDiagonalizationPartIII, which use this roadmap's sparse minors and partition inequalities, and through NoPatchRuleByDiagonalizationPartIX by way of Part III.”

## C03 — Two open pull requests each add a section 1.8 to PlanarMaps

This pull request adds PlanarMaps §1.8 “Deleting and contracting an edge”; the open pull request of NoPatchRuleByDiagonalizationPartII adds a different PlanarMaps §1.8, “Maps with stubs and discs with a boundary” (its `TauCetiRoadmap/PlanarMaps/README.md`, line 502). The second to merge renumbers its addition and its citations. Here those are the citations of PlanarMaps §1.8 in 3.1 and 3.3, in the supplier contracts, and in the description.

## N01 — The random-case Checks cannot be reproduced from the text

The “Random cases” bullets of 8.2 and 8.3 (README lines 901 and 927) report counts over random samples that the text does not specify. One explicit worked instance beside them would make the Check reproducible. Carried from the previous review; the text is unchanged.

## Previous findings

The previous report (of `473b646`) had no finding; its two small corrections and its format note are accounted for here.

- C01 — repaired: “Parts II and III take this roadmap as a supplier; Part IX reaches it through Part III.” (README line 1101). The same blur remains in the description: C02 above.
- C02 — repaired: the description now reads “Suppliers on main: LaplacianSpectraAndSpanningTrees §11.3; GraphConnectivityAndFlows Conventions 2 and §§1.1–1.2; PlanarMaps §§1.1–1.2, with §1.8 added here; ExpanderGraphs §1.1; LovaszThetaFunction §3.1” and “a new section, §1.8, at the end of Layer 1”.
- N01 — not repaired: lines 901 and 927 unchanged; written again as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Downstream consumers, closing sentence (changed) | the three consumer bullets above it | direct consumers named: 2 (Parts II, III); indirect: 1 (Part IX, “through Part III”); sentence: 2 direct + 1 indirect | agrees | none |
| 8.3 collection constants, cited by the Part III bullet (C = 1024, c = 100) | the two coefficient comparisons | 824/2²⁰ = 0.00078583 ≥ 1/4096 = 0.00024414; 100/2²⁰ = 0.00009537 ≤ 1/8192 = 0.00012207 | agrees | none |
| 9.1 iteration, cited by the Part III bullet | λ = 1 − 824/2²⁰ | λ^4096 = 0.039954 < 1/16 = 0.0625; 1024 > 200 = 2c | agrees | none |
| Description: the diff outside the folder “has 0 path(s)” | diff against main outside the folder | 2 paths (PlanarMaps README +110, Suggested.lean +78) against the stated 0; outside both folders: 0 | disagrees | C01 |
| Description, chain sentence | README line 1101 and the summary block | README: 2 direct, 1 indirect; sentence: 3 that “use” the roadmap | blurs | C02 |

The rows for the untouched statements stand as in the previous review, of `473b646`.

- Changed passages: 1 sentence (README line 1101); it adds no section, target, source or citation, and no `*Needs:*` line or Lean statement changes. No fingerprint of the folder changes.
- Citations of the changed passage: Parts II, III and IX are named as consumers only; the open head of NoPatchRuleByDiagonalizationPartII cites this roadmap's §§1.1, 3.1 and 3.4 as the consumer bullet says. No supplier citation changed.
- Elaboration of `Suggested.lean` at this head: 11 `sorry` warnings, nothing else. Dependency check and section check rerun (output below). Every automatic check of the worker passed; none is set aside.
- Outside the two folders of the pull request the diff against main is empty. The PlanarMaps change is one hunk in the README (§1.8, lines 502–611) and appended declarations in its `Suggested.lean`; `metadata.toml` has `topic = "math.CO"` and `core = true`.
- Description: summary block and prose read against the README's Summary and supplier contracts; the block's end goal and chain agree with the README's first two sentences; five suppliers in the description, five `### From TauCetiRoadmap.*` subsections in the README.
- Filed text: one changed sentence compared with the filed “Why it matters for the library” (board issue 40679); departures: none.

Dependency check:

```text
depcheck: 84 roadmaps, 336 edges, 0 problem(s)
```

Section check:

```text
sections: 0 finding(s) against fede61a495ef (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No changed section cites another roadmap, so the table of supplier citations has no row this round; the rows of the previous review stand.

Overlap check: read NoPatchRuleByDiagonalizationPartII, GraphConnectivityAndFlows, PerfectAndChordalGraphs; nothing shared beyond the two additions numbered PlanarMaps §1.8 (C03), which are different statements. The ownership reading of the previous review (minor models with LaplacianSpectraAndSpanningTrees §11.3, components with GraphConnectivityAndFlows §1.1, SurfaceTopology Layer 10 for the humans) is unchanged by this diff.

Source independence: changed passages only; 1 passage compared with 4 sources (AST, JLS, AKS, OAI26lib), none shared: the sentence is bookkeeping about consumers and has no counterpart in a source. Largest share JLS, 11 of 27 source mentions, as in the previous review; no layer was added, removed or reordered, so the contents were not compared again.

Research link: AST (1990) supplies excluded-minor separators and its Proposition 4.1 gives recursive division; JLS (2023) proves bounded-degree edge separators and line-graph treewidth bounds; AKS (2023) gives the Kostochka–Thomason density scale. These links are explicit in the source texts. The lowest rung uses pinned multigraphs, connectivity and permutations.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by”, covers OAI26lib's unrefereed sparsity and partition statements. The field is graph theory; AST, JLS, AKS and Diestel supply the refereed theory and research uses, with venues verified above. No cited author or repository owner matches CBirkbeck. Native graph and permutation APIs provide the starting point.

## Not verifiable

- The random counts of 8.2–8.3 were not reproduced (N01).
- The description's last sentence on the number of review and red-team rounds before the port was not checked against the board's history beyond the presence of the reports.

## Source issues

- none

## For the human reviewers

- SurfaceTopology (#271), `TauCetiRoadmap/SurfaceTopology/README.md`, Layer 10, overlaps the genus-zero specialization of this roadmap's Layer 3. Its citation is forbidden here; the comparison mathematics is kept in this README's 3.1. Decide the ownership and citation treatment.

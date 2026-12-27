# Review of GraphConnectivityAndFlows (pull request #9487 at e4aa41a)
**Verdict:** accepted

**Summary.** Accepted: the corrected sign Check has the stated values, and the new consumer entry matches its use of the two-tilt comparison. All three previous small corrections are repaired, including the description's shared-folder merge order. There are no findings, small corrections or format notes remaining in this incremental review, and no additional question for human reviewers.

## Previous findings

The previous report had no blocking findings. Its small corrections are accounted for here:

- C01 — repaired: the description names #9486, orders it first, and requires the second addition and its citations to be renumbered; it also identifies the shared exact-maximiser case.
- C02 — repaired: `TauCetiRoadmap/GraphConnectivityAndFlows/README.md`, lines 2206–2207, names VerticalFluxReductionPartII and its use of §4.5(i), (ii′) and, through them, §4.1.
- C03 — repaired: the first Check of §4.5, line 1237, now says the reversed convention gives maximiser `2` at each of the three displayed tilts.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §4.5, corrected sign Check | Three-element chain; `w=(0,3/2,2)`, `μ=(0,1,2)`; tilts `0,1,2` | Minus: `(0,3/2,2)`, `(0,1/2,0)`, `(0,−1/2,−2)`; plus: `(0,3/2,2)`, `(0,5/2,4)`, `(0,7/2,6)` | Maximiser indices: minus `2,1,0`; plus `2,2,2` | Repair holds |
| §4.5(i), cited by the consumer entry | Same chain; `(s,t) = (0,1)`, `(a,b) = (2,1)` | Left `0 + 3/2 + 1 = 5/2`; right `1/2 + 2 = 5/2` | Equality | None |
| §4.5(ii′), cited by the consumer entry | Same chain; `K = ℚ`, `J = {0}`, `(s,t) = (0,1)`, `(a,b) = (1,2)` | Both maximiser errors `0`; join `2`, meet `1`; product `1·(2−2) = 0 ∈ J` | Both resulting errors `0` | None |
| Description's overlap with #9486 | Same exact maximisers; `f(x,θ) = θμ(x)−w(x)`, reversed tilt order | Crossed inequality: `−1/2−2 = −5/2 ≤ −5/2`; minimisers at `t,s` are `1,2` | Same exact case of (ii) | Merge order now stated |

Rows for untouched statements stand as in the previous review of `f08ad70`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.5 | GraphConnectivityAndFlows §4.1 (internal) | yes, line 1004 | yes: submodularity and closure of minimisers under join and meet | No external roadmap prerequisite added |
| Downstream consumers | VerticalFluxReductionPartII §4.12(c)–(d) | yes, lines 390–391 | yes: explicitly applies §4.5(i), (ii′) to sector potentials and mass | Consumer, not supplier |

- Sources and sample: no external locator added or changed; no seeded target changed. The relevant §4.1 lattice interface was checked against the pin.
- Library: three declarations reopened in `TauCeti/Order/Lattice/Submodular.lean`: `TauCeti.IsSubmodular` (line 56), `TauCeti.IsSubmodular.isMinOn_sup_inf` (117), `TauCeti.IsSubmodular.isSublattice_minimizers` (133).
- Cross-roadmap: the consumer's §4.12, Layer 4 dependencies and supplier contracts agree with the new list entry; #9486's competing §4.5 was reopened and compared.
- Automatic checks: the worker's checks passed; the rerun's sole flags concern the three permitted files of VerticalFluxReductionPartII, set aside below. Supplier gaps: zero; metadata has `core = true`; no fingerprint transition; no change outside the two declared folders.
- Dependency check: `depcheck: 177 roadmaps, 1048 edges, 0 problem(s)`.
- Section check: `sections: 0 finding(s) against 2995feba00c0 (CYCLE, UNRESOLVED and HELD block)`.
- Lean: targeted build passed (eleven `sorry` warnings and a module-system advisory on the unchanged import); direct elaboration passed with only eleven `sorry` warnings. No Lean declaration changed.
- Filed text: none found.

Overlap check: the prior scope audit of MinimumCostFlowsAndWeightedBipartiteMatching, SpanningTreesAndShortestPaths, GraphSearchStructure, NowhereZeroFlowsAndCycleDoubleCovers and TournamentScoresKingsAndKernels stands; no new object is added. Reopened #9486's GraphConnectivityAndFlows §4.5: both additions place the tilted comparison in GraphConnectivityAndFlows, and the description now states their order and shared exact case.

The title and description agree with this folder's complete change against the base: one appended §4.5 and one consumer entry, 79 inserted lines; no removed or renumbered layer, removed declaration or supplier change. The `roadmap-summary` block's comparison claim matches §4.5. Suggested.lean is unchanged.

Source independence: changed passages only: two passages inspected, with no external source introduced or quoted and zero external source-text comparisons. The changes correct a computed Check and identify its consumer. No layer was added, removed or reordered; the prior arrangement assessment stands.

Research link: Layer 9 is the Gomory–Hu theorem in Gusfield's contraction-free form (1990), and §7.4 the `st`-numberings of Lempel, Even and Cederbaum as stated by Papamanthou–Tollis (2010). §§1.1, 1.3 and 8.1 serve NeronModelsAndSemistableAbelianVarieties and FreeGroupsAndLimitGroups, and §4.5 serves VerticalFluxReductionPartII §4.12. This rests on the README's references and Downstream consumers section, and on the consumer's README.

Scope: mainstream mathematics — finite graph connectivity and flows (math.CO). Gomory–Hu cut trees are in Gusfield, SIAM J. Comput. 19 (1990); `st`-numberings are in Papamanthou–Tollis, J. Graph Algorithms Appl. 14 (2010); venues verified from Crossref and the journal's article page. §4.5 adds no headline target, and a maintainer has decided this pull request is in scope.

## Not verifiable

- none

Automatic checks set aside as false positives: the rule restricting changes to the roadmap under review flags three files belonging to VerticalFluxReductionPartII, but that roadmap is explicitly included in this pull request and reviewed separately, so those changes are permitted.

## Source issues

- none

## For the human reviewers

- none

# Review of StrongPerfectGraphTheorem (pull request #3296 at a4ac1c5)

**Verdict:** accepted

**Summary.** Accepted: this head applies both small corrections of the previous review, and a full re-read with fresh computations found no false statement, no unsupported target and no supply problem. The passages added in this revision (induced segments and wheel-parity in §9.1, the two readings of CRST 18.3 and 7.1, the converse of CRST 9.2, the bounded form of the clique blow-up) were each recomputed and hold. There are no small corrections, two format notes and one question, none blocking. The human reviewers still have to decide what the previous review left them: the journal text of CRST could not be read here, and the restated definitions and statements stay close to that paper.

## N01 — The docstring of the homogeneous-pair theorem names the stronger lemma

`IsMinimalImperfect.not_isProperHomogeneousPair` (`Suggested.lean`, line 210) is introduced as "The theorem of Chvátal and Sbihi", which is the lemma for their weaker pairs; the declaration is its consequence for proper pairs, as §3.2 says. "The consequence for proper homogeneous pairs of the homogeneous pair lemma of Chvátal and Sbihi" would match §3.2.

## N02 — The Check of §7.4 on the prism `(1, 1, 3)` understates what is true

"it has no skew partition that is balanced" (line 1853) reads as if it had unbalanced ones; the prism has no skew partition at all (0 of its 254 partitions into two nonempty sets). "it has no skew partition" would say it.

## Questions for the author

- The References list 13.6 among the statements that the first arXiv version states differently. In that version 13.6 (CRST line 3480) has the hypotheses and the two outcomes of the target of §7.5, apart from the explicit "disjoint from `V(P)`". Is that the difference meant, or does the journal change something else? I could not read the journal text.

## Earlier findings

The previous review had no finding. Its remarks at this head:

- C01 (König's theorem for simple bipartite graphs restated beside GraphConnectivityAndFlows §6.9): repaired. §2.5 now reads "On a finite vertex type this is the simple-graph corollary of `exists_edgeColoring_iff` that GraphConnectivityAndFlows §6.9 lists among its targets, and it is not restated here", keeps only the passage to an arbitrary vertex type, and the supplier contract says the same.
- C02 (unannounced numbering shifts of the first arXiv version): repaired. The References now give the pairs for sections 1, 4, 6 and 19 to 22; I checked 1.2/1.1, 1.3/1.2, 1.5/4.9, 4.6/4.7, 19.1/21.3, 22.1–22.2/21.4–21.5 and 22.3, 22.5/22.1, 22.3 against that version (rows below). The entry for 13.6 remains (question above).
- N01 (docstring of the homogeneous-pair theorem): not changed; kept as N01.

## Verified sound

| Target | Instances tried | Values computed (README side / computed side) | Result |
| --- | --- | --- | --- |
| §1.2 Berge graphs (CRST, p. 51) | all labelled graphs, `n ≤ 6`; cycles 5, 7, 9 and complements | Berge 1, 2, 8, 64, 1012, 30824 / same; none of the six cycles Berge; v1 line 35 defines by holes and antiholes | agrees |
| §1.3, `IsPerfect.isBerge` | `n ≤ 6`; `(cycleGraph 7)ᶜ` | perfect = Berge, 0 mismatches of 33867 graphs; `χ = 4`, `ω = 3` | agrees |
| §2.2 clique blow-ups | path `0 1 2`, `w = (1,2,1)`; complete graph on `ℕ`; `k` bound both ways | blow-up has `χ = ω = 3`, perfect; Mathlib `cliqueNum` is `sSup` in `ℕ` (`Clique.lean:723`), so `0` when unbounded | agrees |
| §2.3 (Trotignon Lemma 4.1, p. 11) | cycles 5, 7, 9, complements; paths on 3, 4; `cycleGraph 4`; Olariu route | star cutsets 0 in all six, 1 in the path, 0 in `C₄`; antitwins none / `(0,1),(1,2)` / `(0,3),(1,2)`; 5-cycle `u z x y w` induced | agrees |
| §2.4 | `cycleGraph 6`; `s = ∅` | bipartite; complement `χ = ω = 3`; `0 = 0` | agrees |
| §3.1 (Cornuéjols Def. 3.1, Thm 3.2 p. 550, Cor. 3.3 p. 552) | cycles 4–11, complements 5–9, prism `(1,1,3)`; route for odd cycles | proper 2-joins 0,0,0,0,4,0,10,0; complements 0; prism 1; side lengths `#X₂ − 1` odd forces `n − #X₂ − 1` even | agrees |
| §3.3 (Trotignon Thm 4.4, p. 13; CRST v1 4.9) | path on 4; cycles 4–11; six-vertex example; all Berge graphs `n = 6` | 1 skew partition, balanced; 0; 16, `({1,2,5},{0,3,4})` unbalanced, `({4,5},…)` balanced; 30702 with a skew partition, 0 without a balanced one | agrees |
| §4.1, `IsBerge.rousselRubio` (Trotignon Lemma 7.1, p. 20) | `X = ∅`; six-vertex graph; leap on `p₁…p₄`; infinite `X` | first disjunct; Berge, `X` an edge, no outcome; `p₂ b a p₃` is an antipath of length 3; finite-subset reduction valid | agrees |
| §4.2 corrected 2.5 | seven-vertex graph | Berge, `v` complete to `X`, no neighbour on `P`; v1 2.5 (line 59) has arbitrary `X` | agrees |
| §4.4 (CRST 4.1–4.6) | statements against v1 4.1–4.5, 4.7 | hypotheses and conclusions identical; 4.6 here is v1 4.7 | agrees |
| §5.1 tracks and paths; 7.1 | star `K_{1,3}`; triangle; `e = f` | three pairwise meeting edges are a non-induced path; closed triangle not induced; fan lemma needs two distinct targets | agrees |
| §6.1 converse of 9.2 | `P₁` of length 2 and of length 1 with `Q₁, Q₂` of length 1 | 9 vertices, not Berge, `x₁ a₁ m b₁ y₂` an induced 5-cycle; 8 vertices, 14 edges, line graph of a bipartite graph | agrees |
| §6.1 eleven-vertex graph | adjacency list | 36 edges, Berge, `N(10) = {0,2,4,6,7,8,9}`; `10` and `4` agree on `{0,1,2,3,8,9}`, `10 ~ 7`, `10 ≁ 5` | agrees |
| §6.2 disconnected graphs | Berge, disconnected, with an edge, `n = 6` | 5991 / 5991, all with a balanced skew partition | agrees |
| §7.4 (CRST 13.4) | statement against v1; prism `(1,1,3)` | same hypotheses, M-join in place of the homogeneous pair as the References say; 1 proper 2-join, 0 skew partitions | agrees (N02) |
| §7.5 (classes, 13.5–13.7) | against v1 lines 158–165, 3470–3495 | `F₁`–`F₅`, recalcitrant, 13.6, 13.7 identical in content | agrees |
| §8.1 double diamond | eight-vertex graph | Berge; 1 skew partition, 0 balanced; 1 proper 2-join, 1 in the complement | agrees |
| §8.2 (CRST 15.1–15.7) | against v1 lines 3748–3852; `cycleGraph 4` | statements identical; 15.5 printed with `Q` for `X` in v1; `C₄` has 0 skew partitions | agrees |
| §9.1 wheels (CRST 16.1–16.3) | `C₆ + y` on `0,1,3,4`; on all six; on `0,1,2`; route for two odd segments | Berge, `({2,5},rest)` balanced; segments `C ∖ x` of length 4, `({0,3},rest)` balanced; not a wheel; the two following vertices at distance ≥ 3 both ways, arcs with odd counts | agrees |
| §9.1 wheel-parity of adjacent vertices | v1 proof of 16.2 and of 16.3 | adjacent vertices of different parity are both complete; non-complete ones of opposite parity are nonadjacent | agrees |
| §9.2 (CRST 17.1, 17.4, 17.5) | against v1 lines 4122, 4220, 4240 | statements identical, including `X ∪ Y` anticonnected and `z` | agrees |
| §9.3 18.3 with both conclusions conditional | path `0…4`, `5 ~ 0,4`, `6 ~ 0,5` | Berge, 7 vertices, one hole of length 6 with one complete edge, no long antihole; 0 complete edges against 1 complete end | agrees |
| §9.5 (22.3, 22.5, lemma 22.4) | against v1 21.4, 21.5, 22.1–22.3 | kite identical; tail without the "no kite" clause, equivalent where 22.3 holds; 22.4 is v1 22.2 | agrees |
| §10.1 (CRST 24.1–24.7) | against v1 lines 5698–5795 | seven statements identical; `F₁₁` as v1 line 173 | agrees |
| `IsBerge.isBasic_or_decomposition` | all Berge graphs, `n ≤ 6` | basic 1, 2, 8, 64, 952, 18164; the other 60 and 12660 decomposable; 0 counterexamples | agrees |
| `isPerfect_iff_isBerge`, `forall_chromaticNumber_induce_eq_cliqueNum_iff` | `n ≤ 6` | 0 mismatches | agrees |
| `IsMinimalImperfect.exists_iso_cycleGraph` | `n = 5, 6` | 12 minimal imperfect graphs, all 5-cycles; 0 on six vertices | agrees |
| `not_isProperTwoJoin`, `not_isProperHomogeneousPair`, `not_isStarCutset`, `not_antitwins` | odd cycles 5–11, complements 5–9 | 0 proper 2-joins, 0 pairs (5–9), 0 star cutsets, no antitwins | agrees |
| §3.2 eight-vertex example | graph and complement | exactly `(A,B)`, `(B,A)` in each | agrees |

- Source locators checked against the text: about 45 statements and definitions of CRST in arXiv v1 (sections 1, 2, 4, 7, 9, 13, 15–18, 21–24), Trotignon 6 (Theorems 1.1, 4.4, 6.1; Lemmas 2.1, 4.1, 7.1, with pages), Cornuéjols 4 (definition of the 2-join, Definition 3.1, Theorem 3.2, Corollary 3.3, with pages).
- Library declarations opened at the pins: `SimpleGraph.cliqueNum` (`Clique.lean:723`), `SimpleGraph.chromaticNumber_cycleGraph_of_odd` (`Coloring/Constructions.lean:134`), `SimpleGraph.IsCompleteBetween` (`Basic.lean:1005`), Tau Ceti `IsVertexConnected` (`VertexConnectivity.lean:217`), `IsVertexConnected.exists_fan` (`Fan.lean:200`), `IsVertexConnected.induce_compl` (`Preservation.lean`). No Berge or perfect graphs in either library.
- Cross-roadmap citations resolved on main: PerfectAndChordalGraphs §2.1, §3.1, §3.2, §4.1, §4.2, §4.3 with `IsPerfect`, `replicate`, `IsPerfect.replicate`, `isPerfect_compl_iff`; GraphConnectivityAndFlows §6.9 `exists_edgeColoring_iff` and its simple-graph corollaries; the scope sentences of GraphColouring, LovaszThetaFunction and CocliquesColouringsAndTheta.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration of `Suggested.lean`: 21 warnings, all `declaration uses sorry`; one `import Mathlib`, no `set_option`, no sorry'd data. The only section variable is `V`; the 39 elaborated types were compared with the README statements and none lost a hypothesis.
- One-tactic probe on a copy, all 21 theorems (`rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance`): none closes.
- Computations: all 33867 labelled graphs on at most six vertices and about 25 named graphs, by enumeration.
- Automatic checks: all passed on this head.

Overlap check: read PerfectAndChordalGraphs, GraphColouring, HamiltonianCycles. `IsPerfect`, the replication lemma and the perfect graph theorem are owned by PerfectAndChordalGraphs and cited (the Lean file restates `IsPerfect` in its own namespace and says so); Kőnig's edge-colouring theorem and its simple-graph corollary are owned by GraphConnectivityAndFlows and cited; nothing shared with GraphColouring or HamiltonianCycles. A search of the open pull requests for Berge graphs, skew partitions, star cutsets, induced paths and minimal imperfect graphs found them in this pull request only.

Source independence: 16 passages compared with 3 sources (CRST arXiv v1, Trotignon, Cornuéjols). The theorem statements of §4.4, §7.5, §8.2, §9.2 and §10.1 follow the hypotheses of CRST clause by clause with its notation, as the previous review's count of shared runs recorded; the routes, Checks, notes on printed proofs and docstrings share no prose. Largest share CRST, about 190 of about 215 locators; contents compared with CRST v1: Layers 4 to 10 keep the order of its sections 2 to 24 (§4.1–4.2 ↔ 2, §4.3 ↔ 3, §4.4 ↔ 4, Layer 5 ↔ 5–8, Layer 6 ↔ 9–10, Layer 7 ↔ 11–13, Layer 8 ↔ 14–15, Layer 9 ↔ 16–23, §10.1 ↔ 24), which the chain of steps forces (each step assumes the class the previous one produces); Layers 1 to 3, §5.1, §5.6, §7.5 and §10.2 are grouped differently. The journal text and its contents were not read.

Research link: the headline targets are the decomposition theorem and the strong perfect graph theorem of Chudnovsky, Robertson, Seymour and Thomas (2006). Chudnovsky's trigraph decomposition (2006), the recognition of Berge graphs by Chudnovsky, Cornuéjols, Liu, Seymour and Vušković (2005) and Chudnovsky–Seymour's even pairs (2009) build on them; README References and Trotignon §§9–11.

## Not verifiable

- The journal text of CRST (Annals of Mathematics 164, 51–229): every journal statement number and page, the definitions on pp. 52–54 including the parity condition of the proper 2-join, and the forms attributed to the journal where arXiv v1 differs. The journal's host and the address I tried on P. Seymour's page gave no readable copy.
- The sentence that the authors' manuscript of 4 June 2004 has the journal's text and numbering.
- The notes on the printed proofs of 5.8, 7.5, 16.1, 19.2, 24.4 and 24.7, which concern the journal text; in v1 the proofs of 24.3 and 24.6 read as the notes describe.
- Chvátal–Sbihi (1987), paywalled: the two sections cited in §2.2, §2.3 and §3.2 were not read.
- The hypotheses of CRST 9.3 on the eleven-vertex graph (no `K₄`-enlargement, no overshadowed appearance) and the random samples of §4.1 and §10.3: not rerun this round.
- The statements about the two outside formalizations (contents of their notes file, Lean versions).

## Source issues

- **Error** in CRST at 2.5, p. 6 of arXiv math/0212070v1: the source says the conclusion holds for an arbitrary vertex set `X`; it should be for an anticonnected `X`, a seven-vertex Berge graph being a counterexample otherwise; affects a stated result.
- **Misprint** in CRST at 7.1, p. 36 of arXiv math/0212070v1: the source says `e`, `f` are edges at `c₁` other than `c₁c₂`; it should be two distinct such edges, since three internally disjoint tracks have three first edges; affects a stated result.
- **Error** in CRST at 9.2, p. 50 of arXiv math/0212070v1: the source says every knot with both antipaths of length one induces an appearance of `K₄`, in any graph; it should be for knots whose paths are odd, as in a Berge graph; affects nothing.
- **Misprint** in CRST at 15.5, p. 96 of arXiv math/0212070v1: the source says the anticonnected set is `Q` and then speaks of `X`-complete vertices; it should be one letter throughout; affects nothing.
- **Misprint** in CRST at 18.3, p. 111 of arXiv math/0212070v1: the source says the parity claim holds for every maximal subpath without complete interior vertices; it should be for those of length at least two, a complete edge giving length one; affects a stated result.
- **Gap** in CRST at 18.3, p. 111 of arXiv math/0212070v1: the source says "moreover" for the count of complete edges without saying whether two complete vertices are still assumed; it should be under that assumption, a seven-vertex graph failing otherwise; affects a stated result.

## For the human reviewers

- Not tested: the journal text of CRST, the source of about 190 of about 215 locators, could not be read; wording and contents were compared with arXiv math/0212070v1 only.
- Licence (wording): the theorem statements of Layers 4 to 10 restate CRST's hypotheses clause by clause in its notation (for example 15.3 at README line 1982, 17.4 at line 2135); routes, Checks and notes are the roadmap's own.
- Arrangement: Layers 4 to 10 remain in the order of CRST sections 2 to 24 (nine pairs of blocks); headings and layer scopes are the roadmap's, and each step uses the class produced by the previous one.
- Licence (reuse): the eleven-vertex graph of the Check at README lines 1506–1517 is credited to `mahdi-jfri/StrongPerfectGraphTheorem` (stated there as Apache-2.0); I did not read that repository this round.
- Source: Chvátal–Sbihi (1987), cited by section in §2.2, §2.3 and §3.2, is paywalled and was not read.
- Mathematics: the description asks for a structural graph theorist; whether the journal's proper 2-join (p. 53) has the parity condition of §3.1 remains unsettled here.

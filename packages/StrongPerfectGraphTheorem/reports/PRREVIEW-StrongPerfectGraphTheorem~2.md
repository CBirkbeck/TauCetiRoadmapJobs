# Review of StrongPerfectGraphTheorem (pull request #3296 at fc0b7b9)

**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings of the previous review and I found no new one. Every definition and headline statement of `Suggested.lean`, the Checks I recomputed by enumeration (including the new eleven-vertex counterexample to the printed CRST 9.3) and the fifteen sampled sections agree with the open texts and with each other. There are two small corrections and one format note, none blocking. The human reviewers have several things to decide, chiefly that the journal text of CRST could not be read here (the comparison used the first arXiv version) and how close the restated definitions and statements stay to that paper's wording.

## C01 — König's theorem for simple bipartite graphs in §2.5 is partly a target of GraphConnectivityAndFlows §6.9

An implementer would prove the simple-graph form twice. The third bullet of §2.5 (line 454) derives, from the multigraph theorem, that the line graph of a bipartite simple graph with every degree at most `k` is `k`-colourable. GraphConnectivityAndFlows §6.9 lists "the simple-graph corollaries" of `exists_edgeColoring_iff` among its own targets (its README, line 1580), and GraphColouring cites exactly that corollary, `χ'(G) = Δ(G)` for bipartite `G`, as "not restated" (its README, lines 33–34 and 502–506).

The smallest change: for `B` on a finite vertex type, cite the simple-graph corollary of GraphConnectivityAndFlows §6.9, and keep as this roadmap's own step only the passage to a graph with finitely many edges on an arbitrary vertex type (restriction to the ends of the edges). The supplier contract at line 2606 would say the same.

## C02 — The note on the first arXiv version lists nine statements that differ and omits the places where its numbering differs

The journal is behind a paywall, so a reader who checks a locator will open arXiv `math/0212070v1`, and the References say it differs in the 2-join, in M-joins and bicographs, and in "other statements of 4.6, 5.7, 8.5, 11.3, 12.1, 13.6, 15.5, 21.2 and 22.5" (line 2618). In that version I found further shifts that the sentence does not announce:

- the strong perfect graph theorem, the decomposition theorem and the list of steps are 1.1, 1.2 and 1.3 there (1.2, 1.3 and 1.8 here), and the theorem cited here as 1.5 is 4.9;
- the statement written here as 4.6 is 4.7 there, with the interiors in `A₁` and in `W`;
- the theorem of §5.3, cited as 6.1, is 6.2 there (6.1 is a different statement);
- 19.2 here is 19.1 there, 19.1 here is the contrapositive of 21.3 there, the two parts of "22.3 to 22.5" are 22.1 and 22.3, and the polished diamond is the square-diamond.

One sentence saying that the numbers of §1, §4, §6 and §§19–22 are shifted in that version, with these pairs, would let a reader find each statement. (The statement of 13.6 in that version is word for word the target of §7.5, so I could not see why it is on the list.)

## N01 — The summary's "no homogeneous pair" and the Lean statement are different strengths

The third headline of the summary (line 31) is the lemma for pairs in the sense of Chvátal and Sbihi; `IsMinimalImperfect.not_isProperHomogeneousPair` is its consequence for proper pairs. §3.2 states both, so nothing is wrong; the docstring at `Suggested.lean` line 210 could say "the consequence for proper homogeneous pairs of the theorem of Chvátal and Sbihi".

## Earlier findings

- R01 (layers named after and said to follow CRST's sections): repaired. The twenty-nine section labels are gone from the headings; line 7 now reads "proves that theorem through their decomposition theorem for Berge graphs", lines 75–76 describe Layer 4 by its mathematics, and the two main results also cite Trotignon (Theorems 6.1, 4.4, 1.1) and Cornuéjols (Theorem 3.2, Corollary 3.3).
- R02 (sixteen targets given only by number and page): repaired. Lines 108–112 now say "Every statement of CRST that is a target is written out below", and 11.1, 11.2, 11.4, 17.2, 17.3, 18.5, 18.6, 20.2–20.5, 21.1, 21.2, 22.1, 22.2 and 23.1 appear only as steps of the routes of 11.5, 17.5, 19.2, 18.7, 20.1, 19.1 and 22.3–23.4.
- C01 (description on the classical sources): repaired, with the sentence proposed.
- C02 (`isBerge_compl`): repaired; the statement is a prose bullet of §1.2 and is no longer in the Lean file.
- C03 (fifteen unused definitions): repaired; the Lean file has 17 definitions, each used by a stated theorem.
- N01 (undeclared names): repaired; `IsMinimalImperfect.not_antitwins` is declared, the others are prose.
- N02 (the counterexample to the printed 9.3): done; the graph is written out in §6.1 and I verified every claim of that Check (row below).

## Verified sound

| Target | Instances tried | Values computed (README side / computed side) | Result |
| --- | --- | --- | --- |
| §2.1 (Trotignon Lemma 2.1, p. 5) | `cycleGraph 5`; `s = ∅` | five maximum cliques, a stable set meets at most four; the empty clique is met by no set, so "nonempty" in item 3 is needed | agrees |
| §2.4 | `cycleGraph 6`; `s = ∅` | complement isomorphic to the prism (1,1,1), three colours and a triangle; `χ = ω = 0` | agrees |
| §2.6 | all 16 `ε` for `m = n = 2`; `m = n = 1` | 2 classes (8 + 8), 14 edges, self-complementary, perfect, one skew partition, unbalanced; path on 4 vertices | agrees |
| §3.1 (Cornuéjols Thm 3.2, p. 550; Cor 3.3, p. 552) | cycles 4–11, complements 4–9, prisms (1,1,3), (2,2,4) | proper 2-joins 0,0,0,0,4,0,10,0; complements 0; prisms 1 and 2; marker paths close a hole of length `|P₁|+|P₂|+2` | agrees |
| §3.2 | eight-vertex example; arXiv M-join | exactly `(A,B)`, `(B,A)` in `G` and in `Gᶜ`; six sets of an M-join are the four outside behaviours plus `A`, `B` | agrees |
| §3.3 (Trotignon Thm 4.4, p. 13) | path on 4; cycles 4–10; six-vertex example | one, balanced; none; 16 skew partitions, `({1,2,5},{0,3,4})` unbalanced, `({4,5},{0,1,2,3})` balanced | agrees |
| §4.3 | CRST 3.1–3.3 against arXiv v1 | hypotheses and conclusions identical (bounds 8, `2 ≤ s ≤ m−2`, `n ≥ 2` odd, three nonedges) | agrees |
| §4.4 | CRST 4.1–4.6 against arXiv v1 | 4.1–4.5 identical; 4.6 is v1's 4.7 with interiors in `A`, `B`; it follows from v1 4.6 and 4.3 | agrees |
| §5.3 | CRST 6.1 against arXiv v1 6.2 | five outcomes match; on the cycle 1-3-2-4, `y` sees `a,b,d,q,r`, `y′` sees `b,c,d,p,s` | agrees |
| §6.1 | knot, striation, 9.1–9.5 against v1; eleven-vertex graph | 36 edges, Berge, knot; `K₄`: 0 appearances in `G`, 2 in `Gᶜ`, none overshadowed, no enlargement; outcomes 1–3 fail; corrected 4 holds, printed fails | agrees |
| §6.2 | 9.6, 9.7 against v1; disconnected Berge graphs with an edge, `n = 5` | statements match; 295 graphs, 295 with a balanced skew partition | agrees |
| §6.3 | 10.1–10.5 against v1; prism (1,1,1) | statements match; `{a₁,a₂,b₁,b₂}` has two vertices per triangle and lies in no path or triangle | agrees |
| §7.5 | classes `F₁`–`F₅`, recalcitrant, 13.6, 13.7 against v1 | identical; `F₃ ⊆ F₂` since `L(K₃,₃)` contains `L(K₃,₃∖e)`; prism (1,1,3) long | agrees |
| §9.4 | frames, wheel systems, diamonds, squares against v1 | definitions match; 19.2 is v1 19.1 with `A = A₁`; 19.1 is the contrapositive of v1 21.3 | agrees |
| §10.2, `IsBerge.isBasic_or_decomposition` | all Berge graphs, `n ≤ 5` | Berge 1, 2, 8, 64, 1012; basic 1, 2, 8, 64, 952; the other 60 decomposable; 0 counterexamples | agrees |
| §10.2 parity of 2-joins | path side of even length `L ≥ 4` | first four vertices give a side of length 3; the rest stays connected through `b`; a hole forces the other side odd | equivalent for Berge graphs |
| `isPerfect_iff_isBerge`, `IsPerfect.isBerge` | all graphs `n ≤ 5`; `(cycleGraph 7)ᶜ` | perfect = Berge = 1, 2, 8, 64, 1012, 0 mismatches; `χ = 4`, `ω = 3`, holes {4}, antihole 7 | agrees |
| `IsMinimalImperfect.exists_iso_cycleGraph` | `n = 5` | 12 minimal imperfect labelled graphs, 12 isomorphic to `cycleGraph 5` | agrees |
| `IsBerge.rousselRubio` (Trotignon Lemma 7.1, p. 20) | `X = ∅`; six-vertex graph; leap graph | first disjunct; Berge, `X` not anticonnected, complete vertices `p₁`, `p₄` only, no antipath; isomorphic to prism (1,1,3) | agrees |
| §4.2 corrected 2.5 | seven-vertex graph | Berge, `v` complete to `X`, 0 neighbours on `P`; v1 2.5 has no hypothesis on `X` | agrees |
| `not_isProperTwoJoin`, `not_isProperHomogeneousPair` | odd cycles 5–11; cycles 6, prisms | 0 proper 2-joins; side lengths sum to `n − 2`, odd, so one side is even; 0 pairs | agrees |
| `isBalancedSkewPartition_compl`, `isProperHomogeneousPair_compl` | `u = v` in the unfolded forms | walk of length 0 is not odd, so the extra case is empty; `simp` leaves real goals | not definitional |
| `IsBasic.isPerfect`, §2.7 | `L(K₃,₃)`, prism (2,2,2), `cycleGraph 6` | `χ = ω = 3`, self-complementary; each: 0 skew partitions, 0 proper 2-joins in `G`, `Gᶜ`, 0 pairs | agrees |
| §5.2 Check | edge sets of `K₃,₃`, 7-vertex subdivision, `K₃,₃∖e` | 86 of 512, 92 of 512, 71 of 256 satisfy the hypothesis | agrees |
| §8.1 | double diamond | constant-`ε` double split graph; 1 skew partition, unbalanced; 1 proper 2-join, 1 in the complement | agrees |
| §9.1 | `cycleGraph 6` with `y ~ 0,1,3,4` | Berge; `({2,5},{0,1,3,4,y})` is a skew partition and balanced | agrees |
| Step 4 remark (line 86) | `L(K₃,₃∖e)` | 8 vertices, 1 skew partition, unbalanced; 0 proper 2-joins in `G`, `Gᶜ`; `K₄` appears | README's claim confirmed |
| C01 | §2.5 against GraphConnectivityAndFlows §6.9 | simple-graph corollaries listed there; `χ′ = Δ` cited from there by GraphColouring | correction |
| C02 | References against arXiv v1 | shifts at 1.x, 4.6, 6.1, 19.x, 22.x not announced | correction |

- Source locators checked against the text: Trotignon 6 (Theorems 1.1, 4.4, 6.1; Lemmas 2.1, 4.1, 7.1, with pages), Cornuéjols 5 (definition, Definition 3.1, Theorem 3.2, Claims 2–4, Corollary 3.3, with pages), CRST about 45 statements and definitions against arXiv v1.
- Library declarations opened at the pins: 40 Mathlib names of the supplier contract, each in the file named (for example `SimpleGraph.cliqueNum`, `Clique.lean:723`; `SimpleGraph.Embedding.induce`, `Maps.lean:532`); Tau Ceti `IsVertexConnected` (`VertexConnectivity.lean:217`), `exists_fan` (`Fan.lean:200`), `induce_compl` (`Preservation.lean:83`).
- Cross-roadmap citations resolved on main: PerfectAndChordalGraphs §2.1, §3.1, §3.2, §4.1, §4.2, §4.3 and its `IsPerfect`, `replicate`, `isPerfect_compl_iff`; GraphConnectivityAndFlows §6.9 `exists_edgeColoring_iff`; the scopes of GraphColouring, LovaszThetaFunction and CocliquesColouringsAndTheta.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration of `Suggested.lean`: 21 warnings, all `declaration uses sorry`; one `import Mathlib`, no `set_option`, no sorry'd data. The only section variable is `V`; each elaborated type was compared with its README statement and none lost a hypothesis.
- One-tactic probe on a copy, 8 theorems (`simp` with the definitions unfolded, `simpa` from the main theorem): none closes.
- Computations: enumeration of all labelled graphs on at most five vertices and about 30 named graphs; appearances of `K₄` and of its enlargements found by reconstructing root graphs of all 2048 induced subgraphs.
- Automatic checks: all passed on this head.

Overlap check: read PerfectAndChordalGraphs, GraphColouring, HamiltonianCycles. `IsPerfect`, the replication lemma and the perfect graph theorem are owned by PerfectAndChordalGraphs and cited (the Lean file restates `IsPerfect` in its own namespace, saying so); Kőnig's edge-colouring theorem is owned by GraphConnectivityAndFlows (C01); nothing shared with HamiltonianCycles. Among the open pull requests searched, only SurfaceTopology mentions subdivisions of graphs (a topological-minor predicate); it may not be cited, so §5.1 states its own.

Source independence: 14 passages compared with 3 sources (CRST arXiv v1, Trotignon, Cornuéjols), and a count of shared word runs over the whole README: with CRST v1, 51 runs of 12 or more tokens (symbols counted), the longest 43, all inside definitions and theorem statements, one a marked 12-word quotation; with Trotignon 3 and Cornuéjols 1, all titles or "is the line graph of a bipartite graph". No shared prose in routes, Checks or docstrings. Largest share CRST, about 190 of about 215 locators; contents compared with CRST v1: §4.2–§10.1 keep the order of its §§2–24, which the chain of steps forces (each step assumes the class the previous one produces: §6.2 and §6.4 use §5.6, §7.4 uses §6.4, §8.1 uses §7.5, §9.1 uses §8.2, §9.3 uses §9.1, §9.5 uses §9.4, §10.1 uses §9.5); Layers 1–3, §5.1, §5.6, §7.5 and §10.2 are grouped differently from the paper. The journal text and its contents were not read.

Research link: the headline targets are the decomposition theorem and the strong perfect graph theorem of Chudnovsky, Robertson, Seymour and Thomas (2006). Chudnovsky's trigraph decomposition (2006), the recognition of Berge graphs by Chudnovsky, Cornuéjols, Liu, Seymour and Vušković (2005) and Chudnovsky–Seymour's even pairs (2009) build on them; README References and Trotignon §§9–11.

## Not verifiable

- The journal text of CRST (Annals of Mathematics 164, 51–229): every journal statement number and page, the definitions on pp. 52–54 including the parity condition of the proper 2-join, and the forms the README attributes to the journal where arXiv v1 differs. Only arXiv v1 is readable here.
- The README's sentence that the authors' manuscript of 4 June 2004 has the journal's text and numbering.
- The notes on the printed proofs of 5.8, 7.5, 16.1, 19.2, 24.4 and 24.7: they concern the journal text.
- Chvátal–Sbihi (1987), paywalled: the two sections cited in §2.2, §2.3 and §3.2 were not read; the graph `H₀` and the route were checked as mathematics only.
- The random samples of the Checks in §4.1 and §10.3 (78578 triples; 3000 and 800 graphs) and the counts for six vertices: not rerun.
- For `wpegden/spgt`: the licence type and the Lean version (the repository page shows a licence file, M-joins, bicographs and the `Tablet` modules). For `mahdi-jfri/StrongPerfectGraphTheorem` the authors, the Apache-2.0 licence, the notes file and the eleven-vertex counterexample were confirmed on its page; its Lean version was not.

## Source issues

- **Error** in CRST at 2.5, p. 6 of arXiv math/0212070v1: the source says the conclusion holds for an arbitrary vertex set `X`; it should be for an anticonnected `X`, a seven-vertex Berge graph being a counterexample otherwise; affects a stated result.
- **Error** in CRST at 9.3, outcome 4, p. 50 of arXiv math/0212070v1: the source says `f` is nonadjacent to the other end of the antipath; it should be that `f` has a nonneighbour other than `x₁` on it, as an eleven-vertex Berge graph shows; affects a stated result.
- **Error** in CRST at 1.3, item 4, p. 4 of arXiv math/0212070v1: the source says every graph of `F₁` is a nine-vertex even prism, decomposes, or lies in `F₄`; it should allow graphs without even prisms, since `L(K₃,₃∖e)` meets none; affects a stated result.
- **Misprint** in CRST at 18.3, p. 111 of arXiv math/0212070v1: the source says the parity claim holds for every maximal subpath without complete interior vertices; it should be for those of length at least two, a complete edge giving length one; affects a stated result.

## For the human reviewers

- Not tested: the journal text of CRST, the source of about 190 of about 215 locators, could not be read; wording and contents were compared with arXiv math/0212070v1 only, whose numbering differs in §1, §4, §6 and §§19–22.
- Licence (wording): the README shares 51 runs of 12 or more tokens with CRST v1, the longest 43 (statement of 14.1, README line 1918), all in definitions and theorem statements such as the 1-breaker (line 1655) and the wheel system (line 2163).
- Arrangement: §4.2–§10.1 remain in the order of CRST §§2–24 (twenty pairs); the headings and the layer scopes are the roadmap's, and each step uses the class produced by the previous one.
- Licence (reuse): the eleven-vertex graph of the Check at README lines 1481–1492 is the labelled graph of `Counterexamples/Thm93.lean` in `mahdi-jfri/StrongPerfectGraphTheorem` (Apache-2.0), rewritten as an adjacency list and credited there.
- Licence (Lean): `forall_chromaticNumber_induce_eq_cliqueNum_iff` (`Suggested.lean`, line 287) unfolds to the proposition of `strong_perfect_graph_theorem` in `Challenge.lean` of the same repository; names, binders and definitions differ.
- Source: Chvátal–Sbihi (1987), cited by section in §2.2, §2.3 and §3.2, is paywalled and was not read.
- Mathematics: the description asks for a structural graph theorist; the point I could not settle is whether the journal's proper 2-join (p. 53) has the parity condition of §3.1. The decomposition theorem is the same either way.

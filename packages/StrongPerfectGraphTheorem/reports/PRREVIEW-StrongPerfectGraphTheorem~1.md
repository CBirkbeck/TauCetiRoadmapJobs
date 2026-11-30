# Review of StrongPerfectGraphTheorem (pull request #3296 at 9928522)

**Verdict:** needs changes

**Summary.** The mathematics I could check holds. That covers every definition and headline statement of `Suggested.lean`, about forty Checks recomputed by enumeration, the routes the README writes out itself, and the sampled statements compared with the open text of CRST. Two findings block. First, the layers and sections reproduce the paper's section sequence one to one, the headings are labelled with the paper's section numbers, and the text says it follows the paper. Second, sixteen intermediate targets of Layers 7 and 9 exist only as a CRST number and page, with no hypotheses or conclusion. There are three small corrections and two format notes. The human reviewers have two things to decide: how to treat the journal text, which could not be read here, and the relation to the two public formalizations the README names.

## R01 (P2) — The layers and sections follow CRST's sections one to one and are named after them

The project's rule is that a roadmap's organisation is its own: no layer is named after a source's sections, and a roadmap does not say it follows a source. As written, a reader cannot tell the roadmap's plan from the paper's table of contents.

Sections §4.2 to §10.1 map one to one, in order and with the same scope, onto CRST §§2–24:

| README | CRST |
| --- | --- |
| §4.2, §4.3, §4.4 | §2, §3, §4 |
| §5.2, §5.3, §5.4, §5.5 | §5, §6, §7, §8 |
| §6.1–6.2, §6.3–6.4 | §9, §10 |
| §7.1, §7.2, §7.3–7.4 | §11, §12, §13 |
| §8.1, §8.2 | §14, §15 |
| §9.1, §9.2, §9.3, §9.4, §9.5 | §16, §17, §18, §§19–21, §§22–23 |
| §10.1 | §24 |

Layers 5 to 9 are grouped exactly as the outline paragraph of the paper's introduction groups its sections (§§5–8, 9–10, 11–13, 14–15, 16–23). Twenty-nine headings carry a "(CRST §…)" label. The summary says the roadmap proves the theorem "following their paper in the Annals of Mathematics from the first lemma to the last" (line 8). How to read the build adds "the route is CRST throughout" (line 67) and "Layer 4 is CRST §§2–4" (line 75).

The order itself is not the defect. The dependencies force it: each step assumes the class that the previous step produces (§6.2 and §6.4 use §5.6, §7.4 uses §6.4, §8.1 uses §7.5, §9.1 uses §8.2, and so on up to §10.1, which uses §9.5).

The smallest repair:
- Drop the CRST labels from the headings, keeping the CRST locator at each statement.
- Rewrite the three sentences so that the layers are described by their mathematics: the reduction, the toolkit, and the twelve configurations excluded in turn. The step table already lists those configurations.
- For the two main results, also cite Trotignon Theorem 6.1 (p. 17) and Theorem 4.4 (p. 13), and Cornuéjols Theorem 3.2 (p. 550).

The description's sentence "The roadmap follows the route of the paper, section by section" would change with it.

## R02 (P2) — Sixteen targets of Layers 7 and 9 are given only by a CRST number and page

An implementer cannot tell what these targets assert without the journal text, which is paywalled. The README itself says that the open arXiv version states some of them differently (21.2 and 22.5). Lines 106–110 define "a statement named only by its number and page" as a target "as printed on that page".

The bullets with no hypotheses and no conclusion:
- line 1651: 11.1 and 11.2
- line 1656: 11.4 ("the six properties listed there")
- line 2061: 17.2 and 17.3
- line 2117: 18.5 and 18.6
- line 2177: 20.2 to 20.5
- line 2180: 21.1 and 21.2
- line 2222: 22.1 and 22.2
- line 2226: 23.1

For each, the smallest repair is one of two:
- write the statement out, as the README already does for 11.3, 11.5, 17.4, 17.5, 20.1 and 23.2; or
- remove it from the target list and name it only in the route of the theorem it serves (for example "the route of 11.5 uses CRST 11.1, 11.2 and 11.4").

Either way, no target is then defined by a page of the journal.

## C01 — The description misstates where the cited classical results are taken from

The description says: "The results the paper takes from Cornuéjols and Cunningham, Chvátal and Sbihi, Olariu, and Roussel and Rubio are stated from CRST's account of them; the original papers were not consulted." The head does otherwise:
- §3.2 cites Chvátal and Sbihi's own paper by section, for the definitions, the graph H₀ and the proof of the homogeneous pair lemma.
- §3.1 takes the 2-join theorem, its blocks and its claims from Cornuéjols's survey.
- §2.3 and §4.1 take the star cutset lemma and the Roussel–Rubio lemma from Trotignon's survey.
- Olariu's lemma has a route written out in §2.3.

The sentence would read correctly as: "…are stated from Cornuéjols's survey (2-joins), Chvátal and Sbihi's paper (homogeneous pairs) and Trotignon's survey (star cutsets, the Roussel–Rubio lemma), with a route written out for Olariu's lemma; the papers of Cornuéjols and Cunningham, Olariu, and Roussel and Rubio were not consulted."

## C02 — `isBerge_compl` holds by unfolding the definition

Lean's `simp [IsBerge, and_comm]` closes the theorem (tried on a copy of the file), so as a target it asks an implementer for nothing. If it is meant as a sanity check, its docstring (`Suggested.lean`, line 60) could say so; otherwise it can stay only as the README bullet of §1.2.

## C03 — Fifteen definitions in `Suggested.lean` are used by no statement

`Subdivision`, `Appearance`, `IsStripSystemRung`, `IsStripSystem`, `IsKnotLink`, `IsKnot`, `IsRung`, `IsStrip`, `IsStep`, `IsStepConnected`, `IsLeftStar`, `IsBanister`, `IsStaircase`, `IsMaximalStaircase` and `IsStronglyMaximalStaircase` (lines 267–401) appear in no theorem of the file. The file is the acceptance test and carries only the definitions its headline statements need. I checked each of them against the README and they are correct, so this is about scope only.

Two options would work: remove them, writing the README's references to them (for example `Subdivision J H` in §5.1) as prose; or keep only those that a stated theorem uses.

## N01 — Five code-font names are declared nowhere

`IsMinimalImperfect.not_antitwins` (§2.3, line 398), `cliqueBlowUp` and `IsPerfect.cliqueBlowUp` (§2.2, lines 351–369), `IsTwoJoin` (§3.1, line 569) and `IsHomogeneousPair` (§3.2, lines 649 and 668) look like declarations of this roadmap but are not in `Suggested.lean`. Write them as proposed names in prose, or declare them.

## N02 — Suggested Check: write out the counterexample behind the correction of CRST 9.3

The correction of CRST 2.5 comes with its negative control as a Check (§4.2). The correction of CRST 9.3 (§6.1) only points to an eleven-vertex graph in another repository. Writing that graph out as a Check would let a reader confirm the correction from the README alone.

## Questions for the author

- §3.1 attributes the parity condition of a proper 2-join ("odd length at least three") to CRST, p. 53. The arXiv version asks only for length at least three, and I could not read the journal page. Is the parity condition printed there?
  - It matters for attribution only. With parity, `IsMinimalImperfect.not_isProperTwoJoin` holds for odd cycles; without it, `cycleGraph 9` has nine proper 2-joins and would be a counterexample.
  - For Berge graphs the two definitions give the same existence statement: a path side of even length at least four can be cut to its first four vertices. So the decomposition theorem is unaffected either way.

## Verified sound

| Target | Instances tried | Values computed (README side / computed side) | Result |
| --- | --- | --- | --- |
| §1.1 induced paths, holes | path 0123; `cycleGraph 4`; triangle; walk 0 2 4 1 3 0 in `(cycleGraph 5)ᶜ` | induced / not induced (0~3); triangle excluded by `4 ≤ length`; hole of length 5 | agrees |
| §1.2 Berge graphs | all labelled graphs, n = 1..6; `(cycleGraph 7)ᶜ` | Berge 1, 2, 8, 64, 1012, 30824; perfect 1, 2, 8, 64, 1012 (n ≤ 5); C7ᶜ: no odd hole in itself, not Berge | agrees |
| §1.3, §10.3 Checks | `(cycleGraph 7)ᶜ`; complete graph on ℕ | χ = 4, ω = 3; `cliqueNum` is sSup of an unbounded set, giving 0 (Clique.lean:723), χ = ⊤ | agrees |
| §1.4 minimal imperfect | infinite vertex type | not perfect ⇒ finite `s` with χ ≠ ω; then `G[s]` perfect gives χ = ω: so minimal imperfect implies finite | consistent |
| §2.1 (Trotignon L2.1, p. 5) | C5; C5 + K3; C4 | no stable set meets 5 edges; stable set meets the triangle, not perfect; {0,2} meets 4 edges | agrees |
| §2.2 blow-ups, covers | path 012, w = (1,2,1); C5, w = 1 | max clique weight 3, cover {0,2},{1},{1}; weight ≤ 2, χ = 3 | agrees |
| §2.3 (Trotignon L4.1, p. 11) | homogeneous-set route; Olariu route | both cases give star cutsets; u z x y w is an induced C5 avoiding v, each edge and nonedge checked | routes valid |
| §2.4 bipartite | `cycleGraph 6` | complement is the triangular prism, χ = ω = 3 | agrees |
| §2.5 L(K₃,₃) | L(K₃,₃) | 9 vertices, χ = ω = 3, self-complementary, 0 skew partitions, 0 proper 2-joins in G and Gᶜ, 0 proper homogeneous pairs | agrees |
| §2.6 double split | all 16 ε (m = n = 2); 144 graphs; ε = false, m = n = 1 | 2 classes (8 + 8), 14 edges, self-complementary; ≅ L(K₃,₃∖e) / double diamond; 144/144 perfect; path on 4 vertices | agrees |
| §2.6 complement claim | 5 random ε, m = 2, n = 3 | complement isomorphic to some double split graph with m = 3, n = 2 | agrees |
| §2.6 colouring route | three cases | each colouring proper with at most ω colours; a_i, b_i separated as argued | route valid |
| §2.7 basic, no decomposition | even prism (2,2,2); `cycleGraph 6` | prism ≅ L(theta(3,3,3)); both: 0 skew partitions, 0 proper 2-joins in G or Gᶜ, 0 homogeneous pairs | agrees |
| §3.1 2-joins | C4–C11; complements C4–C9; prisms (1,1,3), (2,2,4) | 0, 0, 0, 0, 4, 0, 10, 0; without parity C9: 9, C11: 22; complements 0; prisms 1 and 2 | agrees |
| §3.1 (Cornuéjols §3, pp. 550–553) | blocks; Thm 3.2; Claims 2–4; Cor 3.3 | statements match; marker paths form a hole in block S₁, so they have equal parity | agrees |
| §3.2 homogeneous pairs | 8-vertex example; H₀; C5, C7ᶜ, C9 | (A,B), (B,A) only, also in Gᶜ; H₀ perfect, self-complementary, CS pair yes, proper pair none; 0 | agrees |
| §3.3 skew partitions | path on 4; cycles 4–9 and complements; 6-vertex example; Berge graphs n = 5, 6 | one, balanced; none; ({1,2,5},{0,3,4}) unbalanced, ({4,5},{0,1,2,3}) balanced; 1010/1010 and 30702/30702 have a balanced one | agrees |
| §3.3 1.5 route | one vertex outside Aᵢ ∪ B | then A is a star in Gᶜ and Gᶜ[B] is disconnected: a star cutset of Gᶜ | route valid |
| §4.1 Roussel–Rubio (Trotignon L7.1, pp. 20–23) | 6-vertex graph, X not anticonnected; leap graph; Lean statement with X = ∅ | Berge, no outcome holds; Berge ≅ prism (1,1,3); first disjunct (odd length ⇒ an edge) | agrees |
| §4.2 corrected 2.5 | 7-vertex graph; 2.4 graph | Berge, v X-complete without neighbours on P, so arXiv 2.5 fails; the 2.4 graph contains an induced C5 | agrees |
| §4.3 3.1–3.3 | arXiv text; "≤ 4 common vertices" | statements match; H and Hᶜ both linear forests forces P4 (2(k−1) < k(k−1)/2 for k ≥ 5) | agrees |
| §5.1 subdivisions | 7-vertex subdivision of K₄; K₄ with two disjoint edges subdivided; routes | L(H) Berge, 0 skew partitions, 0 proper 2-joins; ≅ L(K₃,₃∖e); long tracks, enlarging and Dirac routes checked step by step | agrees |
| §5.2 CRST 5.7 as stated | K₃,₃; 7-vertex subdivision; K₃,₃∖e | hypothesis holds for 86/512, 92/512, 71/256; 0 sets with no outcome; outcome 6 occurs 0, 3, 1 times; "in particular" clause never fails | agrees |
| §5.2 enlargement lemma | parity, 3-connectivity, embedding | hole of length k + n ≥ 4 gives the parity; the enlarging lemma gives 3-connectivity | route valid |
| §5.4 prisms | (1,1,1); (1,2,1); 7.1–7.5 against arXiv | ≅ C6ᶜ; 7 vertices, not Berge; statements match; 7.1 by the fan lemma (Fan.lean:200) | agrees |
| §6.1 knots | arXiv definition, 9.1, 9.2, 9.4, 9.5; 8-cycle of ends; striation condition | statements match; a₁x₁a₂y₂b₁y₁b₂x₂ all edges; twist ⇔ rows agree in one column and differ in another | agrees |
| §6.2 step 3 | 9.6, 9.7 against arXiv; disconnected Berge graphs with an edge | match; 295 (n = 5), 5991 (n = 6), all with a balanced skew partition | agrees |
| §6.3–6.4 | 10.1–10.6 against arXiv; prism (2,2,4) | statements match; Berge, exactly 2 proper 2-joins (3 without parity) | agrees |
| §7.1–7.4 | 1-breaker, 11.3, 11.4, staircase definitions against arXiv; prism (1,1,3) strip | match; strip with one step, banister of length 3, 8 vertices, nothing outside | agrees |
| §9.5 | 23.1–23.5 against arXiv; tail Check | match; z has no neighbour on C other than x₀, x₁ | agrees |
| §9.3 corrected 18.3 | Y-complete edge as P′ | arXiv 18.3 would assert 1 ≡ 0; restriction to length ≥ 2 needed | agrees |
| §10.2 decomposition theorem | route; L(K₃,₃∖e); 2-join parity | F₅ → F₁₁ via 23.5; L(K₃,₃∖e): 1 skew partition, 0 balanced, 0 proper 2-joins (either parity), 0 homogeneous pairs; existence equivalent for Berge graphs | agrees |
| §10.2 step 4 remark (line 84) | L(K₃,₃∖e) against arXiv 1.3.4 | in F₁, no even prism, no 2-join, no balanced skew partition, not in F₄ | README's claim confirmed |
| §10.3 SPGT, headline Lean | `isPerfect_iff_isBerge`; `cycleGraph n` | no finiteness, IsPerfect on finsets; perfect iff n even or n ≤ 3 | agrees |
| headline `exists_iso_cycleGraph` | C5, C7ᶜ | 0 skew partitions, 0 proper 2-joins, 0 homogeneous pairs | agrees |
| R01 contents | README §4.2–§10.1 against arXiv outline paragraph | 20 one-to-one pairs, same order | finding |
| C02 | `isBerge_compl` | closed by `simp [IsBerge, and_comm]` | correction |

- Locators checked against the text: Trotignon 6 (Lemmas 2.1, 4.1, 7.1; §§3, 10, 11), Cornuéjols 5 (§3 definition, Definition 3.1, Theorem 3.2, Claims 2–4, Corollary 3.3); about 45 CRST statements compared with arXiv v1 content; journal numbers and pages not verifiable.
- Library declarations opened at the pins: Tau Ceti `IsVertexConnected` (VertexConnectivity.lean:217), `IsVertexConnected.exists_fan` (Fan.lean:200), `IsVertexConnected.induce_compl` (Preservation.lean:83); Mathlib `cliqueNum` (Clique.lean:723).
- Cross-roadmap citations resolved on main: PerfectAndChordalGraphs §2.1 `IsPerfect` (same body), §4.1 `replicate` / `IsPerfect.replicate`, §4.2 `isPerfect_compl_iff`, §4.3; GraphConnectivityAndFlows §6.9 `exists_edgeColoring_iff`; GraphColouring's scope.
- Dependency check output: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` with `lake env lean`: 22 warnings, all `declaration uses sorry`. The only section variable is `V`, and every hypothesis is in the declaration's own signature (elaborated types compared, plus `#check` of two declarations).
- One-tactic probe on a copy: `isBerge_compl` closes; `isProperHomogeneousPair_compl` and `IsMinimumImperfect.compl` do not.
- Computations: Python enumeration over all labelled graphs on at most six vertices and about 35 named graphs.
- Ownership against open pull requests: the 37 sibling checkouts and main searched for Berge graphs, star cutsets, skew partitions, 2-joins, homogeneous pairs, minimal imperfect graphs and perfect graphs; nothing shared.

Overlap check: read PerfectAndChordalGraphs, GraphColouring and HamiltonianCycles. Shared objects: `IsPerfect`, the replication lemma and the perfect graph theorem are owned by PerfectAndChordalGraphs and cited here; the strong perfect graph theorem is left to this roadmap there. GraphColouring keeps perfect graphs out of scope. Nothing is shared with HamiltonianCycles.

Source independence: 17 passages compared with 3 sources (CRST arXiv v1, Trotignon, Cornuéjols). Definitions of left-stars, banisters, 1-breakers and knots share runs of up to about 20 words with CRST v1, in hypothesis lists that admit essentially one wording; no prose shared. Largest share: CRST, about 210 of 230 page locators. Contents compared with CRST v1's outline paragraph: they follow it (R01).

Research link: the targets are CRST's decomposition theorem and strong perfect graph theorem (Chudnovsky, Robertson, Seymour and Thomas, 2006). Chudnovsky's trigraph decomposition (2006), the recognition algorithm of Chudnovsky, Cornuéjols, Liu, Seymour and Vušković (2005) and the even-pair proof (Chudnovsky and Seymour, 2009) build on them. Rests on the README's References and Trotignon §§9–11.

## Not verifiable

- The CRST journal text (Annals of Mathematics 164, 51–229): all journal statement numbers and pages, the definitions on pp. 52–54, and the forms the README attributes to the journal (2-join parity, 4.6, 5.7, 5.8, 8.5, 11.3, 12.1, 13.6, 15.5, 21.2, 22.5). Where I looked: the DOI landing page is on annals.math.princeton.edu, a host the sources service does not classify; the service refused the authors' manuscript on P. Seymour's Princeton page because its URL names no author. arXiv math/0212070v1 was read instead.
- The README's notes on the printed proofs of 5.8, 7.5, 16.1, 19.2, 24.4 and 24.7: these need the journal text.
- Chvátal–Sbihi, Graphs and Combinatorics 3 (1987): paywalled (Springer). The sections "The Results" and "The Homogeneous Pair Lemma" were not read; H₀ was recomputed instead.
- The eleven-vertex counterexample to the printed outcome 4 of CRST 9.3, which the README credits to another repository: not reproduced.
- The random-sample Checks (78578 triples in §4.1; 3000 and 800 random graphs in §10.3): not rerun.

Automatic checks set aside as false positives:
- The TeX-like subscripts flagged in §7.3 and §9.4 lie inside code spans that wrap across lines.
- "so far" on line 80 refers to the steps of the proof, not to the document's history.
- `isPerfect_compl_iff` is PerfectAndChordalGraphs's declaration, cited in the supplier contract, not a claim about this roadmap's Lean file.

## Source issues

- **Error** in CRST (arXiv math/0212070v1) at 2.5, printed p. 6: the source says the conclusion holds for any vertex set X; it should assume X anticonnected, as the proof's use of 2.2 requires; affects a stated result.
- **Error** in CRST (arXiv math/0212070v1) at 1.3, item 4, printed p. 4: the source says every graph of F₁ is a 9-vertex even prism, decomposes, or lies in F₄; it should end "or has no even prism", since L(K₃,₃∖e) meets none of these; affects a stated result.
- **Misprint** in CRST (arXiv math/0212070v1) at 18.3, printed p. 111: the source asserts the parity of every maximal subpath P′ without Y-complete interior; it should restrict to P′ of length at least two, as the proof does; affects a stated result.

## For the human reviewers

- The journal text of CRST, the source of about 210 of the README's 230 page locators, could not be read legally here. The Annals host is unclassified, and the copy on P. Seymour's page was refused because its URL names no author. The wording and contents comparisons used arXiv v1 instead.
- Chvátal–Sbihi (1987), cited in §3.2 for definitions and a proof, is paywalled and was not read.
- The README names two Apache-2.0 Lean formalizations (README lines 2414 and 2427). `forall_chromaticNumber_induce_eq_cliqueNum_iff` (`Suggested.lean`, line 425) states the same proposition as `strong_perfect_graph_theorem` in `Challenge.lean` of mahdi-jfri/StrongPerfectGraphTheorem, under different names and binders.

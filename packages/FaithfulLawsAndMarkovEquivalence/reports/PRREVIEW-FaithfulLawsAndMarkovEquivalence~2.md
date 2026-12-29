# Review of FaithfulLawsAndMarkovEquivalence (pull request #9361 at bd04b55)
**Verdict:** accepted

**Summary.** Accepted: this head repairs all eight findings of the previous review, and a full pass over every statement of the README and of `Suggested.lean` found nothing false, unsupported or unowned. There are four small corrections and three format notes, none blocking. The locators into Andersson–Madigan–Perlman, Geiger–Verma–Pearl, Frydenberg and Dawid could not be read from a legal place, and one point about the first of these is left for a human reviewer.

## C01 — `essentialGraph_isChainGraph` is the first conjunct of the characterization stated just above it

As a separate sorried theorem it asks an implementer for nothing beyond `isEssentialGraph_iff`: on a copy of `TauCetiRoadmap/FaithfulLawsAndMarkovEquivalence/Suggested.lean`, the term `((isEssentialGraph_iff _).1 ⟨G, hG, rfl⟩).1` closes it (line 456). If it is kept as the first step of the forward direction, saying so in its docstring would do; otherwise README §4.4 already carries it as a target.

## C02 — Five definitions of `Suggested.lean` are used by no stated theorem

`CIStatement.map`, `IndependenceModel.IsDMap` with the graph-level `IsIMap` and `IsDMap`, `PartiallyDirectedGraph.IsOrientation` and `IsProtectedArrow` occur in no sorried statement (the perfect-map definitions occur only in the two proved one-line equivalences). The file is the acceptance test, and a reader cannot tell which of its definitions the headline theorems depend on. Either state the result each one is for (for `IsProtectedArrow`, the one-step fact of README §4.3 that reversing `a → b` gives an acyclic Markov-equivalent digraph exactly when the arrow is unprotected; for `IsOrientation`, the membership criterion of §4.2), or leave them to the README, which defines all five.

## C03 — Two Checks restate the definition they are attached to

In §1.3 (line 180), "The empty digraph is a perfect map exactly for laws whose coordinate independence model is the full d-separation model of the empty digraph" is the definition of a perfect map with `G` empty. In §4.1 (line 580), "Two vertices lie in the same chain component exactly when they are joined by a path consisting only of lines" is the definition of a chain component. Neither can fail for a wrong definition. Checks that could: for §1.3, the empty digraph on two vertices is a perfect map of the product of two fair bits and not of two copies of one fair bit; for §4.1, in `a → b — c` the components are `{a}` and `{b, c}`, so the arrow does not merge components.

## C04 — The worked example "A partially directed diamond" names no graph

The section (line 736) asks for "a four-vertex example whose essential graph has both directed and undirected adjacencies" and then for its class, colliders and protected arrows, so an implementer must first find the example and nothing in the text can be checked. One that works: the digraph with arrows `a → b`, `a → c`, `b → c`, `d → c`. Its unshielded colliders are `(a, c, d)` and `(b, c, d)` with their swaps; its class has two members, differing in the orientation of `a — b`; its essential graph has the line `a — b` and the arrows `a → c`, `b → c`, `d → c`, each strongly protected by pattern 2 of §4.3 (through `d` for the first two, through `a` for the third). Its skeleton is a triangle with a pendant edge, so the title would change with it; a graph on the diamond skeleton would serve equally if one is named.

## N01 — Arrows and independence statements are written with `$…$` delimiters

Forty-four lines of the README (the Conventions, most Checks, §§3.2–3.4, §§4.1–4.4 and the worked examples) use `$a \to b \gets c$`, `$\{a\} \perp \{c\} | \{b\}$`, `$a \mathbin{-} b$` and the like. The house style is Unicode, with code spans where ASCII is needed: `a → b ← c`, `{a} ⊥ {c} | {b}`, `a — b`.

## N02 — In §4.4, "§1.4 for perfect elimination orderings" reads as this roadmap's own §1.4

The sentence at line 661 names PerfectAndChordalGraphs once and then writes a bare `§1.4`; this roadmap has a §1.4 of its own (products of laws). Writing `PerfectAndChordalGraphs §1.4` removes the ambiguity. The `*Needs:*` line of the section is already in the right form.

## N03 — "Forbidden flags" is used once and defined nowhere

The Scope paragraph (line 755) speaks of "forbidden flags"; the layers call the same object the induced configuration `a → b — c` with `a` and `c` nonadjacent. Use that phrase, or define "flag" in §4.4.

## Earlier findings

- R01 (`essentialGraph` with body `sorry`): repaired. The body now reads "`IsAcyclic G ∧ G.Adj a b ∧ ∀ H : Digraph V, IsAcyclic H → MarkovEquivalent G H → H.Adj a b`" for arrows, with the symmetric two-member condition for lines and five proved structure fields.
- R02 (d-separation, factorization and chain components as free parameters): repaired. `IsOpenPath`, `DSeparated`, `DagFactorizes` and `PartiallyDirectedGraph.chainComponentGraph` are definitions with bodies, and the module docstring says they "follow GraphicalModelsAndConditionalIndependence §§4.1–4.3"; compared with that roadmap's text and Lean definitions below.
- R03 (`SemiDirectedCycle`): repaired. It now has "`steps : ∀ edge ∈ vertices.zip vertices.tail, P.line.Adj edge.1 edge.2 ∨ P.arrow edge.1 edge.2`", `4 ≤ vertices.length` and `vertices.dropLast.Nodup`; the single arrow on `Fin 2` is a chain graph (proved on a copy).
- R04 (fourth strong-protection configuration): repaired. The disjunct is "`P.line.Adj a c ∧ P.line.Adj a d ∧ P.arrow c b ∧ P.arrow d b ∧ ¬P.skeleton.Adj c d`", README §4.3 lists the four patterns, and the triangle is a Check.
- R05 (product theorem at the zero law): repaired. §1.4 and the Lean theorem assume "both laws have nonzero total mass", and the zero law is a negative Check.
- R06 (reversible if and only if unprotected): repaired. §4.3 now states "Reversing just this arrow gives an acyclic Markov-equivalent digraph exactly when the arrow is unprotected".
- R07 (strongly protected implies compelled, for every partially directed graph): repaired. The sentence is gone; the step remains only inside the route of the reverse implication of §4.4, for graphs satisfying the four conditions.
- R08 (equivalent digraphs and minimal maps): repaired. The clause is gone and the last Check of §3.4 records that "minimality differs within this class".
- C01–C06, N01–N02: C01 answered by proving the three statements in place; C02 by removing the structure; C03 by moving the theorem to §3.2; C04 by locators at the claims and the two added sources; C05 and C06 by restating or removing the passages; N01 and N02 addressed.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 statements and models | 0 and 1 vertices; swap twice; contraction triple `(A,B,C)`, `(A,D,B∪C)` | disjointness forces an empty side; `swap_swap` proved; union statement is `(A, B∪D, C)`, as contraction needs | sound | none |
| 1.2 models of laws and digraphs | zero law; empty digraph; chain; collider; weak-union route | zero law: all margins 0, every statement holds; empty digraph: no two-vertex path, model is everything; first non-activated collider has a `C`-free directed path to `D` | sound | none |
| 1.3 maps and faithfulness | global property of supplier §4.4 against `IsIMap`; two fair-bit copies on one edge | both are "pairwise disjoint and d-separated ⇒ independent"; deleting the edge asserts `a ⊥ b`, false (`1/2` vs `1/4`) | sound | C03 |
| 1.4 products | `q = 0`; one-point `q`; summing over the other factor | multiplier `∑ q(y_C)²` on both sides; positive iff total mass nonzero; zero law gives everything | sound with the hypothesis | none |
| 2.1 witness subgraph | `a → d ← b`, `d → c`, `C = {c}`; collider in `C` | 4 vertices, 3 arrows; descendant path of length 0; open paths of a subgraph stay open in `G` | sound | none |
| 2.2 witness law | `k` colliders, segment bits `s₁…s_{k+1}`; overlapping descendant paths | parities `sᵢ+sᵢ₊₁` sum to `s₁+s_{k+1}`; vertices of `C` carry parities only; given all parities 0, endpoint bits equal and uniform | sound | none |
| 2.3 completeness (`dSeparated_iff_forall_factorizingLaw`) | empty side; empty `V`; complete orientation | empty side: no start vertex, both sides true; empty `V`: one configuration, law 1; complete: only trivial statements | sound | none |
| 2.4 faithful law (`exists_faithfulLaw`) | empty family of witnesses; one vertex; Meek Theorem 5 | empty product is the one-point law, faithful to the empty digraph; factors have mass 1, so 1.4 applies | sound | none |
| 3.1 skeleton, colliders | chain, fork, collider, triangle | 0, 0, 2 ordered triples, 0 | sound | none |
| 3.2 adjacency criterion | `0 → 1` on `Fin 2`; nonadjacent pair with `C = An({a,b}) \ {a,b}` | path `[0,1]` open for `C = ∅` (proved on a copy); common child in the ancestral set gives a cycle | sound | none |
| 3.3 covered arrows, reversal sequence | chain `a → b → c`; collider; one-edge difference; moral graphs of both ancestral sets | `a → b` covered, `b → c` not; non-common parent gives a lost collider or a 3-cycle; added parent `b` has neighbours `Pa(a) ∪ {a}`, a clique | sound | none |
| 3.4 characterization (`markovEquivalent_iff_skeleton_eq_and_colliders`) | three-vertex path orientations; triangle orders `a,b,c` and `c,a,b` with a law faithful to the collider | three equivalent, collider alone; first order minimal (three false independences), second not | sound | none |
| 4.1 partially directed graphs | single arrow; directed 3-cycle; `a → b — c`; arrow inside a line component | arrow on `Fin 2`: no list of 4 with 3 distinct entries; line path plus arrow gives a cycle on ≥ 3 vertices | sound | C03 |
| 4.2 essential graph (`essentialGraph_eq_iff`) | arrow; chain; collider; non-acyclic `G` | line; undirected path; two arrows; junk value has no arrows or lines, theorems assume acyclicity | sound | none |
| 4.3 protection | chain; digraph without lines against patterns 1–3; triangle with line | `b → c` protected, unprotected after first reversal; protected ⇔ pattern 1, 2 or 3 (other cases give a cycle); triangle: no pattern | sound | C02 |
| 4.4 characterization (`isEssentialGraph_iff`) | 4-cycle; tree; triangle `a → b ← c`, `a — c`; reverse elimination order with "later neighbours form a clique" | not chordal; chordal; fails condition 4; parents are later neighbours, so no new collider | sound | C01 |
| worked example, diamond | `a → b`, `a → c`, `b → c`, `d → c` | class of 2; essential graph: line `a — b`, three arrows into `c`, all pattern 2 | example exists, not named | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | GraphicalModelsAndConditionalIndependence §§1.1, 1.3, 1.4, 4.1 and 4.3 | yes | yes | chain rule has no hypotheses; intersection needs positivity, as stated |
| 1.3 | GraphicalModelsAndConditionalIndependence §§4.2 and 4.4 | yes | yes | equivalence needs acyclic `G` and total mass 1 |
| 1.4 | GraphicalModelsAndConditionalIndependence §§1.1 and 4.2 | yes | yes | |
| 2.1 | GraphicalModelsAndConditionalIndependence §§4.1 and 4.3 | yes | yes | colliders in the ancestors of `C` |
| 2.2 | GraphicalModelsAndConditionalIndependence §§4.2–4.4 | yes | yes | |
| 2.3 | GraphicalModelsAndConditionalIndependence §4.4 | yes | yes | |
| 3.1 | GraphicalModelsAndConditionalIndependence §4.1 | yes | yes | |
| 3.2 | GraphicalModelsAndConditionalIndependence §§2.1, 4.1 and 4.3 | yes | yes | moralization needs `C` disjoint from `A` and `B`; it is |
| 3.3 | GraphicalModelsAndConditionalIndependence §§2.1, 4.1 and 4.3 | yes | yes | |
| 3.4 | GraphicalModelsAndConditionalIndependence §§4.2–4.4 | yes | yes | |
| 4.4 | PerfectAndChordalGraphs §§1.1 and 1.4 | yes | yes | later neighbours form a clique, so "reverse" is right |

- Downstream use: every finite acyclic digraph has a faithful finite law, 5 clauses: acyclic → `IsAcyclic` (supplier §4.1, repeated in the file); d-separation → `DSeparated` (supplier §4.3, repeated); law and independence → pinned `TauCeti.GraphicalModel.CondIndep`; varying state spaces → `FiniteLawPackage`; faithfulness → §1.3 `IsFaithful`.
- Downstream use: Markov equivalence iff same skeleton and unshielded colliders, 4 clauses: equivalence → §3.4 `MarkovEquivalent`; skeleton → §3.1; colliders → §3.1; acyclicity → supplier §4.1.
- Downstream use: characterization of essential graphs, 6 clauses: essential graph → §4.2 `essentialGraph` (real body); chain graph → §4.1; chain components → §4.1 `chainComponentGraph`; chordal → pinned `SimpleGraph.IsChordal`; forbidden configuration → §4.4; strong protection → §4.3.
- Source locators checked against the text: Chickering Definition 2, Lemma 1, Theorem 2 (Chickering1995 lines 123, 176, 260; Lemma 2's proof at line 246 uses only the skeleton and the v-structures, so §3.4's reverse direction is not circular); Meek Theorem 5 (Meek1995 lines 234 and 798, discrete laws); Hauser–Bühlmann Definition 14, Propositions 15–16, Theorem 18 (HauserBuhlmann2012 lines 378, 403, 406, 428). 8 of 16 locators in the layers.
- Library declarations opened at the pin: `TauCeti.GraphicalModel.margin`, `CondIndep` (`TauCeti/Probability/GraphicalModel/CondIndep.lean`), `condIndep_union_iff` (`ChainRule.lean`), `condIndep_union_of_pos` (`Intersection.lean`), `SimpleGraph.IsChordal` (`TauCeti/Combinatorics/SimpleGraph/Chordal/Basic.lean`), `SimpleGraph.IsPerfectEliminationOrder`, `SimpleGraph.isChordal_iff_exists_isPerfectEliminationOrder` (`Chordal/EliminationOrder.lean`). No d-separation, recursive factorization, independence model or partially directed graph in the pinned Mathlib or Tau Ceti.
- Local definitions against the supplier's: `IsAcyclic` identical; `parents` the same set (classical decidability where the supplier takes `DecidableRel`); `IsOpenPath` and `DSeparated` equivalent to the supplier's (collider reaches `C` ⇔ collider in `ancestors G C`); `DagFactorizes` equivalent (`DependsOn` written out).
- Dependency check: `depcheck: 170 roadmaps, 1170 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the folder. No supplier gap.
- Elaboration: the file elaborates; `sorry` is the only warning (12 declarations). `#check @name` compared with the README for eleven declarations: hypotheses agree. One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded): none of the twelve closes; `essentialGraph_isChainGraph` closes from `isEssentialGraph_iff` (C01).
- Filed text: none found.

Overlap check: read GraphicalModelsAndConditionalIndependence, PerfectAndChordalGraphs, DirectedMatrixTreeAndBEST, GraphSearchStructure; nothing shared (the first places faithful laws and Markov equivalence outside its scope and owns d-separation and factorization, cited here; the second owns chordality and elimination orderings, cited here; no roadmap on main or open states essential graphs, covered arrows, unshielded colliders or independence models).

Source independence: 7 passages compared with 3 sources (Chickering, Meek, Hauser–Bühlmann), none shared beyond formulas and hypothesis lists; largest share Andersson–Madigan–Perlman, 5 of 16 locators; its text and contents could not be read, so the arrangement was not compared with it.

Research link: Layers 3–4 are the equivalence-class theory of Andersson–Madigan–Perlman (1997) that Hauser–Bühlmann (2012) extend to interventions and Chickering (1995) recasts by covered reversals; Layer 2 is the completeness and faithfulness that Meek (1995) strengthens. Rests on the three texts read and the README's citations.

Scope: mainstream mathematics — Andersson–Madigan–Perlman, Annals of Statistics 25 (1997), venue read from the publisher's page address; Hauser–Bühlmann, JMLR 13 (2012), Chickering and Meek, UAI 1995 proceedings, read at arXiv; Geiger–Verma–Pearl, Networks 20 (1990), from its DOI only. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Andersson–Madigan–Perlman (1997), Theorem 2.1, Lemmas 3.1–3.2, Propositions 4.1–4.3, Theorem 4.1: the publisher's page refused the download. Theorem 4.1 and Propositions 4.1–4.2 agree with Hauser–Bühlmann's account of them; Proposition 4.3 and Lemmas 3.1–3.2 were not checked.
- Geiger–Verma–Pearl (1990), p. 512, §3, Theorem 10 and pp. 523–525: behind the publisher's paywall.
- Frydenberg (1990), Theorem 5.6: no legal copy found.
- Dawid (1979), §§2–4: not readable; the properties it is cited for are the supplier's §§1.3–1.4, which were read.
- The four pictured configurations of Hauser–Bühlmann's Definition 14: the figure is not in the extracted text; the patterns of §4.3 were checked against the paragraph that explains them.

Automatic checks set aside as false positives: two backticked names in the supplier contracts were reported as not declared in this roadmap's Lean file; they are the supplier's own theorems on moral separation and on the equivalence of the directed Markov properties, declared in its `Suggested.lean` and listed under its heading. The last section comment of the Lean file was reported as having no declaration under it; it heads the five `#check` pins of library declarations.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of locators (Andersson–Madigan–Perlman, Annals of Statistics 1997, 5 of 16) could not be read; wording and arrangement were not compared with it, and Layers 3–4 cover the ground of its §§2–4.

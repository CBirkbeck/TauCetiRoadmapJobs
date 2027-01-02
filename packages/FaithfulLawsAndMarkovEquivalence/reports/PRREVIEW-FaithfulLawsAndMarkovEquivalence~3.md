# Review of FaithfulLawsAndMarkovEquivalence (pull request #9361 at 14ae372)
**Verdict:** accepted

**Summary.** Accepted: the one line changed since the previous review, the import of the module holding perfect elimination orderings, names the module as the pinned Tau Ceti now has it, and the file elaborates with `sorry` as its only warning. No finding, new or carried. The four small corrections and three format notes of the previous review stand unchanged, since the README did not change; none blocks. One point about Andersson–Madigan–Perlman remains for a human reviewer.

## C01 — `essentialGraph_isChainGraph` is the first conjunct of the characterization stated just above it

As a separate sorried theorem it asks an implementer for nothing beyond `isEssentialGraph_iff`: the term `((isEssentialGraph_iff _).1 ⟨G, hG, rfl⟩).1` closes it (`TauCetiRoadmap/FaithfulLawsAndMarkovEquivalence/Suggested.lean`, line 456). If it is kept as the first step of the forward direction, saying so in its docstring would do; otherwise README §4.4 already carries it as a target.

## C02 — Five definitions of `Suggested.lean` are used by no stated theorem

`CIStatement.map`, `IndependenceModel.IsDMap` with the graph-level `IsIMap` and `IsDMap`, `PartiallyDirectedGraph.IsOrientation` and `IsProtectedArrow` occur in no sorried statement, so a reader cannot tell which definitions the headline theorems depend on. Either state the result each one is for (for `IsProtectedArrow`, the one-step fact of README §4.3 that reversing `a → b` gives an acyclic Markov-equivalent digraph exactly when the arrow is unprotected; for `IsOrientation`, the membership criterion of §4.2), or leave them to the README, which defines all five.

## C03 — Two Checks restate the definition they are attached to

In §1.3 (line 180), the Check on the empty digraph is the definition of a perfect map with `G` empty; in §4.1 (line 580), the Check on chain components is the definition of a chain component. Neither can fail for a wrong definition. Checks that could: for §1.3, the empty digraph on two vertices is a perfect map of the product of two fair bits and not of two copies of one fair bit; for §4.1, in `a → b — c` the components are `{a}` and `{b, c}`, so the arrow does not merge components.

## C04 — The worked example "A partially directed diamond" names no graph

The section (line 738) asks for "a four-vertex example whose essential graph has both directed and undirected adjacencies" without giving one, so nothing in it can be checked. One that works: arrows `a → b`, `a → c`, `b → c`, `d → c`. Its class has two members, differing in the orientation of `a — b`; its essential graph has the line `a — b` and the arrows `a → c`, `b → c`, `d → c`, each strongly protected by pattern 2 of §4.3. Its skeleton is a triangle with a pendant edge, so the title would change with it; a graph on the diamond skeleton would serve equally if one is named.

## N01 — Arrows and independence statements are written with `$…$` delimiters

Forty-four lines of the README use `$a \to b \gets c$`, `$\{a\} \perp \{c\} | \{b\}$` and the like. The house style is Unicode, with code spans where ASCII is needed: `a → b ← c`, `{a} ⊥ {c} | {b}`, `a — b`.

## N02 — In §4.4, "§1.4 for perfect elimination orderings" reads as this roadmap's own §1.4

The sentence at line 661 names PerfectAndChordalGraphs once and then writes a bare `§1.4`; this roadmap has a §1.4 of its own. Writing `PerfectAndChordalGraphs §1.4` removes the ambiguity.

## N03 — "Forbidden flags" is used once and defined nowhere

The Scope paragraph (line 755) speaks of "forbidden flags"; the layers call the same object the induced configuration `a → b — c` with `a` and `c` nonadjacent. Use that phrase, or define "flag" in §4.4.

## Previous findings

- none: the previous report, of `bd04b55`, had no finding (its R01–R08 under "Earlier findings" were all repaired at that head, and the passages they concern are unchanged). Its C01–C04 and N01–N03 are not repaired and are written again above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.4 chordality of chain components, through the import `TauCeti.Combinatorics.SimpleGraph.Chordal.Elimination.Order` | path `a — b — c`, order `a, b, c`; 4-cycle, any order | path: later neighbours `{b}`, `{c}`, `∅`, all cliques, chordal; 4-cycle: first vertex has two nonadjacent later neighbours, no ordering, not chordal | sound; pinned `isChordal_iff_exists_isPerfectEliminationOrder` agrees | none |

The rows for the other statements stand as in the previous review, of `bd04b55`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | PerfectAndChordalGraphs §§1.1 and 1.4 | yes | yes | on main; §1.4 is "Perfect elimination orderings"; the only section the changed import bears on |

- Changed passage: one import line of `Suggested.lean`; the old module `TauCeti.Combinatorics.SimpleGraph.Chordal.EliminationOrder` is absent at the pin, the new `…Chordal.Elimination.Order` is present.
- Library declarations opened at the pin, in `TauCeti/Combinatorics/SimpleGraph/Chordal/Elimination/Order.lean`: `SimpleGraph.IsPerfectEliminationOrder` (later neighbours form a clique), `SimpleGraph.IsChordal.exists_isPerfectEliminationOrder`, `SimpleGraph.isChordal_iff_exists_isPerfectEliminationOrder` (both `[Finite V]`); the README's supplier contract names the third, which exists.
- Elaboration: the file elaborates; `sorry` the only warning (12 declarations); the five `#check` pins resolve.
- Dependency check: `depcheck: 158 roadmaps, 1110 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No supplier gap. No change outside the folder against the merge base. No fingerprint change.
- Pull request's text: read against the head; no sentence contradicted (the import line is not described and need not be).
- Seeded sample and source locators: no sampled section falls in the changed passage; not re-checked.
- Filed text: none found.

Overlap check: read GraphicalModelsAndConditionalIndependence, PerfectAndChordalGraphs, DirectedMatrixTreeAndBEST, GraphSearchStructure; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only — 1 passage (an import line) compared with 0 sources, nothing to share; largest share Andersson–Madigan–Perlman, 5 of 16 locators; its text and contents could not be read, so the arrangement was not compared with it (no layer added, removed or reordered).

Research link: Layers 3–4 are the equivalence-class theory of Andersson–Madigan–Perlman (1997) that Hauser–Bühlmann (2012) extend to interventions and Chickering (1995) recasts by covered reversals; Layer 2 is the completeness and faithfulness that Meek (1995) strengthens. Rests on the three texts read and the README's citations.

Scope: mainstream mathematics — Andersson–Madigan–Perlman, Annals of Statistics 25 (1997), venue read from the publisher's page address; Hauser–Bühlmann, JMLR 13 (2012), Chickering and Meek, UAI 1995 proceedings, read at arXiv; Geiger–Verma–Pearl, Networks 20 (1990), from its DOI only. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Andersson–Madigan–Perlman (1997), Geiger–Verma–Pearl (1990), Frydenberg (1990), Dawid (1979): not readable from a legal place, as in the previous review; the change touches none of their locators.

Automatic checks set aside as false positives: two backticked names in the supplier contracts were reported as not declared in this roadmap's Lean file; they are the supplier's own theorems on moral separation and on the equivalence of the directed Markov properties, listed under its heading. The last section comment of the Lean file was reported as having no declaration under it; it heads the five `#check` pins of library declarations.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of locators (Andersson–Madigan–Perlman, Annals of Statistics 1997, 5 of 16) could not be read; wording and arrangement were not compared with it, and Layers 3–4 cover the ground of its §§2–4.

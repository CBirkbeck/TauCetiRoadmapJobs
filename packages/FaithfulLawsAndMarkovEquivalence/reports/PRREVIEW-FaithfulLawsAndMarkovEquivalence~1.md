# Review of FaithfulLawsAndMarkovEquivalence (pull request #9361 at 655e7f2)
**Verdict:** needs changes

**Summary.** Changes are needed: eight findings, all in the mathematics. In `Suggested.lean` the essential graph is a definition whose body is `sorry`, d-separation, recursive factorization and the chain-component graph are arbitrary parameters (so the headline theorems are false as stated), the semi-directed cycle and the fourth strong-protection configuration are not the intended objects, and the product theorem lacks a nonzero-mass hypothesis; in the README three sentences of §§3.4 and 4.3 are false, each with a three-vertex counterexample. There are six small corrections and two format notes, none blocking. The locators could not be checked against the cited texts (none was readable from a legal place), and one point is left for a human reviewer.

## R01 (P1) — `essentialGraph` is a definition whose body is `sorry`, and three stated theorems are about it

An implementer cannot prove anything about a definition with no content, and a later choice of body can make `essentialGraph_eq_iff`, `isEssentialGraph_iff` and `essentialGraph_isChainGraph` true or false at will. `TauCetiRoadmap/FaithfulLawsAndMarkovEquivalence/Suggested.lean`, line 375, reads `def essentialGraph (G : Digraph V) : PartiallyDirectedGraph V := by sorry`; its elaborated type takes no separation notion at all, although README §4.2 defines the essential graph through the Markov-equivalence class.

The definition of §4.2 has a real body once Markov equivalence is fixed (R02): `arrow a b` holds when `G.Adj a b` and every acyclic `H` Markov equivalent to `G` has `H.Adj a b`; `line.Adj a b` holds when `a`, `b` are adjacent in the skeleton of `G` and the class contains both orientations. Write that body, with the three structure proofs, or name the three theorems in the module docstring as not statable and state nothing about `essentialGraph`.

## R02 (P1) — d-separation, recursive factorization and the chain-component graph are universally quantified parameters, so the headline theorems are false as stated

`DSeparated` is a section variable of type `Digraph V → Finset V → Finset V → Finset V → Prop` (line 53), `DagFactorizes` is a binder of `exists_witnessLaw` and `dSeparated_iff_forall_factorizingLaw` (lines 217 and 231), and `chainComponentGraph` is a binder of `isEssentialGraph_iff` (line 409). Each theorem therefore claims its conclusion for every predicate of that type. Instances, the first elaborated on a copy of the file:

- `skeleton_adj_iff_separatingSets_eq_empty` with `DSeparated := fun _ _ _ _ => True` and `G` the arrow `0 → 1` on `Fin 2`: the left side holds, and `∅ ∈ separatingSets … G 0 1`, so the right side fails.
- `exists_witnessLaw` with `DSeparated := fun _ _ _ _ => False` and `DagFactorizes := fun _ _ => False`: the hypotheses hold for every acyclic `G`, and no package satisfies `DagFactorizes G P.law`.
- `markovEquivalent_iff_skeleton_eq_and_colliders` with the constant-true predicate: any two digraphs are "equivalent", whatever their skeletons.
- `isEssentialGraph_iff`: the left side does not depend on `chainComponentGraph`, the right side does (take it constantly `⊥`, then constantly a 4-cycle on four vertices).
- `essentialGraph_eq_iff`: the left side does not mention `DSeparated`, the right side does.

The module docstring calls these parameters "supplier slots", but a parameter does not tie the statement to GraphicalModelsAndConditionalIndependence §§4.2–4.3; the pinned Tau Ceti has `margin`, `CondIndep` and the undirected Markov properties under `TauCeti/Probability/GraphicalModel/` and no d-separation or recursive factorization. Two repairs keep the statements honest. Either give the file real definitions in its own namespace, as written in the supplier's §§4.2–4.3 (open paths with colliders in the ancestors of `C`, `DSeparated`, `DagFactorizes` by kernels), which are short and on native carriers, and state the theorems against them; or say in the module docstring which headline theorems are not statable at the pins and that the missing carriers are `DSeparated` and `DagFactorizes`, and state nothing in their place. The chain-component graph needs no supplier: it is the graph induced by `P.line` on the vertices reachable from `v` through lines, so `isEssentialGraph_iff` can define it instead of quantifying over it.

## R03 (P1) — `SemiDirectedCycle` accepts any closed list that contains an arrow somewhere, so no graph with an arrow is a chain graph

`PartiallyDirectedGraph.SemiDirectedCycle` (line 360) asks for a list of length at least 3 whose first and last entries agree and for two of its entries joined by an arrow; nothing relates consecutive entries. For the single arrow `0 → 1` on `Fin 2` the list `[0, 1, 0]` is such a "cycle" (elaborated on a copy of the file), so `IsChainGraph` fails for it. Consequences: `essentialGraph_isChainGraph` is false for the collider `a → b ← c`, whose essential graph has two arrows by the Check of README §4.2, and condition 1 of `IsEssentialGraphCharacterization` fails for every graph with an arrow, so `isEssentialGraph_iff` is false for the same collider.

Repair: require that each consecutive pair `(x, y)` of the list satisfies `P.line.Adj x y ∨ P.arrow x y`, that at least one consecutive pair satisfies `P.arrow x y`, and that the vertices other than the repeated endpoint are distinct, which is the definition README §4.1 describes.

## R04 (P1) — The fourth strong-protection configuration in `Suggested.lean` is not the one of the literature, and with it the characterization of essential graphs is false

The fourth disjunct of `PartiallyDirectedGraph.IsStronglyProtected` (line 395) is `∃ c d, c ≠ d ∧ P.line.Adj c d ∧ P.arrow c b ∧ P.arrow d b`; it does not mention `a`. The configuration (d) for an arrow `a → b` has two distinct vertices `c₁`, `c₂` with lines `a — c₁`, `a — c₂`, arrows `c₁ → b`, `c₂ → b`, and `c₁`, `c₂` nonadjacent (Hauser–Bühlmann, JMLR 13 (2012), Definition 14, which reproduces the definition of Andersson–Madigan–Perlman, with the explanation that one of the two lines at `a` points away from `a` in every member of the class).

Counterexample to `isEssentialGraph_iff` with the file's disjunct, and with the chain graph and the components read as the README defines them: `P` on `{a, b, c}` with arrows `a → b`, `c → b` and the line `a — c`. It has no semi-directed cycle, its only nontrivial component `{a, c}` is chordal, no line meets `b` so no configuration `x → y — z` occurs, and both arrows satisfy the fourth disjunct with `(c, d) = (a, c)`. But every acyclic orientation of a triangle is Markov equivalent to every other (Check of README §3.4), so the essential graph on this skeleton is the undirected triangle, not `P`. Under the correct (d) neither arrow of `P` is strongly protected.

Repair: replace the fourth disjunct by `∃ c d, c ≠ d ∧ P.line.Adj a c ∧ P.line.Adj a d ∧ P.arrow c b ∧ P.arrow d b ∧ ¬P.skeleton.Adj c d`. README §4.3 asks that the four configurations be stated "explicitly as adjacency and nonadjacency conditions" and does not state them; writing the four there (c → a → b with c, b nonadjacent; a → b ← c with a, c nonadjacent; a → c → b; and (d) as above) would give the Lean statement something to agree with. The triangle above is a natural negative Check.

## R05 (P2) — The product theorem for independence models fails when a factor is the zero law

README §1.4 states, for laws `p` and `q` (arbitrary functions to `ℝ≥0` by the Conventions), that a statement holds in `prodLaw p q` if and only if it holds in both factors, and `lawIndependenceModel_prodLaw` (line 174) states the equality of models with no hypothesis. With `q = 0` the product is the zero law, every margin vanishes and every statement holds in it (elaborated on a copy of the file, for `V = Fin 2`), while `lawIndependenceModel p ∩ lawIndependenceModel 0 = lawIndependenceModel p`, which is not everything when `p` is two copies of one fair bit. The Check "If one factor violates a statement and the other satisfies it, their product violates it" fails on the same pair.

The route the README gives shows the hypothesis: summing the product identity over the other factor multiplies the identity for `p` by `∑ over y_C of (margin of q on C)²`, which is nonzero exactly when `q ≠ 0`. Repair: assume in §1.4, in its Check and in the Lean theorem that both laws have nonzero total mass (or are probability laws), and keep the zero law as a negative Check.

## R06 (P2) — "An arrow is reversible within its Markov-equivalence class if and only if it is unprotected" is false for the notion of reversible that §4.2 defines

README §4.2 calls an arrow reversible when it does not have the same orientation in every member of the class, and §4.3 (line 611) then asserts the equivalence with being unprotected in `G`. On the chain `a → b → c` the arrow `b → c` is protected, since `parents G b = {a}` and `parents G c \ {b} = ∅`, yet the class contains `a ← b ← c`, where it is reversed: it is reversible. The next clause of the same sentence (compelled if and only if protected in every member) is the correct class-level statement and contradicts this one on that example.

Repair: state the one-step fact, "reversing `a → b` in `G` gives an acyclic digraph Markov equivalent to `G` if and only if `a → b` is unprotected in `G`", which is what the covered-arrow theory of §3.3 proves.

## R07 (P2) — "Every strongly protected arrow is compelled in every acyclic orientation" is false for a general partially directed graph

README §4.3 (line 622) asserts this without restricting the graph. Take `P` to be the chain `c → a → b` with no lines. The arrow `a → b` is strongly protected by the first configuration (`c → a`, with `c` and `b` nonadjacent), `P` is its own unique acyclic orientation, and `a → b` is not compelled there: the class of the chain contains `c ← a ← b`. The claim also contradicts two neighbouring sentences on this example (strong protection agrees with protection in an acyclic digraph; compelled means protected in every member).

What the reverse implication of §4.4 uses is the statement for graphs satisfying the other three conditions of the characterization. Repair: restrict the sentence to those graphs ("if `P` is a chain graph with chordal components and no induced `a → b — c`, and every arrow of `P` is strongly protected, then every arrow of `P` is compelled in the class of each orientation obtained from perfect elimination orderings"), or drop it in favour of the step already listed in the route of §4.4.

## R08 (P2) — Markov-equivalent digraphs need not be minimal independence maps of the same laws

README §3.4 (line 512) says "Markov-equivalent digraphs have the same minimal independence maps among acyclic digraphs". Read as "for every law `p`, `G` is a minimal independence map of `p` if and only if `H` is", with minimality as §1.3 defines it (no single arrow can be deleted), it is false. Let `p` be faithful to the collider `a → b ← c`, so its only nontrivial independence is `{a} ⊥ {c} | ∅`. Let `G` have arrows `a → b`, `b → c`, `a → c` and `H` have `a → b`, `c → b`, `c → a`; both are acyclic orientations of the triangle, hence Markov equivalent. Deleting an arrow of `G` leaves the chain `a → b → c` (which asserts `{a} ⊥ {c} | {b}`), the collider at `c` (`{a} ⊥ {b} | ∅`) or the fork at `a` (`{b} ⊥ {c} | {a}`), none valid in `p`: `G` is minimal. Deleting `c → a` from `H` leaves `a → b ← c`, an independence map of `p`: `H` is not minimal.

Repair: replace the clause by what item 5 of the same section gives, that Markov-equivalent digraphs are independence maps of exactly the same probability laws, and, if wanted, record the example above as a Check that minimality is not an invariant of the class.

## C01 — Three sorried theorems close with one library lemma and ask an implementer for nothing

On a copy of the file, `IndependenceModel.isPerfectMap_iff_isIMap_and_isDMap` closes with `exact Set.Subset.antisymm_iff`, `isPerfectMap_iff_isFaithful` with `exact eq_comm`, and `isUnshieldedCollider_symm` with one `simp only [IsUnshieldedCollider, ne_comm, SimpleGraph.adj_comm]` followed by `tauto`; `CIStatement.swap_swap` is already proved by `rfl`. If they are kept as sanity checks of the definitions, prove them in place of `sorry` or mark them as such; otherwise they belong in the README's API lists, where §§1.1, 1.3 and 3.1 already state them.

## C02 — `WitnessSubgraph` carries none of the data of §2.1 and no theorem uses it

The structure (line 202) holds a subgraph, its acyclicity and one vertex in each of `A` and `B`; the open path, its minimality and the descendant paths, which are the content of README §2.1, are absent, and its docstring says a later development "determines the concrete path and openness fields". A structure whose defining fields are to be added later is a placeholder. Either give it the path fields once d-separation is fixed (R02), or remove it and leave the construction to the README, which names it `witnessSubgraph G a b C` (a different name).

## C03 — The minimal-independence-map theorem of §1.3 needs the separating set of §3.2, which its `*Needs:*` line does not list

"A faithful acyclic digraph is a minimal independence map" requires, after deleting an arrow `a → b`, a set that d-separates the now nonadjacent `a` and `b`; that is the reverse direction of the adjacency criterion of §3.2. §3.2 needs only §3.1 and the supplier, so listing §§3.1–3.2 on the `*Needs:*` line of §1.3 creates no cycle; alternatively move the statement to §3.2.

## C04 — No statement in the layers carries a locator, and two headline results have no source in the list that states them

The locators stand only in the References, in bulk ("Lemmas 3.1–3.2 for reversible arrows and reversal sequences"), so a reader cannot tell which claim rests on which result. Two cases matter most. The covered arrow of §3.3 and the transformation theorem are Chickering's: "A Transformational Characterization of Equivalent Bayesian Network Structures", UAI 1995, arXiv:1302.4938, Definition 2 (the equation `parents G b = insert a (parents G a)`), Lemma 1 (a single reversal preserves equivalence exactly for covered arrows) and Theorem 2 (the sequence of covered reversals); I read these there. The existence of a faithful law on finite state spaces (§2.4) is stated as Theorem 5 of Meek, "Strong completeness and faithfulness in Bayesian networks", UAI 1995, arXiv:1302.4973. Put each locator in parentheses at its claim, and add these two sources if the cited ones do not state the results in this form.

## C05 — Four API bullets are not statements

In §2.1, "Segments between successive colliders can be replaced by directed paths without introducing new open paths relevant to the chosen endpoints" and "The independence model of `G` is contained in the independence model forced by the recursive basis of the witness subgraph" (the term "recursive basis" is defined nowhere in the roadmap or its supplier; if the containment of d-separation models under passage to a subgraph is meant, say that); in §3.1, "reversing either incident arrow destroys that collider unless another required equality is impossible by distinctness"; in §3.3, "Coveredness is preserved in the precise form needed after a preceding covered reversal". An implementer cannot tell what to prove. State each with its hypotheses and conclusion, or drop it.

## C06 — Three sections leave a choice of route or of representation open

§1.2 ("Choose one route": open paths or moralization), §3.2 (topological order with the local Markov property, or moralization with an ancestral set) and §3.1 (unshielded colliders as a quotient or as a symmetric set of triples: "Choose one representation"). The `*Needs:*` lines then list the inputs of both routes, so the section is scheduled behind sections one route does not use. Fix one in each case; `Suggested.lean` already takes the predicate on ordered triples for §3.1.

## N01 — Form of `Suggested.lean`

The file elaborates, with three linter warnings besides `sorry`: an unused `[Fintype V]` in `CIStatement.swap_swap` and unused binder names in the `symm` and `loopless` fields of `skeleton` (lines 263–264). `letI` occurs inside the statements of `exists_witnessLaw`, `dSeparated_iff_forall_factorizingLaw` and `FaithfulLawPackage.faithful`; instance-implicit binders or `@`-application read better. Fifteen theorems have no docstring. The docstrings speak of "eventual declarations" and an "eventual spelling", which is process wording.

## N02 — Names in code font that the Lean file does not declare

`witnessSubgraph G a b C` (§2.1), `G.IsMinimalIMap p` (§1.3) and `G.unshieldedColliders` (§3.1) are declared nowhere, and `G.skeleton`, `G.MarkovEquivalent H`, `G.IsIMap p`, `p.IsFaithful G` are written with dot notation the file's namespace does not give. Say that the first three are proposed names. The Summary's sentence that the roadmap "does not redefine any of those notions" also sits oddly beside the file's own `IsAcyclic` and `parents`; a clause saying they repeat the supplier's §4.1 definitions to make the statements writable would do.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `CIStatement`, swap, transport | `V` with 0, 1 vertices; swap twice | disjointness forces an empty side; `swap_swap` is `rfl` | sound | C01 |
| 1.2 models of laws and digraphs | zero law; chain; collider; empty digraph | zero law satisfies every statement (all margins 0); Checks agree with supplier §4.3 Checks | sound | none |
| 1.3 maps, faithfulness, minimal maps | deletion of one arrow from a perfect map | needs a separator of the deleted pair (§3.2) | sound; needs incomplete | C03 |
| 1.4 product laws | `q = 0`; one-point `q` | product model = everything; `model p ∩ model 0 = model p` | false without nonzero mass | R05 |
| 2.1 minimal open paths | `a → d ← b`, `d → c`, `C = {c}`; collider-free path | subgraph has 4 vertices, 3 arrows; no descendant path | sound; four bullets not statements | C05, C02 |
| 2.2 witness laws | `a → b`; collider with parity; segments between colliders | `a ⊕ b` = sum of collider values, so dependent given `C` | sound in README; Lean false for arbitrary predicates | R02 |
| 2.3 completeness | `DSeparated := False`, `DagFactorizes := False` | hypothesis true, conclusion false | Lean false as stated | R02 |
| 2.4 faithful law | one vertex; empty family of witnesses | all statements trivial; one-point law faithful | sound in README; Lean over arbitrary `DSeparated` | R02 |
| 3.1 skeleton, unshielded colliders | chain, fork, collider, triangle | 0, 0, 1, 0 colliders | sound | C01, C05 |
| 3.2 adjacency criterion | `0 → 1` on `Fin 2`, constant-true predicate | adjacent, yet `∅ ∈ separatingSets` | Lean false as stated | R02 |
| 3.3 covered arrows | `a → b → c`; collider; one-edge difference | `a → b` covered, `b → c` not; collider arrows not covered; one-edge claim verified by cases | sound | C04 |
| 3.4 characterization; minimal maps | triangle orientations `G`, `H`; `p` faithful to collider | `G` minimal, `H` not | sentence on minimal maps false | R08 |
| 4.1 partially directed graphs | single arrow, list `[0,1,0]` | Lean "cycle" exists; README definition excludes it | Lean definition wrong | R03 |
| 4.2 essential graph | two-vertex arrow; chain; collider | line; undirected path; two arrows | README sound; Lean body `sorry` | R01 |
| 4.3 protection | chain `a → b → c`; `P = c → a → b` | `b → c` protected and reversible; `a → b` strongly protected, not compelled | two sentences false | R06, R07 |
| 4.4 characterization | `P`: `a → b`, `c → b`, `a — c`; 4-cycle; star with elimination order | `P` passes the Lean conditions, is not essential; reverse elimination order gives no collider on the star | Lean false; README conditions sound | R04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | GraphicalModelsAndConditionalIndependence §§1.1, 1.3, 1.4, 2.1, 4.1, 4.3 | yes | yes | 2.1 and 4.3 only on the moralization route (C06) |
| 1.3 | GraphicalModelsAndConditionalIndependence §§4.2, 4.4 | yes | yes | global property is stated for pairwise disjoint sets, as here |
| 1.4 | GraphicalModelsAndConditionalIndependence §§1.1, 4.2 | yes | yes | |
| 2.1 | GraphicalModelsAndConditionalIndependence §§4.1, 4.3 | yes | yes | colliders in the ancestors of `C`, as used |
| 2.2 | GraphicalModelsAndConditionalIndependence §§4.2–4.4 | yes | yes | |
| 2.3 | GraphicalModelsAndConditionalIndependence §4.4 | yes | yes | needs acyclic `G` and total mass 1, both present |
| 3.1 | GraphicalModelsAndConditionalIndependence §4.1 | yes | yes | |
| 3.2 | GraphicalModelsAndConditionalIndependence §§4.1, 4.3, 4.4 | yes | yes | |
| 3.3 | GraphicalModelsAndConditionalIndependence §4.1 | yes | yes | linear order with parents first |
| 3.4 | GraphicalModelsAndConditionalIndependence §§4.2–4.4 | yes | yes | |
| 4.4 | PerfectAndChordalGraphs §§1.1, 1.4 | yes | yes | ordering convention: later neighbours form a clique |

- Downstream use: every finite acyclic digraph has a faithful finite law, 5 clauses: acyclic → supplier §4.1; d-separation → supplier §4.3 (in Lean a free parameter, R02); law and conditional independence → pinned `TauCeti.GraphicalModel.CondIndep`; varying state spaces → `FiniteLawPackage`; faithfulness → §1.3.
- Downstream use: Markov equivalence iff same skeleton and unshielded colliders, 4 clauses: equivalence → §3.4 via d-separation (R02); skeleton → §3.1; colliders → §3.1; acyclicity → supplier §4.1.
- Downstream use: characterization of essential graphs, 6 clauses: essential graph → §4.2 (Lean `sorry`, R01); chain graph → §4.1 (Lean wrong, R03); chain components → §4.1 (Lean free parameter, R02); chordal → pinned `SimpleGraph.IsChordal`; forbidden configuration → §4.4; strong protection → §4.3 names four configurations and states none (R04).
- Source locators checked against the cited texts: 0 of 12 (none readable). Checked instead against three open texts: Chickering arXiv:1302.4938 Definition 2, Lemma 1, Theorem 2; Hauser–Bühlmann arXiv:1104.2808 Definition 14, Propositions 15–16, Theorem 18 (given there as Propositions 4.1, 4.2 and Theorem 4.1 of Andersson–Madigan–Perlman); Meek arXiv:1302.4973 Theorem 5.
- Library declarations opened at the pin: `TauCeti.GraphicalModel.CondIndep` and `margin` (`TauCeti/Probability/GraphicalModel/CondIndep.lean`), `condIndep_union_iff` (`ChainRule.lean`), `condIndep_union_of_pos` (`Intersection.lean`), `SimpleGraph.isChordal_iff_exists_isPerfectEliminationOrder` (`TauCeti/Combinatorics/SimpleGraph/Chordal/EliminationOrder.lean`); no `DSeparated`, `DagFactorizes` or directed Markov property at the pin.
- Cross-roadmap citations resolved: 11 `*Needs:*` citations of 2 roadmaps on main, all found (table above).
- Dependency check: `depcheck: 169 roadmaps, 951 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the folder.
- Elaboration: the file elaborates; warnings are `sorry` and the three linter warnings of N01. Probes on a copy: three counterexamples (R02, R03, R05) and three one-tactic closures (C01) elaborate without error; `#check @name` compared for `essentialGraph`, `essentialGraph_eq_iff`, `isEssentialGraph_iff`, `exists_witnessLaw`, `lawIndependenceModel_prodLaw`.
- Filed text: none found.

Overlap check: read GraphicalModelsAndConditionalIndependence, PerfectAndChordalGraphs, DirectedMatrixTreeAndBEST, MeanFieldAndBeliefPropagation; nothing shared (the first places faithful laws and Markov equivalence outside its scope; the second owns chordality and elimination orderings, cited here; no roadmap on main or open states essential graphs, covered arrows or independence models).

Source independence: 6 passages compared with 3 sources (the three open texts above, not the cited ones), none shared; largest share Andersson–Madigan–Perlman, 7 of 12 locators; its contents could not be read, so the arrangement was not compared with it.

Research link: Layers 3–4 are the equivalence-class theory that Hauser–Bühlmann (2012) extend to interventions and Chickering (1995) recasts by covered reversals; Layer 2 is the completeness and faithfulness that Meek (1995) strengthens. Rests on the three texts read, not on the README.

Scope: mainstream mathematics — headline targets in Andersson–Madigan–Perlman, Annals of Statistics 25 (1997), and Geiger–Verma–Pearl, Networks 20 (1990), venues confirmed from the DOI landing pages (Project Euclid, Wiley); Frydenberg, Scand. J. Statist. 17 (1990), venue not confirmed from the source. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Andersson–Madigan–Perlman (1997), Theorem 2.1, Lemmas 3.1–3.2, Propositions 4.1–4.3, Theorem 4.1: the publisher's open page refused automated download; statements checked only through Hauser–Bühlmann's account of them.
- Geiger–Verma–Pearl (1990), p. 512, §3, Theorem 10 and pp. 523–525: behind the publisher's paywall.
- Frydenberg (1990), Theorem 5.6: no legal copy found.
- Dawid (1979), Kiiveri–Speed–Carlin (1984), Lauritzen–Dawid–Larsen–Leimer (1990): cited only through the supplier; not fetched.
- Whether "covered" is a term of any cited source: could not be checked for the same reason (C04 names the source I read that uses it).

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of locators (Andersson–Madigan–Perlman, Annals of Statistics 1997, 7 of 12) could not be read; wording and arrangement were not compared with it, and Layers 3–4 cover the ground of its §§2–4.

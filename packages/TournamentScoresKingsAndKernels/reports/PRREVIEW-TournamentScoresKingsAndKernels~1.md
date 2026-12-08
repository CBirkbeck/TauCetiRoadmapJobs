# Review of TournamentScoresKingsAndKernels (pull request #4765 at 53f6cf1)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, route and Check was recomputed (degenerate cases by hand, and every count and literal statement in the Checks by an independent exhaustive enumeration), the Lean file elaborates with `sorry` as its only warning, and the supply runs downward only. There is one small correction (the attribution of the two forms of Richardson's theorem in 4.3) and one format note, neither blocking. Two of the four sources (Moon and Diestel) could not be read here, so their locators and the wording of the route of 3.1 are unchecked; that, the reuse question against PaperLib and the scope are left to the human reviewers.

## C01 — The survey states Richardson's theorem in the same stronger form as Kostochka, Luo and Shan, and 4.3 does not say that its own route gives that form

In 4.3 (README line 375) Richardson's theorem is cited "as stated in the survey of Erdős, Győri, Mezei, Salia and Tyomkyn, §3.2, p. 5, and by Kostochka, Luo and Shan, Theorem 1, p. 2, in the stronger form that every induced subdigraph has a kernel". The survey at §3.2, p. 5, also states the kernel-perfect form (no directed odd cycle implies every induced subdigraph has a kernel), so both sources give the stronger statement and the target is the weaker one. A reader comparing with either source will ask whether the roadmap narrowed the theorem.

It did not in substance: step 1 of the route shows the hypothesis passes to `D.induce S`, so the target applied to each induced subdigraph is the kernel-perfect form. The smallest change is to say so: attribute the kernel-perfect form to both sources, and add one sentence after the statement that, by step 1, every induced subdigraph of such a digraph has a kernel as well.

## N01 — Step 2 of the route of 1.3 is the bullet of HamiltonianCycles 5.3

Step 2 of the route of 1.3 (a tournament is strongly connected iff every nonempty proper set has an arc leaving it) is the characterisation HamiltonianCycles states as a bullet of 5.3 with the same Moon locator. The Scope section says this; a pointer "(HamiltonianCycles 5.3)" at the step itself, and in the `*Needs:*` line of 1.3 as an alternative input, would let an implementer find it without reading the Scope.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `score`, counting identity | transitive and cyclic triangle; one vertex with a loop | scores (2,1,0) and (1,1,1); loop gives score 1, `IsTournament` fails there | holds | none |
| 1.2 Landau, sorted form | n = 0…6, all labelled tournaments; s = (3,0,0) | realised sorted score vectors 1,1,1,2,4,9,22 = vectors passing the condition; (3,0,0): 3≥0, 3≥1, 3=3 but not a score vector | holds; monotone needed | none |
| 1.2 route, subset form from Hakimi | every d with values ≤ n+2, n ≤ 4; d v ≥ n | both sides agree on all d; complement of {v} sums to ≤ binom(n,2) − n < binom(n−1,2) | holds; matches pinned statement (sum = number of edges, internal edges ≤ sum over S) | none |
| 1.3 strong iff strict prefix sums | all tournaments n ≤ 6; n = 0, 1; transitive listed (2,1,0) | criterion = strong connectivity in all 2^15 cases at n = 6; strong counts 1,1,0,2,24,544,22320; unsorted listing gives 2>0, 3>1 though not strong | holds; ordering needed | none |
| 2.1 `IsKing` | cyclic and transitive triangle; one vertex; ℕ with i → j iff j < i | 3 kings; 1 king; vacuous king; no king | matches README Checks | none |
| 2.2 largest score is a king | all tournaments n ≤ 6; 4-vertex example of the Check | no failure; scores (2,2,1,1), vertex 3 of score 1 is a king | holds | none |
| 2.3 three kings | all tournaments n ≤ 6 without a source; empty type; n = 1, 2 | no failure; empty: 0 kings; n = 1, 2: hypothesis fails (no loops; one vertex has no in-arc) | holds; nonemptiness needed | none |
| 2.4 one king iff a vertex beats all; never two | all tournaments n ≤ 6; empty; n = 1 | n=4: 32/32; n=5: 320, 520, 120, 64; n=6: 6144, 11600, 7920, 5424, 1680; empty: 0 ≠ 1 and no vertex; n=1: both sides true | holds | none |
| 3.1 Gallai–Milgram, list form | all digraphs with loops n ≤ 3; empty type; 4-cycle; tournament | no failure; P = R = []; [[0,1],[2,3]] with 0, 2 independent; ≤ 1 path on a tournament | holds; route steps 2–4 checked case by case (ends shrink in each of the three cases) | none |
| 4.1 `IsKernel`, `IsQuasiKernel` | 3-cycle; 4-cycle; singleton in a tournament | 3-cycle: no kernel, each {v} a quasi-kernel; 4-cycle: {0,2}, {1,3}; `IsQuasiKernel T {v} ↔ IsKing T v` proved by `simp` | orientation agrees with the survey (out-neighbourhood) and Kostochka–Luo–Shan (distance from K) | none |
| 4.2 two-colouring | all digraphs with loops n ≤ 4; empty type; one vertex; transitive triangle | 115 strongly connected with only even closed walks, all two-colourable; triangle: no odd closed walk, no colouring | holds; strong connectivity needed | none |
| 4.3 Richardson | all digraphs with loops n ≤ 4; 3-cycle; loop | 1754 with only even closed walks, each has a kernel; 3-cycle has none; a loop is a closed walk of length 1 | holds; order direction checked: `mk a ≤ mk b` iff path a to b, so nothing enters a minimal component | C01 (attribution only) |
| 4.4 Chvátal–Lovász | all digraphs with loops n ≤ 4; empty type; ℕ with i → j iff j < i | every one has a quasi-kernel; ∅ on the empty type; none on ℕ | holds; finiteness needed; both cases of the route checked | none |


Downstream use: Landau's theorem (Summary, first headline), 5 clauses: tournament on `Fin n` → 1.1 `IsTournament` (same body as HamiltonianCycles 5.1); score → 1.1 `score`; nondecreasing → Mathlib `Monotone`; prefix sums → `Fin.castLE`, `Finset.sum`; `binom(k, 2)` → `Nat.choose`.

Downstream use: Richardson's theorem (Summary), 4 clauses: finite digraph → Mathlib `Digraph`, `Finite`; closed walk → Tau Ceti `TauCeti.ArrowWalk` on `Digraph.AdjHom`; even length → `TauCeti.ArrowWalk.length`, `Even`; kernel → 4.1 `IsKernel` with 3.1 `IsIndependent`.

Downstream use: Chvátal–Lovász (Summary), 2 clauses: finite digraph → Mathlib `Digraph`, `Finite`; quasi-kernel → 4.1 `IsQuasiKernel`. All three are in `Suggested.lean` and elaborate.

- Source locators checked against the text: 6 (survey §1 p. 2 definitions, Theorem 1 and the credit to Moon 1962; §2 p. 3; §3.2 p. 5; Kostochka–Luo–Shan definitions and Theorem 1, p. 2). Moon and Diestel: none (see below).
- Library declarations opened at the pins: Mathlib 9 (`Graph.ofSimpleGraph` and its generated `ofSimpleGraph_isLink`, `SimpleGraph.card_edgeFinset_top_eq_card_choose_two`, `Finset.exists_max_image`, `Finite.exists_le_minimal`, `Quiver.Path.length_comp`, `Quiver.Path.length_cons`, `Prefunctor.mapPath_cons`, `List.IsChain`); Tau Ceti 15 (Hakimi's `Graph.exists_orientation_outdegree_eq_iff`, `Graph.Orientation`, its `outdegree`, `Graph.internalEdges`, `Digraph.induce`, `induce_adj`, `AdjHom`, `nonempty_arrowWalk_iff_reflTransGen`, `isStronglyConnected_iff`, `reflTransGen_induce_iff`, `TauCeti.ArrowWalk`, its `length`, the component order, `mk_le_mk`, `TauCeti.Quiver.IsAcyclic.exists_pairwise_isEmpty_hom`). No tournament, king, kernel or quasi-kernel declaration at either pin.
- Cross-roadmap citations resolved on main: 6 (HamiltonianCycles 5.1, 5.2, 5.3; GraphColouring 3.1; GraphConnectivityAndFlows, Robbins' theorem; DirectedMatrixTreeAndBEST).
- Dependency check: `depcheck: 45 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates, nine `sorry` warnings and nothing else; no `set_option`, no sorry'd data. `#check @name` compared for all 16 declarations with the README statements: no binder lost, nothing changed. One-tactic probe (`simp` in place of each `sorry`): none of the nine closes.
- Automatic checks: all passed on this head; none set aside.

Overlap check: read HamiltonianCycles, DirectedMatrixTreeAndBEST, GraphConnectivityAndFlows (main and its open revision), ReducibleNonnegativeMatrices; tournaments, Rédei, Camion: HamiltonianCycles (cited, `IsTournament` copied with the same body); Hakimi's theorem and the component order: pinned Tau Ceti (cited); scores, kings, path partitions, kernels, quasi-kernels: this roadmap only. Ownership was also searched in every roadmap on main and in the open heads provided: no other owner.

Source independence: 8 passages compared with 2 sources (the survey and Kostochka–Luo–Shan), none shared; largest share Moon, 7 of 17 locators, whose text and contents page could not be read; by the README's own locators Layer 1 draws on Moon §§2, 3, 21 and Layer 2 on exercises of §21, Layers 3–4 on none, so no run of sections is followed; Diestel's proof of Theorem 2.5.1 was not compared with the route of 3.1.

Research link: Layer 4 states the theorem of Chvátal and Lovász (1974) and Richardson's theorem (1953), the starting points of the small quasi-kernel conjecture (P. L. Erdős and Székely, 1976) and of Kostochka, Luo and Shan (2020), who use Richardson's theorem for kernel-perfect cases; survey of Erdős, Győri, Mezei, Salia and Tyomkyn, §§1 and 3.2, as read.

## Not verifiable

- Moon, *Topics on Tournaments* (§2 p. 2; Theorem 2 p. 6; Theorem 29 pp. 79–81; §21 Exercises 3–4 pp. 81–82; references p. 131): the sources service refuses the Project Gutenberg host as unclassified, both the landing page and the PDF; a request for the text is filed. The locators for Theorem 2 and §2 agree with those HamiltonianCycles 5.3 gives on main.
- Diestel, *Graph Theory*, 6th ed. (Theorem 2.5.1 pp. 55–56; §5.4; Chapter 5, Exercise 36): the two preview files were fetched from the author's page, but they are protected PDFs from which no text or page image could be produced here.

## Source issues

- **Misprint** in ErdosEtAl2023 at §1, p. 2, and reference [18]: the source dates Landau's third paper on dominance relations (Bull. Math. Biophys. 15, pp. 143–148) to 1955; it should be 1953, as the README has it; affects nothing.

## For the human reviewers

- **Not tested.** Moon (7 of 17 locators) and Diestel could not be read: their locators, Moon's table of contents and the wording of the route of 3.1 against Diestel's proof of Theorem 2.5.1 are unchecked.
- **Licence.** The README (Scope, "Prior formalization") says google-deepmind/formal-papers (Apache-2.0) proves every headline; names such as `exists_isQuasiKernel`, `IsQuasiKernel`, `IsKing` coincide with ones it lists there. That repository was not available to compare statements.
- **Scope.** Sources are a 1968 monograph, a textbook and two arXiv papers (one a survey of an open conjecture). The three-kings statement (2.3) originates as Problem 463 of *Mathematics Magazine* (Silverman 1961, solved by Moon 1962).

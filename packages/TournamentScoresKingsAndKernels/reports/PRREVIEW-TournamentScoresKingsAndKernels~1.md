# Review of TournamentScoresKingsAndKernels (pull request #4765 at 53f6cf1)
**Verdict:** needs changes

**Summary.** The headline statements survived the adversarial checks, but §1.3 plans a proof of a tournament connectivity criterion already owned by HamiltonianCycles §5.3; it must import that result. There is one small correction, concerning the missing core metadata, and no format notes. Moon's text and complete table of contents could not be read through the permitted source service, leaving that source comparison for human review.

## R01 (P2) — The cut criterion in §1.3 must come from HamiltonianCycles §5.3.

The route assigns the same prerequisite to two roadmaps. In `TauCetiRoadmap/TournamentScoresKingsAndKernels/README.md`, lines 138–145, the route is marked “Proved here” and step 2 proves that strong connectivity is equivalent to every nonempty proper vertex set having an outgoing arc. `TauCetiRoadmap/HamiltonianCycles/README.md`, lines 564–566 on main, already states precisely this criterion as the absence of a nontrivial partition with all cross-arcs directed one way. Taking the first part to be the proposed set identifies the two statements. The same item remains in the head of HamiltonianCycles pull request #6810. The ownership paragraph here, lines 464–467, acknowledges the duplication, but §1.3's Needs line does not import its owner.

Replace step 2's planned proof with a citation of HamiltonianCycles §5.3, and add that section to §1.3's Needs and the supplier contract. Keep the score criterion and its remaining proof steps here.

## C01 — Mark this combinatorics roadmap as core.

`TauCetiRoadmap/TournamentScoresKingsAndKernels/metadata.toml`, line 1, contains only `topic = "math.CO"`. Add `core = true` after it: the roadmap develops combinatorics, and workers selecting core roadmaps otherwise skip it.

## Verified sound

Here `T₃` has arcs from smaller to larger labels, and `Cₘ` is the directed cycle on `m` vertices. Finite enumeration is evidence against small counterexamples, not a proof of the general statements.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 tournament predicate | Empty, singleton, singleton loop, antiparallel pair | Predicate: true, true, false, false; intended tournaments: yes, yes, no, no | Agree | None |
| 1.1 score | T₃, C₃, singleton loop | Scores (2,1,0), (1,1,1), (1); outgoing-neighbour counts identical | Agree, including loop convention | None |
| 1.1 subset score identity | S={0,1} in C₃ and T₃ | C₃: 2=1+1; T₃: 3=1+2 | Agree | None |
| 1.2 Landau, both directions | All tournaments on n=0,…,6 | Realized sorted-sequence counts: 1,1,1,2,4,9,22; inequality counts: 1,1,1,2,4,9,22 | Agree | None |
| 1.2 subset form | All degree vectors in {0,…,n+2}ⁿ, n≤4 | Passing labelled-vector counts: 1,1,2,7,38; realized-vector counts: 1,1,2,7,38 | Agree | None |
| 1.2 sorting hypothesis | Unsorted (3,0,0) | Prefixes 3≥0, 3≥1; total 3=3; subset {1,2}: 0<1; realizations 0 | Required distinction holds | None |
| 1.3 strict score criterion | C₃, T₃, empty and singleton | C₃: 1>0, 2>1, strong=true; T₃: 0=0, 1=1, strong=false; empty/singleton both=true | Agree | None |
| 1.3 enumeration and ordering | All n≤6; T₃ in descending score order | Strong counts 1,1,0,2,24,544,22320 equal strict-prefix counts; unsorted T₃ has 2>0, 3>1 but strong=false | Sorting matters | None |
| 1.3 cut criterion, R01 | C₃; T₃ with S={2} | C₃: every proper cut exits, strong=true; T₃: outgoing cut size 0, strong=false | Same criterion as supplier | Cite HamiltonianCycles §5.3 |
| 2.1 kings | C₃; T₃; singleton | King sets {0,1,2}; {0}; {0}; respective reach-within-two sets cover all vertices | Agree | None |
| 2.2 maximum score implies king | Four-vertex arcs 01,02,12,13,23,30 | Scores (2,2,1,1); maximum-score set {0,1}; king set {0,1,3} | Conclusion holds; converse fails | None |
| 2.3 three kings | Five-vertex tournaments; empty tournament | 704 have positive indegrees; all 704 have ≥3 kings. Empty: indegree condition=true, kings=0 | Nonempty hypothesis necessary | None |
| 2.4 unique king and never two | All six-vertex tournaments | Unique-king count 6144=6·1024 source tournaments; king-count distribution {1:6144,3:11600,4:7920,5:5424,6:1680} | Both claims hold | None |
| 3.1 independence | Looped singleton; two vertices joined by an arc | Singleton independent=true; joined pair independent=false | Loops ignored, arcs between distinct members excluded | None |
| 3.1 path partition | C₄; repeated vertex; empty carrier | [[0,1],[2,3]] valid, representatives [0,2] independent; [[0,1],[1,2]] invalid; [] valid, [[]] invalid on empty carrier | Agree | None |
| 3.1 Gallai–Milgram | All loopless digraphs n≤4, then all loop variants | 4166/4166 admit partition and independent representatives; their 66067 loop variants retain those witnesses | Agree | None |
| 4.1 kernel direction | Single arc 0→1 | {0}: independent=true, covered vertices=2; {1}: independent=true, covered vertices=1 | Outward convention distinguishes the two | None |
| 4.1 quasi-kernel direction | Single arc 0→1; empty digraph | {0} reaches 2 vertices within two; {1} reaches 1; empty Q covers 0/0 vertices | Agree | None |
| 4.1 kernel versus quasi-kernel | C₃ and C₄ | C₃: kernels=0, quasi-kernels=3 singletons; C₄: kernels=2, quasi-kernels=2 alternating pairs | Definitions differ as intended | None |
| 4.2 even closed walks and colouring | C₄; transitive triangle | C₄: colours 0101 separate all 4 arcs; triangle: no positive closed walks, strong=false, valid two-colourings=0 | Strong connectivity matters | None |
| 4.2 exhaustive finite check | Strong digraphs with only even closed walks, n≤4 | Eligible counts 1,1,1,3,109; colourable counts 1,1,1,3,109 | Agree | None |
| 4.3 Richardson | All digraphs n≤4 | Even-closed-walk counts 1,1,4,49,1699; kernel-existence counts on them 1,1,4,49,1699 | Agree | None |
| 4.3 component induction | Arcs 0↔1 and 1→2 | Minimal component {0,1}; chosen K₀={0}; residual S={2}; K={0,2} independent and covers 3/3 vertices | Route agrees with outgoing convention | None |
| 4.3 acyclic example | Arcs 0→2 and 1→2 | Positive closed walks=0; source set {0,1} independent, covers 3/3 vertices | Agree | None |
| 4.4 Chvátal–Lovász | Every digraph with loops on n≤4 | Graph counts 1,2,16,512,65536; quasi-kernel existence counts 1,2,16,512,65536 | Agree | None |
| 4.4 finiteness | Natural-number tournament i→j iff i>j | Independent sets have size ≤1; from v only labels ≤v are reached; v+1 remains uncovered | Infinite counterexample confirms boundary | None |

- Sources: all 12 seeded sections examined; Diestel §2.5, Theorem 2.5.1 and proof (pp. 55–56), §5.4 (p. 137), Exercise 36 (p. 150); Erdős et al. §§1–2, Theorem 1, §3.2; Kostochka–Luo–Shan §1, Theorem 1 checked against text. Moon's exact locators remain unverified below.
- Pinned declarations: 8 principal suppliers opened—`Digraph` (Mathlib/Combinatorics/Digraph/Basic.lean:49), `Graph.ofSimpleGraph` (Mathlib/Combinatorics/Graph/Simple.lean:119), `card_edgeFinset_top_eq_card_choose_two` (Mathlib/Combinatorics/SimpleGraph/Finite.lean:139), `Finset.exists_max_image` (Mathlib/Data/Finset/Max.lean:386), the outdegree criterion (TauCeti/Combinatorics/Graph/Orientation/Hakimi.lean:611), `Digraph.AdjHom` (TauCeti/Combinatorics/Digraph/ArrowWalk.lean:66), `TauCeti.ArrowWalk` (TauCeti/Combinatorics/Network/Walk.lean:103), and the component reachability order (TauCeti/Combinatorics/Quiver/StronglyConnectedComponent.lean:47).
- Lean: 16 elaborated signatures compared with the README; no lost binders. The original file elaborates with exactly 9 `sorry` warnings. All 9 theorem targets resist `rfl`, `infer_instance` and closing `simp_all` probes; object searches found no exact pinned theorem that closes one by `exact`.
- Headlines: all 8 README headline groups are present; the additional two-colouring theorem makes 9 theorem declarations, supported by 7 real definitions. Three downstream statements elaborate without extra hypotheses.
- Automatic checks: all worker checks passed, including the targeted build and supplier-gap check; the independently run dependency check reports `depcheck: 156 roadmaps, 808 edges, 0 problem(s)`. The section check is unavailable, as recorded below.
- Ownership and credits: 5 closest roadmaps read on main or their supplied open heads; cross-roadmap citations resolved below. Cited target files from all 5 external Lean repositories were opened at the stated commits; no matching name–binder–statement reuse requiring a licence referral was found.
- Change and description: new roadmap, 3 added files, 736 inserted lines, no outside-folder changes, no removed ids and no fingerprint transitions; title and description match the head. The worktree was left unchanged.
- Filed text: none found.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 and Layer 1 dependencies | HamiltonianCycles §5.1 | Main README, line 494; its Suggested.lean, line 204 | Yes: tournament predicate | Local simple predicate has the same body; ownership is expressly credited. |
| 1.3 route and ownership paragraph | HamiltonianCycles §5.3 | Main README, lines 564–566; retained by #6810 | Yes: strong connectivity versus a directed cut | R01: import this existing target instead of planning its proof here. |
| 3.1 Check | HamiltonianCycles §5.2 | Main README, line 514 | Yes: spanning path in a finite nonempty tournament | Comparison only; empty tournament handled separately. |
| Scope boundary | GraphColouring §3.1 | Main README, lines 256–274 | Yes: Gallai–Roy–Vitaver | Distinguished from Gallai–Milgram; not a supplier of the latter. |

Overlap check: read HamiltonianCycles, GraphConnectivityAndFlows, GraphColouring, DirectedMatrixTreeAndBEST and SpanningTreesAndShortestPaths. HamiltonianCycles owns the tournament predicate, spanning-path/cycle results and the cut criterion (R01); GraphConnectivityAndFlows owns directed-connectivity and orientation infrastructure, used through pinned Tau Ceti. GraphColouring owns Gallai–Roy–Vitaver, not Gallai–Milgram. DirectedMatrixTreeAndBEST counts quiver arrows, not this simple-digraph score; SpanningTreesAndShortestPaths owns shortest walks and forests, not these path partitions. No second copy, dropped cited id or conflicting revision of this folder was found.

Downstream use: Landau's score theorem, selected from the Summary and §1.2, 5 clauses: finite labelled carrier → Mathlib `Fin n`; tournament and outgoing score → §1.1; nondecreasing order → §1.2 and `Monotone`; prefix inequalities and total sum → §1.2; existence equivalence → `exists_isTournament_score_eq_iff_of_monotone`. The complete equivalence elaborates in a consumer probe.

Downstream use: Gallai–Milgram, selected from the Summary and §3.1, 4 clauses: finite digraph → Mathlib `Digraph` and `Finite`; disjoint nonempty paths covering every vertex → §3.1 `IsPathPartition`; one representative per path → Mathlib `List.Forall₂` and §3.1; independence of representatives → §3.1 `IsIndependent`. The complete existential statement elaborates in a consumer probe.

Downstream use: Chvátal–Lovász, selected from the Summary and §4.4, 4 clauses: finite digraph with loops allowed → Mathlib `Digraph` and `Finite`; independence ignoring loops → §3.1; outward reach in at most two arcs → §4.1; existence → §4.4 `exists_isQuasiKernel`. The unfolded conclusion elaborates without a looplessness assumption.

Source independence: 17 passages compared with 3 readable scholarly sources (Diestel, Erdős et al., Kostochka–Luo–Shan); no distinctive copied expression found. Counting in-body mathematical locators, Moon has the largest share, 7 of 17. The available contents do not establish a copied arrangement, but comparison with Moon's complete text and contents remains unverified. The four layers separate score realizability, kings, independent path representatives and outward domination; their stated dependencies, rather than a verified source chapter sequence, give the build order.

Research link: Diestel's Theorem 2.5.1 supplies Dilworth's theorem in Corollary 2.5.2. Richardson's kernel theorem supports the small quasi-kernel research of Kostochka, Luo and Shan (2022), as explained in Erdős et al. §3.2. These links come from the source texts; the small quasi-kernel conjecture itself is outside this roadmap.

Scope: mainstream mathematics — graph theory; Moon, Holt–Rinehart–Winston (1968); Diestel, Springer (2025); Erdős et al., Springer LNCS 14620 (2025); Kostochka–Luo–Shan, Electronic Journal of Combinatorics 29(3) (2022). Publisher, author and bibliographic pages verify these venues; the targets meet native finite-digraph and relation APIs.

Scope evidence: the [Moon catalogue record](https://books.google.com/books?id=P9Q-AAAAIAAJ), [Diestel author page](https://diestel-graph-theory.com/), [Springer volume contents](https://link.springer.com/book/10.1007/978-3-031-82014-4) and [Kostochka–Luo–Shan publisher record](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v29i3p49) establish the venues. The headline targets are mathematical existence and characterization theorems, not algorithms. None of the named scholarly authors or owners of the five credited formalization repositories matches `brettkoonce`; no target depends on that contributor's unpublished mathematics. The research uses above establish fit, and the lowest rung is a predicate on Mathlib's existing `Digraph`.

## Not verifiable

- Moon1968: §2, p. 2; §3, Theorem 2, p. 6; §21, Theorem 29, pp. 79–81; Exercises 3–4, pp. 81–82; references, p. 131, in the cited electronic pagination. The source service refused the Gutenberg ebook page and its PDF as an unclassified host; no alternative copy was sought. Exact statements, pagination, wording and complete contents remain unverified; the missing-text request records these locators.
- The section check is unavailable in this checkout because `.github/scripts/check_sections.py` is absent. No replacement checker was written; this is not an author defect.

## Source issues

- **Misprint** in KostochkaLuoShan2020 at Conjecture 1, p. 2: the source says the small quasi-kernel bound assumes positive minimum outdegree; it should be positive minimum indegree, as in its abstract; affects nothing.

## For the human reviewers

- Moon1968 supplies 7 of 17 in-body mathematical locators. Its text and complete contents could not be accessed through the permitted service; verify its locators, wording and arrangement when a permitted copy is available.

# Review of SwitchingGamesForestCountsAndBracedGrids (pull request #3461 at 8d40f79)

**Verdict:** needs changes

**Summary.** Needs changes, for one sentence: the partition form of the Nash-Williams–Tutte theorem quoted in 3.1 (and again in the Scope section) is false on the empty vertex type, which 3.1 explicitly includes. All seven theorems of `Suggested.lean` agree with the README and survived an independent exhaustive test on small cases (every graph on at most five vertices, all 92 matroids on at most four labelled elements, every bracing with `m, n ≤ 3`), and both suppliers resolve on main. There are no small corrections and two format notes. Edmonds' 1965 paper, the source of 2.1 and 2.2, could not be read through a classified legal host, so its locators are unverified; that and three scope facts are left to the human reviewers.

## R01 (P2) — The partition form of the tree-packing condition quoted in 3.1 fails on the empty vertex type, which 3.1 includes

The paragraph after the statement of 3.1 (README line 384) says that the condition, two edge-disjoint spanning trees, "says that for every partition of `V` into `q` parts at least `2 (q − 1)` edges join different parts, and Cut wins exactly when some partition has fewer". The sentence before it fixes the range as "every finite simple graph, the empty one included". On the empty vertex type the only partition has `q = 0` parts and `0` crossing edges, and `0 ≥ 2 (0 − 1)`, so the partition condition holds and no partition has fewer; but there is no spanning tree and Short loses, as the third Check of 3.1 itself records ("The empty vertex type: Short loses and there is no spanning tree"). So the sentence contradicts the Check two paragraphs below it. An implementer who reads the sentence as a corollary to prove would be asked for a false statement. The source cited for the Cut half, Bérczi-Kovács and Frank Theorem 7.1 (B), is stated for connected graphs with at least three vertices (BercziKovacsFrank line 693), and the README does not carry that restriction to (B). I checked the other small cases: one vertex (`q = 1`, `0 ≥ 0`, Short wins), two vertices and one edge (`q = 2`, `1 < 2`, Cut wins), a disconnected graph (the partition into components has `0 < 2 (q − 1)` crossing edges, Cut wins); only the empty type fails.

The smallest repair is to begin the sentence "For nonempty `V`, by the Nash-Williams–Tutte theorem …". The same parenthesis in the Scope section (line 530, "a graph has `k` edge-disjoint spanning trees if and only if every partition into `q` parts has at least `k (q − 1)` crossing edges") needs the same two words, since the conventions of this README allow an empty `V`.

## N01 — The locator of Theorem 7.2 (A) in 3.2 is one page too wide

In 3.2 (line 416) part (A) of Bérczi-Kovács and Frank's Theorem 7.2 is given as "pp. 16–17"; (A) is wholly on p. 16 (BercziKovacsFrank lines 715–717) and only (B) is on p. 17.

## N02 — The Layer 1 title differs between the two files

The Layer 1 section comment of `Suggested.lean` (line 24) reads "forests with one edge added" where the README heading is "one edge more than `k` forests"; one title for both would let a reader match them.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `forall_exists_forests_iff` | `k = 0, 1`; `K₄`, `K₃,₃`, triangle, `C₅`; all graphs on ≤ 5 vertices, `k ≤ 3` | `k=0`: both ⇔ `|V| ≤ 1`. `k=1`: both ⇔ no edge. `K₄`: `6 > 5` (k=2), `6 ≤ 8` (k=3). 4399 cases, 0 disagreements | holds | none |
| 1.1 source | BKF definition and (1.5) | BercziKovacsFrank lines 173–177, p. 4: `0 ≤ l < k`, `|X| ≥ 2`, `i(X) ≤ k(|X|−1) − l`; README takes `l = 1`, extends to `k = 0, 1` | locator right | none |
| 2.0 `ShortWinsFrom`, `ShortWins` | `N = ∅`, `{a}`, `{a,b}` | unfolds to `W ∅`; `W ∅`; `W {a} ∧ W {b}`; Short-first variant would give `W {a}` on `{a}` | determines the object | none |
| 2.1 `exists_cospanning_iff` | `k = 0`; free matroid with `N ⊄ M.E`; `K ⊄ M.E`; one element, `k = 2`; parallel pair; a loop in `N`; 92 matroids, `k ≤ 3` | README Checks recomputed, each as stated; without `hN`: left false, right true. 84008 cases with `N ⊆ M.E`, 0 disagreements | holds; `hN` needed | none |
| 2.2 `shortWins_iff` | `N = ∅`; `U₂,₄`, `U₂,₃`, one element; `K = ∅`; `K ⊄ M.E`; `N ⊄ M.E`; 92 matroids | `N=∅`: both ⇔ `K ⊆ cl ∅`. `U₂,₄` Short, `U₂,₃` Cut. 42004 cases (literal backward induction), 0 disagreements | holds | none |
| 3.1 `shortWins_connected_iff` | empty `V`, one vertex, one edge, `K₄`, `C₅`, `K₅`; all graphs on ≤ 5 vertices | empty: false/false; one vertex: true/true; `K₄` true/true; `C₅` false/false (5 < 8 edges); 1100 graphs, 0 disagreements | holds | none |
| 3.1 partition sentence (R01) | empty `V`; one vertex; one edge; disconnected | empty: partition condition true (`0 ≥ −2`), trees false; other cases agree | sentence false at `V = ∅` | R01 |
| 3.1 source | BKF Theorem 7.1 | BercziKovacsFrank lines 693–696, p. 16: connected, `|V| ≥ 3`; (A) 2-tree-connected, (B) `e(P) < 2q − 2` | locator right; README widens (A) with its own route | none |
| 3.2 `shortWins_reachable_iff` | `s = t`; edge `st`; triangle; `C₄` opposite; `K₄`; all graphs on ≤ 4 vertices, all `(s, t)` | `s=t`: true, `U={s}`; triangle false/false; `C₄` false/false; 0 disagreements | holds | none |
| 3.2 source | BKF Theorem 7.2 (A) | BercziKovacsFrank lines 715–717, p. 16: `U ∋ s, t` with `G|U` 2-tree-connected | supports statement; page range N01 | N01 |
| 4.0 definitions | `IsGridBar` printed with coercions; wrap-around probe; rotation sign | bars compare `↑r.1 = ↑q.1 + 1` in `ℕ`; `IsGridBar 2 0 ∅ ((2,0),(0,0))` proved false; trivial flex `(a − ωy, b + ωx)` has `f ≡ ω` | no `Fin` wrap; object as intended | none |
| 4.1 `finrank_infFlexes_grid` | `m=n=0`; `m=1,n=0`; `m=0,n=2`; `2×2` examples; all bracings `m, n ≤ 3` from the literal bar relation | `0,0`: `2 = 2+0`; `1,0`: `3 = 2+1`; `0,2`: `4 = 2+2`; 689 bracings, exact rank over `ℚ`, 0 disagreements | holds | none |
| 4.1 `isInfRigid_grid_iff` | same; `m = n = 0` without `hmn` | `0,0`: rigid, graph on empty type not connected, so `hmn` needed; 688 cases with `m+n ≥ 1`, 0 disagreements | holds | none |
| 4.1 source | Power §2 | PowerBracedGrids line 126 (p. 3): dimension `m+n+2`; lines 155, 172–174 (p. 4): Lemmas 2.2, 2.3; lines 180–196 (pp. 4–5): proof; no `2 + c` formula | as the README says | none |

- Source locators checked against the text: 7 (Bérczi-Kovács–Frank: definition and (1.5), 7.1 (A), 7.1 (B), 7.2 (A), the Laman attribution at p. 15; Power: §2.1 dimension, Lemmas 2.2–2.3 and proof). Edmonds: 0 of 6 (text not readable).
- Library declarations opened at the pin: 27 Mathlib names of the `*Needs:*` lines and supplier contracts, all present with the hypotheses the README records (for example `Matroid.contract_closure_eq`, `Mathlib/Combinatorics/Matroid/Minor/Contract.lean` line 425; `Matroid.restrict_eRk_eq`, `Rank/ENat.lean` line 194; `SimpleGraph.Connected.exists_isTree_le`, `SimpleGraph/Acyclic.lean` line 464).
- Cross-roadmap citations resolved on main: MatroidOptimization 3.3 `exists_iUnion_indep_encard_eq` and 3.4 `exists_iUnion_indep_eq_ground_iff`; TuttePolynomialAndArrangements 4.1 `IsGraphicMatroid`, `numComponents`, `exists_isGraphicMatroid`, `IsGraphicMatroid.eRk_add_numComponents`; the statements match the supplier contracts word for word in content. The three scope claims about MatroidOptimization, GraphConnectivityAndFlows and SpanningTreesAndShortestPaths excluding the tree theorems were read on main and hold.
- Dependency check: `depcheck: 35 roadmaps, 260 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with seven `sorry` warnings and nothing else. `#check @name` types of all 14 declarations compared with the README: none lost a binder, nothing changed.
- One-tactic probe: each of the seven theorems tried with `simp` and with `rfl`; none closes. No padding.
- The automatic checks all passed on this head; no change outside the roadmap folder.
- Duplication by object: no switching game, Laman count, braced grid or infinitesimal flex in the pinned Mathlib or Tau Ceti, on main or in the open roadmap pull requests; Mathlib's `SetTheory.PGame` is a different formalism and is not restated.

Overlap check: read MatroidOptimization, TuttePolynomialAndArrangements, MatchingTheory, InfiniteGamesAndDeterminacy, OmegaAutomataAndParityGames, WeisfeilerLemanAndFractionalIsomorphism; nothing shared (MatroidOptimization owns union, packing and covering and TuttePolynomialAndArrangements the cycle matroid, both cited and not restated; InfiniteGamesAndDeterminacy excludes finite games).

Ownership against open pull requests was checked with the search over all open roadmap heads, not only the 27 checked out.

Source independence: 9 passages compared with 2 sources (BercziKovacsFrank, PowerBracedGrids), none shared; largest share Edmonds 1965, 6 of 13 locators, text and contents not readable; contents compared with BercziKovacsFrank (sections 1–7): independent (Layers 1 and 3 draw on its §1 and §7, Layers 2 and 4 on other sources).

Research link: Layers 2–3 state Lehman's 1964 solution of Shannon's game in Edmonds' 1965 matroid form; Layer 1 is the `(k, 1)`-forest-sparse count that Bérczi-Kovács and Frank (2026) tie to Laman's 1970 theorem; Layer 4 is Bolker–Crapo 1977 as in Power 2020. Rests on the README and both sources read.

## Not verifiable

- Edmonds, *Lehman's switching game and a theorem of Tutte and Nash-Williams* (1965): Theorems 1–5, §2.3 and their pages, cited in 2.1, 2.2, 3.2 and Scope. The DOI resolves to the publisher's own archive, whose host the sources service does not classify; the text was requested and not read. The statements of 2.1 and 2.2 were checked by computation and by reading the routes instead.
- The Prior formalization paragraph (LeanPool, atlas-lean, `math-proof/lemma`, cslib-frontier: files, declaration names, commits, licence): the external repositories were not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** Edmonds 1965 has the largest share of the locators (6 of 13) and was not read: wording and arrangement of Layer 2 were not compared with it. The host is the journal's own archive at NIST.
- **Scope.** The Nash-Williams–Tutte tree-packing and covering theorems have no owner in Tau Ceti: this roadmap, MatroidOptimization and GraphConnectivityAndFlows each exclude them, and README lines 529–534 point to an external Lean library instead.
- **Scope.** The statement of 1.1 is located in a 2025–26 arXiv survey (a definition and equation (1.5), there for `0 ≤ l < k`); the README proves it by its own route. Layer 4 (braced grids) uses no other layer.
- **Licence.** README lines 543–558 name four external Lean repositories with commits. Whether any declaration of `Suggested.lean` is adapted from them was not checked; the README says none of its statements is among theirs.

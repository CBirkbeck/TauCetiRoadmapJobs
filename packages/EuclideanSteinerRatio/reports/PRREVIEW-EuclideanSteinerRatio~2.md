# Review of EuclideanSteinerRatio (pull request #6504 at da67db7)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. Both findings of the previous review are repaired (the Lean file builds at the head, and the single-linkage distance is attributed to KMeansAndHierarchicalClustering with the division of work stated), and so are its five small corrections and two format notes. I read the preprint in full again, checked each of the fifteen sampled sections against it at its locator, and recomputed every Check; I found no false statement. There is one small correction and one format note, neither blocking. The human reviewers still have to decide about scope: the headline is the Gilbert–Pollak conjecture, and its only proofs are two unrefereed preprints of December 2026.

## C01 — §2.1 takes the stability of the bottleneck distance from KMeansAndHierarchicalClustering §3.5, but neither its `*Needs:*` line nor the supplier contracts list that roadmap

An implementer who reads the `*Needs:*` line of §2.1 (line 183: "§1.1, SpanningTreesAndShortestPaths §2.4") and the supplier contracts sees no dependency on the clustering roadmap. The text of §2.1 has one: "For stability use its §3.5 with both label sets equal to V, the identity correspondence and distortion bound ε" (lines 176–177), and §3.2 then uses that stability for the continuity of the marked cost. The citation is sound: at the head of the clustering roadmap, §3.5 assumes only that both functions vanish on the diagonal, so repeated labels are allowed, and with the identity relation it gives `|b − b′| ≤ ε` when `|d − d′| ≤ ε`.

Add "KMeansAndHierarchicalClustering §3.5" to the `*Needs:*` line of §2.1 and a `### From KMeansAndHierarchicalClustering` entry to the supplier contracts (§3.1 for the definition that `b` is identified with, §3.5 for stability). If this roadmap is meant to be mergeable before that one, the alternative is to state the bound in §2.1 itself; it is one line (the largest step of a fixed chain moves by at most ε, hence so does the minimum over chains).

## N01 — The clustering roadmap is cited by pull-request link and number, and several sentences describe the state of the work rather than the mathematics

In §2.1 (line 168) and in Scope and ownership (lines 630 and 643) the roadmap KMeansAndHierarchicalClustering is a link to a pull request, and two docstrings of `Suggested.lean` (on `bottleneck` and on `bottleneck_eq_singleLinkageUltra`) say "PR #2957"; cite it by name and section only. The words "the Lean prototype" (§1.1), "In the prototype" (§2.1), "The open proposal", "the clustering proposal" and "The proposed clustering module is outside the pinned tree" (Scope) date the text; "`Suggested.lean`" and "KMeansAndHierarchicalClustering §3.3" say the same without a date.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 spanning cost, Check | 3 vertices, weights 1,1,1; empty type; one point | three trees of weight 2; oriented count 4; `sInf ∅ = 0`; edgeless tree 0 | true; source §1 | none |
| 1.1 perturbation bound | tree on `V`, weights moved by ε | `\|V\| − 1` edges, change ≤ `(\|V\| − 1)ε` | true | none |
| 1.2 Steiner cost, Check | unit tripod, leaves; with centre; `P = ∅`; `X` empty | `M` = 2+2 = 4; with centre 3; `S` = 3; three-point subspace 4; empty cases 0 | true; source §1 display | none |
| 1.2 `pair_costs` | `a = b`; `a ≠ b` at distance 0 | `{a,a}` singleton, 0 = `dist a a`; 0 = 0 | true | none |
| 1.2 `steinerCost_mono`, `steinerCost_image_le` | `P = ∅ ⊆ Q`; constant map | 0 ≤ `S(Q)`; image a singleton, 0 ≤ `S(P)` | true | none |
| 1.3 rooted recursion | `x ∈ A`; `x` of degree ≥ 2; `x` a leaf reaching a terminal of degree 2 or a branch | split `{x} ⊔ A∖{x}` gives `0 + S(A)`; branches grouped; `d(x,a) + 0 + R(A∖{a}, a)`; stems `1 + (2b−1) + (2c−1) = 2m−1` | true; own argument, source §2 only for the compact geodesic case, as the text says | none |
| 1.3 attainment, Check | punctured tripod, nearest radii `r₁ ≤ r₂ ≤ r₃` | `3 − Σrᵢ + (r₁+r₂) + (r₁+r₃) = 3 + r₁ > 3`; infimum 3 not attained | true | none |
| 2.1 `bottleneck`, `bottleneck_le_iff`, Check | `p = (0,1,2)`; `i = j`; `r < 0`; scaling by 0 | endpoints 1 via 0,1,2; strict test gives 2; `b(i,i) = 0 ≤ r` iff `0 ≤ r`; both sides false; `b = 0` | true; source §2 cut formula and maximality | C01 |
| 2.1 identification with single linkage | KMeansAndHierarchicalClustering `singleLinkageUltra` unfolded | `sInf {r \| 0 ≤ r ∧ EqvGen (d ≤ r) x y}`: the right side of `bottleneck_eq_singleLinkageUltra`, which is proved | true | N01 |
| 2.2 marked cost, transport, Check | marks {0,2} in (0,1,2); map on marks only to two points at distance 2; surjection with fibres | `B` = 1; marks alone 2; image cost 2 > 1; fibres joined by zero edges give equality | true; source (3), (5) | none |
| 2.2 `markedCost_univ` | empty `V`; repeated labels | 0 = 0; zero edges merge repeats | true | none |
| 2.3 transfer rules | rule 1 with ambient map `F`; rule 2 with retraction | `ρB(p,A) = ρB(q,fA) ≤ S(F(pA)) ≤ S(pA)`; `ρB_X ≤ ρB_Y ≤ S_Y ≤ S_X` | true; generalises (4), Lemma 3 | none |
| 3.1 intrinsic pseudometric, Check | triangles `ABC`, `BAD`, `p_A = p_B = 0`, `p_C = p_D = L` | walks from `C` to `D` cross `AB` at 0: `L + L = 2L`; developed distance 0; `n − 2` faces, `2n − 3` edges | true; source (6), (7) | none |
| 3.2 Theorem 2, continuity | ≤ 2 marks; vertices moved ≤ δ | `B = b ≤ D = S`, `ρ < 1`; step changes ≤ 2δ over ≤ `f` steps: `2fδ` (source `2Fε`) | matches Theorem 2 and "Continuity" | none |
| 3.3 flat faces | flip with positive opposite triangle; both flat; longest side interior | one flat face lost; decrease `2(\|AB\| − \|CD\|) > 0`; third vertex strictly inside by maximality, so a flip applies | matches "Eliminating degenerate faces" | none |
| 3.4 extremum | farthest vertex `q` from mark `o` | `2⟨o − p_q, p_i − p_q⟩ ≥ \|p_i − p_q\|²`; `\|p_i − o\| ≤ 1`, `\|p_i\| ≤ 2` | matches Lemmas 4, 5 | none |
| 4.1 motions | count of equations | `2n − 2 − 1 − 1 = 2n − 4` | matches Lemmas 6, 7 | none |
| 4.2 non-alternation | crossing active `ik`, `jl`, `a = D(ik) ≥ c = D(jl)`, only the two sum inequalities | `D(ij) ≥ a` forces `D(kl) < c`, `D(jk) ≥ c`, `D(il) ≥ a`: sum ≥ `a + c`; other case symmetric; `n + (n − 3) = 2n − 3` | true; Lemma 8 | none |
| 4.3 length levels | `2n − 4 + k ≤ \|E\| ≤ 2n − 3`, `k ≥ 1` | `k = 1`, `\|E\| = 2n − 3` | matches proof of Proposition 9 and §6 | none |
| 5.1 hat function | `(u,v)` = (0,0), (1,0), (−1,1), (1,1); triangles `(0,e₁,e₂)`, `(0,e₂,e₂−e₁)` | 1, 0, 0, 0; `1 − u − v`; `1 − s − t` | true; Lemma 10 with its three hypotheses | none |
| 5.2 network bound | `c = 0`; root a mark; unmarked labels | bound 0; `\|A\| ≤ Σ max μᵢ ≤ 1 + length/c`; unmarked terms ≥ 0 | true | none |
| 6.1 surrounding triangle | `m = 4R + 1`, ball of radius `R` | `x, y ≥ −R > −m`; `x + y ≤ R√2 < 2m` | true; Lemmas 11–13 | none |
| 6.2 label map | terminal pairs, terminal–auxiliary, auxiliary pairs | `≤ D`; `\|U − A\| ≤ 2R ≤ 3R + 1 ≤ \|D − U\|`; 0 | nonexpansive on all labels; source §8 | none |
| 6.3, `equilateral_costs`, Check | `(2,0), (−1,±√3)`; two points; singleton | side `2√3`; `M = 4√3`; star `3·2 = 6`; ratio `√3/2`; 1; `0/0 = 0 < ρ` | true | none |
| `gilbert_pollak`, `connected_bound` | `P` a singleton; `Q = P` | `0 ≤` length; proof in the file elaborates from the two open statements | true | none |
| `isLeast_planarRatios`, `isGreatest_connected_bound` | `c < 0`; `c > ρ` on the triangle with centroid | negative `c` in the set; `c · 2s ≤ √3 s` fails | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SpanningTreesAndShortestPaths §1.1 | yes, on main | yes: `IsSpanningForest` | |
| 1.1 | SpanningTreesAndShortestPaths §2.1 | yes, on main | yes: `totalWeight`, `IsMinSpanningForest`, existence on a finite vertex type | |
| 2.1 | SpanningTreesAndShortestPaths §2.4 | yes, on main | yes: `exists_le_of_mem_edges` (minimax) | |
| 2.1 | KMeansAndHierarchicalClustering §3.1 | yes, at its open head | yes: `singleLinkageUltra` as `sInf` over scales of `EqvGen` | prose citation |
| 2.1 | KMeansAndHierarchicalClustering §3.3 | yes, at its open head | yes: greatest ultrametric for `d` vanishing only on the diagonal | scope comparison, not used |
| 2.1 | KMeansAndHierarchicalClustering §3.5 | yes, at its open head | yes: zero diagonal only, any relation with full projections | not in `*Needs:*` (C01) |
| 2.2 | SpanningTreesAndShortestPaths §2.4 | yes, on main | yes: `ncard_weight_eq` | |
| Scope | TopologicalDataAnalysis §4.5 | yes, on main | yes: single linkage through Rips complexes | not a supplier |

- Previous findings: R01 repaired (Tau Ceti pinned at `f98bd9c`, file elaborates); R02 repaired (Scope paragraph, §2.1, `bottleneck_eq_singleLinkageUltra`); C01–C05, N01, N02 repaired; both questions answered by the head.
- Source locators checked against the text: 19 `*Source.*` lines against the preprint read in full (Theorems 1, 2, Lemmas 3–8, Proposition 9, Lemmas 10–13, equations (1)–(9)); Zeng, Theorem 1.1.
- Library declarations opened at Tau Ceti `f98bd9c`: `SpanningForest.lean` (`IsSpanningForest`, `Connected.isSpanningForest_iff_le_and_isTree`), `MinSpanningForest/Basic.lean` (`totalWeight`, `totalWeight_eq_sum_edgeFinset`, `exists_isMinSpanningForest`), `Minimax.lean` (`exists_le_of_mem_edges`), `Weights.lean` (`ncard_weight_eq`); Mathlib `IsTree.card_edgeFinset`. No Steiner tree or chain distance in either library.
- Cross-roadmap citations resolved: 8 of 8. The 23 names of the reference-declarations table were found in the external repository at the cited commit.
- Dependency check: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed.
- Elaboration: `sorry` the only warning (12). Elaborated types of the 26 declarations compared with the README: no binder lost, nothing changed. One-tactic probe (`rfl`, `simp`, `infer_instance`, `exact?`) closes none of the 12 open statements.
- Downstream use: Theorem 1 (`gilbert_pollak`), 4 clauses: plane → Mathlib `EuclideanSpace ℝ (Fin 2)`; finite `P`, `2 ≤ |P|` → `Finset`; `M` → §1.1 `spanningCost` on Tau Ceti `totalWeight`; `S` → §1.2 `steinerCost`.
- Downstream use: sharp constant (`isLeast_planarRatios`), 3 clauses: ratio set → `planarRatios`; lower bound → §6.2; attainment → §6.3. Theorem 2, 4 clauses: disk and intrinsic pseudometric → §3.1 (no carrier at the pins, named in the module docstring); marks and `B` → §2.2 `markedCost`; `S` → §1.2 on the carrier; inequality → §5.2.

Overlap check: read SpanningTreesAndShortestPaths, KMeansAndHierarchicalClustering, TopologicalDataAnalysis, UniformSpanningTreesAndTransferCurrents, LaplacianSpectraAndSpanningTrees; the single-linkage ultrametric is shared with KMeansAndHierarchicalClustering, owner KMeansAndHierarchicalClustering §§3.1, 3.3, 3.5, this roadmap owning the form with repeated labels and the cut and tree formulas, as its Scope says; minimum spanning forests and the minimax property: SpanningTreesAndShortestPaths, whose scope excludes Steiner trees; nothing shared with the other three.

Source independence: 12 passages compared with 2 sources (the preprint at §1, equations (3), (5), (6), (7), "Continuity", Lemmas 4, 7, 8, 10, 13 and §8; Zeng §1), none shared beyond formulas and the standard examples; largest share the preprint, 19 of 20 locators; contents compared with the preprint (§§1–8): independent, since Layer 1 has no section there, §2 is divided among Layers 1, 2 and 3, and §§4–5 and §§7–8 are merged; the remaining order is forced by the `*Needs:*` lines of §§3.2–6.2.

Research link: Theorem 1 is the Steiner ratio conjecture of Gilbert and Pollak (1968); the lattice reduction goes back to Du and Hwang (1992) and the intrinsic polygons to de Wet (2008); the proof is Henriksson's 2026 preprint, with Zeng (2026) a second proposed proof. Rests on the README's references and the two preprints read.

## Not verifiable

- Du–Hwang 1992, Ivanov–Tuzhilin 2012 (Algorithmica) and Gilbert–Pollak 1968 (SIAM): paywalled; cited in the references only, for no stated result.
- de Wet's thesis, Chapter 7: not read; the preprint attributes the intrinsic formulation to that chapter, and no stated result rests on it.
- The reference formalization: its declarations were located by name; its proofs were not run.

## Source issues

- none

## For the human reviewers

- Scope: the headline is the Gilbert–Pollak conjecture. Its only proofs are Henriksson's Zenodo preprint (record 25219998; its abstract says not independently reviewed, AI-assisted) and Zeng's Hexagon preprint of 13 December 2026, which calls its proof proposed.
- Scope: the README states the inequality as a target and `Suggested.lean` proves `gilbert_pollak` from two open statements. The Lean proof the preprint reports was not run in this review.
- Licence: the preprint and `ad-he-nx/gilbert-pollak-lean` are CC BY 4.0. `Suggested.lean` restates that repository's `Challenge.lean` (`mst`, `smt`, `mst_attained`, `smt_attained`, `mst_pos`, the clauses of `TheoremOne`) under other names, with similar docstrings.
- Licence: zenodo.org is in no licence class of the sources service; the record's PDF was read directly from the record.
- Scope: the preprint's "Formal verification" paragraph describes Lean 4.19.0 and files `Statement.lean`, `Audit.lean`; the repository at the cited commit has Lean 4.35.0 and `Challenge.lean`, `Solution.lean`.

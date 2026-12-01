# Review of IncidenceGeometryAndTheCrossingLemma (pull request #3375 at 98c9fa2)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, route and Check was recomputed (the sweep of 1.1 step by step, the averaging identity of 1.3, the orientation signs of 1.4, the constants `4`, `2^{−10}`, `3 · 2^{−37}` and `8192`) and all eight locators were read in Dvir's survey; nothing false was found. There are one small correction and three format notes, none blocking, and one question for the author. Three points are left for the human reviewers: the restriction of the crossing lemma to straight-line drawings, the outside Lean repositories and their licences, and the single-source citation base.

## C01 — 1.3 cites Dvir's Theorem 2.1.5 without saying that it is the stronger statement

A reader of 1.3 alone takes the source to state the straight-line inequality. Dvir's Theorem 2.1.5 (its text, lines 489–492) bounds the crossing number `cr(G)`, the minimum over all drawings with simple curves (lines 457–462), and its proof restricts a drawing with the fewest crossings; 1.3 bounds the crossings of one given straight-line drawing, a consequence of it that the route here proves directly. The `Source:` line of 1.2 (line 165) already says this for Claim 2.1.4. The same clause in the `Source:` line of 1.3 (line 193) would do, for instance: "which states it for the crossing number of a graph over all drawings; the straight-line form is proved here by the same averaging".

## N01 — "(an open roadmap, not on main)" in Scope and ownership dates the text

Line 414 describes the state of another roadmap on one day. "SurfaceTopology states, in its Layer 10, …" says the same and stays true.

## N02 — Theorem 2.2.5 is on p. 17 of Dvir, not pp. 16–17

In the References (line 492): §2.2.3 begins on p. 16, but the statement and the whole proof are on p. 17 (Dvir's text, lines 613–621).

## N03 — A Check could tie `IsLine` to Mathlib's lines

`IsLine` is a bespoke predicate on sets. A Check that the sets satisfying it are exactly the carriers of the affine subspaces of `ℝ × ℝ` with one-dimensional direction (equivalently the `line[ℝ, p, q]` with `p ≠ q`) would exclude a variant that admits the empty set or the whole plane (`a = b = 0`).

## Questions for the author

- The Prior formalization paragraph (lines 431–440) says that `IncidenceBounds.arbitrary_charZero` proves the bound `3(mn)^{2/3} + m + n` over every field of characteristic zero "without `sorry`", and calls it sharper and more general than 2.1. I read the four statements in `Solution.lean` at commit 844228b and they are as described; the file has no `sorry`. Was the repository built, and its axioms inspected? I may not run fetched code, so I could not confirm that the statements are proved from the standard axioms. If not, "states, and according to the repository proves" is the sentence the evidence supports.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.0 `StraightLineDrawing`, `crossingCount` | `K₄` on the unit square; path `0−1−2` plus edge `02` on a line; `(f, f)` | 3 disjoint pairs, 1 meets: count 1; with common ends `1 + 12 = 13`; `(1,0)` on segment: not a drawing; ordered set even | holds | none |
| 1.0 (D1), (D2) | two edges at `u` on one ray; collinear vertex-disjoint overlap | shorter end lies on longer segment: excluded; an overlap puts an end inside the other segment: excluded | holds | none |
| 1.1 edge bound | `n = 2`, one edge; `K₄` at `(0,0),(4,0),(0,4),(1,1)`; collinear; route count | `7 > 6`; `6 + 6 = 12 = 3·4`; `e ≤ n − 1 ≤ 3n − 6` iff `n ≥ 3`; gaps `e − n + z ≤ 2(n−3) + 1`, `z ≥ 1` | holds | none |
| 1.2 linear bound | `n = 0, 1, 2`; `K₄` square; induction step | `e ≤ 0, 0, 1 ≤ 3n`; `6 ≤ 1 + 12`; `e − 1 ≤ cr − 1 + 3n` | holds | none |
| 1.3 crossing lemma | triangle; `n = 0`; `K₉`; `p = 4n/e` | `27/576 > 0` so hypothesis needed; `0/0 = 0`; `36³/(64·81) = 9 ≤ 126`; `e³/(16n²) − 3e³/(64n²) = e³/(64n²)` | holds | C01 (source line only) |
| 1.4 parabola | `o(P_i,P_j,P_k)`; `w<x<y<z`; `n = 0, 4..10` | `(j−i)(k−i)(k−j)`; signs `++`, `−−`, `−+ / +−`: only `{wy, xz}` crosses; `0`; `1,5,15,35,70,126,210`; `C(n,4) ~ n⁴/24 = e³/(3n²)` | holds | none |
| 2.0 `IsLine`, `incidences` | empty sets; unit square and side lines; arbitrary sets in `L` | `0`; `4 · 2 = 8`; without `IsLine`, `n` copies of supersets of `P` give `mn` | holds | N03 |
| 2.1 Szemerédi–Trotter | `m = 0`; `n = 0`; 4 collinear points, 1 line; grid `k ≤ 5`; route | `0 ≤ n`; `0 ≤ 4m`; `4 ≤ 27.08`; `k⁴ = 0.63 (mn)^{2/3}`; `cr ≤ n²/2`, `e ≤ 32^{1/3}(mn)^{2/3} ≈ 3.17(mn)^{2/3}`, `I ≤ e + n` | holds | none |
| 2.2 sharpness | `k = 0, 1, 2, 3`; range of `ax + b` | empty; `(2,1,1)`, `(16,8,16)`, `(54,27,81)`; `2 ≤ ax + b ≤ 2k²`, `k` points per line; `(2k⁶)^{2/3} = 2^{2/3}k⁴` | holds | none |
| 2.3 Beck | `n = 0, 1`, `n ≤ 1024`; route constants | any line, `β·0 ≤ 0`; `1 ≥ n/1024`; `N ≤ 4096n²/k³ + 16n/k`; `2^{14}/2^{16} = 1/4`, `128/1024 = 1/8`; `n(n−1) − 3n²/8 ≥ 3n²/8` iff `n ≥ 4`; `c = 3·2^{−37}` | holds | none |
| 2.4 Elekes | `∅`, `{0}`, `{1,2,4,8}`, `{1,2,3,5}`; route | `0 ≤ 0`; `1 ≤ 8192`; `|A+A| = 10`, `|A·A| = 7`, `1024 ≤ 8192·10⁴`; 16 lines, 4 points each; `N'N⁴ ≤ 4096M⁴`, `N' ≥ N/2`; else `N³ ≤ 32M²` | holds | none |
| Layer examples | `3 × 3` grid, 8 lines; empty graph | `24 ≤ 4·72^{2/3} + 44 ≈ 113.2`; `0 + 6 ≤ 3n` for `n ≥ 3` | holds | none |

- Source locators: 8 of 8 read in Dvir (arXiv:1208.5073v2; printed page = PDF page − 1): Theorem 2.1.1 and the grid (p. 9, lines 305–311), Claim 2.1.4 (p. 13, line 476), Theorem 2.1.5 (p. 13, lines 489–492), §2.1.2 (pp. 12–14), Corollary 2.2.3 and Theorem 2.2.4 (p. 15, lines 550–558), Theorem 2.2.5 (p. 17, lines 613–621; N02).
- Library declarations opened at the pin (9): `segment` (`Mathlib/Analysis/Convex/Segment.lean:50`), `SimpleGraph.edgeFinset` (`Combinatorics/SimpleGraph/Finite.lean:58`), `SimpleGraph.card_edgeFinset_le_card_choose_two` (same file, 144), `SimpleGraph.deleteEdges` (`DeleteEdges.lean:43`), `SimpleGraph.induce` (`Maps.lean:225`), `Finset.sum_pow_mul_eq_add_pow` (`Algebra/BigOperators/Ring/Finset.lean:238`), `Finset.card_le_card_of_injOn` (`Data/Finset/Card.lean:430`), `Set.ncard_coe_finset` (`Data/Set/Card.lean:699`), `Real.rpow_natCast` (`Analysis/SpecialFunctions/Pow/Real.lean:61`). All as the supplier contracts state them.
- Duplication by object: the pinned Mathlib (with `Archive`, `Counterexamples`) and Tau Ceti have no straight-line drawing, graph crossing number, Szemerédi–Trotter, Beck or sum–product statement (Tau Ceti's crossing numbers are of knot diagrams).
- Cross-roadmap citations resolved (2): SieveMethodsAndPrimePatterns, squarefree-ring sum–product over `ℤ/qℤ` (its README on main, line 3496); SurfaceTopology Layer 10, `edge_bound_of_isPlanar` for its rotation-system `IsPlanar` (at its open head). All open heads and main were searched for the roadmap's objects; ownership against open pull requests was checked.
- Overlap check: read SurfaceTopology, GraphReconstruction, PolynomialMethodInCombinatorics; the bound `e ≤ 3n − 6` is owned by SurfaceTopology for combinatorially planar graphs and here only for crossing-free straight-line drawings (different hypothesis, no dependency); PolynomialMethodInCombinatorics excludes the Szemerédi–Trotter theorem from its scope, so this roadmap owns it; nothing shared with GraphReconstruction.
- Supplier order: no `*Needs:*` line names another roadmap. Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `TauCetiRoadmap/IncidenceGeometryAndTheCrossingLemma/Suggested.lean`: eight `sorry` warnings and nothing else. The 12 elaborated signatures were compared with the README statements: no binder lost, the `Fin n` coordinates elaborate as casts through `ℕ`, nothing changed. One-tactic probe on a copy (`rfl`, `trivial`, `simp`, `norm_num`): none of the eight theorems closes. All eight headline theorems of the README are stated; none is declared not statable.
- Pull request text: title and description agree with the head (a new roadmap, Mathlib only, 8 theorems and 4 definitions).

Source independence: 11 passages compared with 1 source (Dvir), none shared; largest share Dvir, 8 of 8 locators; contents compared with Dvir: independent (Layer 1 draws on §2.1.2 and precedes the material of §2.1 because 2.1 needs 1.3; 1.1 and 1.4 are not in the source; §§2.1.1, 2.2.2, 2.2.4 are not taken).

Research link: Layer 1 is the crossing inequality of Ajtai–Chvátal–Newborn–Szemerédi (1982) and Leighton (1981) in straight-line form; Layer 2 is Székely's (1997) proof of Szemerédi–Trotter (1983), with Beck (1983) and Elekes (1997), which Dvir §2.2 says Solymosi (2005) improved. Rests on the README and Dvir §§2.1–2.2.

## Not verifiable

- Székely 1997, Szemerédi–Trotter 1983, Beck 1983, Elekes 1997: cited through Dvir with no locator of their own; not opened.
- The descriptions of atlas-lean and formal-conjectures in the Prior formalization paragraph: the repositories were not opened.
- szemeredi-trotter-lean: the four statements of `Solution.lean` were read at the commit named; the repository was not built.

Automatic checks set aside as false positives: the README names SurfaceTopology, a roadmap that may not be cited as a supplier; at line 414 it is named to mark a boundary, and the text says this roadmap does not depend on it.

## Source issues

- **Misprint** in Dvir, arXiv:1208.5073v2, at §2.1, opening sentence, p. 9: the source says L is a finite set of points of the plane; it should be a finite set of lines; affects nothing.
- **Misprint** in Dvir, arXiv:1208.5073v2, at Theorem 2.2.4, last two sentences of the proof, p. 15: the source says about n² points lie on lines with at most C points and concludes a number of lines of order n/C², linear in n; it should be n² pairs of points and order n²/C² lines, quadratic in n; affects nothing.
- **Error** in Dvir, arXiv:1208.5073v2, at Claim 2.1.4, p. 13: the source says the crossing number strictly exceeds |E| − 3|V| for every graph; it should exclude the graph with no vertices (0 > 0 fails) or be non-strict; affects nothing.

## For the human reviewers

- Scope: the crossing lemma (1.3) is stated for straight-line drawings only; Dvir's Theorem 2.1.5 is for the crossing number over all drawings. The README excludes curved drawings and Euler's formula (lines 420–421).
- Licence: the Prior formalization paragraph (README lines 426–460) names an AGPL-3.0 repository and atlas-lean (Apache-2.0 with a notice on machine-learning use), and says the route of 1.1 shares the charging idea of atlas-lean's `exists_small_degree`. I did not compare `Suggested.lean` with these repositories.
- Scope: all eight locators are in one source, a survey read on arXiv; the four primary papers are cited through it.

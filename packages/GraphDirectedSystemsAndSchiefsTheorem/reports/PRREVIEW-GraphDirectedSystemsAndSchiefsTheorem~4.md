# Review of GraphDirectedSystemsAndSchiefsTheorem (pull request #3908 at c4c811b)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and no finding remains. The existence and uniqueness of the attractor of a graph-directed system (3.2) is a target again, stated in `Suggested.lean` with the hypotheses of the README, and its route, its six Checks and the Mathlib declarations it names were recomputed and hold at the pin. There are one small correction and one format note, neither blocking; four licence observations are left to the human reviewers, as before.

## C01 — The docstring of `GraphIFS.existsUnique_isAttractor` reads as if the source's Theorem 1 were for Lipschitz maps with ratios in `(0, 1)`

In `Suggested.lean` (the docstring before the theorem of Layer 3) the locator is "(Mauldin and Williams 1988, Theorem 1, for Lipschitz maps with ratios in `(0, 1)`)". The source's Theorem 1 is for geometric constructions: similarity maps of `ℝᵐ`, compact sets `Jᵢ` with nonempty interior, and cycle products below `1` (`MauldinWilliams1988` lines 41–53 and 73–75). The README's 3.2 gives the source's setting correctly ("for compact subsets of `ℝᵐ` and cycle products below `1`"). The docstring would say the same with "Theorem 1, there for similarities of `ℝᵐ` and cycle products below `1`; here for Lipschitz maps with ratios in `(0, 1)`".

## N01 — `Finite.of_surjective` stands in the supplier contracts without its file

In "From Mathlib" it follows the entry of `Mathlib/Topology/MetricSpace/HausdorffDistance.lean` on a continuation line; it is in `Mathlib/Data/Fintype/EquivFin.lean`.

## Previous findings

- R01 — repaired: "### 3.2 Existence and uniqueness … Prove `GraphIFS.existsUnique_isAttractor`: `G` has exactly one attractor", with a *Route.*, a *Needs:* line, and the theorem in `Suggested.lean`; Summary, Scope, Dependencies and module docstring changed with it.
- C01 (previous) — repaired: the locator of 2.1 now says Theorem 9.6.1 "states that positive measure gives the open set condition" and that the strong condition "is observed in step (5) below".
- N01 (previous) — repaired: 5.2 and the contracts name `dimH_iUnion` (countable index type).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.2 `GraphIFS.existsUnique_isAttractor` (README and Lean) | empty `V`; vertex without edge; empty `X`; `(0,1]` with `x/2`; all systems on `{0,1,3}` | `ι` empty, one (empty) family; empty union ≠ nonempty; no nonempty set; `m/2 < m = min K`; 8578 systems: 6356 with exactly one attractor, 2222 with none, 0 exceptions | true; hypotheses each needed | C01 (docstring only) |
| 3.2 Check on `{0,1,3}` | self-maps with `|f x − f y| < |x − y|`; count of systems | 5 maps (`f 0 = f 1 = a`, `f 3 = b`, `|a − b| ≤ 1`); `1 + 156 + 8421 = 8578` (zero, one, two vertices; 0–3 edges) | as stated | none |
| 3.2 route | `S` on `V → NonemptyCompacts X`; uniqueness for families `V → Set X` | `V` finite by `Finite.of_surjective`; sup metric and completeness instances resolve at the pin; `fixedPoint_unique'` needs only `MetricSpace` | sound | none |
| 2.1 locator (changed sentence) | Theorem 9.6.1 against the three-way equivalence | source: positive measure ⇒ open set condition only; strong form from step (5), `V ⊇ f_v(K)` | sentence now exact | none |
| 5.2 last bullet | finite family `K v` | `dimH_iUnion : dimH (⋃ i, s i) = ⨆ i, dimH (s i)` for countable `ι` | correct name | none |

The rows for the untouched statements stand as in the previous review, of `68557c2`.

- Source locators checked against the text: 2 (Mauldin and Williams, Theorem 1 on printed p. 812, `MauldinWilliams1988` lines 72–75; its proof, line 207; the setting, lines 41–53).
- Library declarations checked at the pin by `#check`: `Metric.hausdorffEDist_iUnion_le`, `ContractingWith.fixedPoint_unique'`, `ContractingWith.fixedPoint_isFixedPt`, `Finite.of_surjective`, `dimH_iUnion`; instances `MetricSpace` and `CompleteSpace` on `V → NonemptyCompacts α` (finite `V`) resolve; `CompleteSpace (NonemptyCompacts α)` is in `Mathlib/Topology/UniformSpace/Closeds.lean`, the metric in `Mathlib/Topology/MetricSpace/Closeds.lean`.
- Elaboration: `Suggested.lean` gives 8 `sorry` warnings and nothing else; `#check @GraphIFS.existsUnique_isAttractor` shows `[CompleteSpace X] [Nonempty X] [Finite ι]` and `hsrc` in the signature, equal to the README's hypotheses; `simp`, `rfl`, `infer_instance`, `simp_all` do not close it.
- Duplication: no graph-directed system in the pinned Tau Ceti; among the roadmaps on main and the open roadmap pull requests only FractalGeometry's Scope names them, as outside it. This roadmap is the owner of 3.2.
- Dependency check: `depcheck: 51 roadmaps, 245 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder. The automatic checks all pass on this head.
- Pull request text: title and description agree with the head (8 theorems, 3.2 a target with the contraction-mapping route, the 8578-system enumeration, the formal-papers credit).

Overlap check: read FractalGeometry, ProjectionsSlicesAndKakeya, AnalysisOnTheSierpinskiGasket (main), SelfAffineCarpets, DimensionOfBrownianPaths, DimensionOfMeasuresAndDigitSets (open), as in the previous review and searched again for graph-directed systems; shared objects are the iterated function system, its attractor, the similarity condition, the open set condition and the similarity dimension, owner FractalGeometry, copied and cited here; nothing else shared.

Source independence: changed passages only; 3 passages compared with 2 sources (3.2 statement and route against Mauldin and Williams Theorem 1 and its proof; the 2.1 locator sentence against Bishop and Peres Theorem 9.6.1), none shared; largest share MauldinWilliams1988, 10 of 17 locators; no layer added, removed or reordered, so the arrangement stands as compared before: independent.

Research link: Layer 2 is the theorem of Schief 1994 (after Bandt and Graf 1992), whose corollary Bishop and Peres relate to self-similar tilings (Kenyon 1997); Layers 3–5 are the dimension theorem of Mauldin and Williams 1988 for strongly connected graphs. Rests on the README and on Bishop and Peres, Section 9.6.

## Not verifiable

- Schief 1994 (Proc. Amer. Math. Soc. 122): not read; the README cites it only through Bishop and Peres.
- The outside statement `Dynamics.existsUnique_gdAttractor` was not opened again in this round; the previous review read it at the commit the Scope names.

## Source issues

- none

## For the human reviewers

- Licence: the main source of Layers 1 and 2 is the draft of 1 December 2015 of Bishop and Peres on the first author's course page; its numbering and pages may differ from the published book (README References).
- Licence: the Mauldin and Williams text is a journal scan hosted on the first author's page (README References).
- Licence: the route of 2.1 keeps the five-step division and the notation of the source's proof (`Γ(v)`, `G`, `G*`, `π_b`, `θ`, `δ`); no sentence is shared (`BishopPeres` lines 12373–12455).
- Licence: `GraphIFS.existsUnique_isAttractor`, `strictAnti_perronRoot`, `perronRoot`, `weightMatrix`, `wordMap` share name stems with google-deepmind/formal-papers (`MetricGraphDirected.lean`, `GeometricGraphDirected/Dimension.lean`); the statements differ (separate functions or a simple graph there, the structure `GraphIFS` here).

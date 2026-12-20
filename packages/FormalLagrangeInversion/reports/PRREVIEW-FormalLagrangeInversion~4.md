# Review of FormalLagrangeInversion (pull request #6060 at 4610b53)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 446 changed lines since `04537b0`. Accepted: the word expansion added to 5.2 and the new sections 7.4–7.6 were recomputed by enumeration of all rooted forests on at most five vertices (the polynomial for every root set, the sums by number of roots, the counts by numbers of children and by type) and by series to degree 8, and no statement was found false or unsupported; the fifteen new statements elaborate at the pins and none closes in one tactic. There are five small corrections (three of them on text this pull request does not touch) and two format notes, none blocking. The locators into Stanley EC2, Drmota and Comtet could not be read, and that and one licence question are left to the human reviewers.

## C01 — The description does not say that FormalLagrangeInversion gains a supplier

The description lists the new supplier of SymbolicMethodAndCombinatorialClasses, SymmetricFunctions, TuttePolynomialAndArrangements and ClassicalGroups, and for this roadmap says only "§§7.4–7.6 (the forest polynomial with prescribed roots), and the word expansion of §5.2 as a named theorem". At this head 7.4 and 7.5 need DirectedMatrixTreeAndBEST 1.2 and 2.1, a roadmap the README on `main` does not cite, and the supplier contracts gain a section for it. Add "New supplier: DirectedMatrixTreeAndBEST (§§1.2, 2.1)" to that bullet.

## C02 — The edge-set bridge of 7.4 is stated on the local copy of `rootedForests`, while the contract added for 7.4 names Tau Ceti's declaration

The supplier contracts now list Tau Ceti's `SimpleGraph.rootedForests` (`TauCeti/Combinatorics/SimpleGraph/RootedForest.lean`) for 7.4, and `bijOn_treeEdges` is stated on that file's `SimpleGraph.spanningTrees`; but `bijOn_forestEdges` (`Suggested.lean`, line 773) has as its target `LaplacianSpectraAndSpanningTrees.SimpleGraph.rootedForests`, the verbatim copy the file declares for 7.3. The two definitions have the same body (acyclic, and every vertex joined to exactly one vertex of `R`), so nothing is false; a reader cannot tell from the contract which carrier the theorem is about, and the two bridges of one section are on carriers of different origin. It would be enough to say in the contract line that 7.4 is stated on the copy, as 7.3 is; or to state `bijOn_forestEdges` on the Tau Ceti declaration, which the file already imports.

## C03 — Untouched text: `Suggested.lean`, the proof of `isUnit_coe_lagrangeSolution` (line 497) gives a warning that is not `sorry`

Elaborating the file at the pins prints "`simp` already closes the goal" for the `simpa [coeff_one_lagrangeSolution] using …` in that proof, so `sorry` is no longer the file's only warning. The line is the same on `main`. Replacing the `simpa … using …` by `simp [coeff_one_lagrangeSolution]` removes it.

## C04 — Untouched text: `Suggested.lean`, `eq_powOf_iff` and `powOf_neg_mul_powOf` follow in one step from their neighbours

As the review of the text now on `main` recorded: the first closes by `rw [← logOf_powOf hf a]; exact (logOf_inj hg (constantCoeff_powOf hf a)).symm`, the second by `rw [← powOf_add hf, neg_add_cancel, powOf_zero]`. They would sit with the thirteen proved sanity checks, or say in their docstrings which target they are corollaries of.

## C05 — Untouched text: README 5.3 (line 640) and 4.5 (line 487) cite Gessel without the restriction under which he states the result

Gessel's Lemma 4.5.2 assumes the sum is `−k < 0` (Gessel2016 line 1693), while 5.3 is stated for all `k, n ≥ 0`; his Theorem 2.1.1 is over an integral domain containing `ℚ` with `n ≠ 0`, a qualifier 4.1, 4.2 and 4.4 carry and 4.5 does not. Adding "for `k ≥ 1`" and "over an integral domain containing `ℚ`, for `n ≠ 0`; in general by the route below" makes the two citations say what the source proves.

## N01 — Four locators are marked as unverified only in comments that the rendered page does not show

In 7.4 and 7.5 (lines 888, 956, 957, 973) the locators into Drmota, Pitman and Comtet carry a hidden marker, so a reader of the page takes them as checked. Say it in the References entries instead ("page numbers not checked against the text"), or drop the marker where the text has been read: Pitman's forest volume formula was found in the author's preprint (§9.1 there, his formula for forests with root set `R` weighted by numbers of children), with the statement 7.5 gives; only the printed page 208 was not confirmed.

## N02 — Untouched text: one docstring and two section comments of `Suggested.lean`

The docstring of `logOf_powOf` (line 158) also asserts the uniqueness that is `eq_powOf_iff`; the comments "Layer 5: the cycle lemma, plane trees and forests" and "Layer 7: tree series" carry other titles than the README's "the cycle lemma and plane trees" and "tree series and forest counts".

## Verified sound

Previous review (of pull request #4333, at 051a80f, whose text is now on `main`): no findings. Its remarks at this head: C01 (two one-step statements) not repaired, untouched text, C04 here; C02 (two Gessel citations) not repaired, untouched text, C05 here; N01 (docstring of `logOf_powOf`) and N02 (two section comments) not repaired, untouched text, N02 here.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 5.2 word expansion | symbolic `φ_d`, `0 ≤ k ≤ 3`, `0 ≤ n ≤ 6`; `k = 2, n = 3`; `k = 0` | all 28 equal; codes `(0,1,0)`, `(1,0,0)`, sum `2φ₀²φ₁`, `(0,0,1)` no code; `1` at `n = 0`, else `0` | holds | none |
| 7.4 parent functions, counts | all `p : V → Option V`, `#V ≤ 5` | `1, 1, 3, 16, 125, 1296` forests; `#V = 3`: `9, 6, 1` by roots; `∑ children + #roots = #V` always | holds | none |
| 7.4 `bijOn_forestEdges` | `V = ∅`; `R = ∅`, `V ≠ ∅`; `V = {1,2,3}`, `R = {1,3}` | one `p`, target `{∅}`; both sides empty; edge sets `{12}`, `{23}` | holds | C02 (carrier) |
| 7.4 `bijOn_treeEdges` | `V = ∅`; `#V = 3` over all `R` | `treeEdges = ∅`, the one-vertex tree; `16` forests, `16` trees on four vertices | holds | none |
| 7.5 forest polynomial | every `R`, `n ≤ 5`, symbolic `x`; `R = V`; `R = ∅` | all equal; `n = 3`, `R = {1}`: `x₁² + x₁x₂ + x₁x₃`; `1`; `0 = 0` | holds | none |
| 7.5 given number of roots | `1 ≤ k ≤ n ≤ 5` | all equal `C(n−1, k−1) σⁿ⁻ᵏ`; `k = n`: `1` | holds | none |
| 7.5 all forests, weight `u` per root | `1 ≤ n ≤ 5`; `n = 0` | `u(u + σ)ⁿ⁻¹` in all; count `(0+1)^(0−1) = 1` with truncated exponent | holds | none |
| 7.5 counts by `δ` and root set | all `δ`, `R`, `k < n ≤ 5` | `N ∏δ! = (∑_R δ)(n−k−1)!` in all; `R = ∅`: `0 = 0` | holds | none |
| 7.5 counts by `δ`, `k` roots | all `δ`, `1 ≤ k ≤ n ≤ 5`; `k = 0`, `n ≥ 1` | all equal; `δ = (1,1,0)`: `2`; without `k ≥ 1`: `0 ≠ C(n−1,0)·multinomial` | holds, hypothesis needed | none |
| 7.5 types | all types, `1 ≤ k ≤ n ≤ 5` | all equal; `{2,0,0}`: `3·2!·2! = 12`, `{1,1,0}`: `6·2! = 12`, right side `12` | holds | none |
| 7.5 route | row of the Laplacian at `v ∉ R`; rank-one determinant | `σδ_vu − x_u`; `σᵐ − σᵐ⁻¹∑_{u∉R}x_u = σᵐ⁻¹∑_R x` | route sound | none |
| 7.5 Abel Check | `n = 1, 2`; `a_0 = 0` | `u + v`; `(u+v)(u+v+2)` both sides; `0 ≠ u + v` | holds | none |
| 7.6 powers of `T` | `0 ≤ k ≤ 8`, `n ≤ 8` | `[Xⁿ]Tᵏ = k! p_k(n)/n!` in all; `[X³]T² = 2 = 2·6/6`; `[X²]T² = 1 ≠ 1/2` | holds | none |
| 7.6 exponential | `n ≤ 8` | `[Xⁿ]e^T = (n+1)ⁿ⁻¹/n!`: `1, 1, 3/2, 8/3, 125/24` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 | BienaymeGaltonWatsonTrees 2.1 | yes, on `main` | yes: `IsForestCode r w` iff `w` is the degree word of a unique forest of `r` trees | |
| 7.4 | DirectedMatrixTreeAndBEST 1.2 | yes, on `main` and at this head | yes: `IsArborescence r p` as `p r = r` and every vertex reaching `r` | realised by Tau Ceti `TauCeti.IsArborescence` |
| 7.4 | LaplacianSpectraAndSpanningTrees 2.1 | yes, on `main` | yes: `rootedForests G R`, `spanningTrees G` | |
| 7.5 | DirectedMatrixTreeAndBEST 2.1 | yes, on `main` and at this head | yes: the minor of the out-degree Laplacian is the arborescence sum, over every commutative ring, loops allowed | realised by `TauCeti.det_submatrix_outLaplacian` |

- Source locators checked against the text: Gessel2016 §4.5 with Lemmas 4.5.1 and 4.5.2 (lines 1670–1709) supports the word expansion, with suffix codes in place of depth-first words; Pitman's preprint at the author's page, the forest volume formula (line 6237) and the count of forests of `k` rooted trees (line 1111), support 7.5 and 7.6. Printed pages not confirmed.
- Library declarations opened at the pin: Tau Ceti `TauCeti.IsArborescence`, `TauCeti.arborescenceSum` (`TauCeti/Combinatorics/Digraph/Arborescence.lean`), `TauCeti.det_submatrix_outLaplacian` (`TauCeti/Combinatorics/WeightedDigraph/MatrixTree.lean`), `SimpleGraph.spanningTrees`, `SimpleGraph.rootedForests` (`TauCeti/Combinatorics/SimpleGraph/RootedForest.lean`); Mathlib `Matrix.det_one_add_replicateCol_mul_replicateRow`, `Nat.multinomial`.
- Elaboration: `Suggested.lean` exit 0, 65 `sorry` warnings and the one warning of C03. `#check` of the fifteen new statements read against the README: every hypothesis is a binder, the quotients of 7.6 are taken in `ℚ`, none lost. One-tactic probe (`simp` with the new definitions unfolded, `rfl`, `exact?`, `omega`, `decide`) on the fourteen new statements of Layer 7: none closes.
- Dependency check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 04537b094da9`.
- Record: the README at the merge base has 7 layers; the head keeps every layer and section id and removes no heading and no declaration. The one file changed outside the folders of the pull request records the classification of the changed sections (5.2 and Layer 7 as strengthened), as the repository's rule for changing a section asks.
- Duplication: no rooted forests as parent functions, forest polynomial, counts by numbers of children or `(n + 1)ⁿ⁻¹` in the pinned libraries, on `main` or at an open head; SpanningTreesAndShortestPaths 5.2 prescribes graph degrees of unrooted trees.
- Consumers named by the change: PlaneTreesAndDissections cites §§4.1, 4.3, 5.2, 5.3, 7.1 and ExponentialStructuresAndPartitionLattice leaves labelled rooted forests to §§7.4–7.6, both at this head.
- Downstream use: the forest polynomial, 5 clauses: `V` finite → binder; rooted forest → 7.4 `IsRootedForest` on Tau Ceti `IsArborescence`; root set `R ≠ V` → `rootSet`, hypothesis; weight by children → `numChildren`; commutative semiring → binder. In `Suggested.lean`.

Overlap check: read RandomMappingsAndFunctionalGraphs, FiniteOperatorCalculus (open), BellPolynomialsAndRiordanArrays, ExponentialFormulaAndLabelledStructures, DirectedMatrixTreeAndBEST (main); nothing shared: RandomMappingsAndFunctionalGraphs cites 7.2 and 7.3 and states no forest polynomial; Abel's identity is FiniteOperatorCalculus's and appears here in a Check only; the exponential formula is ExponentialFormulaAndLabelledStructures'; arborescences and the directed matrix-tree theorem are DirectedMatrixTreeAndBEST's, cited.

Source independence: changed passages only; 3 passages compared with 2 sources (Gessel2016 §4.5 against the word expansion; Pitman's preprint against the statements of 7.5 and 7.6), none shared; largest share Stanley EC2, unreadable; the diff adds no layer, so contents were not compared.

Research link: the forest polynomial and the counts by numbers of children are Stanley EC2 §5.3 and Pitman's forest volume formula (Pitman 2006), which Pitman uses for random forests and the additive coalescent; the README's sources and Pitman's preprint. RandomMappingsAndFunctionalGraphs uses 7.2 and 7.3.

Scope: mainstream mathematics — the additions are in Stanley, *Enumerative Combinatorics* 2 (Cambridge University Press, as the README gives it; not read), Pitman, *Combinatorial Stochastic Processes* (Springer LNM 1875, 2006; author's preprint read) and Gessel, *J. Combin. Theory Ser. A* 144 (2016; arXiv version read). None is the pull request author's.

## Not verifiable

- Stanley EC2, §5.3: Propositions 5.3.1 and 5.3.2, Theorem 5.3.4, Corollary 5.3.5, (5.40), (5.46), (5.47) (sampled 7.4, 7.5, 7.6): no legal copy found; neither edition was read.
- Drmota, pp. 311–312 (7.4, 7.5): the text at the author's page is a 26-page survey that is not the handbook chapter; the chapter was not read.
- Comtet, pp. 128–130 (a Check of 7.5): not held; the identity was verified by computation for `n = 1, 2`.
- Pitman, (1.56), p. 29 and p. 208: the statements were found in the preprint, whose numbering differs; the published numbers and pages were not confirmed.
- Journal pages 243–244 of Gessel: only the arXiv version was read.
- The Axiom repository named under *Prior formalization*: not opened.

Automatic checks set aside as false positives: the check that every backticked name of the roadmap's own is declared in the Lean file flagged a Mathlib lemma on the finiteness of substitution sums whose name ends in a prime, which exists at the pin and is pinned by `#check`; the check that nothing changes outside the roadmap folders flagged the record that classifies this pull request's changes to existing sections, which the repository's rule for changing a section requires.

## Source issues

- none

## For the human reviewers

- **Not tested.** Stanley EC2 carries 7.4–7.6 (and the largest share of the README's locators) and could not be read in either edition: its numbers, pages, wording and arrangement were not compared.
- **Licence.** The README (*Prior formalization*) names AxiomMath/EnumerativeCombinatorics (stated Apache-2.0, commit 21382f1) as prior work for 7.4–7.6; the repository was not opened, so the new declarations were not compared with it.

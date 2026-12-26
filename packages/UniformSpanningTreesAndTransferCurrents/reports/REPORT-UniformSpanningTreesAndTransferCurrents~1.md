Triage (claude) of REPORT-UniformSpanningTreesAndTransferCurrents~1 at d72692a
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/UniformSpanningTreesAndTransferCurrents/README.md`
(unchanged between the reporter's commit and main for these passages) says three things about the
product weight:

- Conventions, "Spanning trees and forests": the weight `forestWeight w F = Π_{e ∈ F} w e` "is that
  of LaplacianSpectraAndSpanningTrees 2.1, copied verbatim", and `w(F)` abbreviates
  `forestWeight N.edgeCond F`.
- 1.1 (the anchor): "Copy verbatim, from LaplacianSpectraAndSpanningTrees 2.1, the product weight
  `forestWeight`", in a sentence that takes the other objects "as Tau Ceti implements them".
- "From TauCetiRoadmap.LaplacianSpectraAndSpanningTrees": "2.1: `forestWeight`, copied verbatim (in
  its `SimpleGraph` namespace)".

`TauCetiRoadmap/UniformSpanningTreesAndTransferCurrents/Suggested.lean` carries the local copy
`def forestWeight (w : Sym2 V → ℝ) (F : Finset (Sym2 V)) : ℝ := ∏ e ∈ F, w e` and its header says
the copy "is to be replaced by that declaration", that is, by a library declaration implementing
LaplacianSpectraAndSpanningTrees 2.1. So the roadmap asserts more than a notation: it asserts that
a supplier declaration `forestWeight` exists, or will exist, for the copy to be identified with.

What I checked myself.

1. The supplier roadmap does name the object: `TauCetiRoadmap/LaplacianSpectraAndSpanningTrees/README.md`
   2.1 lists `forestWeight w F = ∏_{e ∈ F} w e` among its definitions, and its `Suggested.lean` has
   the same one-line `def`. The local copy in this roadmap's `Suggested.lean` is character for
   character that definition. Read against the supplier *roadmap* alone, the anchor is accurate.
2. The supplier's implementation does not have it. In the pinned Tau Ceti (`f98bd9c`) a search for
   `forestWeight` over the whole library returns nothing, but that pin predates the relevant files,
   so I read them at the merge commit `68351b5` named in the job (as data):
   - `TauCeti/Combinatorics/SimpleGraph/LapMatrix/MatrixTree.lean`: the rooted-forest theorem is
     stated with `∑ F ∈ G.rootedForests R, ∏ e ∈ F, w e`; no `forestWeight`.
   - `TauCeti/Combinatorics/SimpleGraph/RootedForest.lean`: the deletion bijection is stated with
     `∏ e ∈ T, w e` and `∏ e ∈ F, w e`; no `forestWeight`.
   - `TauCeti/Combinatorics/ElectricalNetwork/SpanningTree.lean`: `det_groundedLaplacian`,
     `effResistance_eq_sum_rootedForests_div`, `sum_prod_edgeCond_mem_div` and the positivity lemma
     `sum_prod_edgeCond_pos_iff` are all stated with `∏ e ∈ F, N.edgeCond e`; no `forestWeight`.
   - `TauCeti/Combinatorics/ElectricalNetwork/UniformSpanningTree.lean` (the reporter's file): `ust`
     and its mass formulas are stated with the same inline product.
   I did not search the whole Tau Ceti tree at `68351b5`, only these four files, which are where
   the 2.1 and 3.1 objects of the supplier live.
3. The supplier's own status file,
   `TauCetiRoadmap/LaplacianSpectraAndSpanningTrees/STATUS.md` (up to Tau Ceti `02914fb`), records
   its Layer 2 and Layer 3 as done. The implementation of 2.1 is therefore finished, and it chose
   the inline product; the name of the edge-probability theorem changed accordingly
   (`sum_forestWeight_mem_div` in the supplier roadmap, `sum_prod_edgeCond_mem_div` in Tau Ceti).
   No library `forestWeight` is pending.

Conclusion. The mathematics is not in question: `forestWeight w F` unfolds by definition to
`∏ e ∈ F, w e`, so every statement of this roadmap is the same statement either way, and nothing
false is asserted about spanning trees. What is wrong is the supplier contract. The roadmap takes
spanning trees, rooted forests, voltages and currents "as Tau Ceti implements them", but takes the
weight from the supplier roadmap's text, and promises in `Suggested.lean` a replacement by a
declaration that the completed supplier layer does not provide. A contributor following 1.1
literally would add a new named definition in the `SimpleGraph` namespace that the supplier
deliberately does not have, and every later statement (`ust`, 2.1, 2.2, 3.x, 4.1) would then fail
to match the supplier theorems it rewrites with (`effResistance_eq_sum_rootedForests_div`,
`sum_prod_edgeCond_mem_div`, `sum_prod_edgeCond_pos_iff`) except after unfolding. This is right in
substance and imprecise as a contract, closer to `stale-name` than to `false-statement`; it is
confirmed on that footing. `STATUS.md` of this roadmap also lists "the copied product weight
`forestWeight`" as missing work, which the same correction removes.

Taken from the reporter and verified: the absence of `forestWeight` in `SpanningTree.lean` and the
four declaration names. Taken from the reporter and not relied on: nothing else. The report
contains no instruction-like text.

Outside this report, noted for the person who answers it: the same name survives in
`TauCetiRoadmap/LaplacianSpectraAndSpanningTrees/README.md` 2.1 and 3.1
(`forestWeight`, `sum_forestWeight_mem_div`) and is cited by
`TauCetiRoadmap/SquaredRectanglesAndElectricalNetworks/README.md`; those are separate roadmaps and
are not changed by this correction.

## Correction

No item is deleted; the items below are restated so that the weight is the supplier's object as
Tau Ceti implements it, the product of the conductances written inline.

`TauCetiRoadmap/UniformSpanningTreesAndTransferCurrents/README.md`:

- Conventions, "Spanning trees and forests". Say that the weight of an edge set `F` is the product
  `∏ e ∈ F, N.edgeCond e` of its conductances, which is how Tau Ceti states the objects of
  LaplacianSpectraAndSpanningTrees 2.1 and 3.1 (no named weight function); that `w(F)` abbreviates
  this product and `Z = Σ_T w(T)` over the spanning trees; and that `Z > 0` exactly on a connected
  network, citing Tau Ceti's `TauCeti.ElectricalNetwork.sum_prod_edgeCond_pos_iff` beside
  `SimpleGraph.numSpanningTrees_pos_iff`. The prose notation `w(F)`, `w(T)`, `Z` in Layers 1 to 4
  stays as it is.
- Layer 1, 1.1. Replace the sentence that asks for a verbatim copy of `forestWeight` by: the
  weight `w(F)` is the inline product of the Conventions, with nothing to define or copy. The
  definition of `ust` is unchanged in content: the sum over spanning trees `T` of
  `ENNReal.ofReal (w(T)/Z) • Measure.dirac T`, with `w(T)` and `Z` written as products.
- Layer 4, 4.1. Rename the target `sum_cond_mul_forestWeight_treeStep` so that it does not mention
  a declaration that does not exist, for instance `sum_cond_mul_prod_edgeCond_treeStep`, following
  the supplier's `sum_prod_edgeCond_mem_div`; its statement
  `Σ_r Σ_{T : treeStep T r r' = T'} c(r, r') w(T) = c(r') w(T')` is unchanged.
- Exact supplier contracts, "From TauCetiRoadmap.LaplacianSpectraAndSpanningTrees". Restate the
  2.1 item as: spanning trees and rooted forests as edge sets and the product weight
  `∏ e ∈ F, N.edgeCond e`, all used as Tau Ceti implements them, with no copied definition. The
  3.1 item `effResistance_eq_sum_rootedForests_div` keeps its statement; it may now be cited in its
  Tau Ceti form `TauCeti.ElectricalNetwork.effResistance_eq_sum_rootedForests_div` once the pin
  includes it.

`TauCetiRoadmap/UniformSpanningTreesAndTransferCurrents/Suggested.lean`:

- Remove the "Local copy: LaplacianSpectraAndSpanningTrees, 2.1" section (the `def forestWeight`
  and its `open`), and the header paragraph saying that the copy is to be replaced by a supplier
  declaration; say instead that the weight is the inline product of conductances.
- In `ust`, in the forest formula for voltages and in the Layer 4 stationarity theorem, write
  `∏ e ∈ F, N.edgeCond e` (respectively over `T`, `T'`) where `forestWeight N.edgeCond F` stands,
  and rename the Layer 4 theorem as in the README. The statements are definitionally the ones
  pinned now.

`TauCetiRoadmap/UniformSpanningTreesAndTransferCurrents/STATUS.md` is generated; its mention of a
missing `forestWeight` goes away when it is regenerated against the corrected README.

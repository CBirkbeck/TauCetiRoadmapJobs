# FIX-RT-RestrictionToSynchronizedIntervalsPartII~2

This round repairs red-team round 2. Pass a (verdict accepted) raised no finding, one small correction (C01) and one format note (N01). Pass b (verdict accepted) raised no finding, one small correction (C01) and two format notes (N01, N02). Each of the five items has its own section below, and the evidence follows them. Every correction and note was checked before it was applied:
- against the pinned Tau Ceti (the declarations of a/C01);
- against the board designs of HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII (a/N01, b/N02);
- against the open heads of InterpolationAtRetainedPlacesPartIII and PressureLawsAndTaggedPacketsPartV (b/N01);
- against OAI26BSD Definition 3.63 (b/C01).

Four are applied as proposed; b/N02 is applied with a corrected locator for idx. None is disputed. `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are unchanged, and no Lean statement changed.

## RT-RestrictionToSynchronizedIntervalsPartII~2a/C01 (small correction) — applied

The comparison of 2.6, "Already in the libraries" and "From Tau Ceti" now name the pinned `TauCeti.leftCornerGL` family, `TauCeti.columnRowFixingSubgroup`, `TauCeti.affineGroup` (the transposed family) and the block factorisation of Elementary.lean. The docstring of `payloadMat_mul_injective_range` identifies its third conjunct with `columnRowFixingSubgroup R ∅ (range inr)`. 2.6(c) stays a target.

## RT-RestrictionToSynchronizedIntervalsPartII~2a/N01 (format note) — applied

The Needs line of 3.11 and the Dependencies of Layer 3 now add HyperfiniteLengthCategoriesPartII 2.6, the residue field whose value map val the mooring of 3.11(a) uses. That section was already in its supplier's contract; the section check finds no cycle.

## RT-RestrictionToSynchronizedIntervalsPartII~2b/C01 (small correction) — applied

Item 1 of the Relation, old: "lists of packets of bits, each with one inert bit, on which a permutation of the packet alphabet acts fixing the inert bits". New: flags indexed by vectors and lists of working packets, each packet's inert bit fixed while alphabet permutations act packetwise. At most four consecutive words now match Definition 3.63.

## RT-RestrictionToSynchronizedIntervalsPartII~2b/N01 (format note) — applied

The Conventions, old: rack, deck and radio "are not those of InterpolationAtRetainedPlacesPartIII or PressureLawsAndTaggedPacketsPartV". New: the rack is not that of InterpolationAtRetainedPlacesPartIII, and the deck and the radio are not those of PressureLawsAndTaggedPacketsPartV, as their open heads bear out.

## RT-RestrictionToSynchronizedIntervalsPartII~2b/N02 (format note) — applied differently

of(L₀) in the first Check of 3.11 now cites HyperfiniteLengthCategoriesPartII §1.2(b), as proposed. For idx the proposed §5.14(d) only uses it ("idx > 0 is infinite"); the Conventions' first witness cites HyperfiniteLengthCategories §3.6(e), the clause that defines idx with std(n) < idx for every n.

## Evidence for the corrections and notes

- **a/C01 (small correction): applied.** The pin has the matrices [a, y; 0, 1] of size n + 1 and the image as a named subgroup. It also has the transposed family [g, 0; u, 1] and the matrix of 2.6(a). These are now named in three places:
  - the comparison of 2.6;
  - "Already in the libraries" in Scope and ownership;
  - "From Tau Ceti", with files and hypotheses.

  The docstring of `payloadMat_mul_injective_range` also names them. The comparison adds two more declarations of the pin that the review did not name: `Matrix.GeneralLinearGroup.toBlocks₁₁GL` and `Matrix.GeneralLinearGroup.eq_fromBlocksGL_mul_upperBlockGL`. Together they carry the argument on the image of 2.6(c) for all finite I and K. 2.6(c) stays a target, as the review says. The pin has no injective homomorphism from Mathlib's semidirect product onto the upper family for all finite K, and no statement over a noncommutative ring obtained by transposition.

  The Lean statement keeps its set-builder third conjunct, which the review calls correct. The docstring says that this set is `TauCeti.columnRowFixingSubgroup R ∅ (Set.range Sum.inr)`. That identity was checked by hand through `TauCeti.mem_columnRowFixingSubgroup_iff`: at P = ∅ the condition reduces to M(inr k, inl i) = 0 and M(inr k, inr k′) = δ_(kk′). It was not checked in Lean, because the module `TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.ColumnRowFixing` has no object file at the pin and the brief allows building only modules that `Suggested.lean` imports.
- **a/N01 (format note): applied.** 3.11's Needs line and the Dependencies of Layer 3 add HyperfiniteLengthCategoriesPartII 2.6, the residue field with val that the mooring of 3.11(a) uses. That section is already listed under its supplier's contract, and the section check finds no cycle.
- **b/C01 (small correction): applied.** Item 1 of the Relation, old: "works with lists of packets of bits, each with one inert bit, on which a permutation of the packet alphabet acts fixing the inert bits". New: "indexes the flags of a certificate by vectors and by lists of working packets; every packet in such a list carries one further bit, its inert bit, which stays fixed while permutations of the packet alphabet act packet by packet". Against OAI26BSD Definition 3.63 (OAI26BSD lines 4263–4267), the longest shared run is now 4 words ("of the packet alphabet"). The rest of the item is unchanged.
- **b/N01 (format note): applied.** The Conventions now read: "the *rack* is not that of InterpolationAtRetainedPlacesPartIII, and the *deck* and the *radio* are not those of PressureLawsAndTaggedPacketsPartV". At the open heads, InterpolationAtRetainedPlacesPartIII has 31 occurrences of rack and none of deck or radio. PressureLawsAndTaggedPacketsPartV has none of rack, 53 of deck and 25 of radio.
- **b/N02 (format note): applied differently, with another locator for idx.** In the first witness of the Conventions, idx is now "the infinite hypernatural of HyperfiniteLengthCategories §3.6(e), read in ℝˢ". The review proposed HyperfiniteLengthCategoriesPartII §5.14(d), but that clause only uses idx ("idx > 0 is infinite"). The definition, with std(n) < idx for every n, is clause (e) of §3.6 of the base design ("Internal maps, predicates, finiteness, the index"). In the first Check of 3.11, of(L₀) is now "the scale of L₀ (HyperfiniteLengthCategoriesPartII §1.2(b))", the clause that defines of(x).

## The adversarial pass on the changed text

| statement | instances | values computed | result | change |
| --- | --- | --- | --- | --- |
| `TauCeti.leftCornerGL` law = the law of 2.6(b) | n = 1 over ℤ: (a, y) = (−1, 3), (b, z) = (1, 5) | L(a, y)·L(b, z) = L(ab, a·z + y) = L(−1, −5 + 3) = L(−1, −2); 2.6(b) gives s·t = (−1, −2) | agree | named in the comparison |
| range of `leftCornerGL` = image of 2.6(c) for one-point K | n = 0; n = 1 over ℤ, [1, 0; 1, 1] | n = 0: both sides {[1]}; [1, 0; 1, 1] has last row (1, 1), not standard, and lower left block 1, so it is in neither | agree | none |
| image of 2.6(c) = `columnRowFixingSubgroup R ∅ (range inr)` | K empty; I empty; I = K = Fin 1 over ℤ, M = [2, 1; 0, 1] | K empty: Q = ∅, the whole group (`columnRowFixingSubgroup_empty_empty`), and 2.6(c) gives all of GL(I, R); I empty: every row is fixed, so M = 1 on both sides; [2, 1; 0, 1] is not a unit over ℤ (det 2), so it is in neither | agree | docstring |
| factorisation of `eq_fromBlocksGL_mul_upperBlockGL` | A = 2, B = 1 over ℚ | [2, 0; 0, 1]·[1, 1/2; 0, 1] = [2, 1; 0, 1] = mat(2, 1) | agree | none |
| `TauCeti.affineGroup` is the transposed family | n = m = Fin 1 over ℤ | [1, 0; 1, 1] ∈ affineGroup (upper right 0, lower right 1), and it is not in the image of 2.6(c): this is the Check "the lower left block is part of the condition" | agree | none |
| inverse transpose exchanges the two families (commutative R) | b = 2, δ = 1 over ℚ; [g, 0; u, 1] in general | [2, 1; 0, 1]ᵀ = [2, 0; 1, 1], with inverse [1/2, 0; −1/2, 1] = [(bᵀ)⁻¹, 0; −δᵀ(bᵀ)⁻¹, 1]; [g, 0; u, 1]ᵀ = [gᵀ, uᵀ; 0, 1], with inverse [(gᵀ)⁻¹, −(gᵀ)⁻¹uᵀ; 0, 1], lower right 1 | holds | the witness is in the comparison |
| transposition does not reverse products over a noncommutative R | 1 × 1 matrices over the quaternions | (i·j)ᵀ = k, jᵀ·iᵀ = j·i = −k | holds | none |
| `TauCeti.blockUpperGL` is over a commutative ring | its section's variables | `[CommRing S]` (Block/Basic.lean, section SumIsRight) | as written | none |
| witness of the exponential gap, idx | x = 1/2, y = idx | idx > std(m) for every m (HyperfiniteLengthCategories §3.6(e)), so idx > 2ⁿ·(1/2) and 1/2 ≺ idx; exp(1/2) ≈ 1.6487 < 2; exp(idx) ≥ 1 + idx > 2ⁿ | holds | locator added |
| Check of 3.11, of(L₀) | L₀ = exp(c·log Q_K) | v(of(L₀)) is equivalent to L₀ (HyperfiniteLengthCategoriesPartII §1.2(b)); log H ≤ L₀ + 1 ≤ 2·L₀, so log H ≼_(L₀) 1 and 1 ≺_(L₀) log H fails; ≺_g depends on g only up to equivalence | holds | locator added |
| 3.11 needs HyperfiniteLengthCategoriesPartII 2.6 | the mooring of 3.11(a) | val : R_G → ℝˢ, the injective inclusion of §2.6(a) there, applied to rate(t) | needed | Needs line and Dependencies |
| item 1 of the Relation | Definition 3.63 (OAI26BSD lines 4263–4267) | lists of ⌈d^.000003⌉ working packets, each with one further inert bit; permutations of the packet alphabet act on each packet and fix the inert bits; certificates are arrays of flags F(v, ω) indexed by vectors v and those lists | the new wording says each of these | reworded |
| b/N01 homonyms | open heads | rack/deck/radio: 31/0/0 in InterpolationAtRetainedPlacesPartIII, 0/53/25 in PressureLawsAndTaggedPacketsPartV | the new sentence is true | reworded |

Every Tau Ceti name newly written in the README or the docstring was found at the pin, in the file and namespace given:
- `TauCeti.leftCornerGL`, `_mul_leftCornerGL`, `_inv`, `_inj` and `TauCeti.range_uncurry_leftCornerGL` (Corner.lean);
- `TauCeti.columnRowFixingSubgroup` and `TauCeti.mem_columnRowFixingSubgroup_iff` (ColumnRowFixing.lean);
- `TauCeti.fromBlocksGL`, `Matrix.upperBlockGL`, `Matrix.GeneralLinearGroup.toBlocks₁₁GL` and `Matrix.GeneralLinearGroup.eq_fromBlocksGL_mul_upperBlockGL` (Elementary.lean);
- `TauCeti.affineGroup`, `TauCeti.mem_affineGroup_iff`, `TauCeti.affineInclusion`, `TauCeti.affineProjection`, `TauCeti.affineTranslation` and `TauCeti.ker_affineProjection` (Affine.lean);
- `TauCeti.blockUpperGL` (UpperTriangular/Block/Basic.lean).

## Checks

- **Elaboration.** `lake env lean packages/RestrictionToSynchronizedIntervalsPartII/Suggested.lean`, run from the content checkout, gives one warning, `declaration uses 'sorry'` at line 106 (`payloadMat_mul_injective_range`), and no error.
- **Signatures.** A scratch file with `#check @payloadAction`, `#check @Payload`, `#check @payloadMat` and `#check @payloadMat_mul_injective_range` was elaborated once. The elaborated types match the README and are unchanged: `[Ring R] [Fintype I] [DecidableEq I]` on the first three, `[Fintype K] [DecidableEq K]` added on `payloadMat` and on the theorem, and no binder lost. Only a docstring changed in the Lean file.
- **Dependency check:**

```text
depcheck: 174 roadmaps, 1048 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. This is the output of the final run on the finished README. An earlier run in this round, before the last edit, which changed prose only, printed 176 roadmaps and 1051 edges, also with 0 problems; the totals follow the index of open pull requests.

- **Section check:**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); RankAndOrderOfVanishing (#7620 at 12317da); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionToSynchronizedIntervals (#9486 at 0bd4f27); ExtractionOfGaussianFlags (#9330 at 33b19a5)
sections: 0 finding(s) against f02bfe093bde (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Citation resolver.** It reports the same five leads as the worker's list: the board-only designs HyperfiniteLengthCategories, its Parts II, III and VI, and LocalDifferentsThroughEmbeddings, all cited where those designs stand. It finds no unknown Lean name.
- **Gate failures listed in the brief:** none.

## Notes for the maintainer

- The head of RestrictionToSynchronizedIntervals moved from 25ea784 to 0bd4f27. At the new head, `### 4.12`, `### 5.15`, `### 6.17` and `### 6.18` still exist under the same titles, and the section check reads the cited ids there without a finding.
- No name that another roadmap cites changed, and no Lean name changed. No target, section or supplier addition was added.
- Ownership against open pull requests was not re-examined beyond the changed sentences: this round adds no object.

## Beyond the filed text

- In the comparison of 2.6, in "Already in the libraries" and in "From Tau Ceti", the Tau Ceti declarations listed above with their files and hypotheses, the inverse-transpose witness, and the remark on noncommutative rings.
- The locators HyperfiniteLengthCategories §3.6(e) for idx and HyperfiniteLengthCategoriesPartII §1.2(b) for of(·).
- HyperfiniteLengthCategoriesPartII 2.6 on the Needs line of 3.11.

Each is true and checked at the pin or in the design cited.

## Doubts about the filed text

None.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §11 | 3.11 | same; HyperfiniteLengthCategoriesPartII 2.6 added to the Needs line (the filed Needs line names HLC-II §14 only, and the filed statement uses val), and a locator added to a Check of the README's own |
| §15 | Relation to the manuscript | reworded: item 1 in the README's own words (b/C01), because the filed wording stays close to Definition 3.63; the comparison (the inert bit of every packet, fixed under permutations of the packet alphabet, and the reel of 1.4 as such a list) is kept |

The other changes touch text of the README's own (the Conventions' homonyms and witnesses, the comparison of 2.6(c), the scope and the contracts), not a filed section.

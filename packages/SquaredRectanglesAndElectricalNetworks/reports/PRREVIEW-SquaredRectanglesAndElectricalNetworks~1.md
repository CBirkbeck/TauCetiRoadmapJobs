# Review of SquaredRectanglesAndElectricalNetworks (pull request #3449 at a0d3599)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was recomputed exactly on eleven tilings, the README's own examples among them (Moroń's `33 × 32` and `65 × 47`, `69 × 61`, their quarter turns, the 2 × 2 grid, the single tile, the rational-ratio tiling of 3.1) and each route was read step by step against the supplier statements it cites; nothing false was found. There is one small correction (Mathlib's box partitions are the same carrier as the tiling structure and are not mentioned) and one format note, neither blocking. Three of the four sources, among them the paper cited most, could not be read from a legal place, so their locators are unverified; that, the scope and two hosts are left to the human reviewers.

## C01 — Mathlib already has partitions of a box into boxes, and the scope section does not say how the tiling structure relates to them

A reader who knows Mathlib will ask why `RectTiling` is a new structure, and an implementer may build the area and measure arguments of 1.4, 1.5 and 2.3 from scratch when part of them exists. At the pin, `BoxIntegral.Prepartition` (`Mathlib/Analysis/BoxIntegral/Partition/Basic.lean`, line 52) is a finite set of pairwise disjoint sub-boxes of a box, `BoxIntegral.Prepartition.IsPartition` (same file, line 637) says they cover it, and the additivity of volume over a partition is the `sum_partition_boxes'` field proved in `Mathlib/Analysis/BoxIntegral/Partition/Measure.lean`, line 101. In dimension 2 that is the object of 1.1, and the second proof of 2.3 that the README mentions ("Lebesgue measure gives a second proof").

The smallest change is one sentence in "Scope and ownership", next to the paragraph on the Archive's cube theorem: name these declarations and say in a clause how `RectTiling` differs (an indexed family rather than a finite set of boxes, named coordinates `x`, `y`, `a`, `b`, tiles half-open on the other side, `Ico` against Mathlib's `Ioc`), and that no statement of the roadmap is among Mathlib's.

## N01 — 1.3 borrows the choice of `ε` and the descent step of 1.2, but its *Needs:* line lists only 1.1, while 1.2 needs 1.3

The routes are not circular (1.3 uses the argument of 1.2, not its theorem; 1.2 uses the theorem of 1.3), but the two lines read as if 1.3 came first and stood alone. 1.4 already writes "1.2 (the choice of `ε`)"; the same words on the *Needs:* line of 1.3 (line 155) would say it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 tiling, segments, Smith network | 2 × 2 grid; single tile `1 × 2`; empty index type; "positive overlap" variant | grid: 3 segments, levels 0, 1, 2, `c = 2`; variant gives 6 classes; single tile `c = 1/2`; empty union ≠ rectangle, so no tiling | definition fixes the object | none |
| 1.2 connectivity | Moroń `33 × 32`; route's descent step for top and bottom sides | 6 segments, 66 spanning trees found by enumeration, so connected; both cases of the descent contradiction rechecked by hand | holds | none |
| 1.3 poles | all eleven test tilings; infinite index type | exactly one segment at level `H` and one at `0` each time; stacked tiles of heights `2⁻ᵏ` have no top tile, but `[Fintype ι]` is in the elaborated signature | holds; hypothesis present | none |
| 1.4 node law | every interior segment of the eleven tilings; the two poles | `∑ c(p,q)(level q − level p) = 0` at each interior segment; grid `2(0−1)+2(2−1)=0`; poles give `−W` and `W` | holds; Check true | none |
| 1.5 total current | eleven tilings | `33`, `32`, `69`, `61`, `65`, `47`, `2`, `1`, `2`, `2`, `1` = `W` each time | holds | none |
| 2.1 `R = H/W` | Moroń and turn; `69 × 61`; `65 × 47`; pairs; grid | `64/66 = 32/33`; `66/64 = 33/32`; `61/69`; `94/130 = 47/65`; side by side `1/2`; stacked `2`; grid `1` | holds | none |
| 2.2 levels are voltages | Moroń; grid | levels `0,15,18,22,23,32` over `33` are harmonic off the poles with unit current, giving `0, 5/11, 6/11, 2/3, 23/33, 32/33`; grid `1, 1/2, 0` times `W = 2` | holds; grounding at bottom pole matches supplier's `voltage` | none |
| 2.3 area | Moroń; `69 × 61`; `65 × 47`; `0/0` terms of the energy | `1056 = 33·32`; `4209 = 69·61`; `3055 = 65·47`; pairs with `c = 0` have `θ = 0`, term `0/0 = 0` in Lean | holds | none |
| 3.1 commensurability | rational-ratio tiling of the `2 × 2` square; single tile `1 × r`, `r` irrational | conductances `3/2, 1/4, 1/2, 1`; 3 segments; `Z = 3/8 + 9/4 + 3/8 = 3`; `R = 1 = H/W`; negative control `H/W = r` | holds; Checks true | none |
| 3.2 Dehn | `W ≤ 0`; single square; both directions | `W = 0`: left side false (`D.W > 0`), right side `H/0 = 0` rational, so `hW` is needed; converse grid of `k·m` squares of side `W/k` checked | holds | none |
| 3.3 integrality | Moroń and turn; `69 × 61`; `65 × 47`; single square; non-square tile | `C = 66`, `n = 64`, `m i` = twice the sides; turn `C = 64`, `n = 66`; `C = 69`, `n = 61`; `C = 130`, `n = 94`; square `C = n = 1`; tile `1 × 2` has `C = 1/2` | holds; Lean parses as `(∑ …) = C` | none |
| 3.4 Kirchhoff's count | Moroń, all 36 ordered pairs of segments; grid; `p = q` | top to level 23: left `9/33`, crossings sum `18` over weight `66`, both `3/11`; all pairs equal; grid `2/2 = 1`, one tree of weight `4`; `p = q` both `0` | holds; sign convention agrees with supplier's `pathCrossing` | none |
| Summary headlines against layers and Lean | four bullets against 2.1–2.2, 3.1–3.2, 3.3, 3.4 and the twelve elaborated types | same hypotheses and conclusions on each side; `[Fintype ι]` present in all twelve | agree | none |
| Copied definitions | 14 copies against the three suppliers' Lean files | bodies identical to `Network` … `effResistance`, `spanningTrees`, `rootedForests`, `forestWeight`, `ust`, `pathCrossing` at main and at the open head | identical | none |
| Scope: Mathlib tilings (C01) | `BoxIntegral.Prepartition`, `IsPartition`, Archive cube theorem | partitions of a box exist at the pin; Archive statement matches the README's description (dimension ≥ 3, at least two cubes, distinct widths) | carrier not cited | C01 |

- Source locators checked against the text: 3 (An lines 180–183 and 216–222 for Moroń's two rectangles, An line 1476 for `69 × 61`); 21 locators into BSST, BL and Pu not read.
- Library declarations opened at the pin: 11 (`Quot.finite` `Mathlib/Data/Fintype/EquivFin.lean:201`, `isPreconnected_Icc` `Mathlib/Topology/Order/IntermediateValue.lean:460`, `Set.Finite.isClosed_biUnion` `Mathlib/Topology/Basic.lean:185`, `Finset.exists_max_image` `Mathlib/Data/Finset/Max.lean:386`, `MeasureTheory.measure_biUnion_finset` `Mathlib/MeasureTheory/Measure/Basic.lean:149`, `Real.volume_Ico` `Mathlib/MeasureTheory/Measure/Lebesgue/Basic.lean:77`, `finProdFinEquiv` `Mathlib/Logic/Equiv/Fin/Basic.lean:330`, `Nat.floor_lt` `Mathlib/Algebra/Order/Floor/Semiring.lean:41`, `BoxIntegral.Prepartition` and `IsPartition` `Mathlib/Analysis/BoxIntegral/Partition/Basic.lean:52, 637`, `cannot_cube_a_cube` `Archive/Wiedijk100Theorems/CubingACube.lean:538`).
- Cross-roadmap citations resolved: 8 theorems and 17 definitions in 3 roadmaps, each at the section the README gives (ElectricalNetworksAndRandomWalks 1.1, 1.2, 2.1, 2.3 and LaplacianSpectraAndSpanningTrees 2.1, 3.1 on main; UniformSpanningTreesAndTransferCurrents 1.1, 2.1, 2.2 at its open head), with the hypotheses the supplier contracts state.
- Dependency check: `depcheck: 35 roadmaps, 260 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with 12 `sorry` warnings and nothing else; `import Mathlib` only, no `set_option`, no sorry'd data. `#check`-level comparison of the 35 elaborated types with the README: nothing changed.
- One-tactic probe (`simp`, `rfl`, unfolding the network then `simp`) on all 12 theorems: none closes. No padding found.
- Automatic checks: all passed on this head.
- Overlap check: read UniformSpanningTreesAndTransferCurrents, ElectricalNetworksAndRandomWalks, LaplacianSpectraAndSpanningTrees, and, for CoverTimeBoundsByEffectiveResistance, what the first's scope says it owns; HittingAndCoverTimes was searched for tilings and rectangles only; nothing shared. No other roadmap, on main or open, states tilings of a rectangle, a Smith network or Dehn's tiling theorem.

Source independence: 6 passages compared with 1 source (An), none shared beyond a forced statement of Dehn's theorem; largest share BSST, about 15 of 24 locators; contents compared with BSST: not possible, its text and table of contents could not be read (nor BL, Pu).

Research link: The headline targets are the theorems of Brooks, Smith, Stone and Tutte (1940) and Dehn (1903), with Kirchhoff's current theorem as input; the README names no later research that uses them. Rests on the README and its references.

## Not verifiable

- BSST (Duke Math. J. 7, 1940): the DOI's page offers no open text; all its locators ((1.13), (1.21), (1.23), (2.13), (2.14), §3.1, (3.13), §5.2, §5.3, §10.1, §10.4) were not checked. The numbers the README attributes to its table (`66, 64` and `130, 94`) were recomputed, not read.
- BL (Blander and Lo, REU notes): the only copy is on the programme's page, which is not an author's page; Theorems 2.1, 2.2, 3.1, 4.3 not checked.
- Pu (Putman's note): the copy is on the author's university page, which the sources service could not classify; Theorem 0.1 and its second proof not checked.
- The README's description of the atlas-lean file `SquaringTheSquare.lean`: the repository was not opened.
- Ownership against open pull requests was checked through the roadmap search over all open heads, not by reading each one.

## Source issues

- none

## For the human reviewers

- Scope: the subject is tilings of rectangles by squares. Of four sources, one is a refereed paper (BSST, 1940), one an arXiv survey (An), two unpublished notes (BL, Pu). The README names no downstream roadmap or later theory.
- Licence: BL is hosted on a university REU programme page and Pu on its author's university page; the sources service classified neither, so neither was read.
- Not tested: BSST has the largest share of the locators (about 15 of 24); its text and table of contents could not be read, so wording and arrangement were not compared with it.
- Licence: the README names an external formalisation (facebookresearch/atlas-lean, a squared-square existence proof) and says no statement here is taken from it; that repository was not opened in this review.

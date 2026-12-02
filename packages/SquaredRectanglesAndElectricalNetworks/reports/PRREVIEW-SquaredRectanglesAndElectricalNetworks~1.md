# Review of SquaredRectanglesAndElectricalNetworks (pull request #3449 at a0d3599)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was recomputed in exact arithmetic (Moroń's `33 × 32` and `65 × 47`, `69 × 61`, their quarter turns, the 2 × 2 grid, single tiles, the rational-ratio tiling of 3.1) and each route was read step by step against the supplier statements it cites; all agree. There is one small correction and two format notes, none blocking. Two of the four sources (Brooks–Smith–Stone–Tutte and Blander–Lo) could not be read from a legal place, so their locators are unchecked, and that and the scope are left to the human reviewers.

## C01 — `Quot`, `Quot.lift` and `Quot.sound` are Lean core, not Mathlib

The Conventions say "Mathlib's `Quot`" (line 51) and the first bullet of "From Mathlib" (line 452) places `Quot`, `Quot.lift`, `Quot.sound` and `Quot.finite` in `Mathlib/Data/Fintype/EquivFin.lean`. A reader who opens that file finds only the instance `Quot.finite` (line 201 at the pin); the other three are primitives of Lean itself. Say "Lean's `Quot`, `Quot.lift`, `Quot.sound`, and Mathlib's instance `Quot.finite` (`Mathlib/Data/Fintype/EquivFin.lean`)".

## N01 — The `*Needs:*` line of 1.3 omits what its route takes from 1.2

The route of 1.3 uses the `ε` of 1.2, the inclusion of every tile in the rectangle, and the first lines of the descent ("as in 1.2 `y j + b j = H`"), while its `*Needs:*` line (line 155) lists only 1.1; 1.2 in turn needs 1.3 for the single bottom segment. There is no circle, since 1.3 uses only the preliminaries of 1.2 and not connectivity, but the line would say so as 1.4 does: "1.2 (the choice of `ε` and the inclusion of the tiles in the rectangle)".

## N02 — The address of [Pu] redirects

`www3.nd.edu/~andyp/notes/TilingBySquares.pdf` (line 502) now redirects to `academicweb.nd.edu/~andyp/notes/TilingBySquares.pdf`; the note there is the one cited (dated July 9, 2020, three pages).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 tilings, segments, Smith network | 2 × 2 grid; tile `[0,1)×[0,2)`; positive-length-overlap variant | 3 segments at 0, 1, 2 with `c = 2`; 2 segments, `c = 1/2`; variant gives 2+2+2 = 6 classes | Checks true, variant excluded | none |
| 1.1 corner contact | top of `[0,1)²` and bottom of `[1,2)²` meeting at `(1,1)` | the other two quadrants are forced to have sides at height 1 ending at `x = 1`: a through line | merged class is a geometric segment | none |
| 1.2 connectivity | Moroń; single tile; 2 × 2 | 6 vertices, 9 edges, `C = 66 > 0`; 2 vertices 1 edge; path, `C = 4`; descent step reread: `(u, h − ε/2)` lies in rectangle since `ε < h` | holds | none |
| 1.3 poles | infinite family `[0,1)×[1−2⁻ⁿ, 1−2⁻ⁿ⁻¹)`; all examples | infinite family: no top side at `H = 1`, so finiteness is needed; `#check` shows `[Fintype ι]` in both signatures; one level-0 and one level-`H` vertex in all 12 tilings | holds with `Fintype` | none |
| 1.4 node law | every interior segment of 12 tilings | `∑ c(p,q)(level q − level p) = 0` each; 2 × 2 middle: `2(0−1)+2(2−1) = 0`; poles: `−W`, `W` | holds | none |
| 1.5 total current | 12 tilings | sum at top pole = `W` (33, 32, 2, 1, 69, 65, …) | holds | none |
| 2.1 `R = H/W` | Moroń; turn; side by side; stacked; 2 × 2; `1 × 2` tile; 3.1 tiling | `32/33`; `33/32`; `1/2`; `2`; `1`; `2`; `1` on both sides | holds | none |
| 2.2 levels are voltages | Moroń | voltages `0, 5/11, 6/11, 2/3, 23/33, 32/33` = levels `0,15,18,22,23,32` over 33; asserted `level = W·v` at every vertex of 12 tilings | holds | none |
| 2.3 area | Moroń; all 12 | `1056 = 33·32`; `∑ a b = W H` asserted; energy term `½·2·(a/b)b²/W²` per tile | holds | none |
| 3.1 commensurability | 3.1 tiling; irrational single tile | conductances `3/2, 1/4, 1/2, 1`, 3 segments, `Z = 3/8+3/8+9/4 = 3`, `R = 1`; `H/W = r` irrational | holds, hypothesis needed | none |
| 3.2 Dehn | `W ≤ 0` without `hW`; `n = 0` | `W = 0`: right side true (`H/0 = 0`), left false, so `hW` needed; `Fin 0` cannot cover a nonempty rectangle | holds | none |
| 3.3 integrality | Moroń; turn; `69 × 61`; `65 × 47`; 2 × 2; `1 × 2` tile | `(C, n)` = (66, 64); (64, 66); (69, 61); (130, 94); (4, 4); `C = 1/2`; Moroń `m i` = 36, 30, 28, 20, 18, 16, 14, 8, 2; `F_p` = 0, 30, 36, 44, 46, 64 | holds, Checks true | none |
| 3.4 Kirchhoff's count | Moroń top/level 23; 2 × 2 top/middle; `p = q`; orientation | `9/33 = 3/11 = 18/66`; `2/2 = 1`, one tree of weight 4; both sides 0; top-on-`p` tiles give `c(p,q)(v p − v q) > 0`, matching `+1` for `a…p→q…z` | holds | none |
| C01 | `Quot.finite` | `Mathlib/Data/Fintype/EquivFin.lean:201`; no `Quot.lift` there | small correction | reword |

- Source locators checked against the text: 4 ([Pu] Theorem 0.1 at Pu line 10 and Proof 2 at Pu lines 43–111; [An] "1925" at An lines 180–183 and "1937-1939" at An lines 216–222, with the squares of Figure 3 at An lines 150–165).
- Library declarations opened at the pin: 10 (`Quot.finite` EquivFin.lean:201; `isPreconnected_Icc` Topology/Order/IntermediateValue.lean:460; `Set.Finite.isClosed_biUnion`; `Finset.exists_max_image` Data/Finset/Max.lean:386; `measure_biUnion_finset` MeasureTheory/Measure/Basic.lean:149; `Real.volume_Ico` Measure/Lebesgue/Basic.lean:77; `finProdFinEquiv` Logic/Equiv/Fin/Basic.lean:330; `Nat.floor_lt` Algebra/Order/Floor/Semiring.lean:41; `cannot_cube_a_cube` Archive/Wiedijk100Theorems/CubingACube.lean:538). Pinned Tau Ceti has no network, effective-resistance or tiling declaration.
- Cross-roadmap citations resolved: 11 statements (ElectricalNetworksAndRandomWalks `existsUnique_isHarmonicAt`, `effResistance_eq_div`, `IsUnitFlow`, `flowEnergy`, `isLeast_flowEnergy`, `eq_current_of_flowEnergy_eq` on main; LaplacianSpectraAndSpanningTrees `numSpanningTrees_pos_iff`, `effResistance_eq_sum_rootedForests_div` on main; UniformSpanningTreesAndTransferCurrents `transferCurrent`, `voltage_eq_sum_rootedForests_div`, `transferCurrent_eq_integral_pathCrossing` at its open head), each with the hypotheses the contracts state; 13 copied definition bodies compared, identical.
- Elaboration: `Suggested.lean` elaborates with 12 `sorry` warnings and nothing else. `#check @name` on the six theorems whose statements do not mention a sum shows `[Fintype ι]` in each; the six binders reported as dropped are unused instance binders of copied definitions. Nothing changed.
- One-tactic probe (`simp`, `rfl`, `exact?`) on all 12 theorems: none closes.
- Headline theorems (2.1, 2.2, 3.1, 3.2, 3.3, 3.4): all statable and stated.
- Dependency check: `depcheck: 35 roadmaps, 260 edges, 0 problem(s)`. The automatic checks all passed.
- Ownership: no other roadmap on main or at an open head states squared rectangles, a Smith network or Dehn's tiling theorem (search by object over all open heads and main).

Overlap check: read UniformSpanningTreesAndTransferCurrents, ElectricalNetworksAndRandomWalks, LaplacianSpectraAndSpanningTrees (scope sections), and searched CoverTimeBoundsByEffectiveResistance, SpectralSparsification, AnalysisOnTheSierpinskiGasket and HittingAndCoverTimes for tilings and rectangles; nothing shared. Networks, voltages and Thomson's principle: ElectricalNetworksAndRandomWalks; spanning trees, forests and Kirchhoff's formula: LaplacianSpectraAndSpanningTrees; forest voltages, transfer current and Kirchhoff's current theorem: UniformSpanningTreesAndTransferCurrents; all cited, none restated.

Source independence: 7 passages compared with 2 sources (Pu, An), none shared; largest share BSST, about 20 of 31 locators; contents of BSST could not be read, so the arrangement was not compared with it (by its locators alone, Layer 1 cites §1, Layer 2 (2.13), Layer 3 (2.14), §3, §5.3 and §10, and Layer 2's area identity and Layer 3's grouping are not BSST's; the order network → resistance → rationality is forced by the Needs lines of 2.1, 2.2 and 3.1).

Research link: The headline targets are the theorems of Brooks, Smith, Stone and Tutte (1940) and Dehn (1903), as the README cites them; Putman's 2020 note, read, gives the harmonic-function proof of Dehn's theorem. The README names no later research that uses them.

## Not verifiable

- [BSST], every locator (§1.1, (1.13), (1.21), (1.23), (2.13), (2.14), §3.1, (3.13), §5.2, the table of §5.3, §10.1, §10.4): the DOI leads to Project Euclid, which gives no readable text; no other legal copy found. The table values quoted (66, 64 and 130, 94) agree with my computation of `C` and `n`, which does not check the locator.
- [BL], Theorems 2.1, 2.2, 3.1, 4.3 and the pages: the University of Washington REU host is in no licence class of the sources service, and the page is not an author's own.
- Dehn (1903) and Moroń (1925): cited for attribution only, not opened; Dehn's title and pages agree with Pu line 114.
- The statement that facebookresearch/atlas-lean has no Smith network: the repository was not read.

## Source issues

- **Error** in Pu at Proof 2, pp. 2–3: the source says its graph has a single edge between two segments joined by some square and sums height differences over adjacent segments to get zero; it should be one edge per square (a multigraph), since two unit squares under a `2 × 2` square give `1 − 2 = −1`; affects the proof.

## For the human reviewers

- **Scope.** Sources: [BSST] is a refereed article (Duke Math. J. 1940); [BL] is a set of REU notes and [Pu] an informal web note, both unpublished. The README names no later theory that uses the headline theorems.
- **Licence.** [BL] is hosted on the University of Washington REU programme's page (README line 499), a host I could not classify; I did not read it.
- **Not tested.** [BSST] has the largest share of the locators (about 20 of 31) and neither its text nor its table of contents could be read: the wording and arrangement checks were not made against it.

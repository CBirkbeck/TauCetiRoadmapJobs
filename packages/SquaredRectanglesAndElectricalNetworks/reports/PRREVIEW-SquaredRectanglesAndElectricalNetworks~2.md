# Review of SquaredRectanglesAndElectricalNetworks (pull request #3449 at 9484c2b)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, Check and worked value was recomputed in exact rational arithmetic (Moroń's `33 × 32` and `65 × 47`, `69 × 61`, the quarter turn, the 2 × 2 grid, the rational-ratio tiling of 3.1, and all 723 tilings of the integer grids with at most nine cells, each also with the grid lines moved), each route was read step by step, and every Tau Ceti and supplier statement the routes use was opened at the pin and on main. There are two small corrections and one format note, none blocking. Brooks–Smith–Stone–Tutte and Blander–Lo could not be read from a legal place, so their locators are unchecked; that and the scope are left to the human reviewers.

## C01 — `Quot`, `Quot.lift` and `Quot.sound` are Lean core, not Mathlib

The Conventions say "Mathlib's `Quot`" (line 50), the `*Needs:*` line of 1.1 lists "Mathlib `Quot`, `Quot.lift`, `Quot.sound`" (line 103), and the first bullet of "From Mathlib" (line 472) places all three in `Mathlib/Data/Fintype/EquivFin.lean`. A reader who opens that file finds only the instance `Quot.finite`; the other three are primitives of Lean itself. Say "Lean's `Quot`, `Quot.lift`, `Quot.sound`, and Mathlib's instance `Quot.finite` (`Mathlib/Data/Fintype/EquivFin.lean`)". This was the small correction of the previous review; the text is unchanged.

## C02 — The route of 1.5 points at the wrong step of 1.3

The route of 1.5 says that the intervals of the tiles at the top edge "cover `[0, W)` (1.3, step 2)" (line 204). Step 2 of 1.3 is the existence of the pole tiles; the covering of `[0, W)` by the `x`-ranges of the top sides at height `H` is proved in step 3. Write "(1.3, step 3)".

## N01 — The address of [Pu] redirects

`www3.nd.edu/~andyp/notes/TilingBySquares.pdf` (line 530) redirects to `academicweb.nd.edu/~andyp/notes/TilingBySquares.pdf`; the note there is the one cited (dated July 9, 2020, three pages).

## Verified sound

Previous review (at a0d3599): no finding. C01 (`Quot` attributed to Mathlib): not repaired, lines 50, 103 and 472 still read "Mathlib `Quot`"; raised again as C01. N01 (the `*Needs:*` line of 1.3 omitted what it took from 1.2): repaired, 1.3 now chooses its own `ε` ("Let `ε > 0` be smaller than every positive difference…", line 130) and 1.2 needs 1.3, not the reverse. N02 (address of [Pu]): not changed; kept as N01.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 tilings, segments, Smith network | 2 × 2 grid; tile `[0,1)×[0,2)`; positive-overlap variant | 3 segments at 0, 1, 2 with `c = 2`; 2 segments, `c = 1/2`; variant gives 2+2+2 = 6 classes | Checks true, variant excluded | none |
| 1.2 connectivity | Moroń; single tile; 1,446 enumerated tilings | 6 vertices, 9 edges, `C = 66 > 0`; 2 vertices, 1 edge; `C > 0` in every case | holds | none |
| 1.3 poles | all tilings above; descent step reread with `h − ε/2`, `b i > ε` | exactly one segment at level 0 and one at level `H`, all levels in `[0, H]`; elaborated type carries `[Fintype ι]` | holds | none |
| 1.4 node law | every segment of every tiling | `∑ c(p,q)(level q − level p)` = 0 inside; `−W` at top pole, `W` at bottom; 2 × 2 middle: `2(0−1)+2(2−1) = 0` | holds, pole Check true | none |
| 1.5 total current | all tilings | sum at top pole = `W` (33, 32, 69, 65, 2, 1, …) | holds | C02 (pointer) |
| 2.1 `R = H/W` | Moroń; turn; side by side; stacked; 2 × 2; `1 × 2`; 3.1 tiling | `32/33`; `33/32`; `1/2`; `2`; `1`; `2`; `1` on both sides | holds; proof elaborates | none |
| 2.2 levels are voltages | Moroń; 2 × 2; all tilings | voltages `0, 5/11, 6/11, 2/3, 23/33, 32/33` = levels/33; 2 × 2: `0, 1/2, 1` with `W = 2`; `level = W·v` asserted everywhere | holds; proof elaborates | none |
| 2.3 area | Moroń; all tilings | `324+225+196+100+81+64+49+16+1 = 1056 = 33·32`; `∑ a b = W H` asserted | holds; proof elaborates | none |
| 3.1 commensurability | 3.1 tiling; irrational single tile | conductances `3/2, 1/4, 1/2, 1`, 3 segments, `Z = 3/8+3/8+9/4 = 3`, `R = 1`; `H/W = r` irrational | holds, hypothesis needed | none |
| 3.2 Dehn | `W = 0` without `hW`; `n = 0`; Pu Theorem 0.1 | `H/0 = 0` rational but no tiling, so `hW` needed; `Fin 0` covers nothing; source states the same iff | holds | none |
| 3.3 integrality | Moroń; turn; `69 × 61`; `65 × 47`; 2 × 2; `1 × 2` | `(C, n)` = (66, 64); (64, 66); (69, 61); (130, 94); (4, 4); `C = 1/2`; `m i` = 36, 30, 28, 20, 18, 16, 14, 8, 2; `F_p` = 0, 30, 36, 44, 46, 64 | holds, Checks true | none |
| 3.4 Kirchhoff's count | Moroń top/level 23; 2 × 2 top/middle; `p = q`; every ordered pair of every tiling | signed crossings sum 18 over 66 trees, `18/66 = 9/33`; `2/2 = 1`, one tree of weight 4; `0 = 0`; both sides equal for all pairs | holds, sign as stated | none |
| Worked example | Moroń with the stated corners | levels `0,15,18,22,23,32`; 9 wires, none parallel; 66 trees; 64 two-pole forests | true | none |
| C01 | `Quot.finite` | declared in `Mathlib/Data/Fintype/EquivFin.lean`; `Quot`, `Quot.lift`, `Quot.sound` are not | small correction | reword |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LaplacianSpectraAndSpanningTrees 2.1 | yes, on main | yes: `forestWeight w F = ∏_{e ∈ F} w e` | copy identical |
| 1.1 | UniformSpanningTreesAndTransferCurrents 1.1 | yes, on main | yes: `ust`, `transferCurrent` as Tau Ceti's unit current | copy of `ust` identical |
| 1.1 | UniformSpanningTreesAndTransferCurrents 2.2 | yes, on main | yes: `pathCrossing` | copy identical |
| 3.1 | LaplacianSpectraAndSpanningTrees 2.1 | yes | yes: forest weight | |
| 3.1 | UniformSpanningTreesAndTransferCurrents 2.1 | yes | yes: `voltage_eq_sum_rootedForests_div`, every network, `a ≠ z` | `a ≠ z` holds, levels `H ≠ 0` |
| 3.3 | UniformSpanningTreesAndTransferCurrents 2.1 | yes | yes, as above | |
| 3.3 | LaplacianSpectraAndSpanningTrees 2.1 | yes | yes | |
| 3.4 | UniformSpanningTreesAndTransferCurrents 1.1 | yes | yes: `Y(e, f) = c(f)(v_e(f.1) − v_e(f.2))` | Tau Ceti `current` unfolds to this |
| 3.4 | UniformSpanningTreesAndTransferCurrents 2.2 | yes | yes: `transferCurrent_eq_integral_pathCrossing`, every network, all `a, z, x, y` | sign: `+1` when `a ∼ x`, `y ∼ z` |

Downstream use: Dehn's theorem (3.2, the Summary's second headline), 5 clauses: rectangle with `W, H > 0` → binders of `exists_squared_tiling_iff`; tiling → `RectTiling (Fin n)` (1.1); squares → `a i = b i`; rationality → `∃ q : ℚ`; "only if" → 3.1.
Downstream use: integrality (3.3), 5 clauses: Smith network → 1.1; spanning trees → Tau Ceti `SimpleGraph.spanningTrees`; weight → `forestWeight` (LaplacianSpectraAndSpanningTrees 2.1); `C > 0` → 1.2 with `SimpleGraph.numSpanningTrees_pos_iff`; integers `n`, `m i` → 2.2 and UniformSpanningTreesAndTransferCurrents 2.1.
Downstream use: the rectangle as a resistor (2.1), 4 clauses: poles → 1.3; effective resistance → Tau Ceti `TauCeti.ElectricalNetwork.effResistance`; harmonic level → 1.4; current `W` → 1.5. Written and proved in `Suggested.lean`; it needed only `[Fintype ι]`.

- Source locators checked against the text: 4 ([Pu] Theorem 0.1 at Pu lines 10–11, Proof 2 at Pu lines 43–111; [An] "1925" at An lines 180–183, "1937-1939" at An lines 216–222, squares of Figure 3 at An lines 150–165).
- Library declarations opened at the pin: 23. Tau Ceti: `ElectricalNetwork`, `graph`, `edgeCond` (`ElectricalNetwork/Basic.lean`), `HarmonicAt`, `harmonicAt_def` (`Harmonic.lean`), `laplacian`, `groundedLaplacian`, `voltage`, `effResistance`, `apply_eq_add_div_effResistance_mul_voltage`, `effResistance_eq_div` (`EffectiveResistance.lean`), `current` (`Flow.lean`), `SimpleGraph.spanningTrees`, `rootedForests`, `numSpanningTrees_pos_iff` (`SimpleGraph/RootedForest.lean`), each with the hypotheses the contracts state. Mathlib: `Quot.finite`, `isPreconnected_Icc`, `Set.Finite.isClosed_biUnion`, `Finset.exists_max_image`, `measure_biUnion_finset`, `measure_iUnion`, `Measure.prod_prod`, `Real.volume_Ico`, `finProdFinEquiv`, `Nat.floor_lt`, `cannot_cube_a_cube`.
- Cross-roadmap citations resolved: 9 (table above), all on main.
- Elaboration: `Suggested.lean` elaborates with 8 `sorry` warnings and nothing else; the four proved statements carry no `sorry` of their own. The elaborated types of all 24 declarations were compared with the README: every theorem carries `[Fintype ι]`; the binders reported as lost are unused instance binders of the copied definitions `forestWeight` and `ust`. Nothing changed.
- One-tactic probe (`simp`, `rfl`, `aesop`, `exact?`) on the 8 sorried theorems: none closes.
- Headline theorems (2.1, 2.2, 3.1, 3.2, 3.3, 3.4): all statable and stated.
- Dependency check: `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. The pull request changes nothing outside the folder.
- Pull request text: read against the head; no sentence is contradicted (8 targets with `sorry`, 4 proved, 3 copied definitions, both suppliers on main).

Overlap check: read UniformSpanningTreesAndTransferCurrents, CoverTimeBoundsByEffectiveResistance, ElectricalNetworksAndRandomWalks, LaplacianSpectraAndSpanningTrees (scope and the cited sections), and searched every open head and main for squared rectangles, Smith networks and tilings by squares; nothing shared. Networks, voltages, effective resistance, spanning trees: Tau Ceti; forest weights: LaplacianSpectraAndSpanningTrees; uniform spanning tree, forest formula for voltages, Kirchhoff's current theorem: UniformSpanningTreesAndTransferCurrents; all cited, none restated. Tau Ceti's `Combinatorics/Tiling` holds placed tiles of protosets and lozenge tilings, no tiling of a rectangle by rectangles.

Source independence: 7 passages compared with 2 sources (Pu, An), none shared; largest share BSST, about 20 of 31 locators; contents of BSST could not be read, so the arrangement was not compared with it (the order network → resistance → rationality is forced by the Needs lines of 2.1, 2.2 and 3.1).

Research link: The headline targets are the theorems of Brooks, Smith, Stone and Tutte (1940) and Dehn (1903), as the README cites them; Putman's 2020 note, read, gives the harmonic-function proof of Dehn's theorem. The README names no later research that uses them.

## Not verifiable

- [BSST], every locator (§1.1, (1.13), (1.21), (1.23), (2.13), (2.14), §3.1, (3.13), §5.2, the table of §5.3, §10.1, §10.4): the DOI leads to Project Euclid, which offers no readable text; no other legal copy. The quoted table values (66, 64 and 130, 94) agree with my computed `C` and `n`, which does not check the locator.
- [BL], Theorems 2.1, 2.2, 3.1, 4.3 and the pages: the University of Washington REU host is in no licence class, and the page is not an author's own.
- Dehn (1903) and Moroń (1925): cited for attribution only, not opened; Dehn's title and pages agree with Pu line 114, Moroń's year with An lines 2144–2145.
- The statement that facebookresearch/atlas-lean has no Smith network: the repository was not read.

## Source issues

- **Error** in Pu at Proof 2, pp. 2–3: the source says its graph has one edge between two segments joined by some square and sums height differences over adjacent segments to get zero; it should be one edge per square (a multigraph), since a `2 × 2` square on two unit squares gives `1 − 2 = −1`; affects the proof.

## For the human reviewers

- **Scope.** Sources: [BSST] is a refereed article (Duke Math. J. 1940); [BL] is a set of REU notes and [Pu] an informal web note, both unpublished. The README names no later theory that uses the headline theorems.
- **Licence.** [BL] is hosted on the University of Washington REU programme's page (README line 527), a host I could not classify; I did not read it.
- **Not tested.** [BSST] has the largest share of the locators (about 20 of 31) and neither its text nor its table of contents could be read: the wording and arrangement checks were not made against it.

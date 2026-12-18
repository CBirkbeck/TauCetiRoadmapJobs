# Review of SquaredRectanglesAndElectricalNetworks (pull request #7019 at 635f4b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `cb36662`. Accepted, with no findings, no small corrections and no format notes. The folder is byte for byte what the previous review read, and that review had no findings to repair; the three changes (Lean core credited for `Quot`, `Quot.lift`, `Quot.sound`; the route of 1.5 pointing at step 3 of 1.3; the new address of [Pu]) were checked again against the toolchain and Mathlib at the pin and against 1.3, and every worked value of the twelve sampled targets was recomputed exactly on nine tilings. Left to the human reviewers: [BSST], which carries most of the locators, cannot be read from a legal place, and neither [BL] nor, this round, [Pu] could be read.

## Verified sound

The previous review (at `56298b1`) had no findings, small corrections or format notes. The folder has not changed since that head, and neither `main`'s copy of it nor the two supplier roadmaps have changed since the merge base. The three repairs it confirmed stand:

- "(Lean's `Quot`)" in the Conventions (line 50), "Lean core `Quot`, `Quot.lift`, `Quot.sound`; Mathlib `Quot.finite`, `Fintype.ofFinite`, `Classical.decEq`" in the *Needs:* line of 1.1 (line 103), and "Lean core's `Quot`, `Quot.lift`, `Quot.sound`" in the first "From Mathlib" bullet (line 472). At the pin, `Quot` and `Quot.lift` are set up in the toolchain's `Init/Prelude.lean` (`init_quot`); `Quot.finite` and `Fintype.ofFinite` are in `Mathlib/Data/Fintype/EquivFin.lean`, and `Classical.decEq` in `Mathlib/Basic/Logic/Basic.lean`.
- "(1.3, step 3)" in the route of 1.5 (line 204). Step 3 (lines 146–151) puts `(u, H − ε/2)`, for every `u ∈ [0, W)`, into a tile `j` with `y j + b j = H`, so `u ∈ [x j, x j + a j)`: the half-open covering 1.5 uses. Step 2 only gives the existence of pole tiles.
- The address of [Pu] (line 530) is `academicweb.nd.edu/~andyp/notes/TilingBySquares.pdf`; the note itself could not be read this round (below).

All values below were computed in exact rational arithmetic from the definitions of 1.1 (sides, the closure of "meet", `smithCond`), with the Laplacian's minors for `C` and the two-pole forests, a grounded solve for the voltage, and a brute-force list of spanning trees for 3.4. The tilings: Moroń's 33 × 32 with the README's corners; its quarter turn; 69 × 61 and 65 × 47 (placements reconstructed and checked to be exact partitions); the 2 × 2 grid; two squares side by side; two stacked; the tile `[0,1)×[0,2)`; the four-tile tiling of 3.1.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 segments, Smith network | 2 × 2 grid; 1 × 2 tile; Moroń; variant "overlap of positive length" on the grid | 3 segments at 0, 1, 2 with `c = 2`; 2 segments, `c = 1/2`; 6 segments, all `c ∈ {0, 1}`; variant gives 6 classes (two per level) | Checks true | none |
| 1.1 *Needs:* line (changed) | declarations at the pin | `Quot`, `Quot.lift` in core `Init/Prelude.lean`; `Quot.finite` (line 200), `Fintype.ofFinite` in `EquivFin.lean`; `Classical.decEq` in Mathlib | attribution correct | none |
| 1.2 connectivity | all nine tilings | graph connected in each (6, 6, 6, 6, 3, 2, 3, 2, 3 vertices, one component) | holds | none |
| 1.3 poles | all nine tilings | exactly one segment at level `H`, one at `0`; Moroń levels 0, 15, 18, 22, 23, 32 | holds | none |
| 1.4 node law | every segment of every tiling | interior sums all 0; poles: Moroń +33 / −33, grid +2 / −2; grid middle `2(0−1)+2(2−1) = 0` | holds, pole Check true | none |
| 1.5 total current (route changed) | all nine tilings | top-pole sum 33, 32, 69, 65, 2, 2, 1, 1, 2 = `W` in each | holds; step 3 is the covering step | none |
| 2.1 `R = H/W` | all nine tilings | grounded solve 32/33, 33/32, 61/69, 47/65, 1, 1/2, 2, 2, 1; `H/W` identical | holds | none |
| 2.2 levels are voltages | all nine tilings | Moroń `v` = 0, 5/11, 6/11, 2/3, 23/33, 32/33; grid 0, 1/2, 1; `level = W·v` at every segment | holds | none |
| 2.3 area | Moroń; 69 × 61; 65 × 47 | 1056 = 33·32; 4209 = 69·61; 3055 = 65·47 | holds | none |
| 3.1 commensurability | four-tile tiling; irrational single tile | merged conductances 3/2, 1/4, 3/2; 3 segments; `Z = 9/4 + 3/8 + 3/8 = 3`; `R = 1`; tile `[0,1)×[0,r)` has `H/W = r` | holds, hypothesis needed | none |
| 3.2 Dehn | `33 × 32`; grid construction with `H/W = m/k` | Moroń tiling is an exact partition; `u = W/k`, `X < W ⇒ ⌊X/u⌋ < k`, `Y < H = mu ⇒ ⌊Y/u⌋ < m` | holds | none |
| 3.3 integrality | Moroń; turn; 69 × 61; 65 × 47; grid; 1 × 2 tile | `(C, n)` = (66, 64), (64, 66), (69, 61), (130, 94), (4, 4); tile `C = 1/2`; Moroń `m i` = 36, 30, 28, 20, 18, 16, 14, 8, 2 | holds, Checks true | none |
| 3.4 Kirchhoff's count | every ordered pair `(p, q)` in every tiling | Moroń top/level 23: 9/33 = 3/11, signed crossings 18 over 66 trees; grid: 1 = 4/4; both sides equal for all pairs | holds, sign as stated | none |
| Worked example | Moroń with the stated corners | exact partition; 66 trees, 64 two-pole forests; `F_p` = 0, 30, 36, 44, 46, 64 | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LaplacianSpectraAndSpanningTrees 2.1 | yes, `### 2.1` on main | yes: `forestWeight w F = ∏_{e ∈ F} w e` | the copy equals main's declaration |
| 1.1 | UniformSpanningTreesAndTransferCurrents 1.1 | yes, `### 1.1` on main | yes: `ust`, `transferCurrent` | the copy of `ust` equals main's |
| 1.1 | UniformSpanningTreesAndTransferCurrents 2.2 | yes, `### 2.2` on main | yes: `pathCrossing`, `transferCurrent_eq_integral_pathCrossing` | the copy of `pathCrossing` equals main's |

Downstream use: Dehn's theorem (3.2), 5 clauses: rectangle with `W, H > 0` → binders of `exists_squared_tiling_iff`; tiling → `RectTiling (Fin n)` (1.1); squares → `a i = b i`; rationality → `∃ q : ℚ`; "only if" → 3.1.
Downstream use: integrality (3.3), 5 clauses: Smith network → 1.1; spanning trees → Tau Ceti `SimpleGraph.spanningTrees`; weight → `forestWeight` (LaplacianSpectraAndSpanningTrees 2.1); `C > 0` → 1.2 with Tau Ceti `SimpleGraph.numSpanningTrees_pos_iff`; `n`, `m i` → 2.2 and UniformSpanningTreesAndTransferCurrents 2.1.

- Source locators checked against the text: 3, all in An: "1925" (An lines 180–183), "1937–1939" (An lines 216–222), and the squares of Rectangles I and II in Figure 3 (An lines 150–165), which are the README's two lists.
- Library declarations opened at the pin: 10. Core: `Quot`, `Quot.lift`. Mathlib: `Quot.finite`, `Fintype.ofFinite`, `Classical.decEq`. Tau Ceti: `TauCeti.ElectricalNetwork.effResistance_eq_div` and `apply_eq_add_div_effResistance_mul_voltage` (hypotheses as the contract states them), `SimpleGraph.spanningTrees`, `SimpleGraph.rootedForests`, `SimpleGraph.numSpanningTrees_pos_iff`.
- Cross-roadmap citations resolved: 3 sections for the changed line (the table), plus UniformSpanningTreesAndTransferCurrents 2.1 `voltage_eq_sum_rootedForests_div`, all on main.
- Elaboration: `Suggested.lean` (unchanged by the pull request) elaborates with 8 `sorry` warnings and nothing else. Replacing each `sorry` by `simp`, by `rfl` and by `aesop` on a copy closes none of the 8. The two instance binders the signature comparison shows as lost belong to the copied `forestWeight` and `ust`, whose bodies do not use them, as in the suppliers on main.
- Headlines 2.1, 2.2, 3.1, 3.2, 3.3 and 3.4 are all stated; 2.1 and 2.2 are proved in the file from the Layer 1 targets.
- Dependency check: `depcheck: 42 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. Outside the folders the pull request names as its own, it changes nothing.
- Record: no heading, layer, item or Lean declaration is removed, renamed or added against the README at the merge base.
- Pull request text: the row for this roadmap describes exactly the three changes of the diff, and "Nothing here changes what a target states" holds for this folder.

Overlap check: read UniformSpanningTreesAndTransferCurrents, CoverTimeBoundsByEffectiveResistance, ElectricalNetworksAndRandomWalks and LaplacianSpectraAndSpanningTrees on main, and TransienceOfInfiniteNetworksAndTrees at its open head; nothing shared. A search of main and of the open heads for Smith networks and squared rectangles finds this roadmap only. Forest weights are owned by LaplacianSpectraAndSpanningTrees, and the uniform spanning tree, the forest formula and Kirchhoff's current theorem by UniformSpanningTreesAndTransferCurrents; both are cited, not restated.

Source independence: changed passages only. 3 passages compared with 1 source (An), none shared: the References entry for [An], the Worked example and the Examples of Layer 3. The changed lines themselves name declarations, a step number and an address, and have no source passage to compare with; [Pu] could not be read this round. Largest share of the locators: BSST, about 20 of 31, not readable. The diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: Lyons–Peres, *Probability on Trees and Networks* (Cambridge UP), as the previous review read it, credits Brooks–Smith–Stone–Tutte (1940) with the transfer-current theorem behind 3.4 and ties square tilings to Benjamini–Schramm (1996) and Cannon–Floyd–Parry (1994); the README cites BSST and Dehn (1903) for its headlines. Rests on the README and that earlier reading.

Scope: mainstream mathematics — [BSST], Duke Math. J. 7 (1940), 312–340 (DOI resolver redirects to Duke Mathematical Journal vol. 7 issue 1; pages from Lyons–Peres' bibliography and Pu's references), carries every headline; Dehn, Math. Ann. 57 (1903), from Pu's references.

## Not verifiable

- [BSST], every locator (§1.1, (1.13), (1.21), (1.23), (2.13), (2.14), §3.1, (3.13), §5.2, the table of §5.3, §10.1, §10.4): the DOI leads to Project Euclid, which gives no readable page, and no other legal copy is known. The computed `(C, n)` = (66, 64) and (130, 94) agree with the values the README attributes to the §5.3 table, which does not check the locator.
- [BL], Theorems 2.1, 2.2, 3.1, 4.3 and their pages: the host is a university programme's page, not an author's, and is in no licence class. Not read.
- [Pu], Theorem 0.1 and Proof 2: this round the sources service declined the new address (the address does not name the author), and no cached text was found. The locators and the redirect of the old address were therefore not re-tested; the previous review read the note at this address.
- Dehn (1903) and Moroń (1925): cited for attribution only; Moroń's paper is entry [49] of An (An line 2144).

## Source issues

- none

## For the human reviewers

- **Licence.** [BL] is hosted on the University of Washington REU programme's page (References, line 527), a host I could not classify. Not read.
- **Licence.** [Pu] is on its author's university page (References, line 530), but the address spells only a short form of the name, so the sources service did not accept it as an author's page this round.
- **Not tested.** [BSST] has the largest share of the locators (about 20 of 31). Neither its text nor its table of contents could be read, so wording and arrangement were not compared against it.

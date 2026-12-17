# Review of SquaredRectanglesAndElectricalNetworks (pull request #7019 at 56298b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `cb36662`. Accepted, with no findings, no small corrections and no format notes: the change repairs all three remarks of the previous review (`Quot`, `Quot.lift` and `Quot.sound` credited to Lean core, the route of 1.5 pointing at step 3 of 1.3, the new address of [Pu]), each checked against the toolchain and Mathlib at the pin, against 1.3 and against the cached note, and every worked value of the twelve sampled targets recomputes exactly. Left to the human reviewers: [BSST], the source with most of the locators, still cannot be read from a legal place, and [BL] sits on a host I could not classify.

## Verified sound

The previous review's remarks, at this head:

- C01 (`Quot` credited to Mathlib): repaired in all three places. The Conventions now say "(Lean's `Quot`)" (line 50). The *Needs:* line of 1.1 reads "Lean core `Quot`, `Quot.lift`, `Quot.sound`; Mathlib `Quot.finite`, `Fintype.ofFinite`, `Classical.decEq`" (line 103). The first "From Mathlib" bullet opens "Lean core's `Quot`, `Quot.lift`, `Quot.sound`" (line 472). At the pin, `Quot`, `Quot.lift` and `Quot.sound` are primitives of the toolchain's `Init/Prelude.lean`. `Quot.finite` and `Fintype.ofFinite` are declared in `Mathlib/Data/Fintype/EquivFin.lean`, and `Classical.decEq` in `Mathlib/Basic/Logic/Basic.lean`. "Lean core" before backticked names in a *Needs:* line has precedent on `main` (OnlineLearningAndLittlestoneDimension, PropositionalSatisfiability).
- C02 (1.5 cited step 2 of 1.3): repaired. Line 204 now reads "(1.3, step 3)". Step 3 (lines 146–151) puts `(u, H − ε/2)` in a tile `j` with `y j + b j = H` for every `u ∈ [0, W)`. So it gives `u ∈ [x j, x j + a j)`, the half-open covering that 1.5 uses. Step 2 is the existence of the pole tiles.
- N01 (address of [Pu]): repaired. Line 530 now gives `academicweb.nd.edu/~andyp/notes/TilingBySquares.pdf`. The cached text of the note was fetched from that address (Pu line 2): three pages, dated July 9, 2020, with Theorem 0.1 on p. 1 and Proof 2 on pp. 2–3.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 segments, Smith network | 2 × 2 grid; tile `[0,1)×[0,2)`; Moroń 33 × 32 | 3 segments at 0, 1, 2, `c = 2` each; 2 segments, `c = 1/2`; 6 segments, 9 unit wires, none parallel | Checks true | none |
| 1.1 *Needs:* line (changed) | declarations at the pin | `Quot`, `Quot.lift`, `Quot.sound` in core `Init/Prelude.lean`; `Quot.finite`, `Fintype.ofFinite`, `Classical.decEq` in Mathlib | attribution correct | none |
| 1.2 connectivity | Moroń, quarter turn, 69 × 61, 65 × 47, 2 × 2, 3.1 tiling | each Smith graph connected (search from the bottom segment reaches all 6, 6, 6, 6, 3, 3 vertices) | holds | none |
| 1.3 poles | same seven tilings | exactly one segment at `H` and one at `0`; all levels in `[0, H]` (Moroń: 0, 15, 18, 22, 23, 32) | holds | none |
| 1.4 node law | every segment of every tiling above | interior sums 0; top pole `−W` (−33), bottom `W` (33); 2 × 2: `2(0−1)+2(2−1) = 0` | holds, pole Check true | none |
| 1.5 total current (route changed) | all tilings | top-pole sum = `W`: 33, 32, 69, 65, 2, 2, 1, 1; step 3 of 1.3 gives the covering | holds, pointer correct | none |
| 2.1 `R = H/W` | Moroń; turn; side by side; stacked; 2 × 2; 1 × 2 tile; 3.1 tiling | grounded solve: 32/33, 33/32, 1/2, 2, 1, 2, 1; `H/W` identical | holds | none |
| 2.2 levels are voltages | Moroń; 2 × 2; 69 × 61; 65 × 47 | Moroń `v = 0, 5/11, 6/11, 2/3, 23/33, 32/33` = level/33; `level = W·v` in every tiling | holds | none |
| 2.3 area | Moroń; 69 × 61; 65 × 47 | 1056 = 33·32; 4209 = 69·61; 3055 = 65·47 | holds | none |
| 3.1 commensurability | 3.1 tiling; irrational single tile | wires 3/2, 1/4, 1/2, 1; 3 segments; `Z = 3/8+9/4+3/8 = 3`; `R = 1`; `[0,1)×[0,r)` gives `H/W = r` | holds, hypothesis needed | none |
| 3.2 Dehn | Pu Theorem 0.1; `33 × 32` | source states the same iff (Pu lines 10–11); Moroń tiling partitions the rectangle exactly | holds | none |
| 3.3 integrality | Moroń; turn; 69 × 61; 65 × 47; 2 × 2; 1 × 2 tile | `(C, n)` = (66, 64), (64, 66), (69, 61), (130, 94), (4, 4); `C = 1/2`; Moroń `m i` = 36,30,28,20,18,16,14,8,2 | holds, Checks true | none |
| 3.4 Kirchhoff's count | Moroń top/level 23; 2 × 2 top/middle; every ordered pair, every tiling | weighted crossings 18 over 66 trees = 3/11 = 9/33; 2 × 2: 4/4 = 1; equality for all pairs | holds, sign as stated | none |
| Worked example | Moroń with the stated corners | exact partition; levels 0,15,18,22,23,32; `F_p` = 0,30,36,44,46,64; 64 two-pole forests | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LaplacianSpectraAndSpanningTrees 2.1 | yes, `### 2.1` on main | yes: `forestWeight w F = ∏ e ∈ F, w e` | the copy matches main's `Suggested.lean` |
| 1.1 | UniformSpanningTreesAndTransferCurrents 1.1 | yes, `### 1.1` on main | yes: `ust`, `transferCurrent` | the copy of `ust` matches main's |
| 1.1 | UniformSpanningTreesAndTransferCurrents 2.2 | yes, `### 2.2` on main | yes: `pathCrossing`, `transferCurrent_eq_integral_pathCrossing` | the copy matches main's |

Downstream use: Dehn's theorem (3.2), 5 clauses: rectangle with `W, H > 0` → binders of `exists_squared_tiling_iff`; tiling → `RectTiling (Fin n)` (1.1); squares → `a i = b i`; rationality → `∃ q : ℚ`; "only if" → 3.1.
Downstream use: integrality (3.3), 5 clauses: Smith network → 1.1; spanning trees → Tau Ceti `SimpleGraph.spanningTrees`; weight → `forestWeight` (LaplacianSpectraAndSpanningTrees 2.1); `C > 0` → 1.2 with Tau Ceti `SimpleGraph.numSpanningTrees_pos_iff`; `n`, `m i` → 2.2 and UniformSpanningTreesAndTransferCurrents 2.1.

- Source locators checked against the text: 5. Pu: Theorem 0.1 on p. 1 (Pu lines 10–11) and Proof 2 on pp. 2–3 (Pu lines 43–111). An: "1925" (An lines 180–183), "1937–1939" (An lines 216–222) and the squares of Rectangles I and II in Figure 3 (An lines 150–165), which match the README's lists.
- Library declarations opened at the pin: 6. In the Lean core: `Quot`, `Quot.lift`, `Quot.sound`. In Mathlib: `Quot.finite`, `Fintype.ofFinite`, `Classical.decEq`.
- Cross-roadmap citations resolved: 3 (the table above), all on main. Main has not changed this roadmap or its two suppliers since the merge base.
- Elaboration: `Suggested.lean` (unchanged by the pull request) elaborates with 8 `sorry` warnings and nothing else. The one-tactic probe (`simp`, `aesop`, `rfl` on a copy of the file) closes none of the 8 sorried theorems. The two binders the signature check reports as lost are unused instance binders of the copied `forestWeight` and `ust`, as on main.
- Headline theorems 2.1, 2.2, 3.1, 3.2, 3.3 and 3.4 are all statable and all stated. 2.1 and 2.2 are proved in the file.
- Dependency check: `depcheck: 41 roadmaps, 140 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The automatic checks all passed. The pull request changes nothing outside the roadmap folders it names as its own.
- Pull request text: the SquaredRectanglesAndElectricalNetworks row of the description matches the diff. It describes three changes: Lean core credited in three places, step 3 of 1.3, and the redirected address. "Nothing here changes what a target states" holds for this folder: no heading or declaration is removed or added, and no layer is retitled.

Overlap check: read UniformSpanningTreesAndTransferCurrents, CoverTimeBoundsByEffectiveResistance, ElectricalNetworksAndRandomWalks and LaplacianSpectraAndSpanningTrees on main, and TransienceOfInfiniteNetworksAndTrees at its open head. I also searched every open head and main for squared rectangles, Smith networks and tilings by squares, and the only hits are this roadmap and an unrelated sentence in GlobalHolomorphicFunctions. Nothing is shared. Forest weights belong to LaplacianSpectraAndSpanningTrees; the uniform spanning tree, the forest formula and Kirchhoff's current theorem belong to UniformSpanningTreesAndTransferCurrents. Both are cited, not restated. The diff removes no layer and no item.

Source independence: changed passages only. 5 passages compared with 2 sources (Pu, An), none shared: the changed route of 1.5 and the changed [Pu] entry, and the README's text at Pu Theorem 0.1, Pu Proof 2 and An "1925". The other changed lines only name declarations. The largest share of the locators is BSST, about 20 of 31. The diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: Lyons–Peres, *Probability on Trees and Networks* (Cambridge UP; read at the authors' page), printed p. 120 and §9.6 notes p. 334, credits Brooks–Smith–Stone–Tutte (1940) with the two-edge transfer-current theorem (3.4 here). They tie its square tilings to Benjamini–Schramm (1996) and Cannon–Floyd–Parry (1994). The README cites BSST and Dehn (1903) as the headlines' sources.

Scope: mainstream mathematics — [BSST], Duke Math. J. 7 (1940), 312–340 (DOI resolver redirects to Duke Mathematical Journal vol. 7 issue 1; pages from Lyons–Peres' bibliography and Pu's references), carries every headline; Dehn, Math. Ann. 57 (1903), from Pu's references.

## Not verifiable

- [BSST], every locator (§1.1, (1.13), (1.21), (1.23), (2.13), (2.14), §3.1, (3.13), §5.2, the table of §5.3, §10.1, §10.4): the DOI resolves to Project Euclid, which returned no readable page. I found no other legal copy. The computed `C` and `n` (66, 64 and 130, 94) agree with the values the README attributes to the §5.3 table, but that does not check the locator.
- [BL], Theorems 2.1, 2.2, 3.1, 4.3 and their pages: the University of Washington REU host is in no licence class, and the page is not an author's own. Not read.
- Dehn (1903) and Moroń (1925): cited for attribution only. Dehn's title and pages agree with Pu line 114, and Moroń's year with An lines 2144–2145.

## Source issues

- **Error** in Pu at Proof 2, pp. 2–3: the source joins two segments by a single edge when some square links them, then sums height differences over adjacent segments to get zero; it should take one edge per square (a multigraph), since one 2 × 2 square above two unit squares breaks the sum; affects the proof.

## For the human reviewers

- **Scope.** The headlines rest on [BSST] (Duke Math. J. 1940). [BL] is a set of REU notes and [Pu] an informal web note, both unpublished. Each headline also cites [BSST]. The README itself names no later theory that uses its headlines.
- **Licence.** [BL] is hosted on the University of Washington REU programme's page (References, line 527), a host I could not classify. I did not read it.
- **Not tested.** [BSST] has the largest share of the locators (about 20 of 31). Neither its text nor its table of contents could be read, so the wording and arrangement were not compared against it.

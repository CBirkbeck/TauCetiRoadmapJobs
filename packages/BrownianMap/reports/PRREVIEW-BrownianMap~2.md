# Review of BrownianMap (pull request #7914 at 2d5b586)
**Verdict:** needs changes

**Summary.** Changes are needed for one reason, the same one as before and now half repaired: `Suggested.lean` still cannot be built at this head, because it imports the Lean file of PositiveLabelledTrees, which only an open pull request has. The mathematics was read again in full against Le Gall's three papers and recomputed, including the two proof steps added since the last review, and nothing was found false; on a probe copy with that one supplier file added, the module elaborates with `sorry` as its only warning. There are one small correction and three format notes, and nothing is left for a human to decide.

## R01 (P2) — At this head the Lean file does not build: the import of PositiveLabelledTrees has no file behind it

An implementer who checks out this head cannot elaborate a single target, so the acceptance test tests nothing yet. `TauCetiRoadmap/BrownianMap/Suggested.lean` line 4 imports `TauCetiRoadmap.PositiveLabelledTrees.Suggested`; there is no folder `TauCetiRoadmap/PositiveLabelledTrees/` in the tree at `2d5b586`, and the build of the module stops with "bad import" on that line. The roadmap exists only at the head of the open pull request that adds it. The file uses three of its declarations: `positiveLaw` (in `IsRootLimitAlong`, line 304), and `RootedQuad` and `forgetMark` (lines 649–657), on which the headline `tendsto_rootedQuad_brownianMap` rests.

This is R01 of the previous review, half repaired: main is merged, `TauCetiRoadmap.BrownianSnake.Suggested` resolves, and all citations of BrownianSnake on the `*Needs:*` lines now resolve. The second half stands as it was. The text is sound on this point: on a probe copy with the Lean file of PositiveLabelledTrees taken from its open head, the module elaborates with 42 `sorry` warnings and no other message. The smallest change is one of order, not of text: let PositiveLabelledTrees reach main, merge main into this branch, and have the file built then. The description's dependency list already says the supplier merges first; what is missing is a head at which the build passes.

## C01 — Two results the text relies on carry no locator: U Proposition 3.2 and G Lemma 5.1

A reader cannot tell from §2.3 where three of the four displayed relations come from. The section closes with "See U Theorem 2.3 and Proposition 3.1" (README line 236), but `D̃ ≤ d_Z`, `D(0,t) = D̃(0,t)` and `D̃(t,s_*) = D(t,s_*) = Z_t + Δ` are parts (i), (ii) and (iii) of U Proposition 3.2, and Proposition 3.1 has none of them. Part (iv) of the same proposition (the first and last hits of `−r` give two geodesics of the cut quotient that meet only at their ends) is the limit statement §5.1 asks for at lines 501–506, also without a locator. Proposition 3.2 is cited nowhere in the README.

In §4.2 the displayed estimate `visit_bound` (lines 441–448) is G Lemma 5.1, with the same `U`, `u₀`, `δ`, `η` and the same three conditions; the bullet cites G Lemmas 5.2–5.4 for the approximations and not Lemma 5.1 for the estimate. Adding "U Proposition 3.2 (i)–(iii)" at the display of §2.3, "(iv)" at the convergence of the boundaries in §5.1, and "G Lemma 5.1" at `visit_bound` would do.

## N01 — Mathematics is still written with TeX delimiters throughout

The README uses `$…$` and `$$…$$` on almost every line (lines 3–5, 60–66, 165–168, 605–610). The house style is Unicode with ASCII in code spans, and an indented code block for a display. This note of the previous review is not taken up.

## N02 — The Lean file states the whole proof route, not only the headline theorems

Of the 42 sorried theorems about five are the results the roadmap exists for (`existsUnique_brownianMapLaw`, `identification`, `tendsto_distances`, `tendsto_rootedQuad_brownianMap`, `tendsto_rootedQuad_gh`); the others are steps of Le Gall's proof (`measurable_goodScale`, `traversal_window`, `marked_projection_spec`, …), with long definitions (`GoodScale`, `succeeds`, `rightBranch`) that no headline needs. As an acceptance test this fixes one route. The author may prefer to keep them; if not, the README already carries each as a target. The module docstring would also name the headline theorems and say that all are statable at the pins.

## N03 — The header imports other roadmaps' Lean files

Lines 2–3 import `TauCetiRoadmap.BrownianSnake.Suggested` and `TauCetiRoadmap.GromovHausdorffProkhorov.Suggested`. The house rule asks for Mathlib and `TauCeti.*` modules only; BrownianSnake's own file on main does the same, and `labelScale`, `scaledContours`, `PointedQuad` and `GHPSpace` are declared nowhere else, so there is nothing smaller to import today.

## Previous review

- R01 (the file does not build; 22 citations of BrownianSnake unresolved): partly repaired. The citations resolve and line 2 builds; line 4, `import TauCetiRoadmap.PositiveLabelledTrees.Suggested`, still has no file. Raised again as R01.
- C01 (`traversal` stated less than §5.2): repaired. The theorem now ends "∀ x ∈ nearMark, ∀ rev : Bool, ∀ k ∈ Set.Icc j i, ∀ l ≤ i, crossing x rev j l + (k : ℝ) - j ≤ crossing x rev k l + δ n*h + 2", which is U (17) in both orientations with the same `δ`.
- C02 (§§3.1, 3.2, 4.1 without locators): repaired. §3.1 has "G Theorem 8.1 gives rerooting for finitely many sampled points. U (46) uses the three-point identity"; §3.2 "(U (38)–(39), proof of Proposition 6.1)" and "G Corollary 6.2"; §4.1 "(`descend`, U §2.6)" and "(U p. 8 and §2.6)". Each was read at its place.
- N01 (TeX delimiters): not repaired; N01 above.
- N02 (Lean names absent from the README; journals in the references): repaired. Every declared name now appears in the README in code font, and the references give the three journals.
- N03 (the Check of §1.1 did not separate the two arcs): repaired. The added Check with `z = (0,0,−1,0,0)` gives `A_z(1/4,3/4) = 0` against `d_z = 2`, recomputed below.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | BrownianSnake §§1.2, 3.2 | yes, main | yes | `Compatible` for every continuous `g`; `reroot` with recentring |
| 1.1 | ContinuumRandomTrees §§2.1–2.2 | yes, main | yes | `codingMin`, `codingDist`; triangle inequality for every continuous `g` |
| 1.3 | BrownianSnake §3.1 | yes, main | yes | `IsSnakeLaw`, `existsUnique_snakeLaw` |
| 1.3 | GromovHausdorffProkhorov §§2.4, 3.2, 4.4, 7.1 | yes, main | yes | §3.2: distortion `2η` gives distance `≤ 2η`, hence the 1-Lipschitz class map |
| 2.1 | BienaymeGaltonWatsonTrees §2.3 | yes, main | yes | contour with the terminal root visit |
| 2.1 | PlanarMaps §§1.3, 1.5–1.7, 2.1–2.4 | yes, main | yes | §2.4: contour bound `ℓ(u)+ℓ(v)−2m+2` on a directed interval |
| 2.1 | BrownianSnake §4.1 | yes, main | yes | `LabelledTree n`, `contourAddr` including `i = 2n` |
| 2.2 | BrownianSnake §§4.1, 6.1 | yes, main | yes | `labelScale = (9/(8n))^{1/4}`; `d_Q(b_i, b(c_i)) ≤ 2` |
| 2.3 | BrownianSnake §§4.1, 5.2 | yes, main | yes | `tendsto_scaledContours` on the real pair |
| 2.3 | BrownianSnakeExcursions §6.1 | yes, open head | yes | no common one-sided minima; unique interior minimum |
| 2.3 | ContinuumRandomTrees §§4.3–4.4 | yes, main | yes | excursion law; `crtClass e` codes `2e`, hence "undoubled" here |
| 2.3 | SkorokhodSpace §2.2 | yes, main | yes | almost sure realisation on a Polish space |
| 3.1 | BrownianSnake §§4.2, 6.1 | yes, main | yes | corner rotation as a permutation; error `2m/(n+2)` |
| 3.1 | PlanarMaps §§2.3, 4.5 | yes, main | yes | CVS; mark uniform given the rooted map |
| 3.1 | PositiveLabelledTrees §1.1 | yes, open head | yes | `RootedQuad`, `forgetMark` |
| 3.1 | GromovHausdorffProkhorov §7.3 | yes, main | yes | sampled distance matrices |
| 3.2 | BrownianSnake §3.1 | yes, main | yes | Hölder below `1/4` in time |
| 3.2 | BrownianSnakeExcursions §6.2 | yes, open head | yes | `C_{k,δ} ε^{4k−δ}` for `0 < δ ≤ 1`, every `k ≥ 1` |
| 3.3 | BrownianSnake §§2.3, 5.4 | yes, main | yes | branch increments; `IsSnakeLaw.map_reroot` |
| 3.3 | BrownianSnakeExcursions §§5.3, 6.1 | yes, open head | yes | `ε²` mass with barrier `ε/8`, also for the minimum-rooted code |
| 3.3 | ContinuumRandomTrees §§2.2, 4.3 | yes, main | yes | |
| 4.1 | BrownianSnakeExcursions §6.1 | yes, open head | yes | |
| 4.2 | PositiveLabelledTrees §§1.1, 2.3–2.4, 3.1, 3.3 | yes, open head | yes | `positiveLaw n 1` uniform on stored labels `≥ 0`; §§2.3–3.3 read at their openings and signatures |
| 4.2 | BrownianSnake §§2.4, 6.1 | yes, main | yes | `ancestralValue` |
| 4.2 | BrownianSnakeExcursions §§5.3, 6.1 | yes, open head | yes | |
| 5.1 | BrownianSnakeExcursions §6.1 | yes, open head | yes | depth law without atoms, support `[0,∞)` |
| 5.2 | BrownianSnake §§2.2–2.3, 5.2, 6.1 | yes, main | yes | |
| 5.2 | PlanarMaps §§1.2–1.4, 2.3, 4.5 | yes, main | yes | |
| 5.2 | ContinuumRandomTrees §4.3 | yes, main | yes | |
| 5.3 | BrownianSnake §3.2 | yes, main | yes | `reverseCode` |
| 5.3 | BrownianSnakeExcursions §§2.1–2.3, 3.1, 4.1–4.2, 6.1 | yes, open head | yes | §§2.1–4.2 read at their headings and signatures |
| 5.4 | BrownianSnakeExcursions §§3.1, 4.2, 6.1 | yes, open head | yes | |
| 5.5 | BrownianSnakeExcursions §4.3 | yes, open head | yes | U Lemma 2.2 for `0 < ε < μ/2`, forward and reversed |
| 6.1 | BrownianSnakeExcursions §6.1 | yes, open head | yes | |
| 6.3 | BrownianSnake §6.1 | yes, main | yes | |
| 6.3 | PositiveLabelledTrees §1.1 | yes, open head | yes | |
| 6.3 | PlanarMaps §§1.3, 2.3, 3.2, 4.5 | yes, main | yes | §3.2: `n + 2` pointings of each rooted class |
| 6.3 | GromovHausdorffProkhorov §§3.1, 6.1 | yes, main | yes | bound `η + max η ε`; `toGHSpace` 1-Lipschitz |
| 6.3 | SkorokhodSpace §2.2 | yes, main | yes | |
| 6.4 | BrownianSnake §3.1 | yes, main | yes | |

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 arc cost, chain distance (`arcCost`, `star_greatest`, `star_radial`) | `g=(0,1,0,1,0)`, `z=−g`; `z=(0,1,0,−1,0)`; `z=(0,0,−1,0,0)`; `s=t` | `A(0,½)=2`, `d_g(0,½)=0`; second `z`: `A(¼,¾)=1−1+2=2=|Δz|`; third: `max(−1,0)=0`, `A=0`, `d_z=2`; `A(s,s)=0` | Checks true; U §2.4 | none |
| 2.1 `cut_bounds`, U §3.1 (i)–(iv) | root with leaves `−1, 0` | visits `0,−1,0,0,0`, `d=2`; closed: children adjacent; cut: `3 = −1+0+2+2`, both routes length 3; mark at 2 | Check true, bound tight | none |
| 2.3 `limit_bounds`, U Thm 2.3, Props 3.1–3.2 | each displayed relation against its source | `D≤D*≤D°`: Thm 2.3 (b); `D(s,s*)=Z_s+Δ`: (a); `D̃≤d_Z`, root and mark equalities: Prop 3.2 (i)–(iii) | supported | C01 |
| 3.1 `marked_law` | finite map; three points against all | mark uniform given rooted map; corner rotation keeps tree law; error `2m/(n+2)→0`; G Thm 8.1 for `k` points, U (46) | supported | none |
| 3.2 `ball_bounds`, U (38)–(39) | Markov at order `k`, `b=r^{4−δ}`, loss `δ/2` | exponent `4k−δ/2−(4−δ)(k+1)=(k+1)δ−4−δ/2`; lower: interval of length `(r/2C)^{4+δ}` | as stated | none |
| 3.3 `zero_sets`, U Thm 2.3, Prop 3.1 | time pairs at the root; `a=b` | `A_Z(0,t)=A_Z(1,t)` (cyclic), so tree-level `D°=0` equals the time-level clause; `d_Z=0` is Prop 3.1 (b) | matches | none |
| 3.4 `holder_comparison`, U Prop 6.1 | `D=0`; centres of last exits | `0^{1−δ}=0`; half-balls within `3l/2<2l` of `x`; count `≤ C l^{−2δ}`, cost `≤ n_max·l` | matches U | none |
| 4.1 `simple_geodesic`, U §2.6 | `r=0`; `r=Z_s+Δ`; `s=0` | `descend z s 0=s`; end is `s*` by uniqueness; arc through 0 between `S_r`, `S'_r` has minimum `−r`, cost 0 | matches U | none |
| 4.2 `visit_bound`, `lowerLift`, G §4.2, Lemma 5.1 | hypotheses side by side | `u₀<U/2`, `δ<u₀/2`, `u₀≤u<v≤U`, window `[η/2, g_u]`, drop on `[u−δ,u]`, bound `CαP(V)`: identical | matches G | C01 |
| 5.1 `separation`, U Lemma 3.4 | conditional version, size in `[v⁴n, 2v⁴n]` | `M^{1/4}∈[vh, 1.19vh]`; depth `≤ 11·1.19vh=13.1vh<15vh`; range `[1.19vh, 9vh]` inside each `[M^{1/4}, 9M^{1/4}]` | consistent | none |
| 5.2 `traversal`, U Lemmas 4.1, 4.3, (17) | `l≥j`; `l<j<k` | triangle: surplus `4ah/3−2(i−j) > −2`; boundary order `γ̄(j),γ̄(k),γ̄'(j),γ̄'(l)` alternates, splice reduces to `l=j` | (17) follows as written | none |
| 5.3 `Scales.Valid`, `good_scales`, U Lemma 5.1 | feasibility; `L` range | `α/3<b<a<α/2`; window nonempty iff `(1+λ)^{1/4}(b+h')<a+l`; `K^{2−⌊L/2⌋}<m` iff `⌊L/2⌋≥ℓ₀` | README's λ condition is the one U's proof needs | source issue |
| 5.4 `succeeds`, `traversal_window`, U Lemma 5.2 | size band `d⁴n<M<(1+λ)d⁴n` | `j_M≤u`, `v≤i_M`; depth band at size `M` inside test 2; `δ_M M^{1/4}≤δ_{⌊d⁴n⌋}n^{1/4}`; `15α<1.5<b+h'` | matches (a′)–(f′), (27) | none |
| 5.5 `local_failure`, U Lemma 5.3 | `ε<m≤r`; eight steps of width `ε/4` | `r−ε>0`; step threshold `≤ −r+ε+√ε/2 < −r+√ε` for `ε<¼` | matches U (30) | none |
| 6.1 `sparse_canonical`, U Lemma 7.1 | index range; cap `A` | `i<⌊2^kL⌋` gives `(i+1)2^{−k}≤L`; `Δ<∞` a.s., so the cap is removed along countable `A` | matches | none |
| 6.2 `identification`, U Thm 7.2 | increments `0,−1,+1,0` | exceptional edges 2; counted vertices 1 (only the third); `2 ≤ 1+1`; cost `o(2^{k(δ−β')})→0` for `δ<β'` | Check true | none |
| 6.3 `finite_comparison` | `n` faces; file's `n+1` | distortion `‖D_n−B‖+4a_n+4a_n=2η`; `η+max(η,ε)≤2η+ε` with `ε=2/(n+2)`; file: `2/(n+3)`, `labelScale (n+1)` | as stated | none |
| 6.3 `tendsto_rootedQuad_brownianMap`, U Thm 1.1 | `q=4`, `p=2` | `c₄=(9/8)^{1/4}=κ₂`; `λ₂=1/√2`, height scale `1/√(2n)`; fibres of `forgetMark` have `n+2` points | matches U | R01 |
| 6.3 `tendsto_rootedQuad_gh` | forgetting the measure | `toGHSpace` 1-Lipschitz, so bounded continuous tests pull back | follows | none |
| 6.3 `tendsto_distances` | subsequence criterion | every subsequential limit has `D=D*` by §6.2, so the whole sequence converges to `(e,Z,D*)` | follows | none |
| 1.3 `existsUnique_brownianMapLaw` | two projections `Q`, `Q'` | `F p` is a pseudometric for every `p`; `Presents` fixes the class up to measured isometry, so `Q∘F=Q'∘F` | unique | none |
| 6.4 `pair_law`, `identification_of_pair_law`, U Cor 7.3 | `D'=D*`; `D'≤D*`, equal sampled law | `E[φ(D*)−φ(D')]=0`, `φ` strictly increasing, forces equality a.e., then everywhere by continuity and full support | holds | none |

- Source locators checked against the text: 31 (U: Theorems 1.1, 2.3, 2.4, 7.2, Propositions 3.1, 3.2, 6.1, Lemmas 2.2, 3.4, 4.1–4.3, 5.1–5.3, 7.1, Corollary 7.3, §§2.4, 2.6, 3.1, pp. 8 and 43, (17), (27)–(28), (30), (38)–(39), (46); G: §4.2, Lemmas 5.1–5.4, Corollary 6.2, Proposition 6.3, Propositions 7.1–7.2, Theorems 7.4, 7.6, 8.1, Corollary 8.3; L: Lemma 2.4, Theorem 3.4, Propositions 4.2–4.3, (20)–(23)).
- Supplier declarations opened: `codingMin`, `codingDist`, `firstArgmin` (ContinuumRandomTrees `Suggested.lean`); `Compatible`, `IsSnakeLaw`, `ancestralValue`, `IsReconstruction.apply_eq_ancestralValue`, `reverseCode`, `labelScale`, `scaledContours`, `PointedQuad` (BrownianSnake); `IsCVSEquiv` (PlanarMaps); `GHPRep`, `GHPSpace`, `GHPSpace.toGHSpace` (GromovHausdorffProkhorov); `code_oscillation`, `crossing_mass_subtrees`, `nearMinMass_moment` (BrownianSnakeExcursions, open head); `positiveLaw`, `RootedQuad`, `forgetMark`, `cvs_atRoot` (PositiveLabelledTrees, open head).
- Cross-roadmap citations resolved: 40 rows above, all found; dependency check: `depcheck: 143 roadmaps, 709 edges, 0 problem(s)`; section check: `0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line), the two open suppliers read at their heads.
- Elaboration: fails at the head on line 4 (R01); on the probe copy, 42 `sorry` warnings and nothing else. Eight one-tactic probes (`rfl`, `simp`, `infer_instance`, `measurability` on `isClosed_chain_sublevel`, `existsUnique_starMap`, `exists_projection`, `existsUnique_brownianMapLaw`, `existsUnique_grids`, `measurable_goodScale`, `existsUnique_quadMap`, `existsUnique_rootedQuadMap`) closed nothing. The file has no `variable` line, so every binder is in its own signature; each signature was read against its README statement.
- Downstream use: GHP convergence of uniform rooted quadrangulations (`tendsto_rootedQuad_brownianMap`, from the Summary), 6 clauses: rooted classes → PositiveLabelledTrees §1.1; uniform law → Mathlib `uniformOn`; measured vertex class → §6.3 with PlanarMaps §1.6 and GromovHausdorffProkhorov §2.4; scale → BrownianSnake §4.1; limit law → §§1.1–1.3 with BrownianSnake §3.1; convergence in law → GromovHausdorffProkhorov §§4.4, 7.1.
- Downstream use: joint convergence of contour, labels and distances (`tendsto_distances`), 3 clauses: coded pair → BrownianSnake §4.1; interpolated distances → §2.2; limit `(e, Z, D*)` → §§1.1–1.2. Gromov–Hausdorff corollary (`tendsto_rootedQuad_gh`), 1 further clause: forgetting the measure → GromovHausdorffProkhorov §6.1.
- Filed text: none found.
- Overlap check: read PositiveLabelledTrees, BrownianSnakeExcursions, BrownianSnake, RandomRecursiveTreesAndPreferentialAttachment, MarkovBranchingTrees, GrowthFragmentations; nothing shared (PlanarMaps excludes scaling limits of maps; BrownianSnakeExcursions and PositiveLabelledTrees leave the six tests of U Lemma 5.1 and the metric argument to this roadmap; BrownianSnake §§6.2–6.3 own the discrete radius and two-vertex law, §6.4 here the law of the chain distance).

Source independence: 22 passages compared with 3 sources, none shared; largest share U, 27 of 37 locators; contents compared with U: independent (U §6 sits in Layer 3 before U §§4–5, U §§3.3, 4 and 5 are one layer, U §3.1–3.2 are split between Layers 2 and 5, Layer 4 is G; the order 5.1–5.5, 6.1–6.2 is forced by the `*Needs:*` lines).

Research link: The headline is Le Gall (2013), Theorem 1.1 for quadrangulations, with the vertex measure added; §6.4 is the two-point identity (Corollary 7.3) that the same paper uses in its §8 for triangulations. Rests on the README's references and on U as read.

Scope: mainstream mathematics — probability; Le Gall, Ann. Probab. 41 (2013) 2880–2960 (printed on the text's first page), Invent. Math. 169 (2007) 621–670 and Acta Math. 205 (2010) 287–360 (U's reference list; the publisher's DOI on the arXiv record of the first); no cited work is the pull request author's; the lowest rung is roadmaps on main.

## Filed text

Filed text: none found.

## Not verifiable

- The build at the head itself: it stops at line 4 (R01); the statements were elaborated only on the probe copy described there.
- The extraction of U read here drops overlines; that Lemma 4.3, (17) and (27) index the two seams from the distinguished vertex was inferred from the proof (the reversed-path notation introduced after Lemma 4.2, and the comparison with the second map's seam), not read from the glyphs.
- G was read in arXiv v2, as the README now cites it; its numbering was not compared with the Acta Mathematica printing.
- The description's separate Lean proofs and finite tests are not in the pull request and were not checked.
- BrownianSnakeExcursions §§2.1–2.3, 3.1, 4.1–4.2 and PositiveLabelledTrees §§2.3–2.4, 3.1, 3.3 were read at their headings, openings and Lean signatures, not line by line.

Automatic checks set aside as false positives: the two code-font names reported as claimed and undeclared (the oscillation bound and the crossing-mass bound, in the supplier contracts) are declarations of BrownianSnakeExcursions' Lean file at its open head, cited as that supplier's and not claimed as this roadmap's.

## Source issues

- **Misprint** in U at §5, the choice of λ before the events `E_ℓ`, printed p. 43 of arXiv v2: the source says λ is chosen with `α₂+β₂ < (1+λ)^{1/4}(α₁+β₁)`, which already follows from `α₁+β₁ > α₂+β₂`; it should be `(1+λ)^{1/4}(α₂+β₂) < α₁+β₁`, the condition under which Lemma 4.3 is applied in the proof of Lemma 5.2; affects the proof.

## For the human reviewers

- none

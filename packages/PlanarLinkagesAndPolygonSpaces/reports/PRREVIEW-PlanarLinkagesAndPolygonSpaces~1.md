# Review of PlanarLinkagesAndPolygonSpaces (pull request #4790 at fc1d1cd)

**Verdict:** accepted

**Summary.** Accepted: no finding. All nine theorems and the definitions were recomputed on degenerate and boundary instances and each route was read as a proof; none fails, and `Suggested.lean` elaborates with `sorry` as its only warning. There is one small correction (the `core` key of `metadata.toml`) and three format notes, none blocking. Kempe's lecture could not be read through a classified host, which leaves a licence question and an untested comparison for the human reviewers.

## C01 — `metadata.toml` does not say that the roadmap is core

`TauCetiRoadmap/PlanarLinkagesAndPolygonSpaces/metadata.toml` holds the single line `topic = "math.MG"`. The roadmap builds geometry and topology (configuration spaces of polygons, inversion in a Euclidean plane), which the content repository's README lists among the core areas; the other `math.MG` roadmaps on main (CATZeroSpaces, AsymptoticDimension, FractalGeometry) carry `core = true` after the topic. Without the key, workers that choose a roadmap for themselves pass this one over. Add the line `core = true` after the topic.

## N01 — The citation of the supplier's section has no section sign

On the `*Needs:*` line of 1.3 (line 157) and in the Dependencies of Layer 1 (line 191) the supplier section is written `SwitchingGamesForestCountsAndBracedGrids 4.0`. The house form on those lines is the roadmap's name with a sign, `SwitchingGamesForestCountsAndBracedGrids §4.0`. The edge is read today (a single bare id after the name is kept), so nothing is lost; the sign makes it robust.

## N02 — The definition sections carry no `*Needs:*` line, and 2.1 does not list them

Sections 1.0, 2.0 and 3.0 have no `*Needs:*` line (1.0 and 3.0 need Mathlib only; 2.0 needs 1.0), and 2.1 lists only 1.1 although its statement is about `FullTurn` (2.0) and `closedPolygons` (1.0). A line on each would let the sections be scheduled from their stated needs.

## N03 — Two references are published papers cited by their arXiv identifiers only, and the scope paragraph could name the use of Layer 3

Farber–Schütz appeared in Geometriae Dedicata 125 (2007), 75–92, and Kapovich–Millson in Topology 41 (2002), 1051–1107; the References (lines 561 and 570) give only the arXiv versions that were read. Adding the journal data beside them would help a reader. Related: "Layer 3 stands alone" (line 487) undersells it. Kapovich–Millson (arXiv v1, §6.4 with Lemma 6.9, and §6.6) use the Peaucellier inversor and the straight-line linkage as building blocks of their Theorem A, and point out the degenerate realizations (coincident arms, folded rhombus) that the two nondegeneracy conditions of `IsPeaucellierCell` exclude. A clause saying so would name the research use of 3.1 and 3.2.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.0 `closedPolygons`, `IsGeneric` | `ι = ∅`; `(0)`; `(1)`; `(1,2)`; `(1,2,3)` | `∅`: `J = ∅` gives `0 = 0`, not generic; `(0)`: not generic; `(1)`: `0 ≠ 1`, generic; `(1,2)`: generic; `1+2 = 3` median | as the Conventions say | none |
| 1.1 `range_sum_mul_circle` | `ι = ∅`; `(c)`; `(0)`; `(1,1,3)`; `(1,2,3)`; `(−1)`; step (a) at `r = R = c = 1` and `w = 0, c = 0` | `{0}` both sides; circle `‖z‖ = c` both; `{0}`; `1 ≤ ‖z‖ ≤ 5`; inner radius `0`; circle vs `∅`; `Ann(0,2)`; `z = 0` needs `r ≤ 0`, holds | true; inner-radius recursion rederived | none |
| 1.2 `isRegularValue_closureMap_iff` | `ι = ∅`; `(0)`; `(1)`; `(1,1)`; `(1,2)`; `(1,1,1,1)` at `(1,1,−1,−1)` | `D: 0 → ℂ` not onto / not generic; second component `0` / not generic; no zero / generic; zeros `z₂ = −z₁` collinear / median `{1}`; no zero / generic; second component imaginary, misses `(0,1)` | both directions hold | none |
| 1.2 consequence | signature of `TauCeti.isManifold_regularLevel` read at the pin | needs `1 ≤ m`, `C^m` at level points, `IsRegularValue I 𝓘(ℝ, F) f c`, `finrank E − finrank F = n`; here `2n − (n+2)`; `n = 1`: level empty | as the contract says | none |
| 1.3 `finrank_infFlexes_cycleBar` | `n = 1`; `n = 2`; triangle; unit square; `p0 = p1` example; coefficient of `u_v` | hypothesis false; rank `1`, `4 − 1 = 3 = n+1`; `6 − 3 = 3`; `8 − 4 = 4`; annihilator `ω₀` free, `8 − 3 = 5`; `ω_v e_v − ω_{v−1} e_{v−1}` | true | N01 |
| 2.0 `FullTurn`, 2.1 `fullTurn_iff_grashof` | `ℓ = 0`; `(2,3,4,4)` pairs `1,3` and `2,3`; `(3,3,4,5)`; `(1,2,1,2)`; `(1,1,1,4)`; (★) both directions with ties | true / `0 ≤ 0`; `6 ≤ 7`, `1 ≤ 2` yes, `7 > 6` no; `16 > 15`; `6 = 6` yes; `10 > 7`; `2ℓ_j ≤ 2ℓ_r` gives `ℓ_j = s` | iff holds | N02 |
| 2.2 `card_connectedComponents_quadrilaterals` | `(1,1,1,4)`; `(1,1,1,3)`; `(2,3,4,4)`; `(3,3,4,5)`; `(1,1,1,1)`; `(2,1,3,3/2)`; strictness of (★) case by case | `0`; `1` (`8 > 6`); `2` (`12 < 13`); `1`; `1` (three tori joined); `1` (`8 > 15/2`); equality in either forces `∑ℓ = 2(s+l)` | agrees with Farber–Schütz Example 2 at `n = 4` (two iff `{2,3}` long) | none |
| 3.0 / 3.1 `IsPeaucellierCell.eq_inversion` | folded rhombus; coincident arms; `P = Q`; `R < 0` | `(1+√3)² ≠ 2`; `(6/5, 3/5) ≠ (2,−1)`; `‖P−O‖² = b² − a²`, fixed by inversion; only `(R/d)²` enters | true; both conditions needed; consistent with Kapovich–Millson Lemma 6.9 | none |
| 3.2 `peaucellierTrace_eq` | `X = O`; `a = 0`; `a < 0`; `a=1, b=2` with `X = (1,0)`, `(2,0)`, `(3/2,0)` | both sides empty (three times); `x = 3/2`, `|y| < 3√3/2`; `x = 3/4`, `√7/4 < |y| < √135/4`; `x = 1`, `0 < |y| < 2√2` | true; classification by `h` correct, `h ≤ b − a ⟺ 2 dist O X ≥ b + a` | none |
| 3.3 `IsAntiparallelogram.hart` | rectangle Check; `t = 0`; identities `P − O = t(D − B)`, `Q − O = (1−t)(C − A)` | `−3/4 = (1/4)(1 − 4)`, not collinear; `0 = 0`; polarization gives `2b² − 2a²`; `⟨B − D, w⟩ = 0` | true | none |
| 3.4 `hartTrace_eq` | `X = O`; `a = 0`; `a = b` Check; `‖C − A‖ = a + b` and `|a − b|`; `|σd₂ + d₁| < 2a` for `a > b`, `a < b`; `‖B − C‖²` | both empty; both empty; `Q = O` in trace, excluded on the right; `A + C = B + D` in both; endpoint values `2a`, `±2a`, strict inside; `a² − σd₁d₂ = b²` | true; construction of (⊇) recomputed | none |
| Pull request text | description against the head | 9 theorems, 10 definitions, 19 declarations; supplier declared; trace wording matches 3.2 and 3.4 | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | SwitchingGamesForestCountsAndBracedGrids 4.0 | yes, at its open head (`### 4.0 Definitions`) | yes: `infFlexes p bar` as a submodule of `ι → ℝ × ℝ`; its `Suggested.lean` definition is identical to the copy | supplier is an open pull request adding a new roadmap, declared in the description |

- Downstream use: the closed polygons with generic lengths form a compact `(n − 2)`-manifold, 5 clauses: level set → `closureMap` (1.2); regular value → 1.2; smoothness → route of 1.2 (polynomial map); atlas and manifold → `TauCeti.regularLevelChartedSpace`, `TauCeti.isManifold_regularLevel`; dimension → the `finrank` hypothesis with `2n − (n + 2)`.
- Downstream use: the Peaucellier–Lipkin pen traces exactly a subset of a line, 4 clauses: cell → 3.0; trace → `peaucellierTrace`; inversion → Mathlib `EuclideanGeometry.inversion`; plane → `Fact (finrank ℝ V = 2)`. In `Suggested.lean`.
- Downstream use: component count of the four-bar, 3 clauses: space → `closedPolygons`; count → `Nat.card (ConnectedComponents _)`; `s`, `l` → `Finset.inf'`, `Finset.sup'`. In `Suggested.lean`. The README names no consumer and says so in its scope section; the three statements were taken from its headline list.
- Source locators checked against the text: Farber–Schütz §1 (definition of `M_ℓ`, generic, short/long/median, manifold statement, Theorem 1, Example 2: FarberSchutz2006 lines 18–41, 79–106, 130–154); Kapovich–Millson Theorems A and E (lines 48–54, 107–111), §6.4, Lemma 6.9, §6.6; He–Guest Proposition 1 and §24 Proposition 8 (partly, see below). Kempe: 4 locators not checked.
- Library declarations opened at the pin: `TauCeti.IsRegularPoint`, `TauCeti.IsRegularValue` (`TauCeti/Geometry/Manifold/RegularValue.lean`), `TauCeti.regularLevelChartedSpace`, `TauCeti.isManifold_regularLevel` (`TauCeti/Geometry/Manifold/RegularValue/Level.lean`); `mfderiv_eq_fderiv`, `NormedSpace.fromTangentSpace`, `hasStrictFDerivAt_norm_sq`, `intermediate_value_Icc`, `IsPreconnected.image`, `IsPreconnected.union`, `isPreconnected_iUnion`, `ConnectedComponents`, `Real.continuous_sqrt`, `LinearMap.finrank_range_add_finrank_ker`, `Collinear`, `collinear_iff_of_mem`, `EuclideanGeometry.inversion`, `inversion_inversion`, `dist_inversion_center`, `inner_add_left`, `inner_sub_left`, each in the file the contract names and in the quoted form. No file of the pinned Mathlib or Tau Ceti mentions Peaucellier, Grashof, linkages or antiparallelograms.
- Outside formalisations credited in the scope section: all 10 declaration names found in the named files at the named commits (google-deepmind/formal-papers `91adefe64`, jpbald93/LEAN-verification `b8b9b4a4`, facebookresearch/atlas-lean `9b10bd32`); the statements there are in other carriers and under other names than `Suggested.lean`.
- Dependency check: `depcheck: 156 roadmaps, 808 edges, 0 problem(s)`; no UPWARD or CYCLE line. The section check is unavailable in this checkout. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` gives nine `declaration uses sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `constructor <;> simp`, `aesop`) on a copy: none of the nine closes. The 19 elaborated types were compared with the README; no binder lost.
- Automatic checks: all passed at this head; none set aside.
- Filed text: none found.

Overlap check: read DiscreteAndEuclideanGeometryDictionary, SwitchingGamesForestCountsAndBracedGrids, DelaunayTriangulations; `infFlexes` is shared with SwitchingGamesForestCountsAndBracedGrids, its owner (4.0), cited and copied with attribution (DiscreteAndEuclideanGeometryDictionary Layer 6 cites the same owner); nothing else shared.

Source independence: 9 passages compared with 3 sources (Farber–Schütz, Kapovich–Millson, He–Guest), none shared; largest share Kempe, 4 of 9 in-text locators, text and contents not read; contents compared with Farber–Schütz (§§1–6, 3 locators): independent.

Research link: 1.2 and 2.2 are the smoothness statement and the `n = 4` component count of Farber–Schütz 2007 (§1, Example 2); 3.1–3.2 are the Peaucellier inversor and straight-line linkage that Kapovich–Millson 2002 (§§6.4, 6.6) use toward Kempe's universality theorem. Rests on the README's scope section and both texts as read.

Scope: mainstream mathematics — Farber–Schütz, Geom. Dedicata 125 (2007) and Kapovich–Millson, Topology 41 (2002), venues verified from bibliographic records, texts read on arXiv; Kempe, Macmillan 1877, as the README gives it. He–Guest (2.1) is an unpublished arXiv preprint, counted with these; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Kempe, *How to Draw a Straight Line* (1877), Figs. 5–7 and 11–12, the lettering of Fig. 7 quoted in the examples of Layer 3 and the identity quoted in the References: the sources service gives the Project Gutenberg host no licence class, and no other copy was sought. The routes of 3.1–3.4 are complete in the README and were checked without it.
- He–Guest, §24, Proposition 8: the text is an image scan and the recognised text loses the middle of the statement (HeGuest2023 lines 1602–1603), so whether its inequality is strict could not be read. What is legible (shortest plus longest, a neighbouring link, the condition `max + min` against the half-perimeter at line 1611) agrees with the README's attribution; 2.1 is proved in the README and does not rest on it.
- The manifold consequence of 1.2 was not elaborated as a statement; the signature of the pinned theorem was read instead.
- The section check is unavailable in this checkout and was not run.

## Source issues

- **Misprint** in FarberSchutz2006 at §1, Example 2, p. 3: the source says the moduli space is empty exactly when no one-element subset is long; it should be nonempty exactly when no one-element subset is long; affects nothing.

## For the human reviewers

- **Licence.** Kempe's 1877 lecture was read by the author from Project Gutenberg (eBook #25155, per the pull request's description); the sources service has no licence class for that host.
- **Not tested.** Kempe has the largest share of the in-text locators (4 of 9: 3.1, 3.2, 3.3 and the Layer 3 examples); its text was not read, so wording and arrangement were not compared with it.

# Review of PlanarLinkagesAndPolygonSpaces (pull request #4790 at ccc4e6c)

**Verdict:** needs changes

**Summary.** Changes are needed for one false sentence: the description of the Peaucellier trace after the theorem of 3.2 gives one open segment at the boundary value `h = b − a`, where the trace is two. All nine stated theorems survived the adversarial pass (each recomputed on degenerate and boundary instances; none closes by one tactic), and `Suggested.lean` elaborates with `sorry` as its only warning. There is one small correction and two format notes. Kempe's lecture could not be read through a classified legal host, and the scope and the licence questions below are left to the human reviewers.

## R01 (P2) — At `h = b − a` the Peaucellier trace is two open segments, not one

In the paragraph after the theorem of 3.2 (`TauCetiRoadmap/PlanarLinkagesAndPolygonSpaces/README.md`, lines 340–344) the trace is said to be "one open segment if `b − a ≤ h < b + a`, two open segments … if `h < b − a` (that is, `2 dist O X > b + a`)". A reader who uses this classification gets the wrong number of pieces on the boundary case, and 3.4 inherits it through "As in 3.2".

The theorem itself says the trace is the part of the line with `b − a < dist O Q < b + a`, strictly. When `h = b − a` the foot of the perpendicular is at distance exactly `b − a` from `O`, so it is excluded and the rest of the line inside the outer circle falls into two open segments. Instance: `a = 1`, `b = 2`, `O = (0, 0)`, `X = (3/2, 0)`. Then `h = 3/(2·3/2) = 1 = b − a`, the line is `x = 1`, and the trace is `{(1, y) | 0 < |y| < 2√2}`. Directly: `Q = (1, 0)` would need `P = inversion O √3 Q = (3, 0)`, at distance `3 = a + b` from `O`, which forces `A = B = (2, 0)`, excluded by the cell.

The smallest change: "one open segment if `b − a < h < b + a`, two open segments symmetric about the foot of the perpendicular if `h ≤ b − a` (that is, `2 dist O X ≥ b + a`)".

## C01 — The supplier contract quotes `mfderiv_eq_fderiv` in a form the pinned Mathlib does not have

Under "From Mathlib" (line 504) the README gives the statement as `mfderiv 𝓘(𝕜, E) 𝓘(𝕜, E') f = fderiv 𝕜 f`. At the pin, `mfderiv_eq_fderiv` in `Mathlib/Geometry/Manifold/MFDeriv/NormedSpace.lean` states `mfderiv% f x = (NormedSpace.fromTangentSpace (f x)).symm ∘L fderiv 𝕜 f x ∘L NormedSpace.fromTangentSpace x`. An implementer of 1.2 who rewrites with the quoted form will not find it. Surjectivity is unaffected, since the two outer maps are equivalences; quoting the pinned form, or saying "equal up to the identifications `NormedSpace.fromTangentSpace`", would make the contract exact.

## N01 — The Check of 1.1 says "positivity" where the hypothesis is nonnegativity

Line 104: the theorem assumes `ℓ i ≥ 0` and holds with zero lengths; the Check shows that negative lengths break it. "Nonnegativity of the lengths is needed" would match.

## N02 — The README names no consumer

There is no sentence saying what later work would state with these results (no downstream consumers, no motivating research statement beyond the "Not treated" list). For the downstream-use check the headline list of the summary was used instead. A line naming the intended use, for instance the component count for `n ≥ 5` or the universality theorem listed as outside, would tell a reader which statements the layers exist for.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.0 `closedPolygons`, `IsGeneric` | `ι = ∅`; `ℓ = (0)`; `(1,1,1)`; `(1,2,3)` | `∅`: `J = ∅` gives `0 = 0`, not generic; `(0)`: median `∅`; `(1,1,1)`: signed sums odd; `(1,2,3)`: `1+2 = 3` | agrees with Conventions and Checks | none |
| 1.1 `range_sum_mul_circle` | `ι = ∅`; `(1,1,3)`; `(1,2,3)`; `(−1)`; step (a) with `r=0,R=1,c=3` | `{0}` both sides; annulus `1 ≤ ‖z‖ ≤ 5`; inner radius `0`; circle vs `∅`; `Ann(2,4)` both sides | true; recursion for inner radius recomputed | N01 |
| 1.2 `isRegularValue_closureMap_iff` | `ι = ∅`; `ℓ = (0)`; `(1)`; `(1,1)`; `(1,1,1,1)` at `(1,1,−1,−1)` | `∅`: `D: 0 → 0×ℂ` not onto, not generic; `(0)`: second component `0`; `(1)`: level empty, generic; `(1,1)`: median `{1}`; `D` misses `(0,1)`, hits `(0,i)` | iff holds both ways | none |
| 1.2 consequence (manifold of dimension `n − 2`) | written against `TauCeti.isManifold_regularLevel` | elaborates with `hn : finrank ℝ (ι → ℂ) − finrank ℝ ((ι → ℝ) × ℂ) = card ι − 2`; `2n − (n+2)`; `n = 1`: level empty | statable as described | none |
| 1.3 `finrank_infFlexes_cycleBar` | `n = 1`; `n = 2`; triangle; three collinear points `0,1,2`; unit square; `p0 = p1` example | hypothesis false; `4 − 1 = 3 = n+1`; `6 − 3 = 3`; `6 − 2 = 4 = n+1`; `8 − 4 = 4`; `8 − 3 = 5 ≠ 4` | true; annihilator argument rechecked | none |
| 2.0 `FullTurn` / 2.1 `fullTurn_iff_grashof` | `ℓ = 0`; `(0,0,0,1)`; `(0,1,1,0)` pairs `(0,3)`, `(1,2)`; `(2,3,4,4)`; `(3,3,4,5)`; `(1,2,1,2)`; `(1,1,1,4)` | true/true; false/false (`2 ≤ 1` fails); true/true and false/false (`min = 1 ≠ 0`); `12 ≤ 13`, pair `(2,4)` yes, `(3,4)` no; `16 > 15`; `6 = 6`; `10 > 7` | iff holds; (★) derivation rechecked both ways | none |
| 2.2 `card_connectedComponents_quadrilaterals` | `(1,1,1,4)`; `(1,1,1,3)`; `(2,3,4,4)`; `(3,3,4,5)`; `(1,1,1,1)`; `(1,2,1,2)`; `(1,1,2,2)` | `0` (empty); `1` (`8 < 6` false); `2` (`12 < 13`); `1`; `1` (three tori joined through pairing 12|34); `1`; `1` (`6 = 6`) | agrees with Farber–Schütz Example 2 for `n = 4`: two iff `{2,3}` long | none |
| 3.0 / 3.1 `IsPeaucellierCell.eq_inversion` | folded rhombus and coincident-arm Checks; `P = Q`; `R < 0` | `(1+√3)² ≠ 2`; `inversion = (6/5, 3/5) ≠ (2,−1)`; `P = Q` fixed by inversion; only `R²` enters | true; both nondegeneracy fields needed | none |
| 3.2 `peaucellierTrace_eq` | `X = O`; `a = 0`; `a=1,b=2`, `X=(1,0)`, `(2,0)`, `(3/2,0)` | both sides empty; both empty; `x = 3/2`, `|y| < 3√3/2`; `x = 3/4`, `√7/4 < |y| < √135/4`; `x = 1`, `0 < |y| < 2√2` (two segments) | theorem true; prose classification false at `h = b − a` | R01 |
| 3.3 `IsAntiparallelogram.hart` | `t = 0`; parallelogram Check; `a = b` crossed example | `0 = 0`, `{A, A, C}` collinear; `−3/4 = (1/4)(1 − 4)`, not collinear; `P − O = t(D − B)`, `Q − O = (1−t)(C − A)` | true | none |
| 3.4 `hartTrace_eq` | `X = O`; `a = 0`; `a = b` Check; bound `|σd₂ + d₁| < 2a` for `a > b` and `a < b` | both empty; both empty; `Q = O` in trace, excluded by RHS; endpoint values `±2a`, strict inside | true; construction of (⊇) recomputed | none |
| Summary and pull-request text | headline list against layers; description against head | same hypotheses in each; 9 theorems, 10 definitions, 19 declarations; supplier declared | consistent | none |

- Downstream use: closed polygons form a compact `(n − 2)`-manifold for generic `ℓ`, 5 clauses: level set → `closureMap` (1.2); regular value → 1.2; smoothness → route of 1.2 (polynomial map); charts and manifold → `TauCeti.regularLevelChartedSpace`, `TauCeti.isManifold_regularLevel`; dimension → `finrank` hypothesis `2n − (n + 2)`. Written out as a separate probe statement, which elaborates.
- Downstream use: the Peaucellier–Lipkin pen traces exactly a set on a line, 4 clauses: cell → 3.0; trace set → `peaucellierTrace`; inversion → `EuclideanGeometry.inversion`; plane → `Fact (finrank ℝ V = 2)`. In `Suggested.lean`.
- Downstream use: component count of the four-bar, 3 clauses: space → `closedPolygons`; count → `Nat.card (ConnectedComponents _)`; `s`, `l` → `Finset.inf'`, `Finset.sup'`. In `Suggested.lean`.
- Source locators checked against the text: 6 (Farber–Schütz §1 definitions, manifold statement, Theorem 1, Example 2; He–Guest Proposition 1, §24 Proposition 8; Kapovich–Millson Theorems A and E), all as cited. Kempe: 4 locators not checked.
- Library declarations opened at the pin: `TauCeti.IsRegularValue` (`TauCeti/Geometry/Manifold/RegularValue.lean`), `TauCeti.regularLevelChartedSpace`, `TauCeti.isManifold_regularLevel` (`TauCeti/Geometry/Manifold/RegularValue/Level.lean`); 17 Mathlib names of the contracts found in the files named, `mfderiv_eq_fderiv` in a different form (C01).
- Cross-roadmap citations resolved: 1 (SwitchingGamesForestCountsAndBracedGrids 4.0 at its open head; `infFlexes` there is identical to the copy).
- Dependency check output: `depcheck: 46 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` gives nine `declaration uses sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `constructor <;> simp`) on a copy: none of the nine closes. All 19 elaborated types compared with the README; no binder lost (`Fact (finrank ℝ V = 2)`, `NeZero n`, `DecidableEq ι` present).
- Automatic checks: all passed on this head; none set aside.
- Overlap check: read SwitchingGamesForestCountsAndBracedGrids, CATZeroSpaces; `infFlexes` is shared with SwitchingGamesForestCountsAndBracedGrids, which owns it (4.0) and from which it is copied with attribution; nothing else shared. Searches by object (Peaucellier, Grashof, polygon space, four-bar, inversor, linkage) over main and the open heads found no other owner.

Source independence: 8 passages compared with 3 sources (Farber–Schütz, He–Guest, Kapovich–Millson), none shared; largest share Kempe, 4 of 10 locators, text and contents not read; contents compared with Farber–Schütz (§§1–6): independent.

Research link: 1.2 and 2.2 are the smoothness statement and the `n = 4` case of the component count in Farber–Schütz 2006 (§1, Example 2); Kapovich–Millson 1998 (Theorem E) is named as outside. Rests on the README's scope section and both texts as read.

## Not verifiable

- Kempe, *How to Draw a Straight Line* (1877), Figs. 5–7 and 11–12, the lettering of Fig. 7 quoted in the examples of Layer 3 and the identity quoted in the References: the sources service does not classify the Project Gutenberg host, and no other copy was sought. The routes of 3.1–3.4 are complete in the README and were checked without it.
- The outside Lean libraries named under "Prior formalization" (PaperLib, jpbald93/LEAN-verification, atlas-lean) were not opened; the declarations and commits listed there are unchecked.

## Source issues

- **Misprint** in Farber–Schütz (arXiv:math/0609140v1) at §1, Example 2, p. 3: the source says the moduli space is empty exactly when no one-element subset is long; it should be nonempty exactly when no one-element subset is long; affects nothing.

## For the human reviewers

- **Scope.** Layer 3 rests on one source, Kempe's 1877 public lecture; 2.1 cites an arXiv note (He–Guest, no journal given). Statements 1.1, 1.3, the converse of 2.1, 3.2 and 3.4 carry no source locator ("proved here"). No consumer is named.
- **Licence.** Kempe's text was read by the author from Project Gutenberg (eBook #25155); the sources service has no licence class for that host.
- **Not tested.** Kempe has the largest share of locators (4 of 10); its text was not read, so wording and arrangement were not compared with it.
- **Licence.** The README lists three outside Lean libraries proving parts of 1.1, 1.3 and 3.1–3.2 (Apache-2.0, CC-BY-4.0, one with no licence stated); `Suggested.lean` was not compared with them.

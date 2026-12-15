<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34652#issuecomment-7722046206 -->
Red team round 2 pass b (claude) of dbc961b

Verdict: accepted

**Source independence:** 11 passages compared with 6 sources (DK18, Bow99, Bow12, BV25, SpW13, Sta24), none shared beyond what the mathematics forces (longest common run eight words, in the list of hypotheses of Bow12, Definition 2); largest share DK18, 68 of 127 source citations; contents compared with DK18: independent (Layer 1 draws on Chs. 2, 7, 8, 9, Layer 2 on Ch. 5, Layers 3 and 4 on Ch. 11 with Chs. 3 and 4, Layers 5–7 on other sources; Layer 1 precedes Layer 2 against the book's order).

**Research link:** The notions are those in which Blayac–Viaggi 2025 (Definition 6.7), Stadler 2024 (§1), Špakula–Willett 2013 (Definitions 1.2, 1.3, 2.1) and, by the README's consumers' table, Linton 2025, Lafont–Ruffoni 2024, Tsouvalas 2026 and Magee–Thomas 2026 state their theorems; the first three rest on texts I opened, the rest on the README.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; no finding, no small correction, no format note. Every one of the eight remarks of
round 1 is repaired at this head and no repair introduced an error. The full pass was run again on
`packages/CoarseGeometryOfGroupsDictionary/README.md` (all 1279 lines) and
`packages/CoarseGeometryOfGroupsDictionary/Suggested.lean` (all 230 lines); the ten theorems were
proved by hand again at the stated generality, and the Checks, library names, sibling citations and
source locators were recomputed or reopened. I ran no Lean.

## Round 1, remark by remark

| round-1 remark | repaired passage at this head | status |
|---|---|---|
| pass a, F01 (P2): docstring of `HasConvergenceProperty.isClosed_limitSet` identified the limit set with a closure without the three-point condition | `Suggested.lean`, lines 201–204: "When `Y` has at least three points, it is the closure of the set of points `b` …; with at most two points `Y` is discrete and the limit set is empty." | repaired. On `ℤ` acting trivially on two discrete points the docstring now reads `∅ = ∅`; the type of the theorem is unchanged |
| pass a, C01: "metric properness is what the papers use" | README 2.2, lines 340–345: DK18's Definition 5.68 and Sta24, §1 say "properly discontinuous"; Sta24's spaces are proper; the roadmap takes metric properness | repaired. Sta24 line 64 defines geometric as properly discontinuous and cocompact; Sta24 line 392 (§2.3) makes CAT(κ) spaces complete, and for κ = 0 geodesic; complete, locally compact and geodesic gives proper |
| pass b, C01: extremum of the wrong quantity in the half-plane Check | README 3.1, lines 451–452: "the smaller of `arsinh(2/y)` … and `arsinh(y/2)` … is largest at `y = 2`" | repaired; `min(arsinh(2/y), arsinh(y/2))` is `arsinh ½, arsinh 1, arsinh ½` at `y = 1, 2, 4` |
| pass b, C02: docstring of `IsGeometricAction` overstated Example 5.42 | `Suggested.lean`, lines 96–99: "the two differ on spaces that are not proper, by its Example 5.42" | repaired |
| pass b, C03: unused `ContinuousConstSMul` in `HasConvergenceProperty.isConvergenceAction` | `Suggested.lean`, lines 197–199, the instance is gone; README 5.1, lines 723–724: "This holds for every action of `G` on `Y`, by homeomorphisms or not" | repaired; the wider statement is true (row of the table below) |
| pass b, C04: the case split of "one base point suffices" | README 3.1, lines 428–431: split on the largest of the four products, with the case `(x|z)_p` written out | repaired; all four cases recomputed |
| passes a and b, N01: generated instance name | README 1.5, lines 258–259, and the Mathlib contracts, lines 1188–1190: "the unnamed instance `[Finite V] : IsEmpty G.end`" | repaired; the instance is anonymous in `Mathlib/Combinatorics/SimpleGraph/Ends/Properties.lean`, with `V : Type` |
| pass b, N02: two meanings of "uniform" | README 4.3, lines 676–678 | repaired; DK18 line 18916 (triples modulo `G` compact) and BV25 line 2272 (all points conical) |

New errors from the repairs: none. The module docstring of `Suggested.lean` (lines 37–39) and the
Summary of the README (lines 27–28) were reread against the changed signature and agree with it.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4, Layer 1 Dependencies, Scope | GraphSymmetryAndCayleyGraphs 3.1 | yes, on main | yes | connectivity of `mulCayley S` iff `Subgroup.closure S = ⊤`, for every `S`; realised by `TauCeti.connected_mulCayley_iff` at the pin |
| 3.1 Check, Layer 3 Dependencies, contracts | ContinuumRandomTrees 1.3 | yes, on main | yes | `FourPointCondition` is the README's four-point form at `δ = 0`, same pairing; Gromov product with base point first; real trees satisfy it |
| 7.1 Check, contracts | OperatorAlgebraDynamics D2.BoundedSequenceTranslation | yes, on main | yes (comparison only) | shift and matrix coefficients on `ℓ²(ℤ, ℂ)` |
| 6.2 Check, Scope | FreeGroupsAndLimitGroups 4.7 | yes, on main | yes (comparison only) | Bass–Serre tree of a graph of groups |
| 5.1 Check, Scope | FuchsianOrbifoldsPartII 0.1 | yes, on main | yes (comparison only) | limit set by accumulation of an orbit of the half-plane |
| Scope (compared) | BallQuotientsAndComplexHyperbolicLattices 5.1, 5.2, 6.1 | yes, on main | yes (comparison only) | headings: cocompact lattices; proper discontinuity; cusp structure |
| Scope (compared) | ArithmeticFuchsianGroups 2.2 | yes, on main | yes (comparison only) | section exists; inline use |
| Scope (compared) | TropicalAndBerkovichArithmetic 7.3 | yes, on main | yes (comparison only) | Schottky groups |
| Scope (compared) | GeometricTopology 7.2; TeichmullerGeometry 5.2 | yes, on main | yes (comparison only) | Mostow rigidity; Dehn–Nielsen–Baer |
| Scope (not treated) | CATZeroSpaces | yes, on main | n/a | not consumed |
| Scope (boundary) | InjectiveMetricSpacesAndTightSpans, Conventions and 4.5 | yes, open new roadmap | yes | its text gives its constant as twice the Gromov-product constant, as the README says; neither supplies the other |

Dependency check, output in full: `depcheck: 27 roadmaps, 113 edges, 0 problem(s)`. No UPWARD or
CYCLE line. `additions.json` is `{"additions": []}`; the README has no gap and no "must provide".
The pull request changes only the package folder and its reports.

Ownership by object, searched again over main and the open heads (quasi-isometries, Gromov
hyperbolic spaces and hyperbolic groups, convergence groups and actions, relative hyperbolicity,
finite propagation, numbers of ends, quasiconvex subgroups, geometric actions) and over the
`Suggested.lean` files for the fourteen predicate names of this file: the only hits are the inline
uses the README lists under "Compared, not consumed", partial-differential-equation "finite
propagation speed", convex-analysis "quasiconvex" functions, ends in planar maps, and
`IsFourPointHyperbolic` of InjectiveMetricSpacesAndTightSpans, which the Scope section treats.
LengthSpacesAndPointedLimitsDictionary, read at its head, states none of these objects. No
declaration of `Suggested.lean` has the fully qualified name of a declaration in another roadmap.

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `dist_mulCayley_eq_wordLength` | `g = h`; a generator equal to `1`; free group, `g = a`, `h = ab`; direction of a walk step | `0 = 0`; no edge, no geodesic letter; `1 = |a⁻¹·ab|` and `|ab·a⁻¹| = 3`; `mulCayley` is `fromRel (∃ s ∈ S, u * s = v)`, so a walk of length `n` from `g` spells a word for `g⁻¹h` | true | none |
| `wordLength_le_iSup_mul_wordLength` | `ι` empty; `P = {1}`, `Q = {2, 3}` on `ℤ`; `P` all of `ℤ` | `G` trivial, `0 ≤ 0·0`; `M = 2`, `|7|_Q = 3 ≤ 14`; unbounded supremum, junk `0`, false without `Finite ι` | true with `[Finite ι]` | none |
| two forms of a quasi-isometry (1.2, Conventions) | both directions; `ℤ ⊂ ℝ` | `d(x, x′) ≤ L·d(fx, fx′) + 3C`; `d(f̄y, f̄y′) ≤ L·d + L(2D + C)`, `d(f̄fx, x) ≤ L(D + C)`; `(1, 1·(2·½ + 0)) = (1, 1)` | true | none |
| Checks of 1.3 and 1.4 | `t + sin t` at `π ± h`; floor extension; `ℤ` with `{2, 3}`; `BS(1, 2)` | `2h − 2 sin h`; lower bound `L⁻¹|s − t| − C − L⁻¹`; `|1| = 2`, `|7| = 3`; `t^k a t^(−k) = a^(2^k)` | true | none |
| ends (1.5) | free group, ball of radius `n`; realisation argument | sphere of radius `n + 1` has `4·3ⁿ` points; edges between two neighbours of the removed set are the isolated open edges | true | none |
| cocompact and cobounded (2.1) | empty `X`; locally compact non-Hausdorff `X`; dense countable subgroup of `ℓ²(ℕ)` | `K = ∅`; interiors of compact neighbourhoods suffice; open saturated sets are `∅` or all, `D + K` meagre | true | none |
| `isGeometricAction_iff` | empty `X`; infinite `G` on a point; two points at distance `0`; an action not by isometries | excluded by `Nonempty`; both sides false; both true; the first two equivalences need no isometry | true | none |
| third equivalence of 2.2 | isometric action, `k_n → k`, `g_n k_n → k′` | `d(g_m⁻¹g_n k, k) = d(g_n k, g_m k) → 0` | true | none |
| four-point form and base point (3.1) | expansion at `w`; four cases of the largest product | sums of distances to `w` cancel; each case gives the other pairing minus `2δ` | true | none |
| `isGromovHyperbolicWith_three_mul` | route recomputed; one point with `δ = −1` | `d(p, [x, y]) ≤ (x|y)_p + 2δ`, then `(x|y)_p ≤ (x|z)_p + 3δ` or the same with `(y|z)_p`; Rips `(−1)` holds, Gromov `(−3)` reads `3 ≤ 0` | true with `0 ≤ δ` | none |
| `isRipsHyperbolicWith_four_mul` | cases `b ≤ D` (both branches of the minimum) and `b > D` | `d(q, z) ≤ 4δ`; `d(q, z) ≤ 4δ + D − a − b ≤ 4δ`; `d(q, x) < 2δ` | true | none |
| ideal triangle (3.1) and curvature | `1 + 2i` against `−1 + ti` | `cosh d = t/4 + 2/t ≥ √2`; `sinh` of the distances `2/y` and `y/2`; `tanh`-parametrised radial lines are unit speed, so `d(0, r) = artanh r` | true | none |
| extended product and topology (3.2) | Gromov's inequality on the bordification with the infimum of lower limits; `ℝ` with base `0`; asymptotic rays | `liminf min = min liminf`, so the constant stays `δ`; `(+∞|x)₀ = max(x, 0)`; `|s − t| ≤ D + d(ρ₁0, ρ₂0)` | true | none |
| `IsQuasiconvex.exists_prod_eq` | `h = 1`; `K < 0`; `2ℤ ≤ ℤ`; diagonal of `ℤ²` | empty list; hypothesis unsatisfiable (empty word); `T = {0, ±2}`; coordinate sum `2n` over `n` letters | true | none |
| `HasConvergenceProperty.isConvergenceAction`, no continuity | net route; finite `G`; at most two points; empty `Y` with infinite `G` | two coordinates of the limit avoid `a`, their images tend to `b`; trivial; no triples; hypothesis false | true | none |
| `HasConvergenceProperty.isClosed_limitSet` | both inclusions for three or more points; two discrete points; translations of `OnePoint ℝ` | invariance of `A` uses compactness of `g⁻¹L`, hence continuity; `Λ = ∅`; `A = Λ = {∞}` | true | none |
| disc-twist Check (5.1) | rational and irrational radius; unit circle | finite orbits; dense orbits; the circle of radius `1` is fixed pointwise, so triples there have infinite stabiliser | true | none |
| `IsParabolicPoint.not_isLoxodromic` | loxodromic `g` fixing `p` | powers are distinct, lie in the stabiliser and fix the second point `q` of `Y ∖ {p}` | true | none |
| conical and parabolic Checks (5.2–5.4) | dilations and translations of `OnePoint ℝ`; malnormal `⟨a⟩`; free group on its boundary; finite `Y` | `a = 0`, `b = ∞`; no sequence; at most `|K|·|L|` elements; `w_n⁻¹ ≠ w_(n+1)`; no geometrically finite action | true | none |
| graph and dynamical forms (6.2) | Cayley graph; one vertex; coned-off `ℤ²` over `ℤ × 0`; peripheral set `{G}` | edge stabilisers of order at most `2`; `𝒫 = {G}`; six distinct vertices for each `n ≠ 0`, distance within `2` of the difference of second coordinates; second point neither conical nor parabolic | true | none |
| propagation (7.1) | shift; rank-one projection; set form on singletons; `A = ∅` | `prop Sᵏ = |k|`; no zero coefficient; closed ball; zero vector | true | none |

## Headline theorems and padding

Headlines (README Summary): Cayley distance equals word length; change of finite generators; one
base point suffices; slim triangles give `3δ`; Gromov's inequality gives `4δ`-slim triangles;
geometric actions on proper spaces; the convergence property gives a convergence action; closed
limit sets; no loxodromic in a parabolic stabiliser; finite generation of quasiconvex subgroups.
All ten are stated in `Suggested.lean`, none through a stand-in, and the module docstring says that
none is left out. One-tactic probe, by reading the definitions and the pinned library: no theorem
follows from one tactic or one library lemma, restates a definition, mirrors a Check or computes a
value. The fourteen definitions have real bodies and each is used by a stated theorem. The file
has no `variable` line; the elaborated types supplied with the brief were compared with the README
statements and agree (ten theorems, in particular the changed
`HasConvergenceProperty.isConvergenceAction`).

## Verified sound

- Declarations read: 24 of 24. README sections read: all 20 of Layers 1–7, with Conventions,
  consumers, scope and contracts.
- Library names opened at the pins: 46, among them every definition a statement depends on
  (`SimpleGraph.mulCayley`, `Group.Generators`, `wordProd`, `wordLength`, `IsGeodesic`,
  `normedGroup`, `ProperlyDiscontinuousSMul`, `SubMulAction.ofStabilizer` with carrier `{a}ᶜ`,
  `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSpace`, `TauCeti.Group.conedOffCayleyGraph`,
  `TauCeti.PoincareDisc.isometry_radialGeodesic`, `Subgroup.limitSet`). Mathlib's word-metric file
  lists the comparison with the Cayley graph as a TODO, so 1.4 restates nothing.
- Locators verified against the text: DK18 50, Bow99 6, Bow12 8, BV25 2, SpW13 3, Sta24 2.
- Checks tested: all read; those with numerical or structural content recomputed (table above);
  none false, none vacuous.
- Sibling citations checked: 15 sections in 12 roadmaps (table above).
- Policy: no `set_option`, no `lemma`, no pull-request number, no machine path, no gap, no
  computational algorithm; every target has a locator or is marked as proved here.

## Not verifiable

- Elaboration: no Lean was run in this pass; types were read from the file and from the elaborated
  signatures supplied with the brief.
- The texts of the eleven consumer papers other than Sta24 and BV25 were not reopened; their rows in
  the consumers' table were checked in round 1.
- DK18, Bow99 and Bow12 are the authors' files; their numbering was not compared with the printed
  editions (the References say whose numbering is used).
- Ownership against open pull requests was checked through the search over the open heads and by
  reading LengthSpacesAndPointedLimitsDictionary, not by reading each open roadmap.

## Source issues

- **Misprint** in DK18 at Example 8.6(1), printed page 254: the source says the floor map is coarse Lipschitz with constants (0, 1); it should be (1, 1); affects nothing.
- **Misprint** in DK18 at Definition 11.2, printed page 363: the source says a geodesic hyperbolic space is called δ-hyperbolic; it should be a geodesic metric space; affects nothing.
- **Misprint** in DK18 at the paragraph after Theorem 11.49, printed page 380: the source refers to the quasi-isometry invariance of hyperbolicity as a theorem numbered 11.43; it should be Corollary 11.43; affects nothing.
- **Misprint** in BV25 at Definition 6.7, the conical clause: the source names the point p but states the two limits for x and for every y other than x; it should use p throughout; affects nothing.

Source independence: 11 passages compared with 6 sources (DK18, Bow99, Bow12, BV25, SpW13, Sta24), none shared beyond what the mathematics forces (longest common run eight words, in the list of hypotheses of Bow12, Definition 2); largest share DK18, 68 of 127 source citations; contents compared with DK18: independent (Layer 1 draws on Chs. 2, 7, 8, 9, Layer 2 on Ch. 5, Layers 3 and 4 on Ch. 11 with Chs. 3 and 4, Layers 5–7 on other sources; Layer 1 precedes Layer 2 against the book's order).

Research link: The notions are those in which Blayac–Viaggi 2025 (Definition 6.7), Stadler 2024 (§1), Špakula–Willett 2013 (Definitions 1.2, 1.3, 2.1) and, by the README's consumers' table, Linton 2025, Lafont–Ruffoni 2024, Tsouvalas 2026 and Magee–Thomas 2026 state their theorems; the first three rest on texts I opened, the rest on the README.

## For the human reviewers

- **Scope.** The roadmap is a dictionary: its ten headline statements are textbook lemmas and exercises (DK18, Exercises 7.83 and 11.23, Lemmas 11.27 and 11.28; Bow99, Lemma 1.2), not research theorems. Its sources are published.
- **Licence.** `IsGromovHyperbolicWith` shares its name with `Metric.IsGromovHyperbolicWith` of google-deepmind/formal-papers, as InjectiveMetricSpacesAndTightSpans reports; I did not open that repository, so binders and statement were not compared.
- **Licence.** DK18, Bow99 and Bow12 were read in their authors' files; numbering was not compared with the printed editions (`packages/CoarseGeometryOfGroupsDictionary/sources.toml`, version notes).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "dbc961b736cfb277bb03ca490f4244317c3c6f0a", "job": "RT-CoarseGeometryOfGroupsDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->

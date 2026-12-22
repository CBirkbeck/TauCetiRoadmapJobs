# Review of HyperbolicGroups (pull request #6802 at b1012cc)
**Verdict:** accepted

**Summary.** Accepted: no finding. The previous review's one finding is repaired: the four-point condition, the slim-triangle comparisons and the definition of a hyperbolic group are now cited from CoarseGeometryOfGroupsDictionary §§3.1, 3.3 and 4.1, and §2.2 proves the agreement of the two slim-triangle predicates with the correct case split at `δ < 0`. Every statement was recomputed on instances and every supplier citation resolved; the file elaborates with `sorry` as the only warning. There are five small corrections and no format note, none blocking. Four questions are left for the human reviewers: two overlaps with open roadmaps, the reuse of names from Mathlib pull requests, and the unsourced constant of §2.3.

## C01 — Scope and ownership does not say how the realization of §2.1 relates to the one-dimensional cube complexes of PolyhedralAndCubicalComplexesDictionary

A reader who comes from CoarseGeometryOfGroupsDictionary on main is told that the metric realisation of a graph with unit edges belongs to PolyhedralAndCubicalComplexesDictionary (its opening overview, and its Scope and ownership: "HyperbolicGroups §2.1 builds the metric realisation of a connected simple graph, which this roadmap leaves to PolyhedralAndCubicalComplexesDictionary"). This README lists the realization under "Owned here" (line 608) and never names that roadmap, so the same space appears to have two owners.

PolyhedralAndCubicalComplexesDictionary is an open pull request. At its head, §4.1 makes a Serre graph a cube complex of dimension at most 1, §2.2 gives it the string extended pseudometric and proves it a length space, and §7.3 proves that vertices are at combinatorial distance. It does not prove what §2.1 here needs beyond that: a metric on the realization of a simple graph, `1/2`-density of the vertices, geodesicity in Tau Ceti's sense (cited there, not proved), properness exactly for locally finite graphs, functoriality in automorphisms. One sentence in Scope and ownership would settle the reading: that the realization here is of a connected simple graph by an explicit formula, that it is isometric to the one-dimensional cube complex of that roadmap's §§4.1 and 7.3, and which of the two is meant to carry the theorems. Which roadmap ends up owning the carrier is put to the human reviewers below.

## C02 — OptimalTransport does not plan geodesic spaces; the completed HopfRinow roadmap does

In Neighbours, line 38: "**OptimalTransport** plans the geodesic segments and geodesic spaces that Tau Ceti has". OptimalTransport on main says, at the head of its Layer 8, that it consumes length spaces and constant-speed geodesic spaces "from the shared API owned by the Hopf–Rinow roadmap, Layer 4", and `Completed/HopfRinow/README.md` (the item "Metric geodesic-space API", line 513) is where a geodesic space is defined by segments with `dist (γ s) (γ t) = |s - t| * dist x y`. Name HopfRinow, Layer 4, in that bullet instead.

## C03 — "Not in scope" and "Downstream consumers" treat the Gromov boundary and relatively hyperbolic groups as unowned, while the dictionary on main owns them

Line 603 says "A roadmap on the Gromov boundary would build on Layers 1–3", and "Not in scope" (lines 635–640) lists "The Gromov boundary and the action of a hyperbolic group on it" and "relatively hyperbolic groups" among subjects no roadmap is named for. CoarseGeometryOfGroupsDictionary on main defines the sequential Gromov boundary and the bordification (§3.2), the boundary of a hyperbolic group (§4.3), quasiconvex subgroups (§4.2) and relatively hyperbolic groups (§6.2), and its Scope and ownership lists them as its own. Move these items to the bullet "Left to CoarseGeometryOfGroupsDictionary" with their sections, and drop or reword the sentence about a future roadmap.

## C04 — The needs of §4.2 omit QuasiIsometries §2.2, through which a geodesic space meets the hypothesis of the Milnor–Schwarz lemma

§4.2 states the theorem on geometric actions for a nonempty geodesic space and cites QuasiIsometries §4.3 for it (line 388). That section is stated for an `(r, L, C)`-coarsely geodesic space; that a `TauCeti.IsGeodesicSpace` is `(r, r⁻¹, 1)`-coarsely geodesic is QuasiIsometries §2.2, which the needs line, the Layer 4 Dependencies and the supplier contracts do not list. Add `QuasiIsometries §2.2` to the three (written with the others as `QuasiIsometries §§2.2, 4.3, 5.2`).

## C05 — The branch predates CoarseGeometryOfGroupsDictionary, so the check of the needs cannot resolve the 28 citations of it

The description says this itself: the citations of the dictionary "resolve once the branch contains `main`". Until then the section-by-section check of the needs reports every citation of the dictionary as naming no roadmap, at this head 28 times, and a reviewer has to confirm each by hand. A trial merge of `main` into the branch has no conflict; merging it removes the noise and lets the check speak for the README.

## Previous findings

- R01 of the previous review (two owners for the four-point condition, the `3δ` comparisons and the definition of a hyperbolic group) — repaired. §1.1, line 91: "The four-point condition is CoarseGeometryOfGroupsDictionary §3.1"; §2.2, lines 214–215: "the results of CoarseGeometryOfGroupsDictionary §3.3 hold for `HasSlimTrianglesWith`"; §4.1, line 335: "Hyperbolic groups are those of CoarseGeometryOfGroupsDictionary §4.1". "Owned here" (lines 607–615) no longer lists them and "Left to CoarseGeometryOfGroupsDictionary" (lines 620–626) does. The two slim-triangle predicates are related as asked: equivalent for `δ ≥ 0` by compactness of the sides, and at `δ < 0` the attained form holds only on the empty space while the thickening form is the one at `0` (lines 204–210, with the one-point Check at line 232).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 quasi-dense subspace, constant `δ + 6C` | Four points each moved by `≤ C`; `ℚ² ⊂ ℝ²`; `C < 0` | Each Gromov product moves by `≤ 3C`, two sides: `6C` (distance form gives `4C`); dense: `δ + 6ε`; `C < 0` forces `Y` empty | True, not optimal | none |
| §1.1 Check, graph of `abs` | `(−t,t), (−2t,2t), (t,t), (2t,2t)` | Pair sums `2√2 t`, `6t`, `2√10 t ≈ 6.32t`; gap `0.32t` unbounded | Not hyperbolic | none |
| §1.2 Euclidean plane Check; cycles | `w=0, x=(t,0), y=(t,t), z=(0,t)`; `C_{4n}` | Products `t/√2, t/√2, (1−1/√2)t`, so `δ ≥ 0.414t`; cycle sums `4n, 2n, 2n` | As stated | none |
| §1.2 free groups | Tau Ceti declarations opened | Common-prefix identity and `min ≤` inequality at base `1` exist; left invariance left to prove | Correct division of work | none |
| §2.1 realization | `K₃`; star with countably many edges; vertex as a point of an edge | Midpoints `1/2+0+1/2 = 1`; midpoint to opposite vertex `1/2+1 = 3/2` two ways; leaves pairwise at `2`; `a = u` gives `0 + dist` | Formula consistent | C01 |
| §2.2 two predicates | One point at `δ = −1, 0`; `ℚ²`; relabelling `(x,z,y)` | Attained form needs `0 ≤ −1`; thickening at `−1` is the closure; no nonconstant segment in `ℚ²`; reversed segment has the same side | Agree exactly for `δ ≥ 0` | none |
| §2.3 `log 24` | `p = i, q = ti`; `q = t + i`; general | `cosh d = (Δ² + p² + q²)/(2pq) ∈ [M², 3M²]/(2pq)`; `D − log 2 ≤ d ≤ D + log 3`; `2δ = 2log 4 + 2log 3 + 2log 2` | `δ = log 24` valid | none |
| §3.1 Morse lemma | `c=1, b=0`; `t > t'`; `c = 0` | Geodesic case `R = δ` via triangle `(x,y,y)`; empty interval gives Hausdorff distance `0`; `c = 0` forces `t = t'` | True; DK18 Theorem 11.40 agrees | none |
| §3.2 embeddings; Cayley graph | `ℝ ⊂ ℝ²`; `C = 1/2` | Passes from target to source only; realization `(δ + 3)`-hyperbolic | True; DK18 Corollary 11.43 | none |
| §4.1 definition, independence | `ℤ` with `(2,3)`, points `0,1,2,3`; trivial group | Distances `2,2,2,1,1,1`; sums `4,3,2`; `δ ≥ 1/2`; `n = 0` | As stated | none |
| §4.2 invariance, geometric actions | `c = 0` in the Lean hypothesis; `D_∞` on `ℝ` | `c = 0` makes `G` trivial and `H` finite; action geometric | True | C04 |
| §4.3 examples | `n = 0, 1, 2`; `(1,1),(g,1),(g,h),(1,h)`, lengths `m` | Diagonals `2m + 2m = 4m`, sides `2m`: needs `4m ≤ 2m + 2δ`; `ℤ × ℤ/2` hyperbolic | As stated | none |
| §4.4 groups on `ℍ` | `SL(2,ℤ)`; `−1 ∈ Γ` | Quotient not compact; finite kernel harmless | True via dictionary §§2.1, 2.2 | none |
| §5.1 local geodesics | Circle of length `L`; `δ < 0`; `a > b` | Bigon midpoint at `L/4`; closed curve is `k`-local for `k ≤ L/2 = 2δ`; other cases vacuous | Threshold `8δ` consistent | none |
| §5.2 locally geodesic words | Free basis `k = 2`; `ℤ²`, `aᵏbᵏa⁻ᵏb⁻ᵏ`; sketch constants | Reduced words; subwords `aⁱbʲ` geodesic; `k − 1 > 24(δ + 3)`, `≤ k` edges per window | True | none |
| §5.3 Dehn presentations | `⟨a ∣ a²⟩`; no relators; `uv⁻¹` | `u = a^{±2}, v = 1`; kernel trivial; `norm(uv⁻¹) ≤ 2k − 1`, nontrivial since `u` reduced | True; DK18 Lemma 11.150, Theorem 11.146 | none |
| §6.1 cyclic subgroups | `BS(1,2)` with DehnFunctions' relator `s⁻¹as a⁻²` | `s⁻ᵏ a sᵏ = a^(2^k)`, length `≤ 2k + 1` | Convention matches | none |
| §6.2 centralizers | Free group, `g = rᵐ`; Heisenberg | Index `m`; `ℤ²` from a generator and the centre | True | none |

- Downstream use: `Group.IsHyperbolic G` for AsymptoticDimension §4.3 and GrowthOfGroups, 4 clauses: finite family → Mathlib `Group.Generators`; word metric → dictionary §1.4; four-point condition → dictionary §3.1; independence of the family → §4.1 here. Stated in Lean.
- Downstream use: no subgroup `ℤ²` for ThompsonGroupF and RightAngledArtinGroups, 3 clauses: hyperbolic group → §4.1; infinite order → Mathlib `IsOfFinOrder`; centralizer → §6.2. Stated in Lean.
- Downstream use: finite Dehn presentation and linear area for LamplighterGroups, 4 clauses: presentation → Mathlib `Group.Presentation`; conjugates of relators → Mathlib `Group.conjugatesOfSet`; area → DehnFunctions §1.1; existence → §5.3. Stated in Lean with the area written out.
- Source locators: 6 statements read in druțuKapovich18 (Definition 11.24, Theorem 11.40, Corollary 11.43, Theorem 11.45 with its pointer to Bridson–Haefliger III.H.1.13, Definition 11.120, Lemma 11.150 with Theorem 11.146); 0 of the 13 locators into clayMargalit17 and bridsonHaefliger99 could be read.
- Library declarations opened at the pin: 24, among them `Metric.cthickening_of_nonpos` and `IsCompact.cthickening_eq_biUnion_closedBall` (`Mathlib/Topology/MetricSpace/Thickening.lean`), `UpperHalfPlane.cosh_dist` (`Mathlib/Analysis/Complex/UpperHalfPlane/Metric.lean`), `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSpace` (`TauCeti/Topology/MetricSpace/Length.lean`), the three free-group declarations of §1.2.
- Cross-roadmap citations resolved: 36 (table below), 28 of the dictionary on main, 8 of QuasiIsometries and DehnFunctions at their open heads `667d896` and `8dcda75`, plus the Checks' citations (QuasiIsometries §2.3, DehnFunctions §§5.3, 5.4) and FuchsianOrbifolds §2.3.
- Dependency check with the candidate order: `depcheck: 84 roadmaps, 330 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: 28 `UNRESOLVED` lines, all `CoarseGeometryOfGroupsDictionary §…: no roadmap has that name`, at README lines 111, 138, 184, 226, 256, 292, 319, 356, 388, 411, 429, 481, 554, 580; no CYCLE, HELD, NO-NEEDS or UNSECTIONED.
- Lean: direct elaboration passes, 22 `sorry` warnings and nothing else; the 30 elaborated types agree with the README; a copy with `first | rfl | simp | infer_instance | constructor` in place of each `sorry` closes none of the 22 theorems.
- Pull-request text: title and description agree with this head (suppliers and sections named match the needs lines); nothing outside the folder changes.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CoarseGeometryOfGroupsDictionary §1.2 | main | yes | dense image |
| 1.1 | CoarseGeometryOfGroupsDictionary §3.1 | main | yes | predicate, distance form, one base point, monotone, `0 ≤ δ`, subspaces, bounded spaces |
| 1.2 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | word metric, left invariance |
| 1.2 | CoarseGeometryOfGroupsDictionary §3.1 | main | yes | four-point form |
| 2.1 | CoarseGeometryOfGroupsDictionary §1.2 | main | yes | `D`-dense image |
| 2.2 | CoarseGeometryOfGroupsDictionary §3.1 | main | yes | `IsRipsHyperbolicWith` with closed thickening |
| 2.2 | CoarseGeometryOfGroupsDictionary §3.3 | main | yes | both `3δ` comparisons (`δ ≥ 0` in the first), bounds in its route |
| 2.3 | CoarseGeometryOfGroupsDictionary §3.1 | main | yes | distance form |
| 3.1 | CoarseGeometryOfGroupsDictionary §1.3 | main | yes | quasi-geodesics on a closed interval |
| 3.2 | CoarseGeometryOfGroupsDictionary §1.2 | main | yes | quasi-isometric embeddings |
| 3.2 | CoarseGeometryOfGroupsDictionary §1.3 | main | yes | composition with an embedding |
| 3.2 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | `dist_cayleySimpleGraph` |
| 3.2 | CoarseGeometryOfGroupsDictionary §3.1 | main | yes | subspaces |
| 3.2 | CoarseGeometryOfGroupsDictionary §3.3 | main | yes | agreement for geodesic spaces |
| 4.1 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | change of generators |
| 4.1 | CoarseGeometryOfGroupsDictionary §3.1 | main | yes | distance form |
| 4.1 | CoarseGeometryOfGroupsDictionary §4.1 | main | yes | definition; independence cited there, not proved |
| 4.2 | CoarseGeometryOfGroupsDictionary §1.2 | main | yes | two forms of a quasi-isometry |
| 4.2 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | quasi-isometric groups |
| 4.2 | CoarseGeometryOfGroupsDictionary §2.1 | main | yes | cobounded |
| 4.2 | CoarseGeometryOfGroupsDictionary §2.2 | main | yes | metrically proper |
| 4.2 | QuasiIsometries §4.3 | open head `667d896` | yes | for coarsely geodesic spaces; see C04 |
| 4.2 | QuasiIsometries §5.2 | open head `667d896` | yes | finite index, finite kernel |
| 4.3 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | word metric |
| 4.3 | CoarseGeometryOfGroupsDictionary §3.1 | main | yes | distance form |
| 4.3 | QuasiIsometries §5.3 | open head `667d896` | yes | `ℤⁿ` in Euclidean space |
| 4.4 | CoarseGeometryOfGroupsDictionary §2.1 | main | yes | compact orbit space gives cobounded on a proper space |
| 4.4 | CoarseGeometryOfGroupsDictionary §2.2 | main | yes | properly discontinuous iff metrically proper on a proper space |
| 5.2 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | Cayley-graph distance |
| 5.3 | DehnFunctions §1.1 | open head `8dcda75` | yes | `symmRel`, `area` |
| 5.3 | DehnFunctions §1.2 | open head `8dcda75` | yes | `dehn`, `dehn_le_iff` |
| 5.3 | DehnFunctions §3.1 | open head `8dcda75` | yes | `Group.IsDehnFunction`; `0` is the class of linear functions |
| 5.3 | DehnFunctions §3.2 | open head `8dcda75` | yes | short relators, `presentationOfNormLE` |
| 5.3 | DehnFunctions §6.2 | open head `8dcda75` | yes | bounded Dehn function gives decidable word problem |
| 6.1 | CoarseGeometryOfGroupsDictionary §1.2 | main | yes | quasi-isometric embedding |
| 6.2 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | finite balls |

Overlap check: read QuasiIsometries, GromovHyperbolicGroups, DehnFunctions, EndsOfGroups, GrowthOfGroups, CoarseGeometryOfGroupsDictionary, AsymptoticDimension, ThompsonGroupF, and PolyhedralAndCubicalComplexesDictionary. The four-point condition, slim triangles, their comparison and the definition of a hyperbolic group: the dictionary, cited here. Area and Dehn functions: DehnFunctions, which hands Dehn presentations to this roadmap. The Milnor–Schwarz lemma: QuasiIsometries. The metric realisation of a unit-edge graph: built here in §2.1 and, as a one-dimensional cube complex, in PolyhedralAndCubicalComplexesDictionary (C01, and the human reviewers). The Morse lemma, local geodesics, Dehn presentations and centralizers: also stated by GromovHyperbolicGroups, an open pull request with no stated order against this one (the human reviewers). Ends, growth, asymptotic dimension and Thompson's group: their own roadmaps.

Source independence: 6 passages compared with 1 source (druțuKapovich18, the only one readable), none shared beyond standard terms and formulas; largest share bridsonHaefliger99, 7 of 15 locators; its contents and those of *Office Hours* could not be read, so the arrangement was compared through the locators alone: the Office Hour's sections are cited in the order Exercise 1, §9.4, §9.3, Theorem 9.2, §9.2 across Layers 1, 3, 4, 5, 6, which is not its order, and Layers 1 and 4 carry no Bridson–Haefliger locator; the order of Layers 2, 3, 5, 6 is forced by the needs of §§3.1, 5.1, 5.2 and 6.1.

Research link: The headlines are the basic theory of hyperbolic groups of Gromov (1987), as in Bridson–Haefliger (1999) and Druțu–Kapovich (2018, read). They are used by AsymptoticDimension §4.3 on main for finite asymptotic dimension and by GrowthOfGroups for rational growth series. Rests on the README's consumers, on those roadmaps, and on Druțu–Kapovich.

Scope: mainstream mathematics — geometric group theory; headlines in Druțu–Kapovich, *Geometric Group Theory*, AMS Colloquium Publications 63 (2018; authors' file read: Theorem 11.40, Corollary 11.43, Lemma 11.150), Bridson–Haefliger (Springer, 1999), Clay–Margalit (Princeton University Press, 2017), Gromov (MSRI Publ. 8, Springer, 1987); the last three venues as the README gives them, texts unreadable here.

## Filed text

Filed text: none found.

## Not verifiable

- clayMargalit17, Office Hour 9 (§§9.2, 9.3, 9.4, Theorem 9.2, Exercise 1): the sources service finds no legal copy and the operator's local texts hold none; the statements were corroborated in druțuKapovich18 where it has them, the locators themselves were not read.
- bridsonHaefliger99 (I.1.9; III.H Definition 1.1, Theorem 1.7, Theorem 1.13, Definition 1.20, Proposition 1.22; III.Γ Sections 2 and 3): no legal copy found by the sources service; druțuKapovich18, before Theorem 11.45, confirms that III.H Theorem 1.13 is the theorem on local geodesics.
- gromov87: not readable; cited without a locator, for the definition only.

Automatic checks set aside as false positives: the section check — its 28 lines all say that no roadmap is named CoarseGeometryOfGroupsDictionary; that roadmap is on main, reached it after this branch was cut, and its §§1.2, 1.3, 1.4, 2.1, 2.2, 3.1, 3.3 and 4.1 state what each citation uses (the table above; C05 asks for the merge that makes the check see it). The scan of names in code font — the two names it reports as undeclared here, the one-base-point theorem and the `3δ` theorem, are names of the dictionary's §§3.1 and 3.3, given under "From CoarseGeometryOfGroupsDictionary" with the word "there", not claims about this roadmap's Lean file.

## Source issues

- none

## For the human reviewers

- GromovHyperbolicGroups (open pull request #7168) states the Morse lemma, quasi-isometry invariance, local geodesics, Dehn presentations, the word problem and centralizers as well, and claims them; neither roadmap cites the other and no order between the two is stated.
- PolyhedralAndCubicalComplexesDictionary (open pull request #6414) builds unit-edge graphs as one-dimensional cube complexes with a string metric; the dictionary on main names it as their owner, while §2.1 here (README line 161) builds the realization of a simple graph itself.
- Licence: `Suggested.lean` takes the form and names of the definitions of Mathlib pull requests 43723 and 44339 (README References: H. L. Su, K. Hristova), and the README names `lean-coarse-geometry` (D. Kaysin) for §§2.2 and 3.1; neither is a pinned library.
- §2.3 (README lines 245–254): the constant `Real.log 24` and its proof come from no source, as the description says; this review recomputed the argument and found it valid.
- Not tested: the tables of contents of Bridson–Haefliger (largest share of the locators, 7 of 15) and of *Office Hours* could not be read; wording and arrangement were not compared with them.

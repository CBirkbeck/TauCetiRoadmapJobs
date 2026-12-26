# Review of ParetoEfficiencyAndScalarization (pull request #4756 at 51654c9)
**Verdict:** needs changes

**Summary.** Changes are needed: the overview incorrectly requires equality multipliers to be nonnegative; two objects claimed as new already have native Mathlib constructions; and a supplier citation can lose its dependency when parsed. The detailed theorem signatures elaborate and the mathematical tests below found no counterexample to them. There are three small corrections and no format notes. Some original source texts remain unverified, as listed below; the scope tests pass.

## R01 (P2) — Equality multipliers cannot all be required to be nonnegative.

The first-order headline in `TauCetiRoadmap/ParetoEfficiencyAndScalarization/README.md`, line 28, promises “nonnegative multipliers, not all zero” for problems that include equality constraints. Take one objective `f(t) = t`, one equality `h(t) = t`, no inequalities, and `x = 0`. The feasible set is `{0}`, so the point is efficient; MFCQ also holds because `h'(0) = 1` is independent and the zero direction satisfies the equality condition. Stationarity is `w + ν = 0`. Nonnegative `w, ν` force both to vanish, whereas `w = 1, ν = −1` gives the required normalized multipliers.

The detailed statement in §5.1, line 393, and both Lean signatures already leave `ν` unrestricted. Change the overview to “nonnegative objective and inequality multipliers and unrestricted equality multipliers, not all zero.”

## R02 (P2) — Efficiency and the upper image are already Mathlib order constructions.

The ownership claim in `TauCetiRoadmap/ParetoEfficiencyAndScalarization/README.md`, line 454, assigns this roadmap objects that the pinned library already supplies, directing implementation toward parallel definitions. At `Mathlib/Order/Defs/Unbundled.lean`, line 257, `MinimalFor P f x` includes `P x` and says that `f y ≤ f x` for an admissible `y` implies `f x ≤ f y`. Antisymmetry therefore gives exactly `IsEfficient S f x ↔ MinimalFor (· ∈ S) f x`. At `Mathlib/Order/UpperLower/Closure.lean`, lines 37 and 41, membership in `upperClosure (f '' S)` means lying above an outcome, exactly `upperImage S f`. Both comparisons were proved and elaborated against the pins, including empty index types and empty feasible sets.

Keep the mathematical terminology and headline targets, but use specializations of `MinimalFor` and the coerced `upperClosure` for the definitions at `Suggested.lean`, lines 37 and 53. Cite those native constructions in the Mathlib contracts and adjust the ownership sentence; the names may remain as abbreviations.

## R03 (P2) — The Fritz John supplier list does not reliably identify both prerequisite sections.

The Needs line of §5.1 in `TauCetiRoadmap/ParetoEfficiencyAndScalarization/README.md`, line 418, uses `NonlinearProgrammingOptimality 1.1 ... and 2.2`; its Dependencies paragraph, line 449, repeats `NonlinearProgrammingOptimality 1.1, 2.2`. This roadmap itself has sections 1.1 and 2.2, so the unmarked second identifier can be read as local and the scalar Fritz John supplier edge lost. The actual prerequisite is `TauCetiRoadmap/NonlinearProgrammingOptimality/README.md` §2.2, line 239, not this roadmap's weighted-sum characterization.

Write `NonlinearProgrammingOptimality §§1.1 and 2.2` in both places. Use the corresponding explicit singular citations `NonlinearProgrammingOptimality §1.2` and `ConvexAnalysisAndDuality §1.4` in the other Needs and Dependencies lines. The supplier sections themselves exist and provide the required statements.

## C01 — The weak-efficiency theorem is not a half of Geoffrion's 1968 theorem.

The attribution in `TauCetiRoadmap/ParetoEfficiencyAndScalarization/README.md`, lines 243–244, sends the reader to the wrong theorem. Geoffrion's Theorem 1, pp. 619–620, and Theorem 2, p. 620, concern proper efficiency and strictly positive weights, not weak efficiency and nonnegative weights. The separation argument immediately following the attribution does establish the stated result. Replace the parenthesis with “a consequence of geometric separation, by the route below”; retain Geoffrion's attribution for §§2.1–2.2. [Geoffrion, publisher text](https://www.sciencedirect.com/science/article/pii/0022247X68902011).

## C02 — Three prior-formalization names omit their namespace prefixes.

The names in `TauCetiRoadmap/ParetoEfficiencyAndScalarization/README.md`, lines 497 and 506–507, do not resolve at the credited commit `91adefe64`. In google-deepmind/formal-papers, `PaperLib/Optimization/Multiobjective/EpsilonConstraint.lean`, line 440, the full name is `PaperLib.Optimization.Multiobjective.isEfficient_iff_forall_isMinOn_epsilonConstraintSet`. In `PaperLib/Optimization/Multiobjective/Linear/Scalarization.lean`, lines 363 and 525, the names begin `PaperLib.Multiobjective`, not `Multiobjective`.

Add those prefixes to the three names and to their repetitions in the pull request description. The compared statements do have the mathematical scope credited here. [Epsilon-constraint declaration](https://github.com/google-deepmind/formal-papers/blob/91adefe64/PaperLib/Optimization/Multiobjective/EpsilonConstraint.lean#L440), [linear declarations](https://github.com/google-deepmind/formal-papers/blob/91adefe64/PaperLib/Optimization/Multiobjective/Linear/Scalarization.lean#L363).

## C03 — The description's blanket absence claim overlooks native order constructions.

The description ends its prior-work paragraph with “Nothing in pinned Mathlib, pinned Tau Ceti, Tau Ceti main, the roadmaps on main or the intentions board.” That is too broad given the exact native constructions in R02 and the supplier objects that the description itself lists. Replace it with “The scalarization targets are new work here; efficiency and upper closure use Mathlib's order constructions, and the scalar optimality prerequisites come from the two named suppliers.”

## Verified sound

All thirteen seeded sections and all eleven headline theorems were examined. The headlines are: compact-lower-section existence (§1.3), Benson's equivalence (§1.4), the three weighted-sum results (§§2.1–2.3), ε-constraint and Chebyshev characterizations (§§3.1–3.2), both linear scalarization results (§§4.1–4.2), and Fritz John and normalized Kuhn–Tucker conditions (§§5.1–5.2). Each is stated in `Suggested.lean`.

In the following table, vectors are objective values and all objectives are minimized. Boolean values refer to the displayed point, not merely to existence somewhere in the feasible set.

| statement | instances tried | first side / hypothesis values | second side / conclusion values | result | change |
|---|---|---|---|---|---|
| 1.1 efficiency and weak efficiency | `{(1,0),(0,1),(1,1)}`, point `(1,1)` | `(1,0) ≤ (1,1)` with unequal vectors | efficient = false; weakly efficient = true | distinct notions | none |
| 1.1 empty objective type | singleton feasible set | every outcome is `()`; equality = true | efficient = true; weak = false since no index exists | boundary correct | none |
| 1.1 one objective | outcomes `{0,1}`, points `0,1` | minimum values `0≤0`, `0≤1` | efficient and weak = true at `0`, false at `1` | scalar specialization | none |
| 1.1 native comparison | preceding three examples | `IsEfficient` values: false; true; true/false | `MinimalFor` has the same values | exact native object | R02 |
| 1.2 upper image | outcomes `{(1,0),(0,1)}` | `(2,0)=(1,0)+(1,0)`; neither outcome lies below `(0,0)` | `upperClosure` contains `(2,0)`, excludes `(0,0)` | exact native object | R02 |
| 1.2 proper efficiency | parabola `(t,t²)`, `−1≤t≤0`, point `0` | efficient = true; at `t=−1/N`, gain `1/N`, loss `1/N²` | ratio `N`, hence no finite bound; proper = false | negative control | none |
| 1.2 positive parabola example | same parabola, point `t=−1/2` | weights `(1,1)`; scalar objective `s+s²=(s+1/2)²−1/4` | unique minimum `−1/4`; proper = true | positive control | none |
| 1.3 existence | outcomes `{(1,0),(0,1),(1,1)}`, last point | lower section has three points; coordinate sums `1,1,2` | either sum minimizer is efficient and lies below `(1,1)` | conclusion attained | none |
| 1.3 missing compactness | `(t,t)`, `0<t≤1` | sums approach `0`, never attain `0` | `t/2` dominates every `t`; efficient set empty | assumption needed | none |
| 1.3 zero objectives | nonempty feasible set, empty index | lower outcome set `{()}`; sum `0` | choose the given point; efficient = true | boundary correct | none |
| 1.4 Benson equivalence | parabola at `0` | gain/loss ratios `N`; proper = false | scaled differences `(-1,1/N)→(-1,0)`; Benson = false | both sides false | none |
| 1.4 nonconvex cone convention | outcomes `0,(-2,1),(1,-2)`, point `0` | proper = true with `M=2` | ray-cone closure meets negative orthant at `0`; convex conic hull contains `(-1,-1)` | convex-cone replacement fails | none |
| 1.2/1.4 feasibility boundaries | empty feasible set; singleton with no objectives | proper = false; true respectively | Benson = false; true respectively | both directions consistent | none |
| 2.1 positive weights | outcomes `(1,0),(0,1)`, weights `(1,2)` | weighted values `1,2`; minimum at `(1,0)` | only gain/loss ratio `1`; proposed bound `2·2/1=4` | bound sufficient | none |
| 2.1 zero-weight control | outcomes `(0,0),(0,-1)`, weights `(1,0)` | both weighted values `0` | first point dominated; efficient = false | strict positivity needed | none |
| 2.2 convex converse | parabola, point `0` | proper = false | for `a,b>0`, choose small `δ>0`: `−aδ+bδ²<0` | no positive supporting weight | none |
| 2.2 nonconvex control | outcomes `(1,0),(0,1),(3/5,3/5)` | middle point proper, bound `3/2` | middle cost `3(a+b)/5 > min(a,b)` for positive `a,b` | convexity needed | none |
| 2.3 weak support | parabola, point `0`, weights `(0,1)` | weak = true; weights nonnegative and nonzero | scalar objective `t²≥0`, value `0` at point | support attained | C01: attribution only |
| 2.3 empty index | any feasible point, no objectives | weak = false | only weight is `0`, so nonzero support = false | both sides false | none |
| 3.1 ε-constraint | outcomes `(0,0),(0,-1)`, first point, `ε=(0,5)` | first constrained objective values `0,0`; second values `0,-1` | first minimization true, second false; efficiency false | every objective required | none |
| 3.1 converse and empty index | singleton outcome; feasible point with no objectives | each constrained objective has its sole value; empty conjunction true | efficient = true in both cases | boundaries correct | none |
| 3.2 Chebyshev recovery | three-point example of 2.2; `z=0`, weights `(5/3,5/3)` | values `5/3,5/3,1` | middle is weakly efficient and a scalar minimizer | unsupported point recovered | none |
| 3.2 weak versus efficient | outcomes `(1,1/2),(1,0)`, `z=(-1,-1)`, weights `(1,1)` | both maxima `2` | first point weak = true, efficient = false | conclusion exactly weak | none |
| 3.2 signed reference convention | singleton outcome `(1,1)`, `z=(0,0)` | reciprocal weights `(1,1)`; value `1` | weak = true; reference gaps `1,1` nonzero | denominators valid | none |
| 4.1 linear scalarization | `x,y≥0`, `x+y≥1`, identity objectives | weights `(1,1)`; minimum cost `1` | efficient segment `x+y=1`; `(2,0)` dominated by `(1,0)` | both directions | none |
| 4.2 linear proper efficiency | same segment, point `(1,0)` | efficient = true; trade-off ratio `1` | proper = true with `M=1` | equivalence attained | none |
| 4.1/4.2 zero objectives | any nonempty polyhedron | empty weighted sum `0`; positive-weight condition vacuous | all feasible points efficient and proper | boundary correct | none |
| 5.1 Fritz John | unconstrained `f(t)=(t,-t)` | every point weak; derivatives `1,-1` | weights `(1,1)` give `1−1=0` | stationarity | none |
| 5.1 abnormal multipliers | `g(t)=t²≤0`, `f(t)=(t,t)`, point `0` | feasible `{0}`; `g'(0)=0` | `w=0, μ=1` works; `w₁+w₂=0` excludes nonzero nonnegative `w` | abnormal case retained | none |
| 5.2 MFCQ normalization | unconstrained `f(t)=(t,-t)` | MFCQ true; equality family empty | weights `(1/2,1/2)` sum to `1`; derivative sum `0` | normalized result | none |
| 5.2 qualification control | preceding squared inequality | every directional constraint derivative `0`, never negative | MFCQ false; normalized stationarity would require `1=0` | hypothesis needed | none |
| summary and 5.1/5.2 equality signs | `f(t)=h(t)=t`, point `0` | feasible `{0}`; MFCQ true | unrestricted `(w,ν)=(1,-1)` works; nonnegative pair only `(0,0)` | overview false | R01 |
| source scalarization controls | outcomes `(0,2),(1,0)`, weights `(1,1)` | both points efficient; ratios bounded by `2` | scalar values `2,1`; first point is not a minimizer | reversed source implication fails | source erratum |
| source missing-weight control | parabola, point `t=−1/4` | proper; weights `(1/2,1)` give minimum `−1/16` | unweighted value `−3/16 > −1/4`, attained at `−1/2` | missing weights change theorem | source erratum |
| 5.1/5.2 empty objectives | any feasible point, no objective index | local weak efficiency = false, testing the point itself | no assertion of normalized empty sum `0=1` follows | hypothesis prevents vacuity error | none |

- Sources: thirteen sampled sections examined; original texts inspected at Geoffrion's definition and Theorems 1–2, Emmerich–Deutz Definition 74/Theorems 71 and 75/§5.4, and Huong §§1–2/Propositions 3.1–3.2/Theorems 3.3 and 5.1; unavailable originals listed below.
- Library evidence: native definitions at `Mathlib/Order/Defs/Unbundled.lean:257`, `Mathlib/Order/UpperLower/Closure.lean:37`; compact minimum at `Mathlib/Topology/Order/Compact.lean:255`; sequential closure/compactness at `Mathlib/Topology/Sequences.lean:108` and `:298`; finite fiber at `Mathlib/Data/Fintype/Pigeonhole.lean:87`.
- Further pinned inputs opened: convex closure/finite convex hull at `Mathlib/Analysis/Convex/Topology.lean:216` and `:367`; separation at `Mathlib/Analysis/LocallyConvex/Separation.lean:94` and `:197`; finite-coordinate linear maps at `Mathlib/LinearAlgebra/Pi.lean:301`; chain rules at `Mathlib/Analysis/Calculus/FDeriv/Comp.lean:66` and `:103`; finite sums at `Mathlib/Topology/Algebra/Monoid.lean:959` by `to_additive`.
- Cross-roadmap evidence: two suppliers, four distinct sections resolved on main; eight PaperLib multiobjective files and the credited LeanMicroeconomics file read at the stated commits; closest-roadmap scopes compared as recorded below.
- Automatic checks: all worker checks passed, including the targeted build and supplier-gap check; the rerun dependency output was `depcheck: 156 roadmaps, 808 edges, 0 problem(s)`; section check unavailable.
- Lean verification: direct elaboration succeeded with only eleven `sorry` warnings; `#check @name` inspected all nineteen declarations; eleven `simp`/`rfl`/`infer_instance` probes closed none; both native-object comparison proofs elaborated.
- Change and headline coverage: new folder, three added files, no changes outside it; eleven of eleven headline theorems present; no sorry'd data, `set_option`, computational target, or missing mathematical section binder; the two suspected binder losses concern definitions that need no such hypotheses.
- Filed text: none found.

The source comparison distinguishes a source statement from a derivation: §1.3 is proved from compact minimization; §§2.2–2.3 use the stated separation arguments for convex upper images; §3.1 has a direct proof; §3.2 extends the absolute-value version in [Emmerich–Deutz v1](https://arxiv.org/pdf/2407.00359v1), §5.4, p. 68; §4.1 derives from the supplier's Farkas theorem; §§5.1–5.2 derive from scalar Fritz John and MFCQ. [Huong v1](https://arxiv.org/pdf/2312.01428v1), Propositions 3.1–3.2, pp. 6–9, gives §1.4 at ε = 0; Theorem 5.1, pp. 12–13, gives the linear efficiency comparison. Original locators could not be independently checked for the three texts listed under Not verifiable.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | ConvexAnalysisAndDuality 1.4 | README §1.4, line 195, on main | yes | Farkas over real finite matrices; transposed active-row formulation fits. |
| 5.1 | NonlinearProgrammingOptimality 1.1 | README §1.1, line 74; Suggested.lean line 34 | yes | Same feasible inequalities and equalities. |
| 5.1 | NonlinearProgrammingOptimality 2.2 | README §2.2, line 239; Suggested.lean line 92 | yes | Differentiable objective/active inequalities, continuous inequalities, strictly differentiable equalities; product-space reduction fits. |
| 5.1 | NonlinearProgrammingOptimality 1.2 | README §1.2, line 101; Suggested.lean line 53 | yes | MFCQ is introduced in the prose for use in 5.2. |
| 5.2 | NonlinearProgrammingOptimality 1.2 | README §1.2, line 101; Suggested.lean line 53 | yes | Independent equality derivatives and a common strict descent direction for active inequalities. |

Downstream use: proper-efficiency weighted-sum characterization, six clauses: arbitrary decision carrier and finite objectives → §1.1; feasible point and trade-off bound → §1.2; upper image → §1.2 and Mathlib upper closure; convexity → Mathlib `Convex`; positive supporting weights → §§1.4 and 2.2; minimizing scalar objective and reverse implication → §2.1 and Mathlib `IsMinOn`. The full statement is `isProperlyEfficient_iff_exists_pos_isMinOn`.

Downstream use: Chebyshev recovery of every weakly efficient point, six clauses: nonempty finite objectives → §3.2; feasible weak efficiency → §1.1; reference strictly below the chosen outcome → §3.2; positive reciprocal weights → §3.2; finite maximum → `chebyshevValue`; both implications → §3.2, with normalized value `1`. The full statement is `isWeaklyEfficient_iff_exists_pos_isMinOn_chebyshevValue`.

Downstream use: normalized first-order multipliers, seven clauses: finite-dimensional normed space → §5.1; feasible inequalities/equalities → NonlinearProgrammingOptimality §1.1; local weak efficiency → §§1.1 and 5.1; derivative hypotheses → NonlinearProgrammingOptimality §2.2 and the cited Mathlib chain rules; initial multipliers → §5.1; MFCQ → NonlinearProgrammingOptimality §1.2; normalization, complementarity and stationarity → §5.2. The full statement is `exists_kuhnTucker_of_isWeaklyEfficient_of_mfcq`; equality multipliers are unrestricted.

Overlap check: read ExactPenalties (#2193), ConvexAnalysisAndDuality (main and revisions #8975, #8496, #5447, #6810), NonlinearProgrammingOptimality, SupportVectorMachines, HypergradientsAndBilevelOptimization, and additionally FairDivision §4.1; Farkas belongs to ConvexAnalysisAndDuality §1.4, feasible sets/MFCQ/scalar Fritz John to NonlinearProgrammingOptimality §§1.1–1.2 and 2.2, allocation-specific Pareto optimality to FairDivision §4.1, and generic minimality/upper closure to Mathlib. No second copy, changed supplier id, or conflicting owner of the scalarization headlines was found; the results/headings closest-roadmap list was empty.

Source independence: eighteen statement/prose comparisons with three mathematical texts, including five further passages (the two §1.4 proof directions, the §2.1 proof, the §3.2 reference-point explanation, and the §4.2 Lean docstring), plus the credited formalization files; no copied expression identified beyond standard terminology and forced formulas. Huong has the largest share, six of eleven numbered source-locator occurrences attached to target sections. Its section outline and Emmerich–Deutz's contents do not match the roadmap's layer arrangement: the former treats approximate efficiency and linear problems, the latter places differentiable conditions before scalarization. Dependencies §1.4 → §2.2 and §§2.1, 4.1 → §4.2 explain the roadmap's progression. Original inaccessible texts remain untested.

Research link: Geoffrion (1968) develops positive-weight scalarization for proper efficiency; Benson (1979) and Isermann (1974) connect it with cone geometry and linear vector optimization. Huong (2023), §1 and §5, develops approximate proper efficiency and its linear specialization on these foundations. This link rests on the publisher records and the texts inspected, not an inferred application.

Scope: mainstream mathematics — vector optimization; Geoffrion, JMAA 22 (1968), Benson, JMAA 71 (1979), Isermann, Operations Research 22 (1974), verified through publisher records; Chankong–Haimes, Dover (2008 reprint), verified in its publisher's catalogue. The preprints supplement these established notions.

The field test concerns optimization theorems, not a numerical procedure. None of the named mathematical authors, google-deepmind, or LeanEconomics matches the contributor brettkoonce; no contributor-owned unpublished notion is used. The proper-efficiency and scalarization literature supplies the research connection. The lowest rung uses existing real function spaces, product order, sets, convexity and finite-dimensional separation, so no new foundational carrier separates the plan from the pins. Venue evidence: [Benson](https://www.sciencedirect.com/science/article/pii/0022247X79902269), [Isermann](https://pubsonline.informs.org/doi/10.1287/opre.22.1.189), and [Dover catalogue, p. 19](https://www.doverpublications.com/retailers/pdfs/2022/DoverScienceBacklist2022.pdf), alongside Geoffrion linked above.

## Not verifiable

- Benson (1979), Theorem 3.2: publisher metadata and Huong's account inspected; the original theorem text was not accessible through the legal source service.
- Isermann (1974), pp. 189–191: publisher metadata/abstract inspected; full-text retrieval returned HTTP 403; the mathematical statement was instead checked through Huong and the Farkas derivation.
- Chankong–Haimes (1983): publisher/reprint bibliographic information found, but no legal full text obtained; the book attribution and its wording could not be checked.
- The section check is unavailable in this checkout; its script is absent. This is not an author defect.
- The external Lean developments were read at their cited commits, not rebuilt against their own dependencies; their declaration statements and visible proof bodies were checked, not their complete build provenance.

## Source issues

- **Error** in Emmerich–Deutz v1 at Theorem 71, equations (4.30)–(4.32), pp. 57–58: the source requires both multiplier blocks nonzero; it should require joint nontriviality, permitting zero objective weights for abnormal points; affects a stated result.
- **Misprint** in Emmerich–Deutz v1 at Definition 74, p. 60: the source names the candidate x but uses x* as reference; it should name the candidate x* and quantify competing x; affects nothing.
- **Misprint** in Emmerich–Deutz v1 at Theorem 75 and the following paragraph, p. 61: the source omits weights from the minimized sum; it should minimize the weighted sum; affects a stated result.
- **Error** in Emmerich–Deutz v1 at §5.1, the sentence before (5.3), p. 60: the source takes Pareto efficiency to imply weighted-sum optimality; it should reverse that implication; affects a stated result.
- **Misprint** in Huong v1 at §2, p. 5, and the proof of Proposition 3.2, p. 8: the source places competing decision points in the ordering cone K; it should place them in the feasible set X; affects nothing.

## For the human reviewers

- none.

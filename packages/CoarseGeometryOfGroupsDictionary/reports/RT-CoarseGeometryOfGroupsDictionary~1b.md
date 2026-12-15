<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34652#issuecomment-7720751180 -->
Red team round 1 pass b (claude) of f4c24d3

Verdict: accepted

**Source independence:** 14 passages compared with 5 sources, none shared; largest share DK18, 67 of 139 source citations; contents compared with DK18: independent.

**Research link:** The definitions are those in which Linton 2025, Lafont–Ruffoni 2024, Tsouvalas 2026, Magee–Thomas 2026, Blayac–Viaggi 2025 and Špakula–Willett 2013 state their theorems (hyperbolic groups, quasiconvex subgroups, geometric actions, geometrically finite convergence actions, propagation); this rests on the README's consumers table and on the statements I opened in those sources.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; four small corrections and two format notes, none blocking. Every one of the ten
theorems of `packages/CoarseGeometryOfGroupsDictionary/Suggested.lean` was proved by hand or
checked against a standard proof at the stated generality, every Check was recomputed, every
library name was opened at the pins, and every cross-roadmap citation was opened in the cited
roadmap. No finding (P1 or P2) survived.

## C01 — In the half-plane Check of 3.1 the extremum is taken of the wrong quantity

In the Check on the ideal triangle `−1, 1, ∞` (README line 446) the text says that, along the side
`Re z = 1`, "the larger of `arsinh(2/y)` and `arsinh(y/2)` is smallest at `y = 2`". The sentence
is true, but slimness is about the distance to the *union* of the other two sides, which is the
smaller of the two numbers, and the constant of the triangle is the largest value of that smaller
number. A reader who follows the sentence literally computes a min–max where a max–min is meant.
Both extrema are at `y = 2` with value `arsinh 1` (the first function decreases, the second
increases, and they cross at `y = 2`), so no number changes. Smallest change: "the smaller of
`arsinh(2/y)` and `arsinh(y/2)` is largest at `y = 2`".

## C02 — The docstring of `IsGeometricAction` makes DK18's Example 5.42 say more than it does

The docstring (Lean file line 96) says metric properness replaces proper discontinuity "as its
Example 5.42 requires". DK18, Example 5.42 (DK18 line 6864) only exhibits an action that is
properly discontinuous and not metrically proper; Definition 5.68 (DK18 line 7211) keeps "properly
discontinuous", and nothing in the source asks for the replacement. The README has it right in 2.2
(lines 339–341: the two notions differ off proper spaces, and the roadmap chooses metric
properness). Smallest change: in the docstring, "…in place of proper discontinuity; the two differ
on spaces that are not proper, by its Example 5.42".

## C03 — `HasConvergenceProperty.isConvergenceAction` does not use that the action is by homeomorphisms

The theorem (Lean line 194, README 5.1 line 714) carries `[ContinuousConstSMul G Y]`. The
statement holds for every action on a compact Hausdorff space: cover a compact set `K` of distinct
triples by finitely many pieces on each of which two fixed coordinates `i, j` stay in compact sets
`C_i, C_j` missing `a` (two coordinates of a triple differ from `a`, and `Y` is regular); cover the
target compact set `L` by finitely many pieces on each of which one of the coordinates `i, j`
stays in a compact set `D` missing `b` (the two coordinates are distinct, so one is not `b`). An
infinite set of `γ` with `γK ∩ L ≠ ∅` then gives infinitely many `γ` in the collapsing subset with
`γ C_i ∩ D ≠ ∅`, against the definition of collapsing. Continuity of `y ↦ γy` is never used. The
hypothesis is harmless and matches Bow99, whose maps are homeomorphisms; the author would either
drop the instance from this one theorem or say in its docstring that it is kept to match the
source. (`isClosed_limitSet` does use it, for the invariance of the set `A` of the route.)

## C04 — The route for "one base point suffices" names a case split that does not close in one step

In 3.1 (README lines 423–426) the route bounds `(x|y)_p` and `(z|w)_p` "through `z` and through
`w`" and splits on which of the four products `(x|z)_p, (y|w)_p, (y|z)_p, (x|w)_p` is smallest.
`(z|w)_p` cannot be bounded through `z` or `w`; it is bounded through `x` or `y`. And the split
that closes at once is on the *largest*: if `(x|z)_p` is the largest, then
`(x|y)_p ≥ min((x|z)_p, (z|y)_p) − δ = (y|z)_p − δ` and
`(z|w)_p ≥ min((z|x)_p, (x|w)_p) − δ = (x|w)_p − δ`, whose sum is the second term of the minimum
minus `2δ`; the other three cases are symmetric. With "smallest" I could finish only by a further
sub-case that is the "largest" argument again. The stated result is true and standard. Smallest
change: "bound `(x|y)_p` through `z` or `w` and `(z|w)_p` through `x` or `y`, according to which of
the four products is largest".

## N01 — A generated instance name is cited where the instance has no name in Mathlib

In 1.5 (line 258) and in the supplier contracts (line 1181) the README names
`SimpleGraph.instIsEmptyElemForallObjOppositeFinsetComponentComplFunctorEndOfFinite`. In
`Mathlib/Combinatorics/SimpleGraph/Ends/Properties.lean` the declaration is the anonymous
`instance [Finite V] : IsEmpty G.end`; the long name is produced by the elaborator and changes when
the term changes. "Mathlib's instance that a graph on a finite vertex type has no ends, in
`Ends/Properties.lean`" would outlive the next bump.

## N02 — "Uniform" is used with two meanings

4.3 (line 670) cites DK18, Definition 11.131, where a uniform convergence group is one acting
cocompactly on triples; 5.4 (line 866) records BV25's Remark 6.8, where uniform means that every
point is conical. The README asserts neither equivalence nor identity, so nothing is false; one
clause in 4.3 saying which meaning is DK18's would keep a reader from matching the two.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4, Layer 1 Dependencies, Scope | GraphSymmetryAndCayleyGraphs 3.1 | yes, on main | yes | connectivity of `mulCayley S` iff `S` generates; realised by `TauCeti.connected_mulCayley_iff` at the pin |
| 3.1 Check, Layer 3 Dependencies, contracts | ContinuumRandomTrees 1.3 | yes, on main | yes | the inequality there is the README's four-point form at `δ = 0`, letter for letter; Gromov product base point first; real trees satisfy it |
| 5.1 Check, Scope | FuchsianOrbifoldsPartII 0.1 | yes, on main | yes (comparison only) | limit set by orbits in the half-plane |
| 6.2 Check, Scope | FreeGroupsAndLimitGroups 4.7 | yes, on main | yes (comparison only) | Bass–Serre tree of a graph of groups, stabilisers as used |
| 7.1 Check, contracts | OperatorAlgebraDynamics D2.BoundedSequenceTranslation | yes, on main | yes (comparison only) | bandwidth `⟨δ_i, Tδ_j⟩ = 0` for `\|i − j\| > N` |
| Scope (compared) | BallQuotientsAndComplexHyperbolicLattices 5.1, 5.2, 6.1 | yes, on main | yes (comparison only) | cocompact lattices, proper discontinuity, cusp points |
| Scope (compared) | ArithmeticFuchsianGroups 2.2 | yes, on main | yes (comparison only) | the convergence action of `PGL₂(K)` on `ℙ¹(K)` is used inline in 2.2 |
| Scope (compared) | TropicalAndBerkovichArithmetic 7.3 | yes, on main | yes (comparison only) | loxodromic elements of Schottky groups |
| Scope (compared) | GeometricTopology 7.2; TeichmullerGeometry 5.2 | yes, on main | yes (comparison only) | quasi-isometries used inline |
| Scope (not treated) | CATZeroSpaces | yes, on main | n/a | it places the boundary at infinity outside itself, so 3.2 has no second owner |
| Scope (boundary) | InjectiveMetricSpacesAndTightSpans Conventions, 4.5 | yes, open new roadmap | yes | its `IsFourPointHyperbolic δ` has `δ = 2δ′` for the Gromov-product constant `δ′`, as the README says; no supply either way |

The dependency check printed `depcheck: 27 roadmaps, 113 edges, 0 problem(s)`: no UPWARD or CYCLE
line. Every roadmap cited as a supplier is on main. No supplier addition is made
(`additions.json` is empty) and the README has no gap.

Ownership by object: I searched the roadmaps on main and the open heads for hyperbolic groups,
Gromov hyperbolicity, slim triangles, Gromov and visual boundaries, quasi-isometries,
quasi-geodesics, word metrics, numbers of ends, geometric, cocompact and metrically proper
actions, convergence actions, relative hyperbolicity, quasiconvex subgroups and finite
propagation. The only hits are the inline uses the README already lists under "Compared, not
consumed", `PositiveMass` (ends of a manifold, a different object) and PDE "finite propagation
speed" (a different notion). The pins have none of the predicates of `Suggested.lean`; Mathlib's
word-metric file lists the Cayley-graph comparison as a TODO, so 1.4 is not a restatement.

## The adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| `dist_mulCayley_eq_wordLength` | `g = h`; `ℤ`, family `{2, 3}`, `0` to `1`; free group, `a` to `ab`; empty family on the trivial group | `0 = 0`; `2 = 2`; `1 = \|b\| = 1` (and `\|ab·a⁻¹\| = 3`, so the side is right); `0 = 0` | true; connectivity from the pin, edges by right multiplication (`mulCayley` is `fromRel (∃ g ∈ s, · * g = ·)`) | none |
| `wordLength_le_iSup_mul_wordLength` | `ι` empty; `P = {2,3}`, `Q = {1}`, `g = 7`; `P` all of `ℤ` (infinite) | `0 ≤ 0·0`; `7 ≤ 3·3`; unbounded, so `Finite ι` is needed and the natural-number `⨆` is a maximum only then | true | none |
| `IsGeometricAction`, `isGeometricAction_iff` | empty space; infinite group on a point; DK18 Example 5.42; `ℤⁿ` on `ℝⁿ` | empty: right side holds, left fails, excluded by `[Nonempty X]`; point: both sides false; 5.42 is not proper; `ℤⁿ`: both true | true; metric properness and proper discontinuity agree on a proper space for every action (bounded sets lie in compact balls) | none |
| `IsGromovHyperbolicWith` | `ℝ`; square of side `n` in `ℝ²`; one point with `δ < 0`; expansion at base `w` | `0`-hyperbolic; `2√2·n ≤ 2n + 2δ` fails; `0 − δ ≤ 0` fails; the expansion is the README's four-point form with `y, z` exchanged | intended object | none |
| `IsRipsHyperbolicWith` | one point with `δ = −1`; discrete space | holds (`cthickening` of a negative radius is the closure); holds vacuously for distinct points, so `[IsGeodesicSpace X]` is needed in 3.3 | intended object | none |
| `isGromovHyperbolicWith_two_mul_of_basepoint` | `δ < 0`; proof by the largest of four products | hypothesis fails at `x = y = z = p`; sum `≥` the other pairing `− 2δ` | true | C04 (route wording) |
| `isGromovHyperbolicWith_three_mul` | one point, `δ = −1`; proof redone | Rips `(−1)` holds, Gromov `(−3)` fails, so `0 ≤ δ` is needed; `(x\|y)_p ≤ d(p,[x,y]) ≤ (x\|z)_p + 3δ` with attained nearest points (images of `[0,1]` are compact) | true | none |
| `isRipsHyperbolicWith_four_mul` | both cases of Gromov's inequality at the point | each gives `d(q, z) ≤ 4δ`; the case DK18 drops gives `4δ`, the one it keeps `2δ` | true as stated with `4δ` | none |
| `IsQuasiconvex`, `exists_prod_eq` | `K < 0`; `2ℤ ≤ ℤ`, `K = 1`; diagonal of `ℤ²` for two families; normal closure of `a` | no subgroup (empty word); `T = {0, ±2}`, `\|2m\|_T = \|m\|`; distance `≥ n` against `0`; `bⁿ` at distance `≥ n` | true; consecutive `h_k` at distance `≤ 2K + 1` | none |
| `distinctTriples`, `IsConvergenceAction`, `IsCollapsing`, `HasConvergenceProperty` | `\|Y\| ≤ 2`; infinite group trivial on three points; translations of `OnePoint ℝ` | no triples, so convergence action; neither property (take `K = Y∖{a}`, `L = Y∖{b}`, which meet); collapsing for `(∞, ∞)` | definitions match Bow99 §1 | none |
| `HasConvergenceProperty.isConvergenceAction` | proof redone by finite covers | see C03 | true, also without continuity | C03 |
| `limitSet`, `isClosed_limitSet` | finite `G`; `\|Y\| ≤ 2`; twist of the disc; both inclusions of `Λ = closure A` redone | `∅`; `∅`; points of irrational modulus, not closed, and the action is not a convergence action; both inclusions hold, the second using invariance of `A` | true | none |
| `IsLoxodromic` | `x ↦ −x`; `x ↦ 2x` on `OnePoint ℝ` | fixes `{0, ∞}`, order `2`, excluded; loxodromic | intended object | none |
| `IsParabolicPoint`, `not_isLoxodromic` | `0` for dilations; `∞` for translations; malnormal example of 5.3 | not parabolic (fixes `∞`); parabolic; `p` parabolic, `tp` not | true on every topological space | none |
| 1.2, two forms of a quasi-isometry | `ℤ ⊂ ℝ` | `(1, 0)` embedding, `½`-dense, hence `(1, 1·(2·½ + 0)) = (1, 1)`; no `C < 1` | constants correct | none |
| 1.3, 1.4, 1.5 Checks | `t + sin t`; `{2,3}` lengths; `BS(1,2)`; free group ends | `2h − 2 sin h`; `2,1,1,2,2,2,3`; `2k + 1`; `4·3ⁿ` | all correct | none |
| 2.1, 2.2 Checks | dense subgroup of `ℓ²`; two points at distance `0` | quotient indiscrete, `D + K` meagre; diagonal not closed | correct | none |
| 3.1 half-plane Check | `1 + 2i` | `cosh d = t/4 + 2/t`, minimum `√2` at `t = 2√2`; `arsinh 1 = log(1 + √2)` | correct | C01 |
| 3.2 | `∂ℝ`; extended inequality with the infimum of `liminf` | `(+∞\|x)_0 = max(x, 0)`; same `δ` | correct | none |
| 6.2 Checks | coned-off graph of `ℤ²`; `{G}`; finite group | distance within `2` of the difference of second coordinates; hexagon for each `n ≠ 0`; dynamical form excludes both | correct | none |
| 7.1 | singletons in the set form; shift | closed `R`-neighbourhood of a point is the closed ball; `prop Sᵏ = \|k\|` | correct | none |

Headline theorems of the README (lines 17–33): word metric equals Cayley distance and change of
generators; base-point change, slim-to-Gromov and Gromov-to-slim; geometric actions on proper
spaces; convergence property implies convergence action, closed limit set, no loxodromic in a
parabolic stabiliser; finite generation of quasiconvex subgroups. All ten are stated; none is
forced through a stand-in. The fourteen definitions are each used by a stated theorem. No
declaration follows by one tactic or one library lemma, restates a definition or mirrors a Check.

## Verified sound

- Declarations read: 24 of 24 (14 definitions, 10 theorems), each compared with its elaborated
  type and its README statement; no binder is lost and no generality differs.
- README targets read: 20 of 20 (1.1–1.5, 2.1–2.2, 3.1–3.3, 4.1–4.3, 5.1–5.4, 6.1–6.2, 7.1), with
  the Conventions, the consumers table and the scope lists.
- Checks tested: 85 of 85 recomputed, with the Conventions' witnesses; all true, one worded
  loosely (C01).
- Library declarations: 52 Mathlib and 14 Tau Ceti names opened at the pins in the files the
  contracts give; all present except the generated name of N01. Read in full: `mulCayley`,
  `Group.Generators`, `wordLength`, `IsGeodesic`, `ProperlyDiscontinuousSMul`,
  `SubMulAction.ofStabilizer`, `properlyDiscontinuousSMul_iff_properSMul` (it asks for `T2Space X`
  and `CompactlyCoherentSpace (X × X)`, as the README says), `TauCeti.IsGeodesicSegment`
  (parametrised on `[0, 1]`, unconstrained outside), `TauCeti.IsGeodesicSpace`,
  `TauCeti.Group.conedOffCayleyGraph`, `TauCeti.PoincareDisc.radialGeodesic`, the two Fuchsian
  limit-set theorems.
- Locators verified in the text: 55 in DK18, 9 in Bow99, 9 in Bow12, 2 in BV25, 3 in SpW13, and
  the 22 theorem labels of the consumers table in the eleven research papers.
- Sibling citations checked: 11 rows above, all found.
- Policy: no pull-request number, process narrative, `lemma`, `set_option`, sorry'd data, machine
  path or line-numbered source locator in the README, the Lean file or the manifest; the pull
  request changes only the package folder.

## Not verifiable

- The generated instance name of N01: confirming it needs elaboration, which this pass does not
  run. The instance itself is in the cited file.
- DK18, Example 11.7 (in the manifest only) and the body of Bow12, Theorem 7.10: not opened; no
  statement of the README rests on their content beyond the citation.
- The numbering of the AMS print of DK18: the README and the manifest say that the authors' file
  is the version cited.
- "Metric properness is what the papers use" (2.2, line 341): checked only in Sta24, OP25 and
  MT26, which act on proper spaces, where the two notions agree.

## Copyright, licences and scope

Wording: I set the README beside the source at 14 places (the definitions of 1.2, 2.1, 2.2, 3.1,
5.1, 5.2, 6.1, 6.2 and 7.1; the routes of 2.1, 3.3 and 5.1; the docstrings of `IsCollapsing` and
`IsParabolicPoint`). No sentence is shared. The three clauses of the graph form in 6.2 stand in
the order of Bow12's Definition 2 and the second shares about nine words with it; it is a list of
hypotheses with one natural wording, and the first clause is recast through 6.1 and 3.1.

Arrangement: DK18's chapters run 5 (actions), 7 (finitely generated groups), 8 (coarse geometry),
9 (ends), 11 (hyperbolicity). The README's layers draw on 8, 7, 9 (Layer 1), 5 (Layer 2), 11.1–11.12
(Layer 3), 11.14–11.15 (Layer 4), and Layers 5–7 rest on Bow99, Bow12, BV25 and SpW13. Neither
the order nor the scope of a layer matches a run of chapters; inside Layer 3 the order
definition, boundary, comparison is not DK18's.

Reuse: no table, figure or list of exercises is taken over.

Source independence: 14 passages compared with 5 sources, none shared; largest share DK18, 67 of 139 source citations; contents compared with DK18: independent.

Research link: The definitions are those in which Linton 2025, Lafont–Ruffoni 2024, Tsouvalas 2026, Magee–Thomas 2026, Blayac–Viaggi 2025 and Špakula–Willett 2013 state their theorems (hyperbolic groups, quasiconvex subgroups, geometric actions, geometrically finite convergence actions, propagation); this rests on the README's consumers table and on the statements I opened in those sources.

## Source issues

- **Error** in DK18 at Example 8.6(1), printed page 254: the source says the floor map is coarse Lipschitz with multiplicative constant zero and additive constant one; it should be multiplicative constant one, additive constant one; affects nothing.
- **Misprint** in DK18 at Definition 8.9, equation (8.3), printed page 255: the source says the composite on the target is compared with the distance function of the target; it should be compared with the identity map of the target; affects nothing.
- **Misprint** in DK18 at Exercise 11.26, printed page 370: the source says the middle term of the minimum is the product of the first and third points; it should be the product of the second and third points; affects a stated result.
- **Misprint** in DK18 at Lemma 11.27, proof, printed page 370: the source says the distance to the side is at most the Gromov product minus twice the constant, and then minus three times; it should be plus in both places; affects nothing.
- **Gap** in DK18 at Lemma 11.28, proof, Part 1, printed page 370: the source says one of the two cases of Gromov's inequality may be assumed and concludes with twice the constant; it should treat the other case, which gives four times the constant; affects a stated result.
- **Misprint** in DK18 at Lemma 11.100, statement and proof, printed page 399: the source says the extended product is at least the minimum plus the constant; it should be the minimum minus the constant; affects a stated result.
- **Misprint** in BV25 at Definition 6.7, second item: the source says the conical point is called p but states the two limits for points named x and y; it should use p for the first limit and exclude p in the second; affects nothing.
- **Error** in Bow99 at §2, the paragraph defining the limit set: the source says a point is a limit point when some net of group elements carries another point to it; it should require the net to be wandering, since a constant net qualifies; affects nothing.

## For the human reviewers

- **Licence.** `IsGromovHyperbolicWith` has the short name of `Metric.IsGromovHyperbolicWith` in the PaperLib repository's `GromovHyperbolic.lean`, as InjectiveMetricSpacesAndTightSpans' README (open pull request) describes it; I did not open that repository. The statement here is the textbook definition.
- **Licence.** DK18 was read from the file on one author's university page; its numbering was not compared with the AMS print (`packages/CoarseGeometryOfGroupsDictionary/sources.toml`, `version_note`).
- **Scope.** The README says it proves no theorem of the cited papers (line 10); its ten stated theorems are textbook lemmas and exercises (DK18 Exercises 7.83 and 11.23, Lemmas 11.27–11.28; Bow99 Lemma 1.2).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f4c24d33e4c9c1776e8bb3955a7aac25f48181fc", "job": "RT-CoarseGeometryOfGroupsDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->

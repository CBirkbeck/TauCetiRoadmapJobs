<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34652#issuecomment-7720346681 -->
Red team round 1 pass a (claude) of f4c24d3

Verdict: needs_changes

**Source independence:** 15 passages compared with 5 sources (DK18, Bow99, Bow12, BV25, SpW13), none shared beyond what the mathematics forces; largest share DK18, 67 of 139 locators; contents compared with DK18: independent (Layer 2 draws on Ch. 5, Layer 1 on Chs. 2 and 7–9, Layers 3 and 4 split Ch. 11 with Chs. 3 and 4, Layers 5–7 rest on other sources; the order is forced by the needs lines 4.1 → 1.4, 3.1; 5.3 → 2.1; 6.2 → 3.1, 5.4).

**Research link:** The notions are those in which Blayac–Viaggi 2025 (Definition 6.7), Linton 2025, Lafont–Ruffoni 2024, Genevois–Tessera 2024, Llosa Isenrich–Py 2024 and Špakula–Willett 2013 state their theorems; this rests on the README's consumers' table and on those papers' statements, which I opened.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The docstring of `HasConvergenceProperty.isClosed_limitSet` says the limit set is the closure of the set of attracting points, which is false when the space has at most two points

   A reader of `packages/CoarseGeometryOfGroupsDictionary/Suggested.lean` is told, under the
   theorem's own hypotheses and with no further condition, that the limit set "is the closure of the
   set of points `b` for which some infinite subset of `G` is collapsing for a pair `(a, b)`" (the
   docstring of `HasConvergenceProperty.isClosed_limitSet`, line 198). An implementer who proves
   closedness through that identification proves something false.

   Take `Y` the discrete space with two points `p, q` and `G = ℤ` acting trivially. `Y` is compact
   Hausdorff and the action is by homeomorphisms. Every infinite `Φ ⊆ G` is collapsing for `(p, q)`:
   a compact `K` avoiding `p` lies in `{q}`, a compact `L` avoiding `q` lies in `{p}`, and
   `γK ∩ L = K ∩ L = ∅` for every `γ`. So `HasConvergenceProperty G Y` holds and the set of such `b`
   is `{p, q}`, with closure `Y`. But `limitSet G Y = ∅`: an orbit is one point and `𝓝[≠] x = ⊥` in a
   discrete space, so `AccPt x (𝓟 (MulAction.orbit G y))` never holds. The same happens on a
   one-point space (`a = b = p`, `K = L = ∅`). The theorem itself (closedness) is true there, and the
   README states the identification correctly: in the closed-limit-sets item of 5.1 (lines 722–725) it
   treats spaces with at most two points apart and claims the closure only "otherwise".

   Smallest repair: in the docstring, restrict the second clause as the README does, for example
   "…is closed: when `Y` has at least three points it is the closure of the set of points `b` …; with
   at most two points it is empty." On the two-point instance above this reads `∅ = ∅` and is true.

One finding (P2), one small correction, one format note. The finding is a false sentence in a
docstring of `Suggested.lean`; no stated theorem is affected.

## C01 — The sentence of 2.2 that "metric properness is what the papers use" is not what the cited papers say

In 2.2 (line 341) the README justifies replacing DK18's "properly discontinuous" by metric
properness with the words "metric properness is what the papers use". Of the papers the consumers'
table lists for 2.2, Sta24 defines a geometric action in its §1 as an isometric action that is
properly discontinuous and cocompact (Sta24 line 64), on locally compact CAT(0) spaces; that is the
DK18 wording, not the metric one. Nothing stated becomes false, because on proper spaces the two
agree (the README's own `isGeometricAction_iff`), but the reader is told the literature made a
choice it did not make. Would the author say instead that the papers work on proper spaces, where
the two notions agree (2.2), and that metric properness is the form that remains correct on spaces
that are not proper (DK18, Example 5.42)?

## N01 — The finite-graph instance is cited by a machine-generated name that occurs nowhere in the pinned sources

In 1.5 (line 258) and in the Mathlib contracts (line 1181) the README names
`SimpleGraph.instIsEmptyElemForallObjOppositeFinsetComponentComplFunctorEndOfFinite`. In the pinned
`Mathlib/Combinatorics/SimpleGraph/Ends/Properties.lean` the declaration is the anonymous
`instance [Finite V] : IsEmpty G.end`; a reader who searches the name finds nothing, and a
generated name changes with the next refactor. Citing it as "the instance `[Finite V] : IsEmpty
G.end` of that file" would be stable.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 (Dependencies of Layer 1; Scope) | GraphSymmetryAndCayleyGraphs 3.1 | yes, on main | yes: connectivity of `mulCayley S` iff `closure S = ⊤`, for every `S` | realised at the pin by `TauCeti.connected_mulCayley_iff` |
| 3.1 (tree Check) | ContinuumRandomTrees 1.3 | yes, on main | yes: `FourPointCondition`, its Gromov-product form with base point first, real trees satisfy it | Check only |
| 7.1 (Checks) | OperatorAlgebraDynamics D2.BoundedSequenceTranslation | yes, on main | yes: bandwidth at most `N` of operators on `ℓ²(ℤ, ℂ)` | compared, not consumed |
| 6.2 (Check) | FreeGroupsAndLimitGroups 4.7 | yes, on main | yes: the Bass–Serre tree of a graph of groups; the free product is its segment case | compared |
| 5.1 (Check; Scope) | FuchsianOrbifoldsPartII 0.1 | yes, on main | yes: limit set through orbits in the upper half-plane | compared |
| Scope | BallQuotientsAndComplexHyperbolicLattices 5.1, 5.2, 6.1 | yes, on main | yes: cocompact lattices, proper discontinuity, cusp points | compared |
| Scope | ArithmeticFuchsianGroups 2.2 | yes, on main | yes: `PGL₂(K)` on `ℙ¹(K)` as a convergence action | compared |
| Scope | TropicalAndBerkovichArithmetic 7.3 | yes, on main | yes: loxodromic transformations in Schottky groups | compared |
| Scope | GeometricTopology 7.2; TeichmullerGeometry 5.2 | yes, on main | yes: quasi-isometries used inline in both | compared |
| Scope | CATZeroSpaces | yes, on main | yes: CAT(0) metric theory; it excludes the boundary at infinity | not consumed |
| Scope | InjectiveMetricSpacesAndTightSpans, Conventions and 4.5 | yes, at its open head | yes: `IsFourPointHyperbolic δ X` with `+ δ`; its text gives `δ = 2δ'` against the Gromov-product form | comparison only; neither supplies the other |

Dependency check, output in full: `depcheck: 27 roadmaps, 113 edges, 0 problem(s)`. No UPWARD or
CYCLE line. `additions.json` is `{"additions": []}`; the README has no gap and no "must provide".

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `dist_mulCayley_eq_wordLength` (1.4) | trivial `G`, `ι` empty; `g = h`; generator equal to `1`; free group, `g = a`, `h = ab` | `0 = 0`; `0 = 0`; letter `1` gives no edge and no geodesic letter; `dist = 1 = |a⁻¹·ab|`, `|ab·a⁻¹| = 3` | true; left convention confirmed against `dist_eq_norm_inv_mul` (`‖a⁻¹ * b‖`) | none |
| `wordLength_le_iSup_mul_wordLength` (1.4) | `ι` empty; `P` all of `ℤ` (infinite), `Q = {1}`; `ℤ`, `P = {1}`, `Q = {2, 3}` | `⨆ = 0`, `G` trivial, `0 ≤ 0`; no bound (`|n|_Q = |n|`, `|n|_P = 1`), so `Finite ι` needed; `M = 2`, `|n|_Q ≤ 2|n|` | true | none |
| QI constants (Conventions, 1.2) | `ℤ ⊂ ℝ`; QI ⇒ embedding; embedding with `D`-dense image ⇒ QI | `(1, 2·½ + 0) = (1, 1)`; lower bound `L⁻¹d − 3C/L`; `d(f̄y, f̄y′) ≤ L d + L(2D + C)`, `d(f̄fx, x) ≤ L(D + C)` | true | none |
| quasi-geodesic Checks (1.3) | `t + sin t`; floor extension | `2h − 2 sin h ~ h³/3`; lower bound `L⁻¹|s − t| − C − L⁻¹ ≥ … − C − L` | true | none |
| ends (1.5) | free group, ball of radius `n` | sphere of radius `n + 1` has `4·3ⁿ` points | true | none |
| `isGeometricAction_iff` (2.2) | empty `X`; infinite `G` on a point; two points at distance `0` | left false, right true without `Nonempty`; both false; both true | true with `[Nonempty X]` in scope | none |
| third equivalence of 2.2 | isometric action, compact `K` | `d(g_m⁻¹g_n k, k) = d(g_n k, g_m k) → 0` | true | none |
| dense subgroup of `ℓ²(ℕ)` Check (2.1) | saturated open sets | `U + D = ℓ²`; `D + K` meagre | true | none |
| four-point form (3.1) | expansion at `w`; square of side `n` | `d(x,z) + d(y,w) ≤ max(…) + 2δ`; `2√2 n` against `2n` | true | none |
| `isGromovHyperbolicWith_two_mul_of_basepoint` | case split on the smallest of four products | each of four subcases gives `≥ min(S₁, S₂) − 2δ` | true | none |
| `isGromovHyperbolicWith_three_mul` | `δ < 0` on one point; empty `X` | Rips `(−1)` holds (closure), Gromov `(−3)` reads `3 ≤ 0`; vacuous | true with `0 ≤ δ` | none |
| `isRipsHyperbolicWith_four_mul` | both cases of the minimum in the route | case `(z|y)_q ≤ 2δ`: `d(q,z) ≤ 4δ`; case `(x|z)_q ≤ 2δ`: `d(q,z) ≤ 4δ + (D − b − a) ≤ 4δ` | true; `2δ` not obtained | none |
| ideal triangle Check (3.1) | `1 + 2i` | `cosh d = t/4 + 2/t`, minimum `√2`; inversion `y ↦ 4/y` gives `arsinh(y/2)` | true | none |
| curvature convention | `TauCeti.PoincareDisc.isometry_radialGeodesic` | `d(0, u·tanh t) = |t|`, so `d(0, r) = artanh r` | true | none |
| extended product and topology (3.2) | `ℝ`, base `0`; asymptotic rays | `(+∞|x)₀ = max(x, 0)`; `d(ρ₁t, ρ₂t) ≤ 2D + d(ρ₁0, ρ₂0)` | true | none |
| `IsQuasiconvex.exists_prod_eq` (4.2) | `h = 1`; `K < 0`; `2ℤ ≤ ℤ`; infinite `P` | empty list; hypothesis unsatisfiable; `T = {0, ±2}`, `|2m|_T = |m|`; no finiteness used | true | none |
| quasiconvexity Checks (4.2) | diagonal of `ℤ²` for `{x, y, xy}` | coordinate sum `2n` over `n` letters forces every letter `xy` | true | none |
| `HasConvergenceProperty.isConvergenceAction` (5.1) | `|Y| ≤ 2`; infinite kernel on `|Y| ≥ 3` | no triples; `K = L = {c}`, `c ∉ {a, b}` refutes collapsing | true | none |
| `HasConvergenceProperty.isClosed_limitSet` (5.1) | both inclusions for `|Y| ≥ 3`; `ℤ` trivial on two points | proof checked; `A = Y`, `Λ = ∅` | theorem true; docstring false | R01 |
| disc-twist Check (5.1) | radius rational and irrational | finite orbits; dense orbits in the circle | true | none |
| `IsParabolicPoint.not_isLoxodromic` (5.3) | loxodromic `g ∈ G_p` | powers fix `q ≠ p`, `{q}` compact in `Y ∖ {p}` | true (infiniteness of `G_p` not used) | none |
| malnormal Check (5.3) | `G` free on `a, t`, `Y = G/⟨a⟩` | at most `|K||L|` elements; `Y ∖ {tp}` compact and invariant | true | none |
| conical Checks (5.2, 5.4) | `2ⁿx`; translations; free group on its boundary | `a = 0`, `b = ∞`; no sequence; `w_n⁻¹ ≠ w_(n+1)` | true | none |
| graph form (6.2) | coned-off `ℤ²` over `ℤ × 0`; one vertex; dynamical `{G}` | circuit of length `6` for each `n ≠ 0`; `𝒫 = {G}`; second point neither conical nor parabolic | true | none |
| propagation (7.1) | shift; rank-one projection; set form on singletons | `prop Sᵏ = |k|`; all coefficients nonzero; closed ball | true; `T_yx = e_yy T e_xx` agrees with SpW13's `T_xy = e_xx T e_yy` | none |

## Headline theorems and padding

Headlines of the README (Summary, lines 17–33): Cayley distance equals word length; change of
finite generators; one base point suffices; slim ⇒ `3δ`; Gromov ⇒ `4δ`-slim; geometric actions on
proper spaces; convergence property ⇒ convergence action; closed limit sets; no loxodromic in a
parabolic stabiliser; finite generation of quasiconvex subgroups. All ten are stated. No statable
headline is absent, and none is forced through a stand-in. One-tactic probe on the ten theorems:
none follows from a single tactic or library lemma, none restates a definition. Each of the
fourteen definitions has a real body and is used by a stated theorem. Each declaration carries
its hypotheses in its own signature (there is no `variable` line in the file), so no binder can be
lost to a section; each signature was compared with its README statement. I ran no Lean.

## Verified sound

- Declarations read: 24 of 24 (10 theorems, 14 definitions). Bold README targets and sections
  read: all 20 sections of Layers 1–7, with Conventions, consumers, scope and contracts.
- Library names: the 80 Mathlib and Tau Ceti names of the supplier contracts looked up at the pins
  in the files the README names; all present except the generated instance name (N01). Hypotheses
  checked where the README relies on them: `properlyDiscontinuousSMul_iff_properSMul`
  (`T2Space`, compactly generated `X × X`, `DiscreteTopology`, `ContinuousConstSMul`),
  `nonempty_ends_of_infinite` (vertex type in `Type`), `SubMulAction.ofStabilizer` (carrier
  `{a}ᶜ`), `mulCayley` (symmetrised right multiplication), `IsGeodesicSegment`, `IsGeodesicSpace`,
  `conedOffCayleyGraph`, `Subgroup.limitSet`.
- Duplication by object: no hyperbolicity, quasi-isometry, quasiconvexity, convergence-action or
  propagation predicate in the pinned Mathlib or Tau Ceti; no second owner on main or at the open
  heads searched (quasi-isometries, Gromov hyperbolicity, boundaries, geometric actions,
  convergence actions, relative hyperbolicity, propagation, ends, word metrics).
- Locators verified against the text: DK18 59 (every numbered item and section the README cites,
  each read at its statement), Bow99 7, Bow12 8, BV25 2, SpW13 3; the 22 labels of the consumers'
  table found in their papers (existence and subject only).
- Checks tested: all 85 read against their sections, every numerical or structural claim in them
  recomputed (the table above shows the ones with values); none false, none vacuous.
- Sibling citations checked: 15 sections in 12 roadmaps (table above).
- Policy: no `set_option`, `lemma`, `#eval`, pull-request number, machine path or gap in either
  file; the pull request changes only the package folder and its reports.

## Not verifiable

- Elaboration: no Lean was run in this pass; the types were read from the file itself.
- The generated name of the anonymous instance (N01) cannot be confirmed without Lean.
- DK18, Bow99 and Bow12 were read in the authors' files; their numbering was not compared with the
  printed editions (the manifest says so).
- Whether DK18's Lemma 11.28 holds with `2δ` was not decided; only that its proof yields `4δ`.
- Ownership against open pull requests was checked through the search over the open heads, not by
  reading each of them.

## Source issues

- **Misprint** in DK18 at Example 8.6(1), printed page 254: the source says the floor map is coarse Lipschitz with constants (0, 1); it should be (1, 1); affects nothing.
- **Misprint** in DK18 at Definition 8.9, equation (8.3), printed page 255: the source compares the composite on Y with the distance function of Y; it should be the identity map of Y; affects nothing.
- **Misprint** in DK18 at Definition 11.2, printed page 363: the source says a geodesic hyperbolic space is called δ-hyperbolic; it should be a geodesic metric space; affects nothing.
- **Misprint** in DK18 at Exercise 11.26, printed page 370: the source has the product of x and z as the middle term of the minimum; it should be the product of y and z; affects a stated result.
- **Misprint** in DK18 at Lemma 11.27, proof, printed page 370: the source bounds the distance to the side by the Gromov product minus 2δ, then minus 3δ; it should be plus 2δ and plus 3δ; affects nothing.
- **Gap** in DK18 at Lemma 11.28, printed pages 370–371: the source says 2δ-thin triangles, treating one case of the minimum in Gromov's inequality as no loss of generality; it should treat both cases, which gives 4δ; affects a stated result.
- **Misprint** in DK18 at Lemma 11.100, printed page 399: the source says the extended product is at least the minimum plus δ; it should be the minimum minus δ; affects a stated result.
- **Misprint** in BV25 at Definition 6.7, the conical clause: the source names the point p but states the two limits for x and for every y other than x; it should use p throughout; affects nothing.

Source independence: 15 passages compared with 5 sources (DK18, Bow99, Bow12, BV25, SpW13), none shared beyond what the mathematics forces; largest share DK18, 67 of 139 locators; contents compared with DK18: independent (Layer 2 draws on Ch. 5, Layer 1 on Chs. 2 and 7–9, Layers 3 and 4 split Ch. 11 with Chs. 3 and 4, Layers 5–7 rest on other sources; the order is forced by the needs lines 4.1 → 1.4, 3.1; 5.3 → 2.1; 6.2 → 3.1, 5.4).

Research link: The notions are those in which Blayac–Viaggi 2025 (Definition 6.7), Linton 2025, Lafont–Ruffoni 2024, Genevois–Tessera 2024, Llosa Isenrich–Py 2024 and Špakula–Willett 2013 state their theorems; this rests on the README's consumers' table and on those papers' statements, which I opened.

## Questions for the author

- The limit set of 5.1 is defined by `AccPt`; Bow99, §2, restates it as a net `γ_n y → x` with
  `y ≠ x`. For convergence actions on at least three points the two appear to agree, but I did not
  prove it. Is the agreement worth a sentence, since the definition is attributed to Bow99?

## For the human reviewers

- **Licence.** `IsGromovHyperbolicWith` has the name of `Metric.IsGromovHyperbolicWith` in google-deepmind/formal-papers (`GromovHyperbolic.lean`, Apache-2.0), as the open roadmap InjectiveMetricSpacesAndTightSpans reports; I did not open that repository, so binders and statement were not compared.
- **Scope.** The roadmap is a dictionary: its ten headline statements are textbook lemmas and exercises (DK18, Exercises 7.83 and 11.23, Lemmas 11.27 and 11.28; Bow99, Lemma 1.2), not research theorems. Its sources are published.
- **Licence.** DK18, Bow99 and Bow12 were read on their authors' pages; numbering was not compared with the AMS, de Gruyter and IJAC editions (`sources.toml`, version notes).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f4c24d33e4c9c1776e8bb3955a7aac25f48181fc", "job": "RT-CoarseGeometryOfGroupsDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->

# PKG-CoarseGeometryOfGroupsDictionary

Package of the accepted design (REV-DESIGN-CoarseGeometryOfGroupsDictionary~2, accepted, 0
findings, notes C01, C02, N01, N02). Files written: `packages/CoarseGeometryOfGroupsDictionary/README.md`,
`Suggested.lean`, `metadata.toml` (`topic = "math.GR"`, as FreeGroupsAndLimitGroups on main),
`additions.json` (`{"additions": []}`: the plan has `gaps: []`, and no statement was found missing
at this stage), `sources.toml` (two locators and one version note). `design/plan.json` is unchanged.

The README is the design's text, in the same order (overview, Conventions, Layers 1–7, Downstream
consumers, Scope and ownership, Exact supplier contracts, References), with the review's notes
applied, the corrections below, the Lean names of `Suggested.lean` placed at the items they state,
and five Checks added. All 20 targets, every Check and every worked example of the design stay;
the layer and section ids (1.1–1.5, 2.1–2.2, 3.1–3.3, 4.1–4.3, 5.1–5.4, 6.1–6.2, 7.1) are those
the planned higher Teichmüller dictionary cites.

## Headline theorems

Listed before writing the Lean file. All are statable at the pins and all are stated; none is
named in the docstring as not statable.

| README | headline | Lean name | status |
|---|---|---|---|
| 1.4 | Cayley-graph distance from `g` to `h` equals `\|g⁻¹h\|_P`, every generating family | `dist_mulCayley_eq_wordLength` | stated |
| 1.4 | `P` finite, `Q` any: `\|g\|_Q ≤ (max_i \|P_i\|_Q)·\|g\|_P` | `wordLength_le_iSup_mul_wordLength` | stated |
| 2.2 | nonempty proper pseudometric space, isometric action: geometric ⇔ properly discontinuous and cocompact | `isGeometricAction_iff` | stated |
| 3.1 | Gromov's inequality with `δ` at one base point ⇒ `2δ`-hyperbolic | `isGromovHyperbolicWith_two_mul_of_basepoint` | stated |
| 3.3 | geodesic space, `δ ≥ 0`, Rips `δ` ⇒ Gromov `3δ` | `isGromovHyperbolicWith_three_mul` | stated |
| 3.3 | Gromov `δ` ⇒ Rips `4δ` (any pseudometric space) | `isRipsHyperbolicWith_four_mul` | stated |
| 4.2 | `K`-quasiconvex `H`: each `h ∈ H` is a product of at most `\|h\|_P` elements of `H` of length `≤ 2K + 1` | `IsQuasiconvex.exists_prod_eq` | stated |
| 5.1 | compact Hausdorff, convergence property ⇒ convergence action (Bow99, Lemma 1.2) | `HasConvergenceProperty.isConvergenceAction` | stated |
| 5.1 | compact Hausdorff, convergence property ⇒ limit set closed | `HasConvergenceProperty.isClosed_limitSet` | stated |
| 5.3 | BV25-parabolic point ⇒ its stabiliser has no loxodromic element | `IsParabolicPoint.not_isLoxodromic` | stated |

Definitions kept, each with a real body and each used by a headline: `IsCocompactAction`,
`IsCoboundedAction`, `IsMetricallyProperAction`, `IsGeometricAction`, `IsGromovHyperbolicWith`,
`IsRipsHyperbolicWith`, `IsQuasiconvex`, `distinctTriples` (a `SubMulAction G (Fin 3 → Y)`),
`IsConvergenceAction`, `IsCollapsing`, `HasConvergenceProperty`, `limitSet`, `IsLoxodromic`,
`stabilizerCompl` (a `SubMulAction` of the stabiliser on `{p}ᶜ`), `IsParabolicPoint`. Layers 6
and 7 have no headline: their items (fine graphs, the forms of relative hyperbolicity, propagation)
are definitions with elementary API and stay README targets. The word metric needs no type synonym
in the Lean file, because no headline is stated on `(G, d_P)`.

## Review notes applied

### C01 (small correction) — applied

6.2: the two API bullets now read "In the graph form, if `G` is hyperbolic (4.1), it is hyperbolic
relative to `∅`" and "In the graph form, an infinite group is hyperbolic relative to `{G}`". New
Check: the dynamical form excludes finite groups relative to `∅` (no conical point on three or more
points, no bounded parabolic point without an infinite stabiliser) and every group relative to
`{G}` (a second point is neither bounded parabolic nor conical; argument written out), with Bow12,
§6, the remark after the definition of geometrical finiteness that the space is perfect (Bow12
line 1563). Recomputed in the table below. The Bow12 manifest locator names that remark.

### C02 (small correction) — applied

1.1: "(DK18, Definition 8.9, where `dist(f, g)` is …)" → "(DK18, §2.1, where the distance
`dist(f, g)` between two maps is the supremum of these distances, and Exercise 8.11(4), where close
maps are maps at finite distance)". Witness: DK18 lines 1878–1882, §2.1 "General metric spaces"
(printed p. 23); Exercise 8.11(4) at line 12119. DK18 manifest locator gains "the distance between
two maps (§2.1)"; its version note gains the slip in equation (8.3) of Definition 8.9 the review
recorded.

### N01 (format note) — not applied

A source stating, as a result, that quasiconvexity in a hyperbolic group does not depend on the
generating family would be Bridson–Haefliger, III.Γ; no legal copy of that book is held and the
manifest has no entry for it, so its numbering cannot be checked. Nothing rests on the statement
(it stays under "Cited, not proved here" with the derivation from DK18, Theorem 11.40, as in the
proof of Theorem 11.49, both verified by the review), so no text was requested.

### N02 (format note) — applied

3.3 route: "If `d(q, y) > d(x, y)`, the hypothesis already gives `d(x, q) < 2δ`, and `x` itself is
the point of the geodesic sought." The route also says now how the lemma is applied to a side:
Gromov's inequality at `q` with `(x|y)_q = 0` gives `(x|z)_q ≤ δ` or `(z|y)_q ≤ δ`.

## Corrections made at the package stage

- **3.3, first statement: `δ ≥ 0` added.** As designed ("Rips `δ` ⇒ `3δ`") it is false for
  `δ < 0`: on a one-point space every geodesic segment is constant and `Metric.cthickening δ` of a
  set is its closure for `δ < 0`, so the space is Rips `(−1)`-hyperbolic, while Gromov's inequality
  with `−3` fails at `x = y = z = w` (`0 + 3 ≤ 0`). Hypothesis added in the summary, 3.3 and the
  Lean statement; negative-control Check added.
- **3.3, second statement: no geodesic-space hypothesis.** The route uses only the given triangle
  (the point `z` with `d(z, y) = d(q, y)` is found on the given segment), so the statement holds in
  every pseudometric space; the README and Lean say so. "Hence they agree for geodesic spaces"
  stays.
- **1.4, change of generators: only `P` finite.** `|g|_Q ≤ M·|g|_P` with `M = max_i |P_i|_Q` needs
  `P` finite and nothing of `Q`; bi-Lipschitz equivalence uses it both ways for two finite families.
  Negative-control Check: for the family of all elements of `ℤ`, `|n|_P = 1` while `|n|_{1} = |n|`.
- **2.2, "geometric" includes "isometric" in the predicate.** The design defined it in the setting
  "let `G` act by isometries"; a Lean predicate on an arbitrary action would call non-isometric
  actions geometric, so `IsGeometricAction` has the isometric clause (DK18, Definition 5.68 has it
  too) and 2.2 now opens "Let a group `G` act on a pseudometric space `X`" with the clause in the
  definition. The equivalence of metric properness and proper discontinuity on proper spaces is
  noted to hold for every action. "Proper metric space" → "proper pseudometric space" in 2.1, 2.2
  (Conventions: spaces are pseudometric; the arguments do not use separation).
- **5.3: setting relaxed from Hausdorff to topological `Y`.** Neither form of parabolicity nor the
  implication between them uses a separation axiom (`{q}` is compact in every space); the
  compact-Hausdorff hypothesis stays where it is used (bounded parabolic = cocompact).
- **4.2: `K` real, `P` any family.** The definition and finite-generation statement hold for any
  family; the README notes that no subgroup is `K`-quasiconvex for `K < 0` (the empty prefix of the
  empty geodesic word for `1`) and that finiteness of `P` is what makes `T` finite (1.4).
- **5.2: needs line** `Function.fixedPoints` → `MulAction.fixedBy` (the declaration the Lean uses).
- **Checks added:** 1.4 left/right witness (`a` and `ab` in the free group: distance `1 = |a⁻¹·ab|`,
  `|ab·a⁻¹| = 3`); 1.4 family of all elements (distance `1` off the diagonal, DK18 Example 5.42);
  1.4 finiteness of `P` (above); 3.3 `δ ≥ 0` (above); 4.2 `2ℤ ≤ ℤ` (`1`- but not `0`-quasiconvex,
  `T = {0, ±2}`, `m ≤ 2m ≤ 3m`); 5.1 triples versus points (translations of `OnePoint ℝ` fix `∞`);
  5.2 order clause (`x ↦ −x` fixes exactly `0, ∞`, order `2`); 6.2 (C01).
- **Overview:** headline bullets now carry the hypotheses the layers state (`δ ≥ 0`, nonempty,
  compact Hausdorff), the closed limit set and quasiconvex finite generation; 497 words, no Lean
  identifiers, no locators.
- **Downstream consumers:** 1.2 added to the higher Teichmüller list (its design cites
  CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 2.1, 2.2, 3.1, 3.2, 4.1, 4.3 and the Conventions,
  read on the board branch of that design).

## What the README could not support

Nothing. No notion was moved down from a later roadmap.

## Duplication sweep

By object, at the pins and in the roadmaps:

- Pinned Mathlib (`9a422c5`) and Tau Ceti (`f98bd9c`): searched for quasi-isometries, coarse
  Lipschitz maps, Gromov hyperbolicity (`GromovHyperbolic`, `δ-hyperbolic`), Rips/slim triangles,
  cocompact/cobounded/metrically proper actions (as action notions; `Filter.cocompact` and
  `Filter.cobounded` hits are filters), convergence groups, loxodromic elements, quasiconvex
  subgroups (`Quasiconvex.lean` hits are convex analysis), propagation. None present. The
  Cayley-graph comparison is still Mathlib's TODO (`Mathlib/Geometry/Group/WordMetric.lean`, the
  TODO section); Tau Ceti has no `wordLength` result.
- Main (checked at `b43d2a3`; the resolver ran against `50b511e`) and the open roadmap heads, with
  `roadmaps grep -i --readme-only` for quasi-isometr, Gromov hyperbolic, convergence group/action/
  property, quasiconvex subgroup, relatively hyperbolic, finite propagation, metrically proper,
  geometrically finite, word metric, slim triangle, loxodromic, bounded parabolic, conical point:
  only incidental uses. New since the design: the convergence action of `PGL₂(K)` on `ℙ¹(K)` used
  inline in ArithmeticFuchsianGroups 2.2 and loxodromic Möbius transformations in
  TropicalAndBerkovichArithmetic 7.3, both on main, both special cases; added to "Compared, not
  consumed". InjectiveMetricSpacesAndTightSpans (open) still owns only its four-point predicate
  `IsFourPointHyperbolic δ X` (Conventions, 4.5), with the Gromov-product form at half its constant,
  as the Scope paragraph says.
- Board packages: HigherTeichmullerTheoryDictionary (consumer) and
  PolyhedralAndCubicalComplexesDictionary (triage: "no edge") own nothing of Layers 1–7.

Removals: none. Nothing of this roadmap is stated by Mathlib, Tau Ceti or another roadmap.

Ownership against open work: the 28 open roadmap pull requests of `open-pull-requests.md` and the
heads the tools index (320) were searched as above; no second owner. No declaration of
`Suggested.lean` has the name of a declaration in a roadmap I can read (all live in
`TauCetiRoadmap.CoarseGeometryOfGroupsDictionary`). The review's human note on the public
libraries outside the pins that define Gromov hyperbolicity (named in InjectiveMetricSpacesAndTightSpans'
Scope) was not followed up: they are not pinned dependencies and were not opened.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope, compared | ArithmeticFuchsianGroups 2.2 | yes, on main (### 2.2 Dense-commensurator arithmeticity) | yes: `PGL₂(K)` acts on `ℙ¹(K)` as a convergence action, proper on distinct triples | comparison only |
| Scope, compared | TropicalAndBerkovichArithmetic 7.3 | yes, on main (### 7.3 Schottky groups and fundamental domains) | yes: loxodromic transformations of Schottky groups | comparison only |
| 3.1 Check; Scope; From ContinuumRandomTrees | ContinuumRandomTrees 1.3 | yes, on main | yes: four-point condition with constant `0`, real trees | unchanged |
| Layer 1 Dependencies; Scope | GraphSymmetryAndCayleyGraphs 3.1 | yes, on main | yes: connectivity (`TauCeti.connected_mulCayley_iff`) | unchanged |
| 7.1 Check; Scope | OperatorAlgebraDynamics D2.BoundedSequenceTranslation | yes, on main | yes: bandwidth on `ℓ²(ℤ, ℂ)` | unchanged |
| 5.1 Check; Scope | FuchsianOrbifoldsPartII 0.1 | yes, on main | yes: limit set by orbit accumulation | unchanged |
| 6.2 Check; Scope | FreeGroupsAndLimitGroups 4.7 | yes, on main | yes: Bass–Serre tree | unchanged |
| Scope | InjectiveMetricSpacesAndTightSpans, Conventions and 4.5 | yes, at the head of its open pull request | yes: `IsFourPointHyperbolic δ X` with `+ δ` | comparison only, no supplier edge |

No `*Needs:*` line cites another roadmap; the suppliers are Mathlib and Tau Ceti.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.4 `dist_mulCayley_eq_wordLength` | trivial group with letter `1`; `ℤ/2` with `(1, s)`; free group `a`, `ab`; family of all elements | `0 = \|1\|`; loops excluded, `dist(1, s) = 1 = \|s\|`; `1 = \|b\|` vs `\|aba⁻¹\| = 3`; `1` off the diagonal | holds; right-multiplication convention pinned | two Checks |
| 1.4 `wordLength_le_iSup_mul_wordLength` | `P = {2, 3}`, `Q = {1}`; reverse; `ι` empty; `P` = all of `ℤ` | `M = 3`, `\|7\|_1 = 7 ≤ 9`; `M = 2`, `\|n\|_{2,3} ≤ 2\|n\|`; `G` trivial, `0 ≤ 0`; `⨆` unbounded (junk `0`), `\|n\|_1 ≤ 0` false | holds for finite `P` only | `Finite ι` only; Check |
| 1.4 Check `ℤ`, `{2, 3}` | `n = 1, 4, 5, 6, 7` | `2, 2, 2, 2, 3`; `\|n\|/3 ≤ \|n\|_{2,3} ≤ 2\|n\|` | agrees with the theorem's `M` | none |
| 2.1 `IsCocompactAction`, `IsCoboundedAction` | `ℤ` on `ℝ`; `X = ∅`; `D ⊂ ℓ²(ℕ)` | `K = [0, 1]`; `B = ∅` works; `D + K` meagre | agree with 2.1 Checks | none |
| 2.2 `IsMetricallyProperAction` vs PD | DK18 Ex. 5.42 (`{0,1}` metric, infinite `G`) | `B = G`: all `g`; compact sets finite | separates the two notions; space not proper (unit ball infinite discrete) | none |
| 2.2 `isGeometricAction_iff` | `ℤⁿ` on `ℝⁿ`; finite/infinite group on a point; `X = ∅`; `2ⁿx` on `ℝ` | both sides true; true/true, false/false (`{g : g·pt = pt} = G`); LHS false, RHS true (`K = ∅`); not isometric, not PD (`0` fixed) | holds with `Nonempty X`; isometric clause needed for `←` | `IsGeometricAction` carries isometric; Check extended |
| 3.1 `IsGromovHyperbolicWith` | `ℝ`, `x = 0, y = 2, z = 1, w = 3`; square of side `n` in `ℝ²`; base point first vs last | `(0\|1)_3 = 2 ≥ min(1, 1) = 1`; `2√2·n ≤ 2n + 2δ` forces `δ ≥ (√2 − 1)n`; `gromovProduct 0 1 2 = 1`, `gromovProduct 1 0 2 = 0` | as stated | none |
| 3.1 `isGromovHyperbolicWith_two_mul_of_basepoint` | `ℝ`, `p = 0`, `δ = 0`; `δ < 0` | `0`-hyperbolic; hypothesis false at `x = y = z = p` (`−δ ≤ 0`) | holds; vacuous for `δ < 0` | none |
| 3.1 `IsRipsHyperbolicWith` one-side form | rotation `(y, z, x)`; reversal `t ↦ γ(1 − t)` | rotated triple is `(γ₂, γ₃, γ₁)`; reversed segment: `γ(1) = y`, `γ(0) = x`, distances `\|s − t\|·d(y, x)`, same image | covers all sides | sentence in 3.1 |
| 3.3 `isGromovHyperbolicWith_three_mul` | one-point space, `δ = −1`; `ℝ`, `δ = 0`; route | Rips `−1` holds (`cthickening` = closure), Gromov `−3` fails (`3 ≤ 0`); `0 ⇒ 0`; `min((x\|y)_w, (y\|z)_w) ≤ d(w, [x, z]) + δ ≤ (x\|z)_w + 3δ` | false without `δ ≥ 0` | `hδ : 0 ≤ δ`; Check |
| 3.3 `isRipsHyperbolicWith_four_mul` | case `(z\|y)_q ≤ 2δ` with `d(q, y) = d(z, y)`; case `(x\|z)_q ≤ 2δ`; `d(q, y) > d(x, y)`; empty `X` | `d(q, z) = 2(z\|y)_q ≤ 4δ`; `d(q, z) ≤ 4δ + d(x, y) − d(q, y) − d(q, x) ≤ 4δ`; `d(x, q) < 2δ`; vacuous | holds without geodesic-space hypothesis | N02 clause; hypothesis dropped |
| 3.3 Checks | triangle `(0,0), (2n,0), (n,n)`; equilateral side `1` | distances of `(n, 0)` to `y = x` and `x + y = 2n`: `n/√2`; `(x\|y)_p = ½`, height `√3/2` | agree | none |
| 3.1 ℍ² Check | `cosh d(1 + 2i, −1 + ti)` | `1 + (4 + (2 − t)²)/(4t) = t/4 + 2/t`, min `√2` at `t = 2√2`; `sinh` distances `2/y`, `y/2` equal at `y = 2` | `arsinh 1 = log(1 + √2)` | none |
| 4.2 `IsQuasiconvex` | `K < 0`; `⟨a⟩ ≤ F₂`; normal closure of `a`; diagonal of `ℤ²` | empty word, `k = 0`: `0 ≤ K` fails; prefixes `aᵏ` in `H`; exponent sum of `bⁿ` is `n`; `ℓ¹` distance `n`, with `xy` letters `0` | as stated | `K` real, note |
| 4.2 `IsQuasiconvex.exists_prod_eq` | `h = 1`; `2ℤ ≤ ℤ`, `K = 1`, `h = 6`; `⟨a⟩`, `K = 0`, `h = a³`; route | `[]`, `0 ≤ 0`; `2·3` in `3 ≤ 6` factors, each `\|2\| = 2 ≤ 3`; `a·a·a`; `d(h_(k−1), h_k) ≤ K + 1 + K`, `h_0 = 1` (distance `0 ≤ K`), `h_n = h` | holds | Check `2ℤ` |
| 5.1 `distinctTriples`, `IsConvergenceAction` | `\|Y\| ≤ 2`; finite `G`; translations of `OnePoint ℝ` | no triples, PD trivially; finite set of `g`; PD on triples but every element fixes `∞` | PD on triples ≠ PD on points | Check |
| 5.1 `isConvergenceAction` | ultrafilter on infinite collapsing `Ψ`; trivial infinite action on 3 points | two coordinates of `t` avoid `a`, so `s^i = s^j = b`; `K = L = {y}`, `y ∉ {a, b}`, all `γ`: no collapsing set, hypothesis false | holds; continuity not used | none |
| 5.1 `isClosed_limitSet` | `\|Y\| ≤ 2`; translations / dilations of `OnePoint ℝ`; twisted disc; case `y = a` | discrete, `Λ = ∅`; `{∞}`, `{0, ∞}`; `Λ` = irrational moduli, not closed (no convergence property); `Ψ⁻¹` collapses for `(b, a)`, `gΨ` for `(a, gb)` (needs `g⁻¹L` compact: continuity) | holds | none |
| 5.2 `IsLoxodromic` | `2ⁿx`; `x + 1`; `x ↦ −x` on `OnePoint ℝ` | fixed `{0, ∞}`, infinite order; fixed `{∞}`; fixed `{0, ∞}`, order `2` | order clause needed | Check |
| 5.3 `IsParabolicPoint.not_isLoxodromic` | translations, `p = ∞`; dilations, `p = 0` | `G_∞ = ℤ` PD on `ℝ`, no element has two fixed points; `G_0 = ℤ` fixes `∞ ∈ Y ∖ {0}`, `{∞}` met by all `2ⁿ`: not BV25-parabolic, contains a loxodromic | consistent; no separation axiom used | setting relaxed to topological `Y` |
| 6.2 forms (C01) | finite `G`, `∅`; infinite `G`, `{G}`; graph form | no conical point (constant subsequence), no infinite stabiliser; second point: stabiliser fixes `y ∈ Y ∖ {p}`, or `b = p` and constant subsequence sends `\|Y ∖ {y}\| ≥ 2` points to `p`; Cayley graph / one-vertex graph satisfy every clause | forms differ on these pairs | "in the graph form"; Check |
| 6.2 coned-off `ℤ²` Check | `n ≠ 0` | circuit `H, (0,0), (0,1), (0,1)+H, (n,1), (n,0), H`: six distinct vertices, each step an edge | infinitely many 6-cycles through one edge | none |

## Elaboration

`lake env lean` on `packages/CoarseGeometryOfGroupsDictionary/Suggested.lean`, run from the content
checkout: exactly 10 warnings `declaration uses 'sorry'` (one per theorem), no other message, no
error. `TauCeti.Topology.MetricSpace.Length` had its object file; nothing was built. The header was
taken from `#min_imports` on a copy importing all of Mathlib (it printed Cayley, Metric,
WordMetric, OrderOfElement, GromovProduct and the Tau Ceti module) plus five Mathlib modules the
statements visibly use (SubMulAction, ConstMulAction, IsometricSMul, ProperSpace, Thickening); the
file elaborates with that header. First line `module`, `public import`s, `@[expose] public section`.

`#check @name` pass: one scratch copy with `#check` for all 25 declarations (and `#print` of the
two `SubMulAction` definitions) elaborated once. Every binder the README states is in the elaborated
type (`[Finite ι]` on the change of generators, `[ProperSpace X] [Nonempty X] [IsIsometricSMul G X]`
on `isGeometricAction_iff`, `[IsGeodesicSpace X]` and `0 ≤ δ` on the `3δ` statement, compact `T2`
`ContinuousConstSMul` on both 5.1 statements); no section `variable` is used, so nothing was lost.
Nothing changed after the pass.

## Checks run

Dependency check (the brief's command, after the last README edit):

    depcheck: 26 roadmaps, 109 edges, 0 problem(s)

No UPWARD, CYCLE or moved line (the roadmap is now in the merge order, after
LengthSpacesAndPointedLimitsDictionary).

Full gate on a scratch copy (`README.md`, `Suggested.lean`, `metadata.toml`, `--supplier-gaps add`):

    gate CoarseGeometryOfGroupsDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL

`git=1` only, because the scratch copy is not a git repository.

- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.
  Library names it does not check were checked by hand at the pins: the new ones are
  `MulAction.fixedBy` (`GroupTheory/GroupAction/Defs.lean`, line 121), `MulAction.mem_stabilizer_iff`
  (same file, line 523), `SubMulAction` (`GroupTheory/GroupAction/SubMulAction.lean`, line 199),
  `orderOf`; `TauCeti.IsGeodesicSegment` (structure, `source`, `target`, `dist_eq` on `[0, 1]`) and
  `TauCeti.IsGeodesicSpace` (class) at `TauCeti/Topology/MetricSpace/Length.lean` lines 219 and
  392; `Metric.gromovProduct x y z = (dist x y + dist x z − dist y z)/2`, base point first.
- The worker's additions check (`additions.package_problems`) on the package: `[]`.
- `sources.toml` parses (16 sources). No text was fetched and none is requested; no
  `needs-references.toml` was written.

## Sources

Locators checked in the cached extractions this round: DK18 §2.1 (lines 1848, 1878–1882, printed
p. 23), Definition 8.9 and Exercise 8.11 (lines 12093–12126), Remark 11.128 (lines 18816–18830);
Bow12, the definition of geometrical finiteness and the remark after it (lines 1557–1563).
Manifest changes: DK18 locator "the distance between two maps (§2.1)" and version note (equation
(8.3) of Definition 8.9); Bow12 locator (the remark that the space is perfect).

## Untrusted text

The roadmap READMEs read (InjectiveMetricSpacesAndTightSpans at its head, ArithmeticFuchsianGroups,
TropicalAndBerkovichArithmetic, the board design of HigherTeichmullerTheoryDictionary), the review
and the source extractions contained no instruction addressed to the worker.

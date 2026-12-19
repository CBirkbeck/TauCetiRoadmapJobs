# Review of HyperbolicGroups (pull request #6802 at 1909a70)
**Verdict:** needs changes

**Summary.** Needs changes: four findings, none of them a false theorem. The definitions and comparisons of §§1.1, 2.2 and 4.1 are already stated and owned by CoarseGeometryOfGroupsDictionary on main, which this README never names, and most of the QuasiIsometries citations are of objects that roadmap on main also states; one sentence of the proof sketch of §5.2 is false (`a a⁻¹` in `ℤ`); and two headline statements that the module docstring calls not statable elaborate at the pins. Every stated theorem, constant and Check was recomputed and found correct. Three small corrections and two format notes, none blocking; four points are left to the human reviewers, among them a second open plan of the same theorems.

## R01 (P2) — The four-point condition, its distance form, the one-base-point statement, slim triangles with the two `3δ` comparisons, and the definition of a hyperbolic group are already stated and owned by CoarseGeometryOfGroupsDictionary on main

An implementer would find two owners of the same predicates, with two different bodies for slim triangles, and the README gives no way to tell which is the project's. `TauCetiRoadmap/CoarseGeometryOfGroupsDictionary/README.md` on main states, in its §3.1, `IsHyperbolicWith X δ` with the same body, the four-point form, `isHyperbolicWith_two_mul_of_basepoint`, monotonicity, subspaces, isometries, `δ ≥ 0` on a nonempty space, and that a bounded space is hyperbolic; in its §3.3 both comparisons with the constant `3δ` and the inequality `(x|y)_p ≤ d(p, [x, y]) ≤ (x|y)_p + 2δ`; in its §4.1 hyperbolic groups through the word metric of a finite generating set. Its Scope and ownership (line 1260 onwards) says of exactly these sections of this roadmap that "those objects are owned here", object by object (lines 1273–1277). This README, in §1.1 (lines 85–106), §2.2 (lines 189–198) and §4.1 (lines 312–314), states them again as its own targets, lists them under "Owned here" (line 559), and does not mention the Dictionary anywhere. A roadmap on main is earlier than an open one, so the citation goes from here to there.

The smallest change: in §§1.1, 2.2 and 4.1 cite CoarseGeometryOfGroupsDictionary §§3.1, 3.3 and 4.1 for those items instead of listing them as targets, put the three sections on the `*Needs:*` lines that use them, name the Dictionary under Neighbours, in Scope and ownership and in the supplier contracts, and keep as targets here only what the Dictionary does not state: the transfer from a quasi-dense subspace with `δ + 6C`, the polygon bound, the examples of §1.2, independence of the generating family (which the Dictionary cites without proof), and everything from Layer 3 on. Say in Conventions how the two slim predicates relate: the Dictionary's uses the closed thickening, so the two agree for `δ ≥ 0` and differ for `δ < 0` on a one-point space (there Rips `(−1)`-hyperbolic, here not `(−1)`-slim). In `Suggested.lean` the definitions needed to state the later headlines can stay as restatements, as the file already does for QuasiIsometries; `isHyperbolicWith_iff_dist`, `isHyperbolicWith_two_mul_of_basepoint` and the two `3δ` theorems are then the Dictionary's statements and not this roadmap's.

## R02 (P2) — The needs lines cite QuasiIsometries, which is not on main, for objects that CoarseGeometryOfGroupsDictionary on main states

The schedule built from the `*Needs:*` lines hangs sixteen of the twenty-four cross-roadmap needs on a roadmap that is still a pull request, although the objects are available on main, and the section check cannot resolve them. Of the QuasiIsometries sections cited: §1.3 (quasi-isometric embeddings) and §1.4 (quasi-dense range, quasi-isometries) are the Dictionary's §1.2; §2.3 (quasi-geodesics) is its §1.3; §3.1 (the word metric as a metric space), §3.2 (the Cayley-graph distance, `dist_cayleySimpleGraph`), §3.3 (change of generators) and §5.1 (quasi-isometric groups) are its §1.4; §4.1 (metrically proper and cobounded actions) is its §§2.1 and 2.2. The Dictionary's own scope paragraph (lines 1264–1272) makes the same identifications. Only QuasiIsometries §4.3 (the Milnor–Schwarz lemma), §5.2 (finite index and finite kernels) and §5.3 (`ℤⁿ` and Euclidean space) have no owner on main.

The smallest change: on the needs lines of §§1.1, 1.2, 2.1, 3.1, 3.2, 4.1, 4.2, 4.3, 4.4, 5.2, 6.1 and 6.2, and in the Dependencies paragraphs and the supplier contracts, replace those citations by `CoarseGeometryOfGroupsDictionary §§1.2, 1.3, 1.4, 2.1, 2.2` as each is used, and keep `QuasiIsometries §§4.3, 5.2, 5.3`. The Dictionary's constants are `L ≥ 1`, `C ≥ 0` with the lower bound `L⁻¹·d − C`; one sentence in Conventions that the form used here (`dist x x' ≤ c * dist (f x) (f x') + c * b`) is the same condition for `c ≥ 1` keeps §§3.1 and 3.2 readable. The description then names the Dictionary as a supplier.

## R03 (P2) — In the proof sketch of §5.2, a word all of whose subwords of length at most `k` are geodesic does not trace a `k`-local geodesic

An implementer who follows the sketch applies §5.1 to a path that does not satisfy its hypothesis. In `ℤ` with the family `(1)` take the word `a a⁻¹` and `k = 1`: both subwords of length one are geodesic, but the path `c` on `[0, 2]` in the realization has `c(1/2) = c(3/2)`, while `|3/2 − 1/2| = 1 ≤ k`. Two real parameters at distance at most `k` can lie in a window of `k + 1` edges, not `k`. The sentence is at lines 440–441 ("traces a `k`-local geodesic in the realization of the Cayley graph"). The statement of §5.2 is unaffected, since it only asserts that some `k` exists.

The smallest change: write "traces a `(k − 1)`-local geodesic", and apply §5.1 with `k − 1 > 8 · 3 (δ + 3)`.

## R04 (P2) — The linear bound on area and the quasi-isometry invariance of hyperbolic groups are headline statements, are statable at the pins, and are absent from `Suggested.lean`

The acceptance test omits two of the results the Summary announces ("a word of length `n` representing the identity has area at most `n`"; "is invariant under quasi-isometry of groups"), and the module docstring (lines 28–35) says that each needs an object "that a hypothesis cannot stand for". Both elaborate against the pinned Mathlib with no new definition, in the style the file already uses for §3.2 and §4.2. Appended to a copy of the file, these two statements elaborate with `sorry` as the only warning:

```lean
theorem exists_presentation_area_le [Group.IsHyperbolic G] :
    ∃ (n : ℕ) (P : _root_.Group.Presentation G (Fin n)), P.rel.Finite ∧
      ∀ w ∈ P.lift.ker, ∃ l : List (FreeGroup (Fin n)), l.length ≤ FreeGroup.norm w ∧
        (∀ x ∈ l, x ∈ _root_.Group.conjugatesOfSet (P.rel ∪ Inv.inv '' P.rel)) ∧ l.prod = w := by
  sorry

theorem of_quasiIsometry {H κ : Type*} [Group H] [Finite ι] [Finite κ]
    (P : _root_.Group.Generators G ι) (Q : _root_.Group.Generators H κ) {c b : ℝ≥0} {C : ℝ}
    {f : G → H}
    (hf : ∀ g g' : G, (Q.wordLength ((f g)⁻¹ * f g') : ℝ) ≤ c * P.wordLength (g⁻¹ * g') + b ∧
      (P.wordLength (g⁻¹ * g') : ℝ) ≤ c * Q.wordLength ((f g)⁻¹ * f g') + c * b)
    (hC : ∀ h : H, ∃ g, (Q.wordLength ((f g)⁻¹ * h) : ℝ) ≤ C) [Group.IsHyperbolic G] :
    Group.IsHyperbolic H := by
  sorry
```

The smallest change: state the two (in these or better forms) and correct the docstring's list of what is not statable; the realization of a graph and the comparison with the Cayley graph remain rightly unstated.

## C01 — `metadata.toml` has no `core = true`

The roadmap is geometric group theory (`topic = "math.GR"`), which is core, and workers that choose a roadmap for themselves pass over one without the key. Add the line `core = true` after the topic.

## C02 — The bound `D ≤ δ * log₂ n + (c + b)` in the proof sketch of §3.1 is not what halving the chain gives

Halving a chain of `n` steps takes `⌈log₂ n⌉` uses of slimness and ends within half a step of a chain point, so the argument gives `D ≤ δ * ⌈log₂ n⌉ + (c + b) / 2`, which exceeds the printed bound when `n` is not a power of two and `δ > (c + b) / 2` (for `n = 3`: `2δ + (c + b)/2` against `1.585 δ + (c + b)`). The existence of `R` is unaffected. Write the bound with `⌈log₂ n⌉`, or as `δ * (log₂ n + 1) + (c + b)`.

## C03 — §2.2 asks for a geodesic space in the direction where `Suggested.lean` rightly has none

The list of §2.2 opens "Prove, for a geodesic space `X`" (line 191), and `IsHyperbolicWith.hasSlimTrianglesWith` is in it; the Lean statement has no `[TauCeti.IsGeodesicSpace X]`, and none is needed: with `q` on the side from `x` to `y` at distance `(p|y)_x` from `x`, the distance form gives `dist p q ≤ (x|y)_p + 2δ` in any pseudometric space. Say in the bullet that this direction holds in every pseudometric space, as the first bullet already does for its first inequality.

## N01 — Three names in code font are declared nowhere

`IsHyperbolicWith.of_isometry` and `isHyperbolicWith_of_forall_dist_le` (§1.1) and `Group.IsHyperbolic.of_quasiIsometric` (§4.2) are neither in the pinned libraries nor in `Suggested.lean`; the Conventions explain the rule, but a reader who searches for them finds nothing. Write them in prose, or declare the third (see R04).

## N02 — Mathlib pull requests are cited by number in the Summary, the Conventions and the Lean docstring

The numbers go out of date when the pull requests merge or close. The Dictionary on main names the same work by the file it adds (`Topology/MetricSpace/Hyperbolic.lean`); the References entry can keep the links.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 distance form | expand at base `w` | `min(wx+wy−xy, wy+wz−yz) − 2δ ≤ wx+wz−xz` ⇔ `xz+wy ≤ max(xy+wz, yz+wx) + 2δ` | true | none (owned by Dictionary §3.1, R01) |
| 1.1 quasi-dense transfer | four points moved by `C` | each product changes by `≤ 3C`; total `6C` (distance form gives `4C`) | true, not sharp | none |
| 1.1 bounded space; `δ < 0`; empty | `w=x=y=z`; `∅` | products in `[0, k]`; `0 − δ ≤ 0` fails for `δ<0`; vacuous on `∅` | true | none |
| 1.1 Check, graph of `|x|` | `(±t, t)`, `(±2t, 2t)` | sums `2t`, `3√2 t ≈ 4.243t`, `2√5 t ≈ 4.472t`; gap `0.229 t` | not hyperbolic, as claimed | none |
| 1.2 Euclidean Check | `w=0, x=(t,0), y=(t,t), z=(0,t)` | `(x|y)_w = (y|z)_w = t/√2`, `(x|z)_w = (1−1/√2)t`; `δ ≥ (√2−1)t` | true | none |
| 1.2 cycle Check | `C_{4n}`, equally spaced | sums `4n`, `2n`, `2n` | true | none |
| 1.2 free groups | base point `1` | product = common prefix length; `ℓ(x,z) ≥ min(ℓ(x,y), ℓ(y,z))` | true | none |
| 2.1 realization Checks | `K₃`; infinite star; `ℤ`; one edge | midpoints `1/2+1/2 = 1`; `1/2 + 1 = 3/2` two ways; midpoints of star pairwise at `1` in ball | true | none |
| 2.2 `infDist ≤ (x|y)_p + 2δ` | point `m` within `δ` of both other sides | `px + py ≥ 2 pm + xy − 4δ` | true; DK18 Lemma 11.22 read | none |
| 2.2 slim ⇒ `3δ` | nearest point of `[x,z]` to `w` | `(x|y)_w ≤ d(w,[x,y]) ≤ d(w,[x,z]) + δ ≤ (x|z)_w + 3δ` | true; `δ<0` vacuous on nonempty `X` | none |
| 2.2 four-point ⇒ `3δ`-slim | `q ∈ [x,y]` with `xq = (p|y)_x` | `pq ≤ (x|y)_p + 2δ`, `(x|y)_p ≤ δ` since `(x|z)_p = 0` | true, no geodesic hypothesis | C03 |
| 2.2 Checks | right triangle `t`; `ℚ²` | midpoint `(t/2,t/2)` at `t/2`; no nonconstant geodesic in `ℚ²` | true | none |
| 2.3 `log 24` | `M`, `D` as in sketch | `M² ≤ num ≤ 3M²`; `D − log 2 ≤ d ≤ D + log 3`; quasi-ultrametric `K=2` ⇒ factor `4` (four cases on least of `A,A',B,B'`); `2δ = 2 log 24` | true | none |
| 2.3 Checks | `I, tI`; `I, t+I` | `log t = D`; `cosh d = 1 + t²/2`, `D = 2 log max(1,|t|)` | true | none |
| 3.1 Morse lemma | `c = 0`; `c < 1`; `t > t'`; `δ < 0`; `c=1,b=0` | `c=0` forces `t = t'`; `c<1`: `|s−s'| ≤ 2cb/(1−c²)`; empty image gives `hausdorffDist = 0`; `R = δ` for geodesics | true | C02 on the sketch |
| 3.1 spiral Check | QuasiIsometries §2.3 | speed `≤ √2`, `‖γs − γs'‖ ≥ |s−s'|` | `(√2, 0)`, as claimed | none |
| 3.2 embedding | `c = 0`; inclusion `ℝ ⊂ ℝ²` | `c=0` gives diameter `0`, `δ' = 0`; passes backwards only | true | none |
| 4.1 definition, independence | `ℤ` with `(2,3)`; trivial group | distances `2,2,2,1,1,1`; sums `4, 3, 2`; `δ ≥ 1/2`; `Fin 0` family generates `⊥ = ⊤` | true | definition owned by Dictionary §4.1 (R01) |
| 4.2 invariance, geometric actions | `D∞` on `ℝ`; route through §3.2 | word metric ↔ realization (isometry, `1/2`-dense) ↔ `X` by Milnor–Schwarz | true | R04 (first bullet statable) |
| 4.3 examples | `G × H`, `|g|=|h|=m`; `ℤ × ℤ/2`; `n = 0` | sums `4m`, `2m`, `2m`; `Fin 0 → ℤ` trivial | true | none |
| 4.4 groups on `ℍ` | `−I ∈ Γ`; `SL(2,ℤ)` | proper space: properly discontinuous ⇒ metrically proper; compact quotient ⇒ cobounded; kernel finite | true | none |
| 5.1 local geodesics | closed loop, `b−a < k` and `≥ k`; circle | `b−a<k`: geodesic, `b−a = 0`; `≥ k`: `k ≤ 2δ`, contradiction; circle `δ = L/4`, `k = L/2 = 2δ` | true | none |
| 5.2 locally geodesic words | free basis `k=2`; `ℤ²` commutator; `a a⁻¹`, `k=1` | reduced words; `aᵏbᵏa⁻ᵏb⁻ᵏ`; `c(1/2) = c(3/2)` | statement true; sketch sentence false | R03 |
| 5.3 Dehn presentations | `⟨a|a²⟩`; no relators; `ℤ²`; arbitrary conjugates in `IsDehn` | `w' = x v y`, `w w'⁻¹` one conjugate, norm drops; `|u v⁻¹| ≤ 2k−1`; `k² ≤ dehn(4k)` vs `≤ 4k` | true; `IsDehn` weaker than cyclic-conjugate form, bound still holds | R04 |
| 6.1 cyclic subgroups | `BS(1,2)` with `s⁻¹ a s = a²` | `s⁻ᵏ a sᵏ = a^(2^k)`, length `≤ 2k+1` | true, convention of DehnFunctions §5.4 | none |
| 6.2 centralizers | free group; Heisenberg; abelian subgroup | index = exponent over root; `ℤ² = ⟨x, z⟩`; `A ≤ C(g)` | true | none |
| headline: two definitions agree | as 2.2 | `3δ` each way | true | R01 |
| headline: Dehn's algorithm | as 5.2, 5.3 | area `≤ n` by induction on norm | true | R04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | QuasiIsometries §1.4 | yes, open head | yes (`QuasiDenseRange`) | Dictionary §1.2 on main (R02) |
| 1.2 | QuasiIsometries §3.1 | yes, open head | yes (`WithWordMetric`) | Dictionary §1.4 (R02) |
| 2.1 | QuasiIsometries §1.4 | yes | yes | Dictionary §1.2 (R02) |
| 3.1 | QuasiIsometries §2.3 | yes | yes, same two inequalities; spiral Check there | Dictionary §1.3 (R02) |
| 3.2 | QuasiIsometries §1.3 | yes | yes | Dictionary §1.2 (R02) |
| 3.2 | QuasiIsometries §2.3 | yes | yes | Dictionary §1.3 (R02) |
| 3.2 | QuasiIsometries §3.2 | yes | yes (`cayleySimpleGraph`, its distance) | Dictionary §1.4 (R02) |
| 4.1 | QuasiIsometries §§3.1–3.3 | yes | yes (change of generators) | Dictionary §1.4 (R02) |
| 4.2 | QuasiIsometries §4.1 | yes | yes (both classes, as in the Lean hypotheses) | Dictionary §§2.1, 2.2 (R02) |
| 4.2 | QuasiIsometries §4.3 | yes | yes (coarsely geodesic `X`, finite family) | no owner on main |
| 4.2 | QuasiIsometries §5.1 | yes | yes (`Group.QuasiIsometric`) | Dictionary §1.4 (R02) |
| 4.2 | QuasiIsometries §5.2 | yes | yes (finite index, finite kernel) | no owner on main |
| 4.3 | QuasiIsometries §3.1 | yes | yes | Dictionary §1.4 (R02) |
| 4.3 | QuasiIsometries §5.3 | yes | yes | no owner on main |
| 4.4 | QuasiIsometries §4.1 | yes | yes (proper space; compact orbit space ⇒ cobounded) | Dictionary §§2.1, 2.2 (R02) |
| 5.2 | QuasiIsometries §3.2 | yes | yes | Dictionary §1.4 (R02) |
| 5.3 | DehnFunctions §1.1 | yes, open head | yes (`symmRel`, `area`) | |
| 5.3 | DehnFunctions §1.2 | yes | yes (`dehn`) | |
| 5.3 | DehnFunctions §3.1 | yes | yes (`Group.IsDehnFunction`; linear ≃ `0`) | |
| 5.3 | DehnFunctions §3.2 | yes | yes (`presentationOfNormLE`) | |
| 5.3 | DehnFunctions §6.2 | yes | yes (same `ComputablePred` form) | |
| 6.1 | QuasiIsometries §1.3 | yes | yes | Dictionary §1.2 (R02) |
| 6.2 | QuasiIsometries §3.1 | yes | yes (finite balls) | Dictionary §1.4 (R02) |
| 4.4 (prose) | FuchsianOrbifolds §2.3 | yes, main | yes (Poincaré's polygon theorem) | not a need |

- Source locators checked against the text: 1 (DK18 Lemma 11.22, authors' file); 13 others could not be read.
- Library declarations opened at the pin: `Metric.gromovProduct`, `gromovProduct_eq`, `gromovProduct_nonneg` (`Mathlib/Topology/MetricSpace/GromovProduct.lean`); `Group.Generators.wordLength`, `IsGeodesic` (`Mathlib/Geometry/Group/WordMetric.lean`); `Group.Presentation` (`Mathlib/GroupTheory/Presentation.lean`); `UpperHalfPlane.cosh_dist`, `ProperSpace ℍ`, `IsIsometricSMul SL(2, ℝ) ℍ`; `ComputablePred`; `Group.IsVirtuallyCyclic`; `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSpace` (`TauCeti/Topology/MetricSpace/Length.lean`). No hyperbolicity, slim-triangle or quasi-geodesic declaration exists in either pinned library.
- Cross-roadmap citations resolved: 24 (table above); CoarseGeometryOfGroupsDictionary §§1.2–1.4, 2.1, 2.2, 3.1, 3.3, 4.1 read on main.
- Dependency check: `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: 24 lines `UNRESOLVED … no roadmap has that name`, 19 for QuasiIsometries and 5 for DehnFunctions; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (25 theorems); the 32 elaborated types were compared with the README (one difference, C03). One-tactic probe (`rfl`, `simp`, `infer_instance`, `grind`, `exact?`) closes none of the 25.
- Downstream use: `Group.IsHyperbolic` with independence of the family (GrowthOfGroups, AsymptoticDimension §4.3), 4 clauses: group → Mathlib; finite generating family → `Group.Generators`; word metric → `wordLength` (Dictionary §1.4); four-point condition → §1.1 / Dictionary §3.1.
- Downstream use: no subgroup `ℤ²` (ThompsonGroupF §4.5, RightAngledArtinGroups), 2 clauses: hyperbolic group → §4.1; injective homomorphism from `Multiplicative (ℤ × ℤ)` → Mathlib. Finite presentability (LamplighterGroups), 2 clauses: §4.1; `Group.IsFinitelyPresented` → Mathlib.

Overlap check: read QuasiIsometries, GromovHyperbolicGroups, DehnFunctions, EndsOfGroups, GrowthOfGroups, AsymptoticDimension, CoarseGeometryOfGroupsDictionary, ThompsonGroupF, PolyhedralAndCubicalComplexesDictionary. Four-point condition, slim triangles and their comparison, the definition of a hyperbolic group: CoarseGeometryOfGroupsDictionary (R01). Quasi-isometries, quasi-geodesics, word metrics, metrically proper and cobounded actions: CoarseGeometryOfGroupsDictionary (R02). Morse lemma, quasi-isometry invariance, independence of generators, local geodesics, Dehn presentations, word problem, cyclic subgroups and centralizers, `ℍ` with `log 24`: stated by both this roadmap and GromovHyperbolicGroups (open, its §§2.4, 3.2–3.4, 5.1–5.3, 6.1, 6.2, which claims them); this roadmap is the one in the merge order, and the owner is for the maintainers (below). Area and Dehn functions: DehnFunctions. Realization of a graph: here (the cube-complex dictionary builds no realization of a simple graph).

Source independence: 5 passages compared with 1 source (DK18: Definition 11.24, Lemmas 11.22 and 11.27, Theorems 11.40 and 11.45), none shared; largest share bridsonHaefliger99, 7 of 14 locators (clayMargalit17 has 6); contents not compared, neither text nor its table of contents could be read; by the README's own locators the layers do not run in either source's order (Layer 3 ↔ §9.4, §4.4 ↔ §9.3, Layer 6 ↔ §9.2).

Research link: The headline targets are Gromov's theory of hyperbolic groups (Gromov 1987); README consumers use them for rational growth series (GrowthOfGroups) and finite asymptotic dimension of hyperbolic groups (AsymptoticDimension §4.3 on main, citing Roe 2005). Rests on the README and on AsymptoticDimension on main.

Scope: mainstream mathematics — geometric group theory; headlines in Bridson–Haefliger (Springer, 1999), Druțu–Kapovich (AMS Colloquium Publications 63, 2018; DOI resolved to the AMS page, authors' file read), Clay–Margalit (Princeton University Press, 2017), Gromov (MSRI Publ. 8, Springer, 1987); the other venues are as the README gives them, their texts unreadable here.

## Not verifiable

- clayMargalit17 (Office Hour 9, Exercise 1, §§9.2, 9.3, 9.4, Theorem 9.2): no legal copy found by the sources service.
- bridsonHaefliger99 (I.1.9; III.H Definitions 1.1 and 1.20, Theorems 1.7 and 1.13, Proposition 1.22; III.Γ Sections 2 and 3): no legal copy found.
- gromov87: resolves only to a paywalled page.
- Ownership against GromovHyperbolicGroups was read at its open head; which of the two keeps the shared theorems is not decided here.

Automatic checks set aside as false positives: the section check's lines "no roadmap has that name" for DehnFunctions §§1.1, 1.2, 3.1, 3.2, 6.2 and QuasiIsometries §§4.3, 5.2, 5.3, which exist in the two open supplier pull requests the description names (the other QuasiIsometries lines are R02).

## Source issues

- none

## For the human reviewers

- GromovHyperbolicGroups (open pull request #7168) states the Morse lemma, quasi-isometry invariance, local geodesics, Dehn presentations, the word problem and centralizers again (its §§3.2–3.4, 5.1–5.3, 6.1, 6.2) and claims ownership; one of the two must cite the other.
- Licence: `Suggested.lean` takes the definitions and names of Mathlib pull requests 43723 and 44339, and the README names `lean-coarse-geometry` (D. Kaysin) for §§2.2 and 3.1; neither is a pinned library.
- §2.3: the constant `Real.log 24` and its proof come from no source (the description says so); the computation was redone by hand in this review and holds.
- Not tested: the tables of contents of Bridson–Haefliger (largest share of locators) and of *Office Hours* could not be read, so the arrangement was compared only through the README's own locators.

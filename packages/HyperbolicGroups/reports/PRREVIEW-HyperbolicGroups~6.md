# Review of HyperbolicGroups (pull request #6802 at b903e61)
**Verdict:** needs changes

**Summary.** Needs changes: two findings, neither a false theorem. The definitions and comparisons of §§1.1, 2.2 and 4.1 are still stated and listed as owned here although CoarseGeometryOfGroupsDictionary on main states and owns them (the first finding of the previous review, which this head leaves as it was), and the common-prefix formula for free groups in §1.2 is already a theorem of the pinned Tau Ceti. The other three findings of the previous review and its three small corrections are repaired, and every statement, constant and Check was recomputed and holds. One small correction and one format note, neither blocking; four points are left to the human reviewers.

## R01 (P2) — The four-point condition with its distance form and one-base-point statement, slim triangles with the two `3δ` comparisons, and the definition of a hyperbolic group are stated and owned by CoarseGeometryOfGroupsDictionary on main, and are still targets and "Owned here" in this README

This is R01 of the previous review; the head does not change it, and the description says so ("Overlap, not resolved"). The situation is now sharper than before: the README names the Dictionary as its supplier for §§1.2, 1.3, 1.4, 2.1 and 2.2, and then states the Dictionary's §§3.1, 3.3 and 4.1 again as its own. An implementer finds two owners of the same predicates, with two bodies for slim triangles, and nothing says which is the project's. `TauCetiRoadmap/CoarseGeometryOfGroupsDictionary/README.md` on main states in its §3.1 `IsHyperbolicWith X δ` with the same body, the four-point form, `isHyperbolicWith_two_mul_of_basepoint`, monotonicity, subspaces, isometries, `δ ≥ 0` on a nonempty space and bounded spaces; in its §3.3 both comparisons with `3δ` and `(x|y)_p ≤ d(p, [x, y]) ≤ (x|y)_p + 2δ`; in its §4.1 hyperbolic groups by the word metric of a finite generating set. Its Scope and ownership says of this roadmap's §§1.1, 2.2 and 4.1, object by object, "Those objects are owned here". Here they are targets in §1.1 (lines 93–111), §2.2 (lines 201–210) and §4.1 (lines 327–331), and the first bullet of Scope and ownership (line 593) lists them as owned. A roadmap on main is earlier than an open one, so the citation goes from here to there.

The smallest change keeps every section and its number (AsymptoticDimension on main cites §§2.2 and 4.1, ThompsonGroupF §6.2): in §§1.1, 2.2 and 4.1 say that the definition and the listed items are CoarseGeometryOfGroupsDictionary §§3.1, 3.3 and 4.1 and cite them, add those three sections to the `*Needs:*` lines that use them and to the supplier contracts, and move them in Scope and ownership from "Owned here" to "Left to CoarseGeometryOfGroupsDictionary". What stays a target here is what the Dictionary does not state: the transfer from a quasi-dense subspace with `δ + 6C`, the polygon bound, the examples of §1.2, independence of the generating family (which the Dictionary cites without proof and sends here), and everything from Layer 3 on. One sentence in Conventions should relate the two slim predicates: the Dictionary's uses the closed thickening, so they agree for `δ ≥ 0` (the sides are compact) and differ for `δ < 0` on a one-point space, which is Rips `(−1)`-hyperbolic there and not `(−1)`-slim here. In `Suggested.lean` the definitions can stay as restatements needed to state the later headlines, as the file already does for quasi-geodesics.

## R02 (P2) — The first statement of "Free groups" in §1.2 is already a theorem of the pinned Tau Ceti and is neither cited nor named

A new roadmap cites what the library has; as written, an implementer is asked to prove again what is there. §1.2 (lines 138–140) asks to prove that `(FreeGroup.norm u + FreeGroup.norm v - FreeGroup.norm (u⁻¹ * v)) / 2` is the length of the longest common prefix of the reduced words. At the pin, `FreeGroup.norm_inv_mul_add_two_mul_commonPrefixLength` in `TauCeti/GroupTheory/FreeGroup/Reduce.lean` states `norm (g⁻¹ * f) + 2 * List.commonPrefixLength g.toWord f.toWord = norm g + norm f`, which is that statement, and `TauCeti.LyndonLength.gromovProduct_freeGroupNorm` in `TauCeti/GroupTheory/LyndonLength/FreeGroup.lean` restates it for the Gromov product of the length function `freeGroupNorm`. The same library has the inequality the second sentence needs at the base point `1`: `TauCeti.LyndonLength.min_map_add_map_sub_map_le`, applied to `freeGroupNorm`.

The smallest change: replace the first sentence of the bullet by a citation of these declarations, put them on the `*Needs:*` line of §1.2 and under "From Tau Ceti", and keep as the target only that the word metric of the family `FreeGroup.of` is `0`-hyperbolic (left invariance carries the inequality from the base point `1` to every base point).

## C01 — The module docstring says the existence of Dehn presentations needs an object "that a hypothesis cannot stand for"; in the form "a hyperbolic group has a finite Dehn presentation" it needs only a four-line definition

`presentationOfNormLE` is needed for the statement as §5.3 words it (that this particular presentation is a Dehn presentation), but the Summary's "finitely presented, with a Dehn presentation" is statable at the pins: `P.IsDehn` of §5.3 uses only `FreeGroup.norm`, `Group.conjugatesOfSet` and `P.rel ∪ P.rel⁻¹`. Appended to a copy of the file, this elaborates with `sorry` as the only warning:

```lean
open scoped Pointwise in
def IsDehn {α : Type*} [DecidableEq α] (P : Group.Presentation G α) : Prop :=
  ∀ w ∈ P.lift.ker, w ≠ 1 → ∃ x u v y : FreeGroup α, w = x * u * y ∧
    FreeGroup.norm w = FreeGroup.norm x + FreeGroup.norm u + FreeGroup.norm y ∧
    FreeGroup.norm v < FreeGroup.norm u ∧ u * v⁻¹ ∈ Group.conjugatesOfSet (P.rel ∪ P.rel⁻¹)

theorem exists_isDehn [Group.IsHyperbolic G] :
    ∃ (n : ℕ) (P : Group.Presentation G (Fin n)), P.rel.Finite ∧ IsDehn P := by
  sorry
```

Either state it so, or let the docstring say that only the form naming `presentationOfNormLE` is unstatable; the linear bound on area, which is stated, is its consequence.

## N01 — Two names in code font in §1.1 are declared nowhere

`IsHyperbolicWith.of_isometry` and `isHyperbolicWith_of_forall_dist_le` (lines 114–115) are now said to be proposed names, which settles the substance; written in prose ("the names the Mathlib file proposes for these") they would no longer read as declarations to a reader or a tool that searches for them.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 distance form | expand at base `w` | Gromov inequality ⇔ `xz + wy ≤ max(xy + wz, yz + wx) + 2δ` | true | owned by Dictionary §3.1 (R01) |
| 1.1 quasi-dense transfer | four points moved by `C`; `C < 0` | each product moves `≤ 3C`, total `δ + 6C`; `C < 0` forces `Y = ∅` | true | none |
| 1.1 Check, graph of `|x|` | `(±t, t)`, `(±2t, 2t)` | sums `2√10 t ≈ 6.32t`, `6t`, `2√2 t`; gap `0.32t` | not hyperbolic | none |
| 1.2 first examples | Euclidean square; `C_{4n}`; free group at base `1` | `(x|y)_w = t/√2`, `(x|z)_w = (1 − 1/√2)t`; sums `4n, 2n, 2n`; product = common prefix length | true | R02 (prefix formula at the pin) |
| 2.1 realization | `K₃`; one edge; `ℤ`; infinite star | midpoints `1/2 + 1/2 = 1`; `1/2 + 1 = 3/2` two ways; star midpoints pairwise at `1` | true | none |
| 2.2 slim triangles | `δ < 0`; `ℚ²`; right triangle `t`; cthickening form | `δ < 0`: no slim triangle on nonempty `X`; no affine rational segment; midpoint at `t/2` | true; druțuKapovich18 Lemma 11.22 read | R01 |
| 2.3 `log 24` | `I, tI`; `I, t + I`; general | `M² ≤ num ≤ 3M²`; `D − log 2 ≤ d ≤ D + log 3`; factor `4` by four cases; `2δ = 2 log 4 + 2 log 3 + 2 log 2` | true | none |
| 3.1 Morse lemma | `c = 0`; `t > t'`; `δ < 0`; `c = 1, b = 0` | `c = 0` forces `t = t'`; empty image gives `0`; `X = ∅`; `R = δ` | true; halving bound `δ(log₂ n + 1) + (c + b)` now correct | none |
| 3.2 embeddings | `c = 0`; `ℝ ⊂ ℝ²`; graph of `|x|` | diameter `0`, `δ' = 0`; passes backwards only; non-geodesic fails | true | none |
| Conventions, two forms of the constants | `c ≥ 1`; `c < 1` | `c⁻¹ d − b ≤ d(f)` ⇔ `d ≤ c d(f) + cb`; `c < 1`: `d ≤ d(f) + b`, `d(f) ≤ d + b` | true | none |
| 4.1 definition, independence | `ℤ` with `(2, 3)` on `0, 1, 2, 3`; trivial group | distances `2, 2, 2, 1, 1, 1`; sums `4, 3, 2`; `δ ≥ 1/2`; `Fin 0` | true | definition owned by Dictionary §4.1 (R01) |
| 4.2 invariance (Lean form new) | `c = 0`; `C < 0` | `c = 0`: `G` trivial, `H` in a finite ball, finite; `C < 0`: hypothesis empty | true | none |
| 4.3 examples | `G × H`, `|g| = |h| = m`; `ℤ × ℤ/2`; `n = 0` | sums `4m, 2m, 2m`; finite factor allowed; `Fin 0 → ℤ` trivial | true | none |
| 4.4 groups on `ℍ` | `−I ∈ Γ`; `SL(2, ℤ)` | kernel finite; proper space: properly discontinuous ⇔ metrically proper; compact quotient ⇒ cobounded | true | none |
| 5.1 local geodesics | closed loop; circle of length `L` | quasi-geodesic constants give `b − a < 6δ < k`, so geodesic, `b = a`; circle `δ = L/4`, `k = L/2 = 2δ` | true | none |
| 5.2 locally geodesic words | `a a⁻¹` with `k = 1`; window count; free basis; `ℤ²` | `t − s ≤ k − 1` meets `< k + 1` edges; realization `(δ + 3)`-hyperbolic, `3(δ + 3)`-slim | true; sketch now correct | none |
| 5.3 Dehn presentations | `⟨a | a²⟩`; no relators; `ℤ²`; `w = 1` | `w = (x u v⁻¹ x⁻¹)(x v y)`, norm drops; `|u v⁻¹| ≤ 2k − 1`; `k² ≤ dehn(4k)` against `≤ 4k`; `l = []` | true | C01 |
| 5.3 `IsDehnFunction G 0` | DehnFunctions §2.1 | `f ≼ g` has the term `Cn + C`, so `n ≃ 0` | true | none |
| 6.1 cyclic subgroups | `BS(1, 2)`, `s⁻¹ a s = a²` | `s⁻ᵏ a sᵏ = a^(2^k)`, length `≤ 2k + 1` | true | none |
| 6.2 centralizers | free group; Heisenberg; abelian `A ∋ g` | index = exponent over root; `ℤ² = ⟨x, z⟩`; `⟨g⟩ ≤ A ≤ C(g)` | true | none |
| headline: two definitions agree | as 2.2 | `3δ` each way | true | R01 |
| headline: Dehn's algorithm | as 5.2, 5.3 | area `≤ n` by induction on the norm | true | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CoarseGeometryOfGroupsDictionary §1.2 | yes, main | yes (dense image) | |
| 1.2 | CoarseGeometryOfGroupsDictionary §1.4 | yes, main | yes (word metric on a synonym) | |
| 2.1 | CoarseGeometryOfGroupsDictionary §1.2 | yes | yes | |
| 3.1 | CoarseGeometryOfGroupsDictionary §1.3 | yes | yes (quasi-geodesics on a closed interval, no continuity) | |
| 3.2 | CoarseGeometryOfGroupsDictionary §§1.2, 1.3, 1.4 | yes | yes (embeddings; `dist_cayleySimpleGraph`) | |
| 4.1 | CoarseGeometryOfGroupsDictionary §1.4 | yes | yes (change of generators) | |
| 4.2 | CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 2.1, 2.2 | yes | yes (two forms; quasi-isometric groups; cobounded; metrically proper) | |
| 4.2 | QuasiIsometries §4.3 | yes, open head | yes (coarsely geodesic `X`, finite family) | |
| 4.2 | QuasiIsometries §5.2 | yes, open head | yes (finite index, finite kernel) | |
| 4.3 | CoarseGeometryOfGroupsDictionary §1.4 | yes | yes | |
| 4.3 | QuasiIsometries §5.3 | yes, open head | yes (`ℤⁿ` and Euclidean space) | |
| 4.4 | CoarseGeometryOfGroupsDictionary §§2.1, 2.2 | yes | yes (compact orbit space ⇒ cobounded on a proper space; agreement with properly discontinuous) | |
| 5.2 | CoarseGeometryOfGroupsDictionary §1.4 | yes | yes | |
| 5.3 | DehnFunctions §§1.1, 1.2, 3.1, 3.2, 6.2 | yes, open head | yes (`symmRel`, `area`; `dehn`; `Group.IsDehnFunction`; `presentationOfNormLE`; the `ComputablePred` form) | |
| 6.1 | CoarseGeometryOfGroupsDictionary §1.2 | yes | yes | |
| 6.2 | CoarseGeometryOfGroupsDictionary §1.4 | yes | yes (finite balls) | |
| Checks of 3.1, 5.3, 6.1 | QuasiIsometries §2.3; DehnFunctions §§5.3, 5.4 | yes, open heads | yes (spiral; `k² ≤ dehn(4k)`; relator `s⁻¹ a s a⁻²`) | not needs |
| 4.4 (prose) | FuchsianOrbifolds §2.3 | yes, main | yes (Poincaré's polygon theorem) | not a need |

- Previous findings: R01 not repaired (R01 above); R02 repaired (needs lines, Dependencies, Conventions, Scope and contracts cite the Dictionary; QuasiIsometries kept for §§4.3, 5.2, 5.3); R03 repaired ("traces a `(k - 1)`-local geodesic", §5.1 applied with `k − 1 > 8 · 3(δ + 3)`); R04 repaired (`Group.IsHyperbolic.of_quasiIsometric`, `Group.IsHyperbolic.exists_presentation_area_le` stated and elaborate); C01–C03 repaired; N02 repaired.
- Source locators checked against the text: 1 (druțuKapovich18 Lemma 11.22, at druțuKapovich18 line 17138); the same file corroborates §3.1 (Theorem 11.40), §3.2 (Corollary 11.43), §5.1 (Theorem 11.45, same definition of a `k`-local geodesic) and §5.3 (Theorem 11.146, Lemma 11.150); 13 locators into two other texts could not be read.
- Library declarations opened at the pin: `Metric.gromovProduct`, `gromovProduct_eq`, `gromovProduct_le_dist_left`, `gromovProduct_nonneg` (`Mathlib/Topology/MetricSpace/GromovProduct.lean`); `Group.Generators.wordLength`, `IsGeodesic` (`Mathlib/Geometry/Group/WordMetric.lean`); `UpperHalfPlane.cosh_dist`; `SimpleGraph.mulCayley`; `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSpace` (`TauCeti/Topology/MetricSpace/Length.lean`); `FreeGroup.norm_inv_mul_add_two_mul_commonPrefixLength`, `TauCeti.LyndonLength.gromovProduct_freeGroupNorm`, `min_map_add_map_sub_map_le` (R02). No four-point, slim-triangle or quasi-geodesic predicate for metric spaces exists in either pinned library.
- Cross-roadmap citations resolved: 30 section citations in 18 rows (table above); CoarseGeometryOfGroupsDictionary §§1.2–1.4, 2.1, 2.2, 3.1, 3.3, 4.1 and its Scope and ownership read on main.
- Dependency check: `depcheck: 55 roadmaps, 188 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: 26 lines `UNRESOLVED … no roadmap has that name` (18 for CoarseGeometryOfGroupsDictionary, 3 for QuasiIsometries, 5 for DehnFunctions); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (27 theorems, 7 definitions); the elaborated types were compared with the README, no difference. One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`) closes none of the 27.
- Downstream use: `Group.IsHyperbolic` with independence of the family (GrowthOfGroups; AsymptoticDimension §4.3 on main), 4 clauses: group → Mathlib; finite generating family → `Group.Generators`; word metric → `wordLength`, Dictionary §1.4; four-point condition → §1.1 / Dictionary §3.1. No subgroup `ℤ²` (ThompsonGroupF §4.5 on main, RightAngledArtinGroups), 2 clauses: hyperbolic group → §4.1; injective homomorphism from `Multiplicative (ℤ × ℤ)` → Mathlib. Finite presentability (LamplighterGroups), 2 clauses: §4.1; `Group.IsFinitelyPresented` → Mathlib.

Overlap check: read QuasiIsometries, GromovHyperbolicGroups, DehnFunctions, EndsOfGroups, GrowthOfGroups, CoarseGeometryOfGroupsDictionary, AsymptoticDimension, ThompsonGroupF, PolyhedralAndCubicalComplexesDictionary. Four-point condition, slim triangles and their comparison, the definition of a hyperbolic group: CoarseGeometryOfGroupsDictionary (R01). Quasi-isometries, quasi-geodesics, word metrics, actions: CoarseGeometryOfGroupsDictionary, now cited. Morse lemma, quasi-isometry invariance, independence of generators: here (the Dictionary sends them to this roadmap's §§3.1, 3.2, 4.2); these and local geodesics, Dehn presentations, the word problem, centralizers and `ℍ` with `log 24` are also claimed by GromovHyperbolicGroups (open, its §§2.4, 3.2–3.4, 5.1–5.3, 6.1, 6.2), which is for the maintainers (below). Area and Dehn functions: DehnFunctions. Realization of a graph: here (the cube-complex dictionary states no realization of a simple graph as a target).

Source independence: 6 passages compared with 1 source (druțuKapovich18: Definition 11.24, Lemmas 11.22 and 11.27, Theorems 11.40 and 11.45, Lemma 11.150), none shared; largest share bridsonHaefliger99, 7 of 15 locators (clayMargalit17 has 6); contents not compared, neither text nor its table of contents could be read; by the README's own locators the layers do not run in either source's order (Layer 3 ↔ §9.4, §4.4 ↔ §9.3, Layer 6 ↔ §9.2).

Research link: The headline targets are Gromov's theory of hyperbolic groups (Gromov 1987); README consumers use them for rational growth series (GrowthOfGroups) and finite asymptotic dimension of hyperbolic groups (AsymptoticDimension §4.3 on main, citing Roe 2005). Rests on the README and on AsymptoticDimension on main.

Scope: mainstream mathematics — geometric group theory; headlines in Bridson–Haefliger (Springer, 1999), Druțu–Kapovich (AMS Colloquium Publications 63, 2018; authors' file read), Clay–Margalit (Princeton University Press, 2017), Gromov (MSRI Publ. 8, Springer, 1987); the last three venues as the README gives them, texts unreadable here. The definitions the author's Mathlib pull requests name are Druțu–Kapovich Definitions 11.24 and 11.120.

## Not verifiable

- clayMargalit17 (Office Hour 9, Exercise 1, §§9.2, 9.3, 9.4, Theorem 9.2): no legal copy; the sources service found none in the previous round and the book is not in the cache.
- bridsonHaefliger99 (I.1.9; III.H Definitions 1.1 and 1.20, Theorems 1.7 and 1.13, Proposition 1.22; III.Γ Sections 2 and 3): no legal copy found.
- gromov87: resolves only to a paywalled page.
- Which of this roadmap and GromovHyperbolicGroups keeps the shared theorems is not decided here.

Automatic checks set aside as false positives: the section check's 26 lines "no roadmap has that name". Eighteen are for CoarseGeometryOfGroupsDictionary, which is on main with every cited section but absent from this branch, cut before it merged; eight are for QuasiIsometries §§4.3, 5.2, 5.3 and DehnFunctions §§1.1, 1.2, 3.1, 3.2, 6.2, which exist at the heads of the two open supplier pull requests the description names.

## Source issues

- none

## For the human reviewers

- GromovHyperbolicGroups (open pull request #7168) states the Morse lemma, quasi-isometry invariance, local geodesics, Dehn presentations, the word problem and centralizers again (its §§3.2–3.4, 5.1–5.3, 6.1, 6.2) and claims ownership; one of the two must cite the other.
- Licence: `Suggested.lean` takes the definitions and names of Mathlib pull requests 43723 and 44339 (References: H. L. Su, K. Hristova), and the README names `lean-coarse-geometry` (D. Kaysin) for §§2.2 and 3.1; neither is a pinned library.
- §2.3: the constant `Real.log 24` and its proof come from no source (the description says so); the computation was redone by hand in this review and holds.
- Not tested: the tables of contents of Bridson–Haefliger (largest share of locators) and of *Office Hours* could not be read, so the arrangement was compared only through the README's own locators.

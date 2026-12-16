# Review of CoarseGeometryOfGroupsDictionary (pull request #6372 at 1903f47)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason: three roadmaps opened since the last review (QuasiIsometries, HyperbolicGroups and EndsOfGroups) state as their own the definitions and theorems of 1.1–1.5, 2.1–2.2, 3.1, 3.3 and 4.1 here, with different conventions and in one case a different constant, and this README does not mention them. The mathematics of this head, including everything added since the last review (1.6, the count of ends, cellular actions, the converse in 4.2, the family form in 6.2), was recomputed and no statement was found false. There are two small corrections and two format notes. Which of the two sets of roadmaps owns the shared objects is left for the human reviewers.

## R01 (P2) — Quasi-isometries, the word metric as Cayley distance, metrically proper and cobounded actions, Gromov and Rips hyperbolicity, hyperbolic groups and the number of ends each have a second owner in an open roadmap, and the README names none of them

An implementer who reads this roadmap and one of the other three finds two definitions of the same object and cannot tell which to build; where the two differ, results proved against one do not apply to the other. The README's "Scope and ownership" lists these objects as owned here and puts the Švarc–Milnor lemma, the Morse lemma and quasi-isometry invariance under "Not treated here" without an owner, although open roadmaps own exactly those.

What the other heads state, read at their heads:

- QuasiIsometries (pull request #6800), "Owned here": coarse Lipschitz maps, maps at finite distance, quasi-isometric embeddings, quasi-isometries and quasi-inverses (its §§1.1–1.5; here 1.1–1.2); quasi-geodesics (§2.3; here 1.3); the word metric as a metric space, `dist_cayleySimpleGraph` and change of generators (§§3.1–3.3; here 1.4, with `dist_mulCayley_eq_wordLength` and `wordLength_le_iSup_mul_wordLength` stating the same two theorems); metrically proper and cobounded actions (§4.1; here 2.1–2.2). Its conventions differ: constants in `ℝ≥0` with no `L ≥ 1`, and a quasi-isometry is an embedding with quasi-dense range, where here it is DK18's pair of coarse Lipschitz maps with `L ≥ 1`. On `ℤ ⊂ ℝ` the two give different constants (here `(1, 1)`, there `(1, 0)` with range `½`-dense), as the Conventions of this README already compute.
- HyperbolicGroups (pull request #6802), "Owned here": the four-point condition `Metric.IsHyperbolicWith X δ` with the same body as `IsGromovHyperbolicWith δ X`, the one-base-point statement with `2δ`, slim triangles, and hyperbolic groups (its §§1.1, 2.2, 4.1; here 3.1, 3.3, 4.1). Its §2.2 states that `δ`-hyperbolic gives `3δ`-slim triangles; 3.3 here states `4δ` and says the source's `2δ` is unsupported. It also owns the geometric realisation of a graph (§2.1), which this README assigns to PolyhedralAndCubicalComplexesDictionary.
- EndsOfGroups (pull request #6803), "Owned here": the number of ends of a graph as the supremum of the number of infinite components, its equality with `ENat.card G.end`, and the number of ends of a group (its §§1.1, 2.1; here 1.5, the count of ends by components and `e_S(G)`).

None of the three cites this roadmap, and this README cites none of them. This roadmap is in the merge order and they are not yet, so by the order it is the earlier owner; the change needed here is then small. In "Scope and ownership", name the three roadmaps and say, object by object, which sections of theirs coincide with 1.1–1.5, 2.1–2.2, 3.1, 3.3 and 4.1 and that the definitions are owned here; and in "Not treated here", name the owner of what they add: the Švarc–Milnor lemma (QuasiIsometries §4.3), the Morse lemma and quasi-isometry invariance of hyperbolicity (HyperbolicGroups §§3.1–3.2, 4.1–4.2), invariance of ends (EndsOfGroups §§1.3, 2.2), growth (GrowthOfGroups). If the authors instead agree that those roadmaps own the shared objects, sections 1.1–1.5, 2.2, 3.1, 3.3 and 4.1 would cite them and keep only what they do not state (the boundary, quasiconvexity, convergence actions, relative hyperbolicity, propagation). Either way the `3δ` against `4δ` discrepancy needs one statement that both texts agree on.

## C01 — Two active Mathlib pull requests define objects of 1.4 and 3.1 under other names, and the README neither cites them nor follows their names

The repository's rule is to shape and name a target the way an active Mathlib pull request does, so that the later swap is a deletion. Mathlib pull request #43723 (open, last reviewed in December 2026) adds `Metric.IsHyperbolicWith` and `Metric.IsHyperbolic`, with `mono`, `nonneg`, `of_isometry`, `subtype` and the bounded-space instance; 3.1 here calls the same predicate `IsGromovHyperbolicWith δ X`, with the arguments in the other order. Mathlib pull request #44853 (open) adds `Group.Generators.cayleySimpleGraph` and `dist_cayleySimpleGraph`; 1.4 states the same theorem as `dist_mulCayley_eq_wordLength`, and says only that "Mathlib's word-metric file does not relate the two at the pin", which is true and incomplete. I read both pull-request pages for their titles, states and declaration lists, not their diffs. Citing them in 1.4 and 3.1 and taking their names and argument order would settle it; no statement changes.

## C02 — The pull request's description describes the earlier head

It lists the notions without those added since: bornologous maps, coarse embeddings and coarse equivalences (1.6), the count of ends by components (1.5) and cellular actions (2.1). It ends its list with "the propagation of operators on `ℓ²(X; H)` with bounded geometry", while 7.1 now says "uniformly locally finite" and explains why the name "bounded geometry" is not used. Text that would be right: add "bornologous maps, coarse embeddings and coarse equivalences" after quasi-geodesics, and replace "with bounded geometry" by "and uniformly locally finite metric spaces". It should also say how the roadmap relates to QuasiIsometries, HyperbolicGroups and EndsOfGroups once R01 is settled.

## N01 — "On other spaces the two notions differ" (Summary, geometric actions) would read better as "can differ"

On `ℚ` acting on itself by translations both notions fail together. Section 2.2 has the exact wording. Raised in the two earlier rounds and unchanged.

## N02 — The Švarc–Milnor lemma is used in the cited paragraph of 4.3 without a locator

It is DK18, Theorem 8.37, and by R01 also QuasiIsometries §4.3.

## Verified sound

Earlier review (at f975c4a): it had no findings. Its C01 is repaired: 4.3 now reads "(DK18, Definition 11.131 and Theorem 11.132, applied to the geometric action of `G` on a Cayley graph)", and Theorem 11.132 is about the action of `G` itself (DK18 line 18918). Its C02 is repaired: 4.2 now reads "quasiconvexity does not depend on the finite generating family `P`". Its N01 is not addressed (N01 above).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Close maps | `x`, `x + sin x`, `2x`; empty `S` | `|sin x| ≤ 1`; `|x − 2x|` unbounded; empty: `0`-close vacuously | holds | none |
| 1.2 Two forms | `ℤ ⊂ ℝ`; `D ≥ 0` clause | `d(x,x′) ≤ L·d(fx,fx′) + 3C`; converse constant `L(2D + C)`; floor is `(1,1)`, `⌊5⌋ − ⌊0⌋ = 5 > 0·5 + 1` | holds | R01 (second owner) |
| 1.3 Quasi-geodesics | `t + sin t`; `γ(⌊t⌋)` | `2h − 2 sin h ≈ h³/3`; extension constant `C + L` | holds | R01 |
| 1.4 `dist_mulCayley_eq_wordLength` | trivial group, empty family; family containing `1`; free group | `0 = 0`; `mulCayley {1}` has no edge (adjacency needs `u ≠ v`), lengths `0`; `d(a,ab) = 1 = |a⁻¹ab|`, `|aba⁻¹| = 3` | holds | R01, C01 |
| 1.4 `wordLength_le_iSup_mul_wordLength` | empty `ι`; `P` all of `ℤ`, `Q = {1}` | `0 ≤ 0·0`; `|n|_Q = |n|`, `|n|_P = 1`, unbounded: `Finite ι` needed and present | holds | R01 |
| 1.5 Count of ends | `K ⊆ L` monotonicity; free group; `ℤ` | `C ∖ L` infinite, finite union of components; ball of radius `n` leaves `4·3ⁿ` components; `ℤ`: 2 | holds | R01 |
| 1.6 Bornologous maps, coarse embeddings | `log(1 + |m − n|)`; `√t`; `ρ₋ = min(t, inf)`; empty spaces | `1 + a + b ≤ (1+a)(1+b)`; `(k+1)² − k² = 2k + 1`, images at `1`; `ρ₋(t) ≥ min(t, S)` for `t > R(S)`; empty ↔ nonempty: no map back | holds | none |
| 2.1 Cocompact, cobounded, cellular | trivial group; wedge of circles; `ℤ` on `ℝ` | chosen points meet each closed cell finitely, closed discrete in compact `K`, finite; `K = [0,1]` | holds | R01 (cobounded) |
| 2.2 `isGeometricAction_iff` | point with infinite / finite `G`; two points at distance `0` with `ℤ/2` | infinite: both sides false; finite: both true; pseudometric: both true | holds | R01 |
| 3.1 `isGromovHyperbolicWith_two_mul_of_basepoint` | case `(x|z)_p` largest | `(x|y)_p ≥ (y|z)_p − δ`, `(z|w)_p ≥ (x|w)_p − δ`, total `−2δ` | holds | R01, C01 |
| 3.2 Boundaries, bordification | `∂ℝ`; base-point change | `(n|x)_0 = max(x,0)` for `n > x`; `|(x|y)_p − (x|y)_q| ≤ d(p,q)` | holds | none |
| 3.3 `isGromovHyperbolicWith_three_mul` | one point, `δ = −1` | `cthickening (−1)` is the closure; `0 + 3 ≤ 0` false: `δ ≥ 0` needed and present | holds | R01 |
| 3.3 `isRipsHyperbolicWith_four_mul` | `q` on `[x,y]`, `w` on `[x,z]` with `d(w,z) = d(q,z)` | `(x|z)_q ≤ δ`; then `(w|z)_q ≤ 2δ` gives `d(q,w) ≤ 4δ`; `(x|w)_q ≤ 2δ` with `d(x,w) ≤ d(x,q)` gives `d(q,w) ≤ 4δ`; far case `d(x,q) < 2δ` | holds at `4δ` | R01 (`3δ` elsewhere) |
| 4.1 Hyperbolic groups | `ℤ²`, `ℓ¹` square | `4n ≤ 2n + 2δ` fails | holds | R01 |
| 4.2 `IsQuasiconvex.exists_prod_eq` | `K < 0`; `H = G`; `h = 1`; `2ℤ ⊂ ℤ` | empty word refutes hypothesis; letters have length `1 ≤ 1`; empty list, `0 ≤ 0`; `T = {0, ±2}`, `|2m|_T = |m|` | holds | none |
| 4.2 converse (cited) | finite `P`, `T` | consecutive points at distance `≤ max_t |t|_P`; needs the Morse lemma, cited | consistent | none |
| 4.3 Boundary of a hyperbolic group | free group; DK18 11.108, 11.132, §11.15 | `(aⁿ|aⁿb)_1 = n`, `(aⁿ|bᵐ)_1 = 0`; Theorem 11.132 is about `G ↷ Z` | holds | N02 |
| 5.1 `HasConvergenceProperty.isConvergenceAction` | finite `G`; empty `Y` | no infinite subset, finitely many `g`; no triples | holds | none |
| 5.1 `HasConvergenceProperty.isClosed_limitSet` | translations and dilations of `OnePoint ℝ` | `{∞}`; `{0, ∞}` | holds | none |
| 5.3 `IsParabolicPoint.not_isLoxodromic` | loxodromic `g ∈ G_p` | fixed set `{p, q}`; powers distinct (`orderOf g = 0`), all meet `{q}` | holds | none |
| 6.1 Fine graphs | complete infinite graph; locally finite | edge in infinitely many triangles; finitely many cycles of each length through an edge | holds | none |
| 6.2 Relative hyperbolicity, family form | `(ℤ², ℤ², ℤ)`, `(ℤ², gℤ²g⁻¹, ℤ)` | first two members conjugate: excluded; `P_1 ∩ hP_2h⁻¹ = ℤ²` at `h = g⁻¹` | holds | none |
| 7.1 Propagation, uniform local finiteness | shift on `ℓ²(ℤ)`; `ℝ` | `prop Sᵏ = |k|`; balls of `ℝ` infinite, `ℤ ⊂ ℝ` coarse equivalence | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4, 1.5 Dependencies | GraphSymmetryAndCayleyGraphs 3.1 | yes, main | yes: connectivity of `mulCayley` (Tau Ceti `TauCeti.connected_mulCayley_iff`) | realised by Tau Ceti |
| 1.5, Scope | UniformInfinitePlanarTriangulation §1.4 | yes, main | yes: one-endedness by one infinite component | comparison |
| 3.1 Checks | ContinuumRandomTrees 1.3 | yes, main | yes: `FourPointCondition`, real trees satisfy it | supplier |
| 6.2 Checks | FreeGroupsAndLimitGroups 4.7 | yes, main | yes: Bass–Serre tree | comparison |
| 7.1 Checks | OperatorAlgebraDynamics D2.BoundedSequenceTranslation | yes, main | yes: uniform Roe algebra of `ℤ` | comparison |
| Scope | CATZeroSpaces, Scope and ownership | yes, main | yes: "the boundary at infinity" is under its "Not treated here" | comparison |
| Summary, Scope | InjectiveMetricSpacesAndTightSpans Conventions, 4.5 | yes, open head | yes: `IsFourPointHyperbolic δ X` | comparison |
| Downstream consumers | HigherTeichmullerTheoryDictionary | yes, open head | cites §§2.1, 3.1, 4.3 and the Conventions of this roadmap | consumer |

- Source locators read in the text this round: 50 in DK18 (all found at their numbers), 6 in LV23, 3 in MV25, 4 in SpW13, 6 in Bow12, 4 in Bow99, 2 in BV25. LV23 and MV25 are new sources of this head and were read from arXiv.
- Library at the pins: 18 names of the changed sections located (`SimpleGraph.componentCompl_finite` and `end_componentCompl_infinite` in `Mathlib/Combinatorics/SimpleGraph/Ends/`, `nonempty_sections_of_finite_inverse_system` in `Mathlib/CategoryTheory/CofilteredSystem.lean`, `CWComplex.closed`, `cellFrontier_subset_finite_openCell`, `iUnion_openCell_eq_complex`, `isCompact_closedCell` in `Mathlib/Topology/CWComplex/Classical/Basic.lean`, `TauCeti.endComponentsEquivSections` in `TauCeti/Topology/Connected/Ends/Basic.lean`, and the rest).
- Elaboration: `Suggested.lean` (unchanged since the last review) elaborates with ten `declaration uses sorry` warnings and nothing else; no `set_option`, no sorried data; no `variable` block, so no binder is lost.
- One-tactic probe on a copy (`rfl`, `simp`, `simp_all`, `infer_instance`): none of the ten sorried theorems closes.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 130 edges, 0 problem(s)`. No change outside the folder.
- Headline theorems: the ten of the Summary are all stated in `Suggested.lean`; none is declared not statable.

Downstream use: "`G` is a hyperbolic group" (4.1; HigherTeichmullerTheoryDictionary), 4 clauses: group → Mathlib `Group`; finite generating set → `Set.Finite`, `Group.Generators.ofSet`; word metric → `Group.Generators.normedGroup` (1.4); `∃ δ`, Gromov's inequality → `IsGromovHyperbolicWith` (3.1). A trial definition elaborated with `letI` for the norm and no further hypothesis.

Downstream use: "`G` acts geometrically on `X`" (2.2; Sta24 §1), 5 clauses: action → `SMul`; nonempty → `Nonempty`; isometric → `IsIsometricSMul`; metrically proper → `IsMetricallyProperAction` (2.2); cobounded → `IsCoboundedAction` (2.1). `IsGeometricAction G G` for a word metric elaborated.

Downstream use: "the boundary `∂_S G` with its topology and the action of `G`" (4.3; HigherTeichmullerTheoryDictionary), 4 clauses: sequences and equivalence → 3.2; topology → 3.2 with `TopologicalSpace.mkOfNhds`; action → 1.4 and 3.2; independence of `S` → cited, DK18 Theorem 11.108. README target only.

Overlap check: read QuasiIsometries, HyperbolicGroups, EndsOfGroups, GrowthOfGroups, HigherTeichmullerTheoryDictionary, BallQuotientsAndComplexHyperbolicLattices, CATZeroSpaces; quasi-isometries, quasi-geodesics, word metric and Cayley distance, change of generators, metrically proper and cobounded actions: this roadmap and QuasiIsometries both (R01); Gromov and Rips hyperbolicity, hyperbolic groups: this roadmap and HyperbolicGroups both (R01); number of ends: this roadmap and EndsOfGroups both (R01); GrowthOfGroups shares nothing; Anosov representations owned by HigherTeichmullerTheoryDictionary; `PU(1,n)` lattices by BallQuotientsAndComplexHyperbolicLattices; CATZeroSpaces shares nothing.

Source independence: 14 passages compared with 6 sources (DK18, LV23, MV25, SpW13, Bow12, Bow99), none shared beyond definitions that can be written one way; largest share DK18, 67 of 118 locators in the layers; contents compared with DK18: independent (Layer 1 draws on its Chapters 2, 8, 7 and 9, Layer 2 on §5.6, Layer 3 regroups §§3.11, 11.1, 11.3, 11.12, Layers 5–7 rest on Bow99, Bow12, BV25, SpW13, LV23, MV25).

Research link: Layers 1, 2 and 4 fix the hypotheses of Llosa Isenrich–Py 2024, Tsouvalas 2026 and Stadler 2024, Layers 5–6 the relative hyperbolicity of Blayac–Viaggi 2025 (Definition 6.7), Layers 1 and 7 the setting of Špakula–Willett 2013 and Martínez–Vigolo 2025 (Theorem A). Rests on the README's consumer table and on BV25, SpW13 and MV25 read at those locators.

## Not verifiable

- Consumer-table locators of Lin25, LR24, MT26, GT24, OP25, Choi25, GLW26 and OS24: not opened; they support no statement of the layers.
- The diffs of Mathlib pull requests #43723 and #44853: only their pages (title, state, declaration lists) were read.
- Roadmaps named by the open neighbours but not available to read here (DehnFunctions, AsymptoticDimension): ownership against them was not checked.

## Source issues

- **Error** in DK18 at Example 8.6(1), p. 254: the source says the floor map from the reals to the integers is (0, 1)-coarse Lipschitz; it should be (1, 1)-coarse Lipschitz, since floor(5) − floor(0) = 5 exceeds 1; affects nothing.

## For the human reviewers

- Ownership: QuasiIsometries (#6800), HyperbolicGroups (#6802) and EndsOfGroups (#6803), by another author, own the objects of 1.1–1.5, 2.2, 3.1, 3.3 and 4.1 here. This roadmap is in the merge order; they are not. Which set keeps them is yours to decide.
- The InjectiveMetricSpacesAndTightSpans README (open pull request) reports that google-deepmind/formal-papers has `Metric.IsGromovHyperbolicWith` in the Gromov-product form; `Suggested.lean` declares a predicate of the same short name. That repository was not opened.

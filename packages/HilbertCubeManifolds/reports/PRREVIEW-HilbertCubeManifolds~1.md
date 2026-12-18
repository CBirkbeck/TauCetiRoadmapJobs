# Review of HilbertCubeManifolds (pull request #7209 at f0552b3)
**Verdict:** needs changes

**Summary.** Changes are needed. The first theorem of `Suggested.lean`, that every Q-manifold is an ANR, is false for the empty Q-manifold under the ANR definition it imports. §5.2 cites Chapman's theorem without its compactness hypothesis, and the README's own §6.3 refutes that form. Four headline theorems of the summary can be stated at the pins but are missing from `Suggested.lean`. Q-manifolds and Chapman's theorem on cell-like maps also have a second owner in the open WhiteheadTorsionAndSCobordism roadmap. There are four small corrections and two format notes. One item is left for the human reviewers: the most-cited sources could not be read.

## R01 (P1) — `isAbsoluteNeighborhoodRetract_of_chartedSpace_hilbertCube` is false for the empty Q-manifold

The README's Conventions (line 58) count the empty space as a Q-manifold, and the first theorem of `Suggested.lean` (line 42) asserts that every Q-manifold is an ANR. The imported definition, `IsAbsoluteNeighborhoodRetract` in `TauCetiRoadmap/AbsoluteRetractsAndExtensors/Suggested.lean` (lines 35–38), asks for a total function `r : Z → X`. For `X` empty and `Z` a point, no such function exists, so under this definition the empty type is not an ANR. The empty type does carry a `ChartedSpace HilbertCube` structure (atlas `∅`), and it is Hausdorff and second countable. So the theorem fails at `M = PEmpty`. I checked this in Lean: instantiating the theorem at `PEmpty` with that atlas derives `False`, and the derivation elaborates against this head.

The supplier's own README says the empty space is an ANR (AbsoluteRetractsAndExtensors, Conventions, line 64, and the first Check of §1.1, line 123), so the fault lies in the Lean definition. The smallest repair is in that file, which this pull request also adds. Define the retraction on `U` only, for example `∃ (U : Set Z) (r : C(U, X)), IsOpen U ∧ ∀ x, ∃ h : e x ∈ U, r ⟨e x, h⟩ = x`. I checked that the other five theorems here that assume an ANR stay true when `X` is empty. The other repair is to add `[Nonempty M]` to this theorem.

## R02 (P2) — §5.2 states Chapman's theorem for all contractible Q-manifolds, and that is false

§5.2 (lines 475–476) cites "Chapman's theorem that contractible Q-manifolds are homeomorphic to `Q`, item (E) of its §1". `Q × [0, 1)` is a contractible Q-manifold (§1.1), and it is not compact, so it is not homeomorphic to `Q`. §6.3 of this README itself proves that `Q` minus a point is homeomorphic to `Q × [0, 1)`. A reader who applies the cited form outside the compact case concludes something false. The source has the same omission, at Toruńczyk §1 item (E), p. 34 (Torunczyk1980 line 137; see Source issues), and the README carries it over. Write "compact contractible Q-manifolds", as the corollary of §4.2 already does (line 411).

## R03 (P2) — Four headline theorems that can be stated at the pins are absent from `Suggested.lean`

The summary lists these as headline theorems (lines 21–23 and 32–33): the manifold mapping cylinder theorem (§4.2 item 2), Miller's cone theorem (§4.2 item 3), the cone over `Q` being homeomorphic to `Q`, and `Q` minus a point being homeomorphic to `Q × [0, 1)` (§6.3). None is stated in `Suggested.lean`, and its module docstring does not name any of them as unstatable. Every carrier they need is available: `TauCeti.MappingCylinder` is already in scope through the CellLikeMapsAndNearHomeomorphisms import, and the README's Conventions fix the cone as that mapping cylinder. These four statements elaborate against this head:

```lean
theorem mappingCylinder {M X : Type u} [TopologicalSpace M] [T2Space M] [SecondCountableTopology M]
    [ChartedSpace HilbertCube M] [TopologicalSpace X] [LocallyCompactSpace X]
    [SecondCountableTopology X] (hX : IsAbsoluteNeighborhoodRetract X) (f : C(M, X))
    (hf : IsCellLikeMap f) : Nonempty (ChartedSpace HilbertCube (TauCeti.MappingCylinder f))
theorem miller {X : Type u} [TopologicalSpace X] [CompactSpace X] (hX : IsAbsoluteNeighborhoodRetract X) :
    ∃ f : C(HilbertCube, TauCeti.MappingCylinder (ContinuousMap.const X PUnit.unit)), IsCellLikeMap f
theorem cone : Nonempty (TauCeti.MappingCylinder (ContinuousMap.const HilbertCube PUnit.unit) ≃ₜ HilbertCube)
theorem compl_singleton (p : HilbertCube) :
    Nonempty (({p}ᶜ : Set HilbertCube) ≃ₜ HilbertCube × Set.Ico (0 : ℝ) 1)
```

Add these to `Suggested.lean`, or name them in the module docstring with the reason they are left out.

## R04 (P2) — Q-manifolds and Chapman's cell-like approximation theorem have a second owner in WhiteheadTorsionAndSCobordism

The open roadmap WhiteheadTorsionAndSCobordism (pull request #7153) claims the same objects. Its `TauCetiRoadmap/WhiteheadTorsionAndSCobordism/README.md`, §4.1 (lines 336–346), defines Q-manifolds and asks for West's theorem that `X × Q` is a Q-manifold for a finite CW complex `X`. Its §4.2 (lines 354–358) uses "a cell-like map between Q-manifolds is a near-homeomorphism". Its scope (lines 535–536) claims "Hilbert cube manifolds as far as Chapman's theorem needs them". Here the same objects are §1.1, §§4.1 and 4.2 item 7, and the corollary of §3.1. With two owners, an implementer cannot tell which statement to build or cite. Neither roadmap is on main.

The smallest repair: this roadmap keeps them, as the general home, and names WhiteheadTorsionAndSCobordism in its Scope and ownership as a consumer of §§1.1, 3.1 and 4.1. WhiteheadTorsionAndSCobordism §§4.1–4.2 then cite HilbertCubeManifolds (and HilbertCubeAndZSets §§3.1–3.2 for homogeneity and Anderson's extension theorem) instead of planning them, with this roadmap earlier in the merge order.

## C01 — In §1.2 the route for open subsets of `Q` cannot be read literally

Lines 120–123 make the homeomorphisms reindexings that fix "the first `k` coordinates", with `k` given by a continuous function on `U` that tends to infinity at the frontier. A continuous ℕ-valued function is constant on each component of `U`. On the connected set `U = Q ∖ {p}` it cannot tend to infinity at `p`. Also, a reindexing with one fixed `k` maps `U × Q` onto `U` only when `U` depends on its first `k` coordinates alone. You could say how `k` varies with the point (for instance, through an isotopy between consecutive reindexings, parametrised by a continuous real function), or keep only the citation.

## C02 — The route of §4.2 item 6 puts the cone point at the wrong end

The Conventions take the cone to be `TauCeti.MappingCylinder` of the map to a point. That construction glues `(1, x)` to the base (`TauCeti/Topology/Homotopy/MappingCylinder.lean`, the gluing condition of `lift`), and item 8 (line 403) collapses `X × {1}`. So `X × [1/2, 1] ⊆ C(X)` (line 389) contains the cone point: it is a smaller cone, not a product. Reflecting it about `X × {3/4}` would send the cone point to `X × {1/2}`. The route reads correctly with `X × [0, 1/2]`, reflected about `X × {1/4}`.

## C03 — `nonempty_homeomorph_prod_hilbertCube` follows in one term from the stability theorem

In `Suggested.lean`, lines 51–53 follow from `isNearHomeomorph_fst_prod_hilbertCube` (line 47) applied to the cover `{univ}`: `⟨(isNearHomeomorph_fst_prod_hilbertCube {univ} _).choose⟩` elaborates. As a target it asks nothing beyond line 47. If you keep it as the form that downstream users cite, say so in its docstring.

## C04 — Several targets cite a source with no theorem, section or page

§1.2 (line 114) cites Anderson–Schori and Chapman by title only. §2.2 (line 212) cites Toruńczyk by title only; the equivalence there rests on Theorem 1 and Lemma 1 (p. 34) and Remarks 2–3. §4.1 (line 293) cites West 1970 by title only. §6.1 (line 513) cites "West" without saying which of the five West papers in the references is meant. §6.2 (lines 538–541) cites Keller and Klee with no theorem or page. Add the theorem or section numbers.

## N01 — `Suggested.lean` imports three roadmaps' modules

Lines 4–6 import the `Suggested` modules of AbsoluteRetractsAndExtensors, CellLikeMapsAndNearHomeomorphisms and HilbertCubeAndZSets. The project's import rule for `Suggested.lean` allows only Mathlib and Tau Ceti modules, although several roadmaps on main import other roadmaps' modules (AdicEtaleGeometry, for example).

## N02 — The name `IsCellLikeMap.isNearHomeomorph` cannot be used with dot notation

The declaration on line 111 lives in `TauCetiRoadmap.HilbertCubeManifolds`, while `IsCellLikeMap` lives in the CellLikeMapsAndNearHomeomorphisms namespace, so `hf.isNearHomeomorph` does not resolve. A plain name such as `isNearHomeomorph_of_isCellLikeMap` would not suggest otherwise.

## Questions for the author

- §4.1 states West's relative mapping cylinder theorem for an arbitrary closed `A ⊆ X`. The usual argument presents `M(f, A)` as an adjunction space along the mapping cylinder of `f|A`, which needs `A` to be an ANR. The only use, in §4.2 item 5, takes `A = X`, which is a compact ANR. Does West (1975) assume that `A` is an ANR, or a Q-manifold factor? I could not read the paper.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1 Q-manifold ⇒ ANR (Lean l.42) | `M = PEmpty`, atlas `∅` | chart structure exists; imported ANR needs `r : PUnit → PEmpty`, none exists; probe derives `False` | false at ∅ | R01 |
| §1.1 products, open sets (Checks) | `Q × [0,1)`; uncountable sum of `Q` | `{x ∣ x 0 < 1}` open in `Q`; sum Hausdorff, not second countable, excluded | holds | — |
| §1.2 stability (l.47, l.52) | `M = Q`, `M = ∅`, `ℝ` in place of `M` | interleaving with `k` fixed: `ρ` distance `≤ Σ_{n≥k} 2^-(n+1) = 2⁻ᵏ`; ∅ trivial; `ℝ × Q ≇ ℝ` | holds; l.52 one term from l.47 | C03 |
| §1.2 route | `U = Q ∖ {p}` connected | ℕ-valued continuous `k` constant; cannot tend to ∞ at `p` | not literal | C01 |
| §1.3 unknotting (l.57) | `S¹ × Q` reflection; `Q ⊔ S¹ × Q` | degree −1 vs 1, not homotopic, extends as reflection × id; components `Q`, `S¹ × Q` not homeomorphic | holds | — |
| §1.3 Z-embeddings (l.67) | `A = ∅`; `M = ∅`, `A ≠ ∅` | empty map closed embedding, range ∅ Z-set; no proper map into ∅ | holds | — |
| §2.1 DCP and Checks | `[0,1]`, `Iᵐ`, `I⁰`, isolated point | maps within 1/4 contain `[1/4,3/4]`; cube maps cover centre; constants at isolated point inseparable | holds | — |
| §2.1 `X × Q` (l.94) | `X = ∅`; general `X` | Lebesgue number on compact images gives far coordinate `m`, set 0 and 1; ∅ vacuous (no maps from `Iⁿ`) | holds | — |
| §2.1 Q form (l.85) | both directions | ⇐ through section `Iⁿ → Q`; ⇒ through `f ∘ s ∘ π` and star refinement | holds | — |
| §2.2 (l.100) | `K = Iⁿ ⊕ Iⁿ : Type`; `X = I²` | injectivity of Z-embedding of sum gives disjoint ranges; map within 1/4 of id covers `(1/4,3/4)²`, not a Z-set | holds | — |
| §3.1 approximation (l.111) | `Q × [0,1] → [0,1]`; `Q → pt`; `M = ∅` | targets fail DCP; neither map a near-homeomorphism; `X = ∅` excluded by ANR hypothesis | holds | — |
| §4.1 West, polyhedra | triod, `S¹` | triod × Q ≅ Q; `π₁(S¹ × Q) = ℤ`, not `Q` | holds | question |
| §4.2 items 6–8 (l.121, 129, 135) | `X` = point, `[0,1]`, Cantor set, sine curve; cone end | `X × Q ≅ Q` for the first two; Cantor × Q not locally connected; `X × [1/2,1]` contains cone point at `t = 1` | hold; item 6 route mis-oriented | C02 |
| §5.1 (l.142) | `[0,1]`, dendrite, `Q ∨ Q`, ∅ | finite-dim fails DCP; wedge paths meet at wedge point; ∅ excluded by ANR hypothesis | holds | — |
| §5.2 (l.148, l.156) | point, `[0,1]`, `S¹ × Q`, Cantor set, ∅ | point and `[0,1]` fail DCP; `S¹ × Q` and Cantor set not ARs; ∅ fails retract hypothesis (no `C(Unit, ∅)`) | holds | — |
| §5.2 citation of (E) | `Q × [0,1)` | contractible Q-manifold, noncompact, so `≇ Q` | false sentence | R02 |
| §6.1 (l.169) | all `I`; triods; circles; almost all points | definition of `Q`; `(S¹)^ℕ` not ANR; `Nontrivial` for all `n` required | holds | — |
| §6.2 Keller (l.176) | `K = ∅`; finite-dim `K`; ℓ² ball | `∅ ⊆ ⊥` excluded by `hdim`; finite-dim `K` ≅ ball of span; weak ball compact metrizable | holds | — |
| §6.3 cones | `C(Q)` as conv of base and apex; `C([0,1])`; `M = ∅` | continuous bijection compact → Hausdorff; triangle ≅ `I²`; cone(∅) = point, ∅ not contractible | holds | R03 |
| headlines absent from Lean | four probe statements | all elaborate with `TauCeti.MappingCylinder` | statable, absent | R03 |
| §4.1/§3.1 vs WhiteheadTorsionAndSCobordism §§4.1–4.2 | objects compared | Q-manifolds, `X × Q` for finite complexes, cell-like maps between Q-manifolds in both | two owners | R04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | HilbertCubeAndZSets §1.1 | yes | yes | reindexing, products |
| 1.1 | HilbertCubeAndZSets §2.2 | yes | yes | points of `Q` are Z-sets, local nature |
| 1.1 | HilbertCubeAndZSets §3.2 | yes | yes | homogeneity |
| 1.1 | AbsoluteRetractsAndExtensors §3.1 | yes | yes | manifolds modelled on an ANR |
| 1.2 | HilbertCubeAndZSets §1.1 | yes | yes | reindexing |
| 1.2 | CellLikeMapsAndNearHomeomorphisms §1.1 | yes | yes | near-homeomorphisms |
| 1.2 | CellLikeMapsAndNearHomeomorphisms §1.2 | yes | yes | convergence criterion |
| 1.2 | CellLikeMapsAndNearHomeomorphisms §1.3 | yes | yes | Bing |
| 1.3 | HilbertCubeAndZSets §2.2 | yes | yes | Z-sets in ANRs |
| 1.3 | HilbertCubeAndZSets §2.3 | yes | yes | Z-embeddings in `Q` |
| 1.3 | HilbertCubeAndZSets §3.1 | yes | yes | extension theorem |
| 1.3 | AbsoluteRetractsAndExtensors §2.2 | yes | yes | homotopy extension |
| 1.3 | AbsoluteRetractsAndExtensors §2.3 | yes | yes | small homotopies |
| 1.3 | AbsoluteRetractsAndExtensors §5.1 | yes | yes | homotopy dense |
| 1.3 | CellLikeMapsAndNearHomeomorphisms §1.2 | yes | yes | — |
| 1.3 | CellLikeMapsAndNearHomeomorphisms §4.1 | yes | yes | fine homotopy equivalence |
| 2.1 | HilbertCubeAndZSets §1.1 | yes | yes | projections, sections |
| 2.1 | AbsoluteRetractsAndExtensors §2.1 | yes | yes | covers |
| 2.1 | AbsoluteRetractsAndExtensors §2.3 | yes | yes | — |
| 2.2 | HilbertCubeAndZSets §2.2 | yes | yes | statement 3 |
| 2.2 | HilbertCubeAndZSets §2.3 | yes | yes | Check |
| 2.2 | AbsoluteRetractsAndExtensors §2.2 | yes | yes | — |
| 2.2 | AbsoluteRetractsAndExtensors §2.3 | yes | yes | — |
| 3.1 | CellLikeMapsAndNearHomeomorphisms §1.3 | yes | yes | — |
| 3.1 | CellLikeMapsAndNearHomeomorphisms §2.2 | yes | yes | shrinkability ⇔ near-homeomorphism |
| 3.1 | CellLikeMapsAndNearHomeomorphisms §3.2 | yes | yes | projections cell-like |
| 3.1 | CellLikeMapsAndNearHomeomorphisms §4.2 | yes | yes | fine homotopy equivalence |
| 4.1 | HilbertCubeAndZSets §1.1 | yes | yes | — |
| 4.1 | HilbertCubeAndZSets §3.1 | yes | yes | — |
| 4.1 | CellLikeMapsAndNearHomeomorphisms §1.3 | yes | yes | — |
| 4.1 | CellLikeMapsAndNearHomeomorphisms §1.4 | yes | yes | Brown |
| 4.1 | CellLikeMapsAndNearHomeomorphisms §4.3 | yes | yes | collapse cell-like |
| 4.1 | AbsoluteRetractsAndExtensors §3.4 | yes | yes | unions, mapping cylinders |
| 4.1 | AlgebraicTopology §8.11 (main) | yes | yes | metric realization |
| 4.2 | HilbertCubeAndZSets §2.2 | yes | yes | statement 3 |
| 4.2 | HilbertCubeAndZSets §2.3 | yes | yes | embedding in `Q` |
| 4.2 | HilbertCubeAndZSets §3.1 | yes | yes | — |
| 4.2 | AbsoluteRetractsAndExtensors §1.3 | yes | yes | compact contractible ⇒ AR |
| 4.2 | AbsoluteRetractsAndExtensors §3.4 | yes | yes | cones are ARs |
| 4.2 | CellLikeMapsAndNearHomeomorphisms §3.1 | yes | yes | compact AR cell-like |
| 4.2 | CellLikeMapsAndNearHomeomorphisms §3.2 | yes | yes | products |
| 4.2 | CellLikeMapsAndNearHomeomorphisms §4.2 | yes | yes | lifting |
| 4.2 | CellLikeMapsAndNearHomeomorphisms §4.3 | yes | yes | collapse cell-like |
| 5.1 | CellLikeMapsAndNearHomeomorphisms §3.2 | yes | yes | — |
| 5.2 | HilbertCubeAndZSets §1.1 | yes | yes | `Q` is an AR |
| 5.2 | AbsoluteRetractsAndExtensors §1.1 | yes | yes | AR definition |
| 5.2 | AbsoluteRetractsAndExtensors §1.3 | yes | yes | — |
| 6.1 | AbsoluteRetractsAndExtensors §1.4 | yes | yes | countable products |
| 6.2 | AbsoluteRetractsAndExtensors §1.2 | yes | yes | convex sets AE |
| 6.2 | HilbertCubeAndZSets §1.1 | yes | yes | convex model |
| 6.3 | HilbertCubeAndZSets §1.1 | yes | yes | convex model |
| 6.3 | HilbertCubeAndZSets §3.2 | yes | yes | homogeneity |

Downstream use: Toruńczyk's characterisation of `Q` (§5.2, the title), 6 clauses: compact space → Mathlib `CompactSpace`; `Q` → HilbertCubeAndZSets §1.1 `HilbertCube`; homeomorphism → Mathlib `Homeomorph`; AR → AbsoluteRetractsAndExtensors §1.1 `IsAbsoluteRetract`; DCP → §2.1 `HasDisjointCells`; open covers and closeness → AbsoluteRetractsAndExtensors §2.1 `IsOpenCoverSet`, `CoverClose`.
Downstream use: characterisation of compact Q-manifolds (§5.1), 5 clauses: compact → `CompactSpace`; ANR → AbsoluteRetractsAndExtensors §1.1 / AlgebraicTopology §8.11 `IsAbsoluteNeighborhoodRetract`; Q-manifold → Conventions, Mathlib `ChartedSpace`; DCP → §2.1; cubes → Mathlib `Fin n → unitInterval`.
Downstream use: Toruńczyk's approximation theorem (§3.1), 6 clauses: Q-manifold → Conventions; locally compact separable → Mathlib `LocallyCompactSpace`, `SecondCountableTopology`; ANR → as above; DCP → §2.1; cell-like map → CellLikeMapsAndNearHomeomorphisms §3.2 `IsCellLikeMap`; near-homeomorphism → CellLikeMapsAndNearHomeomorphisms §1.1 `IsNearHomeomorph`.

- Source locators checked against the text: 4 (§§2.2, 3.1, 5.1, 5.2 against Toruńczyk 1980: Theorem 1, Lemmas 1 and 4, Remark 3, §1 (E) and (F); Torunczyk1980 lines 137–224); the scan read at printed p. 34.
- Library declarations opened at the pins: `TauCeti.MappingCylinder`, `TauCeti.MappingCylinder.lift`, `TauCeti.MappingCylinder.incl` (TauCeti/Topology/Homotopy/MappingCylinder.lean), `TauCeti.coveringDimension` (TauCeti/Topology/Dimension/Covering.lean), `Topology.IsClosedEmbedding.of_continuous_injective_isClosedMap` (Mathlib/Topology/Maps/Basic.lean); no Hilbert cube manifold, ANR or cell-like map declaration in either library.
- Supplier definitions read: `IsAbsoluteNeighborhoodRetract`, `IsAbsoluteRetract`, `IsOpenCoverSet`, `CoverClose`, `CoverHomotopic`, `IsCellLike`, `IsCellLikeMap`, `IsNearHomeomorph`, `IsFineHomotopyEquiv`, `HilbertCube`, `IsZSet`, `IsZEmbedding`.
- Cross-roadmap citations resolved: 52, all found and stating what is used (table above).
- Elaboration: `lake env lean` on `Suggested.lean` gives 18 `sorry` warnings and nothing else; `#check @` of all 18 declarations shows every binder in place and matches the README's generality (the compacta of §2.2 range over `Type`, which is harmless for the equivalence).
- Probes: empty-type counterexample (R01) elaborates; the one-term corollary (C03) elaborates; the four absent headlines (R03) elaborate. No other declaration closes with one tactic.
- Automatic checks: the one failed check (imports of roadmap modules, about form) is real (N01). Dependency check: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`.
- Ownership: Mathlib, Tau Ceti, main and the open heads searched for Q-manifolds, the disjoint cells property, Toruńczyk, Keller, Edwards, West's resolution and Miller's cone; only WhiteheadTorsionAndSCobordism shares objects.

Overlap check: read WhiteheadTorsionAndSCobordism (the only roadmap in the three closest lists; the on-main lists are empty); it shares Q-manifolds, `X × Q` for finite complexes and cell-like maps between Q-manifolds, whose owner should be HilbertCubeManifolds (R04).

Source independence: 7 passages compared with 1 source (Torunczyk1980: Conventions, Summary, §§2.2, 3.1, 5.1, 5.2 and the docstring of l.156); none shared beyond the forced wording of the definition; largest share West1977, about 13 of 40 locators; contents of West1977 could not be read; §4.2 cites it in the order (A9), 2.4, App. B, 3.1, 3.5, 4.1, which is not the paper's order and is forced by the items' uses.

Research link: Layers 3–5 are Toruńczyk's characterisation (Toruńczyk 1980), built on West's resolution of compact ANRs (West 1977); Toruńczyk applies it to the Curtis–Schori hyperspace theorem (his Appendix), and Chapman's topological invariance of Whitehead torsion uses Q-manifolds (WhiteheadTorsionAndSCobordism §4.3). This rests on Torunczyk1980 and the README.

Scope: mainstream mathematics — Toruńczyk, Fund. Math. 106 (1980), read on the journal scan via EuDML; West, Ann. of Math. 106 (1977), Chapman, AMS CBMS 28 (1976), West, Trans. AMS 150 (1970), from Toruńczyk's references; Keller, Math. Ann. 105 (1931), EuDML record; no cited source is the author's.

## Not verifiable

- van Mill, *Infinite-Dimensional Topology* (North-Holland 1989): paywalled; ScienceDirect refused the contents page. Locators in §§1.3, 2.2, 3.1, 4.1, 4.2, 5.1, 5.2, 6.1 and 6.2 not checked.
- Sakai, *Topology of Infinite-Dimensional Manifolds* (Springer 2020): paywalled. Locators in §§1.3, 3.1, 6.1, 6.2 and the scope not checked.
- West 1977 (Ann. of Math.) and Miller 1976 (Ann. of Math.): no open copy. Theorems 2.4, 3.1, 3.5, 4.1, (A1a), (A9) and Appendix B not checked.
- Chapman 1976 (AMS CBMS 28): no open copy. §1.2 and §1.3 not checked.
- Anderson–Schori 1969, West 1970 and Klee 1955 (Trans. AMS): the sources service got HTTP 403 from ams.org.
- West 1974 (Pacific J. Math.): msp.org is in no licence class. West 1971 and 1975 (General Topology Appl.): no open copy found.
- Keller 1931: only the EuDML record (venue and pages) was readable.

## Source issues

- **Error** in Torunczyk1980 at §1, item (E), p. 34: the source says every contractible Q-manifold is homeomorphic to the Hilbert cube, which fails for the noncompact `Q × [0, 1)`; it should be every compact contractible Q-manifold; affects nothing.

## For the human reviewers

- Not tested: the most-cited source, West 1977 (about 13 of 40 locators), and its table of contents could not be read, nor could van Mill 1989 or Sakai 2020. The wording and arrangement checks ran against Toruńczyk 1980 only.

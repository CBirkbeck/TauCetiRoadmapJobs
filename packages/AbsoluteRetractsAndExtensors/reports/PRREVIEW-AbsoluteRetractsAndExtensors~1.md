# Review of AbsoluteRetractsAndExtensors (pull request #7209 at f0552b3)
**Verdict:** needs changes

**Summary.** Needs changes. The Lean definitions of ANR and ANE use total maps `Z → X`, so they exclude the empty space that the README declares an ANR, and four theorems of `Suggested.lean` are false there; Dugundji's theorem in §1.2 and in Lean is false for an empty closed set, and the equiconnectedness criterion of §2.4 is false for the empty space. Further findings: a false Check in §3.3, a second owner of Dugundji's and Hanner's theorems in DiffeomorphismGroupsOfThreeManifolds §1.1, the adjunction-space headline missing from `Suggested.lean`, and an unowned embedding theorem behind the ENR converse of §2.4. There are five small corrections and three format notes; the human reviewers are asked about one thing, that Sakai's book, the source with the most locators, could not be read.

## R01 (P1) — The Lean ANR and ANE are not the README's: they exclude the empty space, and four theorems of `Suggested.lean` are false there

An implementer is asked to prove statements that are false. The Conventions say "The empty space is an ANR and an ANE", and the first Check of §1.1 relies on it. But `IsAbsoluteNeighborhoodRetract` (Suggested.lean line 38) asks for a total `r : Z → X`, and `IsAbsoluteNeighborhoodExtensor` (line 44) asks for a total `F : Z → Y`. When `X` is empty and `Z` is not, neither map exists. So the following are false at the empty space:

- `isAbsoluteNeighborhoodRetract_of_isEuclideanNeighborhoodRetract`, through Tau Ceti's instance `TauCeti.IsEuclideanNeighborhoodRetract.of_isEmpty`;
- `isAbsoluteNeighborhoodRetract_iff_isLocallyNConnected` at `X = Empty`, where `coveringDimension Empty = ⊥` and the right side holds vacuously;
- `isAbsoluteNeighborhoodRetract_of_iUnion_opens`, with the empty family on the empty space;
- `isAbsoluteNeighborhoodRetract_of_chartedSpace`, for the empty manifold modelled on a point.

The sibling roadmaps import these definitions, so the defect reaches them too. For example, HilbertCubeManifolds' `isAbsoluteNeighborhoodRetract_of_chartedSpace_hilbertCube` fails for the empty Q-manifold.

Elaborated against the built module, each of these closes. `hCE` is the closed embedding `Empty → PUnit`, proved in three lines.

```lean
theorem not_anr_empty : ¬ IsAbsoluteNeighborhoodRetract Empty := by
  rintro ⟨-, h⟩
  obtain ⟨U, r, -⟩ := h PUnit.{1} (fun e => e.elim) hCE
  exact (r PUnit.unit).elim
example : False := not_anr_empty
  (isAbsoluteNeighborhoodRetract_of_isEuclideanNeighborhoodRetract Empty)
example : False := not_anr_empty (isAbsoluteNeighborhoodRetract_of_iUnion_opens
  (X := Empty) (ι := Empty) (fun i => i.elim) (by ext x; exact x.elim) (fun i => i.elim))
```

**Fix.** Make the retraction and the extension continuous maps on the open set, as Tau Ceti's `TauCeti.NeighborhoodRetraction` does:

- ANR: `∃ (U : Set Z) (_ : IsOpen U) (hU : range e ⊆ U) (r : C(U, X)), ∀ x, r ⟨e x, hU ⟨x, rfl⟩⟩ = x`;
- ANE: `∃ (U : Set Z) (_ : IsOpen U) (hA : A ⊆ U) (F : C(U, Y)), ∀ a : A, F ⟨a, hA a.2⟩ = f a`.

With these, the four theorems hold at the empty space. `IsAbsoluteRetract` and `IsAbsoluteExtensor` need no change, because ARs and AEs are nonempty.

## R02 (P1) — Dugundji's theorem, as stated in §1.2 and in Lean, is false when the closed set is empty

§1.2 (line 135) concludes "there is `F : C(Z, E)` extending `f` with `range F ⊆ convexHull ℝ (range f)`". Take `A = ∅` and `Z` nonempty. Then `range f = ∅` and `convexHull ℝ ∅ = ∅`, while `range F` is nonempty.

In Lean, apply `exists_continuousMap_extension_range_subset_convexHull` with `Z = PUnit`, `A = ∅`, `E = ℝ` and `f = 0`. With `convexHull_empty`, this derives `False`; the probe elaborates.

The Summary's sentence "Every convex subset of a locally convex topological vector space has this extension property" (lines 13–15) fails in the same way for the empty convex set. The list of consequences in §1.2 and `Convex.isAbsoluteExtensor` correctly say "nonempty". The omission comes from Dugundji's Theorem 4.1 (p. 357) itself: its proof picks a point of `A` for each member of a cover of `X ∖ A` (see Source issues).

**Fix.** Add the hypothesis `A.Nonempty` to the README statement and to the Lean signature, and add "nonempty" to the Summary sentence. The bullet on the linear extension operator already has it.

## R03 (P2) — §2.4's characterisation of ARs by a global equiconnecting map fails for the empty space

§2.4 (lines 320–321) says that a metrizable space is an AR exactly when it is an ANR and equiconnected by an equiconnecting map defined on all of `X × X`. This fails for the empty space:

- the empty space is an ANR (Conventions);
- `TauCeti.IsEquiconnecting univ l` holds vacuously on `Empty × Empty`, since every field speaks of points of `X` or of `W`;
- the empty space is not an AR (Check of §1.1).

**Fix.** Write "a nonempty metrizable space is an AR if and only if …". This is also what the route needs: with a second point fixed, the equiconnecting map gives the contraction.

## R04 (P2) — The first Check of §3.3 is false: the canonical map of that cover is constant on `[0, 1/4]` and on `[3/4, 1]`

The cover is `[0, 1/2)`, `(1/4, 3/4)`, `(1/2, 1]`. A point of `[0, 1/4]` lies only in the first member. So every partition of unity subordinate to the cover has `φ₁ = 1` there, and the canonical map sends all of `[0, 1/4]` to the first vertex. Likewise it sends `[3/4, 1]` to the third vertex and `1/2` to the middle one. The map is onto the two-edge path but not injective.

So the claim that the canonical map "is a homeomorphism onto it … and `v` can be taken to be its inverse" (lines 424–426) is false for every such partition of unity.

**Fix.** Say that the canonical map maps onto the path and collapses the two end intervals to the end vertices. Say that the domination needs a separately chosen `v`, for instance a piecewise linear map that sends each vertex into its member.

## R05 (P2) — Dugundji's theorem for locally convex spaces and Hanner's open cover theorem have a second owner, DiffeomorphismGroupsOfThreeManifolds §1.1

Two roadmaps now own the same statements, and neither cites the other.

**The other roadmap.** Pull request #4019 adds DiffeomorphismGroupsOfThreeManifolds. At its head, §1.1 (README lines 145–155) states:

- Dugundji's theorem for metrizable locally convex spaces;
- that convex sets and their open subsets are metric ANRs;
- Hanner's open cover theorem for separable metrizable spaces, and that manifolds modelled on such spaces are ANRs.

Its Scope and ownership (line 1184) claims "the Fréchet form of Dugundji's theorem and Hanner's theorem (§1.1)". DiffeomorphismGroupsOfThreeManifolds is earlier in the merge order.

**This roadmap.** It owns the same statements in greater generality: §1.2 (line 133), §3.1 (line 339, including the bullet that manifolds are ANRs), and its Scope and ownership (lines 629 and 634).

**Fix** (the same author has both). Either:

- place this roadmap before DiffeomorphismGroupsOfThreeManifolds in the merge order (its only roadmap supplier is AlgebraicTopology, on main), and let that roadmap's §1.1 cite §§1.2 and 3.1 here; or
- cite DiffeomorphismGroupsOfThreeManifolds §1.1 here for the metrizable and separable cases, and state only the generalisations.

## R06 (P2) — The adjunction-space theorem, a Summary headline, can be stated at the pins but is missing from `Suggested.lean`

The Summary (line 28) lists "A metrizable adjunction space of ANRs along an ANR is an ANR" (§3.4) as a headline. The module docstring names only the simplicial-complex statements as left out (lines 16–20). Mathlib's pushouts in `TopCat` can carry the statement; the following elaborates against the module:

```lean
noncomputable abbrev adj {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (A : Set X)
    (f : C(A, Y)) : TopCat :=
  pushout (TopCat.ofHom ⟨Subtype.val, continuous_subtypeVal⟩ : TopCat.of A ⟶ TopCat.of X)
    (TopCat.ofHom f)
theorem adj_anr {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsAbsoluteNeighborhoodRetract X) (hY : IsAbsoluteNeighborhoodRetract Y) {A : Set X}
    (hA : IsClosed A) (hA' : IsAbsoluteNeighborhoodRetract A) (f : C(A, Y))
    (hm : TopologicalSpace.MetrizableSpace (adj A f)) :
    IsAbsoluteNeighborhoodRetract (adj A f) := by sorry
```

**Fix.** State it, in universe-polymorphic form, or name it in the docstring with the carrier that is missing.

## R07 (P2) — The converse in §2.4 rests on an embedding theorem that no layer, supplier or library provides

§2.4 (lines 317–319) says that a locally compact, second countable ANR of finite covering dimension "embeds as a closed subset of some `EuclideanSpace ℝ (Fin m)`". That is the Menger–Nöbeling embedding theorem for finite-dimensional separable metrizable spaces, combined with a one-point compactification to get the closed form.

Nothing supplies it:

- the *Needs:* line (lines 323–326) cites only Tau Ceti's ENRs and covering dimension and §§1.1, 1.3;
- neither pinned library has the theorem: Tau Ceti's `Topology/Dimension/` has no embedding result, and Mathlib's `exists_embedding_euclidean_of_compact` is for manifolds;
- no roadmap on main or in the open pull requests states it.

**Fix.** Either state the embedding theorem here as a target with a locator in a dimension-theory text (for example Hurewicz–Wallman, *Dimension Theory*, Chapter V), or move the converse to the scope paragraph as not covered.

## C01 — The Check of §3.2 says the Cantor set is `𝒰`-dominated by a finite discrete space, which §3.2's own definition rules out

Every homotopy in the Cantor set is stationary. So `v ∘ u` is `𝒰`-homotopic to the identity only if it equals the identity, which is impossible through a space with `2ⁿ` points (lines 395–397). The same sentence's "but not `𝒰`-homotopic to it" shows what was meant.

A wording that would be right: "there are `u`, `v` through a discrete space with `2ⁿ` points with `v ∘ u` `𝒰`-close to the identity, but the Cantor set is not `𝒰`-dominated through them".

## C02 — The Check of §2.3 does not support its conclusion

The antipodal map and the reflection are each at distance exactly `1/2` from the identity at some point, so the hypothesis `dist (f t) (g t) < δ` with `δ = 1/2` excludes them. Maps at pointwise distance less than `1/2` are joined through short arcs, with tracks of diameter less than `1/2`. The examples (lines 304–307) therefore show that "distance at most the diameter" fails, not that `δ` cannot be the diameter.

Either say that, or replace the Check with: for small `ε`, `δ` must be at most `ε`, since every track contains both `f t` and `g t`.

## C03 — Several targets have no locator although a source the README cites states them

- §1.3 and §4.3 (AR ⇔ contractible ANR ⇔ ANR that is `Cⁿ` for every `n`): Dugundji 1958, Theorem 12.4 (p. 240).
- §4.2: Dugundji 1958, Theorems 15.1 and 15.2 (p. 244), with `n ≥ dim Y`.
- §4.1 cites Dugundji 1958 without theorem numbers:
  - for the extension theorem, Theorems 3.2 and 9.1 (pp. 232, 238). They are stated with `dim (Z ∖ A) ≤ n + 1`, of which the README's `dim Z ≤ n + 1` is a special case;
  - for the last bullet, Theorem 5.1 (p. 234).
- §1.2's linear extension operator: Dugundji 1951, Theorem 5.1 (p. 360).
- §1.4 and A. H. Stone's star-refinement theorem in §2.1 have no locator, and both citations of Hanner lack theorem numbers.

## C04 — Three library pointers do not resolve at the pinned Mathlib

- `EMetric.exists_continuous_real_forall_closedBall_subset` (Needs of §2.1, line 238) is `Metric.exists_continuous_real_forall_closedBall_subset`, in `Mathlib/Topology/MetricSpace/PartitionOfUnity.lean`.
- The file `Mathlib/Topology/MetricSpace/EMetricParacompact.lean` (supplier contracts, line 675) is `Mathlib/Topology/EMetricSpace/Paracompact.lean`.
- `LocPathConnectedSpace` (§4.1, lines 475 and 487) is a deprecated alias of `LocallyPathConnectedSpace`.

## C05 — Four declarations of `Suggested.lean` ask an implementer for nothing

- `IsAbsoluteRetract.isAbsoluteNeighborhoodRetract` (line 62) closes with one term; the probe elaborated.
- `IsAbsoluteExtensor.of_retract` (line 90) closes with one term; the probe elaborated.
- `IsAbsoluteRetract.nonempty` (line 66) is the boundary case that the Conventions derive in one line.
- `IsHomotopyDense.dense` (line 284) is an API fact of §5.1.

If they are kept as sanity checks of the definitions, say so in their docstrings. Otherwise they belong in the README as API bullets.

## N01 — `Convex.isAbsoluteExtensor` (line 106) is declared in the root namespace, and the sibling roadmaps import this module

A name inside `TauCetiRoadmap.AbsoluteRetractsAndExtensors` would not collide with a later Mathlib or Tau Ceti declaration.

## N02 — `∂Iⁿ` in §5.2 is not defined in the Conventions, which define only `Iⁿ`

Mathlib's `Cube.boundary` is the carrier.

## N03 — `isAbsoluteNeighborhoodRetract_of_chartedSpace` (line 214) puts the model `H` and the manifold `M` in one universe

The README's statement has no such restriction.

## Questions for the author

- For Sakai's book, the README gives §4.9 for the first edition and §4.15 for the second, and says that §§6.1–6.13 carry the same numbers in both editions. Which edition were the §6.x locators read in? I could open neither: both are Springer books behind a sign-in.
- Toruńczyk 1978: does Theorem 2.3 state (a) ⇔ (d) ⇔ (e) for every metrizable `X`, as §5.2 says, and does Theorem 2.4 contain the sublemma on approximating maps from ANRs that §5.2 uses? I could not read the paper: its DOI page is on a host the sources service does not classify.
- Hanner 1951: which theorems are meant? DiffeomorphismGroupsOfThreeManifolds cites Theorem 3.3 for the open cover theorem. Is the domination theorem stated there only for separable spaces? Only Springer's paywalled page is reachable.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Lean ANR/ANE (lines 35–45) | `X = Empty`, `Z = PUnit` | closed embedding exists; no `r : PUnit → Empty`; README: ∅ is ANR | mismatch | R01 |
| 1.1 AR, AE nonempty | `X = ∅`, `Z` a point | ∅: needs `pt → ∅`, none, so not AR; point: `r = id` | holds | — |
| 1.1 Checks | `{0,1} ⊂ I`; `S¹ ⊂ D²` | retraction `I → {0,1}` would disconnect `I`; no retraction of the disc | true | — |
| 1.2 Dugundji | `A = ∅`, `Z = pt`, `E = ℝ`; `A = {0,1}` | ∅: `convexHull ∅ = ∅` vs `{F ()}`, gives False; `{0,1}`: `t ↦ (1−t)a + tb` in `[a,b]` | false at `A = ∅` | R02 |
| 1.2 Check 2 | path through `(1/2, 1)` | `(1/2, 1)` not on segment `[(0,0),(1,0)]` | true | — |
| 1.3 AR ⇔ contractible ANR | ∅; comb space | ∅: both sides false (`ContractibleSpace` ⇒ nonempty); comb: contractible, not locally connected at `(0,1)` | true (Dugundji 1958 Th 12.4) | C03 |
| 1.4 products | `(S¹)^ℕ`; `{0,1}^ℕ`; empty factor | no factor AR, so not ANR; Cantor set not ANR; empty factor excluded by `Nonempty` | true | — |
| 2.1 star transitivity | `f t, g t ∈ V₁`; `g t, h t ∈ V₂` | `V₂` meets `V₁` at `g t`, so `V₁ ∪ V₂ ⊆ star 𝒱 V₁ ⊆ U` | true | — |
| 2.1 Checks on `ℝ` | `x, x+1/2`; `x, x+2` | some `n ∈ (x−1/2, x+1)`; an open interval of length 2 cannot hold points 2 apart | true | — |
| 2.1 metric converse | `r_z < ε(z)/4`, `ε > ε(z)/2` on ball | `d(y,y′) < 2r_z < ε(z)/2 < ε(y)` | true | — |
| 2.2 controlled HET | `H(s,z) = H′(sφ z, z)` | `H(s,a) = h(s,a)`; `φ z = 0` gives constant track; `z ∈ V` track in `U_a` | true | — |
| 2.2 Check, circle | `h` winds once | square boundary: `0 + 1 − deg G − 0 = 0`, `deg G = ±1`; constant `h` gives 0 | true | — |
| 2.2 Check, comb | `G(1/n) = (1/n,1)`, `G 0 = (0,1)` | path between teeth meets base at `x_n → 0`; height 0 ≠ 1 | true | — |
| 2.3 small homotopies | arbitrary `T`; `f = g` on a set | `H(s,t) = l(f t, g t, s)`, `l(x,x,s) = x` | true | — |
| 2.3 Check, circle | antipodal; reflection | each at distance exactly 1/2 somewhere; excluded by `< 1/2` | conclusion unsupported | C02 |
| 2.4 AR ⇔ ANR + global LEC | `X = ∅` | `IsEquiconnecting univ l` vacuous; ∅ ANR, not AR | false at ∅ | R03 |
| 2.4 ENR ⇒ ANR (Lean) | `Empty`, `of_isEmpty` | yields ANR `Empty`; `not_anr_empty` closes; False | false in Lean | R01 |
| 2.4 converse | locally compact separable, `dim < ∞` | needs Menger–Nöbeling embedding; no provider at pins or roadmaps | unowned | R07 |
| 3.1 Hanner (Lean) | `X = ι = Empty` | `⋃ = ∅ = univ`; hypotheses vacuous; conclusion false (elaborated) | false in Lean | R01 |
| 3.1 charted (Lean) | `M = Empty`, `H = PUnit` | `ChartedSpace` with empty atlas built; yields ANR `Empty` (elaborated) | false in Lean | R01 |
| 3.2 controlled transitivity | `v ∘ G ∘ u`, then concatenation | tracks in `V`; union in `star 𝒱 V₁ ⊆ U` | true | — |
| 3.2 Check, Cantor | `2ⁿ` clopen pieces | homotopies stationary; `v ∘ u ≃ id` only if equal | first clause false | C01 |
| 3.3 Check 1 | `[0,1/2), (1/4,3/4), (1/2,1]` | `x ∈ [0,1/4]` only in `U₁`: `φ₁ = 1`, `u` constant; `u(1/2) = v₂` | false | R04 |
| 3.3 Check 2 | two arcs, two-component overlap | nerve an edge; `id_{S¹}` would be null | true | — |
| 3.4 Checks | `I` split at 1/2; `S¹` two arcs; `I/({0}∪{1/n})` | ARs, AR union; `S⁰` not AR; quotient is the Hawaiian earring | true | — |
| 4.1 Kuratowski–Dugundji | `dim Z ≤ n+1`; `X = ∅` | special case of Dugundji 1958 Th 3.2, 9.1; ∅: LCⁿ true, Cⁿ false, no extension from `A = ∅ ⊂ pt` | true | C03 |
| 4.1 Checks | `Sⁿ`; Hawaiian earring | `Sⁿ` is `C^{n−1}`, not `Cⁿ`; earring LC⁰, not LC¹ at wedge | true | — |
| 4.2 finite dimension | `Sⁿ`; earring; `X = Empty` (Lean) | `Sⁿ` ANR not AR; earring not ANR; Lean: left false, `IsLocallyNConnected Empty` vacuous | README true; Lean false at ∅ | R01 |
| 4.3 | Warsaw circle; ∅ | Warsaw: all `Cⁿ`, not ANR, not contractible; ∅ excluded by `Nonempty` in `C⁰` | true | — |
| 5.1 Checks | `(0,1) ⊂ [0,1]`; `ℚ ⊂ ℝ` | `(1−t)x + t/2 ∈ [t/2, 1−t/2]`; `ℚ` not path connected | true | — |
| 5.1 homotopy equivalence | `r = h(1,·)` | `h(I × A) ⊆ A` since `h(0,a) = a`, so `r ∘ i ≃ id_A` | true | — |
| 5.2 Check, plane | `ℝ² ∖ {0}`, `n = 1, 2` | `π₁(D², D² ∖ 0) = 0`; `π₂(D², D² ∖ 0) ≅ ℤ` | true | — |
| 5.2, 2 ⇒ 1 last step | `γ(x,t) = t` | `d(H(t,x′), x) < t + d(x′,x) → 0` | true | — |
| Summary, adjunction headline | Lean via `TopCat` pushout | elaborates (statement above) | absent | R06 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AlgebraicTopology §8.11 | yes (8.11a, main) | yes | metric ANR/ANE without separability; Kuratowski–Wojdysławski embedding; Dugundji for normed spaces |
| 1.2 | AlgebraicTopology §8.11 | yes | yes | Dugundji for convex subsets of normed spaces, values in the convex hull |
| 1.3 | AlgebraicTopology §8.11 | yes | yes | diagonal neighbourhood and connecting homotopy |
| 1.4 | AlgebraicTopology §8.11 | yes | yes | finite products of ANRs; connecting homotopy |
| 2.2, 2.3 | AlgebraicTopology §8.11 | yes | yes | ANE; maps close in the diagonal neighbourhood homotopic, relative form |
| 2.4 | AlgebraicTopology §8.11 | yes | yes | diagonal neighbourhood, homotopy constant on the diagonal, as `TauCeti.IsEquiconnecting` |
| 3.1, 3.2 | AlgebraicTopology §8.11 | yes | yes | open subsets of ANRs; ANR API |
| 3.3 | AlgebraicTopology §8.11 | yes | yes | nerves, metric realization an ANR, domination |
| 3.4, 4.2, 5.2 | AlgebraicTopology §8.11 | yes | yes | ANR API |
| 4.3 | AlgebraicTopology §8.11 | yes | yes | Dowker's comparison of weak and metric realizations |
| Scope | AlgebraicTopology §8.11 | yes | yes | `C(X, Y)` an ANR for compact `X` |

- Source locators checked against the text: 12 in all. In Dugundji 1951: Theorems 4.1, 4.2, 5.1 and 7.1. In Dugundji 1958: Theorems 3.2, 5.1, 9.1, 12.1, 12.4, 14.3, 15.1 and 15.2. Theorem 15.1's `n ≥ dim Y` was read on the page image.
- Library declarations opened at the pins, 22 in all:
  - Tau Ceti: `IsEquiconnecting`, `LocallyEquiconnectedSpace`, its `locallyContractibleSpace` and `of_retract`, `NeighborhoodRetraction`, `IsEuclideanNeighborhoodRetract` and its `of_isEmpty`, `coveringDimension`, `coveringDimension_le_iff`, `HasCoveringDimensionLE`, `MappingCylinder`, `mkCyl_one`;
  - Mathlib: `ContractibleSpace`, `LocallyContractibleSpace` (the classical notion), `lebesgue_number_lemma_of_metric`, `generalized_tube_lemma`, `exists_continuous_zero_one_of_isClosed`, `LocallyConvexSpace`, `ChartedSpace`, `MetrizableSpace`, `Cube.boundary`, `HomotopyRel`.
- Cross-roadmap citations resolved: AlgebraicTopology §8.11, from 14 sections, on main. The four sibling roadmaps cite §§1.1–5.2, and every one exists.
- Automatic checks: all passed. The four section binders flagged as dropped (on `Refines`, `star`, `StarRefines`, `CoverClose`) are harmless, since these use no topology.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 26 `sorry` warnings and nothing else.
  - The `#check @` types of all declarations were compared with the README. Mismatches: the ANR/ANE at ∅ (R01), Dugundji (R02), the universe in the charted-space theorem (N03).
  - Probes: four theorems and Dugundji's theorem derive `False`; two declarations close with one term; the adjunction statement elaborates.
- Dependency check: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`. Nothing changes outside the pull request's five folders.
- Ownership: Mathlib and Tau Ceti at the pins have no absolute retracts, extensors, Dugundji theorem, star refinements, cover-controlled homotopies or homotopy dense sets. Tau Ceti's `HasHomotopyExtensionProperty` is the cofibration property of a pair, not Borsuk's theorem for ANR targets.
- Downstream use: the Z-set characterisation (HilbertCubeAndZSets §2.2, 2 ⇔ 4), 7 clauses:
  - ANR `X`: §1.1 and AlgebraicTopology §8.11a, Lean `IsAbsoluteNeighborhoodRetract` (wrong at ∅, R01);
  - closed `A`: Mathlib `IsClosed`;
  - homotopy dense: §5.1 `IsHomotopyDense`;
  - open `U`: Mathlib `IsOpen`;
  - `Iⁿ`, `∂Iⁿ`: Conventions and Mathlib `Cube.boundary` (N02);
  - homotopy rel `∂Iⁿ`: Mathlib `ContinuousMap.HomotopyRel`;
  - the equivalence: §5.2 (not in Lean; Toruńczyk not read).
- Downstream use: Toruńczyk's characterisation of `ℓ²` (HilbertSpaceManifolds §4.3), 4 clauses:
  - Polish: Mathlib `PolishSpace`;
  - AR: §1.1 `IsAbsoluteRetract`, sound since ARs are nonempty;
  - discrete approximation property: HilbertSpaceManifolds §4.1, using §2.1 `CoverClose`;
  - route inputs: §§2.2, 2.3 and 3.3; the metric realization is AlgebraicTopology §8.11a's, with no Lean carrier at the pins.
- Downstream use: Q-manifolds are ANRs (HilbertCubeManifolds §1.1), 3 clauses:
  - `ChartedSpace HilbertCube M`: Mathlib;
  - `Q` an AR: §§1.2 and 1.4;
  - local-to-global: §3.1 `isAbsoluteNeighborhoodRetract_of_chartedSpace`, which is false for the empty manifold under the present ANR (R01).

Overlap check: read DiffeomorphismGroupsOfThreeManifolds, MetrizationTheorems, PeanoContinuaAndHahnMazurkiewicz, AlgebraicTopology (on main and in its open revisions) and InjectiveMetricSpacesAndTightSpans.
- Metric ANRs and ANEs, Dugundji's theorem for normed spaces and uncontrolled domination are owned by AlgebraicTopology §8.11a and cited.
- Dugundji's theorem for locally convex spaces and Hanner's open cover theorem have two owners, DiffeomorphismGroupsOfThreeManifolds §1.1 and this roadmap (R05).
- MetrizationTheorems owns A. H. Stone's σ-discrete refinements, a different statement from §2.1's star refinements.
- Nothing is shared with PeanoContinuaAndHahnMazurkiewicz.
- Injective metric spaces are excluded by this roadmap's Scope.

Source independence: 9 passages compared with 2 sources (Dugundji 1951: Theorems 4.1, 5.1; Dugundji 1958: Theorems 3.2, 5.1, 9.1, 12.1, 14.3, 15.1–15.2), against §§1.1, 1.2, 3.3, 4.1 and 4.2 and two Lean docstrings; no wording is shared beyond what the mathematics forces. The largest share is Sakai's, 12 of about 24 locators. Its contents could not be read; the README's own Sakai locators run 6.1, 6.4, 6.3, 6.2, 6.6, 4.9, 6.5, 6.11–6.12 across Layers 1–5, not in order. Independent as far as checked.

Research link: Layers 2, 3 and 5 (cover-controlled homotopies, Hanner's theorems, homotopy dense subsets) are the inputs of Toruńczyk's characterisation of ℓ²-manifolds (Toruńczyk, Fund. Math. 1978) and of the Hilbert-cube and ℓ² characterisations stated by the four sibling roadmaps. This rests on the README's Summary and §5.2 and on that paper's title.

Scope: mainstream mathematics — Dugundji, Pacific J. Math. 1 (1951) and Compositio Math. 13 (1956–58), both read from the journal pages; Hanner, Ark. Mat. 1 (1951) and Toruńczyk, Fund. Math. 101 (1978), both via Crossref; Sakai, Springer 2013 (Crossref); van Mill, North-Holland 1989. No author matches the pull request's author.

## Not verifiable

- Sakai, *Geometric Aspects of General Topology* (§§2.6, 4.9/4.15, 6.1–6.6, 6.11–6.12, 7.12): Springer, 2013 and 2026; the publisher's page redirects to a sign-in.
- van Mill, *Infinite-Dimensional Topology* (Chapter 1 and Chapter 5 sections): North-Holland book, no open copy.
- Hanner, Ark. Mat. 1 (1951): the DOI resolves only to Springer's paywalled page.
- Toruńczyk, Fund. Math. 101 (1978), Theorems 2.3 and 2.4: the DOI landing page is on impan.pl, a host the sources service does not classify.
- Michael 1954, Borsuk 1967 and Hu 1965 are cited without locators and were not fetched.

## Source issues

- **Error** in Dugundji 1951 at Theorem 4.1, p. 357 (and Corollary 4.2, p. 358): the source states an extension with values in the convex hull of `f(A)` with no nonemptiness hypothesis, and calls every convex set an absolute retract; it should assume `A`, respectively `C`, nonempty, because for empty `A` in a nonempty space no such extension exists; affects a stated result.
- **Misprint** in Dugundji 1958 at Theorem 12.4, p. 240: the proof labels its last step "3 ⇒ 4" though only three properties are listed; it should be "3 ⇒ 1"; affects nothing.
- **Gap** in Dugundji 1958 at Theorem 12.4, p. 240: with Definition 8.1 the empty space is `C^∞` and an ANR for metric spaces but not an AR; the theorem should assume `Y` nonempty; affects a stated result.

## For the human reviewers

- Not tested: Sakai, *Geometric Aspects of General Topology* (Springer 2013; a 2026 edition exists), carries 12 of about 24 README locators. Neither its text nor its table of contents could be read, so parts 1 and 2 of the source check were not made against it.

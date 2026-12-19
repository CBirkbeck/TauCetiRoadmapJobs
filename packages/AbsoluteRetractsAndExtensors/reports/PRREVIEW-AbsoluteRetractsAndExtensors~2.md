# Review of AbsoluteRetractsAndExtensors (pull request #7209 at 041d594)
**Verdict:** needs changes

**Summary.** Needs changes, for one reason. All seven findings of the previous review are repaired, and no statement of the README or of `Suggested.lean` was found false at this head. One finding remains: the Summary's headline that characterises ANRs by controlled domination by simplicial complexes (§3.3) is missing from `Suggested.lean`, although it can be stated at the pins with Tau Ceti's simplicial realization and one short definition; the module docstring's reason for leaving it out is not right. There are one small correction and three format notes, none blocking. The human reviewers are asked about one thing: Sakai's book, the source with the most locators, could not be read.

## R01 (P2) — The simplicial domination headline of §3.3 can be stated at the pins and is missing from `Suggested.lean`

The Summary lists as a headline: "A metrizable space is an ANR exactly when, for every open cover `𝒰`, it is dominated by a simplicial complex through maps whose composite is joined to the identity by a homotopy with tracks in members of `𝒰`" (README lines 25–28, the characterisation of §3.3). `Suggested.lean` does not state it. Its module docstring (lines 18–20) says that simplicial complexes and their metric realizations are the AlgebraicTopology roadmap's, and so the statements that mention them are not restated. An implementer therefore has no acceptance statement for the result that Layer 3 is built to reach, and that §4.3 and §5.2 use.

The carrier is at the pins. Tau Ceti's `AbstractSimplicialComplex.Realization` (`TauCeti/AlgebraicTopology/SimplicialComplex/Realization/Basic.lean`) is the set of barycentric points of finite support, with the weak topology. The metric topology of the Conventions is, on that set, the coarsest topology that makes the barycentric coordinates continuous: for points with nonnegative coordinates of sum 1, coordinatewise convergence to a point of finite support gives convergence in `Σ_v |a_v − b_v|`. So one definition with a real body is enough. The following elaborates against the module, with `sorry` as the only warning once the definition is made an `abbrev`:

```lean
def metricTopology {ι : Type u} (K : AbstractSimplicialComplex ι) :
    TopologicalSpace K.Realization :=
  TopologicalSpace.induced (fun a v => (a : ι →₀ ℝ) v) inferInstance
theorem isANR_iff_dominated {X : Type u} [TopologicalSpace X] [MetrizableSpace X] :
    IsAbsoluteNeighborhoodRetract X ↔ ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 →
      ∃ (ι : Type u) (K : AbstractSimplicialComplex ι),
        @IsCoverDominatedBy X _ 𝒰 K.Realization (metricTopology K) := by sorry
```

**Fix.** State the characterisation in `Suggested.lean` in this or an equivalent form (the distance of the Conventions may be used for the definition instead), import the Tau Ceti module, and correct the docstring's sentence. The Conventions' entry on simplicial complexes and the list "From Tau Ceti" would then name `AbstractSimplicialComplex.Realization` as the carrier whose points the metric realization shares; the weak realization that the route of §4.3 uses is this declaration.

## C01 — §1.4 still carries no source locator, and the two citations of Hanner carry no theorem number

The product theorem of §1.4 (a countable product of nonempty metrizable spaces is an ANR exactly when every factor is an ANR and almost all are ARs) is a headline of the Summary and cites nothing. §3.1 and §3.2 cite Hanner's paper as a whole ("Hanner, the same paper"). A reader cannot check the hypotheses against a source. Sakai's Chapter 6, which the README already cites, is the natural place for the product theorem; the open cover theorem and the domination theorem each have a number in Hanner's paper.

## N01 — Two Lean statements fix universes that the README does not

`isAbsoluteNeighborhoodRetract_of_forall_isCoverDominatedBy` takes the dominating ANR in the universe of `X` (`Y : Type u`), and `adjunctionSpace` takes `X` and `Y` in one universe. The second is forced by the pushout in `TopCat`; the first could quantify over `Type v`, which makes the theorem stronger. A sentence in each docstring would say so.

## N02 — "every closed or open ball" in §1.2 (line 151) means balls of positive radius

Mathlib's `Metric.ball x 0` and `Metric.closedBall x r` with `r < 0` are empty, and the empty space is not an AR. "Every closed ball of radius at least `0` and every open ball of positive radius" would be exact.

## N03 — The cone in §3.4 (line 463) is not defined, and the two usual definitions differ on the empty space

As the mapping cylinder of `X → point` the cone of the empty space is a point, an AR; as the quotient of `X × unitInterval` by `X × {1}` it is empty, not an AR. Saying that the cone is the mapping cylinder of the map to a point settles it.

## Verified sound

Earlier findings, at this head:

- R01 (Lean ANR and ANE excluded the empty space): repaired. Both definitions now take `r : C(U, X)` and `F : C(U, Y)` on the open set (lines 37–49); a probe proving `IsAbsoluteNeighborhoodRetract Empty` elaborates.
- R02 (Dugundji's theorem false for empty `A`): repaired. §1.2 says "`A ⊆ Z` closed and nonempty", the Lean statement has `hAne : A.Nonempty`, the Summary says "nonempty", and a Check gives the counterexample.
- R03 (global equiconnecting criterion false for the empty space): repaired. §2.4 says "A nonempty metrizable space is an AR if and only if …", with a Check.
- R04 (false Check in §3.3): repaired. The Check now says the canonical map "maps onto the path and is not injective"; the new claim about the piecewise linear `v` was recomputed (row below).
- R05 (second owner in DiffeomorphismGroupsOfThreeManifolds §1.1): repaired. Scope and ownership gives the metrizable and separable forms to that section and says that §1.2 and §3.1 "state the forms for every locally convex space, every metrizable space and every charted space modelled on an ANR, which contain them".
- R06 (adjunction headline absent): repaired. `adjunctionSpace` and `isAbsoluteNeighborhoodRetract_adjunctionSpace` are stated (lines 230–247).
- R07 (unowned embedding theorem behind the converse of §2.4): repaired. The converse is removed from §2.4, and Scope and ownership says it "is not part of this roadmap".
- C01–C05 and N01–N03 of the previous review: all applied (the Cantor set Check, the circle Check, the locators of Dugundji 1958, the three library names, the four one-line declarations removed, the namespace of the convex-set theorem, `∂Iⁿ` in the Conventions, the universes of the charted-space theorem). §1.4's locator and Hanner's theorem numbers remain (C01 above).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Lean ANR, ANE (lines 37–49) | `X = Empty`, any `Z` | `U = ∅`, `r : C(∅, Empty)` exists; README: ∅ is an ANR | agree | — |
| 1.1 AR, AE nonempty | `X = ∅`, `Z` a point | needs `pt → ∅`: none, not AR; point: `r = id` | holds | — |
| 1.1 AR ⇔ AE, universes | `X : Type u`, `Z : Type w` | convex set `C ⊆ ℓ∞(X)` in `Type u`; Dugundji has no universe bound on `Z` | holds | — |
| 1.2 Dugundji | `A = ∅` (excluded); `A = {0,1} ⊂ I` | `convexHull ∅ = ∅`; `t ↦ (1−t)a + tb ∈ [a,b]` | true with `A.Nonempty`; Dugundji 1951 Th. 4.1 p. 357 | — |
| 1.2 linear operator | `E = ℝ`, bounded `f` | source: `φ(f) = Σ λ_U f(a_U)`, additive, norm-preserving (Th. 5.1 p. 360) | supported | — |
| 1.2 "closed or open ball" | radius `0`, negative | `ball x 0 = ∅`, not AR | degenerate wording | N02 |
| 1.3 AR ⇔ contractible ANR | ∅; comb space | ∅: both sides false; comb: contractible, not locally connected at `(0,1)` | true; Dugundji 1958 Th. 12.4 p. 240 | — |
| 1.4 products | `(S¹)^ℕ`; `{0,1}^ℕ`; empty factor | no factor AR, not ANR; Cantor set not ANR; excluded by `Nonempty` | true; no locator | C01 |
| 2.1 star refinement | Dugundji 1958 2.1, 2.2 p. 230 | metric ⇒ paracompact; paracompact ⇒ star refinement | supported | — |
| 2.1 star transitivity | `f t, g t ∈ V₁`; `g t, h t ∈ V₂` | `V₁ ∪ V₂ ⊆ star 𝒱 V₁ ⊆ U` | true | — |
| 2.1 Checks | `x, x+1/2`; `x, x+2`; `(1/(n+2), 1/n)` | integer in `(x−1/2, x+1)`; length-2 open interval; cover of `(0,1)` with `1/n ∈` member `n−1` | true | — |
| 2.2 controlled extension | `A = ∅`; comb space | `A = ∅`: constant homotopy, needs a cover; comb: `G(x_n)` at height 0, `G(0)` at height 1 | true | — |
| 2.3 small homotopies | diagonal neighbourhood `W`, `l(x,x,s) = x` | `V_x × V_x ⊆ W`, `l(V_x × V_x × I) ⊆ U` by compactness of `I` | true | — |
| 2.3 Check, circle | reflection `z ↦ z̄`, circumference 1 | arc distance `2θ ≤ 1/2`, equality at `±i`; degree −1 | true | — |
| 2.4 ENR ⇒ ANR | `X = ∅`; Tau Ceti's definition | retract of an open set of `ℝⁿ` via `C(X, nhd)`, `C(nhd, X)`; ∅ is ANR | true | — |
| 2.4 AR ⇔ ANR + global map | ∅ (excluded); AR | extend over `X×X×{0,1} ∪ Δ×I ⊂ X×X×I` | true | — |
| 2.4 locally contractible | Mathlib's `LocallyContractibleSpace` | the classical notion (null-homotopic inclusions), not `StronglyLocallyContractibleSpace` | true | — |
| 3.1 Hanner, charted spaces | `X = ι = Empty`; `M = ∅` | ∅ is ANR; chart sources open, homeomorphic to opens of `H` | true | — |
| 3.2 transitivity | `v ∘ G ∘ u`, then `v ∘ u ≃ id` | both tracks contain `v u x`; union in `star 𝒱 V ⊆ U` | true | — |
| 3.3 Check 1 | `x ∈ (1/4,1/2)`, `x ≤ 1/4`, `x = 1/2` | `v u x = φ₂(x)/2`; `<1/2`: track in `[0,1/2)`; `=1/2`: track `[x,1/2] ⊂ (1/4,3/4)` | true | — |
| 3.3 characterisation (Lean) | probe statement | elaborates with Tau Ceti's `Realization` and an induced topology | statable, absent | R01 |
| 3.4 unions | AR case: `X`, `X₀` AR | `r : X₂ → X₀` extends `id`; `id ∪ r : X → X₁` retraction | true | — |
| 3.4 adjunction | `X = ∅`; `Y = ∅`; compact; proper `f` | pushout `= Y`; `= X`; compact Hausdorff second countable; quotient map perfect | true | — |
| 3.4 cone | `X = ∅` | mapping cylinder: point (AR); quotient: ∅ (not AR) | depends on definition | N03 |
| 3.4 Check | `I/({0} ∪ {1/n})` | circles of length `1/n − 1/(n+1)` at one point: Hawaiian earring | true | — |
| 4.1 Kuratowski–Dugundji | `X = ∅`; `dim Z ≤ n+1` | ∅: `LCⁿ` true, extension to `U = ∅`; `Cⁿ` false, no map `pt → ∅`; source has `dim(Z∖A) ≤ n+1` | true; Dugundji 1958 Th. 3.2, 9.1 | — |
| 4.1 small homotopies | Dugundji 1958 Th. 5.1 p. 234 | `dim X ≤ n`, common member of the refinement, tracks in members of the cover | supported | — |
| 4.1 dimension | Tau Ceti's `HasCoveringDimensionLE` | arbitrary open covers, order `≤ d+1`: Dugundji's definition (p. 230) | agree | — |
| 4.2 finite dimension | `X = Empty`; `Sⁿ`; earring | `dim = ⊥`, ANR and `LCⁿ` both true; AR and `Cⁿ` both false; Th. 15.1, 15.2 p. 244 | true | — |
| 4.3 | Warsaw circle; ∅ | all `Cⁿ`, not ANR; ∅ excluded by `Nonempty` | true; Th. 12.4 | — |
| 5.1 transfer | `A` dominated by `X` | restrict to open `X′ = ⋃ W′ ⊇ A`; tracks from `A` stay in `A ∩ W′` | true | — |
| 5.1 Checks | `(0,1) ⊂ [0,1]`; `ℚ ⊂ ℝ` | `(1−t)x + t/2 ∈ [t/2, 1−t/2]`; `ℚ` not path connected | true | — |
| 5.2, 2 ⇒ 1 | `γ(x,t) = t` | `d(H(t,x′), x) < t + d(x′,x) → 0` | true | — |
| 5.2 Checks | `[0,1] ∖ {1/2}`; `ℝ² ∖ {0}` | path must cross `1/2`; `π₂(D², D² ∖ 0) ≅ ℤ` | true | — |
| Lean, Hanner domination | `Y : Type u` | README has no universe bound | narrower hypothesis | N01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1 | AlgebraicTopology §8.11 | yes (block 8.11a, main) | yes | metric ANR and ANE without separability; Kuratowski–Wojdysławski embedding; ANR ⇔ ANE |
| 1.2 | AlgebraicTopology §8.11 | yes | yes | Dugundji for convex subsets of normed spaces, values in the convex hull |
| 1.3, 1.4 | AlgebraicTopology §8.11 | yes | yes | diagonal neighbourhood with connecting homotopy; finite products |
| 2.2, 2.3, 2.4 | AlgebraicTopology §8.11 | yes | yes | ANE; homotopy constant on the diagonal; close maps homotopic, relative form |
| 3.1, 3.2 | AlgebraicTopology §8.11 | yes | yes | "open-neighborhood" property read as open subsets of ANRs |
| 3.3, 4.3 | AlgebraicTopology §8.11 | yes | yes | nerves, metric realization an ANR, Dowker's comparison, domination |
| 3.4, 4.2, 5.2 | AlgebraicTopology §8.11 | yes | yes | ANR API |
| Scope | DiffeomorphismGroupsOfThreeManifolds §1.1 | yes (open pull request, earlier in the merge order) | yes | Dugundji for metrizable locally convex spaces; Hanner for separable spaces; separable manifolds |

- Source locators checked against the text: 11. Dugundji 1951 (`Dugundji51` lines 155–158, 201–204, 259–269): Theorem 4.1 p. 357, Corollary 4.2, Theorem 5.1 p. 360. Dugundji 1958 (`Dugundji58` lines 65–68, 154–164, 252–260, 394–400, 476–480, 627–633, 653–671): 2.1–2.2 p. 230, Theorems 3.2 p. 232, 5.1 p. 234, 9.1 p. 238, 12.4 p. 240, 14.3, 15.1–15.2 p. 244. The extraction prints `>` in 15.11 and 15.21; the previous review read `≥` on the page image, and the paper's introduction (item III) agrees.
- Library declarations opened at the pins: `TauCeti.IsEquiconnecting`, `TauCeti.LocallyEquiconnectedSpace` with its `locallyContractibleSpace`, `LocallyPathConnectedSpace` and `SemilocallySimplyConnectedSpace` instances, `TauCeti.NeighborhoodRetraction`, `TauCeti.IsEuclideanNeighborhoodRetract`, `TauCeti.HasCoveringDimensionLE`, `TauCeti.coveringDimension`, `TauCeti.MappingCylinder`, `TauCeti.UnreducedSuspension`, `AbstractSimplicialComplex.Realization` and its topology, `TauCeti.IsTriangulable`; Mathlib `LocallyContractibleSpace`, `StronglyLocallyContractibleSpace`, `AbstractSimplicialComplex`.
- Cross-roadmap citations resolved: AlgebraicTopology §8.11 on main; DiffeomorphismGroupsOfThreeManifolds §1.1 at its open head. The four sibling roadmaps cite §§1.1–3.4, 5.1 and 5.2 of this one; every id exists.
- Automatic checks: all passed. Nothing changes outside the pull request's five folders.
- Elaboration: `Suggested.lean` elaborates with 23 `sorry` warnings and nothing else. The `#check @` types were compared with the README; the only differences are the universes of N01. The four definitions flagged as having lost a section binder (`Refines`, `star`, `StarRefines`, `CoverClose`) use no topology.
- One-tactic probes on six theorems (AR ⇒ AE, star refinements, ANR ⇒ locally equiconnected, ENR ⇒ ANR, the AR transfer, homotopically trivial ANRs): none closes.
- Dependency check: `depcheck: 48 roadmaps, 160 edges, 0 problem(s)`.
- Ownership: neither pinned library has absolute retracts, extensors, star refinements, cover-controlled homotopies or homotopy dense sets.
- Downstream use: the Z-set characterisation (HilbertCubeAndZSets §2.2), 7 clauses: ANR `X` → §1.1 and AlgebraicTopology §8.11a, Lean `IsAbsoluteNeighborhoodRetract`; closed `A` → Mathlib `IsClosed`; homotopy dense → §5.1 `IsHomotopyDense`; open `U` → Mathlib `IsOpen`; `Iⁿ`, `∂Iⁿ` → Conventions, Mathlib `Cube.boundary`; homotopy rel `∂Iⁿ` → Mathlib `ContinuousMap.HomotopyRel`; the equivalence → §5.2.
- Downstream use: Toruńczyk's characterisation of `ℓ²` (HilbertSpaceManifolds §4.3), 4 clauses: Polish → Mathlib `PolishSpace`; AR → §1.1 `IsAbsoluteRetract`; discrete approximation property → HilbertSpaceManifolds §4.1 with §2.1 `CoverClose`; route inputs → §§2.2, 2.3, 3.3, whose Lean form is R01.
- Downstream use: Q-manifolds are ANRs (HilbertCubeManifolds §1.1), 3 clauses: `ChartedSpace` → Mathlib; `Q` an AR → §§1.2, 1.4; local-to-global → §3.1 `isAbsoluteNeighborhoodRetract_of_chartedSpace`, now true for the empty manifold.

Overlap check: read DiffeomorphismGroupsOfThreeManifolds, MetrizationTheorems, PeanoContinuaAndHahnMazurkiewicz, WhiteheadTorsionAndSCobordism, TopologicalManifolds, AlgebraicTopology, ArcwiseConnectedness and GraphsOfSpaces. Metric ANRs, ANEs, Dugundji's theorem for normed spaces and uncontrolled domination: AlgebraicTopology §8.11a, cited. Dugundji's theorem for metrizable locally convex spaces and Hanner's theorem for separable spaces: DiffeomorphismGroupsOfThreeManifolds §1.1, named in Scope and ownership, with the general forms owned here. TopologicalManifolds and WhiteheadTorsionAndSCobordism cite those owners and state nothing of this roadmap's. Nothing else is shared.

Source independence: 11 passages compared with 2 sources (Dugundji 1951: Theorems 4.1, 4.2, 5.1; Dugundji 1958: 2.1–2.2, Theorems 3.2, 5.1, 9.1, 12.4, 14.3, 15.1, 15.2) against §§1.2, 1.3, 2.1, 3.3, 4.1, 4.2, 4.3 and three Lean docstrings, none shared beyond what the mathematics forces; largest share Sakai, 12 of about 27 locators, whose text and contents could not be read; contents compared with Dugundji 1958 (its §§3–15 run `LCⁿ`, `Cⁿ`, convex sets, polytopes, ANR and AR, realizations, domination, finite dimension; the layers do not follow it): independent as far as checked.

Research link: Layers 2, 3 and 5 (cover-controlled homotopies, Hanner's theorems, homotopy dense subsets) are the inputs of Toruńczyk's characterisation of ℓ²-manifolds (Toruńczyk, Fund. Math. 1978) and of the Hilbert-cube and ℓ² characterisations stated by the four sibling roadmaps. This rests on the README's Summary and §5.2.

Scope: mainstream mathematics — Dugundji, Pacific J. Math. 1 (1951) and Compositio Math. 13 (1958), both read from the journal's pages; Hanner, Ark. Mat. 1 (1951), Toruńczyk, Fund. Math. 101 (1978) and Sakai, Springer 2013, as the previous round verified through Crossref. No author matches the pull request's author.

## Not verifiable

- Sakai, *Geometric Aspects of General Topology* (§§2.6, 4.9/4.15, 6.1–6.6, 6.11–6.12, 7.12): a Springer book with no open copy.
- van Mill, *Infinite-Dimensional Topology* (Chapters 1 and 5): a North-Holland book with no open copy.
- Hanner, Ark. Mat. 1 (1951): only the publisher's paywalled page is reachable.
- Toruńczyk, Fund. Math. 101 (1978), Theorems 2.3 and 2.4, with the labels (a), (b), (d), (e) that §5.2 quotes: not readable from a host the sources service knows.
- Michael 1954, Borsuk 1967 and Hu 1965 are listed without locators and were not fetched.

## Source issues

- **Error** in Dugundji 1951 at Theorem 4.1, p. 357 (and Corollary 4.2, p. 358): the source states an extension with values in the convex hull of `f(A)` with no nonemptiness hypothesis, and calls every convex set an absolute retract; it should assume `A`, respectively `C`, nonempty, because for empty `A` in a nonempty space no such extension exists; affects a stated result.
- **Misprint** in Dugundji 1958 at Theorem 12.4, p. 240: the proof labels its last step "3 ⇒ 4" though only three properties are listed; it should be "3 ⇒ 1"; affects nothing.
- **Gap** in Dugundji 1958 at Theorem 12.4, p. 240: with Definition 8.1 the empty space is `C^∞` and an ANR for metric spaces but not an AR; the theorem should assume `Y` nonempty; affects a stated result.

## For the human reviewers

- Not tested: Sakai, *Geometric Aspects of General Topology* (Springer 2013, with a second edition), carries 12 of about 27 README locators. Neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.

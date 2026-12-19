# Review of HilbertSpaceManifolds (pull request #7209 at 6e363da)
**Verdict:** needs changes

**Summary.** Needs changes, for one defect introduced by the repair: the ANR predicate that `Suggested.lean` now restates takes the retraction as a function on the whole ambient space, so the empty space is not an ANR, and the first theorem of the file (an `ℓ²`-manifold is an ANR) is false for the empty manifold, which the README counts as an `ℓ²`-manifold. Both findings of the previous review are repaired, and the new routes of §§4.2, 5.1, 5.2 and 5.3 check out. There is one small correction and no format note. Nothing is left for a human beyond one unread book.

## R01 (P1) — The restated ANR predicate excludes the empty space, so `isAbsoluteNeighborhoodRetract_of_chartedSpace_l2` is false for the empty manifold

An implementer cannot prove the first theorem of `TauCetiRoadmap/HilbertSpaceManifolds/Suggested.lean`, and the predicate is not the supplier's, although the Conventions say it restates it.

`IsAbsoluteNeighborhoodRetract` (lines 38–41) asks for `∃ (U : Set Z) (r : Z → X), IsOpen U ∧ range e ⊆ U ∧ ContinuousOn r U ∧ ∀ x, r (e x) = x`. For `X` empty and `Z` a point there is no function `Z → X` at all. The supplier's predicate (AbsoluteRetractsAndExtensors `Suggested.lean`, and its copies in CellLikeMapsAndNearHomeomorphisms and HilbertCubeAndZSets) takes `r : C(U, X)`, and its docstring says this is so that the empty space is an ANR, as AbsoluteRetractsAndExtensors (Conventions) states. The README here says "the empty space is an `ℓ²`-manifold" (Conventions) and "`M` is an ANR" (§1.1). The following elaborates at the pin with no error:

    theorem not_isANR_empty : ¬ IsAbsoluteNeighborhoodRetract PEmpty.{1} := by
      rintro ⟨_, h⟩
      obtain ⟨U, r, -⟩ := h PUnit (fun x => x.elim)
        ⟨Topology.IsEmbedding.of_subsingleton _, by simp [Set.range_eq_empty]⟩
      exact (r PUnit.unit).elim
    noncomputable example : ChartedSpace L2 PEmpty.{1} := ChartedSpace.empty L2 PEmpty

`PEmpty` is metrizable and separable by instance, so `isAbsoluteNeighborhoodRetract_of_chartedSpace_l2` at `M = PEmpty` asserts what `not_isANR_empty` refutes. The same predicate also silently narrows the hypotheses `hX` of `nonempty_chartedSpace_prod_l2`, `nonempty_chartedSpace_l2_iff` and `IsCellLikeMap.nonempty_chartedSpace_l2` to nonempty `X`, where the README includes the empty space.

Smallest change: write the predicate as the supplier does, `∃ (U : Set Z) (_ : IsOpen U) (hU : range e ⊆ U) (r : C(U, X)), ∀ x, r ⟨e x, hU (mem_range_self x)⟩ = x`.

## C01 — The two-sided completeness route of §5.3 rests on a group structure on the completion that is named only by "(Raikov)"

The route says the completion of `(G, ρ)` "carries a topological group structure extending that of `G` (Raikov)" and cites the proof of Corollary 2.2 of Banakh and Repovš "for both facts". That proof calls the fact well known and does not prove it. Mathlib's group structure on a completion (`Mathlib/Topology/Algebra/GroupCompletion.lean`) is for commutative groups, and no roadmap states the non-commutative case. As the target is this roadmap's own, an implementer has to prove the step here; say so, for instance by adding to the target: products and inverses of `ρ`-Cauchy sequences are `ρ`-Cauchy, so multiplication and inversion extend continuously to the completion.

## Questions for the author

- §1.3, Z-set unknotting: is "any `𝒱` whose fourfold star refines `𝒰` serves" the constant of Anderson and McCharen, Theorem 4.2? The text could not be read.
- §5.1, convex sets: does statement (b) of the abstract of Dobrowolski and Toruńczyk assume only "not locally compact", as written? The paper is paywalled.

## Verified sound

Previous findings at this head. R01 (two owners of Birkhoff–Kakutani and of discrete families): repaired; §5.3 now reads "exists by LocallyCompactGroupsAndGleasonYamabe §0.3", the Conventions read "the notion of MetrizationTheorems §1.1 for the index type `ℕ`", and both are in the supplier contracts. R02 (four unowned inputs): repaired; Eidelheit's theorem, the metric cone and closed rays are targets with locators or routes, and Weil's theorem is replaced by the targets "two-sided completeness" and "no small ball is totally bounded" (C01 above for one step). C01 (half-space Check): repaired, "hence to `[0, 1) × ℓ²`, an open subset of `[0, 1] × ℓ²`". C02: repaired for §§3.1 and 4.3 (Theorems 4.3, 3.2, Corollary 3.4; statement (i), p. 248); §§1.2, 2.1, 5.3 still cite the paper alone, texts I could not read. C03: repaired (§2.4 and §4.1 on the lines). C04, N01, N02: repaired (Mathlib alone imported; every declaration named in the README).

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| Lean `IsAbsoluteNeighborhoodRetract` | `X = PEmpty`, `Z = PUnit` | no function `PUnit → PEmpty`; supplier's `C(∅, PEmpty)` exists | not the supplier's object (R01) |
| 1.1 `M` is an ANR (Lean) | `M = PEmpty` | hypotheses hold by instance and `ChartedSpace.empty`; conclusion refuted in Lean | false (R01) |
| 1.1 Polish; Checks | `∅`, `ℓ²`, half-space, `Q` | half-space `≅ [0,1) × ℓ²` open in `[0,1] × ℓ²`; `Q` compact | holds |
| 1.2 stability | `M = ∅`, `s`, `ℝ` | `∅ → ∅`; interleavings within `2⁻ᵏ`; `ℝ × ℓ² ≇ ℝ`, excluded | holds |
| 1.3 compact ⇒ Z-set | `K = {0}`, `f : Q → ℓ²` | `K − range f` compact, nowhere dense; `f + aₙ` misses `K` | holds |
| 1.3 Z-embeddings, unknotting, negligibility | `A = ∅`; `M = ∅`; hyperplane | empty map, `IsZSet ∅` by `id`; `H = id`; hyperplane complement disconnected | hold |
| 2.1, 2.2 | `∅`; `S¹ × ℓ²`; `ℝ` vs `ℝ²` | `U = ∅`; `≅ (ℝ² ∖ 0) × ℓ²`; finite dimension excluded | hold |
| 3.1 factor theorem | point, `S¹`, `ℚ`, Cantor set | `ℓ²`; `π₁ = ℤ`; not complete; not locally connected | holds |
| 4.1 DAP, no compact neighbourhoods | `ℝ`; cover `{int K, X ∖ {x}}`, `f n ≡ x`; `X = ∅` | all ranges in compact `K`, not discrete; vacuous for `∅` | holds |
| 4.1 cube form | `Q` ⇔ `I^k` | `ρ(s_k p_k x, x) ≤ 2⁻ᵏ`, star refinement needs paracompactness | holds for metrizable `X` |
| 4.2 metric cone | inversion at `p`, radius `√2` | `x ∈ S`: `⟪y, p⟫ = 1 + 2(⟪x,p⟫ − 1)/(2 − 2⟪x,p⟫) = 0`; `x = 0 ↦ −p`, `⟪y,p⟫ = −1` | route sound; uses §§1.1, 2.2 only, no circle |
| 4.2 characterisation, fine domination | `∅`, point, `ℓ²_f`, `ℝ × ℓ² → ℝ` | `ℓ²_f` σ-compact, not Polish; projection not proper; proper `p : ∅ → ℝ` has no `q` | holds |
| 4.3 characterisation of `ℓ²` | `ℝ`, `S¹ × ℓ²`, `ℕ^ℕ`, `∅` | AR without DAP; DAP, not AR; `c'ₙ = cₙ↾kₙ ⌢ n` with minimal `kₙ` is closed discrete; `∅` not AR | iff holds |
| 5.1 Banach route | Riesz vector `x`, `dist(x, F) = 1`, `‖x‖ < 3` | `‖g − f‖ < α/4 + 3α/4`; `dist(gₙ y, F) = α(fₙ y)/4` | holds |
| 5.1 general case | `E₀`, `q`, `σ` | `x ↦ (q x, x − σ(q x))`, inverse `(y, z) ↦ σ y + z`; `E₀` Polish AR | holds |
| 5.2 Lemma, closed rays, reduction | hedgehog `J(ω)` alone; `ℝ ↪ [0,∞)²` | hedgehog has no closed ray, product of two does; `t ↦ (t⁺, t⁻)` closed | holds |
| 5.3 two-sided completeness, small balls | closed ball `W` | `d(1, g⁻¹) = d(g, 1)`; `ρ = d(x,y) + d(x⁻¹,y⁻¹)`, Cauchy subsequence twice | holds |
| 5.3 separated cubes | `3δ`-separated `S`, compact `(range f)⁻¹ a` | `d(f p · s, a) = d(s, (f p)⁻¹ a)`; two points within `1.5δ` of one centre are `< 3δ` apart | holds |
| 5.3 group theorems | `ℝⁿ`, `ℤ^ℕ`, `S¹ × ℝ^ℕ`, `ℚ`, homeomorphisms of `[0,1]` | locally compact; not ANR; `≅ S¹ × ℓ²`; not Polish; convex in `C[0,1]` | hold |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 4.1 | MetrizationTheorems §1.1 | yes (open new roadmap) | yes: discrete family, locally finite, disjoint, closures discrete | any index type |
| 5.3 | LocallyCompactGroupsAndGleasonYamabe §0.3 | yes (open new roadmap) | yes: left-invariant metric, Hausdorff first countable | |
| 5.3 | AbsoluteRetractsAndExtensors §§1.1, 1.2, 2.4 | yes | yes: ANRs locally path connected in §2.4 | |
| 1.1 | AbsoluteRetractsAndExtensors §§1.2, 3.1; HilbertCubeAndZSets §§1.2, 4.1, 4.2 | yes | yes | |
| 1.2 | HilbertCubeAndZSets §§1.2, 4.2; CellLikeMapsAndNearHomeomorphisms §§1.1–1.3 | yes | yes | |
| 1.3 | HilbertCubeAndZSets §§2.1, 2.2, 3.1, 4.1, 4.2; AbsoluteRetractsAndExtensors §§2.2, 2.3, 5.1; CellLikeMapsAndNearHomeomorphisms §§1.2, 1.3 | yes | yes | |
| 2.1, 2.2 | AlgebraicTopology §8.11 (main); AbsoluteRetractsAndExtensors §3.3; HilbertCubeAndZSets §4.2 | yes | yes | |
| 3.1 | AbsoluteRetractsAndExtensors §§1.1, 1.3; CellLikeMapsAndNearHomeomorphisms §4.1 | yes | yes | |
| 4.1 | HilbertCubeAndZSets §§1.1, 2.2, 4.2; AbsoluteRetractsAndExtensors §2.1 | yes | yes | |
| 4.2 | CellLikeMapsAndNearHomeomorphisms §§1.1, 1.3, 4.1, 4.2; HilbertCubeAndZSets §2.2; AbsoluteRetractsAndExtensors §§2.2, 2.3, 3.3 | yes | yes | |
| 4.3, 5.1, 5.2 | AbsoluteRetractsAndExtensors §§1.1–1.4; HilbertCubeAndZSets §4.2 | yes | yes | |

- Source locators checked this round: 12. Torunczyk1981: statement (i) (line 48, p. 248), Lemma 2.2 (line 105), Theorem 4.1 (line 323), Remark 4.2 (line 271), Theorem 5.1 Lemma (line 320) and the closed-ray step with [14] (lines 352–353, p. 258), Appendix case 3° with Eidelheit, [10] p. 184 (lines 426–428). Torunczyk1985: Theorem B1, the cone and [5] (lines 61–68), Remark B2 (line 55), §C.1 (line 62). BanakhRepovs: proof of Corollary 2.2 (lines 203–206), Lemmas 4.4, 4.5, 5.1 (lines 369–399). The 31 of the previous round were not reopened.
- Library declarations opened at the pin: `QuotientAddGroup.isOpenMap_coe` (`Mathlib/Topology/Algebra/Group/Quotient.lean`), `isOpenMap_iff_lowerHemicontinuous` (`Mathlib/Topology/Semicontinuity/Hemicontinuity.lean`), `LowerHemicontinuous.exists_continuous_selection` (`Mathlib/Topology/Semicontinuity/Michael.lean`; paracompact normal source, complete first countable locally convex target), `ChartedSpace.empty` (`Mathlib/Geometry/Manifold/ChartedSpace.lean`).
- Dependency check: `depcheck: 48 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the pull request's five folders changes.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 22 `sorry` warnings, nothing else. The elaborated types of all declarations were compared with the README; no binder is lost (the manifold instances are in each type). One-tactic probes were not rerun; by reading, no statement restates a definition.
- Headlines: all eight of the Summary are stated in Lean; the docstring says every one is statable.

Downstream use: characterisation of `ℓ²` (§4.3), 5 clauses: space → Mathlib; `≃ₜ L2` → Mathlib `lp`; Polish → Mathlib `PolishSpace`; AR → AbsoluteRetractsAndExtensors §1.1; DAP → §4.1 with MetrizationTheorems §1.1 and HilbertCubeAndZSets §1.1.

Downstream use: characterisation of `ℓ²`-manifolds (§4.2), 4 clauses: Polish → Mathlib; ANR → AbsoluteRetractsAndExtensors Conventions (the Lean restatement differs at the empty space, R01); `ChartedSpace L2` → Mathlib; DAP → §4.1.

Downstream use: Dobrowolski–Toruńczyk (§5.3), 6 clauses: `Group`, `IsTopologicalGroup`, `PolishSpace`, `LocallyCompactSpace` → Mathlib; ANR → AbsoluteRetractsAndExtensors §1.1; `ChartedSpace L2 G` → Mathlib; route: invariant metric → LocallyCompactGroupsAndGleasonYamabe §0.3, completeness and separation → targets of §5.3.

Overlap check: read WhiteheadTorsionAndSCobordism, CantorSetAndCompactMetricSpaces, MetrizationTheorems and LocallyCompactGroupsAndGleasonYamabe; discrete families are owned by MetrizationTheorems §1.1 and invariant metrics by LocallyCompactGroupsAndGleasonYamabe §0.3, both cited here; nothing else shared.

Source independence: 8 passages compared with 3 sources (Toruńczyk 1981 and 1985, Banakh–Repovš), none shared beyond runs of six words that the mathematics forces; largest share Toruńczyk 1981, about 16 of about 60 locators; contents compared with Toruńczyk 1981 §§1–6: independent (Layers 1–3 have no counterpart, §4.2 merges its §§2–4). Sakai's table of contents could not be read.

Research link: Toruńczyk's characterisation (Layer 4) is the tool by which groups and homogeneous spaces are recognised as Hilbert manifolds: Dobrowolski–Toruńczyk 1981, Banakh–Zarichnyi 2008, Banakh–Repovš 2009 (Corollary 2.3). Rests on README §5.3 and on Banakh–Repovš §§1–2, read.

Scope: mainstream mathematics — headlines stated in Toruńczyk, Fund. Math. 86 (1974), 111 (1981), 125 (1985), venues read on the scans' running heads, and Dobrowolski–Toruńczyk, Topology Appl. 12 (1981), by DOI in the previous round. Infinite-dimensional topology; no cited author is the pull request's author; lowest rung is Mathlib's `lp`, `PolishSpace`, `ChartedSpace`.

## Not verifiable

- Anderson–Schori 1969, Anderson–McCharen 1970, Henderson–Schori 1970, Cutler 1969, Henderson 1975 (AMS journals): the publisher's site refuses the fetch.
- Henderson 1970 and 1971, Chapman 1971, Curtis–Vo-Thanh-Liem 1979, Dobrowolski–Toruńczyk 1981 (Elsevier): paywalled; cited by locator only.
- Sakai 2020, Bessaga–Pełczyński 1975 (p. 184 read only as Toruńczyk 1981 gives it), Kadec 1967, Banakh–Zarichnyi 2008: no legal copy read.

## Source issues

- **Misprint** in Torunczyk1981 at §5 and the Appendix to §6, pp. 256–260: the source says 5.2 and 5.2(a) for the product theorem it prints as Theorem 5.1; it should be 5.1 and 5.1(a); affects nothing.
- **Error** in Torunczyk1981 at Lemma 2.2, p. 251: the source says the collapse `π_K` is a near-homeomorphism for every Z-set `K`; it should be for every strong Z-set; affects a stated result; corrected in print at Toruńczyk 1985, Theorem B1 and §C.

## For the human reviewers

- Sakai, *Topology of Infinite-Dimensional Manifolds* (Springer 2020), cited by section in eight sections, could not be read; its table of contents was not set beside the layers.

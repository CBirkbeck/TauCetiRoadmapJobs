# Review of LengthSpacesAndPointedLimitsDictionary (pull request #6314 at 5119d04)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons that both concern the ultralimits added since the last review; the mathematics of the new sections (1.7, 2.5, the recognition of cones in 3.2, 3.6) was checked line by line and no false statement, Check or route was found. First, the general ultralimit of pointed spaces along an ultrafilter, with its completeness theorem, is now owned twice: here in 1.7 and in the open roadmap ContinuousRankLatticesAndFiltrationsPartII, which states it in Lean. Second, the Lean file calls the ultralimit headlines not statable, although they are statable with the device the file already uses for the cone. There are two small corrections and two format notes, none blocking, and one sourcing fact for the human reviewers.

## R01 (P2) — The ultralimit of pointed spaces along an ultrafilter, with its completeness, has two owners: 1.7 here and 6.2 of ContinuousRankLatticesAndFiltrationsPartII

Two roadmaps would each have the library build the same carrier and prove the same theorem, and an implementer of either cannot tell which is the one to build on. Scope and ownership (line 1352) claims "ultralimits of pointed metric spaces along an ultrafilter and their comparison with pointed Gromov–Hausdorff limits". The open pull request #7002, ContinuousRankLatticesAndFiltrationsPartII, claims in its own scope (`TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartII/README.md`, line 1203) "rescaled ultralimits of pointed pseudometric spaces along any ultrafilter, with their completeness for countably incomplete ultrafilters or complete factors", defines them in its 6.2 (line 641) as the `SeparationQuotient` of the families with `|s_i|·d(x_i, o_i)` bounded on a member of `𝒰`, and declares `AdmissibleFamily` and `exists_pseudoMetricSpace_admissibleFamily` in its `Suggested.lean`. With `s_i = 1` that is 1.7 word for word: the same bounded families, the same pseudometric `lim_𝒰 d(x_i, x′_i)`, the same quotient, and the same completeness statement (1.7, *Completeness*, against its 6.2 (b): complete if the factors are for `𝒰`-almost all `i`, or if `𝒰` is countably incomplete), with the same Checks (`ℚ` along a principal and along a non-principal ultrafilter). For metric factors and `s_i ≠ 0` its rescaled ultralimit is the ultralimit of 1.7 of the rescalings of 2.1 by `|s_i|`. That roadmap's text on its neighbours (its line 1242) still describes this roadmap as having no ultralimit without properness. Neither README names the other for this object.

This roadmap is the earlier of the two in the merge order, and the other already takes 2.1 from it, so the general carrier belongs here and the other should cite 1.7. What this pull request has to do for that to be possible: say in Scope and ownership that 1.7 is the general carrier and that the rescaled ultralimit with scales `s_i` is 1.7 applied to the rescalings of 2.1 (one sentence, or one API bullet in 1.7 or 2.5 for arbitrary scales along an arbitrary ultrafilter, which 2.5 has only for sequences that converge); and either give 1.7 the two things the other statement has and 1.7 lacks (pseudometric factors, and scales that may vanish), or say in one clause that they are left out. The other roadmap then replaces its 6.2 (a) and (b) by a citation; that change is in its own pull request, and the two should be made together.

## R02 (P2) — The ultralimit headlines are statable at the pins by the device the file already uses for the cone, and the docstring says they are not

The Summary lists ultralimits among the headline statements, and the Lean file states none of them, so the acceptance test does not test the layer that the last revision added. The module docstring gives as the reason that the pseudometric on the bounded families "is the first target of README 1.7, not a simple definition, and each of these statements needs it". The same is true of the cone metric, and the file handles it: `exists_metricSpace_euclideanCone` asserts that a metric structure with the given distance exists, and `properSpace_euclideanCone_iff` quantifies over such a structure. The same two steps work here. Appended to a copy of the file (with `Mathlib.Order.Filter.Ultrafilter.Basic`, `Mathlib.Order.Filter.CountableInter` and `Mathlib.Topology.MetricSpace.Basic` imported), the following elaborates with `sorry` as the only warning:

```lean
def BoundedFamily {I : Type*} (𝒰 : Ultrafilter I) (X : I → Type u) [∀ i, MetricSpace (X i)]
    (p : ∀ i, X i) : Type _ :=
  {x : ∀ i, X i // ∃ R : ℝ, ∀ᶠ i in (𝒰 : Filter I), dist (x i) (p i) ≤ R}

theorem exists_isometryEquiv_ultralimit {I : Type*} {l : Filter I} (𝒰 : Ultrafilter I)
    (hl : (𝒰 : Filter I) ≤ l) (h𝒰 : ¬ CountableInterFilter (𝒰 : Filter I)) {X : I → Type u}
    [∀ i, MetricSpace (X i)] {p : ∀ i, X i} {Y : Type v} [MetricSpace Y] [ProperSpace Y] {q : Y}
    (h : PointedGHConverges l X p Y q) [PseudoMetricSpace (BoundedFamily 𝒰 X p)]
    (hd : ∀ x y : BoundedFamily 𝒰 X p,
      dist x y = limUnder (𝒰 : Filter I) (fun i => dist (x.1 i) (y.1 i))) :
    ∃ e : SeparationQuotient (BoundedFamily 𝒰 X p) ≃ᵢ Y,
      e (SeparationQuotient.mk ⟨p, 0, by simp⟩) = q := by
  sorry
```

together with the existence of the pseudometric as a theorem of the form `∃ m : PseudoMetricSpace (BoundedFamily 𝒰 X p), ∀ x y, m.dist x y = limUnder …`. The definition is a subtype with a real body; nothing is sorried data. The open roadmap of R01 states the same object in this way in its own Lean file. The repair is to state the three ultralimit headlines of the Summary so (existence of the pseudometric, completeness, the comparison (ii) of 1.7; the cone statement of 3.6 if it stays a headline) and to remove the paragraph of the docstring. The README already writes `Ultralimit 𝒰 X p` in code font in 1.7 (line 390), which reads as a declaration of the Lean file and is declared nowhere; it should become the declared name, or prose. How the carrier is named and at what generality follows from the settlement of R01.

## C01 — The four new sections cite no source

1.7, 2.5, 3.6 and the recognition from dilations in 3.2 carry "proved here" and no locator, while every older section gives one for its definition; a reader cannot check that the ultralimit of 1.7 is the literature's (bounded families, an arbitrary ultrafilter, no properness) or where the comparison with Gromov–Hausdorff limits is stated. The definition, completeness for non-principal ultrafilters on `ℕ` and the comparison with proper limits are textbook material; a locator at the definition and at the comparison (ii) would do. Bridson–Haefliger, Chapter I.5, already in the references, treats ultralimits and Euclidean cones, and the open roadmap of R01 cites Kleiner–Leeb, §2.4, for the same construction; neither text was opened for this review, so the exact numbers are for the author to supply. For the recognition from dilations no source is known to this review; if it is the roadmap's own lemma, say so in the sentence that states it, as 3.5 and 4.1 do for their readings of a term.

## C02 — The pull request's description is that of the head before the ultralimits

The description's list of headline theorems and its summary block name neither ultralimits (1.7, 2.5, 3.6) nor the recognition of cones from dilations (3.2), and its sentence "The headline of 4.3 (finite piecewise Riemannian complexes) is not statable at the pins" is no longer the whole list: the docstring now names the ultralimit headlines as well (see R02). A text that would be right adds to the list "ultralimits of pointed metric spaces along an ultrafilter, complete when the spaces are, and equal to a proper pointed limit along every countably incomplete ultrafilter finer than the filter; a pointed space is a cone exactly when it has maps `δ_c` multiplying the inner product at the base point by `c`, and an ultralimit of cones is the cone over the ultralimit of the truncated bases", and corrects the sentence on what the Lean file does not state once R02 is settled.

## N01 — Two lists of library names are still incomplete

Carried from the last two reviews: the *Needs:* line of 3.4 (line 889) omits `MeasureTheory.Measure.toSphere`, `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd` and `homeomorphUnitSphereProd`, which its first Check uses; and "From Mathlib" does not list `MeasureTheory.Measure.ext_of_integral_eq_on_compactlySupported` (1.6) or `IsometryEquiv.toRealLinearIsometryEquivOfMapZero` (3.5), which are on the *Needs:* lines of their sections.

## N02 — The citation of another roadmap on the *Needs:* line of 1.2 has no section sign

"GromovHausdorffProkhorov 1.4 (the formula)" (line 222, and the Dependencies paragraph of Layer 1, line 552) is written without `§`, and this roadmap has a section 1.4 of its own; `GromovHausdorffProkhorov §1.4` cannot be misread.

## Verified sound

Earlier findings. The previous review had none. Its C01 is repaired: 3.5 now reads "a cone `C(Z)` over a nonempty `Z` such that `C(Z)` is a length space" (line 905). Its N01 and N02 are not applied and are carried as N01 above.

| target | roadmap says | computed here / source side | agrees |
|---|---|---|---|
| 1.2 forms (a)–(c) | distortion `ε`, `3ε`, `5ε`; `η = ε/2` | `ε+2ε`; `ε+2ε+2ε`; main GromovHausdorffProkhorov 1.4 has `d(x,x′)+η+d(y′,y)`, `≤ η` on `C` | yes |
| 1.3 `PointedGHConverges.exists_isometryEquiv` | `h_n` distortion `6/n`; proper needed | `5/n+1/n`; `(ℝ,0)` → `(ℝ,0)` and `(ℚ,0)`; Lean has `l.NeBot`, both `ProperSpace` | yes |
| 1.4 `pointedGHConverges_iff_closedBall` | moves `2δ`, `4δ`; only limit length | curve of length `< d+δ′` cut at distance `D`: rest `< δ+δ′`; dong-song-pmt lines 254–259 assume `X_i` length | yes |
| 1.5 `cappedPointedDist_triangle`, Checks | `ε₂(ε₁+ε₂) ≤ 1/2`; `min(1/2, a/2, 1/a)` | `1/ε₂ − 1/(ε₁+ε₂) = ε₁/(ε₂(ε₁+ε₂)) ≥ 2ε₁`; `a = 4`: `1/4`; sun-zhang-collapsing lines 165–168 | yes |
| 1.6 pmGH | a.e. `R`; integral over the ball; `2` not `1` | gms-convergence lines 1199–1209, 1228–1236 (B4 over all `X_n`); `Leb[0,1] + δ_n` of `1` is `2` | yes |
| 1.7 definition, completeness (R01, R02) | `d(x^k_i, x_i) ≤ 2^(1−k)` on `n(i) ≥ k` | `Σ_{j=k}^{n(i)−1} 2^(−j) < 2^(1−k)`; `d(x^1_i, x_i) ≤ 1` bounds `x`; principal `𝒰`, `X = ℚ`: `ℚ`, incomplete | yes |
| 1.7 countably incomplete | `n(i)` = largest `k` with `i ∈ A_1∩…∩A_k` | `{n ≥ k} = A_1∩…∩A_k ∈ 𝒰`; not closed under countable ∩: intersect with complement of the limit set | yes |
| 1.7 comparison (i) | net `ε/6`; distortion `5ε/6`; image within `ε/2` | `ε/6 + 2·ε/3 = 5ε/6`; `R − 5ε/6 + ε/6 ≤ R`; `ε/3 + ε/6 = ε/2`, total `2ε/3 ≤ ε` | yes |
| 1.7 comparison (ii) | `m(i) → ∞`; `d(x_i,p_i) ≤ d(y,q) + 3/m(i)` | `{m ≥ k} ⊇ {n ≥ k} ∩ E_1∩…∩E_k ∈ 𝒰` as `𝒰 ≤ l`; `2/m + 1/m`; principal `𝒰`, `ℚ` → `ℝ`: fails, as stated | yes |
| 1.7 Checks | `24` families, `3, 2, 4` classes; `⌊r·2ⁿ⌋`; `S_𝒰 = [0,1]` | `3·2·4 = 24`; differ once `|r−r′|2ⁿ ≥ 1`; `1/(i+1) → 0`; countably complete: `r_i = 0` on a set of `𝒰` | yes |
| 2.1 rescaling | `(R, ε)` for `d` is `(cR, cε)` for `c·d` | both clauses scale by `c`; `{0,1}` by `2` is `{0,2}` | yes |
| 2.2 `isTangentCone_unique_of_tendsto`, Check 4 | limit `{0,1}` | `2^(−2^j)/t_j = 1+1/j`; larger `≥ 2^(2^(j−1))`; smaller `≤ 2^(1−2^j)`; mohsen-tangent-groupoid lines 43–45 | yes |
| 2.4 asymptotic cones | base point independent; invariant under scaling | `d(p,p′)/t_n → 0`; sun-zhang-collapsing lines 194–201 | yes |
| 2.5 and its Check | two ultralimits by parity | even `n`: `4ⁿX → {0}∪4^ℤ`; odd: `X/(2·4^(−n)) → {0}∪½·4^ℤ = {0}∪2·4^ℤ`; `𝒰 ∋` evens is finer than the even-tail filter | yes |
| 3.1 `exists_metricSpace_euclideanCone`, `exists_equiv_euclideanCone_angleSphere` | `1.683`; `1.819`; all `n` | `2 sin 1 = 1.6829`; `√(2 − 2cos 4) = 1.8186`; `n = 0`: both a point; ketterer-cones lines 2318–2323 | yes |
| 3.2 `exists_crossSection_iff` | `δ_c` unique, `δ_a δ_b = δ_ab`; `t = sin(α+β)/(sin α + sin β)` | `d(x,x″)² = ⟪x,x⟫ − 2⟪x,x″⟫ + ⟪x″,x″⟫`; `t = cos((α+β)/2)/cos((α−β)/2)`, on the chord; `Y = {y}`: both sides hold; `{y,a}`: both fail | yes |
| 3.2 Checks, `properSpace_euclideanCone_iff` | sup norm: `1/2, 1/2, −1`; quarter plane: `2x − p` | `(1+1−1)/2`, `(1+1−4)/2`; `π > 2π/3`; `⟪(2,2),(1,0)⟫ = (4+1−4)/2 = 1/2 ≠ 1`; `2·0 − (1,1)` outside; `2 sin(1/2) = 0.9589` | yes |
| 3.4 cone measures | `m_Z(Z)R^N/N`; `π` against `2π/3` | `∫₀^R r^(N−1) = R^N/N`; `2π/2`, `2π/3`; ketterer-cones line 81 has `r^N dr` | yes; N01 |
| 3.5 flat cones | `r sin 1`; six points; `2ε sin(πβ/2)` | minimum at `s = r cos 1`; spacing `2πβ/6 > π/3` iff `β > 1`; six gaps `> π/3` exceed `2π`; sun-zhang-collapsing line 632 | yes |
| 3.6 ultralimits of cones | `C_𝒰 = C(Z_𝒰)`; collapse to the half-line | `√(r²+s²−2rs cos(1/i)) → |r−s|`; `Z_0 = ∅`: two classes at `π` off the principal ultrafilter at `0`; `d(x_i, δ_(1/t) y_i) = d(δ_t x_i, y_i)/t`; `5/i → 0`, `2i/i = 2` | yes |
| 4.2 length pseudometric | corners at `2`; ray incomplete | `1+1`; a point of `[v_m, v_(m+1)]` to `v_n`, `n ≥ m+2`, crosses an edge of length `2^(−m−1)` | yes |
| 4.3 finite complexes (not in Lean) | constants `L`, `1/L` | edge with lengths `1`, `L`; bgm-degrees lines 1179–1183; docstring names the missing carriers | yes |
| 5.3 `SubRiemannianStructure.ccEDist_pos` | positive on Hausdorff `M`; `2√(π|c|)` | radius `√(|c|/π)`, circumference `2π√(|c|/π)`; abb-subriemannian lines 2736–2741, 3286–3287 | yes |
| 5.4 `SubRiemannianStructure.rashevskii_chow` | finite, manifold topology; `2a + √δ` | `e^(−1/a²) = √δ`, cost `δ/√δ`; abb-subriemannian lines 3136–3142; elaborated type has `T2Space`, `ConnectedSpace`, both `FiniteDimensional`, `I.Boundaryless` | yes |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | GromovHausdorffProkhorov 1.4 | yes, main | yes: the coupling formula and the bound `η` on `C` | N02 |
| 2.2 | HopfRinow Layer 0 | yes, main (completed roadmap) | yes: piecewise `C¹` infimum, open submanifolds | Check only |
| 5.3 | HopfRinow Layer 0 | yes, main (completed roadmap) | yes: the Riemannian distance as the infimum of lengths of piecewise `C¹` curves, which the Check compares with `d_CC` | first Check only |

The new sections 1.7, 2.5 and 3.6 cite no other roadmap. Named outside *Needs:* lines and found on main with the stated subject: GromovHausdorffProkhorov 3.7 and 6.3, OptimalTransport 3.9, 14.5 and §15.6, TopologicalDataAnalysis 5.4, GeometricTopology §11.1, DifferentialGeometry Layer 4, Completed/HopfRinow Layer 4, CATZeroSpaces.

- Source locators checked against the text this round: 28, in gms-convergence, sun-zhang-collapsing, dong-song-pmt, ketterer-cones, bps-noncollapsed, bgm-degrees, abb-subriemannian and mohsen-tangent-groupoid, covering every target of the seeded sample; each supports its statement, apart from the error in GMS below, which the README works around.
- Library declarations opened at the pins: 18 Mathlib names of the new and old *Needs:* lines (among them `IsCompact.ultrafilter_le_nhds'`, `Filter.Product`, `Filter.limUnder`, `SeparationQuotient.instMetricSpace`, `CountableInterFilter`, `Ultrafilter.eq_pure_of_finite`, `Filter.hyperfilter`, `Metric.complete_of_convergent_controlled_sequences`, `IsIsometricSMul`, `ContDiffAt.toOpenPartialHomeomorph`) and 15 Tau Ceti names; all exist in the files the contracts name. Neither pin has an ultralimit of metric spaces, pointed Gromov–Hausdorff convergence, a cone over a metric space or a Carnot–Carathéodory distance.
- `Suggested.lean` elaborates with `sorry` as the only warning: 28 declarations, 11 sorried theorems, no sorried data, no `set_option`. `#check` of the Layer 5 theorems and of `exists_crossSection_iff`: the elaborated types carry every instance the README states.
- One-tactic probe (`rfl`, `trivial`, closing `simp`, `infer_instance`) on all 11 theorems: none closes.
- The automatic checks pass on this head; the change touches nothing outside the folder; the dependency check prints `depcheck: 51 roadmaps, 178 edges, 0 problem(s)`. The section check is not available in this checkout and was not run.
- Roadmaps that cite this one (PolyhedralAndCubicalComplexesDictionary, HyperkahlerAndQuaternionKahlerGeometryDictionary, ContinuousRankLatticesAndFiltrationsPartII, CATZeroSpacesPartII, GeometricConvergenceOfHyperbolicManifolds, CoarseGeometryOfGroupsDictionary on main): the ids they cite (1.1, 1.3, 2.1, 2.4, 3.1, 3.5, 4.1, 4.2) all exist at this head with their subjects.

Downstream use: BPS, Theorem 1.4 (ii) (all tangent cones at `x` are `k`-symmetric), 5 clauses: tangent cone → 2.2 `IsTangentCone`; `ℝ^k` factor with `ℓ²` product → 3.3, Mathlib `WithLp 2`; `C(Z)` as a metric space → 3.1 `EuclideanCone`, `coneDist`, `exists_metricSpace_euclideanCone`; pointed isometry → Mathlib `IsometryEquiv`; cross-section → 3.2.

Downstream use: Mohsen, Theorem A (tangent cones of `(M, d_CC)` along `x_n → x`), 5 clauses: Hörmander's condition → 5.1, 5.2; `d_CC` → 5.3 `ccEDist`; metric space → 5.4 with 5.3; rescalings → 2.1; convergence along moving base points → 1.1, 2.2.

Downstream use: an ultralimit of rescalings equals a proper tangent or asymptotic cone (2.5; the use the Downstream consumers name for 1.7 and 3.6), 4 clauses: ultralimit carrier → 1.7, not in Lean (R02) and owned twice (R01); countably incomplete ultrafilter finer than the filter → Mathlib `Ultrafilter`, `CountableInterFilter`; pointed convergence to a proper space → 1.1 `PointedGHConverges`, Mathlib `ProperSpace`; isometry onto the limit → Mathlib `IsometryEquiv`. The Lean statement in R02 is the witness.

Overlap check: read CATZeroSpacesPartII, PolyhedralAndCubicalComplexesDictionary, ContinuousRankLatticesAndFiltrationsPartII, HyperkahlerAndQuaternionKahlerGeometryDictionary, GromovHausdorffProkhorov, OptimalTransport, and by object CoarseGeometryOfGroupsDictionary and DifferentialGeometry; one object shared: the ultralimit of pointed spaces along an ultrafilter with its completeness, claimed here (1.7) and by ContinuousRankLatticesAndFiltrationsPartII (6.2), owner to be this roadmap as the earlier in the merge order (R01). The cone structures of that roadmap's 4.1 (an action with `d(a·x, a·y) = a·d(x, y)`) are a different object from the cross-sections of 3.2 (the sup-norm plane has the first and not the second, 3.2, Checks), and its 6.3 (b) from 3.6. ContinuumRandomTrees was not read.

Source independence: 14 passages compared with 8 sources, none shared beyond forced terms and formulas; largest share abb-subriemannian, 23 of 55 citations in the layers, all in Layer 5; contents compared with abb-subriemannian Chapter 3: independent (5.1, 5.2 and the first half of 5.3 draw on §3.1, the distance and 5.4 on §3.2, §§3.3–3.6 are not taken, and the order 5.1 → 5.4 is forced by the *Needs:* lines). The four new sections cite no source (C01), so there was nothing to compare them with.

Research link: the vocabulary in which BPS (2026) Theorem 1.4, Sun–Zhang (2024) Theorem 1.2, Dong–Song (2025) Theorem 1.3, Mohsen (2024) Theorem A and Berdnikov–Guth–Manin (2024) Theorem B are stated; rests on the README's Downstream consumers and on those texts, read at the locators above.

Scope: mainstream mathematics — metric geometry; headline sources Gigli–Mondino–Savaré (Proc. London Math. Soc. 111, 2015), Sun–Zhang (Acta Math. 232, 2024), Ketterer (J. Math. Pures Appl. 103, 2015), Agrachev–Barilari–Boscain (Cambridge University Press, 2020), venues confirmed from publisher and bibliographic listings; no cited manuscript is the pull request author's; lowest rung sits on Mathlib's metric spaces and ultrafilters.

## Not verifiable

- bbi-metric-geometry (Definition 8.1.1, Chapter 3, Theorem 3.6.17): uncertified, text not available; used only through GMS Definition 3.24, BPS §3.2 and Ketterer Remark 5.2, which were read and cite it as stated.
- bridson-haefliger (Theorem I.7.50; Chapter I.5 as suggested in C01): uncertified, text not available.
- The section check: not available in this checkout.

Automatic checks set aside as false positives: none failed. Two tool leads were checked and dropped: that four Layer 5 declarations lost section binders (the elaborated types carry them), and that five backticked names occur in no library (they are this roadmap's own declarations).

## Source issues

- **Error** in gms-convergence at Proposition 3.28, item B4: the source says the integral of `φ ∘ f_n` against `m_n` is taken over all of `X_n`, though `f_n` is arbitrary off the ball; it should be the integral over `B_{R_n}(x̄_n)`, as `X_n = [0,1] ∪ {n}`, `m_n = Leb + δ_n` shows; affects a stated result.

## For the human reviewers

- The recognition of cones from dilations (README 3.2, a headline in the Summary and in `Suggested.lean` as `exists_crossSection_iff`) cites no source; its proof in the README was checked and is complete.
- ABB is cited in the numbering of the authors' draft of 6 February 2019 (README, References), the text that was read; the numbering was not compared with the Cambridge edition.
- BBI and Bridson–Haefliger are cited by locator without their text (both recorded as uncertified); no statement of the roadmap rests on them alone.
- R01 needs a matching change in pull request #7002 (same author); which of the two roadmaps carries the general ultralimit is settled by the merge order unless a maintainer decides otherwise.

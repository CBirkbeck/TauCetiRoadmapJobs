# Review of CATZeroSpacesPartII (pull request #7160 at e083e34)
**Verdict:** needs changes

**Summary.** Changes are needed for four findings. One is mathematical: the Examples of Layer 9 call Salvetti complexes CAT(0) cube complexes, which they are not. The other three: three headline theorems that can be stated at the pins (the flat plane theorem, the solvable subgroup theorem and the Riemannian statement of §6.5) are missing from `Suggested.lean`; Layers 3–14 follow the chapter order of Bridson–Haefliger, Part II, where the dependencies do not force it; and the completeness arguments of §§13.3–13.4 miss Cauchy sequences that converge to the middle of a strip. There are five small corrections and four format notes. The one question for a human is that the Bridson–Haefliger text could not be read legally, so its wording was not compared.

## R01 (P2) — Salvetti complexes are nonpositively curved cube complexes, not CAT(0) cube complexes

A reader who takes the Examples of Layer 9 (lines 1011–1013) at their word would try to prove that a Salvetti complex is simply connected. The sentence reads "Davis complexes of right-angled Coxeter groups, Salvetti complexes of right-angled Artin groups (…) and products of trees are CAT(0) cube complexes; by §9.4 their universal covers are CAT(0)". The Salvetti complex of PolyhedralAndCubicalComplexesDictionary §9.2, which the sentence cites, has one vertex and one loop for each vertex of Γ, and its fundamental group is the right-angled Artin group, which is nontrivial when Γ has a vertex. For Γ a single vertex it is the one-edge loop, which that dictionary's §7.2 Checks name as nonpositively curved and not CAT(0). The consumer line for RightAngledArtinGroupsAndSpecialCubeComplexes (line 1621, "the CAT(0) metric of Salvetti complexes") makes the same slip.

Repair: "Davis complexes and products of trees are CAT(0) cube complexes, and Salvetti complexes are nonpositively curved cube complexes; by §9.4 the universal covers of all three are CAT(0)". On line 1621, write "the locally CAT(0) metric of Salvetti complexes, and the CAT(0) metric of their universal covers".

## R02 (P2) — Three headline theorems that can be stated at the pins are absent from Suggested.lean

The Summary lists the flat plane theorem (§11.3), the solvable subgroup theorem (§11.2) and "a Riemannian manifold of sectional curvature at most κ has curvature at most κ" (§6.5) as headline theorems. `Suggested.lean` states none of them. Its module docstring names only Layers 8, 9, 13, 14 and §6.5 as not stated, and for §6.5 it gives a reason that is not about statability ("read against the sectional-curvature and Rauch statements of RiemannianGeometry"). Each of the three can be written at the pins with the file's own definitions. Added to a copy of the file (with `import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Sectional.Basic` and `…LeviCivita.Regularity`, and `open Bundle Manifold` around the third), the following elaborates with `sorry` as the only warning:

```lean
theorem flat_plane {X : Type*} [MetricSpace X] [ProperSpace X] [IsCATZeroSpace X]
    (hcocpt : ∃ K : Set X, IsCompact K ∧ ∀ x : X, ∃ g : X ≃ᵢ X, g x ∈ K) :
    (∃ δ : ℝ, ∀ w x y z : X, min (gromovProduct w x y) (gromovProduct w y z) - δ ≤
        gromovProduct w x z) ↔ ¬ ∃ f : EuclideanSpace ℝ (Fin 2) → X, Isometry f := sorry

theorem solvable_subgroup {Γ X : Type*} [Group Γ] [MetricSpace X] [CompleteSpace X]
    [IsCATZeroSpace X] [MulAction Γ X] [IsIsometricSMul Γ X]
    (hproper : ∀ x : X, ∃ r > 0, {g : Γ | ∃ y ∈ ball x r, g • y ∈ ball x r}.Finite)
    (hcocpt : ∃ K : Set X, IsCompact K ∧ ∀ x : X, ∃ g : Γ, g • x ∈ K)
    (H : Subgroup Γ) (hH : Group.IsSolvable H) :
    H.FG ∧ ∃ A : Subgroup H, A.FiniteIndex ∧ ∀ a ∈ A, ∀ b ∈ A, a * b = b * a := sorry

-- with RiemannianGeometry's variable block (`[MetricSpace M]`, `[IsRiemannianManifold I M]`, …)
theorem hasCurvatureLE_of_sectionalCurvature_le [SecondCountableTopology M] {κ : ℝ}
    (hK : ∀ x (u v : TangentSpace I x),
      inner ℝ ((CovariantDerivative.leviCivitaConnection I M).curvatureTensor x u v v) u ≤
        κ * (‖u‖ ^ 2 * ‖v‖ ^ 2 - (inner ℝ u v) ^ 2)) : HasCurvatureLE κ M := sorry
```

Repair: state the three, under these or the README's names. The docstring should also name each remaining headline it leaves out and what it lacks:

- the join half of Berestovskii's theorem, which needs a join carrier; it can be stated the way the κ-cone is;
- the universal-cover form of Cartan–Hadamard, which needs the induced length metric of §6.1 on `TauCeti.UniversalCover`;
- the splitting of `Min(g)` as `Y × ℝ`;
- the cone topology of §12.2 and its comparison with the Gromov boundary.

## R03 (P2) — Layers 3–14 follow the chapter order of Bridson–Haefliger, Part II, beyond what the dependencies force

A plan that takes over a monograph's selection and arrangement reproduces part of its expression, and it is not organised by what the final targets need. The Summary describes the subject (lines 3–5) as the theory "as it is taught from Parts I.7, II and III.C of Bridson–Haefliger". Bridson–Haefliger carries about 220 of the README's roughly 250 source locators. Read through the README's own item numbers, the layers map in order onto the book's chapters:

- Layer 3 ↔ II.1
- Layer 4 ↔ II.3, with II.2.9
- Layer 6 ↔ II.4, with II.1A
- Layer 7 ↔ II.4.14
- Layer 9 ↔ II.5
- Layer 10 ↔ II.6, with II.2.14
- Layer 11 ↔ II.7, with III.H.1.5
- Layer 12 ↔ II.8, with III.H.3.7
- Layer 13 ↔ II.11, with I.5.19–27
- Layer 14 ↔ III.C and III.G

Only II.9 and II.10, which the scope excludes, are skipped. Some of this order is forced by the *Needs:* lines: 3 → 4 → 6 → 7, then 8 → 9 → 13 and 9 → 14, and 10 → 11. Nothing forces Layers 10–12 to sit between 9 and 13. Layer 10 needs only CATZeroSpaces, Layer 12 needs only §3.3 and CATZeroSpaces, and Layer 13 uses none of 10–12.

Repair, in three parts:

- Drop the "as it is taught from …" clause.
- Arrange the layers by the targets:
  - move the CAT(0)-group block (Layers 10–12) to directly after Layer 4, as one layer on isometries and flats and one on the boundary;
  - merge Layers 6 and 7 into one local-to-global layer;
  - merge Layers 8 and 9 into one layer on polyhedral complexes and their curvature.

  The rest (cones, polyhedral complexes, gluing, complexes of groups) is then in the order the *Needs:* lines force.
- Cite further sources for the main results. Alexander–Kapovitch–Petrunin, *Alexandrov geometry: foundations* (arXiv:1903.08539, numbering of v6), covers:
  - §13.2: Reshetnyak's gluing theorem, Theorem 9.39;
  - §6.3: the Hadamard–Cartan theorem, Theorem 9.65, and its generalized form, Theorem 9.67;
  - the κ = 0 and κ = −1 cases of §5.3: cones over CAT(1) spaces, Theorem 11.7(a);
  - §§9.1 and 9.3 for finite complexes: the link condition, Theorem 12.2(a), and the flag condition, 12.10.

  Leary's Theorems B.6, B.8 and C.9 (already cited) cover §§9.3–9.4 in every dimension.

## R04 (P2) — The completeness arguments of §§13.3 and 13.4 fail for sequences converging to the middle of a strip

An implementer following the route would be stuck at the one case that needs care. Both routes claim something that fails:

- §13.3 (lines 1295–1297) says a Cauchy sequence "eventually stays within `1/2` of one vertex space together with its finitely many half-cylinders".
- §13.4 (lines 1347–1349) says it "eventually lies over the open star of radius `1/2` of one vertex `v`".

Take an edge `e` with distinct ends `v ≠ w`, a point `a ∈ X_e`, and `z_n = (a, 1/2 + (−1)ⁿ/(n + 2))` in the strip `X_e × [0, 1]`. Then:

- `d(z_n, z_m) ≤ 1/(n + 2) + 1/(m + 2)`, so the sequence is Cauchy, with limit `(a, 1/2)`;
- for even `n`, `z_n` is at distance `1/2 − 1/(n + 2)` from one end space and `1/2 + 1/(n + 2)` from the other, and for odd `n` the other way round;
- its projection to `|T|` alternates between the open `1/2`-stars of `v` and of `w`.

So the sequence never stays near one vertex space. Completeness itself still holds. The smallest repair is radius `3/4`. A Cauchy sequence eventually stays within `1/4` of one point of `|T|`, and every point of `|T|` is within `1/2` of a vertex, so the sequence eventually lies over the `3/4`-star of one vertex. The preimage of that star, `X_v` with the strips at `v` cut at distance `3/4`, is complete by the same argument as before.

## C01 — Suggested.lean has one unused definition and three Layer 1–2 facts that are not headline theorems

- **`translationLength`.** It is defined (line 205), but no statement uses it, and `exists_axis` (line 210) writes the translation as `dist x₀ (g x₀)`. Stating `exists_axis` with `translationLength g`, as the README's "translated by `|g|`" does, would give the definition its use; otherwise drop it.
- **Three Layer 1–2 facts.** `modelDistOfAngle_comparisonAngle`, `comparisonAngle_mono` and `alexandrovAngle_lineMap` (lines 69–101) are API facts of §§1.1 and 2.1, not headline theorems. They do test the explicit formulas: a wrong sign in a κ branch makes the first one false, and `alexandrovAngle_lineMap` does not close by `simp` or `rfl`. Mark them in their docstrings as sanity checks of the definitions.

## C02 — The consumer and ownership lists name roadmaps that are not consumers or do not exist

Five named roadmaps exist nowhere yet: CATZeroCubeComplexes, CollapsingWithCurvatureBoundedBelow, CubicalHierarchiesAndCombination, CubulatedHyperbolicGroupsAreVirtuallySpecial and RightAngledArtinGroupsAndSpecialCubeComplexes. None is on main, in an open pull request or in a board package. The README nonetheless writes about them as existing:

- the overview (lines 62–65);
- Layer 2's Dependencies (line 312);
- the consumer list (lines 1608–1621);
- the scope section (lines 1648–1653), which also gives them ownership.

The scope section has three specific problems:

- **Hyperplanes.** "Not treated here: … cube-complex combinatorics such as hyperplanes and Sageev's construction (CATZeroCubeComplexes)" gives hyperplanes to a roadmap that does not exist, while PolyhedralAndCubicalComplexesDictionary Layer 8 already states them.
- **Cubical hierarchies.** "Owned elsewhere and consumed: … cubical hierarchies (CubicalHierarchiesAndCombination)" claims a supplier that no section uses, and that roadmap is also listed as a consumer.
- **GromovHyperbolicGroups.** It is listed as a downstream consumer (line 1613), but it is a supplier here (§§11.3, 12.3). Its own README lists this roadmap as its consumer and leaves §§3.5, 11.3 and 12.3 to it without citing them, so a consumer entry would describe a cycle.

Repair: call the five roadmaps planned, drop the GromovHyperbolicGroups consumer entry and the cubical-hierarchies clause, and point hyperplanes to the dictionary's Layer 8.

## C03 — "RiemannianGeometry R2.1" is not a heading of that roadmap

The *Needs:* line of §6.5 (line 706) and the supplier contract (line 1742) cite "R2.1". RiemannianGeometry's Layer 2 opens with "R2." and its first section is "2.1 Jacobi fields and their initial data". That section states the radial Jacobi field `t ↦ d(exp_p)_(tv)(tw)` used here. Write "RiemannianGeometry §2.1".

## C04 — The Baumslag–Solitar clause of §11.2 needs m, n ≠ 0

As written (line 1116), `BS(0, 1) = ⟨a, t | a = 1⟩ ≅ ℤ` satisfies `|0| ≠ |1|` and is a subgroup of `ℤ²` acting on `ℝ²`. In that case the step "`a` has infinite order" fails. Add "with `m, n ≠ 0`", the usual convention.

## C05 — The pull request's description misstates the suppliers and consumers

The description says: "In Tau Ceti it builds on CATZeroSpaces, GraphsOfSpaces, FreeGroupsAndLimitGroups, RiemannianGeometry and CoarseGeometryOfGroupsDictionary, and it serves CATZeroCubeComplexes, CubicalHierarchiesAndCombination, CubulatedHyperbolicGroupsAreVirtuallySpecial, GromovHyperbolicGroups and CollapsingWithCurvatureBoundedBelow". This is wrong in three ways:

- GromovHyperbolicGroups is a supplier (§4.1 and Layer 2, for §§11.3 and 12.3), not a consumer.
- SmoothBundlesConnections (§6.5) and ContinuumRandomTrees (§3.4) are missing from the suppliers.
- The other four "served" roadmaps exist nowhere yet.

Suggested text: "It builds on CATZeroSpaces, CoarseGeometryOfGroupsDictionary, GromovHyperbolicGroups, GraphsOfSpaces, FreeGroupsAndLimitGroups, RiemannianGeometry, SmoothBundlesConnections and ContinuumRandomTrees, and on the two dictionaries below; planned roadmaps on CAT(0) cube complexes, cubical hierarchies and cubulated hyperbolic groups would use it." The phrase "following Parts I.7, II and III of Bridson–Haefliger" goes with R03.

## N01 — Fifteen backticked theorem names are declared nowhere

The names are `isCATSpace_tfae`, `isCATSpace_join_iff`, `bridson`, `link_condition`, `isCATSpace_iff_of_shapes_finite`, `isCATSpace_one_iff_isFlag`, `isNonpositivelyCurved_iff_hasCurvatureLE`, `isCATSpace_of_isCAT0CubeComplex`, `isLocalIsometry_of_isLocalIsometry_comb`, `hasCurvatureLE_of_sectionalCurvature_le`, `flat_plane`, `isCATSpace_glue`, `isCATZeroSpace_treeOfSpaces`, `IsGroupoidOfLocalIsometries.developable` and `developable_of_nonpositivelyCurved`. A reader cannot tell a proposal from a declaration. Say in prose that they are proposed names, or declare the ones R02 adds.

## N02 — TeX syntax outside code spans

`M_{1−ε}²` (line 715) and `M_1^{k−1}` (line 789) are written in TeX outside code spans; write them in Unicode or put them in code spans.

## N03 — Pull-request numbers in the supplier contracts

Lines 1700 and 1713 give pull-request numbers ("This roadmap is TauCetiRoadmap pull request 6414 while it is unmerged"). Name the roadmaps only.

## N04 — "By the identity of carriers" (line 516) is an equivalence, not an identity

`KappaCone 0 Y` is `Option` over `{r // 0 < r ∧ (0 < 0 → …)} × Y` and `EuclideanCone Y` is `Option` over `{r // 0 < r} × Y`. These are different types, related by a canonical equivalence; say "by the canonical equivalence of carriers".

## Questions for the author

- My recollection of BH II.4.14 is that it assumes only that `Y` is locally a length space, and concludes that `Y` is nonpositively curved. If so, the hypothesis `HasCurvatureLE 0 Y` of `IsLocalIsometry.injective_fundamentalGroup_map`, and the README's "Y and X … of curvature at most 0", narrow the statement. I could not check this, because the book could not be read legally.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.3 Alexandrov's lemma | κ = 0, A=(0,1), C=0, B=(−1,0), B′=(1,0) | γ = γ′ = π/2; unfolded sides √2, √2, 2; d(Ā,C̄) = 1 = d(A,C) | Check true; perimeter hypotheses implied by the four-term sum | none |
| 3.3 Basic properties | circle of length 2π; circle of length 4 rescaled by 2/π | antipodes: two geodesics of length π = D₁; CAT(1/λ²) = CAT(π²/4), D = 2 = half circumference | true | none |
| 4.1 Angles are limits | ℝ², γ t = (t,0), y = (0,1) | d = √(1+t²), derivative 0; −1·cos(π/2) = 0 | true; speed factor d(p,x) correct for [0,1] parametrization | none |
| 4.2 Angle sums | tripod, legs ℓa, ℓb, ℓc > 0 | Alexandrov angles 0; comparison sides ℓa+ℓb etc. strictly triangular, angles > 0 | Check true | none |
| 5.1 κ-cones | Y two points at π; at 1; κ>0 radius D/2 | κ=0: √(r²+s²+2rs)=r+s; κ<0 arcosh(cosh k(r+s))/k; 2 sin ½ ≈ 0.959 < 2; d = min(π,d_Y)/k > 0 | metric; Checks true | N04 only |
| 7.1 Local isometries | S¹×{0} ⊂ torus; small round circle | ℤ → ℤ² injective; chord < arc, ℤ → 1 | Checks true | none |
| 8.2 Strings | K″ of a polyhedral complex | dictionary §3.2: K″ simplicial, same d_K | supported | none |
| 9.3 Flag condition | empty triangle; 4-cycle; ∂Δ³; octahedron | 3π/2; 2π flag; links 3π/2; flag = M₁² | true; Leary13 B.6, B.3, B.5, B.7 match | none |
| 10.3 Proper cocompact | ℤ² on ℝ²; SL₂(ℤ) on ℍ² | lengths √(m²+n²) discrete; parabolics, not cocompact | Checks true | none |
| 11.2 Abelian, solvable | BS(m,n); BS(0,1); Heisenberg, BS(1,2) | |m||a|=|n||a|, |a|>0 ⇒ |m|=|n|; BS(0,1) ≅ ℤ ≤ ℤ² | false for m=0 literally | C04 |
| 11.3 Flat plane | ℍ²; ℝ²×ℝ; ⇒ direction | ℍ² homogeneous, log(1+√2)-slim; flats convex by unique geodesics | true; absent from Lean | R02 |
| 13.1 Gluing | [0,1]∪₀[0,1]; [0,10] self-glued | [−1,1]; circle 10, d(1,9) = 2 ≠ 8 | Checks true | none |
| 13.3 Local gluing, tubes | z_n = (a, ½ + (−1)ⁿ/(n+2)) | Cauchy, limit (a,½), alternates sides | route sentence false | R04 |
| 14.3 Developments | (π/2, π/4, π/4) triangle of groups | dihedral orders 4, 8, 8 | consistent | none |
| 14.6 Groupoids | BH III.G.2.11 example vs 14.7 Check | both say complete, not Hausdorff | consistent | none |
| modelDistOfAngle_comparisonAngle | κ>0 admissible; κ=0 (3,4,5); κ<0 | each side < π/k; cos k(a+b) ≤ cos kc ≤ cos k(a−b); arccos(cos kc)/k = c; π/2 ↦ 5 | true | C01 |
| comparisonAngle_mono | equilateral π/2; c = a+b | κ=0: π/3 < κ=1: π/2; π = π | true | C01 |
| alexandrovAngle_le_add / lineMap | tripod; sup-norm plane; inner product | π ≤ π+π; limsup π/2 not π/4; constant angle u v | true; definition never junk (values in [0,π], filter nontrivial) | none |
| IsCATSpace (def) | d(x,y) = 0; two-point space at d | arccos(x/0) = π/2, model value tb = d(γs,σt); CAT(κ>0) iff d ≥ D_κ | determines CAT(κ) | none |
| isCATSpace_zero_iff | hinge vs lineMap | modelDist 0 = Euclidean hinge = CATZeroSpaces §1.2 | true | none |
| isCATSpace_iff_alexandrovAngle_le | x = y; circle of length 4 | comparisonAngle 0 a a 0 = 0, forced by uniqueness; arcs give π > 0 | true both ways | none |
| IsCATSpace.mono / hasCurvatureLE | S² downwards; empty X | CAT(1), not CAT(0); vacuous | true | none |
| IsCATSpace.exists_gromovProduct | κ<0; ℝ² at κ=0 | δ = 3 log(1+√2)/√(−κ) via dictionary §3.3; ℝ² not hyperbolic | true | none |
| isCATSpace_kappaCone_iff | Y = ∅; two points at 1; at 5 | point/CAT(1) vacuous; neither; 5 ≥ π so CAT(1), cone ℝ | true | none |
| cartan_hadamard | circle of length 4; punctured plane | not simply connected; not complete, infimum 2 unattained | hypotheses needed | R02 (cover form) |
| eq_one_of_isOfFinOrder / injective_fundamentalGroup_map | torus; geodesic circle | π₁ = ℤ²; ℤ → ℤ² | true; length space forces path connectivity | question |
| exists_axis | (x,y) ↦ (x+1,y); glide reflection | horizontal axes; single axis | true | C01 |
| flat_torus | n = 0; X = ∅; n = 1 elliptic | trivial; excluded by ∃ x in hypothesis; contradicts properness, so τ(1) ≠ 0 | true | none |
| existsUnique_ray_asymptotic | ℝ² parallel rays | unique parallel ray from each point | true | none |
| 9 Examples (Salvetti) | S_Γ, Γ one vertex | one-edge loop, π₁ = ℤ | false | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2, 1.3, 3.4, 5.1, 8.1–8.3, 9.1, 9.3, 9.4, 13.5, 14.1, 14.4 | PolyhedralAndCubicalComplexesDictionary §§1.1–1.2, 2.1–2.2, 3.1–3.2, 3.4, 4.1, 5.1–5.2, 6.3, 7.1–7.3 | yes, at its head | yes; its Checks match 8.3 and 9.4 | dictionary cites Bridson's theorem and the link condition without proof, owned here |
| 9 Examples | PolyhedralAndCubicalComplexesDictionary §9.2 | yes | states one vertex, NPC | contradicts "CAT(0)" (R01) |
| 8.2 | PolyhedralAndCubicalComplexesDictionary §§2.1–2.2, 3.1–3.2 | yes, at its head | yes: complexes and shapes (§2.1), strings and d_K (§2.2), simplicial (§3.1), K″ simplicial with d_(K′) = d_K (§3.2) | Shapes finite for K″ unstated there; immediate, one model simplex per chain of faces of C_λ |
| 2.2, 3.3, 5.1, 5.2 | LengthSpacesAndPointedLimitsDictionary §§2.1, 3.1 | yes, at its head | yes (`Rescaled`, `EuclideanCone`, `AngleSphere`) | N04 |
| 3.1, 3.3, 4.2, 5.3, 6.2, 6.4, 7.2, 10.1–10.3, 11.1, 12.1–12.3, 13.3, 13.4, 14.7, 14.8 | CATZeroSpaces §§1.2, 2.1, 2.2, 3.1, 3.3, 4.2, 5.1, 5.2, 6.1 | yes, main | yes | — |
| 10.2 | CATZeroSpaces §§3.3, 5.2, 6.1 | yes, main | yes: nearest points onto complete convex sets (§3.3); flat strip with D ≥ 0 (§5.2); L² product CAT(0) (§6.1) | convex subsets CAT(0) is a proved remark in §6.1, used for Y |
| 12.2 | CATZeroSpaces §3.3 | yes, main | yes: projection onto the closed ball, complete and convex in complete X | 1-Lipschitz projection, used for basepoint independence, is a proved remark there |
| 3.5, 6.4, 10.3, 11.3, 12.1, 12.3 | CoarseGeometryOfGroupsDictionary §§2.1–2.2, 3.1–3.3 | yes, main | yes (3δ in §3.3; visual boundary a set) | — |
| 11.3, 12.3 | GromovHyperbolicGroups Layer 2, §4.1 | yes, at its head | yes (DK18 11.103, 11.104) | no back-citation: no cycle |
| 3.4 | ContinuumRandomTrees §1.3 | yes, main | yes | — |
| 6.5 | RiemannianGeometry R2.1 | as §2.1 | yes | C03 |
| 6.5 | RiemannianGeometry R4.1 | yes | yes (global bound, b < π/√κ) | — |
| 6.5 | SmoothBundlesConnections B6.0 | yes | yes (uniform normal and convexity radii on compacts) | — |
| 13.3 | GraphsOfSpaces §§2.1, 2.2, 5.1, 5.3 | yes, main | yes | — |
| 13.4, 13.5, 14.2, 14.3 | FreeGroupsAndLimitGroups §§4.1, 4.2, 4.6–4.8 | yes, main | yes | — |

- Downstream use: Cartan–Hadamard (§6.3, used by the planned cubical roadmaps), 7 clauses: complete → Mathlib `CompleteSpace`; connected length → Tau Ceti `IsLengthSpace`; curvature ≤ κ → §3.1 `HasCurvatureLE`; κ ≤ 0 → hypothesis; universal cover → `TauCeti.UniversalCover` with §6.1's local conditions; induced length metric → §6.1; CAT(κ) → §3.1 `IsCATSpace`.
- Downstream use: cube complex criterion (§9.4), 5 clauses: cube complex → dictionary §4.1; d₂ → dictionary §7.3 (extended, truncated per Conventions); curvature ≤ 0 → §3.1; flag simplicial links → dictionary §§5.2, 7.1; any dimension → Leary13 C.9.
- Downstream use: basic gluing (§13.2), 5 clauses: CAT(κ) pieces → §3.1; complete A and isometries → Mathlib `Isometry`; D_κ-convex → §13.2's definition; glued space → §13.1; CAT(κ) → §3.1.
- Source locators checked against text: Leary13, 12 (A.6, A.7, Definition B.2, B.3, B.5–B.9, C.4, C.6, C.9); Agol13, 3 (§2, Definition 2.3, Theorem 3.1 and its proof); AKP19, 6 for the repair.
- Library declarations opened at the pins: Tau Ceti `TauCeti.IsCATZeroSpace` (Topology/MetricSpace/CATZero.lean), `IsGeodesicSegment`, `IsGeodesicSpace`, `IsLengthSpace`, `IsGeodesicSegment.comp_isometry` (Length.lean), `intrinsicEDist`, `UniversalCover`, `UniversalCover.isCoveringMap`, `SemilocallySimplyConnectedSpace`, `curvatureSine`, `curvatureTensor`, the Gauss-lemma and Jacobi–exp lemmas; Mathlib `Metric.gromovProduct`, `Real.arcosh`, `IsCoveringMap.existsUnique_continuousMap_lifts`, `IsCoveringMap.liftPath`, `riemannianEDist`, `EMetricSpace.ofRiemannianMetric`, `EuclideanGeometry.law_cos`, `IsIsometricVAdd`. No cube complex or M_κ-polyhedral complex at either pin.
- Cross-roadmap citations resolved: about 45, to 11 roadmaps; one id written differently (C03).
- Dependency check: `depcheck: 41 roadmaps, 139 edges, 0 problem(s)`.
- Elaboration: `lake env lean` gives 17 `sorry` warnings and nothing else. All 27 elaborated types were compared with the README and no binder was lost. The probe file with the three R02 statements elaborates. The one-tactic probe closes none of the tried statements.
- Overlap check: read PolyhedralAndCubicalComplexesDictionary, GromovHyperbolicGroups, LengthSpacesAndPointedLimitsDictionary, CATZeroSpaces, ContinuousRankLatticesAndFiltrationsPartII, CoarseGeometryOfGroupsDictionary, RiemannianGeometry. The shared objects have these owners:
  - Bridson's theorem, the link condition and the ℓ² CAT(0) property of cube complexes: owned here (the dictionary cites them without proof);
  - the Euclidean cone: owned by LengthSpacesAndPointedLimitsDictionary;
  - §§3.5, 11.3, 12.3: owned here (GromovHyperbolicGroups leaves them here);
  - the Riemannian covering form of Cartan–Hadamard: owned by RiemannianGeometry, and it is a different object from §6.5.

Source independence: 14 passages compared with 3 sources (Leary13, Agol13, AKP19), none shared beyond forced phrases (longest run 6 words, Leary13 line 1214, "a closed local geodesic of length"); largest share BH99, about 220 of about 250 locators; its text and contents page could not be read. Arrangement compared through the README's own BH item numbers: follows BH Part II (R03).

Research link: Layers 9 and 13–14 are the tools of Agol (arXiv:1204.2810, 2012), whose proof of Theorem 3.1 makes `X ∪_Y C_π` an NPC cube orbicomplex by BH II.11.1 and develops it by Haefliger. Leary (J. Topol. 2013), Appendices B–C, proves the flag and cube criteria in every dimension. This rests on Agol13 lines 181–184 and Leary13 Appendix B.

Scope: mainstream mathematics — headline targets are theorems of Bridson–Haefliger, Grundlehren 319, Springer 1999 (DOI 10.1007/978-3-662-12494-9, a Springer DOI), and Leary, J. Topol. 6 (2013) (DOI 10.1112/jtopol/jts035, from its arXiv record); no source is the pull request author's own.

## Not verifiable

- BH99 (Bridson–Haefliger, Springer): its DOI resolves only to a paywalled page, and the publisher's contents page requires a login. So none of its locators was checked against the text, including those of the sample: I.2.16, II.1.4, II.1.12, II.3.1, II.3.3, II.2.9, I.5.6–I.5.11, II.4.14, I.7.28–I.7.30, II.5.18, II.6.10, I.8.10, II.2.8, II.7.5, II.7.8, II.6.8, III.H.1.5, I.5.19–I.5.27, II.11.2, II.11.6, II.11.13–II.11.14, III.C.2.13–III.C.3.13 and III.G.2.9–III.G.3.19.
- Berestovskii 1983, Haefliger 1991, Gromov 1987, Burago–Burago–Ivanov 2001 and Agol–Groves–Manning 2016 were not fetched: the README cites them through BH, and none is in the sample.

Automatic checks set aside as false positives: the citation resolver reported `IsCATSpace.exists_gromovProduct` and `IsLocalIsometry.injective_fundamentalGroup_map` as found nowhere, although `Suggested.lean` declares both.

## Source issues

- **Misprint** in Leary13 at Theorem B.9, p. 28: the source says D is a combinatorially convex subcomplex of D; it should be a subcomplex of C; affects nothing.
- **Misprint** in AKP19 at the proof of 12.10, p. 181: the third angle is written with v₁ twice; it should be the angle at v₃ between v₁ and v₂; affects nothing.

## For the human reviewers

- Not tested: Bridson–Haefliger, which carries about 220 of the roughly 250 locators, could be read neither in its text nor in its contents page (paywall; publisher login). Its wording was not compared, and the arrangement was compared only through the README's own item numbers.

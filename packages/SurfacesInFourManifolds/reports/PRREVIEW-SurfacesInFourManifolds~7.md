# Review of SurfacesInFourManifolds (pull request #3781 at 26ee277)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired (the converse of 3.1 is now stated per component, and the Morse-position theorem carries the manifold, Hausdorff and countability hypotheses on `Y`), and the repairs introduce no new problem. There is one small correction, on the reason the module docstring gives for not stating the parallel-copies result; it does not block. For the human reviewers: Hirsch, which carries most of the locators, could not be read.

## C01 — The docstring's reason for leaving out the null-homologous pairs of parallel copies does not hold at the pins

The module docstring of `Suggested.lean` (the item on parallel copies, §4.2) says that "the null-homologous union of `j` oppositely oriented pairs needs a homological orientation of a disjoint union" and that this has no carrier. A reader concludes that the library lacks something it has. Mathlib gives a disjoint union its charts (`ChartedSpace.sum`, Mathlib/Geometry/Manifold/ChartedSpace.lean), so `TauCeti.HomologicalOrientation (S ⊕ S) (EuclideanSpace ℝ (Fin 2)) 2` is a type at the pin (it elaborates in the file's `Closed` section), and Tau Ceti has reversal (`InvolutiveNeg`, AlgebraicTopology/Singular/LocalHomology/Orientation/Homological.lean) and pullback along open embeddings (`TauCeti.HomologicalOrientation.comap`). Moreover the class of a pair needs no disjoint union: the statement

    oS.mapFundamentalClass _ ⟨fun x ↦ F.tube (x, p), _⟩ + (-oS).mapFundamentalClass _ ⟨fun x ↦ F.tube (x, q), _⟩ = 0

elaborates against the file's `FramedSurface`, and it follows from `mapFundamentalClass_neg` and `mapFundamentalClass_eq_of_homotopic`, as the README's 4.2 already says.

The smallest change: keep the item and replace its last clause, for instance by "the class of an oppositely oriented pair vanishes by Tau Ceti's `mapFundamentalClass_neg` and homotopy invariance, so it asks an implementer for nothing and is not stated; the pinned libraries have no construction of the orientation of a disjoint union from those of its parts". The first reason of the item (homotopy classes of framings have no carrier) is right as it stands.

## Previous findings

- R01 — repaired: 3.1 now reads "for oriented `Σ`, `e = 0` on every component implies that the normal bundle is trivial (2.4)", and the summary says "normal Euler numbers of the components".
- R02 — repaired: the `Morse` section's `variable` block has `[IsManifold J ∞ Y] [T2Space Y] [SecondCountableTopology Y]`; README 7.1 says "a Hausdorff, second countable manifold over a boundaryless model `J` of dimension `n`". All three appear in the elaborated type.
- C01 — repaired: the Check of 1.2 uses the unit disc in the disc of radius `2` with explicit charts, and says why the interval fails both conditions.
- C02 — repaired: "(`k = 1`, `n = 4`)".
- C03 — repaired, with the slip of C01 above: the docstring names neat tubes, parallel copies and the capped link cobordisms, each with what it lacks.
- N01 — repaired: "Rolfsen, *Knots and Links*, Chapter 5, §D" in 3.3 and in the References (not checked against the text, see below).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 7.1 Morse position (Lean), binder `cs` with `hcs : cs = scalarRegularBandChartedSpace …` | `subst hcs`; `S = ∅`; `k = n = 0`; `k > n` | after `subst` the previous statement; empty map, `g = f`, both conjuncts vacuous; interval `{y} × [0,1]`, no critical point; no neat `f`, vacuous | same statement as before, hypotheses on `Y` now present | none |
| 7.1 README, `Y` over `J` of dimension `n` | `hn : finrank (E' × ℝ) = n + 1` | `dim E' = n`, band over `𝓡∂ (n + 1)` | README and Lean agree | none |
| 3.1 converse, per component | two lines in `ℂP² # (−ℂP²)`; connected `Σ` | components `e = +1, −1`: hypothesis fails, as it should; connected: `H²(Σ) ≅ ℤ`, `e = 0` iff Euler class `0` | true | none |
| Summary, "Euler numbers of the components" | closed oriented `S` with `m` components | `H²(S; ℤ) ≅ ℤ^m`, coordinate `i` is `e` of component `i` | true | none |
| 1.2 Check, disc in disc | charts at `(1, 0)`: `(1 − r, θ + 1)`, `(2 − r + θ, θ + 1)` | source point ↦ `(0, 1)`, on the boundary; target ↦ `(1, 1)`, interior; `(u₀, u₁) ↦ (u₀ + u₁, u₁)`, determinant `1`; target chart positive for `r < 3/2`, `|θ| < 1/4` | embedding, boundary condition fails | none |
| 1.2 Check, `[0,1] ⊂ [0,2]` | chart at `1`; normal form `equiv ∘ (·, 0)` | source chart value `0`; target chart value `≠ 0` (interior point); linear map sends `0` to `0` | fails both conditions, as stated | none |
| 7.1 Check *Higher dimension* | `S²` in `S⁴ × [0, 1]` | `k + 1 = 2`, `n + 1 = 5`; `c₀ = c₂ = 1`, `χ = 1 + 1 = 2`, `χ(∂₀S) = 0` | true with `k = 1` | none |
| Docstring, neat tubes lack smooth collars | `TauCeti.IsCollar` at the pin | fields `isOpenEmbedding`, `apply_zero` only: no smoothness | true | none |
| Docstring, parallel copies | class of a pair; orientation on `S ⊕ S` | sum statement elaborates; `HomologicalOrientation (S ⊕ S) …` elaborates; `comap`, `Neg` at the pin | second reason inaccurate | C01 |
| Docstring, capped link cobordisms | KhovanovHomology 7.1, GeometricTopology 1.1, 1.3 on main | "7.1 Collared link cobordisms", "1.1 Smooth collars", "1.3 Gluing along the boundary and handle attachment" exist | citations resolve | none |

The rows for untouched statements stand as in the previous review, of `7c45ff4`.

- Source locators checked against the text: 0 of 1 changed (Rolfsen, Chapter 5, §D: no readable copy).
- Library declarations opened at the pins: Mathlib `ImmersionAtProp` (Geometry/Manifold/Immersion.lean), `ChartedSpace.sum` (Geometry/Manifold/ChartedSpace.lean); Tau Ceti `IsCollar` (Geometry/Manifold/Boundary/Collar/Global.lean), `scalarRegularBandChartedSpace`, `isManifold_scalarRegularBand` (Geometry/Manifold/RegularValue/Scalar/Sublevel.lean), `HomologicalOrientation.comap` (AlgebraicTopology/Singular/LocalHomology/Orientation/OpenEmbedding.lean), `mapFundamentalClass_neg`, `mapFundamentalClass_eq_of_homotopic` (AlgebraicTopology/Singular/LocalHomology/FundamentalClass.lean).
- Cross-roadmap citations resolved: 3 in the changed passages (GeometricTopology 1.1, 1.3; KhovanovHomology 7.1), all on main; none unresolved.
- Automatic checks: all text checks pass; `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` exits with five `sorry` warnings and nothing else.
- One-tactic probe on the changed theorem (`rfl`, `subst hcs; simp`, `infer_instance`, `subst hcs; exact?`) on a scratch copy: not closed. Its elaborated type compared with README 7.1: they agree.
- Pull request text read against this head: no sentence contradicted, no unstated change.
- Overlap check: read KnottedSurfaceMovies, FourDimensionalTorusSurgery, SkeinLasagnaModules (open), GeometricTopology, KhovanovHomology, TangentialBordism (main); closed representability is owned by CharacteristicClasses C2.4a and cited; nothing else shared. The change adds, removes and reorders no layer.
- Source independence: changed passages only: 0 passages compared with 0 sources (the change adds one locator, into Rolfsen, whose text was not readable, and no prose taken from a source); largest share Hirsch 1976, 9 of 13 locators; Hirsch's text and contents not readable, so wording and arrangement were not tested against it; the arrangement is unchanged.
- Research link: the README's targets are prerequisites of the SkeinLasagnaModules, FourDimensionalTorusSurgery and KnottedSurfaceMovies roadmaps; it cites Massey 1969 (Whitney's conjecture on normal Euler numbers) and Gompf–Stipsicz 1999, Proposition 1.2.3. Rests on the README and the Gompf–Stipsicz preview.

## Not verifiable

- Rolfsen, *Knots and Links*, Chapter 5, §D (the new locator of 3.3): the roadmap's source manifest has no entry for it and the previous review found no legal copy; the chapter and section were not checked against the text.
- Hirsch, *Differential Topology* (1976), all nine locators: recorded as paywalled and cited by locator alone.
- Massey, *Proof of a conjecture of Whitney*, §2, Theorem: as in the previous review, only the value `±2` was confirmed, through a restatement.

Automatic checks set aside as false positives: run without the candidate merge order, the dependency check reports that this roadmap is not yet in the merge order; a new roadmap is placed after its last supplier, and with that placement the check reports no problem.

## Source issues

- none

## For the human reviewers

- Not tested: Hirsch 1976 carries 9 of the README's 13 source locators (README References) and could not be read, nor its contents page; wording and arrangement were not compared with it.

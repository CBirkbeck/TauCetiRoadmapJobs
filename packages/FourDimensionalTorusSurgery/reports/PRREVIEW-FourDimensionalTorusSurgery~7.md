# Review of FourDimensionalTorusSurgery (pull request #3780 at 6203c91)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 82 lines changed since `23bc6ca`, and both findings of the previous review are repaired. The formula defining the signature of a manifold with boundary in §4.4 now cups two relative classes, and the route for Novikov additivity is now correct linear algebra (`V = K^⊥`, `σ(X) = σ(K^⊥/K) = σ(V)`). The small correction and both format notes are repaired too, and the five Lean signatures that replaced `letI` by an instance binder with an equation elaborate and say what the README says. There are no small corrections and no format notes; two cited texts could not be read legally, which is left to the human reviewers.

## Questions for the author

- For "depends only on the image of the meridian" (§2.1 and the References) the locator is Gompf–Stipsicz, Section 8.3, pp. 310–311. Is that the passage meant, rather than Section 3.3 ("Logarithmic transformation")? No legal copy of the book's text could be read, so the page could not be checked.

## Previous findings

- R01 — repaired: §4.4 now reads `(a, b) ↦ ⟨PD⁻¹(a) ∪ PD⁻¹(b), [W, ∂W]⟩` with `PD : H^{2k}(W, ∂W; ℚ) ≅ H_{2k}(W; ℚ)`, "so that the cup product lies in `H^{4k}(W, ∂W; ℚ)`".
- R02 — repaired: the route takes `K ⊆ V`, shows `K` isotropic and `V = K^⊥`, `σ(V) = σ(W₁) + σ(W₂)`, and "for an isotropic subspace `K` of a nondegenerate symmetric form … `σ(X) = σ(K^⊥/K)`".
- C01 — repaired: "The inclusion `X₀ → puncture Φ` is a homotopy equivalence: `X₀` is a strong deformation retract of `puncture Φ`", with the homotopy `Φ(z, y) ↦ Φ((1 − t) z + t z/|z|, y)` fixing `X₀`.
- N01 — repaired: the module docstring is titled "target signatures" and says the file "states the roadmap's headline theorems against the pinned Mathlib and Tau Ceti".
- N02 — repaired: §1.2 now says "through this structure, which we call the Dehn filling of the regluing"; no undeclared name in code font.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.4 definition of `σ(W)` | disc bundle of Euler number 1 over `S²`, `a = [S²]`; closed `W` | `PD⁻¹(a) ∈ H²(W, ∂W)`, square in `H⁴(W, ∂W) = ℚ`, value `a·a = 1`; closed case is the usual cup form | intended form | none |
| §4.4 Novikov route, `V = K^⊥` | `T²×S² = T²×D² ∪ T²×D²`; `ℂP²` = disc bundle ∪ ball | `K = V = ⟨[T²]⟩`, `V/K = 0`, `σ = 0 = 0+0`; `Y = S³`, `K = 0`, `V = ℤ`, `σ = 1 = 1+0` | holds | none |
| §4.4 route, `σ = σ(K^⊥/K)` | `diag(1,−1)`, `K = ⟨(1,1)⟩`; `diag(1,1,−1)`, `K = ⟨(1,0,1)⟩`; `diag(1,0)` | `K^⊥ = K`, `σ = 0`; `K^⊥/K = ⟨e₂⟩` with form `1`, `σ = 1`; degenerate case now excluded by "nondegenerate" | holds | none |
| §4.4 route, radical of `V` | `K ⊆ K^⊥`, form nondegenerate | `rad(K^⊥) = K^⊥ ∩ K^⊥⊥ = K^⊥ ∩ K = K` | holds | none |
| §4.4 route, pull-back along `H(W₁) ⊕ H(W₂) → V` | kernel = image of `H_{2k}(Y)` (Mayer–Vietoris) | kernel lies in the radical of the orthogonal sum, so the signature is unchanged | holds | none |
| §3.1 deformation retraction | `|z| = 1`; `t = 0`, `t = 1`; continuity | `(1−t)z + tz = z`; identity; `z/|z|`; the two pieces `X₀` and `Φ((closedBall 0 1 ∖ {0}) × T²)` are closed in `puncture Φ` and agree on the overlap | holds | none |
| §1.2 Dehn filling sentence | names at the pin | `TauCeti.DehnFilling` (structure), `IsSolidTorusNeighborhood.exists_dehnFilling` present | holds | none |
| `Regluing.isManifold` (Lean) | elaborated type | `[cs : ChartedSpace H (Regluing Φ g.toHomeomorph)]`, `cs = Regluing.chartedSpace hΦ g.toHomeomorph →` conclusion on `cs`; `H` inferred from `cs` | equals README §1.3 "with this atlas" | none |
| `Regluing.nonempty_diffeomorph_of_diffeotopy` (Lean) | elaborated type; `g = g′` | two binders `cs`, `cs′`, each pinned by its equation; for `g = g′` both equal the same atlas | equals §1.5 | none |
| `TorusSurgery.nonempty_diffeomorph_of_surgerySlope_eq`, `…_eq_one` (Lean) | elaborated types; `A = A′` | `cs` on `TorusSurgery Φ A`, `cs′` on `TorusSurgery Φ A′`, the target `X` keeps its own atlas; no cross-resolution since `A`, `A′` are distinct variables | equals §2.1 | none |
| `TorusSurgery.orientable` (Lean) | elaborated type | `[Orientable I X] [cs : …] (cs = Regluing.chartedSpace hΦ (torus3Homeomorph A)) → Orientable I (TorusSurgery Φ A)` | equals §2.2 | none |

The rows for the untouched statements stand as in the previous review, of `23bc6ca`.

- Source locators checked against the text: 0 new (the changed passages add none; the Novikov locator, Atiyah–Singer III, Proposition (7.1), is unchanged and still unreadable).
- Library declarations opened at the pin: Tau Ceti `DehnFilling` (LowDimTopology/DehnSurgery/Filling.lean), `IsSolidTorusNeighborhood.exists_dehnFilling` (LowDimTopology/DehnSurgery/Existence.lean), `chartedSpaceOfIsOpenEmbedding`, `isManifold_chartedSpaceOfIsOpenEmbedding` (Geometry/Manifold/Gluing/Basic.lean).
- Cross-roadmap citations in the changed passages: AlgebraicTopology 6.4, IntegralLattices, TangentialBordism §6.5, FourManifolds *Conventions*, GeometricTopology 1.3, unchanged from the previous head and resolved there; the citation resolver reports no cross-roadmap citation found nowhere.
- Automatic checks: every check passed on this head. Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` gives 21 `sorry` warnings and nothing else. `#check @name` on the five changed theorems, compared with README §§1.3, 1.5, 2.1, 2.2: each carries its atlas binder and equation; no binder lost.
- One-tactic probe on a scratch copy of the five changed theorems (`simp`, `rfl`, `infer_instance`, and each after `subst_vars`, also `exact ⟨Diffeomorph.refl _ _ _⟩`): all stay open; none is padding.
- No change outside the roadmap folder. The title and description were read against this head: the change touches no supplier, section, headline or declaration name, and no sentence of the description is contradicted.
- Overlap check: read SurfacesInFourManifolds, GraphManifolds, TanglesLongKnotsAndSatellites, SurfaceBundlesAndMappingClassGroupsOfSpheres, GeometricTopologyPartII, GeometricTopology, FourManifolds, MorseNovikov (scopes as in the previous review; the change adds no object); framings and normal Euler numbers: SurfacesInFourManifolds; linear torus maps and torus bundles: SurfaceBundlesAndMappingClassGroupsOfSpheres; mapping classes of `T³`: GeometricTopologyPartII; boundary gluing and knot exteriors: GeometricTopology; closed signature: FourManifolds; each cited here, nothing owned twice.

Source independence: changed passages only; 4 passages (the §4.4 definition, the Novikov route, the §3.1 retraction sentence, the module docstring) compared with the 3 readable sources (AurouxDonaldsonKatzarkov, BaldridgeKirk, FintushelStern), none shared; largest share AurouxDonaldsonKatzarkov, 2 of 6 locators; no layer added, removed or reordered, so the arrangement stands as compared before: independent. The texts of Atiyah–Singer III and Gompf–Stipsicz could not be read.

Research link: the slope theorem, van Kampen formula and invariance of `χ` and `σ` are the inputs of Fintushel–Stern knot surgery (1998) and of Luttinger surgery as used by Auroux–Donaldson–Katzarkov (2003) and Baldridge–Kirk (2008, an exotic `CP² # 3(−CP²)`); rests on README §§2.4, 4.1, 5.2 and on those three texts as read.

## Not verifiable

- Atiyah–Singer III, §7, Proposition (7.1), p. 588 (cited in §4.4): only the JSTOR page (DOI 10.2307/1970717) was found; no legal open copy. The rewritten route was checked as mathematics, not against this text.
- Gompf–Stipsicz, Section 8.3, pp. 310–311 (cited in §2.1): no legal copy of the text.
- The published numbering of Baldridge–Kirk (Geom. Topol. 12) and Fintushel–Stern (Invent. Math. 134) was checked only against the arXiv versions (math/0702211v1, dg-ga/9612014v2).

## Source issues

- **Misprint** in FintushelStern1998 at Section 1, the paragraph after the definition of `X_K` (arXiv v2, p. 4): the source says simple connectivity follows because `π₁(X ∖ F)` is trivial, with `F` undefined; it should be `π₁(X ∖ T)`; affects nothing.

## For the human reviewers

- Two cited texts could not be read legally: Atiyah–Singer III (JSTOR only), the sole source for §4.4's Novikov additivity, and Gompf–Stipsicz §8.3. The wording and locators of §4.4 and §2.1 were not compared against them.

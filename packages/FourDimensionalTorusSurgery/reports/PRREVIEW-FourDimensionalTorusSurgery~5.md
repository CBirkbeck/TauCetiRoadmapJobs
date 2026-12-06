# Review of FourDimensionalTorusSurgery (pull request #3780 at b27a714)

**Verdict:** needs changes

**Summary.** Changes are needed. One Lean target is false: `Regluing.exists_homeomorph_of_id` drops the compactness of the core that the README assumes, and without it the regluing by the identity is not `X`. Three README sentences state false mathematics: the "compactness of the core" Check says `inl` is not an open embedding when it is; the rows-versus-columns Check of §0.2 cannot tell the two readings apart; and §4.4 says the intersection form of `S¹ × N` vanishes identically. The generalized-surgery signature formula of §4.4 also lacks its orientation hypothesis. There are seven small corrections and two format notes, none blocking. Nothing needs a human decision beyond two cited texts that could not be read legally.

## R01 (P1) — `Regluing.exists_homeomorph_of_id` is false as stated, because it omits the compactness of `F`

The theorem is part of the acceptance test, and an implementer cannot prove it. Its signature (`Suggested.lean`, lines 234–236) assumes only `[T2Space X]` and `IsOpenEmbedding Φ`. The section's variables give `F` a topology and nothing more, and the elaborated type confirms that `CompactSpace F` is absent. The README states the result under Layer 1's standing hypothesis "`F` a compact Hausdorff space" (lines 211–212).

Counterexample: take `F = ℝ`, `X = ℂ × ℝ` and `Φ(z, y) = (z, arctan y)`, which is an open embedding.
- The point `x₁ = (0, π/2)` lies in `puncture Φ`. Let `U` be the set of points of `puncture Φ` within `1/10` of `x₁`.
- The set `inl(U)` is open in the regluing: its preimage in the disjoint sum is `U` on the left and `{c ∈ ℂˣ × ℝ : Φ c ∈ U}` on the right, and both are open.
- Any `e` as in the statement sends `inl(U)` onto `U`. But every neighbourhood of `x₁` in `X` contains the core points `(0, π/2 − δ)`, so `U` is not open in `X` and `e` cannot be a homeomorphism.

Repair: add `[CompactSpace F]` to the signature of `Regluing.exists_homeomorph_of_id`.

## R02 (P2) — The Check "Compactness of the core" in §1.1 says `inl` is not an open embedding, but it is one

A reader is told the wrong reason why compactness is needed. The sentence also contradicts the roadmap's own `Regluing.isOpenEmbedding_inl` (`Suggested.lean`, line 192), which, correctly, assumes no compactness. The Check (README lines 251–253) ends: "`puncture Φ` is not open, and `inl` is not an open embedding".

In the arctan example of R01, `inl` is injective and continuous, and it is open from the subspace `puncture Φ`: the computation in R01 shows that `inl(U)` is open for every open `U` of `puncture Φ`. Its range is the complement of the core points `inr(0, y)`, and that is open as well. What fails is the trivial regluing: the continuous bijection `inl x ↦ x`, `inr c ↦ Φ c` is not open at `(0, π/2)`.

Repair: replace "and `inl` is not an open embedding" with "and the regluing by the identity is not `X`: the bijection `inl x ↦ x`, `inr c ↦ Φ c` is continuous but not open at `(0, π/2)`".

## R03 (P2) — The Check "Columns, not rows" in §0.2 cannot separate the two readings, so its conclusion is false

The Check is meant to exclude the most plausible wrong definition, but on its own examples that definition gives the same answers. The README's matrix `A = [[0, 1, 0], [1, 0, 0], [0, 0, 1]]` is symmetric (README lines 172–176):
- `A (1 + 5E₀₁) = [[0, 1, 0], [1, 5, 0], [0, 0, 1]]` has first row `(0, 1, 0)`, the same as `A`.
- `A (1 + 5E₁₀) = [[5, 1, 0], [1, 0, 0], [0, 0, 1]]` has first row `(5, 1, 0)`.

So a first-row reading also identifies the first pair and separates the second. "A definition reading the slope off the first row would identify the wrong pairs" is false here.

Repair: take `A = 1`.
- `1 + 5E₀₁ = [[1, 5, 0], [0, 1, 0], [0, 0, 1]]` has first column `e₀` (slope `μ`) but first row `(1, 5, 0)`.
- `1 + 5E₁₀` has first column `(1, 5, 0)` (slope `μ + 5α`) but first row `(1, 0, 0)`.

So the row reading separates the first pair and identifies the second, which is exactly what the Check should exhibit.

## R04 (P2) — The intersection form of `S¹ × N` does not vanish identically

The sentence gives a false reason for a true result. A proof that follows it fails at the first closed `N` with `b₁ ≠ 0`. README §4.4 (lines 704–706) states `σ(S¹ × N) = 0` "for every compact oriented three-manifold `N`, the form vanishing identically", and extends this "by the same Künneth argument" to dimension `4k`.

Counterexample: for `N = S¹ × S²`, `S¹ × N = T² × S²`. The classes `[T² × pt]` and `[pt × S²]` meet once, so the form is `[[0, 1], [1, 0]]`. It is not zero, though its signature is `0`.

The correct Künneth argument is this. In the splitting `H_{2k}(S¹ × N) = H_{2k}(N) ⊕ [S¹] × H_{2k−1}(N)`, both summands are isotropic: copies of `N` at different points of `S¹` are disjoint, and two `(2k − 1)`-cycles in `N^{4k−1}` can be made disjoint. So the form is off-diagonal, `(x, y) ↦ (x, −y)` is an isometry from it to its negative, and its signature is zero.

Repair: replace "the form vanishing identically" with "the form being off-diagonal in the Künneth splitting (for `D² × T²` it vanishes identically)". The parenthesis "by the same Künneth argument" can then stay.

## R05 (P2) — The signature formula for generalized torus surgery needs an orientation hypothesis on the gluing

As written, the formula is false for half of the gluings it covers. README §4.4 (lines 707–708) states "for generalized surgery `σ(X₀ ∪_g Z) = σ(X) + σ(Z)`" for any diffeomorphism `g` of `T³`. Neither §3.3 (line 507) nor §4.4 orients `Z` or restricts `g`.

Counterexample:
- Take `Z = E(1)` minus an open tubular neighbourhood of a regular fibre. Then `∂Z = T³` and `σ(Z) = −8`.
- Take `η` orientation-preserving and `g = L_{diag(−1, 1, 1)}`, which has determinant `−1`.
- The orientation of `X₀ ∪_g Z` that extends the orientation of `X₀` restricts to `−Z` on `Z`. So `σ(X₀ ∪_g Z) = σ(X) + 8`, while the formula gives `σ(X) − 8`.

Repair: add "for oriented `Z`, `η` orientation-preserving onto `∂Z` and `g` orientation-preserving (so that `X₀ ∪_g Z` has an orientation restricting to those of `X₀` and `Z`)". This is the analogue of the `det A = 1` already stated in that bullet.

## C01 — The van Kampen targets in Lean assert only an abstract isomorphism, while the README says it is induced by `inl`

README §4.1 (line 620) says "the isomorphism induced by `inl`". `TorusSurgery.fundamentalGroup_mulEquiv` and `TorusSurgery.abelianization_mulEquiv` (`Suggested.lean`, lines 395–416) conclude only `Nonempty (… ≃* …)`. That statement is weaker, and a consumer who needs naturality in `inl` cannot use it.

Two repairs would work. One is to state that the map induced by `inl` is surjective with kernel the normal closure of `[γ_A]`. The other is to name the isomorphism, and keep the `Nonempty` forms as corollaries named `nonempty_*`.

## C02 — FourManifolds defines the intersection form and signed signature in its Conventions, not in §1.1

The README cites "FourManifolds 1.1" for the signature of a closed oriented four-manifold in four places:
- README line 119–120 (Conventions);
- README line 693 (§4.4);
- README line 922 (the supplier contracts);
- the module docstring of `Suggested.lean`, line 41.

On main, FourManifolds §1.1 is "Projective and product generators", about the generators of `CP²` and `S² × S²`. The integral intersection form `Q_M` and the signed signature are defined in its *Conventions* section. Cite "FourManifolds, *Conventions*" for the definition, and §1.1 only for the `CP²` and `S² × S²` values.

## C03 — SeibergWittenTheory does not plan the knot-surgery formula

README line 832 says the Seiberg–Witten knot surgery formula "belongs to SeibergWittenTheory". That roadmap on main stops at compactness, the invariant and wall-crossing. It never mentions knot surgery, Fintushel–Stern or the Alexander polynomial.

Repair: say that the formula is outside this roadmap and is planned by no roadmap yet. If you want to name what it would need, that is a gluing formula for Seiberg–Witten invariants along `T³`.

## C04 — The second Check of §5.2 does not show what its last clause says

The example (README lines 787–791) computes correctly that `X_K ≃ S¹ × S³`, but then `π₁(X_K) = ℤ ≠ 1`. So it says nothing about whether `π₁(X ∖ T) = 1` is necessary for `π₁(X_K) = 1`.

Repair: end with "so knot surgery can leave `X` unchanged although `K` is knotted; the simple-connectivity item does not apply here (`π₁(X_K) = ℤ`)". Alternatively, drop the "sufficient, not necessary" clause.

## C05 — §1.3 calls the regluing second countable without assuming that `X` is

README line 298 says "The regluing is `T2`, second countable and of the same dimension as `X`". The setting of §1.3 does not assume second countability, and the Conventions make it an explicit hypothesis. §1.1 states it correctly ("second countable when `X` and `F` are"). Add "when `X` is second countable".

## C06 — `Regluing.lift`, `lift_inl`, `lift_inr` and `hom_ext` are API, not acceptance targets

No headline statement uses these four declarations (`Suggested.lean`, lines 205–230). `lift_inl` and `lift_inr` hold by `rfl`, so as targets they ask an implementer for nothing.

Two repairs would work. One is to mark them in their docstrings as sanity checks of the quotient's universal property. The other is to drop them and describe the universal property in prose in README §1.1; that sentence currently names them in backticks.

## C07 — The description names only two of the four open suppliers

The description says the main suppliers are GeometricTopology, Tau Ceti and "the draft sibling roadmaps SurfaceBundlesAndMappingClassGroupsOfSpheres … and GraphsOfSpaces". The README also takes inputs from two roadmaps that are still open pull requests:
- SurfacesInFourManifolds (§§2.4, 3.1, 3.3, 4.3, for framings and normal Euler numbers);
- GeometricTopologyPartII (§8.3, for the mapping classes of `T³`).

Add both to that sentence. They are what the dependency list below it already records.

## N01 — `Suggested.lean` imports four Mathlib submodules instead of `import Mathlib`

Lines 1–3 and 14 of `Suggested.lean` import Mathlib submodules. Use the single line `import Mathlib`, followed by the `TauCeti.*` modules.

## N02 — The module docstring describes the file as non-exhaustive "suggested forms"

The docstring (lines 16–22) describes the file as "suggested forms … for particular milestones". The house form is "<title>: target signatures", stating that the file holds the roadmap's headline theorems against the pins. The paragraph on what is not statable is already in the right form.

## Questions for the author

- For "depends only on the image of the meridian" (README §2.1, line 390), you cite Gompf–Stipsicz, Section 8.3, pp. 310–311. Is that the intended locator, or is Section 3.3, "Logarithmic transformation" (p. 82), meant? Only the publisher's preview with the table of contents could be read legally. It confirms that §8.3 ("The topology of elliptic surfaces") runs from p. 303 to p. 319, but not what pp. 310–311 say.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.1 `L_A` and its Checks | `diag(−1,1,1)`, `diag(−1,−1,1)`, `2·1` | determinants −1, +1, 8; `e₀ ↦ −e₀` | holds | none |
| §0.2 primitivity, slope iff | `[[2,1,0],[3,2,0],[0,0,1]]`; `(2,4,0)` | det 4−3 = 1; gcd 2, not primitive; `A⁻¹A′e₀ = ±e₀ ⇔ Ae₀ = ±A′e₀` | holds | none |
| §0.2 Check columns vs rows | `A`, `A(1+5E₀₁)`, `A(1+5E₁₀)` | first columns (0,1,0),(0,1,0),(5,1,0); first rows (0,1,0),(0,1,0),(5,1,0) | Check cannot separate readings | R03 |
| §0.3 `ψ_B` | `B = [[ε,c],[0,D]]` | `cone L_B(re(θ),y) = (re(εθ+c·y), Dy) = (z^{(ε)}e(c·y), L_D y)` | holds | none |
| §0.3 Checks | rotation by 1/2; `1+E₁₀` | extends as `z ↦ −z`; meridian ↦ `μ+α ≠ 0` in `H₁(ℂ×T²)` | holds | none |
| §1.1 `isOpenEmbedding_inl` (no compactness) | `F = ℝ`, `Φ = (z, arctan y)`, `g = id` | preimage of `inl(U)` is `U ⊔ (Φ⁻¹U ∩ ℂˣ×ℝ)`, open | true; README Check says otherwise | R02 |
| §1.1 `exists_homeomorph_of_id` | same, `x₁ = (0, π/2)` | `inl(U)` open; `e(inl U) = U` not open in `X` | false without `CompactSpace F` | R01 |
| §1.1 Hausdorff (`t2Space`) | `x ∉ range Φ` vs `inr(0,y)` | `Φ(closedBall(0,ε)×F)` compact, closed, misses `x` | holds | none |
| §1.1 Check cone direction | `F = pt`, `X = ℂ`, `g = θ+½` | regluing ≅ ℂ by `z ↦ −z`; inversion gives `S²` | holds | none |
| §1.3 smooth structure | overlap `Φ(ℂˣ×F)` | transition `Φ∘cone g∘Φ⁻¹`, smooth since polar coordinates analytic on `ℂˣ` | holds; second countability unconditional | C05 |
| §1.4 inverse regluing | `Regluing inr g⁻¹` | `c′ ~ inr(cone g⁻¹ c′) = inl Φ(c′)`, i.e. `Regluing Φ id` | holds | none |
| §1.4 products (`nonempty_homeomorph_prod`) | `P` compact T2, `g` continuous | `id_P ×` quotient map is quotient (P locally compact); relations correspond | holds | none |
| §1.5 diffeotopy (Lean) | `h = g⁻¹g′` | TauCeti `Diffeotopy` starts at identity; cap map `cone h_{λ(r)}`, identity near core | holds | none |
| §1.6 framings | change `(c₁,c₂)` | shear `1+c₁E₀₁+c₂E₀₂`; torsor `H¹(T²;ℤ)=ℤ²` (SurfacesInFourManifolds §2.4) | holds | none |
| §2.1 slope theorem (Lean) | `A′ = AB`, `B` in stabilizer | slope `±Ae₀` unchanged; `ψ_B` extends `cone L_B` | holds | none |
| §2.1 trivial slope (Lean), Check | `[[−1,0,0],[0,0,1],[0,1,0]]` | `Ae₀ = −e₀`; `ψ_A = (z̄,(y₂,y₁))` | holds | none |
| §0.2 every slope in `SL₃(ℤ)` (Lean) | `(2,3,0)`; `diag(−1,1,1)` | completion of det 1 exists; sign flip changes det, not slope | holds | none |
| §2.1 Check on `S¹×S³` | slopes `2μ+β`, `3μ+β`, `β`, `μ` | `π₁ = ℤ×ℤ/2, ℤ×ℤ/3, ℤ², ℤ` (β trivial in `π₁(S³∖U)`) | holds | none |
| §2.2 `TorusSurgery.orientable` (all `A`) | `det A = −1` | overlap `ℂˣ×T²` connected; flipping cap orientation makes the gluing compatible | holds | none |
| §2.3 reframing | `1+E₀₁`; general shear | `α ↦ μ+α`; `(p,q,r) ↦ (p+c₁q+c₂r, q, r)` | holds | none |
| §2.4 Luttinger | `S_kS_l` | `(qE₁₀+rE₂₀)² = 0`, so `S_kS_l = S_{k+l}`; `k = 0` trivial | holds | none |
| §3.3 Check caps | `T³×[0,1]` capped by `1,1` and `1,[[0,1,0],[1,0,0],[0,0,1]]` | `T²×S²`, `π₁ = ℤ²`; `S¹×S³`, `π₁ = ℤ`; both `χ = 0` | holds | none |
| §3.4 polygonal caps, Check | `T²×[0,1]²` | depth-two set `T²×{0,1}²`, four corners, rounds to `D²×T²` | holds | none |
| §3.5 mapping torus | `[t+1,x] = [t,φx]` (TauCeti) | `f([1,x]) = σ₀(L_R x,0) = f([0,L_R x])`; `P`-change gives `P⁻¹RP` | holds | none |
| §3.5 Checks | `T(1)³`, `T(0)²`; `A₁A₀` vs `A₀A₁` | `−1`, `−1`, `H₁ = ℤ⊕(ℤ/2)²`; `[[1,1],[1,2]] ≠ [[2,1],[1,1]]` | holds | none |
| §4.1 van Kampen (Lean) | `γ(t) = Φ(e(pt),(qt,rt))` | `inr(e(t),0) = inl γ(t)`; `ℤ³→ℤ²` onto, kernel `ℤe₀` | holds; abstract iso only | C01 |
| §4.2 Betti numbers | field `k` | `b₁(X_A) = b₁(X∖T) − 1` iff `[γ_A] ≠ 0` in `H₁(X∖T;k)` | holds | none |
| §4.3 `eulerChar_eq` (Lean) | Mayer–Vietoris of the two covers | `χ(P) + χ(T²) − χ(T³) = χ(P)` for both `X` and `X_A` | holds | none |
| §4.4 Novikov Check | `CP²` = disc bundle ∪ `B⁴` | `1 + 0 = 1`; `D²×T²` form zero on `H₂ = ℚ` | holds | none |
| §4.4 `σ(S¹×N)` | `N = S¹×S²` | `T²×S²` form `[[0,1],[1,0]] ≠ 0`, signature 0 | "vanishes identically" false | R04 |
| §4.4 generalized surgery | `Z = E(1)∖νF`, `g = L_{diag(−1,1,1)}` | compatible orientation gives `σ(X)+8`; formula gives `σ(X)−8` | orientation hypothesis missing | R05 |
| §5.1 `S¹×K` (Lean) | `A = [[a,0,b],[0,1,0],[c,0,d]]` | `L_A(θ,y₁,y₂) = (aθ+by₂, y₁, cθ+dy₂)`, product in `y₁` | holds | none |
| §5.1 Check on `T⁴` | slope `α` on `T²×(T²∖pt)` | `π₁ = ℤ×F(a,b)`; `b₁ = 3 < 4` | holds | none |
| §5.2 knot surgery | unknot; trefoil | `l_U` bounds meridian disc, `X_U ≃ X`; trefoil group normally generated by meridian | holds | none |
| §5.2 Check 2 | `X = S¹×S³` | `X_K ≃ S¹×S³`, `π₁ = ℤ ≠ 1` | non-necessity not shown | C04 |
| §5.3 product tori | `X = T²×S²`, `B = 1−pE₀₁` | `B(pe₀+e₁) = e₁`; `π₁ = ℤ²/⟨α⟩ = ℤ` | holds | none |

Downstream use: slope theorem, 7 clauses:
- `X` smooth T2 → Mathlib `IsManifold`, `T2Space`;
- framed torus → Mathlib `IsOpenEmbedding`, `IsLocalDiffeomorph`;
- `A`, `A′` → Mathlib `GL`;
- slope → §0.2 `surgerySlope` on TauCeti `Slope`;
- `X_A` → §1.1 `Regluing`, §2.1 `TorusSurgery`;
- atlas → §1.3 `Regluing.chartedSpace` on TauCeti `chartedSpaceOfIsOpenEmbedding`;
- diffeomorphism → Mathlib `Diffeomorph` via §§0.3, 1.4.

Downstream use: van Kampen, 6 clauses:
- connected T2 `X` → Mathlib;
- base point and `γ_A` → §4.1 (hypothesis `hγ`);
- `π₁` → Mathlib `FundamentalGroup`;
- normal closure → Mathlib `Subgroup.normalClosure`;
- isomorphism → TauCeti `isPushout_fundamentalGroup`;
- induced by `inl` → README only (C01).

Downstream use: `σ(X_A) = σ(X)`, 6 clauses:
- closed signature → FourManifolds *Conventions* (C02);
- signature with boundary → §4.4;
- additivity → §4.4;
- boundary gluing → GeometricTopology 1.3 with §3.2;
- compatible orientation → §2.2 TauCeti `Orientable`;
- duality → AlgebraicTopology 6.4.

Not statable in Lean: there is no manifold signature at the pins, and FourManifolds' `Suggested.lean` says the same.

- Source locators checked against the text:
  - BaldridgeKirk2008: Section 2, Lemma 4 (line 390), arXiv p. 11.
  - FintushelStern1998: Section 1, definition of `X_K` and the next paragraph (lines 111–132).
  - AurouxDonaldsonKatzarkov2003: §2.1, Definition 2.1 and Proposition 2.2 (lines 93–117).
  - GompfStipsicz1999: contents only.
  - Atiyah–Singer III: not readable.
- Library declarations opened at the pins:
  - TauCeti `Diffeotopy` (Geometry/Diffeomorphism/Diffeotopy/Basic.lean); `Slope`, `Slope.mk_eq_mk_iff` (LowDimTopology/DehnSurgery/Slope.lean); `Matrix.smulVecHom` (Topology/Algebra/Module/Matrix.lean);
  - TauCeti `SmoothMappingTorus` convention (Geometry/Manifold/Instances/MappingTorus.lean); `FiniteCWType`, `eulerChar`, `eulerChar_union_add_eulerChar_inter`; `IsPrimitive` API (Algebra/Module/Primitive.lean);
  - TauCeti `isPushout_fundamentalGroup`; `chartedSpaceOfIsOpenEmbedding` and its uniqueness theorems (Geometry/Manifold/Gluing/Basic.lean); `Orientable`; `HomologicalOrientation` cup forms (AlgebraicTopology/Cohomology/InsertionForm.lean);
  - Mathlib `QuadraticForm.sigPos` (LinearAlgebra/QuadraticForm/Signature.lean);
  - all 74 dotted README names resolve, the eight roadmap-own ones in `Suggested.lean`.
- Cross-roadmap citations resolved:
  - GeometricTopology §§1.1–1.3, 1.5, 1.7.2, 3.3, 4.4, 5.1;
  - AlgebraicTopology §§3.4, 6.3, 6.4, 7.2, 7.3, 8.7, 8.8;
  - FourManifolds 1.1 (wrong section, C02) and 1.4;
  - DifferentialGeometry 5.1, 5.5b; TangentialBordism §§2.1, 6.5; IntegralLattices; ComplexTori Milestones 5–6;
  - SeibergWittenTheory (C03);
  - SurfaceBundlesAndMappingClassGroupsOfSpheres Conventions and §§4.1–4.4, 5.3, 6.2;
  - GraphsOfSpaces §§6.1, 6.2; SurfacesInFourManifolds §§2.4, 3.1, 3.3, 4.3; GeometricTopologyPartII §8.3.
- Dependency check: `depcheck: 47 roadmaps, 232 edges, 0 problem(s)`; no UPWARD or CYCLE line. All suppliers precede this roadmap, which is last in the merge order.
- Elaboration: `lake env lean` of `Suggested.lean` gives 18 `sorry` warnings and nothing else. Each elaborated type was compared with its README statement. The six flagged lost binders are unused topologies, which is harmless; the one real gap is the missing compactness in R01.
- One-tactic probe on a scratch copy (`simp`, `rfl`, `infer_instance`, `fun_prop`): `isPrimitive_mulVec_meridianVec`, `surgerySlope_eq_iff`, `exists_surgerySlope_eq`, `contMDiff_torus3Map`, `isOpenEmbedding_inl` and `t2Space` all stay open. No sorried target is padding.
- Overlap check: read SurfacesInFourManifolds, GraphManifolds, TanglesLongKnotsAndSatellites, SurfaceBundlesAndMappingClassGroupsOfSpheres, GeometricTopologyPartII, GeometricTopology, FourManifolds and MorseNovikov. Shared objects and their owners, each cited here:
  - framings and torus caps: SurfacesInFourManifolds §§2.4, 4.3;
  - linear torus mapping classes and torus bundles: SurfaceBundlesAndMappingClassGroupsOfSpheres Layer 4;
  - mapping classes of `T³`: GeometricTopologyPartII §8.3;
  - gluing along boundaries and knot exteriors: GeometricTopology §§1.3, 5.1;
  - elliptic fibre sums `E(n)`: FourManifolds Layer 7, a special case not restated here.

  Nothing is owned twice. No other roadmap, open or on main, states torus surgery, knot surgery or Novikov additivity.
- Ownership: this roadmap is the owner of the codimension-two regluing, torus surgery and Novikov additivity, since no other roadmap plans them.

Source independence: 5 passages compared with 3 sources (§2.4 with AurouxDonaldsonKatzarkov2003 lines 93–103; §4.1 with BaldridgeKirk2008 lines 390–401; §5.2's homology and `π₁` items and its definition with FintushelStern1998 lines 111–132; the References entries; the `Suggested.lean` docstrings). Nothing is shared beyond formulas and standard phrases ("normally generates", "acts trivially on `H₁(T)`", 3–4 words). Largest share: AurouxDonaldsonKatzarkov2003, 2 of 6 in-text locators. Contents compared with AurouxDonaldsonKatzarkov2003 (introduction, Luttinger surgery along Lagrangian tori, branched covers) and with the contents of GompfStipsicz1999: independent. The texts of Atiyah–Singer III and of Gompf–Stipsicz §8.3 could not be read.

Research link: the slope theorem, the van Kampen formula and the invariance of `χ` and `σ` are the inputs of Fintushel–Stern knot surgery (1998; homotopy K3 surfaces with prescribed Seiberg–Witten invariants) and of Luttinger surgery as used by Auroux–Donaldson–Katzarkov (2003) and Baldridge–Kirk (2008; an exotic `CP² # 3(−CP²)`). This rests on README §§2.4, 4.1, 5.2 and on FintushelStern1998 §1, BaldridgeKirk2008 §2 and AurouxDonaldsonKatzarkov2003 §2.1.

## Not verifiable

- AtiyahSinger1968III, §7, Proposition (7.1), p. 588 (cited in §4.4): only JSTOR (DOI 10.2307/1970717) was found; the sources service found no legal open copy.
- GompfStipsicz1999, Section 8.3, pp. 310–311 (cited in §2.1): the only open text is the AMS bookstore preview, with the table of contents and the front matter.
- The published numbering of BaldridgeKirk2008 (Geom. Topol. 12) and FintushelStern1998 (Invent. Math. 134) was checked only against the arXiv versions (math/0702211v1 and dg-ga/9612014v2).

Automatic checks set aside as false positives:
- The flag on `letI` in the signatures of `Regluing.isManifold`, `Regluing.nonempty_diffeomorph_of_diffeotopy` and the three Layer 2 diffeomorphism and orientability theorems. The glued atlas depends on the open-embedding hypothesis, so installing it locally is the intended statement, and an instance binder would quantify over arbitrary atlases.
- The eight README Lean names reported as found nowhere. All eight are declared in this roadmap's `Suggested.lean`.

## Source issues

- **Misprint** in FintushelStern1998 at Section 1, the paragraph after the definition of `X_K` (arXiv v2, p. 4): the source says simple connectivity follows because `π₁(X ∖ F)` is trivial, with `F` not yet defined; it should be `π₁(X ∖ T)`; affects nothing.

## For the human reviewers

- Two cited texts could not be read legally: Atiyah–Singer III (JSTOR only), the sole source for §4.4's Novikov additivity, and Gompf–Stipsicz §8.3 (only the publisher's table of contents). So the wording and locators of §4.4 and §2.1 were not compared against them.

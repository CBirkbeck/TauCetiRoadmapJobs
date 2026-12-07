# Review of FourDimensionalTorusSurgery (pull request #3780 at 23bc6ca)

**Verdict:** needs changes

**Summary.** Changes are needed, both in README §4.4. The displayed formula that defines the signature of a compact manifold with boundary cups two absolute cohomology classes, so it is not the intended form (it cannot be evaluated on `[W, ∂W]`, and gives `0` on the roadmap's own disc-bundle example). The route given for Novikov additivity misstates the linear algebra: the orthogonal complement it names carries the zero form. Every finding and correction of the previous review is repaired. There is one small correction and two format notes, none blocking; two cited texts could not be read legally, which is left to the human reviewers.

## R01 (P2) — The formula defining `σ(W)` for a manifold with boundary cups two absolute classes, so it is not the intersection form

This is the definition that Novikov additivity and `σ(X_A) = σ(X)` rest on, and an implementer who follows it literally gets a type error or the zero form. README §4.4 (line 692) defines the form on `H_{2k}(W; ℚ)` as `(a, b) ↦ ⟨PD⁻¹(j a) ∪ PD⁻¹(j b), [W, ∂W]⟩` with `j : H_{2k}(W) → H_{2k}(W, ∂W)`.

Lefschetz duality pairs relative homology with absolute cohomology, so `PD⁻¹(j a)` and `PD⁻¹(j b)` lie in `H^{2k}(W; ℚ)`. Their cup product lies in `H^{4k}(W; ℚ)`, which cannot be paired with `[W, ∂W] ∈ H_{4k}(W, ∂W)`, and which is `0` whenever every component of `W` has boundary. On the Check of the same section, `W` the disc bundle of Euler number `1` over `S²` and `a = [S²]`: `H⁴(W; ℚ) = 0`, so the formula as written gives `0`, while the Check (correctly) uses `a · a = 1`.

Repair: drop `j` from the cup product, `(a, b) ↦ ⟨PD⁻¹(a) ∪ PD⁻¹(b), [W, ∂W]⟩` with `PD⁻¹ : H_{2k}(W) ≅ H^{2k}(W, ∂W)`, the cup product then lying in `H^{4k}(W, ∂W)`; or write `(a, b) ↦ ⟨PD⁻¹(a), j b⟩`. The "Equivalently" sentence that follows is correct and can stay.

## R02 (P2) — The route for Novikov additivity names an orthogonal complement on which the form is zero, and its closing linear-algebra sentence is false without nondegeneracy

A proof that follows the route stops at its first step. README §4.4 (lines 703–705) takes "the image of `H_{2k}(W₁) ⊕ H_{2k}(W₂)` in `H_{2k}(X; ℚ)` and its orthogonal complement, the latter carrying a form with a half-rank isotropic subspace", and ends "a symmetric form with a half-rank isotropic subspace has signature zero".

Write `V` for that image and `K` for the image of `H_{2k}(Y)`. By Mayer–Vietoris `V = ker(H_{2k}(X) → H_{2k−1}(Y))`, and `x · i_*(y) = ±(∂x · y)_Y`, so `V = K^⊥` and hence `V^⊥ = K`, on which the form vanishes identically. Instance: `X = T² × S² = (T² × D²) ∪ (T² × D²)` has `V = K = V^⊥ = ⟨[T²]⟩`, of rank `1` with the zero form, so there is no "half-rank isotropic subspace" to find. The closing sentence also fails as stated: `diag(1, 0)` has an isotropic line of half the rank and signature `1`.

Repair, keeping the route: "`K = im(H_{2k}(Y) → H_{2k}(X))` is isotropic and `K^⊥` is the image `V` of `H_{2k}(W₁) ⊕ H_{2k}(W₂)`; the form on `V/K` has signature `σ(W₁) + σ(W₂)`, classes from the two sides being disjoint; and for an isotropic subspace `K` of a nondegenerate symmetric form, `σ = σ(K^⊥/K)`."

## C01 — The last sentence of §3.1 does not say which map is the homotopy equivalence

README lines 484–486 read "The inclusion `X₀ → X` is a homotopy equivalence onto `puncture Φ` composed with the radial deformation retraction of `Φ(ℂˣ × T²)` onto the unit torus bundle". The inclusion `X₀ → X` is not a homotopy equivalence, and a retraction of all of `Φ(ℂˣ × T²)` onto `Φ({|z| = 1} × T²)` moves points of `X₀`.

What §§4.1 and 4.3 use is: the inclusion `X₀ → puncture Φ` is a homotopy equivalence, its inverse the radial deformation retraction of `Φ((closedBall 0 1 ∖ {0}) × T²)` onto `Φ({|z| = 1} × T²)`, extended by the identity on `X₀`. Say that.

## N01 — The module docstring of `Suggested.lean` still describes the file as non-exhaustive "suggested forms"

Lines 14–19 title the file "suggested forms" and say that discharging its statements "finishes neither a layer nor the roadmap". The house form is "<title>: target signatures", saying that the file states the roadmap's headline theorems against the pins. The paragraphs on which headlines are stated and which are not statable are already in the right form.

## N02 — One proposed name is in code font

README §1.2 (line 265) writes the proposed name `Regluing.toDehnFilling` in backticks; it is declared nowhere. Write it in prose ("a structure we call the Dehn filling of the regluing") so that a reader can tell it from the declared names.

## Questions for the author

- For "depends only on the image of the meridian" (§2.1 and the References) the locator is Gompf–Stipsicz, Section 8.3, pp. 310–311. Is that the passage meant, rather than Section 3.3 ("Logarithmic transformation")? No legal copy of the book's text could be read, so the page could not be checked.

## Verified sound

Previous review, finding by finding: R01 repaired (`Suggested.lean` line 237 now has `[CompactSpace F]`); R02 repaired (the Check now says "the regluing by the identity is not `X`"); R03 repaired (`A = 1`; rows `(1,5,0)` and `(1,0,0)` recomputed); R04 repaired ("both summands are isotropic … off-diagonal"); R05 repaired ("for oriented `Z`, `η` orientation-preserving … and `g` orientation-preserving"); C01–C07 repaired; N01 repaired (`import Mathlib`); N02 not repaired (N01 above).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.2 slope iff, Check columns/rows | `1`, `1+5E₀₁`, `1+5E₁₀` | columns `e₀`, `e₀`, `(1,5,0)`; rows `(1,0,0)`, `(1,5,0)`, `(1,0,0)` | Check now separates readings | none |
| §0.2 every slope in `SL₃(ℤ)` | `(2,3,0)`; `(2,4,0)` | `det [[2,1,0],[3,2,0],[0,0,1]] = 1`; gcd 2 | holds | none |
| §0.3 `ψ_B`, converse | shear `1+E₁₀` | meridian ↦ `μ+α ≠ 0` in `H₁(ℂ×T²) = ℤ²` | holds | none |
| §1.1 `isOpenEmbedding_inl` (continuous `g`, no compactness) | non-injective `g` | each cap point has one partner; saturation of `U` is `U ⊔ (cone g)⁻¹Φ⁻¹V`, open | holds | none |
| §1.1 `isOpenEmbedding_inr` | `g` homeomorphism | saturation of `W` is `W ⊔ Φ(cone g(W ∩ ℂˣ×F))`, open | holds | none |
| §1.1 `exists_homeomorph_of_id` | `F = ℝ`, arctan example | fails without compactness; with it `puncture` open, bijection open | holds with `[CompactSpace F]` | none |
| §1.1 Hausdorff | `x ∉ range Φ` vs core point | `Φ(closedBall(0,ε) × F)` compact, closed, misses `x` | holds | none |
| §1.2 Dehn filling Check | unknot, factor swap; identity | meridian ↦ Seifert longitude: `S¹×S²`; identity: `S³` | holds | none |
| §1.3 smooth structure | overlap | transition `Φ∘cone g∘Φ⁻¹` on `Φ(ℂˣ×F)`; second countability now conditional | holds | none |
| §1.4 cap automorphism, reframing, inverse | relations | `c ~ Φ(cone g cone h c)`; `Φψ_h cone g = Φ cone(hg)`; `Regluing inr h` has `g∘h` | holds | none |
| §1.4 products (Lean) | `P` compact `T2` | `id_P ×` quotient map is a quotient map; relations correspond | holds | none |
| §1.5 diffeotopy (Lean) | `h = g⁻¹g′` | pinned `Diffeotopy` is a level-preserving diffeomorphism of `I×M` starting at `id`; cap map `Ψ_{λ(r)}` | holds | none |
| §1.6 framings | change `(c₁,c₂)` | `ψ_B(z,y) = (z·e(c₁y₁+c₂y₂), y)`, `B = 1+c₁E₀₁+c₂E₀₂` | holds | none |
| §2.1 slope theorem, trivial slope (Lean) | `A′ = AB`; `[[−1,0,0],[0,0,1],[0,1,0]]` | `L_{A′} = L_A L_B`; `ψ = (z̄,(y₂,y₁))` | holds | none |
| §2.1 Check `S¹×S³` | `2μ+β`, `3μ+β`, `β`, `μ` | `ℤ×ℤ/2`, `ℤ×ℤ/3`, `ℤ²`, `ℤ` | holds | none |
| §2.2 orientability (Lean, all `A`) | `det A = −1` | overlap `ℂˣ×T²` connected, so the cap orientation can be flipped | holds | none |
| §2.3 reframing | shear; `1+E₀₁` | `(p,q,r) ↦ (p+c₁q+c₂r,q,r)`; `α ↦ μ+α` | holds | none |
| §2.4 Luttinger | `S_kS_l` | `Eᵢ₀Eⱼ₀ = δ₀ⱼEᵢ₀ = 0` for `j ≠ 0`; `S_kS_l = S_{k+l}` | holds | none |
| §3.1 exterior | radial retraction | `X₀ → puncture Φ` is the equivalence, not `X₀ → X` | sentence unclear | C01 |
| §3.3 caps Check | `T³×[0,1]` with `(1,1)`, `(1,swap)` | `T²×S²`, `π₁ = ℤ²`; `S¹×S³`, `π₁ = ℤ`; `χ = 0` both | holds | none |
| §3.4 corners Check | `T²×[0,1]²` | depth-two set `T²×{0,1}²`, four tori | holds | none |
| §3.5 circuit ↦ mapping torus | junctions `t = (i+1)/k`, `t = 1` | `σᵢ(B_ix,1) = σᵢ₊₁(B_{i+1}x,0)`; `f[1,x] = σ₀(L_Rx,0) = f[0,L_Rx]` | holds | none |
| §3.5 Checks | `T(1)³`, `T(0)²`; `A₁A₀`, `A₀A₁`; `σ₀∘L_P` | `−1`, `−1`; `[[1,1],[1,2]]`, `[[2,1],[1,1]]`; `R′ = P⁻¹RP` | holds | none |
| §4.1 van Kampen (Lean) | `γ(t) = Φ(cone L_A(e(t),0))` | `γ(0) = Φ(1,0)`; kernel of `ℤ³ → ℤ²` is `ℤe₀`; pushout of a surjection | holds, now via `inl` | none |
| §4.2 abelianized form (Lean), Betti | quotient by normal closure | kernel of `Ab(G) → Ab(G/N)` is `⟨[γ]⟩`; `b₁` drops iff `[γ_A] ≠ 0` | holds | none |
| §4.3 `eulerChar_eq` (Lean) | two covers | `χ(P)+χ(ℂ×T²)−χ(ℂˣ×T²) = χ(P)` for `X` and `X_A`; `D⁴` cap changes `χ` by `1` | holds | none |
| §4.4 definition of `σ(W)` | disc bundle `e = 1`, `a = [S²]` | `PD⁻¹(ja) ∈ H²(W)`, square in `H⁴(W) = 0`; intended value `1` | formula not the intended form | R01 |
| §4.4 Novikov route | `T²×S² = T²×D² ∪ T²×D²` | `V = K = V^⊥ = ⟨[T²]⟩`, zero form, rank 1; `diag(1,0)` has signature 1 | route false as written | R02 |
| §4.4 `σ(S¹×N) = 0` | `N = S¹×S²` | form `[[0,1],[1,0]]`, signature 0; cycles of dimension `2k−1` in `N^{4k−1}` disjoint | holds | none |
| §4.4 generalized surgery | `η`, `g` orientation-preserving | `∂Z → ∂X₀` reverses boundary orientations, so orientations glue; `σ = σ(X₀)+σ(Z)` | holds | none |
| §4.4 Check `ℂP²` | disc bundle ∪ ball | `1 + 0 = 1` | holds | none |
| §5.1 `S¹×K` (Lean) | `A = [[a,0,b],[0,1,0],[c,0,d]]` | `L_A(θ,y₁,y₂) = (aθ+by₂, y₁, cθ+dy₂) = g_P` | holds | none |
| §5.1 Checks | `pμ+rβ`, `β`, `μ+α`; `T⁴`, slope `α` | `ℤ×ℤ/p`, `ℤ²`, `ℤ²/⟨(1,1)⟩ = ℤ`; `ℤ×F₂`, `b₁ = 3` | holds | none |
| §5.2 knot surgery | unknot; `X = S¹×S³` | `l_U` bounds a disc, `X_U ≃ X`; refilling `E(K)` along `m` gives `S³` | holds | none |
| §5.3 product tori | `B = 1−pE₀₁` | `B(p,1,0) = (0,1,0)`; `π₁ = ℤ²/⟨α⟩ = ℤ` | holds | none |

Downstream use: slope theorem, 7 clauses: smooth `T2` `X` → Mathlib `IsManifold`, `T2Space`; framed torus → Mathlib `IsOpenEmbedding`, `IsLocalDiffeomorph`; `A`, `A′` → Mathlib `GL`; slope → §0.2 `surgerySlope` on Tau Ceti `Slope`; `X_A` → §1.1 `Regluing`, §2.1 `TorusSurgery`; atlas → §1.3 `Regluing.chartedSpace` on Tau Ceti `chartedSpaceOfIsOpenEmbedding`; diffeomorphism → Mathlib `Diffeomorph` via §§0.3, 1.4.

Downstream use: van Kampen, 6 clauses: `T2` `X` with open embedding → Mathlib; base point and `γ_A` → §4.1 (hypotheses `hx₀`, `hγ`); `π₁` and induced map → Mathlib `FundamentalGroup.map` on `Regluing.inlCM`; normal closure → Mathlib `Subgroup.normalClosure`; pushout → Tau Ceti `isPushout_fundamentalGroup`; surjectivity and kernel → the two Lean targets.

Downstream use: `σ(X_A) = σ(X)`, 6 clauses: closed signature → FourManifolds *Conventions*; signature with boundary → §4.4 (R01); additivity → §4.4 (R02); boundary gluing → GeometricTopology 1.3 with §3.2; compatible orientation → §2.2; duality → AlgebraicTopology 6.4. Not statable in Lean: no manifold signature at the pins, as the module docstring says.

- Source locators checked against the text: 3 (AurouxDonaldsonKatzarkov §2.1, Definition 2.1, the second paragraph after it and Proposition 2.2, ADK lines 93–117; BaldridgeKirk Section 2, Lemma 4, BK line 390; FintushelStern Section 1, FS lines 111–127). Not readable: 2.
- Library declarations opened at the pin: Tau Ceti `Diffeotopy` (Geometry/Diffeomorphism/Diffeotopy/Basic.lean), `FiniteCWType`, `eulerChar`, `eulerChar_union_add_eulerChar_inter`, `Orientable`, `SmoothMappingTorus` (convention `[t+1, x] = [t, φ x]`); 22 further cited names located by file.
- Cross-roadmap citations resolved: GeometricTopology 1.1–1.3, 1.5, 1.7.2, 3.3, 4.4, 5.1; AlgebraicTopology 3.4, 6.3, 6.4, 7.2, 7.3, 8.7, 8.8; FourManifolds *Conventions*, 1.4; DifferentialGeometry 5.1, 5.5b; TangentialBordism 2.1, 6.5; IntegralLattices; ComplexTori Milestones 5–6; and at their open heads GeometricTopologyPartII 8.3, GraphsOfSpaces 6.1–6.2, SurfaceBundlesAndMappingClassGroupsOfSpheres 4.1–4.4, 5.3, 6.2, SurfacesInFourManifolds 2.4, 3.1, 3.3, 4.3.
- Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` gives 21 `sorry` warnings and nothing else. Elaborated types compared with the README statements; the six declarations that lose a section binder lose only unused topologies on `X` and `F`. Nothing changed.
- One-tactic probe on a scratch copy (`simp`, `rfl`, `infer_instance`, `fun_prop`): all 21 sorried theorems stay open; none is padding.
- No change outside the roadmap folder. The description names all four open suppliers and matches the head.
- Overlap check: read SurfacesInFourManifolds, GraphManifolds, TanglesLongKnotsAndSatellites, SurfaceBundlesAndMappingClassGroupsOfSpheres, GeometricTopologyPartII, GeometricTopology, FourManifolds, TangentialBordism; framings and normal Euler numbers: SurfacesInFourManifolds; linear torus maps and torus bundles: SurfaceBundlesAndMappingClassGroupsOfSpheres; mapping classes of `T³`: GeometricTopologyPartII; boundary gluing and knot exteriors: GeometricTopology; closed signature: FourManifolds; corner rounding of products: TangentialBordism; each cited here, nothing owned twice. No other roadmap, open or on main, plans torus surgery, knot surgery or Novikov additivity.

Source independence: 6 passages compared with 3 sources (§2.4 and its References entry with ADK lines 93–117; §4.1 with BK lines 390–393; §5.2's definition, homology item and `π₁` item with FS lines 111–127), none shared beyond formulas and three- or four-word standard phrases; largest share AurouxDonaldsonKatzarkov, 2 of 6 locators; contents compared with that article's sections: independent. The texts of Atiyah–Singer III and Gompf–Stipsicz could not be read.

Research link: the slope theorem, van Kampen formula and invariance of `χ` and `σ` are the inputs of Fintushel–Stern knot surgery (1998) and of Luttinger surgery as used by Auroux–Donaldson–Katzarkov (2003) and Baldridge–Kirk (2008, an exotic `CP² # 3(−CP²)`); rests on README §§2.4, 4.1, 5.2 and on those three texts as read.

## Not verifiable

- Atiyah–Singer III, §7, Proposition (7.1), p. 588 (cited in §4.4): only the JSTOR page (DOI 10.2307/1970717) was found; no legal open copy.
- Gompf–Stipsicz, Section 8.3, pp. 310–311 (cited in §2.1): no legal copy of the text.
- The published numbering of Baldridge–Kirk (Geom. Topol. 12) and Fintushel–Stern (Invent. Math. 134) was checked only against the arXiv versions (math/0702211v1, dg-ga/9612014v2).

Automatic checks set aside as false positives: the flag on `letI` in the signatures of `Regluing.isManifold`, `Regluing.nonempty_diffeomorph_of_diffeotopy` and the three Layer 2 theorems (the glued atlas depends on the open-embedding hypothesis, so it cannot be an instance binder); the eleven README Lean names reported as found nowhere (all eleven are declared in this roadmap's `Suggested.lean`).

## Source issues

- **Misprint** in FintushelStern1998 at Section 1, the paragraph after the definition of `X_K` (arXiv v2, p. 4): the source says simple connectivity follows because `π₁(X ∖ F)` is trivial, with `F` undefined; it should be `π₁(X ∖ T)`; affects nothing.

## For the human reviewers

- Two cited texts could not be read legally: Atiyah–Singer III (JSTOR only), the sole source for §4.4's Novikov additivity, and Gompf–Stipsicz §8.3. The wording and locators of §4.4 and §2.1 were not compared against them.

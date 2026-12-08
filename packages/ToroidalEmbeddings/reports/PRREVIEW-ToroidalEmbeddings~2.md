# Review of ToroidalEmbeddings (pull request #4801 at 1bc3ad5)

**Verdict:** accepted

**Summary.** Accepted: no finding. The head is the one the previous review read, so its one small correction (the attribution in 9.2) is not repaired and is repeated here as C01. Every theorem, Check and worked example recomputed in this round holds, the two `Suggested.lean` theorems are true at `G = ∅`, `n = 0` and `k = 0` and are not closed by one tactic, and the 15 sampled targets agree with their sources. There is one small correction and no format note; nothing is left for a human to decide beyond final approval.

## C01 — In 9.2 the parenthetical presents the definitions of Abramovich–Karu–Matsuki–Włodarczyk and of Włodarczyk 2003 as the characteristic-0 case of Thuillier's étale-cover notion, but both define the simple (Zariski-chart) notion over an algebraically closed field

A reader comparing definitions concludes that those two papers allow étale covers, hence self-intersection, which is the distinction 9.2 itself draws; and that Włodarczyk 2003 works in characteristic 0 only. The sentence is in the definition paragraph of 9.2 (README lines 1372–1373): "the definitions of … Definition 1.5.1, and Włodarczyk 2003, §1.1, are the case of characteristic 0". Abramovich–Karu–Matsuki–Włodarczyk, Definition 1.5.1 (1)–(2), asks for an open neighbourhood `V_p ⊂ W` with an étale map to a toric variety, and Remark (1) after Definition 1.5.2 says the result is a toroidal embedding without self-intersection (akmw2002 lines 531–563). Włodarczyk 2003, §1.1, asks for an open neighbourhood `U_x`, calls the notion "originally a toroidal embedding without self-intersections", and works over an algebraically closed field of any characteristic, characteristic 0 being needed only in its §§11.4 and 12.4 (wlodarczyk2003 lines 80–95).

The smallest repair: "(Thuillier §3; Abramovich–Karu–Matsuki–Włodarczyk, Definition 1.5.1, and Włodarczyk 2003, §1.1, define the simple ones over an algebraically closed field, of characteristic 0 in the former)".

## Verified sound

Previous review (same head): no findings; its small correction C01 on the parenthetical of 9.2 is **not repaired** (the passage "are the case of characteristic 0" is unchanged at lines 1372–1373) and is carried above.

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Conventions, A₁ witness (0.1, 5.1 Check) | `P = ⟨(2,0),(1,1),(0,2)⟩`, `u = (2,0)` | irreducibles `f₁±f₂, f₁`; `ord(p,q) = p − |q|`; at `(2,0)`: 2; ray-coordinate minimum: 1 | holds |
| 0.1 sharp ⇔ interior to interior; lattice injectivity | sharp h; `⟨2,3⟩`; `P = ℤ` | `u(h(p)) > 0` for all `p ≠ 0` iff `h⁻¹(0) = 0`; `1 ∉ ⟨2,3⟩`; `σ_ℤ = {0}` | holds |
| 0.2 order functions, `J_ψ` | `⟨(2,0),(0,2)⟩`; `(−1,0)+ℕ²`; `min(a,√2b)` | `J^sat = {a+b ≥ 2}`, ord `2min(a,b)`; ord `−a`; slopes not integral | holds |
| 1.2 (sample) toric lifting criterion | log point `(a,b) ↦ a+2b`; `(a,b) ↦ a+b` | ray `(1,2) ∈ ⟨(1,1),(0,1)⟩`, dual `⟨(1,0),(−1,1)⟩` = `ℤ[x,y/x]`, `y/x ↦ 1`; ray `(1,1)` common face | holds; Nizioł 4.2 read |
| 1.3 (sample) integral closure, Lean theorem 1 | `G = ∅`; `n = 0`; `(x²,y²)` | ∅: both sides "f constant"; `n = 0`: set is univ (proved in Lean); `(xy·t)² = x²y²t²` | true; `simp`, `rfl` fail |
| 1.3 (sample) saturation threshold, Lean theorem 2 | `k = 0`; `G = ∅`; weights 21, 14, 6 on ℕ³ | `⊤ = ⊤`; `⊥ = ⊥`; `7·(1,2,6) = (7,14,42)` = 4+3+5+1+1 = 14 points; no weight 42 or 43 below `(1,2,6)` | true; `n₀ ≥ 2` there |
| 1.3 threshold route | generators of `P′^sat` in degree ≤ d, `n ≥ d` | `(knJ)^sat = (k−1)nJ + (nJ)^sat ⊆ k(nJ)^sat ⊆ (knJ)^sat` | holds |
| 2.3 (sample) charts and examples | `xy = p`, `xy = p²` over `ℤ_p`; `R = k[ε]/(ε²)` | `div p = D₁+D₂`, `div x = 2D₁`, `div y = 2D₂`: A₁ monoid; `R[t]` not reduced; BPS chart cokernel M free | holds |
| 3.1 (sample) strata | P² with line and conic over ℝ; nodal cubic | `x²+y² = 0, z = 0`: one point, residue field ℂ, 4 strata; AT2017 2.3.13, 2.3.14 local as cited | holds |
| 3.3 (sample) cone of a point | A₁ vertex; `xy = p` | rank 2 = dim; rays = valuations of the two lines; Nizioł 2.10 (1)–(5), 2.12, 2.14 as cited | holds |
| 3.4 (sample) cone complex | line and conic over k̄ and over ℝ | two quadrants sharing both rays (each ray one arrow per quadrant); over ℝ one quadrant | holds; Ulirsch 3.6, 3.7 |
| 3.5 (sample) functoriality | `s ↦ sⁿ`; `xy` | `1 ↦ n`, cokernel ℤ/n; `(a,b) ↦ a+b`; AK Lemma 1.3, Remark 1.4 | holds |
| 4.3 (sample) toroidal modifications | blow-up of `(0,1)`: `x = x₁t` | `M̄ = ℕ²`, `x ↦ (1,1)`, cone map `(a,b) ↦ a+b` not injective, so not log étale | negative control valid |
| 4.4 (sample, headline) dictionary | Kummer `A² → A²/μ₂`; stars at `(1,1)`, `(1,2)` | degree 2, lattice index 2, cones bijective; refinement rays `e₁,(1,1),(1,2),e₂` | holds; KKMS via ACMUW 2.2, AMR 8.4 |
| 5.2–5.4 (headline) toroidal blow-ups | `(x²,y)`; `(x²,y²)` | rays `(1,0),(1,2),(0,1)`, det 2; chart `y² = sx²` not normal, `y/x` integral | holds |
| 6.1, 6.4 (headline) regularity, resolution | `⟨(1,0),(1,2)⟩`, `⟨(1,0),(1,3)⟩` | dets 1, 1 after `(1,1)`; two steps `(1,1)`, `(1,2)`; Nizioł 5.2, 5.8 | holds |
| 6.2 disjointness Check | stars at `e₁+e₂`, `e₂+e₃` in both orders | `(0,1,1) ∉ ⟨e₁,e₁+e₂,e₃⟩`; the two triples of maximal cones differ as listed | holds |
| 6.3 (sample) barycentric modification | A², A³ | adds `(1,1)`; six cones through `(1,1,1)`; AT2017 4.1.2, Remark 4.1.3 (i) | holds |
| 6.5 principalization Check | `(x²,y)` | `min(2a,b)` at `(1,1)`, `(1,2)`, axes: 1, 2, 0, 0 | holds |
| 7.2 (sample, headline) equidimensionality | `xy`; `Bl₀A²`; Kummer; minimal face with kernel | `⟨e₁,(1,1)⟩` no cell, fibre P¹; length 3 vs degree 2; `c′ ≥ c` forces image = cell | holds; AK 4.1 |
| 7.3 (headline) reduced fibres | `x²y` | `ℕ² → ℕ` onto, ray `e₁`: `ℤ → 2ℤ`, fibre non-reduced; AK 5.2 quantifies over all cones | holds |
| 8.1 (sample) generalized cone complex | nodal cubic | quadrant with both rays glued to one ray; Ulirsch 6.3, 6.4, ACP 6.2.2–6.2.6 as scoped | holds |
| 8.2 (sample) passage to Zariski | nodal cubic, J maximal at node | `C̃ ∩ E` two points, both smooth: two quadrants glued along both rays; Nizioł 5.4, 5.6 | holds |
| 9.1 (sample) formal toroidal embeddings | AK §1.2; AT2017 Remark 2.3.5 (ii), 2.3.10–2.3.11 | definitions agree; equivalence asserted without proof there, as the README says | holds |
| 9.2 (C01) definitions and imperfect fields | `D = V(t^p − a)`, `a ∉ k^p` | `d(t^p − a) = 0`; étale chart would send D to a rational point, L/k inseparable | README right; parenthetical wrong |
| 9.3 (sample) log Jacobian | `A¹ → A²`, `x ↦ (x,0)`; `Bl₀A²` at `x = u, y = uv` | cokernel rank 0 ≠ 1 − 2; chart `(a,b) ↦ (a+b,b)`, det 1; Denef 3.1, 3.3 | holds |
| Lean signatures | `#check @` on the four declarations | `hi`, `hσ`, `G`, `f` all present; salient rational σ and every finite G, as in 1.3 | agree with README |

- Source locators checked against the text: about 100, in 19 sources (Nizioł 25, Abramovich–Temkin 2017 20, Abramovich–Chen–Marcus–Ulirsch–Wise 14, Abramovich–Karu 10, Denef 8, and 14 others); Kato and Kempf–Knudsen–Mumford–Saint-Donat are uncertified.
- Library declarations opened at the pins: `TauCeti.Toric.dualSemigroup` (Geometry/Toric/Algebraic/DualSemigroup/Basic.lean), `IsToricCone` (Cone/Basic.lean), `dualSemigroup_inf_ker_eq_sup` (DualSemigroup/Face.lean), `affineToricScheme` (complex coefficients, AffineScheme.lean), `Fan.ofCone`, `Fan.IsSubdivision`, `AddMonoidAlgebra.isIntegralElem_single_one_iff` and `isIntegral_mapDomainRingHom_inclusion_nsmulSaturation` (Algebra/MonoidAlgebra/Saturation.lean), `IsModification.isIso_of_isFinite`, `IsNormalScheme`, `IsRegular`, the blow-up of an ideal sheaf (AlgebraicGeometry/Blowup/IdealSheaf.lean); Mathlib `exists_isIso_morphismRestrict_toNormalization`, `IsFinite.of_isProper_of_locallyQuasiFinite`, `IsProper.eq_valuativeCriterion`, `IsSeparated.valuativeCriterion`, `AddMonoidAlgebra.mem_ideal_span_of'_image`, `Scheme.Hom.normalization`. Neither library has log structures or cone complexes.
- Cross-roadmap citations resolved: on main CrystallineCohomology CR.5:log-algebra.1–4 (each named item) and CR.5.1, AdicCoefficientsAndComparisonsPartII §§0.8, 4.1–4.3, 4.7, LefschetzPencilsAndVanishingCycles §0.10, SchemeAndStackFoundations §§0.30, 4.11, 4.13, 4.17, PurityForFlatCohomology §7.4, AlgebraicModuliForArithmeticGeometry §6.1, StableReduction §2.5, WeilConjectures §6.2, GroebnerGeometry §§2.3–2.5; at their open heads ConeComplexesAndSubdivisions §§0.1–8.2 as cited and IntegralClosureOfIdealsAndReductionsPartII Conventions, §§5.1, 6.4, 6.5. All exist and say what is cited.
- Declared gaps: the four slugs agree between the plan and the README contracts; each is one precise statement, and CR.5:log-algebra.3–4 on main states none of them.
- Automatic checks: all passed on this head. Dependency check output: `depcheck: 48 roadmaps, 186 edges, 0 problem(s)`. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with the two `sorry` warnings only. On a copy of the file, `saturatedMultiple … G 0 = univ` and `saturatedMultiple … ∅ n = ∅` for `n > 0` were proved, and `simp` with the definitions unfolded, `rfl` and `exact ⟨0, fun _ _ _ => rfl⟩` fail on the theorems.

Downstream use: the dictionary (4.4; consumers WeakFactorizationOfBirationalMaps, ToroidalSemistableReduction), 7 clauses: toroidal scheme → 2.2 (AdicCoefficientsAndComparisonsPartII §4.1, 2.1); Σ_X → 3.4 (ConeComplexesAndSubdivisions §1.1); subdivisions and refinement → ConeComplexesAndSubdivisions §§2.1–2.2; X_Σ′ → 4.1 (1.2, 2.3, WeilConjectures §6.2); toroidal modification → 4.3 (CR.5:log-algebra.3); inverse `f ↦ Σ_f` → 3.5; proof inputs → gap log-etale-cancellation, Mathlib Zariski main theorem and valuative criteria, Tau Ceti `IsModification.isIso_of_isFinite`. Not statable at the pins (no log structures); the docstring says so.

Downstream use: toroidal blow-ups are projective (5.2–5.4; WeakFactorizationOfBirationalMaps), 6 clauses: coherent fractional ideal → 5.1; normalized blow-up → Tau Ceti blow-up, Mathlib `Scheme.Hom.normalization`, AdicCoefficientsAndComparisonsPartII §4.2; subdivision of −ord_J → 5.1, ConeComplexesAndSubdivisions §4.2; threshold n₀ → 1.3, 5.3; relative Proj and Veronese invariance → StableReduction §2.5; projectivity → 5.4. The affine model is the pair of theorems in `Suggested.lean`.

Downstream use: blow-ups of strata on a regular toroidal scheme as star subdivisions (6.2–6.3; NormalizedLinksAndModelFunctions cites §§2.3, 3.4, 6.1–6.3), 5 clauses: regular X with snc D → 2.3 (a), SchemeAndStackFoundations §4.17; Σ_X → 3.4; `Bl_Z X` → Tau Ceti blow-up; star subdivision at a barycentre → ConeComplexesAndSubdivisions §§0.2, 3.3; X_Σ′ → 4.1.

Overlap check: read ConeComplexesAndSubdivisions, ToricWeakFactorization, NormalizedLinksAndModelFunctions, WeightedBlowUps, WeightedResolutionCharacteristicZero (open), AdicCoefficientsAndComparisonsPartII, AnalyticToricGeometry, GroebnerGeometry (main), and by object LefschetzPencilsAndVanishingCycles §0.10 and LogCalabiYauPairs §§3.1, 3.3. Shared objects and owners: order functions of monoid ideals as convex functions, ConeComplexesAndSubdivisions §§4.2, 7.2 (cited); log regular pairs, rank strata, saturated log blow-ups, AdicCoefficientsAndComparisonsPartII §§4.1–4.2 (cited); normality of monoid algebras and faces of dual semigroups, GroebnerGeometry §§2.3, 2.5 (cited); regular log blow-up resolution in the quasi-excellent case, LefschetzPencilsAndVanishingCycles §0.10 (cited, 6.4 and 8.3 being the form without excellence); the cone complex of a normal crossing pair over a field, owned by LogCalabiYauPairs on its coend carrier and here on the complexes of ConeComplexesAndSubdivisions for toroidal schemes, the comparison declared outside both. Ownership was checked against the 41 open pull requests with files and against LogCalabiYauPairs; no `Suggested.lean` name of this roadmap is declared elsewhere.

Source independence: about 100 passages compared with 19 sources, none shared beyond forced definitions (longest common run 5 words, the definition of 9.1 against abramovich-karu2000 §1.2); largest share niziol2006, 36 of about 180 locators; contents compared with niziol2006 §§2–5: independent (Layers 0, 1, 4, 7, 9 have no counterpart there, 8.2 follows Layer 6 while Nizioł §5.2 precedes §5.3, and 5.1 → 5.2 → 6 is forced by the Needs lines).

Research link: Layers 4–6 are the toroidal dictionary, blow-ups and resolution used by Abramovich–Karu–Matsuki–Włodarczyk (2002) and Abramovich–Temkin (2019) for weak factorization; Layer 7 states the cone criteria of Abramovich–Karu (2000) for weak semistable reduction; 1.3 and 5.3 are the saturation thresholds of Abramovich–Temkin (2017). Rests on those sources, read, and the README's consumers.

## Not verifiable

- kato1994 (Kato (2.1), (2.2), (3.2), (5.1), (6.1), (7.1), (7.3), (9.1), (9.6), (9.9), (10.1)–(10.3), (11.6)): uncertified in the manifest, no legal copy; the numbers agree with the citations of the same results in Nizioł, Abramovich–Temkin 2017 and Abramovich–Chen–Marcus–Ulirsch–Wise, which is all that was checked.
- kkms1973 (Ch. I §2 Theorem 9 and Lemma 1; Ch. II Theorem 6 p. 90, p. 74, Theorem 10* p. 93, Theorem 11*): uncertified. Ch. II §1 Corollary 1 p. 61 and Theorem 6 p. 90 were checked only as Abramovich–Karu §1.3 and Włodarczyk 2022, Theorem 3.11.2, print them.

## Source issues

- **Error** in abramovich-temkin2017 at the proof of Lemma 5.3.5, pp. 43–44: the source says the Rees monoid of an ideal I of a toric monoid P is saturated when P and I are; it should be when every multiple nI is saturated, failing for the lattice points of ℕ³ with 21a + 14b + 6c ≥ 42; affects the proof.
- **Error** in abramovich-temkin2017 at the proof of Corollary 5.3.6, p. 44: the source says the monoid ⊕ nJ is saturated because J is; it should pass to its saturation, as the corrected argument for Lemma 5.3.5 does; affects the proof.
- **Error** in abramovich-karu2000 at the proof of Lemma 5.2, p. 12: the source says the fibre ideal of the local model is saturated exactly when lattice points of σ map onto those of τ; it should ask this of σ and each face, since t = x²y fails; affects the proof.
- **Error** in denef2013 at §1 (last paragraph), with Proposition 2.1, pp. 1–2: the source says its material up to 2.5 holds over any field; it should be over perfect fields, since A¹ with D = V(t^p − a), a ∉ k^p, has no étale chart at D; affects a stated result.

## For the human reviewers

- none

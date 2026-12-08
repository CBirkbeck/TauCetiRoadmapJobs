# Review of ToroidalEmbeddings (pull request #4801 at 1bc3ad5)

**Verdict:** accepted

**Summary.** Accepted. Nothing blocks: the theorems, Checks and worked examples hold on every instance I computed. The two `Suggested.lean` theorems (integral closure of monomial ideals of `ℤ[P]`, and the saturation threshold) are true as stated, behave correctly at `G = ∅`, `n = 0` and `k = 0`, and are not one-tactic padding. The 15 sampled targets match their sources, and the README is right where it corrects Abramovich–Temkin 2017 (Lemma 5.3.5), Abramovich–Karu (Lemma 5.2) and Denef (§1). There is one small correction (an attribution in 9.2) and no format notes. Nothing is left for a human to decide beyond final approval.

## C01 — In 9.2, the parenthetical makes the definitions of Abramovich–Karu–Matsuki–Włodarczyk and Włodarczyk 2003 read as the characteristic-0 case of Thuillier's general notion, but both define the simple (Zariski-chart) notion over an algebraically closed field

A reader comparing definitions would conclude that those papers allow étale covers, and so self-intersection. They do not, and this is exactly the distinction 9.2 draws. The sentence is in the definition paragraph of 9.2 (README lines 1372–1373). Abramovich–Karu–Matsuki–Włodarczyk, Definition 1.5.1 (2), asks for a Zariski open neighbourhood `V_p` with an étale map to a toric variety. Their Remark (1) after Definition 1.5.2 says this is a toroidal embedding without self-intersection, and the paper works over an algebraically closed field of characteristic 0. Włodarczyk 2003, §1.1, likewise asks for an open neighbourhood `U_x`, calls the notion "originally a toroidal embedding without self-intersections", and works over an algebraically closed field.

The smallest repair: "(Thuillier §3; Abramovich–Karu–Matsuki–Włodarczyk, Definition 1.5.1, and Włodarczyk 2003, §1.1, define the simple ones over an algebraically closed field, of characteristic 0 in the former)".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Conventions A₁ witness (0.1, 5.1 Check) | `P = ⟨(2,0),(1,1),(0,2)⟩`, `f₁ = (1,1)`, `f₂ = (1,−1)` | `(2,0) = f₁+f₂`, `(0,2) = f₁−f₂`; σ_P = ⟨(1,1),(1,−1)⟩, det 2; ord at u = (2,0) is 2, ray-minimum 1 | holds |
| 0.1 sharp ⇔ interior to interior; saturation and sharpness needed | h sharp; `⟨2,3⟩`; `P = ℤ` | `h*(u)(p) = u(h(p)) > 0` iff `h(p) ≠ 0`; 1 ∈ ℤ is nonnegative on ℝ≥0 but not in ⟨2,3⟩; σ_ℤ = {0} | holds |
| 0.2 saturation and order function | `J = ⟨(2,0),(0,2)⟩ ⊆ ℕ²` | 2·(1,1) ∈ 2J, (1,1) ∉ J; J^sat = {a+b ≥ 2}; ord = 2·min(a,b) | holds |
| 1.1 (sample) toric log scheme | ℕ² over a field; `R = k[ε]/(ε²)`, `P = ℕ` | M̄ is ℕ², ℕ, 0 on the strata; O_x/I_x = k[ε]/(ε²) not regular; Illusie VI 1.5(ii) and ACMUW Ex. 4.14 (field case) | holds |
| 1.2 lifting Check | log point, `(a,b) ↦ a+2b` | image ray (1,2) in the interior of ⟨(1,1),(0,1)⟩; y/x ↦ −1+2 = 1 | holds |
| 1.3 integral closure (Lean theorem 1) | `G = ∅`; `n = 0`; `J = (x²,y²)` | ∅: both sides say f is constant; n = 0: saturatedMultiple = univ (proved in Lean); (xy·t)² = x²y²t², xy ∉ J | true; probes fail |
| 1.3 saturation threshold (Lean theorem 2) | `k = 0`; `G = ∅`; `(x²,y²)`; ℕ³ with weights 21, 14, 6 | k = 0: ⊤ = ⊤; n₀ = 1 for (x²,y²); 7·(1,2,6) = sum of 14 points with weights 42,42,42,45,46; (1,2,6) ∉ 2J | true; that threshold ≥ 2 |
| 1.3 threshold route | generators of P′^sat in degree ≤ d | ((k+1)J)^sat = J + (kJ)^sat for k ≥ d, so (knJ)^sat ⊆ k·(nJ)^sat for n ≥ d | holds |
| 2.2 Checks | `xy(x−y)`; A₁ pair | ℕ³ with dim 2 ≠ 0 + 3; V(v) is two normal lines | holds |
| 3.1 (sample) strata | P² with a line and a conic, over ℂ and over ℝ | 5 strata; over ℝ L∩C is one point with residue field ℂ, so 4 strata; matches AT2017 2.2.13, 2.3.13, 2.3.14, Thuillier 3.4, 3.16 | holds |
| 3.3 (sample) cone of a point | A₁ vertex; Nizioł 2.10, 2.12, 2.14 | dim σ = rank = 2 = dim O; rays are valuations of the two lines; faces ↔ generizations | holds |
| 3.5 (sample) functoriality | `s ↦ sⁿ`; `xy` | 1 ↦ n, lattice cokernel ℤ/n; (a,b) ↦ a+b; AK Lemma 1.3, Remark 1.4; Ulirsch Prop. 3.10 | holds |
| 4.1 (sample) modification of a subdivision | star subdivision at (1,1); `xy − p` | charts ℤ[y, x/y], ℤ[x, y/x]; exceptional P¹ over 𝔽_p; IT VIII 3.3.14(ii) notation caveat confirmed | holds |
| 4.2 (sample) lifting criterion | id of A² vs Bl₀; `xy` with identity on the base | quadrant lies in no cone of the star subdivision; every subdivision qualifies; AK Lemma 1.7 | holds |
| 4.3/4.4 dictionary (headline) | blow-up at (0,1); Kummer A² → A²/μ₂ | cone map (a,b) ↦ a+b not injective, so not log étale; Kummer: degree 2, lattice index 2 | negative controls valid |
| 4.5 (sample) toroidal birational maps | Cremona | stars add e₁+e₂, −e₁, −e₂: six rays; AKMW Def. 1.5.3, 1.5.4, Remark (1) | holds |
| 5.2 (sample) toroidal blow-ups | `(x², y)`; universal property | rays (1,0),(1,2),(0,1), det 2; ord∘Σ_g linear on σ_y ⇔ g*J principal (computed) | holds |
| 5.3 (sample) saturation and integral closure | ℕ³ ideal above; AT2017 proof of 5.3.5 | ((1,2,6),2) ∉ P′ but 7·((1,2,6),2) ∈ P′: P′ not saturated although J is | README right, source wrong |
| 6.1 (sample) regularity criterion | `xy − p`, `xy − p²`, A₁ | ℕ² regular; A₁ monoid not free, so singular (embedding dimension 3 > 2) | holds |
| 6.2 disjointness Check | two axes of A³ | the two orders give different triples of maximal cones (listed in the README, recomputed) | holds |
| 6.3 (sample) barycentric modification | A², A³ | adds (1,1) only; six cones, each containing (1,1,1); AT2017 4.1.2, Remark 4.1.3; connected X gives one zero cell | holds |
| 6.4 (sample) toroidal resolution (headline) | ⟨(1,0),(1,2)⟩, ⟨(1,0),(1,3)⟩ | dets 1, 1 after (1,1); two steps (1,1), (1,2); Nizioł Thm. 5.8, ACMUW Thm. 4.12 | holds |
| 7.2 (sample) equidimensionality (headline) | `xy`; Bl₀A² → A²; Kummer | ℝ≥0 is a cell; ⟨e₁,(1,1)⟩ is no cell, fibre P¹; Kummer fibre length 3, degree 2; AK Lemma 4.1 | holds |
| 7.3 reduced fibres | `x²y` | ℕ² → ℕ onto, ray e₁ → 2ℕ; fibre non-reduced; AK Lemma 5.2 quantifies over all cones | holds |
| 8.2 (sample) passage to Zariski | nodal cubic | B(Σ) is two quadrants glued along both rays; C̃∩E is two points; Nizioł Thms. 5.4, 5.6 | holds |
| 9.1 (sample) formal toroidal embeddings | AK §1.2, AT2017 Remark 2.3.5(ii), Thm. 2.3.11 | definitions agree; asserted without proof, as said; generization gap matches 2.3.10–2.3.11 | holds |
| 9.2 imperfect fields | `D = V(t^p − a)`, a ∉ k^p | d(t^p−a) = 0; an étale chart would make L/k separable; Denef §1 claims any field | README right, source wrong |
| 9.3 log Jacobian Check | Bl₀A² at x = u, y = uv | M̄ map kernel ℤ(1,−1); chart (a,b) ↦ (a+b, b), det 1, so log étale | holds |
| Lean signatures | `#check @` of the four declarations | hi, hσ, G, f all present; generality (salient rational σ, every finite G) equals the README | holds |

- Locators: about 80 checked against the cached texts of 15 sources (Abramovich–Temkin 2017 and 2019, Nizioł, Abramovich–Karu, ACMUW, Thuillier, AMR, AKMW, Illusie VI, Illusie–Temkin VIII, Ulirsch, Denef, ADK, Brown–Mazzon, Włodarczyk 2003); Kato and KKMS are uncertified.
- Library declarations opened at the pins: `TauCeti.Toric.IsIntegralLattice` (TauCeti/Geometry/Toric/Algebraic/Lattice.lean:92), `IsToricCone` (Cone/Basic.lean:147), `dualSemigroup` (DualSemigroup/Basic.lean:53), `affineToricScheme` over ℂ (AffineScheme.lean:60, 128), `dualSemigroup_inf_ker_eq_sup` (DualSemigroup/Face.lean:68), `isIntegralElem_single_one_iff` and `isIntegral_mapDomainRingHom_inclusion_nsmulSaturation` (TauCeti/Algebra/MonoidAlgebra/Saturation.lean:66, 89), `IsModification.isIso_of_isFinite` (AlgebraicGeometry/Morphisms/Modification/Finite.lean:53), `IsNormalScheme` (Scheme/Normal.lean:84), `IsRegular` (Scheme/Regular/Scheme.lean:68); Mathlib `Scheme.Hom.exists_isIso_morphismRestrict_toNormalization` (Mathlib/AlgebraicGeometry/ZariskisMainTheorem.lean:206). Neither library has log structures or cone complexes.
- Cross-roadmap citations resolved: ConeComplexesAndSubdivisions §§0.1–8.2 as cited and IntegralClosureOfIdealsAndReductionsPartII Conventions, §§5.1, 6.4, 6.5 at their open heads; on main CrystallineCohomology CR.5:log-algebra.1–4 and CR.5.1, AdicCoefficientsAndComparisonsPartII §§0.8, 4.1–4.3, 4.7, WeilConjectures §6.2, GroebnerGeometry §§2.3–2.5, StableReduction §2.5, SchemeAndStackFoundations §§0.30, 4.11, 4.13, 4.17, PurityForFlatCohomology §7.4, AlgebraicModuliForArithmeticGeometry §6.1, LefschetzPencilsAndVanishingCycles §0.10; LogCalabiYauPairs §§3.1, 3.3 at its head. All exist and say what is cited.
- Declared gaps: the four slugs agree between plan.json and the README contracts; each is precise, and none is provided by CR.5:log-algebra.3–4.
- Automatic checks: the full gate reran clean (every counter 0). Dependency check output: `depcheck: 48 roadmaps, 186 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with the two `sorry` warnings only; `#check @` of all four declarations matches the README; the `n = 0` and `G = ∅` values of `saturatedMultiple` were proved in Lean on a copy of the file; `simp`, `rfl` and `aesop` fail on both theorems.

Downstream use: the dictionary (4.4; consumers WeakFactorizationOfBirationalMaps, ToroidalSemistableReduction), 7 clauses: toroidal scheme → 2.2 (AdicCoefficientsAndComparisonsPartII §4.1, 2.1, CR.5:log-algebra.1, .4); Σ_X → 3.4 (ConeComplexesAndSubdivisions §1.1); subdivisions ordered by refinement → ConeComplexesAndSubdivisions §§2.1–2.2; X_Σ′ → 4.1 (2.3, 1.2, WeilConjectures §6.2); toroidal modification → 4.3 (CR.5:log-algebra.3, Mathlib properness); inverse f ↦ Σ_f → 3.5; proof inputs → gap log-etale-cancellation, Mathlib Zariski main theorem and valuative criteria, Tau Ceti `IsModification.isIso_of_isFinite`. Not statable at the pins (no log structures); the docstring says so.

Downstream use: toroidal blow-ups are projective (5.2–5.4; WeakFactorizationOfBirationalMaps), 6 clauses: coherent fractional ideal → 5.1; normalized blow-up → Tau Ceti `IdealSheafData.blowup`, Mathlib `Scheme.Hom.normalization`, AdicCoefficientsAndComparisonsPartII §4.2; subdivision of −ord_J → 5.1, ConeComplexesAndSubdivisions §4.2; threshold n₀ → 1.3, 5.3; relative Proj and Veronese invariance → StableReduction §2.5; projectivity → 5.4. The affine model is stated in Lean.

Downstream use: blow-ups of strata as star subdivisions on a regular scheme with snc divisor (6.2–6.3; NormalizedLinksAndModelFunctions §§2.3, 3.4, 6.1–6.3 cited there), 5 clauses: regular X with snc D → SchemeAndStackFoundations §4.17 and 2.3(a); Σ_X → 3.4; Bl_Z X → Tau Ceti `IdealSheafData.blowup`; star subdivision at a barycentre → ConeComplexesAndSubdivisions §§0.2, 3.3; X_Σ′ → 4.1.

Overlap check: read ConeComplexesAndSubdivisions, ToricWeakFactorization, NormalizedLinksAndModelFunctions, WeightedBlowUps, WeightedResolutionCharacteristicZero (open), AdicCoefficientsAndComparisonsPartII, AnalyticToricGeometry, GroebnerGeometry (main), and by object LefschetzPencilsAndVanishingCycles §0.10 and LogCalabiYauPairs §§3.1, 3.3. What is shared, and who owns it:
- order functions of monoid ideals as convex functions: ConeComplexesAndSubdivisions §§4.2, 7.2 (cited);
- log regular pairs, rank strata and saturated log blow-ups: AdicCoefficientsAndComparisonsPartII §§4.1–4.3 (cited);
- faces of dual semigroups and normality of monoid algebras: GroebnerGeometry §§2.3, 2.5 (cited);
- regular log blow-up resolution in the quasi-excellent case: LefschetzPencilsAndVanishingCycles §0.10 (cited; 6.4 and 8.3 are the stated generalization without excellence);
- the cone complex of an snc pair over a field and its blow-ups of strata: LogCalabiYauPairs owns them on its coend carrier, this roadmap owns them on the cone complexes of ConeComplexesAndSubdivisions, and the comparison is declared unowned.
The consumers cite this roadmap's ids correctly. Ownership was checked against the 41 open pull requests with files and against LogCalabiYauPairs.

Source independence: 88 passages compared with 15 sources. None is shared beyond forced definitions: the longest common run is 5 words, in the definition of toroidal embeddings against Abramovich–Karu §1.2. The largest share of locators is niziol2006, 36 of about 184 source citations. Contents compared with niziol2006 §§2–5: independent. Layers 0, 1, 4, 7 and 9 have no counterpart there, 8.2 follows Layer 6 while Nizioł §5.2 precedes §5.3, and the order of 5.1 → 5.2 → 6 is forced by the Needs lines.

Research link: Layers 4–6 are the toroidal dictionary, toroidal blow-ups and resolution used by Abramovich–Karu–Matsuki–Włodarczyk (2002) and Abramovich–Temkin (2019) for weak factorization; Layer 7 holds the cone criteria of Abramovich–Karu (2000) for weak semistable reduction; 1.3 and 5.3 are the saturation thresholds of Abramovich–Temkin (2017). This rests on those sources, read in the cache, and on the README's consumers.

## Not verifiable

- kato1994 (Kato (2.1), (2.2), (3.2), (5.1), (6.1), (7.1), (7.3), (9.1), (9.6), (9.9), (10.1)–(10.3), (11.6)): settled as uncertified in the manifest; there is no legal copy.
- kkms1973 (Ch. I §2 Thm. 9 and Lemma 1; Ch. II Thm. 6 p. 90, p. 74, Thm. 10* p. 93, Thm. 11*): uncertified. Ch. II §1 Cor. 1 p. 61 was checked only as Abramovich–Karu §1.3 prints it.

## Source issues

- **Error** in abramovich-temkin2017 at the proof of Lemma 5.3.5, p. 44: the source says the Rees monoid of an ideal I of a toric monoid P is saturated when P and I are saturated; it should be when every multiple nI is saturated, and it fails for the ideal of lattice points of ℕ³ with 21a + 14b + 6c ≥ 42; affects the proof.
- **Error** in abramovich-temkin2017 at the proof of Corollary 5.3.6, p. 44: the source says the monoid ⊕ nJ is saturated because J is saturated; it should pass through its saturation, as the corrected argument for Lemma 5.3.5 does; affects the proof.
- **Error** in abramovich-karu2000 at the proof of Lemma 5.2, p. 12: the source says the fibre ideal of the local model is saturated exactly when lattice points of its cone σ map onto those of τ; it should be for σ and each of its faces, since t = x²y fails; affects the proof.
- **Error** in denef2013 at §1 (last paragraph), with Proposition 2.1, pp. 1–2: the source says the material 1.1–2.5 holds over any field; it should be over perfect fields, since A¹ with D = V(t^p − a), a ∉ k^p, has no étale chart at D; affects a stated result.

## For the human reviewers

- none

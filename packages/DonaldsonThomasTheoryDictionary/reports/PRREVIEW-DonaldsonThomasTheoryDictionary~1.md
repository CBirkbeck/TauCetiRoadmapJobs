# Review of DonaldsonThomasTheoryDictionary (pull request #6898 at 53b9c92)

**Verdict:** needs changes

**Summary.** One definition the roadmap relies on is never stated. "Permissible weak stability condition" is the hypothesis of 6.3, and through ε̄ it feeds the Joyce–Song invariant of 6.4. Every sampled locator, all four headlines and the Checks I recomputed hold, and `Suggested.lean` elaborates with a true, non-trivial statement. The remaining items are small: an undefined "phase" for tilt stability in 5.4, a conditional theorem cited without its hypothesis in 10.4, and two inaccurate sentences in the pull request description.

## R01 (P2) — "Permissible weak stability condition" is used as a hypothesis but never defined

Two sections depend on this term:

- 5.1 asserts as a cited theorem that Gieseker stability "is a permissible weak stability condition on coh(X)".
- 6.3 opens "Let (τ, T, ≤) be a permissible weak stability condition on A". It uses permissibility for the finiteness of the ε̄ sum.

6.4 defines DT̄^α(τ) through ε̄^α(τ), so it inherits the gap.

None of the following is stated anywhere in `TauCetiRoadmap/DonaldsonThomasTheoryDictionary/README.md`:

- the triple (τ, T, ≤);
- the weak seesaw condition;
- τ-semistability for a general abelian category A (5.1 defines it only for sheaves);
- τ-artinian;
- permissibility.

5.1's locator list cites JOY07C Definitions 4.1, 4.2 and 4.7, but the text never states them. As written, a contributor can neither state the hypothesis of 6.3 nor the theorem 5.1 cites without going to the paper. That is the gap the roadmap rules exclude: an object named but never made a target.

The term also collides with an open pull request. WeakStabilityConditions (#6760) uses "weak stability function" and "weak pre-stability condition" for a central charge with values in ℍ ∪ {0}. That is a different notion.

**Fix:** state Joyce's definitions in 5.1, before the Gieseker bullet. Let C(A) ⊆ K(A) be the classes of nonzero objects.

- **Weak stability condition** (JOY07C Definition 4.1, p. 15): a triple (τ, T, ≤) with (T, ≤) totally ordered and τ : C(A) → T, such that β = α + γ in C(A) implies τ(α) ≤ τ(β) ≤ τ(γ) or τ(α) ≥ τ(β) ≥ τ(γ).
- **τ-semistable and τ-stable objects** (Definition 4.2, p. 15).
- **τ-artinian** (Definition 4.3, p. 16): there is no infinite strictly decreasing chain of subobjects ⋯ ⊂ A₂ ⊂ A₁ ⊂ X with τ([A_(n+1)]) ≥ τ([A_n/A_(n+1)]) for all n.
- **Permissible** (Definition 4.7, p. 19): A is τ-artinian and every Obj^α_ss(τ) is constructible in Obj^α_A.

Call the notion Joyce's weak stability condition, so it stays apart from the terms in BridgelandStability and #6760. 5.1's sheaf-level τ-semistability is then an instance of it.

## C01 — 5.4 uses a phase that tilt stability does not have

The "Semistable loci" bullet defines M^σ(v) for σ "Bridgeland or tilt" as complexes that are σ-semistable "with phase in the fixed interval". The "Tilt stability" bullet then says M^σ(v) "is defined above". But 5.2 defines no phase for ν_(ω,B) or ν_(b,w), only semistability of objects of B_(ω,B), or of a shift into A_b.

**Fix:** for tilt stability, define M^σ(v) as the universally gluable complexes whose geometric fibres lie in B_(ω,B) (or in a fixed shift of A_b) and are ν-semistable of class v.

## C02 — 10.4 cites KS08 Theorem 7 without its hypothesis

The Check "Two orthogonal spherical objects" says the product of the two ray coefficients holds "as the Factorization Property requires (KS08 Theorem 7, p. 95)". KS08 states Theorem 7 as "Assuming the integral identity".

**Fix:** state that hypothesis where the theorem is cited. The Check's computation, 𝕃/(𝕃 − 1)² = (𝕃^(1/2)/(𝕃 − 1))², stands on its own.

## C03 — The description says the Checks establish the sheaf splitting

The summary block says: "Its checks establish nilpotent sensitivity, Joyce's sheaf splitting in characteristic zero, trivial twisted monodromy … and agreement of the two tilt slopes". The splitting is a headline theorem. It is stated in `Suggested.lean` and cited from JOY15 Theorem 2.1. No Check establishes it.

**Fix:** "Its headline statements are …".

## C04 — The description's ownership claim is too strong

The description says "no roadmap on main or in an open pull request owns any of these objects". Two exceptions exist:

- MinimalModelProgramDictionary §7.3 (#6482) owns Gieseker stability of torsion-free sheaves.
- AffineLieAlgebras §A6.1 owns formal vertex algebras.

The README handles both correctly, by citation and the agreement Checks of 5.1 and 9.1.

**Fix:** replace the sentence with the README's own "Related roadmaps" account.

## N01 — The validation line contradicts the supplier paragraph

The description's validation line reports that the change touches no path outside the roadmap's own folder. The paragraph just above it lists three supplier folders that the pull request changes, so a reader cannot tell whether the supplier additions are part of the change.

**Fix:** say that no path changes outside this folder and the three supplier folders it adds sections to.

## Verified sound

| target | tested | computed value | result |
|---|---|---|---|
| Headline: Behrend values (1.1) | normal cones of Spec K[x]/(x²) ⊂ 𝔸¹ and V(xy) ⊂ 𝔸² | C = Spec K[x,t]/(x²), c = 2[0], ν = 2, Milnor (−1)(1 − 3) = 2; c = −[L₁] − [L₂], ν(0) = −2 | holds |
| Headline: S_X splitting (2.1, `Suggested.lean`) | both inclusions; controls | ⊆: residue differentials vanish, so values are algebraic over K; ⊇: (2e − 1)² = 1 + 4(e² − e); char p: K[x^p] ≠ K | holds; not padding |
| Headline: twisted monodromy (3.1–3.2) | BBDJS15 (2.11)–(2.13) | M = (−1)ⁿ on PV of Σ z_i², τ = id, also for n = 0, 1 | holds |
| Headline: tilt slopes (5.2) | expand ch^B | equality iff b² − w = b²/2 − α²/6, so w = b²/2 + α²/6 > b²/2 | holds |
| 2.2 | JOY15 Def 2.5 p. 11, Prop 2.8 p. 12, Def 2.18 p. 16 | Spec K[x,y]/(x,y)²: three generators, two partials, not d-critical | holds |
| 3.3 | BBDJS15 Thm 6.9, (6.6) p. 62, (6.9)–(6.10) p. 63 | stalk χ = (−1)ⁿ(1 − χ(MF)); x³ stalk rank 2 | holds |
| 3.4 | BBBJ15 Lemma 3.17 p. 28, Thm 4.2 p. 34, Prop 4.5 p. 36 | B𝔾_m and 𝔾_m orientation Checks | holds |
| 5.1 | JS12 Ex 3.8 pp. 27–28; JOY07C Ex 4.16, Thm 4.20 p. 24 | O_p destabilises O_C ⊕ O_p; p_F = (n!/Hⁿ)·p_H(F) against MinimalModelProgramDictionary §7.3 | holds |
| 5.4 | AHLH23 Thm 7.27 pp. 66–69; ALP13 Thm 4.16(iv) p. 2368, Ex 8.7 | K3 skyscrapers: S × B𝔾_m, good moduli space S; curve Bridgeland Check | holds |
| 5.4 (C01) | phase for tilt σ | 5.2 defines no phase for ν_(ω,B), ν_(b,w) | correction |
| 6.1 | JS12 Defs 2.15–2.16 p. 22, Prop 2.17 p. 23; BRI12 Lemma 3.9 p. 12 | Π^vi on BGL₂: ½[BT] and [BGL₂] − ½[BT]; ℚ needed mod 2 | holds |
| 6.2 | BRI12 Thm 4.3 p. 19; JOY07A Def 5.1, Thm 5.2 p. 32 | δ₁ * δ₁ = (1 + 𝕃)δ₂; quiver 1 → 2 non-commutative | holds |
| 6.3 (R01) | JOY07C Defs 4.1, 4.3, 4.7 pp. 15–19 | ε̄^(2) = ½(1 − 𝕃)δ₂, pole order 1; permissibility never stated | gap |
| 6.4 | JS12 (5.4)–(5.8) pp. 61–62, Prop 5.17 p. 63 | Jacobi sum a(b − c) + b(c − a) + c(a − b) = 0; point class DT̄ = −χ(X) | holds |
| 7.2 | PAD23 §2.1 p. 13, Thm 2.13 pp. 24–25, Def 3.1 pp. 28–29 | L₁ * L₋₁ = O[−1] via T*ℙ¹ = O(−2); W = x³/3 − x fails Thom–Sebastiani | holds |
| 8.1 | DHSMB §3.1.1 p. 14, §3.5.1 pp. 16–17 | A₂: Σ = Φ⁺ = {e₁, e₂}; form −2mn: gap ≥ 2(s − 1)²; zero form: Σ = {1} | holds |
| 8.2 | DHSMB Assumptions 1–5 pp. 20–21, Assumption 7 p. 26, Def 7.15 p. 37; DHSM §6 p. 26; PTK3 §8.2.1 p. 58 | cl(i,j) = i + 2j drops IC on (0,1) in the §1.2 form; e₃: 8 ≯ 4 + 4 | holds |
| 9.1 | JOY21 Def 4.1 p. 68; BLM24 Def 3.1 p. 31 | k[x] example: z⁰ coefficients 0 against x³, so covariance is independent | holds |
| 9.2 | JOY21 Assumption 4.4 pp. 69–70, (4.10)–(4.11), Thm 4.6 p. 71, Remark 4.10 p. 74; BLM24 Thm 4.3 p. 44 | point class of BGL_n in degree 2n²; Ext against Ext^∨ flips c₁ = ±2(h₁ − h₂) | holds |
| 10.2 | DL01 Def 3.2.1 p. 9, Def 3.5.3 p. 12, Not. 3.5.4 p. 13; KS08 footnote 15 p. 67 | S_(x²,0) = [μ₂], χ(S^φ) = 1; S_(x^k,0) = [μ_k] | holds |
| 10.3 | KS08 §5.2 p. 80, Def 15 p. 81; HAI24 §5.1 pp. 41–42 | extension isomorphism matches KS08; spherical D_E = k ⊗ k⁻¹ trivial | holds |
| 10.4 (C02) | KS08 §6.2 pp. 92–95, Theorem 6 p. 68, Question 1 p. 78 | coefficients (n − 1)(𝕃 − 1)𝕃^(−n), so MF₀(xy) = 1 − 𝕃; Σ 𝕃^(n²/2)/[GL(n)]; 𝕃/(𝕃 − 1)² | holds; C02 |
| 11.3 | MR24 Thm A p. 2, §5.4 pp. 54–55; BLM24 §1.3 p. 7, §2.2 p. 16 | sign (−1)^(k+1); τ₀(D) = D·β; pairs differ by (−1)^k | holds |
| 4.3 | REI05 Lemma 1.2 p. 3 | nonempty iff d = 0 or n ≥ 1 and (m ≥ 1 or d ≤ n); dim nd + (m − 1)d² | holds |
| 4.5 | DAV24 §2.3 p. 15 | H^BM_n(B𝔾_m) ≠ 0 iff n ∈ {−2, −4, …}; [𝔸¹/𝔾_m]: ℋ^(2j+1) = ℚ_(𝔸¹)[1] | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes | algebraic stacks, points; inertia and stabilisers in §1.20 |
| 0.1 | EtaleCohomologyFoundations F.2.5, F.4.2–F.4.3, F.4.5 | yes | yes | RΓ_c through the lower shriek on torsion; adic RΓ_c as Rlim; rational finite-dimensional cohomology |
| 0.2 | NashBlowups §§2.1–2.2 | yes | yes | Nash blow-up and its properness |
| 0.2 | SchemeAndStackFoundations §§5.2, 5.4 | yes | yes | degree through proper pushforward to a point; Chern classes |
| 0.2 | SchemeAndStackFoundations §5.14 | added here | yes | Segre classes of cones and closed subschemes |
| 0.3 | ComplexComparisonPartII §C-1.1 | yes | yes | analytic local models |
| 0.3 | ComplexManifolds §7.5 | yes | yes | holomorphic cotangent bundle |
| 1.1 | SchemeAndStackFoundations §§1.18–1.21, §5.5 | yes | yes | smooth atlases; normal cones |
| 1.1 | VirtualFundamentalClass §§1.5, 5.3 | yes | yes | normal cones; intrinsic normal cone |
| 2.1 | ComplexComparisonPartII §C-1.1 | yes | yes | analytic local models |
| 2.1 | ComplexManifolds §7.5 | yes | yes | holomorphic cotangent bundle |
| 2.3 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes | smooth morphisms from schemes; quotient stacks in §1.21 |
| 2.4 | SchemeAndStackFoundations §§1.15, 1.22, 2.11 | yes | yes | torsors under group spaces; quasi-coherent modules on stacks; H¹ and the Kummer sequence |
| 2.4 | AlgebraicVectorBundles §§3.1–3.2 | yes | yes | exterior powers; determinant of an extension |
| 2.4 | ComplexManifolds §7.5 | yes | yes | holomorphic canonical bundle |
| 2.5 | ComplexManifolds §§7.1–7.5 | yes | yes | holomorphic bundles, cotangent and canonical bundles |
| 2.5 | ComplexKahlerGeometry §§1.3, 2.5 | yes | yes | type forms and pullback along pseudoholomorphic maps; sheaves Ω^p |
| 2.5 | ComplexComparisonPartII §C-1.1 | yes | yes | analytic local models |
| 3.1 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 | yes | yes | D^b_c, Verdier duality, middle perverse t-structure |
| 3.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.6 | added here | yes | analytically constructible complexes |
| 3.1 | SchemeAndStackFoundations §1.15 | yes | yes | torsors, for μ₂ |
| 3.2 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4 | yes | yes | pφ_f = Rφ_f[−1] and its monodromy in §1.4, as in Conventions |
| 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 | yes | yes | perverse sheaves, Verdier duality |
| 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.6 | added here | yes | analytically constructible complexes |
| 3.4 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes | yes | f^* for smooth f |
| 3.4 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes | smooth presentations of stacks |
| 4.1 | QuasicoherentSheavesOnPrestacks §§1.1, 1.2, 1.4, 2.1 | yes, at its open head | yes | test rings, module functor, perfect modules, prestacks |
| 4.1 | EnhancedDerivedSheaves E5:animation.1–E5:animation.4 | yes | yes | animated rings and their modules |
| 4.1 | DGAInfinity §§1.2, 1.3, 5.5 | yes | yes | dg categories, dg modules, perfect modules |
| 4.1 | DerivedModuleAlgebra Layer 4 | yes | yes | perfect complexes |
| 4.2 | QuiverRepresentations §§0.1, 1.1 | yes | yes | path algebras; representations |
| 4.2 | SchemeAndStackFoundations §§1.17, 1.21 | yes | yes | quotients; quotient stacks |
| 4.2 | SchemeAndStackFoundations §1.33 | added here | yes | good moduli spaces |
| 4.2 | ZigzagPreprojective §6.1 | yes | yes | potentials and Ginzburg algebras |
| 4.3 | SchemeAndStackFoundations §§1.17, 4.14 | yes | yes | geometric quotients; Hilbert schemes |
| 4.4 | SchemeAndStackFoundations §§1.19, 2.18 | yes | yes | algebraic stacks; derived categories |
| 4.4 | SchemeKTheoryOperations §1.3 | yes | yes | perfect objects |
| 4.4 | AlgebraicModuliForArithmeticGeometry §§5.1, 7.3 | yes | yes | rigidification; Picard stacks |
| 4.4 | ComplexComparisonPartII §C3.2c | yes | yes | algebraicity of the coherent-sheaf stack |
| 4.5 | QuasicoherentSheavesOnPrestacks §2.1 | yes, at its open head | yes | prestacks and their points |
| 4.5 | EtaleHomotopyTypes §5.2 | yes | yes | Betti realisation of simplicial varieties |
| 4.5 | EtaleHomotopyTypes §5.4 | added here | yes | smooth surjections; local-section descent through Orbifolds §4.3 |
| 4.5 | AlgebraicTopology Layers 2 and 6, §6.0 | yes | yes | singular homology and cohomology; Milnor sequences |
| 4.5 | Orbifolds §§4.3, 4.9 | yes | yes | barycentric realisation descent; proper simplicial spaces |
| 4.5 | CharacteristicClasses C1.1b, C3.2, C3.4 | yes | yes | universal bundles of Hausdorff groups; Chern classes; H*(BU(r); ℤ) with stabilisation |
| 4.5 | CharacteristicClasses C5.2 | yes | yes, over ℝ | Borel's theorem with real coefficients; the ℚ form also follows from C3.4 |
| 4.5 | TopologicalKTheory T1.6a, T1.6d | yes | yes | stable Grassmannian BU and its finite-rank stages; components of BU × ℤ |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 | yes | yes | RΓ_c, supports, proper pushforward; perverse cohomology |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.7 | added here | yes | flat pullback on Borel–Moore homology |
| 5.1 | SchemeAndStackFoundations §§2.6, 4.14 | yes | yes | coherent cohomology; Hilbert polynomials of Quot schemes |
| 5.1 | MinimalModelProgramDictionary §7.3 | yes, at its open head | yes | p_H = χ(F(mH))/r |
| 5.2 | BridgelandStability §§7.1–7.2 | yes | yes | HRS tilt at a torsion pair; tilting stability conditions |
| 5.2 | EtaleDualityAndPerverseSheaves §2.3 | yes | yes | torsion tilting |
| 5.2 | SchemeAndStackFoundations §5.8 | yes | yes | Chern character, used there from §5.4 |
| 5.2 | AlgebraicModuliForArithmeticGeometryPartII §§1.1–1.2, 1.7 | yes | yes | N¹(X)_ℝ and Néron–Severi; ampleness |
| 5.3 | SchemeAndStackFoundations §§5.8, 5.10 | yes | yes | ch, td and HRR; numerical equivalence on surfaces |
| 5.3 | K3Surfaces §0.1 | yes | yes | algebraic K3 surfaces |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | yes | yes | Néron–Severi groups |
| 5.4 | BridgelandStability §§0.1, 1.2, 2.2, 3.1 | yes | yes | slicings, t-structures, pre-stability, support property |
| 5.4 | SchemeAndStackFoundations §1.33 | added here | yes | good moduli spaces; ALP13 Thm 4.16 |
| 5.4 | AlgebraicModuliForArithmeticGeometry §7.3 | yes | yes | Picard stacks, for the Checks |
| 6.1 | MotivesAndAlgebraicCycles §4.20 | yes | yes | K₀Var and 𝕃 = [𝔸¹] |
| 6.1 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes | algebraic stacks |
| 6.1 | ReductiveGroups §7.1 | yes | yes | maximal tori |
| 6.1 | GroupSchemesOverABase §3.5 | yes | yes | centralisers, normalisers, Weyl group on points |
| 6.2 | ComplexComparisonPartII §C3.2c | yes | yes | stack of coherent sheaves |
| 6.2 | SchemeAndStackFoundations §4.14 | yes | yes | Quot schemes |
| 6.4 | GrothendieckEulerForms §§5.4, 7.2 | yes | yes | Ext-Euler value; numerical quotients |
| 6.4 | ComplexComparisonPartII §C3.2c | yes | yes | algebraicity of the coherent-sheaf stack |
| 7.1 | QuiverRepresentations §4.1 | yes | yes | Ext and the Euler form |
| 7.1 | GrothendieckEulerForms §5.8 | yes | yes | comparison with the Ringel form |
| 7.1 | AlgebraicTopology Layer 6 | yes | yes | cap products and manifold duality |
| 7.1 | SchemeAndStackFoundations §1.33 | added here | yes | good moduli spaces, for the relative CoHA |
| 7.2 | SchemeAndStackFoundations §§1.21, 1.22, 1.22a, 2.6, 2.18 | yes | yes | presentation equivalence and pushforward; flat base change; fibre-dimension vanishing; derived categories |
| 7.2 | QuasicoherentSheavesOnPrestacks §7.4 | yes, at its open head | yes | bounded-below comparison for classical quotient stacks |
| 7.2 | EnhancedDerivedSheaves E5:presentability.3 | yes | yes | Verdier quotients |
| 7.2 | StablePeriodicCurved §2.4, Layer 7 | yes | yes | singularity categories; matrix factorisations |
| 8.1 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 | yes | yes | external products, Rf_* for finite f; perverse sheaves |
| 8.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes | yes | intermediate extension j_!*, which gives IC |
| 8.2 | SchemeAndStackFoundations §1.33 | added here | yes | good moduli spaces |
| 9.1 | AffineLieAlgebras §A6.1 | yes | yes | covariance and derivative identity both axioms there |
| 9.2 | CharacteristicClasses C3.2, C3.4 | yes | yes | normalisation of c₁; universal classes on BU(r) |
| 10.1 | DGAInfinity §§2.3, 3.4, 9.2 | yes | yes | A∞-categories; Kadeishvili minimal models; Calabi–Yau structures |
| 10.2 | JetSchemesAndArcSpaces §4.1 | yes | yes | jet schemes |
| 10.2 | MotivesAndAlgebraicCycles §4.20 | yes | yes | K₀Var |
| 10.3 | AlgebraicVectorBundles §§3.1–3.2 | yes | yes | determinant lines |
| 10.4 | MotivesAndAlgebraicCycles §§1.7, 2.3 | yes | yes | adequate quotients; homological equivalence |
| 10.4 | ScatteringDiagrams §§0.3, 4.3 | yes | yes | completions; quantum coefficients q^β |
| 10.4 | BridgelandStability §§0.1, 3.1 | yes | yes | slicings and phases; support property for a quadratic form |
| 11.1 | SchemeAndStackFoundations §§2.18, 4.14 | yes | yes | derived categories; Quot schemes |
| 11.1 | EnhancedDerivedSheaves E1.3, E1.8 | yes | yes | enhanced derived category; quasi-coherent derived sheaves |
| 11.2 | SchemeAndStackFoundations §§1.21, 3.4, 4.14, 5.10 | yes | yes | line bundles with a section; divisor classes; Hilbert schemes; surfaces |
| 11.3 | TopologicalKTheory T1.6a, T1.6d | yes | yes | the carrier BU × ℤ |
| 11.3 | CharacteristicClasses C3.2, C3.4, C6.2 | yes | yes | ch_j as the Newton polynomial over j! |
| 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes | yes | f^!Λ for f to a point; supports; proper pushforward |
| 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.7 | added here | yes | flat pullback on Borel–Moore homology |
| 11.3 | AlgebraicTopology §4.5, Layer 6 | yes | yes | mapping cylinders and the mapping-cone comparison; relative cohomology and cap products |

Downstream use: `sSections_map_eq_span_idempotents` (2.1). The image in A/√I is the restriction to X_red, and the span of idempotents is K_X(X). With idempotent lifting this gives S = K ⊕ S⁰, which 2.2's s ∈ H⁰(S⁰_X) needs; 2.4 and 3.3 use it through 2.2.

Downstream use: DT̄^α(τ) (6.4) is built from ε̄ (6.3), Π̄^(χ,ℚ) (6.1), Π^CF (6.4), ν_𝔐 (1.1) and χ^na (0.1). All are defined except the permissible τ of R01. Wall-crossing and DT/PT roadmaps consume it.

Downstream use: the DT perverse sheaf P_(X,s) (3.3) is built from critical charts (2.2), K^(1/2)_(X,s) (2.4), PV_(U,f) (3.2) and the ℤ/2-bundles Q_(UV) (Conventions; SchemeAndStackFoundations §1.15). All are defined. Gluing-theorem roadmaps and 7.1's critical CoHA consume it.

- Sampled targets: 15 of 15 verified, about 80 locators. The printed page equals the cited page for every source checked.
- References: 40, all with cached texts. Locator mentions: 399.
- Checks: more than 100 recomputed across Layers 1–11. None is false.
- Cross-roadmap citations: 90 citation strings to 37 roadmaps. All resolve; two (QuasicoherentSheavesOnPrestacks, MinimalModelProgramDictionary) are in open pull requests named in the merge order.
- Supplier additions: 5 new sections in 3 roadmaps. Their cited Tau Ceti and in-roadmap names exist.
- `Suggested.lean`: one definition and one theorem. It elaborates with only the `sorry` warning.
- Library names checked at the pin: 13 Tau Ceti declarations present. The absences that the docstring's "not statable" reasons rely on are confirmed.
- Text overlap: an 8-word overlap check against all 40 texts finds only titles and formula fragments.

Overlap check: no section duplicates one on main or in an open pull request.

- MinimalModelProgramDictionary §7.3 and AffineLieAlgebras §A6.1 are contained in this roadmap, with agreement Checks.
- WeakStabilityConditions (#6760) states BLMNPS-style weak pre-stability conditions, not Joyce's.

depcheck: 39 roadmaps, 149 edges, 0 problem(s)

Source independence: KS08 has the largest share, 41 of 399 locator mentions (about 10%). The layer order follows no source's table of contents. Layer 10's order (ind-constructible categories, Milnor fibre, orientation data, invariant) is the logical one that KS08 §§1, 4–6 also follow.

Research link: these are the definitions behind current work on Joyce's vertex-algebra wall-crossing (JOY21, BLM24), BPS Lie algebras of 2-Calabi–Yau categories (DHSMB, DHSM, PTK3), categorical Hall products (PAD23) and logarithmic DT theory (MR24). The cited gluing, integrality and Virasoro theorems are the downstream research.

## Not verifiable

- none. Every reference has a cached text. Locators outside the sample were not checked.

No automatic check was set aside as a false positive.

## Source issues

- **Error** in JOY15 at Theorem 2.1 with its closing paragraph, pp. 8–9, read with the Conventions, p. 6: the source says the splitting S_X = K_X ⊕ S⁰_X holds for K-schemes with char K ≠ 2, and that the paper "does not need char K = 0"; it should require char K = 0, since on 𝔸¹ in characteristic p > 2, x^p lies in S_X while K_X ⊕ S⁰_X = K; affects 2.1, which restricts to characteristic 0 and records this counterexample.
- **Misprint** in BMT14 at Definition 3.2.3, p. 12: the source says ν_(ω,B)(F) < (≤) μ_(ω,B)(E/F); it should be ν_(ω,B)(E/F); affects 5.2 (recorded in Conventions).
- **Misprint** in KS08 at Proposition 7, p. 54: the source says Q_E(α, α) = m₂(α, α)/2; it should be ⟨m₁(α), α⟩/2, a scalar (m₂(α, α) lies in Hom²); affects 10.1 (recorded there).
- **Gap** in DHSMB at §1.2, p. 4: the source defines G_m on classes m ∈ K(A) as IC(M_(A,m)) or (u_m)_*IC(M_(A,m′)); it should sum over the components a with cl(a) = m, as §6.4.3, p. 30 does; for non-injective cl the §1.2 form drops components, as in the 8.2 Check with cl(i, j) = i + 2j; affects 8.2, which uses the §6.4.3 form.

## For the human reviewers

- WeakStabilityConditions (#6760) leaves slope and Gieseker stability to a planned SemistableSheaves roadmap and tilt stability to a planned GeometricStabilityConditions. This pull request owns Gieseker stability of pure sheaves and tilt stability on threefolds (5.1, 5.2). Whichever merges second should align its scope sentence.

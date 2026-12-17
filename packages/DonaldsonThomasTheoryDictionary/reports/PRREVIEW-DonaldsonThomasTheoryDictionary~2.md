# Review of DonaldsonThomasTheoryDictionary (pull request #6898 at d76d56b)

**Verdict:** accepted

**Summary.** Accepted: no finding. The previous review's one finding is repaired, since 5.1 now states Joyce's weak stability conditions, τ-semistability, τ-artinian and permissibility as JOY07C Definitions 4.1–4.3 and 4.7 give them, and its corrections on 5.4, 10.4 and the description are made. All 15 sampled sections agree with their sources at the cited locators, the Checks I recomputed hold, and `Suggested.lean` elaborates with a true statement that no single tactic closes. There is one small correction (the description says nothing must merge first, while the README cites two roadmaps that are not on main) and one format note; one scope question is left for the human reviewers.

## C01 — The description says no open pull request is a prerequisite, but the README takes sections from two roadmaps that are not on main

A reader deciding when this can merge is told "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite", and the merge-order block says "No open pull request must merge before this one". The README's *Needs:* lines say otherwise: 4.1, 4.5 and 7.2 cite QuasicoherentSheavesOnPrestacks §§1.1, 1.2, 1.4, 2.1 and 7.4, and 5.1 cites MinimalModelProgramDictionary §7.3. Neither folder exists under `TauCetiRoadmap/` on main; each is added by an open pull request (#2450 and #6482), where the cited sections do exist and state what is used.

The text that would be right: "The README cites two roadmaps that open pull requests add: QuasicoherentSheavesOnPrestacks (§§1.1, 1.2, 1.4, 2.1, 7.4, used by 4.1, 4.5 and 7.2) and MinimalModelProgramDictionary (§7.3, for the agreement Check of 5.1). Both merge before this one." The merge-order block should list the same two.

## N01 — One unwrapped line in 5.4

In the "Semistable loci" bullet of 5.4 (line 1191) the sentence on ν_(b,w) and the start of the sentence on Gieseker stability share one line of about 190 characters; rewrap it with the rest of the bullet.

## Verified sound

Previous review (at 53b9c92), finding by finding:

- R01 (permissible weak stability condition undefined): repaired. 5.1 now reads "A weak stability condition on A in Joyce's sense is a triple (τ, T, ≤) … with the weak seesaw property", then τ-semistable, τ-artinian and "permissible when A is τ-artinian and … 𝔐^α_ss(τ) is of finite type". Compared with JOY07C Definitions 4.1, 4.2 (p. 15), 4.3 (p. 16), 4.6–4.7 (p. 19) and JS12 Definition 3.7 (p. 27): same conditions. 6.3 now says "in Joyce's sense (5.1)".
- C01 (phase for tilt stability in 5.4): repaired. "Tilt stability is defined in 5.2 on a heart, not through phases", with M^σ(v) by fibres in B_(ω,B), or E[k] ∈ A_b for a fixed k.
- C02 (KS08 Theorem 7 without its hypothesis): repaired. "KS08 Theorem 7 (p. 95) proves that property assuming the integral identity, KS08 Conjecture 4 (§4.4, p. 69)"; both read at KS08 line 3543 and line 2596.
- C03, C04, N01 (description): repaired. The summary now says "Its headline statements are …", the ownership sentence is replaced by the account of MinimalModelProgramDictionary §7.3, AffineLieAlgebras §A6.1 and CountingBundlesAndHallAlgebrasOfCurves §11.5, and the validation line names the three supplier folders.

| target | tested | values computed | result |
|---|---|---|---|
| Headline: Behrend values (1.1) | fat point, node, B𝔾_m | fat point: c = 2[0], ν = 2 = (−1)(1 − 3); node: c = −[L₁] − [L₂], ν(0) = −2; B𝔾_m: ν = −1 | holds |
| Headline: S_X splitting (2.1, Lean) | both inclusions, any A; A = K^ℕ; I = ⊤ | ⊆: residues in K, ∏(f − c_i) = 0 mod √I; ⊇: (2e − 1)² = 1 + 4(e² − e); I = ⊤: 0 | holds |
| Headline: twisted monodromy (3.2) | n = 0, 1, 2 | M = (−1)ⁿ on H̃^(n−1)(S^(n−1)); stalk χ = (−1)ⁿ(1 − χ(S^(n−1))) = 1; τ = id | holds |
| Headline: tilt slopes (5.2) | expand ch^(bH) | both sides (ch₂H − b ch₁H² + (b²/2 − α²/6)ch₀H³)/(α(ch₁H² − b ch₀H³)); forces w = b²/2 + α²/6 | holds |
| 0.2 | BEH09 (3), p. 8; JS12 Def 4.1, p. 36 | cusp: μ⁻¹(0) = Spec K[t]/(t²), Eu = 2; node: 1 + 1 = 2 | holds |
| 2.1 | JOY15 Thm 2.1, pp. 7–9, Conventions p. 6 | K[x]/(x⁴): d(a + bx + cx² + ex³) = (b + 2cx)dx mod x², S = K ⊕ Kx³; char p: x^p ∈ ker d | holds |
| 2.5 | BUS19 Defs 1.14–1.16, pp. 11–12; §2, p. 14; Thm 3.1, p. 25 | y = x² is graph of d(x³/3); Ψ(x,y) = (2x, y/2) gives u³/24; x³/3 − x + 2/3 = (x − 1)²(x + 2)/3 | holds |
| 3.1 | BBDJS15 §2.1–2.2, Def 2.9, p. 10; §2.6, p. 17 | on ℂ^×: H⁰(L_Q) = 0 against H⁰(ℚ) = ℚ | holds |
| 3.2 | BBDJS15 Thm 2.11, Def 2.12, p. 12; Thm 2.13; Ex 2.14, pp. 13–14 | x³: stalk rank 2, χ = (−1)(1 − 3) = 2; f = 0: τ = (−1)^(dim U) | holds |
| 4.4 | TV07 Def 3.28, Cor 3.29, p. 60; Cor 0.4, p. 7; LIE06 Prop 2.1.9, Thm 4.2.1; JOY21 Ass. 4.4, Def 4.7 | rank Ext at (O, O) on a genus g curve: 1 − g; Ext⁻¹(O ⊕ O[1]) ≠ 0 | holds |
| 5.1 | JOY07C Ass. 3.7, Defs 4.1–4.3, 4.6–4.7, Cor 4.13; JS12 Defs 3.5, 3.7, Ex 3.8 | constant τ: coh(ℙ¹) chain O(−n) not artinian, h⁰(O(n) ⊕ O(−n)) ≥ n + 1; ℙ¹ ⊔ pt: degree 0 against degree 1 | holds |
| 5.2 | BMT14 Defs 3.1.2, 3.2.3; FT24 (8), p. 4, Def 1.1, p. 5 | ν_(b,w)(O(nH)) = (n²/2 − w)/(n − b); semistable = no F with ν(F) > ν(E/F), as FT24 | holds |
| 5.4 | tilt loci after repair | 5.2 defines no phase; heart conditions B_(ω,B), E[k] ∈ A_b used instead | holds |
| 6.1 | JOY07B Defs 3.1, 3.4, 5.13, 6.7–6.8; JS12 Defs 2.5–2.16, Prop 2.17; BRI12 Lemma 3.9 | Π^vi₂[BGL₂] = ½[BT], Π^vi₁ = [BGL₂] − ½[BT]; [GL₂] = 𝕃(𝕃 − 1)²(𝕃 + 1); χ^na: 1 against 0 | holds |
| 6.3 | ε̄^(2) for Vect_K | δ₂ − ½(1 + 𝕃)δ₂ = ½(1 − 𝕃)δ₂; Π^vi₁[BB] = [BB] − [BT], so Π^vi₁ fixes [BGL₂] − ½[BB] | holds |
| 6.4 | Jacobi; point class | a(b − c) + b(c − a) + c(a − b) = 0; ν_𝔐 = −ν_M gives DT̄ = −χ(X) | holds |
| 7.1 | KS11 §2.2, p. 10, Thm 1; DM20 Def 3.1, (48)–(49), pp. 30–31, Ass. 2.14 | 1·1 ∈ H^(−2)(BGL₂) = 0; regrading shift χ_Q(γ₂,γ₁) − χ_Q(γ₁,γ₂) = +1 for 1 → 2; 𝕃^(⟨d″,d′⟩/2) is [−⟨d″,d′⟩] | holds |
| 8.2 | DHSMB §1.2, p. 4, §3.1.1, §3.5.1, §6.4.3, p. 30; PTK3 §8.2.1, p. 58 | e₃ − e₁ − e₂ pairs to 0 with each e_i; cl(e₃): 8 ≯ 4 + 4; i + 2j drops (0,1) | holds |
| 9.1 | JOY21 Def 4.1, p. 68 | deg u_n = a − 2n − 2; k[x], D(xⁿ) = x^(n+1): z⁰ terms 0 against x³ | holds |
| 9.2 | JOY21 Def 4.5, (4.10)–(4.11), Thm 4.6, p. 71; Remark 4.10, p. 74 | sign (−1)^χ(α,β) as (4.10); Ext^∨: c₁ = 2(h₁ − h₂), Ext: −2(h₁ − h₂); point class degree 2n² | holds |
| 10.4 | KS08 Def 17, p. 93; §3.4, p. 59; Step 5 and Thm 7, p. 95; Conj. 4, p. 69 | xy: coefficients (n − 1)(𝕃 − 1)𝕃^(−n), MF₀ = 1 − 𝕃; fibre product: (1 − [μ₂])² = 1; 𝕃/(𝕃 − 1)² factorises | holds |
| 11.1 | PT09 Lemmas 1.3, 1.6, pp. 7–8, §1.4, p. 10; LW15 Defs 2.1, 2.4–2.5, 3.1, 3.9, 3.11, 4.8; NES25 Prop 6.4, p. 42 | χ(O_C(D)) = deg D + 1 − g, so Sym^(n+g−1)C; (O_C, 0) has 1-dimensional cokernel | holds |
| 4.2 | stability Checks | θ(e) ≤ 0 iff Ξ(e) ≤ Ξ(d); 1 → 2: semistable iff x₂ ≥ x₁; char 2: β = 1 against β = 0 | holds |
| 4.5 | Borel–Moore Checks | H^BM_n(B𝔾_m) ≠ 0 iff n ∈ {−2, −4, …}; [𝔸¹/𝔾_m]: ℋ^(2j+1) = ℚ_(𝔸¹)[1] | holds |
| 7.2 | L₁ * L₋₁ | weight t₁t₂⁻¹ gives O(−2), RΓ = ℂ[−1]; x³/3 − x: values ∓2/3, nodes at (1, −1), (−1, 1) | holds |
| 8.1 | root Checks | A₂: (m,m) = 2 only at e₁, e₂, e₁ + e₂; form −2mn: gap ≥ 2(s − 1)²; zero form: Σ = {1} | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes | stacks, points, inertia |
| 0.1 | EtaleCohomologyFoundations F.2.5, F.4.2–F.4.3, F.4.5 | yes | yes | compact supports; rational finite-dimensional cohomology |
| 0.2 | NashBlowups §§2.1–2.2 | yes | yes | definition; properness |
| 0.2 | SchemeAndStackFoundations §§5.2, 5.4 | yes | yes | degree; Chern classes |
| 0.2 | SchemeAndStackFoundations §5.14 | added here | yes | Segre classes; double point 2[pt] |
| 0.3 | ComplexComparisonPartII §C-1.1 | yes | yes | analytic local models |
| 0.3 | ComplexManifolds §7.5 | yes | yes | holomorphic cotangent bundle |
| 1.1 | SchemeAndStackFoundations §§1.18–1.21, §5.5 | yes | yes | atlases; normal cones |
| 1.1 | VirtualFundamentalClass §§1.5, 5.3 | yes | yes | normal cones; intrinsic normal cone |
| 2.1 | ComplexComparisonPartII §C-1.1 | yes | yes | analytic local models |
| 2.1 | ComplexManifolds §7.5 | yes | yes | cotangent bundle |
| 2.3 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes | smooth morphisms from schemes; quotient stacks |
| 2.4 | SchemeAndStackFoundations §§1.15, 1.22, 2.11 | yes | yes | torsors; modules on stacks; Kummer sequence |
| 2.4 | AlgebraicVectorBundles §§3.1–3.2 | yes | yes | powers; determinant of an extension |
| 2.4 | ComplexManifolds §7.5 | yes | yes | canonical bundle |
| 2.5 | ComplexManifolds §§7.1–7.5 | yes | yes | holomorphic bundles |
| 2.5 | ComplexKahlerGeometry §§1.3, 2.5 | yes | yes | type calculus; holomorphic forms |
| 2.5 | ComplexComparisonPartII §C-1.1 | yes | yes | analytic local models |
| 3.1 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 | yes | yes | constructible complexes, perverse sheaves |
| 3.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.6 | added here | yes | the analytic versions |
| 3.1 | SchemeAndStackFoundations §1.15 | yes | yes | μ₂-torsors |
| 3.2 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4 | yes | yes | vanishing cycles with monodromy |
| 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 | yes | yes | perverse sheaves, duality |
| 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.6 | added here | yes | analytic d-critical loci |
| 3.4 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes | yes | smooth pullback |
| 3.4 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes | presentations |
| 4.1 | QuasicoherentSheavesOnPrestacks §§1.1, 1.2, 1.4, 2.1 | yes, at its open head | yes | not on main; see C01 |
| 4.1 | EnhancedDerivedSheaves E5:animation.1–E5:animation.4 | yes | yes | animated rings |
| 4.1 | DGAInfinity §§1.2, 1.3, 5.5 | yes | yes | dg categories, modules, perfect modules |
| 4.1 | DerivedModuleAlgebra Layer 4 | yes | yes | perfect complexes |
| 4.2 | QuiverRepresentations §§0.1, 1.1 | yes | yes | path algebras; representations |
| 4.2 | SchemeAndStackFoundations §§1.17, 1.21 | yes | yes | quotients; quotient stacks |
| 4.2 | SchemeAndStackFoundations §1.33 | added here | yes | good moduli spaces; universal property |
| 4.2 | ZigzagPreprojective §6.1 | yes | yes | Ginzburg algebras |
| 4.3 | SchemeAndStackFoundations §§1.17, 4.14 | yes | yes | geometric quotients; Hilbert schemes |
| 4.4 | SchemeAndStackFoundations §§1.19, 2.18 | yes | yes | algebraic stacks; derived categories |
| 4.4 | SchemeKTheoryOperations §1.3 | yes | yes | perfect objects |
| 4.4 | AlgebraicModuliForArithmeticGeometry §§5.1, 7.3 | yes | yes | rigidification; Picard stacks |
| 4.4 | ComplexComparisonPartII §C3.2c | yes | yes | coherent-sheaf stack |
| 4.5 | QuasicoherentSheavesOnPrestacks §2.1 | yes, at its open head | yes | not on main; see C01 |
| 4.5 | EtaleHomotopyTypes §5.2 | yes | yes | Betti realisation |
| 4.5 | EtaleHomotopyTypes §5.4 | added here | yes | smooth surjections; topological step |
| 4.5 | AlgebraicTopology Layers 2 and 6, §6.0 | yes | yes | singular (co)homology; restriction towers |
| 4.5 | Orbifolds §§4.3, 4.9 | yes | yes | barycentric method; fat–thin comparison |
| 4.5 | CharacteristicClasses C1.1b, C3.2, C3.4, C5.2 | yes | yes | joins; Chern classes; universal rings; Borel |
| 4.5 | TopologicalKTheory T1.6a, T1.6d | yes | yes | carrier BU × ℤ |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 | yes | yes | RΓ_c; perverse cohomology |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.7 | added here | yes | flat pullback, base change |
| 5.1 | SchemeAndStackFoundations §§1.19, 2.6, 4.14 | yes | yes | algebraic stacks; cohomology; Hilbert polynomials |
| 5.1 | MinimalModelProgramDictionary §7.3 | yes, at its open head | yes | Check only; not on main; see C01 |
| 5.2 | BridgelandStability §§7.1–7.2 | yes | yes | HRS tilt |
| 5.2 | EtaleDualityAndPerverseSheaves §2.3 | yes | yes | torsion tilting |
| 5.2 | SchemeAndStackFoundations §5.8 | yes | yes | Chern character |
| 5.2 | AlgebraicModuliForArithmeticGeometryPartII §§1.1–1.2, 1.7 | yes | yes | numerical classes; ampleness |
| 5.3 | SchemeAndStackFoundations §§5.8, 5.10 | yes | yes | HRR; surfaces |
| 5.3 | K3Surfaces §0.1 | yes | yes | K3 surfaces |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | yes | yes | Néron–Severi |
| 5.4 | BridgelandStability §§0.1, 1.2, 2.2, 3.1 | yes | yes | slicings; support property |
| 5.4 | SchemeAndStackFoundations §1.33 | added here | yes | good moduli spaces |
| 5.4 | AlgebraicModuliForArithmeticGeometry §7.3 | yes | yes | Picard stacks, for Checks |
| 6.1 | MotivesAndAlgebraicCycles §4.20 | yes | yes | scissor ring |
| 6.1 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes | algebraic stacks |
| 6.1 | ReductiveGroups §7.1 | yes | yes | maximal tori |
| 6.1 | GroupSchemesOverABase §3.5 | yes | yes | centralisers, normalisers |
| 6.2 | ComplexComparisonPartII §C3.2c | yes | yes | coherent-sheaf stack |
| 6.2 | SchemeAndStackFoundations §4.14 | yes | yes | Quot schemes |
| 6.4 | GrothendieckEulerForms §§5.4, 7.2 | yes | yes | Euler values; numerical quotients |
| 6.4 | ComplexComparisonPartII §C3.2c | yes | yes | coherent-sheaf stack |
| 7.1 | QuiverRepresentations §4.1 | yes | yes | Ext |
| 7.1 | GrothendieckEulerForms §5.8 | yes | yes | quiver comparison |
| 7.1 | AlgebraicTopology Layer 6 | yes | yes | cap products, duality |
| 7.1 | SchemeAndStackFoundations §1.33 | added here | yes | good moduli spaces |
| 7.2 | SchemeAndStackFoundations §§1.21, 1.22, 1.22a, 2.6, 2.18 | yes | yes | quotient stacks; pushforward; base change |
| 7.2 | QuasicoherentSheavesOnPrestacks §7.4 | yes, at its open head | yes | not on main; see C01 |
| 7.2 | EnhancedDerivedSheaves E5:presentability.3 | yes | yes | Verdier quotients |
| 7.2 | StablePeriodicCurved §2.4, Layer 7 | yes | yes | singularity categories; matrix factorisations |
| 8.1 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 | yes | yes | external products; perverse sheaves |
| 8.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes | yes | intermediate extension |
| 8.2 | SchemeAndStackFoundations §1.33 | added here | yes | good moduli spaces |
| 9.1 | AffineLieAlgebras §A6.1 | yes | yes | formal vertex algebras |
| 9.2 | CharacteristicClasses C3.2, C3.4 | yes | yes | c₁ normalisation; universal classes |
| 10.1 | DGAInfinity §§2.3, 3.4, 9.2 | yes | yes | A∞-categories; Kadeishvili; Calabi–Yau structures |
| 10.2 | JetSchemesAndArcSpaces §4.1 | yes | yes | jet schemes |
| 10.2 | MotivesAndAlgebraicCycles §4.20 | yes | yes | scissor ring |
| 10.3 | AlgebraicVectorBundles §§3.1–3.2 | yes | yes | determinants |
| 10.4 | MotivesAndAlgebraicCycles §§1.7, 2.3 | yes | yes | adequate quotients; homological equivalence |
| 10.4 | ScatteringDiagrams §§0.3, 4.3 | yes | yes | completions; quantum coefficients |
| 10.4 | BridgelandStability §§0.1, 3.1 | yes | yes | slicings; support property |
| 11.1 | SchemeAndStackFoundations §§2.18, 4.14 | yes | yes | derived categories; Quot schemes |
| 11.1 | EnhancedDerivedSheaves E1.3, E1.8 | yes | yes | enhanced derived categories |
| 11.2 | SchemeAndStackFoundations §§1.21, 3.4, 4.14, 5.10 | yes | yes | sections; divisor classes; Hilbert schemes; surfaces |
| 11.3 | TopologicalKTheory T1.6a, T1.6d | yes | yes | carrier BU × ℤ |
| 11.3 | CharacteristicClasses C3.2, C3.4, C6.2 | yes | yes | Chern character |
| 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2, 1.7 | yes; §1.7 added here | yes | supports, proper pushforward; flat pullback |
| 11.3 | AlgebraicTopology §4.5, Layer 6 | yes | yes | cofibrations; relative cohomology |

Downstream use: `sSections_map_eq_span_idempotents` (2.1), 4 clauses: K algebraically closed of characteristic 0 → Mathlib `IsAlgClosed`, `CharZero`; S_X(X) → `sSections` on Mathlib `KaehlerDifferential`; restriction to X_red → `Ideal.Quotient.factorₐ`; locally constant functions → span of `IsIdempotentElem`. It is in the Lean file as stated in the README.

Downstream use: DT̄^α(τ) (6.4), 8 clauses: Calabi–Yau threefold → 6.4; permissible τ → 5.1 (Gieseker, JS12 Example 3.8); stack of sheaves → ComplexComparisonPartII §C3.2c; ε̄^α(τ) → 6.3 on 6.2; Π̄^(χ,ℚ) → 6.1; Π^CF, CF^na → 6.4, 0.1; ν_𝔐 → 1.1; χ^na → 0.1. Not statable at the pins (no algebraic stacks), as the module docstring says.

Downstream use: DT perverse sheaf P_(X,s) (3.3), 5 clauses: oriented d-critical locus → 2.2, 2.4; PV_(U,f) with σ, τ → 3.2; Q_(R,U,f,i), P_Φ, Λ_Φ → 2.4; Θ_Φ → 3.3 (BBDJS15 Theorem 5.4, cited); twisting → 3.1. Not statable at the pins (no perverse sheaves).

- Source locators: 15 of 15 sampled sections read at their locators, about 85 locators in 24 sources; the three repaired passages read against JOY07C, JS12 and KS08.
- Library declarations opened at the pin: 13 Tau Ceti (for example `TauCeti.PathAlgebra.cyclicDerivative` in `TauCeti/RepresentationTheory/Quiver/PathAlgebra/Cyclic/Derivative.lean`, `TauCeti.FormalVertexAxioms` in `TauCeti/Algebra/Vertex/Axioms.lean`) and 3 Mathlib; all present. No perverse sheaf, Néron–Severi group, Chow-group Chern class, algebraic stack or Grothendieck ring of varieties at either pin, as the docstring says.
- Cross-roadmap citations: 37 roadmaps, every cited section heading resolved on main, at this head (the three supplier folders) or at the open heads of QuasicoherentSheavesOnPrestacks and MinimalModelProgramDictionary.
- Supplier additions: SchemeAndStackFoundations §1.33 and §5.14, MixedHodgeModulesAndIrregularHodgeTheory §1.6 and §1.7, EtaleHomotopyTypes §5.4 read; each states what the citing sections use.
- `Suggested.lean`: elaborates with `sorry` as the only warning; `#check` of both declarations gives the README's hypotheses; `rfl`, `simp [sSections]`, `exact?`, `ext x; simp [sSections]` and `aesop` do not close the theorem.
- Automatic checks: all passed at this head; dependency check `depcheck: 39 roadmaps, 149 edges, 0 problem(s)`.
- Checks recomputed: about 90 across Layers 0–11; none false.

Overlap check: read WeakStabilityConditions, BridgelandStability, VirtualFundamentalClass, VirtualFundamentalClassPartII, AlgebraicGromovWittenTheory; tilts and slicings: BridgelandStability (cited); intrinsic normal cone: VirtualFundamentalClass (cited); Gieseker stability of pure sheaves and tilt stability on threefolds: this roadmap (WeakStabilityConditions leaves both to roadmaps not yet written; MinimalModelProgramDictionary §7.3 is the torsion-free case, cited); nothing shared with the other two.

Source independence: 12 passages compared with 9 sources, none shared beyond formulas and forced definitions; largest share KS08, 41 of 369 locators; contents compared with KS08: independent (Layer 10 takes material from KS08 §§3–6, ordered by its *Needs:* lines 10.1 → 10.2, 10.3 → 10.4; no other layer draws on it).

Research link: The definitions are those in which Joyce–Song (2008) and Kontsevich–Soibelman (2008) state generalised and motivic DT invariants, Brav–Bussi–Dupont–Joyce–Szendrői (2012) the DT perverse sheaf, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) BPS sheaves, and Joyce (2021) vertex-algebra wall-crossing; from the README's sources, read at the sampled locators.

## Not verifiable

- none; every cited text was available. Locators outside the 15 sampled sections and the repaired passages were not opened this round.

## Source issues

- **Error** in JOY15 at Theorem 2.1 (a) with its closing paragraph, pp. 8–9, and Conventions, p. 6: the source says the splitting S_X = K_X ⊕ S⁰_X holds for K-schemes whenever char K ≠ 2; it should require char K = 0, since on 𝔸¹ in characteristic p the function x^p lies in S_X but not in K ⊕ 0; affects a stated result.
- **Misprint** in BMT14 at Definition 3.2.3, p. 12: the source says the inequality compares ν_(ω,B)(F) with μ_(ω,B)(E/F); it should be ν_(ω,B)(E/F); affects nothing.
- **Misprint** in KS08 at Proposition 7, p. 54: the source says Q_E(α, α) = m₂(α, α)/2; it should be ⟨m₁(α), α⟩/2, a scalar, as m₂(α, α) lies in Hom²; affects nothing.
- **Gap** in DHSMB at §1.2, p. 4: the source says the generator G_m on a class m of K(A) is IC(M_(A,m)) or a pushforward from M_(A,m′); it should sum over the components a with cl(a) = m, as §6.4.3, p. 30 does; affects a stated result.
- **Gap** in JOY21 at Definition 4.1, p. 68: the source says a graded vertex algebra satisfies the vacuum, creation and weak commutativity axioms; it should also require [D, Y(u, z)] = (d/dz)Y(u, z), which they do not imply (k[x] with D(xⁿ) = x^(n+1)); affects a stated result.

## For the human reviewers

- Scope boundary: WeakStabilityConditions (#6760), lines 447–450 of its README, leaves Gieseker stability to a planned SemistableSheaves and tilt stability to a planned GeometricStabilityConditions; this roadmap owns both (5.1, 5.2). Whichever merges second should align its ownership sentence.
- Gieseker stability is stated twice at different generality: MinimalModelProgramDictionary §7.3 (#6482, torsion-free sheaves on normal projective varieties) and 5.1 here (pure sheaves on projective schemes), linked by an agreement Check. Whether that is one owner or two is yours to decide.

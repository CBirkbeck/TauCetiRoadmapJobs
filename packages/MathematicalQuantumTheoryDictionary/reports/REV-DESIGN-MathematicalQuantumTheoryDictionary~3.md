<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43685#issuecomment-8031744279 -->
Review (claude) of 9eaeec1

Verdict: accepted

**Source independence:** 15 passages compared with 11 sources, none shared (the net axioms, the definition of an invariant scalar product and the energy bound are short lists the mathematics forces); largest share CKLW18, 28 of about 130 locators; contents compared with CKLW18 (chapters 3, 5, 6 against 4.1–4.3, 4.7–4.10, 5.1–5.3): independent, Layer 4 also holding 4.4–4.6 from other sources and the order 5.1 → 5.2 → 5.3 being forced by the needs lines.

**Research link:** the definitions are those in which Brooks–Seiringer (2024) and Brooks (2026) state the Landau–Pekar formula, Sellke (2024) the quartic lower bound, Gui (2026) strong braiding for conformal nets, Nicola–Riccardi–Tilli (2026) equality in the Lieb–Solovej inequality, and Bauerschmidt–Crawford–Helmuth (2024) the arboreal-gas transition; README Downstream consumers and the sources read.

**Scope:** mainstream mathematics — Publ. Math. IHÉS 140 (2024); Duke Math. J. 173 (2024), 175 (2026); Invent. Math. 237 (2024), 244 (2026), 246 (2026); Mem. AMS 254 (2018); Comm. Math. Phys. 219 (2001): from the DOI records of the manifest, verified in the first round and not fetched again. Mathematical physics with theorems.

**Summary.** The design is accepted. The one finding of the second round (the curvature formula of the planned effective-mass section) is repaired, and so are its small correction and two format notes; the rewritten passages, the fifteen sampled targets and the headline statements survive a computed pass, and the three planned supplier sections that changed are sound as statements. There are two small corrections and one format note, none blocking: an attribution in 2.2, the wording of the PCT operator in 5.1, and the namespace of one Mathlib name.

## C01 — In 2.2, Dybalski–Spohn (1.6) is cited for "Gross's theorem", but that paper attributes `E(P) ≥ E(0)` to a Kato inequality of Fröhlich

In the recorded sentence of 2.2 (line 331) the inequality `E(p) ≥ E(0)` is called "Gross's theorem, cited in Dybalski–Spohn, (1.6), and Sellke, §1". Sellke does attribute it to Gross (Sellke24 line 35). Dybalski–Spohn state the inequality at (1.6) and, in the paragraph after (1.10), derive it from a Kato inequality with a reference to J. Fröhlich's paper on dressed one-electron states (DybalskiSpohn20 lines 89 and 129, reference [6] at line 920); they do not cite Gross for it. A reader who looks up (1.6) to find Gross's theorem finds another attribution.

The inequality itself is as stated. The smallest change: "`E(p) ≥ E(0)` (Dybalski–Spohn, (1.6); attributed to Gross in Sellke, §1)".

## C02 — 5.1 asks for an antilinear vertex algebra automorphism `θ`, where Definition 5.2 of the cited source asks for one that fixes the conformal vector, and the API item (86) is exactly that condition

In 5.1 (line 906) the PCT operator is "an antilinear vertex algebra automorphism `θ` of `V`". Carpi–Kawahigashi–Longo–Weiner distinguish the two notions (the paragraph after Corollary 4.11: a VOA antilinear automorphism is one with `g(ν) = ν`; CKLW18 lines 1349–1351), define invariance with a VOA antilinear automorphism (line 1374), and derive (86) with the words "since `θ(ν) = ν`" (line 1379). With the README's wording, invariance of `(θ·|·)` gives `θL_nθ⁻¹ = (L_(−n))†`, so the API item `(L_n a|b) = (a|L_(−n)b)` holds exactly when `θν = ν`: an implementer who formalises the definition as written has to prove that first, and the source's Corollary 4.11 gives it only when `V₀ = ℂΩ`, which the direct sum of 5.3, Check 4, does not satisfy.

Nothing stated is false: the condition is automatic. `θ` commutes with `L₋₁`; invariance at `n = ±1` gives `L₁ = (L₋₁)†` and then `θL₁ = L₁θ`, hence `θL₀ = L₀θ`; so `u = θν − ν ∈ V₂` has `u_(0) = u_(1) = u_(2) = 0` and `L₁u = 0`. Skew-symmetry with `w = u_(3)ν ∈ V₀` and `V₋₁ = 0` gives `2u = L₀u = ½L₋₁²w` and `0 = L₁u = L₋₁w`, so `u = 0`. The smallest change: write "an antilinear automorphism `θ` of the vertex operator algebra (`θν = ν`)", as the source does; or keep the wording and add `θν = ν` to the API as the first item, with this argument as its route.

## N01 — The Mathlib lemma cited in the needs line of 2.4 and in the supplier contracts as `MeasureTheory.Measure.integral_fun_norm_addHaar` is `MeasureTheory.integral_fun_norm_addHaar` (`Mathlib/MeasureTheory/Constructions/HaarToSphere.lean`: it stands after the `Measure` namespace closes).

## Earlier findings, one by one

- **The finding of the second round (curvature formula of the planned QuantumFoundations §8.6): repaired.** The unit now reads "For a radial `E`, `E(p) = E_r(|p|)`, that is twice differentiable at `0` as a function of `p ∈ ℝ^d`, let `E_r″(0)` be the second derivative at `0` of the even function `t ↦ E(te₁)`; then the gradient of `E` at `0` vanishes, its Hessian there is `E_r″(0)` times the identity, and if `E_r″(0) > 0`, then `E(p) > E(0)` for small `p ≠ 0` and `M_eff = 1/E_r″(0)`", with the negative control `E(p) = |p| + |p|²`. Recomputed: evenness gives `∇E(0) = 0`; `D²E(0)[u, u] = (d²/dt²)E(tu)|₀ = E_r″(0)` for every unit `u`, and a symmetric form with constant value on the sphere is that constant times the identity; Taylor's formula at a point of twice differentiability gives `E(p) − E(0) = ½E_r″(0)|p|² + o(|p|²)`, so the quotient tends to `1/E_r″(0)`. The refuting instance is now outside the hypothesis: `t ↦ |t| + t²` has one-sided slopes `±1` at `0`. The plan's entry carries the same wording. The pattern (a derived formula with the hypothesis on the profile) occurs nowhere else: 2.3 uses the defining limit only, and its Checks have `E_r″(0) = 2κ`.
- **Small correction of the second round (route of the planned WienerChaosAndMalliavinCalculus §7.4): applied.** The unit states the identification of the divergence with the Itô integral for the joint filtration as its first step, keeps the witness `u_t = B^2_(t/2)·e₁`, and its second step no longer uses a martingale representation. Both steps are recomputed in the table below.
- **Format notes of the second round: applied.** 2.1 reads "the remark after (1.26)" (the remark is the paragraph after (1.26), Seiringer21 lines 291–293, and the manifest agrees); 2.2 reads "the Lee–Low–Pines fibre form at strong coupling"; 4.5 gives its reason without naming a rule.
- **Questions of the second round: answered.** The planned §7.4 says that StochasticCalculus §6.1 states a martingale representation for a real Brownian motion and does not use one; 7.1 says only that the two cited texts do not use the words body and soul.

## Planned supplier additions

- **QuantumFoundations §8.5 and §8.6.** QuantumFoundations is on main; its Layer 8 ends at 8.4 there and at the head of its open revision, and neither text mentions an 8.5 or 8.6. Stated in the supplier's generality (`d ≥ 1`; strongly commuting self-adjoint operators). No roadmap on main or open states a Lee–Low–Pines unitary or defines an effective mass (searched by object). Both are listed under the supplier as added. §8.6 is sound after the repair.
- **WienerChaosAndMalliavinCalculus §7.4.** On main; Layer 7 ends at 7.3; Clark–Ocone occurs in no other roadmap. General (`F ∈ 𝔻¹,²`, any `d`). Its needs resolve: WienerChaosAndMalliavinCalculus §1.2 (exponentials are total), §4.2, §5.1 (duality, closedness), §5.2 (`δ(Fh) = FW(h) − ⟨DF, h⟩`), §5.3 (the isometry with its trace term); StochasticCalculus §§3.2, 3.3, §5.4 (the integral equation of the Doléans exponential) and §6.4 (vector increments independent of the coordinate paths up to time `s`). Each states what the route uses.
- **Subfactors §2.7.** On main; Layer 2 ends at 2.6 and no heading or bare citation there uses 2.7. Unchanged since the second round; recomputed once more: with `E_i⁻¹` from `N_i′` to `M_i′` as in Subfactors §2.5, the product weights satisfy `d((ψ₁′ ⊗ ψ₂′) ∘ (E₁⁻¹ ⊗ E₂⁻¹))/d(φ₁ ⊗ φ₂) = ⊗ dψ_i′/d(φ_i ∘ E_i) = d(ψ₁′ ⊗ ψ₂′)/d((φ₁ ⊗ φ₂) ∘ (E₁ ⊗ E₂))`.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Planned §8.6, curvature formula (repaired) | `c + ‖p‖²/(2m)`; `‖p‖ + ‖p‖²`; `‖p‖⁴`; `‖p‖²(2 + sin(1/‖p‖))` | `E_r″(0) = 1/m`, limit `m`; excluded (slopes `±1`), quotient `‖p‖/(2(1 + ‖p‖)) → 0`; `E_r″(0) = 0`, quotient `1/(2‖p‖²) → ∞`; quotient in `[1/6, 1/2]` | true | none |
| Planned §8.5, conjugations | `e^(ix·P)v_x`; total momentum | `v_x(y + x) = v(y)`; `e^(ix·P_f)(−i∇_x + P_f)e^(−ix·P_f) = −i∇_x`, then `p` | true | none |
| Planned §7.4, step 1 | `u = G·1_((a,b])e_j`, `v = G′·1_((a′,b′])e_k` | `⟨DG, 1_((a,b])e_j⟩ = 0`, `δ(u) = G(B^j_b − B^j_a)`; trace term `⟨DG, g′⟩⟨DG′, g⟩`: first factor `0` if `a′ ≥ a`, second `0` if `a ≥ a′` | true | none |
| Planned §7.4, step 2 | adapted `v`; `h` deterministic; `F = ‖B_T‖²` | `E⟨DF, v⟩ = E∫E[D_tF | 𝓕_t]·v_t dt = E⟨u, v⟩`; `E[X𝓔_T] = E X + E[Xδ(𝓔h)] = 0`, `exp(W(h)) = e^(‖h‖²/2)𝓔_T`; `dT + 2Σ∫B^j dB^j` | true | none |
| 2.1 coupling function and forms | Seiringer (1.8)–(1.9), (1.12)–(1.13); Dybalski–Spohn (1.1) | `v_x(y) = √(α/π³)‖x − y‖⁻²`; `g(k) = (√2π‖k‖)⁻¹` with a plus sign; `(1, 1, √α)·α⁻²` at `λ = α` gives `(1, α⁻², α⁻¹)`; `λ = 1/√2` gives `(1/2, 1, √(α/√2))` | true | none |
| 2.1 scaling Check | `v^Λ(u/λ)`; pairing with `λ^(3/2)z(λ·)` | `λ³·λ⁻¹ = λ²` times `v^(Λ/λ)(u)`; `λ^(−3/2)·λ² = λ^(1/2)` | true | none |
| 2.1 classical replacement | coherent vector of `αφ` | `a_α(f)Ω_φ = ⟨f, φ⟩Ω_φ`; `α⁻²⟨N⟩ = ‖φ‖²` | true | none |
| 2.2 zero coupling (headline) | vacuum and `n`-phonon sectors | `κ‖p‖²`; `inf = ν` at `n = 1`, `k₁ = p`; `min(‖P‖²/(2m), 1)` at `κ = 1/(2m)`, `ν = 1` | true | none |
| 2.3 unit relations (headline) | zero coupling | `α²min(p²/α², α⁻²) = min(p², 1)`; `E^F(√2p) = min(p², 1)`; masses `1/2`, `1/2`, `1`; `1/2 = ½·1` | true | none |
| 2.4 constant and Checks (headline) | `φ = √α v∗ρ`; radial `f` | `‖∇(v∗ρ)‖² = ⟨ρ, 4πρ⟩ = 4π‖ψ‖₄⁴`; `(8πα/3)‖ψ‖₄⁴`; kernel `v/(2√π)`: `(2α/3)‖ψ‖₄⁴`; `(2/3)·4π = 8π/3` | true | none |
| 3.1 mean, 3.2 route (headline) | chi law with three degrees of freedom; Hölder with `p`, `q = p/(p − 1)` | `Γ(1)/(√2Γ(3/2)) = √(2/π)`; `2√(2/π)Γ(1/2) = 2√2`; `(p/2)q = p²/(2(p − 1))`, exponent `1 − 1/p` | true | none |
| 4.1 API and Checks | `zⁿ` under `f ∘ r(∓t)`; `z ↦ z̄` | `e^(∓int)zⁿ`, `L₀ = ∓n`; `(1, i, −1) ↦ (1, −i, −1)` | true | none |
| 4.2 Check 4 | `A ⊕ A` | invariant vectors `(Ω, 0)`, `(0, Ω)`; `(xΩ, yΩ)` dense | true | none |
| 4.5 index and Pimsner–Popa remark | `ℂ ⊂ M_n(ℂ)`; `h = diag(1/5, 4/5)`; `N ⊗ 1 ⊂ N ⊗ M_n` | `tr(x)1 ≥ x/n`, sharp at rank one: `n` against `n²`; `5 + 5/4 = 25/4`; expectations `id ⊗ Tr(h·)`, minimum of `Tr(h⁻¹)` is `n²` | true | none |
| 4.7 Checks | trivial net; `F_A ⊗̄ F_B` | `ℂ1 = B(ℂ)`; type I factor between `A(I) ⊗̄ B(I)` and `A(J) ⊗̄ B(J)` | true | none |
| 4.8 Check 4 | `A ⊗ B` | join contains `A(I) ⊗ 1` and `1 ⊗ B(I)` | true | none |
| 4.9 Check 1 | centres | `Z(A(E)) ⊆ A(E)′ ∩ A(E′)′`; `Z(A(E′)′) ⊆ A(E′) ∩ A(E′)′ ⊆ A(E)′ ∩ A(E′)′` | true | none |
| 4.10 Check 2 (headline) | trivial `B`; general | `μ_(A⊗ℂ) = μ_A`; join contains `B(H_A) ⊗ 1` and `1 ⊗ B(H_B)`; unique expectations, `Ind(E_A ⊗ E_B) = μ_Aμ_B` | true | none |
| 5.1 definition and Checks | `θν − ν`; `c < 0`; `ν` | `u = ¼L₋₁²w`, `L₋₁w = 0`, so `u = 0`; `[L₂, L₋₂]Ω = (c/2)Ω`; `(L₂ν|Ω) = c/2 = (ν|ν)` | true | C02 |
| 5.2 modes and smearing | `Ω`; `f = 1`; Proposition 3.2 | `Ω_n = δ_(n,0)`, `Y(Ω, f) = f̂₀`, unshifted `f̂₋₁`; `a₀`; `√(c/2)(‖n‖ + 1)^(3/2)` | true | none |
| 5.3 Check 4 | `V ⊕ V`, vacuum `Ω₁ + Ω₂`, form halved | `(Ω|Ω) = ½·2 = 1`; `Y(a₁ ⊕ a₂, f) = Y(a₁, f) ⊕ Y(a₂, f)`; `Ker L₀ = span(Ω₁, Ω₂)` | true | none |
| 6.2, 6.3 (headline) | resolution of the identity; qubit | `∫u dR = 1/dim H_M`; `2∫₀¹(−t log t)dt = 1/2` | true | none |
| 7.1 nilpotency | `N = 4` | `(ξ₁ξ₂ + ξ₃ξ₄)² = 2ξ₁ξ₂ξ₃ξ₄`, cube `0`, `⌊4/2⌋ + 1 = 3` | true | none |
| 7.2 Checks | `ξη` | `(1 − ξη)² = 1 − 2ξη`; `(1 − ξη)(1 + ξη) = 1`; degree-4 part `(ξ₁η₁ + ξ₂η₂)²/2 = ξ₁η₁ξ₂η₂` | true | none |
| 7.3 Gaussian integral (headline) | one site; two sites; `n = 1` Pfaffian | `A`; `A₁₁A₂₂ − A₁₂A₂₁`; `A₁₂` | true | none |

## Verified sound

- Dependency check on the design: `candidate: MathematicalQuantumTheoryDictionary is not in the merge order yet; checked as if placed after ZerosOfEllipticLFunctions (the intake inserts it when its design is accepted)`; `depcheck: 113 roadmaps, 517 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SegalBargmannSpaceAndCoherentStates`; `sections: 0 finding(s)`.
- Sample of sources, read at the locators (15 targets). 2.1: Seiringer (1.8)–(1.9), (1.11)–(1.13), §1.3 with (1.20)–(1.26) and the remark, §1.4; Dybalski–Spohn (1.1). 2.2: Brooks (1.14) and the sentence after it; Dybalski–Spohn (1.3)–(1.6); Brooks–Seiringer Part II §1 and the threshold after (1.1). 2.3: Brooks–Seiringer Part II, the definition before Corollary 1.2 and the Corollary; Brooks (1.6), Theorem 1.1; Sellke (1.1). 2.4: Brooks–Seiringer Part II, the definition of `m`; Brooks after (1.9) and (1.5). 4.1, 4.2: Gui §2.1 (a)–(e), (1)–(4); CKLW §§3.1–3.3, (1)–(7). 4.5: Kawahigashi §2.4; Kawahigashi–Longo–Müger §2. 4.7, 4.8: CKLW (42), (43) and the trace-class sentence; Kawahigashi–Longo–Müger §2 and the remark after Definition 8. 4.10: CKLW §3.3; Kawahigashi–Longo–Müger Proposition 5, Definition 8, Theorem 33, Corollary 37; Kawahigashi Definition 3.19. 5.1: CKLW Definition 5.2, Proposition 5.1, (86), Proposition 5.3. 5.2: CKLW (100), (105)–(111), Corollary 6.2, Proposition 3.2. 5.3: CKLW (114), Definition 6.7, Theorems 3.4 and 6.8. 7.1, 7.2: Bauerschmidt–Brydges–Slade §11.3.2 with (11.3.11); Bauerschmidt–Crawford–Helmuth–Swan (2.2), (2.4), (2.5); Bauerschmidt–Crawford–Helmuth (1.11), (1.13). All hold; the slips are C01 and C02. The author flagged no locator as unverified.
- Supplier sections opened on main this round: WienerChaosAndMalliavinCalculus §§1.2, 5.1–5.3, 7.1–7.3; StochasticCalculus §§5.4 and 6.4; Subfactors §2.5 and the headings of Layer 2; QuantumFoundations Layer 8 on main and at its open revision. For the citations no repair touched I rely on the earlier rounds' resolution, which the section check confirms.
- Library names opened at the pins: `MeasureTheory.Measure.tilted` (`Mathlib/MeasureTheory/Measure/Tilted.lean`), `TemperedDistribution.MemSobolev` (`Mathlib/Analysis/Distribution/Sobolev.lean`), `CliffordAlgebra.contractLeft` (`Mathlib/LinearAlgebra/CliffordAlgebra/Contraction.lean`), `ExteriorAlgebra.gradedAlgebra`, `taylorWithinEval`, `iteratedDeriv`, `Real.negMulLog`, `fourierCoeff`, `Matrix.specialUnitaryGroup`, `ProbabilityTheory.IsBrownianReal`; `TauCeti.Probability.IsBrownian` (`TauCeti/Probability/BrownianMotion/Vector/InnerProduct.lean`), `TauCeti.brownianBridge`, `SymmetricPower.finrank_eq_choose` (`TauCeti/LinearAlgebra/SymmetricPower/Basis.lean`), `TauCeti.SU2.isIrreducible_symPower`, `Matrix.pfaffian` (`TauCeti/LinearAlgebra/Matrix/Pfaffian/Basic.lean`), the compact group instances of `TauCeti/Topology/Algebra/UnitaryGroup.lean`. All exist; N01 is the one wrong namespace.
- Duplication audit by object, against main and the open roadmap pull requests: Pekar functional, Fröhlich Hamiltonian, Lee–Low–Pines, μ-index, Berezin integral, tensor products of operator-valued weights: no match. Conformal nets: one scope sentence of AffineLieAlgebraTensorCategories, no definition. Husimi: the Example of SegalBargmannSpaceAndCoherentStates, cited. Clark–Ocone: WienerChaosAndMalliavinCalculus §7.3 only, cited. Effective mass: no definition. Strong additivity: an arithmetic-function notion of ProbabilisticAndMetricNumberTheory, another object.

Overlap check: read HartreeFockTheory, QuantumFoundations (main and its open revision), ConstructiveQuantumFieldTheory, FluidMechanicsAndKineticTheoryDictionary, QuantumHarmonicOscillator, RelativisticQuantumFieldTheory, Subfactors; shared objects: the minimal index (Subfactors for II₁ factors, this roadmap for factors of any type, cited), Haag–Kastler nets and DHR theory (RelativisticQuantumFieldTheory, cited for comparison), total momentum and effective mass (QuantumFoundations, by the planned sections), tensor products of operator-valued weights (Subfactors, by the planned section); nothing with two owners.

- Organisation: Layers 1–3, 4–5, 6 and 7 are independent, and inside each the order is forced by the needs lines (2.2 needs 2.1, 2.3 needs 2.2, 4.9 needs 4.5, 4.10 needs 4.7–4.9, 5.3 needs 5.2 needs 5.1). No layer is named after a source's chapter and the README does not say it follows a source.
- Headline statements of the Summary: Pekar scaling (1.1, 1.2, 2.4), fibres at zero coupling (2.2, 2.3), polaron path measures (3.2, 3.3), tensor products of completely rational nets (4.10, with its two recorded inputs named), coherent states and Berezin integrals (6.2, 6.3, 7.3); each has a row above.

Downstream use: the Landau–Pekar formula `α⁻⁴m_eff(α) → m_LP` (Brooks, Theorem 1.1), 6 clauses: strong-coupling Hamiltonian → 2.1; total momentum → planned QuantumFoundations §8.5; fibre energy → 2.2 with UnboundedOperators §2.5; effective mass → 2.3 with planned QuantumFoundations §8.6; `φ_Pek` → 1.2; `m_LP` → 2.4.

Downstream use: Sellke's bound `m_eff(α) ≥ cα⁴/(log α)⁶`, 4 clauses: `I_T` → 3.1; `P̂_(α,T)` → 3.2; `σ²` → 3.3; `m_eff` → 3.4.

Downstream use: a completely rational conformal net and its representation category (Gui; Kawahigashi–Longo–Müger, Theorem 33), 7 clauses: conformal net → 4.2; representation → 4.4; `Rep(A)`, `d(π)` → 4.6 with 4.5; split → 4.7; strongly additive → 4.8; μ-index → 4.9; completely rational → 4.10.

Downstream use: the Lieb–Solovej inequality and its cases of equality, 4 clauses: `H_M` and coherent states → 6.1; density operator → QuantumFoundations §3.3; Husimi function → 6.2; `∫Φ(u)dR` → 6.3.

Downstream use: the fermionic expectation of the arboreal gas (Bauerschmidt–Crawford–Helmuth, (1.11)–(1.13)), 3 clauses: the algebra → 7.1; `√(1 − 2ξη)` and its inverse → 7.2; the Grassmann integral → 7.3.

Source independence: 15 passages compared with 11 sources, none shared (the net axioms, the definition of an invariant scalar product and the energy bound are short lists the mathematics forces); largest share CKLW18, 28 of about 130 locators; contents compared with CKLW18 (chapters 3, 5, 6 against 4.1–4.3, 4.7–4.10, 5.1–5.3): independent, Layer 4 also holding 4.4–4.6 from other sources and the order 5.1 → 5.2 → 5.3 being forced by the needs lines.

Research link: the definitions are those in which Brooks–Seiringer (2024) and Brooks (2026) state the Landau–Pekar formula, Sellke (2024) the quartic lower bound, Gui (2026) strong braiding for conformal nets, Nicola–Riccardi–Tilli (2026) equality in the Lieb–Solovej inequality, and Bauerschmidt–Crawford–Helmuth (2024) the arboreal-gas transition; README Downstream consumers and the sources read.

Scope: mainstream mathematics — Publ. Math. IHÉS 140 (2024); Duke Math. J. 173 (2024), 175 (2026); Invent. Math. 237 (2024), 244 (2026), 246 (2026); Mem. AMS 254 (2018); Comm. Math. Phys. 219 (2001): from the DOI records of the manifest, verified in the first round and not fetched again. Mathematical physics with theorems.

- Process residue and private material: no pull-request number, date, job id or machine path in the README, the plan or the manifest. A design has no Lean file: no `set_option`, no sorry'd data. All 17 cited works are in the manifest.

Filed text: 26 entries compared (21 definitions; scope, builds-on, rules, why, sources); departures: none. The μ-index entry stays as corrected in the first round (defined at each `E` for which `A(E)` and `A(E′)` are factors); the last repair changed no filed statement. The filed text is board issue 41469.

## Not verifiable

- Spohn (1987) is recorded as uncertified and was not read; the README cites it through Dybalski–Spohn and Sellke, which were read.
- Lieb's uniqueness theorem and the Lieb–Yamazaki bound were read only as restated in Brooks, Brooks–Seiringer Part II and Seiringer.
- The venues were not checked again at the publishers.
- Elaboration: not available in this lane (it does not elaborate), and a design has no Lean file.
- Automatic checks set aside as false positives: the three leads that QuantumFoundations has no 8.6, WienerChaosAndMalliavinCalculus no 7.4 and Subfactors no 2.7 are the planned additions, not missing citations.

## Source issues

- **Misprint** in BrooksSeiringer24 at §1, the definition of the Pekar functional before Theorem 1.1, printed p. 2: the source says the potential is minus twice the inverse square root of the Laplacian applied to the real part of the field; it should be minus twice the convolution with the coupling function of its own Hamiltonian, which is `2√π` times larger; affects a stated result.
- **Misprint** in Sellke24 at §1, the Hamiltonian displayed before (1.1), printed p. 1: the source says the coupling function is `|k|⁻¹` with strength `√α`; it should carry the constant for which the path weight is `α` times the double integral of (1.2), namely `(√2π|k|)⁻¹` with strength `√(2α)`; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9eaeec19af8d4932d072426a5db54039d3653d57", "job": "REV-DESIGN-MathematicalQuantumTheoryDictionary~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->

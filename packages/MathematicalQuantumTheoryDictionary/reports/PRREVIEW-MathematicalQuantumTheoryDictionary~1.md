# Review of MathematicalQuantumTheoryDictionary (pull request #8629 at 0c36527)
**Verdict:** accepted

**Summary.** Accepted for a human's final approval: there is no finding. The mathematics holds, including the recomputed Checks, the scaling and unit relations of Layers 1–3, the tensor-product argument of 4.10, the five Lean targets (which elaborate and are not padding), the fifteen sampled locators, the four supplier additions and every supplier citation. There are four small corrections and two format notes, none blocking. The Summary overstates how much of the vocabulary of Gui's theorem the dictionary defines; 6.3 attributes a Wehrl-entropy normalisation to Lieb–Solovej, whose (1) uses normalised Haar measure; two pointers miss their target; and the description contradicts the supplier additions. Nothing is left for a human to decide.

## C01 — The Summary says the roadmap defines every notion of the five papers' theorems, but Gui's main theorem also needs smeared intertwining operators of VOA modules, which no section here or elsewhere defines

A reader who comes to state Gui's strong-braiding theorem from this dictionary will not find all its vocabulary here. The Summary (lines 3–10) says: "This roadmap is a dictionary of that vocabulary: it defines each notion at the generality those theorems use". The description's prose makes the same claim ("a dictionary of the notions in which six recent papers … state their main theorems").

Gui's Theorem II (§1.2) is stated for a strongly unitary, strongly energy-bounded, strongly local regular VOA. Its hypotheses are energy bounds and the strong intertwining property of the unitary intertwining operators of V-modules, and it concludes strong braiding. Section 5.2 smears vertex operators `Y(a, f)` only for `a ∈ V`. VertexOperatorAlgebrasAndTensorCategories 1.6a has the algebraic intertwining operators but not smeared ones, and no roadmap on main or in an open pull request defines smeared intertwining operators, the strong intertwining property or strong braiding.

The filed scope stops at the nets, so the smallest repair is wording. Say that for Gui's theorem the dictionary supplies the conformal-net side (4.1–4.10) and the nets of strongly local VOAs (5.1–5.3), and that unitary modules, their smeared intertwining operators and strong braiding belong to the roadmap that states the theorem. The alternative is to add a section on them after 5.2.

## C02 — Section 6.3 attributes the `dim H_M`-normalised Wehrl entropy to Lieb–Solovej, whose (1) takes the integral against normalised Haar measure

A reader who compares the qubit Check (value `1/2`) with the cited source will get `1/4`. Section 6.3 (lines 1152–1154) says the Wehrl entropy is taken "with `μ` normalised so that `u_ρ dμ` is a probability measure; for `SU(N)` this is `dim H_M` times `S_Φ`", and cites Lieb–Solovej, §1, (1) and Theorem 2.1, and Nicola–Riccardi–Tilli, Theorem 1.1.

Lieb–Solovej's (1) defines Wehrl's entropy as the integral of `f(|⟨v|Ω_R⟩|²)` against normalised Haar measure, which is `S_Φ` itself (LiebSolovej16 lines 57–62). Nicola–Riccardi–Tilli's (1.1) also integrates against the probability Haar measure. The normalisation itself comes from the filed text and stays. Add a clause saying that the cited sources state the entropy and the Lieb–Solovej inequality for `S_Φ`, without the factor `dim H_M`, so that the qubit value is `1/4` in their normalisation.

## C03 — Two pointers name a place that does not contain what they cite

- In the Conventions, under "Brownian paths" (line 91), the half-integral over `s < t` is sent to "3.1, Checks". It is the third API bullet of 3.1 (line 454).
- Section 7.1 (lines 1190–1192) says that Bauerschmidt–Crawford–Helmuth–Swan, §2.1, "speak of the degree-zero part". Their §2.1 defines `z_i = √(1 − 2ξ_iη_i)` and the fermionic integral without that term. The degree-0 part appears in §2.4, at Theorem 2.8 (BCHS21 line 734).

Write "(3.1)", and either "Bauerschmidt–Crawford–Helmuth–Swan, §2.4, Theorem 2.8" or Bauerschmidt–Brydges–Slade alone.

## C04 — The description says nothing outside the folder changes, while the pull request also changes three supplier READMEs

The description's validation sentence says that no file outside this roadmap's folder changes. A reader must know which other roadmaps a pull request edits: those edits change what the other roadmaps state and are reviewed with this one. The head also changes `TauCetiRoadmap/QuantumFoundations/README.md` (+39 lines), `TauCetiRoadmap/Subfactors/README.md` (+72) and `TauCetiRoadmap/WienerChaosAndMalliavinCalculus/README.md` (+37), as the description's own previous paragraph says. Better text: "nothing outside this folder changes except the supplier additions QuantumFoundations §§8.5–8.6, Subfactors §2.7 and WienerChaosAndMalliavinCalculus §7.4". This also names the added sections, which the description leaves out.

## N01 — `fourierCoeff` is a deprecated alias at the pinned Mathlib

The README names `fourierCoeff` in the needs line of 5.2 (line 1000) and in the Mathlib supplier contracts (line 1379). At the pin it is a deprecated alias of `AddCircle.fourierCoeff` (`Mathlib/Analysis/Fourier/AddCircle.lean`). Name `AddCircle.fourierCoeff`.

## N02 — The generated merge-order block lists four prerequisites that are already on main

The merge-order block makes this pull request wait on #3027, #5553, #6778 and #6810 for VonNeumannAlgebras, RepresentationTheory, VertexOperatorAlgebrasAndTensorCategories and StochasticCalculus. All four roadmaps are on main, the README cites them as they stand there, and the block's own last sentence says roadmaps on main are not listed. The only open prerequisite is SegalBargmannSpaceAndCoherentStates (#3282).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Pekar functional, `v∗v`, `F₁v` | Riesz composition `n = 3`, `α = β = 1`; Gaussian trial | `∫|x−y|⁻²|y|⁻²dy = π³|x|⁻¹`; `F₁v = (√2π|p|)⁻¹`; `‖v^Λ‖² = 2Λ/π`; trial `−1/(3π) ≈ −0.106 ∈ [−1, 0)` | holds | none |
| 1.2 Pekar minimisers (sample) | dilation `α^(3/2)ψ(αx)`; wrong power `α²φ(αx)`; `φ = iχ` | `(v∗|ψ_α|²)(x) = α²(v∗|ψ|²)(αx)`; `‖φ_α‖² = α²‖φ‖²`, `‖∇φ_α‖² = α⁴‖∇φ‖²`; wrong power gives `α`, `α³`; BS I opening of "Proof strategy" restates Lieb | holds | none |
| 2.1 scaling law | `v^Λ(u/λ)`; `λ = α`; `λ = 1/√2` | `v^Λ(u/λ) = λ²v^(Λ/λ)(u)`; `(1,1,√α) → (α²,1,α) = α²h_α` (Seiringer (1.11)–(1.13)); `→ (1/2,1,√(α/√2))` | holds | none |
| 2.2 LLP fibres (sample) | zero coupling; strong coupling; conjugation by `e^(ix·P_f)` | `E(p) = min(κ|p|², ν)`; threshold `α⁻²` = BS II (1.1); `−i∇ ↦ −i∇ − P_f`, `a(v_x) ↦ a(v)`; Brooks (1.14), DS (1.4)–(1.6) | holds | none |
| 2.3 effective mass (sample) | zero coupling; unit relations | `M = 1/(2κ)`: `1/2` standard, `1` Feynman; `E^std(p) = α²E_α(p/α)` gives equal masses; `E^std_α(p) = E^F_(α/√2)(√2p)` gives `½M^F` | holds | none |
| 2.4 `m_LP` | `‖∇(v∗|ψ|²)‖²`; kernel of `(−Δ)^(−1/2)` | `4π‖ψ‖₄⁴` from `−Δ|x|⁻¹ = 4πδ`; `v∗ = 2√π(−Δ)^(−1/2)`, so BS II p. 2 potential is a misprint; smaller by `4π` | holds | none |
| 3.1 retarded interaction | Lipschitz path; Wiener mean | integrand `≥ e^(−T)/(L|t−s|)`, so `∞`; `E|B_t−B_s|⁻¹ = √(2/(π|t−s|))`; `E I_T ≤ 2√(2/π)·√π·T = 2√2T` | holds | C03 (pointer) |
| 3.2 path measure (sample) | Bley–Thomas Thm 2.2 at `θ = 1`, `d = 3`; regularised kernel | `f(r) = 2αe^(−r)` nonincreasing; `−Δ(r²+ε²)^(−1/2) = 3ε²(r²+ε²)^(−5/2)`, density mass `3·(1/3) = 1`; Mathlib `tilted_of_not_integrable` | holds | none |
| 3.3 diffusion coefficient | BM; `√c·BM`; bridge | `σ² = 1`, `c`, `0` | holds | none |
| 3.4 effective mass (sample) | `α = 0`; DS (2.5), (2.7); Sellke (1.2) | `σ² = 1 = M^F(0)`, `E₀(P) = min(|P|²/2, 1)`; weight `(α/2)∫∫e^(−|t|)|x|⁻¹ = α∫∫_(s<t)`; `P̂_α = Q_(2α)` | holds | none |
| 4.1 Möb, positive energy (sample) | CKLW (14); `f ↦ f∘r(−t)`; reflection | `|α|²−|β|² = 1`; `L₀zⁿ = −nzⁿ`, not positive; Hardy space `L₀ = n ≥ 0`; `(1, i, −1) ↦ (1, −i, −1)` | holds | none |
| 4.2 nets (sample) | Gui §2.1 (a)–(e); `A ⊕ A` | axioms match Gui's; CKLW §1 has no uniqueness axiom, hence the Check; `(Ω,Ω)/√2` cyclic, invariant space 2-dimensional | holds | none |
| 4.4 representations (sample) | vacuum irreducibility | `Diff₊(S¹)` generated by `Diff(I)` (CKLW after Rem. 3.1), so commutant ⊂ `U(Möb)′`, `XΩ = cΩ`, `X = c` | holds | none |
| 4.5 minimal index | `ℂ ⊂ M_n`, `h = diag(1/5, 4/5)`; KLM §2 PP index; `N⊗1 ⊂ N⊗M_n` | Kosaki `Tr(h⁻¹) = 25/4`, min `n²`; PP constant `1/n` (rank-one projection), KLM index `n`; `E = id ⊗ ω` by centrality | holds | none |
| 4.6 Rep category (sample) | Kawahigashi §3.2, Thm 3.11; trivial net | `d = [A(I₀):ρ(A(I₀))]^(1/2)`; `ε⁺(λ,μ) = ε⁻(μ,λ)*` ⇔ README form; flip symmetric, `Vec` | holds | none |
| 4.9 μ-index | factoriality Check; trivial net | centres of `A(E)`, `A(E′)′` lie in `A(E)′ ∩ A(E′)′`; `ℂ ⊂ B(ℂ)`: index `1` | holds | none |
| 4.10 complete rationality (sample) | KLM Def. 8; tensor product | irreducible iff `A(E) ∨ A(E′) = B(H)`; product contains `B(H_A)⊗1`, `1⊗B(H_B)`; unique expectation, index `μ_Aμ_B` | holds | none |
| Headline: ⊗ preserves complete rationality (prose) | Subfactors §2.7 law; `h₁ = diag(1/5,4/5)`, `h₂ = 1/2` | `Ind(E₁⊗E₂) = Tr(h₁⁻¹)Tr(h₂⁻¹) = (25/4)·4 = 25`, sum would give `41/4` | holds; not statable at pins (no OVW in Tau Ceti) | none |
| 5.1 unitary VOA (sample) | CKLW §5.1, Def. 5.2, Prop. 5.1, (86), Prop. 5.3; `c < 0` | `‖L₋₂Ω‖² = (Ω|(4L₀ + c/2)Ω) = c/2 < 0`; `(L₂ν|Ω) = c/2 = (ν|ν)` | holds | none |
| 5.2 energy bounds (sample) | CKLW (100), (105)–(111), Cor. 6.2; Prop. 3.2 at `c = 1/2` | `Ω₀ = 1`, `Y(Ω,f) = f̂₀`; on `ν`: `‖L₀ν‖ = 2‖ν‖ > (3/2)‖ν‖ = √(c/2)‖(L₀+1)ν‖`, source error confirmed | holds | none (N01 form) |
| 5.3 strongly local nets (sample) | CKLW (114), Def. 6.7, Thm 6.8; `V ⊕ V` | `ℂΩ` gives trivial net; `V₀ ⊇ span(Ω₁,Ω₂)`, two invariant vectors; `e^(2πiL₀) = 1` (CKLW §6, p. 50) | holds | none |
| 6.1 coherent states (sample) | LS §§1–2, App. A; `N = M = 2` | `dim = C(N+M−1, M)`, `N = 2`: `M+1`; coefficient matrix `[[0,1],[1,0]]/√2` rank 2; `∫‖e_R‖² = 1` | holds | none |
| Headline: `integral_husimi` | qubit; `M = 0`; `N = 1` | `|R₁₁|²` uniform, `1/2 = 1/C(2,1)`; `u ≡ 1 = 1/C(N−1,0)`; `1 = 1/C(M,M)`; value from trace and range alone | holds | none |
| 6.3 Wehrl entropy | qubit in two normalisations | README `2∫₀¹(−t log t)dt = 1/2`; LS (1), normalised Haar: `1/4` | normalisation misattributed | C02 |
| 7.1 Grassmann algebras (sample) | BBS §11.3.2; `N = 4` | "degree-zero part", no body/soul; `(ξ₁ξ₂+ξ₃ξ₄)² = 2ξ₁ξ₂ξ₃ξ₄`, cube `0` (`⌊4/2⌋+1 = 3`) | holds | C03 (BCHS pointer) |
| 7.2 even functions | `√(1−2ξη)`; `exp` of two pairs | `1 − ξη`; `(1−ξη)⁻¹ = 1+ξη`; degree-4 part `ξ₁η₁ξ₂η₂ = (a+b)²/2` | holds | none |
| Headline: `berezin_exp_gaussian` | 1 site, 2 sites, empty `X`; BBS Ex. 11.3.3 (ii) | `A`; `ξ₁η₂ξ₂η₁ = −ξ₁η₁ξ₂η₂`, so `A₁₁A₂₂ − A₁₂A₂₁`; `1 = det`; BBS with `ξ = ψ̄` gives `det Aᵀ = det A` | holds | none |
| Headline: `berezin_exp_pfaffian` | `Fin 2`, `Fin 4`, odd card; Tau Ceti crossing sign | `A₁₂`; `A₁₂A₃₄ − A₁₃A₂₄ + A₁₄A₂₃` (matchings 0, 1, 0 crossings); both `0` | holds | none |
| Headline: `pekarEnergy_scaling` | `λ = α`; Hardy; small `λ` | `𝒫_α(ψ_α) = α²𝒫₁(ψ)`; `D ≤ 2‖∇ψ‖` gives `≥ −α²`; `λ < αD/K` gives `< 0`; `simp` probe fails | holds | none |
| Headline: `integrable_exp_retardedCoulomb` | `IsBrownian` fields; measurability | probability `P`, a.s. continuous paths, a.e.-measurable marginals, so `I_T` a.e.-measurable; covariance `min(s,t)⟨u,v⟩` standard | holds | none |
| Summary claim on Gui | Gui Thm II hypotheses | needs energy-bounded smeared intertwining operators of `V`-modules; 5.2 smears `a ∈ V` only | overstated | C01 |
| QuantumFoundations §8.5 (addition) | sign of `Π` | `e^(ix·P_f)`: `P_tot ↦ −i∇ ↦ p`; `e^(−ix·P_f)`: `p + 2P_f` | holds | none |
| QuantumFoundations §8.6 (addition) | `‖p‖ + ‖p‖²`; `‖p‖²(2 + sin(1/‖p‖))` | quotient `→ 0`, `M = 0`; quotient in `[1/6, 1/2]`, undefined | holds | none |
| Subfactors §2.7 (addition) | `D₂ ⊂ M₂`, `h = [[1/2,1/6],[1/6,1/2]]` | eigenvalues `2/3`, `1/3`; `Ad(h^(it))` moves `D₂`, so not `ψ∘T`; Hiai Prop. 8.6, Thm 8.7 (p. 71), Prop. 9.6 (p. 86) | holds | none |
| WienerChaos §7.4 (addition) | `F = ‖B_T‖²`; `d = 2`, `u = B²_(t/2)e₁` | `E F = dT`, integrand `2B^j_t`; `E δ(u)² = ∫₀ᵀ t/2 dt = T²/4` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | QuantumFoundations §8.2 | yes | yes | `−Δ/(2m)` |
| 1.1 | SchrodingerOperatorsAndSpectralTypes Layers 2 and 4 | yes | yes | bottom of spectrum, `H¹` form domain |
| 1.1, 2.4 | PDE Layer 1 | yes | yes | function spaces |
| 1.1 | RieszPotentialTheory §1.2 | yes | yes | composition of Riesz potentials |
| 1.1, 1.2 | CriticalDispersiveScattering §1.2 | yes | yes | diamagnetic and exterior Hardy bounds |
| 2.1 | QuantumFoundations §§6.3, 6.4, 8.5 | yes | yes | Fock space, CCR, joint translations |
| 2.1 | UnboundedOperators §4.7 | yes | yes | closed forms (roadmap nested under OperatorTheory) |
| 2.1, 2.2 | SchrodingerOperatorsAndSpectralTypes §2.3 | yes | yes | Kato–Rellich |
| 2.1 | VonNeumannAlgebras Layer 2 | yes | yes | tensors |
| 2.2 | QuantumFoundations §§8.1, 8.5 | yes | yes | momentum, LLP unitary |
| 2.2 | UnboundedOperators §2.5 | yes | yes | joint PVM (roadmap nested under OperatorTheory) |
| 2.3 | QuantumFoundations §8.6 | yes | yes | effective mass in `[0, ∞]` |
| 3.1, 3.4 | StochasticCalculus §1.2 | yes | yes | Wiener measure on `C₀([0,T],V)` |
| 3.2 | StochasticCalculus §§1.2, 1.4, 5.4 | yes | yes | orthogonal invariance; supermartingale bound |
| 3.2 | WienerChaosAndMalliavinCalculus §§4.2, 7.4 | yes | yes | `𝔻¹,²`; Clark–Ocone in `ℝ^d` |
| 4.1 | GeometricTopology §3.1 | yes | yes | `Diff⁺(M)` open and closed |
| 4.1 | BallQuotientsAndComplexHyperbolicLattices §1.6 | yes | yes | `PU(1,1) ≅ PSL(2,ℝ)` |
| 4.1, 4.2 | QuantumFoundations §7.2 | yes | yes | continuous projective actions |
| 4.2 | VonNeumannAlgebras Layers 1 and 4 | yes | yes | |
| 4.3 | VonNeumannAlgebras Layer 2, §11.3 | yes | yes | commutation theorem |
| 4.4 | VonNeumannAlgebras Layer 4 | yes | yes | normal representations |
| 4.5 | Subfactors §§2.5, 2.7 | yes | yes | `E⁻¹`, index; tensor law (new §2.7) |
| 4.5 | VonNeumannAlgebras §§11.2, 11.4 | yes | yes | |
| 4.6 | Subfactors Layer 1, §§2.4, 2.5 | yes | yes | Connes fusion, dimension |
| 4.6 | RelativisticQuantumFieldTheory §4.6 | yes | yes | comparison |
| 4.6 | BraidedFusionAndModularData §0.1 | yes | yes | transparent centre |
| 4.6 | CategoricalOperatorAlgebras §§CA1a, CA2a | yes | yes | C*-tensor categories, conjugates |
| 4.7 | VonNeumannAlgebras Layers 2 and 3 | yes | yes | type I factors |
| 4.10 | BraidedFusionAndModularData §1.2 | yes | yes | nondegeneracy |
| 5.1, 5.3 | VertexOperatorAlgebrasAndTensorCategories Layers 0, 1 | yes | yes | invariant bilinear forms at 1.3 |
| 5.2 | UnboundedOperators §5.1 | yes | yes | cores (roadmap nested under OperatorTheory) |
| 5.3 | UnboundedOperators §5.1 | yes | yes | cores (roadmap nested under OperatorTheory) |
| 5.3 | VonNeumannAlgebras Layer 10 | yes | yes | affiliation |
| 6.1 | QuantumFoundations §6.2 | yes | yes | permutation sectors |
| 6.1 | CompactGroups §§0.1, 2.3 | yes | yes | Haar probability, Schur (roadmap nested under RepresentationTheory) |
| 6.1 | GeometricQuantization §5.2 | yes | yes | `binomial(n+k, n)` |
| 6.2 | QuantumFoundations §3.3 | yes | yes | density operators |
| 6.2 | SegalBargmannSpaceAndCoherentStates §§3.2, 3.3 | yes (open head) | yes | Husimi Example of Layer 3 |
| 6.2 | TimeFrequencyAnalysis §4.4 | yes | yes | comparison |
| 7.1 | SymplecticFieldTheory §0.3 | yes | yes | comparison |
| 7.3 | QuadraticMajoranaHamiltonians Layer 1 | yes | yes | `Fin 4` value at §1.1 |
| QF §8.5 | QuantumFoundations §§6.1, 6.3, 8.1, 8.3; UnboundedOperators §§2.3, 2.5; VonNeumannAlgebras Layer 2, §11.3 | yes | yes | |
| QF §8.6 | QuantumFoundations §8.2; UnboundedOperators §2.5 | yes | yes | |
| Subfactors §2.7 | Subfactors §2.5; VonNeumannAlgebras §§11.2–11.4, 11.6, 11.7 | yes | yes | no prior tensor law of OVWs in §11.4 |
| WCMC §7.4 | §§1.2, 4.2, 5.1–5.3; StochasticCalculus §§3.2, 3.3, 5.4, 6.4 | yes | yes | vector BM, increments independent |

- Source locators checked against the text: the 15 sampled targets and the further locators of 2.1, 2.4, 4.5, 4.7–4.9, 6.2–6.3, 7.2–7.3 and Subfactors §2.7, in 18 sources: Sellke, Brooks, Brooks–Seiringer I and II, Seiringer, Dybalski–Spohn, Bley–Thomas, Gui, CKLW, KLM, Kawahigashi, Lieb–Solovej, Nicola–Riccardi–Tilli, BBS, BCH, BCHS and Hiai. Spohn87 was cited only through others.
- Library declarations opened at the pins (about 30): `TauCeti.Probability.IsBrownian` (requires a probability measure, a.s. continuous paths and a.e.-measurable marginals), `Matrix.pfaffian` (crossing sign over the `LinearOrder`), `SymmetricPower.finrank_eq_choose`, `TauCeti.SU2.isIrreducible_symPower`, `TauCeti.Matrix.isCompact_specialUnitaryGroup`, `VonNeumannAlgebra.spatialTensor` and its two commutation laws, `TauCeti.brownianBridge`, `IsNilpotent.exp`, `MeasureTheory.Measure.tilted`, `MeasureTheory.Lp.fourierTransformₗᵢ`, `TemperedDistribution.MemSobolev`, `MeasureTheory.integral_fun_norm_addHaar`, `CliffordAlgebra.contractLeft`, `ExteriorAlgebra.algebraMapInv`, `ExteriorAlgebra.gradedAlgebra`, `LinearPMap.closure`, `Real.negMulLog` and `fourierCoeff` (deprecated). Tau Ceti has only `FullFockSpace` and C*-conditional expectations, which confirms the docstring's claims.
- Cross-roadmap citations resolved: 45 rows above, covering every needs line of the 24 sections and the four supplier additions. All are found and all state what is used. The supplier additions add no list lines.
- Automatic checks: all passed at this head. I reran the dependency check (`depcheck: 120 roadmaps, 550 edges, 0 problem(s)`) and the section check (`0 finding(s)`, with SegalBargmannSpaceAndCoherentStates read at its open head).
- Elaboration: `lake env lean` on Suggested.lean gives only the five `sorry` warnings. `#check @` of all 15 declarations matches the README statements and generality. One-tactic `simp` probes close none of the three tried theorems. No library duplicate exists at the pins (searched for Berezin, Grassmann, Pekar, Husimi and the Pfaffian–exponential identity).
- Filed text: 21 sections compared (board issue 41469, four layers); departures: none. The μ-index is carried as `corrected: C03`. The filed "Mathlib: Diff₊(S¹) and PSU(1,1)" is cited at GeometricTopology §3.1 and BallQuotientsAndComplexHyperbolicLattices §1.6, where those objects are stated. The filed rule asking `Suggested.lean` to declare every expressible definition yields to the acceptance-test rule and is not a filed statement.
- Ownership: grep across main and the open heads for conformal nets, Möbius nets, complete rationality, μ-index, Pekar, polaron, Fröhlich, Berezin integral, Husimi, Wehrl, strongly local, unitary VOA, Lee–Low–Pines, Grassmann algebra and energy bounds finds no second owner. Mentions elsewhere are scope exclusions or other objects (the time–frequency Berezin transform, which is cited).

Downstream use: the Landau–Pekar formula `α⁻⁴m_eff(α) → m_LP` (Brooks Thm 1.1 with Brooks–Seiringer II Cor. 1.2), 6 clauses: strong-coupling Hamiltonian → 2.1; total momentum → QuantumFoundations §8.5; fibre energy as bottom of the joint spectrum → 2.2, QuantumFoundations §8.6; `m_eff(α)` → 2.3 (exists for large `α` by Dybalski–Spohn Thm 4.2); `φ_Pek` → 1.2 (supplied centred representative, Lieb recorded); `m_LP` → 2.4.

Downstream use: Sellke Thm 1.1 (uniform bound on `E_(P̂_(α,T))‖B_T‖²` and `m_eff ≥ cα⁴(log α)⁻⁶`), 5 clauses: Brownian motion → `TauCeti.Probability.IsBrownian`, StochasticCalculus §1.2; `I_T` → 3.1 `retardedCoulomb`; `P̂_(α,T)` → 3.2 (`MeasureTheory.Measure.tilted`, `integrable_exp_retardedCoulomb`); `σ²` → 3.3; `m_eff` → 3.4 (Sellke's `α` is 3.4's `2α`). Written in Lean against `Suggested.lean`; it elaborates.

Downstream use: Nicola–Riccardi–Tilli Thm 1.2 (equality in Lieb–Solovej iff coherent), 5 clauses: `H_M` → 6.1 `symmetricTensors`; coherent states → 6.1 `coherentVector`; Husimi function → 6.2 `husimi`; Haar probability → a left-invariant probability measure on `Matrix.specialUnitaryGroup`, RepresentationTheory/CompactGroups §0.1; density operator → `ContinuousLinearMap.IsPositive`, `LinearMap.trace`. Written in Lean; it elaborates.

Overlap check: read Subfactors, HartreeFockTheory, QuantumFoundations, ConstructiveQuantumFieldTheory, OperatorAlgebraDynamics and RelativisticQuantumFieldTheory. Nothing is shared. The index of expectations is owned by Subfactors §§2.5 and 2.7, cited; Haag–Kastler nets by RelativisticQuantumFieldTheory §4.2, cited; Fock space and total momentum by QuantumFoundations, cited.

Source independence: 26 passages compared with 15 sources. None is shared beyond forced formulas and definitions; the longest overlap is 6 consecutive words of CKLW's unitarity definition, which can be written one way only. Largest share: CKLW18, 30 of about 155 named citations. Contents compared with CKLW18: independent. Layers 4–5 keep only the order the needs lines force (4.1 → 4.2 → 4.3, 5.1 → 5.2 → 5.3), and Layer 4 interleaves KLM, Kawahigashi and Gui material that CKLW lacks.

Research link: Layers 1–3 give the notions in which Brooks–Seiringer (2024) and Brooks (2026) state the Landau–Pekar formula and Sellke (2024) the almost-quartic bound. Layers 4–5 give those of Kawahigashi–Longo–Müger (2001), Carpi–Kawahigashi–Longo–Weiner (2018) and Gui (2026), Layer 6 those of Nicola–Riccardi–Tilli (2026), and Layer 7 those of Bauerschmidt–Crawford–Helmuth (2024). This rests on the README and those sources, read.

Scope: mainstream mathematics — mathematical physics with theorems: Bley–Thomas, Comm. Math. Phys. 350 (2017); Kawahigashi–Longo–Müger, Comm. Math. Phys. 219 (2001); Carpi–Kawahigashi–Longo–Weiner, Mem. AMS 254 (2018); Nicola–Riccardi–Tilli, Duke 175 (2026); BBS, Springer LNM 2242 (2019). Verified from Sellke's, Gui's and BCH's bibliographies and filed DOIs; no cited author matches the pull request's author.

## Not verifiable

- Spohn 1987 is paywalled (recorded as uncertified); Spohn's theorem was checked only as Dybalski–Spohn and Sellke restate it.
- Lieb–Yamazaki and Kosaki were not opened; 2.1 records the former through Seiringer §1.3, and Subfactors §2.5 cites the latter.
- The journal venues of Lieb–Solovej and BCHS were not confirmed from a text read; neither carries a headline here.

## Source issues

- **Misprint** in BrooksSeiringer24 at §1, the definition of `m` before Theorem 1.1, p. 2: the source says the Pekar potential is `−2(−Δ)^(−1/2)Re φ`; it should be `−2v∗Re φ = −4√π(−Δ)^(−1/2)Re φ`, matching its Hamiltonian and Part I, (1.2); affects a stated result (the constant `m` of (1.1) and Corollary 1.2, read literally).
- **Error** in CKLW18 at Proposition 3.2, (17), p. 17: the source says `‖L_n a‖ ≤ √(c/2)(|n|+1)^(3/2)‖(L₀+1)a‖`; for `0 < c < 2` this fails at `n = 0` (in `L(1/2,0)`, `‖L₀ν‖ = 2‖ν‖ > (3/2)‖ν‖`); it should carry a constant at least `1` at `n = 0`; affects a stated result (Proposition 3.2 and the bounds (18) and (21)).
- **Gap** in Gui26 at §2.1, property (4), p. 9: the source says every `A(I)` of a net satisfying (a)–(e) is a type III factor; the trivial net (`H₀ = ℂ`, `A(I) = ℂ`) satisfies (a)–(e), so the trivial case should be excluded, as CKLW §3.3 (7) does; affects nothing.

## For the human reviewers

- none

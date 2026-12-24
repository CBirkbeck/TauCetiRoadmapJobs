<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44741#issuecomment-8035880276 -->
Review (claude) of 3195b49

Verdict: accepted

**Source independence:** 21 passages compared with 12 sources, none shared beyond formulas and lists of axioms that can be written one way; largest share CKLW18, 28 of about 130 locators; contents compared with CKLW18: independent (its §§3, 5 and 6 feed 4.1–4.3, 4.7–4.10 and 5.1–5.3 many to one, with 4.4–4.6 from other sources, in an order the `*Needs:*` lines of 4.2, 4.3, 4.9, 4.10, 5.2 and 5.3 force).

**Research link:** the layers define the notions in which Brooks–Seiringer 2024 and Brooks 2026 (Landau–Pekar formula), Sellke 2024, Gui 2026, Nicola–Riccardi–Tilli 2026 and Bauerschmidt–Crawford–Helmuth 2024 state their main theorems; rests on the README's Summary and consumers and on the six papers' introductions, which I read.

**Scope:** mainstream mathematics — headline notions are those of Duke Math. J. 173 (2024) and 175 (2026), Publ. Math. IHÉS 140 (2024), Invent. Math. 237 (2024), 244 and 246 (2026), Mem. AMS 254 (2018), Comm. Math. Phys. 219 (2001) and 350 (2017); venues read from the DOIs of the filed text, not from publisher pages.

**Summary.** The package is accepted: no statement, Check or locator that I tested is false, the Lean file elaborates with `sorry` as its only warning, none of its five theorems is padding, and the four supplier additions are sound and correctly placed. Every sampled locator was read in the source and holds, with one slip in where a definition is cited from. There are six small corrections (the form of five `*Needs:*` citations of the added supplier sections, three claims about what the pinned library lacks, one symbol with two meanings, the locator slip, a domain in one addition, an incomplete justification in one Check) and two format notes, none blocking.

There are no findings.

## C01 — Five `*Needs:*` lines cite the added supplier sections by layer and in words, where the section now has an id

A reader of the `*Needs:*` lines of 2.1, 2.2, 2.3, 3.2 and 4.5 (lines 301–304, 349–351, 385–386, 504–506 and 741–743) is sent to "QuantumFoundations Layer 8 (its section on …, which this roadmap adds)", "WienerChaosAndMalliavinCalculus Layer 7 (its section on …, which this roadmap adds)" and "Subfactors Layer 2 (its section on …, which this roadmap adds)". That is the wording of a plan. The units are now written and carry the ids 8.5, 8.6, 7.4 and 2.7, and the same README cites them by those ids everywhere else: in the text of 2.1, 2.2, 2.3, 3.2 and 4.5, in the three `### Dependencies` paragraphs, in the scope section and in the supplier contracts. As the lines stand, the need is recorded as a whole layer (for QuantumFoundations, 8.1–8.4 as well, which 2.3 does not use), and the clause "which this roadmap adds" stops being true the day the supplier has the section.

The smallest change: write `QuantumFoundations §8.5` in the `*Needs:*` lines of 2.1 and 2.2, `QuantumFoundations §8.6` in that of 2.3, `WienerChaosAndMalliavinCalculus §7.4` in that of 3.2 and `Subfactors §2.7` in that of 4.5, each in place of the layer and its parenthesis.

## C02 — Three carriers that the Lean docstring and the Conventions say the pinned libraries lack are in Tau Ceti at the pin

The module docstring of `Suggested.lean` (lines 32–39) and the last sentence of the bullet "Formal statements" of the Conventions (README lines 116–119) explain why the Layer 2 and Layer 4 headlines are not stated: no creation or annihilation operators, no spatial tensor product of von Neumann algebras, no topological group `Diff₊(S¹)`. At the pin Tau Ceti has `VonNeumannAlgebra.spatialTensor` with its factor and `B(K)`-commutation theorems (`TauCeti/Analysis/VonNeumannAlgebra/SpatialTensor.lean`), the topological group structure on self-diffeomorphisms, `Diffeomorph.isTopologicalGroup` (`TauCeti/Geometry/Diffeomorphism/Inversion.lean`), with the circle as a manifold in `TauCeti/KnotTheory/SmoothCircle.lean`, and the full (unsymmetrised) Fock space with bounded creation, annihilation and gauge operators (`TauCeti/Analysis/InnerProductSpace/FullFockSpace/`). A reader who checks the reason finds it wrong and may conclude that the headlines are statable.

They are not, for the reasons that remain true, which I checked by searching the pinned Tau Ceti and Mathlib: there is no symmetric Fock space with the unbounded `a(f)`, `a†(f)` and `dΓ(A)`, and there is no conditional expectation onto a von Neumann subalgebra, no operator-valued weight and no index, so neither the Fröhlich fibres nor the μ-index can be written. The smallest change is to name the missing carriers exactly: in the docstring, "no symmetric Fock space over `L²(ℝ³)` with its unbounded creation and annihilation operators and second quantisation (Tau Ceti has the full Fock space only)" and "no normal conditional expectation onto a von Neumann subalgebra, no operator-valued weight and no index of an expectation, and no projective positive-energy representations of `Diff₊(S¹)`"; and the same two clauses in the Conventions.

## C03 — The symbol `m_eff(α)` denotes one function in 2.3 and another in 3.4

In 2.3 (lines 373–375) `m_eff(α)` is Brooks's name for the energy–momentum effective mass of the strong-coupling form, and the third Check of 2.3 records `α⁻⁴m_eff(α) → m_LP` for it. In 3.4 (line 555) `m_eff(α)` is `1/σ²(α)`, which the recorded theorem there identifies with `M_eff^F(α)`. By the two unit relations of 2.3 these differ: `M_eff^F(β) = 2·m_eff(√2·β)` with the `m_eff` of 2.3. At zero coupling the values are `1` and `1/2`, as the Checks of 2.3 and 3.4 compute. A reader who combines the limit of 2.3 with the definition of 3.4 therefore gets the Landau–Pekar constant wrong by the factor `2·(√2)⁴ = 8`. Everything needed is in the text, but nothing says that the two symbols are different.

The smallest change is one sentence in 3.4 after the definition: "This `m_eff(α)` is `M_eff^F(α)`; in terms of the strong-coupling mass that 2.3 also writes `m_eff`, it is `2·m_eff(√2·α)`." Writing `m_eff^diff(α)` in 3.4 would do as well.

## C04 — The definition of a conformal net is cited from §3.3 of Carpi–Kawahigashi–Longo–Weiner, which states its consequences; the axioms are in §1

In 4.2 (line 635) the definition is cited as "Carpi–Kawahigashi–Longo–Weiner, §3.3". That section opens by saying it describes consequences of the axioms and goes on to properties (1)–(7), tensor products, the split property, strong additivity and the μ-index, all of which the README cites from it correctly. The axioms of a Möbius covariant net and of a conformal net (isotony, locality, covariance, positive energy, vacuum, and diffeomorphism covariance with the condition on `Diff(I′)`) are in §1, printed pp. 4–5 (CKLW18 lines 109–144). A reader who opens §3.3 for the definition does not find it. The definition as the README states it, with uniqueness of the vacuum and `U(g) ∈ A(I)`, is that of Gui, §2.1 (a)–(e), which is cited beside it and which I read.

The smallest change: "Carpi–Kawahigashi–Longo–Weiner, §1 (the axioms) and §3.3 (their consequences)", and "§1" added to that source's locator in the manifest.

## C05 — In the addition to QuantumFoundations on the total momentum, the stated domain contains vectors on which the operator is not defined

The unit defines `P_tot,j` as the closure of `P_j ⊗ 1 + 1 ⊗ dΓ(P_j)` "on the algebraic tensor product of the Schwartz core and the finite-particle vectors". A finite-particle vector need not lie in the domain of `dΓ(P_j)`: a one-particle vector `g ∉ D(P_j)` is one. The intended domain is clear and QuantumFoundations §6.3 already has it: the finite tensor core of `dΓ(P_j)` built on the Schwartz core. The smallest change: "…and the finite-particle vectors with components in the algebraic tensor powers of the Schwartz core (the finite tensor core of §6.3)".

## C06 — The Check of 4.5 on `N ⊗ 1 ⊂ N ⊗ M_n(ℂ)` gives a reason that proves only half of it

The second Check of 4.5 (line 749) says the minimal index is `n²` "by the tensor law at `E₂ = tr`". The tensor law gives `Ind(id ⊗ tr) = n²`, hence minimal index at most `n²`. The equality is true and needs one more line: for a factor `N` every expectation of `N ⊗ M_n(ℂ)` onto `N ⊗ 1` is `id ⊗ ω`, because `E(1 ⊗ m)` commutes with `N ⊗ 1` and so is a scalar, and `Ind(id ⊗ Tr(h·)) = Tr(h⁻¹) ≥ n²` by the first Check. Add that clause.

## N01 — Remarks inside `*Needs:*` lines

The `*Needs:*` lines of 2.1, 4.7, 4.8, 6.2 and 7.1 carry parentheses such as "(for the classical replacement only)" and "(for the last Check only)". The layer's `### Dependencies` paragraph already says this; the parentheses can go there.

## N02 — The docstring's first "not statable" item is not one of the Summary's headlines

The module docstring lists the zero-coupling fibre energies and the unit relations of Layer 2 as not statable. The Summary names no Layer 2 headline, and these are Checks and API of 2.2 and 2.3. The item is harmless; it could be introduced as "the Layer 2 statements" instead of standing beside a headline.

## Verified sound

**Elaboration.** `lake env lean` on `packages/MathematicalQuantumTheoryDictionary/Suggested.lean`, run from the content repository at `98b98df00`: exit 0, five warnings, each "declaration uses `sorry`" (lines 84, 105, 149, 190, 199). No `set_option`, no sorry'd data, `theorem` throughout, a docstring on each of the 15 declarations. I compared the elaborated type of each declaration with its README statement: all binders are carried in the signatures (`[NeZero N]`, the Borel and invariance instances of `integral_husimi`, `hA` of `berezin_exp_pfaffian`); nothing is lost. All 15 Lean names appear in the README and every backticked name the README attributes to the roadmap is declared.

**Headline theorems.** From the Summary: Pekar scaling (`pekarEnergy_scaling`), exponential integrability of the retarded Coulomb interaction (`integrable_exp_retardedCoulomb`), the Husimi integral (`integral_husimi`), the Gaussian and Pfaffian Berezin integrals (`berezin_exp_gaussian`, `berezin_exp_pfaffian`): stated. Stability of complete rationality under tensor products: not statable (no index of an expectation at the pins), named in the docstring (its reason is corrected by C02).

**Padding probe.** Each of the five theorems was tried, on a copy, with `rfl`, `simp`, `infer_instance` and `simp` with every definition of the file unfolded: all fail on all five (`rfl` fails, `simp` leaves goals or makes no progress, no instance). None restates a definition, mirrors a Check or treats a boundary case. No padding.

**Adversarial table** (sampled targets, headlines, additions).

| statement | instances tried | values computed | result |
|---|---|---|---|
| Conventions: `v∗v = \|x\|⁻¹`, `F₁v`, `‖v^Λ‖²` | Riesz constants `c_α = π^(3/2)2^αΓ(α/2)/Γ((3−α)/2)` | `c₁ = 2π²`, `c₂ = 4π`, so `∫\|x−y\|⁻²\|y\|⁻²dy = (2π²)²/(4π)\|x\|⁻¹ = π³\|x\|⁻¹`; `F₁v = 2π²/(π^(3/2)(2π)^(3/2)\|p\|) = (√2π\|p\|)⁻¹`; `∫_(\|p\|≤Λ)(2π²\|p\|²)⁻¹dp = 4πΛ/(2π²) = 2Λ/π` | true |
| 1.1 Pekar scaling and bounds (headline) | `λ = α`; Hardy with constant 4; Gaussian trial state | `𝒫_α(ψ_α) = α²‖∇ψ‖² − α·αD = α²𝒫_1(ψ)`; `D ≤ 2‖∇ψ‖`, `t² − 2αt ≥ −α²`; Gaussian: `‖∇ψ‖² = 3/2`, `D = √(2/π)`, minimum `−(2/π)/6 = −1/(3π) ≈ −0.106 ∈ [−1, 0)` | true |
| 1.2 scaling of the pair | `φ_α = α^(5/2)φ(α·)` against `α²φ(α·)` | `‖φ_α‖² = α⁵α⁻³ = α²`, `‖∇φ_α‖² = α⁴`; wrong power gives `α` and `α³` | true, Check separates |
| 2.1 scaling law | `(κ,ν,γ) = (1,1,√α)`, `λ = α` and `λ = 1/√2` | `α⁻²(α², 1, α^(1/2)√α) = (1, α⁻², α⁻¹)`; `(1/2, 1, 2^(−1/4)√α) = (1/2, 1, √(α/√2))`; interaction factor `λ^(−3/2)λ² = λ^(1/2)` | true |
| 2.1 classical replacement | coherent vector `Ω_φ` | norm `e^(−α²‖φ‖²)Σα^(2n)‖φ‖^(2n)/n! = 1`; `a_α(f)Ω_φ = ⟨f,φ⟩Ω_φ`; expectation `‖∇ψ‖² + ‖φ‖² − 2Re⟨φ, v^Λ∗\|ψ\|²⟩` | true |
| 2.2 fibres | `γ = 0`; conjugation by `e^(ix·P_f)` | `E(p) = min(κ\|p\|², ν)` (sector `n ≥ 1` has infimum `nν`); `−i∇_x ↦ −i∇_x − P_f`, `a(v_x) ↦ a(v)` | true |
| 2.3 effective mass and unit relations | `γ = 0` | `M_eff = 1/(2κ)`: `1/2`, `1/2`, `1`; `min(\|p\|²,1) = min(\|√2p\|²/2, 1)`; `M^std = ½M^F` gives `1/2 = ½·1` | true |
| 2.4 `m_LP` | `φ = v∗\|ψ\|²`; radial `φ` | `‖∇(v∗ρ)‖² = ⟨ρ, 4πρ⟩ = 4π‖ψ‖₄⁴`, so `m_LP = (8π/3)‖ψ‖₄⁴`, the Landau–Pekar value; `(2/3)·4π = 8π/3`; `v∗ = 2√π(−Δ)^(−1/2)` | true |
| 3.1 `I_T` | Lipschitz path; Wiener mean; `B ↦ cB` | integrand `≥ e^(−T)/(L\|t−s\|)`, integral `∞`; `E\|Z\|⁻¹ = √(2/π)`, `E I_T ≤ 2T√(2/π)Γ(1/2) = 2√2T`; factor `1/c` | true |
| 3.2 partition function (headline) | `α = 0`; Bley–Thomas Theorem 2.2 at `θ = 1`, `f = 2αe^(−r)`; Hölder step | `Z = 1`; `αI_T = ∫₀ᵀ∫₀ᵗ f(t−s)\|B_t−B_s\|⁻¹`; exponents `p`, `p/(p−1)` give `p²/(2(p−1))` | true; route as in the source |
| 3.2 Lean statement | `B_t = B_s` on the diagonal; `P` not assumed a probability measure | `a/0 = ⊤` in `ℝ≥0∞` on a null set; `IsBrownian` gives a probability measure and a.e. continuity (`TauCeti/Probability/BrownianMotion/Vector/InnerProduct.lean`) | true |
| 3.3, 3.4 | Brownian motion, `√c·B`, bridge; `α = 0` | `σ² = 1, c, 0`; `min(\|P\|²/2, 1) = \|P\|²/2` for `\|P\| ≤ √2`, `m_eff = 1` | true (see C03) |
| 4.2 conformal net | trivial net; `A ⊕ A` | all axioms hold on `ℂ`; `A ⊕ A` has invariant vectors `(Ω,0)`, `(0,Ω)`: uniqueness fails, the rest holds | definition excludes the wrong model |
| 4.4 representations | vacuum; trivial net | `⋂A(I)′ = (⋁A(I))′ = ℂ1`; representations `λ ↦ λ1` | true |
| 4.5 minimal index | `ℂ ⊂ M_n(ℂ)`, `h = diag(1/5, 4/5)`; Pimsner–Popa constant | `Tr(h⁻¹) = 5 + 5/4 = 25/4 ≥ 4`; `tr(p) = 1/n` on a rank-one projection, so that index is `n`, Kosaki's `n²` | true (see C06) |
| 4.6 statistical dimension | vacuum; automorphism; two localised representatives | `d = 1`; `d = 1`; intertwiner lies in `A(I₀′)′ = A(I₀)`, same index | true |
| 4.9, 4.10 μ-index and tensor products (headline) | trivial net; irreducibility of the tensor inclusion | `μ = 1`; `(A⊗B)(E) ∨ (A⊗B)(E′) ⊇ B(H_A)⊗1, 1⊗B(H_B)`; unique expectations, `Ind(E_A ⊗ E_B) = μ_Aμ_B` | true given the two recorded results |
| 5.1 | Virasoro, `c < 0`; `ℂΩ` | `[L₂, L₋₂] = 4L₀ + c/2`, `‖L₋₂Ω‖² = c/2 < 0`; trivial algebra unitary | true |
| 5.2 smeared operators | `a = Ω`; rotation covariance | `Y(Ω, f) = f̂₀`; `(f_t)^_n = e^(−int)f̂_n` and `e^(itL₀)a_ne^(−itL₀) = e^(−int)a_n` | true |
| 5.3 | `V = ℂΩ`; `V ⊕ V` | trivial net; two invariant vectors, so simplicity is needed | true |
| 6.2 Husimi integral (headline) | `M = 0`; `N = 1`; qubit | `1 = 1/C(N−1, 0)`; `1 = 1/C(M, M)`; `∫\|R₁₁\|² = 1/2 = 1/dim` (no junk from `N + M − 1` since `N ≥ 1`) | true |
| 6.3 Wehrl entropy | qubit; `Φ(t) = t`; maximally mixed | `2∫₀¹(−t log t)dt = 1/2 = M/(M+1)` at `M = 1`; `1/dim`; `Φ(1/dim)` | true |
| 7.3 Berezin integrals (headlines) | one site; two sites; empty index set; odd number of generators; `Fin 4` | `∂_η∂_ξ(ξη) = 1`, `ηξ ↦ −1`; `ξ₁η₂ξ₂η₁ = −ξ₁η₁ξ₂η₂`, coefficient `A₁₁A₂₂ − A₁₂A₂₁`; both sides `1` (`Matrix.pfaffian_of_isEmpty`); both `0` (`Matrix.pfaffian_eq_zero_of_odd_card`); `A₁₂A₃₄ − A₁₃A₂₄ + A₁₄A₂₃` | true |
| Lean `berezin` | order of the derivatives | reversed list product applies `∂_(i₁)` first; value `1` on `θ_(i₁)⋯θ_(i_m)` | agrees with the README |
| Addition QuantumFoundations 8.5 | sign of `Π`; decomposability | `e^(−ix·P_f)` would give `p + 2P_f`; `ΠBΠ⁻¹ ∈ (L^∞ ⊗ 1)′` | true (see C05) |
| Addition QuantumFoundations 8.6 | `‖p‖`, `‖p‖⁴`, `‖p‖ + ‖p‖²`, `‖p‖²(2 + sin(1/‖p‖))`, `P = 0` | `0`, `∞`, `‖p‖/(2(1+‖p‖)) → 0`, quotient in `[1/6, 1/2]`, `E(p) = ∞` off `0` | true |
| Addition WienerChaosAndMalliavinCalculus 7.4 | `F = ‖B_T‖²`; `u_t = B²_(t/2)e₁` | `dT + 2Σ∫B^jdB^j`; `E δ(u)² = T²/4 = E‖u‖²`; `E[Xδ(v)] = E∫(D_tF − E[D_tF\|𝓕_t])·v_t dt = 0` | true |
| Addition Subfactors 2.7 | `h₁ = diag(1/5, 4/5)`, `h₂ = 1/2` | `(25/4)·4 = 25`, a sum would give `41/4` | true |

**Sources: the seeded sample, read at the locators** (15 targets, 12 sources; no locator was flagged by the author as unverified).

- 2.1: Seiringer §1.1 (1.8)–(1.9) (Seiringer21 lines 65–91, `v_x = √(α/π³)\|x−y\|⁻²`), §1.2 (1.11)–(1.13), §1.3 (1.20)–(1.26) and the remark after, §1.4; Brooks–Seiringer Part I (1.1) and after; Brooks (1.2); Dybalski–Spohn (1.1) with `g = (√2π\|k\|)⁻¹` and the opposite sign. All hold.
- 2.2: Brooks (1.14) and the sentence after; Dybalski–Spohn (1.4)–(1.6) and the paragraph after (1.10); Sellke §1 (Gross); Brooks–Seiringer Part II (1.1) and the remark on the threshold `α⁻²`. All hold.
- 2.3: Brooks–Seiringer Part II, the definition before Corollary 1.2, and Corollary 1.2; Brooks (1.6) and Theorem 1.1; Sellke (1.1). All hold.
- 2.4: Brooks–Seiringer Part II, the definition of `m` before Theorem 1.1, with the displayed potential as the README describes it (see Source issues); Part I (1.2); Brooks (1.5) and after (1.9). Hold.
- 3.1, 3.2, 3.3: Sellke (1.2), (1.3) and the sentences after (1.2); Bley–Thomas Theorem 2.2 (lines 255–279), Lemma 4.1 with (4.2), Lemma 4.2, §§4.1–4.2. All hold.
- 4.2: Gui §2.1 (a)–(e) and (1)–(4) (Gui26 lines 345–373); Carpi–Kawahigashi–Longo–Weiner §3.3 (1)–(7); Kawahigashi Definition 3.1. Hold, except the place of the axioms (C04).
- 4.4: Gui §2.1 and (2.1)–(2.4), citing Henriques; Kawahigashi §3.2. Hold.
- 4.6: Kawahigashi §2.4, §2.7, §3.2 and Theorem 3.11 (its third relation is the README's `ε⁻(λ, μ) = ε⁺(μ, λ)*`); Gui §2.1. Hold.
- 4.10: Carpi–Kawahigashi–Longo–Weiner §3.3; Kawahigashi–Longo–Müger Definition 8 and the note after it, Theorem 33, Corollary 37, modular PCT automatic for conformal nets; Kawahigashi §3.4. Hold. I also read Kawahigashi–Longo–Müger §2 for 4.5, 4.7 and 4.9: the index there is defined by the best Pimsner–Popa constant, as the README says, and Proposition 5 (a), (b) is as cited.
- 5.2: Carpi–Kawahigashi–Longo–Weiner (100), (105)–(111), Corollary 6.2 and the sentence after (100) on subalgebras, Proposition 3.2. Hold.
- 5.3: the same, (114), Definition 6.7, Theorems 3.4 and 6.8, and the remark that the representation factors through `Diff₊(S¹)`. Hold.
- 6.2, 6.3: Lieb–Solovej (1), Theorem 2.1, Appendix A; Nicola–Riccardi–Tilli Theorem 1.1, (2.2), (2.3). Hold.
- Beyond the sample, for the Lean headlines of Layer 7: Bauerschmidt–Brydges–Slade Exercise 11.3.3 (ii) (stated there for `A` with positive definite Hermitian part, which part (ii) does not use); Bauerschmidt–Crawford–Helmuth–Swan (2.2), (2.4), (2.5).

**Library declarations opened at the pin.** `TauCeti.Probability.IsBrownian` (`TauCeti/Probability/BrownianMotion/Vector/InnerProduct.lean`), `Matrix.pfaffian` with `pfaffian_of_isEmpty` and `pfaffian_eq_zero_of_odd_card` (`TauCeti/LinearAlgebra/Matrix/Pfaffian/Basic.lean`), the compact group instances on `Matrix.specialUnitaryGroup` (`TauCeti/Topology/Algebra/UnitaryGroup.lean`), `TauCeti.brownianBridge`, `SymmetricPower.finrank_eq_choose`, `isIrreducible_symPower` (`TauCeti/RepresentationTheory/SU2/Irreducible.lean`); Mathlib `Lp.fourierTransformₗᵢ`, `ExteriorAlgebra.algebraMapInv`, `CliffordAlgebra.contractLeft`, `IsNilpotent.exp`, `Real.negMulLog`, `MemSobolev`, `integral_fun_norm_addHaar`, `ExteriorAlgebra.gradedAlgebra`, `taylorWithinEval`, `fourierCoeff`, `LinearPMap.closure`, `IsMulLeftInvariant`, `IsBrownianReal`, `Measure.tilted`. All exist. Duplication by object: no Berezin integral, Husimi function, Wehrl entropy, Pekar functional, polaron measure or conformal net in the pinned Mathlib or Tau Ceti.

**Supplier additions.** QuantumFoundations 8.5 and 8.6 follow 8.4, the last unit of Layer 8 on main, in its form; WienerChaosAndMalliavinCalculus 7.4 follows 7.3 in the form of that layer's units; Subfactors 2.7 follows 2.6. No supplier text names these ids as unused or cites them. Each unit is general (`d ≥ 1`; inclusions of von Neumann algebras with no factor or trace hypothesis), cites no source, and its statement follows from the sections on its needs line by the route it gives. No roadmap on main or open, and neither library, states any of the four (searched by object: the Lee–Low–Pines unitary, the effective mass of a dispersion relation, the Clark–Ocone formula in `ℝ^d`, tensor products of operator-valued weights). The open revision of QuantumFoundations leaves Layer 8 at 8.1–8.4.

**Supplier citations** (roadmaps as on main at `98b98df00`; SegalBargmannSpaceAndCoherentStates at the head of the open pull request that adds it).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | QuantumFoundations §8.2 | yes | yes | `−Δ/(2m)` |
| 1.1 | SchrodingerOperatorsAndSpectralTypes Layers 2 and 4 | yes | yes | §2.1 bottom of the spectrum; Layer 4 `H²`, `H¹` |
| 1.1, 2.4 | PDE Layer 1 | yes | yes | Sobolev classes; heading and opening read |
| 1.1 | RieszPotentialTheory §1.2 | yes | yes | composition formula, `α + β < n` |
| 1.1, 1.2 | CriticalDispersiveScattering §1.2 | yes | yes | exterior Hardy bound, constant `(2/(d−2))² = 4`; diamagnetic inequality |
| 2.1 | QuantumFoundations §§6.3 and 6.4 | yes | yes | `Γ`, `dΓ`, `N`; CCR, `‖a^#(f)ψ‖ ≤ ‖f‖‖(N+1)^(1/2)ψ‖`, antilinearity Check |
| 2.1, 2.2 | QuantumFoundations §8.5 (addition) | addition | yes | joint translations, Lee–Low–Pines unitary |
| 2.1 | UnboundedOperators §4.7 | yes | yes | closed forms and their operators |
| 2.1 | SchrodingerOperatorsAndSpectralTypes §2.3 | yes | yes | Kato–Rellich with a lower bound |
| 2.1, 4.3, 4.7 | VonNeumannAlgebras Layer 2 | yes | yes | tensor products |
| 2.2 | QuantumFoundations §8.1 | yes | yes | momentum, transform adapter, Gaussian Check |
| 2.2 | UnboundedOperators §2.5 | yes | yes | joint projection-valued measure |
| 2.3 | QuantumFoundations §8.6 (addition) | addition | yes | effective mass with values in `[0, ∞]` |
| 3.1, 3.2, 3.4 | StochasticCalculus §1.2 | yes | yes | Wiener measure on `C₀([0,T], V)` |
| 3.2 | StochasticCalculus §1.4 | yes | yes | orthogonal invariance, bridges |
| 3.2 | StochasticCalculus §5.4 | yes | yes | supermartingale expectation bound, Novikov |
| 3.2 | WienerChaosAndMalliavinCalculus §7.4 (addition) | addition | yes | used at `d = 3` |
| 4.1 | GeometricTopology §3.1 | yes | yes | `Diff⁺(M)`, with `Diff⁺(S¹)` in its Checks |
| 4.1 | BallQuotientsAndComplexHyperbolicLattices §1.6 | yes | yes | `PU(1,1) ≅ PSL(2,ℝ)` |
| 4.1, 4.2 | QuantumFoundations §7.2 | yes | yes | projective representations |
| 4.2, 4.4 | VonNeumannAlgebras Layers 1 and 4 | yes | yes | headings and openings read |
| 4.3 | VonNeumannAlgebras §11.3 | yes | yes | `(M⊗̄N)′ = M′⊗̄N′` |
| 4.5 | Subfactors §2.5 | yes | yes | inverse weight without factor or trace hypothesis; both Checks cited are there |
| 4.5 | Subfactors §2.7 (addition) | addition | yes | product law of indices |
| 4.5 | VonNeumannAlgebras §§11.2 and 11.4 | yes | yes | tensor weights; operator-valued weights |
| 4.6 | Subfactors Layer 1, §§2.4 and 2.5 | yes | yes | Connes fusion (§1.2), statistical dimension |
| 4.6 | RelativisticQuantumFieldTheory §4.6 | yes | yes | four-dimensional DHR category, for comparison |
| 4.6, 4.10 | BraidedFusionAndModularData §§0.1 and 1.2 | yes | yes | transparent centre; trivial centre and factorizability |
| 4.6 | CategoricalOperatorAlgebras §§CA1a and CA2a | yes | yes | C*-categories; tensor and duality interfaces |
| 4.7 | VonNeumannAlgebras Layer 3 | yes | yes | type I algebras |
| 5.1, 5.3 | VertexOperatorAlgebrasAndTensorCategories Layers 0 and 1 | yes | yes | conformal vertex operator algebras; contragredients |
| 5.2, 5.3 | UnboundedOperators §5.1 | yes | yes | cores |
| 5.3 | VonNeumannAlgebras Layer 10 | yes | yes | affiliation |
| 6.1 | QuantumFoundations §6.2 | yes | yes | `P₊` and `Symⁿ(H)` |
| 6.1 | CompactGroups §§0.1 and 2.3 | yes | yes | the nested roadmap RepresentationTheory/CompactGroups; Haar probability; Schur's lemma |
| 6.1 | GeometricQuantization §5.2 | yes | yes | `binomial(n+k, n)` |
| 6.2 | QuantumFoundations §3.3 | yes | yes | positive trace-class operators |
| 6.2 | SegalBargmannSpaceAndCoherentStates §§3.2 and 3.3 | yes, open | yes | resolution of the identity with `π⁻¹`; Husimi distribution in the Examples of Layer 3 |
| 6.2 | TimeFrequencyAnalysis §4.4 | yes | yes | Berezin transform, comparison only |
| 7.1 | SymplecticFieldTheory §0.3 | yes | yes | free supercommutative algebra over `ℚ` |
| 7.3 | QuadraticMajoranaHamiltonians Layer 1 | yes | yes | §1.1 Pfaffian, `pfaffian_fin_four` |
| QuantumFoundations 8.5 | QuantumFoundations §§6.1, 6.3, 8.1, 8.3; UnboundedOperators §§2.3, 2.5; VonNeumannAlgebras Layer 2 and §11.3 | yes | yes | `Γ(exp(itA)) = exp(it dΓ(A))` is in §6.3; the commutant argument in §8.3 |
| QuantumFoundations 8.6 | QuantumFoundations §8.2; UnboundedOperators §2.5 | yes | yes | |
| WienerChaosAndMalliavinCalculus 7.4 | its §§1.2, 4.2, 5.1–5.3; StochasticCalculus §§3.2, 3.3, 5.4, 6.4 | yes | yes | §6.4 gives independence of vector increments from the past |
| Subfactors 2.7 | its 2.5; VonNeumannAlgebras §§11.2–11.4 | yes | yes | |

No citation is upward: every roadmap cited is on main, except SegalBargmannSpaceAndCoherentStates, which an open pull request adds as a new folder. No list of ids after a singular opener and no shorthand for another roadmap on any `*Needs:*` line or Dependencies paragraph.

**Dependency check.** `depcheck: 118 roadmaps, 537 edges, 0 problem(s)`. **Section check.** `sections: 0 finding(s) against 98b98df002f7`, with the citations of SegalBargmannSpaceAndCoherentStates read at the head of the pull request that adds it.

**Duplication and ownership.** Searched every roadmap on main and at the open heads for the objects this roadmap owns. The Lee–Low–Pines unitary, the Pekar functional, the Berezin integral and unitary vertex operator algebras occur nowhere else; conformal nets are mentioned once, as out of scope, by AffineLieAlgebraTensorCategories; Husimi functions occur only as the Glauber example of SegalBargmannSpaceAndCoherentStates, which 6.2 cites.

Overlap check: read HartreeFockTheory, QuantumFoundations (main and its open revision), ConstructiveQuantumFieldTheory, QuantumHarmonicOscillator, SegalBargmannSpaceAndCoherentStates, RelativisticQuantumFieldTheory, Subfactors; nothing shared.

**Completeness and form.** Every section has a `*Needs:*` line, every layer its Dependencies; every Check I evaluated is true and separates a named wrong variant. The organisation is the roadmap's own: seven layers by subject, Layers 1–3, 4–5, 6 and 7 independent. No pull-request numbers, dates, machine paths or gaps in the README, the Lean file, the manifest or the four units. `metadata.toml` has `topic = "math.MP"` and no `core` key, as mathematical physics requires. All 17 cited works are in the manifest; Spohn 1987 is recorded as uncertified and cited by its locator.

Downstream use: Landau–Pekar formula `α⁻⁴m_eff(α) → m_LP` (Brooks; the README's consumers), 4 clauses: Fröhlich Hamiltonian → 2.1; fibre energy → 2.2 with QuantumFoundations §8.5; effective mass → 2.3 with QuantumFoundations §8.6; `m_LP` of the field of a minimiser → 2.4 with 1.1–1.2.

Downstream use: Sellke's bound `m_eff(α) ≥ cα⁴/(log α)⁶`, 3 clauses: path measure `P̂_(α,T)` → 3.2; `σ²` → 3.3; `m_eff = 1/σ²` → 3.4, whose last Check gives the change of coupling.

Downstream use: the Lieb–Solovej inequality and its cases of equality, 4 clauses: `Sym^M(ℂ^N)` and coherent vectors → 6.1; density operator → QuantumFoundations §3.3; Husimi function → 6.2; `S_Φ` → 6.3. Written in Lean against the file's own carriers (`husimi`, `coherentVector`, `symmetricTensors`, a concave continuous `Φ` on `[0, 1]`, the coherent state at `R = 1`): it elaborates with no hypothesis beyond those of `integral_husimi`.

Downstream use: strong braiding for completely rational nets of vertex operator algebras (Gui), 4 clauses: conformal net → 4.2; `Rep(A)` braided → 4.6; completely rational → 4.10; net of a strongly local unitary vertex operator algebra → 5.1–5.3. Not writable in Lean at the pins (C02).

Source independence: 21 passages compared with 12 sources, none shared beyond formulas and lists of axioms that can be written one way; largest share CKLW18, 28 of about 130 locators; contents compared with CKLW18: independent (its §§3, 5 and 6 feed 4.1–4.3, 4.7–4.10 and 5.1–5.3 many to one, with 4.4–4.6 from other sources, in an order the `*Needs:*` lines of 4.2, 4.3, 4.9, 4.10, 5.2 and 5.3 force).

Research link: the layers define the notions in which Brooks–Seiringer 2024 and Brooks 2026 (Landau–Pekar formula), Sellke 2024, Gui 2026, Nicola–Riccardi–Tilli 2026 and Bauerschmidt–Crawford–Helmuth 2024 state their main theorems; rests on the README's Summary and consumers and on the six papers' introductions, which I read.

Scope: mainstream mathematics — headline notions are those of Duke Math. J. 173 (2024) and 175 (2026), Publ. Math. IHÉS 140 (2024), Invent. Math. 237 (2024), 244 and 246 (2026), Mem. AMS 254 (2018), Comm. Math. Phys. 219 (2001) and 350 (2017); venues read from the DOIs of the filed text, not from publisher pages.

Filed text: 21 sections compared (the four filed layers of board issue 41469, with the rules and the scope paragraph); departures: none. Every filed definition and Check is carried; the μ-index row is `corrected: C03` of the design round and stands as corrected; the filed "Mathlib: Diff₊(S¹) and PSU(1,1)" follows those objects to GeometricTopology §3.1 and BallQuotientsAndComplexHyperbolicLattices §1.6, where they are; the split-property equivalence, the Husimi Check at `M = 0` and the fibre energy `min(|P|²/2, 1)` are stated precisely where the filed text is informal.

## Not verifiable

- Spohn 1987: not read (recorded as uncertified); 3.4 cites it only through Dybalski–Spohn (1.8) and Sellke §1, which I read.
- The published versions: every source was read in its arXiv version, whose numbering the README says it uses; agreement with the printed numbering was not checked.
- Journal, volume and year of the references: taken from the DOIs given with the filed text; no publisher page was opened.
- The remaining locators of Layers 1 and 7 outside the sample (Bauerschmidt–Crawford–Helmuth (1.11) and after (1.13)) were located by equation number only.

## Source issues

- **Misprint** in BrooksSeiringer24 at §1, the definition of the Pekar functional before Theorem 1.1, printed p. 2: the source gives the potential as minus twice the inverse square root of the Laplacian applied to the real part of the field; it should be minus twice the convolution of `w` with it, which is `2√π` times larger, as in Part I (1.2); affects a stated result.
- **Misprint** in Sellke24 at §1, the displayed Hamiltonian before (1.1), printed p. 1: the source couples the field through `e^(±ikx)/|k|` with coefficient `√α`; for the path measure (1.2) the coupling function should be `(π|k|)⁻¹`, since `∫e^(ikx)|k|⁻²dk = 2π²/|x|`; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3195b49dd42859f37037555d8410810ab3164a6b", "job": "REV-PKG-MathematicalQuantumTheoryDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->

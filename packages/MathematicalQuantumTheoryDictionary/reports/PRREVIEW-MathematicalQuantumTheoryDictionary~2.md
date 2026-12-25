# Review of MathematicalQuantumTheoryDictionary (pull request #8629 at f80640e)
**Verdict:** accepted

**Summary.** Accepted for a human's final approval: there is no finding. The roadmap's own folder is unchanged since the previous review, and a second full pass (every Check recomputed, the fifteen sampled locators read in the sources, every supplier citation resolved, the five Lean targets elaborated and probed) again finds the mathematics sound. There are six small corrections and one format note, none blocking: the four small corrections of the previous review still stand (the Summary's claim about the vocabulary of the papers' theorems, the Wehrl normalisation attributed to Lieb–Solovej, two pointers, one sentence of the description), and two are new (the description names no open prerequisite although 6.2 needs a roadmap that is still a pull request; 4.5 contrasts the Pimsner–Popa index with Kosaki's and never says that they agree where 4.9 and 4.10 use Kawahigashi–Longo–Müger's theorems). Nothing is left for a human to decide.

## C01 — The Summary says the roadmap defines each notion in which the five results are stated, but two of them use notions that neither this roadmap nor any other defines

A reader who comes to state Gui's theorem or the percolation theorem from this dictionary will not find all the vocabulary. The Summary (lines 8–10) says: "This roadmap is a dictionary of that vocabulary: it defines each notion at the generality those theorems use". Gui's Theorem II (§1.2 of the paper) assumes that the unitary intertwining operators of the `V`-modules are energy-bounded and have the strong intertwining property, and the strong braiding of that section's title is a property of the same smeared intertwining operators; 5.2 smears `Y(a, f)` for `a ∈ V` only. Bauerschmidt–Crawford–Helmuth's Theorem 1.1 is a statement about the arboreal gas, the measure (1.1) on spanning forests of a graph, which Layer 7 does not define. A search of the roadmaps on main and of the open ones finds no definition of smeared intertwining operators, strong braiding or the arboreal gas.

This was the first small correction of the previous review, and the text is unchanged. The filed scope stops at the nets and at the Berezin integral, so the smallest repair is wording: say that the dictionary supplies the conformal-net side of Gui's theorem (4.1–4.10, 5.1–5.3) and the Grassmann calculus in which the arboreal gas is analysed (7.1–7.3), and that unitary modules with their smeared intertwining operators, strong braiding and the arboreal gas itself belong to the roadmaps that state those theorems.

## C02 — Section 6.3 cites Lieb–Solovej's (1) for the Wehrl entropy normalised by `dim H_M`, while that formula integrates against normalised Haar measure

A reader who compares the qubit Check (value `1/2`) with the cited formula gets `1/4`. Section 6.3 (lines 1152–1154) defines the Wehrl entropy "with `μ` normalised so that `u_ρ dμ` is a probability measure; for `SU(N)` this is `dim H_M` times `S_Φ`" and cites Lieb–Solovej, §1, (1) and Theorem 2.1, and Nicola–Riccardi–Tilli, Theorem 1.1. Lieb–Solovej's (1) is the integral of `f(|⟨v|Ω_R⟩|²)` against normalised Haar measure, and Nicola–Riccardi–Tilli's (1.1) is stated for the probability Haar measure: both are `S_Φ` itself, without the factor. Raised in the previous review; unchanged.

The normalisation is the filed one and stays. Add a clause: the cited sources state the entropy and the inequality for `S_Φ`, so the qubit value in their normalisation is `∫₀¹(−t log t)dt = 1/4`.

## C03 — Two pointers name a place that does not hold what they cite

Raised in the previous review; unchanged.

- In the Conventions, under "Brownian paths" (line 92), the statement that the integral over `s < t` is half of `I_T` is sent to "3.1, Checks". It is the third API bullet of 3.1 (line 454); write "(3.1)".
- Section 7.1 (lines 1190–1192) says that Bauerschmidt–Crawford–Helmuth–Swan, §2.1, "speak of the degree-zero part". Their §2.1 defines `z_i`, the derivative (2.4) and the integral (2.5) and does not use the term; Bauerschmidt–Brydges–Slade, §11.3.2, does. Cite Bauerschmidt–Brydges–Slade alone for the wording, or give the place in the other paper where the term stands.

## C04 — The description's validation sentence says that nothing outside the folder changes, while the pull request changes three supplier READMEs

The validation paragraph of the description says, in its last sentence, that the diff outside this roadmap's folder has no path, so that a reader takes the pull request to touch one folder only. The head also changes `TauCetiRoadmap/QuantumFoundations/README.md` (43 lines), `TauCetiRoadmap/Subfactors/README.md` (72) and `TauCetiRoadmap/WienerChaosAndMalliavinCalculus/README.md` (37), as the paragraph above that sentence says. The description now names the added sections, which answers half of the previous review's remark; the sentence itself still contradicts the head. Better text: "nothing outside this folder changes except the supplier additions named above".

## C05 — The description names no open prerequisite, but 6.2 needs a roadmap that is still a pull request

A maintainer who reads "No open pull request must merge before this one" (the generated merge-order block) and "The open pull requests that must merge first are in the merge order below" (the prose) will merge this before SegalBargmannSpaceAndCoherentStates, and main then carries a needs line that cites a roadmap it does not have. The needs line of 6.2 (line 1125) cites SegalBargmannSpaceAndCoherentStates §§3.2 and 3.3; that roadmap is not on main and is added by pull request #3282, where both sections and the Husimi Example of Layer 3 are as cited. The previous review's note on this block is otherwise answered: the four roadmaps already on main are no longer listed.

Name SegalBargmannSpaceAndCoherentStates (pull request #3282) as the one open prerequisite, in the prose and in the block.

## C06 — Section 4.5 shows that the Pimsner–Popa index and Kosaki's differ, and 4.9 and 4.10 then record Kawahigashi–Longo–Müger's theorems for the Kosaki μ-index without saying why they transfer

A reader who has just learned from 4.5 (lines 745–748) that Kawahigashi–Longo–Müger's index of `ℂ ⊂ M_n(ℂ)` is `n` where the index of this roadmap is `n²` cannot tell whether Proposition 5 and Theorem 33 of that paper, recorded in 4.9 (lines 887–888) and 4.10 (lines 907–911), are about the μ-index defined here. The contrast is correct: §2 of the paper defines `[M : N]_E = λ⁻¹` with `λ` the best constant in `E(x) ≥ λx`, and for the normalised trace on `M_n(ℂ)` that constant is `1/n`, since `tr(p) = 1/n` on a rank-one projection and `x ≤ Tr(x)·1 = n·tr(x)·1` for `x ≥ 0`. No sentence says that the two indices agree on the inclusions of 4.9.

Add one sentence in 4.5 or 4.9: for an inclusion of infinite factors the best Pimsner–Popa constant of `E` is `Ind(E)⁻¹`, so the two indices agree on the two-interval inclusions of a non-trivial net (type III₁ factors, 4.2), and for the trivial net both are `1`; give the locator of that agreement. I did not open a source for it (the paper refers to Longo's survey for the index), so the locator is the author's to supply. Carpi–Kawahigashi–Longo–Weiner, §3.3, (44), already speak of the index of a type III₁ subfactor and support the independence of `E`.

## N01 — `fourierCoeff` is a deprecated alias at the pinned Mathlib

The needs line of 5.2 (line 1000) and the Mathlib supplier contracts (line 1379) name `fourierCoeff`. At the pin it is a deprecated alias of `AddCircle.fourierCoeff` (`Mathlib/Analysis/Fourier/AddCircle.lean`). Name `AddCircle.fourierCoeff`. Raised in the previous review; unchanged.

## Verified sound

Earlier remarks at this head (the folder has no change since the head the previous review read):

- C01 (Summary, "it defines each notion at the generality those theorems use"): not repaired; kept as C01, with the arboreal gas added.
- C02 (6.3, "for `SU(N)` this is `dim H_M` times `S_Φ` (Lieb–Solovej, §1, (1)…"): not repaired; kept as C02.
- C03 ("(3.1, Checks)"; "which speak of the degree-zero part"): not repaired; kept as C03.
- C04 (description): partly repaired, the added sections are now named; the sentence saying that the diff outside this roadmap's folder has no path stands; kept as C04.
- N01 (`fourierCoeff`): not repaired; kept. N02 (four prerequisites on main listed in the merge-order block): repaired; the block now omits the one open prerequisite (C05).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Pekar functional (sample) | Riesz composition `n = 3`; `F₁v`; Gaussian trial | `π^(3/2)Γ(1/2)³ = π³`, so `v∗v = |x|⁻¹`; `F₁v = (√2π|p|)⁻¹`; `‖v^Λ‖² = 2Λ/π`; trial `−1/(3π) ≈ −0.106` | holds; BS I (1.1)–(1.2), Brooks (1.5), Seiringer (1.15) agree | none |
| 1.2 Pekar minimisers (sample) | `ψ_α = α^(3/2)ψ(αx)`; wrong power `α²φ(αx)`; `φ = iχ` | `v∗|ψ_α|² = α²(v∗|ψ|²)(α·)`; `‖φ_α‖² = α²‖φ‖²`, `‖∇φ_α‖² = α⁴‖∇φ‖²`; wrong power `α`, `α³`; `F_α(iχ) = ‖χ‖² ≥ 0` | holds; BS I "Proof strategy" paragraph restates Lieb | none |
| 2.1 Fröhlich Hamiltonian (sample) | dilation `λ = α`, `λ = 1/√2`; cut-off; coherent vector | `D*v_(x) = λ^(1/2)v_(λx)`; `(1,1,√α) → (α²,1,α)`; `→ (1/2,1,√(α/√2))`; `v^Λ(u/λ) = λ²v^(Λ/λ)(u)`; `⟨N⟩ = α²‖φ‖²` | holds; Seiringer (1.8)–(1.13), §1.3 remark after (1.26) | none |
| 2.2 LLP fibres (sample) | zero coupling; rotation | `n`-phonon sector `≥ nν`, so `E(p) = min(κ|p|², ν)`; `|p − RᵀP_f| = |Rp − P_f|` | holds; Brooks (1.14), DS (1.3)–(1.6), BS II threshold `α⁻²` | none |
| 2.3 effective mass | `E = κ|p|²`; two unit relations | `M = 1/(2κ)`; `E^std(p) = α²E_α(p/α)` gives equal quotients; `E^std(p) = E^F(√2p)` gives `½M^F` | holds | none |
| 2.4 `m_LP` (sample) | `‖∇(v∗ρ)‖²`; kernel of `(−Δ)^(−1/2)`; Gaussian value | `4π‖ψ‖₄⁴`; kernel `(2π²)⁻¹|x|⁻²`, so `v∗ = 2√π(−Δ)^(−1/2)`; `(8π/3)·λ³(2π)^(−3/2) ≈ 0.0100` at `λ = √(2/π)/3` | holds; BS II p. 2 potential is a misprint; Brooks after (1.9) | none |
| 3.1 retarded interaction | Lipschitz path; Wiener mean; pointer | integrand `≥ e^(−T)/(L|t−s|)`: `∞`; `E|Z|⁻¹ = √(2/π)`, `E I_T ≤ 2√(2/π)√π T = 2√2T` | holds | C03 (pointer) |
| 3.2 path measure, route | BT Thm 2.2 at `θ = 1`; Lemma 4.2; regularised kernel | `f(r) = 2αe^(−r)`; `|a| ≤ 2‖h‖_∞/(θ(d−θ)) = ‖h‖_∞`, so `ρ` bounded; `3∫u²(u²+1)^(−5/2)du = 1` | holds | none |
| 3.3 diffusion coefficient | BM; `√c`BM; bridge | `1`; `c`; `0` | holds | none |
| 3.4 effective mass (sample) | Feynman–Kac weight; `α = 0`; unit relation | `(γ²/2)⟨v_x, v_y⟩ = (α/2)|x−y|⁻¹`, DS (2.5), (2.7); `min(|P|²/2, 1)`; `M^F(α) = 2m_eff(√2α)` | holds; Sellke (1.2) is `Q_(2α,T)` | none |
| 4.1 Möb, positive energy (sample) | `f∘r(−t)` and `f∘r(t)` on `zⁿ`; reflection | `L₀ = −n`; `L₀ = n ≥ 0` on Hardy space; `(1, i, −1) ↦ (1, −i, −1)` | holds; Gui §2.1, CKLW §§3.1–3.2 | none |
| 4.2 nets (sample) | Gui (a)–(e); `A ⊕ A` | axioms agree with Gui's; algebra `B(H) ⊕ B(H)`, `(Ω,Ω)` cyclic, invariant space of dimension 2 | holds; CKLW §3.3 (1)–(7) | none |
| 4.4 representations (sample) | vacuum irreducibility | `Diff₊(S¹) = ⟨Diff(I)⟩` (CKLW after Remark 3.1); `XΩ = cΩ`, `Ω` separating for the commutant, `X = c` | holds; Gui (2.1)–(2.4) | none |
| 4.5 minimal index | `ℂ ⊂ M_n`, `h = diag(1/5, 4/5)`; PP constant; corner inclusion | `Tr(h⁻¹) = 25/4 > 4`; `tr(p) = 1/n`, `x ≤ n·tr(x)`, so `λ = 1/n`; `1/t + 1/(1−t)` against `4` | holds | C06 |
| 4.6 Rep category | two localised representatives; trivial net | intertwiner in `A(I₀′)′ = A(I₀)`, images inner conjugate; `H₀ = ℂΩ`, flip symmetric | holds; Kawahigashi §3.2 | none |
| 4.7 split (sample) | trivial net; tensor product | `F = B(ℂ)`; `F_A ⊗̄ F_B` type I; `Tr(q^(L₀)) < ∞`, `q = e^(−β)` | holds; CKLW (42), KLM §2 | none |
| 4.8 strong additivity (sample) | tensor product; triple `(a, p, b)` | join contains `A(I) ⊗ 1`, `1 ⊗ B(I)`; one orbit of triples | holds; CKLW (43); KLM after Definition 8 | none |
| 4.9 μ-index | centres of an irreducible inclusion; trivial net | `Z(A(E′)′) ⊆ A(E′) ⊆ A(E)′` by locality; index `1` | holds | C06 |
| Headline: ⊗ preserves complete rationality, 4.10 (prose) | irreducibility; index law at `h₁ = diag(1/5,4/5)`, `h₂ = 1/2` | join contains `B(H_A) ⊗ 1`, `1 ⊗ B(H_B)`; `(25/4)·4 = 25`, a sum would give `41/4` | holds; not statable at the pins | none |
| 5.1 unitary VOA | `c < 0`; lowest weight `n₀ < 0` | `[L₂, L₋₂] = 4L₀ + c/2`, norm² `c/2 < 0`; `‖L₋₁a‖² = 2n₀‖a‖² < 0` | holds; CKLW (86), Props 5.1, 5.3 | none |
| 5.2 energy bounds (sample) | vacuum modes; CKLW (17) at `c = 1/2`, `n = 0` | `Y(Ω, f) = f̂₀`; `2‖ν‖` against `(3/2)‖ν‖`, the printed constant fails | holds; CKLW (100), (105)–(111), Cor. 6.2 | N01 |
| 5.3 strongly local nets (sample) | homogeneous generators; `V ⊕ V` | Gui §3.3 uses homogeneous vectors, Thm 3.7 gives the same net; two invariant vectors | holds; CKLW (114), Def. 6.7, Thm 6.8 | none |
| 6.1 coherent states | `N = M = 2`; `N = 1`; `M = 0` | rank 2 against rank ≤ 1; `dim = C(M, M) = 1`; `dim = C(N−1, 0) = 1` | holds | none |
| Headline: `integral_husimi` | qubit; `M = 0`; `N = 1`; trace argument | `∫₀¹t dt = 1/2`; `u ≡ 1`; `1`; `Re Tr(P_sym ρ)/dim = 1/dim` | holds; NRT (2.3) | none |
| 6.3 Wehrl entropy (sample) | qubit in two normalisations; NRT Remark 2.1 at `N = 2`, `M = 1` | README `2·(1/4) = 1/2`; LS (1): `1/4`; `∫Φ((1−s)) ds`, uniform law confirmed | definition holds; attribution wrong | C02 |
| 7.1 Grassmann algebras | `N = 4`; odd element | `(ξ₁ξ₂+ξ₃ξ₄)² = 2ξ₁ξ₂ξ₃ξ₄`, cube `0`; `(ξ₁+ξ₂ξ₃ξ₄)² = 0` | holds | C03 (pointer) |
| 7.2 even functions (sample) | `√(1−2ξη)`; inverse; two pairs | `1 − ξη`; `1 + ξη`; degree-4 part `ξ₁η₁ξ₂η₂` | holds; BCH (1.11), BCHS (2.2), BBS §11.3.2 | none |
| Headline: `berezin_exp_gaussian` | 1 site; 2 sites; empty `X`; BBS Ex. 11.3.3 (ii) | `A`; `ξ₁η₂ξ₂η₁ = −ξ₁η₁ξ₂η₂`, so `A₁₁A₂₂ − A₁₂A₂₁`; `1`; `det Aᵀ = det A` | holds | none |
| Headline: `berezin_exp_pfaffian` | `Fin 2`; `Fin 4`; odd card | `A₁₂`; `θ₁θ₃θ₂θ₄ = −`, `θ₁θ₄θ₂θ₃ = +`: `A₁₂A₃₄ − A₁₃A₂₄ + A₁₄A₂₃`; `0 = 0` | holds; crossing sign of Tau Ceti's Pfaffian | none |
| Headline: `pekarEnergy_scaling` | `λ = α`; Hardy at `d = 3`; small `λ` | `α²𝒫₁(ψ)`; `D ≤ 2‖∇ψ‖`, `t² − 2αt ≥ −α²`; negative for `λ < αD/‖∇ψ‖²` | holds | none |
| Headline: `integrable_exp_retardedCoulomb` | measurability; `0/0` | jointly measurable modification from rational times, a.s. continuity; `ofReal(exp) > 0`, so `x/0 = ∞` | holds | none |
| Summary claim on the five results | Gui Thm II; BCH Thm 1.1 | energy-bounded intertwining operators of `V`-modules with the strong intertwining property; arboreal gas on forests: defined nowhere | overstated | C01 |
| QuantumFoundations §8.5 (addition, changed) | sign of `Π`; core Check | `e^(−ix·P_f)` gives `p + 2P_f`; `(p+k)² ≥ k²/2 − p²`, integral `= ∞` | holds | none |
| QuantumFoundations §8.6 (addition) | `c + ‖p‖²/(2m)` | `M_eff = m` | holds; BS II before Cor. 1.2, DS (1.7) | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | QuantumFoundations §8.2 | yes | yes | `−Δ/(2m)` |
| 1.1 | SchrodingerOperatorsAndSpectralTypes Layers 2 and 4 | yes | yes | bottom of the spectrum at §2.1 |
| 1.1 | PDE Layer 1 | yes | yes | function spaces |
| 1.1 | RieszPotentialTheory §1.2 | yes | yes | composition for `α + β < n` |
| 1.1 | CriticalDispersiveScattering §1.2 | yes | yes | exterior Hardy bound, constant `(2/(d−2))²` |
| 1.2 | CriticalDispersiveScattering §1.2 | yes | yes | diamagnetic inequality |
| 2.1 | QuantumFoundations §§6.3, 6.4 and 8.5 | yes | yes | Fock space, CCR, joint translations |
| 2.1 | OperatorTheory/UnboundedOperators §4.7 | yes | yes | closed forms |
| 2.1 | SchrodingerOperatorsAndSpectralTypes §2.3 | yes | yes | Kato–Rellich |
| 2.1 | VonNeumannAlgebras Layer 2 | yes | yes | Hilbert tensor product |
| 2.2 | QuantumFoundations §§8.1 and 8.5 | yes | yes | `F₁`, Lee–Low–Pines unitary |
| 2.2 | OperatorTheory/UnboundedOperators §2.5 | yes | yes | joint spectral measure |
| 2.2 | SchrodingerOperatorsAndSpectralTypes §2.3 | yes | yes | |
| 2.3 | QuantumFoundations §8.6 | yes | yes | effective mass in `[0, ∞]` |
| 2.4 | PDE Layer 1 | yes | yes | |
| 3.1 | StochasticCalculus §1.2 | yes | yes | Wiener measure on `C₀([0,T],V)` |
| 3.2 | StochasticCalculus §§1.2, 1.4 and 5.4 | yes | yes | orthogonal invariance; supermartingale bound |
| 3.2 | WienerChaosAndMalliavinCalculus §§4.2 and 7.4 | yes | yes | `𝔻¹,²`; Clark–Ocone in `ℝ^d` |
| 3.4 | StochasticCalculus §1.2 | yes | yes | |
| 4.1 | GeometricTopology §3.1 | yes | yes | `Diff⁺(M)` |
| 4.1 | BallQuotientsAndComplexHyperbolicLattices §1.6 | yes | yes | `PU(1,1) ≅ PSL(2,ℝ)` |
| 4.1 | QuantumFoundations §7.2 | yes | yes | projective actions |
| 4.2 | VonNeumannAlgebras Layers 1 and 4 | yes | yes | |
| 4.2 | QuantumFoundations §7.2 | yes | yes | |
| 4.3 | VonNeumannAlgebras Layer 2; VonNeumannAlgebras §11.3 | yes | yes | commutation theorem |
| 4.4 | VonNeumannAlgebras Layer 4 | yes | yes | normal representations |
| 4.5 | Subfactors §§2.5 and 2.7 | yes | yes | `E⁻¹` with no trace; tensor law |
| 4.5 | VonNeumannAlgebras §§11.2 and 11.4 | yes | yes | |
| 4.6 | Subfactors Layer 1; Subfactors §§2.4 and 2.5 | yes | yes | Connes fusion at §1.2 |
| 4.6 | RelativisticQuantumFieldTheory §4.6 | yes | yes | comparison |
| 4.6 | BraidedFusionAndModularData §0.1 | yes | yes | transparent centre |
| 4.6 | CategoricalOperatorAlgebras §§CA1a and CA2a | yes | yes | |
| 4.7 | VonNeumannAlgebras Layers 2 and 3 | yes | yes | type I factors |
| 4.10 | BraidedFusionAndModularData §1.2 | yes | yes | factorizability |
| 5.1 | VertexOperatorAlgebrasAndTensorCategories Layers 0 and 1 | yes | yes | invariant forms in Layer 1 |
| 5.2 | OperatorTheory/UnboundedOperators §5.1 | yes | yes | cores |
| 5.3 | VertexOperatorAlgebrasAndTensorCategories Layer 0 | yes | yes | |
| 5.3 | OperatorTheory/UnboundedOperators §5.1 | yes | yes | |
| 5.3 | VonNeumannAlgebras Layer 10 | yes | yes | affiliation |
| 6.1 | QuantumFoundations §6.2 | yes | yes | `P₊` |
| 6.1 | RepresentationTheory/CompactGroups §§0.1 and 2.3 | yes | yes | Haar probability; Schur |
| 6.1 | GeometricQuantization §5.2 | yes | yes | `binomial(n+k, n)` |
| 6.2 | QuantumFoundations §3.3 | yes | yes | positive trace-class operators |
| 6.2 | SegalBargmannSpaceAndCoherentStates §§3.2 and 3.3 | yes, at the head of pull request #3282 | yes | not on main (C05) |
| 6.2 | TimeFrequencyAnalysis §4.4 | yes | yes | comparison |
| 7.1 | SymplecticFieldTheory §0.3 | yes | yes | comparison |
| 7.3 | QuadraticMajoranaHamiltonians Layer 1 | yes | yes | `Fin 4` value at §1.1 |
| QuantumFoundations §8.5 | QuantumFoundations §§6.1, 6.3, 8.1 and 8.3; UnboundedOperators §§2.3, 2.5, 6.2 and 6.3; VonNeumannAlgebras Layers 1 and 2; VonNeumannAlgebras V4.0.Fields | yes | yes | tensor sum and `exp(itS)` at §§6.2–6.3 |
| QuantumFoundations §8.6 | QuantumFoundations §8.2; UnboundedOperators §2.5 | yes | yes | |
| Subfactors §2.7 | Subfactors §2.5; VonNeumannAlgebras §§11.2–11.4, 11.6, 11.7 | yes | yes | |
| WienerChaosAndMalliavinCalculus §7.4 | §§1.2, 4.2, 5.1–5.3; StochasticCalculus §§3.2, 3.3, 5.4 and 6.4 | yes | yes | |

- Source locators checked against the text: the 15 sampled targets and the locators of 2.3, 3.2, 4.3, 4.5, 4.6, 4.9, 4.10, 5.1, 6.1, 6.2 and 7.3, in 15 sources (Sellke, Brooks, Brooks–Seiringer I and II, Seiringer, Dybalski–Spohn, Bley–Thomas, Gui, CKLW, KLM, Kawahigashi, Lieb–Solovej, Nicola–Riccardi–Tilli, BBS, BCH, BCHS); two misplaced (C03), one misattributed (C02).
- Library declarations opened at the pins (24): `TauCeti.Probability.IsBrownian` (a pre-Brownian Gaussian process with a.s. continuous paths, under a probability measure), `Matrix.pfaffian` with `pfaffian_eq_zero_of_odd_card` and `pfaffian_fin_four`, `SymmetricPower.finrank_eq_choose`, `TauCeti.SU2.isIrreducible_symPower`, `TauCeti.brownianBridge`, `VonNeumannAlgebra.spatialTensor` with its two commutation laws, `MeasureTheory.tilted_of_not_integrable`, `IsNilpotent.exp`, `ExteriorAlgebra.algebraMapInv`, `CliffordAlgebra.contractLeft`, `Real.negMulLog`, `AddCircle.fourierCoeff` and its deprecated alias; all exist as named.
- Cross-roadmap citations resolved: the 51 rows above, every needs line of the 24 sections and of the four supplier additions; all found, all state what is used; one is to a roadmap still in a pull request (C05).
- Automatic checks: all passed at this head. Rerun: the dependency check prints `depcheck: 123 roadmaps, 561 edges, 0 problem(s)`; the section check prints `0 finding(s)`, with SegalBargmannSpaceAndCoherentStates read at its open head. No change outside the four folders.
- Elaboration: `Suggested.lean` elaborates with the five `sorry` warnings and nothing else. The 15 elaborated signatures agree with the README statements and their generality; none loses a binder. Each of the five theorems was tried with `rfl`, `simp` over the file's definitions, and `infer_instance`: none closes.
- Filed text: 21 sections compared (board issue 41469, four layers); departures: none. The μ-index is carried as `corrected: C03` of the design round; the Check of 3.4 states `min(|P|²/2, 1)` where the filed text has `P²/2`, and the split "Equivalently" is recorded for nets of factors, both stated precisely and no departure.
- Ownership: a search of main and of the open roadmaps for the Pekar functional, the polaron, conformal nets, complete rationality, the μ-index, the Berezin integral, Grassmann algebras and Wehrl entropies finds no second owner; the other mentions are scope exclusions or citations.
- `metadata.toml` has `topic = "math.MP"` and no `core` key, as a roadmap of mathematical physics should.

Downstream use: the Landau–Pekar formula `α⁻⁴m_eff(α) → m_LP` (Brooks, Theorem 1.1, with Brooks–Seiringer II, Corollary 1.2), 6 clauses: strong-coupling Hamiltonian → 2.1; total momentum → QuantumFoundations §8.5; `E_α(p)` as the bottom of the joint spectrum → 2.2 and QuantumFoundations §8.6; `m_eff(α)` → 2.3; `φ_Pek` → 1.2; `m_LP` → 2.4.

Downstream use: Sellke, Theorem 1.1 (`m_eff(α) ≥ cα⁴(log α)⁻⁶`), 5 clauses: Brownian motion in `ℝ³` → `TauCeti.Probability.IsBrownian`, StochasticCalculus §1.2; `I_T` → 3.1 `retardedCoulomb`; `P̂_(α,T)` → 3.2 (`MeasureTheory.Measure.tilted`, finite by `integrable_exp_retardedCoulomb`); `σ²` → 3.3; `m_eff` → 3.4 (Sellke's `α` is `2α` there).

Downstream use: Nicola–Riccardi–Tilli, Theorem 1.2 (equality in the Lieb–Solovej inequality exactly for coherent states), 5 clauses: `H_M` → 6.1 `symmetricTensors`; coherent states → 6.1 `coherentVector`; Husimi function → 6.2 `husimi`; Haar probability → RepresentationTheory/CompactGroups §0.1; `S_Φ` for strictly convex `Φ` → 6.3.

Overlap check: read Subfactors, QuantumFoundations, RelativisticQuantumFieldTheory, HartreeFockTheory, ConstructiveQuantumFieldTheory, OperatorAlgebraDynamics; nothing shared. The index of an expectation is Subfactors' (§§2.5, 2.7, cited), Fock space, total momentum and effective mass are QuantumFoundations' (cited), Haag–Kastler nets are RelativisticQuantumFieldTheory's (§4.2, cited for comparison).

Source independence: 22 passages compared with 13 sources, none shared beyond formulas, standard names and definitions that can be written in one way; largest share CKLW18, 30 of about 147 named citations; contents compared with CKLW18: independent (Layer 4 interleaves its §§3.1–3.3 with representations, the minimal index and the representation category, which it does not treat, and the orders 4.1 → 4.2 → 4.3 and 5.1 → 5.2 → 5.3 are forced by the needs lines).

Research link: Layers 1–3 hold the notions in which Brooks–Seiringer (2024) and Brooks (2026) state the Landau–Pekar formula and Sellke (2024) the almost-quartic bound; Layers 4–5 those of Kawahigashi–Longo–Müger (2001), Carpi–Kawahigashi–Longo–Weiner (2018) and Gui (2026); Layer 6 those of Nicola–Riccardi–Tilli (2026); Layer 7 those of Bauerschmidt–Crawford–Helmuth (2024). From the README and those sources, read.

Scope: mainstream mathematics — mathematical physics with theorems: Brooks–Seiringer, Comm. Math. Phys. 404 (2023) and Publ. Math. IHÉS (2024); Bley–Thomas, Comm. Math. Phys. 350 (2017); Kawahigashi–Longo–Müger, Comm. Math. Phys. 219 (2001); Carpi–Kawahigashi–Longo–Weiner, Mem. AMS 254 (2018); venues read in Brooks's, Gui's and Sellke's bibliographies; no cited author is the pull request's author.

## Not verifiable

- Spohn 1987 is cited by its locator only (not readable); Spohn's theorem was checked as Dybalski–Spohn, §1, (1.8), and Sellke, §1, restate it.
- Lieb–Yamazaki and Kosaki were not opened; 2.1 records the former through Seiringer, §1.3, and Subfactors §2.5 cites the latter.
- The agreement of the Pimsner–Popa and Kosaki indices on inclusions of infinite factors (C06) was not read in a source.
- The journal venues of Lieb–Solovej, Nicola–Riccardi–Tilli, Sellke, Gui and Bauerschmidt–Crawford–Helmuth were taken from the README and the filed DOIs, not from a text read.

## Source issues

- **Misprint** in BrooksSeiringer24 at §1, the definition of `m` before Theorem 1.1, p. 2: the source says the Pekar potential is `−2(−Δ)^(−1/2)Re φ`; it should be `−2w∗Re φ = −4√π(−Δ)^(−1/2)Re φ`, as its Hamiltonian and Part I, (1.2), require; affects a stated result.
- **Error** in CKLW18 at Proposition 3.2, (17), p. 17: the source says `‖L_n a‖ ≤ √(c/2)(|n|+1)^(3/2)‖(L₀+1)a‖` for every `c ≥ 0`; it should have a constant at least `1` at `n = 0`, since in `L(1/2, 0)` the conformal vector gives `2 > 3/2`; affects a stated result.
- **Gap** in Gui26 at §2.1, property (4), p. 9: the source says every `A(I)` of a net satisfying (a)–(e) is a type III factor; it should exclude the trivial net on `ℂ`, which satisfies (a)–(e), as CKLW §3.3 (7) does; affects nothing.

## For the human reviewers

- none

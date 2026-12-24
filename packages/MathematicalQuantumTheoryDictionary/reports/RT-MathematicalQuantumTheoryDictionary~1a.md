<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44741#issuecomment-8037395670 -->
Red team round 1 pass a (claude) of 3195b49

Verdict: needs_changes

**Source independence:** 9 passages compared with 8 sources (Gui §2.1 (a)–(e) with 4.2; CKLW (42)–(44) with 4.7–4.9; CKLW §5.1 with 5.1; CKLW (100)–(111) with 5.2; Brooks–Seiringer Part I (1.1)–(1.2) with 1.1; Seiringer §1.3 with 2.1; Bley–Thomas Lemma 4.1 with the route of 3.2; Nicola–Riccardi–Tilli §2 with 6.1–6.2; Bauerschmidt–Crawford–Helmuth–Swan §2.1 with 7.3), none shared beyond formulas and standard names; largest share CKLW18, 28 of about 132 locators; contents compared with CKLW18 (its §§3.1–3.3, 5.1, 6 against 4.1–4.3, 5.1–5.3): independent, Layer 4 takes 4.4–4.10 from other sources and the order 5.1 → 5.2 → 5.3 is forced by the needs lines of 5.2 and 5.3.

**Research link:** the definitions are those in which Brooks–Seiringer (2024) and Brooks (2026) state the Landau–Pekar formula, Sellke (2024) his effective-mass bound, Gui (2026) strong braiding, Nicola–Riccardi–Tilli (2026) equality in the Lieb–Solovej inequality, and Bauerschmidt–Crawford–Helmuth (2024) the arboreal-gas transition; README Summary and the sources' introductions, which I read.

**Scope:** mainstream mathematics — mathematical physics with theorems. Headline sources: Duke Math. J. 173 (2024), 175 (2026); Publ. Math. IHÉS 140 (2024); Invent. Math. 237 (2024), 244, 246 (2026); Comm. Math. Phys. 350 (2017). Venues from the manifest and filed DOIs; texts read on arXiv; publishers' pages not opened.

1. **F01** (P2) The second Check of 5.2 asserts `‖L_n a‖ ≤ √(c/2)(|n| + 1)^(3/2)‖(L₀ + 1)a‖` for all `n`, which is false at `n = 0` whenever `0 < c < 2`

   An implementer who formalises this Check as written proves a false statement, and the unitary
   Virasoro algebras of the layer's own Examples are the counterexamples. At `n = 0` the inequality
   reads `h ≤ √(c/2)(h + 1)` on a vector of weight `h`, which fails as soon as `h > √(c/2)/(1 − √(c/2))`.
   Instance: `V = L(1/2, 0)`, `a = ν = L₋₂Ω` (nonzero, `‖ν‖² = c/2 = 1/4`), `n = 0`: the left side is
   `‖L₀ν‖ = 2‖ν‖`, the right side is `(1/2)·1·3‖ν‖ = (3/2)‖ν‖`. The Check (README line 974–976) takes
   the inequality from Carpi–Kawahigashi–Longo–Weiner, Proposition 3.2, (17), which prints it for all
   `n ∈ ℤ` and all `c ≥ 0` (CKLW18 lines 625–633); the slip is the source's and was copied. The
   constant must be at least `sup_h h/(h + 1) = 1` at `n = 0`. What the Check is for, that the
   conformal vector satisfies energy bounds with `s = 2`, `k = 1`, does not depend on the value of the
   constant. Smallest repair: "The conformal vector `ν ∈ V₂` has `ν_n = L_n` and satisfies energy
   bounds with `s = 2`, `k = 1` and a constant `M` depending on `c` (the Goodman–Wallach estimate,
   Carpi–Kawahigashi–Longo–Weiner, Proposition 3.2, whose printed constant `√(c/2)` is too small at
   `n = 0` when `c < 2`: in `L(1/2, 0)`, `‖L₀ν‖ = 2‖ν‖ > (3/2)‖ν‖`; at `n = 0` the bound holds with
   constant `1`)." On the refuting instance the repaired sentence asserts `2‖ν‖ ≤ 1·3‖ν‖`, which
   holds. I did not verify the printed constant for `n ≠ 0`, so the repair does not assert it.

**Summary.** One finding: a Check of 5.2 states, as the source prints it, an inequality that is
false for central charge below 2. Three small corrections and three format notes, none blocking.
Everything else that was computed, opened in a source or opened at the pins held, across the 15
declarations, the 24 sections and the 4 supplier units.

Source independence: 9 passages compared with 8 sources (Gui §2.1 (a)–(e) with 4.2; CKLW (42)–(44) with 4.7–4.9; CKLW §5.1 with 5.1; CKLW (100)–(111) with 5.2; Brooks–Seiringer Part I (1.1)–(1.2) with 1.1; Seiringer §1.3 with 2.1; Bley–Thomas Lemma 4.1 with the route of 3.2; Nicola–Riccardi–Tilli §2 with 6.1–6.2; Bauerschmidt–Crawford–Helmuth–Swan §2.1 with 7.3), none shared beyond formulas and standard names; largest share CKLW18, 28 of about 132 locators; contents compared with CKLW18 (its §§3.1–3.3, 5.1, 6 against 4.1–4.3, 5.1–5.3): independent, Layer 4 takes 4.4–4.10 from other sources and the order 5.1 → 5.2 → 5.3 is forced by the needs lines of 5.2 and 5.3.

Research link: the definitions are those in which Brooks–Seiringer (2024) and Brooks (2026) state the Landau–Pekar formula, Sellke (2024) his effective-mass bound, Gui (2026) strong braiding, Nicola–Riccardi–Tilli (2026) equality in the Lieb–Solovej inequality, and Bauerschmidt–Crawford–Helmuth (2024) the arboreal-gas transition; README Summary and the sources' introductions, which I read.

Scope: mainstream mathematics — mathematical physics with theorems. Headline sources: Duke Math. J. 173 (2024), 175 (2026); Publ. Math. IHÉS 140 (2024); Invent. Math. 237 (2024), 244, 246 (2026); Comm. Math. Phys. 350 (2017). Venues from the manifest and filed DOIs; texts read on arXiv; publishers' pages not opened.

## C01 — The module docstring and the Conventions name three carriers as missing from the pinned libraries that the pinned Tau Ceti has

The docstring of `Suggested.lean` (lines 36–39) says there is "no topological group `Diff₊(S¹)`",
"no spatial tensor product of von Neumann algebras" and "no conditional expectation onto a von
Neumann subalgebra", and the Conventions bullet on formal statements (README lines 116–119) says
neither library has spatial tensor products or conditional expectations. At the pin:
`VonNeumannAlgebra.spatialTensor` with its commutation and factoriality theorems
(`TauCeti/Analysis/VonNeumannAlgebra/SpatialTensor.lean`); `Diffeomorph.isTopologicalGroup`, the
topological group of self-diffeomorphisms of a compact Hausdorff manifold
(`TauCeti/Geometry/Diffeomorphism/Inversion.lean`), which GeometricTopology §3.1 itself names;
`TauCeti.CStarConditionalExpectation` (`TauCeti/Analysis/CStarAlgebra/ConditionalExpectation/Basic.lean`).
The docstring's "no creation or annihilation operators" is likewise true only of the symmetric
Fock space: `TauCeti/Analysis/InnerProductSpace/FullFockSpace` has them on the full one.

The conclusion stands: I found no index of a conditional expectation, no operator-valued weight,
no orientation-preserving subgroup with projective unitary representations and no symmetric Fock
space at the pins, so the two headline theorems remain not statable without long encodings. Say
that instead: the Layer 4 headline lacks the index of a normal conditional expectation (operator-valued
weights) and the projective positive-energy representations of `Diff₊(S¹)`; the Layer 2 one lacks
the symmetric Fock space with second quantisation. The supplier contracts "From Tau Ceti" would
then also name `VonNeumannAlgebra.spatialTensor` as the realisation of `⊗̄` in 4.3.

## C02 — The route of 3.2 applies the Clark–Ocone formula to `αI_T` without the step that puts `I_T` in its domain

WienerChaosAndMalliavinCalculus §7.4 is stated for `F ∈ 𝔻¹,²`, and the supplier contract says it is
"used at `d = 3` for `F = αI_T`", but nothing in 3.2 says why `I_T ∈ 𝔻¹,²`; the formal derivative
has the pointwise size `|B_t − B_s|⁻²`, whose second moment is infinite in `ℝ³`, so the membership
is not read off. Bley–Thomas treat exactly this point by mollification (their Appendix A.1,
BleyThomas17 lines 1528–1555: the action is in the domain when `θ < d/2`, here `1 < 3/2`, as an
`L²` limit of mollified actions). One sentence in the route closes it, in either form: apply §7.4
to `I_T^ε`, the interaction with the bounded kernel `(|x|² + ε²)^(−1/2)`, obtain the bound of Lemma
4.1 uniformly in `ε`, and let `ε ↓ 0` by monotone convergence (`I_T^ε ↑ I_T`); or prove
`I_T ∈ 𝔻¹,²` by the closedness of `D` (WienerChaosAndMalliavinCalculus §4.2, to be added to the
needs line in that case).

## C03 — The statistical dimension of 4.6 is defined through two results the section records, although the Conventions say no definition assumes a recorded theorem

The Conventions (line 121–122) say "Recorded" marks a theorem "that no definition here assumes".
In 4.6 (lines 757–765) the localised endomorphism `ρ = π_(I₀)` maps `A(I₀)` into itself "by Haag
duality and additivity", both recorded in 4.2, and `d(π)` is then the minimal index of
`ρ(A(I₀)) ⊆ A(I₀)`; the existence of a localised representative is a third recorded input. As 4.9
does for the μ-index, say when the definition applies: "when `ρ(A(I₀)) ⊆ A(I₀)`, which the recorded
Haag duality and additivity give for every conformal net, `d(π)` is …"; or qualify the sentence of
the Conventions.

## N01 — The needs lines of 2.1, 2.2, 2.3, 3.2 and 4.5 cite the four added sections by layer and the words "which this roadmap adds", while the text, the Dependencies paragraphs and the supplier contracts cite them as QuantumFoundations §§8.5 and 8.6, WienerChaosAndMalliavinCalculus §7.4 and Subfactors §2.7; once the units stand in the suppliers the needs lines should carry the same ids, and "which this roadmap adds" describes the change, not the mathematics.

## N02 — In 3.4 (line 555) `m_eff(α) = 1/σ²(α) ∈ (0, ∞]` presupposes `σ²(α) < ∞`; write `[0, ∞]`, or record that Gaussian domination gives `σ² ≤ 1` (Sellke, §1).

## N03 — `integral_husimi` holds without `hρ`: with `Q = ∫|e_R⟩⟨e_R|dμ = P/dim` and `Pρ = ρ` from `hsym`, `∫u_ρ = Re Tr(ρQ) = Re Tr(ρ)/dim = 1/dim`. The hypothesis matches the README's "density operator", so it may stay; a clause in the docstring saying positivity is not used would spare an implementer the search.

## Supplier citations of the sections

All 24 sections are new. Each row was opened on main (SegalBargmannSpaceAndCoherentStates at the
head of the open pull request that adds it). The last five rows are the citations of other
roadmaps on the needs lines of the four units the package adds to its suppliers, named by the id
each unit carries there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | QuantumFoundations §8.2 | yes | yes | `−Δ/(2m)` on `L²(ℝⁿ)` |
| 1.1 | SchrodingerOperatorsAndSpectralTypes Layers 2 and 4 | yes | yes | bottom of the spectrum (§2.1); `−Δ` and its form domain |
| 1.1 | PDE Layer 1 | yes | yes | Sobolev classes |
| 1.1 | RieszPotentialTheory §1.2 | yes | yes | composition formula; `A(3,2)/A(3,1)² = π/π⁻² = π³` |
| 1.1, 1.2 | CriticalDispersiveScattering §1.2 | yes | yes | exterior Hardy bound, constant `(2/(d−2))² = 4` at `d = 3`; diamagnetic inequality |
| 2.1 | QuantumFoundations §§6.3 and 6.4 | yes | yes | `Γ`, `dΓ`, `N`; `a`, `a†`, CCR, domain bound, antilinearity Check |
| 2.1, 2.2 | QuantumFoundations §8.5 (added) | unit in the package | yes | reviewed below |
| 2.1 | UnboundedOperators §4.7 | yes | yes | closed forms and their operators |
| 2.1 | SchrodingerOperatorsAndSpectralTypes §2.3 | yes | yes | Kato–Rellich with lower bound |
| 2.1 | VonNeumannAlgebras Layer 2 | yes | yes | Hilbert tensor products |
| 2.2 | QuantumFoundations §8.1 | yes | yes | momentum and the transform `F₁` |
| 2.2 | UnboundedOperators §2.5 | yes | yes | joint spectral measure |
| 2.3 | QuantumFoundations §8.6 (added) | unit in the package | yes | reviewed below |
| 2.4 | PDE Layer 1 | yes | yes | `H¹` |
| 3.1, 3.2, 3.4 | StochasticCalculus §1.2 | yes | yes | Wiener laws on `C₀([0,T], V)`, vector Brownian motion |
| 3.2 | StochasticCalculus §§1.4 and 5.4 | yes | yes | orthogonal invariance; supermartingale expectation bound, Novikov |
| 3.2 | WienerChaosAndMalliavinCalculus §7.4 (added) | unit in the package | yes, for `F ∈ 𝔻¹,²` | C02 |
| 4.1 | GeometricTopology §3.1 | yes | yes | topological group `Diff(M)` and `Diff⁺(M)` |
| 4.1 | BallQuotientsAndComplexHyperbolicLattices §1.6 | yes | yes | `PU(1,1) ≅ PSL(2,ℝ)` |
| 4.1, 4.2 | QuantumFoundations §7.2 | yes | yes | continuous homomorphisms into the projective unitary group |
| 4.2, 4.4 | VonNeumannAlgebras Layers 1 and 4 | yes | yes | |
| 4.3 | VonNeumannAlgebras Layer 2 and §11.3 | yes | yes | `commutant_spatialTensor` |
| 4.5 | Subfactors §2.5 | yes | yes | `E⁻¹` for any inclusion; minimal index under the II₁ convention; the `25/4` Check |
| 4.5 | Subfactors §2.7 (added) | unit in the package | yes | reviewed below |
| 4.5 | VonNeumannAlgebras §§11.2 and 11.4 | yes | yes | |
| 4.6 | Subfactors Layer 1 and §§2.4 and 2.5 | yes | yes | |
| 4.6 | RelativisticQuantumFieldTheory §4.6 | yes | yes (comparison) | four-dimensional DHR category |
| 4.6 | BraidedFusionAndModularData §0.1 | yes | yes | transparent centre |
| 4.6 | CategoricalOperatorAlgebras §§CA1a and CA2a | yes | yes | |
| 4.7 | VonNeumannAlgebras Layers 2 and 3 | yes | yes | |
| 4.10 | BraidedFusionAndModularData §1.2 | yes | yes (recorded statement) | |
| 5.1, 5.3 | VertexOperatorAlgebrasAndTensorCategories Layers 0 and 1 | yes | yes | conformal VOAs; contragredients |
| 5.2, 5.3 | UnboundedOperators §5.1 | yes | yes | cores |
| 5.3 | VonNeumannAlgebras Layer 10 | yes | yes | affiliation |
| 6.1 | QuantumFoundations §6.2 | yes | yes | `P₊`, `Symⁿ(H)` |
| 6.1 | CompactGroups §0.1 | yes | yes | the roadmap in the family folder `RepresentationTheory/CompactGroups`; Haar measure |
| 6.1 | CompactGroups §2.3 | yes | yes | same roadmap; Schur's lemma |
| 6.1 | GeometricQuantization §5.2 | yes | yes | `binomial(n+k, n)` |
| 6.2 | QuantumFoundations §3.3 | yes | yes | positive trace-class operators of trace 1 |
| 6.2 | SegalBargmannSpaceAndCoherentStates §§3.2 and 3.3 | yes (open head) | yes | Husimi Example with `π⁻¹` |
| 6.2 | TimeFrequencyAnalysis §4.4 | yes | yes (comparison) | |
| 7.1 | SymplecticFieldTheory §0.3 | yes | yes (Check) | over `ℚ` |
| 7.3 | QuadraticMajoranaHamiltonians Layer 1 | yes | yes | §1.1's `pfaffian`, the same as Tau Ceti's |
| 8.5 | UnboundedOperators §§2.3 and 2.5 | yes | yes | the added unit QuantumFoundations §8.5: strong commutation by commuting Stone groups (§2.3, condition (iii)); joint projection-valued measure of a finite strongly commuting family (§2.5) |
| 8.5 | VonNeumannAlgebras Layer 2 and VonNeumannAlgebras §11.3 | yes | yes | the added unit QuantumFoundations §8.5: Hilbert tensor products and the multiplication algebra as a maximal abelian algebra (Layer 2); `(M ⊗̄ N)′ = M′ ⊗̄ N′` (§11.3), which gives `(L^∞ ⊗ 1)′ = L^∞ ⊗̄ B(F)` |
| 8.6 | UnboundedOperators §2.5 | yes | yes | the added unit QuantumFoundations §8.6: the joint measure of `(P_1, …, P_d, H)`, `d + 1` pairwise strongly commuting self-adjoint operators, whose support is the joint spectrum |
| 7.4 | StochasticCalculus §§3.2, 3.3, 5.4 and 6.4 | yes | yes | the added unit WienerChaosAndMalliavinCalculus §7.4: Itô isometry (§§3.2, 3.3); Doléans exponential (§5.4); vector Brownian motion with increments independent of the earlier coordinate paths (§6.4) |
| 2.7 | VonNeumannAlgebras §§11.2–11.4 | yes | yes | the added unit Subfactors §2.7: `σ_t^(φ⊗ψ) = σ_t^φ ⊗ σ_t^ψ` (§11.2); tensor commutation theorem (§11.3); operator-valued weights and spatial derivatives (§11.4) |

The four added units, read as part of the package. QuantumFoundations §8.5: the conjugation
`e^(ix·P_f)(−i∇_x)e^(−ix·P_f) = −i∇_x − P_f` and `P_tot ↦ −i∇_x ↦ p` recomputed; the wrong sign
gives `p + 2P_f` as its Check says; rests on §§6.1, 6.3, 8.1, 8.3, which exist. §8.6: the four
profile Checks recomputed (`‖p‖` gives 0, `‖p‖⁴` gives ∞, `‖p‖ + ‖p‖²` gives quotient
`‖p‖/(2(1+‖p‖)) → 0`, the oscillating profile gives values between 1/6 and 1/2).
WienerChaosAndMalliavinCalculus §7.4: the `d = 2` Check `∫₀ᵀ t/2 dt = T²/4` and the Itô formula
for `‖B_T‖²` recomputed; the orthogonality argument uses only §§1.2, 5.1 and StochasticCalculus
§5.4. Subfactors §2.7: `Tr(h₁⁻¹)Tr(h₂⁻¹) = (25/4)·4 = 25` against the sum `41/4` recomputed. Each
is general, stands at the end of its layer after the last unit there (8.4, 7.3, 2.6), is stated
nowhere else (search of main and the open heads), and carries no gap and no record line.

## Adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, `F₁v` and `‖v^Λ‖²` | `n = 3`, `a = 2` in the Riesz transform formula | `π^(−3/2)·√(π/2)/|p| = (√2π|p|)⁻¹`; `4πΛ/(2π²) = 2Λ/π` | holds | none |
| Conventions, `v∗v = |x|⁻¹`, `v∗ = 2√π(−Δ)^(−1/2)` | Fourier side | `(2π)^(3/2)/(2π²p²) = √(2/π)/p²`; `(2π)^(3/2)/(√2π) = 2√π` | holds | none |
| 1.1 lower bound | `t = ‖∇ψ‖` | `t² − 2αt ≥ −α²` | holds | none |
| 1.1 Gaussian trial | `ψ = π^(−3/4)e^(−|x|²/2)` | `3/2`; `√(2/π)`; `−(2/π)/6 = −1/(3π)` | holds | none |
| 1.2 dilated field | `α = 4` | `α²·√α = α^(5/2)`: `32φ(4x)`; `‖φ_α‖² = α⁵·α⁻³ = α²`; `‖∇φ_α‖² = α⁴` | holds | none |
| `pekarEnergy_scaling` | `α = 1`; junk at infinite kinetic energy | identity; excluded by `kineticEnergy ψ ≠ ⊤`, where `D ≤ 2‖∇ψ‖ < ∞` | true as typed | none |
| 2.1 scaling law | `λ = α` on `α⁻²H_α`; `λ = 1/√2` on `H_α` | `(λ²α⁻², α⁻², λ^(1/2)α^(−3/2)) = (1, α⁻², α⁻¹)`; `(1/2, 1, √(α/√2))` | holds | none |
| 2.1 Feynman form against Dybalski–Spohn | their coupling function | `(√2π|k|)⁻¹ = F₁v`; sign opposite | agrees | none |
| 2.2 zero coupling | `n`-phonon sectors | `κ|p|²`; `≥ nν`, infimum `ν` | `min(κ|p|², ν)` | none |
| 2.3 unit relations | zero coupling | `1/(2κ)`: `1/2`, `1/2`, `1`; `1/2 = ½·1` | holds | none |
| 2.4 fourth Check | `−Δ(|·|⁻¹∗ρ) = 4πρ` | `(2/3)·α·4π‖ψ‖₄⁴` | holds | none |
| 3.1 mean | chi law, 3 degrees | `√(2/π)`; `2·√(2/π)·Γ(1/2)·T = 2√2T` | holds | none |
| `retardedCoulomb` | diagonal `s = t`; constant path | `c/0 = ∞` on a null set; `∞` everywhere | as README | none |
| 3.2 tilt and Bley–Thomas | `f(r) = 2αe^(−r)`, `θ = 1`, `d = 3` | `αI_T = ∫₀ᵀ∫₀ᵗ f(t−s)|B_t−B_s|⁻¹` | Theorem 2.2 applies | C02 |
| `integrable_exp_retardedCoulomb` | measurability of `ω ↦ I_T` | a.e.-measurable marginals and a.s. continuity give an a.e.-measurable path map | true as typed | none |
| 3.4 pairing | Feynman–Kac for `γ = √α` | `γ²∫∫_(s<t) = (α/2)I_T`; Dybalski–Spohn (2.5) has `½α∫∫` | agrees | N02 |
| 4.1 | `r(π)`; `z ↦ z̄` on `(1, i, −1)` | lower half-circle; `(1, −i, −1)` | holds | none |
| 4.2 direct-sum Check | `A ⊕ A` | invariant vectors span dimension 2; `(Ω,Ω)/√2` cyclic for `B(H₀) ⊕ B(H₀)` | holds | none |
| 4.5 | `ℂ ⊂ M_n`; `h = diag(1/5, 4/5)`; Pimsner–Popa | `n²`; `5 + 5/4 = 25/4`; best constant `1/n` | holds | none |
| 4.6 | vacuum; trivial net | `d = 1`; Hilbert spaces with the flip | holds | C03 |
| 4.10 tensor Check | relative commutant | `(A(E) ∨ A(E′))′`; contains `B(H_A) ⊗ 1` and `1 ⊗ B(H_B)` | holds given the two recorded results, as it says | none |
| 5.1 | Virasoro, `c < 0`; `n < 0` | `[L₂, L₋₂]Ω = (c/2)Ω`; `‖L₋₁a‖² = 2n‖a‖² < 0` on a lowest vector | holds | none |
| 5.2 second Check | `c = 1/2`, `a = ν`, `n = 0` | `2‖ν‖` against `(3/2)‖ν‖` | **false** | R01 |
| 5.2 vacuum Check | `Ω_n = δ_(n,0)` | `f̂₀`; unshifted modes give `f̂₋₁` | holds | none |
| `integral_husimi` | `M = 0`; `N = 1`; qubit | `1 = 1/C(N−1,0)`; `1 = 1/C(M,M)`; `∫₀¹t dt = 1/2` | true as typed | N03 |
| 6.3 qubit | `−t log t` | `2·(1/4) = 1/2` | holds | none |
| 7.1 | `ξ₁ξ₂ + ξ₃ξ₄` | square `2ξ₁ξ₂ξ₃ξ₄`, cube 0 | holds | none |
| `berezin` | order of the derivatives | `[∂_(i₁), …].reverse.prod` applies `∂_(i₁)` first; top monomial ↦ 1 | as README | none |
| `berezin_exp_gaussian` | one site; two sites; `X` empty | `A`; `A₁₁A₂₂ − A₁₂A₂₁` since `ξ₁η₂ξ₂η₁ = −ξ₁η₁ξ₂η₂`; `1 = det` of the empty matrix | true as typed | none |
| `berezin_exp_pfaffian` | 2, 4, odd, 0 generators | `A₁₂`; `A₁₂A₃₄ − A₁₃A₂₄ + A₁₄A₂₃` (crossing signs 0, 1, 0); `0 = 0`; `1 = 1` | true as typed | none |

## Verified sound

- Declarations read: 15 of 15, each against its README statement and its elaborated type as the
  worker recorded it (I ran no Lean). No binder is lost; all 15 names are in the README. No
  `set_option`, `lemma`, placeholder or sorry'd data. No declaration is padding by the one-tactic
  probe. Headline theorems: Pekar scaling, exponential integrability, the Husimi integral and the
  two Berezin Gaussians are stated; the Layer 2 and Layer 4 headlines are named in the docstring as
  not statable, which stands for the reasons given in C01.
- Targets read: 24 sections and 4 supplier units, every line.
- Locators verified in the cached texts: 76, counting each numbered item below once (Sellke (1.1)–(1.3); Dybalski–Spohn (1.1), (1.4)–(1.8),
  (2.5)–(2.7); Bley–Thomas Theorem 2.2, Lemmas 4.1 and 4.2, §§4.1–4.2; Brooks–Seiringer Part I
  (1.1), (1.2) and the "Proof strategy" paragraph; Part II (1.1), the definitions of `m` and
  `M_eff`; Brooks (1.2), (1.5), (1.6), (1.9), (1.14), Theorem 1.1; Seiringer (1.8)–(1.9),
  (1.11)–(1.13), (1.15), (1.20)–(1.26) and the remark after, §1.4; Gui §2.1 (a)–(e), (1)–(4),
  (2.1)–(2.4); CKLW Proposition 3.2, Theorem 3.4, (36)–(38), (42)–(44), §5.1, (86), Propositions
  5.1 and 5.3, Definition 5.2, (100), (105)–(111), Corollary 6.2, (114), Definition 6.7, Theorem
  6.8; KLM §2, Propositions 1 and 5, Definition 8, Theorem 33, Corollary 37; Kawahigashi §2.4,
  §3.2, Theorem 3.11; Lieb–Solovej (1), §2; Nicola–Riccardi–Tilli §2, (2.2), (2.3), Theorem 1.1;
  BCH (1.11), (1.13); BCHS (2.2), (2.4), (2.5); BBS Exercise 11.3.3 (ii)).
- Checks tested: the 103 Check items of the README and the 12 of the supplier units were read, and each one that has a computable value was recomputed (the table above shows the decisive values); one is false (R01).
- Sibling citations checked: 47 rows above. Ownership: no roadmap on main or at an open head
  states the Berezin integral, Pekar's functional, the Fröhlich Hamiltonian, the retarded Coulomb
  interaction, conformal nets on the circle or Wehrl entropies; Husimi functions occur only in
  SegalBargmannSpaceAndCoherentStates, which 6.2 cites.
- Library names opened at the pins: all those of the two supplier-contract paragraphs exist under
  the names given.
- Dependency check: `depcheck: 115 roadmaps, 519 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Needs check: `sections: 0 finding(s)` against main, SegalBargmannSpaceAndCoherentStates read at
  the head of the open pull request that adds it.
- Policy: no pull-request number, date or machine path in the README, the Lean file or the units;
  the change touches only the package folder.
Filed text: 21 sections compared; departures: none

The 21 filed definitions, in the 4 filed layers, were compared with the scope, builds-on and rules paragraphs. The μ-index row `corrected: C03` of the package's report matches that remark of the first design review (the minimal index is defined for factors). The restrictions `M ≥ 1` in the second Husimi Check and `|P| ≤ √2` in the second effective-mass Check make filed Checks true at the generality the roadmap chose, and the split-property equivalence is recorded for nets of factors, which covers every conformal net.

## Not verifiable

- The printed constant of the Goodman–Wallach estimate for `n ≠ 0`: the original is not in the cache.
- Spohn 1987 (uncertified): its statement is taken from Dybalski–Spohn and Sellke.
- Dybalski–Spohn's derivation of (1.6) and the reading of Kawahigashi §2.7 and §3.4: located, not read line by line.
- Whether `Suggested.lean` elaborates: no Lean was run in this pass; the worker's elaborated types were read.
- Journal venues: not opened at the publishers.

## Questions for the author

- 4.4, third Check: irreducibility of the vacuum representation is given "by cyclicity and
  uniqueness of the vacuum". The argument I can complete also uses `U(g) ∈ A(I)` for `g ∈ Diff_I(S¹)`
  and that these subgroups generate `Diff₊(S¹)`, or else the Bisognano–Wichmann theorem. Is one of
  the two meant, and should it be named?

## Source issues

- **Error** in CKLW18 at Proposition 3.2, (17): the source says the Virasoro modes satisfy the bound with constant `√(c/2)` for every integer `n` and every `c ≥ 0`; it should be a constant at least 1 at `n = 0` (weight `h` gives `h ≤ √(c/2)(h+1)`, false for `c < 2`); affects nothing.
- **Error** in BrooksSeiringer24 at §1, the definition of the Pekar functional before Theorem 1.1: the source says the potential is minus twice the inverse square root of the Laplacian applied to the real part of the field; it should be minus twice the convolution with `π^(−3/2)|x|⁻²`, which is `2√π` times larger, as in Part I (1.2); affects nothing.
- **Gap** in Sellke24 at §1, the displayed Hamiltonian and (1.2): the source says the Hamiltonian with coupling `√α/|k|` has the path weight `exp(αI_T)`; it should be `exp(π²αI_T)` for that coupling, or the coupling `(√2π|k|)⁻¹` of Dybalski–Spohn (1.1) with weight `exp((α/2)I_T)`; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3195b49dd42859f37037555d8410810ab3164a6b", "job": "RT-MathematicalQuantumTheoryDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->

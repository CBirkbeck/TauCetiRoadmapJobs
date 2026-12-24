<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44741#issuecomment-8041326747 -->
Red team round 2 pass b (claude) of 813fb2e

Verdict: needs_changes

**Source independence:** 11 passages compared with 10 sources (Gui §2.1 (a)–(e) with 4.2; CKLW §3.3 (42)–(44) with 4.7–4.9; Brooks–Seiringer Part I (1.1)–(1.2) with 1.1; Brooks (1.5)–(1.14) with 1.1 and 2.2; Bley–Thomas Lemma 4.1 with the route of 3.2; Dybalski–Spohn (1.3)–(1.6) with 2.2; Sellke (1.1)–(1.3) with 3.2 and 3.4; Seiringer §1.1 with 2.1; Kawahigashi–Longo–Müger §2 with 4.5; Kawahigashi §2.4 and §3.2 with 4.5 and 4.6; Bauerschmidt–Brydges–Slade Exercise 11.3.3 with 7.3), none shared beyond formulas and standard names; largest share CKLW18, 29 of about 150 locators; contents compared with CKLW18 (its §§3.1–3.3, 5.1 and 6 against 4.1–4.3 and 5.1–5.3): independent, since 4.4–4.10 come from other sources and the order 5.1 → 5.2 → 5.3 is forced by the needs lines of 5.2 and 5.3.

**Research link:** the definitions are those in which Brooks–Seiringer (2024) and Brooks (2026) state the Landau–Pekar formula, Sellke (2024) the quartic lower bound, Gui (2026) strong braiding, Nicola–Riccardi–Tilli (2026) equality in the Lieb–Solovej inequality, and Bauerschmidt–Crawford–Helmuth (2024) the arboreal-gas transition; README Summary and Downstream consumers, and the introductions of the arXiv texts, which I read.

**Scope:** mainstream mathematics — mathematical physics with theorems: Publ. Math. IHÉS 140 (2024), Invent. Math. 237 (2024), 244 and 246 (2026), Duke Math. J. 173 (2024) and 175 (2026), Comm. Math. Phys. 219, 350, 404, Mem. Amer. Math. Soc. 254 (2018). Venues as the README and the filed DOIs give them; arXiv texts opened, publishers' pages not.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) In 6.3 the parenthesis "for instance `Φ` bounded, or continuous" asserts integrability of `Φ∘u_ρ` that fails when `μ` is infinite, which the same sentence covers

   A reader who takes the opening sentence of 6.3 (lines 1139–1142) at its word concludes that the
   generalised Wehrl entropy `∫_Z Φ(u_ρ) dμ` is defined for every bounded or continuous `Φ` and every
   coherent family of 6.2; for the Glauber family, which 6.2 and the layer's Examples name, it is not.
   The sentence takes "a measurable `Φ : [0, 1] → ℝ` with `Φ∘u_ρ` integrable (for instance `Φ` bounded,
   or continuous)" and then defines the entropy both for `SU(N)` and "in general" as `∫_Z Φ(u_ρ) dμ`.
   For Haar probability the parenthesis is right. For the Glauber family, `μ = π⁻¹d²α` has infinite
   mass: `Φ ≡ 1` is bounded and continuous and `∫Φ(u_ρ)dμ = μ(ℂ) = ∞`. Even for `Φ(t) = −t log t`,
   the case the section names, continuity gives nothing there: integrability needs control of `Φ` at
   `0` against `∫u_ρ dμ = 1`, for instance `|Φ(t)| ≤ Ct`, which makes `∫|Φ(u_ρ)|dμ ≤ C`. The filed text
   (board issue 41469, Layer 3, Wehrl entropy) has no such parenthesis; it is an addition of the
   package, and it is the only sentence of the section that is untrue. Smallest repair: "(in the
   `SU(N)` case, for instance `Φ` bounded; for a family with infinite `μ`, for instance
   `|Φ(t)| ≤ Ct`)". Tested on the refuting instance: `Φ ≡ 1` is excluded for the Glauber family
   (`1 ≤ Ct` fails as `t → 0`), and `Φ(t) = t` gives `∫u_ρ dμ = 1` there and `1/dim H_M` for `SU(N)`,
   as the second Check of 6.3 says.

**Summary.** Second round. Every finding of the first round is repaired at this head, and no repair
introduced an error that I could find: the regularised route of 3.2 was recomputed step by step and
closes, with a deterministic bound `|ρ_t| ≤ 2α`. The full pass was run again on the 24 sections, the
15 declarations and the 4 supplier units. It yields one finding, S01: a parenthesis in 6.3 that states a sufficient condition
for integrability which fails for the Glauber family the same sentence covers; the repair is a
phrase. There are also one small correction and three format notes, none blocking.

Source independence: 11 passages compared with 10 sources (Gui §2.1 (a)–(e) with 4.2; CKLW §3.3 (42)–(44) with 4.7–4.9; Brooks–Seiringer Part I (1.1)–(1.2) with 1.1; Brooks (1.5)–(1.14) with 1.1 and 2.2; Bley–Thomas Lemma 4.1 with the route of 3.2; Dybalski–Spohn (1.3)–(1.6) with 2.2; Sellke (1.1)–(1.3) with 3.2 and 3.4; Seiringer §1.1 with 2.1; Kawahigashi–Longo–Müger §2 with 4.5; Kawahigashi §2.4 and §3.2 with 4.5 and 4.6; Bauerschmidt–Brydges–Slade Exercise 11.3.3 with 7.3), none shared beyond formulas and standard names; largest share CKLW18, 29 of about 150 locators; contents compared with CKLW18 (its §§3.1–3.3, 5.1 and 6 against 4.1–4.3 and 5.1–5.3): independent, since 4.4–4.10 come from other sources and the order 5.1 → 5.2 → 5.3 is forced by the needs lines of 5.2 and 5.3.

Research link: the definitions are those in which Brooks–Seiringer (2024) and Brooks (2026) state the Landau–Pekar formula, Sellke (2024) the quartic lower bound, Gui (2026) strong braiding, Nicola–Riccardi–Tilli (2026) equality in the Lieb–Solovej inequality, and Bauerschmidt–Crawford–Helmuth (2024) the arboreal-gas transition; README Summary and Downstream consumers, and the introductions of the arXiv texts, which I read.

Scope: mainstream mathematics — mathematical physics with theorems: Publ. Math. IHÉS 140 (2024), Invent. Math. 237 (2024), 244 and 246 (2026), Duke Math. J. 173 (2024) and 175 (2026), Comm. Math. Phys. 219, 350, 404, Mem. Amer. Math. Soc. 254 (2018). Venues as the README and the filed DOIs give them; arXiv texts opened, publishers' pages not.

## Round 1 findings at this head

| round 1 remark | status | witness at this head |
|---|---|---|
| pass a, F01 (P2): the Check of 5.2 asserted the bound with constant `√(c/2)` for all `n` | repaired | 5.2, second Check: "energy bounds with `s = 2`, `k = 1` and a constant `M` depending on `c` … The constant cannot be the `√(c/2)` printed there when `0 < c < 2`". Recomputed: in `L(1/2, 0)`, `‖L₀ν‖ = 2‖ν‖` against `(1/2)·3‖ν‖`; the new sentence asserts only `2‖ν‖ ≤ 1·3‖ν‖` at `n = 0`. The source does print `√(c/2)` (CKLW18 lines 625–633). |
| pass b, F01 (P2), with pass a, C01: the docstring and the Conventions named carriers as missing that the pinned Tau Ceti has | repaired | Module docstring: "no conformal net on the circle, no type I factor, … and no index of a normal conditional expectation … The spatial tensor product of the local algebras is Tau Ceti's `VonNeumannAlgebra.spatialTensor`"; the same in the Conventions bullet "Formal statements", in 4.3 and under "From Tau Ceti". At the pin: `VonNeumannAlgebra.spatialTensor`, `IsFactor.spatialTensor`, `commutant_spatialTensor_top_right` and `spatialTensor_commutant_le_commutant_spatialTensor` are in `TauCeti/Analysis/VonNeumannAlgebra/SpatialTensor.lean`; no type I predicate, operator-valued weight, conformal net or symmetric Fock space was found in either library; the full Fock space is there (`TauCeti/Analysis/InnerProductSpace/FullFockSpace`). |
| pass b, F02 (P2): in the unit for QuantumFoundations §8.5 the total momentum was defined where `dΓ(P_j)` is not | repaired | The unit now takes the closure on "the algebraic tensor product of the Schwartz core `𝒮(ℝ^d)` of §8.1 and the projected finite core of `dΓ(P_j)` that §6.3 gives for the core `𝒮(ℝ^d)`", and adds the negative control `ψ ⊗ g`, `g ∉ H¹`. QuantumFoundations §6.3 on main does give that core ("the finitely supported vectors with `ψ_n ∈ K_n` form a graph core … essentially self-adjoint on the projected finite core"). The core is invariant under the joint translations, so it is a core of their generators. |
| pass b, F03 (P2), with pass a, C02: the route of 3.2 applied Clark–Ocone to `αI_T` without `I_T ∈ 𝔻¹,²` | repaired | 3.2: "applied to regularised interactions. For `ε > 0` let `I_T^ε` be `I_T` with the kernel `(|x|² + ε²)^(−1/2)` … No membership of `I_T` itself in `𝔻¹,²` is used." Recomputed below (rows 3.2a–3.2e); WienerChaosAndMalliavinCalculus §4.2 is on the needs line. |
| pass a, C03: `d(π)` defined through recorded results | repaired | 4.6: "When moreover `ρ = π_(I₀)` maps `A(I₀)` into itself, which the recorded Haag duality and additivity of 4.2 give for every conformal net". |
| pass b, C02: trivial net in 4.6 | repaired | 4.6: "For the trivial net, whose representations are `λ ↦ λ1_(H_π)` … `Rep(A)` is the category of separable Hilbert spaces with the Hilbert tensor product". |
| pass a, N02; pass a, N03; pass b, N01, N02, N03 | repaired | 3.4 "`∈ [0, ∞]`, with `1/0 = ∞` and `1/∞ = 0`"; docstring of `integral_husimi` "The positivity of `ρ` is not used"; Scope "whose real case is WienerChaosAndMalliavinCalculus §7.3" and `OperatorTheory/UnboundedOperators` throughout; 5.3 "which gives a representation of the universal cover of `Diff₊(S¹)`, one of `Diff₊(S¹)` because `e^(2πiL₀) = 1`"; 4.6, third Check "the flip, which is symmetric". |
| pass b, C01 with pass a, N01 (ids in five needs lines) | settled, not raised again | The repair's reason holds: the three ids QuantumFoundations §8.6, WienerChaosAndMalliavinCalculus §7.4 and Subfactors §2.7 exist only in this package's units, and a needs line that cites them is refused while the units are not on main. The body, the Dependencies paragraphs and the contracts carry the ids. |
| pass b, C03 (prove Proposition 5 (b) here) | settled | A matter of choice; the text is true as it stands (Kawahigashi–Longo–Müger, Proposition 1 and the sentence after it, KLM01 lines 211–221). |
| pass b, C04 (attribution of the minimal index) | settled | The repair's reason is right: Kawahigashi §2.4 defines `[M : N]` as the index of the expectation of minimal index (Kawahigashi15 lines 384–388), and Kawahigashi–Longo–Müger §2 take the infimum of Pimsner–Popa indices (KLM01 lines 223–229). |
| pass b, N04 (venues of two references) | settled | No venue is given in the texts read. |

## C01 — The symbol `m_eff(α)` names two different functions of `α`, one in 2.3 and another in 3.4

A reader who takes the recorded Landau–Pekar limit of 2.3 and the definition of 3.4 for statements
about the same quantity is off by a factor and a change of coupling. In 2.3 (line 377) "for the
strong-coupling form it is written `m_eff(α)` (Brooks's notation)", and the last Check of 2.3
records `α⁻⁴m_eff(α) → m_LP` for it; in 3.4 (lines 570–574) `m_eff(α) = 1/σ²(α)` is "`M_eff^F(α)` of
2.3", the effective mass of the Feynman form. By the two API items of 2.3 these are related by
`M_eff^F(α) = 2·M_eff(h_(√2 α))`: at `α = 0` the first is `1/2` (first Check of 2.3) and the second
is `1` (first Check of 3.4), and the recorded limit reads `α⁻⁴M_eff^F(α) → 8m_LP` for the quantity of
3.4. Each section is correct in its own notation, and nothing stated is false. One sentence in 3.4
would remove the trap, for instance: "This `m_eff(α)` is `M_eff^F(α)`, not the strong-coupling
effective mass written `m_eff(α)` in 2.3; the two are related by `M_eff^F(α) = 2·M_eff(h_(√2 α))`
(2.3)"; or 2.3 would keep `M_eff(α)` alone for the strong-coupling form.

## N01 — The needs line of 2.2 omits SchrodingerOperatorsAndSpectralTypes §2.3, which its statement uses ("self-adjoint on `D(P_f²) ∩ D(N)` by Kato–Rellich", line 332); 2.1 lists it.

## N02 — The two units for QuantumFoundations cite `UnboundedOperators §§2.3 and 2.5`; QuantumFoundations cites that roadmap by its milestone ids (`UnboundedOperators UO-B03`, `UO-B04` are the same two sections). Both resolve; the supplier's own form would read as part of it.

## N03 — In 5.2, "Energy bounds pass to unitary subalgebras and to tensor products (… §6, Corollary 6.2)": Corollary 6.2 is the tensor product; the subalgebra statement is the sentence after (100) of the same section of the source.

## Declarations of `Suggested.lean`

Compared with the elaborated types supplied with the package; no binder is lost (no declaration
relies on a section variable other than `K` with `[RCLike K]`, which every Layer 7 type mentions).

| declaration | context | README | instances computed | result |
|---|---|---|---|---|
| `kineticEnergy` (def) | none | 1.1, Conventions | Mathlib's transform turns `∇` into `2πiξ`: `‖∇ψ‖² = ∫(2π‖ξ‖)²‖𝓕ψ‖²` | agrees |
| `coulombEnergy` (def) | none | 1.1 | diagonal `x = y` has measure `0`; Gaussian: `√(2/π)` | agrees |
| `pekarEnergy` (def) | none | 1.1 | `D ≤ 2‖∇ψ‖ < ∞` on the index set, so `toReal` loses nothing | agrees |
| `pekarEnergy_scaling` | `0 < α` | 1.1 headline | `λ = α`: `α²‖∇ψ‖² − α·αD = α²𝒫_1`; `t² − 2αt ≥ −α²`; Gaussian trial `−1/(3π) ∈ [−1, 0)`; the product in `EReal` is of a finite value | true |
| `retardedCoulomb` (def) | none | 3.1 | constant path: `e^(−|t−s|)/0 = ⊤`; `B_t = vt`: `∞` | agrees |
| `integrable_exp_retardedCoulomb` | `IsBrownian W P`, `0 ≤ α`, `0 < T` | 3.2 headline | `α = 0`: `exp 0 = 1` integrable; `E I_T ≤ 2√2T`; `IsBrownian` forces `P` a probability measure and almost surely continuous paths, so the integrand is almost everywhere equal to a measurable function | true |
| `symmetricTensors` (def) | none | 6.1 | `M = 0` and `N = 1`: the whole line | agrees |
| `coherentVector` (def) | `[NeZero N]` | 6.1 | `(Re₁)_j = R_(j,0)`; `M = 0`: empty product `1` | agrees |
| `husimi` (def) | `[NeZero N]` | 6.2 | inner product conjugate-linear in the first slot: `⟨e_R, ρe_R⟩ = Tr(ρ|e_R⟩⟨e_R|)` | agrees |
| `integral_husimi` | Borel, probability, left-invariant | 6.2 headline | qubit: `∫|R₁₁|² = 1/2 = 1/C(2, 1)`; `M = 0`: `1 = 1/C(N − 1, 0)`; `N = 1`: `1 = 1/C(M, M)`; `N + M − 1` has no truncation for `N ≥ 1` | true |
| `grassmannGen`, `grassmannDeriv` (defs) | `[RCLike K]` | 7.1, 7.3 | `∂_ξ(ξη) = η`, `∂_ξ(ηξ) = −η` | agree |
| `berezin` (def) | `[Fintype ι] [LinearOrder ι]` | 7.3 | reversed list product applies `∂_(i₁)` first: `θ₁θ₂ ↦ θ₂ ↦ 1`; empty `ι`: `berezin 1 = 1` | agrees |
| `berezin_exp_gaussian` | `X` finite linear order | 7.3 headline | two sites: `S²/2 = (A₁₁A₂₂ − A₁₂A₂₁)ξ₁η₁ξ₂η₂`; empty `X`: `1 = det` | true |
| `berezin_exp_pfaffian` | `Aᵀ = −A` | 7.3 headline | `Fin 2`: `A₁₂`; odd: `0` on both sides (the pinned `Matrix.pfaffian` is a sum over perfect matchings); empty: `1` | true |

Headline theorems: Pekar scaling, the exponential integrability, the Husimi integral and the two
Gaussian Berezin integrals are stated; stability of complete rationality under tensor products and
the Layer 2 fibre statements are named in the module docstring with the carriers they lack, which I
confirmed absent at the pin. No padding found: each definition is needed by a headline.

## Adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, `F₁v` and `v∗v` | `n = 3` | transform of `|x|⁻²` is `2π²/|p|`; `(2π)^(−3/2)π^(−3/2)·2π² = (√2π)⁻¹`; `A(3,1) = 1/π`, `A(3,2) = π`, quotient `π³` | true | none |
| Conventions, `‖v^Λ‖²` | — | `4πΛ/(2π²) = 2Λ/π` | true | none |
| 1.1 lower bound | Hardy with constant `4` | `∫|ψ|²/|x−y| ≤ 2‖∇ψ‖`; `t² − 2αt ≥ −α²` | true | none |
| 1.1 Gaussian Check | `ψ = π^(−3/4)e^(−|x|²/2)` | `3/2`, `√(2/π)`, minimum `−(2/π)/6 = −1/(3π)` | true | none |
| 1.2 scaling of the pair | `φ_α = α^(5/2)φ(α·)` | `‖φ_α‖² = α²`, coupling term `α²`, `‖∇φ_α‖² = α⁴`; wrong power `α²φ(α·)` gives `α` and `α³` | true | none |
| 2.1 scaling law | `v^Λ(u/λ) = λ²v^(Λ/λ)(u)` from the transform | `(1,1,√α) → (α², 1, α) = α²(1, α⁻², α⁻¹)` at `λ = α`; `(1/2, 1, 2^(−1/4)√α)` at `λ = 1/√2` | true | none |
| 2.1 reduction of `(κ, ν, γ)` | divide by `ν`, `λ² = ν/κ` | `(1, 1, γν^(−3/4)κ^(−1/4))` | true | none |
| 2.1 classical replacement | coherent vector | `a_α(f)Ω_φ = ⟨f, φ⟩Ω_φ`; `α⁻²⟨N⟩ = ‖φ‖²`; interaction `−2Re⟨φ, v^Λ∗|ψ|²⟩` | true | none |
| 2.2 fibre conjugation | `e^(ia·P)ψ = ψ(· + a)` | `e^(ix·P)v_x = v`; `−i∇_x ↦ −i∇_x − P_f` | true | none |
| 2.2 zero coupling | `n = 0`, `n = 1`, `n ≥ 2` | `κ|p|²`, infimum `ν`, `≥ 2ν` | `min(κ|p|², ν)` | none |
| 2.3 unit relations | `α = 0` | `1/(2κ)`: `1/2`, `1/2`, `1`; `1/2 = ½·1` | true | none |
| 2.3 and 3.4 together | `α = 0` | `m_eff` is `1/2` in 2.3 and `1` in 3.4 | one symbol, two values | C01 |
| 2.4 fourth Check | `−Δ(|·|⁻¹∗ρ) = 4πρ` | `(2/3)·α·4π‖ψ‖₄⁴ = (8πα/3)‖ψ‖₄⁴`; other kernel `(2α/3)‖ψ‖₄⁴` | true | none |
| 3.1 Checks | chi law, three degrees | `E|Z|⁻¹ = √(2/π)`; `2·√(2/π)·Γ(1/2) = 2√2` | true | none |
| 3.2a regularised kernel | `−Δ(r² + ε²)^(−1/2)` | `3ε²(r² + ε²)^(−5/2)`, total mass `4π` | convolution with a probability density | none |
| 3.2b Hölder step | `p > 1` | exponents `p` and `p/(p − 1)`: `p²/(2(p − 1))`, power `1 − 1/p` | as Bley–Thomas (4.2) | none |
| 3.2c heat-kernel estimate | `θ = 1`, `d = 3` | `|a| ≤ 2‖h‖_∞/(θ(d − θ)) = ‖h‖_∞`, and `x/|x|^θ` has modulus `1` | independent of the point; survives averaging | none |
| 3.2d size of `ρ` | `f(r) = 2αe^(−r)` | `|ρ_t| ≤ 2α∫₀ᵗe^(−(t−s))ds ≤ 2α`, so `∫₀ᵀ|ρ|² ≤ 4α²T` | last expectation finite, uniformly in `ε` | none |
| 3.2e limit | `ε ↓ 0` at `r > 0`, `r = 0` | `↑ 1/r`, `↑ ∞` | monotone convergence | none |
| 3.4 pairing | Dybalski–Spohn (2.6) | `∫e^(ik·x)(2π²|k|²)⁻¹dk = |x|⁻¹`; weight `(α/2)∫∫ = α∫∫_(s<t)` | true | none |
| 4.1 Checks | `zⁿ` | `f∘r(−t)`: `L₀ = −n`; reflection: `(1, i, −1) ↦ (1, −i, −1)` | true | none |
| 4.2 fourth Check | `A ⊕ A` | invariant vectors span dimension `2`; `(Ω, Ω)/√2` cyclic | true | none |
| 4.3 two-interval algebra | generators | both inclusions | equality | none |
| 4.5 Checks | `ℂ ⊂ M_n`, `h = diag(1/5, 4/5)` | `Tr(h⁻¹) = 25/4`; minimum `n²`; Pimsner–Popa constant `1/n` | true | none |
| 4.9 first Check | centres | both lie in `A(E)′ ∩ A(E′)′` | true | none |
| 4.10 tensor products | irreducibility | `(A(E) ∨ A(E′)) ⊗ 1 = B(H_A) ⊗ 1` and `1 ⊗ B(H_B)` | one expectation each; indices multiply | none |
| 4.6 statistics operators | Kawahigashi, Theorem 3.11 | `ε⁺(λ, μ) = ε⁻(μ, λ)*` there | same relation | none |
| 5.1 Checks | `c < 0` | `[L₂, L₋₂] = 4L₀ + c/2` | `c/2 < 0` | none |
| 5.2 Checks | `Ω`, `ν` in `L(1/2, 0)` | `Y(Ω, f) = f̂₀`; `2 > 3/2` | true | none |
| 5.2 covariance | `a_n` lowers weight by `n` | `e^(−int)` on both sides | true | none |
| 6.2, 6.3 qubit | `|R₁₁|²` uniform | `1/2`; `2·(1/4) = 1/2` | true | none |
| 6.3 integrability | Glauber, `Φ ≡ 1`; `Φ(t) = t` | `∫1 dμ = ∞`; `∫u_ρ dμ = 1` | the parenthesis fails for infinite `μ` | S01 |
| 7.1, 7.2 Checks | four generators | `(ξ₁ξ₂ + ξ₃ξ₄)² = 2ξ₁ξ₂ξ₃ξ₄`; `(1 − ξη)² = 1 − 2ξη` | true | none |
| 7.3 Gaussian against the source | `−ψAψ̄ = ξAᵀη` | `det Aᵀ = det A` | agrees with Exercise 11.3.3 (ii) | none |
| QuantumFoundations §8.5 | `Π = (F₁ ⊗ 1)e^(ix·P_f)` | `P_tot ↦ −i∇_x ↦ p`; opposite sign gives `p + 2P_f` | true; same `Π` as Dybalski–Spohn (1.3) | none |
| QuantumFoundations §8.6 Checks | `‖p‖`, `‖p‖⁴`, `‖p‖ + ‖p‖²`, oscillating | `0`, `∞`, `0`, quotient in `[1/6, 1/2]` | true | none |
| WienerChaosAndMalliavinCalculus §7.4 | `F = ‖B_T‖²`; `u_t = B²_(t/2)e₁` | `dT + 2Σ∫B^j dB^j`; `T²/4` on both sides | true | none |
| Subfactors §2.7 inverse law | product weights | the two tensor laws carry the relation of 2.5 from the factors to the product | true | none |
| Subfactors §2.7 Check | `h₁ = diag(1/5, 4/5)`, `h₂ = 1/2` | `(25/4)·4 = 25`; sum would be `41/4` | true | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | QuantumFoundations §8.2 | yes | yes | `−Δ/(2m)` on `H²` |
| 1.1 | SchrodingerOperatorsAndSpectralTypes Layers 2 and 4 | yes | yes | §2.1 the bottom of the spectrum; Layer 4 on `L²(ℝ^d)` |
| 1.1, 2.4 | PDE Layer 1 | yes | yes | Sobolev classes |
| 1.1 | RieszPotentialTheory §1.2 | yes | yes | composition with `A(n, α)`; constant `π³` recomputed |
| 1.1, 1.2 | CriticalDispersiveScattering §1.2 | yes | yes | diamagnetic inequality; exterior Hardy bound with `(2/(d − 2))²` |
| 2.1 | QuantumFoundations §§6.3 and 6.4 | yes | yes | `dΓ`, `N`, `a`, `a†`, the domain bound |
| 2.1, 2.2 | QuantumFoundations Layer 8 (the unit §8.5) | unit of this package | yes | reviewed above |
| 2.1 | UnboundedOperators §4.7 | yes | yes | closed forms; the roadmap's folder is OperatorTheory/UnboundedOperators |
| 2.1 | SchrodingerOperatorsAndSpectralTypes §2.3 | yes | yes | Kato–Rellich with lower bound |
| 2.1, 4.3, 4.7 | VonNeumannAlgebras Layer 2 | yes | yes | heading and opening read |
| 2.2 | QuantumFoundations §8.1 | yes | yes | the adapter `F₁ = D₁∘F`, for every `n ≥ 1` |
| 2.2 | UnboundedOperators §2.5 | yes | yes | joint projection-valued measure; folder OperatorTheory/UnboundedOperators |
| 2.3 | QuantumFoundations Layer 8 (the unit §8.6) | unit of this package | yes | reviewed above |
| 3.1, 3.2, 3.4 | StochasticCalculus §1.2 | yes | yes | laws on `C₀([0,T], V)`, vector Brownian motion |
| 3.2 | StochasticCalculus §§1.4 and 5.4 | yes | yes | orthogonal invariance, bridges; the nonnegative supermartingale bound |
| 3.2 | WienerChaosAndMalliavinCalculus §4.2 | yes | yes | graph closure and `𝔻¹,²` |
| 3.2 | WienerChaosAndMalliavinCalculus Layer 7 (the unit §7.4) | unit of this package | yes | reviewed above |
| 4.1 | GeometricTopology §3.1 | yes | yes | `Diff⁺(M)` a closed subgroup of a topological group; `Diff⁺(S¹)` in its Checks |
| 4.1 | BallQuotientsAndComplexHyperbolicLattices §1.6 | yes | yes | `PU(1,1) ≅ PSL(2,ℝ)` |
| 4.1, 4.2 | QuantumFoundations §7.2 | yes | yes | opening read |
| 4.2, 4.4, 4.7, 5.3 | VonNeumannAlgebras Layers 1, 3, 4 and 10 | yes | yes | headings and openings read |
| 4.3, 4.5 | VonNeumannAlgebras §§11.2, 11.3 and 11.4 | yes | yes | headings and openings read |
| 4.5, 4.6 | Subfactors §2.5; Subfactors Layer 1 and §2.4 | yes | yes | Haagerup's theorem, the inverse weight, the Checks quoted in 4.5 |
| 4.5 | Subfactors Layer 2 (the unit §2.7) | unit of this package | yes | reviewed above |
| 4.6 | RelativisticQuantumFieldTheory §4.6 | yes | yes | four-dimensional DHR theory, for comparison |
| 4.6, 4.10 | BraidedFusionAndModularData §§0.1 and 1.2 | yes | yes | centralisers; transparent centre and factorisability |
| 4.6 | CategoricalOperatorAlgebras §§CA1a and CA2a | yes | yes | headings read |
| 5.1, 5.3 | VertexOperatorAlgebrasAndTensorCategories Layers 0 and 1 | yes | yes | headings read |
| 5.2 | UnboundedOperators §5.1 | yes | yes | graph cores; folder OperatorTheory/UnboundedOperators |
| 5.3 | UnboundedOperators §5.1 | yes | yes | graph cores; folder OperatorTheory/UnboundedOperators |
| 6.1 | QuantumFoundations §6.2 | yes | yes | `P₊` onto `Symⁿ(H)` |
| 6.1 | CompactGroups §§0.1 and 2.3 | yes | yes | Haar probability; Schur's lemma; folder RepresentationTheory/CompactGroups |
| 6.1 | GeometricQuantization §5.2 | yes | yes | dimension `binomial(n + k, n)` |
| 6.2 | QuantumFoundations §3.3 | yes | yes | positive trace-class operators |
| 6.2 | SegalBargmannSpaceAndCoherentStates §§3.2 and 3.3 | at the head of its open pull request | yes | the Husimi Example with `π⁻¹|⟨ψ_α, f⟩|²` is in its Layer 3 Examples |
| 6.2 | TimeFrequencyAnalysis §4.4 | yes | yes | `B_uT(z) = ⟨π(z)u, Tπ(z)u⟩` |
| 7.1 | SymplecticFieldTheory §0.3 | yes | yes | over `ℚ`, as the Check says |
| 7.3 | QuadraticMajoranaHamiltonians Layer 1 | yes | yes | Pfaffian over a finite linear order |
| 8.5 | UnboundedOperators §§2.3 and 2.5 | yes | yes | the unit for QuantumFoundations; §2.3 gives strong commutation through commuting unitary groups, which `Γ(e^(isP_j))` have; §2.5 the joint spectral measure and calculus of the `P_tot,j`; folder OperatorTheory/UnboundedOperators |
| 8.5 | VonNeumannAlgebras Layer 2 and VonNeumannAlgebras §11.3 | yes | yes | the unit for QuantumFoundations; Layer 2 has the completed Hilbert tensor product and the multiplication algebra that QuantumFoundations §8.3 already takes from it; §11.3 states `(M ⊗̄ N)′ = M′ ⊗̄ N′`, used for the commutant of `L^∞(ℝ^d) ⊗ 1` |
| 8.6 | UnboundedOperators §2.5 | yes | yes | the unit for QuantumFoundations; the unique joint projection-valued measure of a finite family of pairwise strongly commuting self-adjoint operators, whose support is the joint spectrum; folder OperatorTheory/UnboundedOperators |
| 7.4 | StochasticCalculus §§3.2, 3.3, 5.4 and 6.4 | yes | yes | the unit for WienerChaosAndMalliavinCalculus; §§3.2 and 3.3 the Itô isometry on a filtration for which the motion is Brownian; §5.4 the Doléans exponential with its integral equation; §6.4 vector Brownian motion, each increment independent of the coordinate paths up to the earlier time |
| 2.7 | VonNeumannAlgebras §§11.2–11.4 | yes | yes | the unit for Subfactors; §11.2 has `σ_t^(φ⊗ψ) = σ_t^φ ⊗ σ_t^ψ`, §11.3 the commutation theorem, §11.4 operator-valued weights and the form that defines `dφ/dΨ` |

The dependency check prints `depcheck: 119 roadmaps, 544 edges, 0 problem(s)`, with no UPWARD or
CYCLE line. The section check prints `sections: 0 finding(s)` (none of CYCLE, UNRESOLVED, HELD, NO-NEEDS, UNSECTIONED), reading
SegalBargmannSpaceAndCoherentStates at the head of the open pull request that adds it. The units add
no new edge between roadmaps: QuantumFoundations already consumes VonNeumannAlgebras and
OperatorTheory, WienerChaosAndMalliavinCalculus already consumes StochasticCalculus, and Subfactors
already consumes VonNeumannAlgebras. The ids 8.5, 8.6, 7.4 and 2.7 are the next free ones of their
layers on main, and no other roadmap on main or open pull request states the Lee–Low–Pines unitary,
an effective mass of an energy–momentum relation, the Clark–Ocone formula in `ℝ^d` or the tensor
product of operator-valued weights.

## Verified sound

- 15 declarations read and compared with their elaborated types; 24 sections and 4 supplier units
  read in full; about 60 locators opened in 13 sources; every Check of the README recomputed or
  read against its source (the table above gives the values); 42 rows of supplier citations checked
  on main or at the open head; 24 library names of the contracts opened at the pins.
- Ownership: searched main, the board's packages and the open roadmaps for the polaron, conformal
  nets, Husimi functions and the Berezin integral; no second owner.
- Policy: no pull-request number, process word, `lemma`, `set_option`, gap or machine path in the
  README, the Lean file, the units or the manifest.
- The 21 filed definitions of the four filed layers, with the scope, builds-on and rules paragraphs, were set beside 1.1–7.3; each is carried, the μ-index as corrected at the design stage (factors) and two filed Checks with the restriction that makes them true (`M ≥ 1` in 6.2, `|P| ≤ √2` in 3.4).

Filed text: 4 sections compared; departures: none (the parenthesis of S01 is an addition of the package, not a filed statement)

## Not verifiable

- The Goodman–Wallach estimate for `n ≠ 0` with some constant depending on `c`: the original is not
  in the cache; the Check of 5.2 asserts only that such a constant exists.
- `Spohn87`: recorded as uncertified, cited by locator through Dybalski–Spohn and Sellke.
- Nicola–Riccardi–Tilli (2.2)–(2.3), Lieb–Solovej (1) and Gui §§3.1 and 3.3: not reopened in this
  round; the first round read them.
- Elaboration: no Lean was run in this pass; the elaborated types supplied with the package were read.
- Journal volumes and years: from the README and the filed DOIs, not from publishers' pages.

## Source issues

- **Error** in CKLW18 at Proposition 3.2, (17): the source says the Virasoro modes satisfy the bound with constant `√(c/2)` for every integer `n` and every `c ≥ 0`; it should be a constant at least `1` at `n = 0`, since weight `h` gives `h ≤ √(c/2)(h + 1)`; affects nothing.
- **Misprint** in BrooksSeiringer24 at §1, the definition of the Pekar functional before Theorem 1.1: the source says the potential is minus twice the inverse square root of the Laplacian applied to the real part of the field; it should be minus twice the convolution of the coupling function with it, larger by `2√π`, as in Part I (1.2); affects nothing.
- **Gap** in Gui26 at §2.1, property (4): the source says every local algebra of a net satisfying (a)–(e) is a type III factor; it should except the trivial net on a one-dimensional space, which satisfies (a)–(e); affects nothing.
- **Misprint** in Sellke24 at §1, the Hamiltonian displayed before (1.1): the source says the coupling function is `√α/|k|`; it should be `√α/(π|k|)` for the path measure (1.2), by the kernel computation of Dybalski–Spohn (2.6)–(2.7); affects nothing.

## For the human reviewers

- The roadmap is a dictionary by its filing: it proves none of the six research theorems it names; its own headline targets are elementary identities and one finiteness theorem (Bley–Thomas, Comm. Math. Phys. 350).
- Layers 2, 4 and 5 are prose only; their carriers (symmetric Fock space, index of an expectation, conformal nets) are several supplier roadmaps above the pinned libraries.
- One supplier, SegalBargmannSpaceAndCoherentStates, is another author's open pull request, cited for a comparison and one Check in 6.2.
- `LiebSolovej16` and `BCHS21` are listed by arXiv number only (README References); no venue was verified for them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "813fb2e1b46b10f43caa30f55a36ccecda04c634", "job": "RT-MathematicalQuantumTheoryDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->

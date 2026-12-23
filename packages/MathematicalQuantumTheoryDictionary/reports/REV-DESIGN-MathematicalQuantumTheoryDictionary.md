<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43685#issuecomment-7995248337 -->
Review (claude) of 37fe561

Verdict: needs_changes

**Source independence:** 21 passages compared with 13 sources, none shared (the axioms of a net and the energy bound are lists the mathematics forces); largest share CKLW18, about 27 of 123 locators; contents compared with CKLW18 (chapters 3, 5, 6 against sections 4.1–4.3, 4.7–4.10, 5.1–5.3): independent, since Layer 4 also holds 4.4–4.6 from other sources and the order 5.1 → 5.2 → 5.3 is forced by the needs lines.

**Research link:** the definitions are those in which Brooks–Seiringer (2024) and Brooks (2026) state the Landau–Pekar formula, Sellke (2024) the quartic lower bound, Gui (2026) strong braiding for conformal nets, Nicola–Riccardi–Tilli (2026) equality in the Lieb–Solovej inequality, and Bauerschmidt–Crawford–Helmuth (2024) the arboreal-gas transition; README Downstream consumers and the sources read.

**Scope:** mainstream mathematics — headline sources verified from their DOI records: Publ. Math. IHÉS 140 (2024); Duke Math. J. 173 (2024) and 175 (2026); Invent. Math. 237 (2024), 244 (2026), 246 (2026); Mem. AMS 254 (2018) and Comm. Math. Phys. 219 (2001) as the manifest records. Mathematical physics with theorems.

1. **F01** (P1) The field of the dilated minimiser in 1.2 is `α^(5/2)φ(αx)`, not `α²φ(αx)`

   The second API item of 1.2 (line 191 of the README, and the same sentence in the plan's target 1.2) says that for `ψ_α(x) = α^(3/2)ψ(αx)` "the field of `ψ_α` is `x ↦ α²φ(αx)` for the field `φ` of `ψ`". An implementer who formalises this states a false identity, and every later use of the field at coupling `α` (the Landau–Pekar constant of 2.4 in other units) inherits the wrong power.

   By the definition four lines above, the field of a particle minimiser at coupling `α` is `√α v∗|ψ|²`. With `ρ = |ψ|²`, `|ψ_α|²(y) = α³ρ(αy)` and `v(x − z/α) = α²v(αx − z)`, so `(v∗|ψ_α|²)(x) = α²(v∗ρ)(αx)`, and the field of `ψ_α` at coupling `α` is `√α·α²(v∗ρ)(αx) = α^(5/2)φ(αx)`. At `α = 4` the two sides are `32φ(4x)` and `16φ(4x)`. The roadmap's own Check 4 of 2.4 refutes the item: it gives `m_LP(√α v∗|ψ|²) = (8πα/3)‖ψ‖₄⁴`, and `‖ψ_α‖₄⁴ = α³‖ψ‖₄⁴`, so the field of `ψ_α` has `m_LP = α⁴m_LP(φ)`; the function `α^(5/2)φ(αx)` has `‖∇·‖² = α⁵·α²·α⁻³ = α⁴` times that of `φ`, while `α²φ(αx)` has `α³`.

   The smallest change: replace `α²φ(αx)` by `α^(5/2)φ(αx)` in the README and in the plan, and, if wished, add the witness `m_LP` scales by `α⁴` as a Check (it is the `α⁴` of the Landau–Pekar formula).

2. **F02** (P2) The headline on tensor products of completely rational nets is derived from three results the roadmap records and does not prove

   The Summary lists as a headline statement, with no condition, that the tensor product of two split, strongly additive conformal nets of finite μ-index is again such a net, with `μ_(A⊗B) = μ_A·μ_B`, and says in the same paragraph that the roadmap proves only elementary facts and the finiteness of the partition function. The layers make the statement as Check 2 of 4.10 (line 825), whose argument uses: that `A ⊗ B` is a conformal net (4.3, "Recorded, not assumed", line 619); that the two-interval inclusions are irreducible (Kawahigashi–Longo–Müger, Proposition 5 (b), recorded in 4.9, line 795); and that the index does not depend on `E`, without which "finite μ-index" of 4.9–4.10 is not defined for `A ⊗ B` (Proposition 5 (a), recorded in the same place). None of the three is a target, a supplier section or a library declaration, so whoever proves the headline has no provider for three of its clauses. What 4.3, 4.5, 4.7 and 4.8 do give without them is: split and strong additivity pass to `A ⊗ B`, and `μ_(A⊗B)(E) ≤ μ_A(E)·μ_B(E)` for each `E` (from `Ind(E₁ ⊗ E₂) = Ind(E₁)Ind(E₂)`).

   Either of two small changes settles it. (a) Make the three inputs targets: each is short at this generality. Uniqueness of the vacuum of `A ⊗ B` follows from `Ker(L₀^A ⊗ 1 + 1 ⊗ L₀^B) = Ker L₀^A ⊗ Ker L₀^B` for positive operators; irreducibility of `A(E) ⊆ A(E′)′` for a strongly additive net with `⋁A(I) = B(H)` is `A(E)′ ∩ A(E′)′ = (A(E) ∨ A(E′))′ = ℂ1`; independence of `E` is the monotonicity argument of Proposition 5 (a). (b) Or state the headline and the Check with the recorded results named as what they are ("given that `A ⊗ B` is a conformal net and Proposition 5 of Kawahigashi–Longo–Müger, …"), and say in the Summary which part is proved here.

3. **F03** (P2) The route of the one theorem the roadmap proves uses the Clark–Ocone formula, which a roadmap on main states and the needs line of 3.2 omits

   The finiteness of `Z_(α,T)` in 3.2 is proved "through the Clark–Ocone representation and a martingale estimate" (line 453), and the needs line (line 462) lists only 3.1, StochasticCalculus §§1.2 and 1.4 and Mathlib's tilted measure. The work is scheduled from the needs lines, so 3.2 would be started with neither the Malliavin derivative nor the Clark–Ocone formula available, and a reader is told by omission that no roadmap supplies them. WienerChaosAndMalliavinCalculus, on main, states the Clark–Ocone formula as its §7.3 (for `F ∈ 𝔻^(1,2)` measurable for the Brownian σ-algebra, with needs StochasticCalculus §6.1), and the exponential-martingale estimate of Bley–Thomas §4 is stochastic calculus beyond §§1.2 and 1.4.

   The smallest change: add `WienerChaosAndMalliavinCalculus §7.3` to the needs line of 3.2 (with the section of StochasticCalculus that gives the exponential martingale bound the route uses, Layer 5's stochastic exponentials as I read its headings), to the layer's Dependencies paragraph, to the supplier contracts and to the plan's prerequisites of 3.2. Note that §7.3 there is stated for a real Brownian motion on `[0, T]`; the route needs it for three independent components, which the needs entry should say.

4. **F04** (P2) The route of the tensor law of the index in 4.5 cites VonNeumannAlgebras §11.4 for a tensor law of spatial derivatives that the section does not state

   The API item "Tensor products of expectations" (line 676) proves `(E₁ ⊗ E₂)⁻¹ = E₁⁻¹ ⊗ E₂⁻¹` "by the tensor laws of weights and spatial derivatives (VonNeumannAlgebras §§11.2 and 11.4)". §11.2 does state the tensor product of normal semifinite faithful weights with `σ_t^(φ⊗ψ) = σ_t^φ ⊗ σ_t^ψ`. §11.4, as it stands on main, defines operator-valued weights and the spatial derivative `dφ/dΨ` and proves its modular and support laws; it contains no tensor product of operator-valued weights and no identity `d(φ₁ ⊗ φ₂)/d(ψ₁′ ⊗ ψ₂′) = dφ₁/dψ₁′ ⊗ dφ₂/dψ₂′` (the word tensor does not occur in the section), and neither Subfactors §2.5 nor CategoricalOperatorAlgebras states them. So the route is written as if supplied, and the multiplicativity `Ind(E₁ ⊗ E₂) = Ind(E₁)Ind(E₂)`, on which Check 2 of 4.5 and the μ-index of a tensor product rest, has an input nobody owns: the object `E₁⁻¹ ⊗ E₂⁻¹` itself is not defined anywhere.

   The repair a design can make: state the two missing facts as API items of 4.5 with their own route (the tensor product of two operator-valued weights `T_i : (M_i)₊ → (N_i)^₊` as the operator-valued weight with `(ψ₁ ⊗ ψ₂)∘(T₁ ⊗ T₂) = (ψ₁∘T₁) ⊗ (ψ₂∘T₂)`, by Haagerup's theorem of Subfactors §2.5 and the modular groups of §11.2; and the tensor law of spatial derivatives, by their characterisation through the modular groups in §11.4), or plan them as a section the package adds at the end of VonNeumannAlgebras Layer 11 and cite that. Either way the needs line stays as it is and the sentence stops attributing the laws to §11.4.

**Summary.** The design is careful and almost all of it survives a computed pass: every constant of the polaron strand, every Check of the net, coherent-state and Grassmann strands, and the fifteen sampled targets agree with their sources. Changes are needed for four findings: one false scaling factor in an API item of 1.2 (the field of the dilated minimiser is `α^(5/2)φ(αx)`, not `α²φ(αx)`), a headline (complete rationality of tensor products) whose proof rests on three results the roadmap records and does not prove, a proof route in 3.2 whose main input (the Clark–Ocone formula) is owned by a roadmap on main and is missing from the needs line, and a route in 4.5 that cites a supplier section for a tensor law it does not state. There are seven small corrections and three format notes, none blocking.

## C01 — The citation of Brooks–Seiringer Part II for `m_LP` should say that its displayed Pekar potential is not the normalisation of 1.1

In 2.4 (line 373) the constant is defined "in the normalisation of 1.1 and 2.1" and cited to Brooks–Seiringer Part II, §1. That paper writes its Pekar functional with the potential `−2(−Δ)^(−1/2)Re φ` (BrooksSeiringer24 line 69), while its own Hamiltonian, Part I (1.2) and Brooks (1.5) use `−2v∗Re φ`; since `v∗ = 2√π(−Δ)^(−1/2)` (the kernel of `(−Δ)^(−1/2)` on `ℝ³` is `(2π²)⁻¹|x|⁻²`), the two functionals differ. The README's Check 4 of 2.4 already computes the factor `4π` for a fixed `ψ`. One clause after the citation ("whose displayed potential is to be read as `−2v∗Re φ`, as in Part I") saves a reader from taking the other functional.

## C02 — The minimal index of 4.5 is Kosaki's, and Kawahigashi–Longo–Müger §2, cited for it, defines the index by the Pimsner–Popa constant, which differs on `ℂ ⊂ M_n(ℂ)`

4.5 defines `Ind(E) = E⁻¹(1)` and cites Kawahigashi–Longo–Müger, §2 (line 667). That section defines `[M : N]_E` as the inverse of the best constant `λ` in `E(x) ≥ λx` (KLM01 lines 223–229). For `ℂ ⊂ M_n(ℂ)` with the normalised trace the best constant is `1/n` (test on a rank-one projection), so that definition gives `n`, while Check 1 of 4.5 gives `n²` for Kosaki's. The two agree for the infinite factors of nets, which is all the paper uses. Say so in one clause, or cite the paper for the name only.

## C03 — The μ-index of 4.9 is defined "for each `E`" by the minimal index of 4.5, which is defined for inclusions of factors only

4.9 defines `μ_A(E)` for every Möbius covariant net, and its first Check (line 803) notes that both algebras are factors "for split nets of factors". For a net outside that class `A(I₁) ∨ A(I₃)` need not be a factor as far as the text shows, and `E⁻¹(1)` is then an element of an extended centre, not a number in `[1, ∞]`. Restrict the definition to the nets for which both sides are factors, or say what value it takes otherwise.

## C04 — `MeasureTheory.Measure.tilted` tilts by a real-valued function, and `I_T` takes the value `∞`

3.2 (line 447) calls the path measure Mathlib's tilt of `W_T` by `αI_T`. `Measure.tilted μ f` takes `f : α → ℝ` (`Mathlib/MeasureTheory/Measure/Tilted.lean`), and is `0` when `exp ∘ f` is not integrable. Say that the tilt is by `α·(I_T).toReal`, which equals `αI_T` almost surely because `E I_T ≤ 2√2T < ∞`, and that the tilt is the stated measure once `Z_(α,T) < ∞`.

## C05 — The planned QuantumFoundations §8.6 speaks of "the joint spectrum of UnboundedOperators §2.5", which constructs the joint spectral measure and names no joint spectrum

UnboundedOperators §2.5 constructs the joint projection-valued measure of strongly commuting self-adjoint operators. The planned unit (line 1253) should define `σ(P, H)` as the support of that measure before taking the infimum over it, and say what `E(p)` is when no `(p, E)` lies in it (`+∞`), since the effective mass is then stated for a function `E : ℝ^d → ℝ`.

## C06 — "Body" and "soul" are attributed to sources that do not use the words

7.1 (line 1062) cites Bauerschmidt–Brydges–Slade §11.3.2 and Bauerschmidt–Crawford–Helmuth–Swan §2.1 after defining body and soul. Both speak of the degree-zero part of a form; neither uses either word (I searched both texts). The terms are standard in the supermathematics literature and come from the filed text; cite the two sources for the decomposition and say the names are the standard ones.

## C07 — The needs line of 3.3 puts the effective diffusion coefficient behind the polaron path measure, which only a Check uses

3.3 defines `σ²` for an arbitrary family of path measures; its needs line (line 482) lists 3.2 and StochasticCalculus §1.4, both used only in the Checks (the polaron family at `α = 0`, the bridge). As written, the definition is scheduled after the hardest target of the layer. Mark both as used by the Checks only, as 4.7 and 4.8 do for 4.3.

## N01 — NoncompactQuantumSymmetry P.5 is cited in the Conventions (the transform `F₁`) and is absent from the supplier contracts and the plan's suppliers; add the line, or cite QuantumFoundations §8.1 alone.

## N02 — `TauCeti.brownianBridge`, named in Check 3 of 3.3 for a bridge in `ℝ^d`, is real-valued (`TauCeti/Probability/BrownianMotion/Bridge/Basic.lean`); say the Check is formal at `d = 1` or that the bridge is taken componentwise.

## N03 — In 1.2 the locator "the paragraph on minimisers after the proof strategy of Theorem 1.1" points into the paragraph headed "Proof strategy of Theorem 1.1" of Brooks–Seiringer Part I, not after it.

## Questions for the author

- In 4.9, is `A(I₁) ∨ A(I₃)` a factor for every Möbius covariant net with unique vacuum, split or not? I could not decide it from the sources read; C03 depends on the answer.
- In 2.2 the fibre energy is `inf σ(H(p))` pointwise in `p`, and the recorded statement equates it with the infimum over the joint spectrum, a closed set. The two agree when `p ↦ inf σ(H(p))` is lower semicontinuous. Is that part of what is recorded from Brooks, §1?

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: `v∗v = |x|⁻¹`, `F₁v`, `‖v^Λ‖²` | Riesz constants in `ℝ³` | `c₁ = 2π²`, `c₂ = 4π`; `∫|x−y|⁻²|y|⁻²dy = 4π⁴/(4π)|x|⁻¹ = π³|x|⁻¹`; `F₁v = 2π²/((2π)^(3/2)π^(3/2)|p|) = (√2π|p|)⁻¹`; `4πΛ/(2π²) = 2Λ/π` | true | none |
| 1.1 scaling `e_Pek(α) = α²e_Pek(1)` | `ψ_λ`, `λ = α`; opposite dilation | `λ²‖∇ψ‖² − αλD`; at `λ = α`: `α²(‖∇ψ‖² − D)`; at `λ = 1/α`: `α⁻²‖∇ψ‖² − D` | true | none |
| 1.1 Check 2, wrong kernel | `(−Δ)^(−1/2)` kernel `(2π²)⁻¹|x|⁻²` | `I₁∗I₁ = (4π)⁻¹|x|⁻¹` | true | none |
| 1.2 field of `ψ_α` | `α = 4` | `√α·α²φ(αx) = 32φ(4x)` against the stated `16φ(4x)` | **false** | R01 |
| 1.2 sample: Lieb's theorem as restated | Brooks–Seiringer Part I lines 114–118; Brooks line 84 | minimisers are translates and phases of one pair with radial field | locator holds | N03 |
| 2.1 scaling law `(κ, ν, γ) ↦ (λ²κ, ν, λ^(1/2)γ)` | `λ = α` on `(1, 1, √α)`; `λ = 1/√2` | `(α², 1, α) = α²·(1, α⁻², α⁻¹)`; `(1/2, 1, √(α/√2))` | true | none |
| 2.1 classical replacement | coherent vector `z = αφ` | `a_α(f)Ω_φ = ⟨f, φ⟩Ω_φ`; `α⁻²⟨N⟩ = ‖φ‖²` | true | none |
| 2.2 zero-coupling fibre | vacuum, `n ≥ 1` phonons | `κ|p|²`; `inf = nν` at `Σk_i = p`; `E(p) = min(κ|p|², ν)` | true | none |
| 2.3 unit relations | `γ = 0` | `M_eff = 1/(2κ)`: `1/2`, `1/2`, `1`; `1/2 = ½·1` | true | none |
| 2.4 sample: `m_LP`, Check 4 | Brooks line 84; Part II line 71; `‖∇(v∗ρ)‖²` | `(2/3)‖∇φ_Pek‖²` in both; `⟨ρ, −Δ(|·|⁻¹∗ρ)⟩ = 4π‖ρ‖²`; `(8πα/3)‖ψ‖₄⁴`; with `(−Δ)^(−1/2)`: `(2α/3)‖ψ‖₄⁴` | true; source slip | C01 |
| 3.1 sample: `I_T`, Checks | Sellke (1.2) line 48; Lipschitz path; Gaussian mean; `B ↦ cB` | both time orders, coupling `α`; integrand `≥ e^(−T)/(L|t−s|)`; `E|Z|⁻¹ = √(2/π)`, `E I_T ≤ 2T√(2/π)Γ(1/2) = 2√2T`; `I_T/c` | true | none |
| 3.2 sample: finiteness and its route | Bley–Thomas Theorem 2.2 (lines 255–279) with `d = 3`, `θ = 1`, `f(r) = 2αe^(−r)` | `∫₀ᵀ∫₀ᵗ f(t−s)|X_t−X_s|⁻¹ = αI_T`; bound (2.9) finite for `1 ≤ θ < 2`, `d > 1` | true; route input unlisted | R03, C04 |
| 3.4 pairing of `H^F_α` with the ordered-time tilt | Dybalski–Spohn (2.5)–(2.7), `g = (√2π|k|)⁻¹` | weight `exp((α/2)∫∫|q(s)−q(s′)|⁻¹e^(−|s−s′|))`, equal to `α∫∫_(s<t)`; Sellke's measure is `Q_(2α,T)` | true | none |
| 4.1 Checks | `r(π)`; `f∘r(∓t)` on `zⁿ` | upper to lower arc; eigenvalues `e^(∓int)`, so `L₀ = ∓n` | true | none |
| 4.2 sample: axioms, recorded properties | Gui (a)–(e), (1)–(4) (lines 352–373); CKLW §3.3 (1)–(7) (lines 756–778) | vacuum fixed by `PSU(1,1)`; type `III₁` or `ℂ` dichotomy at (7) | locators hold | none |
| 4.2 Check 4 (two vacua) | `A ⊕ A` on `H₀ ⊕ H₀` | invariant vectors `(Ω, 0)`, `(0, Ω)`; `(Ω, Ω)/√2` cyclic | true | none |
| 4.3 sample: tensor net | CKLW (36)–(38) and the sentence after (38) | algebras, vacuum, `U₁ ⊗ U₂`; net property asserted there | locators hold | R02 |
| 4.4 sample: representations | Gui lines 374–376; Kawahigashi §3.2 lines 737–748 | compatible normal representations on a separable space | locators hold | none |
| 4.5 Checks | `ℂ ⊂ M₂`, `h = diag(1/5, 4/5)`; corner inclusion | `Tr(h⁻¹) = 5 + 5/4 = 25/4`; `(t(1−t))⁻¹ > 4`, minimal `4` (Subfactors §2.5 Checks) | true | C02 |
| 4.5 tensor law of the index | supplier sections opened | §11.2 has `σ^(φ⊗ψ)`; §11.4 has no tensor statement | route unsupplied | R04 |
| 4.6 sample: dimension, braiding | Kawahigashi lines 560–563, 764–770, 802–803, Theorem 3.11 | `d(λ) = [M : λ(M)]^(1/2)`; localisation in `I₀`; independence of `I₀`; `ε⁺(λ, μ) = ε⁻(μ, λ)*` | locators hold | none |
| 4.7 sample: split property | CKLW (42) line 838; KLM lines 230–235 | type I factor between; equivalence "if the `A(I)` are factors"; trace-class criterion | locators hold | none |
| 4.10 sample: definition, recorded theorem | CKLW lines 863–866; KLM Definition 8, Theorem 33, Corollary 37; Kawahigashi Theorem 3.20 | split, strongly additive, finite index; `μ_A = Σd(ρ_i)²`; nondegenerate braiding | locators hold | none |
| 4.10 Check 2 (headline) | inputs traced | three recorded inputs; without them `μ_(A⊗B)(E) ≤ μ_A(E)μ_B(E)` | unsupported as stated | R02 |
| 5.1 Check 2 | Virasoro, `c < 0` | `[L₂, L₋₂] = 4L₀ + c/2`, `‖L₋₂Ω‖² = c/2` | true | none |
| 5.2 covariance and vacuum | `e^(itL₀)a_ne^(−itL₀)`; `(f_t)^_n`; `Ω_n` | `e^(−int)a_n`; `e^(−int)f̂_n`; `δ_(n,0)`, so `Y(Ω, f) = f̂₀` | true | none |
| 5.3 sample: `A_V`, strong locality, the theorem | CKLW (114), Definition 6.7, Theorem 6.8, lines 2106–2110 | generated by `Y(a, f)`, `supp f ⊂ I`; `A(I) ⊂ A(I′)′`; simple and strongly local gives an irreducible conformal net; `e^(2πiL₀) = 1` | locators hold | none |
| 6.1 sample | Lieb–Solovej §2 and Appendix A; Nicola–Riccardi–Tilli lines 100–126 | `H_M = P_M(ℂ^N)^(⊗M)`; coherent states `|⊗^M v⟩⟨⊗^M v|`; `N = M = 2`: rank `2` against rank `≤ 1` | true | none |
| 6.2 sample | Nicola–Riccardi–Tilli (2.2), (2.3) | `u(R) = ⟨⊗Rv₀|ρ|⊗Rv₀⟩`; `dim·∫u dR = 1`; `M = 0`: `u ≡ 1` | true | none |
| 6.3 sample | Lieb–Solovej (1), Theorem 2.1; qubit | `|R₁₁|²` uniform on `[0, 1]`; `∫₀¹ −t log t dt = 1/4`; `2·1/4 = 1/2` | true | none |
| 7.2 sample | Bauerschmidt–Crawford–Helmuth (1.11); Bauerschmidt–Crawford–Helmuth–Swan (2.2); Bauerschmidt–Brydges–Slade §11.3.2 | `√(1 − 2ξη) = 1 + ½(−2ξη) = 1 − ξη`; `(1 − ξη)(1 + ξη) = 1`; Taylor definition about the degree-zero part | true | C06 |
| 7.3 Gaussian integrals | one and two sites; `n = 1, 2` Pfaffian | `∂_η∂_ξ(Aξη) = A`; `ξ₁η₂ξ₂η₁ = −ξ₁η₁ξ₂η₂`, top coefficient `A₁₁A₂₂ − A₁₂A₂₁`; `A₁₂`; `A₁₂A₃₄ − A₁₃A₂₄ + A₁₄A₂₃` | true | none |
| Planned QuantumFoundations §8.5 | Lee–Low–Pines conjugations | `e^(ix·P)v_x = v`; `e^(ix·P_f)(P + P_f)e^(−ix·P_f) = P`; `F₁` turns it into `p` | true | none |
| Planned QuantumFoundations §8.6 | `|p|`, `|p|⁴`, `|p|²(2 + sin(1/|p|))` | `0`; `∞`; quotient in `[1/6, 1/2]` | true | C05 |

## Verified sound

- Dependency check, run on the design: `candidate: MathematicalQuantumTheoryDictionary is not in the merge order yet; checked as if placed after ZerosOfEllipticLFunctions (the intake inserts it when its design is accepted)`; `depcheck: 96 roadmaps, 423 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SegalBargmannSpaceAndCoherentStates`; `sections: 0 finding(s)`.
- Supplier citations resolved, 22 roadmaps and 46 sections or layers: every cited heading exists on main (QuantumFoundations §§3.3, 6.1–6.4, 7.2, 8.1, 8.2; UnboundedOperators §§2.3, 2.5, 4.7, 5.1; SchrodingerOperatorsAndSpectralTypes §§2.1, 2.3 and Layers 2, 4; PDE Layer 1; RieszPotentialTheory §1.2; CriticalDispersiveScattering §1.2; StochasticCalculus §§1.2, 1.4; VonNeumannAlgebras Layers 1–4, 10 and §§11.2–11.4; Subfactors Layer 1, §§1.2, 2.4, 2.5; CategoricalOperatorAlgebras CA1a, CA2a, CA9; RelativisticQuantumFieldTheory §§4.2, 4.4, 4.6; BraidedFusionAndModularData §§0.1, 1.2; VertexOperatorAlgebrasAndTensorCategories Layers 0, 1; GeometricTopology §3.1, which defines `Diff⁺(M)`; BallQuotientsAndComplexHyperbolicLattices §1.6; RepresentationTheory/CompactGroups §§0.1, 2.3; GeometricQuantization §5.2; TimeFrequencyAnalysis §4.4; QuadraticMajoranaHamiltonians Layer 1; SymplecticFieldTheory §0.3; NoncompactQuantumSymmetry P.5), or at the head of the open pull request that adds SegalBargmannSpaceAndCoherentStates (§§3.2, 3.3 and the Husimi Example of Layer 3). Content opened and matched for the witnesses the README quotes: QuantumFoundations §6.4 (`a(ie)e = −iΩ`), §8.1 (`F₁` fixes `e^(−|x|²/2)`), Subfactors §2.5 (`25/4`, the corner inclusion), VonNeumannAlgebras §11.3 (the commutation theorem), SegalBargmannSpaceAndCoherentStates §3.3 (`π⁻¹`, and `(2π)⁻¹` giving `½`). The one section that does not state what is used is R04.
- Planned additions: both `gaps` entries name QuantumFoundations Layer 8, a layer main has, whose last section is 8.4, so 8.5 and 8.6 are free there and at the head of the open revision of that roadmap; neither id is mentioned in its README. The statements are general (any `d ≥ 1`; any strongly commuting `P` and semibounded `H`), are stated nowhere on main or at an open head (searches for the Lee–Low–Pines transformation, total momentum of a coupled system and effective mass found none), and the README lists both under that supplier as sections it adds.
- Library names opened at the pins: `TauCeti.Probability.IsBrownian` (`TauCeti/Probability/BrownianMotion/Vector/InnerProduct.lean`), `TauCeti.brownianBridge`, `SymmetricPower.finrank_eq_choose`, `TauCeti.SU2.isIrreducible_symPower` (`TauCeti/RepresentationTheory/SU2/Irreducible.lean`), `Matrix.pfaffian`, `TauCeti/Topology/Algebra/UnitaryGroup.lean`; Mathlib `MeasureTheory.Measure.tilted`, `TemperedDistribution.MemSobolev`, `MeasureTheory.Measure.integral_fun_norm_addHaar`, `ProbabilityTheory.IsBrownianReal`, `taylorWithinEval`, `fourierCoeff`, `LinearPMap.closure`, `Real.negMulLog`, `CliffordAlgebra.contractLeft`, `ExteriorAlgebra.gradedAlgebra`, `Matrix.specialUnitaryGroup`. All exist.
- Duplication audit by object: conformal net, Möbius covariant net, split property, strong additivity, μ-index, complete rationality, Pekar functional, Fröhlich Hamiltonian, polaron, Berezin integral, Husimi function, Wehrl entropy, `SU(N)` coherent states, Grassmann algebra with body and soul, smeared vertex operators and unitary vertex operator algebras are defined by no roadmap on main and no open roadmap pull request. The minimal index is Subfactors §2.5's for II₁ factors and is stated here for factors of any type, which the README says; the Glauber Husimi density is the Example of SegalBargmannSpaceAndCoherentStates and is cited.

Overlap check: read HartreeFockTheory, QuantumFoundations (main and its open revision), QuantumHarmonicOscillator, OperatorAlgebraDynamics, RelativisticQuantumFieldTheory, Subfactors, SegalBargmannSpaceAndCoherentStates; shared objects: the minimal index (owner Subfactors for II₁ factors, this roadmap for the general statement, cited both ways), Glauber coherent states and their Husimi density (owner SegalBargmannSpaceAndCoherentStates), Haag–Kastler nets (owner RelativisticQuantumFieldTheory), total momentum and effective mass (owner QuantumFoundations, by the planned sections); nothing with two owners.

- Organisation: the layers are worked back from the four groups of definitions; Layers 1–3, 4–5, 6 and 7 are independent, and inside each the order is forced by the needs lines (2.4 needs 1.2 and 2.3; 5.3 needs 4.2 and 5.2). No layer is named after a source's chapter.
- Headline statements (Summary): Pekar scaling (1.1, 1.2, 2.4: verified, R01 apart); fibres at zero coupling and unit independence (2.2, 2.3: verified); polaron path measures (3.2: verified, R03 on its needs); complete rationality of tensor products (4.10: R02); coherent states and Berezin integrals (6.2, 6.3, 7.3: verified).

Downstream use: the Landau–Pekar formula `α⁻⁴m_eff(α) → m_LP` (Brooks, Theorem 1.1, with Brooks–Seiringer Part II), 6 clauses: strong-coupling Hamiltonian → 2.1; total momentum → planned QuantumFoundations §8.5; fibre energy `E_α(p)` → 2.2 with UnboundedOperators §2.5; effective mass → 2.3 with planned §8.6; `φ_Pek` → 1.2; `m_LP` → 2.4.

Downstream use: Sellke's bound `m_eff(α) ≥ cα⁴/(log α)⁶`, 4 clauses: `I_T` → 3.1; `P̂_(α,T)` → 3.2; `σ²` → 3.3; `m_eff` → 3.4 (Check 4 gives the factor 2 between Sellke's coupling and the ordered-time one).

Downstream use: a completely rational conformal net and its representation category (Gui; Kawahigashi–Longo–Müger, Theorem 33), 7 clauses: conformal net → 4.2; representation → 4.4; `Rep(A)`, `d(π)` → 4.6 with 4.5; split → 4.7; strongly additive → 4.8; μ-index → 4.9; completely rational → 4.10. For the tensor-product headline three clauses have no provider (R02) and one route input none (R04).

Downstream use: the Lieb–Solovej inequality and its cases of equality, 4 clauses: `H_M` and coherent states → 6.1; density operator → QuantumFoundations §3.3; Husimi function → 6.2; `∫Φ(u)dR` → 6.3.

Downstream use: the fermionic expectation of the arboreal gas (Bauerschmidt–Crawford–Helmuth, (1.11)–(1.13)), 3 clauses: `z_x = √(1 − 2ξ_xη_x)` → 7.2; `1/z_x` → 7.2; the Grassmann integral → 7.3.

Source independence: 21 passages compared with 13 sources, none shared (the axioms of a net and the energy bound are lists the mathematics forces); largest share CKLW18, about 27 of 123 locators; contents compared with CKLW18 (chapters 3, 5, 6 against sections 4.1–4.3, 4.7–4.10, 5.1–5.3): independent, since Layer 4 also holds 4.4–4.6 from other sources and the order 5.1 → 5.2 → 5.3 is forced by the needs lines.

Research link: the definitions are those in which Brooks–Seiringer (2024) and Brooks (2026) state the Landau–Pekar formula, Sellke (2024) the quartic lower bound, Gui (2026) strong braiding for conformal nets, Nicola–Riccardi–Tilli (2026) equality in the Lieb–Solovej inequality, and Bauerschmidt–Crawford–Helmuth (2024) the arboreal-gas transition; README Downstream consumers and the sources read.

Scope: mainstream mathematics — headline sources verified from their DOI records: Publ. Math. IHÉS 140 (2024); Duke Math. J. 173 (2024) and 175 (2026); Invent. Math. 237 (2024), 244 (2026), 246 (2026); Mem. AMS 254 (2018) and Comm. Math. Phys. 219 (2001) as the manifest records. Mathematical physics with theorems.

- Process residue and private material: no pull-request number, date, job id or machine path in the README, the plan or the manifest. No `set_option`, no sorry'd data (a design has no Lean file; this lane does not elaborate).

Filed text: 26 entries compared (21 definitions; scope, builds-on, rules, why, sources); departures: none. Two filed sentences are carried in corrected or narrowed form, and I agree with both on the mathematics: the free fibre energy `P²/2` of the filed effective-mass Check 2 is `min(|P|²/2, 1)` (the one-phonon sector gives `1` at `|P| > √2`), and the filed equivalence in the split property is recorded for nets of factors, as its source states it. The filed text is board issue 41469.

## Not verifiable

- Spohn (1987) is recorded as uncertified and was not read; the README cites it only through Dybalski–Spohn and Sellke, which were read.
- Lieb's uniqueness theorem and Lieb–Yamazaki's bound were checked only as restated in Brooks–Seiringer Part I, Brooks and Seiringer (the remark after (1.25) gives the two-sided form bound); the originals are not in the manifest and are not cited directly.
- The venues of CKLW18 and KLM01 were taken from the manifest, not from the publishers.
- Elaboration: not available in this lane, and a design has no Lean file.
- Automatic checks set aside as false positives: the lead that QuantumFoundations has no section 8.6 is the planned addition, not a missing citation.

## Source issues

- **Misprint** in BrooksSeiringer24 at §1, the definition of the Pekar functional before Theorem 1.1, printed p. 2: the source says the potential is minus twice the inverse square root of the Laplacian applied to the real part of the field; it should be minus twice the convolution with the coupling function of its own Hamiltonian, which is `2√π` times larger; affects a stated result (the constant `m` as displayed).
- **Misprint** in Sellke24 at §1, the Hamiltonian displayed before (1.1), printed p. 1: the source says the coupling function is `|k|⁻¹` with strength `√α`; it should carry the constant for which the path weight is `α` times the double integral of (1.2), namely `(√2π|k|)⁻¹` with strength `√(2α)`; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "37fe561efab4fa5a60ca7cf082bc5910a1e81a44", "job": "REV-DESIGN-MathematicalQuantumTheoryDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->

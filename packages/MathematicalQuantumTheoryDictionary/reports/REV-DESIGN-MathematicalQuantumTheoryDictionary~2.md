<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43685#issuecomment-8019433104 -->
Review (claude) of e3ccd6c

Verdict: needs_changes

**Source independence:** 14 passages compared with 10 sources, none shared (the net axioms and the energy bound are lists the mathematics forces); largest share CKLW18, 28 of about 130 locators; contents compared with CKLW18 (chapters 3, 5, 6 against 4.1–4.3, 4.7–4.10, 5.1–5.3): independent, Layer 4 also holding 4.4–4.6 from other sources and the order 5.1 → 5.2 → 5.3 being forced by the needs lines.

**Research link:** the definitions are those in which Brooks–Seiringer (2024) and Brooks (2026) state the Landau–Pekar formula, Sellke (2024) the quartic lower bound, Gui (2026) strong braiding for conformal nets, Nicola–Riccardi–Tilli (2026) equality in the Lieb–Solovej inequality, and Bauerschmidt–Crawford–Helmuth (2024) the arboreal-gas transition; README Downstream consumers and the sources read.

**Scope:** mainstream mathematics — Publ. Math. IHÉS 140 (2024); Duke Math. J. 173 (2024), 175 (2026); Invent. Math. 237 (2024), 244 (2026), 246 (2026); Mem. AMS 254 (2018); Comm. Math. Phys. 219 (2001): from the DOI records of the manifest, verified in the first round and not fetched again. Mathematical physics with theorems.

1. **F01** (P2) The planned effective-mass section states `M_eff = 1/E_r″(0)` for every `E_r` twice differentiable at `0` with `E_r″(0) > 0`, which fails when `E_r′(0) ≠ 0`

   In the supplier contracts, in the unit planned as QuantumFoundations §8.6 (README line 1317), the sentence reads: for rotation-invariant `E(p) = E_r(|p|)` with `E_r` twice differentiable at `0` and `E_r″(0) > 0`, `M_eff = 1/E_r″(0)`. The package stage writes this sentence into QuantumFoundations, and 2.3 takes its effective mass from that section, so an implementer would state a false lemma in a supplier.

   Take `E_r(r) = r + r²`, that is `E(p) = |p| + |p|²`. Then `E_r` is twice differentiable at `0`, `E_r″(0) = 2 > 0`, `E(p) > E(0)` for `p ≠ 0`, and the quotient of the definition in the same unit is `|p|²/(2(|p| + |p|²)) = |p|/(2(1 + |p|)) → 0`, so `M_eff = 0`, not `1/2`. The unit's own Check `E(p) = |p|` gives `0` already shows that a linear term decides the limit; that Check has `E_r″(0) = 0` and so does not meet the sentence. Dybalski–Spohn (1.7), cited for it, define the inverse effective mass as `E_r″(0)` for the fibre energy of their models, where `E` is real analytic in `P` near `0` (their paragraph before (1.9)) and the first-order term vanishes by rotation invariance; the plan's entry for this unit has the correct wording ("rotation-invariant twice-differentiable `E`").

   The smallest change: in the README sentence, put the differentiability on `E` ("for rotation-invariant `E` twice differentiable at `0` as a function of `p`, so that `E_r′(0) = 0`, with `E_r″(0) > 0`"), or add the hypothesis `E_r′(0) = 0`. On the instance above the hypothesis fails, as it must; on `E(p) = c + |p|²/(2m)` the sentence gives `m`. The instance `|p| + |p|²` would serve as a negative-control Check beside `|p|`.

**Summary.** The four findings of the first round are repaired, and the repaired passages survive a computed pass: the scaling of the Pekar pair, the derivation of the tensor-product headline from two named recorded results, the route of the partition-function theorem with its inputs, and the planned Subfactors section. One finding remains, in a passage the repair rewrote: the planned QuantumFoundations section on the effective mass states `M_eff = 1/E_r″(0)` without the hypothesis `E_r′(0) = 0`, and `E(p) = |p| + |p|²` refutes it. It is a one-clause change. There is one small correction and two format notes, none blocking.

## C01 — The route of the planned Clark–Ocone section applies WienerChaosAndMalliavinCalculus §7.2 "for each coordinate", but §7.2 is about processes adapted to the filtration of one real Brownian motion

In the unit planned as WienerChaosAndMalliavinCalculus §7.4 (README lines 1358–1362) the divergence of an adapted `ℝ^d`-valued process is identified with its Itô integral by "§7.2 for each coordinate". Layer 7 of that roadmap, as its opening says, specialises to one real Brownian motion, and §7.2 concerns processes adapted to that motion's filtration. The `j`-th coordinate of a process adapted to the filtration of `(B¹, …, B^d)` is not adapted to the filtration of `B^j` alone (`u_t = B²_(t/2)·e₁`), so §7.2 does not apply to it as stated. What is used is the argument of §7.2 run with the joint filtration: for `u = G·1_((a,b])·e_j` with `G` measurable at time `a`, `δ(u) = G(B^j_b − B^j_a) − ⟨DG, u⟩` and `D_t^(j)G = 0` for `t > a`. The unit should state that identification for the `d`-dimensional motion as its first step (the statement itself is right, and Bley–Thomas (A.7) gives it for `d` dimensions). The same sentence cites StochasticCalculus §6.1 for the martingale representation of functionals of `B`; see the question below.

## N01 — In 2.1 (line 266) and in the manifest entry for Seiringer, "the remark after (1.25)" is the paragraph that follows (1.26); cite it as the remark after (1.26).

## N02 — The README speaks of "the filed text" (2.2, line 318) and "the filed rule" (4.5, line 705), which a reader of the roadmap cannot resolve; say "the strong-coupling fibre" and give the reason for 4.5 without naming a rule.

## Questions for the author

- StochasticCalculus §6.1 proves the L² martingale representation through Hermite products of the increments of one motion on a grid. Does it cover a Brownian motion in `ℝ^d` with its joint filtration, which the planned §7.4 needs? I could not settle it from the section's text; if not, the planned unit needs the vector form as a stated input.
- 7.1 calls body and soul "this roadmap's names". They are, as far as I know, the usual terms of the supermathematics literature (DeWitt, Rogers); I opened neither text. If so, "the usual names in the literature on supermanifolds" would be more accurate.

## Earlier findings, one by one

- **F01 (field of the dilated minimiser): repaired.** 1.2 now reads "the field of `ψ_α` is `x ↦ α^(5/2)φ(αx)`", with the two-line derivation, and has the Check on the pair. Recomputed: `‖φ_α‖² = α⁵·α⁻³‖φ‖² = α²‖φ‖²`; cross term `α^(1/2+5/2+2−3) = α²`; `‖∇ψ_α‖² = α²‖∇ψ‖²`; so `E_α(ψ_α, φ_α) = α²E_1(ψ, φ)`; `‖∇φ_α‖² = α^(5+2−3) = α⁴`. No other occurrence of the dilated field in the README or the plan.
- **F02 (tensor products of completely rational nets): repaired.** The Summary says "This rests on two results the roadmap records from the literature … without them the roadmap proves that the split property and strong additivity pass to the tensor product and that its index … is at most the product of theirs", and Check 2 of 4.10 opens "By two recorded results". The derivation holds: `A(E)′ ∩ A(E′)′ = (A(E) ∨ A(E′))′`, so irreducibility is `A(E) ∨ A(E′) = B(H_A)`; the join for `A ⊗ B` contains `B(H_A) ⊗ 1` and `1 ⊗ B(H_B)`; finite index gives an expectation on each factor, irreducibility makes each unique, and 4.5 multiplies the indices. Kawahigashi–Longo–Müger, Proposition 5 (b), is as cited (KLM01 line 305).
- **F03 (Clark–Ocone in the route of 3.2): repaired.** The needs line of 3.2 now lists "StochasticCalculus §§1.2, 1.4 and 5.4; WienerChaosAndMalliavinCalculus §7.3 and WienerChaosAndMalliavinCalculus Layer 7 (its section on the Clark–Ocone formula for a Brownian motion in `ℝ^d`, which this roadmap adds)", and the plan has the entry. StochasticCalculus §5.4 does state "the nonnegative supermartingale expectation bound" and Novikov's criterion; Bley–Thomas Lemma 4.1, Lemma 4.2, (A.1) and (A.7) are where the README says (BleyThomas17 lines 623, 691, 1485, 1525). The request for the unit itself is closed.
- **F04 (tensor law of spatial derivatives): repaired.** The API item of 4.5 now cites "Subfactors §2.7, the section this roadmap adds at the end of Subfactors Layer 2", and no longer attributes the law to VonNeumannAlgebras §11.4. The planned unit is reviewed below.
- **Small corrections C01–C07 and format notes N01–N03 of the first round:** all applied. C01: 2.4 says the displayed potential "is to be read as `−2v∗Re φ`" (BrooksSeiringer24 line 69 against Brooks26 line 62). C02: 4.5 cites Kawahigashi §2.4 for the definition (Kawahigashi15 lines 379–388 support it) and Kawahigashi–Longo–Müger for the name. C03: 4.9 is "defined at each `E` for which `A(E)` and `A(E′)` are factors". C04: 3.2 tilts by `α·(I_T).toReal`. C05: the joint spectrum is defined as a support and `E(p) = ∞` above an empty fibre. C06: 7.1 cites the two sources for the decomposition only. C07: the needs line of 3.3 is Mathlib alone. N01–N03 as the repair says.

## Planned supplier additions

- **QuantumFoundations §8.5 (total momentum).** General (`d ≥ 1`); QuantumFoundations is on main and its Layer 8 ends at 8.4, also at the head of its open revision; stated nowhere on main or at an open head (search for Lee–Low–Pines: no match); listed under the supplier as added. Computed: `e^(ix·P)v_x = v`; `e^(ix·P_f)(−i∇_x)e^(−ix·P_f) = −i∇_x − P_f`, so the total momentum becomes `−i∇_x` and then `p`.
- **QuantumFoundations §8.6 (effective mass).** Same checks pass, R01 apart.
- **WienerChaosAndMalliavinCalculus §7.4.** General (`F ∈ 𝔻¹,²`, any `d`); the roadmap is on main, Layer 7 ends at 7.3 there and at the head of the open pull request that changes it; no roadmap states the `d`-dimensional formula; listed as added. Check recomputed: `F = |B_T|²`, `D_t^(j)F = 2B_T^j`, conditional expectation `2B_t^j`, `E F = dT`. C01 concerns its route.
- **Subfactors §2.7.** General (inclusions of von Neumann algebras, no factor or trace hypothesis); Subfactors is on main, Layer 2 ends at 2.6 and no heading or citation there uses 2.7; no roadmap states a tensor product of operator-valued weights (search: no match); listed as added. Subfactors §2.5 states Haagerup's theorem and the relation `d(ψ′ ∘ E⁻¹)/dφ = dψ′/d(φ ∘ E)` in the form the unit uses. The existence step holds: `σ^((ψ₁∘T₁)⊗(ψ₂∘T₂))` restricts on `N₁ ⊗̄ N₂` to `σ^(ψ₁) ⊗ σ^(ψ₂)`. Check recomputed: `Tr(diag(5, 5/4)) = 25/4`, `Tr(diag(2, 2)) = 4`, product `25`, sum `41/4`.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: `v∗v`, `F₁v`, `‖v^Λ‖²` | Riesz constants in `ℝ³` | `c₁ = 2π²`, `c₂ = 4π`; `∫|x−y|⁻²|y|⁻²dy = 4π⁴/(4π) = π³|x|⁻¹`; `F₁v = 2π²/(2^(3/2)π³|p|) = (√2π|p|)⁻¹`; `4πΛ/(2π²) = 2Λ/π` | true | none |
| 1.1 completing the square, scaling, sign | `w = v∗|ψ|²`; `ψ_λ`, `λ = α` | `‖φ‖² − 2√αRe⟨φ, w⟩ = ‖φ − √αw‖² − αD`; `λ²‖∇ψ‖² − αλD`, at `λ = α`: `α²(‖∇ψ‖² − D)`; negative for `λ < αD/‖∇ψ‖²` | true | none |
| 1.1 well defined | Hardy–Littlewood–Sobolev exponents | `ρ ∈ L^(6/5)`: `5/6 + 2/3 − 1 = 1/2`; `φ ∈ L²`: `v∗φ ∈ L⁶` | true | none |
| 1.2 field of `ψ_α`, pair Check | `α = 4`; exponents | `√4·4²φ(4x) = 32φ(4x)`; `α²`, `α²`, `α²`, `α⁴`; wrong power: `α`, `α³` | true | none (F01 repaired) |
| 2.1 domain bound, scaling law | `(1, 1, √α)` scaled by `α⁻²`, then `λ = α`; `λ = 1/√2`; `u_λv_(λx)` | `(α⁻², α⁻², α^(−3/2)) → (1, α⁻², α⁻¹) = h_α`; `(1/2, 1, √(α/√2))`; `λ^(3/2)·λ⁻² = λ^(−1/2)` | true | none |
| 2.1 classical replacement | coherent vector of `αφ` | norm `e^(−α²‖φ‖²)Σα^(2n)‖φ‖^(2n)/n! = 1`; `a_α(f)Ω_φ = ⟨f, φ⟩Ω_φ`; `α⁻²⟨N⟩ = ‖φ‖²` | true | none |
| 2.2 fibre decomposition, zero coupling | conjugations; `n`-phonon sectors | `(−i∇_x − P_f)² → (p − P_f)²`; `κ|p|²` and `inf = ν`; `min(|p|², α⁻²)`, whose threshold `α⁻²` is that of Brooks–Seiringer Part II (1.1) | true | none |
| 2.3 unit relations | zero coupling | `α²min(p²/α², α⁻²) = min(p², 1)`; `E^F(√2p) = min(p², 1)`; `M_eff`: `1/2`, `1/2`, `1`; `1/2 = ½·1` | true | none |
| 3.2 tilt and route | `α = 0`; Hölder with `p`, `q = p/(p−1)` | `tilted 0 = W_T`; `(p/2)·q = p²/(2(p−1))`, exponent `1/q = 1 − 1/p`; `f(r) = 2αe^(−r)` gives `αI_T` | true | none (F03 repaired) |
| 3.2 `A = αI_T ∈ 𝔻¹,²` | Bley–Thomas A.1 criterion `θ < d/2` | `1 < 3/2` | true | none |
| 3.3 definition and Checks | `W_T`; `√c B`; bridge | `E|B_T|² = dT`, `σ² = 1`; `c`; `0` | true | none |
| 3.4 pairing and couplings | zero coupling; Sellke (1.2) | `min(|P|²/2, 1) = |P|²/2` for `|P| ≤ √2`; both time orders at `α` is ordered times at `2α` | true | none |
| 4.2 definition and Check 4 | Gui (a)–(e); `A ⊕ A` | invariant vectors `(Ω, 0)`, `(0, Ω)`; `(xΩ, yΩ)` dense | true | none |
| 4.4 Check 3 | vacuum representation | `⋂A(I)′ = (⋁A(I))′` | true | none |
| 4.5 index, Pimsner–Popa remark, tensor law | `ℂ ⊂ M_n`, rank-one `p`; `h = diag(1/5, 4/5)` | `tr(p) = 1/n`, constant `1/n`, index `n` against `n²`; `25/4`; `25 = (25/4)·4` | true | none (F04 repaired) |
| 4.6 dimension, braiding | Kawahigashi §2.7, Theorem 3.11 | `d(λ) = [M : λ(M)]^(1/2)`; automorphism: `1` | true | none |
| 4.9 restriction to factors | irreducible inclusion; split irreducible nets (CKLW after (44)) | centres in `A(E)′ ∩ A(E′)′ = ℂ`; both sides type III₁ factors | true | none |
| 4.10 Check 2 (headline) | trivial `B`; general | `μ_(A⊗ℂ) = μ_A`; join contains `B(H_A) ⊗ 1` and `1 ⊗ B(H_B)`; `Ind(E₁ ⊗ E₂) = μ_Aμ_B` | true | none (F02 repaired) |
| 5.2 covariance, vacuum, bounds | `[L₀, a_n] = −na_n`; `Ω_n`; CKLW (100), (105)–(108), Proposition 3.2 | `e^(−int)a_n` and `(f_t)^_n = e^(−int)f̂_n`; `Y(Ω, f) = f̂₀`, unshifted modes `f̂₋₁`; `√(c/2)(|n|+1)^(3/2)` | true | none |
| 6.2 Husimi function; 6.3 qubit | resolution of the identity; `M = 0`; `|R₁₁|²` uniform | `∫u dμ = Tr ρ = 1`, `∫u dR = 1/dim`; `u ≡ 1`; `2∫₀¹(−t log t)dt = 1/2` | true | none |
| 7.1 nilpotency, parity | `N = 4` | `(ξ₁ξ₂ + ξ₃ξ₄)² = 2ξ₁ξ₂ξ₃ξ₄`, cube `0`, `⌊4/2⌋ + 1 = 3`; odd element squares to `0` | true | none |
| 7.3 Gaussian integral (headline) | one site; two sites | `∂_η∂_ξ(Aξη) = A`; `A₁₁A₂₂ − A₁₂A₂₁` | true | none |
| Planned QuantumFoundations §8.6, definition | `|p|`, `|p|⁴`, `P = 0` | `0`; `∞`; `{0} × σ(H)` | true | none |
| Planned QuantumFoundations §8.6, `1/E_r″(0)` | `E_r(r) = r + r²`; `c + r²/(2m)` | quotient `|p|/(2(1 + |p|)) → 0` against `1/E_r″(0) = 1/2`; `m` | **false as stated** | R01 |
| Planned WienerChaosAndMalliavinCalculus §7.4 | `|B_T|²`; `u_t = B²_(t/2)e₁` | `dT + 2Σ∫B^j dB^j`; coordinate not adapted to its own filtration | true; route step | C01 |
| Planned Subfactors §2.7 | modular groups; matrix case | restriction `σ^(ψ₁) ⊗ σ^(ψ₂)`; `Tr((h₁ ⊗ h₂)⁻¹) = 25` | true | none |

## Verified sound

- Dependency check on the design: `candidate: MathematicalQuantumTheoryDictionary is not in the merge order yet; checked as if placed after ZerosOfEllipticLFunctions (the intake inserts it when its design is accepted)`; `depcheck: 108 roadmaps, 499 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SegalBargmannSpaceAndCoherentStates`; `sections: 0 finding(s)`.
- Supplier sections opened this round on main: StochasticCalculus §1.2 (vector Wiener measure on `C₀([0,T],V)`), §1.4 (orthogonal invariance, bridges), §5.4, §6.1; WienerChaosAndMalliavinCalculus §§4.2, 7.2, 7.3 and Layer 7; Subfactors §§2.5, 2.6 and Layer 2; QuantumFoundations Layer 8 (8.1–8.4); NoncompactQuantumSymmetry §P.5; QuadraticMajoranaHamiltonians §1.1. Each exists and states what is used; the one reservation is C01. For the citations no repair touched I rely on the first round's resolution of 22 roadmaps, which the section check confirms.
- Library names opened at the pins: `MeasureTheory.integral` (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`), `MeasureTheory.Measure.tilted` and `tilted_of_not_integrable` (`Mathlib/MeasureTheory/Measure/Tilted.lean`), `TauCeti.Probability.IsBrownian` (`TauCeti/Probability/BrownianMotion/Vector/InnerProduct.lean`), `TauCeti.brownianBridge`, real-valued (`TauCeti/Probability/BrownianMotion/Bridge/Basic.lean`).
- Sample of sources, read at the locators: 1.1 (Brooks (1.5); Seiringer (1.15), (1.9)); 1.2 (Brooks after (1.9)); 2.1 (Seiringer (1.8)–(1.9), (1.11)–(1.13), §§1.3–1.4; Brooks (1.2)); 2.2 (Brooks (1.14) and the joint spectrum before it; Dybalski–Spohn (1.3)–(1.6); Brooks–Seiringer Part II §1); 2.3 (Brooks (1.6); Sellke (1.1)); 3.2 (Bley–Thomas Theorem 2.2, Lemmas 4.1 and 4.2, Appendix A.1; Sellke (1.2)); 3.3 and 3.4 (Sellke (1.3); Dybalski–Spohn (1.7), (1.8)); 4.2 and 4.4 (Gui §2.1 (a)–(e), (1)–(4), (2.1)); 4.6 (Kawahigashi §2.7); 4.10 (CKLW §3.3 after (44); Kawahigashi–Longo–Müger Proposition 5, Definition 8); 5.2 (CKLW (100), (105)–(108), (111), Corollary 6.2, Proposition 3.2); 6.2 (Nicola–Riccardi–Tilli (2.2), (2.3)); 7.1 (Bauerschmidt–Brydges–Slade §11.3.2; Bauerschmidt–Crawford–Helmuth–Swan (2.2), (2.4), (2.5); neither uses body or soul). All hold; the one slip is N01. No locator was flagged by the author as unverified.
- Duplication audit by object, against main and the open roadmap pull requests: Pekar functional, Lee–Low–Pines, tensor products of operator-valued weights, Berezin integral: no match; conformal nets: one mention in a scope sentence of AffineLieAlgebraTensorCategories, no definition; Husimi: the Example of SegalBargmannSpaceAndCoherentStates, cited; Clark–Ocone: WienerChaosAndMalliavinCalculus §7.3 only, cited; effective mass: no definition anywhere.

Overlap check: read HartreeFockTheory, QuantumFoundations (main and its open revision), ConstructiveQuantumFieldTheory, QuantumHarmonicOscillator, PrincipalGraphPathCalculus, RelativisticQuantumFieldTheory, Subfactors; shared objects: the minimal index (owner Subfactors for II₁ factors, this roadmap for factors of any type, cited), Haag–Kastler nets (owner RelativisticQuantumFieldTheory), total momentum and effective mass (owner QuantumFoundations, by the planned sections), tensor products of operator-valued weights (owner Subfactors, by the planned section); nothing with two owners.

- Organisation: unchanged since the first round; Layers 1–3, 4–5, 6 and 7 are independent and the order inside each is forced by the needs lines. No layer is named after a source's chapter.
- Headline statements of the Summary: Pekar scaling (1.1, 1.2, 2.4), fibres at zero coupling (2.2, 2.3), polaron path measures (3.2, 3.3), tensor products of completely rational nets (4.10, with its two recorded inputs named), coherent states and Berezin integrals (6.2, 6.3, 7.3): each recomputed in the table.

Downstream use: the Landau–Pekar formula `α⁻⁴m_eff(α) → m_LP` (Brooks, Theorem 1.1), 6 clauses: strong-coupling Hamiltonian → 2.1; total momentum → planned QuantumFoundations §8.5; fibre energy → 2.2 with UnboundedOperators §2.5; effective mass → 2.3 with planned §8.6 (its defining limit; R01 is on the derived formula); `φ_Pek` → 1.2; `m_LP` → 2.4.

Downstream use: Sellke's bound `m_eff(α) ≥ cα⁴/(log α)⁶`, 4 clauses: `I_T` → 3.1; `P̂_(α,T)` → 3.2; `σ²` → 3.3; `m_eff` → 3.4.

Downstream use: a completely rational conformal net and its representation category (Gui; Kawahigashi–Longo–Müger, Theorem 33), 7 clauses: conformal net → 4.2; representation → 4.4; `Rep(A)`, `d(π)` → 4.6 with 4.5; split → 4.7; strongly additive → 4.8; μ-index → 4.9; completely rational → 4.10.

Downstream use: the Lieb–Solovej inequality and its cases of equality, 4 clauses: `H_M` and coherent states → 6.1; density operator → QuantumFoundations §3.3; Husimi function → 6.2; `∫Φ(u)dR` → 6.3.

Downstream use: the fermionic expectation of the arboreal gas (Bauerschmidt–Crawford–Helmuth, (1.11)–(1.13)), 3 clauses: `√(1 − 2ξη)` and its inverse → 7.2; the Grassmann integral → 7.3; the algebra → 7.1.

Source independence: 14 passages compared with 10 sources, none shared (the net axioms and the energy bound are lists the mathematics forces); largest share CKLW18, 28 of about 130 locators; contents compared with CKLW18 (chapters 3, 5, 6 against 4.1–4.3, 4.7–4.10, 5.1–5.3): independent, Layer 4 also holding 4.4–4.6 from other sources and the order 5.1 → 5.2 → 5.3 being forced by the needs lines.

Research link: the definitions are those in which Brooks–Seiringer (2024) and Brooks (2026) state the Landau–Pekar formula, Sellke (2024) the quartic lower bound, Gui (2026) strong braiding for conformal nets, Nicola–Riccardi–Tilli (2026) equality in the Lieb–Solovej inequality, and Bauerschmidt–Crawford–Helmuth (2024) the arboreal-gas transition; README Downstream consumers and the sources read.

Scope: mainstream mathematics — Publ. Math. IHÉS 140 (2024); Duke Math. J. 173 (2024), 175 (2026); Invent. Math. 237 (2024), 244 (2026), 246 (2026); Mem. AMS 254 (2018); Comm. Math. Phys. 219 (2001): from the DOI records of the manifest, verified in the first round and not fetched again. Mathematical physics with theorems.

- Process residue and private material: no pull-request number, date, job id or machine path in the README, the plan or the manifest (N02 apart). A design has no Lean file: no `set_option`, no sorry'd data.

Filed text: 26 entries compared (21 definitions; scope, builds-on, rules, why, sources); departures: none. The μ-index entry is carried as corrected by C03 of the first round (the filed "defined for each E" became "defined at each `E` for which `A(E)` and `A(E′)` are factors"), and I agree with it: the index of 4.5 is a number only for factors. The other rows are as the first round found them; the repairs changed no filed statement. The filed text is board issue 41469.

## Not verifiable

- Spohn (1987) is recorded as uncertified and was not read; the README cites it through Dybalski–Spohn and Sellke, which were read.
- Lieb's uniqueness theorem and Lieb–Yamazaki's bound were read only as restated in Brooks, Brooks–Seiringer Part I and Seiringer.
- Whether StochasticCalculus §6.1 covers a Brownian motion in `ℝ^d` (the question above).
- The venues were not checked again at the publishers.
- Elaboration: not available in this lane (it does not elaborate), and a design has no Lean file.
- Automatic checks set aside as false positives: the three leads that QuantumFoundations has no 8.6, WienerChaosAndMalliavinCalculus no 7.4 and Subfactors no 2.7 are the planned additions, not missing citations.

## Source issues

- **Misprint** in BrooksSeiringer24 at §1, the definition of the Pekar functional before Theorem 1.1, printed p. 2: the source says the potential is minus twice the inverse square root of the Laplacian applied to the real part of the field; it should be minus twice the convolution with the coupling function of its own Hamiltonian, which is `2√π` times larger; affects a stated result.
- **Misprint** in Sellke24 at §1, the Hamiltonian displayed before (1.1), printed p. 1: the source says the coupling function is `|k|⁻¹` with strength `√α`; it should carry the constant for which the path weight is `α` times the double integral of (1.2), namely `(√2π|k|)⁻¹` with strength `√(2α)`; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e3ccd6cfca0c785371721f3379addcb2d3d25606", "job": "REV-DESIGN-MathematicalQuantumTheoryDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-l"} -->

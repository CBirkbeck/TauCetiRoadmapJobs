# Review of SemiclassicalAnalysis (pull request #7689 at c76164b)
**Verdict:** needs changes

**Summary.** Changes are needed, but only two sentences: all seven findings of the previous review are repaired, and what remains is a proof route in §4.2 that is valid only for time-independent Hamiltonians (while §9.2 uses the time-dependent case) and one formula in a Check of §3.2 that is false away from the real axis. There are four small corrections and two format notes, none blocking. As before, Zworski's book and three other sources could not be read legally here, so their locators and the comparison of wording and arrangement against Zworski are left to the human reviewers.

## R01 (P2) — The proof route of §4.2 is the autonomous argument; for a time-dependent q_t its evolution equation "∂_t B₀ = (i/h)[Q, B₀] + O(h)" is false

§9.2 applies §4.2 to a genuinely time-dependent family q_t, so an implementer who follows the route of §4.2 (lines 556–561) is stuck exactly where it is needed. With F and κ_t as the README defines them (`hD_t F + Q F = 0`, line 547; `∂_t κ_t = H_{q_t} ∘ κ_t`, line 517), B(t) = F(t)⁻¹ A F(t) satisfies `∂_t B = (i/h) F⁻¹ [Q(t), A] F`, which is `(i/h)[Q(t), B]` only when F(t) commutes with Q(t); and `∂_t (a ∘ κ_t) = (H_{q_t} a) ∘ κ_t`, while `(i/h)[Q(t), (a ∘ κ_t)^w] = (H_{q_t}(a ∘ κ_t))^w + O(h²)`. The two symbols differ unless q_t is constant along its own flow. Example, n = 1: near the origin take `q_t = (1 − t)x²/2 + tξ²/2` and `a = x`. Then `κ_t(x, ξ) = (x + t²ξ/2 − t³x/3 + …, ξ − tx + …)`, so `∂_t (a ∘ κ_t) = tξ − t²x + O(t³)` and `H_{q_t}(a ∘ κ_t) = tξ − t²x/2 + O(t³)`. For quadratic symbols both sides are exact, so the defect is `−t²x/2`, of order 1 in h, not O(h). The same holds for the transport equations `∂_t b_{t,j} = {q_t, b_{t,j}} + c_{t,j}` of the full expansion.

The statement of §4.2 itself is correct with the README's conventions; only the route needs the change. Smallest change: say that the displayed argument is for q independent of t, and for q_t add one sentence: with κ_{t,s} the flow from time s to time t and `c_s = a ∘ κ_{t,s}`, one has `∂_s c_s = −{q_s, c_s}`, hence `∂_s [F(s)⁻¹ c_s^w F(s)] = F(s)⁻¹ ((i/h)[Q(s), c_s^w] + (∂_s c_s)^w) F(s) = O(h)`, and integrating from 0 to t gives `F(t)⁻¹ a^w F(t) − (a ∘ κ_t)^w = O(h)`; the Beals bounds and the higher terms go the same way in s.

## R02 (P2) — The second Check of §3.2 gives ∂_z̄ of f(x)χ(y) as f′(x)χ(y)/2, which drops the term i f(x)χ′(y)/2

Line 451 says "whose ∂_z̄ f̃ = f′(x)χ(y)/2 does not vanish on ℝ". Since `∂_z̄ = ½(∂_x + i∂_y)`, `∂_z̄ (f(x)χ(y)) = ½ (f′(x)χ(y) + i f(x)χ′(y))`; the stated formula holds only where χ′ = 0, that is on the strip where χ = 1. The conclusion of the Check (divergence of `∫ |∂_z̄ f̃| |Im z|⁻¹ dm`) is unaffected. Smallest change: "whose ∂_z̄ f̃ equals f′(x)/2 near ℝ and so does not vanish there".

## C01 — The Check of §5.4 on u = e^{ix}f does not say what f is, and for f merely in L² it fails

Line 712 states `WF_h(e^{ix} f) ⊆ {ξ = 0}`. For f = 1_{[0,1]}, `|f̂(η)|² = (2 − 2cos η)/η²`, so the part of f at frequencies `|η| ∈ [c/h, C/h]` has L² norm of order h^{1/2}, not O(h^∞), and WF_h(f) contains `{0, 1} × (ℝ ∖ 0)`. The statement is right for f ∈ 𝓢 (or smooth with compact support); say so. (The first half of the bullet, `WF_h(e^{−1/h} f) = ∅`, holds for every f ∈ L².)

## C02 — Three README statements carry a Lean name whose declaration states only a special case, and the README does not say so

§2.1 tags the composition theorem for `S_δ`, 0 ≤ δ ≤ 1/2, with the expansion to every order, by `weylQuantization_comp`, which states δ = 0 and the expansion to second order; §5.3 tags invariance for a general real p ∈ S(m) by `semiclassicalMeasure_invariant`, which is the case P = −h²Δ + V − E with V confining (and adds support and total mass); §6.2 tags the full expansion on a submanifold by `stationaryPhase_morseBott`, which is the leading term in adapted coordinates. The Lean docstrings say this; the README does not, so a reader matching the name to the prose expects the general statement. §8.2 already does it right ("states the case j = 1 at a single minimum"): add the same clause in the three places.

## C03 — Two declarations of `Suggested.lean` mirror README Checks

`weylQuantization_mul_fst_snd` is the first Check of §1.3 and `schrodinger_wkb` the first Check of §7.1 (its docstring says so). Neither closes by one tactic, but both are computations and not headline theorems. The first is already labelled "Check:" in its docstring; label the second the same way, or keep the two only in the README.

## C04 — The description's sentence on Simon's theorem describes the previous head

The description says "the harmonic approximation's locator (Simon 1983, Theorem 1.1, error O(h^{6/5})) is cited from memory, not checked against the paper". At this head §8.2 cites Theorem 1.1 for the limit, (14) with Rayleigh–Ritz for the upper bound and the proof of Theorem 3.2 for the lower bound, and these locators are correct (pp. 298, 300, 301 of the paper). Replace the sentence by that. The description also still says the roadmap is written "following Zworski's *Semiclassical Analysis*", which the README no longer says.

## N01 — TeX-style exponents and subscripts outside code spans

Forms such as `h^{N(1−2δ)}`, `ℝ^{2n}`, `S_{1/2}` still stand in running prose throughout (some three hundred places). Unicode or a code span says the same.

## N02 — Names in code font and the Lean file do not match in two ways

`semiclassicalQuantization t h a` (§1.3, line 178) is written as a declared name but `Suggested.lean` has no such declaration; write it as a proposed name in prose. Conversely `mem_symbolClass_of_isSemiclassicalSymbol`, `exists_schwartz_weylQuantization`, `weylQuantization_mul_fst_snd`, `poissonBracket_eq_stdSymplecticForm` and `schrodinger_wkb` are declared but named nowhere in the README.

## Questions for the author

- Does Zworski's Theorem 11.1 define F by `hD_t F + F Q = 0` and the flow by `d/dt κ_t = (κ_t)_* H_{q_t}`? With those conventions the route of §4.2 as written is correct for time-dependent q_t, and the README's `Q F` and `H_{q_t} ∘ κ_t` would be a change of convention that the locator should mention. I could not read the book, so this is a question and R01 is argued from the README's own definitions.

## Earlier findings

- R01 (sign of the Helffer–Sjöstrand formula): repaired. Line 427 now reads `f(A) = (1/π) ∫_ℂ ∂_z̄ f̃(z) (A − z)⁻¹ dm(z)`, which at A = λ is the pinned Cauchy–Pompeiu formula; the Check at A = 0 and the identity `(1/π)∫ ∂_z̄ f̃ (p − z)^{−ℓ} dm = (−1)^{ℓ−1} f^{(ℓ−1)}(p)/(ℓ − 1)!` of §3.3 agree with it.
- R02 (`schrodinger_wkb` at h = 0): repaired, the signature has `(hh : h ≠ 0)`.
- R03 (signature cocycle): repaired. "with φ the earlier and φ̃ the later piece on each overlap along γ, the sum of these jumps is μ(γ)", with the circle as a Check (total −2 = μ).
- R04 (barrier tops in §7.6): repaired, `{V < E} = (a(E), b(E))` in the README and `∀ x ∈ Ioo a b, V x < En` in Lean.
- R05 (invariance without a flow): repaired. `∫ {p, a} dμ = 0` is stated for the general p and `(κ_t)_* μ = μ` "if moreover the Hamiltonian flow κ_t of p is complete"; the two sufficient conditions given are correct under the standing hypothesis.
- R06 (symbols from operator norms): repaired, the weighted form `h^{|α|/2} ‖(∂^α a)^w‖` with C, M depending only on n.
- R07 (`e^{|z|}`): repaired, "since at z = 0 it would need e^{|w|} ≤ C⟨w⟩^N".
- C01 (Simon's locators), C02 (the Summary's "following Zworski"), C04 (the pinned crossing-form formula), C05 (cutoff in ξ in §7.1), C06 (last sentence of §8.2), C07 (Duistermaat cited in §§6.1 and 7.4): done. C03 (second Check of §3.2): rewritten as asked, with the slip of R02 above.
- N01: not changed (N01 above). N02: the names listed then are gone; one remains (N02 above).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 order functions, S_δ(m) (sample) | `⟨z⟩^s`; `e^{\|z\|}` at z = 0; `e^{−\|z\|²/h}` | Peetre, N = \|s\|; needs `e^{\|w\|} ≤ C⟨w⟩^N`; gradient sup `(2/(eh))^{1/2}` at `\|z\| = (h/2)^{1/2}` | sound | none |
| 1.1 Lean comparison with the pinned classes | pin's weight `⟨ξ⟩^{m−k}` | `h^{δk}‖D^k a‖ ≤ C⟨z⟩^{s−k} ≤ C⟨z⟩^s` | true | none |
| 1.3 quantization (sample), Lean `weylQuantization_mul_fst_snd` | a = xξ, t = 1, 0, ½; pin's left quantization | `x hD`; `x hD − ih`; `x hD − ih/2`; substitution ξ = hη gives Op_1 | agree | C03 |
| 1.4 change of quantization | `xξ + ih/2`, both signs | `D_xD_ξ(xξ) = −1`: `xξ`; opposite sign `xξ + ih` | sound | none |
| 2.1 Moyal (sample), Lean `weylQuantization_comp` | `x # ξ`; `x² # ξ²`; `(xξ) # (xξ)` | `xξ + ih/2`; `x²ξ² + 2ihxξ − h²/2`; `x²ξ² + h²/4` | sound; Lean is δ = 0, order 2 | C02 |
| 2.2 Calderón–Vaillancourt, Lean `norm_weylQuantization_le` | a = 1; `2e^{−(x²+ξ²)/h}`; pin's bound for `a χ(εξ)` | norm 1; projection of norm 1; pin's constant uses unweighted sup of 4n derivatives, uniform in ε | sound | none |
| 2.3 parametrix, Beals, symbols from norms (sample) | `1 + x² + ξ²`; `e^{ix/h}`; `φ(z/h)`; rescaling | `1/(1+h)`; `[hD, e^{ix/h}]` norm 1; HS norm `c h^{n/2}`; `∂^α b = h^{\|α\|/2}(∂^α a)(h^{1/2}·)` | sound | none |
| 2.4 Gårding, Lean `weylQuantization_inner_ge_neg` | `x²ξ²`; h ∈ [h₀, 1] | `((xξ)^w)² − h²/4`; large h absorbed in C | sound | none |
| 3.2 Helffer–Sjöstrand (sample) | A = λ, pin's Cauchy–Pompeiu; `f(x)χ(y)` | `f(λ) = (1/π)∫ ∂̄f̃ (λ−z)⁻¹`; `∂̄ = ½(f′χ + i f χ′)` | formula sound; Check formula drops a term | R02 |
| 3.3 functional calculus (sample) | ℓ = 1, 2; oscillator shifted by 1 | `d^{ℓ−1}/dp^{ℓ−1}(p−z)⁻¹ = (−1)^{ℓ−1}(ℓ−1)!(p−z)^{−ℓ}`; spectrum in [1+h, ∞) | sound | none |
| 3.4 trace formula | oscillator | `Σ f((2k+1)h)` vs `(2h)⁻¹∫₀^∞ f`: midpoint rule, O(h²) relative | sound | none |
| 4.1 flows (sample) | `x² + ξ²`; `\|ξ\|²` | `(x cos 2t + ξ sin 2t, −x sin 2t + ξ cos 2t)`; `(x + 2tξ, ξ)` | sound | none |
| 4.2 Egorov, compact support (sample) | q autonomous; `q_t = (1−t)x²/2 + tξ²/2`, a = x | autonomous: route holds; `∂_t(a∘κ_t) = tξ − t²x`, `H_{q_t}(a∘κ_t) = tξ − t²x/2`; two-time family gives O(h) | statement sound, route false for q_t | R01 |
| 4.3 Egorov, Schrödinger (headline) | V = \|x\|²; direction | `x cos 2t + hD sin 2t`; `(i/h)[P, a^w] = {p, a}^w = (H_p a)^w` | sound | none |
| 5.2 existence (sample), Lean `exists_semiclassicalMeasure` | coherent state; `e^{i⟨x,ξ₀⟩/h²}f`; n = 0 | δ at (x₀, ξ₀); μ = 0; point mass ≤ C | sound | none |
| 5.3 support, invariance, Lean `semiclassicalMeasure_invariant` | `ξ(1+x²)`, `u = π^{−1/2}(1+x²)^{−1/2}`; `∇p = O(⟨ξ⟩^k)` | `(1+x²)u′ = −xu`, so `p^w u = 0`; ξ bounded on orbits (k > 1) or Gronwall (k ≤ 1): complete | sound; Lean is the confining case | C02 |
| 5.4 wavefront set | `e^{−1/h}f`; `e^{ix}·1_{[0,1]}` | ∅; `‖ψ(hD)1_{[0,1]}‖ ≈ h^{1/2}`, not O(h^∞) | Check needs f smooth | C01 |
| 6.1 symbol amplitudes | `φ = x²/2`, `a = e^{−x²/2}`; `e^{−x²/h}` | `(2πh/(h−i))^{1/2}`; `(2πh/(2−i))^{1/2}`; exponent `m/2 + k(1−2δ) − δ(m+1)` | sound | none |
| 6.2 Morse–Bott (sample), Lean `stationaryPhase_morseBott` | `x₁²/2`; `(\|z\|²−1)²/4`; k = 0 | `(2πh)^{1/2}e^{iπ/4}∫a(0,x₂)`; `φ″(1) = 2`, `(πh)^{1/2}e^{iπ/4}∫a dθ`; k = 0 gives 0 = 0 | sound; Lean is the leading term | C02 |
| 6.3 Morse index (headline) | free particle; oscillator, T ∈ (π/2, π) | μ = −½, index 0; eigenvalues `π²/(2T²) − 2 < 0 < 2π²/T² − 2`, μ = −3/2 | sound | none |
| 7.1 WKB (sample), Lean `schrodinger_wkb` | `\|ξ\|²`; `xξ`; h ≠ 0 | `−ih(2∇φ·∇a + Δφ a) − h²Δa`; `(h/i)(xa′ + ½a)`; Lean both sides agree | sound | C03 |
| 7.2 eikonal and transport (sample) | telescoping sum; V = x² | `Σ(h^{j+1}Δa_{j−1} − h^{j+2}Δa_j) = −h^{N+1}Δa_{N−1}`; `a₀ = (E−x²)^{−1/4}` | sound | none |
| 7.3 Lagrangian states (sample) | Airy phase; `S(x_I, θ) + ⟨x_J, θ⟩`; `θ³` | `(2π)^{1/2}h^{−1/6}Ai(−h^{−2/3}x)`, solves `(h²D² − x)u = 0`; `x_J = −∂_θS`, `ξ_J = θ`; degenerate | sound | none |
| 7.4–7.5 symbols, admissibility, cocycle | Airy branches; circle, flow orientation | phases `e^{∓iπ/4}`, sum `2 sin(ζ + π/4)`; jumps `−½−½` per fold, total −2 = μ; `∮ξdx = πE`, `E = h(2k+1)` | sound | none |
| 7.6 quasimodes (sample), Lean `bohrSommerfeld_quasimode_one_dim` | oscillator; `(x²−1)²`, window [1, 2] | `S = πE/2`; `{V < 1}` is two intervals, excluded; dp ≠ 0 on `p⁻¹(E)` | sound | none |
| 8.1 Weyl's law (sample), Lean `weyl_law` | n = 1, 2 oscillators; n = 0 | `b/(2h)`; `b²/(8h²)` on both sides; no orthonormal ℕ-family in ℂ, vacuous | sound | none |
| 8.2 harmonic approximation, Lean `groundEnergy_harmonicApproximation` | double well; `x⁴`; Simon pp. 298–301 | `V″(±1) = 8`, `e₁ = e₂ = 2`; `h^{4/3}`; localisation error `h²·h^{−4/5}` | sound, locators correct | none |
| 9.1–9.3 canonical transformations | `x² + ξ²` at t = π/4; `xξ`; `\|ξ\|²` | `κ = J`, `F_h⁻¹ x F_h = hD`, phase `e^{−inπ/4}`; `e^{−t/2}u(e^{−t}x)`; `φ = ⟨x,η⟩ − t\|η\|²` | sound; 9.2 uses time-dependent 4.2 | R01 |
| Conventions: bracket, Lean `poissonBracket_eq_stdSymplecticForm` | pin: `ι_X ω = dH`, `{F,G} = dF(X_G)` | `X_G = (∂_ξG, −∂_xG)`; pin's `{g, f}` = `∂_ξf·∂_xg − ∂_xf·∂_ξg` | consistent | none |

Supplier citations of the sections (all new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | TimeFrequencyAnalysis §3.1 | yes | yes | weak Weyl correspondence, Schwartz symbols |
| 1.4 | AsymptoticExpansions §6.3 | yes | yes | quadratic phase |
| 2.2, 3.4 | TimeFrequencyAnalysis §3.3 | yes | yes | Hilbert–Schmidt Plancherel |
| 3.1 | SchrodingerOperatorsAndSpectralTypes §2.1 | yes | yes | bottom of the spectrum |
| 6.1 | AsymptoticExpansions §§6.4–6.5 | yes | yes | remainder `C S λ^{−m/2−k}`, S over `2k+m+1` derivatives |
| 6.2 | AsymptoticExpansions §§6.3, 6.5 | yes | yes | |
| 6.3 | HeegaardFloer §3.4 | yes | in outline | the formula itself is the pinned `Matrix.UnitaryGroup.maslovIndex_eq_lagrangianCrossingForm_add_finsum`, now cited |
| 6.3, 8.2 | SchrodingerOperatorsAndSpectralTypes §1.6 | yes | yes | min–max values |
| 7.1, 7.4 | GeometricQuantization §5.1 | yes | yes | half-density bundle, half-divergence term |
| 7.2 | CotangentLagrangian §2.2 | yes | yes | graph of a one-form Lagrangian iff closed, exact iff exact |
| 9.2 | DifferentialGeometry §1.4 | yes | yes | Cartan's formula |
| 9.3 | CotangentLagrangian §3.0a | yes | yes | generating functions |

- Source locators checked against the text: 3, in 1 source (Simon83: Theorem 1.1, p. 298; (14), p. 300; Theorem 3.2 and its proof, p. 301; hypotheses (A1)–(A4), p. 296). The other locators of the sample are under Not verifiable.
- Library declarations opened at the pin: Cauchy–Pompeiu (`TauCeti/Analysis/Complex/Pompeiu/Basic.lean`), `hamiltonianVectorField`, `poissonBracket`, `poissonBracket_eq_fderiv` (`TauCeti/Geometry/Symplectic/Hamiltonian/Basic.lean`), `stdSymplecticForm`, `IsSemiclassicalSymbol`, `quantizeSchwartzValue`, `Symbol.exists_forall_eLpNorm_quantizeSchwartzValue_le`, the crossing-form and graph-chart Maslov formulas, `TotallyRealLoop.maslovIndex`; every Tau Ceti and Mathlib name of the supplier contracts exists at the pin.
- Cross-roadmap citations resolved on main: 12 sections of 7 roadmaps (table), plus TurningPointsAndUniformAiryExpansions §7.1, PseudodifferentialOperators §2.2, HeegaardFloer §1.10, MorseTheory Layers 1 and 5, RiemannianGeometry R3 in prose.
- Dependency check: `depcheck: 138 roadmaps, 679 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. The only automatic check that failed is the one on TeX-style syntax (N01).
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (14 theorems). One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`) on a copy: none of the 14 closes. Elaborated signatures compared with the README: no binder lost; three are special cases (C02).
- Downstream use: Weyl's law for `−h²Δ + V`, 5 clauses: confining V → Conventions and `IsConfining`; discrete spectrum and eigenbasis → §3.1; counting function → §8.1; phase-space volume → Mathlib `volume`; `o(1)` → §3.4. Egorov for Schrödinger propagators, 4 clauses: propagator → §3.1 (Stone); flow → §4.1; symbol of `a ∘ κ_t` → §4.3 through §4.2 with autonomous q (unaffected by R01); norm error → §2.2. Bohr–Sommerfeld quasimodes, 5 clauses: Λ and ρ → §§7.3–7.4; μ → `TauCeti.TotallyRealLoop.maslovIndex`; admissibility → §7.5; state → §7.5; `O(h²)` → §7.4.
- Overlap check: read TimeFrequencyAnalysis, QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups, GeometricQuantization, AsymptoticExpansions, HamiltonianSystems, TurningPointsAndUniformAiryExpansions; the one-dimensional Bohr–Sommerfeld rule is shared by design (eigenvalue side TurningPointsAndUniformAiryExpansions §7.1, quasimode side here, same hypotheses on the window); nothing owned twice. No other roadmap on main states Egorov's theorem, the semiclassical Calderón–Vaillancourt bound, defect measures or Weyl's law for Schrödinger operators.
- Filed text: none found.

Source independence: 3 passages compared with 1 source (Simon83: the statement, the route and the docstring of §8.2), none shared; largest share Zworski, 60 of 85 locators; contents not compared with Zworski's table of contents, which could not be read; by the README's own locators Layers 1–2 draw on its Chapters 4, 5, 8, Layer 3 on 3, 6, 10, 14, Layer 4 on 2, 11, Layer 8 on 6, Layers 6–7 on other sources: not a one-to-one run.

Research link: The calculus, Egorov's theorem and defect measures are the tools of quantum ergodicity and spectral asymptotics (Zworski 2012, per the README); the harmonic approximation is the semiclassical step of Witten's proof of the Morse inequalities (Simon 1983, introduction, read).

Scope: mainstream mathematics — Zworski, Semiclassical Analysis, AMS GSM 138, 2012 (venue as the README gives it; AMS page not readable here); Simon, Ann. Inst. H. Poincaré A 38 (1983), read on Numdam; Guillemin–Sternberg (International Press 2013), Bates–Weinstein (AMS 1997), Robbin–Salamon (Bull. LMS 1995) as the README gives them. No cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Zworski, *Semiclassical Analysis*: no legal copy found (the author-page address tried does not exist, the AMS page is closed); every Zworski locator of the sample (§§1.1, 1.3, 2.1, 2.3, 3.2, 3.3, 4.1, 4.2, 5.2, 7.2, 7.3, 7.6, 8.1) is unverified, including the conventions of Theorem 11.1 (see the question above).
- Guillemin–Sternberg and Bates–Weinstein: the copies known are on pages whose address does not name an author, so they were not read; the locators of §§6.2, 7.1–7.5 are unverified.
- Robbin–Salamon 1995: the publisher's page is closed and no author-page copy was found at the addresses tried; Proposition 6.3 and Corollary 6.6 (§6.3) are unverified.
- Duistermaat (Lemma 1.2.2, Proposition 1.2.4) and Dimassi–Sjöstrand (Theorem 8.7): not read.

## Source issues

- none

## For the human reviewers

- Not tested: Zworski's book carries 60 of the 85 locators and could not be read; neither the wording nor the arrangement was compared with it, and none of its theorem and page numbers was checked.

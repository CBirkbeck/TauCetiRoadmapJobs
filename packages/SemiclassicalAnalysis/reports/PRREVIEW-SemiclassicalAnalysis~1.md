# Review of SemiclassicalAnalysis (pull request #7689 at f4b4c57)
**Verdict:** needs changes

**Summary.** Changes are needed: seven findings, all local repairs of one sentence or one hypothesis. The Helffer–Sjöstrand formula of §3.2 has the wrong sign, the Lean statement `schrodinger_wkb` is false at `h = 0`, and the signature-cocycle item of §7.5 is off by a factor of two; four further statements lack a hypothesis or assert something false in a Check (§§1.1, 2.3, 5.3, 7.6). There are seven small corrections and two format notes. Four of the five sources, Zworski's book among them, could not be read legally here, so their locators are unverified and the comparison of wording and arrangement against Zworski is left to the human reviewers.

## R01 (P1) — The Helffer–Sjöstrand formula of §3.2 has the wrong sign: as written it gives −f(A)

An implementer who proves `helfferSjostrand` as stated proves a false identity, and §3.3 and §3.4 inherit the sign. The formula (line 423) is `f(A) = −(1/π) ∫ ∂_z̄ f̃(z) (A − z)⁻¹ dm(z)`. The Cauchy–Pompeiu formula the section itself cites, Tau Ceti `HasCompactSupport.two_pi_inv_smul_integral_sub_inv_smul_fderiv_apply_one_add_I_smul_apply_I` (`TauCeti/Analysis/Complex/Pompeiu/Basic.lean`), reads `u(w) = (2π)⁻¹ ∫ (w − z)⁻¹ (∂ₓu + i∂ᵧu) = (1/π) ∫ (w − z)⁻¹ ∂_z̄ u`, so for real λ, `f(λ) = +(1/π) ∫ ∂_z̄ f̃ (λ − z)⁻¹ dm`, and the right side of line 423 at `A = λ` is `−f(λ)`. The first Check (line 441) repeats the slip: `−(1/π) ∫ ∂_z̄ f̃ / (−z) dm = +(1/π) ∫ ∂_z̄ f̃ / z dm = −f(0)`. The route of §3.3 (line 457) has it as well: `−(1/π) ∫ ∂_z̄ f̃ (p − z)^{−ℓ} dm` equals `(−1)^ℓ f^{(ℓ−1)}(p)/(ℓ − 1)!`, not `f^{(ℓ−1)}(p)/(ℓ − 1)!`.

Smallest change: write the resolvent as `(z − A)⁻¹` in line 423, `1/z` in line 441 and `(z − p)^{−ℓ}` in line 457 (keeping the prefactor `−1/π`); then all three are correct, since `−(1/π) ∫ ∂_z̄ f̃ (z − λ)^{−ℓ} dm = f^{(ℓ−1)}(λ)/(ℓ − 1)!`.

## R02 (P1) — `schrodinger_wkb` in `Suggested.lean` is false at `h = 0`

The theorem quantifies over every real `h` with no hypothesis, and Lean's `x / 0 = 0` makes the phase `exp (I * φ y / 0) = 1`. At `h = 0` the left side is `V x * a x` and the right side is `(‖∇φ x‖² + V x) * a x`. I checked it by elaboration: with `n = 1`, `V = 0`, `φ y = ⟪e₀, y⟫`, `a = 1`, `x = 0`, the statement specialised to `h = 0` reduces by `simp` to `False` (left side 0, right side 1).

Smallest change: add `(hh : h ≠ 0)` (or `0 < h`) to the signature. The identity is then the first Check of §7.1.

## R03 (P1) — The signature-cocycle item of §7.5 is off by a factor of two: the jumps sum to ±μ(γ), not −μ(γ)/2

This item is what identifies Tau Ceti's Maslov index with the phase mismatch of the local states, so with the stated value the proof route of `exists_lagrangianState` gives the condition with `μ/8`, not the admissibility condition `μ/4`. Lines 983–986 say that the jumps `½(sgn ∂_θ²φ − sgn ∂_θ²φ̃)` around a loop sum to `−μ(γ)/2`. On the circle `x² + ξ² = E`, oriented by the flow (μ = −2 by the conventions and the first Check of §7.5), take the two graph pieces (N = 0, signature 0) and the two fold pieces. At the left fold the phase `(x + √E)θ − θ³/(6√E)` has `∂_θ²φ = −θ/√E` and `ξ = θ`, so the signature is `+1` on the incoming branch `ξ < 0` and `−1` on the outgoing branch `ξ > 0`; the two overlaps contribute `½(0 − 1) + ½(−1 − 0) = −1`, and likewise at the right fold. The sum is `−2 = μ(γ)` with φ the earlier piece, and `+2 = −μ(γ)` with φ the later one; `−μ(γ)/2 = 1` in neither order. The same follows from the roadmap's own formulas: the factor `e^{iπ sgn/4}` of §7.4 changes by `e^{iπ(Σ jumps)/2}` around γ, and the condition of line 979 needs `e^{iπμ/2}`.

Smallest change: replace "the sum of these jumps is −μ(γ)/2" by "the sum of these jumps is −μ(γ), where on each overlap φ is the later piece along γ", and add the circle as the Check.

## R04 (P2) — The one-dimensional Bohr–Sommerfeld statement (§7.6 and `bohrSommerfeld_quasimode_one_dim`) admits windows that contain a barrier-top energy

The hypothesis is `{V ≤ E} = [a(E), b(E)]` with `V′ ≠ 0` at the endpoints. It does not exclude `V = E` at an interior critical point. For `V = (x² − 1)²` and the window `[1, 2]`: `{V ≤ 1} = [−√2, √2]`, `V′(±√2) = ±4√2 ≠ 0`, and every `E ∈ (1, 2]` gives one interval, so the hypothesis holds; but `p⁻¹(1)` contains the critical point `(0, 0)` and is a figure-eight, not a Lagrangian submanifold, the period of `p⁻¹(E)` tends to infinity as `E ↓ 1`, and the route's "all data depend smoothly on E" and its invariant half-density `|dt|^{1/2}` fail there. So the general statement of §7.6 does not apply and the uniform constant `C` is unsupported at the bottom of such a window. TurningPointsAndUniformAiryExpansions Layer 7, with which the last Check pairs this statement, has the missing clause: `{V < E} = (a, b)`.

Smallest change: add `{V < E} = (a(E), b(E))` to the README statement and, in Lean, `∀ x ∈ Ioo a b, V x < En` inside `hwin`.

## R05 (P2) — §5.3 asserts invariance under κ_t for symbols whose flow need not exist

The invariance item (lines 656–658) says, for every real `p ∈ S(m)` with `|p| ≥ γ⟨ξ⟩^k` for large `|ξ|`, that `(κ_t)_* μ = μ` for every `t`. §4.1 constructs flows only for compactly supported and for confining Hamiltonians, and the hypothesis of §5.3 does not give completeness. Take `n = 1`, `p = ξ(1 + x²) ∈ S(⟨z⟩³)`, `|p| ≥ |ξ|`: Hamilton's equation `ẋ = 1 + x²` has the solutions `tan(t + c)`, which leave every compact set in finite time, also on `p⁻¹(0) = {ξ = 0}`. The fixed function `u = π^{−1/2}(1 + x²)^{−1/2}` has `‖u‖ = 1` and `p^w u = (h/i)((1 + x²)u′ + x u) = 0`, with defect measure `dx/(π(1 + x²)) ⊗ δ_{ξ=0}`; `∫ {p, a} dμ = 0` holds, but "invariant under κ_t for every t" has no meaning.

Smallest change: keep `∫ {p, a} dμ = 0` for the general `p`, and state `(κ_t)_* μ = μ` under the hypothesis that the flow of `p` is complete (it is for the confining symbols of §4.1, and for `∂^α p = O(⟨ξ⟩^k)`).

## R06 (P2) — "Symbols from operator norms" (§2.3) does not say how its constant depends on h, and with a uniform constant it is false

Lines 328–330 give `sup|a| ≤ C Σ_{|α| ≤ M} ‖(ad_{l_α}) a^w‖` "for suitable products of commutators with linear symbols". An implementer cannot tell which statement to prove, and Beals' theorem below needs the uniform one. With `C` independent of `h` and no weights the inequality fails: for `a(z) = φ(z/h)`, `φ ∈ C_c^∞(ℝ^{2n})`, the Hilbert–Schmidt norm of `a^w` is `(2πh)^{−n/2}‖a‖_{L²} = c h^{n/2}`, and since `ad_{l^w} a^w = (h/i){l, a}^w` each commutator multiplies the symbol by `h · h⁻¹`, so every term on the right is `O(h^{n/2})` while `sup|a| = sup|φ|`.

Smallest change: state the weighted form, `sup|a| ≤ C Σ_{|α| ≤ M} h^{|α|/2} ‖(∂^α a)^w‖_{L²→L²}` with `C`, `M` depending only on `n` (the `h = 1` estimate after the rescaling of §1.3; equivalently `h^{−|α|/2}` times the norm of the iterated commutators with coordinate functions).

## R07 (P2) — The reason given in the Check of §1.1 that `e^{|z|}` is not an order function is false

Lines 151–152 say that `e^{|w|}/e^{|z|}` is unbounded for `|z − w| = 1`. By the triangle inequality `|w| − |z| ≤ 1`, so the ratio is at most `e`. The conclusion is right for another reason: at `z = 0` the definition needs `e^{|w|} ≤ C⟨w⟩^N`.

Smallest change: "since at z = 0 it would need e^{|w|} ≤ C⟨w⟩^N".

## C01 — Simon's Theorem 1.1 states the limit, not the rate O(h^{6/5})

§8.2 (line 1090), the Summary and the docstring of `groundEnergy_harmonicApproximation` cite Simon 1983, Theorem 1.1 for `E_j(h) = h e_j + O(h^{6/5})`. Theorem 1.1 (p. 298) says `lim E_n(λ)/λ = e_n`. The upper bound with the rate is (14) on p. 300 with the Rayleigh–Ritz principle; Theorem 3.2 (p. 301) gives only `liminf ≥ e_n`. The rate for the lower bound does follow from the argument of Theorem 3.2 with `r = e_{n+1}` (the localisation errors are `O(λ^{4/5})`), which is the route the README sketches, so the statement stands. Cite "Theorem 1.1 for the limit; (14) and the proof of Theorem 3.2 for the rate".

## C02 — The Summary says the roadmap is built "following Zworski's *Semiclassical Analysis*"

A roadmap does not present itself as following a source, and this one does not: its layers are not that book's chapters (Layers 6 and 7 rest on other sources, Layer 3 draws on three). Drop the clause in line 5; the locators carry the credit.

## C03 — The second Check of §3.2 does not test almost analyticity

Line 442 says the formula "fails already for A = 0" for `f̃(x + iy) = f(x)`. For a scalar `A` the formula is Cauchy–Pompeiu, which holds for every compactly supported `C¹` extension, almost analytic or not (for example `f(x)χ(y)`); the function `f(x)` alone fails only because it is not compactly supported. What a non-almost-analytic extension loses is the convergence in operator norm: `∫ |∂_z̄ f̃| |Im z|⁻¹ dm` diverges for `f(x)χ(y)`. Say that.

## C04 — The crossing-form formula used in §6.3 is in the pinned Tau Ceti

§6.3 takes the formula from HeegaardFloer §3.4, which names a "crossing normalization" without stating the formula. Tau Ceti has it for the index §6.3 uses: `Matrix.UnitaryGroup.maslovIndex_eq_lagrangianCrossingForm_add_finsum` (`TauCeti/Analysis/Matrix/UnitaryGroup/Maslov/RegularCrossing.lean`), with endpoint crossings counting one half. Cite the declaration on the `*Needs:*` line and in the supplier contracts.

## C05 — The route of §7.1 applies §6.1 to an amplitude that is not compactly supported

The amplitude `p((x + y)/2, ξ) a(y)` grows in ξ, while §6.1 and AsymptoticExpansions §6.5 take amplitudes supported in a compact set. One sentence is missing: cut off in ξ near `∇φ(supp a)` and bound the rest by the integrations by parts in `y` of §1.3.

## C06 — The last sentence of §8.2 has no referent

"…and is used by neither" (line 1114) does not say neither of what. If the meaning is that §8.2 neither uses nor is used by HeegaardFloer §1.10, say so.

## C07 — Duistermaat's book is in the References and cited nowhere

The entry gives Lemma 1.2.2 and Proposition 1.2.4 with pages, but no section cites them. Cite it where it is used (the Hörmander–Morse lemma of §7.4 seems meant) or drop the entry.

## N01 — TeX-style exponents and subscripts outside code spans

Forms such as `h^{N(1−2δ)}`, `ℝ^{2n}`, `S_{1/2}` stand in running prose throughout (some three hundred places). Unicode or a code span says the same.

## N02 — Proposed names in code font that `Suggested.lean` does not declare

For example `weylQuantization_inner_ge_of_ge`, `weylQuantization_traceClass`, `weylQuantization_wkb`, and also `egorov`, `helfferSjostrand`, `eigenvalue_harmonicApproximation` (the Lean file has `groundEnergy_harmonicApproximation`). A reader cannot tell a proposal from a declaration; write proposed names in prose.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 order functions, S_δ(m) | `⟨z⟩^s`; `e^{\|z\|}`; `e^{−\|z\|²/h}` | Peetre holds; ratio at `\|z−w\|=1` ≤ e; sup of gradient `(2/(eh))^{1/2}` at `\|z\|=(h/2)^{1/2}` | statement sound, one Check reason false | R07 |
| 1.1 Lean `mem_symbolClass_of_isSemiclassicalSymbol` | pin's `symbolSeminorm` weight `(1+‖ξ‖²)^{(k−m)/2}` | `‖D^k a‖ ≤ M h^{−δk}⟨z⟩^{s−k} ≤ M h^{−δk}⟨z⟩^s` | true | none |
| 1.3 quantization, Lean `weylQuantization_mul_fst_snd` | `a = xξ`, t = 1, 0, ½ | `x hD`; `x hD − ih`; `x hD − ih/2`; Lean side `−ih x u′ − (ih/2)u` | agree | none |
| 1.4 change of quantization | `A = x hD` | `a_1 = xξ`, `a_{1/2} = xξ + ih/2`; `e^{(ih/2)D_xD_ξ}` sends the second to the first | sound | none |
| 2.1 Moyal, Lean `weylQuantization_comp` | `x # ξ`; `x² # ξ²`; `(xξ) # (xξ)` | `xξ + ih/2`; `x²ξ² + 2ihxξ − h²/2`; `x²ξ² + h²/4`; first-order term `(h/2i){a,b}` | sound | none |
| 2.2 Calderón–Vaillancourt, sup bound | `a = 1`; `2e^{−(x²+ξ²)/h}` | norm 1; projection, symbol integral `2πh` | sound | none |
| 2.3 parametrix, Beals, symbols from norms | `1 + x² + ξ²`; `e^{ix/h}`; `φ(z/h)` | inverse norm `1/(1+h)`; `[hD, e^{ix/h}]` norm 1; right side `O(h^{n/2})`, left `sup\|φ\|` | third item false if uniform | R06 |
| 2.4 Gårding, Lean `weylQuantization_inner_ge_neg` | `x²ξ²`; h ∈ [h₀, 1] | `((xξ)^w)² − h²/4`; large h absorbed in C | sound | none |
| 3.2 Helffer–Sjöstrand | scalar A = λ, pin's Cauchy–Pompeiu | pin: `f(λ) = (1/π)∫∂̄f̃ (λ−z)⁻¹`; README right side `−f(λ)` | false sign | R01 |
| 3.3–3.4 functional calculus, trace | oscillator, ℓ = 1, 2 | `Σ f((2k+1)h)` vs `(2h)⁻¹∫f`: difference `O(h)` total, i.e. `O(h²)` inside; route sign `(−1)^ℓ` | statement sound, route sign | R01 |
| 4.2 Egorov (compact support) | `q = 0`; quadratic q | `b_t = a`; `d/dt = (i/h)[Q,·]`, `(i/h)(h/i){q,a} = H_q a` | direction consistent | none |
| 4.3 Egorov (Schrödinger) | `V = \|x\|²` | `x cos 2t + hD sin 2t`; flow `(x cos 2t + ξ sin 2t, −x sin 2t + ξ cos 2t)` | sound | none |
| 5.1 functionals and vague limits | `a(0)`; `a′(0)`; `a(j)` | δ₀; unbounded; limit 0 with C = 1; diagonal argument with `2Cη + ε_j` | sound | none |
| 5.2 existence, Lean `exists_semiclassicalMeasure` | n = 0; non-locally-finite μ | point mass; excluded once the true measure is nonzero | sound | none |
| 5.3 support, invariance, Lean `semiclassicalMeasure_invariant` | `p = ξ(1+x²)`, `u = π^{−1/2}(1+x²)^{−1/2}` | `p^w u = 0`, `‖u‖ = 1`, flow `tan(t+c)` incomplete; Lean statement (confining) unaffected | README invariance ill-posed | R05 |
| 5.4 wavefront set, propagation | conjugation by `e^{−itP/h}` | `a^w U = U (a∘κ_t)^w + O(h)`, so `WF(Uu) = κ_t(WF u)` | sound | none |
| 6.1 stationary phase with symbols | `φ = x²/2`, `a = e^{−x²/2}`; `e^{−x²/h}` | `(2πh/(h−i))^{1/2}`; `(2πh/(2−i))^{1/2}`; exponent `m/2 + k − δ(2k+m+1)` | matches AsymptoticExpansions §6.4 | none |
| 6.2 Morse–Bott, Lean `stationaryPhase_morseBott` | circle phase `(\|z\|²−1)²/4`; d = 0; k = 0 | `φ″(1) = 2`, leading `(πh)^{1/2}e^{iπ/4}∫a`; k = 0 gives 0 = 0 | sound | none |
| 6.3 Morse index | free particle; oscillator, T ∈ (π/2, π) | pin crossing form `X·Y′ = −2 < 0`, μ = −½, index 0; one eigenvalue `π²/(2T²) − 2 < 0`, μ = −3/2 | sound | C04 |
| 7.1–7.2 WKB, Lean `schrodinger_wkb` | `p = xξ`; `p = \|ξ\|²`; h = 0 | `(h/i)(xa′ + ½a)`; transport `T a_j = iΔa_{j−1}`; at h = 0: 0 vs 1 | Lean false at h = 0 | R02 |
| 7.3–7.4 Lagrangian states, symbols | Airy phase `xθ − θ³/3`; stabilisation by `½Qη²` | `(2π)^{1/2}h^{−1/6}Ai(−h^{−2/3}x)`; branch phases `e^{∓iπ/4}`; symbol covariant | sound | none |
| 7.5 admissibility, signature cocycle | circle, flow orientation | `∮ξdx = πE`, μ = −2, `E = h(2k+1)`; jumps sum −2 (or +2), not 1 | cocycle item false | R03 |
| 7.6 quasimodes, Lean `bohrSommerfeld_quasimode_one_dim` | oscillator; `V = (x²−1)²`, window [1, 2] | `S = πE/2`; hypothesis holds, `p⁻¹(1)` singular at (0, 0) | missing hypothesis | R04 |
| 8.1 Weyl's law, Lean `weyl_law` | n = 1, 2 oscillators; n = 0 | `b/(2h)`; `b²/(8h²)` both sides; n = 0 vacuous | sound | none |
| 8.2 harmonic approximation, Lean `groundEnergy_harmonicApproximation` | double well; `x⁴`; Simon's scaling | `V″(±1) = 8`, `e₁ = e₂ = 2`; `h^{4/3}`; `h²(λe_n + O(λ^{4/5}))` | sound, locator imprecise | C01 |
| 9.1 quadratic propagators | `q = x² + ξ²`, t = π/4; `q = xξ` | `κ = J`, `F_h⁻¹ x F_h = hD`, `F_h⁻¹ hD F_h = −x`; `e^{−t/2}u(e^{−t}x)` | sound | none |
| 9.2 local quantization | `κ = J` on a ball | `b = a∘J` exactly | consistent with 9.1 | none |
| 9.3 short-time propagator | `p = \|ξ\|²`; oscillator | `φ = ⟨x,η⟩ − t\|η\|²`, `U = e^{ithΔ}`; `∂x/∂y = cos 2t` vanishes at π/4 | sound | none |
| Conventions: bracket, Maslov | `{x, ξ}`; pin's `poissonBracket`; circle | −1; `ω(X_F, X_G) = dF(X_G)`, so `{p,q}` is the pin's bracket of `q, p`; μ = ±2 | consistent | none |

Supplier citations of the sections (all new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | TimeFrequencyAnalysis §3.1 | yes | yes | kernel `∫ a((s+t)/2, p) e((s−t)·p) dp`, frequency in cycles |
| 1.4 | AsymptoticExpansions §6.3 | yes | yes | quadratic phase, Schwartz amplitude |
| 2.2, 3.4 | TimeFrequencyAnalysis §3.3 | yes | yes | `‖Op(a)‖_{S²} = ‖a‖₂`; rescaling gives `(2πh)^{−n}` |
| 3.1 | SchrodingerOperatorsAndSpectralTypes §2.1 | yes | yes | bottom of the spectrum over a core |
| 6.1 | AsymptoticExpansions §§6.4–6.5 | yes | yes | remainder `C S λ^{−m/2−k}`, S over `2k+m+1` derivatives |
| 6.2 | AsymptoticExpansions §§6.3, 6.5 | yes | yes | |
| 6.3 | HeegaardFloer §3.4 | yes | in outline | formula not written there; at the pin (C04) |
| 6.3, 8.2 | SchrodingerOperatorsAndSpectralTypes §1.6 | yes | yes | min–max values |
| 7.1, 7.4 | GeometricQuantization §5.1 | yes | yes | half-density bundle, `L_v` with half divergence |
| 7.2 | CotangentLagrangian §2.2 | yes | yes | graph of a one-form Lagrangian iff closed, exact iff exact |
| 9.2 | DifferentialGeometry §1.4 | yes | yes | Cartan's formula `L_V φ = ι_V dφ + dι_V φ` |
| 9.3 | CotangentLagrangian §3.0a | yes | yes | generating functions |

- Source locators checked against the text: 1 source (Simon83, pp. 296–301: hypotheses (A1)–(A4), (3), (6), Theorem 1.1, (14), Theorem 3.2); the other locators are under Not verifiable.
- Library declarations opened at the pin: 31 Tau Ceti names of the supplier contracts found; statements read for the Cauchy–Pompeiu formula, `hamiltonianVectorField`, `poissonBracket`, `stdSymplecticForm`, `quantizeSchwartzValue`, `IsSemiclassicalSymbol`, `symbolSeminorm`, `Symbol.exists_forall_eLpNorm_quantizeSchwartzValue_le`, `Matrix.UnitaryGroup.maslovIndex`, `TotallyRealLoop.maslovIndex`, `Matrix.IsHermitian.signature`; 12 Mathlib names found.
- Cross-roadmap citations resolved on main: 12 sections of 7 roadmaps (table above), plus TurningPointsAndUniformAiryExpansions §7.1, PseudodifferentialOperators §2.2, HeegaardFloer §1.10, MorseTheory Layers 1 and 5, RiemannianGeometry R3 in prose.
- Dependency check: `depcheck: 77 roadmaps, 271 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (14 theorems). One-tactic probe (`rfl`, `simp`, `infer_instance`): none of the 14 closes. Elaborated signatures compared with the README: no binder lost.
- Downstream use: Weyl's law for `−h²Δ + V`, 5 clauses: confining V → Conventions and `IsConfining`; discrete spectrum and eigenbasis → §3.1; counting function → §8.1; phase-space volume → Mathlib `volume`; `o(1)` → §3.4 trace formula. Egorov for Schrödinger propagators, 4 clauses: propagator → §3.1 (Stone); flow → §4.1; symbol of `a∘κ_t` → §4.3; norm error → §2.2. Bohr–Sommerfeld quasimodes, 5 clauses: Λ and ρ → §§7.3–7.4; μ → `TauCeti.TotallyRealLoop.maslovIndex`; admissibility → §7.5; state → §7.5 (rests on the item of R03); `O(h²)` → §7.4.
- Overlap check: read TimeFrequencyAnalysis, QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups, TurningPointsAndUniformAiryExpansions, AsymptoticExpansions, QuantumHarmonicOscillator, HamiltonianSystems; the one-dimensional Bohr–Sommerfeld rule is shared by design (eigenvalue side TurningPointsAndUniformAiryExpansions §7.1, quasimode side here); nothing owned twice.
- Filed text: none found.

Source independence: 3 passages compared with 1 source (Simon83: the statement, the route and the docstring of §8.2), none shared; largest share Zworski, 61 of 84 locators; contents not compared with Zworski's table of contents, which could not be read; by the README's own locators Layers 1–2 draw on its Chapters 4, 5, 8, Layer 3 on 6, 10, 14, Layer 8 on 6, Layers 6–7 on other sources: not a one-to-one run.

Research link: The calculus, Egorov's theorem and defect measures are the tools of quantum ergodicity and spectral asymptotics (Zworski 2012, per the README); the harmonic approximation is the semiclassical step of Witten's proof of the Morse inequalities (Simon 1983, introduction, read).

Scope: mainstream mathematics — Zworski, Semiclassical Analysis, AMS GSM 138, 2012 (DOI 10.1090/gsm/138 resolves to the AMS; page not readable); Simon, Ann. Inst. H. Poincaré A 38 (1983), read on Numdam; Guillemin–Sternberg (International Press 2013), Bates–Weinstein (AMS 1997), Robbin–Salamon (Bull. LMS 1995) as the README gives them. No cited work is the pull request author's.

## Not verifiable

- Zworski, *Semiclassical Analysis*: no legal copy found (the AMS page refuses automated access, no author-page copy at the address tried); every Zworski locator of the sample (§§1.1, 1.4, 2.1, 2.2, 2.3, 4.2, 4.3, 5.3, 5.4, 9.2) is unverified, including whether Theorem 11.1 is stated for `S(m)` and the star-shaped hypothesis of Theorems 11.3–11.4.
- Guillemin–Sternberg and Bates–Weinstein: the copies found are on pages whose address does not name an author, so they were not read; the locators of §§6.2, 7.1, 7.3–7.5 are unverified.
- Robbin–Salamon 1995: the publisher's page is closed and no author-page copy was found; Proposition 6.3 and Corollary 6.6 (§6.3), cited by preprint pages, are unverified.
- Dimassi–Sjöstrand, Theorem 8.7, cited through Guillemin–Sternberg: not read.

## Source issues

- none

## For the human reviewers

- Not tested: Zworski's book carries 61 of the 84 locators and could not be read; neither the wording nor the arrangement was compared with it. The Summary says the roadmap follows that book (C02).

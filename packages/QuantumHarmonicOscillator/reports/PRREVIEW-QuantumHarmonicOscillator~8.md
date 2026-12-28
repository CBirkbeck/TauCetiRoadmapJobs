# Review of QuantumHarmonicOscillator (pull request #3033 at ce3079c)

**Verdict:** accepted

**Summary.** Accepted: the eight stated theorems were recomputed from scratch at this head (degenerate cases, conventions, the routes step by step) and against Dixmier, Teschl and DLMF, and they hold as written in the README and in `Suggested.lean`; the Ornstein–Uhlenbeck kernel and semigroup are now taken from Tau Ceti, which settles the main correction of the previous review. Three small corrections and one format note remain, none blocking; two of the corrections and the note were raised before and are unchanged at this head. One licence fact is left for the human reviewers.

## C01 — The route of 4.0 does not use the polynomial growth of the seminorms that the layer says it rests on

The introduction of Layer 4 says the convergence of Hermite expansions in Schwartz space "rests on the polynomial growth of the Schwartz seminorms of the Hermite functions proved in Tau Ceti" (line 450), the *Needs:* line of 4.0 lists `TauCeti.exists_seminorm_hermiteSchwartzMap_le` and `TauCeti.exists_hermiteSchwartzMap_le_of_continuous` (lines 496–497), and the Dependencies of the layer repeat it (line 648). The route of 4.0 uses neither: it bounds the remainder `f − Σ_{n ∈ F} cₙ hₙ` from the ladder relations, Parseval's identity and `sup v² ≤ ‖v‖₂² + ‖v′‖₂²` (I followed it through: the constants `4^ℓ`, `2ℓ + 1` and `(1 + i + 2ℓ)^(2ℓ)` are right). Only step (ii) of 4.2 uses a growth bound, the complex one. An implementer scheduling 4.0 from its *Needs:* line is sent to two theorems the proof never touches.

The text would be accurate as "It begins with the convergence of Hermite expansions in Schwartz space; 4.2 also uses the polynomial growth of the Schwartz seminorms of the Hermite functions proved in Tau Ceti", with the two growth theorems taken off the *Needs:* line of 4.0 (they stay cited in the section). The description's clause "which the route uses" (in the bullet on 4.0) has the same slip.

## C02 — Mehler's formula for complex `z`, the input of 4.1, has no owner but a DLMF equation

The route of 4.1 starts from DLMF 18.18.28 at `z = e^{−(ε + it)}`, and the *Needs:* line says "DLMF 18.18.28 for complex `z`" (line 547). DLMF states the identity for `|z| < 1` without proof, and no layer here, no supplier section and no pinned declaration proves it off the real axis (the pinned Tau Ceti has the generating function `TauCeti.hasSum_hermiteFunction_mul_pow` and the Gaussian averaging operator, not the bilinear formula). So an implementer of 4.1 meets an identity with no route. The real case is at hand: OrnsteinUhlenbeckSemigroup §1.2 (`hasSum_mehlerKernel` at `d = 1`, `ρ = e^{−t} ∈ (0, 1)`) with the last clause of 3.2 gives `Σ ρⁿ hₙ(x) hₙ(y)` equal to the right side at `z = ρ`.

Two sentences in the route would close it: both sides are holomorphic in `z` on the unit disc (the series because `hₙ(x)² ≤ 2(n + 1)` by `TauCeti.hermiteFunction_sq_le`, the right side because `Re(1 − z²) > 0`), they agree on `(0, 1)` by OrnsteinUhlenbeckSemigroup §1.2, hence on the disc by the identity theorem. Add OrnsteinUhlenbeckSemigroup §1.2 to the *Needs:* line of 4.1.

## C03 — The bound `|hₙ| ≤ π^{−1/4}` is called Cramér's inequality, a name its locator does not carry

The third Check of 4.0 (line 512) and the scope section (line 695) call `|hₙ(x)| ≤ π^{−1/4}` "Cramér's inequality" with the locator DLMF 18.14.9. That equation is the bound with constant `1` on `(2ⁿ n!)^{−1/2} e^{−x²/2} |Hₙ(x)|`, which is the stated inequality, but DLMF gives it no name and refers it to Szász (1951); the description itself attributes the proof of the constant-one bound to Indritz. A reader who looks for the statement under Cramér's name at the locator does not find it. Either drop the name ("the uniform bound `|hₙ| ≤ π^{−1/4}`, DLMF 18.14.9") or attribute it as DLMF does. The mathematics of both sentences is unaffected.

## N01 — The locator of step 4 of 2.1

Step 4 cites "Dixmier, p. 267" (line 253); the argument (the sequence in `X` approximating a vector of the domain of `T`) begins in the last lines of p. 266. "pp. 266–267" is exact.

## Previous review

The previous review had no finding. Its small corrections and format note at this head:

- C01 (the Ornstein–Uhlenbeck kernel and semigroup copied although Tau Ceti has them) — repaired: "The Ornstein–Uhlenbeck kernel and semigroup are Tau Ceti's `TauCeti.Probability.ouKernel` and `TauCeti.Probability.ouSemigroup`" (Layer 3, lines 318–320); step (iv) of 3.1 cites `TauCeti.Probability.eLpNorm_ouSemigroup_le_eLpNorm`; `Suggested.lean` imports `TauCeti.Probability.OrnsteinUhlenbeck.Basic`, states 3.1 with the library semigroup and keeps only `mehlerKernel` as a copy.
- C02 (the route of 4.0 and the growth theorems) — not repaired: "which rests on the polynomial growth of the Schwartz seminorms" stands (line 450). C01 above.
- C03 (Mehler's formula for complex `z`) — not repaired: "DLMF 18.18.28 for complex `z`" stands on the *Needs:* line. C02 above.
- N01 (the page of step 4) — not repaired: "Dixmier, p. 267". N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `exists_nat_eigenvalue_eq` | `V = 0`; `μ = 0`; ℤ-shift `a e_k = (½+k)e_(k−1)`, `b e_k = e_(k+1)`; cutoff `ℂᴹ` | vacuous; `‖ax‖² = 0`, `n = 0`; `(ab−ba)e_k = (3/2+k−½−k)e_k`, `ba e₀ = ½e₀`, `⟪ae₁,e₀⟫ = 3/2`, `⟪e₁,be₀⟫ = 1`; `(ab−ba)e_(M−1) = −(M−1)e_(M−1)` | holds; adjoint relation needed | none |
| 1.2 `vacuum_tower` | `n = 0, 1`; induction step; Fock basis; `C_c^∞` | empty product `1`; `b·∏_(k<n)(N−k)·a = N∏_(k<n)(N−1−k)`; `‖bⁿe₀‖² = n!`; `[x+∂, x−∂]/2 = 1`, `ker a = 0`, both sides `0` | holds; Lean list product is the falling factorial | none |
| Layer 1, second Example | `ℓ² ⊗ F`, `c₀₀ ⊗ F` | `Σ 2^(−k)ε_k` not a finite combination; one kernel complete, the other not | as stated | none |
| 2.1 `rellich_dixmier`, statement | Schrödinger pair; `H = 0`; `H = ℂ`, `P = Q = 0`; `C_c^∞(0,1)`; `n = 0` | `(Q+iP)e_n = √(2n)e_(n−1)` from the two displayed rows; `κ` empty; `0 ≠ −iξ`; `‖Q̄‖ ≤ 1` against `‖Q̄e(k,1)‖² = 3/2`; `√(0/2) = 0` kills `e(k, 0−1)` | holds; both hypotheses needed | none |
| 2.1 route | `SR`, `RS`; `A = (i/√2)T`; step 4; word bound | `SR = P²+Q²−1`, `RS = P²+Q²+1`; `(i/√2)(P−iQ) = (Q+iP)/√2`; `(T*−T)/(2i) = (A+A*)/√2`, `(T+T*)/2 = (i/√2)(A*−A)`; `∏_(i<m)√(2(n+i+1)) = 2^(m/2)√((n+m)!/n!) ≤ 2^(n/2)2ᵐm!` | each step holds | N01 |
| 2.1 against Dixmier, Théorème 1 | hypotheses, conclusion, Rellich | Dixmier: closed Hermitian `P`, `Q`, dense stable `X`, relation on `X`, `P²+Q²` e.s.a. on `X`; concludes `P`, `Q` self-adjoint, `P|X`, `Q|X` e.s.a.; p. 264 calls Rellich's hypothesis much stricter | supported; README not narrower | none |
| 3.1 `hasSum_groundStateTransform_ouSemigroup` | `g = Heₙ`; `t = 0`; `t = −1` | `W(Heₙ/√n!) = hₙ`; `∫|Wg|² = (2π)^(−1/2)∫e^(−u²/2)g²`; Dirac kernel; `e²x²−1` against `e²x²−e²` | holds for `t ≥ 0` | none |
| 3.2 `heat_eq_mehlerHeatKernel` | trace; diagonal; transport; `t = 0`; no dilation at `(1, 1, 0)` | `Σe^(−t(n+½)) = 1/(2 sinh(t/2))`; `(2(cosh t−1))^(−1/2)` the same; both sides `ρ^(1/2)(π(1−ρ²))^(−1/2)exp(−((x²+y²)(1+ρ²)−4ρxy)/(2(1−ρ²)))`; `0^(−1/2) = 0`; exponents `−0.657` against `−0.578` | holds for `t > 0` | none |
| 4.0 `hasSum_hermiteSchwartzMap_expansion` | `f = h₃`; `f = 0`; inputs of the route; `p_{1,0}(h₀)` | `cₙ = δ_{n3}`; zero series; ladder, Parseval, `sup v² ≤ ‖v‖₂²+‖v′‖₂²`, no growth theorem; `π^(−1/4)e^(−1/2)` at `x = ±1` | holds; not in the pinned Tau Ceti | C01, C03 |
| 4.1 `propagator_eq_mehlerPropagatorKernel` | `t = π/2`; `ε → 0`; `f = (1+|y|)^(−1)` | kernel `e^(−iπ/4)(2π)^(−1/2)e^(−ixy)`, `U hₙ = e^(−iπ/4)(−i)ⁿhₙ`; `1−z² → 2 sin t·e^(i(π/2−t))`, exponent `(i/2)(−u²tan(t/2)+v²cot(t/2))` on both sides; `|Kf|` not integrable | holds; `L¹` needed | C02 |
| DLMF 18.18.28 against 3.2, 4.1 | times `π^(−1/2)e^(−(x²+y²)/2)` | `Σzⁿhₙ(x)hₙ(y) = (π(1−z²))^(−1/2)exp((2xyz−(x²+y²)z²)/(1−z²)−(x²+y²)/2)`, `|z| < 1` | as the README reads it | none |
| 4.2 `heisenberg_rotation` | `hₘ`-coefficients; `t = π`; generator | both sides `√((m+1)/2)e^(−it(m+3/2))c_(m+1)+√(m/2)e^(−it(m−½))c_(m−1)`; `e^(−iπ(n+½)) = −i(−1)ⁿ`; `i[H,Q] = P`, `i[H,P] = −Q` | holds for real `t` | none |
| Conventions | `hₙ`; halving; Fourier; `𝓕 = D F₁ D⁻¹` | pin: `Heₙ(√2x)e^(−x²/2)/√(n!√π)`; `hermiteOscillatorCLM = N + ½`; `Σe^(−t(2n+1)) = 1/(2 sinh t)`; conjugation gives `∫e^(−2πisξ)g(s)ds` | agree with the pin | none |
| Copied `CommonInvariantDomain`, `mehlerKernel` | UnboundedOperators and OrnsteinUhlenbeckSemigroup on main | bodies identical; `nelson_essential_selfAdjoint` asks symmetry and a per-vector word bound, no commutation | copies agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | UnboundedOperators §5.3 | yes (main) | yes: `CommonInvariantDomain`, `action`, `restricted`; `nelson_essential_selfAdjoint` with constants depending on the vector | |
| 2.1 | VonNeumannAlgebras V10.ClosedOperators | yes (main) | yes: `T*T`, `TT*` self-adjoint and positive; polar partial isometry between the closures of the ranges of `|T|` and `T` | |
| 2.1 | SelfAdjointSpectralTheory SA-E01, SA-E03, SA-E08, SA-E09, SA-E10, SA-E13 | yes (main) | yes: spectral measure, projection, vanishing on resolvent sets, self-adjoint restriction, gap resolvent, two-sided form bound (used with `β = α = 2j`) | |
| 2.1 (Check) | UnboundedOperators §5.6 | yes (main) | yes: Schwartz space a graph core of the oscillator | Check only |
| 3.1 | OrnsteinUhlenbeckSemigroup §1.2 | yes (main) | yes: `ouKernel_eq_withDensity` for `t > 0` | |
| 3.1 | OrnsteinUhlenbeckSemigroup §2.4 | yes (main) | yes: `ouSemigroup_hermiteProd` for `t ≥ 0` | |
| 3.2 | OrnsteinUhlenbeckSemigroup §1.2 | yes (main) | yes: `mehlerKernel`, the density | |
| Conventions | QuantumFoundations §9.2 | yes (main) | yes: `H = 2N+1`, functional calculus on Hermite coefficients | no route rests on it |
| 1.1 (Check), Layer 2 intro | QuantumFoundations §§6.6, 6.7 | yes (main) | yes: `[a_N, a_N†] = 1 − (N+1)|N⟩⟨N|`; §6.6 needs MetaplecticAutomorphicForms §1.2 | prose |
| 4.2 (prose) | MetaplecticAutomorphicForms §§0.18, 1.3, 2.4c; ThetaKernelsForUnitaryDualPairs §3.45 | yes (main) | yes: headings and subjects as described | not suppliers of a route |

- Downstream use: `rellich_dixmier` (the uniqueness theorem the roadmap is named for), 6 clauses: common invariant domain → UnboundedOperators §5.3 (copied); symmetry → Mathlib `LinearPMap.IsFormalAdjoint`; relation → `action`; essential self-adjointness → `LinearPMap.closure`, `IsSelfAdjoint`; Hilbert basis → Mathlib `HilbertBasis`; Heisenberg matrices → stated. In `Suggested.lean`; elaborates with `[CompleteSpace H]`.
- Downstream use: `propagator_eq_mehlerPropagatorKernel` (cited by the open roadmap FractionalFourierTransform, its 3.1), 5 clauses: `0 < t < π` → stated; `U` on the Hermite basis → `TauCeti.hermiteFunctionLp`; `f ∈ L² ∩ L¹` → `Integrable`; kernel → `mehlerPropagatorKernel`; class equality → `MemLp.toLp`. In `Suggested.lean`.
- Downstream use: `heisenberg_rotation` (cited by FractionalFourierTransform 2.3 and SegalBargmannSpaceAndCoherentStates), 4 clauses: `U` on the Hermite basis → `TauCeti.hermiteFunctionLp`; Schwartz `ψ`, `φ` → Mathlib `SchwartzMap`, `SchwartzMap.toLp`; `Q`, `P` → `SchwartzMap.smulLeftCLM`, `SchwartzMap.derivCLM`; the two rotated identities → stated. In `Suggested.lean`.
- Source locators checked against the text: 9 (Dixmier p. 264, Théorème 1 p. 265, proof pp. 265–267, step 4 at pp. 266–267, Dixmier1958 lines 68–75, 101–114, 164–174; Teschl 2nd ed. §8.3 pp. 212–214 with the ladder argument on p. 213, Theorem 8.6 pp. 214–215, Teschl2014 lines 9163–9258; DLMF 18.18.28 and 18.14.9).
- Library declarations opened at the pin: 37 Tau Ceti names of the README (Hermite function, ladder, oscillator, Parseval, Schwartz, complex Schwartz, Fourier and Gaussian-basis files; nuclear gauge, approximation numbers, diagonal operators; `TauCeti.heisenberg`; `TauCeti.Probability.ouKernel`, `ouSemigroup`, `noiseKernel`, `eLpNorm_ouSemigroup_le_eLpNorm`), all present with the statements the README gives them.
- Cross-roadmap citations resolved: 24 sections of 8 roadmaps on main, and the two open roadmaps that cite this one. No roadmap on main or open states the ladder theorem, the Rellich–Dixmier theorem, either oscillator kernel, the rotation or the Schwartz convergence.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (8 theorems). One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `simp_all`) on a scratch copy: none of the 8 closes. The elaborated types of the 16 declarations were compared with the README statements: equal; no section variable lost.
- Automatic checks: all passed. Dependency check: `depcheck: 179 roadmaps, 1068 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. No change outside the roadmap folder against the base.
- The pull request's title and description against this head: a new roadmap, 8 theorems, 8 definitions, the four Tau Ceti imports, the suppliers and the account of the last repair are as the head has them; one clause is in C01. `metadata.toml` has `topic = "math.MP"` and no `core` key, as QuantumFoundations has.
- Filed text: none found.

Overlap check: read FractionalFourierTransform, SegalBargmannSpaceAndCoherentStates, OrnsteinUhlenbeckSemigroup, SchrodingerOperatorsAndSpectralTypes, QuantumFoundations; the Ornstein–Uhlenbeck kernel, semigroup and Mehler's formula for the Gaussian measure are owned by OrnsteinUhlenbeckSemigroup and Tau Ceti and cited here; the closed oscillator and its functional calculus by QuantumFoundations §9.2; the polynomial growth of the Hermite seminorms by Tau Ceti; the ladder theorem, the Rellich–Dixmier theorem, both oscillator kernels, the rotation and the Schwartz convergence of Hermite expansions are owned here and cited by the two open roadmaps; nothing else shared.

Source independence: 10 passages compared with 3 sources (Dixmier, Teschl, DLMF), none shared beyond formulas the mathematics forces; largest share DLMF, 5 of 12 in-text locators (four of them the one equation 18.18.28), then Dixmier with 4; contents compared with Dixmier (three sections) and DLMF §18.18: independent.

Research link: Layer 2 is the uniqueness theorem of Dixmier (1958) for the canonical commutation relation, which weakens the hypothesis of Rellich (1946); Layers 3–4 are Mehler's formula (DLMF 18.18.28) for the oscillator semigroup and unitary group, tied to the Ornstein–Uhlenbeck semigroup and to the metaplectic action of rotations. Rests on the README and on Dixmier's text.

Scope: mainstream mathematics — Dixmier, Compositio Math. 13 (1956–1958), 263–269 (title page read on Numdam) states 2.1; Teschl, Graduate Studies in Mathematics 157, AMS (title page of the author's edition read) carries the ladder argument; DLMF 18.18.28 (NIST, page read) is Mehler's formula. No cited manuscript or repository is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Rellich (1946): not read; the README cites it through Dixmier, whose p. 264 supports what is said of it.
- Szász (1951), to which DLMF refers equation 18.14.9, and the papers of Cramér and Indritz: not opened; C03 rests on the DLMF page alone.
- The physlib development named in the scope section was not compared with `Suggested.lean`.
- Teschl's book was read in a copy of the author's online second edition held locally; a fresh fetch of it through the sources service was refused.

## Source issues

- **Misprint** in Teschl2014 at the proof of Theorem 8.6, p. 215: the source says the resolvent of `AA*` contributes `+(1/z)` times the kernel projection and ends with `A R A* + 1`; it should be `−(1/z)` times the projection, ending with `A R A* − 1` as in (8.50); affects nothing.

## For the human reviewers

- Licence: the README (scope section, "Related formal work") names the physlib library's oscillator development and says nothing is taken from it; this review did not compare `Suggested.lean` with that repository.

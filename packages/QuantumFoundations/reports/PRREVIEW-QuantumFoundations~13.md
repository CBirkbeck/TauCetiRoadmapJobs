# Review of QuantumFoundations (pull request #8629 at 0c36527)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 39 changed lines since `2c7145c`. The change adds two supplier sections at the end of Layer 8: §8.5 (total momentum and the Lee–Low–Pines unitary) and §8.6 (energy–momentum relation and effective mass). Every formula, sign and Check in them was recomputed and holds, and they agree with the definitions in Dybalski–Spohn §1 and Brooks–Seiringer Part II §1. One finding blocks: §8.5's first theorem says the closed sums `P_j ⊗ 1 + 1 ⊗ dΓ(P_j)` generate the joint translations, and that rests on the two-factor tensor-sum theorem of UnboundedOperators §6.3, which neither the route nor the *Needs:* line of §8.5 cites. There are four small corrections and one format note, none blocking; nothing is left for a human to decide.

## R01 (P2) — §8.5 says the closed sums `P_j ⊗ 1 + 1 ⊗ dΓ(P_j)` generate `e^(ia·P) ⊗ Γ(e^(ia·P))`, but none of the sections it cites proves that a closed tensor sum of operators on two different spaces is self-adjoint with the product group

This statement does not follow from the sections the *Needs:* line names. So an implementer scheduled from that line lacks the input to §8.5's first theorem, and the Lee–Low–Pines step and the decomposition step both depend on it.

§8.5 (line 874) defines `P_tot,j` as the closure on the algebraic tensor product of `𝒮(ℝ^d)` and the projected finite core. It proves the generator identity "using `Γ(exp(itA)) = exp(it dΓ(A))` of §6.3". That identity gives the group on `F` only. Two further facts are needed for `A = P_j` on `L²(ℝ^d)` and `B = dΓ(P_j)` on `F`: the closure of `A ⊗ 1 + 1 ⊗ B` on the algebraic tensor product of graph cores is self-adjoint, and its group is `e^(itA) ⊗ e^(itB)`. Both are in UnboundedOperators §6.3 (UO-F03): it proves `exp(itS) = exp(itA) ⊗ exp(itB)`, and its tensor/power-core adapter with `q(t) = t₁ + t₂` and graph cores `D_j` gives the core statement. It rests on §6.2 (UO-F02).

None of the cited sections supplies this:
- QuantumFoundations §6.3 treats only the `n`-fold sums `A_n` of one operator with itself.
- §6.1 treats only bounded `A ⊗ 1` and `1 ⊗ B`.
- UnboundedOperators §2.3 is strong commutation, and §2.5 the joint PVM of operators on one space.
- VonNeumannAlgebras Layer 2 and §11.3 are about tensor products of algebras.

The other route is not cited either. That route notes the core is invariant under `e^(itP_j) ⊗ Γ(e^(itP_j))` and applies the unitary-group core criterion of UnboundedOperators §5.1.

Smallest change: on the *Needs:* line (line 880) write `UnboundedOperators §§2.3, 2.5, 6.2 and 6.3`, and end the route sentence with "…of §6.3, and UnboundedOperators §6.3 for the closed sum on the tensor product of cores". If the invariant-core route is meant, cite UnboundedOperators §5.1 instead.

## C01 — §8.5's second Check talks about "the domain of the total momentum", which is the closure, but its argument covers only the unclosed sum

"The domain of the total momentum is not all of `𝒮(ℝ^d) ⊗ D_fin`" (line 885) reads as if that domain were a subspace of `𝒮(ℝ^d) ⊗ D_fin`. The reason given, that `(P_j ⊗ 1 + 1 ⊗ dΓ(P_j))(ψ ⊗ g)` is undefined, only shows the sum cannot be applied there.

The intended conclusion does hold for the closure. On the one-particle sector `P_tot,j` is the multiplier `p_j + k_j`, and `∫∫|p_j + k_j|²|ψ̂(p)|²|ĝ(k)|² dp dk ≥ (‖ψ‖²/2)∫k_j²|ĝ(k)|² dk − C‖g‖² = ∞`.

One option: "the sum `P_j ⊗ 1 + 1 ⊗ dΓ(P_j)` is not defined on all of `𝒮(ℝ^d) ⊗ D_fin`, so that space cannot be its initial domain". Another, for the closure: "`ψ ⊗ g` is not in the domain of `P_tot,j`", followed by this computation.

## C02 — §8.5's decomposition step cites VonNeumannAlgebras §11.3, which it does not need, and omits the section that identifies `L^∞(ℝ^d) ⊗̄ B(F)` with fields `p ↦ B(p)`

The phrase "the decomposable operators `p ↦ B(p)`" (line 874) is VonNeumannAlgebras V4.0.Fields. That section takes a standard σ-finite base and separable fibres (here `ℝ^d` and `F`). It proves that an operator commutes with the diagonal `L^∞` exactly when it is an essentially bounded measurable field. That criterion alone makes `ΠBΠ⁻¹`, which commutes with every `M_φ ⊗ 1`, a field.

The commutant step itself needs only `(L^∞ ⊗ 1)′ = L^∞ ⊗̄ B(F)`. This follows from Layer 2's commutation theorem for `B(K)` tensor factors, applied to `L^∞` (its own commutant), and the bicommutant theorem. The general theorem of §11.3 is built on weights and the natural cone of VonNeumannAlgebras Layers 10–11, so citing it schedules §8.5 behind modular theory.

Suggested change: replace `VonNeumannAlgebras §11.3` with `VonNeumannAlgebras V4.0.Fields` on the *Needs:* line. If wanted, also add V4.0.Fields to the VonNeumannAlgebras entry of the supplier contracts.

## C03 — Layer 8's Dependencies paragraph (line 917) no longer covers the whole layer

It lists "§8.1 → §8.2 → §8.3; §8.4 depends on Mathlib only" and the layer's suppliers, but says nothing of §8.5 or §8.6. §8.5 also uses §§6.1 and 6.3 of this roadmap and VonNeumannAlgebras beyond V2. One sentence at the end of the paragraph would fix this, for example "§§6.1, 6.3, 8.1 and 8.3 → §8.5; §8.2 → §8.6; §8.5 also consumes UnboundedOperators Layer 6 and VonNeumannAlgebras V4.0.Fields." Its exact supplier list follows the repairs of R01 and C02.

## C04 — §8.5 attributes `L²(ℝ^d) ⊗ F ≅ L²(ℝ^d; F)` to §6.1, which does not state it

§6.1 builds partial traces and tensor products of model data on V2's completed tensor product. The unitary onto vector-valued `L²` is VonNeumannAlgebras Layer 2's ("the identification with vector-valued L²"), which the *Needs:* line already cites. Suggested change at line 874: "(VonNeumannAlgebras Layer 2)" instead of "(§6.1)".

## N01 — §§8.5 and 8.6 give no locator, although their notions come from the literature

The Lee–Low–Pines unitary `Π = F e^(iP_f x)` is Dybalski–Spohn, §1, (1.3). `E(p) = inf{E : (p, E) ∈ σ(P, H)}` and `M_eff = lim_(p→0) |p|²/(2(E(p) − E(0)))` are Brooks–Seiringer Part II, §1. `M_eff⁻¹ = E_r″(0)` is Dybalski–Spohn, (1.7). Citing them, with the two papers added to the References, would show that §8.6's theorem reconciles the two definitions in use.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
|---|---|---|---|
| §8.5 field momentum `P_f` (Check 1) | sectors `n = 0, 1, 2` | `P_fΩ = 0`; `P` on one particle; `P ⊗ 1 + 1 ⊗ P` on `Sym²`; diagonal in `n`, so it commutes with `N` | holds |
| §8.5 joint translations (Check 3) | `ψ ⊗ Ω`, `ψ ⊗ g` | `exp(itP)` translates `x ↦ x + t`; `Γ(U)Ω = Ω`, `Γ(U)g = Ug`: `ψ(·+a) ⊗ Ω`, `ψ(·+a) ⊗ g(·+a)` | holds |
| §8.5 generator identity | one-particle sector, Fourier variables `(p, k)` | group `(x, y) ↦ (x + te_j, y + te_j)` has generator multiplier `p_j + k_j`, the closure of `P_j ⊗ 1 + 1 ⊗ P_j` on `𝒮 ⊙ 𝒮` | true; input UnboundedOperators §6.3 not cited (R01) |
| §8.5 Lee–Low–Pines conjugation | `U = e^(ix·P_f)`, Schwartz `Ψ` | `−i∂_j(e^(−ix·P_f)Ψ) = e^(−ix·P_f)(−P_(f,j)Ψ − i∂_jΨ)`, so `U(−i∂_j)U⁻¹ = −i∂_j − P_(f,j)`; `P_tot ↦ −i∇_x` | holds |
| §8.5 group form, `F_1` | `U(e^(ia·P) ⊗ Γ(e^(ia·P)))U⁻¹` | equals `e^(ia·P) ⊗ 1`; `F_1` (kernel `e^(−ip·x)`) sends it to `e^(ia·p)`; Dybalski–Spohn (1.3) has `Π = F e^(iP_f x)`, fibre `(P − P_f)²/2` | holds, same convention |
| §8.5 sign Check (Check 4) | `e^(−ix·P_f)` | `−i∇_x ↦ −i∇_x + P_f`; `P_tot ↦ −i∇_x + 2P_f ↦ p + 2P_f` | holds |
| §8.5 decomposability | `B = e^(ia·P) ⊗ 1`; `B = V(x) ⊗ 1`, `V` nonconstant | first commutes with joint translations, `ΠBΠ⁻¹` has fibres `e^(ia·(p − P_f))`; second does not commute, becomes a convolution in `p` | consistent; citation (C02) |
| §8.5 Check 2 | `ψ ≠ 0` Schwartz, `g ∉ H¹` | `∫∫(p_j + k_j)²|ψ̂|²|ĝ|² ≥ (‖ψ‖²/2)∫k_j²|ĝ|² − C‖g‖² = ∞` | conclusion true for the closure; argument covers only the sum (C01) |
| §8.6 range of `E(p)` | `(p, E) ∈ σ(P, H)` | marginal of the joint PVM is `P_H`, so `E ∈ σ(H)`; closed and bounded below, so the infimum is attained | holds |
| §8.6 free-particle Check | `H₀ = −Δ/(2m)`, `P = −i∇`, README transform | `FP_jF⁻¹ = 2πξ_j`, `FH₀F⁻¹ = 4π²|ξ|²/(2m) = |p|²/(2m)`; support is the paraboloid; `M_eff = m` | holds |
| §8.6 effective-mass Checks | `‖p‖`, `‖p‖⁴`, `‖p‖ + ‖p‖²`, `‖p‖²(2 + sin(1/‖p‖))` | quotients `‖p‖/2 → 0`; `1/(2‖p‖²) → ∞`; `‖p‖/(2(1 + ‖p‖)) → 0`, not `1/2`; `1/(2(2 + sin)) ∈ [1/6, 1/2]` | all hold |
| §8.6 inverse-curvature theorem | `‖p‖² + ‖p‖⁴`; `−‖p‖²`; `‖p‖⁴`; non-radial `p₁² + 2p₂²` | `E_r″(0) = 2`, quotient `→ 1/2`; `c < 0` gives `E(p) < E(0)`; `c = 0` gives `M_eff = ∞`, theorem silent; non-radial: `1/2` along `e₁`, `1/4` along `e₂` | hypotheses needed and sufficient as stated |
| §8.6 `P = 0` Check | `P = 0`, any `H` | joint PVM `δ₀ ⊗ P_H`, support `{0} × σ(H)`; `E(p) = ∞` for `p ≠ 0` | holds |
| Consumer use of §8.6 (MathematicalQuantumTheoryDictionary 2.3, zero coupling) | `E(p) = min(κ|p|², ν)` | quotient `1/(2κ)` for `|p|² < ν/κ`: `1/2` at `κ = 1`, `1` at `κ = 1/2` | consistent with §8.6's definition |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.5 | UnboundedOperators §2.3 | yes, "2.3 Strong commutation (UO-B03)" | yes: strong commutation equals commuting Stone groups, for `dΓ(P_j)` and `P_tot,j` | |
| §8.5 | UnboundedOperators §2.5 | yes, "2.5 Joint PVM and joint calculus (UO-B04)" | yes: joint PVM and calculus of finitely many strongly commuting operators | |
| §8.5 | VonNeumannAlgebras Layer 2 | yes | yes: completed tensors, vector-valued `L²`, `L^∞` MASA, commutation theorem for `B(K)` factors | also covers the step §11.3 is cited for (C02) |
| §8.5 | VonNeumannAlgebras §11.3 | yes, "11.3 The standard form" | yes: `(M ⊗̄ N)′ = M′ ⊗̄ N′` | more than needed (C02) |
| §8.5 (route) | UnboundedOperators §§6.2–6.3 (not cited) | yes, UO-F02, UO-F03 | yes: closed tensor sum, `exp(itS) = exp(itA) ⊗ exp(itB)`, tensor-core adapter | missing from the *Needs:* line (R01) |
| §8.6 | UnboundedOperators §2.5 | yes | yes: joint PVM of `(P_1, …, P_d, H)`, `n = d + 1` | its support is §8.6's joint spectrum |

- Previous review of this folder: no finding; its one small correction was repaired at that head. Nothing to check again.
- Change: `README.md` only, 39 lines added (§8.5 and §8.6 as `###` headings after §8.4, before `### Examples`; ids are the next free ones), no line removed. `Suggested.lean` and `metadata.toml` (math.MP, no `core` key, correct) are unchanged. Outside its four folders the pull request changes nothing.
- Locators: the two sections carry none. None of the 15 seeded targets lies in the change or is affected by it, and the README flags no locator as unverified. The sections were compared with Dybalski–Spohn §1 ((1.3), (1.5), (1.7)) and Brooks–Seiringer Part II §1 (arXiv v1): `Π`, `E(P)` via the joint spectrum, and `M_eff` agree.
- Supplier sections opened on main: UnboundedOperators §§2.3, 2.5, 2.6, 5.1, 6.1–6.3; VonNeumannAlgebras Layer 2, V4.0.Fields, §11.3; internal §§6.1, 6.3, 6.4, 8.1–8.3. Mathlib at the pin: `Convex.taylor_approx_two_segment` and `second_derivative_symmetric` (`Mathlib/Analysis/Calculus/FDeriv/Symmetric.lean`) cover §8.6's route.
- Dependency check: `depcheck: 121 roadmaps, 556 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s) against 2c7145c1eba5`. Every automatic check passed on this head.
- Elaboration: `lake env lean` on `TauCetiRoadmap/QuantumFoundations/Suggested.lean` gives six `declaration uses sorry` warnings and nothing else. The file is unchanged, so the `#check @` comparison and the one-tactic probe were not repeated.
- Downstream use: MathematicalQuantumTheoryDictionary 2.2 (fibre decomposition), 5 clauses: `P_f` → §8.5; `P_tot` generates the joint translations → §8.5, whose route needs UnboundedOperators §6.3 (R01); `Π` sends `P_tot` to `p` → §8.5; direct integral of fibres → §8.5 with VonNeumannAlgebras V4.0.Fields (C02); `Γ(U)a(f)Γ(U)* = a(Uf)` → QuantumFoundations §6.4. Downstream use: MathematicalQuantumTheoryDictionary 2.3, 3 clauses: real-valued fibre energy near 0 → its 2.2 (`inf σ(H(p))`, `H(p)` bounded below); quotient limit and positivity condition → §8.6; agreement with the joint-spectrum `E(p)` → recorded there from Brooks–Seiringer Part II §1.
- Filed text: none found.

Overlap check: read UnboundedOperators, VonNeumannAlgebras, RelativisticQuantumFieldTheory, NoncompactQuantumSymmetry (main and the head of the open revision that changes this roadmap), QuantumHarmonicOscillator and SchrodingerOperatorsAndSpectralTypes (open), and the consumer MathematicalQuantumTheoryDictionary. Owners of the shared objects:
- tensor sums: UnboundedOperators §§6.2–6.3, not cited (R01);
- joint PVM: UnboundedOperators §2.5, cited;
- decomposable fields: VonNeumannAlgebras V4.0.Fields (C02).

NoncompactQuantumSymmetry's joint translation spectrum of Poincaré representations is a different object from §8.6's `E(p)`. The consumer cites §§8.5–8.6 and restates neither. The open revision of this roadmap merges cleanly and adds no §8.5 or §8.6.

Source independence: changed passages only; 6 passages of §§8.5–8.6 (the two statements, §8.6's route, three Checks) compared with 2 sources (Dybalski–Spohn §1, Brooks–Seiringer Part II §1): the only shared material is formulas (`Π`, `E(P)`, `M_eff`), no sentence; the change carries no locator; arrangement not compared (no layer added, removed or reordered).

Research link: end theorems are the Kakutani–Mackey (1944), Alfsen–Shultz (1978, 1998), Iochum–Shultz (1983), Connes (1974) and Uhlhorn (1963) theorems; the added §§8.5–8.6 are the fibre-decomposition and effective-mass notions of Dybalski–Spohn (2020), Brooks–Seiringer (2024) and Brooks (2026) on the polaron; rests on the README summary and these papers' §1.

Scope: mainstream mathematics — Alfsen–Shultz, Acta Math. 140 (1978); Iochum–Shultz, J. Funct. Anal. 50 (1983) (manifest DOIs); Connes, Ann. Inst. Fourier 24 (1974) (read on Numdam). Added §§8.5–8.6: Dybalski–Spohn, Ann. Henri Poincaré 21 (2020); Brooks–Seiringer, Publ. Math. IHÉS 140 (2024) (arXiv journal references). No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Published versions of Dybalski–Spohn and Brooks–Seiringer Part II: only arXiv v1 was read, so equation numbers (1.3), (1.7) and the §1 definitions are assumed unchanged in print.
- Alfsen–Shultz 1978 and 1998, Iochum–Shultz 1983, Davies–Lewis 1970, Łuczak–Podsędkowska 2015, Gudder–Boyce 1970 are recorded as uncertified; no changed line cites them.

## Source issues

- none

## For the human reviewers

- none

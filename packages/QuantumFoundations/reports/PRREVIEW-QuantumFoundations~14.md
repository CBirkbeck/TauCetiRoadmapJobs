# Review of QuantumFoundations (pull request #8629 at f80640e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 43 changed lines since `2c7145c`. The change adds §8.5 (total momentum and the Lee–Low–Pines unitary) and §8.6 (energy–momentum relation and effective mass) at the end of Layer 8, one sentence to the VonNeumannAlgebras supplier contract and two references. Accepted: the one finding of the previous review is repaired, every formula, sign and Check of the two sections was recomputed and holds, each supplier section cited states what is used, and the two source locators were read at their place. There is no small correction and one format note, not blocking; nothing is left for a human to decide.

## N01 — Two Checks use a section that their *Needs:* line treats differently from the statement

§8.6's *Needs:* line (line 901) lists §8.2, which only the first Check (the free particle) uses; the statement and its route need UnboundedOperators §2.5 and Mathlib alone. §8.5's second Check (line 885) uses the `D_fin` of §6.4, which the line does not list. Marking each as used by the Check only would keep §8.6 from being scheduled behind §8.2.

## Previous findings

- R01 — repaired: the route now reads "by UnboundedOperators §§6.2 and 6.3 the closure of `A₁ ⊗ 1 + 1 ⊗ A₂` on the algebraic tensor product of graph cores … is their self-adjoint closed tensor sum `S`, with `exp(itS) = exp(itA₁) ⊗ exp(itA₂)`", and the *Needs:* line has "UnboundedOperators §§2.3, 2.5, 6.2 and 6.3". Both sections state this (table below).
- C01 — repaired: the Check now says "`ψ ⊗ g` is not in the domain of `P_tot,j`" and gives the estimate for the closure; recomputed below.
- C02 — repaired: "VonNeumannAlgebras Layers 1 and 2 and VonNeumannAlgebras V4.0.Fields" replaces the citation of §11.3, and the route names the commutation theorem for `B(K)` factors, the bicommutant theorem and the decomposable-operator criterion.
- C03 — not repaired: deferred (D01)
- C04 — repaired: "`L²(ℝ^d) ⊗ F ≅ L²(ℝ^d; F)` (VonNeumannAlgebras Layer 2)".
- N01 — repaired: "(Dybalski–Spohn, §1)", "(Brooks–Seiringer Part II, §1)", "(Brooks–Seiringer Part II, §1, the definition before Corollary 1.2)", and both papers stand in the References.

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances | Values computed on each side | Result |
|---|---|---|---|
| §8.5 `P_tot,j` as the closure on the tensor product of cores | `A₁ = P_j`, `A₂ = dΓ(P_j)`; `q(t) = t₁ + t₂`, `d_j = 1` | UnboundedOperators §6.3 adapter: restriction to `D₁ ⊙ D₂` essentially self-adjoint with closure the `s + t` integral `S`; `exp(itS) = exp(itA₁) ⊗ exp(itA₂)` | holds, now cited |
| §8.5 joint translations (Check 3) | `ψ ⊗ Ω`, `ψ ⊗ g` | `e^(ia·P)ψ = ψ(· + a)`; `Γ(U)Ω = Ω`, `Γ(U)g = Ug`: `ψ(· + a) ⊗ Ω`, `ψ(· + a) ⊗ g(· + a)` | holds |
| §8.5 field momentum (Check 1) | sectors `n = 0, 1, 2` | `0` on `Ω`; `P` on one particle; `P ⊗ 1 + 1 ⊗ P` on the symmetric two-particle sector; diagonal in `n` | holds |
| §8.5 Lee–Low–Pines conjugation | `U = e^(ix·P_f)`, `Ψ` in the core | `−i∂_j(U⁻¹Ψ) = U⁻¹(−P_(f,j)Ψ − i∂_jΨ)`, so `U(−i∂_j)U⁻¹ = −i∂_j − P_(f,j)`; `P_tot ↦ −i∇_x`; `F_1ψ(· + a) = e^(ia·p)ψ̂` | holds; Dybalski–Spohn's `Π = F e^(iP_f x)` with the same `F` |
| §8.5 sign Check (Check 4) | `U = e^(−ix·P_f)` | `−i∇_x ↦ −i∇_x + P_f`; `P_tot ↦ −i∇_x + 2P_f ↦ p + 2P_f` | holds |
| §8.5 Check 2 | `p = 1, k = −1`; `p = 1, k = −2`; `g ∉ H¹` | `(p + k)² − (k²/2 − p²) = 2(p + k/2)² ≥ 0`: values `1/2`, `0` (equality at `k = −2p`); integral `≥ ½‖ψ‖²·∞ − finite` | holds |
| §8.5 decomposability | `M = L^∞(ℝ^d)`, `K = F` | `(L^∞ ⊗̄ B(F))′ = L^∞′ ⊗ 1 = L^∞ ⊗ 1` (B(K) case, MASA); commutants: `(L^∞ ⊗ 1)′ = L^∞ ⊗̄ B(F)` (bicommutant) | holds |
| §8.6 range of `E(p)` | `(p, E) ∈ σ(P, H)` | `H`-marginal of the joint PVM is `P_H`, so `E ∈ σ(H)`, `E ≥ inf σ(H)`; empty fibre gives `∞` | holds |
| §8.6 free-particle Check | `H₀ = −Δ/(2m)`, `P = −i∇` | under `F_1`: `P_j ↦ p_j`, `H₀ ↦ ‖p‖²/(2m)`; support is the graph; quotient `‖p‖²/(2‖p‖²/(2m)) = m` | holds |
| §8.6 effective-mass Checks | `‖p‖`; `‖p‖⁴`; `‖p‖ + ‖p‖²`; `‖p‖²(2 + sin(1/‖p‖))` | quotients `‖p‖/2 → 0`; `1/(2‖p‖²) → ∞`; `‖p‖/(2(1 + ‖p‖)) → 0`, not `1/2`; `1/(2(2 + sin)) ∈ [1/6, 1/2]` | all hold |
| §8.6 inverse-curvature formula | `‖p‖² + ‖p‖⁴`; `−‖p‖²`; `‖p‖⁴`; non-radial `p₁² + 2p₂²` | `E_r″(0) = 2`, quotient `1/(2(1 + ‖p‖²)) → 1/2`; `E_r″(0) = −2 < 0` excluded; `E_r″(0) = 0` excluded (`M_eff = ∞`); non-radial quotient `1/2` along `e₁`, `1/4` along `e₂` | hypotheses needed and sufficient |
| §8.6 `P = 0` Check | `P = 0`, any `H` | joint PVM `δ₀ ⊗ P_H`, support `{0} × σ(H)`; `E(p) = ∞` for `p ≠ 0` | holds |
| Supplier-contract sentence (line 1117) | VonNeumannAlgebras Layer 2, V4.0.Fields | Layer 2 states the `B(K)` commutation theorem and "the identification with vector-valued L²"; V4.0.Fields the criterion for standard σ-finite bases and separable fibres | true, names only what §8.5 uses |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.5 | UnboundedOperators §2.3 | yes, "2.3 Strong commutation (UO-B03)" | yes: strong commutation as commuting Stone groups | |
| §8.5 | UnboundedOperators §2.5 | yes, "2.5 Joint PVM and joint calculus (UO-B04)" | yes: joint PVM of finitely many strongly commuting operators | |
| §8.5 | UnboundedOperators §6.2 | yes, "6.2 Joint-PVM tensor calculus (UO-F02)" | yes: closed tensor sum `S`, self-adjoint, algebraic tensor domain a graph core | |
| §8.5 | UnboundedOperators §6.3 | yes, "6.3 Tensor spectra and evolution (UO-F03)" | yes: `exp(itS) = exp(itA) ⊗ exp(itB)`; the core adapter for graph cores `D_j` | |
| §8.5 | VonNeumannAlgebras Layer 1 | yes | yes: the bicommutant theorem (§1.3) | |
| §8.5 | VonNeumannAlgebras Layer 2 | yes | yes: completed tensors, vector-valued `L²`, `L^∞` multiplication MASA for σ-finite measures, commutation theorem for `B(K)` factors | |
| §8.5 | VonNeumannAlgebras V4.0.Fields | yes, the labelled paragraph of Layer 4 | yes: decomposable-operator criterion, standard σ-finite base, separable fibres | |
| §8.6 | UnboundedOperators §2.5 | yes | yes: joint PVM of `(P_1, …, P_d, H)`, whose support is the joint spectrum | |

- Change: `README.md` only; §§8.5 and 8.6 follow §8.4 as `###` headings before `### Examples`, with the next free ids; one old line grown at its end inside the supplier contracts; two reference entries; no old line otherwise changed. `Suggested.lean` and `metadata.toml` (`math.MP`, no `core` key) unchanged. Layers at the merge base: all ten kept with their titles.
- Source locators read: 4 (Dybalski–Spohn §1: (1.3) with `Π`, (1.5), (1.7), `DybalskiSpohn20` lines 63–92; Brooks–Seiringer Part II §1: joint spectrum and `E(P)`, lines 49–55, and the effective-mass definition before Corollary 1.2, lines 113–128). The references' journal data agree with the arXiv records of both papers. No seeded target lies in the changed or affected text; the README flags no locator as unverified.
- Supplier sections opened on `main`: UnboundedOperators §§2.3, 2.5, 6.2, 6.3; VonNeumannAlgebras Layers 1 and 2, V4.0.Fields; this roadmap's Conventions and §§6.1, 6.3, 6.4, 8.1–8.3. The UnboundedOperators contract already names UO-B03, UO-B04, UO-F02, UO-F03.
- Pinned libraries: no declaration of the Lee–Low–Pines unitary, an energy–momentum relation or an effective mass in Mathlib or Tau Ceti; none on `main` or at an open head other than this pull request.
- Dependency check: `depcheck: 157 roadmaps, 817 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s) against 2c7145c1eba5`. Every automatic check passed on this head.
- Elaboration: `lake env lean` on `TauCetiRoadmap/QuantumFoundations/Suggested.lean` gives six `declaration uses sorry` warnings and nothing else. The file is unchanged, so the `#check @` comparison and the one-tactic probe were not repeated; the two sections add no headline (the roadmap's file states end theorems only, and §8.6's formula is a statement about a bare function).
- Downstream use: MathematicalQuantumTheoryDictionary 2.2 (fibre decomposition), 4 clauses: `P_f` → §8.5; `P_tot` generates the joint translations → §8.5 with UnboundedOperators §§6.2–6.3; `Π` sends `P_tot` to `p` → §8.5; decomposable fibres → §8.5 with VonNeumannAlgebras V4.0.Fields. Downstream use: MathematicalQuantumTheoryDictionary 2.3, 2 clauses: quotient limit and its positivity condition → §8.6; the joint-spectrum `E(p)` → §8.6.
- Pull request text: the paragraph on supplier additions names §§8.5 and 8.6, the sentence in the VonNeumannAlgebras contract and the two references; it agrees with the head.
- Filed text: none found.

Overlap check: read UnboundedOperators, VonNeumannAlgebras, RelativisticQuantumFieldTheory and NoncompactQuantumSymmetry (main, and the open revision that also changes this roadmap), and the consumer MathematicalQuantumTheoryDictionary; tensor sums are UnboundedOperators §§6.2–6.3 (cited), the joint PVM UnboundedOperators §2.5 (cited), decomposable fields VonNeumannAlgebras V4.0.Fields (cited); nothing else shared. The open revision merges cleanly with this head and adds no §8.5 or §8.6.

Source independence: changed passages only; 6 passages of §§8.5–8.6 (the two statements, §8.6's route, three Checks) compared with 2 sources (Dybalski–Spohn §1, Brooks–Seiringer Part II §1), none shared beyond the formulas for `Π`, `E(P)` and `M_eff`; the change carries 4 locators, 2 to each; arrangement not compared (no layer added, removed or reordered).

Research link: the end theorems are those of Kakutani–Mackey (1944), Alfsen–Shultz (1978, 1998), Iochum–Shultz (1983), Connes (1974) and Uhlhorn (1963); the added §§8.5–8.6 are the fibre-decomposition and effective-mass notions of Dybalski–Spohn (2020) and Brooks–Seiringer (2024) on the polaron. Rests on the README's summary and §1 of the two papers.

Scope: mainstream mathematics — Alfsen–Shultz, Acta Math. 140 (1978); Iochum–Shultz, J. Funct. Anal. 50 (1983) (manifest DOIs); Connes, Ann. Inst. Fourier 24 (1974) (Numdam). Added §§8.5–8.6: Dybalski–Spohn, Ann. Henri Poincaré 21 (2020); Brooks–Seiringer, Publ. Math. IHÉS 140 (2024) (arXiv journal references read). No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The printed versions of Dybalski–Spohn and Brooks–Seiringer Part II: only arXiv v1 of each was read, so the section-level locators are assumed unchanged in print.
- Alfsen–Shultz 1978 and 1998, Iochum–Shultz 1983, Davies–Lewis 1970, Łuczak–Podsędkowska 2015 and Gudder–Boyce 1970 are recorded as uncertified; no changed line cites them.

## Source issues

- none

## For the human reviewers

- none

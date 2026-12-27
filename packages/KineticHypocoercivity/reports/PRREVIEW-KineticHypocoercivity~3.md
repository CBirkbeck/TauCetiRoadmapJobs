# Review of KineticHypocoercivity (pull request #8420 at 7b178a3)
**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings and all three small corrections of the previous review, and a full re-read of every statement, with the new `C¹` essential self-adjointness statement of §4.2 checked against Bogachev–Krylov–Röckner, found no error. There is one small correction (a hypothesis of §4.4 that its route never uses) and one format note, neither blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — The lower bound on `Φ` in §4.4 is used nowhere in the statement's route.

An implementer of `langevin_hasGrowthBound` will carry `hbdd : BddBelow (Set.range Φ)` and never consume it, and a reader cannot tell why it is there. In the route of §4.4 (`TauCetiRoadmap/KineticHypocoercivity/README.md`, lines 456–474) every step rests on the generation hypothesis, the integrability of `e^{−Φ}`, the Poincaré inequality or the Hessian bound: the constant `1` enters the domain through `∫ ‖∇Φ‖² dμ_Φ < ∞`, which the weighted bound of §4.3 gives from the Hessian bound alone, and §§4.1–4.3 do not assume a lower bound (§4.3 says so itself). The lower bound matters only for the existence of a semigroup satisfying the generation hypothesis, by [GS16, Theorem 3.5], and that semigroup is a binder here.

Either say so in one clause in §4.4 ("the lower bound is the class in which [CG] proves the generation hypothesis; the route does not use it"), or drop the hypothesis from the statement and from `hbdd` in `TauCetiRoadmap/KineticHypocoercivity/Suggested.lean`, line 430, which makes the theorem slightly stronger than [GS16, Theorem 1.1].

## N01 — "which now points to this roadmap" (Scope and ownership, line 533) narrates the change.

A reader a year on has no "before". "which points to this roadmap for the `L²` part" says the same.

## Verified sound

Earlier remarks, at this head. R01 (Bochner identity with the operator norm): repaired, §4.3 now reads "`∫ (‖∇²u‖_HS² + ⟨∇²Φ ∇u, ∇u⟩) dμ_Φ`, with the Hilbert–Schmidt norm" and passes to the operator norm by `‖H‖ ≤ ‖H‖_HS`, with the convention added at line 59. R02 (`C^∞` potential in §4.4): repaired, "Let `Φ` be of class `C²` and bounded below" with `ContDiff ℝ 2 Φ` in Lean; the supporting §4.2 is now stated for `C¹` and §4.3 for `C²`. C01 (prior-work sentence): repaired, "none proves the unbounded auxiliary-operator theorem or `L²` hypocoercivity for the Langevin dynamics", in the README and the description. C02 (`frictionRate` docstring): repaired, "The negative of the spectral abscissa". C03 (locator): repaired, "Lemmas 5.3–5.5, Proposition 5.6 and Lemma 5.7", in both places.

Two-dimensional model in the table: `P = diag(1,0)`, `A = [[0,−1],[1,0]]`, `S = diag(0,−1)`, `B = [[0,1/2],[0,0]]`.

| Statement | Instances tried | Left side / construction | Right side / comparison | Result | Change |
|---|---|---|---|---|---|
| §1.1 auxiliary operator, existence and `‖B‖ ≤ 1/2` | `H = ℝ`, `T = t·id`, `t = 0, 1, 2` | `B = t/(1+t²) = 0, 1/2, 2/5` | bound `1/2`, attained at `t = 1`; `B = 0` fails the identity at `t = 1` | holds; GS14 (2.3) read | none |
| §1.1 resolvent formula | `t = 2`, `h = 1` | `Bh + T†T Bh = 2/5 + 8/5 = 2` | `T†h = 2` | agrees | none |
| §1.2 bounds for `A ∘ P` | model, `h = (0,1)` | `Bh = (1/2,0)`, `A Bh = (0,1/2)` | `½‖(I−P)h‖ = 1/2`, `‖(I−P)h‖ = 1` | holds; DMS Lemma 1, GS14 Lemma 2.4 read | none |
| §1.3 first criterion | model, `x = (0,1)`, `PAS = −PA`, `c = −1` | `‖BSx‖ = 1/2` | `(abs c/2)‖(I−P)x‖ = 1/2` | equality; route needs no density, as stated; GS14 Lemma 2.14 | none |
| §1.3 second criterion | model, `x = (x₁,x₂)` | `A²Px = (−x₁,0)`, `x − PA²Px = (2x₁,x₂)`; `BA(I−P) = 0` | `abs x₁ ≤ ½√(4x₁²+x₂²)`, so `c = 1/2` works | holds; GS14 Proposition 2.15 | none |
| §1.4 macroscopic coercivity | model, `x = (1,0)`, `ΛM = 1` | `⟨BAPx, Px⟩ = 1/2` | `ΛM/(1+ΛM)·‖Px‖² = 1/2` | equality; GS14 Lemma 2.12, Corollary 2.13, (2.16) | none |
| §2.1 Lyapunov lemma | `H = ℝ`, `T_t = e^{−t}`, `M = 2`, `a = b = 2`, `λ = 1`; `H = 0`, `a = 2`, `b = 1` | form derivative `−4x²`; on `H = 0` all hypotheses hold | `−2λ⟨Mx,x⟩ = −4x²`, bound `(−1, 1)`; `√(1/2) < 1` | holds; `a ≤ b` needed, as the Check says | none |
| §2.2 dissipation and `ε₀` | `Λm = ΛM = 1`, `c = 0` and `c = 1/2`; route re-derived with `δ = μ/(1+c)` | `ε₀ = 1/4`, `2/15`; `X`-coefficient at `ε₀` is `Λm/2` | `ε₀μ ≤ Λm/2 · μ < Λm` | holds; GS14 Lemmas 2.10, 2.11, 2.16 | none |
| §2.3 abstract theorem | Goldstein–Taylor `k = 1`: `ε = 2/15`, `μ = 1/2` | rate `(1/15)/(34/15) = 1/34`, constant `√(17/13)` | true rate `1/2` (roots of `λ² + λ + 1`) | `1/34 ≤ 1/2`; GS14 Theorem 2.18, DMS Theorem 2 | none |
| §3.1 twisted-norm inequality | `α = β = M`, `t = 1/M ∈ (0,1]`; `m = 0` | all 15 principal minors: Sturm count `0` roots in `(0,1]`, positive at `1/2` and `1` | determinant at `M = 1` is `159431047435/1734383463187903534361900425936896 > 0`; `m = 0` gives `0 ≥ 0` | positive definite for all `M ≥ 1`; V Theorem 18 read | none |
| §3.2 coercive form | `A = I`, `B = 0`, `‖h‖ = 1`, `κ = 1`, `s = 1/18` | `((h,Lh)) = 1 + 18⁻⁴` | `λ((h,h)) = (1+18⁻⁴)/(4·18⁶(1+18^{−1/2}))` | holds; `b/√(ac) = √s` | none |
| §4.1 microscopic coercivity | `f = g(x)`; `d = 1`, `f = g(x)ω` | `0`; `α·β⁻¹∫g²` | `0`; `−∫(Sf)f = α∫g²ω² = αβ⁻¹∫g²` | equality, constant `α` sharp; GS16 Proposition 3.8 | none |
| §4.2 `gibbsGenerator_range_dense` | `d = 0`; `t = 0`; `d = 1`, `Φ = x²/2`, `t = −1`; non-integrable `e^{−Φ}` | constants `= ℝ`; `C_c^∞` dense; `⟨v + Tv, x⟩ = ⟨v,x⟩ − ⟨v,x⟩ = 0`; zero measure | all of `L²`; dense; not dense; trivial | holds, `t ≥ 0` needed; BKR Theorem 7 hypotheses met by `ρ = e^{−Φ}/Z`, `Φ ∈ C¹` | none |
| §4.2 `d = 1` from `d = 2` | `Φ̃ = Φ(x) + y²/2`, `G(x,y) = g(x)` | `⟨w − tT̃w, G⟩` | `⟨W − tTW, g⟩`, since `∫(∂²_y w − y∂_y w) dN = 0` | reduction valid | none |
| §4.2 `langevin_macroscopic_dense` | `Φ = x²/2`, `β = 1`, modes `1, x, ω`; `PA²P` computed | `f − G f_S = 1, 2x, ω`; `P A² f_S = β⁻¹(Δ − ∇Φ·∇)f_S` | nonzero multiples; matches §4.4's `A²Pf` | holds; GS16 Proposition 3.9 (there `C²`) | none |
| §4.3 elliptic estimate | `d = 2`, Gaussian, `u = ‖x‖²/2 − 1`; `d = 1`, `v = x` (cutoff limits) | `∫(Tu)² = 4` | `∫‖∇²u‖_HS² + ∫‖∇u‖² = 2 + 2 = 4`; weighted bound `∫‖∇Φ‖²w² ≤ 2k₀‖w‖² + 8‖∇w‖²` | identity now correct; route needs neither Poincaré nor lower bound | none |
| §4.4 Langevin theorem | `Λ = β = α = 1`, `c₂ = 0`, `ν₁ = 2` | `μ = 1/2`, `q = 15/4`, `(n₁,n₂,n₃) = (24,18,3)`, rate `1/90` | §2.3 rate at `ε = ε₀ = 2/15`: `1/34` | `1/90 ≤ 1/34`; `q(α) > α` checked; GS16 Theorem 1.1 (`C²`, bounded below) | C01 |
| §4.4 `PAS = −α PA` | `f = ω`, `x`-part `1` | `S(ω·∇f_S) = −α ω·∇f_S` | GS16 prints `+α` | README's sign right | source issue |
| §5.1 obstruction | `α = 1, 2, 5/2, 10/3` | `r = 1/2, 1, 1/2, 1/3` | bounds `5/4, 1, 25/29, 75/109`; roots of `λ² + αλ + 1` | holds, equality at `α = 2` | none |

- Source locators checked against the text: 33 found at their numbers (GS14 16, GS16 6, DMS 6, V 3, BKR 2), of which 17 statements read in full against the README's wording of them; none flagged unverified in the README; all 14 sampled sections covered (§§2.1 and 5.1 are proved in the README and were re-derived).
- Library declarations opened at the pin: 9 — `HasGrowthBound.mono_omega` (TauCeti/Analysis/Semigroups/GrowthBound.lean), `restrict`, `mem_graph_generator_restrict_iff` (…/Semigroups/Restrict.lean), `realOperator_hasDerivWithinAt` (…/Generator/OrbitDerivative.lean), `LinearPMap.adjointComp`, `PoincareInequality`, `poincareInequality_iff_forall_hasCompactSupport`, `poincareInequality_stdGaussian`, Mathlib `ae_eq_zero_of_integral_contDiff_smul_eq_zero`.
- Elaboration of `Suggested.lean`: succeeds, 17 `sorry` warnings and nothing else. One-tactic probe (`simp`, `rfl`, `infer_instance` on each of the 17 theorems): none closes. Elaborated signatures compared with the README: the four dropped `CompleteSpace`/`InnerProductSpace` binders are on definitions whose bodies do not need them.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 951 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Cross-roadmap citations resolved: MarkovDiffusionOperators §9.1 (Gibbs item, on main), MarkovProcesses §§9.1–9.2 and 12.1–12.6 and its quoted paragraph (matches the head), LangevinAndHamiltonianMonteCarlo's exclusion of underdamped dynamics.
- Change audit: new roadmap, 17 theorems, 20 definitions/structures/instances as the description says; `core = true` with `math.FA` is right; the only change outside the folder is the one sentence in MarkovProcesses the description names; title and description agree with the head.
- Filed text: none found.
- Headlines (§2.3, §3.1, §4.4, §5.1) are all stated in `Suggested.lean`; the `H¹` decay statement is declared a remark in both files, with no stand-in.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 4 (supplier contract; no `*Needs:*` line cites another roadmap) | MarkovDiffusionOperators §9.1 | yes, Gibbs item on main | yes: `μ_V = e^{−V}dx/Z`, `gibbsMeasure V = volume.tilted (−V)`, identical body | definition only; the essential self-adjointness there (smooth `V`) is no longer used |

Downstream use: abstract decay (§2.3), 8 clauses: Hilbert space → Mathlib; semigroup, generator, growth bound → Tau Ceti; core and splitting → §2.2; projection → Mathlib `starProjection`; auxiliary operator → §1.1; coercivities → §§1.4, 2.2; auxiliary bounds → §1.3; admissible `ε` → §2.2.

Downstream use: Langevin convergence (§4.4), 9 clauses: `C²` potential, Hessian bound → native `fderiv`; Gibbs and product measure → MarkovDiffusionOperators §9.1, §4.1 definitions; Poincaré → Tau Ceti; generation → explicit binder; mean-zero restriction → `meanZero`, Tau Ceti `restrict`; `Λm` → §4.1; density → §4.2; `c₂` → §4.3 with §1.3; uniform constants → route of §4.4 with §2.3.

Downstream use: obstruction (§5.1), 4 clauses: quadratic potential → native; generation and invariance binders → §4.4; growth bound on the restriction → Tau Ceti; `r(α)` → `frictionRate`.

Overlap check: read MarkovProcesses, MarkovDiffusionOperators, LogConcaveFunctionalInequalities (main and open heads), ExponentialIntegrators, OneParameterSemigroups, LangevinAndHamiltonianMonteCarlo; Gibbs measure and the smooth-potential essential self-adjointness inside diffusion triples: MarkovDiffusionOperators; the `C¹` statement of §4.2 is a kept variant whose difference Scope states; total-variation and Wasserstein convergence of PDMPs: MarkovProcesses; nothing else shared. No other roadmap, open or on main, states the auxiliary operator, the twisted norm or `L²` hypocoercivity.

Source independence: 12 passages compared with 5 sources, none shared; largest share GS14, 8 of 27 locator groups; contents compared with GS14: independent (its §2 is split across Layers 1 and 2 by what the decay theorem needs, its §§3–4 are not used, Layers 3–5 come from other sources; the order 1 → 2 → 4 → 5 is forced by the `*Needs:*` lines).

Research link: Layers 1–2 and 4 are the `L²` hypocoercivity theorems of Dolbeault–Mouhot–Schmeiser (2015) and Grothaus–Stilgenbauer (2014, 2016); Layer 3 is Theorem 18 of Villani (2009); §4.2 rests on Bogachev–Krylov–Röckner (1997). Rests on the sources read.

Scope: mainstream mathematics — Grothaus–Stilgenbauer, J. Funct. Anal. 267 (2014) and Methods Funct. Anal. Topology 22 (2016, journal running head read); Dolbeault–Mouhot–Schmeiser, Trans. AMS 367 (2015); Villani, Mem. AMS 202 (2009); Bogachev–Krylov–Röckner, Ann. Scuola Norm. Sup. Pisa 24 (1997, Numdam title page read). No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [HN, Proposition 5.5] and [CG, Corollary 2.3]: not read (no open copy); their second-hand use was checked in GS16, §3 and Theorem 3.5, printed pp. 160–161, and neither supplies a conclusion of a stated target.

## Source issues

- **Misprint** in GS16 at Proposition 3.11 (proof), printed pp. 163–164: the source says the symmetric part satisfies `PAS = αPA` on the core; it should be `PAS = −αPA`, as its own displayed integration by parts gives; affects the proof.

## For the human reviewers

- none

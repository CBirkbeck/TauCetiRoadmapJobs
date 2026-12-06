# Review of FourierRestrictionSpacesAndKdV (pull request #3964 at 4f6e1a9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 1253 changed lines since `07a895b`. Accepted: no finding. Layers 9–11, the revised Summary, Conventions, scope and supplier contracts, and the 13 new Lean declarations were read in full; every identity, exponent and constant that could be recomputed was recomputed (the normal-form identities (DP1) and (DP2) also numerically, to rounding error), and the locators into Guo, Colliander–Keel–Staffilani–Takaoka–Tao, Babin–Ilyin–Titi, Kwon–Oh, Erdoğan–Tzirakis's paper and Li–Wu agree with those texts. There are three small corrections and four format notes, none blocking. Left to the human reviewers: several routes go beyond the refereed sources, and Erdoğan–Tzirakis's book and Kishimoto's survey could not be read.

## C01 — The criterion of §11.1 assumes `B` bounded and `S(0) = id`; the Lean statement assumes neither

The README (§11.1, "Existence", line 2991) states the criterion for a bounded absorbing `B`, for maps with `S(0) = id`. `isGlobalAttractor_omegaLimit` in `Suggested.lean` has only the semigroup law, continuity of each `S t`, `IsAbsorbing S B` and `IsAsymptoticallyCompact S B`. So the prose and the formal statement differ in generality, and a reader cannot tell whether a hypothesis was dropped by accident.

The Lean statement is true as it stands. In the README's own route, compactness, invariance and attraction use only that every bounded set enters `B` and that `S(t_n)x_n` clusters for `x_n ∈ B`; boundedness of `B` enters only in "`ω(B)` lies in the closure of `B`", which the Lean statement does not claim, and `S(0)ω(B) = ω(B)` follows from `S(0)S(t) = S(t)`. The smallest change is a sentence in §11.1 saying that boundedness of `B` is needed only for the inclusion in the closure of `B` (and for nonemptiness as argued there), and that `S(0) = id` is not used; or add the two hypotheses to the Lean statement.

## C02 — The module docstring gives a reason for not stating the attractor that does not apply to `L²(𝕋)`

The docstring of `Suggested.lean` (lines 9–14) says the global attractor on `L̇²(𝕋)` is not stated "because they need the spaces of Layer 1 for rough functions, which the pinned libraries do not have". For this headline the phase space exists at the pin: Mathlib's `Lp ℂ 2 haarAddCircle` is the carrier of `tsum_sq_fourierCoeff` in `Mathlib/Analysis/Fourier/AddCircle.lean`, which the README already cites. What is missing is the solution map `S(t)` on that space, which §11.2 constructs.

Say that instead: the attractor is not stated because the flow on `L̇²(𝕋)` is constructed in §11.2 and does not exist at the pins. (Stating it with an existentially quantified flow that extends the smooth solutions would be possible; the present choice, the criterion and the three statements for smooth solutions, matches how the file treats the other flows.)

## C03 — Untouched text: README §5.1–§5.2, the line case of the cubic Schrödinger statements still restates NonlinearSchrodingerEquations §4.1

The previous review's small correction is not repaired: the `*Needs:*` line of §5.2 still does not name NonlinearSchrodingerEquations §4.1, which states the case `λ = ∞`, `s = 0` (global solutions in `L²` with conservation of mass). The change does not touch or affect this passage; it is for a separate pull request.

## N01 — Two new titles have TeX outside a code span

`H^{−3/4}(ℝ)` appears in running text in the introduction of Layer 9 (line 2309) and in the reference to Guo (line 3546). A code span around the formula is enough.

## N02 — Untouched text: README References, the title of Kappeler–Topalov (line 3554) still has `H^{−1}(𝕋, ℝ)` outside a code span

The previous review's format note, not repaired; outside this change.

## N03 — Two sentences say the text follows a source

The introduction of Layer 9 says the layer reaches the endpoint "following Guo" (line 2308), and §11.3 heads its route "(the book, pp. 167–168)". The organisation is the roadmap's own (§9.4 comes from another paper, and the routes of §9.2, §9.3 and §9.5 differ from Guo's), so "see Guo" and a locator after the route would say the same without the claim.

## N04 — The six new Mathlib citations carry line numbers

`omegaLimit`, `isClosed_omegaLimit`, `mem_omegaLimit_iff_frequently`, `Metric.thickening`, `Metric.mem_thickening_iff` and `isCompact_iff_isSeqCompact` are cited with `file:line` in the supplier contracts. The lines are right at the pin, but they move with the next Mathlib commit; the name and the file are enough. (The older contracts have the same style.)

## Verified sound

Previous review (of the pull request that added the roadmap): no findings; its small correction and its format note are not repaired and lie in untouched text (C03, N02).

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §9.1 local maximal estimate | kernel majorant; `φ̂ = 1_{[N, N+N^{−1/2}]}` | `∫min(N, N^{1/2}|x|^{−1/2})` over `|x| ≤ CN²` is `~N^{3/2}`; example ratio `N^{1/2}/N^{−1/4} = N^{3/4}` | agrees; Guo (3.2), p. 5 |
| §9.1 spaces, transfer, linear estimates | `Σ_N` of the symbols; cut-off `η(t/T)` on modulation `≤ 1` | telescopes to `1 − χ`; `Σ_{L≤1/T} L·T ≲ 1` | agrees; Guo (2.2)–(2.8), Lemma 3.2, Prop. 3.3, 4.1 |
| §9.2 Proposition 3.9, free case | explicit time integral | `ξ/(−12π²ξξ₁ξ₂)`; data term `N^{−2}`, product term `N^{1/4−1}·N^{1/4−1} = N^{−3/2}` | agrees; Guo pp. 10–11 |
| §9.2 Proposition 3.9, modulated inputs | high modulation `L ≥ cN²M`; geometric series | `M·L^{−1/2}N^{−1} ≤ M^{1/2}N^{−2}`; order `j` term `≤ (2c·M₀/M)^j` | sums over `M ≤ 1`; route closes the step Guo leaves |
| §9.2 Checks | phase; weights | `4π²(ξ³−ξ₁³−ξ₂³) = 12π²ξξ₁ξ₂`; weight `N^{3/2}` against `(1+log N)N^{−3/2}` | agrees; Guo (3.25), p. 9 has the factor `k` |
| §9.3 local theory, scaling | `û_λ(ξ) = λ^{−1}û(λξ)` | ratio `λ^{−3}((1+λ²ξ²)/(1+ξ²))^{3/4} ↑ λ^{−3/2}`; `λ = (R/ε)^{4/3}`, `T = (ε/R)⁴` | agrees; Guo's extra `λ^{3/2}` not needed |
| §9.4 `σ₄`, `M₅` | cancellation; slots; `(a,−a,b,−b)` | `24π³iα·(−S/(48π⁴α)) = −iS/2π`; `4·6πi = 24πi`; `α = S = 0` | agrees; `S = −36M₄` of CKSTT (4.16) with `α₄ = 3α` |
| §9.4 fixed times | block sums at `p = 3/4` | `N^{1/2}·N^{−3/2}·N^{−1/2} = N^{−3/2}`; `N^{−3}N₁^{−1/2}(N₃N₄)^{1/4}` sums to `N^{−3}` | agrees |
| §9.5 five factors | Hölder; interpolation | `3·(1/3) = 1` in `x`, `2·(1/2)` in `t`; `(1/3)(3/4)+(2/3)(1/4) = 5/12` | agrees; Guo (4.23), p. 15 |
| §9.5 almost conservation | worst case `b` on `N₁ ~ N₂` | `N^{−3/2}(N₁N₂)^{3/4}·N^{−9/4}(N₃N₄N₅)^{−1/4}·(N₃N₄N₅)^{5/12}(N₁N₂)^{−1} = N^{−15/4}(N₁N₂)^{−1/4}(N₃N₄N₅)^{1/6}` | summable; Guo Prop. 4.6 |
| §9.6, `exists_sobolevNormSq_sub_le_kdv_endpoint` | `p = 3/4` | `λ ~ N^{2p/(3−2p)} = N`; `N³·N^{−15/4} = N^{−3/4}`; growth `N ~ T^{4/3}`, bound `~T²` | closes; Guo (4.27) not what this gives |
| §9.6, `exists_sobolevNormSq_sub_le_mkdv_endpoint` | Miura, both signs | `v_x ∈ H^{−3/4}`, `‖v²‖_{H^{−3/4}} ≲ ‖v‖₂²`; `N^{1/2}λ^{−1} ~ N^{−1/2}` | agrees |
| Layer 10 changes of variables | KdV, mKdV | `−(16π⁵/3)(U_T+U_YYY) = (16π⁵/3)UU_Y`; `c² = 2π²/3`, sign `+` gives `μ = −1` | agrees |
| §10.1 (K), `P` bound | `(1,1,−2)`; parity of pair sums | `6πin`, phase `24π³nn₁n₂`; `|p|+|q|+|r| ≤ 2|pqr|`; `P = 2 = max` | agrees |
| §10.2 (DP1), (DP2) | random real data on `|n| ≤ 3`, `n = 1, 2, 3, 5, −4` | relative defect `≤ 4·10⁻¹³` for both; with the resonant term of Babin–Ilyin–Titi (3.21): `0.4` to `5` at `n ≤ 3` | README's identities hold; source's do not |
| §10.2 bounds and Checks | `B₂`, `B₃`, `B₄`, `ρ`; `Σn^{−2}` | `N^{−1}`, `N^{−1/4}` from `|P| ≥ |n₂|^{3/4}(|n|/3)^{1/4}`; `B₄` by Schur with `1/(|x+y|⟨x−y⟩)`; `(1/2π²)(π/√3)` | agrees |
| §10.3–§10.4, `periodicSobolevNormSq_sub_eq_zero_of_isPeriodicWeakSolution` | `T < 0`, `T = 0`; weak form; resonant terms of mKdV | vacuous, immediate; `6μ/(k+1)` gives `3∂ₓ(u²)`, `2μ∂ₓ(v³)`; `3Aa_n − 3|a_n|²a_n` cancels the translation | agrees; Kwon–Oh (1.7) |
| §10.5 `L⁶` | period; `f̂ = 1` on `[−K, K]` | `2π/8π³ = 1/(4π²)`; about `6K` triples with `q = p³`, factored bound `‖f‖₂⁶` | agrees |
| §10.6, `exists_tsum_fourierCoeff_sub_le_of_isPeriodicSolution` | resonant weight; phase with `V`; first iterate | `a − 1 − 2s ≤ 0`; `4π²m(3n(n−m)+m²) ≥ π²|m|³`; `6π·2/(24π³) = 1/(2π²)` | agrees |
| Layer 11 change of variables | `c = −2π²/3` | `8π³c = −16π⁵/3`; both norms scale by `(2π²/3)(2π)^{−1/2}` | agrees |
| §11.1, `isGlobalAttractor_omegaLimit` | `x′ = x − x³`; `e^{−t}x`; `B` unbounded; `S(0) ≠ id` | `[−1,1]` against `{−1,0,1}`; `ω(B) = {0}`; proof uses neither hypothesis | true; README narrower than Lean (C01) |
| §11.2, `integral_sq_le_of_isDampedForcedSolution` | nonzero mean; `v = a cos 2πx` | `−2γ‖u‖² + 2∫fu ≤ −γ‖u‖² + ‖f‖²/γ`, no mean needed; `8π³a sin + γa cos + 6πa² sin 4πx` | agrees; Erdoğan–Tzirakis (2), p. 3 |
| §11.3, `exists_tsum_fourierCoeff_sub_le_of_isDampedForcedSolution` | `w = u − ∂ₓ^{−3}f` | `f_v = 6v∂ₓv − γv ∈ H²`; sum `≤ C/(1−e^{−γδ})`; `C` before `R` in the Lean | agrees; paper Thm 1.1, Cor. 1.2 |
| §11.4 | `f = 0`; `r ↓ ‖f‖₂/γ` | `𝒜 = {0}`; `ω(B_r)` in the closed ball of each `r` | agrees; paper Thm 1.6 |
| §11.5, `exists_stationary_of_isDampedForcedSolution` | supremum of `γG(γ)`; `a = 0.02`, `γ = 1` | `0.18747` at `γ ≈ 302`, limit `1/6`; `c₀ = 10.39`; `‖f‖₂ = 3.508`, `c₀‖f‖₂ = 36.5`; rate `γ − 3γ/12` | agrees; `121‖f‖² < γ³` is `γ^{3/2} > 11‖f‖` |
| Scope: local maximal estimate | DispersiveHarmonicAnalysis, list of what it excludes | names local-in-time maximal estimates in `L²_xL^∞_T` | owner is this roadmap |

- Source locators checked against the text: about 65, in Guo (arXiv:0810.3445v2), Colliander–Keel–Staffilani–Takaoka–Tao (arXiv:math/0110045v2), Babin–Ilyin–Titi (arXiv:0910.1389v2), Kwon–Oh (arXiv:1007.0270v2), Erdoğan–Tzirakis (arXiv:1108.3358v1) and Li–Wu (arXiv:0910.4652v1); all on the stated pages. Seeded sample: §9.1, §9.5, §9.6, §10.2, §10.3 and §11.1 checked against these; the sampled sections of Layers 1–8 are untouched and unaffected.
- Library declarations opened at the pin: `omegaLimit`, `isClosed_omegaLimit`, `mem_omegaLimit_iff_frequently` (`Mathlib/Dynamics/OmegaLimit.lean`), `Metric.thickening`, `Metric.mem_thickening_iff`, `isCompact_iff_isSeqCompact`, `tsum_sq_fourierCoeff`; all present at the cited places. Mathlib and Tau Ceti have no global attractor; `TauCeti/Topology/OmegaLimit.lean` treats the ω-limit set of one curve only.
- Cross-roadmap citations resolved on main: DispersiveHarmonicAnalysis §8.2 (dispersive estimate at `θ = 1`), §8.3 (the identity with `1/3`), §8.4 (the `L⁴` maximal estimate); AnalyticNumberTheoryPartI §3.1 (the divisor bound); PoincareBendixson, LyapunovStabilityOfODEs and ConesOfRankKAndMonotoneFlows exist and treat ω-limit sets of orbits.
- Record against the merge base: no heading removed, Layers 1–8 unchanged, no Lean declaration removed or restated; no file changed outside the folder.
- Dependency check: `depcheck: 51 roadmaps, 246 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 26 `sorry` warnings and nothing else; one `import Mathlib`, no `set_option`, no sorry'd data; the elaborated types of the 13 new declarations agree with the README statements, no binder lost. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`) on the eight new theorems: none closes.
- Automatic checks: the only hits are the three TeX fragments of N01 and N02.
- The pull request's title and description agree with the head: Layers 1–8 unchanged, five definitions and eight theorems added, the three new suppliers as listed.

Overlap check: read DispersiveHarmonicAnalysis, NonlinearSchrodingerEquations, CriticalDispersiveScattering (main), IntegrableDispersiveEquations and GeometricWaveEquations (open); nothing shared. The local maximal estimate is excluded by DispersiveHarmonicAnalysis and owned here; NonlinearSchrodingerEquations §5.2 owns unconditional uniqueness for the Schrödinger equation in `H¹(ℝ^d)`, another equation and method; global attractors, weak periodic solutions and resolution spaces occur in no other roadmap, open or on main, and no fully qualified name is shared.

Source independence: changed passages only; 14 passages compared with 6 sources, none shared; largest share Erdoğan–Tzirakis's book, about 35 of about 110 new locators, whose text and table of contents could not be read; contents compared with Guo (its §2–§4 are spread over §9.1–§9.3 and §9.5–§9.6 with §9.4 from another paper) and with Erdoğan–Tzirakis's paper: independent, and the order inside Layers 9–11 is forced by their `*Needs:*` lines.

Research link: Layer 9 is the endpoint theorem of Guo (2009) and Kishimoto (2009); Layer 10 the unconditional uniqueness of Babin–Ilyin–Titi (2011) and Kwon–Oh (2012) and the smoothing of Erdoğan–Tzirakis; Layer 11 the attractor of Erdoğan–Tzirakis (2013), after Ghidaglia and Goubet. Rests on the README's sources and the arXiv texts read.

## Not verifiable

- Erdoğan–Tzirakis, *Dispersive Partial Differential Equations* (Cambridge University Press): no legal copy. Not checked: its locators in §10.1–§10.3, §10.5–§10.6 and §11.1–§11.5, and the slips the README reports in it ((3.37)–(3.38), the counting claim on p. 24, Theorem 3.21, Definitions 5.13–5.14 with Theorem 5.16, Lemma 5.20). The README's own statements at these places were recomputed.
- Kishimoto's survey (RIMS Kôkyûroku 1693): no legal copy found; Theorem 1 (p. 5), Corollary 1 (p. 6) and p. 15 not checked.
- Kishimoto 2009, Ghidaglia 1988, Goubet 2000, Tsugawa 2004, Cabral–Rosa 2004, Temam: cited only as described by other texts; not read.
- The bounds for the derivatives of `σ₄` and `M₅` on pieces (§9.4, "Symbols") and the separation of `M₅` (§9.5): the size bounds they rest on were recomputed, the derivative bounds were not.

## Source issues

- **Gap** in Guo, *Global well-posedness of Korteweg–de Vries equation in H^{−3/4}(ℝ)* (arXiv:0810.3445v2) at Proposition 3.9, pp. 10–11: the source says the bound for free solutions passes to inputs in the dyadic spaces by its extension lemma; it should treat the Duhamel integral separately, since modulated inputs shift the phase and the lemma covers fixed-time operators; affects the proof.
- **Error** in Guo (arXiv:0810.3445v2) at the proof of Proposition 4.6, p. 15: the source says the reciprocal of the product of the multiplier at the fourth and fifth frequencies is bounded by a negative power of `N` times their `3/4` powers; it should assume both frequencies at least `N`, and treat the other orderings; affects the proof.
- **Error** in Guo (arXiv:0810.3445v2) at (4.27), p. 16: the source says the `H^{−3/4}` norm grows at most linearly in time, linearly in the data; it should be a polynomial bound in time and data, which is what the iteration gives; affects a stated result.
- **Misprint** in Colliander–Keel–Staffilani–Takaoka–Tao, *Sharp global well-posedness* (arXiv:math/0110045v2) at (4.5), p. 10: the source says the trilinear multiplier is `−i` times the symmetrized `m²(ξ₁)ξ₁`; it should be `+i` times it, by its (3.3) and `ξ₂ + ξ₃ = −ξ₁`; affects nothing.
- **Error** in Babin–Ilyin–Titi, *On the regularization mechanism for the periodic Korteweg–de Vries equation* (arXiv:0910.1389v2) at (3.15), p. 7, and (3.21), (3.31), pp. 9–10: the source says the first form has `+i/6` times an unrestricted cubic sum, whose resonant part contains the full `L²` norm; it should have `−i/6` and exclude `k₂ + k₃ = 0`, leaving only the cube of the coefficient; affects a stated result.
- **Error** in Erdoğan–Tzirakis, *Long time dynamics for forced and weakly damped KdV on the torus* (arXiv:1108.3358v1) at Theorem 2.1, p. 7: the source says the local solution is bounded by a constant times the norm of the data; it should include the norm of the forcing, since zero data with nonzero forcing give a nonzero solution; affects a stated result.
- **Error** in Erdoğan–Tzirakis (arXiv:1108.3358v1) at §5, p. 17: the source says precompactness of each orbit is stronger than asymptotic compactness; it should say weaker, and use the bound uniform on bounded sets of data from its Corollary 1.2; affects nothing.

## For the human reviewers

- **Scope.** Several routes are in no refereed source, as the README says: §9.2 (Guo's Proposition 3.9 for inputs in the resolution spaces), §9.3 (agreement with the solutions above `−3/4`), §9.4–§9.5 (symbol bounds, separation of `M₅`), §11.5 (iteration on `∂ₓv`).
- **Scope.** `README.md` §9.4–§9.5: the derivative bounds for `σ₄` and `M₅` and the separation argument were not recomputed in this review; the headline `exists_sobolevNormSq_sub_le_kdv_endpoint` is Guo's and Kishimoto's published theorem either way.
- **Not tested.** Erdoğan–Tzirakis's book has the largest share of the new locators (about 35 of 110) and could not be read: wording and arrangement of Layers 10–11 were compared with the authors' paper (arXiv:1108.3358v1) only.
- **Not tested.** Kishimoto's survey (RIMS Kôkyûroku 1693) could not be read; Layer 9 cites it for Theorem 1 and Corollary 1 beside Guo's paper, which was read.

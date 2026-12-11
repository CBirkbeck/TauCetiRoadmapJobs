# Review of HiddenStateElimination (pull request #5418 at 9a7e1b0)

**Verdict:** accepted

**Summary.** Accepted: no finding. The four findings of the previous review are repaired (the density-matrix equation and the transformed trajectory equation are now stated, with hypotheses, in the README and as `sorry` targets), and every formula, Check and model was recomputed at this head without finding a false statement. There are five small corrections (the first is that the pull request's description still describes the earlier, fully proved Lean file) and three format notes, none blocking. The human reviewers are asked about scope and about the sources, none of which could be read.

## C01 — The description describes the Lean file of the earlier head

A reader of the description expects a finished proof development and finds twelve `sorry` targets. Four of its sentences are contradicted by this head:

- "Adds … its README, checked Lean prototype" and "The exact `Suggested.lean` replay exits 0 with warnings treated as errors and no admissions. SHA-256 `626c5c9e…`": the file now has 12 theorems stated with `sorry` and 8 definitions, and its SHA-256 begins `75c6fc17`.
- "The audit of all 19 integrated declarations": the file has 20 declarations and no proofs to audit.
- "The full transformed trajectory equation remains outside the claims of the checked prototype": §2.2 now states it for `Re z > ‖G‖`, and `transformed_trajectory_equation` is a target.
- "A checked scalar control shows …" and "The positive scalar control at `z = 2` passes": the scalar controls are no longer in the Lean file; the control at `z = 1/2` is prose in §2.2.

Text that would be right: "Adds `TauCetiRoadmap/HiddenStateElimination/` with its README, `Suggested.lean` (12 target statements with `sorry`, 8 definitions; it elaborates at Mathlib `9a422c5b`, Tau Ceti `f98bd9c3` with `sorry` the only warning) and topic metadata. The targets include the transformed trajectory equation on `Re z > ‖G‖` and the finite density-matrix memory equation. The earlier proofs of Layers 1 and 2 are not part of this change."

## C02 — §2.1 does not say that Tau Ceti already has the variation-of-constants formula in a more general form

An implementer of §2.1 would reprove what the pin has. `TauCeti.eq_propagator_apply_add_integral` (`TauCeti/Analysis/ODE/VariationOfConstants.lean`) states that a continuous solution of `x(r) = x(t₀) + ∫ (P(u)x(u) + F(u)) du` on an interval is `N_P(t, t₀)x(t₀) + ∫ N_P(t, s)F(s) ds`, for integrable time-dependent `P` and `F`, and `TauCeti.propagator_const` (`TauCeti/Analysis/ODE/Propagator.lean`) gives `N_P(t, s) = exp((t − s)A)` for a constant coefficient. With `P = d` and `F = c∘x` this is the hidden formula of §2.1, after passing from the derivative form to the integral form. The README says only "(Proved here; this is the standard variation-of-constants formula for a bounded generator.)" and routes through the existence and uniqueness theorem.

The target is not a restatement (its hypotheses are in derivative form, on all of ℝ), so it can stay; add the two declarations to the needs line of §2.1 and to the Tau Ceti contracts, and say that the hidden formula is their constant-coefficient case.

## C03 — §2.1 says continuity of x is not assumed, but the first of its two Lean statements assumes exactly that

"Continuity of x follows from its differentiability and is not assumed. Lean: `hidden_continuous_elimination` and `visible_continuous_memory_equation`." The second statement indeed has only the two derivative hypotheses. The first has `hx : Continuous x` and no equation for x, which is the right generality for the hidden formula (x is only a forcing term there, and U need not be complete). Say so: "the hidden formula needs only a continuous x; in the visible equation continuity follows from differentiability".

## C04 — The decomposition of Qρ₀ in §3.1 is stated under a hypothesis it does not use

"If ρ_W and ρ_E are the actual initial marginals, prove the decomposition" (line 181). The right-hand side is `ρ₀ − ρ_W⊗ρ_E + ρ_W⊗ρ_E − ρ_W⊗τ = ρ₀ − ρ_W⊗τ` for every matrix ρ_E, whatever it is, and `irrelevant_part_decomposition` is stated that way (`ρE` arbitrary, `ρ_W` the partial trace). Only the interpretation of the first term as the initial correlation needs ρ_E to be the environment marginal. State the identity for every ρ_E and keep the sentence on the marginal as its reading.

## C05 — `transformed_visible_equation` closes with one `simp` call

On a copy of the file, `simp [← hx, ← hy, ← LinearMap.comp_apply k d, hk]` proves it: it is the substitution `y = k(y₀ + cx)` and nothing else, so as a target it asks an implementer for nothing. If it is kept as the algebraic step behind `transformed_trajectory_equation`, mark it as such in its docstring (a sanity check on the shape of the Schur complement), or keep the identity in §2.2 as prose only. (The other eleven targets do not close with `simp`; `RJ = I` does, as the README says.)

## N01 — Three slips of wording

In §2.2 a full stop splits the first sentence ("… `= y₀`. over any ring."). The Conventions speak of "the continuous prototype", a word left from the earlier Lean file. §1.1 calls MinimalRealizationsOfLinearSystems "the proposed roadmap", which dates the text; "the roadmap MinimalRealizationsOfLinearSystems" suffices.

## N02 — The second line of the Check of §2.1 gives no values

"A second line with d = −1 and the same b, c detects a kernel with the wrong orientation" computes nothing. Values that do it: with a = 0, b = 1, c = −1, d = −1, x(0) = 1, y(0) = 0 one has x′(0) = 0, x″(0) = −1 and x‴(0) = 1; the kernel −exp(−(t−s)) reproduces x‴(0) = 1, the reversed kernel −exp(t−s) gives −1.

## N03 — Names and pointers

The module docstring says each Lean name is the name the README uses, but `traceEnv`, `attachRef`, `irrelevantProj`, `liouvillian` and `realCLM` do not occur in the README (it writes R, J, Q, L); name them once in the Conventions or in §3.1. The Check that opens §3.1 names a tactic and a library lemma; as a Check it would say "Tr_E(σ ⊗ τ) = (Tr τ)σ = σ". The needs line of §2.2 uses ArithmeticDirichletSeriesPartII §0.1a, while the supplier contracts list only §0.1; add §0.1a there.

## Earlier findings

- R01 (§3.1 states no density-matrix equation): repaired. §3.1 now names the blocks "a = RLJ, b = RLQ restricted to the range of Q, c = QLJ and d = QLQ", the norm, "H … any complex matrix", and displays the equation; the undefined "cycle channel" is replaced by a fixed linear update Φ with its own equation.
- R02 (trajectory equation without hypotheses): repaired. §2.2 states it for complex Banach U, V, bounded blocks and Re z > ‖G‖, with ArithmeticDirichletSeriesPartII §0.1a in its needs line.
- R03 (no source locator): repaired as far as can be checked. Each section says "(Proved here.)" where the README's route is the derivation; §3.1 cites Breuer–Petruccione §9.1.1, eqs. (9.4)–(9.9), and §9.1.2. Those locators could not be read (see Not verifiable).
- R04 (`Suggested.lean` states no open result): repaired. The file now states 12 targets with `sorry`, including the cutoff, the trajectory equation and both density equations.
- C01–C06, N01–N03: applied (scalars and cancellation stated with the Boolean counterexample; the six one-line declarations removed; the remarks moved out of the needs lines; `hxc` dropped; Hamiltonians given; Markov parameters named; provenance labels and the foreign import removed; the scalar Check added).
- C07 (description): not applied; the description is unchanged and is now further from the head (C01 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 hidden formula (sampled) | n = 0, 2 | n=0: y₀ = y₀ + empty sum; n=2: d²y₀ + dcx₀ + cx₁ both sides | holds | none |
| 1.1 visible formula, `visible_memory_equation` | n = 0, 1 | x₁ = ax₀ + by₀; x₂ = ax₁ + bdy₀ + bcx₀, K₀ = bc | holds | none |
| 1.2 iff (sampled) | Boolean semiring, a=b=d=id, c=0, x₀=1 | visible 1,1,1 for y₀ = 0 and 1; sources 0 vs 1 | fails without cancellation; hypothesis stated in README and Lean | none |
| 1.2 cutoff | dim Y = 0; nilpotent d on dim 2 | Y = 0: both sides true; d² = 0: bdᵏy = 0 for k ≥ 2 automatically | holds | none |
| 1.2 Check | a=0, c(x)=xe₁, de₁=e₂, de₂=0, b reads e₂ | K₀ = 0, K₁ = 1; y₁=e₁, y₂=e₂, y₃=0; x = 1,0,0,1 | Check true | none |
| 2.1 formulas (sampled) | scalar a=0, b=1, c=−1, d=0 | y = −sin t = ∫₀ᵗ −cos; x′ = −sin t = ∫₀ᵗ (−1)cos s ds | holds | none |
| 2.1 orientation | d = −1, same b, c | x‴(0) = 1 true kernel; −1 with exp((s−t)d) | detects | N02 |
| 2.1 Schrödinger signs | H = [[A,B],[B†,D]] | (−iB)exp(−iuD)(−iB†) = −B exp(−iuD)B†; source −iB exp(−itD)y(0) | as stated | none |
| 2.1 Lean vs README | signatures read | first statement: x continuous, U not complete; second: two derivative hypotheses, U complete | Lean wider in the first | C03 |
| 2.2 algebra (sampled) | scalars A=2, b=c=1, D=1, k=1, x=1 | y = y₀+1, x₀ = 1−y₀; (2−1)·1 = 1 = x₀ + y₀ | holds; one `simp` | C05 |
| 2.2 kernel transform | scalar d=1, b=c=1; X = 0 | Re z>1: ∫e^{−zt}e^{t} = 1/(z−1); z=1/2: e^{t/2} divergent, resolvent −2; X=0: both 0 | holds | none |
| 2.2 trajectory equation | a=b=c=0, d=1; U=V=ℂ | ‖G‖=1; y=e^{t}y₀, ŷ=y₀/(z−1), x̂=x₀/z; z·x̂ = x₀ ✓; ‖d‖ ≤ ‖G‖ via G(0,v) | holds on Re z > ‖G‖ | none |
| 3.1 RJ = I, P² = P (sampled) | Tr τ = 1 | Tr_E(σ⊗τ) = (Tr τ)σ = σ; closes by `simp` on a copy | holds | N03 |
| 3.1 density equation (sampled) | x = Rρ, y = Qρ; H = gZ⊗Z, τ = I/2 | x′ = RLJx + RLQy, y′ = QLJx + QLQy (uses Q² = Q); RLJ = 0, kernel (−ig)²[Z,[Z,σ]] | holds; Tr τ = 1 used | none |
| 3.1 discrete equation | k = 0, 1 | ρ_W(1) = RΦJρ_W(0) + RΦQ·Qρ₀; k=1 adds RΦQ·QΦJρ_W(0) | holds | none |
| 3.1 decomposition | arbitrary ρ_E | right side = ρ₀ − ρ_W⊗τ for every ρ_E | holds without the marginal hypothesis | C04 |
| 3.2 exchange model (sampled) | (∣01⟩ ± i∣10⟩)/√2 | H restricts to gX (X⊗X, Y⊗Y both swap); Z(t) = Z cos 2gt + Y sin 2gt; ⟨Y⟩ = ±1; marginals I/2 | ±sin 2gt, π/(4∣g∣) | none |
| 3.2 dephasing, τ = I/2 (sampled) | two diagonal mixtures | QLJσ = −ig[Z,σ]⊗Z/2; QLQ kills it; kernel −g²[Z,[Z,σ]]; both marginals I/2, stationary | holds | none |
| 3.2 dephasing, τ = ∣0⟩⟨0∣ | σ⊗∣e⟩⟨e∣, e = 0, 1 | L(σ⊗τ) = −ig[Z,σ]⊗τ ∈ range P, QLJ = 0; derivatives −ig[Z,σ], +ig[Z,σ] | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | LinearSystemsAndControl §1.3 | yes, on main | yes: the unrolled formula `A^k x₀ + ∑ A^(k−1−i) B u(i)` in its route | a remark, not in the needs line |
| 1.1 | MinimalRealizationsOfLinearSystems (no section) | yes, open roadmap | yes: it owns Markov parameters `C A^k B` and their realizations | named as a neighbour, not a supplier |
| 1.2 | LinearSystemsAndControl §§2.1–2.2 | yes, on main | yes: unobservable subspace; Cayley–Hamilton cutoff in the route of 2.2 | a remark; the proof does not use it |
| 2.2 | ArithmeticDirichletSeriesPartII §0.1a | yes, on main | yes: transform of a derivative, given `HasLaplace f` and integrability of the weighted derivative; both hold on Re z > ‖G‖ | not in the contracts list (N03) |
| Scope and ownership | LinearSystemsAndControl §2.1 | yes, on main | yes | — |
| Exact supplier contracts | ArithmeticDirichletSeriesPartII §0.1 | yes, on main | yes: `HasLaplace` | — |

- Downstream use: discrete memory equation (Summary, 1.1), 4 clauses: modules over a semiring → Mathlib; the two recurrences → hypotheses; kernel and source → `memoryKernel`, `initialSource`; conclusion → `visible_memory_equation`.
- Downstream use: transformed trajectory equation (2.2), 6 clauses: solutions → hypotheses of 2.1; block operator G → Mathlib `ContinuousLinearMap.coprod`, `prod`; existence of x̂, ŷ → Tau Ceti `ContinuousLinearMap.existsUnique_hasDerivAt_add` and the exponential bound; transforms → `TauCeti.HasLaplace`; transform of x′ → ArithmeticDirichletSeriesPartII §0.1a (`TauCeti.hasLaplace_deriv`); (zI − d)⁻¹ → Mathlib `resolvent`.
- Downstream use: density-matrix memory equation (Summary, 3.1), 5 clauses: R → `Matrix.partialTraceRight` via `traceEnv`; J, Q → `attachRef`, `irrelevantProj`; L → `liouvillian`; norm and real-linear maps → `Matrix.normedAddCommGroup`, `realCLM`; conclusion → `density_memory_equation` from §2.1.
- Source locators checked against the text: 0 of 4 (none of the four cited works could be read).
- Library declarations opened at the pin: 14 (`ContinuousLinearMap.existsUnique_hasDerivAt_add`, `ContinuousLinearMap.exp_add_smul_apply`, `Matrix.discreteState_eq`, `Matrix.discreteState_eq_pow_mulVec_add`, `Matrix.unobservableSubspace_eq_iInf_fin_card`, `Matrix.partialTraceRight_kronecker`, `TauCeti.HasLaplace`, `TauCeti.hasLaplace_deriv`, `TauCeti.not_hasLaplace_cexp_mul_smul_const_of_re_le`, `TauCeti.eq_propagator_apply_add_integral`, `TauCeti.propagator_const`, `TauCeti.Semigroups.StronglyContinuousSemigroup.ofBounded_resolvent_eq_resolvent`, Mathlib `hasDerivAt_exp_smul_const'`, `LinearMap.aeval_self_charpoly`); the seven Tau Ceti modules of the contracts exist.
- Cross-roadmap citations resolved: 6 of 6.
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder.
- Elaboration: `Suggested.lean` elaborates at the pins, `sorry` the only warning (12 declarations). `#check` of the density declarations compared with the README; `traceEnv`, `attachRef` and `irrelevantProj` drop only `DecidableEq`/`Fintype` instances their types do not use.
- One-tactic probe: `simp` closes none of the 12 targets; a `simp` call with its hypotheses closes `transformed_visible_equation` (C05); `RJ = I` closes by `simp` with `Matrix.partialTraceRight_kronecker`.
- Ownership against open pull requests: searched the open roadmaps and main for the projection-operator equation, memory kernels, Markov parameters and the partial trace.

Overlap check: read LinearSystemsAndControl, LinearQuadraticControl, MinimalRealizationsOfLinearSystems, FractionalCalculusAndMittagLeffler; unobservable subspace and matrix cutoff: LinearSystemsAndControl (cited); Markov parameters and their realization theory: MinimalRealizationsOfLinearSystems (named in 1.1); one-sided Laplace transform: ArithmeticDirichletSeriesPartII (cited); nothing else shared.

Source independence: 0 passages compared with 0 sources, since none of the four cited works could be read; largest share Breuer–Petruccione, 2 of 2 section locators; contents not compared (its table of contents was not read), though only §3.1 cites it and Layers 1–2 cite no source.

Research link: Layer 3 is the finite-dimensional, time-independent case of the projection-operator equation of Nakajima (1958) and Zwanzig (1960), as presented in Breuer and Petruccione (2002), §9.1; this rests on the README's reference list only, since none of the three could be read.

## Not verifiable

- Breuer and Petruccione, *The Theory of Open Quantum Systems*, §9.1.1 (p. 442), eqs. (9.4)–(9.9), and §9.1.2 (p. 443): the publisher's page refused the fetch (HTTP 403); section, equation and page numbers not confirmed.
- Nakajima, Prog. Theor. Phys. 20 (1958), and Zwanzig, J. Chem. Phys. 33 (1960): the publishers' pages refused the fetch (HTTP 403).
- Beasley, *The Dirac Time of the Gigantefermion* (Zenodo DOI): the host is in no licence class for the sources service; §10, §11.4 and Appendix C not read.
- The description's replay, axiom audit and topic-checker claims: they concern the earlier Lean file and have no public location.

## Source issues

- none

## For the human reviewers

- **Scope.** Layers 1–2 are standard linear-systems and Duhamel formulas; Layer 3 is their specialisation to finite matrices. The description credits the research direction to an unrefereed Zenodo manuscript (README References, last entry), cited for motivation only.
- **Licence.** The Zenodo manuscript's host could not be classified; the README links it by DOI and copies nothing from it that could be checked.
- **Not tested.** Breuer–Petruccione, the only source with section locators, could not be read: wording and arrangement were compared with no source, and its page and equation numbers are unconfirmed.

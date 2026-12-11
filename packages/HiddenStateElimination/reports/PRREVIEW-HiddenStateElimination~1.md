# Review of HiddenStateElimination (pull request #5418 at 571bbe6)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings. The mathematics that is written down is correct (every formula, Check and example was recomputed), but Section 3.1 never states the density-matrix equation the roadmap is named for, the transformed trajectory equation of Layer 2 is promised and left without hypotheses, no statement carries a source locator, and `Suggested.lean` contains only results it already proves while the three results still to be proved are absent from it. There are seven small corrections and three format notes, none blocking. The human reviewers are asked about scope (the main source is an unpublished manuscript), about the origin and licence of the Lean proofs, and about sources that could not be read.

## R01 (P2) — Section 3.1 does not state the density-matrix memory equation, so the roadmap's namesake result has no statement

An implementer of Layer 3 has nothing to prove: the section says "Apply §2.1 to the visible and hidden ranges of the Liouville generator … and transport the visible variable through R" (lines 113–114) and stops. The equation that results is never written, and three of its clauses have no provider. (i) §2.1 needs real Banach spaces U and V; here they are the ranges of P and Q inside the matrices on the product index set, and Mathlib puts no norm on matrices by default, so the norm must be chosen (any one, all being equivalent, but the statement must say so). (ii) The four blocks are not named; from the Conventions they are a = RLJ, b = RL restricted to the range of Q, c = QLJ, d = QLQ, once the range of P is identified with visible matrices through J and R. (iii) The conclusion is absent. Written out it is

      d/dt ρ_W(t) = RLJ ρ_W(t) + RLQ exp(t QLQ) Qρ₀ + ∫₀ᵗ RLQ exp((t−s) QLQ) QLJ ρ_W(s) ds,

with ρ_W(t) = Rρ(t), for ρ′ = Lρ, H any (Hermitian, if that is intended) matrix and Tr τ = 1. I checked this form against §3.2: for H = g Z⊗Z and τ = I/2 it gives RLJ = 0 and the kernel −g²[Z,[Z,σ]], as the README computes.

The same paragraph asks to apply §1.1 to "a finite cycle channel … using its four blocks" (line 115); the term is defined nowhere in the README and is not standard, so that target cannot be stated either. The smallest change: write the displayed equation in 3.1 with the four blocks, the norm and the hypothesis on H, and either define the cycle channel and state its discrete equation or remove that sentence.

## R02 (P2) — The transformed trajectory equation is announced by Layer 2 and left with unnamed hypotheses

Layer 2 is titled "Continuous elimination and the transformed equation", but 2.2 states only an algebraic identity about arbitrary vectors x̂, ŷ, x₀, y₀ and the transform of the kernel, and then says the trajectory equation "also needs the hypotheses for transforming the trajectories and their derivative and convolution" (lines 100–102) without giving them. Nothing ties x̂ and ŷ to the solutions of 2.1, and the Scope section does not exclude the result, so a reader cannot tell whether it is a target.

No extra hypothesis is in fact needed. With G the block operator on U × V (sup norm), the solution is exp(tG)(x₀, y₀), so ‖x(t)‖, ‖y(t)‖ ≤ exp(t‖G‖)·‖(x₀, y₀)‖ and both transforms exist for Re z > ‖G‖; there ‖d‖ ≤ ‖G‖ < Re z, so zI − d is invertible; the transform of x′ is z·x̂(z) − x₀; and bounded maps pass through the Bochner integral. Hence for Re z > ‖G‖,

      (zI − a − b(zI − d)⁻¹c) x̂(z) = x₀ + b(zI − d)⁻¹ y₀.

The transform of a derivative is ArithmeticDirichletSeriesPartII §0.1a, realised by `TauCeti.hasLaplace_deriv` in `TauCeti/Analysis/LaplaceTransform/Basic.lean`. The smallest change: state this theorem in 2.2 with the half-plane Re z > ‖G‖ and cite §0.1a in its needs line; or say in the Scope section that the trajectory form is outside the roadmap and retitle nothing.

## R03 (P2) — No statement of the README has a source locator

None of the six sections (1.1, 1.2, 2.1, 2.2, 3.1, 3.2) cites a source at any claim, so no result can be checked against the literature and the reader cannot tell which statements are standard and which are new. The References list gives Nakajima (1958) and Zwanzig (1960) with no page, section or equation, an unpublished manuscript by section only and attached to no statement, and "Open Math Team B, lane B4, `LaplaceBridge.lean` and `Counterexamples.lean`", which names files with no public location. I could open none of the three cited works (see the collapsed notes), so nothing here was confirmed against a source.

The smallest change, section by section: where the README's own route is the whole derivation (1.1, 1.2, the algebra of 2.2, the identity of 3.1, the two models of 3.2), say so at the statement, as LinearSystemsAndControl does with "(Proved here.)"; where a result is taken from the literature (variation of constants for a bounded generator in 2.1, the resolvent as the Laplace transform of exp(td) in 2.2, the projection-operator equation of 3.1), give the theorem or equation number and printed page in a refereed text or in the two papers already listed.

## R04 (P2) — `Suggested.lean` states none of the results that remain to be proved, and its docstring names none as not statable

The file has 19 declarations and no `sorry`: everything in it is already proved (it elaborates at the pins with no warning). The results the roadmap still asks for are exactly the ones missing from it: the dimension cutoff of 1.2, the transformed trajectory equation of 2.2 (R02) and the whole of Layer 3. The module docstring mentions none of them. A reader who takes the file as the roadmap's acceptance test concludes that the roadmap is finished after Layers 1 and 2.

All three are statable at the pins. I elaborated, in a scratch file importing `TauCeti.LinearAlgebra.Matrix.Trace.Partial`:

```lean
theorem probe_cutoff {K X Y : Type*} [Field K] [AddCommGroup X] [Module K X] [AddCommGroup Y]
    [Module K Y] [FiniteDimensional K Y] (b : Y →ₗ[K] X) (d : Module.End K Y) (y : Y) :
    (∀ k, b ((d ^ k) y) = 0) ↔ ∀ k < Module.finrank K Y, b ((d ^ k) y) = 0 := sorry
theorem probe_Q (ρ : Matrix (m × n) (m × n) ℂ) (ρE τ : Matrix n n ℂ) :
    ρ - partialTraceRight ρ ⊗ₖ τ =
      (ρ - partialTraceRight ρ ⊗ₖ ρE) + partialTraceRight ρ ⊗ₖ (ρE - τ) := sorry
```

Both statements elaborate. (RJ = I closes by `simp` with `Matrix.partialTraceRight_kronecker` and Tr τ = 1, so it is a Check, not a target.) The smallest change: add the cutoff (the README of 1.2 should also say that the cutoff is n < dim Y, which it leaves implicit), the trajectory equation and the equation of R01 as `sorry` statements, or name each in the module docstring with the carrier it lacks. Whether the finished proofs of Layers 1 and 2 stay in this file is a question for the human reviewers below.

## C01 — The README and the Lean file state Layer 1 and the algebra of 2.2 at different generalities

Layer 1 never says over which scalars it works. The Lean statements are for modules over a semiring, and `visible_history_eq_iff_source_eq` adds `[IsCancelAdd X]`; the README's 1.2 mentions "additive cancellation" only as a proof step. The hypothesis is needed: over the Boolean semiring with X = Y = {0, 1}, a = b = d = id, c = 0, x₀ = 1, the hidden states y₀ = 0 and y₀′ = 1 give the same visible sequence 1, 1, 1, … but the sources 0 and 1. Say in 1.1 "modules over a semiring" and in 1.2 "X cancellative".

In 2.2 the README works "Over ℂ" with zI − d invertible; `transformed_visible_equation` is over any ring, its `a` and `d` stand for the shifted blocks zI − a and zI − d, and it needs only a left inverse `k` of the hidden one. Give the README statement at that generality, or name in the docstring which README letters the Lean letters stand for.

## C02 — Six declarations of `Suggested.lean` ask an implementer for nothing

`source_zero` and `kernel_zero_lag` are `simp` after unfolding; `half_mem_resolventSet_one_complex` is `norm_num`; `not_hasLaplace_exp_one_at_half` is one application of `TauCeti.not_hasLaplace_cexp_mul_smul_const_of_re_le`; `integral_bounded_exp_comp_apply` is `.integral_eq` of the theorem above it; `hasLaplace_bounded_exp_comp_inv` rewrites the resolvent with `spectrum.resolvent_eq`, and its hypothesis `hzρ` follows from `hz`. The README already carries the scalar control as prose. Mark these as sanity checks, or keep them in the README as Checks only.

## C03 — The needs paragraphs of 1.1 and 1.2 make LinearSystemsAndControl a prerequisite of statements that do not use it

The second sentence of each paragraph (lines 45–47 and 58–61) is a remark: the basis-free statement generalises the matrix one and is proved without it. Since every sentence of a needs paragraph is read as a need, 1.1 and 1.2 now wait for LinearSystemsAndControl §1.3 and §§2.1–2.2. Move the two remarks to the prose above the paragraphs. In the first, `Matrix.discreteState_eq` and `Matrix.discreteState_eq_pow_mulVec_add` are Tau Ceti declarations (`TauCeti/LinearAlgebra/Matrix/Control/DiscreteTime.lean`); §1.3 states the formula in its route but does not carry these names, so "Tau Ceti has" is the accurate verb.

## C04 — `visible_continuous_memory_equation` assumes continuity of x that its other hypothesis gives

`hxc : Continuous x` follows from `hx` (a function with a derivative at every point is continuous), and the README's 2.1 asks only for differentiable solutions. Drop `hxc`, or keep it and say why.

## C05 — Three objects are used without being introduced

In 2.1 the "Schrödinger direct-sum specialization" uses B and D with no Hamiltonian; the signs stated are right for i(x, y)′ = H(x, y) with H = [[A, B], [B†, D]] (then a = −iA, b = −iB, c = −iB†, d = −iD, kernel −B exp(−iuD)B†, source −iB exp(−itD)y(0)), and one sentence giving H would let a reader check them. In 3.2 "the two-qubit exchange example" has no Hamiltonian either; only its restriction g·X + scalar to the span of ∣01⟩, ∣10⟩ is given. In the Scope section "a price for postselection" is not a term a reader can look up.

## C06 — The discrete kernel is the sequence of Markov parameters, and the README does not say so

Kₖ = b dᵏ c is the Markov-parameter (impulse-response) sequence of the triple (d, c, b), the object whose realization theory the open roadmap MinimalRealizationsOfLinearSystems plans for matrices over a field (its `IsRealization M A B C`). One sentence in 1.1 giving the literature's name and that neighbour would let readers of either roadmap find the other; nothing needs to move.

## C07 — The description says the README gives the exact hypotheses

"The README gives the exact hypotheses and links related Tau Ceti, Mathlib, and CSLib work." At this head 2.2 says the trajectory equation needs hypotheses it does not list, and 3.1 states no equation (R01, R02). After the repairs the sentence is true; until then: "The README states Layers 1 and 2 with their hypotheses; the transformed trajectory equation and the density-matrix equation are named but not yet stated."

## N01 — Pull-request numbers and provenance labels in the text

The References link three pull requests by number (lines 183, 186, 187) and name "Open Math Team B, lane B4" with two file names; the Lean file repeats the label in a section comment (line 202) and speaks of "the requested identity" (line 328). A reader a year on can resolve none of these. Cite the Tau Ceti modules by name (already done in the supplier contracts) and move provenance to the pull request's description.

## N02 — Form of the Lean file

`public import Lean.Elab.Tactic.Omega` imports a module of another package; import the Mathlib module that provides `omega` instead. The module docstring lacks the usual title and the statement of what is not statable, and reads "checked, proofs". Five theorems have no docstring (`hidden_variation_of_constants`, `source_zero`, `kernel_zero_lag`, `hidden_continuous_elimination`, `visible_continuous_memory_equation`). Of the 19 Lean names only `LaplaceBridge.hasLaplace_bounded_exp_comp` appears in the README, so a prose statement cannot be matched to its formal one.

## N03 — A Check that would pin the sign and the orientation of the continuous kernel

For 2.1 on scalars: a = 0, b = 1, c = −1, d = 0, x(0) = 1, y(0) = 0 gives x = cos, y = −sin, kernel −1 and source 0, and indeed x′(t) = −sin t = ∫₀ᵗ (−1)·cos s ds. A kernel with c and b exchanged in sign, or an integrand exp((s−t)d), is not detected here but is with d ≠ 0; d = −1 with the same b, c would serve as a second line.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 hidden formula | n = 0, 1, 2 | n=0: y₀ = y₀ + empty sum; n=2: d²y₀ + d c x₀ + c x₁ on both sides | holds | none |
| 1.1 visible formula, k = 0 means bc | n = 1 | x₂ = a x₁ + b d y₀ + b c x₀; K₀ = bc | holds | none |
| 1.2 iff (sampled) | Boolean semiring, X=Y={0,1}, a=b=d=id, c=0, x₀=1 | visible 1,1,1 for y₀=0 and y₀′=1; sources 0 vs 1 | fails without cancellation; Lean has `IsCancelAdd` | C01 |
| 1.2 Check | a=0, c=x·e₁, d e₁=e₂, d e₂=0, b reads e₂ | K₀ = 0, K₁ = 1; x = 1, 0, 0, 1; y₁ = e₁, y₂ = e₂, y₃ = 0 | Check true | none |
| 1.2 cutoff | dim Y = 2 example above | b dⁿ y vanishes for n ≥ 2 automatically (d² = 0); n < 2 decides | consistent; statement implicit | R04 |
| 2.1 formulas (sampled) | scalar a=0, b=1, c=−1, d=0, x=cos, y=−sin | y(t) = 0 + ∫₀ᵗ −cos = −sin t; x′ = −sin t = ∫₀ᵗ −cos s ds | holds | N03 |
| 2.1 Schrödinger signs | H = [[A,B],[B†,D]], i·ψ′ = Hψ | b exp(ud) c = (−iB)exp(−iuD)(−iB†) = −B exp(−iuD)B†; source −iB exp(−itD)y(0) | signs as stated | C05 |
| 2.2 algebraic elimination (sampled) | scalars z=2, a=0, b=c=1, d=1, x̂=1 | ŷ = y₀ + 1; x₀ = 2 − ŷ; (2 − 0 − 1)·1 = 1 = x₀ + y₀ with x₀ = 1 − y₀ | holds | C01 |
| 2.2 kernel transform | scalar d = 1, b = c = 1 | Re z > 1: ∫ e^{−zt}e^{t} dt = 1/(z−1); z = 1/2: integrand e^{t/2}, divergent, 1/(z−1) = −2 exists | holds; control true | none |
| 2.2 trajectory equation | G on U × V, Re z > ‖G‖ | ‖x(t)‖ ≤ e^{t‖G‖}‖(x₀,y₀)‖; ℒ[x′] = z x̂ − x₀; ‖d‖ ≤ ‖G‖ | statable, not stated | R02 |
| 3.1 RJ = I, P² = P (sampled) | τ with Tr τ = 1 | Tr_E(σ⊗τ) = Tr τ · σ = σ; JRJR = JR | holds; one `simp` at the pin | R04 |
| 3.1 decomposition of Qρ₀ | general ρ₀ | right side = ρ₀ − ρ_W⊗ρ_E + ρ_W⊗ρ_E − ρ_W⊗τ = ρ₀ − ρ_W⊗τ = Qρ₀ | holds | none |
| 3.1 density equation | H = g Z⊗Z, τ = I/2 | RLJσ = −ig[Z,σ]·Tr(Z)/2 = 0; QLQ kills [Z,σ]⊗Z/2; kernel (−ig)²[Z,[Z,σ]] | form in R01 agrees with 3.2 | R01 |
| 3.2 exchange model (sampled) | ψ± = (∣01⟩ ± i∣10⟩)/√2, H = gX | marginals I/2, I/2 for both; Z(t) = Z cos 2gt + Y sin 2gt; ⟨Y⟩ = ±1; readings ±sin 2gt; first ∣sin∣ = 1 at π/(4∣g∣) | holds | C05 |
| 3.2 dephasing, τ = I/2 | mixtures of ∣00⟩,∣11⟩ and of ∣01⟩,∣10⟩ | both diagonal, commute with Z⊗Z, visible marginal I/2; [Z,[Z,σ]] = 4·offdiag(σ) ≠ 0 | holds | none |
| 3.2 dephasing, τ = ∣0⟩⟨0∣ | σ⊗∣e⟩⟨e∣, e = 0, 1 | L(σ⊗τ) = −ig[Z,σ]⊗τ in range P, so QLJ = 0; derivatives −ig[Z,σ] and +ig[Z,σ]; source at 0 is 0 and 2ig[Z,σ] | holds | none |
| `hasLaplace_bounded_exp_comp` vs README 2.2 | signature read | D on complete X, F complete, ‖D‖ < Re z; value B ∘ resolvent D z ∘ C | agrees with README | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | LinearSystemsAndControl §1.3 | yes, on main | yes: the formula A^k x₀ + Σ A^(k−1−i) B u(i) in its route | names are Tau Ceti's, not the section's (C03); not a real need |
| 1.2 | LinearSystemsAndControl §§2.1–2.2 | yes, on main | yes: unobservable subspace; Cayley–Hamilton cutoff in 2.2 | not a real need (C03) |
| Scope and ownership | LinearSystemsAndControl §2.1 | yes | yes | — |
| Exact supplier contracts | ArithmeticDirichletSeriesPartII §0.1 | yes, on main | yes: `HasLaplace` | §0.1a would be needed by R02 |

- Downstream use: discrete memory equation (1.1), 4 clauses: modules → Mathlib; recurrences → hypotheses; kernel and source → `memoryKernel`, `initialSource`; conclusion → `visible_memory_equation`.
- Downstream use: continuous memory equation (2.1), 4 clauses: Banach spaces and exp → Mathlib; solution → Tau Ceti `ContinuousLinearMap.existsUnique_hasDerivAt_add`; kernel → README 2.1; conclusion → `visible_continuous_memory_equation`.
- Downstream use: density-matrix memory equation (Summary, 3.1), 5 clauses: R → `Matrix.partialTraceRight`; J, P, Q → Conventions; norm on matrices → no provider; generator blocks → no provider; conclusion → no provider (R01).
- Source locators checked against the text: 0 (the README has none; none of the three cited works could be read).
- Library declarations opened at the pin: 12 (`Matrix.discreteState_eq`, `Matrix.discreteState_eq_pow_mulVec_add`, `Matrix.unobservableSubspace_eq_iInf_fin_card`, `ContinuousLinearMap.existsUnique_hasDerivAt_add`, `ContinuousLinearMap.exp_add_smul_apply`, `Matrix.partialTraceRight_kronecker`, `resolvent_complexGenerator_apply`, `TauCeti.not_hasLaplace_cexp_mul_smul_const_of_re_le`, `TauCeti.HasLaplace`, `TauCeti.hasLaplace_deriv`, Mathlib `hasDerivAt_exp_smul_const'`, `ContinuousLinearMap.intervalIntegral_comp_comm`); all exist.
- Cross-roadmap citations resolved: 4 of 4.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates at the pins with no message at all (no `sorry`); the 20 elaborated signatures were compared with the README (differences in C01, C04); padding decided from the file's own one-tactic proofs.
- Description facts confirmed: pins Mathlib `9a422c5b`, Tau Ceti `f98bd9c3`, Lean 4.37.0-rc1, the SHA-256 of `Suggested.lean`, 19 declarations.
- Ownership against open pull requests: checked with the open-roadmap search for the memory kernel, the projection-operator equation, transfer functions and the partial trace.

Overlap check: read LinearSystemsAndControl, LinearQuadraticControl, MinimalRealizationsOfLinearSystems, FractionalCalculusAndMittagLeffler; unobservable subspace and matrix cutoff: LinearSystemsAndControl (cited); Markov parameters `C A^k B` and their realization theory: MinimalRealizationsOfLinearSystems (not cited, C06); one-sided Laplace transform: ArithmeticDirichletSeriesPartII (cited); nothing else shared.

Source independence: 0 passages compared with 0 sources; the README has 0 source locators, so no source has a largest share; contents not compared: the Beasley manuscript, Nakajima (1958) and Zwanzig (1960) could not be read.

Research link: the projection-operator memory equations of Nakajima (1958) and Zwanzig (1960), as the README's References name them, are what Layer 3 specialises to finite matrices; the line rests on the README's reference list only, since neither paper could be read.

## Not verifiable

- Beasley, *The Dirac Time of the Gigantefermion* (Zenodo DOI): the host is in no licence class for the sources service; §10, §11.4 and Appendix C not read.
- Nakajima, Prog. Theor. Phys. 20 (1958): the publisher's page refused the fetch (HTTP 403).
- Zwanzig, J. Chem. Phys. 33 (1960): the publisher's page refused the fetch (HTTP 403).
- "Open Math Team B, lane B4" files and the description's replay, axiom audit and topic-checker claims: no public location given.

## Source issues

- none

## For the human reviewers

- **Scope.** The only source cited with sections is an unpublished Zenodo manuscript by one author (Beasley, *The Dirac Time of the Gigantefermion*); the two refereed papers are listed without locators; the mathematics of Layers 1–2 is standard linear systems theory.
- **Scope.** `Suggested.lean` is a finished proof development (384 lines, no `sorry`) rather than target statements; whether such proofs belong in this repository or in a Tau Ceti pull request is yours to decide.
- **Licence.** The Lean file credits "Open Math Team B, lane B4" for the Laplace bridge (line 202) with no repository or licence, and says its ODE argument uses the Tau Ceti proof (Apache-2.0, lines 19–20).
- **Not tested.** No cited source could be read, so wording and arrangement were compared with none of them.

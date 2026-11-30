# Review of NonlinearStabilityOfTimeSteppingSchemes (pull request #3304 at d148efe)

**Verdict:** accepted

**Summary.** Accepted: the ten theorems were re-derived by hand against their elaborated Lean statements, every Check was recomputed, and all five cited texts were read at their locators; no stated result or sentence of mathematics was found false. There are two small corrections (the confluent case of the BN-stability equivalence is passed over in silence although the cited theorem claims it; a loose description of the pinned Tau Ceti) and two format notes, none blocking. One question for the author and three facts for the human reviewers (second-hand primary sources, a public Lean development proving 1.1, theorems whose proofs rest on the README alone) are listed at the end.

## C01 — The confluent case of "BN-stable ⇔ algebraically stable" is neither treated nor named as left out, although the theorem cited for 1.3 claims it

A reader of 1.3 sees the equivalence for pairwise distinct nodes, the citation "Dekker 1982, Theorem 2.1", and a Check headed "Distinct nodes are needed", and concludes that this is the whole theorem. It is not what the cited text states: Dekker's Theorem 2.1 asserts the equivalence with no hypothesis on the nodes, and its proof line refers to Burrage and Butcher, Theorems 2.2 and 3.3, and "for the confluent case (not all `c_i` distinct)" to Hundsdorfer and Spijker (dekker1982 lines 114–116). The Check of 1.3 is correct (two identical implicit Euler stages with weights `(2, −1)`: both stages solve `k = f (t + h) (y + h k)`, the step is the implicit Euler step, and `b 2 < 0`), but its tableau is reducible; what it shows is that some hypothesis is needed, not that the confluent case is out of reach.

The smallest change: one clause in the citation of 1.3 saying that Dekker states the equivalence for confluent methods as well, by Hundsdorfer and Spijker, and that the Check's tableau is reducible; and one item under "Not treated here" in the scope section, "the equivalence of 1.3 for irreducible methods with repeated nodes". I did not read Hundsdorfer and Spijker, so the exact hypothesis of their theorem should be taken from the text and not from this remark.

## C02 — "its ODE files concern existence of solutions" does not describe the pinned Tau Ceti

In the supplier contract "From Tau Ceti" (README line 525) the claim that matters is true: a search of the pinned Tau Ceti for Runge–Kutta, Butcher, multistep, Shu–Osher and strong stability finds nothing. The description of `TauCeti/Analysis/ODE/` is too narrow, though: besides `GlobalSolution.lean` the directory holds `Gronwall.lean`, `Linear.lean`, `Wronskian.lean`, `ExponentialDichotomy.lean`, `DysonSeries.lean`, `Regularity.lean` and others. Would "its ODE files (`TauCeti/Analysis/ODE/`) concern solutions of differential equations, not their discretisation" do?

## N01 — "B-convergence" (title of 2.2, Summary, scope) is used without a definition or a reference

None of the five references defines the term (Butcher's slides only print the word on page 3). A defining clause in 2.2 ("an error bound that depends on the one-sided Lipschitz constant and not on a Lipschitz constant of the field") or a reference for the notion would let a reader place the result; 2.2 is the only target with no literature locator at all.

## N02 — The `*Needs:*` line of 1.2 lists `Matrix.det_one_sub_mul_comm`, which the route of 1.2 does not use

The route of 1.2 uses only continuity of `det (1 − A Z)` at `z = 0`; the identity `det (1 − Z A) = det (1 − A Z)` enters in 1.3, whose `*Needs:*` line already has it.

## Questions for the author

- `IsBNStable` quantifies over fields on `ℂ` only. For distinct nodes 1.1 and 1.3 show that this is the same as contractivity on every real inner product space. For a tableau with repeated nodes, is BN-stability on `ℂ` still the same as BN-stability on all `ℝⁿ`, which is the literature's definition (dekker1982 lines 103–105)? I found no argument either way and no text that settles it; if it is open, a sentence in 1.3 saying that the definition is the one-complex-dimensional one would warn a later user.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 identity and contractivity | expansion by hand; implicit Euler, `f = −u`, `h = −1/2`; trapezoid, `λ(t) = −6`, `h = 1` | `‖Δz‖² = ‖Δy‖² + 2h∑b⟨Δk,ΔY⟩ − h²∑M⟨Δk,Δk⟩`; step `2y`; `k = (−6y, 0)`, step `−2y` | true; both negative controls expand | none |
| 1.1 matrices `M` | implicit Euler, midpoint, trapezoid, Radau IIA, Lobatto IIIC; explicit diagonal | `(1)`; `0`; `diag(−1/4, 1/4)`; `(1/16)(1,−1;−1,1)`; `(1/4)(1,−1;−1,1)`; `M i i = −b i²`. Trapezoid and Radau also checked in Lean | agree with README and dekker1982 Examples 4.1, 4.2 | none |
| 1.2 forward | identity re-derived with `u = 𝟙 + A w`, `K = 1 + bᵀw`; implicit Euler at `z = −1/3 + 2i/5` | `|K|² − 1 = 2∑b Re z |u|² − w*Mw`; `K = 75/109 + 45i/218`, `|K|² = 225/436` | true | none |
| 1.2 converse | `z = −ε e_i`; `z = iεξ`; `s = 0`; `A = 1`, `b = (2,−1)`, `c = (1,1)` | `K = 1 − ε b_i u_i`; `|K|² = 1 − ε²ξᵀMξ + O(ε⁴)`; `K = 1`; `K(z,z) = 1/(1−z)`, `b 2 < 0` | true; distinct-node control valid | none |
| 1.2 Check on A-stability | `A = diag(1,−1)`, `b = (1,0)`; trapezoid `K(−6,0)` | `M = diag(1,0)`, `det(1 − zA) = (1−z)(1+z)`; `u = (1,−2)`, `K = −2` | agrees with OneStepMethodsForODEs 5.2 Check | none |
| 1.3 iff | `k = Z(1−AZ)⁻¹𝟙` in `k = Z(𝟙 + Ak)`; `y' = 0`, `k' = 0`; reducible tableau | `Z𝟙 + ZAZ(1−AZ)⁻¹𝟙 = Z(1−AZ)⁻¹𝟙`; step `= K(z)`; step equals implicit Euler step | true both ways; Check true | C01 |
| 2.1 uniqueness | `h = 0`; implicit Euler `hμ = 1`; midpoint; Radau IIA `d = b` and `d = (1,1)`; Gauss-2 | `k = f t y`; every `k` solves; `α = 2`; `A⁻¹ = (3/2,1/2;−9/2,5/2)`, `det(sym − D) = 0` at `α = 1`; `2 − √17/2`; eigenvalues `0, 6` | true; Checks true | none |
| 2.1 against Dekker Lemma 4.2 | substitution `ξ = Aη` | `ξᵀDA⁻¹ξ = ηᵀAᵀDη`, so `α > 0` iff `D^(1/2)AD^(−1/2) + transpose` positive definite | README's reading of the source is right | none |
| 2.2 bound | recursion by hand; `a = b`; `N = 0`; Prothero–Robinson `λ = 0, −10⁶, 9`, `h = 1/10` | `(1−hμ)‖e'‖ ≤ ‖e‖ + M₂h²/2`; both sides `‖y a − Y 0‖`; `δ = −h²`; errors `−0.1`, `≈ −1.0·10⁻⁷`, `−111111111.1`; bounds `0.1`, `0.1`, `111111111.1` | true; `a ≤ b` forced by `hb` at `N = 0` | none |
| 3.1 Shu–Osher | `h = 0`; `r = 0`; `r = −1`, `F = id`, `τ = −1`; Euler `F = −u`, `τ = 2`, `h = 3` | convex combination; `h = 0` forced; step `2u`; `|u − 2u| = |u|`, step `−2u` | true; `r ≥ 0` needed | none |
| 3.1 definitions | parse of `IsSSPWith` (proved by `Iff.rfl` against the bracketed form); Heun; three-stage rows | `(∑ α = 1) ∧ ∀ j ≤ i, …`; `r ≤ 1` from `r/2 ≤ 1/2`; `r·(1/4) ≤ 1/4`, `r·(2/3) ≤ 2/3` | intended object | none |
| 3.2 barrier | `r ≤ 0`; `s = 0`; `p = 0`, `β = 0`; `s` Euler steps; `s`-stage order 2 (general `s` and `s = 3`); Heun; three-stage | `s+1−p ≥ 1`; hypothesis false; `R = 1`, every `r`; `r = s`; coefficients `1`, `(s−2)/(2s) + 1/s = 1/2`, `R = 1+X+X²/2+X³/12`, `r = s−1`; `r = 1 = s+1−p` twice | true; equalities attained | none |
| 4.1 G-norm contractivity | trapezoid `G = (1)`; BDF2 with `G = (1/2,−1;−1,5/2)`; explicit Euler at `y = (0,1)`; `k = 0` | both sides `y1² − y0²`; difference `(y0 − 2y1 + y2)²/2`, eigenvalues `3/2 ± √2`; `G 0 0 ≤ 0`; `0 ≤ 0` | true; window order pinned (reverse of Süli) | none |
| 4.2 G ⇒ A | `y = e_k`; root `ζ`, `|ζ| ≥ 1`; common root on circle; `k = 0`, `α = β = 0` (G-stability proved in Lean) | `G(k−1)(k−1) ≤ 2α_kβ_k`; form `= 2Re μ|σ(ζ)|² − (|ζ|²−1)V*GV < 0`; `Sv = 0` gives `u 0 = 0`, `u j = ζ u(j−1)`; region empty | true; `k ≥ 1` needed | none |
| Gram step | non-symmetric `N`; `ℂ` | `∑ sym(N)∘Gram = ∑ N i j ⟨u i, u j⟩` by symmetry of Gram; `Re(u*Nu)` | true | none |
| Copied definitions | text comparison with OneStepMethodsForODEs and LinearMultistepMethods `Suggested.lean` on main | `meshNode`, `ButcherTableau`, `IsStage`, `LinearMultistepMethod`, `rho`, `sigma`, `stabilityRegion`, `IsAStable` identical bodies; namespaces differ | verbatim | none |

- Source locators checked against the text: 19 of 19 that point into a readable text (dekker1982 Section 2, Theorem 2.1, Lemmas 4.1 and 4.2 with the remark, Examples 4.1 and 4.2; Gottlieb–Shu–Tadmor 2001 Section 2.2, (2.9), Lemma 2.1, Proposition 3.1; Gottlieb 2005 Theorem 2.1, Section 2.3, Table I; Süli 2022 Section 5, Definitions 15–17, (96), Exercises 29, 30; Butcher 2006 page 3).
- Library declarations opened at the pin: 16 Mathlib names, all present where the README says (`Matrix.PosSemidef` `LinearAlgebra/Matrix/PosDef.lean:62`, `dotProduct_mulVec_nonneg` `:319`, `diag_pos` `:298`, `posSemidef_gram` `GramMatrix.lean:83`, `PosSemidef.hadamard` `Analysis/Matrix/Order.lean:214`, `det_one_sub_mul_comm` `SchurComplement.lean:411`, `nonsing_inv_mul` `NonsingularInverse.lean:215`, `IsIntegralCurveOn` `ODE/Basic.lean:44`, and the rest); the pinned Tau Ceti has no Runge–Kutta, multistep or Shu–Osher material.
- Cross-roadmap citations resolved on main: OneStepMethodsForODEs 1.1, 2.1, 3.3, 5.1, 5.2, 6.1 and LinearMultistepMethods 1.1, 5.2, 5.3, each for the statement it is cited for.
- Dependency check: `depcheck: 43 roadmaps, 362 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: ten `sorry` warnings and nothing else.
- `#check`-level reading of the 27 elaborated signatures against the README: no lost binder, generality equal to the prose. One-tactic probe (`rfl`, `simp`, `simp_all`, `trivial`, `infer_instance`, `aesop`, with and without `intros`): none of the ten theorems closes.
- Headline theorems: all ten of the README are stated in `Suggested.lean`; none is declared not statable; no padding found.
- The README's account of lean-NASC was checked at commit `a2d00bb9a`: the three named theorems exist in the named files with the described statements, and the two named `sorry` statements are as described.

Overlap check: read RungeKuttaOrderTheoryAndBSeries, DiffusionODESamplerGuarantee, ParabolicAndSpectralGalerkinMethods, OneStepMethodsForODEs, LinearMultistepMethods, AdaptiveTimeSteppingForODEs; nothing shared (OneStepMethodsForODEs and RungeKuttaOrderTheoryAndBSeries exclude algebraic stability and B-convergence in their scope sections, LinearMultistepMethods excludes G-stability and one-leg methods, and the condition `b i A i j + b j A j i = b i b j` of OneStepMethodsForODEs 6.2 is the case `M = 0`, used there without a named matrix).

Source independence: 12 passages compared with 5 sources, none shared; largest share dekker1982, 7 of 23 locators; contents compared with dekker1982 (introduction, implicit Runge–Kutta methods, solution of the implicit equations, error bounds with examples): independent.

Research link: Layer 1 is the algebraic stability theory of Burrage and Butcher (1979), Layer 4 Dahlquist's G-stability (1975, 1978), Layer 3 the Shu–Osher theorem and Kraaijevanger's bound as surveyed by Gottlieb, Shu and Tadmor (2001) and Gottlieb (2005); it rests on the README's references and on the texts read.

## Not verifiable

- Burrage and Butcher 1979, Theorems 2.2 and 3.3: not read (cited by the README through Dekker, which does quote those numbers).
- Dahlquist 1978 and Hundsdorfer–Spijker: not read; known here only through Butcher's slides and Dekker's proof line.
- The sources Gottlieb 2005 credits for the bound `c ≤ m − p + 1` (its references [25] and [6]): not read; the README's proof of 3.2 was checked directly.

## Source issues

- **Error** in dekker1982 at Theorem 2.1, printed page 3: the source says BN-stability and algebraic stability are equivalent, with no condition on the method; it should assume irreducibility, since two identical implicit Euler stages with weights 2 and −1 are BN-stable and not algebraically stable; affects a stated result.
- **Misprint** in Süli 2022 at Definition 14, printed page 59: the source says the left side of the contractivity inequality compares `u` at the later point with `v` at the earlier one; it should be both at the later point; affects nothing.
- **Misprint** in Süli 2022 at the display after Definition 17, printed page 61: the source says the last line carries a second factor `h` before the second field value and an unbalanced bracket; it should be `2h σ(1)⁻² ⟨f(σ(E)u_n) − f(σ(E)v_n), σ(E)u_n − σ(E)v_n⟩`; affects nothing.

## For the human reviewers

- Scope: the texts read are a CWI technical report (Dekker 1982), two refereed surveys (SIAM Rev. 2001, J. Sci. Comput. 2005), lecture notes (Süli 2022) and conference slides (Butcher 2006); the primary papers of Burrage–Butcher and Dahlquist are cited at second hand.
- Licence: lean-NASC (B. Braams, Apache-2.0, commit `a2d00bb9a`, `NASC/StiffAndGeometric.lean`) proves the statement of 1.1; the names, binders and form of the statement in `TauCetiRoadmap/NonlinearStabilityOfTimeSteppingSchemes/Suggested.lean` differ, and the README names the development.
- Scope: 1.2 (converse), 2.1 with `μ ≠ 0`, 2.2, 3.2 for linear order and 4.2 are marked "proved here"; no text read contains their proofs, so they rest on the README's routes, which this review re-derived.

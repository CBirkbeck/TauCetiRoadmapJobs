# Review of MatrixFunctionsAndMatrixEquations (pull request #3256 at 1fe279e)

**Verdict:** accepted

**Summary.** Accepted: the two small corrections and the format note of the previous review are repaired, and the one statement the repair added, the criterion for convergent partial sums of §2.1 as `tendsto_sum_smul_sub_pow_iff`, survives the adversarial pass in both directions and in its degenerate cases. The matrix form of Keldysh's theorem with reversed left chains and its new Check were recomputed and are true. There are no findings, no small corrections and no format notes. No cited source could be read legally, so locators and wording remain unchecked against a text; that is left to the human reviewers.

## Previous findings

The previous report had no finding (R); its small corrections and format note are accounted for here.

- C01 — repaired: the criterion for convergent partial sums is stated as `tendsto_sum_smul_sub_pow_iff`; the docstring adds "the matrix form of Keldysh's theorem (§7.2) … needs the chains assembled into block matrices indexed by chain and position". The three unnamed bold headlines of the README are exactly the three the docstring lists.
- C02 — repaired: "W that of all left chains, each left chain entered in reverse order (w_(m−1), …, w₀)", with a Check and a negative control on J_2(0) − zI.
- N01 — repaired: "the criterion for convergent partial sums holds there with both sides true, and both sides of the summability criterion are false."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 `tendsto_sum_smul_sub_pow_iff`, the equivalence (new) | radius 0 and ⊤; n empty; μ = α; a_k = (−1)ᵏ/(k+1) at J_1(1), J_2(1); a_k = 1/(k+1)² at J_2(1) | r = 0: RHS forces μ = α, A − αI nilpotent, finite sum; derivative series at α is its k = 0 term. r = ⊤, n empty: both true. J_1(1): log 2, both true. J_2(1): terms (−1)ᵏk/(k+1) ↛ 0, both false; Σ k/(k+1)² = ∞, both false | holds both directions | none |
| 2.1 same, index bookkeeping | d = index − 1 at an eigenvalue; block entry (0, d) | index ≥ 1 on the spectrum, no truncated subtraction; d-th derivative of Σ a_k xᵏ is Σ a_(k+d) (k+d)!/k! xᵏ = `descFactorial (k+d) d`; entry (0, d) = that sum / d! | matches README | none |
| 2.1 same, the limit (second conjunct) | g arbitrary off the spectrum and for j ≥ index; an eigenvalue outside the circle; J_2(1) with a_k = 1/(k+1)³ | block entry (i, i+d) → g μ d / d!, the value of `primaryFunction` on a block (jet = derivative values, as `IsHermiteInterpolant`); outside the circle the order-0 hypothesis is false; g elsewhere irrelevant by `primaryFunction_eq_iff` | holds | none |
| 2.1 Check (reworded) | a_k = (−1)ᵏ/(k+1), J_1(1) | index 1, order-0 series at 1 converges: both sides of the new criterion true; not absolutely convergent: both sides of the summability criterion false | true | none |
| 7.2 matrix form (changed) | block of order m, coefficient of (z − λ)^(−k) | Σ_(b − a + 1 = k) v_a (col b of W)ᴴ; col b = w_(m−1−b) gives w_(m−k−a), the term of `keldysh_local` | holds with reversed left chains | none |
| 7.2 new Check and negative control | F = J_2(0) − zI, w₀ = −e₂, w₁ = −e₁ | W = [w₁, w₀] = −I: −[[1/z, 1/z²],[0, 1/z]] = (J − zI)⁻¹ = F⁻¹. W = [w₀, w₁] = −[[0,1],[1,0]]: −[[1/z², 1/z],[1/z, 0]] ≠ F⁻¹ | true | none |

The rows for the untouched statements stand as in the previous review, of `abc7f4e`.

- Source locators checked against the text: 0 (no cited source readable; the changed passages cite H08 Thm. 4.7 and GT Thm. 2.8, both already listed as unreadable).
- Library declarations: the new statement uses `FormalMultilinearSeries.ofScalars`, `FormalMultilinearSeries.radius`, `Nat.descFactorial`, `Filter.Tendsto` on `Matrix n n ℂ` with its product topology; it elaborates at the pin.
- Duplication: no other roadmap, open or on main, names the partial-sum criterion or Keldysh's theorem; Mathlib has no convergence criterion for a matrix power series on the circle.
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`.
- Automatic checks: all passed on this head (rerun); none set aside. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 45 `sorry` warnings and no other warning or error; 25 definitions, one structure, 48 theorems (45 `sorry`, 3 proved); 57 bold headlines with a Lean name, 3 without, all three named in the module docstring. The description's counts agree.
- Elaborated signature of `tendsto_sum_smul_sub_pow_iff` compared with the README: same generality (`Matrix n n ℂ`, `[Fintype n] [DecidableEq n]`), no lost binder.
- One-tactic probe on a copy: `tendsto_sum_smul_sub_pow_iff` closes by none of `rfl`, `simp`, `infer_instance`, `aesop`, nor by `exact` from `summable_smul_sub_pow_iff` and `hasSum_smul_sub_pow`.

Overlap check: read ParametricApproximationAndModelReduction, BackwardErrorAnalysisOfMatrixAlgorithms (open, by search for the changed objects), LinearSystemsAndControl and ConditioningAndPerturbation (main, as in the previous reviews; the change does not touch what they share); nothing shared in the changed passages.

Source independence: changed passages only; 0 passages compared with 0 sources (none readable); largest share H08, 40 of 97 locators; contents not compared with H08 (its text and contents page could not be read); the change adds, removes and reorders no layer.

Research link: the headline targets are the theory behind scaling and squaring for the matrix exponential (Higham 2008; Higham and Al-Mohy 2010), Keldysh's theorem as used for contour-integral nonlinear eigensolvers (Güttel and Tisseur 2017), and the Gramians of balanced truncation (Benner, Gugercin and Willcox 2015); this rests on the README's sources and Downstream consumers.

## Not verifiable

- H08 (Thm. 4.7, p. 76, cited by the new Lean statement "as printed", and all other H08 locators): SIAM book, no open copy.
- GT (Thm. 2.8, p. 14, and the ordering of W in its matrix form): no legal copy found in the previous round; not attempted again.
- Hb, H96, SS, HJ, D, BGM, HA, BGW: as in the previous reviews; not attempted again.
- The floating-point values of untouched Checks that need a numerical library were not recomputed; the closed-form values of the changed Checks were.

## Source issues

- none

## For the human reviewers

- Not tested: H08 carries 40 of the 97 locators; neither its text nor its contents page could be read, and no other cited source could be read either. Wording and arrangement were not compared with any source.
- Licence: the README's "Prior formalization" section credits lean-NASC (`NASC/MatrixFunctions.lean`, stated Apache-2.0, by the pull request's author) for §§1.1 and 2.1; that repository was not opened, so its licence and the resemblance of `jordanBlock` and `aeval_jordanBlock` were not checked.

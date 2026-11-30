# Review of MatrixFunctionsAndMatrixEquations (pull request #3256 at abc7f4e)

**Verdict:** accepted

**Summary.** Accepted: the three false Checks of the previous review (§§2.1, 5.2, 7.2) are repaired and recomputed, and the new statements the repair added (the criterion for convergent partial sums in §2.1, Rice's formula over ℝ or ℂ, the global form of Keldysh's theorem) survive the adversarial pass. There are two small corrections and one format note, none blocking. No cited source could be read legally, so the locators and the wording remain unchecked against a text; that is left to the human reviewers.

## C01 — The module docstring's list of prose headlines is no longer complete

The docstring of `TauCetiRoadmap/MatrixFunctionsAndMatrixEquations/Suggested.lean` (lines 34–36) says "Bold headlines of the README not stated here: the agreement … and the contour solution … both of which need that roadmap's cycles and calculus." At this head the README has two further bold headlines without a Lean statement: the criterion for convergent partial sums (§2.1, line 233) and the matrix form of Keldysh's theorem (§7.2, line 692). A reader of the file concludes that every other bold headline is stated in it.

Neither needs a missing carrier: the first is statable with `jordanIndex` and the partial sums over `Finset.range` (a `Tendsto` in place of the `Summable` of `summable_smul_sub_pow_iff`). Either state it beside the summability form, or add the two to the docstring's list with the reason they are kept in prose.

## C02 — The matrix form of §7.2 holds only with each left chain entered in W in reverse order

The headline (line 692) says the sum of the principal parts is `V(zI − J)⁻¹Wᴴ` "with V and W the matrices of all right and left chains". On a Jordan block of order m the entry (a, b) of `(zI − J)⁻¹` is `(z − λ)^(−(b − a + 1))` for a ≤ b, so the product is `Σ_(a ≤ b) (z − λ)^(−(b − a + 1)) v_a (column b of W)ᴴ`; matching it with the principal part of `keldysh_local`, whose term at `(z − λ)^(−k)` is `Σ_l v_l w_(m − k − l)ᴴ`, forces column b of W to be `w_(m − 1 − b)`.

On the README's own example F(z) = J_2(0) − zI (v₀ = e₁, v₁ = e₂, w₀ = −e₂, w₁ = −e₁): W = [w₁, w₀] = −I gives `−(zI − J)⁻¹ = F⁻¹`, while W = [w₀, w₁] gives `−[[1/z², 1/z], [1/z, 0]]`, which is not F⁻¹. Smallest change: "with V the matrix of all right chains and W that of all left chains, each left chain in reverse order (w_(m−1), …, w₀)".

## N01 — "the summability criterion fails on both sides" (§2.1, second Check, line 258)

This reads as a failure of the criterion; what is meant is that both sides of the equivalence are false there, so the equivalence holds. "Both sides of the summability criterion are false" says it.

## Previous findings

- R01 — repaired: "with the roles reversed (b inside, a outside) the residue at b gives c/(b − a) = −c/(a − b), the solution for the right side −c; with both points outside it gives 0."
- R02 — repaired: "replacing w by −w replaces the principal part by its negative I/z + e₁e₂ᵀ/z², a change of +2(I/z + e₁e₂ᵀ/z²)".
- R03 — repaired: "the (0, 1) entry of the partial sums is Σ_(k<K) k a_k = Σ_(k<K) k/(k + 1)², which differs from the harmonic sum by a convergent series and grows: 5.8415 at K = 10³".
- C01 — repaired: `reachabilityGramian_spec` is proved from the two targets of §6.2 and marked as a sanity check in the file and in §6.3.
- C02 — repaired: `relativeCondition_eq` is stated for `[RCLike 𝕜]`, and the README says "normed spaces over 𝕜 = ℝ or ℂ".
- C03 — repaired: `keldysh_global` is stated (table below); the repair leaves the docstring's list incomplete in another way (C01 of this report).
- C04 — repaired: `omit [DecidableEq n] in` precedes `isHermitian_of_lyapunov`; `sorry` is the only warning.
- C05 — repaired: Scope names "the general Padé table … (the roadmap ChebyshevSeriesAndRationalApproximation, §§8.1–8.2)" as not owned and not consumed; both sections exist at that roadmap's open head.
- C06 — repaired: the description lists ConditioningAndPerturbation and ExponentialIntegrators among the boundaries on main.
- C07 — repaired: §2.1 has a second prose headline for convergent partial sums, with a route by Abel's test (table below).
- N01 — repaired: "Triangularize A and Bᵀ; the Kronecker form is then triangular."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 criterion for convergent partial sums (new) | radius 0, ⊤; μ = α; a_k = (−1)ᵏ/(k+1) at J_1(1), J_2(1); route ratio at i = 0, j = 1 | entry d of block: Σ a_k C(k,d)(μ−α)^(k−d); ratio of terms (μ−α)/k, monotone to 0, Abel applies; radius 0: finite sum, equality branch | holds both directions | none |
| 2.1 Checks (changed) | a_k = 1/(k+1)² at J_2(1); alternating series at J_1(1), J_2(1) | (0,1) entry Σ k/(k+1)² = H_K − Σ 1/j²: 5.8415, 10.4452; Σ(−1)ᵏ/(k+1) = log 2, Σ 1/(k+1) = ∞; terms (−1)ᵏk/(k+1) → ±1 | true | N01 (wording) |
| 3.2 `relativeCondition_eq` over `RCLike 𝕜` | 𝕜 = ℝ, F(x) = x − 1; x = 0; F(x) = 0; E trivial | sup of ‖Lh‖ on the ball of radius r is r‖L‖ over ℝ and ℂ; x = 0: sup 0 = RHS 0; F x = 0: 0 = 0; `𝕜` fixed by `L` | holds | none |
| 5.2 Check (changed) | a in, b out; b in, a out; both out | residue at a: c/(a − b); at b: c/(b − a); none: 0; (a − b)·(−c/(a − b)) = −c | true | none |
| 6.3 `reachabilityGramian_spec` (now proved) | elaboration | term proof from `posSemidef_lyapunovIntegral` and `lyapunovIntegral_spec` elaborates; no `sorry` | holds | none |
| 7.2 `keldysh_global` (new) | Ω empty; n empty; Ω disconnected; F = J_2(0) − zI, Ω = ℂ, Λ = {0}; m − k − l | Ω or n empty: Λ = ∅, R = F⁻¹; component without Λ: F⁻¹ analytic; example: principal part = F⁻¹, R = 0; l ≤ m − k, no truncated subtraction | holds | none |
| 7.2 `keldysh_simple`, new route | d = 1, m = 1; w = 0 | F⁻¹F v = v gives v(wᴴF′(λ)v − 1) = 0; README's route gives (wᴴF′(λ)v − 1)wᴴ = 0, w ≠ 0 from the left chain | route sound | none |
| 7.2 matrix form | J_2(0) − zI with W = [w₁, w₀] and [w₀, w₁] | −(zI − J)⁻¹ = F⁻¹; unreversed: −[[1/z², 1/z],[1/z, 0]] ≠ F⁻¹ | true only with reversed left chains | C02 |
| 7.2 Checks (changed) | ±w | principal part −(I/z + e₁e₂ᵀ/z²) = F⁻¹; with −w: +(I/z + e₁e₂ᵀ/z²), change +2(…) | true | none |

The rows for the untouched statements stand as in the previous review, of `61b7ff9`.

- Source locators checked against the text: 0 (no cited source readable; one further attempt on GT through the sources service found no legal copy).
- Library declarations: none newly cited by the change; `Matrix.posSemidef_self_mul_conjTranspose` is used by the proved sanity check and elaborates at the pin.
- Cross-roadmap citations resolved: ChebyshevSeriesAndRationalApproximation §§8.1, 8.2 at its open head (Padé pairs; existence and uniqueness by the cross-product identity); ConditioningAndPerturbation and ExponentialIntegrators folders on main (the two new links).
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`.
- Automatic checks: all passed; none set aside. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 44 `sorry` warnings and no other warning or error; 25 definitions, one structure, 47 theorems (44 `sorry`, 3 proved), as the description says; 56 bold headlines with a Lean name.
- Elaborated signatures of the changed declarations (`relativeCondition_eq`, `isHermitian_of_lyapunov`, `reachabilityGramian_spec`, `keldysh_global`) compared with the README: same generality; no lost binder.
- One-tactic probe on a copy: `keldysh_global` and `relativeCondition_eq` close by none of `rfl`, `simp`, `infer_instance`, `exact keldysh_local _ _ _`.

Overlap check: read ChebyshevSeriesAndRationalApproximation §§8.1–8.2 and its Scope headings (open), LinearSystemsAndControl and ConditioningAndPerturbation (main, as in the previous review; the change does not touch what they share). General Padé theory: ChebyshevSeriesAndRationalApproximation, now named in Scope here; the explicit approximants of exp: this roadmap. Nothing has two owners.

Source independence: changed passages only; 0 passages compared with 0 sources (none readable); largest share H08, 40 of 97 locators; contents not compared with H08 (its text and contents page could not be read); the change adds, removes and reorders no layer.

Research link: the headline targets are the theory behind scaling and squaring for the matrix exponential (Higham 2008; Higham and Al-Mohy 2010), Keldysh's theorem as used for contour-integral nonlinear eigensolvers (Güttel and Tisseur 2017), and the Gramians of balanced truncation (Benner, Gugercin and Willcox 2015); this rests on the README's sources and Downstream consumers.

## Not verifiable

- H08 (the locators of §§2.1 and 3.2 in the changed passages, and all others): SIAM book, no open copy.
- GT (§7.2, Thm. 2.8 and the ordering of W in the matrix form): the DOI resolves to a publisher page the sources service does not classify; no legal copy found.
- Hb, H96, SS, HJ, D, BGM, HA, BGW: as in the previous review; not attempted again.
- The floating-point values of Checks that need a numerical library were not recomputed; the closed-form values of the changed Checks were.

## Source issues

- none

## For the human reviewers

- Not tested: H08 carries 40 of the 97 locators; neither its text nor its contents page could be read, and no other cited source could be read either. Wording and arrangement were not compared with any source.
- Licence: the README's "Prior formalization" section credits lean-NASC (`NASC/MatrixFunctions.lean`, stated Apache-2.0, by the pull request's author) for §§1.1 and 2.1; that repository was not opened, so its licence and the resemblance of `jordanBlock` and `aeval_jordanBlock` were not checked.

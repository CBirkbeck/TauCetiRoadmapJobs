# Review of BackwardErrorAnalysisOfMatrixAlgorithms (pull request #3319 at 8c95a2b)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: the negative-control Check of §1.1 says that every claim of the subsection survives at a singular matrix, and two of the six do not (the forward error bound and the formula for the componentwise condition number both fail at `A = diag(1, 0)`). Every stated theorem I recomputed is sound, and the file elaborates with `sorry` as the only warning. There are five small corrections (the main one: the counterexamples to the constants `2γₙ` and `2γ_(n+1)` are not attainable by a single rounding function on the printed data, and are with another right-hand side) and three format notes, none blocking. Only the Higham–Mary survey could be read legally, so the locators into the five books are unverified, and the humans who approve are asked to look at the claimed errors in Higham's first edition.

## R01 (P2) — The negative-control Check of §1.1 is false for two of the six headlines it covers

The third Check of §1.1 (README line 146) reads: "at the singular A = diag(1, 0) Mathlib's inverse is 0, so cond(A) = 0 = κ∞(A) and every claim of this subsection holds with the junk value 0 on both sides". A reader concludes that `IsUnit A` is cosmetic in all six statements, and an implementer may drop it.

It is not cosmetic in two of them. Take `A = diag(1, 0)`, so `A⁻¹ = 0`.

- Forward error bound (`norm_sub_le_of_componentwise`): with `ΔA = 0`, `Δb = 0`, `E = 0`, `f = 0`, `ε = 0`, `x = (1, 0)`, `y = (1, 1)` one has `Ax = Ay = (1, 0)`, the hypothesis `ε‖|A⁻¹|E‖∞ = 0 < 1` holds, and the conclusion reads `1 = ‖x − y‖∞ ≤ 0`.
- Componentwise condition number (`componentwiseCond_eq`), and with it `skeelCond_le_componentwiseCond`: for `x = (1, 0)` and any `E, f ≥ 0`, `ΔA = 0`, `Δb = 0`, `Δx = (0, t)` is admissible for every `t`, so the sensitivity is `⊤` at every `ε > 0` and the limit superior is `⊤`; the right side is `ofReal(‖0‖/‖x‖) = 0`.

The other three (the comparison `cond(A, x) ≤ cond(A) ≤ κ∞(A)`, row-scaling invariance, optimal row scaling) do hold with `0` on both sides, since `DA` is singular for every `D`.

Smallest change: restrict the sentence to those three, and give the instance above as the genuine negative control for the other statements ("at `A = diag(1, 0)` the forward bound would give `1 ≤ 0`, and the componentwise condition number is `⊤` against the formula's `0`").

## C01 — On the printed data the counterexamples of §§3.1–3.2 are not attained by any single rounding function

The Checks at README lines 378–384 and 434–437 refute the constants `2γₙ` and `2γ_(n+1)` by choosing a rounding error `±u` for each operation. The roadmap's predicates (`IsRoundedLU`, `IsRoundedUnitForwardSubstitution`, …) fix one function `rnd`, so equal arguments round to equal values, and a reader who tries the Check as an instance of those predicates does not get the printed numbers. With `b = Ae₃` one has `ŷ₀ = b₀ = 1 = û₀₃`, so `û₃₃` and `ŷ₃` are the same residual `1.001 − l̂₃₀·1` evaluated on the same tree: `ŷ₃ = û₃₃` exactly and `x̂₃ = rnd(1)`, with no amplification.

Recomputed (hill climbing over the signs, inner sums with index 0 deepest and the right-hand side last): with independent errors per operation I get the README's values, `8.976u`, `11.95u`, `14.92u` for `n = 4, 5, 6` and `14.99u`, `17.99u` for Cholesky at `n = 6, 7`. With `rnd` a function of its argument the same data give `3.00u` (LU, `n = 4`) and `5.00u` (Cholesky, `n = 6`), below `2γ`. With `b = 1.7·Ae₃` a single function attains `8.976u`, `11.95u`, `14.92u` and `14.99u` again.

Smallest change: use a right-hand side whose first entry differs from `u₀₃` (for example `b = 1.7·Ae₃`) in both Checks, or say that the rounding errors are chosen per operation, as in the source's model, and not by one function.

## C02 — Two theorem numbers cited from Higham–Mary are those of algorithms

§5.2 (README line 543) cites "[HM, Theorem 6.1, p. 369]" for the limiting accuracy `u + 4p cond(A, x)ū`, and the last section cites "[HM, Theorems 4.1–4.2, pp. 361–363]" (line 749). In the text deposited on HAL, which carries the journal's typesetting, 6.1 and 4.1 are algorithms: the limiting accuracy is Theorem 6.2 with (6.4) (HM lines 949–956), and the theorems of §4 are 4.2 and 4.3 (HM lines 653 and 692). The pages agree with the journal's (first page 347). I read the HAL text only; if the journal's numbering differs, cite the version read. Otherwise write Theorem 6.2 and Theorems 4.2–4.3. The other HM locators, Algorithm 6.1, (6.1)–(6.3), the chain `cond(A, x) ≤ cond(A) ≤ κ∞(A)` (HM line 947) and §7, check.

## C03 — The "Pivoting" headline of §3.1 is not a statement, and `|l̂ᵢⱼ| ≤ 1` does not follow from the pivot choice in this model

The bullet at README line 371 says the bound "holds with |l̂ᵢⱼ| ≤ 1 and the growth factor of the computed reduced matrices", with the route that rounding does not change which row is chosen. No predicate for a rounded elimination with interchanges is defined, so there is nothing an implementer can state beyond `IsRoundedLU` applied to `PA`, which is the previous headline. And in the format-free model a quotient of two entries of equal modulus may round to `1 + u` (`HasRelativeError u 1 (1 + u)` holds), so `|l̂ᵢⱼ| ≤ 1` is a hypothesis, as `IsRoundedLU.exists_solve_norm_le` rightly has it, not a consequence. Would you either call the bullet a remark and say that `|l̂ᵢⱼ| ≤ 1` stays a hypothesis, or state it with a predicate for the pivoted run?

## C04 — §1.1 narrows the forward error bound from absolute norms to the ∞-norm

The headline at README line 119 says the source's theorem is "stated there for any absolute norm and here for the ∞-norm". The proof used here, `|x − y| ≤ ε|A⁻¹|(E|x| + f) + ε|A⁻¹|E|x − y|` followed by a norm, uses only monotonicity of the norm on nonnegative vectors, so the general bound costs nothing more. It would be in keeping with the project's rule on generality to state the bound for an absolute norm as a prose target, the ∞-norm case being the Lean statement, and to keep only the attainment (which is special to the ∞-norm) in the final section.

## C05 — `limsup_norm_le_of_refinement_bound` names none of the roadmap's objects

The statement of §5.2 on a contracting recursion is about a sequence in an arbitrary normed group with `‖x_(i+1) − x*‖ ≤ q‖x_i − x*‖ + c`; refinement appears only in its name. As a headline of the acceptance test it tests nothing of this roadmap, and `limsup_norm_sub_le_of_isRefinementStep` already carries the content. Would you mark it as an auxiliary step of the route, or keep it in the README only?

## N01 — Many Checks report random trials that a reader cannot recompute

"In 2000 random cases …", "20000 random systems …" (§§1.1, 1.3, 1.4, 2.1, 2.2, 3.1, 4.1, 4.2, 5.2, 6.3) give ratios without the instances. One explicit instance with its value beside each would let a reader test a definition by hand.

## N02 — "the residual change 0.0704" in §1.3 is the ratio to `‖b‖₂`

At README line 190, `‖r − s‖₂ = 0.0995`; `0.0704 = ‖r − s‖₂/‖b‖₂`, which is what is compared with `(1 + 2κ₂)ε = 0.21`. Say "relative to ‖b‖₂".

## N03 — The guide's dependency list omits an edge

"How to read the build" gives §3.2 as using §§2.1 and 2.3; its `*Needs:*` line also has §3.1 (the composition of backward errors).

## Questions for the author

- In §2.2, is the hypothesis of the bound `nu` (products zero or in the normal range, additions allowed to underflow) the one under which the cited result is proved, or does the source exclude underflow altogether? I could not read [M].
- In §3.2 the success criterion is claimed "whatever the summation orders" for a partial run in which the next square-root argument may be far from positive. The route I can complete scales the off-diagonal part of column `k` by `t ∈ [0, 1]` until the Schur complement vanishes and uses `λ_min` of the correspondingly scaled `H`; is that the intended route, or does the source's induction suffice as written? I could not read [H, Theorem 10.7].

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 forward bound `norm_sub_le_of_componentwise` | invertible A; `A = diag(1,0)`, `x=(1,0)`, `y=(1,1)`; `E=f=0`, `ε<0`; `n=0` | derivation gives `‖x−y‖(1−εc) ≤ εN`; singular: `1 ≤ 0`; `ε<0`: `0 ≤ 0` | true under `IsUnit`; needs it | R01 |
| 1.1 `componentwiseCond_eq` | `x=0`; singular A; first-order attainment with `ΔA = −εD₁ED₂` | `x=0`: `0 = 0`; singular: `⊤` vs `0`; row k of `A⁻¹(Δb−ΔAx)` is `εN` | true under `IsUnit` | R01 |
| 1.1 Skeel vs componentwise, vs `κ∞`, row scaling, optimal scaling | `x=0`; `n=0`; singular; `D = diag(|A|e)⁻¹` | `|A⁻¹||b| ≤ |A⁻¹||A||x|`; `|A⁻¹D⁻¹||DA| = |A⁻¹||A|`; attained value `‖|A⁻¹||A|e‖∞` | true | none |
| 1.2 `relativeCondition_inv` | `n=0`; rank-one E | `‖A⁻¹EA⁻¹‖₂ ≤ ‖A⁻¹‖₂²`, attained; `‖A⁻¹‖²‖A‖/‖A⁻¹‖ = κ₂`; `n=0`: `0 = 0` | true | none |
| 1.3 `leastSquares_perturbation` | README example `η=0.1, δ=0.01`; `m=n`; `x=0`; `n=0` | `y₁=0.990099`; bound `1.4444`; `‖r−s‖=0.0995 ≤ 0.297`; `m=n`: `2κε/(1−κε)`; `x=0` excluded | true; `x ≠ 0` needed | N02 |
| 1.4 Wedin `sin Θ` | `δ ≤ 0`; `a = −1, δ = 1, A = B`; `a+δ>0` route | `(a+δ)s ≤ as + ‖B−A‖`; `δ≤0`: left side `≤ 0`; `a<0`: `1 ≤ 0` | true with `a ≥ 0` | none |
| 2.1 residual and quotient | `k=0`; tree count | `k=0`: `y=c`, `γ₀=0`; at most `k−1` uncancelled additions plus one product: `≤ k`; `1/Π_c`: `≤ k` | true | none |
| 2.2 inner, matrix–vector, matrix products | `n=0`; spectral-norm control `A=B=[[1,1],[1,−1]]/√2` | factors `≤ n`; error `u[[2,1],[1,2]]`, norm `3u > γ₂ ≈ 2u`, realised by one `rnd` | true; control true | none |
| 2.2 bound `nu` (nearest) | `n=0` vacuous; naive route | naive route gives `u(n+2(n−1)u)/(1+u)`, `≤ nu` only for `n ≤ 2` | consistent with the cited result; not re-proved | question |
| 2.3 substitution, forward error | `n=1`; row 0; row `n−1` reversed; `x=0` | `E=−δt/(1+δ)`, `≤ γ₁|t|`; `γ_(i+1)`, `γᵢ`, `γ_(n−i)`; `x=0`: `0 ≤ 0` | true | none |
| 3.1 LU residual, composition, solve, nonnegative, growth | `i≤j`: `γᵢ`; `j<i`: `γ_(j+1)`; `α<0` | `γₙ+γ_(n−1)+γₙ+γ_(n−1)γₙ ≤ 3γₙ+γₙ²`; `‖|L||U|‖∞ ≤ n·nρ max|a|` | true | C01, C03 |
| 3.1 Check, constant `2γₙ` | `n=4,5,6`, `u=10⁻⁶`, per-operation errors; one function `rnd`; `b=1.7Ae₃` | `8.976u, 11.95u, 14.92u`; function: `3.00u`; scaled b, function: `8.976u` | values reproduced; data need a change | C01 |
| 3.2 Cholesky residual, solve, normwise | diagonal `γ_(j+2)`, off-diagonal `γ_(i+1)` | `γ_(n+1)+2γₙ+γₙ² ≤ 3γ_(n+1)+γ_(n+1)²`; `‖R‖₂² ≤ ‖A‖₂/(1−nγ)` | true | C01 |
| 3.2 Demmel criteria | `[[1,2],[2,1]]`; identity with `γ>1`; `n=0` | `λ_min=−1`, second argument `−3`; `‖D⁻¹ΔAD⁻¹‖₂ ≤ nγ/(1−γ)`; `γ>1`: threshold `> n` | true; `γ<1` needed | question |
| 4.1 rank-one update, reflector, rotation | `η=u=0` | `u|x|+γ_(m+2)|a||b|ᵀ|x|`; `‖v̂v̂ᵀ−vvᵀ‖ ≤ 2η(2+η)`; `‖ΔG‖_F ≤ √2τ`; zero at `η=u=0` | true | none |
| 4.2 accumulation, Householder QR | `r=1`; `n>m`; kept columns | `Σ η(1+η)^k = (1+η)^r−1`; `n>m`: no run; `⟨v,b_j⟩=0` for `j<k` | true | none |
| 5.1 one step | derivation of G and g | mine: `(1+u)|F| + (1+u)(u+(1+u)γ̄)(I+|F|)|A⁻¹||A|`; README adds `2uI`; g equal | true (README's G larger) | none |
| 5.2 limits | `c<0`; sharpness sequence | `c(1−qⁱ)/(1−q) → c/(1−q)`; `c<0` contradictory | true | C05 |
| 6.1 two-sided steps, reflection | `N=1` | `‖E₁P+E₂‖_F ≤ K+K(1+K) = 2K+K²` | true | none |
| 6.2 Hessenberg run | `n ≤ 2`; earlier columns | `n≤2`: zero stages, `ΔA=0`; products `0`, `rnd 0 = 0`, zeros kept | true | none |
| 6.3 symmetric diagonalization | `N=0` | `ΔA=0`; Weyl with `‖ΔA‖₂ ≤ ‖ΔA‖_F`; `eigenvalues₀` of `diagonal d` sorted | true | none |

- Source locators checked against the text: 6 into HM (4 agree, 2 theorem numbers differ, C02); 0 into H, D, TB, SS, M (no legal copy).
- Library declarations opened at the pin: `TauCeti.conditionNumber` (`TauCeti/Analysis/Normed/Ring/StableSequence.lean:55`), `LinearMap.rightSingularSubspace`, `leftSingularSubspace` (`…/SingularSubspace/Basic.lean:43, 49`), `Submodule.sinThetaMap` (`…/Projection/PrincipalAngle.lean:122`), `Matrix.IsHermitian.abs_eigenvalues₀_sub_le_norm` (`TauCeti/Analysis/Matrix/Eigenvalues/Basic.lean:104`, spectral norm), `Matrix.IsUpperHessenberg` (`Mathlib/LinearAlgebra/Matrix/Hessenberg/Defs.lean:36`).
- Cross-roadmap citations resolved: ConditioningAndPerturbation §§1.1, 2.2 and SpectralSubspacePerturbation §§D.4, D.5, D.12 on main; FloatingPointArithmetic §§1.1, 2.1, 3.2, Layers 3 and 5, §6.1, MatrixFactorizationsAndSparseElimination Conventions, §§3.1, 4.1, 5.1, 6.1, DenseEigenvalueAlgorithms §§5.1–5.3, MatrixFunctionsAndMatrixEquations §3.2 at their open heads. The 21 local copies have the same bodies as the owners' definitions (docstrings differ).
- Duplication: no declaration of the pinned Tau Ceti or Mathlib states Skeel's numbers, Wedin's theorems or any rounding predicate; Tau Ceti's Gram-based bound (§D.12) and the dilation bound with `π/2` (§D.15) are weaker than §1.4.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: exit 0, 44 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `simp_all`, `infer_instance`) on a copy: none of the 44 closes. Every statement carries its binders in its own signature; the two `variable` lines bind only `n` and the format.
- Pull request text against the head: 44 `sorry`, three proved Checks, the four Tau Ceti imports and the pins `1b1ccf4`, `2fd255d` agree; nothing to correct.
- Overlap check: read FloatingPointArithmetic, MatrixFactorizationsAndSparseElimination, DenseEigenvalueAlgorithms, IntervalArithmeticAndVerifiedEnclosures, MatrixFunctionsAndMatrixEquations, ConditioningAndPerturbation; nothing shared (each leaves rounding of matrix algorithms, Skeel, least squares perturbation and Wedin to this roadmap).

Source independence: 6 passages compared with 1 source (HM), none shared; largest share H, 58 of 84 citation groups; H's text and table of contents could not be read; by the chapter numbers of the README's own locators, Layer 1 ↔ Ch. 7 and 19, Layer 2 ↔ Ch. 3 and 8, Layer 3 ↔ Ch. 9 and 10, Layer 4 ↔ Ch. 3 and 18, Layer 5 ↔ Ch. 11, Layer 6 ↔ none: not one to one.

Research link: Layer 5 is the residual-and-solver model behind the limiting accuracy of mixed precision refinement (Carson and Higham 2018, as stated by Higham and Mary 2022); §2.2 states the Jeannerod–Rump bound `nu`; Layer 1 states Wedin's two theorems. Rests on the README and HM lines 947–956.

## Not verifiable

- Every locator into H (Higham, first edition, 1996), including those of the sampled targets 1.1, 1.3, 2.1, 2.2, 2.3, 3.1, 3.2, 4.1, 4.2, 5.1, 5.2 and 6.1: the sources service found no legal copy.
- The four errors the README attributes to H (the constants of Theorems 9.4 and 10.4, the spectral norm on p. 78, the hypothesis of Theorem 10.7) and the remark on the example of p. 393: same reason. The mathematics of each was recomputed (table above); what the first edition prints was not seen.
- Locators into D and TB (3.1, 3.2, 4.2, 5.2, 6.1, 6.2, 6.3): the publisher's pages refuse access; no legal copy.
- Locators into SS (1.4) and M (2.2): no legal copy.
- 1.2 has no source locator; it was checked by computation only.

Automatic checks set aside as false positives: a section comment that has no declaration under it, where the comment heads the `#check` lines that pin the library names cited in the README, which the form rules allow.

## Source issues

- none

## For the human reviewers

- Not tested: H carries 58 of 84 citation groups and neither its text nor its table of contents could be read; wording and arrangement were not compared with it.
- Licence: the README says `Suggested.lean` shares names with the author's own repository lean-NASC (Apache-2.0 per the README, lines 760–781), for example `limsup_norm_le_of_refinement_bound`; the repository was not opened.
- Scope: the README corrects four statements of H's first edition (README lines 361, 410, 297, 426); the counterexamples reproduce numerically, but whether the first edition prints those constants was not checked against the book.

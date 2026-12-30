# Review of GaussianLinearModels (pull request #10466 at c186c17)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 111 changed lines since `93b9b6d`. The changed passages (1.1, 1.3, the Dependencies of Layer 1, the scope section, the Tau Ceti contracts and the Layer 1 part of `Suggested.lean`) were read against the README at the merge base and against the pinned Tau Ceti. The mathematics is right: all thirteen declarations the change names exist at the pin and state what 1.1 and 1.3 stated. One finding: the change replaces the statements of 1.1, and part of 1.3, by declaration names and moves them to "Not owned here", so the roadmap's record of these completed sections is lost. There are three small corrections and one format note, none blocking; nothing new is left for a human to decide.

## R01 (P1) — Section 1.1 and the first bullets of 1.3 are reduced to declaration names, and the scope section disowns them

A roadmap on `main` is also the record of what the library contains: a completed section keeps its statement and adds the names of the declarations that realise it. At this head a reader of 1.1 no longer learns what a least-squares solution is or what the normal equations say. The definition `‖y − X b‖ ≤ ‖y − X b'‖` for every `b'`, the equation `X†(X b) = X† y`, the solution set `b + ker X`, the sentence that uniqueness for one `y`, or for every `y`, is injectivity of `X`, and the sentence that the fitted value is the same for all solutions are gone; in their place stand "gives the normal equations", "gives existence", "gives the affine solution set", "gives the uniqueness criterion". In 1.3 the two estimability bullets became "Use `LinearMap.mem_range_adjoint_iff_forall_isLeastSquares_inner_eq` and …", and the evaluation bullet lost "for every least-squares solution `b` for `y`". The scope section then drops "Least-squares solutions for a design of any rank" from "Owned here" and lists "the deterministic least-squares and estimability results" under "Not owned here". These sections are the roadmap's own items, which the library has since proved (the roadmap's status file records 1.1 and 1.3 as done); they are not another owner's work. Three roadmaps on `main` cite the section for its statement: MatrixFactorizationsAndSparseElimination ("GaussianLinearModels §1.1: least squares for real designs of any rank", and for minimum-norm solutions) and GeneralizedInversesOfMatrices ("GaussianLinearModels 1.1 states least squares for operators over `ℝ`").

How I know: the README at the merge base, 1.1 and 1.3, beside lines 98–110 and 147–153 of the head, and lines 817–818 and 829–830 of the scope section.

The smallest change: restore 1.1 and the first three bullets of 1.3 under their ids with their statements as at the merge base (the proof route of 1.1 may shrink to a sentence), and after each statement add a line `*In Tau Ceti:*` with the names the head already gives, together with `LinearMap.IsLeastSquares.apply_eq` for the fitted value (all in `TauCeti/Analysis/InnerProductSpace/LeastSquares/Basic.lean` and `Estimable.lean`). Keep a `*Needs:*` line in 1.1. In the scope section, put least-squares solutions and estimable functionals back under "Owned here" and remove the first bullet of "Not owned here". The removal of the three restated declarations from `Suggested.lean`, the import and the `X.IsLeastSquares` hypothesis of the constrained theorem are right as they are.

## C01 — The two bullets of 1.3 that the change keeps as targets are also proved at the pin

The description says the statistical interpretation remains in the roadmap, and 1.3 keeps "a linear function `y ↦ ⟪a, y⟫` satisfies `⟪a, X β⟫ = ⟪c, β⟫` for every `β` if and only if `c = X† a`" and "every `c` is estimable if and only if `X` is injective" with no declaration named. The pinned Tau Ceti has both, in `TauCeti/Analysis/InnerProductSpace/Adjoint.lean`: `LinearMap.forall_inner_apply_eq_iff_eq_adjoint_apply` (`(∀ β, ⟪a, X β⟫ = ⟪c, β⟫) ↔ c = X.adjoint a`), with `LinearMap.mem_range_adjoint_iff_exists_inner_apply_eq`, and `LinearMap.surjective_adjoint_iff_injective`. An implementer would otherwise prove them again.

Name them on the `*In Tau Ceti:*` line of those bullets. Only the sentence about the mean of a linear function of the observation, for every error with mean zero, is then left to do in 1.3.

## C02 — Layer 1 no longer says which of its sections rest on 1.1

The Dependencies paragraph of Layer 1 read "1.2, 1.3 and 1.4 use 1.1; 1.4 also uses 1.2" and now ends "§1.4 also uses §1.2", an "also" with nothing before it; the `*Needs:*` line of 1.3 lost "1.1" while its bullets and its Check still speak of the least-squares solutions and the collinear design of 1.1, and the `*Needs:*` lines of 1.2 and 1.4 still list 1.1. The `*Needs:*` line of 1.3 also names a file (`LeastSquares/Estimable.lean`) where the other sections name declarations.

Would read: "§§1.2, 1.3 and 1.4 use §1.1; §1.4 also uses §1.2", and "*Needs:* 1.1; Mathlib `LinearMap.orthogonal_ker`" in 1.3, the Tau Ceti names standing on the `*In Tau Ceti:*` lines of R01.

## C03 — The description does not say that three declarations leave `Suggested.lean`

The description says "Suggested.lean imports them and uses LinearMap.IsLeastSquares in the retained constrained least-squares signature". A reader must also know that the definition `IsLeastSquares` and the theorems `isLeastSquares_iff_adjoint_apply` and `mem_range_adjoint_iff_forall_isLeastSquares` are removed from the file (the pinned library proves them), and that thirteen `#check` lines pin the library declarations instead. Add that sentence.

## N01 — The module docstring of `Suggested.lean` lost its statement of purpose

The docstring no longer says that the file is not the roadmap, that it states the roadmap's headline theorems with `sorry` against the pinned libraries, and that every headline theorem is statable and stated; "gives suggested signatures and definitions for its implementation targets" describes a catalogue. The sentences of the merge base were still true; would keep them and add the clause on the pinned declarations.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 normal equations, as `LinearMap.isLeastSquares_iff_adjoint_apply` | collinear `X(b)=(b₁+b₂)(1,1)`, `y=(1,3)`; `X=0` | `X†X b=2(b₁+b₂)(1,1)`, `X†y=(4,4)`: `b₁+b₂=2`; `P_L y=(2,2)`, RSS `2`; `X=0`: `0=0`, every `b` | pinned statement equals the merge-base one | R01 (statement to restore) |
| 1.1 minimum norm, three pinned declarations | same design | `ker X={b₁+b₂=0}`, `(ker X)ᗮ=⟨(1,1)⟩`, solution `(1,1)`, norm `√2 < 2=‖(2,0)‖` | holds | R01 |
| 1.1 uniqueness, `existsUnique_isLeastSquares_iff_injective` | collinear (not injective); `X(b)=b(1,1)` | solutions `(2,0)`,`(0,2)` differ; injective: `X†X=2`, `X†y=4`, `b=2` only | per `y`, so "one `y` or every `y`" follows | R01 |
| 1.3 estimability, two pinned declarations | collinear design, `c=(1,1)`, `c=(1,0)`; `X=0` | range `X†=⟨(1,1)⟩`; `c=(1,1)`: value `2` on all; `c=(1,0)`: `2` and `0`; `X=0`: range `0` | iff holds both ways | R01 |
| 1.3 evaluation, two pinned declarations | `c=(1,1)=X†a`, `a=(1,0)` | `⟪c,b⟫=2`; `⟪a,P_L y⟫=⟪(1,0),(2,2)⟫=2`; `⟪P_L a,y⟫=⟪(½,½),(1,3)⟫=2` | holds | R01 (hypothesis on `b` to restore) |
| 1.3 kept bullets against `Adjoint.lean` | statements read at the pin | `(∀β, ⟪a,Xβ⟫=⟪c,β⟫) ↔ c=X†a`; `Surjective X† ↔ Injective X` | already proved | C01 |
| 1.4 multiplier form, hypothesis now `X.IsLeastSquares y bh` | `X=id`, `y=(1,3)`, `C b=b₁−b₂`, `d=0` | `u=(−1,1)`, `C†w=w(1,−1)`, `w=−1`; `Cu=−2=C bh−d`; increase `⟪w,−2⟫=2=‖(1,3)−(2,2)‖²` | holds; predicate has the same body as the removed one | none |

- Previous review (of the pull request that added the roadmap): accepted with no finding, so nothing to repair. Its four small corrections and its format note (the two page locators, 3.5 line 517 and 4.1 line 691; the Gauss–Markov citation, line 301; the confidence-interval bullet of 3.5, line 525; the density citation; the entries for Cochran (1934) and Aitken (1935)) stand as they were, in untouched text that this change does not affect, and are not raised again.
- Library declarations opened at the pin (Tau Ceti `9843f4f`): the 13 named in the README and pinned by `#check`, plus `LinearMap.IsLeastSquares.apply_eq`, in `LeastSquares/Basic.lean` and `LeastSquares/Estimable.lean`; 3 in `Analysis/InnerProductSpace/Adjoint.lean`. `LinearMap.IsLeastSquares` has the body `∀ b', ‖y − X b‖ ≤ ‖y − X b'‖`, the body of the removed definition; the projection statements need `HasOrthogonalProjection` instances, which finite dimension gives; the adjoint statements carry `FiniteDimensional`.
- Record against the merge base: 4 layers, no id removed or retitled, no heading changed; items reduced to names: 1.1 (all five) and the first three bullets of 1.3 (R01).
- Supplier citations: the changed sections cite no other roadmap, so no citation table is owed. Dependency check: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 93b9b6d71320`. No change outside the folder except the pull request's own fingerprint record.
- Elaboration of `Suggested.lean`: 12 `sorry` warnings and the 13 `#check` outputs, nothing else. No theorem was added; the three removed are the ones the pin proves. Headline theorems (Gauss–Markov, Aitken, Cochran, the `t` and `F` laws) are untouched and still stated.
- Fingerprint record: five units, all `editorial`. Read at the merge base and at the head: 1.1 and 1.3 ask for nothing more and change no hypothesis or conclusion (the pinned declarations cover each statement they had); Layer 1, 1.2 and 1.4 change through the Dependencies paragraph and the defeq predicate. `editorial` is right, and stays right after the repair of R01.
- Source locators: one in the changed text (Chua, §3.1, p. 39, in 1.1), unchanged from the merge base; not re-read (below). Automatic checks: all passed.
- Filed text: none found.

Overlap check: read QuadraticFormsAndMultivariateTests, NoncentralQuadraticFormsAndGeneralizedCochran, WilksLambdaAndMANOVA (main) and SpatialLinearPredictionAndLikelihood (open); nothing shared. They cite GaussianLinearModels 1.4, 2.2, 2.4, 3.1–3.3, 3.7 and 4.1, none of them changed. MatrixFactorizationsAndSparseElimination and GeneralizedInversesOfMatrices cite 1.1 for its statement (R01).

Source independence: changed passages only; 4 passages compared (1.1, the two rewritten bullets of 1.3, the scope bullet, the module docstring) with 1 text, the docstrings of the pinned Tau Ceti files, none shared; largest share Chua, as before; no layer added, removed or reordered, so the arrangement was not compared. Chua's text was not read in this review.

Research link: none found in current research. The README attributes 3.1–3.2 to Cochran (1934) and 2.4 to Aitken (1935) and names penalized regression and model selection (MathematicalStatisticsHighDimensional), Scheffé's intervals and large-sample regression as users; the line rests on the README.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes without more. The subject is the classical linear model (Gauss–Markov, Aitken, Cochran); the README's two sources are lecture notes and a draft textbook, both unrefereed, as the review of the original pull request put to the human reviewers; no venue was verified in this review.

## Filed text

Filed text: none found.

## Not verifiable

- Chua, §3.1, p. 39 (the normal equations for a matrix of full column rank): the sources service has no text of the notes and does not accept the URL of the References as an author's page; the locator is unchanged from the merge base, where the earlier review read it.

## Source issues

- none

## For the human reviewers

- none

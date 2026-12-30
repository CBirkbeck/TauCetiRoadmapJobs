# Review of GaussianLinearModels (pull request #10466 at 41f78dc)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 102 lines changed since `c186c17`. The one finding of the previous review is repaired: 1.1 and 1.3 carry their full statements again, as on `main`, each followed by an `*In Tau Ceti:*` line whose seventeen declaration names all exist at the pin and state what the bullets state; the scope section owns both sections again. The three small corrections and the format note of that review are repaired too. One small correction remains, not blocking: three names in code font in 1.1 and 1.3 are no longer declared in `Suggested.lean`. Nothing is left for a human to decide.

## C01 — Three names in code font in 1.1 and 1.3 name declarations that `Suggested.lean` no longer has

The pull request removes `IsLeastSquares`, `isLeastSquares_iff_adjoint_apply` and `mem_range_adjoint_iff_forall_isLeastSquares` from `Suggested.lean`, but 1.1 still opens "Define `IsLeastSquares X y b`" and labels its first bullet "(`isLeastSquares_iff_adjoint_apply`)" (README lines 98 and 100), and 1.3 labels its first bullet "(`mem_range_adjoint_iff_forall_isLeastSquares`)" (line 167). A bare name in code font beside a statement reads as a declaration of the roadmap's own Lean file; a reader who searches for the third finds nothing once this merges, since the library's declaration is `LinearMap.mem_range_adjoint_iff_forall_isLeastSquares_inner_eq`, and the 1.4 theorem in the Lean file is now stated with the library's predicate `LinearMap.IsLeastSquares`, not with one defined in the file.

The statements stay as they are. Would drop the two parenthesised labels (the `*In Tau Ceti:*` lines below carry the full names), and say in the first sentence of 1.1 that the predicate is the library's, for example "A least-squares solution (`LinearMap.IsLeastSquares X y b`) is a `b` with `‖y − X b‖ ≤ ‖y − X b'‖` for every `b' : E`".

## Previous findings

- R01 — repaired: 1.1 again defines the predicate and states the normal equations, the projection, existence, `b + ker X`, uniqueness and least norm; 1.3 its five bullets; each has an `*In Tau Ceti:*` line; "Owned here" lists both again.
- C01 — repaired: the `*In Tau Ceti:*` line of 1.3 names `LinearMap.forall_inner_apply_eq_iff_eq_adjoint_apply`, `LinearMap.mem_range_adjoint_iff_exists_inner_apply_eq` and `LinearMap.surjective_adjoint_iff_injective`, and says the sentence on the mean is not there.
- C02 — repaired: the Dependencies of Layer 1 read "1.2, 1.3 and 1.4 use 1.1; 1.4 also uses 1.2", and 1.3 has "*Needs:* 1.1; Mathlib `LinearMap.orthogonal_ker`, …".
- C03 — repaired: the description now says the definition and the two theorems are removed from `Suggested.lean` and that `#check` lines name the library declarations.
- N01 — repaired: the module docstring again says the file is not the roadmap and states the headline theorems with `sorry`, "except those of 1.1 and 1.3 that the pinned Tau Ceti proves, which are checked by name".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 normal equations against `LinearMap.isLeastSquares_iff_adjoint_apply` | collinear `X(b)=(b₁+b₂)(1,1)`, `y=(1,3)`; `X=0` | `X†X b=2(b₁+b₂)(1,1)`, `X†y=(4,4)`: `b₁+b₂=2`; `X=0`: `0=0`, every `b` | README bullet equals the pinned statement over `ℝ` | none |
| 1.1 projection, existence, solution set, common fitted value | same design, solutions `(2,0)`, `(0,2)` | `P_L y=(2,2)=X(2,0)=X(0,2)`; difference `(2,−2)∈ker X`; `(3,0)`: `X=(3,3)≠(2,2)` | holds; four pinned statements match | none |
| 1.1 uniqueness, `existsUnique_isLeastSquares_iff_injective` | collinear; `X(b)=b(1,1)` | two solutions, `X` not injective; injective: `2b=4`, `b=2` only | statement is per `y`, so "one `y`, equivalently every `y`" follows | none |
| 1.1 least norm, three pinned declarations | collinear | `(ker X)ᗮ=⟨(1,1)⟩`; solution there `(1,1)`, norm `√2`; `‖(2,0)‖=2>√2` | unique and minimal | none |
| 1.3 estimability and `(ker X)ᗮ` form | `c=(1,1)`, `c=(1,0)`; `X=0` | range `X†=⟨(1,1)⟩=(ker X)ᗮ`; `(1,1)`: value `2` on all; `(1,0)`: `2` and `0`; `X=0`: range `{0}`, every `b` a solution | iff holds both ways | none |
| 1.3 value on a solution, two pinned declarations | `a=(1,0)`, `c=X†a=(1,1)` | `⟪c,b⟫=2`; `⟪a,P_L y⟫=⟪(1,0),(2,2)⟫=2`; `⟪P_L a,y⟫=⟪(½,½),(1,3)⟫=2` | holds | none |
| 1.3 representing vector and injective case, `Adjoint.lean` | `a=(1,0)` with `c=(1,1)` and `c=(1,0)`; `X(b)=b(1,1)` | `⟪a,Xβ⟫=β₁+β₂=⟪(1,1),β⟫`; `c=(1,0)`, `β=(0,1)`: `1≠0`; collinear `X†` not onto; injective: `X†a=a₁+a₂` onto `ℝ` | both iffs hold | none |
| 1.4 multiplier form (cited by the changed docstring) | `X=id`, `y=(1,3)`, `C b=b₁−b₂`, `d=0` | `u=(−1,1)`, `w=−1`; increase `⟪w,−2⟫=2=‖(1,3)−(2,2)‖²` | holds; `LinearMap.IsLeastSquares` has the body of the removed definition | none |

The rows for the untouched statements stand as in the previous review, of `c186c17`, and in the review of the pull request that added the roadmap.

- Library declarations opened at the pin (Tau Ceti `9843f4f`): 10 named for 1.1 in `TauCeti/Analysis/InnerProductSpace/LeastSquares/Basic.lean`, 4 in `LeastSquares/Estimable.lean`, 3 in `TauCeti/Analysis/InnerProductSpace/Adjoint.lean`; each read beside its bullet. The projection statements ask for `HasOrthogonalProjection` instances, which finite dimension supplies; the adjoint statements carry `FiniteDimensional` on both spaces, as the README's conventions do.
- Record against the merge base: the README differs from the merge base only by the two added `*In Tau Ceti:*` paragraphs (24 added lines, none removed); 4 layers, no id removed or retitled, no item reduced.
- Supplier citations: the changed sections cite no other roadmap, so no citation table is owed. Dependency check: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 93b9b6d71320`. No change outside the folder except the pull request's own fingerprint record.
- Elaboration of `Suggested.lean`: 12 `sorry` warnings and the 13 `#check` outputs, nothing else. The diff since `c186c17` changes only the module docstring there. Headline theorems (Gauss–Markov, Aitken, Cochran, the `t` and `F` laws) are untouched and stated.
- Fingerprint record: three units (1.1, 1.3, 1.4), all `editorial`, read as such by the check. 1.1 and 1.3 gain only the `*In Tau Ceti:*` lines; 1.4 changes through its Lean signature, whose hypothesis is the same predicate by definition. `editorial` is right for each.
- Pull request's text: title and description read against the head; the three line ranges it links (`Basic.lean` 92–255, `Estimable.lean` 48–84, `Adjoint.lean` 1025–1042) hold the declarations named. Nothing to correct.
- Source locators: one in the changed text (Chua, §3.1, p. 39, in 1.1), identical to the merge base; not re-read (below). Automatic checks: all passed. `metadata.toml` is unchanged (statistics, no core key).
- Filed text: none found.

Overlap check: read QuadraticFormsAndMultivariateTests, NoncentralQuadraticFormsAndGeneralizedCochran, WilksLambdaAndMANOVA (main) and SpatialLinearPredictionAndLikelihood (open); nothing shared. No other open pull request changes this roadmap, and no id is dropped.

Source independence: changed passages only; 3 passages compared (the two `*In Tau Ceti:*` paragraphs and the module docstring) with 1 text, the docstrings of the three pinned Tau Ceti files, none shared; the restored bullets are the text of `main`; largest share Chua, as before; no layer added, removed or reordered, so the arrangement was not compared. Chua's text was not read in this review.

Research link: none found in current research. The README attributes 3.1–3.2 to Cochran (1934) and 2.4 to Aitken (1935) and names penalized regression and model selection (MathematicalStatisticsHighDimensional), Scheffé's intervals and large-sample regression as users; the line rests on the README.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes without more. The subject is the classical linear model (Gauss–Markov, Aitken, Cochran); the README's two sources are lecture notes and a draft textbook, both unrefereed, as the review of the original pull request put to the human reviewers; no venue was verified in this review.

## Filed text

Filed text: none found.

## Not verifiable

- Chua, §3.1, p. 39 (the normal equations for a matrix of full column rank): no text of the notes was available to this review; the locator and its sentence are those of the merge base, where the review of the original pull request read it.

## Source issues

- none

## For the human reviewers

- none

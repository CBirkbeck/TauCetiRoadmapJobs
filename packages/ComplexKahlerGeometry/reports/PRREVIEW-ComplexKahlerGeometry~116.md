# Review of ComplexKahlerGeometry (pull request #3027 at f9436a3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 65 lines changed since `382c87f`. In the README the change is five lines: 2.1 now names the pinned Tau Ceti declaration for the holomorphy of the Cauchy transform off the closed support, and the `*Needs:*` line of 4.4 now places the induced covariant derivatives and their curvature in SmoothBundlesConnections Layers 3–4 and the torsion in Mathlib. Both small corrections of the previous review are thereby repaired, and the repairs are correct; the other changed lines are the generated progress and status files arriving from `main`. No finding, no small correction, one format note carried over (not blocking). Nothing new is left for the human reviewers to decide.

## N01 — Griffiths 1969 is cited without a locator

At the end of 4.2a(a) (line 1032) and in the References, Griffiths 1969 carries only the page range of the article. Give a section or page, or say that it is cited for the definition of Griffiths positivity.

## Previous findings

- The previous review, of `382c87f`, had no finding (no R-numbered remark).
- C01 of that review — repaired: 2.1 (line 347) and the `*Needs:*` paragraph after it (line 416) now cite `TauCeti.differentiableOn_cauchyTransform_compl_tsupport`, "holomorphy of the transform off the closed support of f", which is the pinned statement.
- C02 of that review — repaired: the `*Needs:*` line of 4.4 reads "SmoothBundlesConnections Layers 3–4's induced covariant derivatives and their curvature; Mathlib's `CovariantDerivative.torsion`".
- N01 of that review — not repaired; repeated above as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1, holomorphy of `T f` off the closed support of `f` | pinned statement: `Integrable f ⊢ DifferentiableOn ℂ (cauchyTransform f) (tsupport f)ᶜ`; `f = 0`; `f` compactly supported C¹ | `f = 0`: `T f = 0`, `tsupport = ∅`, entire; C¹ compact support gives integrability; `cauchyTransform f w = π⁻¹∫(w−z)⁻¹f(z)`, the README's `T` | README sentence equals the pinned statement | none |
| 2.1 `*Needs:*`, `T(χ f)` holomorphic on `ℂ∖tsupport χ` | `g = χ f(p,q,·)`; `χ = 0` | `tsupport(χ f) ⊆ tsupport χ`, so `(tsupport χ)ᶜ ⊆ (tsupport(χ f))ᶜ` and the pinned theorem restricts; `χ = 0`: `T = 0` on all of ℂ | follows from the cited declaration; region independent of `p`, `q` | none |
| 4.4 `*Needs:*`, covariant derivatives, curvature, torsion | SmoothBundlesConnections B3.3, B4.1; pinned Mathlib; trivial line with `∇ = d − ia` | B3.3 identifies the induced connection with `CovariantDerivative`; B4.1 gives `∇_X∇_Y−∇_Y∇_X−∇_[X,Y] = ρ_*(F(X,Y))`, curvature `−iF` on the line; torsion `TM → TM → TM` in Mathlib | each item now sits where it is stated | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `382c87f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | GlobalHolomorphicFunctions Layer 2.5 (the finite-rank Runge operator, through 2.2's parameter form) | yes, on `main` and at this head (README identical) | yes | 2.5 proves `exists_finite_rank_runge_operator` for K⊆Ω compact and Runge, U⊇K open: a collar L⊆U∩Ω and, for each ε>0, a finite-rank A with `sup_K|f−Af|≤ε sup_L|f|`; 2.3 applies it to the filled compacts `K_(j−1)^+` |
| 4.4 | SmoothBundlesConnections Layers 3–4 (induced covariant derivatives and their curvature) | yes, on `main` and at this head (README identical) | yes | B3.3 (identification with Mathlib's `CovariantDerivative`, dual and tensor connections); B4.1 (curvature against Tau Ceti's `CovariantDerivative.curvatureOperator`) |

- Origin of the change: against `main` the folder differs in `README.md` only (153 insertions, 13 deletions): the seven hunks of the earlier reviews (3.5a, 4.2a, K6.0, Dependencies, scope and reference sentences) and the five repaired lines. `PROGRESS.md` and `STATUS.md` are `main`'s generated text, arriving through the merge.
- Library declarations opened at the pin: 3 (`TauCeti.differentiableOn_cauchyTransform_compl_tsupport` and `TauCeti.cauchyTransform` in `TauCeti/Analysis/Complex/Pompeiu/Basic.lean`; `CovariantDerivative.torsion` in `Mathlib/Geometry/Manifold/VectorBundle/CovariantDerivative/Torsion.lean`). The old name `differentiableOn_integral_sub_inv_smul_compl` occurs nowhere at the pin, and no longer in the README.
- Cross-roadmap citations resolved: 2 in the changed sections (table above).
- Dependency check: `depcheck: 36 roadmaps, 152 edges, 0 problem(s)`. No upward or cyclic supplier.
- Automatic checks: all passed at this head. Changes outside the folder lie only in the other roadmap folders and family indexes that are the pull request's own.
- Elaboration of `Suggested.lean`: 27 `sorry` warnings, nothing else; the file did not change, so no signature was compared again and no padding probe was needed.
- The pull request's text: the description's sentence on this roadmap ("ComplexKahlerGeometry gains §3.5a … and §4.2a …; its K6.0 takes Nakano positivity from §4.2a") agrees with the head; the two corrected citations change no section, statement or supplier roadmap and need no mention.
- Seeded sample: 2.1 and 4.4 fall in the changed passages only through a library name and a `*Needs:*` line, neither carrying a source locator; no source was reopened.

Overlap check: read ComplexComparisonPartII, SmoothBundlesConnections, RealAnalyticGeometry; ComplexComparisonPartII uses the `∂̄`-extension and the sub-bundle curvature as a consumer, owner ComplexKahlerGeometry (§§3.5a, 4.2a); nothing else shared. The one other open pull request changing this roadmap merges cleanly with this one.

Source independence: changed passages only; the changed passages are a library citation and a `*Needs:*` line with no source text, 0 passages to compare; largest share of locators as in the previous reviews (demailly-agbook); contents not compared (no layer added, removed or reordered).

Research link: 3.5a and 4.2a are inputs of Skoda's division theorem (Skoda 1972) and Demailly's `L²` estimates for semipositive bundles (Demailly 1982); 4.2a(b) is Griffiths' curvature of Hodge bundles (Griffiths 1970). Rests on the README's citations and the sources read.

## Not verifiable

- Griffiths 1969 (in the Kodaira volume): no legal open copy found; it is cited without a locator (N01) and no stated result rests on it alone.

Automatic checks set aside as false positives: the one name the citation resolver could not find, `TauCeti.Analysis.Distribution.DeltaSeries`, is a module path that exists at the pinned Tau Ceti, not a declaration.

## Source issues

- none

## For the human reviewers

- The decision that published theorems of the family live in the general roadmaps was applied: §§3.5a and 4.2a state in full what SingularHermitianMetricsAndL2Methods now cites; nothing beyond it was found in this folder.

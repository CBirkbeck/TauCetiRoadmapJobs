# Review of BoundaryIntegralEquationsAndBoundaryElements (pull request #3323 at cc2cea4)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired (the half-circle quadrature of 1.1 now states the rate 4 log 2, which its printed values show), and so are its small correction and its format note; the 40 changed lines introduce no false statement, and `Suggested.lean`, unchanged, elaborates with 27 `sorry` warnings and nothing else. There is one format note, not blocking. The human reviewers are asked to note, as before, that the two most-cited books could not be read.

## N01 — The new formula in the second Check of 5.3 uses a TeX subscript in running text

In the negative control of 5.3 (`README.md` line 535) the parenthesis reads "|1 − Σ_{k ≤ n} k⁻²|"; the braces are TeX and do not render. A code span would do, for example `|1 − Σ k⁻² (k ≤ n)|`, or "the absolute value of 1 minus the sum of k⁻² over k ≤ n".

## Previous findings

- R01 — repaired: "the quadrature grows by 4 log 2 ≈ 2.77 per doubling: 26.59, 29.36, 32.13, 34.91" (1.1, lines 128–129); 4 log 2 = 2.7726, increments 2.77, 2.77, 2.78.
- C01 (small correction) — repaired: "on ℓ², A = I, T = −c vvᵀ with c = 1/v₁² = π²/6 ≈ 1.6449 … eigenvalue on v is 1 − c ≈ −0.645" (5.3, lines 532–535); recomputed below.
- N01 (format note) — repaired: "*Needs:* 2.4, 3.1; SecondKindIntegralEquations §2.1, for the Fredholm alternative." (3.2, line 368); a new format point in the repair of C01 is N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 half-circle indicator, s = 1/2 (changed Check) | N equispaced nodes, two jumps, both orders of the pair | `4 Σ_{m ≤ N/2} 1/m`: +4 log 2 = 2.772589 per doubling; printed increments 2.77, 2.77, 2.78 | stated rate true | none |
| 5.3 negative control "eventually, not always" (changed Check) | A = I, T = −c vvᵀ, v ∝ (1/k) on ℓ², n = 1, 2, 3, 10 | c = π²/6 = 1.644934; 1 − c = −0.644934; Galerkin operator Iₙ − c vₙvₙᵀ has eigenvalues 1 and 1 − Σ_{k≤n} k⁻² = 0, −0.25, −0.3611, −0.5498 | n = 1 singular, inf-sup 0.25, 0.361, 0.550: true; limit 0.645 > 0 consistent with 5.3 | N01 (form) |
| 5.3 same Check, "whatever the truncation" | v normalised on N coordinates, c = 1/v₁² = Σ_{k≤N} k⁻² | eigenvalue 1 − c·Σ_{k≤n} vₖ² = 1 − Σ_{k≤n} k⁻², independent of N | true | none |
| 3.2 bijectivity (changed `*Needs:*` line) | route against the cited section; `bijective_half_sub_boundaryOperators` in `Suggested.lean` lines 428–435 | SecondKindIntegralEquations §2.1 "Dual systems" at its open head states the Fredholm alternative in a dual system; Lean statement carries C², bounded, dimension, connectedness | supplier exists where cited; statement untouched | none |

The rows for the untouched statements stand as in the previous review, of `de2b96f`.

- Changed passages: seven hunks of `README.md`, all read; `Suggested.lean` and `metadata.toml` unchanged since `de2b96f`; no file changed outside the folder.
- Source locators checked against the text: 0 in this round (the diff changes no locator; sampled targets 1.1, 3.2, 5.3 fall in the changed passages only through Checks and a `*Needs:*` line).
- Cross-roadmap citations resolved: GalerkinMethodsAndLagrangeFiniteElements, now on main, §1.2 "The discrete inf-sup condition" and §1.3 "Quasi-optimality" (Babuška's bound, Céa's lemma, best approximation as `Metric.infDist`, as the Conventions say); the five new relative links point at its README on main; SecondKindIntegralEquations §2.1 at its open head.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. The one open supplier, SecondKindIntegralEquations, adds a new roadmap folder.
- Elaboration: 27 `sorry` warnings, no error, no other warning; no `set_option`.
- Automatic checks: one hit, the TeX subscript of N01, real and of form only.
- Pull request text against this head: suppliers on main (including GalerkinMethodsAndLagrangeFiniteElements §1.3), the one open dependency, 27 targets and 3 proved Checks all agree; nothing the change makes wrong.
- Overlap check: read SecondKindIntegralEquations, GalerkinMethodsAndLagrangeFiniteElements, PDE (the change bears only on the first two); shared objects as in the previous review: abstract Galerkin bounds (owner GalerkinMethodsAndLagrangeFiniteElements, on main, cited), Fredholm theorems in dual systems and `IsKernelOperator` (owner SecondKindIntegralEquations, cited).

Source independence: changed passages only; 3 passages compared (the Checks of 1.1 and 5.3, the overview paragraph), all the roadmap's own numerical or bookkeeping text with no source counterpart, none shared; largest share Kress, about half of some 60 locators, text and contents page not read; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 4–5 are the mapping and ellipticity theorems for layer potentials on Lipschitz boundaries and the Galerkin convergence theory under a Gårding inequality on which boundary element analysis rests (Sauter–Schwab 2011, Theorems 3.1.16, 3.5.3, 4.2.9); Layer 3 is classical potential theory (Kress 2014, Chapter 6). Rests on the README's locators.

## Not verifiable

- Every Sauter–Schwab and every Kress locator, as in the previous review: both books resolve only to the publisher's paywalled page. The change touches none of them.
- The quadrature values 26.59, 29.36, 32.13, 34.91 of 1.1 were not rerun; their increments were compared with the closed-form rate.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kress (about half of the locators) and Sauter–Schwab (most of the rest) are paywalled; wording and arrangement were compared only with Ern–Guermond I (2 locators, previous review). Parts 1 and 2 of the source comparison were not checked against the two main sources.
- **Licence.** `README.md`, "Prior formalization", says a form of 5.3 is proved in github.com/bjbraams/lean-NASC (`NASC/BoundaryElements.lean`), a repository of the pull request's author; its licence and its closeness to `eventually_galerkin_quasiOptimal_of_garding` were not examined.

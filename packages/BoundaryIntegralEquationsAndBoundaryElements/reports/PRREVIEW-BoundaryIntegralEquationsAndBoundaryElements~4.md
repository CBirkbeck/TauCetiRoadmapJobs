# Review of BoundaryIntegralEquationsAndBoundaryElements (pull request #3323 at 70a6e9e)

**Verdict:** accepted

**Summary.** Accepted: the one remark of the previous review, a format note on a TeX subscript in the second Check of 5.3, is repaired, and the rewritten formula is true (recomputed for n = 1, 2, 3, 10). The change is that single line; `Suggested.lean` is unchanged and elaborates with 27 `sorry` warnings and nothing else. There are no findings, no small corrections and no format notes. The human reviewers are asked to note, as before, that the two most-cited books could not be read.

## Previous findings

- N01 (format note; the previous review had no finding) — repaired: "(they are |1 − (1⁻² + 2⁻² + ⋯ + n⁻²)|, whatever the truncation)" (5.3, `README.md` line 535); no TeX remains in the README, and the values printed beside it agree.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.3 negative control "eventually, not always" (changed line of the Check) | A = I, T = −c vvᵀ, c = π²/6; n = 1, 2, 3, 10 | \|1 − (1⁻² + ⋯ + n⁻²)\| = 0, 0.25, 0.3611, 0.5498; README prints singular, 0.25, 0.361, 0.550 | formula and values agree; n = 1 gives the singular first matrix | none |
| 5.3 same line, "whatever the truncation" | v normalised on N coordinates, c = 1/v₁² | Galerkin eigenvalue on vₙ is 1 − c·(v₁² + ⋯ + vₙ²) = 1 − (1⁻² + ⋯ + n⁻²), no N in it | true | none |
| 5.3 limit against the theorem | n → ∞ | 1 − π²/6 = −0.6449, modulus 0.645 > 0, the stated eigenvalue of A + T on v | consistent with the eventual uniform inf-sup bound | none |

The rows for the untouched statements stand as in the previous review, of `cc2cea4`.

- Changed passages: one line of `README.md` (line 535), read; `Suggested.lean` and `metadata.toml` unchanged; no file changed outside the folder.
- Source locators checked against the text: 0 in this round (the changed line is the roadmap's own numerical Check and carries no locator; no sampled target's locator falls in it).
- Library declarations opened: 0 new; the 15 `#check` pins of `Suggested.lean` (lines 640–654) all elaborate at the pins.
- Cross-roadmap citations resolved: none in the changed line; the citation resolver reports no cross-roadmap citation found nowhere.
- Dependency check: `depcheck: 35 roadmaps, 260 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: 27 `sorry` warnings, no error, no other warning; no `set_option`.
- Automatic checks: every check passed on this head.
- Pull request text against this head: title and description read again; the one-line change alters nothing they describe (27 targets, 3 proved Checks, suppliers and the one open dependency SecondKindIntegralEquations as stated).
- Overlap check: read SecondKindIntegralEquations, GalerkinMethodsAndLagrangeFiniteElements, PDE (the change bears on none of them); shared objects as in the previous review: abstract Galerkin bounds (owner GalerkinMethodsAndLagrangeFiniteElements, on main, cited), Fredholm theorems in dual systems and `IsKernelOperator` (owner SecondKindIntegralEquations, cited).

Source independence: changed passages only; 1 passage compared (the formula in the second Check of 5.3), the roadmap's own numerical text with no source counterpart, none shared; largest share Kress, about half of some 60 locators, text and contents page not read; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 4–5 are the mapping and ellipticity theorems for layer potentials on Lipschitz boundaries and the Galerkin convergence theory under a Gårding inequality on which boundary element analysis rests (Sauter–Schwab 2011, Theorems 3.1.16, 3.5.3, 4.2.9); Layer 3 is classical potential theory (Kress 2014, Chapter 6). Rests on the README's locators.

## Not verifiable

- Every Sauter–Schwab and every Kress locator, as in the previous reviews: both books resolve only to the publisher's paywalled page. The change touches none of them.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kress (about half of the locators) and Sauter–Schwab (most of the rest) are paywalled; wording and arrangement were compared only with Ern–Guermond I (2 locators, an earlier review). Parts 1 and 2 of the source comparison were not checked against the two main sources.
- **Licence.** `README.md`, "Prior formalization", says a form of 5.3 is proved in github.com/bjbraams/lean-NASC (`NASC/BoundaryElements.lean`), a repository of the pull request's author; its licence and its closeness to `eventually_galerkin_quasiOptimal_of_garding` were not examined.

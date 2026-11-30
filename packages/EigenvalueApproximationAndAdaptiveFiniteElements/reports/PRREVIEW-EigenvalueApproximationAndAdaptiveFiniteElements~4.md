# Review of EigenvalueApproximationAndAdaptiveFiniteElements (pull request #3253 at 26883ce)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 63 lines changed since f602808; the previous report had no finding, and its two small corrections and two format notes are all repaired. The new weights `(N + 1)^s` of the approximation-class quasi-norm make the initial error bounded by the quasi-norm by definition, which settles the first question of the previous review; the new negative control was recomputed and is correct. There is one small correction and two format notes, none blocking. Boffi, Cascón–Kreuzer–Nochetto–Siebert, Verfürth, Brenner–Scott and Bartels remain unread, which is left to the human reviewers.

## C01 — The quasi-norm of 6.2 has Pietsch's weights but is not Pietsch's quasi-norm of a scheme in the sense of AS-A03

The opening of 6.2 (README lines 529–531) says the quantity "is Pietsch's quasi-norm with `q = ∞` for the scheme of adaptive finite element spaces, the same weights `(N + 1)^s` as in ApproximationSpaces AS-A05". The weights do agree: AS-A05 on main defines `‖((n + 1)^{s − 1/q} E_n(f))_{n ≥ 0}‖_{ℓ_q}`. But an approximation scheme of AS-A03 has `A 0 = {0}`, so the `n = 0` term of AS-A05 is the quasi-norm of `f` itself, whereas here the family `A_N = ⋃ {V_k(M) : #M ≤ #M₀ + N}` starts at `V_k(M₀)` and the `N = 0` term is the best error on `V_k(M₀)` (which is what the next sentence of 6.2 uses). A reader who applies AS-A05 to this family literally gets a different quantity, one that contains `‖∇y‖`.

One clause repairs it: say that the quantity has the weights of AS-A05 with `q = ∞` for the family `A_N` above, which begins at `V_k(M₀)` instead of `{0}` and so is not a scheme in the sense of AS-A03. The scope paragraph already says that 6.2 does not use that theory.

## N01 — The first Check of 6.2 needs the initial mesh to belong to the class

"`approxClassNorm` of a `y ∈ V_k(M₀)` is `0`" (line 557) holds when `M₀ ∈ 𝒯`; the definition takes an arbitrary set of meshes, and for `𝒯 = ∅` every infimum is `⊤` and the value is `⊤`. Add "for `M₀ ∈ 𝒯`".

## N02 — "(next Check)" in the new negative control points two Checks down

The best error `1/(√12 (N + 1))` (line 559) is computed in the Check on the exponent of (34.28), which is the Check after the next one. Say "the last Check" or move the new Check after it.

## Questions for the author

- The new sentence of 6.2 says that the bound of the initial error by the class seminorm "is implicit in their proof of Lemma 6.8, p. 24" of Cascón–Kreuzer–Nochetto–Siebert, and that they take the supremum over `N > 0` with weights `N^s` (§6.1, p. 21). The second agrees with the definition as Ern–Guermond II report it ((34.26), supremum over `N > 0`, weights `N^s`); the first could not be checked, the article and its preprint being unreadable here. With weights `N^s` over `N > 0` the bound does not follow from the definition (the README's own negative control shows it), so is "implicit" the right word, or does that proof leave the step out?
- Carried from the previous review: do the Augsburg-preprint numbers given for Cascón–Kreuzer–Nochetto–Siebert agree with the journal version cited in the references? Neither could be read.
- Carried from the previous review: is the description of the hypotheses of Boffi, Proposition 7.6, in 1.3 exact? Boffi could not be read.

## Previous findings

- The previous report (of f602808) had no finding (R); its other remarks at this head:
- C01 — repaired: "**Plain convergence** (no Lean name), for the Poisson problem (`A = 1`) with Dirichlet data" (README line 495).
- C02 — repaired: the module docstring now names the two README headlines it does not state, Ritz values (1.3) and plain convergence (6.1), each with its reason (`Suggested.lean` lines 20–23); the README has exactly these two targets without a Lean name (lines 186, 495).
- N01 — repaired: the formulas of 1.3 are in code spans with Unicode subscripts (lines 174, 183, 193–200).
- N02 — repaired: "piecewise constant coefficient `D i` on cell `i` (symmetry enters only in Layer 6)" (lines 347–348).
- First question of the previous report — settled by the change: the `N = 0` term of the quasi-norm is now `1^s` times the best error on `V_k(M₀)`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.2 `approxClassNorm` (weights `(N+1)^s`) | `N = 0`; `u = x(1-x)/2`, one cell, P1, `s = 1/2`; `y ∈ V_k(M₀)`; `𝒯 = ∅` | `(0+1)^s = 1`, term = best error on `V_k(M₀)`; terms `(N+1)^{-1/2}/√12`: 0.28868, 0.20412, 0.16667; `0`; `⊤` | definition gives `e_0 ≤ |u|_{A_s}` | N01 |
| 6.2 negative control (weights `N^s`) | best P1 error on `n` cells: `Σ h³/12` minimal for uniform mesh; `N = 1, 2, 3` | `1/(√12 n)`; `N^{1/2}/(√12 (N+1))`: 0.14434, 0.13608, 0.12500; maximum at `N = 1`; initial error 0.28868 | true: `0.14434 < 0.28868` | N02 |
| 6.2 `exists_adaptive_optimal_rate` with the new quasi-norm | `#T_n = #T_0`; `|u|_{A_s} = 0`; refinements of `T 0` with no more cells | right side `⊤`; `N = 0` term `0` forces `u ∈ V_k(T 0)`, error `0`; such a mesh has the cells of `T 0`, same space | new quasi-norm ≥ old one, so the statement is implied by the one passed before | none |
| 6.2 comparison with AS-A05 | AS-A03 scheme (`A 0 = {0}`) against `A_N` here | AS-A05 term at `n = 0`: quasi-norm of `f`; here: distance to `V_k(M₀)` | weights agree, index-0 set differs | C01 |
| 6.1 plain convergence (prose) | Dörfler; maximum strategy | `η_K ≤ η(M)/θ`; `η_K < θ max ≤ θ η(M)` | marking examples true; problem now named; source unread | none |

The rows of the previous review for the untouched statements stand as in the previous review, of f602808.

- Source locators checked against the text: 1 (ErnGuermondII (34.26)–(34.28), lines 6028–6055: supremum over `N > 0`, weights `N^s`, exponent misprint as already recorded). The new locators (Cascón–Kreuzer–Nochetto–Siebert §6.1 p. 21, Lemma 6.8 p. 24; Verfürth §4.13.2.1) are in unread texts.
- Library declarations opened at the pin: none new; the diff changes one definition body and no theorem statement.
- Cross-roadmap citations resolved: ApproximationSpaces AS-A03, AS-A05, AS-A06 on main (README lines 128–131, 144–149, 155–160).
- Automatic checks: all pass except the rule against a definition choosing its value, set aside below; no file changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with 24 `sorry` warnings and the output of its `#check` pins, nothing else. The diff changes no theorem statement, so the one-tactic probe of the previous review stands.
- Section binders: `approxClassNorm` keeps `d`, `Ω` and its explicit arguments; no signature changed otherwise.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`.
- Pull-request text: nothing in the title or description is contradicted by this head (27 named headlines, 24 `sorry`, suppliers unchanged); the change of weights in one definition needs no mention there.
- Overlap check: read GalerkinMethodsAndLagrangeFiniteElements, MixedAndNonconformingFiniteElements, ParabolicAndSpectralGalerkinMethods, VariationalMethods, EigenvalueIterations, ApproximationSpaces; Pietsch's approximation quasi-norms and spaces are ApproximationSpaces' (AS-A05, AS-A06), cited in the scope paragraph, and 6.2 keeps only its one quasi-norm; otherwise as in the previous review, nothing shared.

Source independence: changed passages only: 5 passages compared with 1 source (ErnGuermondII lines 6028–6055), none shared; largest share ErnGuermondII, 32 of 81 locators; contents not compared again (no layer added, removed or reordered). Boffi, Cascón–Kreuzer–Nochetto–Siebert, Verfürth, Brenner–Scott and Bartels could not be read.

Research link: Layers 2–3 state the Babuška–Osborn (1991) spectral approximation theory as surveyed by Boffi (2010); Layer 5 the Prager–Synge and equilibrated-flux estimates; Layer 6 the contraction and optimal rate of Cascón–Kreuzer–Nochetto–Siebert (2008). Rests on the README's references and ErnGuermondII lines 5962–6058, 13214–13270, 15763–15912.

## Not verifiable

- Cascón–Kreuzer–Nochetto–Siebert 2008 (the new locators §6.1 p. 21 and Lemma 6.8 p. 24, and those of 6.1 and 6.2): the publisher's page refuses access and no open copy was found.
- Verfürth 2013 (Theorem 4.84, §§4.13.2–4.13.3, and the new §4.13.2.1 of the module docstring): paywalled; the restated hypotheses of plain convergence could not be compared with it.
- Boffi 2010, Brenner–Scott 2008, Bartels 2015: as in the previous review.

Automatic checks set aside as false positives: the check that a definition must not pick its value by choice, raised for the neighbouring cell across a facet: in a conforming mesh that cell is unique, the docstring says why, and the definition is the supplier's, copied verbatim.

## Source issues

- **Misprint** in ErnGuermondII at (34.28), §34.4 (open-archive version, page 128): the source says the error is bounded by a constant times the class seminorm times the cardinality difference to the power minus one over s; it should be to the power minus s; affects a stated result.

## For the human reviewers

- **Licence.** Five proved declarations carry the names of `NASC/VariationalEigenproblems.lean` in the pull request author's own repository `bjbraams/lean-NASC` at commit 92a6dba; the README's section on prior formalization states Apache License 2.0; the repository was not opened.
- **Not tested.** Boffi 2010, the only source of most locators of Layers 1–3, could not be read; its sections 7, 9, 10 are cited in Layers 1, 2, 3 in that order, so the arrangement was not compared.
- **Sources.** Cascón–Kreuzer–Nochetto–Siebert is cited by the numbering of an Augsburg preprint that could not be read; Verfürth, Brenner–Scott and Bartels are paywalled. Layer 7, the plain-convergence target and the primary locators of Layer 6 rest on them unread.

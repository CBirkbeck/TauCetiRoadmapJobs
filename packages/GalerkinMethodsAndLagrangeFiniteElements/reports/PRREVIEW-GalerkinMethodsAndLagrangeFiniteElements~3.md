# Review of GalerkinMethodsAndLagrangeFiniteElements (pull request #3234 at 67f03ca)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. The `L²` rate of 6.3 now assumes `1 ≤ k` in the README and in `Suggested.lean`, the Aubin–Nitsche bullet states the same hypothesis as its Lean statement, and the counterexample at `k = 0` is recorded as a negative-control Check whose values were recomputed and are correct. There are no findings, no small corrections and no format notes. The questions left for a human are unchanged: the licence of the author's earlier formalisation and the paywalled books.

## Previous findings

- R01 — repaired: `exists_galerkin_L2_rate … {k s : ℕ} (hk : 1 ≤ k) (hsk : s ≤ k)`; README: "for `1 ≤ k`, with the hypotheses of the rate in 6.2 and adjoint `H²` regularity"; the `k = 0` instance is a negative-control Check.
- C01 — repaired: "**Aubin–Nitsche** (`exists_aubinNitsche`): for `1 ≤ k`, under adjoint `H²` regularity, shape regularity and connected stars", as the Lean statement has it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.3 `exists_galerkin_L2_rate` with `1 ≤ k`, `s ≤ k` | `k = s = 0`; `s = 0`, `k ≥ 1`; `k = s = 1`, `sin πx` | `k = 0` excluded by `hk`; `‖e‖ ≤ Ch‖∇e‖ ≤ Ch(Λ/λ)‖∇u‖`; README errors `0.009921 … 0.0001555`, ratio `4.00` | true; README and Lean agree | none |
| 6.3 `exists_aubinNitsche` (README bullet) | hypotheses of prose against signature | both: `1 ≤ k`, adjoint `H²` regularity, shape regularity, connected stars, `domainOpens = Ω` | agree | none |
| 6.3 new negative-control Check | `Ω = (0,1)`, `A = 1`, `f = 1`, `k = s = 0`, `n + 1` uniform cells | `u = x(1−x)/2`; `‖u‖² = 1/120`, `‖u‖ = 0.091287`; `‖u'‖² = 1/12`, `‖u'‖ = 0.288675`; ratio `1/√10`; fails iff `n + 1 > 3.1623 C` | Check true; covers both statements (at `s = 0`, `|w|_{1,2} = ‖∇u‖`) | none |
| 6.2 `exists_galerkin_rate` (cited by the changed bullet) | `s = k = 0` | Céa with `v = 0`: `‖∇(u − u_h)‖ ≤ (Λ/λ)‖∇u‖`, `u_h = 0` | true without `1 ≤ k`; "hypotheses of the rate in 6.2" is `s ≤ k`, shape regularity, connected stars | none |

The rows for the untouched statements stand as in the previous review, of `6cc94c4`.

- Source locators checked against the text: 0 this round; the change adds no locator (Lemma 32.11 of Ern–Guermond II and Brenner–Scott (5.4.8) are cited as before).
- Library declarations opened at the pin: none new; the changed statements use `TauCeti.Wkp.firstOrder`, `TauCeti.W1p0`, `TauCeti.W1p.value`, `TauCeti.W1p.gradient` as before, and they elaborate.
- Cross-roadmap citations resolved: none added or changed; no id of this roadmap is dropped or renumbered (6.3 keeps its number and its two names).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed on this head; no file is changed outside the folder.
- Elaboration: 42 `sorry` warnings, no error, no other warning. Elaborated types of the two changed theorems compared with the README: `hk : 1 ≤ k` present in both, `[NeZero d]`, `Ω`, `A` in scope. One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy for `exists_aubinNitsche` and `exists_galerkin_L2_rate`: neither closes.
- Pull request text read against the head: "`Suggested.lean` has 42 `sorry`" holds; no sentence contradicted; the change (one hypothesis, one Check) removes nothing the text names.
- Overlap check: read MixedAndNonconformingFiniteElements, EigenvalueApproximationAndAdaptiveFiniteElements, ParabolicAndSpectralGalerkinMethods, SecondKindIntegralEquations, SobolevPolynomialApproximation; nothing shared (as in the previous review; the change touches no owned object).

Source independence: changed passages only: 3 passages compared (the two amended bullets and the new Check) with 0 sources, none shared: the added hypothesis is forced by the mathematics and the Check is an instance computed in review, with no source locator; largest share ErnGuermondII, 21 of 64 locators; the arrangement was not compared again (no layer added, removed or reordered). BrennerScott, HanAtkinson, BoffiBrezziFortin and DiPietroErn could not be read.

Research link: Layers 1 and 5 are the stability and approximation results that the analyses of mixed methods (Boffi–Brezzi–Fortin 2013), discontinuous Galerkin methods (Di Pietro–Ern 2012) and conforming elliptic approximation (Ern–Guermond 2021, chapters 26 and 32) rest on; README "Downstream consumers" and ErnGuermondII.

## Not verifiable

- Whether Lemma 32.11 of Ern–Guermond II and Brenner–Scott (5.4.8) state `1 ≤ k` explicitly: the first was not reopened this round, the second is paywalled. The hypothesis is needed in any case (the Check of 6.3).
- Brenner–Scott (5.4.4), (5.4.7) and (5.4.8), cited in 6.2 and 6.3: paywalled.

## Source issues

- none

## For the human reviewers

- Licence: the README's "Prior formalization" section says the author's repository `bjbraams/lean-NASC` (`NASC/Galerkin.lean`) proves five Layer 1 targets "in forms close to those here"; that repository and its licence were not read.
- Not tested: Brenner–Scott (19 of 64 locators), Han–Atkinson, Boffi–Brezzi–Fortin and Di Pietro–Ern are paywalled; their wording and locators were not compared. The largest share, ErnGuermondII (21), was read in the earlier rounds.

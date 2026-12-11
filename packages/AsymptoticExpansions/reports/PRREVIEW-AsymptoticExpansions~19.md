# Review of AsymptoticExpansions (pull request #3027 at a918dfc)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 139 lines changed since `e7914b5`. The three small corrections of the previous review are repaired, and the repairs are correct. One finding is new, and it comes from the newer Tau Ceti pin that this head carries: the pinned Tau Ceti now proves 4.1a (holomorphy of the Laplace integral, the formula for its derivatives, the conjugation symmetry) in full and for Banach-valued kernels, while the README still presents 4.1a as a target that extends a bounded case of the library. There are no small corrections and no format notes, and nothing is left for a human to decide.

## R01 (P2) — The pinned Tau Ceti already proves 4.1a, which the README plans as a target and describes as an extension of the library's bounded case

An implementer who reads 4.1a (line 399), its route, the Layer 4 dependency line (line 534, "the bounded case that 4.1a extends") and the Tau Ceti contract (line 1652, "They cover bounded kernels; 4.1a proves the holomorphy for kernels `q` …") would prove again a theorem the library has. 4.1a is a section this pull request adds, so it is not a record of earlier work of the roadmap: what the pin already proves is cited, not planned.

At the pinned Tau Ceti, `TauCeti/Analysis/LaplaceTransform/Basic.lean` has, for `f : ℝ → E` with `E` a complex Banach space: `TauCeti.HasLaplace.integrableOn_of_re_le` (absolute convergence at `s₀` gives it for `Re s ≥ Re s₀`), `TauCeti.differentiableOn_of_hasLaplace_re_gt` (a function representing the transform on `Re s > a` is holomorphic there), `TauCeti.hasLaplace_neg_pow_smul_iteratedDeriv` (near `s`, `u ↦ (−u)^n • f u` has a convergent transform at `s`, equal to `iteratedDeriv n F s`) and `TauCeti.integral_laplace_conj` (conjugating kernel and parameter conjugates the integral). The file did not exist at the pin of the previous review. With the hypothesis of 4.1a written as integrability of `cexp (-(σ : ℂ) * t) • q t` on `Ioi 0` for every real `σ > c`, each claim of 4.1a is one application; this elaborates against the pin:

```lean
theorem hasLaplace_of (hq : ∀ σ : ℝ, c < σ →
    IntegrableOn (fun t : ℝ ↦ cexp (-(σ : ℂ) * t) • q t) (Ioi 0)) (z : ℂ) (hz : c < z.re) :
    TauCeti.HasLaplace q z (∫ t in Ioi (0:ℝ), cexp (-z * t) • q t) :=
  ⟨TauCeti.HasLaplace.integrableOn_of_re_le (s₀ := (z.re : ℂ)) ⟨hq z.re hz, rfl⟩ (by simp), rfl⟩
-- holomorphy on `Re z > c`:
--   TauCeti.differentiableOn_of_hasLaplace_re_gt (hasLaplace_of hq)
-- integrability of `t^k e^{−zt} q` and `Q^{(k)}(z) = ∫ (−t)^k e^{−zt} q`:
--   TauCeti.hasLaplace_neg_pow_smul_iteratedDeriv
--     (((isOpen_lt continuous_const Complex.continuous_re).eventually_mem hz).mono (hasLaplace_of hq)) k
-- `Q(z̄) = conj Q(z)` for real `q`:
--   by simpa [hreal] using TauCeti.integral_laplace_conj q z (volume.restrict (Ioi 0))
```

The smallest change keeps the heading 4.1a and its statement, which PositivityOfDirichletSeriesWithKernels 6.1 cites, and makes the section say what is true at the pin: that Tau Ceti proves it, naming these four declarations and their file, in place of the route by induction and the *Needs:* on `hasDerivAt_integral_of_dominated_loc_of_deriv_le` and the `complexMGF` lemmas (the sentence on Mathlib's case `q ≥ 0` may stay as a remark). Then correct the three sentences that call the library's coverage the bounded case: line 413 ("This extends Tau Ceti's …"), the Layer 4 dependency line, and the contract under "From Tau Ceti", which should list `TauCeti/Analysis/LaplaceTransform/Basic.lean` with these declarations. 4.4 then takes its holomorphy from the library through 4.1a, as it does now.

## Questions for the author

- Which statement of Widder (1941), Chapter II, does 4.1a cite, and on which page? No legal copy of the book could be read, so the chapter locator was not compared with the text. (The Tau Ceti file cites Delange (1954) for the differentiation in the parameter.)

## Previous findings

The previous report had no findings; its three small corrections are accounted for here.

- C01 — repaired: 4.1a now says "Mathlib proves the case `q ≥ 0` in the same way", names the three `ProbabilityTheory` declarations in the route, the *Needs:* line and "From Mathlib"; all exist at the pin. The pin now also proves the general case (R01).
- C02 — repaired: "… (all within §§2.1–2.10), with the holomorphy of the Laplace integral (4.1a) and the meromorphic case of Darboux's method (13.6a), stated for arbitrary functions …".
- C03 — repaired: 13.6a, scope item 13 and the reference read "Flajolet and Sedgewick (2009), Theorem IV.10, p. 258"; 4.1a reads "DLMF 1.14.18–1.14.19 (analyticity) and 1.14.23 (derivatives)". Both agree with the texts.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.1a against Tau Ceti at the pin | `q` with `e^{−σt}q` integrable for `σ > c`; a probe of four declarations | elaborates with no error: `HasLaplace` on `Re z > c`, `DifferentiableOn`, `HasLaplace ((−u)^k • q) z (iteratedDeriv k Q z)`, conjugation | the library proves all three claims | R01 |
| 4.1a, Tau Ceti's sign convention | `q = e^{2t}`, `c = 2`, `z = 2.3 + 1.1i`, `k = 1, 3` | `∫ e^{−zt}(−t)^k q dt` = `0.66272 + 0.39053i`, `−1.72011 − 3.10577i`; `(−1)^k k! (z−2)^{−k−1}` the same | library's `(−u)^k` is the README's `(−1)^k t^k` | none |
| 4.1a, added reduction to `q ≥ 0` | `q = e^{it}`, `z = 1 + 2i`, `k = 1`; `q₁..q₄` = positive and negative parts of `cos`, `sin` | `∫(−t)e^{−zt}(q₁ − q₂ + i(q₃ − q₄)) dt = 0.5i`; `−(z − i)^{−2} = 0.5i` | linearity over the four parts gives the formula | none |
| 4.1a, `integrableExpSet` claim | `X t = −t`, `μ = q dt`, `q ≥ 0` | `integrableExpSet X μ = {σ : e^{−σt} integrable for μ}` ⊇ `(c, ∞)`, open, so equal to its interior there | hypothesis of `differentiableOn_complexMGF` holds on `Re z > c` | none |
| 4.1a, conjugation for real `q` | `q = cos t`, `z = 1 + 2i` | `Q(z̄) = 0.3 + 0.4i`; `conj Q(z) = 0.3 + 0.4i`; closed form `z̄/(z̄² + 1) = 0.3 + 0.4i` | holds; `integral_laplace_conj` gives it with no integrability hypothesis | none |
| 4.1a, DLMF locator | piecewise continuous `f`, `|f| ≤ Me^{αt}` (1.14.18) | analyticity on `Re s > α` stated between 1.14.18 and 1.14.19; 1.14.23: `(−1)ⁿ dⁿ/dsⁿ ℒf = ℒ(tⁿf)` | locator right; 4.1a with `c = α` | none |
| 13.6a, new locator | `R = r′` | Theorem IV.10, p. 258: meromorphic on `|z| ≤ R`, analytic on `|z| = R` and at `0`; `f_n = ∑Π_j(n)α_j^{−n} + O(R^{−n})`, degree = order − 1 | the theorem cited | none |
| 13.6a against Tau Ceti at the pin | `Laurent/Darboux.lean`, `Laurent/PrincipalPart.lean`, `Laurent/Expansion.lean` | Darboux limits `o(·)` and principal parts of germs; no bound `O(r′^{−n})` with polynomial main terms | not in the library; 13.6a stands | none |
| Boundary sentence | items 4, 13 | names 4.1a and 13.6a beside DLMF §§2.1–2.10 | agrees with the scope list | none |

The rows of the previous review for untouched statements stand as in the previous review, of `e7914b5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| boundary sentence (scope) | ZerosOfLFunctions (Gamma asymptotics; §1.2 in Layer 13) | yes, §1.2 "Stirling on the sector" | yes | unchanged citation in a changed sentence |
| boundary sentence (scope) | ContourIntegration (residue theory) | yes, completed roadmap; `TauCeti.Contour.exists_laurent_data_of_meromorphicAt` at the pin | yes | unchanged citation in a changed sentence |

No section the change adds or alters has a *Needs:* item on another roadmap.

- Source locators checked against the text: 3 (DLMF 1.14.18–1.14.19 at dlmf114 lines 899–944, 1.14.23 at dlmf114 lines 1129–1135; Flajolet–Sedgewick Theorem IV.10 at flajoletSedgewick2009 lines 13482–13493, with its page 258 confirmed by the book's own cross-references at lines 14117 and 14849). Of the seeded sample only 4.1a falls in the changed passages; the README flags no locator as unverified.
- Library declarations opened at the pins: 17. Mathlib: `ProbabilityTheory.integrableExpSet`, `integrable_pow_mul_cexp_of_re_mem_interior_integrableExpSet` (`Mathlib/Probability/Moments/IntegrableExpMul.lean`), `complexMGF`, `differentiableOn_complexMGF`, `iteratedDeriv_complexMGF` (`Mathlib/Probability/Moments/ComplexMGF.lean`), `hasDerivAt_integral_of_dominated_loc_of_deriv_le`, `norm_cauchyPowerSeries_le`. Tau Ceti: the three theorems of `TauCeti/Analysis/LaplaceTransform/Truncated.lean`, `TauCeti.integral_rpow_mul_one_add_rpow` (`TauCeti/Analysis/SpecialFunctions/Beta/Basic.lean`), `TauCeti.Contour.exists_laurent_data_of_meromorphicAt`, and in `TauCeti/Analysis/LaplaceTransform/Basic.lean` `HasLaplace`, `HasLaplace.integrableOn_of_re_le`, `differentiableOn_of_hasLaplace_re_gt`, `hasLaplace_neg_pow_smul_iteratedDeriv`, `integral_laplace_conj`.
- The two file paths the head corrects (`LaplaceTransform/Truncated.lean`, `Beta/Basic.lean`) are the files that hold the named declarations at the pin.
- Record: against the merge base the head adds 4.1a and 13.6a and removes no layer, item, id or heading; `Suggested.lean` is unchanged.
- Automatic checks: all passed. Dependency check output: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AsymptoticExpansions/Suggested.lean` exits 0 with 39 `sorry` warnings and nothing else, at the new pins.
- Pull request text: the description names both additions ("§4.1a (the holomorphy of the Laplace integral with its derivatives) … and §13.6a (Darboux's method in the meromorphic case)") and the other open pull request that changes this roadmap; nothing in it is contradicted by this folder at the head. Every file the pull request changes lies in a roadmap folder it owns.

Overlap check: read SpecialFunctionsParabolicCylinder, SpecialFunctionsAiry, SpecialFunctionsBessel, SpecialFunctionsGamma (main) and TurningPointsAndUniformAiryExpansions (open), all consumers of this roadmap, and searched every roadmap on main and at the open heads for the two new objects; nothing shared. AnalyticCombinatoricsSingularityAnalysis (main) names Flajolet–Sedgewick Theorem IV.10 only to say it does not restate it; ArithmeticDirichletSeriesPartII §0.1 owns the predicate `HasLaplace` and has no section on the holomorphy of the transform. The other open pull request changing this roadmap merges cleanly with this head.

Source independence: changed passages only; 5 passages (the two locator lines, the added route sentences of 4.1a, the boundary sentence, the new Mathlib contract bullet) compared with 2 sources (dlmf114, flajoletSedgewick2009), none shared; largest share DLMF Chapter 2, as in the previous review; arrangement not compared, since no layer is added, removed or reordered. Widder (1941) could not be read.

Research link: Watson's lemma, Laplace's method and Darboux's method (Olver 1974; Wong 1989; DLMF Chapter 2) are the methods the special-function roadmaps consume; 4.1a (Widder 1941) and 13.6a (Flajolet–Sedgewick 2009, Theorem IV.10) are used by PositivityOfDirichletSeriesWithKernels 6.1 and 6.6. Rests on the README's references and consumers and on flajoletSedgewick2009.

## Not verifiable

- Widder (1941), Chapter II, cited by 4.1a and scope item 4: no legal copy was found. The statement was checked by computation, against DLMF §1.14(iii) and against the Tau Ceti proof at the pin.

## Source issues

- none

## For the human reviewers

- none

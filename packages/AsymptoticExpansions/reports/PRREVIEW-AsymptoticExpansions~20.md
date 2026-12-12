# Review of AsymptoticExpansions (pull request #3027 at 61d121e)

**Verdict:** needs changes

**Summary.** An incremental re-review: the folder has not changed since `a918dfc`, so the one finding of the previous review stands as it was. The pinned Tau Ceti proves 4.1a (holomorphy of the Laplace integral, the formula for its derivatives, the conjugation symmetry) in full and for Banach-valued kernels, while the README still plans 4.1a as a target that extends a bounded case of the library. There are no small corrections and no format notes, and nothing is left for a human to decide.

## R01 (P2) — The pinned Tau Ceti already proves 4.1a, which the README plans as a target and describes as an extension of the library's bounded case

An implementer who reads 4.1a (line 399), its route, the Layer 4 dependency line (line 534, "the bounded case that 4.1a extends") and the Tau Ceti contract (line 1652, "They cover bounded kernels; 4.1a proves the holomorphy for kernels `q` …") would prove again a theorem the library has. 4.1a is a section this pull request adds, so it is not a record of earlier work of the roadmap: what the pin already proves is cited, not planned.

At the pinned Tau Ceti, `TauCeti/Analysis/LaplaceTransform/Basic.lean` has, for `f : ℝ → E` with `E` a complex Banach space: `TauCeti.HasLaplace.integrableOn_of_re_le` (absolute convergence at `s₀` gives it for `Re s ≥ Re s₀`), `TauCeti.differentiableOn_of_hasLaplace_re_gt` (a function representing the transform on `Re s > a` is holomorphic there), `TauCeti.hasLaplace_neg_pow_smul_iteratedDeriv` (near `s`, `u ↦ (−u)^n • f u` has a convergent transform at `s`, equal to `iteratedDeriv n F s`) and `TauCeti.integral_laplace_conj` (conjugating kernel and parameter conjugates the integral). With the hypothesis of 4.1a written as integrability of `cexp (-(σ : ℂ) * t) • q t` on `Ioi 0` for every real `σ > c`, each claim of 4.1a is one application; this elaborates against the pin of this head, with no error and no `sorry`:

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

- Which statement of Widder (1941), Chapter II, does 4.1a cite, and on which page? No legal copy of the book could be read, so the chapter locator was not compared with the text.

## Previous findings

- R01 — not repaired: the folder is unchanged; 4.1a still reads "This extends Tau Ceti's `TauCeti.differentiableOn_integral_mul_cexp_neg_mul` from bounded measurable kernels on `Re z > 0` to every kernel `q` as above. Route: induction on `k` …". Written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.1a against Tau Ceti at the pin of this head | `q` with `e^{−σt}q` integrable for `σ > c`; probe of the four declarations, elaborated again | exit 0, no error, no `sorry`: `HasLaplace` on `Re z > c`, `DifferentiableOn`, `HasLaplace ((−u)^k • q) z (iteratedDeriv k Q z)`; conjugation signature as quoted | the library proves all three claims | R01 |
| 4.1a, library sign against the README's | `q = 1`, `c = 0`, `z = 2`, `k = 1, 2` | `∫(−t)^k e^{−2t} dt = −1/4, 1/4`; `(−1)^k k! 2^{−k−1} = −1/4, 1/4`; `d^k/dz^k (1/z)` at 2 the same | library's `(−u)^k` is the README's `(−1)^k t^k` | none |

The rows for untouched statements stand as in the previous review, of `a918dfc`.

No section changed, so no changed section cites another roadmap and there is no table of supplier citations.

- Change since the previous review: 0 lines in the folder; the pins of Mathlib and Tau Ceti are those of the previous review (the manifest is unchanged between the two heads). The seeded sample falls in no changed passage.
- Library declarations opened at the pin: 4, in `TauCeti/Analysis/LaplaceTransform/Basic.lean` (`HasLaplace.integrableOn_of_re_le`, `differentiableOn_of_hasLaplace_re_gt`, `hasLaplace_neg_pow_smul_iteratedDeriv`, `integral_laplace_conj`), each read with its statement.
- Record: against the merge base the head adds 4.1a and 13.6a (118 insertions, 15 deletions in the README) and removes no layer, item, id or heading; `Suggested.lean` is unchanged.
- Automatic checks: all passed. Dependency check output: `depcheck: 37 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AsymptoticExpansions/Suggested.lean` exits 0 with 39 `sorry` warnings and nothing else.
- Pull request text: the description names both additions (PositivityOfDirichletSeriesWithKernels "gains a supplier contract with AsymptoticExpansions, for two sections added there: §4.1a … ") and lists the other open pull request that changes this roadmap; nothing in it is contradicted by this folder at the head. Every file the pull request changes lies in a roadmap folder it owns (README, `Suggested.lean`, and `metadata.toml` of its two new roadmaps).
- Overlaps: the two other open pull requests that change this roadmap merge cleanly with this head; no id cited here is dropped by an open pull request, and this pull request drops none.

Overlap check: read SpecialFunctionsParabolicCylinder, SpecialFunctionsAiry, SpecialFunctionsBessel, SpecialFunctionsGamma (main) and TurningPointsAndUniformAiryExpansions (open), as in the previous review; nothing shared. The folder is unchanged, so no new object was searched.

Source independence: changed passages only; none changed, so 0 passages compared with 0 sources; largest share DLMF Chapter 2, as in the previous reviews; arrangement not compared, since no layer is added, removed or reordered. Widder (1941) could not be read.

Research link: Watson's lemma, Laplace's method and Darboux's method (Olver 1974; Wong 1989; DLMF Chapter 2) are the methods the special-function roadmaps consume; 4.1a (Widder 1941) and 13.6a (Flajolet–Sedgewick 2009, Theorem IV.10) are used by PositivityOfDirichletSeriesWithKernels 6.1 and 6.6. Rests on the README's references and consumers and on flajoletSedgewick2009.

## Not verifiable

- Widder (1941), Chapter II, cited by 4.1a and scope item 4: no legal copy was found. The statement was checked by computation and against the Tau Ceti proof at the pin.

## Source issues

- none

## For the human reviewers

- none

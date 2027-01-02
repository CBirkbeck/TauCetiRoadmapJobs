# Review of GaussianFreeFieldSLE4Coupling (pull request #10939 at ab03595)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair introduces no new problem. The time-zero comparison `start` now takes any two square-integrable disk densities, the generality of §1.2 and of its neighbours `form_bounds` and `transported`. There are no small corrections and two format notes, both carried over and not blocking. One question stays with the human reviewers: the comparison with Bonanno's two Lean declarations.

## N01 — The README uses TeX delimiters and commands throughout.

In lines 5–6 and displays such as lines 55–65, use Unicode or code spans and indented formulas.

## N02 — The prototype imports two other roadmaps.

Lines 4–5 of `Suggested.lean` import the SLE and GFF prototypes. Use library imports only and name any headlines that depend on unavailable supplier carriers in the module note, keeping their full statements in the README.

## Previous findings

- R01 — repaired: `start` now binds `f k : ℂ → ℝ` with two `MemLp … 2 (volume.restrict disk)` hypotheses and passes `fun u => ∫ z in disk, f z * u z` to `dualCov` (`Suggested.lean`, lines 92–97).

## Verified sound

| statement | instances tried | values on the two sides | result | change |
|---|---|---|---|---|
| 1.2 start, covariance | W = 0, f = k = 1; potential π(1 − r²)/2 | Q₀(1,1) = (π/2)(π − π/2) = π²/4; dual norm (2π)⁻¹∫π²r² = π²/4; binder now admits 1 | agree | — |
| 1.2 start, mean | W₀ = 0, g₀ = id, cayley maps disk into ℍ | height₀(z) = π/2 − arg c(z) on the disk, the integrand of `initial`; f = 1 gives 0 by reflection | agree | — |
| 1.2 start, test densities | f, k tests; supports inside disk | ∫ over disk of f·u equals supplier's `density` ∫ over ℂ; old statement is the special case | agree | — |
| 1.2 start, junk values | f, k in L², functional L_f ± L_k | Poincaré bound gives `dualSq` < ∞, so `toReal` loses nothing; f(z)k(w)G₀ absolutely integrable, iterated = double integral | agree | — |
| 1.2 start, hypothesis hw | W₀ = a ≠ 0, z = 0 | height π/2 − arg(i − a) ≠ 0 = initial integrand at 0; kernel is translation invariant, so only the mean needs hw | needed | — |

The rows for the untouched statements stand as in the previous review, of `09c5861`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | PlanarGaussianFreeField §1.1 | yes | yes | L² densities give bounded charges on bounded D; `dualCov` by polarization of the finite part |
| 1.2 | PlanarGaussianFreeField §1.2 | yes | yes | mutual Green energy equals `dualCov` for L² densities, with absolute integrability |
| 1.2 | PlanarGaussianFreeField §2.3 | yes | yes | used by the untouched `transported`; heading present on main |
| 1.2 | PlanarGaussianFreeField §3.2 | yes | yes | used by the untouched `transported`; heading present on main |

- Source locators: none reopened; the diff changes one Lean signature and no README sentence or locator. The sampled section 1.2 is the changed one, and its statement is derived from the two supplier sections read above.
- Library and supplier declarations opened: `energy`, `dualSq`, `dualCov`, `density`, `Test` in TauCetiRoadmap/PlanarGaussianFreeField/Suggested.lean.
- 4 cross-roadmap citations of §1.2 resolved on main.
- Direct elaboration of `Suggested.lean` succeeded with 16 admission warnings only. `#check @start` shows both `MemLp` hypotheses and no dropped binder. `start` does not close by `rfl`, `simp`, `simp` with the definitions unfolded, or `constructor <;> rfl`. The constant-density instance `start W hw (fun _ => 1) (fun _ => 1) (memLp_const 1) (memLp_const 1)` elaborates.
- Automatic checks: the targeted build, the dependency check, the section check and the supplier-gap check passed; the two form checks that failed are N01 and N02. No change outside the folder; no fingerprint transition; `core = true` present.
- Pull request text: title and description read against this head; nothing contradicted (16 admitted targets, one open supplier, three suppliers on main).
- Filed text: none found.

```text
depcheck: 160 roadmaps, 1121 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ChordalSLEInteriorPoint (#10935 at cca067b)
sections: 0 finding(s) against c11bd46dc781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read ChordalSchrammLoewnerEvolution (flow, law, trace), ChordalSLEInteriorPoint (one-mark angle, survival and passage), PlanarGaussianFreeField (charges, basis, reconstruction); nothing shared. This roadmap owns the slit integrals and joint law; the change adds no object.

Source independence: changed passages only; 1 passage (the docstring of `start`) compared with 1 source, SS, none shared. SS keeps the largest share, 15 of 17 locators, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again. The two Bonanno files were unavailable.

Research link: Schramm and Sheffield (2013), Lemma 2.7 and the proof of Theorem 1.3 in §5 of SS v1, use the coupling to identify the GFF zero contour and study recovery. The first disk calculations use Tau Ceti’s Cayley bijections and planar kernel with the SLE flow.

Scope: mainstream mathematics — Probability, GFF level lines. Schramm and Sheffield, Probability Theory and Related Fields 157 (2013), 47–80, verified on [Springer’s first page](https://link.springer.com/content/pdf/10.1007/s00440-012-0449-9.pdf). Neither author nor comparison author Leonardo Bonanno (leobon12) matches igor-kortchemski.

## Filed text

Filed text: none found.

## Not verifiable

- The sources service could not classify the two GitHub file URLs at README lines 468–469 (previous review); the support restriction in Bonanno’s comparison and its Lean wording remain unchecked.

## Source issues

- none

## For the human reviewers

- Can you verify the support restriction and any reuse against Leonardo Bonanno’s two declarations at revision bd7b80b, linked at README lines 468–469? The repository comparison was inaccessible through the sources service.

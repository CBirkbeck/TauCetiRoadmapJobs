# Review of SpatialLinearPredictionAndLikelihood (pull request #3386 at 3486fb3)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 72 lines changed since `1c27b8a`, and nothing in them is false. The change repairs the previous format note (the list of pinned library declarations is trimmed and sorted) and, beyond what was asked, corrects the lower eigenvalue bound of the two Mardia–Marshall statements: the constant `m` was read as a natural number at the earlier head (so the hypothesis demanded eigenvalues at least 1) and is now real, as the README says. There are no small corrections and no format notes. As before, none of the eight cited works could be read legally; that, the hypotheses of 7.1 that the roadmap strengthened itself, and the reuse of the author's own formalization are left to the human reviewers.

## Previous findings

The previous report had no finding (R) and no small correction; its one format note is accounted for here.

- N01 — repaired: the `#check` block of `Suggested.lean` (lines 97–138) now has 39 pins in two groups, "Lemmas the proof routes use" and "Definitions the README names in code font"; `Metric.ball`, `ContDiffOn`, `Matrix.PosDef`, `HasLaw` and six others are gone.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.1 `mardia_marshall`, hypothesis (i) (`h₁`, line 900) | `Vₙ(θ') = θ'·I`, `θ = ½`; elaborated type at both heads | at `1c27b8a`: `∃ m > (0 : ℕ)`, needs `(θ' − m)I ⪰ 0` with `m ≥ 1`, false at `θ' = ½`; now `∃ m > (0 : ℝ)`, `m = ¼` works | holds; agrees with README "constants `m > 0`" (line 866) | repaired by the author at this head |
| 7.1 `mardia_marshall_lattice`, hypothesis (i) (`h₁`, line 937) | `c θ' h = θ'·1[h = 0]`, `θ = ½`; elaborated type at both heads | at `1c27b8a`: `m : ℕ`, `m ≥ 1`, excludes `θ' = ½`; now `m : ℝ`, `m = ¼` works | holds | repaired by the author at this head |
| Other numeric literals of the 79 declarations | all elaborated types printed with literal types shown | every `ℕ` literal is an exponent, a `Fin` size, a degree bound, `2 ≤ n` or the order `k ≤ 3`; no other bound variable defaults to `ℕ` | holds | none |
| Supplier contract "From Mathlib" (README lines 1073–1093) against the pins of the Lean file | each name kept in code font; each name moved to prose | all 18 definition pins occur in code font in the README (for instance `Matrix.inv` at lines 112, 189, 413); `Metric.ball`, `ContDiffOn`, `IsBigO`, `HasLaw`, `IndepFun`, `charpoly`: 0 occurrences in code font | consistent | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `1c27b8a`.

- Source locators checked against the text: 0 (none of the sampled targets lies in a changed passage, and no cited work could be read legally in the previous two rounds; not fetched again).
- Library declarations opened at the pins: the 39 pinned by `#check` all resolve (Mathlib 1b1ccf4, Tau Ceti 2fd255d); the elaboration prints each.
- Cross-roadmap citations resolved: none changed; the resolver reports no citation found nowhere. The three names it lists as found nowhere (`IsBLUP.error_contrast`, `IsBestAffinePredictor.affineMSE_le_comp`, `IsBestAffinePredictor.variance_eq_add`) are this roadmap's own theorems, declared in `Suggested.lean`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SpatialLinearPredictionAndLikelihood/Suggested.lean` gives 51 `sorry` warnings and nothing else. Elaborated types of all 79 declarations printed again with `#check @name`; only the two rows above differ from `1c27b8a`.
- One-tactic probe on the two changed theorems (`simp`, `rfl`, `infer_instance`, `simp_all`, `intros; simp_all`): neither closes.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`. No change outside the roadmap folder.
- Automatic checks: all pass but one, set aside below.
- Pull request text against this head: 51 headlines, 51 `sorry`, the seven Tau Ceti modules, the pins and the supplier list all agree; the description says nothing about the pin list or the type of `m`, and need not.

Overlap check: no layer, section or supplier changed, so the result of the previous review stands: read SecondOrderRandomFields, GaussianLinearModels, MathematicalStatisticsSemiparametric, GaussianMarkovRandomFieldsAndTheSPDELink, StationaryTimeSeriesAndLinearPrediction, MathematicalStatisticsAsymptotic there; kriging, likelihood and variogram estimation are owned here, the Yule–Walker form by StationaryTimeSeriesAndLinearPrediction, kernel-interpolation solvability and the native-space minimal norm by ScatteredDataKernelInterpolation with two stated variants kept here; nothing else shared. The overlap listing at this head shows no pull request changing this roadmap and no cited id dropped.

Source independence: changed passages only: 2 passages compared (the Mathlib contract list and the comments of the pin block), which cite no source and are lists of library names; 0 sources read, since no text could be read; largest share Stein 1999 and Gaetan–Guyon 2010, 16 of about 70 locators each; contents not compared (no layer added, removed or reordered).

Research link: Layers 1, 2 and 5 are the prerequisites of prediction under a misspecified covariance and fixed-domain asymptotics (Stein, 1999), and Layer 7 states the increasing-domain asymptotics of Gaussian maximum likelihood of Mardia and Marshall (1984); rests on the README's summary and its Downstream consumers section.

## Not verifiable

- Mardia–Marshall (1984), Theorems 1–3, pp. 138–140, and the three gaps the README finds in its proof (7.1): paywalled publisher; not readable legally.
- Stein (1999), §§1.2, 1.3, 1.5, pp. 2–9 (1.1, 1.2, 1.3, 2.1, 2.2, 2.4, 2.5, 4.2): paywalled publisher.
- Gaetan–Guyon (2010), Propositions 1.9, 1.10, 5.1, Theorem 5.2, Corollary 5.1 (1.1, 2.1, 2.2, 2.4, 5.1, 6.1, 7.1): paywalled publisher.
- Diggle–Ribeiro (2007), Theorems 6.1, 6.2, §§4.1–4.2, 5.4.3, 5.4.5 (1.3, 5.1, 5.2, 6.2): paywalled publisher.
- Cressie (1993), §3.2 and (2.4.1)–(2.4.3) (3.1, 6.1); Chilès–Delfiner (2012), §§3.2–3.4, 5.3 (1.1, 2.2, 2.3, 3.1, 3.2, 3.3, 4.1); van Lieshout (2019), Theorems 2.2–2.4, §2.10 (1.1, 1.3, 2.4, 2.6); Handbook of Spatial Statistics (2010), ch. 6, p. 82 (2.5): not readable legally.
- The truth of `mardia_marshall` and `mardia_marshall_lattice` beyond the degenerate cases and the orders of magnitude of the route: no source states them in this form.

Automatic checks set aside as false positives: the section comment over the block of `#check` lines that pin library declarations was reported as a header with no declaration under it; the `#check` lines are its content.

## Source issues

- none

## For the human reviewers

- **Not tested.** No cited source could be read legally (seven books and one Biometrika paper). Stein 1999 and Gaetan–Guyon 2010 have the largest share (16 of about 70 locators each); wording and arrangement were compared with neither.
- **Scope.** `mardia_marshall` and `mardia_marshall_lattice` (`Suggested.lean` lines 894, 926) carry hypotheses the roadmap strengthened itself (README lines 865–886); no refereed source states the theorem in this form, and the three gaps attributed to the published proof were not checked.
- **Licence.** Names and statements of `Suggested.lean` (for example `affineMSE`, `IsBLUP`, `isBLUP_iff`, `remlLogLik_iid_lt`, `matheronMatrix_properties`, `latticeBox`) agree with `MSSS/Geostatistics/` of `github.com/bjbraams/lean-MSSS` at 6826ba2 (Apache-2.0, by the pull request's author; README section "Prior formalization").
- **Licence.** The roadmap has no source manifest; all eight references are commercial publications cited by locator only.

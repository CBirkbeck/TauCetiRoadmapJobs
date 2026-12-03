# Review of SingularPerturbationOfODEs (pull request #3490 at 9a78c40)

**Verdict:** accepted

**Summary.** Accepted: the one change since the previous review removes the scope sentence that named Tau Ceti material absent from the pinned commit, which settles the only remark of that review, and the sentence that remains is true at the pin. There is no finding, no small correction and no format note. As before, none of the seven cited books could be read legally, so no locator was compared with its text; that, and one claim about Verhulst's book, are left to the human reviewers.

## Previous findings

- The previous report had no finding (R); its one small correction is accounted for here.
- C01 — repaired: "Formalized in Tau Ceti and not restated: global solutions of Lipschitz systems, the Dyson series propagator, Grönwall's inequality, and the Lyapunov–Perron construction … (`TauCeti/Analysis/ODE/`), all at the pinned commit." (README lines 814–817). The four files exist at the pin; no other passage of the README or of `Suggested.lean` refers to the removed sentence.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Scope sentence on Tau Ceti (changed) | pinned `TauCeti/Analysis/ODE/` at `2fd255d` | `GlobalSolution.lean:207, 229`; `DysonSeries.lean:165, 335`; `Gronwall.lean:59`; `LyapunovPerron/Basic.lean` present; all four imported and elaborated | true at the pin | none |
| 1.2 `norm_exp_add_le` (cites the Grönwall lemma the changed sentence names) | `F = ℝ`, `A = −1`, `C = γ = 1`, `s = 2`; `D = 0.5`, `D = −0.5` | `D = 0.5`: both sides `e^{−1} = 0.36788` (sharp); `D = −0.5`: `e^{−3} = 0.04979 ≤ 0.36788`; `K = C‖D‖ ≥ 0` as `Gronwall.lean:60` requires (`C ≥ 0` from `s = 0`) | sound | none |
| Pull-request text against the head | description's last Tau Ceti paragraph | says the post-pin work is "not named in the README": README has no `BoundaryValue`, `SecondOrder`, Green or scalar-comparison mention; 26 `sorry` warnings match "26 `sorry`" | consistent | none |

The rows for all untouched statements stand as in the previous review, of `0b1bf33`.

- Source locators checked against the text: 0 (the change touches no locator; no cited text is legally readable, see below).
- Library declarations opened at the pin (Tau Ceti `2fd255d`): `TauCeti.le_mul_exp_of_le_add_mul_integral` (`TauCeti/Analysis/ODE/Gronwall.lean:59`), `dysonSeriesLeft` and `hasDerivAt_dysonSeriesLeft_apply` (`DysonSeries.lean:165, 335`), `ODE.globalSolution` and `ODE.hasDerivAt_globalSolution` (`GlobalSolution.lean:207, 229`); directory listing of `TauCeti/Analysis/ODE/` and `LyapunovPerron/`.
- Cross-roadmap citations: none added or changed; the change touches no supplier line.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged since `0b1bf33`): exit 0, 26 `sorry` warnings, nothing else.
- Automatic checks: all pass but one form check, set aside below. No change outside the folder; no `set_option`; no sorried data.
- Overlap check: read LyapunovStabilityOfODEs, PeriodicAveragingForODEs, ExponentialIntegrators (main), PlanarOrientationDynamics, EvolutionaryGameTheory (open) in the previous review; the change adds no object, and the overlap lists are unchanged; nothing shared.

Source independence: changed passages only: 1 passage (the scope sentence, the roadmap's own bookkeeping, no source behind it) compared with 0 sources; largest share O'Malley 1991, roughly a quarter of about 70 locators; contents not compared (no layer added, removed or reordered; table of contents unread).

Research link: Layer 3 is the attracting case of Fenichel's theorem used in geometric singular perturbation theory (Kuehn 2015); §4.5 gives the Kellogg–Tsan bounds and S-decomposition behind layer-adapted meshes (Roos–Stynes–Tobiska 2008). Rests on the README's source list and Downstream consumers; the books were not read.

## Not verifiable

- Verhulst 2005, O'Malley 1991, Shchepakina–Sobolev–Mortell 2014, Kuehn 2015, Roos–Stynes–Tobiska 2008, Holmes 2013, Lagerstrom 1988: Springer, paywalled; the locators of the sampled targets (1.1–1.3, 2.1–2.4, 3.1, 3.2, 3.4, 3.5, 4.1–4.3, 4.5) remain unchecked, as in the previous review.
- The Tau Ceti files after the pin that the pull request's description names (`ScalarComparison.lean`, `GreenIntegral.lean`, `SecondOrder.lean`, `BoundaryValue.lean`) are outside the pinned commit and were not read; the README no longer mentions them.

Automatic checks set aside as false positives: the section comment "Route tools from Tau Ceti and Mathlib" at the end of `Suggested.lean` was reported as having no declaration under it; it holds 18 `#check` lines that pin library declarations, which is the permitted use.

## Source issues

- none

## For the human reviewers

- **Not tested.** All seven sources are Springer books; each DOI resolves only to a paywalled page. No locator, wording or table of contents was compared with a text; O'Malley 1991 has the largest share of citations.
- **Licence.** The README's "Prior formalization" section names the author's own repository lean-CKMA (Apache 2.0, commit f2c08ab) as provenance and says none of the material is formalized there; the repository was not opened.
- **Source claim.** §2.3 (README lines 266–269 and 276–279) says the normalization printed in Verhulst 2005, p. 104, gives slow layer terms that do not decay; this statement about the book could not be checked against it.

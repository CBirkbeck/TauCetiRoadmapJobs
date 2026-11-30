# Review of SubadditiveAndMultiplicativeErgodicTheorems (pull request #2973 at 191f801)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 30 lines changed since `1627c1f` finds the changed passages correct. The new locator sentence for Furstenberg's formula in 6.3 was read against the authors' draft of Benoist–Quint: Thm 4.28(a) gives the formula for every stationary measure when `Γ_μ` is irreducible and `log N(g)` is integrable, which is what the README now says and which covers the strongly irreducible case stated. The new links to HyperbolicDynamicsAndThermodynamicFormalism point at a roadmap on main whose scope excludes what the README says it excludes. No finding, no small correction and no format note. Viana's book and the printed page numbers could not be read; that is left to the human reviewers.

## Previous findings

The previous review, of `1627c1f`, had no finding (R), no small correction (C) and no format note (N) open. Its one question (whether Viana's Thm 6.8 gives the formula of 6.3 for every stationary measure or as a maximum) is answered in the text of 6.3: the README now attributes the form for every stationary measure to Thm 6.8, the maximum to Prop 6.7, and adds Benoist–Quint, Thm 4.28(a), which was confirmed in the authors' draft. The attribution to Viana's two statements remains unread (Not verifiable).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.3 Furstenberg's formula, `λ_0 = ∫∫ log(‖gv‖/‖v‖) dν dη` for every stationary `η`, strongly irreducible `ν` (locator sentence changed) | `ν = ½δ_J + ½δ_{diag(2,1/2)}`, `J` the quarter turn (irreducible, not strongly); `η = ½(δ_{e₁} + δ_{e₂})` | `η` is stationary (both maps permute or fix the axes); integral `= ½·0 + ½·½(log 2 + log ½) = 0`; `λ_0 = 0` by Check 6.3 | equal, as the source's Thm 4.28(a) gives under irreducibility alone; strong irreducibility implies irreducibility (one-element family) | none |
| New sentence "without strong irreducibility … only as the maximum over stationary `η`" | `ν = ½δ_{diag(2,1/2)} + ½δ_{diag(1/3,3)}` of Check 6.1 (reducible); `η = δ_{e₁}`, `δ_{e₂}` | integrals `½ log 2 − ½ log 3 = −0.2027` and `½ log 3 − ½ log 2 = +0.2027`; `λ_0 = 0.2027` | formula fails for `δ_{e₁}`, the maximum equals `λ_0`: the sentence is true and the hypothesis is needed | none |
| "under the integrability of Layer 6" against the source's finite first moment | `N(g) = max(‖g‖, ‖g⁻¹‖) ≥ 1` | `log N ≤ log⁺‖g‖ + log⁺‖g⁻¹‖ ≤ 2 log N` | the two integrability conditions agree | none |
| Projective space carries a topology but no σ-algebra in Mathlib (sentence re-flowed) | pinned Mathlib | `Projectivization.instTopologicalSpace` at `Mathlib/Topology/Algebra/Projectivization.lean` line 44; no `MeasurableSpace` instance on `Projectivization` in Mathlib or Tau Ceti | as stated | none |

The diff changes no theorem statement and no Lean declaration; the rows for the untouched statements stand as in the previous review, of `1627c1f`.

- Source locators checked against the text: 1 new, Benoist–Quint Thm 4.28(a) in the authors' draft on Benoist's page (statement at lines 3013–3025, first-moment definition at lines 2953–2963, the remark that the stationary measure need not be unique at lines 3047–3048). The draft's pages (78–79) are not the printed page 67, which was not checked. Thm 4.28 stands in the source's §4.6; the References line lists it before "§4.7", so nothing is misplaced.
- Library declarations opened at the pin: `Projectivization.instTopologicalSpace` (`Mathlib/Topology/Algebra/Projectivization.lean`, line 44).
- Cross-roadmap citations resolved: the new link target, HyperbolicDynamicsAndThermodynamicFormalism, is on main; its scope paragraph (README line 942) excludes nonuniform hyperbolicity, Pesin theory and Lyapunov exponents, as the three linked sentences say. It is named as a neighbour, not a supplier. No citation is found nowhere (the three Lean names the resolver lists are this roadmap's own declarations in `Suggested.lean`); no open pull request drops a cited id.
- Dependency check with the candidate merge order: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: 33 `sorry` warnings, no error; the file is unchanged since `1627c1f`, so the one-tactic probe and the signature comparison of the earlier reviews stand.
- Automatic checks: all pass except the one on pull-request numbers in the README (set aside below) and a note that the default merge order does not list the roadmap yet (it is placed after its last supplier; not a defect).
- Pull request text against the head: title and description still accurate (new roadmap; suppliers ProbabilisticAndMetricNumberTheory §4.1 and EigenvalueAndSingularValueInequalities §2.4 on main; 52 declarations, 33 `sorry`; "HyperbolicDynamicsAndThermodynamicFormalism (main, linked) … its README l. 942" now matches the head, which links it, and line 942 of that README). The change adds no supplier, section or declaration that the description would have to state.

Overlap check: read ClassicalErgodicTheory, BernoulliPercolation, MartingaleCentralLimitTheorem (main, by vocabulary), BranchingProcessesAndRandomGraphs, RandomTelegraphProcess, KestenStigumAndCriticalBranching (open, by vocabulary; none names Kingman's theorem, Lyapunov exponents or Furstenberg's theorem); nothing shared. Birkhoff's theorem: owner ProbabilisticAndMetricNumberTheory §4.1; exterior-power norm formula: owner EigenvalueAndSingularValueInequalities §2.4; critical probability: owner BernoulliPercolation §1.3, not consumed. The third list (results and headings) is empty. The diff adds no object.

Source independence: changed passages only; 1 passage compared with 1 source (Benoist–Quint, authors' draft, lines 3013–3048), none shared beyond the names of the objects; largest share Viana 2014, 24 of 66 locators; contents not compared with Viana 2014 (table of contents not read; the diff adds, removes and reorders no layer).

Research link: Layers 4–6 state the Furstenberg–Kesten, Oseledets and Furstenberg theorems on which Pesin theory, one-dimensional Anderson localisation and the limit theorems of Benoist–Quint (2016) build; Layer 7 underlies the shape theorem of first-passage percolation. Rests on the README's Downstream consumers and Beyond sections.

## Not verifiable

- Viana 2014, Thm 6.8, p. 102, and Prop 6.7, p. 101 (both in the changed sentence of 6.3): no legal copy was read, so the attribution of "every stationary measure" to the theorem and "maximum" to the proposition is unverified. Both mathematical statements are true (first two rows of the table), and the first is supported by Benoist–Quint, Thm 4.28(a).
- Benoist–Quint 2016, printed edition: paywalled, recorded as uncertified. Thm 4.28(a) was confirmed in the authors' draft; the printed page 67 was not.
- Kallenberg 2021: paywalled, recorded as uncertified; locators for 2.2–2.5 unverified.
- Viana–Oliveira 2016, Durrett 2019, Barreira 2017: no legal copy was read in this or the earlier rounds; the sampled locators into these books are unverified (the diff touches none of them).
- The author's repository lean-CKMA at commit `f4bd822`, named in "Prior formalization": not opened.

Automatic checks set aside as false positives: the rule against pull-request numbers in the README flags line 819, where two Mathlib pull-request numbers stand in a parenthesis of "Prior formalization" to identify prior work in another project; they are not references to this project's process.

## Source issues

- none

## For the human reviewers

- **Not tested.** Viana 2014 has the largest share of locators (24 of 66); neither its text nor its table of contents could be read, so wording and arrangement were not compared with it or with Kallenberg, Viana–Oliveira, Durrett and Barreira.
- **Licence.** The README's "Prior formalization" names the author's own repository lean-CKMA (Apache 2.0, commit `f4bd822`) as proving Kingman's `L¹` form; `Suggested.lean` was not compared with that repository.
- **Licence.** Benoist–Quint was checked in the draft on Benoist's own page, not the Springer edition the README cites; statement numbers agree, printed pages were not compared.
- **Scope.** All six sources are published monographs or textbooks (Cambridge, Springer, Birkhäuser); the README names Pesin theory and Anderson localisation as consumers.

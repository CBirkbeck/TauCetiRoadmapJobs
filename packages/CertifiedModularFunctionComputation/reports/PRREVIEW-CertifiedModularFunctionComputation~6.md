# Review of CertifiedModularFunctionComputation (pull request #5005 at fc54bdf)

**Verdict:** accepted

**Summary.** Accepted: the 37 lines changed since the previous review repair its three format notes and introduce nothing false. The new Check of §4.3 (one colour at every weight gives the partition series, whose inverse identity the pinned Tau Ceti proves) was recomputed against the library and holds. There are no findings, no small corrections and no format notes; three points on scope and attribution remain for the human reviewers.

## Previous findings

The previous review (of `764641e`) had no finding and no small correction. Its format notes:

- N01 — repaired: §3.4 now reads "`P_(N_exp)(z)=Σ_(0≤m<N_exp) z^m/m!`" and "`r≥|I-Q_inv M_c|∞`"; no `P_N` or `QM_c` remains in the README.
- N02 — repaired: the `*Needs:*` line of §3.4 says "§3.1 only for the real-coordinate variant"; the module docstring says "planned in QSeriesPartitionsAndMockModularForms §§8.1, 8.4a and VectorValuedModularFunctions §§1.1, 2.1".
- N03 — repaired: §4.3 has the Check "With `b_m=1` at every positive weight, the native construction uses `f m l=Nat.multichoose 1 l=1` …" and its `*Needs:*` line and the sources section name the two native declarations with their file.

The description's generated list of open suppliers no longer includes FiniteLinearConstraintCertificates, so the point the previous report left to the human reviewers about that list is gone.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.3 Check, `b≡1` | `n=0..4`; `multichoose 1 l` | `genFun (fun _ _ => 1)` coefficients `1,1,2,3,5`; `partCountGenFun 1` gives `Σ_p 1^card` = same; times `1−X−X²+X⁵…`: `1,0,0,0,0` | holds | none |
| 4.3 Check, library claims | pinned Tau Ceti | `partCountGenFun a * formalQPochhammerTail a = 1` (`[CommRing R]`); `partCountGenFun a = (formalQPochhammerTail a).invOfUnit 1`; `constantCoeff = 1`; tail is `∏_(j≥1)(1−aX^j)` | as cited | none |
| 4.3 Lean statement against the Check | `b≡1`, `N=n=2`; `N=0` | `C·(1−X)(1−X²)=C·(1−X−X²+X³)`: degree 2 gives `2−1−1=0`; `N=n=0`: `C(0)=1` | consistent | none |
| 3.4 exponential enclosure (renamed symbols) | `z=0`, `N_exp=1`; `2R_exp=N_exp+1` | `P_(N_exp)=1`, `ε=0`; pin: `‖x‖/(n+1)≤1/2 ⇒` remainder `≤2‖x‖^n/n!` | holds | none |
| 3.4 residual bound `r≥|I-Q_inv M_c|∞` | `Q_inv=I, M_c=I, a=0` | `r=0`, `θ=r+qa=0<1`; `‖I−Q_inv M‖≤r+qa` | holds | none |

The rows for the untouched statements stand as in the previous review, of `764641e`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.4 | IntervalArithmeticAndVerifiedEnclosures §§1.1, 2.1–2.2, 4.1–4.2, 5.1 | yes, main | yes | endpoint rules, expressions, inclusion theorem, rounded evaluation, norm tests |
| 3.4 | FloatingPointArithmetic §§1.1, 2.1 | yes, main | yes | formats, rounding functions |
| 3.4 | CertifiedFourierApproximation §3.2 | yes, open head | yes | complex residual perturbation, `η=η₀+sa`, no `√2` |
| 3.4 | CertifiedFourierApproximation §3.1 | yes, open head | yes | realification with constants `√2`; the real-coordinate route of its §3.2 |
| 4.3 | QSeriesPartitionsAndMockModularForms §1.4 | yes, main | yes | formal q-Pochhammer products |
| 4.3 | QSeriesPartitionsAndMockModularForms §3.5 | yes, main | yes | `Nat.Partition.genFun (fun _ _ => 1)`, inverse of the tail at 1 |
| 4.3 | HabiroCyclotomicCompletions §1.1 | yes, main | yes | elementary q-calculus, coefficientwise stabilization |
| 4.3 | ClassicalArithmeticCompletion §2.31 | yes, main | yes | formal identities specialise on a disc |

- Source locators checked against the text: 0; the changed passages of §§3.4 and 4.3 (both in the seeded sample) add or alter no source locator.
- Library declarations opened at the pin: Tau Ceti `Nat.Partition.partCountGenFun`, `coeff_partCountGenFun`, `constantCoeff_partCountGenFun`, `partCountGenFun_mul_formalQPochhammerTail`, `partCountGenFun_eq_invOfUnit_formalQPochhammerTail` (`TauCeti/Combinatorics/Enumerative/Partition/WeightedGenFun.lean`), `formalQPochhammerTail` (`TauCeti/RingTheory/QCalculus/FormalProduct.lean`); Mathlib `Nat.Partition.genFun`, `coeff_genFun`, `hasProd_genFun`. The commit in the new link is the Tau Ceti pin.
- Cross-roadmap citations resolved: 8 rows above over 5 roadmaps (4 on main, 1 at its open head).
- Dependency check: `depcheck: 34 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder changes.
- Automatic checks: all passed. Elaboration: `sorry` on the two theorems is the only warning; the diff changes only the module docstring of `Suggested.lean`, no statement.
- The description was read against this head: it states the new ordinary-colour control and that FiniteLinearConstraintCertificates is downstream; no sentence contradicts the head.
- No layer was added, removed or reordered; the arrangement was not compared again.

Overlap check: read CertifiedFourierApproximation, QSeriesPartitionsAndMockModularForms, IntervalArithmeticAndVerifiedEnclosures in the sections the changed passages cite; the ordinary partition series and its inverse identity: owner QSeriesPartitionsAndMockModularForms §3.5 and the pinned Tau Ceti, cited here as a Check, not restated; nothing else shared by the change.

Source independence: changed passages only; 2 passages (the Check of §4.3, the docstring sentence) compared with 2 sources, none shared; largest share BMR2022, 2 of 2 numbered locators, unchanged; contents not compared again.

Research link: Layers 1–3 give proved error bounds for Hejhal's method as Berghaus–Monien–Radchenko (2022, §3.1) describe it for the modular group, where they call the practice non-rigorous; Magnusson–Raum (2022) is the algebraic alternative. Rests on the README's sources section and BMR2022 §3.

## Not verifiable

- Whether the published versions of the two arXiv papers keep the numbering read (arXiv 2207.13365 and 2202.06676): the published texts were not read; the change does not bear on it.

## Source issues

- none

## For the human reviewers

- **Scope.** The README's sources section says its inequalities are "not asserted as that paper's certified theorem": the bounds of Layers 1–3 are derived in the roadmap and stated in no refereed source it cites; both sources are arXiv preprints.
- **Scope.** The subject is error certificates for a numerical method (rational enclosures, rounding, centres; `README.md` §§3.4–3.5). The statements are inequalities, but the planning principles exclude computational algorithms and certificates; whether this falls inside is yours to decide.
- **Attribution.** The README ends (line 825) with "Scope and contributors: Jin-Cheng Guu; the original Sol 6.1-assisted roadmap …", and the description carries the same credit. Whether a README carries such a line is a project decision.

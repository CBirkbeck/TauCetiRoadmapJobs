# Review of StrongRenewalTheoremBelowOneHalf (pull request #6618 at 6576fe1)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 52 lines changed since `4299c99`; the previous review had no finding, and its two small corrections and three format notes are all applied correctly. The changed passages (the counterexample bullet of the Summary, the comparison of windows with RenewalTheoryInInfiniteMean §4.2, the half-open index set in the route of 4.1, the `*Needs:*` lines of 1.1, 5.1 and 5.2, the paragraph on prior formalization) were recomputed or read at their targets and are correct. No small correction and no format note; two facts are left for the human reviewers, as before.

## Previous findings

- The previous report had no finding (no R01). Its other remarks, at this head:
- C01 — repaired: "`ProbabilityTheory.iIndepFun.mgf_sum₀` (same file; a.e.-measurable summands), in 1.1"; the declaration is in `Mathlib/Probability/Moments/Basic.lean` at the pin, with `AEMeasurable` summands.
- C02 — repaired: 5.1 reads "*Needs:* StableLocalLimitTheorems §1.4", 5.2 "§§4.3, 5.1; …", and the Layer 5 Dependencies sentence agrees; the routes call nothing else (5.2 reaches §4.2 only through §4.3).
- N01 — repaired: "the bullet of its §3.2 on Caravenna–Doney, Theorem 1.4"; that bullet is in RenewalTheoryInInfiniteMean §3.2 on main and says what is attributed to it.
- N02 — repaired: the [CD] entry now says "page numbers are those of arXiv v3".
- N03 — repaired: the Conventions now compare `(x − h, x]` with the windows `[x, x + h]` of RenewalTheoryInInfiniteMean §4.2; the inclusions and the squeeze are correct (row below).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 4.1 route (d), index set | idealised `A(y) = √y`, `aₙ = n²`, `z = 100`, `κ₁ = 1/2`, `κ₂ = 1` | `κ₁ ≤ z/aₙ < κ₂` iff `100 < n² ≤ 200`: `n ∈ {11,…,14}`; `(A(100), A(200)] = (10, 14.14]`: the same; the closed form at `κ₂` would add `n = 10` | equality exact with the half-open set | none |
| 4.1 route (c), lower bound | indicator shrunk from `[κ₁, κ₂]` to `[κ₁, κ₂)` | a lower bound over a smaller set; (b) holds on all of `[κ₁, κ₂]`; count `≥ A(z/κ₁) − A(z/κ₂) − 1`, each term `≥ A(z/κ₂) κ₁/z` | holds | none |
| Conventions, windows `(x − h, x]` against `[x, x + h]` | both directions, `0 < η < h` | from this form: `liminf ≥ hc`, `limsup ≤ (h + η)c`; from §4.2's form: `liminf ≥ (h − η)c`, `limsup ≤ hc`; `c = sin(πα)/π`, `(x+u)F̄(x+u) ∼ xF̄(x)` | equivalent when all `h > 0` allowed | none |
| Summary, counterexample bullet against 6.3 and its Lean statement | `A F̄ → 1` | `C_h ζ(x)/(x A(x)) ∼ C_h ζ(x) F̄(x)/x`; `ζ` monotone, `→ ∞`; `¬ HasStrongRenewal F α h` for all `h > 0`; `α ∈ (0, 1/2)` | Summary equals 6.3 | none |
| Summary, "at `α = 1/2` … cannot be dropped" against 6.2 | condition `F̄(x)√x ≤ C F̄(s)√s` failing for `A` | 6.2 gives `F` with `A F̄ → 1` and failure for every renewal window, under local boundedness of `A` | consistent | none |
| 1.1 `*Needs:*`, `mgf_sum₀` | hypotheses at the pin | `iIndepFun X μ`, `∀ i, AEMeasurable (X i) μ`, conclusion `mgf (∑ i ∈ s, X i) μ t = ∏ i ∈ s, mgf (X i) μ t` | what the Chernoff step uses | none |
| 5.1 route against its `*Needs:*` | steps listed | Fubini (Check), `A` nondecreasing, Potter (§1.4, measurable `b₂(z)/z`, index `2α − 2 < −1`), `I₁⁺(δ; x+1) ≥ F((x−1, x])/2` | no use of §4.2 | none |
| Prior formalization, PaperLib sentence | the file at the repository's main branch | `ericksonRenewalConst α = (Γ(α)Γ(2−α))⁻¹`; integral of `c*/(y^α(y+1))` tends to `(1−α)⁻¹`; non-convergence theorem for `α ∈ (0,1)`; `HasRegularlyVaryingRightTail` defined | sentence true | none |

The rows for the untouched statements stand as in the previous review, of `4299c99`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (strong renewal theorem) | RenewalTheoryInInfiniteMean §4.1 | yes | yes | lattice form |
| Conventions (strong renewal theorem) | RenewalTheoryInInfiniteMean §4.2 | yes | yes | `x U([x, x + h]) F̄(x) → h sin(πα)/π` for every `h > 0`, nonlattice |
| 1.1 | InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.2 | yes | yes | unchanged items of a changed line |
| 4.1 | RenewalTheoryInInfiniteMean §1.2 | yes | yes | stable limit of the sums under a quantile norming, limit not a point mass |
| 4.1 | StableLocalLimitTheorems §§1.1, 2.1, 3.1 | yes | yes | maximal span `d`; lattice and nonlattice local limit theorems under (DA), giving the lower bound `c₁/aₙ` of the Route |
| 4.1 | StableLocalLimitTheorems §4.1 | yes | yes | `aₙ P(Sₙ ∈ [x, x + h]) ≤ C` for all `n`, `x`, lattice or not |
| 5.1 | StableLocalLimitTheorems §1.4 | yes | yes | Potter's bound for measurable regularly varying `U` |
| 5.2 | InfinitelyDivisibleLawsAndTriangularArrays §6.2 | yes | yes | Karamata |
| 5.2 | StableLocalLimitTheorems §1.4 | yes | yes | Potter's bound |
| Scope (Consumers) | RenewalTheoryInInfiniteMean §3.2 | yes | yes | the bullet on Theorem 1.4 |

Overlap check: read RenewalTheoryInInfiniteMean, StableLocalLimitTheorems, RandomWalksConditionedToStayPositive; nothing shared (as in the previous review; the change adds no object).

Dependency check output: `depcheck: 38 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Source independence: changed passages only; 6 passages (the Summary bullet, the Conventions sentence on windows, steps (c)–(d) of 4.1, the Consumers sentence, the prior-formalization sentences, the [CD] entry) compared with 1 source, none shared; largest share Caravenna–Doney, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Caravenna–Doney (2019) settle when the strong renewal theorem holds for `α ≤ 1/2`, open since Garsia–Lamperti (1962); the roadmap states their Theorems 1.1, 1.4, 1.5 and Propositions 1.6, 1.7, 1.11 for renewal processes. Rests on the source read (its abstract and §1.2) and the README Summary.

- Source locators checked against the text: none new (the change adds no locator; the [CD] entry's pages are those verified in the previous review).
- Library declarations opened at the pin: 2 (`ProbabilityTheory.iIndepFun.mgf_sum₀`, `ProbabilityTheory.iIndepFun.mgf_sum`, both `Mathlib/Probability/Moments/Basic.lean`).
- Cross-roadmap citations resolved on main: 7 (table above).
- Outside Lean repository read: google-deepmind/formal-papers, `PaperLib/Probability/Renewal/HeavyTail/Basic.lean` (4 declarations compared with the README's sentence).
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: 15 `sorry` warnings, nothing else; the file is unchanged since `4299c99`.
- Changes outside the folder against the base: none.
- Pull request text against this head: no sentence contradicted; it already names the bullet of RenewalTheoryInInfiniteMean §3.2 and the PaperLib non-convergence result.

## Not verifiable

- Nagaev (1979), Chi (2015), Doney (1997), Vatutin–Topchii (2014), Garsia–Lamperti (1962): not read, as in the previous review; the change does not touch what is cited from them.

## Source issues

- none

## For the human reviewers

- **Licence / reuse.** The README's "Prior formalization" paragraph names six public repositories for comparison. One file of google-deepmind/formal-papers was read in this review to check the changed sentence; the others were not opened, so agreement of a `Suggested.lean` statement with them was not tested.
- **Sources.** One source was read by the author and by the reviews (Caravenna–Doney, arXiv v3); the five other references are cited through it, and the two results taken from them (Nagaev's inequality, Chi's middle range) are proved in the README.

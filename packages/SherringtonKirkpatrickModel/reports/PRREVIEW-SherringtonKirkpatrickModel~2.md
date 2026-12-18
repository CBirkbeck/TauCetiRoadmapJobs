# Review of SherringtonKirkpatrickModel (pull request #6866 at df6effd)
**Verdict:** accepted

**Summary.** Accepted: the finding of the previous review is repaired, and so are its two small corrections and its format note; the changed passages introduce no new defect. The instance of 4.1 now has a real body over the new theorem `measurable_rankedPoints`, the value at `N = 6` in 2.7 is `1.139` with its method stated, and 4.4 and 4.5 now state the identities for all real levels `q`, as the Lean statement does, with a route that covers them. There is one format note, not blocking. The two books that carry the locators are paywalled and the author's own repository is named as a source of code: both are left to the human reviewers, as before.

## N01 — The article cited in 3.3 is not in the list of references

The sentence added to 3.3 cites Panchenko's article on the Dovbysh–Sudakov representation by title and arXiv number (README line 597), while `## References` lists the two books only. An entry there (Electronic Communications in Probability 15 (2010), 330–338; arXiv:0905.1524) would let a reader find it from the list.

## Previous findings

- R01 — repaired: `theorem measurable_rankedPoints : Measurable rankedPoints := sorry`, and the instance is `(Measure.isProbabilityMeasure_map_iff measurable_rankedPoints.aemeasurable).2 inferInstance`; 4.1 names the theorem. Elaborates; no `def` or `instance` has `sorry` as its body.
- C01 — repaired: 2.7 now reads "With the sum over the configurations exact and the average over the couplings by simulation, it is `1.139` at `N = 6` and `1.157` at `N = 10`." Recomputed: `1.1391 ± 0.0002`.
- C02 — repaired: 4.4 defines the law for "real numbers `q_0, …, q_r`", 4.5 states the identities "for all real numbers `q_0, …, q_r`", and the route reduces an arbitrary `q` to a strictly increasing one. The reduction is correct.
- N01 — repaired: the eight Tau Ceti declarations carry `TauCeti.Probability` or `MeasureTheory.Measure`, in the `*Needs:*` lines and under "From Tau Ceti"; each namespace agrees with the declaration's file at the pin.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 4.1 `measurable_rankedPoints` and the instance | elaboration; `measurability`, `fun_prop`, `simp [rankedPoints]` on a copy | none of the three closes the theorem; instance type `IsProbabilityMeasure (zetaPointsLaw ζ)` for every real `ζ`, body without `sorry` | holds; not padding | none |
| 2.7 second Check | `β = 0.4`, `h = 0`, `N = 6`: 32 configurations summed exactly, `2·10⁵` Gaussian samples | `N ν(R_{1,2}²) = 1.13909`, standard error `0.00015`; README `1.139`; limit `1/(1 − 0.16) = 1.190` | agrees | none |
| 4.4 definition for real `q`; third item | `r = 1` | `P(α¹ ∧ α² = 1) = 1 − ζ_0`, `P(= 0) = ζ_0`, independent of `q`; items 1–2 need `√(q_p − q_{p−1})`, so keep `0 ≤ q_0 ≤ ⋯ ≤ q_r ≤ 1` | consistent | none |
| 4.5 identities for every `q` | `r = 1`, `n = 2`, `f = ψ(R_{1,2})`, `ψ(q_1) = a`, `ψ(q_0) = b` arbitrary (so `q = (5, −2)` too); `W = 1 − ζ` | left: `a²W(1+W)/2 + ab·W(1−W) + b²(1−W)(2−W)/2`; right `½(Eψ)² + ½Eψ²`: the same three coefficients | holds for decreasing and unbounded `q` | none |
| 4.5 route, reduction by `φ` | test functions of the Lean definition | `f ∘ (φ entrywise)` and `ψ ∘ φ` are bounded, measurable, and `f ∘ φ` depends on the same off-diagonal entries; identity for `q'` at these is the identity for `q` | route sound | none |
| 3.3 added sentence | arXiv:0905.1524v1, Lemma 4 | the lemma asserts a unitary operator on all of `ℓ²`; weights on `e_{2i}` against `e_i` have equal arrays and no such operator | sentence true | none |
| "Related formal work" | tree of the repository at revision `95beb8e2dc` | all 7 directories and 14 files of `Panchenko/ParisiFormula` named exist; 6 files opened contain no `sorry`; `sk_abs_free_energy_sub_gaussian_le` has the bound `|β|^3 * M / √N` | pointers hold | none |

The rows for the statements the change does not touch stand as in the previous review, of `9833f30`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | RandomMatrices §§2.1–2.2 | on main | yes | Efron–Stein in 2.1; `2 exp(−t²/(2CL²))` under the logarithmic Sobolev inequality in 2.2 |
| 4.1 | SpatialPointProcessFoundations §§5.1–5.2, §5.4 | on main | yes | existence, Laplace functional, simplicity |
| 4.2 | SpatialPointProcessFoundations §§6.1–6.2 | on main | yes | mapping, marking |

- Source locators checked against the text: 1 (arXiv:0905.1524v1, Lemma 4). The locators into the two books in the changed passages (2.7, 4.1, 4.2, 4.4, 4.5) could not be read.
- Library declarations opened at the pins: 9 of Tau Ceti (the eight renamed citations and `MeasureTheory.Measure.poissonLaw`), each in the namespace the README gives; `Measure.isProbabilityMeasure_map_iff` of Mathlib, through elaboration.
- Cross-roadmap citations resolved: 3 of 3 on the changed lines, on main.
- Dependency check: `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (22). `#check @` of the two touched declarations compared with the README: `ghirlandaGuerra_cascadeOverlapLaw` takes `q : ℕ → ℝ` with no hypothesis, as 4.5 now says.
- No file changed outside the folder. The pull request's title and description agree with this head (the repository revision, "a large part of every layer", no Lipschitz bound of 6.2, about 1,600 lines).

Overlap check: read CurieWeissModel, HopfieldModelThermodynamics, ConstructiveFieldTheoryPhi4, GaussianComparisonInequalities, ExchangeablePartitions; nothing shared (as in the previous review; the change adds no object, and no open pull request changes this roadmap or drops an id it cites).

Source independence: changed passages only: 3 passages compared with 1 source (arXiv:0905.1524), none shared; largest share P, 47 of 71 locators; contents of P and of T not compared: neither book nor its table of contents could be read. No layer was added, removed or reordered.

Research link: Layers 3–5 are Panchenko's ultrametricity theorem (2013), Layers 6–7 Guerra's bound and Panchenko's proof of the Parisi formula for mixed `p`-spin models, Layer 2 Talagrand's high-temperature theory (2011); from the README's references and from arXiv:1112.1003 and arXiv:1211.1094, which I read.

Scope: mainstream mathematics — Panchenko, The Sherrington–Kirkpatrick Model, Springer Monographs in Mathematics, Springer, 2013; Talagrand, Mean Field Models for Spin Glasses, Springer, 2011; ultrametricity also in Annals of Mathematics 177 (2013), 383–393. Venues verified from the Crossref records of the three DOIs.

## Not verifiable

- Every locator into P (Panchenko's book) and T (Talagrand's volume I): both are paywalled Springer books and no legal copy was found. In the changed passages this covers P, Theorems 2.7, 2.10 and 2.11, Lemma 2.5 and (2.61)–(2.64), (2.82) in 4.4–4.5, and the sampled targets 2.7, 4.1 and 4.2.
- The remark in 5.5 that the step at (P, (2.116)) fails when two overlaps are equal, and the formula for `C²` in 2.7 (T, (1.262)): as in the previous review.

## Source issues

- **Error** in Panchenko, *On the Dovbysh–Sudakov representation result* (arXiv:0905.1524v1) at Lemma 4 (Section 3): the source says two measures on `ℓ²` with the same array law differ by a unitary operator of `ℓ²`; it should be a linear isometry between the closed spans of their supports (weights on `e_{2i}` against the same weights on `e_i`); affects a stated result.

## For the human reviewers

- Licence: the README section "Related formal work" names the repository `anhhuyalex/LML` (Apache-2.0 by its licence file), owned by the pull request's author, as "a source of code". I checked that the files it names exist; I did not compare `Suggested.lean` with it.
- Not tested: P has 47 of the 71 locators and T the rest; both books are paywalled, so wording and arrangement were compared only with open papers of Panchenko, not with the books.

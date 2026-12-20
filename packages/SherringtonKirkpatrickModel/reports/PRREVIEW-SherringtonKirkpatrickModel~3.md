# Review of SherringtonKirkpatrickModel (pull request #6866 at 44cf869)
**Verdict:** accepted

**Summary.** Accepted: the format note of the previous review is repaired, and the 113 changed lines introduce no defect. The new route of 6.5 (contradiction and compactness through 3.4, 3.5 and 5.1) and the reordered route of 6.6 are sound, the new Checks of 2.6, 5.4 and 6.1 were recomputed and hold, and the statements about the two outside repositories agree with those repositories. There is one small correction, about the pull request's description, not blocking. The two books that carry the locators are paywalled, and two outside Lean repositories are named: both are left to the human reviewers.

## C01 — The description still says that Layers 3–5 have no spins

The description says "*Random measures on a Hilbert space (Layers 3–5, no spins).*" and "Layers 3–5 do not mention spins and could become a roadmap of their own". The overview at this head says otherwise, and correctly: the model enters in 3.1 and 3.4 (the overlap array as a Gram array, the asymptotic Gibbs measures), and 4.4 and 4.5 use the integration by parts of 1.2. A reader weighing the proposed split needs that. The description would be right with "the theorems of Layers 3–5 hold for all random measures; the model enters only in 3.1 and 3.4, and Layer 4 uses 1.2". It could also name the second repository that "Related formal work" now cites (or4nge19/SpinGlass).

## Previous findings

- N01 — repaired: `## References` now has "D. Panchenko, On the Dovbysh–Sudakov representation result, *Electronic Communications in Probability* 15 (2010), 330–338, arXiv:0905.1524. Used: Lemma 4, in 3.3." Volume, year and pages agree with the Crossref record.

The previous report had no finding and no small correction.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.6, new Check (`K` depends on `U`) | `β = h = 0`, `N = k = 1`, `U(t) = M t²` | `⟨σ_1⟩ = 0`, `q = 0`; `⟨U(y_1 σ_1)⟩ = M y_1²`, `E_z U(z) = M`; `E(M y² − M)² = M²(3 − 2 + 1) = 2M²`; right side `K` | `K ≥ 2M²`: Check true | none |
| 5.4, extended Check | `r = 1`, `q = (1, 0)`, leaves `0, 0, 1` | depths `1, 0, 0`, entries `R_{1,2} = q_1 = 0`, `R_{1,3} = R_{2,3} = q_0 = 1`; `0 < min(1, 1)`; a point `h_0` with `h_0·h_0 = 0` has `h_0·h_1 = 0 ≠ 1` | not ultrametric, not a Gram array | none |
| 6.1, third Check | `ξ = 2x²`, `h = 0`, `ζ = (0.2, 1, 1)`, `q = (0, 0.6, 1)`; quadrature | `f_1 = log 2cosh + 0.8`; `𝒫 = 0.8 + 5 log E(2cosh(z√2.4))^0.2 − 0.712 = 1.58261082`; point masses: minimum `1.584786` at `q = 0.5304` | `1.5826108 ≤ 1.582611 < 1.58479` | none |
| 6.4, hypothesis `s > 0` | `s = 0`, fixed `H` | `v(0) = 0 ≤ 4^(−p)·0`, bound `2/s` undefined | the added hypothesis is needed | none |
| 6.5, new route | `v(s) ≤ √3 s`; `0 ≤ X ≤ 1`, `E_x X ≥ δ` | hypothesis of 6.4 holds for `s ≥ √3·4^p`; bound `(2^p/n)(2/s + 48·3^(1/4)/√s) → 0`; `Δ ≤ 2 ≤ 3`; `P(X ≥ δ/2) ≥ δ/2`; `P(Δ(x) ≥ 4E_xΔ/δ) ≤ δ/4 < δ/2` | each step holds; 3.4, 3.5 (items 2, 3), 5.1 state what is used | none |
| 6.6, route | `a ∈ [−ε, 0)`, `b ∈ [0, 1]`; `s_N = N^γ`, `0 < γ < 1/2` | integrand `≥ (ξ(0) − ξ(b) + bξ'(b)) − L'ε ≥ −Lε`; end points move by `≤ 3N^(2γ)/2 = o(N)`; marginal weight is `exp(H' + s g)` with `H'` independent of `g` | sound; `F_N ≤ 𝒫(ζ)` at every `N` for convex `ξ` | none |
| 1.1, 2.3, 6.1 Checks, `N ≥ 1` | `N = 0` | `F_0` is a junk value of `(1/N)·`; the formulas hold from `N = 1` | restriction correct | none |
| "Related formal work", first repository | `PerturbationFamily.lean`, `GaussianPerturbation.lean` at `95beb8e2dc` | bound `15 * (1 + √v) / b p`; docstring gives the hypothesis `1 + √v ≤ s` in place of the book's | sentence true | none |
| "Related formal work", second repository | `SpinGlass/Parisi/GuerraParisi.lean` at `dc1d3820af` | both theorems present (the second at lines 780–787); hypotheses `ConvexOn ℝ Set.univ ξ`, `deriv ξ 0 = 0`, `h : ℝ`, `0 < N`; licence file Apache 2.0; the repository's README names Talagrand's volumes I–II | sentence true | none |

The rows for the statements the change does not touch stand as in the previous review, of `df6effd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | QuantumOptimization §1.1 | on main | yes | "Quadratic functions of bits and of spins": defines `spin`, the ±1 value of a bit, which 1.1 uses for the overlap; citation unchanged since `df6effd` |
| 1.1 | SimulatedAnnealing §3.1 | on main | yes | "Gibbs measures": `gibbs U β` for an energy on a finite set, a probability measure when the set is nonempty; citation unchanged since `df6effd` |
| Layer 6 Dependencies (line touched; the citation itself unchanged) | RandomMatrices §2.2 | on main | yes | "Logarithmic Sobolev and Poincaré inequalities" |

No `*Needs:*` line that the change touches cites another roadmap: 6.5 now needs §§3.4–3.5, §5.1, §6.4 and one Mathlib declaration.

- Source locators checked against the text: 0 in the changed passages (all are into P); the new reference entry was checked against its Crossref record.
- Library declarations opened at the pin: `MeasureTheory.ProbabilityMeasure.limsup_measure_closed_le_of_tendsto` (`Mathlib/MeasureTheory/Measure/Portmanteau.lean`), in the namespace the README gives.
- Outside repositories opened: 2, at the revisions the README links (3 files of the first, 1 file, the README and the licence of the second).
- Dependency check: `depcheck: 53 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s)`.
- Automatic checks: all passed at this head. Elaboration: `Suggested.lean` is unchanged since `df6effd` and elaborates with `sorry` as the only warning (22).
- No file changed outside the folder. The pull request's text was read against this head: one sentence no longer holds (C01).

Overlap check: read CurieWeissModel, HopfieldModelThermodynamics, ConstructiveFieldTheoryPhi4, GaussianComparisonInequalities, ExchangeablePartitions; nothing shared (as in the previous review; the change adds no object, and no open pull request changes this roadmap or drops an id it cites).

Source independence: changed passages only: 2 passages compared with 2 texts (the docstrings of the two repositories that "Related formal work" describes), none shared; the new routes of 6.5 and 6.6 could not be compared with P; largest share P, 47 of 71 locators; contents of P and of T not compared: neither book nor its table of contents could be read. No layer was added, removed or reordered.

Research link: Layers 3–5 are Panchenko's ultrametricity theorem (2013), Layers 6–7 Guerra's bound and Panchenko's proof of the Parisi formula for mixed `p`-spin models, Layer 2 Talagrand's high-temperature theory (2011); from the README's references and from arXiv:1112.1003 and arXiv:1211.1094, which I read.

Scope: mainstream mathematics — Panchenko, The Sherrington–Kirkpatrick Model, Springer Monographs in Mathematics, Springer, 2013; Talagrand, Mean Field Models for Spin Glasses, Springer, 2011; ultrametricity also in Annals of Mathematics 177 (2013), 383–393. Venues verified from the Crossref records of the three DOIs.

## Not verifiable

- Every locator into P (Panchenko's book) and T (Talagrand's volume I): both are paywalled Springer books and no legal copy was found. In the changed passages this covers the sampled target 6.5 (P, Theorem 3.4), 6.6 (P, Theorem 3.5), 6.3–6.4 (P, (3.17)–(3.21), Theorem 3.3, (3.38)) and 2.6 (T, Theorem 1.7.11); whether the new route of 6.5 is the book's was not checked, only that it is correct.
- The remark in 5.5 that the step at (P, (2.116)) fails when two overlaps are equal, and the formula for `C²` in 2.7 (T, (1.262)): as in the previous reviews.

## Source issues

- none

## For the human reviewers

- Licence: the README section "Related formal work" names the repository `anhhuyalex/LML` (Apache-2.0 by its licence file), owned by the pull request's author, as "a source of code". I checked that the files it names exist; I did not compare `Suggested.lean` with it.
- Licence: the same section now names `or4nge19/SpinGlass` (Apache 2.0 by its licence file) for the finite-`N` bound of 6.6. The two theorems named exist there; `Suggested.lean` is unchanged by this revision.
- Not tested: P has 47 of the 71 locators and T the rest; both books are paywalled, so wording and arrangement were compared only with open papers of Panchenko, not with the books.

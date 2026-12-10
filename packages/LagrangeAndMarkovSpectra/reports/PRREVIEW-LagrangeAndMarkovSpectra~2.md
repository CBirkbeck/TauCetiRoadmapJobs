# Review of LagrangeAndMarkovSpectra (pull request #4838 at baf8214)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or worked example was found false, the four small corrections and five format notes of the previous review are all repaired at this head, every sampled locator in Gyoda, Zhang and Matheus supports the statement it is cited for, and the Lean file elaborates against the new pins with `sorry` as its only warning. There are no small corrections and three format notes, none blocking. Four points are left for the human reviewers: the omission of Hall's ray, the preprint status of the main source, the order of Layers 1–3 and 5 against that source, and three names shared with outside formalisations.

## N01 — The continuity route of 1.1 names the interval one index too far

In the route of 1.1 (lines 102–104), two sequences that agree on the indices `0, …, n` share the convergents up to the `n`-th, but not `qₙ₊₁`, which depends on `a (n + 1)`. The interval they share is the one between the `(n − 1)`-th and `n`-th convergents, of length `1/(qₙ₋₁ qₙ) ≤ 1/((n − 1) n)`. The conclusion is unchanged.

## N02 — `TauCeti.BinaryQuadraticForm.T_smul` is stated for integral forms

The Check of 3.3 (line 405) and the supplier contract quote it beside the real forms of this roadmap; at the pin it is a statement about `TauCeti.BinaryQuadraticForm ℤ` and `ModularGroup.T`. The form of the Check has integer coefficients, so nothing is wrong; "(for integral forms)" in the contract line would say so.

## N03 — The second Check of 5.4 leaves out the step that makes it a test

"The bound `3` cannot be raised" (line 607) follows from `3 ∈ 𝓛` only together with the fact that no quadratic irrational has Lagrange value `3`: by 2.8 such a value is `√(t² ∓ 4)/F` with integers `t`, `F ≥ 1`, and `(t − 3F)(t + 3F) = ±4` has no solution with `F ≥ 1`. A clause saying so would make the Check complete.

## Verified sound

Previous review (head 443fb28), remark by remark:

- C01 (digits of `cfValue a` stated nowhere): repaired. 1.1 now states "`⌊cfValue a⌋₊ = a 0` and `partQuot (cfValue a) k = a (k + 1)` for every `k`" with Gyoda, Theorem 2.3.4, and `cfValue_spec` carries both conjuncts; the routes of 2.7, 3.4 and 4.2 cite "the digits clause of 1.1".
- C02 (circular route of 1.1): repaired. Bounds now come from the strict position between consecutive convergents, irrationality from `0 < q₂ₖ · cfValue a − p₂ₖ < 1/q₂ₖ₊₁` (Gyoda, proof of Theorem 2.3.2, Gyoda lines 1035–1046), with no appeal to uniqueness.
- C03 (range of ProbabilisticAndMetricNumberTheory 4.10): repaired. The Check of 2.5 reads "for irrational `ξ` in `(0, 1)`", and the contract line adds "(for irrational `0 < x < 1`)".
- C04 (unreachable mirror): repaired. The Prior work entry and the description give the original repository, its full commit and the two file paths; the mirror is gone.
- N01–N05: repaired. No "to be replaced" docstring and no dated sentence remain; the summaries of dependencies name Layer 1 and the supplier section; the docstring of `spectra_below_three` matches the statement; the two route sentences of 3.4 and 5.2 are reworded; the four copied definitions are now imports of `TauCeti.NumberTheory.DiophantineApproximation.ContinuedFractions.Convergents`.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `cfValue_spec` | `a = 1`; `a = 2`; `a = 0`; `a 0 = 0` | `φ`; `1 + √2`; junk; `0 < v < 1`, `⌊v⌋₊ = 0`; shifted sequence has head `a 1 ≥ 1`, value `> 1` | true; Gyoda 2.3.2, 2.3.4, 2.3.5 read | N01 |
| 1.2 `complete_quotients` | `φ`, `√2`, `1/2` | digits `1`; `2`; `(2, 0, 0, …)` excluded by irrationality | true; Gyoda 2.3.3, 2.3.4 | none |
| 1.3 Lagrange's theorem | `√2`, `1 + √3`, `e` | `[1; 2̄]`; `[2; 1, 2, …]`, `(1 + √3)² − 2(1 + √3) − 2 = 0`; unbounded digits | true; Gyoda 2.5.3 (1), 2.5.4 | none |
| 2.1 `lagrangeValue`, `lagrangeSpectrum` | `q = 0`; rational; `e` | one term `⊤`; `⊤`; Perron value `19.02659` at the digit `18` | as intended; Matheus Definitions 4, 6 | none |
| 2.2 approximation reading | `φ` with `2/2` and `1/1` | `2.472 = 4 × 0.618`; `sup` equals `limsup` in both the finite and `⊤` cases | true; Gyoda Definition 3.1.1 (reduced fractions) | none |
| 2.3 Perron's identity | `√3 + 1/7 = [1; 1, 6, 1, 168, …]`, `n = 0, 2, 3` | both sides `0.12509204957398`, `0.0058911727347104`, `0.86602552240502`; shifted tail off by `0.860` at `n = 3` | true, index pinned | none |
| 2.4 Perron's formula | `√2`; period `(2, 2, 1, 1)`; `1 + √3` | `√8`; `√221/5 = 2.9732137` (difference `0` at 60 digits); `3.464101615 = √12` | true; Gyoda 3.1.3 (`αₙ₊₁ + 1/βₙ`), Matheus Proposition 21 | none |
| 2.5 finiteness | rational; `√2`; `e` | `⊤` and not badly approximable (definition at the pin requires `Irrational`); finite; `⊤` | true | none |
| 2.6 invariance | `2φ = [3; 4̄]` | `L = (2 + √5) + (√5 − 2) = 4.472135955 = 2√5 ≠ √5` | true; Gyoda 3.3.1; determinant needed | none |
| 2.7 `lagrangeSpectrum_eq` | constant `1` | `ℓₙ = φ + 1/φ = √5` | true; Gyoda Corollary 3.1.6, Lemma 3.1.7 | none |
| 2.8 periodic case | `(2, 2, 1, 1)` from `N = 2`; cyclic shifts | `F = (12 7; 5 3)`, trace `15`, `F₂₁ = 5, 5, 7, 7` over the shifts, `√221/5`; `Int.emod ≥ 0` | true; Gyoda 3.3.3, 3.3.4 | none |
| 3.1 `markovValue`, `markovSpectrum` | `⟨1, −1, −1⟩`; `⟨1, −2, −1⟩`; `⟨5, 11, −5⟩`; `xy`; `D ≤ 0` | `√5`; `√8`; `D = 221`, minimum `5` over `|x|, |y| ≤ 60`; `⊤`; `0` | as intended; Gyoda Definition 4.1.1 | none |
| 3.2 admissibility | `x² − 2y²`; `x² − y²`; `a = 0` | admissible; zero `(1, 1)`; zero `(1, 0)` | true both ways; Gyoda 4.1.4 | none |
| 3.3 invariance | `T` on `⟨1, −1, −1⟩` | `f(x − y, y) = ⟨1, −3, 1⟩`, `D = 5` | true; Gyoda 4.2.1, 4.3.1 | N02 |
| 3.4 bi-infinite formula | `(x − θy)(x + y/η)`; `biDigits` at `n = −1, −2` | `⟨1, 1/η − θ, −θ/η⟩`, `√D = θ + 1/η = ℓ₀`; `⌊η⌋₊`, `partQuot η 0` | true; Gyoda 4.3.3, 4.3.4 | none |
| 3.5 `𝓛 ⊆ 𝓜` | periodic examples | `L = S(b)` on `(2, 2, 1, 1)` | true; Gyoda 3.2.5, 4.3.4; Zhang 43, 47 | none |
| 4.1 closedness | `S(b⁽ʲ⁾) → y` | entries `< y + 1`, so `≤ ⌊y⌋ + 1`; `ℓ₀(c) = y`, `ℓₙ(c) ≤ y` | true; Zhang 45, 47 | none |
| 4.2 closure of quadratic values | `L = 3` | `(t − 3F)(t + 3F) = ±4` forces `F = 0`: `3` is a limit, never a quadratic value | true; Zhang 46 (through Definition 14 and the proof) | N03 |
| 5.1 Markov values | `m = 1, 2, 5, 13, 29, 34, 194` | sup of Perron values minus `√(9m² − 4)/m`: `0`, `0`, `0`, `10⁻⁵⁹`, `0`, `10⁻⁵⁹`, `0`; `m = 0` gives `0` | true; Gyoda 8.1.1, 8.1.2 | none |
| 5.2 Markov's theorem | `(1*, 2, 2, 1*)`; period `(1, 2)` | `2 + 1/φ² + 1/φ = 3`; `√12 > 3` | true; Gyoda 8.3.1, 8.3.6, 8.3.7 | none |
| 5.3 bottom of the spectra | `m = 13, 29`; `x₀ ≤ x₁ ≤ x₂` | `2.9960526`, `2.9992072`; `3x₁x₂ − x₀ ≥ 2x₂ > x₂` | true | none |
| 5.4 `L < 3` forces quadratic | `√3` | `L = √12 > 3`, converse fails | true; Gyoda 8.3.16 | N03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 (Check), Layer 2 Dependencies, supplier contracts | ProbabilisticAndMetricNumberTheory 4.10 | yes, on main | yes: `bounded_partial_denominators_iff_badlyApproximable` for irrational `0 < x < 1` | used in a Check only |
| Scope and ownership | ClassicalArithmeticCompletion 4.3, 4.22, 4.23, 4.92, 4.100, 4.101 | yes, six headings on main | yes: Markoff surface, positive triples, Vieta moves, Markoff's theorem, tree | ownership statement; the layers use the pinned names |
| Scope and ownership | GeometryOfNumbersAndQuadraticArithmetic | yes, on main | yes: uses `TauCeti.BinaryQuadraticForm` | no section cited, none needed |

Downstream use: Markov's theorem (5.2, the README's capstone), 4 clauses: `lagrangeSpectrum` → 2.1; `markovSpectrum` → 3.1 on `TauCeti.BinaryQuadraticForm ℝ`; `markovNumbers` → 5.1 on `TauCeti.positiveMarkoffTriples`; `markovNumberValue` → 5.1. In `Suggested.lean`.
Downstream use: Perron's formula (2.4), 4 clauses: `lagrangeValue` → 2.1; tail `cfValue (Real.partQuot ξ (n + 1 + ·))` → 1.1 with Tau Ceti's `Real.partQuot`; `Real.convDen` → Tau Ceti; irrationality → hypothesis. In `Suggested.lean`.
Downstream use: closedness (4.1), 2 clauses: both spectra → 2.1, 3.1; topology of `ℝ` → Mathlib. In `Suggested.lean`.

- Source locators read against the text this round: 30 in Gyoda (Chapters 2, 3, 4, 8), 6 in Zhang (Definition 14, Lemma 44, Theorems 43, 45, 46, Corollary 47), 5 in Matheus (Definitions 4, 6, 8, Proposition 21, (1.4)–(1.5)).
- Library declarations opened at the pins: 7 in Mathlib (`GenContFract.determinant`, `of_convergence`, `exists_int_eq_of_partDen`, `terminates_iff_rat`, `Real.convergent`, `Real.exists_rat_eq_convergent`, Hurwitz), 22 in Tau Ceti (every name of the supplier contract, each in the file the contract gives).
- Cross-roadmap citations resolved on main: 8 (table above).
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no change outside the folder.
- Elaboration: 21 `sorry` warnings, nothing else. The file has no `variable` line; the 35 elaborated types were compared with the README statements, no change.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`, `aesop`, `exact?`): none of the 21 theorems closes. No Lagrange or Markov value, spectrum, infinite continued-fraction value or periodicity theorem in the pinned Tau Ceti or Mathlib.
- Automatic checks: all passed at this head.
- Headline theorems (Perron's formula, the bi-infinite descriptions and `𝓛 ⊆ 𝓜`, closedness, Markov's theorem): all stated in `Suggested.lean`.

Overlap check: read RotationDiscrepancy, Equidistribution, MaximallyEvenSetsAndWellFormedScales, DimensionOfMeasuresAndDigitSets; nothing shared. RotationDiscrepancy and Equidistribution own the partial quotients and convergent data that pinned Tau Ceti now declares and this roadmap imports; Equidistribution uses the convergent-error identity inside a route and has no target for it.

Source independence: 41 passages compared with 3 sources, none shared; largest share Gyoda, about 75 of 92 numbered locators in the layers; contents compared with Gyoda: independent (Layers 1–3 and 5 draw on Chapters 2–4 and 8 in that order with different scopes, the order forced by the *Needs:* lines of 2.3, 3.4 and 5.2; Layer 4 is from Zhang).

Research link: Markov's theorem (1879–80) and Perron's formula (1921) in the form of Gyoda 2026, whose generalized Markov spectra extend 5.1–5.2; closedness as in Zhang 2024 after Cusick–Flahive 1989; the spectra studied dynamically in Matheus 2017. Rests on the README's sources, which were read.

## Not verifiable

- Cusick–Flahive, Chapter 3, Theorem 2 (cited in 4.2 through Zhang): the book was not read; Zhang's proof of Theorem 46 names it.
- Zhang, Theorem 46: the cached text is an OCR and the line of the statement is garbled; it was read through Definition 14 and its proof.
- The outside Lean repositories of the Prior work section were not reopened in this round; the previous review opened 17 names at the commits given, and the one changed entry now gives the repository and paths that review read.
- The numerical windows of the Checks of 2.4, 2.8 and 3.4 were not rerun as written; the suprema over the periods were recomputed to 60 digits instead.

## Source issues

- none

## For the human reviewers

- Scope. Hall's lemma and Hall's ray are left out because K-Yamada-2002/hall-ray proves them on its own carrier (`HallRay/Theorems/HallRay.lean`). No Tau Ceti roadmap or library states `[6, ∞) ⊆ 𝓛` (README, Scope and ownership).
- Scope. The main source, Gyoda arXiv:2609.28097v1 (2026), is a preprint with about 75 of 92 numbered locators. The subject is classical (Markov 1879–80, Perron 1921).
- Arrangement. Layers 1, 2, 3, 5 draw on Gyoda's Chapters 2, 3, 4, 8 in that order. Layer 4 is from Zhang; 3.5 is from Chapter 3; Chapters 5–7 are cited by statement only.
- Licence. Three names coincide with outside files the README credits: `cfValue` (Rule30PrizeKit, `Lagrange.lean`), `markovValue` and `markovSpectrum` (verify-freiman-constant, `Lean/Berstein/Markov.lean`). The statements differ in carrier and form.

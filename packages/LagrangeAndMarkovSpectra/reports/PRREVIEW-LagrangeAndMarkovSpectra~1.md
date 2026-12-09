# Review of LagrangeAndMarkovSpectra (pull request #4838 at 443fb28)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or worked example was found false, every sampled locator in Gyoda, Zhang and Matheus supports the statement it is cited for, and the Lean file elaborates with `sorry` as its only warning. There are four small corrections (the recovery of the digits of `cfValue a` is used by three routes and stated nowhere; the route of 1.1 is circular as worded; one Check quotes a supplier beyond its range; one prior-work pointer cannot be followed) and five format notes, none blocking. Four points are left for the human reviewers: the omission of Hall's ray, the preprint status of the main source, the order of Layers 1–3 and 5 against that source, and three names shared with outside formalisations.

## C01 — Three routes use that the partial quotients of `cfValue a` are `a`, and no target states it

An implementer of 2.7, 3.4 or 4.2 needs the converse of 1.2: for `a` with `a (k + 1) ≥ 1`, `⌊cfValue a⌋ = a 0` and `partQuot (cfValue a) k = a (k + 1)`. The route of 2.7 (line 301) puts `α = [0; b₁, b₂, …]` and then applies 2.4 to the partial quotients `bₙ` of `α`; the route of 3.4 (line 411) says "every `b` arises from `θ = [b₀; b₁, …]` and `η = [b₋₁; b₋₂, …]` by 1.1", which needs `biDigits θ η = b`; 4.2 (line 478) takes "the purely periodic irrational with that period". Target 1.1 states convergence, the recursion, the bounds, irrationality and continuity, and 1.2 states only the other direction (`ξ` is the value of its own digits).

The fact follows from the bounds and the recursion of 1.1 by induction, so nothing is false. The smallest change is one more clause in 1.1 (or 1.2) stating it, with the locator Gyoda, Theorem 2.3.4 (the two maps are mutually inverse), and "1.1" in the routes then points at a stated result.

## C02 — The route of 1.1 derives irrationality from uniqueness and the strict bounds from irrationality

As worded (lines 88–91), the route goes round: irrationality is "against uniqueness (Gyoda, Theorem 2.3.4)", and the bounds are "strict by irrationality". But uniqueness of the expansion needs `⌊cfValue a⌋ = a 0`, that is the strict bound `cfValue a < a 0 + 1`; and Gyoda's Theorem 2.3.4 comes after irrationality and uses it (its map `F` is defined into `ℝ \ ℚ`, and its proof uses Lemma 2.3.5).

Either order works without the circle. Strictness comes directly from the value lying strictly between consecutive convergents (this is the proof of Gyoda's Lemma 2.3.5); the digits of `cfValue a` are then `a` (C01), the expansion does not terminate, and `GenContFract.terminates_iff_rat` gives irrationality. Or cite Gyoda's own argument for irrationality inside Theorem 2.3.2, which uses the convergent error bound and no uniqueness.

## C03 — The Check of 2.5 quotes ProbabilisticAndMetricNumberTheory 4.10 for every irrational `ξ`; that target is stated for `0 < x < 1`

The Check (lines 264–266) says that with `bounded_partial_denominators_iff_badlyApproximable` "this says that, for irrational `ξ`, `L(ξ) < ⊤` exactly when the partial quotients are bounded". The supplier's 4.10 reads "For irrational 0<x<1, the native partial denominators of GenContFract.of x are bounded if and only if BadlyApproximable x". The conclusion is true for every irrational `ξ`, but the reduction to `ξ − ⌊ξ⌋` (both sides are unchanged by an integer translation) is not in 4.10. Say "for irrational `ξ` in `(0, 1)`", or add the translation in a clause.

## C04 — The mirror named for the Hall's-ray credit cannot be opened; the original repository can

The Prior work entry (lines 715–716) and the description say that K-Yamada-2002/hall-ray was "read in the mirror competemath/tengoku at commit `4278ae6…`, folder `Tengoku/HallRay`". That repository answered "Not Found" on 2026-12-09, so a reader cannot check the credit there. The original repository at commit `a584e5620124` has both statements: `hall_ray : Set.Ici (6 : ℝ) ⊆ spectrum` in `HallRay/Theorems/HallRay.lean` and `hall_C4` in `HallRay/Cantor/Hall.lean`, without `sorry` in those files. Cite those two paths and drop the mirror, in the README and in the description.

## N01 — Process wording in four docstrings and one README sentence

The docstrings of the four copied definitions (`partQuot`, `convNum`, `convDen`, `convErr`) end "to be replaced by that roadmap's or Tau Ceti's declaration", and Scope and ownership ends "No roadmap on main or open pull request is named as a consumer" (line 633). Both describe a state of the repository at a date. "Copied verbatim from …" alone, and "No consumer is named", say the same without it.

## N02 — Three dependency summaries omit Layer 1

The opening guide (line 31) says Layers 4 and 5 rest on Layers 2 and 3, and the Dependencies of Layer 5 say "Layers 2–4", but 4.2 and 5.4 list 1.3 in their *Needs:* lines. The Dependencies of Layer 2 name no Layer 1 item, nor RotationDiscrepancy 1.1 (`partQuot`, used in 2.3, 2.4 and 2.8), nor ProbabilisticAndMetricNumberTheory 4.10 (the Check of 2.5).

## N03 — The docstring of `spectra_below_three` promises more than the statement

It says `3` "is a limit of smaller elements of both"; the statement, like 5.3 in the README, has `3 ∈ closure (lagrangeSpectrum ∩ Iio 3)` only. (The other half is true by 5.2.) Align the docstring, or add the conjunct.

## N04 — Two route sentences would be clearer

In 3.4 (line 406) "up to a positive factor that cancels in the quotient": a canonical reduced form is a nonzero multiple `c` of `(x − θy)(x + y/η)`, with `c < 0` allowed (for example `−(x² − xy − y²)`); what cancels is `|c|`, by which both `√D` and `inf |f|` scale. In 5.2, step 2, "blocks `11` and `22` of even lengths" reads better as "runs of `1`s and of `2`s, each of even length" (Gyoda, Theorem 8.3.6).

## N05 — For the next pin: Tau Ceti main already has the four copied definitions and half of 1.2

On Tau Ceti main, after the pin, `TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Convergents.lean` declares `Real.partQuot`, `Real.convNum`, `Real.convDen`, `Real.convErr` and `Real.one_le_partQuot`. Nothing changes at this pin; when it moves, the copies become imports and the first clause of 1.2 cites `Real.one_le_partQuot`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `cfValue_spec` | `a = 1`; `a = 2`; `a = 0` | `φ`; `1 + √2`; all convergents `0` (junk). `qₙ ≥ n` gives interval `≤ 1/n²` | true | C01, C02 |
| 1.2 `complete_quotients` | `φ`, `√2`, `1/2`, negative `ξ` | digits `1`, `2`; `1/2` gives `(2, 0, 0, …)`; `⌊ξ⌋ + 1/[a₁; …]` holds for `ξ < 0` | true; Gyoda 2.3.3, 2.3.4 | none |
| 1.3 Lagrange's theorem | `√2`, `1 + √3`, `e` | `[1; 2̄]`; `[2; 1, 2, …]`, root of `X² − 2X − 2`; `e` digits unbounded | true; Gyoda 2.5.3 (1), 2.5.4 | none |
| 2.1 `lagrangeValue` | `q = 0`; rational; `e` | term `⊤` once; `⊤`; Perron value `19.0266` at digit `18` | definition as intended | none |
| 2.2 approximation reading | `φ`, `2/2` against `1/1`; `L = 1` | `2.472 = 4 × 0.618`; set infinite (Dirichlet) | true both directions | none |
| 2.3 Perron's identity | `√3 + 1/7`, `n = 0…5`; `φ`, `n = 0` | `n = 2`: both sides `0.0058911727347…`; shifted tail off by `0.8601` at `n = 3`; `0.381966` both | true, index pinned | none |
| 2.4 Perron's formula | `√2`; `(11 + √221)/10 = [2; 1, 1, 2, 2, …]` | `√8`; sup of Perron values `√221/5` to 79 digits | true; Gyoda 3.1.3 (`λₙ = αₙ₊₁ + qₙ₋₁/qₙ`), Matheus Prop 21 | none |
| 2.5 finiteness | rational `r`; `√2`; `e` | `⊤`, not badly approximable; finite; `⊤` | true; Tau Ceti definition read at the pin | C03 |
| 2.6 invariance | `√3 + 1/7` and two images (det `1`, `−1`); `2φ` | period length 30 in all three, max `169.740979141749`; `L(2φ) = 2√5 ≠ √5` | true; Gyoda 3.3.1 | none |
| 2.7 `lagrangeSpectrum_eq` | constant `1` | `ℓₙ = φ + 1/φ = √5` | true; Gyoda Cor 3.1.6, Lemma 3.1.7 | C01 |
| 2.8 periodic case | period `(2, 2, 1, 1)`; `(1, 2)`; `n % k` for `n < 0` | `√221/5` (trace `15`, `F₂₁ = 5`); `√12`; `Int.emod` is `≥ 0` | true; Gyoda 3.3.3, 3.3.4 | none |
| 3.1 `markovValue` | `⟨1, −1, −1⟩`; `⟨5, 11, −5⟩`; `xy`; `D ≤ 0` | `√5`; `D = 221`, min `5` at `(1, 0)`, `(−13, 5)`; `⊤`; `0/x = 0`, `0/0 = 0` | junk values as stated | none |
| 3.2 admissibility | `x² − 2y²`; `x² − y²`; `a = 0` | admissible; zero `(1, 1)`; zero `(1, 0)` | true both directions | none |
| 3.3 invariance | `T` on `⟨1, −1, −1⟩`; non-indefinite `f` | `⟨1, −3, 1⟩`, `D = 5`; `iInf` over a permuted set, unchanged | true for every `f` | none |
| 3.4 bi-infinite formula | `(x − θy)(x + y/η)` | coefficients `⟨1, 1/η − θ, −θ/η⟩`; `D = (θ + 1/η)² = ℓ₀²`; roots irrational | true; Gyoda 4.3.3, 4.3.4 | C01, N04 |
| 3.5 `𝓛 ⊆ 𝓜` | periodic examples | `L = S(b)` on `(2, 2, 1, 1)` | true; Gyoda 3.2.5, 4.3.4; Zhang 43, 47 | none |
| 4.1 closedness | `√(9m² − 4)/m → 3` | entries `< y + 1` so `≤ ⌊y⌋ + 1`; limit `c` has `ℓ₀(c) = y`, `ℓₙ(c) ≤ y` | true; Zhang 45, 46, 47 | none |
| 4.2 closure of quadratic values | quadratic `L` is `√(t² ∓ 4)/F₂₁` | never `3`, so `3` is a limit only | true; Zhang 46 | C01 |
| 5.1 Markov values | `m = 1, 2, 5, 13, 29, 34, 194` | sup of Perron values minus `√(9m² − 4)/m`: `≤ 10⁻⁷⁹` each; `m = 0` gives `0` | true; Gyoda 8.1.1, 8.1.2 | none |
| 5.2 Markov's theorem | `(1*, 2, 2, 1*)`; period `(1, 2)` | `2 + 1/φ² + 1/φ = 3`; `√12 > 3` | true; Gyoda 8.3.1 | N04 |
| 5.3 bottom of the spectra | `m = 13, 29`; Vieta at the least coordinate | `2.99604`, `2.99921`; `3x₁x₂ − x₀ > x₂` | true | N03 |
| 5.4 `L < 3` forces quadratic | `√3` | `L = √12 > 3`, converse fails | true; Gyoda 8.3.16 | none |

Downstream use: Markov's theorem (5.2, the README's capstone), 4 clauses: `lagrangeSpectrum` → 2.1; `markovSpectrum` → 3.1 on `TauCeti.BinaryQuadraticForm ℝ`; `markovNumbers` → 5.1 on `TauCeti.positiveMarkoffTriples`; `markovNumberValue` → 5.1. In `Suggested.lean`.
Downstream use: Perron's formula (2.4), 4 clauses: `lagrangeValue` → 2.1; tail `cfValue (partQuot ξ (n + 1 + ·))` → 1.1 with the copied `partQuot`; `convDen` → copied from Equidistribution; irrationality → hypothesis. In `Suggested.lean`; coercions elaborate to real division.
Downstream use: closedness (4.1), 2 clauses: both spectra → 2.1, 3.1; topology of `ℝ` → Mathlib. In `Suggested.lean`.

- Source locators checked against the text: 50 in Gyoda (Chapters 1–5, 7, 8), 8 in Zhang (Definitions 13, 14, Lemmas 41, 44, Theorems 43, 45, 46, Corollary 47), 6 in Matheus.
- Library declarations opened at the pin: 9 in Mathlib (`GenContFract`, `convs`, `determinant`, `of_convergence`, `of_one_le_get?_partDen`, `exists_int_eq_of_partDen`, `terminates_iff_rat`, `Real.exists_rat_eq_convergent`, Hurwitz), 19 in Tau Ceti (all of the supplier contract).
- Cross-roadmap citations resolved on main: RotationDiscrepancy 1.1, Equidistribution Layer 3 (four copies identical, two Check citations), ProbabilisticAndMetricNumberTheory 4.10, ClassicalArithmeticCompletion 4.3, 4.22, 4.23, 4.92, 4.100, 4.101, GeometryOfNumbersAndQuadraticArithmetic.
- Outside credits opened at their commits: atlas-lean, PaperLib (two files), Rule30PrizeKit, hall-ray, verify-freiman-constant: 17 names found as described.
- Dependency check: `depcheck: 48 roadmaps, 177 edges, 0 problem(s)`; no change outside the folder.
- Elaboration: 21 `sorry` warnings, nothing else. The file has no `variable` line, so no binder can be lost; `#check @name` on ten statements showed the intended coercions.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`): none of the 21 theorems closes. No duplicate in the pinned libraries.
- Automatic checks: all passed at this head.

Overlap check: read Equidistribution, RotationDiscrepancy, SturmianWordsAndThreeDistances, MaximallyEvenSetsAndWellFormedScales, DimensionOfMeasuresAndDigitSets; nothing shared. Equidistribution 3.2 uses the convergent-error identity inside a route and has no target for it; mechanical words (Sturmian 3.2, 4.2) appear here only in the route of 5.2.

Source independence: 14 passages compared with 3 sources, none shared; largest share Gyoda, 53 of 71 source citations; contents compared with Gyoda: independent (Layers 1–3 and 5 draw on Chapters 2–4 and 8 in that order, with different scopes; the order is forced by the *Needs:* lines of 2.3, 3.4 and 3.5).

Research link: Markov's theorem (1879–80) and Perron's formula (1921) in the form of Gyoda 2026, whose generalized Markov spectra extend 5.1–5.2; closedness as in Zhang 2024 after Cusick–Flahive 1989; the Lagrange and Markov spectra studied dynamically in Matheus 2017. Rests on the README's sources, which were read.

## Not verifiable

- Cusick–Flahive, Chapter 3, Theorem 2 (cited in 4.2 through Zhang): the book was not read; Zhang's proof of Theorem 46 names it.
- Zhang, Theorem 46: the text is an OCR of a scan and the line of the statement is garbled; it was read through Definition 14 and its proof.
- The mirror competemath/tengoku (C04): not reachable. The original repository was read instead.
- Outside files not opened: `NLagrangeSpectrumDivisibility.lean` and the wishlist of atlas-lean, the formal-papers-2022 and formal-papers-2025 files named in the description, the two PaperLib Markoff files, the file of `Freiman.ray_subset_markov_of_check`.
- The numerical windows of the Checks of 2.4, 2.8 and 3.4 (`2000 ≤ q < 60000`, `60 ≤ n < 100`, `|y| ≤ 3000`) were not rerun as written; the suprema over the periods were recomputed to 79 digits instead.

## Source issues

- none

## For the human reviewers

- Scope. Hall's lemma and Hall's ray are left out because K-Yamada-2002/hall-ray proves them, on its own carrier `spectrum` (`HallRay/Theorems/HallRay.lean`). No Tau Ceti roadmap or library states `[6, ∞) ⊆ 𝓛` (README, Scope and ownership).
- Scope. The main source, Gyoda arXiv:2609.28097v1 (2026), is a preprint with 53 of 71 source citations. Its Chapters 3 and 4 say they follow Aigner 2013 and Reutenauer 2019; the subject is classical.
- Arrangement. Layers 1, 2, 3, 5 draw on Gyoda's Chapters 2, 3, 4, 8 in that order. Layer 4 is from Zhang; 3.5 is from Chapter 3; Chapters 5–7 are cited by statement only.
- Licence. Three names coincide with outside files the README credits: `cfValue` (Rule30PrizeKit, `Lagrange.lean`, on `ℕ → ℤ`), `markovValue` and `markovSpectrum` (verify-freiman-constant, `Lean/Berstein/Markov.lean`, on bi-infinite sequences). The statements differ in carrier and form.

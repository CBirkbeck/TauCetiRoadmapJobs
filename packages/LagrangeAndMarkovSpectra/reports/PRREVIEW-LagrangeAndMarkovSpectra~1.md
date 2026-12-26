# Review of LagrangeAndMarkovSpectra (pull request #4838 at baf8214)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or worked example was found false. Every sampled locator in Gyoda, Zhang and Matheus supports the statement it is cited for, every numerical Check was recomputed and agrees, and `Suggested.lean` elaborates at the pins with `sorry` as its only warning. There are four small corrections (the `core` key, a slip in the continuity route of 1.1, an incomplete Check in 5.4, and the size of what the route of 5.1 leaves unstated) and two format notes, none blocking. Four points are left for the human reviewers: the omission of Hall's ray, the preprint status of the main source, the order of the layers against that source, and three names shared with outside formalisations.

## C01 — `metadata.toml` does not say that the roadmap is core

The file holds the one line `topic = "math.NT"`. The repository's README ("Say whether it is core") asks a number-theory roadmap for a second line `core = true`; without it, workers that choose among the core roadmaps pass this one over. The two closest roadmaps on main, RotationDiscrepancy and Equidistribution, both carry the line. Add `core = true` after the topic.

## C02 — The continuity route of 1.1 puts two sequences in an interval that only one of them determines

In the route of 1.1 (lines 102–104), two admissible sequences that agree on the indices `0, …, n` are said to "have values in the same interval between consecutive convergents, of length `1/(qₙ qₙ₊₁)`". They share the convergents up to the `n`-th, but `qₙ₊₁ = aₙ₊₁qₙ + qₙ₋₁` depends on the entry `a (n + 1)`, on which they may differ, so the interval between the `n`-th and `(n + 1)`-th convergents is not common to both. The interval they do share is the one between the `(n − 1)`-th and `n`-th convergents, of length `1/(qₙ₋₁ qₙ) ≤ 1/((n − 1)n)`. Writing that interval makes the sentence true; the conclusion (continuity on the admissible sequences) is unchanged.

## C03 — The second Check of 5.4 does not yet show that the bound `3` cannot be raised

The Check (line 607) infers "the bound `3` cannot be raised" from `3 ∈ 𝓛` alone. That needs one more fact: no quadratic irrational has Lagrange value `3`, so an irrational with `L = 3` is not quadratic. The fact holds: by 2.8 with Gyoda's Theorem 3.3.5 a quadratic value is `√(t² ∓ 4)/F` with integers `t` and `F ≥ 1`, and `t² ∓ 4 = 9F²` means `(t − 3F)(t + 3F) = ±4`, whose only integer solutions have `F = 0`. One clause saying so completes the Check.

## C04 — The route of 5.1 rests on three chapters of the source that no target states

The *Needs:* line of 5.1 lists 2.8, 3.4 and three Tau Ceti declarations, but its route takes from Gyoda the Farey labelling (Definition 5.3.6), the Cohn matrix `C_t = F_{S(t)}` (Theorem 7.4.9) with trace `3m_t` and lower-left entry `m_t` (Theorem 7.2.1), and the minimality of that entry among the cyclic shifts, which Gyoda's proof of Theorem 8.1.1 obtains from the length results Theorems 6.2.7 and 6.2.15. I read these statements and the proof of Theorem 8.1.1: the route describes them correctly, and the statement of 5.1 is supported. But these are Chapters 5 to 7 of the source, so most of the work behind Markov's theorem is carried by one route sentence and is invisible to anyone who schedules from the *Needs:* lines. The same holds, to a lesser degree, for 5.2 (mechanical words: Lemma 8.3.13, Propositions 8.2.8 and 8.3.15).

The author may prefer to leave this as it is, since a route is not binding. If not, the smallest change would be one further section in Layer 5, before 5.1, stating at `(k₁, k₂, k₃) = (0, 0, 0)` what 5.1 uses: for every Markov number `m` there is a finite sequence `S` of positive integers with `tr F_S = 3m` and `(F_S)₂₁ = m`, and `m` is the least lower-left entry among the cyclic shifts of `S`.

## N01 — `TauCeti.BinaryQuadraticForm.T_smul` is a statement about integral forms

The Check of 3.3 and the supplier contract quote it beside the real forms of this roadmap. At the pin it is stated for `TauCeti.BinaryQuadraticForm ℤ` and `ModularGroup.T`. The form of the Check, `x² − xy − y²`, is integral, so the Check is right (`f(x − y, y) = x² − 3xy + y²`); "for integral forms" in the contract line would say what the declaration covers.

## N02 — The *Needs:* line of 5.4 does not list 3.5

The route of 5.4 applies the classification "to the limits of shifted tails", which is the construction in the route of 3.5 (Gyoda, Proposition 3.2.3 and Theorem 3.2.4). 5.2 already needs 3.5, so no order changes; listing 3.5 on the line of 5.4 would match the route.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `cfValue_spec` | `a = 1`; `a = 2`; `a = 0`; `a 0 = 0`; shift | `φ`; `1 + √2`; junk; value in `(0, 1)`, floor `0`; shifted head `a 1 ≥ 1` so `1/cfValue` defined | true; Gyoda 2.3.2, 2.3.4, 2.3.5, 2.4.5 read | C02 (route only) |
| 1.2 `complete_quotients` | `φ`; `√2`; `1/2`; negative `ξ` | digits `1`; `2`; `(2, 0, …)` excluded by `Irrational`; `⌊ξ⌋ : ℤ` cast, tail `> 1` | true; Gyoda 2.3.3, 2.3.4 | none |
| 1.3 Lagrange's theorem | `√2`; `1 + √3`; `e` | `[1; 2̄]`; `[2; 1, 2, …]`, `(1+√3)² − 2(1+√3) − 2 = 0`; digits unbounded | true; Gyoda 2.5.3 (1), 2.5.4 | none |
| 2.1 definitions | `q = 0`; rational; `e` | one term `⊤`; `⊤` at every multiple of the denominator; Perron value `19.02659` at digit `18` | as intended; Matheus Definitions 4, 6 | none |
| 2.2 approximation reading | `φ` with `2/2`, `1/1`; `L` above and below the `limsup` | `2.4721 = 4 × 0.6180`; set infinite below, finite above | true; Gyoda Definition 3.1.1 | none |
| 2.3 Perron's identity | `√3 + 1/7 = [1; 1, 6, 1, 168, …]`, `n = 0..5`; `φ`, `n = 0` | both sides `0.12509204957398`, `0.87048957087499`, `0.0058911727347104`, `0.86602552240502`, …; shifted tail off by `0.8601` at `n = 3`; `0.381966…` both | true; index pinned; Matheus Proposition 21 | none |
| 2.4 Perron's formula | `√2`; period `(2, 2, 1, 1)` after `0, 3, 1`; `1 + √3`; `2φ` | `2.82842712`; max over `60 ≤ n < 100` is `2.97321374946 = √221/5`; `3.46410161514 = √12`; `4.472135955 = 2√5` | true; Gyoda 3.1.3 (`λₙ = αₙ₊₁ + 1/βₙ`, README index shifted by one) | none |
| 2.5 finiteness | rational; `√2`; `e` | `⊤` and not badly approximable (definition at the pin includes `Irrational`); finite; `⊤` | true both ways | none |
| 2.6 invariance | `√3 + 1/7`, `(2ξ+1)/(ξ+1)`, `(ξ+2)/(ξ+1)`; `2φ` | period length `30` for all three (pre-periods `1, 3, 1`), max Perron value `169.7409791417` each; `2√5 ≠ √5` | true; Gyoda 3.3.1 | none |
| 2.7 `lagrangeSpectrum_eq` | constant `1`; error bound | `ℓₙ = φ + 1/φ = √5`; `1/((n−1)(2n−3)) ≤ 1/(n(n−1))` for `n ≥ 3` | true; Gyoda Corollary 3.1.6, Lemma 3.1.7 | none |
| 2.8 periodic case | `(2, 2, 1, 1)` from `N = 2`; `k` not least; `n < 0` in `n % k` | `√221/5` (difference `< 10⁻¹⁵⁰`); `(1, 1)` gives `√5`; `Int.emod ≥ 0` | true; Gyoda 3.3.3, 3.3.4 | none |
| 3.1 definitions | `⟨1,−1,−1⟩`; `⟨1,−2,−1⟩`; `⟨5,11,−5⟩`; `xy`; `D ≤ 0` | minima `1`, `1`, `5` over `|x|,|y| ≤ 80`, `D = 5, 8, 221`; `⊤`; `0` | as intended; Gyoda Definition 4.1.1, Matheus Definition 8 | none |
| 3.2 `isAdmissibleForm_iff` | `x² − 2y²`; `x² − y²`; `a = 0`; `c = 0` | admissible; zero `(1, 1)`, root `1`; zero `(1, 0)`; root `0`, zero `(0, 1)` | true both ways; Gyoda 4.1.2–4.1.4 | none |
| 3.3 `markovValue_smul` | `T` on `⟨1,−1,−1⟩`; reflection | `f(x − y, y) = ⟨1, −3, 1⟩`, `D = 5`; `(x, y) ↦ (x, −y)` permutes lattice points | true; Gyoda 4.2.1, 4.3.1 | N01 |
| 3.4 bi-infinite formula | expansion of the product; `biDigits` at `n = −1, −2` | `⟨1, 1/η − θ, −θ/η⟩`, `√D = θ + 1/η = ℓ₀`; `⌊η⌋₊`, `partQuot η 0` | true; Gyoda 4.3.3, 4.3.4 | none |
| 3.5 `𝓛 ⊆ 𝓜` | periodic examples | `L = S(b) = √221/5` on `(2, 2, 1, 1)` | true; Gyoda 3.2.5, 4.3.4; Zhang 43, 47 | none |
| 4.1 closedness | `S(b⁽ʲ⁾) → y` | entries `< S < y + 1`, so `≤ ⌊y⌋ + 1`; `ℓ₀(c) = y`, `ℓₙ(c) ≤ y` | true; Zhang 45, 47 | none |
| 4.2 closure of quadratic values | value `3` | `(t − 3F)(t + 3F) = ±4` forces `F = 0`: a limit, never a quadratic value | true; Zhang 46 (read through Definition 14 and its proof) | C03 |
| 5.1 Markov values | `m = 1, 2, 5, 13, 29, 34, 194` with the README's periods; `m = 0` | sup of Perron values minus `√(9m² − 4)/m` below `10⁻¹²⁵` in all seven; `0` | true; Gyoda 8.1.1, 8.1.2, 7.2.1, 7.4.9 read | C04 |
| 5.2 Markov's theorem | `(1*, 2, 2, 1*)`; period `(1, 2)` | `[2; 2, 1̄] + [0; 1̄] = 3.00000000000`; `√12 > 3` | true; Gyoda 8.3.1, 8.3.2, 8.3.4, 8.3.6, 8.3.7 | none |
| 5.3 bottom of the spectra | `m = 1, 2, 5, 13, 29`; `x₀ ≤ x₁ ≤ x₂` | `2.23607, 2.82843, 2.97321, 2.99605, 2.99921`; `3x₁x₂ − x₀ ≥ 2x₂ > x₂` | true | none |
| 5.4 `L < 3` forces quadratic | `√3` | `L = √12 > 3`, converse fails | true; Gyoda 8.3.16 and its proof | C03, N02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 (Check), Layer 2 Dependencies, supplier contracts | ProbabilisticAndMetricNumberTheory §4.10 | yes, on main | yes: `bounded_partial_denominators_iff_badlyApproximable`, for irrational `0 < x < 1` | used in a Check only |
| Scope and ownership | ClassicalArithmeticCompletion 4.3, 4.22, 4.23, 4.92, 4.100, 4.101 | yes, six headings on main | yes: Markoff surface, positive triples, Vieta moves, Markoff's theorem, tree, coprimality | ownership statement; the layers use the pinned names |
| Scope and ownership | GeometryOfNumbersAndQuadraticArithmetic | yes, on main | yes | no section cited, none needed |

Downstream use: Markov's theorem (5.2, the README's capstone), 4 clauses: `lagrangeSpectrum` → 2.1; `markovSpectrum` → 3.1 on `TauCeti.BinaryQuadraticForm ℝ`; `markovNumbers` → 5.1 on `TauCeti.positiveMarkoffTriples`; `markovNumberValue` → 5.1. In `Suggested.lean`.
Downstream use: Perron's formula (2.4), 4 clauses: `lagrangeValue` → 2.1; the tail `cfValue (Real.partQuot ξ (n + 1 + ·))` → 1.1 with Tau Ceti's `Real.partQuot`; `Real.convDen` → Tau Ceti; irrationality → hypothesis. In `Suggested.lean`.
Downstream use: closedness (4.1), 2 clauses: both spectra → 2.1, 3.1; topology of `ℝ` → Mathlib. In `Suggested.lean`.

- Source locators read against the text: 50 in Gyoda (Chapters 1–8), 7 in Zhang (Definitions 13, 14, Lemmas 41, 44, Theorems 43, 45, Corollary 47; Theorem 46 through its proof), 5 in Matheus (Definitions 4, 6, 8, Proposition 21, (1.4)–(1.5)). All 15 sampled targets are covered.
- Library declarations opened at the pins: 7 in Mathlib and 22 in Tau Ceti, each in the file the supplier contract names; `TauCeti.BadlyApproximable`, `Real.partQuot`, `Real.convDen`, `Real.convErr`, `TauCeti.positiveMarkoffTriples`, `eval_smul` and `T_smul` read in full.
- Duplication by object: no Lagrange or Markov value, spectrum, infinite continued-fraction value, complete quotient, Perron identity or periodicity theorem in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved on main: 8 (table above). Dependency check: `depcheck: 155 roadmaps, 801 edges, 0 problem(s)`; no change outside the folder.
- Elaboration: 21 `sorry` warnings and nothing else. The file has no `variable` line, so no binder can be lost; the 35 elaborated types were compared with the README statements, no change.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`, `norm_num`): none of the 21 theorems closes.
- Outside credits: 18 of the 19 names of the Prior work section found at the commits given (8 files opened); `HallRay.hall_ray` is `Set.Ici (6 : ℝ) ⊆ spectrum` and both hall-ray files are free of `sorry`.
- Headline theorems (Perron's formula, the bi-infinite descriptions and `𝓛 ⊆ 𝓜`, closedness, Markov's theorem): all stated in `Suggested.lean`. Automatic checks: all passed at this head.

Overlap check: read RotationDiscrepancy, Equidistribution, MaximallyEvenSetsAndWellFormedScales, DimensionOfMeasuresAndDigitSets, and HilbertModularSurfaces §2.2; nothing shared. RotationDiscrepancy and Equidistribution own the partial quotients and convergent data that the pinned Tau Ceti declares and this roadmap imports; HilbertModularSurfaces §2.2 treats the minus (Hirzebruch–Jung) continued fraction, a different expansion from the regular one of 1.3.

Filed text: none found.

Source independence: 19 passages compared with 3 sources, none shared; largest share Gyoda, 76 of 93 numbered locators in the layers; contents compared with Gyoda: independent (Layers 1, 2, 3, 5 draw on Chapters 2, 3, 4, 8 in that order, which the *Needs:* lines of 2.3, 3.4 and 5.2 force; the scopes differ: 2.2 and 2.5 are the roadmap's own, 3.5 is taken from Chapter 3, Layer 4 is from Zhang, Chapters 5–7 give no layer).

Research link: Markov's theorem (1879–80) and Perron's formula (1921), as in Cusick–Flahive 1989 and Gyoda 2026, whose generalized Markov spectra extend 5.1–5.2; closedness as in Zhang 2024 after Cusick–Flahive; the dynamical study of the spectra in Matheus 2018 (Moreira's dimension results). Rests on the README's sources, which were read.

Scope: mainstream mathematics — number theory. Headline targets are in Cusick–Flahive, The Markoff and Lagrange Spectra, AMS Mathematical Surveys and Monographs 30, 1989 (library and AMS catalogue records), and Matheus, Springer Lecture Notes in Mathematics 2213, 2018, pp. 259–291 (publication record); Gyoda and Zhang are arXiv preprints restating them. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Gyoda arXiv:2609.28097v1: the text read is v2 (14 December 2026), the version the archive now serves; every number the README cites has the cited content there.
- Zhang, Theorem 46: the text read is an OCR and the line of the statement is garbled; it was read through Definition 14 and its proof.
- Cusick–Flahive, Chapter 3, Theorem 2 (cited in 4.2 through Zhang): the book was not read; Zhang's proof of Theorem 46 names it.
- `Freiman.ray_subset_markov_of_check` in K-Yamada-2002/verify-freiman-constant: the repository has 20 files under `Lean/Freiman` at the commit and the README names none; not opened.
- The section check is unavailable in this checkout and was not run; the *Needs:* lines were read by hand (no cycle: 4.1 needs 4.2, 5.3 needs 4.1, nothing needs a later section otherwise).
- That no Lean development anywhere proves Markov's theorem on the spectra: a negative that was not checked beyond the repositories the README names.

## Source issues

- none

## For the human reviewers

- Scope. Hall's lemma and Hall's ray are left out because K-Yamada-2002/hall-ray proves them on its own carrier (`HallRay/Theorems/HallRay.lean`); that library is no dependency, and no Tau Ceti roadmap states `[6, ∞) ⊆ 𝓛` (README, Scope and ownership).
- Scope. The main source, Gyoda arXiv:2609.28097 (2026), is a preprint carrying 76 of 93 numbered locators; the README cites no refereed text directly. The theorems are classical (Cusick–Flahive, AMS 1989).
- Arrangement. Layers 1, 2, 3, 5 draw on Gyoda's Chapters 2, 3, 4, 8 in that order; the route of 5.2 lists the propositions of Gyoda's Section 8.3 in the order of its proof.
- Licence. Three names coincide with outside files the README credits: `cfValue` (Rule30PrizeKit, `equivalents/Rule30Equivalents/Lagrange.lean`), `markovValue` and `markovSpectrum` (verify-freiman-constant, `Lean/Berstein/Markov.lean`). Carriers and statements differ.

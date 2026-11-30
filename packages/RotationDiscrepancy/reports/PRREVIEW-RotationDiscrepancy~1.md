# Review of RotationDiscrepancy (pull request #3248 at 199e365)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings. In `Suggested.lean` the three golden-ratio statements (1.4 and both of 3.5) do not mention the golden ratio at all: `φ` is not in scope as notation, so Lean binds it as an arbitrary real, and each statement is then false. The opening summary also states the partial-quotient bound under the hypothesis `q_l ≤ N`, which is the wrong direction and is refuted by the roadmap's own example. There are three small corrections and three format notes, none blocking. For the humans: Niederreiter's book, which carries two thirds of the locators, could not be read from a legal place, so Layer 3's locators and the arrangement check against it are open.

## R01 (P1) — The three golden-ratio statements of `Suggested.lean` quantify over an arbitrary real `φ` and are false as elaborated

An implementer who discharges these three `sorry`s is asked to prove false statements, and the acceptance test does not contain the golden rotation it advertises. Mathlib's notation `φ` for `Real.goldenRatio` is scoped (`scoped[goldenRatio] notation "φ"`, `Mathlib/NumberTheory/Real/GoldenRatio.lean` line 41), and the file opens only `Real` (`open scoped Real`, line 51). With auto-bound implicits on, `φ` becomes a variable. Elaborating a copy of the file and printing the types gives

- `partQuot_goldenRatio : ∀ {φ : ℝ} (k : ℕ), partQuot φ k = 1` (line 198),
- `IsOstrowskiRep.goldenRatio_apply : ∀ {φ : ℝ} {b : ℕ →₀ ℕ}, IsOstrowskiRep φ b → …` (line 111),
- `natCast_mul_starDiscrepancy_fract_goldenRatio_lt : ∀ {φ : ℝ} {N : ℕ}, 0 < N → …` (line 202).

Each is false. For the first, the README's own Check in 1.1 has `partQuot √2 k = 2`. For the second, take `φ = √2` and `b` the single digit `b₀ = 1`: it is a representation of `1` (`1 < q₁ = 2`), `Nat.zeckendorf 1 = [2]`, so the right side at `k = 0` is `0` while `b 0 = 1`. For the third, take `φ = 0`: all points are `0`, `N D*_N = N`, and at `N = 20` the claim reads `20 < (2/log 2) log 21 = 8.78`. The module docstring's line "`φ = Real.goldenRatio`" (line 41) is likewise not what the file does.

The smallest change: add `open scoped goldenRatio` next to `open scoped Real` (with it, the first statement elaborates to `∀ (k : ℕ), partQuot φ k = 1` with `φ` the constant; I checked this on the copy), or write `Real.goldenRatio` in the three statements.

## R02 (P2) — The summary states the partial-quotient bound under `q_l ≤ N`; the hypothesis needed is `N < q_{l+1}`

The summary is where a reader takes the headline from, and as written it is false. The sentence (lines 27–28) reads: "this is at most `a₁ + ⋯ + a_{l+1}` when `q_l ≤ N`". Every `N ≥ 1` has `q₀ = 1 ≤ N`, so this would bound the digit sum by `a₁`. For the golden ratio and `N = 100` the digit sum is `6` (the Check of 3.3) and `a₁ = 1`; indeed `100 D*₁₀₀ = 2.078 > 1` already. Target 3.3 has it right: the digits must sit at indices at most `l`, that is `N < q_{l+1}`.

Replace "when `q_l ≤ N`" by "when `N < q_{l+1}`" (or "where `q_l ≤ N < q_{l+1}`").

## C01 — The sentence on Schmidt's theorem in the summary reads as the opposite of the theorem

Lines 33–34 say that "no sequence in `[0, 1)` does better than a constant times `log N / N` infinitely often". Read literally this says `D_N < c log N / N` cannot happen for infinitely many `N`, which is not Schmidt's theorem and is not true: nothing prevents a sequence from being below the threshold at infinitely many `N`. The theorem, stated correctly in the closing section (line 369), is that every sequence has `N D_N > c log N` for infinitely many `N`. Would "every sequence in `[0, 1)` has `D_N` at least a constant times `log N / N` for infinitely many `N`" do?

## C02 — Twelve supplier declarations are cited from a Tau Ceti later than the pin, where the owner on main is Equidistribution Layer 3

The supplier contract (lines 440–449) and the *Needs:* lines of 1.1, 1.3, 1.4, 3.2 and 3.5 cite `Real.convDen`, `Real.convDen_one`, `Real.convDen_add_two`, `Real.strictMono_convDen_succ`, `Real.isCoprime_convNum_convDen`, `Real.abs_convErr_lt_inv_convDen_succ`, `exists_nat_partDens_get?_eq`, `TauCeti.partDens_of_goldenRatio`, `TauCeti.den_convergent_goldenRatio` and three more. None of them is in the pinned Tau Ceti (`2fd255d`): its `NumberTheory/DiophantineApproximation/ContinuedFractions.lean` stops at `Real.abs_sub_convergent_le`, `Real.monotone_den_convergent`, `Real.fib_succ_le_den_convergent`, `Real.tendsto_den_convergent` and `Irrational.not_of_terminatedAt`. The README says so itself ("not yet at the roadmap's pin"), but a reader checking the contract at the pin finds nothing, and the sentence dates the text.

These objects have an owner on main: Equidistribution §3.1 (integer data: `ContFrac.convDen`, the recurrence with a natural partial quotient, coprimality, strict monotonicity from index 1), §3.2 (`ContFrac.abs_convErr_lt_inv_convDen_succ`) and §3.5 (the golden ratio, `convDen φ n = Nat.fib (n + 1)`). Cite those sections as the supplier in the *Needs:* lines and in "From TauCetiRoadmap.Equidistribution", and keep the Tau Ceti names only for what the pin has.

## C03 — Target 1.4 needs the first target of 3.5, while Layer 1 says it depends on no other layer

The *Needs:* line of 1.4 (line 155) uses "`partQuot φ k = 1` (3.5)", and "How to read the build" says Layer 1 uses only the recurrence. `partQuot_goldenRatio` is a statement about Layer 1's `partQuot` with no Layer 3 input, so an implementer of Layer 1 has to reach forward for it. Moving that one bullet to 1.1 or 1.4, and citing it from 3.5, would make the order of the layers the order of the build.

## N01 — Imports

`Suggested.lean` imports eight `Mathlib.<submodule>` files and has no `import Mathlib` line; the house form is the single line `import Mathlib` followed by the two `TauCeti.*` modules. (The description explains the memory limit that led to this.)

## N02 — Wording that dates the text

"not yet at the roadmap's pin" (line 441), "not yet in Tau Ceti" (line 457), "the open roadmap" (lines 399, 401, 405), "each computed for this roadmap" (line 52) and the heading "do not implement" (line 367) describe a moment or address a worker; a README is read later and by mathematicians.

## N03 — A declaration in the library's namespace

`_root_.TauCeti.BadlyApproximable.exists_natCast_mul_starDiscrepancy_fract_le_log` (line 190) is declared under `TauCeti.`, outside `TauCetiRoadmap.RotationDiscrepancy`; the dot notation is convenient, but a roadmap file otherwise declares only inside its own namespace.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 recurrence, `partQuot` | √2, φ; index shift | √2: `q = 1,2,5,12,29,70`, `a = 2`; φ: `q = 1,1,2,3,5`; `q₁ = a₁` | true for irrational ξ | none |
| 1.1 `partQuot_goldenRatio` (Lean) | φ := √2, φ := 0 | elaborated type `∀ {φ : ℝ}`; `partQuot √2 k = 2 ≠ 1` | false as elaborated | R01 |
| 1.2 `isOstrowskiRep_iff` | both directions by induction; `a₁ = 1`; √2 `(1,0,2)`, `(1,2)` | `(1,0,2)`: sums `1<2, 1<5, 11<12`; `(1,2)`: `5 < 5` fails; `a₁=1` forces `b₀=0` | true | none |
| 1.3 existence, uniqueness, leading index | N = 0; √2 N = 28; k = 0; `q₀ = q₁` | `28 = 2·12+2·2`; `q₉(√2) = 2378`; `5 = 1+2·2 = 5` without (iii); N=1, a₁=1: digit at l=1 | true | none |
| 1.4 Zeckendorf | README statement with φ; N = 100; k = 0 | digits at 10, 5, 3; `zeckendorf 100 = [11,6,4]`; `1 ∉` list so `b 0 = 0` | README true; Lean false (φ := √2, `b₀ = 1`) | R01 |
| 2.1 Denjoy–Koksma | q = 1; equality `|θ| = 1/q`; rational α; non-coprime; sawtooth q = 13 | sup `0.7013 ≤ 2`; tent at `3/9`: sum `2.99991`, error `2.91 > 2`; q=100: `2.2985 > 2`; 5 of 13 points | true; false variants fail as claimed | none |
| 2.2 at convergent denominators | k = 0; rational α (terminating) | `|α − ⌊α⌋| < 1`; terminated: error `0`; pin has `abs_sub_convergent_le` for every real | true for every real α | none |
| 3.1 concatenation | `(0)`, `(1/2)`; M = 0; points outside [0,1) | `D* = 1, 1/2, 1/2`: `1 ≤ 3/2`; empty: equality | true | none |
| 3.2 one block | φ k=5; √2 k=3; k=0; 8 irrationals, q ≤ 400, n ∈ {0,1,2,7,100,12345} | `1.3901 < 1.6154`; `1.3238 < 1.4138`; worst ratio `0.991` | true on all instances | none |
| 3.3 digit bound and quotient bound | φ N=100; √2 N=28; 8 irrationals, N ≤ 119 and 200, 333, 500; tight case φ digits at 1,3,5 | `2.0776 < 6 ≤ 11`; `1.4222 < 6 ≤ 8`; `6 ≤ 6`; all pass | true | none |
| 3.4 `G(K)` bound | induction step; K = 1, 3, 4; K = 0; α = 1/3 + 10⁻⁹ | `(m+1)/log(m+1)`: 2.885, 2.731, 2.885, 3.107; `N+1 ≥ (b+1)(r+1)`; `998.99` vs `23.10` | true; K = 0 vacuous | none |
| 3.4 badly approximable | rational α; definition at pin | pin's definition includes `Irrational ξ`; rational α would give `N D* ~ N/q` | true | none |
| 3.5 golden bound | N = 1, 2, 5, 8, 13, 100, 1000; Lean with φ := 0 | `1, 1, 1, 1.390, 1, 2.078, 1.347` vs `2, 3.17, 5.17, 6.34, 7.61, 13.32, 19.93`; φ:=0: `20 > 8.78` | README true; Lean false | R01 |
| Summary, quotient bound | φ, N = 100, l = 0 | digit sum `6`, `a₁ = 1`, `100 D* = 2.078` | false as written | R02 |
| Summary, Schmidt | literal reading | closing section states it correctly | misleading | C01 |

- Source locators checked against the text: 6 (CP line 96 and lines 134–138; Huv lines 57–63; dF lines 168–171; MS lines 45–63 and 64–68). All support the statements; the roadmap's removal of irrationality in Layer 2 is its own and I checked the argument (one orbit point per closed arc of length `1/q`, including `|θ| = 1/q`).
- Library declarations opened at the pin: 14 (Tau Ceti `ContinuedFractions.lean` lines 62, 128, 135, 143, 151; `BadlyApproximable.lean` line 62; Mathlib `BoundedVariation.lean` lines 187, 404; `Periodic.lean` line 344; `Zeckendorf.lean` lines 52, 122, 138, 175; `GoldenRatio.lean` line 41).
- Cross-roadmap citations resolved: ProbabilisticAndMetricNumberTheory §2.7 (definition and the four named targets; the `Suggested.lean` copy of `starDiscrepancy` agrees with that roadmap's file) and §4.10, on main and at the head of its open revision; DiophantineApproximationAndTranscendence §0.6; DiophantineApproximationAndTranscendencePartII Layer 3; Equidistribution Layers 3 and 4.
- Dependency check: `depcheck: 45 roadmaps, 387 edges, 0 problem(s)`; the roadmap is not in the merge order yet and is placed after its last supplier.
- Elaboration: a copy of `Suggested.lean` elaborates with 16 `sorry` warnings and no error; `#check` of the three golden-ratio statements gave the types quoted in R01. No section binder is lost elsewhere; the other 13 theorem signatures agree with the README.
- One-tactic probe: `simp` with the definitions unfolded closes none of `convDen_add_two_eq`, `add_mul_starDiscrepancy_append_le`, `support_subset_range_iff`, `partQuot φ k = 1` (with the real `φ`); `denjoyKoksma_convDen` does not follow by one `exact`. Nothing is padding at the pin.
- Duplication: the pinned Mathlib and Tau Ceti have no Ostrowski numeration, Denjoy–Koksma inequality or star discrepancy (Tau Ceti's "discrepancy" files are graph and hypergraph regularity). No open roadmap or roadmap on main states them for `{nα}`.
- Overlap check: read Equidistribution, DiophantineApproximationAndTranscendencePartII, ProbabilisticAndMetricNumberTheory (main and open revision), QuasiMonteCarloSparseGridsAndTractability, SturmianWordsAndThreeDistances, DimensionOfMeasuresAndDigitSets; shared objects: the convergent denominators (owner Equidistribution §3.1, see C02) and the star discrepancy (owner ProbabilisticAndMetricNumberTheory §2.7, cited); nothing else shared.

Source independence: 7 passages compared with 4 sources (CP, Huv, dF, MS), none shared; largest share Nie, 14 of 21 locators; contents of Nie could not be read, so the arrangement was not compared with it (Layers 1 and 2 rest on other sources; Layer 3 cites one theorem and two corollaries of Nie).

Research link: Layer 3 is Niederreiter (1992), Theorem 3.3 and Corollaries 3.4–3.5, as the README cites them (text not read). Layer 2 is the Denjoy–Koksma inequality as used by Huveneers (arXiv 0712.2731), Conze–Piękniewska (arXiv 1209.3798) and de Faveri (arXiv 2002.01076), read; Layer 1 is Ostrowski numeration as in Mittal–Sharma (arXiv 2409.06232), read.

## Not verifiable

- Nie (Niederreiter, SIAM 1992): Proposition 2.4 p. 15, the remark p. 24, Theorem 3.3 pp. 26–27, Corollaries 3.4–3.5 pp. 27–28, (3.2)–(3.3) p. 28, notes p. 44. The publisher's page refused access and no legal copy was found; the statements of 3.1–3.5 were checked by proof and by computation, not against the text.
- AS (Allouche–Shallit, Theorem 3.9.1) and Herman (p. 73, VI.3.1): cited through MS, Huv and dF, which were read; the books were not.
- Kuipers–Niederreiter p. 115 (3.1), Schmidt 1972, Schoißengeier 1984, Ostrowski 1922: not read.
- The aggregate figures of the bulk Checks (109 pairs, 477 values of N, ratios 0.65, 0.79, 0.998, 1.47): not reproduced exactly; a smaller run (8 irrationals, the ranges in the table) found no violation and a worst ratio 0.991 in 3.2.

Automatic checks set aside as false positives: the three names `starDiscrepancy_bounds`, `starDiscrepancy_perm`, `starDiscrepancy_perturb` flagged as undeclared names of this roadmap are targets of ProbabilisticAndMetricNumberTheory §2.7, cited as a supplier's.

## Source issues

- none

## For the human reviewers

- **Not tested.** Nie carries 14 of the README's 21 locators (all of Layer 3); its text and table of contents could not be read legally, so wording and arrangement were not checked against it.
- **Licence.** The description says the author worked from a PDF of Niederreiter's book with an OCR text layer and does not say where the copy came from; the book is a SIAM publication behind the publisher's access control.
- **Scope.** The description states that no subject-area expert has read the roadmap and asks whether Denjoy–Koksma without irrationality and with `eVariationOn f (Set.Icc 0 1)` is the wanted form; I found the statement true as written (table, 2.1).

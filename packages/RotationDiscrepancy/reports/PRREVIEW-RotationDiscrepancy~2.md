# Review of RotationDiscrepancy (pull request #3248 at a9a0ff5)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. Both findings of the previous review are repaired: the three golden-ratio statements of `Suggested.lean` now elaborate with `Real.goldenRatio`, and the summary states the partial-quotient bound under `N < q_{l+1}`. There are three small corrections (two sentences that still place Equidistribution's convergent data in Tau Ceti, the pull request's description, one rounded value) and two format notes, none blocking. For the humans, as before: Niederreiter's book, which carries two thirds of the locators, could not be read from a legal place.

## C01 — Two sentences still say that the convergent errors and the continued fraction of the golden ratio are in Tau Ceti

The supplier contract now gives these to Equidistribution §3.1, §3.2 and §3.5, and "From Tau Ceti" no longer lists them, but two sentences were left as they were, so the README answers the question "where do I find `convErr`?" in two ways. The Dependencies paragraph of Layer 3 (lines 359–360) reads "Tau Ceti: convergent errors, `TauCeti.BadlyApproximable`, the continued fraction of the golden ratio", and the scope section (lines 398–399) says that convergents, their errors and the golden ratio "are Equidistribution Layers 3 and 4 and are in Tau Ceti". The pinned Tau Ceti has no `convDen`, no `convErr` and no continued fraction of the golden ratio: a search of its sources finds the first two names in no file, and its `NumberTheory/DiophantineApproximation/ContinuedFractions.lean` stops at the five declarations the contract lists.

In the Dependencies paragraph, would "Tau Ceti: `TauCeti.BadlyApproximable`, `Real.fib_succ_le_den_convergent`. Equidistribution §3.1 and §3.2: coprimality and the convergent error." do? In the scope section, drop "and are in Tau Ceti".

## C02 — The pull request's description still names Tau Ceti's `Real.convDen` as the supplier of the convergent denominators

A reader of the description is told of a supplier the head no longer has and is not told of the one it gained. Under "Boundaries": "Convergent denominators are Tau Ceti's `Real.convDen`"; under "Not checked": "`Suggested.lean` copies `Real.convDen` locally because the roadmap's Tau Ceti pin predates it." At this head the README and the Lean file cite `ContFrac.convDen` of Equidistribution §3.1, and Equidistribution §3.1, §3.2 and §3.5 are a supplier (the recurrence, coprimality, strict monotonicity, the error bound, the golden ratio), which the description's only sentence on Equidistribution ("Nothing here needs them", of Weyl's criterion) does not say.

Text that would be right: "Convergent denominators are `ContFrac.convDen` of Equidistribution §3.1; their recurrence, coprimality and strict monotonicity (§3.1), the error bound (§3.2) and the continued fraction of the golden ratio (§3.5) are consumed from there. `Suggested.lean` carries a copy of `ContFrac.convDen`, which is not at the pin."

## C03 — The Check of 3.5 gives `1000 D*₁₀₀₀(φ) = 1.348`; the value is `1.347`

In the first Check of 3.5 (line 352) the last of the seven values is off in the third decimal: with 50-digit arithmetic `1000 D*₁₀₀₀(φ) = 1.34748…`. The other six values agree with mine, and the bound `19.93` is not affected. Replace `1.348` by `1.347`.

## N01 — Imports

`Suggested.lean` still imports eight `Mathlib.<submodule>` files and has no `import Mathlib` line; the house form is the single line `import Mathlib` followed by the two `TauCeti.*` modules. (The description explains the memory limit that led to this.)

## N02 — Target 3.5 has no *Needs:* line

With `partQuot_goldenRatio` moved to 1.4, the golden bound of 3.5 (line 348) no longer shows what it rests on. A line "*Needs:* `natCast_mul_starDiscrepancy_fract_lt_of_partQuot_le` (3.4) with `K = 1`, and `partQuot_goldenRatio` (1.4)" would say it.

## Previous findings

- R01 — repaired: `open scoped Real goldenRatio` (line 51); the three statements elaborate with `Real.goldenRatio`, e.g. `partQuot_goldenRatio : ∀ (k : ℕ), partQuot Real.goldenRatio k = 1`.
- R02 — repaired: "this is at most `a₁ + ⋯ + a_{l+1}` when `N < q_{l+1}`" (lines 27–28); checked on φ and √2 for `N < 400` and `N = 1000`.
- C01 — repaired: "every sequence in `[0, 1)` has `D_N` at least a constant times `log N / N` for infinitely many `N`" (lines 33–34), in agreement with the closing section.
- C02 — partly repaired: the *Needs:* lines and the contract now cite Equidistribution §3.1, §3.2, §3.5, each resolved on main; two sentences still say "in Tau Ceti" (C01 of this report).
- C03 — repaired: `partQuot_goldenRatio` is a target of 1.4, needing `ContFrac.goldenRatio_partDens` of Equidistribution §3.5; "How to read the build" names the golden ratio in 1.4.
- N01 — not repaired: the eight `Mathlib.<submodule>` imports stand (N01 of this report).
- N02 — repaired: "not yet at the roadmap's pin", "the open roadmap", "each computed for this roadmap" and "do not implement" are gone.
- N03 — repaired: the statement is `exists_natCast_mul_starDiscrepancy_fract_le_log_of_badlyApproximable`, inside the roadmap's namespace, under the same name in 3.4.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Summary, quotient bound `Σ(b_k+1) ≤ a₁+⋯+a_{l+1}` when `N < q_{l+1}` | φ, √2; all `N < 400`, `N = 1000`, `l` least; tight case `N = 1` | φ: `N=100` `6 ≤ 11`, `N=1000` `4 ≤ 16`, `N=1` (`l=1`) `2 ≤ 2`; √2: `N=100` `6 ≤ 12`, `N=1` `2 ≤ 2` | true | none |
| Summary, Schmidt sentence | against the closing section | both say `N D_N > c log N` for infinitely many `N` | consistent | none |
| 1.1 recurrence, now needing Equidistribution §3.1 | √2, φ; supplier's proviso | √2: `5 = 2·2+1`, `12 = 2·5+2`; φ: `2 = 1·1+1`; §3.1 has `a_{n+2} : ℕ` under non-termination, discharged for irrational ξ | true; supplier states it | none |
| 1.3 *Needs:* strict monotonicity of §3.1 | φ at index 0; ξ = 1/2 | φ: `q₀ = q₁ = 1`, strict only from index 1, as §3.1 says; `1/2`: `q₁ = q₂ = 2` | supplier statement matches use | none |
| 1.4 `partQuot_goldenRatio` | elaborated type; φ; √2 as control | `∀ k, partQuot Real.goldenRatio k = 1`; quotients of φ `1,1,1,…`; of √2 `2,2,…`; `⌊1⌋₊ = 1` from §3.5 | true | none |
| 1.4 `IsOstrowskiRep.goldenRatio_apply` | elaborated type; `N = 1, 2, 100, 1000`; `k = 0` | digits at `{1}`, `{2}`, `{3,5,10}`, `{6,15}`; `zeckendorf 1 = [2]`, `100 ↦ [11,6,4]`; `b₀ = 0` always, `1 ∉` list | true | none |
| 3.2 *Needs:* `ContFrac.abs_convErr_lt_inv_convDen_succ` (§3.2) | φ `k = 5`; ξ = 1/2 as control | `|8φ − 13| = 0.0557 < 1/13 = 0.0769`; `1/2`, `n = 0`: `1/2 < 1/2` false, so irrationality needed, as 3.2 assumes | supplier states what is used | none |
| 3.4 badly approximable (renamed) | elaborated type; rational α | `BadlyApproximable α → ∃ C, ∀ N ≥ 2, N D*_N ≤ C log N`; pin's definition includes irrationality | true; README and Lean names agree | none |
| 3.5 golden bound | elaborated type; `N = 1, 2, 100, 1000`; all `N < 400` | `1, 1, 2.0776, 1.3475` vs `2, 3.17, 13.32, 19.93`; no violation | true; `1.348` in the Check should be `1.347` | C03 |

The rows of the previous review for the untouched statements (1.2, 1.3, 2.1, 2.2, 3.1, 3.3, 3.4 with `G(K)`) stand as in the previous review, of `199e365`.

- Source locators checked against the text: 0 new; the change adds or alters no source locator (the seeded sample's targets 1.1, 1.3, 1.4, 3.2, 3.4, 3.5 changed only in *Needs:* lines, names and placement).
- Library declarations opened at the pin: Mathlib `NumberTheory/Real/GoldenRatio.lean` line 41 (`scoped[goldenRatio] notation "φ"`); Tau Ceti `NumberTheory/DiophantineApproximation/BadlyApproximable.lean` lines 62, 76; a search of the pinned Tau Ceti for `convDen`, `convErr` (no file).
- Cross-roadmap citations resolved on main: Equidistribution §3.1 (definition of `ContFrac.convDen`, recurrence with a natural partial quotient, coprimality, strict monotonicity from index 1), §3.2 (`ContFrac.abs_convErr_lt_inv_convDen_succ`), §3.5 (`ContFrac.goldenRatio_partDens`, `ContFrac.convDen_goldenRatio`); all present with the statements cited. `convDen` in `Suggested.lean` has the same body as Equidistribution's.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line. Equidistribution and ProbabilisticAndMetricNumberTheory are on main.
- Elaboration: `Suggested.lean` elaborates with 16 `sorry` warnings and no error. `#check` of the five changed or moved statements on a copy gave the types in the table; no binder lost.
- One-tactic probe on the moved statement: `simp [partQuot]`, `rfl` and `decide` do not close `partQuot Real.goldenRatio k = 1`; it is not padding at the pin.
- Nothing changed outside the folder.
- Overlap check: read Equidistribution, ProbabilisticAndMetricNumberTheory, DiophantineApproximationAndTranscendencePartII (main), CircleHomeomorphismsAndDenjoy, QuasiMonteCarloSparseGridsAndTractability, SturmianWordsAndThreeDistances (open); shared objects: the convergent denominators (owner Equidistribution §3.1, cited), the star discrepancy (owner ProbabilisticAndMetricNumberTheory §2.7, cited). CircleHomeomorphismsAndDenjoy §2.2 states Denjoy–Koksma for circle homeomorphisms with irrational rotation number against the invariant measure, and its scope section leaves the inequality for rotations by an arbitrary real `α` and the discrepancy of rotations untreated: that statement is owned here only.

Source independence: changed passages only: 7 changed passages read (the two summary sentences, the *Needs:* lines of 1.1, 1.3, 1.4 and 3.2, the contract for Equidistribution); none carries a source locator or follows a source's wording, and they were compared with 0 sources; largest share Nie, 14 of 21 locators, text and contents not readable; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 3 is Niederreiter (1992), Theorem 3.3 and Corollaries 3.4–3.5, as the README cites them (text not read). Layer 2 is the Denjoy–Koksma inequality as used by Huveneers (arXiv 0712.2731), Conze–Piękniewska (arXiv 1209.3798) and de Faveri (arXiv 2002.01076), read; Layer 1 is Ostrowski numeration as in Mittal–Sharma (arXiv 2409.06232), read.

## Not verifiable

- Nie (Niederreiter, SIAM 1992): Proposition 2.4 p. 15, the remark p. 24, Theorem 3.3 pp. 26–27, Corollaries 3.4–3.5 pp. 27–28, (3.2)–(3.3) p. 28, notes p. 44: no legal copy, as in the previous review; the statements were checked by proof and by computation, not against the text.
- AS (Theorem 3.9.1), Herman (p. 73, VI.3.1), Kuipers–Niederreiter p. 115, Schmidt 1972, Schoißengeier 1984, Ostrowski 1922: not read.
- The aggregate figures of the bulk Checks (109 pairs, 477 values of `N`, the ratios): not reproduced exactly; unchanged since the previous review.

Automatic checks set aside as false positives: the three names `starDiscrepancy_bounds`, `starDiscrepancy_perm`, `starDiscrepancy_perturb` flagged as undeclared names of this roadmap are targets of ProbabilisticAndMetricNumberTheory §2.7, cited as a supplier's.

## Source issues

- none

## For the human reviewers

- **Not tested.** Nie carries 14 of the README's 21 locators (all of Layer 3); its text and table of contents could not be read legally, so wording and arrangement were not checked against it.
- **Licence.** The description says the author worked from a PDF of Niederreiter's book with an OCR text layer and does not say where the copy came from; the book is a SIAM publication behind the publisher's access control.
- **Scope.** The description states that no subject-area expert has read the roadmap and asks whether Denjoy–Koksma without irrationality and with `eVariationOn f (Set.Icc 0 1)` is the wanted form; the previous review found the statement true as written.

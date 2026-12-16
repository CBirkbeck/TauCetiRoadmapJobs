# Review of AnalyticNumberTheoryPartIII (pull request #6696 at 9fa97cc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 87 changed lines since `2eed295`. Checked: the repair of the previous review's finding (§8.2a is gone and the Scope cites RiemannHypothesisStatementsAndConsequences §3.2a with its four Tau Ceti declarations), the *In Tau Ceti:* lines of 13.1 and 13.2 against the pinned Tau Ceti name by name, the rewritten Erdős 392 locators against the source, the shortened `Suggested.lean` (it elaborates with only `sorry` warnings), the dependency check and the description. No finding remains, so this folder is accepted. There is one small correction (the description still announces §8.2a and calls the files identical to the parent pull request's) and one format note on untouched text, neither blocking; nothing is left for a human to decide.

## C01 — The description still announces §8.2a, which this head does not contain

The description says "One section each: Hadamard's three-circles theorem (AnalyticNumberTheoryPartIII §8.2a)", and its title and second paragraph count that section among the "15 published theorems". The head adds no section to this roadmap: the README has no 8.2a, and its Scope ("Not owned here", line 1492) cites RiemannHypothesisStatementsAndConsequences §3.2a for the theorem and says no target here uses it. A reader approving from the description expects a new owner of the three-circles theorem and finds none.

The sentence "The text of all 12 files is carried from #3027, each file byte-identical to its version there except InductionRestriction's README" is also no longer true of this folder: against the parent pull request's head (`5181fd7`) the README differs in 85 lines (the parent still has "### 8.2a Hadamard's three-circles theorem") and `Suggested.lean` in 3.

Text that would be right for this folder: "AnalyticNumberTheoryPartIII adds no section. Its Scope now cites RiemannHypothesisStatementsAndConsequences §3.2a, on `main` and proved in Tau Ceti, for Hadamard's three-circles theorem; 13.1 and 13.2 gain *In Tau Ceti* lines and `Suggested.lean` drops the six Layer 13 declarations they name; the Erdős 392 locators of 13.1 are given by declaration name; the Fejér-means citation reads ToeplitzOperators §1.2. Its two files differ from #3027's, which still carries §8.2a." The count in the title and second paragraph drops by one accordingly.

## N01 — Untouched text: README.md, 54 lines cite a source by a line of a text extraction

Outside the two 13.1 bullets this change rewrote, 54 lines of the README still give locators such as "kontorovichtao-pntplus lines 3096–3101 (Theorems 8.1.1–8.1.2)" (13.1, line 1174) or "helfgottplatt2013 lines 27–31" (13.2, line 1268). A reader holding the published text cannot find a line of an extraction; most of these already carry the theorem number, which alone would do (for Helfgott–Platt, "§1, the third paragraph"). For a separate pull request.

## Previous findings

- R01 of the previous report (§8.2a planned again a theorem owned by RiemannHypothesisStatementsAndConsequences §3.2a and proved at the pin): repaired by its option (a). The README and `Suggested.lean` no longer contain 8.2a or any mention of it under "Owned here", "Downstream consumers" or the module docstring; the one remaining mention is the Scope bullet "Hadamard's three-circles theorem on an annulus … RiemannHypothesisStatementsAndConsequences §3.2a, proved in Tau Ceti (…). No target here uses it."
- C01 of the previous report (the description omits the three-circles overlap): superseded. The overlap is gone, but the description was not rewritten for this head; carried as C01 above.
- C02 of the previous report (Erdős 392 locators four lines off): repaired. The two bullets of 13.1 now read "ieantn-erdos392, the module docstring, with the upper bound `Erdos392.v1.factors_le_n_sq` and the lower bound `Erdos392.v1.factors_le_n_sq_lower`" and "…the upper bound `Erdos392.v1.factors_le_n`"; all three names are declared in `namespace Erdos392.v1` of that file. Its second paragraph (extraction-line locators in untouched text) is carried as N01.
- N01 of the previous report (Robinson's page): moot, since 8.2a and its reference entry are gone.

## Verified sound

| Statement | Instances tried | Values computed (left vs right) | Result | Change |
|---|---|---|---|---|
| Scope bullet: three-circles, cited from RiemannHypothesisStatementsAndConsequences §3.2a and four Tau Ceti names | `f = z − z₀`, radii 1, 2, 4; `r₁ = r₃` | `θ = log 2/log 4 = 1/2`; `2` vs `1^{1/2}·4^{1/2} = 2`; `r₁ = r₃`: `θ = 0`, `M ≤ M` | §3.2a states inequality, positivity, convexity; pin proves all three | none |
| 13.1 definition against `Nat.factorialFactorCount` | `(B, n) = (16, 4)`, `(4, 4)`, `(B, 0)`, `(B, 1)`, `(2, 3)` | `2` (`2·12`); `3` (`2·3·4`, two factors give at most `16 < 24`); `0`, `0` (empty product); junk `0` since prime `3 > 2` | multisets with `a ≤ B`, positivity from `n! ≠ 0`: same object as the README's | none |
| 13.1 asymptotics against `Nat.factorialFactorCount_sq_sub_isLittleO`, `Nat.factorialFactorCount_self_sub_isLittleO` | statements side by side; main terms at `n = 10` | pin: `count(n², n) − (n/2 − n/(2 log n))` and `count(n, n) − (n − n/log n)`, both `=o(n/log n)`; `n = 10`: `5 − 2.17 = 2.83` vs count `4`, `10 − 4.34 = 5.66` vs count `7` | identical to the README bullets | none |
| 13.1 API against the pin | `Nat.factorialFactorCount_le_self`, `Nat.factorialFactorCount_sq_le`, `Nat.antitoneOn_factorialFactorCount` | `n ≤ B → count ≤ n`; `count(B²) ≤ (count(B) + 1)/2 = ⌈count/2⌉`; antitone on `Set.Ici n` | pin hypotheses weaker than the README's `B ≥ max(n, 2)` | none |
| 13.1 Erdős 392 locators | `ieantn-erdos392` module docstring and three definitions | `factors_le_n` (line 62), `factors_le_n_sq` (72), `factors_le_n_sq_lower` (87) in `namespace Erdos392.v1` (52); docstring lines 13–27 names all three | locators by name resolve | none |
| 13.2 definitions against `TauCeti.EvenGoldbachUpTo`, `TauCeti.OddGoldbachUpTo` | `H = 3`, `6`, `30` | vacuous at `3` and `6` (lower limits `4`, `7`); `30 = 7 + 23` | bodies agree with the README | none |
| 13.2 transfer against `TauCeti.oddGoldbachUpTo_of_primeGaps` | Bertrand case `Δ = 2`, `x₀ = 2`, `H = 30`; `Δ = 0` | `(30 − 4)·2 + 4 = 56`, `55 = 3 + 5 + 47`; `Δ = 0`: interval `(x, x]` empty, hypothesis fails | binders and conclusion identical | none |
| 13.2 elementary transfer against `TauCeti.EvenGoldbachUpTo.oddGoldbachUpTo_add_three` | `H = 30` | odd range to `33`: `33 = 3 + 7 + 23` | identical | none |
| Description against the head | this folder's diff; the parent pull request's two files | no heading added; six Lean declarations removed; README differs from the parent's in 85 lines, `Suggested.lean` in 3 | "§8.2a" and "byte-identical" not true of this head | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope, "Not owned here" (three-circles) | RiemannHypothesisStatementsAndConsequences §3.2a | yes, on `main` | yes: inequality, positivity, convexity in `log r`; its Scope owns it | a boundary, no target uses it |
| Scope, "Not owned here" (Fejér means) | ToeplitzOperators §1.2 | yes, on `main` (Layer 1) | yes: Fejér means on circle `L¹` and their `L¹` approximation | replaces the label "T1" |

- **The change.** `README.md` and `Suggested.lean` only; no heading, layer or item removed, retitled or added; 13.1 and 13.2 keep their full statements, routes and Checks.
- **Source locators checked against the text:** 6. `ieantn-erdos392` (lines 13–27, 62, 72, 87); `kontorovichtao-pntplus` Theorems 8.1.1–8.1.2 (lines 3096–3101); `helfgottplatt2013` abstract and §1 (lines 9–10, 27–31); `ieantn-goldbach` (lines 46–73).
- **Library declarations opened at the pin:** 27. The 15 names of the 13.1 line (`TauCeti/NumberTheory/FactorialFactorization/{Basic,Balance,Score,Asymptotics}.lean`, namespace `Nat`), the 8 of the 13.2 line (`TauCeti/NumberTheory/Goldbach.lean`, namespace `TauCeti`), the 4 three-circles names (`TauCeti/Analysis/Complex/Annulus/ThreeCircles.lean`).
- **Cross-roadmap citations resolved:** 2 (table above). No roadmap in this pull request's tree cites an AnalyticNumberTheoryPartIII §8.2a, and no other roadmap file uses the removed Lean names.
- **Automatic checks.** The worker's run passed. The dependency check printed `depcheck: 38 roadmaps, 149 edges, 0 problem(s)`: no UPWARD, CYCLE or `moved:` line. Nothing outside the pull request's own folders changed.
- **Elaboration.** `lake env lean` on `Suggested.lean`: 26 "declaration uses `sorry`" warnings and nothing else; no `set_option`, no `lemma`. No declaration was added or changed; the elaborated signatures of the remaining 31 declarations show no lost binder.
- **Headlines and padding.** The Layer 13 headlines are proved at the pin and named in the module docstring as not restated; no declaration was added, so no one-tactic probe was due.
- **Overlaps.** The parent pull request also changes this README and conflicts with it; the description states the order (this part first, then `main` merged into the parent). The marking of core roadmaps merges cleanly. No id is dropped.

Overlap check: read ZerosOfLFunctions, ArithmeticDirichletSeriesPartII and AnalyticNumberTheoryPartI (the closest by vocabulary), and RiemannHypothesisStatementsAndConsequences §3.2a for the changed Scope bullet; of the objects the change touches, Hadamard's three-circles theorem is owned by RiemannHypothesisStatementsAndConsequences §3.2a and only cited here; nothing else is shared.

Source independence: changed passages only. 5 passages (the two 13.1 bullets, the changed 13.2 line, the new Scope bullet, the new docstring sentence) compared with 3 sources (`ieantn-erdos392`, `helfgottplatt2013`, `ieantn-goldbach`); none shared beyond forced formulas. Largest share: `kontorovichtao-pntplus`, about 29 of 100 source citations. No layer was added, removed or reordered, so the contents were not compared again.

Research link: 10.2 is Ingham's transfer from a zero-free region of width `η` to the error `exp(−c ω(x))`, made explicit by Platt–Trudgian (2020). 13.2 is the prime-ladder step behind the verification of ternary Goldbach (Helfgott–Platt 2013, §1). 13.1 is Erdős problem 392 (Alexeev et al. 2025 for the neighbouring problem). Rests on the README and these sources.

## Not verifiable

- The sampled targets 7.1, 7.2, 7.4, 8.2, 8.3, 9.3, 9.4, 10.1, 10.2, 10.3, 11.3, 11.4 and 12.1 lie in untouched text that the change does not affect; they were not verified again. Only 13.1 and 13.2 of the sample fall in changed text.
- `montgomeryvaughan2007`, `titchmarsh1986`, `iwanieckowalski2004`, `tenenbaum2015`, `apostol1976`, `hardy1949`, `katznelson2004`, `brown1967`: settled as uncertified; not opened, and no changed passage cites them.

## Source issues

- none

## For the human reviewers

- none

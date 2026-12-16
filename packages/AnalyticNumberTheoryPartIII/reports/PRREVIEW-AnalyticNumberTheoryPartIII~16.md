# Review of AnalyticNumberTheoryPartIII (pull request #6696 at 3ec8b4d)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 151 changed lines since `2eed295`. Checked: the new §8.2a (statement, route and Checks recomputed, Robinson's statement read at its page), the *In Tau Ceti:* lines of 13.1 and 13.2 against the pinned Tau Ceti, the shortened `Suggested.lean` (it elaborates with only `sorry` warnings), the dependency check and the description. Changes are needed for one finding. §8.2a is mathematically correct, but it restates Hadamard's three-circles theorem, which RiemannHypothesisStatementsAndConsequences §3.2a on `main` already owns and the pinned Tau Ceti already proves, so after the merge `main` would have two owners for it. There are also two small corrections and one format note, none of them blocking, and nothing for the human reviewers to decide.

## R01 (P2) — §8.2a plans again a theorem that another roadmap on `main` owns and the pinned Tau Ceti proves

Once this merges, `main` has two roadmaps that both claim Hadamard's three-circles theorem. RiemannHypothesisStatementsAndConsequences says in its Scope: "This roadmap owns Hadamard's three-circles theorem (3.2a)". This README now says the same under "Owned here", Layer 8 (line 1431). An implementer reading 8.2a also finds a route and no record that the theorem is done, and `Suggested.lean` calls 8.2a "a general target of complex analysis".

How we know:

- **Same statement as on `main`.** RiemannHypothesisStatementsAndConsequences §3.2a on `main` has the same hypotheses (`0 < r₁ < r₃`, `DiffContOnCl` on the open annulus) and the same three conclusions: the inequality, positivity when `f` is not identically zero, and convexity of `log M` in `log r`. It also adds a disc bound that 8.2a omits.
- **Same text as on `main`.** With `r` written `R`, the route and the four Checks of 8.2a (lines 546–575) match §3.2a's in 430 of 444 words, in order, with one unbroken run of 101 words.
- **Already proved at the Tau Ceti pin (`f98bd9c`).** `TauCeti/Analysis/Complex/Annulus/ThreeCircles.lean` proves all three clauses:
  - `TauCeti.Complex.iSup_norm_sphere_le_rpow_mul_rpow` (the inequality; hypotheses `0 < r₁`, `DiffContOnCl ℂ f (ball z₀ r₃ \ closedBall z₀ r₁)`, `r₁ ≤ r₂ ≤ r₃`);
  - `TauCeti.Complex.iSup_norm_sphere_pos` and `TauCeti.Complex.eqOn_zero_closure_of_iSup_norm_sphere_eq_zero` (positivity);
  - `DiffContOnCl.convexOn_log_iSup_norm_sphere` (convexity, with no nonvanishing hypothesis since `Real.log 0 = 0`).

Either of two repairs would do; the choice is the author's.

- **(a) Cite instead of restating.** Cite RiemannHypothesisStatementsAndConsequences §3.2a and the four Tau Ceti declarations in "Consumed, not redefined". Drop the three-circles clauses from "Owned here", from "Downstream consumers" and from the `Suggested.lean` docstring, and 8.2a goes.
- **(b) Make this the general home.** Bring into this pull request the change from the parent pull request that makes RiemannHypothesisStatementsAndConsequences §3.2a, and its Scope, cite 8.2a. Add to 8.2a an *In Tau Ceti:* line naming the four declarations, as 13.1 and 13.2 now have. Change the docstring sentence so that it says 8.2a is proved at the pin instead of calling it a target.

In both cases §3.2a stays in RiemannHypothesisStatementsAndConsequences: it is a completed item of that roadmap.

## C01 — The description's account of what this part leaves on `main` omits the three-circles theorem

The paragraph headed "One sentence on `main` that this leaves behind" names only GeneralizedRiemannHypothesisFromWindowBounds §6.27. It does not mention that RiemannHypothesisStatementsAndConsequences §3.2a and its Scope keep owning the theorem that §8.2a adds here. A reader approving this part alone would not know about the second owner. Once R01 is repaired, the paragraph would say what was done instead: either that §8.2a now cites §3.2a, or that §3.2a now cites §8.2a.

## C02 — The Erdős 392 locators in the rewritten 13.1 bullets point four lines below their targets

The two bullets of 13.1 that this change rewrites (lines 1213–1218, the locators at 1214 and 1217) cite "ieantn-erdos392 lines 16–21 … 72–75 … 87–89" and "lines 25–26 … 62–65". These numbers are counted in an extraction of `IEANTN/Nodes/Erdos392/v1/Conclusions.lean` whose first four lines are a header, so each is four more than the line number in the file itself. A reader who opens the file at commit `466b41b` at lines 72–75 lands in the docstring of `factors_le_n_sq_lower`, not on `factors_le_n_sq`. The declaration names would be exact: `factors_le_n_sq` (upper bound), `factors_le_n_sq_lower` (lower bound), `factors_le_n` (factors at most `n`).

About 56 other locators in untouched text are numbered the same way, all lines of an extraction (for example `kontorovichtao-pntplus lines 1751–1758` at 8.2, which already gives Theorem 5.3.2). They are for a separate change.

## N01 — Give Robinson's page

8.2a (line 543) and its References entry (line 1780) cite `robinson1944` as "the theorem of its title". The paper states the theorem in its opening paragraph, on p. 795, so "p. 795" would be the exact locator.

## Previous findings

- C01 of the previous report (Layer 13 is proved at the pin, but has no declaration names in the README and is still stated with `sorry`): repaired. 13.1 and 13.2 now end with *In Tau Ceti:* lines (lines 1298 and 1347), their statements are unchanged, and the five Layer 13 declarations have left `Suggested.lean`.
- N01 of the previous report (Robinson's page): not repaired. Line 543 still reads "the theorem of its title"; it is carried as N01.

## Verified sound

| Statement | Instances tried | Values computed (left vs right) | Result | Change |
|---|---|---|---|---|
| 8.2a, inequality | `f = z − z₀` at radii 1, 2, 4; `f = (z − z₀)⁻¹`; `f = 1 + (z − z₀)`; `R₂ = R₁`, `R₂ = R₃` | `2` vs `1^{1/2}·4^{1/2} = 2`; `1/R₂` vs `1/R₂`; `3` vs `√10 ≈ 3.162`; `θ = 0, 1` give `M ≤ M` | true; Checks 1–2 correct | none |
| 8.2a, Check against the exponent linear in `R` | `f = z − z₀`, radii 1, 2, 4 | wrong exponent `1/3`; `2` vs `4^{1/3} ≈ 1.587` | the wrong model fails, as the Check says | none |
| 8.2a, positivity | `f = 0` on the annulus, `1` at `z₀`; `M(R₁) = 0` | `M = 0` on `[R₁, R₃]`, excluded by the hypothesis; `M(R₂) ≤ 0^{1−θ} M(R₃)^θ = 0` for `R₂ < R₃` | true; Check 4 correct | none |
| 8.2a, convexity | `f = e^{z−z₀}`; sub-annulus `[a, c]` | `log M(eᵗ) = eᵗ`, convex; the inequality on `[a, c]` is the chord inequality in `log R` | true | none |
| 8.2a against the Tau Ceti pin | the three Tau Ceti statements named in R01 | `0 < r₁`, `DiffContOnCl` on `ball r₃ \ closedBall r₁`, whose closure is the closed annulus; same conclusions; convexity without nonvanishing | all three clauses proved | R01 |
| 8.2a against RiemannHypothesisStatementsAndConsequences §3.2a (main) | statement, route, Checks side by side, `r ↔ R` | same hypotheses and conclusions; route and Checks agree in 430 of 444 words; §3.2a adds the disc bound | second owner | R01 |
| Three-lines contract (Mathlib pin) | `norm_le_interp_of_mem_verticalClosedStrip'`, `Analysis/Complex/Hadamard.lean` | `l < u`; `DiffContOnCl` on `verticalStrip l u`; `BddAbove` on the closed strip; edge bounds `a`, `b`; conclusion `a^{1−t} b^t` | matches the new bullet | none |
| 13.1 asymptotics against `Nat.factorialFactorCount_sq_sub_isLittleO`, `…_self_sub_isLittleO` | statements side by side; `n = 4`, `B = 16` and `4` | `count(n², n) − (n/2 − n/(2 log n))` and `count(n, n) − (n − n/log n)`, both `o(n/log n)`; `count(16, 4) = 2`, `count(4, 4) = 3` | identical; *In Tau Ceti:* line right | none |
| 13.2 transfer against `TauCeti.oddGoldbachUpTo_of_primeGaps` | binders compared; Bertrand case `Δ = 2`, `x₀ = 2`, `H = 30` | both: gap at naturals `x ≥ x₀`, even to `H`, odd to `x₀ + 4` give odd to `(H − 4)Δ + 4`; here `56` | identical | none |
| Removed `Suggested.lean` definitions against the pin | `EvenGoldbachUpTo`, `OddGoldbachUpTo`, `factorialFactorCount` | Goldbach bodies word for word; count over multisets versus `Fin t → ℕ` with `1 ≤ aᵢ`: equal since `n! ≠ 0` | removal correct, README keeps statements | none |
| Erdős 392 locators (13.1) | extraction header against the file | file line 1 is extraction line 5; cited 72–75 is the file's 68–71; the file's 72–75 is the next docstring | off by four | C02 |
| Description, this folder | diff against the text; compared with the parent pull request's head | one heading added (8.2a), six Lean declarations removed; files identical to the parent's; the `main` leftover is not stated | mostly true | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope, "Not owned here" (Fejér means) | ToeplitzOperators §1.2 | yes, on main (Layer 1) | yes: Fejér means on circle `L¹`, `L¹` convergence | replaces the label "T1" |
| 8.2a | no roadmap (Mathlib only) | — | — | RiemannHypothesisStatementsAndConsequences §3.2a states the same theorem (R01) |

- **The change.** `README.md` and `Suggested.lean` only. No layer or item removed or renumbered; 13.1 and 13.2 keep their statements; the Lake pins are unchanged; `main` has not touched the folder since `2eed295`.
- **Source locators checked against the text:** 6.
  - `robinson1944` p. 795 (lines 7–16, 42);
  - `kontorovichtao-pntplus` Theorems 5.3.2 and 5.3.7 (lines 1751, 1971), spot checks;
  - `ieantn-erdos392` (lines 16–89);
  - `helfgottplatt2013` §1 (lines 9–31);
  - `platttrudgian2020` §1 (lines 17–32).
- **Library declarations opened:** 31.
  - Mathlib: the three-lines theorem (`Analysis/Complex/Hadamard.lean`), `IsCompact.exists_bound_of_continuousOn` (`Analysis/Normed/Group/Bounded.lean`), `AnalyticOnNhd.eqOn_zero_of_preconnected_of_frequently_eq_zero` (`Analysis/Analytic/IsolatedZeros.lean`).
  - Tau Ceti: the five declarations of `Annulus/ThreeCircles.lean`; all 23 names on the two *In Tau Ceti:* lines (`NumberTheory/FactorialFactorization/{Basic,Balance,Score,Asymptotics}.lean`, `NumberTheory/Goldbach.lean`).
- **Cross-roadmap citations.**
  - ToeplitzOperators §1.2 resolves.
  - RiemannHypothesisStatementsAndConsequences was read on `main` (§3.2a, Scope) and at the parent pull request's head, where it cites 8.2a.
  - No roadmap on `main` or at an open head cites the removed Lean declarations.
- **Automatic checks.**
  - The worker's run passed.
  - A rerun flagged only the pull request's six other folders (set aside below).
  - The dependency check printed `depcheck: 38 roadmaps, 149 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
  - Nothing outside the pull request's folders changed.
- **Elaboration.**
  - `lake env lean` on `Suggested.lean`: 26 "declaration uses `sorry`" warnings and nothing else; no `set_option`, no `lemma`.
  - No declaration was added or changed, and the elaborated signatures of the remaining 31 show no lost binder.
- **Overlaps.** The parent pull request (whose files here are identical) and the marking of core roadmaps also change this folder; both merge cleanly. No id is dropped or added twice.

Overlap check: read ZerosOfLFunctions, RiemannHypothesisStatementsAndConsequences and ZeroFreeRegionsAndPrimesInShortWindows. One object the change touches is shared: Hadamard's three-circles theorem, owned on `main` by RiemannHypothesisStatementsAndConsequences §3.2a and claimed here by 8.2a (R01). The other two state three-lines bounds and own nothing the change touches.

Source independence: changed passages only. 7 passages (8.2a's statement, route and Checks; the two 13.1 bullets; the changed 13.2 line; the new docstring sentences) compared with 3 sources (`robinson1944`, `ieantn-erdos392`, `helfgottplatt2013`). No wording shared beyond forced formulas; the longest run is the 5-word "is a convex function of" (`robinson1944` line 11). 8.2a does repeat RiemannHypothesisStatementsAndConsequences §3.2a's text, which is project text, not a source (R01). Largest share: `kontorovichtao-pntplus`, 29 of about 100 source citations. No layer was added, removed or reordered, so the contents comparison accepted at merge stands.

Research link: 10.2 is Ingham's transfer from a zero-free region of width `η` to the error `exp(−c ω(x))`, which Platt–Trudgian (2020, §1, (1)–(2)) make explicit after Pintz. 13.2 is the prime-ladder step behind the verifications of ternary Goldbach (Helfgott–Platt 2013, §1). 13.1 is Erdős problem 392. Rests on the README and these sources.

## Not verifiable

- `titchmarsh1986`, Chapter XIV (the use of 8.2a with Borel–Carathéodory): settled as uncertified; not opened.
- The sampled targets 7.3, 8.1a, 8.2, 8.3, 9.1–9.4, 10.1, 10.3, 11.1, 11.3, 11.4 and 12.1 lie in untouched text that the change does not affect. They were not verified again, beyond the spot checks of 8.2 and 8.3.

Automatic checks set aside as false positives: on the rerun, the check for changes outside the folder flagged the README and `Suggested.lean` of AnalyticNumberTheoryPartI, ArithmeticDirichletSeriesPartII, ExplicitNumberFields, QuasiRiemannHypothesis, InductionRestriction and ZerosOfLFunctions. These are this pull request's own folders, each with a review of its own.

## Source issues

- none

## For the human reviewers

- none

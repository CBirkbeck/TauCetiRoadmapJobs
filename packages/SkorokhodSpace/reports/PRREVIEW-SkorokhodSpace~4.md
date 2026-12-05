# Review of SkorokhodSpace (pull request #3801 at 751a839)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 75 changed lines since `c515f7f`. Accepted: the change repairs every point of the previous review that it takes up (the three path-space instances are now theorems registered locally, the infinitesimality of i.i.d. rows is a target of 4.3 with a Lean statement, the route of 4.2 names Doob's maximal inequality), the new statement is true in the degenerate cases I computed and its Lean form matches the supplier's definition, and the file elaborates with `sorry` as the only warning. There are no findings and no small corrections, and two format notes, neither blocking. For the human reviewers: Kallenberg's Lemma 7.3, the one source locator of the changed text, could not be read from a legal copy.

## N01 — `MeasureTheory.maximal_ineq` is named in 4.2 but not in the Mathlib contract

The route and the *Needs:* line of 4.2 (README lines 963–964 and 980) now name `MeasureTheory.maximal_ineq`, but the list under "From Mathlib", which gives every other Mathlib declaration with its file, does not have it. One bullet there would complete it: `Mathlib/Probability/Martingale/OptionalStopping.lean`, Doob's maximal inequality for a nonnegative submartingale, `ε · μ{ε ≤ max_{k≤n} f_k} ≤ ∫_{that set} f_n` (4.2, applied to `S_j²`).

## N02 — Untouched text: `Suggested.lean` imports four other roadmaps' modules

Lines 2–5 of `TauCetiRoadmap/SkorokhodSpace/Suggested.lean` import the `Suggested` modules of LevyProcesses, InfinitelyDivisibleLawsAndTriangularArrays, MathematicalStatisticsAsymptotic and MartingaleCentralLimitTheorem; the form for this file is `import Mathlib` followed only by `TauCeti.*` modules. The text is as on `main` and the description says it is left unchanged; the new statement of 4.3 uses the import of the second module (`IsInfinitesimalArray`). A point for a separate pull request, if at all.

## Verified sound

Earlier remarks, checked against this head (the previous review accepted with two small corrections and three format notes, no finding).
C01 (sorry-bodied instances): repaired; `theorem metrizableSpace … := by sorry` followed by `attribute [local instance] metrizableSpace`, likewise `separableSpace` and `polishSpace`, and once more after `end Cadlag`; no `instance` of the file has a `sorry` body.
C02 (infinitesimality of i.i.d. rows a target nowhere): repaired; 4.3 has the bullet "`isInfinitesimalArray_of_tendstoInDistribution_iid`: the i.i.d. rows form an infinitesimal array in the sense of InfinitelyDivisibleLawsAndTriangularArrays §5.1", step 1 of the route cites it, and the Lean file states it.
N01 (imports): not changed; untouched text (N02 above).
N02 ("prototype"): repaired; "In `Suggested.lean`, `levyTripletCopy` converts between the two types".
N03 (Kolmogorov's inequality): repaired; "by Doob's maximal inequality for the nonnegative submartingale `S_j²`, Mathlib's `MeasureTheory.maximal_ineq`", also on the *Needs:* line.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 4.3 `isInfinitesimalArray_of_tendstoInDistribution_iid` | `ρ_n = δ_{c/n}`, `k_n = n`; Bernoulli(`α/n`), `k_n = n`; `k_n = 1`, Bernoulli(1/2); rows with `k_n = 0`; `ρ_n = δ_1`; symmetric `±1` | `1{c/n > ε} → 0`; `α/n → 0`; `sup = 1/2` for `ε < 1`, but `hk` fails; empty supremum `0`; sums `δ_n`, hypothesis fails; variance `k_n`, hypothesis fails | true; `k_n → ∞` needed | none |
| the same, proof at the stated generality | characteristic functions | `φ_n^{k_n} → φ_ν ≠ 0` uniformly on `[−δ,δ]`, so `k_n log φ_n → log φ_ν`, `log φ_n → 0`; `ρ_n{|x| > 2/δ} ≤ δ⁻¹∫(1 − φ_n) → 0`; limits have `φ = 1` near `0`, so are `δ_0` | holds with no moment or lattice hypothesis | none |
| the same, Lean against the supplier | `IsInfinitesimalArray μ X` with `Ω n = Fin (k n) → ℝ`, `m = k`, `X n i x = x i` | unfolds to `∀ ε > 0, ⨆ j, (Measure.pi fun _ ↦ ρ n) {ω | ε < |ω j|} → 0`, equal to `ρ_n{|x| > ε}` when `k n ≥ 1` | says `ρ_n → δ_0`; fits `hnull` of §5.2 and §5.3 verbatim | none |
| 1.2 `metrizableSpace`, `separableSpace`, `polishSpace` as theorems | elaborated types | `[MetricSpace E]`; `[MetricSpace E] [SeparableSpace E]`; `[MetricSpace E] [CompleteSpace E] [SecondCountableTopology E]` | same binders as at the merge base; later statements elaborate unchanged | none |
| 4.2 route, bound on `max_{j≤nt} |S_j|` | `m = ⌊nt⌋`; `n = 10`, `t = 1/4`; `n = 1000`, `t = 1/4` | `P(max_{j≤m} S_j² ≥ λ²n) ≤ mσ²/(λ²n) ≤ tσ²/λ²`; coefficient `|1 − (nt/m)^{1/2}|` is `0.118`; `0` | product tends to `0` in probability; `S_j²` is a nonnegative submartingale for centred steps of finite variance | N01 |
| 4.3 route, step 1 | hypotheses of §5.2 (`hX`, `hindep`, `hnull`, convergence of row sums) | coordinates measurable; independent under `Measure.pi`; `hnull` from the new target; `hρ` | every input owned | none |

- Source locators checked against the text: 0 of 1 in the changed passages (Kallenberg, Lemma 7.3, p. 149, not readable). Second-hand: InfinitelyDivisibleLawsAndTriangularArrays on main cites the same edition for i.i.d. rows with `m n → ∞` (Corollary 7.9, p. 154) and Theorem 7.5, p. 151, consistent with a Lemma 7.3 on p. 149.
- Library declarations opened at the pin: `MeasureTheory.maximal_ineq` (`Mathlib/Probability/Martingale/OptionalStopping.lean`: `[IsFiniteMeasure μ]`, `Submartingale f 𝒢 μ`, `0 ≤ f`, conclusion as in N01); `IsInfinitesimalArray`, `isInfinitelyDivisible_of_tendstoInDistribution`, `tendstoInDistribution_iff_levyTriplet` in the supplier's `Suggested.lean` on main. No infinitesimal or null array in Mathlib or Tau Ceti at the pins.
- Cross-roadmap citations resolved: InfinitelyDivisibleLawsAndTriangularArrays §§3.1, 3.2, 3.3, 5.1, 5.2, 5.3 and its Examples of Layer 4, on main and at the head of its open revision (ids and subjects unchanged in both; neither states the new target).
- Record: the README at the merge base and at the head have the same four layers and the same headings; no item removed; one item added to 4.3.
- Dependency check: `depcheck: 50 roadmaps, 241 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (55 declarations). `#check @name` on the four changed declarations compared with the README: all binders present. One-tactic probe of the new theorem (`simp`, `rfl`, `infer_instance`, `simp` with the definition unfolded): stays open, the residual goal being the convergence itself.
- The pull request's text against the head: each sentence holds (local instances inside `Cadlag` and after `end Cadlag`; "four statements"; §5.1 in the *Needs:* line and the dependency summary; no roadmap on main or in an open pull request imports this module).

Overlap check: read InfinitelyDivisibleLawsAndTriangularArrays (main and its open revision), LevyProcesses, StochasticCalculus; infinitesimal arrays and Khintchine's theorem: InfinitelyDivisibleLawsAndTriangularArrays §§5.1–5.2 (cited here); infinitesimality of i.i.d. rows with converging sums: mentioned only in an example there, a target of nobody else, so owned here by 4.3; nothing else shared by the change.

Source independence: changed passages only; 0 passages compared with source text (the one source of the changed passages, Kallenberg, was not readable; the sourced statement is a one-line fact with a forced wording); largest share Billingsley, about 54 of 129 locators, as before; arrangement not compared (the change adds, removes and reorders no layer).

Research link: 4.3 is Skorokhod's 1957 reduction of functional to one-dimensional convergence for random walks, which Duquesne–Le Gall (2002) use in the proof of their Theorem 2.1.1; the changed target is Kallenberg's (2021) Lemma 7.3, its first input. Rests on the README's 4.3 and references.

## Not verifiable

- Kallenberg, *Foundations of Modern Probability*, third edition, Lemma 7.3, p. 149, and the definition of i.i.d. arrays, p. 148 (4.3 and the supplier contract): the publisher's page is paywalled; no legal copy. The statement was checked by proof instead (table above).
- Skorokhod 1957, Theorem 2.7, and Billingsley, Example 12.3 (4.3, untouched text): no open text, as in the previous review.

Automatic checks set aside as false positives: none. (The one check that failed, on the imports, is real and is N02.)

## Source issues

- none

## For the human reviewers

- **Not tested.** Kallenberg (2021), Lemma 7.3, p. 149, the only source locator of the changed text (`TauCetiRoadmap/SkorokhodSpace/README.md`, lines 995–996 and 1373), could not be read: paywalled. Wording was not compared with it.
- **Not tested.** Billingsley keeps the largest share of the locators and remains unreadable; the change adds no locator into it.

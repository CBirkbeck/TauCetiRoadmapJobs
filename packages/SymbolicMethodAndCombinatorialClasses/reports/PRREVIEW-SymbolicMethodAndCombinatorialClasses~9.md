# Review of SymbolicMethodAndCombinatorialClasses (pull request #8013 at 3c9d4af)
**Verdict:** accepted

**Summary.** An incremental re-review of the 67 lines changed since `65875e2`, and of the pull request's title and description. The two chosen-quotient definitions of the value of a rational series are gone from `Suggested.lean`, and the four statements that used them (`coe_ratFunc`, `ratFunc_eq`, `frac_eq`, `ratFunc_negSeries`) are restated with the value as an argument; all four are true as restated (one proved in full at the pins, the others by hand and on instances) and agree with the README's §§2.4 and 2.7. Accepted with no findings; three small corrections and one format note, none blocking. One question is left to the human reviewers: LatticePointEnumeration, on main, still names the two removed definitions.

## C01 — LatticePointEnumeration, on main, names two declarations of §2.4 that this change removes

After the merge a reader of LatticePointEnumeration who looks up what it says §2.4 supplies finds neither name. Its README (the contract "From TauCetiRoadmap.SymbolicMethodAndCombinatorialClasses", line 878) gives the value in one variable as `Sequences.IsRational.ratFunc` and in several as `MvPowerSeries.IsRational.frac`; its `Suggested.lean` calls its own `frac` a "Copy of `MvPowerSeries.IsRational.frac` of SymbolicMethodAndCombinatorialClasses §2.4" (lines 135–137) and says the copies "stand in for the supplier's declarations" (lines 28–30). At this head neither the README nor `Suggested.lean` of this roadmap has either name. No statement becomes false: §2.4 still defines the value in prose and states its independence of the presentation (`frac_eq`), LatticePointEnumeration's `frac` has its own body, and the description says all of this.

Nothing in this folder repairs it. The repair is a later revision of LatticePointEnumeration: in line 878 drop the two names (or say "the value of §2.4"), and in the two docstrings say that `frac` is that roadmap's own definition of the value whose independence §2.4 proves.

## C02 — In the new consumer entry, "(3.2)" reads as this roadmap's §3.2

In `## Downstream consumers` (README lines 1410–1412) the entry for NoPatchRuleByDiagonalizationPartVI ends "the splitting of 6.6, for the compatible pairs of its non-crossing relations and their interval trees (3.2)". Every other bare number in that list (2.3, 2.4, 2.8, 2.9, 6.4, 6.5, and the 6.6 of the same sentence) is a section of this roadmap, whose §3.2 is "Sequences"; the section meant is §3.2 of the consumer ("Non-crossing relations and interval trees"). "(its §3.2)" settles it.

## C03 — The description says the §2.4 and §2.7 edits are "without changing what must be proved", and the pull request's own record classifies them as strengthened

The description introduces the edits with "Also in `TauCetiRoadmap/SymbolicMethodAndCombinatorialClasses/`, without changing what must be proved", which is the project's wording for an editorial change. The record file of the same pull request marks §§2.4 and 2.7 `strengthened` (rightly: `ratFunc_eq`, `frac_eq` and `ratFunc_negSeries` have new hypotheses and conclusions) and only §4.4 `editorial`. Text that would be right: "the mathematics of §§2.4 and 2.7 is unchanged, but their Lean statements are restated, so the record classifies both as strengthened and §4.4 as editorial".

## N01 — Untouched text: the inventories in the module docstring of Suggested.lean and in Scope and ownership do not name §6.6

The module docstring's list of headline theorems and the two lists of the README's Scope and ownership do not mention §6.6 or `exists_split_of_not_crosses`. This is for the roadmap's next revision; nothing is asked of this pull request.

## Previous findings

- none: the previous report (at `65875e2`, accepted) had no findings.
- Its C01 (downstream consumers list) — repaired: "NoPatchRuleByDiagonalizationPartVI: the splitting of 6.6, for the compatible pairs of its non-crossing relations and their interval trees (3.2)"; the repair's bare "(3.2)" is C02.
- Its C02 (triangle corollary) — repaired: "every diagonal `(a, b)` of the triangulation, and the side `(0, N − 1)`".
- Its N01 — not repaired; untouched text, repeated as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.4 `coe_ratFunc`, `∃! r` | `f = 1/(1−x)`; `f = exp` over ℚ, without `hf` | `r = 1/(1−X)`, unique since `K(x) → K⸨x⸩` is a field map; no `r` | true; `hf` needed for existence | none |
| 2.4 `ratFunc_eq`, `r` as argument | `f = 1/(1−x)`, `Q = (1−x)²`, `P = 1−x`; `f = 1`, `Q = P = x` | `P/Q = 1/(1−x) = r`; `x/x = 1 = r`, so `Q(0) = 0` is allowed | true: `r·Q = P` in `K⸨x⸩`, then injectivity | none |
| 2.4 `frac_eq`, two presentations | `σ = Unit`, `F = 1/(1−x)`: `(1, 1−x)`, `(1+x, 1−x²)`; `Q = P = 0` | both `1/(1−x)`; `0/0 = 0 ≠ 1/(1−x)` | true, proved in full at the pins (`P·Q' = P'·Q` by `MvPolynomial.coe_injective`); `hQ`, `hQ'` needed | none |
| 2.7 `ratFunc_negSeries` | `Q = 1−x`, `f ≡ c`; `Q = 1−x−x²`, Fibonacci; `Q = 1` | `r = c/(1−x)`, `−r(1/x) = cx/(1−x) = ∑_{n≥1} c xⁿ`; `x/(1+x−x²) = x − x² + 2x³ − …` = `f(−1), f(−2), f(−3)`; `f = 0`, `0 = 0` | true; `deg P < d` from the recurrence at `n ≥ 0` | none |
| 2.4, 2.7 README vs Lean | labels `coe_ratFunc`, `ratFunc_eq`, `frac_eq`, `ratFunc_negSeries` | "exactly one `r`" ↔ `∃!`; "`P/Q` whenever `f·Q = P`, `Q ≠ 0`" ↔ `hQ : Q ≠ 0`; "same for every presentation" ↔ two presentations; "`F̄ = −F(1/x)`" ↔ `−invX r` expands as `F̄` | same generality (a field `K`, any `σ`) | none |
| One-tactic probe | `simp` in place of `sorry` on the four restated theorems | `simp` makes no progress on three, leaves the whole goal on `ratFunc_negSeries` | not padding | none |
| 6.6 Triangles of a triangulation | hexagon, fan `(0,2), (0,3), (0,4)` | members: `m = 1, 2, 3`; side `(0,5)`: `m = 4`; the non-member `(1,4)` is no longer quantified over | true as reworded | none |
| Consumer entry for PartVI | its README §3.2(a), line 262 | cites §6.6 for the splitting, applied to the pairs `i < j` of a non-crossing relation | entry true | C02 |

Rows for untouched statements stand as in the previous review, of `65875e2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 | ClassicalArithmeticCompletion §2.26 | yes, README line 2999 | yes: `Sequences.IsRational` with `Q(0) ≠ 0`, and "rational iff the image in `K⸨X⸩` is the image of some `r ∈ K(X)`", the existence half of `coe_ratFunc` | Suggested.lean copies the predicate verbatim |
| 2.4 | HadamardProductsAndDFiniteSeries §2.3 | yes, README line 258 | yes: `MvPowerSeries.IsRational`, `Q * F = P` with `Q ≠ 0` | the form `frac_eq` uses |
| 2.7 | ClassicalArithmeticCompletion §2.26 | yes | yes: the predicate in both conclusions of `ratFunc_negSeries` | Needs line unchanged |
| 4.4 | ExponentialFormulaAndLabelledStructures 1.1 | yes, README line 71 | yes: the `k`-block form of the exponential formula | only the Mathlib name on the line changed |

- Library declarations opened at the pins: Mathlib `PowerSeries.coeff_subst'` (RingTheory/PowerSeries/Substitution.lean), `RatFunc.coe_coe` (RingTheory/LaurentSeries.lean), `MvPolynomial.coe_injective`; Tau Ceti `LinearRecurrence.isSolution_iff_aeval_charPoly_apply`, `LinearRecurrence.isSolution_eval_mul_pow` (Algebra/LinearRecurrence/ClosedForm.lean), both cited by §2.5 (README line 490) and printed by the two new `#check` lines.
- Elaboration: `lake env lean` on Suggested.lean, 0 errors, 67 warnings, all `sorry`. No remaining use of the removed definitions in the file or in the README.
- Record: against the README at `d6212b7`, no layer or item removed, retitled or renumbered; the two items of §2.4 keep their statements and lose only the declaration name in their labels. Lean declarations removed: `Sequences.IsRational.ratFunc`, `MvPowerSeries.IsRational.frac`, both named in the description. Other roadmaps naming them: LatticePointEnumeration only (C01), searched on main and at the open heads.
- Fingerprint record: §2.4 and §2.7 `strengthened` (Lean hypotheses and conclusions changed: agreed), §4.4 `editorial` (read at the base and at the head: the same Mathlib lemma under another spelling, nothing to prove changes: agreed). No unit unclassified.
- Dependency check: `depcheck: 135 roadmaps, 678 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed at this head.
- Pull request's text: title and description read against the head. The description states the revision of this folder, the two removed definitions, the four restatements, the two `#check` lines, the consumer entry and the record; each agrees with the head except the clause of C03. Nothing changed outside the pull request's three folders and its record file.
- Seeded sample: "2.4" and "6.6" lie in changed text; neither changed passage adds or alters a source locator (the docstring of `ratFunc_negSeries` keeps Stanley EC1, Proposition 4.2.3 and Beck–Sanyal, Theorem 4.1.6, not re-read).
- Filed text: none found.

Overlap check: ExponentialFormulaAndLabelledStructures, LatticePointEnumeration and ExponentialStructuresAndPartitionLattice (main) as the previous review read them; this round LatticePointEnumeration's contract with §2.4 was read again. Shared object: the value of a rational series, owned by this roadmap's §2.4; LatticePointEnumeration keeps a declared copy of the several-variable value (C01). The open pull requests that also change this folder, #6810 and #8371, merge cleanly with this head.

Source independence: changed passages only; 5 changed passages (two README labels, three docstrings) were read; they state the roadmap's own restatements and carry no wording of a source, and no source text was opened this round. Largest share stanley-ec1, 25 of 83 locators, as recorded in the previous review. No layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2 and 6 are the rational-series reciprocity and Catalan enumeration of Stanley (EC1 2012; Catalan Numbers 2015, Thm 1.5.1) and Beck–Sanyal 2018, as the README cites them. §6.6's triangles are the root-triangle decomposition behind the Catalan count of triangulations (Flajolet–Sedgewick 2009, pp. 35–36); its splitting feeds NoPatchRuleByDiagonalizationPartVI §3.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published, personal and fit tests for the §6.6 splitting lemma. It is `Allowed.split` of openai/math PatchCut.lean at 25d68c0 (read; there over ℕ, same proof). Field: combinatorics. The corollary is in Flajolet–Sedgewick, Analytic Combinatorics (CUP 2009, venue read), pp. 35–36. No source is CBirkbeck's.

## Filed text

Filed text: none found.

## Not verifiable

- `ratFunc_eq` was not proved in Lean this round (my proof script did not find the coercion's instance outside the roadmap file); its truth rests on the hand argument and the instances of the table.
- The locators of §2.7 (Stanley EC1, Proposition 4.2.3; Beck–Sanyal, Theorem 4.1.6) are untouched and were not re-read.

## Source issues

- none

## For the human reviewers

- Provenance: §6.6's statement and route are `Allowed.split` of openai/math, `lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/PatchCut.lean` (25d68c0), restated over ℤ. This README does not name that file; NoPatchRuleByDiagonalizationPartVI's references give it as Apache-2.0.
- Merging removes `Sequences.IsRational.ratFunc` and `MvPowerSeries.IsRational.frac`, which LatticePointEnumeration on main names in its §2.4 contract (README line 878; Suggested.lean lines 28–30, 135–137). Whether that needs a follow-up revision there first is yours to decide.

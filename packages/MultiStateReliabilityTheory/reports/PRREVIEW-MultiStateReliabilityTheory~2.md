# Review of MultiStateReliabilityTheory (pull request #7198 at 4f58eaa)
**Verdict:** accepted

**Summary.** Accepted: no finding. The three findings of the previous review are repaired (the two chains of 4.3 are now stated in `Suggested.lean`, Harris's inequality is cited from ImportanceSamplingAndVarianceReduction §4.1, and Layer 1 cites Mathlib instead of restating it), and every statement was instantiated and computed again without finding a false one; the Lean file elaborates with `sorry` as its only warning. There are five small corrections and one format note, none blocking. None of the cited sources could be read legally from here, so no locator was checked against its text: that, and the status of one linked copy, are left to the human reviewers.

## C01 — The minimal path and cut vectors of 2.2 are Mathlib's `Minimal` and `Maximal`, and the two existence results are Mathlib lemmas

Section 2.2 asks an implementer to prove that, in a finite state space, a minimal path vector lies below every successful vector and a minimal cut vector above every unsuccessful one, and `Suggested.lean` states both with `sorry` (`exists_minimalPathVector_le`, `exists_minimalCutVector_ge`). A minimal path vector at level `j` is exactly `Minimal (fun y => j ≤ φ y)`, and a minimal cut vector exactly `Maximal (fun y => φ y < j)`. On a copy of the file both theorems close by `Finite.exists_le_minimal` and `Finite.exists_le_maximal` (`Mathlib/Order/Preorder/Finite.lean`) followed by one `exact` that unpacks `Minimal.not_prop_of_lt` or `Maximal.not_prop_of_gt`; neither uses monotonicity of `φ`.

Would the author name `Minimal`, `Maximal` and these two lemmas in 2.2 and in the Mathlib row of the supplier table as what gives existence, and either mark the two Lean statements as sanity checks of the definitions or drop them. The closure representations for a monotone `φ` remain this roadmap's own.

## C02 — Five further sorried declarations ask an implementer for nothing

On a copy of the file each closes with one term: `FaultTree.monotone_failurePredicate` is `failureAssignments_mono` again (the predicate unfolds to the same function); `isCutSet_iff` is `⟨fun h => h _ subset_rfl, fun h f hf => monotone hf h⟩`; `minimalCutSetFamily_antichain` follows from the definition of a minimal cut; `EventTree.measurable_consequenceEvent` is a finite union of measurable path events; `structureFunction_rightContinuous` is `continuous_of_discreteTopology` composed with `continuousWithinAt_pi`.

The smallest repair is the author's choice: mark them as sanity checks, as the docstrings of `system_success_measurable` and the two countable measurability statements already do ("Check that …"), or keep one of the two monotonicity statements and leave the others to the README.

## C03 — The README states coherence and the bounds for component state sets `S_i`, and the Lean file for the full scale only, without the README saying so

The Conventions fix component state subsets `{0, M} ⊆ S_i ⊆ S` (line 12), and 2.1 quantifies the replacements over `k, ℓ ∈ S_i` (line 55). In `Suggested.lean` every component ranges over `Fin (M + 1)`; its module docstring says "the full common scale", the README does not. So a system of 2.1 with a proper state set is not an instance of the Lean predicates until `φ` is extended to the whole scale, and the predicates then test more: with `M = 2` and one component of states `{0, 2}`, 2.1 tests only `k = 2` against `ℓ = 0`, while the Lean predicate also tests the state `1`, which passes for the extension `φ(1) = 1` and fails for `φ(1) = 0` (at `j = 1`) and for `φ(1) = 2` (at `j = 2`).

Would the author add one sentence to 2.1 and to the Assumptions of 4.3 saying that the Lean statements take `S_i = S`. For the bounds nothing is lost (a process valued in `S_i` is a process valued in `S`, and rounding each coordinate down to `S_i` extends `φ` with the same minimal path vectors and the same factors `q_i^{z_i+1}`); for the coherence predicates the general form is the README's.

## C04 — The chains for a closed real interval, which the Summary announces, are not among the Lean statements, and they do not follow from the stated reduction alone

The Summary says the bounds "apply on nonempty countable time sets and on closed real intervals with right-continuous paths" (line 5). `Suggested.lean` states `availability_bounds` and `unavailability_bounds` for a countable time set, and its docstring says "The closed-interval reduction is given separately". That reduction (`closedIntervalUpEvent_eq_rational`) identifies the interval events on `[a, b]` with those on the rational times and `b`, which carries over the outer terms of each chain. The middle term does not carry over by it: on `[a, b]` the infimum runs over every real `t`, which is at most the infimum over the countable set. It is true (apply the countable chain to the countable set with `t` added), but it is one more step than the docstring suggests.

Would the author either state the two chains for `Set.Icc a b` under the pathwise right-continuity hypothesis of 4.2, which is statable with the definitions the file has, or say in the docstring that the real-interval chains are a corollary and how the middle term is obtained.

## C05 — The description does not name the suppliers, the source of the per-level bounds, or the headline chains

The description's list "Published sources" was written for an earlier text: it omits Natvig–Gåsemyr–Reitan (2012), which 4.3 cites for the two pairs of bounds at each level, and nowhere says that the roadmap consumes AgeingClassesAndCoherentSystems §§1.1 and 1.3 and ImportanceSamplingAndVarianceReduction §4.1. Its account of `Suggested.lean` ends at "interval availability" and does not mention that the two chains of 4.3 are now stated there.

Text that would be right: under "Published sources", add "Natvig–Gåsemyr–Reitan (2012), §3, Theorems 2–3, for the per-level interval bounds"; add a line "Suppliers: AgeingClassesAndCoherentSystems §§1.1 and 1.3 (binary coherent systems, the reliability polynomial, the Esary–Proschan bounds) and ImportanceSamplingAndVarianceReduction §4.1 (Harris's inequality), both on main"; and end the sentence on `Suggested.lean` with "and the two chains of interval bounds on a nonempty countable time set".

## N01 — The README still writes its mathematics in LaTeX

About 260 places use `$…$` or `$$…$$` with TeX commands (the displays of 1.2, 2.3, 3.1, 3.2, 3.3, 4.2 and 4.3, and inline formulas from line 12 on). The house style is Unicode with code spans, a display as an indented code block.

## Earlier findings

- R01 (the chains of 4.3 absent from `Suggested.lean`): repaired. `IntervalBounds.availability_bounds` and `IntervalBounds.unavailability_bounds` state "`lower φ X μ I j ≤ prob ∧ prob ≤ upper ∧ upper ≤ 1 - dual φ X μ I j`" and its dual, with the extended thresholds; the coherence chain is proved in place.
- R02 (association inequality unowned): repaired. 4.3 now reads "Apply Harris's inequality from ImportanceSamplingAndVarianceReduction §4.1", its `*Needs:*` line and the supplier table name that section, and the alternative route is gone.
- R03 (Layer 1 restates Mathlib): repaired. 1.1 keeps definitions and Checks, 1.2 keeps the union formula alone, the supplier table names the seven Mathlib declarations (all present at the pin), and the six restatements left the Lean file.
- C01 (padding): partly; the proved statements are now marked as checks, see C02 for what remains. C02 (section 3.4): repaired, its content is in 3.3 and the `*Needs:*` item is gone. C03, C04, C05: repaired. N01 (import of another roadmap's module), N03 (docstrings), N04: repaired. N02 (LaTeX): not repaired, N01 above.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 definitions and Checks | fair coin, success `{H}`; empty and full events | `1/2 + 1/2 = 1`; `0`; `1` | true | none |
| 1.2 union formula (`union_probability_of_independent`) | two independent fair events; empty family; two fair bits and their XOR | `3/4 = 1 − 1/4`; `0 = 1 − 1`; XOR triple: union `3/4`, formula `7/8` | true; mutual independence needed, assumed | none |
| 2.1 coherence chain, series and parallel | `M = 2`, series with others at 2; `M = 0`; empty component set | `φ(k,2) = k ≥ 1`, `φ(0,2) = 0`; `M = 0`: coherent vacuous, weak fails, so `0 < M` needed and present; empty set forces `M = 0` | true; one component, states `{0,2}`: extension `φ(1) = 1` passes the Lean predicate, `0` and `2` fail | C03 |
| 2.1 binary agreement | `M = 1`, nonempty set | the three conditions coincide with upward closure plus relevance of Ageing's `IsCoherent` | true | none |
| 2.2 minimal vectors, existence | `φ = min` on `{0,1,2}²`, `j = 1`; arbitrary non-monotone `φ` | paths `{(1,1)}`, cuts `{(0,2),(2,0)}`; existence closes by Mathlib's `Finite.exists_le_minimal` / `_maximal` | true; Mathlib's | C01 |
| 2.3 configuration formula (`system_probability_eq_sum`) | empty index type; series of two fair bits | one configuration, both sides 1 or 0; `1/4 = 1/4` | true | none |
| `binary_probability_eq_reliability` | `W = ∅`; all sets; 2-out-of-3 at `1/2` | `0`; `1`; `1/2 = 4/8` | true | none |
| 3.1 complement law, voting gate | `k = 0`; `k = 3 > n = 2` | `k = 0`: failure `∅`; `k > n`: failure everything, success `∅` | true at both ends | none |
| 3.1 `k`-out-of-`n`, nested formulas | 2-out-of-3 at `1/2`; a group `∅` | `(3 + 1)/8 = 1/2`; series of parallels: factor `1 − 1 = 0`, event `∅` | true | none |
| 3.2 chain rule (`pathProbability_eq_conditionalProduct`) | die, `A₁` even, `A₂ = {≤ 2}`; null prefix; no branches | `1/6 = 1 · 1/2 · 1/3`; null: conditional measure 0, both sides 0; `P(I) = P(I) · 1` | true without positivity | none |
| 3.3 cut-event identity | fails iff `{1,2} ⊆ F` or `3 ∈ F`; tree `NOT(basic 1)`; families `∅`, `{∅}` | `(F₁ ∩ F₂) ∪ F₃`; complemented tree: no correct family exists, so vacuous; `∅`; whole space | true for every tree | none |
| 3.3 structural consequences | same predicate with a fourth label | label 4: adding it never causes failure, in no minimal cut; minimum cut size 1; `∅` a cut iff constant failure | true on finite label sets | C02 |
| 4.1 Check, disjointness, independence | two fair bits swapped at the second time; `I = ∅` | each interval event `1/4`, intersection `1/4`, product `1/16`; empty set: sum 2 | true; nonemptiness assumed | none |
| 4.2 rational representation | `a = b`; violation only at `b`; violation at an irrational time | `a = b`: both sides `{j ≤ Y(b)}`; terminal term needed; right continuity gives a rational time just after | true | C04 |
| 4.3 both chains (`availability_bounds`, `unavailability_bounds`) | series of two components uniform on `{0,1,2}`, one time, `j = 1` | `ℓ⁰ = ℓ* = 4/9`, level 2 gives `1/9`, `h = 4/9`; `ℓ̄⁰ = 1/3`, `ℓ̄* = 5/9`, `g = 5/9`; chain `4/9 ≤ 4/9 ≤ 4/9` | true | none |
| 4.3 endpoint thresholds in Lean | `r = 0` and `r = M + 1`, nonempty `I` | `up 0 = 1`, `down 0 = 0`, `up (M+1) = 0`, `down (M+1) = 1`, as the README's conventions | true; fails on empty `I`, excluded | none |
| 4.3 last inequality, middle term | `t ∈ I`; real interval | `q(I) ≤ q({t})`, bounds increasing in `q`; on `[a,b]` infimum over all real `t` is smaller than over rationals | true | C04 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | AgeingClassesAndCoherentSystems §1.1 | yes, on main | yes: `IsCoherent`, `IsMonotoneSystem` | |
| 2.2 | AgeingClassesAndCoherentSystems §1.1 | yes | yes: working-set families, `minimalPaths`, `minimalCuts` | |
| 2.3 | AgeingClassesAndCoherentSystems §1.1 | yes | yes: `reliability W p` | on an arbitrary probability space the identity is this roadmap's own |
| 3.1 | AgeingClassesAndCoherentSystems §1.1 | yes | yes: `reliability`, series and parallel families | |
| 3.3 | AgeingClassesAndCoherentSystems §1.1 | yes | yes: `dual`, `minimalCuts` | a cut there is a set whose failure fails the system, as here |
| 4.3 | AgeingClassesAndCoherentSystems §1.3 | yes | yes: `esaryProschan_bounds`, the product bounds of the binary singleton-time case | |
| 4.3 | ImportanceSamplingAndVarianceReduction §4.1 | yes, on main | yes: `covariance_nonneg_of_monotone` for finite products of laws on `ℝ`, monotone square-integrable functions | covers indicators of increasing events of the embedded extrema |
| Layer 5 | AgeingClassesAndCoherentSystems §1.1 | yes | yes | |

- Downstream use: the chains of 4.3, 7 clauses: monotone structure on the common scale → 2.1; minimal path and cut vectors → 2.2; component interval probabilities with extended thresholds → 4.3 definitions; process independence → 4.1; measurability on countable sets → 4.1, on real intervals → 4.2; association inequality → ImportanceSamplingAndVarianceReduction §4.1; Lean statement → present for countable sets (C04).
- Downstream use: the cut-event identity of 3.3, 4 clauses: fault-tree failure event → 3.1; failure predicate → 3.3; correct family → 3.3; measurable cut event → 3.3; all in `Suggested.lean`.
- Source locators checked against the text: 0 (see Not verifiable). Venues checked through Crossref: 3.
- Library declarations opened at the pin: 12 (`measureReal_nonneg`, `measureReal_add_measureReal_compl`, `measureReal_mono`, `measureReal_congr`, `map_measureReal_apply` in `Mathlib/MeasureTheory/Measure/Real.lean`; `measureReal_le_one` in `Mathlib/MeasureTheory/Measure/Typeclasses/Probability.lean`; `iIndepSet_iff_meas_biInter`, `iIndepFun.comp` in `Mathlib/Probability/Independence/Basic.lean`; `cond_apply` in `Mathlib/Probability/ConditionalProbability.lean`; `Finite.exists_le_maximal` in `Mathlib/Order/Preorder/Finite.lean`; `minimal_iff_forall_lt` in `Mathlib/Order/Minimal.lean`; `fkg` in `Mathlib/Combinatorics/SetFamily/FourFunctions.lean`). No union formula for independent events in `Mathlib/Probability`; nothing on coherent systems or fault trees in Tau Ceti at the pin.
- Cross-roadmap citations resolved: 8 of 8, to AgeingClassesAndCoherentSystems and ImportanceSamplingAndVarianceReduction on main.
- Dependency check: `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Nothing changes outside the folder.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (42 declarations). One-tactic probe on a copy: 7 sorried statements closed (C01, C02); 4 tried did not. Elaborated types read against the README; the seven section binders that do not reach a declaration (`[MeasurableSpace Ω]`, `[DecidableEq ι]`, `[Fintype ι]` on definitions that do not use them) change no statement.
- Overlap check: read AgeingClassesAndCoherentSystems, BranchingRandomWalkStoppingLines, PositiveSelfSimilarMarkovProcesses; binary coherent systems, their minimal cuts and the Esary–Proschan bounds are owned by AgeingClassesAndCoherentSystems (which leaves multistate systems out) and cited here; Harris's inequality is owned by ImportanceSamplingAndVarianceReduction §4.1 and cited; nothing else shared (open and main roadmaps searched for fault trees, event trees, block diagrams, minimal cuts, multistate systems and interval availability).
- Filed text: none found.

Source independence: 0 passages compared with 0 sources, since no source could be read; largest share [N07], 21 of 70 bracketed citations; contents of [N07] not compared. Layers 1 and 3 have no counterpart in [N07], so the five layers are not a run of its sections.

Research link: Layers 2 and 4 state the multistate monotone and coherent systems of Barlow–Wu (1978) and El-Neweihi–Proschan–Sethuraman (1978) and the interval availability bounds of Funnemark–Natvig (1985), Natvig (1993) and Natvig–Gåsemyr–Reitan (2012), as surveyed by Natvig (2007); this rests on the README's own citations, not on a text read here.

Scope: mainstream mathematics — applied probability (reliability theory). Headline sources, venues from Crossref: Funnemark–Natvig, Adv. Appl. Probab. 17 (1985) 638–665; Natvig–Gåsemyr–Reitan, Methodol. Comput. Appl. Probab. 14 (2012) 1075–1095; Natvig, Wiley encyclopedia (2007). No cited author is the pull request's author; the lowest rung is Mathlib's measure theory.

## Not verifiable

- [N07], Definitions 1–7 and Theorem 1 with their pages (Conventions, 2.1, 2.2, 4.1, 4.3): the Wiley page refused the request, and the University of Oslo report was found only behind a national-archive page that returns no text to this worker.
- [NGR12], Definitions 4–7 and Theorems 2–3 with equations (6)–(9) (4.1, 4.3): the publisher's pages redirect to a sign-in, and the sources service classes the host as paywalled.
- [VA64] §4.1.1, pp. 19–20 (3.1): the NASA report server timed out.
- [N71] §§2.1–2.2 and §4, and [W1400] Appendix I (3.2): the report hosts refused the request or are in no licence class.
- [P98] pp. 169–183 (3.2), [R01] (3.3), [BES61], [EP63] (3.1, 3.3), [H65], [TS62], [BW], [EPS], [FN], [N93]: publisher pages behind a paywall, or no online copy named.
- 1.1, 1.2 and 4.2 cite no source; 4.2 says its representation is the roadmap's own, and it was checked by proof (table).

Automatic checks set aside as false positives: the scan for backticked names that `Suggested.lean` does not declare reported `map_measureReal_apply`, which is a Mathlib theorem (`Mathlib/MeasureTheory/Measure/Real.lean`) named in the supplier table as such, not a declaration of this roadmap.

## Source issues

- none

## For the human reviewers

- Not tested: [N07] carries 21 of the 70 bracketed citations in the README body and most locators of Layers 2 and 4; its text could not be read here, so wording and arrangement were not compared with it.
- Licence: the README's reference [NGR12] (README line 427) links an "open-access publisher PDF"; Crossref lists no licence for that DOI and the publisher's page redirected to a sign-in, so its status was not settled.

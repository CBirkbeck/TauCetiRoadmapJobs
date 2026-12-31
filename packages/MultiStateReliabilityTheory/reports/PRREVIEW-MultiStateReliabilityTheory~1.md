# Review of MultiStateReliabilityTheory (pull request #7198 at da67199)
**Verdict:** needs changes

**Summary.** Changes are needed: three findings, all P2. The interval-availability bounds of 4.3, the roadmap's deepest result, are statable at the pins but absent from `Suggested.lean`; the route of 4.3 plans the positive-association inequality a second time although ImportanceSamplingAndVarianceReduction §4.1 on main states it; and the results of Layer 1 are Mathlib theorems under new names. No stated result was found false: every statement was instantiated and computed, and the Lean file elaborates. There are five small corrections and four format notes, none blocking. None of the cited sources could be read legally from this worker, so no locator was checked against its text; that is left to the human reviewers.

## R01 (P2) — The two chains of bounds of 4.3, the roadmap's deepest result, are absent from `Suggested.lean`, and its docstring does not say why

An implementer who works from the Lean file is never tested against the one theorem Layer 4 exists for. The Layer 4 block of `Suggested.lean` (lines 551–696) stops at the measurability of interval events and the independence of component interval events; no declaration states `B_j(I) ≤ h_j(I) ≤ inf_t (1 − B̄_j({t})) ≤ 1 − B̄_j(I)` or its dual, and none states the strong ⇒ ordinary ⇒ weak coherence chain of 2.1 either. The module docstring (lines 6–16) names no theorem as not statable.

The bounds are statable at the pins with the definitions the file already has. This statement of the first elementary bound elaborates when appended to the file (`sorry` the only warning):

```lean
theorem pathVector_lower_bound {Ω : Type*} [MeasurableSpace Ω] {Time ι : Type*}
    [Fintype ι] (M : ℕ) (X : (i : ι) → StateProcess (Ω := Ω) Time (Fin (M + 1)))
    (μ : Measure Ω) [IsProbabilityMeasure μ] (φ : (ι → Fin (M + 1)) → Fin (M + 1))
    (hφ : IsMultistateMonotone φ) (I : Set Time) (hI : I.Nonempty) (hc : I.Countable)
    (hind : IndependentProcessesOn X μ I) (j : Fin (M + 1)) (y : ι → Fin (M + 1))
    (hy : IsMinimalPathVector φ j y) :
    ∏ i, μ.real ((X i).intervalUpEvent (Set.Ici (y i)) I) ≤
      μ.real {ω | ∀ t ∈ I, j ≤ φ fun i => (X i).state t ω} := by
  sorry
```

The smallest change: state the two chains of 4.3 (on a nonempty countable time set, with the process-independence hypothesis, for a multistate monotone structure on `Fin (M + 1)`), each with `sorry`, with the few definitions they need (the component probabilities with the extended thresholds, the four bounds). If the author judges one form not statable, the docstring says which and what it lacks.

## R02 (P2) — The route of 4.3 plans the positive-association inequality again, although ImportanceSamplingAndVarianceReduction §4.1 on main states it, and the `*Needs:*` line of 4.3 names no owner for it

The product bounds `ℓ*` rest on one inequality: for independent component extrema, increasing events are positively correlated. In 4.3 (line 367) the route says to establish it "by induction on the component count, or reuse an existing Mathlib theorem with that exact contract", and the `*Needs:*` line (line 373) lists only "Mathlib finite probability, finite extrema, and real infima". So the inequality has no owner, the route is left open between two alternatives, and the first alternative re-proves what another roadmap owns.

ImportanceSamplingAndVarianceReduction §4.1 on main states Harris's inequality: for a finite type `ι`, probability measures `ν i` on `ℝ`, and coordinatewise monotone square-integrable `f, g` on `ι → ℝ`, the covariance under `Measure.pi ν` is nonnegative. AgeingClassesAndCoherentSystems §1.3, which this roadmap already cites, consumes exactly that section for the binary bounds. It covers the use here: the states `0, …, M` embed monotonically in `ℝ`, the joint law of independent component minima (or maxima) is the product of their laws, and the indicators of the events `∃ i, min_t X_i(t) > z_i` are bounded and monotone; the decreasing case follows by negating both functions, as the Ageing route does.

The smallest change: replace the sentence of line 367 by the citation, add `ImportanceSamplingAndVarianceReduction §4.1` to the `*Needs:*` line of 4.3 and a row to the supplier table, and drop "or reuse an existing Mathlib theorem".

## R03 (P2) — The results of Layer 1 are Mathlib theorems restated under new names

Sections 1.1 and 1.2 ask an implementer to prove what the pinned Mathlib already has, and `Suggested.lean` restates six of them as targets. Opened at the pin, in `Mathlib/MeasureTheory/Measure/Real.lean`: `measureReal_nonneg`, `measureReal_le_one` (bounds in `[0, 1]`), `measureReal_add_measureReal_compl` (the complement identity), `measureReal_mono` (monotonicity), `measureReal_congr` (invariance under almost-everywhere equality), `map_measureReal_apply` (probability under the pushforward law); in `Mathlib/Probability/Independence/Basic.lean`: `iIndepSet_iff_meas_biInter` (the intersection product for a mutually independent family). On a copy of the file, `reliability_nonneg`, `reliability_le_one`, `inducedLaw_probability`, `reliability_mono`, `reliability_congr` and `intersection_probability_of_independent` each close with one tactic naming the declaration above. Three of them (`reliability_mono`, `reliability_congr`, `intersection_probability_of_independent`) mention no object of this roadmap at all.

The smallest change: in 1.1 and 1.2 keep the definitions and the one result Mathlib lacks in this form (the union formula `P(⋃ E_i) = 1 − ∏ (1 − P(E_i))` for a finite mutually independent family), list the Mathlib declarations above by name in the supplier table as what the later layers use, and remove their restatements from the Results paragraphs and from `Suggested.lean`.

## C01 — About twenty declarations of `Suggested.lean` ask an implementer for nothing

Eleven theorems are proved in place by one term or one `simp` (for example `measurable_failure`, `thresholdEvent_antitone`, `thresholdEvent_mono`, `pathEvent_subset`, `intervalUpEvent_singleton`, `intervalUpEvent_antitone`, `process_upEvent` by `rfl`); the two closing `example`s compute a value (`Fintype.card (Fin 2 × Fin 3) = 6`). Of the sorried ones, beyond those of R03, these close with one tactic on a copy of the file: `isCutSetFamily_iff_sound_complete` (by `grind` on the unfolded definitions), `measurable_cutEvent` (`Finset.measurableSet_biInter`), `StateProcess.interval_events_disjoint`, `StateProcess.measurable_intervalUpEvent_countable` (`MeasurableSet.biInter`).

They hold by unfolding the definitions or by one library lemma. The smallest repair is the author's choice: mark them as sanity checks of the definitions, or move them to the README as Checks; the file is then the headline statements (the configuration formula, the `k`-out-of-`n` formula, the cut-event identity, the rational representation, the independence of interval events, and the bounds of R01).

## C02 — Section 3.4 holds no statement that 3.3 does not already make, and its `*Needs:*` line names a Mathlib facility that does not exist

The two results of 3.4 (line 305) are that correctness is soundness together with completeness, which 3.3 gives as the definition (line 279), and that a minimal correct family is an antichain, which 3.3 lists (line 287). What remains is a remark about how enumeration programs are to be checked, which is outside what a roadmap plans. Its `*Needs:*` line (line 309) asks for "propositional interfaces for certified programs" from Mathlib; no such library area exists, so the line schedules the section behind nothing a reader can find.

Would the author either say in one sentence of 3.3 that these family-level predicates are all that a later result uses, or give 3.4 a target of its own; and in either case drop that item from the `*Needs:*` line.

## C03 — "Tau Ceti's binary coherent-system reliability" refers to a roadmap, not to the library

The dependency graph (line 21, "Tau Ceti binary reliability") and 3.1 (line 143, "agreement with Tau Ceti's binary coherent-system reliability") read as if the pinned library had it. At the pin Tau Ceti has no coherent system, working-set family or reliability polynomial; they are targets of AgeingClassesAndCoherentSystems §1.1, as the supplier table says correctly. Write "the reliability function of AgeingClassesAndCoherentSystems §1.1" in both places.

## C04 — The Lean file states diagram results that the README does not have, under section numbers the README does not use

The README defines the block-diagram syntax "with component, series, and parallel constructors" (line 143); the Lean inductive has a fourth, `kOutOfN`. The Lean file has comment headings "3.5 Nested diagrams" and "3.6 Voting among distinct components", and under them `support`, the independence of the success events of children with pairwise disjoint supports, and the series-of-parallel and parallel-of-series product formulas; the README's Layer 3 ends at 3.4 and states none of these (3.1 gives only the `k`-out-of-`S` event and its probability). All of them are true as stated (see the table); a reader cannot match them to prose. Add the fourth constructor and these statements to 3.1, and remove the two section numbers from the comments or give the README those sections.

## C05 — Section 3.3 promises five notions without stating any of them

Line 293 says to "define and analyze single-event vulnerabilities, component relevance, redundant basic events, minimum cut cardinality, and comparison of positive fault trees by failure implication". None has a definition or a result here, so an implementer cannot tell what is asked. State each as a sentence (for instance: a label `i` is a single-event vulnerability when `{i}` is a cut set; a label is redundant when it lies in no minimal cut set, and then the failure predicate does not depend on it), or cut the sentence.

## N01 — `Suggested.lean` imports another roadmap's module

Line 4 imports `TauCetiRoadmap.AgeingClassesAndCoherentSystems.Suggested`; a roadmap's Lean file imports only Mathlib and `TauCeti.*` modules, and a push with this import is refused. Only `binary_probability_eq_reliability` uses it. Either write the right-hand side out (`∑ s ∈ W, (∏ i ∈ s, p i) * ∏ i ∈ sᶜ, (1 − p i)`), or keep the statement in the README alone as the comparison with AgeingClassesAndCoherentSystems §1.1.

## N02 — The README writes its mathematics in LaTeX

About 240 places use `$…$` or `$$…$$` with TeX commands (the displays of 2.3, 3.1, 3.2, 3.3, 4.2, 4.3 and inline formulas from line 10 on). The house style is Unicode with code spans, a display as an indented code block.

## N03 — Declarations of `Suggested.lean` have no docstrings

Only one declaration has one. Each should state its mathematics; the module docstring would be titled "target signatures" and say which headline theorems are not statable.

## N04 — The `*Needs:*` paragraph of 3.2 holds remarks on sources

Line 275 continues after the prerequisites with three sentences on [N71], [W1400] and [P98]. Every sentence of a `*Needs:*` paragraph is read as a prerequisite; move them to the paragraph above.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 complement identity, bounds | fair coin, success `{H}` | `1/2 + 1/2 = 1`; closes with `measureReal_add_measureReal_compl` | true; Mathlib's | R03 |
| 1.2 intersection product | two fair bits and their XOR (pairwise, not mutually independent) | `P(⋂) = 1/4`, product `1/8`: mutual independence needed, as stated | true; Mathlib's | R03 |
| 2.1 series/parallel strongly coherent | `M = 2`, two components, `j = 1` | series, other at 2: `φ(k,2) = k ≥ 1`, `φ(0,2) = 0`; parallel, other at 0: same | true | none |
| 2.1 binary scale agrees with imported coherence | `M = 1`; empty component set | strong = ordinary = weak = relevance; empty set: no monotone system, Ageing has two coherent families | true on nonempty sets, as stated | none |
| 2.2 minimal vectors, closures | `φ = min` on `{0,1,2}²`, `j = 1` | path vectors `{(1,1)}`; cut vectors `{(0,2),(2,0)}`; closures have 4 and 5 points, `4 + 5 = 9` | true | none |
| 2.3 configuration formula (`system_probability_eq_sum`) | empty index type; series of two fair binary components | empty: both sides 1 or 0 (empty product 1); series: `1/4 = 1/4` | true | none |
| `binary_probability_eq_reliability` | `W = ∅`; `W` all sets; 2-out-of-3 at `p = 1/2` | `0 = 0`; `1 = 1`; `1/2 = 1/2` | true | N01 |
| 3.1 `toFaultTree_failureEvent`, `kOutOfN` | `k = 0`; `k = 3 > n = 2` | `k = 0`: failure `∅`, success all; `k > n`: failure all, success `∅` | true, complement law holds at both ends | none |
| 3.1 `k`-out-of-`n` probability | 2-out-of-3, `p = 1/2` | `(3 + 1)/8 = 1/2`, equal to Ageing §1.3's Check value | true | none |
| 3.1 nested formulas | groups containing `∅` | series of parallels: factor `1 − 1 = 0`, event `∅`: `0 = 0` | true | C04 |
| 3.2 chain rule (`pathProbability_eq_conditionalProduct`) | die, `A₁` even, `A₂ = {≤ 2}`; a prefix of probability 0 | `1/6 = 1 · 1/2 · 1/3`; null prefix: conditional measure is 0, both sides 0 | true with no positivity hypothesis | none |
| 3.2 partition sums | two paths with equal events | fails pairwise disjointness unless null: the partition predicate is needed, and is assumed | true | none |
| 3.3 cut event identity (`failureEvent_eq_union_cutEvents`) | fails iff `{1,2} ⊆ F` or `3 ∈ F`; non-monotone "fails iff `F = {1}`" | cuts `{1,2}`, `{3}`: top event `(F₁ ∩ F₂) ∪ F₃`; non-monotone: no correct family exists | true also without positivity: a correct family forces monotonicity | none |
| 3.3 unique minimal family | same predicate; redundant family `{1,2},{3},{1,3}` | `{1,3}` is a cut, not minimal; family correct, not minimal | true on a finite label type | none |
| 3.4 | its two results against 3.3 | both already in 3.3; the equivalence closes by `grind` | true, no new content | C02 |
| 4.1 disjointness, sum ≤ 1 | `I = {0,1}`, up at 0, down at 1; `I = ∅` | neither event: sum `< 1`; empty: sum 2, so nonemptiness needed and assumed | true | none |
| 4.1 `independent_intervalUpEvents` | empty time set; one component | all events the whole space: independent; one component: trivial | true | none |
| 4.2 rational representation | `a = b`; path 0 only at an irrational point; path 0 only from `b` on | `a = b`: both sides `{j ≤ Y(b)}`; second fails right continuity; third shows the terminal term is needed | true; finiteness of the state space not needed | none |
| 4.3 both chains | series of two binary components, `M = 1`, one time, `p = (1/2, 1/2)` | `ℓ⁰ = ℓ* = 1/4`, `h = 1/4`; `ℓ̄⁰ = 1/2`, `ℓ̄* = 3/4`, `1 − B̄ = 1/4` | `1/4 ≤ 1/4 ≤ 1/4`; extended thresholds give the right factors | R01, R02 |
| 4.3 last inequality of each chain | `t ∈ I` | `q_i^r({t}) ≥ q_i^r(I)`, bounds increasing in `q`: `B̄({t}) ≥ B̄(I)` | true for nonempty `I` | none |
| Layer 5 `structureFunction_rightContinuous` | finite index, discrete components, arbitrary `φ` | finite product of discrete spaces is discrete, so `φ` is continuous | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | AgeingClassesAndCoherentSystems §1.1 | yes, on main | yes: `IsCoherent`, `IsMonotoneSystem` | |
| 2.2 | AgeingClassesAndCoherentSystems §1.1 | yes | yes: working-set families, `minimalPaths`, `minimalCuts` | |
| 2.3 | AgeingClassesAndCoherentSystems §1.1 | yes | yes: `reliability W p` | the identity on an arbitrary probability space is this roadmap's own |
| 3.1 | AgeingClassesAndCoherentSystems §1.1 | yes | yes: `reliability`, series and parallel families | |
| 3.3 | AgeingClassesAndCoherentSystems §1.1 | yes | yes: `dual`, `minimalCuts`; cut sets here are `minimalPaths (dual W)` | conventions agree |
| 4.3 | AgeingClassesAndCoherentSystems §1.3 | yes | yes: `esaryProschan_bounds`, the singleton-time binary case | the association inequality is uncited (R02) |
| Layer 5 | AgeingClassesAndCoherentSystems §1.1 | yes | yes | |

- Downstream use: the bounds of 4.3, 7 clauses: monotone structure on the common scale → 2.1; minimal path and cut vectors → 2.2; component interval probabilities → 4.1; process independence → 4.1; real intervals → 4.2; association inequality → no provider named (R02); Lean statement → absent (R01).
- Downstream use: the cut-event identity of 3.3, 4 clauses: fault-tree failure event → 3.1; failure predicate → 3.3; correct family → 3.3; measurable cut event → 3.3; all in `Suggested.lean`.
- Source locators checked against the text: 0 (see Not verifiable).
- Library declarations opened at the pin: 8 (`measureReal_nonneg`, `measureReal_le_one`, `measureReal_mono`, `measureReal_congr`, `map_measureReal_apply`, `measureReal_add_measureReal_compl` in `Mathlib/MeasureTheory/Measure/Real.lean`; `iIndepSet_iff_meas_biInter`, `iIndepSets.meas_iInter` in `Mathlib/Probability/Independence/Basic.lean`). Tau Ceti at the pin searched for coherent systems and reliability: none.
- Cross-roadmap citations resolved: 7 of 7, all to AgeingClassesAndCoherentSystems on main; ImportanceSamplingAndVarianceReduction §4.1 read on main for R02.
- Dependency check: `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning. One-tactic probe on a copy: 10 of 11 sorried candidates closed (R03, C01). Elaborated types of six declarations read with `#check` against the README: binders as written, no section hypothesis lost.
- Overlap check: read AgeingClassesAndCoherentSystems, BranchingRandomWalkStoppingLines, PositiveSelfSimilarMarkovProcesses; nothing shared (Ageing's scope excludes multistate systems; the open and main roadmaps were searched for fault trees, event trees, `k`-out-of-`n`, minimal cuts and multistate systems: no other owner). The association inequality is owned by ImportanceSamplingAndVarianceReduction §4.1 (R02).
- Filed text: none found.

Source independence: 0 passages compared with 0 sources, since no source could be read; largest share [N07], 21 of 68 bracketed citations; contents of [N07] not compared. Layers 1 and 3 have no counterpart in [N07], so the five layers are not a run of its sections.

Research link: Layers 2 and 4 state the multistate monotone and coherent systems of Barlow–Wu (1978) and El-Neweihi–Proschan–Sethuraman (1978) and the interval availability bounds of Funnemark–Natvig (1985) and Natvig (1993), as surveyed by Natvig (2007); this rests on the README's own citations, not on a text read here.

Scope: mainstream mathematics — applied probability (reliability theory). Headline sources: Funnemark–Natvig, Adv. Appl. Probab. 17 (1985) and El-Neweihi–Proschan–Sethuraman, J. Appl. Probab. 15 (1978), both DOIs resolve to Cambridge journal pages; Natvig, Wiley encyclopedia (DOI resolves to Wiley); Rauzy, IEEE Trans. Reliab. 2001 (DOI resolves to IEEE). No cited work is by the pull request's author.

## Not verifiable

- [N07], Definitions 1–7 and Theorem 1 with their pages (2.1, 2.2, 4.1, 4.3 and the Conventions): the manuscript's host and the Wiley page were both refused or closed to this worker; the University of Oslo repository pages were refused too.
- [VA64] §4.1.1, pp. 19–20 (3.1): the NASA report server timed out twice.
- [N71] §2.2, pp. 9–12 and [W1400] Appendix I (3.2): the report hosts refused the request.
- [P98] pp. 169–183 (3.2), [R01] (3.3, 3.4), [BES61], [EP63] (3.1, 3.3), [BW], [EPS], [FN], [N93]: publisher pages behind a paywall or closed.
- 1.1, 1.2 and 4.2 cite no source; 4.2 says its representation is the roadmap's own, and it was checked by proof (table).

## Source issues

- none

## For the human reviewers

- Not tested: [N07] carries 21 of the 68 bracketed citations in the README body and every locator of Layers 2 and 4; its text could not be read here, so wording and arrangement were not compared with it.
- Licence: the README links [N07] to a copy on a library server in Göttingen, not the publisher's or the author's page; its status was not settled.

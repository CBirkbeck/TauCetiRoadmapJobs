# Review of ScatteredSpacesAndCantorBendixsonRank (pull request #3355 at 794e2ba)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was recomputed on degenerate and non-Hausdorff instances, each proof route was followed step by step, and the three cited sources were read at their locators; all eleven declarations elaborate with `sorry` as the only warning and none closes in one tactic. There are no small corrections and two format notes, neither blocking. One question on reuse of a public formalisation is left to the human reviewers.

## N01 — The base case of the Mazurkiewicz–Sierpiński induction is on p. 19, not p. 18

In 3.2 (README line 253) "the proof there starts from `(1, 1)`" follows the locator "p. 18". Page 18 carries the characteristic system and the statement; the proof, with its base case `(1, 1)`, opens p. 19 (MazurkiewiczSierpinski1920 lines 66–69 for the statement, lines 73–75 for the base case). Writing "the proof (p. 19) starts from `(1, 1)`" would make the locator exact.

## N02 — The scope paragraph could say where the "fewer than continuum many points" theorem is stated

The scope section says that this theorem "is not stated here; it follows from 4.1" (README line 413). The open roadmap CardinalInvariantsOfTopologicalSpaces states it as its 3.2, with scatteredness written out as form (ii) of 1.2 here, so the two do not collide. Once that roadmap is on main, a clause naming it would save a reader the search; nothing is needed before then.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `IsScattered` | empty space; discrete; `ℚ`; `[0,1]`; Sierpiński `{0,1}` | empty, discrete: scattered. `ℚ`, `[0,1]`: `s = univ` has no isolated point. Sierpiński: `1` isolated by `{1}`, singletons by `univ` | definition separates; Checks true | none |
| 1.2 `isScattered_tfae` | empty `X`; Sierpiński; `ℚ`; universe of `a` | empty: `univᵈ[0] = ∅`. Sierpiński: stages `{0,1}, {0}, ∅`. `ℚ`: every stage `ℚ`, kernel `ℚ`. `a : Ordinal.{u}` matches `X : Type u` | all four forms agree on each | none |
| 1.3 `IsScattered.prod` | `A ⊆ X × Y` nonempty, route recomputed; empty factor | `(U × V) ∩ A = {(x, y)}` from `U ∩ π₁(A) = {x}` and `V ∩ fibre = {y}`; empty product vacuous | true, no separation needed | none |
| 1.4 `IsScattered.of_surjective` | `[0,ω] → ℕ` cofinite (T1 target); `F' = ∅`; non-Hausdorff `X` | cofinite `ℕ`: preimages open, target not scattered, so T2 needed. `F' = ∅` gives `P = {f(x)}`, isolated. Route never uses T2 of `X` | true as stated; Check true | none |
| 2.1 countable stabilisation | `X = ∅`; `{0} ∪ {1/(k+1)}`; `ℚ`; arbitrary non-closed `s` | `∅`: `a = 0`. Sequence: kernel `∅` first at `a = 2`. `ℚ`: `a = 0`. Injection `b ↦ B_b` uses `x_b ∉ derivedSet (sᵈ[b])` only | true for every `s` | none |
| 2.2 finite top derivative | discrete `ℕ`; Sierpiński; `[0,ω]`; limit stage | `ℕ`: stages `ℕ, ∅`, no finite nonempty one. Sierpiński: `a = 1`, stage `{0}`, next `∅`. `[0,ω]`: `a = 1`, `{ω}`. Limit excluded by compactness | true without T1 or T2; Checks true | none |
| 3.1 `metrizableSpace_of_countable` | empty; finite; `[0,ω]`; `[0,ω₁]` (uncountable control) | `∩ U_y ⊆ ∩ closure U_y ⊆ W` after finite subcover of `X \ W`; `[0,ω₁]` not first countable at `ω₁` | true; countability needed | none |
| 3.2 `nonempty_homeomorph_Iic_opow_mul` | `a = 0`, 3 points; `n = 0` on `[0,ω]`, `a = 2`; `a = 1, n = 1, 2` | 3 points versus `[0,3]` of 4. `univᵈ[2] = ∅` versus `{0}`. Sequence `≅ [0,ω]`; two sequences `≅ [0,ω·2]` | hypotheses `a > 0`, `n ≥ 1` both needed; matches source Theorem 2.1 with Definition 1.2 | none |
| 3.3 countable compact spaces are ordinals | `m` points; infinite case; universes | `m` points: `γ = m − 1`, `[0, m−1]` discrete of `m` points. Infinite: `a > 0`, `γ = ω^a·n`, card `≤ max ℵ₀ (card a)`. `Iic γ : Type (u+1)`, homeomorphism universe-free | true | none |
| 4.1 maps onto `[0,1]` | `K = ∅`; `[0,ω₁]`; `K = [0,1]`; Cantor space | `∅`: scattered, no surjection. `[0,ω₁]`: scattered, image would be scattered by 1.4. `[0,1]`: identity. Cantor: binary sum surjects | both directions hold; Tietze instance for `unitInterval` exists | none |
| 4.2 `IsScattered.measure_eq_sum_dirac` | `K = ∅`; Dirac mass; Dieudonné measure on `[0,ω₁]`; chain step | `μ = 0`. `δ_x`: sum is `δ_x`. Dieudonné: all point masses `0`, mass `1`, not outer regular. `ν F ≥ ν F_i − μ(G \ F)` | true with T1 and outer regularity only; Check true | none |
| N01 locator | source statement and base case | statement: MazurkiewiczSierpinski1920 lines 66–69 (p. 18); base case lines 73–75 (p. 19) | locator one page early for the proof | format note |
| N02 neighbour statement | CardinalInvariantsOfTopologicalSpaces 3.2 | concludes `∃ x ∈ A, ∃ U, IsOpen U ∧ U ∩ A = {x}`: form (ii) of 1.2 | no shared declaration, no shared owner | format note |

Overlap check: read CantorSetAndCompactMetricSpaces, MetrizationTheorems, CardinalInvariantsOfTopologicalSpaces (open), BorelEquivalenceRelations, CountableStructureSpaces, CountableModelCounting (main); nothing shared. CardinalInvariantsOfTopologicalSpaces owns the theorem on fewer than continuum many points (its 3.2), which this roadmap leaves out; CountableModelCounting's back-and-forth scatteredness is a different notion.

Source independence: 13 passages compared with 3 sources, none shared; largest share PelczynskiSemadeni1959 and AlvarezSamaniegoMerino2018, 4 of 10 locators each; contents compared with both: independent (the routes of 1.4 and 4.1 differ from the source's).

Research link: 4.1 and 4.2 are conditions (3) and (10) of the main theorem of Pełczyński–Semadeni (1959) on `C(Ω)` for dispersed compact `Ω`; 3.2 is Mazurkiewicz–Sierpiński (1920), re-proved for metric spaces by Álvarez-Samaniego–Merino (2018). Rests on the sources read (PelczynskiSemadeni1959 lines 130–149; AlvarezSamaniegoMerino2018 line 409).

- Source locators checked against the text: 8 (AlvarezSamaniegoMerino2018 lines 94–98 and 409–411; MazurkiewiczSierpinski1920 lines 36–69 and 73–75; PelczynskiSemadeni1959 lines 106–111, 130–149, 140, 163–165).
- Library declarations opened at the pin: 31, among them `Mathlib/Topology/CantorBendixson.lean` 69, 83, 88, 100, 111, 125, 132, 135, 157, 167, 175; `Mathlib/Topology/Perfect.lean` 120, 190, 222, 257; `Mathlib/Topology/Order/Basic.lean` 342; `Mathlib/Topology/Metrizable/Urysohn.lean` 128; `Mathlib/Topology/TietzeExtension.lean` 101; `Mathlib/Analysis/Complex/Tietze.lean` 99; `Mathlib/MeasureTheory/Measure/Regular.lean` 385; `Mathlib/MeasureTheory/Measure/Typeclasses/SFinite.lean` 300; `Mathlib/MeasureTheory/Measure/Sum.lean` 39; `Mathlib/SetTheory/Cardinal/Aleph.lean` 508; `Mathlib/SetTheory/Cardinal/Ordinal.lean` 192; `TauCeti/Topology/MetricSpace/Perfect.lean` 58.
- Cross-roadmap citations resolved: 1 (BorelEquivalenceRelations on main lists Cantor–Bendixson ranks among the topics it leaves out, README line 744). No roadmap is a supplier.
- Duplication by object: no `IsScattered`, no countable-rank statement, no ordinal classification and no metrizability of countable compact spaces in the pinned Mathlib or Tau Ceti; Mathlib's file lists ranks as open work.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates, 10 `sorry` warnings and nothing else; the 11 elaborated types were compared with the README statements and none lost a binder.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `exact?`) on a copy: no theorem closes. All ten headline theorems of the README are stated.
- Automatic checks: all passed on this head. Title and description agree with the head (a new roadmap, ten theorems, one definition, no roadmap supplier).

## Not verifiable

- The journal version of Álvarez-Samaniego–Merino (AJMAA 16, 2019) was not read; Theorem 2.1 and Definition 1.2 were checked in the arXiv text, version 2.
- Mazurkiewicz–Sierpiński and Pełczyński–Semadeni were read as OCR of scans: the sentences are legible, several displayed formulas are not.
- Rudin's earlier paper, to which Pełczyński–Semadeni credit two implications, was not read; the credit itself is in their footnote.
- The LeanPool files: the repository's licence, the commit, and the presence of the three named ConwayRefinement declarations in the named files were confirmed; their statements, and the file of the `Scattered` predicate, were not opened.

## Source issues

- **Error** in MazurkiewiczSierpinski1920 at the theorem stated on p. 18: the source says a bounded closed countable set with characteristic system `(α, n)` is homeomorphic to a well-ordered set of type `ω^α·n + 1`, with no restriction on `α`; it should be required that `α ≥ 1`, since for `α = 0` the set has `n` points and the ordinal `n + 1`; affects a stated result.

## For the human reviewers

- Licence: the README says an implementer "may reuse or adapt" LeanPool/lean-pool (Apache-2.0, commit c948577) for the converse of 3.2 (README lines 382–400). No declaration of `Suggested.lean` was compared with that repository's files.

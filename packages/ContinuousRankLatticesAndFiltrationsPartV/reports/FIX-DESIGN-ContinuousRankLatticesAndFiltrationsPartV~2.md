# Repair of the design of ContinuousRankLatticesAndFiltrationsPartV, round 2

One review: REV-DESIGN-ContinuousRankLatticesAndFiltrationsPartV (one finding F01, one small
correction C01, two format notes N01 and N02, one question for the author). Files changed:
`packages/ContinuousRankLatticesAndFiltrationsPartV/design/README.md` and
`packages/ContinuousRankLatticesAndFiltrationsPartV/design/plan.json`. `sources.toml` is unchanged:
no source was added or dropped.

## F01 (P2) — applied

The finding is right. At the Tau Ceti pin cfcbe3f,
`TauCeti/MeasureTheory/Measure/Continuity.lean` line 194 declares
`TauCeti.tendsto_measure_symmDiff_iUnion_of_monotone`: for `t : ι → Set X` over a preorder with
countably generated `atTop`, with every `t i` measurable, `Monotone t` and `μ (⋃ i, t i) ≠ ∞`, the
function `i ↦ μ (t i ∆ ⋃ j, t j)` tends to 0. It is also used at the pin
(`TauCeti/MeasureTheory/Function/Lp/Indicator.lean` lines 688 and 754). The earlier design report
called it absent. That was wrong, so its "doubt 1" is withdrawn.

Old → new. 2.7(b), fourth route step: Mathlib `tendsto_measure_iUnion_atTop` / `tendsto_measure_iInter_atTop`
→ the Tau Ceti lemma for increasing A_n (with increasing Borel representatives), and, as filed,
complements for decreasing A_n. The 2.7 needs line, the plan's 2.7 prerequisites, the "From Tau Ceti" contracts and the Tau
Ceti line of Scope now name the lemma. The Mathlib contract line for
`MeasureTheory/Measure/Continuity.lean` now lists only `tendsto_measure_iUnion_atTop`, which 2.5(d) still uses. Nothing else
used `tendsto_measure_iInter_atTop`.

The same pattern elsewhere: this was the only filed library name that the design dropped as absent.
The earlier triage and design reports list no other such name, and `HolderOnWith.exists_eqOn_holderOnWith_closure`, the only other Tau Ceti name in the filed text,
was already carried.

## Small corrections and format notes

- **C01 applied.** The source paragraph of 2.6 now reads "the relation Grid". At the source commit,
  `Grid` in P2/Score/Grid.lean is `def Grid (f g x : Score L) (u : ℝ × ℝ → ℝ) : Prop` (OAI26lib
  Grid.lean extraction line 24), and `Grid.law`, `Grid.pair`, `Grid.fst`, `Grid.snd` and `Grid.add` are lemmas
  of its namespace (lines 66, 73, 165, 166, 207). I searched the README for the same construction. "The structure Score" (1.1),
  "the structure Valid" (1.3) and "the structure IsMap" (1.4) are right: FlagsCore.lean line 13,
  Levels.lean lines 81 and 125 declare them with `structure`. `HasGap` is a `class` (Levels.lean
  line 101) and `Event` an `inductive` (Event.lean line 119), as the README already says.
- **N01 applied.** 1.1(a) gains one sentence. The name "spectral family" is the lattice form. Tau Ceti
  `TauCeti.SpectralFamily` is the Hilbert-space notion on another carrier, and this roadmap does not use it.
  The sentence describes it by its fields at the pin
  (`TauCeti/Analysis/InnerProductSpace/ProjValMeasure/SpectralFamily.lean` lines 66–79): orthogonal
  projections, monotone, strongly right-continuous, with strong limits 0 at −∞ and the identity at +∞.
- **N02 applied.** The route of 2.5(d) now reads "1.3(b) above and
  ContinuousRankLatticesAndFiltrations §1.3(b)".

## The question for the author (3.8 needs 1.3)

No step of the routes of 3.8 uses 1.3 of this roadmap. 3.8(d) uses 2.7(b), 2.5(a) and 1.2(c), and the
values of monotone countable joins come from ContinuousRankLatticesAndFiltrations §1.3(b). The need
is in the filed §8 needs line ("§§1–3, 5 and 7"), so it is carried as filed. The previous design
report already lists this under its doubts (item 4). It adds a scheduling edge 1.3 → 3.8 that the section
check accepts, and I changed nothing for it.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.7(b) step, increasing A_n | X, Y independent uniform on [0, 1]; A_n = Q(1/n, 0), increasing to A = (0, ∞) × [0, ∞) | ν(A_n) = 1 − 1/n, ν(A) = 1, ν(A_n △ A) = 1/n → 0; lemma's hypotheses: ι = ℕ, A_n closed hence Borel, monotone, ν(⋃ A_n) = 1 ≠ ∞ | holds | route cites the Tau Ceti lemma |
| 2.7(b) step, decreasing A_n through complements | X = 0, Y uniform on [−1, 1]; A_n = Q(0, −1/n), decreasing to A = Q(0, 0) | ν(A_n) = (1 + 1/n)/2, ν(A) = 1/2. Complements {s < 0} ∪ {t < −1/n} increase to {s < 0} ∪ {t < 0} = ℝ² ∖ A, with masses (1 − 1/n)/2 → 1/2. (ℝ² ∖ A_n) △ (ℝ² ∖ A) = {s ≥ 0, −1/n ≤ t < 0} = A_n △ A, mass 1/(2n) → 0 | holds | complement step written |
| finiteness needed for the complement step | Lebesgue measure λ on ℝ² (not of the form ν_(x,y)); A_n = {s ≥ n}, decreasing to ∅ | λ(A_n △ ∅) = ∞ for every n; the union of complements has infinite measure, so the lemma's hypothesis fails | ν finite is needed, and holds: ν(ℝ²) = val(⊤) < ∞ (2.5(b)) | "ν being finite" kept in the route |
| representatives of increasing classes | classes A_1 ⊆ A_2 ⊆ … up to null sets, Borel representatives B_n | B′_n = B_1 ∪ ⋯ ∪ B_n is increasing; B′_n △ B_n ⊆ ⋃_(k≤n) (B_k ∖ B_n), a finite union of null sets, so B′_n represents A_n | holds | "with increasing Borel representatives" |
| 2.5(d) route (N02), μ_x((a, ∞)) = val(x_(>a)) | x = 1_S at a = 0 and a = 1 | μ((0, ∞)) = val(S) (the atom at 1), x_(>0) = S; μ((1, ∞)) = 0, x_(>1) = ⊥, val 0 | holds | citation reordered only |
| 1.1(a) comparison clause (N01) | the fields of `TauCeti.SpectralFamily`; E_t = x_(−t) for x = 1_S | fields: `isStarProjection'`, `monotone'`, `tendsto_nhdsGT'` (strong right-continuity), `tendsto_atBot'` → 0, `tendsto_atTop'` → ξ. For 1_S: E_t = ⊥ for t < −1, S on [−1, 0), ⊤ for t ≥ 0, increasing, ⨅_(u>−1) E_u = S = E_(−1) | the clause's description agrees with the fields; no section cites the name | one sentence |
| Mathlib contract line for `tendsto_measure_iUnion_atTop` | the statement at the pin (Mathlib `MeasureTheory/Measure/Continuity.lean` line 197) | `Monotone s → Tendsto (μ ∘ s) atTop (𝓝 (μ (⋃ n, s n)))`: increasing families; still cited on the 2.5 needs line and in the route of 2.5(d) | holds | "used in 2.5(d)" |

No Check or worked example uses the changed route step. The Checks of 2.7 (measure algebra, two lines,
the independent uniform pair, sums) were re-read, and none depends on which lemma gives ν(A_n △ A) → 0.

## Checks

Dependency check:

```
candidate: ContinuousRankLatticesAndFiltrationsPartV is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartIV (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1123 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIV (#7652 at 425b25c); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 3852316)
sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

The citation resolver (`roadmaps resolve` on the README) found no cross-roadmap citation and no Lean
name missing. It did not check names outside the roadmap repository on this host, so I checked the
two Tau Ceti names this round adds at the pin myself: `TauCeti.tendsto_measure_symmDiff_iUnion_of_monotone`
(Continuity.lean line 194) and `TauCeti.SpectralFamily` (SpectralFamily.lean line 66).

A design has no `Suggested.lean`, so nothing was elaborated and there is no `#check` comparison to
report.

## For the maintainer

- No name that other roadmaps cite changed. No section, layer or target was added, removed or
  renumbered. The plan's `gaps` stays empty.
- The withdrawn "doubt 1" of the previous design report should not be repeated downstream. The filed
  citation of the Tau Ceti lemma was correct.

## Beyond the filed text

- 1.1(a): one sentence comparing the lattice notion of spectral family with Tau Ceti `TauCeti.SpectralFamily`.
- 2.7(b) route: the choice of increasing Borel representatives, and the identity
  (ℝ² ∖ A_n) △ (ℝ² ∖ A) = A_n △ A that spells out the filed "complements if decreasing".
- "From Tau Ceti": an entry for `TauCeti/MeasureTheory/Measure/Continuity.lean` stating the lemma's
  hypotheses.

## Doubts about the filed text

None. The previous design report's doubt 1 (the Tau Ceti lemma absent at the pin) is withdrawn: the
lemma is at the pin, as filed.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| General inputs (Tau Ceti: `HolderOnWith.exists_eqOn_holderOnWith_closure` and `TauCeti.tendsto_measure_symmDiff_iUnion_of_monotone`, §7) | Exact supplier contracts, "From Tau Ceti"; Scope and ownership | same (the second name restored) |
| §7 Quadrant representation (route step on monotone limits, needs line) | 2.7 | same: the route step and needs line carry the filed citation again, with the filed "complements if decreasing" written out |
| §5 Rank measures and joint rank measures (route of (d)) | 2.5 | reworded (order of the two citations only) |
| §6 Reparametrisation and images of laws (source paragraph) | 2.6 | same (the kind of `Grid` corrected in the README's source paragraph, which the filed text does not describe) |
| §1 Real filtrations of a complete lattice ((a)) | 1.1 | same (statement unchanged; one comparison sentence added) |

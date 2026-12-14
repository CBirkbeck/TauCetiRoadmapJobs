# Review of MetrizationTheorems (pull request #3217 at 5e4ae71)

**Verdict:** accepted

**Summary.** Accepted: no finding. All nine theorems and their routes were recomputed (the `2⁻ⁿ` separation of each stage in 1.2, the three moves of 2.1, the disjointness in 2.2 and 2.3, the embedding of 2.4, the shrinking argument of 3.2 and the point of `U ∩ V` in 3.3), every Check was evaluated, and no sentence was found false; `Suggested.lean` elaborates with `sorry` as its only warning and every cited Mathlib name exists at the pin. There are no small corrections and no format notes. Stone 1948 and Dydak were read at their locators and agree; Michael, Bing, Rudin and Munkres could not be read legally, and the human reviewers have three points to note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `IsDiscreteFamily`, `IsSigmaLocallyFinite`, `IsSigmaDiscrete` | intervals `(1/(n+1), 1/n)`; one nonempty set at two indices; empty members; a singleton family | every nbhd of 0 meets infinitely many indices; index set `{i, j}` not subsingleton, so not discrete; empty members harmless; singleton discrete | the intended object; pairwise disjointness excluded by the first Check; Bing's form equivalent for injective indexing, both directions | none |
| 1.2 Stone refinement | centres `y`, `z` of `D n i`, `D n j`, `i < j`; `X = ∅`; indiscrete two-point space | `d(y, z) ≥ 3·2⁻ⁿ`, minus `2·2⁻ⁿ` (strict): points `> 2⁻ⁿ` apart; a ball of radius `2⁻ⁿ⁻¹` has diameter `≤ 2⁻ⁿ`; `𝒱 = ∅`; `𝒱 = {univ}` | true; construction is Mathlib's `D n i` in `Mathlib/Topology/EMetricSpace/Paracompact.lean`; Stone's Remark gives the stages | none |
| 1.3 σ-discrete base | `x ∈ O`, `B(x, 2⁻ᵏ⁺¹) ⊆ O`, `x ∈ V ⊆ B(y, 2⁻ᵏ)` | `d(x, v) < 2⁻ᵏ + 2⁻ᵏ = 2⁻ᵏ⁺¹`, so `V ⊆ O`; `ℕ × ℕ` reindexing keeps stages discrete | true | none |
| 2.1 Michael | indiscrete two-point space; K-topology; first covering stage `m` of a point | both sides hold; right side holds (countable subcover), left fails, regularity fails; later stages miss `⋃ 𝒱 m`, earlier ones finite; `Â` open as complement of a closed union | true both ways; forward direction needs no regularity | none |
| 2.2 Bing | `ι = ∅`; two members; K-topology with `{0}`, `{1/n}`; point of `U i ∩ U j` with `n ≤ k` | trivial; normality; no disjoint neighbourhoods although countable covers are σ-discrete; point in `P n i ⊆ Q n j` and outside `closure (Q n j)`: contradiction | true; regularity needed; route uses only local finiteness of stages, as the text says | none |
| 2.3 perfect normality | `Iic ω₁`; K-topology; indiscrete two-point space; `A`, `C` disjoint closed | `{ω₁}` not Gδ; countable base, not normal; closed sets `∅`, `univ` are Gδ; `G n \ ⋃ m ≤ n, closure (H m)` and its mirror disjoint, cover `A`, `C` | true; conclusion `PerfectlyNormalSpace`, not T₆, is right | none |
| 2.4 pseudometrizability | coordinates `n ≤ N` and `n > N`; `dist (Φ x) (Φ x₀) < f_D(x₀)/(n+1)`; indiscrete two-point space | finitely many nonzero coordinates near `x₀`, each within `ε`; tail `≤ 1/(N+2) < ε`; then `f_D(x) > 0`, `x ∈ D ⊆ O`; `Φ` constant | true; `Φ` continuous and inducing; no T₀ used; no circularity with 2.3 | none |
| 3.1 Nagata–Smirnov, Bing | indiscrete two-point space; K-topology; uncountable discrete space; `X = ∅` | regular with base `{univ}`, not T₀, not metrizable; Hausdorff, countable base, not regular; singletons a discrete base, no countable base; both sides hold | true; both equivalences follow from 1.3 and 2.4 with the named instances | none |
| 3.2 Smirnov | `Iio ω₁`; doubled-origin interval; `Iic ω₁`; `x ∈ closure (w s)` versus not | locally metrizable Hausdorff, not paracompact; compact, locally metrizable, not T₂; compact T₂, not first countable at `ω₁`; `𝓑 n` locally finite in either case, `D ∩ w s = D` for `D ⊆ w s` | true; each hypothesis needed; `IsLocallyMetrizable` has a real body | none |
| 3.3 non-normal product | `A ∩ C`; point `b`; glued point on `F_{n+1}` and `G`; countable `ι`; finite fibre | every value at most once: injection `ι → ℕ`, impossible; value 1 repeats, values `≥ 2` once, 0 never: `b ∈ C`; `G` misses `F_{n+1} \ F_n`, labels agree on `F_n`: point in `U ∩ V`; metrizable; compact Hausdorff | true; Stone's Theorem 3 with values shifted to `0`, `1` | none |

- Source locators checked against the text: 8 (Stone 1948: definition of paracompact p. 977, Theorem 1, Remark and Corollary 1 p. 979, Theorem 3 pp. 980–981, Theorem 4; Dydak: Corollaries 3.11 with its proof, 5.5, 5.6). Munkres Lemma 41.3 and Theorem 41.5 agree with the lecture notes the References name.
- Library declarations opened at the pin: 30 (the 29 names of the supplier contracts by `#check`, and `Counterexample.Omega1Space.not_normalSpace_Iio_prod_Iic_omega_one` in `Counterexamples/Omega1Space.lean`, with the Sorgenfrey instances and `not_metrizableSpace` in `Counterexamples/SorgenfreyLine.lean`). Mathlib and Tau Ceti hold no σ-locally finite or σ-discrete family, no collectionwise normality, no local metrizability, no Nagata–Smirnov or Smirnov theorem; `Mathlib/Topology/Separation/NotNormal.lean` has only a cardinality criterion.
- Cross-roadmap citations: none in the README; no supplier table is due.
- Elaboration: `Suggested.lean` elaborates, 8 `sorry` warnings and nothing else; the 12 elaborated types were compared with the README statements, no binder lost, generality equal. One-tactic probe (`infer_instance`, `rfl`, `simp`, `simp_all`, `tauto`) closes none of the 8 theorems.
- Automatic checks: all passed. Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`. No change outside the folder.
- Pull-request text: title and description agree with the head (new roadmap, Mathlib only, 8 theorems and 4 definitions, 2.3 not stated in Lean).
- Downstream use: Nagata–Smirnov–Bing (3.1), 5 clauses: `MetrizableSpace` → Mathlib; `T3Space` → Mathlib; `IsTopologicalBasis` → Mathlib; `IsSigmaLocallyFinite` → 1.1; `IsSigmaDiscrete` → 1.1. Smirnov (3.2), 4 clauses: `MetrizableSpace`, `ParacompactSpace`, `T2Space` → Mathlib; `IsLocallyMetrizable` → 3.2. Stone (1.2), 5 clauses: `PseudoMetrizableSpace`, open cover, `LocallyFinite` → Mathlib; refinement spelled out in the statement; `IsSigmaDiscrete` → 1.1. All three are in `Suggested.lean` and elaborate.
- Headline theorems: 1.2, 1.3, 2.1, 2.2, 2.4, 3.1, 3.2, 3.3, all stated; 2.3 is a route step and follows from 2.4 with Mathlib's instance (confirmed by `inferInstance`).

Overlap check: read SorgenfreyLineAndClassicalCounterexamples, PeanoContinuaAndHahnMazurkiewicz, CardinalInvariantsOfTopologicalSpaces, ScatteredSpacesAndCantorBendixsonRank, CantorSetAndCompactMetricSpaces; nothing shared (the Sorgenfrey roadmap owns paracompactness of the Sorgenfrey line by its own route, which this roadmap's scope excludes; the others use only Urysohn's theorem from Mathlib).

Source independence: 11 passages compared with 3 texts (Stone 1948, Dydak, the lecture notes on Munkres §41), none shared beyond formulas the mathematics forces; largest share Munkres and Dydak, 6 each of 20 locators; contents compared with Dydak (sections 1–9, partitions of unity): independent; Munkres's own text and contents could not be read, by section number (§40 → 2.3, 2.4, 3.1; §41 → 2.1; §42 → 3.2, with Layer 1, 2.2 and 3.3 outside it) the layers do not follow it.

Research link: the headline targets are the theorems of A. H. Stone (1948), Bing (1951), Michael (1953) and Nagata–Smirnov as the README's references give them; Dydak (2003) derives the same criteria in a study of partitions of unity and dimension. Rests on the README's references and on Stone and Dydak as read.

## Not verifiable

- Michael 1953 (Theorem 1, Lemmas 1–2, p. 833): the publisher's archive refused the request by DOI and by direct address; no other legal copy found.
- Rudin 1969: the same.
- Bing 1951 (definitions p. 176, Theorem 2 p. 177, Theorem 3 pp. 178–179): the publisher's page is on a host the sources service does not classify.
- Munkres (Lemma 40.1, Theorems 40.3 and 42.1): the book is not open; the lecture notes for §§40 and 42 are on a host the service does not classify. Lemma 41.3 and Theorem 41.5 were read in the notes for §41 only.

## Source issues

- none

## For the human reviewers

- Scope: the subject is classical general topology (Stone 1948, Bing 1951, Michael 1953, Nagata–Smirnov), textbook material in Munkres Chapter 6. The README names no consumer roadmap; its scope section mentions dimension theory and partitions of unity without naming one.
- Not tested: Munkres shares the largest number of locators (6 of 20, with Dydak). Its text and table of contents were not read; the README takes its numbering from R. Gardner's lecture notes (References, Munkres entry), of which only §41 was readable.
- Licence: Michael 1953, Bing 1951 and Rudin 1969 could not be opened here, so the wording of 2.1, 2.2 and the conventions on Bing's definition was not compared with them.

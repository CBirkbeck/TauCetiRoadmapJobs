# Review of SlopesOfHermitianVectorBundles (pull request #4811 at 2defaf5)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `7d85c93`. The two rewritten sentences (the overview and the Downstream consumers paragraph) say that FaltingsFinitenessAndIsogenyTheoremsPartII takes the attained maximal slope, the morphism inequality and the metric-rescaling law from 2.1, 2.2, 2.4 (a), 1.3 and 3.5. They also say that it asks ArakelovGeometryAndAbelianHeights for the symmetric-power bound with `2·log r`. Each claim holds against those sections, against the consumer's README at this head and against the cited sources, and no finding remains. Accepted with two small corrections, both about the pull request's description, and no format note. One fact about a source licence, unchanged from earlier reviews, is left for a human.

## C01 — The description says FaltingsFinitenessAndIsogenyTheoremsPartII takes the symmetric-power bound from 4.5, and the head does not

A reader of the description would expect that consumer to have closed its symmetric-power gap with 4.5 (b2). The description says it "takes the maximal slope, the morphism inequality, metric rescaling and the maximal slopes of symmetric powers from RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles §§1.3, 1.3a, 1.7, 2.1, 2.2, 2.4, 3.5 and 4.5", and that it "closes five slope and tangent-metric gaps". At this head, that README cites §§1.3, 1.7, 2.1, 2.2, 2.4 and 3.5 of this roadmap and never 1.3a or 4.5 (the *Needs:* lines of its §§2.3 and 2.4 and its Layer 2 dependency list). Its supplier contracts still declare `gap:hermitian-symmetric-power-slope`, addressed to ArakelovGeometryAndAbelianHeights. Of the five slope and tangent-metric gaps it had at the merge base, it closes four: the maximal-slope, morphism-slope, metric-rescaling and tangent-metric gaps. The last sentence of the same description paragraph and this README's two rewritten sentences agree with the head, so the paragraph contradicts itself.

Something like this would be right: "closes four slope and tangent-metric gaps and gains a supplier: it takes the maximal slope, the morphism inequality and metric rescaling from SlopesOfHermitianVectorBundles §§1.3, 1.7, 2.1, 2.2, 2.4 and 3.5, and the semistable tangent bundle from ArakelovGeometryAndAbelianHeights §3.7; it keeps `gap:hermitian-symmetric-power-slope`, since 4.5 (b2) gives `2·log r` only for `r ≤ 2`". The sentence saying 4.5 (b2) is enough would then go. The other option applies if closing that gap was the intent: change the consumer and this README's two sentences instead.

## C02 — #3027 rewrites the same two paragraphs in the opposite sense, and the description does not say how the two are reconciled

Whichever pull request merges second has to choose an owner, not just merge lines. At #3027's head this README keeps "FaltingsFinitenessAndIsogenyTheoremsPartII does not consume this roadmap" (its Downstream consumers paragraph and overview). It names ArakelovGeometryAndAbelianHeights §§1A.3, 1A.4, 1A.5 and 1B.5, sections #3027 adds, as the home of the same three statements. #3027's ArakelovGeometryAndAbelianHeights says, in its own Downstream consumers paragraph, that this consumer takes them from its Layers 1A–1B. Here, the consumer and this README name 2.1, 2.4 (a) and 3.5 of this roadmap. Against `main` this pull request is right: `main` has no Layer 1A or 1B in ArakelovGeometryAndAbelianHeights, and this roadmap owns these statements there. The two heads conflict textually in this README. The description's general rule ("whichever merges second is rebased on the other") covers the text, but it names the #3027 conflict only for AnalyticNumberTheoryPartI and GeometryOfNumbersAndQuadraticArithmetic.

One sentence in the description's notes for review would settle it. It would name this conflict and say which reading survives. For example: if #3027 merges first, the rebase points FaltingsFinitenessAndIsogenyTheoremsPartII at ArakelovGeometryAndAbelianHeights §§1A.3, 1A.5 and 1B.5 and keeps #3027's form of these two paragraphs. If this pull request merges first, #3027 rewrites them to match.

## Previous findings

The previous review of this folder, of #3027 at `f0da4ff`, had no finding and no small correction. Its one format note (N01) is about the Method label of 3.2, which only #3027 adds and this head does not contain. There is nothing to account for here.

<details><summary>What was checked</summary>

The automatic checks passed on the worker's run. A rerun flagged only the files changed in the other roadmap folders this pull request revises (set aside below). The check that every supplier a roadmap cites comes earlier in the merge order and that no citation closes a cycle found no problem across 48 roadmaps and 182 supplier edges, which matters here because the change names a new consumer of this roadmap; and `Suggested.lean`, unchanged by this pull request, elaborates with no output. The source locators behind the changed sentences were read in Bost 2001, Bost 1996, Gaudron 2008 and Gaudron–Rémond 2014. The consumer's README was read at this head, and this README and ArakelovGeometryAndAbelianHeights were read at #3027's head. Nothing in the changed passages was unverifiable.

</details>

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Downstream consumers: attained `μ̂_max` with `−h_Ē(e) ≤ μ̂_max(Ē)` (2.1) | `ℤ ⊕ (ℤ, e^(−c)|·|)`, `x = e₂`, `x = e₁`; `ℤ²`, `x = (1,1)`, `x = (2,0)` | `c ≤ c` (equality); `0 ≤ c`; `−½ log 2 ≤ 0`; `h = log 2 − log 2 = 0`, `0 ≤ 0` | as stated in 2.1 | none |
| Invariance of `μ̂_max` under finite extension (3.5) | `ℤ²` over `ℚ(i)`, line `(1, i)`; ideal `(1+i)` | normalised degree `−2·log√2/2 = −½ log 2 < 0`, `μ̂_max` stays `0`; `(1+i)`: `−½ log 2` before and after | as stated | none |
| Morphism inequality `μ̂_min(Ē) ≤ μ̂_max(F̄) + h(φ)` (2.4 (a), 2.2, 1.3) | projection `x ↦ x₂` with `‖e₁‖ = e^(−c)`; identity `Ō_K → (O_K, 2|·|)`, `K = ℚ(i)`; `φ = 0` | `0 ≤ 0 + 0`; `0 ≤ −log 2 + log 2`; zero map excluded (no height), as 2.4 and the consumer state | holds, tight | none |
| Metric-rescaling law, now cited as 2.1 alone (was "2.1 with 1.7") | trivial line, squared norm ×4; `ℤ ⊕ (ℤ, e^(−c)|·|)` ×`c₀` | `μ̂ = −log 2 = −½ log 4`; `μ̂_max = c − ½ log c₀`; 2.1 states it for `μ̂_max`, `μ̂_min` | as stated | none |
| `2·log r` requested; 4.5 (b2) gives it for `r ≤ 2` only | `r = 1, 2, 3`; `n = 0`; `Sym²(ℤ²)` | `0 = 0`; `2 log 2 = 1.386` both; `3.178 > 2.197`; `0 ≤ 0`; `0.347 ≤ 2.77` | as stated | none |
| Overview: the consumer takes the first three here, asks ArakelovGeometryAndAbelianHeights for the fourth | consumer README at this head, supplier contracts and *Needs:* lines | cites §§1.3, 1.7, 2.1, 2.2, 2.4, 3.5; `gap:hermitian-symmetric-power-slope` addressed to ArakelovGeometryAndAbelianHeights | true at this head | none |
| Description: the consumer takes 1.3a and 4.5, closes five gaps (C01) | consumer gaps at merge base and at head | base: 5 slope/tangent gaps; head: 4 closed, symmetric-power gap kept; 1.3a and 4.5 cited nowhere | contradicted | C01 |
| #3027's version of the same paragraphs (C02) | this README and ArakelovGeometryAndAbelianHeights at #3027's head | "does not consume this roadmap"; owners §§1A.3, 1A.5, 1B.5 there; 2.1, 2.4 (a), 3.5 here | divergent owners | C02 |

- Downstream use: the consumer's slope inputs for Bost's period theorem, 5 clauses: attained `μ̂_max` with the vector bound → 2.1; invariance under extension → 3.5; morphism inequality → 2.4 (a) with 2.2 and 1.3; metric rescaling → 2.1; symmetric powers with `2·log r` → no provider here for `r ≥ 3`, declared as `gap:hermitian-symmetric-power-slope` to ArakelovGeometryAndAbelianHeights.
- Source locators checked against the text: 9. Bost2001 §4.1.1 p. 195 (line 1356), Lemma 4.2 (ii) p. 196 (line 1396), (4.6) p. 196 with `2r log r` (line 1404). Bost1996 Prop. A.2 pp. 148–149 (lines 813–817), Prop. A.4 p. 149 (line 827), §4.3 p. 131. Gaudron2008 Déf. 5.4 p. 64 (line 1488), Rem. 5.5 p. 65 (line 1499), Thm 7.1 p. 82 with `2ℓn log n` (line 2062). GaudronRemond2014 §6.8 p. 22 with `(g + ½) log g` (lines 1236–1246). Printed pages were read from the running heads.
- Cross-roadmap citations resolved: the consumer's README at this head (the §§2.3 and 2.4 *Needs:* lines, the Layer 2 dependency list, and the supplier contracts with five slope entries and two gaps). ArakelovGeometryAndAbelianHeights at this head: §3.7 present, no μ̂_max. At #3027's head: this README's overview and Downstream consumers, and ArakelovGeometryAndAbelianHeights §§1A.3–1A.5, 1B.5 and its Downstream consumers.
- Record: no heading, layer, statement, Check or Lean declaration added, removed or renumbered. The dropped clause about isometric base change of tangent symmetric powers matches the consumer, which now takes it from ArakelovGeometryAndAbelianHeights §3.7.
- Dependency check: `depcheck: 48 roadmaps, 182 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. None of this roadmap's suppliers names the consumer as a supplier, so the new consumer edge closes no cycle.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file declares nothing, so there is no `#check` comparison and no one-tactic probe.
- Automatic checks: the worker's run passed everything. My rerun failed only the count of files outside the folder (below).
- The pull request's title and description were read against this head (C01, C02). The description does state that this roadmap's overview and Downstream consumers paragraph are rewritten.

Overlap check: read AdelicHeightsAndSuccessiveMinima (main and #4770), ArakelovGeometryAndAbelianHeights (this head and #3027), HeightsForLogSingularMetrics, ChowFormsAndHeightsOfSubvarieties, ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties. The change touches one shared object: the maximal slopes and Bost's slope inequality the consumer takes. On `main` this roadmap owns them; #3027 moves them to ArakelovGeometryAndAbelianHeights Layers 1A–1B (C02). Nothing else is shared newly.

Source independence: 2 changed passages compared with 4 sources (changed passages only: Bost1996, Bost2001, Gaudron2008, GaudronRemond2014 at the statements they refer to). Nothing is shared beyond formulas and section numbers. The largest share among texts is Gaudron2008, with 18 of about 59 citations of texts. Contents were not compared, since the change adds, removes and reorders no layer.

Research link: Layers 2–3 give the slope inputs of Bost's (1996) proof of the Masser–Wüstholz period theorem, which FaltingsFinitenessAndIsogenyTheoremsPartII uses. Layer 6 states Chen's (2010) convergence of normalised maximal slopes. Layer 5, 1.2a and 6.7b are inputs of Alpöge's announced formal proof (2026) of GRH for Dirichlet L-functions. This rests on the README's Summary, Downstream consumers and References, and on Bost1996 §4.3 and App. A.

## Not verifiable

- Nothing in the changed passages. The sources settled as uncertified and the empty BostGilletSoule1994 extraction are not cited by them.

Automatic checks set aside as false positives: the check that a pull request changes no file outside the folder under review counted 45 files. All of them lie in the other roadmap folders this pull request revises, each of which has its own review, so nothing here changes a file that is not the pull request's own.

## Source issues

- none

## For the human reviewers

- Layer 5, 1.2a (iii) and 6.7b have [FormalProof] as their only source: a public Lean repository published without a licence (README References). This change does not touch them; the fact is unchanged from earlier reviews.

# Review of SlopesOfHermitianVectorBundles (pull request #4811 at 97f490e)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `7d85c93`. The two rewritten sentences (the overview and the Downstream consumers paragraph) were checked against 1.3, 2.1, 2.2, 2.4 (a), 3.5 and 4.5 (b2), against the cited sources and against FaltingsFinitenessAndIsogenyTheoremsPartII at this head. Their mathematics holds and no finding remains, so the folder is accepted. There are two small corrections and no format note. The first matters: both sentences still say that the consumer requests the symmetric-power bound from ArakelovGeometryAndAbelianHeights through a declared gap, and at this head the consumer takes it from 4.5 (b2) and declares no such gap. One fact about a source licence, unchanged from earlier reviews, is left for a human.

## C01 — Both rewritten sentences say FaltingsFinitenessAndIsogenyTheoremsPartII requests the symmetric-power bound from ArakelovGeometryAndAbelianHeights; at this head it takes it from 4.5 (b2)

A reader of this README is told that one of Bost's four slope statements has no provider at ranks `r ≥ 3`, and is sent to a gap declaration that no longer exists. The overview (line 16) says the consumer "takes the first three from this roadmap and requests the fourth from ArakelovGeometryAndAbelianHeights, with the constant `2·log r`". The Downstream consumers paragraph (line 1168) says it "takes from this roadmap three slope statements", that the fourth "it requests from ArakelovGeometryAndAbelianHeights in its supplier contracts (`gap:hermitian-symmetric-power-slope`)", and that "no statement here gives the requested constant at those ranks".

At this head the consumer's README says otherwise. Its supplier contracts state that §4.5 (b2) of this roadmap gives `μ̂_max(SymⁿĒ) ≤ n(μ̂_max(Ē) + log r + (r(r−1)/2) log 2)` for every `r ≥ 1` and `n ≥ 0`, with the remark that the constant depends only on `r`, "which is all that Bost's route uses". The *Needs:* lines of its §§2.3 and 2.4 and its Layer 2 dependency list cite §§1.3, 1.3a, 1.7, 2.1, 2.2, 2.4, 3.5 and 4.5 here. The token `gap:hermitian-symmetric-power-slope` occurs in no README of the pull request except this one. The consumer's statement of 4.5 (b2) agrees with line 616 here, and the numerical comparison in line 1168 (`3.18` against `2.20` at `r = 3`) is correct; only the account of who supplies what is out of date.

The smallest change is to the two sentences. In the overview: "…are the slope statements of Bost's proof of the period theorem, which FaltingsFinitenessAndIsogenyTheoremsPartII takes from this roadmap; for the symmetric powers it uses the constant of 4.5 (b2), which is `2·log r` for `r ≤ 2` (Downstream consumers)." In Downstream consumers: "takes from this roadmap four slope statements", then, for the fourth, "the bound `μ̂_max(Sym^n Ē) ≤ n·(μ̂_max(Ē) + log r + (r(r − 1)/2)·log 2)` of 4.5 (b2), with the quotient norms of 1.3a, for every rank `r ≥ 1` and every `n ≥ 0`; Bost's route needs only a constant depending on `r`, and the constant is `2·log r` for `r ≤ 2` and larger from `r = 3`". The clause naming the gap and the clause "no statement here gives the requested constant" would go. The last sentence of the description's paragraph on this consumer, which reports this README as describing the bound as requested from ArakelovGeometryAndAbelianHeights, would then go too.

## C02 — #3027 rewrites the same two paragraphs in the opposite sense, and the description does not say how the two are reconciled

Whichever pull request merges second has to choose an owner, not just merge lines. At #3027's head this README keeps "FaltingsFinitenessAndIsogenyTheoremsPartII does not consume this roadmap" in its Downstream consumers paragraph and has that consumer request all four statements from ArakelovGeometryAndAbelianHeights, to which #3027 adds Layers 1A–1B for them. Here the consumer and this README name 2.1, 2.4 (a), 3.5 and (the consumer) 4.5 (b2) of this roadmap. Against `main` this pull request is right: `main` has no Layer 1A or 1B in ArakelovGeometryAndAbelianHeights, and this roadmap owns these statements there. The description's notes for review name the #3027 conflicts in AnalyticNumberTheoryPartI, GeometryOfNumbersAndQuadraticArithmetic, GeneralizedRiemannHypothesisFromWindowBounds and HermitianFormsAndLattices, but not this one.

One sentence in the notes for review would settle it, for example: if #3027 merges first, the rebase keeps #3027's form of these two paragraphs and points FaltingsFinitenessAndIsogenyTheoremsPartII at the sections of ArakelovGeometryAndAbelianHeights that #3027 adds; if this pull request merges first, #3027 rewrites the two paragraphs to match.

## Previous findings

The previous review, at `2defaf5`, had no finding and two small corrections; the folder has not changed since.

- C01 (the description said the consumer takes the symmetric-power bound from 4.5 while the consumer still declared the gap): partly repaired. The consumer was changed to match the description: it now cites §4.5 (b2) and §1.3a and has dropped `gap:hermitian-symmetric-power-slope`, so the description's "closes five slope and tangent-metric gaps" and its list of sections are true at this head. This README's two sentences were not changed with it, and now disagree with the consumer (C01 above).
- C02 (the conflict with #3027 in these two paragraphs is not named in the description): not repaired; repeated as C02 above.

<details><summary>What was checked</summary>

The automatic checks passed on this head. The check that every supplier a roadmap cites comes earlier in the merge order and that no citation closes a cycle found no problem across 48 roadmaps and 182 supplier edges. `Suggested.lean`, unchanged by this pull request, elaborates with no output. The sections the changed sentences cite (1.3, 2.1, 2.2, 2.4 (a), 3.5, 4.5 (b2)) were reread and their source locators for the symmetric-power bound reopened in Bost 1996, Bost 2001 and Gaudron 2008. The consumer's README was read at this head, and this README at #3027's head. None of the targets of the seeded sample lies in the changed or affected passages. Nothing in the changed passages was unverifiable.

</details>

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Downstream consumers: attained `μ̂_max` with `−h_Ē(e) ≤ μ̂_max(Ē)` (2.1) | `ℤ²`, `e = (1,1)`, `e = (1,0)`; `ℤ ⊕ (ℤ, e^(−c)|·|)`, `e = e₂` | `−½ log 2 ≤ 0`; `0 ≤ 0`; `c ≤ c` (equality) | as stated in 2.1 | none |
| Invariance of `μ̂_max` under finite extension (3.5) | `ℤ²` over `ℚ(i)`, line of `(1, i)` | normalised degree `−½ log 2 < 0`; `μ̂_max` stays `0` | as stated | none |
| Morphism inequality `μ̂_min(Ē) ≤ μ̂_max(F̄) + h(φ)` (2.4 (a), 2.2, 1.3) | identity `ℤ → (ℤ, 2|·|)`; projection `ℤ² → ℤ`; `φ = 0` | `0 ≤ −log 2 + log 2`; `0 ≤ 0 + 0`; zero map excluded by hypothesis | holds, tight | none |
| Metric-rescaling law (2.1) | trivial line, squared norm × 4; general `c₀` | `μ̂ = −log 2 = −½ log 4`; `μ̂_max` shifts by `−½ log c₀` | as stated | none |
| 4.5 (b2) against `2·log r` (line 1168) | `r = 1, 2, 3, 4`; `Sym²(ℤ²)`, `n = 0` | `0 = 0`; `1.386 = 1.386`; `3.178 > 2.197`; `5.545 > 2.773`; `0.347 ≤ 2.77`; `0 ≤ 0` | comparison true | none |
| "takes the first three … requests the fourth from ArakelovGeometryAndAbelianHeights" (lines 16, 1168) | consumer README at this head: contracts, *Needs:* lines, gap tokens | cites §§1.3, 1.3a, 1.7, 2.1, 2.2, 2.4, 3.5, 4.5; states 4.5 (b2) with `log r + (r(r−1)/2) log 2`; 0 occurrences of the gap token | out of date | C01 |
| #3027's version of the same paragraphs | this README at #3027's head, Downstream consumers | "does not consume this roadmap"; all four requested from ArakelovGeometryAndAbelianHeights | divergent owners | C02 |

- Downstream use: the consumer's slope inputs for Bost's period theorem, 5 clauses: attained `μ̂_max` with the vector bound → 2.1; invariance under extension → 3.5; morphism inequality → 2.4 (a) with 2.2 and 1.3; metric rescaling → 2.1 (with 1.7); symmetric powers, constant depending only on `r` → 4.5 (b2) with 1.3a.
- Source locators checked against the text: 3, for the bound the changed text discusses. Bost1996 Prop. A.4 (line 827); Bost2001 (4.6) with `2(rk E) log(rk E)` (line 1404); Gaudron2008 Thm 7.1 (line 2062).
- Cross-roadmap citations resolved: 3. The consumer's README at this head (supplier contracts, the *Needs:* lines of §§2.3 and 2.4, the Layer 2 dependency list; no `gap:hermitian-*` token); ArakelovGeometryAndAbelianHeights at this head (§3.7 present, no `μ̂_max`); this README at #3027's head.
- Record: no heading, layer, statement, Check or Lean declaration added, removed or renumbered against the merge base.
- Dependency check: `depcheck: 48 roadmaps, 182 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file declares nothing, so there is no `#check` comparison and no one-tactic probe. Library declarations opened: none needed.
- Automatic checks: all passed on the worker's run; none set aside.
- The pull request's title and description were read (the full text) against this head: C01 and C02. The description states that this roadmap's overview and Downstream consumers paragraph are rewritten.

Overlap check: read AdelicHeightsAndSuccessiveMinima, HeightsForLogSingularMetrics, ChowFormsAndHeightsOfSubvarieties (on `main`) and ArakelovGeometryAndAbelianHeights (this head; #3027 through this README at its head). The first three cite this roadmap's §§1.1, 1.3, 2.1, 4.3, 6.6, 6.7a and own none of its objects. The maximal slopes and slope inequalities the changed text concerns are owned here on `main`; #3027 would move them to ArakelovGeometryAndAbelianHeights (C02). Nothing else shared.

Source independence: 2 changed passages compared with 3 sources (changed passages only: Bost1996, Bost2001, Gaudron2008 at the statements they refer to); nothing shared beyond formulas and section numbers. Largest share Gaudron2008, as in the previous review (18 of about 59 citations of texts). Contents not compared: the change adds, removes and reorders no layer.

Research link: Layers 2–4 give the slope inputs of Bost's (1996) proof of the Masser–Wüstholz period theorem, used by FaltingsFinitenessAndIsogenyTheoremsPartII; Layer 6 states Chen's (2010) convergence of normalised maximal slopes; Layer 5, 1.2a and 6.7b are inputs of Alpöge's announced formal proof of GRH for Dirichlet L-functions. Rests on the README's Summary, Downstream consumers and References, and Bost1996 App. A.

## Not verifiable

- Nothing in the changed passages. The sources settled as uncertified are not cited by them.

## Source issues

- none

## For the human reviewers

- Layer 5, 1.2a (iii) and 6.7b have [FormalProof] as their only source: a public Lean repository, with no licence stated in the README's References entry. This change does not touch them; the fact is unchanged from earlier reviews.

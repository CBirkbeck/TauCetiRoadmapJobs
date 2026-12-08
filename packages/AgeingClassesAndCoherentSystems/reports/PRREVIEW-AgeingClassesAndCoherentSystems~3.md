# Review of AgeingClassesAndCoherentSystems (pull request #4779 at a4a9bb5)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired (the limit in the route of 2.1 now rests on continuity from below, which holds for every finite measure), and the repairs introduce no new problem in the mathematics. The new interior-case Check of 1.6 was recomputed exactly and holds for all 61 systems it names. There are three small corrections (two pointers and one justification), none blocking. The questions for the human reviewers on the two unreadable sources and on licences stand as before.

## C01 — The Mathlib contract places `MeasureTheory.tendsto_measure_iUnion_atTop` in a file that does not contain it

In the Mathlib contracts (line 600) the declaration is located in `Mathlib/MeasureTheory/Measure/MeasureSpace.lean`. At the pin it is in `Mathlib/MeasureTheory/Measure/Continuity.lean` (`[Preorder ι] [IsCountablyGenerated atTop] (hm : Monotone s)`, as the contract describes it), and the cited file has no declaration of that name. Change the file name.

## C02 — "See the last Check for when it is" in 1.6 points at the wrong Check

The paragraph on the meaning of "S-shape" (line 257) sends the reader to the last Check for the interior case. The last Check is the exact computation over all coherent systems; the interior case is the Check before it. Would say "see the Check on the interior case".

## C03 — In the interior-case Check, `univ ∈ W` is not obtained "as in step 4"

The Check (line 296) says "As in step 4, `∅ ∉ W` and `univ ∈ W`". Step 4 gets `univ ∈ W` from a working singleton, which the hypothesis of this Check excludes. Here `univ ∈ W` because a set of `n − 1` components works and `W` is closed upwards (or because a relevant component gives a working set). The conclusion is right; would replace the reason for `univ ∈ W` by one of these.

## Questions for the author

- Could the Esary–Proschan bounds (1.3) and the IFRA closure theorem (3.1) also carry locators into the refereed literature (Esary–Proschan, Birnbaum–Esary–Marshall, or Barlow–Proschan)? Neither text they are cited to could be read from a legal place, so I could not check what those texts prove.
- 3.1 says "(Enger, Sats 4, for monotone systems.)". Does Enger state it for monotone systems, or for coherent ones with the extension made here? The text was not readable.

## Previous findings

- R01 — repaired: "the sets `Ioi z_n` increase to `Ioi z` and `μ (Ioi z_n) → μ (Ioi z)` by continuity from below"; the *Needs:* lines of 2.1 and 2.2 and the Mathlib contract no longer name `ProbabilityTheory.cdf`.
- C01 (earlier) — repaired: "Brown–Mol's coherent set systems are our monotone systems, and relevance is needed, see the Checks below".
- C02 (earlier) — repaired: "'S-shape' here means that `h(p) − p` changes sign at most once on `(0, 1)`", with the interior case added as a Check; its pointer is C02 above.
- N01 (earlier) — repaired: the description no longer refers to a screening note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.6 interior-case Check | all coherent systems, `n = 2, 3, 4` (2, 9, 114); 2-out-of-3; bridge | 61 systems of the kind (1 + 60; none for `n = 2`); all have `h < p` below `1/|W|`, `h > p` above `1 − 1/|dual W|`; 2-out-of-3: `1/4 ≤ 1/2 ≤ 3/4`; bridge: each 4-set contains `{1,4}` or `{2,5}` | holds; bound `h ≤ |W| p²` needs only `N_0 = N_1 = 0` | C02, C03 |
| 1.6 theorem and its new gloss | same enumeration, exact rationals on a grid of 1999 points | sign change of `h(p) − p` inside `(0, 1)` for exactly the 61 systems above; others one sign; Brown–Mol's definition has (i) supersets, (ii) `∅ ∉ S`, (iii) `X ∈ S` | gloss agrees with source and with `IsMonotoneSystem` | none |
| 2.1 route, irrational weights | `2δ_0` (previous counterexample to the old step); general `x < y`, `a_n < a` | `z_n − z = (a_n − a)x + (a − a_n)y = (a − a_n)(y − x) > 0`; `2δ_0`: `S(z_n) = 2 → 2` for `z < 0`, `0 → 0` for `z ≥ 0` | step true for every finite measure | none |
| 2.2 route, `S(0) ∈ {0, 1}` | `½δ_0 + ½δ_1`; `δ_0` | weights: `−δ·t'/(t'+δ) + t'·δ/(t'+δ) = 0`; `⋃_k Ioi (1/(k+1)) = Ioi 0`; mixture: `S(0) = 1/2`, `t' = 1/2`, bound `→ 1 > 1/2` so not IFR; `δ_0`: `S(0) = 0` | holds | none |

The rows for the untouched statements stand as in the previous review, of `4ad4af7`.

- Source locators checked against the text: 1 (Brown–Mol §1, p. 2, printed page read from the page foot; BrownMol lines 30–34, 61–67, 82–86), for the two sentences 1.6 adds.
- Library declarations opened at the pin: `MeasureTheory.tendsto_measure_iUnion_atTop` (`Mathlib/MeasureTheory/Measure/Continuity.lean`), `ENNReal.tendsto_toReal` (`a ≠ ∞`; `Mathlib/Topology/Instances/ENNReal/Lemmas.lean`), `Real.continuousAt_const_rpow` (`a ≠ 0`; `Mathlib/Analysis/SpecialFunctions/Pow/Continuity.lean`). Hypotheses as the contract states them.
- Cross-roadmap citations: none added or changed; the diff touches no supplier citation. Dependency check: `depcheck: 47 roadmaps, 172 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` is unchanged since `4ad4af7` and elaborates with `sorry` as the only warning (16). The one-tactic probe and the signature comparison stand as in the previous review.
- Pull request text read against this head: it describes 1.6 as at most one crossing with the interior case in the README, and names both suppliers; nothing contradicted. No file changed outside the folder.
- Automatic checks: all passed; none set aside.

Overlap check: read StochasticOrders (main and open revision), IdentifiabilityOfFiniteMixtures, GaussianTailsAndOrthantProbabilities; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only: 4 passages compared with 1 source (Brown–Mol), none shared; largest share Enger, 7 of 15 locators (Mteza 6), neither readable; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layer 1 states the Esary–Proschan bounds and the fixed-point results of Birnbaum, Esary and Saunders (1961) that Brown and Mol (2017) compare node reliability against; Layers 2–3 are the ageing classes StochasticOrders names as the reliability side of its transform orders. Rests on the README and Brown–Mol §1.

## Not verifiable

- Enger, *Om IFRA-fördelningar* (locators of 1.4, 2.2, 3.1, 3.3): no legal copy found by the previous review; not looked for again, the change does not touch these locators.
- Mteza, MSc dissertation (locators of 1.1, 1.2, 1.3, Example 9): as in the previous review.
- The declarations credited to PaperLib, atlas-lean and viridis-canon: those repositories were not opened.

## Source issues

- **Error** in BrownMol at §1, second listed result of Birnbaum–Esary–Saunders, p. 2: the source says every coherent set system of order at least 2 has at most one fixed point in the open unit interval, with coherence defined without relevance; it should be restricted to systems in which every component is relevant (the sets containing one fixed element, order 2, have reliability `p`); affects nothing.

## For the human reviewers

- **Scope.** 13 of 15 locators point to a three-page KTH course note in Swedish (Enger) and an MSc dissertation (Mteza); the refereed literature is named once, second-hand (Birnbaum–Esary–Saunders 1961 as cited by Brown–Mol), in the README's References.
- **Licence.** Enger's note is on a course page and Mteza's dissertation on its university repository; neither host could be classified, and neither text states a licence that could be read.
- **Licence.** The README credits three outside Lean libraries (PaperLib, Apache-2.0; atlas-lean; viridis-canon) and says 2.2 restates PaperLib results in its own shape; the Lean was not compared with those files.
- **Not tested.** The two sources with the largest shares of locators (Enger 7, Mteza 6 of 15) could not be read, so wording and arrangement were compared with Brown–Mol only.

# Review of PotentialAutomorphyDworkMotivesPartII (pull request #5289 at 97d1f97)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `4afc439` (0 lines), so this round read the pull request's title and description against this head. They now describe this roadmap's change correctly: of the four supplier contracts it had on `main`, three are citations (ComplexComparisonPartII §C5.8, LefschetzPencilsAndVanishingCycles §1.13, and the new PadicDifferentialEquationsAndRigidCohomology §RD.3.55), and the description names the one it keeps. No finding and no small correction; one format note carried over, not blocking. Nothing is left for a human to decide.

## N01 — The twisted modular curve is cited under two numberings

The *Needs:* lines of §9.11 and §9.12 (lines 1513 and 1537) cite ModularCurves §5.3, while the Layer 9 Dependencies (line 1586), the scope list (line 1633) and the supplier contract (line 1735) write ModularCurves §5C. Both resolve, since ModularCurves keeps a table of its former numbering (Layer 5C is Layer 5.3); one spelling throughout would spare a reader the lookup.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — repaired: the description now says this roadmap "keeps one of its four declarations, with its contract unchanged and no unit written for it: `curve-crystalline-companions` against PadicDifferentialEquationsAndRigidCohomology"; README §7.12 and its contract agree.
- N01 — not repaired: lines 1513 and 1537 write "ModularCurves §5.3", lines 1586, 1633 and 1735 "ModularCurves §5C". Written again as N01.

<details><summary>What was checked</summary>

The folder is identical to the one read at `4afc439`; none of the supplier folders its changed passages cite (PadicDifferentialEquationsAndRigidCohomology, ComplexComparisonPartII, LefschetzPencilsAndVanishingCycles, ModularCurves) changed since then either. The seeded sample falls in no changed passage, so no source locator was reread.

Title and description against this head. The folder's change against `main` is 32 lines of the README (17 insertions, 15 deletions): no heading, layer or Lean declaration removed, added or renamed, and no supplier added or dropped. `main` declared four contracts here; the head keeps one. The description's sentences on this roadmap were each compared with the README:

- "PotentialAutomorphyDworkMotivesPartII cites ComplexComparisonPartII §C5.8 … and LefschetzPencilsAndVanishingCycles §1.13": the *Needs:* lines of §2.1 and §7.10 and the supplier contracts do.
- The table of new units gives §RD.3.55 for this roadmap: §7.12 cites it in its *Needs:* line and its route, and the supplier's consumer list names §7.12.
- "§RD.3.55 also states Drinfeld–Kedlaya's coefficient form …, which PotentialAutomorphyDworkMotivesPartII §7.12 derives from the form without coefficients for its companions": §7.12 says the same and carries the derivation.
- "keeps one of its four declarations … Its other three become citations": agrees with the diff against `main`.
- The title's 55 was recomputed from the bullets (35 + 2 + 4 + 6 + 4 + 1 + 2 + 1), and "35 new units in 12 supplier roadmaps" from the table of new units (11 + 6 + 3 + 3 + 2 + 1 + 2 + 1 + 1 + 3 + 1 + 1). "24 README files" agrees with the list of changed files, which lie in this folder and the 23 other roadmap folders that are the pull request's own.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.12 | PadicDifferentialEquationsAndRigidCohomology §RD.3.55 | yes, at this head (added by this pull request, last unit of its layer) | yes | perfect `k`, `K = W(k)[1/p]`, smooth irreducible `X`, indecomposable convergent `F`-isocrystal: `a_i − a_{i+1} ≤ 1`; §7.12 uses the form without coefficients on a curve over a finite field |
| §2.1 | ComplexComparisonPartII §C5.8 | yes, on `main` | yes | as in the review of `4afc439` |
| §7.10 | LefschetzPencilsAndVanishingCycles §1.13 | yes, on `main` | yes | as in the review of `4afc439` |
| §9.11, §9.12 | ModularCurves §5.3 | yes, on `main` ("The twisted curve `Y(ρ)`"; its table maps Layer 5C to Layer 5.3) | yes | as in the review of `4afc439` |

Automatic checks: all pass on this head. The check that every supplier this roadmap cites comes before it in the merge order reported `28 roadmaps, 140 edges, 0 problem(s)`: no upward citation and no cycle. `Suggested.lean` elaborates with nine `sorry` warnings and nothing else.

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §7.12 route: coefficient form from §RD.3.55 without coefficients | `[L:ℚ_p] = 2`, underlying generic slopes `2,2,0,0` | `L`-normalised slopes `2,0`, gap `2 > 1`; summands have gaps `≤ 1`, so slopes all `≥ 2` or all `≤ 0`; grouping gives `L`-stable `𝓔₁ ⊕ 𝓔₂` | decomposable with `L`-action, as the route concludes | none |
| §RD.3.55 as cited: hypothesis cannot be dropped, bound sharp | `𝟙 ⊕ 𝟙(p²)`; Legendre `H¹`, `p` odd | slopes `2,0`: gap 2, decomposable; Legendre generic `1,0`: gap 1; supersingular `1/2,1/2`, sum 1 on both | consistent with §7.12(iii) | none |
| §7.12: forgetting `L` loses indecomposability | `𝟙 ⊗ L` | `L`-linear endomorphisms `L`, a field: no idempotent but `0,1`; underlying object `𝟙^{[L:ℚ_p]}` | as stated | none |
| Description: "keeps one of its four declarations" | contracts in the README on `main` and at the head | `main`: 4 (Griffiths residue, tame point specialization, slopes of indecomposables, curve companions); head: 1 (curve companions) | true | none |
| Title: "55" | bullets of the description | `35 + 2 + 4 + 6 + 4 + 1 + 2 + 1 = 55` | consistent | none |
| Description: "35 new units in 12 supplier roadmaps" | rows of its table | `11 + 6 + 3 + 3 + 2 + 1 + 2 + 1 + 1 + 3 + 1 + 1 = 35`, 12 rows | consistent | none |

The rows for the untouched statements stand as in the previous review, of `4afc439`.

- Source locators checked against the text: 0; the folder is unchanged and no sampled target lies in a changed passage.
- Cross-roadmap citations resolved: the 4 rows of the citation table, against `main` and, for §RD.3.55, this head.
- Library declarations opened: none; no Lean declaration changed.
- Dependency check: `depcheck: 28 roadmaps, 140 edges, 0 problem(s)`.
- Elaboration with `lake env lean`: nine `sorry` warnings (lines 83, 116, 172, 191, 211, 230, 265, 276, 286), nothing else; the file is identical to `main`'s, so the one-tactic probe and the `#check @name` comparison were not rerun.
- Record: 10 layers at the merge base, 10 at the head; no heading removed, added or retitled.
- Overlaps: no id this README cites is dropped by an open pull request and this change drops none. The open pull request that divides layers into sections conflicts with this one in AutomorphicCongruences and VectorBundlesAndIsocrystals, not in this folder; the one marking the core roadmaps merges cleanly. AlgebraicModuliForArithmeticGeometry §7.10.3, which three open pull requests add, is not cited by this roadmap: the second to merge renumbers its addition and its citations.
- The description was read in full, beyond the quoted part, for the sentences naming this roadmap.

Overlap check: read PotentialAutomorphyInfrastructurePartII, EllipticCurveModularityImaginaryQuadratic, ModularityAndLanglandsExtensionsPartII; nothing shared.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder has no changed passage since `4afc439`; largest share Qian (named 120 times in the README, against 59 for Barnet-Lamb et al.); contents not compared again, since no layer is added, removed or reordered.

Research link: §§7.12–7.13 obtain generic crystalline ordinarity of Dwork motives from Drinfeld–Kedlaya's slope theorem (2017), as Boxer–Calegari–Gee–Newton–Thorne (2023, Proposition 4.2.6) do toward Ramanujan and Sato–Tate for Bianchi modular forms; Layer 9 builds Qian's switching argument for potential automorphy. Rests on the README's summary, BCGNT25 §4.2 and DK17 §5.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none

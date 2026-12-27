# Review of MixedHodgeModulesAndIrregularHodgeTheory (pull request #6898 at 3b35981)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this folder. The README, Lean signatures and library pins are unchanged since the previous review; the 64 changed lines are generated progress records and the core marker inherited from main. One inherited small correction and one format note remain, neither blocking; D01 stays deferred, and there is no new question for a human reviewer.

## Deferred findings

- D01 — stands

## C01 — Untouched text: five supplier gaps remain in README.md §§1.5, 3.1, 4.2, 5.1, 10.5 and 10.7

The unchanged contracts still declare regular-holonomic stability, rational/complex local-system comparison, holonomic specializability, the Cohen–Macaulay property of normal semigroup algebras, and rounded toric vanishing. In a separate change, state them in SpringerResolutionAndCharacteristicCycles Layer H, ComplexComparisonPartII Layer C6, GroebnerGeometry's layer containing §G2, and AnalyticToricGeometryPartII Layer 0, respectively, and cite their sections; a statement special to this roadmap belongs here. All five are inherited from main.

## N01 — Untouched text: README.md gives extraction-line locators on 23 lines

Examples are “Sai90 lines 3249–3251” in Conventions, line 58, and “AS lines 569–573” in §10.6, line 1055. In a separate change, remove these extraction-line references while keeping the published theorem, section or page locators beside them.

## Previous findings

The previous report had no P1 or P2 finding. Its corrections and note are accounted for as follows:

- C01 — not repaired: the five inherited gap contracts remain; carried as C01.
- C02 — not repaired: deferred (D01).
- N01 — not repaired: the same 23 README lines retain extraction-line locators; carried as N01.

## Verified sound

| Statement | Instances tried | Values on one side | Values on the other side | Result / change |
|---|---|---|---|---|
| §4.1 compatibility Check, cited by the merged progress text | Coordinate planes A=⟨e₁,e₂⟩, B=⟨e₂,e₃⟩, C=⟨e₁,e₃⟩ in ℂ³ | A∩(B+C)=A, dimension 2 | (A∩B)+(A∩C)=⟨e₂⟩+⟨e₁⟩=A, dimension 2 | Common coordinate splitting; compatible |
| §4.1 pairwise-compatibility negative control | A=ℂe₁, B=ℂe₂, C=ℂ(e₁+e₂) in ℂ² | A∩(B+C)=A, dimension 1 | A∩B=A∩C=0; sum has dimension 0 | Triple fails distributivity; each pair has a common basis |

The rows for untouched statements stand as in the previous review, of `5bc8f57`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | EnhancedDerivedSheaves §§0.1–0.4, E1.4 | yes, main | yes | Module-sheaf derived categories, replacements, tensor, internal Hom and derived functors |
| 1.6 | ComplexComparisonPartII §C-1.1 | yes, main | yes | Analytic local models and analytification; separated schemes give Hausdorff spaces |
| 1.6 | ComplexComparisonPartII §C6.1 | yes, main | yes | Compact-support theory without paracompactness; the stated restricted domain for Rf_! |
| 1.7 | ComplexComparisonPartII §§C-1.1, C-1.2 | yes, main | yes | Smooth analytic charts and flat completed-stalk comparison, retaining nilpotents |

- Source sample: §4.1's two compatibility Checks recomputed; Sai88, Remark 1.2.15, printed p. 870, supports the distributivity criterion. No README target or source locator changed since `5bc8f57`.
- Library and signatures: `TauCeti.IsComplexAnalyticSpace` and `TauCeti.ComplexAnalyticSpace`, `TauCeti/Geometry/ComplexAnalyticSpace/Basic.lean`, lines 367 and 432, retain local models without global separation assumptions; 13 supplied elaborated signatures agree with the unchanged Lean declarations, with no lost section binder.
- Supplier citations: the four rows above resolve on main; DonaldsonThomasTheoryDictionary still cites §§1.6–1.7 for analytic perverse sheaves and flat Borel–Moore pullback.
- Change ownership and PR text: only README.md differs from the merge base in this folder; no layer or existing item is removed. The description correctly names the two additions and the four updated lists. The outside-folder diff is empty after excluding the four assigned folders and their fingerprint record; `core = true` is appropriate.
- Fingerprints: all six editorial classifications for this folder agree with comparison against the receiving branch; §§1.1–1.5 are unchanged and their dependency paragraph only gains separately scoped needs for §§1.6–1.7.
- Automatic checks: targeted build and supplier-gap check passed; the five gaps are inherited. Fresh dependency output: `depcheck: 180 roadmaps, 1085 edges, 0 problem(s)`. Fresh section output: `sections: 0 finding(s) against 1852cceb1965 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/MixedHodgeModulesAndIrregularHodgeTheory/Suggested.lean` succeeded, with one expected `declaration uses sorry` warning and no errors.
- Filed text: none found.

Overlap check: read KloostermanMomentsAndPotentialAutomorphy, LefschetzPencilsAndVanishingCycles and EtaleDualityAndPerverseSheaves. The first consumes this roadmap's Hodge theory; the latter two own trait/étale cycles and étale perverse operations, distinct from its analytic categories. No ownership change occurred. The other open change to this folder merges cleanly; the two shared supplier-id collisions concern SchemeAndStackFoundations, reviewed separately.

Source independence: changed passages only: no README or Lean passage changed, and no source or locator was added. One unchanged compatibility passage was compared with Sai88, Remark 1.2.15, without copied exposition. FSY remains the largest source identified by the previous review; no layer was added, removed or reordered, so arrangement was not compared again.

Research link: the headline targets are Saito's theorems on Hodge modules (1988, 1990), Esnault–Sabbah–Yu's `E₁`-degeneration (2017) and Fresán–Sabbah–Yu's Kloosterman results; the added 1.6 is the setting in which Brav–Bussi–Dupont–Joyce–Szendrői (2015, §2.6) build perverse sheaves of vanishing cycles. Rests on the README's summary and BBDJS15 §2.6 as read.

Scope: mainstream mathematics — the added sections state results of Brav–Bussi–Dupont–Joyce–Szendrői, J. Singul. 11 (2015) (venue from its DOI, 10.5427/jsing.2015.11e; text read from arXiv:1211.3259v4) and Verdier, Astérisque 36–37 (1976), pp. 101–151 (title page read on Numdam); no author is the pull request's; the sections serve DonaldsonThomasTheoryDictionary.

## Not verifiable

- BBDJS15 journal pagination remains unchecked: the previous review read arXiv:1211.3259v4, whose pagination the README explicitly uses.

Automatic checks set aside as false positives: the rule excluding changes to unrelated roadmaps flags SchemeAndStackFoundations, but that roadmap is explicitly included in this pull request and has its own review; the reported placement of §1.33 belongs to that review and does not block acceptance of this folder.

## Source issues

- none

## For the human reviewers

- none


# Review of RefinedTraceMethods (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `88b1f7a`. Accepted with no finding. The one changed sentence, in the SolidAnalyticRings contract, cites EnhancedDerivedSheaves §E5:presentability.6, which this pull request adds. That section states the interchange of κ-filtered colimits with κ-small limits for spaces and spectra, which covers the ω₁, countable case that SolidAnalyticRings §4.1 takes for the arbitrary-coproduct passage of its §6.4. There is one small correction, about untouched text and not blocking, no format note, and one question of scope and licence for the human reviewers, as in the earlier review.

## C01 — Untouched text: README, citations of AInfCohomology §AI.7.2 (lines 539 to 4146): four Lean names are attributed to AInfCohomology, which declares none of them

These are `AInf.Trace.tate`, `AInf.Trace.tateFinite`, `AInf.Trace.tateOrbit` and `AInf.Trace.completedTateComparison`, at README lines 539, 821, 825, 1193, 1197, 1258, 1380, 1418, 2102, 2331 and in the AInfCohomology supplier contract at 4146. A reader who searches for them to find the supplier's statement finds nothing. Neither AInfCohomology's README nor its `Suggested.lean`, on main or at this head, contains any `AInf.Trace` name, and the pinned Tau Ceti and Mathlib contain none of the four. §AI.7.2 does state the objects, in its unit titled *Circle actions, homotopy fixed points and Tate constructions*: the completed comparison `(X^{t𝕋})^∧_p≃(X^{tC_p})^{h(𝕋/C_p)}` for bounded-below circle spectra and the Tate-orbit vanishing are among its clauses.

Line 4146 already cites that unit by its title. A separate pull request could drop the backticked names there and, at the other lines, cite the unit by its title or write the names in prose as proposed names. The change under review does not touch these lines.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result/change |
|---|---|---|---|
| EnhancedDerivedSheaves §E5:presentability.6, spaces (cited by the changed line 4148) | κ=ω, J=ℕ, K two points; K=∅; control K=ℕ discrete | `F(n,−)={0..n}`: ℕ×ℕ both sides. K=∅: `colim_J ∗≃|Nℕ|≃∗`, and ∗. Control `F(n,k)=∗ (k<n), ∅`: ∅ vs ∗. | Pass; the κ-smallness bound is needed. |
| §E5:presentability.6, spectra | κ=ω₁, J=ω₁, K=ℕ discrete; control κ=ω, J=ℕ | `F(α,k)=𝕊 (k<α), 0`: for α≥ω, π₀ is ∏ℤ on both sides. Control: π₀ is ⊕ℤ on the left and ∏ℤ on the right. | Pass; covers §4.1's countable K. |
| The dependency claim in the changed line | SolidAnalyticRings §6.4 *Needs* (line 603), §4.1 (387–393) | §6.4 needs "§4.1 (the arbitrary-coproduct passage)". §4.1 has κ=ω₁ and K countable (<ω₁) and needs E5:presentability.6. | Pass; the sentence is accurate. |
| SolidAnalyticRings §6.4 as the bullet records it | p=2, X=Y=𝕊^∧_2; X=Y=H𝔽_p | Both sides are `e_2(𝕊^∧_2)` with π₀(∗)=ℤ₂. The unit ℤ→ℤ₂ is injective, not onto, so the inclusion is lax. The H𝔽_p case gives the dual Steenrod algebra, already p-complete. | Pass. |
| §6.2, Wagner 2.11(d) comparison (affected passage, sample) | P=R=δ𝕊; control M=P=∏_ℕδ𝕊 (not nuclear) | P=R: M→M is the identity. Control: π₀ gives `⊕_m∏_nℤ` versus `∏_n⊕_mℤ`, and the identity of P lies only in the latter. | Pass; nuclearity is needed. |
| AInfCohomology §AI.7.2 completed Tate comparison (C01) | X=Hℚ and X=Hℤ, trivial action | Hℚ: `Hℚ^{tC_p}=0`, so the right side is 0, and the completed left side is 0. Uncompleted: π₀ is ℚ≠0. | Pass; the completion is needed. |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, SolidAnalyticRings bullet (line 4148) | SolidAnalyticRings §§1.1–1.5, 2.1–2.4, 6.4 | yes, SolidAnalyticRings README 47–293, 589 | yes | §6.4 states e_p, the tensor equivalence, the completed unit and the lax inclusion as recorded. |
| same | SolidAnalyticRings §4.1, the interchange it takes | yes, line 393 *Needs*; 833 contract | yes | §6.4 *Needs* names §4.1 for the arbitrary-coproduct passage. |
| same | EnhancedDerivedSheaves §E5:presentability.6 | yes, added by this pull request at the end of Layer E5:presentability (README 1826); absent at `88b1f7a` and on main `5f57983` | yes | It covers every infinite regular κ, small κ-filtered J and K with fewer than κ nondegenerate simplices, for spaces and spectra. |

- Previous review (of `795405e`): no finding, so nothing to check for repair.
- Source locators checked against the text, 2: Wagner Definition 2.10 and Theorem 2.11(a)–(d), printed p. 16 (w lines 662–687), against §6.2 (README 2587–2589). The hypothesis of (d), compact tensor compact is compact, is the one §6.2 states.
- Cross-roadmap citations resolved, 6: EnhancedDerivedSheaves §E5:presentability.6 (head 1826); SolidAnalyticRings §4.1 (393), §6.4 (589, *Needs* 603), the contract (833) and the consumer sentence on this roadmap (781); AInfCohomology §AI.7.2 at main and head (3511–3530), which has no `AInf.Trace` name. HabiroCohomologyFoundationsPartII 467 and 531 make the same repair in agreement.
- Library: the four `AInf.Trace.*` names were searched in the Tau Ceti and Mathlib pins with no match. `Prismatic.Trace.rationalBeilinson` is a name of PrismaticCohomologyPartIII (README 737 on main), as cited.
- Automatic checks: the worker's run on this head passed, apart from the note about the bare `import Mathlib`, which is never a finding. My rerun gives every counter 0 except the one set aside below. Dependency check output: `depcheck: 30 roadmaps, 157 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. The diff outside the folders this pull request names as its own is empty.
- Elaboration: `lake env lean` on `TauCetiRoadmap/RefinedTraceMethods/Suggested.lean` exits 0 with no output. The file is unchanged and declares nothing, so there is no binder comparison or one-tactic probe to run.
- Pull request text against the head: the Notes item on mentions of a closed declaration ("RefinedTraceMethods named it in words at one; both now cite EnhancedDerivedSheaves §E5:presentability.6") matches line 4148. No heading, layer, headline or declaration is removed, and no supplier is added or dropped. Seven open pull requests (#4186, #4189, #4349, #4355, #4396, #4628, #4629) change 12 to 16 other lines of this README, none of them line 4148. The description gives the order this → #4355 → #4629 and its rule that whichever merges second takes main.
- Seeded sample: none of the 15 targets lies in the changed line. §6.2 was read as the passage that imports §6.4 ("see the supplier contracts"). The other uses of §6.4 (lines 2792, 2863, 3376, 4111, 4155) state no condition that the change contradicts.

Overlap check: read RefinedTraceMethodsPartII (main), HabiroCohomologyFoundationsPartII and HabiroCohomologyFoundations (main and this head); nothing shared. The change adds no object: the interchange is owned by EnhancedDerivedSheaves §E5:presentability.6 and the p-complete comparison by SolidAnalyticRings §6.4, and HabiroCohomologyFoundationsPartII cites both the same way.

Source independence: changed passages only. 1 changed passage (no source locator; its one technical phrase, the interchange of κ-filtered colimits with κ-small limits, is the theorem's standard name) and 1 affected passage (§6.2) compared with 1 source (w, 2.10–2.11): no run shared beyond 2–3-word terms the mathematics forces. Largest share w, 66 of 318 locators (the earlier review's count; the change adds no locator). Contents not compared again, because the diff adds, removes or reorders no layer.

Research link: the layers state the trace theorems of Dundas–Goodwillie–McCarthy (1997) and Clausen–Mathew–Morrow (2018), the Cartier description of Antieau–Nikolaus (2018), Wagner's q-Hodge comparison over ku (2025) and the Beilinson square of Antieau–Mathew–Morrow–Nikolaus (2020). This line rests on the README's overview and the sources cmm, an, ammn and w.

## Not verifiable

- HTT Proposition 5.3.3.3 (printed p. 394), which EnhancedDerivedSheaves §E5:presentability.6 cites for the statement the changed line relies on, is not in the sources cache and this README does not cite it. The statement was checked by computation instead (the first two rows of the table).

Automatic checks set aside as false positives: rerun by hand without the list of the pull request's own folders, the checks report 24 changes in the other roadmap folders this pull request edits (for example AdicSpacesPartII and AlgebraicVectorBundles) as malformed supplier additions of this roadmap. Those folders are the pull request's own and each has a review of its own; the worker's run, which knows the list, passes them.

## Source issues

- none

## For the human reviewers

- **Scope/Licence.** The source with the largest share of locators, `w` (66 of 318), is an arXiv preprint (2510.06057v1, 2025), and the framed comparison of §6.10 rests on its Theorem 6.10. `d-thesis` is a 2025 Ph.D. thesis.

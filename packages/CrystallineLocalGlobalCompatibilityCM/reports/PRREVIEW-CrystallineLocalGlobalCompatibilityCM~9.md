# Review of CrystallineLocalGlobalCompatibilityCM (pull request #4629 at c60dbbb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `279a23c`, with the pull request's title and description read against this head. The change repairs the previous small correction: the *Needs:* line of §4.4a now cites SmoothRepresentationsOfLocalGroups SR.2 for normalized induction only, §SR.3.4 for the Steinberg representation and §SR.5.2 for segments and `L(Δ)`, and I read each of the three sections in the supplier on main and each states what is cited. Accepted with no finding, one small correction (the supplier contracts do not list the two sections) and no format note; nothing new is left for a human beyond the standing facts in the last section.

## C01 — The supplier contracts list neither §SR.3.4 nor §SR.5.2 of SmoothRepresentationsOfLocalGroups

A reader who looks under "Exact supplier contracts" for what this roadmap assumes of SmoothRepresentationsOfLocalGroups finds entries for SR.0, SR.0d, SR.2 and SR.4 only (lines 1673–1771), while the *Needs:* line of §4.4a (line 852) and the Dependencies of Layer 4 (line 868) cite §SR.3.4 and, since this change, §SR.5.2; the Dependencies of Layer 1 (line 470) cite §SR.5.2 as well. The SR.2 entry (line 1679) speaks of integral unnormalized induction and of the normalized complex Jacquet lemma, not of the Iwahori block, the Steinberg representation or segments. One sentence in the contracts would close it, for example: "§SR.3.4 (used in CL.4): the split Iwahori block with its constituent criterion, and the Steinberg representation; §SR.5.2 (used in CL.1, CL.4): the target *segment-representations*, segments and the generalized Steinberg representations `L(Δ)` over ℂ", with the use in CL.1 worded as Layer 1 needs it.

## Previous findings

- The previous review, of `279a23c`, carried no finding (no R01).
- Its small correction C01 (SR.2 cited for special representations) — repaired: line 852 reads "SR.2 (normalized induction); … SR.3.4 (Iwahori block, the constituent criterion and the Steinberg representation); … SR.5.2 (segments and the generalized Steinberg representations L(Δ))"; line 868 adds SR.5.2.

## Verified sound

| Statement (changed, or cited by the change) | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §4.4a *Needs:* "SR.5.2 (segments and the generalized Steinberg representations L(Δ))" | Δ=[x,x]_ρ; Δ=[−1/2,1/2]_1 in GL₂ | Supplier *segment-representations* (in §SR.5.2, over ℂ): one-term segment Z=L=ρν^x; GL₂: Z trivial, L Steinberg, L(Δ) unique irreducible quotient of `ν^{−1/2}×ν^{1/2}` | States what is cited; none |
| §4.4a *Needs:* "SR.3.4 (… the Steinberg representation)" against SR.5.2's L(Δ) | GL₂, δ_B(diag(a,d))=\|a/d\| | SR.3.4: St is the subrepresentation of `i_B(δ_B^{1/2})`, so the quotient of `i_B(δ_B^{−1/2})=ν^{−1/2}×ν^{1/2}`; SR.5.2: L([−1/2,1/2]_1)=St, quotient of the same product | The two cited sections agree; none |
| §4.4a *Needs:* "SR.2 (normalized induction)" | headings of Layer SR.2 | SR.2.1 smooth and compact induction, SR.2.2 Jacquet functors and parabolic induction, SR.2.3 pairings and Iwahori invariants; no Steinberg or segment target there | Parenthetical now true; none |
| Layer 4 Dependencies (line 868) against the layer's *Needs:* lines | lines 781, 852, 860 | Union of SR citations in Layer 4: SR.4 (781, 860), SR.2 (852, 860), SR.3.4 and SR.5.2 (852); Dependencies list SR.2, SR.4, SR.3.4, SR.5.2 | Equal; none |

The rows for untouched statements stand as in the previous review, of `279a23c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.4a | SmoothRepresentationsOfLocalGroups SR.2 | yes, main (Layer SR.2, §§SR.2.1–SR.2.3) | yes: normalized parabolic induction | parenthetical changed |
| §4.4a | SmoothRepresentationsOfLocalGroups §SR.3.4 | yes, main ("The split Iwahori block and nonsplit components") | yes: Iwahori block, subquotient criterion, *steinberg* | parenthetical changed |
| §4.4a | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes, main (target *segment-representations* inside §SR.5.2) | yes: segments, Z(Δ), L(Δ), over ℂ | new citation; C01 |
| §4.4a | AutomorphicGaloisRepresentationsPartII §§AG2.2.4, AG2.3.1, AG2.6.3 | yes, main | yes (as in the previous review; the items are unchanged in this diff) | unchanged |
| §4.4a | PadicHodgeTheory §§5.3–5.4 | yes | yes (as in the previous review) | unchanged |
| Layer 4 Dependencies | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes, main | yes, as for §4.4a | new entry |

- Change: 2 README lines (852 and 868), citations of one supplier only. No heading, layer, item, Lean declaration or supplier added or removed; 10 layers at the merge base, 10 at the head; against main the folder differs in 12 lines, all supplier ids. The supplier's README at this head is identical to main's.
- Sources: no locator changed; the seeded sample lies wholly in untouched text and was not rechecked.
- Cross-roadmap citations resolved: 6 rows above, against main; SmoothRepresentationsOfLocalGroups is on main and earlier in the merge order.
- Library: the Lean file is unchanged; no library declaration is touched by the change.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CrystallineLocalGlobalCompatibilityCM/Suggested.lean` gives one warning, `declaration uses sorry` (line 64).
- Automatic checks: all passed; the note on a bare `import Mathlib` is form and no remark.
- Dependency check: `depcheck: 32 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request's text: the title and the description's general sentence ("Citations elsewhere that name a single section's title or object now name that section …; the rest stay layer citations") describe this folder's twelve changed lines at this head, the two of this round included; the quoted part of the description has no entry for this folder and needs none (no section, declaration or supplier is added or removed). The description is cut after the entry that begins "RiemannHypothesisForDirichletLFunctions/BaseChangeAndGaloisRepresentationsForUnitaryGroups"; what follows was not read.
- Overlap check: read PotentialAutomorphyInfrastructure, PotentialAutomorphyInfrastructurePartII, EllipticCurveModularityImaginaryQuadraticPartII; nothing shared. The change adds no object. The other open pull request changing this folder merges cleanly with this one; no id this README cites is dropped. The id ReductiveGroups §3A.8 that this pull request and another both add is not cited by this folder.
- Source independence: 2 passages compared with 0 sources, changed passages only, none shared (the changed text is section ids of another roadmap and three parentheticals); largest share CN, 97 of 98 locator paragraphs; contents not compared, since no layer is added, removed or reordered.
- Research link: Layers 0–7 give Caraiani–Newton's local–global compatibility at p over CM fields (CN, arXiv:2301.10509, Theorem 4.2.15 and Corollary 4.2.16), Layers 8–9 their potentially Barsotti–Tate lifting theorem, used by EllipticCurveModularityImaginaryQuadratic; rests on the README's summary and scope section.

## Not verifiable

- CN, ACC+, HLTT and the other sources of the untouched text were not reopened: the change does not touch what they are cited for.
- The part of the pull request's description after the cut of the quoted text.

## Source issues

- none

## For the human reviewers

- **Naming.** README line 1 titles this roadmap "potential automorphy over CM fields, Part II"; PotentialAutomorphyInfrastructurePartII, on main, is the Part II of PotentialAutomorphyInfrastructure.
- **Source status.** 97 of the 98 locator paragraphs cite one arXiv preprint (CN, arXiv:2301.10509).
- **Not tested.** The arrangement of the layers against CN's table of contents was not compared this round, because no layer changed.

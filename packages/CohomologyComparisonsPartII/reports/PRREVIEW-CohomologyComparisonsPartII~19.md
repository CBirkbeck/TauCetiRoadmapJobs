# Review of CohomologyComparisonsPartII (pull request #5289 at faf2a9e)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 12 lines changed since `4afc439`, and a check of the pull request's title and description against this head. The Dependencies of Layers 2 and 6, the scope paragraph and the supplier contracts now give proper GAGA as AdicSpacesPartIII §R3.7, in agreement with the *Needs:* lines of §2.2 and §6.4, and the new contract entry describes that section correctly; the description states this change and its counts agree with the head. There is no finding and no small correction; two format notes carried from the previous review remain, neither blocking. Nothing is left for a human to decide.

## N01 — The *Needs:* line of 4.6 lists §4.4 for steps that 4.4 itself takes from contracts

Line 474 is unchanged: "*Needs:* §3.2; §4.1; §4.2; §4.4; ClassicalAdicEtaleCohomology §4.1." Naming the local-period contracts the route uses, beside §4.4, would tell an implementer what 4.6 waits on.

## N02 — Untouched text: source locators given as lines of a text extraction

Locators such as "EN line 299–308" (and "HuberKings line 495" in the paragraph above the *Needs:* line of §2.2) name a place in a file a reader does not have; the source's own theorem, section or printed page is what a reader can resolve. A remark for a separate change.

## Previous findings

The previous review (of `4afc439`) had no finding (no R-numbered point). Its small correction and format notes:

- C01 (the lists still gave proper GAGA as RigidAnalyticGeometry §8.4 and did not name AdicSpacesPartIII) — repaired: lines 263, 710, 831 and 872 now read "RigidAnalyticGeometry §8.1; AdicSpacesPartIII §R3.7" (and the like), and line 874 opens `### From TauCetiRoadmap.AdicSpacesPartIII`. No "8.4" citation of RigidAnalyticGeometry remains in the README. The repair introduced no new problem.
- N01 (*Needs:* of 4.6) — not repaired: line 474 unchanged. N01 above.
- N02 (extraction-line locators, untouched text) — not repaired. N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| New contract entry (line 876): "§R3.7: exact analytification of coherent sheaves and proper GAGA, absolute … and relative …. Used in 2.2 and 6.4" | R3.7 on `main`: *analytification-coherent*, *proper-gaga* (a), (b); X=Spec K; X=A¹_K, F=O | R3.7: F↦F^an exact, coherent to coherent; (a) X proper over Spec A, A=K allowed; (b) f proper. Spec K: identity in H⁰, 0 above. A¹: K[T]→O(A^{1,ad}) not surjective | Entry says what R3.7 states; properness is needed and is present in both uses |
| §2.2 proper case (cited by the changed Dependencies of Layer 2): GAGA on each Ω^j | X=Spec V; X=P¹_V | Spec V: H⁰(O)=K both sides, Ω^j=0 for j≥1. P¹: H⁰(O)=K, H¹(Ω¹)=K both sides; X_K proper over K, clause (a) | Agree |
| §6.4(a) (cited by the changed Dependencies of Layer 6): c_i for projective smooth u:U→S, S affine | u=id; S_K affine, not proper over K | Clause (b): (R^iu_*F)^an ≅ R^iu^an_*(F^an) for proper f, target need not be proper. u=id: R⁰=F, R^i=0 both sides | Clause (b) covers the use; (a) alone would not |
| Scope paragraph (line 831): RigidAnalyticGeometry §§6.1–6.2,7.3–7.4,8.1 own rigid sites and analytification; AdicSpacesPartIII §R3.7 owns proper GAGA | Layer 8 headings of RigidAnalyticGeometry on `main`; its table of former sections | Headings 8.1, 8.2, 8.3, 8.5; row "§8.4, Proper GAGA → AdicSpacesPartIII R3.7 *analytification-coherent*, *proper-gaga*, *proper-gaga-coherent-equivalence*" | Ownership as stated |
| Title "Close 54 declared supplier gaps" | Distinct tokens at the merge base minus those at the head, per changed README | Head: 7+1+1+8+6+2+8+4+2+3+3+3+5+1 = 54 over 14 READMEs, none added. Description: 35+2+4+6+4+1+2 = 54 | Agree |
| Description, "Files changed: 24 README files" and five `Suggested.lean` files | Files against the base | 29 files: 24 READMEs and the `Suggested.lean` of BreuilKisinModules, CstConjectureForDaggerVarieties, EnriquesSurfacesAndIntegralNonexistence, ModpRepresentationsOfGL2OverLocalFields, ProetaleCohomologyOfPAdicCurvesAndTowers | Agree |
| Description on this folder: new unit §4.6; "writes AdicSpacesPartIII §R3.7 in those four lines and adds an entry `From TauCetiRoadmap.AdicSpacesPartIII`" | Folder against the merge base | 31 insertions, 4 deletions; the 4 deleted lines are the two Dependencies, the scope sentence and the RigidAnalyticGeometry contract; headings added: 4.6 and two `From` entries; none removed | Agree; table "New units" lists §4.6 for ProetaleCohomologyOfPAdicCurvesAndTowers |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `4afc439`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 2 Dependencies | AdicSpacesPartIII §R3.7 (main) | yes, "R3.7 proper GAGA" | yes: *proper-gaga* (a), coherent cohomology of X proper over Spec A, A=K allowed; used by §2.2 | replaces RigidAnalyticGeometry §8.4 |
| Layer 2 Dependencies | RigidAnalyticGeometry §8.1 (main) | yes, "8.1 Analytification, local rings and components" | yes | unchanged item |
| Layer 6 Dependencies | AdicSpacesPartIII §R3.7 (main) | yes | yes: *proper-gaga* (b), higher direct images under proper f; used by §6.4 | replaces RigidAnalyticGeometry §8.4 |
| Layer 6 Dependencies | RigidAnalyticGeometry §§7.3–7.4, 8.1 (main) | yes | yes, as in the previous reviews | unchanged items |
| Scope and ownership | AdicSpacesPartIII §R3.7 (main) | yes | yes: proper GAGA is stated there and not in RigidAnalyticGeometry | changed sentence |
| Exact supplier contracts | AdicSpacesPartIII §R3.7 (main) | yes | yes: *analytification-coherent* (exactness, coherence), *proper-gaga* (a) and (b) | new entry |
| Exact supplier contracts | RigidAnalyticGeometry §§6.1, 6.2, 7.3, 7.4, 8.1 (main) | yes | yes | §8.4 dropped from the entry |

- Source locators checked against the text: none again; the diff changes lists of citations and no locator. Of the seeded sample no target lies in a changed passage.
- Library declarations opened: none; `Suggested.lean` of this folder has no named declaration (42 lines, a module docstring), so there is no signature to compare and no one-tactic probe.
- Cross-roadmap citations resolved: the rows above, each against `main`; AdicSpacesPartIII's README at this head is identical to `main`'s.
- Record against the base: 31 insertions, 4 deletions in this folder; no layer or unit removed, retitled or renumbered; no gap token or "must provide" line at the base or at the head.
- Automatic checks: all passed on this head. Dependency check rerun: `depcheck: 35 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. AdicSpacesPartIII is on `main`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CohomologyComparisonsPartII/Suggested.lean` exits 0 with no output; file unchanged, no `set_option`, no `sorry`.
- Changes outside the folders the pull request names: none (29 files against the base, all in the 24 named folders). The files changed outside this folder since `4afc439` lie in AdicCoefficientsAndComparisonsPartII and EnriquesSurfacesAndIntegralNonexistence, folders of this pull request with reviews of their own. The other open pull request that changes this roadmap merges cleanly with this one; AlgebraicModuliForArithmeticGeometry §7.10.3 is added by three open pull requests, and the second to merge renumbers its addition and its citations.
- The description was read whole in the live text of the pull request (about 47,000 characters): its title, counts, file list, the row of the "New units" table for this roadmap, the paragraph on `formal-syntomic-period-comparison` and the note "CohomologyComparisonsPartII beyond its new unit" agree with this head. The generated blocks at its end were not checked.

Overlap check: read PadicHodgeRegulators, CohomologyComparisons, ProetaleCohomologyOfPAdicCurvesAndTowers (the third list is empty); nothing shared. Proper GAGA is owned by AdicSpacesPartIII §R3.7 and cited here.

Source independence: changed passages only; the changed lines are lists of citations and one contract entry of 30 words, compared with AdicSpacesPartIII §R3.7 (a roadmap, not a source) and sharing no sentence with it; largest share of the README's locators AM, as in the earlier count (117 of 461); no layer added, removed or reordered, so contents were not compared.

Research link: §4.6 is the formal-scheme form of the bounded Fontaine–Messing comparison with p-adic nearby cycles of Colmez–Nizioł (2015, Theorem 1.1 and §5.2.3), on the lattice of Ertl–Nizioł (2016, Theorem 2.3); ProetaleCohomologyOfPAdicCurvesAndTowers uses it for Stein spaces. Rests on the README and on CN as read.

## Not verifiable

- Whether the general exponent A(e,2,r) of 4.4 and 4.6 is independent of the chart dimension at p=2: it rests on the printed statement of CN Theorem 1.1(ii), whose proof descends from a bound that depends on d. With d bounded in 4.6 a single A exists in any case.
- BesserII stays uncertified; no changed line uses it.
- The description's account of the other folders of the pull request was checked for its counts and for the sentences that name this roadmap, not for its mathematics.

Automatic checks set aside as false positives: no check failed. The citation resolver's lead "HuberKings §2.2" (line 216) is a reference key of this README, not a roadmap citation.

## Source issues

- **Gap** in CN at Theorem 1.1(ii), p. 2: the source says the general exponent N(e,p,r) is independent of X; it should record a dependence on the dimension d at p=2, since the proof (Theorem 5.4(ii), p. 55) descends from the bound of (i), whose c_2 depends on d; affects a stated result.
- **Misprint** in CN at Theorem 5.4(i), p. 54: the source says the constants N and c_p are universal; it should say, as Theorem 1.1(i) does, that c_p depends on p and, for p=2, on d; affects nothing.

## For the human reviewers

- none

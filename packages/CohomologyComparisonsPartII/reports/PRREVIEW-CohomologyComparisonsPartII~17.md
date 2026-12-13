# Review of CohomologyComparisonsPartII (pull request #5289 at 1e7b061)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `26362ff` (0 lines), so the round read the pull request's title and description, which changed since, against this head. What they say of this folder (one new unit, §4.6, for ProetaleCohomologyOfPAdicCurvesAndTowers; nothing moved or renumbered; no new locator; ClassicalAdicEtaleCohomology §4.1 as a new supplier) agrees with the head. There is no finding. Two small corrections concern the text of the pull request: its count of closed declarations is 47 where the head closes 49, and one sentence can be read as saying that this roadmap's §4.6 cites two roadmaps it does not cite. Two format notes are carried from the previous review. Nothing is left for a human to decide.

## C01 — The title and the description count 47 closed declarations; the head closes 49

The title reads "Close 47 declared supplier gaps of the p-adic Hodge theory roadmaps", and the description accounts for 47 (33 citations, 2 + 2 + 5 + 4 + 1 in consumers). Comparing each changed README at the merge base with the head, 49 distinct declarations are gone: 5 + 1 + 1 + 7 + 6 + 2 + 8 + 4 + 2 + 1 + 3 + 3 + 5 + 1 over fourteen consumers. The two the text leaves out are in PotentialAutomorphyDworkMotivesPartII, which had `griffiths-residue-hodge-filtration` and `tame-point-specialization` at the merge base and has neither at the head: its §2.1 now cites ComplexComparisonPartII §C5.8 and its §7.10 cites LefschetzPencilsAndVanishingCycles §1.13, both sections of roadmaps on `main` (the description mentions that roadmap only for §RD.3.55).

The text that would be right: the title with 49; in the second bullet, "35 gap declarations become ordinary citations: 26 of the new units and 9 of statements that `main` already had", with, in its parenthesis, "PotentialAutomorphyDworkMotivesPartII cites ComplexComparisonPartII §C5.8 for Griffiths's residue description of the Hodge filtration of a hypersurface and LefschetzPencilsAndVanishingCycles §1.13 for the specialization of tame local monodromy at a point". The count of 13 consumer roadmaps for these citations stands.

## C02 — "The folder also changes beyond its gaps: §4.6 cites AbelianSchemesAndArithmeticModuli §A6.8 …" follows two sentences about this roadmap's §4.6

In the note on how ProetaleCohomologyOfPAdicCurvesAndTowers closes its period gaps, the sentences before this one describe CohomologyComparisonsPartII §4.6, so "The folder" and "§4.6" read as this roadmap's. They are the consumer's: its §4.6 is "Similarity of ℓ-adic and Hyodo–Kato cohomology" and cites §A6.8 (four occurrences in that README), while this roadmap's §4.6, "Formal semistable schemes", names neither §A6.8 nor §IG.0.T1 (no occurrence in this README; its *Needs:* line is "§3.2; §4.1; §4.2; §4.4; ClassicalAdicEtaleCohomology §4.1"). Writing "ProetaleCohomologyOfPAdicCurvesAndTowers also changes beyond its gaps: its §4.6 cites …" removes the second reading.

## N01 — The *Needs:* line of 4.6 lists §4.4 for steps that 4.4 itself takes from contracts

Line 474 is unchanged: "*Needs:* §3.2; §4.1; §4.2; §4.4; ClassicalAdicEtaleCohomology §4.1." The route uses the K(π,1) step, the ramified descent and the chain behind CN Theorems 4.14 and 4.16, and says it does not use the approximation and rigid étale comparison steps; naming the local-period contracts the route uses, beside §4.4, would tell an implementer what 4.6 waits on.

## N02 — Untouched text: source locators given as lines of a text extraction

Locators such as "EN line 299–308" name a place in a file a reader does not have; the source's own theorem, section or printed page is what a reader can resolve. §4.6 itself cites only by section and theorem number. A remark for a separate change.

## Previous findings

The previous review (of `26362ff`) had no finding (no R-numbered point) and no small correction. Its format notes:

- N01 (*Needs:* of 4.6) — not repaired: line 474 unchanged. N01 above.
- N02 (extraction-line locators, untouched text) — not repaired. N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Title: "Close 47 declared supplier gaps" | Distinct gap slugs at the merge base minus those at the head, per changed README | Head: 5+1+1+7+6+2+8+4+2+1+3+3+5+1 = 49 over 14 READMEs, none added. Description: 33+2+2+5+4+1 = 47 | Differ by 2, both in PotentialAutomorphyDworkMotivesPartII (3 removed, 1 stated): C01 |
| "33 … citations: 26 of the new units and 7 of statements `main` had" | Per consumer | New units: 4+1+7+1+2+2+1+1+3+1+2+1 = 26. Main: 3+1+2+1 = 7 listed; the head has 2 more (§C5.8, §1.13, both headings on main) | 26 agrees; 7 should be 9: C01 |
| §4.6 as the description states it, against the head (line 467) | p=2 with d=1,2,3; p=3; unbounded d at p=2 | Description: "of bounded chart dimension when p=2 … constants of §4.4". Head: largest c_2 over the d that occur; CN Prop. 3.10 factor 2^(2(d+1)) = 2^4, 2^6, 2^8 | Agree: a maximum exists exactly when d is bounded |
| §4.6, lattice at the consumer's Check | p=2, r=2; p=3, r=2 | a=⌊r/(p−1)⌋: 2 and 1; p^a·a! = 8 and 3; consumer §5.3 (line 588) uses (1/8)ℤ_2(2) | Agrees with 4.1 and with the consumer |
| "§4.6 cites AbelianSchemesAndArithmeticModuli §A6.8 … §IG.0.T1" | Occurrences in each README | This README: 0 and 0. ProetaleCohomologyOfPAdicCurvesAndTowers: §A6.8 4 times; its §4.6 is at line 479 | True of the consumer only: C02 |
| "New units" table and its count of 35 | 12 supplier rows | 11+6+3+3+2+1+2+1+1+3+1+1 = 35; this folder: §4.6, 23 insertions, 0 deletions, 2 headings added | Agree |
| "Files changed" | Files the head changes against the base | 29 files: 24 README files and 5 `Suggested.lean` (the five the description names) | Agree |
| "These 19 stay declared" | Rows of the table; slugs left at the head | Table: 2+1+1+1+1+1+2+7+1+1+1 = 19. Head: CstConjectureForDaggerVarieties 16 = 2+1+12+1; AdicCoefficientsAndComparisonsPartII 2; KloostermanSheavesAndBesselIsocrystals 9 = 2+7; PadicDifferentialEquationsAndRigidCohomologyPartII 8 = 7+1 kept | Agree |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `26362ff`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.6 (statement and *Needs:*) | ClassicalAdicEtaleCohomology §4.1 (main) | yes, "4.1 Formal étale sites and specialization", on main | yes: étale sites of formal schemes, generic fibre and specialization | supplier at merge-order line 82, this roadmap at 219; unchanged since the previous review |

- Source locators checked against the text: none again; no passage of the folder changed, and the seeded sample falls in no changed passage. The three CN locators of 4.6 stand as checked earlier.
- Library declarations opened: none; `Suggested.lean` of this folder has no named declaration (42 lines, a module docstring), so there is no signature to compare and no one-tactic probe.
- Cross-roadmap citations resolved: ClassicalAdicEtaleCohomology §4.1 on main; ComplexComparisonPartII §C5.8 and LefschetzPencilsAndVanishingCycles §1.13 on main (for C01); ProetaleCohomologyOfPAdicCurvesAndTowers §5.3 at this head lists CohomologyComparisonsPartII §4.6 in its *Needs:* (line 591).
- Record against the base: 23 insertions, 0 deletions in this folder; no layer or unit removed or renumbered; no gap token or "must provide" line in this README.
- Automatic checks: all passed on this head. Dependency check rerun: `depcheck: 36 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CohomologyComparisonsPartII/Suggested.lean` exits 0 with no output; file unchanged, no `set_option`, no `sorry`.
- Changes outside the folders the pull request names: none. Since `26362ff` ten other folders of the pull request changed; this README cites two of them (PadicPeriodRings, PadicDifferentialEquationsAndRigidCohomology), and none of their changed lines lies in a section it cites. The open tree-wide revisions conflict with this pull request in other folders only; the description states the "whichever merges second" rule for them and for the three adders of AlgebraicModuliForArithmeticGeometry §7.10.3.
- The description was read whole (about 40,800 characters, in the live text of the pull request); the generated blocks at its end were not checked.

Overlap check: read PadicHodgeRegulators, CohomologyComparisons, ProetaleCohomologyOfPAdicCurvesAndTowers (the third list is empty); nothing shared. The bounded formal comparison of 4.6 is owned here and consumed by ProetaleCohomologyOfPAdicCurvesAndTowers §5.3.

Source independence: changed passages only; no passage of the folder changed since `26362ff`, so none was compared again (the earlier comparison, 3 passages with CN, none shared, stands); largest share of the README's locators AM, as in the earlier count (117 of 461); no layer added, removed or reordered, so contents were not compared.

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

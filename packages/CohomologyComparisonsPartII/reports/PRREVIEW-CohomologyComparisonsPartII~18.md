# Review of CohomologyComparisonsPartII (pull request #5289 at 4afc439)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the four lines changed since `1e7b061`. The *Needs:* lines of §2.2 and §6.4 now cite AdicSpacesPartIII §R3.7 for proper GAGA in place of RigidAnalyticGeometry §8.4; that section is on `main` and states, with hypotheses that cover both uses, the absolute and the relative comparison of coherent cohomology. There is no finding, and both small corrections of the previous review are repaired in the pull request's text. One small correction (the roadmap's own lists do not yet name AdicSpacesPartIII) and two format notes carried from the previous review remain, none blocking. Nothing is left for a human to decide.

## C01 — The layer Dependencies, the scope paragraph and the supplier contracts still give proper GAGA as RigidAnalyticGeometry §8.4 and do not name AdicSpacesPartIII

After the change, §2.2 (line 225) and §6.4 (line 640) cite AdicSpacesPartIII §R3.7, but the lists that summarise them do not: the Dependencies of Layer 2 (line 263) and of Layer 6 (line 710) read "RigidAnalyticGeometry §§8.1,8.4" and "§§7.3–7.4,8.1,8.4", the scope paragraph (line 831) says RigidAnalyticGeometry "§§6.1–6.2,7.3–7.4,8.1,8.4 own classical rigid sites, analytification and proper GAGA", and the contract at line 872 lists §8.4; there is no `### From TauCetiRoadmap.AdicSpacesPartIII`. RigidAnalyticGeometry has no heading 8.4 (its Layer 8 runs 8.1, 8.2, 8.3, 8.5); its table of former sections maps §8.4, "Proper GAGA", to AdicSpacesPartIII R3.7, so the old citations still resolve, but a reader of the contracts does not learn that AdicSpacesPartIII is a supplier, and the *Needs:* lines and the Dependencies now disagree.

Writing "AdicSpacesPartIII §R3.7" for "RigidAnalyticGeometry §8.4" in those four lines, and adding a `### From TauCetiRoadmap.AdicSpacesPartIII` entry ("§R3.7: exact coherent analytification and proper GAGA, absolute and relative"), would make them agree. These four lines are as on `main`, so this can equally be a separate change.

## N01 — The *Needs:* line of 4.6 lists §4.4 for steps that 4.4 itself takes from contracts

Line 474 is unchanged: "*Needs:* §3.2; §4.1; §4.2; §4.4; ClassicalAdicEtaleCohomology §4.1." Naming the local-period contracts the route uses, beside §4.4, would tell an implementer what 4.6 waits on.

## N02 — Untouched text: source locators given as lines of a text extraction

Locators such as "EN line 299–308" (and "HuberKings line 495" in the paragraph above the changed line of §2.2) name a place in a file a reader does not have; the source's own theorem, section or printed page is what a reader can resolve. A remark for a separate change.

## Previous findings

The previous review (of `1e7b061`) had no finding (no R-numbered point). Its small corrections and format notes:

- C01 (count of closed declarations, 47 against 49) — repaired: the title reads "Close 54 declared supplier gaps"; the description's bullets give 35+2+4+6+4+1+2 = 54, and the head closes 54 (table below).
- C02 ("The folder also changes beyond its gaps: §4.6 cites …") — repaired: the sentence now reads "ProetaleCohomologyOfPAdicCurvesAndTowers also changes beyond its gaps: its §4.6 cites AbelianSchemesAndArithmeticModuli §A6.8 …".
- N01 (*Needs:* of 4.6) — not repaired: line 474 unchanged. N01 above.
- N02 (extraction-line locators, untouched text) — not repaired. N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §2.2, proper case: "proper GAGA on each Ω^j gives the equivalence on the finite stupid filtration", now by AdicSpacesPartIII §R3.7 | X=Spec V; X=P¹_V; hypotheses of *proper-gaga* (a) with A=K | Spec V: H⁰(O)=K both sides, Ω^j=0 for j≥1. P¹: H¹(Ω¹)=K, H⁰(O)=K both sides. (a) needs X_K proper over Spec A, F coherent; A=K allowed | Agree; the cited clause covers every i and coherent Ω^j |
| §6.4(a), projective smooth u:U→S, S=Spec B affine, base change and comparison c_i, now by §R3.7 | Y=S_K not proper over K; fibre dimension 0 (u=id) | *proper-gaga* (b): f proper, Y locally of finite type over Spec A, "Y need not be proper": (R^iu_*F)^an ≅ R^iu^an_*(F^an). u=id: R⁰=F, R^i=0 both sides | Covers the use; clause (a) alone would not (S_K is affine, not proper) |
| RigidAnalyticGeometry §8.4 in the four untouched lists | Headings of Layer 8 on `main`; table of former sections | Headings: 8.1, 8.2, 8.3, 8.5. Table row: §8.4, Proper GAGA → AdicSpacesPartIII R3.7 *analytification-coherent*, *proper-gaga*, *proper-gaga-coherent-equivalence* | Old citations resolve through the table; lists lag the *Needs:* lines: C01 |
| Title "Close 54 declared supplier gaps" | Distinct tokens at the merge base minus those at the head, per changed README | Head: 7+1+1+8+6+2+8+4+2+3+3+3+5+1 = 54 over 14 READMEs, none added. Description: 35+2+4+6+4+1+2 = 54 | Agree |
| Description on this folder: one new unit §4.6, nothing moved | Folder against the merge base | 23 insertions, 0 deletions; headings added: 4.6 and the ClassicalAdicEtaleCohomology contract; the 4 lines changed since `1e7b061` are identical to `main`'s | Agree; the description states that `main`, with the tree-wide citation rewrite, is merged in |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `1e7b061`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | AdicSpacesPartIII §R3.7 (main) | yes, "R3.7 proper GAGA" | yes: *proper-gaga* (a), coherent cohomology of X proper over Spec A, A=K allowed | new on this line |
| 2.2 | RigidAnalyticGeometry §8.1 (main) | yes, "8.1 Analytification, local rings and components" | yes: analytification of schemes locally of finite type over K | unchanged item |
| 2.2 | ColemanIntegration §L3.Fb.1 (main) | yes, "L3.Fb.1 Modified syntomic cohomology and its normalized identification with rigid cohomology" | yes, as in the previous reviews | unchanged item |
| 2.2 | EtaleCohomologyFoundations §§G.2–G.3 (main) | yes, "G.2 Nagata compactification over a qcqs base", "G.3 Common refinements and coherent comparison" | yes | unchanged item |
| 2.2 | AdicSpacesPartIV §§F1.5,F1.7 (main) | yes, "F1.5 weak completions …", "F1.7 dagger spaces, coherent modules and strict neighbourhoods" | yes | unchanged item |
| 2.2 | EnhancedDerivedSheaves §§0.1–0.4 (main) | yes, headings 0.1 "Enhanced derived sheaf categories" onward | yes | unchanged item |
| 6.4 | AdicSpacesPartIII §R3.7 (main) | yes | yes: *proper-gaga* (b), relative comparison of higher direct images for proper f, target not proper | replaces RigidAnalyticGeometry §8.4 |

- Source locators checked against the text: none again; the diff changes two *Needs:* lines and no locator. Of the seeded sample, "2.2 The rigid syntomic fibre" contains a changed line; its source locators are untouched and stand as checked earlier.
- Library declarations opened: none; `Suggested.lean` of this folder has no named declaration (42 lines, a module docstring), so there is no signature to compare and no one-tactic probe.
- Cross-roadmap citations resolved: the seven rows above, each against `main`; AdicSpacesPartIII §R3.7 at this head is identical to `main`'s.
- Record against the base: 23 insertions, 0 deletions in this folder; no layer or unit removed or renumbered; no gap token or "must provide" line added.
- Automatic checks: all passed on this head. Dependency check rerun: `depcheck: 35 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. AdicSpacesPartIII is on `main`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CohomologyComparisonsPartII/Suggested.lean` exits 0 with no output; file unchanged, no `set_option`, no `sorry`.
- Changes outside the folders the pull request names: none (29 files against the base, all in the 24 named folders). The other open pull request that changes this roadmap merges cleanly with this one; AlgebraicModuliForArithmeticGeometry §7.10.3 is added by three open pull requests, and the description says each that merges after another renumbers its unit and its citations.
- The description was read whole in the live text of the pull request (about 44,000 characters); the generated blocks at its end were not checked.

Overlap check: read PadicHodgeRegulators, CohomologyComparisons, ProetaleCohomologyOfPAdicCurvesAndTowers (the third list is empty); nothing shared. Proper GAGA is owned by AdicSpacesPartIII §R3.7 and cited here.

Source independence: changed passages only; the two changed lines are lists of citations with no prose, so none was compared with a source (the earlier comparison stands); largest share of the README's locators AM, as in the earlier count (117 of 461); no layer added, removed or reordered, so contents were not compared.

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

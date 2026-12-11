# Review of AdicCoefficientsAndComparisonsPartII (pull request #5289 at 70e695e)

**Verdict:** accepted

**Summary.** Accepted with no findings. The folder is unchanged since the last reviewed head (`e8a2a56`), and this round read the pull request's title and description against the head: what they say of this roadmap (one declared contract replaced by a citation of LocalFieldsRamificationPartII §0.4, README only, no unit or declaration added or removed) is true, and the counts they give (32 closures, 35 units in 12 suppliers, 13 consumers, 26 files) agree with the change. Three small corrections, none blocking: two carried from the previous review about untouched text, and one clause of the description that misdescribes another open pull request. No format notes; nothing is left for a human to decide.

## C01 — Untouched text: six supplier contracts under `## Exact supplier contracts` are still declared, not cited

The README still asks suppliers for six statements that no roadmap states, so the sections that use them rest on contracts with no owner: two of SchemeAndStackFoundations (the function field of a normalization in a finite field extension, line 1690; the factorization of a finite-type morphism through a finitely presented one, line 1692), two of CrystallineCohomology (the log structure of a closed subset, line 1724; descent of log smoothness along a Kummer étale cover of the source, line 1728) and two of LefschetzPencilsAndVanishingCycles (the local form of a very tame quotient, line 1740; the universal property of the log blow-up, line 1744). This pull request does not touch them and they do not block it.

Each could be stated in its supplier as a new section at the end of the layer whose subject it is (SchemeAndStackFoundations Layer 0; CrystallineCohomology CR.5:log-algebra; LefschetzPencilsAndVanishingCycles LPV.0) and cited here, or stated in this roadmap where it is special to it. The description's table "Declarations that are not closed" has no row for this roadmap; a sentence there saying that its six other declarations, made against roadmaps outside this batch, are untouched would keep a reader from taking the roadmap for gap-free.

## C02 — Untouched text: source locators given as line numbers of a text extraction

92 lines of the README carry references of the form "<source id> line N", for example "(temkin17 Lemma 3.2.5 and Remark 3.2.6, p. 116, temkin17 line 796)" in the paragraph above the changed one (line 1710). A reader with the published text cannot resolve such a number. Almost all stand beside a theorem number and a printed page, so removing the "line N" part loses nothing.

One has no other locator and points at the wrong place: the Examples of Layer PA.2 (line 677) cite the Artin–Schreier computation for `u^p − u = t⁻¹` to "(temkin17 line 858)", which is the statement of Theorem 3.2.12 (p. 118) and contains no such computation. The computation is elementary (`v(u^p − u) = −1` forces `v(u) = −1/p`, hence `e = p`), so the smallest repair is to drop the locator there.

## C03 — The description calls #4628 a division of layers into sections; that is #4629 only

In the note on other open pull requests the description says "#4628 and #4629 (layers divided into sections) edit twelve and fifteen of them". The two counts are right: of the 24 folders this pull request changes, #4628 changes 12 and #4629 changes 15, this folder among both. But #4628 is the change that rewrites section citations by the ids their headings carry; only #4629 divides layers. A reader deciding which of the three to merge first is told the wrong thing about what #4628 does to these READMEs, this one included. The clause would be right as "#4628 (citations rewritten by heading ids) and #4629 (layers divided into sections)". The rule the sentence goes on to state, that whichever merges second takes `main` in, stands.

## Previous findings

- none: the previous report (of `e8a2a56`) had no findings. Its two small corrections concern text this pull request does not touch; the folder is byte-identical to that head, so both stand, as C01 and C02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Description: "AdicCoefficientsAndComparisonsPartII cites LocalFieldsRamificationPartII §0.4" | README line 1712 against the supplier on main | README cites GF.0/maximal-p-extension; supplier's identifier table (its line 86) maps that id to §0.4; §0.4 states the separable form | True | None |
| Separable form of GF.0/maximal-p-extension as line 1712 restates it | K = ℝ, P = {2}; P = {3} | {2}: K_{sP} = ℂ, degree 2. {3}: K_{sP} = ℝ; ℂ/ℝ has degree 2, not a 3-number, so ℝ is separably {3}-closed | Holds | None |
| Same | K = F_3, P = {3} | K_{sP} = ∪ F_{3^{3^n}}, finite subextensions of degree 3^n; Galois group of its closure ∏_{ℓ≠3} Z_ℓ, degrees prime to 3 | Separably {3}-closed | None |
| Description: "35 new units in 12 supplier roadmaps" | Sum of its own table | 11 + 6 + 3 + 3 + 2 + 1 + 2 + 1 + 1 + 3 + 1 + 1 = 35, in 12 rows | Agrees | None |
| Title and description: 32 closures; 13 consumers | 26 + 4 citations, 2 stated in a consumer | 30 + 2 = 32; consumers named in the description's table and bullets: 13, this roadmap one of them | Agrees | None |
| Description: "24 README files" and two `Suggested.lean` | Files changed against `origin/main` | 24 README files + 2 Lean files = 26 files; this folder: README only, 1 insertion, 1 deletion | Agrees | None |
| Description: #4628 and #4629 "edit twelve and fifteen of them" | Files of each pull request against the 24 folders | #4628: 12 shared folders; #4629: 15; both include this folder | Counts agree; the parenthetical is C03 | C03 |

The rows of the previous review for untouched statements (§§PA.2.5–PA.2.6, the three Checks under line 1712, the supplier's §0.4 by its tower law) stand as in the previous review, of `e8a2a56`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, From LocalFieldsRamificationPartII (line 1712) | LocalFieldsRamificationPartII GF.0/maximal-p-extension | yes: §0.4 on main, by the supplier's identifier table | yes: inside Kˢ, containment in a maximal separable P-extension, finite subextensions separable of P-number degree, separably P-closed | read again at this round's main; the supplier's Downstream consumers entry names this use |

- Incremental re-review of 0 changed lines since `e8a2a56`: the folder's diff against that head is empty; against `origin/main` it is the one paragraph at line 1712 (7 layers at the merge base, 7 at the head, same ids and titles; no Lean declaration added, removed or restated).
- Pull request text: title and description read in full against the head, the description from the live pull request since the quoted copy is cut; 7 claims computed (table above). It states that the roadmap is revised (a citation in a consumer), names no removed section, headline or supplier, and none is removed. "Every cited roadmap is on `main`" holds for this folder's one new citation.
- Cross-roadmap citations resolved: 1 (LocalFieldsRamificationPartII §0.4 with §0.3, on main).
- Source locators checked: none new; the 15 sampled targets lie in untouched text that the review of `e8a2a56` settled, and no changed passage cites a source.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdicCoefficientsAndComparisonsPartII/Suggested.lean` exits 0; the only warnings are two `sorry` (lines 127, 137); 6 declarations, unchanged.
- Automatic checks: all passed on this head; the six inherited supplier gaps are C01. Dependency check output: `depcheck: 28 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlaps: #4628, #4629 and #5417 also change this folder; none of the reported conflicts is in it, and the description states the order (whichever merges second takes `main` in). The id AlgebraicModuliForArithmeticGeometry §7.10.3 that two pull requests add is not cited by this roadmap.

Overlap check: read LocalFieldsRamificationPartII (main), LocalUniformization (open), ToroidalSemistableReduction (open), LogicAndDefinabilityInNumberTheoryPartII (main); the one object the change touches, maximal separable P-extensions, is owned by LocalFieldsRamificationPartII §0.4 and none of the other three owns it; nothing else shared with the change.

Source independence: changed passages only; no passage changed since `e8a2a56`, and the one paragraph changed against main was compared at that review with 1 source (temkin17 §2.1.1) and the supplier's §0.4, none shared; largest share ilo14, 137 of about 370 source-key mentions; no layer added, removed or reordered, so contents not compared.

Research link: Layers PA.2–PA.6 lead to desingularization by char(X)-alterations (Temkin 2017) and Gabber's prime-to-ℓ alteration theorem (Illusie–Laszlo–Orgogozo 2014), used by Jannsen (2016) and Dittmann–Pop (2023); rests on the README's summary and temkin17 §§2–3.

## Not verifiable

- none

Automatic checks set aside as false positives: the citation lookup reported the generic-étaleness predicate on alterations named in the SchemeAndStackFoundations contract (README line 1694) as found nowhere; it is declared in that roadmap's own `Suggested.lean`, which the lookup does not search.

## Source issues

- none

## For the human reviewers

- none

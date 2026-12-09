# Review of ScholzeFunctorAndModpCohomologyOfTheLubinTateTower (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `6efc72c`. The change closes the contract for arithmetic descent of the Lubin–Tate central quotient by citing EndoscopicTransferAndUnitaryTraceComparison §12.23, which this pull request adds. I checked §12.23 against the closed contract clause by clause, checked §6.4 against CDN23 Theorem 4.26 and §4.3.3, and checked the supplier order, the record and the description. There is no finding. There are two small corrections: the CDN23 locator attached to the general-F descent covers only F=ℚ_p with p>2, and the description gives no merge order against #4628, which edits the same line of this README. There are also two format notes, both about line locators into the worker's text extraction. One error in a source is recorded, and nothing is left for a human to decide.

The previous review of this folder, of the pull request that added it, had no finding, so there is nothing to account for.

## C01 — The CDN23 locator attached to the general-F Lubin–Tate descent covers only F=ℚ_p with p>2

The paragraph on EndoscopicTransferAndUnitaryTraceComparison in the supplier contracts (line 776) attaches "(CDN23, §4.3.3, p. 48)" to a descent stated "for every finite F/ℚ_p" modulo ϖ^ℤ. A reader who opens CDN23 for the general case will not find it there. §4.3.3 lies in Chapter 4, whose standing hypotheses are F=ℚ_p, p>2 and ϖ=p (CDN23, opening of §4, p. 37; CDN23 line 1563). It takes the quotient by p^ℤ, and it states without proof that the quotient is defined over F (CDN23 lines 2021–2023). The general statement rests on §12.23's own argument: Lang's lemma on the finite-length quotients B/J^k. §6.4 (line 680) uses only F=ℚ_p with p>2 and is correctly supported.

The smallest change is to the parenthesis on line 776: "(for F=ℚ_p and p>2, the case used in §6.4, CDN23, §4.3.3, p. 48)".

## C02 — The description orders this pull request after #4629 but says nothing about #4628, which edits the same line of this README

The heads of #4628 ("cite sections by the ids their headings carry") and this pull request both rewrite the §6.4 *Needs:* line (line 694). #4628 replaces ModpRepresentationsOfGL2OverLocalFields MP.1/smooth-dual-length by §1.6, as #4629 does, and this pull request replaces gap:lubin-tate-arithmetic-descent by 12.23. The heads also conflict in six other READMEs this pull request changes. The description states an order only against #4629.

Add one sentence to that paragraph, for example: "#4628 also edits seven of these READMEs and conflicts with this pull request in all seven. This pull request is rebased on it as on #4629; the §6.4 Needs line of ScholzeFunctorAndModpCohomologyOfTheLubinTateTower keeps both changes: '§§12.7, 12.11, 12.14, 12.19 and 12.23; ModpRepresentationsOfGL2OverLocalFields §1.6'."

## N01 — The two rewritten sentences keep a locator into the worker's text extraction

"CDN23 line 2021" on lines 680 and 776 points to a line of a file a reader does not have. The section, theorem and printed page already stand beside it, so dropping "; CDN23 line 2021" from both sentences loses nothing.

## N02 — Untouched text: README, throughout: 83 more locators of the form "<source> line N"

The same form recurs on 72 further lines, for example in Conventions (line 31, "DPS23 line 1387, line 1401") and in the second paragraph of §6.4 (line 682, "CDN23 line 2031, line 2041"). A separate pull request would drop them and keep the theorem, section and page numbers that accompany each.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §6.4 headline, line 680 | p=3, p=2; n=0; K=ℚ_p | CDN23 Thm 4.26: F=ℚ_p, Ch. 4 assumes p>2 (line 1563); README: F=ℚ_p, p>2, n≥0, finite K | hypotheses agree | none |
| §6.4 odd-prime input (Check, line 691) | p=2, 3, 5 | Moore: H²(SL₂(ℚ_p),𝔽_p) is the p-torsion of μ(ℚ_p)^∨; orders \|μ\|=2, 2, 4 give ℤ/2, 0, 0 | Check true; p>2 needed | none |
| §6.4 descent now §12.23, line 680 | E=ℚ_p; level n=0, n≥1 | §12.23: every finite E, every p, level GL₂(O_E) / 1+ϖᵐM₂(O_E); README: GL₂(ℤ_p) / 1+pⁿM₂(ℤ_p) | covers the case used | none |
| Contract sentence on §12.23, line 776 | 8 clauses: ϖ^ℤ quotient, effectivity, height-translating cocycle, level maps, Dˣ/ϖ^ℤ, GL₂(O_F), base change K/F, n=0 discs | all 8 in §12.23 (statement, interface bullets, Checks; its README line 5084 ff.) | agree | none |
| Height classes under the quotient | ϖI₂, ϖ∈Z(Dˣ), Frobenius, Π_D | v(det ϖI₂)=v(Nrd ϖ)=2 → ℤ/2, Frobenius shifts 1 → swaps; Π_D shifts 1, non-central | README Conventions Check, §6.4 Check, §12.23 Checks agree | none |
| CDN23 §4.3.3 locator, line 776 | F=ℚ_p vs F ramified quadratic | source: Ch. 4, F=ℚ_p, ϖ=p, quotient by p^ℤ, no proof; README: every finite F, ϖ^ℤ | source narrower | C01 |
| §6.4 *Needs:* line 694, supplier order | Endoscopic order 161, this roadmap 418 | §12.23 needs §§12.3, 12.7, 12.14, 10.2 only; Endoscopic names this roadmap only as a consumer | downward, acyclic | none |
| Scope sentence, line 722 | owners of the Lubin–Tate quotient descent on main and 417 open heads | hits: Endoscopic §12.23 and this README (old text at #4628/#4629) | single owner | none |

- Source locators checked against CDN23 (journal pages = page markers): §4.3.3 (lines 2020–2023, p. 48), Theorem 4.26 (line 2024, p. 48), Lemmas 4.27–4.28 (lines 2031, 2041, pp. 48–49), and the Chapter 4 hypotheses and footnote 23 (lines 1563, 1589, p. 37). §6.4 agrees with all of them; the §4.3.3 locator is narrower than the sentence on line 776 (C01). None of the fifteen seeded targets lies in changed or affected text: §§0.2 and 6.1–6.3 cite §12.19 or §§12.2–12.14, not the closed contract.
- Library: `Suggested.lean` is unchanged since `6efc72c`. It elaborates at this head with `sorry` warnings at lines 70, 120 and 138 and nothing else.
- Cross-roadmap citations: EndoscopicTransferAndUnitaryTraceComparison §12.23 resolves at this head, and §§12.7, 12.11, 12.14 and 12.19 are unchanged there. No open pull request drops an id this README cites, and this pull request drops no id that another roadmap cites.
- Automatic checks: every check passed in the worker's run. In my rerun every text, Lean and dependency check reports 0; the only flag is the 36 other roadmap folders, which the pull request owns.
- Dependency check: `depcheck: 48 roadmaps, 202 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line.
- Record: no heading, layer or id is removed or retitled. The deleted text is the contract of the closed gap, which line 776 now restates as what §12.23 supplies. The README declares six gap slugs; the board's plan still lists the seventh, which this change closes (bookkeeping for the intake).
- Pull request text, read against the head: the new-unit table (§12.23), "Every cited roadmap is on `main`", "README files only (37)" and the #4629 paragraph are consistent with the head; #4628 is not named (C02).

Overlap check: read ProetaleCohomologyOfPAdicCurvesAndTowers, CompletedCohomologyAndLocalGlobalCompatibility and ModpRepresentationsOfGL2OverLocalFields (scope sections on main). The one object the change touches, effective descent of the Lubin–Tate central quotient, is owned only by EndoscopicTransferAndUnitaryTraceComparison §12.23, so nothing is shared. CompletedCohomologyPartII, the closest open roadmap, was not read, since the change adds no object it could own.

Source independence: changed passages only: 2 passages (lines 680 and 776) compared with 1 source (CDN23 §4.3.3 and Theorem 4.26), none shared. The source passage is three French lines, and the README sentences add the cocycle, level and action clauses. The largest share is CDN23, with 72 of 175 source citations. The diff adds, removes or reorders no layer, so the contents were not compared.

Research link: Layers 1–2 build Scholze's functor (Scholze 2018), and Layers 5–6 reach the finite-length, multiplicity and smooth-vector theorems of Colmez–Dospinescu–Nizioł 2023 (Theorems 4.1, 4.22, 4.23, 4.26), which feed their factorisation of the p-adic étale cohomology of the Drinfeld tower. This rests on the README summary and CDN23 §§0.1 and 4.

## Not verifiable

- BW00, Chapter IX, Proposition 2.3: settled as uncertified and cited by locator only; untouched by the diff.

## Source issues

- **Error** in CDN23 at footnote 23, p. 37: the source says the hypothesis p>2 of Chapter 4 is used only in Proposition 4.5; it should also name the proof of Lemma 4.28 (p. 49), which needs H²(SL₂(ℚ_p),𝔽_p)=0, false at p=2 since μ(ℚ₂)={±1}; affects nothing.

## For the human reviewers

- none

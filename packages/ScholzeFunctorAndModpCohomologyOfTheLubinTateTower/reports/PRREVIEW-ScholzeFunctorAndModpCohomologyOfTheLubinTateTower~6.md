# Review of ScholzeFunctorAndModpCohomologyOfTheLubinTateTower (pull request #4856 at 0bcebc6)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `6efc72c`. The folder is byte-for-byte what the previous review read; the 16 commits since then change other roadmaps and the description. I checked again that EndoscopicTransferAndUnitaryTraceComparison §12.23 states every clause of the contract the change closes, read §6.4 against CDN23 Theorem 4.26, §4.3.3 and Lemmas 4.27–4.28, and reran the dependency check and the elaboration. There is no finding. One small correction and two format notes remain, none blocking; nothing is left for a human to decide.

Previous review (no finding; two small corrections, two format notes):

- C01, the CDN23 locator on the general-F descent: not repaired; the sentence on line 776 is unchanged. It stays as C01 below.
- C02, no stated order against #4628: repaired. The description now says "#4628 (…) conflicts with this pull request in seven of these READMEs: … and ScholzeFunctorAndModpCohomologyOfTheLubinTateTower. Whichever of the two merges second merges `main` in and resolves those files, keeping both edits."
- N01 and N02, line locators into a text extraction: not repaired; kept below.

## C01 — The CDN23 locator attached to the general-F Lubin–Tate descent covers only F=ℚ_p with p>2

In the supplier-contract paragraph on EndoscopicTransferAndUnitaryTraceComparison (line 776), "(CDN23, §4.3.3, p. 48)" closes a sentence that begins "for every finite F/ℚ_p" and quotients by ϖ^ℤ. A reader who opens CDN23 for a general F finds less: §4.3.3 stands in Chapter 4, which assumes F=ℚ_p, p>2 and ϖ=p (CDN23, opening of §4, p. 37; CDN23 line 1563), takes the quotient by p^ℤ, and asserts the descent to F in one sentence without proof (CDN23 lines 2021–2023). The general statement rests on §12.23's own route (Lang's lemma on the finite-length quotients `B/J^k`). The use in §6.4 (line 680) is F=ℚ_p, p>2 and is supported as written.

The smallest change is the parenthesis on line 776: "(for F=ℚ_p and p>2, the case used in §6.4: CDN23, §4.3.3, p. 48)".

## N01 — The two rewritten sentences keep a locator a reader cannot resolve

"CDN23 line 2021" on lines 680 and 776 names a line of a text extraction, not of the article. The section, theorem and printed page stand beside it; dropping "; CDN23 line 2021" from both loses nothing.

## N02 — Untouched text: README, throughout: locators of the form "<source> line N" on 72 further lines

For example Conventions (line 31, "DPS23 line 1387, line 1401") and the second paragraph of §6.4 (line 682, "CDN23 line 2031, line 2041"). A separate pull request would drop them and keep the theorem, section and page numbers beside each.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §6.4 headline (seeded target), line 680 | p=2, 3; n=0; K=ℚ_p | CDN23 Thm 4.26 (p. 48): F=ℚ_p, K finite, Ǧ-smooth vectors of H¹ finite-dimensional; Ch. 4 assumes p>2. README: F=ℚ_p, p>2, n≥0, K finite | agree | none |
| §6.4 intermediate assertions, line 682 | j≥0; character δ | Lemma 4.27 (pp. 48–49): G-smooth vectors of the Gal_K×Ǧ_j-invariants finite-dimensional; Lemma 4.28: no nonzero finite-dimensional G-submodule. README states both | agree | none |
| §6.4 Check on odd p, line 691 | p=2, 3, 5 | H²(SL₂(ℚ_p),𝔽_p) = p-torsion of dual of μ(ℚ_p); \|μ\| = 2, 2, 4 gives 𝔽₂, 0, 0 | Check true; p>2 needed | none |
| Descent cited as §12.23, line 680 | F=ℚ_p; n=0, n≥1 | §12.23: every finite E, every p, levels GL₂(O_E), 1+ϖᵐM₂(O_E). README: GL₂(ℤ_p), 1+pⁿM₂(ℤ_p) | §12.23 covers the case used | none |
| Contract sentence on §12.23, line 776 | 8 clauses: ϖ^ℤ quotient, effectivity, height-translating cocycle, level maps, Dˣ/ϖ^ℤ, GL₂(O_F), base change K/F, two discs at n=0 | each found in §12.23 (statement, interface bullets, Checks) | agree | none |
| Height classes of the quotient | ϖ central, Frobenius, Π_D | v(Nrd ϖ)=v(det ϖI₂)=2, so π₀ ℤ → ℤ/2: 2 classes; Frobenius shifts by 1, swaps them; Π_D shifts by 1 but is not central | README and §12.23 Checks agree | none |
| Level 0 geometric fibre | n=0 | M_LT,0 = ⊔_ℤ open disc; modulo height shift 2: 2 discs. Drinfeld level 0: 2 copies of Ω | "two open discs … not two copies of Ω_F" true | none |
| CDN23 §4.3.3 locator, line 776 | F=ℚ_p; F ramified quadratic | source: F=ℚ_p, p>2, p^ℤ, no proof. README sentence: every finite F, ϖ^ℤ | source narrower | C01 |
| §6.4 *Needs:*, line 694; supplier direction | merge order 161 (Endoscopic) vs 418 (this roadmap) | §12.23 needs only §§12.3, 12.7, 12.14, 10.2 of its own README; it names this roadmap as consumer only | downward, acyclic | none |
| Scope sentence, line 722 | owners of the Lubin–Tate quotient descent on main and at the open heads | hits: Endoscopic §12.23 (this pull request) and this README; none in the three closest roadmaps | single owner | none |

- Source locators checked against the text: 5 in CDN23 (§4.3.3 and Theorem 4.26 at lines 2020–2025, Lemmas 4.27–4.28 at lines 2031 and 2041, the Chapter 4 hypotheses at line 1563, footnote 23 at line 1589, the proof of Lemma 4.28 at lines 2046–2054). The running head "Forum of Mathematics, Pi 49" confirms printed pages 48–49.
- Seeded sample: of the fifteen targets only §6.4 lies in changed text, and it was checked as above. §§5.4, 6.1 and 6.3 cite §12.19, which this pull request leaves unchanged; the other eleven neither cite nor depend on the closed contract.
- Library declarations: `Suggested.lean` has no change since `6efc72c`; it elaborates at this head with `sorry` warnings at lines 70, 120 and 138 and nothing else. No statement changed, so no one-tactic probe was run.
- Cross-roadmap citations resolved: EndoscopicTransferAndUnitaryTraceComparison §§12.7, 12.11, 12.14, 12.19, 12.21 and 12.23 all exist at this head. No open pull request drops an id this README cites; this pull request drops none of this roadmap's ids.
- Dependency check output: `depcheck: 36 roadmaps, 181 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: every check passed in the worker's run on this head; I reran the dependency check and the elaboration only.
- Record: 0 headings, layers or ids removed or retitled; the deleted text is the contract of the closed gap, restated on line 776 as what §12.23 supplies. No `gap:lubin-tate-arithmetic-descent` remains in the README; six gap slugs stay declared.
- Pull request text against the head: "README files only (37); no Lean file changes", the new-unit row "§12.23" for EndoscopicTransferAndUnitaryTraceComparison, and the paragraphs on #4628 and #4629 agree with the head; all changes outside this folder lie in the 36 other roadmap folders the pull request owns.

Overlap check: read ModpRepresentationsOfGL2OverLocalFields, CompletedCohomologyAndLocalGlobalCompatibility, HilbertModularVarietiesAndShimuraCurvesPartII (on main) and searched the open heads, ProetaleCohomologyOfPAdicCurvesAndTowers included; the one object the change touches, effective descent of the Lubin–Tate central quotient, is owned by EndoscopicTransferAndUnitaryTraceComparison §12.23 alone; nothing shared.

Source independence: changed passages only: 2 passages (lines 680 and 776) compared with 1 source (CDN23 §4.3.3 and Theorem 4.26), none shared; largest share CDN23, 31 of 75 parenthetical citations that open with a source key; the diff adds, removes or reorders no layer, so the contents were not compared.

Research link: Layers 1–2 build Scholze's functor (Scholze 2018); Layers 5–6 reach the finite-length, multiplicity and smooth-vector theorems of Colmez–Dospinescu–Nizioł 2023 (Theorems 4.1 and 4.26 among them), used in their factorisation of the p-adic étale cohomology of the Drinfeld tower. Rests on the README summary and CDN23 §4.

## Not verifiable

- BW00, Chapter IX, Proposition 2.3: recorded as uncertified, cited by locator only; untouched by the diff.

## Source issues

- **Error** in CDN23 at footnote 23, p. 37: the source says the hypothesis p>2 of Chapter 4 is used only in Proposition 4.5; it should also name the proof of Lemma 4.28 (p. 49), which needs H²(SL₂(ℚ_p),𝔽_p)=0, false at p=2 since μ(ℚ₂)={±1}; affects nothing.

## For the human reviewers

- none

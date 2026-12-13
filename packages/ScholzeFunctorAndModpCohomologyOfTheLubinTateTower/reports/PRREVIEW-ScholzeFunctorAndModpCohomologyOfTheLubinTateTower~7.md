# Review of ScholzeFunctorAndModpCohomologyOfTheLubinTateTower (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `0bcebc6`: the CDN23 locator on the Lubin–Tate descent is now scoped to F=ℚ_p, p>2, and eight *Needs:* lines cite their suppliers by section number (the re-pointing that `main` made, merged in). Every re-pointed citation resolves to a section that states what is used, the dependency check is clean and `Suggested.lean` elaborates. There is no finding. One small correction and three format notes remain, none blocking; nothing is left for a human to decide.

## C01 — Six supplier contracts are still written as gaps, as on `main`

The *Needs:* lines of §§5.4 and 6.2 (lines 605 and 657) and the supplier contracts still name `gap:proetale-finite-presentation`, `gap:arithmetic-stein-hochschild-serre`, `gap:temkin-good-germs`, `gap:local-almost-finite-image`, `gap:height-zero-modular-uniformisation` and `gap:potentially-barsotti-tate-lifts`. None is introduced by this pull request, and the lines that changed since the last review only re-point the citations beside the first two. A reader of §5.4 still cannot open the statement its finite-presentation input rests on.

The repair is the one this pull request applied to the Lubin–Tate descent: state each in its supplier as a new section at the end of the layer whose subject it is (ProetaleCohomologyOfPAdicCurvesAndTowers, ClassicalAdicEtaleCohomology, AdicSpacesPartII, AInfCohomology, PerfectoidShimuraVarieties, LocalGaloisDeformationRings) and cite that section, or state it in this roadmap if it is special to it.

## N01 — The repaired sentence keeps a locator a reader cannot resolve

"CDN23 line 2021" in §6.4 (line 680) and in the contract paragraph on EndoscopicTransferAndUnitaryTraceComparison (line 776) names a line of a text extraction, not of the article. The section and printed page stand beside it; dropping "; CDN23 line 2021" from both loses nothing.

## N02 — Untouched text: locators of the form "<source> line N" on 72 further lines

For example Conventions (line 31, "DPS23 line 1387, line 1401") and the Check of §5.4 (line 603, "CDN23 line 1307"). The theorem, section and page numbers beside each suffice.

## N03 — `Suggested.lean` uses a name the pinned Mathlib has deprecated

After the merge of `main` the file elaborates with three deprecation warnings besides the `sorry` warnings: `continuous_subtype_val` at lines 103, 130 and 131 is now `continuous_subtypeVal`. The file is the one `main` has; replacing the name in the three places restores an elaboration whose only warning is `sorry`.

## Previous findings

The previous review (of `0bcebc6`) had no finding; its remarks:

- C01 — repaired: line 776 now reads "(for F=ℚ_p and p>2, the case used in §6.4: CDN23, §4.3.3, p. 48; CDN23 line 2021)"; CDN23 Chapter 4 assumes exactly F=ℚ_p, p>2, ϖ=p.
- N01 — not repaired: "CDN23 line 2021" stays on lines 680 and 776; kept as N01.
- N02 — not repaired: the line locators stay throughout; kept as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract parenthesis on §12.23, line 776 | F=ℚ_p; F ramified; p=2 | CDN23 §4.3.3 (p. 48): Ch. 4 assumes F=ℚ_p, p>2, ϖ=p, quotient by p^ℤ. README now: "for F=ℚ_p and p>2, the case used in §6.4" | agree | none (C01 of the previous review repaired) |
| §6.4 headline and its *Needs:*, lines 680, 694 | F=ℚ_p, p>2, n=0, n≥1 | CDN23 Thm 4.26: F=ℚ_p, K finite, Ǧ-smooth vectors finite-dimensional. §12.23: every finite E, every p. Modp §1.6: finite length iff smooth dual span finite | supplier covers the use | none |
| §5.4 *Needs:*, line 605 | finite type with bounded cosocle | Modp §0.3 defines smooth finite presentation; §1.5: finite type and finite cosocle give finite length (CDN23 Thm 1.21). README uses both | agree | none |
| §§2.5, 5.1, 5.3 *Needs:*, lines 371, 543, 586 | irreducible π over finite k; central element | Modp §0.6: End_H(π) finite field, Hom base change; §1.4: central character in k, Ext¹ finite support | agree | none |
| §0.2 *Needs:*, line 96 | r=1, F=ℚ₃, m=1 | LubinTate Layer 2 (§2.3 division fields): totally ramified of degree \|(O/ϖ)ˣ\|=2 over F̆; README Check: one component over F̆, 2 over C | agree | none |

The rows for untouched statements stand as in the previous review, of `0bcebc6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | ProetaleCohomologyOfPAdicCurvesAndTowers §7.1 | yes, "Connected components of the Lubin–Tate and Drinfeld towers" | yes | π₀ of the height-zero level over C is (O_F/ϖᵐ)ˣ, with the det·Nrd⁻¹·χ_LT⁻¹ action (STR08 Thms 4.3, 4.4) |
| 0.2 | EndoscopicTransferAndUnitaryTraceComparison §§12.2–12.8, 12.11, 12.14 | yes, all nine headings | yes | towers, heights, period maps, Weil descent, EL duality, central quotient |
| 0.2 | LubinTateFormalModulesAndQuasiCanonicalLifts Layer 2 | yes, "Layer 2: Torsion, Tate modules and the Artin comparison" | yes | division fields §2.3, character §2.4, reciprocity §2.5 |
| 0.2 | ClassFieldTheory Layer 9 | yes, "Layer 9: the local Weil group" | yes | Weil group, inertia sequence, local Weil reciprocity |
| 0.3 | SmoothRepresentationsOfLocalGroups SR.0, SR.0d | yes, "Layer SR.0: the smooth category and its basic API", "Layer SR.0d: the derived smooth category" | yes | SR.0.3–SR.0.4 invariants and admissibility; SR.0d.2 derived invariants |
| 0.3 | PadicLocalLanglandsForGL2Qp §§0.1, 0.3 | yes; §0.3 "Coefficient-linear duality and the residual ramification dictionary" | yes | compact–discrete duality with contragredient action; Schikhof dual |
| 0.3 | ModpRepresentationsOfGL2OverLocalFields §0.1 | yes, "Torsion admissibility" | yes | every `V^U[p^j]` of finite length |
| 0.3 | NoncommutativeAndEquivariantIwasawa Layer 0 | yes, "Layer 0: Uniform groups and Iwasawa homological foundations" | yes | §0.5 noetherianity from a complete filtration with noetherian graded ring |
| 0.3 | DeformationAndDerivedPatchingAlgebra Layer 1 | yes, "Layer 1: ordinary adic algebra and labelled coefficients" | yes | §1.10 "Coefficient choices and residue extension" gives the Cohen presentation |
| 0.3 | CompletedCohomologyPartII Layer 3 | yes, "Layer 3: Continuous duals and completed homology" | yes | §3.1 continuous tower duals, §3.4 completed group-algebra action |
| 2.5 | ModpRepresentationsOfGL2OverLocalFields §0.6 | yes, "Hom base change and residue fields of irreducibles" | yes | CDN23 Lemmes 1.6–1.7 |
| 2.5 | PadicLocalLanglandsForGL2Qp §§2.1–2.7, 5.1–5.2 | yes, all nine headings | yes | §2.6 principal series and Steinberg, §2.7 classification, §§5.1–5.2 blocks |
| 5.1 | ModpRepresentationsOfGL2OverLocalFields §0.6, §1.4 | yes; §1.4 "Central characters and finite Ext support" | yes | k[G′], F=ℚ_p as the README's Hom statements |
| 5.1 | PadicLocalLanglandsForGL2Qp §2.6 | yes, "`Mod p` principal series and Steinberg representations" | yes | coefficients k, F=ℚ_p |
| 5.1 | ClassFieldTheory Layers 5 and 9 | yes; Layer 5 "local coefficients, the Brauer group, the local invariant, and duality" | yes | finite local Galois cohomology; Weil group |
| 5.3 | ModpRepresentationsOfGL2OverLocalFields §0.6, §1.4 | yes | yes | as §5.1 |
| 5.3 | PadicLocalLanglandsForGL2Qp §§2.1–2.7, 5.1–5.2 | yes | yes | as §2.5 |
| 5.4 | ProetaleCohomologyOfPAdicCurvesAndTowers §7.7 | yes, "Finite copresentation of mod `p^k` cohomology" | yes | dual smooth finitely presented, every finite K/F, k≥1, q≥0 (CDN23 Thm 2.1) |
| 5.4 | ProetaleCohomologyOfPAdicCurvesAndTowers (finite presentation, named as a gap) | no section cited | no | inherited from `main`; §7.7 states it; see C01 |
| 5.4 | ModpRepresentationsOfGL2OverLocalFields §0.3, §1.5 | yes; "Finite presentation in the smooth category", "Finite cosocle implies finite length" | yes |  |
| 5.4 | PadicLocalLanglandsForGL2Qp §§2.1–2.7 | yes | yes | as §2.5 |
| 5.4 | EndoscopicTransferAndUnitaryTraceComparison §12.19 | yes, "Arithmetic descent of the rank-two central quotient" | yes | Drinfeld side, every finite K/F |
| 6.2 | ProetaleCohomologyOfPAdicCurvesAndTowers §7.7 | yes | yes | as §5.4, used for every F |
| 6.2 | ProetaleCohomologyOfPAdicCurvesAndTowers (finite presentation, named as a gap) | no section cited | no | inherited from `main`; see C01 |
| 6.2 | ClassicalAdicEtaleCohomology (Hochschild–Serre, named as a gap) | no section cited | no | inherited from `main`; §§1.3, 1.5 exist but do not state the spectral sequence; see C01 |
| 6.2 | EndoscopicTransferAndUnitaryTraceComparison §12.19 | yes | yes | as §5.4 |
| 6.2 | ModpRepresentationsOfGL2OverLocalFields §0.3, §0.4 | yes; §0.4 "Exact-sequence and finite-index calculus" | yes | CDN23 Prop. 1.2 |
| 6.2 | ClassFieldTheory Layer 5 | yes | yes | finite H⁰, H¹, H² of Gal_K with finite coefficients |
| 6.2 | PadicLocalLanglandsForGL2Qp §0.3 | yes | yes | Pontryagin duality with group action |
| 6.4 | ModpRepresentationsOfGL2OverLocalFields §1.6 | yes, "Finite length is detected by the smooth dual" | yes | CDN23 Thm 1.24 |
| 6.4 | EndoscopicTransferAndUnitaryTraceComparison §§12.7, 12.11, 12.14, 12.19, 12.23 | yes, all five headings | yes | §12.23 unchanged since `0bcebc6` |
| supplier contracts | EndoscopicTransferAndUnitaryTraceComparison §12.23 | yes, "Arithmetic descent of the rank-two Lubin–Tate central quotient" | yes | every finite E, every p, levels m≥0 |

- Source locators checked against the text: 2 in CDN23 (the Chapter 4 hypotheses at CDN23 line 1563; §4.3.3 and Theorem 4.26 at CDN23 lines 2020–2025).
- Seeded sample: of the fifteen targets, §§5.4 and 6.4 lie in changed text (their *Needs:* lines) and were checked as in the tables; the other thirteen are untouched.
- Cross-roadmap citations resolved: every citation of the eight changed sections and the changed contract paragraph, in eleven suppliers (table above), at this head; no open pull request drops an id this README cites, and this pull request drops none of this roadmap's ids.
- Library declarations: `Suggested.lean` is unchanged by this pull request; it elaborates at this head with `sorry` warnings at lines 70, 120 and 138 and three deprecation warnings (N03). No statement changed, so no one-tactic probe was run.
- Dependency check output: `depcheck: 35 roadmaps, 171 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed except the check that the build's only warning is `sorry`; the build itself succeeds (see the line under `## Not verifiable`, and N03); the six inherited gaps are C01.
- Record: against the merge base the folder changes 8 lines of the README; 0 headings, layers or ids removed or retitled; 0 Lean declarations changed.
- Pull request text against the head: "51 README files and seven Lean files" (58 files changed), the row "§12.23" for EndoscopicTransferAndUnitaryTraceComparison, and the sentence that #4628 is on `main` and merged in, with this roadmap among the eight READMEs it shares, all agree with the head. The other open pull request that changes this roadmap merges cleanly with this one.

Overlap check: read ModpRepresentationsOfGL2OverLocalFields, CompletedCohomologyAndLocalGlobalCompatibility, HilbertModularVarietiesAndShimuraCurvesPartII (on main); the changed lines share no object with them beyond the cited sections, which ModpRepresentationsOfGL2OverLocalFields owns; nothing shared.

Source independence: changed passages only: 1 passage (the parenthesis on line 776) compared with 1 source (CDN23 §4.3.3), none shared; largest share CDN23, 31 of 75 parenthetical citations that open with a source key; the diff adds, removes or reorders no layer, so the contents were not compared.

Research link: Layers 1–2 build Scholze's functor (Scholze 2018); Layers 5–6 reach the finite-length, multiplicity and smooth-vector theorems of Colmez–Dospinescu–Nizioł 2023 (Theorems 4.1 and 4.26 among them), used in their factorisation of the p-adic étale cohomology of the Drinfeld tower. Rests on the README summary and CDN23 §4.

## Not verifiable

- BW00, Chapter IX, Proposition 2.3: recorded as uncertified, cited by locator only; untouched by the diff.

Automatic checks set aside as false positives: the report that the roadmap's Lean files do not build. The file elaborates and the targeted build succeeds (exit status 0, no error); what was flagged is three deprecation warnings for `continuous_subtype_val` at lines 103, 130 and 131 beside the three `sorry` warnings. The file is identical to the one on `main`, so the warnings come from the pinned Mathlib, not from this pull request; they are format note N03, not a build failure.

## Source issues

- **Error** in CDN23 at footnote 23, p. 37: the source says the hypothesis p>2 of Chapter 4 is used only in Proposition 4.5; it should also name the proof of Lemma 4.28 (p. 49), which needs H²(SL₂(ℚ_p),𝔽_p)=0, false at p=2 since μ(ℚ₂)={±1}; affects nothing.

## For the human reviewers

- none

# Review of HabiroNahmSeries (pull request #4811 at 8679e99)

**Verdict:** accepted

**Summary.** An incremental re-review of the 21 lines changed since `efa4dca`. The previous review had no findings; its five small corrections and its format note are all repaired at this head, and the repairs are correct: the new locator for §5.8 (Mozgovoy, Appendix A, Lemma 20 and Corollary 21, p. 9) supports what it is cited for, and the new ownership sentence agrees with SymmetricFunctions §4.5 on `main`. There are no findings; one small correction (the description does not mention the newly cited source) and one format note, neither blocking. Nothing is left for a human beyond the standing source-status bullets.

## C01 — The description's account of sources omits the work §5.8 now cites

The description's note on sources says a new unit cites only what its README or its consumer already gave, "with exceptions in eight units", and that "Two cite works their README did not list" (QSeriesPartitionsAndMockModularForms §3.6 and §5.8). At this head HabiroNahmSeries §5.8 cites S. Mozgovoy, *A computational criterion for the Kac conjecture* (arXiv:math/0608321v2), Appendix A, Lemma 20 and Corollary 21, p. 9, and the References list gains that entry; the README on `main` does not list the work, and the description does not name it. A reader checking sources from the description misses it. Would read: "with exceptions in nine units", "Three cite works their README did not list", with a clause "HabiroNahmSeries §5.8 cites Mozgovoy, *A computational criterion for the Kac conjecture* (arXiv v2), Appendix A, Lemma 20 and Corollary 21, p. 9".

## N01 — Nine locators give a line of a text extraction beside the source's own number

In untouched text, nine parentheses add a line number of a text extraction after the theorem, equation or page (for example "CGZ line 1763" in §2.7, line 697; also lines 706, 708, 1273, 1297, 1305, 1597, 1661 and 2283). A reader holding the paper cannot resolve them; the source's own numbers beside them suffice, so the line numbers can simply go.

## Questions for the author

- In §2.7 (untouched text), the modular transformation of the Andrews–Gordon theta quotient, CGZ (48), is used for every odd n = 2r+3, while QSeriesPartitionsAndMockModularForms §5.8 gives the transformation law for the Rogers–Ramanujan functions (n = 5). Is the general case derived here from Mathlib's `jacobiTheta₂_functional_equation` and QSeries §5.2, or expected from a supplier? The README names neither; I did not trace whether the radial comparison of §2.7 can avoid it.

## Previous findings

The previous report (of `efa4dca`) had no findings (no R-numbered remark). Its small corrections and format note at this head:

- C01 — repaired: Layer 4 Dependencies read "QSeriesPartitionsAndMockModularForms §§5.2, 5.8"; Layer 7 "§§2.4, 3.3, 3.6, 5.2, 5.8"; Layer 2 "§§1.6, 2.4, 3.3, 3.7, 5.2, 5.8" (§3.6 dropped; §5.8 kept, though no Layer 2 unit names it).
- C02 — repaired: Layer 5 Dependencies add "SchemeKTheoryOperations §6.2.2 only for the remark on special λ-structures and the second Check of §5.8"; a `### From TauCetiRoadmap.SchemeKTheoryOperations` contract states what is consumed.
- C03 — repaired: Scope and ownership now says "It owns the plethystic exponential and logarithm of §5.8 on every complete Adams-filtered ℚ-algebra; … Ω[·] on the completion Λ̂ … belongs to SymmetricFunctions §4.5", with the agreement over ℚ-algebras.
- C04 — repaired: §5.8 ends its sketch with "for a complete graded λ-ring over ℚ, (i) is Mozgovoy, Appendix A, Lemma 20 and Corollary 21, p. 9"; References list the work.
- C05 — repaired: the title and the description both say 49 ("closes 49 of them"; "49 gap declarations become ordinary citations: 32 of the new sections, and 17 of sections that `main` already had").
- N01 — repaired: the proof sentence of §5.8 has `M(P(x))=∑_n(ψ_n(x)/n)∑_{r∣n}μ(r)=x` in a code span, as are the ψ-laws of the opening sentence.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.8 (i) against Mozgovoy Lemma 20, Corollary 21 | ℚ⟦x⟧, ψ_n(x)=xⁿ, graded by degree | Source: Ψ(f)=Σψ_n(f)/n, Ψ⁻¹(f)=Σμ(n)ψ_n(f)/n, Exp=exp∘Ψ, Log=Ψ⁻¹∘log; Ψ(x)=−log(1−x), Exp(x)=(1−x)⁻¹ as README's first Check | source supports (i) | none |
| "complete graded λ-ring over ℚ" is an instance of §5.8 | F^a = closure of ⊕_{n≥a}R_n | Source requires ψ_m(R_n)⊂R_mn, so ψ_m(F^a)⊆F^(ma): the scaling condition; source assumes ℚ-algebras throughout Appendix A | hypotheses match | none |
| Scope sentence: Exp on Λ̂ is Ω[·] over a ℚ-algebra | A=ℚ, g=X=p₁; degree 2 | p_r[·] raises degree d to rd, p₁=id, p_r∘p_s=p_rs; exp(Σp_k/k) degree 2: p₁²/2+p₂/2=h₂=[Ω]₂; SymmetricFunctions §4.5 states `Ω[g]=exp(Σp_k[g]/k)` for ℚ-algebras, g∈Λ̂⁺ | holds | none |
| SchemeKTheoryOperations contract | binomial λ-structure, ψ_r=id on ℚ⟦t⟧ | partial sums of Σψ_r(t)/r mod t²: t, 3t/2, 11t/6: divergent, so the second Check separates scaling from continuity; (i)–(vi) do not use §6.2.2 | contract true as stated | none |
| Layer 2, 4, 7 Dependencies against their units | each QSeries section listed | §3.7 used by §2.7; §5.2 by §2.3 and §4.3; §5.8 by §§4.2–4.3 Checks and §7.5; §3.6 by §7.2 only | every listed section exists at this head; none missing | none |

The rows for the untouched statements stand as in the previous review, of `efa4dca`.

- Source locators checked against the text (1 new): Mozgovoy, Appendix A, Lemma 20 and Corollary 21, printed p. 9 (Mozgovoy lines 451–503; the page's own number "9" read at line 451). No seeded target lies in a changed passage; no README passage is flagged unverified.
- Library declarations opened at the pin: none new; the diff touches no library name.
- Cross-roadmap citations resolved (6): SymmetricFunctions §4.5 (identical on `main` and at this head; its scope paragraph sends the deformation-variable plethystic calculus to this roadmap); SchemeKTheoryOperations §6.2.2 on `main`; QSeriesPartitionsAndMockModularForms §§3.6, 3.7, 5.2, 5.8 at this head.
- Record: no heading, layer or item removed or renumbered since the merge base; one unit (§5.8) added; `Suggested.lean` unchanged since the merge base and since `efa4dca`.
- Automatic checks: every check passed; the note on the bare `import Mathlib` is not a remark. Elaboration of `TauCetiRoadmap/HabiroNahmSeries/Suggested.lean`: exit 0, seven `declaration uses sorry` warnings, nothing else.
- Dependency check: `depcheck: 48 roadmaps, 194 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder: all in roadmap folders the pull request owns; none elsewhere.
- Declared gaps: untouched by this change.

Overlap check: read HabiroNumberFields, HabiroCohomologyFoundationsPartII, QSeriesPartitionsAndMockModularForms, and SymmetricFunctions for the plethystic exponential; nothing shared with the first three; SymmetricFunctions §4.5 owns Ω[·] on Λ̂ over special λ-rings and this roadmap owns Exp and Log over complete Adams-filtered ℚ-algebras, the boundary now stated in Scope and ownership. No open pull request changes this roadmap and none drops an id it cites.

Source independence: changed passages only; 2 passages (the proof sentence of §5.8 and its References entry) compared with 1 source (Mozgovoy), nothing shared beyond the forced Möbius formula; largest share GSWZ, 114 of 241 source mentions (count carried from the earlier review of the same text); the diff adds, removes or reorders no layer, so the arrangement was not compared.

Research link: Layer 4 is the direction "modular Nahm sum implies torsion Bloch class" of Nahm's conjecture, Calegari–Garoufalidis–Zagier (2017), Theorem 7.5; Layers 5–7 build the Habiro-ring membership of Garoufalidis–Scholze–Wheeler–Zagier (2024). Rests on the README's statement of purpose and on CGZ and GSWZ, read at their locators in the earlier reviews.

## Not verifiable

- The untouched mathematics and its locators are carried from the earlier reviews.
- The page of Lemma 20 and Corollary 21 in the published version of Mozgovoy's paper (J. Algebra 2007) was not read; the README cites the arXiv version, whose page 9 was.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Scope.** The source cited most, GSWZ, is cited as an arXiv preprint (2412.04241) with no journal reference in the README's References; GW is an arXiv preprint and Wagner an author-hosted thesis.
- **Licence.** Wagner's thesis is read from the author's page (README References); its licence status was not examined.

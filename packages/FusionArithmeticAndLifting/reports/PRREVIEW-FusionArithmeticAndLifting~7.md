# Review of FusionArithmeticAndLifting (pull request #6418 at 3afc548)

**Verdict:** accepted

**Summary.** Accepted: the five changed lines repair three of the four remarks of the previous review, and the repairs are correct: the source line of 0.4 now gives Gelaki–Nikshych Theorem 5.2, Corollary 5.3 and Remark 5.4(1) with the printed pages 12–13, which the arXiv text confirms, and the supplier contract now lists BasedRingsAndFusionGradings §§3.5–3.6. There are no findings and one small correction, carried over (the description still does not mention section 0.4); no format note. One fact is left for the human reviewers.

## C01 — The pull request's description does not mention the nilpotent square-divisibility sections

The description lists what each roadmap of the pull request contains, but says nothing of section 0.4 here or of BasedRingsAndFusionGradings §§3.5–3.6, which it consumes, so a reader of the description does not learn that the roadmap states the Gelaki–Nikshych divisibility theorem. A sentence would do: "FusionArithmeticAndLifting §0.4 transports the nilpotent based-module square-ratio theorem of BasedRingsAndFusionGradings §§3.5–3.6 to nilpotent fusion categories (Gelaki–Nikshych, Theorem 5.2 and Corollary 5.3)."

## Questions for the author

- BasedRingsAndFusionGradings §4.2 no longer states the cyclotomic character-value theorem for fusion categories; it is now BraidedFusionAndModularData §4.7. Sections 0.3, 2.2 and 2.5 here cite §4.2 and their text names only integrality and codegree statements, which §4.2 still makes. Does any of their routes use the cyclotomic character values? If so, the *Needs:* line should also cite BraidedFusionAndModularData §4.7. The routes are not written out in enough detail to decide.

## Previous findings

- C01 — repaired: "Source: [GN] Theorem 5.2, Corollary 5.3 and Remark 5.4(1), arXiv:math/0610726v1, printed pp. 12–13" (0.4, line 50); numbers and pages agree with the arXiv text.
- C02 — repaired: "§§0.2, 1.2, 2.1, 3.1–3.3, 3.5–3.6 and 4.1–4.2 supply … nilpotent based-module square ratios and character theory" (line 173).
- C03 — not repaired: the description still names neither section 0.4 nor BasedRingsAndFusionGradings §§3.5–3.6; written again as C01 above.
- N01 — repaired: a blank line now separates the Source and *Needs:* lines of 0.4.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.4, `FPdim(C_ad)/FPdim(X)² ∈ ℤ₊` for nilpotent C (cited by the changed Source line and contract) | Rep(D₈); Ising; Rep(S₃) (not nilpotent) | Rep(D₈): C_ad=Rep(C₂×C₂), 4/1,4/1,4/1,4/1,4/4 = 4,4,4,4,1. Ising: 2,2,1. Rep(S₃): centre trivial, 6/2² = 3/2, not an integer | true; nilpotence needed; matches Corollary 5.3 and Remark 5.4(1) | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `55505f6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| supplier contract | BasedRingsAndFusionGradings §§0.2, 1.2, 2.1 | yes (this pull request) | yes | categorical comparisons, FP character arithmetic, regular dimension rays |
| supplier contract | BasedRingsAndFusionGradings §§3.1–3.3 | yes (this pull request) | yes | faithful gradings, universal grading and central series, square classes and weak integrality |
| supplier contract | BasedRingsAndFusionGradings §§3.5–3.6 | yes (this pull request) | yes | transitive action of U(R) with equal component masses; module ratio and `FPdim(R_ad)/FPdim(b_i)² ∈ ℤ₊` for nilpotent R; statements unchanged since `55505f6`, only their source locators |
| supplier contract | BasedRingsAndFusionGradings §§4.1–4.2 | yes (this pull request) | yes | positive trace, semisimplicity and irreducible characters; formal codegrees and their integrality. §4.2 no longer holds the cyclotomic character theorem (see the question above) |
| 0.4 | FiniteTensorAndExactModuleCategories §§1.1–1.2, 2.1 | yes (this pull request) | yes | module actions, functors and equivalences (1.1), algebra-object modules (1.2), exact module categories and their indecomposable components (2.1), on which the based-module ratios of 0.4 are realised; these sections are unchanged since `55505f6` (the supplier's change lies in its Conventions, §0.5 and the closing lists) |

- Source locators checked against the text: 3, in Gelaki–Nikshych arXiv:math/0610726v1: Theorem 5.2 (GN v1 line 549, printed p. 12 by the running head), Corollary 5.3 (line 569, p. 13), Remark 5.4(1) (line 571, p. 13); version 2 has the same numbers and pages (lines 553, 573, 575). The seeded target 0.4 is the only one in a changed passage.
- Library declarations opened at the pin: none; the change touches no library name.
- Cross-roadmap citations resolved: the 5 rows above, at this head. The supplier's README changed since `55505f6`; the headings 0.2, 1.2, 2.1, 3.1–3.6, 4.1–4.2 all exist and §§3.5–3.6 state what 0.4 uses.
- Elaboration: `Suggested.lean` is unchanged and elaborates with two `sorry` warnings (lines 21 and 29) and nothing else.
- Dependency check: `depcheck: 39 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. The diff against main outside the pull request's ten roadmap folders is empty.
- The pull request's text: read against this head; C01 is the one omission.

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorFibreFunctorsAndReconstruction and FiniteGroupDoubleSubcategories as in the previous review; the ring-level square-ratio theorem → BasedRingsAndFusionGradings §§3.5–3.6, its categorical form → this roadmap §0.4; the change adds no object, nothing else shared.

Source independence: changed passages only; 1 passage (the source line of 0.4) compared with 1 source (Gelaki–Nikshych §5), nothing shared beyond the result numbers; largest share EGNO, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The targets are the main theorems of Etingof–Nikshych–Ostrik 2011 (weakly group-theoretical and solvable categories, Burnside), the lifting theory of Etingof–Nikshych–Ostrik 2005 §9 and Etingof 2018, Etingof–Gelaki 1998 on semisimple cosemisimple Hopf algebras, and Gelaki–Nikshych 2006 §5 on nilpotent fusion categories; README References and the texts read.

Scope: mainstream mathematics — fusion categories: Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories (AMS Surveys 205, 2015); Etingof–Nikshych–Ostrik, Annals of Mathematics 162 (2005) and Advances in Mathematics 226 (2011); Etingof, Algebra & Number Theory 12 (2018); Gelaki–Nikshych, Advances in Mathematics 217 (2008). Venues verified on the Annals page, Crossref and arXiv journal references; no cited author is the pull request's author.

## Not verifiable

- Zhu, *Hopf algebras of prime dimension* (1994), and Etingof–Gelaki (1998): not fetched; the statements were checked in EGNO Corollary 9.14.7 and Theorem 9.16.2 in the earlier reviews.
- Etingof 2018 as published in Algebra & Number Theory: arXiv version 1 was read in the earlier reviews; whether the published theorem numbers 4.1, 5.4, 5.5 agree was not checked.
- Gelaki–Nikshych as published (Advances in Mathematics 217, 2008): not read; the README cites arXiv version 1, which was.

## Source issues

- **Gap** in Etingof–Nikshych–Ostrik, On fusion categories (arXiv:math/0203060v11) at Lemma 9.7, p. 46: the source says finiteness of a morphism over W(k) follows from finiteness modulo p by Nakayama's lemma; it should use reductivity of the group of twists; affects the proof; corrected in print at Etingof, On faithfulness of the lifting for Hopf algebras and fusion categories (2018), §4.

## For the human reviewers

- **Licence/sources.** The pull-request description says its checks are not "human semantic approval" and that the contribution was "aided by Muse Spark and Codex"; the README cites EGNO for most located statements.

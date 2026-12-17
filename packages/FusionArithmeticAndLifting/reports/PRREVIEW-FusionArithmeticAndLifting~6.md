# Review of FusionArithmeticAndLifting (pull request #6418 at 55505f6)

**Verdict:** accepted

**Summary.** Accepted: the one change since the previous review is the new section 0.4 (square divisibility in nilpotent fusion categories) and its reference entry, and its statements agree with Gelaki–Nikshych, Theorem 5.2, Corollary 5.3 and Remark 5.4(1), and with the sections of BasedRingsAndFusionGradings it cites; both Checks were recomputed and hold. There are no findings, three small corrections (the source locators of 0.4 are not the paper's numbers, the supplier contract omits the two sections 0.4 uses, the description does not mention the new section) and one format note, none blocking. One fact is left for the human reviewers.

## C01 — The source line of 0.4 cites Gelaki–Nikshych by names that are not in the paper

A reader holding the arXiv text cannot find "Theorem `inductive step`" or "Corollary `nilpotent divisibility`" (0.4, line 50): the paper numbers its results and prints no such names. In arXiv:math/0610726v1 the module and adjoint-component ratio theorem is Theorem 5.2 (printed pp. 12–13), the categorical corollary is Corollary 5.3 and the remark on nilpotent groups is Remark 5.4(1) (both p. 13); version 2 has the same numbers. Writing "[GN] Theorem 5.2, Corollary 5.3 and Remark 5.4(1)" makes the line checkable.

## C02 — The supplier contract for BasedRingsAndFusionGradings does not list the two sections 0.4 rests on

The paragraph under "From BasedRingsAndFusionGradings" (line 171) lists "§§0.2, 1.2, 2.1, 3.1–3.3 and 4.1–4.2", while the *Needs:* line of 0.4 uses §§3.5–3.6 (the action of the universal grading group on adjoint-module components, and the integer square ratios), which carry the whole argument. A reader of the contracts would not learn that the roadmap depends on them. Adding "3.5–3.6" to the list, with a clause such as "and the nilpotent based-module square ratios", is enough.

## C03 — The pull request's description does not mention the nilpotent square-divisibility sections

The description lists what each roadmap of the pull request contains, but says nothing of section 0.4 here or of BasedRingsAndFusionGradings §§3.5–3.6, which it consumes; both were added after the description was last written. A sentence would do: "FusionArithmeticAndLifting §0.4 transports the nilpotent based-module square-ratio theorem of BasedRingsAndFusionGradings §§3.5–3.6 to nilpotent fusion categories (Gelaki–Nikshych, Theorem 5.2 and Corollary 5.3)."

## N01 — The Source and Needs lines of 0.4 run together

In 0.4 the line "Source: …" (line 50) is followed by "*Needs:* …" with no blank line, so the two render as one paragraph; the other sections separate them.

## Previous findings

- none — the previous report (of `949015e`) carried no finding, small correction or format note; its one earlier format note was already repaired there.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.4, `FPdim(C_ad)/FPdim(X)² ∈ ℤ₊` for nilpotent C | Ising; Vec; Vec_G; Fibonacci (not nilpotent) | Ising: 2/1, 2/1, 2/2 = 2,2,1. Vec, Vec_G: C_ad=Vec, ratio 1. Fibonacci: C_ad=C, ((5+√5)/2)/φ² = (5−√5)/2 ≈ 1.382, not an integer | true; nilpotence needed, as the supplier's Check says | none |
| 0.4, `χ(1)² ∣ [G:Z(G)]` for nilpotent G | D₈; Q₈; C_n; S₃ (not nilpotent) | D₈, Q₈: index 4, squared degrees 1,1,1,1,4, ratios 4,4,4,4,1. C_n: index 1, degree 1. S₃: index 6, degree 2, 4∤6 | true; hypothesis needed | none |
| 0.4, module ratio `(Σ_j m_j²)/m_a²` and normalised `FPdim(C)/m_a²` | Vec_G on G/H; Ising regular module | G/H: m_j constant, ratio [G:H]; normalised m_a²=|H|, |G|/|H|=[G:H]. Ising: Σ=4, ratios 4,4,2. Scale-invariant: both sides scale by t² | true | none |
| 0.4 against 0.3 (ratio `FPdim(C)/m_a`) | Vec_G on G/H | 0.3: |G|/√|H| = [G:H]·√|H|, an algebraic integer; 0.4: [G:H]. Two different statements, as 0.4 says | consistent | none |
| 0.4 Check, Ising and D₈ | as stated | adjoint dimension 2, ratios 2,2,1; centre of order 2, degrees 1,1,1,1,2, 2²=4=[D₈:Z] | Check true; fails for a wrong C_ad (whole category gives 4,4,2) | none |

The rows for the untouched statements stand as in the previous review, of `949015e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 | BasedRingsAndFusionGradings §0.2 | yes (this pull request) | yes | ℤ₊-modules from semisimple module categories, dual-adjointness identity, irreducibility for indecomposable exact module categories |
| 0.4 | BasedRingsAndFusionGradings §1.2 | yes (this pull request) | yes | FP character, regular element, algebraic integrality |
| 0.4 | BasedRingsAndFusionGradings §2.1 | yes (this pull request) | yes | positive FP ray, unique up to scale; normalisation stated where scalars are used |
| 0.4 | BasedRingsAndFusionGradings §§3.1–3.2 | yes (this pull request) | yes | faithful components of equal dimension; adjoint subring, universal grading, nilpotence |
| 0.4 | BasedRingsAndFusionGradings §§3.5–3.6 | yes (this pull request) | yes | 3.5 transitive U(R)-action and equal component masses; 3.6 module ratio and `FPdim(R_ad)/FPdim(b_i)² ∈ ℤ₊`, no commutativity assumed |
| 0.4 | FiniteTensorAndExactModuleCategories §§1.1–1.2, 2.1 | yes (this pull request) | yes | module categories, algebra-object modules, exact and indecomposable module categories |

- Source locators checked against the text: 4. Gelaki–Nikshych arXiv:math/0610726v1, Theorem 5.2 (GN line 549), Corollary 5.3 (GN line 569), Remark 5.4(1) (GN line 571), and version 2 with the same numbers; EGNO Definition 4.14.14 for nilpotence and the example in §4.14 giving `Rep(G)_ad = Rep(G/Z(G))`. The seeded target 0.4 is the only one in a changed passage.
- Library declarations opened at the pin: none new. Tau Ceti's `CategoryTheory/Monoidal/Grading` files (Adjoint, Universal, Character) contain no statement on `Rep(G)` or group centres, so the group-representation comparison of 0.4 is a target here and no duplicate.
- Cross-roadmap citations resolved: 6 rows above. No other roadmap, open or on main, states the nilpotent square-divisibility theorem; FiniteGroupDoubleSubcategories cites the same paper for §§4 and 6.2 only.
- Elaboration: `Suggested.lean` is unchanged and elaborates with two `sorry` warnings (lines 21 and 29) and nothing else. 0.4 is stated for fusion categories and their module categories, for which the pins have no carrier; it adds no headline that is statable.
- Dependency check: `depcheck: 40 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. The diff against main outside the pull request's ten roadmap folders is empty.
- The pull request's text: read against this head; C03 is the one omission.

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorFibreFunctorsAndReconstruction, and FiniteGroupDoubleSubcategories for the new section; the ring-level square-ratio theorem → BasedRingsAndFusionGradings §§3.5–3.6, its categorical form → this roadmap §0.4; other owners stand as in the previous review, nothing else shared.

Source independence: changed passages only; 3 passages of 0.4 compared with 2 sources (Gelaki–Nikshych §5, EGNO §4.14), none shared; largest share EGNO, as in the previous review; a section was added to Layer 0 and no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: The targets are the main theorems of Etingof–Nikshych–Ostrik 2011 (weakly group-theoretical and solvable categories, Burnside), the lifting theory of Etingof–Nikshych–Ostrik 2005 §9 and Etingof 2018, Etingof–Gelaki 1998 on semisimple cosemisimple Hopf algebras, and now Gelaki–Nikshych 2006 §5 on nilpotent fusion categories; README References and the texts read.

## Not verifiable

- Zhu, *Hopf algebras of prime dimension* (1994), and Etingof–Gelaki (1998): not fetched; the statements were checked in EGNO Corollary 9.14.7 and Theorem 9.16.2 in the earlier reviews.
- Etingof 2018 as published in Algebra & Number Theory: arXiv version 1 was read in the earlier reviews; whether the published theorem numbers 4.1, 5.4, 5.5 agree was not checked.
- Gelaki–Nikshych as published (Advances in Mathematics 217, 2008): not read; the README cites arXiv version 1, which was.

## Source issues

- **Gap** in Etingof–Nikshych–Ostrik, On fusion categories (arXiv:math/0203060v11) at Lemma 9.7, p. 46: the source says finiteness of a morphism over W(k) follows from finiteness modulo p by Nakayama's lemma; it should use reductivity of the group of twists; affects the proof; corrected in print at Etingof, On faithfulness of the lifting for Hopf algebras and fusion categories (2018), §4.

## For the human reviewers

- **Licence/sources.** The pull-request description says its checks are "not human mathematical approval or full subject coverage" and that the contribution was "aided by Muse Spark and Codex"; the README cites EGNO for most located statements.

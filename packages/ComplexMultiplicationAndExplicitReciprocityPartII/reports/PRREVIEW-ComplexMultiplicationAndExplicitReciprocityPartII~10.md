# Review of ComplexMultiplicationAndExplicitReciprocityPartII (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `7d85c93`. The change replaces `gap:quantitative-hermitian-lattice-balancing` by a citation of GeometryOfNumbersAndQuadraticArithmetic §2.11, cites ClassFieldTheory §13.3 for the norm image and the parity of the degree, and narrows `gap:narrow-cm-norm-different` to the different identity alone; each was checked against the supplier's text at this head, against [A] and [PT] at their locators, and on computed instances. The previous review's one finding is repaired and no finding remains. There are two format notes, one of them on untouched text; neither blocks, and nothing is left for a human to decide.

## N01 — Untouched text: README, Layers 0–13 and the supplier contracts, locators that point into a text extraction

About eighty locators of the form "A line 5648" (§4.4, line 600) or "PT line 160" (statement of §13.3, line 847) remain in text this pull request does not change. A reader of the published paper cannot resolve them; each already has a theorem number and a printed page beside it, so the parenthetical line numbers could simply go. This is for a separate pull request.

## N02 — The narrowed gap sentence uses g without saying what it is

In "From TauCetiRoadmap.ClassFieldTheory" (line 1032) the contract reads "χ_E/F(d_F)=(-1)^(g/2)". Within the README the paragraph above fixes g as the degree of F, but the sentence is also read on its own by the supplier. Writing "for F totally real of degree g" in it would make it self-contained.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| ClassFieldTheory contract (line 1030) against ClassFieldTheory §13.3 at this head | Clause by clause; F=ℚ(√3), E=ℚ(ζ₁₂); F=ℚ, any imaginary quadratic E | 5 of 5 clauses agree (norm to Cl⁺, onto if ramified, else E⊆H⁺, image ker χ of index 2, g even); h⁺(F)=2, h(E)=1, image trivial=ker χ; g=1 always ramified | Supplier states what is consumed |
| `gap:narrow-cm-norm-different`, narrowed to χ(d_F)=(−1)^(g/2) | F=ℚ(√21), E=F(√−3); F=ℚ(√3), E=ℚ(ζ₁₂); g=2 | d_F=(√21), norm −21, units of norm 1 only, so class nontrivial in Cl⁺ of order 2: χ=−1=(−1)¹; (2√3), norm −12: χ=−1 | True on both; §13.3 does not state it, so the gap is minimal |
| §4.4 (sample; *Needs* changed) against [A] | Prop. 9.5.2, Lemmas 9.5.3–9.5.4 | Prop. 9.5.2, Lemma 9.5.3, norm map (9.5.4) and its image on printed p. 524 (A lines 5688–5722); Lemma 9.5.4, d even and sign, p. 525 (A line 5725) | Locator and statement agree; README's d is A's d=[F:ℚ] |
| §13.3 route: block balancing by GeometryOfNumbersAndQuadraticArithmetic §2.11 (changed) | E=ℚ(i), R=ℤ[2i], L=ℤ[i], ψ=Im(x̄y), ζ=i, N=2 | q(x,y)=ψ(x,Nζy)=2Re(x̄y), det Gram 4; formula N²·\|Nm i\|·det Gram ψ=4·1·1=4; D=max(2,16,2,4)=16; v₁=1 index 2 | Agree; hypotheses of §2.11.1 met (Nζ∈R, RL⊆L) |
| GeometryOfNumbersAndQuadraticArithmetic contract (line 1054) against §2.11.1 at this head | Clause by clause; R=L=ℤ[i], h=k x̄y, N=1 | 9 of 9 clauses agree; Gram diag(2k,2k), D=4k², h(1,1)=k, index 1 | Supplier states what is consumed |
| §13.3 Checks (affected) | h_m=m x̄y on ℤ[i]; L=2ℤ[i]; vector 2 in ℤ[i]; ζ=±i | det 4m²; diag(8,8), det 64, h(2,2)=4, index 1; [ℤ[i]:2ℤ[i]]=4; ζ=−i gives q(1,1)=−1 | True |
| [PT] locators of the changed lines | Lemmas 3.4, 3.5, 3.7 | Lemma 3.4 p. 6 (PT line 213), 3.5 p. 7 (line 272), 3.7 p. 9 (line 362) | Agree |
| 10.1 `relative_class_number_growth`, 10.2 `distant_cm_isogenies` (headlines, Lean) | Elaborated at this head | File identical to the merge base; two `sorry` warnings, lines 50 and 72 | Unchanged |

- Previous review, R01 (gap asked for what ClassFieldTheory §13.3 proves): repaired. §4.4 *Needs* (line 604) and the Layer 4 Dependencies (line 634) now read "ClassFieldTheory §13.3; ClassFieldTheory Layer 13 (gap:narrow-cm-norm-different)", and the contract (line 1032) asks only for the different identity. Its N01 (three extraction-line locators in changed sentences): repaired at lines 851 and 1056. Its N02: untouched text, carried here as N01.
- Source locators checked against the text: 6 (A pp. 524, 525; PT pp. 6, 7, 9 twice).
- Library declarations opened at the pins: none; the diff changes no Lean statement and no library citation.
- Cross-roadmap citations resolved at this head: ClassFieldTheory §13.3 (README line 1926, consumer line 2041), GeometryOfNumbersAndQuadraticArithmetic §2.11 (line 648); no occurrence of the different identity in ClassFieldTheory.
- Declared gaps: the five slugs of the README agree with the board plan sentence for sentence; `quantitative-hermitian-lattice-balancing` is in neither.
- Dependency check: `depcheck: 48 roadmaps, 194 edges, 0 problem(s)`; no UPWARD or CYCLE line. Both suppliers of the changed citations are on main.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings and nothing else. No change outside the roadmap folders the pull request owns.
- Pull request text read against the head: the paragraph on ClassFieldTheory §13.3 and the retained sign-identity gap, and the row for GeometryOfNumbersAndQuadraticArithmetic §2.11, agree with the head.

Downstream use: §4.4 choice of good auxiliary data, 4 clauses: norm map Cl(E)→Cl⁺(F) and its image → ClassFieldTheory §13.3; g even when unramified → ClassFieldTheory §13.3; χ(d_F)=(−1)^(g/2) → ClassFieldTheory Layer 13 (declared gap); gluing local lattices to a maximal lattice → GeometryOfNumbersAndQuadraticArithmetic §§2.2, 2.7–2.9.

Overlap check: read ClassFieldTheory, GeometryOfNumbersAndQuadraticArithmetic, ArakelovGeometryAndAbelianHeights, FaltingsFinitenessAndIsogenyTheoremsPartII, GrossZagierAndArithmeticHeightsPartII; norm image and parity owned by ClassFieldTheory §13.3 (cited), hermitian balancing over CM orders owned by GeometryOfNumbersAndQuadraticArithmetic §2.11 (cited), the different identity a declared gap on ClassFieldTheory; nothing else shared. The other open pull requests that conflict with this one do so in other folders only.

Source independence: changed passages only; 5 passages compared with 2 sources (A §9.5, pp. 524–525: the ClassFieldTheory contract and the gap sentence; PT §3, pp. 6–9: the two route sentences of §13.3 and the contract's source sentence), none shared beyond formulas and standard names; largest share A, 42 of 80 bracketed locators; the diff adds, removes and reorders no layer, so contents were not compared again.

Research link: Layers 0–9 prove the averaged Colmez formula of Andreatta–Goren–Howard–Madapusi Pera (2018); Layers 10–12 are Tsimerman's (2018) Galois-orbit bounds for CM points, used for André–Oort for A_g; Layer 13 gives the CM height bounds of Pila–Tsimerman used by Masser–Zannier (2020). Rests on the README summary and on A and PT as read.

## Not verifiable

- Armitage's theorem behind [A] Lemma 9.5.4 is in a text not in the cache; A's restatement and two computed instances were checked.
- The other targets of the seeded sample (0.1, 1.5, 2.3, 2.7, 3.3, 3.8, 4.1–4.3, 9.1, 12.3, 13.2) lie outside the changed and affected passages and were not re-opened.

## Source issues

- none

## For the human reviewers

- none

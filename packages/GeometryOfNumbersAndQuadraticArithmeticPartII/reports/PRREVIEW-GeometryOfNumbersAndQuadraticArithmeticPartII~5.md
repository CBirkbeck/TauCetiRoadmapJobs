# Review of GeometryOfNumbersAndQuadraticArithmeticPartII (pull request #4811 at efa4dca)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `7d85c93`. The two edited lines (the *Needs:* line of §5.3 and the QuadraticFormInvariants contract, which turn `gap:quadratic-extension-witt-exactness` into a citation) were checked against the QuadraticFormInvariants Layer 9 unit "The exact sequence of a quadratic extension" that this pull request adds: it states the sequence with the same hypotheses and the same kernel and annihilator identifications, and §5.3's values over ℚ₂ agree with it. Accepted with no finding, two small corrections (one in untouched text) and one format note on untouched text, none blocking. The previous review had no finding to repair; the folder and the supplier unit are unchanged since the head it read. For the human reviewers: three declared supplier gaps remain, and the §5.5 departure from the source carries over unchanged.

## C01 — The *Needs:* line of §5.3 omits §1.2, whose DVR residue sequence the integral comparison uses

An implementer who follows the line this change edits (line 525) will not see that the integral half of §5.3 rests on Layer 1. The route (line 514) compares "the two symmetric DVR residue sequences" for ℤ₂ and O; that the second residue is onto with kernel Ws(R) is stated in §1.2 (line 167), while §0.3 only constructs the residue. §4.3, which runs the same argument for ℤ₂, lists "the DVR residue diagram of §1.2" in its own *Needs:* line (line 456). The line would read "§§0.3, 1.2, 4.1 and 5.1; …"; Layer 1 precedes Layer 5, so no cycle results. This was raised by the previous review and the line is unchanged in that respect.

## C02 — Untouched text: the "From Tau Ceti" contract of the README (line 620) names a Tau Ceti file that does not exist at the pin

The sentence places `TauCeti.WittRing.scharlauTransfer` and `TauCeti.WittRing.scharlauTransfer_baseChange_mul` "in `Transfer/Witt.lean`". At the pinned Tau Ceti `Transfer/Witt` is a directory; both declarations are in `TauCeti/LinearAlgebra/QuadraticForm/Transfer/Witt/Basic.lean`. The names are right, so the repair is to write `Transfer/Witt/Basic.lean`. For a separate pull request.

## N01 — Untouched text: the README cites sources by line numbers of a text extraction a reader does not hold

39 lines do so, for example "CDHHLMNNS-III-v4 lines 2175–2182" under §5.3 (line 527) and "CDHHLMNNS-III-v4 line 2168" (line 512). The source's own numbering resolves them: both are Example 2.3.14, p. 47. For a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| Changed contract (line 646) against QuadraticFormInvariants Layer 9 exact sequence | F=ℚ₂, a=−3, s=λ | c·W={0,c,4u,c+4u}, order 4 of 32; image 8; \|W(E)\|=64, cokernel 8; ann(c)={a even, b=0}, 8 elements | Pass; none |
| Same sequence over a finite field | F=𝔽₃, a=−1, E=𝔽₉ | W(𝔽₃)=ℤ/4, ⟨1,1⟩=2u; ker r={0,2u}; \|W(𝔽₉)\|=4, cokernel 2; ann(2u)={0,2u} | Pass; none |
| Same over ℝ (supplier's Check) | a=−1, E=ℂ | ker r=2ℤ=⟨1,1⟩·ℤ; s_*=0 since image of r is all of ℤ/2; ann(2)=0 in ℤ | Pass; none |
| Hypothesis s(1)=0 | trace on ℚ₂(√−3) | Tr_*⟨1⟩=diag(2,−6), signed determinant 12 ≡ 3, nonsquare ⇒ nonzero; λ_*⟨1⟩=[[0,1],[1,0]]=0 | Pass; hypothesis needed and present on both sides |
| Generality, README against supplier | char F≠2 vs `Invertible (2 : K)`; a a square | equivalent for a field; a square excluded on both sides (E not a field) | Pass; none |
| §5.3 kernel and cokernel of θ′ (changed *Needs:* line) | products with c in W(ℚ₂) | c·c=⟨1,1,3,3⟩, (−1,−3)₂=+1 ⇒ 0; c·v=⟨⟨2,−3⟩⟩, (2,5)₂=−1 ⇒ 4u; ann(c)=⟨2u,c⟩≅ℤ/4⊕ℤ/2 | Pass; C01 on the *Needs:* line |
| §5.3 Check, transfer of ⟨s⟩ | λ and −λ | Gram diag(1,−3); ⟨1,−3⟩−(2u+c)=−⟨1,1,3,3⟩=0; −λ gives 6u+c; difference 4u≠0 | Pass; none |
| `wittRing_padicTwo_mul_c` against the same values | (a,b,e) general | c·(a+bv+ec)=a·c+4b·u, using c·v=4u, c²=0 | Pass; none |
| Source, Example 2.3.14 | ann(⟨1,3⟩) in W(ℚ₂) | source generators 2⟨1⟩, ⟨1,−2⟩; ⟨1,3⟩·⟨1,−2⟩=4⟨1⟩≠0 | README's ⟨2u,c⟩ is right; see Source issues |

- Downstream use: §5.3 kernel and cokernel of θ′, 4 clauses: ℚ₂ with 2 invertible → Mathlib `Padic`, `invertibleTwo`; nonsquare −3, its ideal and annihilator → §§4.1, 5.1; restriction and transfer on Witt rings → `TauCeti.WittRing.baseChange`, `TauCeti.WittRing.scharlauTransfer`; exactness → QuadraticFormInvariants Layer 9, "The exact sequence of a quadratic extension".
- Earlier remarks: the previous review had no finding. Its small correction on the *Needs:* line stands (C01); its remark on the pull request's opening sentence is met by the description's present wording ("chiefly in analytic, explicit and Diophantine number theory", with QuadraticFormInvariants Layer 9 in the table of new units); its two remarks on untouched text stand (C02, N01).
- Source locators checked against the text: 1 in changed or affected text (CDHHLMNNS-III-v4 Example 2.3.14, printed p. 47, lines 2166–2182: kernel (ℤ/2)², cokernel ℤ/4⊕ℤ/2, as §5.3 states). Of the seeded sample only §5.3 falls in the change; the other fourteen targets lie in untouched, unaffected text and were not rechecked.
- Library declarations opened at the pin: `TauCeti.WittRing.scharlauTransfer` and `TauCeti.WittRing.scharlauTransfer_baseChange_mul` (`Transfer/Witt/Basic.lean`); `Transfer/QuadraticExtension.lean` and `Transfer/Witt/` hold no exactness theorem, so the citation restates nothing the library proves.
- Cross-roadmap citations resolved: 1 (the QuadraticFormInvariants Layer 9 unit, inside Layer 9 at this head; QuadraticFormInvariants is on `main`). Remaining gap declarations: three slugs, unchanged; the new GeometryOfNumbersAndQuadraticArithmetic §§2.10, 2.11, 6.12 of this pull request state none of them.
- Dependency check: `depcheck: 48 roadmaps, 182 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration of `Suggested.lean`: `sorry` the only warning, at lines 53, 83, 111, 124; the diff changes no declaration, and the four elaborated signatures keep their binders. The one-tactic probe was not rerun (no Lean change).
- Automatic checks: every check passed on this head. Changes outside `TauCetiRoadmap/`: none; the 44 other changed folders are the pull request's own.
- Overlap check: read HermitianKTheoryOfPoincareCategories, QuadraticFormInvariantsPartII, QuadraticFormInvariants (the third list is empty); one shared object, the exact sequence of a quadratic extension, owned by QuadraticFormInvariants Layer 9 and cited here. A search of `main` and the open heads finds no second statement of it.

Source independence: changed passages only — 2 passages compared (lines 525 and 646) with 1 source (CDHHLMNNS-III-v4, Example 2.3.14), none shared (longest common run 2 words); Lam-2005 not readable; largest share CDHHLMNNS-III-v4; contents not compared (no layer added, removed or reordered).

Research link: Layers 2–5 make explicit the dyadic quadratic L-theory of Dedekind rings of Calmès–Dotto–Harpaz–Hebestreit–Land–Moi–Nardin–Nikolaus–Steimle (2020), Proposition 2.3.9 and Example 2.3.14, with henselian rigidity after Clausen–Mathew–Morrow (2018), Theorem 3.15; rests on the README summary and References and on CDHHLMNNS-III-v4 §2.3.

## Not verifiable

- Lam-2005, VII Theorem 3.5, the source of the cited exact sequence: uncertified (paywalled), cited by locator only; the statement was checked by computation instead (table above).

## Source issues

- **Error** in CDHHLMNNS-III-v4 at Example 2.3.14, p. 47: the source says the kernel of multiplication by ⟨1,3⟩ on W(ℚ₂) is additively generated by 2⟨1⟩ and ⟨1,−2⟩; it should be 2⟨1⟩ and ⟨1,3⟩, since ⟨1,3⟩·⟨1,−2⟩ = 4⟨1⟩ ≠ 0 as (−3,2)₂ = −1; affects nothing.

## For the human reviewers

- **Conditional contracts.** Three declared supplier gaps remain (README lines 630, 632, 660). The fourth, `quadratic-extension-witt-exactness`, is closed here against QuadraticFormInvariants Layer 9, added by this same pull request; the board plan's gap list still names it.
- **Scope.** README §5.5 (untouched) gives the Eisenstein quadratic L-groups as 0, 0, ℤ/2, ℤ/4, differing from CDHHLMNNS-III-v4 Example 2.3.14, p. 47; the corrected values rest on this roadmap's own computation.

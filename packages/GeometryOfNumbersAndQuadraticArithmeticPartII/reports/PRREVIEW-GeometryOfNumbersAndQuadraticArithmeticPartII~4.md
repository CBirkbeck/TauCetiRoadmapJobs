# Review of GeometryOfNumbersAndQuadraticArithmeticPartII (pull request #4811 at 27d4498)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `7d85c93`. I checked the two edited lines (the *Needs:* line of §5.3, and the QuadraticFormInvariants contract that turns `gap:quadratic-extension-witt-exactness` into a citation) against the new QuadraticFormInvariants Layer 9 unit "The exact sequence of a quadratic extension" that the same pull request adds. That unit states the sequence with the same hypotheses (`Invertible (2 : K)`, a nonsquare `a`, a nonzero functional with `s(1) = 0`) and the same kernel and annihilator identifications, and §5.3's ℚ₂ values agree with it. I also checked the §5.3 locator, the build, the dependency check and the pull request's text. The review is accepted with no finding, three small corrections (two of them in untouched text) and one format note on untouched text. The previous review's one finding is repaired: `Suggested.lean` lines 54 and 84–85 now read `[Finite k]` and `[Finite l]`. For the human reviewers: three declared supplier gaps remain, and the §5.5 departure from the source carries over unchanged.

## C01 — The *Needs:* line of §5.3 omits §1.2, whose DVR residue sequence the integral comparison uses

An implementer who follows the line will not see that the integral half of §5.3 rests on Layer 1. The route at line 514 compares "the two symmetric DVR residue sequences" for ℤ₂ and O, namely `0 → Ws(R) → W(K) → Ws(k) → 0`. The exactness of that sequence (the residue is onto, and its kernel is Ws(R)) is stated in §1.2 (line 167). §0.3 only constructs ∂ₚ and its values. §4.3 runs the same argument for ℤ₂, and its *Needs:* line (line 456) lists "the DVR residue diagram of §1.2". The line this change edits (line 525) would read "§§0.3, 1.2, 4.1 and 5.1; …". If the symmetric identity Ws(𝔽₂)→Ws(𝔽₄) is taken from the supplier, as the contract at line 654 says, KTheoryFiniteLocalFields §1.7 would be added too. Layer 1 comes before Layer 5, so no cycle results.

## C02 — The pull request's title and opening paragraph do not cover the gap this roadmap closes

The title ("…supplier gaps of the analytic, explicit and Diophantine number theory roadmaps") and the sentence "This pull request closes 47 of them in analytic, explicit and Diophantine number theory" do not describe the change to this folder. Here the closed gap is the Witt-group exactness sequence for a quadratic field extension (§5.3, consumed from QuadraticFormInvariants Layer 9). The description never names this roadmap among its 27 consumers. Either of two edits would fix it: add "and in the theory of quadratic forms" to that sentence, or add to the consumer bullet "including GeometryOfNumbersAndQuadraticArithmeticPartII §5.3, from QuadraticFormInvariants Layer 9".

## C03 — Untouched text: the README's "From Tau Ceti" contract, line 620, names a Tau Ceti file that does not exist at the pin

The sentence locating `TauCeti.WittRing.scharlauTransfer` and `TauCeti.WittRing.scharlauTransfer_baseChange_mul` "in `Transfer/Witt.lean`" points to a missing file. At the pinned Tau Ceti, `Transfer/Witt` is a directory, and both declarations are in `TauCeti/LinearAlgebra/QuadraticForm/Transfer/Witt/Basic.lean`. The names are right, so the fix is to write `Transfer/Witt/Basic.lean`. This is for a separate pull request.

## N01 — Untouched text: the README cites sources by line numbers of an extraction that only the worker holds

There are 39 such lines, for example "CDHHLMNNS-III-v4 lines 2175–2182" in §5.3 (line 527), "CDHHLMNNS-III-v4 lines 2019–2021" in the Wall-1973 reference (line 669), and the convention stated at line 666. A reader of the arXiv version cannot resolve them. Use the source's own numbering instead: at line 527 that is Example 2.3.14, p. 47. This is for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| Changed contract (line 646) = QuadraticFormInvariants Layer 9 exact sequence; F=ℚ₂, a=−3, s=λ | ℚ₂, E=ℚ₂(√−3) | ker r=(c)={0,c,4u,c+4u}, 4 of 32; image 8; \|W(E)\|=4·16=64, coker 8; ann(c)=⟨2u,c⟩ has 8 | Pass; none |
| Same sequence, finite field | F=𝔽₃, a=−1, E=𝔽₉ | W(𝔽₃)=ℤ/4, ⟨1,1⟩=2u; ker r={0,2u}=2u·W; \|W(𝔽₉)\|=4, coker 2; ann(2u)={0,2u} | Pass; none |
| Same, hypotheses: a square, char 2 | a=1; F=𝔽₂ | a=1: E not a field (excluded); in split F×F, ⟨1,−1⟩=0 and r injective, consistent; char 2: `TauCeti.WittRing` needs `Invertible 2` | Pass; nonsquare is the field condition |
| Same, hypothesis s(1)=0 | trace on ℚ₂(√−3) | Tr_*⟨1⟩=diag(2,−6), signed det 12≡3, not a square ⇒ nonzero; λ_*⟨1⟩=[[0,1],[1,0]]=0 | Pass; hypothesis is needed |
| Generality: README against supplier | char F≠2 against `Invertible (2 : K)` | For a field the two are equivalent; nonzero s with s(1)=0 is c·s₀ in both texts | Pass; none |
| §5.3 kernel and cokernel of θ′ (changed *Needs:* line) | ℚ₂→E; Ws(ℤ₂)→Ws(O) | c·v=⟨⟨−3,2⟩⟩, (−3,2)₂=−1 ⇒ 4u, so v∉ann(c); 2u·c=⟨⟨−1,−3⟩⟩=0; integral: 16 → image 4, kernel 4 | Pass; C01 for the *Needs:* line |
| §5.3 Check: transfer of ⟨s⟩ | λ and −λ | Gram λ(s·zw): diag(1,−3)=c+2u since ⟨−3,−3⟩≅⟨1,1⟩; −λ gives 6u+c; difference 4u≠0 | Pass; none |
| Previous R01: `[Finite]` binders | `Suggested.lean` lines 54, 84–85 | `[Field k] [Finite k] [CharP k 2]`; `[Field l] [Finite l]`; elaborates | Repaired; none |
| Source issue, Example 2.3.14 | ann(⟨1,3⟩) in W(ℚ₂) | source generators 2⟨1⟩, ⟨1,−2⟩; ⟨1,3⟩⟨1,−2⟩=4⟨1⟩≠0 | Recorded under Source issues |

- Downstream use: §5.3 kernel/cokernel of θ′, 4 clauses: ℚ₂ with 2 invertible → Mathlib `Padic`, `invertibleTwo`; nonsquare −3 and its ideal/annihilator → §§4.1, 5.1; restriction/transfer on Witt rings → `TauCeti.WittRing.baseChange`, `TauCeti.WittRing.scharlauTransfer`; exactness → QuadraticFormInvariants Layer 9, "The exact sequence of a quadratic extension".
- Source locators checked against the text: 1 in changed or affected text (CDHHLMNNS-III-v4 Example 2.3.14, printed p. 47, lines 2166–2182, supporting §5.3's kernel; its cokernel generators are corrected by the README, as the overview says). Of the seeded sample, only §5.3 falls in the changed text. The other fourteen targets lie in untouched, unaffected text and were not rechecked.
- Library declarations opened at the pin: `TauCeti.WittRing.scharlauTransfer` (`Transfer/Witt/Basic.lean`, def at line 147), `TauCeti.WittRing.scharlauTransfer_baseChange_mul` (same file, line 186), `Transfer/QuadraticExtension.lean`, which has trace-form diagonalisations and no exactness theorem. Tau Ceti does not state the sequence, so the citation duplicates nothing.
- Cross-roadmap citations resolved: QuadraticFormInvariants Layer 9 unit at this head (heading line 2697, inside Layer 9, which starts at line 2349, before its Examples at line 2734). The resolver reports nothing unresolved. Gap tokens: three remain (lines 234, 283/292, 630, 632, 660), each with its slug in the board plan; the plan and the earlier acceptance still list `quadratic-extension-witt-exactness`, which this change closes.
- Dependency check: `depcheck: 48 roadmaps, 182 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration (`lake env lean` on `Suggested.lean`): `sorry` the only warning, at lines 53, 83, 111, 124. No declaration is changed by the diff.
- Automatic checks: the worker's run passed every check. My rerun has every counter 0 except the check for changes outside the roadmap folder. The diff outside this folder, excluding the folders the pull request owns: empty.
- Overlap check: read HermitianKTheoryOfPoincareCategories (open heads and main), QuadraticFormInvariantsPartII, QuadraticFormInvariants (main); third list empty. One shared object is the quadratic-extension exact sequence, owned by QuadraticFormInvariants Layer 9 and cited here. A search of main and every open head finds no second statement of it.

Source independence: changed passages only — 2 passages compared (lines 525 and 646) with 1 source (CDHHLMNNS-III-v4 lines 2175–2182), none shared (longest common run "quadratic extension", 2 words); Lam-2005 not readable; largest share CDHHLMNNS-III-v4, 52 of 76 source-id mentions; contents not compared again (no layer added, removed or reordered).

Research link: Layers 2–5 make explicit the dyadic quadratic L-theory of Dedekind rings computed by Calmès–Dotto–Harpaz–Hebestreit–Land–Moi–Nardin–Nikolaus–Steimle (2020), Proposition 2.3.9 and Example 2.3.14, with henselian rigidity after Clausen–Mathew–Morrow (2018), Theorem 3.15; this rests on the README summary and References and on CDHHLMNNS-III-v4 §2.3.

## Not verifiable

- Lam-2005, VII Theorem 3.5, the source of the newly cited exact sequence: settled as uncertified (paywalled), cited by locator only; the statement was instead checked by computation (table above).

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review (a change elsewhere would escape every folder's review) flagged, in my own rerun made without the pull request's list of its own folders, the 44 files of the other roadmap folders this pull request also changes; every one of them lies in a folder the pull request owns, each with a review of its own, so nothing escapes review.

## Source issues

- **Error** in CDHHLMNNS-III-v4 at Example 2.3.14, p. 47: the source says the kernel of multiplication by ⟨1,3⟩ on W(ℚ₂) is generated by 2⟨1⟩ and ⟨1,−2⟩; it should be 2⟨1⟩ and ⟨1,3⟩, since ⟨1,3⟩·⟨1,−2⟩ = 4⟨1⟩ ≠ 0 as (−3,2)₂ = −1; affects nothing (the stated type ℤ/4⊕ℤ/2 is right).

## For the human reviewers

- **Conditional contracts.** Three declared supplier gaps remain (README lines 630, 632, 660). The fourth, `quadratic-extension-witt-exactness`, is closed here against QuadraticFormInvariants Layer 9, which this same pull request adds; the board plan's gap list still names it.
- **Scope.** README §5.5 (untouched) gives the Eisenstein quadratic L-groups as 0, 0, ℤ/2, ℤ/4, differing from CDHHLMNNS-III-v4 Example 2.3.14, p. 47 (ℤ/2, 0, ℤ/2, ℤ/4⊕ℤ/2); the corrected values rest on this roadmap's own computation.

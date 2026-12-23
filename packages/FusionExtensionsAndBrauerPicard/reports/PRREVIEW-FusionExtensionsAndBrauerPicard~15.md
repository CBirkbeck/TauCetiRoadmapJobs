# Review of FusionExtensionsAndBrauerPicard (pull request #6860 at 84c8bbc)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 138 lines changed since `b6fbffa`. The one finding of the previous review is repaired: 1.6 now takes the normality of the image of ∂ from the equivariance law of 0.5, and the new symmetric witness `C(ℤ/3,q=1)` was recomputed and holds. All renumbered [DN] locators were read at their places in arXiv v1 and agree. There is one small correction (the description) and one format note, neither blocking; nothing is left for a human to decide.

## C01 — The description names a supplier head that has moved, and does not say that the rebase on #6631 touches a line both change

"`BraidedFusionAndModularData` §§5.1, 5.4–5.5 in #6845 (head `6603bb812e14…`)": that pull request's head is now `99b4b78`. §§5.1, 5.4 and 5.5 exist there and state what 1.4–1.6 use, so only the hash is out of date; "#6845, latest observed head `99b4b78`" would be right.

The description says #6631 merges first. Since the previous review its head (`8400cfa`, as the description gives it) conflicts with this one in this README: both rewrite the needs line of 1.1 (#6631 changes "TensorMoritaAndCentres Layer 3" to "§§3.1–3.3", this change "Layer 0" to "§§0.1–0.2"), and #6631 also edits 0.1, 0.3 and the TensorMoritaAndCentres contract. One sentence would tell a reader: "after #6631 merges, this branch is rebased on it, keeping both edits of the needs line of 1.1".

## N01 — The Checks paragraph of 1.4 now speaks about the Lean file

The last sentence of the Checks of 1.4 (lines 291–294, "The four basic API signatures in `Suggested.lean` are sanity checks …") is a remark on the Lean file, not a test of the definition. It would read better as ordinary prose after the Checks paragraph.

## Previous findings

- R01 — repaired: "use its normality, which follows from the equivariance law `∂(_g M)=g∂_M g⁻¹` of §0.5"; the Peiffer identity is now said to identify the action of a boundary with conjugation in Pic(C).
- C01 — repaired: all six source lines cite numbered items of arXiv v1 (for example "Theorem 4.1 with equations (37)–(44), and (46)–(48)"); sections are §§3.1–3.3 and 4.1–4.4; the docstring cites Definition 2.1.
- C02 — repaired: 1.3 needs "§§0.1–0.2"; 1.1 and 2.1 need "§§0.1–0.2"; 3.3 needs "§§1.1–1.2, 2.1–2.2, 3.1–3.2".
- C03 — repaired: the four theorems are marked as sanity checks in their docstrings, in the module docstring and in 1.4.
- C04 — repaired: the module docstring names the comparisons of 1.3, 1.4 and 1.5 and the carriers each lacks.
- C05 — repaired: "*The Brauer group of a braided monoidal category*", with its DOI.
- C06 — partly repaired: the description names FiniteTensorAndExactModuleCategories, the order against #6862 and the present head of #6631; the head it gives for #6845 has moved (C01).
- N01 — repaired: "`(∂_M)·N≃M⊠_C N⊠_C M⁻¹`, where `(∂_M)·N` is N twisted by ∂_M".
- N02 — repaired: the supplier contracts carry no pull-request number and no commit hash.
- N03 — repaired: "(`TrivializableOn` in `Suggested.lean`)" in 1.4.
- N04 — repaired: the Check of 1.6 gives the witness `C(ℤ/3,q=1)` with its [DN] locators.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.6 normality of image ∂ from equivariance | `S₃`, `T=⟨(12)⟩`, trivial action; `T=A₃`, conjugation; [DN] (33), Remark 3.9 | trivial action: `∂(ᵍc)=(12)`, `g(12)g⁻¹=(13)` for `g=(23)`, law fails, image not normal; `A₃`: law holds, image normal | the law of 0.5 gives normality | none |
| 1.6 Check, `C(ℤ/3,q=1)` | [DN] Example 5.16(ii), Corollary 5.14, Example 2.2 | `f(χ)=c`: `⟨χ,f(χ)⟩=ω^c=1` forces `c=0`, so `P(A,1)` has order 1; `O(ℤ/3,1)=Aut(ℤ/3)` has order 2 | ∂ not surjective; category is symmetric, not factorizable | none |
| 1.6 Check, control with nondegenerate q | `C(ℤ/3,ω^{x²})`, [DN] Example 5.16(i) | `P(A,q)≅O(A,q)={±1}`, order 2 on both sides | isomorphism holds when factorizable | none |
| 1.6 Check, `Vec_k` | trivial group A | `Pic`, `Aut_br` and kernel of order 1; symmetric and `C'=Vec` | "symmetric and factorizable" is right | none |
| 1.5 Peiffer law in the new notation | [DN] (34), proof of Theorem 3.10 | source: `M⊠N≃(∂_M N)⊠M`; README: `(∂_M)·N≃M⊠N⊠M⁻¹`; same law after multiplying by `M⁻¹` | agree | none |
| 0.5 equivariance, cited by 1.6 | [DN] (36) | `α±_(gM)≅α±_M∘g⁻¹`, hence `∂_(gM)≅g∂_M g⁻¹` | agree | none |
| Narrowed needs of 1.1, 2.1, 3.3 | README at the merge base | Layer 0 there is 0.1–0.3; 1.1 and 2.1 use no Picard group of 0.3; Layers 1–3 there are exactly 1.1–1.2, 2.1–2.2, 3.1–3.2 | no result lost | none |

The rows of the previous review for untouched statements stand as in that review, of `b6fbffa`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 | TensorMoritaAndCentres §§0.1–0.2, 1.1–1.2, 2.1–2.2 | yes, on main | yes | unchanged needs line |
| 0.4 | TensorMoritaAndCentres §1.3 | at the open revision the description names, head `8400cfa` | yes | α⁺, α⁻ for nonzero exact M, right action, constraints; criterion left to the consumer |
| 0.4 | FiniteTensorAndExactModuleCategories §§1.1–1.2, 2.1–2.2, 3.2 | yes, on main | yes | |
| 1.1 | TensorMoritaAndCentres Layer 3 | yes, on main | yes | untouched part of the line |
| 1.3 | TensorMoritaAndCentres §§2.2, 3.1–3.3 | yes, on main | yes | |
| 1.3 | FiniteTensorAndExactModuleCategories §§0.5, 3.1–3.2 | yes, on main | yes | |
| 1.4 | BraidedFusionAndModularData §§5.1, 5.4–5.5 | at the open revision the description names, head `99b4b78` | yes | centralizers, `C⊠C̄→Z(C)` with images C₊, C₋, double centralizer |
| 1.5 | BraidedFusionAndModularData §5.4 | as above | yes | equivalence iff `C'≃Vect_fd(k)` |
| 1.6 | BraidedFusionAndModularData §5.1 | as above | yes | transparent centre as a finite tensor subcategory |
| 1.6 | TensorMoritaAndCentres §2.1 | yes, on main | yes | |

- Source locators checked against the text, each read at its place in [DN] arXiv v1: 28 (Definition 2.1, Example 2.2, (16), (17), (27), Definition 3.5 and the paragraph after it, (28)–(30), Lemma 3.6, Propositions 3.4 and 3.7, Definition 3.8 with (33), Remark 3.9, Theorem 3.10 with (36), Theorem 4.1 with (37)–(44) and (46)–(48), (50)–(54), (56), Theorem 4.3, Lemmas 4.4 and 4.7, Remark 4.5, Corollaries 4.6, 4.8, 4.9, (61), (62), Proposition 4.10, Corollary 5.14, Example 5.16); section numbers §§3.2, 3.3, 4.3, 4.4 agree.
- Seeded sample: 0.4, 1.1, 1.3, 1.4, 1.5, 1.6, 2.1, 3.1, 3.3 fall in the change and were checked (3.1 and 2.2 change notation only: braces to parentheses inside code spans); the other sampled targets are untouched.
- Record: no layer or heading removed since the merge base; Lean code unchanged since `b6fbffa` apart from comments.
- Fingerprints: 17 units recorded editorial were compared with the README on main: their changes are notation in code spans, the needs lines of 1.1, 2.1 and 3.3 (row above), and opening material; no hypothesis or conclusion changes. The key 1.3, which now names a new section, is recorded as strengthened.
- Dependency check: `depcheck: 90 roadmaps, 369 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `0 CYCLE, 6 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED`; the six lines are TensorMoritaAndCentres §1.3 (line 162) and BraidedFusionAndModularData §§5.1, 5.4, 5.5 (lines 284, 320, 352). In a scratch clone with those two READMEs replaced by the heads of #6631 and #6845 the same check gives `0 UNRESOLVED … 0 errors`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FusionExtensionsAndBrauerPicard/Suggested.lean` gives four `sorry` warnings and nothing else. The five elaborated types carry their category, monoidal and `Monoidal` binders; only universe names differ from the `variable` line.
- Filed text: none found.

Overlap check: read BrauerPicardHomotopyAndExtensionClassification (#6817), ConcreteFusionCategories (main and #6862), TensorMoritaAndCentres (main and #6631); nothing newly shared by this change: the α-induction functors stay with TensorMoritaAndCentres §1.3, the finite centralizers with BraidedFusionAndModularData Layer 5, and the finite Picard crossed module here; #6862 is stacked on this pull request and #6631 merges before it, both as the description says (C01).

Source independence: changed passages only; 6 passages (the normality sentences and the witness Check of 1.6, the twist sentence of 1.5, the opening of 1.3, the [DN] and [OZ] reference notes, the docstrings of `Suggested.lean`) compared with 1 source (DN), none shared beyond formulas; largest share DN, 6 of the 7 source lines of the changed sections; contents not compared (no layer added, removed or reordered).

Research link: The new sections are Theorems 3.10, 4.1, 4.3 and Corollaries 4.6, 4.9 of Davydov–Nikshych (2013), which extend the Etingof–Nikshych–Ostrik (2010) comparison `BrPic(C)≅Aut_br(Z(C))` to finite tensor categories; rests on the README's sources and the DN text read.

Scope: mainstream mathematics — the added targets are stated in Davydov–Nikshych, Algebra & Number Theory 7 (2013), 1365–1403, and the Azumaya criterion in Van Oystaeyen–Zhang, Journal of Algebra 202 (1998), 96–128; both venues verified from their Crossref records. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [OZ] Theorem 3.1: the article was not read; the README now says that it cites [DN]'s report of the criterion and makes its proof a target of 0.4.
- The numbering of the published version of [DN]: only arXiv v1 was read, which is the version the README cites.
- The text of BraidedFusionAndModularData §§5.1, 5.4–5.5 at the head `6603bb8` the description names: read only at the present head `99b4b78`.

Automatic checks set aside as false positives: the section check (its six unresolved citations are of TensorMoritaAndCentres §1.3 and BraidedFusionAndModularData §§5.1, 5.4, 5.5, which main does not have yet and which the open revisions #6631 and #6845 define; the description names both as suppliers that merge first, each section was read at those heads and states what is used, and with those two READMEs in place the check reports no unresolved citation, no cycle and no held need).

## Source issues

- **Gap** in DN at the proof of Theorem 4.1, printed pp. 16–17: the source says the module category of the forgotten algebra is exact over the larger dual category and hence over C; it should be given a separate argument, since exactness does not pass to a tensor subcategory in general; affects the proof.
- **Misprint** in DN at the bibliography, entry [OZ], printed p. 31: the source says the title ends in "braided tensor category"; it should be "The Brauer group of a braided monoidal category"; affects nothing.
- **Misprint** in DN at equations (11) and (71), printed pp. 5 and 25: the source says σ is the product of q(x+y), q(a) and q(b); it should be q(x+y) divided by q(x)q(y); affects nothing.
- **Misprint** in DN at the proof of Theorem 4.3, printed p. 18: the source says Ψ goes from BrPic(C) to the braided autoequivalences of the centre; it should be the reverse direction, as in (46); affects nothing.
- **Misprint** in DN at the opening of Section 3, printed p. 10: the source says a heading with the word "subsection" run into its title and no number; it should be a numbered subsection, which would shift §§3.1–3.3 by one; affects nothing.
- **Misprint** in DN at Example 5.16(ii), printed p. 29: the source says the set consists of maps φ with a condition on f(φ); it should name the homomorphism f, with φ ranging over the dual group; affects nothing.

## For the human reviewers

- none

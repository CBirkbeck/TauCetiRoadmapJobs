# Review of BicategoriesOfRelations (pull request #3574 at 1899e41)

**Verdict:** accepted

**Summary.** Accepted: the one line changed since the previous review pins the Fong–Spivak reference to `arXiv:1909.00069v1`, which is the version whose item numbers the README cites, and it changes no statement. There is no finding; one small correction (a line count in the pull request description) and no format note, neither blocking. Carboni–Walters still could not be read, so its item numbers and the comparison of wording and arrangement with it remain for the human reviewers.

## C01 — The description gives the README's length as 1142 lines; it is 1162

Under "Known weaknesses" the description says "The README is 1142 lines, above the 600 to 1000 line guideline." The README at this head has 1162 lines (it had 1142 two heads ago, before the Carboni–Walters item numbers were added). Writing 1162 makes the sentence true; nothing else in the description is contradicted by this head.

## Previous findings

- none: the previous report (of `58545a2`) had no finding. Its one other remark, at this head:
- N01 — repaired: the reference entry reads "[arXiv:1909.00069v1](https://arxiv.org/abs/1909.00069v1)"; link text and target both carry the version, and no other mention of the preprint occurs in the README or in `Suggested.lean`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.2, the graph of a morphism is a left adjoint (cited to FSp Lemma 5.3 in the changed entry) | `Set`, `f : {0,1} → {*}` | graph `{(0,*),(1,*)}`, co-graph its reverse; graph ≫ co-graph = all of `2×2 ⊇ Δ`; co-graph ≫ graph = `{(*,*)} ⊆ Δ`; reversed order fails: `2×2 ⊄ Δ` | true, direction as stated | none |
| The five item numbers of the changed entry, against version 1 | FSp Lemma 5.3, Proposition 5.5, Corollary 5.6, Lemma 7.1, Proposition 8.3 | each found under that number in the text headed `arXiv:1909.00069v1 [math.CT] 30 Aug 2019`, with the content the entry names | supported | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `58545a2`.

- Source locators checked against the text: 5 (FSp19 line 663 Lemma 5.3; line 669 Proposition 5.5; line 680 Corollary 5.6; line 1021 Lemma 7.1; line 1172 Proposition 8.3); version stamp at FSp19 line 5. The seeded sample falls in no changed passage.
- Library declarations: none touched by the change; no Lean statement changed.
- Cross-roadmap citations: the README names no supplier roadmap; no section number or heading changed, so the citations of this roadmap by DoubleCategoriesOfRelations and LogicFibrations resolve as before. No open pull request changes this roadmap or drops an id it cites.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 51 roadmaps, 227 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with 20 `sorry` warnings and nothing else, as the description says.
- Pull request text against this head: the description already names `arXiv:1909.00069v1`; "20 `sorry`", the three headlines not stated and the ownership of 4.1 and 4.4 agree with the head; the line count does not (C01).
- Overlap check: read DoubleCategoriesOfRelations, LogicFibrations, DoubleCategoricalQuantification, CartesianDoubleCategories, Equipments, MatesDoubleCategories, GeometricRepresentationCategories (scopes as in the previous review; the change touches no owned object); Beck–Chevalley for `Subobject.exists`, `Regular (Type u)`, the bicategory `Rel(E)`, the involution and the modular law: owner this roadmap.
- Source independence: changed passages only; 1 passage compared with 1 source (Fong–Spivak), none shared (the change is a version suffix); largest share CW, 15 of 17 reference lines; contents of CW not readable, so wording and arrangement were not compared with it; the change adds, removes or reorders no layer.
- Research link: the headline is the Carboni–Walters (1987) characterisation of relations in a regular category, with the allegory laws of Freyd–Scedrov (1990); it is the prerequisite of the double categories of relations of DoubleCategoriesOfRelations (its source La22). Rests on the README and that roadmap's README.

## Not verifiable

- [CW] Carboni–Walters 1987: the DOI resolves only to a paywalled page; its item numbers (Definitions 1.1, 1.2, 1.5, Remarks 1.3, 2.2, 2.9(ii), Examples 1.4(i), 2.3(i), Theorems 1.6, 2.4, 3.5, Lemmas 2.5, 3.3, Corollary 2.6) were not checked against the text; unchanged at this head.
- [FS] Freyd–Scedrov 1990, Chapter 2: no legal copy found; unchanged at this head.

## Source issues

- **Misprint** in FSp19 at the proof of Lemma 7.1, printed page 24: the source says the co-graph of `f : r → s` is the pair of `f` with the identity of `s`; it should be the identity of `r`, as in Lemma 5.3; affects nothing.
- **Misprint** in FSp19 at Proposition 8.8, printed page 29: the source says the displayed composite is the join of `f` and `g` in a meet-semilattice; it should be the meet, as its proof shows; affects nothing.

## For the human reviewers

- Not tested: Carboni–Walters, the source of 15 of 17 reference lines, could not be read; wording and arrangement were not compared with it. The README's reference entry assigns §1 to Layer 1, §2 to Layers 2–3, §3 to Layer 5.
- Licence: [CW] is behind a publisher paywall and [FS] is a book with no open copy; both are cited by locator only.
- Licence: the pull request description says the [CW] item numbers "were read by the model from an OCR text of a scanned copy, not from the publisher's version"; the origin of that copy is not stated.

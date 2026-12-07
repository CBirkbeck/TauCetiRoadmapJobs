# Review of BicategoriesOfRelations (pull request #3574 at 58545a2)

**Verdict:** accepted

**Summary.** Accepted: the 113 lines changed since the previous review answer its small correction, its three format notes and its question, and they introduce no false or unsupported statement. The five new Fong–Spivak locators were read at the text and support what they are cited for; the reworded uniqueness statement of 1.4 and the reworded Check of 5.2 were recomputed and hold. There is one format note, not blocking. Carboni–Walters still could not be read, so its new item numbers (three of them confirmed indirectly) and the comparison of wording and arrangement with it are left to the human reviewers.

## N01 — The Fong–Spivak reference gives no arXiv version

The item numbers cited (Lemma 5.3, Proposition 5.5, Corollary 5.6, Lemma 7.1, Proposition 8.3) are those of version 1, which is the version I read. Writing `arXiv:1909.00069v1` in the reference entry pins them.

## Previous findings

- none: the previous report (of `a9bcf2c`) had no finding. Its other remarks, at this head:
- C01 — repaired: `nonempty_adjunction_iff` is now proved by the constructor term, and its docstring reads "This is a check of the encoding, not a target".
- N01 — repaired: the module docstring has a paragraph "Supporting statements, not headlines" naming the six theorems.
- N02 — repaired: 1.4 now says "the identity pseudofunctor of `B` preserves the cartesian structure in the sense of 1.1"; the Check of 5.2 says it "is the identity on objects and sends every 1-cell `r` of `Rel(E)` to `r`".
- N03 — repaired: `IsDiscrete` is `IsDiscreteObject` and `RelHom` is `InternalRel`, in the README (2.1) and throughout `Suggested.lean`; neither name occurs in the pinned Mathlib or Tau Ceti.
- Question on [CW] item numbers — answered: every [CW] reference line now names its items, and Layer 4 cites Fong–Spivak for the proofs.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `nonempty_adjunction_iff` (0.2), now proved | elaboration at the pins | no `sorry` warning at its line; 20 warnings in the file, all on other theorems | proved | none |
| 1.4 uniqueness, new wording | general; one-object semilattice; `X = I` | `q_{I,Y} ≅ λ_Y` since `t_I ≅ 𝟙`, so `λ`, `ρ` are projections; `σ ≫ p ≅ q` by naturality and hexagon; semilattice: `φ = ⊤`, every law `⊤ ≅ ⊤` | true | none |
| 5.2 Check, new wording | `r` with jointly monic span `⟨a, b⟩` | `r ↦ ⟨graph a, graph b⟩ ↦ (graph a)° ≫ graph b = r`, an equality since subobjects form a partial order (4.2, fourth API item) | true | none |
| 4.2 adjunction and classification of maps, against FSp | FSp Lemma 5.3, Lemma 7.1 | graph left adjoint to co-graph; a relation is a left adjoint iff it is a graph; `R ≅ LAdj(Rel(R))` identity on objects | supported | none |
| 4.3 `Rel(E)` is a bicategory of relations, against FSp | FSp Corollary 5.6, Proposition 8.3 | `Rel(R)` relational, hence prerelational; prerelational iff bicategory of relations in the sense of [CW] Definition 2.1 | supported | none |
| 5.2 functional completeness of `Rel(E)`, against FSp | FSp Proposition 5.5 with Definition 4.14 at target `I` | `f = f_R ≫ f_L`, `f_L = t`, `f_R = i°`, condition (iii) gives `i ≫ i° ≅ 𝟙`: the tabulation of 5.1 | supported | none |
| `IsDiscreteObject`, `IsBicategoryOfRelations` (renamed) | elaborated type | `{B} [Bicategory B] [IsLocallyThin B] [CartesianBicategory B] → B → Prop`; body unchanged | same statement | none |
| `InternalRel.isMap_iff_exists_graph` and the eight other `InternalRel` declarations (renamed) | elaborated types | binders `[Category E] [Regular E]`; statements identical to the earlier ones up to the name | same statements | none |

The rows for the untouched statements stand as in the previous review, of `a9bcf2c`.

- Source locators checked against the text: 5 (FSp19 line 663 Lemma 5.3; line 669 Proposition 5.5; line 680 Corollary 5.6; line 1021 Lemma 7.1; line 1172 Proposition 8.3). Three [CW] numbers are confirmed by FSp19's own citations of that paper: Definition 2.1 (line 1109), Definition 3.1 (line 1187), Corollary 3.4(i) (line 1192). The remaining [CW] item numbers are not checkable.
- Library searched at the pins for `InternalRel` and `IsDiscreteObject`: no occurrence in Mathlib or Tau Ceti; no other roadmap, open or on main, declares either name in its `Suggested.lean`.
- Cross-roadmap citations: the README names no supplier roadmap; no section number changed, so the citations of 0.1–5.1 by DoubleCategoriesOfRelations and of 4.1, 4.4 by LogicFibrations still resolve.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 50 roadmaps, 218 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with 20 `sorry` warnings and nothing else; single `import Mathlib`, no `set_option`, no sorried data.
- Pull request text against this head: "20 `sorry`", the Fong–Spivak source, the three headlines not stated and the ownership of 4.1 and 4.4 all agree with the head; nothing to correct.
- Overlap check: read DoubleCategoriesOfRelations, LogicFibrations, DoubleCategoricalQuantification, CartesianDoubleCategories, Equipments, MatesDoubleCategories, GeometricRepresentationCategories (scopes as in the previous review; the change touches no owned object); Beck–Chevalley for `Subobject.exists`, `Regular (Type u)`, the bicategory `Rel(E)`, the involution and the modular law: owner this roadmap.
- Source independence: changed passages only; 6 passages compared with 1 source (Fong–Spivak), none shared; largest share CW, 15 of 17 reference lines; contents of CW not readable, so wording and arrangement were not compared with it; the change adds, removes or reorders no layer.
- Research link: the headline is the Carboni–Walters (1987) characterisation of relations in a regular category, with the allegory laws of Freyd–Scedrov (1990); it is the prerequisite of the double categories of relations of DoubleCategoriesOfRelations (its source La22). Rests on the README and that roadmap's README.

## Not verifiable

- [CW] Carboni–Walters 1987: the DOI resolves only to a paywalled page; the item numbers added at this head (Definitions 1.1, 1.2, 1.5, Remarks 1.3, 2.2, 2.9(ii), Examples 1.4(i), 2.3(i), Theorems 1.6, 2.4, 3.5, Lemmas 2.5, 3.3, Corollary 2.6) were not checked against the text.
- [FS] Freyd–Scedrov 1990, Chapter 2: no legal copy found; unchanged at this head.

Automatic checks set aside as false positives: the lead that 32 declarations lost a section binder (every elaborated type shows its instance binders; the comparison is between the source spelling `[Bicategory.{w, v} B]` and the printed one).

## Source issues

- **Misprint** in FSp19 at the proof of Lemma 7.1, printed page 24: the source says the co-graph of `f : r → s` is the pair of `f` with the identity of `s`; it should be the identity of `r`, as in Lemma 5.3; affects nothing.
- **Misprint** in FSp19 at Proposition 8.8, printed page 29: the source says the displayed composite is the join of `f` and `g` in a meet-semilattice; it should be the meet, as its proof shows; affects nothing.

## For the human reviewers

- Not tested: Carboni–Walters, the source of 15 of 17 reference lines, could not be read; wording and arrangement were not compared with it. The README's reference entry assigns §1 to Layer 1, §2 to Layers 2–3, §3 to Layer 5.
- Licence: [CW] is behind a publisher paywall and [FS] is a book with no open copy; both are cited by locator only.
- Licence: the pull request description says the [CW] item numbers "were read by the model from an OCR text of a scanned copy, not from the publisher's version"; the origin of that copy is not stated.

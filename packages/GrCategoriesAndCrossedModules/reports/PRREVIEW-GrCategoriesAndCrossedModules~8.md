# Review of GrCategoriesAndCrossedModules (pull request #6630 at 1f8c39e)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review is repaired (the Brown–Spencer equivalence is now stated in `Suggested.lean` on `TauCeti.CrossedModuleCat` and `Grp Cat`), and the changed passages, including the new comparison of EGNO's 2-category conventions with Mathlib's `Bicategory`, check out against the source and the library at the pin. There are three small corrections and one format note, none blocking; one point (the unread Brown–Spencer paper) is left for the human reviewers.

## C01 — `brownSpencer` asserts only that some equivalence exists, while §2.2 specifies which one.

§2.2 (line 247) says "Construct `brownSpencer`, the equivalence between `TauCeti.CrossedModuleCat` and `Grp Cat`" and fixes it: object group, kernel of the source map, boundary the restricted target, action by conjugation with identity arrows. The Lean theorem concludes `Nonempty (TauCeti.CrossedModuleCat.{u} ≌ Grp Cat.{u, u})`, which any equivalence of the two categories satisfies, so a reader who matches the name to the prose expects more than the statement gives. The statement is true and is not provable in one tactic (`infer_instance`, `simp`, `exact?` all fail), so it stands as a headline.

The smallest repair is in naming or wording: call the theorem `nonempty_crossedModuleCat_equiv_grp_cat` (or similar) and say in §2.2 that the Lean statement records existence while the construction above specifies the functor; or keep the name and add that sentence.

## C02 — The paragraph "Comparison with source 2-categories" in the Conventions is used by no layer.

The paragraph (lines 49–67) translates EGNO Definitions 2.12.1–2.12.2 into Mathlib's `Bicategory` and `Bicategory.Strict`, and its translations are right (see the table below). But no section of Layers 0–2 mentions a bicategory or a 2-category, and the paragraph ends by saying the strictification and crossed-module equivalences "keep their separate targets", so a reader cannot tell which statement of the roadmap these conventions govern. Its sentence "the source five strict axioms are compared with both the Hom-category laws and the strict coherence data" reads as a task without a section that owns it.

If the intended use is the 2-categorical form of the classification (Baez–Lauda, arXiv v3 Theorem 43 is an equivalence of 2-categories, and §1.3 asks to "include the functor and transformation classification of §1.2"), one sentence saying so, with §1.3 named, would be enough; otherwise say that the paragraph is a reading aid for the source and states no target.

## C03 — The pull request's description leaves out a supplier and the Lean declarations of this folder.

The description's bullet for this roadmap lists what it supplies, and its last paragraph says "all Lean code are preserved", but nowhere does it say that the folder's `Suggested.lean` states one definition and four theorems (among them `brownSpencer` and `groupObject_isGroupoid`, added after the description's summary was written), nor that the roadmap consumes CohomologyOfGroups §6.1 beside DiagrammaticCoherence §0.4. "Sources include EGNO §§2.8/2.11" is also short of the head, whose references give §§2.11–2.12. Text that would be right: "GrCategoriesAndCrossedModules consumes DiagrammaticCoherence §0.4 and CohomologyOfGroups §6.1; its `Suggested.lean` states `IsGrCategory`, the equivalence criterion, the monoidal quotient groupoid, the groupoid property of group objects in `Cat` and the Brown–Spencer equivalence; EGNO §§2.8, 2.11–2.12".

## N01 — `groupObject_isGroupoid` is stated for `Cat.{u, u}` while §2.2 says "every internal group in Cat".

The statement with `Grp Cat.{v, u}` elaborates as well (probed); the wider universes cost nothing. The restriction to `Cat.{u, u}` is needed only in `brownSpencer`.

## Previous findings

- R01 — repaired: "theorem brownSpencer : Nonempty (TauCeti.CrossedModuleCat.{u} ≌ Grp Cat.{u, u})"; docstring now says "Brown–Spencer §2.2 is stated on the native bundled crossed-module category"; the contract lists `TauCeti.CrossedModuleCat`, `ker`, `coker`. The form of the statement: C01.
- C01 — repaired: "Proposition 2.11.3 supplies closure under tensor and duals, and its proof supplies the evaluation-to-two-sided-inverse direction. The converse … is a target here".
- C02 — repaired: `exists_monoidal` now requires unit coordinate 1, `label (α_ X Y Z).hom = 1`, `label (λ_ X).hom = 1 ∧ label (ρ_ X).hom = 1`; §2.1 states it and adds the C₂ negative control.
- C03 — repaired: "First prove `groupObject_isGroupoid`: every internal group in Cat has an underlying groupoid, so no restricted full subcategory is needed."
- C04 — repaired: "For arbitrary Gr-categories, `isEquivalence_of_bijective` states that a strong monoidal functor bijective on object classes and on endomorphisms of the unit is an equivalence."
- C05 — repaired: "For abelian H,G and trivial action, compare with the additive two-term complex d:A→B … reuse that abelian model and its component map"; the contract names the file and its lemmas.
- C06 — partly repaired: the three sentences quoted then are gone; the description still omits CohomologyOfGroups §6.1 and the folder's Lean declarations (C03 above).
- N01 — repaired: no `letI` in the statement; the three names are in the README (Conventions, §1.2, §2.1); the attribution line is gone from the docstring.
- N02 — repaired: "existing" no longer occurs in the README.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: horizontal composite | α:f→g, β:h→i, f,g:A→B, h,i:B→C | `f ◁ β ≫ α ▷ i`: f≫h→f≫i→g≫i = h∘f⇒i∘g; other side f≫h→g≫h→g≫i; equal by `whisker_exchange` | matches EGNO Def 2.12.1(3) | none |
| Conventions: associator direction | f,g,h composable | native (f≫g)≫h→f≫(g≫h) = h∘(g∘f)→(h∘g)∘f; EGNO α_{f,g,h}: h∘(g∘f)⇒(h∘g)∘f | same direction | none |
| Conventions: unitors | f:A→B | native λ: 𝟙_A≫f→f = f∘id_A→f (EGNO λ_f); native ρ: f≫𝟙_B→f = id_B∘f→f (EGNO ρ_f) | true | none |
| Conventions: "five strict axioms", `StrictBicategory.category` | EGNO Def 2.12.1; Mathlib `Bicategory/Strict/Basic.lean` | axioms (1)–(5) in source; instance built from `id_comp`, `comp_id`, `assoc` of `Bicategory.Strict`; three `eqToIso` fields | true | C02 (use) |
| 0.1 attribution of Prop 2.11.3 | EGNO p. 44 (as read for the previous review) | closure under tensor and duals; proof gives ev/coev ⇒ two-sided inverse only | README now says exactly this | none |
| 1.2 `isEquivalence_of_bijective` sentence | elaborated type | both `Groupoid` instances, both `IsGrCategory`, `F.Monoidal`, bijective `Skeleton.monoidHom F`, bijective on `𝟙_ C ⟶ 𝟙_ C` | README sentence = Lean hypotheses | none |
| 2.1 `exists_monoidal` | ∂ trivial, T=H=C₂, α=ghk; strict structure | α(1,1,1)=1 ≠ label 1 (identity, 0 additively): excluded; strict structure: unit 1, tensor h(g·k), all coherence labels 1 | true; wrong class excluded | none |
| 2.1 Check, C₂ cocycle | additive coordinates | object tensor g+g′, arrow tensor a+b (action trivial) as in §2.1; associator label 1 at (1,1,1) | true | none |
| 2.1 abelian comparison | Tau Ceti `TwoTermComplex/Monoidal.lean` | `label_tensorHom`: label f + label g; associator, unitor labels 0; `symmetricCategory`, `picardGroupoid`, `pi0MulEquiv` to `Multiplicative (B ⧸ d.range)` | as README says | none |
| 2.2 `groupObject_isGroupoid` | f:x→y, g=id_x·f⁻¹·id_y | s(g)=x·x⁻¹·y=y, t(g)=x·y⁻¹·y=x; g∘f=(id_x∘id_x)(f⁻¹∘id_{x⁻¹})(id_y∘f)=id_x; f∘g=(f∘id_x)(id_{y⁻¹}∘f⁻¹)(id_y∘id_y)=id_y | true; `infer_instance`, `simp`, `exact?` fail | N01 |
| 2.2 `brownSpencer` | reverse construction on the groupoid of §2.1 | ker(source)={(h,1)}, target ∂h, conjugation by (1,g) gives g·h; round trips are isomorphisms; one-tactic probes fail | true, existence only | C01 |

The rows of the previous review for untouched statements stand as in that review, of `2b5b6de`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 2.2 | CohomologyOfGroups §6.1 | yes, on main ("6.1 Normalized cochains and the extension filtration") | yes: normalized cochains inside the inhomogeneous complex | unchanged use |
| 1.3 (needs of the changed §1.2 criterion) | DiagrammaticCoherence §0.4 | yes, at this head ("0.4 Strictification of an arbitrary monoidal category") | yes | added by this pull request |
| Scope, contracts | SchemeAndStackFoundations §1.24 | yes, on main | related scope only | not a need |

- Source locators checked against the text: 2 new (EGNO Definitions 2.12.1 and 2.12.2, printed pp. 45–46; EGNO line 2659–2723); Proposition 2.11.3 as cited in the reworded sentence.
- Library declarations opened at the pin: Mathlib `CategoryTheory/Bicategory/Basic.lean` (`Bicategory extends CategoryStruct`, `whisker_exchange`), `Bicategory/Strict/Basic.lean` (`Bicategory.Strict`, `StrictBicategory.category`), `CategoryTheory/Groupoid.lean` (`IsGroupoid`); Tau Ceti `Algebra/Category/CrossedModuleCat/Basic.lean` (`CrossedModuleCat`, `Category` instance, `ker` to `CommGrpCat`, `coker` to `GrpCat`), `CategoryTheory/Groupoid/ActionCategory/TwoTermComplex/Monoidal.lean` (the five lemmas and instances the contract names).
- Cross-roadmap citations resolved: 3 (table above); consumers at open heads: CrossedModuleHomotopyStateSums cites §2.1, HigherGroupoidClassifyingSpaces and MonoidGradedMonoidalCategories name this roadmap as a boundary only.
- Dependency check: `depcheck: 39 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (four); the elaborated types of the five declarations were compared with the README; no binder is lost (the two `Groupoid` instances are in the type of `isEquivalence_of_bijective`); no `set_option`, no sorried data.
- Automatic checks: one hit, a theorem concluding `Nonempty` of an equivalence under a name that does not say so; real, minor (C01).
- Changes outside the folder: `TauCetiRoadmap/DiagrammaticCoherence/` only, the pull request's own.
- Step 0: the diff adds no layer; its one new target, `groupObject_isGroupoid`, is the repair the previous review offered and a standard fact about category objects in groups.

Overlap check: read MonoidGradedMonoidalCategories (linear `Vec_S`, a different carrier), CrossedModuleHomotopyStateSums (consumes §2.1), FusionExtensionsAndBrauerPicard and ConcreteFusionCategories (as in the previous review); the monoidal quotient groupoid and the Brown–Spencer equivalence are owned here; nothing with two owners.

Source independence: changed passages only; 2 passages compared with 1 source (EGNO §2.11 Proposition 2.11.3, §2.12 Definitions 2.12.1–2.12.2), none shared beyond the formulas for the constraint directions; largest share EGNO; no layer added, removed or reordered, so the arrangement was not compared again. Brown–Spencer could not be read.

Research link: Layer 1 is Sính's classification of Gr-categories as stated in Baez–Lauda (2004), Theorem 43 and Corollary 44, and EGNO (2015), Theorem 2.11.5; Layer 2 is the Brown–Spencer (1976) correspondence, used by the open roadmap CrossedModuleHomotopyStateSums. Rests on the README's sources and the two texts read.

Scope: mainstream mathematics — category theory and algebra. Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Math. Surveys Monogr. 205, 2015 (title pages read); Baez–Lauda, Theory Appl. Categ. 12 (2004) 423–491 (arXiv journal reference); Brown–Spencer, Proc. Kon. Ned. Akad. Wet. 79 (1976) (via Baez–Lauda's bibliography). No source by the pull request's author; rests on Tau Ceti's crossed modules.

## Not verifiable

- Brown–Spencer 1976 (§2.2): paywalled and settled as cited by locator only; the correspondence was checked by computation.
- The journal version of Baez–Lauda: only arXiv v3 was read; the README cites that numbering explicitly.

## Source issues

- **Error** in EGNO at Theorem 2.11.5, p. 44: the source says classes of Gr-categories correspond to triples with ω an orbit in H³(G,A) under Out(G); it should be triples up to f-equivariant pairs of isomorphisms of G and A matching the classes; affects nothing; corrected in print at the authors' list of corrections to the book, entry for p. 44.
- **Gap** in Baez–Lauda (arXiv:math/0307200v3) at §8.3, p. 61, before Theorem 43: the source says naturality of a 2-homomorphism imposes no condition on the 1-cochain; it should add that the two functors then have the same maps on G and on H; affects nothing.
- **Misprint** in Baez–Lauda (arXiv:math/0307200v3) at reference [15], bibliography: the source says the Brown–Spencer title ends with the classifying space of a topological group; it should be the fundamental groupoid of a topological group; affects nothing.

## For the human reviewers

- Brown–Spencer (1976), the only source of §2.2, is paywalled and was not read; its page range is the README's sole locator for it, and §2.2 was checked by computation only.

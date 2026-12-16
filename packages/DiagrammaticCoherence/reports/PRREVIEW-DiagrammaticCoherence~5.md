# Review of DiagrammaticCoherence (pull request #6630 at 1f7347d)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 51 changed lines since `5ef5b07`. The new §0.4 (strictification of an arbitrary monoidal category by the list model), the changed scope sentence and the new reference were checked against Etingof–Gelaki–Nikshych–Ostrik at the three cited locators, against the pinned Mathlib and Tau Ceti, and against the other roadmaps. The mathematics of §0.4 is correct and its locators are right, but one finding blocks: StableHomotopyKTheory §4.23 on `main` already constructs the same word category, with the opposite bracketing, for symmetric monoidal categories, and §0.4 neither cites it nor says how the two relate. There are three small corrections and one format note, none blocking, and one question of placement for the human reviewers.

## R01 (P2) — The list model of §0.4, with its transported braiding, is a second construction of the word strictification that StableHomotopyKTheory §4.23 already owns for symmetric monoidal categories

An implementer who follows both texts builds two strictification categories for the same symmetric monoidal C, with different Hom sets, and nothing says which is the library's or how they compare. StableHomotopyKTheory §4.23 on `main` (`TauCetiRoadmap/StableHomotopyKTheory/README.md`, line 1692) reads: "objects are finite words of objects of C, the tensor is concatenation and the unit the empty word, morphisms between words are those between their evaluated left-parenthesised tensors", with evaluation "a strong symmetric monoidal equivalence onto C". §0.4 (lines 318–324, 338–339) builds the same objects, tensor and unit, with `E(X::s)=X⊗E(s)`, so right-nested with a trailing unit, and then says "Transport braiding and chosen rigid duals when they are given". For a symmetric braiding that transport is exactly the permutative category of §4.23. On the word `[X,Y]` the two evaluations are `X⊗(Y⊗𝟙)` here and the left-parenthesised tensor of X and Y there: isomorphic by a structural map, not equal. The scope paragraph (lines 1363–1366) claims general monoidal strictification for this roadmap and names no other owner.

The smallest change: in §0.4, after the sentence on transporting braiding, say that for a symmetric monoidal C the list model with its transported symmetry is the permutative strictification of StableHomotopyKTheory §4.23, which owns the symmetric case and its use in group completion; state as a target the strict monoidal isomorphism between the two models that is the identity on words and the structural comparison between the right-nested and left-parenthesised evaluations on morphisms, compatible with both evaluation functors; and repeat the ownership in the scope sentence ("the symmetric word model is StableHomotopyKTheory §4.23"). No change to StableHomotopyKTheory is needed.

## C01 — The scope sentence on "the common strictification comparison for the free word models" does not say what is compared, and §2.1 does not use §0.4

The new sentence in "Scope and ownership" (lines 1364–1366) says the list model "is also the common strictification comparison for the free word models". §2.1 (lines 780–783) still asks for its own "strict word model with an explicit strong monoidal equivalence from the parenthesized model" and "this strictification", and its *Needs:* line does not list §0.4. The two categories differ: for the presented category P of a signature, S(P) has lists of objects of P (formal tensor expressions) as objects, while the word model has lists of generators. What is true is that the word model is the full subcategory of S(P) on lists of generating objects, with the same tensor and the same structural maps. Say that in the scope sentence, or drop the clause; if §2.1 is meant to obtain its strictification this way, its *Needs:* line would then list §0.4.

## C02 — The transports promised at the end of §0.4 are not stated as results

Lines 336–339 ask for "the formulas for transport under a strong monoidal functor C→D" and to "transport braiding and chosen rigid duals when they are given", without saying what is proved. The statements are short: a strong monoidal F induces a strict monoidal functor S(F), applying F to each letter, with a monoidal natural isomorphism between `E_D ∘ S(F)` and `F ∘ E_C`, and `S(G∘F)=S(G)∘S(F)` on objects with equal maps on morphisms after that comparison; a braiding on C gives one on S(C) for which E is braided; if C is right (left) rigid so is S(C), with dual of a word the reversed word of duals. Writing these three sentences makes them targets. The *Needs:* line would then also list Mathlib's `BraidedCategory`, `Functor.Braided` and `ExactPairing`, which §0.3 already names.

## C03 — The theorem of §0.4 can be stated against the pinned Mathlib, and `Suggested.lean` neither states it nor mentions it

The module docstring lists, layer by layer, what cannot be stated and why; of Layer 0 it mentions only the twist/pivotal comparison. §0.4 is different: with one definition of strictness (the associator and both unitors are `eqToIso` of an object equality, as §0.4 says) the statement "for every monoidal category C there are a strict monoidal category S of lists and a monoidal functor S ⥤ C that is an equivalence" elaborates against `Mathlib.CategoryTheory.Monoidal.Functor` and `Mathlib.CategoryTheory.EqToHom` alone, with `sorry` the only warning (checked on a scratch file of fifteen lines). The summary does not present §0.4 as one of the roadmap's headline theorems, so this does not block; but another roadmap of this pull request consumes it, and it is the one statement of the roadmap that can be tested now. Either state it, or add a line to the docstring saying that §0.4 is a supporting result kept in the README.

## N01 — The new reference has no key, link or pages, and §0.4 cites it as "[EGNO]"

The other entries of `## References` are cited by author names and carry a link. Either cite §0.4's source as "Etingof–Gelaki–Nikshych–Ostrik" or put "[EGNO]" on the entry; a link to the publisher's page and the printed pages (Definition 2.8.1 and Theorem 2.8.5, p. 36; Remark 2.8.7, p. 39) would bring it in line.

## Previous findings

The previous review of this folder (of an earlier pull request, since merged) had no finding. Its small corrections and format notes concern §1.5, the References and the QuantumGroups row of the scope table, all untouched by this change and unaffected by it; they stand as they were (the warning in §1.5 still does not name the owning target, the surface model with tubes is still unowned, Kauffman, Burde–Zieschang and Lim are still absent from the References, the QuantumGroups Q8 row still says "braided", and §1.5 still speaks of "an LLM" and "an agent"). They are matters for a separate pull request and are not raised again here.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.4: S(C) strict, E : S(C) → C a strong monoidal equivalence | C terminal; C discrete on a monoid M; Vec over ℚ; ℤ/2-graded spaces with the nontrivial 3-cocycle | Terminal: objects ℕ (lengths), all Homs singletons, E essentially surjective and fully faithful. Discrete: Hom(s,t) nonempty iff products agree. Twisted: cocycle absorbed into χ, associator `eqToIso` | True in all four; no hypothesis missing | None |
| §0.4: tensor of morphisms `χ_(s,t).hom ≫ (f⊗g) ≫ χ_(s′,t′).inv` is strictly associative after transport | s, t, u words; f, g, h arbitrary | Both bracketings equal `χ³ ≫ ((f⊗g)⊗h) ≫ (χ³)⁻¹` up to α-naturality, using `χ_(s++t,u) ≫ (χ_(s,t)⊗1) ≫ α = χ_(s,t++u) ≫ (1⊗χ_(t,u))` | Holds | None |
| §0.4: tensorator of E is χ⁻¹, unit map identity; quasi-inverse X ↦ [X], f ↦ `ρ_X.hom ≫ f ≫ ρ_Y.inv` | Types of each map | μ : E(s)⊗E(t) → E(s++t) is χ⁻¹; ε : 𝟙 → E([]) = 𝟙; `ρ_X.hom ≫ f ≫ ρ_Y.inv` : X⊗𝟙 → Y⊗𝟙 = E([X]) → E([Y]); tensorator `[X,Y] → [X⊗Y]` is α⁻¹ | Sources and targets match | None |
| §0.4 Check: Hom([],[]) = End(𝟙), not a singleton | Vec over ℚ; terminal category | Vec: scalars 1 ≠ 2, two distinct maps; terminal: one map, so the Check discriminates by target | True | None |
| §0.4 Check: E([X]) = X⊗𝟙; not skeletal | X = ℚ² in Vec; words [] and [𝟙] | E([X]) = ℚ²⊗ℚ, isomorphic and not equal to ℚ²; [] ≠ [𝟙] as lists, yet isomorphic (E gives 𝟙 and 𝟙⊗𝟙) | True; two isomorphic distinct objects | None |
| §0.4 against StableHomotopyKTheory §4.23 | Word [X,Y], C symmetric | Here `X⊗(Y⊗𝟙)`; there the left-parenthesised tensor of X, Y; Hom sets differ by a structural isomorphism | Same object, two conventions, no citation | R01 |
| Scope: list model as "common strictification comparison for the free word models" | Signature with one object generator a | Word model objects: aⁿ, n ≥ 0; S(P) objects: lists of formal expressions, e.g. [a⊗a] ≠ [a,a] | Word model is a full subcategory, not S(P) | C01 |
| Strictification statable at the pins | Scratch statement, one definition and one theorem | Elaborates with two Mathlib module imports; `sorry` the only warning | Statable | C03 |

- Source locators checked against the text: 3 of 3 added by the change (EGNO Definition 2.8.1, EGNO line 2200; Theorem 2.8.5, line 2231; Remark 2.8.7, line 2361), all supporting what is cited; printed pages 36, 36 and 39.
- Library declarations opened at the pin: `CategoryTheory.FreeMonoidalCategory.project` (`Mathlib/CategoryTheory/Monoidal/Free/Basic.lean`), `CategoryTheory.Functor.Monoidal` (`Mathlib/CategoryTheory/Monoidal/Functor.lean`), `CategoryTheory.NatTrans.IsMonoidal` (`Mathlib/CategoryTheory/Monoidal/NaturalTransformation.lean`); no monoidal strictification in the pinned Mathlib or Tau Ceti (the only strictification there is of A∞ units).
- Cross-roadmap citations: the changed passages cite no other roadmap, so there is no table of supplier citations; GrCategoriesAndCrossedModules §1.3 of this pull request cites §0.4 for exactly what it states.
- Record check: 9 layers at the merge base, 9 at the head; 0 headings removed, 1 added (§0.4 at the end of Layer 0); 1 line deleted, the scope sentence it extends; no file changed outside the two folders of the pull request.
- Pull request text read against the head: no sentence about this folder is contradicted (one section added, no Lean declaration, §2.1 unchanged).
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/DiagrammaticCoherence/Suggested.lean`: exit 0, no warning; it declares nothing, so there is no signature to compare and nothing to probe for padding.
- Dependency check output: `depcheck: 37 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Ownership searched on `main` and in the 39 open heads provided: besides StableHomotopyKTheory §4.23, TemperleyLieb Layer 2 says its presented category needs no strictification theorem; no other roadmap states monoidal strictification. The one other open pull request touching this folder merges cleanly.

Overlap check: read KnottedSurfaceMovies, AnnularKhovanovHomology, TanglesLongKnotsAndSatellites, GlNLinkHomologyFunctoriality (open), KhovanovHomology, Foams, GeometricTopology (main), and by object StableHomotopyKTheory and TemperleyLieb; shared: the word strictification of a symmetric monoidal category, owner StableHomotopyKTheory §4.23 (R01); the strict presented category of a signature, owner TemperleyLieb Layer 2, not restated by the change.

Source independence: changed passages only; 6 passages compared with 1 source (EGNO), none shared: the source proves Theorem 2.8.5 through module endofunctors, §0.4 by lists; largest share of the added locators EGNO, 3 of 3; contents not compared, the diff adds, removes and reorders no layer.

Research link: The six rows are the coherence theorems of Joyal–Street (1991), Freyd–Yetter (1992) and Shum (1994), ending in the Reshetikhin–Turaev functor (1990); §0.4 is Mac Lane's strictness theorem as in Etingof–Gelaki–Nikshych–Ostrik (2015), Theorem 2.8.5, used for the classification of categorical groups. Rests on the README's summary and references and on EGNO §2.8 as read.

## Not verifiable

- none of the changed passages; the sources of the untouched §1.5 that the previous review could not read (Kauffman, Burde–Zieschang, Reshetikhin–Turaev) were not reopened.

## Source issues

- none

## For the human reviewers

- **Scope.** §0.4 is a theorem about arbitrary monoidal categories, with no diagram or signature in it, placed in Layer 0 of a roadmap on diagrammatic coherence (`TauCetiRoadmap/DiagrammaticCoherence/README.md`, line 310) because a new roadmap of the same pull request needs it. Whether it lives here is yours to decide.
- **Licence.** EGNO was read in the authors' final version on Etingof's own page, which carries the publisher's notice on redistribution; only locators are cited.

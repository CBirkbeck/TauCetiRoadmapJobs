# Review of MonoidalModelCategories (pull request #4665 at 7422758)
Folder: `TauCetiRoadmap/ModelCategoryTheory/MonoidalModelCategories/`
**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: §4.2.4 keeps only half of the hypothesis of its source (HKRS, Thm 2.2.3), and the proof route added at this head ends with the cylinder criterion of Part ModelCategories §5.2.1, which asks for the other half. The finding of the previous review (the relation to GeneralizedCohomology §G2.11) and its three small corrections and two format notes are all repaired, the changed Lean statement elaborates, and the description now matches the head. There is one format note; Hovey's book and the older plan in #2269 remain for the human reviewers.

## R01 (P2) — §4.2.4 assumes cofibrant replacements of modules but not that maps lift to them, which both its source and the criterion its proof route cites require

An implementer who follows the new proof route reaches "Conclude by the cylinder criterion of Part ModelCategories §5.2.1" and cannot apply it. That criterion (line 580 of Part ModelCategories) has three hypotheses: every object `X` has a map `QX ⟶ X` that is a weak equivalence on underlying objects with `QX` underlying-cofibrant; "every map of `K` lifts to these"; and the fold map of each `QX` factors suitably. The statement of §4.2.4 (line 374) gives the first, "every right `A`-module receives a weak equivalence from a module whose underlying object is cofibrant", and the proof route gives the third; nothing gives the second. The source agrees with the criterion: HKRS, Thm 2.2.3 assumes that right `A`-modules "admit underlying-cofibrant replacements", which Terminology 2.2.2 defines as conditions (1) and (2) of Thm 2.2.1 together, (2) being that for each `f : X ⟶ Y` there is `Qf : QX ⟶ QY` with `ε_Y ∘ Qf = f ∘ ε_X` (HKRS lines 372–398, 452–456). I see no way to obtain (2) from (1): the replacements are chosen before any factorization system on modules is known to have the right weak equivalences.

Smallest change: in the hypothesis write "such that every right `A`-module `N` has a map `QN ⟶ N` of modules that is a weak equivalence in `M` with `QN` cofibrant in `M`, and every map of modules `N ⟶ N'` lifts to a map `QN ⟶ QN'` over it (HKRS, Terminology 2.2.2)". Both hold with `Q` the identity when every object of `M` is cofibrant, which would make a Check.

## N01 — The locator "Hovey 1998, the paragraph after Def. 1.2" points at the third paragraph after the definition

In §2.1.1 (line 149) and in the References; the equivalence with the two `Hom(Q𝟙, −)` conditions is in the paragraph that credits it to Schwede. "The text after Def. 1.2" would be exact.

## Previous findings

- R01 — repaired: "GeneralizedCohomology §G2.11 plans, for the Kan–Quillen structure `kanQuillen_modelCategory` of its §G2.1 … the two structures are the same by Part KanQuillen §6.1.1, so one proof serves both"; §3.3.2 and §5.1.1 say the same, and §G2.4's spectral instances are named.
- C01 — repaired: "for all diagrams `X, Y : J ⥤ V` with cofibrant values, the canonical map from the homotopy colimit of `j ↦ X(j) ⊗ Y(j)` to the derived tensor product of the homotopy colimits … is an isomorphism".
- C02 — repaired, and the repair exposes R01: "with natural isomorphisms `K ⊙ (X ⊗ Y) ≅ (K ⊙ X) ⊗ Y` compatible with the associators and unitors", with a proof route whose last step needs a hypothesis the statement lacks.
- C03 — repaired: the description lists "Part AccessibleLimits (#4658)" and says "It plans §5.2.4 … it relates its statements to GeneralizedCohomology §G2.11".
- N01 — repaired: the statement reads `@IsCofibrant SSet.{u} _ M.categoryWithCofibrations _ X`, `@MonoidAxiom.{u} SSet.{u} _ M _`, with no `letI`.
- N02 — repaired: every declaration is named at its item, for example "In `Suggested.lean`, the first assertion is `exists_modelCategory_mod`".
- Question on Hovey, Lemma 4.2.7 — answered: §2.1.1 adds "Hovey 1998, the paragraph after Def. 1.2, for the equivalence", which I read there (N01).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.2.4 statement and proof route | every object of `M` cofibrant; HKRS Thm 2.2.1 (1)–(3) against the README | `Q = id` gives (1), (2); README states (1), route gives (3): `N ⊔ N ⟶ Cyl(𝟙) ⊙ N ⟶ N`; (2) absent | hypothesis missing | R01 |
| §4.2.4 compatibility `K ⊙ (X ⊗ Y) ≅ (K ⊙ X) ⊗ Y` | `V = M`; `K ⊙ X = L K ⊗ X` | associator; `(LK ⊗ X) ⊗ Y`; action on `K ⊙ N` is `(K ⊙ N) ⊗ A ≅ K ⊙ (N ⊗ A) ⟶ K ⊙ N` | true | none |
| §3.3.1 comparison maps, direction | `G` enriched gives `K ⊙ G Y ⟶ G(K ⊙ Y)`; sets, `K = 2` | adjoint of `K ⊙ X ⟶ G(K ⊙ F X)` is `F(X ⊔ X) ⟶ F X ⊔ F X`, an isomorphism for every left adjoint on sets | true; agrees with §G2.11's `β : F(K⊗V) ⟶ K⊗F(V)` | none |
| §3.3.2 simplicial case | HTT Rem. A.3.1.9, Prop. A.3.1.10 | both `K ↦ F(K ⊙ X)` and `K ↦ K ⊙ F X` left Quillen for cofibrant `X`, identity at `Δ[0]`; `G` keeps fibrant, all cofibrant | true | none |
| §4.4.1 hypothesis | `J` a point; `J` two discrete objects | point: `X ⊗ Y ⟶ X ⊗ Y` identity; discrete: `X₁⊗Y₁ ⊔ X₂⊗Y₂ ⟶ (X₁⊔X₂) ⊗ (Y₁⊔Y₂)` misses the cross terms | condition well posed, fails off sifted | none |
| §5.2.3 | constant bisimplicial set at `X` | diagonal `X`, homotopy colimit `X`, the map of §5.2.2 the identity | true | none |
| `isCofibrant_and_monoidAxiom_sSet` | elaborated type; `simp`, `infer_instance`, `simp_all`, anonymous constructor | three conjuncts under `M`: `IsCofibrant X`, `IsStableUnderFilteredColimits (weakEquivalences SSet)`, `MonoidAxiom SSet`; no probe closes it | elaborates, not padding | none |
| §5.1.1 and Scope against GeneralizedCohomology | §G2.1, §G2.4, §G2.11 on main; Part KanQuillen §1.2.1, §1.2.2, §6.1.1 | the four excellent-base properties, the criterion with enriched `G` and cofibrant source, the spectral transfers, and "the same model structure" are each stated there | citations resolve | none |

Rows for the untouched statements stand as in the previous review, of `1bd8212`.

- Source locators checked against the text: 5 (HTT, the text after Rem. A.3.1.8, Rem. A.3.1.9, Prop. A.3.1.10 at HTT lines 39755–39800; HKRS Thms 2.2.1, 2.2.3 with Terminology 2.2.2; Hovey 1998, text after Def. 1.2, line 116).
- Cross-roadmap citations resolved: GeneralizedCohomology §G2.1, §G2.4, §G2.11 on main; Part KanQuillen §1.2.1, §1.2.2, §6.1.1; Part ModelCategories §1.1.1, §5.2.1; EnrichedCategories §4.2.2; none unresolved. The new *Needs:* entry of §4.2.4 (Part ModelCategories §1.1.1) is in the contracts.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (10 theorems); no `set_option`, no sorry'd data; `#check` of the changed theorem, of `isMonoidalModelCategory_sSet` and of `IsLeftQuillenBifunctor.cofibration_map` shows every binder kept.
- Automatic checks: all text checks pass; the targeted build passes. Dependency check output: `depcheck: 48 roadmaps, 177 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: the title and description agree with this head (new roadmap, the family index as the only other file, six suppliers, §5.2.4, the relation to §G2.11).
- Overlap check: read GeneralizedCohomology (main), KanQuillen, ModelCategories, EnrichedCategories (this series, at this head); the monoidal model axiom and filtered-colimit stability for simplicial sets: one statement, planned by GeneralizedCohomology §G2.11 for its structure and by §5.1.1 for Part KanQuillen's, identified by Part KanQuillen §6.1.1 and now cited; the simplicial Quillen-equivalence criterion: GeneralizedCohomology §G2.11, cited by §3.3.2 as its special case; spectral pushout-product and monoid axioms and transfers: GeneralizedCohomology §G2.4; cylinder criterion: Part ModelCategories §5.2.1.
- Source independence: changed passages only; 4 passages compared with 3 sources (HTT, HKRS, Hovey 1998), none shared beyond the steps the argument forces; largest share Hovey's book, not readable, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: Layer 4 states the model structures of Schwede–Shipley (2000), Hovey (1998) and Lurie, Higher Algebra §4.1.8, §4.5.4, the inputs to rectification of algebras; §4.2.4 is Hess–Kędziorek–Riehl–Shipley (2017); §5.2.4 extends Riehl (2017). Rests on the sources read.

## Not verifiable

- Hovey, *Model Categories* (1999): no legal copy; its locators, among them Lemma 4.2.7 in the changed §2.1.1, were not checked against the text.
- Schwede–Shipley in the journal's numbering: only the arXiv version was read at the previous review; untouched here.
- The uses that "Downstream consumers" and the new Scope sentence attribute to Parts EnrichedHomotopyTheory and BousfieldLocalization: their files were not read.

Automatic checks set aside as false positives: the list of files changed outside the folder (they belong to the Parts below in the stack and to the base branch; this pull request's own commits touch only this folder and the family index, which is its own); the lead that thirteen declarations lost a section binder (the elaborated types keep every instance); three phantom declarations read from the words "whose", "on" and "holds," at the start of docstring lines; the lead that `IsLeftQuillenBifunctor.cofibration_map` is found nowhere (this roadmap's `Suggested.lean` declares it).

## Source issues

- **Error** in HTT at the text after Remark A.3.1.8 (p. 854): the source says an enrichment of the right adjoint alone gives maps from the tensor of the image to the image of the tensor, through mapping objects of the left adjoint; it should be the map in the opposite direction, from the image of the tensor to the tensor of the image; affects a stated result.
- **Gap** in HKRS at Theorem 2.2.3 (proof): the source says the tensoring of `M` over `V` lifts to right `A`-modules; it should be assumed that the action of `V` commutes with the tensor product of `M`; affects the proof.

## For the human reviewers

- Scope overlap: the older open pull request #2269 plans monoidal, enriched and simplicial model categories in `ModelCategoryTheory/SimplicialCategories` Layer 1. The description says this series supersedes it; which plan stands is yours to decide.
- Not tested: Hovey's book carries the largest share of the locators (22 of 77 at the previous review) and could not be read legally; wording and arrangement were not compared with it.

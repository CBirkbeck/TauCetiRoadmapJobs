# Review of GrCategoriesAndCrossedModules (pull request #6630 at 2b5b6de)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the Brown–Spencer equivalence of §2.2 can be written at the pins in one line (Tau Ceti has the bundled category of crossed modules, Mathlib the group objects of `Cat`), yet `Suggested.lean` omits it and its docstring says the carrier is missing. The five findings of the previous review are all repaired, and the mathematics of the three layers again checks out by computation. There are six small corrections and two format notes, none blocking; one point (the unread Brown–Spencer paper) is left for the human reviewers.

## R01 (P2) — The Brown–Spencer equivalence of §2.2 is statable at the pins, but `Suggested.lean` does not state it and its docstring says a carrier is missing.

The Lean file is the acceptance test, and its module docstring gives as the reason for the omission that "Brown–Spencer §2.2 needs the group-object subcategory of Cat specified in the README". Nothing is missing. At the pin, `TauCeti/Algebra/Category/CrossedModuleCat/Basic.lean` declares `TauCeti.CrossedModuleCat` with its `Category` instance (morphisms are `TauCeti.CrossedModule.Hom`, which carries `boundary_left` and `left_act`) and the functors `CrossedModuleCat.ker` and `CrossedModuleCat.coker`; Mathlib has `CartesianMonoidalCategory Cat` (`Mathlib/CategoryTheory/Monoidal/Cartesian/Cat.lean`) and `CategoryTheory.Grp` (`Mathlib/CategoryTheory/Monoidal/Grp.lean`). A probe importing these three modules elaborated, with `sorry` the only warning:

```lean
theorem brownSpencer :
    Nonempty (TauCeti.CrossedModuleCat.{u} ≌ Grp Cat.{u, u}) := sorry
```

and so did the variant through `ObjectProperty.FullSubcategory` of the property `fun A : Grp Cat.{u, u} => IsGroupoid A.X`. The universes fit: for `T H : Type u` the groupoid has objects `H` and arrows in `Type u`.

State the equivalence in `Suggested.lean` (in this form or the author's), remove the sentence about Brown–Spencer from the docstring, and list `TauCeti.CrossedModuleCat` with `ker` and `coker` in the contract "From the Tau Ceti crossed-module library", which at present names only the unbundled `Hom`: §2.2's "full subcategory and group-object homomorphisms" needs the category on the crossed-module side too, and it is already there.

## C01 — EGNO Proposition 2.11.3 does not state the agreement of the two definitions of invertibility that §0.1 attributes to it.

In §0.1 (line 63) the text reads "Prove agreement with the two-sided-inverse definition here through the exact-pairing and triangle comparison above (Proposition 2.11.3)". Proposition 2.11.3 (p. 44) says that for an invertible object X of a rigid category the two duals are isomorphic and the dual is invertible, and that a tensor product of invertible objects is invertible. Its proof derives `X⊗*X≅𝟙` and `*X⊗X≅𝟙` from the evaluation definition, which is one direction of the agreement; the converse (a two-sided inverse yields an exact pairing whose evaluation and coevaluation are isomorphisms) is not in §2.11. The statement is true and the route given suffices; cite the proposition for closure under tensor and duals and for that one direction, and leave the converse as this roadmap's own.

## C02 — `exists_monoidal` does not fix the associator, so a monoidal structure with a different class in H³ passes it.

§2.1 specifies "strict associativity/unit transports", and §2.2 extracts a class from that structure; the Lean statement constrains only the tensor of objects and of arrows. For ∂ trivial on T=H=ℤ/2 with trivial action, the quotient groupoid is the model (ℤ/2, ℤ/2) of §1.1, and the associator α(g,h,k)=ghk satisfies every conjunct while its class is nonzero; the structure of §2.1 has class 0. Adding the conjuncts `∀ X Y Z, label (α_ X Y Z).hom = 1` and `∀ X, label (λ_ X).hom = 1 ∧ label (ρ_ X).hom = 1` excludes it; the statement with them elaborated in a probe.

## C03 — The condition "whose underlying category is a groupoid" in §2.2 holds for every group object of `Cat`.

For an arrow f : x → y of a category object in groups, `id_x · f⁻¹ · id_y` (product in the arrow group) has source y and target x, and composing it with f gives `id_x · f⁻¹ · id_y · id_y⁻¹ · f = id_x` by the interchange law; so every arrow is invertible. The full subcategory is therefore all of `Grp Cat`, and the sentence "no cartesian structure on `Grpd` is presumed" needs no workaround. Would the author either say that the groupoid property is a first target of §2.2 (then used to form inverses), or drop the restriction?

## C04 — The equivalence criterion stated in `Suggested.lean` is not stated in the README.

`isEquivalence_of_bijective` (docstring "§1.2") concerns a strong monoidal functor between arbitrary Gr-categories that is bijective on `Skeleton` and on endomorphisms of the unit. §1.2 states the criterion only between cocycle models ("f and φ are isomorphisms"). The intrinsic form is true (each `Hom(X,Y)` is empty or a torsor under Aut(𝟙) through L_X, and F is compatible), but a reader cannot match the Lean statement to a sentence of the README. Add one sentence to §1.2 or §1.3 stating it with these hypotheses.

## C05 — §2.1 does not mention the monoidal quotient groupoid of a two-term complex that the pinned Tau Ceti already has.

`TauCeti/CategoryTheory/Groupoid/ActionCategory/TwoTermComplex/Monoidal.lean` gives, for `d : A →+ B` of abelian groups, the symmetric monoidal structure on `d.QuotientGroupoid` with tensor by addition of objects and labels, coherence isomorphisms of label zero, the `PicardGroupoid` instance and the comparison of components. This is the abelian, trivial-action case of §2.1 on a different (additive) carrier. Name it in the Tau Ceti contract and say in §2.1 how the two relate (for instance: for commutative T, H and trivial action the tensor of §2.1 has the same object and label formulas), so that an implementer does not build the abelian case a second time.

## C06 — The pull request's description describes an earlier head.

"This PR adds no Lean declarations or stand-in `Prop` fields": the head adds `Suggested.lean` with `IsGrCategory`, `isEquivalence_of_bijective` and `exists_monoidal`. "Closed, unmerged #1521 … is cited as prior scope": the README no longer cites it. "Baez–Lauda and Brown–Spencer primary texts were not retrieved … corroborated against the cited prior roadmap": the README now cites Baez–Lauda by the numbering of arXiv v3. The description also omits that the roadmap consumes CohomologyOfGroups §6.1. Text that would be right: "adds three Lean declarations (one definition, two headline statements); consumes DiagrammaticCoherence §0.4 and CohomologyOfGroups §6.1; Baez–Lauda cited from arXiv v3, Brown–Spencer by its pages only".

## N01 — Form of the Lean file.

`exists_monoidal` puts `letI := m` in its statement; `∃ _ : MonoidalCategory M.QuotientCategory, …` elaborates without it (probed). The names `IsGrCategory`, `isEquivalence_of_bijective` and `exists_monoidal` appear nowhere in the README. The docstring line "Prepared aided by Muse Spark and Codex." is an attribution that belongs in the pull request's description.

## N02 — Process words in the README.

"existing" (§2.1, the scope paragraph, the crossed-module contract) describes a state of work; the contract can name the declarations and files at the pin without it.

## Verified sound

Previous findings at this head: R01 (no Lean file) repaired, the file exists and elaborates; R02 (universes of the H³ carrier) repaired, "lift G and A to a common universe w using ULift … Rep.{w} (ULift.{w} ℤ) G′" elaborates in a probe; R03 (library objects planned again) repaired, §§0.1–0.2 and the contract name `TauCeti.scalar_comm`, `TauCeti.commGroupAutTensorUnit`, `tensorRightEquivalenceOfIso`, `Skeleton.monoidHom`; R04 (normalized cochains) repaired, "CohomologyOfGroups §6.1 supplies the normalized complex"; R05 (false Check) repaired, "Forgetting the G-action still preserves interchange, but changes the extracted action"; C01–C04, N01–N02 applied (C01 leaves the locator of C01 above).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 Checks | discrete monoid; f.d. vector spaces | invertible = units; dim X · dim Y = 1 forces 1; zero: 0 ≠ 1 | true | none |
| 0.1 EGNO locators | Def 2.11.1 p. 43; Prop 2.11.3, Def 2.11.4 p. 44 | definitions via ev/coev in rigid C; Prop 2.11.3 = duals and tensor closure | pages right; proposition misattributed | C01 |
| 0.2 action L_X⁻¹R_X | model of 1.1, X=g | (1,a)⊗(g,0)=(g,a); (g,0)⊗(1,a)=(g,g·a); so g·a; reversed gives g⁻¹·a | true, left action | none |
| 0.2 Check C₃ on ℤ² | g(x,y)=(−y,x−y) | g(1,0)=(0,1); g²(1,0)=(−1,−1); g³(1,0)=(1,0) | true | none |
| 1.1 pentagon ⇔ cocycle | objects g,h,k,l | α(g,h,k)+α(g,hk,l)+g·α(h,k,l) = α(gh,k,l)+α(g,h,kl) | equals displayed equation | none |
| 1.1 triangle ⇔ normalized | zero unitors; h=1, k=1 in cocycle | α(g,1,h)=0; then g·α(1,k,l)=0 and α(g,h,1)=0 | "exactly" holds | none |
| 1.1 Check ℤ/2, α=ghk | all 16 tuples (trilinear) | δα = hkl−gkl−hkl+ghl+gkl−ghk−ghl+ghk = 0; α(1,1,1)=1 | true | none |
| 1.1 Check without action | tensor a+b vs a+g·b | interchange holds in both; extracted action a′=a vs a′=g·a; sign action: −1 | true | none |
| 1.1 universe lift | G : Type u, A : Type v | `groupCohomology` on `Rep.{max u v} (ULift ℤ) (ULift.{v} G)` elaborates; module instance on `ULift.{u} A` found | writable | none |
| 1.2 tensorator equation | μ : F(X)⊗F(Y)→F(X⊗Y) | b(g,h)+b(gh,k)+φα = α′+f(g)·b(h,k)+b(g,hk) ⇒ δb = φα − f*α′ | true; Baez–Lauda p. 60 | none |
| 1.3 classification | G=A=ℤ/3 trivial action | README form: 2 classes; Out(G)-orbit form: 3 | README form right; EGNO erratum agrees | source issue |
| 1.3 Check skeletal and strict | class 0; skeletal strict C | model (G,A,0) is both; conversely identity comparisons extract α=0 | "exactly when" true | none |
| 1.3 Check δb(1,1,1) | normalized b on ℤ/2 | b(1,1)−b(0,1)+b(1,0)−b(1,1)=0; α(1,1,1)=1 | true | none |
| 2.1 tensor | arrows h:g→∂(h)g, k:g′→∂(k)g′ | target ∂(h(g·k))gg′ = ∂(h)g∂(k)g′; interchange needs (∂(h)g)·k′ = h(g·k′)h⁻¹, Peiffer | true; matches `label_comp` (later arrow on the left) | C02 |
| 2.1 Checks | ∂=id; T=1; H=1; id on S₃ trivial action | one class, kernel 1; discrete; Peiffer forces abelian; h′ ≠ hh′h⁻¹ | true | none |
| 2.2 reverse construction | arrows T⋊H of 2.1 | ker(source)={(x,1)}, target ∂x, conjugation by (1,h) gives h·x | recovers the crossed module | C03 |
| 2.2 groupoid condition | category object in groups | id_x f⁻¹ id_y composed with f = id_x | automatic | C03 |
| `isEquivalence_of_bijective` | torsor argument; one-tactic probe | Hom(X,Y) empty or Aut(𝟙)-torsor; `infer_instance`, `simp`, `rfl`, `exact?` all fail | true, not padding | C04 |
| `exists_monoidal` | ∂=1, T=H=ℤ/2, α=ghk; one-tactic probe | all conjuncts hold, class ≠ 0; `infer_instance`, `simp`, `exact?` fail | true, underdetermined | C02 |
| headline: Brown–Spencer | probe elaboration | `Nonempty (CrossedModuleCat.{u} ≌ Grp Cat.{u,u})` elaborates | statable, absent | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1, 1.3, 2.2 | CohomologyOfGroups §6.1 | yes, on main | yes: normalized subcomplex, inclusion a quasi-isomorphism natural in the module and in compatible pairs | single-universe `Rep`; the lift is this roadmap's |
| 1.3 | DiagrammaticCoherence §0.4 | yes, added by this pull request | yes: strict S(C) with strong monoidal equivalence, no hypotheses; Homs those of C, so groupoids stay groupoids | supplier on main, section new |
| Scope, contracts | SchemeAndStackFoundations §1.24 | yes, on main | related scope only | not a need |
| Summary, Scope | FusionExtensionsAndBrauerPicard | yes, on main | boundary only: bimodule categorical 2-groups | not a need |

- Downstream use: Sính's classification (Summary), 7 clauses: monoidal groupoid → Mathlib; tensor-invertibility → §0.1, `IsGrCategory`; G → §0.2 on Mathlib `Skeleton`; A → `TauCeti.commGroupAutTensorUnit`; action → §0.2; class in H³(G,A) → Conventions (lift), §§1.1, 1.3, CohomologyOfGroups §6.1; equivalence up to compatible isomorphisms → §1.3. Not statable in Lean: the model category of §1.1 is a heavy definition; the docstring says so.
- Downstream use: the monoidal quotient groupoid of a crossed module, as consumed by the open roadmap CrossedModuleHomotopyStateSums ("object product xy and tensor label e(x ▷ f)"), 4 clauses: datum and groupoid → `TauCeti.CrossedModule`, `QuotientCategory`; tensor on objects and labels → §2.1, `exists_monoidal`; Gr-category → §2.1, `IsGrCategory`; strict coherence maps → §2.1 prose only (C02).
- Source locators checked against the text: 8 (EGNO Definition 2.11.1, Proposition 2.11.3, Definition 2.11.4, Theorem 2.11.5, pp. 43–44, Theorem 2.8.5; Baez–Lauda v3 Theorem 43, Corollary 44); EGNO line 2604–2650, BaezLauda2004 line 2411–2745.
- Library declarations opened at the pin: `TauCeti/Algebra/Group/CrossedModule/Basic.lean` and `QuotientCategory.lean` (every name of the contract exists; pin `f98bd9c` equals the manifest's), `TauCeti/Algebra/Category/CrossedModuleCat/Basic.lean`, `TauCeti/CategoryTheory/Monoidal/Scalar.lean`, `InvertibleObject.lean`, `Core.lean`, `PicardGroupoid.lean`, `TauCeti/CategoryTheory/Groupoid/ActionCategory/TwoTermComplex/Monoidal.lean`; Mathlib `Monoidal/Skeleton.lean`, `Monoidal/Grp.lean`, `Monoidal/Cartesian/Cat.lean`, `GroupCohomology/Basic.lean`, `Rep/Basic.lean`.
- Cross-roadmap citations resolved: 4 (table above); one consumer found (CrossedModuleHomotopyStateSums cites §2.1, consistent with it).
- Dependency check: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (two); `#check` types of the three declarations compared with the README, all binders present (the two `Groupoid` instances are in the elaborated type of `isEquivalence_of_bijective`); no `set_option`, no sorried data. Automatic checks: one hit, the `letI` in a statement, real (N01).
- Changes outside the folder: `TauCetiRoadmap/DiagrammaticCoherence/` only (README section 0.4 and a docstring paragraph), the pull request's own.

Overlap check: read CrossedModuleHomotopyStateSums, FusionExtensionsAndBrauerPicard, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization (no categorical-group or cocycle-model content), and CohomologyOfGroups §6.1; the monoidal quotient groupoid is owned here and consumed by CrossedModuleHomotopyStateSums; normalized cochains owned by CohomologyOfGroups; linear Vec_G^ω owned by PivotalSpherical and ConcreteFusionCategories, a different carrier; bimodule categorical 2-groups owned by FusionExtensionsAndBrauerPicard; nothing with two owners.

Source independence: 9 passages compared with 2 sources (EGNO §§2.8, 2.11; Baez–Lauda §8.3), none shared beyond formulas the mathematics forces; largest share EGNO, 7 of 12 locators; contents compared with EGNO Chapter 2: independent (§2.11 is one page; Layers 0–2 are not its sections; the order models, functors, classification in Layer 1 is forced by the needs lines of §§1.2–1.3). Brown–Spencer could not be read.

Research link: Layer 1 is Sính's classification of Gr-categories as stated in Baez–Lauda (2004), Theorem 43 and Corollary 44, and EGNO (2015), Theorem 2.11.5; Layer 2 is the Brown–Spencer (1976) correspondence, used by the open roadmap CrossedModuleHomotopyStateSums. Rests on the README's sources and the two texts read.

## Not verifiable

- Brown–Spencer 1976 (§2.2): paywalled, no open copy through the sources service; the correspondence was checked by computation only.
- The journal version of Baez–Lauda: only arXiv v3 was read; the README cites that numbering explicitly.

## Source issues

- **Error** in EGNO at Theorem 2.11.5, p. 44: the source says classes of Gr-categories correspond to triples with ω an orbit in H³(G,A) under Out(G); it should be triples up to f-equivariant pairs of isomorphisms of G and A matching the classes; affects nothing; corrected in print at the authors' list of corrections to the book, entry for p. 44.
- **Gap** in Baez–Lauda (arXiv:math/0307200v3) at §8.3, p. 61, before Theorem 43: the source says naturality of a 2-homomorphism imposes no condition on the 1-cochain; it should add that the two functors then have the same maps on G and on H; affects nothing.

## For the human reviewers

- Brown–Spencer (1976), the only source of §2.2, is paywalled and was not read; its page range is the README's sole locator for it, and §2.2 was checked by computation only.

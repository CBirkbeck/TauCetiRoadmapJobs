# Review of CylinderModelStructures (pull request #4662 at ba0ee28)
Folder: `TauCetiRoadmap/ModelCategoryTheory/CylinderModelStructures/`
**Verdict:** accepted

**Summary.** Accepted: this head repairs the three findings of the previous review (the hypotheses of §3.3.3, the cofibration hypothesis in §1.3.4 and §3.3.2, and the final-maps headline in `Suggested.lean`) and its five small corrections, and a full pass over every statement, Check and locator found nothing false or unsupported. One small correction (which anodyne class §2.2.5 means) and two format notes remain, none blocking. Four points are left for the human reviewers.

## C01 — §2.2.5 says "the smallest class of anodyne extensions", and the roadmap constructs only the smallest class of right (or of left) anodyne extensions

In §2.2.5 (line 276) "anodyne" without a side is, by §1.2.2, Cisinski's two-sided notion, while the `*Needs:*` line cites §1.2.3, which builds the smallest right class; an implementer cannot tell which class the statement is about, and the smallest two-sided class is not a target here. The readings agree. For a model structure on presheaves with cofibrations the monomorphisms and trivial cofibrations `TC = J.rlp.llp`, the class `TC` is itself a right and a left anodyne class for `Ω × −`: `Ω × X ⟶ X` is a trivial fibration, so each `∂_ε` is a weak equivalence, and two out of three with stability of `TC` under pushout puts `∂_ε ⊠ i` in `TC` for a monomorphism `i` and `∂I ⊠ i` in `TC` for `i` in `TC`. Hence the smallest right class containing `J`, the smallest left one and the smallest two-sided one all lie between `J.rlp.llp` and `TC`, and are equal to `TC`. The smallest change: write "the smallest class of right anodyne extensions containing a generating set of trivial cofibrations (it is then also a class of left anodyne extensions)".

## N01 — Two `*Needs:*` lines in §3.2 omit what their arguments use. §3.2.2 applies §2.1.3 and §2.1.4 inside `Over Y`, so it uses §3.1.1 (with §1.1.5 and §1.2.4); §3.2.4 applies §2.1.4 inside `Over A` and uses §3.2.2. Both reach these through §3.2.1 and §3.2.3 only implicitly.

## N02 — The branch is one commit behind the branch it is stacked on (that branch was rewritten after a change to Part WeakFactorizationSystems' `Suggested.lean`), so the pull request's diff against its base at present also lists the files of Parts ModelCategories and ReedyCategories. The two commits of this pull request change only this folder and three lines of the family index; restacking on the current base removes the extra files from the diff.

## Previous findings

- R01 (§3.3.3 stated for every right homotopical structure) — repaired: the statement now assumes "(a) `An` is generated … by maps `∂₁ : K ⟶ I K` each of which is a right deformation retract; (b) pullbacks of cofibrations along left fibrations are cofibrations; (c) … pullback along `p` … preserves pushouts and transfinite composites", and the route was rechecked under exactly these (table below). The counterexample `J = ∂Δ[2]` is now a Check.
- R02 (cofibration hypothesis) — repaired: §1.3.4 reads "a right deformation retract that is a cofibration is a right anodyne extension"; §3.3.2 reads "… is a right deformation retract when the pulled-back map is a cofibration".
- R03 (final-maps headline absent from the Lean file) — repaired: `isFinal_iff` is stated, with `HomotopicOver`, `IsWeakEquivalenceOver` and `IsFinal`; the existence theorem now states its weak equivalences as §2.1.1 does.
- C01 — repaired: the conclusion of `exists_modelCategory` now has "`trivialFibrations … = R`". C02 — repaired: §2.2.4 takes "any model category" `C'` and no longer needs an adjoint functor theorem. C03 — repaired: the contracts list §1.1.1, §1.1.3, §2.1.2 of Part WeakFactorizationSystems, each used by a target. C04 — repaired: "Olschok, Thm 3.16", read in the arXiv text. C05 — settled: the list under "Downstream consumers" is now exactly Part KanQuillen's contract for this roadmap at the head of its pull request, which no longer names §1.1.3 or §2.1.4.
- N01, N02 — repaired: §2.2.2 and §3.1.2 say that no source states them and how they are proved; the Conventions and the module docstring say that `FunctorialCylinder` omits the cofibration condition, and name the Lean form of each definition.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions (data, cylinder, operations, direction) | sets with injections, `I = − × {0,1}`; `I X = X`; `i : ∅ ⟶ ∗`; `Δ[1]` | `∂I ⊠ i = 𝟙_{{0,1}}`, `∂₁ ⊠ i = {1} ⊆ {0,1}`; fold map not injective; `Λ[1,1] = {1}`, so `{0} ⊆ Δ[1]` excluded | all four Checks true | none |
| 1.1 Exact cylinders (1.1.1–1.1.5) | Nguyen Defs 2.4, 2.7, Ex. 2.8, Constr. 2; `Ω`, true/false | pullback of true and false is `∅`; slice Leibniz maps are computed in `C` | matches sources | none |
| 1.2 Anodyne classes (1.2.1–1.2.4) | sets example; route of 1.2.3 | `∂I ⊠ i` iso, so `Λ = {{1} ⊆ {0,1}}`; `An` = injections with non-empty source, `𝟙_∅`; `An.rlp` = surjections, maps out of `∅` | Check true; route sound (`Λ ⊆ L`, closure by adjunction) | none |
| 1.3 Homotopy (1.3.1–1.3.4) | `Δ[1]`; retract diagram of 1.3.4 | no edge `1 → 0`; `h∘I(i) = σ≫i`, `h∂₁ = r≫i`: `i` retract of `∂₁ ⊠ i` | true with the cofibration hypothesis | none |
| 1.4 Eilenberg–Zilber (1.4.1–1.4.4) | Cisinski EZ0–EZ3 against Mathlib `ReedyStructure` | degree laws and unique factorization force isomorphisms to be identities, so EZ0 is implied; simplex category: (epimorphisms, monomorphisms) | same object as Def. 1.3.1 | none |
| 2.1 Weak equivalences (2.1.1–2.1.4) | sets example | `[X, W]` a point for `X, W ≠ ∅`; `[X, ∅] = ∅`; `[∅, ∅]` a point: maps between non-empty sets and `𝟙_∅` | agrees with Nguyen 2.23, 2.29, 2.31, 2.32 | none |
| 2.2 Existence (2.2.1–2.2.5), headline 1 | `An = L`; sets example; Part ModelCategories §4.2.3 hypotheses | `An = L`: `[B, W]` a point, every map a weak equivalence; sets: trivial cofibrations = `An`; sources cofibrant | true; 2.2.5 two readings agree | C01 |
| 2.2.4 | no adjoint assumed | `i` trivial cofibration, `j` anodyne to fibrant target: `i ≫ j` anodyne, so `F i` a weak equivalence | true for any model category `C'` | none |
| 3.1 Slices (3.1.1, 3.1.2) | fibrant objects of `Over A` | `(W, w) ⟶ (A, 𝟙)` in `An_A.rlp` iff `w ∈ An.rlp`; `Λ_A` small | matches Nguyen Thm 3.3 | none |
| 3.2 Final maps (3.2.1–3.2.4), headline 2 | sets; `An = L`; `∅ ⟶ X` | final = non-empty source or `𝟙_∅` = graph injection then surjection; `∅ ⟶ X` fails at `W = ∅` | both directions agree | N01 |
| 3.3.2 | lifting square of the route | `pk₁ = irp` gives `s`; `jsj = j`, `qsj = q`, so `sj = 𝟙`; lift needs `j ∈ L` | true as stated | none |
| 3.3.3 | route under (a)–(c); `(s,t,k) ↦ (max(s,t),k)`; `J = ∂Δ[2]` | closure: (c); retract diagrams pull back; (b) with 3.2.3. `h(0,t,k) = (t,k)`, `h(1,t,k) = h(s,1,k) = (1,k)`; degrees 1 ≠ 0 | supported; Check true | none |
| Lean `exists_modelCategory` | elaborated; one-tactic probe; clause by clause against §2.2.1, §2.2.2 | not closed by `rfl`, `simp`, `infer_instance`, `simp_all`, `aesop`; `L.rlp = I₀.rlp.llp.rlp = I₀.rlp = R` | says what the README says | none |
| Lean `isFinal_iff`, `IsWeakEquivalenceOver` | one-tactic probe; chains of `HomotopicOver` | not closed; `h ≫ w = σ ≫ x` gives `f ≫ w = x`: chains stay over `A`; void over the terminal object | README §3.2.1, §3.2.3 | none |

- Source locators checked against the text: Nguyen (arXiv v1) 37, including Thm 2.17 on printed p. 6 and the proofs of Lemma 2.28, Lemma 3.15, Prop. 3.16, Prop. 4.12; Cisinski (author's PDF) 30, including (2.4.13.4); Olschok (arXiv v2) Thm 3.16.
- Library declarations opened at the pin: `HomotopicalAlgebra.ReedyStructure` (`AlgebraicTopology/Reedy/Basic.lean`), `SimplexCategory.reedyStructure`, `rlp_llp_rlp`, `llp_isStableUnderCobaseChange`, `llp_isStableUnderRetracts`, `rlp_isStableUnderBaseChange` (`MorphismProperty/LiftingProperty.lean`), `isStableUnderTransfiniteCompositionOfShape_llp`, `ModelCategory.mk'`, `ModelCategory.over`, `IsLocallyPresentable`, `Presentable/Comma.lean`, `Presentable/Presheaf.lean`, `Adhesive/PushoutProduct.lean`, `RetractArgument.lean`: all present. No general cylinder construction, Eilenberg–Zilber category or categorical deformation retract in Mathlib or Tau Ceti at the pins.
- Cross-roadmap citations resolved at this head: Part AccessibleLimits §7.1.2 (also on main); Part WeakFactorizationSystems §1.1.1, §1.1.3, §2.1.2; Part ModelCategories §2.1.1, §2.3.2, §3.3.2, §4.1.1, §4.2.3; GeneralizedCohomology §G2.1 on main; Part KanQuillen §6.1.1 and its contract for this roadmap at the head of its pull request.
- Elaboration: the targeted build succeeds with `sorry` as the only warning (two declarations). `#check @name` on the structures and both theorems: every binder the statements use is present (`cyl`, the colimit instances, `IsLocallyPresentable`, `HasTerminal` only where the terminal object occurs).
- Dependency check output: `depcheck: 46 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The pull request's text: title and prose agree with the head (a new roadmap; besides the folder, the family index; the three suppliers named are the three cited).
- Downstream use: the Kan–Quillen structure as an instance (Part KanQuillen §1.2.1), 7 clauses: presheaf category locally presentable → Mathlib `Presentable/Presheaf.lean`; monomorphism weak factorization system → §1.1.3; `∅ ⟶ X` a cofibration → §1.1.3; exact cylinder `J × −` → §1.1.4; smallest right anodyne class → §1.2.3; the model structure and its fibrant objects → §2.2.1; combinatorial, left proper → §2.2.2.
- Downstream use: final maps are right anodyne followed by trivial fibration (Part KanQuillen §2.1.1, §2.3), 6 clauses: slice cylinder → §1.1.5; slice anodyne class → §1.2.4; slice model structure → §3.1.1; final → §3.2.1, Lean `IsFinal`; factorization → Part WeakFactorizationSystems §2.1.2; the equivalence → §3.2.3, Lean `isFinal_iff`.

Overlap check: read KanQuillen, BousfieldLocalization, ModelCategories, SimplicialCategories, the family index, GeneralizedCohomology, AccessibleLimits; nothing shared. KanQuillen consumes this roadmap and owns the simplicial instance; ModelCategories owns Smith's theorem and uniqueness, cited here; the covariant and contravariant structures over a simplicial set in Part InfinityCategoryFoundations of the open ∞-category family are instances built by another route, and this roadmap owns no instance.

Source independence: 14 passages compared with 2 sources (Nguyen, Cisinski), none shared beyond what the mathematics forces; largest share Nguyen, about 27 of about 50 locators in the layers; contents compared with Nguyen §§2–4: independent (Layers 1 and 2 divide Nguyen §2 by dependency and take in Cisinski §1.3 and Nguyen Lemma 3.15; §3.3.3 is drawn from §4).

Research link: The headline is the existence theorem of Nguyen (2019, Thm 2.17), a directed form of Cisinski's (2019, Thm 2.4.19) and Olschok's (2011, Thm 3.16); Nguyen uses it for the covariant, contravariant and (co)Cartesian model structures. Rests on the README's sources, read this round; Part KanQuillen consumes it.

## Not verifiable

- Simpson, Thm 9.9.7 (arXiv) = Thm 8.7.3 (print): cited through Part ModelCategories §4.2.3 only; not opened in this review.
- Nguyen's Lemma 4.3 is proved there by reference to Cisinski and Lurie; the references were not opened.
- Whether Nguyen's article has appeared in a journal: the README cites arXiv version 1 only, and no journal reference was looked up.

Automatic checks set aside as false positives: the report that the pull request changes four files of Parts ModelCategories and ReedyCategories (the base branch was rewritten after this head was pushed; this pull request's own commits do not touch them; see N02); the eleven "dropped binder" leads on the Lean declarations (each names the category instance or a colimit instance that the elaborated type does carry or does not need); a phantom declaration `on` read out of a docstring sentence; and the namespace `TauCetiRoadmap.ModelCategoryTheory.CylinderModelStructures`, named in the Conventions and reported as a Lean name found nowhere.

## Source issues

- **Gap** in Nguyen at Lemma 3.15, p. 17: the source says the pushout map of which a right deformation retract is a retract is right anodyne; it should be assumed that the retract is in the left class; affects a stated result.
- **Gap** in Nguyen at Prop. 3.16, p. 17: the source says the map lifted against is left anodyne; it should be assumed that the pulled-back map is in the left class; affects a stated result.
- **Misprint** in Nguyen at Def. 2.7, p. 4: the source says, in the third condition, an operation indexed by the map itself; it should be the operations `∂₀ ⊠ j` and `∂₁ ⊠ j`; affects nothing.
- **Misprint** in Nguyen at Def. 2.11, p. 5: the source says the class of right anodyne extensions in the three axioms for a left class; it should be the left class throughout; affects nothing.
- **Misprint** in Nguyen at Lemma 2.22, p. 8: the source says the first homotopy has ends `v` and `w` when introducing the second; it should be the second homotopy `k`; affects nothing.
- **Misprint** in Nguyen at Lemma 3.8, p. 16: the source says a final cofibration is a trivial cofibration with fibrant domain over its target; it should be fibrant codomain, as Lemma 2.31 requires; affects nothing.
- **Misprint** in Nguyen at 2.27, p. 10: the source says right fibrations with right fibrant domain; it should be right fibrant codomain, as in Prop. 2.29; affects nothing.

## For the human reviewers

- **Scope.** The source with the largest share of the locators (Nguyen, about 27 of 50) is cited in its arXiv version 1 only; the README gives no journal reference. Cisinski and Olschok are refereed.
- **Licence.** The copy of Cisinski's book linked in the References (the author's page) is stated there to be free for personal use and not for derivative works. No passage of it was found reproduced in the roadmap.
- **Order.** Pull request #2269 carries folders named `ModelCategories` and `KanQuillen` in the same family; this pull request's description says the series is to supersede it. Which of the two merges is a decision outside this review.
- **Order.** Pull request #2270 (Part InfinityCategoryFoundations, Layer 6) plans the covariant and contravariant model structures over a simplicial set by Lurie's route; the description says a rework of it will build on this series. No object is shared at present.

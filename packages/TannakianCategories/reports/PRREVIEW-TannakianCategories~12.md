# Review of TannakianCategories (pull request #6890 at 1f091b8)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 316 changed lines since `65685a0`. Layer 6 was read again in full against the pinned Tau Ceti, ReductiveGroups and JetSchemesAndArcSpaces on main, Milne's notes and EGNO; both findings of the previous review are repaired and the mathematics of the layer is sound, but `Suggested.lean` no longer parses: the docstring of the new `stalk_faithful` stands before `open TopologicalSpace in`, so the targeted build fails. One finding (a two-line reordering repairs it), two small corrections and two format notes; nothing is left for a human to decide beyond the final approval.

## R01 (P1) — `Suggested.lean` does not build: the docstring of `stalk_faithful` is placed before `open TopologicalSpace in`

The acceptance test of the roadmap must elaborate at the pins with `sorry` as its only warning, and at this head it stops with a parse error. A docstring must be followed directly by the declaration it documents; in `TauCetiRoadmap/TannakianCategories/Suggested.lean`, lines 202–207, it is followed by the command `open TopologicalSpace in`. Running `lake env lean TauCetiRoadmap/TannakianCategories/Suggested.lean` gives

    Suggested.lean:205:70: error: unexpected token 'open'; expected 'lemma'

The smallest change: put `open TopologicalSpace in` on the line above the docstring (or drop it and write `TopologicalSpace.Opens X`). On a copy with the two swapped, the file elaborates with five `sorry` warnings and nothing else, and `#check @stalk_faithful` shows the statement of §6.3 with `[ConnectedSpace X]`, the point `x` and the field `k` all kept. The statement itself is right: neither `infer_instance` nor `constructor; simp` closes it, and the open-and-closed argument proves it (table below).

## C01 — The `*Needs:*` line of §6.1 cites "ReductiveGroups §1", which is a layer and not a section

ReductiveGroups has no section numbered 1: the comodule dictionary is its "Layer 1: representations = comodules", whose only numbered section is 1.1 (rational cohomology and induction), which §6.1 does not use. The prose of §6.1 and the supplier paragraph already say "ReductiveGroups Layer 1"; write the `*Needs:*` line (README line 817) the same way, so that a reader and the dependency tools land on the layer.

## C02 — The description says elaboration of the new declarations "is not yet verified"; at this head it fails

The sentence "Native elaboration of the new aliases and faithful-stalk target is not yet verified: matching pinned Comodule.Equivalence and LocallyConstant.Module artifacts are missing" describes an earlier state. Both modules build at the pin, the two aliases and the two definitions elaborate, and the theorem fails only by the misplaced docstring of R01. After the repair the text that would be right is: "`Suggested.lean` elaborates at the pins with `sorry` as its only warning; it gains two aliases, two definitions and the theorem `stalk_faithful`."

## N01 — Four new Lean names are absent from the README, and several library names are written without their namespace

`RationalRep`, `FiniteRationalRep`, `finiteLocalSystemProperty` and `FiniteLocalSystems` appear nowhere in the README, so the prose of §§6.1 and 6.3 cannot be matched to them; one clause in each section would do. `HopfAlgebra.PointRepresentation.ofComodule_tensor` is `TauCeti.HopfAlgebra.PointRepresentation.ofComodule_tensor`, and `Sheaf.IsLocallyConstantIn` is `CategoryTheory.Sheaf.IsLocallyConstantIn`.

## N02 — Layer 6 still addresses an implementer in places

The Checks now carry the label and bullets of Layers 0–5, but sentences such as "Consume these formulas … rather than restating them as new construction targets", "These are supplied coaction/equation theorems, not new construction targets here" and "remain targets" describe the history of the text. Stating what is cited and what is proved, as Layers 0–5 do, would read as timeless.

## Verified sound

Previous findings, at this head:

- R01 (dictionary restated): repaired. §6.1 now reads "Consume the native `TauCeti.PointRepresentationCat k H`… no second point-action category is constructed here", cites the two pinned equivalences and ReductiveGroups Layer 1, and uses the pin's convention `A⊗_k V`; `RationalRep` is now `TauCeti.PointRepresentationCat`, and `RationalRep k H ≌ TauCeti.ComoduleCat k H` is inhabited by the pinned equivalence on a scratch copy.
- R02 (descent and jets restated): repaired. §6.2 cites `DirectLimit.instHopfAlgebra`, the three pinned descent theorems and JetSchemesAndArcSpaces §§1.1, 1.4–1.5, 3.2, 5.1–5.2, and keeps only the limit of point groups, the stage-wise category and the power-series application.
- C01 (nonempty index): repaired ("small **nonempty directed preorder**").
- C02 (no theorem uses the definitions): repaired in substance (`stalk_faithful` is stated and listed in the docstring), but the repair broke the build (R01).
- C03 (EGNO locators): repaired; Example 5.1.4 is cited at the stalk paragraph, Milne at the dictionary and the `𝔾_a` paragraph, and the reference entry says what Examples 2.3.5 and 2.3.13 do and do not state.
- N01 (guide stops at Layer 5): repaired. N02 (voice): partly (N02 above).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §6.1 action `ρ_A(g)(a⊗v)=Σ a g(v₁)⊗v₀` | pin's `ofComodule_action_tmul`; `H=k` | pin: `a • comm((id⊗x)(ρ v))` = same formula; `H=k`: trivial action | agrees with pin | none |
| §6.1 flip is a comodule map iff `H` commutative | `δ(v⊗w)` then flip vs flip then `δ` | `…⊗v₁w₁` vs `…⊗w₁v₁` | true | none |
| §6.1 all-object category abelian, forgetful exact | pin `Comodule/Abelian.lean` | needs `Module.Flat R C`; automatic over a field | true | none |
| §6.1 `𝔾_a`, char 0: finite-dim rep is `exp(tN)` | Milne VIII Ex. 2.1; `N²=0` | `ρ(s)ρ(t)=1+(s+t)N+stN²=1+(s+t)N`; `φ₁ⁿ=n!φₙ` forces nilpotent | true, source supports | none |
| §6.1 Check over `ℚ(i)` | additive polynomial `ct` at `1`, `i` | `c=1`; `ci=−i` gives `c=−1` | not rational: true | none |
| §6.1 retained targets vs pin | search for monoidal structure on `ComoduleCat`, `PointRepresentationCat`; `𝔾_a` classification | none found; only finite monoidal instances (`Comodule/Monoidal.lean`) | not duplicated | none |
| §6.2 `G_H(A)≅lim G_{H_i}(A)` | Hom out of a colimit; one-element index | `Hom(colim H_i,A)=lim Hom(H_i,A)`; one index: identity | true | none |
| §6.2 pinned descent premises | the three declarations | `[Nonempty ι] [Module.FinitePresentation R M]`; `[Module.Finite R M]`; `[Module.Finite R M]` | as the README says | none |
| §6.2 stage-wise category ≌ finite `H`-comodules | faithfulness; non-injective transitions | corestriction keeps the linear map, so eventual equality is equality; essential surjectivity and fullness by the pinned descent | true | none |
| §6.2 injective transition ⇒ fully faithful corestriction | `(1⊗φ)(δf−(f⊗1)δ)=0` over a field | `1⊗φ` injective, so `f` is a comodule map | true | none |
| §6.2 Check `α₂` over `𝔽₂` | `(t+at²)²` mod `t³`; `(x₀+x₁t+x₂t²)²` | `t²≠0` for `a=0,1`; relations `x₀²` at order 1, `x₀²,x₁²` at order 2, so `x₁²↦0` | no lift, not injective: true | none |
| §6.2 `A↦G(A[[t]])` as the colimit | JetSchemesAndArcSpaces §1.5 | arc algebra = directed colimit of jet algebras, points in `T⟦u⟧` | supplied | none |
| §6.3 / `stalk_faithful` | connected `X`; two points; `V` infinite-dim | map of constant sheaves with `V` finite = locally constant `U→Hom(V,W)`; zero locus of stalks open and closed; two points: `(0,f)` has zero stalk at `a` | true with `ConnectedSpace`; fails without | R01 (build only) |
| §6.3 `End(𝟙)=k`, circle Check | locally constant functions on connected `X`; monodromy `λ`, `[[1,1],[0,1]]` | `k`; rank-one pairwise non-isomorphic; unipotent block not diagonalisable | true | none |
| `stalk_faithful` one-tactic probe | `infer_instance`; `constructor; simp` | instance not found; goal unsolved | not padding | none |
| `finiteLocalSystemProperty`, `FiniteLocalSystems`, `RationalRep`, `FiniteRationalRep` | `#check` on a scratch copy | binders `C J k`, sheafification instance, `k H` and Hopf instance all kept | elaborate | N01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.1 | ReductiveGroups §1 (Layer 1) | Layer 1 on main | yes: it consumes `TauCeti.pointRepresentationCategoryEquivalence` and owns the known-group transport and filtered-union items | written as a section (C01) |
| §6.2 | JetSchemesAndArcSpaces §1.1 | yes, on main | yes: jet algebra, universal property, presentation | – |
| §6.2 | JetSchemesAndArcSpaces §1.4 | yes | yes: truncations, constant jets | – |
| §6.2 | JetSchemesAndArcSpaces §1.5 | yes | yes: arc algebra as directed colimit, points in power series | – |
| §6.2 | JetSchemesAndArcSpaces §3.2 | yes | yes: truncations formally smooth when the algebra is | – |
| §6.2 | JetSchemesAndArcSpaces §5.1 | yes | yes: jet group schemes, Hopf algebra for finitely presented `H`, truncations are homomorphisms | – |
| §6.2 | JetSchemesAndArcSpaces §5.2 | yes | yes: exactness of truncation on points of affine `T` for smooth `G` | – |

- Source locators checked against the text: 5 (Milne, *Basic Theory of Affine Group Schemes*, VIII Example 2.1, p. 113, MilneAGS lines 4258–4283; VIII Proposition 6.1, pp. 118–120, MilneAGS lines 4540–4628; EGNO Examples 2.3.5 p. 27, 2.3.13 p. 29, 5.1.4 p. 91, EGNO lines 1742, 1841, 4771).
- Library declarations opened at the pin: 13 (`PointRepresentationCat`, the two category equivalences, `ofComodule_action_tmul`, `ofComodule_tensor`, the finite monoidal, symmetric and rigid instances, `ComoduleCat` abelian, `DirectLimit.instHopfAlgebra`, the three descent theorems, `FGComoduleCat.corestrict`, `Sheaf.IsLocallyConstantIn`, `HopfAlgebra.pointsFunctor`).
- Cross-roadmap sections resolved on main: 7 (table above); neither supplier cites this roadmap.
- Record: the README at the merge base has 6 layers; the head keeps every layer and numbered section and adds Layer 6. No change outside the folder.
- Dependency check: `depcheck: 45 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: the targeted build fails (R01, confirmed by elaboration); the others passed. A scratch copy with the docstring moved elaborates with `sorry` as its only warning.
- Downstream use: not repeated (a review of the change); the statements the roadmap exists for are untouched.
- Overlap check: read NonsymmetricTannakaReconstruction, TensorFibreFunctorsAndReconstruction, HopfBraidingAndDoubles, ReductiveGroups, JetSchemesAndArcSpaces; shared objects: the point-representation/comodule dictionary (owner Tau Ceti and ReductiveGroups Layer 1, cited), jet and arc groups (owner JetSchemesAndArcSpaces, cited). TannakaDualityForStacks, GenericQuantumGroupTensorCategories and DeligneInterpolationCategories are open pull requests whose scope was not read: ownership against them was not checked.

Source independence: changed passages only; 6 passages compared with 2 sources (Milne's notes, EGNO), none shared; largest share of the new locators EGNO, 3 of 8; contents compared with EGNO for the added Layer 6: independent (its three sections draw on two examples of §2.3 and one of §5.1, not on a run of sections).

Research link: The roadmap is the general Tannakian theory of Deligne, *Catégories tannakiennes* (1990) and Deligne–Milne (1982), with the internal characterisations of Deligne and of Coulembier–Etingof–Ostrik (2023); Layer 6 adds the standard examples of EGNO (2015), Examples 2.3.5, 2.3.13 and 5.1.4. Rests on the README's summary and references and on EGNO as read.

Scope: mainstream mathematics — Layer 6 states textbook material: Etingof–Gelaki–Nikshych–Ostrik, *Tensor Categories*, American Mathematical Society, 2015 (AMS notice read in the authors' final version); Milne, *Algebraic Groups*, Cambridge University Press, 2017 (venue not opened), beside Milne's 2012 course notes (author's page, unrefereed). No source is the pull request author's.

## Not verifiable

- Milne, *Algebraic Groups* (2017), Chapter 4(a), Remark 4.1: the book was not opened; that the pinned files cite it was checked in their docstrings.
- SGA 4, Exposé IX, §2 and the Stacks Project, Section 59.64 (cited in the references for locally constant sheaves): not opened in this round.
- The description's sentence that "scoped graph and whitespace checks pass" and that an archive "has 43 verified members": nothing in the folder records them.

## Source issues

- **Misprint** in MilneAGS at Chapter VIII, Example 2.1, p. 113: the source says that the maps satisfy `r(t+t') = r(t) + r(t')`; it should be the composite `r(t+t') = r(t) ∘ r(t')`; affects nothing.
- **Error** in EGNO at Example 5.1.4, p. 91: the source says that for a Hausdorff space the fibre functor on local systems is identified with the forgetful functor on representations of the fundamental group; it should be assumed that the space is locally path-connected and semilocally simply connected; affects nothing.

## For the human reviewers

- none

# Review of TensorMoritaAndCentres (pull request #6631 at 82b64ea)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 589 changed lines since `5ef5b07`. Every added or changed passage (§§0.3, 1.3, 2.3, 2.4, 3.4, Layer 4, the conventions, the contracts and the seven Lean declarations) was checked against EGNO at its locators, against the suppliers as they are on main, and against the pinned libraries. Five findings need changes: the opposite-dual of 4.2 is built with the other dual than the remark of EGNO it cites; three sections state again what a supplier or a consumer roadmap already owns (finite Eilenberg–Watts in 0.3, the pointed module classification in 4.5, the unit blocks in 2.3); and 4.1 uses a multitensor Deligne product its supplier builds only for simple units. There are five small corrections and two format notes, none blocking; nothing is left for a human to decide beyond one observation on the order of Layer 4.

## R01 (P2) — The opposite-dual of 4.2 uses the left dual where EGNO Remark 7.1.5 uses the right dual, and conversely, so it is not the bimodule the section cites

In a rigid category that is not pivotal the two choices give different actions on `M^op` (they differ by the double-dual twist), so an implementer who follows the displayed formulas builds a bimodule other than the `M∨` of Exercise 7.4.4, and every later comparison with the source is off by that twist.

The section fixes `D_pre(X)` by an evaluation `D_pre(X)⊗X→𝟙` and `D_post(X)` by `X⊗D_post(X)→𝟙`, and sets `d⊲m^op=(m⊳D_pre(d))^op`, `m^op⊳c=(D_post(c)⊲m)^op` (lines 516–517). EGNO Definition 2.10.1 gives the left dual `X*` the evaluation `X*⊗X→𝟙` and Definition 2.10.2 gives the right dual `*X` the evaluation `X⊗*X→𝟙` (EGNO line 2431–2441); so `D_pre(X)=X*` and `D_post(X)=*X`. Remark 7.1.5 (EGNO line 6671–6678) defines the left action on the dual of a right module by `X⊙M=M⊗*X` and the right action on the dual of a left module by `N⊙X=X*⊗N`: the right dual where 4.2 has `D_pre`, the left dual where it has `D_post`. The Mathlib names in the section agree with its own evaluations (`leftDual X` has evaluation `X⊗ᘁX→𝟙`, `rightDual X` has `Xᘁ⊗X→𝟙`, `Mathlib/CategoryTheory/Monoidal/Rigid/Basic.lean`), so the mismatch is with the source, not with the library. The pointed Check cannot see it: both duals of a label are its inverse.

Smallest change: exchange `D_pre` and `D_post` in the two object formulas, in the two reversed tensor comparisons and in the commuting constraint, so that the formulas are those of Remark 7.1.5. If the other dual is intended, say so in the section, name it (the action by the right adjoints of the original action functors, where the source uses the left adjoints), and state the comparison with the source's `M∨` as a twist by the double dual rather than citing Exercise 7.4.4 for it.

## R02 (P2) — Section 0.3 states the finite Eilenberg–Watts theorem again, which FiniteTensorAndExactModuleCategories §0.3 owns on main

Two roadmaps would each ask an implementer for the same theorem. FiniteTensorAndExactModuleCategories §0.3 (lines 99–106 on main) proves that a `k`-linear functor `A-mod → B-mod` of finite-dimensional module categories is right exact iff it is `V⊗_A−` for a finite `(B,A)`-bimodule `V`, with `V=F(A)`, finite free presentations and transformations, and its contracts say "the finite Eilenberg–Watts theorem is owned by 0.3 here". The first paragraph of 0.3 of this roadmap (lines 82–91) is that statement for `B=A`: the equivalence `V ↦ V⊗_A−`, the inverse by evaluation at `A`, the presentation comparison and the transformations. Its *Needs* line cites §0.1 and the libraries only.

Smallest change: take the functor–bimodule equivalence on finite-dimensional modules from FiniteTensorAndExactModuleCategories §0.3 (add it to the *Needs* line) and keep as this section's own targets what that section does not state: the monoidal comparison of `⊗_A` with source composition, the full subcategory of right-exact linear endofunctors with its monoidal closure, the all-module version with filtered colimits, the left/right adapters, and the action through a monoidal functor.

## R03 (P2) — Section 4.5 plans again, for ω=1, the classification that ConcreteFusionCategories §1.2 owns, and makes that consumer roadmap a supplier

ConcreteFusionCategories is a consumer of this roadmap: its §§1.3, 3.3, 4.1 and 4.2 cite TensorMoritaAndCentres §§0.1–0.2, 2.2–3.2. Section 4.5 now cites ConcreteFusionCategories §§1.1–1.2 in its *Needs* line (line 660), so the two roadmaps supply each other. The content overlaps as well: 4.5 proves that the simples of an indecomposable semisimple `Vec_G`-module category form `G/L`, recovers `ψ` from the action isomorphisms, and gives the change of stabiliser by conjugation (lines 619–658); ConcreteFusionCategories §1.2 on main proves "every indecomposable semisimple right Vec_G^ω-module category is M(H,ψ)", recovers `H` as a stabiliser and `ψ` from the action isomorphisms, and gives the equivalence criterion under conjugation, for every ω.

What 4.5 has that the other roadmap lacks is the cochain `Ψ` with values in `Fun(G/L,kˣ)`, its cocycle identity, the Shapiro comparison at cochain level with the representative formula, and the comparison with the `Rep_ψ(L)` of 4.4. Smallest change that keeps one direction of supply: state those in ConcreteFusionCategories, as a new section at the end of its Layer 1, where citing §§2.2 and 4.4 of this roadmap is in the existing direction; or keep here only the cochain-level statement for a given transitive `G`-set with scalar associators (the cocycle identity, the restriction `ψ(l,l')=Ψ(l,l',L)`, the reconstruction from representatives), without the exhaustion theorem, the equivalence classification or the comparison with `A(H,ψ)`, and without citing ConcreteFusionCategories.

## R04 (P2) — Section 2.3 proves the unit-block decomposition that the pull request now takes from FiniteTensorAndExactModuleCategories §0.6

The description declares the open revision of FiniteTensorAndExactModuleCategories as a dependency that merges first, and 4.3 and the supplier contracts cite its §0.6 for "unit/block decomposition and actions". That section proves semisimplicity of the unit, `𝟙_i⊗𝟙_j=0` for `i≠j`, the blocks `C_ij` with their products and duality, that each `C_ii` is a finite tensor category, and that `C` is indecomposable iff every `C_ij` is nonzero. The third paragraph of 2.3 (lines 273–278) asks for the same: "construct its simple unit summands 𝟙_i … Prove semisimplicity of End(𝟙), orthogonality 𝟙_i⊗𝟙_j=0 for i≠j, and nonvanishing of all blocks E_ij … each E_ii is a finite tensor category". Within one pull request the blocks then have two owners.

Smallest change: in 2.3 take the unit summands, orthogonality, the blocks, the tensor structure of `E_ii` and the nonvanishing criterion from FiniteTensorAndExactModuleCategories §0.6 (add it to the *Needs* line), and keep as targets of 2.3 what §0.6 does not state: exactness of `E_ij` as an `E_ii`–`E_jj` bimodule category, the column module, and the equivalences `E_jj^rev≃(E_ii)*_(E_ij)`.

## R05 (P2) — Section 4.1 acts by the multitensor category `C⊠C^rev`, but the cited §0.4 gives the Deligne product a monoidal structure only for finite tensor categories

The statement is for "a finite multitensor category C" and its product formula `(X⊠Y)⊗(X'⊠Y')=(X⊗X')⊠(Y'⊗Y)` presupposes that `C⊠C^rev` is a multitensor category. FiniteTensorAndExactModuleCategories §0.4 (lines 118–126 on main) says "For finite tensor categories give the product its componentwise monoidal structure, rigid duals and simple unit", and that roadmap's conventions define a finite tensor category with a simple unit. For `C=Vec⊕Vec` the acting category has a unit with four summands and is not covered. EGNO Proposition 4.6.1 states the multitensor case.

Smallest change: add to 4.1 the construction of the componentwise monoidal and rigid structure on `C⊠C^rev` for multitensor `C` as a target of this section (EGNO Proposition 4.6.1), or state 4.1 for finite tensor categories and the multitensor case as its extension with that construction named.

## C01 — Section 4.6 and ConcreteFusionCategories §3.3 both identify module structures on `Vec` with fibre functors, and the scope paragraph does not say which owns it

ConcreteFusionCategories §3.3 on main has "Identify rank-one module categories with fibre functors: a choice of linear equivalence N≃Vec transfers a left action to an exact faithful strong monoidal functor C→Vec, and conversely", with the change of equivalence. Section 4.6 states the same correspondence for every finite tensor category. The general statement belongs here, in the supplier; a clause in `## Scope and ownership` saying that this roadmap owns the correspondence for finite tensor categories and that ConcreteFusionCategories §3.3 is its fusion instance would tell a reader which to implement. The same paragraph names none of Layer 4 or §0.3 among what the roadmap owns.

## C02 — Both sorried theorems of `Suggested.lean` hold by `rfl`, and the file states no headline

`sourceEndTensor_obj` and `sourceEndTensorHom_app` each close with `rfl` on a copy of the file; `tensoringLeftSourceMonoidal` is `infer_instance`; the other four declarations are abbreviations of Mathlib definitions. As targets they ask an implementer for nothing. If the two theorems are sanity checks that the monoidal opposite gives source composition, mark them as such (or prove them by `rfl` so that no `sorry` remains); the comparison they stand for, that `V ↦ V⊗_A−` is monoidal into `SourceEndofunctors`, is the statement worth having. The module docstring still describes a file that declares nothing: it would say that §0.3 and Layer 4 are represented only by these convention checks, and why their equivalences are not stated.

## C03 — Three declarations that 0.3 calls native are not in the pinned Tau Ceti

Lines 129–132 ask to reuse "the native `TauCeti.ModCat.Bimod.eilenbergWatts`, `tensorLeftEilenbergWattsIso` and `eilenbergWattsTensorLeftIso`". None of the three names occurs in the pinned Tau Ceti (`TauCeti/CategoryTheory/Preadditive/ModCat/Bimod/` has `Assoc`, `Basic`, `Hom`, `Lift`, `Submodule`, `Tensor`, `Tor` and no Eilenberg–Watts file) or in the pinned Mathlib, so a reader who searches at the pin finds nothing. The description says they are on a later Tau Ceti. Either describe the comparison in prose (the preadditive-module Eilenberg–Watts equivalence and its tensor comparison, to be specialised to one object), or say in the sentence that the names are those of a later Tau Ceti than the pin.

## C04 — The description describes several earlier heads and omits §2.4 and the new suppliers

"TensorMoritaAndCentres §§1.3, 2.3, 3.4 specify …" leaves out §2.4, the general multitensor exchange. "The §§4.1–4.3 extension preserved all 14 previous numbered statements and Suggested.lean are preserved verbatim", "This README-only extension", "all Lean remain unchanged" and "Latest head 82b64ea6 is README-only" are each about one commit; against `main` the pull request adds twelve sections, a new Layer 4 and seven Lean declarations. "The new suppliers exist in main" does not name them: InductionRestriction §§7.2–7.3, CohomologyOfGroups §§1.4 and 6.1, ConcreteFusionCategories §§1.1–1.2. Text that would be right: one paragraph listing the sections added (§§0.3, 1.3, 2.3, 2.4, 3.4, 4.1–4.6), the three suppliers added, the seven declarations added to `Suggested.lean`, and the dependency on the open revision of FiniteTensorAndExactModuleCategories for §0.6. The title names none of Layer 4.

## C05 — The *Needs* line of 2.3 still omits §3.1, which supplies the dimension equality its exchange theorem uses

The route through EGNO Corollaries 6.3.5–6.3.6 needs `FPdim(C*_M)=FPdim(C)` first (the proof of Theorem 7.17.4 opens with it, from Corollary 7.16.7), which in this roadmap is the Morita-dual invariance of 3.1. Adding §3.1 for the exchange theorem creates no cycle: 3.1 needs Layer 0, §§1.1–1.2 and 2.1–2.2.

## N01 — The supplier contracts do not list three roadmaps that Layer 4 cites

`## Exact supplier contracts` has no entry for InductionRestriction (§§7.2–7.3, used by 4.4) or CohomologyOfGroups (§§1.4, 6.1, used by 4.5), and none for ConcreteFusionCategories while 4.5 cites it.

## N02 — Library names without their namespace, and process wording in two docstrings

`IsProjectiveRep.tensorProduct` and `IsProjectiveRep.comp` in 4.4 are `TauCeti.IsProjectiveRep.tensorProduct` and `TauCeti.IsProjectiveRep.comp`; `curriedActionMop` and `actionOfMonoidalFunctorToEndofunctorMop` in 0.3 live in `CategoryTheory.MonoidalCategory.MonoidalLeftAction`. The docstring of `tensoringLeftSourceMonoidal` ("These are suggested forms, never an exhaustive checklist … Only the two displayed component theorem proofs remain admitted here") describes the state of the file rather than the mathematics. The seven Lean names appear nowhere in the README.

## Previous findings

The previous review (of `2727390`) had no finding. Its remarks at this head:

- C01 (the *Needs* line of 2.3 omits §3.1) — not repaired: the line reads "§§1.1–1.2, 2.2; FiniteTensorAndExactModuleCategories §§0.1, 0.3, 0.5, 2.1–2.2, 3.2". Written again as C05.
- C02 (the description omits §2.4) — not repaired: "TensorMoritaAndCentres §§1.3, 2.3, 3.4 specify". Written again in C04.
- C03 (unit blocks stated here and in the open revision of FiniteTensorAndExactModuleCategories) — changed: this head cites that revision's §0.6 in 4.3 and declares the dependency, so the copy in 2.3 is now R04.
- N01 (two block statements are exercises in EGNO) — not repaired: "(EGNO Theorem 4.3.1, Remark 4.3.4)"; it falls away if 2.3 cites §0.6, which gives the exercise numbers.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.3 `A-bimod ≃ End_re(A-mod)`, monoidal for `F∘G` | `A=k`; `A=k²` with matrix-unit bimodules `E₁₂,E₂₁`; `A=k[ε]/(ε²)`, `V=A/(ε)` | `F_V∘F_W(X)=V⊗_A(W⊗_A X)=(V⊗_A W)⊗_A X`; `E₁₂⊗E₂₁=E₁₁≠E₂₂=E₂₁⊗E₁₂`; `V⊗(εA→A)` is zero on a nonzero injection | true; EGNO 2.5.3–2.5.5 state it | R02 (owner of the first part) |
| 0.3 action through a strong monoidal `F` | `F=id`; `FGModuleCat k → ModuleCat k` | `(X⊗X')⊲Y=F(X⊗X')⊗Y → (FX⊗FX')⊗Y → FX⊗(FX'⊗Y)` uses `μ⁻¹` then `α`; `actionObj V W = V.obj ⊗ W` by `rfl` at the pin | true; EGNO 7.4.7, 7.4.8, 7.4.13 | none |
| Lean `sourceEndTensor_obj` | `rfl` probe | `(mop F ⊗ mop G).unmop = G ⋙ F`, object `F(G X)` | closes by `rfl` | C02 |
| Lean `sourceEndTensorHom_app` | `rfl` probe | `β ◫ α` at `X` is `α.app (G X) ≫ F'.map (β.app X)` | closes by `rfl` | C02 |
| 1.3 `α⁺, α⁻ : C → C*_M` monoidal with tensorator `m⁻¹` | hexagon on `X X' Y` | `+`: `(c_{X,Y}⊗1)(1⊗c_{X',Y})=c_{X⊗X',Y}`; `−`: `(c_{Y,X}⁻¹⊗1)(1⊗c_{Y,X'}⁻¹)=c_{Y,X⊗X'}⁻¹` | both monoidal from `C`; formulas are EGNO (8.20) | none |
| 2.3 unit blocks | against §0.6 of the open revision | same six statements on each side | duplicated | R04 |
| 4.1 `(X⊠Y)⊲Z=(X⊗Z)⊗Y` | pointed labels `x,x',y,y',z`; `C=Vec⊕Vec` | both bracketings give `x x' z y' y`; unreversed product gives `x x' z y y'`; unit of `C⊠C^rev` has 4 summands | action law true; acting category not supplied for nonsimple unit | R05 |
| 4.2 opposite-dual | evaluation directions; pointed labels | README: `d⊲m=m⊳d*`, EGNO: `m⊗*d`; README `m⊳c=*c⊲m`, EGNO `c*⊗m`; pointed: `c⁻¹md⁻¹` either way | a valid bimodule, not the cited one | R01 |
| 4.3 block actions | `Mat_n(Vec)`; `Vec⊕Vec` | `(i,j)(k,l)=δ_{jk}(i,l)`; `(k,k)(i,j)=0` for `k≠i`; cross blocks zero | true | none |
| 4.4 `Rep_ψ(L)` exact over `Rep_k(G)` | `ψ=1`; char `p`, `G=L=C_p`; the map `e_l⊗v ↦ e_l⊗ρ_N(l)⁻¹v` | factor set `1·ψ=ψ`; `ρ_N(l'l)⁻¹ρ_N(l')=ψ(l',l)ρ_N(l)⁻¹`, so the map intertwines the diagonal and the twisted-free action | true; EGNO 7.4.9, Cor. 7.12.20 | none |
| 4.5 pentagon as `Ψ(gh,t,b)Ψ(g,h,b)=Ψ(g,ht,b)Ψ(h,t,g⁻¹b)` | `m(g,h,tz)m(gh,t,z)=m(h,t,z)m(g,ht,z)` with `b=ghtz` | both sides agree after `m(g,h,z)=Ψ(g,h,ghz)`; it is `dΨ=1` for `(g·f)(b)=f(g⁻¹b)` | true; shift as EGNO 7.4.10 | R03 (owner) |
| 4.5 reconstruction `Ψ(g,h,b)=ψ(a(g,g⁻¹b),a(h,h⁻¹g⁻¹b))` | `x=a(g,htc)`, `y=a(h,tc)`, `z=a(t,c)`; `b=L` | `ψ(xy,z)ψ(x,y)` against `ψ(x,yz)ψ(y,z)`; `Ψ(l,l',L)=ψ(l,l')` since `r(L)=e` | cocycle, restricts to `ψ` | none |
| 4.6 module structures on `Vec` ↔ fibre functors | `C=Vec`; `C=Rep_k(G)` | tensorator `F(X)⊗F(Y)→X⊲(Y⊲k)→(X⊗Y)⊲k` has the stated source and target; `Fun_{Rep G}(Vec,Vec)≃Vec_G` has `|G|` simples, `End_re(Vec)=Vec` has one | true; EGNO 7.4.6 | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | (none) | — | — | should cite FiniteTensorAndExactModuleCategories §0.3 (R02) |
| 1.3 | FiniteTensorAndExactModuleCategories §§1.1, 2.2 | yes | yes: actions and module functors, exactness | |
| 2.3 | FiniteTensorAndExactModuleCategories §§0.1, 0.3, 0.5, 2.1–2.2, 3.2 | yes | yes | as in the previous review; §0.6 missing (R04) |
| 2.4 | FiniteTensorAndExactModuleCategories §§0.1, 0.3, 2.1–2.2, 3.1–3.2 | yes | yes | as in the previous review |
| 3.4 | FiniteTensorAndExactModuleCategories §§0.1, 0.4–0.5, 2.1, 3.2 | yes | yes | as in the previous review |
| 4.1 | FiniteTensorAndExactModuleCategories §§0.2, 0.4, 1.1 | yes | §0.4 no: monoidal product only for simple units | R05 |
| 4.2 | FiniteTensorAndExactModuleCategories §§0.2, 1.1 | yes | yes: duality, module coherence | |
| 4.3 | FiniteTensorAndExactModuleCategories §§0.2, 1.1 | yes | yes | |
| 4.3 | FiniteTensorAndExactModuleCategories §0.6 | only at the head of its open revision, which the description declares as a dependency | yes: unit summands, blocks, products | not on main |
| 4.4 | FiniteTensorAndExactModuleCategories §§1.1, 2.1 | yes | yes: coherence, projectivity criterion | |
| 4.4 | InductionRestriction §§7.2–7.3 | yes | yes for the factor-set and twisted-algebra dictionary; the tensor and inflation theorems are pinned Tau Ceti declarations, not named in those sections | N02 |
| 4.5 | ConcreteFusionCategories §§1.1–1.2 | yes | yes: `A(H,ψ)`, exhaustion, equivalence | a consumer of this roadmap (R03) |
| 4.5 | CohomologyOfGroups §§1.4, 6.1 | yes | yes: Shapiro as restriction then evaluation at 1; normalized cochains | |
| 4.6 | FiniteTensorAndExactModuleCategories §§0.2, 1.1 | yes | yes | |

- Source locators checked against the text: 16 in EGNO (Example 2.3.12, Example 2.5.3, Proposition 2.5.4, Remark 2.5.5, Definitions 2.10.1–2.10.2, Proposition 4.6.1, Remark 7.1.5, Examples 7.4.1, 7.4.2, 7.4.5, 7.4.6, 7.4.7, 7.4.9, 7.4.10, 7.4.13, Exercises 7.4.4, 7.4.8, 7.4.11, Remark 7.4.12, Corollary 7.12.20, (8.20), Proposition 8.7.1, Remark 8.7.2); printed pages 132, 136, 137, 158 agree. EGNO line 1831, 2023–2040, 2431–2441, 6671–6678, 6841–6929, 7935–7937, 10381–10400.
- Seeded sample: 0.3, 1.3, 2.3, 2.4, 3.4, 4.2, 4.3, 4.4 fall in the change and were checked (2.3, 2.4 and 3.4 are word for word the text the previous review checked); 0.1, 0.2, 1.1, 2.1, 2.2, 3.1, 3.3 are untouched and unaffected.
- Library declarations opened at the pin: `MonoidalCategory.selfLeftAction` (`Mathlib/CategoryTheory/Monoidal/Action/Basic.lean`), `curriedActionMop`, `curriedActionMopMonoidal`, `actionOfMonoidalFunctorToEndofunctorMop` (`Mathlib/CategoryTheory/Monoidal/Action/End.lean`), `ModuleCat.isFG` (`Mathlib/Algebra/Category/FGModuleCat/Basic.lean`), `leftDualTensorIso`, `rightDualTensorIso`, `ExactPairing` (`Mathlib/CategoryTheory/Monoidal/Rigid/Basic.lean`), `groupCohomology.coindIso` (`Mathlib/RepresentationTheory/Homological/GroupCohomology/Shapiro.lean`), `Rep.resFunctor`, `TauCeti.IsProjectiveRep.tensorProduct` and `.comp` (`TauCeti/RepresentationTheory/ProjectiveRepresentation/Basic.lean`). Absent: the three Eilenberg–Watts names (C03).
- Record against the merge base: no layer, section or item removed or retitled; twelve headings added (0.3, 1.3, 2.3, 2.4, 3.4, Layer 4 with 4.1–4.6). The ten removed lines are rewrapped sentences, narrowed *Needs* lines and the `import Mathlib` header.
- Automatic checks: all passed. Dependency check: `depcheck: 39 roadmaps, 127 edges, 0 problem(s)`; it reports no UPWARD or CYCLE line, and the mutual citation of R03 is acyclic section by section (ConcreteFusionCategories §§1.1–1.2 do not need this roadmap). `Suggested.lean` elaborates with two `sorry` warnings and nothing else; `#check` of `finiteVectorAction` matches the README (acting category finitely generated, target all modules), and no declaration lost a binder. One-tactic probe: both theorems close by `rfl` (C02). No change outside the two folders of the pull request.
- Overlap check: read FiniteTensorAndExactModuleCategories (main and its open revision), ConcreteFusionCategories (main), FusionExtensionsAndBrauerPicard (this pull request); finite Eilenberg–Watts: owner FiniteTensorAndExactModuleCategories §0.3 (R02); unit blocks: owner FiniteTensorAndExactModuleCategories §0.6 of the open revision (R04); pointed module classification: owner ConcreteFusionCategories §1.2 (R03); fibre functors and rank-one modules: shared with ConcreteFusionCategories §3.3, general statement here (C01); induction functors: owner here, FusionExtensionsAndBrauerPicard §0.3 consumes §1.3.
- Downstream use: FusionExtensionsAndBrauerPicard §0.3 (the two induction functors of a braided action), 4 clauses: braided finite tensor `C` → Mathlib `BraidedCategory` with FiniteTensorAndExactModuleCategories conventions; nonzero exact module `M` → FiniteTensorAndExactModuleCategories §2.1; `Fun_C(M,M)` monoidal → §1.1 here; `α⁺, α⁻` with tensorators → §1.3 here.

Source independence: 7 passages compared with 1 source (changed passages only), none shared; largest share EGNO, 31 of 41 source mentions; contents compared with EGNO §7.4 because a layer is added: sections 4.1–4.5 take up Examples 7.4.2, 7.4.4, 7.4.5, 7.4.9, 7.4.10 in the source's order, 4.6 (7.4.6) and 0.3 (7.4.1, 7.4.7, 7.4.13) do not, and each section's scope is far wider than its example; the edges 4.1→4.3 and 4.4→4.5 force part of the order: independent.

Research link: Sections 2.3, 2.4 and 3.4 are the duality and Lagrange theorems of Etingof–Ostrik as presented in Etingof–Gelaki–Nikshych–Ostrik (2015) §7.17; 1.3 is the α-induction of §8.7 there, used for Picard groups of braided categories; Layer 4 is the standard stock of module categories of §7.4. Rests on the README's sources and EGNO's notes to Chapters 7 and 8.

Scope: mainstream mathematics — every added section is stated in Etingof, Gelaki, Nikshych, Ostrik, *Tensor Categories*, Mathematical Surveys and Monographs 205, American Mathematical Society, 2015 (publisher read from the text's own page footers); no source is the pull request author's.

## Not verifiable

- The general multitensor exchange of 2.4: EGNO asserts it without proof; unchanged since the previous review, which checked the route on four instances.
- Whether the three Eilenberg–Watts declarations exist on a later Tau Ceti, as the description says: only the pin was read.
- [DSPS], [CSZ] and [OU] are cited only by untouched sections and were not opened.

## Source issues

- **Misprint** in EGNO at Exercise 7.4.11, p. 137: the source says the conjugated cocycle is `ψ(gxg⁻¹,gyg⁻¹)` for `x,y` in `L`, to be compared on `L′=gLg⁻¹`; it should be `ψ(g⁻¹xg,g⁻¹yg)` for `x,y` in `L′`; affects nothing.
- **Misprint** in EGNO at Example 7.4.6, p. 136: the source says, as the text reads, that the category of `C`-module endofunctors of `Vec` is `Vec`; it should be the category of endofunctors of Proposition 7.1.3, without module structure; affects nothing.

## For the human reviewers

- Layer 4 is a layer of examples whose sections 4.1–4.5 take up EGNO Examples 7.4.2, 7.4.4, 7.4.5, 7.4.9, 7.4.10 in that order (`TauCetiRoadmap/TensorMoritaAndCentres/README.md`, lines 463–675); the headline targets of Layers 0–3 do not use it.

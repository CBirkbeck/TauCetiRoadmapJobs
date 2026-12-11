# Review of EnrichedHomotopyTheory (pull request #5440 at 73d024a)
Folder: `TauCetiRoadmap/ModelCategoryTheory/EnrichedHomotopyTheory/`
**Verdict:** accepted

**Summary.** Accepted. The fourteen sampled sections agree with Muro, Berger–Moerdijk, Lurie, Guillou–May and Bergner at the cited numbers, the Lean headline (the model structure on simplicial categories) is correct as stated and elaborates with `sorry` as its only warning, and the supplier direction is clean. There are no findings. Two small corrections remain from the previous round: the README and the module docstring still say that four Tau Ceti declarations are not at the pinned revision, although the pin has them, and `Suggested.lean` justifies its vertex-level stand-ins by that absence. There are three format notes. Two ownership questions are left for the human reviewers.

## C01 — The README and the module docstring say four Tau Ceti declarations are not yet at the pinned revision, but the pinned Tau Ceti has all of them

An implementer reading the supplier contracts would take the carriers of the Conventions and of §2.2.2 to be unavailable. At the Tau Ceti revision that `lake-manifest.json` pins (`f98bd9c`), all are present: `TauCeti/CategoryTheory/Enriched/EnrichedCat.lean` declares the instance `CategoryTheory.EnrichedCat.category` (and `bicategory.strict`); `TauCeti/AlgebraicTopology/SimplicialCategory/HomotopyCategory.lean` declares `TauCeti.SimplicialHomotopyCategory` and `CategoryTheory.EnrichedFunctor.mapHomotopyCategory`; `TauCeti/AlgebraicTopology/SimplicialCategory/DwyerKan.lean` declares `CategoryTheory.EnrichedFunctor.IsDwyerKanEquivalence`. The file itself only elaborates because the first of these is at the pin.

Three places say otherwise: the scope section ("At Tau Ceti `main`, not yet at the pinned revision", lines 472–473, and "at Tau Ceti `main`", line 477), the subsection of the supplier contracts headed "At Tau Ceti `main`, not yet at the pinned revision" (lines 518–523), and the module docstring of `Suggested.lean` (line 19). The fix is to list the two files under "At the pinned revision" and drop the three clauses. The sentence that Tau Ceti's `IsDwyerKanEquivalence` asks for realization weak equivalences on mapping spaces stays true: its field is `WeakEquivalence (F.map X Y)` for the realization-based structure.

## C02 — `Suggested.lean` keeps vertex-level stand-ins whose stated reason is the absence that C01 corrects

`IsInverseInHomotopyCategory` and `IsoInHomotopyCategory` describe isomorphisms of `π₀ C` through vertices of mapping spaces, and the docstring gives as the reason that `TauCeti.SimplicialHomotopyCategory` is not at the pin. It is: its morphisms are `SSet.π₀ (X ⟶[SSet] Y)`, so `IsoInHomotopyCategory X Y` holds exactly when `of X ≅ of Y` there, and the `essSurj` field is `F.mapHomotopyCategory.EssSurj`, which is how §2.2.2 states the condition.

No statement changes either way. Either state `essSurj` through `F.mapHomotopyCategory` and `HasIsoLifting` through the homotopy category, or keep the vertex form and say in the docstring why (for instance, that it keeps the file independent of that module). The mapping-space field is right to stay `SSet.IsWeakHomotopyEquivalence`: Tau Ceti's own class uses the realization weak equivalences, and the pin proves only the inclusion `SSet.modelCategoryQuillen.weakEquivalence_of_isWeakHomotopyEquivalence`.

## N01 — `Suggested.lean` imports two other roadmaps' `Suggested` modules (lines 4–5) only to reach Tau Ceti declarations

A roadmap's Lean file imports Mathlib and Tau Ceti modules, not another roadmap's module. A copy of the file elaborates identically, with only the `sorry` warning, when `TauCetiRoadmap.EnrichedCategories.Suggested` is replaced by `TauCeti.CategoryTheory.Enriched.EnrichedCat` and `TauCetiRoadmap.ModelCategoryTheory.KanQuillen.Suggested` by `TauCeti.AlgebraicTopology.SimplicialSet.WeakHomotopyEquivalence`. The docstring (lines 10–14) would then name those two modules.

## N02 — The README names none of the ten declarations of `Suggested.lean`

A reader of §4.4.3 cannot find its formal statement. One closing sentence there, "In `Suggested.lean`, `exists_modelCategory_simplicialCategories`", with the predicates it uses, would do, as Part MonoidalModelCategories does in its §2.3.1.

## N03 — §5.3.1 has a locator only for excellent `V`; Guillou–May, Prop. 2.4 would cover the general base

§5.3.1 is stated for every base but cites only HTT, Prop. A.3.3.8, "for excellent `V`", and its route passes from the generators to all cofibrant objects in one clause. Guillou–May, Def. 2.3 and Prop. 2.4, prove the Quillen equivalence for any `V`-model category under a hypothesis that cofibrant hom objects and a local weak equivalence give (the comparison `C(c, d) ⊙ M ⟶ C′(uc, ud) ⊙ M` is a weak equivalence for cofibrant `M`), with essential surjectivity in the underlying category. Adding that locator would be an option.

## Previous findings

The previous review (same head, accepted) had no findings, three small corrections and two format notes.

- C01 (four Tau Ceti declarations said to be missing at the pin): not repaired; the three passages are unchanged. Written again as C01.
- C02 (vertex-level stand-ins): not repaired; written again as C02, shorter.
- C03 (the description did not mention the commit after approval): repaired. The description now says that the folder differs from the approved one "in that their `Suggested.lean` files use Tau Ceti's `SSet.IsWeakHomotopyEquivalence` directly", and that the seven roadmaps are new.
- N01 (imports of other roadmaps' modules): not repaired; N01 again, re-verified by elaboration.
- N02 (the README names no Lean declaration): not repaired; N02 again.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.1.1 graphs monoidal, not braided | `S = {0,1}`, `V` sets, `X = δ(0,1)`, `Y = δ(1,0)` | `(X⊗Y)(a,c) = ∐_b X(a,b)×Y(b,c)`: `X⊗Y = δ(0,0)`, `Y⊗X = δ(1,1)`, not isomorphic | holds | none |
| §1.1.2 fibre model structure | Muro §3 (p. 9), Prop. 4.4; `S` a point | generators `T_S(I_S)`, `T_S(J_S)`; point: monoids, as in the Layer 1 Check | agrees | none |
| §1.1.3 restriction, cofibrant objects | Muro p. 9, Rem. 10.3, Cor. 7.14 | `f^*` preserves local weq and fibrations; `1 → H(x,x)` cofibration, `H(x,y)` cofibrant for `x ≠ y`; unit cofibrant ⇒ all cofibrant | agrees | none |
| §2.1.1 `π₀`, filtered colimits | Muro p. 2, proof of Prop. 4.11 | source: one large `λ` with `1` `λ`-presentable; larger `λ′`: `λ′`-filtered ⇒ `λ`-filtered | agrees | none |
| §2.1.2 equivalences | HTT Def. A.3.2.9, Rem. A.3.2.10 | `1` cofibrant, `C(x,y)` fibrant: `Ho(V)(1, C(x,y))` = homotopy classes of maps `1 → C(x,y)` | agrees | none |
| §2.2.1 class; Conventions Check | point ↪ two objects with all homs `Δ[0]`; point ↪ discrete on two objects | first: homs `Δ[0] → Δ[0]`, objects isomorphic in `π₀`; second: second object has no map from the first | Check true | none |
| §2.2.2 simplicial case | Tau Ceti `SimplicialHomotopyCategory`; KanQuillen §1.3.2, §2.3.2 | hom there = `SSet.π₀ (X ⟶[SSet] Y)`; `Ho(Δ[0], X)` = components of a Kan replacement = `π₀ X` | agrees | none |
| §2.2.3 filtered colimits, accessibility | HTT Rem. A.3.2.3 | object `Y` of colimit comes from stage `α`; isomorphism in `π₀ C′_α` maps to one in `π₀ C′`; homs are filtered colimits | holds | none |
| §3.1.1 `I′`; Layer 3 Checks | Muro (4.7), Props 4.4, 4.6, Cors 4.8, 4.9; `V` sets | sets: `I′ = {∅→[0], [1]_∅→[1], [1]_2→[1]}`; `∅ → [0]` lifts against `[1]_K → [1]_L` vacuously, not surjective | Checks true | none |
| §3.1.2 intervals | Muro Def. 4.10, Prop. 4.11 | same quantifiers (distinct `x`, `y`; some member of `G`); sets: walking isomorphism generates | agrees | none |
| §3.1.3 `J′`, `θ` | Muro (4.13), Props 4.14, 4.16, Cor. 4.15 | converse of 4.16 needs `G` generating: README takes `G` from a generating set | agrees | none |
| §3.2.1–§3.2.2 existence | Muro Props 10.1, 10.2, Thm 1.1, Rem. 10.3; HTT Prop. A.3.2.4 | Muro: combinatorial, closed symmetric, monoid axiom = standing hypotheses; HTT: all cofibrant, filtered colimits, as quoted | agrees | none |
| §3.2.3 hom cofibrations | Muro Prop. 7.7; HTT Rem. A.3.2.5 | `H → f_*H → K`: old homs unchanged, new objects `End = 1`; fibre cofibration with locally pseudo-cofibrant source is local | holds | none |
| §3.3.1 left properness | Muro Thm 1.2, Cor. 1.3, Thm 12.1 | strong unit axiom holds for cofibrant unit (p. 4); all cofibrant ⇒ homs cofibrant ⇒ left proper | agrees | none |
| §3.3.2 change of base | HTT Rem. A.3.2.6; Berger–Moerdijk Cor. 1.14 and remark; MonoidalModelCategories §2.1.3 | `Ho(V)(1, G D(a,b)) ≅ Ho(W)(LF 1, D(a,b)) = Ho(W)(1, D(a,b))` for fibrant `D(a,b)`; BM needs unit-preserving left adjoint | holds | none |
| §4.1.1–§4.1.2 | HTT Def. A.3.2.7; Muro Rem. 10.3 | quasi-fibration = README's lifting; fibrations are `J′`-injective, so local fibrations by Prop. 4.4 (2) | agrees | none |
| §4.2.1 Berger–Moerdijk | Defs 1.1, 1.2, 1.11, Prop. 1.4 (ii), Thm 1.10, Lemma 1.12, §2.2, Lemma 2.3, Def. 2.18, Props 2.20, 2.24; sets | combinatorial + filtered colimits ⇒ compactly generated; monoid axiom ⇒ adequate; sets: lifting against `{i} → I` = isofibration | agrees | none |
| §4.3.1 invertibility | HTT Notation A.3.2.11, Def. A.3.2.12, Rems A.3.2.13, A.3.2.14 | (∗) for cofibrations, (∗′) for all `C`; A.3.2.13 uses left properness: §3.3.1 in the Needs | agrees | none |
| §4.3.2 Cartesian hypothesis | HTT Def. A.3.2.16, Thm A.3.2.24, text before Lemma A.3.2.26; abelian groups | `C^K` has homs `Map(X,Y)^K`; composition needs `K → K ⊗ K`; source says any excellent `S`, README narrows | README narrower, supported | none |
| §4.3.3 transfer | HTT Lemma A.3.2.20 | proof uses A.3.2.6 and "fibrant ⇒ locally fibrant" only; that is §4.1.2, valid without Cartesian | agrees | none |
| §4.4.1, §4.4.3 | `C ⊔_[1] [1]^∼` in degree `n`; degeneracies of `Δ[n]_m ∖ ∂Δ[n]_m`; HTT Ex. A.3.2.18; Bergner Thm 1.1 | objects `Ob C ⊔_2 2 = Ob C`; `s_i x ∈ ∂` ⇒ `x = d_i s_i x ∈ ∂`; 2-of-3 on `C → C[f⁻¹] → C⟨f⁻¹⟩` | holds | none |
| §4.5.1–§4.5.2 | HTT Prop. A.3.2.27, Cor. A.3.2.28 | proof uses `[1]_{F(J)}` and injective fibrancy only, no product of `V` | agrees | none |
| §5.1.1 projective structure | Guillou–May Def. 4.31, Thm 4.32, Rems 4.34, 4.35; ModelCategories §5.1.3 | smallness and acyclicity of `FJ` in both; cofibrant homs ⇒ `C(c,d) ⊙ −` left Quillen ⇒ acyclicity | agrees | none |
| §5.1.2 and Layer 5 Check | `A = ℤ/2` over `ℤ`, one object | `(0 → ℤ) ⊗ ℤ/2 = (0 → ℤ/2)`, not a cofibration; free module `ℤ/2[0]` projectively cofibrant, not degreewise projective | Check true | none |
| §5.2.1 injective structure | route; HTT Prop. A.3.3.2; ModelCategories §5.1.2 | `p` lifts against `u_!(i)` (levelwise cofibration by hypothesis) ⇒ `u^* p` trivial fibration ⇒ levelwise weq | holds | none |
| §5.2.2, §5.3.2 | HTT Props A.3.3.6, A.3.3.7, Rem. A.3.3.11 | free `V`-category: homs `∐_{J(a,b)} 𝟙`, `C(c,d) ⊙ j = ∐ j`, so `[C, M] = J ⥤ M` with the same classes | agrees | none |
| §5.3.1 invariance | HTT Prop. A.3.3.8; Guillou–May Prop. 2.4 | unit at `C(c,−) ⊙ K`, level `d`: `C(c,d) ⊙ K → C′(uc,ud) ⊙ K`, weq for `K`, homs cofibrant (K. Brown) | holds | N03 |
| Lean headline, degenerate `C` | `C = ∅`; `C` terminal | `∅`: locally Kan vacuously, `∅ → T` local Kan fibration with lifting vacuously, not surjective so not a trivial fibration; terminal: `Δ[0]` Kan | consistent | none |
| Lean clause 4 against Bergner (F2) | `D` locally Kan; Bergner Thm 1.1 | lift `f′` with `[F f′] = [f]`; path from `F f′` to `f` lifts along the Kan fibration `F.map X X′`: exact lift, same component | equivalent | none |
| Lean clauses 1–2 | Bergner (W1), (W2); Muro Cor. 4.8 | (W1) ⇒ `π₀ F` fully faithful, so (W2) ⟺ `essSurj`; `(monomorphisms SSet).rlp` = trivial Kan fibrations | agrees | none |
| Lean `IsInverseInHomotopyCategory` | Mathlib `eComp X Y X` on `(f, g)` | lands in `(X ⟶[SSet] X) _⦋0⦌`, compared with `eId X` at the point: `f ≫ g ~ 𝟙`, and symmetric | as README | none |
| C01 pin claims | Tau Ceti at `f98bd9c` | four declarations present in the three files named; README and docstring: "not yet at the pinned revision" | sentences out of date | C01 |
| C02 stand-ins | `IsoInHomotopyCategory X Y` vs `of X ≅ of Y` | homs of `SimplicialHomotopyCategory` are `SSet.π₀` of mapping spaces: same relation | equivalent | C02 |
| Headline §3.2.2 not statable | MonoidalModelCategories `Suggested.lean` | `exists_monoidalCategory_localization` is an existence statement; no monoidal data on the homotopy category to define `π₀ C` | docstring right | none |
| Headline §5.1.1 not statable | EnrichedCategories and MonoidalModelCategories `Suggested.lean` | no `Category` on `V`-functors with `CenterUnitGradedNatTrans`; `IsModelCategoryOver` is an action, not an enrichment | docstring right | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1.1 | MonoidalModelCategories §2.1.1 | this head | yes | symmetric monoidal model categories |
| §1.1.1 | MonoidalModelCategories §4.1.1 | this head | yes | monoid axiom |
| §1.1.1 | EnrichedCategories §7.1.1 | this head | yes | `V`-graphs |
| §1.1.1 | EnrichedCategories §7.1.2 | this head | yes | matrix multiplication, monoids |
| §1.1.2 | MonoidalModelCategories §4.1.2 | this head | yes | the class of the monoid axiom |
| §1.1.2 | MonoidalModelCategories §4.3.1 | this head | yes | monoids; route adapts it to graphs |
| §1.1.2 | ModelCategories §5.1.3 | main | yes | right induction, generators `I.map F` |
| §1.1.2 | EnrichedCategories §7.1.1 | this head | yes | free functor on graphs |
| §1.1.3 | EnrichedCategories §7.1.2 | this head | yes | bifibration, `f_! ⊣ f^*` |
| §2.1.1 | MonoidalModelCategories §2.3.1 | this head | yes | monoidal homotopy category, lax localization |
| §2.1.1 | EnrichedCategories §1.2.2 | this head | yes | change of base along lax monoidal functors |
| §2.1.1 | EnrichedCategories §7.2.1 | this head | yes | colimits of `V`-categories |
| §2.2.2 | MonoidalModelCategories §5.1.1 | this head | yes | Kan–Quillen monoidal |
| §2.2.2 | KanQuillen §1.3.2 | this head | yes | `π₀` of weak homotopy equivalences |
| §2.2.2 | KanQuillen §2.3.2 | this head | yes | fibrations = Kan fibrations |
| §2.2.3 | ModelCategories §4.1.3 | main | yes | weak equivalences accessible |
| §2.2.3 | AccessibleLimits §6.2.1 | main | yes | preimages of accessible subcategories |
| §2.2.3 | EnrichedCategories §7.2.1, §7.2.2 | this head | yes | filtered colimits, local presentability |
| §3.1.1 | EnrichedCategories §7.2.3 | this head | yes | `[1]_K`, `[0]_V` |
| §3.1.2 | EnrichedCategories §7.2.2 | this head | yes | presentable generators |
| §3.2.1 | EnrichedCategories §7.2.3 | this head | yes | pushouts along free functors |
| §3.2.1 | MonoidalModelCategories §4.1.2 | this head | yes | monoid-axiom class |
| §3.2.2 | ModelCategories §4.1.4 | main | yes | recognition theorem |
| §3.2.2 | EnrichedCategories §7.2.2 | this head | yes | `Cat(V)` locally presentable |
| §3.3.1 | ModelCategories §3.3.1 | main | yes | `IsLeftProper` |
| §3.3.2 | MonoidalModelCategories §2.1.3 | this head | yes | monoidal Quillen adjunction (left adjoint monoidal) |
| §3.3.2 | MonoidalModelCategories §2.3.2 | this head | yes | induced monoidal adjunction on homotopy categories |
| §3.3.2 | ModelCategories §1.1.1, §2.1.1, §2.2.1 | main | yes | K. Brown, left Quillen, Quillen equivalence |
| §3.3.2 | EnrichedCategories §1.2.2 | this head | yes | change of base |
| §4.4.1 | EnrichedCategories §7.1.2, §7.2.1 | this head | yes | fibres, colimits |
| §4.4.2 | KanQuillen §1.4.3 | this head | yes | diagonal theorem |
| §4.4.3 | MonoidalModelCategories §5.1.1 | this head | yes | all cofibrant, filtered colimits, monoid axiom |
| §4.4.3 | KanQuillen §2.3.2 | this head | yes | fibrant = Kan |
| §4.5.1 | ModelCategories §3.1.1, §6.2.2 | main | yes | homotopy limits, `Rlim` |
| §5.1.1 | ModelCategories §5.1.3 | main | yes | transfer, small-object-argument form |
| §5.1.1 | MonoidalModelCategories §3.1.1 | this head | yes | `V`-model categories |
| §5.1.1 | EnrichedCategories §3.2.1, §4.2.3 | this head | yes | `[C, D]`, levelwise tensors |
| §5.2.1 | ModelCategories §5.1.2 | main | yes | acyclicity theorem |
| §5.2.1 | AccessibleLimits §5.2.2 | main | yes | algebras for accessible monads |
| §5.2.1 | EnrichedCategories §6.2.1 | this head | yes | `u_!`, `u_*` |
| §5.2.2 | EnrichedCategories §6.2.1 | this head | yes | adjoints of restriction |
| §5.2.2 | MonoidalModelCategories §3.3.1 | this head | yes | `V`-Quillen adjunction |
| §5.3.1 | ModelCategories §2.2.1 | main | yes | Quillen equivalence |
| §5.3.1 | MonoidalModelCategories §3.2.2 | this head | yes | detection through `M(f, Y)` |
| §5.3.2 | ModelCategories §6.1.2 | main | yes | ordinary diagram structures |
| §5.3.2 | EnrichedCategories §3.2.1 | this head | yes | functor `V`-categories |
| Layer 1 Check | MonoidalModelCategories §4.3.1 | this head | yes | monoids |
| Layer 3 Check | ModelCategories §4.3.2 | main | yes | canonical structure on small categories |
| Layer 5 Check | MonoidalModelCategories §4.2.1 | this head | yes | modules over a cofibrant monoid |
| Scope | KanQuillen §6.1.1 | this head | yes | agreement with realization |
| Scope | GeneralizedCohomology §G2.11 | main | yes | Bergner structure on its own fixed base |
| Scope | LocalizationOfDGCategories §1.3 | open head | yes | model category of DG categories |

Downstream use: §3.2.2 (first headline of the README), 7 clauses: closed symmetric monoidal model `V` → MonoidalModelCategories §2.1.1; combinatorial → ModelCategories Layer 4; monoid axiom → MonoidalModelCategories §4.1.1; `Cat(V)` → Mathlib `EnrichedCat` with Tau Ceti `EnrichedCat.category`; `π₀ C` and the Dwyer–Kan class → §2.1.1, §2.2.1; `I′`, `J′` → §3.1.1, §3.1.3; existence and combinatoriality → ModelCategories §4.1.4, EnrichedCategories §7.2.2. Lean: not statable, docstring reason verified.

Downstream use: `exists_modelCategory_simplicialCategories` (§4.4.3), 9 clauses: `EnrichedCat SSet` → Mathlib; its category → Tau Ceti `EnrichedCat.category`; `ModelCategory` → Mathlib; mapping-space weak equivalences → Tau Ceti `SSet.IsWeakHomotopyEquivalence`; `π₀` → Mathlib `SSet.π₀`; Kan fibrations → Mathlib scoped `fibrations`; trivial fibrations → `(monomorphisms SSet).rlp`; Kan complexes → Mathlib `SSet.KanComplex`; terminal object → Mathlib `Limits.IsTerminal`. Elaborated; `#check` of all ten declarations shows no lost binder.

Downstream use: §5.1.1 (consumer: BousfieldLocalization §3.2.1), 5 clauses: `V`-model category `M` → MonoidalModelCategories §3.1.1; small `C`, `[C, M]` → EnrichedCategories §3.2.1; free maps `C(c,−) ⊙ i` → EnrichedCategories §4.2.3; transfer → ModelCategories §5.1.3; `V`-model structure on `[C, M]` → MonoidalModelCategories §3.1.1. Lean: not statable, docstring reason verified.

- Source locators checked against the text: 66 (Muro 23, HTT 27, Berger–Moerdijk 12, Guillou–May 3, Bergner 1), all at the cited numbers; the README cites no page.
- Library declarations opened at the pins: Tau Ceti `EnrichedCat.category`, `SimplicialHomotopyCategory`, `mapHomotopyCategory`, `EnrichedFunctor.IsDwyerKanEquivalence`, `SSet.IsWeakHomotopyEquivalence`, `weakEquivalence_of_isWeakHomotopyEquivalence`, `DGHomotopyCategory`, `EnrichedFunctor.IsQuasiEquivalence`; no model structure on `EnrichedCat SSet` in Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 58 (EnrichedCategories 20, ModelCategories 14, MonoidalModelCategories 15, KanQuillen 5, AccessibleLimits 2, GeneralizedCohomology 1, LocalizationOfDGCategories 1); BousfieldLocalization §3.2.1 cites §5.1.1 back correctly.
- Elaboration of `Suggested.lean` at the pins: one warning, the `sorry` of the headline. The copy with the two Tau Ceti imports elaborates the same. One-tactic probe (`rfl`, `simp`, `infer_instance`, `aesop`, `exact ⟨inferInstance, by simp⟩`): none closes; no padding. No `set_option`, no `lemma`, no sorry'd data.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: the import rule (two roadmap modules imported) is real and of form (N01); the note on `import Mathlib` takes no remark.
- Outside the folder: only the folders the pull request names as its own and the family index.
- Pull request text: agrees with the head for this folder; no summary block.

Overlap check: read InfinityCategoryFoundations, DerivedInfinityCategories, Straightening and AdjunctionsAndLocalizations (open), ModelCategories, the ModelCategoryTheory index and AccessibleLimits (main), plus GeneralizedCohomology (main) and LocalizationOfDGCategories (open). Shared objects and owners: the model structure on simplicial categories, invertibility and simplicial diagram structures — GeneralizedCohomology §G2.11 for its own fixed base, this roadmap for a general base with the simplicial instance, relation stated in the scope section (for the human reviewers); the DG model structure — LocalizationOfDGCategories §1.3, cited; model-category foundations — ModelCategories and AccessibleLimits, cited. No `Suggested.lean` outside this pull request declares a name of this file.

Source independence: 66 locator passages and 6 further prose passages (Conventions on components, §3.1.2, §4.3.1, §4.5.2, the routes of §4.4.3 and §5.2.1, the module docstring) compared with 5 sources; none shared beyond statement-forced phrases, the longest run about 9 words (§4.5.2 against HTT Cor. A.3.2.28). Largest share: HTT and Muro, 27 each of 71 locators. Contents compared with HTT §A.3.2–§A.3.3 and with Muro's contents: independent. Layer 1 and §4.2 have no HTT counterpart, Muro's pushout sections are in EnrichedCategories, and the order of Layers 2–5 is forced by the Needs lines (§2.2.1 before §3.2.2 before §4.1.2; Layer 5 needs only §2.2.1). Dwyer–Kan and Schwede–Shipley could not be read.

Research link: The headline is Muro's Dwyer–Kan model structure (2015), with Berger–Moerdijk (2013) and Lurie (HTT, 2009) for fibrant objects and Bergner (2007) for simplicial categories; these are HTT §A.3 inputs of ∞-category theory, and BousfieldLocalization consumes §5.1.1. Rests on the README's references and the texts read.

## Not verifiable

- Dwyer–Kan, *Simplicial localizations of categories* (1980), §§4–7 (behind §1.1.2 for simplicial sets, §4.4.1, §4.4.2): no legal copy in the cache; the README cites it by locator only.
- Schwede–Shipley, Thm 4.1 (§1.1.2, one object): not in the cache; cited by locator only. MonoidalModelCategories §4.3.1 cites the same theorem.

## Source issues

- **Gap** in HTT at the construction before Lemma A.3.2.26, printed page 865: the source treats `C^K`, with hom objects `Map_C(X,Y)^K`, as an `S`-enriched category for every excellent `S`; it should require a diagonal `K → K ⊗ K` for the composition, which a Cartesian structure supplies; affects the proof.

## For the human reviewers

- **Scope (ownership).** GeneralizedCohomology §G2.11 on main plans, for its own fixed Kan–Quillen base, the Bergner structure, invertibility, local fibrations and simplicial diagram structures. §4.4.1–§4.4.3, the Lean headline and Layer 5 at simplicial sets state the same structures (README scope section).
- **Scope (citations elsewhere).** The open ∞-category roadmaps (InfinityCategoryFoundations, CartesianFibrations, Straightening and others) cite "ModelCategoryTheory, Part SimplicialCategories" and "Part EnrichedLocalization" for results stated here (§4.3.2, §4.4.3, §4.5, Layer 5). Neither Part exists on main or in an open pull request.
- **Licence.** HTT was read from its author's own page, the URL the README gives.

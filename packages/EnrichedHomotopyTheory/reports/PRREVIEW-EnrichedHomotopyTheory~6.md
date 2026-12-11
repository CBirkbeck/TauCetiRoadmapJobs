# Review of EnrichedHomotopyTheory (pull request #5440 at 73d024a)
Folder: `TauCetiRoadmap/ModelCategoryTheory/EnrichedHomotopyTheory/`
**Verdict:** accepted

**Summary.** Accepted. All fourteen sampled sections agree with their sources at the cited numbers. The Lean headline (Bergner's model structure, with fibrations into locally Kan targets and fibrant objects) is correct as stated and elaborates. There are no findings. The Tau Ceti pin has moved, so three small corrections follow from it: the README and the module docstring still say that four Tau Ceti declarations are missing at the pin, `Suggested.lean` keeps vertex-level stand-ins for carriers that the pin now has, and the description does not mention the commit that changed this folder after approval. There are also two format notes. The human reviewers have two ownership questions to decide: GeneralizedCohomology §G2.11 on main plans the simplicial instance on its own base, and the open ∞-category family cites a "Part SimplicialCategories" that does not exist.

## C01 — The README and the module docstring say four Tau Ceti declarations are not yet at the pinned revision, but the pinned Tau Ceti has all of them

An implementer reading the supplier contracts would take the carriers of the Conventions and of §2.2.2 to be unavailable and look for stand-ins. At the Tau Ceti revision pinned in `lake-manifest.json` (`f98bd9c`), the following are all present. `TauCeti/CategoryTheory/Enriched/EnrichedCat.lean` declares the instance `CategoryTheory.EnrichedCat.category`. `TauCeti/AlgebraicTopology/SimplicialCategory/HomotopyCategory.lean` declares `TauCeti.SimplicialHomotopyCategory` and `CategoryTheory.EnrichedFunctor.mapHomotopyCategory`. `TauCeti/AlgebraicTopology/SimplicialCategory/DwyerKan.lean` declares `CategoryTheory.EnrichedFunctor.IsDwyerKanEquivalence`.

Three places still say otherwise. In the scope section (lines 472–477) the text reads "At Tau Ceti `main`, not yet at the pinned revision" and "(…DwyerKan.lean, at Tau Ceti `main`)". The supplier contracts carry the subsection "At Tau Ceti `main`, not yet at the pinned revision" (lines 518–523). The module docstring of `Suggested.lean` (line 19) says the same. The fix is to list the two files under "At the pinned revision" and drop the three clauses. The scope sentence about realization weak equivalences stays true as it is.

## C02 — `Suggested.lean` keeps vertex-level stand-ins for carriers that the pinned Tau Ceti now provides

`Suggested.lean` keeps a definition only to make a headline statable, and the docstring justifies `IsInverseInHomotopyCategory` and `IsoInHomotopyCategory` by the absence of `TauCeti.SimplicialHomotopyCategory` at the pin (C01). That carrier is now there. `IsoInHomotopyCategory X Y` holds exactly when `of X ≅ of Y` in `TauCeti.SimplicialHomotopyCategory C`, through `homMk`, `homMk_eId` and `homMk_comp_homMk`. The `essSurj` field of `IsDwyerKanEquivalence` is `F.mapHomotopyCategory.EssSurj`, which is how §2.2.2 itself states the condition.

No statement changes either way. You could state `essSurj` through `F.mapHomotopyCategory` and `HasIsoLifting` through `SimplicialHomotopyCategory.homMk`, or keep the vertex form and give the reason in the docstring. The mapping-space field is right to stay `SSet.IsWeakHomotopyEquivalence`. Tau Ceti's own `IsDwyerKanEquivalence` uses the realization weak equivalences, and the pin proves only one inclusion (`SSet.modelCategoryQuillen.weakEquivalence_of_isWeakHomotopyEquivalence`), as the scope section says.

## C03 — The description says the pull request collects the approved state, but the head changes this folder after approval

The description reads: "This PR collects the state of these pull requests when they were approved and merged into a single PR against the main branch." The last commit changes this folder's `Suggested.lean` after that state. The class on mapping spaces in `IsDwyerKanEquivalence` is now Tau Ceti's `SSet.IsWeakHomotopyEquivalence`, replacing Part KanQuillen's `KanQuillen.IsWeakHomotopyEquivalence`, which that Part no longer declares. The commit also rewords the module docstring.

The description also does not say whether the folders are new. Text that would be right: "It adds the roadmaps EnrichedCategories, ReedyCategories, CylinderModelStructures, KanQuillen, MonoidalModelCategories, EnrichedHomotopyTheory and BousfieldLocalization, and their entries in the ModelCategoryTheory index. A final commit replaces Part KanQuillen's `KanQuillen.IsWeakHomotopyEquivalence` by Tau Ceti's `SSet.IsWeakHomotopyEquivalence` in the `Suggested.lean` of EnrichedHomotopyTheory and BousfieldLocalization."

## N01 — `Suggested.lean` imports two other roadmaps' `Suggested` modules (lines 4–5), now only to reach Tau Ceti declarations at the pin

A copy of the file elaborates the same way, with only the `sorry` warning, when these two lines are replaced:

- `TauCetiRoadmap.EnrichedCategories.Suggested` by `import TauCeti.CategoryTheory.Enriched.EnrichedCat`;
- `TauCetiRoadmap.ModelCategoryTheory.KanQuillen.Suggested` by `import TauCeti.AlgebraicTopology.SimplicialSet.WeakHomotopyEquivalence`.

The change also removes the coupling that the last commit had to repair. The docstring (lines 10–14) would then name the Tau Ceti modules.

## N02 — The README names none of the ten declarations of `Suggested.lean`

A reader of §4.4.3 cannot find its formal statement. Part MonoidalModelCategories handles this with a closing sentence, "In `Suggested.lean`, …". The same here would end §4.4.3 with one sentence naming `exists_modelCategory_simplicialCategories` and the predicates it uses.

## Previous findings

The previous review (of the earlier head, accepted) had no findings, only three format notes.

- N01 (imports of other roadmaps' `Suggested` modules): not repaired. It is written again as N01, now with a verified replacement.
- N02 ("at Tau Ceti `main`, not yet at the pinned revision" dates the text): not repaired. Since the pin moved, the phrase is now false (C01).
- N03 (line 367 of §4.5.1 runs to 128 characters): not repaired. It is form only and is not repeated.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.1.1 graphs monoidal, not braided | `S = {0,1}`, `V` sets; `X = δ(0,1)`, `Y = δ(1,0)` | `X⊗Y = δ(0,0)`, `Y⊗X = δ(1,1)`: not isomorphic; pushout-product at `(a,c)` is `∐_b f(a,b)□g(b,c)` | holds | none |
| §1.1.2–§1.1.3 fibres, restriction, cofibrant objects | Muro §3 p. 9, Prop. 7.7, Cor. 7.14, Rem. 10.3; `V` sets trivial | generators `T_S(I_S)`, `T_S(J_S)`; unit cofibrant ⇒ `H(x,x)` cofibrant; sets: weak equivalences of `Cat_S` = isomorphisms | agrees | none |
| §2.1.1 `π₀`, filtered colimits | Muro p. 2 and proof of Prop. 4.11 | source: some large `λ`; README: every large `λ`; `λ′ ≥ λ`: `λ′`-filtered diagrams are `λ`-filtered | agrees | none |
| §2.1.2 equivalences | HTT Def. A.3.2.9, Rem. A.3.2.10 | `1` cofibrant, `C(x,y)` fibrant: class in `Ho(V)(1,C(x,y))` = homotopy class of a map `1 → C(x,y)` | agrees | none |
| §2.2.1 Dwyer–Kan class, Conventions Check | point into two-object `Δ[0]`-category; into discrete two-object | first: homs `Δ[0]→Δ[0]`, essentially surjective; second: object 1 not reached | Check true | none |
| §2.2.2 simplicial case | Tau Ceti `SimplicialHomotopyCategory`; KQ §1.3.2 | hom = `π₀(X ⟶[SSet] Y)`; `Ho(Δ[0],X)` = components of Kan replacement = `π₀ X` | agrees | none |
| §2.2.3 filtered colimits, accessibility | HTT Rem. A.3.2.3, Def. A.2.6.12 | essential surjectivity passes to filtered colimits without `π₀` commuting; accessibility via MC §4.1.3, AL §6.2.1 | holds | none |
| §3.1.1 `I′`, Layer 3 Checks | `V` sets trivial | `I′ = {∅→[0], [1]_∅→[1], [1]_2→[1]}` = MC §4.3.2 generators; `∅→[0]` lifts against `[1]_K→[1]_L` vacuously, not surjective | Checks true | none |
| §3.1.2–§3.1.3 intervals, `θ` | Muro Def. 4.10, Props 4.11, 4.14, 4.16; sets | walking isomorphism generates; cofibrant replacement of trivial monoid is itself; `θ` = object inclusion | agrees | none |
| §3.2.1–§3.2.2 existence | Muro Thm 1.1, Props 10.1, 10.2; HTT Prop. A.3.2.4 | Muro: combinatorial, closed symmetric, monoid axiom = standing hypotheses; HTT: all cofibrant, filtered colimits, as stated | agrees | none |
| §3.2.3 hom cofibrations | Muro Prop. 7.7; HTT Rem. A.3.2.5 | source locally pseudo-cofibrant ⇒ local cofibration; new objects carry `End = 1`, cofibrant when unit is | holds | none |
| §3.3.1 left properness | Muro Thm 1.2, Cor. 1.3, Thm 12.1 | strong unit axiom holds for cofibrant unit (p. 4); `H`, `H′` cofibrant homs; all objects cofibrant ⇒ left proper | agrees | none |
| §3.3.2 change of base | BM Cor. 1.14 and remark; HTT Rem. A.3.2.6; MMC §2.1.3 | BM needs left adjoint preserving unit: monoidal left adjoint does; HTT needs all-cofibrant bases | agrees | none |
| §4.1.1–§4.1.2 iso lifting | HTT Def. A.3.2.7; Muro Rem. 10.3; sets | quasi-fibration = README's lifting; sets: isofibrations | agrees | none |
| §4.2.1 Berger–Moerdijk | Thm 1.10, Prop. 1.4(ii), Def. 1.11, Lemma 1.12, §2.2, Def. 2.18, Prop. 2.24 | adequate ⇐ monoid axiom, combinatorial, perfect weq (p. 3); path-lifting = RLP `{i}→H`; sets: `H` ≅ walking iso | agrees | none |
| §4.3.1 invertibility | HTT Notation A.3.2.11, Def. A.3.2.12, Rems A.3.2.13, A.3.2.14 | hypotheses = those of A.3.2.4 as stated; `C ↦ C[f⁻¹]` invariance uses left properness, §3.3.1 listed | agrees | none |
| §4.3.2 Cartesian hypothesis | HTT Thm A.3.2.24, Lemma A.3.2.26; abelian groups with `⊗`, trivial | source states any excellent `S`; its `C^K` needs `K → K ⊗ K`; abelian groups: conclusion still isofibrations | README narrows to what the proof gives | none |
| §4.3.3 transfer of invertibility | HTT Lemma A.3.2.20 | proof uses only fibrant ⇒ locally fibrant (§4.1.2), no cotensor; non-Cartesian allowed | agrees | none |
| §4.4.1, §4.4.3 route | degree `n` of `C ⊔_[1] J`; degeneracies of `Δ[n]_m ∖ ∂Δ[n]_m` | degree `n`: `C_n[f⁻¹]`, objects `Ob C` (also when `x = y`); surjections `[m]↠[n]` composed with surjections stay surjective | holds | none |
| §4.5.1–§4.5.2 homotopy limits | HTT Prop. A.3.2.27, Cor. A.3.2.28; `J` a point | proof uses `[1]_{F(J)}`, no product of `V`; point: `C ≃ C₁` gives hom-wise equivalences | agrees | none |
| §5.1.1 projective structure | GM Def. 4.31, Thm 4.32, Rems 4.34, 4.35 | source: smallness and acyclicity of `FJ`; README: same; cofibrant homs ⇒ acyclicity, presentable ⇒ smallness | agrees | none |
| §5.1.2 and its Check | `A = ℤ/2` in `Ch(ℤ)`, one object | `F_c ℤ = ℤ/2[0]` projectively cofibrant (GM Rem. 4.33), not degreewise projective; `(0→ℤ)⊗ℤ/2` not a cofibration | Check true | none |
| §5.2.1 injective structure | route; HTT Prop. A.3.3.2 | `p` lifts against all level cofibrations ⇒ against `u_!(i)` ⇒ `u^*p` trivial fibration ⇒ levelwise weq | holds | none |
| §5.2.2, §5.3.2 | HTT Props A.3.3.6, A.3.3.7, Rem. A.3.3.11 | excellent `V` in source as stated; free `S`-category `F(Map)` = EC §3.2.1's free `V`-category | agrees | none |
| §5.3.1 invariance | HTT Prop. A.3.3.8; route at general `V` | unit at `C(c,−)⊙K`: `C(c,d)⊙K → C′(uc,ud)⊙K`, weq for `K` and homs cofibrant (pushout-product, K. Brown) | holds | none |
| Lean headline, degenerate `C` | `C = ∅`; `C` terminal | `∅`: locally Kan vacuously, `∅→T` fibration (Bergner F1, F2 vacuous), not trivial fibration, not DK; terminal: `Δ[0]` Kan | consistent | none |
| Lean clause 4 against Bergner (F2) | `D` locally Kan; Bergner Thm 1.1 | lift in components ⇒ exact lift: lift a zigzag of edges along Kan fibration `F.map X X′` | equivalent | none |
| Lean clauses 1–2 | Bergner (W1), (W2); trivial fibrations | (W1) ⇒ `π₀ F` fully faithful, so (W2) ⟺ `essSurj`; `(monomorphisms SSet).rlp` = Kan–Quillen trivial fibrations | agrees | none |
| C01 pin claims | Tau Ceti pin `f98bd9c` | `EnrichedCat.category`, `SimplicialHomotopyCategory`, `mapHomotopyCategory`, `EnrichedFunctor.IsDwyerKanEquivalence` present; README: "not yet at the pinned revision" | false sentences | C01 |
| C02 stand-ins | `IsoInHomotopyCategory X Y` vs `of X ≅ of Y` | via `homMk`, `homMk_eId`, `homMk_comp_homMk`: same relation | equivalent, restated | C02 |
| Headline §3.2.2 not statable | MMC `Suggested.lean` | `exists_monoidalCategory_localization` is a `Prop` (existence), no data for `π₀ C` at general `V` | docstring right | none |
| Headline §5.1.1 not statable | EC and MMC `Suggested.lean` | `CenterUnitGradedNatTrans`, `.id`, `.vcompApp`, `vcompApp_naturality`, no `Category` instance; `IsModelCategoryOver` a `Prop` class on an action | docstring right | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1.1 | MonoidalModelCategories §2.1.1 | this head | yes | symmetric monoidal model categories |
| §1.1.1 | MonoidalModelCategories §4.1.1 | this head | yes | monoid axiom |
| §1.1.1 | EnrichedCategories §7.1.1 | this head | yes | `V`-graphs |
| §1.1.1 | EnrichedCategories §7.1.2 | this head | yes | matrix multiplication, monoids |
| §1.1.2 | MonoidalModelCategories §4.1.2 | this head | yes | class stable under tensoring |
| §1.1.2 | MonoidalModelCategories §4.3.1 | this head | yes | monoids, symmetric or all cofibrant |
| §1.1.2 | ModelCategories §5.1.3 | main | yes | right induction, generators `I.map F` |
| §1.1.2 | EnrichedCategories §7.1.1 | this head | yes | free functor, monadic |
| §1.1.3 | EnrichedCategories §7.1.2 | this head | yes | bifibration, `f_! ⊣ f^*` |
| §2.1.1 | MonoidalModelCategories §2.3.1 | this head | yes | monoidal homotopy category |
| §2.1.1 | EnrichedCategories §1.2.2 | this head | yes | change of base along lax monoidal |
| §2.1.1 | EnrichedCategories §7.2.1 | this head | yes | filtered colimits hom-wise |
| §2.2.2 | MonoidalModelCategories §5.1.1 | this head | yes | Kan–Quillen monoidal |
| §2.2.2 | KanQuillen §1.3.2 | this head | yes | `π₀` of weak homotopy equivalences |
| §2.2.2 | KanQuillen §2.3.2 | this head | yes | fibrations = Kan fibrations |
| §2.2.3 | ModelCategories §4.1.3 | main | yes | weq accessible |
| §2.2.3 | AccessibleLimits §6.2.1 | main | yes | preimages |
| §2.2.3 | EnrichedCategories §7.2.1 | this head | yes | filtered colimits |
| §2.2.3 | EnrichedCategories §7.2.2 | this head | yes | local presentability |
| §3.1.1 | EnrichedCategories §7.2.3 | this head | yes | `[1]_K`, `[0]_V` |
| §3.1.2 | EnrichedCategories §7.2.2 | this head | yes | presentable generators |
| §3.2.1 | EnrichedCategories §7.2.3 | this head | yes | pushouts along free functors |
| §3.2.1 | MonoidalModelCategories §4.1.2 | this head | yes | monoid-axiom class |
| §3.2.2 | ModelCategories §4.1.4 | main | yes | recognition theorem |
| §3.2.2 | EnrichedCategories §7.2.2 | this head | yes | combinatorial |
| §3.3.1 | ModelCategories §3.3.1 | main | yes | `IsLeftProper` |
| §3.3.2 | MonoidalModelCategories §2.1.3 | this head | yes | monoidal Quillen adjunction |
| §3.3.2 | MonoidalModelCategories §2.3.2 | this head | yes | induced monoidal adjunction on `Ho` |
| §3.3.2 | ModelCategories §1.1.1 | main | yes | K. Brown |
| §3.3.2 | ModelCategories §2.1.1 | main | yes | left Quillen |
| §3.3.2 | ModelCategories §2.2.1 | main | yes | Quillen equivalence |
| §3.3.2 | EnrichedCategories §1.2.2 | this head | yes | monoidal adjunction ⇒ 2-adjunction |
| §4.4.1 | EnrichedCategories §7.1.2 | this head | yes | fibres |
| §4.4.1 | EnrichedCategories §7.2.1 | this head | yes | colimits via fibres |
| §4.4.2 | KanQuillen §1.4.3 | this head | yes | diagonal theorem |
| §4.4.3 | MonoidalModelCategories §5.1.1 | this head | yes | all cofibrant, filtered colimits, monoid axiom |
| §4.4.3 | KanQuillen §2.3.2 | this head | yes | fibrant = Kan |
| §4.5.1 | ModelCategories §3.1.1 | main | yes | homotopy limits, dually |
| §4.5.1 | ModelCategories §6.2.2 | main | yes | `Rlim`, dually |
| §5.1.1 | ModelCategories §5.1.3 | main | yes | transfer, small object argument case |
| §5.1.1 | MonoidalModelCategories §3.1.1 | this head | yes | `V`-model categories |
| §5.1.1 | EnrichedCategories §3.2.1 | this head | yes | `[C, D]` |
| §5.1.1 | EnrichedCategories §4.2.3 | this head | yes | levelwise tensors |
| §5.2.1 | ModelCategories §5.1.2 | main | yes | acyclicity theorem, left induction |
| §5.2.1 | AccessibleLimits §5.2.2 | main | yes | algebras accessible |
| §5.2.1 | EnrichedCategories §6.2.1 | this head | yes | `u_!`, `u_*` |
| §5.2.2 | EnrichedCategories §6.2.1 | this head | yes | adjoints of restriction |
| §5.2.2 | MonoidalModelCategories §3.3.1 | this head | yes | `V`-Quillen adjunction |
| §5.3.1 | ModelCategories §2.2.1 | main | yes | Quillen equivalence |
| §5.3.1 | MonoidalModelCategories §3.2.2 | this head | yes | detection through `M(f, Y)` |
| §5.3.2 | ModelCategories §6.1.2 | main | yes | ordinary diagrams |
| §5.3.2 | EnrichedCategories §3.2.1 | this head | yes | free `V`-category on `J` |
| Layer 1 Check | MonoidalModelCategories §4.3.1 | this head | yes | monoids |
| Layer 3 Check | ModelCategories §4.3.2 | main | yes | canonical structure on `Cat`, same generators |
| Layer 5 Check | MonoidalModelCategories §4.2.1 | this head | yes | modules, `A` cofibrant |
| Scope | KanQuillen §6.1.1 | this head | yes | agreement with realization |
| Scope | GeneralizedCohomology §G2.11 | main | yes | Bergner structure on its own base |
| Scope | LocalizationOfDGCategories §1.3 | open head | yes | model structure on DG categories |

Downstream use: §3.2.2 (headline 1, README summary), 8 clauses: closed symmetric monoidal model `V` → MonoidalModelCategories §2.1.1; combinatorial → ModelCategories Layer 4; monoid axiom → MonoidalModelCategories §4.1.1; `Cat(V)` → Mathlib `EnrichedCat` with Tau Ceti `EnrichedCat.category`; `π₀ C` → §2.1.1 (MonoidalModelCategories §2.3.1); Dwyer–Kan class → §2.2.1; `I′`, `J′` → §3.1.1, §3.1.3 (EnrichedCategories §7.2.3); existence and combinatoriality → ModelCategories §4.1.4, EnrichedCategories §7.2.2. Lean: not statable, docstring reason verified.

Downstream use: `exists_modelCategory_simplicialCategories` (headline 3, §4.4.3), 9 clauses: `EnrichedCat SSet` → Mathlib; its category → Tau Ceti `EnrichedCat.category`; `ModelCategory` → Mathlib; mapping-space weq → Tau Ceti `SSet.IsWeakHomotopyEquivalence`; `π₀` → Mathlib `SSet.π₀`; Kan fibrations → Mathlib scoped `fibrations`; trivial fibrations → Mathlib `monomorphisms.rlp`; Kan complexes → Mathlib `SSet.KanComplex`; terminal object → Mathlib `IsTerminal`. Elaborated, no section variable lost.

Downstream use: §5.1.1 (headline 4; BousfieldLocalization §3.2.1), 6 clauses: `V`-model category `M` → MonoidalModelCategories §3.1.1; small `V`-category `C`, `[C, M]` → EnrichedCategories §3.2.1; free maps `C(c,−)⊙i` → EnrichedCategories §4.2.3; transfer → ModelCategories §5.1.3; `V`-model structure on `[C, M]` → MonoidalModelCategories §3.1.1 with EnrichedCategories §4.2.3; combinatorial special case → Guillou–May Rems 4.34, 4.35. Lean: not statable, docstring reason verified.

- Source locators checked against the text: Muro 23 (Thms 1.1, 1.2, Cor. 1.3, §§1–3, Def. 4.3, Props 4.4, 4.6, (4.7), Cors 4.8, 4.9, Def. 4.10, Prop. 4.11, (4.13), Props 4.14–4.16, Cor. 4.15, §§6–7, Props 10.1, 10.2, Rem. 10.3, Thm 12.1); Berger–Moerdijk 11; HTT 31 (§A.3.2–A.3.3 as listed in the README, plus Def. A.2.6.12); Guillou–May 2; Bergner 1; Schwede–Shipley 1 (arXiv v1 Thm 3.1 (3) is the published Thm 4.1, as Muro's citation of the published Def. 3.3 confirms). All are at the cited numbers.
- Library declarations opened at the pins: Mathlib `EnrichedCategory`, `eId`, `eComp`, `EnrichedFunctor` (`CategoryTheory/Enriched/Basic.lean`), `EnrichedCat` (`Enriched/EnrichedCat.lean`), `ModelCategory` (`ModelCategory/Basic.lean`), `SSet.π₀` (`PiZero.lean`), `SSet.KanComplex`, the scoped fibrations `J.rlp` (`CategoryWithFibrations.lean`). Tau Ceti `EnrichedCat.category`, `SimplicialHomotopyCategory`, `mapHomotopyCategory`, `EnrichedFunctor.IsDwyerKanEquivalence` (realization weq), `SSet.IsWeakHomotopyEquivalence`, `weakEquivalence_of_isWeakHomotopyEquivalence`, `DGHomotopyCategory`, `EnrichedFunctor.IsQuasiEquivalence`.
- Cross-roadmap citations resolved: 58 (EnrichedCategories 20, ModelCategories 14, MonoidalModelCategories 15, KanQuillen 5, AccessibleLimits 2, GeneralizedCohomology 1, LocalizationOfDGCategories 1). The downstream consumer BousfieldLocalization §3.2.1 cites §5.1.1 correctly.
- Elaboration of `Suggested.lean` at the pins: one warning, the `sorry` at line 128. `#check` of all ten declarations: no section variable lost; types as in the README. The copy with Tau Ceti imports elaborates the same. One-tactic probe (`rfl`, `simp`, `infer_instance`, `exact ⟨inferInstance, by simp⟩`): none closes, so there is no padding. No `set_option`, no `lemma`, no sorry'd data.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: the import rule (two roadmap `Suggested` modules imported) is real and of form (N01). The note on `import Mathlib` takes no remark.
- Outside the folder: only the folders this pull request names as its own and the family index.
- Pull request text: one sentence out of date (C03); no summary block.

Overlap check: read InfinityCategoryFoundations, AdjunctionsAndLocalizations, DerivedInfinityCategories, CartesianFibrations and Straightening (open), and ModelCategories, the ModelCategoryTheory index and AccessibleLimits (main), plus GeneralizedCohomology (main) and LocalizationOfDGCategories (open). Shared objects and owners:
- the Bergner structure, Dwyer–Kan invertibility and simplicial diagram structures: GeneralizedCohomology §G2.11 on its own base, with the relation stated in the scope section (for the human reviewers);
- the Bergner structure, HTT A.3.2.24 fibrations and enriched diagram structures, consumed by the open ∞-category roadmaps: owned here, and cited there as a nonexistent "Part SimplicialCategories";
- the DG model structure: LocalizationOfDGCategories §1.3, cited;
- model-category foundations: ModelCategories and AccessibleLimits, cited.

Source independence: 66 locator passages and 6 further prose passages (Conventions, routes of §2.2.2, §3.3.2, §4.4.3, §5.2.1, the module docstring) compared with 6 sources (Muro, Berger–Moerdijk, HTT, Guillou–May, Bergner, Schwede–Shipley). Nothing is shared beyond bibliographic entries and statement-forced phrases; the longest run is 9 words, in §4.5.2 against HTT Cor. A.3.2.28. Largest share: HTT, 17 of 43 locator groups (Muro 16). Contents compared with HTT §A.3.2–A.3.3 and with Muro's contents: independent. Layer 1, §4.2 and the route of Layer 3 have no HTT counterpart, and the order is the one the Needs lines force (weak equivalences, model structure, fibrations, diagrams).

Research link: The headline is Muro's Dwyer–Kan model structure (2015), with Berger–Moerdijk (2013) and Lurie (HTT, 2009) for fibrant objects and Bergner (2007) for simplicial categories. These are the inputs that the open ∞-category roadmaps (InfinityCategoryFoundations, Straightening) cite from HTT §A.3, and BousfieldLocalization consumes §5.1.1. This rests on the README's references and the texts read.

## Not verifiable

- Dwyer–Kan, *Simplicial localizations of categories* (1980), §§4–7 (behind §1.1.2 for simplicial sets, §4.4.1, §4.4.2): the sources service found only the publisher's paywalled page for the DOI. The README cites it by locator only.

## Source issues

- **Gap** in HTT at the construction before Lemma A.3.2.26, p. 865: the source treats `C^K`, with hom objects `Map_C(X,Y)^K`, as an `S`-enriched category for every excellent `S`. It should require a diagonal `K → K ⊗ K` for its composition, which the Cartesian structure supplies. Affects the proof (of Thm A.3.2.24 for non-Cartesian `S`).
- **Misprint** in HTT at Def. A.2.6.12, p. 825: the source defines a perfect class of morphisms "in C" for a presentable category named A. It should read "in A". Affects nothing.

## For the human reviewers

- **Scope (ownership).** GeneralizedCohomology §G2.11 on main plans, for its realization-based Kan–Quillen base, the Bergner structure, excellence with Dwyer–Kan invertibility, the local description of fibrations and the simplicial diagram structures. §4.4.1–§4.4.3, the Lean headline and Layer 5 at `V` = simplicial sets state the same structures without geometric realization (README scope section; family index).
- **Scope (citations elsewhere).** The open ∞-category family (InfinityCategoryFoundations, AdjunctionsAndLocalizations, CartesianFibrations, DerivedInfinityCategories, Straightening) cites "ModelCategoryTheory, Part SimplicialCategories" and "Part EnrichedLocalization" for results this roadmap states (§4.3.2, §4.4.3, §4.5, §5.1–§5.3). Neither Part exists on main or in an open pull request.
- **Licence.** HTT was read from the author's own page (the URL the README gives).

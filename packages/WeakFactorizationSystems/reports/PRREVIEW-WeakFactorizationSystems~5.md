# Review of WeakFactorizationSystems (pull request #4659 at f67628f)
Folder: `TauCetiRoadmap/ModelCategoryTheory/WeakFactorizationSystems/`
**Verdict:** needs changes

**Summary.** Needs changes, for two reasons. §3.3.3 and §4.1.1 are stated for the classes of an arbitrary functorial factorization and are false there; they need the hypothesis that `(L, R)` is a weak factorization system. In `Suggested.lean` the definitions `copoint` and `point` each admit their naturality with `sorry`, and each closes in three lines. All five findings and all corrections of the previous review are repaired. There are three small corrections and one format note, none blocking, and two points for a human.

## R01 (P2) — §3.3.3 and §4.1.1 fail for the classes they are stated for: both need `(L, R)` to be a weak factorization system

§3.3.1 defines `Clov(L)` for any `FunctorialFactorizationData L R`, and §3.1.2 in the same layer stresses classes "not assumed to form a weak factorization system". §3.3.3 (line 222) then says that for a cloven `L`-map `(f, s)` and "a map `g` of `L`", `f ≫ g` has a cloven structure. Each labelled statement is one target, so an implementer reads it at the generality of §3.3.1, where it is false. Take `L = R =` all maps of sets with the factorization `f = 𝟙 ≫ f`. By the README's own second Check of §3.3, `Clov(L)` is the isomorphisms with their inverses. With `f = 𝟙_∗` and `g : ∗ ⟶ ∗ ⊔ ∗`, `g` is in `L` and `f ≫ g = g` is not an isomorphism, so it has no cloven structure. The proof (GKR, Lemma 2.12) lifts `g` against `p_{f ≫ g}`, which uses `L ≤ R.llp`.

§4.1.1 (line 246) has the same gap: `(L.inverseImage V).rlp.llp = L.inverseImage V` is stated for "a left adjoint `V`" with nothing said of `L`, and the Conventions entry it refers to does not say it either. For `V` the identity of sets and `L` the isomorphism class of `∅ ⟶ ∗`, the left side is the injections. The identity needs `L = R.llp` (dually `R = L.rlp`).

Smallest change: in §3.3.3 begin "for a weak factorization system `(L, R)` with a functorial factorization, …"; in §4.1.1 and in the Conventions entry say "for a weak factorization system `(L, R)` on `M`".

## R02 (P2) — `copoint` and `point` in `Suggested.lean` admit their naturality with `sorry` inside the definition

The file is the acceptance test, and a definition there carries no `sorry`: `ClovenLeftMap`, `ClovenRightMap` and every field of `AlgebraicWFS` are built on these two terms, so the structure the third headline quantifies over rests on an admitted field. Both fields are provable at once; in a scratch copy elaborated against the pins,

```lean
  naturality f g φ := by
    ext
    · exact (Category.comp_id _).trans (Category.id_comp _).symm
    · exact F.p.naturality φ
```

closes `copoint` (line 67), and for `point` (line 72) the two bullets are `exact F.i.naturality φ` and `exact (Category.comp_id _).trans (Category.id_comp _).symm`. Replace the two `sorry`s by these proofs.

## C01 — §5.3.2 does not say which lifting goes with which shifted system

"for these, the underlying weak factorization system of the lifted algebraic system is the lifted weak factorization system" (lines 378–379) reads as both liftings for both systems. GKR Prop. 4.1 gives the left-lifting for the system whose coalgebras are the cloven left maps, and the right-lifting for the one whose algebras are the cloven right maps, and nothing for the two mixed cases. Say "for the first along left adjoints, for the second along right adjoints".

## C02 — The *Needs:* lines of §4.1.2 and §4.1.3 have Part AccessibleLimits §7.1.3 on the wrong one

In §4.1.2 the pullback is accessible with colimits created, hence locally presentable by definition; §7.1.3 (complete exactly when cocomplete) is not used. In §4.1.3 the pullback is accessible with limits created, and local presentability needs exactly §7.1.3, which its line omits (it lists §7.1.1 instead). Move §7.1.3 to the line of §4.1.3.

## C03 — `ClovenLeftMap` and `ClovenRightMap` serve no theorem of `Suggested.lean` and are its only use of another roadmap's module

No stated theorem mentions the two abbreviations (lines 76, 80); they are the sole reason the file imports the `Suggested` module of Part AccessibleLimits, where the file is meant to be stated against the pinned Mathlib and Tau Ceti only. §3.3.1 already carries the definition. The file would be self-contained if the two abbreviations, the import and the `open` of that namespace were left out; or, if they are kept as a record of the intended form, the module docstring would say that no headline uses them.

## N01 — Lean names and the README

`IsAccessibleWFS`, `AlgebraicWFS`, `AlgebraicWFS.IsAccessible` and the five theorem names appear nowhere in the README (only `lFun`, `rFun`, `copoint`, `point` do, in §3.1.1), so a prose target cannot be matched to its formal statement by name.

## Previous findings

- R01 — repaired: §1.1.1 now reads "Prove: if `I ≤ J.rlp.llp` then `I.rlp.llp ≤ J.rlp.llp`"; the closure properties stand in the Conventions with their Mathlib names, and the contract lists `transfiniteCompositions_le_llp_rlp` and the coproduct-stability instance.
- R02 — repaired: §5.1.1 now has "`Rfun ⋙ Lfun ⟶ Lfun ⋙ Rfun`, whose component `Lfun (Rfun f) ⟶ Rfun (Lfun f)` is the square formed by the middle maps".
- R03 — repaired: "The objects of `Clov(L)` are the injections, and its morphisms are the pullback squares between them … Neither forgetful functor is full."
- R04 — repaired: "Smallness of `I` is sufficient, not necessary: … realized by the functorial factorization `f = f ≫ 𝟙`".
- R05 — repaired: "the set of such squares is a κ′-accessible functor of the arrow, for a regular κ′ ≥ κ for which the sources and targets … are κ′-presentable".
- C01–C05, N01 — repaired: "Riehl, Lemma 3.10 and Rem. 3.11"; "HKRS, Prop. 3.1.4 and Rem. 3.1.5"; the third headline is now stated in Lean; the contract for Part AccessibleLimits is §3.2.2, §5.1.2, §5.1.3, §6.1.1, §7.1.1–§7.1.3; §2.1.4 and §4.2.4 name local presentability; the bare targets carry "(Standard.)" and Rosický–Tholen is under References.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1.1–§1.1.3 | adjunction transposition; `Over X`; GKR footnote 3 | `F f ⧄ g ⟺ f ⧄ G g` gives both clauses of §1.1.2; lift in `C` of a square over `X` is over `X` | true | none |
| §1.2.1 | sets, generators `∅ ⟶ ∗`, `∗⊔∗ ⟶ ∗` | `(∅→∗) □ (∅→∗) = ∅→∗`; `(∅→∗) □ (2→∗) = 2→∗`; injection □ surjection surjective, also for empty source | true; Riehl Rem. 3.11 | none |
| §2.1.1–§2.1.4 (headline 1) | `I = ⊥`; `I = {∅→∗}` at ℵ₀; `I = {∅→ℕ}` | `⊥`: (isos, all), `Z` = source; one step `X ⊔ Y`; `Hom(ℕ,−)` not finitary, so §2.1.4 needs targets too, as stated | true; HTT A.1.2.5 (2) | none |
| §3.1.1, §3.1.2 | lift `t ∘ Z(u,v) ∘ s`; components of `ε`, `η` | `ε_f = (𝟙, p_f)`, `η_f = (i_f, 𝟙)`; both naturality squares close in Lean | true; GKR Lemma 3.1 | R02 |
| §3.2.1–§3.2.3 | `(isos, all)`; `Over X` | `Arrow`, `Over`, `Under` accessible instances at the pin; Rosický Def. 4.1, Rem. 4.2 (2) | true | none |
| §3.3.1 | (co)algebra equations | `(a,s) ≫ ε = 𝟙` forces `a = 𝟙`, `s ≫ p_f = 𝟙`, `f ≫ s = i_f`; dual `i_g ≫ r = 𝟙`, `r ≫ g = p_g` | matches GKR Def. 2.8 | none |
| §3.3.3 | `L = R = ⊤`, `f = 𝟙 ≫ f`, `g : ∗ ⟶ ∗⊔∗` | `Clov(L)` = isos; `𝟙_∗ ≫ g` not iso | false without wfs hypothesis | R01 |
| §3.3 Checks | `X ⟶ X⊔Y ⟶ Y`; `∅→∗` to `𝟙_∗` | `s` unique iff `f` injective; `inr ∗ ≠ inl ∗`; `Clov(R)` = sections; identity factorization: isos / all maps | true | none |
| §4.1.1 | `V = 𝟭`, `L = {∅→∗}` | `L.rlp.llp` = injections `≠ L`; with `L = R.llp`: `L.inverseImage V = (R.map G).llp` | needs `L = R.llp` | R01 |
| §4.1.2, §4.1.3 | which of colimits/limits is created | left: cocomplete accessible, no §7.1.3; right: complete accessible, §7.1.3 needed | true; Needs lines swapped | C02 |
| §4.2.1–§4.2.4 (headline 2) | sets → groups along forgetful; free functor | right class surjective homs, generator `F(∅→∗) = (1→ℤ)`; `F(A) → F(A) ∗ F(B∖A)` | true; GKR 2.15, 2.17, Thm 2.6 | none |
| §5.1.1 and `AlgebraicWFS` | types of all four law fields; `f = 𝟙 ≫ f` | `Δ_f : i_{p_f} ⟶ p_{i_f}`, left `Z f → Z(i_f)`, right `Z(p_f) → Z f`; counit law forces `δ.left = 𝟙`; identity model satisfies all fields | right direction, inhabited | none |
| §5.1.2–§5.1.4 | GKR Lemma 3.3, Thm 3.6 | square `(𝟙_a, Uf) : 𝟙_a ⟶ Uf` agrees with proof of GKR Prop. 4.5 | true | none |
| §5.2.1–§5.2.3 (headline 3) | density argument; converse by unfolding | natural lifts against dense `J ⊂ Clov(L)` extend to `L g`, so `R' = R`; `←` is immediate, `→` is GKR Prop. 3.5 | true; not closed by one tactic | none |
| §5.3.1, §5.3.2 and Checks | `ℤ/6`-modules, `V = ℤ/2 ⊗ −`; `{1,e}`-sets | retract `0→ℤ/6` of `f` with `V f` iso forces `V r = 0` onto `ℤ/2 ≠ 0`; point is a retract of `M` via `e` | true; §5.3.2 pairing unclear | C01 |

- Downstream use: lifting theorem §4.2.3 (Part ModelCategories, lifted model structures), 5 clauses: accessible wfs → §3.2.1 `IsAccessibleWFS`; adjoint → Mathlib `Functor.IsLeftAdjoint`/`IsRightAdjoint`; `K` locally presentable → Mathlib `IsLocallyPresentable`; lifted pair → Mathlib `inverseImage`, `rlp`, `llp`; accessibility of the result → §3.2.1. Both Lean statements elaborate.
- Downstream use: small object argument §2.1.1–§2.1.2 (Parts ModelCategories, CylinderModelStructures, BousfieldLocalization), 4 clauses: small `I` → Mathlib `IsSmall`; locally presentable → Mathlib; conclusion → Mathlib `HasSmallObjectArgument`, `IsWeakFactorizationSystem`; local smallness → found by instance at the pin.
- Source locators read at the text: 38 (GKR 26 at GKR lines 211–954; HKRS 4 at lines 781–821; Rosický 4 at lines 305–335; Beke 1 at line 275; HTT 1 at line 36664; Riehl 2 at lines 490, 506); all as cited.
- Library declarations opened or elaborated at the pin: 36 names of the Mathlib contract by `#check`, all present; `IsCardinalForSmallObjectArgument`, `HasSmallObjectArgument`, `IsLocallyPresentable` printed; `Presentable/Comma.lean` instances for `Arrow`, `Over`, `Under`; no `IsWeakFactorizationSystem` on `Cᵒᵖ`, `Over X` or from `HasSmallObjectArgument` at the pin.
- Cross-roadmap citations resolved on main: 7 sections of Part AccessibleLimits (§3.2.2, §5.1.2, §5.1.3, §6.1.1, §7.1.1, §7.1.2, §7.1.3), all with the cited subject; that Part's consumer list names the same seven. Part ModelCategories and Part MonoidalModelCategories at their open heads cite only sections that exist here.
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Targeted build passes; `Suggested.lean` gives seven `sorry` warnings (five theorems, and the two definitions of R02) and nothing else. `#check @name` on the 12 non-trivial declarations: every binder of the README statements present; nothing changed.
- One-tactic probe on the five theorems (`infer_instance`, `simp` with the definitions unfolded, `rfl`): none closes. No padding among the theorems.
- Title and description read against the head: no sentence contradicted; the pull request changes this folder and this Part's entry in the family index only.

Overlap check: read ModelCategories and MonoidalModelCategories (open, same series) and AccessibleLimits (main); nothing shared: AccessibleLimits hands weak factorization systems to this Part, the other two cite §1.1–§4.2 and §1.2.1 and restate none of it. OrthogonalFactorization and CommRingFactorizationSystems (open) state the small object argument only for their own generator families; the cellular description without retracts is theirs and is excluded here.

Source independence: 38 passages compared with 6 sources (GKR, HKRS, Rosický, Beke, HTT, Riehl), none shared beyond statements of a dozen words that the mathematics forces; largest share GKR, 22 of 32 locators; contents compared with GKR: independent (Layers 3–5 keep the order that the lines "§4.1.2 needs §3.3.2" and "§5.3.1 needs §4.1.2" force; Layers 1–2, §3.1.2, §3.2.2–§3.2.3, §4.2.4 and §5.2.2 are not from its §2). Hovey's text could not be read.

Research link: Layer 4 is the lifting theorem of Garner–Kędziorek–Riehl (2020), which corrects Hess–Kędziorek–Riehl–Shipley (2017) on induced model structures; Layers 3 and 5 are Rosický's accessible weak factorization systems (2017) and the Bourke–Garner recognition theorem (2016). Rests on the sources read and the README's Downstream consumers.

## Not verifiable

- Hovey, Lemma 4.2.4 (§1.2.1): no legal copy readable; the statement was checked by direct argument and against Riehl, Rem. 3.11.
- Garner 2009, 4.22; Bourke–Garner 2016, Thm 6 and Prop. 13; Rosický–Tholen 2002, Thm 2.4: cited through GKR and HKRS, which were read; the primary texts were not.
- GKR Thm 3.6 (ii): the two squares are diagrams the text extraction does not carry; the left one was confirmed from the proof of GKR Prop. 4.5, the right one by duality only.

## Source issues

- **Misprint** in GKR at proof of Lemma 2.11, p. 7: the source says the category of cloven left maps is complete and that of cloven right maps cocomplete; it should be cocomplete and complete respectively; affects nothing.
- **Misprint** in GKR at Proposition 2.3 (2), p. 5: the source says the left-lifted model structure exists on `C`; it should be on `K`; affects nothing.
- **Misprint** in GKR at proof of Proposition 4.5, p. 18: the source refers to hypothesis (i) of Theorem 2.6; it should be Theorem 3.6; affects nothing.
- **Misprint** in GKR at Remark 4.7, p. 18: the source writes the second double functor as landing in the algebras of the sharp-shifted system; it should be the flat-shifted one, as its next line confirms; affects nothing.

## For the human reviewers

- **Scope.** The open family in #2269 states the small object argument for locally presentable categories under the same declaration name (its `ModelCategories/Suggested.lean`, line 52, README §1.4.1); the description says this series will supersede it.
- **Licence.** Riehl, *Inductive presentations of generalized Reedy categories*, is an unpublished preprint read from the author's own page; HTT was read from the author's PDF.
- **Not tested.** Hovey, *Model Categories*, Lemma 4.2.4 (one locator of §1.2.1) could not be read; wording was not compared with it.

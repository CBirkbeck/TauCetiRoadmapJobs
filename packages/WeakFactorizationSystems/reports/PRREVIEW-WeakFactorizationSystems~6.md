# Review of WeakFactorizationSystems (pull request #4659 at 2659977)
Folder: `TauCetiRoadmap/ModelCategoryTheory/WeakFactorizationSystems/`
**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 96 lines changed since `f67628f`, and both findings of the previous review are repaired without a new defect. §3.3.3 and §4.1.1 now carry the hypothesis that `(L, R)` is a weak factorization system, and `copoint` and `point` in `Suggested.lean` are proved. The three small corrections and the format note are repaired as well; this report has no finding, no small correction and no format note. Three points for a human are carried over.

## Previous findings

- R01 — repaired: §3.3.3 reads "for a weak factorization system `(L, R)` with a functorial factorization, a cloven `L`-map `(f, s)` and a map `g` of `L`"; §4.1.1 and the Conventions entry read "for a weak factorization system `(L, R)` on `M`".
- R02 — repaired: both `naturality` fields are proved (`ext`, then `F.p.naturality φ`, respectively `F.i.naturality φ`, and the identity bullet); neither definition depends on `sorryAx`.
- C01 — repaired: "For the first, the underlying weak factorization system of its lifting along a left adjoint is the left-lifted weak factorization system; for the second, … along a right adjoint is the right-lifted".
- C02 — repaired: the *Needs:* line of §4.1.2 is "§3.3.2; Part AccessibleLimits §3.2.2, §6.1.1, §7.1.2"; that of §4.1.3 adds §7.1.3, and its new proof route uses §7.1.1 and §7.1.3 as cited.
- C03 — repaired: `ClovenLeftMap`, `ClovenRightMap`, the import of the Part AccessibleLimits module and the `open` of its namespace are gone; the file imports Mathlib only, and no roadmap, on main or open, names the two abbreviations.
- N01 — repaired: §2.1.1, §3.2.1, §3.2.2, §4.2.3, §5.1.1, §5.2.1 and §5.2.3 each name their declaration "in `Suggested.lean`"; all eight names are declared, and `fact` is the field of `AlgebraicWFS`.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.3.3 with its proof route | sets, `X ⟶ X ⊔ Y ⟶ Y`, `f : A ↪ B`, `g : B ↪ C`; general square | `t(c) = inl a` if `c = g f a`, else `inr c`; `g ≫ t = s ≫ Z(𝟙, g)`. General: `s ≫ Z(𝟙,g) ≫ p_{f≫g} = s ≫ p_f ≫ g = g`, `f ≫ g ≫ t = i_f ≫ Z(𝟙,g) = i_{f≫g}` | true; previous counterexample `(⊤, ⊤)` has `⊤.rlp` = isomorphisms, so it is excluded | none |
| §4.1.1 with its proof route | `V = 𝟭` on sets with (injections, surjections); §1.1.2 for `Gᵒᵖ ⊣ Vᵒᵖ` | `L.rlp.llp` = surjections`.llp` = injections = `L`; `(Rᵒᵖ.map Gᵒᵖ).rlp = (Rᵒᵖ.rlp).inverseImage Vᵒᵖ` unopposes to `(R.map G).llp = R.llp.inverseImage V` | true; `{∅ ⟶ ∗}` is no weak factorization system, excluded | none |
| Conventions, directions of lifting | same as §4.1.1; GKR (2.2), p. 5 | `(V⁻¹L, (V⁻¹L).rlp)` and `((U⁻¹R).llp, U⁻¹R)`, for a weak factorization system, as the source defines them | agrees | none |
| §4.1.2, §4.1.3 *Needs:* and route | which of colimits, limits is created | left: accessible and cocomplete, locally presentable by definition, §7.1.3 unused; right: accessible and complete, §7.1.3 gives cocomplete, §7.1.1 gives `Arrow C` complete | true; lines match the routes | none |
| §5.3.2 | GKR Props 4.1, 4.5 and second proof of Thm 2.6 | sharp-shifted system (coalgebras = cloven left maps) is left-retract-closed, Prop. 4.1 gives the left-lifting; flat-shifted dually the right-lifting | true; pairing now stated | none |
| `copoint`, `point` | components and both naturality squares | `ε_f = (𝟙, p_f)`, `η_f = (i_f, 𝟙)`; left/right components close by `comp_id`/`id_comp` and by naturality of `p`, `i`; axioms `propext`, `Classical.choice`, `Quot.sound` only | true, no `sorry` | none |
| `isAccessibleWFS_iff_exists_algebraicWFS` against §5.2.3 | elaborated type | `IsAccessibleWFS L R ↔ IsWeakFactorizationSystem L R ∧ ∃ A : AlgebraicWFS L R, A.IsAccessible`: the first clause of §5.2.3 and its converse | as the README now says | none |

The rows for the untouched statements stand as in the previous review, of `f67628f`.

- Source locators read at the text, changed passages only: 7 (GKR (2.2) at GKR line 226; Lemma 2.12 at lines 359–377; Lemma 2.14 at lines 407–420; Props 4.1, 4.2, 4.5 at lines 831, 855, 918; second proof of Thm 2.6 at lines 962–969); pages 5, 7–8, 8, 16–18 as cited.
- Library declarations checked at the pin: `MorphismProperty.llp_rlp_llp` (`T.llp.rlp.llp = T.llp`), `MorphismProperty.rlp_llp_rlp`, `Adjunction.hasLiftingProperty_iff`, by `#check`; both new *Needs:* names are in the Mathlib contract.
- Cross-roadmap citations resolved on main: Part AccessibleLimits §3.2.2, §6.1.1, §7.1.1, §7.1.2, §7.1.3, each with the subject cited; its consumer list names the same seven sections as this README's contract.
- Dependency check: `depcheck: 49 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks pass at this head. `Suggested.lean` elaborates with five `sorry` warnings, one per theorem, and nothing else (seven at the previous head). `#check @name` on `copoint`, `point`, `AlgebraicWFS.fact`, `AlgebraicWFS.IsAccessible` and the third headline: types as the README states them; nothing changed.
- No theorem statement changed, so the one-tactic probe of the previous review stands.
- Title and description read against this head: no sentence contradicted; the description never mentioned the two removed abbreviations or the removed import; the pull request changes this folder and this Part's entry in the family index only.

Overlap check: read ModelCategories and MonoidalModelCategories (open, same series) and AccessibleLimits (main); nothing shared, as in the previous review; the change adds no object and removes two abbreviations nobody cites.

Source independence: changed passages only; 7 passages compared with 1 source (GKR), none shared beyond what the mathematics forces (the two new proof routes are one sentence each in the roadmap's words); largest share GKR, 22 of 32 locators; the diff adds, removes and reorders no layer, so the arrangement was not compared again. Hovey's text could not be read.

Research link: Layer 4 is the lifting theorem of Garner–Kędziorek–Riehl (2020), which corrects Hess–Kędziorek–Riehl–Shipley (2017) on induced model structures; Layers 3 and 5 are Rosický's accessible weak factorization systems (2017) and the Bourke–Garner recognition theorem (2016). Rests on the sources read and the README's Downstream consumers.

## Not verifiable

- Hovey, Lemma 4.2.4 (§1.2.1, untouched): no legal copy readable.
- Garner 2009, 4.22; Bourke–Garner 2016, Thm 6 and Prop. 13; Rosický–Tholen 2002, Thm 2.4 (untouched passages): cited through GKR and HKRS; the primary texts were not read.
- GKR, Claim 3.10 and (3.12), which Prop. 4.1 refers to: the left and right cases were matched through the second proof of Thm 2.6, p. 18, not at the claim itself.

Automatic checks set aside as false positives: a run of the checks without the nested-family setting reports the family index `TauCetiRoadmap/ModelCategoryTheory/README.md` as a change outside the folder; it is the pull request's own file (this Part's entry in the index).

## Source issues

- **Misprint** in GKR at proof of Lemma 2.11, p. 7: the source says the category of cloven left maps is complete and that of cloven right maps cocomplete; it should be cocomplete and complete respectively; affects nothing.
- **Misprint** in GKR at Proposition 2.3 (2), p. 5: the source says the left-lifted model structure exists on `C`; it should be on `K`; affects nothing.
- **Misprint** in GKR at proof of Proposition 4.5, p. 18: the source refers to hypothesis (i) of Theorem 2.6; it should be Theorem 3.6; affects nothing.
- **Misprint** in GKR at Remark 4.7, p. 18: the source writes the second double functor as landing in the algebras of the sharp-shifted system; it should be the flat-shifted one, as its next line confirms; affects nothing.

## For the human reviewers

- **Scope.** The open family in #2269 states the small object argument for locally presentable categories under the same declaration name (its `ModelCategories/Suggested.lean`, README §1.4.1); the description says this series will supersede it.
- **Licence.** Riehl, *Inductive presentations of generalized Reedy categories*, is an unpublished preprint read from the author's own page; HTT was read from the author's PDF.
- **Not tested.** Hovey, *Model Categories*, Lemma 4.2.4 (one locator of §1.2.1) could not be read; wording was not compared with it.

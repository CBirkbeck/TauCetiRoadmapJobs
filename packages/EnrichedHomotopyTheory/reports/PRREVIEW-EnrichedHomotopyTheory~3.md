# Review of EnrichedHomotopyTheory (pull request #4666 at 8b13ee6)
Folder: `TauCetiRoadmap/ModelCategoryTheory/EnrichedHomotopyTheory/`
**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: §5.1.1 states the projective structure on enriched diagrams for a cofibrantly generated `M` without the smallness hypothesis on the generating cofibrations that both its source (Guillou–May, Thm 4.32) and its own supplier (Part ModelCategories §5.1.3) require. The six findings of the previous review are all repaired at this head. There are three small corrections and three format notes, none blocking. Left for a human: the overlap with the older pull request #2269 and with GeneralizedCohomology §G2.11, and the Tau Ceti declarations that exist only after the pinned revision.

## R01 (P2) — §5.1.1 drops the hypothesis that the free maps on generating cofibrations admit the small object argument

As stated, the target cannot be proved from what it cites: without smallness for the generating cofibrations there is no factorization into a projective cofibration followed by a trivial fibration. In §5.1.1 (line 390) `M` is only "cofibrantly generated … with small limits and colimits", and the hypothesis on `C` concerns the maps `C(c, c') ⊙ j` for generating *trivial* cofibrations `j` alone ("admit the small object argument and their cell complexes are weak equivalences"). Guillou–May, Thm 4.32, assumes that both sets `F I_M` and `F J_M` admit the small object argument, and the acyclicity condition for `F J_M` (GuillouMay line 1717). The supplier the target lists, Part ModelCategories §5.1.3, has the same two conditions: "`I.map F` and `J.map F` admit the small object argument". Smallness of the domains of `I` relative to `I`-cell complexes of `M` does not give smallness relative to cell complexes of the maps `C(c, c') ⊙ i`, which is a different class.

Smallest change: "such that the maps `C(c, c') ⊙ i` and `C(c, c') ⊙ j`, for generating cofibrations `i` and generating trivial cofibrations `j`, admit the small object argument, and the cell complexes of the latter are weak equivalences". The sentence "The hypothesis holds when the hom objects of `C` are cofibrant and `M` is combinatorial" stays true, and the headline in the Summary (combinatorial `M`) is unaffected.

## C01 — §4.5.1 and §4.5.2 assume a Cartesian base, which neither the source nor its proof uses

Both targets are stated "for `V` as in §4.3.2", which includes that the monoidal structure is Cartesian. HTT Prop. A.3.2.27 and Cor. A.3.2.28 assume `S` excellent only, and the proof of A.3.2.27 (HTT line 40424) uses just the model structure on `Cat(V)` and that `K ↦ [1]_K` sends injective trivial cofibrations of diagrams to injective trivial cofibrations; it does not use Thm A.3.2.24, where the Cartesian hypothesis was added here. Stating §4.5 "for `V` excellent" would keep the source's generality; the *Needs* line of §4.5.1 would then cite §4.3.1 and §3.2.2 instead of §4.3.2.

## C02 — Two different notions of "generating set of intervals" are used and neither is defined

§3.1.2 (line 179) says "Define … a generating set of intervals" and gives no definition; §4.2.1 (line 276) says "generating among such". They are not the same notion. Muro, Def. 4.10: for every `V`-category `K` and every two distinct objects isomorphic in `π₀ K`, some member of the set maps to `K` hitting them. Berger–Moerdijk, Def. 1.11: every interval is a retract of a trivial extension of a member. An implementer has to open both papers to know what §3.1.2 asks to construct and what §4.2.1 asserts. One clause in each place would do.

## C03 — The last clause of the Lean headline introduces its instance by `letI` inside the statement

In `exists_modelCategory_simplicialCategories` the clause on fibrant objects reads `(letI := M; ∀ C, IsFibrant C ↔ IsLocallyKan C)`, while the four clauses before it name the structure explicitly (`@fibrations _ _ M.categoryWithFibrations`). A `letI` in a statement leaves an instance that later uses of the theorem must match syntactically. Writing the clause in the same explicit form as the others, on the fibration structure of `M`, removes it; the mathematics does not change.

## N01 — `Suggested.lean` imports two other roadmaps' `Suggested` modules

Lines 4–5 import `TauCetiRoadmap.EnrichedCategories.Suggested` (for the instance `enrichedCatCategory`) and `TauCetiRoadmap.ModelCategoryTheory.KanQuillen.Suggested` (for `IsWeakHomotopyEquivalence`). The house form is `import Mathlib` plus `TauCeti.*` modules only, and both imported roadmaps are still pull requests. The docstring says why (the Tau Ceti declarations are after the pin); once the pin has `CategoryTheory.EnrichedCat.category` and `SSet.IsWeakHomotopyEquivalence`, the file can import those instead.

## N02 — "at Tau Ceti `main` after the pinned revision `2fd255d`" dates the text

The phrase stands in the Conventions (lines 54–55, 62), §2.2.2, the scope section, the supplier contracts and the module docstring. It is accurate today and stops being so at the next pin update. The supplier contracts are the one place that needs it; elsewhere the declaration name alone would do.

## N03 — The supplier contracts omit Part KanQuillen §6.1.1

The scope section (line 480) uses Part KanQuillen §6.1.1 for the agreement of the two Kan–Quillen structures; the contract line lists §1.3.2, §1.4.3, §2.3.2 only.

## Previous findings

- R01 (isomorphism lifting at too great a generality) — repaired: §4.1.2 now reads "every fibration of §3.2.2 is a local fibration, and every fibrant `V`-category is locally fibrant"; the lifting clause is in §4.2.1 under Berger–Moerdijk's hypotheses, with a proof route, and in §4.3.2 for fibrant targets.
- R02 (§4.4.1 isomorphism) — repaired: §4.4.1 is now about `C⟨f⁻¹⟩`, the pushout along `[1]_𝟙 ⟶ [1]^∼_V`, whose category of `n`-simplices "is the localization of the category of `n`-simplices of `C` at the degenerate image of `f`"; §4.3.1 separates `C⟨f⁻¹⟩` from `C[f⁻¹]`.
- R03 (products) — repaired: §2.1.1 no longer claims that `π₀` preserves products.
- R04 (Tau Ceti declarations absent at the pin) — repaired as text: every such declaration is now cited as "at Tau Ceti `main` after the pinned revision `2fd255d`", which I confirmed on Tau Ceti's main branch; the pin itself is for the human reviewers.
- R05 (GeneralizedCohomology) — repaired: the scope section names GeneralizedCohomology §G2.11 and says how §4.4.3 and Layer 5 relate to it.
- R06 (DGAInfinity) — repaired: the scope section now says the differential graded case is stated in LocalizationOfDGCategories §1.3, that DGAInfinity states no model structure, and that the spectral case is not a target.
- C01–C06, N01, N02 — all repaired (interval existence is a conclusion of §4.2.1; §4.3.3 "need not be Cartesian"; "Props A.3.3.6, A.3.3.7"; contracts list the six missing sections; "not symmetric in general"; §5.2.1 has a proof route and §5.3.1 says "for excellent `V`"; layer dependencies; the docstring names the missing headlines). The question on §3.3.2 is answered by its new proof route, which I checked step by step.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.1.1 graphs, not braided | `S` two points, `V` sets, `A = E₁₂`, `B = E₂₁` | `A ⊗ B = E₁₁`, `B ⊗ A = E₂₂`, not isomorphic; `S` a point gives `V`, symmetric | "not symmetric in general" true | none |
| §1.1.2, §1.1.3 fiber structure | Muro §3, Rem. 10.3; sets with trivial structure | generators `T_S(I_S)`, `T_S(J_S)`; endomorphism objects pseudo-cofibrant, others cofibrant; trivial case: weak equivalences = isomorphisms | agrees | none |
| §2.1.1 `π₀` | Muro §1, proof of Prop. 4.11 | λ with `𝟙` λ-presentable; λ-filtered ⊂ λ'-filtered for λ' ≥ λ gives "every large enough" | agrees | none |
| §2.1.2 equivalences | HTT Def. A.3.2.9, Rem. A.3.2.10 | cofibrant `𝟙`, fibrant `C(x, y)`: `Ho(V)(𝟙, C(x,y))` = homotopy classes of maps | agrees | none |
| §2.2.1 Dwyer–Kan class | sets trivial; one object into two-object category with homs `Δ[0]`; into discrete two-object category | equivalences of categories; fully faithful and `0 ≅ 1`: yes; hom to second object `∅`, not essentially surjective: no | Checks true | none |
| §2.2.2 simplicial case | Tau Ceti main `SimplicialHomotopyCategory.homEquiv`; Part KanQuillen §1.3.2 | hom sets `SSet.π₀` of mapping spaces on both sides; `π₀` invariant under weak equivalence | agrees | none |
| §3.1.1 `I′` | empty category `⟶ [0]_V` | lifts against `[1]_K ⟶ [1]_L` vacuously (no functor `[1]_K ⟶ ∅`); not surjective on objects | `∅ ⟶ [0]_V` needed, Check true | none |
| §3.1.2, §3.1.3 intervals, `J′` | Muro Def. 4.10, (4.13), Props 4.14, 4.16 | `θ_I` from cofibrant replacement of `i^*I` to `Ĩ ⟶ I` trivial fibration; converse of 4.16 needs generating set | agrees; definitions missing | C02 |
| §3.2.2 existence | Muro Thm 1.1; sets trivial vs Part ModelCategories §4.3.2 | hypotheses identical; cofibrations injective on objects, fibrations isofibrations, `θ` = object into walking isomorphism | agrees | none |
| §3.2.3 cofibrations locally | Muro Prop. 7.7, Cor. 4.9 | `H ⟶ f_*H` iso on homs for injective `f`; new homs `𝟙`, `∅`; fiber cofibration with pseudo-cofibrant source is local cofibration | true | none |
| §3.3.1 left properness | Muro Thms 1.2, 12.1, Cor. 1.3 | strong unit axiom holds for cofibrant unit; locally cofibrant ⊂ locally pseudo-cofibrant | agrees | none |
| §3.3.2 change of base | images of `I′`, free maps on `J`, `θ_G` | `[1]_{FK} ⟶ [1]_{FL}`, `∅ ⟶ [0]_W`; `F(θ_G)` local weak equivalence (cofibrant homs), `0 ≅ 1` in `π₀ F(G̃)` by functoriality | route sound | none |
| §4.1.1, §4.1.2 | HTT Def. A.3.2.7; Muro Rem. 10.3 | quasi-fibration = lift isomorphisms out of `F(X)`; "fibrations are local fibrations, not a characterization" | agrees | none |
| §4.2.1 Berger–Moerdijk | BM Thm 1.10, Prop. 1.4 (ii), Def. 1.2, Lemma 1.12, §2.2, Def. 2.17 | combinatorial + filtered-colimit-stable ⇒ compactly generated; + monoid axiom ⇒ adequate; same trivial fibrations and weak equivalences as §3.2.2 | same model structure; lifting route sound | none |
| §4.3.1 invertibility | HTT A.3.2.11–A.3.2.14 | `C⟨f⁻¹⟩` pushout along `[1]_S ⟶ [1]^∼_S`; `C[f⁻¹]` along `E`; fibrant test by left properness | agrees | none |
| §4.3.2, §4.3.3 | HTT Def. A.3.2.16, Thm A.3.2.24, Lemma A.3.2.20; sets trivial | (A1)–(A5); `T : S ⟶ S'`, (A5) for `S` ⇒ for `S'`; trivial sets: all fibrant, fibrations isofibrations in both §4.2.1 and §4.3.2 | agrees, direction right | none |
| Layer 4 Check, abelian groups | HTT Ex. A.3.2.19 | trivial structure on a closed symmetric monoidal presentable category is excellent; `⊗` on abelian groups not Cartesian | Check true | none |
| §4.4.1 degreewise localization | `[1]_𝟙 ⟶ [1]^∼` bijective on objects | pushout has objects of `C`; degree `n`: `C_n ⊔_{[1]} Iso` = `C_n[s(f)⁻¹]` | true | none |
| §4.4.3 route | cell `[1]_{∂Δ[n]} ⟶ [1]_{Δ[n]}` in degree `m` | generators `Δ[n]_m ∖ ∂Δ[n]_m`; `s(x) ∈ ∂Δ[n]` ⇒ `x = d s(x) ∈ ∂Δ[n]`, so degeneracies preserve them | true | none |
| §4.5.1, §4.5.2 | HTT Prop. A.3.2.27, Cor. A.3.2.28 | source: excellent `S`; README: excellent and Cartesian; proof uses neither A.3.2.24 nor products | narrower than source | C01 |
| §5.1.1 projective structure | Guillou–May Thm 4.32; Part ModelCategories §5.1.3 | source and supplier: `F I` and `F J` admit small object argument, `F J` acyclic; README: condition on `j` only | hypothesis missing | R01 |
| §5.1.2 and its Check | cochain complexes over `ℤ`, `A = ℤ/2` | `A ⊗ (0 ⟶ ℤ) = (0 ⟶ ℤ/2)`, not a cofibration; free module `A` projectively cofibrant, `ℤ/2` not projective | Check true | none |
| §5.2.1 injective structure | acyclicity for left induction along `u^*` | `u_!(i_c)` at `d` = `∐_c C(c, d) ⊙ i_c`, cofibration by hypothesis; so `u^*p` levelwise trivial fibration | route sound | none |
| §5.3.1 invariance | unit on a cell `C(c, −) ⊙ (A ⟶ A')`, `A` not cofibrant | comparison of pushouts factors through a pushout of a weak equivalence of cofibrants and a retract of a trivial cofibration (K. Brown factorization of `C(c,d) ⟶ C'(uc,ud)`) | statement holds | none |
| Lean `exists_modelCategory_simplicialCategories` | elaborated type; empty category; terminal target | 5 clauses = §2.2.2, §3.2.2, §4.1.2, §4.4.3 (twice); `∅ ⟶ [0]` not in `localTrivialFibrationsSurjective`; `C ⟶ *` local Kan fibration iff `C` locally Kan | README and Lean agree | C03 |
| Lean `IsoInHomotopyCategory`, `HasIsoLifting` | `eComp X Y X (f, g)` vs `eId X` | composite `g ∘ f` in `(X ⟶ X)₀` compared in `π₀`; every class of `π₀` has a vertex, so vertexwise form = isomorphism in `π₀ C`; lifting = isofibration of `π₀ F` | definitions are the intended ones | none |

- Downstream use: Dwyer–Kan model structure (§3.2.2; Summary headline; Muro Thm 1.1), 6 clauses: `V` monoidal model category → Part MonoidalModelCategories §2.1.1; combinatorial → Part ModelCategories Layer 4; monoid axiom → Part MonoidalModelCategories §4.1.1; `Cat(V)` → Mathlib `EnrichedCat`, EnrichedCategories §7.1.1; Dwyer–Kan equivalences → §2.1.1, §2.2.1; local trivial fibrations surjective on objects → Conventions, §3.1.1.
- Downstream use: model structure on simplicial categories (§4.4.3; in `Suggested.lean`), 5 clauses: weak equivalences → `IsDwyerKanEquivalence`, §2.2.2; trivial fibrations → `IsLocalTrivialFibrationSurjective`; local Kan fibrations → Mathlib scoped `fibrations SSet`; isomorphism lifting → `HasIsoLifting`, §4.1.1; fibrant objects → `IsLocallyKan`, Mathlib `SSet.KanComplex`. Scratch `#check` of all 10 declarations: no section variable lost.
- Downstream use: projective structure (§5.1.1; consumer Part BousfieldLocalization §3.2.1), 5 clauses: `V`-model category `M` → Part MonoidalModelCategories §3.1.1; `[C, M]` → EnrichedCategories §3.2.1; levelwise tensors → EnrichedCategories §4.2.3; small-object and acyclicity hypotheses → this README, incomplete (R01); induced structure → Part ModelCategories §5.1.3.
- Source locators checked against the text: 31 (Muro 14, HTT 12, Berger–Moerdijk 3, Guillou–May 1, Bergner 1); all found at the cited numbers.
- Library declarations opened at the pin: Mathlib `EnrichedCat.bicategory` (`CategoryTheory/Enriched/EnrichedCat.lean`), `SSet.π₀` (`AlgebraicTopology/SimplicialSet/PiZero.lean`), `SSet.KanComplex` (`KanComplex.lean`), `CategoryWithFibrations.lean`; Tau Ceti `EnrichedFunctor.IsQuasiEquivalence`, `TauCeti.DGHomotopyCategory`. The four declarations cited as after the pin were confirmed on Tau Ceti's main branch.
- Cross-roadmap citations resolved: 9 of EnrichedCategories, 12 of Part ModelCategories, 2 of Part AccessibleLimits (on main), 12 of Part MonoidalModelCategories, 4 of Part KanQuillen, GeneralizedCohomology §G2.1 and §G2.11 (main), LocalizationOfDGCategories §1.3 (open), DGAInfinity (main), Part BousfieldLocalization §3.2.1 (open); all present with the cited subject.
- Dependency check output: "depcheck: 46 roadmaps, 162 edges, 0 problem(s)"; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: one warning, the `sorry` of line 124. One-tactic probe on a copy (`simp`, `rfl`, `infer_instance`, one `exact`): the theorem does not close; the file has no padding.
- Pull request text against the head: adds one roadmap and the family index entry, suppliers as listed; no sentence contradicted.

Overlap check: read SimplicialCategories (#2269), MonoidalModelCategories (#4665), BousfieldLocalization (#4667), GeneralizedCohomology (main), AccessibleLimits (main); the model structure on simplicial categories and the simplicial diagram structures: also stated by GeneralizedCohomology §G2.11 on its own base, relation stated in the scope section; the general-base structures: also planned in SimplicialCategories Layers 5–6 (#2269), which this series is said to supersede, left to the human reviewers; monoidal and `V`-model categories: owner Part MonoidalModelCategories, cited.

Source independence: 12 passages compared with 5 sources, none shared beyond what the mathematics forces (longest shared run 9 words, in the statement of §4.5.2); largest share HTT, 17 of 39 locator groups; contents compared with HTT §A.3.2–§A.3.3 and Muro §§2–12: independent (Layers 1–3 are organised around the fibers and Muro's generators, §4.2 and §4.4 have no counterpart in HTT, and the order of Layer 5 is forced by §5.1.1 → §5.2.2 → §5.3.1).

Research link: The headline is Muro's Dwyer–Kan model structure (2015), with Berger–Moerdijk (2013) and Lurie (2009) for fibrant objects and Bergner (2007) for simplicial categories; these underlie differential graded and spectral categories and the comparison of simplicial categories with quasicategories. Rests on the README's references and the texts read.

## Not verifiable

- Dwyer–Kan, *Simplicial localizations of categories* (1980), §§4–7, cited for §1.1.2, §4.4.1, §4.4.2: no open copy; cited by locator only. §4.4.2 rests on it alone.
- Schwede–Shipley (2000), Thm 4.1, cited for §1.1.2: cited by locator only; not read.
- Berger–Moerdijk, Prop. 2.24: read only through its summary at the start of their §2 and its use in the proof of Thm 1.10.

Automatic checks set aside as false positives: the report that thirteen files outside the folder are changed. They are the sibling roadmaps of the stacked series, which the base branch carries with the same content under other commits; comparing the tip of the base with this head directly shows only this folder and the four-line entry in the family index (and one line of a sibling's Lean file that differs between the two copies of the stack).

## Source issues

- **Gap** in HTT at the construction of the cotensor `C^K` before Lemma A.3.2.26, printed page 865: the source says `C^K`, with hom objects the cotensors by `K`, is an `S`-enriched category for any excellent `S`; it should be assumed that the monoidal structure is Cartesian, or that `K` has a comultiplication, which the composition law needs; affects the proof.

## For the human reviewers

- **Scope.** The open pull request #2269 (another author) plans the same general-base model structure and enriched diagram structures in SimplicialCategories Layers 5–6; this description says the series "will eventually supersede #2269". Neither text settles which proceeds.
- **Scope.** GeneralizedCohomology §G2.11 on main states the model structure on simplicial categories for its own Kan–Quillen base; §4.4.3 and the Lean headline here state it again as an instance of the general theorem (README scope section, lines 472–484).
- **Pins.** Four Tau Ceti declarations the README uses exist only after the pinned revision `2fd255d`; `Suggested.lean` meanwhile imports the `Suggested` modules of EnrichedCategories and Part KanQuillen as stand-ins (lines 4–5).
- **Head.** This review read `8b13ee6`; the pull request's head on GitHub has since moved to `85b9112`.
- **Licence.** HTT was read from the author's own page (the URL the README gives).

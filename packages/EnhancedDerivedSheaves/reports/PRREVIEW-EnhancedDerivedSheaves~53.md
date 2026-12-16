# Review of EnhancedDerivedSheaves (pull request #6552 at 45a2268)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 17 changed lines since `b2acf25`. The change is one supplier addition, §E2.10 (`Cat∞`-valued sheaves, sheafification, stalks and skyscrapers), cited by WrappedFukayaCategoriesDictionary. I checked its statements and its four Checks on computed instances, verified its two HTT locators against the text, and confirmed its GeneralizedCohomology §G2.11 citation on main. There is no finding. Two small corrections concern the change: one step of the proof route is attributed to §E0.4, which does not state it, and the Layer E2 Dependencies and the Downstream consumers do not record the new section. Two further small corrections concern untouched text and carry over from the previous review, and there is one format note. Nothing is left for a human to decide.

## C01 — The proof route of §E2.10 cites §E0.4 for the weak contractibility of a nonempty poset closed under binary intersections, but neither §E0.4 nor the pinned Tau Ceti states this

An implementer who follows the skyscraper step (README line 2647, "a nonempty poset closed under binary intersections and hence weakly contractible (§E0.4)") finds no input for it. §E0.4 (line 113) only takes Tau Ceti's definition `SSet.IsWeaklyContractible` and checks `Δ[n]`, the empty simplicial set and `∂Δ[2]`. At the pin, the weak-contractibility results are about `Δ[n]` (`TauCeti/AlgebraicTopology/SimplicialSet/WeaklyContractible.lean`), opposites (`…/WeakHomotopyEquivalence.lean`) and comma categories of final functors (`TauCeti/AlgebraicTopology/Quasicategory/Final/Nerve.lean`). None of them covers directed posets.

The claim itself is true and has a short proof. Fix W₀ in the poset P. The inequalities `V ∩ W₀ ≤ V` and `V ∩ W₀ ≤ W₀` are natural transformations, so on the nerve the identity, `V ↦ V ∩ W₀` and the constant map at W₀ are joined by simplicial homotopies. Precomposition then makes `Fun(N(P), Z) → Z → Fun(N(P), Z)` homotopic to the identity for every Kan complex Z, which is §E0.4's definition. Replacing "(§E0.4)" with that clause would make the step self-contained.

## C02 — The supplier and consumer lists do not record §E2.10: Layer E2's Dependencies omit GeneralizedCohomology §G2.11, and Downstream consumers has no line for the section

A reader who uses Layer E2's Dependencies (line 2666) to place the layer in the build will not learn that §E2.10 rests on GeneralizedCohomology §G2.11 (the marked categorical model and pointwise Kan extensions). The paragraph names no GeneralizedCohomology section. Downstream consumers (lines 3060–3075) gives a line to each earlier single-section addition (§E5:abstract.6, line 3069; §E2.9, line 3073; §E5:presentability.6, line 3075) but none to §E2.10. Its consumer is WrappedFukayaCategoriesDictionary: §10.1 sheafifies with it and §10.3 takes stalks.

Two additions would repair this. Append "GeneralizedCohomology §G2.11 (the marked categorical model and pointwise Kan extensions, for E2.10)" to the end of the Dependencies paragraph. Add a consumer line such as "Section E2.10 (`Cat∞`-valued sheaves, sheafification, stalks and skyscrapers): `WrappedFukayaCategoriesDictionary` (§§10.1, 10.3)". The G2.11 row of the supplier table (line 3231) names only §E5:presentability.5 as its consumer; a row for E2.10 there would also help.

## C03 — Untouched text: README, Layer E5:spectra-comparison, *Needs:* of the concrete-towers comparison (line 1971) places *completeSheaf* under E4.2, but it is a target of E4.1

A reader who looks in §E4.2 for *completeSheaf* will not find it. It is stated at line 2710, inside §E4.1 (which begins at line 2672); §E4.2 begins at line 2735. "E4.1 (*completeSheaf*); E4.2 (*regularIdeal_quotients*)" would be right. The line is the same on `main`, so this can go in a separate pull request.

## C04 — Untouched text: the module docstring of `Suggested.lean` (lines 53 and 74–77) gives the stability predicate and limits and colimits inside a quasicategory as missing carriers, but the pinned Tau Ceti has them

At the pin `f98bd9c` the following exist:

- `SSet.IsStable` (`TauCeti/AlgebraicTopology/Quasicategory/Stable.lean`);
- `SSet.slice.IsLimit` and `SSet.coslice.IsColimit` (`…/Quasicategory/Limit/Basic.lean`);
- `SSet.HasLimitsOfSize` and `SSet.HasColimitsOfSize` (`…/Quasicategory/HasLimits.lean`).

The bar and cobar statements are still not statable, but for a different reason. The pin has no adjunction between quasicategories and no shift functor on a stable quasicategory: nothing of either kind is declared under `TauCeti/AlgebraicTopology/Quasicategory/`. Naming those as the missing carriers would make the sentence true. The docstring is the same on `main`, so this can go in a separate pull request.

## N01 — §E2.10 could name Tau Ceti's `SSet.catInfty` as its carrier

The consumer's §10.1 writes the presheaf as valued in Tau Ceti's `SSet.catInfty`, but §E2.10 reaches `Cat∞` only through §E0.5. `SSet.catInfty` (`TauCeti/AlgebraicTopology/Quasicategory/CatInfty.lean`, the coherent nerve of quasicategories with core function complexes) is the same object. Naming it in the section's first sentence would let a reader match the two citations.

## Verified sound

| Statement | Instances tried | Values computed (README side / independent side) | Result |
| --- | --- | --- | --- |
| *catInfty_isPresentable*, `Cat∞` | HTT A.3.7.6 (2)⇒(1) for the marked model | combinatorial simplicial model, `N(A°) ≃ Cat∞` via G2.11 / A.3.7.6 on printed p. 911 (marker 929; marker 930 reads 912) | holds |
| *catInfty_isPresentable*, `Fun(Cᵒᵖ, Cat∞)` | K = Cᵒᵖ small | `Cat∞` presentable, K small / HTT 5.5.3.6, printed p. 467 (marker 485; marker 486 reads 468) | holds |
| Sheaf condition on ∅ (Check 2) | empty sieve; zero stable category | `F(∅) ≃ lim_∅ = Δ[0]` / zero category: one object, contractible `Map`, equivalent to `Δ[0]` | holds |
| One-point space (Check 1) | X = {p}: opens ∅, X | covering sieves of X: only the maximal one; `Map(F,H) = Map(F(X),H(X)) ×_{∗} ∗` / `F^sh = (F(X), Δ[0])` | holds |
| Discrete {a, b} (Check 3) | cover {∅,{a},{b}} of {a,b}; E = Δ[0], A = B = Δ[1] | `G({a,b}) = A ×_{Δ[0]} B`, `G = a_*A × b_*B` / unit `Δ[0] → Δ[1]×Δ[1]`: 1 object against 4 | holds |
| `core` detection (Check 4) | discrete {0,1} into `Δ[1]` | cores: 2 points each / `Fun(Δ¹, −)`: 2 against 3 objects up to equivalence ((0,0),(0,1),(1,1)) | holds |
| Equivalence criterion (route) | fibre over (a, b) | fibre of `core Fun(Δ¹,A) → core A × core A` = `Map_A(a,b)` / endpoint-identity transformations are invertible; fibre comparison | holds |
| Sheaves as local objects (route) | `h_U ⊗ D(V) = ⊔_{Hom_C(V,U)} D` | `Map(h_U⊗D,F) = Map(D,F(U))`, `Map(S⊗D,F) = Map(D, lim_S F)` / D ∈ {Δ[0], Δ[1]}; set indexed by (U, S, D) | holds |
| Skyscraper value | x ∈ U; x ∉ U | comma `{V ∋ x, V ⊆ U}` has initial U, value D / empty comma, value `Δ[0]` | holds |
| Skyscraper is a sheaf | X = ℝ, x = 0, U = ℝ, S without least member at 0 | `S_x` nonempty, closed under ∩ / `lim_{S_x} const D = Fun(‖S_x‖, D) = D` once `S_x` weakly contractible | holds; input uncited (C01) |
| Stalk ⊣ skyscraper; unit on stalks | discrete {a,b} | `colim ∘ j^* ⊣ Ran_j ∘ const`; `F_a = A = F^sh_a` / Yoneda on `Map(−, D)` | holds |
| Generality against the consumer | Open(T*M), `Cat∞` of the next universe | Open(T*M) is u-small, so (u+1)-small / no universe fixed in §E2.10 | covers the use |
| Not claimed: stalks detect equivalences | non-hypercomplete spaces | §E2.10 makes no such claim / consumer states it uses none | consistent |
| Layer E2 Dependencies (line 2666) | GeneralizedCohomology named? | §E2.10 *Needs:* cites G2.11 / paragraph names no GeneralizedCohomology section | C02 |
| E5:spectra-comparison *Needs:* (line 1971) | E4.1 against E4.2 | *completeSheaf* at line 2710, in §E4.1 / line says E4.2 | C03 (untouched) |
| `Suggested.lean` docstring, lines 53, 74–77 | carriers at the pin | "stability predicate" and quasicategory (co)limits lacking / `SSet.IsStable`, `SSet.coslice.IsColimit` exist | C04 (untouched) |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §E2.10 | GeneralizedCohomology §G2.11 | yes, on main: "2.11 Enriched, quasicategorical and monoidal foundations (G2.11)" | yes: marked categorical model with local presentability and simplicial model axiom; comparison with core-functor `Cat∞`; pointwise Kan extensions with existence | already a supplier of this roadmap (E5:presentability.5) |
| WrappedFukayaCategoriesDictionary, Exact supplier contracts (consumer) | EnhancedDerivedSheaves §E2.10 | yes, at this head, line 2641 | yes: presentability, sheafification, stalk–skyscraper adjunction, unit on stalks, as assumed there | consumer's text, reviewed in its own review |

Downstream use: WrappedFukayaCategoriesDictionary §10.1 (`μsh` as the sheafification of `μsh^pre` on the open sets of `T*M`), 4 clauses: presheaf `Open(T*M)ᵒᵖ → Cat∞` of the next universe → consumer §10.1 with GeneralizedCohomology §2.11's stable quotient; small site → Open(T*M), u-small; sheafification with its unit → §E2.10 *catInftySheafification*; stalks (§10.3) → §E2.10 *catInftySkyscraper*, *catInftySheafification_stalk*.

- The change: 17 added lines, README only; one heading (§E2.10), no Lean declaration added, removed or restated. It is placed after §E2.9's last line and before Layer E2's Examples, in §E2.9's form, under the next free id. No other roadmap, on main or at an open head, cites E2.10 except the consumer. The added lines carry no gap wording, HTML comment, link, record line or hidden character. Against the merge base no layer or item is removed, retitled or renumbered.
- Source locators checked against the text: HTT Proposition A.3.7.6, printed p. 911 (HTT line 42342), and Proposition 5.5.3.6, printed p. 467 (HTT line 21995). For wording I also compared SAG Definition 1.3.1.1 (SAG line 4136) and HTT Definition 6.2.2.6 (HTT line 27072). The seeded sample (§§0.1–0.4) lies in text the change does not touch. A spot check of its Stacks Injectives Theorem 19.12.6, tag 079P (StacksInjectives line 883) agrees.
- Library declarations opened at the pin:
  - `SSet.catInfty` (`TauCeti/AlgebraicTopology/Quasicategory/CatInfty.lean`);
  - the weak-contractibility results in `…/SimplicialSet/WeaklyContractible.lean`, `…/WeakHomotopyEquivalence.lean` and `…/Quasicategory/Final/Nerve.lean`;
  - `SSet.IsStable`, `SSet.slice.IsLimit`, `SSet.coslice.IsColimit`, `SSet.HasLimitsOfSize` and `SSet.HasColimitsOfSize`.
- Cross-roadmap citations resolved: GeneralizedCohomology §G2.11 on main (read through the marked model, the coherent-diagram section and the Kan-extension paragraph), and the six citations of §E2.10 in WrappedFukayaCategoriesDictionary at this head.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 139 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: ten `sorry` warnings and nothing else. `#check @` of the three Grothendieck-abelian declarations shows `[Category A]`, `[Abelian A]` and `[IsGrothendieckAbelian A]` in each type, so the lead that these binders were dropped is unfounded. No Lean declaration changed.
- Overlaps: the open E1.6 revision (#1330) conflicts with this head in the same three blocks as with `main`, none of them in §E2.10, so the conflict is not this change's. #4629, #5417 and #5447 have no E2.10. No board package or other pull request adds that id.
- Previous review (of another pull request's head, `279a23c`): it had no finding. Its two small corrections lie in text this change does not touch, still stand, and are C03 and C04 above.

Overlap check: I searched main and every open head by object (`Cat∞`-valued sheaves, sheafification, stalks, skyscrapers) and read the sheaf sections of InfinityTopoi (open), QuasicoherentSheavesOnPrestacks, PresentableNCategories, StefanichRings and AdjointFunctorsAndLocalizations (open), and DerivedModuleAlgebra, AnalyticStacks and SolidAnalyticRings (main). DerivedInfinityCategories, PresheavesAndCompletions and PresentableInfinityCategories were covered by the object search only. None of them owns `Cat∞`-valued sheafification, stalks or skyscrapers. InfinityTopoi §8.2.2, an open new roadmap, defines 𝒞-valued sheaves for arbitrary 𝒞 (SAG Definition 1.3.1.1); §E2.10's definition is its case 𝒞 = `Cat∞`. This roadmap is on main and may not cite an open one, so the owner is this roadmap.

Source independence: I compared 4 passages (changed passages only) with 2 sources: the presentability sentence against HTT Propositions A.3.7.6 and 5.5.3.6, the sheaf condition against SAG Definition 1.3.1.1, and the localization step of the proof route against HTT Definition 6.2.2.6. Nothing is shared beyond phrases the definition forces ("for every object U and every covering sieve … of U"). Largest share in the changed passages: HTT, 2 of 2 locators. Contents not compared, since no layer is added, removed or reordered.

Research link: Layer E2 is the inverse-limit and hypercover-descent theory of the pro-étale topology (Bhatt–Scholze 2013, §3), and §E2.10 supplies the `Cat∞`-valued sheafification with which the consuming roadmap defines the Kashiwara–Schapira stack of Nadler–Shende (NS20 §6). This rests on the README (its BS-proet locators in E2.5–E2.7) and on the consumer's README.

## Not verifiable

- none

## Source issues

- **Misprint** in HTT at Proposition 5.5.3.6, printed p. 467: the source writes the indefinite article "an" before "presentable ∞-category"; it should be "a presentable ∞-category"; affects nothing.

## For the human reviewers

- none

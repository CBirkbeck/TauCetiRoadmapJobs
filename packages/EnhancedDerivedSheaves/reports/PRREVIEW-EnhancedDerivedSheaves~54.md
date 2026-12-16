# Review of EnhancedDerivedSheaves (pull request #6552 at 45a2268)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 17 changed lines since `b2acf25`. The change is one supplier addition, §E2.10 (`Cat∞`-valued sheaves, sheafification, stalks and skyscrapers), which WrappedFukayaCategoriesDictionary cites. I recomputed its statements, each step of its proof route and its four Checks, read its two HTT locators in the text, and resolved its GeneralizedCohomology §G2.11 citation on main; there is no finding. There are four small corrections and one format note, none blocking: one step of the proof route cites §E0.4 for a fact that section does not state, the roadmap's own lists do not record the new section, and two carry over from the previous review in text this change does not touch. Nothing is left for a human to decide.

## C01 — The proof route of §E2.10 cites §E0.4 for the weak contractibility of a nonempty poset closed under binary intersections, which §E0.4 does not state and the pinned Tau Ceti does not prove

An implementer who follows the skyscraper step (README line 2647, "a nonempty poset closed under binary intersections and hence weakly contractible (§E0.4)") finds no input for it. §E0.4 (line 115) takes Tau Ceti's definition `SSet.IsWeaklyContractible` and checks `Δ[n]`, the empty simplicial set and `∂Δ[2]`; it says nothing about posets. At the pin the instances are `Δ[n]` and opposites, and the one general criterion, `SSet.IsWeaklyContractible.of_homotopy` (`TauCeti/AlgebraicTopology/SimplicialSet/WeaklyContractible.lean`), asks for a single simplicial homotopy from a constant map to the identity, which a poset with meets but no least element does not have.

The fact is true and costs one clause. Fix W₀ in the poset P. The inequalities `V ∩ W₀ ≤ V` and `V ∩ W₀ ≤ W₀` are natural transformations, so on the nerve the identity is joined to `V ↦ V ∩ W₀` and that map to the constant map at W₀ by simplicial homotopies; for a Kan complex Z the two homotopies compose in `Fun(N(P), Z)`, so the constant maps `Z → Fun(N(P), Z)` have restriction to W₀ as a homotopy inverse, which is §E0.4's definition. Replacing "(§E0.4)" by this argument, with "(§E0.4's definition)", makes the step self-contained.

## C02 — The roadmap's own lists do not record §E2.10: Layer E2's Dependencies omit GeneralizedCohomology §G2.11, and Downstream consumers has no line for the section

A reader who places Layer E2 in the build from its Dependencies paragraph (line 2666) does not learn that §E2.10 rests on GeneralizedCohomology §G2.11 (the marked categorical model and pointwise Kan extensions): the paragraph names no GeneralizedCohomology section, although the *Needs:* line of §E2.10 (line 2649) does. Downstream consumers gives a line to each earlier single-section addition (§E2.9, §E3.5, §E5:abstract.6, §E5:presentability.5 and .6) and none to §E2.10, whose consumer is WrappedFukayaCategoriesDictionary (§10.1 sheafifies with it, §10.3 takes stalks). In the supplier table the G2.11 row (line 3231) names only §E5:presentability.5 as its user.

The repair is a sentence at the end of the Dependencies paragraph, "Section E2.10 also uses `GeneralizedCohomology` G2.11 (the marked categorical model and pointwise Kan extensions)", in the wording Layer E5:presentability's Dependencies already use for §E5:presentability.5, and a consumer line "Section E2.10 (`Cat∞`-valued sheaves, sheafification, stalks and skyscrapers): `WrappedFukayaCategoriesDictionary` (§§10.1, 10.3)".

## C03 — Untouched text: README, Layer E5:spectra-comparison, *Needs:* of the concrete-towers comparison (line 1971) places *completeSheaf* under E4.2, but it is a target of E4.1

A reader who looks in §E4.2 for *completeSheaf* does not find it: it is stated at line 2710, inside §E4.1 (which opens at line 2672), and §E4.2 opens at line 2735. "E4.1 (*completeSheaf*); E4.2 (*regularIdeal_quotients*)" would be right. The line is the same on `main`; it is for a separate pull request.

## C04 — Untouched text: the module docstring of `Suggested.lean` (lines 53 and 74–77) names the stability predicate and limits and colimits inside a quasicategory as missing carriers, and the pinned Tau Ceti has them

At the pin `f98bd9c` there are `SSet.IsStable` (`TauCeti/AlgebraicTopology/Quasicategory/Stable.lean`), `SSet.slice.IsLimit` and `SSet.coslice.IsColimit` (`…/Quasicategory/Limit/Basic.lean`), and `SSet.HasLimitsOfSize` and `SSet.HasColimitsOfSize` (`…/Quasicategory/HasLimits.lean`). The bar and cobar statements may still not be statable, but then for another carrier (I found no declaration of an adjunction between quasicategories or of a shift functor on a stable one under `TauCeti/AlgebraicTopology/Quasicategory/`); naming the carrier that is really missing would make the sentence true. The docstring is the same on `main`; it is for a separate pull request.

## N01 — §E2.10 could name Tau Ceti's `SSet.catInfty` as its carrier

The consumer's §10.1 writes its presheaf as valued in Tau Ceti's `SSet.catInfty` (`TauCeti/AlgebraicTopology/Quasicategory/CatInfty.lean`), while §E2.10 reaches `Cat∞` only through §E0.5, which does not name the declaration; naming it in the section's first sentence would let a reader match the two.

## Verified sound

| Statement | Instances tried | Values computed (README side / independent side) | Result |
| --- | --- | --- | --- |
| *catInfty_isPresentable*, `Cat∞` | HTT A.3.7.6, (2)⇒(1), marked categorical model | combinatorial simplicial model with `N(A°) ≃ Cat∞` (G2.11) / A.3.7.6 at HTT line 42342, next page prints 912, so p. 911 | holds |
| *catInfty_isPresentable*, `Fun(Cᵒᵖ, Cat∞)` | K = Cᵒᵖ small | presentable target, small K / 5.5.3.6 at HTT line 21995, next page prints 468, so p. 467 | holds |
| Sheaf condition on ∅ (Check 2) | empty sieve; zero stable category | `F(∅) ≃` empty limit `= Δ[0]` / zero category has contractible mapping spaces, so is terminal | holds |
| One-point space (Check 1) | opens ∅, X | only the maximal sieve covers X; stalk `= F(X)` / maps into a sheaf G are maps `F(X) → G(X)`, so `F^sh = (F(X), Δ[0])` | holds |
| Discrete `{a, b}` (Check 3) | E = `Δ[0]`, A = B = `Δ[1]` | sheaves are pairs, `F^sh = (A, B)`, `F^sh({a,b}) = A × B` / unit `Δ[0] → Δ[1] × Δ[1]`: 1 object against 4; stalk at a: A on both sides | holds |
| `core` alone (Check 4) | discrete `{0,1} → Δ[1]` | cores: 2 points and 2 points / `Fun(Δ¹, −)`: 2 objects against 3 (00, 01, 11) | holds |
| Equivalence criterion (route) | fibre over (a, b) | fibre of `core Fun(Δ¹, A) → core A × core A` is `Map_A(a, b)` / fully faithful plus `π₀` of cores gives E0.2's criterion | holds |
| Sheaves as local objects (route) | `(h_U ⊗ D)(V) = ⊔_{Hom(V,U)} D` | `Map(h_U ⊗ D, F) = Map(D, F(U))`, `Map(S ⊗ D, F) = Map(D, lim_S F)` / D ∈ {`Δ[0]`, `Δ[1]`}, set indexed by (U, S, D), small | holds |
| Skyscraper value | x ∈ U; x ∉ U | comma `{V ∋ x, V ⊆ U}` has U initial, value D / comma empty, value `Δ[0]` | holds |
| Skyscraper is a sheaf | x ∈ U, S a covering sieve; x ∉ U | `S_x` nonempty, closed under ∩; `Map(T, lim) = Fun(S_x, Map(T, D)) ≃ Map(T, D)` / all values `Δ[0]` | holds; input uncited (C01) |
| Stalk ⊣ skyscraper, unit on stalks | discrete `{a, b}` | `colim ∘ j^* ⊣ Ran_j ∘ const`, j full so E3.1 applies dually / `F_a = A = (F^sh)_a` | holds |
| Layer E2 Dependencies (line 2666) | G2.11 named? | *Needs:* of §E2.10 cites G2.11 / paragraph names no GeneralizedCohomology section | C02 |
| E5:spectra-comparison *Needs:* (line 1971) | E4.1 against E4.2 | says E4.2 / *completeSheaf* at line 2710, in §E4.1 | C03 (untouched) |
| `Suggested.lean` docstring, lines 53, 74–77 | carriers at the pin | "lack … the stability predicate" / `SSet.IsStable`, `SSet.coslice.IsColimit` exist | C04 (untouched) |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §E2.10 | GeneralizedCohomology §G2.11 | yes, on main: "2.11 Enriched, quasicategorical and monoidal foundations (G2.11)"; the folder is unchanged by this pull request | yes: marked categorical model with local presentability and the simplicial model axiom; `Cat∞` as coherent nerve with core functor spaces and its comparison with the marked model; derived left and right Kan extension adjunctions of model diagrams; `Δ[0]`, `Δ[1]` generate `Cat∞` | already a supplier of this roadmap (E5:presentability.5) |

Downstream use: WrappedFukayaCategoriesDictionary §10.1 (`μsh` as the sheafification of `μsh^pre` on the open sets of `T*M`), 4 clauses: `Cat∞`-valued presheaf → consumer §10.1 with GeneralizedCohomology §2.11's stable quotient; small site → open sets of `T*M`; sheafification with unit → §E2.10 *catInftySheafification*; stalks → §E2.10 *catInftySkyscraper*, *catInftySheafification_stalk*.

- The change: 17 added lines in the README, one heading (§E2.10) after §E2.9's last line and before Layer E2's Examples, in §E2.9's form, under the next free id; no Lean declaration added, removed or restated; no layer or item of the merge base removed, retitled or renumbered; no record line, gap wording, link or HTML in the added lines. Nothing changes outside the three folders of the pull request.
- Source locators read in the text: 2 (HTT Proposition A.3.7.6, printed p. 911; Proposition 5.5.3.6, printed p. 467). Both are locators the consumer's README also gives (its supplier contracts for E2.10). The seeded sample (§§0.1–0.4) lies in text the change neither touches nor affects.
- Library declarations opened at the pin `f98bd9c`: `SSet.IsWeaklyContractible` with `of_homotopy`, its `Δ[n]` and `op` instances; `SSet.catInfty`; `SSet.IsStable`; `SSet.slice.IsLimit`, `SSet.coslice.IsColimit`; `SSet.HasLimitsOfSize`, `SSet.HasColimitsOfSize`.
- Cross-roadmap citations resolved: 1 from the change (GeneralizedCohomology §G2.11, on main) and the consumer's citations of E2.10 at this head (they describe what §E2.10 states).
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 145 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: ten `sorry` warnings and nothing else; the file is unchanged, so no signature was compared again.
- Pull request text: the description states the supplier addition to this folder ("new sections at the end of a layer … nothing else in those folders changes"), which is what the head shows.
- Overlaps: of the open pull requests that change this roadmap only the E1.6 revision conflicts, and it does not touch Layer E2's end; no other pull request or board package adds an E2.10; no id is dropped.
- Previous review (same head): no finding to repair; its four small corrections and its format note stand and are C01–C04 and N01 above.

Overlap check: read QuasicoherentSheavesOnPrestacks, PresentableNCategories (open), DerivedModuleAlgebra, AnalyticStacks, SolidAnalyticRings (main); DerivedInfinityCategories, PresheavesAndCompletions and PresentableInfinityCategories by object search only; nothing shared. None states sheafification, stalks or skyscrapers of `Cat∞`-valued presheaves. The open family that contains them also plans 𝒞-valued sheaves on a site (HypercompletenessAndCoherence §4.2); this roadmap is on main and is the earlier owner of the case it states.

Source independence: 3 passages compared with 1 source (changed passages only): the presentability sentence and the two route sentences against HTT Propositions A.3.7.6 and 5.5.3.6; none shared beyond the propositions' names. Largest share in the changed passages: HTT, 2 of 2 locators. Contents not compared: no layer is added, removed or reordered.

Research link: Layer E2 is the repleteness and hypercover-descent theory of Bhatt–Scholze (2013), and §E2.10 supplies the `Cat∞`-valued sheafification with which the consuming roadmap defines the Kashiwara–Schapira stack after Nadler–Shende. Rests on the README (its BS-proet locators) and on the consumer's README (its NS20 §6 citation).

## Not verifiable

- none

## Source issues

- **Misprint** in HTT at Proposition 5.5.3.6, printed p. 467: the source puts the article "an" before "presentable ∞-category"; it should be "a presentable ∞-category"; affects nothing.

## For the human reviewers

- none

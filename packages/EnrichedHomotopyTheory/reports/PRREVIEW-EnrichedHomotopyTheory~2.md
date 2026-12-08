# Review of EnrichedHomotopyTheory (pull request #4666 at bf4c95c)
Folder: `TauCetiRoadmap/ModelCategoryTheory/EnrichedHomotopyTheory/`
**Verdict:** needs changes

**Summary.** Changes are still needed: the folder is unchanged since the head the previous review read (`0d9117c`), so its six findings stand as written there. Three are mathematical (§4.1.2 claims isomorphism lifting at a generality no cited source proves, §4.4.1 asserts an isomorphism that is only a Dwyer–Kan equivalence, §2.1.1 claims that `π₀` preserves all products); three concern suppliers and ownership (three Tau Ceti declarations absent at the pin, the simplicial case already stated by GeneralizedCohomology on main, and ownership handed to DGAInfinity, which does not state it). The six small corrections, two format notes and one question are repeated in short form; the relation to the older pull request #2269 and the pin remain for the human reviewers.

## R01 (P2) — §4.1.2 asserts isomorphism lifting for every fibration with locally fibrant target assuming only a cofibrant unit, and neither cited source proves that

An implementer is asked to prove a statement the roadmap gives no proof of, and §4.2.1 and §4.3.2 list it under *Needs*. The sentence (line 235) still reads "if the unit is cofibrant, a fibration with locally fibrant target has the isomorphism lifting property", for `V` under the standing hypotheses only. HTT Thm A.3.2.24 assumes `S` excellent and the target fibrant in `Cat_S`; its "only if" proof (printed pp. 866–867) inverts the given equivalence by the invertibility hypothesis and then uses a section of `D ⟶ D[f⁻¹]`, which exists because `D` is fibrant. Muro §1 (printed p. 3) says only that fibrant `V`-categories are locally fibrant, and Remark 10.3 says that being `J′`-injective is not characterised by local data. Lifting against a generating map `θ_G` gives a lift only when the monoid map out of the cofibrant replacement of `G(0,0)` lifts through `C(c,c) ⟶ D(fc,fc)`, which a fibration that is not trivial does not provide; that every isomorphism of `π₀ D` is carried by an interval for which it does is what the extra hypotheses of §4.2.1 (Berger–Moerdijk, Prop. 2.24) or the invertibility hypothesis give.

Smallest change: keep in §4.1.2 the two clauses that hold in general (fibrations are local fibrations; fibrant implies locally fibrant), and state the isomorphism-lifting clause under the hypotheses of §4.2.1, and under those of §4.3.2 with fibrant target, where the cited proofs apply.

## R02 (P2) — §4.4.1 states an isomorphism that is only a Dwyer–Kan equivalence

As written the target is false, and §4.4.2 and §4.4.3 pass through it. §4.3.1 defines `[1]^∼_V` as a cofibrant replacement of the `V`-category with all hom objects the unit, so "the pushout of §4.3.1" is `C ⊔_{[1]_𝟙} [1]^∼_V`; §4.4.1 (line 280) says it "is isomorphic to the simplicial category obtained by inverting `f` in each simplicial degree". Take `C = [1]_𝟙`, a cell complex with one generator `f` in degree 0. The pushout is `[1]^∼_V`, which is cofibrant. Inverting `f` degreewise gives the constant simplicial category on the walking isomorphism, which is not cofibrant: a cofibrant simplicial category is a retract of one that is free in each degree, so it has no non-identity isomorphism in any degree. The two are weakly equivalent, not isomorphic. In HTT (Notation A.3.2.11, Rem. A.3.2.14) the degreewise localisation is `C⟨f⁻¹⟩`, the pushout along the non-replaced map, and the Remark gives a canonical map `C[f⁻¹] ⟶ C⟨f⁻¹⟩` that is a weak equivalence when `[1]_S ⟶ C` is a cofibration.

Smallest change: "the canonical map from the pushout of §4.3.1 to the simplicial category obtained by inverting `f` in each simplicial degree is a Dwyer–Kan equivalence", with left properness (§3.3.1) added to *Needs*. A retract of a cell complex has no free generators; "a cell complex" would match the clause about `f`.

## R03 (P2) — §2.1.1: `C ↦ π₀ C` does not preserve infinite products, and the locator does not contain the claim

The target (line 114) says the functor from `Cat(V)` to small categories "preserves products". For `V` simplicial sets let `X_n` be the spine of `Δ[n]` and `C_n` the simplicial category on `{0, 1}` with `C_n(0,1) = X_n`, `C_n(1,0) = ∅` and trivial endomorphisms. Each `π₀ X_n` is a point. In `∏ X_n` an edge moves each coordinate by 0 or 1, so the vertices `(0, 0, 0, …)` and `(1, 2, 3, …)` are joined by no finite zigzag: `π₀(∏ X_n)` has more than one element, while `∏ π₀ X_n` is a point. Hence `π₀(∏ C_n) ≠ ∏ π₀ C_n`. For finite products the statement holds for simplicial sets (Part KanQuillen §1.3.2); for a general `V` it needs that `π₀` of a finite product of hom objects is the product of their `π₀`, which the standing hypotheses do not give. The cited places (Muro §1 and the proof of Prop. 4.11) treat the lax monoidal structure and λ-filtered colimits only.

Smallest change: say "finite products" and state the hypothesis on `V` under which it is proved (for instance: finite products of weak equivalences of `V` are weak equivalences), or drop the clause; no *Needs* line cites it for products.

## R04 (P2) — Three Tau Ceti declarations cited as "already in the library" do not exist at the pinned Tau Ceti

The Conventions (lines 50–51, 57–58), §2.2.2, the scope section and the supplier contracts rest on `EnrichedCat.category` (`TauCeti/CategoryTheory/Enriched/EnrichedCat.lean`), `TauCeti.SimplicialHomotopyCategory`, `EnrichedFunctor.mapHomotopyCategory` and `EnrichedFunctor.IsDwyerKanEquivalence` (`TauCeti/AlgebraicTopology/SimplicialCategory/`). The pin is unchanged (`2fd255d`): the directory `TauCeti/AlgebraicTopology/SimplicialCategory/` does not exist there, `TauCeti/CategoryTheory/Enriched/` holds only `NaturalTransformation.lean`, `OppositeFunctor.lean` and `TensorProduct.lean`, and neither `IsDwyerKanEquivalence` nor `SimplicialHomotopyCategory` occurs anywhere in the pinned Mathlib or Tau Ceti. What the pin has is Mathlib's `CategoryTheory.EnrichedCat` with its `bicategory` instance (`Mathlib/CategoryTheory/Enriched/EnrichedCat.lean`) and Tau Ceti's `EnrichedFunctor.IsQuasiEquivalence`.

Smallest change: either the pull request waits for a pin that contains these files, or the README cites what the pin has and states the 1-category of small `V`-categories and the comparison of §2.2.2 as contracts on Tau Ceti without calling them present. Once the pin has them, the simplicial headline of §4.4.3 becomes statable and belongs in `Suggested.lean`.

## R05 (P2) — GeneralizedCohomology on main already states the model structure on simplicial categories and the simplicial enriched diagram structures, and this roadmap does not cite it

Two roadmaps own the same theorems with no stated relation. GeneralizedCohomology §2.11 (G2.11) on main plans, for the Kan–Quillen base, the left proper combinatorial model structure on simplicially enriched categories with Dwyer–Kan equivalences and locally Kan fibrant objects, and the projective and injective structures on `M^C` with their invariance under Dwyer–Kan equivalences (its API bullets "Bergner model" and "Enriched diagrams"); it says no general excellent base is assumed. Here these are §4.4.3 and §5.1.1–§5.3.1 at `V` simplicial sets. The README does not name GeneralizedCohomology anywhere.

Smallest change: in "Scope and ownership", name GeneralizedCohomology §2.11 as stating the simplicial case and say in one clause how the statements here differ (a general base `V`; §4.4.3 is the instance and agrees with it).

## R06 (P2) — The scope section hands the model structures on differential graded and spectral categories to DGAInfinity, which does not state them

A reader looking for the verification that chain complexes and spectra satisfy the hypotheses of §3.2.2 is sent to a roadmap that has neither. The scope section (lines 405–407) says these are "instances of §3.2.1 owned by DGAInfinity", and "Downstream consumers" says DGAInfinity applies §3.2.2, §4.2.1 and Layer 5. DGAInfinity on main contains no occurrence of "model structure" or of spectral categories. Tabuada's model structure on differential graded categories is stated in §1.3 of the open roadmap LocalizationOfDGCategories, by its own route; nothing owns the spectral case.

Smallest change: say that these verifications are outside this roadmap, that the differential graded case is stated in LocalizationOfDGCategories §1.3, and that the spectral case has no owner; and write §3.2.2 for §3.2.1, which is the statement about pushouts of the maps `θ_G`.

## C01 — The interval hypothesis of §4.2.1 is automatic under the standing assumptions

§4.2.1 (line 246) assumes a set of intervals "generating among such". Berger–Moerdijk, Lemma 1.12, proves that a generating set of `V`-intervals exists for every combinatorial monoidal model category, and `V` is combinatorial by the Conventions. The clause can become a conclusion with that locator.

## C02 — §4.3.3 does not need the Cartesian hypothesis

"Bases as in §4.3.2 without the invertibility hypothesis" includes that the monoidal structure is Cartesian. HTT Lemma A.3.2.20 assumes axioms (A1)–(A4) only. Stating it for symmetric monoidal bases keeps the source's generality.

## C03 — A.3.3.6 of HTT is a Proposition, not a Remark

§5.2.2 (line 361) cites "Rem. A.3.3.6" and the references list "Rems A.3.3.4–A.3.3.6". In the version of 9 April 2017, A.3.3.6 is the Proposition on enriched Quillen adjunctions inducing Quillen adjunctions of diagram categories (printed p. 871), which is what §5.2.2 uses.

## C04 — The supplier contracts do not list what the targets use

Used in *Needs* lines or Checks and absent from the contracts: Part KanQuillen §1.3.2 (§2.2.2); Part ModelCategories §4.1.3 (§2.2.3), §4.3.2 (Check of Layer 3), §6.1.2 (§5.3.2); Part AccessibleLimits §6.2.1 (§2.2.3); Part MonoidalModelCategories §4.2.1 (Check of Layer 5). Listed and used nowhere: Part KanQuillen §2.3.2.

## C05 — §1.1.1: "it is not symmetric" is not something to prove

For `S` a point the category of graphs is `V`, which is symmetric, as the first Check of the layer uses. "It is not symmetric in general (for `S` with two elements and `V` sets it is not braided)" says what is meant (line 78).

## C06 — §5.2.1 has no locator at its stated generality, and §5.3.1 does not say that its locator assumes more

§5.2.1 states the injective structure for accessible `M` and cites HTT Prop. A.3.3.2 for a special case only. §5.3.1 is stated for the standing `V` and cites HTT Prop. A.3.3.8, which assumes `S` excellent, without saying so. A locator for the general form of §5.2.1 would help, and §5.3.1 can carry the same "for excellent `V`" qualifier that §3.2.2 and §5.2.1 give their HTT locators.

## N01 — Two layer dependency lines disagree with the *Needs* lines

Layer 2 lists "Layer 1" although none of its targets uses a target of Layer 1, and omits the Parts its targets cite. Layer 5 lists "Layers 1–3" although its targets use only §2.2.1 from earlier layers.

## N02 — The module docstring of `Suggested.lean` does not name the headlines it leaves out

It would be more useful naming each headline (§3.2.2, §4.3.2, §4.4.3, §5.1.1, §5.3.1) and the carrier each lacks at the pins: a category structure on `EnrichedCat V`, monoidal model categories, `V`-model categories, functor `V`-categories.

## Questions for the author

- §3.3.2 states the change of base for a monoidal Quillen adjunction between bases with cofibrant units under the standing hypotheses. HTT Rem. A.3.2.6 covers only bases with all objects cofibrant and weak equivalences stable under filtered colimits; Muro Thm 1.4 requires in addition the pseudo-cofibrant axiom and the `𝟙`-cofibrant axiom of [Mur14, Def. B.6]. Does a strong monoidal left Quillen functor between bases with cofibrant units satisfy both? I could not check: [Mur14] is not among the cited texts and I did not read it.

## Previous findings

- R01 — not repaired: line 235 still reads "if the unit is cofibrant, a fibration with locally fibrant target has the isomorphism lifting property".
- R02 — not repaired: line 280 still reads "the pushout of §4.3.1 is isomorphic to the simplicial category obtained by inverting `f` in each simplicial degree".
- R03 — not repaired: line 114 still reads "it preserves products, commutes with λ-filtered colimits".
- R04 — not repaired: the contracts still list `EnrichedCat.category`, `TauCeti.SimplicialHomotopyCategory`, `EnrichedFunctor.IsDwyerKanEquivalence`; the pin is still `2fd255d`, which lacks them.
- R05 — not repaired: the README still does not name GeneralizedCohomology; §2.11 on main is unchanged.
- R06 — not repaired: lines 405–407 still read "instances of §3.2.1 owned by DGAInfinity".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.1.2, third clause | lift against `θ_G`; HTT proof of A.3.2.24 | lift exists iff monoid map lifts through `C(c,c) ⟶ D(fc,fc)`; HTT uses invertibility and fibrant `D` | unsupported at stated generality | R01 |
| §4.4.1 | `C = [1]_𝟙`, `f` its generator | pushout = `[1]^∼_V`, cofibrant; degreewise localisation = constant walking isomorphism, has a non-identity isomorphism, not cofibrant | not isomorphic | R02 |
| §2.1.1, products | `C_n(0,1)` = spine of `Δ[n]`, product over all `n` | `π₀(∏ X_n)` ≥ 2 elements (`(0,0,…)` and `(1,2,3,…)` need unboundedly many steps); `∏ π₀ X_n` = 1 element | false for infinite products | R03 |
| §2.2.2 and Tau Ceti contracts | search of the pinned Tau Ceti `2fd255d` and Mathlib | 0 occurrences of `IsDwyerKanEquivalence`, `SimplicialHomotopyCategory`; `Enriched/` has 3 files, none `EnrichedCat.lean`; Mathlib has `EnrichedCat.bicategory` | cited declarations absent | R04 |
| §4.4.3, §5.1.1–§5.3.1 at `V` = sSet | GeneralizedCohomology §2.11 on main | its API bullets state the same model structure, fibrant objects, diagram structures and invariance; README names it 0 times | second owner, uncited | R05 |
| Scope: DGAInfinity | DGAInfinity on main; LocalizationOfDGCategories §1.3 (open) | DGAInfinity: 0 occurrences of "model structure", "spectral categor"; Tabuada's structure is §1.3 of LocalizationOfDGCategories | ownership misassigned | R06 |
| §2.2.3 and §5.2.1 *Needs*: Part AccessibleLimits §6.2.1, §5.2.2 (the sibling changed since the last head) | AccessibleLimits README at this head | §5.2.2 = accessibility of categories of algebras, pointed and monad structures; §6.2.1 = preimage of an accessibly embedded subcategory; both present, subjects as cited | citations resolve | none |

The rows for the untouched statements stand as in the previous review, of `0d9117c`: the folder's text is identical at this head.

- Source locators checked against the text this round: none new (no passage changed); the passages behind R01–R03 were re-read at this head and are word for word those reviewed.
- Library declarations opened at the pin: `Mathlib/CategoryTheory/Enriched/EnrichedCat.lean` (`EnrichedCat.bicategory`), the directory listings of `TauCeti/CategoryTheory/Enriched/` and `TauCeti/AlgebraicTopology/`, `EnrichedFunctor.IsQuasiEquivalence` (present); 4 cited Tau Ceti names absent.
- Cross-roadmap citations resolved again: Part AccessibleLimits §5.2.2 and §6.2.1 (the only sibling changed since `0d9117c`), GeneralizedCohomology §2.11 and DGAInfinity on main, LocalizationOfDGCategories §1.3 at its open head.
- Dependency check output: three lines "CYCLE through open pull requests" (EnrichedHomotopyTheory cites EnrichedCategories, which cites ModelCategoryTheory; EnrichedHomotopyTheory cites KanQuillen, resp. ModelCategories, while EnrichedLocalization of #2269 cites ModelCategoryTheory); "depcheck: 45 roadmaps, 153 edges, 3 problem(s)"; no UPWARD line.
- Elaboration of `Suggested.lean` at the pins: exit 0, no error and no warning; the file declares nothing, so there is no signature to compare with `#check` and no one-tactic probe to run.
- Pull request text against this head: the description's statement that it touches only its own directory and the family index holds for the diff against its base; no sentence contradicted.
- Changes outside the folder since `0d9117c`: `AccessibleLimits/README.md` and `AccessibleLimits/Suggested.lean`, a sibling Part of the stacked series with its own review; they are not in this pull request's diff against its base.

Overlap check: read SimplicialCategories (#2269), MonoidalModelCategories (#4665), GeneralizedCohomology (main), InfinityCategoryFoundations (#2270); the model structure on simplicial categories and the simplicial diagram structures: owner GeneralizedCohomology §2.11 (main), R05; the general-base structures are also planned in SimplicialCategories Layers 5–6 (#2269), left to the human reviewers; monoidal and `V`-model categories: owner Part MonoidalModelCategories, cited.

Source independence: changed passages only: 0 passages changed, so none compared this round; as in the previous review, 41 passages compared with 5 sources, none shared beyond what the mathematics forces; largest share HTT, 18 of 41 locator groups; contents compared with HTT §A.3.2–§A.3.3 and Muro §§2–12: independent (no layer added, removed or reordered).

Research link: The headline is Muro's theorem (2015) on the Dwyer–Kan model structure, with Berger–Moerdijk (2013) and Lurie (2009) for fibrant objects and Bergner (2007) for simplicial categories; these underlie the comparison of simplicial categories with quasicategories. Rests on the README's references and the texts read.

## Not verifiable

- Dwyer–Kan, *Simplicial localizations of categories* (1980), §§4–7, cited for §1.1.2, §4.4.1, §4.4.2: no open copy; cited by locator only.
- Schwede–Shipley (2000), Thm 4.1, cited for §1.1.2: cited by locator only; not read.
- Muro, [Mur14] Def. B.6 (the two axioms of Thm 1.4): not among the cited texts; not read.
- Berger–Moerdijk, Props 2.20 and 2.24: read only through the proof of Thm 1.10, which cites them.

Automatic checks set aside as false positives: the three reports of a circular citation through open pull requests. The first treats the family ModelCategoryTheory as one roadmap: EnrichedCategories cites only Part AccessibleLimits §5.2.2, which precedes it, and this Part comes after both. The other two arise because the older pull request #2269 carries folders with the same names (KanQuillen, ModelCategories) as the series this roadmap cites; this roadmap cites nothing that cites it.

## Source issues

- **Gap** in HTT at the construction of the cotensor `C^K` before Lemma A.3.2.26, printed page 865: the source says `C^K`, with hom objects the cotensors by `K`, is an `S`-enriched category for any symmetric monoidal excellent `S`; it should be assumed that the monoidal structure is Cartesian, or that `K` carries a map `K ⟶ K ⊗ K`, which the composition law needs; affects the proof.

## For the human reviewers

- **Scope.** The open pull request #2269 (another author) plans the same general-base model structure and enriched diagram structures in SimplicialCategories Layers 5–6; this description says the series "will eventually supersede #2269". Which of the two proceeds is not settled in either text.
- **Pins.** Four Tau Ceti declarations the README relies on were added to Tau Ceti after the pinned revision `2fd255d`; a pin update, which the author cannot make in this pull request, would settle R04.
- **Licence.** HTT was read from the author's own page (the URL the README gives); the service recorded it as an author page on the reviewer's statement that the page is Lurie's.

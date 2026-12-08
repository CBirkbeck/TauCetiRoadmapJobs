# Review of EnrichedHomotopyTheory (pull request #4666 at 0d9117c)
Folder: `TauCetiRoadmap/ModelCategoryTheory/EnrichedHomotopyTheory/`
**Verdict:** needs changes

**Summary.** Changes are needed: six findings. Three are mathematical: §4.1.2 claims isomorphism lifting for fibrations at a generality its sources do not prove, §4.4.1 asserts an isomorphism that is only a weak equivalence, and §2.1.1 claims that `π₀` preserves products, which fails for infinite products of simplicial categories. Three concern suppliers and ownership: three cited Tau Ceti declarations are absent at the pinned Tau Ceti, GeneralizedCohomology on main already states the simplicial case, and DGAInfinity does not own what the scope section hands to it. There are six small corrections, two format notes and one question; the relation to the older open pull request #2269 is left to the human reviewers.

## R01 (P2) — §4.1.2 asserts isomorphism lifting for every fibration with locally fibrant target assuming only a cofibrant unit, and neither cited source proves that

An implementer is asked to prove a statement for which the roadmap supplies no proof, and §4.2.1 and §4.3.2 both list it under *Needs*. The sentence (line 235) is "if the unit is cofibrant, a fibration with locally fibrant target has the isomorphism lifting property", for `V` under the standing hypotheses only. HTT Thm A.3.2.24 assumes `S` excellent and the target fibrant in `Cat_S`; its "only if" proof (printed pp. 866–867) inverts the given equivalence by the invertibility hypothesis and then uses a section of `D ⟶ D[f⁻¹]`, which exists because `D` is fibrant. Muro §1 (printed p. 3) says only that fibrant `V`-categories are locally fibrant, and that they satisfy a further lifting condition which is not known to be redundant; Remark 10.3 says fibrations are the `J′`-injective maps and that this "is not a characterization" by local data. Lifting against `θ_G` gives a lift only when the monoid map out of the cofibrant replacement of `G(0,0)` lifts through `C(c,c) ⟶ D(fc,fc)`, which a fibration that is not trivial does not provide; it does when `G(0,0)` is weakly equivalent to the unit, and that every isomorphism of `π₀ D` is carried by such an interval is exactly what the extra hypotheses of §4.2.1 (Berger–Moerdijk, Prop. 2.24) or the invertibility hypothesis give.

Smallest change: keep in §4.1.2 the two clauses that hold in general (fibrations are local fibrations; fibrant implies locally fibrant), and state the isomorphism-lifting clause under the hypotheses of §4.2.1, and under those of §4.3.2 with fibrant target, where the cited proofs apply.

## R02 (P2) — §4.4.1 states an isomorphism that is only a Dwyer–Kan equivalence

As written the target is false, and §4.4.2 and §4.4.3 pass through it. §4.3.1 defines `[1]^∼_V` as a cofibrant replacement of the `V`-category with all hom objects the unit, so "the pushout of §4.3.1" is `C ⊔_{[1]_𝟙} [1]^∼_V`; §4.4.1 (line 280) says this "is isomorphic to the simplicial category obtained by inverting `f` in each simplicial degree". Take `C = [1]_𝟙`, a cell complex with one generator `f` in degree 0. The pushout is `[1]^∼_V`, which is cofibrant. Inverting `f` degreewise gives the constant simplicial category on the walking isomorphism, which is not cofibrant: a cofibrant simplicial category is a retract of one that is free in each degree, hence has no non-identity isomorphisms in any degree. The two are weakly equivalent, not isomorphic. In HTT's notation (Notation A.3.2.11, Rem. A.3.2.14) the degreewise localisation is `C⟨f⁻¹⟩`, the pushout along the non-replaced `[1]_S ⟶ [1]^∼_S`, and the pushout along the replacement is `C[f⁻¹]`; the remark gives a canonical map `C[f⁻¹] ⟶ C⟨f⁻¹⟩` that is a weak equivalence when `[1]_S ⟶ C` is a cofibration. The README uses HTT's symbol `[1]^∼` for the replacement, which is where the two got identified.

Smallest change: "the canonical map from the pushout of §4.3.1 to the simplicial category obtained by inverting `f` in each simplicial degree is a Dwyer–Kan equivalence", with left properness (§3.3.1) added to *Needs*. A retract of a cell complex has no free generators; "a cell complex" would match the clause about `f`.

## R03 (P2) — §2.1.1: `C ↦ π₀ C` does not preserve infinite products, and the locator does not contain the claim

The target (line 114) says the functor from `Cat(V)` to small categories "preserves products". For `V` simplicial sets let `X_n` be the spine of `Δ[n]` and `C_n` the simplicial category on `{0, 1}` with `C_n(0,1) = X_n`, `C_n(1,0) = ∅` and trivial endomorphisms. Each `π₀ X_n` is a point. In `∏ X_n` an edge moves each coordinate by 0 or 1, so the vertices `(0, 0, 0, …)` and `(1, 2, 3, …)` are not joined by any finite zigzag: `π₀(∏ X_n)` has more than one element, while `∏ π₀ X_n` is a point. Hence `π₀(∏ C_n) ≠ ∏ π₀ C_n`. For finite products the statement holds for simplicial sets (Part KanQuillen §1.3.2), but for a general `V` it needs that the canonical map from `π₀` of a finite product of hom objects to the product of their `π₀` is a bijection, which the standing hypotheses do not state. The cited places (Muro §1 and the proof of Prop. 4.11) treat the lax monoidal structure and λ-filtered colimits only.

Smallest change: say "finite products" and state the hypothesis on `V` under which it is proved (for instance: finite products of weak equivalences of `V` are weak equivalences), or drop the clause if no later target uses it; no *Needs* line cites it for products.

## R04 (P2) — Three Tau Ceti declarations cited as "already in the library" do not exist at the pinned Tau Ceti

The Conventions, §2.2.2, the scope section and the supplier contracts rest on `EnrichedCat.category` (`TauCeti/CategoryTheory/Enriched/EnrichedCat.lean`), `TauCeti.SimplicialHomotopyCategory`, `EnrichedFunctor.mapHomotopyCategory` and `EnrichedFunctor.IsDwyerKanEquivalence` (`TauCeti/AlgebraicTopology/SimplicialCategory/`). At the pinned revision (`2fd255d`) the directory `TauCeti/AlgebraicTopology/SimplicialCategory/` does not exist, `TauCeti/CategoryTheory/Enriched/` holds only `NaturalTransformation.lean`, `OppositeFunctor.lean` and `TensorProduct.lean`, and `#check` of each name fails. What the pin has is Mathlib's `CategoryTheory.EnrichedCat` with its `bicategory` instance (`Mathlib/CategoryTheory/Enriched/EnrichedCat.lean`), and Tau Ceti's `EnrichedFunctor.IsQuasiEquivalence`, which is there. The files exist in Tau Ceti after the pin, so the text is ahead of the manifest rather than wrong about the library's direction.

Smallest change: either the pull request waits for a pin that contains these files, or the README cites what the pin has (Mathlib's `EnrichedCat`) and states the 1-category of small `V`-categories and the comparison of §2.2.2 as contracts on Tau Ceti without calling them present. Once the pin has them, the simplicial headline of §4.4.3 (a `ModelCategory` on `EnrichedCat SSet` whose weak equivalences are the `IsDwyerKanEquivalence` functors) becomes statable and belongs in `Suggested.lean`.

## R05 (P2) — GeneralizedCohomology on main already states the model structure on simplicial categories and the simplicial enriched diagram structures, and this roadmap does not cite it

Two roadmaps would own the same theorems with no stated relation. GeneralizedCohomology §2.11 (G2.11) on main plans, for the fixed Kan–Quillen base, the model structure on simplicially enriched categories with Dwyer–Kan equivalences and locally Kan fibrant objects, its left properness, the invertibility property, the local characterisation of fibrations, and the projective and injective structures on `M^C` with their invariance under Dwyer–Kan equivalences (its API bullets "Bergner model" and "Enriched diagrams"); it says no general excellent base is assumed. Here these are §3.2.2 and §4.4.3 and §5.1.1–§5.3.1 at `V` simplicial sets. The README never names GeneralizedCohomology.

Smallest change: in "Scope and ownership", name GeneralizedCohomology §2.11 as stating the simplicial case and say in one clause how the statements here differ (a general base `V`; §4.4.3 is the instance and agrees with it). The same objects are also planned in Layers 5 and 6 of SimplicialCategories in the open pull request #2269, which the description says this series is to supersede; that is noted for the human reviewers.

## R06 (P2) — The scope section hands the model structures on differential graded and spectral categories to DGAInfinity, which does not state them

A reader looking for the verification that chain complexes and spectra satisfy the hypotheses of §3.2.2 is sent to a roadmap that has neither. The scope section (lines 405–407) says these are "instances of §3.2.1 owned by DGAInfinity", and "Downstream consumers" says DGAInfinity applies §3.2.2, §4.2.1 and Layer 5. DGAInfinity on main contains no model structure on differential graded categories and does not mention spectral categories; its §1.2 has quasi-equivalences only. Tabuada's model structure on differential graded categories is stated in §1.3 of the open roadmap LocalizationOfDGCategories, by its own route; nothing owns the spectral case.

Smallest change: say that these verifications are outside this roadmap, that the differential graded case is stated in LocalizationOfDGCategories §1.3, and that the spectral case has no owner; and write §3.2.2 for §3.2.1, which is the statement about pushouts of the maps `θ_G`.

## C01 — The interval hypothesis of §4.2.1 is automatic under the standing assumptions

§4.2.1 assumes "there is a set of intervals … generating among such". Berger–Moerdijk, Lemma 1.12, proves that a generating set of their `V`-intervals exists for every combinatorial monoidal model category, and `V` is combinatorial by the Conventions. The clause can become a conclusion with that locator.

## C02 — §4.3.3 does not need the Cartesian hypothesis

"Bases as in §4.3.2 without the invertibility hypothesis" includes that the monoidal structure is Cartesian. HTT Lemma A.3.2.20 assumes axioms (A1)–(A4) only, and its proof uses Rem. A.3.2.6, Rem. A.3.2.13 and that fibrant implies locally fibrant, none of which uses path categories. Stating it for symmetric monoidal bases keeps the source's generality.

## C03 — A.3.3.6 of HTT is a Proposition, not a Remark

§5.2.2 cites "Rem. A.3.3.6" and the references list "Rems A.3.3.4–A.3.3.6". In the version of 9 April 2017, A.3.3.6 is the Proposition on `S`-enriched Quillen adjunctions inducing Quillen adjunctions of diagram categories (printed p. 871), which is what §5.2.2 uses.

## C04 — The supplier contracts do not list what the targets use

Used in *Needs* lines or Checks and absent from the contracts: Part KanQuillen §1.3.2 (§2.2.2); Part ModelCategories §4.1.3 (§2.2.3), §4.3.2 (Check of Layer 3), §6.1.2 (§5.3.2); Part AccessibleLimits §6.2.1 (§2.2.3); Part MonoidalModelCategories §4.2.1 (Check of Layer 5). Listed and used nowhere: Part KanQuillen §2.3.2.

## C05 — §1.1.1: "it is not symmetric" is not something to prove

For `S` a point the category of graphs is `V`, which is symmetric, as the first Check of the layer itself uses. "It is not symmetric in general (for `S` with two elements and `V` sets it is not braided)" says what is meant.

## C06 — §5.2.1 has no locator at its stated generality, and §5.3.1 does not say that its locator assumes more

§5.2.1 states the injective structure for accessible `M` under a condition on tensoring with hom objects and cites HTT Prop. A.3.3.2 for a special case only. §5.3.1 is stated for the standing `V` and cites HTT Prop. A.3.3.8, which assumes `S` excellent, without saying so. A locator for the general form of §5.2.1 would help (L. Moser, *Injective and projective model structures on enriched diagram categories*, Homology Homotopy Appl. 21 (2019), appears to be the source; I did not open it), and §5.3.1 can carry the same "for excellent `V`" qualifier that §3.2.2 and §5.2.1 give their HTT locators.

## N01 — Two layer dependency lines disagree with the *Needs* lines

Layer 2 lists "Layer 1" although no target of Layer 2 uses a target of Layer 1, and omits Parts MonoidalModelCategories, ModelCategories, AccessibleLimits, KanQuillen and EnrichedCategories, which its targets cite. Layer 5 lists "Layers 1–3" although its targets use only §2.2.1 from earlier layers, as "How to read the build" says.

## N02 — The module docstring of `Suggested.lean` does not name the headlines it leaves out

It says no signature is suggested because the Lean forms are fixed by EnrichedCategories. It would be more useful naming each headline (§3.2.2, §4.3.2, §4.4.3, §5.1.1, §5.3.1) and the carrier each lacks at the pins: a category structure on `EnrichedCat V`, monoidal model categories, `V`-model categories, functor `V`-categories.

## Questions for the author

- §3.3.2 states the change of base for a monoidal Quillen adjunction between bases with cofibrant units under the standing hypotheses. HTT Rem. A.3.2.6 covers only bases with all objects cofibrant and weak equivalences stable under filtered colimits; Muro Thm 1.4 requires in addition the pseudo-cofibrant axiom and the `𝟙`-cofibrant axiom of [Mur14, Def. B.6]. Does a strong monoidal left Quillen functor between bases with cofibrant units satisfy both? I could not check: [Mur14] is not among the cited texts and I did not read it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions, Dwyer–Kan Check | `V` = sSet, `{0} ⟶` chaotic two-object category; `{0} ⟶` discrete two objects | First: homs `Δ[0] ⟶ Δ[0]`, `π₀` essentially surjective. Second: object 1 not isomorphic to 0 in `π₀` | true | none |
| 1.1 Graphs and monoids (§1.1.1–1.1.3) | `S` a point; Muro §3 (p. 9), Prop. 2.6, Prop. 7.7, Cor. 7.14, Rem. 10.3 | `S` = point gives `V` (symmetric) and monoids; cofibrant fibre object: off-diagonal homs cofibrant, endomorphisms pseudo-cofibrant | supported; "not symmetric" loose | C05 |
| 2.1 Components (§2.1.1) | `V` = sSet, `C_n(0,1)` = spine of `Δ[n]`, infinite product | `π₀(∏ X_n)` ≥ 2 elements; `∏ π₀ X_n` = 1 element | false for infinite products | R03 |
| 2.1 Components (§2.1.2) | unit cofibrant, `C(x,y)` fibrant | `Ho(V)(𝟙, C(x,y))` = homotopy classes of maps `𝟙 ⟶ C(x,y)`; every class represented | true; HTT Def. A.3.2.9, Rem. A.3.2.10 | none |
| 2.2 The class (§2.2.1) | two out of three with `g∘f`, `f` given; `V` = Set | hom of `g` at objects off the image transported along `π₀` isomorphisms in the `Ho(V)`-category; Set: equivalences | true; Muro Cor. 4.8, HTT Def. A.3.2.1 | none |
| 2.2 The class (§2.2.2, §2.2.3) | pin lookup; HTT Rem. A.3.2.3 | `IsDwyerKanEquivalence` absent at pin; filtered-colimit stability stated in the Remark under the same hypothesis | §2.2.2 rests on absent declaration | R04 |
| 3.1 Generators | Muro (4.7), Props 4.4, 4.6, Cors 4.8, 4.9, Def. 4.10, Prop. 4.11, (4.13), Props 4.14, 4.16, Cor. 4.15 | `I′.rlp` = local trivial fibrations surjective on objects; `∅ ⟶ [0]`: empty-to-point functor is vacuously locally trivial, not surjective | matches source; Check true | none |
| 3.2 Existence | Muro Thm 1.1, Props 10.1, 10.2; HTT Prop. A.3.2.4; `V` = Set trivial | Set: `θ` = `{0} ⟶` walking isomorphism, trivial fibrations in fibre are isomorphisms; cofibrations injective on objects | matches; Check true | none |
| 3.3 Properness and change of base | Muro Thm 1.2, Cor. 1.3, Thm 12.1, Thm 1.4; HTT Rem. A.3.2.6 | strong unit axiom holds for cofibrant unit (Muro p. 4); Thm 1.4 needs two further axioms | §3.3.1 supported; §3.3.2 generality open | question |
| 4.1 Local fibrations and isomorphism lifting | HTT proof of A.3.2.24 (pp. 866–867); Muro §1, Rem. 10.3; lift against `θ_G` | HTT uses invertibility and fibrant `D`; `θ_G` lift needs monoid lift through a non-trivial fibration | third clause unsupported | R01 |
| 4.2 The canonical structure through intervals | Berger–Moerdijk Defs 1.1, 1.2, 1.11, Prop. 1.4, Lemma 1.12, Thm 1.10; `V` = Set | monoid axiom gives adequacy (Prop. 1.4(ii)); Lemma 1.12 gives the generating set; Set: all fibrant, isofibrations | supported; one hypothesis redundant | C01 |
| 4.3 The invertibility hypothesis | HTT A.3.2.11–A.3.2.16, A.3.2.19, A.3.2.20, A.3.2.24; cotensor `C^K` | composition in `C^K` needs `K ⟶ K ⊗ K`: present for Cartesian, absent in general; A.3.2.20 uses (A1)–(A4) only | Cartesian hypothesis justified in §4.3.2, not needed in §4.3.3 | C02 |
| 4.4 Simplicial categories (§4.4.1) | `C = [1]_𝟙`, `f` its generator | pushout = `[1]^∼_V` cofibrant; degreewise localisation = walking isomorphism, not cofibrant | not isomorphic | R02 |
| 4.4 Simplicial categories (§4.4.3) | HTT Ex. A.3.2.18, Rem. A.3.2.25; Bergner Thm 1.1; main | HTT [21] is the cited Dwyer–Kan paper; GeneralizedCohomology §2.11 states the same structure | supported; second owner | R05 |
| 4.5 Homotopy limits of enriched categories | HTT Prop. A.3.2.27, Cor. A.3.2.28 | both for excellent `S`; README restricts to §4.3.2 hypotheses; composite `D ⟶ C ⟶ lim` as in source | matches | none |
| 5.1 The projective structure | Guillou–May Def. 4.31, Thm 4.32; `C` one object, `A = ℤ/2` over `Ch(ℤ)` | last assertion of 4.32 = §5.1.2; `ℤ/2 ⊗ (0 ⟶ ℤ)` = `0 ⟶ ℤ/2`, not a cofibration; free module `ℤ/2` not cofibrant | matches; Check true | none |
| 5.2 The injective structure and functoriality | HTT Props A.3.3.2, A.3.3.6, A.3.3.7 | A.3.3.6 is a Proposition; A.3.3.2 assumes excellent `S`, combinatorial `A` | supported in special case; label wrong | C03, C06 |
| 5.3 Invariance | HTT Prop. A.3.3.8, Rem. A.3.3.11; unit on `C(c,−) ⊙ K` | unit is `K ⊙ C(c,d) ⟶ K ⊙ C′(uc,ud)`, weak equivalence for cofibrant `K` and cofibrant homs; `π₀ C′ ⟶ Ho(M)`-valued functor exists | route sound; locator assumes excellent | C06 |
| Scope: DGAInfinity ownership | DGAInfinity on main; LocalizationOfDGCategories §1.3 | DGAInfinity: 0 occurrences of "model structure", "spectral categor"; Tabuada's structure at LocalizationOfDGCategories §1.3 | ownership misassigned | R06 |
| Headline 1 (§3.2.2) at the pins | probe: `Category (EnrichedCat V)` | Mathlib has `EnrichedCat.bicategory` only; `EnrichedCat.category` unknown constant | not statable at pin | R04, N02 |

- Source locators checked against the text: 15 groups in Muro (arXiv v4), 16 in HTT (9 April 2017), 7 in Berger–Moerdijk (arXiv v3), 2 in Guillou–May (arXiv v4), 1 in Bergner (arXiv v2).
- Library declarations opened at the pin: `CategoryTheory.EnrichedCat`, `EnrichedCat.bicategory` (`Mathlib/CategoryTheory/Enriched/EnrichedCat.lean`), `HomotopicalAlgebra.ModelCategory`, `CategoryTheory.IsLocallyPresentable`, `CategoryTheory.SimplicialCategory`, `EnrichedFunctor.IsQuasiEquivalence` (`TauCeti/CategoryTheory/DG/QuasiEquivalence.lean`); four cited Tau Ceti names absent.
- Cross-roadmap citations resolved: 9 sections of EnrichedCategories, 13 of Part MonoidalModelCategories, 10 of Part ModelCategories, 2 of Part AccessibleLimits, 3 of Part KanQuillen; all exist at their open heads.
- Dependency check output: three lines "CYCLE through open pull requests" (EnrichedHomotopyTheory cites EnrichedCategories, which cites ModelCategoryTheory; EnrichedHomotopyTheory cites KanQuillen, resp. ModelCategories, while EnrichedLocalization of #2269 cites ModelCategoryTheory); "45 roadmaps, 191 edges, 3 problem(s)"; no UPWARD line.
- Elaboration of `Suggested.lean` at the pins: no error and no warning; the file declares nothing, so there was no signature to compare with `#check` and no one-tactic probe to run.
- Downstream use: model structure on simplicial categories (§4.4.3; consumer GeneralizedCohomology §2.11 and the ∞-category roadmaps), 4 clauses: category of small simplicial categories → Tau Ceti `EnrichedCat.category` (absent at pin, R04); model structure → Mathlib `HomotopicalAlgebra.ModelCategory`; Dwyer–Kan equivalences → §2.2.1, §2.2.2; fibrant objects locally Kan → §4.3.2, §4.4.3, Part KanQuillen §2.3.2.
- Downstream use: Dwyer–Kan model structure for differential graded categories (README, "Downstream consumers"), 3 clauses: `Cat(V)` and equivalences → §2.2.1, §3.2.2; hypotheses on chain complexes → no provider on main (R06); fibrant objects → §4.2.1.
- Downstream use: projective structure and invariance (§5.1.1, §5.3.1; consumer Part BousfieldLocalization), 3 clauses: `[C, M]` → EnrichedCategories §3.2.1; `V`-model category → Part MonoidalModelCategories §3.1.1; Quillen equivalence → Part ModelCategories §2.2.1.

Overlap check: read SimplicialCategories (#2269), MonoidalModelCategories (#4665), ModelCategories (#4660), GeneralizedCohomology (main), InfinityCategoryFoundations (#2270, its citations of Dwyer–Kan equivalences); the model structure on simplicial categories and the simplicial diagram structures: owner GeneralizedCohomology §2.11 (main), R05; the general-base Dwyer–Kan and diagram structures are also planned in SimplicialCategories Layers 5–6 (#2269), left to the human reviewers; monoidal and `V`-model categories: owner Part MonoidalModelCategories, cited.

Source independence: 41 passages compared with 5 sources, none shared beyond statements the mathematics forces; largest share HTT, 18 of 41 locator groups; contents compared with HTT §A.3.2–§A.3.3 and with Muro §§2–12: independent (Layers 1 and 3 draw on Muro, 4.2 on Berger–Moerdijk, 4.4 on Dwyer–Kan; the order classes, existence, fibrations, diagrams is forced by the *Needs* lines of §3.1.2, §4.1.2 and §5.3.1).

Research link: The headline is Muro's theorem (2015) on the Dwyer–Kan model structure, with Berger–Moerdijk (2013) and Lurie (2009) for fibrant objects and Bergner (2007) for simplicial categories; these underlie the comparison of simplicial categories with quasicategories. Rests on the README's references and the texts read.

## Not verifiable

- Dwyer–Kan, *Simplicial localizations of categories* (1980), §§4–7, cited for §1.1.2, §4.4.1, §4.4.2: no open copy; the README cites it by locator only. HTT Ex. A.3.2.18 confirms it is the source of the invertibility property.
- Schwede–Shipley (2000), Thm 4.1, cited for §1.1.2: cited by locator only; not read.
- Muro, [Mur14] Def. B.6 (the two axioms of Thm 1.4): not among the cited texts; not read.
- Berger–Moerdijk, Props 2.20 and 2.24: read only through the proof of Thm 1.10, which cites them for the identification of the weak equivalences.

Automatic checks set aside as false positives: the three reports of a circular citation through open pull requests. The first treats the family ModelCategoryTheory as one roadmap: EnrichedCategories cites only Part AccessibleLimits §5.2.2, which precedes it, and this Part comes after both. The other two arise because the older pull request #2269 carries folders with the same names (KanQuillen, ModelCategories) as the series this roadmap cites; this roadmap cites nothing that cites it.

## Source issues

- **Gap** in HTT at the construction of the cotensor `C^K` before Lemma A.3.2.26, printed page 865: the source says `C^K`, with hom objects the cotensors by `K`, is an `S`-enriched category for any symmetric monoidal excellent `S`; it should be assumed that the monoidal structure is Cartesian, or that `K` carries a map `K ⟶ K ⊗ K`, which the composition law needs; affects the proof.

## For the human reviewers

- **Scope.** The open pull request #2269 (another author) plans the same general-base model structure and enriched diagram structures in SimplicialCategories Layers 5–6; this description says the series "will eventually supersede #2269". Which of the two proceeds is not settled in either text.
- **Pins.** Four Tau Ceti declarations the README relies on were added to Tau Ceti after the pinned revision `2fd255d`; a pin update, which the author cannot make in this pull request, would settle R04.
- **Licence.** HTT was read from the author's own page (the URL the README gives); the service recorded it as an author page on my statement that the page is Lurie's.

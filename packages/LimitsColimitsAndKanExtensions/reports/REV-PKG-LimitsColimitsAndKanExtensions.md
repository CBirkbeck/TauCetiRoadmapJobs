<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31824#issuecomment-7647488165 -->
Review (claude) of 0ee5df2

Verdict: needs_changes

**Source independence:** 107 passages compared with 2 sources (Kerodon 100, Cisinski–Nguyen 7), the 17 HTT locators checked for number and printed page, and the whole README and Lean file compared mechanically with all three, none copied (longest shared run 16 words against Kerodon, a formulaic "if and only if it exhibits … as a copower" condition; 12 against HTT; none of 10 against Cisinski–Nguyen); largest share Kerodon, 578 of about 607 locators; contents compared with Kerodon chapter 7: parallel to its subsections in most sections, not one to one at the level of layers (thirteen layers against seven sections), the common order forced by the *Needs:* lines named under "Copyright, licences and scope".

**Research link:** the headline targets are the limit, cofinality and Kan extension theory of Lurie's *Higher Topos Theory* (2009) and *Kerodon*, prerequisites of presentable ∞-categories and descent in ∞-topoi, and Layer 13 is the functorial straightening of Cisinski and Nguyen (2022, Thm 8.16); this rests on the README's sources and its Scope section.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The last equivalence of §12.2.2 is about `F̄′`, not `F̄`, and as written it fails for `F̄′ = ∅ → F̄ = {∗}` in sets

   An implementer who takes §12.2.2 at its word would try to prove a false characterization of weak colimit diagrams, and §12.2.3, whose route goes through §12.2.2 and the morphism spaces of `Fun(K, C)^{Cart}_{/F}`, inherits the confusion. The sentence (README lines 2628–2631) reads: for `C` with pullbacks, `F̄` is a weak colimit diagram if and only if every lift to a slice is a colimit diagram, if and only if some lift is, "if and only if restriction `Hom_{Fun(K▷, C)_{/F̄}}(F̄′, G) → Hom_{Fun(K, C)_{/F}}(F̄′|K, G|K)` is a homotopy equivalence for every cartesian `G → F` (for a given `F̄′ → F̄`)". The source (Kerodon, Cor. 7.7.2.30, tag 05U8; Kerodon line 66961) fixes `β : F′ → F` and says that `F′`, the source of `β`, is a weak colimit diagram exactly when the restriction maps are homotopy equivalences for all cartesian `γ : G → F`. The two are different: take `C = N(Set)`, `K = ∅` (so `K▷ = Δ[0]` and every transformation is cartesian), `F̄ = {∗}` and `F̄′ = ∅` with its unique map to `{∗}`. For every `G → {∗}` the source `Hom_{Set_{/∗}}(∅, G)` is a point and the target, a morphism space of `Fun(∅, C) = Δ[0]`, is a point, so the condition holds; but `F̄ = {∗}` is not a weak colimit diagram, since its lift `id_{∗}` to `Set_{/∗} ≅ Set` is not an initial object. (`F̄′ = ∅` is one, as the source says.)

   The smallest change is to split the sentence: keep the first two equivalences for `F̄`, and state the third separately as "given a natural transformation `F̄′ → F̄`, the diagram `F̄′` is a weak colimit diagram if and only if the restriction … is a homotopy equivalence for every cartesian `G → F̄`". On the instance above the repaired statement gives the right answer on both sides (`∅` is a weak colimit diagram and the maps are equivalences).

**Summary.** The package is close to acceptable: `Suggested.lean` elaborates with `sorry` as its only warning, no theorem in it is padding, every one of the 578 tagged Kerodon locators resolves to the label and tag the README gives, and every supplier section it cites exists at the supplier's head. One finding blocks: the last equivalence of §12.2.2 characterizes the wrong diagram, and an instance in the category of sets refutes it as written. There are four small corrections and three format notes, none blocking.

**Source independence:** 107 passages compared with 2 sources (Kerodon 100, Cisinski–Nguyen 7), the 17 HTT locators checked for number and printed page, and the whole README and Lean file compared mechanically with all three, none copied (longest shared run 16 words against Kerodon, a formulaic "if and only if it exhibits … as a copower" condition; 12 against HTT; none of 10 against Cisinski–Nguyen); largest share Kerodon, 578 of about 607 locators; contents compared with Kerodon chapter 7: parallel to its subsections in most sections, not one to one at the level of layers (thirteen layers against seven sections), the common order forced by the *Needs:* lines named under "Copyright, licences and scope".

**Research link:** the headline targets are the limit, cofinality and Kan extension theory of Lurie's *Higher Topos Theory* (2009) and *Kerodon*, prerequisites of presentable ∞-categories and descent in ∞-topoi, and Layer 13 is the functorial straightening of Cisinski and Nguyen (2022, Thm 8.16); this rests on the README's sources and its Scope section.

**For the human reviewers:** four questions, in the last section; they do not change the verdict.

## C01 — `CategoryTheory.MonoidalClosed.ihom` does not exist at the pin

The *Needs:* lines of §1.1.1, §4.1.1 and §13.1.2 and the first bullet of "From Mathlib" (lines 138, 822, 2879, 3144) name `CategoryTheory.MonoidalClosed.ihom`. `#check @CategoryTheory.MonoidalClosed.ihom` on the pinned Mathlib reports an unknown constant; the internal hom is `CategoryTheory.ihom` (`Mathlib/CategoryTheory/Monoidal/Closed/Basic.lean`), which is what `Suggested.lean` elaborates to. `CategoryTheory.MonoidalClosed.curry`, `CategoryTheory.MonoidalClosed.pre` and `CategoryTheory.ihom.ev` do exist. Replace the name in the four places.

## C02 — The route of §6.2.3 points at the cartesian statement of Part CartesianFibrations where it uses the cocartesian one

The route of §6.2.3 (line 1293–1294) says that a cocartesian fibration `U : C → Δ[1]` "is equivalent to the relative join of `G` (Part CartesianFibrations §3.2.11)". At the supplier's head §3.2.11 is "every functor is a contravariant transport functor": the relative join along `id_C` and `G` is a cartesian fibration. The fact used here is §3.2.15 there (a cocartesian fibration over `Δ[1]` is the mapping cylinder of its covariant transport functor), together with §3.2.12 (the relative join is a model of the mapping cylinder). The *Needs:* line cites §3.2 as a whole, so nothing is unsupplied; only the pointer is wrong. Cite §3.2.15 and §3.2.12.

## C03 — Six supplier sections cited in the text are missing from the supplier contracts

"Exact supplier contracts" says it lists the statements consumed, but six sections cited in the layers are not in it: Part InfinityCategoryFoundations §1.0.10 (Check of §4.1.1), §8.3.3 (*Needs:* of §11.4.1) and §11.3.8 (Check of §3.2.4); Part CartesianFibrations §3.2.11 (route of §6.2.3; §3.2.15 and §3.2.12 after C02); Part Straightening §6.1.1 (opening of Layer 13); AdjointFunctorsAndLocalizations §8.1.4 (Check of §9.2.1). All six exist at the suppliers' heads and say what the text uses them for. Add them to the four lists.

## C04 — The overview states the converse of "final maps preserve colimits" without the hypothesis the layers give it

The first headline bullet says that "a map is final exactly when restriction along it carries colimit diagrams to colimit diagrams, which may be tested on diagrams of spaces". The direction from finality is §5.2.2, for every map of simplicial sets; the converse is §8.3.5, which is stated for a map `F : C′ → C` into an ∞-category `C` (as Kerodon, Prop. 7.4.3.11 is). The overview is meant to repeat the layers' statements with their hypotheses: write "a map into an ∞-category is final exactly when …".

## N01 — One library name without its namespace

The contract line for AdjointFunctorsAndLocalizations §2.2.1 writes `Bicategory.IsLeftAdjoint`; elsewhere the README writes `CategoryTheory.Bicategory.IsLeftAdjoint`, which is the name that resolves.

## N02 — A pointer to a numbered clause that is not there

The route of §10.3.1 (b) says "(b) follows from §10.2.2 (2)", but §10.2.2 numbers no clauses; the clause meant is the characterization of categorical colimit diagrams by the functor ∞-categories `Fun(F̄(C), D)`.

## N03 — A sentence of Scope describes the present state of other texts

"The index of the InfinityCategoryTheory family and its Parts … refer to this roadmap as the planned fifth Part LimitsAndKanExtensions" will be out of date when the index is next revised; saying only that the family's Part on limits and Kan extensions is this roadmap would not date.

## Questions for the author

- §8.3.2 says that Kerodon's Cor. 7.4.3.8 "assumes `λ` regular, which its proof does not use". I confirmed that the statement there assumes `λ` regular, and that the README's own route covers singular `λ` (a union of fewer than `cf(λ)` sets each of cardinality below `λ` has cardinality below `λ`), but I did not follow Kerodon's proof line by line. Is the remark about the proof needed, given that the README's route does not rest on it?

## The review, step by step

**Principles.** No route-specific shortcut, no re-planned roadmap on main, no upward or cyclic supply (dependency check below), no algorithm, no sorried data, no `set_option`, no machine path, no pull-request number, no `lemma`, no `#eval`; `additions.json` is `{"additions": []}` and the text has no gap wording. The README does not say that it follows a source.

**Sources.** All 578 triples (kind of statement, number, tag) that the README cites from Kerodon were matched mechanically against the PDF text of 25 June 2026: each number carries that tag and that kind. For the sampled sections I read the source statements beside the README's: §3.3 (Prop. 7.1.7.1, Ex. 7.1.7.3, Cor. 7.1.7.4–7.1.7.8, Def. 7.1.7.9, Prop. 7.1.7.14, Cor. 7.1.7.15, 7.1.7.16, Prop. 7.1.7.18), §4.3 (Prop. 7.1.10.1, Cor. 7.1.10.2–7.1.10.5, 7.1.10.7, Lemma 7.1.10.8), §5.1 (Cor. 7.2.1.9, Prop. 7.2.1.10, Cor. 7.2.1.14, 7.2.1.16, 7.2.1.20, 7.2.1.23), §5.2 (Prop. 7.2.2.1, Cor. 7.2.2.2, 7.2.2.5, 7.2.2.6, Prop. 7.2.2.9, Cor. 7.2.2.14), §6.1–§6.4 (Prop. 7.3.1.14, Cor. 7.3.1.17, Prop. 7.3.2.6, 7.3.2.11, Cor. 7.3.2.14, Prop. 7.3.3.11, Cor. 7.3.3.13, Prop. 7.3.3.18, 7.3.3.21, Cor. 7.3.3.22, Prop. 7.3.4.3, 7.3.4.7, Cor. 7.3.4.8), §7.1 (Prop. 7.3.8.1, Cor. 7.3.8.6, 7.3.8.8, Prop. 7.3.8.9, 7.3.8.12, 7.3.8.16, Cor. 7.3.8.19, 7.3.8.20, Prop. 7.3.8.22, 7.3.8.24, Cor. 7.3.8.26), §9.1 (Prop. 7.4.4.1, Thm 7.4.4.6, Var. 7.4.4.14, Prop. 7.4.4.15, 7.4.4.16, Prop. 8.6.8.13, 8.6.8.16), §11.2 (Prop. 7.6.2.31, 7.6.2.35, Cor. 7.6.2.37, Prop. 7.6.2.40, 7.6.2.41, Cor. 7.6.2.42, Ex. 7.6.3.2, 7.6.3.3, Rem. 3.4.0.11), §11.3 (Prop. 7.6.4.22, 7.6.4.23), §12.2 (Def. 7.7.2.5, Thm 7.7.2.8, Def. 7.7.2.13, 7.7.2.15, Cor. 7.7.2.19, 7.7.2.23, Def. 7.7.2.24, Prop. 7.7.2.26, Cor. 7.7.2.28, 7.7.2.30, 7.7.2.31, 7.7.2.33, 7.7.2.34), §13.1 (Cisinski–Nguyen 8.15, Thm 8.16, Prop. 7.2, Cor. 7.3, Rem. 8.14, and Cor. 7.4, Rem. 7.5 for §13.4.1). §13.2 cites no source: its two statements are derived from their *Needs:* items. Every one agrees with the README in number, hypotheses and conclusion, except §12.2.2 (R01). The four corrections to Kerodon that the manifest records (Cor. 7.2.2.14, Prop. 7.3.3.21 (2), Cor. 7.6.1.25, Cor. 7.6.5.14) are each right: I read the four statements and they say what the manifest says they say. The headline statements outside the sample were read too: Prop. 7.1.3.1, Cor. 7.1.4.28, Prop. 7.1.8.2, 7.1.8.3, Cor. 7.3.6.3, 7.3.6.4, Thm 7.3.6.14, Cor. 7.4.1.7, 7.4.3.3, 7.4.4.3, 7.4.5.3, Thm 7.2.3.1, 7.7.0.4, 7.7.6.1. The seventeen HTT locators were checked for their printed pages against the running heads of the author's PDF: all seventeen pages are right. No locator is flagged as unverified by the author. Every cited work is in the manifest.

**Duplication audit.** Pinned Tau Ceti: the size classes `SSet.HasLimitsOfSize`, `SSet.HasColimitsOfSize`, `SSet.PreservesLimitsOfSize` occur only in `TauCeti/AlgebraicTopology/Quasicategory/HasLimits.lean`, with no instance for `SSet.spaces`, `SSet.catInfty` or an internal hom and no statement about adjoints; none of the thirteen theorems of `Suggested.lean` is proved there (the probe below confirms it). Pinned Mathlib has no limits of quasicategories. On main, EnhancedDerivedSheaves §E0.4, §E0.7 and §E3.1 state results that coincide with §5.2.2 and §5.3.1, §9.1.2 and §6.6.5; I read the three sections and checked each clause by which the README says its section differs. §6.6.5 is strictly more general than §E3.1 (a trivial Kan fibration over the full subcategory of `Fun(C₀, D) ×_{Fun(C₀, E)} Fun(C, E)`, of which §E3.1 is the base change to one vertex of `Fun(C, E)`); §5.2.2 holds for an arbitrary target simplicial set and for relative colimits, and §5.3.1 with §5.1.1 adds the final maps of Part InfinityCategoryFoundations §9.3.1, the left cofinal form and the oriented fiber product form, where §E0.4 asks for a quasicategory as target; §9.1.2 is for `QC = N^hc(QCat)` and covariant transport representations where §E0.7 uses the marked straightening. Each is a declared variant with its clause, the Lean file does not restate the `SSet.IsFinal` forms, and I raise no finding; the coincidence of Theorem A itself is put to the human reviewers. GeneralizedCohomology §2.11 is compared in the same way in Scope. The HTT-based family's LimitsAndKanExtensions, in another open pull request, plans the same subject on other foundations (its Layers 1–4: fat joins and slices, cofinal maps, homotopy colimits and limits in `S` and `Cat∞`, cofinality detected by colimits); neither cites the other, no fully qualified Lean name is shared (the short name `isColimit_iff_forall_isColimit_evalAt` occurs in both, under different namespaces), and which family merges is for the human reviewers. No open pull request changes this roadmap, drops an id it cites, or adds an id it adds.

Overlap check: read CartesianFibrations, Straightening, InfinityCategoryFoundations and AdjointFunctorsAndLocalizations at their open heads, EnhancedDerivedSheaves, GeneralizedCohomology and ModelCategoryTheory on main, and the HTT-based LimitsAndKanExtensions at its open head; final and initial maps: InfinityCategoryFoundations §9.3–§9.5, cited in §5.1.1; Theorem A for `SSet.IsFinal`, limits as cocartesian sections and the relative Kan extension fibration in the forms of §E0.4, §E0.7, §E3.1: EnhancedDerivedSheaves, with §5.3.1, §9.1.2, §6.6.5 here as declared variants; limits, cofinality, Kan extensions, limits and colimits of `𝒮` and `QC` and functorial straightening in Kerodon's formulation: this roadmap, by the scopes of the four family roadmaps; the same subject in the HTT-based family: claimed by both texts (for the human reviewers).

**Supplier order.** The dependency check prints `depcheck: 36 roadmaps, 154 edges, 0 problem(s)`: no UPWARD or CYCLE line. The suppliers are InfinityCategoryFoundations, CartesianFibrations and Straightening (new roadmaps of one open pull request), AdjointFunctorsAndLocalizations (the line before this roadmap in the merge order), ModelCategoryTheory Part ModelCategories (main) and Part KanQuillen (a new roadmap of an open pull request). All 235 distinct citations of a supplier section made in the 148 labels resolve at those heads; the table is below. Three forward references inside the roadmap (§7.1.1 to §7.1.5, §8.2.1 to §8.2.3, §13.2.1 to §13.4.1) are listed in their *Needs:* lines and create no cycle (§7.1.5 needs only §6.6.1, §8.2.3 nothing of §8.2, §13.4.1 only Layers 2 and 9).

**Completeness and Lean form.** Every label has its hypotheses, a locator or the words "no locator; proved here from its *Needs:* items", and a *Needs:* line; every layer ends with Examples and Dependencies. `lake env lean` on `Suggested.lean` gives thirteen `declaration uses 'sorry'` warnings and nothing else. The file has one module docstring, the namespace `TauCetiRoadmap.LimitsColimitsAndKanExtensions`, layer comments, a docstring on each of its 23 declarations, no line over 100 characters and 299 lines; its ten definitions have real bodies and no `variable` block exists, so no binder can be lost. I compared the 23 elaborated types with the README statements: each agrees in generality (universe `w` of the indexing shapes in §2.2.1 and §4.1.1; `SSet.{u}` shapes lifted to `u + 1` for `SSet.spaces` and `SSet.catInfty`). All 23 Lean names occur in the README, and every backticked name the README gives as its own is declared. All 88 library names in the README were put through `#check` at the pins: 86 resolve; the two that do not are C01 and N01.

**Headline theorems and padding.** The README names nineteen headlines. Stated: §1.1.2 (c), §2.2.1 (two forms), §4.1.1 (three), §6.6.3 (existence of the right adjoint), §6.6.5, §8.1.3, §8.3.1, §9.1.2, §9.2.1 (existence), §12.4.3. Named in the module docstring as not statable, with the missing carrier: §1.1.2 (a), (b), §5.2.2, §5.3.1, the value clause of §6.6.3, the descriptions in §8.1.3 to §9.2.1, §10.1.2, §10.1.4, §10.2.1, §10.2.2, §11.2.1, §12.4.3 in `𝒮_{<λ}`, §13.1.3, §13.4.1. I checked the reasons at the pins: the pinned Tau Ceti has no oriented fiber product, no weighted nerve or `holim→`, no homotopy pullback squares of Kan complexes, no universal cocartesian fibration and no transport representation; for §5.2.2 and §5.3.1 the form with `SSet.IsFinal` is expressible but is EnhancedDerivedSheaves §E0.4's, and the docstring says so. One-tactic probe, on a copy of the file with every `sorry` replaced by `first | infer_instance | rfl | (simp; done) | trivial | assumption | exact?`: all thirteen theorems fail to close. Nothing is padding.

**Downstream use.** See the three lines under "Verified sound".

**Copyright, licences and scope.** Wording: the 107 statements listed above were set beside the README's sentences; all are paraphrases, several folding five to ten source statements into one label, and the routes marked "(Kerodon's)" name inputs and do not follow the source's sentences. Arrangement: Kerodon has 578 of about 607 locators (HTT about 22, Cisinski–Nguyen 7). By number: 1.1 ↔ 7.1.1 and 7.1.3; 1.2 ↔ end of 7.1.1; 1.3 ↔ 7.1.2; Layer 2 ↔ 7.1.4; 3.1–3.3 ↔ 7.1.5–7.1.7; 4.1–4.3 ↔ 7.1.8–7.1.10; 5.1–5.3 ↔ 7.2.1–7.2.3; 6.1–6.6 ↔ 7.3.1–7.3.6; 7.1 ↔ 7.3.8; 7.2 ↔ 7.3.7; 7.3 ↔ 7.3.9; 8.1–8.3 ↔ 7.4.1–7.4.3; 9.1 ↔ 7.4.4 with 8.6.8; 9.2 ↔ 7.4.5, 7.4.6; 10.1, 10.2 ↔ 7.5; 10.3 the README's own; Layer 11 ↔ 7.6; Layer 12 ↔ 7.7; Layer 13 ↔ nothing in Kerodon. I checked that the order of the layers is forced, from the *Needs:* lines: §2.1.1 needs §1.1.2; §3.3.2 needs §2.2.2; §4.1.2 needs §3.3.1; §5.2.2 needs §3.2.1; §6.1.2 needs §5.1.1 and §6.4.2 needs §4.1.2; §7.1.1 needs §6.6.1; §8.3.1 needs §7.1.7; §9.1.1 needs §8.1.4; §10.1.2 needs §8.1.3 and §9.1.2; §11.2.1 needs §10.1.4; §12.1.1 needs §11.2.2; §13.2.1 needs §10.1.4 and §11.2.3. Only Layers 4 and 5, and §4.2 and §4.3, could be exchanged. The layers are not one to one with the source's sections (thirteen against seven; 7.1.1 split, 7.1.3 before 7.1.2, 7.3.7 after 7.3.8, most of 7.2.1 left to InfinityCategoryFoundations, §10.3 and Layer 13 added), so I raise no finding; the facts are below for the human reviewers. Reuse: no table, figure or list of exercises is taken over; the Checks are the README's own instances. No public formalisation other than the pinned libraries has declarations with these names, binders and statements that I know of.

Source independence: 107 passages compared with 2 sources (Kerodon 100, Cisinski–Nguyen 7), the 17 HTT locators checked for number and printed page, and the whole README and Lean file compared mechanically with all three, none copied (longest shared run 16 words against Kerodon, a formulaic "if and only if it exhibits … as a copower" condition; 12 against HTT; none of 10 against Cisinski–Nguyen); largest share Kerodon, 578 of about 607 locators; contents compared with Kerodon chapter 7: parallel to its subsections in most sections, not one to one at the level of layers (thirteen layers against seven sections), the common order forced by the *Needs:* lines named under "Copyright, licences and scope".

Research link: the headline targets are the limit, cofinality and Kan extension theory of Lurie's *Higher Topos Theory* (2009) and *Kerodon*, prerequisites of presentable ∞-categories and descent in ∞-topoi, and Layer 13 is the functorial straightening of Cisinski and Nguyen (2022, Thm 8.16); this rests on the README's sources and its Scope section.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1.2 (c), `exists_exhibitsLimit_iff_exists_isLimit` | `K = ∅`; `C = Δ[1]`, `K = Δ[0]`, `u = 0` | `K = ∅`: `Fun(∅, C) = Δ[0]`, left side says every `Hom_C(X, Y) → pt` is an equivalence, right side that `Y` is a terminal vertex of `C_{/∅} ≅ C`: equal. Oriented fiber product `C ×⃗_C {0}` has the one object `(0, id)`, final; the other orientation has final object over `1` | true; orientation pinned | none |
| §2.2.1 | ceiling `ℝ → ℤ`, left adjoint of the inclusion | `sup ⌈−1/n⌉ = sup{−1, 0, 0, …} = 0 = ⌈0⌉`; `inf ⌈1/n⌉ = 1 ≠ 0 = ⌈inf 1/n⌉` | left adjoint preserves the colimit, not the limit | none |
| §3.1.5 Check and §3.3.4, §4.3.2 Checks | poset `{x<y, z<w, x<w, y<w} → [1]` | transport of `x`, `y` is `w` (least element over `1` above each); `Hom(x, z) = ∅`, `Hom(0, 1) = pt`; sections `{(x, w) < (y, w)}`, initial one restricts to `w ≠ z` | Checks true and they separate fiberwise from relative colimits | none |
| §3.3.1 | `U = id_{Δ[1]}`; `U : Δ[1] → Δ[0]` | edge `0 → 1`: cocartesian for `id`; for `Δ[1] → Δ[0]` a colimit diagram of `{0}` only if invertible, it is not | true | none |
| §3.3.2 | `Δ[0] ⊔ Δ[0] → Δ[0]`, `K = ∅` | base has an initial object, total space none | weak contractibility needed | none |
| §4.1.1 (b), `isColimit_iff_forall_isColimit_evalAt` | `B = ∅` | `Fun(∅, C) = Δ[0]`; hypothesis vacuous; every cocone is a colimit cocone and the right side is a conjunction over no `b` | true | none |
| §5.1.1 | `{1} → Δ[1]`, `{0} → Δ[1]`, `Δ[1] → Δ[0]` | `{1}`: final (`1` final), not initial; `Δ[1] → Δ[0]` and `{1} → Δ[0]` initial, `{1} → Δ[1]` not: no two out of three | handedness right | none |
| §5.1.2 (a), §5.1.3 | `{0} → Δ[1]` | a weak homotopy equivalence, target not a Kan complex, not final (`{0} ×_{Δ[1]} Δ[1]_{1/} = ∅`) | Kan hypothesis needed | none |
| §5.2.2 | `e = {1} → Δ[1]` and `{0} → Δ[1]`, cocone `Δ[1] ⋆ Δ[0] → Δ[1]` with cone point `1` | colimit of `0 → 1` is `1`: a colimit diagram; restricted along `{0}`: the edge `0 → 1`, not invertible, not a colimit diagram | final maps detect, non-final do not | none |
| §5.2.4 with Kerodon Cor. 7.2.2.14 | `E = Δ[0]`, `D = N{a<c, b<c}`, `C = Λ[2, 2]` (final vertex, no initial one), cospan `a → c ← b` | no lower bound of `a` and `b` in `D`, so no limit cone | the source's "final" is wrong, the README's "initial" right | none |
| §5.3.1 | `F = {0} → Δ[1]`, `{1} → Δ[1]` | `{0} ×_{Δ[1]} Δ[1]_{1/} = ∅`; `{1} ×_{Δ[1]} Δ[1]_{X/} = pt` for `X = 0, 1` | `{1}` right cofinal, `{0}` not; agrees with `SSet.stdSimplex.isFinal_const_last`, `not_isFinal_const_zero` | none |
| §5.3.2 | `n ↦ 2n` on `ℕ`; `{0} → ℕ`; `S = T = ∅` | `{s : t ≤ 2s}` nonempty for all `t`; `{0}`: empty for `t = 1`; empty case vacuous on both sides | true | none |
| §5.3.3 | reflective `{a, b, t} ⊆ {a, b < d < t}` | inclusion is a right adjoint; `X ↓ ι` has least element the reflection | right adjoints right cofinal | none |
| §6.1.1, §6.5.2 | `δ : {0} → Δ[1]` | `K_{/0} = K_{/1} = pt`, `K_{0/} = pt`, `K_{1/} = ∅`: left extension has `F(1) ≅ F₀(0)`, right extension exists iff `D` has a final object | conventions pinned | none |
| §6.3.2 | `C = N([1])`, `C₀ = {0}` | coreflection of `1` is `0 → 1`; left Kan extended iff `F(0 → 1)` invertible | agrees with §6.1.1 | none |
| §6.3.3 (b) with Kerodon Prop. 7.3.3.21 (2) | types | `G : D′ → D`, `H : D → E`, `U : D → B`, `V : E → B`: "carries `U`-cartesian to `V`-cartesian" types only for `H` | the README's `H` is right | none |
| §6.6.3, `isLeftAdjoint_restriction` | `K = ∅`; `D = Δ[0] ⊔ Δ[0]`; `D = N{y<z₁, y<z₂}`, `δ = {0} → Δ[1]` | `K = ∅`: hypothesis says `D` has a terminal vertex, `Fun(C, D) → Δ[0]` then has the right adjoint "constant at it"; two points: no right Kan extension, `ev₀` an isomorphism; `{y<z₁, y<z₂}`: adjoint at `y` needs an upper bound of `z₁, z₂` | sufficient, not necessary; fails without the limits | none |
| §6.6.5, `exists_trivialFibration_relRightKanExtendedFunctors` | `P` false everywhere; `E = Δ[0]`, `C = K◁`, `C₀ = K` | `C₀ = ∅`: `Fun′` is the functors with `U`-final values, `B` the `G` whose values lift to `U`-final objects (Kerodon, Ex. 7.3.5.6 dually); `K ⊆ K◁`: recovers §3.2.4 | definitions are the intended ones | none |
| §7.1.2 (c) | pushout `Δ[0] ← Δ[0] ⊔ Δ[0] → Δ[0]` in `𝒮` | a circle, not `0`-truncated | closure under limits only | none |
| §7.1.4 | `C = N([2])`, `C₀ = {0}`, `C₁ = {0, 1}` | from `{0}`: `F(0→1)`, `F(0→2)` invertible; from `{0,1}`: `F(1→2)` invertible; restriction: `F(0→1)` invertible | conjunctions agree | none |
| §8.1.3, §8.3.1 | cospan `Δ[0] → X ← Δ[0]`; span `Δ[0] ← ∂Δ[1] → Δ[0]`; constant diagram on `B(ℤ/2)` | limit `Ω(X, x)`, strict pullback `Δ[0]`; colimit a circle, strict pushout `Δ[0]`; colimit `B(ℤ/2)`, limit a point | strict (co)limits excluded | none |
| §9.1.2, §9.1.4 | cospan `Δ[0] → D ← Δ[0]`; cartesian fibration `{x<y<z} → [1]` | limit is the Kan complex of isomorphisms `x ≅ y`; only cartesian section `y → z`, limit `Δ[0] = Tr(1)`, the value at the initial vertex of `Δ[1]ᵒᵖ` | cocartesian condition and the opposite both matter | none |
| §9.2.1 | constant diagram at `Δ[0]` on `Δ[1]`; `Δ[0] ← ∂Δ[1] → Δ[1]` | localization of `Δ[1]` at its edge: `Δ[0]`; pushout has homotopy category the monoid `ℕ` | true | none |
| §10.3.1 (b) | `𝒞 = [1]`, `F` constant at `Δ[0]` | `F⁺(1) = N(𝒞_{/1}) = Δ[1]`, not categorically equivalent to `Δ[0]` | `F⁺` is not a Joyal cofibrant replacement, as the route says | none |
| §11.2.1 | square of three points over a circle | homotopy fiber product `Ω(X, x)`, components `ℤ`; strict pullback a point | not a pullback square of `𝒮` | none |
| §11.2.3 | `N(Set)`: `g : ∅ → {∗}`, `f = id`; poset `{a<c, b<c}` | square is a pullback, `ev₀(u) = g` not invertible so `u` cartesian, not cocartesian; `Hom_{C_{/c}}(b → c, a → c) = ∅` against a point: no pullback functor | handedness pinned; pullbacks needed | none |
| §11.3.1 | equalizer of `id_X`, `id_X` in `𝒮` | `X ×_{X × X} X`, the free loop space, not `X` | true | none |
| §11.5.1 | finite sets | finite limits exist; a countable product of two-point sets would have `2^{ℵ₀}` points | `ℵ₀`-complete, not `ℵ₁`-complete | none |
| §12.1.1, `IsCartesianTransformation` | degenerate edge; coordinates of `Δ[1] ◁ e ≫ γ` | `(0,0) = G(x)`, `(1,0) = F(x)`, `(0,1) = G(y)`, `(1,1) = F(y)`; `SSet.IsPullbackSquare` has cone point `σ(0,0)` over `σ(1,0) → σ(1,1) ← σ(0,1)`: cone point `G(x)` over `F(x) → F(y) ← G(y)`; degenerate edge gives a square with two identities, always a pullback | the Lean predicate is the README's | none |
| §12.2.2, last equivalence | `C = N(Set)`, `K = ∅`, `F̄ = {∗}`, `F̄′ = ∅` | both morphism spaces are points for every `G → {∗}`; `id_{∗}` is not initial in `Set_{/∗}` | false as written | R01 |
| §12.2.3 Check | `C = ∂Δ[1]`, `K = ∅` | a Kan complex, so `ev₁` is a trivial Kan fibration; no initial object, no final object | the converse needs its hypothesis | none |
| §12.4.3, `isColimitDiagram_iff_isCartesianTransformation_spaces` | `K = ∅`; `ℤ/2` on `{a, b}` over the trivial action on a point, in sets and in `𝒮` | `K = ∅`: says an object with a map to the initial object is initial, true in `𝒮`; sets: `{a,b}` has two points, `pt ×_{pt} pt` one, not cartesian although both are colimit diagrams; `𝒮`: fiber of `Δ[0] → B(ℤ/2)` is `ℤ/2`, cartesian | strongly universal in `𝒮`, not in sets | none |
| §12.4.4 | `Δ[1] ⊔_{Δ[0]} Δ[1] ≃ Δ[2]` in `QC`, pulled back along `0 → 2` | pieces `{0}`, `{2}`, `∅`; pushout discrete, pullback of `Δ[2]` is `Δ[1]` | `QC` fails the second cube theorem | none |
| §13.1.1 | `A = Δ[0]`; `A = Δ[1]`, diagonal; `A = J` | every functor to a point qualifies; diagonal sends `0 → 1` to `(0,0) → (1,1)`, not cocartesian for the projection; `({0} → J) ≅ (J, id)` although `{0} → J` lifts no edge `0 → 1` | not full, replete | none |
| §13.1.3 | `A = Δ[1]`, edges `id_{Δ[0]}` and `∅ → Δ[0]` | fibrations `id_{Δ[1]}` and `{1} → Δ[1]` (fibers `∅`, `Δ[0]`) | true | none |
| §13.2.2 | `u : Δ[1] → Δ[0]`, `E = A = Δ[1]` | left adjoint of `X ↦ X × A` is the colimit: localization of `Δ[1]` at its edge, `Δ[0]`, not `Δ[1]` | true | none |
| §13.3.2 | `C = Δ[1]`, `f(1) = Δ[0]`, `f(0) = Δ[1]`, transport picks `0` | with `σ`: `{a<b, a<c} → [1]`, lift at `c` starts at the initial vertex `a`; without: the chain `b<a<c`, lift starts at the final vertex | the opposition is needed | none |

## Supplier citations

One row per supplier section cited in a label, with the labels that cite it. "yes" in the fourth column means that I read the supplier's statement at its head and it states what the label uses; "yes (heading)" means that the section exists there under a heading or label on the subject the README uses it for, and I did not read its full statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2.2, §2.2.1, §6.6.3, §12.3.1, §13.2.1 | AdjointFunctorsAndLocalizations §2.1.2 | yes | yes |  |
| §2.2.1, §6.6.3 | AdjointFunctorsAndLocalizations §2.2.1 | yes | yes |  |
| §1.2.2, §11.2.3, §12.3.1, §13.2.1, §13.2.2 | AdjointFunctorsAndLocalizations §2.2.2 | yes | yes |  |
| §11.2.3, §12.3.1, §13.2.2 | AdjointFunctorsAndLocalizations §2.2.3 | yes | yes |  |
| §13.2.1 | AdjointFunctorsAndLocalizations §2.2.4 | yes | yes |  |
| §2.2.1 | AdjointFunctorsAndLocalizations §3.1.1 | yes | yes |  |
| §2.2.4, §3.1.3, §6.3.2 | AdjointFunctorsAndLocalizations §4.1.2 | yes | yes |  |
| §2.2.4 | AdjointFunctorsAndLocalizations §4.1.4 | yes | yes (heading) |  |
| §2.2.4, §3.1.3, §5.3.3, §6.3.2 | AdjointFunctorsAndLocalizations §4.2.4 | yes | yes |  |
| §8.3.4 | AdjointFunctorsAndLocalizations §4.4.1 | yes | yes |  |
| §11.2.3 | AdjointFunctorsAndLocalizations §5.1.2 | yes | yes |  |
| §11.2.3 | AdjointFunctorsAndLocalizations §5.2.1 | yes | yes |  |
| §1.2.2, §6.6.3, §12.3.1 | AdjointFunctorsAndLocalizations §6.1.1 | yes | yes |  |
| §1.2.2, §6.6.3 | AdjointFunctorsAndLocalizations §6.1.2 | yes | yes |  |
| §5.3.3, §6.3.2 | AdjointFunctorsAndLocalizations §6.1.3 | yes | yes |  |
| §2.2.1, §12.3.1, §13.2.1 | AdjointFunctorsAndLocalizations §6.1.4 | yes | yes |  |
| §5.1.3, §9.2.3 | AdjointFunctorsAndLocalizations §8.1.2 | yes | yes |  |
| §5.1.3, §9.2.3, §10.2.2 | AdjointFunctorsAndLocalizations §8.1.3 | yes | yes |  |
| §9.2.1 | AdjointFunctorsAndLocalizations §8.1.4 | yes | yes |  |
| §9.2.3 | AdjointFunctorsAndLocalizations §8.1.5 | yes | yes (heading) |  |
| §9.2.5 | AdjointFunctorsAndLocalizations §8.2.7 | yes | yes (heading) |  |
| §3.1.3 | AdjointFunctorsAndLocalizations §9.1.2 | yes | yes (heading) |  |
| §8.1.5 | AdjointFunctorsAndLocalizations §9.2.1 | yes | yes (heading) |  |
| §9.2.3 | AdjointFunctorsAndLocalizations §11.1.4 | yes | yes (heading) |  |
| §5.1.3 | AdjointFunctorsAndLocalizations §12.1.1 | yes | yes |  |
| §5.1.3 | AdjointFunctorsAndLocalizations §13.2.4 | yes | yes |  |
| §3.3.1, §5.2.4, §6.3.2 | CartesianFibrations §1.1.1 | yes | yes |  |
| §3.3.1 | CartesianFibrations §1.1.2 | yes | yes |  |
| §3.1.5, §7.3.2, §9.2.3 | CartesianFibrations §1.2.1 | yes | yes (heading) |  |
| §13.1.2 | CartesianFibrations §1.2.4 | yes | yes |  |
| §13.1.1 | CartesianFibrations §1.2.5 | yes | yes |  |
| §3.3.4 | CartesianFibrations §1.2.12 | yes | yes |  |
| §3.1.5, §3.3.5, §5.3.4, §5.3.6, §6.5.4, §7.3.1, §9.2.2, §12.2.1, §13.1.2, §13.3.2 | CartesianFibrations §1.3.1 | yes | yes |  |
| §3.3.5, §11.2.3, §13.2.1 | CartesianFibrations §1.3.3 | yes | yes |  |
| §13.1.2 | CartesianFibrations §1.3.11 | yes | yes |  |
| §12.2.1 | CartesianFibrations §1.3.13 | yes | yes |  |
| §9.2.2 | CartesianFibrations §1.3.18 | yes | yes (heading) |  |
| §3.2.3 | CartesianFibrations §1.4 | yes | yes (heading) |  |
| §3.3.4, §4.3.2, §11.2.3 | CartesianFibrations §2.1.1 | yes | yes |  |
| §8.1.3, §9.1.2, §13.1.2 | CartesianFibrations §2.1.10 | yes | yes |  |
| §1.1.4, §3.1.4, §3.2.5, §7.1.5, §8.1.2 | CartesianFibrations §2.2.6 | yes | yes |  |
| §3.1.5, §3.3.4, §4.3.2, §6.2.3, §7.3.1 | CartesianFibrations §3.1 | yes | yes |  |
| §6.2.3, §6.4.1, §6.4.2, §6.5.1, §7.1.7, §9.2.2, §13.1.3 | CartesianFibrations §3.2 | yes | yes |  |
| §6.2.3 | CartesianFibrations §3.2.11 | yes | no | states the cartesian form for contravariant transport; the fact used is §3.2.15 with §3.2.12 (C02) |
| §9.1.1, §10.1.3 | CartesianFibrations §4.1 | yes | yes |  |
| §6.5.3, §10.2.1, §10.2.3 | CartesianFibrations §4.2.1 | yes | yes (heading) |  |
| §10.2.1, §10.2.3 | CartesianFibrations §4.2.3 | yes | yes (heading) |  |
| §10.2.3 | CartesianFibrations §4.2.4 | yes | yes (heading) |  |
| §10.2.3 | CartesianFibrations §4.2.8 | yes | yes (heading) |  |
| §10.2.3 | CartesianFibrations §4.2.9 | yes | yes (heading) |  |
| §8.1.2, §8.3.1, §9.2.1, §10.1.1 | CartesianFibrations §4.2.11 | yes | yes |  |
| §10.1.1 | CartesianFibrations §4.2.14 | yes | yes (heading) |  |
| §10.1.1 | CartesianFibrations §4.2.16 | yes | yes (heading) |  |
| §10.1.1 | CartesianFibrations §4.2.17 | yes | yes (heading) |  |
| §8.1.2, §10.1.2 | CartesianFibrations §4.2.19 | yes | yes (heading) |  |
| §10.2.2 | CartesianFibrations §4.3.1 | yes | yes (heading) |  |
| §5.3.4, §10.1.3 | CartesianFibrations §4.3.2 | yes | yes (heading) |  |
| §5.3.4 | CartesianFibrations §4.3.9 | yes | yes (heading) |  |
| §10.1.3, §10.2.1, §10.2.2 | CartesianFibrations §4.3.10 | yes | yes (heading) |  |
| §13.1.1 | CartesianFibrations §5.4 | yes | yes |  |
| §5.3.4, §6.5.3 | CartesianFibrations §6.1.1 | yes | yes (heading) |  |
| §5.3.4 | CartesianFibrations §6.1.2 | yes | yes (heading) |  |
| §9.1.2 | CartesianFibrations §6.1.4 | yes | yes |  |
| §9.1.2 | CartesianFibrations §6.1.8 | yes | yes |  |
| §9.2.3 | CartesianFibrations §6.2.6 | yes | yes (heading) |  |
| §8.3.3, §9.2.3 | CartesianFibrations §6.3.1 | yes | yes (heading) |  |
| §8.3.1, §8.3.3 | CartesianFibrations §6.3.2 | yes | yes |  |
| §8.3.1, §8.3.3 | CartesianFibrations §6.3.4 | yes | yes |  |
| §9.2.3, §13.1.1 | CartesianFibrations §6.3.5 | yes | yes |  |
| §6.5.1 | CartesianFibrations §7.4 | yes | yes (heading) |  |
| §11.2.3 | CartesianFibrations §7.4.3 | yes | yes |  |
| §11.2.3 | CartesianFibrations §7.4.4 | yes | yes |  |
| §11.2.3 | CartesianFibrations §7.4.5 | yes | yes |  |
| §8.3.2, §8.3.3 | CartesianFibrations §7.5.8 | yes | yes (heading) |  |
| §4.1.1 | InfinityCategoryFoundations §1.0.10 | yes | yes |  |
| §1.3.2, §5.1.2, §8.1.1, §11.4.1, §12.4.1 | InfinityCategoryFoundations §1.1 | yes | yes |  |
| §3.2.5, §6.6.1, §7.1.1, §7.1.5, §11.2.1, §11.3.1, §12.4.2 | InfinityCategoryFoundations §2.1 | yes | yes |  |
| §11.2.1 | InfinityCategoryFoundations §2.2 | yes | yes |  |
| §12.4.4 | InfinityCategoryFoundations §2.2.18 | yes | yes (heading) |  |
| §12.4.4 | InfinityCategoryFoundations §2.2.19 | yes | yes (heading) |  |
| §2.1.4 | InfinityCategoryFoundations §3.1 | yes | yes (heading) |  |
| §13.1.1 | InfinityCategoryFoundations §5.1 | yes | yes |  |
| §3.2.4, §9.2.3 | InfinityCategoryFoundations §5.2 | yes | yes (heading) |  |
| §5.1.2, §12.4.1 | InfinityCategoryFoundations §5.3 | yes | yes |  |
| §8.1.3, §8.2.1, §10.1.1, §12.4.2 | InfinityCategoryFoundations §5.4 | yes | yes |  |
| §3.2.1 | InfinityCategoryFoundations §5.5 | yes | yes (heading) |  |
| §4.1.2 | InfinityCategoryFoundations §5.5.1 | yes | yes (heading) |  |
| §4.1.4 | InfinityCategoryFoundations §5.5.11 | yes | yes (heading) |  |
| §6.2.1 | InfinityCategoryFoundations §5.5.12 | yes | yes |  |
| §6.2.1 | InfinityCategoryFoundations §5.5.17 | yes | yes |  |
| §4.1.2 | InfinityCategoryFoundations §5.6.2 | yes | yes (heading) |  |
| §1.1.4, §2.2.3, §3.1.4, §3.2.1, §3.2.5, §7.1.5 | InfinityCategoryFoundations §5.6.4 | yes | yes |  |
| §2.1.4, §11.2.3 | InfinityCategoryFoundations §5.6.6 | yes | yes |  |
| §2.2.3, §3.3.1 | InfinityCategoryFoundations §5.6.8 | yes | yes |  |
| §1.2.1, §4.1.2, §11.2.2 | InfinityCategoryFoundations §6.1 | yes | yes |  |
| §3.1.3, §6.4.2, §12.4.1 | InfinityCategoryFoundations §7.1 | yes | yes |  |
| §1.1.1, §1.1.5, §6.2.2, §6.6.5, §13.1.1, §13.2.1 | InfinityCategoryFoundations §7.2 | yes | yes |  |
| §1.1.1, §1.1.4, §2.1.2, §3.1.4, §3.2.1, §6.6.5 | InfinityCategoryFoundations §7.3 | yes | yes |  |
| §8.3.3 | InfinityCategoryFoundations §7.3.3 | yes | yes (heading) |  |
| §5.1.2 | InfinityCategoryFoundations §7.4 | yes | yes |  |
| §6.5.2, §7.1.3, §7.1.5 | InfinityCategoryFoundations §7.6 | yes | yes |  |
| §10.2.3, §10.3.1 | InfinityCategoryFoundations §7.6.1 | yes | yes (heading) |  |
| §11.4.1 | InfinityCategoryFoundations §7.6.3 | yes | yes (heading) |  |
| §1.2.1, §1.3.2, §2.1.2, §10.3.1 | InfinityCategoryFoundations §7.7 | yes | yes (heading) |  |
| §8.3.1, §11.4.1 | InfinityCategoryFoundations §7.7.3 | yes | yes |  |
| §3.3.3 | InfinityCategoryFoundations §8.2 | yes | yes |  |
| §4.2.2, §11.4.1 | InfinityCategoryFoundations §8.2.1 | yes | yes (heading) |  |
| §4.2.2, §10.1.4 | InfinityCategoryFoundations §8.2.2 | yes | yes (heading) |  |
| §4.2.2, §10.1.4 | InfinityCategoryFoundations §8.2.4 | yes | yes (heading) |  |
| §8.3.3 | InfinityCategoryFoundations §8.2.6 | yes | yes (heading) |  |
| §8.3.3, §13.2.1 | InfinityCategoryFoundations §8.2.14 | yes | yes |  |
| §5.1.2, §5.2.1 | InfinityCategoryFoundations §8.2.23 | yes | yes |  |
| §5.2.1, §11.2.2 | InfinityCategoryFoundations §8.2.24 | yes | yes |  |
| §5.2.2 | InfinityCategoryFoundations §8.2.25 | yes | yes |  |
| §5.1.2, §5.2.3, §11.2.2, §11.5.1 | InfinityCategoryFoundations §8.2.31 | yes | yes |  |
| §10.1.3 | InfinityCategoryFoundations §8.3.1 | yes | yes (heading) |  |
| §10.3.1 | InfinityCategoryFoundations §8.3.2 | yes | yes (heading) |  |
| §11.4.1 | InfinityCategoryFoundations §8.3.3 | yes | yes (heading) |  |
| §6.6.5, §10.1.3 | InfinityCategoryFoundations §8.3.4 | yes | yes |  |
| §10.1.3 | InfinityCategoryFoundations §8.3.6 | yes | yes (heading) |  |
| §4.2.2, §11.4.1 | InfinityCategoryFoundations §8.3.7 | yes | yes (heading) |  |
| §7.2.1 | InfinityCategoryFoundations §8.3.10 | yes | yes (heading) |  |
| §7.2.1 | InfinityCategoryFoundations §8.3.11 | yes | yes (heading) |  |
| §7.2.1 | InfinityCategoryFoundations §8.3.12 | yes | yes (heading) |  |
| §7.2.1 | InfinityCategoryFoundations §8.3.13 | yes | yes (heading) |  |
| §5.1.1, §5.2.2, §5.3.1 | InfinityCategoryFoundations §9.3.1 | yes | yes |  |
| §5.1.1, §5.1.2 | InfinityCategoryFoundations §9.3.2 | yes | yes |  |
| §5.1.1 | InfinityCategoryFoundations §9.3.3 | yes | yes |  |
| §5.2.1, §5.3.1 | InfinityCategoryFoundations §9.3.4 | yes | yes |  |
| §5.1.1 | InfinityCategoryFoundations §9.3.5 | yes | yes |  |
| §5.1.1, §5.1.2, §5.3.5 | InfinityCategoryFoundations §9.3.6 | yes | yes |  |
| §5.1.1, §5.1.2, §5.3.5 | InfinityCategoryFoundations §9.5.5 | yes | yes |  |
| §5.2.1, §5.3.1 | InfinityCategoryFoundations §9.6 | yes | yes |  |
| §1.1.1, §1.1.5, §3.1.1, §6.6.2, §13.1.1 | InfinityCategoryFoundations §10.1 | yes | yes |  |
| §3.2.3, §8.1.1, §11.1.1 | InfinityCategoryFoundations §10.1.1 | yes | yes (heading) |  |
| §2.1.2, §3.1.1 | InfinityCategoryFoundations §10.1.5 | yes | yes (heading) |  |
| §6.6.1 | InfinityCategoryFoundations §10.1.8 | yes | yes (heading) |  |
| §6.6.1 | InfinityCategoryFoundations §10.1.9 | yes | yes (heading) |  |
| §3.2.5 | InfinityCategoryFoundations §10.1.11 | yes | yes (heading) |  |
| §1.1.2 | InfinityCategoryFoundations §10.2.1 | yes | yes |  |
| §5.2.1 | InfinityCategoryFoundations §10.2.2 | yes | yes |  |
| §5.2.1 | InfinityCategoryFoundations §10.2.4 | yes | yes |  |
| §1.1.2, §4.2.1, §6.5.1, §8.1.2, §11.2.3, §12.2.1 | InfinityCategoryFoundations §10.3.1 | yes | yes |  |
| §4.2.1, §8.3.3 | InfinityCategoryFoundations §10.3.2 | yes | yes (heading) |  |
| §1.2.1, §5.2.2, §6.1.2 | InfinityCategoryFoundations §10.3.3 | yes | yes |  |
| §1.1.2, §6.1.1 | InfinityCategoryFoundations §10.3.6 | yes | yes |  |
| §1.1.2, §1.2.1, §5.3.1, §6.1.1, §6.2.2, §6.5.1, §8.1.2, §11.2.3, §12.2.1, §12.2.3, §13.1.1, §13.2.1 | InfinityCategoryFoundations §10.3.9 | yes | yes |  |
| §6.3.3 | InfinityCategoryFoundations §10.3.10 | yes | yes |  |
| §11.2.2 | InfinityCategoryFoundations §10.3.11 | yes | yes |  |
| §1.3.1 | InfinityCategoryFoundations §10.4.1 | yes | yes (heading) |  |
| §3.1.4 | InfinityCategoryFoundations §10.4.2 | yes | yes (heading) |  |
| §3.2.5, §7.1.5 | InfinityCategoryFoundations §10.4.3 | yes | yes |  |
| §1.1.1, §1.3.1 | InfinityCategoryFoundations §10.4.6 | yes | yes (heading) |  |
| §11.1.1 | InfinityCategoryFoundations §10.4.7 | yes | yes (heading) |  |
| §1.1.1, §3.1.2, §6.6.2 | InfinityCategoryFoundations §10.4.8 | yes | yes (heading) |  |
| §9.2.3 | InfinityCategoryFoundations §10.4.10 | yes | yes (heading) |  |
| §1.3.2 | InfinityCategoryFoundations §10.5.2 | yes | yes (heading) |  |
| §1.3.2, §11.1.1 | InfinityCategoryFoundations §10.5.6 | yes | yes (heading) |  |
| §1.3.2 | InfinityCategoryFoundations §10.5.7 | yes | yes (heading) |  |
| §1.3.5 | InfinityCategoryFoundations §10.5.8 | yes | yes (heading) |  |
| §1.1.6 | InfinityCategoryFoundations §11.2.1 | yes | yes (heading) |  |
| §1.1.6 | InfinityCategoryFoundations §11.2.3 | yes | yes (heading) |  |
| §8.1.1 | InfinityCategoryFoundations §11.2.5 | yes | yes (heading) |  |
| §1.1.6 | InfinityCategoryFoundations §11.2.7 | yes | yes (heading) |  |
| §1.1.6, §2.1.4 | InfinityCategoryFoundations §11.2.8 | yes | yes (heading) |  |
| §2.1.4 | InfinityCategoryFoundations §11.2.10 | yes | yes (heading) |  |
| §2.1.4 | InfinityCategoryFoundations §11.2.16 | yes | yes (heading) |  |
| §1.1.2, §2.2.1, §9.2.3 | InfinityCategoryFoundations §11.3.1 | yes | yes |  |
| §1.1.2, §2.1.4 | InfinityCategoryFoundations §11.3.6 | yes | yes |  |
| §3.2.4 | InfinityCategoryFoundations §11.3.8 | yes | yes (heading) |  |
| §1.1.3, §2.2.4 | InfinityCategoryFoundations §11.3.9 | yes | yes (heading) |  |
| §5.1.1, §5.3.4 | InfinityCategoryFoundations §11.3.14 | yes | yes |  |
| §5.3.3, §8.3.5 | InfinityCategoryFoundations §11.3.15 | yes | yes (heading) |  |
| §2.1.4 | InfinityCategoryFoundations §11.3.16 | yes | yes (heading) |  |
| §1.3.4 | InfinityCategoryFoundations §11.3.20 | yes | yes (heading) |  |
| §2.1.4 | InfinityCategoryFoundations §11.3.21 | yes | yes (heading) |  |
| §12.3.3 | InfinityCategoryFoundations §11.3.25 | yes | yes (heading) |  |
| §1.1.1, §2.1.3, §2.1.5, §3.1.1, §6.1.1, §6.1.2, §13.1.3 | InfinityCategoryFoundations §12.1 | yes | yes |  |
| §3.1.3, §13.1.3 | InfinityCategoryFoundations §12.3.1 | yes | yes |  |
| §11.4.1 | InfinityCategoryFoundations §13.3.7 | yes | yes (heading) |  |
| §1.3.3, §8.3.2, §8.3.3, §11.5.1 | InfinityCategoryFoundations §14.1 | yes | yes (heading) |  |
| §1.3.3, §8.1.1, §8.1.3, §8.3.2, §8.3.3 | InfinityCategoryFoundations §14.2 | yes | yes |  |
| §1.3.4, §8.1.5 | InfinityCategoryFoundations §14.3 | yes | yes (heading) |  |
| §8.1.3 | InfinityCategoryFoundations §14.4 | yes | yes |  |
| §10.2.3, §10.3.1 | ModelCategoryTheory, Part KanQuillen §1.2.1 | yes | yes |  |
| §10.2.3 | ModelCategoryTheory, Part KanQuillen §1.2.2 | yes | yes |  |
| §12.4.1 | ModelCategoryTheory, Part KanQuillen §2.3.1 | yes | yes |  |
| §12.4.1 | ModelCategoryTheory, Part KanQuillen §2.3.3 | yes | yes |  |
| §10.3.1 | ModelCategoryTheory, Part ModelCategories §3.1.1 | yes | yes |  |
| §10.3.1 | ModelCategoryTheory, Part ModelCategories §3.1.4 | yes | yes |  |
| §10.2.3, §10.3.1 | ModelCategoryTheory, Part ModelCategories §6.1.2 | yes | yes |  |
| §10.2.3, §10.3.1 | ModelCategoryTheory, Part ModelCategories §6.1.4 | yes | yes |  |
| §8.1.3, §8.3.1, §9.1.2, §9.2.1, §13.4.2 | Straightening §3.0.1 | yes | yes |  |
| §1.3.2, §9.1.2 | Straightening §3.1.1 | yes | yes |  |
| §1.3.2, §9.1.2, §9.2.3, §10.1.4, §11.1.1 | Straightening §3.1.2 | yes | yes |  |
| §1.3.2, §8.1.1, §8.3.4 | Straightening §3.1.4 | yes | yes (heading) |  |
| §1.3.3, §8.1.1, §9.1.1, §9.1.2, §9.2.5, §12.3.4 | Straightening §3.1.6 | yes | yes |  |
| §8.2.2, §9.1.2, §9.2.1, §13.3.1 | Straightening §4.1.1 | yes | yes |  |
| §8.1.2, §8.1.3 | Straightening §4.1.5 | yes | yes |  |
| §8.1.2, §9.1.2 | Straightening §4.2.1 | yes | yes |  |
| §9.2.1, §10.1.2, §12.4.4 | Straightening §4.2.4 | yes | yes |  |
| §9.1.1 | Straightening §4.2.6 | yes | yes |  |
| §9.1.1 | Straightening §4.2.7 | yes | yes |  |
| §9.1.1, §9.2.3 | Straightening §4.3.8 | yes | yes |  |
| §9.1.2, §13.3.1 | Straightening §4.3.11 | yes | yes |  |
| §8.1.2, §8.1.4, §8.2.2 | Straightening §4.3.12 | yes | yes (heading) |  |
| §9.1.1, §9.2.3 | Straightening §4.3.13 | yes | yes |  |
| §8.1.5 | Straightening §5.7.1 | yes | yes (heading) |  |
| §9.1.1 | Straightening §5.7.5 | yes | yes |  |
| §8.1.5, §8.3.5 | Straightening §5.7.9 | yes | yes (heading) |  |
| §9.1.1 | Straightening §5.8.1 | yes | yes |  |
| §12.3.3, §12.4.4 | Straightening §5.8.3 | yes | yes (heading) |  |
| §13.1.2, §13.1.3 | Straightening §6.2.2 | yes | yes |  |
| §13.1.1 | Straightening §6.4.4 | yes | yes |  |
| §13.1.1, §13.1.2, §13.2.1 | Straightening §6.4.6 | yes | yes |  |
| §13.1.1 | Straightening §6.5.1 | yes | yes |  |
| §13.1.1, §13.1.2 | Straightening §6.5.2 | yes | yes |  |
| §13.1.2, §13.1.3 | Straightening §6.5.3 | yes | yes |  |
| §13.1.1 | Straightening §6.5.5 | yes | yes |  |
| §13.1.2 | Straightening §6.5.6 | yes | yes |  |
| §13.2.1 | Straightening §6.7.1 | yes | yes |  |
| §13.1.1, §13.1.3 | Straightening §6.7.2 | yes | yes |  |
| §13.1.3, §13.2.1 | Straightening §6.7.3 | yes | yes |  |
| §13.1.1 | Straightening §6.7.4 | yes | yes |  |
| §13.1.1, §13.3.1, §13.3.2 | Straightening §6.8.1 | yes | yes |  |
| §13.3.1 | Straightening §6.8.4 | yes | yes (heading) |  |
| §13.3.1, §13.3.2, §13.4.1 | Straightening §6.9.3 | yes | yes |  |
| §13.3.1, §13.4.1 | Straightening §6.9.4 | yes | yes |  |
| §13.3.2 | Straightening §6.9.6 | yes | yes (heading) |  |
| §9.1.4, §13.3.2, §13.4.2 | Straightening §7.2.6 | yes | yes |  |
| §9.1.4, §13.3.2, §13.4.2 | Straightening §7.2.7 | yes | yes |  |
| §9.1.4, §13.3.2, §13.4.2 | Straightening §7.2.8 | yes | yes |  |
| §9.1.4, §13.3.2 | Straightening §7.3.1 | yes | yes |  |
| §9.1.4, §13.3.2 | Straightening §7.3.3 | yes | yes |  |
| §13.3.2 | Straightening §7.3.5 | yes | yes (heading) |  |

## Verified sound

- Elaboration: `sorry` the only warning (13 theorems, 10 definitions with real bodies).
- Padding probe on all 13 theorems: none closes.
- Kerodon: 578 of 578 (kind, number, tag) triples match the PDF text; 107 source statements read beside the README (100 Kerodon, 7 Cisinski–Nguyen); 17 of 17 HTT printed pages right.
- Library names: 86 of 88 resolve by `#check` at the pins (the other two: C01, N01); the definitions relied on were opened: `SSet.IsFinal` (`TauCeti/AlgebraicTopology/Quasicategory/Final.lean`: weak contractibility of every `SSet.comma f y`, no hypothesis on the target), `SSet.HasLimitsOfSize` (`…/Quasicategory/HasLimits.lean`: limits of all diagrams from `uliftFunctor.obj K`, `K : SSet.{w}`; no quasicategory hypothesis), `SSet.IsPullbackSquare` (`…/Quasicategory/Stable.lean`: cone point `σ(0, 0)`), `SSet.CategoricalFibration` (`…/Quasicategory/CategoricalFibration.lean`: inner fibration lifting equivalences with prescribed source), `SSet.comma` (`…/SimplicialSet/Comma.lean`), `SSet.coslice.restrictionMap` and its dual (`…/SimplicialSet/Coslice.lean`), `SSet.spaces`, `SSet.catInfty` (simplicial nerves of `SpacesΔ`, `CatInftyΔ`).
- Supplier sections: 235 of 235 cited sections exist at the suppliers' heads; 140 read in full, 94 by heading, 1 misdirected (C02); the 6 sections missing from the contracts exist (C03).
- Checks and Examples: those with a computable instance were recomputed while reading all thirteen layers; the table carries the ones of the sampled sections and the headlines. None is false, and each separates the stated notion from a named wrong one.
- Downstream use: left Kan extension is left adjoint to restriction (§6.6.3; consumer: the planned Part YonedaEmbedding), 4 clauses: `δ : K → C` a diagram into an ∞-category → Conventions; `D` admits `K_{/C}`-indexed colimits → §1.2.1; the adjoint → AdjointFunctorsAndLocalizations §2.1.2, Mathlib `CategoryTheory.Bicategory.IsLeftAdjoint` through its §2.2.1; values are left Kan extensions → §6.1.1, §6.6.2. In Lean: `isLeftAdjoint_restriction` (right form) elaborates with instances `[Quasicategory C] [Quasicategory D]` only.
- Downstream use: `𝒮` and `QC` admit small limits and colimits with their fibrational descriptions (§8.1.3, §8.3.1, §9.1.2, §9.2.1; consumer: the planned Part AccessibleAndPresentable), 4 clauses: `𝒮`, `QC` → InfinityCategoryFoundations §1.1, Straightening §3.1.1; transport representation → Straightening §4.2.1, §4.3.12; sections and cocartesian sections → Tau Ceti `SSet.ihomOver`, `SSet.coCartesianSections`; localization → Tau Ceti `SSet.IsLocalization`. In Lean: the four existence statements elaborate for `SSet.spaces`, `SSet.catInfty`, with the transfer through Straightening §3.0.1, which I read.
- Downstream use: `Fun(A, 𝒬) ≃ coCart(𝒜)` (§13.1.3; the goal of Cisinski–Nguyen, Thm 8.16), 4 clauses: `𝒬` and `q_univ` → Straightening §6.2.2; `coCart(𝒜)` → §13.1.1 on Straightening §6.4.6; `Φ_A` → §13.1.2; equivalence → Straightening §6.7.2, InfinityCategoryFoundations §12.3.1. Not statable at the pins (no `𝒬`), as the module docstring says.

## Not verifiable

- Nothing was unreadable: all four texts of the manifest were open.
- Not done: I did not follow Kerodon's proofs behind the routes marked "(Kerodon's)" outside the sampled sections, and I read 94 of the supplier sections by heading only (table above).
- The claim of §8.3.2 about the proof of Kerodon's Cor. 7.4.3.8 (question above).
- Automatic checks set aside as false positives: none.

## Source issues

- **Error** in Kerodon at Cor. 7.2.2.14 (tag 039B), printed page 1513: the source says a lifting problem into a cartesian fibration has a relative limit solution when the indexing ∞-category has a final object; it should be an initial object, as its proof through a left cofinal inclusion uses; affects a stated result.
- **Misprint** in Kerodon at Prop. 7.3.3.21 (2) (tag 02ZG), printed page 1543: the source says the functor called G carries cartesian morphisms of one fibration to those of the other; it should be the horizontal functor H, by the types and the proof; affects a stated result.
- **Misprint** in Kerodon at Cor. 7.6.1.25 (tag 03EU), printed page 1689: the source says a functor preserving products and colimits indexed by the summands preserves limits indexed by the coproduct; it should be limits indexed by the summands; affects a stated result.
- **Misprint** in Kerodon at Cor. 7.6.5.14 (tag 03HY), printed page 1728: the source says a sequentially complete ∞-category with limits indexed by each term admits colimits indexed by the colimit of the sequence; it should be limits; affects a stated result.
- **Misprint** in Kerodon at Ex. 7.1.4.16 (tag 06TH), printed page 1452: the source says the forgetful functor from the slice over a discrete object preserves colimits indexed by a connected simplicial set; it should be limits; affects nothing.
- **Misprint** in Kerodon at Rem. 7.4.5.4 (tag 05S3), printed page 1626: the source says the colimit in the ∞-category of ∞-categories of a diagram of Kan complexes can be regarded as a limit in spaces; it should be a colimit; affects nothing.
- **Misprint** in Kerodon at Prop. 7.1.8.2 (tag 05QG), printed page 1480: the source says the evaluation functor at a vertex of B has source the functors out of K; it should be the functors out of B; affects nothing.

## For the human reviewers

- **Scope.** Most of the README's 44 sections correspond to one subsection of Kerodon chapter 7 each, in an order the *Needs:* lines force; seventeen section headings (3.1–3.3, 5.2, 6.3, 6.5, 6.6 among them) are that chapter's subsection titles.
- **Scope.** Another open pull request carries LimitsAndKanExtensions, on the same subject with HTT-based foundations (its README, Scope and ownership); this README's Scope claims the results stated in common. Which family merges is undecided.
- **Scope.** Theorem A and the relative Kan extension fibration (§5.3.1, §6.6.5) coincide mathematically with EnhancedDerivedSheaves §E0.4 and §E3.1 on main; the README keeps them as declared variants and consumes neither.
- **Licence.** Kerodon, the source of 578 of about 607 locators, is an online text of its author, read from the author's site (PDF of 25 June 2026); it is not a refereed publication. HTT (2009) is cited beside it at about 22 places.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0ee5df2c62d5de0a78537bfd49044ff164063945", "job": "REV-PKG-LimitsColimitsAndKanExtensions", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->

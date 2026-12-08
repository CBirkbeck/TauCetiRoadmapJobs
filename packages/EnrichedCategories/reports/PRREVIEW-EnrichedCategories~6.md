# Review of EnrichedCategories (pull request #4664 at 8c3d300)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 33 lines changed since `99b674b`. The previous review had no finding; its small correction (the universe of `V` in the two stated headline theorems) and its two format notes are applied correctly, the mathematics of the changed passages is sound, and the changes introduce no new problem. There is one format note, not blocking. Kelly's book, including the newly cited Thm 4.85, still could not be read and is left to the human reviewers.

## N01 — The first two clauses of §4.2.2 carry no locator, and the Kelly reference entry now understates how it is cited

In §4.2.2 (line 251) the comparison maps `K ⊙ F X ⟶ F (K ⊙ X)` and the reconstruction of a `V`-functor from them are now marked "Standard". HTT, §A.3.1 (the discussion before Rem. A.3.1.9) constructs the comparison maps and would serve as a locator for the first clause. In the References (line 539) the Kelly entry lists Thm 4.85 and then says "Cited by section and equation number"; "section, equation and theorem number" would match.

## Previous findings

The previous report (of `99b674b`) had no finding (no R01). Its other remarks:

- C01 — repaired: "`theorem hasColimits_enrichedCat (V : Type v) [Category.{u} V] …  HasColimits (EnrichedCat.{u, v, u} V)`", and the same for `isLocallyPresentable_enrichedCat`; both elaborate.
- N01 — applied: Scope now says "For `V` sets, the weighted colimit of §5.1.1 is the coend `W ∗_A X` that ModelCategoryTheory, Part ReedyCategories §2.1.1 defines for ordinary categories".
- N02 — applied: the Muro entry reads "§2 with (2.5) and Prop. 2.6, §5"; the Summary reads "a `V`-functor between small `V`-categories"; §1.3.1 cites "Kelly, §1.2" for `V`-fully faithful, as the docstring does.
- Question on the locator of §4.2.2 — answered by the author: the cotensor clause now cites "Kelly, Thm 4.85"; the other two clauses are marked standard (N01).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `hasColimits_enrichedCat` (§7.2.1) | `V` terminal; `V = Type u`; `V = [0, ∞]` with objects and morphisms in `Type` | `Type u`, cocomplete; `Cat.{u,u}`, cocomplete; `[0,∞]`: `v = u = 0` is now an instance, `a + inf S = inf (a + S)`, `a + ∞ = ∞` | true; README generality equals the signature | none |
| `isLocallyPresentable_enrichedCat` (§7.2.2) | `V` terminal; `V = [0, ∞]` | `Type u` locally presentable; in `[0,∞]` every `ℵ₁`-directed set has a greatest element, so `V` is locally `ℵ₁`-presentable and the hypothesis is met | true; conclusion `IsLocallyPresentable.{u,u,max (u+1) v}` | none |
| One-tactic probe on both | `first \| infer_instance \| rfl \| simp` on a copy | both fail (`simp` made no progress); Mathlib has no colimit instance on `EnrichedCat` | not padding | none |
| §4.2.2, cotensor clause | `G` with ordinary left adjoint `L`, `G` preserving cotensors | `Hom(K, C(X, G Y)) ≅ Hom(X, G(K ⋔ Y)) ≅ Hom(L X, K ⋔ Y) ≅ Hom(K, D(L X, Y))`; Yoneda in `V` | true; locator Kelly Thm 4.85 unread | N01 |
| Summary headline 3 against §6.2.1 | `C` empty | `[C, D]` terminal, `u_!` constant at the initial object; both now say `u` between small `V`-categories | agree | none |
| Scope sentence on `W ∗_A X` | `V` sets, `W : Jᵒᵖ ⥤ Set`, `F : J ⥤ C`; representable weight | `C(W ∗ F, X) ≅ Nat(W, C(F −, X))`, the coend of `W(a) · F(a)`; `J(−, j) ∗ F ≅ F j` against Reedy's `A_a ∗_A X = X(a)`; same variance | true | none |

The rows for the untouched statements stand as in the previous review, of `99b674b`.

- Source locators checked against the text: 0 new (the changed locators, Kelly §1.2 and Thm 4.85, are in an unread text; the Muro entry was only shortened, and no target cites Muro §3).
- Library declarations opened at the pin: Mathlib `EnrichedCat` (`Mathlib/CategoryTheory/Enriched/EnrichedCat.lean`, universes `w v u`), `IsLocallyPresentable` (`Mathlib/CategoryTheory/Presentable/LocallyPresentable.lean`).
- Cross-roadmap citations resolved: 2 (ModelCategoryTheory, Part ReedyCategories §2.1.1, at the base of this pull request: it defines `W ∗_A X` for `W : Aᵒᵖ ⥤ Type`, `X : A ⥤ M`, as the sentence says; Part AccessibleLimits §5.2.2, on main, unchanged).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 49 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings (all theorems) and no error; no `set_option`, no admitted data. `#check @name` on the two changed theorems: `V : Type u_1`, `Category.{u_2, u_1} V`, all instance arguments present.
- Changes outside the folder: none against the pull request's base.
- Pull request text: title and description read against this head; nothing contradicted, and the Scope pointer to Part ReedyCategories adds no supplier ("Its only supplier in this series is Part AccessibleLimits" still holds).

Overlap check: read EnrichedHomotopyTheory, MonoidalModelCategories, BousfieldLocalization (consumers; they plan none of this), SimplicialCategories and ModelCategories of the older open series (announced as superseded), GeneralizedCohomology and AccessibleLimits on main, and Part ReedyCategories; ReedyCategories owns the set-weighted colimit `W ∗_A X` of ordinary categories (§2.1.1), this roadmap the `V`-enriched weighted limits and colimits, and the Scope section now says so; GeneralizedCohomology owns only the simplicial tensors of its own models, cited through Tau Ceti in §8.1.5; nothing else shared.

Source independence: changed passages only; 4 changed passages (§1.3.1, §4.2.2, the Scope sentence, the Summary bullet) compared with 2 sources (Muro, HTT), none shared; largest share Kelly, 26 of 31 locator groups in the layers; contents not compared with Kelly, whose text and table of contents could not be read; the diff adds, removes and reorders no layer.

Research link: Layer 7 (bifibration over sets, pushouts along free functors, local presentability) is what Muro 2015 and Lurie's HTT §A.3.2 use for the Dwyer–Kan model structure on enriched categories, with Kelly–Lack 2001; Layers 1–6 are Kelly's enriched category theory. Rests on the README's references and on Muro §2, §5 and HTT §A.3.2 as read.

## Not verifiable

- Kelly, all cited sections and equations, including the newly cited Thm 4.85 (§4.2.2) and §1.2 for `V`-fully faithful functors (§1.3.1): the reprint is on the journal's site, which the project's source service does not read.
- Kelly–Lack, Thm 4.5: same site.
- Hovey, Defs 4.1.6, 4.1.12, 4.1.13: no legal copy found.
- Dwyer–Kan, §7: paywalled, recorded as uncertified.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kelly, *Basic Concepts of Enriched Category Theory*, carries 26 of 31 locator groups; its text and contents could not be read, so wording and arrangement were not compared with it, and the new locator Thm 4.85 was not checked.
- **Licence.** The Kelly reprint and the Kelly–Lack article are on the journal's own site, `tac.mta.ca`, which the source service does not classify; whether it counts as a publisher open archive is yours to decide.
- **Scope.** §7.1.1 depends on Tau Ceti's `CategoryTheory.EnrichedCat.category`, which is on the library's main branch and not at this repository's pin; whether to move the pin before merging is a maintainers' decision.

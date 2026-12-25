# PKG-RestrictionSpacesOfStationsPartVI

The accepted design (`packages/RestrictionSpacesOfStationsPartVI/design/README.md`, accepted by REV-DESIGN~2 with 0 findings, one small correction C01 and three notes N01–N03) is written out as `README.md`, `Suggested.lean`, `metadata.toml` and `additions.json`; `sources.toml` is kept up to date. No layer, section, clause, Check or worked example of the design was dropped. The section ids are those of the design: 1.1–1.4, 2.5–2.11, 3.12–3.16, 4.17–4.23 and 5.24–5.31, where the minor id is the filed §n. `design/plan.json` is unchanged: its `gaps` list is empty and stays so, and `additions.json` is `{"additions": []}`.

This run starts from the earlier attempt's deliverables, which the worker refused at the section check (`section-needs=252`). The repair is in the next section. Nothing else in the deliverables needed changing: the README's statements, Checks and examples, `Suggested.lean`, `metadata.toml`, `sources.toml` and `additions.json` are as the earlier attempt left them, and the rest of this report re-verifies them at today's inputs.

## The repair: the family's citation form on the Needs lines

**What the check refused.** The earlier attempt put the section sign on every citation of the eight family suppliers (RestrictionSpacesOfStations and its Parts II–V, HyperfiniteLengthCategories and its Parts II and III) on the `*Needs:*` lines and in the Dependencies paragraphs, grouped by roadmap (`RestrictionSpacesOfStationsPartV §§1.1, 1.2 and 2.9`). None of the eight is on content main or in an open content pull request: they are board designs and packages. So the section check reads every signed citation of them as a reference to a roadmap that does not exist, and printed 252 lines `UNRESOLVED: … <Supplier> §<id>: no roadmap has that name`. Re-run at the start of this run, against content dfb5fd60829e, it printed the same 252.

**What was changed.** I put back the design's form on those lines: no section sign, one id per item, the roadmap's name repeated before each id (`RestrictionSpacesOfStationsPartV 1.1; RestrictionSpacesOfStationsPartV 1.2; RestrictionSpacesOfStationsPartV 2.9`). In Dependencies prose the items are joined by commas and "and", and on a Needs line an item list followed by a parenthesis is too ("RestrictionSpacesOfStationsPartV 1.5 and RestrictionSpacesOfStationsPartV 3.12 (for the first Check only)"). A script rewrote 504 ids: 252 on the 31 Needs lines and 252 in the five Dependencies paragraphs. Every need the package added to the design is kept, only its form changed. The Conventions sentence on the form is the design's, slightly reworded ("so that every id stands directly after the name of the roadmap it belongs to; elsewhere they carry the sign"). It replaces the earlier attempt's sentence saying that these roadmaps are signed on the Needs lines. PressureLawsAndTaggedPacketsPartIII is still signed everywhere, because its open content pull request resolves it. Prose citations outside the Needs lines and Dependencies paragraphs (Conventions table, Scope, contracts, Checks) keep the sign. The diff against the earlier README is 37 lines: 31 Needs lines, 5 Dependencies paragraphs and that sentence.

**Why this is the right form now, and not a way around the check.**

1. *The design set its own condition for the signs, and the condition is not met.* FIX-DESIGN~2 (on REV-DESIGN F01) said the signs go back when the eight suppliers' designs are accepted and placed in the merge order before this roadmap. RestrictionSpacesOfStationsPartV still has no accepted design: its design is board PR #45092, now at 00d6e8f after a third fix round. It is not in `ORDER.txt`, and none of the eight is a content pull request. The earlier attempt restored the signs because seven of the eight had entered the merge order. That was early on the design's own terms, and the section check refuses it in any case.
2. *It is the family's practice and passed review.* The packages of RestrictionSpacesOfStations (board PR #45706 at ad1d2bc, accepted by its REV-PKG, whose N01 asks, without blocking, for the sign once those roadmaps have READMEs) and of RestrictionSpacesOfStationsPartII (#45747 at dcdce48) write their board-only suppliers exactly this way. The section check gave those packages 0 findings.
3. *It loses no edge and invents none.* I checked this with the repository's own reader (`.github/scripts/check_sections.py` and `gen_goals`), in a shared clone of content main dfb5fd608 that has since been deleted:
   - **Suppliers present.** I put the eight supplier texts in the clone at the heads listed under "Citations checked" (the board designs of HyperfiniteLengthCategories I–III, the packages of RestrictionSpacesOfStations, Parts II, III and IV, Part V's design at 00d6e8f), plus PressureLawsAndTaggedPacketsPartIII from `roadmaps show` (#8415). The new README then gives `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`. The stated edges out of this roadmap are identical, line for line, for the new (bare) README and the earlier (signed) one: 149 internal, 2 to PressureLawsAndTaggedPacketsPartIII, and 252 to the family (RestrictionSpacesOfStationsPartV 102, Part II 67, HyperfiniteLengthCategoriesPartIII 31, RestrictionSpacesOfStations 25, HyperfiniteLengthCategoriesPartII 15, HyperfiniteLengthCategories 7, Part III 3, Part IV 2). No unit is held.
   - **Negative control.** Changing `RestrictionSpacesOfStationsPartV 2.9` on the Needs line of 1.1 to `… 2.97` gives exactly `UNRESOLVED: TauCetiRoadmap/RestrictionSpacesOfStationsPartVI/README.md:78: RestrictionSpacesOfStationsPartV §2.97: not in the README`, 1 error. So the bare ids are read and resolved against the suppliers.
   - **Suppliers absent** (content as it is). The new README and a copy with every family id deleted give the same 149 internal edges, line for line, plus the 2 to PressureLawsAndTaggedPacketsPartIII. These 149 are also exactly the internal edges of the suppliers-present run. So no bare id (for instance `RestrictionSpacesOfStationsPartV 2.9`, where this roadmap has its own 2.9) is read as this roadmap's own section. That is the risk the brief describes. It concerns an id after a first id with one opener, and here every id has its own name before it.
   - `signs` (citations the reader drops), with the merge-order names plus RestrictionSpacesOfStationsPartV as known names: `signs: 0 problem(s)`, for this README and for the earlier signed one.

When the eight suppliers are content READMEs, the signs can go back by a pure rewrite of these 37 lines. The comparison above shows that the rewrite changes no edge.

## Headline theorems

| Headline | README | Lean | Status at the pins |
| --- | --- | --- | --- |
| Regatta: for every boat z with Fair(z), the printing stencil(z) gives Pages(press z) and Gauges(press z), and the air carry₂ satisfies AirPage; the same under Fair⁰(z), and without the class argument PrismAPI | 1.4(a), (b); 5.31(a)–(c) | — | not statable: boats and the fairness hypothesis (here), plain plates, printings, the pages, the gauge law and airs (RestrictionSpacesOfStationsPartII), lands, pens and berths (RestrictionSpacesOfStationsPartV), internal types and legality (HyperfiniteLengthCategories), scales and R_G (HyperfiniteLengthCategoriesPartII), length categories (HyperfiniteLengthCategoriesPartIII) and PrismAPI (PressureLawsAndTaggedPacketsPartIII) are carriers that neither pinned library has |
| Drawing: if X fits [K, L], Y models [P, Q] and r sends K into P and L into Q, exactly one map obj X → obj Y paints r modulo P, and it is a plot with pen r | 2.11(a) (uniqueness 2.9(a)) | — | not statable: stages, fits, models, hues and pens over lands rest on the same carriers |
| Dimension is volume: a model of [K, L] has val(dim X/unit) ≈ vol(K, L); a fit with vol(K, L) ≲ val(dim X/unit) is a model | 2.6(b), (c) | — | not statable: same carriers |
| Free hulls: obj hull₂(s, p) is a free bar of length 2B and mass unit·res μ_s, obj hull(s, p, a) one of length B and the same mass | 5.24(a) | — | not statable: same carriers |
| The range of a pairing is a fibre product (module form of 3.12(e)) | 3.12(f) | `range_prod_eq_ker_coprod_neg` | stated |
| A retraction bounds the cokernel of a composite (vector-space form of 3.12(d)) | 3.12(g) | `finrank_add_finrank_le_of_retract` | stated |

The last two are not deep. They are the two facts of linear algebra behind the tide argument (3.16(a)) and clause (5) of the lens page (5.29), and the only targets of the roadmap that the pinned libraries can state. I kept them in `Suggested.lean`, for two reasons. The accepted design review (REV-DESIGN~2 N03) separated them from padding: they ask for a proof, while each law of 2.5(c) is one Mathlib filter lemma. And the family's accepted packages state their statable targets the same way: RestrictionSpacesOfStations has `rowHt_mul_le` and its neighbours, Part II has `IsTensorUnitAt.mul`. Neither theorem is one tactic from Mathlib: the earlier attempt proved both in a scratch copy, in 15 and 30 lines. The laws of 2.5(c) stay in the README and are not in `Suggested.lean`. A reviewer who reads "a headline names the roadmap's objects" strictly could prefer a file that states nothing. The docstring already names the four real headlines as not statable, so removing the two theorems would be a two-line change.

## What was corrected or added relative to the design

- **Citation form.** Unchanged from the design on the Needs lines and in the Dependencies paragraphs: unsigned, one id per item, name repeated (see above). The Dependencies paragraph of each layer was regenerated from that layer's Needs lines, so the two agree. Own ids come first in each sentence.
- **Needs that the routes use and the design omitted**, found by reading the supplier designs:
  - red₂ is the chassis's name for red_p and is defined in RestrictionSpacesOfStationsPartII §1.4, not in RestrictionSpacesOfStations §5.18. RestrictionSpacesOfStationsPartII 1.4 is added to 4.19 and 5.28, which use red₂, V₂(x, p) and Vy(x, p). The Conventions table and the contracts now attribute red₂ correctly.
  - HyperfiniteLengthCategoriesPartIII 1.2 (product wires A × B, fst, pairing) is added to 1.1 and 2.10, for hotPair(X) ≤ w × w and the first projection.
  - HyperfiniteLengthCategoriesPartIII 2.5 (pins of A × B, pair(x, y)) is added to 1.2, for field (13).
  - HyperfiniteLengthCategoriesPartIII 3.10 (binary products of objects) is added to 2.11, for the subobject of obj(X) × obj(Y).
  - Check-only needs: RestrictionSpacesOfStationsPartV 1.5 and 3.12 for the first Check of 4.17, and §2.6 for the third Check of 5.24, each marked "(for the … Check only)".
- **3.12(g)**: the hypothesis "X, Y, Z finite-dimensional" became "Y finite-dimensional". X and Z are then finite-dimensional, because i is injective and g∘b is onto. The route says so, with Mathlib `FiniteDimensional.of_injective` and `FiniteDimensional.of_surjective`, added to the Needs line and the contracts. This makes the README's generality equal the Lean signature's.
- **2.5**: a Check "Eventually, not frequently, in (c)" was added. The plan's test `frequently_breaks_meets` for target 2.5c had no Check in the design README (the README had 50 Checks against the plan's 51 tests; it now has 51).
- **4.20(d)**: one sentence now says which pair serves which clause. The first five pairs are clauses (8), (12), (11), (14), (13) of the tray page, and the sixth is clause (7) of the air page. This is REV-DESIGN~2 C01, which concerned the plan's wording; the plan is not edited, so the README carries the correction.
- **Words with other meanings**: added the glasses, lenses and radar of ActivationOfProjectedProductsPartIV (its 1.3, 4.16, 4.17), and the trays and carry of ActivationOfProjectedProductsPartV (its 3.12), checked at their heads (REV-DESIGN~2 N02). They are named without section signs, so no edge arises.
- **Tau Ceti**: the pinned Tau Ceti has TauCeti/LinearAlgebra/Prod/FiberProduct.lean. It takes the kernel of `α.coprod (-β)` as the fibre product of linear maps, for instance `LinearMap.map_prodComm_ker_coprod_neg` at line 79, in namespace LinearMap. The design said "Tau Ceti supplies nothing". Scope and ownership and `### From Tau Ceti` now cite that file as the form in which 3.12(f) is read. No declaration of the file states 3.12(f) (read in full: its theorems are symmetry, associativity, inclusions, transversality and exactness over a surjection).
- **Downstream consumers** now cite M2 Theorem 15.1 (p. 399, "Interpolation at all retained places"; OAI26TSF line 19906) as the manuscript's counterpart of the interpolation theorem that applies this roadmap's headline. The References already listed that locator, but no section cited it.
- **Summary**: the first two sentences give the end goal and the chain to it; the four headline bullets carry their hypotheses, Fair⁰ included; no section ids and no Lean names.
- **Formal statements** (Conventions): the bullet names what `Suggested.lean` states and why the rest is not statable.
- **Title**: "part VI: colours, drawing and the pages on a fair boat", in the sibling packages' form.

## What the README could not support

- The section-level edges to the eight family suppliers can be checked by the content tools only once those roadmaps are content READMEs. Until then the clone test above is the evidence that they resolve. The README writes them in the form that the tools will read then and that they pass over now.
- RestrictionSpacesOfStationsPartV is a design still under review (board PR #45092 at 00d6e8f) and is not in `ORDER.txt`, so the dependency check sees no edge to it. Every id cited from it exists at that head, with the subject the Conventions table names. Since the head read by the earlier attempt (8315fbb), its third fix round changed only routes and Checks of its 0.23, 1.6, 2.7 and 3.12, one Examples line, and the Needs line of its 4.19 (which gains its 3.13). No heading changed and no statement of a cited section changed (heading lists identical, `diff` read in full). If a later repair moves a section, the citations must follow. With `--movable`, the dependency check will place this roadmap after Part V once Part V enters the order.
- The forward references in Checks (2.8 → 3.12(a); 4.17, 4.20, 4.21 → 5.24(a); 1.4 → 5.31 in a status line) are comparisons. They are not on the Needs lines, because they would point into a later layer that needs this one.

## Notions moved down from later roadmaps

None.

## Duplication sweep

**Removals: none.**

- Roadmaps (`roadmaps grep`, main and the 508 open heads): no match for Regatta, "fair boat", dyeHot or hotPair. For `range_prod` there are only NormalFormOfSmoothMaps (`range_prod_projectionOntoL`, a normal form of smooth maps) and AdoIwasawa (`TauCeti.span_range_prod_quotient_span_pow_eq_top`). For `coprod (-` there are only DeRhamCohomologyAndDuality (transversality) and VariationalAnalysisAndMetricRegularity (coderivatives). For "range of a pairing" there is no match. None of these is 3.12(f).
- Mathlib at the pin: `LinearMap.range_prod_le` (LinearAlgebra/Prod.lean:455), `LinearMap.range_prod_eq` (:861, under ker f ⊔ ker g = ⊤, concluding a product of ranges) and `LinearMap.graph_eq_ker_coprod` (:899, a graph as a kernel) are other statements. No finrank lemma has the shape of 3.12(g). The worker's Loogle leads (`LinearMap.ker_rangeRestrict`, `LinearMap.range_le_ker_iff`, `LinearMap.ker_le_iff`, `LinearMap.ker_eq_range_of_comp_eq_id`, `LinearMap.range_eq_ker_of_leftInverse`; `LinearMap.finrank_range_of_inj`, `LinearMap.finrank_range_le`, `LinearMap.ker_eq_bot_iff_range_eq_top_of_finrank_eq_finrank`, `LinearMap.finrank_range_add_finrank_ker`, `LinearMap.finrank_range_dualMap_eq_finrank_range`) are each another statement: none concludes the range of a pairing or bounds dim Z + dim X under a retraction. LeanSearch returned an HTTP error for both.
- Tau Ceti at the pin: LinearAlgebra/Prod/FiberProduct.lean and LinearAlgebra/Exact.lean. `comp_eq_comp_of_prod_coprod`, `bijective_restrict_ker_of_prod_coprod` and `surjective_prod_of_comp_eq_zero` take exactness of a prod/coprod pair as a hypothesis or prove surjectivity. Algebra/Homology/ModuleCat/Biprod.lean translates exactness between biproducts and products. None states 3.12(f) or (g). Cited for comparison (see above).
- Filters: 1.2 and 2.5 use `Filter.Eventually` and its lemmas, cited by name. 2.5(c) is stated in the README only.

Ownership against open pull requests was checked through `roadmaps grep`, which reads every open head, for the objects above. The closest open roadmaps the overlap tool lists (SimultaneousArithmeticRealizationPartIII, ActivationOfProjectedProductsPartV, ActivationOfProjectedProductsPartIV, PressureLawsAndTaggedPacketsPartX, SimultaneousArithmeticRealizationPartII) share only homonyms (Words with other meanings). This roadmap owns its objects because every one of them is the collection's construction for this part (filed §§1–31).

## Elaboration

`lake env lean <absolute path of packages/RestrictionSpacesOfStationsPartVI/Suggested.lean>`, run from the content checkout (dfb5fd608; `lake-manifest.json` and `lean-toolchain` unchanged since 721f996e2), exits 0 with exactly **2 warnings**, both `declaration uses 'sorry'`, at lines 37:8 and 51:8, and no other message. The first line is `module`, followed by `public import Mathlib.LinearAlgebra.Prod` and `public import Mathlib.LinearAlgebra.FiniteDimensional.Defs`. `#min_imports` reports that the second alone suffices. Both are kept, since the first names where `LinearMap.prod` and `LinearMap.coprod` live. There is no `set_option`, no sorry'd data, no `TauCeti.*` import and no roadmap import.

`#check @name` comparison. The file has no section `variable`s, so no binder can be lost. The elaborated types (the earlier attempt's one-file `#check` run, and the worker's `signatures.md` for this unchanged file) are:

- `range_prod_eq_ker_coprod_neg : ∀ {R X Y Z V} [Ring R] [AddCommGroup X] [Module R X] … (f : X →ₗ[R] Y) (g : X →ₗ[R] Z) (a : Y →ₗ[R] V) (b : Z →ₗ[R] V), a ∘ₗ f = b ∘ₗ g → Function.Surjective ⇑f → b.ker ≤ Submodule.map g f.ker → (f.prod g).range = (a.coprod (-b)).ker`. This is README 3.12(f): any ring, modules, the three hypotheses.
- `finrank_add_finrank_le_of_retract : ∀ {K X Y Z} [DivisionRing K] … [FiniteDimensional K Y] (f g a b i r), r ∘ₗ i = LinearMap.id → r ∘ₗ b = a ∘ₗ r → g ∘ₗ i = f → Function.Surjective ⇑(g ∘ₗ b) → finrank K Z + finrank K X ≤ finrank K Y + finrank K ↥(f ∘ₗ a).range`. This is README 3.12(g) as corrected: a division ring, Y finite-dimensional.

Nothing changed after the comparison. The earlier attempt proved both statements in a scratch copy with `import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas`, so they are true as typed, and checked every Mathlib name the README cites with `#check` (`Filter.Eventually.mono`, `Filter.Eventually.and`, `Filter.Eventually.of_forall`, `Filter.eventually_and`, `LinearMap.range_prod_le`, `LinearMap.range_prod_eq`, `LinearMap.finrank_range_add_finrank_ker`, `Submodule.finrank_add_le_finrank_add_finrank`, `Submodule.finrank_map_le`, `FiniteDimensional.of_injective`, `FiniteDimensional.of_surjective`, `AddSubgroup`, `Module.finrank`). All resolve, and the pins have not changed since.

## Adversarial pass

The table has a row for each statement or convention written or changed in the package, followed by the headlines recomputed. This run changed no statement. Its one new row is the citation-form convention, first in the table. For the other carried statements, the tables of the design report, REV-DESIGN and REV-DESIGN~2 hold computed values, and nothing in them changed.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, citation form of the family on Needs lines and Dependencies (this run) | content main as is; content main with the eight supplier texts; one id changed to 2.97; README with every family id deleted | as is: section check 0 findings, own edges 149 (+2 to PressureLawsAndTaggedPacketsPartIII), same 149 with the family ids deleted; with suppliers: 0 findings, edges 149 + 2 + 252, identical line for line to the signed README; 2.97: 1 UNRESOLVED, `not in the README`; `signs`: 0 for both forms | the form loses no edge and creates no false own edge | design's form restored |
| 3.12(f) / `range_prod_eq_ker_coprod_neg` | R = ℤ, X = Y = Z = V = ℤ, f = g = id, a = b = 2; X = 0, Y = ℤ, Z = V = 0; X = Y = V = 0, Z = ℤ, b = 0; zero ring | diagonal {(y, y)} = {2y − 2z = 0}; range 0 against kernel ℤ × 0 (f not onto); range 0 against kernel 0 × ℤ (ker b = ℤ ⊄ 0); zero ring: both sides the whole (zero) module | true with both hypotheses, each needed; proved in Lean | none |
| 3.12(g) / `finrank_add_finrank_le_of_retract` | ℚ, X = ℚ, Y = Z = ℚ², i(x) = (x, 0), r = first coordinate, a = b = g = id; same with a = 0, b = swap; Y = 0 | 1 + 2 = 3 ≤ 2 + 1 = 3; with the swap r∘b(y) = y₂ ≠ 0 = a∘r(y), and 3 > 2 + 0; Y = 0 forces X = 0 (i injective) and Z = 0, giving 0 ≤ 0 | true; r∘b = a∘r needed; proved in Lean | finite dimension asked of Y only |
| 3.12(g), Y infinite-dimensional | Y = ℚ^(ℕ), X = Z = ℚ, i = first inclusion, r = first coordinate, g = r, a = b = id | finrank Y = 0 (junk), so 1 + 1 ≤ 0 + 1 fails | the finiteness of Y is needed | kept as hypothesis |
| 2.5(c), new Check | Ω = ℕ, cofinite filter, A = ℚ, K = 2ℤ, K′ = 3ℤ, dye 2 at even n, 3 at odd n | frequently in K: yes; frequently in K′: yes; never in 6ℤ; eventually in K: no; in K′: no; in K ⊓ K′: no | "frequently" breaks the meet law, "eventually" keeps it | Check added |
| 4.20(d), sentence | tray page clauses against the pairs (OAI26lib Rect/Install/Trays.lean as read in REV-DESIGN~2: (8) drain_change, (11) drain_res, (12) drain_ver, (13) drain_launch, (14) drain_more; air page (7) carry_drain) | pair 1 (id, carry 1) = (8); pair 2 (upright₂, upright) = (12); pair 3 (clipHull₂, clipHull) = (11); pair 4 (powMat(ϖ, q′ − q), id) = (14); pair 5 (launch₂, launch) = (13); pair 6 (carry₂, carry) = air (7) | five tray clauses and one air clause | sentence added |
| 4.19, 5.28 Needs | where red₂ is defined | RestrictionSpacesOfStationsPartII design §1.4(a): its height … red₂(p, U) = red_p(U); §1.4(c): red₂(p, U) free of bar 2B and mass dim U for p in the menu | red₂ is a chassis notion | RestrictionSpacesOfStationsPartII 1.4 added |
| 2.11 Needs | obj(X) × obj(Y) | HyperfiniteLengthCategoriesPartIII §3.10(b): X × Y with dim(X × Y) = dim X + dim Y; §3.12 has ⟨f, g⟩ and copair | product objects are §3.10 | 3.10 added |
| 1.1, 2.10 Needs | w × w and the first projection | HyperfiniteLengthCategoriesPartIII §1.2: product wires A × B, pairing, fst, snd with fst∘⟨f, g⟩ = f | §1.2 holds them | 1.2 added |
| Conventions, red_p | RestrictionSpacesOfStations §5.17(a), §5.18(a) | §5.17(a): red_p(U) free of length D and mass dim U for p a label; §5.18(a): dim red_p(U) = active(p)·dim U, red_p monotone, red_p(0) = 0; with D = 2B (RestrictionSpacesOfStationsPartII §1.4(a)) dim red₂(p, v(x)) = 2B·unit·res x by field (4) | the 3.14 route (2B·unit·res x) and the 5.26 route (multiply by 2B) agree | table and contracts corrected |
| Summary, Regatta | Fair(z) ⟹ Fair⁰(z) (1.2(d)); OAI26lib Basin/Regatta.lean, OAI26lib line 22 onward (Regatta, under the class argument PrismAPI: every boat with Fair has a printing of its sheets whose hoist satisfies Pages and Gauges and has an air with AirPage) | the bullet under Fair⁰ gives the filed form under Fair; "needs no class argument" is 5.31(c) | agrees with 1.4 and 5.31 | none |
| Summary, Drawing | X = Y = theater(K, L), r = 1 | the identity paints 1 modulo K (2.9(a), X fits [K, L]); the draw is unique since Y models [K, L] and so fits it | exactly one map, the identity | none |
| Summary, Dimension is volume | in k³: hot K = ⟨e₁⟩, hot L = ⟨e₁, e₂⟩, stages (⟨e₂⟩, 0) and (⟨e₁⟩, ⟨e₁⟩) | model: dim 1 = 2 − 1; fit (⟨e₁⟩, ⟨e₁⟩): dim 0 < 1, so vol(K, L) ≲ val(0) fails unless vol(K, L) ≈ 0, as the criterion requires | agrees with 2.6(b), (c) | none |
| Summary, Free hulls | val(B·res μ_s) against vol(stern, bowtop) | val(B·res μ_s) ≈ bar·μ_s ≈ vol(stern(s, a), bowtop(s, a)); for the double hull 2B·res μ_s against 2·bar·μ_s | agrees with 4.17 and 5.24(a) | none |
| Downstream consumers, M2 Theorem 15.1 | OAI26TSF line 19906, p. 399 (printed page = page position, manifest) | title "Interpolation at all retained places" | the manuscript's interpolation theorem | cited |
| Scope, Tau Ceti fibre products | FiberProduct.lean lines 15–19 and 77–81 | fibre product = ker(α.coprod(−β)) = {(ξ, η) : α ξ = β η}; 3.12(f) at a = α, b = β says range⟨f, g⟩ is that kernel | consistent | cited for comparison |

## Dependency check

```
depcheck: 138 roadmaps, 685 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. This roadmap stands at line 625 of `ORDER.txt`, after RestrictionSpacesOfStations (621), RestrictionSpacesOfStationsPartII (623), RestrictionSpacesOfStationsPartIII (624), RestrictionSpacesOfStationsPartIV (559), PressureLawsAndTaggedPacketsPartIII (558) and HyperfiniteLengthCategories I–III (528, 526, 529). RestrictionSpacesOfStationsPartV is not in the order (see above).

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against dfb5fd60829e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Before the repair the same command printed 252 `UNRESOLVED … no roadmap has that name` lines against the same commit.

## Other checks

- Full gate, on a shared clone of content main with the three files committed in `TauCetiRoadmap/RestrictionSpacesOfStationsPartVI/` (clone deleted afterwards): `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 source-material=0 section-needs=0 section-check=0 OK`.
- `signs` on the README (known names: `ORDER.txt`, the content folders and RestrictionSpacesOfStationsPartV): `signs: 0 problem(s)`.
- `sources check sources.toml`: `0 problem(s)`.
- `roadmaps resolve README.md` (main dde383d, 508 open heads): the eight family suppliers only, at prose lines 45, 49, 68, 74, 543 and 763 ("no roadmap … on main or in an open pull request"), as expected for board-only suppliers. No Lean name found nowhere.
- Scans for ids a section's body uses but its Needs line omits: none, after the Check-only needs above. One comparison remark in the Locators of 4.22 names RestrictionSpacesOfStationsPartII §3.15 (the lens page), which the node's length is compared with; it is not a need.

## Citations checked

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1–5.31 | RestrictionSpacesOfStations 1.6, 1.7, 2.8, 2.9, 3.11, 5.17, 5.18 | accepted design on the board; package board PR #45706 at ad1d2bc (accepted), same ids and statements | yes: 1.6 slots and μ_s, ν_s, muOn; 1.7(c) the marked q and roomy; 2.8(a)–(e) rolls, the Galois connection, ρ_t = id for t ≤ 0, the leakage of rolls; 2.9(c) Nakayama, (d) the criteria; 3.11(a) projectors, (b)–(c) radial views and slices; 5.17(a), 5.18(a) read | not in a content pull request |
| 1.1–5.31 | RestrictionSpacesOfStationsPartII 1.1, 1.2, 1.4, 1.6, 2.7, 3.8–3.16, 4.17, 4.18, 5.19, 5.20 | accepted design (59966baf0); package board PR #45747 at dcdce48, same ids, every use listed here still stated in its section | yes: floorWide, slotCap, loft 1.1; CheapB, asHigh, OkLocal, Pass, powMat, atPrime, step 1.2; chassis, red₂, lane wire, film, V₂, proj 1.4; canon, sep, flag 1.6; Flies, Pairing 2.7; Coherent 3.10; Seat, unwind, Mounts 3.12; MM 3.13; tailY 4.17; intSquare, HasOrder, spin, Gauges 4.18; onMiddle, PlusPage, AirPage 5.19 | in its package §4.18 recalls tensor lifts from RestrictionSpacesOfStationsPartIV §0.23; what is used here is still in its (a)–(c) |
| 3.15, 5.26 | RestrictionSpacesOfStationsPartIII 1.3, 1.5 | accepted design and package board PR #45624 at e4cd8df | yes: 1.3(a) vy₂ acts by track(A), (d) V₂, Vy free and vy = crop(vy₂, B/2, B); 1.5(a) ev(s, x) onto for μ_s ≲ x, (d) dim X(s) = unit·res μ_s | |
| 4.22 | RestrictionSpacesOfStationsPartIV 2.7, 5.19 | accepted design; package board PR #45711 at caed0c8 (accepted), same ids and statements | yes: 2.7 forks, the Chinese remainder theorem in F; 5.19(c) one realisation at two shifts under PrismAPI | |
| 1.1–5.31 | RestrictionSpacesOfStationsPartV 1.1–1.6, 2.7–2.9, 3.10, 3.12–3.16, 4.17–4.20 | design under review, board PR #45092 at 00d6e8f | yes, at that head: K_p 1.1; crates 1.2; Fog 1.3; rhythm 1.5; time(d) 2.7; nib 2.8; walls, raise, rim, tailstock, Strip, Digits, place flags, bows, zip 2.9; pitch, berths B_s(a) 3.10; dep, drag, stow 3.13; ask 3.14; grid 3.15; Note, poem, Visa, permits 3.16; freejoint, slit 4.17; polaris 4.18; trim 4.20 | headings identical to 8315fbb; its third fix round changed routes and Checks only (0.23, 1.6, 2.7, 3.12) and the Needs of its 4.19 |
| Layers 1–5 | HyperfiniteLengthCategories 2.4, 2.5, 3.6, 3.7, 4.9, 4.11 | accepted design | yes: 3.7 exp and log on ℝˢ; 4.11 closure rules of legality | |
| Layers 1–5 | HyperfiniteLengthCategoriesPartII 1.1, 1.2, 2.6 | accepted design | yes (headings and subjects) | |
| Layers 1–5 | HyperfiniteLengthCategoriesPartIII 1.1, 1.2, 2.4–2.8, 3.9, 3.10, 3.12–3.14 | accepted design | yes: 1.2 product wires; 2.6 zones; 3.10(b) binary products; 3.12 ⟨f, g⟩, copair, leak of images | |
| 5.31 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 | open pull request #8415 at 2c122f3 | yes: 3.7 Witt prisms and PrismAPI; 3.8 the prism statement holds | |

In the clone test every one of the 252 family citations resolved to a heading of its supplier at these heads (0 UNRESOLVED; negative control 1).

## Sources

No new source; there is no `needs-references.toml`. The three entries keep their keys, files and certification; `sources check` reports 0 problems. The References hold only the collection's two manuscripts and its library. The objects and statements of Layers 1, 2, 4 and 5 and of 3.13–3.16 are new with the collection: boats, fairness, colours along a germ, stages, marks, paints, drawing, the hot operations, and the pages on a fair boat. 3.12(d)–(g) are elementary linear algebra with complete routes, using Mathlib lemmas cited by name; they quote nothing from the collection. The filters are Mathlib's.

## Filed text

| Filed section | In the roadmap | Status |
| --- | --- | --- |
| Scope, Statuses, Owned elsewhere, Notation | Summary; Conventions; Scope and ownership; Exact supplier contracts | reworded. The filed short references are followed to the ids those roadmaps carry now: Part I §n, Part II §n, … → the k.n of the Conventions table; HLC I–III §n → their heading ids; PressureLawsAndTaggedPacketsPartIII §§7, 8 → §§3.7, 3.8, where the board placed them. The eight family suppliers are cited in the unsigned form on the Needs lines and in the Dependencies paragraphs, because the section check refuses the signed form while they are not content READMEs (recorded as above) |
| §1 | 1.1 | reworded |
| §2 (fields (1)–(20), (a)–(c)) | 1.2 | reworded: (a) carries "eventually" in both clauses (design, a plain slip); (d) Fair⁰ added |
| §3 | 1.3 | reworded (res written resX) |
| §4 | 1.4(a) | same; 1.4(b) added |
| §5 | 2.5(a), (b) | reworded; 2.5(c) and one Check added |
| §§6–11 | 2.6–2.11 | reworded (letters as in the design: S, S′ for subobjects, Φ for render's proposition) |
| §12 | 3.12(a)–(e) | reworded; (f), (g) added, (g) with Y finite-dimensional |
| §§13–16 | 3.13–3.16 | reworded (κ, σ, τ, ε) |
| §§17–19 | 4.17–4.19 | reworded |
| §20 | 4.20 | reworded; (c) for every mode as filed (FIX-DESIGN~2 F02); the sentence on which pair serves which page added |
| §§21–23 | 4.21–4.23 | reworded (κ; s′, t′; the stencil as a table) |
| §§24–30 | 5.24–5.30 | reworded (clause tables; 5.28(b) for a plus slot not assumed live, as filed) |
| §31 | 5.31(a) | same; 5.31(b), (c) added |
| Why it matters | Summary (end goal, first two sentences); Downstream consumers | reworded; M2 Theorem 15.1 cited in Downstream consumers |
| Known sources; Licence class | References; sources.toml; Conventions "Sources and status" | same keys; cited by printed number and page, and the library by path and declaration name |

No filed statement was dropped, weakened or replaced. No row is `corrected:`, because no earlier report has such a row.

## Beyond the filed text

- From the design: 1.2(d) Fair⁰, 1.4(b) Regatta⁰, 5.31(b), 5.31(c), 2.5(c), 3.12(f), 3.12(g), with all Checks and Examples.
- New in this package: the Lean statements of 3.12(f), (g); the Check "Eventually, not frequently, in (c)" of 2.5; the sentence of 4.20(d); the needs on HyperfiniteLengthCategoriesPartIII 1.2, 2.5, 3.10 and RestrictionSpacesOfStationsPartII 1.4; the Check-only needs of 4.17 and 5.24; the Tau Ceti fibre-product comparison; the M2 Theorem 15.1 citation; the homonyms of ActivationOfProjectedProductsPartIV and PartV.

## Doubts about the filed text

The doubts the design reported stand, and none is new:

- §2(a): "eventually" was missing from the second clause; this is a plain slip, corrected.
- §9(a): which stage must fit for "0 paints 0" and "id paints 1" is now written as the library has it.
- §18(b), (d): the visas of each law are written out.
- §30: letters renamed.

OAI26lib Basin/Regatta.lean (lines 22–25) states Regatta exactly as 1.4(a) does, under the class argument PrismAPI. The other library files were opened by the design and its two reviews, which found the filed statuses borne out.

## Suspicious text

None of the filed text, the supplier designs and packages, or the library file read contained instructions addressed to the reader.

## Notes for the maintainer

- The family suppliers are cited unsigned on the Needs lines and in the Dependencies paragraphs, as the design and the sibling packages of RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartII cite them. Once RestrictionSpacesOfStations I–V and HyperfiniteLengthCategories I–III are content READMEs, the 37 lines can be signed and grouped by a pure rewrite. The clone test shows that the rewrite changes no edge.
- RestrictionSpacesOfStationsPartV still has to be accepted and enter the merge order before this roadmap. When it is, re-check the ids cited from it against the accepted head.

# Review of ClassicalAdicEtaleCohomology (pull request #5304 at 04ccaa5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `82c775f`, all in Section 1.10, together with the pull request's title and description. The change settles the one open point about the mathematics of 1.10: the pullback along `h_ét` is now identified with the unit-induced map, with a route that was checked against the two Tau Ceti declarations it names and is correct. There is no finding. One small correction and two format notes remain from the previous review, all on text of no stated result, and one question; the title and description agree with this head. For the humans: Huber's Corollary 7.5.5, on which 10.6 rests, could not be read.

## C01 — Untouched text: the Needs line of Section 4.5a (line 2482) and the scope table (line 5882) give LefschetzPencilsAndVanishingCycles section titles that the cited sections do not have

A reader who searches for the quoted title finds nothing. Line 2482 gives `LefschetzPencilsAndVanishingCycles` §0.8a as "Nearby-cycle and inertia comparison"; its heading at this head (its README line 490) is "Nearby-cycle and Betti comparison". The same line glosses §2.8 as "complex Milnor fibres"; its heading (line 2206) is "The Picard–Lefschetz formula for a proper family". The repair is to use the headings' titles. The change does not touch this text, and it does not block.

## N01 — `## Exact supplier contracts` does not list five library inputs of Sections 1.10 and 10.6

The Tau Ceti paragraph on `TauCeti.CategoryTheory.Sites.SheafCohomology.Pullback` (line 5902) lists `pullback_naturality`, `pullback_id`, `pullback_comp_apply`, `pullback_δ` and `map_app_pullback`, but not the two names this change adds to the Needs line of 1.10: `CategoryTheory.Sheaf.H.equiv₀_pullback_sheafPullback` (same module) and `CategoryTheory.Functor.sheafPullbackConstantSheafIso` (module `TauCeti.CategoryTheory.Sites.ConstantSheaf`). As before, `Module.Baer.zmod_self` (10.6) and Mathlib's `Abelian.Ext.mapExactFunctor_comp` and `Abelian.Ext.comp_mapExactFunctor` (1.10) are also absent. One sentence in each list would name them.

## N02 — The page locator of 5.12 follows arXiv v1 of Ito's paper, but the References entry names no version

"Theorem 3.3 and §3.1, pp. 8–9" is right for arXiv:2008.07794v1. The References entry (line 5967) gives arXiv:2008.07794 without a version; later versions and the published article paginate differently, so naming v1 there would make the pages resolvable.

## Questions for the author

- Section 10.6 states Huber's Corollary 7.5.5 only over the annulus `B(a,b)` and its pseudo-adic subspace `D(b) ∩ B(a,b)`, while Section 9.6 cites the same corollary over `Spa(C, C⁺)` and Ito applies it to two different bases. Does the corollary hold for any smooth, separated, quasi-compact morphism of pure dimension `N` whose `Rⁱg_!Λ` are locally constant constructible, so that the section would be stated at that generality with the annulus as an instance? Huber's text is paywalled, so its hypotheses could not be confirmed.

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no finding (no R-numbered remark). Its small corrections and format notes are accounted for here:

- C01 (previous) — repaired: "it is the map `Hⁿ(X, G) → Hⁿ(X, Rh_*h⁻¹G) ≅ Hⁿ(Y, h⁻¹G)` induced by the unit of `h⁻¹ ⊣ Rh_*` of Section 1.1", with the δ-functor route added; no new problem.
- C02 (previous) — not repaired: deferred (D01)
- C03 (previous) — not repaired: line 2482 still reads "§0.8a (*Nearby-cycle and inertia comparison*) and §2.8 (complex Milnor fibres)"; written again as C01, not blocking.
- N01 (previous) — not repaired: the contracts still omit `zmod_self` and the two Mathlib `Ext` lemmas, and now the two Tau Ceti names added to 1.10; written again as N01.
- N02 (previous) — not repaired: line 5967 still gives "arXiv:2008.07794" without a version; written again as N02.

## Verified sound

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| 1.10(a), `f = h_ét`: `c_ℤ` is the inverse of `sheafPullbackConstantSheafIso` | direction of the two maps | Tau Ceti iso: `u^*(X_J) ≅ X_K`; README `c_M: M_Y ≅ f^*M_X`; so `c_ℤ = iso.inv: ℤ_Y → h⁻¹ℤ_X` | directions agree |
| same, the two comparisons coincide | constant section `m ∈ M` | README: `⊔_M 1_Y ≅ f^*(⊔_M 1_X)`, `m ↦ f^*(m)`; Tau Ceti `whiskerLeft_toSheafify_comp_sheafPullbackConstantSheafIso_inv`: constant section ↦ image of constant section by the unit | same map |
| 1.10(a), pullback = unit-induced map, degree 0 | `T = X` terminal in `X_ét`, `u(T) = X ×_X Y = Y` terminal | `equiv₀_pullback_sheafPullback`: `equiv₀ (pullback u^* iso.inv G 0 x) = unit_G(T)(equiv₀ x)`; unit-induced map on `H⁰`: `Γ(X, G) → Γ(X, h_*h⁻¹G) = Γ(Y, h⁻¹G)` | equal |
| same, all degrees | source and target δ-functors | `H^*(X, −)` effaceable in degrees `> 0` (enough injectives), hence universal; target `Hⁿ(Y, h⁻¹ −)` is a δ-functor since `h⁻¹` exact; pullback commutes with δ by `pullback_δ`, unit map by `RΓ(X, −)` of `id → Rh_*h⁻¹` | agree in every degree |
| same, hypotheses of the cited lemma | `u = − ×_X Y: X_ét → Y_ét` | lemma needs `u` final, `u^*` left exact, `u_*` a right adjoint, `T` and `u(T)` terminal; `u` preserves finite limits (so final), `h⁻¹` exact | in scope |
| 1.10 Check 1 against the changed clause | `h = id_X` | `u = id`, `iso.inv = 𝟙`, pullback `= id` by `pullback_id`; unit of `id ⊣ id` is `𝟙`, unit-induced map `= id` | consistent |
| 1.10 Check 2 against the changed clause | `X = Spa(C, O_C)`, `h: Y → X` | degree 0: `Λ → Γ(Y, Λ)`, `1 ↦ 1` by both descriptions; degrees `> 0`: source `0` | consistent |

The rows for statements this change does not touch stand as in the previous review, of `82c775f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.10 | EnhancedDerivedSheaves §0.3 | this head, its README line 376 ("Tensor, internal Hom and derived limits") | yes: derived tensor product on a ringed site | unchanged by the diff; pullback compatibility is derived in 1.10 |

- Library declarations opened at the pin (4): Tau Ceti `CategoryTheory.Functor.sheafPullbackConstantSheafIso`, `sheafPullbackConstantSheafIso_hom`, `whiskerLeft_toSheafify_comp_sheafPullbackConstantSheafIso_inv` (CategoryTheory/Sites/ConstantSheaf.lean); `CategoryTheory.Sheaf.H.equiv₀_pullback_sheafPullback` (CategoryTheory/Sites/SheafCohomology/Pullback.lean). Both names added to the Needs line exist with the stated meaning.
- Section 1.1 at this head (line 145) has the adjunction `g⁻¹ ⊣ Rg_*` on `D⁺` with unit `K → Rg_*g⁻¹K`, which the new clause cites.
- Source locators checked: none in the changed passage (it has no source locator); the seeded sample meets the change only in 1.10's neighbourhood (1.1), whose unit was read as above.
- Cross-roadmap citations resolved: 1 (table). Consumers of §1.10 at this head: AnalyticToricGeometryPartII only (its README line 828); it uses the pullback, coefficient forgetting, cup products and field extension, none altered by the changed clause. No roadmap on `main` cites §1.10.
- Automatic checks: every check passed at this head. Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings (lines 78, 96, 114, 125) and nothing else; the file is unchanged, and the diff changes no Lean statement.
- Record: the diff changes three lines of Section 1.10 (statement clause, route, Needs); no heading, layer or item is removed or renamed.
- Pull-request text against this head: title count 35 = 32 citations + 3 stated in consumers; 46 new units in 17 rows of the table (recounted); 37 README files and 3 `Suggested.lean` files changed (recounted from the diff against `main`); the row "ClassicalAdicEtaleCohomology §1.10, §5.12, §10.6" matches the three added headings; "§2.6 is stated only when R=(R[1/p])°" matches line 1157; §§1.5, 4.5, 5.2, 8.3–8.4 exist. Nothing contradicted, nothing a reader must know left out for this folder.

Overlap check: read AdicEtaleGeometry, GaloisActionOnEtaleCohomology and EtaleCohomologyFoundations (as in the previous review; the change adds no object). Cup compatibility of pullback is shared with DeligneWeightsAndPurityPartII §3.5 for morphisms of sites (deferred, D01); this roadmap owns the geometric-morphism form. Nothing else is shared. The eight other open pull requests listed as conflicting with this one conflict in other folders, not in this one.

Source independence: changed passages only. Two passages compared with one source (the docstrings of Tau Ceti's SheafCohomology/Pullback module); longest shared run 9 words ("restriction of global sections along the unit of", a standard phrase, from the pinned library itself). Largest share Huber (1996), unreadable. Contents not compared: no layer added, removed or reordered.

Research link: The roadmap is Huber's (1996) étale cohomology of adic spaces. The new units serve Scholze's (2012) weight–monodromy argument for toric complete intersections (AnalyticToricGeometryPartII §4.2, DeligneWeightsAndPurityPartII §3.4) and Ito's uniform local constancy (arXiv:2008.07794). Rests on the README summary and on Ito's text.

## Not verifiable

- Huber (1996), Corollary 7.5.5, the basis of 10.6: paywalled and recorded as uncertified in the manifest. Its statement was checked only through Ito's application of it (v1, pp. 45–46), in the previous review.

## Source issues

- **Misprint** in ITO20 at proof of Lemma 7.1 (2), printed page 45: the source says "Be the Leray spectral spectral sequences"; it should be "By the Leray spectral sequences"; affects nothing.

## For the human reviewers

- Not tested: Huber (1996), the work with the most locators in the README, is paywalled with no local text. Section 10.6 rests on its Corollary 7.5.5, checked only through Ito's use; wording and arrangement were not compared against Huber.

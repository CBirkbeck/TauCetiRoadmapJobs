# Review of ClassicalAdicEtaleCohomology (pull request #5304 at 82c775f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 54 changed lines since `88b1f7a`. The folder is byte-for-byte what the previous review read, so the three added sections (1.10, 5.12, 10.6) and the four added list lines were checked again at this head: against Tau Ceti's sheaf-cohomology pullback at the pin, against Ito's §3.1, Theorem 3.3 and proof of Lemma 7.1, against the supplier sections they cite, and against their two consumers, one of which (AnalyticToricGeometryPartII) changed since. Every Check was recomputed and nothing false was found, so there is no finding. Three small corrections, two format notes and one question remain from the previous review, none blocking. For the humans: Huber's Corollary 7.5.5, on which 10.6 rests, could not be read.

## C01 — In 1.10(a) "the cohomology pullback along h" names no map the roadmap defines, so the last clause reads either as a definition or as an unproved comparison

An implementer cannot tell whether this clause asks for a proof. The clause (README line 679) reads "for `f = h_ét` with `h: Y → X` a morphism of adic spaces, whose inverse image is the exact functor `h⁻¹` of Section 1.1, it is the cohomology pullback along `h`". Section 1.1 defines `h⁻¹` on sheaves and on `D⁺`, with the unit `K → Rh_*h⁻¹K`, but no cohomology pullback along `h`. The docstring of `TauCeti.CategoryTheory.Sites.SheafCohomology.Pullback` gives the name "pullback along the morphism of sites" to `Sheaf.H.pullback` taken with the inverse of `Functor.sheafPullbackConstantSheafIso` as comparison.

The smallest repair is to say which map is meant. If it is the unit-induced map `Hⁿ(X, G) → Hⁿ(X, Rh_*h⁻¹G) ≅ Hⁿ(Y, h⁻¹G)` of Section 1.1, one sentence of route settles it: both are morphisms of δ-functors out of the universal δ-functor `H^*(X, −)` and agree in degree 0. If Tau Ceti's morphism-of-sites pullback is meant, the clause would say that `c_ℤ` for `h_ét` is the inverse of `Functor.sheafPullbackConstantSheafIso`.

## C02 — The cup-product half of 1.10(c) and DeligneWeightsAndPurityPartII §3.5 overlap on morphisms of sites between adic étale sites

Two roadmaps prove the same multiplicativity on the same arrows. DeligneWeightsAndPurityPartII §3.5 (its README line 674 at this head) states, for any morphism of sites and a constant commutative coefficient ring, that pullback preserves cup products and the unit, and applies it to arrows between adic étale sites that 1.10(c) also covers. Neither contains the other: §3.5 also covers the scheme–adic analytification morphisms, and 1.10 also covers geometric morphisms that come from no morphism of sites. Each is a short consequence of Mathlib's `Abelian.Ext.mapExactFunctor_comp`, and no stated result is affected. Nothing in this folder needs to change; keeping one owner would mean that §3.5 of DeligneWeightsAndPurityPartII, a folder this pull request also edits, cites §1.10(c) for the arrows between adic étale topoi and keeps its own statement for the analytification arrows.

## C03 — Untouched text: the Needs line of Section 4.5a (line 2482) and the scope table (line 5882) give LefschetzPencilsAndVanishingCycles section titles that the cited sections do not have

A reader who searches for the quoted title finds nothing. Both lines give `LefschetzPencilsAndVanishingCycles` §0.8a as "Nearby-cycle and inertia comparison"; its heading, on `main` and at this head (its README line 490), is "Nearby-cycle and Betti comparison". Line 2482 also glosses §2.8 as "complex Milnor fibres"; its heading (line 2206) is "The Picard–Lefschetz formula for a proper family". The repair is to use the headings' titles, in a separate pull request. The change does not touch or affect this text, and it does not block.

## N01 — `## Exact supplier contracts` does not list two library inputs of the new sections

Tau Ceti's `Module.Baer.zmod_self` (module `TauCeti.Algebra.Module.ZMod.Injective`), which 10.6 needs, is not listed under the Tau Ceti contracts, and Mathlib's `Abelian.Ext.mapExactFunctor_comp` and `Abelian.Ext.comp_mapExactFunctor`, which 1.10 needs, are not listed under the Mathlib ones. One sentence in each would list them.

## N02 — The page locator of 5.12 follows arXiv v1 of Ito's paper, but the References entry names no version

"Theorem 3.3 and §3.1, pp. 8–9" is right for arXiv:2008.07794v1 (§3.1 opens on its printed p. 8, Theorem 3.3 is on p. 9). The References entry (line 5967) gives arXiv:2008.07794 without a version; later versions and the published article paginate differently, so naming v1 there would make the pages resolvable.

## Questions for the author

- Section 10.6 states Huber's Corollary 7.5.5 only over the annulus `B(a,b)` and its pseudo-adic subspace `D(b) ∩ B(a,b)`, while Section 9.6 cites the same corollary over `Spa(C, C⁺)` and Ito applies it to two different bases. Does the corollary hold for any smooth, separated, quasi-compact morphism of pure dimension `N` whose `Rⁱg_!Λ` are locally constant constructible, so that the section would be stated at that generality with the annulus as an instance? Huber's text is paywalled, so its hypotheses could not be confirmed.

## Previous findings

- The previous review had no finding. Its three small corrections, two format notes and one question concern text that is unchanged at this head; they are repeated above (C01–C03, N01–N02 and the question) and none blocks.

## Verified sound

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| 1.10(a) definition | pair `(f^*, c_ℤ)` | Tau Ceti `pullback pb c G n x = (Ext.mk₀ c).comp (x.mapExactFunctor pb)`; needs `pb` additive, finite limits and colimits: `f^*` has all | matches |
| 1.10(a) composition | `Z → Y → X` | `pullback_comp_apply`: comparison `c₂ ≫ pb₂.map c`; README "`g^*(c_ℤ) ∘ c_ℤ`, is `g^* ∘ f^*`" | agree |
| 1.10(a) identity (Check 1) | `f = id`, `c = 𝟙` | `pullback_id`: `pullback (𝟭 _) (𝟙 _) G n = AddMonoidHom.id` | agree |
| 1.10(a) comparison `c_M` | `M_X = ⊔_{m∈M} 1` | `f^*` preserves coproducts and `1`, so `f^*M_X = ⊔_M 1_Y = M_Y`; natural in `M` | iso |
| 1.10(c) unit | `1 = id ∈ Ext⁰(Λ_X, Λ_X)` | `c_Λ⁻¹ ∘ f^*(id) ∘ c_Λ = id`; products by `mapExactFunctor_comp` | unital, multiplicative |
| 1.10(d) | `θ: f^* ≅ f′^*`, `c′ = c ≫ θ_ℤ` | `map_app_pullback`: `H.map (τ.app G) n (pullback pb c G n x) = pullback pb' (c ≫ τ.app _) G n x` | is the stated identity |
| 1.10 Check 2 | `X = Spa(C, O_C)`, `C` algebraically closed | opens `∅, X`, finite étale covers split, so `X_ét~ ≃ Sets`; `H⁰: Λ → Γ(Y, Λ)`, `1 ↦ 1`; `Hⁿ(pt) = 0`, `n > 0` | true |
| 1.10 Check 3 | `f` equivalence, quasi-inverse `g` | `(g∘f)^* = f^*g^* ≅ id`; (a),(d) give `θ ∘ f^* ∘ g^* = id` in both orders | true |
| 1.10 Check 4 (control) | zero functor, `Λ = ℤ/2`, `Y ≠ ∅` | `0(Λ_X) = 0 ≇ Λ_Y ≠ 0`; `1 ↦ 0 ≠ 1` | true, excludes the zero model |
| 5.12 against Ito Theorem 3.3 | hypotheses, conclusion | proper surjective, Noetherian excellent integral, irreducible geometric generic fibre; integral alterations; plurinodal adapted; top open in preimage of `X°` (ITO20 lines 412–422) | agree |
| 5.12 adapted, against Ito §3.1 | two conditions | smooth over `S°`; `D` étale over `S` in smooth locus, `f⁻¹(S°) ∩ (X∖D) = X°` (ITO20 lines 381–386); README `g⁻¹(T°) ∖ D = Y°` | agree |
| 5.12 "reduced" omitted | fibre with only ordinary double points | a node is a reduced point; nonreduced fibre is singular everywhere, not ODP | harmless |
| 5.12 Check 1 | generic fibre finite | `trdeg K(X′)/K(S′) = trdeg K(X)/K(S) = 0`, so `d = 0`; `S′ = X′ = X` works (Ito's own remark, lines 423–425) | true |
| 5.12 Check 2 | nodal cubic over `k = k̄` | not smooth over `S° = S`; `ℙ¹`, `D` = 2 rational points étale over `k`, `ℙ¹∖D` = preimage of `X°` | true |
| 5.12 Check 3 | `k = 𝔽_p(t)`, `x = V(T^p − t)` | `k(x)/k` purely inseparable of degree `p`: no étale `D` on `{x}`; over `k′ = k(s)`, `T^p − t = (T − s)^p`, reduced point rational | true |
| 10.6 against Ito, proof of Lemma 7.1 | `g` over `B(ε′, ε)`; `g′` over `D(ε) ∩ B(ε′, ε)` | `Rʲg_*(ℤ/n(N)) ≅ (R^{2N−j}g_!ℤ/n)^∨` under lcc, `ℤ/n` injective (ITO20 lines 2006–2012, 2036–2040) | agree |
| 10.6 degrees | `Rg_*Λ(N)[2N] ≅ RHom(Rg_!Λ, Λ)` | `H^{j−2N}`: left `Rʲg_*Λ(N)`; right `Hom(R^{2N−j}g_!Λ, Λ)` when `ℰxt^{>0} = 0` | agree |
| 10.6 Check 1 | `ℙ¹ × B(a,b)`, `N = 1` | `j=0`: `Λ(1) = Hom(Λ(−1), Λ)`; `j=1`: `0 = 0`; `j=2`: `Λ(−1)(1) = Λ = Hom(Λ, Λ)` | true |
| 10.6 Check 2 | `N = 0`, split degree `r` | `g_*Λ = Λʳ`, pairing `Σ x_i y_i`, Gram matrix `I_r`, determinant 1 | perfect, true |
| 10.6 self-injectivity | `Λ = ℤ/4`, `M = ℤ/2` | `Ext¹(ℤ/2, ℤ/4)` = `ker 2 / im 2` on `ℤ/4` = `{0,2}/{0,2} = 0`; `zmod_self` needs `n ≠ 0`, given `n ≥ 1` | claim true |
| Headline 11.2, cd bound (unchanged) | `𝔽_q ⊂ 𝔽_q(t)`, `ℓ ≠ p`; `ℂ ⊂ ℂ(x,y)` | `2 ≤ 1 + 1`; `2 ≤ 0 + 2` | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.10 | EnhancedDerivedSheaves §0.3 | main and this head, its README line 376 | yes: `⊗ᴸ_R` for commutative `R` on a site | pullback compatibility is derived in 1.10 |
| 5.12 | SchemeAndStackFoundations §4.16 | main, its README line 8073 | yes: `IsAlteration` between integral schemes | — |
| 5.12 | SchemeAndStackFoundations §4.18 | main, its README line 8147 | yes: prestable nodal families with connected nodal geometric fibres | 5.12 adds projectivity |
| Layer 1 Dependencies (added sentence) | EnhancedDerivedSheaves §0.3 | yes | yes | as above |
| Layer 5 Dependencies (added sentence) | SchemeAndStackFoundations §§4.16, 4.18 | yes | yes | as above |
| Downstream consumers (added) | AnalyticToricGeometryPartII §4.2 | this head, its README line 556 | it cites §1.10 (lines 570, 578, 828) | true |
| Downstream consumers (added) | DeligneWeightsAndPurityPartII §3.4 | this head, its README line 520 | it cites §5.12 (line 551) and §10.6 (lines 648, 658) | true |

- Downstream use: AnalyticToricGeometryPartII §4.2, torsion cohomology comparison, 4 clauses: étale topoi of the two spaces → §1.1; pullback with coefficient forgetting → §1.10(a),(b); cup product and unit → §1.10(c); composition and field extension → §1.10(a),(d).
- Downstream use: DeligneWeightsAndPurityPartII §3.4, 4 clauses: adapted nodal curve and plurinodal alteration → §5.12; alterations → SchemeAndStackFoundations §4.16; duality for `g` and `g′` with the twist on ordinary cohomology → §10.6; lcc `Rⁱg_!` → the consumer's own annular theorem.
- Source locators checked: 3 in changed text. Ito §3.1 and Theorem 3.3 (v1 printed pp. 8–9) and proof of Lemma 7.1 (v1 pp. 45–46) read; Huber Corollary 7.5.5 not readable. The seeded sample meets the changed text only in 1.10, which has no source locator.
- Library declarations opened at the pins (10): Tau Ceti `Sheaf.H.pullback`, `pullback_apply`, `pullback_naturality`, `map_app_pullback`, `pullback_id`, `pullback_comp_apply`, `pullback_δ` (CategoryTheory/Sites/SheafCohomology/Pullback.lean); `Module.Baer.zmod_self` (Algebra/Module/ZMod/Injective.lean); Mathlib `Abelian.Ext.mapExactFunctor_comp`, `comp_mapExactFunctor` (Algebra/Homology/DerivedCategory/Ext/Map.lean).
- Cross-roadmap citations resolved: 7 (table above). No roadmap on `main` cites §1.10, §5.12 or §10.6; the only citing roadmaps are this pull request's two consumers.
- Automatic checks: every check passed; the note on the bare `import Mathlib` is never a finding. Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings (lines 78, 96, 114, 125) and nothing else. The file is unchanged by this pull request, so no padding probe or signature comparison was repeated; the new sections add no declaration.
- Record: no layer, heading or item at the merge base is removed or renamed; the 3 added headings end Layers 1, 5 and 10. Added list lines (702, 3451, 5827, 5902): each true, each names only what a new section uses or which roadmap uses it; no statement, instruction, gap, HTML or hidden character.
- Pull-request text: the "New units" row for this roadmap (§1.10 for AnalyticToricGeometryPartII; §§5.12, 10.6 for DeligneWeightsAndPurityPartII) and the sentence on non-consecutive identifiers are true at this head.

Overlap check: read AdicEtaleGeometry, GaloisActionOnEtaleCohomology and EtaleCohomologyFoundations, and for the new objects SchemeAndStackFoundations §§4.16, 4.18 and DeligneWeightsAndPurityPartII §3.5. None states the adapted plurinodal alteration or the relative duality over annuli. Cup compatibility of pullback is shared with DeligneWeightsAndPurityPartII §3.5 for morphisms of sites (C02); this roadmap, on `main` and earlier, owns the geometric-morphism form. Nothing else is shared. The eight other open pull requests listed as conflicting with this one conflict in other folders, not in this one.

Source independence: changed passages only. Six passages compared with two sources (Ito arXiv:2008.07794v1, lines 378–425 and 2006–2040; the Tau Ceti Pullback docstrings); longest shared run 8 words, the hypothesis list of Theorem 3.3, which the mathematics forces. Largest share Huber (1996), unreadable. Contents not compared: no layer added, removed or reordered.

Research link: The roadmap is Huber's (1996) étale cohomology of adic spaces. The new units serve Scholze's (2012) weight–monodromy argument for toric complete intersections (AnalyticToricGeometryPartII §4.2, DeligneWeightsAndPurityPartII §3.4) and Ito's uniform local constancy (arXiv:2008.07794). Rests on the README summary and on Ito's text.

## Not verifiable

- Huber (1996), Corollary 7.5.5, the basis of 10.6: paywalled and recorded as uncertified in the manifest. Its statement was checked only through Ito's application of it (v1, pp. 45–46).

## Source issues

- **Misprint** in ITO20 at proof of Lemma 7.1 (2), printed page 45: the source says "Be the Leray spectral spectral sequences"; it should be "By the Leray spectral sequences"; affects nothing.

## For the human reviewers

- Not tested: Huber (1996), the work with the most locators in the README, is paywalled with no local text. Section 10.6 rests on its Corollary 7.5.5, checked only through Ito's use; wording and arrangement were not compared against Huber.

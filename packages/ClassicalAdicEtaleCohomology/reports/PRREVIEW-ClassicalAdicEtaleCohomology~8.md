# Review of ClassicalAdicEtaleCohomology (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 54 changed lines since `88b1f7a`. The three added sections (1.10, 5.12, 10.6) and the four added list lines were checked against Tau Ceti's sheaf-cohomology pullback at the pin, against Ito's §3.1, Theorem 3.3 and proof of Lemma 7.1, against the supplier sections they cite and against their two consumers. Every Check was recomputed and nothing false was found, so there is no finding. There are three small corrections (an unclear clause in 1.10(a), an overlap of 1.10(c) with DeligneWeightsAndPurityPartII §3.5, and stale LPV section titles in untouched text), two format notes and one question on the generality of 10.6, none blocking. For the humans: Huber's Corollary 7.5.5, on which 10.6 rests, could not be read.

## C01 — In 1.10(a) "the cohomology pullback along h" names no map the roadmap defines, so the last clause reads either as a definition or as an unproved comparison

An implementer cannot tell whether this clause asks for a proof. The clause (README line 679) reads "for `f = h_ét` with `h: Y → X` a morphism of adic spaces, whose inverse image is the exact functor `h⁻¹` of Section 1.1, it is the cohomology pullback along `h`". Section 1.1 defines `h⁻¹` on sheaves and on `D⁺`, with the unit `K → Rh_*h⁻¹K`, but it defines no cohomology pullback along `h`. The docstring of `TauCeti.CategoryTheory.Sites.SheafCohomology.Pullback` gives the name "pullback along the morphism of sites" to `Sheaf.H.pullback` taken with `c` the inverse of `Functor.sheafPullbackConstantSheafIso`, and says that the derived-pushforward description is not formalised.

The smallest repair is to say which map is meant. If it is the unit-induced map `Hⁿ(X, G) → Hⁿ(X, Rh_*h⁻¹G) ≅ Hⁿ(Y, h⁻¹G)` of Section 1.1, one sentence of route would settle it: both maps are morphisms of δ-functors out of the universal δ-functor `H^*(X, −)` and agree in degree 0 by Tau Ceti's `Sheaf.H.equiv₀_pullback_sheafPullback`. If Tau Ceti's morphism-of-sites pullback is meant, the clause would say that `c_ℤ` for `h_ét` is the inverse of `Functor.sheafPullbackConstantSheafIso`.

## C02 — The cup-product half of 1.10(c) and DeligneWeightsAndPurityPartII §3.5 overlap on morphisms of sites between adic étale sites

Two roadmaps now prove the same multiplicativity on the same arrows. DeligneWeightsAndPurityPartII §3.5 (its README line 676 at this head) states, for any morphism of sites and a constant commutative coefficient ring, that pullback preserves cup products and the unit. It applies this to every arrow of its §4.2, including the restriction and the `g^ad` pullbacks between adic étale sites, and 1.10(c) covers those arrows too. Neither statement contains the other: §3.5 also covers the scheme–adic analytification morphisms, and 1.10 also covers geometric morphisms that come from no morphism of sites. Each is a short consequence of Mathlib's `Abelian.Ext.mapExactFunctor_comp`, and no stated result is affected. Nothing in this folder needs to change. Keeping one owner would mean that DeligneWeightsAndPurityPartII §3.5, a folder this pull request also edits, cites §1.10(c) for the arrows between adic étale topoi and keeps its own statement for the analytification arrows.

## C03 — Untouched text: the Needs line of Section 4.5a (line 2482) and the scope table (line 5882) give LefschetzPencilsAndVanishingCycles section titles that the cited sections do not have

A reader who searches for the quoted title finds nothing. Both lines give `LefschetzPencilsAndVanishingCycles` §0.8a as "Nearby-cycle and inertia comparison", but its heading, on `main` and at this head (its README line 490), is "Nearby-cycle and Betti comparison". Line 2482 also glosses §2.8 as "complex Milnor fibres", but its heading is "The Picard–Lefschetz formula for a proper family". The repair is to use the headings' titles, in a separate pull request. This text is untouched by the change and does not block.

## N01 — `## Exact supplier contracts` does not list two library inputs of the new sections

Tau Ceti's `Module.Baer.zmod_self` (module `TauCeti.Algebra.Module.ZMod.Injective`), which 10.6 needs, is not listed under From Tau Ceti. Mathlib's `Abelian.Ext.mapExactFunctor_comp` and `Abelian.Ext.comp_mapExactFunctor`, which 1.10 needs, are not listed under From Mathlib. One sentence in each subsection would list them.

## N02 — The page locator of 5.12 follows arXiv v1 of Ito's paper, but the References entry names no version

The locator "Theorem 3.3 and §3.1, pp. 8–9" is right for arXiv:2008.07794v1. In v2 these are on pp. 9–10, and in the published version (J. Inst. Math. Jussieu 23 (2024)) on pp. 848–849. The References entry gives arXiv:2008.07794 without a version, so naming v1 there would make the pages resolvable. 10.6's "pp. 45–46" agrees in v1 and v2.

## Questions for the author

- Section 10.6 states Huber's Corollary 7.5.5 only over the annulus `B(a,b)` and its pseudo-adic subspace `D(b) ∩ B(a,b)`. Section 9.6 cites the same corollary over `Spa(C, C⁺)` of any rank, and Ito applies it to two different bases. That suggests the corollary holds for any smooth, separated, quasi-compact morphism of pure dimension `N` of (pseudo-)adic spaces whose `Rⁱg_!Λ` are locally constant constructible. Would the section be stated at that generality, in Layer 9, with the annulus and its pseudo-adic subspace as instances? Huber's text is paywalled, so its exact hypotheses could not be confirmed.

## Previous findings

- R01 of the previous review (the consumer sentence named the wrong object of Section 5.4): repaired, and already on `main`. Line 5825 now reads "`DeligneWeightsAndPurityPartII` uses the valuation nearby cycles of Sections 4.5 and 5.2 and the general-base nearby cycles of Section 5.4: the oriented étale product…". The previous untouched-text remark on the LPV titles still stands (C03).

## Verified sound

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| 1.10(a) composition | `Z → Y → X`, comparison `c_g` then `g^*(c_f)` | Tau Ceti `pullback_comp_apply` uses `c₂ ≫ pb₂.map c`; README "`g^*(c_ℤ) ∘ c_ℤ`, is `g^* ∘ f^*`" | agree |
| 1.10(a) identity (Check 1) | `f = id`, `c = 𝟙` | `pullback_id`: `pullback (𝟭 _) (𝟙 _) G n = AddMonoidHom.id` | agree |
| 1.10(a) constant-sheaf comparison | `c_M` from `f^*` preserving colimits and `1` | `Hom(M_Y, A) = Hom_Λ(M, Γ(Y,A))`; `c_M` ↔ image of `1 ∈ Γ(X, M_X)`; composite comparison is the same section | unique, natural |
| 1.10(b) | `X = Spa(ℚ_p, ℤ_p)`, `Λ = ℤ/ℓ`, `f = id` | both sides `Hⁿ(G_{ℚ_p}, F_ξ)`; forgetting then precomposing `ℤ_X → Λ_X` is identity | agree |
| 1.10(c) unit | `1 = id ∈ Ext⁰(Λ_X, Λ_X)` | `c_Λ⁻¹ ∘ f^*(id) ∘ c_Λ = id` | unital |
| 1.10 Check 4 (control) | zero functor, `Λ = ℤ/2`, `Y ≠ ∅` | `1 ↦ 0 ≠ 1`; `0(Λ_X) = 0 ≇ Λ_Y`, so not an inverse image | Check true |
| 1.10(d) | `θ : pb ≅ pb′`, `c′ = c ≫ θ_ℤ` | Lean probe at the pin: `rw [map_app_pullback, hc]` closes `H.map θ_G (pullback pb c x) = pullback pb′ c′ x` | verified |
| 1.10 Check 2 | `X = Spa(C, O_C)`, `C` algebraically closed | `X_ét~ ≃ Sets`; `H⁰: Λ → Λ`, `1 ↦ 1`; `Hⁿ(pt, Λ) = 0`, `n > 0` | true |
| 1.10 Check 3 | `f` equivalence, quasi-inverse `g` | `(g∘f)^* = f^*g^* ≅ id`; by (a),(d) `θ ∘ g^* ∘ f^* = id` in both orders | true |
| 5.12 against Ito Theorem 3.3 | hypotheses and conclusion | proper surjective, Noetherian excellent integral, irreducible geometric generic fibre; integral alterations, adapted plurinodal, `X_d° ⊆` preimage (Ito v1 lines 378–422) | agree |
| 5.12 intermediate `X_i` | Ito requires integral `X_i` | flat surjective steps from integral `X_d`, reduced fibres over reduced base, so each `X_i` integral | omission harmless |
| 5.12 Check 1 | generic fibre of `f` finite | `trdeg K(X′)/K(S′) = trdeg K(X)/K(S) = 0`, so `d = 0`; `S′ = X′ = X` satisfies conclusion | true |
| 5.12 Check 2 | integral nodal cubic over `k = k̄` | not smooth, so no adaptation; `ℙ¹ → Spec k`, `D` = two `k`-points étale, `X_1°` = preimage of `X°` | true |
| 5.12 Check 3 | `k = 𝔽_p(t)`, `x = V(T^p − t)` | `k(x)/k` purely inseparable: no étale `D`; over `k(s)`, `(T − s)^p`, reduced point rational; if `S′ = S`, points over `x` inseparable | true |
| 10.6 against Ito, proof of Lemma 7.1 | `g` over `B(ε′, ε)`, `g′` over `D(ε) ∩ B(ε′, ε)` | `Rʲg_*(ℤ/n(N)) ≅ (R^{2N−j}g_!ℤ/n)^∨`, lcc hypothesis, `ℤ/n` self-injective (v1 lines 2006–2012, 2035–2040) | agree |
| 10.6 degrees | `Rg_*Λ(N)[2N] ≅ RHom(Rg_!Λ, Λ)` | `H^{j−2N}`: `Rʲg_*Λ(N)` versus `Hom(R^{2N−j}g_!Λ, Λ)` when `ℰxt^{>0} = 0` | agree |
| 10.6 Check 1 | `ℙ¹ × B(a,b)`, `N = 1` | `j = 0`: `Λ(1) = Hom(Λ(−1), Λ)`; `j = 1`: `0 = 0`; `j = 2`: `Λ = Hom(Λ, Λ)` | true |
| 10.6 Check 2 | `N = 0`, split degree `r` | `g_*Λ = Λʳ`; pairing `Σ x_i y_i`, Gram matrix `I_r`, determinant 1, perfect | true |
| 10.6 lcc hypothesis | `R^q g_!Λ = i_*Λ` at a rigid point | `ℰxt²(i_*Λ, Λ) = i_*Λ(−1) ≠ 0` breaks the degreewise formula | needed, as stated |
| 10.6 self-injectivity | `Λ = ℤ/4`, `M = ℤ/2` | `Hom(−, ℤ/4)` of `ℤ/4 →2 ℤ/4`: `ker 2 / im 2 = {0,2}/{0,2} = 0` | `zmod_self` claim true |
| Headline 2.4, Zariski–Riemann vanishing (unchanged) | `E = F = ∅` | trivial valuation ring `K` lies in every nonempty open, so `Y` irreducible, `Hⁿ = 0`, `n > 0` | consistent |
| Headline 9.2, section lift (unchanged) | `V = O_{ℂ_p}`, `B = V[x]/(x² − p)`, `s(x) = 0` | `t(x) = √p ∈ V`; `residue(√p) = 0 = s(x)` | holds |
| Headline 9.2, transfer (unchanged) | `ℚ̄_p ⊂ ℂ_p`, `E = {T² − p}`, `S = {(T, 1)}` | `T = √p` on both sides, `v(√p) < 1` | holds |
| Headline 11.2, cd bound (unchanged) | `𝔽_q ⊂ 𝔽_q(t)`, `ℓ ≠ p`; `ℂ ⊂ ℂ(x,y)`; `ℝ`, `ℓ = 2` | `2 ≤ 1 + 1`; `2 ≤ 0 + 2`; `⊤ ≤ ⊤ + 0` | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.10 | EnhancedDerivedSheaves §0.3 | main and this head, its README line 376 | yes: `⊗ᴸ_R` on essentially small ringed sites, `R` commutative | pullback compatibility is derived in 1.10 |
| 5.12 | SchemeAndStackFoundations §4.16 | main, its README line 7789 | yes: `IsAlteration` between integral schemes | — |
| 5.12 | SchemeAndStackFoundations §4.18 | main, its README line 7863 | yes: prestable nodal families, connected nodal fibres | 5.12 adds projectivity |
| Layer 1 Dependencies (added sentence) | EnhancedDerivedSheaves §0.3 | yes | yes | as above |
| Layer 5 Dependencies (added sentence) | SchemeAndStackFoundations §§4.16, 4.18 | yes | yes | as above |
| Downstream consumers (added) | AnalyticToricGeometryPartII §4.2 | this head, its README line 556 | it cites §1.10 (lines 562, 570) for cup, composition, forgetting, field naturality | true |
| Downstream consumers (added) | DeligneWeightsAndPurityPartII §3.4 | this head, its README lines 520–673 | it cites §5.12 (551, 575) and §10.6 (648, 658) | true |

- Downstream use: AnalyticToricGeometryPartII §4.2, `π^*` comparison with cup and field compatibility, 5 clauses: geometric morphism `π` → its Layer 3 and PerfectoidSpaces P7; étale topoi of locally strongly sheafy analytic spaces → §1.1, AdicEtaleGeometry A1; map on `ℤ/ℓᵐ` cohomology with forgetting → §1.10(a),(b); cup and unit → §1.10(c); field naturality → §1.10(d).
- Downstream use: DeligneWeightsAndPurityPartII §3.4, adapted alteration, 4 clauses: hypotheses on `f` → §5.12; alterations → SchemeAndStackFoundations §4.16; adapted nodal steps with étale markings → §5.12; top open in the preimage of `X°` → §5.12.
- Downstream use: DeligneWeightsAndPurityPartII §3.4, smooth principal duality, 4 clauses: `g` smooth, separated, quasi-compact over `B(a,b)` → §10.6; lcc `Rⁱg_!` → the consumer's uniform annular theorem; duality for `g` and `g′` → §10.6; pseudo-adic base change → §§1.2, 8.4.

- Source locators checked: 3 in changed text. Ito Theorem 3.3 and §3.1 (v1 pp. 8–9; also located in v2 and the published version), and Ito, proof of Lemma 7.1 (v1 and v2 pp. 45–46) were read. Huber Corollary 7.5.5 was not readable.
- Library declarations opened at the pins (11). Tau Ceti `Sheaf.H.pullback`, `pullback_naturality`, `pullback_id`, `pullback_comp_apply`, `pullback_δ`, `map_app_pullback` and `equiv₀_pullback_sheafPullback` (CategoryTheory/Sites/SheafCohomology/Pullback.lean); `Functor.sheafPullbackConstantSheafIso` (Sites/ConstantSheaf.lean); `Module.Baer.zmod_self` (Algebra/Module/ZMod/Injective.lean). Mathlib `Abelian.Ext.mapExactFunctor_comp` and `comp_mapExactFunctor` (Algebra/Homology/DerivedCategory/Ext/Map.lean).
- Cross-roadmap citations resolved: 7 (table above). No roadmap on `main` or at an open head cites §1.10, §5.12 or §10.6 except this pull request's consumers. The skipped ids 1.6–1.9 and 5.7–5.11 occur as tokens in source locators of the README.
- Automatic checks: every check passed, apart from the note on the bare `import Mathlib`, which is never a finding. Dependency check: `depcheck: 30 roadmaps, 148 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings (lines 78, 96, 114, 125) and nothing else. The file is unchanged by this pull request, and its 5 signatures are as before. A Lean probe of 1.10(d) and of the three cited library declarations elaborates at the pin.
- Record: no layer, heading or item at the merge base is removed or renamed. The 3 added headings sit at the ends of Layers 1, 5 and 10, and no existing unit is renumbered.
- Pull-request text: the "New units" row for this roadmap, the placement and numbering sentences and the explanation of skipped identifiers are true at this head. No sentence is contradicted.
- Added list lines (4, at lines 702, 3451, 5827, 5902): each is true, names only what a new section uses or which roadmap uses it, and carries no statement, instruction or gap. No hidden or bidirectional characters, HTML or link titles are in the added lines.

Overlap check: read AdicEtaleGeometry, GaloisActionOnEtaleCohomology and EtaleCohomologyFoundations (closest on main and open) and, for the new objects, SchemeAndStackFoundations §§4.16–4.19 and DeligneWeightsAndPurityPartII §3.5. None states the adapted plurinodal alteration or relative duality over annuli; SchemeAndStackFoundations §4.18 owns the one-step `curve_family_alteration`, which 5.12 does not restate. Cup compatibility of pullback is stated for morphisms of sites by DeligneWeightsAndPurityPartII §3.5 (later in the order) and for Galois automorphisms by GaloisActionOnEtaleCohomology §1.3(d); 1.10(c) is the general geometric-morphism form in the earliest roadmap (C02). Nothing else is shared.

Source independence: changed passages only. Six passages were compared with two sources (Ito arXiv:2008.07794v1 lines 378–425 and 2006–2040; the Tau Ceti Pullback docstring). The longest shared run is 8 words, the hypothesis list "proper surjective morphism of Noetherian excellent integral schemes", which the mathematics forces. Largest share Huber (1996), about 182 mentions in the README (Berkovich's two works together about 243). Contents were not re-compared, since no layer was added, removed or reordered.

Research link: The roadmap is Huber's (1996) étale cohomology of adic spaces, used by Scholze's étale cohomology of diamonds. The new units feed Scholze's (2012) weight–monodromy argument for toric complete intersections (AnalyticToricGeometryPartII §4.2, DeligneWeightsAndPurityPartII §3.4) and Ito's uniform local constancy (J. Inst. Math. Jussieu 2024). This rests on the README summary and on Ito, arXiv:2008.07794.

## Not verifiable

- Huber (1996), Corollary 7.5.5, the basis of 10.6: paywalled and recorded as uncertified in the manifest. Its hypotheses were checked only through Ito's application of it (v1, pp. 45–46).

## Source issues

- none

## For the human reviewers

- Not tested: Huber (1996), the single work with the most locators (about 182 mentions), is paywalled with no local text. Section 10.6 rests on its Corollary 7.5.5, which was checked only through Ito's use of it. Wording and arrangement were not compared against Huber.

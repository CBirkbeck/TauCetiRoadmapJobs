# Review of AdicSpacesPartIV (pull request #6292 at 00ef3d5)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 295 changed lines since `c5d46a6`. Checked: the five new sections (R4.4a, R4.4b, R4.10, F1.17, F1.18), the edited layer introductions, F1 convention, scope paragraph, dependency paragraphs and supplier tables, every supplier citation in their *Needs:* lines, and every library name they add at the pinned Mathlib and Tau Ceti. Every definition and Check in the new sections was recomputed and is true. One finding: the route given for F1.17(a), the only support that statement has, does not prove the sheaf property, because its last step needs π-torsion-free Čech terms and it never handles the π-power torsion it divides out. There are three small corrections: R4.10 builds, without saying so, the functor that another roadmap's supplier contract asks AdicSpacesPartIII to build; R4.4b's hypothesis is wider than its title; and the new sections cite no sources. There are also two format notes on untouched text. The humans are left one point: the new sections could not be compared with any source text, because none is cited.

## R01 (P2) — The route for F1.17(a) does not prove the sheaf property: it divides out the π-power torsion without treating it, and its last step needs π-torsion-free Čech terms that nothing cited provides

F1.17(a) carries no source, and the description says it is proved through §§F1.4 and F1.6, so the route is its only support. Anyone following it is stuck on every algebra with π-torsion, such as `k = O_K/π`, which the section's own Checks use. Even for flat `A`, they are stuck at the last step.

The route (F1.17, lines 6348–6352) reads: "replace `A` by `A_f^†` and divide it by its `π`-power torsion; for a covering … the Čech complex is then exact modulo `π`, and after `⊗ K` it is … exact". Two steps are missing.

1. Exactness modulo `π` and after `⊗ K` gives exactness only for complexes of π-torsion-free modules. Example: the complex `O_K → O_K ⊕ k → k` with `d⁰x = (πx, x̄)` and `d¹(y, z) = ȳ`. After `⊗ K` it becomes the isomorphism `K → K`. Taken termwise modulo `π` it becomes `k → k ⊕ k → k`, which is exact. Yet its `H¹` is `k`. The route therefore needs `A'_g^†` to be π-torsion-free whenever the torsion-free quotient `A'` is, and no section of F1.5 states that.
2. The torsion submodule `N` of `A` is divided out, but the exactness of its Čech complex of the `N·A_g^†` is never shown. Identifying `N·A_g^†` with the Zariski localisation `N_g` needs `A → A_g^†` to be flat.

The smallest repair is one sentence in the route, plus a citation in the *Needs:* line. The sentence: `A → A_f^†` is flat. Indeed `A_f^†` is noetherian with `π` in its Jacobson radical, so its π-adic completion, the completed localisation `Â_{f}`, is faithfully flat over it, and `Â_{f}` is flat over `A`. Flatness makes the terms for `A/N` torsion-free. It also reduces the torsion part to the Zariski Čech complex of `N` on `Spec(A/π^e)`, where `π^e N = 0`. For the *Needs:* line, cite *weak-completion-presentation* (noetherianity and the Jacobson radical, which pass to the quotient `O_K⟨Y, T⟩†/(J, fT − 1)`). Alternatively, cite a source that proves (a).

## C01 — R4.10 builds the pre-adic space of a formal scheme of finite ideal type that DiamondsAndVStacksPartII's supplier contract asks AdicSpacesPartIII to build, and says nothing of it

DiamondsAndVStacksPartII on `main`, under its heading `From TauCetiRoadmap.AdicSpacesPartIII` (line 1818), asks AdicSpacesPartIII for the functor from formal schemes of finite ideal type over `ℤ_p` to pre-adic spaces. The functor it asks for has affine formula `Spf A ↦ Spa(A, A)` and is glued along opens. R4.10 builds exactly this `t(𝔛)`, over any `Spf O_K`, `ℤ_p` included. PrismaticCohomologyPartIII §6.0a also builds the affine p-adic case inside its own route. Nothing in R4.10 or in its Scope entry (line 6565) tells a reader of those roadmaps that AdicSpacesPartIV now owns the construction, so that contract still sends someone to build it a second time in AdicSpacesPartIII. One sentence in the Scope entry would settle the owner: name that contract, and say that R4.10 gives the functor (though not the full faithfulness the contract also asks for). DiamondsAndVStacksPartII can then point its contract here in its own revision.

## C02 — R4.4b's hypothesis admits proper adic spaces that are not rigid, so it is wider than its title "of a proper rigid space"

The hypothesis is "Let `Y` be an adic space proper over `Spa(K, K°)`" (line 483), with properness taken from AdicSpacesPartII R0.10: of +weakly finite type, separated and universally closed. That class contains spaces that are not locally of finite type. One is Huber's universal compactification of the closed disc, `Spa(K⟨T⟩, K° + K°°⟨T⟩)`, whose points are all the continuous valuations of `K⟨T⟩` bounded on `K°`. No stated result becomes false. `Y × T` still exists, by case (a) of *fibre-products-existence* with `T → Spa(K, K°)` as the morphism locally of finite type. Still, the definition covers more than the title, the Scope entry and the supplier-table row say. Either add "and locally of finite type", as R4.4a does for `X`, or keep the generality and retitle.

## C03 — The five new sections cite no source, although Convention 13 (line 134) gives every target its locator

R4.10(a)–(d), F1.17(a)–(d) and F1.18(a)–(d) are published constructions. As written, a reader cannot check them against the literature, and the description says the weak-formal-scheme papers were not consulted. R4.10 would cite Scholze–Weinstein 2013, which the References already list (line 7017) and which DiamondsAndVStacksPartII cites, as Proposition 2.2.1, for the same functor. F1.17–F1.18 would cite the paper that introduced weak formal schemes, or a treatment among the Grosse-Klönne papers the References list. R4.4b would cite a source for the rigid Picard functor on smooth test spaces.

## N01 — Untouched text: `Suggested.lean`, lines 9–10, imports two other roadmaps' modules

The two modules are `TauCetiRoadmap.AdicEtaleGeometry.Suggested` and `TauCetiRoadmap.PerfectoidSpaces.Suggested`. The import rule admits only Mathlib and `TauCeti.*` modules; the convention that motivates the PerfectoidSpaces import is README Convention 12. This is for a separate pull request.

## N02 — Untouched text: `Suggested.lean` puts `letI`/`haveI` inside theorem statements and chooses data with `.choose` in `def` bodies

The `letI`/`haveI` occurrences are at lines 277, 465, 552 and 782; the `.choose` occurrences are in `presentation` (line 511) and `weakCompletion` (line 635). House style asks for instance binders and for data that is not chosen inside a definition. This is for a separate pull request.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| R4.4a(a) pullback of a covering | `T′ = Spa(L, L°) → T = Spa(K, K°)`, `[L:K] = 2` separable, `S = T` | `T′ ×_T S = Spa(L, L°)`: étale over `S`, smooth over `X`, surjective | holds | none |
| R4.4a: not all fibre products | `T₁ = T₂ = A¹ → A¹`, `z ↦ z²` | `T₁ ×_T T₂ = {z² = w²}`, two crossing lines, not smooth; Mathlib `Pretopology` needs `[HasPullbacks C]` (Pretopology.lean) | claim true | none |
| R4.4a(b) cocontinuity | covering sieve on `U ∈ X_ét` | contains étale jointly surjective `T_i → U`; `T_i → X` étale, so `T_i ∈ X_ét` | holds | none |
| R4.4a universes | `C : Type (u+1)`, Hom in `Type u` | instance `HasSheafify J (Type (max u v))` (LeftExact.lean) = `Type (u+1)` | holds | none |
| R4.4a Check `X = ∅` | `T → ∅` | `T = ∅`; empty family étale and jointly surjective | true | none |
| R4.4a Check `L/K` | degree 2 | section ⇔ `K`-map `L → K`: none; open coverings of one point contain an isomorphism | true | none |
| R4.4a Check `K` algebraically closed | finite étale `K`-algebras | `Kⁿ`, plus ring `(K°)ⁿ`; member with section puts `id` in sieve; `P⁺(Spa K) = P(Spa K)` | true | none |
| R4.4b existence of `Y × T` | `Y = Spa(K⟨T⟩, K° + K°°⟨T⟩)` | proper, not loc. finite type; case (a) with `T → Spa K` as `f`; charts strongly noetherian | exists; class wider than title | C02 |
| R4.4b(a) | rank-one bundle | trivial on an open cover (R3.5 definition) ⇒ `a(Pic) = 0`; sheafification exact ⇒ `a(Pic(Y×T)/Pic T) = a(Pic(Y×T))` | true | none |
| R4.4b Check point | `Y = Spa K` | `Pic(T)/Pic(T) = 0` | true | none |
| R4.4b Check `P¹` | `K` algebraically closed | `Pic(Spa K) = 0`; value at `Spa K` unchanged; `Pic(P^{1,ad}) = ℤ·[O(1)]` | true | none |
| R4.4b Check dual numbers | `Y = Spa(K[ε], K° + Kε)` | plus ring integrally closed; units `O_T^× × (1+εO_T)`; quotient `H¹(T, O_T) = 0` on affinoids | true; matches `H¹(Y, O_Y) = 0` | none |
| R4.10 ideal of definition | `I ∋ ϖᵐ` | `(I + ϖA)ᵐ ⊆ I`; `{|fᵢ|ⁿ ≤ |ϖ|}` increasing since `|fᵢ| ≤ 1`; union `{|ϖ| ≠ 0}` | true | none |
| R4.10 `λ` and basic opens | `x ∈ Spa(A, A)` | `{a : |a(x)| < 1}` prime, contains `I`; `λ⁻¹D(f) = {|f| = 1} = R(1/f)`, ring `A_{f}` | true | none |
| R4.10(c) | `A` ϖ-adic | `R(ϖ/ϖ)`: completion of `A[1/ϖ]`, ring of definition image of `A`, plus ring its integral closure | true | none |
| R4.10 Check `ℤ_p⟦T⟧` | `(p, T)`-adic | `𝔛_η` = open disc; point `ℤ_p⟦T⟧ → 𝔽_p((T))`: `|p| = 0`, `|T| ≠ 0`, analytic, in `d(𝔛)` | true | none |
| R4.10 Check perfectoid disc | `O_C⟨T^{1/p^∞}⟩` | `T ↦ 0` onto `O_C`; `(T^{1/pⁿ}) ⊊ (T^{1/p^{n+1}})` by exponents, also on small discs at `0` | true | none |
| F1.17 reduction | `A_f^†/πᵐ` | `(O_K/πᵐ)[Y,T]/(J̄, f̄T − 1) = (A/πᵐ)_f` | true | none |
| F1.17 independence of lift | `D(f̄) = D(ḡ)` | `f` unit mod `π` in `A_g^†`, `π` in Jacobson radical ⇒ `A_f^† ≅ A_g^†` | true | none |
| F1.17 Check `X − π` | `A = O_K⟨X⟩†` | `X − π = X(1 − πT)` unit in `A_X^†`; `A[1/X] → K`, `X ↦ π`, kills it | true | none |
| F1.17(a) route | complex `O_K → O_K ⊕ k → k` | `⊗K`: `K ≅ K`; mod `π`: exact; `H¹ = k` | route incomplete | R01 |
| F1.17 Check closed immersion | `O_K → k` | both one point; ring map not bijective | true | none |
| F1.18 Check annulus | `O_K⟨X,Y⟩†/(XY − π)` | `y = π/x`, `|y| ≤ 1 ⇔ |x| ≥ |π|`; special fibre `k[X,Y]/(XY)` | true | none |
| F1.18 Checks `Spwf(k)`, disc | `k ⊗ K`, `O_K⟨X⟩†` | `0`, empty; tube of `0` = `{|X| < 1}` | true | none |
| F1.18 quasi-separated | locally noetherian `|𝔛|` | quasi-compact opens noetherian, intersections quasi-compact; R2.3(iii) gives qs generic fibre | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R4.4a | AdicSpacesPartII §R0.7 *fibre-products-existence*, *fibre-product-points* | yes | yes | case (a); `g` adic over analytic `T` |
| R4.4a | AdicSpacesPartII §R0.16 *smooth-morphism*, *etale-smooth-composition* | yes | yes | |
| R4.4a | AdicSpacesPartII §R0.17 *smooth-etale-base-change* | yes | yes | locally Huber-standard: rigid spaces |
| R4.4a | AdicSpacesPartII §R1.7 *rigid-adic-comparison-functor* | yes | yes | |
| R4.4b | AdicSpacesPartII §R0.7, §R0.10, §R1.3 | yes | yes | §R0.10 is Huber-properness (C02) |
| R4.4b | AdicSpacesPartIII §R3.1 *tate-acyclicity-finite-modules*, §R3.5 *locally-free-sheaf* | yes | yes | (iii) sheaf cohomology; bundles locally free on open covers |
| R4.4b | JacobianChallenge §§D.1–D.2 (prose) | yes | yes | fppf `Pic_{X/k}` |
| R4.10 | AdicSpacesPartIII §F0.2, §F0.3 | yes | yes | no noetherian hypothesis in F0.3 |
| R4.10 | AdicSpacesPartIII §R2.2, §R2.3 *generic-fibre-functor-d* | yes | yes | |
| R4.10 | AdicEtaleGeometry §A1.16 (six labels) | yes | yes | |
| R4.10 | AdicEtaleGeometry A1.9; ClassicalAdicEtaleCohomology §1.11 (prose) | yes | yes | §1.11 added at this head |
| F1.17 | AdicSpacesPartIII §F0.2, §F0.3 | yes | yes | |
| F1.18 | AdicSpacesPartIII §R2.3 *raynaud-generic-fibre*, §R2.4 *specialisation-map*, *tube* | yes | yes | R2.3 needs no flatness |

- Supplier sections opened and read: 29 labelled targets in AdicSpacesPartII, AdicSpacesPartIII, AdicEtaleGeometry, JacobianChallenge, ClassicalAdicEtaleCohomology and its Part II, at this head, and the related passages of DiamondsAndVStacks, DiamondsAndVStacksPartII and PrismaticCohomologyPartIII on `main`; also ten internal F1 and R4 labels.
- Library names opened at the pins: `Precoverage`, `HasIsos`, `HasPullbacks`, `IsStableUnderBaseChange`, `IsStableUnderComposition` (Sites/Precoverage.lean); `toGrothendieck` and `mem_toGrothendieck_iff_of_isStableUnderComposition`, which needs all four classes (Sites/PrecoverageToGrothendieck.lean); `Pretopology` (Sites/Pretopology.lean); `Functor.IsCocontinuous` (Sites/CoverLifting.lean); `IsContinuous` (Sites/Continuous.lean); `presheafToSheaf` (Sites/Sheafification.lean); `AlgebraicGeometry.Etale`; `LocallyRingedSpace`; `integralClosure`; Tau Ceti `ValuationSpectrum.spa` and `rationalSubset`.
- Source locators in the changed passages: none.
- Elaboration: `Suggested.lean` is unchanged; it elaborates with exit 0 and only `sorry` warnings (44).
- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`.
- Automatic checks: the only hits are in the untouched `Suggested.lean` (N01, N02); no hit in changed text.
- Record: no layer or item of the README at the merge base is removed, renumbered or retitled; the five headings are new ids.
- Downstream use: R4.4a's site as used by ClassicalAdicEtaleCohomologyPartII §7.7, 4 clauses. Smooth rigid `K`-spaces → R4.4a; étale coverings and sheafification → R4.4a(a) and Mathlib `presheafToSheaf`; proper `g` → AdicSpacesPartII R0.10; proper base change → ClassicalAdicEtaleCohomologyPartII §7.6.

Overlap check: read AdicSpacesPartII (main and #2772), AdicSpacesPartIII (main), AdicEtaleGeometry (main and #2772) and ClassicalAdicEtaleCohomology (this head); #5417 leaves this README unchanged. The objects they share with this roadmap, and the owner of each:
- Huber's `d(𝔛)`, specialisation and tubes: AdicSpacesPartIII R2.3–R2.4, cited.
- Yoneda-adic spaces and the Kedlaya–Liu site: AdicEtaleGeometry A1.16 and A1.9, cited.
- The pre-adic space `t(𝔛)` of formal schemes of finite ideal type: AdicSpacesPartIV R4.10. DiamondsAndVStacksPartII requests it of AdicSpacesPartIII (C01).
- The big smooth étale site: AdicSpacesPartIV R4.4a, consumed by ClassicalAdicEtaleCohomologyPartII §7.7.
- Weak formal schemes and dagger generic fibres: AdicSpacesPartIV F1.17–F1.18. Before this change no roadmap on `main` defined them; the roadmaps that used them now cite these sections.

Source independence: changed passages only; 0 source locators in the changed passages, so no passage could be set beside a source text (5 new sections read for copied wording against nothing cited); largest share in the whole README GK00 (93 of about 580 citations of a source key); no layer added, removed or reordered, so arrangement not compared.

Research link: R5 builds the products and coefficient sheaves of Birkbeck–Heuer–Williams (2023) and Chojecki–Hansen–Johansson (2017) for overconvergent modular forms, and F1 is Grosse-Klönne's dagger de Rham theory (GK00, GK02); the new R4.10 is the generic-fibre construction of Scholze–Weinstein (2013). Rests on the README's Summary and References.

## Not verifiable

- The seeded targets R4.4b ("The rigid Picard functor of a proper rigid space") and F1.17 ("Weak formal schemes, their reductions and their completions") carry no locator, so I checked their derivations from the cited sections instead.
- The other seeded targets lie in text this change does not touch or affect, and were not checked in this review of the change.
- Scholze–Weinstein 2013 §2.2, Grosse-Klönne's papers and the papers on weak formal schemes were not opened. No locator in the changed text depends on them; C03 suggests them only conditionally.

## Source issues

- none

## For the human reviewers

- Not tested: the five new sections (README lines 430–512, 1471–1523, 6318–6415) cite no source, so their wording could not be compared with any source text. The description says the weak-formal-scheme papers were not consulted.

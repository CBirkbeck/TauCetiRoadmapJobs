# Review of SchemeAndStackFoundations (pull request #8015 at 0a8d8fc)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 64 changed lines since `46c633c`. The one added section, §2.31 (universe invariance of sheaf cohomology), was checked against the previous review's remarks, the pinned Mathlib and Tau Ceti, the sections it needs, the consumer that cites it and the rules for a supplier addition. Changes are needed on one point: the pinned Tau Ceti now proves the isomorphism `Hⁿ(C, G) ≅ Hⁿ(C, G↑)` that §2.31 sets as its target (`CategoryTheory.Sheaf.H.uliftEquiv`), so the section must cite it and keep as its target only what the library lacks (naturality, connecting maps, pullback). There is one format note besides, and nothing is left for a human to decide.

## R01 (P2) — The pinned Tau Ceti already proves the isomorphism that §2.31 asks an implementer to prove

§2.31 says (line 7238) "Prove *H_ulift_iso*: the lift induces isomorphisms `Hⁱ(C, G) ≅ Hⁱ(C, G↑)` for every `i ≥ 0`", and its route (lines 7252–7271) builds that isomorphism from Čech acyclicity of `I↑` and a resolution by free sheaves. A new section may not state what Tau Ceti already has, and an implementer who follows this one reproves a library theorem by a second route.

At the pin (`cfcbe3f`), `TauCeti/CategoryTheory/Sites/SheafCohomology/ULift/CoefficientChange.lean` has `CategoryTheory.Sheaf.H.uliftEquiv : F.H n ≃+ ((sheafCompose J AddCommGrpCat.uliftFunctor).obj F).H n`, under the hypothesis of §2.31: by `TauCeti.CategoryTheory.preservesInjectiveObjects_sheafCompose_addCommGrpCat_uliftFunctor`, for a site with morphisms in `v`, a cover-dense functor from an essentially `v`-small category and a Grothendieck abelian lifted sheaf category, the lift preserves injectives (Baer's criterion), and a fully faithful exact functor that preserves injectives is bijective on `Ext`. `TauCeti/AlgebraicGeometry/Sites/Etale/ULift.lean` gives the instance for the small étale site (`AlgebraicGeometry.Scheme.preservesInjectiveObjects_sheafCompose_smallEtaleTopology_addCommGrpCat_uliftFunctor`). `uliftEquiv_apply` shows that this is the map §2.31 means, the one the lift induces on `Ext` groups after identifying the lifted constant sheaf `ℤ` with the constant sheaf. The library states neither naturality in `G`, nor compatibility with connecting maps, nor compatibility with `Sheaf.H.pullback`; these are what the consumer (DivisorClassesOnSurfacesOverFiniteFields §10.2) uses beyond the bare isomorphism.

The smallest change: say that the isomorphism is Tau Ceti's `CategoryTheory.Sheaf.H.uliftEquiv` (with the étale instance named), make the target of §2.31 that this isomorphism is natural in `G`, compatible with the connecting maps of short exact sequences and compatible with pullback in the sense already written, shorten the route to those three compatibilities (the paragraph on the inverse-image comparison and the last sentence stay; the Čech and resolution argument for the acyclicity of `I↑` goes, since the library has injectivity of `I↑` outright), and name the two declarations on the Needs line. §§2.2 and 2.5 and `exactAt_cechComplexFunctor_obj_obj_of_injective` then leave the Needs line unless the shortened route still uses them. The Checks stay as they are.

## N01 — The second Check uses §2.11, which the Needs line does not list

The Kummer sequence of the Check at line 7287 is §2.11's, and the Needs line (line 7273) lists §§2.1, 2.2 and 2.5. §2.11 is earlier in the layer and does not need §2.31, so it could be listed, or a sentence outside the Needs line could say that it is used by the Check only.

## Previous findings

- C01 — repaired: the route now has "the constant sheaf `ℤ`, like every sheaf with values in `u`, has a left resolution `P_•` by `u`-small direct sums of the sheaves `ℤ[U]`", with `Hⁱ(C, I↑)` computed as the cohomology of the lift of `Hom(P_•, I)`; the step is correct, and R01 makes it unnecessary.
- N01 — not repaired: "§2.1, §2.2, §2.5" on the Needs line, §2.11 in the Check; raised again as N01.

## Deferred findings

- D01 — resolved: the section is now §2.31, the next free id after main's §§2.26–2.30, and no other open pull request or board package adds §2.31.

## Verified sound

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| *H_ulift_iso*, bare isomorphism | pin: `Sheaf.H.uliftEquiv`, hypotheses side by side | §2.31: morphisms in `u`, essentially `u`-small dense subsite; pin: `Category.{v} C`, cover-dense `G`, `EssentiallySmall.{v} D`; same map by `uliftEquiv_apply` | already proved at the pin | R01 |
| naturality, δ, pullback clauses | search of both pins for lemmas on `Sheaf.H.uliftEquiv` | only `uliftEquiv` and `uliftEquiv_apply` exist; uses in `Fppf/Quasicoherent/TopologyComparison.lean` state none of the three | not in the library; stay as the target | R01 |
| degree 0 (Check 1) | one-point site, `G = ℤ` | `H⁰(G) = ℤ`, `H⁰(G↑) = ULift ℤ`; zero map not bijective | holds; Check discriminates | none |
| δ-compatibility (Check 2) | `(Spec ℝ)_ét`, `μ_2 → 𝔾_m → 𝔾_m` | `H¹(μ_2) = ℝ^×/ℝ^{×2} = ℤ/2` both sides (`H¹(𝔾_m) = 0`); `δ(−1) ≠ 0`; "lift, then zero" gives `0` | true and can fail | none |
| pullback square | `Spec ℂ → Spec ℝ`, `G = ℤ/2`, degree 1 | `ℤ/2 → 0` in both universes; closes through `f⁻¹(G↑) ≅ (f⁻¹G)↑` | holds | none |
| inverse-image comparison | generators `ℤ[U']`, `U'` in the subsite of `C'` | both sides the free sheaf on the image of `U'`; both functors keep `u`-small colimits | isomorphism for every `G` | none |
| route, repaired acyclicity step | one-object site of a `u`-small group `Γ` | `P_•` the bar resolution; `Hom(P_•↑, I↑)` is the lift of `Hom(P_•, I)`, exact in positive degrees | step correct | previous C01 repaired |
| degenerate cases | `X = ∅`; `G = 0` | all groups `0` on both sides | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.31 | §2.1 | yes | yes: `Sheaf.H.pullback` with the map of constant sheaves of a morphism of sites | own section |
| §2.31 | §2.2 | yes | yes: Čech-to-cohomology spectral sequence | own section; unneeded after R01 |
| §2.31 | §2.5 | yes | yes: `Hⁿ(C/U, F) = Hⁿ(U, F)` | own section; unneeded after R01 |
| DivisorClassesOnSurfacesOverFiniteFields §10.2 | SchemeAndStackFoundations §2.31 | yes, at this head | yes: connecting maps and pullback on the small étale site | consumer; also listed in its supplier contracts |

- Filed text: none found.
- Library declarations opened at the pins (9): Tau Ceti `Sheaf.H.uliftEquiv`, `uliftEquiv_apply`, `preservesInjectiveObjects_sheafCompose_addCommGrpCat_uliftFunctor` (`TauCeti/CategoryTheory/Sites/SheafCohomology/ULift/CoefficientChange.lean`), the étale instances (`TauCeti/AlgebraicGeometry/Sites/Etale/ULift.lean`), `Sheaf.H.pullback` (`.../SheafCohomology/Pullback.lean`), `exactAt_cechComplexFunctor_obj_obj_of_injective` (`.../Cech/Injective.lean`); Mathlib `Sheaf.H`, `sheafCompose`, `Sheaf.isGrothendieckAbelian_of_essentiallySmall`, `Scheme.AffineEtale`. Every name on the Needs line exists.
- Source locators: §2.31 cites no source and the diff flags no unverified locator. The seeded sample (§§0.4, 0.8, 0.9a, 0.17, 0.24, 1.23, 1.24, 1.25, 2.4, 2.6, 2.16, 2.23b, 4.4, 4.24, 5.13) lies in untouched text the change does not affect and was not re-checked.
- Placement and form: §2.31 ends Layer 2 after §2.30 and before `### Examples`; 64 insertions, no deletion; no list line or contents line added; no record line, gap wording, HTML comment or hidden character in the diff; no fingerprint change in this folder; `metadata.toml` unchanged (`core = true`); nothing changed outside the pull request's three folders and its record file.
- Automatic checks: dependency check `depcheck: 160 roadmaps, 1151 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 46c633c7ae03`; the worker's checks, with the targeted build and the supplier-gap check, passed. `Suggested.lean` is unchanged from `main` and elaborates with `sorry` as the only warning.
- Pull request's text: title and description agree with the head for this folder ("adds §E.8 and §2.31"; "Nothing else in SchemeAndStackFoundations changes"); the order among the pull requests that share the folder is stated.
- Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations, VirtualFundamentalClassPartII; nothing shared. No roadmap on main or at an open head states a universe comparison of sheaf cohomology other than §2.31 and its consumer; the owner of the bare isomorphism is the pinned Tau Ceti (R01).
- Downstream use: DivisorClassesOnSurfacesOverFiniteFields §10.2 universe comparison, 6 clauses: small étale site of `X` → Mathlib `smallEtaleTopology`, `AffineEtale`; `μ_(ℓⁿ)` → EtaleCohomologyFoundations §§0.9, F.1; lift → Mathlib `sheafCompose`, `AddCommGrpCat.uliftFunctor`; isomorphism → Tau Ceti `Sheaf.H.uliftEquiv`; compatibility with δ → §2.31; compatibility with pullback → §2.31 with §2.1.

Source independence: changed passages only; 1 passage (§2.31, 64 lines) compared with 5 texts (the module docstrings of Tau Ceti's `ULift/CoefficientChange.lean`, `Etale/ULift.lean`, `Pullback.lean`, `Cech/Injective.lean`, and §2.1 of this README); nothing shared beyond standard phrases; §2.31 cites no source; arrangement not compared (no layer added, removed or reordered).

Research link: §2.31 serves DivisorClassesOnSurfacesOverFiniteFields §10.2, which identifies the Kummer packages behind the Tate conjecture for divisors over finite fields (Tate 1966; Milne 1975) with Mathlib's étale cohomology taken one universe up; rests on this README's Layer 2 and the consumer's README.

Scope: mainstream mathematics — §2.31 is the coefficient-universe form of the invariance of cohomology under change of universe. SGA 4 presupposes it (Springer LNM 269, 1972; venue checked via Crossref). The Stacks project proves it for partial universes (Lemma 59.20.6, read in the cached book).

## Not verifiable

- SGA 4's own locator for the independence of cohomology from the universe: not fetched; the scope line rests on the Stacks book's Lemma 59.20.6, as in the previous review.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none

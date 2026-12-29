# Review of SchemeAndStackFoundations (pull request #9893 at 17cf8a3)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 85 changed lines since `10d011f`. The change is one supplier addition, §2.27 at the end of Layer 2: the Godement comparison with `Sheaf.H` is natural, compatible with connecting maps and compatible with pullback, on the Zariski and small étale sites. Both statements, the route, the five Checks and the nine library names were recomputed and opened at the pins, and they hold. Accepted with no finding and four small corrections, none blocking, the same four as the previous review of this head, which has not changed: the id §2.27 is added by three other open pull requests too; the étale half rests on a section only an open revision of this roadmap has, cited by a description; the text does not say which form of the Godement resolution it means; the Check over `𝔽₂` cannot see signs. One question for the author on the sign normalisation of `γ_n`. Nothing is left for a human to decide.

## C01 — §2.27 is also added by three other open pull requests, so the second to merge renumbers its addition and its citations

The pull requests for RankGapsOnThickCrosses (#7685: §2.27 is étale direct images along integral morphisms), TwistedBundlesAndHermitianPencilsPartV (#8268: generation along thickenings) and DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864: cohomology of henselian local rings) each add a §2.27 to this README, and the description has all three merge first. When this pull request is rebased, the section takes the next free id of Layer 2 and the citations of `SchemeAndStackFoundations §2.27` in FunctionFieldLeadingTermsPartIV (eight of them, for instance in its 5.12 and its supplier contracts) follow it. The heads of #7710, #7915, #8015, #8224, #8589 and #9165 also conflict with this one in this README; the description gives an order for #8015 and #8589 only, and for the others whichever merges later rebases.

## C02 — The étale half of §2.27 rests on a section this README does not contain, cited by a description no heading carries

The étale `γ_n`, the acyclicity of the étale Godement terms, the δ-functor property on the étale site and the projection map of the last clause are all taken from "the section of this layer on Godement cochains on the small étale site" (statement, lines 6897–6917; route, line 6940; *Needs:*, line 6948). Layer 2 has no such section at this head or on `main`. It is §2.28 at the head of the RankGapsOnThickCrosses pull request, where *etaleGodement_cohomology*, *etaleGodement_acyclic*, *etaleGodement_functorial* and *etaleGodement_pointSystem* state everything used, for any set of separably closed points meeting every point; the description puts that pull request first, so nothing is unowned. But a reader of this README finds no section of that name, and a *Needs:* line read mechanically sees no edge from §2.27 to it. After the rebase on that pull request, cite it by its id there (`§2.28`) in the *Needs:* line and in the text.

## C03 — The section does not say which form of the Godement resolution `G^•(F)` is, and uses both

"The Godement resolution obtained by iterating it" (line 6896) fits the cosimplicial complex (terms `G^{n+1}(F)`, alternating sums of cofaces) and §2.5's iterated-cokernel resolution, Tau Ceti's `TauCeti.Topology.godementResolution`. The first Check reads it as cosimplicial (the two cofaces `Γ(X, G(F)) ⇉ Γ(X, G²(F))`), as the étale section at the RankGapsOnThickCrosses head does; the last sentence of the route and the *Needs:* line read it as the iterated-cokernel form, and §2.5 already names that form's comparison `sheafH_iso_godement`. Both statements hold for either form (on a point with `F = ℤ`: `ℤ, 0, 0, …` against `ℤ, ℤ, ℤ, …` with differentials `0, id, 0, …`; both have `H⁰ = ℤ` and nothing above), so only clarity is at stake. Would either say that the statements hold for both forms, or fix §2.5's form on the Zariski site (so that `γ_n` is §2.5's `sheafH_iso_godement`) and the cosimplicial one on the étale site.

## C04 — The second Check, over `𝔽₂`, cannot tell the Godement complex from the unsigned sum of cofaces

In the cosimplicial form on a point every term is `F` and the differential out of degree `n` is the signed sum of `n + 2` identities, `0, id, 0, …`; without signs it is multiplication by `n + 2`, the same map over `𝔽₂`. "`γ_0` is the identity" also holds for every isomorphism of a two-element group. With `ℤ` the unsigned complex starts with multiplication by `2` and has `H⁰ = 0`, while the Godement complex has `H⁰ = ℤ`. Would use `ℤ` in place of `𝔽₂` (line 6959).

## Questions for the author

- On the Zariski site `γ_n(F)` is defined as "the isomorphism induced by any map over `F` from `G^•(F)` into an injective resolution" (lines 6899–6901). That leaves implicit the identification of `H^n(Γ(X, I^•))` with `Sheaf.H F n`, which at the pin is `Ext^n(ℤ_X, F)` with connecting map the Yoneda product with the class of the extension (Mathlib `CategoryTheory.Sheaf.H.δ`). Is the identification meant to be normalised so that the snake connecting map of `0 → Γ(I′^•) → Γ(I^•) → Γ(I″^•) → 0` goes to `H.δ` exactly, not up to `(−1)^n`? The route's last step before "For pullback" assumes it. An isomorphism of δ-functors that is the identity in degree `0` exists and is unique, so the statement is safe if `γ_n` is defined as that one; I did not compute which sign the naive identification gives against Mathlib's convention, which is why this is a question.

## Previous findings

The previous review of this head had no finding. Its four small corrections are the four above; the head has not changed since, so none is repaired.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `γ_n`, identity in degree 0 | `X = ∅`; one-point space, `F = ℤ` | empty product `0`, all groups `0`; point: cokernel form `ℤ,0,…`, cosimplicial `ℤ,ℤ,…` with `d = 0, id, …`; `H⁰ = ℤ`, `H^{>0} = 0` both | holds | none |
| *godement_comparison_natural* (δ) | `ℙ¹_k`, `0 → O(−2) → O(−1) → k(p) → 0` | `H⁰(O(−1)) = 0 = H¹(O(−1))`, so `δ : k → H¹(O(−2)) = k` is an isomorphism on both sides | holds | none |
| same, wrong model `(−1)^n γ_n` | same sequence | natural, identity in degree 0, sends `δ(1)` to `−δ(1) ≠ δ(1)` for `char k ≠ 2` | the δ law excludes it | question |
| Route: horseshoe correction | maps into split `I′ → I → I″` | homotopy `h : G(F)^n → I″^{n−1}`, `h⁰ = 0`, lifts along the split surjection; second homotopy extends along `G(F′) ↪ G(F)` since `I′^{n−1}` injective and lands in `I′`, so the composite to `I″` is unchanged | holds | none |
| Route: `Γ` keeps the Godement sequence exact | `0 → G^n(F′) → G^n(F) → G^n(F″) → 0` | exact as sheaves (`G` exact); `H¹(G^n(F′)) = 0`, so sections are exact | holds | none |
| Route: `G` exact on the étale site | `p : Spec ℂ → Spec ℝ`, `U = Spec ℂ` | lifts of `p` to `U`: 2; sections of `p_*A` over `U`: `A²`; sectionwise exact, so products stay exact | holds | none |
| *godement_comparison_pullback* | `Spec ℂ → Spec ℝ`, `F = ℤ/2`, `P_ℂ = {id}`, `P_ℝ ∋ f∘id` | `Sheaf.H¹`: `ℤ/2 → 0`; Godement side: target `H¹ = 0`; degree 0: identity of `ℤ/2` on both | holds | none |
| same, by universality | `Sheaf.H(−) n` effaceable, `f^{-1}` exact | both composites δ-maps (`pullback_δ` at the pin); degree 0 both restriction (`equiv₀_pullback_sheafPullback`) | equal | none |
| Tau Ceti composite, direction | `rightDerivedΓIsoGodement`, `moduleCohomologyForgetComparison` | first: `RⁿΓ ≅ H^n(Γ(Godement))`; its inverse, forget, then `RⁿΓ ⋙ forget ≅ functorH n`: Godement cohomology → `Sheaf.H` | as the route says | none |
| Check 1 | `Spec 𝔽_p`, étale, `F = ℤ` | each `p` has 1 lift to `X`; `Γ(G(ℤ)) = ∏_P ℤ`; equaliser `ℤ = Sheaf.H ℤ 0` | true | none |
| Check 2 | point, `𝔽₂` and `ℤ` | signed `d_n`: `0, id, …`; unsigned `(n+2)·id`: equal over `𝔽₂`; over `ℤ` unsigned `H⁰ = 0` against `ℤ` | true, blind to signs | C04 |
| Check 3 | point, `×2 : ℤ → ℤ`, `h(1) = 1 ∈ ℚ` | retraction needs `2m = 1`, none in `ℤ`; `m ↦ m/2` extends `h` | true | none |
| Check 4 | `U ⊂ X` open; `f = id` | skyscraper at `x ∉ U` has no sections over opens of `U`; `∏_{x∈X} → ∏_{x∈U}` is restriction; identity for `f = id` | true | none |
| Check 5 | `Spec Ω → Spec k`, `P_k = {Spec Ω′ → Spec k}`, `Ω′ ≠ Ω` | `f ∘ id_Ω ∉ P_k`: no factor to project onto | true | none |
| The étale Godement section cited | this head; the RankGapsOnThickCrosses head | here: no such heading; there: §2.28, cosimplicial form, δ-isomorphism, acyclic, functorial, point systems | only an open revision has it | C02 |
| The id §2.27 | heads of #7685, #8268, #8864 | three other sections numbered 2.27 | collision | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.27 | this roadmap §2.1 | yes | yes: `Sheaf.H.pullback` with its constant-sheaf map, `pullback_δ`, degree-0 restriction | no other roadmap is cited |
| 2.27 | this roadmap §2.5 | yes | yes: flasque Godement terms, flasque sheaves acyclic, `sheafH_iso_godement` | iterated-cokernel form (C03) |
| 2.27 | this roadmap, "the section of this layer on Godement cochains on the small étale site" | not at this head; §2.28 at the RankGapsOnThickCrosses head | yes | C02 |

- Changed passages: 1 section, 85 added lines, read in full; placed after §2.26 and before Layer 2's Examples with the next free id at the merge base; no list line added; no hidden character, HTML, gap wording or record line in the added lines; no source locator.
- Library declarations opened at the pins: 9 (Mathlib `CategoryTheory.Sheaf.H` in `CategoryTheory/Sites/SheafCohomology/Basic.lean`, `AlgebraicGeometry.Scheme.pointSmallEtale` in `AlgebraicGeometry/Sites/EtalePoint.lean`, `CategoryTheory.GrothendieckTopology.Point.skyscraperSheafFunctor` in `CategoryTheory/Sites/Point/Skyscraper.lean`; Tau Ceti `godementResolution`, `rightDerivedΓIsoGodement` in `Topology/Sheaves/Cohomology/Godement/Basic.lean`, `moduleCohomologyForgetComparison` in `Topology/Sheaves/Cohomology/Forget.lean`, `Sheaf.H.pullback`, `pullback_δ`, `equiv₀_pullback_sheafPullback` in `CategoryTheory/Sites/SheafCohomology/Pullback.lean`).
- Ownership: a search of the roadmaps on `main` and at the open heads for the Godement comparison with connecting maps or δ-functors finds only this pull request's consumer; TopologicalSheafCohomology owns the `R`-linear comparison and consumes §2.5; §2.5 has the isomorphism but not its naturality, δ- or pullback-compatibility.
- Automatic checks, rerun: `depcheck: 168 roadmaps, 1180 edges, 0 problem(s)`; `sections: 0 finding(s) against 10d011f5fe4c`; `lake env lean` on `Suggested.lean` (unchanged by the pull request): exit 0, 66 warnings, all `declaration uses sorry`.
- Seeded sample: none of the 15 sampled targets lies in the changed lines or is cited by them.
- Pull request text: "new sections at the end of a layer … nothing else in those folders changes" is true of this folder: nothing removed or renumbered, no Lean declaration changed.
- Fingerprints: no unit of this folder changes fingerprint; no record file is needed.
- Filed text: none found.

Downstream use: FunctionFieldLeadingTermsPartIV 5.12 (c) and (h), "the Godement comparison is an isomorphism of δ-functors compatible with pullback", 4 clauses: étale isomorphism, δ, identity in degree 0, for any point system → §2.28 at the RankGapsOnThickCrosses head; étale compatibility with pullback → §2.27; Zariski isomorphism natural → Tau Ceti `rightDerivedΓIsoGodement`, `moduleCohomologyForgetComparison`; its compatibility with connecting maps and pullback → §2.27 read for §2.5's form (C03).

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII (the list by results is empty), and by object TopologicalSheafCohomology and the étale Godement section at the RankGapsOnThickCrosses head; nothing in §2.27 is shared with the first three; TopologicalSheafCohomology owns the `R`-linear comparisons and cites §2.5; the comparison with `Sheaf.H`, its naturality and its δ- and pullback-compatibility are owned here.

Source independence: 1 passage group compared with 1 source (changed passages only: the statement, route and Checks of §2.27 against Stacks, Section 20.30 (0FKR)), none shared; largest share: none, the change has no source locator; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: §2.27 serves FunctionFieldLeadingTermsPartIV 5.12 (c) and (h), which carry `Ш` and Lie-bundle cohomology computed on Godement cochains to Mathlib's `Sheaf.H`, toward the Birch–Swinnerton-Dyer formula over global function fields via Kato and Trihan's theorem; this rests on the consumer's README.

Scope: mainstream mathematics — the foundations this roadmap builds on include EGA IV (Publ. Math. IHÉS 28, 1966; venue verified from the masthead of the Numdam copy). The comparison of a canonical flasque (Godement) resolution with derived-functor cohomology as δ-functors, and pullback by universality, are Grothendieck, Tôhoku Math. J. (2) 9 (1957); the venue was verified at the Project Euclid landing page of its DOI. No statement rests on a manuscript of the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The sign with which the naive identification of `H^n(Γ(X, I^•))` with `Ext^n(ℤ_X, F)` meets Mathlib's `H.δ`: not computed (see the question).

## Source issues

- none

## For the human reviewers

- none

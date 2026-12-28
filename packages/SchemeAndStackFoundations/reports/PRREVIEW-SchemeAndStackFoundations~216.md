# Review of SchemeAndStackFoundations (pull request #9893 at 17cf8a3)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 85 changed lines since `10d011f`. The change is one supplier addition, §2.27, at the end of Layer 2. It covers the naturality of the Godement comparison with `Sheaf.H` and its compatibility with connecting maps and with pullback, on the Zariski and small étale sites. Both statements are correct as stated: the horseshoe correction, the universal-δ-functor argument, the five Checks and the nine library names were checked at the pins. Accepted with no finding and four small corrections, none blocking: the id §2.27 is also added by three other open pull requests; the étale half rests on a section that only an open revision of this roadmap adds, and that section is cited by a description; the text does not say which Godement resolution it means; and the Check over `𝔽₂` cannot see the signs. Nothing is left for a human to decide.

## C01 — §2.27 is also added by three other open pull requests, so the second to merge renumbers its addition and its citations

The pull requests for RankGapsOnThickCrosses (#7685, §2.27 on étale direct images along integral morphisms), TwistedBundlesAndHermitianPencilsPartV (#8268, §2.27 on generation along thickenings) and DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864, §2.27 on cohomology of henselian local rings) each add a §2.27 to this README. CrystalsAndSyntomicWindowsPartVI already cites the first of these by that number. The description has all three merge first. So when this pull request is rebased, this section takes the next free id of Layer 2, and the eight citations of `SchemeAndStackFoundations §2.27` in FunctionFieldLeadingTermsPartIV follow it. The heads for RankGapsOnThickCrossesPartII (#7710), TwistedBundlesAndHermitianPencilsPartII (#7915), TwistedBundlesAndHermitianPencilsPartIV (#8224) and ResolutionInPositiveCharacteristicPartVI (#9165) also conflict with this one in this README, and the description gives no order for them; whichever merges later rebases.

## C02 — The étale half of §2.27 rests on a section this README does not contain, cited by a description that no heading carries

Several parts of §2.27 are taken from "the section of this layer on Godement cochains on the small étale site": the étale `γ_n`, the acyclicity of the étale Godement terms, the δ-functor property on the étale site, and the projection map of the last clause. That section is cited in the statement (lines 6897–6917), the route (line 6940) and the *Needs:* line (line 6948). Layer 2 has no such section, either here or on `main`. It is §2.28 at the head of the RankGapsOnThickCrosses pull request (#7685), and there it states everything used: *etaleGodement_cohomology*, *etaleGodement_acyclic* and *etaleGodement_functorial*, extended by *etaleGodement_pointSystem* to any set of separably closed points that meets every point. The description puts that pull request first, so nothing is unowned. But a reader of this README finds no section of that name, and the tools that schedule from *Needs:* lines see no edge from §2.27 to it; written as an id, it would be reported as never defined at this head. After rebasing on that pull request, cite the section by its id there (`§2.28`), on the *Needs:* line and in the text.

## C03 — The section does not say which Godement resolution `G^•(F)` is, and its text uses both

"The Godement resolution obtained by iterating it" (line 6896) fits two complexes. One is the cosimplicial complex with terms `G^{n+1}(F)` and alternating sums of cofaces. The other is §2.5's iterated-cokernel resolution, Tau Ceti's `TauCeti.Topology.godementResolution`. The first Check reads it as the cosimplicial one (the two cofaces `Γ(X, G(F)) ⇉ Γ(X, G²(F))`). The closing sentence of the route and the *Needs:* line read it as the iterated-cokernel one on the Zariski site, and so does FunctionFieldLeadingTermsPartIV 5.12 (h), which cites §2.27 for Tau Ceti's composite. Both statements hold for either complex; on a point with `F = ℤ` the two give `ℤ, 0, 0, …` and `ℤ, ℤ, ℤ, …` with differentials `0, id, 0, …`, and both have `H⁰ = ℤ` and nothing above. So only clarity is at stake. Two possible repairs: say that both statements hold for either form, as the section on étale Godement cochains does for its two forms; or fix §2.5's resolution on the Zariski site (`γ_n` is then §2.5's `sheafH_iso_godement` over `X`) and the cosimplicial one on the étale site.

## C04 — The second Check, over `𝔽₂`, cannot tell the Godement complex from the unsigned sum of cofaces

Read for the cosimplicial complex: on a point every term is `F`, and the differential out of degree `n` is the signed sum of `n + 2` identities, so `0, id, 0, …`. Without the signs it would be multiplication by `n + 2`, which over `𝔽₂` is the same map. Also, "`γ_0` is the identity" holds for any isomorphism. With coefficients `ℤ`, the unsigned version starts with multiplication by `2` and has `H⁰ = 0`, while the Godement complex has `H⁰ = ℤ`. Would use `ℤ` in place of `𝔽₂` (line 6959).

## Previous findings

The previous review of this folder, of a different change (pull request #9800, which adds a §3.9), had no finding. Its three format notes concern that §3.9, which this head does not contain, so they do not apply here.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `γ_n`, identity in degree 0 | `X = ∅`, both sites | `G(F)` = empty product = `0`; `Γ = 0`; `Sheaf.H = 0` in every degree | holds | none |
| `γ_n` on the étale site | `X = Spec k`, `k` separably closed, `P = {id}` | Godement: `F, F, F, …`, `d = 0, id, 0, …`: `H⁰ = F`, `H^{>0} = 0`; `Sheaf.H`: `F`, then `0` | holds | none |
| *godement_comparison_natural* (δ) | `ℙ¹_k`, `0 → O(−2) → O(−1) → O_p → 0` | `Sheaf.H`: `H⁰(O(−1)) = 0`, `δ : k → H¹(O(−2)) = k` iso, `H¹(O(−1)) = 0`; Godement side: same sequence, `δ` iso | holds | none |
| same, wrong model | `γ′_n = (−1)^n γ_n` | natural, iso, identity in degree 0, but sends `δ` to `−δ`; excluded for `char ≠ 2`; equals `γ` in characteristic 2 | the law pins `γ` | none |
| *godement_comparison_pullback* | `Spec ℂ → Spec ℝ`, `F = ℤ/2`, `P_ℝ` = two `ℂ`-points, `P_ℂ = {id}` | `Sheaf.H¹`: `ℤ/2 → 0`, zero; Godement: projection onto factor `f∘id`, `H¹`: `ℤ/2 → 0`, zero; degree 0: identity both sides | holds | none |
| Route: étale skyscraper sections | `p : Spec ℂ → Spec ℝ`, `U = Spec ℂ` | lifts of `p` to `U`: 2 (id, conjugation); Mathlib's skyscraper: product over the fibre, `A²`; the route says `A²` | holds | none |
| Route: horseshoe correction | comparison maps into split `I′ → I → I″` | homotopy lifts along split `I → I″`; extends along `G(F′) → G(F)` by injectivity of `I′`; `h⁰ = 0` keeps the augmentation | holds | none |
| Route: pullback by universality | `Sheaf.H(−) n` effaceable; `f^{-1}` exact | both composites are δ-maps; degree 0: restriction (`equiv₀_pullback_sheafPullback`); so they are equal | holds | none |
| Check 1 | `Spec 𝔽_p`, `P` all geometric points, `F = ℤ` | each `p` has one lift to `X`: `Γ(G(ℤ)) = ∏_P ℤ`; equaliser `ℤ = Sheaf.H ℤ 0` | true | none |
| Check 2 | point, `𝔽₂` | `d_n = (n+2)·id = 0, id, …`: `H⁰ = 𝔽₂`, `H^{>0} = 0`; unsigned is the same over `𝔽₂`; unsigned over `ℤ`: `H⁰ = 0` | true, cannot see the signs | C04 |
| Check 3 | point, `×2 : ℤ → ℤ`, `h(1) = 1 ∈ ℚ` | a retraction needs `2m = 1`, none in `ℤ`; `m ↦ m/2` extends `h` | true | none |
| Check 4 | open `U ⊂ X`, Zariski | skyscraper at `x ∉ U` restricts to `0` on `U`; `∏_X F_x → ∏_U F_x` = restriction of sections of `G_X(F)` | true | none |
| Check 5 | `Spec Ω → Spec k`, `P_k = {Spec Ω′ → Spec k}`, `Ω′ ≠ Ω` | `f ∘ id_Ω ∉ P_k`: no factor to project onto | true | none |
| The cited étale Godement section | this head; RankGapsOnThickCrosses head | here: no heading on it; there: §2.28 with *_cohomology* (δ-iso), *_acyclic*, *_functorial*, *_pointSystem* | provided only by an open revision | C02 |
| The form of `G^•(F)` | point, `F = ℤ` | cokernel form `ℤ, 0, 0, …`; cosimplicial `ℤ, ℤ, …`, `d = 0, id, …`; both `H⁰ = ℤ`, `H^{>0} = 0` | true under both readings | C03 |
| The id §2.27 | heads of #7685, #8268, #8864 | three different §2.27s; CrystalsAndSyntomicWindowsPartVI cites #7685's | collision | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.27 | this roadmap §2.1 | yes (this head) | yes: `Sheaf.H.pullback`, `pullback_δ`, `equiv₀_pullback_sheafPullback` | an exact inverse image with its constant-sheaf comparison |
| 2.27 | this roadmap §2.5 | yes | yes: flasque Godement terms, flasque acyclicity | iterated-cokernel form (C03) |
| 2.27 | this roadmap, "the section of this layer on Godement cochains on the small étale site" | not here; §2.28 at the RankGapsOnThickCrosses head | yes, for any separably closed point set meeting every point | C02 |

- Changed passages: 1 section (85 added lines, 0 removed) read in full. It is placed after §2.26 and before Layer 2's Examples, with the next free id at the merge base. No list line was added, and the added lines contain no hidden character, HTML, gap wording or record line.
- Library declarations opened at the pins: 9. Mathlib `CategoryTheory.Sheaf.H` (`Sites/SheafCohomology/Basic.lean`), `AlgebraicGeometry.Scheme.pointSmallEtale` (`AlgebraicGeometry/Sites/EtalePoint.lean`, field in the scheme's universe) and `CategoryTheory.GrothendieckTopology.Point.skyscraperSheafFunctor` (`Sites/Point/Skyscraper.lean`, product over the fibre). Tau Ceti `TauCeti.Topology.godementResolution`, `TauCeti.Topology.rightDerivedΓIsoGodement`, `TauCeti.Topology.moduleCohomologyForgetComparison` (both natural isomorphisms of functors; neither treats connecting maps), `CategoryTheory.Sheaf.H.pullback` and `CategoryTheory.Sheaf.H.pullback_δ`.
- Ownership search: no roadmap on `main` or at an open head states the compatibility of the Godement comparison with connecting maps or with `Sheaf.H.pullback`. The étale section's *etaleGodement_functorial* gives functoriality of the complexes only. TopologicalSheafCohomology §0.1 states δ-compatible comparisons for `R`-linear derived sections and consumes §2.5.
- Automatic checks, rerun: `depcheck: 166 roadmaps, 1162 edges, 0 problem(s)`; `sections: 0 finding(s) against 10d011f5fe4c`. `lake env lean` on `Suggested.lean` (unchanged by the pull request): exit 0, 66 warnings, all `declaration uses sorry`.
- Seeded sample: none of the 15 sampled targets lies in the changed lines or is cited by them. The change has 0 source locators.
- Pull request text: the description says the additions to this folder are new sections at the end of a layer and that nothing else changes, which is true; nothing is removed or renumbered and no Lean declaration changes.
- Fingerprints: no unit of this folder changes fingerprint; no record file is needed.
- Filed text: none found.

Downstream use: FunctionFieldLeadingTermsPartIV 5.12 (c) and (h), "the Godement comparison is a δ-isomorphism compatible with pullback", 4 clauses: the étale isomorphism, δ, identity in degree 0, independent of points → §2.28 at the RankGapsOnThickCrosses head (*_cohomology*, *_pointSystem*); étale compatibility with pullback along `Spec K_v → Spec K` → §2.27, for the sets of all geometric points with algebraically closed fields; on the Zariski site, Tau Ceti's composite natural → `rightDerivedΓIsoGodement`, `moduleCohomologyForgetComparison`; that composite compatible with connecting maps and pullback → §2.27 when read for §2.5's resolution (C03).

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII (the lists by vocabulary; the list by results is empty), and, by object, TopologicalSheafCohomology and the étale Godement section at the RankGapsOnThickCrosses head. Nothing in §2.27 is shared with the first three. TopologicalSheafCohomology owns the `R`-linear comparisons and consumes §2.5. The Godement comparison with `Sheaf.H` and its naturality, δ- and pullback-compatibility are owned here (§§2.5 and 2.27), and so are the étale Godement cochains (§2.28 at that head).

Source independence: 1 passage group compared with 1 source (changed passages only: the statement, route and five Checks of §2.27, against Stacks Section 20.30 (0FKR), its Godement resolution), none shared; largest share: none, since the change cites no source locator. The arrangement was not compared because no layer is added, removed or reordered.

Research link: §2.27 serves FunctionFieldLeadingTermsPartIV 5.12 (c) and (h). Those clauses carry `Ш` and the Lie-bundle cohomology, computed on Godement cochains in the formal library, to Mathlib's `Sheaf.H`, toward the Birch–Swinnerton-Dyer formula over global function fields, which that roadmap obtains through the theorem of Kato and Trihan. This rests on the consumer's README.

Scope: mainstream mathematics — the foundations this roadmap builds on include EGA IV (Publ. Math. IHÉS 28, 1966; venue verified from the masthead of the Numdam copy). The comparison of a canonical flasque (Godement) resolution with derived-functor cohomology as δ-functors, and pullback by universality, are Grothendieck, Tôhoku Math. J. (2) 9 (1957); the venue was verified at the Project Euclid landing page of its DOI. No statement rests on a manuscript of the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Grothendieck 1957 (Tôhoku Math. J.): the DOI's Project Euclid page offers no PDF, so only the venue was checked. It is used for the `Scope:` line only.

## Source issues

- none

## For the human reviewers

- none

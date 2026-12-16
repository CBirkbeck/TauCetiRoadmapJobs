# Review of LocallyAnalyticRepresentationsOfLocalGroups (pull request #4856 at 86a2d65)

**Verdict:** accepted

**Summary.** An incremental re-review of 115 changed lines since `63d529e`. Five of the six supplier gaps the roadmap carried are closed: two become citations of three units of LocallyAnalyticDistributions §0.0 that are on main and state what is used, and three are now derived inside 6.3 and 8.2 by extension of scalars from SmoothRepresentationsOfLocalGroups SR.0.4, SR.2.2, SR.3.1 and SR.5.2; both derivations were checked step by step and the characters recomputed. No finding remains. Accepted with two small corrections and no format note, none blocking: the description still does not say what the pull request does in this folder, and one gap inherited from main (the ordered character map) stays declared. Nothing is left for a human to decide.

## C01 — The description does not say what the pull request changes in this roadmap

A reader who comes to the pull request for this roadmap cannot learn from its text what happened to it: the description names the roadmap only in the generated list of shared folders, and its section "Gaps that stay declared" does not list the one contract this roadmap keeps. Against main the README now closes six of its seven gap declarations, cites SR.5.2 (a section it did not use before) and changes the statement of 8.2, which now includes the two Jacquet modules of I_sm(φ).

A sentence that would be right, under "Citations in 28 consumer roadmaps" (the counts in that heading and in the title are the author's to recompute): "In LocallyAnalyticRepresentationsOfLocalGroups, kostant-split-reductive becomes a citation of ArithmeticLocallySymmetricSpaces' new §ALS.4.14; barrelled-banach-steinhaus and compact-type-tensor become citations of LocallyAnalyticDistributions §0.0 (*Barrelled spaces*, *Banach–Steinhaus for barrelled spaces*, *Exactness of the compact-type completed tensor*), on main; finite-length-finite-coefficients is derived in 6.3, and generic-principal-series-finite-coefficients and principal-series-jacquet-finite-coefficients in 8.2, by extension of scalars from SmoothRepresentationsOfLocalGroups SR.0.4, SR.2.2, SR.3.1 and SR.5.2. Its contract ordered-character-map stays declared; `Suggested.lean` is unchanged."

## C02 — One supplier gap that the roadmap has on main stays declared

The roadmap still asks SmoothRepresentationsOfLocalGroups for the ordered character map of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin, Lemma 3.22 (the morphisms 𝒥_w, the identity 𝒥_(w_2) ∘ p_u = 𝒥_(w_1) and the injective map θ), in the route and the *Needs:* line of 8.8 (lines 1268, 1270), the Layer 8 dependencies (line 1369) and the "must provide" paragraph of the supplier contracts (line 1715). It is on main already and this pull request does not add it, so it does not block. The same repair as for the others would close it: state it in SmoothRepresentationsOfLocalGroups as a new unit at the end of SR.3.2, whose subject it is, and cite that unit; or, since the statement is written for the unnormalised twist η of GL_n(L) used only here, state it in Layer 8 of this roadmap with SR.3.2 (*bernstein-centre-blocks*) in its *Needs:* line.

## Previous findings

The previous report had no finding; its two small corrections are accounted for here.

- C01 — not repaired: the live description names this roadmap only in the generated list of shared folders (written again as C01, with the text brought up to this head).
- C02 — partly repaired: five of the six contracts are closed; "What SmoothRepresentationsOfLocalGroups must provide (gap:ordered-character-map)" remains at line 1715 (written again as C02).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 8.2, J_(N⁻)(I_sm(φ)) ≅ ⊕_w w(φ)η | exponents for general n; n = 2 | δ_(B⁻)^(−1/2)η: (n+1−2i)/2 + (i−1) = (n−1)/2. Normalised pieces wχ, χ = φ·abs-det^((n−1)/2); times δ_(B⁻)^(1/2) gives w(φ)η. n = 2: (φ_2·abs, φ_1)·(abs⁻¹, abs) = (φ_2, φ_1·abs) = s(φ)η | holds |
| 8.2, J_N(I_sm(φ)) ≅ ⊕_w w(φ)ηδ_B | general n; n = 2 against 7.4's smooth Check | ηδ_B = δ_B^(1/2)·abs-det^((n−1)/2), so unnormalised pieces δ_B^(1/2)wχ = w(φ)ηδ_B; 7.4 with δ = φη needs φηδ_B in J_N: present (w = 1) | holds |
| 8.2, n! distinct characters; irreducibility over Ē | generic φ; non-example φ_1 ⊠ φ_1·abs; n = 1 | distinct iff φ_i ≠ φ_j: genericity excludes ratio 1. One-term segments linked iff ratio abs^(±1): excluded both ways since i ≠ j is unordered. Non-example: ratio abs, linked, reducible. n = 1: one character | holds |
| 8.2, End = E and I_sm(φ) ≅ I_sm(w(φ)) | dimension count; first adjointness with σ = w(φ)η | End_E ⊗ Ē injects into End_Ē = Ē, so dim ≤ 1. Hom_G(I_sm(φ), Ind w(φ)η) = Hom_T(J_(N⁻), w(φ)η) ≠ 0; nonzero map of irreducibles over Ē | holds |
| 6.3, finite length of unnormalised induction over E | chain argument; E = ℚ_p, trivial π_P of T ⊂ GL_2 | (ℂ ⊗ V)^U = ℂ ⊗ V^U (flat), so admissible; Howe then SR.3.1 (1) on δ^(−1/2)-twist; length_E ≤ length_ℂ. GL_2: length 2 over both (1, St) | holds |
| Contract for §0.0 *Barrelled spaces*, *Banach–Steinhaus* | supplier (ii), (iii) and its Check on K^(I), I uncountable | contract: lattice barrelledness implied by `BarrelledSpace`, held by Banach, Fréchet, compact type, stable under inductive limits = supplier (ii), (iii); converse fails on K^(I), not claimed here | faithful |
| Contract for §0.0 *Exactness of the compact-type completed tensor* | supplier (b) | contract: right map strict surjection, left map continuous injection onto closed kernel = supplier (b); no homeomorphism-onto-image claimed on either side | faithful |

The rows for the untouched statements stand as in the previous review, of `63d529e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | LocallyAnalyticDistributions §0.0 *Barrelled spaces* | yes, on main | yes: barrelled in the lattice sense, comparison with `BarrelledSpace` | |
| 0.2, 0.3, 0.5 | LocallyAnalyticDistributions §0.0 *Banach–Steinhaus for barrelled spaces* | yes, on main | yes: pointwise bounded ⟹ equicontinuous for a barrelled source, lattice form and Mathlib form | supplier's consumer line names §§0.2, 0.3, 0.5 |
| 0.9, 1.5 | LocallyAnalyticDistributions §0.0 *Exactness of the compact-type completed tensor* | yes, on main | yes: functoriality (a), exactness (b), over a finite extension of ℚ_p | supplier's consumer line names §§0.9, 1.5 |
| 0.2 | CompletedCohomologyPartII F.4 | yes, on main | yes: V-valued locally analytic functions, locally analytic vectors, orbit maps | unchanged citation |
| 0.2 | PadicLocalLanglandsForGL2Qp §0.1 | yes, on main | yes: compact-type and nuclear duality of the function and distribution spaces | unchanged citation |
| 0.2 | SmoothRepresentationsOfLocalGroups SR.0.1 *is-smooth* | yes | yes: smoothness over any coefficient ring | unchanged citation, used by an example |
| 0.2 | ReductiveGroups Layer 1 | yes, on main | yes: representations as comodules | unchanged citation, used by an example |
| 0.3 | CompletedCohomologyPartII F.4 | yes, on main | yes: the differentiated Lie algebra action on locally analytic vectors | unchanged citation |
| 0.3 | ReductiveGroups Layer 2 | yes, on main | yes: Lie algebra and differential of an algebraic action | unchanged citation, used by an example |
| 0.9 | PadicLocalLanglandsForGL2Qp §0.1 | yes, on main | yes: the analytic tensor comparison on compact manifolds, charts | unchanged citation |
| 1.5 | PadicLocalLanglandsForGL2Qp §0.1 | yes, on main | yes: D(H, L) Fréchet–Stein for compact H, analytic tensor comparison | unchanged citation |
| 1.5 | LocallyAnalyticDistributionsPartII §1.4, §1.5 | yes, on main | yes: Fréchet–Stein algebras and coadmissible modules; the radius algebras D_r | unchanged citation |
| 6.3 | SmoothRepresentationsOfLocalGroups SR.0.4 *coefficient-change* | yes | yes: base change functor; invariants commute with flat base change | |
| 6.3 | SmoothRepresentationsOfLocalGroups SR.2.1 *induction-in-stages* | yes | yes | unchanged citation |
| 6.3 | SmoothRepresentationsOfLocalGroups SR.2.2 *parabolic-induction* | yes | yes: unnormalised functor over every A, compatible with base change | |
| 6.3 | SmoothRepresentationsOfLocalGroups SR.3.1 *finite-length* | yes | yes: (1) induction of admissible finite length, (2) Howe, complex coefficients | used over ℂ only, as the route says |
| 7.5 | OverconvergentAutomorphicForms §0.6 | yes, on main | yes: the Jacquet module of a locally analytic representation and its left exactness | unchanged citation; the changed Check cites 8.2 beside it |
| 8.1 | SmoothRepresentationsOfLocalGroups SR.0.4 *smooth-character*, SR.2.2 *modulus-character* | yes | yes: smooth characters over any A; modulus character with q⁻¹ ∈ A | unchanged citations |
| 8.1 | ReductiveGroups Layer 7 | yes, on main | yes: Borel subgroups, tori, Weyl group of the split group | unchanged citation |
| 8.2 | SmoothRepresentationsOfLocalGroups SR.0.4 *coefficient-change* | yes | yes | |
| 8.2 | SmoothRepresentationsOfLocalGroups SR.2.1 | yes | yes: smooth induction | unchanged citation |
| 8.2 | SmoothRepresentationsOfLocalGroups SR.2.2 *jacquet-module* | yes | yes: coinvariants, commute with base change | |
| 8.2 | SmoothRepresentationsOfLocalGroups SR.2.2 *parabolic-induction* | yes | yes | |
| 8.2 | SmoothRepresentationsOfLocalGroups SR.2.2 *principal-series-jacquet* | yes | yes: Weyl-conjugate filtration over ℂ, split for regular χ | B⁻ is a Borel of the split group |
| 8.2 | SmoothRepresentationsOfLocalGroups SR.2.2 *first-adjointness* | yes | yes: unnormalised form over any commutative A | used over E and Ē |
| 8.2 | SmoothRepresentationsOfLocalGroups SR.5.2 *modular-generic-segments* | yes, on main and at this head | yes: products of pairwise unlinked segments irreducible, characteristic zero included, algebraically closed coefficients | applied over Ē |
| 8.8 | SmoothRepresentationsOfLocalGroups SR.0d.2 *central-ext-vanishing*, SR.3.2 *bernstein-centre-blocks* | yes | yes | unchanged citations; the gap is C02 |
| Layer 0 Dependencies | ReductiveGroupsPartII RG2.0.2; ReductiveGroups Layers 1–2; LocallyAnalyticDistributions §0.0, §0.2; LocallyAnalyticDistributionsPartII §1.1; PadicLocalLanglandsForGL2Qp §0.1; CompletedCohomologyPartII F.4; SmoothRepresentationsOfLocalGroups SR.0.1 | yes, each heading present | yes: the list repeats the *Needs:* items of 0.1–0.9, with the three §0.0 units named | only the gap words left the line |
| Layer 1 Dependencies | PadicLocalLanglandsForGL2Qp §0.1; LocallyAnalyticDistributions §0.0, §0.2; SmoothRepresentationsOfLocalGroups SR.0.4, SR.0d.2; ReductiveGroups Layer 1, §10B; ReductiveGroupsPartII RG2.0.2; LocallyAnalyticDistributionsPartII §§1.3–1.5; LieHighestWeight Layers 7, 9 | yes, each heading present | yes: repeats the layer's *Needs:* items | only the gap words left the line |
| Layer 6 Dependencies | SmoothRepresentationsOfLocalGroups SR.0.4, SR.2.1, SR.2.2, SR.3.1; ReductiveGroups Layer 7 | yes | yes: as the rows of 6.3 | SR.0.4 and SR.2.2 added with the route of 6.3 |
| Layer 7 Dependencies | OverconvergentAutomorphicForms §0.6; ReductiveGroupsPartII RG2.4.2; SmoothRepresentationsOfLocalGroups SR.2.1, SR.2.2 | yes | yes: Jacquet modules; Iwahori–Bruhat decomposition; smooth induction and Jacquet functors | gap words removed |
| Layer 8 Dependencies | SmoothRepresentationsOfLocalGroups SR.0.4, SR.0d.2, SR.2.1, SR.2.2, SR.3.2, SR.5.2; ReductiveGroups Layer 7 | yes | yes: as the rows of 8.1, 8.2 and 8.8 | the remaining gap is C02 |
| Scope and ownership | SmoothRepresentationsOfLocalGroups SR.0–SR.3, SR.5.2 *modular-generic-segments* | yes | yes | SR.5.2 added to the bullet |
| Supplier contracts | LocallyAnalyticDistributions §0.0 (three units); SmoothRepresentationsOfLocalGroups SR.0.4, SR.2.2, SR.3.1, SR.5.2 | yes | yes: contracts compared with the supplier text, as in the adversarial table | |

- Source locators checked against the text: 3 in changed passages (Schneider–Teitelbaum 2002, §3, p. 12, the definition, ST02 line 490; Proposition 3.2, p. 13, ST02 line 527; Breuil, socle I, (8), BR16 line 423, with finite length of the inner induction at line 457). Of the seeded sample only 0.2 lies in a changed passage, and its change is the supplier citation.
- Library declarations opened: `BarrelledSpace` and `PolynormableSpace.banach_steinhaus` in `Mathlib/Analysis/LocallyConvex/Barrelled.lean` at the pin.
- Cross-roadmap citations resolved: every citation of the changed sections (table above), the unchanged ones against the suppliers' headings and statements at this head; the three §0.0 units read on main, the SR targets at this head, SR.5.2 also on main.
- Record: no heading, layer, item, section tag or Lean declaration removed, retitled or added; 8.2 gains the Jacquet-module clause and a route, 6.3 a route. The 7.5 Check and 8.4, 8.9 now cite 8.2 for the Jacquet modules; in Layer 7 the forward reference is in a Check only.
- Automatic checks: all passed. Dependency check output: `depcheck: 38 roadmaps, 153 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/LocallyAnalyticRepresentationsOfLocalGroups/Suggested.lean` exits 0 with no output; the file is unchanged since `63d529e` and declares no theorem, so there is no `#check` comparison and no one-tactic probe.
- Pull request text: the live description read in full; nothing in it is contradicted by this folder, what it leaves out is C01.
- Overlap check: read LocallyAnalyticDistributionsPartII, PadicHodgeParametersInLocallyAnalyticRepresentations and PadicLocalLanglandsForGL2QpPartII for the objects the change touches (the third list is empty); the ordered character maps 𝒥_w are named by PadicHodgeParametersInLocallyAnalyticRepresentations as SmoothRepresentationsOfLocalGroups SR.3.2's, consistent with C02; nothing else shared. The one other open pull request changing this folder merges cleanly with this head.

Source independence: changed passages only; 3 passages (the new routes of 6.3 and 8.2 and the rewritten §0.0 contracts) compared with 3 sources (BR16 §2, DING25 §3.1.1–3.1.2, ST02 §3), none shared: the routes are derivations from supplier sections, not found in the sources; largest share DING25 (65 of about 280 locators at the last full review; no locator changed); contents not compared, since the diff adds, removes or reorders no layer.

Research link: Layer 4's Kostant homology (4.6) feeds Schraen's spectral sequence (Schraen 2011, Corollaire 4.9 and Théorème 4.10) and Ding's computation of Ext¹ of locally analytic GL_n(L)-representations (Ding 2024), which Layers 8–10 state; rests on the README's summary and on SCH11 p. 82.

## Not verifiable

- none: the changed passages add no source locator.

## Source issues

- none

## For the human reviewers

- none

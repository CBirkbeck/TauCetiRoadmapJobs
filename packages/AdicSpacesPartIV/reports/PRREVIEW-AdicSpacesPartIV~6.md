# Review of AdicSpacesPartIV (pull request #6716 at 20775ea)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 596 changed lines since `4600424`. Checked: the five new sections (R4.4a, R4.4b, R4.10, F1.17, F1.18) and their Checks, computed on degenerate and boundary instances; every supplier section they cite, on main; their new source locators against the texts; and the `Suggested.lean` changes, elaborated, with `#check` on every changed declaration. No finding: the statements, routes and Checks hold, every cited section exists and states what is used, and the file elaborates with `sorry` as its only warning. There are three small corrections and one format note, none blocking: the description is out of date now that main carries this folder's change, it does not name three removed declarations, and a closing paragraph of R5.5 still describes a Lean statement the change removed. One fact is left for the human reviewers: main already contains this folder exactly as it stands at this head.

## C01 — The description's account of how this part relates to #6292 is out of date: main has merged #6292, with this folder exactly as it stands here

A reader of the description expects this pull request to bring the five sections to main. In fact main at `7c87638` ("… 63 sections in seventeen roadmaps (#6292)") already has `TauCetiRoadmap/AdicSpacesPartIV/README.md` and `Suggested.lean` byte-identical to this head (compared file by file), so once this pull request is rebased on main it changes nothing in this folder. The sentence "#6292 stays open meanwhile; once this part is merged and `main` is merged there, it no longer carries these files" describes the state before that merge. Would read: "#6292 has since merged; its text for AdicSpacesPartIV is the text here, so this part changes that folder no further", or close the part for this folder.

## C02 — The description does not name the three `Suggested.lean` declarations the change removes

"It states dagger completions through an explicit `Dagger.Presentation`" leaves unsaid that `Dagger.presentationDim`, `Dagger.presentation` and `Dagger.presentation_surjective` are gone, and that `completion`, `toCompletion` and the seven theorems about them now take a presentation as an argument. Would read: "… through an explicit `Dagger.Presentation`, taken as an argument by `completion`, `toCompletion` and the theorems about them; `Dagger.presentationDim`, `Dagger.presentation` and `Dagger.presentation_surjective` are removed."

## C03 — The closing paragraph of R5.5 still describes a Lean statement that the change removed

README lines 1622–1628: "The existence is stated as an A1 `FibreProduct` … The field-point, empty-factor, and field-valued-point Checks apply to these actual fibre-product structures." After the change no declaration states this existence (the module docstring of `Suggested.lean` now lists R5.5 as not statable at the pins), so "is stated" and "these actual fibre-product structures" point at nothing. Would read: "The intended Lean statement gives the existence as an A1 `FibreProduct` (…); it is not statable at the pins (see the docstring of `Suggested.lean`)", with the last sentence dropped or made to refer to that intended statement.

## N01 — The pages given for Scholze–Weinstein in R4.10 are those of the arXiv version

Carried over from the previous reviews: "p. 15" and "p. 16" in R4.10 (lines 1486 and 1490) are the printed pages of arXiv:1211.6357v2. The References entry gives the journal first (Camb. J. Math. 1, pp. 145–237), and that version has no page 15. Would read "arXiv v2, p. 15" and "arXiv v2, p. 16", in the way the GK05 citations write "arXiv:1408.3346v1".

## Previous findings

- none: the previous report had no finding (no R01). Its one remark:
- N01 of that report (the Scholze–Weinstein pages): not repaired; carried over above as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| R4.4a (a): étale base change in `SmRig_{/X}` | `X = Spa(K,K°)`, `T′ = Spa(L,L°) → T = Spa(K,K°)` finite étale, `S = 𝔹¹_K` | `T′ ×_T S = 𝔹¹_L`: étale over `𝔹¹_K`, smooth over `K`, surjective; R0.7 case (a) applies | holds | none |
| R4.4a: why not `Pretopology` | `S₁ = S₂ = 𝔸¹ → T = 𝔸¹`, `z ↦ z²` | `S₁ ×_T S₂ = {x² = y²}`, singular at the origin, so not in `SmRig_{/X}` | claim true | none |
| R4.4a: the four precoverage properties | Mathlib `mem_toGrothendieck_iff_of_isStableUnderComposition` (PrecoverageToGrothendieck.lean) | needs exactly `IsStableUnderComposition`, `IsStableUnderBaseChange`, `HasPullbacks`, `HasIsos`; all four are claimed | consistent | none |
| R4.4a Check, `L/K` of degree > 1 | `K = ℚ_p`, `L = ℚ_p(√p)` | the sieve of `Spa L → Spa ℚ_p` contains `id` only if there is a `ℚ_p`-map `L → ℚ_p`: there is none, so the sieve is covering and not maximal | holds | none |
| R4.4a Check, `K` algebraically closed | covers of the point | étale spaces over the point are disjoint unions of points; `J.Cover(pt) = {⊤}`, so `P⁺(pt) = P⁺⁺(pt) = P(pt)` | holds | none |
| R4.4b (a): the sheaf of `T ↦ Pic(T)` is 0 | a class trivial on an open cover | sheafification sends it to 0; it is right exact, so `a(Pic(Y×T)) ≅ a(Pic(Y×T)/Pic(T))` | holds | none |
| R4.4b Check, nonreduced point | `Y = Spa(K[ε], K°+Kε)`, `T` affinoid | `O[ε]^× = O^× × (1+εO)`, giving `Pic(Y×T)/Pic(T) = H¹(T,O_T) = 0` (Part III R3.1 (iii)); locally 0, so `Pic_Y = 0` | holds | none |
| R4.4b Check, `ℙ¹` | `K = ℂ_p`, `Y = ℙ^{1,ad}` | `Pic_Y(pt) = Pic(Y)/Pic(pt) = ℤ/0 = ℤ`, generated by `O(1)` | holds | none |
| R4.10: `λ` and analyticity | `𝔛 = Spf ℤ_p[[T]]`, ideal `(p,T)` | `λ(x) = {a : |a(x)|<1}` is an open prime; if `|p(x)| ≠ 0` then `|T|ⁿ ≤ |p|` for large `n`; the point `ℤ_p[[T]] → 𝔽_p((T))` has `|p| = 0` and is analytic | holds; Check 3 true | none |
| R4.10: basic opens | `Spf A_{f}` and `R({1}/f)` | `A⁺ = A` gives `|f| ≤ 1`, so `{|f| ≥ 1} = λ⁻¹(D(f))`; the rational localisation is the `I`-adic completion of `A[1/f]` with plus ring all of it | holds | none |
| R4.10 (c), (d) | `𝔛 = Spf ℤ_p⟨T⟩`; `𝔛 = Spf O_C⟨T^{1/p^∞}⟩` | `d(𝔛) = Spa(ℚ_p⟨T⟩, ℤ_p⟨T⟩) = 𝔛_η`; for the second, `A⁺ = A = (A[1/p])°`, so `𝔛_η` is the perfectoid disc | holds | none |
| R4.10 Check, not of type (S) | a basic open `D(f) ∋ 0`, so `f(0) ∈ O_C^×` | `A_{f} → O_C` (`T ↦ 0`) is onto a non-noetherian ring; `(T^{1/pⁿ})` increases strictly in `C⟨T^{1/p^∞}⟩`, so (S)(b) fails | holds | none |
| F1.17: weakly complete localisation | `A = O_K⟨X⟩†`, `f = X` and `f = X+π` | `X−π = X(1−πT)` is a unit in `A_X^†`; `A[1/X] → K`, `X ↦ π`, kills `X−π`; `D(X̄) = D(X̄+π̄)`, so the algebra is the same | holds | none |
| F1.17 (a): route | `A = O_K⟨X⟩†/(πX)` | `N = XA`, killed by `π`; `A/N = O_K` torsion-free; `π` bijective on `H⁰`, `H¹`, which vanish after `⊗ K`, so are 0 | each step holds | none |
| F1.17 Check, closed immersion | `A = O_K`, `I = (π)` | `Spwf(k) → Spwf(O_K)`: a map of one-point spaces whose ring map `O_K → k` is not bijective | holds | none |
| F1.18: completion and annulus | `A = O_K⟨X,Y⟩†/(XY−π)` | `A_K = W₂/(XY−π)`, `Â ⊗ K = T₂/(XY−π)` (Mathlib `ofTensorProduct_bijective_of_finite_of_isNoetherian`); `|Y| = |π|/|X| ≤ 1` gives `|π| ≤ |X| ≤ 1` | holds | none |
| F1.18: quasi-separatedness; (d) | a locally noetherian space; `A = k`, `A = O_K⟨X⟩†/(πX)` | a qc open is a finite union of noetherian opens, so it is noetherian and `U∩V` is qc; `k⊗K = 0` gives `∅`; `W₁/(πX) = W₁/(X) = K` | holds | none |
| `Dagger.Presentation`, `completion P`, `intSubring` | `A = W₁`, `P = id` and `P′ : W₂ → W₁`, `X₂ ↦ 0` | `completion P = T₁`, `completion P′ = T₂/(X₂) ≅ T₁` under `W₁`; each cuts out `W₁ ∩ O_K[[X]]`; `#check`: no binder lost | README and Lean agree | none |
| `completion_washnitzerAlgebra` for every `P` | `n = 1`, `P′` as above | `e : T₂/(X₂)T₂ ≃ T₁` with `e(τ f) = f`: exists | true | none |
| `weakCompletion` over all generating families | `S = O_K[X]`, `x = (X)`, `x′ = (X, X)` | both degree-growth sets are `O_K⟨X⟩†`; the adjoin of the union is `O_K⟨X⟩†`, as `coe_weakCompletion` states | consistent | none |
| `AffinoidChart.etale`, `ideal_eq` | Tau Ceti `Pair.Hom.IsFormallyEtale` and Part II `Etale_affinoid`; `n = r = 1` | the same test: closed `I` with `I² = 0`, complete Hausdorff `C`, a unique lift. The coercion of `weightedX {1} 0` into the completion is `T₁` | equivalent to main | none |
| `IsMWType.of_smooth` with the instance binder | the Prop-valued class `IsDaggerAlgebra` | discharged by `isDaggerAlgebra_genericFibre` under `hπ`, `hO` and `CompleteSpace K`, all in the signature | equivalent | none |
| docstring: R5.5 not statable | the pinned Tau Ceti | `AdicSpace/Morphisms/` has étale and finite-type morphisms but no smooth ones; "sousperfectoid" occurs nowhere | docstring true | none |
| R5.5 closing paragraph | lines 1622–1628 | refers to a fibre-product declaration; none is left in the folder | out of date | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R4.4a | AdicSpacesPartII §R0.7 *fibre-products-existence* | yes | yes | case (a): `T′→T` locally of finite type, `S` with stably sheafy charts |
| R4.4a | AdicSpacesPartII §R0.7 *fibre-product-points* | yes | yes | needs `g` adic; every map between analytic spaces is |
| R4.4a | AdicSpacesPartII §R0.16 *smooth-morphism*, *etale-smooth-composition* | yes | yes | |
| R4.4a | AdicSpacesPartII §R0.17 *smooth-etale-base-change* | yes | yes | |
| R4.4a, R4.4b | AdicSpacesPartII §R1.7 *rigid-adic-comparison-functor* | yes | yes | used for naming only |
| R4.4b | AdicSpacesPartII §R0.6 *finite-type-morphism-classes* | yes | yes | |
| R4.4b | AdicSpacesPartII §R0.10 *universally-closed-and-proper-morphism* | yes | yes | |
| R4.4b | AdicSpacesPartII §R1.3 *analytification-functor* | yes | yes | the `ℙ¹` Check |
| R4.4b | AdicSpacesPartIII §R3.1 *tate-acyclicity-finite-modules* | yes | yes | strongly noetherian Tate; `H^i = 0` on rational subsets |
| R4.4b | AdicSpacesPartIII §R3.5 *locally-free-sheaf* | yes | yes | vector bundles, tensor product, pullback |
| R4.4b (prose) | JacobianChallenge §§D.1–D.2 | yes | yes | comparison pointer, not a need |
| R4.10, F1.17 | AdicSpacesPartIII §F0.2 *formal-spectrum* | yes | yes | `Spf A_{f}`, completed localisation |
| R4.10, F1.17 | AdicSpacesPartIII §F0.3 *locally-noetherian-formal-scheme* | yes | yes | finite ideal type, no noetherian hypothesis |
| R4.10 | AdicSpacesPartIII §R2.2 *formal-schemes-of-type-S* | yes | yes | |
| R4.10 | AdicSpacesPartIII §R2.3 *generic-fibre-functor-d* | yes | yes | `d = t_a` (noetherian); `Spa(A(1/s), B)` in case (b) |
| R4.10 | AdicEtaleGeometry §A1.16 (six tags) | yes, all six | yes | |
| R4.10 (prose) | AdicEtaleGeometry A1.9 *etale-site-generalized*; ClassicalAdicEtaleCohomology §1.11 | yes | yes | consumer pointers, not needs |
| F1.18 | AdicSpacesPartIII §R2.3 *raynaud-generic-fibre* | yes | yes | locally of tf presentation over `O_K` |
| F1.18 | AdicSpacesPartIII §R2.4 *specialisation-map*, *tube* | yes | yes | type (S); tubes of locally closed sets |
| R4.7 | AdicSpacesPartII §§R0.8, R0.16, R0.17 (ten tags, *smooth-morphism* to *smooth-morphism-open*) | yes, all ten | yes | closed subspaces in R0.8; local structure and openness in R0.17; the rest in R0.16 |
| R4.7 (changed lines 906–907) | AdicSpacesPartII R0, Huber's square-zero test | yes: R0.16 *differentials-unramified-smooth-etale* | yes | complete pair, closed `I` with `I² = 0`, bijective restriction: the test of `Huber.Pair.Hom.IsFormallyEtale` |
| R4.7 | AdicSpacesPartII layer R1 (*analytification-etale-smooth*, *analytification-immersions*, *analytic-affine-space*, *analytification-functor*) | yes: R1.4, R1.4, R1.3, R1.3 | yes | algebraic smooth pairs and their analytification |
| R4.7 | SchemeAndStackFoundations §4.17 (`Formal.IsStrictNormalCrossings`) | yes, declared in its `Suggested.lean` under `Formal` | yes | SNC divisor on a noetherian scheme, regular along `D` |
| R5.5 | PerfectoidSpaces §P3.17b *perfectoid-times-polydisc* | yes, anchor resolves | yes | `X ×_L 𝔹^n = Spa(S⟨T⟩, S⁺⟨T⟩)`, sousperfectoid, for affinoid perfectoid `X` |
| R5.5 (and changed line 1625) | PerfectoidSpaces §P3.17a.4 *sousperfectoid-adic-space*, *sousperfectoid-etale-base-change* | yes, anchor resolves | yes | the predicate; étale maps to a locally noetherian base, with the affinoid formula R5.5 uses |
| R5.5 | PerfectoidSpaces P1.10, P2.10 | yes | yes | perfectoid fields; perfectoid spaces |
| R5.5 | AdicSpacesPartII layer R0 (*smooth-local-structure*, *smooth-morphism*, *affinoid-fibre-product*) | yes: R0.17, R0.16, R0.7 | yes | |
| R5.5 | AdicSpacesPartII §R0.20.1 *tilde-limits-affinoid-criterion*, §R0.20.2 *tilde-limit-base-change* | yes, anchors resolve | yes | base change along maps locally of weakly finite type |
| R5.5 (prose, changed line 1622) | AdicEtaleGeometry `AdicSpace.FibreProduct` | yes, in its `Suggested.lean` | not a need | no declaration here uses it any more: C03 |
| F1.2 | AdicSpacesPartII §R0.9 (*affinoid-supremum-seminorm*, *affinoid-power-bounded-iff-sup*, *reduced-affinoid-supremum-norm*) | yes | yes | for the `K`-affinoid `Â`, through the R0.9 carrier bridge |
| F1.2 | SchemeAndStackFoundations §0.21 (`Excellence.IsExcellentRing`, `Excellence.IsQuasiExcellentRing`, `regular_map_completion`) | yes | yes | regular maps of noetherian rings keep reduced and normal; `A → Â` regular for a local G-ring |
| F1.2 (prose) | RigidAnalyticGeometry §1.2, §1.5 | yes | yes | affinoid algebras excellent in every characteristic (§1.2); the base field (§1.5) |
| F1.3 | RigidAnalyticGeometry §1.5 | yes | yes | `T_n(ρ)` strictly `K`-affinoid for `ρ` in the divisible hull of the value group: the stages `A_ρ` |
| F1.3 (changed line 3174) | AdicSpacesPartII §R0.9 (*reduced-affinoid-supremum-norm*, *affinoid-reduction-finite*), §R0.20.1 *tilde-limits-affinoid-criterion* | yes | yes | applied to `Dagger.completion P` |
| F1.5 | AdicEtaleGeometry A1.0.4 *elkik-noetherian-henselian-approximation* | yes | yes | noetherian henselian pair, smooth locus; lifting of MW morphisms |
| F1.6 | RigidAnalyticGeometry §1.4 and Layers 3–4 | yes | yes | fraction algebras; affinoid subdomains (§4.1); Weierstrass domains and immersions (§4.3) |
| F1.6 | AdicSpacesPartII R0.9 carrier bridge and *affinoid-supremum-seminorm*, R1.1 *affinoid-subdomain*, R1.7 *rigid-adic-comparison-functor* | yes | yes | |

- Source locators checked against the text: Heuer21 §2.1 (printed p. 4) and §1; Scholze–Weinstein Prop. 2.2.1 (p. 15) and the definition of the generic fibre before Prop. 2.2.2 (p. 16), arXiv v2; GK05 §1.1 (p. 7); Stacks 00MC = Lem. 10.97.3 and 00EK = Lem. 10.24.1. Seven locators, all correct.
- Library declarations opened at the pins: Mathlib `Precoverage` (Sites/Precoverage.lean), `toGrothendieck` and `mem_toGrothendieck_iff_of_isStableUnderComposition` (Sites/PrecoverageToGrothendieck.lean), `Functor.IsCocontinuous` (CoverLifting.lean), `presheafToSheaf`, `LocallyRingedSpace`, `AlgebraicGeometry.Etale`, `AdicCompletion.flat_of_isNoetherian`, `ofTensorProduct_bijective_of_finite_of_isNoetherian`, `RingHom.FaithfullyFlat`, `integralClosure`; Tau Ceti `Pair.Hom.IsFormallyEtale`, `weightedX`, `isWeightFamily_one_weight`, `restrictedMvPowerSeriesCompletion`, `ValuationSpectrum.spa`, `rationalSubset`, `IsAdicRing`. Each exists in the file the README names.
- Cross-roadmap citations resolved on main: 38 rows above, for the new sections and for the changed sections R4.7, R5.5, F1.2, F1.3, F1.5 and F1.6. The internal tags were resolved too: *dagger-to-rigid-functor* is defined in F1.8, as F1.18 cites it.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 43 `sorry` warnings and nothing else. `#check @` on the 19 changed declarations matches the README. The section binders that `AffinoidChart` drops (`IsUltrametricDist K`, `CompleteSpace K`) were already dropped on main, and the theorems about it keep them.
- Dependency check: `depcheck: 36 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: no layer, heading or item removed or renumbered against `4600424`. The removed `Lean:` lines belong to the removed declaration, and the reworded Checks on minimal presentations keep their statements.
- Downstream use: R4.4a as ClassicalAdicEtaleCohomologyPartII §7.7 uses it, 5 clauses: smooth `X`-spaces → AdicSpacesPartII §R0.16; étale jointly surjective covers → §R0.16 and §R0.7 *fibre-product-points*; fibre products along étale maps → §R0.7 case (a); the topology → Mathlib `Precoverage.toGrothendieck`; sheaves in the next universe → Mathlib `presheafToSheaf`.

Overlap check: read AdicSpacesPartII, AdicSpacesPartIII, AdicEtaleGeometry and ClassicalAdicEtaleCohomology on main and at the open heads that change them. Shared objects and their owners:
- Raynaud's generic fibre, specialisation and tubes: AdicSpacesPartIII R2.3–R2.4, cited by F1.18.
- Huber's `d` and the noetherian `t`: AdicSpacesPartIII R2.3. R4.10 owns the Yoneda-adic `t(𝔛)` and `𝔛_η` over every `Spf O_K`. DiamondsAndVStacksPartII asks AdicSpacesPartIII for that functor, and the Scope paragraph says so.
- Yoneda-adic spaces and the Kedlaya–Liu site: AdicEtaleGeometry A1.16 and A1.9, cited.
- Weak formal schemes, dagger generic fibres, the big smooth étale site and the rigid Picard functor are owned here; their consumers (CrystallineCohomology, CstConjectureForDaggerVarieties, LocallyAnalyticDistributions, PadicDifferentialEquationsAndRigidCohomology, ProetaleCohomologyOfPAdicCurvesAndTowers, ClassicalAdicEtaleCohomologyPartII) cite them and do not define them.

Source independence: changed passages only. Twelve passages were compared with four sources (Heuer21, Scholze–Weinstein 2013, GK05, Stacks): the seven locators plus R4.4a (b), the R4.10 Checks, the F1.17 route, the F1.18 statement and the docstrings of `Presentation` and `completion`. No wording is shared beyond forced terms. The largest share of the changed passages' locators is Heuer21, 3 of 16. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: R4.4b is the rigid Picard functor of Heuer (2021), whose representability is the question Heuer21 §2.1 recalls. R4.10 is the generic fibre of Scholze–Weinstein (2013) §2.2. F1.17–F1.18 are Grosse-Klönne's weak formal schemes and dagger generic fibres (GK05 §1.1), which his log-rigid and Hyodo–Kato comparisons use. Rests on the README's Summary and the sources read.

## Not verifiable

- F1.17 (a) and F1.18 (a) cite no source for the whole statement. Their routes were checked step by step instead (rows above).
- GK00 is not among the texts available to this review, so the wording of the `Presentation` and `completion` docstrings, which cite GK00 §1, 1.2 and Thm 1.7, was not set beside it.
- Of the seeded sample, only "The rigid Picard functor of a proper rigid space" lies in changed text, and it is verified above. The other fourteen targets (lines 2047–5783) lie in untouched text that the change does not affect, so they were not checked in this review.

Automatic checks set aside as false positives: the check for changes outside the roadmap folder, run against the current main, flagged the nine other roadmap folders this pull request changes. These are the pull request's own folders, each with a review of its own; as the worker ran the checks, all passed.

## Source issues

- none

## For the human reviewers

- Main at `7c87638` has merged #6292. Its `TauCetiRoadmap/AdicSpacesPartIV/README.md` and `Suggested.lean` are byte-identical to this head, so merging this pull request changes nothing further in this folder.
- Not tested: F1.17 (a) and F1.18 (a) cite no source for the whole statement, so their wording has no source to compare with. The two docstrings that cite GK00 were not compared with GK00, which this review could not read.
- Licence: none to settle. Heuer21, Scholze–Weinstein 2013 and GK05 were read from arXiv, and the Stacks project from its own site.

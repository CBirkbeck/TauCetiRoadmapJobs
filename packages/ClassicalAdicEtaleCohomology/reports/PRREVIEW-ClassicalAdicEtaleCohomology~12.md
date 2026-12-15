# Review of ClassicalAdicEtaleCohomology (pull request #6292 at 17bb72a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 54 changed lines since `c50442c`. The folder's text is the one the previous review read; `main` and the supplier folders have moved since, so the new Section 1.11, the six `*Needs:*` entries re-pointed from "layer R4" to single sections of AdicSpacesPartIV, and the pointer sentences in Section 1.1, the Layer 1 Dependencies, the Scope and the supplier contracts were checked again against the suppliers as they are now. There is no finding: every statement and Check of 1.11 was recomputed and holds, and every supplier section the changed sections cite exists and states what is used. Three small corrections (one on untouched text) and three format notes (two on untouched text) remain, none blocking; the two on the change are those of the previous review, not yet taken up. Nothing needs a human decision.

## C01 — The étale–pro-étale comparison of Section 1.3 now needs only §R4.3, but its non-example uses the boundary complement of §R4.8

The description asks a reviewer to confirm that none of the six re-pointed entries uses anything else of Layer R4. One does, so the graph of stated needs loses an edge the text still uses. The non-example of the unit (line 358) takes "the non-quasi-compact boundary complement `j: U → X` of a smooth pair" from AdicSpacesPartIV `boundary-complement-restriction`, which is §R4.8 at this head (that README's line 1002, under the heading on line 999). The unit's `*Needs:*` line (line 360) now cites only "`AdicSpacesPartIV`, §R4.3 (`proetale-site-functoriality`)"; on `main` the whole-layer citation covered §R4.8.

The smallest repair is to add "`AdicSpacesPartIV`, §R4.8 (`boundary-complement-restriction`), for the non-example" to line 360; line 358 could say §R4.8 instead of "layer R4" as well. The other five entries use nothing outside the section they now cite: lines 109, 158 and 310 (§R4.3), line 278 (§R4.8), line 2475 (§R4.4).

## C02 — Section 1.11 gives no source for its definitions or for its classical statements

Every other unit of Layer 1 carries a parenthesised locator; 1.11 states the étale site of a preadic space, continuous cohomology as the derived functor of `lim_m Γ(X, F_m)`, the Milnor sequence and the comparison with continuous Galois cohomology (its second Check) without one, so a reader cannot find the classical statements it transposes. The statements are right, and the sources read for this review say them:

- Jannsen, *Continuous étale cohomology*, Math. Ann. 280 (1988), §3, p. 216, defines `Hⁱ(X, (F_n))` as the derived functor of `(F_n) ↦ lim_n H⁰(X, F_n)` and gives the Milnor sequence (3.1) on the same page;
- its Theorem 3.2 (pp. 216–217, resting on Theorem 2.2, p. 215) is the comparison with continuous Galois cohomology for a Mittag-Leffler system;
- Kedlaya–Liu, *Relative p-adic Hodge theory: Foundations*, §8.2, Definition 8.2.19 and the definition of the small étale site after it (pp. 162–163 of arXiv:1301.0792v5), is the site.

The repair is one parenthesis with these locators after each of the two units of 1.11, and a References entry for Jannsen (the README has none; it already cites Kedlaya–Liu §8.2).

## C03 — Untouched text: the `*Needs:*` line of Section 4.5a (README line 2516) and the scope table (line 5916) give LefschetzPencilsAndVanishingCycles section titles that the cited sections do not have

Line 2516 and line 5916 call §0.8a "*Nearby-cycle and inertia comparison*", and line 2516 glosses §2.8 as "complex Milnor fibres". On `main` those headings read "0.8a Nearby-cycle and Betti comparison" (that README's line 490) and "2.8 The Picard–Lefschetz formula for a proper family" (line 2206). The repair is to use the headings' titles. This is for a separate pull request and does not block this one.

## N01 — "Constant tower" carries two meanings in Section 1.11

In the definition, "for `i = 0` it is the constant tower `ℤ/ℓᵐ` with the quotient maps" means the tower of constant sheaves; in the third supporting statement, "a sheaf `G` … read as a constant tower" means `(G, G, …)` with identity maps. "The tower of constant sheaves `ℤ/ℓᵐ`" in the first place would remove the clash.

## N02 — Untouched text: `## Exact supplier contracts` does not list four library inputs of Sections 1.10 and 10.6

`CategoryTheory.Sheaf.H.equiv₀_pullback_sheafPullback`, `CategoryTheory.Functor.sheafPullbackConstantSheafIso`, `Module.Baer.zmod_self` and `Abelian.Ext.mapExactFunctor_comp` are named in the layers and nowhere under the contracts heading.

## N03 — Untouched text: the References entry for Ito's paper (line 6001) names no arXiv version

The page locator of 5.12 follows one version of arXiv:2008.07794, and the versions paginate differently; the entry would say which.

## Verified sound

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| 1.11, transitions of `ℤ_ℓ(1)` | `ℓ = 2`, `m = 1`; `ℓ = 3`, `m = 1` | `μ_4 ⊗ ℤ/2 = μ_4/μ_2 ≅ μ_2` by `ζ ↦ ζ²`; `μ_9/μ_3 ≅ μ_3` by `ζ ↦ ζ³`; README: `ℓ`-th power map | agree |
| 1.11, level `m` of `RΓ(X, F_•)` | evaluation at `m` | left adjoint `M ↦ (M for n ≤ m, 0 above)` is exact, so `ev_m` keeps injectives | `RΓ(X, F_m)` |
| Supporting 1, injective towers | Jannsen (1.1), pp. 209–210 | levels injective, transitions split epi; `Γ` keeps split epis, `lim¹ = 0`, `Rlim = lim` | true |
| (ii), basis of kernels | `(U, m)`, `(U′, m′)` | map to `Hⁿ(U, F_m)` factors through `Hⁿ(U ∪ U′, F_max)`; kernel for the union lies in both | filtered basis |
| (ii), topological `ℤ_ℓ`-module | `F_m` killed by `ℓ^N` | `ℓ^N H ⊆ K_{U,m}`; `ax − a₀x₀ = (a − a₀)x + a₀(x − x₀) ∈ K_{U,m}` for `a ≡ a₀ mod ℓ^N` | true |
| Supporting 2, closure of 0 | `X` quasi-compact | `⋂ K_{U,m} = ker(H → lim_m Hⁿ(X, F_m)) = lim¹` by Milnor | Hausdorff iff `lim¹ = 0` |
| Supporting 8, derived reduction | `ℤ/ℓᵏ ⊗ᴸ ℤ/ℓᵐ`, `k ≥ m` | `H⁰ = ℤ/ℓᵐ`; `H⁻¹ = ℓ^{k−m}ℤ/ℓᵏ`, transition `= ×ℓ`, pro-zero | `RΓ(X, ℤ/ℓᵐ(i))`, any `X` |
| Supporting 3, `ℓ`-adic for quasi-compact `X` | sequence `0 → H/ℓᵐ → Hⁿ(X, ℤ/ℓᵐ(i))` | kernel of reduction `= ℓᵐ Hⁿ_cont` | (ii) = `ℓ`-adic |
| Supporting 4, subquotient topology | `0 → K → C → Γ(U, I_m) → 0` | onto: split transitions and `j_!Λ_U ↪ Λ_X`; long exact sequence: image of `Zⁿ(K)` = `ker(Hⁿ → Hⁿ(U, F_m))` | equals (ii) |
| Supporting 5, increasing union | `(a, b) ∈ fib(1 − ρ)`, `W_{S,m}` | projection `(a, b) ↦ a_S` is a chain map; image of cocycles in `W_{S,m}` = `K_{U_S,m}` | true |
| (iii), lattices | `y = ℓ^{−k}(x ⊗ 1)` | `ℓ^N x ∈ S_k` for large `N` (absorbing); `ℓ⁻¹L` has `S′_k = S_{k−1}`, `S′_0 ⊇ S_0` | locally convex |
| Supporting 7, pullback continuous | `g: X′ → X`, `U′` qc | `g(U′)` in a finite union `U` of affinoids; map factors through discrete `Hⁿ(U, F_m)` | continuous |
| Check 2 (Galois) | `X = Spa(K, O_K)` | Jannsen Thm 3.2 with Thm 2.2: derived functor = continuous cochains in `lim_m ℤ/ℓᵐ(i)` | true |
| Check 3 (connected) | `U` nonempty qc | kernel of `ℤ_ℓ → H⁰(U, ℤ/ℓᵐ)` is `ℓᵐℤ_ℓ`; lattices `ℓʲℤ_ℓ`, `ℚ_ℓ`; `L = 0` has `S_k = 0`, not open | `ℓ`-adic; usual on `ℚ_ℓ` |
| Check 4 (`⊔_ℕ Spa(C, O_C)`) | qc opens = finite sets | (ii) = product topology; a basic `L` has `S_1` product-open, so `L ⊄` image of `∏ℤ_ℓ`; `(ℓ^{−n})_n` has unbounded denominators | compact, not open |
| 1.11 (d), covers under base change | `{U_i → U}` jointly surjective | point `y′` of `U ×_X X′` over `u`; pair `(u_i, y′)` lifts to `U_i ×_X X′` (`yoneda-adic-fibre-products`) | covering |
| 1.11 (e) | `X` locally strongly sheafy | AdicEtaleGeometry A1.9 (iii): `X_ét^Y ≃ X_ét` | 1.1 is the sheafy case |
| Six re-pointed `*Needs:*` entries | lines 109, 158, 278, 310, 360, 2475 | labels under R4.3 (line 278), R4.4 (333), R4.8 (1002); line 358 also uses R4.8 | C01 |
| Seeded 3.3 (named by 1.11 for "preadic spaces") | Kedlaya–Liu Def. 8.4.3 | defined on a preadic space with coverings by preadic affinoids, p. 168 of v5 | consistent with 1.11 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.11 (site) | AdicEtaleGeometry §A1.9 (`etale-site-generalized`) | main, line 3694 | yes: `X_ét^Y`, pretopology, base change and composition (i), `FÉt` (ii), comparison (iii) | read in full |
| 1.11 | AdicEtaleGeometry §A1.2 (`finite-etale-affinoid-algebra`) | main, line 2006 | yes: complete pair of a finite étale algebra | |
| 1.11 | AdicEtaleGeometry §A1.16 (`huber-pair-rational-site`) | main, line 5521 | yes: rational-covering site on complete Huber pairs | |
| 1.11 | AdicEtaleGeometry §A1.16 (`generalized-adic-presentation`) | main, line 5649 | yes: `Spa^Y`, Yoneda-adic spaces | |
| 1.11 | AdicEtaleGeometry §A1.16 (`yoneda-adic-open-immersions`) | main, line 5745 | yes: open immersions and open subsets | |
| 1.11 | AdicEtaleGeometry §A1.16 (`yoneda-adic-ind-ringed-description`) | main, line 5798 | yes: underlying space | |
| 1.11 | AdicEtaleGeometry §A1.16 (`adic-spaces-in-yoneda-adic-spaces`) | main, line 5900 | yes: adic spaces as a full subcategory | |
| 1.11 | AdicEtaleGeometry §A1.16 (`yoneda-adic-analytic-tate-local`) | main, line 5937 | yes: analytic ⇒ covered by complete Tate affinoids | |
| 1.11 | AdicEtaleGeometry §A1.16 (`yoneda-adic-fibre-products`) | main, line 5970 | yes: fibre products analytic, points surject onto compatible pairs | read in full |
| 1.11 (continuous) | EnhancedDerivedSheaves §0.3 | main, line 380 | yes: module derived limit, Milnor sequence for strict towers | |
| 1.11 (prose) | AdicSpacesPartIV §R4.10 | this head, line 1475 | yes: pre-adic generic fibre is an analytic Yoneda-adic space, no sheafiness | it names §1.11 for the cohomology; no `*Needs:*` loop |
| 1.11 (prose) | GaloisActionOnEtaleCohomology §3.1 | this head, line 304 | yes: identifies its group and topology with §1.11 | consumer |
| 1.11 (prose) | ProetaleCohomologyOfPAdicCurvesAndTowers §1.1 | this head, line 144 | yes: `RΓ_ét(X, ℚ_ℓ(r)) = RΓ_cont ⊗ᴸ ℚ_ℓ` | consumer |
| 1.11 (prose) | EtaleCohomologyFoundations §F.4.2 | main, line 1470 | yes: finite-level cohomology limits | scheme analogue |
| 1.1 (lines 109, 158) | AdicSpacesPartIV §R4.3 (`proetale-site-functoriality`) | this head, line 278 | yes: `f_proét` and its direct image | |
| 1.1 | AdicEtaleGeometry §A1.1 (`strongly-sheafy-huber-pair`) | main, line 1884 | yes | untouched entry; label under the cited section |
| 1.1 | AdicEtaleGeometry §A1.5 (`etale-base-change`, `etale-open-map`) | main, lines 2712, 2846 | yes | untouched entries |
| 1.1 | AdicEtaleGeometry §A1.6 (`etale-site`, `etale-structure-sheaf`, `slice-site`, `basis-comparison`) | main, lines 2875, 2979, 3077, 3002 | yes | untouched entries |
| 1.1 | AdicEtaleGeometry §A1.7 (`etale-site-and-geometric-points`, `etale-enough-points`) | main, lines 3323, 3384 | yes | untouched entries |
| 1.1 | AdicEtaleGeometry §A1.11 (`corrected-covers-pretopology`) | main, line 4439 | yes | untouched entry |
| 1.1 | AdicEtaleGeometry §A1.12 (`pro-etale-site-corrected`, `proetale-projection-nu`, `proetale-coherence`, `proetale-slice`, `profinite-set-objects`) | main, lines 4495, 4561, 4578, 4629, 4655 | yes | untouched entries |
| 1.1 | AdicEtaleGeometry §A1.15 (`proetale-topos-enough-points`) | main, line 5418 | yes | untouched entry |
| 1.1 | AdicEtaleGeometry A2.6a (`analytification-etale-site`) | main, line 7311 | yes | untouched entry |
| 1.1 | DiamondsAndVStacks §D0.13, §D0.23 (`cutoff-cardinal`), §D0.24 (`completion-cardinality-bound`) | main, lines 490, 1140, 1181 | yes | untouched entries |
| 1.1 | EtaleCohomologyFoundations §0.7, §F.0.1 | main, lines 724, 129 | yes | untouched entries |
| 1.1 | SchemeAndStackFoundations §§2.1, 2.5 | main, lines 4491, 4668 | yes | untouched entries |
| 1.2 (line 278) | AdicSpacesPartIV §R4.8 (`boundary-complement-restriction`) | this head, line 1002 | yes: `j_!` on the boundary complement | |
| 1.2 | AdicEtaleGeometry §A1.3 (`etale-morphism`, `finite-etale-local-to-global`) | main, lines 2589, 2556 | yes | untouched entries |
| 1.2 | AdicEtaleGeometry §A1.5 (`etale-base-change`, `etale-diagonal`) | main, lines 2712, 2794 | yes | untouched entries |
| 1.2 | AdicEtaleGeometry §A1.6 (`etale-site`, `slice-site`) | main, lines 2875, 3077 | yes | untouched entries |
| 1.2 | AdicEtaleGeometry §A1.7 (`geometric-point-etale-split`, `etale-site-and-geometric-points`, `etale-enough-points`) | main, lines 3287, 3323, 3384 | yes | untouched entries |
| 1.2 | AdicSpacesPartII §R0.0, §R0.6, §R0.16, §R0.17, §R0.19.2 | this head, lines 229, 3210, 5963, 6612, 7239 | yes | untouched entries |
| 1.2 | EnhancedDerivedSheaves §§0.1–0.4 | main, lines 296–454 | yes | untouched entry |
| 1.3 (lines 310, 360) | AdicSpacesPartIV §R4.3 (`proetale-site-functoriality`) | this head, line 278 | yes; line 358 also uses §R4.8 | C01 |
| 1.3 | AdicEtaleGeometry §A1.1, §A1.3, §A1.5, §A1.6 (labels as cited) | main, lines 1884, 2499, 2556, 2712, 2875, 2979, 3002, 3050 | yes | untouched entries |
| 1.3 | AdicEtaleGeometry §A1.10 (`pro-etale-surjective-etale-descent`) | main, line 3915 | yes | untouched entry |
| 1.3 | AdicEtaleGeometry §A1.11 (`corrected-covers-pretopology`, `profinite-g-sets-site`, `profinite-group-tower`, `finite-etale-tower`) | main, lines 4439, 4269, 4391, 4114 | yes | untouched entries |
| 1.3 | AdicEtaleGeometry §A1.12 (six labels as cited) | main, lines 4495, 4561, 4578, 4604, 4655, 4687 | yes | untouched entries |
| 1.3 | AdicEtaleGeometry §A1.13 (`free-g-profinite-sections-exact`, `profinite-etale-galois-sets`) | main, lines 4915, 4997 | yes | untouched entries |
| 1.3 | AdicSpacesPartII §R0.19.10 (`quasicompact-objects-in-a-topos`) | this head, line 7725 | yes | untouched entry |
| 1.3 | AdicSpacesPartIII §R3.5 (three labels as cited) | main, lines 9606, 9617, 9627 | yes | untouched entries |
| 1.3 | DiamondsAndVStacks §D0.18, §D0.19, §D0.23 | main, lines 712, 806, 1140 | yes | untouched entries |
| 1.3 | EnhancedDerivedSheaves §§0.1–0.4 | main, lines 296–454 | yes | untouched entry |
| 1.3 | PerfectoidSpaces layers P3, P5, P7 | main, lines 7518, 11030, 14819 | yes | untouched entry |
| 4.5 (line 2475) | AdicSpacesPartIV §R4.4 (`etale-site-and-rigid-comparison`) | this head, line 333 | yes: rigid and adic étale topoi | |
| 4.5 | AdicSpacesPartIII §R2.2, §R2.3, §R2.8 (labels as cited) | main, lines 3724, 4134, 4266, 4332, 6790 | yes | untouched entries |
| 4.5 | AdicSpacesPartII layer R1 (`rigid-adic-comparison-functor`) | this head, line 9801 | yes | untouched entry |
| 4.5 | DiamondsAndVStacks layer D0 | main, line 194 | yes | untouched entry |
| 4.5 | EtaleCohomologyFoundations §F.3a | main, line 1178 | yes | untouched entry |
| 4.5 | LefschetzPencilsAndVanishingCycles §§0.2, 0.3, 0.5, 0.6 | main, lines 170, 241, 341, 386 | yes | untouched entries |
| 4.5 | SchemeAndStackFoundations §2.1, §0.23a | main, lines 4491, 2087 | yes | untouched entries |

- Source locators checked against the text (8): Jannsen 1988 (1.1) pp. 209–210, (1.6) p. 211, Theorem 2.2 p. 215, §3 with (3.1) and Theorem 3.2 pp. 216–217 (lines 115, 186, 318, 354–370 of the text read; printed pages from the running heads); Kedlaya–Liu Def. 8.2.3, Def. 8.2.16, Lemma 8.2.17, Def. 8.2.19 and the small étale site, Def. 8.4.3 (arXiv v5 lines 6253, 6361, 6373, 6389–6396, 6575).
- Library declarations opened at the pin (5): Mathlib `CategoryTheory.Functor.IsDenseSubsite.sheafEquiv` (CategoryTheory/Sites/DenseSubsite/Basic.lean), `CategoryTheory.Sheaf.isGrothendieckAbelian_of_essentiallySmall` (used in AlgebraicGeometry/Sites/AffineEtale.lean), `CategoryTheory.Functor.rightDerivedFunctorPlus` (Algebra/Homology/DerivedCategory/RightDerivedFunctorPlus.lean), `continuousCohomology` (RepresentationTheory/Homological/ContCohomology/Basic.lean, on `TopRep k G`); `IsGrothendieckAbelian.enoughInjectives` as the previous review located it.
- Cross-roadmap citations resolved: every item of the `*Needs:*` lines of 1.1, 1.2, 1.3, 4.5 and 1.11 (table above), on `main` as it is now and at this head for the folders the pull request changes. The statements were read for 1.11's citations and the six re-pointed ones; for the untouched entries the label was found under the cited section.
- Automatic checks: every check passed at this head. Dependency check: `depcheck: 26 roadmaps, 117 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings (lines 78, 96, 114, 125) and nothing else; the file is unchanged by the pull request and 1.11 adds no headline, so no `#check` comparison changed.
- Record: no layer, section or item removed or retitled against the README at the merge base; one heading (1.11) added at the end of Layer 1, before its Examples.
- Previous review (at `00ef3d5`): no finding. Its C01, C02, C03, N01, N02 and N03 are unrepaired, the folder's text being unchanged since; they are C01, C02, C03, N01, N02 and N03 here.
- Pull-request text: the table row matches the heading of 1.11; "six `*Needs:*` entries" are lines 109, 158, 278, 310, 360 and 2475; "seven other R4 sections" is right for the eight R4 sections on `main`; nothing is contradicted. The confirmation it asks for is C01. Changes outside the folder are all in the folders the pull request names as its own. Downstream-use check: not run (review of the change).

Overlap check: read AdicEtaleGeometry, EtaleCohomologyFoundations and GaloisActionOnEtaleCohomology. AdicEtaleGeometry A1.9 owns the Kedlaya–Liu site `X_ét^Y`, which 1.11 cites; no roadmap forms sheaf categories or cohomology on it. This roadmap's 1.11 owns continuous ℓ-adic cohomology of adic and Yoneda-adic spaces with its topology; GaloisActionOnEtaleCohomology §3.1 identifies its groups with it and lists §1.11 in its `*Needs:*`. The scheme realization belongs to EtaleCohomologyFoundations §F.4.2, cited as the analogue. Nothing else is shared. The one other open pull request changing this folder (a metadata change) merges cleanly with this one.

Source independence: changed passages only. Five passages of 1.11 (the definition of continuous cohomology, the Milnor statement, the Galois Check, the site, the base-change clause (d)) compared with 2 sources (Jannsen 1988 §§1–3; Kedlaya–Liu §8.2), none shared: the longest common run is the standard term "continuous ℓ-adic cohomology". Largest share of the README's locators: Huber (1996), 445 mentions, unreadable; the change cites none of it. Contents not compared: no layer added, removed or reordered.

Research link: Section 1.11 transposes Jannsen's (1988) continuous étale cohomology to Kedlaya–Liu's (2015) étale site of preadic spaces. ProetaleCohomologyOfPAdicCurvesAndTowers §1.1 compares it with pro-étale cohomology, and GaloisActionOnEtaleCohomology §3.1 uses it for Galois representations. Rests on the READMEs and on Jannsen's and Kedlaya–Liu's texts.

## Not verifiable

- Huber (1996), the work with the most locators in the README: paywalled, recorded as uncertified. The change cites none of its locators.
- The seeded sample (2.6, 3.1, 3.3, 4.4, 4.6, 5.3, 5.12, 6.4, 7.1, 7.2, 8.1, 9.6, 10.5, 11.2, 11.3) lies in untouched text; only 3.3 is touched by the change (1.11 names it), and it was checked against Kedlaya–Liu Def. 8.4.3.

## Source issues

- none

## For the human reviewers

- none

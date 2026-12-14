# Review of ClassicalAdicEtaleCohomology (pull request #6292 at 00ef3d5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 54 changed lines since `c5d46a6`. The review checked the new Section 1.11, the six `*Needs:*` entries re-pointed from "layer R4" to single sections of AdicSpacesPartIV, and the pointer sentences added to Sections 1.1, Dependencies, Scope and supplier contracts. There is no finding. Every statement of 1.11 was recomputed and holds: the Kedlaya–Liu site and its cohomology, the tower ℤ_ℓ(i), Jannsen-style continuous cohomology, the topologies (ii) and (iii), the Milnor and derived-reduction statements, and all four Checks. Every supplier section 1.11 cites exists and states what it uses. Three small corrections remain. One answers the description's request to confirm the R4 re-pointing: the étale–pro-étale comparison of 1.3 uses §R4.8, which its narrowed `*Needs:*` line drops. One notes that 1.11 cites no source. The third, on untouched text, carries over from the previous review. There are also three format notes, two of them on untouched text. Nothing in the change needs a human decision.

## C01 — The étale–pro-étale comparison of Section 1.3 now needs only §R4.3, but its non-example uses the boundary complement of §R4.8

The description asks a reviewer to confirm that none of the six re-pointed entries uses anything else of Layer R4. One does. With the narrower line, the graph of stated needs loses an edge that the text still uses. The unit's non-example (line 358) takes "the non-quasi-compact boundary complement `j: U → X` of a smooth pair" from AdicSpacesPartIV `boundary-complement-restriction`, which is §R4.8 at this head (its README line 998). The unit's `*Needs:*` line (line 360) now cites only "`AdicSpacesPartIV`, §R4.3 (`proetale-site-functoriality`)". On `main` the whole-layer citation covered R4.8.

The smallest repair is to add "`AdicSpacesPartIV`, §R4.8 (`boundary-complement-restriction`), for the non-example" to line 360. The prose citation on line 358 could name §R4.8 as well. The other five re-pointed entries use nothing outside the section they now cite. Those are line 109 (§R4.3), line 158 (§R4.3), line 278 (§R4.8), line 310 (§R4.3) and line 2475 (§R4.4).

## C02 — Section 1.11 gives no source for its definitions or for its classical statements

Every other unit of Layer 1 carries a parenthesised locator. Section 1.11 states the following without one:

- the étale site of a preadic space;
- continuous cohomology as the derived functor of `lim_m Γ(X, F_m)`;
- the Milnor sequence;
- the comparison with continuous Galois cohomology (its second Check).

A reader who wants the classical statements behind these cannot find them. The statements are right, and the sources say what 1.11 transposes:

- Jannsen, *Continuous étale cohomology*, Math. Ann. 280 (1988), §3, p. 216, defines `Hⁱ(X, (F_n))` as the derived functor of `lim_n H⁰(X, F_n)`.
- The same page has the Milnor sequence (3.1).
- Theorem 3.2 (pp. 216–217, resting on Theorem 2.2, p. 215) is the comparison with continuous Galois cohomology.
- Kedlaya–Liu, *Relative p-adic Hodge theory: Foundations*, §8.2, Definition 8.2.19 and the definition of the small étale site after it (pp. 162–163), is the site.

The repair is one parenthesis after each unit of 1.11 with these locators, and a References entry for Jannsen. The README already cites Kedlaya–Liu §8.2.

## C03 — Untouched text: the `*Needs:*` line of Section 4.5a (line 2516) and the scope table (line 5916) give LefschetzPencilsAndVanishingCycles section titles that the cited sections do not have

This carries over from the previous review, unrepaired. Line 2516 gives §0.8a as "Nearby-cycle and inertia comparison" and glosses §2.8 as "complex Milnor fibres". At this head their headings are "Nearby-cycle and Betti comparison" (that README's line 490) and "The Picard–Lefschetz formula for a proper family" (line 2206). The repair is to use the headings' titles. It does not block this pull request.

## N01 — "Constant tower" carries two meanings in Section 1.11

On line 702, "for `i = 0` it is the constant tower `ℤ/ℓᵐ`" means the tower of constant sheaves with the quotient maps. On line 710, "a sheaf `G` … read as a constant tower" means the tower `(G, G, …)` with identity maps. "The tower of constant sheaves `ℤ/ℓᵐ`" on line 702 would remove the clash.

## N02 — Untouched text: `## Exact supplier contracts` does not list five library inputs of Sections 1.10 and 10.6

This carries over from the previous review. The paragraph on `TauCeti.CategoryTheory.Sites.SheafCohomology.Pullback` (line 5936) omits:

- `CategoryTheory.Sheaf.H.equiv₀_pullback_sheafPullback`;
- `CategoryTheory.Functor.sheafPullbackConstantSheafIso`.

The contracts also omit `Module.Baer.zmod_self` (Section 10.6) and Mathlib's `Abelian.Ext.mapExactFunctor_comp` and `Abelian.Ext.comp_mapExactFunctor` (Section 1.10).

## N03 — Untouched text: the References entry for Ito's paper (line 6001) names no arXiv version

This carries over from the previous review. The page locator of 5.12 follows arXiv:2008.07794v1, and later versions paginate differently.

## Verified sound

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| 1.11, transitions of `ℤ_ℓ(1)` | `ℓ = 3`, `m = 1` | `μ_9 ⊗ ℤ/3 = μ_9/μ_3 ≅ μ_3` via `ζ ↦ ζ³`; README: `ℓ`-th power map `μ_{ℓ^{m+1}} → μ_{ℓ^m}` | agree |
| 1.11, level `m` of `RΓ(X, F_•)` is `RΓ(X, F_m)` | evaluation at `m` | left adjoint `M ↦ (M for n ≤ m, 0 for n > m)` exact, so `ev_m` exact and keeps injectives | true |
| Supporting 1, injective towers | Jannsen (1.1)(b), pp. 210–211 | levels injective, transitions split epi; `Γ(X, −)` keeps split surjections, so `lim¹ = 0`, `Rlim = lim` | true |
| Supporting 2, closure of 0, quasi-compact `X` | `U ⊆ X` qc | closure = `ker(H → ∏_{U,m})`; U-maps factor through `X`, so it is `ker(H → lim_m Hⁿ(X, F_m)) = lim¹` | true |
| (ii), topological `ℤ_ℓ`-module | `F_m` killed by `ℓ^{N_m}` | `ℓ^{N_m}H ⊆ K_{U,m}`; `(a−a₀)x + a₀(x−x₀) ∈ K_{U,m}` | true |
| Supporting 3, ℓ-adic for quasi-compact `X` | triangle `RΓ_cont →ℓᵐ→ RΓ_cont → RΓ(X, ℤ/ℓᵐ(i))` | kernel of reduction `= ℓᵐ Hⁿ_cont`; each basic open contains `ℓᵐH`, so (ii) is never finer than ℓ-adic | true |
| Supporting 8, derived reduction, any `X` | `ℤ/ℓᵏ ⊗ᴸ ℤ/ℓᵐ`, `k ≥ m` | `H⁰ = ℤ/ℓᵐ`; `H⁻¹ ≅ ℤ/ℓᵐ` with transitions `×ℓ`, ML-zero, so `Rlim = RΓ(X, ℤ/ℓᵐ(i))` | true |
| Supporting 4, subquotient topology | `0 → K^• → C^• → Γ(U, I_m^•) → 0` | onto: split transitions, `j_!Λ_U ↪ Λ_X` for open `U`; image of cocycles in `K` = `ker(Hⁿ → Hⁿ(U, F_m))` | equals (ii) |
| Supporting 5, increasing union | `U_s` qc, increasing | `Γ(X, I) = lim_s Γ(U_s, I)`, surjective restrictions, `fib(1−ρ) ≃ C`; basic opens `W_{S,m}` ↔ kernels for `(U_S, m)` | true |
| (iii), lattices | `L ⊆ H ⊗ ℚ_ℓ` | `ℓ^N x ∈ S_k`, so `L` absorbing; `ℓL`, `ℓ⁻¹L` again basic; `x ↦ x⊗1` continuous (`S_0` open) | locally convex |
| Supporting 7, pullback continuous | `g: X′ → X`, `U′` qc | `g(U′)` qc, inside a finite union of affinoids; map factors through discrete `Hⁿ(U, F_m)` | true |
| Finite `Hⁿ⁻¹` ⇒ lim, profinite | finite levels | ML ⇒ `lim¹ = 0`; quasi-compact `X`: (ii) = inverse-limit topology | true |
| Check 1 (comparison (e)) | `X` locally strongly sheafy | A1.9 (iii) and *test_eq_adic*: `X_ét^Y ≃ X_ét` as sites | true |
| Check 2 (Galois) | `X = Spa(K, O_K)` | `C(Gᵏ, ℤ/ℓ^{m+1}) → C(Gᵏ, ℤ/ℓᵐ)` onto (locally constant lifts); limit `C(Gᵏ, ℤ_ℓ(i))`; Jannsen Thm 2.2, 3.2 | true |
| Check 3 (connected) | `U` nonempty qc | `ℤ_ℓ → H⁰(U, ℤ/ℓᵐ)` kernel `ℓᵐℤ_ℓ`; `L = 0` fails (`S_k = {0}` not open), so usual topology on `ℚ_ℓ` | true |
| Check 4 (`⊔_ℕ Spa(C, O_C)`) | qc opens = finite sets | (ii) = product topology; basic `L ⊆ ∏ℤ_ℓ` forces `S_1 ⊆ ℓ∏ℤ_ℓ`, not product-open; compact image | true |
| 1.11 (a), basic covering | étale `U → X` | locally open ∘ finite étale ∘ open (A1.9); finite étale over rational `V` is `Spa^Y(B)` (A1.9 (ii)); opens covered by rationals | true |
| 1.11 (d), base change of covers | `{U_i → U}` jointly surjective | `y′ ∈ U ×_X X′` over `u`; `(u_i, y′)` lifts by `exists_space_pullback` | true |
| Six re-pointed `*Needs:*` entries | lines 109, 158, 278, 310, 360, 2475 | labels at R4.3 (line 278), R4.4 (333), R4.8 (998), same sections on `main`; line 358 also uses R4.8 | C01 |
| Seeded 4.5, changed `*Needs:*` entry | line 2475 | R4.4 states Huber 2.1.4 (rigid/adic étale topoi), which 4.5's hypotheses sentence uses; nothing else of R4 | consistent |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.11 (site) | AdicEtaleGeometry §A1.9 (`etale-site-generalized`) | main, line 3694 | yes: `X_ét^Y`, base change and composition, (ii) `FÉt`, (iii) comparison | opens with `X` analytic adic; its morphism classes and (i) are for analytic Yoneda-adic spaces |
| 1.11 | AdicEtaleGeometry §A1.2 (`finite-etale-affinoid-algebra`) | main, line 2006 | yes: complete Tate pair of a finite étale algebra, no sheafiness | |
| 1.11 | AdicEtaleGeometry §A1.16 (`huber-pair-rational-site`) | main, line 5521 | yes: `CAff`, rational localisations | |
| 1.11 | AdicEtaleGeometry §A1.16 (`generalized-adic-presentation`) | main, line 5649 | yes: `Spa^Y`, Yoneda-adic spaces; KL preadic over Tate pairs | |
| 1.11 | AdicEtaleGeometry §A1.16 (`yoneda-adic-open-immersions`) | main, line 5745 | yes: open immersions ↔ open subsets | |
| 1.11 | AdicEtaleGeometry §A1.16 (`yoneda-adic-ind-ringed-description`) | main, line 5798 | yes: underlying space `|F|` | |
| 1.11 | AdicEtaleGeometry §A1.16 (`adic-spaces-in-yoneda-adic-spaces`) | main, line 5900 | yes: `ofAdicSpace` fully faithful, `|X|` kept | |
| 1.11 | AdicEtaleGeometry §A1.16 (`yoneda-adic-analytic-tate-local`) | main, line 5937 | yes: analytic ⇒ covered by complete Tate affinoids | |
| 1.11 | AdicEtaleGeometry §A1.16 (`yoneda-adic-fibre-products`) | main, line 5970 | yes: fibre products, analytic, points surject | |
| 1.11 (continuous) | EnhancedDerivedSheaves §0.3 | main | yes: `TauCeti.ModuleTower.derivedLimit` on `D(ModuleTower A)`, Milnor sequence | |
| 1.11 (prose) | AdicSpacesPartIV §R4.10 | this head, line 1471 | yes: pre-adic generic fibre analytic Yoneda-adic, no sheafiness | R4.10 points back to §1.11 in prose; neither is a `*Needs:*` edge |
| 1.11 (prose) | GaloisActionOnEtaleCohomology §3.1 | this head, line 304 | yes: identifies its continuous group and topology with §1.11 | consumer |
| 1.11 (prose) | ProetaleCohomologyOfPAdicCurvesAndTowers §1.1 | this head, line 144 | yes: `RΓ_ét(X, ℚ_ℓ(r)) = RΓ_cont ⊗ᴸ ℚ_ℓ` | consumer |
| 1.11 (prose) | EtaleCohomologyFoundations §F.4.2 | main, line 1470 | yes: `K_Zℓ = Rlim K_n`, `RΓ` commutes with `Rlim` | scheme analogue |
| 1.1 (lines 109, 158) | AdicSpacesPartIV §R4.3 | this head, line 278 | yes: `f_proét`, `Rf_proét,*` | |
| 1.1 (line 51) | AdicEtaleGeometry §A1.1 (`strongly-sheafy-huber-pair`) | main, line 1884 | yes: strongly sheafy Tate rings, the standing hypothesis of `X_ét` | untouched entry |
| 1.1 (line 89) | AdicEtaleGeometry §A1.5 (`etale-base-change`, `etale-open-map`) | main, lines 2712, 2846 | yes: fibre products along étale maps; étale maps are open | untouched entry |
| 1.1 (lines 51–188) | AdicEtaleGeometry §A1.6 (`etale-site`, `etale-structure-sheaf`, `slice-site`, `basis-comparison`) | main, lines 2875, 2979, 3077, 3002 | yes: `X_ét`, `O_{X_ét}`, `U_ét ≃ X_ét/U`, the affinoid basis `X_ét^aff` | untouched entries |
| 1.1 (lines 89, 119, 188) | AdicEtaleGeometry §A1.7 (`etale-site-and-geometric-points`, `etale-enough-points`) | main, lines 3323, 3384 | yes: geometric points, fibre functors, the conservative family | untouched entries |
| 1.1 (line 51) | AdicEtaleGeometry §A1.11 (`corrected-covers-pretopology`) | main, line 4439 | yes: corrected coverings form a pretopology | untouched entry |
| 1.1 (lines 51–173) | AdicEtaleGeometry §A1.12 (`pro-etale-site-corrected`, `proetale-projection-nu`, `proetale-coherence`, `proetale-slice`, `profinite-set-objects`) | main, lines 4495, 4561, 4578, 4629, 4655 | yes: `X_proét`, `ν`, qcqs presentations, slices, `U × S` | locally noetherian, as 1.1's pro-étale clauses assume |
| 1.1 (line 119) | AdicEtaleGeometry §A1.15 (`proetale-topos-enough-points`) | main, line 5418 | yes: `Sh(X_proét)` has enough points for qcqs `|X|` | untouched entry |
| 1.1 (line 188) | AdicEtaleGeometry A2.6a (`analytification-etale-site`) | main, line 7311 | yes: morphism of sites `X^ad_ét → X_ét`, `X` locally of finite type over `k` | cited as "layer A2.6a"; it is a section of Layer A2 |
| 1.1 (line 51) | DiamondsAndVStacks §D0.13 (*Bounded pro-objects*) | main, line 490 | yes: the bounded pro-category | untouched entry |
| 1.1 (line 51) | DiamondsAndVStacks §D0.23 (`cutoff-cardinal`) | main, line 1140 | yes: a cofinal class of cutoff cardinals | untouched entry |
| 1.1 (line 51) | DiamondsAndVStacks §D0.24 (`completion-cardinality-bound`) | main, line 1181 | yes: cardinality of a completion below a strong limit `κ` | untouched entry |
| 1.1 (line 173) | EtaleCohomologyFoundations §0.7 | main, line 724 | yes: open-immersion extension by zero, left adjoint of restriction, composition and base change | scheme analogue |
| 1.1 (line 188) | EtaleCohomologyFoundations §F.0.1 | main, line 129 | yes: geometric stalks through `Scheme.pointSmallEtale`, exact and conservative | scheme analogue |
| 1.1 (line 173) | SchemeAndStackFoundations §2.1 | main, line 4491 | yes: `Sheaf.derivedPushforward`, transport along morphisms of sites | untouched entry |
| 1.1 (line 173) | SchemeAndStackFoundations §2.5 | main, line 4668 | yes: slice-site cohomology | untouched entry |
| 1.2 (line 278) | AdicSpacesPartIV §R4.8 | this head, line 998 | yes: `j_!` of the boundary complement | |
| 1.2 (lines 246, 278) | AdicEtaleGeometry §A1.3 (`etale-morphism`, `finite-etale-local-to-global`) | main, lines 2589, 2556 | yes: étale morphisms; finite étale recognition over strongly sheafy affinoids | untouched entries |
| 1.2 (lines 236, 278) | AdicEtaleGeometry §A1.5 (`etale-base-change`, `etale-diagonal`) | main, lines 2712, 2794 | yes: base change; diagonal of an étale map is an open immersion | untouched entries |
| 1.2 (lines 236, 278) | AdicEtaleGeometry §A1.6 (`etale-site`, `slice-site`) | main, lines 2875, 3077 | yes: `X_ét` and the slice equivalence | untouched entries |
| 1.2 (lines 236, 246, 298) | AdicEtaleGeometry §A1.7 (`geometric-point-etale-split`, `etale-site-and-geometric-points`, `etale-enough-points`) | main, lines 3287, 3323, 3384 | yes: étale maps to `Spa(C, C⁺)` split near the closed point; points; conservativity | untouched entries |
| 1.2 (line 236) | AdicSpacesPartII §R0.0 (`locally-spectral-space`) | this head, line 229 (main 228) | yes: locally spectral spaces and maps | untouched entry |
| 1.2 (line 236) | AdicSpacesPartII §R0.6 (`locally-huber-standard`) | this head, line 3210 (main 3209) | yes: locally Huber-standard adic spaces | untouched entry |
| 1.2 (line 236) | AdicSpacesPartII §R0.16 (`differentials-unramified-smooth-etale`) | this head, line 5963 (main 5962) | yes: Huber's étale morphisms of adic spaces | untouched entry |
| 1.2 (line 236) | AdicSpacesPartII §R0.17 (`etale-algebraic-model`) | this head, line 6612 (main 6611) | yes: algebraic models of affinoid étale maps, Huber 1.7.3(iii) | untouched entry |
| 1.2 (line 236) | AdicSpacesPartII §R0.19.2 (*Pro-constructible subsets: closedness …*) | this head, line 7239 (main 7238) | yes: the bold unit of that title | untouched entry |
| 1.2 (line 288) | EnhancedDerivedSheaves §§0.1–0.4 | main, lines 296–454 | yes: enhanced derived category, `K`-injective replacements (0.2), `coefficientComparison` (0.4) | untouched entries |
| 1.3 (lines 310, 360) | AdicSpacesPartIV §R4.3 | this head, line 278 | yes; line 358 also uses R4.8 | C01 |
| 1.3 (line 380) | AdicEtaleGeometry §A1.1 (`strongly-sheafy-huber-pair`) | main, line 1884 | yes | untouched entry |
| 1.3 (lines 350, 370, 380) | AdicEtaleGeometry §A1.3 (`finite-etale-morphism`, `finite-etale-local-to-global`) | main, lines 2499, 2556 | yes: finite étale morphisms and their affinoid recognition | untouched entries |
| 1.3 (line 380) | AdicEtaleGeometry §A1.5 (`etale-base-change`) | main, line 2712 | yes | untouched entry |
| 1.3 (lines 320, 370, 380) | AdicEtaleGeometry §A1.6 (`etale-site`, `basis-comparison`, `etale-covering-reduction`, `etale-structure-sheaf`) | main, lines 2875, 3002, 3050, 2979 | yes: reduction of coverings to a cover-dense affinoid class; sheaf criterion | untouched entries |
| 1.3 (line 340) | AdicEtaleGeometry §A1.10 (`pro-etale-surjective-etale-descent`) | main, line 3915 | yes: surjective étale maps come from a finite stage | untouched entry |
| 1.3 (lines 320, 330, 340) | AdicEtaleGeometry §A1.11 (`corrected-covers-pretopology`, `profinite-g-sets-site`, `profinite-group-tower`, `finite-etale-tower`) | main, lines 4439, 4269, 4391, 4114 | yes | untouched entries |
| 1.3 (lines 310–393) | AdicEtaleGeometry §A1.12 (`proetale-projection-nu`, `pro-etale-site-corrected`, `proetale-coherence`, `nu-pullback-sections-qcqs`, `profinite-galois-cover-is-covering`, `profinite-set-objects`) | main, lines 4561, 4495, 4578, 4604, 4687, 4655 | yes: `ν`, sections of `ν^*F` on qcqs objects, Galois covers | untouched entries |
| 1.3 (line 330) | AdicEtaleGeometry §A1.13 (`free-g-profinite-sections-exact`, `profinite-etale-galois-sets`) | main, lines 4915, 4997 | yes: `X_profét ≃ π₁-pfsets`; sections over free `G`-sets exact | untouched entries |
| 1.3 (line 370) | AdicSpacesPartII §R0.19.10 (`quasicompact-objects-in-a-topos`) | this head, line 7725 (main 7724) | yes: qcqs objects, algebraic topoi | untouched entry |
| 1.3 (line 380) | AdicSpacesPartIII §R3.5 (`finite-projective-module-acyclicity`, `vector-bundle-global-generation`, `finite-projective-etale-descent`) | main, lines 9606, 9617, 9627 | yes: acyclicity of `P̃`, global generation, finite étale descent | untouched entries |
| 1.3 (line 370) | DiamondsAndVStacks §D0.18 (`filtered-colimits-and-cohomology-on-coherent-sites`) | main, line 712 | yes: cohomology commutes with filtered colimits on algebraic topoi | untouched entry |
| 1.3 (lines 310–340) | DiamondsAndVStacks §D0.19 | main, line 806 | yes: Čech-to-derived, Leray, acyclic-basis comparison | untouched entries |
| 1.3 (lines 330, 393) | DiamondsAndVStacks §D0.23 (`cutoff-cardinal`) | main, line 1140 | yes | untouched entries |
| 1.3 (line 393) | EnhancedDerivedSheaves §§0.1–0.4 | main, lines 296–454 | yes: derived limits (0.3) | untouched entry |
| 1.3 (line 393) | PerfectoidSpaces layers P3, P5, P7 | main, lines 7518, 11030, 14819 | yes: almost purity and the étale site; finite-stage étale descent; tilde-limits | untouched entry |
| 4.5 (line 2475) | AdicSpacesPartIV §R4.4 | this head, line 333 | yes: Huber 2.1.4 | |
| 4.5 (lines 2435, 2465) | AdicSpacesPartIII §R2.2 (`formal-schemes-of-type-S`) | main, line 3724 | yes: formal schemes of type (S) | untouched entries |
| 4.5 (lines 2435, 2465, 2475) | AdicSpacesPartIII §R2.3 (`generic-fibre-functor-d`, `raynaud-generic-fibre`, `generic-fibre-fibre-products`) | main, lines 4134, 4266, 4332 | yes: Huber's `d(X)`, Raynaud comparison, fibre products | untouched entries |
| 4.5 (line 2491) | AdicSpacesPartIII §R2.8 (`formal-completion-and-algebraic-comparison`) | main, line 6790 | yes: `σ: d(X̂) → X` and the comparison `φ` | untouched entry |
| 4.5 (line 2475) | AdicSpacesPartII layer R1 (`rigid-adic-comparison-functor`) | this head, line 9801 (§R1.7; main 9798) | yes: Huber's functor `r_K` | untouched entry |
| 4.5 (line 2491) | DiamondsAndVStacks layer D0 | main, line 194 | yes: the generic sheaf interface | untouched entry |
| 4.5 (line 2455) | EtaleCohomologyFoundations §F.3a | main, line 1178 | yes: henselian traits and inertia | untouched entry |
| 4.5 (line 2455) | LefschetzPencilsAndVanishingCycles §0.2 | main, line 170 | yes: the topos `Y ×_s S` | untouched entry |
| 4.5 (line 2455) | LefschetzPencilsAndVanishingCycles §0.3 | main, line 241 | yes: the functors `Ψ_η`, `Ψ` | untouched entry |
| 4.5 (lines 2455, 2465) | LefschetzPencilsAndVanishingCycles §0.5 | main, line 341 | yes: `RΨ`, `RΦ`, the vanishing triangle | untouched entries |
| 4.5 (line 2465) | LefschetzPencilsAndVanishingCycles §0.6 | main, line 386 | yes: functoriality, the specialization sequence | untouched entry |
| 4.5 (lines 2455, 2465) | SchemeAndStackFoundations §2.1 | main, line 4491 | yes: `Sheaf.derivedPushforward` | untouched entries |
| 4.5 (lines 2455, 2465) | SchemeAndStackFoundations §0.23a | main, line 2087 | yes: étale topological invariance | untouched entries |

- Source locators checked: Jannsen 1988 (1.1), (1.6), (2.2), §3 with (3.1) and Theorem 3.2, printed pp. 210–217; Kedlaya–Liu Definition 8.2.16, Lemma 8.2.17, Remark 8.2.18, Definition 8.2.19, pp. 162–163.
- Library declarations opened at the pin (5): Mathlib `CategoryTheory.Functor.IsDenseSubsite.sheafEquiv` (Sites/DenseSubsite/Basic.lean); `CategoryTheory.Sheaf.isGrothendieckAbelian_of_essentiallySmall` (Abelian/GrothendieckAxioms/Sheaf.lean, line 79); `CategoryTheory.IsGrothendieckAbelian.enoughInjectives` (Abelian/GrothendieckCategory/EnoughInjectives.lean, line 377); `CategoryTheory.Functor.rightDerivedFunctorPlus` (DerivedCategory/RightDerivedFunctorPlus.lean, line 49); `continuousCohomology` (RepresentationTheory/Homological/ContCohomology/Basic.lean, line 132, on `TopRep k G`). Mathlib's `AlgebraicGeometry/Sites/ElladicCohomology.lean` is pro-étale ℓ-adic cohomology of schemes, not this object.
- Cross-roadmap citations resolved: 70 (table above). That is 18 for 1.11 and the re-pointed entries. The other 52 are the untouched entries of the `*Needs:*` lines of 1.1, 1.2, 1.3 and 4.5. Every cited label is defined under the cited section, on `main` and at this head.
- Automatic checks: every check passed at this head. Dependency check: `depcheck: 24 roadmaps, 108 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings (lines 78, 96, 114, 125) and nothing else. The file is unchanged and the diff adds no headline, so no `#check` comparison changed.
- Record: no layer, section or item removed or retitled. One heading (1.11) was added at the end of Layer 1, before its Examples.
- Previous review (of another pull request, at `04ccaa5`): no finding. Its C01, N01 and N02 are unrepaired and lie in untouched text (now C03, N02, N03). Its question on Huber Corollary 7.5.5 is untouched by this change.
- Pull-request text: the table row matches the 1.11 heading. "Six *Needs:* entries" counts lines 109, 158, 278, 310, 360 and 2475. "Seven other R4 sections" is right for the eight R4 sections on `main`. "The 4 ClassicalAdicEtaleCohomology sections" is right: 1.1, 1.2, 1.3 and 4.5. Nothing is contradicted. The confirmation the description asks for is C01.
- Downstream-use check: not run (review of the change); 1.11 adds no headline.

Overlap check: read AdicEtaleGeometry, EtaleCohomologyFoundations and GaloisActionOnEtaleCohomology. AdicEtaleGeometry A1.9 owns the Kedlaya–Liu site `X_ét^Y`, which 1.11 cites; no roadmap forms sheaf categories or cohomology on it. This roadmap §1.11 owns continuous ℓ-adic cohomology of adic and Yoneda-adic spaces, with its topology. GaloisActionOnEtaleCohomology §3.1 restates that group for `X_C` and identifies it with §1.11, citing it in its `*Needs:*`. The scheme realization belongs to EtaleCohomologyFoundations §F.4.2, cited as the analogue. Nothing else is shared. The one other open pull request changing this folder (a metadata change) merges cleanly with this one.

Source independence: changed passages only. Six passages of 1.11 were compared with 2 sources (Jannsen 1988, §§1–3; Kedlaya–Liu §8.2): the definition, the Milnor statement, the injective-tower statement, the Galois Check, the site and the base-change clause (d). The longest shared run is 4 words ("complex of continuous cochains", a standard term). The largest share of the README's locators is Huber (1996), about 180 mentions, and it is unreadable; the change cites none of it. Contents were not compared because no layer was added, removed or reordered.

Research link: Section 1.11 transposes Jannsen's (1988) continuous étale cohomology to Kedlaya–Liu's étale site of preadic spaces (arXiv:1301.0792). ProetaleCohomologyOfPAdicCurvesAndTowers §1.1 uses it to compare with pro-étale cohomology, following Colmez–Dospinescu–Nizioł (2020, Stein spaces); GaloisActionOnEtaleCohomology §3.1 uses it for Galois representations. Rests on the READMEs and on Jannsen's and Kedlaya–Liu's texts.

## Not verifiable

- Huber (1996), the work with the most locators in the README: paywalled, recorded as uncertified. The change cites none of its locators.

## Source issues

- none

## For the human reviewers

- none

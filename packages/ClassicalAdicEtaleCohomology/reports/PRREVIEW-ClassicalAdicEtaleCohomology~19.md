# Review of ClassicalAdicEtaleCohomology (pull request #6636 at b8ec068)

**Verdict:** accepted

**Summary.** An incremental re-review of 65 changed lines since `b8ec3cd`. All of them are the text of main, brought in by merging main into the branch (Section 1.11 on preadic and continuous `ℓ`-adic cohomology, and supplier citations sharpened from layers to sections); against main the folder still differs only by the route sentence and the `*Needs:*` line of the top-degree trace composition in Section 9.4, which the previous review accepted. The merged passages resolve against their suppliers and the Jannsen locators of Section 1.11 agree with the text. There is no finding, no small correction and no format note; nothing needs a human decision.

## Previous findings

- (The previous report, of `b8ec3cd`, had no finding R01, R02, …, no small correction and no format note.)

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 9.4, top-degree trace composition, with its `*Needs:*` line (the pull request's one change; text identical to `b8ec3cd`) | Leray corner; `d=e=0` | `E₂^{p,q}=0` for `p>2e` or `q>2d`, so only `E₂^{2e,2d}` in degree `2(d+e)`; `d=e=0`: `(gf)_!=g_!f_!` | consistent; inputs §8.3, §8.4, D0.19 | none |
| 1.11, Milnor sequence and continuous `H⁰` (merged from main) | `X` connected, `F_•=ℤ_ℓ`; `X=⊔_ℕ Spa(C,O_C)` | connected: `lim¹ H⁻¹=0`, `lim_m ℤ/ℓᵐ=ℤ_ℓ`; disjoint union: `lim_m ∏_n ℤ/ℓᵐ=∏_n ℤ_ℓ`, quasi-compact opens = finite subsets, product topology | both Checks true; the second separates the topology (ii) from the `ℓ`-adic one (`∏ℤ_ℓ` with `ℓ`-adic topology is not compact) | none |
| 1.11, derived reduction sequence `0→Hⁿ_cont/ℓᵐ→Hⁿ(X,ℤ/ℓᵐ(i))→Hⁿ⁺¹_cont[ℓᵐ]→0` | `X=Spa(C,O_C)`, `n=0`; kernel claim | `ℤ_ℓ/ℓᵐ=ℤ/ℓᵐ`, `H¹_cont=0`, so `0→ℤ/ℓᵐ→ℤ/ℓᵐ→0→0`; kernel of `Hⁿ_cont→Hⁿ(ℤ/ℓᵐ)` is `ℓᵐHⁿ_cont` by exactness on the left | consistent with the supporting statement on the `ℓ`-adic topology | none |

The rows of the previous review for untouched statements stand as in the previous review, of `b8ec3cd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AdicEtaleGeometry §A1.6 (`basis-comparison`, `etale-site`, `etale-structure-sheaf`, `slice-site`) | yes: `A1.6 the étale and finite étale sites` | yes: the cited items stand in that section under these labels | citation untouched since `b8ec3cd` |
| 1.1 | AdicEtaleGeometry §A1.1 (`strongly-sheafy-huber-pair`) | yes: `A1.1 strongly sheafy rings` | yes: the cited item stands in that section under this label | citation untouched since `b8ec3cd` |
| 1.1 | AdicEtaleGeometry §A1.12 (`pro-etale-site-corrected`, `proetale-projection-nu`, `proetale-coherence`, `profinite-set-objects`, `proetale-slice`) | yes: `A1.12 the pro-étale site` | yes: the cited items stand in that section under these labels | citation untouched since `b8ec3cd` |
| 1.1 | AdicEtaleGeometry §A1.11 (`corrected-covers-pretopology`) | yes: `A1.11 the corrected covering condition` | yes: the cited item stands in that section under this label | citation untouched since `b8ec3cd` |
| 1.1 | DiamondsAndVStacks §D0.23 (`cutoff-cardinal`) | yes: `D0.23 Cutoff cardinals` | yes: the cited item stands in that section under this label | citation untouched since `b8ec3cd` |
| 1.1 | DiamondsAndVStacks §D0.24 (`completion-cardinality-bound`) | yes: `D0.24 Cardinality of a completion` | yes: the cited item stands in that section under this label | citation untouched since `b8ec3cd` |
| 1.1 | DiamondsAndVStacks §D0.13 | yes: `D0.13 Bounded pro-objects` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 1.1 | AdicEtaleGeometry §A1.7 (`etale-site-and-geometric-points`, `etale-enough-points`) | yes: `A1.7 geometric points, enough points, strict localisations` | yes: the cited items stand in that section under these labels | citation untouched since `b8ec3cd` |
| 1.1 | AdicEtaleGeometry §A1.5 (`etale-open-map`, `etale-base-change`) | yes: `A1.5 stability properties` | yes: the cited items stand in that section under these labels | citation untouched since `b8ec3cd` |
| 1.1 | AdicSpacesPartIV §R4.3 (`proetale-site-functoriality`) | yes: `R4.3 the pro-étale site and ν` | yes: the pro-étale site, `ν` and its functoriality in `X` | citation sharpened from "layer R4" by the merge of main |
| 1.1 | AdicEtaleGeometry §A1.15 (`proetale-topos-enough-points`) | yes: `A1.15 points` | yes: the cited item stands in that section under this label | citation untouched since `b8ec3cd` |
| 1.1 | EtaleCohomologyFoundations §0.7 | yes: `0.7 Derived localization with supports` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 1.1 | SchemeAndStackFoundations §2.1 | yes: `2.1 Pullback and higher direct images on sites` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 1.1 | SchemeAndStackFoundations §2.5 | yes: `2.5 Slice sites, Godement resolutions, flasque sheaves, Grothendieck vanishing, filtered colimits` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 1.1 | AdicEtaleGeometry §A2.6a (`analytification-etale-site`) | yes: `A2.6a analytification and the étale site` | yes: the cited item stands in that section under this label | citation untouched since `b8ec3cd` |
| 1.1 | EtaleCohomologyFoundations §F.0.1 | yes: `F.0.1 Finite and constructible étale module sheaves` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 1.2 | AdicEtaleGeometry §A1.6 (`etale-site`, `slice-site`) | yes: `A1.6 the étale and finite étale sites` | yes: the cited items stand in that section under these labels | citation untouched since `b8ec3cd` |
| 1.2 | AdicEtaleGeometry §A1.5 (`etale-base-change`, `etale-diagonal`) | yes: `A1.5 stability properties` | yes: the cited items stand in that section under these labels | citation untouched since `b8ec3cd` |
| 1.2 | AdicEtaleGeometry §A1.7 (`geometric-point-etale-split`, `etale-enough-points`, `etale-site-and-geometric-points`) | yes: `A1.7 geometric points, enough points, strict localisations` | yes: the cited items stand in that section under these labels | citation untouched since `b8ec3cd` |
| 1.2 | AdicSpacesPartII §R0.6 (`locally-huber-standard`) | yes: `R0.6 adic morphisms, finiteness classes and locally noetherian spaces` | yes: the cited item stands in that section under this label | citation untouched since `b8ec3cd` |
| 1.2 | AdicSpacesPartII §R0.16 (`differentials-unramified-smooth-etale`) | yes: `R0.16 flat, unramified, smooth and étale morphisms` | yes: the cited item stands in that section under this label | citation untouched since `b8ec3cd` |
| 1.2 | AdicSpacesPartII §R0.17 (`etale-algebraic-model`) | yes: `R0.17 local structure of étale and smooth morphisms; étale affinoid morphisms over a field` | yes: the cited item stands in that section under this label | citation untouched since `b8ec3cd` |
| 1.2 | AdicSpacesPartII §R0.0 (`locally-spectral-space`) | yes: `R0.0 Locally spectral spaces and locally spectral maps` | yes: the cited item stands in that section under this label | citation untouched since `b8ec3cd` |
| 1.2 | AdicSpacesPartII §R0.19.2 | yes: `R0.19.2 Pro-constructible subsets` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 1.2 | AdicEtaleGeometry §A1.3 (`etale-morphism`, `finite-etale-local-to-global`) | yes: `A1.3 finite étale and étale morphisms` | yes: the cited items stand in that section under these labels | citation untouched since `b8ec3cd` |
| 1.2 | AdicSpacesPartIV §R4.8 (`boundary-complement-restriction`) | yes: `R4.8 restriction to the boundary complement` | yes: restriction to the non-quasi-compact boundary complement | citation sharpened from "layer R4" by the merge of main |
| 1.2 | EnhancedDerivedSheaves §0.1 | yes: `0.1 Enhanced derived sheaf categories` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 1.2 | EnhancedDerivedSheaves §0.2 | yes: `0.2 Replacements on ringed sites` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 1.2 | EnhancedDerivedSheaves §0.3 | yes: `0.3 Tensor, internal Hom and derived limits` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 1.2 | EnhancedDerivedSheaves §0.4 | yes: `0.4 Coherent derived functors` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 1.3 | AdicEtaleGeometry §A1.12 (`proetale-projection-nu`, `proetale-coherence`, `nu-pullback-sections-qcqs`, `pro-etale-site-corrected`, `profinite-galois-cover-is-covering`, `profinite-set-objects`) | yes: `A1.12 the pro-étale site` | yes: the cited items stand in that section under these labels | citation untouched since `b8ec3cd` |
| 1.3 | DiamondsAndVStacks §D0.19 | yes: `D0.19 Čech-to-derived, Leray and the acyclic-basis comparison` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 1.3 | AdicSpacesPartIV §R4.3 (`proetale-site-functoriality`) | yes: `R4.3 the pro-étale site and ν` | yes: the pro-étale site, `ν` and its functoriality in `X` | citation sharpened from "layer R4" by the merge of main |
| 1.3 | AdicEtaleGeometry §A1.6 (`basis-comparison`, `etale-covering-reduction`, `etale-site`, `etale-structure-sheaf`) | yes: `A1.6 the étale and finite étale sites` | yes: the cited items stand in that section under these labels | citation untouched since `b8ec3cd` |
| 1.3 | AdicEtaleGeometry §A1.11 (`corrected-covers-pretopology`, `profinite-g-sets-site`, `profinite-group-tower`, `finite-etale-tower`) | yes: `A1.11 the corrected covering condition` | yes: the cited items stand in that section under these labels | citation untouched since `b8ec3cd` |
| 1.3 | AdicEtaleGeometry §A1.13 (`free-g-profinite-sections-exact`, `profinite-etale-galois-sets`) | yes: `A1.13 profinite G-sets and the pro-finite-étale site` | yes: the cited items stand in that section under these labels | citation untouched since `b8ec3cd` |
| 1.3 | DiamondsAndVStacks §D0.23 (`cutoff-cardinal`) | yes: `D0.23 Cutoff cardinals` | yes: the cited item stands in that section under this label | citation untouched since `b8ec3cd` |
| 1.3 | AdicEtaleGeometry §A1.10 (`pro-etale-surjective-etale-descent`) | yes: `A1.10 pro-étale morphisms and the underlying space` | yes: the cited item stands in that section under this label | citation untouched since `b8ec3cd` |
| 1.3 | AdicEtaleGeometry §A1.3 (`finite-etale-morphism`, `finite-etale-local-to-global`) | yes: `A1.3 finite étale and étale morphisms` | yes: the cited items stand in that section under these labels | citation untouched since `b8ec3cd` |
| 1.3 | AdicSpacesPartIV §R4.8 (`boundary-complement-restriction`) | yes: `R4.8 restriction to the boundary complement` | yes: the non-quasi-compact boundary complement of the non-example | sharpened by the merge of main; marked "for the non-example" |
| 1.3 | AdicSpacesPartII §R0.19.10 (`quasicompact-objects-in-a-topos`) | yes: `R0.19.10 Quasicompact and quasiseparated objects; algebraic topoi` | yes: the cited item stands in that section under this label | citation untouched since `b8ec3cd` |
| 1.3 | DiamondsAndVStacks §D0.18 (`filtered-colimits-and-cohomology-on-coherent-sites`) | yes: `D0.18 Filtered colimits and cohomology on algebraic topoi` | yes: the cited item stands in that section under this label | citation untouched since `b8ec3cd` |
| 1.3 | AdicEtaleGeometry §A1.1 (`strongly-sheafy-huber-pair`) | yes: `A1.1 strongly sheafy rings` | yes: the cited item stands in that section under this label | citation untouched since `b8ec3cd` |
| 1.3 | AdicEtaleGeometry §A1.5 (`etale-base-change`) | yes: `A1.5 stability properties` | yes: the cited item stands in that section under this label | citation untouched since `b8ec3cd` |
| 1.3 | AdicSpacesPartIII §R3.5 (`finite-projective-module-acyclicity`, `vector-bundle-global-generation`, `finite-projective-etale-descent`) | yes: `R3.5 vector bundles on sheafy Tate affinoids and uniform rings` | yes: the cited items stand in that section under these labels | citation untouched since `b8ec3cd` |
| 1.3 | PerfectoidSpaces layer P3 | yes: `P3` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 1.3 | PerfectoidSpaces layer P5 | yes: `## Layer P5: cofiltered limits and finite-stage étale descent` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 1.3 | PerfectoidSpaces layer P7 | yes: `## Layer P7: tilde-limits and Frobenius-controlled towers` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 1.3 | EnhancedDerivedSheaves §0.1 | yes: `0.1 Enhanced derived sheaf categories` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 1.3 | EnhancedDerivedSheaves §0.2 | yes: `0.2 Replacements on ringed sites` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 1.3 | EnhancedDerivedSheaves §0.3 | yes: `0.3 Tensor, internal Hom and derived limits` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 1.3 | EnhancedDerivedSheaves §0.4 | yes: `0.4 Coherent derived functors` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 1.11 | AdicEtaleGeometry §A1.2 (`finite-etale-affinoid-algebra`) | yes: `A1.2 the Huber pair of a finite étale algebra` | yes: finite étale algebras over a Huber pair | on main |
| 1.11 | AdicEtaleGeometry §A1.9 (`etale-site-generalized`) | yes: `A1.9 the Kedlaya–Liu site of an arbitrary analytic adic space` | yes: the Kedlaya–Liu site with its jointly surjective étale coverings | on main |
| 1.11 | AdicEtaleGeometry §A1.16 (`huber-pair-rational-site`, `generalized-adic-presentation`, `yoneda-adic-open-immersions`, `yoneda-adic-ind-ringed-description`, `adic-spaces-in-yoneda-adic-spaces`, `yoneda-adic-analytic-tate-local`, `yoneda-adic-fibre-products`) | yes: `A1.16 generalized adic presentations` | yes: Yoneda-adic spaces with fibre products, open immersions and the ind-ringed description | on main |
| 1.11 | EnhancedDerivedSheaves §0.3 | yes: `0.3 Tensor, internal Hom and derived limits` | yes: derived limits of towers and the Milnor sequence, with the Mittag-Leffler vanishing of `lim¹` | on main |
| 4.5 | AdicSpacesPartIII §R2.2 (`formal-schemes-of-type-S`) | yes: `R2.2 admissible formal schemes and admissible blow-ups, type (S) and FS_C` | yes: the cited item stands in that section under this label | citation untouched since `b8ec3cd` |
| 4.5 | AdicSpacesPartIII §R2.3 (`generic-fibre-functor-d`, `generic-fibre-fibre-products`, `raynaud-generic-fibre`) | yes: `R2.3 generic fibres` | yes: the cited items stand in that section under these labels | citation untouched since `b8ec3cd` |
| 4.5 | LefschetzPencilsAndVanishingCycles §0.5 | yes: `0.5 RΨ, RΦ, the vanishing triangle and Milnor fibres` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 4.5 | LefschetzPencilsAndVanishingCycles §0.3 | yes: `0.3 The functors Ψ_η and Ψ` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 4.5 | EtaleCohomologyFoundations §F.3a | yes: `F.3a Henselian traits, inertia and the tame character` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 4.5 | LefschetzPencilsAndVanishingCycles §0.2 | yes: `0.2 The topos Y ×_s S and its galoisian description` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 4.5 | SchemeAndStackFoundations §2.1 | yes: `2.1 Pullback and higher direct images on sites` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 4.5 | SchemeAndStackFoundations §0.23a | yes: `0.23a Étale topological invariance` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 4.5 | LefschetzPencilsAndVanishingCycles §0.6 | yes: `0.6 Functoriality and the specialization sequence` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 4.5 | AdicSpacesPartIV §R4.4 (`etale-site-and-rigid-comparison`) | yes: `R4.4 rigid comparison` | yes: the étale site comparison with the rigid generic fibre | citation sharpened from "layer R4" by the merge of main |
| 4.5 | AdicSpacesPartII layer R1 (`rigid-adic-comparison-functor`) | yes: `## Layer R1: analytification and algebraic correspondences` | yes: the cited item stands in that section under this label | citation untouched since `b8ec3cd` |
| 4.5 | DiamondsAndVStacks layer D0 | yes: `## Layer D0: spectral, categorical and size foundations` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 4.5 | AdicSpacesPartIII §R2.8 (`formal-completion-and-algebraic-comparison`) | yes: `R2.8 formal completions of schemes and the good-reduction locus` | yes: the cited item stands in that section under this label | citation untouched since `b8ec3cd` |
| 4.5a | EtaleCohomologyFoundations §F.3a | yes: `F.3a Henselian traits, inertia and the tame character` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 4.5a | LefschetzPencilsAndVanishingCycles §0.5 | yes: `0.5 RΨ, RΦ, the vanishing triangle and Milnor fibres` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 4.5a | LefschetzPencilsAndVanishingCycles §0.8 | yes: `0.8 Adic and rational coefficients` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 4.5a | LefschetzPencilsAndVanishingCycles §0.7 | yes: `0.7 Constructibility, coefficient change and change of trait` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 4.5a | LefschetzPencilsAndVanishingCycles §6.2 | yes: `6.2 Perverse sheaves over a trait and exactness` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 4.5a | LefschetzPencilsAndVanishingCycles §0.8a | yes: `0.8a Nearby-cycle and Betti comparison` | yes: the nearby-cycle and inertia comparison target stands in §0.8a | now names the target *Nearby-cycle and inertia comparison* inside §0.8a |
| 4.5a | LefschetzPencilsAndVanishingCycles §2.8 | yes: `2.8 The Picard–Lefschetz formula for a proper family` | yes: the Picard–Lefschetz formula for a proper family | now gives §2.8 its actual title; the old parenthetical "complex Milnor fibres" is gone |
| 4.5a | EtaleCohomologyFoundations §F.4 | yes: `F.4.0 Stable lattices and integral models` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 4.5a | EtaleCohomologyFoundations §F.8 | yes: `F.8 Perverse t-structures over a field` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 9.4 | AdicEtaleGeometry layer A2 (`relative-dimension-rank-one-fibres`, `smooth-local-ball-charts`, `relative-closed-polydisc`, `smooth-pure-relative-dimension`, `dimension-of-adic-spaces`) | yes: `## Layer A2: separatedness, smooth charts, and classical analytic geometry` | yes: the cited items stand in that section under these labels | citation untouched since `b8ec3cd` |
| 9.4 | AdicSpacesPartII layer R0 (`etale-smooth-composition`) | yes: `## Layer R0: morphisms and admissible affinoid products` | yes: the cited item stands in that section under this label | citation untouched since `b8ec3cd` |
| 9.4 | DiamondsAndVStacks §D0.19 | yes: `D0.19 Čech-to-derived, Leray and the acyclic-basis comparison` | yes: the Leray spectral sequence with its bounded-below relative form | the pull request's one change; unchanged since `b8ec3cd` |
| 9.4 | EnhancedDerivedSheaves §0.1 | yes: `0.1 Enhanced derived sheaf categories` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 9.4 | EnhancedDerivedSheaves §0.2 | yes: `0.2 Replacements on ringed sites` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 9.4 | EnhancedDerivedSheaves §0.3 | yes: `0.3 Tensor, internal Hom and derived limits` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 9.4 | EnhancedDerivedSheaves §0.4 | yes: `0.4 Coherent derived functors` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 9.4 | AdicSpacesPartIII layer R3 | yes: `## Layer R3: coherent sheaves and finite traces` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 9.4 | EtaleCohomologyFoundations §0.7 | yes: `0.7 Derived localization with supports` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 9.4 | EtaleCohomologyFoundations §0.8 | yes: `0.8 Algebraic proper supports and finite traces` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 9.4 | EtaleCohomologyFoundations §0.9 | yes: `0.9 Algebraic cycle classes and the projective bundle formula` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 9.4 | EtaleCohomologyFoundations §0.10 | yes: `0.10 Relative purity and normal-crossings restriction` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |
| 9.4 | EtaleCohomologyFoundations §0.11 | yes: `0.11 Algebraic smooth trace and curve duality` | yes: the section has the subject its `*Needs:*` line names | citation untouched since `b8ec3cd` |

- Source locators checked against the text: 3, all in Section 1.11. Jannsen1988: the definition of §3 and sequence (3.1) on printed p. 216 (lines 398–405); Theorem (3.2) beginning p. 216 and continuing on p. 217 (lines 413–416); Theorem (2.2) on p. 215 (line 360). The printed page is the page marker plus 205.
- Library declarations opened: 0 (the changed passages add no library name; `Suggested.lean` is unchanged since `b8ec3cd`).
- Cross-roadmap citations resolved: 91 rows in 10 roadmaps (table above): every cross-roadmap citation of a `*Needs:*` line of Sections 1.1, 1.2, 1.3, 1.11, 4.5, 4.5a and 9.4, each cited section and each cited label found at this head. The citations the change touches (AdicSpacesPartIV §§R4.3, R4.4, R4.8; AdicEtaleGeometry §§A1.2, A1.9, A1.16; EnhancedDerivedSheaves §0.3; LefschetzPencilsAndVanishingCycles §§0.8a, 2.8; DiamondsAndVStacks §D0.19) were read for what they state; for the untouched ones the cited section and label were located and their use stands as in the previous review.
- Record comparison with the README at the merge base: 11 layers, none removed, retitled or added; against the merge base and against main the folder changes 4 lines (3 insertions, 1 deletion), no heading and no Lean declaration.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/ClassicalAdicEtaleCohomology/Suggested.lean`: four `declaration uses sorry` warnings (lines 78, 96, 114, 125), nothing else.
- Pull request text against the head: "20 roadmaps" matches the 20 README files changed against main; "adds no roadmap targets and introduces no new mathematical statements" holds for this folder; "The goal lists are generated by the main-branch sync" matches the head, which changes no file outside the 20 roadmap folders. The head merges cleanly with main and with the one other open pull request that changes this folder.
- Seeded sample: none of the fifteen sampled targets lies in a changed passage (Section 1.10 is untouched; the new text is 1.11). Downstream use: not rerun (incremental re-review).

Overlap check: read AdicEtaleGeometry, EtaleCohomologyFoundations and AdicSpacesPartIV scope sections as they bear on Sections 1.11 and 9.4; nothing shared. The Kedlaya–Liu site and Yoneda-adic spaces stay with AdicEtaleGeometry §§A1.9 and A1.16; their cohomology and continuous `ℓ`-adic cohomology are Section 1.11's, as the ownership paragraph of this README now says.

Source independence: changed passages only. 3 passages of Section 1.11 compared with 1 source (Jannsen1988, §§2–3), none shared: the README states the tower definition, the Milnor sequence and the topology in its own formulation on adic sites. Locator shares not recounted and contents not compared: no layer added, removed or reordered.

Research link: the trace composition of Section 9.4 is the compatibility used to build the smooth trace and Poincaré duality for rigid and adic spaces, after Huber (1996), Zavyalov's mod-p Poincaré duality paper and Li–Reinecke–Zavyalov's relative Poincaré duality; rests on the README's Summary and the locators of Sections 9.4–9.6.

## Not verifiable

- Kedlaya–Liu, Relative p-adic Hodge theory: Foundations, §8.2 (Definitions 8.2.16, 8.2.19, Lemma 8.2.17, the locators of Section 1.11 that came with the merge of main): not in the sources cache and not opened in this review; the pull request itself changes none of that text.
- Zavyalov, Mod-p Poincaré Duality in p-adic analytic geometry, §5.3 (the locators of the statement of 9.4 whose needs line the pull request changes): not opened; the change alters neither the statement nor its locators.
- Huber (1996): settled as uncertified; the changed passages cite none of it.

## Source issues

- none

## For the human reviewers

- none

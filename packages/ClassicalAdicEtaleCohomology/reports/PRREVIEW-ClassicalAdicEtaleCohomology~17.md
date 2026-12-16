# Review of ClassicalAdicEtaleCohomology (pull request #6716 at 20775ea)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 65 changed lines since `4600424`. Checked: the new Section 1.11 (étale cohomology on the Kedlaya–Liu site of an analytic Yoneda-adic space, and continuous ℓ-adic cohomology with its topology and rationalization), statement by statement with its supporting statements and four Checks, against Jannsen 1988 §§2–3 and Kedlaya–Liu §8.2 at their locators and against every supplier unit it cites; also the narrowed `AdicSpacesPartIV` R4 citations in Sections 1.1–1.3 and 4.5 and the reworded Lefschetz citations of Section 4.5a and the supplier table. There is no finding, one small correction (the description predates the merge of #6292, after which `main` already carries this folder exactly as at this head) and one format note; one fact is left to the human reviewers.

## C01 — The description says #6292 is still open, but it has merged and `main` already carries this folder exactly as at this head

A reader of the description expects this pull request to bring Section 1.11 and the narrowed citations to `main`. It no longer does: `main` at 7c87638 is the merge of #6292, and `git diff origin/main HEAD -- TauCetiRoadmap/ClassicalAdicEtaleCohomology` is empty. The same holds for eight of the other nine folders; the only remaining difference from `main` is six lines of `ClassicalAdicEtaleCohomologyPartII`, where this head keeps the older contract and now conflicts with `main`. The sentence "#6292 stays open meanwhile; once this part is merged and `main` is merged there, it no longer carries these files" describes an earlier state. Text that would be right: "#6292 has since merged. Its text for ClassicalAdicEtaleCohomology and eight other folders is this head's text, so against `main` this pull request now changes only ClassicalAdicEtaleCohomologyPartII."

## N01 — Two citations in units whose `*Needs:*` lines were narrowed still read "layer R4"

In Section 1.2 the Check on line 272 cites `AdicSpacesPartIV`, layer R4 (`boundary-complement-restriction`), while the `*Needs:*` line of the same unit (line 278) now reads §R4.8. In Section 4.5 the hypothesis paragraph on line 2473 cites layer R4 (`etale-site-and-rigid-comparison`), while line 2479 reads §R4.4. Writing §R4.8 and §R4.4 there would make each unit agree with itself.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.11(a): basic objects cover; `κ(X)` bound; dense subsite | one rational step, one finite étale step over `A_α` | `card A⟨T/s⟩ ≤ (card A)^ℵ₀`, a finite `D`-module has `card ≤ card D · ℵ₀`; finitely many steps give `κ = sup_α (card A_α)^ℵ₀`; KL Def. 8.2.16 gives the local factorisation | true | none |
| 1.11(b): `Sh(X_ét^Y, Λ)` Grothendieck abelian, enough injectives | `Λ = 0`; general `Λ` | essentially small dense subsite feeds Mathlib `sheafEquiv`, `isGrothendieckAbelian_of_essentiallySmall`, `enoughInjectives`; `Λ = 0` gives the zero category | true | none |
| 1.11(d): base change gives `g_*` with exact `g⁻¹` | `g = id`; étale `U → X` | `U ×_X X = U`; A1.9(i) stability plus `exists_space_pullback` gives cover- and finite-limit preservation, hence exact `g⁻¹` | true | none |
| 1.11(e): comparison with Section 1.1 | `X = Spa(K, O_K)` | A1.9(iii) gives `X_ét^Y ≃ X_ét`; both sides give Galois cohomology `Hⁿ(G_K, F_ξ)` | true | none |
| `ℤ_ℓ(i)` transition maps, `i = 1` | `μ_{ℓ^{m+1}} ⊗ ℤ/ℓᵐ` | `= μ_{ℓ^{m+1}}/μ_ℓ ≅ μ_{ℓᵐ}` by `ζ ↦ ζ^ℓ`: the ℓ-th power map, as in Section 1.4 (iii) | true | none |
| (i) `RΓ_cont := Rlim_m RΓ(X, F_m)` | constant tower `G`; `X = ∅` | `Rlim` of a constant tower gives `RΓ(X, G)`; empty `X` gives 0 on both sides | consistent | none |
| supporting 1: derived functor of `lim ∘ Γ` | injective tower (Jannsen (1.1)) | split-surjective transitions survive `Γ`, so lim-acyclic; `ev_m` has an exact left adjoint, so each level is injective | true | none |
| (ii): kernels form a basis | `U, U′` qc, levels `m ≤ m′` | `U ∪ U′` qc; the map to `Hⁿ(U, F_m)` factors through `Hⁿ(U∪U′, F_{m′})`, so the kernels are nested | true | none |
| (ii): topological `ℤ_ℓ`-module | `F_m` killed by `ℓ^k`; `F_m = ℚ_ℓ` | `ℓ^k·H` maps to 0, so continuous; for `ℚ_ℓ`, `a ↦ a·x` into discrete `ℚ_ℓ` fails; hypothesis stated | true | none |
| (iii): rationalization and its lattices | `ℚ_ℓ` flat; `x ∈ H`, `L` basic | `H ⊗ ℚ_ℓ = Hⁿ(RΓ ⊗ᴸ ℚ_ℓ)`; `ℓ^j x → 0` makes `L` absorbing; `V_k(ℓL) = V_{k+1}(L)`; preimage of `L` is `V_0`, open | true | none |
| supporting 2: Milnor sequence; closure of 0 | `X` qc | `∩_m N_{X,m} = ker(→ lim Hⁿ(X, F_m)) = lim¹ Hⁿ⁻¹`; Hausdorff iff `lim¹ = 0` | true | none |
| supporting: derived reduction for `ℤ_ℓ(i)` | `k ≥ m`, cone of `ℓᵐ` on `ℤ/ℓ^k(i)` | `H⁰ = ℤ/ℓᵐ(i)` constant; `H⁻¹ ≅ ℤ/ℓᵐ` with transitions `×ℓ`, pro-zero, so `Rlim` gives `RΓ(X, ℤ/ℓᵐ(i))` | true | none |
| supporting 3: qc `X` gives the ℓ-adic topology | the reduction sequence | `ker(Hⁿ_cont → Hⁿ(X, ℤ/ℓᵐ(i))) = ℓᵐHⁿ_cont`, from `0 → H/ℓᵐ → Hⁿ(ℤ/ℓᵐ(i))` | true | none |
| supporting 4: subquotient topology | `C = lim Γ(X, I^•) → D = Γ(U, I_m^•)`, onto (injective restriction to open) | `0→K→C→D→0` makes `Hⁿ(K)` map onto `ker(Hⁿ(C) → Hⁿ(U, F_m)) = N_{U,m}` | true | none |
| supporting 5: increasing union, mapping fibre of `1 − ρ` | class whose restriction to `(U_S, m)` is `de` | lift `e` to `x_s` (`s ≤ S`) and along surjective `ρ` above; `(c − dx, 0)` lies in the basic open | consistent | none |
| supporting: continuity of pullback and `δ` | `g: X′ → X`, qc `U′` | `g(U′)` qc lies in a qc open `U`; `δ` commutes with level-`m` restriction to `U` | true | none |
| finite `Hⁿ⁻¹` gives the limit, profinite | finite groups | ML gives `lim¹ = 0`; for qc `X` the initial topology is the inverse-limit topology | true | none |
| Check 1 (comparison) | `Spa(K, O_K)` | A1.9(iii) plus Section 1.1's Galois identification | true | none |
| Check 2 (Galois `ℤ_ℓ(i)`) | `K = ℚ_p`, `ℓ ≠ p` and `ℓ = p` | continuous cochains into finite `ℤ/ℓᵐ(i)` lift over profinite `Gⁿ`, so ML; limit = cochains in `ℤ_ℓ(i)`; Jannsen Thm 2.2 | true | none |
| Check 3 (connected `X`) | connected, not qc | for nonempty `U`, `ker(ℤ_ℓ → H⁰(U, ℤ/ℓᵐ)) = ℓᵐℤ_ℓ`, so ℓ-adic; rationalization `ℚ_ℓ` with its usual topology | true | none |
| Check 4 (`⊔_ℕ Spa(C, O_C)`) | `H⁰`, qc opens, `L = ∏ℤ_ℓ` | `∏ℤ_ℓ`, product topology compact; `ℓᵐ∏` not open; `V_1(∏ℤ_ℓ) = ℓ∏ℤ_ℓ` not open; `(ℓ^{−n})` excluded; otherwise `∏ℚ_ℓ` | true | none |
| 1.1 added sentence | 1.11(e) | 1.11 recovers Section 1.1's `Sh`, `RΓ`, `Hⁿ`, `Rg_*` on locally strongly sheafy `X` | true | none |
| narrowed R4 citations (1.1, 1.2, 1.3, 4.5) | tags opened | `proetale-site-functoriality` in R4.3, `boundary-complement-restriction` in R4.8, `etale-site-and-rigid-comparison` in R4.4 | true | N01 |
| 4.5a and supplier-table rewording | Lefschetz headings | §0.8a holds the target "Nearby-cycle and inertia comparison"; §2.8 is "The Picard–Lefschetz formula for a proper family" | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 (sheafification formula, line 109) | `AdicSpacesPartIV` §R4.3 (`proetale-site-functoriality`) | yes, on main | yes: `f_proét` a morphism of sites, `ν_Y ∘ f_proét ≅ f_ét ∘ ν_X` | narrowed from layer R4 |
| 1.1 (derived categories, line 158) | `AdicSpacesPartIV` §R4.3 | yes | yes: `Rf_proét,*` needs `f_proét` | narrowed |
| 1.1 (*Needs:* lines 51, 89, 99, 109, 119, 158, 173, 188) | `AdicEtaleGeometry` §A1.1, §A1.5, §A1.6, §A1.7, A2.6a (`etale-site`, `basis-comparison`, `slice-site`, `etale-enough-points`, `analytification-etale-site`, …) | yes, each label inside its cited unit | yes: étale site, affinoid basis, structure sheaves, slices, base change, open maps, geometric and enough points, `X^ad_ét → X_ét` | untouched lines except 109 and 158, which keep these items |
| 1.1 (lines 51, 89, 99, 109, 119, 158, 173) | `AdicEtaleGeometry` §A1.11, §A1.12, §A1.15 (`corrected-covers-pretopology`, `pro-etale-site-corrected`, `proetale-coherence`, `proetale-projection-nu`, `proetale-slice`, `proetale-topos-enough-points`) | yes | yes: corrected coverings, the pro-étale site, its coherence, slices and profinite-set objects, `ν`, enough points | |
| 1.1 (line 51) | `DiamondsAndVStacks` §D0.23 (`cutoff-cardinal`), §D0.24 (`completion-cardinality-bound`), §D0.13 (*Bounded pro-objects*) | yes | yes: cutoff cardinals, the cardinality of a completion and bounded pro-objects, for the `κ`-small pro-étale site and the size bound | untouched; line 121 names layer D0 for the same derived functors |
| 1.1 (lines 173, 188) | `EtaleCohomologyFoundations` §0.7, §F.0.1 | yes | yes: §0.7 open-immersion `j_!` with exactness, composition and base change; §F.0.1 geometric stalks, their module structure, conservativity | cited as the scheme analogues; untouched |
| 1.1 (line 173) | `SchemeAndStackFoundations` §2.1, §2.5 | yes | yes: §2.1 cohomology pullback along morphisms of sites through `sheafPullback`, higher direct images; §2.5 slice-site cohomology | scheme analogues; untouched |
| 1.2 (extension by zero, line 278) | `AdicSpacesPartIV` §R4.8 (`boundary-complement-restriction`) | yes | yes: `j_!`, `j⁻¹`, `j_*` of the boundary complement, used by the Check on line 272 | narrowed; N01 |
| 1.2 (lines 236, 246, 278, 298) | `AdicEtaleGeometry` §A1.3, §A1.5, §A1.6, §A1.7 (`etale-morphism`, `finite-etale-local-to-global`, `etale-diagonal`, `slice-site`, `geometric-point-etale-split`, …) | yes; `geometric-point-etale-split` is defined in A1.7 | yes: étale morphisms, finite étale local-to-global recognition, base change, diagonal, slices, splitting at geometric points | line 278 changed only in its R4 item |
| 1.2 (line 236) | `AdicSpacesPartII` §R0.0, §R0.6, §R0.16, §R0.17, §R0.19.2 | yes; R0.19.2 holds the cited bold label | yes: locally spectral spaces, locally Huber standard maps, étale via differentials, algebraic models of étale maps, pro-constructible closedness | untouched |
| 1.2 (line 288) | `EnhancedDerivedSheaves` §§0.1–0.4 | yes | yes: 0.1 the enhanced category with homotopy category `D(X_ét, Λ)`; 0.2 `K`-injective replacements; Grothendieck module sheaves | untouched |
| 1.3 (Leray, line 310) | `AdicSpacesPartIV` §R4.3 | yes | yes | narrowed |
| 1.3 (étale/pro-étale comparison, line 360) | `AdicSpacesPartIV` §R4.3, §R4.8 | yes | yes: R4.8 says `j` is in general not quasi-compact and Scholze's Cor. 3.17(ii) is not asserted for it, which is the non-example | §R4.8 newly listed |
| 1.3 (lines 320, 350, 370, 380) | `AdicEtaleGeometry` §A1.1, §A1.3, §A1.5, §A1.6 (`basis-comparison`, `etale-covering-reduction`, `etale-structure-sheaf`, `finite-etale-local-to-global`, …) | yes | yes: affinoid basis, sheaf criterion by rational and single finite étale coverings, structure sheaf, base change | untouched |
| 1.3 (lines 310, 320, 330, 340, 350, 360, 393) | `AdicEtaleGeometry` §§A1.10–A1.13 (`profinite-g-sets-site`, `free-g-profinite-sections-exact`, `nu-pullback-sections-qcqs`, `profinite-galois-cover-is-covering`, …) | yes | yes: profinite `G`-sets and towers, finite-étale towers, the pro-étale site, `ν^*` sections on qcqs objects, Galois covers | lines 310 and 360 changed only in R4 items |
| 1.3 (line 370) | `AdicSpacesPartII` §R0.19.10 (`quasicompact-objects-in-a-topos`) | yes | yes: quasi-compact and quasi-separated objects, algebraic topoi | untouched |
| 1.3 (line 380) | `AdicSpacesPartIII` §R3.5 (`finite-projective-module-acyclicity`, `vector-bundle-global-generation`, `finite-projective-etale-descent`) | yes | yes: acyclicity of finite projective modules, global generation and étale descent on sheafy Tate affinoids | untouched |
| 1.3 (lines 310, 320, 330, 340, 370, 393) | `DiamondsAndVStacks` §D0.18, §D0.19, §D0.23 | yes; D0.18's heading says algebraic topoi, its label coherent sites | yes: filtered colimits and cohomology, Čech-to-derived and Leray, cutoff cardinals | line 310 changed only in its R4 item |
| 1.3 (line 393) | `EnhancedDerivedSheaves` §§0.1–0.4 | yes | yes: §0.3 derived limits of towers | untouched |
| 1.3 (line 393) | `PerfectoidSpaces` layers P3, P5 and P7 | yes | yes: P3 almost purity, P5 cofiltered limits and finite-stage étale descent, P7 the affinoid perfectoid basis of `X_proét` (Scholze Prop. 4.8) | untouched |
| 1.11 (site) | `AdicEtaleGeometry` §A1.9 (`etale-site-generalized`) | yes | yes: `X_ét^Y`, (i) base change and pretopology, (iii) `X_ét^Y ≃ X_ét` | A1.9 opens with an adic `X`, but its site and (i) are formulated for analytic Yoneda-adic spaces |
| 1.11 | `AdicEtaleGeometry` §A1.2 (`finite-etale-affinoid-algebra`) | yes | yes: the complete Tate pair of a finite étale algebra | |
| 1.11 | `AdicEtaleGeometry` §A1.16 (`huber-pair-rational-site`, `generalized-adic-presentation`) | yes | yes: rational localisations; `Spa^Y`; Kedlaya–Liu preadic spaces over Tate pairs | |
| 1.11 | `AdicEtaleGeometry` §A1.16 (`yoneda-adic-open-immersions`, `yoneda-adic-ind-ringed-description`) | yes | yes: open subsets correspond to open immersions; the underlying space of `F`, needed for "quasi-compact open" | |
| 1.11 | `AdicEtaleGeometry` §A1.16 (`adic-spaces-in-yoneda-adic-spaces`, `yoneda-adic-analytic-tate-local`) | yes | yes: full embedding for (e); analytic implies covered by `Spa^Y` of complete Tate pairs | |
| 1.11 | `AdicEtaleGeometry` §A1.16 (`yoneda-adic-fibre-products`) | yes | yes: fibre products of analytic Yoneda-adic spaces, points surject onto pairs; gives `X_C` | |
| 1.11 (continuous cohomology) | `EnhancedDerivedSheaves` §0.3 | yes | yes: module derived limit of towers, Milnor sequence, `P ⊗ᴸ Rlim ≅ Rlim(P ⊗ᴸ −)` for perfect `P` | |
| 1.11 (text) | `AdicSpacesPartIV` §R4.10 | yes | yes: pre-adic generic fibre is analytic Yoneda-adic, charts not assumed sheafy; R4.10 points back to §1.11 | added by the same pull request, now on main |
| 1.11 (text) | `EtaleCohomologyFoundations` §F.4.2 | yes | yes: `RΓ(X, K_Zℓ) ≅ Rlim RΓ(X, K_n)` | stated as the scheme analogue, not a need |
| 1.11 (text) | `GaloisActionOnEtaleCohomology` §3.1 | yes | consistent: `H^i_cont(X_C, ℤ_ℓ(j))` taken from §1.11, `j = 0` when `ℓ = char K` | consumer, not in `*Needs:*` |
| 1.11 (text) | `ProetaleCohomologyOfPAdicCurvesAndTowers` §1.1 | yes | consistent: `RΓ_ét(X, ℚ_ℓ(r)) := RΓ_cont(X, ℤ_ℓ(r)) ⊗ᴸ ℚ_ℓ` | consumer, not in `*Needs:*` |
| 4.5 (Huber 3.5.17 unit, line 2479) | `AdicSpacesPartIV` §R4.4 (`etale-site-and-rigid-comparison`) | yes | yes: Huber's 2.1.4 equivalence of rigid and adic étale topoi | narrowed; N01 |
| 4.5 (lines 2439, 2469, 2479, 2495) | `AdicSpacesPartIII` §R2.2, §R2.3, §R2.8 | yes, each label inside its unit | yes: type-(S) formal schemes, the generic fibre `d` and its fibre products, Raynaud's fibre, formal completion of schemes | line 2479 changed only its R4 item |
| 4.5 (line 2459) | `EtaleCohomologyFoundations` §F.3a | yes | yes: henselian traits, inertia and the tame character | untouched |
| 4.5 (lines 2459, 2469) | `LefschetzPencilsAndVanishingCycles` §0.2, §0.3, §0.5, §0.6 | yes | yes: the topos `Y ×_s S`, `Ψ_η` and `Ψ`, `RΨ`, `RΦ` and the vanishing triangle, the specialization sequence | untouched |
| 4.5 (lines 2459, 2469) | `SchemeAndStackFoundations` §2.1, §0.23a | yes | yes: `Sheaf.derivedPushforward` on scheme étale sites; étale equivalence along universal homeomorphisms | untouched |
| 4.5 (line 2479) | `AdicSpacesPartII` layer R1 (`rigid-adic-comparison-functor`) | yes, label in layer R1 | yes: the comparison functor from rigid to adic spaces | unchanged item of a changed line |
| 4.5 (line 2495) | `DiamondsAndVStacks` layer D0 | yes | yes, through D0.19: higher direct images of morphisms of sites with exact inverse image; the base-change maps are their mates | names the layer, not D0.19; untouched |
| 4.5a (line 2520) | `LefschetzPencilsAndVanishingCycles` §0.8a (target), §2.8 | yes | yes: Milnor-fibre adapter; complex-sign comparison at an ordinary quadratic point | descriptions now match the headings |
| 4.5a (lines 2505, 2520) | `EtaleCohomologyFoundations` §F.3a, §§F.4, F.8 | yes; F.4 is the group F.4.0–F.4.6 | yes: henselian-trait inertia, normalized constructible systems and adic realization, perverse t-structures over a field | |
| 4.5a (lines 2505, 2520) | `LefschetzPencilsAndVanishingCycles` §0.5, §0.7, §0.8, §6.2 | yes | yes: `RΨ`, coefficient change, adic and rational coefficients, trait perversity and exactness | §0.8a and §2.8 in the row above |
| scope table (line 5920), supplier contracts (line 5944) | the same Lefschetz units; `AdicEtaleGeometry` A1.9, A1.2, A1.16 | yes | yes | |

Downstream use: not rerun as a full check (this is a review of a change). The two consumers of 1.11 were read against it: GaloisActionOnEtaleCohomology §3.1 (`j = 0` when `ℓ = char K` matches "ℓ invertible when `i ≠ 0`") and ProetaleCohomologyOfPAdicCurvesAndTowers §1.1 (ℓ invertible on `X` over `ℚ_p`).

- Source locators checked against the text: 6. Jannsen §3, definition and (3.1), p. 216; Theorem 3.2, pp. 216–217; Theorem 2.2, p. 215; Kedlaya–Liu Def. 8.2.16 and Lemma 8.2.17(c), p. 162; Def. 8.2.19 and the small étale site, pp. 162–163; Def. 8.2.3, p. 159 (Section 3.3's preadic spaces, which 1.11 invokes). Seeded targets in changed or affected text: 1.3, 3.3, 4.5 and 4.5a; the other eleven lie in untouched text the change does not affect.
- Library declarations opened at the pin: Mathlib `continuousCohomology` (`RepresentationTheory/Homological/ContCohomology/Basic.lean`), `CategoryTheory.IsGrothendieckAbelian.enoughInjectives` (`Abelian/GrothendieckCategory/EnoughInjectives.lean`), `Functor.IsDenseSubsite` and `sheafEquiv` (`Sites/DenseSubsite/Basic.lean`), `Sheaf.isGrothendieckAbelian_of_essentiallySmall` (`Abelian/GrothendieckAxioms/Sheaf.lean`), `Functor.rightDerivedFunctorPlus`; also `Scheme.EllAdicCohomology` (`AlgebraicGeometry/Sites/ElladicCohomology.lean`), which is pro-étale cohomology of a scheme with `ℤ_ℓ` coefficients and not the object of 1.11.
- Cross-roadmap citations resolved: 42 rows above, all on main (identical at this head): 19 for the changed lines, 23 for the untouched *Needs:* items of the changed sections 1.1–1.3, 4.5 and 4.5a; every cited unit and label opened.
- Record against the README at the merge base: 11 layers, none removed or retitled; 0 headings removed, 1 added (1.11); 0 Lean declarations changed; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 36 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/ClassicalAdicEtaleCohomology/Suggested.lean`: four `declaration uses sorry` warnings (lines 78, 96, 114, 125), nothing else. Every automatic check passed; the bare `import Mathlib` note is not a remark.
- This folder at the head is byte-identical to `main` at 7c87638. The other open pull requests changing it (#5417, #6636) merge cleanly with this head. Earlier review (of #6636, Section 9.4): no findings; its one format note concerns a rewritten line this head does not carry (line 4958 keeps `main`'s text).

Overlap check: read AdicEtaleGeometry, EtaleCohomologyFoundations and AdicSpacesPartIV, plus GaloisActionOnEtaleCohomology, ProetaleCohomologyOfPAdicCurvesAndTowers and DiamondsAndVStacks for the new objects. Shared objects and their owners: the Kedlaya–Liu site is owned by AdicEtaleGeometry A1.9, cited. The scheme ℓ-adic realization is owned by EtaleCohomologyFoundations F.4.2, cited as the analogue. The pre-adic generic fibre is owned by AdicSpacesPartIV R4.10, cited. The cohomology of the Kedlaya–Liu site and the continuous ℓ-adic cohomology of analytic spaces are owned here; both consumers cite §1.11, and DiamondsAndVStacks D6 uses Yoneda-adic sites only for its site comparison.

Source independence: changed passages only. 9 passages compared with 2 sources (Jannsen 1988, Kedlaya–Liu): Section 1.11's two statement paragraphs, its supporting statements, its Checks and its locator lines, plus the sentences added to Section 1.1, the scope, the supplier contracts and the Dependencies. The only shared run is six words with Jannsen ("is an inverse system of sheaves"), which the definition forces. Contents not compared: the change adds a section to Layer 1, not a layer.

Research link: Section 1.11 is Jannsen's continuous étale cohomology (Jannsen 1988, §3) on the Kedlaya–Liu étale site (Kedlaya–Liu, Relative p-adic Hodge theory: Foundations, §8.2). GaloisActionOnEtaleCohomology §3.1 studies its Galois action, and ProetaleCohomologyOfPAdicCurvesAndTowers §1.1 compares it with pro-étale cohomology. Rests on the README's Section 1.11 and the two sources read.

## Not verifiable

- Seeded targets 3.1, 3.7, 4.3, 5.6, 5.12, 8.4, 9.1, 9.2, 9.3, 9.7 and 11.3: in untouched text the change does not affect, so not checked in this review of a change.
- Huber (1996): settled as uncertified; the change cites none of it.

## Source issues

- none

## For the human reviewers

- `main` at 7c87638 merged #6292. This folder at the head is identical to `main`, so this pull request changes nothing in ClassicalAdicEtaleCohomology against current `main`. Against `main` it now differs only in ClassicalAdicEtaleCohomologyPartII, where it conflicts.

# Review of WeightedBlowUps (pull request #4787 at 8206d6e)

**Verdict:** accepted

**Summary.** Accepted: a full reading of this head found no finding. The new section 4.8 (strict transforms over an algebraic stack) is sound on every instance computed, its two Checks are true, and it states what WeightedResolutionCharacteristicZero asks of this roadmap; the three supplier gaps of the earlier head are closed by SchemeAndStackFoundations §§1.26 and 1.27, which this pull request adds, and by a Tau Ceti declaration that exists at the pin. The three small corrections of the previous review are repaired. There are three new small corrections (the description does not say that the pull request also revises SchemeAndStackFoundations; the pinned Tau Ceti now has the Veronese invariance of `Proj`; three places still send the reader to EquivariantIntersectionTheory for the degrees of homogeneous units) and three format notes, none blocking. One item goes to the human reviewers.

## C01 — The description does not say that the pull request also revises SchemeAndStackFoundations

A reader of the description learns of one folder: "Roadmap folder `TauCetiRoadmap/WeightedBlowUps` (README, `Suggested.lean`, `metadata.toml`)", and of a validation line reporting that the diff touches no path outside that folder. The head also changes `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, a roadmap on main, by 155 added lines: the new sections 1.26 (coarse moduli spaces of quotients by finite locally free groupoids and group schemes) and 1.27 (graded quasi-coherent algebras on stacks), and a sentence in its account of consumers. Sections 0.3, 1.3, 1.5, 2.2, 2.3, 3.5 and 4.5 of this roadmap rest on those two sections, so the reviewer of SchemeAndStackFoundations and the reader of this roadmap both need to know.

Add a paragraph such as: "This pull request also revises SchemeAndStackFoundations, a roadmap on main: it adds §1.26 (the coarse moduli space of the quotient of an affine scheme by a finite locally free group scheme) and §1.27 (`ℕ`-graded quasi-coherent algebras on a stack, their pullback and `O_X[t]`), which WeightedBlowUps 0.3, 1.5 and 3.5 use; no existing section of it is changed. Section 4.8 states strict transforms of closed substacks over an algebraic stack, on StackPointsAndResidualGerbes §§0.3, 0.4." and let the validation line say that the diff touches no path outside these two folders.

## C02 — The Veronese invariance of `Proj` is in the pinned Tau Ceti, and the routes of 1.3, 2.2 and 4.5 cite only other roadmaps for it

The routes of 2.2 (line 572) and 4.5 (lines 843 and 849) and the last item of 1.3 take "`Proj` does not change under passage to a Veronese subring" from StableReduction §2.5 and SchemeAndStackFoundations §0.3, and the Tau Ceti contract lists only the Veronese lemma for graded algebras. An implementer of the two Lean headlines `exists_iso_weightedProj_smul` and `exists_proj_coeffSubalgebra_iso_proj_reesAlgebra` would conclude that they wait on those roadmaps. The pin this head builds against has the statement: `AlgebraicGeometry.Proj.veroneseIso` (`Proj A^{(d)} ≅ Proj A` for `d ≠ 0`) with `AlgebraicGeometry.Proj.veroneseIso_hom_toSpecCoeff` (it lies over `Spec R`), in `TauCeti/AlgebraicGeometry/ProjectiveSpectrum/Veronese.lean`, and `CategoryTheory.CommMon.relativeProjVeroneseIso` with `relativeProjVeroneseIso_hom_relativeProjToBase`, in `TauCeti/AlgebraicGeometry/RelativeProj/Veronese.lean`.

Name these four declarations in "From Tau Ceti" and beside the two roadmap citations in 1.3, 2.2 and 4.5. Neither Lean headline becomes a one-step consequence: each still needs the identification of a regraded Veronese subring (of the grading by `d w` with the grading by `w`; of `⊕ I_n tⁿ` with `A[I_d t]`), so both stay.

## C03 — Three places still give EquivariantIntersectionTheory §0.1 as the source of the degrees of homogeneous units

Section 0.5 now takes the subgroup of unit degrees from Tau Ceti's `TauCeti.homogeneousUnitDegrees`, which is defined for a grading by any additive group (`TauCeti/RingTheory/GradedAlgebra/Homogeneous/Units.lean`), and no `*Needs:*` line of Layer 0 cites EquivariantIntersectionTheory §0.1 any more. The Dependencies of Layer 0 (line 345), the scope ("The degrees of homogeneous units, shift classes, … EquivariantIntersectionTheory §§0.1, 0.3, 1.1, 1.4", line 1572) and the contract "§0.1 (`homogeneousUnitDegrees`)" (line 1703) still name that section, which states the subgroup for `ℤ`-gradings only (`AddSubgroup ℤ`), not for the `M`-gradings of 0.5. Drop §0.1 from the three places, or say there that it is the `ℤ`-graded case of the Tau Ceti declaration.

## N01 — Five code spans of 4.8 run over a line break

At lines 914–915, 940–941, 943–944, 947–948 and 973–974 a code span is broken across two lines; three of them contain `_{…}` or `^{…}`, which then reads as TeX outside code to a line-based reader of the source. Re-wrap so that each span sits on one line (for instance `(I_•𝒪_{𝒳′})𝒪_{𝒳″} = I_•𝒪_{𝒳″}` and `Bl_{I_•}𝒳 ×_𝒳 𝒵 = 𝒫roj_𝒵(i^*I_•)`); no word changes.

## N02 — In the route of 0.1 the letter `A` changes meaning

After "replace `M` by the finitely generated subgroup `M′ = ⟨N⟩`" (line 134), "By the equivalence, `A` is then generated over `A₀`" (line 136) can only mean `A_{M′}`: for `M` not finitely generated the equivalence does not apply to `A`. Write `A_{M′}` there. (Raised in the previous review; unchanged.)

## N03 — "A Part II of this roadmap" and "a logarithmic Part of this roadmap" exist nowhere

Lines 1539, 1599 and 1603 hand destackification and weighted toroidal blow-ups to parts that are neither on main, nor an open pull request, nor a package. Say that they are outside this roadmap and planned; their inputs are already listed. (Raised in the previous review; the owner of toroidal embeddings is now named, the two parts are unchanged.)

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 0.1 `isNoetherianRing_tfae`, `isNoetherianRing_subring_of_fg` (BS Lemma 2.4, brenner-schroer2003 line 289) | `N = ⟨2,3⟩`, `k[x]`; `M = ℚ` | `A_N = k[x², x³]`, saturation gives `k[x]`; `k[t^q]`: homogeneous ideals `0, A`, not Noetherian | true; `AddGroup.FG M` needed for the equivalence only | none |
| 0.3 quotients by `D(M)` (Alper Def. 4.1, Thm 4.16 (i)–(iii), alper2013 line 538, 721) | `𝔾_m` on `𝔸¹`; `μ₂` on `ℤ[x]`; `ℤ/2` on `ℤ[i]` | `A₀ = ℤ`, two orbits over one point; `ℤ[x²] ⊗ 𝔽₂ = 𝔽₂[x²]`; invariants mod 2 are `𝔽₂[ε]/(ε²) ≠ 𝔽₂` | true; coarse only for finite `M`, by SSF §1.26 | none |
| 0.4 change of group (AQ Lemma A.1, abramovich-quek2024 line 2463) | `ℤ[x^{±1}]`, `deg x = d`; `M = ℤ/2`, `k[r^{±1}]` | `[Spec ℤ/μ_d] = Bμ_d`; finite order: `Spec k → 𝔾_m` is the point `r² = 1` | true; infinite order needed, as the source states | none |
| 0.5 periodic rings, `Proj` (BS Def. 2.2, Lemmas 2.1, 2.7, Props 2.5, 3.1, 3.2, Ex. 2.8, lines 247–462) | `k[X,Y]`, degrees `±1`; `K[u][x,y,z,w]/(x² − yz − uw)` | doubled origin; degree `(1,1)` part is `K[u]·x`, `A_{hx}/(y,z) ≠ 0` graded by `ℤ(1,1)`, so `x ∉ A₊`; `yz` relevant | true; `TauCeti.homogeneousUnitDegrees` takes any `AddGroup` | C03 |
| 1.3, 2.2, 4.5 Veronese invariance of `Proj` | `P(1,2)`; `I_n = (x^{⌈n/2⌉})` | `k[x₀², x₁]`, `ℙ¹`; `I_{2r} = (x)^r`, `Proj = 𝔸¹`; pin has `Proj.veroneseIso` over `Spec R` | true; library declaration not named | C02 |
| 2.1 weighted projective stacks (AH Defs 2.1.1, 2.1.2, Lemma 2.1.3, abramovich-hassett2011 line 216–275) | `w = (1,…,1)`; `n = 0`, `w = (d)` | `ℙⁿ`; `Bμ_d` against `P(d) = Spec ℤ` | true | none |
| 2.2 `exists_iso_weightedProj_smul` | `w = (1,2)`, `d = 2`; `w = 0`; `d = 0` | degree `m` for `dw` = degree `m/d` for `w`; both `Proj` empty; `d = 0`: empty against nonempty | true for `d ≥ 1`, any `w` | none |
| 2.3 cyclotomic stacks (AH Def. 2.3.1, §1.5, Lemma 2.3.6, lines 134, 357, 401) | `Bμ_p/𝔽_p`; `B(ℤ/2)/𝔽₂`; `V(x₀) ⊆ 𝒫(1,2)`; infinite rank | `μ_p` not étale; `ℤ/2 ≄ μ₂` in characteristic 2; `Bμ₂`; chart `k[x_i/x₁]` not of finite type | true | none |
| 3.3 extended Rees algebras (QR Rem. 3.2.4, quek-rydh-weighted-blowups line 1293; AQ Rem. 3.5, abramovich-quek2024 line 960) | `(x^{⌈n/2⌉})`; `f = 1`; zero, unit algebras | `k[u, x′]`, `xt = x′u`, `x = x′u²`; `t⁻¹ ∉ I_•`; `𝒪[u]`, `𝒪[t^{±1}]` | true; `n ≥ 1` needed | none |
| 3.4 integral closure in `𝒪_X[t]` (ICIR Part II §§6.1, 6.2, 6.7, 11.4 at its open head) | `k[ε]/ε²`; `(x², y²)`; `f t^{n+1}` | `εtⁿ` integral for all `n`; `(xy)² ∈ I²`; coefficients `a_i ∈ R_{i(n+1)} ⊆ R_{in}` | true; §6.1 covers `ℕ^d × ℤ^e` | none |
| 4.1 weighted blow-up, `E` (Quek §4.2, §4.1 (c), quek2022 line 786–812; ATW Def. 3.3.1 (2), line 504) | `(x^{⌈n/2⌉})`; zero algebra; unit algebra | `[𝔸¹_u/μ₂]`, `E = V(u)`, `2E = V(x)`; empty; `X` | true; ATW locator now qualified | none |
| 4.5 `exists_proj_coeffSubalgebra_iso_proj_reesAlgebra` | weights `(1,2)`; `I_n = A` (even), `0` (odd); `d = 0` | `I₂ = (x², y) ≠ I₁²`, `I_{2r} = I₂^r`; `A[t²]`, `e = 2`, both `Spec A`; `d = 0` gives `Spec A` | true; decreasing condition unused | none |
| 4.6 monomial Rees algebras (AQ Def. 3.4, §3.1.1, Rem. 3.5, lines 944–976) | `(x², y³)^{1/6}`; `m = 0` | `𝔞₆ = (x², xy², y³)`, charts `μ₃`, `μ₂`; clause now for `m ≥ 1` | true | repaired |
| 4.8 image `I_•𝒪_{𝒳′}`, item 1 | flat `f`; scheme point not flat; `𝒵` the origin of `𝔸²` | `ψ` iso (monos stay monos on atlases); value is `x^*`(image), kernel of `x^*ψ` an ideal; `I_n𝒪_𝒵 = 0`, `n ≥ 1` | true; finite generation descends along `V′ → V` | none |
| 4.8 closed immersion, exceptional divisor, items 2–3 | `(x,y)` on `𝔸²`, origin; line `y = 0` | `𝒫roj_𝒵(i^*I_•) = Proj Sym(𝔪/𝔪²) = ℙ¹`, strict transform `∅`; `Bl_{(x)}𝔸¹ = 𝔸¹` in total transform | true; image of `𝒪(1) → 𝒪` pulls back to that of `𝒵` | none |
| 4.8 flat base change, item 4, and second Check | `[𝔸²/μ₂]`, `ζ(x,y) = (ζx,y)`, `𝒵 = [V(x)/μ₂]` | atlas: `x′ = 0` in chart `x = x′y`, ring `k[y]`, trivial action: `𝔸¹_y × Bμ₂`; `E` meets it in `{0} × Bμ₂` | true; `(I_•𝒪_{𝒳′})𝒪_{𝒵′} = I_•𝒪_{𝒵′}` | none |
| 5.2 preimages (ATW Def. 2.2.1 (3), line 409) | `x ↦ x²` on `𝔸¹`; closed point | `f⁻¹(x^{1/2}) = ½·v(x²) = v(x)`; not dominant, no preimage | true | none |
| 5.3 `isIntegral_coeffSubalgebra_iff` (Quek Prop. 2.9, quek2022 line 463) | `A` field, `R = A[t²]`, `f = t`; `R = A`; `(x,y)`, `v = (1,2)` | `g = 1 ∈ I₂`: `2·0 ≥ 1·0`, and `t² ∈ R`; no `g`, forces `f_n = 0`; `g = x` works, `g = y` fails | true; `g` existential; valid for any domain | none |
| 6.1 model over any base (ATW §§3.4–3.5, Lemma 3.4.1, lines 517–560; Quek Lemmas 4.1, 4.6 (i), lines 839, 993) | `w = (1,2)` over `𝔽₂`; `k = 0`; `k = 1`; `cw` | `μ₂` at `u = x′₁ = 0`; zero algebra, empty; `[𝔸¹_u/μ_w]`; `I_{cw,m} = I_{w,⌈m/c⌉}` | true; ATW's action is the inverse one, as noted | none |
| 6.4 toric model (ATW §3.6, line 562; AQ Ex. 2.10; ConeComplexesAndSubdivisions §§3.2, 3.3, 7.2) | `w = (1,1)`; `w = (1,2)` | indices `1, 1`; `det((1,2),(0,1)) = 1 = w₁`, `det((1,2),(1,0)) = 2 = w₂` | true; `k ≥ 1` needed for `v ≠ 0` | none |
| 6.5 centres (ATW Defs 2.4.1 (1)–(3), 2.4.3, Lemma 2.4.4, lines 433–458) | `(x², y³)`; `(x^{1/2}, y^{1/2})`; family `(1)`; `v(y² − x³)` | `ℓ = 6`, `w = (3,2)`; `ℓ = ½`, `w = (1,1)`; `(1^a) = 0`; cusp locus singular, no centre | true | none |
| 7.1 multi-graded presentation (AQ Defs 2.1, 2.5, §2.1.3, Rem. 2.9, Exs 2.10, 2.11, abramovich-quek2024 lines 248–490) | `(x², y³, z³)`; `(x², y²z, z³)` | `u = (3,2,2)`, `N = 6`, weights `3,2,2,−1`; `u₁ = (3,2,2)`, `u₂ = (1,0,2)`, `N = 6, 2` | true | none |
| 7.4 weighted as multi-weighted (AQ Ex. 2.10, line 448) | `w = (2,4)`; `n = 1`, `w = (2)` | `𝔞 = (x², y)`, normal `(1,2)`, `b = 2`; `E((x)) = ∅`, `𝔸¹ ≠ [𝔸¹/μ₂]`, `b̃ = 2` repairs it | true for `n ≥ 2`, as stated | none |
| 7.5 along monomial Rees algebras (AQ Def. 3.1, Lemma 3.2, Rems 3.3, 3.9–3.11, lines 912–1215) | `(x², y³)^{1/6}`; `ℓ → rℓ`; `w = (d)` | `b̃_u = 6/gcd(6,6) = 1`, standard rays `6/gcd(6,0) = 1`, `t⁻¹ ↦ u`; ratio unchanged; `b̃ = d/gcd(d,1) = d` | true | none |
| Pull request text | folders changed at the head | two: this roadmap (1922 lines) and SchemeAndStackFoundations (155 lines, §§1.26, 1.27); description names one | description incomplete | C01 |

- Earlier review (no findings): its C01 (two locators) is repaired at lines 186–187 and 761–762; C02 (toroidal embeddings) at lines 1539–1540, 1603–1604 and 1614–1615; C03 (`m = 0` in 4.6) at line 875; its two format notes are not and are restated as N02, N03.
- Source locators checked against the text: 58, in abramovich-quek2024 (17), abramovich-temkin-wlodarczyk2024 (14), brenner-schroer2003 (9), quek2022 (9), abramovich-hassett2011 (6), alper2013 (2), quek-rydh-weighted-blowups (1); all found, with the hypotheses stated.
- Library declarations opened at the pins (the manifest moved with the merge of main): `TauCeti.homogeneousUnitDegrees`, `TauCeti.mem_homogeneousUnitDegrees_iff` (TauCeti/RingTheory/GradedAlgebra/Homogeneous/Units.lean, `[AddGroup ι]`), `AlgebraicGeometry.Proj.veroneseIso`, `veroneseIso_hom_toSpecCoeff`, `CategoryTheory.CommMon.relativeProjVeroneseIso`, `IdealSheafData.reesAlgebra` (still one ideal only), `TauCeti.Comodule.isInternal_weightSpace`; no algebraic stacks, coarse moduli spaces or Zariski–Riemann spaces at the pin (searched by object).
- Cross-roadmap citations resolved: SchemeAndStackFoundations §§1.20, 1.22, 1.26, 1.27 at this head; StackPointsAndResidualGerbes §§0.3, 0.4 and EquivariantIntersectionTheory §0.1 on main; IntegralClosureOfIdealsAndReductionsPartII §§6.1, 11.4, ConeComplexesAndSubdivisions §§3.2, 3.3, 7.2 and LocalUniformization §§1.1, 1.2 at their open heads; all found and saying what is cited.
- Supplier gaps: the README declares none now. The three of the earlier head are closed: finite locally free quotients by SchemeAndStackFoundations §1.26 (affine base, uniform for flat base change; 0.3 gets every base change from the direct-summand argument and §1.26 over `B`), graded algebras on stacks by §1.27 (family description, pullback, `O_X[t]`), unit degrees by the Tau Ceti declaration.
- Dependency check: `depcheck: 31 roadmaps, 146 edges, 0 problem(s)`; no change outside this folder and SchemeAndStackFoundations.
- Elaboration: `Suggested.lean` (unchanged since the previous head) gives five `sorry` warnings and nothing else at the new pins; the five elaborated types equal the README statements, no binder lost; with `first | rfl | infer_instance | simp | tauto` in place of `sorry` all five stay open.
- Automatic checks: the only failures are the TeX hits of N01; a bare `import Mathlib` is noted and not raised.

Overlap check: read WeightedResolutionCharacteristicZero, WeakFactorizationOfBirationalMaps, ToroidalEmbeddings, EquivariantIntersectionTheory, StackPointsAndResidualGerbes and SchemeAndStackFoundations; shared objects and owners: strict transforms of closed substacks under weighted blow-ups of stacks (here, 4.8; WeightedResolutionCharacteristicZero asks this roadmap for exactly this and owns none of it), gradings as actions of `D_S(M)` and quotients by diagonalizable groups (here, 0.2, 0.3; WeakFactorizationOfBirationalMaps cites them), closed substacks, their ideals and images in `Stacks.QCoh` (StackPointsAndResidualGerbes §§0.3, 0.4, cited), toroidal embeddings (ToroidalEmbeddings, named in the scope), degrees of homogeneous units (Tau Ceti; EquivariantIntersectionTheory §0.1 for `ℤ`), coarse spaces of finite locally free quotients and graded algebras on stacks (SchemeAndStackFoundations §§1.26, 1.27, cited). Nothing is owned twice.

Downstream use: Quek's criterion in ring form (5.3), 6 clauses: domain → Mathlib `IsDomain`; graded subalgebra with `R₀ = A` → `TauCeti.coeffSubalgebra` of a `SetLike.GradedMonoid` family; finite generation → `Subalgebra.FG`; integrality → `IsIntegral`; valuation rings over `A` → `ValuationSubring (FractionRing A)`; route → ICIR Part II §§6.1, 6.2, 7.3 (a), 7.4 with `exists_grade_mul_eq_pow`. In `Suggested.lean`.

Downstream use: coarse space of a weighted blow-up (4.5), 6 clauses: quasi-compact `X` → Mathlib; Rees algebra and its graded algebra → 3.1; `e` → 3.2; `Proj_X` and its Veronese invariance → Tau Ceti `relativeProj`, `relativeProjVeroneseIso`; `Bl_{I_d}X` → Tau Ceti `IdealSheafData.blowup` (4.3); coarse space → 1.3 with SchemeAndStackFoundations §§1.23, 1.26. Affine form in `Suggested.lean`; the global form is named in the docstring as not statable, and the reason (no graded algebra of a filtration of ideal sheaves) still holds at the pin.

Downstream use: one step of weighted resolution on a regular Deligne–Mumford stack (the statement WeightedResolutionCharacteristicZero asks for), 8 clauses: centre → 6.5; its Rees algebra → 5.3, 6.2; algebras on a stack → 3.5 with SchemeAndStackFoundations §1.27; blow-up → 4.7, 1.5; `E` Cartier → 4.1, 4.7; preimage of the centre is `v(E)` → 6.3; strict transform of a closed substack as a closed substack, compatible with smooth atlases → 4.8 with StackPointsAndResidualGerbes §§0.3, 0.4; flat base change → 4.8. Not statable in Lean (no algebraic stacks at the pin), as the docstring says.

Source independence: 68 passages compared (the 58 locators and 10 further: the definitions of periodic and relevant in 0.5, the statement of 0.4, the functor of points of 2.1, the cyclotomic definition of 2.3, the valuative-ideal definitions of 5.1 and 5.2, the centre definition of 6.5, the definition of 7.5, the route of 4.2, the docstring of `isIntegral_coeffSubalgebra_iff`) with 7 sources, none shared beyond what the mathematics forces (longest shared run 6 words, in the centre definition, abramovich-temkin-wlodarczyk2024 line 433); 4.8 has no source and its route is the roadmap's own; largest share abramovich-temkin-wlodarczyk2024, 32 of about 126 named locators (abramovich-quek2024 31); contents compared with abramovich-temkin-wlodarczyk2024: independent (the source has valuative ideals and centres, §2, before blow-ups, §3; the roadmap puts Rees algebras and blow-ups, Layers 3–4, before valuative ideals, Layer 5, and Layers 0, 2 and 7 have no counterpart there).

Research link: Layers 3–6 are the foundations that Abramovich–Temkin–Włodarczyk (2024, §§2–3) and Quek (2022, §§2.2, 4) use for weighted and logarithmic resolution; Layer 7 is Abramovich–Quek (2024, §§2–3); Layer 2 is Abramovich–Hassett (2011, §2). Rests on the README Summary and on the sources read.

## Not verifiable

- olsson2016 §10.2.7: uncertified; cited for the attribution of the stack-theoretic Proj, which quek2022 (line 788) also makes.
- mumford-fogarty-kirwan1994 Definition 0.6, Theorem 1.1, Amplification 1.3: uncertified; the last two are the numbers brenner-schroer2003 cites (lines 239, 252).
- wlodarczyk2023: uncertified, in the References only.
- alper2013: read in the operator's copy of the preprint; the journal numbering the README's DOI points to was not compared.
- bergh2017, bergh-rydh2019, wlodarczyk2025-torus-actions: named only for what is outside the roadmap; not opened.
- The proofs of SchemeAndStackFoundations §§1.26 and 1.27 belong to that roadmap's own review; here only their statements were read against what 0.3, 1.5, 3.5 and 4.8 take from them.

Automatic checks set aside as false positives: the name resolver's three unresolved names (the geometric-fibre criterion for tame stacks, the equivalence of quasi-coherent modules on a space with those on its stack, and the category of graded quasi-coherent algebras on a stack) are names SchemeAndStackFoundations §§1.23, 1.22 and 1.27 give in italics, the first as a suffix after `IsTame`.

## Source issues

- **Error** in brenner-schroer2003 at Example 2.8 (arXiv v3, p. 9): the source says the example shows that the ideal generated by the relevant elements does not commute with base change; it should say only that a non-relevant element becomes relevant, since `(yz, xy, xz)` extends to `(x)` once `u` is a unit; affects nothing.
- **Error** in abramovich-quek2024 at Example 2.10 (p. 10): the source says the weighted blow-up with weights `w` is the multi-weighted blow-up for every `n`; it should require `n ≥ 2`, since for `n = 1`, `w = (d)`, `d ≥ 2`, the ideal `(x)` has no exceptional ray; affects a stated result.
- **Misprint** in abramovich-quek2024 at Example 2.10 (p. 10): the source writes `b = gcd(2, 3, 3)` for the ideal `(x², y³, z³)`; it should be the greatest common divisor of the weights `(3, 2, 2)`, also `1`; affects nothing.

## For the human reviewers

- quek-rydh-weighted-blowups (Quek–Rydh, « Weighted blow-ups », 2022) is an unpublished manuscript read from a copy the operator holds; the README (References) cites it only for proof routes it writes out itself.
- This pull request now also changes `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, a roadmap on main (155 added lines, §§1.26 and 1.27); the acceptance here is of the WeightedBlowUps folder and assumes those two sections as stated.

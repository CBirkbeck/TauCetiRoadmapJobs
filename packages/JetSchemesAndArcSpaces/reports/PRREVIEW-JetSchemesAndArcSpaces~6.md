# Review of JetSchemesAndArcSpaces (pull request #3792 at 169ef11)

**Verdict:** needs changes

**Summary.** Needs changes, for three statements that are false as written, each repaired by one clause. The irreducibility criteria of 6.3 fail for a nonreduced `X`, which its hypotheses admit. The general jet formula of 7.6 gives `+∞` whenever `W` is not contained in `V(𝔞)`, an error taken over from its source. The contact-locus formula of 7.5 says its infimum is attained, which fails when the minimal log discrepancy is `−∞`. All ten findings of the previous review are repaired. There are eight small corrections and one format note; nothing is left for a human to decide.

## R01 (P2) — The irreducibility criteria of 6.3 are false for a nonreduced local complete intersection, which the hypotheses of 6.3 admit

6.3 (lines 764–775) takes `X` "a local complete intersection of pure dimension `n` over a perfect field" and states: for `X` irreducible, `J_m(X)` is irreducible iff `dim π_{m,0}^{-1}(X_sing) < (m+1)n`, "and then `J_m(X)` is reduced"; and "if `J_1(X)` is irreducible then `codim(X_sing, X) ≥ 2`". An implementer who states these for the hypotheses given would be proving something false.

Take `X = Spec ℚ[x]/(x²)`, an irreducible complete intersection of pure dimension `n = 0` over a perfect field, with `m = 1`. Then `J_1(X) = Spec ℚ[x⁽⁰⁾, x⁽¹⁾]/((x⁽⁰⁾)², x⁽⁰⁾x⁽¹⁾)`, whose reduction is the line `Spec ℚ[x⁽¹⁾]`: irreducible. But `X` has no smooth point, so `X_sing = X`, `π_{1,0}^{-1}(X_sing) = J_1(X)` has dimension `1`, which is not `< 0`; `J_1(X)` is not reduced (`x⁽⁰⁾ ≠ 0`); and `codim(X_sing, X) = 0`. The same happens in positive dimension: for `X = Spec k[x, y]/(x²)`, `n = 1`, `J_1(X)` is irreducible of dimension `3 > 2`. The proof needs the smooth locus to be dense, so that `J_m(X_sm)` is a component of dimension `(m+1)n`. Mustaţă 2001, Propositions 1.4–1.7, assume an l.c.i. *variety*, integral by the convention stated before Proposition 1.4. The last Check of 6.3 (lines 788–790) attributes exactly this failure to an imperfect field; over a perfect field it is nonreducedness that produces it.

Smallest change: "Let `X` be a *reduced* local complete intersection of pure dimension `n` over a perfect field" (reduced and perfect give a dense smooth locus). The first two bullets and the pure-dimension criterion hold without it. A Check with `ℚ[x]/(x²)` beside the existing one would record why.

## R02 (P2) — The general jet formula of 7.6 gives `+∞` whenever `W` is not contained in `V(𝔞)`; the "in particular" case does not follow from it

7.6 (lines 1014–1018) states `mld_MJ(W; X, 𝔞^c) = inf_{m,l ≥ 0} ((M+1)N − (m+1)c − (l+1)e − dim(π_M^{-1}J_m(V(𝔞̃)) ∩ π_M^{-1}J_l(X) ∩ π_{M,0}^{-1}(W)))`. Every term requires the jet to lie on `J_m(V(𝔞̃))` for some `m ≥ 0`, hence its base point to lie on `V(𝔞̃)`.

Take `A = 𝔸²`, `X = {y = 0}` (`e = 1`, `N = 2`), `W = {0}`, `𝔞̃ = (x − 1)`, `c = 1`. The left side is `mld(0; 𝔸¹, (x − 1)) = 1`, since `𝔞` is the unit ideal near `0`. On the right, a jet over the origin never lies over `V(x − 1)`, so every intersection is empty and the infimum is `+∞`. For the trivial ideal `V(𝔞̃) = ∅`, so the displayed formula also gives `+∞`, and the formula `mld_MJ(W; X) = inf_m ((m+1)n − dim π_{m,0}^{-1}(W))` that follows it, which is true, is not a special case of it.

The slip is in the source (EinIshii2015 lines 327–347): the proof of Ein–Ishii, Proposition 2.13, passes from `inf_{m,n ∈ ℕ} (codim(Cont^{≥m}(𝔞̃) ∩ Cont^{≥n}(I_X) ∩ Cont^{≥1}(I_W)) − mt − nc)` to the jet form by shifting `m` to `m + 1` and `n` to `n + 1`, which drops the terms with `m = 0`. Dropping `n = 0` is harmless because `W ⊆ X`; dropping `m = 0` is harmless only when `W ⊆ V(𝔞)`. In the example the term `m = 0, n = 1` gives `codim(arcs through 0) − 1 = 2 − 1 = 1`, the right value.

Smallest change: state the formula with contact loci, `inf_{m ≥ 0, l ≥ 0} (codim(Cont^{≥m}(𝔞̃) ∩ Cont^{≥l+1}(I_X) ∩ Cont^{≥1}(I_W)) − mc − (l+1)e)`, or keep the jet form and add the terms without the condition on `𝔞̃` (`m = −1`: `(l+1)N − (l+1)e − dim(J_l(X) ∩ π_{l,0}^{-1}(W))`). The "in particular" formula is then the case of the added terms. The formula is also written for one ideal with one exponent while 7.6 opens with a product `∏ 𝔞ᵢ^{cᵢ}`; say which is meant.

## R03 (P2) — The infimum in the contact-locus formula of 7.5 is not attained when the minimal log discrepancy is `−∞`

7.5 (lines 973–974) ends the formula for `mld(W; Y, 𝔞^c)` with "the infimum being attained on finitely many `m` read off a log resolution". For `Y = 𝔸²`, `𝔞 = (x)`, `c = 2`, `W = {0}`: `codim(Cont^{≥m}(x) ∩ Cont^{≥1}(I_W)) − 2m = (m + 1) − 2m = 1 − m` for `m ≥ 1`, which decreases to `−∞` (and `mld = −∞`, the pair not being log canonical at `0`), so no `m` attains it. Ein–Mustaţă 2009, Theorem 7.4, says the infimum is a minimum only when the minimal log discrepancy is finite. Add "when `mld(W; Y, 𝔞^c)` is finite".

## C01 — The scope section both owns inversion of adjunction and places it outside the roadmap

"Owned here" lists "inversion of adjunction and the jet formula for Mather–Jacobian minimal log discrepancies" (line 1099), and 7.6 proves it; "Not owned here" then says "Inversion of adjunction, motivic integration … these lie outside this roadmap" (line 1124). If the second means inversion of adjunction for ordinary discrepancies along a divisor (Ein–Mustaţă–Yasuda, Theorem 0.1; Ein–Mustaţă 2004, Theorem 1.1), say so; otherwise drop the two words.

## C02 — 5.2 does not say in which sense the sequence `1 → V_{m+1} → J_{m+1} G → J_m G → 1` is exact, and its consumer needs surjectivity on points

5.2 (line 648) derives exactness for smooth `G` from "4.3 surjectivity", the surjectivity of a morphism of schemes. That gives exactness of sheaves (the map is smooth and surjective), not surjectivity on `T`-points: squaring on `𝔾_m` over `ℚ` is surjective as a morphism and not on `ℚ`-points. ElementarySubgroupsOfChevalleyGroups, Layer 4, at its open head uses that `G(R[u]/(u^{N+1})) → G(R[u]/(u^N))` is surjective for every ring `R` "by the exactness of JetSchemesAndArcSpaces 5.2". That statement is true for smooth affine `G`, by the lifting of 2.3, not by 4.3. State both: exactness as sheaves from 4.3, and surjectivity on `T`-points for affine `T` from 2.3, with 2.3 in the *Needs:* line.

## C03 — "Normal with `ω_X` invertible" is not "normal Gorenstein"

7.4 (lines 923–924) glosses "`X` normal with `ω_X` invertible" as "normal Gorenstein". Gorenstein also requires Cohen–Macaulay: the cone over a projectively normal abelian surface is normal with `K_X` Cartier and is not Cohen–Macaulay (`H¹(𝒪) ≠ 0`). The definition of canonical singularities needs only `ω_X` invertible; Elkik's theorem, as stated and as proved there ("on the Cohen–Macaulay `X`"), needs Gorenstein. Write "in particular normal Gorenstein varieties" instead of the gloss.

## C04 — The route for Grauert–Riemenschneider vanishing names the wrong divisor

Lines 936–938 apply `algebraicAdjointVanishing` "to a relatively ample divisor". The vanishing theorem cited is for a nef and big divisor on a smooth projective variety; the divisor it is applied to is the pullback `g^*(mA)` of an ample divisor `A` on the compactified `X`, which is nef and big and not ample; Serre vanishing on `X` and Leray then give `R^i g_*ω_Y = 0`.

## C05 — The passage from `ℂ` or an uncountable field to an arbitrary algebraically closed field is stated only for the corollary of 7.6

Layer 7 works over any algebraically closed field of characteristic zero. Its sources do not: Ein–Mustaţă–Yasuda (§1) and Mustaţă 2002 work over `ℂ`; Ein–Mustaţă 2009, Theorem 7.4, and Ein–Ishii (§2) assume `k` uncountable. The sentence that covers the difference ("both sides of the formula are unchanged by an extension of the algebraically closed base field", lines 1034–1035) stands at the lci corollary only, while the same step is needed for 7.5 and for the three bullets of 7.6. Move it to the head of Layer 7 as a target of its own (discrepancies are computed on a log resolution, which base-changes; dimensions of jet schemes are invariant).

## C06 — 7.4 uses the Nash blowup without naming its owner

"When `g` factors through the Nash blowup" (line 898): the Nash blowup is constructed by NashBlowups, on main, which neither the *Needs:* line of 7.4 nor the supplier contracts name. Cite it there.

## C07 — Vojta's Remark 1.5 does not contain the constant-jet map

1.4 (line 282) cites Vojta, Remark 1.5, for the truncation, the projection and the constant-jet map. The remark gives the maps `f_ij : HS^i → HS^j` only (truncations, and the projection as `f_{0m}`). The constant-jet map is the degree-zero projection of the grading of Definition 1.3; cite that, or give no locator for it.

## C08 — The description names a roadmap by its former name and says it does not consume this one

"CohomologyOfGroupSchemesAndCurrentAlgebras and ElementaryGenerationOverLocalRings name Layer 5 only for their boundaries … none of them consumes this roadmap." The README cites the second as ElementarySubgroupsOfChevalleyGroups, and at its open head that roadmap's Layer 4 lists "JetSchemesAndArcSpaces 5.1, 5.2" under *Needs:*. The summary block also says the jet groups "supply foundations for the roadmap on cohomology of group schemes and current algebras", while that roadmap's 5.1 consumes Tau Ceti's jet Hopf algebras and names this roadmap only in its scope. Text that would be right: "ElementarySubgroupsOfChevalleyGroups (Layer 4) consumes 5.1–5.2; CohomologyOfGroupSchemesAndCurrentAlgebras names Layer 5 only for its boundary; ReductiveGroupsPartII RG2.3.7 builds its own equal-characteristic jets."

## N01 — 2.4, 5.1, 5.2 and 6.1 carry no source locator; a standard reference at each claim (for the kernels of 5.2, for instance) would let a reader check the hypotheses.

<details>
<summary>What was checked</summary>

Earlier findings, at this head:

- R01 (sorry'd definitions): repaired. No definition or instance has `sorry` as body; "each with a real body" (module docstring) holds.
- R02 (Leibniz above order `m`): repaired. "the Leibniz rule … for `k ≤ n` only" (1.1); Lean has `(k : ℕ∞) ≤ n`.
- R03 (6.2 criterion): repaired. "in the localization of `P_m` at every prime containing `I_m`"; the counterexample is now a Check.
- R04 (absent Tau Ceti declarations): repaired. Every cited Tau Ceti declaration was found in its file at the pin.
- R05 (fibre lemma): repaired. "For `m ≥ max(2e, e + e′)`".
- R06 (SNC contact loci): repaired. "irreducible exactly when `E_J` is connected".
- R07 (discrepancies): repaired. "with `a(E; X, 0)` the discrepancy of §9.10a there".
- R08 (overview): repaired. "at every such jet that lies on `J_m(V(f))`".
- R09 (locators): repaired except 2.4, 5.1, 5.2, 6.1 (N01).
- R10 (`ℙ¹` charts): repaired. "two copies of `𝔸^{m+1}`".
- C01–C10 of the previous review: applied. C11 (description): partly (C08 above).

Automatic checks: the targeted build and the dependency check pass; `Suggested.lean` elaborates with ten `sorry` warnings and nothing else; one text check flagged, set aside below.

</details>

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 1.1 jet algebra (Lean) | `R[x]/(x²)`, `m = 1`; `R = A = ℚ[t]` without `X(r,k) = 0` | `R[x0,x1]/(x0², 2x0x1)`; `X(1,1) = 2X(1,1) ⇒ 0`, `s = X(t,1)` free: `ℚ[t][s]` | holds; Vojta Def 1.3, Cor 1.8 | none |
| 1.2 base change, products | `ℤ → 𝔽_p`, `A = ℤ[x]` | both sides `𝔽_p[x0..xm]`; Vojta Lemmas 5.5, 5.7 read | holds | none |
| 1.3 presentations, localization, étale, unramified | `y² = x` at `y`; `x ↦ y²`; unramified `A → A'` | `y1 = x1/(2y)`; `x1 = 2y·y1`, fibre a line; graded induction gives surjection (Vojta 3.3, 3.4) | holds | none |
| 1.4 truncation, grading | `ℚ[x]/(x²)`, `J_1 → J_2` | `x1³ ∉ (x0², x0x1)`; in `J_2`, `x1³ = −2x0x1x2 = 0` | holds; Remark 1.5 lacks constant jets | C07 |
| 2.1 `J_1 = Sym Ω` | `R[x]/(f)`; cusp at origin | `V(f, ∑ ∂ᵢf·xᵢ1)`; fibre `𝔸²`; Vojta (1.4) | holds | none |
| 2.2 triangular form | `x²`; `y² − x³`; `x^p` over `𝔽_p` | `2x0x2 + x1²`; `2y0y2 + y1² − 3x0²x2 − 3x0x1²`; `x1^p` at `k = p` | holds | none |
| 2.4 `Δ_j` | `∑ a_k (u+ε)^k` | coefficient of `u^l ε^j`: `C(l+j, j) a_{l+j}`; `Δ₁ᵖ = p!Δ_p = 0` | holds | N01 |
| 3.2 formal smoothness, truncations | kernel of `C[u]/u^{m+2} →` fibre product | `I·u^{m+1}`, square zero; surjective by lifting top coefficient; unramified: Vojta Lemma 3.3 | holds | none |
| 3.3 local triviality (Lean `truncation_trivial`) | standard smooth, `c` relations | `f_j^{(m+1)}` linear in order-`(m+1)` variables, invertible `c × c` minor: `n − c = d` free | holds; Vojta 5.10, 5.11 | none |
| 4.2 functoriality | `𝔾_m ⊂ 𝔸¹`; base change `ℤ → 𝔽_p` | `x0 ≠ 0`; Vojta Props 5.6, 5.8, 5.9 read | holds | none |
| 4.4 arc space | `k[x]/(x²)`; formal smoothness | `γ(x)² = 0 ⇒ γ(x) = 0`: one `K`-point; kernel `I⟦u⟧` square zero | holds; EM09 (3.1) | none |
| 5.1 jet groups | `GL_n`, `m = 1`; `𝔾_a` | `1 + uX ↔ X`; `𝔾_a^{m+1}` | holds | N01 |
| 5.2 kernels | `𝔾_m/𝔽₂`, `m = 2`; squaring on `𝔾_m/ℚ` | `(1+u)² = 1+u² ≠ 1`: `ℤ/4`; scheme-surjective, `2 ∉ (ℚ^×)²` | holds; sense of "exact" open | C02 |
| 6.1 (Lean, det hypothesis) | `r = 0`; imperfect `K` | empty list regular; independence in `Ω ⊗ κ` ⇒ in `𝔪/𝔪²`, no separability used | holds | none |
| 6.2 criterion (Lean iff) | `r = 0`; `X = ∅`; `(xz, yz, z−1)` | `dim = (m+1)N`; `hdim` false (dim `⊥`); local at point `z0` unit, regular | holds | none |
| 6.3 dimension criteria | `ℚ[x]/(x²)`, `m = 1`; `k[x,y]/(x²)` | `J_1` irreducible, `dim π⁻¹(X_sing) = 1 ≮ 0`, nonreduced; `3 ≮ 2` | fails for nonreduced `X` | R01 |
| 7.1 cylinders | cusp, `ord s = j` | `e = 3j`, `dim π_m = m − 2j + 1`, codim `2j`; min `2` (EM09 Prop 4.1, `m ≥ e`) | holds | none |
| 7.2 SNC contact loci | `ν = (1,2)`; `{y=0}`, `{y=x²−1}` | codim `3`; two disjoint codim-2 pieces | holds | none |
| 7.3 fibre lemma | EM09 Thm 6.2 read | `m ≥ max{2e, e+e′}`; fibre `𝔸^e`; DL Lemma 3.4: `n ≥ 2e`, `n ≥ e + ce′` | holds | none |
| 7.4 discrepancies | cusp normalization; cone degree `d` | `k̂ = 1`, `ord Jac_X = 3`, `a_MJ = −1`; `a = 2 − d` | holds; gloss "Gorenstein" | C03, C04, C06 |
| 7.5 mld formula | `𝔸²`, `(x)`, `c = 2`, `W = 0`; `𝔸¹`, `(t)`, `c = 2` | `1 − m → −∞`, not attained; `max(m,1) − 2m → −∞` | formula holds; "attained" fails | R03 |
| 7.5 lct | `(x₁..x_n)`; cusp `m = 5`; `(x^a, y^b)` | `mn/m = n`; `dim J_5 = 7 = 6·7/6`; `1/a + 1/b` | holds; Mustaţă 2002 Thm 0.1, Cor 0.2 | C05 |
| 7.6 inversion of adjunction | cusp in `𝔸²`, `W = 0` | `mld_MJ = −∞` (dim 1 convention); `lct = 5/6 < 1` ⇒ right side `−∞` | holds; dFD Thm 4.10, Rem 4.12 | none |
| 7.6 jet formula (general) | `X = {y=0} ⊂ 𝔸²`, `𝔞̃ = (x−1)`, `W = 0` | left `1`; right: all intersections empty, `+∞`; `m = 0` contact term gives `2 − 1 = 1` | fails | R02 |
| 7.6 jet formula (trivial ideal) | smooth `X`; cusp `m = 6k−1` | `(m+1)n − (dim W + mn) = codim W`; `6k − 7k = −k → −∞` | holds | none |
| 7.7 Mustaţă's theorem | `A_1`; cubic cone; nodal cubic | fibre `3 < 4`; `6 = 3·2`, reducible, `a = −1`; `2 = 2·1`, reducible | holds; Mustaţă Thm 0.1, 3.3; EI Prop 3.1 | none |
| Headline (1) | `𝔸^N`; conic | `𝔸^{N(m+1)}`; `y1 = −x0x1/y0`, `d = 1` | holds | none |
| Headline (2) | `R[x]/(f)` | `J_1 = V(f, f^{(1)})`; triangular remainder `x1²` for `x²` | holds | none |
| Headline (3) | square-zero `(u^{m+1})` | kernel `Hom(e^*Ω_G ⊗ T, T)` for every `G` | holds | none |
| Headline (4) | `f = x − 1` at zero jet | `f^{(0)}` unit: excluded by "lies on `J_m(V(f))`" | holds | none |
| Headlines (5), (6) | as 7.5–7.7 | as above | hold | none |
| Lean, one-tactic probe | `infer_instance`, `rfl`, `simp`, `exact?` on all ten | none closes | no padding | none |

- Source locators checked against the text: about 60, in 11 sources (Vojta Def 1.1, 1.3, Rem 1.5, Prop 1.6, Lemma 1.7, Cor 1.8, (1.4), (1.5.1), Lemmas 3.3, 3.4, Thm 3.6, Lemmas 4.1, 4.2, Thms 4.3, 4.5, Prop 4.6, Prop 5.1, Cor 5.3, Lemmas 5.5, 5.7, Props 5.6, 5.8–5.10, Cor 5.11; Mustaţă 2001 Thm 0.1, Lemma 1.2, Props 1.4–1.7, Rem 2.2, Thm 3.3; Mustaţă 2002 Thm 0.1, Cor 0.2, Cor 3.4, Prop 4.10; EMY Def 1.1, Prop 1.3, Cor 2.5, Thm 2.6; dFD Def 3.1, Rem 3.2, Props 3.3, 3.4, Cor 3.5, Defs 4.1, 4.3, Rems 4.2, 4.4, Prop 4.9, Thm 4.10, Claim 4.11, Rem 4.12; Ishii 2013 Defs 3.1, 3.3, Rem 3.2, Props 2.13, 3.5, 3.7, 3.10, Cor 3.6; Ein–Ishii Props 2.9, 2.13, 3.1, Rems 2.4, 2.5; EM04 Thm 1.3, Cor 3.2, Rem 3.3; EM09 Cor 2.11, (3.1), Prop 4.1, Lemma 6.1, Thm 6.2, Thms 7.4, 7.9, Lemmas 8.3, 8.4, Cor 9.3, Rem 9.6; ELM Introduction and §2; DL Lemmas 3.4, 4.1).
- Library declarations opened at the pins: 21 Tau Ceti (`WeilRestriction`, `homEquiv`, `tensorHomEquiv`, `universalCoefficient`, `baseChangeAlgEquiv`, `hom_ext`, `map`, `map_surjective`, `instFinitePresentation` in `RingTheory/WeilRestriction/Basic.lean`; `instFormallySmooth`, `instSmooth`; `AdjoinRoot.algebraTensorAlgEquiv`; `instHopfAlgebra`, `pointsMulEquiv`; `congruenceQuotientEquiv`; `relativeSpecSymmetricAlgebraHomEquiv`, `addGrpObjRelativeSpecSymmetricAlgebra`; `MvPolynomial.hasseDeriv`, `eval_add_eq_finsum_hasseDeriv`; `koszulComplex`, `homologyZeroEquivSpan`, `exactAt_of_isWeaklyRegular`; `fittingIdeal`) and 22 Mathlib names, all present. Neither library has a jet algebra, Hasse–Schmidt derivations or an arc space.
- Cross-roadmap citations resolved: 24, all found (FunctorOfPoints §5.2 `tangentBundleIso`, §7.4; MultiplierIdealsOfPairsAndPointSeparation §9.10a, §9.10b; SchemeAndStackFoundations §§0.7, 0.9, 0.16–0.18, 2.6, 2.19, 2.20, 4.11, 4.17 with four named statements; ResolutionOfSingularitiesCharacteristicZero §§5.1, 5.2; AlgebraicModuliForArithmeticGeometry §9.10; DeformationAndDerivedPatchingAlgebra §3.2; ReductiveGroupsPartII RG2.0a.1, RG2.3.7; ReductiveGroups Layer 5; CrystallineCohomologyPartII §5.9; the open CohomologyOfGroupSchemesAndCurrentAlgebras Layer 5 and ElementarySubgroupsOfChevalleyGroups Layer 4).
- Dependency check output: `depcheck: 50 roadmaps, 245 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: ten warnings, all "declaration uses `sorry`", no errors. Signatures: the 19 elaborated types were compared with the README statements; `jetList` does not carry `[Fintype σ]`, which its type does not need; nothing else differs.
- Headline theorems: (1) and (3) for non-affine schemes and (5), (6) are named in the module docstring as not statable (no jet scheme of a non-affine scheme, no discrepancies at the pins); the affine forms of (1), (2), (4) are stated.
- Downstream use: Mustaţă's theorem (7.7), 8 clauses: algebraically closed field of characteristic zero → Mathlib; lci variety → 6.3 with Convention 8 (integral, so R01 does not touch it); `J_m(X)` → 4.1; irreducible → Mathlib `IrreducibleSpace`; normal → 6.3 fourth bullet; canonical → 7.4 on MultiplierIdealsOfPairsAndPointSeparation §9.10a; rational → 7.4 with SchemeAndStackFoundations §2.6; resolution → ResolutionOfSingularitiesCharacteristicZero §5.2.
- Downstream use: smoothness of jets of a smooth morphism (4.3), 4 clauses: `f : X ⟶ S`, `SmoothOfRelativeDimension d f` → Mathlib; `J_m(X/S)` and its structure map → 4.1 (not statable in Lean, docstring says so); affine form → `jetAlgebra.isStandardSmoothOfRelativeDimension`. Downstream use: surjectivity of `G(R[u]/(u^{N+1})) → G(R[u]/(u^N))` for smooth `G` (ElementarySubgroupsOfChevalleyGroups Layer 4), 3 clauses: `J_m G` and its points → 5.1; kernel → 5.2; surjectivity on points → 2.3, not the cited 4.3 (C02).

Overlap check: read MultiplierIdealsOfPairsAndPointSeparation (main), FunctorOfPoints (main), NashBlowups (main), SchemeAndStackFoundations (main), and the open CohomologyOfGroupSchemesAndCurrentAlgebras and ElementarySubgroupsOfChevalleyGroups; discrepancies of divisorial pairs, klt and lc: MultiplierIdealsOfPairsAndPointSeparation §9.10a (cited); Weil restriction of functors and the tangent-bundle functor: FunctorOfPoints (cited); the Nash blowup: NashBlowups (C06); jet group schemes: this roadmap, consumed by ElementarySubgroupsOfChevalleyGroups Layer 4; minimal log discrepancies, Mather discrepancies, jet and arc spaces, Hasse–Schmidt derivations: found in no other roadmap on main or open. The open revisions of MultiplierIdealsOfPairsAndPointSeparation and LogCalabiYauPairs were searched by object, not read in full.

Source independence: 14 passages compared with 9 sources (1.1, 1.3, 2.3, 6.3, 7.1, 7.3, the Mather and MJ definitions of 7.4, the mld convention of 7.4, 7.5 lct, 7.6 inversion of adjunction, 7.6 jet formula, 7.7, and two Lean docstrings, against Vojta, Mustaţă 2001, Mustaţă 2002, Ein–Mustaţă 2009, de Fernex–Docampo, Ishii 2013, Ein–Ishii, Ein–Mustaţă–Yasuda, Denef–Loeser), none shared beyond formulas; largest share Vojta2007, 29 of 88 locators; contents compared with Vojta2007 (§§1–5): Layer 1 draws on its §§1, 3, 4 and 5 and Layers 2, 5, 6, 7 have no counterpart: independent.

Research link: Layer 7 states Mustaţă's theorem (Mustaţă 2001), the contact-locus formulas of Mustaţă 2002 and Ein–Mustaţă–Yasuda 2003, and inversion of adjunction for Mather–Jacobian discrepancies (de Fernex–Docampo 2014; Ishii 2013; Ein–Ishii 2015), on the jet schemes of Vojta 2007; this rests on the README's References and the texts read.

## Not verifiable

- Kollár–Mori 1998, Corollary 5.24: no legal open copy; read only as cited in Mustaţă 2001, Remark 2.2.
- Elkik 1978 and Grauert–Riemenschneider 1970: recorded as uncertified; 7.4's statements were checked against Mustaţă 2001, Remark 2.2, and by the route given.
- The codimension `a(F; A, 0) + 1` of a maximal divisorial set (7.6, "Ein–Lazarsfeld–Mustaţă 2004"): the README gives no theorem number; I read Theorem C and §2 and did not locate the codimension statement itself.
- 2.4, 5.1, 5.2, 6.1 cite no source: checked by computation only.

Automatic checks set aside as false positives: the TeX-syntax check flags subscripts in the jet formula of 7.6, which lie inside a code span that wraps across two lines.

## Source issues

- **Error** in EinIshii2015 at Proposition 2.13, p. 8–9 (arXiv v1): the source says the mixed jet formula is an infimum over `m, n ≥ 0` of terms on `L_m(Z)`, obtained by shifting both indices by one; it should keep the terms with no contact condition along `Z`, lost in the shift, needed unless `W ⊆ Z`; affects a stated result.
- **Misprint** in EinIshii2015 at Proposition 2.13, formula (2), p. 8 (arXiv v1): the source says the projection is from `L_m(X)` to `L_0(X)`; it should be from `L_n(X)`; affects nothing.
- **Misprint** in Vojta2007 at Lemma 4.1, p. 9 (arXiv v3): the source says "Let S is a multiplicative subset of A"; it should be "let S be a multiplicative subset of A"; affects nothing.

## For the human reviewers

- none

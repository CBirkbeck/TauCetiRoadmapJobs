<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26699#issuecomment-7482699788 -->
Review (claude) of c9dacc2

Verdict: needs_changes

**Source independence:** 12 passages compared with 5 sources, none shared (longest common run about ten words, in the Check of 6.4 against Con15 Example 3.8, a statement the mathematics forces); largest share Con15, 74 of 200 locators; contents compared with Con15: independent. Layers 7 and 8 have the scope of Con15 §4 and §5, in an order that 8.3's *Needs:* of 7.3 forces; Layers 1, 2, 4 and 9 have no counterpart there, and Layers 3, 5 and 6 draw as much on Mil15, Rus70 and Oes84.

**Research link:** the theory of Tits (1967), Oesterlé (1984) and Conrad (2015) that Conrad–Gabber–Prasad (2015) use for pseudo-reductive groups, Conrad (2012) for finiteness over function fields, and Rosengarten (2023) for permawound groups; Layer 2 serves Drinfeld modules (Poonen 2022). Rests on the README's references and Con15's introduction.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check of 2.3 that "`f` and `f·τ` have the same kernel" is false; the element with the same kernel is `τ·f`

   A reader who trusts this Check would believe that right multiplication by `τ` preserves kernels, and an implementer who tried to prove it as a sanity test would fail. It is the last Check of 2.3 (line 394).

   In the README's convention the product is composition (Conventions, "Ring order is composition"; 1.2, `ev(f·g) = ev(f) ∘ ev(g)`), so `ev(f·τ)(x) = ev(f)(x^q)` and `ker(f·τ) = {x ∈ L_s : x^q ∈ ker f}`. Take the README's own example of Layer 2: `L = 𝔽_q(t)`, `f = 1 + t⁻¹τ`, `ker f = 𝔽_q·u` with `u^(q−1) = −t`. A nonzero `x ∈ L_s` with `x^q = c·u`, `c ∈ 𝔽_q^×`, would make `u` a `q`-th power in `L_s`, hence in `L(u) = 𝔽_q(u)` (a purely inseparable and separable extension of `L(u)` is trivial), and `u` is not a `q`-th power in `𝔽_q(u)`. So `ker(f·τ) = 0` while `ker f` has `q` elements. The same happens over a finite field: for `L = 𝔽_9`, `q = 3`, `a ∈ 𝔽_9 ∖ 𝔽_3` and `v² = a`, the line `V = 𝔽_3·v` is Galois-stable and `V³ = a·V ≠ V`. The cited remark (ABCLNP26, Remark 3.4; ABCLNP26 line 698) makes the same claim and justifies it by saying that the `q`-Frobenius is a bijection of every Galois-stable subspace, which these two examples refute.

   The smallest change: replace `f·τ` by `τ·f`. Then `ev(τ·f) = ev(f)^q` has the same zero set as `ev(f)`, the constant term of `τ·f` is `0`, and the Check still shows what it is there for (without the normalisation the map `f ↦ ker f` is not injective). On the instance above, `ker(τ·f) = 𝔽_q·u = ker f`. The citation should then read "compare ABCLNP26, Remark 3.4", or be dropped, since the source states the other order.

**Summary.** The package is sound in its theorems, its Lean file and its supply, but one Check asserts something false, so changes are needed. The Check of 2.3 on the constant term says that `f` and `f·τ` have the same kernel; in the README's own convention they do not, and the sentence repeats an error of the source it cites. Apart from that there are two small corrections and two format notes, none blocking. `Suggested.lean` elaborates with `sorry` as its only warning, no statement in it is padding, and every sampled locator was found where the README says it is.

## C01 — The module docstring says every headline theorem is stated, while the Summary names two results that are not

The docstring of `Suggested.lean` says "Every headline theorem of the README is statable at the pins and stated here" (lines 40–45). The README's Summary, after its four headline bullets, adds that the roadmap "classifies the forms of `𝔾_a` (Russell) and proves Conrad's structure theorem for smooth connected solvable groups" (lines 31–32). Neither 5.5 nor 8.3 is in the Lean file, and the docstring does not mention them, so a reader comparing the two cannot tell whether they were judged secondary or forgotten.

I read the Summary as presenting them as secondary ("along the way"), which is why this is not a finding. One sentence in the docstring would settle it: that 5.5 and 8.3 are not stated, and what each lacks at the pins (for 5.5 the Hopf algebra of the subgroup `y^(pⁿ) = ev(τ)(x)` of `𝔾_a²` and the notion of a form; for 8.3 property (S′), anisotropic tori and the semidirect decomposition as bundled objects). If either is in fact meant as a headline, it would have to be stated.

## C02 — 8.4 does not need the radical-compatibility gap it lists

The *Needs:* line of 8.4 (line 1395) lists `gap:radicals-separable` for `R_k(G)_(k(G)) = R_(k(G))(G_(k(G)))`. The route goes through without it: with `K = k(G)`, the regular-extension statement of 8.3 applied to the solvable `k`-group `R_k(G)` gives `(R_k(G)_split)_K = (R_k(G)_K)_split`; `R_k(G)_K` is normal in `G_K`, and the split part of a smooth connected solvable `K`-group is carried to itself by every `K`-automorphism, in particular by conjugation by the points of `G(K)`. Con15's proof of Prop. 5.11 writes the right-hand side as `R_K(G_K)_split`, which is where the extra compatibility entered, but only normality of `R_k(G)_K` is used. The author may wish to drop the gap from 8.4 (it stays for 6.6), so that an implementer of 8.4 is not held behind it.

## N01 — `isSplitPart_baseChange` takes `K` in the universe of `k`

The Conventions say that the Lean statements take the coordinate ring in the universe of `k`; the extension field `K` of `isSplitPart_baseChange` is restricted in the same way (`K : Type u`), which the README does not say. A clause in the Conventions or in the docstring would do.

## N02 — The parenthesis after "ABCLNP26, Prop. 3.2" in 2.3 is ambiguous

"where the subspaces are `𝔽_q`-linear" (line 374) reads as a description of the source, but the source prints "F-linear" there. Say "printed as F-linear there" or drop the parenthesis.

## Verified sound

**Elaboration.** `lake env lean` on `packages/AdditivePolynomialsAndWoundUnipotentGroups/Suggested.lean` from the content repository: exit code 0, nine warnings, all `declaration uses sorry` (lines 83, 110, 126, 186, 195, 206, 218, 237, 257). No `set_option`, no sorried data: the seven definitions (`IsAdditivePolynomial`, `IsPPolynomial`, `twistedEval`, `vectorGroupHom`, `IsSplit`, `IsWound`, `IsSplitPart`) have real bodies. The header is `module` with `public import Mathlib` and eleven `TauCeti.*` modules, the form half of the roadmaps on main use.

**Padding probe.** On a copy, every one of the nine `sorry`s was replaced by `first | rfl | (simp; done) | infer_instance | trivial | (intros; rfl) | (constructor <;> simp <;> done)`. All nine failed (`simp` made no progress, or `constructor` failed, or unsolved goals). Nothing is padding.

**Signatures.** The elaborated types of all 16 declarations were compared with the README statements. No section binder is lost; every theorem carries `[Fact p.Prime]`, the characteristic hypothesis, smoothness and unipotence, and connectedness where the README has it (6.5, 7.3). README and Lean agree in generality except for the universe remark N01. All 16 backticked names of the roadmap's own in the README are declared in the file.

**Headline theorems** (from the Summary): additive = p-polynomial (`isAdditivePolynomial_iff_isPPolynomial`); matrices over `R{F}` (`vectorGroupHom_bijective`, `vectorGroupHom_mul`); Tits' split part and its separable base change (`exists_isSplitPart`, `isSplitPart_baseChange`); the wound criterion (`isWound_iff_forall_not_surjective`); points over `k[x][1/h]` (`isWound_iff_bijective_localizationAway`); tori act trivially (`action_hom_eq_snd_of_isWound`); Oesterlé (`compactSpace_points_iff_isWound`). All stated; see C01 for the two results named "along the way".

**Adversarial table** (sampled targets, headlines, and the target of R01).

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 additive ⇔ p-polynomial, `p = 0` in `R` | constant `c`; `σ = ∅`; `x_1x_2`; `x²` over `ℤ/4`; `εx³` over `𝔽_2[ε]/(ε²)`; `x^m`, `m = pᵉm′`; zero ring | `c = 2c ⇒ c = 0`; both sides `f = 0`; cross term `x_1y_2` coefficient 1; `2xy ≠ 0`; cross terms `ε(x²y + xy²)`; `binom(pᵉm′, pᵉ) ≡ m′` (Lucas), a unit; both sides true | holds; Checks true |
| Conventions: `F·a = aᵖF`, product = composition | Mathlib `SkewPolynomial.monomial_mul_monomial`; `F·a` at `x = 1` | `monomial n r * monomial m s = monomial (n+m) (r * φ^[n] s)`; `aᵖ` against `a` | agrees with Mathlib |
| 1.3 `vectorGroupHom_mul` | `A = [F]`, `B = [a]`; shapes `m×n`, `n×l` | `[F][a] = [aᵖF]`; Hopf maps `y ↦ zᵖ ↦ (ax)ᵖ = aᵖxᵖ`; Lean `(vectorGroupHom p B).comp (vectorGroupHom p A)` is `A` first | README and Lean agree |
| 1.3 `vectorGroupHom_bijective` | `m = 0`; image of `y_i` | one `0×n` matrix, one map out of `R`; `Σ a x_j^(pᵉ)` primitive with counit 0 since `pᵉ ≥ 1` | holds |
| 1.4 primitives | `α_p`, `ℤ/p`, `μ_p` | `P = k·x` with `F·x = 0`; `k·x` with `F·x = x`; `Δ(t−1)` has the term `(t−1)⊗(t−1)`, `P = 0` | Checks true |
| 1.5 units, degree | `(1+εF)(1−εF)` over `𝔽_p[ε]/(ε²)`; `F`, `F − 1` | `1 − ε·εᵖF² = 1`; derivatives `0`, `−1` | Checks true |
| 1.2 `𝔽_q`-linearity | `r ∤ i`, generator `c`; `𝔽_4`, `q = 4` | `c^(pⁱ) = c` only if `q − 1 ∣ p^gcd(i,r) − 1`, false; `τω = ω⁴τ = ωτ` | holds |
| 2.1 right and left division | `tF` by `F + t` over `𝔽_p(t)`; unit constant `u`; leading coefficients | `tF = t(F+t) − t²`; left division needs `cᵖ = t`; `q_i = f_iσⁱ(u)⁻¹`; `c·σʲ(b)` and `b·σ^(deg g)(c)` | holds; needs `σ` bijective on the left as stated |
| 2.3 kernel bijection | `V = 0`; `V = 𝔽_q`; `𝔽_p·u`, `uᵖ − u = t`; `τ² − 1` | `e_V = x`; `c_V = (−1)^q = −1`, `e_V = x − x^q`; `u^(1−p) = (1 + t/u)⁻¹ ∉ L`; `−(1+τ)(1−τ)` | holds |
| 2.3 Check "`f`, `f·τ` same kernel" | `f = 1 + t⁻¹τ` over `𝔽_q(t)`; `𝔽_9`, `q = 3` | `ker(f·τ) = 0`, `|ker f| = q`; `V³ = aV ≠ V` | **false: R01** |
| 3.4 extensions by `𝔾_a` | `W_2`; coboundaries; `Σ_(0<m<p) C_(pᵉ)(mx, x)` | `r_p = −1`, `p·(x,0) = (0, xᵖ)`; `h(px) − p·h(x) = 0`; `((p^n − 1) − (p − 1))/p = p^(n−1) − 1 ≡ −1` | holds |
| 3.5 hypersurfaces | `ℤ/p`; `y = 0`; `k` finite | `xᵖ − x` reducible, disconnected; separable; connected ⇒ vector group | matches Con15 1.14, 1.17, 2.5 |
| 3.6 Tits' lemma | `n = 1`; `f = yᵖ − x + axᵖ`, `h = (x, y + xᵖ)` | all three say `f = 0`; principal part `yᵖ + x^(p²)`, zero `(1, −1)` | Checks true |
| 4.1, 4.5 | `𝔾_m`, `α_p`; `(1−γ)(1−δ)` | not unipotent; not smooth; `= (1−γ) + (1−δ) − (1−γδ)` | holds |
| 5.1 examples | conic `p = 2`; `{xᵖ − tyᵖ = x}`; `{x^(p²) + tᵖy^(p²) + tzᵖ = x}` | `x − ax² = t²/(t²−a)² = y²`; kernels `α_p`, `ℤ/p`; `t·zᵖ = −wᵖ` forces `z = w = 0` | Checks true |
| 5.3 decomposition | `𝔾_a² × R`; perfect `k` | `Hom(R, 𝔾_a²) ∋ y ≠ 0`; `U` a vector group | matches Con15 2.6–2.8 |
| 5.5 criteria | Rosenlicht `(F, 1 − aF)`; `(F², 1 + bᵖF)`; `ρ ↦ ρ + ρ_2Fⁿ` | `c, acᵖ ∈ kᵖ ⇒ a ∈ kᵖ`; `τ = (1+bF)⁽¹⁾`; `ρ_2⁽ⁿ⁾Fⁿτ = Fⁿρ_2τ` | consistent with each other |
| 5.6 action for `n = 1` | pairs fixing constant term 1; `p = 2`, `c = t`, `i = 1` | `(c, cᵖ)`, multiplier `cᵖ·c^(−p^(i+1)) = c^(p(1−pⁱ))`; `t·t⁻² = t·(t⁻¹)² ∈ W_0` | holds; matches Rus70 |
| 5.7 torsors | `(F⁰, 1)`, `(F, 1)` | `k/(k + k) = 0`, `k/(k + kᵖ) = 0` | holds |
| 6.2 `isWound_iff_forall_not_surjective` | trivial group; `𝔾_a`; `ℤ/p`; `𝔾_m` (outside hypotheses) | no surjection `k → k[t]`, one point; identity surjective, `x` nonconstant; both sides true; wound and no `𝔾_a` but `𝔾_m(k[x,1/x]) ≠ 𝔾_m(k)` | holds |
| 6.3 Check, `N ⊂ U_3` | conjugation; two products over `k[ε]/(εᵖ)` | `(0, b, c + a′b)`; `(1, ε, ε)` and `(1, ε, 0)` | Check true |
| 6.4 `exists_isSplitPart`, `IsSplitPart` | trivial group; `ℤ/p`; preimage of Rosenlicht in `U_3`; direction of `I ≤ J` | `I = ⊥`; `G_split = 1`; commutator `ab′ − a′b ≢ 0`, centre `Z`; `V(J) ⊆ V(I) ⇔ I ≤ J` | holds |
| 6.5 points over `k[x][1/h]` | `h` a nonzero constant; `h = x`; `h = x² − a`, `p = 2` | `h` separable, ring `k[x]`, the definition; Con15 3.4; inseparable, conic maps in | holds; separability needed |
| 6.6 | `Res_(k′/k)𝔾_m`, degree `p`; Gabber's cocycle | dimension `p`, quotient `p − 1`; `Xᵖ + aYᵖ = xᵖx′ − x′ᵖx = −X`, lands in `C_−` | holds |
| 7.2, 7.3 | `t·(x,y) = (tx, (tᵖ−t)xᵖ + ty)`; weight action on Rosenlicht | composite `((st)ᵖ − st)xᵖ`; conjugate to `(tx, ty)`; needs `t^(p²−p) = 1` | Checks true |
| 8.3, 8.4 | perfect `k`; `Res 𝔾_m`; `GL_n` | `T_split ⋉ U`; `G_split = 𝔾_m`; central `𝔾_m` | matches Con15 5.4, 5.5, 5.8, 5.11 |
| 9.1 `compactSpace_points_iff_isWound` | trivial group; `ℤ/p`; `𝔾_a`; Rosenlicht, `a = t` | one point; finite; `K` not compact; `yᵖ + txᵖ` has no zero | holds |

**Sources: the seeded sample.** Read at the locator, with hypotheses and page:
- 1.4: Mil15 (106)–(107) and the paragraph after Example 15.40 (Mil15 lines 10722–10750); Con15, proof of Prop. 4.1 (Con15 line 891), for `R ⊗ Hom(U, 𝔾_a)`.
- 1.5: Mil15 Example 15.40 (automorphisms are the nonzero constants); Rus70 §2, printed p. 530 (degree `pᵐ`, separable elements); Poo22 §3.1 (heading and opening only).
- 2.1: Mil15, before and after Prop. 15.48 (Mil15 lines 10860–10872); ABCLNP26 §3.1.
- 3.5: Con15 Lemma 1.14, Prop. 1.17 and the sentence after it, Example 2.5; Oes84 V 4.1 c), printed p. 59 (`n = dim G + 1`).
- 4.1: Mil15 Def. 15.55 and the next sentence, 15.59, Prop. 15.24; Con15 Lemma 1.9.
- 4.5: Oes84 V 4.1–4.2, printed pp. 59–60, including Gabber's argument; Mil15 15.66.
- 5.3: Con15 Theorem 2.6, Cor. 2.7, Cor. 2.8, Prop. 3.2; Oes84 V 7, Proposition and Lemme, printed pp. 61–62.
- 5.4: Mil15 15.52, 15.53, 15.57.
- 5.6: Rus70 §2.4, Theorem 2.5, the `n = 1` example, Prop. 2.6 (printed pp. 533–534), Theorem 3.1 (p. 536), Cor. 3.1.1 (p. 537).
- 5.7: Rus70 Lemma 1.2 (p. 529), Prop. 4.1 (p. 537), the cohomology computation (p. 538).
- 6.4: Oes84 V 5 (p. 60), V 7 b) (p. 62); Con15 Theorem 3.7, Example 3.8; Mil15 15.67.
- 6.5: Oes84 V 8 (p. 62); Con15 Cor. 3.4, Remark 3.6, Cor. 3.9.
- 6.6: Con15 Cor. 3.12, Example 2.9; Oes84 VI 5.1 (p. 70).
- 8.3: Con15 Theorem 5.4, Example 5.5, Lemma 5.7, Cor. 5.8.
- 8.4: Con15 Prop. 5.11.
Also read outside the sample: Con15 Prop. 1.6–1.7, Cor. 1.8, Lemma 1.11, Cor. 3.3; Oes84 V 2.1–3.2, VI 1 Théorème (pp. 63–64); Rus70 Theorem 2.1, Prop. 2.3, Cor. 2.3.1–2.3.2; Mil15 15.48–15.50, 15.61–15.65; Ros23 Prop. 2.4–2.5; ABCLNP26 Def. 3.1, Prop. 3.2–3.3, Remark 3.4. All supported the statements as written, except the Check of R01. The author flagged no locator as unverified. All 17 cited works are in the manifest; the printed pages of Oes84 and Rus70 were read from the running heads.

**Library at the pins.** Opened: Mathlib `SkewPolynomial` and `SkewPolynomial.sum`, `monomial_mul_monomial` (`Mathlib/Algebra/SkewPolynomial/Basic.lean`); `frobenius`, `iterateFrobenius` (`Mathlib/Algebra/CharP/Lemmas.lean`); `Bialgebra.IsPrimitiveElem`; `SymmetricAlgebra.instBialgebra`; `FormalGroup.𝔾ₐ`; `Algebra.IsTranscendentalSeparable`; `IsNonarchimedeanLocalField`; `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete`. Tau Ceti: `RingHom.powersMulSemiringAction`, `TauCeti.OreExtension.skewPolynomialEquiv` (`TauCeti/Algebra/OreExtension/SkewPolynomial.lean`); `natDegree`, `leadingCoeff`, `coeff_mul_degree_add_degree`, `natDegree_mul`, `isDomain` (`…/OreExtension/Degree.lean`); `AddSubgroup.additivePolynomial` and its two lemmas; `PowerSeries.subst_X_add_X_eq_add_iff` and `…_of_natCast_eq_zero`; `TauCeti.FormalGroupHom`, `comp`, `toIso`, `FormalGroupIso.isUnit_coeff_one`; `lazardGcd`, `lazardCocycle`, `IsAddCocycle₂`, `existsUnique_eq_smul_lazardCocycle`; `smoothUnipotentCommHopfAlgProperty` (smooth and every geometric point unipotent), `torusCommHopfAlgProperty`, `unipotentRadical`, `solvableRadical`, `torusCommHopfAlgProperty.linearlyReductive`, `commonKernelHopfIdeal`, `HopfIdeal.exists_isMaximalTorus`, `derivedDefiningIdeal`, `baseChangeHopfIdeal`, `HopfIdeal.IsNormal`, `GrpObj.Action` (fields `hom`, `one_act`, `mul_act`, `act_mul`), `AdditiveGroup.coordinateHopfAlgebra`, `AdditiveGroup.groupScheme`, `relativeFrobeniusGrpHom`, `TauCeti.AlphaP`, `PointTopology.topology`. All exist as cited. No pinned declaration states any of the nine theorems.

**Suppliers.** The dependency check printed `depcheck: 51 roadmaps, 250 edges, 0 problem(s)`: no UPWARD or CYCLE line. All seven suppliers are on main and earlier in the merge order. Resolved on main: ReductiveGroups Conventions ('Three synchronized models'), Layers 0–5, 7, 9D (pseudo-reductive basic theory and `Res_(K/k) 𝔾_m`), 'Radical descent and quotient comparison', 'Native unipotent radical'; ReductiveGroupsPartII RG2.0.1, RG2.0.2 with its three named items, RG2.0a.1–RG2.0a.2; SchemeAndStackFoundations §§0.9, 0.11, 0.29, 1.15, 1.24, 2.6, 2.9, 2.10, 2.11; GroupSchemesOverABase §§3.5, 4.5 (with the Check on `Yᵖ = tXᵖ`), 4.6; FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1; GlobalFields §2.1; AnabelianGeometryAndNonabelianChabauty, Layer 2, the named heading, (a). Consumers: HeightsRationalPointsAndObstructions §3.3b has the remark on wound groups; DrinfeldModulesAndTModulesPartII takes its `t`-modules in `Mat_d(L[τ])` with `τc = c^qτ`, the README's convention.

**Declared gaps.** The six gaps have the same slugs in the plan and under the supplier contracts, each names a supplier and a section, and each `needs` sentence is one statement with its hypotheses. I searched GroupSchemesOverABase for a largest smooth subgroup and SchemeAndStackFoundations for density of separable points and found neither, so the gaps ask for nothing already supplied; `commonKernelHopfIdeal` and `exists_isMaximalTorus` are weaker than their gaps as the README says. See C02 for one use of a gap that can be dropped.

**Duplication.** Searched every roadmap on main and at the open heads for wound groups, the ring `L{τ}`, twisted or Ore polynomials and right division. Only PadicDifferentialEquationsAndRigidCohomology §RD.1.2 has a twisted polynomial ring, and it is the ring of a derivation, a different object. No declaration of `Suggested.lean` has the fully qualified name of a declaration in another roadmap.

Overlap check: read GroupSchemesOverABase, ReductiveGroups, ReductiveGroupsPartIII; nothing shared (unipotent groups, tori, radicals, quotients and reduced subgroups are cited from them, and none of them plans split or wound groups, `k{F}`-modules or forms of `𝔾_a`).

**Downstream use.**
- Downstream use: Oesterlé's criterion, 5 clauses: local field `K` of characteristic `p` → Mathlib `IsNonarchimedeanLocalField`, `CharP`; smooth unipotent `K`-group → Tau Ceti `smoothUnipotentCommHopfAlgProperty`; topology on `G(K)` → Tau Ceti `PointTopology.topology`; compact → Mathlib `CompactSpace`; wound → `IsWound`. Stated and elaborated.
- Downstream use: the split part of a smooth unipotent group (HeightsRationalPointsAndObstructions §3.3b), 5 clauses: closed subgroup → `TauCeti.HopfIdeal`; split → `IsSplit`; largest → `IsSplitPart`; wound quotient → `TauCeti.CommHopfAlgCat.coinvariants`, `IsWound`; scheme decomposition → tensor product of coordinate rings. Stated and elaborated.
- Downstream use: matrices over `L{τ}` with `τc = c^qτ` (DrinfeldModulesAndTModulesPartII), 3 clauses: the ring → Mathlib `SkewPolynomial L` with Tau Ceti `RingHom.powersMulSemiringAction (iterateFrobenius L p r)`; matrices → Mathlib `Matrix`; division and kernels → 2.1, 2.3. A scratch file with `Ring (Matrix (Fin d) (Fin d) (SkewPolynomial L))` under that action, and the relation `τ·c = c^(pʳ)·τ` as a `sorry`ed statement, elaborated with no further hypothesis.

Source independence: 12 passages compared with 5 sources, none shared (longest common run about ten words, in the Check of 6.4 against Con15 Example 3.8, a statement the mathematics forces); largest share Con15, 74 of 200 locators; contents compared with Con15: independent. Layers 7 and 8 have the scope of Con15 §4 and §5, in an order that 8.3's *Needs:* of 7.3 forces; Layers 1, 2, 4 and 9 have no counterpart there, and Layers 3, 5 and 6 draw as much on Mil15, Rus70 and Oes84.

Research link: the theory of Tits (1967), Oesterlé (1984) and Conrad (2015) that Conrad–Gabber–Prasad (2015) use for pseudo-reductive groups, Conrad (2012) for finiteness over function fields, and Rosengarten (2023) for permawound groups; Layer 2 serves Drinfeld modules (Poonen 2022). Rests on the README's references and Con15's introduction.

## Not verifiable

- CGP15, DG70, KMT74, Bor91, Ros57, Ros63, Ore33, Gos96, Tit67: recorded as uncertified and cited as attributions; not opened.
- Poo22 §3.1: only the heading and opening lines were read; Con12 and Mil15 15.60 and §13 j were outside the sample and not opened.
- Whether ownership conflicts with open pull requests beyond those whose roadmaps the search tool covers was not checked separately; the search covered main and the open heads it indexes.

## Source issues

- **Error** in ABCLNP26 at Remark 3.4, p. 15: the source says an Ore polynomial and its right multiple by `τ` have the same kernel, since Frobenius permutes each Galois-stable subspace; it should be the left multiple `τ·f`; affects nothing.
- **Misprint** in ABCLNP26 at Prop. 3.2, p. 14: the source says the subspaces in the bijection are linear over the field `F`; it should be linear over `𝔽_q`; affects a stated result.

## For the human reviewers

- Con15, the source cited most (74 of 200 locators), was read in the author's copy of 7 April 2014 held locally; the manifest says the published numbering was compared only through Prop. 1.7.
- Mil15 (40 locators) is a set of course notes, version 2.00, not a published book; its numbering is that of the notes.
- Layers 7 and 8 cover the same ground as Con15 §4 and §5; I judged the order forced and the rest of the organisation independent (see the line on source independence).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c9dacc2067a5f0c29e73f36070ebf0e73a03a88c", "job": "REV-PKG-AdditivePolynomialsAndWoundUnipotentGroups", "model": "fable", "worker": "chris-x55"} -->

<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26615#issuecomment-7478560240 -->
Review (claude) of f73e461

Verdict: needs_changes

**Source independence:** 13 passages compared with 5 sources, none shared; largest share Con15, 74 of 214 locators; contents compared with Con15: Layers 3, 5, 6, 7, 8 correspond in order to its §§1–5, the order being forced by the dependency lines (5.x needs 3.4–3.7, 6.2 needs 5.3, 7.3 needs 6.2–6.3, 8.3 needs 6.4 and 7.3), and Layers 3, 5, 6 carry material from Mil15, Rus70 and Oes84 that Con15 lacks, while Layers 1, 2, 4, 9 have no counterpart in it; judged independent, with the coincidence of scope of Layers 7 and 8 with §§4 and 5 reported to the human reviewers.

**Research link:** The headline targets are Tits' structure theory of unipotent groups over imperfect fields (Tits 1967), as published by Oesterlé (1984) and Conrad (2015); Conrad–Gabber–Prasad's pseudo-reductive groups and Conrad's finiteness theorems over function fields (2012) use it, and Rosengarten (2023) continues it. Rests on the README's sources Con15, Oes84, Con12, Ros23, which I read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) In 5.6 the group `k^×` does not act on `⊕ W_i` by `c ↦ c^(1 − pⁱ)`; the exponent is `p(1 − pⁱ)`

   An implementer who states the description `E(k, 1) ≅ (⊕_(i ≥ 1) W_i)/k^×` of the second bullet of 5.6 (README line 842, and the 5.6 statement in `design/plan.json`) will find that the stated map is not an action on `W`, so the quotient is not defined.

   The README's own first bullet gives the right formula. For `n = 1`, `U_1 = k^×`, `ρ⁽¹⁾ = ρᵖ`, and the action is `τ ↦ ρᵖ·τ·c⁻¹` modulo `F·k{F}`. Keeping the constant term `1` forces `c = ρᵖ`, and then the coefficient of `Fⁱ` is sent to `ρᵖ·aᵢ·ρ^(−p^(i+1)) = ρ^(p(1 − pⁱ))·aᵢ`. This multiplier lies in `kᵖ`, so it acts on `k/kᵖ` and on a `kᵖ`-complement `W_0`. The multiplier `c^(1 − pⁱ)` does not: for `p = 2`, `k = 𝔽_2(t)`, `W_0 = t·k²`, `c = t`, `i = 1`, it sends `t ∈ W_1` to `t⁻¹·t = 1 ∈ k²`, which is outside `W_0`; with the exponent `p(1 − pⁱ) = −2` it sends `t` to `t⁻¹ = t·(t⁻¹)² ∈ W_0`. This is also what Russell's action gives: he defines `ρ·τ = ρ⁽ⁿ⁾·τ·ε(ρ)^(−pⁿ)` on normalised `τ` (Rus70, after Theorem 2.5, p. 534; `Rus70` line 272), which for `n = 1` and `ρ = c` multiplies `aᵢ` by `c^(p(1 − pⁱ))`. The exponent printed in his example two lines later (`Rus70` line 277) is only partly legible in the text I read (a symbol stands before `(1 − pⁱ)`), so the witness is the computation, not that line.

   Smallest change: write "with `c` acting on `W_i` by `c^(p(1 − pⁱ))`" in 5.6 and carry the exponent into the plan's statement. The instance above (`p = 2`, `c = t`) would serve as a Check that tells the two exponents apart.

2. **F02** (P1) The nonsmooth converse of the Verschiebung criterion in 3.4 rests on a gap that nobody owns

   The fourth bullet of 3.4 states, for every commutative `k`-group `G`, that `G` is elementary unipotent exactly when `V_G = 0`. For nonsmooth `G` the direction "`V_G = 0` ⇒ elementary" is said to need the gap *witt-extensions*, and that gap is declared with no supplier (README line 1455, "no supplier"; `design/plan.json`, `gaps`, `"supplier": "none"`). So one half of a stated "exactly when" has no layer, no supplier section and no pinned declaration behind it. I searched the roadmaps on main and the open ones for the Witt extension `0 → 𝔾_a → W_2 → 𝔾_a → 0` and for extensions of subgroups of `𝔾_a` by `𝔾_a` and found no owner; FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 defines `V_G` but states no such splitting.

   Any of three changes makes the text sound. (a) Own it here: add to 3.4 the target "over a perfect field, a commutative extension of a closed subgroup `Q ⊆ 𝔾_a` by `𝔾_a` with zero Verschiebung splits" with a route, and delete the gap. (b) Name a supplier that agrees to carry it (the natural one is the roadmap that owns `V_G`) and record it in the README and the plan. (c) State the criterion as what the roadmap proves, "elementary ⇒ `V_G = 0`, and the converse for smooth `G`", and move the nonsmooth converse to the paragraph of the scope section that lists what has no owner. Nothing else in the roadmap consumes the nonsmooth converse (3.4's later bullets, 3.5 and 4.5 use only the smooth case), so (c) changes one sentence.

3. **F03** (P1) The general-`Z` rational-curve criterion of 6.5 rests on a gap that nobody owns

   The last bullet of 6.5 states that a smooth connected unipotent `U` has (S) exactly when the complement of a generically smooth closed subscheme `Z ⊊ 𝔸^d` maps dominantly to it, and derives this from the gap *bertini-lines*, declared with no supplier (README line 1449; `design/plan.json`, `"supplier": "none"`). As with R02, the statement is then unowned.

   The hyperplane case of the third bullet is proved inside the roadmap and is the only case 8.2 uses (Conrad makes the same remark before the proof of his Cor. 3.9: `Con15` line 757). So either state the Bertini statement as a target of 6.5 (it is self-contained: for `Z` generically smooth of codimension one, the tangent lines at smooth points and the lines through the non-smooth locus each form a family of dimension at most `2d − 3` in the `(2d − 2)`-dimensional space of lines), or name a supplier, or cut the last bullet and list it among the items without an owner.

4. **F04** (P2) "A normal subgroup with (W) of a smooth unipotent group with (S) is central" is false without smoothness of the subgroup

   The fifth bullet of 6.3 (README line 969, and the last clause of the 6.3 statement in the plan) carries no hypothesis on the subgroup, while the Conventions define (W) for every `k`-group and point out that `α_p` has it. Read as written the statement fails.

   In `U_3` with coordinates `(a, b, c)` and product `(a, b, c)(a′, b′, c′) = (a + a′, b + b′, c + c′ + ab′)`, let `N = {a = 0, bᵖ = 0, cᵖ = 0} ≅ α_p × α_p`. Conjugation by `(a′, b′, c′)` sends `(0, b, c)` to `(0, b, c + a′b)`, and `(c + a′b)ᵖ = 0`, so `N` is normal. `N(k[x]) = 0 = N(k)` since `k[x]` is reduced, so `N` has (W). Over `R = k[ε]/(εᵖ)` the point `(0, ε, 0)` and `(1, 0, 0)` have commutator `(0, 0, ε) ≠ 0`, so `N` is not central, and `U_3` is smooth with (S). The route given (density of `k_s`-points of the subgroup) uses smoothness, and the source assumes it: Oesterlé's algebraic groups are smooth (Oes84, V 4.2 b), p. 60; `Oes84` line 1940).

   Smallest change: "A smooth normal subgroup with (W) …", in the README and in the plan. `α_p × α_p ⊂ U_3` is the negative control; the plan's 6.3 has no test at present.

**Summary.** The design is mathematically careful and almost every Check I recomputed is correct, but four points need changes before it can be accepted. One stated formula is false (the action in the `n = 1` classification of forms of `𝔾_a`, 5.6), two declared gaps have no supplier, so the statements that rest on them are unowned (the nonsmooth Verschiebung converse of 3.4 and the general-`Z` criterion of 6.5), and one statement of 6.3 lacks a smoothness hypothesis without which it is false. There are also eight small corrections and three format notes, none blocking.

## C01 — The route of 8.3 cites 6.2 for a regular extension, where 6.3 is needed

In the route of 8.3 (line 1213) "(W) is preserved by 6.2" is applied to a regular extension `k′/k`. A regular algebraic extension is trivial, and 6.2 covers only separable algebraic extensions; the statement used is the third bullet of 6.3. Cite 6.3 there and add it to the `*Needs:*` line of 8.3 and to the plan's prerequisites.

## C02 — "The last bullet of 4.1" in 4.3 points at the wrong bullet

The fourth bullet of 4.3 (line 659) says the relative Frobenius gives a second route to "the last bullet of 4.1". The last bullet of 4.1 says a smooth connected subgroup of a split group need not be split; the Frobenius argument (Con15, Exercise U.8(ii)) proves the fourth bullet, the nonzero homomorphism to `𝔾_a`. Say "the fourth bullet".

## C03 — The scope section hands Conrad's pseudo-reductive corollaries to ReductiveGroups Layer 9D, which does not state them

"Pseudo-reductive groups and the consequences of this theory for them (Con15, Prop. 5.10, Cor. 5.12–5.13, Prop. 5.14): ReductiveGroups Layer 9D" (line 1326). Layer 9D of ReductiveGroups on main names the `k`-split unipotent radical only inside a source locator, has no statement about wound groups, `R_us,k` or `R_s,k`, and, being a supplier of this roadmap, cannot consume 6.6 or 8.4. Those four results therefore have no owner. Say so (move them to the paragraph of unowned items), or state them here as corollaries of 6.6, 8.3 and 8.4.

## C04 — FunctionFieldArithmetic is named as a user of `L{τ}`, and it has none

The consumers section (line 1299) and the scope section (line 1334) say FunctionFieldArithmetic uses `𝔽_q`-linear polynomials and `L{τ}` and owns Drinfeld modules. Its README on main contains neither a twisted polynomial ring nor Drinfeld modules; the only occurrence of the word is its own consumer line for DrinfeldModulesAndTModulesPartII. Keep DrinfeldModulesAndTModulesPartII (its Anderson `t`-modules are maps into `Mat_d(L[τ])`) and drop FunctionFieldArithmetic from both sentences and from the plan's `consumers`.

## C05 — In the isomorphism criterion of 5.5 the bound on `ρ` and the twist of `τ_1` are written in another convention than the rest of the README

"One may take `deg ρ ≤ pⁿ⁻¹`" (line 814) is Russell's degree of `ρ` as a morphism; everywhere else (1.5, 2.1, 2.3) `deg` is the degree in `F`, in which the bound reads `deg ρ < n`. In the same sentence `τ_1^(n − n_1)` is the coefficient twist `τ_1⁽ⁿ⁻ⁿ¹⁾` of the Conventions, not a power; the Check below it writes the twist correctly as `(1 + bF)⁽¹⁾`. Use the README's own notation for both.

## C06 — Gabber's route in 4.5 takes the `k`-span of `k̄`-points

"The `k`-span of the `g − 1` for `g ∈ G(k̄)`" (line 689) is not a subspace of `M_n(k)`. The source takes the `k̄`-span, which is defined over `k_s` by density of `G(k_s)` and descends to `k` by Galois stability (Oes84, V 4.1, p. 60). Say "the `k̄`-span …, which descends to a `k`-subspace `V`"; the descent uses the gap *separable-points-dense*, which the `*Needs:*` line of 4.5 should then list.

## C07 — Two `needs` sentences in the plan omit the part the roadmap consumes

For *radicals-separable* the plan's `needs` names only `R_u,k`, while 8.4 consumes the compatibility of the solvable radical `R_k` (the README's gap list and the plan's `detail` have both). For *maximal-smooth-subgroup* the `needs` asks for existence only, while 6.1 uses the compatibility with separable extensions. Since the `needs` sentence is what the supplier is told, make each say what the README's gap list says.

## C08 — The route for Tits' theorem in 3.4 uses that `G°` is unipotent without a provider

"A nonzero `φ : G° → 𝔾_a` exists, since `G°` is unipotent (ReductiveGroups Layer 5)" (line 473). Unipotence of a smooth connected commutative group killed by `p` over `k̄` is not in Layer 5; it follows from the decomposition into a torus and a unipotent group and the fact that a torus killed by `p` is trivial, which is Layer 4 material. Add the clause and the Layer 4 citation to the route and the `*Needs:*` line.

## N01 — The bold label "Lemma 5.7." in 8.2 names a target by the source's number; a mathematical name ("extensions of split unipotent groups by groups of multiplicative type split") would outlive the source.

## N02 — "No roadmap on main or in an open pull request plans …" in the scope section (line 1307) describes the state of the repository; "no other roadmap plans …" says the same without process words.

## N03 — In 8.3 the symbol `G_split` (largest normal smooth connected subgroup with (S′)) reuses the notation of 6.4 (largest closed subgroup with (S)); one clause saying that the two agree for unipotent `G` would spare the reader the check. In 3.4 "the integer `d_n` of 1.1" refers to a number 1.1 does not name.

## Questions for the author

- For R03: EtaleDualityAndPerverseSheaves and AlgebraicModuliForArithmeticGeometryPartII each state a Bertini lemma. I did not check whether either covers lines in affine space over a separably closed field of characteristic `p`; if one does, it is the supplier.
- 3.3 states that short exact sequences of elementary groups go to short exact sequences of modules, with no locator. It follows from the equivalence (monomorphisms are closed immersions and correspond to surjections); is a locator in DG70 intended?

## Verified sound

**Dependency check.** Output of the gate on the design README:

    candidate: AdditivePolynomialsAndWoundUnipotentGroups is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 250 edges, 0 problem(s)

No UPWARD or CYCLE line. All seven supplier roadmaps are on main.

**Elaboration.** Not available (this lane does not elaborate), and a design has no `Suggested.lean`; the padding probe and the `#check` comparison do not apply at this stage.

**Headline theorems** (from the Summary): the additive-polynomial criterion with `Hom(𝔾_aⁿ, 𝔾_aᵐ) = M_(m×n)(R{F})` (1.1, 1.3); Tits' split part and wound quotient (6.4); Tits' wound criteria and trivial torus actions (6.2, 6.5, 7.3); Oesterlé's compactness criterion (9.1). Each is stated in its layer with the hypotheses of the Summary.

**Adversarial table** (sampled targets, headlines, and targets a finding touches).

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 additive ⇔ p-polynomial when `p = 0` | `x^m`, `m = pᵉm′`; `x_1x_2`; `ℤ/4`, `x²`; `𝔽_2[ε]`, `εx³`; `ℤ/6` | coefficient of `x^(m−pᵉ)y^(pᵉ)` is `binom(m, pᵉ) ≡ m′` (Lucas), a unit; cross term `x_1y_2` has coefficient `1`; `2xy ≠ 0` in `ℤ/4`; `ε(x²y + xy²) ≠ 0`; no prime vanishes in `ℤ/6` | true; Checks true |
| 1.2 `ev(fg) = ev f ∘ ev g`, centralizer of `𝔽_q` | `F·a`; `𝔽_4`, `q = 4`; `r ∤ i` | `ev(F·a) = aᵖxᵖ = (ax)ᵖ`; `τω = ω⁴τ = ωτ`; `c^(pⁱ) = c` for a generator `c` iff `(q − 1) ∣ (pⁱ − 1)` iff `r ∣ i` | true |
| 1.4 primitives | `α_p`, `ℤ/p`, `μ_p` | `P = k·x` with `F·x = 0`; `P = k·x` with `F·x = x` (dimension 1 = `dim k{F}/k{F}(F − 1)`); `Δ(t − 1)` has the extra term `(t − 1) ⊗ (t − 1)` | true |
| 1.5 units of `k{F}` | `𝔽_p[ε]/(ε²)` | `(1 + εF)(1 − εF) = 1 − ε·εᵖF² = 1` | Check true |
| 2.1 division | `tF` by `F + t`; unit constant `u` | `t(F + t) − t² = tF`; left division needs `cᵖ = t`; `fᵢσⁱ(u)⁻¹Xⁱ·u = fᵢXⁱ` | true |
| 2.3 kernel correspondence | `V = 𝔽_q`; `𝔽_p·u`, `uᵖ − u = t`; Carlitz | `c_V = (−1)^(q−1)·(−1) = −1`, `e_V = x − x^q`; `u^(p−1) = 1 + t/u`, so the coefficient is `(1 + t/u)⁻¹ ∉ L`; kernel of `t + τ` is `x^(q−1) = −t` | true |
| 3.1 second linear structure | `α(x, y) = (x + yᵖ, y)` | `α(a·α⁻¹(x, y)) = (ax − (a − aᵖ)yᵖ, ay)` | true |
| 3.4 extension by `𝔾_a` splits ⇔ killed by `p` | `W_2`; coboundary `δg`; `C_(pᵉ)` | `Σ_(0<m<p) δg(mx, x) = g(px) − p·g(x) = 0`; `Σ_(0<m<p) C_(pᵉ)(mx, x) = (p^(pᵉ) − p)/p = p^(pᵉ−1) − 1 ≡ −1`; for `W_2`, `r_p = −1` and `p·(x, 0) = (0, xᵖ)`; degree-one cocycle `ax + bx′` forces `a = b = 0` | true |
| 3.4 quotients of vector groups | `H = α_p`, `ℤ/p`, `𝔾_a` | `t = 1, 1, 0`; kernel and image of `𝔾_aⁿ → U(K)` recomputed through the equivalence, no Verschiebung needed | true |
| 3.4 Verschiebung criterion | `μ_p`, `𝔾_m`, `ℤ/ℓ` | `V` is an isomorphism, the identity, multiplication by `p`: none zero, none elementary | true; nonsmooth converse unowned (R02) |
| 3.6 Tits' lemma | `n = 1`; `f = yᵖ − x + axᵖ` | principal part `yᵖ + axᵖ` has no zero; after `h`, `yᵖ + x^(p²)` vanishes at `(1, −1)`, also for `p = 2` | true |
| 4.1 (S) | `𝔾_m`, `α_p`, trivial group | not unipotent; not smooth; `n = 0` allowed | true |
| 4.3 Frobenius twist | Rosenlicht | `(y + a^(1/p)x)ᵖ = x`; twist `(y + ax)ᵖ = x` | true |
| 5.1 (W) examples | Rosenlicht; conic `p = 2`; Oesterlé's two groups | `∂/∂x = 1`; `x − ax² = t²/(t² − a)² = y²`; kernels `α_p` and `ℤ/p`; `x^(p²) + tᵖy^(p²) + tzᵖ = 0` forces `z = 0` then `x = y = 0`; `z = 0` subgroup is `≅ 𝔸¹` over `k̄` | true |
| 5.5 isomorphism and triviality criteria | `(F², 1 + bᵖF)`; `(F, 1 − aF)`; `Θ(Fⁿ, τ)` | `u = yᵖ − bx` gives `uᵖ = x`, `yᵖ = u + buᵖ`; `c − acᵖF` has coefficients in `kᵖ` only if `a ∈ kᵖ`; `u = y^(pⁿ⁻¹) − Σ aᵢx^(pⁱ⁻¹)` gives `(Fⁿ⁻¹, τ)` | true; notation C05 |
| 5.6 `E(k, 1)` | `p = 2`, `k = 𝔽_2(t)`, `W_0 = t·k²`, `c = t` | README exponent: `t ↦ 1 ∉ W_0`; correct exponent: `t ↦ t⁻¹ ∈ W_0` | **false: R01** |
| 5.7 `H¹(k, G) = k/(f(k) + k^(pⁿ))` | `(F⁰, 1)`, `(F, 1)`; sequence `0 → G → 𝔾_a² → 𝔾_a → 0` | `k/(k + k) = 0`; cokernel of `(x, y) ↦ y^(pⁿ) − f(x)` on `k`-points | true |
| 6.1 cckp | `U_3`, `ℤ/p`, commutative killed by `p` | `Z`, `1`, `U` | true |
| 6.3 normal wound subgroups central | `α_p × α_p ⊂ U_3` | normal, (W), commutator `(0, 0, ε) ≠ 0` | **false as written: R04** |
| 6.4 split part | preimage of Rosenlicht in `U_3`; `ℤ/p` | commutator `ab′ − a′b = uᵖu′ − u′ᵖu ≠ 0` over `k̄`, so no homomorphic section; `G_split = 1` | true |
| 6.5 points criteria | `𝔾_m`; `ℤ/p`; Rosenlicht over `k((T))` | `T ∈ k((T))^× ∖ k[[T]]^×`; `𝔽_p` on both sides; a pole of `x` forces `y_0ᵖ = −a·x_0ᵖ` | true; last bullet unowned (R03) |
| 6.6 examples (Gabber) | cocycle into `C_−` | `Xᵖ + aYᵖ = xᵖx′ − x′ᵖx = −X` using both equations of `G` | true |
| 7.2 non-linear action | `t·(x, y) = (tx, (tᵖ − t)xᵖ + ty)` | `s·(t·v)` has second entry `((st)ᵖ − st)xᵖ + sty`; conjugate by `α` is `(tx, ty)` | true |
| 8.1 (W′) | `𝔾_m`; norm-one torus over `ℝ` | `x ∈ 𝔾_m(k[x, 1/x]) ∖ 𝔾_m(k)`; anisotropic | true |
| 8.2 split solvable groups | `𝔾_a`, `𝔾_m` torsors over `𝔸¹`, `𝔸¹ ∖ 0` | Picard groups of `k[x]`, `k[x, 1/x]` vanish | true |
| 8.3 structure theorem | perfect `k`; `Res_(k′/k) 𝔾_m` | `T_split ⋉ U` normal since `T` is commutative; `G_split = 𝔾_m`, quotient of dimension `p − 1` | true; route C01 |
| 9.1 compactness | `𝔾_a`; Rosenlicht with `a = t` over `𝔽_q((t))`; `𝔾_m` | `K` not compact; `yᵖ + txᵖ` has no zero since `t ∉ Kᵖ`; `K^×` not compact | true |
| 9.2 global fields | `{yᵖ = x − txᵖ}` over `𝔽_p(t)` | wound over `K`, hence at every `K_v` by 6.3 | true, conditional on *completion-separable* |

**Sources, the seeded sample.** All fifteen sampled targets were checked at their locators in the cached texts: 1.1 (Con15 Def. 1.5, Prop. 1.6, Exercise U.2), 1.2 (Con15 U.2(iii); Mil15 Example 15.40 and (108); Rus70 §2, p. 530; Poo22 §3.1; ABCLNP26 Def. 3.1), 1.4 (Mil15 (106)–(107); Con15 proof of Prop. 4.1), 3.1 (Con15 Def. 1.1, Example 1.2 and the paragraph after it), 3.4 (Con15 Lemma 1.14 and its proof, proof of Lemma 1.9, Cor. 2.8; Mil15 Remark 15.47, Cor. 13.55, Prop. 15.50, Cor. 15.51, Prop. 15.52, Prop. 16.10, Cor. 16.11; Ros23 Prop. 2.4 and the proof of Prop. 2.5; Oes84 V 4.1 c)), 4.1 (Con15 Lemma 1.9; Mil15 Def. 15.55, 15.59, Prop. 15.24), 4.3 (Oes84 V 2.2; Mil15 15.57; Con15 U.8), 5.1 (Con15 Def. 2.1 and after, Remark 2.3, Examples 1.4, 2.4, Remark 3.6, Lemma 5.2; Oes84 V 3.1, 3.4–3.5; Mil15 15.62, 15.65; Con12 after Def. 7.1.1), 5.4 (Mil15 15.52–15.53, 15.57), 5.7 (Rus70 Lemma 1.2, Prop. 4.1 and p. 538), 6.1 (Oes84 V 3.2; Con15 Def. 3.1 and after, U.10(ii)), 6.4 (Oes84 V 5, V 7 b); Con15 Theorem 3.7, Example 3.8; Mil15 15.67), 8.2 (Con15 Remark 3.10, Cor. 5.9, Cor. 3.11, Lemma 5.7), 9.1 (Oes84 VI 1, pp. 63–64; Con15 Remark 3.5), 9.2 (Oes84 VI 2.1, p. 64, and V 1.2). Theorem numbers, printed pages and hypotheses agree. R01 was found outside the sample, by recomputing 5.6 from the action Rus70 displays. Printed pages of Oes84 were read from the running heads (file page 47 is printed page 58). The author flagged no locator as unverified.

**Library declarations opened at the pins** (file names under the pinned Mathlib and Tau Ceti). Mathlib: `SkewPolynomial` (`Algebra/SkewPolynomial/Basic.lean`, an abbreviation for `SkewMonoidAlgebra R (Multiplicative ℕ)`; no division), `frobenius`, `iterateFrobenius` (`Algebra/CharP/Lemmas.lean`, under `ExpChar R p`), `Bialgebra.IsPrimitiveElem` (`RingTheory/Bialgebra/Primitive.lean`), `FormalGroup.𝔾ₐ` (`RingTheory/FormalGroup/Basic.lean`), `Algebra.IsTranscendentalSeparable` (`FieldTheory/TranscendentalSeparable.lean`; every essentially finitely generated intermediate field separably generated), `IsNonarchimedeanLocalField` (`NumberTheory/LocalField/Basic.lean`), `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete` (`RingTheory/Smooth/AdicCompletion.lean`), `GaloisField`, `LaurentSeries`, `Polynomial.card_roots'`. Tau Ceti: `RingHom.powersMulSemiringAction`, `TauCeti.OreExtension.skewPolynomialEquiv` (`Algebra/OreExtension/SkewPolynomial.lean`), `natDegree` (zero at `0`), `leadingCoeff`, `natDegree_mul`, `coeff_mul_degree_add_degree`, `isDomain` (`Algebra/OreExtension/Degree.lean`), `AddSubgroup.additivePolynomial`, `aeval_additivePolynomial_add`, `separable_additivePolynomial` (`Algebra/Polynomial/AdditivePolynomial.lean`), `PowerSeries.subst_X_add_X_eq_add_iff` and `…_of_natCast_eq_zero` (`RingTheory/FormalGroup/AdditiveSeries.lean`), `FormalGroupHom`, `comp`, `toIso`, `FormalGroupIso.isUnit_coeff_one` (`RingTheory/FormalGroup/Hom.lean`), `IsAddCocycle₂`, `lazardGcd`, `lazardCocycle`, `existsUnique_eq_smul_lazardCocycle` (`RingTheory/FormalGroup/SymmetricCocycle/`), `TauCeti.AdditiveGroup.groupScheme` (`Algebra/AlgebraicGroup/AdditiveGroup/Scheme.lean`; the module version is `Spec Sym(M)` with points `M →ₗ A`, which matches the Conventions' `Sym(W^∨)`), `AlphaP`, `relativeFrobeniusGrpHom`, `FiniteTypeCommHopfAlgCat`, `smoothCommHopfAlgProperty`, `smoothUnipotentCommHopfAlgProperty`, `CommHopfAlgCat.image`, `derivedDefiningIdeal`, `unipotentRadical`, `solvableRadical`, `torusCommHopfAlgProperty.linearlyReductive`, the `UpperUnitriangular` namespace, `Unipotent/SemidirectProduct.lean`, `Center/`, `Derived/FreeBaseChange.lean`. All exist. No statement of this roadmap duplicates one of them: the library has no division in skew polynomial rings, no p-polynomial criterion in several variables, and nothing on wound groups.

**Cross-roadmap citations resolved on main.** ReductiveGroups: 'Three synchronized models', Layers 0–5, 7, 9D, 'Native unipotent radical', and in Layer 5 the central series with quotients in `𝔾_a` and the bullet 'Radical descent and quotient comparison' (separable algebraic only, as the README says). ReductiveGroupsPartII: RG2.0.1, RG2.0.2 with *points-locally-compact-hausdorff*, *points-topological-group*, *smooth-morphism-open-map*, RG2.0a.1–2. SchemeAndStackFoundations §§0.9, 0.11, 0.29, 1.15, 1.24, 2.6, 2.9, 2.10, 2.11. GroupSchemesOverABase §§3.5, 4.5, 4.6. FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 (`VF = [p] = FV`). GlobalFields §2.1. AnabelianGeometryAndNonabelianChabauty, Layer 2, the named heading, (a). BordismFormalGroups §§1.1, 1.4; FunctionFieldArithmetic §3.1; HeightsRationalPointsAndObstructions §3.3b. All exist with the content claimed, except as C03 and C04 say.

**Declared gaps.** The six gaps with suppliers are stated precisely in the README, each asks for something its supplier lacks today (searched in the supplier and across the roadmaps: no generated-subgroup construction, no density of `k_s`-points, maximal tori only over algebraically closed fields in Layer 7, radicals only under separable algebraic extensions, no largest smooth subgroup, no separability of `K_v/K`), and the slugs agree between README and plan. The two without suppliers are R02 and R03. An acceptance would be conditional on the six.

**Duplication and ownership.** Searched by object (wound, twisted and skew polynomial, right division, elementary unipotent, p-polynomial, forms of `𝔾_a`, anisotropic torus, Witt extension) in the roadmaps on main and at the heads of the open pull requests. No second owner: other roadmaps use `SkewPolynomial` or `L[τ]` as carriers (QuantumGroups, SpeciesAndHereditaryArtinianRings, DrinfeldModulesAndTModulesPartII) without planning division or the kernel correspondence, and wound groups appear only as a remark in HeightsRationalPointsAndObstructions.

Overlap check: read LubinTateFormalModulesAndQuasiCanonicalLifts, GroupSchemesOverABase, ReductiveGroups; nothing shared (LubinTate owns coefficient-ring actions on formal group laws, not `End` of the additive law; the other two are cited as suppliers for everything of theirs that is used).

**Organisation.** No sentence says the roadmap follows a source and no layer is named after a chapter. See the line on source independence for the comparison with Con15.

**Copyright and wording.** Thirteen passages compared with the sources at their locators (3.1 with Con15 Def. 1.1 and Example 1.2; the route of 3.2 with the proof of Con15 Prop. 1.7; 3.7 with Con15 Prop. 1.15; 5.2 with Con15 Example 2.5; the Check of 6.4 with Con15 Example 3.8; the Check of 7.2 with Con15 §4; the route of 8.1 with Con15 Remark 2.2; 2.3 with ABCLNP26 Prop. 3.2 and Remark 3.4; 3.3 and the Verschiebung bullet of 3.4 with Mil15 15.41–15.47; the route of 4.5 and of 9.1 with Oes84 V 4.1 and VI 1; 5.7 with Rus70 Prop. 4.1). None reproduces a source sentence; the longest run of shared words I found is about ten, in a statement the mathematics forces ("`Z` is the centre of `U` and `U/Z` is commutative"). The worked examples are Conrad's, Oesterlé's and Russell's, each cited at the Check and each with a computation of the README's own.

Source independence: 13 passages compared with 5 sources, none shared; largest share Con15, 74 of 214 locators; contents compared with Con15: Layers 3, 5, 6, 7, 8 correspond in order to its §§1–5, the order being forced by the dependency lines (5.x needs 3.4–3.7, 6.2 needs 5.3, 7.3 needs 6.2–6.3, 8.3 needs 6.4 and 7.3), and Layers 3, 5, 6 carry material from Mil15, Rus70 and Oes84 that Con15 lacks, while Layers 1, 2, 4, 9 have no counterpart in it; judged independent, with the coincidence of scope of Layers 7 and 8 with §§4 and 5 reported to the human reviewers.

Research link: The headline targets are Tits' structure theory of unipotent groups over imperfect fields (Tits 1967), as published by Oesterlé (1984) and Conrad (2015); Conrad–Gabber–Prasad's pseudo-reductive groups and Conrad's finiteness theorems over function fields (2012) use it, and Rosengarten (2023) continues it. Rests on the README's sources Con15, Oes84, Con12, Ros23, which I read.

Downstream use: Tits' structure theorem (6.4, Summary), 7 clauses: smooth unipotent `k`-group → `TauCeti.FiniteTypeCommHopfAlgCat` with `smoothUnipotentCommHopfAlgProperty`; closed normal subgroup → Hopf ideals, ReductiveGroups Layer 3; (S) → Conventions with `TauCeti.AdditiveGroup` and the quotients of Layer 3; (W) → Conventions with the points functor of ReductiveGroups Layer 0; `G/G_split` → ReductiveGroups Layer 3; isomorphism of `k`-schemes → the group-object model of ReductiveGroups Layer 0; separable extension → Mathlib `Algebra.IsTranscendentalSeparable` with base change of Layer 0.

Downstream use: Oesterlé's criterion (9.1), 5 clauses: `K` → Mathlib `IsNonarchimedeanLocalField` with `CharP K p`; smooth unipotent `K`-group → as above; topology on `G(K)` → ReductiveGroupsPartII RG2.0.1; compact → Mathlib `CompactSpace`; (W) → Conventions.

Downstream use: `Hom(𝔾_aⁿ, 𝔾_aᵐ) = M_(m×n)(R{F})` (1.3), 4 clauses: `R` with `CharP R p` → Mathlib; `R{F}` → Mathlib `SkewPolynomial` with Tau Ceti `RingHom.powersMulSemiringAction (frobenius R p)`; `𝔾_aⁿ` over `R` → `TauCeti.AdditiveGroup.groupScheme`; homomorphisms and composition → Hopf algebra maps, ReductiveGroups Layer 0, with the order fixed by the witness `F·a ↦ aᵖxᵖ` of the Conventions.

## Not verifiable

- CGP15, DG70, KMT74, Bor91, Ros57, Ros63, Ore33, Gos96, Tit67: recorded as uncertified and cited as attributions only; not opened. Every statement they are attached to is also certified from a text I read.
- Mil15 was read in the course notes v2.00; the numbering of the published book was not compared (the manifest says so).
- Oes84 was read through optical recognition of a scan; a few lines of V 5 and V 7 b) are illegible in it, and for those the statement was checked against Con15 Theorem 3.7 and Mil15 15.67 instead.
- Elaboration: not available in this lane.

## Source issues

- **Misprint** in ABCLNP26 at Proposition 3.2 (arXiv v1): the source says the bijection is onto the finite-dimensional subspaces linear over the field `F`; it should be the `𝔽_q`-linear subspaces, as its own proof sketch uses; affects nothing.
- **Misprint** in Mil15 at Proposition 15.52 and the proof of Theorem 15.46 (notes v2.00, pp. 264–265): the source says "commutative commutative" and writes modules over `k[M]`; it should be one "commutative" and `k[F]`; affects nothing.

## For the human reviewers

- **Scope.** Tit67 (Tits' Yale lecture notes, unpublished) is the origin of most of Layers 3–7; it is cited as attribution only, and each statement is certified from Oes84, Con15 or Mil15.
- **Arrangement.** Layers 3, 5, 6, 7, 8 follow Con15 §§1–5 in order; I found the order forced by the dependency lines, and Layers 7 and 8 have the same scope as §§4 and 5.
- **Licence.** Mil15 is the author's course notes (v2.00), Oes84 a scan held locally; both recorded as operator-local in the manifest.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f73e461d9e3f922253dd01ad1755189505208fc8", "job": "REV-DESIGN-AdditivePolynomialsAndWoundUnipotentGroups", "model": "fable", "worker": "chris-x26"} -->

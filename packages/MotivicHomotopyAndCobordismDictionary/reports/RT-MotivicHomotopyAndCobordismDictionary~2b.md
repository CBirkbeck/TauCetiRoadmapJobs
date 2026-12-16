<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35654#issuecomment-7760030501 -->
Red team round 2 pass b (claude) of 2a11498

Verdict: needs_changes

**Source independence:** 12 passages compared with 9 sources (Lev02 §3 and Theorem 3.6; Vis19 Definition 2.1, (EXCI) and Definition 2.4; Vis24 §3.2; Hoy15 §2.1 and Lemma 2.2; SO12 Definition 5.5; PPR08 Definition 1.2.1; BH21 Proposition A.2; Rob15 Definition 5.10; NSO09 §10), none shared beyond formulae and the hypothesis lists of definitions; largest share Lev02, 23 of 206 source citations in the body; contents compared with Lev02 (§§1–6): independent (0.1, 0.2, 1.1 and 1.2 meet its §§1, 2, 3 and 5 in the order the needs lines 0.2 → 1.1 → 1.2 force; 0.3–0.5, Layer 2 and Layers 3–12 have no counterpart, and its §§4 and 6 are absent).

**Research link:** Layers 0–2 are the setting of Vishik (2024) and Du–Vishik (2025); Layers 5–12 that of Röndigs–Spitzweck–Østvær (2024), Fasel (2025) and Lange–Schreieder (2025). Rests on the README's Downstream consumers; of these I read only Vis24 (§§1, 3.2).

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route for homotopy invariance of GW^[n] in 9.2 (ii) rests on homotopy invariance of the triangular Witt groups of regular schemes, which no target, supplier section or pinned declaration provides

   An implementer of 9.2 (ii), an item marked "owned here", is told to combine two statements by
   Karoubi's fundamental theorem: the one for K-theory, which SchemeKTheoryOperations §5.2 supplies,
   and "the statement … for the triangular Witt groups of regular schemes" (line 1268), which is
   named in prose only, with no locator and no owner. It is a theorem of its own: Schlichting's proof
   of Theorem 9.8 takes it from the literature (Sch17 line 4095–4096, p. 82: K-theory by Quillen,
   Witt groups by a theorem of Balmer), and it is false without regularity, so it cannot be absorbed
   into the formal part of the argument. I searched the roadmaps on main and the open heads for
   triangular or derived Witt groups of schemes and for homotopy invariance of Witt groups: the only
   hits are the dg-categorical triangle and periodicity of GeometryOfNumbersAndQuadraticArithmetic
   §6.10 (which 9.2 already cites, and which says nothing about 𝔸¹) and a Check on the unramified
   Witt group of the affine line over a field in QuadraticFormInvariantsPartII. Neither pinned library
   has Witt groups of schemes. The needs line of 9.2 lists nothing that gives it.

   The smallest repair: state it in 9.2 as a target of its own, since the scope section already says
   that 9.2 "owns the geometric theorems": for X regular, Noetherian and separated with 1/2 ∈ Γ(X, O_X)
   and every m, the negative homotopy groups GW^[n]_(−i)(X) (the triangular Witt groups W^(n+i)(X)) map
   isomorphically to those of X × 𝔸¹; give it the locator that Sch17's proof of Theorem 9.8 names
   (I did not open that paper, so I do not write its number here), and let (ii) cite the new item.
   On the instance that separates the two halves, X = Spec k: the K-theory half is K_i(k) ≅ K_i(k[t])
   from §5.2, and the Witt half is W(k) ≅ W(k[t]), which is exactly the statement now missing.

One finding (P2), one small correction, two format notes. Both findings of round 1 are repaired and
the repairs introduced no error. The README (2152 lines), `Suggested.lean` (66 lines) and the four
units under `additions/` were read in full.

## Round 1: finding by finding

| round-1 remark | state at this head | witness |
|---|---|---|
| pass a, finding 1 (P2): the height-ideal theorem carried two unneeded hypotheses | repaired | 2.1 (i) now opens "Let R be a commutative ring and F a commutative formal group law over R"; the Lean signature is `{R} [CommRing R] {p} (hp : p.Prime) (F : FormalGroup R) [F.IsComm] (n : ℕ)`; the overview headline agrees. The route was rechecked at the pins: `FormalGroup.map_arakiCoeff` has no hypothesis, `FormalGroup.arakiCoeff_eq_coeff_sub_sum` needs `[F.IsComm]` and `hp` only, and `FormalGroup.heightIdeal_succ_eq_sup_of_sub_mem` asks exactly for `v − c_n ∈ I_n`, which the induction hypothesis I_n = J supplies. |
| pass b, finding 1 (P2): f_♯ for smooth, non-separated f | repaired | 3.2: "For f smooth and separated, S′ is an object of Sm_S (it is Noetherian, so f is of finite type)"; the same qualifier stands in 3.2 (iii), 3.3 (iii), 6.3 (twice) and 12.1 (iv). The new Check (doubled-origin line over 𝔸¹_k) is true. |
| pass a, C01 (descent of K cited to the criterion) | repaired | 9.1 (ii) cites SchemeKTheoryOperations §4.2 and §4.4; both sentences used are in those sections on main. |
| pass a, C02 (docstring promised coefficient rings) | repaired | "Their coefficient rings `BP_*/I(m)` and `K(p, m)_*` are not declared either; only the height-ideal theorem behind `I(m)` is stated here." |
| pass a, C03 and pass b, C01 (source of the height-ideal theorem) | repaired | docstring: "recalls these ideals). The general statement is the roadmap's own"; 2.1 (ii) cites Vis24 §3.2 (p. 7), where I(m) = (v₀, …, v_(m−1)) stands (Vis24 line 300). |
| pass a, C04 (comparison of models without a locator) | repaired | the Check of 3.2 cites Rob15 Theorem 5.2 and the paragraph after its proof (p. 98); read at Rob15 lines 4525–4542. |
| pass a, C05 | repaired with pass b, finding 1 | as above. |
| pass a, C07 (volume of Lev02) | repaired | "Proceedings of the ICM 2002 (Beijing)", no volume. |
| pass b, C02 (Mishchenko's series in a contract line) | repaired | "universality of the Lazard ring and the invariant differential". |
| pass a, N01; pass b, N02; pass a, N03 | applied | "Used from §…"; 12.3 cites "Proposition 4 and the Remark after its proof"; the 𝔾_m Check of 2.1 (a₀ = 2, a₁ = 1, expansion fails at x³) recomputed and true. |
| pass a, C06 and pass b, N01 (ids shared with another package) | nothing to edit | see N01 below. |
| pass a, N02; pass b, N03 | declined as matters of taste | no objection. |

## C01 — Rob15 Corollary 5.9 is cited three times for the comparison of SH(S) with the model-categorical stable category, and it states the unstable pointed comparison

In the last Check of 6.4 (line 1018), in the last Check of 10.1 (line 1362) and in "Not stated"
(line 1791), Corollary 5.9 is the locator for "the model-categorical SH(S) has an equivalent
homotopy category" and for transporting PPR08's commutative symmetric ring spectrum MGL. Corollary
5.9 (Rob15 lines 4642–4649, p. 101) identifies the pointed unstable H(S)_∗ with its smash product
with the Morel–Voevodsky pointed model category; a reader who opens it finds no spectra. The
stable statement is Rob15 Theorem 4.29 (p. 95, symmetric spectra in a model category against the
formal inversion of a symmetric object) applied in the paragraph after Definition 5.10 (p. 101,
"recovers the classical definition"). Replace the locator in the three places, in the reference
entry and in the manifest. Corollary 5.9 is the right locator in one place where it is not used:
the Check of 3.2 that compares the homotopy category of H•(S) with the pointed category of
SchemeKTheoryOperations §6.9.

## N01 — The three ids added to EnhancedDerivedSheaves are also added, for other sections, by the PresentableNCategories package

§E0.9, §E5:presentability.7 and §E5:presentability.8 are free on main; the open pull request of
PresentableNCategories adds different sections under the same ids. The second to merge renumbers
its addition and its citations.

## N02 — 2.1 (iv) cites the finite-height lemma for I(∞)

"In Hazewinkel's generators I(∞) is (p, t₁, t₂, …)" names
`TauCeti.heightIdeal_hazewinkelIntegralFormalGroup`, which is stated for 0 < n < ∞; the union is
`TauCeti.iSup_heightIdeal_hazewinkelIntegralFormalGroup`, in the same file.

## Dependency check

    depcheck: 36 roadmaps, 141 edges, 0 problem(s)

No UPWARD or CYCLE line. The roadmap stands directly after MotivesAndAlgebraicCycles in the merge
order; all ten supplier roadmaps are on main.

## Supplier citations

"read" means the body was opened in this round and the statement used was found; "heading" means
the section was found under that id and title, and for EnhancedDerivedSheaves that every italic
name the README attributes to it occurs in it (checked mechanically, then by eye for the three
names whose first occurrence is elsewhere: *operadicAlgebras*, *PrL*,
*dgNerve_shift_cone_comparison*).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 3.2 | EnhancedDerivedSheaves §E0.5, §E0.8 | yes | yes | heading; *presheaf_isPresentable*, *isPresentable_iff_accessibleLocalization*, *presentable_universe* in §E0.8 |
| Conventions, 3.2, 11.1 | GeneralizedCohomology §2.11 | yes | yes | heading; body as round 1 |
| 0.1, 4.2 | AlgebraicVectorBundles §4.2 | yes | yes | heading (relative Spec as a right adjoint) |
| 0.2 | BordismFormalGroups §1.2, §1.3 | yes | yes | heading |
| 0.3, 1.1 | SchemeAndStackFoundations §5.1–§5.7, §5.13 | yes | yes | headings; each title is the item the README names |
| 0.3, 9.1, 9.2, 10.2 | SchemeKTheoryOperations §5.2, §5.5 | yes | yes | heading |
| 0.5 (Check) | MotivesAndAlgebraicCycles §0.5 | yes | yes | heading |
| 2.1 | BordismFormalGroups §1.5, §5.1 | yes | yes | heading |
| 3.1, 4.1 | SchemeAndStackFoundations §2.12, §2.13 | yes | yes | heading |
| 3.1, 3.2, 5.1 | EnhancedDerivedSheaves §E2.7 | yes | yes | read: sheaves of spaces are the localization at covering sieves (not hypercomplete), which is the notion 3.1 (ii) characterises |
| 3.2, 6.1 | EnhancedDerivedSheaves §E0.3 | yes | yes | heading |
| 3.2, 3.3, 6.1, 6.2, 7.3, 11.1, 12.3 | EnhancedDerivedSheaves §E3.2 | yes | yes | all four names there |
| 3.2, 11.1 | EnhancedDerivedSheaves §E5:abstract.3 | yes | yes | read: tensor-compatible localization, relative adjunctions |
| 3.2, 6.4, 11.1, 12.2 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | names there |
| 3.2, 4.3, 9.1, 10.2 (Checks) | SchemeKTheoryOperations §6.9 | yes | yes | read: pointed A¹-homotopy category and infinite Grassmannian for regular Noetherian separated S |
| 3.3, 11.1 | EnhancedDerivedSheaves §E5:presentability.7 | addition | yes | unit read in full |
| 3.3, 6.1–6.4, 11.1 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | read: *spectra* as the limit of the Ω-tower; *tensorInversion* asserts the telescope only under the cyclic-permutation hypothesis, which 6.4 (i) and 11.1 supply |
| 4.3 | SchemeAndStackFoundations §4.14 | yes | yes | heading |
| 6.3 | EnhancedDerivedSheaves §E0.4 | yes | yes | heading |
| 6.4 | EnhancedDerivedSheaves §E3.3 | yes | yes | *exact_preservesColimits_iff_coproducts* there |
| 6.4, 8.1 | EnhancedDerivedSheaves §E5:abstract.4 | yes | yes | read: exactness in each variable is its hypothesis; SH(S) has it |
| 6.4, 12.1 | EnhancedDerivedSheaves §E0.9 | addition | yes | unit read in full |
| 8.1, 11.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | *operadicAlgebras*, *commutativeAlgebras* provided there |
| 9.1 | EnhancedDerivedSheaves §E0.5 | yes | yes | read: the section "E0.5 Coherent nerves, Cat∞ and Spaces" records the locally Kan coherent-nerve theorem and the Kan-space instance *Spaces* (supplied through BordismFormalGroups F6.5), which is what turns the strict presheaf X ↦ K(X) of Kan complexes into a presheaf of spaces |
| 9.1 | SchemeKTheoryOperations §1.6, §2.1, §4.12 | yes | yes | heading |
| 9.1, 9.2 | SchemeKTheoryOperations §4.2, §4.4 | yes | yes | read: the excision sentence is in §4.2, the Nisnevich descent equivalence for finite-dimensional Noetherian X in §4.4 |
| 9.2 | GeometryOfNumbersAndQuadraticArithmetic §6.4, §6.8a | yes | yes | heading |
| 9.2, 10.3 | GeometryOfNumbersAndQuadraticArithmetic §6.10 | yes | yes, except S01 | read: items 6.10.1 (triangle GW^[r] → K → GW^[r+1], 2 invertible) and 6.10.2 (GW^[r+4] ≃ GW^[r]); nothing on 𝔸¹ |
| 9.2 | HermitianKTheoryOfPoincareCategories §0.2, §0.5 | yes | not compared | heading only |
| 9.2, 10.3 (Checks) | QuadraticFormInvariants §4A | yes | yes | heading; `TauCeti.WittGrothendieckRing` at the pin |
| 11.1, 11.2 | MotivesAndAlgebraicCycles §4.6, §4.9, §4.11 | yes | yes | read: unbounded DM_eff with compact generation; cancellation for R-coefficients over perfect k, on the compact subcategory too; cyclic condition and DM_gm |
| 11.1, 11.2 | MotivesAndAlgebraicCycles §4.4, §4.12, §4.18 | yes | yes | heading |
| 11.1, 11.2 | MotivesAndAlgebraicCycles §4.21 | addition | yes | unit read in full; Layer 4 on main ends at 4.20 |
| 12.1–12.3 | EnhancedDerivedSheaves §E5:presentability.8 | addition | yes | unit read in full |
| addition §E0.9 | EnhancedDerivedSheaves E0.2, §E0.4, §E0.6 | yes | yes | *stable_suspension_loop*, *stable_fibre_cofibre*, *stable_exact_iff* in §E0.4; *dgNerve_shift_cone_comparison* in §E0.6 |
| addition §E5:presentability.7 | EnhancedDerivedSheaves §§E0.3, E0.4, E3.2, E5:abstract.2–.3, E5:presentability.2 | yes | yes | |
| addition §E5:presentability.8 | EnhancedDerivedSheaves §§E0.4, E0.9, E3.2, E5:presentability.2 | yes / addition | yes | |
| addition §4.21 | MotivesAndAlgebraicCycles §§4.2, 4.3, 4.6, 4.9, 4.12 | yes | yes | §4.9's "on the unbounded compact subcategory" is what (iv) extends |
| addition §4.21 | EnhancedDerivedSheaves §§E1.3, E3.2, E5:abstract.3, E5:presentability.1 | yes | yes | §E5:abstract.3 has the monoidal model localization with pushout-product and unit axioms |

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `heightIdeal_eq_span_arakiCoeff`, 2.1 (i) | n = 0; n = 1; 𝔾_m over ℤ, p = 2; the induction step in general | I₀ = ⊥ = span ∅; I₁ = (p) = (a₀); a₁ = coefficient of x² in x²/(1 + 2x) = 1, (2, 1) = ℤ = I₂; step: over R/I_n the p-series is a series in x^(pⁿ), then in x^(p^(n+1)) once c_n is killed, so I_(n+1) = I_n + (c_n) and a_n ≡ c_n | true as typed | none |
| 2.1 Check, p = 2 | F_BP to degree 3 from log x = x − (v₁/2)x² + 0·x³ | degree-3 part 4ℓ₁²xy(x + y) = v₁²(x²y + xy²); x⁴-coefficient of [2]: 4·v₁·v₁² + v₂ | agrees | none |
| 2.1 (iii) | image over 𝔽_p[v_m^±1] | [p](x) = v_m x^(p^m): I_m = 0, I_(m+1) = (v_m) = ⊤ | agrees | none |
| 0.2 (vi) and Mishchenko's formula | K₀[β, β⁻¹] | [ℙ¹] = χ(O)β = β = −a₁₁; (∂F/∂y(x, 0))⁻¹ = (1 − βx)⁻¹ = Σ β^r x^r and [ℙ^r] = β^r | agree with each other | none |
| 0.3, grading of K₀[β, β⁻¹] | f of codimension d, x βⁱ | degree −i goes to −(i − d) = −i + d; c₁ = (1 − [L^∨])β⁻¹ in degree 1 | agrees with (D2) | none |
| 0.2 (iv), Jouanolou step | J ⊂ ℙ^N × ℙ^N | O(1, 1) trivial on J, so L″^∨ = O(−1, 0) ≅ O(0, 1) is globally generated; fibres of J → ℙ^N are affine spaces | agrees | none |
| 0.4 (EXCI) for Ω* in 1.2 (i) | colimit model against Levine–Morel's Ω_*(Z) | the colimit maps onto Ω_*(Z) and both have the same image in Ω_*(X), so exactness at Ω_*(X) transfers | agrees | none |
| 0.5 Check for CH* | x torsion; x ⊗ 1 against Σ y_i ⊗ f_i | Σ f_i deg(x y_i) = 0 iff every deg(x y_i) = 0 | agrees | none |
| 1.1 (v) | step 2 relation in CH_* | c₁(M₁) ⋯ c₁(M_r) ∩ [W] ∈ CH_(dim W − r)(W) = 0, pulled back along smooth π | agrees | none |
| 3.1, induced topology | the forgetful functor Sm_S → schemes (not full) | at the pin `Functor.inducedTopology` is the finest topology making the functor continuous, with no fullness hypothesis; a sieve R for which the subsheaf of h_X generated by R restricts to a sheaf forces id_X to factor locally through R, so R contains a Nisnevich cover by affines of Sm_S | 3.1 (i) true as stated | none |
| 3.1 Check over ℚ | p(s) = s² + 2s | p′ = 2(s + 1), zero only at −1; p⁻¹(0) = {0, −2}, on V only 0 | agrees | none |
| 4.3 Checks | Gr(0, 0) → Gr(1, 2) both ways; Gr(1, 1)² → Gr(2, 3); runs for r = 1 → 2; base point | last: kernels e₂, e₁; first: e₂, e₂; blocks: ⟨e₃⟩, ⟨e₂⟩; runs: both kill e₃, e₄; e₁ ↦ 1, e₂ ↦ 0 is [1 : 0] = ∞ | agrees | none |
| 6.2 Check | F_m(A^∧m ∧ X) → F₀X | Map(A^∧m ∧ X, E_m) = Map(X, Ω^m E_m) = Map(X, E₀) | agrees | none |
| 7.3 (i) | m_i = μ₁ ⋯ μ_i, m = μ_k | m divides m_j for j ≥ max(i, k) | agrees | none |
| 8.2 (iii) | c′(L) = −c(L) and c′(L) = −c(L^∨) | first: −F(−x, −y); second: conjugation by φ = −[−1]_F, and φF(φ⁻¹x, φ⁻¹y) = −[−1][−1]F(−x, −y) = −F(−x, −y) | the stated relation holds under either reading of PPR08's convention | none |
| 10.1 (iii) against 10.2 (iii) | K-theory Thom class of O(−1) on ℙ¹, x = 1 − [O(−1)], x² = 0 | z*(th) = 1 − [O(1)] = −x, so −z*(th) = x = b = Σ(1) | the two orientation conventions agree | none |
| 10.3, th = uβ | 9.2 (iii) at X = S, n = 1 | reduced GW^[1]_0(ℙ¹, ∞) = GW^[0]_0(S)·β; a generator differs from β by a unit; u^(n+1)(β ∪ x) = th ∪ uⁿx | agrees | none |
| 10.3 (i) | q ≥ 0, p ≤ 2q | [S^(2q−p) ∧ X₊, KO^[q]] = GW^[q]_(2q−p)(X) | agrees with the overview | none |
| 11.2 (iv) | i ≥ 2, any s; lim¹ | Hom(R(i)[2i], R(1)[2 + s]) = reduced H^(s−i+1)_Nis(𝔾_m^∧(i−1), R) = 0; the groups in degree one less vanish too, also for i = 1 (Hom(R, R[−1]) = 0) | agrees | none |
| 12.1 (i) and its Check | `le_shift (n a n′)` with a + n′ = n | 𝟙 ∈ `le 0`, Σ^(1,0)𝟙 ∈ `le (−1)`, Σ^(−1,0)𝟙 ∈ `le 1`; `zero'` is Hom(`le 0`, `ge 1`) = 0 | agrees | none |
| 12.3 last Check | f̃₀ as a composite of right adjoints | f̃₀ = τ^eff_(≥0) ∘ f₀ = f₀ ∘ τ_(≥0) by t-exactness of f₀ | agrees | none |
| 9.2 (ii) | X = Spec k | K_i(k) = K_i(k[t]) from §5.2; W(k) = W(k[t]) from nowhere | route has an unowned input | S01 |
| addition §E0.9, Check 2 | C(3), ε = ±1 | Hom(C(3), ℤ[1]) = ℤ/3; an isomorphism (ε, ε, ε) forces εδ = −εδ, 2δ ≠ 0 | agrees | none |
| addition §E5:presentability.7 | a = 2, b = 3; S⁰; cofibre formula for (−)₊ | 7 points; 2 against 4; cofibre of S⁰ → X₊ is (X, u) | agrees | none |
| addition §E5:presentability.8 | `ge_shift` with n = 0, a = −1; G = {S} | Σ⁻¹C′ ⊆ `ge 1` ⊆ `ge 0`; π₋₁(Σ⁻¹Hℤ) = ℤ | agrees | none |
| addition §4.21, Cancellation Check | R ≅ L(1)? | Hom(M(X)(1)[1], R[n]) is the complement of H^n(X, R) in H^n(X × 𝔾_m, R), zero; Hom(R, R) = R ≠ 0 | agrees | none |

## Suggested.lean

| declaration | section and context | README | result |
|---|---|---|---|
| `heightIdeal_eq_span_arakiCoeff` | Layer 2; no `variable` block; `{R} [CommRing R] {p} (hp : p.Prime) (F : FormalGroup R) [F.IsComm] (n : ℕ)`, conclusion `F.heightIdeal p n = Ideal.span (F.arakiCoeff hp '' Set.Iio n)` | 2.1 (i): every commutative ring, every commutative law, every n ≥ 0 | same generality; the elaborated type carries every binder |

Headline theorems of the README: the formal group law of an oriented theory (not statable: neither
library has quasi-projective morphisms, torsors under vector bundles or transverse squares, searched
by object); height ideals in Araki's coefficients (stated); SH(S) and its compact generators (not
statable: no presentable ∞-categories at the pins); KGL, KQ and kq (not statable, same carrier).
Each one that is not stated is named in the module docstring with the missing carrier. The one
theorem is not in the pinned Tau Ceti (no declaration relates `arakiCoeff` to `heightIdeal`) and is
not one lemma away: `FormalGroup.heightIdeal_eq_span` is about the coefficients of the p-series, and
the congruence a_n ≡ c_n needs the base-change argument of 2.1 (i). No `set_option`, `lemma`,
sorry'd data or placeholder. No Lean was run in this pass; the elaborated signature the worker
recorded was compared with 2.1 (i).

## Verified sound

- Declarations read: 1 of 1. Targets read: all 37 sections of Layers 0–12, the Conventions, scope,
  contracts and references, and the four added units.
- Library names: every library name in code font (66 distinct) exists at the pins, and all 38 file paths in the
  contracts exist. Opened and read: `FormalGroup.arakiCoeff`, `arakiCoeff_zero`, `map_arakiCoeff`,
  `arakiCoeff_eq_coeff_sub_sum`, `coeff_nsmulSeries_eq_sum_arakiCoeff` (the only one with `hF` and
  `hunit`), `heightIdeal_eq_span`, `heightIdeal_succ_eq_sup_of_sub_mem`,
  `TauCeti.hazewinkelLift` (ring maps out of `MvPolynomial ℕ+ ℤ`),
  `TauCeti.heightIdeal_hazewinkelIntegralFormalGroup`, `adjoin_range_arakiCoeff_eq_top`,
  `algebraicIndependent_arakiCoeff`, `SSet.IsStable`, Mathlib's `Functor.inducedTopology`,
  `SSet.HomotopyCategory` and the `TStructure` fields.
- Locators read at the text in this round: 31, in 13 sources (Lev02 Theorem 3.6 and §3 steps 1–4,
  Remarks 2.3 and 2.5; Vis19 §2.1, Definition 2.1, (EXCI), Remark 2.2, Definition 2.4; Vis24 §1 and
  §3.2; Rob15 Remark 4.17, Theorem 5.2, Corollary 5.9, Definition 5.10, Corollary 5.11; BH21
  Proposition A.2 and the paragraph after it, Remark 15.24, Theorem 16.13; Hoy15 §2.1, Lemmas 2.1
  and 2.2; SO12 Definition 5.5 and Theorem 5.7; PPR08 Definition 1.2.1; NSO09 §6.2 and §10; DI13
  Remark 4.3; ARO20 (1.6) and Definition 2.1; Sch17 Theorems 9.6–9.8 and 9.10, Lemma 9.12; PW18
  Definition 7.1, Theorems 7.2 and 7.5). One does not state what it is cited for (C01). The other
  locators were not reopened; round 1 found them by label.
- Checks tested: 26 rows above; none false, none vacuous.
- Sibling citations checked: 38 rows above, covering every cross-roadmap citation of the README and
  of the added units; one input has no owner (S01).
- Supplier additions: four units, each at the next free id of its layer on main, with needs lines,
  no record line, no gap wording, sources cited only by locators the README's References give; the
  mathematics of every Check in them was recomputed (four rows above).
- Ownership: no roadmap on main or at an open head states oriented cohomology theories on Sm_k,
  SH(S), MGL, KGL, KQ, A¹-connectedness or slices; the narrower owners (SchemeKTheoryOperations
  §6.9 and §4.12, MotivesAndAlgebraicCycles §0.5) are cited as such.
- Policy: the pull request changes only the package folder; no pull-request number, process word,
  machine path, extraction line number, `lemma`, `set_option` or gap token in the README, the Lean
  file or the added units.

## Not verifiable

- LM07 (Definition 1.1.2, Chapter 2): cited by locator; the text is not held.
- The source Sch17 names for homotopy invariance of Witt groups (S01): not in the manifest, not
  opened.
- The Check of 9.2 comparing GW^[n](Spec A) with HermitianKTheoryOfPoincareCategories §0.5: neither
  side was computed.
- 10.1 (iii), that z*(th_MGL) restricts to −Σ(1): PPR08 Definition 1.2.1 asserts the equivalence of
  its two forms of orientation; checked here only against the K-theory instance in the table.
- Elaboration of `Suggested.lean`: not run in this pass.

## Source issues

- none

Source independence: 12 passages compared with 9 sources (Lev02 §3 and Theorem 3.6; Vis19 Definition 2.1, (EXCI) and Definition 2.4; Vis24 §3.2; Hoy15 §2.1 and Lemma 2.2; SO12 Definition 5.5; PPR08 Definition 1.2.1; BH21 Proposition A.2; Rob15 Definition 5.10; NSO09 §10), none shared beyond formulae and the hypothesis lists of definitions; largest share Lev02, 23 of 206 source citations in the body; contents compared with Lev02 (§§1–6): independent (0.1, 0.2, 1.1 and 1.2 meet its §§1, 2, 3 and 5 in the order the needs lines 0.2 → 1.1 → 1.2 force; 0.3–0.5, Layer 2 and Layers 3–12 have no counterpart, and its §§4 and 6 are absent).

Research link: Layers 0–2 are the setting of Vishik (2024) and Du–Vishik (2025); Layers 5–12 that of Röndigs–Spitzweck–Østvær (2024), Fasel (2025) and Lange–Schreieder (2025). Rests on the README's Downstream consumers; of these I read only Vis24 (§§1, 3.2).

## For the human reviewers

- **Licence.** 1.1 builds Ω_* in four numbered steps that follow the four steps of Lev02 §3 (lines 112–138) in order, in the roadmap's own words; the axiom list of 0.1 keeps the labels and order of Vis19 Definition 2.1.
- **Not tested.** LM07, the primary source of 0.1 and 1.1, is cited by locator only; Lev02, read in its place, is a survey.
- **Scope.** The only Lean statement is a formal-group identity; every motivic headline is declared not statable at the pins (`Suggested.lean`, module docstring).
- **Scope.** Three sections are added to EnhancedDerivedSheaves and one to MotivesAndAlgebraicCycles; they are general foundations, and their ids collide with another package's additions (N01).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2a11498581b0b635ac5075c912ea357db62ac772", "job": "RT-MotivicHomotopyAndCobordismDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->

<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41277#issuecomment-7917353825 -->
Red team round 1 pass a (claude) of c5bbbd0

Verdict: needs_changes

**Source independence:** 12 passages compared with 3 sources (KLE05 at three locators, OAI26TCD at three, OAI26lib at five files, and the route of 5.1 against the proof of Lemma 3.1 of OAI26TCD), none shared beyond four consecutive words; largest share OAI26lib, 14 of 20 locators (cited by file and declaration); contents compared with OAI26TCD (its 14 sections in three parts) and with the file list of the KummerCohomology folder of OAI26lib: independent, the six layers are ordered by their `*Needs:*` lines (1 → 2 → 4 → 5, with 0 and 3 feeding 2 and 5) and Layer 0 has no counterpart in either.

**Research link:** Layer 5 reduces the Tate conjecture for divisors on smooth projective schemes of dimension at most two over finite fields (the predicate of MotivesAndAlgebraicCycles §7.2) to a uniform bound on orders of Brauer classes, the form in which Lemma 3.1 and Theorem 3.11 of OpenAI 2026 (OAI26TCD, pp. 18–21) and its formal library use it; rests on the README's Scope section and on OAI26TCD and OAI26lib as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for 5.1–5.3 and the notions of Layer 4, carried only by OAI26TCD and OAI26lib (openai/math, an unrefereed preprint and its Lean library, both opened). Field: arithmetic geometry. Authors: OpenAI, no match with the pull request's author. Fit: Layers 0–3 rest on sections of roadmaps on main and on Kleiman, arXiv math/0504020 (read).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 2.3(a) cites EtaleCohomologyFoundations §F.6 for a projection formula and a trace compatibility that §F.6 states only for the closed immersion of a smooth pair

   An implementer of 2.3(a) who opens the cited section finds no pushforward along the map that the
   statement is about, so the identity tr_C(h^*y) = tr_X(y ∪ cl(h_*[C])), on which 2.3(b)–(c), 2.4
   and 5.1 rest, is written as if supplied. In 2.3(a) (README line 421) h : C → X is an arbitrary
   curve on X, and the route (line 430) takes "the projection formula h_*(h^*y ∪ 1) = y ∪ h_*1 with
   tr_X ∘ h_* = tr_C" from EtaleCohomologyFoundations §F.6. That section defines the Gysin map "of a
   smooth pair i : Z → X" and proves the projection formula i_*(a ∪ i^*b) = i_*a ∪ b for it; its
   other Gysin morphism, for local complete intersection morphisms, carries no projection formula
   and no trace statement there, and the six-operation projection formula of §F.5 is a sheaf-level
   isomorphism, not this identity. The use in 2.3(c) is exactly the case §F.6 does not cover: the
   normalisation h : ℙ¹ → D ⊂ ℙ² of a nodal cubic is not a closed immersion (and the route of 2.2
   needs normalisations of singular curves). The statement itself is true: on that instance
   h_*1 = cl(D) = 3·c₁(O(1)) and tr_C(h^*c₁(O(1))) = 3 = deg h^*O(1). The section that states what is
   used is MotivesAndAlgebraicCycles §2.2, which constructs the pushforward for every morphism
   f : X → Y of smooth projective schemes over an algebraically closed field as the Poincaré adjoint
   of pullback and proves "functoriality, projection formula, agreement with cycle pushforward" and
   the trace formulas, with §2.7 making étale cohomology with its §0.11 trace an instance. The filed
   text cites exactly this in the route of its §2(c) ("the projection formula and the compatibility
   of traces (ECF §F.6, MAC §2.2)", board issue 40654) and lists MotivesAndAlgebraicCycles §§2.2 and
   2.7 in the Needs of its §2; the package dropped the citation. The smallest repair: in the route of
   2.3 write "(EtaleCohomologyFoundations §F.6; MotivesAndAlgebraicCycles §§2.2 and 2.7 for the
   pushforward along a morphism that is not a closed immersion, its projection formula and its
   compatibility with traces)", and add "MotivesAndAlgebraicCycles §§2.2 and 2.7" to the `*Needs:*`
   line of 2.3, to the Layer 2 Dependencies sentence for 2.3 and to the contract line of
   MotivesAndAlgebraicCycles (which today lists §2.7 and §7.2 "Used in 5.3" only).
   MotivesAndAlgebraicCycles is on main and earlier in the merge order, so no direction changes; with
   the adjoint definition the nodal-cubic instance above is the identity
   tr_X(y ∪ h_*1) = tr_C(h^*y ∪ 1) read at y = c₁(O(1)).

**Summary.** One finding (P2), two small corrections and one format note. Every statement,
Check and worked example of the README and of the two supplier additions was recomputed and none
was found false; the finding is a supplier citation in the route of 2.3 that does not state what
the route takes from it.

Source independence: 12 passages compared with 3 sources (KLE05 at three locators, OAI26TCD at three, OAI26lib at five files, and the route of 5.1 against the proof of Lemma 3.1 of OAI26TCD), none shared beyond four consecutive words; largest share OAI26lib, 14 of 20 locators (cited by file and declaration); contents compared with OAI26TCD (its 14 sections in three parts) and with the file list of the KummerCohomology folder of OAI26lib: independent, the six layers are ordered by their `*Needs:*` lines (1 → 2 → 4 → 5, with 0 and 3 feeding 2 and 5) and Layer 0 has no counterpart in either.

Research link: Layer 5 reduces the Tate conjecture for divisors on smooth projective schemes of dimension at most two over finite fields (the predicate of MotivesAndAlgebraicCycles §7.2) to a uniform bound on orders of Brauer classes, the form in which Lemma 3.1 and Theorem 3.11 of OpenAI 2026 (OAI26TCD, pp. 18–21) and its formal library use it; rests on the README's Scope section and on OAI26TCD and OAI26lib as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for 5.1–5.3 and the notions of Layer 4, carried only by OAI26TCD and OAI26lib (openai/math, an unrefereed preprint and its Lean library, both opened). Field: arithmetic geometry. Authors: OpenAI, no match with the pull request's author. Fit: Layers 0–3 rest on sections of roadmaps on main and on Kleiman, arXiv math/0504020 (read).

## C01 — In 2.1(d) "Both follow from H²(C, 𝔾_m) = 0" is said of two facts of which only one follows from it

A reader cannot tell what the ℓ-divisibility of Pic⁰(C) rests on: the first sentence of 2.1(d)
(line 354) derives it from (a) and §1.1(a), which is right (Pic(C)/ℓⁿ embeds in H²(C, μ_(ℓⁿ)) and
c₁ ↦ deg, so a class of degree 0 is an ℓⁿ-th power of a class of degree 0), and the next sentence
says that both it and T_ℓ H²(C, 𝔾_m) = 0 follow from the vanishing of H²(C, 𝔾_m). The vanishing
gives T_ℓ = 0 and the surjectivity of c₁; the divisibility needs the trace isomorphism of (a) as
well. Would read correctly as "The first follows from H²(C, 𝔾_m) = 0, which is
SchemeAndStackFoundations §2.16's theorem, cited and not proved again here."

## C02 — The Summary names one of the two end goals of the filed text

The filed "Why it matters for the library" (board issue 40654) opens with two end goals: line-bundle
classes spanning the Frobenius-fixed part of ℓ-adic H²(1) for smooth projective schemes of
dimension at most two over finite fields, and, through that, finiteness of Ш and the rank and
leading-coefficient formula for abelian varieties over global function fields. The `**Summary.**`
(lines 3–8) names the first only. One clause in the README's own words would carry the second,
said as what the divisor statement is planned to serve, since the roadmap through which it is
reached is not on main.

## N01 — One line of the module docstring of `Suggested.lean` is 149 characters long

Line 29 (the sentence on `CategoryTheory.Sheaf.H.pullback` and the comparison `h⁻¹μ_{n,X} ⟶ μ_{n,C}`)
runs past the 100-column limit; break it after "gives `H²(X, μ_n) → H²(C, h⁻¹μ_n)`,".

## Supplier citations

Every `*Needs:*` item that cites another roadmap, opened on main (all nine suppliers are on main and
earlier in the merge order) or, for the two additions, in the package's `additions/`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | finite-pullback law deg π^*L = [κ(C′):κ(C)]·deg L |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | yes | yes | numerical triviality on integral closed curves; normalisation form |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | yes | yes | Num(X/k) = Pic/Pic^τ with `numericallyTrivialClasses` |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.1 | yes | yes | Pic_(X/k) for every proper X, commutative, locally of finite type |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.4 | yes | yes | Pic(X) → Pic_(X/k)(k) with cokernel in Br(X^aff), zero for k algebraically closed |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.5 | yes | yes | Pic^τ = ⋃ [n]⁻¹(G⁰), open, closed, of finite type; points are the numerically trivial classes |
| 0.1 | GroupSchemesOverABase §4.6 | yes | yes | `exists_identityComponent_of_field`: open, quasi-compact, geometrically irreducible |
| 0.1 | GroupSchemesOverABase Layer 4 (the added §4.10) | in `additions/` | yes | n-divisibility of G(k) for G connected, locally of finite type, k algebraically closed; id 4.10 is the next free id after 4.9 |
| 0.1 | SchemeAndStackFoundations §2.11 | yes | yes | `hilbert90` |
| 0.1 | EtaleCohomologyFoundations §0.9 | yes | yes | Kummer c₁ on a qcqs scheme, trace of c₁(O(1)) is +1 |
| 1.1 | SchemeAndStackFoundations §2.1 | yes | yes | `Sheaf.H.pullback`, `pullback_δ` |
| 1.1 | SchemeAndStackFoundations §2.11 | yes | yes | étale exactness of the Kummer sequence for n invertible |
| 1.1 | SchemeAndStackFoundations §2.22 | yes | yes | `brauer_kummer_sequence`, Br′ and its `pullback` |
| 1.1 | SchemeAndStackFoundations Layer 2 (the added §2.26) | in `additions/` | yes | *kummer_transition*, both directions, as 1.1(c) writes them; id 2.26 is the next free id after 2.25 |
| 1.1 | EtaleCohomologyFoundations §0.9 | yes | yes | as above |
| 1.1 | EtaleCohomologyFoundations §F.0.3 | yes | yes | pullback identities of Λ(1) built on `muEtale` |
| 1.2 | SchemeAndStackFoundations Layer 2 (the added §2.26) | in `additions/` | yes | *ellAdic_kummer_sequence*, *ellAdic_tower_strict* |
| 1.2 | EtaleCohomologyFoundations §F.3 | yes | yes | finite Hⁱ for proper X over a separably closed field |
| 1.3 | SchemeAndStackFoundations Layer 2 (the added §2.26) | in `additions/` | yes | *ellAdic_kummer_kernel* |
| 2.1 | EtaleCohomologyFoundations §0.11 | yes | yes | smooth trace and curve duality, c₁(O(1)) ↦ 1 |
| 2.1 | EtaleCohomologyFoundations §F.0.3 | yes | yes | coefficient reductions of twists |
| 2.1 | EtaleDualityAndPerverseSheaves §1.3 | yes | yes | cl(D) = c₁(O(D)), Tr ∘ cl = deg |
| 2.1 | SchemeAndStackFoundations §2.16 | yes | yes | `curve_Gm_cohomology` |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | every invertible sheaf on a regular proper curve is O(D) |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | yes | yes | normalisation form over a perfect field |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | yes | yes | Num |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | yes | yes | Num free of finite rank for every proper X over every field |
| 2.2 (statement and Check, comparison only) | WeilConjectures §7.12; SchemeAndStackFoundations §5.10; AlgebraicModuliForArithmeticGeometryPartII §2.12(b) | yes | yes | injectivity of Num ⊗ ℚ_ℓ → H²; `Num.free_finiteRank`; torsion over locally finite fields |
| 2.3 | EtaleCohomologyFoundations §0.11 | yes | yes | tr_X |
| 2.3 | EtaleCohomologyFoundations §F.3 | yes | yes | finite dimension |
| 2.3 | EtaleCohomologyFoundations §F.6 | yes | **no** | R01: projection formula only for the Gysin map of a smooth pair |
| 2.3 | EtaleDualityAndPerverseSheaves §1.3 | yes | yes | cl(f_*α) = f_*cl(α) for f proper between smooth schemes |
| 2.3 | SchemeAndStackFoundations §5.1 | yes | yes | Pic → CH_(n−1) an isomorphism for locally factorial X |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | yes | yes | normalisation |
| 2.4 | EtaleCohomologyFoundations §F.3 | yes | yes | finite generation for 1.3 |
| 3.1 | PurityForFlatCohomology §7.4 | yes | yes | strict henselisations of regular local rings are factorial |
| 3.1 | PurityForFlatCohomology §7.9 | yes | yes | (b): injectivity at the generic point, torsion |
| 3.1 | SchemeAndStackFoundations §2.22 | yes | yes | Br′ |
| 4.1 | SchemeAndStackFoundations §0.9 | yes | yes | limits and spreading out (heading and opening statement read) |
| 4.1 | SchemeAndStackFoundations §0.29 | yes | yes | Tau Ceti's Frobenius declarations |
| 4.1 | EtaleCohomologyFoundations §F.0.4 | yes | yes | Frobenius interfaces, topological invariance |
| 4.1 | EtaleCohomologyFoundations §F.10.2 | yes | yes | absolute Frobenius is the identity on the étale site; geometric action inverse to arithmetic; q⁻¹ on μ_(ℓⁿ) |
| 4.2 (prose, comparison only) | MotivesAndAlgebraicCycles §7.2 | yes | yes | "Strong Tate adds a G_k-stable complement" |
| 4.3 | EtaleCohomologyFoundations §0.7 | yes | yes | extension by zero, `openClosedShortComplex` short exact |
| 4.3 | EtaleCohomologyFoundations §F.3 | yes | yes | finiteness for constructible sheaves |
| 4.3 | SchemeAndStackFoundations §2.1 | yes | yes | pullback |
| 4.3 | SchemeAndStackFoundations §2.11 | yes | yes | `finite_pushforward_exact`; `artinSchreier_sequence` in the Check |
| 4.3 (Checks) | EtaleCohomologyFoundations §0.9; SchemeAndStackFoundations §2.16 | yes | yes | projective bundle formula; `tsen_theorem` |
| 5.1 | DeligneWeightsAndPurity §0.12 | yes | yes | weights under a finite extension |
| 5.1 | DeligneWeightsAndPurity §1.7 | yes | yes | H¹ of a curve over 𝔽_q pure of weight 1 |
| 5.1 | EtaleCohomologyFoundations §§F.3, F.10.2 | yes | yes | as above |
| 5.3 | MotivesAndAlgebraicCycles §2.7 | yes | yes | étale realisation |
| 5.3 | MotivesAndAlgebraicCycles §7.2 | yes | yes | Tate in codimension p: surjectivity of CH^p ⊗ ℚ_ℓ → H^(2p)(X_ksep, ℚ_ℓ(p))^(G_k) |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §2.8 | yes | yes | Nm ∘ pr^* = [n], compatible with `lineBundleNorm` |
| 5.3 | SchemeAndStackFoundations §§2.11, 2.15, 3.5, 5.1 | yes | yes | `hilbert90`; `etale_cohomology_limits`; `lineBundleNorm` with `_baseChange`; CH¹ |
| 5.3 | EtaleCohomologyFoundations §§F.3, F.4.2 | yes | yes | finiteness; RΓ of the limit is the derived limit |
| 5.3 | EtaleDualityAndPerverseSheaves §1.3 | yes | yes | cl = c₁ in codimension one |

Sections 4.4, 4.5 and 5.2 cite no other roadmap.

## The mechanical checks

Direction of supply:

```
depcheck: 66 roadmaps, 238 edges, 0 problem(s)
```

Needs of sections:

```
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD and no CYCLE line.

## The adversarial pass

`Suggested.lean` and the additions (3 declarations):

| declaration | context | compared with | instances and values | result |
|---|---|---|---|---|
| `exists_pow_eq_pow_of_numericallyTrivial` | no section variable; `k` explicit with `[Field k] [IsAlgClosed k]`, `x : X ⟶ Spec k` with `[IsProper x]`, all in the signature | README 0.1 | X = ∅ or Spec k: Pic trivial, m = 1. n = 0: `(0 : k) ≠ 0` is false, excluded. Enriques, char ≠ 2: Pic^τ = ℤ/2, a = ω, n = 2: m = 1 fails (ω ∉ 2·Pic), m = 2 gives ω² = 1 = 1². Elliptic curve: m = 1, E(k) divisible. ℙ¹ × ℙ¹, a = O(1, −1): not numerically trivial (degree 1 on a fibre), so not constrained | true as typed, at the README's generality; not in the pinned Tau Ceti (its `NumericallyTrivial` file has the subgroup laws only); not one tactic |
| `surjective_zsmul_id` (addition, GroupSchemesOverABase) | all binders in the signature; `n : ℤ`, `(n : k) ≠ 0` | unit 4.10 | 𝔾_a, char p, n = p: excluded, and [p] = 0 is not surjective. μ_p over 𝔽_p, n = p + 1: identity. Constant ℤ/2, n = 2: not connected, excluded, and [2] is not surjective. n = −1: an automorphism | true |
| `etale_zsmul_id` (addition) | `[Smooth G.X.hom]`, connectedness not asked | unit 4.10 | 𝔾_m, n invertible: étale with kernel μ_n. 𝔾_m, char p, n = p: excluded, differential 0. Constant ℤ/2, n = 2: étale, not surjective | true |

README targets and conventions (19 targets, 3 conventions with Checks, 2 additions):

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions (iii) | Spec ℚ, n = 3; Spec ℝ, n = 2; Spec ℂ ⊔ Spec ℂ, n = 3 | μ₃(ℚ) = {1} against 3 sections; H²(ℝ, μ₂) = Br(ℝ)[2] = ℤ/2 → Br(ℝ) injective; u = (1, 2), ω² = ω^2 | holds; a root datum as an isomorphism ℤ/n → μ_n is the filed primitive section ζ | none |
| Conventions (v) | Spec ℝ, ℓ = 2; ℙ¹_ℂ limit against colimit | levels ℤ/2, transition = ×2 = 0, limit 0 = T₂Br(ℝ); ℤ_ℓ against ℚ_ℓ/ℤ_ℓ | holds | none |
| 0.1 | as in the Lean row; pullback bullet on a contracted curve | degree 0 on a contracted curve (trivial bundle on a point), deg(π)·0 otherwise | holds | none |
| 1.1(c) and *kummer_transition* | both morphisms of Kummer sequences | (ζ^m, u^m, id): squares u^m|μ = ζ^m and (u^m)^n = u^(mn); third term id gives c₁ ↦ c₁, middle term gives ×m on Br′. (incl, id, u^m): (u^n)^m = u^(mn); third term gives c₁(L^m) = m·c₁(L), middle term the inclusion | holds; ℙ¹: trace 1 ↦ ℓ under the inclusion, 1 ↦ 1 under the power | none |
| 1.1 Checks | Spec ℚ_p, n = 2; ℙ¹ | H² = ℤ/2 = Br[2], Br/2 = 0; ℤ/n ≅ ℤ/n | hold | none |
| 1.2(a) | left transition maps surjective | Mittag-Leffler on Pic/ℓⁿ | exact for every scheme | none |
| 1.2(b), *ellAdic_tower_strict* | the route recomputed: x with x_m = 0; i = 0; indices below m | preimages of x_(n+m) form cosets of δ_n(H^(i−1)(μ_(ℓᵐ))), transition carries δ_(n+1)(c) to δ_n(c); ℓᵐw_(n+m) = incl(w_n) = x_(n+m); for j < m, x_j = 0 = ℓᵐw_j | holds without any finiteness | none |
| 1.2(c) | Spec ℂ(t), i = 1 | ℂ(t)^×/ℓ infinite, limit contains ⊕_a ℤ_ℓ | hypothesis needed | none |
| 1.3 | Enriques, ℓ = 2; ⊔_ℕ ℙ¹_ℂ; E × E′ | S = H², T₂ = 0; ∏ℤ_ℓ against elements with coordinates in ℤa₁ + … + ℤa_r; ranks 6, 2 + r, 4 − r | holds; finite generation needed | none |
| 2.1 | ℙ¹; ℙ¹ ⊔ ℙ¹; degree-0 classes | c₁(O(1)) ↦ 1; ℤ_ℓ² with (1, −1) nonzero of total degree 0; L = M^(ℓⁿ) | holds | C01 |
| 2.2 | X a point; Enriques integrally; abelian surface off N(X) | Num = 0; c₁(ω) ≠ 0 with all pullbacks 0; N^⊥ ≠ 0 | holds; ψ_h span the dual because their common kernel in Num ⊗ ℚ is 0 | none |
| 2.3 | ℙ²; ℙ¹ × ℙ¹; nodal cubic; constant h | 1; (a − b)(a + b) = 0, (a − b)·a = −1; 3 = 3; 0 = 0 | holds | R01 (citation) |
| 2.4 | ℙ², ℙ¹ × ℙ¹; abelian surface; [m]; d ≥ 3 remark | W = 0; 6 − ρ; m²; W ∩ N = 0 always, so (a) ⇔ dim A₁ = ρ | holds | none |
| 3.1 | DVR; closed point of ℙ¹_ℝ with residue field ℂ; flat monomorphism from a field | Br(R) → Br(K); class from Br(ℝ) killed in Br(ℂ) = 0; O_(X,x) → L flat forces 𝔪_x = 0, then K → L an epimorphism of fields | holds for every prime ℓ | none |
| 3.2 | Spec ℂ → Spec ℝ; dense open immersion | ℤ/2 → 0; V = the image | holds | none |
| 4.1 | 𝔸¹; Spec k ⊔ Spec k with two models; ℙ¹ over 𝔽̄₂, ℓ = 3 | T ↦ T^(pⁿ) and scalars ↦ pⁿ-th powers; F₁ = id against the swap, equal for even n; F₁^*c₁(O(1)) = 2c₁ = p·(ν₁^*)⁻¹c₁ | holds; ν^*x = x ⇔ F^*x = pⁿx needs torsion-freeness only | none |
| 4.2 | n = 0; variant F_n^*x = x; fixed-model criterion with −1 at n = e | ν₀ = id; eigenvalues of absolute value pⁿ ≠ 1; ν_(2e) fixes everything | holds | none |
| 4.3 | (ℙ¹, {0, ∞}), m invertible; same over 𝔽̄₂ with m = 2; (ℙ¹, {0}) → (ℙ¹, {0, ∞}); Z = ∅, X | 0, ℤ/m, π an isomorphism; H¹ = H² = 0 of ℙ¹ so H²(X, Z) = 0, H¹(X, Z) = ℤ/2; f⁻¹(U) ⊆ U′ gives the map, ℤ/m → 0; π an isomorphism, 0 | holds | none |
| 4.4 | ℓ = char k; b = 0 allowed; B depending on t; ℙ², Z = ∅; change of root datum | t = 0 only, B = 1; vacuous; b = ℓᵗ always works; only v = 0 curve-zero; β_(ζ∘u)(v) = u·β_ζ(v), same order | holds; quantifier order as filed and as `Bound` of OAI26lib | none |
| 4.5 | one algebraic closure against all | all isomorphic | holds; agrees with `Exclusion` of OAI26lib | none |
| 5.1 | route recomputed; n = 0; Z = ∅; Z with a surface component | weights p^(n/2) against pⁿ on δ(H¹(Z)); equal at n = 0; no correction needed; y need not restrict to 0 | holds | none |
| 5.2 | components of dimension 0, 1, 2; X = ∅ | T_ℓ = 0; T_ℓ = 0; 5.1 with 3.2 and 4.2 | holds | none |
| 5.3 | Spec F ⊔ Spec F; non-split quadric; converse under semisimplicity | H² = 0; invariants ℚ_ℓ(a + b), a + b = c₁(Nm O(1, 0)); invariants of H² map onto those of the quotient | holds | none |
| addition §2.26 Checks | Spec ℝ; ℙ¹; Spec ℂ(t); ⊔_ℕ ℙ¹_ℂ | as in Conventions (v), 1.1, 1.2, 1.3 | hold | none |
| addition §4.10 route and Checks | 𝔾_a char p; ℤ/2; 𝔾_m with n = p; 𝔾_m over ℝ; μ_p | [p] = 0; not surjective, étale; homeomorphism, differential 0; −1 not a square; [p + 1] = id, reduced subgroup trivial | hold; the route's inputs all resolve at the pins | none |

## Headline theorems and padding

Headlines of the README: the divisibility of numerically trivial classes with its consequence for
Chern classes (0.1); curve detection (2.2) and the eigen-lift (2.4); the bound gives the strong
property (5.1); exclusion gives it in dimension at most two (5.2); the Tate conjecture for divisors
from the strong property (5.3). Stated in `Suggested.lean`: the divisibility of 0.1, the only one
whose carriers exist at the pins. The others are named in the module docstring with what each
lacks; the lacks were checked at the pins (`muEtale` and `GmEtale` occur in one Tau Ceti file,
with no comparison of `f⁻¹μ_n` or `f⁻¹𝔾_m` and no Hilbert 90 for schemes; the Kummer sequence is on
the big site only). Nothing in the file is padding: one theorem, no definition, no `set_option`, no
sorry'd data.

## Verified sound

- Declarations read: 3 (1 in `Suggested.lean`, 2 in the GroupSchemesOverABase addition); README
  targets read: 19, with 3 conventions and both addition units, every line.
- Checks and examples tested: 56 Checks and 14 examples in the README, 9 Checks in the two
  additions; none false, none vacuous.
- Locators verified: KLE05 Remark 5.25 (p. 51), Theorem 6.3 (pp. 52–53), Proposition 6.12 (p. 57),
  with Remark 6.14 for proper X; OAI26TCD Lemma 3.1 and display (3.1) (p. 18), Definitions 3.2–3.3
  (p. 19), Theorem 3.11 (p. 21); OAI26lib `Generic`, `br_birational`, `motion` and `StrongTate`,
  `Bound`, `Exclusion` and `absBr` in the files named. 13 of 13 opened agree with the README.
- Sibling citations checked: 57 rows above, 56 hold, 1 is R01.
- Library names: 31 names grepped at the pins and found with the stated meaning: every entry of
  the README's Tau Ceti contract list, `CategoryTheory.Sheaf.H` and
  `AlgebraicGeometry.Scheme.smallEtaleTopology`, and every Mathlib and Tau Ceti name in the route
  and the Lean file of the §4.10 addition and in the route of the §2.26 addition. The Mathlib
  class names of the contract list (`AlgebraicGeometry.Smooth`, `IsAlgClosed` and the like) were
  not grepped.
- Ownership: the Tate module of H²(X, 𝔾_m), the ℓ-adic Kummer limit, the Frobenius germs, the
  strong property and curve-zero classes were searched by object in the roadmaps on main and in the
  68 open heads; no other owner. The general surjectivity of [n] on a connected commutative group
  scheme is stated in no roadmap on main (only for abelian schemes and elliptic curves).
- The two additions: placed after the last unit of their layers (4.9 and 2.25), in the form of
  those units, with ids 4.10 and 2.26; no gap wording, no record line; stated in the suppliers'
  generality.
- Record of the settled point on the filed §6 (classes carried by cochain gerbes): not carried,
  marked "not actionable in this package" in the repair of the second package review; its reason
  holds (RankGapsOnThickCrosses is not on main, not an open pull request and not in the merge
  order), so it is not raised again here.
- Filed text: 6 sections compared (§§1–5 carried, each filed form present beside its general one; §6 settled as above); departures: R01 (the filed citation of MotivesAndAlgebraicCycles §2.2 in the route of §2(c)).

## Not verifiable

- That the two declarations of the GroupSchemesOverABase addition elaborate where the port places
  them: no Lean was run in this pass.
- The printed numbering of Kleiman's chapter in *Fundamental Algebraic Geometry* (AMS 2005): the
  arXiv version was read and is the one cited.
- SchemeAndStackFoundations §0.9: its heading and first statement were read, not the spreading-out
  clause itself.

## Questions for the author

- The first Check of 2.2 says that for X smooth, proper and geometrically connected over a finite
  field, (b) "is the injectivity of WeilConjectures §7.12". That section opens with surfaces and I
  could not tell from its text whether its comparison Num(X_k̄) ⊗ ℚ_ℓ → H² is meant in every
  dimension. If it is for surfaces, would the Check say "for X a surface"?

## Source issues

- none

## For the human reviewers

- Filed §6 (classes carried by cochain gerbes, board issue 40654) is not in the roadmap; the README's Scope section lists it as outside. Whether it moves to a later part or waits for RankGapsOnThickCrosses is the filer's decision.
- Licence: `sources.toml` records OAI26TCD and OAI26lib as `author-page`; both are files of the repository openai/math, which its version note says is Apache-2.0. Neither is refereed.
- The ℓ-adic Kummer limit is added to SchemeAndStackFoundations as §2.26 (as filed) and not owned here; the earlier repair notes that this placement is the maintainers' to confirm.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c5bbbd0f25b72567c76466763ec59215e2144074", "job": "RT-TwistedBundlesAndHermitianPencils~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->

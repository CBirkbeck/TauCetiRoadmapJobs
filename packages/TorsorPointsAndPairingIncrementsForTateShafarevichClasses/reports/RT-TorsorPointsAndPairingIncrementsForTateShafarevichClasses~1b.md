<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40452#issuecomment-7891921017 -->
Red team round 1 pass b (claude) of de0d8f6

Verdict: needs_changes

**Source independence:** 11 passages compared with 2 sources (OAI26TSF, OAI26CC), none shared beyond what the computation forces (longest run: five words and a formula in the route of 3.3 against the proof of Corollary 30.1, OAI26TSF line 30012); largest share OAI26TSF, 16 of 24 locators; contents compared with OAI26TSF (30 sections): the three layers draw on §1.2, §1.5 and §30.1 only and follow no run of its sections: independent. The Lean carriers against `ShaAV.lean`: C04 and the bullet below.

**Research link:** The headline targets are the reduction of the Tate–Shafarevich conjecture (Tate 1966; Cassels) to a period bound for geometrically simple principally polarised varieties, as in OpenAI 2026 (OAI26TSF, Lemma 1.3), and the descent consequences of finite Ш (its Corollaries 1.8 and 30.1); these feed Birch–Swinnerton-Dyer statements. Rests on the README and OAI26TSF §1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published-mathematics test for OAI26TSF (unrefereed preprint, openai/math) with its Lean files `ShaAV/Finiteness.lean` and `ComparatorChallenges/ShaAV.lean`, both read. Field: arithmetic geometry. Personal mathematics: no cited author matches the pull request's author. Importance and fit: Ш and BSD; lowest rung is Tau Ceti's `AbelianVariety`, continuous cohomology and `WeierstrassCurve.sha`.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The manuscript's proof of Lemma 1.3 applies Poincaré reducibility over the algebraic closure, not over the ground field, so the gap the README attributes to it is not there

   The last paragraph of the route of 2.2 (README line 143) says that the manuscript's proof "applies Poincaré reducibility over the ground field, whose simple factors need not be geometrically simple", and presents the decomposition over the endomorphism field as the correction. A reader takes away that the cited proof is defective at this step, and the roadmap publishes that claim about a source it cites sixteen times. It is not what the source says. In the manuscript's TeX source (file `build/main.tex` of the same folder of openai/math at commit 25d68c0, the file the manifest's version note names), the second paragraph of the proof of Lemma 1.3 begins the decomposition "over" the field written with an overline, the algebraic closure of k₀; the PDF's text layer drops the overline (OAI26TSF line 111 reads as the bare k₀), which is where the misreading comes from. The rest of the proof confirms the reading: the principal quotient is built from a maximal isotropic subgroup of the kernel of a polarisation, which needs the closed field, and the next paragraph says that all varieties, maps and bundles are then defined over one finite extension (OAI26TSF lines 121–124, p. 3). Simple factors over the algebraic closure are geometrically simple, so the source's argument is complete at this step.

   The smallest repair is to replace that paragraph by a true comparison, for example: "The manuscript's proof of its Lemma 1.3 decomposes over the algebraic closure and then descends the factors, maps and bundles to an unspecified finite extension; the route above reaches the same factors over the endomorphism field, a finite Galois extension determined by A, which is what 2.3(d) provides." Nothing else changes: the route through 2.3(d) is correct as it stands, and the Checks of 2.2 and 2.3 on the Weil restriction (which show that the ground field does not suffice) remain true statements about the mathematics; they just do not refute the source.

**Summary.** One finding (P2): the README says the manuscript's proof of its Lemma 1.3 decomposes over the ground field, and the manuscript decomposes over the algebraic closure. Five small corrections and two format notes, none blocking. Every stated result, Check and supplier citation that I could compute or open holds; the two mechanical checks report no problem.

## C01 — Five sections state general facts that the README itself assigns to suppliers on main

Sections 2.3, 2.4, 3.3, 3.4 and 3.5 each carry a sentence "This section belongs with ⟨supplier⟩ Layer …", and all three suppliers named (SatoTateGroups, AbelianSchemesAndArithmeticModuli, SelmerIwasawaCohomology) are roadmaps on main, the case in which the statement is added to the supplier rather than stated in the consumer. As it stands, the abelian p^∞ Selmer group (3.4), its change of level (3.3) and the field-automorphism action (3.5) are owned by a roadmap on the reduction of the Tate–Shafarevich conjecture, which SelmerIwasawaCohomology and every roadmap before this one can never cite without an upward edge; its own §2.28(iii) already works with `lim_m Sel_{p^m}(A/K)` and would be the natural user. I checked that no roadmap on main or open head states any of the five (searched by object: geometric simplicity under extension and isogeny, symmetric principal models after a finite extension, `Sel_{p^∞}(A/K)` for abelian varieties; the open revisions of SelmerIwasawaCohomology use `Sel_{p^∞}(A/K)` in a section 2.12b without defining it and add nothing after 2.28).

The statements are written in the suppliers' generality and can move unchanged: 2.3 to the end of SatoTateGroups Layer 8, 2.4 to the end of AbelianSchemesAndArithmeticModuli Layer A3, 3.3–3.5 to the end of SelmerIwasawaCohomology Layer 2, with this roadmap citing the new sections. If they stay here, the five "belongs with" sentences and the paragraph of Scope and ownership are accurate as written; this is a remark on ownership, not on any statement.

## C02 — In 2.4 the symmetrised bundle lives over the field of definition of x, which the statement does not say

The symmetrisation step of 2.4 (README line 176) takes `x ∈ Y(K̄)` and concludes that `t_x^*L₁` is symmetric and ample, while the first sentence of the section asserts a symmetric principal L on Y over K′. For a point x that is not K′-rational, `t_x` is not a morphism of Y over K′ and `t_x^*L₁` is a bundle on the base change of Y to K′(x). The route does say "x exists over a finite extension", so the result is correct; the statement would be exact with "x a point of Y over a finite extension K″ of K′ … then `t_x^*L₁`, a line bundle on `Y_{K″}`, is symmetric …", and with K′ in the first sentence understood to be enlarged accordingly. I checked the identity on the elliptic example of the Check: `L₁ = O((P))`, x = P + T, `t_x^*L₁ = O((−T))`, defined over K′(T).

## C03 — `finite_weierstrass_sha_of_periodBound` follows in one term from two other statements of the file

In `Suggested.lean`, the conclusion `Finite W.sha` from `PeriodBound` is `((weierstrass_sha_tfae W).out 0 2).mpr (((shaFiniteness_tfae).out 2 0).mp h K W.toAbelianVariety)`: the implication (iii) ⇒ (i) of `shaFiniteness_tfae` applied to `W.toAbelianVariety`, then 3.1(a). As an acceptance test it asks nothing beyond those two. The README's 3.1(b) says something slightly different and more interesting in its route (the period bound is used only for elliptic curves), which the Lean statement, taking the full `PeriodBound`, does not capture. Either delete it from `Suggested.lean` (the README keeps 3.1(b)), or keep it knowingly as the corollary it is.

## C04 — The carriers of `Suggested.lean` follow the collection's statement file closely, and the manifest says no declaration is taken from the collection

The definitions `specGalois`, `GeometricPoints`, its `AddCommGroup`, topology and Galois-action instances track `lean/ComparatorChallenges/ShaAV.lean` of openai/math (OAI26CC lines 66–117) step for step: `Additive` of the over-category hom-set, `by unfold …; infer_instance`, `(algSpec …).map (CommAlgCat.ofHom …).op`, the `map_id`/`Category.id_comp` and `map_comp`/`Category.assoc` proofs, `MonObj.comp_one` and `MonObj.comp_mul`, the topology `⊥` with `⟨rfl⟩`. The names and the packaging (a `DistribMulAction` and `TauCeti.ofDiscreteModule` instead of a `TopRep` built by hand) are the roadmap's own, and much of this is forced by the pinned API. But a reader of `sources.toml`, whose note on OAI26CC says "cited by path and declaration only", is told the opposite of what the file shows. Say in that note that the geometric-points carrier of `Suggested.lean` is adapted from `ShaAV.lean`; whether the file's Apache-2.0 header asks for more is put to the human reviewers below.

## C05 — The title names torsor points and pairing increments, and no section states either

The roadmap's title and folder name are "torsor points and pairing increments for Tate–Shafarevich classes"; its three layers are exponent bounds, the reduction to geometrically simple varieties, and descent at prime powers. The Summary is candid that the part of the manuscript the title describes is outside this roadmap (Downstream consumers), so nothing false is asserted, but a reader who searches the repository by title for the pairing increment of the manuscript's Definition 23.1 lands on a roadmap that only names it. If the name can still change, a title after the content (the reduction of finiteness of Ш to a period bound, and descent at prime powers) would serve; otherwise the first sentence after the Summary's opening could say that the title is the family's.

## N01 — Check-only supplier citations are not on the needs lines

The Check of 2.3 uses AbelianSchemesAndArithmeticModuli §A6.31, the Checks of 3.2 and 3.5 use SelmerIwasawaCohomology §2.28, and the Check of 3.1 uses HeightsRationalPointsAndObstructions §1.4; none is on its section's `*Needs:*` line. Adding each "(used by the Check only)" would make the lines complete.

## N02 — 2.2's second Check takes K = ℚ where the route takes the endomorphism field

"One may take K = ℚ" for E × E′ is true (the factors are geometrically simple over ℚ), but the route of (iii) ⇒ (ii) fixes K as the endomorphism field, which for E′ a quadratic twist of E is the quadratic field (SatoTateGroups §8.2, last Check). A clause "any finite extension over which such a decomposition exists serves" in the route would reconcile the two.

## Headline theorems and padding

Headlines of the README: (H1) Ш(A/k) finite ⇔ finite exponent (1.4); (H2) the equivalence of (i)–(v) (2.2); (H3) elliptic curves, 3.1(a) and (b); (H4) Selmer groups at p^∞ given the period bound, 3.2(a)–(d). Stated: H1 (`finite_sha_iff_exponentExists`), H2 on (i)–(iii) (`shaFiniteness_tfae`), H3 (`weierstrass_sha_tfae`, `finite_weierstrass_sha_of_periodBound`), H4(b) through the Tate module (`finrank_tateModule_pSelmer_of_periodBound`). Named as not statable in the module docstring: (iv), (v) of 2.1 (no dual abelian variety at the pin: no declaration of a dual, a Mumford map or a polarisation under `TauCeti/AlgebraicGeometry`, confirmed by search) and 3.2(a), (c), (d) (no Kummer map for `AbelianVariety`, confirmed by search). I agree with both. Padding: only C03. No `set_option`, no sorry'd data, no `lemma`, no `True` placeholder; the instance fields are proved.

## Suggested.lean declarations

| declaration | context (binders in its own signature) | README | compared |
| --- | --- | --- | --- |
| `specClosure` | `(K : Type u) [Field K]` | Conventions | Spec of `AlgebraicClosure K` over Spec K; real body |
| `specGalois` | `{K} [Field K] (σ : Field.absoluteGaloisGroup K)` | Conventions | `specGalois (σ*τ) = specGalois σ ≫ specGalois τ`, so σ·P = specGalois σ ≫ P is a left action; matches "Spec reverses composition" |
| `GeometricPoints` + 4 instances | `{K} [Field K] (A : AbelianVariety K)`; section `variable` feeds instances only | Conventions | additive, discrete, action σ·P = P ∘ Spec σ; witness (i, 1−i) ↦ (−i, 1+i): i³−i = −2i = (1−i)², (−i)³+i = 2i = (1+i)² |
| `galoisModule` | `{K} [Field K] (A)` | Conventions | `TauCeti.ofDiscreteModule ℤ G_K (GeometricPoints A)`; the pinned definition asks only continuity of each operator, automatic on a discrete module |
| `sha` | `{K} [Field K] [NumberField K] (A)` | Conventions, SelmerIwasawaCohomology §2.12a | `tateShafarevich` over `Place.Completion`, degree 1; Mathlib's definition is the infimum of kernels of `map (absoluteGaloisGroup.map (algebraMap K (f v))) (𝟙 _)`, fixed coefficients, all places |
| `RationalPoints` + instance | `{K} [Field K] (A)` | Conventions | same carrier as HeightsRationalPointsAndObstructions' `AbelianVariety.Points A K` (its `Suggested.lean`), under another name in this namespace |
| `finite_sha_iff_exponentExists` | `{k} [Field k] [NumberField k] (A)` | 1.4 | ℚ_p/ℤ_p, ⊕ℤ/2, ℤ, 0 computed below; not at the pin (Ш[n] finite is known there for Weierstrass curves only) |
| `IsSimple` | `{K} [Field K] (A)` | Conventions, AbelianSchemesAndArithmeticModuli §A6.4 | `A.dim ≠ 0 ∧ ∀ B i, IsClosedImmersion … → B.dim = 0 ∨ IsIso i`; zero variety: dim 0, fails; E: passes; E × E′: E × 0 refutes |
| `IsGeomSimple` | `{K} [Field K] (A)` | SatoTateGroups §8.3 | `IsSimple (A.baseChange (AlgebraicClosure K))`, same formula as §8.3 |
| `ShaFiniteness`, `ShaExponentBound`, `PeriodBound` | universe u; `∀ (k : Type u) [Field k] [NumberField k]` | 2.1(i)–(iii) | quantifiers as in the README; the endomorphism field and finite extensions stay in `Type u` |
| `shaFiniteness_tfae` | universe u | 2.2 on (i)–(iii) | arrows checked below |
| `weierstrass_sha_tfae` | `{K} [Field K] [NumberField K] (W) [W.IsElliptic]` | 3.1(a) | `W.sha` is on `TauCeti.AbsoluteGaloisGroup K` (separable closure), `sha W.toAbelianVariety` on Mathlib's group; README says so |
| `finite_weierstrass_sha_of_periodBound` | `(h : PeriodBound.{u}) {K : Type u} …` | 3.1(b) | C03 |
| `primaryPoints` + instance, `primaryInclusion` | `{K} [Field K] (A) (p : ℕ)` | 3.4 | `AddCommGroup.primaryComponent` takes any p (p = 1: zero group; p = 0: everything); the theorem carries `[Fact p.Prime]` |
| `pSelmer` | `{K} [Field K] [NumberField K] (A) (p)` | 3.4(b) | comap of `sha A` under H¹ of the inclusion: the kernel of H¹(K, A[p^∞]) → ∏ H¹(K_v, A) once fixed and local coefficients are compared (SelmerIwasawaCohomology §2.12a) |
| `finrank_tateModule_pSelmer_of_periodBound` | `(h) {K} … (A) (p) [Fact p.Prime]` | 3.2(b) | E(ℚ) ≅ ℤ, Ш[p^∞] finite: Sel ≅ ℚ_p/ℤ_p ⊕ F, T_p = ℤ_p, 1 = 1; y² = x³ − x, p = 2: Sel = 0, 0 = 0; A(K) = ℤ ⊕ ℤ/2: finrank_ℤ = 1 = finrank T₂; Ш[p^∞] ⊇ ℚ_p/ℤ_p would give r + 1 ≠ r, so the hypothesis is used |

The elaborated types supplied with the package were compared with these: no declaration has lost a binder it needs (the two `variable` lines feed instances whose types mention every variable). I ran no Lean.

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, Selmer transition | E(ℚ) = ℤP, 2 → 4 | mQ = P gives mhQ = hP: class of P ↦ class of 2P, order 2 in ℤ/4; lim along ×p of ℤ/p^m is ℚ_p/ℤ_p | holds | none |
| 1.1 | K = k; Reichardt–Lind, ℚ(√2) | index 1, kernel 0; Y = 2y: Y² = 2x⁴ − 34, (Y/x²)² = 2 at infinity, point over ℚ(√2), class dies there, killed by 2 = degree | holds | none |
| 1.2 | φ = ψ = id; φ = [n]; φ = 0 | kernel 0; kernel = Ш[n]; ψ ∘ 0 = 0 ≠ [n] for dim > 0 | holds | none |
| 1.2, Ш to Ш | f arbitrary homomorphism | coefficient map at the identity of G_k commutes with `map` along `absoluteGaloisGroup.map` by functoriality; joint kernel preserved | holds | none |
| 1.3 | B = 0; A = B = E; exponents 2, 3 | Ш(A); #Ш(E)[2]² against diagonal #Ш(E)[2]; lcm 6 | holds | none |
| 1.4 | ℚ_p/ℤ_p; ⊕_ℕ ℤ/2; ℤ; 0 | torsion finite, no exponent, infinite; exponent 2, 2-torsion infinite; torsion 0, no exponent; exponent 1, finite | iff holds under finite torsion | none |
| 2.1/2.2 arrows | (i)⇔(ii), (ii)⇒(iii)⇒(iv), (i)⇒(v), (iii)⇒(ii), (iv)⇒(iii), (v)⇒(i) | bound [K:k]·n·lcm(e_j) for (iii)⇒(ii); [F′:F]·n·e for (iv)⇒(iii); for (v)⇒(i) an infinite group mapping with finite kernel into a finite product has an infinite factor, and stays infinite under restriction | strongly connected | none |
| 2.2 Check, Weil restriction | E/ℚ(i) not isogenous to E^σ | End⁰(R) = (End⁰(E) × End⁰(E^σ))^σ ≅ End⁰(E), a field, so R is simple over ℚ; R over ℚ(i) is E × E^σ, not simple | holds | none |
| 2.3(d) | idempotent e_j over K | e_j End⁰(A_K̄) e_j = e_j End⁰(A_K) e_j = End⁰(B_j), a division algebra, so no proper idempotent over K̄; agrees with SatoTateGroups §8.3 "decided over K" | holds | none |
| 2.3 Check | projector onto E | fixed by Gal(ℚ̄/ℚ(i)) only, so its field of definition ℚ(i) lies in the endomorphism field | holds | none |
| 2.4 | E, L₁ = O((P)); dim 0 | φ(a) ↔ −a; [−1]^*L₁ ⊗ L₁⁻¹ ↔ −2P; x = P + T; t_x^*L₁ = O((−T)); t_x ∘ [−1] = [−1] ∘ t_(−x) gives [−1]^*t_x^*L₁ = L₁ ⊗ φ(−x) ⊗ φ(2x) = t_x^*L₁ | holds; C02 on the field of x | C02 |
| 3.1 Checks | y² = x³ − x; y² = −(x⁴+1) | #Sel_2 = 4 = #E(ℚ)/2, Ш[2] = 0; no real point | holds | none |
| 3.2(d), 3.3 | h = 1; ℓ ∣ m with Ш[ℓ^∞] of exponent ℓ^e; ℓ ∤ m; m = 1 | (hШ)[m] = h·Ш[mh] (x with mhx = 0); zero iff ℓ^e ∣ h for each ℓ ∣ m; ℓ ∤ m contributes no m-torsion; m = 1: empty sum, exponent 1 | holds | none |
| 3.2(c) | A(K) = ℤ^r ⊕ T | T ⊗ ℚ_p/ℤ_p = 0, T_p D = ℤ_p^r, not A(K) ⊗ ℤ_p = ℤ_p^r ⊕ T_p-part | holds | none |
| 3.4(c)–(e) | D[p]; Ш[p^∞] = (ℚ_p/ℤ_p)^s ⊕ F | Tor sequence: D[p] is the image of A(K)/p, finite; corank r + s; equal to r iff s = 0 iff Ш[p^∞] finite iff D is the maximal divisible subgroup | holds | none |
| 3.5 | cocycle g ↦ gQ − Q | σ_*c(g) = σ̃ c(σ̃⁻¹gσ̃) = g(σ̃Q) − σ̃Q with n(σ̃Q) = σP; pair condition f(σ̃⁻¹gσ̃·P) = g f(P); two lifts differ by G_K, inner, trivial on H¹ (`explicitConj1_eq_id_of_mem` with N = G) | left action, holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SelmerIwasawaCohomology §2.12a | yes, main | yes | Ш over all places, restriction under finite extension, Ш[n] finite |
| 1.1 | ProfiniteCohomology §10.7 | yes, main | yes | annihilation by the index, names the Tau Ceti theorem |
| 1.2 | SelmerIwasawaCohomology §2.12a | yes, main | yes | homomorphism compatibility of points, Ш[n] finite |
| 1.2 | ProfiniteCohomology §1.7 | yes, main | yes | additivity of `map` in the coefficient map |
| 1.2 | HeightsRationalPointsAndObstructions §1.0a | yes, main | yes | points, [n], functoriality under homomorphisms |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A3.1, A3.2, A3.3, A3.4 and A6.41 | yes, main | yes | A3.3 quotient initial among maps killing H; A3.4 factorisation; A6.41 quasi-inverse |
| 1.3 | SelmerIwasawaCohomology §2.12a; ProfiniteCohomology §1.7; HeightsRationalPointsAndObstructions §1.0a | yes, main | yes | as above |
| 1.4 | SelmerIwasawaCohomology §2.12a | yes, main | yes | "Descent makes Ш(A/K)[n] finite for every n ≥ 1" |
| 2.1 | HeightsRationalPointsAndObstructions §6.5 | yes, main | yes | `ShaFinitenessConjecture`; its Check has ⊕ℤ/2 |
| 2.1 | SelmerIwasawaCohomology §2.12a | yes, main | yes | Ш |
| 2.1 | SatoTateGroups §8.3 | yes, main | yes | `IsGeomSimple`, characteristic zero in Layer 8 |
| 2.1 | AbelianSchemesAndArithmeticModuli §§A2.3, A2.5 and A6.4 | yes, main | yes | A6.4's definition is the one restated |
| 2.2 | SatoTateGroups §§8.2 and 8.3 | yes, main | yes | finite Galois, minimal, isogeny-invariant; simplicity decided over K |
| 2.2 | AbelianSchemesAndArithmeticModuli §§A2.3 and A2.5; HeightsRationalPointsAndObstructions §6.5 | yes, main | yes | headings A2.3, A2.5 opened; text of A2.5 on base change not read line by line |
| 2.3 | SatoTateGroups §§8.2 and 8.3 | yes, main | yes | as above |
| 2.3 | AbelianSchemesAndArithmeticModuli §§A3.3, A3.4, A6.3, A6.4 and A6.5 | yes, main | yes | A6.3 images over the original field; A6.5 Poincaré over every field |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A2.2, A2.3, A2.5, A2.8, A2.10, A3.2 and A3.11 | yes, main | yes | A2.8(1) projectivity over a field; A2.10 Pic⁰ = kernel of L ↦ φ_L; A3.11 principal quotient over a closed field and descent to a finite, possibly inseparable, extension |
| 3.1 | SelmerIwasawaCohomology §2.12a; SatoTateGroups §8.3 | yes, main | yes | elliptic comparison with EllipticCurves Layer 7 |
| 3.2 | SelmerIwasawaCohomology §§2.11 and 2.12a | yes, main | yes | corank r for (ℚ_p/ℤ_p)^r ⊕ finite |
| 3.2 | HeightsRationalPointsAndObstructions §1.7 | yes, main | yes | finitely generated, ℤ^r ⊕ torsion |
| 3.3 | SelmerIwasawaCohomology §2.12a; HeightsRationalPointsAndObstructions §1.0a | yes, main | yes | descent sequence for [n]; torsion inclusions for n ∣ m |
| 3.4 | SelmerIwasawaCohomology §§2.11 and 2.12a | yes, main | yes | `finiteCotype_primaryDecomposition` is in its `Suggested.lean` |
| 3.4 | ProfiniteCohomology §10.2 | yes, main | yes | compact group, filtered colimits of smooth discrete coefficients |
| 3.5 | SelmerIwasawaCohomology §2.12a | yes, main | yes | the classical kernel does not depend on embeddings, by its local comparison |
| 3.5 | ProfiniteCohomology §2.4 | yes, main | yes | inner automorphisms act trivially |

Also resolved, cited outside needs lines: SelmerIwasawaCohomology §§2.12, 2.26, 2.28(iii), 4.29; HeightsRationalPointsAndObstructions §§1.3, 1.4, 3.17a–3.17d; AbelianSchemesAndArithmeticModuli §§A6.31, A3.13; ProfiniteCohomology §§6.2, 10.5; EllipticCurves Layer 7; AbelianVarietiesOverFiniteFields §5.3; RiemannHypothesisStatementsAndConsequences (on main, in the family folder RiemannHypothesisForDirichletLFunctions). No citation has the list form that loses an id: every list carries `§§` after the full name.

## Mechanical checks

```text
depcheck: 52 roadmaps, 178 edges, 0 problem(s)
sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED or HELD line. All six suppliers are on main. The pull request changes only the package folder; `additions.json` records the five planned supplier statements as sections of this roadmap (C01) and there is no unit under `additions/`. No `gap:` token and no "must provide" line.

## Verified sound

- Declarations read: all of `Suggested.lean` (five theorems, the definitions and instances of the table above). Targets read: 14 sections (1.1–1.4, 2.1–2.4, 3.1–3.5 and the Conventions), every line.
- Locators verified in OAI26TSF, by printed page: Theorem 1.1 and the paragraph after it (p. 1); §1.1 on the inputs (p. 2); Definition 1.2 and (1.1) (p. 2); Lemma 1.3 and proof (p. 3); Corollary 1.8 and Corollary 1.10 (p. 14); Proposition 2.24 (p. 40); Theorem 21.3 and Definition 21.4 (p. 517); Definition 23.1 (p. 532); Proposition 23.4 with the bound P^(−4) (p. 534); Theorem 29.1 with c/P (p. 595; the displayed fraction is flattened in the text layer and confirmed by the display of p. 600); §30, proofs of Theorem 1.1 and Corollary 1.8, Corollaries 30.1 and 30.2 (pp. 599–600); §30.2 and Proposition 30.3 (p. 601). OAI26ERH Theorem 1.1 (p. 1); OAI26RHE Theorem 3.5 (p. 114); OAI26CC `SAV.AbVar.finite_tateShafarevich` (number fields in `Type`, four fields, meet of the two kernels) and `WeierstrassCurve.Affine.Rat.finite_tateShafarevich`; OAI26lib `SAV.afterBaseChange`, `SAV.main`, classes `NoSimpleBad`, `NoBad` in `ShaAV/Finiteness.lean`. 22 locators in all.
- Checks tested: 39 (all those of the 13 numbered sections and the witnesses of the Conventions); none false, none vacuous.
- Supplier citations checked: 25 rows above plus 14 outside needs lines; all resolve on main.
- Pinned declarations opened or located at the pin: `ContinuousCohomology.tateShafarevich` (definition read), `Field.absoluteGaloisGroup` (of `AlgebraicClosure K`) and `.map`, `AddMonoid.ExponentExists`, `AddCommGroup.primaryComponent`, `algSpec`; `TauCeti.ofDiscreteModule` (definition read), `ofDiscreteModuleMap`, `ContinuousCohomology.coeffMap`, `index_nsmul_eq_zero_of_res_eq_zero`, `continuousCohomology_preservesFilteredColimits`, `ContCohomology.explicitConj1_eq_id_of_mem`, `absoluteGaloisGroupExtend` with its two theorems, `galoisSubgroup`, `galoisSubgroup_index`, `galoisSubgroupEquiv`, `absoluteGaloisGroupRestrictEquiv`, `AbelianVariety.baseChangePointMulEquiv` and its naturality, `AbelianVariety.IsIsogeny` and `.baseChange`, `prod`, `trivial`, `mulBy`, `dim`, `Hom.toSchemeHom`, `TateModule` and `TateModule.exact_map`, `WeierstrassCurve.sha` (definition read), `sha_eq_shafarevichTateGroup`, `mem_sha_iff`, `finite_torsionBy_sha`, `dim_toAbelianVariety`, `toAbelianVarietyBaseChangeIso`, `Place.Completion`.
- No headline is proved at the pins: the only finiteness statements for Ш there are for Weierstrass curves.
- Ownership against open work: searched by object on main and at the open heads for the five general sections and the three predicates; no second owner.

## Not verifiable

- That `Suggested.lean` elaborates: I ran no Lean; I relied on the elaborated types supplied with the package.
- The text of AbelianSchemesAndArithmeticModuli §§A2.2, A2.3, A2.5, A3.1, A3.2 and A6.31 was checked by heading and by its uses in §§A6.4, A6.5 and A3.13, not line by line.
- OAI26lib's `ShaAV/NoSimpleBad.lean` and `ShaAV/NoBad.lean`: only `ShaAV/Finiteness.lean`, which uses both classes, is in the cache; the sentence of Scope that their content "restricted to the orders of classes" is the period bound was not checked against their definitions.
- Whether the collection's Lean files carry the descent corollary behind 3.2 (OAI26TSF Corollary 1.8): it was verified in the preprint; of the Lean files only `ShaAV/Finiteness.lean`, `ShaAV.lean` and `ShaFiniteness.lean` were read.
- The venues of the refereed literature behind the standard notions (Milne, *Arithmetic Duality Theorems*, cited by SelmerIwasawaCohomology §2.12a) were not opened.

## Source issues

- none

(The apparent gap at OAI26TSF, proof of Lemma 1.3, p. 3, is an artefact of the PDF's text layer: R01.)

Source independence: 11 passages compared with 2 sources (OAI26TSF, OAI26CC), none shared beyond what the computation forces (longest run: five words and a formula in the route of 3.3 against the proof of Corollary 30.1, OAI26TSF line 30012); largest share OAI26TSF, 16 of 24 locators; contents compared with OAI26TSF (30 sections): the three layers draw on §1.2, §1.5 and §30.1 only and follow no run of its sections: independent. The Lean carriers against `ShaAV.lean`: C04 and the bullet below.

Research link: The headline targets are the reduction of the Tate–Shafarevich conjecture (Tate 1966; Cassels) to a period bound for geometrically simple principally polarised varieties, as in OpenAI 2026 (OAI26TSF, Lemma 1.3), and the descent consequences of finite Ш (its Corollaries 1.8 and 30.1); these feed Birch–Swinnerton-Dyer statements. Rests on the README and OAI26TSF §1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published-mathematics test for OAI26TSF (unrefereed preprint, openai/math) with its Lean files `ShaAV/Finiteness.lean` and `ComparatorChallenges/ShaAV.lean`, both read. Field: arithmetic geometry. Personal mathematics: no cited author matches the pull request's author. Importance and fit: Ш and BSD; lowest rung is Tau Ceti's `AbelianVariety`, continuous cohomology and `WeierstrassCurve.sha`.

## For the human reviewers

- **Licence.** `Suggested.lean` lines 61–116 adapt the geometric-points carrier of openai/math `lean/ComparatorChallenges/ShaAV.lean` (Apache-2.0 header of The Formal Conjectures Authors; authors named there: Edison Xie, David Kurniadi Angdinata); no attribution in the file (C04).
- **Licence.** All five sources are files of the repository openai/math, recorded as author pages; OAI26TSF is described there as machine-written and Apache-2.0. No refereed version exists.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "de0d8f6f65c8f280746bbd1681c61f697bc279b9", "job": "RT-TorsorPointsAndPairingIncrementsForTateShafarevichClasses~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->

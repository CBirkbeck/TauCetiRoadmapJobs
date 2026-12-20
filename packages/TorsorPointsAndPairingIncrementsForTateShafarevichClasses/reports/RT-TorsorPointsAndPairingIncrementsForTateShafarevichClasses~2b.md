<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40452#issuecomment-7892939562 -->
Red team round 2 pass b (claude) of 99d685a

Verdict: needs_changes

**Source independence:** 7 passages compared with 1 source this round (OAI26TSF: proof of Lemma 1.3, Definition 1.2 with (1.1), Corollary 1.8, Corollary 30.1 with its proof, proof of Corollary 1.8, end of the proof of Theorem 1.1), none shared beyond what the computation forces (longest run: the first clause of the route of 3.3 against OAI26TSF line 30012, five words and a formula; 3.2(d) against line 30010, nine words of a statement that can be written one way); the Lean carriers against OAI26CC were compared in round 1 and are unchanged; largest share OAI26TSF, 18 of 30 source mentions; contents compared with OAI26TSF (30 sections): the three layers draw on its §1.2, §1.5 and §30.1 only and follow no run of its sections: independent.

**Research link:** The headline targets are the reduction of the Tate–Shafarevich conjecture to a period bound for geometrically simple principally polarised varieties (OpenAI 2026, OAI26TSF, Lemma 1.3) and the descent consequences of finite Ш (its Corollaries 1.8 and 30.1), stated on the classical descent sequence (Milne, *Arithmetic Duality Theorems*, as cited by SelmerIwasawaCohomology §2.12a). Rests on the README and OAI26TSF §§1.2, 1.5, 30.1 as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published-mathematics test for OAI26TSF (unrefereed preprint, openai/math) with its Lean files `ShaAV/Finiteness.lean` and `ComparatorChallenges/ShaAV.lean`, both read. Field: arithmetic geometry. Personal mathematics: no cited author matches the pull request's author. Importance and fit: Ш and BSD; lowest rung is Tau Ceti's `AbelianVariety`, continuous cohomology and `WeierstrassCurve.sha`.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The pinned Tau Ceti has the Mumford map, so clauses (iv) and (v) of the reduction are statable and are missing from `Suggested.lean`

   Section 2.1 says (line 123) that clauses (iv) and (v) "need the Mumford map φ_L, which the pinned Tau Ceti lacks"; the Conventions (line 29) and the module docstring of `Suggested.lean` (lines 40–43) give the same ground, the docstring adding that the pin has "the Mumford line bundle on `A × A` but no dual abelian variety, so no Mumford map". On that ground the acceptance test states the equivalence for (i)–(iii) only, and leaves out (iv) and (v), the second of which the Summary calls the form the manuscript's argument aims at. An implementer is told that two fifths of the main theorem must wait for the dual abelian variety. It need not.

   At the pin, `TauCeti/AlgebraicGeometry/PicardFunctor/Mumford.lean` defines `TauCeti.GroupScheme.mumfordPicardMap`: for a monoid object `G` over `S` and `L : InvertibleSheaf G.left`, a natural transformation from the functor of points of `G` to the rigidified Picard functor of `G` along its unit, sending `a : T ⟶ G` to the class of the translate of `L_T` by `a` divided by `L_T`, normalised (theorems `mumfordPicardMap_app`, `mumfordPicardMap_app_one`, `mumfordPicardMap_app_tensorProduct`, `mumfordPicardMap_app_baseChange` in the same file; its module docstring says that for an abelian variety this is the family underlying the map to the dual). That is φ_L, with the Picard functor as target instead of A^∨. What the pin lacks is the dual as an abelian variety, so "φ_L is an isomorphism onto A^∨" cannot be written word for word; but for the predicates of 2.1 only this is needed: for L ample, φ_L is an isomorphism exactly when its kernel K(L) is trivial, that is, when the transformation is injective on T-points for every T (φ_L is an isogeny onto A^∨ by AbelianSchemesAndArithmeticModuli §A2.4, and a monomorphic isogeny is an isomorphism). The other ingredients are at the pin too: `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple` and `LineBundleClass.mk` (`LineBundle/Ample.lean`, `LineBundle/Class.lean`), the pullback functor `TauCeti.AlgebraicGeometry.InvertibleSheaf.pullback` (`LineBundle/Pullback.lean`) for `[−1]^*L ≅ L` along `Hom.toSchemeHom (mulBy X (-1))`, and `AbelianVariety.baseChange` for (v). An abelian variety's `toOver` carries the `MonObj` instance the file already uses for the Galois action.

   The smallest repair has two parts. First, correct the three sentences: the pin has the Mumford map into the rigidified Picard functor (`TauCeti.GroupScheme.mumfordPicardMap`) and lacks the dual abelian variety. Second, state (iv) and (v) and the five-term equivalence in `Suggested.lean`, with "L symmetric, ample and principal" written as: `IsAmple (LineBundleClass.mk L)`, an isomorphism of `L` with its pullback along `[−1]`, and injectivity of `(mumfordPicardMap L).app (op T)` for every `T`; and say in 2.1 that for ample L this is the triviality of K(L), equivalent to φ_L being an isomorphism. Tested on the instances that separate the notions: on an elliptic curve, `O((0))` has K(L) = 0 and passes; `O(2·(0))` has K(L) = E[2] and fails, and for a supersingular curve in characteristic 2, where E[2] has no nonzero geometric point, it fails only at T = E[2], which is why the quantifier is over all T and not over field-valued points. If the authors judge this formulation an encoding they do not want in the acceptance test, the docstring must still give the true reason (the dual is missing, the Mumford map is not) and say that the K(L) form was declined. I ran no Lean in this pass, so that the three conditions elaborate as written above is not checked; the declarations and their signatures were read at the pin.

**Summary.** One finding (P2), new in this round: the README says the pinned Tau Ceti lacks the Mumford map, and it has it (as a map into the rigidified Picard functor), so clauses (iv) and (v) of the reduction, declared not statable, can be stated. The round-1 finding is repaired; the round-1 small corrections and notes are applied, except the one the repair disputes, which I do not raise again. One format note. Every other statement, Check, supplier citation and pinned declaration I recomputed or reopened holds; both mechanical checks are clean.

Source independence: 7 passages compared with 1 source this round (OAI26TSF: proof of Lemma 1.3, Definition 1.2 with (1.1), Corollary 1.8, Corollary 30.1 with its proof, proof of Corollary 1.8, end of the proof of Theorem 1.1), none shared beyond what the computation forces (longest run: the first clause of the route of 3.3 against OAI26TSF line 30012, five words and a formula; 3.2(d) against line 30010, nine words of a statement that can be written one way); the Lean carriers against OAI26CC were compared in round 1 and are unchanged; largest share OAI26TSF, 18 of 30 source mentions; contents compared with OAI26TSF (30 sections): the three layers draw on its §1.2, §1.5 and §30.1 only and follow no run of its sections: independent.

Research link: The headline targets are the reduction of the Tate–Shafarevich conjecture to a period bound for geometrically simple principally polarised varieties (OpenAI 2026, OAI26TSF, Lemma 1.3) and the descent consequences of finite Ш (its Corollaries 1.8 and 30.1), stated on the classical descent sequence (Milne, *Arithmetic Duality Theorems*, as cited by SelmerIwasawaCohomology §2.12a). Rests on the README and OAI26TSF §§1.2, 1.5, 30.1 as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published-mathematics test for OAI26TSF (unrefereed preprint, openai/math) with its Lean files `ShaAV/Finiteness.lean` and `ComparatorChallenges/ShaAV.lean`, both read. Field: arithmetic geometry. Personal mathematics: no cited author matches the pull request's author. Importance and fit: Ш and BSD; lowest rung is Tau Ceti's `AbelianVariety`, continuous cohomology and `WeierstrassCurve.sha`.

## Round 1, finding by finding

| round-1 remark | status at 99d685a | witness |
| --- | --- | --- |
| b/F01 (P2), the manuscript's proof of Lemma 1.3 decomposes over the algebraic closure | repaired | The paragraph after the route of 2.2 (line 143) now reads "applies Poincaré reducibility over an algebraic closure of the ground field and then defines the factors, the maps and the line bundles over one finite extension, which it does not name". OAI26TSF lines 111–124 (p. 3): the decomposition, then "defined over a single finite extension". No other sentence attributes a ground-field decomposition to the source. |
| a/C01, sign convention of the elliptic Check of 2.4 | repaired | Line 187 names the identification "by the sum of a divisor, the negative of the positive self-duality `a ↦ O((−a) − (0))` of AbelianSchemesAndArithmeticModuli §A2.3". That section's Check has exactly this map. Recomputed in both conventions: 2x = 2P, x = P + T, `t_x^*L₁ = O((−T))`. |
| a/C02, b/C05, "first part of a family" and the title | repaired | Summary, line 3: "the title names that argument. This roadmap carries its reduction and descent part only: the points of torsors, the pairing and its increments are outside it". |
| a/C03, b/C01, five sections that belong to suppliers on main | not changed, disputed by the repair; not raised again | The sections stay, each with its "belongs with" sentence, and `additions.json` records each of the five planned supplier statements as a section of this roadmap, which is a form the package rules allow. Both round-1 passes offered the move as a choice and said that keeping the sections is accurate. It is put to the human reviewers below. |
| a/N01, b/N01, Check-only citations on the needs lines | repaired | 2.3 lists §A6.31, 3.1 lists HeightsRationalPointsAndObstructions §1.4, 3.2 and 3.5 list SelmerIwasawaCohomology §2.28; the Dependencies paragraphs mark them "for a Check". All three sections opened and found to state what the Checks use. |
| a/N02, "its 8.8" and the like | repaired in the five "belongs with" sentences | One citation of the same shape is left in the route of 1.2 (N01 below). |
| a/N03, b/N02, K = ℚ against the endomorphism field | repaired | Route of (iii) ⇒ (ii): "any other finite extension of k over which such an isogeny exists serves equally"; third Check of 2.2: "It suffices to pass to ℚ(i) … the endomorphism field of R contains ℚ(i) and is larger when, for instance, E has complex multiplication not defined over ℚ(i)". Both true (E × E′ over ℚ: bound 1 · 1 · lcm; with the quadratic endomorphism field of a twist pair: 2 · lcm, also valid). |
| b/C02, field of definition of x in 2.4 | repaired | Line 176: "K″ is a finite extension of K′ and x ∈ Y(K″) … then `t_x^*L₁`, a line bundle on `Y_{K″}`, is symmetric … such K″ and x always exist, so the first assertion is obtained over K″". Recomputed: `[−1]^*t_x^*L₁ = t_{−x}^*(L₁ ⊗ φ(2x)) = L₁ ⊗ φ(−x) ⊗ φ(2x) = L₁ ⊗ φ(x) = t_x^*L₁`. |
| b/C03, the one-term corollary in `Suggested.lean` | repaired | `finite_weierstrass_sha_of_periodBound` is gone; README 3.1 keeps (b) and says it is not restated; the module docstring agrees. |
| b/C04, provenance of the geometric-points carrier | repaired | The docstring of `GeometricPoints` and the manifest's note on OAI26CC both say the carrier is adapted from `ShaAV.lean`. The licence question stays with the human reviewers. |

No repair introduced an error that I could find: each changed sentence was recomputed (rows above and the adversarial table).

## N01 — One citation of another roadmap is still written with "its"

In the route of 1.2 (line 57), "the quasi-inverse used in its §§A6.4 and A6.41" stands for AbelianSchemesAndArithmeticModuli §§A6.4 and A6.41; the needs line of 1.2 lists §A6.41 and not §A6.4. Write the roadmap's name, and either add §A6.4 to the needs line or drop it from the sentence (§A6.41 alone carries the quasi-inverse, through its citation of §§A3.3 and A3.4).

## Headline theorems and padding

Headlines of the README: (H1) Ш(A/k) finite ⇔ finite exponent (1.4); (H2) the equivalence of (i)–(v) (2.2); (H3) elliptic curves, 3.1(a) and (b); (H4) Selmer groups at p^∞ given the period bound, 3.2(a)–(d). Stated: H1 (`finite_sha_iff_exponentExists`), H2 on (i)–(iii) (`shaFiniteness_tfae`), H3(a) (`weierstrass_sha_tfae`; (b) is the one-term corollary, rightly left to the README), H4(b) through the Tate module (`finrank_tateModule_pSelmer_of_periodBound`). Named as not statable: (iv), (v) (S01: statable) and 3.2(a), (c), (d) (no Kummer connecting map for `AbelianVariety` at the pin; searched `TauCeti/AlgebraicGeometry` for it again: only the Weierstrass and the multiplicative-group Kummer files; I agree). Padding: none left. No `set_option`, no sorry'd data, no `lemma`, no `True` placeholder; the instance fields are proved.

## Suggested.lean declarations

18 declarations and 6 instances, each read; the elaborated types supplied with the package were compared with the README statements.

| declaration | context (its own binders) | README | values on each side |
| --- | --- | --- | --- |
| `specClosure` | `(K : Type u) [Field K]` | Conventions | Spec of `AlgebraicClosure K` over Spec K; real body |
| `specGalois` | `{K} [Field K] (σ : Field.absoluteGaloisGroup K)` | Conventions | `specGalois (σ*τ) = specGalois σ ≫ specGalois τ`; so `σ·P = specGalois σ ≫ P` gives `(στ)·P = σ·(τ·P)`: left action, as the README says |
| `GeometricPoints` and its 4 instances | `{K} [Field K] (A)`; the section `variable` feeds instances whose types mention it | Conventions | additive, discrete, `σ·P = P ∘ Spec σ`; witness `(i, 1−i) ↦ (−i, 1+i)`: `i³ − i = −2i = (1−i)²`, `(−i)³ + i = 2i = (1+i)²` |
| `galoisModule` | `{K} [Field K] (A)` | Conventions | `TauCeti.ofDiscreteModule ℤ G_K (GeometricPoints A)` |
| `sha` | `{K} [Field K] [NumberField K] (A)` | Conventions; SelmerIwasawaCohomology §2.12a | Mathlib `tateShafarevich` in degree 1 over `Place.Completion`, all places; zero variety: 0 |
| `RationalPoints` and its instance | `{K} [Field K] (A)` | Conventions | morphisms Spec K → A over Spec K, additive |
| `finite_sha_iff_exponentExists` | `{k} [Field k] [NumberField k] (A)` | 1.4 | ℚ_p/ℤ_p: torsion finite, no exponent, infinite; ⊕ℤ/2: exponent 2, infinite 2-torsion; 0: exponent 1, finite. Not at the pin (finite Ш[n] there is for Weierstrass curves only) |
| `IsSimple` | `{K} [Field K] (A)` | Conventions; AbelianSchemesAndArithmeticModuli §A6.4 | same formula as §A6.4; zero variety fails (`dim = 0`); E passes; E × E′ fails by E × 0 |
| `IsGeomSimple` | `{K} [Field K] (A)` | SatoTateGroups §8.3 | `IsSimple (A.baseChange (AlgebraicClosure K))`, the formula of §8.3 |
| `ShaFiniteness`, `ShaExponentBound`, `PeriodBound` | `∀ (k : Type u) [Field k] [NumberField k]` | 2.1(i)–(iii) | quantifiers as in the README; finite extensions and the endomorphism field stay in `Type u` |
| `shaFiniteness_tfae` | universe u | 2.2, (i)–(iii) | (i)⇔(ii) by 1.4; (ii)⇒(iii) by restriction; (iii)⇒(ii) with bound `[K:k]·n·lcm(e_j)`; r = 0 gives bound `[K:k]` on the zero group |
| `weierstrass_sha_tfae` | `{K} [Field K] [NumberField K] (W) [W.IsElliptic]` | 3.1(a) | `W.sha` lives on `TauCeti.AbsoluteGaloisGroup K` (definition read at the pin), `sha W.toAbelianVariety` on Mathlib's group; the README says so |
| `primaryPoints`, its instance, `primaryInclusion` | `{K} [Field K] (A) (p : ℕ)` | 3.4 | Mathlib's `AddCommGroup.primaryComponent` takes any natural p (definition read: `∃ k, p^k • g = 0`); the theorem carries `[Fact p.Prime]` |
| `pSelmer` | `{K} [Field K] [NumberField K] (A) (p)` | 3.4(b) | preimage of `sha A` under H¹ of the inclusion; equals the kernel of H¹(K, A[p^∞]) → ∏_v H¹(K_v, A) by the local comparison of SelmerIwasawaCohomology §2.12a |
| `finrank_tateModule_pSelmer_of_periodBound` | `(h : PeriodBound.{u}) {K : Type u} … (A) (p) [Fact p.Prime]` | 3.2(b) | E(ℚ) ≅ ℤ, Ш[p^∞] finite: Sel ≅ ℚ_p/ℤ_p ⊕ F, T_p = ℤ_p, 1 = 1; `y² = x³ − x`, p = 2: Sel = 0, 0 = 0; A(K) = ℤ ⊕ ℤ/2: 1 = 1; a summand ℚ_p/ℤ_p in Ш would give r + 1 ≠ r, so the hypothesis is used. `TauCeti.TateModule` is the limit of the `p^n`-torsion along multiplication by p (definition read) |

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, Selmer transition | E(ℚ) = ℤP, levels 2 → 4 | 2Q = P gives 4Q = 2P; class of 2P has order 2 in ℤ/4; colimit of ℤ/p^m along p is ℚ_p/ℤ_p | holds | none |
| 1.1 | K = k; Reichardt–Lind over ℚ(√2) | index 1, kernel 0; Y = 2y: Y² = 2x⁴ − 34, leading coefficient 2 a square in ℚ(√2), points at infinity rational; class of period 2 = degree | holds | none |
| 1.2 | φ = ψ = id; φ = [n], ψ = id; φ = 0 | kernel 0; kernel Ш[n]; ψ ∘ 0 = 0 ≠ [n] in positive dimension, kernel all of Ш | holds, hypothesis needed | none |
| 1.3 | B = 0; A = B = E; exponents 2 and 3 | Ш(A); `#Ш(E)[2]²` against the diagonal `#Ш(E)[2]`; lcm 6 | holds | none |
| 1.4 | ℚ_p/ℤ_p; ⊕_ℕ ℤ/2; ℤ; 0 | see the declaration table; ℤ: torsion 0, no exponent, infinite | iff holds under finite torsion | none |
| 2.2, all arrows | (i)⇔(ii), (ii)⇒(iii)⇒(iv), (i)⇒(v), (iii)⇒(ii), (iv)⇒(iii), (v)⇒(i) | bounds `[K:k]·n·lcm(e_j)` and `[F′:F]·n·e`; for (v)⇒(i): infinite image in a finite product has an infinite factor, still infinite after any further restriction (finite kernel) | strongly connected | S01 for the Lean side of (iv), (v) |
| 2.2 Checks, Weil restriction | E/ℚ(i) not isogenous to E^σ | a proper abelian subvariety B over ℚ would give E ~ B ≅ B^σ ~ E^σ: none, R simple; `R_{ℚ(i)} ≅ E × E^σ` not simple | holds | none |
| 2.3(b) | isogeny f, g ∘ f = [n] | g is an isogeny, so the image of a subvariety C ⊂ B has dimension dim C (finite kernel), intermediate in A | holds | none |
| 2.3(d) | idempotent e_j over K; r = 0 | `e_j End⁰(A_K̄) e_j = e_j End⁰(A_K) e_j = End⁰(B_j)`, a division algebra: no proper idempotent over K̄, simple there | holds | none |
| 2.4 | E with L₁ = O((P)); dimension 0 | sum convention: φ(a) ↦ −a, `[−1]^*L₁ ⊗ L₁⁻¹` ↦ −2P, x = P + T, `t_x^*L₁ = O((−T))`, symmetric since −T = T; O((P)) symmetric iff 2P = 0 | holds | none |
| 2.4, principal as trivial K(L) | O((0)); O(2·(0)); supersingular, characteristic 2 | K = 0; K = E[2]; E[2] connected, seen only at T = E[2] | the equivalence used in S01 | S01 |
| 3.1 Checks | `y² = x³ − x`; `y² = −(x⁴ + 1)` | `#Sel_2 = 4 = #E(ℚ)/2`, Ш[2] = 0, so Ш[2^∞] = 0; no real point | holds | none |
| 3.2(d), 3.3 | h = 1; ℓ ∣ m with Ш[ℓ^∞] of exponent ℓ^e; ℓ ∤ m, ℓ ∣ h; m = 1 | `(hШ)[m] = h·Ш[mh]`; if hy ≠ 0 in Ш[ℓ^∞], some multiple is a nonzero ℓ-torsion element of h·Ш[ℓh] ⊂ h·Ш[mh]; conversely the q-part of Ш[mh] for q ∤ m is killed by `q^{v_q(h)}`; m = 1: empty sum, exponent 1 | holds | none |
| 3.2(c) | A(K) = ℤ^r ⊕ T | T ⊗ ℚ_p/ℤ_p = 0, T_p D = ℤ_p^r, not A(K) ⊗ ℤ_p | holds | none |
| 3.4(b) | colimit of kernels | filtered colimits are exact and the target ∏_v H¹(K_v, A) is constant, so colim of the kernels is the kernel on the colimit, although H¹(K, A[p^m]) → H¹(K, A[p^∞]) need not be injective | holds | none |
| 3.4(c)–(e) | D[p]; Ш[p^∞] = (ℚ_p/ℤ_p)^s ⊕ F | D[p] is the image of A(K)/p, finite; corank r + s; equals r iff s = 0 iff the maximal divisible subgroup is D | holds | none |
| 3.5 | cocycle g ↦ gQ − Q; two lifts; composition | pair condition `σ̃(σ̃⁻¹gσ̃·P) = g(σ̃P)`; `σ_*c(g) = g(σ̃Q) − σ̃Q`, n(σ̃Q) = σP; lifts differ by G_K, inner, trivial on H¹; `(στ)_* = σ_*τ_*` | left action, holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SelmerIwasawaCohomology §2.12a | yes, main | yes | "restriction under finite field extension"; "Descent makes Ш(A/K)[n] finite for every n ≥ 1" |
| 1.1 | ProfiniteCohomology §10.7 | yes, main | yes | annihilation by the index of an open subgroup |
| 1.2 | SelmerIwasawaCohomology §2.12a | yes, main | yes | homomorphism compatibility of points; Ш[n] finite |
| 1.2 | ProfiniteCohomology §1.7 | yes, main | yes | `map φ (f + g) = map φ f + map φ g` |
| 1.2 | HeightsRationalPointsAndObstructions §1.0a | yes, main | yes | points, [n], functoriality under homomorphisms and in the field |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A3.1, A3.2, A3.3, A3.4 and A6.41 | yes, main | yes | A3.3 quotient initial among maps killing H; A3.4 factorisation through [n]; A6.41 quasi-inverse |
| 1.3 | SelmerIwasawaCohomology §2.12a; ProfiniteCohomology §1.7; HeightsRationalPointsAndObstructions §1.0a | yes, main | yes | as above |
| 1.4 | SelmerIwasawaCohomology §2.12a | yes, main | yes | finiteness of Ш[n] |
| 2.1 | HeightsRationalPointsAndObstructions §6.5 | yes, main | yes | defines `ShaFinitenessConjecture`: every abelian A/K has finite Sha |
| 2.1 | SelmerIwasawaCohomology §2.12a | yes, main | yes | Ш over all places |
| 2.1 | SatoTateGroups §8.3 | yes, main | yes | `IsGeomSimple A := IsSimple (A.baseChange k̄)`; Layer 8 is over characteristic zero |
| 2.1 | AbelianSchemesAndArithmeticModuli §§A2.3, A2.5 and A6.4 | yes, main | yes | Mumford map; principal iff λ an isomorphism; `IsSimple` as restated |
| 2.2 | SatoTateGroups §§8.2 and 8.3 | yes, main | yes | endomorphism field finite Galois, minimal, isogeny-invariant |
| 2.2 | AbelianSchemesAndArithmeticModuli §§A2.3 and A2.5 | yes, main | yes | A2.5 `Polarization.baseChange`: pullback preserves polarizations and degrees |
| 2.2 | HeightsRationalPointsAndObstructions §6.5 | yes, main | yes | as above |
| 2.3 | SatoTateGroups §§8.2 and 8.3 | yes, main | yes | all geometric endomorphisms defined over the endomorphism field; §8.8 is the last unit of Layer 8 |
| 2.3 | AbelianSchemesAndArithmeticModuli §§A3.3, A3.4, A6.3, A6.4, A6.5 and A6.31 | yes, main | yes | A6.3 images over the original field; A6.4 division algebra; A6.5 Poincaré over every field; A6.31 Weil restriction splits (Check) |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A2.2, A2.3, A2.5, A2.8, A2.10, A3.2 and A3.11 | yes, main | yes | A2.8(1) projective over a Noetherian normal base; A2.10 Pic⁰ as the kernel of L ↦ φ_L; A3.11 principal quotient over a closed field, spread out after a finite, possibly inseparable, extension of the function field; A3.13 is the last unit of Layer A3 |
| 3.1 | SelmerIwasawaCohomology §2.12a | yes, main | yes | comparison of the elliptic carriers with EllipticCurves Layer 7 |
| 3.1 | SatoTateGroups §8.3 | yes, main | yes | as above |
| 3.1 | HeightsRationalPointsAndObstructions §1.4 | yes, main | yes | Check there: Sel² = (ℤ/2)², Sha[2] = 0, all four classes Kummer |
| 3.2 | SelmerIwasawaCohomology §§2.11, 2.12a and 2.28 | yes, main | yes | corank r for (ℚ_p/ℤ_p)^r, additive; §2.28(iii) has the rational ± decomposition |
| 3.2 | HeightsRationalPointsAndObstructions §1.7 | yes, main | yes | A(K) finitely generated, ℤ^r ⊕ torsion |
| 3.3 | SelmerIwasawaCohomology §2.12a | yes, main | yes | descent sequence for [n]; torsion inclusions for n ∣ m |
| 3.3 | HeightsRationalPointsAndObstructions §1.0a | yes, main | yes | torsion kernels and their inclusions |
| 3.4 | SelmerIwasawaCohomology §§2.11 and 2.12a | yes, main | yes | `finiteCotype_primaryDecomposition` applied to Ш[p^∞]; local H¹ comparison compatible with Kummer maps and isogenies |
| 3.4 | ProfiniteCohomology §10.2 | yes, main | yes | compact group, filtered colimits of smooth discrete coefficients |
| 3.5 | SelmerIwasawaCohomology §§2.12a and 2.28 | yes, main | yes | local comparison; §2.28 for the Check; §2.28 is the last unit of Layer 2 |
| 3.5 | ProfiniteCohomology §2.4 | yes, main | yes | inner automorphisms act trivially, with the named Tau Ceti theorem |

Also reopened, cited outside needs lines: SelmerIwasawaCohomology §§2.12 (elliptic p^∞ Selmer group), 2.26, 4.29 (the Cassels–Tate pairing for every abelian variety, with radicals); HeightsRationalPointsAndObstructions §§1.3 (its Check has `y² = −(x⁴ + 1)`), 3.17a–3.17d (3.17b: detection given finite Sha); ProfiniteCohomology §§6.2, 10.5; EllipticCurves Layer 7 (its 7.2 assumes Ш finite); AbelianVarietiesOverFiniteFields §5.3; RiemannHypothesisStatementsAndConsequences (on main, in the family folder RiemannHypothesisForDirichletLFunctions). No citation on a needs line or in a Dependencies paragraph has the list form that loses an id: every list carries `§§` after the roadmap's full name.

## Mechanical checks

```text
depcheck: 52 roadmaps, 178 edges, 0 problem(s)
sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED or HELD line. All suppliers are on main. The pull request changes only the package folder; `additions.json` records the five planned supplier statements as sections of this roadmap and there is no unit under `additions/`. No `gap:` token, no "must provide" line, no machine path, no pull-request number, no `lemma`, no `set_option` in the README, the Lean file or the manifest. The pins quoted in the supplier contracts are those of `lake-manifest.json`.

## Verified sound

- Declarations read: 18 and 6 instances, all of `Suggested.lean`. Targets read: 13 sections (1.1–1.4, 2.1–2.4, 3.1–3.5) and the Conventions, every line.
- Locators reopened in OAI26TSF this round, by printed page: Definition 1.2 and (1.1) (p. 2); Lemma 1.3 and its proof (p. 3); §1.5 with Corollaries 1.8 and 1.10 (p. 14); the end of the proof of Theorem 1.1 with the bounds P^(−4) and c/P (pp. 599–600); Corollary 30.1 and its proof, the proof of Corollary 1.8, Corollary 30.2 (p. 600); the headings of Proposition 2.24, Theorem 21.3, Definition 23.1, Proposition 23.4 and Theorem 29.1. 14 locators; the remaining ones (Theorem 1.1 and the paragraph after it, §1.1, §30.2 and Proposition 30.3, OAI26ERH, OAI26RHE, OAI26CC, OAI26lib) were verified in round 1 and their README text is unchanged.
- Checks tested: 39, recomputed where they have a value (table above); none false, none vacuous.
- Supplier citations checked: 29 rows on needs lines and 12 further sections, all opened on main at 18206f1.
- Pinned declarations opened or located at the pin (Mathlib 9a422c5, Tau Ceti f98bd9c): `ContinuousCohomology.tateShafarevich`, `tateShafarevich_eq_ker_pi`, `ContinuousCohomology.map_comp`, `AddMonoid.ExponentExists`, `AddCommGroup.primaryComponent` (definition read), `AlgebraicGeometry.algSpec`; `TauCeti.TateModule` (definition read) and `TateModule.exact_map` (statement read: exact in the middle for a left exact sequence), `ofDiscreteModule`, `ofDiscreteModuleMap`, `ContinuousCohomology.coeffMap`, `index_nsmul_eq_zero_of_res_eq_zero`, `isAddTorsion_continuousCohomology`, `continuousCohomology_preservesFilteredColimits` (with `[CompactSpace G]`), `ContCohomology.explicitConj1_eq_id_of_mem`, `absoluteGaloisGroupExtend` with `isOpen_range_…` and `index_range_…`, `galoisSubgroup`, `galoisSubgroup_index`, `galoisSubgroupEquiv`, `absoluteGaloisGroupRestrictEquiv`, `AbelianVariety.baseChangePointMulEquiv` and `…_naturality_left`, `IsIsogeny` and `IsIsogeny.baseChange`, `prod`, `trivial`, `mulBy`, `WeierstrassCurve.sha` (definition read), `sha_eq_shafarevichTateGroup`, `mem_sha_iff`, `finite_torsionBy_sha`, `dim_toAbelianVariety`, `toAbelianVarietyBaseChangeIso`, `Place.Completion`; and for S01 `GroupScheme.mumfordPicardMap`, `LineBundleClass.IsAmple`, `LineBundleClass.mk`, `InvertibleSheaf.pullback`.
- No headline is proved at the pin: no `IsSimple`, geometric simplicity or Poincaré reducibility for abelian varieties under `TauCeti/AlgebraicGeometry`, and the only finiteness statements for Ш are for Weierstrass curves.
- Ownership against open work: searched main and the open heads again by object for the abelian p^∞ Selmer group (KatoEulerSystems on main uses it as the direct limit of the Selmer groups of SelmerIwasawaCohomology §2.12a, without a section for it), the Mumford map at the pin (cited by no roadmap), and the three predicates; no second owner, and no declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap.

## Not verifiable

- That `Suggested.lean` elaborates, and that the three conditions proposed in S01 elaborate as written: no Lean was run in this pass; the elaborated types supplied with the package were read.
- The overline in the manuscript's proof of Lemma 1.3 (the text layer at OAI26TSF line 111 reads the bare k₀): the rendered page was not reopened this round; the repaired sentence agrees with lines 113–121, which need a closed field for the maximal isotropic subgroup and then descend to one finite extension.
- OAI26lib's classes `SAV.NoSimpleBad` and `SAV.NoBad`: only `ShaAV/Finiteness.lean` is in the cache, so the sentence of Scope that their content, restricted to orders of classes, is the period bound was not checked against their definitions.
- The venues of the refereed literature behind the standard notions (Milne, *Arithmetic Duality Theorems*, as cited by SelmerIwasawaCohomology §2.12a) were not opened.

## Source issues

- none

Source independence: 7 passages compared with 1 source this round (OAI26TSF: proof of Lemma 1.3, Definition 1.2 with (1.1), Corollary 1.8, Corollary 30.1 with its proof, proof of Corollary 1.8, end of the proof of Theorem 1.1), none shared beyond what the computation forces (longest run: the first clause of the route of 3.3 against OAI26TSF line 30012, five words and a formula; 3.2(d) against line 30010, nine words of a statement that can be written one way); the Lean carriers against OAI26CC were compared in round 1 and are unchanged; largest share OAI26TSF, 18 of 30 source mentions; contents compared with OAI26TSF (30 sections): the three layers draw on its §1.2, §1.5 and §30.1 only and follow no run of its sections: independent.

Research link: The headline targets are the reduction of the Tate–Shafarevich conjecture to a period bound for geometrically simple principally polarised varieties (OpenAI 2026, OAI26TSF, Lemma 1.3) and the descent consequences of finite Ш (its Corollaries 1.8 and 30.1), stated on the classical descent sequence (Milne, *Arithmetic Duality Theorems*, as cited by SelmerIwasawaCohomology §2.12a). Rests on the README and OAI26TSF §§1.2, 1.5, 30.1 as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published-mathematics test for OAI26TSF (unrefereed preprint, openai/math) with its Lean files `ShaAV/Finiteness.lean` and `ComparatorChallenges/ShaAV.lean`, both read. Field: arithmetic geometry. Personal mathematics: no cited author matches the pull request's author. Importance and fit: Ш and BSD; lowest rung is Tau Ceti's `AbelianVariety`, continuous cohomology and `WeierstrassCurve.sha`.

## For the human reviewers

- **Licence.** `Suggested.lean` lines 62–118 adapt the geometric-points carrier of openai/math `lean/ComparatorChallenges/ShaAV.lean` (Apache-2.0 header of The Formal Conjectures Authors); the docstring of `GeometricPoints` and `sources.toml` now say so. Whether the header asks for more is yours.
- **Licence.** All five sources are files of the repository openai/math, recorded as author pages; OAI26TSF is an unrefereed, machine-written preprint. No refereed version exists.
- Sections 2.3, 2.4 and 3.3–3.5 state general facts the README assigns to SatoTateGroups Layer 8, AbelianSchemesAndArithmeticModuli Layer A3 and SelmerIwasawaCohomology Layer 2, all on main; the repair keeps them here. Whether they move is a maintainer's choice.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "99d685a013f31322aae9939e37d5a0d2625efb79", "job": "RT-TorsorPointsAndPairingIncrementsForTateShafarevichClasses~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->

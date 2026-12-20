<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40452#issuecomment-7892915689 -->
Red team round 2 pass a (claude) of 99d685a

Verdict: accepted

**Source independence:** 10 passages compared with 2 sources (OAI26TSF, OAI26CC), none reproduced; the longest shared run is seven words and a formula (statement 3.2(d) against OAI26TSF line 30010), which the statement forces; largest share OAI26TSF, 18 of 30 source mentions; contents compared with OAI26TSF (30 sections, 606 pages): independent — Layers 1 and 2 draw on its §1.2 only, Layer 3 on its §1.5 and §30.1, and the order of the layers is forced by the needs lines (2.2 needs 1.1–1.4; 3.1 needs 2.1 and 2.3; 3.2 needs 2.2).

**Research link:** Layer 2 is the reduction of Lemma 1.3, and Layer 3 the descent consequences (Corollaries 1.8 and 30.1), of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, which claims the Tate–Shafarevich conjecture; the descent sequence is the classical one of SelmerIwasawaCohomology §2.12a. Rests on the README and OAI26TSF as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): it meets the published-mathematics test for OAI26TSF, an unrefereed preprint of 19 December 2026 in github.com/openai/math, which carries the reduction and the descent corollaries. Field: number theory. Personal mathematics: author OpenAI, no match with the pull request's author. Fit: one step above Tau Ceti's abelian varieties and elliptic Ш.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Second round. No finding (no P1, no P2); one small correction and two format notes, none blocking. The one finding of round 1 and every small correction and format note that the repair applied are repaired at this head, and no repaired sentence is false; one small correction of round 1 (where five general sections live) was not applied and is put to the human reviewers again. Every statement, Check, supplier citation and source locator was recomputed or reopened in this round, not carried over.

Source independence: 10 passages compared with 2 sources (OAI26TSF, OAI26CC), none reproduced; the longest shared run is seven words and a formula (statement 3.2(d) against OAI26TSF line 30010), which the statement forces; largest share OAI26TSF, 18 of 30 source mentions; contents compared with OAI26TSF (30 sections, 606 pages): independent — Layers 1 and 2 draw on its §1.2 only, Layer 3 on its §1.5 and §30.1, and the order of the layers is forced by the needs lines (2.2 needs 1.1–1.4; 3.1 needs 2.1 and 2.3; 3.2 needs 2.2).

Research link: Layer 2 is the reduction of Lemma 1.3, and Layer 3 the descent consequences (Corollaries 1.8 and 30.1), of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, which claims the Tate–Shafarevich conjecture; the descent sequence is the classical one of SelmerIwasawaCohomology §2.12a. Rests on the README and OAI26TSF as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): it meets the published-mathematics test for OAI26TSF, an unrefereed preprint of 19 December 2026 in github.com/openai/math, which carries the reduction and the descent corollaries. Field: number theory. Personal mathematics: author OpenAI, no match with the pull request's author. Fit: one step above Tau Ceti's abelian varieties and elliptic Ш.

## The earlier findings at this head

| earlier remark | status | the passage at this head, and the witness |
|---|---|---|
| 1b/F01 (P2): the README said the manuscript decomposes over the ground field | repaired | 2.2, the paragraph after the Route (line 143): "applies Poincaré reducibility over an algebraic closure of the ground field and then defines the factors, the maps and the line bundles over one finite extension, which it does not name". I rendered page 3 of the PDF: the second paragraph of the proof of Lemma 1.3 reads "Over k̄₀", with the overline, and the next paragraph defines everything over "a single finite extension"; the text layer (OAI26TSF line 111) drops the overline. The new sentence is true. |
| 1a/C01: sign convention of the elliptic Check of 2.4 | repaired | line 187: "identify Pic⁰(E) with E by the sum of a divisor, the negative of the positive self-duality … (under the positive self-duality, to a and 2P, with the same x)". Recomputed: `φ(a) = O((P−a) − (P))`, sum −a; `[−1]^*L₁ ⊗ L₁⁻¹ = O((−P) − (P))`, sum −2P; `2x = 2P`, `x = P + T`, `t_x^*L₁ = O((−T))`, symmetric as `2T = 0`. (N01 below on where the self-duality is defined.) |
| 1a/C02, 1b/C05: "first part of a family"; the title | repaired | Summary (line 3): "the title names that argument. This roadmap carries its reduction and descent part only: the points of torsors, the pairing and its increments are outside it, and no roadmap of the repository states them". No "family" or "first part" remains. |
| 1a/C03 = 1b/C01: 2.3, 2.4, 3.3–3.5 are stated here and say they belong in suppliers on main | not applied (the repair disputes it) | The five "This section belongs with …" sentences (lines 163, 178, 245, 269, 286) and the paragraph of Scope and ownership stand, and remain accurate. Both earlier passes offered this as a choice; it blocks nothing. It is again a bullet for the human reviewers, and C01 below removes the one obstacle I found to a later move. |
| 1a/N01, 1b/N01: Check-only citations missing from needs lines | repaired | needs lines of 2.3 (`… A6.5 and A6.31`), 3.1 (`HeightsRationalPointsAndObstructions §1.4`), 3.2 and 3.5 (`SelmerIwasawaCohomology … 2.28`), and the Dependencies paragraphs mark them "for a Check". |
| 1a/N02: "its 8.8", "its A3.13", "its 2.28", "its 2.12" | repaired | `SatoTateGroups §8.8`, `AbelianSchemesAndArithmeticModuli §A3.13`, `SelmerIwasawaCohomology §2.28`, `SelmerIwasawaCohomology §2.12` in lines 163, 178, 245, 269, 286. (One "its §§" of the same kind remains in the Route of 1.2: N02.) |
| 1a/N03, 1b/N02: K = ℚ and ℚ(i) in Checks against the endomorphism field in the Route | repaired | line 139: "any other finite extension of k over which such an isogeny exists serves equally in what follows"; line 151: "It suffices to pass to ℚ(i) … the endomorphism field of R contains ℚ(i) and is larger when, for instance, E has complex multiplication not defined over ℚ(i)". Instance for the last clause: `y² = x³ + (1+2i)³` over ℚ(i), a quadratic twist of `y² = x³ + 1` by 1+2i; it and its conjugate differ by the quadratic character of `(1+2i)/(1−2i)`, and `(1+2i)(1−2i) = 5` is neither a square nor −3 times a square in ℚ(i), so they are not isogenous over ℚ(i), while the complex multiplication by ℚ(√−3) is defined only over ℚ(i, √−3). |
| 1b/C02: the field of definition of x in 2.4 | repaired | line 176: "K″ is a finite extension of K′ and x ∈ Y(K″) … then `t_x^*L₁`, a line bundle on `Y_{K″}`, … such K″ and x always exist, so the first assertion is obtained over K″, with the base changes of Y and u". |
| 1b/C03: `finite_weierstrass_sha_of_periodBound` is a one-term corollary | repaired | the declaration is gone from `Suggested.lean`; 3.1 (line 208), the Conventions (line 29) and the module docstring say that 3.1(b) follows from 3.1(a) and 2.2 and is not restated. The README keeps 3.1(b). |
| 1b/C04: the manifest said nothing is taken from the collection | repaired | `sources.toml`, note on OAI26CC: "The geometric-points carrier of Suggested.lean … is adapted from ShaAV.lean, under other names and packaged through TauCeti.ofDiscreteModule"; the docstring of `GeometricPoints` says the same. |

No repair introduced an error: each new or changed sentence above was recomputed on the instance named beside it.

## C01 — Section 3.3 says it belongs in SelmerIwasawaCohomology Layer 2, and its needs line cites a section that itself rests on that layer

The needs line of 3.3 (line 249) lists HeightsRationalPointsAndObstructions §1.0a, and the sentence two paragraphs above says the section "belongs with SelmerIwasawaCohomology Layer 2 … and is stated in that layer's generality". HeightsRationalPointsAndObstructions §1.0a is a consumer of that layer: its own needs line reads "SelmerIwasawaCohomology §2.12a for the number-field point, kernel and conjugation interfaces". So as written the section could not stand where it says it belongs without a cycle, and a reader is told that a statement of the Selmer layer rests on the heights roadmap. Nothing in 3.3 needs the second citation: what its statement and Route use (integer multiplication on points, the kernels of [n], the inclusion `A[m] ⊂ A[mh]`) is stated in SelmerIwasawaCohomology §2.12a itself ("`AbelianVariety.torsion A n L` as the kernel of `[n]` on these points, with inclusion for `n | m`"). The smallest change: drop HeightsRationalPointsAndObstructions §1.0a from the needs line of 3.3 and from the sentence on 3.3 in the Dependencies of Layer 3. The other four sections of this kind (2.3, 2.4, 3.4, 3.5) cite only their own layer's suppliers; I checked each needs line.

## N01 — The positive self-duality named in the Check of 2.4 is defined in AbelianSchemesAndArithmeticModuli §A0.2, which §A2.3 uses

Line 187 cites "the positive self-duality `a ↦ O((−a) − (0))` of AbelianSchemesAndArithmeticModuli §A2.3"; §A2.3 says "under the positive self-duality of A0.2". "of AbelianSchemesAndArithmeticModuli §A0.2, as used in its §A2.3" would send the reader to the definition.

## N02 — One citation in the Route of 1.2 is still written "its §§A6.4 and A6.41", and §A6.4 is not on the needs line

Line 57: "(AbelianSchemesAndArithmeticModuli §§A3.1, A3.3 and A3.4, the quasi-inverse used in its §§A6.4 and A6.41)". Written `AbelianSchemesAndArithmeticModuli §§A6.4 and A6.41` it matches the other citations; the needs line of 1.2 lists §A6.41 only, which suffices if §A6.4 is dropped from the Route.

## Questions for the author

- Clause (iv) of 2.1 is given as not statable for want of the dual abelian variety. The pin does have invertible sheaves, an ampleness predicate (`TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`) and `mumfordLineBundle` (`TauCeti/AlgebraicGeometry/GroupScheme/Mumford/Basic.lean`), as the docstring says. Was a statement of principality that avoids the dual (an ample L with one-dimensional space of sections, equivalent by AbelianSchemesAndArithmeticModuli §A2.4) considered and set aside as an encoding? I did not check that the pin has the pullback along [−1] and the dimension of sections on these carriers, so I raise it as a question only; I think the present choice is defensible.

## Verified sound

Counts: 18 declarations and 6 instances of `Suggested.lean` read (4 theorems, each with `sorry`; every definition and instance has a real body); 13 sections (1.1–1.4, 2.1–2.4, 3.1–3.5), the Conventions, Downstream consumers, Scope and the supplier contracts read in full; 22 locators verified in the texts; 39 Checks read, 37 recomputed, 1 compared with the source file, 1 not verifiable (below); 55 supplier citations on needs lines reopened on main (table below), and 12 further sections named outside needs lines.

The two mechanical checks, as printed:

```text
depcheck: 52 roadmaps, 178 edges, 0 problem(s)
sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED or HELD line. The five suppliers (SelmerIwasawaCohomology, AbelianSchemesAndArithmeticModuli, SatoTateGroups, HeightsRationalPointsAndObstructions, ProfiniteCohomology) are on main; none is on the list of roadmaps not to be cited. The pull request changes only the package folder. `additions.json` records the five planned supplier statements as sections of this roadmap, with no unit file; the README has no gap token and no "must provide" line. No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder, no machine path, no pull-request number in the README, the Lean file or the manifest. No citation on a needs line or in a Dependencies paragraph has the list form that loses an id: every list of another roadmap's sections carries the roadmap's full name and `§§`.

### Headline theorems and padding

Headlines of the README: (H1) Ш finite ⇔ finite exponent, 1.4; (H2) the equivalence of (i)–(v), 2.2; (H3) elliptic curves, 3.1; (H4) Selmer groups at p^∞ given the period bound, 3.2. Stated: H1 (`finite_sha_iff_exponentExists`), H2 on (i)–(iii) (`shaFiniteness_tfae`), H3(a) (`weierstrass_sha_tfae`), H4(b) through the Tate module (`finrank_tateModule_pSelmer_of_periodBound`). Named in the module docstring as not stated: clauses (iv), (v) (no dual abelian variety at the pin: no declaration of a dual, a polarisation or a simplicity predicate under `TauCeti/AlgebraicGeometry/AbelianVariety`, searched), 3.2(a), (c), (d) (no Kummer map for `AbelianVariety`, searched), and 3.1(b) (a one-term corollary of two stated theorems, removed in round 1). No declaration is padding: each definition is used by a stated headline, and none of the four theorems follows from the pin in one step (the pin has the finiteness of Ш[n] for Weierstrass curves only, `WeierstrassCurve.finite_torsionBy_sha`). No declaration carries the fully qualified name of one in a roadmap I could read.

### Lean against the README

| declaration | context (its own binders) | README | values compared |
|---|---|---|---|
| `specClosure`, `specGalois` | `[Field K]`; σ in `Field.absoluteGaloisGroup K` | Conventions | `specGalois (σ*τ) = specGalois σ ≫ specGalois τ` (the instance proves it), so `σ • P = specGalois σ ≫ P` gives `(στ)•P = σ•(τ•P)`: a left action, as the README says |
| `GeometricPoints` + 4 instances, `galoisModule` | `{K} [Field K] (A)` | Conventions | additive hom-set over Spec K, topology `⊥`, `TauCeti.ofDiscreteModule ℤ G_K _`; witness `(i, 1−i) ↦ (−i, 1+i)`: `i³−i = −2i = (1−i)²`, `(−i)³+i = 2i = (1+i)²` |
| `sha` | `[NumberField K]` in the signature | Conventions; SelmerIwasawaCohomology §2.12a | `ContinuousCohomology.tateShafarevich` over `Place.Completion`, degree 1, the same coefficients at every place; agrees with the classical group by the local comparison of §2.12a (recomputed at a real place: `A(ℂ)/A(ℚ̄)` is a ℚ-vector space) |
| `RationalPoints` + instance | `[Field K]` | Conventions | hom-set from `Spec K` with `algebraMap K K`, the identity |
| `finite_sha_iff_exponentExists` | number field, every A | 1.4 | ℚ_p/ℤ_p: G[n] finite, no exponent, infinite; ⊕_ℕ ℤ/2: exponent 2, G[2] infinite; ℤ: torsion 0, no exponent; 0: exponent 1 |
| `IsSimple`, `IsGeomSimple` | any field | Conventions; AbelianSchemesAndArithmeticModuli §A6.4; SatoTateGroups §8.3 | word for word those two sections; `A.dim` is `WithBot ℕ∞`; zero variety: fails `dim ≠ 0`; elliptic curve: a closed integral subgroup of dimension 1 is the whole curve, passes; `E × E′`: `E × 0` refutes. So `PeriodBound` is not vacuous |
| `ShaFiniteness`, `ShaExponentBound`, `PeriodBound`, `shaFiniteness_tfae` | universe u, `∀ (k : Type u)` | 2.1(i)–(iii), 2.2 | implications recomputed below; the endomorphism field and all finite extensions used stay in `Type u` |
| `weierstrass_sha_tfae` | `[NumberField K] (W) [W.IsElliptic]` | 3.1(a) | `W.sha` opened at the pin: classes on `TauCeti.AbsoluteGaloisGroup K` restricting to zero at every place of `Place K`; first ⇔ second by `finite_torsionBy_sha` and 1.4, third by the elliptic comparison |
| `primaryPoints` + instance, `primaryInclusion`, `pSelmer` | `(p : ℕ)`, `[NumberField K]` on `pSelmer` | 3.4(b) | comap of `sha A` under `H¹(A[p^∞]) → H¹(A)`: the kernel of 3.4(b), since the target of the localisation is fixed and filtered colimits are exact |
| `finrank_tateModule_pSelmer_of_periodBound` | `(h : PeriodBound) … (p) [Fact p.Prime]` | 3.2(b) | `E(ℚ) ≅ ℤ`: `Sel ≅ ℚ_p/ℤ_p ⊕ F`, `T_p = ℤ_p`, 1 = 1; `y² = x³ − x`, p = 2: Sel = 0, 0 = 0; `A(K) = ℤ ⊕ ℤ/2`: `finrank_ℤ = 1`; a summand ℚ_p/ℤ_p in Ш would give r + 1, so the hypothesis is used. `TauCeti.TateModule` opened: the limit of `A[p^n]` along multiplication by p, with its `ℤ_[p]`-module under `[Fact p.Prime]` |

The elaborated types of the 18 declarations were compared with the README statements: none has lost a binder its statement needs.

### The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, upward Selmer maps | `E(ℚ) = ℤP`, levels 2 → 4 | `2Q = P ⇒ 4Q = 2P`; the class of 2P in ℤ/4 has order 2; colim of ℤ/p^m along p is ℚ_p/ℤ_p | as stated | none |
| 1.1 | K = k; `2y² = x⁴ − 17` over ℚ(√2) | index 1, kernel 0; `Y = 2y`: `Y² = 2x⁴ − 34`, `(Y/x²)² = 2` at infinity; class dies over ℚ(√2), killed by 2. Pin: `index_range_absoluteGaloisGroupExtend` gives `Module.finrank K L`; `index_nsmul_eq_zero_of_res_eq_zero` needs an open subgroup of finite index of a locally compact group, degree n + 1 | as stated | none |
| 1.2 | φ = ψ = id; φ = [n], ψ = id; φ = 0 | kernel 0; kernel exactly Ш[n]; `ψ ∘ 0 = 0 ≠ [n]`, kernel all of Ш | bound sharp; hypothesis needed | none |
| 1.3 | B = 0; A = B = E; exponents 2 and 3 | Ш(A); `(#Ш(E)[2])²` against the diagonal `#Ш(E)[2]`; lcm 6 | as stated | none |
| 1.4 | the four groups of the Lean table | as there | iff holds under finite torsion | none |
| 2.1, 2.2 arrows | (i)⇔(ii), (ii)⇒(iii)⇒(iv), (i)⇒(v), (iii)⇒(ii), (iv)⇒(iii), (v)⇒(i); r = 0 | bounds `[K:k]·n·lcm(e_j)` and `[F′:F]·n·e`; in (v)⇒(i) an infinite group mapping with finite kernel to a finite product has an infinite factor, r = 0 is excluded because then Ш = 0, and the factor stays infinite over every F′ by 1.1 | strongly connected | none |
| 2.2 Check 3, 2.3 Check 2 | Weil restriction R of E over ℚ(i), E not isogenous to E^σ over ℚ(i) | the abelian subvarieties of `E × E^σ` over ℚ(i) are `0`, `E × 0`, `0 × E^σ`, all; conjugation swaps the middle two, so R is simple over ℚ; `End⁰(R) = End⁰(E)`; the projector onto E is moved by conjugation | as stated | none |
| 2.3(a)–(d) | dimension 0 and 1; `E × E′`; factors over the endomorphism field | (d): a simple factor B_j of A_K has all geometric endomorphisms defined over K, so `End⁰` of its geometric fibre is the division algebra `End⁰(B_j)`; also follows from the test "decided over K" of SatoTateGroups §8.3 | as stated | none |
| 2.4 | general L₁; `O((P))` on E; dimension 0 | `t_x ∘ [−1] = [−1] ∘ t_{−x}`; `[−1]^*t_x^*L₁ ≅ L₁ ⊗ φ(−x) ⊗ M`, `M = [−1]^*L₁ ⊗ L₁⁻¹`, equal to `L₁ ⊗ φ(x)` iff `φ(2x) = M`; `φ_M = [−1]^∨φ[−1] − φ = 0`; the manuscript's condition `2φ_L(x) = M` is the same | as stated | none |
| 3.1 Checks | `y² = x³ − x`; `y² = −(x⁴ + 1)` | `#Sel_2 = 4 = #E(ℚ)/2`, Ш[2] = 0 (HeightsRationalPointsAndObstructions §1.4 Check); no real point (its §1.3 Check) | as stated | none |
| 3.2(a)–(d) | rank 0 with torsion `(ℤ/2)²`, p = 2; `A(K) = ℤ^ρ ⊕ T`; m = 1; ℓ ∤ m | D = 0, Sel_(2^∞) = 0 though `Sel_(2^m) ⊇ (ℤ/2)²`; `T_p D = ℤ_p^ρ`; empty sum, exponent 1; `Ш = ℤ/ℓ`, m = ℓ, h = q ≠ ℓ: `h·Ш[mh] = ℤ/ℓ ≠ 0` and h does not kill Ш[ℓ^∞]; `Ш[ℓ^∞] = ℤ/ℓ²`, h = ℓ: image `ℓ·ℤ/ℓ² ≠ 0`; h = ℓ²: 0 | as stated | none |
| 3.3 | h = 1; cocycles at levels mh and m; an infinite ℓ-primary part | identity; `mhQ = P ⇒ m(hQ) = P`; `A[mh] → A[m] ⊂ A` equals `A[mh] ⊂ A` followed by h, so multiplication by h on Ш; `(hШ)[m] = h·Ш[mh]`; zero iff `h·Ш[ℓ^∞] = 0` for ℓ ∣ m | as stated | C01 |
| 3.4(a)–(e) | `E(ℚ) = ℤP`; `Ш[p^∞] = ℚ_p/ℤ_p`; zero variety | `A(K)/p → D → D → 0` exact, so D[p] is the image of A(K)/p, finite; D ≅ ℚ_p/ℤ_p; corank r + 1 and (e) fails; zero | as stated | none |
| 3.5 | K = k; cocycle `g ↦ gQ − Q`; two lifts; composition | trivial; pair condition `σ̃(σ̃⁻¹gσ̃·P) = g·σ̃P`; `σ_*c(g) = g(σ̃Q) − σ̃Q`, the cocycle of σ·P; lifts differ by G_K, inner; `(στ)_* = σ_*τ_*` | left action | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SelmerIwasawaCohomology §2.12a | yes | yes | Ш over all places, restriction under finite extension, finite Ш[n] |
| 1.1 | ProfiniteCohomology §10.7 | yes | yes | annihilation by the index, profinite G |
| 1.2 | SelmerIwasawaCohomology §2.12a | yes | yes | carriers, homomorphism compatibility, finite Ш[n] |
| 1.2 | ProfiniteCohomology §1.7 | yes | yes | `map φ (f + g) = map φ f + map φ g` |
| 1.2 | HeightsRationalPointsAndObstructions §1.0a | yes | yes | points, [n], functoriality under homomorphisms |
| 1.2 | AbelianSchemesAndArithmeticModuli §A3.1 | yes | yes | isogenies and kernels |
| 1.2 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | [n] an isogeny for n ≠ 0 |
| 1.2 | AbelianSchemesAndArithmeticModuli §A3.3 | yes | yes | quotient initial among maps killing H |
| 1.2 | AbelianSchemesAndArithmeticModuli §A3.4 | yes | yes | factorisation through [n] |
| 1.2 | AbelianSchemesAndArithmeticModuli §A6.41 | yes | yes | quasi-inverse of an isogeny |
| 1.3 | SelmerIwasawaCohomology §2.12a | yes | yes | |
| 1.3 | ProfiniteCohomology §1.7 | yes | yes | additive functor, so finite products |
| 1.3 | HeightsRationalPointsAndObstructions §1.0a | yes | yes | |
| 1.4 | SelmerIwasawaCohomology §2.12a | yes | yes | "Descent makes Ш(A/K)[n] finite for every n ≥ 1" |
| 2.1 | HeightsRationalPointsAndObstructions §6.5 | yes | yes | `ShaFinitenessConjecture` |
| 2.1 | SelmerIwasawaCohomology §2.12a | yes | yes | |
| 2.1 | SatoTateGroups §8.3 | yes | yes | `IsGeomSimple A := IsSimple (A.baseChange k̄)`; characteristic zero throughout its Layer 8 |
| 2.1 | AbelianSchemesAndArithmeticModuli §A2.3 | yes | yes | Mumford map |
| 2.1 | AbelianSchemesAndArithmeticModuli §A2.5 | yes | yes | principal: degree one |
| 2.1 | AbelianSchemesAndArithmeticModuli §A6.4 | yes | yes | `IsSimple`, the definition restated in the Conventions |
| 2.2 | SatoTateGroups §8.2 | yes | yes | finite Galois, minimal for all geometric endomorphisms |
| 2.2 | SatoTateGroups §8.3 | yes | yes | |
| 2.2 | AbelianSchemesAndArithmeticModuli §A2.3 | yes | yes | |
| 2.2 | AbelianSchemesAndArithmeticModuli §A2.5 | yes | yes | `Polarization.baseChange` preserves polarizations and degrees |
| 2.2 | HeightsRationalPointsAndObstructions §6.5 | yes | yes | |
| 2.3 | SatoTateGroups §8.2 | yes | yes | |
| 2.3 | SatoTateGroups §8.3 | yes | yes | also the test over the endomorphism field |
| 2.3 | AbelianSchemesAndArithmeticModuli §A3.3 | yes | yes | |
| 2.3 | AbelianSchemesAndArithmeticModuli §A3.4 | yes | yes | |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.3 | yes | yes | images are abelian subvarieties, over the original field |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.4 | yes | yes | division algebra for simple A |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.5 | yes | yes | Poincaré reducibility over every field |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.31 | yes | yes | Check only: geometric splitting of a Weil restriction |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.2 | yes | yes | points of the dual |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.3 | yes | yes | additivity, translates, pullback by a homomorphism |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.5 | yes | yes | |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.8 | yes | yes | part (1), over a field, as its §A6.5 uses it |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.10 | yes | yes | Pic⁰ as the kernel of L ↦ φ_L |
| 2.4 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | [2] an isogeny, so surjective on geometric points |
| 2.4 | AbelianSchemesAndArithmeticModuli §A3.11 | yes | yes | principal quotient over a closed field, descended to a finite field of definition, inseparable allowed |
| 3.1 | SelmerIwasawaCohomology §2.12a | yes | yes | elliptic comparison with EllipticCurves Layer 7 |
| 3.1 | SatoTateGroups §8.3 | yes | yes | |
| 3.1 | HeightsRationalPointsAndObstructions §1.4 | yes | yes | Check only: Sel² of `y² = x³ − x` |
| 3.2 | SelmerIwasawaCohomology §2.11 | yes | yes | corank r for `(ℚ_p/ℤ_p)^r`, finite gives 0, additive |
| 3.2 | SelmerIwasawaCohomology §2.12a | yes | yes | |
| 3.2 | SelmerIwasawaCohomology §2.28 | yes | yes | Check only: (iii), with `A(K) ⊗ ℚ = A(F) ⊗ ℚ ⊕ A^χ(F) ⊗ ℚ` |
| 3.2 | HeightsRationalPointsAndObstructions §1.7 | yes | yes | finitely generated with finite torsion |
| 3.3 | SelmerIwasawaCohomology §2.12a | yes | yes | Sel_n, descent sequence, torsion inclusions for n ∣ m |
| 3.3 | HeightsRationalPointsAndObstructions §1.0a | yes | yes | not needed beside §2.12a: C01 |
| 3.4 | SelmerIwasawaCohomology §2.11 | yes | yes | |
| 3.4 | SelmerIwasawaCohomology §2.12a | yes | yes | `finiteCotype_primaryDecomposition`, maximal divisible summand; Kummer maps natural in isogenies |
| 3.4 | ProfiniteCohomology §10.2 | yes | yes | compact group, filtered colimits of smooth discrete coefficients |
| 3.5 | SelmerIwasawaCohomology §2.12a | yes | yes | the local comparison, so the kernels do not depend on embeddings |
| 3.5 | SelmerIwasawaCohomology §2.28 | yes | yes | Check only: its (i) uses the conjugation action of σ without constructing it, so 3.5 duplicates nothing there |
| 3.5 | ProfiniteCohomology §2.4 | yes | yes | inner automorphisms act trivially |

Further sections opened and found as described: SelmerIwasawaCohomology §§2.12, 2.26, 2.27 and 4.29 (the Cassels–Tate pairing is the first paragraph under that heading); HeightsRationalPointsAndObstructions §§1.3 and 3.17a–3.17d; AbelianSchemesAndArithmeticModuli §A3.13 (the last unit of Layer A3); SatoTateGroups §8.8 (the last unit of Layer 8); ProfiniteCohomology §§6.2 and 10.5; AbelianVarietiesOverFiniteFields §5.3; EllipticCurves Layer 7; RiemannHypothesisStatementsAndConsequences (on main, in the family folder RiemannHypothesisForDirichletLFunctions; named only as the owner of what Scope excludes).

Pinned declarations opened at the pin, each under the name and file the README gives: `ContinuousCohomology.tateShafarevich`, `tateShafarevich_eq_ker_pi`; `TauCeti.AlgebraicGeometry.AbelianVariety` (fields `toOver`, `grpObj`, `isProper`, `geometricallyIntegral`), `dim`, `baseChange`, `prod`, `trivial`, `mulBy`, `IsIsogeny`, `IsIsogeny.baseChange`, `Hom.toSchemeHom`, `baseChangePointMulEquiv`, `baseChangePointMulEquiv_naturality_left`; `TauCeti.galoisSubgroup_index`, `galoisSubgroupEquiv`, `absoluteGaloisGroupExtend`, `isOpen_range_absoluteGaloisGroupExtend`, `index_range_absoluteGaloisGroupExtend`, `absoluteGaloisGroupRestrictEquiv`; `Place.Completion`; `TauCeti.ofDiscreteModule`, `ofDiscreteModuleMap`; `index_nsmul_eq_zero_of_res_eq_zero`, `isAddTorsion_continuousCohomology`, `continuousCohomology_preservesFilteredColimits` (`[CompactSpace G]`), `explicitConj1_eq_id_of_mem`; `TauCeti.TateModule`, `TateModule.exact_map`; `WeierstrassCurve.sha`, `mem_sha_iff`, `sha_eq_shafarevichTateGroup`, `finite_torsionBy_sha` (`[NeZero m]`), `dim_toAbelianVariety`, `toAbelianVarietyBaseChangeIso`. The docstring's sentence that the pin has ampleness and the Mumford line bundle on `A × A` is true (`LineBundleClass.IsAmple`; `mumfordLineBundle`).

Locators verified in the texts, by theorem number and printed page (the PDF has no front matter; the printed number was read from the running head): OAI26TSF Theorem 1.1 and the paragraph after it (p. 1), the paragraph on inputs of §1.1 (p. 2), Definition 1.2 and (1.1) (p. 2), Lemma 1.3 and its proof (p. 3, rendered), Corollaries 1.8 and 1.10 (p. 14), Proposition 2.24 (p. 40), Theorem 21.3 and Definition 21.4 (p. 517), Definition 23.1 (p. 532), Proposition 23.4 (p. 534), Theorem 29.1 (p. 595), the proof of Theorem 1.1 with `P = log p`, the bounds `P⁻⁴` and `c/P` (pp. 599–600), Corollaries 30.1 and 30.2 and the proof of Corollary 1.8 (p. 600), §30.2 and Proposition 30.3 (p. 601); OAI26ERH Theorem 1.1 (p. 1); OAI26RHE Theorem 3.5 (p. 114); OAI26CC, file ShaAV.lean, `finite_tateShafarevich` for a structure `AbVar (k : Type)` and the meet of the kernels over the infinite and the finite places.

Ownership: searched by object on main and at the heads of the open roadmap pull requests for the three predicates, the abelian p^∞ Selmer group, the invariance of geometric simplicity and symmetric principal models. No section of another roadmap states any of them. KatoEulerSystems on main names `Sel_(p^∞)(A/K)` as the direct limit of the Selmer groups of SelmerIwasawaCohomology §2.12a inside one target, the same object as 3.4, without a unit for it. No open pull request changes this roadmap or drops an id it cites.

## Not verifiable

- OAI26CC, file ShaFiniteness.lean, `WeierstrassCurve.Affine.Rat.finite_tateShafarevich` (cited in 3.1 and described in its first Check): the text I could read of this source is ShaAV.lean alone.
- OAI26lib: the description in Scope of the classes `SAV.NoSimpleBad` and `SAV.NoBad`, and the sentence that their content restricted to orders "is the period bound of 2.1", were not compared with their definitions; only the file using them was readable.
- That `Suggested.lean` elaborates: I ran no Lean; I read the file and the elaborated types supplied for its 18 declarations.
- AbelianSchemesAndArithmeticModuli §A3.11 and ProfiniteCohomology §§1.7, 2.4, 10.2 and 10.7 were read at their statements; their proofs were not followed.

## Source issues

- none

(The gap that round 1 pass a recorded at OAI26TSF, proof of Lemma 1.3, p. 3, is not in the source: the page as rendered decomposes over the algebraic closure, and the text layer loses the overline.)

## For the human reviewers

- Licence: lines 62–118 of `Suggested.lean` adapt the geometric-points carrier of openai/math, `lean/ComparatorChallenges/ShaAV.lean` (Apache-2.0 header); the docstring of `GeometricPoints` and the note on OAI26CC in `sources.toml` now say so. Whether the header asks for more is a licence question.
- Licence: all five sources are files of the repository openai/math, recorded as author pages; OAI26TSF is machine-written and not refereed, and the scope rests on the maintainers' decision 1.
- Sections 2.3, 2.4 and 3.3–3.5 state general facts that the README assigns to SatoTateGroups Layer 8, AbelianSchemesAndArithmeticModuli Layer A3 and SelmerIwasawaCohomology Layer 2, all on main; the round-1 repair kept them here. Whether they move is a maintainer's choice.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "99d685a013f31322aae9939e37d5a0d2625efb79", "job": "RT-TorsorPointsAndPairingIncrementsForTateShafarevichClasses~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->

# Review of EllipticCurveModularity (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 50 changed lines since `66d1f26`. The change splits Layers R29.1 and R29.3 into numbered sections (R29.1.1–R29.1.4, R29.3.1–R29.3.5), adds a *Needs:* line to each that lacked one and repoints six citations. The nine headings keep their titles and subjects, no layer or item is removed, and every supplier section the new *Needs:* lines cite exists and states what is used. There is no finding. There are four small corrections: two new *Needs:* lines in R29.3 omit an input their sections use, and two concern untouched text (R29.3.2 is already proved in the pinned Tau Ceti; the R29.1 Dependencies line misses inputs that §R29.1.3 uses). There are also two format notes on untouched text. None of these blocks, and nothing is left for the human reviewers to decide.

## C01 — The *Needs:* line of §R29.3.3 omits the conductor identification of R29.4 that its statement uses

An implementer who takes §R29.3.3 on its own is blocked at the level `N_E`. The statement asks for a newform of level `N_E`, and the route gets that level from EllipticCurveModularityTotallyReal §4.2, item 6, as the Artin conductor of the Weil–Deligne representation. It then identifies this with "`N_E` of R29.4" (README line 531). That identification is the "Conductor specialization" of R29.4 ("The conductor and its semistable comparison"), which defines `N_E` through NeronModelsAndSemistableAbelianVarieties §5.3a and proves `a_ℓ(V_r(E)) = v_ℓ(N_E)`. The new *Needs:* line (line 554) lists §R29.3.2, TotallyReal §§4.2 and 4.4, GL2AutomorphicRepresentationsAndTransfer R16.6.1–R16.6.2 and AutomorphicGaloisRepresentations §3.10, but nothing that supplies `N_E`.

There is no cycle at section level: "Conductor specialization" uses NeronModelsAndSemistableAbelianVarieties §§5.3a, 5.3g, ArithmeticGaloisRepresentations §§2.1, 3.3 and EllipticCurves, and nothing of R29.3. It would do to append "R29.4, *Conductor specialization* (which uses nothing of R29.3); NeronModelsAndSemistableAbelianVarieties §5.3a". The same applies to the 37a1 Check of §R29.3.2 (lines 504–509), which takes its obstruction from "the theorem in R29.4 giving the exact conductor". Its *Needs:* line (line 514) could mark that use as "R29.4, used by the Check only".

## C02 — The *Needs:* line of §R29.3.4 omits the integrality of newform coefficients that the last step uses

The route ends "every coefficient is rational and is also an algebraic integer, hence lies in ℤ". It attributes integrality to "the modular-form input, as in Cremona §2.6" (lines 586–587). The new *Needs:* line (line 589), "§R29.3.2; ModularForms Layer 5; ModularForms §8.2", names no provider of it: ModularForms §8.2 states the Galois-conjugate newform, not integrality. The pinned Tau Ceti has the step as `HeckeRing.GL2.Newform.isIntegral_qExpansion_coeff`: every Fourier coefficient of a newform is integral over ℤ, at every index (`TauCeti/NumberTheory/ModularForms/Newforms/NumberField.lean`). Adding that name to the line would close it.

The conjugate newform of the route is also at the pin, as `HeckeRing.GL2.Newform.exists_χ_eq_and_qExpansion_eq_map` (`Newforms/GaloisConjugate.lean`): for `σ : ℂ ≃+* ℂ` it gives a newform of the same level and weight with character `σ ∘ χ` and coefficients `σ(a_n)`. It could stand beside ModularForms §8.2.

## C03 — Untouched text: §R29.3.2 is proved in the pinned Tau Ceti but names no declaration

A reader of §R29.3.2 (README lines 462–516) cannot tell that the section is already complete. The pinned `TauCeti/AlgebraicGeometry/EllipticCurve/Modularity/Newform.lean` defines `WeierstrassCurve.IsNewformOf` (trivial character and agreement of `qExpansion` coefficients with `E.LFunction` at almost all primes). It proves cross-level uniqueness as `WeierstrassCurve.IsNewformOf.level_eq_and_coe_eq`, `WeierstrassCurve.IsNewformOf.qExpansion_coeff_eq` and `WeierstrassCurve.IsNewformOf.eq`, and dependence on almost-all coefficients only as `WeierstrassCurve.isNewformOf_congr`.

A one-line probe confirms that `IsNewformOf E F ↔ E.IsNewformOf F` holds by `Iff.rfl` against `Suggested.lean`'s definition (line 67). The section would keep its statements and add the line `*In Tau Ceti:* `WeierstrassCurve.IsNewformOf`, `WeierstrassCurve.IsNewformOf.level_eq_and_coe_eq`, `WeierstrassCurve.IsNewformOf.qExpansion_coeff_eq`, `WeierstrassCurve.IsNewformOf.eq`, `WeierstrassCurve.isNewformOf_congr`.` If the author wishes, `Suggested.lean` could import that module and use `WeierstrassCurve.IsNewformOf` in place of its own copy.

## C04 — Untouched text: the Dependencies of Layer R29.1 miss two suppliers that §R29.1.3 uses

The layer's Dependencies (lines 343–345) list EllipticCurves Layers 1, 2 and 4 and ModularCurves Layer 1.3. They omit ModularCurvesPartII §§3.9 and 5.6 and EllipticCurves Layer 6. The text of §R29.1.3 already used these on `main` (the isogeny dictionary, and "the descent and torsion theory of EllipticCurves Layers 2 and 6"), and its new *Needs:* line (line 303) names them. Adding them to the layer's line would make the two agree.

## N01 — Untouched text: three links into ModularForms point at headings that no longer exist

Lines 492, 585 and 1370: the anchors `#layer-5-strong-multiplicity-one-and-the-eigenform-characterization`, `#layer-8g-galois-stability-the-character-field-and-rationality` and `#layer-7-l-functions` match no ModularForms heading. Its Layers 5, 7 and 8 are "cross-level strong multiplicity one", "sharp L-series convergence" and "weight-one arithmetic and Galois stability". The old Layer 8G is now its §8.2.

## N02 — Untouched text: "Scope and ownership" names a consumer that is not a roadmap

Line 1604, "EllipticCurves Layer 7 and RankZeroOneBSD": no roadmap of that name is on `main` or in the merge order; RankZeroOneBSDPartII is.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Hauptmodul relation, n=3 (§R29.1.3; `three_isogeny_j`) | Barrios Table 1 second column; j=−25/2; u=−3,−27,0 | `j_{3,2}=(t+27)(t+3)³/t`; u=−2: j·u=25=(25)(1)³; u=−3,−27 give j=0; u=0 forces 729=0 | holds | none |
| Hauptmodul relation, n=5 (`five_isogeny_j`) | 11a1, v=−1/11; j=−25/2 | 11a1: j·v=122023936/1771561=(496/121)³; −25/2: v=−10 gives 125=5³; v=0 forces 125=0 | holds | none |
| Orientation (E as target) | all four X₀(15) j-values | rational u: −2, −729/2, −32, −729/32; rational v: −10, −40, −25/2, −25/8 | holds | none |
| 15-isogeny boundary (`fifteen_isogeny_j`) | GJL §19.1 values; v₅ | −25/2, −25·241³/8, −5·29³/32, 5·211³/2¹⁵ equal the four listed; v₅ = 2,2,1,1 | holds | none |
| Exclusion under good/multiplicative reduction at 5 | E1 = y²=x³−x²−8x+112 | good: v₅(j)=3v₅(c₄)∈3ℕ; mult.: v₅(j)<0; E1 type IV at 5, c₄³/Δ=2¹²5⁶/(−2¹³5⁴)=−25/2 | holds | none |
| Concrete models (§R29.1.4) | seven tuples | Δ, c₄ recomputed: −161051/496, −11/375376, −11/16, −648/225, 64/48, 37/48, −659664896/7936 | holds | none |
| Twist model of 11a1 by −1 | from 11a1 via b-invariants | y²=x³−4x²−160x−1264, x↦−x, sign: x³+4x²−160x+1264; Δ·2¹², c₄·2⁴ | holds | none |
| Vanishing of an algebraic integer (§R29.3.1) | α=2 in ℤ, P={2}; P infinite | 2∈(2), 2≠0 (finite P fails); norm N(α) divisible by infinitely many p forces 0 | holds | none |
| Attachment and uniqueness (§R29.3.2; C03) | Tau Ceti at pin; probe | `Iff.rfl` between the two predicates elaborates; `level_eq_and_coe_eq` gives M=M′ and equal functions | already proved | C03 |
| Existence (§R29.3.3; C01) | 11a1; TotallyReal §4.2 items 6–7 | t₃=a₃=−1, s₃=1; level = Artin conductor = 11 = N_E via R29.4 conductor | holds; input unlisted | C01 |
| Rationality (§R29.3.4, `IsNewformOf.coeff_int`; C02) | f₁₁; σ∈Aut(ℂ) | f₁₁ η-product: integer coefficients, a₂=−2; σ(a_n)=a_n by uniqueness; integral + rational ⇒ ℤ | holds; input unlisted | C02 |
| Conductor specialization (R29.4; touched by C01) | 11a1, 37a1, y²=x³−x | 11, 37 (multiplicative, f=1); 32 vs bad-prime product 2 (additive at 2) | holds | none |
| Elliptic coefficient summability (citation now EllipticCurves §3.4) | 11a1 over ℚ(√17), n=2,4 | −2−2=−4; 2+4+2=8; majorants 4√2, 20; §3.4 is the Hasse bound | holds | none |
| `rationalEndomorphisms_eq_int` | y²=x³−x; [−2] | [i] defined over ℚ(i), not ℚ; [−2] scalar −2, degree 4 | holds | none |
| `IsNewformOf.localPolynomial_eq` | 11a1, ℓ=2, ℓ=11 | ℓ=2: 1+2X+2X² (a=−2, ℓ∤11); ℓ=11: 1−X (a=1, ℓ∣M) | holds | none |
| `IsNewformOf.coeff_eq` | 11a1, n=0, 4, 121 | n=0: 0=0; a₄=(−2)²−2=2; a₁₂₁=1 | holds | none |
| `span_range_rationalTateRep` | y²=x³−x, r=5 and r=3 | restriction to G_ℚ(i): two characters swapped by conjugation, absolutely irreducible; Burnside: span = End | holds | none |
| `LFunction_LSeriesSummable` | s=7/4; s=3/2 | ideal exponent 5/4>1; at 3/2 exponent 1, excluded by strict inequality | holds | none |
| `IsNewformOf.exists_entire_completed_LSeries` | 11a1, M=11 | Fricke eigenvalue −1, sign = eigenvalue of −W₁₁ = +1 | holds | none |
| `modularity` | 11a1 | N=11, F=f₁₁, a₂=−2, a₃=−1 | holds | none |
| `exists_entire_completed_LSeries` | 37a1 | N=37, sign −1, admitted by w=±1 | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §R29.1.1 | EllipticCurves Layer 1 | yes, at this head (§§1.3, 1.7, 1.8, 1.12) | yes | degree; dual with `φ̂∘φ=[deg φ]`; separable iff `φ^*ω≠0`; `f²−tf+deg f=0` gives integrality over ℤ |
| §R29.1.1 | AbelianSchemesAndArithmeticModuli A0.2, A1.6 | yes, on main | yes | over `Spec K` the field carriers are equivalent with group laws and homomorphisms; relative dimension one is elliptic curves |
| §R29.1.1 | ModularCurves Layer 1.3 | yes, on main (§1.3) | yes | Zariski-locally on the base a pointed Weierstrass equation with unit discriminant; global over `Spec ℚ` |
| §R29.1.1 | FaltingsFinitenessAndIsogenyTheorems §R28.6.1(i) | yes, on main | yes | `Hom_K(E,E′) ≅ Hom_K(E_ab,E′_ab)` as groups, compatible with composition and degree; `K=ℚ` covered |
| §R29.1.2 | ArithmeticGaloisRepresentations §6.1 | yes, on main | yes | residual representation; E[ℓ] reducible iff rational cyclic ℓ-isogeny, stable lines are the kernels |
| §R29.1.2 | EllipticCurves Layer 1 | yes, at this head | yes | isogenies and kernels |
| §R29.1.3 | ModularCurvesPartII §3.9 | yes, on main | yes | level-H structures |
| §R29.1.3 | ModularCurvesPartII §5.6 | yes, on main | yes | over char-0 K, cyclic K-isogeny iff K-defined cyclic subgroup with K-isomorphic quotient |
| §R29.1.3 | EllipticCurves Layers 2, 4 and 6 | yes, at this head | yes | torsion; reduction and valuations; Mordell–Weil |
| §R29.3.2 | ModularForms Layer 5 | yes, on main (§5.1) | yes | cross-level strong multiplicity one with finite exceptional set |
| §R29.3.3 | EllipticCurveModularityTotallyReal §4.2 | yes, at this head | yes | items 6–7: exact level the conductor, `t_v=a_v(E)` |
| §R29.3.3 | EllipticCurveModularityTotallyReal §4.4 | yes, at this head | yes | every totally real K and every E, `K=ℚ` included |
| §R29.3.3 | GL2AutomorphicRepresentationsAndTransfer R16.6.1–R16.6.2 | yes, on main | yes | k≥2, χ(−1)=(−1)^k; conductor N; good trace a_p at k=2 |
| §R29.3.3 | AutomorphicGaloisRepresentations §3.10 | yes, at this head | yes | agreement with the classical `M_f` |
| §R29.3.4 | ModularForms Layer 5; §8.2 | yes, on main | yes | uniqueness; unique conjugate with `σ(a_n)`, `σ∘χ` (integrality: C02) |
| §R29.3.5 | ModularForms Layer 4 | yes, on main | yes | new/old and conductor (§4.1) |
| Elliptic coefficient summability | EllipticCurves §3.4 | yes, at this head | yes | the Hasse bound, AEC V.1.1; heading added in this pull request |

- Changed passages: nine headings gain ids with unchanged titles; eight *Needs:* lines added (§R29.1.1 kept its own); five citations repointed (§R29.3.5 twice, §R29.1.1, §R29.1.2, §R29.1.3) and "EllipticCurves Layer 3's" → "§3.4's"; each new target was checked against its section. Six layers at the merge base, six at the head, none retitled; no item removed; no block moved. No link anywhere in the tree points at the nine old anchors; layer citations from other roadmaps (RationalTwoTorsionTwoConverse, CMRankZeroConverse and others) still resolve. EllipticCurveModularityPartII, EllipticCurveModularityPartIIGL2TypeAbelianVarieties and CMRankZeroConverse cite §R29.3.5, §R29.1.1, §R29.3.1 and §R29.6 with the matching subjects.
- Seeded sample: Hauptmodul relations (Barrios, Theorem 2.3 and Table 1, p. 6; barrios lines 243–259), the 15-isogeny boundary (DDT §3.6, proof of Theorem 3.48, p. 102, ddt lines 3767–3781; González-Jiménez–Lario §19.1, p. 93, gonzalez-jimenez-lario lines 2889–2920), Elliptic coefficient summability (cited §3.4) and Conductor specialization (Serre 1970 n° 2.4 b)–c), p. 19-09, serre1970 lines 255–278; Brumer–Kramer §6, (6.1), p. 243, brumer-kramer lines 544–559; DDT Prop. 2.12(a), p. 57, ddt lines 2151–2165): 7 locators read and agree. Curve-level residual attachment, Exhaustive Γ₀ decomposition and Quadratic base change factorization lie in text the change does not touch and were not re-read.
- Library declarations opened at the pin: Mathlib `Int.eq_zero_of_abs_lt_dvd`, `Algebra.norm_eq_zero_iff`, `NumberField.RingOfIntegers`, `WeierstrassCurve.LFunction`, `WeierstrassCurve.Δ`, `WeierstrassCurve.c₄`; Tau Ceti `HeckeRing.GL2.Newform`, `Newform.level_eq_and_coe_eq_of_forall_notMem_prime_eigenvalue_eq`, `HeckeRing.GL2.Newform.isIntegral_qExpansion_coeff`, `HeckeRing.GL2.Newform.exists_χ_eq_and_qExpansion_eq_map`, `WeierstrassCurve.IsNewformOf` and its four theorems, `WeierstrassCurve.hasse_bound`: 17.
- Cross-roadmap citations resolved: the 17 rows above (10 roadmaps), plus the 4 consumer citations of the new ids.
- Dependency check: `depcheck: 34 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration and automatic checks: `Suggested.lean` (unchanged by this pull request) gives 12 `sorry` warnings and no other message; `#check @` of all 17 declarations matches the README statements, no lost binder; the probe of C03 elaborates; no `set_option`, no sorry'd data. All automatic checks passed; the one note (a bare `import Mathlib`) is form.
- Previous review (a different pull request, no finding): its C01 and C02 are repaired on `main` (README lines 1408–1422, 1691–1705). Its N01–N06 lie in text this change leaves alone; N03 and N06 are carried as N01 and N02 here, and N01, N02, N04 and N05 remain as they were (they are not raised again).
- Pull request text: "EllipticCurveModularity: R29.1 → 4, R29.3 → 5" agrees with the head (R29.1.1–R29.1.4, R29.3.1–R29.3.5). "Text is moved, not rewritten, except the *Needs:* paragraphs" and the citation repointing agree with the diff; no block moved in this folder, and no headline or Lean declaration was removed. Nothing changes outside the pull request's listed folders.

Overlap check: read EllipticCurveModularityPartIIGL2TypeAbelianVarieties, AlgebraicModularFormsAndSerreWeights and EllipticCurveModularityTotallyReal. The change adds no object. PartIIGL2TypeAbelianVarieties cites §R29.1.1 and §R29.3.1 (owner: this roadmap). AlgebraicModularFormsAndSerreWeights §7.5 owns the residual attachment predicate that R29.2 uses (owner: it). TotallyReal §4.4 owns the endpoint that §R29.3.3 specializes at `K=ℚ` (owner: it). Nothing is owned twice. The other open pull request changing this folder (the core-roadmap marking) merges cleanly with this one and drops no cited id.

Source independence: changed passages only: 23 changed passages (9 headings, 8 *Needs:* lines, 6 citation edits) carry citations and titles only, no source prose. The 3 seeded passages in the affected sections were compared with 5 sources (Barrios, DDT, González-Jiménez–Lario, Serre 1970, Brumer–Kramer): nothing shared beyond formulas, j-values and standard names. Largest share: Silverman (AEC) and Cremona, about 12 of some 60 locator mentions each. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline is the modularity theorem for elliptic curves over ℚ and its equivalent forms: newform of level exactly N_E, J₀ quotient, modular parametrisation and functional equation (Serre 1987 §4.6; Darmon–Diamond–Taylor 2007 §3.6; Carayol for the level). Existence is the `K=ℚ` case of EllipticCurveModularityTotallyReal §4.4. Rests on the README and that supplier's text.

## Not verifiable

- Silverman, AEC, and Cremona §2.6–2.7 (cited in untouched text of the changed sections): no legal copy held for this roadmap; not needed for the change.

## Source issues

- **Error** in gonzalez-jimenez-lario at §19.1, p. 93: the source calls the four noncuspidal rational points of X₀(15) CM points; their j-invariants (−25/2 and the others) are not algebraic integers, so none has CM. It should say they are non-CM points. Affects nothing.

## For the human reviewers

- none

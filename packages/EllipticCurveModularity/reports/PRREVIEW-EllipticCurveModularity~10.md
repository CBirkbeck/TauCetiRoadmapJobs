# Review of EllipticCurveModularity (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 75 changed lines since `a0d9a08`. In the new "Quadratic base change factorization" unit of R29.6, the four statements, the route and all five Checks were recomputed and hold, also at 3 and at a prime where both curves have additive reduction; every supplier section and consumer it cites says what the unit uses, the dependency check is clean, and the unchanged `Suggested.lean` elaborates with `sorry` as its only warning. There is no finding: two small corrections (the supplier contracts do not record the unit's new suppliers, and its routes re-derive three lemmas the pinned Tau Ceti proves) and seven format notes, five of them carried over in untouched text, none blocking. This change leaves nothing new for the human reviewers to decide.

## C01 — The supplier contracts do not record what the new unit takes from its suppliers

A reader who goes to "Scope and ownership" and "Exact supplier contracts" to see what this roadmap takes from each supplier finds ArithmeticGaloisRepresentations only for §§5.3 and 6.1–6.3 and EllipticCurves only for Layers 1–4 (README lines 1540–1542, 1647 and 1669). The new unit (lines 1355–1423) also uses ArithmeticGaloisRepresentations §1.3 (the projection formula), its §2.5 (local factors of induced representations and their additivity) and EllipticCurves Layer 5. At the pin, Layer 5 is realised by Tau Ceti declarations that the contracts table does not name. NeronModelsAndSemistableAbelianVarieties §5.3i is already recorded (line 1657).

One sentence after line 1660 would fix this: "For the quadratic base change factorization of R29.6, ArithmeticGaloisRepresentations §1.3 supplies the projection formula and §2.5 the local factors of induced representations and their additivity on direct sums. EllipticCurves Layer 5 supplies the quadratic twist, realised by Tau Ceti `WeierstrassCurve.quadraticTwist`, `WeierstrassCurve.isElliptic_quadraticTwist` and `WeierstrassCurve.quadraticTwistPointEquiv_map_eq_quadraticCharacter_smul_map` in `TauCeti/AlgebraicGeometry/EllipticCurve/QuadraticTwist/Basic.lean`."

## C02 — The routes for (2) and (4) re-derive lemmas the pinned Tau Ceti already proves

An implementer following the route of (4) (lines 1395–1398) would prove again that each series is not identically zero and that its continuation has finite order at 1. The route of (2) (line 1388) likewise derives multiplicativity of `n ↦ a_n(E_K)`. The pinned Tau Ceti `TauCeti/AlgebraicGeometry/EllipticCurve/LFunction.lean` proves, over every number field:

- `WeierstrassCurve.isMultiplicative_LFunction`;
- `WeierstrassCurve.LFunction_apply_one`;
- `WeierstrassCurve.analyticOrderAt_ne_top_of_isContinuationOn`: every `LSeries.IsContinuationOn` of the series to a connected open set has finite order at each of its points.

With these, (4) reduces to (3) plus Mathlib `analyticOrderAt_mul`. Naming the three declarations in the routes of (2) and (4) would be enough. The statements stay as written.

## N01 — Two Tau Ceti names in the new unit lack their namespace

`quadraticTwist E K` (line 1359) and `quadraticTwistPointEquiv` (line 1379) are `WeierstrassCurve.quadraticTwist` and `WeierstrassCurve.quadraticTwistPointEquiv` at the pin.

## N02 — Statement (2) can be stated at the pins

If the factorization is meant as a headline (CMRankZeroConverse's headline of its §4.4 rests on it), (2) is four lines against the pinned carriers. This elaborates with only the `sorry` warning, given `import TauCeti.AlgebraicGeometry.EllipticCurve.QuadraticTwist.Basic`:
`theorem LFunction_baseChange_eq_mul (E : WeierstrassCurve ℚ) [E.IsElliptic] (K : Type) [Field K] [NumberField K] [Algebra.IsQuadraticExtension ℚ K] : (E.baseChange K).LFunction = E.LFunction * (E.quadraticTwist K).LFunction`.
Otherwise nothing needs to change.

## N03 — Untouched text: the guide to the layers places R29.2 before R29.4, whose results its theorem uses

README, "How to read the build" and Layer R29.2 (line 406): the theorem that an attached form is residually attached at every prime needs R29.4. The guide could say that the definition comes first and the theorem after R29.4. There is no cycle.

## N04 — Untouched text: three links into ModularForms point at headings that no longer exist

README lines 483, 569 and 1350: the anchors `#layer-5-strong-multiplicity-one-and-the-eigenform-characterization`, `#layer-7-l-functions` and `#layer-8g-galois-stability-the-character-field-and-rationality` match no heading of ModularForms on `main`. That README's Layers 5, 7 and 8 are now titled "cross-level strong multiplicity one", "sharp L-series convergence" and "weight-one arithmetic and Galois stability".

## N05 — Untouched text: pinned declarations behind "supplied" facts are not named

README, "Coefficient and local-reduction notation" (lines 145–148): the zero/one normalization and coprime multiplicativity are Tau Ceti `WeierstrassCurve.LFunction_apply_one` and `WeierstrassCurve.isMultiplicative_LFunction`. The cross-level theorem in the contracts table (line 1598) is `HeckeRing.GL2.Newform.level_eq_and_coe_eq_of_forall_notMem_prime_eigenvalue_eq`.

## N06 — Untouched text: five lines of `Suggested.lean` exceed 100 characters

Lines 100, 102, 107, 109 and 115: the docstrings and signatures of the three `IsNewformOf` theorems.

## N07 — Untouched text: "Scope and ownership" names a consumer that is not a roadmap

README line 1577, "consumers include EllipticCurves Layer 7 and RankZeroOneBSD". No roadmap of that name exists on `main`, among the open roadmaps or in the merge order. The new paragraph of "Downstream consumers" (line 1465) names RankZeroOneBSDPartII, which does exist.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| (1) local factors, split prime | 11a1, ℓ=2, ℚ(√17) (17≡1 mod 8) | two primes of norm 2, trace −2: LHS (1+2T+2T²)²; a₂(E^K)=χ(2)·(−2)=−2: RHS (1+2T+2T²)² | holds | none |
| (1) inert prime, exponent `T^f` | 11a1, ℓ=2, ℚ(√5); ℓ=3, ℚ(i) | a_𝔭=α²+β²=4−4=0: 1+4T⁴ = (1+2T+2T²)(1−2T+2T²); at 3: a_𝔭=1−6=−5, 1+5T²+9T⁴ = (1+T+3T²)(1−T+3T²) | holds | none |
| (1) ramified prime | 11a1, ℓ=2, ℚ(√2); ℓ=3, ℚ(√−3) | E^K additive (inertia acts by χ_K): RHS P_ℓ(E)·1; E_K good, f=1: 1+2T+2T², resp. 1+T+3T² | holds | none |
| (1) multiplicative and additive | 11a1, ℓ=11, ℚ(i); 32a, ℓ=2, ℚ(i) | split 1−T, twist nonsplit 1+T (ddt Prop. 2.12), LHS (1−T)\|T² = 1−T²; 32a: E^K≅E additive, Ind invariants 0⊕0, both sides 1 | holds | none |
| (1) wrong exponent (negative control) | 11a1, ℚ(√5), `T` for `T^f` | gives 1+4T², degree 2 ≠ 4 | rejected, as the Check says | none |
| (2) Dirichlet convolution | 11a1, ℚ(√17), n=1,2,4 | a₁=1; a₂=−2+(−2)=−4 (two norm-2 ideals); a₄=2+4+2=8 (𝔭²,𝔭𝔭′,𝔭′²: 2,4,2) | holds | none |
| (3) completed function | conductor and Γ factors | N_E^{s/2}N_{E^K}^{s/2}=(N_E N_{E^K})^{s/2} (positive reals); (2π)^{−2s}Γ(s)²; sign w_E·w_{E^K}; N_E N_{E^K}=d_K²·N𝔣 | holds | none |
| (4) central orders | 32a over ℚ(i); 37a1 over ℚ(√−7) | 0+0=0, L(E_K,1)=L(E,1)²≠0; 1+0=1, matching L′(E/K,1)=L′(E,1)L(E^K,1) | holds | none |
| Check 5, y²=x³−x | twist by ℚ(i) | −y²=x³−x, x↦−x gives y²=x³−x over ℚ; L(E_K)=L(E)², sign w_E²=1 | holds | none |
| Route of (1) | hypotheses of AGR §2.5 and §1.3 | §2.5 needs v∤r and characteristic 0: r≠ℓ; Ind 1=1⊕χ_K over ℚ_r, r=2 included; (V⊗χ)^∨=V^∨⊗χ | holds | none |
| Downstream consumers paragraph | CMRankZeroConverse §4.4; RankZeroOneBSDPartII §§1.1, 2.3, 3.1 | §4.4 *Needs* line cites the unit; the three sections cite the gap whose contract (line 518) takes factorization and orders from it | holds | none |
| Elliptic coefficient summability (relied on) | E_K over K | stated for every number field; its ℚ(√17), ℚ(√5), ℚ(√2) values (−4, 8; trace 0; −2) equal the new Checks' values | holds | none |
| C02: pinned lemmas | over any number field | `isMultiplicative_LFunction`, `LFunction_apply_one`, `analyticOrderAt_ne_top_of_isContinuationOn` (connected open domain) present at the pin | already proved | name them |
| N02: (2) in Lean | four-line probe | `(E.baseChange K).LFunction = E.LFunction * (E.quadraticTwist K).LFunction` elaborates, `sorry` only | statable | offered |

- Changed passages: the new unit (README lines 1355–1423), two lines of R29.6 dependencies (1441–1442), the consumer paragraph (1464–1465); no Lean change; no heading or layer removed or retitled; of the seeded sample, only "Quadratic base change factorization" falls in the change, and "Elliptic coefficient summability", on which it relies, was read with it.
- Source locators: the changed passages cite none; ddt §2.2, Props. 2.11–2.13, pp. 57–58 (ddt lines 2132–2177), read for the nonsplit twist used in the ℚ(i) Check.
- Library declarations opened at the pin: Mathlib `WeierstrassCurve.localPolynomial`, `WeierstrassCurve.LFunction`, `WeierstrassCurve.LSeries` (`AlgebraicGeometry/EllipticCurve/LFunction.lean`), `analyticOrderAt_mul` (`Analysis/Analytic/Order.lean`), `LSeries_convolution`, `LSeries_mul` (`NumberTheory/LSeries/Convolution.lean`), `LSeries.tendsto_atTop`; Tau Ceti `WeierstrassCurve.quadraticTwist`, `isElliptic_quadraticTwist`, `quadraticTwistPointEquiv`, `quadraticTwistPointEquiv_map_eq_quadraticCharacter_smul_map`, the three lemmas of C02, `LSeries.IsContinuationOn`: 15.
- Cross-roadmap citations resolved: ArithmeticGaloisRepresentations §1.3 and §2.5, NeronModelsAndSemistableAbelianVarieties §5.3i, EllipticCurves Layer 5 on `main`; CMRankZeroConverse §4.4 and RankZeroOneBSDPartII §§1.1, 2.3, 3.1 at this head; none of the three suppliers cites this roadmap.
- Dependency check: `depcheck: 48 roadmaps, 187 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 12 `sorry` warnings and nothing else.
- Automatic checks: all passed; the one note (a bare `import Mathlib`) is form and gets no remark.
- Other open pull requests changing this README (#4628, #4629, #4770): each merges cleanly with this one in this folder, and none changes a heading of R29.6.

Downstream use: CMRankZeroConverse §4.4, `ord_(s=1) L(A_K,s) = 2·analyticRank(A)` for imaginary quadratic K, 4 clauses: continuation of A → R29.6 "Continuation and the functional equation"; L(A_K) = L(A)·L(A^K) → new unit (3); L(A^K) = L(A) → R29.3–R29.4 with ComplexMultiplicationAndExplicitReciprocity §1.1; order additivity → new unit (4), Mathlib `analyticOrderAt_mul`.

Overlap check: read EllipticCurveModularityPartIIGL2TypeAbelianVarieties (main and three open heads), AlgebraicModularFormsAndSerreWeights and EllipticCurveModularityTotallyReal; none states the quadratic base change factorization (TotallyReal's L(E/K,s)=L(π_E,s−1/2) is another statement); owner of the factorization: this roadmap, R29.6; ArithmeticStatisticsPartVI takes it as hypothesis data ("Modular comparison data and twists") and owns nothing of it; none of the 41 open new-roadmap heads mentions it.

Source independence: changed passages only: 9 passages (four statements, three routes, the sources line, the Checks) compared with 1 source (ddt §2.2, behind §5.3i), none shared; the changed passages cite no literature locator; no layer added, removed or reordered, so the arrangement stands as compared in earlier reviews.

Research link: The new factorization with additive central orders is the analytic step of Burungale–Tian 2025's rank-zero p-converse (CMRankZeroConverse §4.4, BT Theorem 3.1) and of the Gross–Zagier–Kolyvagin rank-zero/one arguments in RankZeroOneBSDPartII; the headline remains modularity over ℚ in Serre's 1987 formulation (§4.6). Rests on the README and those roadmaps' text.

## Not verifiable

- Deligne 1973, 3.8(ii), behind ArithmeticGaloisRepresentations §2.5's induction formula: not in the sources cache; the formula was checked by computation instead.
- Silverman, AEC VII.5, and Cremona §2.6 (untouched text): no legal copy read, as before.

## Previous review

The previous report (round 9, of the pull request that added this roadmap) had no finding and no small correction. Its N01–N05 lie in untouched text that this change leaves alone and are not repaired: they are N03, N04, N05, N06 and N07 here. Its N06 lapses: it concerned that pull request's generated dependency block, and this description's block lists no supplier.

## Source issues

- none

## For the human reviewers

- none

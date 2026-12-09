# Review of EllipticCurveModularity (pull request #4867 at 7183661)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 75 changed lines since `a0d9a08`. The new "Quadratic base change factorization" unit of R29.6 was recomputed in full at this head: its four statements, the route through induction and local factors, and all five Checks hold, including at inert, ramified, multiplicative and additive primes and in residue characteristics 2 and 3; the supplier sections it cites state what it uses, the dependency check is clean and `Suggested.lean`, which the change does not touch, elaborates with `sorry` as its only warning. There is no finding: two small corrections (the supplier contracts do not record the unit's new inputs, and two of its routes re-derive lemmas the pinned Tau Ceti proves) and six format notes, four of them in untouched text, none blocking. Nothing is left for the human reviewers to decide.

## C01 — The supplier contracts do not record what the new unit takes from its suppliers

A reader who consults "Scope and ownership" and "Exact supplier contracts" to learn what this roadmap takes from each supplier finds ArithmeticGaloisRepresentations only for §§5.3 and 6.1–6.3 and EllipticCurves only for Layers 1–4 (README lines 1540–1543, 1645 and 1669). The new unit (lines 1355–1423) also uses ArithmeticGaloisRepresentations §1.3 (the projection formula) and §2.5 (local factors of induced representations, additivity on direct sums), and EllipticCurves Layer 5, which the pinned Tau Ceti realises by declarations the contracts do not name. NeronModelsAndSemistableAbelianVarieties §5.3i is already recorded (line 1657).

One sentence after the paragraph ending near line 1660 would do: "For the quadratic base change factorization of R29.6, ArithmeticGaloisRepresentations §1.3 supplies the projection formula and §2.5 the local factors of induced representations and their additivity on direct sums; EllipticCurves Layer 5 supplies the quadratic twist, realised by Tau Ceti `WeierstrassCurve.quadraticTwist`, `WeierstrassCurve.isElliptic_quadraticTwist` and `WeierstrassCurve.quadraticTwistPointEquiv_map_eq_quadraticCharacter_smul_map` in `TauCeti/AlgebraicGeometry/EllipticCurve/QuadraticTwist/Basic.lean`."

## C02 — The routes for (2) and (4) re-derive lemmas the pinned Tau Ceti already proves

An implementer who follows the route of (4) (lines 1395–1398) proves again that each series is not identically zero and that its continuation has finite order at 1; the route of (2) (line 1388) likewise derives multiplicativity of `n ↦ a_n(E_K)` from unique factorization of ideals. The pinned `TauCeti/AlgebraicGeometry/EllipticCurve/LFunction.lean` has, for a curve over any number field, `WeierstrassCurve.isMultiplicative_LFunction`, `WeierstrassCurve.LFunction_apply_one` and `WeierstrassCurve.analyticOrderAt_ne_top_of_isContinuationOn` (every continuation of the series to a connected open set has finite order at each of its points). With these, (4) is (3) together with Mathlib `analyticOrderAt_mul`. Naming the three declarations in the two routes is enough; the statements stay as written.

## N01 — Two Tau Ceti names in the new unit lack their namespace

`quadraticTwist E K` (line 1359) and `quadraticTwistPointEquiv` (line 1379) are `WeierstrassCurve.quadraticTwist` and `WeierstrassCurve.quadraticTwistPointEquiv` at the pin.

## N02 — Statement (2) can be written at the pins

If the factorization is meant as a headline (CMRankZeroConverse §4.4 rests on it), (2) is statable: with `import TauCeti.AlgebraicGeometry.EllipticCurve.QuadraticTwist.Basic`, the statement `theorem LFunction_baseChange_eq_mul (E : WeierstrassCurve ℚ) [E.IsElliptic] (K : Type) [Field K] [NumberField K] [Algebra.IsQuadraticExtension ℚ K] : (E.baseChange K).LFunction = E.LFunction * (E.quadraticTwist K).LFunction` elaborates with the `sorry` warning only. Otherwise nothing needs to change.

## N03 — Untouched text: three links into ModularForms point at headings that no longer exist

README lines 483, 569 and 1350: the anchors `#layer-5-strong-multiplicity-one-and-the-eigenform-characterization`, `#layer-7-l-functions` and `#layer-8g-galois-stability-the-character-field-and-rationality` match no heading of ModularForms, whose Layers 5, 7 and 8 are titled "cross-level strong multiplicity one", "sharp L-series convergence" and "weight-one arithmetic and Galois stability".

## N04 — Untouched text: the declarations behind two "supplied" facts are not named

README, "Coefficient and local-reduction notation" (lines 145–148): the value 1 at `n = 1` and coprime multiplicativity are Tau Ceti `WeierstrassCurve.LFunction_apply_one` and `WeierstrassCurve.isMultiplicative_LFunction`.

## N05 — Untouched text: five lines of `Suggested.lean` exceed 100 characters

Lines 100, 102, 107, 109 and 115.

## N06 — Untouched text: "Scope and ownership" names a consumer that is not a roadmap

README line 1577, "consumers include EllipticCurves Layer 7 and RankZeroOneBSD": no roadmap of that name exists in the repository or in the merge order. The new paragraph of "Downstream consumers" (line 1465) names RankZeroOneBSDPartII, which does.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| (1), split prime | 11a1, ℓ=2, ℚ(√17) (17≡1 mod 8) | two primes of norm 2, trace −2: LHS (1+2T+2T²)²; χ_K(2)=1, a₂(E^K)=−2: RHS (1+2T+2T²)² | holds | none |
| (1), inert prime | 11a1, ℓ=2, ℚ(√5) | norm-4 trace (−2)²−2·2=0: LHS 1+4T⁴; RHS (1+2T²)²−4T² = 1+4T⁴ | holds | none |
| (1), exponent `T^f` (negative control) | same, `T` for `T²` | 1+4T², degree 2 against 4 | rejected, as the Check says | none |
| (1), ramified prime | 11a1, ℓ=2, ℚ(√2) | E_K good, f=1: 1+2T+2T²; E^K additive (inertia acts by χ_K, no invariants): 1 | holds | none |
| (1), multiplicative prime | 11a1, ℓ=11, ℚ(i) (11≡3 mod 4, inert) | E split 1−T; twist nonsplit 1+T; norm-121 prime 1−T at T²: both sides 1−T² | holds | none |
| (1), both additive | y²=x³−x, ℓ=2, ℚ(i) | E^K≅E additive at 2, E_K additive at the prime above 2: 1 = 1·1 | holds | none |
| (2), convolution | 11a1, ℚ(√17), n=1,2,4 | a₁=1·1; a₂=−2+(−2)=−4; a₄=a₁a₄+a₂a₂+a₄a₁=2+4+2=8, equal to ideal count 𝔭²,𝔭𝔭′,𝔭′²: 2,4,2 | holds | none |
| (3), completed function | product of the two completions | N_E^{s/2}N_{E^K}^{s/2}(2π)^{−s}(2π)^{−s}Γ(s)Γ(s) = (N_E N_{E^K})^{s/2}(2π)^{−2s}Γ(s)²; sign w_E·w_{E^K}∈{±1} | holds | none |
| (4), central orders | y²=x³−x over ℚ(i); general | series → 1 as s→+∞ (first coefficient 1), so not zero; L(E_K)=L(E)², order 2·ord, sign w_E²=1 | holds | none |
| Check 5, isomorphic twist | y²=x³−x by −1 | −y²=x³−x; x↦−x gives y²=x³−x over ℚ (EllipticCurves Layer 5 states this instance) | holds | none |
| Route of (1) | hypotheses of the cited sections | §2.5 induction formula needs v∤r, characteristic 0: r≠ℓ taken; §1.3 has `Ind(Res M ⊗ U) ≅ M ⊗ Ind U`; (V⊗χ)^∨=V^∨⊗χ as χ²=1; 5.3i over any number field | holds | none |
| Elliptic coefficient summability (cited) | E_K over quadratic K | stated for every number field; its values −4, 8 (ℚ(√17)), trace 0 (ℚ(√5)), −2 (ℚ(√2)) equal those of the new Checks | holds | none |
| Downstream consumers paragraph | CMRankZeroConverse §4.4; RankZeroOneBSDPartII §§1.1, 2.3, 3.1 | §4.4 needs line names the unit; §§1.1, 2.3 and Layer 3 cite the contract whose text takes factorization and orders from the unit | holds | none |
| C02 | Tau Ceti at the pin | the three declarations present in `EllipticCurve/LFunction.lean`, stated for `W` over a number field | already proved | name them |
| N02 | four-line probe statement | elaborates, one `sorry` warning, no other message | statable | offered |

- Changed passages: the new unit (README lines 1355–1423), two lines of the R29.6 dependencies (1441–1442), the consumer paragraph (1464–1465); no Lean change; no heading, layer or item removed or retitled (6 layers at the merge base, 6 at the head). The folder is identical to the head the previous review read.
- Seeded sample: of the eight targets only "Quadratic base change factorization" lies in the change; "Elliptic coefficient summability", which it cites, was read with it. The changed passages carry no literature locator and the README flags none as unverified.
- Library declarations opened at the pin: Mathlib `WeierstrassCurve.localPolynomial`, `WeierstrassCurve.LFunction`, `WeierstrassCurve.LSeries` (`AlgebraicGeometry/EllipticCurve/LFunction.lean`), `analyticOrderAt_mul` (`Analysis/Analytic/Order.lean`); Tau Ceti `WeierstrassCurve.quadraticTwist`, `isElliptic_quadraticTwist`, `quadraticTwistPointEquiv`, `quadraticTwistPointEquiv_map_eq_quadraticCharacter_smul_map`, `isMultiplicative_LFunction`, `LFunction_apply_one`, `analyticOrderAt_ne_top_of_isContinuationOn`: 11.
- Cross-roadmap citations resolved: ArithmeticGaloisRepresentations §1.3 and §2.5 (at this head, where the pull request adds to that README without touching either section), NeronModelsAndSemistableAbelianVarieties §5.3i, EllipticCurves Layer 5; consumers CMRankZeroConverse §4.4 and RankZeroOneBSDPartII §§1.1, 2.3, 3.1. All six roadmaps are on `main`.
- Dependency check: `depcheck: 36 roadmaps, 167 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 12 `sorry` warnings and no other message; no `set_option`, no sorry'd data.
- Automatic checks: all passed; the one note (a bare `import Mathlib`) is form and gets no remark.
- Pull request text: the row "EllipticCurveModularity | Layer R29.6, Quadratic base change factorization", the retained RankZeroOneBSDPartII contract (root sign −1 not given by the unit), 32 units in 13 suppliers, 10 retained contracts, 31 README files and "no Lean file changes" agree with this head. No file outside the roadmap folders is changed.

Downstream use: CMRankZeroConverse §4.4, `ord_(s=1) L(A_K,s) = 2·ord_(s=1) L(A,s)` for a CM curve and its imaginary quadratic field, 4 clauses: continuation of `L(A,s)` → R29.6 "Continuation and the functional equation"; `L(A_K) = L(A)·L(A^K)` → new unit (2)–(3); `L(A^K) = L(A)` → R29.3–R29.4 with ComplexMultiplicationAndExplicitReciprocity §1.1 (that consumer's route); additivity of orders → new unit (4), Mathlib `analyticOrderAt_mul`.

Overlap check: read EllipticCurveModularityPartIIGL2TypeAbelianVarieties, AlgebraicModularFormsAndSerreWeights and EllipticCurveModularityTotallyReal; none states the quadratic base change factorization (TotallyReal uses the identity once inside a Check, AlgebraicModularFormsAndSerreWeights not at all); the only READMEs in the tree that name it are this one and its two consumers, CMRankZeroConverse and RankZeroOneBSDPartII, which cite it; owner: this roadmap, R29.6. The other open pull requests that change this tree (the two section-id revisions and the pin bump) conflict with this pull request only in other folders and drop no id this README cites.

Source independence: changed passages only: 9 passages (four statements, three routes, the sources line, the Checks) compared with 2 supplier texts and 1 source behind them (Darmon–Diamond–Taylor §2.2 as quoted by §5.3i), none shared; the changed passages cite no literature locator; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The factorization with additive central orders is the analytic step in the rank-zero CM converse planned in CMRankZeroConverse §4.4 and in the Gross–Zagier–Kolyvagin arguments of RankZeroOneBSDPartII; the roadmap's headline remains modularity of elliptic curves over ℚ and its equivalent forms (Darmon–Diamond–Taylor 2007; Serre 1987). Rests on the README and those two roadmaps' text.

## Not verifiable

- Deligne 1973, 3.8(ii) and 3.9, behind ArithmeticGaloisRepresentations §2.5's induction formula: not among the texts held for this roadmap; the formula was checked on the five instances of the table instead.
- Silverman, AEC, and Cremona §2.6 (untouched text): no legal copy read, as in earlier rounds.

## Previous review

The previous report had no finding. Its two small corrections are not repaired, since the folder is unchanged since the head it read: C01 (supplier contracts, lines 1540–1543 and 1645–1669 still list ArithmeticGaloisRepresentations §§5.3, 6.1–6.3 and EllipticCurves Layers 1–4 only) and C02 (the routes at lines 1388 and 1395–1398 name no pinned declaration) are C01 and C02 here. Of its format notes, N01 and N02 are N01 and N02 here; N04, N05 (in part), N06 and N07 are N03, N04, N05 and N06; its N03, on the order of the guide to the layers, is not raised again.

## Source issues

- none

## For the human reviewers

- none

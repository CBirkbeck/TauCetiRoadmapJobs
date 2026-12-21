# Repair of the design review of RankGapsOnThickCrossesPartII (round 2)

Review: REV-DESIGN-RankGapsOnThickCrossesPartII at head 1d45c6d. Files changed: `packages/RankGapsOnThickCrossesPartII/design/README.md`, `design/plan.json` and `sources.toml`. There is no `Suggested.lean` at the design stage, so nothing was elaborated and no Lean command was run. No supplier addition is proposed.

## F01 (P1) — applied differently

Old → new: Part I's numbered contracts exist in its board design. The last repair is FIX-DESIGN-RankGapsOnThickCrosses~3, commit 4583d25; the review read only its `target.md`. I resolved every Part I id cited here against that design and fixed three slips. The 8.3 Check now assumes π smooth (§1.4(i)), the 14.3 Needs add §§2.9 and 4.1, and the Contracts add §0.3.

Evidence:

- Part I's design README (board package `packages/RankGapsOnThickCrosses/design/README.md` on its design branch) has every id cited here, with the content used. See the supplier table below. Its evaluation-goodness (§6.3) opens with "restriction of sections of H^{3mT} from D_n to D_A is bijective for A ≤ n ≤ qA and m ≤ 4", which is the clause F03 needs.
- Part I's own open review round (REV-DESIGN-RankGapsOnThickCrosses~3) raises two findings. One is a Check of §1.3 in characteristic 3, the other the Needs of §2.7(iii). Neither renumbers a section. This design cites §1.3 only for its definitions and does not cite Part I §2.7, so neither finding changes a contract used here.
- Not done, as the review asks: no Part I construction is restated here, so Part I keeps ownership.
- Whether Part I's design is accepted is outside this package (see For the maintainer).

## F02 (P1) — applied

Old → new: 15.2's hits used #M = r·p^{2e}, vacuous over imperfect k. They now assume [k : k^p] finite and π smooth, and use #M = r·ρ_e, where ρ_e = p^{2e}·[k : k^p]^e is the rank of F_e (route via SchemeAndStackFoundations §0.29). Pushes of every such M exist. For [k : k^p] infinite, hits are undefined.

Evidence:

- Route: X is smooth of pure relative dimension 2 over k. Its absolute Frobenius is F_{X/k} (finite, flat, rank p²: `AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension`) followed by the projection X^{(p)} → X (`AlgebraicGeometry.Scheme.Hom.relativeFrobenius_fst`). That projection is the base change of Spec k → Spec k (x ↦ x^p), of rank [k : k^p]. Ranks multiply along iterates, and [k : k^{p^e}] = [k : k^p]^e by the tower k ⊇ k^p ⊇ ⋯ ⊇ k^{p^e}.
- Existence of pushes: a calm G restricts to a neutral bundle on D_{hp^e}. 15.1(ii) then gives a push of index D × [r] with #D = ρ_e, and any bijection D × [r] → M re-indexes it. So no hit is a condition on an empty set.
- The 15.2 Check now tests the review's K(s) example: ρ_1 = 8, with fibre basis s^a u^b v^c. For a perfect field, ρ_e = p^{2e} gives back r·p^{2e}. 15.3's definition and 15.9's count were adjusted to match. 15.3's theorems (k algebraically closed) are unchanged.
- The Caution now says that OAI26lib's `HitsCarrier` (JetCompression/Spec.lean, OAI26lib line 43–50) uses r·p^{2e}. That agrees with this definition only over a perfect field.

## F03 (P2) — applied

Old → new: 13.2's glueing cited "rigidity of scalar sections of degree ≤ 3T". It now uses rigidity at 2U, 3U, 4U (glueing) and U, 2U (detection), U = 3T. This is the first clause of Part I §6.3, H^{j·3T} for 0 ≤ j ≤ 4. A new Check computes the twists at T = 1.

Evidence: OAI26lib `ScalarGood` (EvaluationRecovery/Eval.lean, OAI26lib line 55–57) has m ≤ 4. `glue_cross` (Koszul.lean, line 163–169) uses FixedOnCut at U+U, U+U+U and U+U+U+U. `ScalarGood.glue` (line 202–213) takes U = 3T, and `ScalarGood.detect` (line 193–200) uses m = 1, 2. Part I §6.3 states m ≤ 4, so the recovery theorem is unchanged. The plan gains the test "rigidity twists" (now 93 tests).

## F04 (P2) — applied

Old → new: the 9.5 Check "The growth bound is sharp in shape" becomes "The growth allowance is coarse". At g = w the allowance h·w·2d is the whole band; truncating only at the Y marks gives h·g·d (8w against 4w for h = 1, d = 4). (b) stays coarse, which is all (c) and 15.6 use.

Evidence: the division argument is the route's own (truncate, then divide the kernel by α_Y^g). α_W = 1 − t is a unit of k[[t]] at a W mark, so the quotient stays in the scalar space for L. 15.6 and (c) need only some bound linear in g, so the coarse (b) suffices.

## F05 (P2) — applied

Old → new: the 8.2 Check "dim ℬ_{n,w}^{[2]²} = 4nw = dim ℬ_{2n,2w}" now reads ℬ_{n,w}(S)^{[2]²} of dimension 4·n·w·#S and ℬ_{2n,2w}(S) of dimension 2n·2w·#S (8.1). With n = w = 1 both are 8 for #S = 2 and 0 for S empty. The plan test is changed to match.

Evidence: 8.1 gives dim ℬ_{n,w}(S) = n·w·#S, and so does OAI26lib `finrank_band` (LaurentJets/Band.lean, line 76–78; d·b·card S).

## F06 (P2) — applied

Old → new: the 10.3 Check "Vacuity at σ = ∅" becomes "Recovery at σ = ∅": one (empty) family, Recovery holds, the span clause keeps content. The 12.2 Check now says where σ ≠ ∅ is used (reading a leading word as a slice) and gives an example where the span clause fails.

Evidence: with σ = ∅ the span clause of 10.4 at n = 1, for 𝔞 = 0 and H = V = k, reads k ∩ k ⊆ 0, which is false. So that slot has no vacuum structure with σ = ∅, while the density-1 toy structure of the Layer 10 Examples exists. OAI26lib keeps this clause (`Vacuum.v_span`, FrobeniusGraphDetection/Spec.lean, line 160–162). `Hidden.zero [Nonempty v.σ]` (VacBase.lean, line 199–216) builds the full word with `choose! u`, which is where σ ≠ ∅ enters. 12.4 gets σ ≠ ∅ from ρ > 0.

## F07 (P2) — applied

Old → new: the 15.5 Check matched the stitched margin to "the constant margin b on [2]² × {∗}". It now matches the digit margin μ_b on [2]² × {∗} (9.4(d)); at b = 0 both are 1 on a quarter of the entries, the constant margin nowhere. The constant margin Rb is on the side of E.

Evidence: for R = 2 and b = 0, μ_b = (0, 0, 0, 1) and the constant margin is (0, 0, 0, 0), so value-1 frequencies are 1/4 and 0. The 15.5 definition already gives the side of E the constant margin Rb.

## F08 (P2) — applied

Old → new: 15.7 said Θ_w "is defined when T vanishes at a + b′ < h". It now says Θ_w is defined for all letters, since π_w is total (8.1); the vanishing clause gives the untruncated sum horizontal order ≥ 0. The "Low letters" Check computes π_1(t^{−1}) = 0. The 8.1 Check separates the order-≥ 0 jets from π_3's domain.

Evidence: 8.1 defines π_w on all jets and its Check already computes π_1(t^{−1}) = 0. OAI26lib `transMatrix` (BoundedGerbeExponent/Letters.lean, line 49–55) has no vanishing hypothesis. The theorem keeps the framing hypothesis, which the route needs to identify the truncation with the tip of e(A·H)/α_Y^h.

## Small corrections and the questions

- **C01 — applied.** The 0.13 Locator now reads "CoherentSheaves/BoundEval.lean (regular_eval) for (i), and CoherentSheaves/BoundFactor.lean (regular_factor_eval, bound_factor) for the factoring step". The same change is made in the plan locator and the `sources.toml` OAI26lib locator. `regular_eval` is at OAI26lib BoundEval.lean line 53–56.
- **C02 — applied.** The 9.5 Locator now reads "BoundedGerbeExponent/Veil.lean (veil, veil_smul_horiz, horiz_prod, veil_le_twist, finrank_veil) for the scalar spaces and (a)–(c), and BoundedGerbeExponent/Row.lean for words and correction". The declarations are at Veil.lean lines 51, 70, 88, 98 and 119. The plan locator is changed to match.
- **Question 2 (tilt composition) — applied.** The Conventions now read c_{T∘S} = S^*(c_T)·c_S^r, which is c_T·c_S^r when S is over k. The Witness adds the case S = absolute 2-Frobenius over 𝔽₄ with c_T a generator ω, where S^*(ω) = ω² ≠ ω. Part I §1.3 lets tilts be absolute Frobenii (§1.4), so the general formula is needed. The iterate formula for Q^e (Q over k) is unchanged.
- **Question 1 (§0.11 statability) — answered here; no README change.** 0.11 is stated with ordinary schemes and quasi-coherent modules, but two maps are missing at the pins. One is the canonical map E(X ∖ S) ⊕ ∏_s Ê_s → ∏_s Ê_s[1/f_s] from sections on the affine complement and completed stalks. The other is the boundary map of that sequence into H¹(X, E), through local cohomology H¹_S. SchemeAndStackFoundations §2.7 owns local cohomology but has no completion comparison. Statability is for the acceptance file at the package stage.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 15.2 hits, imperfect k | k = K(s), K perfect, p = 2, e = 1, r = 1 | [k : k²] = 2; ρ_1 = 2²·2 = 8; fibre basis s^a u^b v^c, a, b, c ∈ {0, 1}, 8 elements; old #M = 4 matched no push | old definition vacuous, new one examines index size 8 | F02 |
| 15.2, perfect k | k = 𝔽̄_p, e = 1, 2 | [k : k^p] = 1, so ρ_e = p^{2e}: 4 and 16 for p = 2 | recovers r·p^{2e} | F02 |
| 15.2, tower | [k : k^p] = m, e = 2 | [k : k^{p²}] = [k : k^p]·[k^p : k^{p²}] = m·m (Frobenius k ≅ k^p) | ρ_2 = p⁴m² = ρ_1² | F02 |
| 15.2, existence | r = 1, ρ_e = 8, M of size 8 | D × [1] has 8 elements; bijection onto M | a push of index M exists | F02 |
| Conventions, tilt constant | k = 𝔽₄ = {0, 1, ω, ω²}, S absolute 2-Frobenius, c_T = ω | S^*(ω) = ω²; ω² = ω + 1 ≠ ω | old formula wrong for S not over k | Question 2 |
| 8.2 dimensions | n = w = 1, R = 2; #S = 2; S = ∅ | 4·1·1·2 = 8 and 2·2·2 = 8; both 0 for S = ∅ | agree; old "4" wrong | F05 |
| 9.5 growth | h = 1, d = 4, g = w | whole band h·w·2d = 8w; Y-only truncation h·g·d = 4w | (b) is coarse, not sharp | F04 |
| 13.2 rigidity | T = 1, U = 3 | glueing twists 2U, 3U, 4U = 6, 9, 12; detection U, 2U = 3, 6; old range ≤ 3 | m ≤ 4 (twists ≤ 12) covers both | F03 |
| 15.5 margins | R = 2, b = 0 | μ_b = (0, 0, 0, 1); constant b = (0, 0, 0, 0); value-1 frequencies 1/4 and 0 | matches the digit margin only | F07 |
| 15.7 low letters | h = w = 1, a = b′ = 0 | ω = t^{−1}, horizontal order −1; π_1(t^{−1}) = 0 | Θ_w defined; letter has no effect | F08 |
| 8.1 band | x·t^{−2}, w = 3 | horizontal order −1; π_3(x·t^{−2}) = 0 | outside the bands, inside π_3's domain | F08 |
| 10.3 Recovery | q = 2, σ = ∅ | words on Pos ∖ {i} into ∅: 0; families: 1 (empty) | Recovery holds | F06 |
| 10.4 span at σ = ∅ | C = k, 𝔞 = 0, H = V = k, n = 1 | (k + 0) ∩ (k + 0) = k ⊆ 0 false | structure not vacuous | F06 |
| 8.3 Check | X = ℙ² (π smooth) over 𝔽̄_p; λ ∈ 𝔽_{p²} ∖ 𝔽_p | F a tilt by §1.4(i); λ^p ≠ λ; Inf_{p,1}(λ) = λ | over k needed | F01 |

## Supplier citations in the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | RankGapsOnThickCrosses §§0.3, 1.4 | yes | yes: Godement points; Frobenius tilts with the canonical F^*L ≅ L^{p^e} (§0.8(a)) | §0.3 added to Contracts |
| 0.13 | RankGapsOnThickCrosses §0.4 | yes | yes: (b) generation, (c) tensor rule | locator only changed |
| 8.3 Check | RankGapsOnThickCrosses §1.4(i) | yes | yes: Frobenius of X smooth of pure relative dimension 2 over a perfect field is a tilt | Check now assumes π smooth |
| 9.5 | RankTestsAndBlockApproximation §8.2; RankGapsOnThickCrosses §§0.6, 6.4 | yes | yes: vaults and words; divisor sequences; correction of rows | Needs unchanged |
| 13.2 | RankGapsOnThickCrosses §§0.6, 1.3, 6.3 | yes | yes: §6.3 first clause, H^{3mT}, m ≤ 4 | F03 |
| 14.3 | RankGapsOnThickCrosses §§0.2, 2.8, 2.9, 3.1, 3.3, 4.1, 4.2, 5.2, 6.2, 6.3, 6.4, 7.2 | yes | yes: §2.9 batches and balanced functions; §4.1 the regularisation condition | §§2.9, 4.1 added |
| 15.2 | RankGapsOnThickCrosses §§0.8, 1.2, 2.3, 2.8 | yes | yes: §0.8(b) cartesian square, (c) fibre; panels; twisted bundles; calm | §1.4 replaced by §0.8 |
| 15.2 | RankTestsAndBlockApproximation §§1.1, 1.3 | yes (board design) | yes: repertoires; approximability | unchanged |
| 15.2 | SchemeAndStackFoundations §0.29 | yes (main ef656da) | yes: relative Frobenius of a smooth morphism of relative dimension n is finite, flat, of rank p^n; π₁ ∘ F_{X/S} = F_X | added |
| 15.3 | RankGapsOnThickCrosses §2.8; RankTestsAndBlockApproximation §§4.1, 6.2, 8.7; PlanarPricesInPositiveCharacteristic §6.4 | yes | yes | unchanged; field clause added to the definition |
| 15.7 | RankTestsAndBlockApproximation §8.2; RankGapsOnThickCrosses §2.3 | yes | yes: affine reading; frames | unchanged |
| 15.9 | RankTestsAndBlockApproximation §§1.7, 8.2; RankGapsOnThickCrosses §2.8 | yes | yes | count now r·ρ_e = r·p^{2e} |

The two Tau Ceti names added to the SchemeAndStackFoundations contract were checked at the pin. `AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension` is in Frobenius/Smooth.lean, and `AlgebraicGeometry.Scheme.Hom.relativeFrobenius_fst` in Frobenius/Relative.lean. SchemeAndStackFoundations §0.29 lists both.

## Checks

Dependency check (`gate --candidate … --only RankGapsOnThickCrossesPartII`), exit 0:

```
candidate: RankGapsOnThickCrossesPartII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 61 roadmaps, 218 edges, 0 problem(s)
```

It prints no UPWARD and no CYCLE line.

Section check (`gate --sections … --name RankGapsOnThickCrossesPartII`), exit 1:

```
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:608: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:818: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:867: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1096: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1287: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1520: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1714: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1715: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1755: PlanarPricesInPositiveCharacteristic §6.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1755: RankTestsAndBlockApproximation §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1755: RankTestsAndBlockApproximation §6.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1755: RankTestsAndBlockApproximation §8.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1853: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1893: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1940: RankTestsAndBlockApproximation §1.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1940: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1973: RankTestsAndBlockApproximation §1.7: no roadmap has that name
sections: 17 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These are the same 17 lines the review set aside. They are all citations of RankTestsAndBlockApproximation and PlanarPricesInPositiveCharacteristic, whose accepted designs are on the board but not yet on main. Editing a citation cannot clear them. To check them, I cloned content main (ef656da) into scratch and added these READMEs: the two supplier designs from the board, Part I's design at 4583d25, and this README. `check_sections.py --roadmap RankGapsOnThickCrossesPartII` then printed "0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors". The clone was then deleted.

Other checks:

- Plan validator (`design.validate_plan`): `[]`. Design summary: "9 layers, 39 targets, 93 tests, 0 gaps" (was 92 tests; F03 adds one).
- README scans run on the untagged text: process residue, LaTeX, pull-request numbers, private paths, layer ids and target ids. Every scan returned `[]`. The manifest text check returned `[]`. No manifest field exceeds 1000 characters.
- No section anchor was added, changed or removed. No line of the README is over 100 characters.
- Ownership: the overlap report finds no open pull request that changes this roadmap or drops a cited id. No new notion is owned: ρ_e is a quantity inside 15.2.

## For the maintainer

- **Part I first.** Part II cites Part I's numbered contracts, which exist only in Part I's board design. Accept Part II's design after Part I's. Part I's open review round does not touch the ids used here (see F01).
- **Consumer effect of F02.** TwistedBundlesAndHermitianPencilsPartIV uses 15.2. Hits and compression now carry the hypotheses [k : k^p] finite and π smooth (a board, Part I §1.3, already has π smooth). Over a perfect field, the index size r·p^{2e} is unchanged.
- **Question 1** is answered above. The missing carriers for stating 0.11 at the pins are the completion comparison map and the boundary through local cohomology. The package stage should assess them.
- **Licence**: unchanged from the review's note; no code is adapted at the design stage.

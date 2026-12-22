# Review of RankGapsOnThickCrossesPartII (pull request #7710 at cda49c5)
**Verdict:** accepted

**Summary.** Accepted, with no finding. The principal law, the detection law, the score gap and bounded exponent carry the hypotheses of the OAI26lib statements and of the Part I and RankTestsAndBlockApproximation sections they rest on. Every Check and worked example recomputed here holds, and so do the Checks of the two new SchemeAndStackFoundations sections. There are two small corrections and one format note, none blocking: the Lean statement is restricted to one universe although the Conventions say no statement is, and the three SchemeAndStackFoundations additions share their numbers with additions of other open pull requests. One licence question is left to the human reviewers.

## C01 — The Lean detection law is restricted to one universe, although the Conventions say no statement is

The Conventions (line 56) say that "no universe restriction is part of any statement", and 12.4 is stated for every field k. But `detection_law` and the Layer 10 declarations take k, C, ι₀, ι, the twists, the symbols, σ, and the rows, columns and terms of a test in `Type` (`Suggested.lean`, lines 57, 89, 135 and 337). A reader comparing the two therefore finds the Lean statement narrower than the README's.

The smallest repair is a clause in the "Formal statements" bullet saying that the Lean file takes these in `Type`, as RankTestsAndBlockApproximation does for its own §8.1 declarations, which are restated here. Generalising the binders would also work.

## C02 — The three SchemeAndStackFoundations additions share their numbers with additions of other open pull requests

This pull request adds SchemeAndStackFoundations §0.32 (monomial bases over R-th powers), §0.33 (frames of finite locally free direct images) and §2.26 (the two-lattice sequence). Other open pull requests add different sections under the same numbers:

- **§0.32:** #4629, #7685 and #7690;
- **§0.33:** #4629 and #7685;
- **§2.26:** #7673 and #7685.

The second to merge renumbers its addition and its citations.

The supplier this roadmap rests on most, RankGapsOnThickCrosses (#7685), is earlier in the merge order. Its §2.26 is "Étale direct images along integral morphisms", which its §2.8 cites on its *Needs:* line and which this README cites by title in the Conventions, 14.3 and 15.1. Until the renumbering, "SchemeAndStackFoundations §2.26" therefore names a different section in each part. When this pull request takes its new numbers, the citations of §§0.32, 0.33 and 2.26 move with them: lines 140, 281, 288, 450, 464 and 469, the Layer 8 and Layer 15 Dependencies, Scope and ownership, and the supplier contracts.

## N01 — The Check of 8.3 on tilts over k uses RankGapsOnThickCrosses §1.4(i), which the *Needs:* line of 8.3 does not list

On line 363, the Check "Over k is needed in (iv)" rests on the Frobenius tilts of RankGapsOnThickCrosses §1.4(i). The *Needs:* line of 8.3 names §§1.2, 1.3 and 2.1 only. Add §1.4 to that line, or mark it as used by the Check only.

## Verified sound

Previous review at this head, same text (no change since): its C01 and C02 are not repaired. They are carried above as C01 and C02, both re-verified.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 8.2 Tiles | R = 2, f_(1,1) = t^(−1); n = 0; S = ∅ | τ₂ f = x·t^(−1), hor. order 0 ≥ 0; f_p order −1 = m − c(p); dims 4·1·1·2 = 8 = 2·2·2; all 0 for n = 0 | holds; Tile.lean tile_apply…paint_tile present | none |
| 8.5 Principal law (headline) | conic n = 1; genus g; §2.26 double line | H¹ = 0, H⁰ constants; codim g; double line χ = 1 = χ(O_L(−1)) + χ(O_L) | holds; Principal.lean PartsSystem clauses match (i)–(v) | none |
| 9.1 Margins, tips, slots | n = 1, w = 2, m = 1 | tip(t^(−1)) = π₂(1) = 1; tip(t) = π₂(t²) = 0 | holds; Tip/SlotDefs/WarpRel names present | none |
| 9.2 Splittings | unit bundle; K ↦ K′ ≥ K | A = B = (1), pole bound 0; separation and approximation monotone in K | holds; Split.lean Split, ScalarBounds | none |
| 9.3 Adequacy, detection, identities | D₁, L_H, (0,1); D₂ x; D₁ L_(H²) yw; n = w = 1, m = 2 | K ≥ 1, C ≥ 0 so 2(0+1+1+0) = 4 > 1; π₁(x) = 0; π₁(t(1−t)) = 0; π₁(t) = 0, t^(−1) not vertical | holds | none |
| 10.1 Stages | char 2, k[ε]/(ε²), q = 2 | ε² = 0, F(ε) = 0, 0 < 1 < 2; F(C) = k | holds; Lean `Stage` field by field | none |
| 10.2 Pair and graph spans | ι point, S₀.H⁺ = C, others k, V = 0 | Γ = F(C)·k = k, codim 1; F = id gives C, codim 0 | holds | none |
| 10.3 Recovery | σ = ∅; σ = {∗}, v = 0, H = V = 0 | no words, empty family passes; tests pass (factor v = 0), x_i = 1 ∉ 0 | holds; Lean `Recovery` matches Spec.lean | none |
| 11.2 The test | toy stage, ι point | 6 cross + 2 pair + 1 full; raw 10; padding 2, 1; answers 1; ranks 11, 10 | holds | none |
| 12.2 Vacuum bound | toy S₀; C = k, H = V = k, σ = ∅ | 1 + 0 + 1 ≤ 2; span clause k ⊆ 0 fails | holds | none |
| 12.4 Detection law (headline) | toy; C = 0; quantifier order | 10 + 1³ = 11; C = 0 forces σ = ∅, density 0, vacuous; ∃T before ∀ι₀, ι | holds; Lean = OAI26lib UniformGap with Better | none |
| 14.3 Score gap (headline) | scale; q ≤ n | [n^40, n^41] ratio n ≥ q holds a power of q; n³ ≤ q^s once n^37 ≥ q^m | holds; matches MasterGap (0 < A, T, b) | none |
| 15.1 Push law (headline) | Spec k → Spec k[ε]; Frobenius of 𝔸²; f = id | stalk killed by ε, no basis; x^a y^b, a, b < p, rank p²; F = E | holds | none |
| 15.3 Bounded exponent (headline) | N = 1; κ | only level (1,1,1), bad nowhere, κ ≥ 1; κ = 2^n, n from §8.7(b) on (n₀, q, δ, K₀, #Col, dim C) | holds; = Synthesis.BoundedExponent less g\|D_m = 1 | none |
| 15.6 The vault | n = 6, m = d = 3, R ∈ [n^40, n^41] | 6n² + n³ = 432 ≤ 1296; Rm(6n²+n³)2d·n^20 ≤ R·n^26 ≤ R² | holds; = Vault.lean Fit, with #Mark d = 2d | none |
| 15.7 Read-out | h = w = 1, a = b′ = 0; W marks | ω = t^(−1), π₁ = 0; α_Y = 1 − t unit at W, quotient ℓ_W·1 | holds | none |
| 15.10 Choice of scale | n ≥ max(6, d, m, w, 2d) | Rm ≤ n^42; d(Rm + 6) ≤ n^44; 3n^50 ≤ n^52; K = 82 + 52c | holds; = UniformBound room | none |
| 0.1 Factoring | elliptic curve, L = O(P); ℙ¹ | t = 1 not onto; t = 2 kernel O(−2P), regular at 3 not 2 (unshifted, AlgebraicModuli §1.8); f = Σ g_i h_i | holds | none |
| SSF §0.32 addition | A[x]/(x⁵); 𝔽_p(s) | 5 not divisible by 3; rank p·[k:k^p] = p² | holds | none |
| SSF §2.26 addition | O(−2∞); doubled origin | coker spanned by u, h¹ = 1; H² ≅ H¹(𝔸² ∖ 0, O) ≠ 0, no f_s | holds | none |
| C01: 12.4 vs Lean | universes | README: none; Lean: k, C, ι, Row, Col, Term in `Type` | Lean narrower | C01 |
| C02: 8.5, 15.1 citations | SSF §2.26 at #7685 head | étale direct images there; two-lattice sequence here | collision | C02 |
| N01: 8.3 Check | Needs of 8.3 | §§1.2, 1.3, 2.1 listed; Check uses §1.4(i) | Check-only edge missing | N01 |

- Source locators checked: the 15 sampled sections against 19 OAI26lib modules at commit 25d68c0, by declaration name (Tile, Principal, Tip, SlotDefs, WarpRel, Split, SlotPP, Detect, Spec, Test, System, Realize, VacCode, Law, Master, UniformBound, Vault, Letters, Exponent); the README flags no locator as unverified.
- OAI26lib statements compared clause by clause: UniformGap and Better (12.4, 10.5), RowGap, RoundGap and MasterGap (14.2–14.3), BoundedExponent (15.3), Fit (15.6) and room (15.10).
- Cross-roadmap citations resolved: RankGapsOnThickCrosses (#7685 head) §§1.1–1.4, 2.1–2.9, 3.1, 3.3, 4.1, 4.2, 5.2, 6.1–6.4, 7.1, 7.2, with 2.5, 2.8, 6.2, 6.3, 6.4 and 7.2 read; RankTestsAndBlockApproximation (#7661) §§1.1, 1.3, 1.7, 4.1, 6.2, 8.1, 8.2, 8.7, with 8.1, 8.2 and 8.7 read; PlanarPricesInPositiveCharacteristic §6.4(c); AlgebraicModuliForArithmeticGeometry §1.8 at #7685; SchemeAndStackFoundations §§0.29, 2.6, 2.11 (main), §§0.34, 2.26, 2.28 (#7685), §§0.32, 0.33, 2.26 (this head); EtaleCohomologyFoundations §F.0.4. All found, and all state what is used.
- Automatic checks: all passed at this head. Rerun here: the dependency check gave 72 roadmaps, 261 edges and 0 problems; the section check gave 0 findings.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `sorry` at `detection_law` (line 337). The restated RankTestsAndBlockApproximation §8.1 declarations are identical to that roadmap's file, apart from docstrings, a bound variable name and a cast.
- Headlines and padding: four headlines (8.5, 12.4, 14.3, 15.3), plus 8.3, 14.1 and 15.1 named as headline-level. Only 12.4 is statable at the pins, and the docstring names the others with what each lacks. The one theorem does not close by a single tactic.
- Filed text: §§8–16 and the framing paragraphs compared; departures: none. The rows corrected: FT1, FT2 and FT4 were checked: 𝔽₄ with c_T = ω (S^*c_T = ω² ≠ ω); K(s) with ρ₁ = 8; "Y noetherian" unused, Y nonempty kept.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometry, regularity section | yes, §1.8 at #7685 | yes | unshifted regularity, (b), (c) |
| 0.1, 8.5, 9.3 | SchemeAndStackFoundations §2.6 | yes, main | yes | finiteness, Serre vanishing |
| 8.1 | RankGapsOnThickCrosses §1.1 | yes | yes | flags |
| 8.2 | SchemeAndStackFoundations §0.32 | yes, this head | yes | clauses (ii), (iii) |
| 8.3 | RankGapsOnThickCrosses §§1.2, 1.3, 2.1 | yes | yes | marks, tilts, cochain rings |
| 8.4, 15.7 | RankGapsOnThickCrosses §2.3 | yes | yes | sections, morphisms, regauging |
| 8.5 | RankGapsOnThickCrosses §§1.2, 2.3 | yes | yes | rank d and 2d distinct marks give the zeros of yw; V(E) from local frames e·O^I, hence its stalks |
| 8.5 | SchemeAndStackFoundations §2.26 | yes, this head | yes | noetherian X, U affine, f_s nonzerodivisor |
| 9.1, 10.1, 11.2, 12.4, 14.2 | RankTestsAndBlockApproximation §8.1 | yes | yes | slots, tests, scores |
| 9.1, 14.1 | RankGapsOnThickCrosses §2.9 | yes | yes | warps, scale, weight |
| 9.3 | RankGapsOnThickCrosses §§2.6, 6.3, 7.1 | yes | yes | bounds, nh^i, graph bundles |
| 9.5, 15.6, 15.7, 15.8 | RankTestsAndBlockApproximation §8.2 | yes | yes | vaults, words, affine reading, working detectors |
| 9.5, 14.2, 14.3 | RankGapsOnThickCrosses §6.4 | yes | yes | correction needs k infinite |
| 13.1, 15.4 | RankGapsOnThickCrosses §1.3 | yes | yes | boards, cartesian square of a tilt |
| 13.2, 14.1, 14.3 | RankGapsOnThickCrosses §6.3 | yes | yes | evaluation-goodness, m ≤ 4 |
| 13.2 | SchemeAndStackFoundations, divisor sequences | yes, §2.28 at #7685 | yes | sequence on (a + b)D |
| 14.2, 15.2 | SchemeAndStackFoundations, Frobenius section | yes, §0.34 at #7685 | yes | (b) cartesian, (c) fibre |
| 14.2, 15.1 | RankGapsOnThickCrosses §2.5 | yes | yes | Y nonempty, rank r |
| 14.2, 14.3, 15.2, 15.3, 15.9 | RankGapsOnThickCrosses §2.8 | yes | yes | (i) g\|D_m = 1, calm; (ii) transport |
| 14.3 | RankGapsOnThickCrosses §§3.1, 3.3, 4.1, 4.2, 5.2, 6.1, 6.2, 7.2 | yes | yes | §6.2(iii) supply, ρ = q^(−2m) example |
| 14.3, 15.1 | SchemeAndStackFoundations §2.11 and étale direct images | yes; latter §2.26 at #7685 | yes | (EB) |
| 14.3 | EtaleCohomologyFoundations §F.0.4 | yes, main | yes | topological invariance |
| 15.1 | SchemeAndStackFoundations §0.33 | yes, this head | yes | finite locally free f |
| 15.2 | SchemeAndStackFoundations §0.29 | yes, main | yes | relative Frobenius rank p^n |
| 15.2 | RankTestsAndBlockApproximation §§1.1, 1.3 | yes | yes | repertoires, approximability |
| 15.3 | RankTestsAndBlockApproximation §§4.1, 6.2, 8.7 | yes | yes | 8.7(b) n depends on n₀, q, δ, K₀, #Col, dim C |
| 15.3 | PlanarPricesInPositiveCharacteristic §6.4 | yes | yes | (c) over every field |
| 15.8, 15.9 | RankTestsAndBlockApproximation §1.7 | yes | yes | lightness |

Overlap check: read RankGapsOnThickCrosses, RankTestsAndBlockApproximation, TwistedBundlesAndHermitianPencils, PlanarPricesInPositiveCharacteristic and ArithmeticTensorProductFormula (no roadmap on main is listed). The objects shared, and their owners:

- boards, the cochain model, levels and vacuum bases: RankGapsOnThickCrosses, cited. That roadmap's Scope places the score gap, the push law and bounded exponent outside itself.
- slots, detector tests, vaults and the detector exclusion: RankTestsAndBlockApproximation, cited. §8.1 is restated in Lean only, under this roadmap's namespace.
- Euclidean price systems: PlanarPricesInPositiveCharacteristic §6.4(c), cited.

Nothing is shared with TwistedBundlesAndHermitianPencils or ArithmeticTensorProductFormula beyond citation.

Downstream use: the detection law (12.4, `detection_law`), 8 clauses:

- field k → Mathlib `Field`;
- C finite-dimensional commutative → Mathlib `FiniteDimensional`;
- stage → 10.1 `Stage`;
- test and score → RankTestsAndBlockApproximation §8.1, restated;
- slots on nonempty finite ι₀, ι → `Slot`;
- vacuum structure of density ρ > 0 → 10.3–10.4;
- charged → 10.4 `Stage.Charged`;
- domination → 10.5 `Stage.Dominates`.

It elaborates as written.

Downstream use: bounded exponent 15.3(ii), for the proposed TwistedBundlesAndHermitianPencilsPartV, 7 clauses:

- board over an algebraically closed k → RankGapsOnThickCrosses §1.3;
- level and badness → RankGapsOnThickCrosses §2.8;
- index [r] → RankGapsOnThickCrosses §2.3;
- compressed of degree c → 15.2 with RankTestsAndBlockApproximation §§1.1 and 1.3 and SchemeAndStackFoundations §0.29 and its Frobenius section;
- score gap → 14.3;
- no working detector → RankTestsAndBlockApproximation §8.7(b);
- recipe exclusion → RankTestsAndBlockApproximation §§4.1 and 6.2(a) with PlanarPricesInPositiveCharacteristic §6.4(c).

It is not statable at the pins, as the docstring says.

Downstream use: the score gap 14.3, 6 clauses:

- board → RankGapsOnThickCrosses §1.3;
- band → 8.1;
- test → RankTestsAndBlockApproximation §8.1;
- tilt of scale R → RankGapsOnThickCrosses §1.3;
- rows, pushes and round gap → 14.2 with RankGapsOnThickCrosses §§2.5, 6.4 and the Frobenius section;
- δ = ρ^(q+1) → RankGapsOnThickCrosses §6.2(iii).

It is not statable at the pins.

## Not verifiable

- none

## Source issues

- **Gap** in OAI26lib at JetCompression/Spec.lean, HitsCarrier: the source fixes the pushed index size at r·p^(2e) over every field of prime characteristic, so over imperfect k hits hold vacuously; it should be r·p^(2e)·[k : k^p]^e, or perfect fields only; affects nothing.

Source independence: 21 passages compared with 2 sources: the 15 sampled sections and 6 docstrings or definitions (10.4, 10.5, 12.4, 14.2, 15.3, 15.6) against the OAI26lib code, and the two manuscript statements against OAI26TCD Theorem 5.1 and Corollary 7.2 as the earlier review read them. Nothing is shared beyond forced terms and declaration names. Largest share: OAI26lib, about 37 of 55 locators. Contents compared with OAI26lib's module tree: independent, since each layer draws on several modules in the order the *Needs:* lines force.

Research link: the end goals are the Tate conjecture for divisors on surfaces over finite fields and, over global function fields, finiteness of Ш with the Birch and Swinnerton-Dyer formula (README Summary). The headline targets are the steps OpenAI (2026; OAI26lib, OAI26TCD) take towards them. This rests on the README and on the OAI26lib modules, which I read.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, commit 25d68c0). I opened DetectionLaw/uniform_gap, PrincipalLaw, MasterGap and boundedExponent. Field: algebraic geometry and linear algebra. Authors: OpenAI; none matches CBirkbeck.

## For the human reviewers

- **Licence:** the Layer 10 declarations of `Suggested.lean` and `detection_law` agree in names, binder names and statements with OAI26lib FrobeniusGraphDetection/Test.lean and Spec.lean (openai/math, Apache-2.0). Whether attribution is owed is for the project to decide.

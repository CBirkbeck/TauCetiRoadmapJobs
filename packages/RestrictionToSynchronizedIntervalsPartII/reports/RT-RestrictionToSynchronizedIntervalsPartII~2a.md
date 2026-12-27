<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47588#issuecomment-8116964271 -->
Red team round 2 pass a (claude) of c502115

Verdict: accepted

**Source independence:** 8 passages compared with 3 sources (OAI26BSD, OAI26lib, Serre1981), none copied; the longest shared run is 7 words, in item 1 of the Relation to the manuscript against Definition 3.63 (OAI26BSD line 4266); largest share OAI26lib, cited on all 14 Locators lines against 9 printed locators of OAI26BSD and 2 of Serre1981; contents compared with OAI26lib's folder tree as the Locators lines give it (it has no table of contents): independent.

**Research link:** The statement of the arrangement (4.14(b)) is the formal library's counterpart of Theorem 3.82 of OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*; the station-field bound of 3.8 uses Serre (1981), Proposition 6. Rests on the README's Relation to the manuscript and on both texts, opened at these places.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for the unrefereed library openai/math, which carries filings and the arrangement's statement (one file opened). Field: number theory. No cited author matches the pull request's author. Serre: Publ. Math. IHÉS 54 (1981), read on Numdam.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Every remark of round 1 is repaired at this head and no repair introduced an error. One small correction and one format note, neither blocking: the README compares its only Lean headline, 2.6(c), with the one-by-one case in Tau Ceti, while the pinned Tau Ceti also has the case of a one-point K for every size, the transposed family for all sizes, and the image as a named subgroup. All 593 lines of `packages/RestrictionToSynchronizedIntervalsPartII/README.md` and all 110 lines of `packages/RestrictionToSynchronizedIntervalsPartII/Suggested.lean` were read; the 112 supplier citations on the lines of needs were resolved again against the suppliers as they stand now; the Checks and route inequalities were recomputed.

Source independence: 8 passages compared with 3 sources (OAI26BSD, OAI26lib, Serre1981), none copied; the longest shared run is 7 words, in item 1 of the Relation to the manuscript against Definition 3.63 (OAI26BSD line 4266); largest share OAI26lib, cited on all 14 Locators lines against 9 printed locators of OAI26BSD and 2 of Serre1981; contents compared with OAI26lib's folder tree as the Locators lines give it (it has no table of contents): independent.

Research link: The statement of the arrangement (4.14(b)) is the formal library's counterpart of Theorem 3.82 of OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*; the station-field bound of 3.8 uses Serre (1981), Proposition 6. Rests on the README's Relation to the manuscript and on both texts, opened at these places.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for the unrefereed library openai/math, which carries filings and the arrangement's statement (one file opened). Field: number theory. No cited author matches the pull request's author. Serre: Publ. Math. IHÉS 54 (1981), read on Numdam.

## The remarks of round 1, one by one

Each was checked at this head against the text it concerns.

- **Pass b, F01 (P2), the Summary gave the bound for the root discriminant itself: repaired.** The bullet "Station fields" (line 9) now reads "the internal station field has log-degree ≼ J^8 and logarithmic root discriminant rd = log|disc|/degree moderate at QS_200". This is 3.8(d′). Recomputed: rd ≤ (★log C + ★C·primeLog)·J^8 + ★Σ_(p∈𝔅) log p, a standard multiple of Q_200^8, which is moderate at QS_200 by closure under powers (HyperfiniteLengthCategoriesPartII §1.2(d)); for ℚ(i) the root discriminant is 2 and rd = log 2 ≈ 0.693, the value the Checks of 3.8 use. The other six uses of "root discriminant" in the README are the logarithmic form or the name of a bound.
- **Pass a, C01, and pass b, N02, sections missing from lines of needs: repaired.** Line 402 reads "*Needs:* §§3.9 and 3.10; RestrictionToSynchronizedIntervals §4.12; …"; line 437 opens "*Needs:* RestrictionSpacesOfStations §§1.5, 1.6 and 1.7; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.6 and 2.7; …"; line 354 has "InterpolationAtRetainedPlacesPartII §1.1". The Dependencies of Layers 3 and 4 (lines 419 and 488) repeat them. No cycle arises: InterpolationAtRetainedPlacesPartII §1.1 needs RestrictionSpacesOfStations §§1.4–1.7 and sections of the HyperfiniteLengthCategories family only, and the section check below is clean.
- **Pass a, C02, and pass b, C01, the contract omitted HyperfiniteLengthCategoriesPartII §2.6: repaired.** Line 535 now has "§2.6 (the residue field R_G at a scale G, the ordered field in which fluency takes its values, with its value map val : R_G → ℝˢ)". That section's (a) makes R_G an ordered field with val the injective inclusion, and (b) is the residue map res in the other direction; the entry names val correctly.
- **Pass a, C03, items 3 and 4 of the Relation followed the source clause by clause: repaired.** Item 3 (line 496) groups the hypotheses as "of three kinds: scales P, s, F in the range of its Theorem 3.65 …; the data of its Proposition 3.43 …; and, within its range (3.9), the guarantees of selection of its Theorem 3.26"; item 4 (line 497) lists "bounds on degrees from above and below, a bound on the dyadic index, cuts matched with computations, and the rules Q for rewards". Against Theorem 3.82 (OAI26BSD lines 5269–5279) every hypothesis and conclusion is still named, in another order and other words; apart from the quoted title, the longest shared run is four words.
- **Pass a, C04, the route of 4.12 no longer named the section giving composites: repaired.** Line 435: "ray is a map as the composite of the maps resY and fly, its graph the composite relation (HyperfiniteLengthCategoriesPartIII §3.12(a)), and it is legal in all its arguments as a composite of legal maps (…)". That section's (a) says exactly this of composites. The types compose: fly(s, p, canon, canon, A) : Y(s, p, canon) → Y(s, p, canon) and resY(s, t, p, canon) : Y(s, p, canon) → Y(t, p, canon) (RestrictionSpacesOfStationsPartII §2.7(a)).
- **Pass a, N01, RestrictionToSynchronizedIntervals could carry the section sign: repaired.** Lines 402 and 471 cite "RestrictionToSynchronizedIntervals §4.12" and "RestrictionToSynchronizedIntervals §§5.15 and 6.18"; the Conventions (line 32) now list only the HyperfiniteLengthCategories family and LocalDifferentsThroughEmbeddings as cited without the sign, which is what the lines do. At that roadmap's open head the headings 4.12, 5.15, 6.17 and 6.18 exist with the content used.
- **Pass b, C02, [H] for a hypernatural index: repaired.** Line 78: "[0], [1] and [horizonN], internally finite with cardinalities 0, 1 and horizonN, are testable, horizonN ∈ ℕˢ being the hypernatural whose image in ℝˢ is H (HyperfiniteLengthCategories §3.8(a))". Values: 0 ≤ horizonN⁰, 1 ≤ horizonN⁰, horizonN ≤ horizonN¹; that section's (a) defines horizonN and its API says [H] is testable with exponent 1.
- **Pass b, N01, "restated from the filed text": repaired.** Line 45: "Every theorem of 1.1–4.14 restated from the collection's library has a declaration with a closed term in the file its Locator line names". No other occurrence of the word in the README or the Lean file.
- **Pass b, N03, the Dependencies said only the Checks of 3.8 use LocalDifferentsThroughEmbeddings §3.7: repaired.** Line 419: "Its Checks and its description of the class PlaceAPI also use LocalDifferentsThroughEmbeddings 3.7."

No finding, correction or note of round 1 is left open, and none was answered as not actionable.

## C01 — The pinned Tau Ceti has more of 2.6(c) than the one-by-one case the README compares it with

A reader of the comparison in 2.6 (line 228), of "Already in the libraries" (line 515: "2.6(c) is the form for all finite I and K") and of the docstring of `payloadMat_mul_injective_range` concludes that the library's nearest statement is the mirabolic subgroup of GL₂(R), and an implementer would build the block matrices, the law and the image from Mathlib alone. At the pin, Tau Ceti has three closer pieces, all over an arbitrary ring.

- `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Corner.lean`: `TauCeti.leftCornerGL a y` is the matrix [a, y; 0, 1] of size n + 1 for a ∈ GL(Fin n, A) and a column y. `TauCeti.leftCornerGL_mul_leftCornerGL` is L(a, y)·L(b, z) = L(ab, a·z + y), the law of payloads; `TauCeti.leftCornerGL_inv` is the inverse L(a⁻¹, −a⁻¹y); `TauCeti.leftCornerGL_inj` is injectivity; `TauCeti.range_uncurry_leftCornerGL` says the range is the group of invertible matrices fixing the last standard row. These are the three conjuncts of 2.6(c) for I = Fin n and K a point.
- `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/ColumnRowFixing.lean`: `TauCeti.columnRowFixingSubgroup R P Q` is the subgroup fixing the standard columns of P and the standard rows of Q. By `TauCeti.mem_columnRowFixingSubgroup_iff`, at P = ∅ and Q the range of `Sum.inr` in GL(I ⊕ K, R) its elements are the M with M(inr k, inl i) = 0 and M(inr k, inr k′) = δ_(kk′): lower left block 0 and lower right block 1, the image set of 2.6(c).
- `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Affine.lean`: `TauCeti.affineGroup R n m` is the subgroup of GL(n ⊕ m, R) with upper right block 0 and lower right block 1 (`TauCeti.mem_affineGroup_iff`), the matrices [g, 0; u, 1], with its split extension of GL(n, R) by the m × n matrices (`TauCeti.affineInclusion`, `TauCeti.affineProjection`, `TauCeti.affineTranslation`, `TauCeti.ker_affineProjection`, `TauCeti.affineInclusion_affineProjection_mul_affineTranslation`). This is the transposed family for all finite index types.

Also `TauCeti.blockUpperGL a M b` (`TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperTriangular/Block/Basic.lean`) is the matrix [a, M; 0, b] of 2.6(a) in GL(m ⊕ n, S) for a commutative ring S.

2.6(c) is not one of these: it is the upper form for every finite K, packaged as a homomorphism from Mathlib's `SemidirectProduct`, and it does not follow from the transposed family in one step (over a commutative ring g ↦ (gᵀ)⁻¹ carries [b, δ; 0, 1] to [(bᵀ)⁻¹, 0; −δᵀ(bᵀ)⁻¹, 1], checked at b = 2, δ = 1 over ℚ: [2, 0; 1, 1]⁻¹ = [1/2, 0; −1/2, 1]; over a noncommutative ring transposition is not anti-multiplicative). So the target stays. The smallest change is in the three sentences: name `TauCeti.leftCornerGL` with its product, injectivity and range as the case of a one-point K, `TauCeti.affineGroup` as the transposed family, and `TauCeti.columnRowFixingSubgroup` as the library's name for the image, and list them under "From Tau Ceti". The Lean statement would then also read more usefully with its third conjunct stated against that subgroup, if the author prefers; the set as written is correct.

## N01 — The mooring of 3.11(a) writes val(rate(t)) ≺_(v(h)) 1 (line 392), with val the value map of the residue field of HyperfiniteLengthCategoriesPartII §2.6, which the line of needs of 3.11 does not name; it is reached through RestrictionSpacesOfStationsPartII §3.16, so no order changes.

## Questions for the author

- The route of 4.12 (line 435) and the first bullet of Downstream consumers say that RestrictionToSynchronizedIntervalsPartVIII proves that every rooted z has a sound rolling family passing the sound scan, and the second bullet says that RestrictionToSynchronizedIntervalsPartVII proves the sound scan for its rolling family. The design of Part VII on the board lists the rolling family of rooted plates, its soundness and its sound scan among what it proves. Part VIII has no text I can open, so I could not tell whether it proves this or cites Part VII for it; the sentence is carried from the filed text (board issue 42328, §12, Route) and I ask no change.

## Verified sound

**Counts.** Declarations read: 4 of 4. README targets read: the 14 numbered sections with their lettered clauses, and the 8 items of the Relation to the manuscript. Locators verified this round: 5 of the 11 printed ones re-opened (OAI26BSD Definition 3.63 on the page headed 87, Theorem 3.80, Theorem 3.82 on the page headed 107; Serre1981 Proposition 5 and Proposition 6, the latter on the page headed 130), and the one file of OAI26lib held as text; the other six printed locators were verified in round 1 and the manifest has not changed. Checks tested: the 44 Checks and 4 witnesses, each one that carries a value recomputed. Sibling citations checked: 112 (table below), and eight further sections named in prose. Library declarations opened at the pins: 27 of Mathlib and 6 of Tau Ceti among those the README names, and the four Tau Ceti files of C01.

**Declarations of `Suggested.lean`.** The file has no `variable` block; every binder is in each signature, and the elaborated types recorded for this head agree with the file binder by binder.

| declaration | context | README | computed | result |
| --- | --- | --- | --- | --- |
| `payloadAction` (def, full body) | `(I K R : Type*) [Ring R] [Fintype I] [DecidableEq I]` | 2.6(c), left multiplication | g ↦ (δ ↦ g·δ), inverse δ ↦ g⁻¹·δ; g = [−1], δ = [5] gives [−5]; multiplicative by associativity | agrees |
| `Payload` (abbrev) | same | 2.6(b)–(c) | Mathlib's law (n, g)(n′, g′) = (n·φ_g(n′), gg′): (−1, 3)·(1, 5) has delta 3 + (−1)·5 = −2 and bend −1 | the law of 2.6(b) |
| `payloadMat` (def, full body) | adds `[Fintype K] [DecidableEq K]` | mat(s) = [bend, delta; 0, 1] | [b, δ; 0, 1]·[b⁻¹, −b⁻¹δ; 0, 1] = [1, −δ + δ; 0, 1]; the other order [1, b⁻¹δ − b⁻¹δ; 0, 1] | a unit over any ring |
| `payloadMat_mul_injective_range` (theorem, `sorry`) | all five instances in its signature | 2.6(c), any ring | product [b_s b_t, b_s δ_t + δ_s; 0, 1] on both sides; I empty: both sides {1}; K empty: both sides all of GL(I ⊕ K, R); zero ring: one point each; [1, 0; 1, 1] over ℤ a unit outside both sides; [2, 0; 0, 1] over ℤ not a unit; for the range, M = [A, B; 0, 1] with inverse [A′, B′; C′, D′] gives C′ = 0, D′ = 1, AA′ = 1 from M·M⁻¹ and A′A = 1 from M⁻¹·M, with no commutativity | true as typed, at the README's generality |

Headline theorems, from the Summary: the station-field bounds (3.8), the testable lanes (3.10(c)) with finish(stage(z)) = params(z) (4.13), payloads over every ring (2.6(c)) and the action of moves on actors (2.7(c)–(d)). Only 2.6(c) is statable at the pins and it is stated; the module docstring names the others and 4.14(b) with the carriers each lacks, and neither pinned library has environments, internal types, scales, station parameters or cells. The statements (I) and (R) are statable at the pins and belong to RestrictionSpacesOfStationsPartIII §0.14 and LocalDifferentsThroughEmbeddings §3.8, cited. One-tactic probe: the theorem needs `Matrix.fromBlocks_multiply`, `Matrix.fromBlocks_inj` and the argument on the blocks of the inverse; Mathlib's `Matrix.isUnit_fromBlocks_zero₂₁` is for commutative rings only. No padding, no `set_option`, no `lemma`, no sorry'd data, no import of a roadmap's file.

**The adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| the relation ≺_g as the suppliers define it | 1 ≺ x; x ≺ y | x ≺_g y is the failure of y ≼_g x, so abs y > s_gⁿ·abs x for every n; 1 ≺ x says x > 2ⁿ | the README's readings ("x is infinite", "exceeds every standard power") agree | none |
| 1.2(a) | (0, 1); (1/2, idx); exp x ≥ 2 | e < 2² so 1 ≺_(exp 0) e fails; exp(1/2) ≈ 1.6487 < 2, cap 2, exp(idx) > 2ⁿ; y > n·x gives exp y > (exp x)ⁿ | 1 ≺ y needed and stated | none |
| 1.2(b)–(d) | the twelve gaps | U^(j+1) ≥ U·U^(i+1); (log Q_i)ⁿ < Q_0; Q_0^6144 ≺ Q_200 ≤ J⁴; Q_200^(10^6+1) ≺ Q_201 ≺ L₀ as 201 < K; n·U^1025 ≺ L₀ | each from the clause of §5.14 named | none |
| 1.3(b) | the two counts | 2·Q_200·Q_450 < Q_451; Q_500^1000 + (2Q_0^1024 + 2)·2·Q_500^6 < Q_501 | holds | none |
| 1.3(c) | ℓ = 11 | log 11 ≈ 2.398 ≥ 1; logs J^7 ≺ J^8·primeLog ≺ J^9; ratio to log expJ(7) is primeLog, finite | holds, sharp | none |
| 1.3(d) | ℓ = 11, k = 24, width 1; 2 and 3 levels; i = 0 | 24 ≤ 24: cut(1) = side(1) = 11^12; 36 > 24: stride 0; height never below 0 since 12·i·stride ≤ 12·levels·stride ≤ k; cut(0) = 1 has s = 2 | holds | none |
| 1.3(e) | d = 0, 1, 2, 3; d = 2ⁿ | radius(0) = 0⁰·2048·6 = 12288; radius(1) = 16384 = 2^14; radius(2) = 128·2048·10 = 2621440 ≤ 2^22; clog 2 3 = 2; (3 + 4n)n + 14 + n ≤ Qbits_501 at n = 1000·Qbits_500 because log Q_501 > (log Q_500)³; (10m)·2m² + 8m ≤ m⁴ for m ≥ 21 | holds | none |
| 1.4(b) | (Fin 2, Fin 9, 3); B = 0; (#S)^B > #P; the radio | copies 1, four transpositions and a fixed point; copies #P, onBlock trivial; copies 0; #Blob = 2^wordLength ≥ (#Feedstock)^aepBatch, so copies ≥ 1 for encode | holds | none |
| 1.4(c) | a cell (ρ′, ω) | observe(cellShift(ρ)(ρ′, ω)) = hear(advance ρ)(hear(advance ρ′)ω); observe(pack(ρ, ω)) = ω; the two cells of the Check have equal observations | holds | none |
| 1.5(a) | A empty with card B = 3; B empty; both empty | 0 against log 3; 0 = card A·0; log 1 = 0 | nonemptiness needed for products only | none |
| 1.5(b) | the eleven bounds | Packet: (2m + echoes)·J^8·log ℓ ≤ Q_890²; Bank: (2^(4·flips))^slips; Reel: replicas·(wordLength + 1)·log 2 with 689000000 < 690000000 and 1401000 ≤ K − 1; Registry ≤ Q_451·Q_501·2·J^8·log ℓ | holds | none |
| 1.5(c) | Slack_0 | Cloud_0 = exp(Q_K) > exp(Q_K^c) + 1 ≥ H | Slack_1 needed and stated | none |
| 2.6(a)–(c) | [2, 1; 0, 3] over ℚ; s = (−1, 3), t = (1, 5) | inverse [1/2, −1/6; 0, 1/3]; st = (−1, −2) = the matrix product; the variant law gives (−1, 8); s² = 1 | holds | C01 on the comparison only |
| 2.7(b) | s = (1, 1), t = (−1, 0); a packet; a cell | st = (−1, 1); (x, y)·mat(st) = (−x, x + y) = tug(t)(tug(s)(x, y)), the other order (−x, −x + y); tug(s⁻¹)(tug(s)ρ + ρ′) = ρ + tug(s⁻¹)ρ′; observe∘paintCell from the conjugation law at σ = tug(s⁻¹)ρ′ | holds | none |
| 2.7(c) | T = {0, 1}, π the transposition, c = (x, y); the inverse | (π, c)² = (id, (yx, xy)); with a = c∘π⁻¹, `mul_left` gives a(0)·a(π⁻¹0) = yx; `inv_left` gives a⁻¹(x) = a(πx)⁻¹ = c(x)⁻¹, which is c″∘π for c″(b) = c(π⁻¹b)⁻¹ | agrees with the pin | none |
| 2.7(d) | an actor (b, x); two moves | `imprimitiveToPerm_apply`: (πb, a(πb)·x) = (πb, paintCell(c(b))x); product uses paintCell(c_s(π_t b)·c_t(b)); shift law at each tile from (b) | holds | none |
| 3.8(a) | a job of depth k; depth J^8 | [S_k : ℚ] divides C·d^C; log dg ≤ (★log C + ★C·primeLog)·J^8 | holds | none |
| 3.8 (R) and Serre | ℚ(√−7), ℚ(i), ℚ(ζ₈) | 0.973 ≤ 2.639, and s = ∅ would read 0.973 ≤ 0.693; 0.693 ≤ 1.040 ≤ 1.386; 1.386 ≤ 1.906 ≤ 2.079 | holds | none |
| 3.8 Checks on approximation | ℚ(i) with 300 at both embeddings; ℚ with the 30 primes ≤ 113 | cost 100·1.693147² + 0.693 ≈ 287.37; 10^131/e^300 ≈ 5.15 > 2; degree 100.3 − 0.30 = 100, θ(113) ≈ 83.73 + 23.34 = 107.07 > 100.3; 1/2 < e^(−0.01) ≈ 0.990 < 1 | both Checks correct | none |
| 3.9(a) | each condition of RestrictionSpacesOfStations §1.7(c) | Slack_(6·10^8) ≤ Q_K = Ej_0 ≤ Ej_54; 4·10^8 ≤ K − 1; 7·10^8 ≥ K + 1; log p ≤ num(p) ≤ Q_(10^8); ℓ ∈ 𝔅 and p ≤ C on 𝔅 | all listed and derived | none |
| 3.9(b) | (1, 1, 1); the high slot | e > 2: default stamp; e^(1/2) ≈ 1.649 ≤ 2; 1/t = Q_(10^7)^(1/2) moderate at QS_(10^7) and at no QS_i below | holds | none |
| 3.9(d) | card Active = 2, card Facade = 3, addrPow = 8 | extra = 2, card Addr = 12 ∈ [8, 14]; log card Pack ≤ Slack_680000000 + 2·Slack_649999996 + Slack_649999989 | holds | none |
| 3.10 | Spect = [2], [1] | even, odd; log card lanes ≤ 2·Slack_680000000 + Slack_649999988 ≤ Slack_640000000 | holds | none |
| 3.11 | the scale of L₀; a station | log H ≤ L₀ + 1 < L₀²; 1 ≺_(Slack_(6·10^8)) L₀ ≤ log H; mooring fields = factory fields (unit 1, rate bound, PricePage) + anchorage + grid action | holds | N01 |
| 4.12 | I empty; two identity rays; two projections | 0 ≤ 0; ranks 1 and 2 against sums 2 and 2; rebased sheets keep G | holds | none |
| 4.13 | the ten clauses of StageLimits; K0 = 1 | each matched to its section here; finish = params(SlackS_(6·10^8), EjS_54, false) with T = QN_(7·10^8); no stage below 10^12 | holds by definition | none |
| 4.14 against its suppliers | a history ending at a dock on params(z) | rooted plates have G = EjS_17 and need 10^9 ≤ K0, bar moderate at SlackS_(6·10^8), num(p) moderate at u; the scope L_s = SlackS_(6·10^8) has h < L_s ≤ EjS_17; drop gives G = SlackS_(6·10^8), sharp = EjS_54, roomy false, the settings of params(z); log card lanes ≤ Slack_(6.4·10^8) is moderate there | the definitions fit together | none |
| 4.14(b) | order of quantifiers | ∃k ∀z ∀p ∃d, as filed | holds | none |

**Citations of other roadmaps on the lines of needs.** Each was opened where the roadmap stands now: on main, at the head of its open pull request (the seven heads are those the repair of round 1 read), or in its accepted design on the board. HyperfiniteLengthCategoriesPartVI §4.13(e) is the subject of its clause (e) only; the heading names the whole section.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 2.4 | yes, "2.4 Germs at bounded support; internal types" | yes | internal types and their representatives; board design |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes, "2.5 Transfer and the quotation" | yes | transfer in (a)–(d), the quotation ★ read from a model in (e); board design |
| 1.1 | HyperfiniteLengthCategories 3.6 | yes, "3.6 Internal maps, predicates, finiteness, the index" | yes | →ᵢ and ×ᵢ in (a); internal finiteness, the internal cardinality with the junk value 0, [n] with cardinality n in (c); board design |
| 1.1 | HyperfiniteLengthCategories 3.7 | yes, "3.7 Hyper arithmetic and internal arrays" | yes | arithmetic of αˢ in (a), exp, log, floor, ceiling and √ in (c), index data and internal vectors in (d); board design |
| 1.1 | EllipticCurveEnvironments §1.1 | yes, "1.1 The torus and its grids" | yes | G_n the kernel of n, #G_n = n² for n ≥ 1 in (b); [(1/n, 0)] of order exactly n in (c); open head |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | yes, "1.1 Laws of orders of magnitude" | yes | x ≼_g y, and x ≺_g y as the failure of y ≼_g x, with s_g = max(2, abs g) (so 1 ≺ x says x > 2ⁿ for every n); board design |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.2 | yes, "1.2 The horizon and the scales" | yes | below the horizon, scales, v, the order, moderate and tiny with closure under powers in (d), testability by cardinality for internally finite types in (e); board design |
| 1.2 | HyperfiniteLengthCategoriesPartII 5.14 | yes, "5.14 The collection's sequences of scales; internal permutations" | yes | (a)–(e) give (C1)–(C5) clause for clause, with 1 ≺_(log Q_i) log Q_j for i < j in (b) and exp L ≤ H ≤ exp L + 1 in (c); internal permutations in (f); board design |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes, "2.5 Transfer and the quotation" | yes | transfer in (a)–(d), the quotation ★ read from a model in (e); board design |
| 1.2 | HyperfiniteLengthCategories 3.7 | yes, "3.7 Hyper arithmetic and internal arrays" | yes | arithmetic of αˢ in (a), exp, log, floor, ceiling and √ in (c), index data and internal vectors in (d); board design |
| 1.3 | EllipticCurveEnvironments §1.1 | yes, "1.1 The torus and its grids" | yes | G_n the kernel of n, #G_n = n² for n ≥ 1 in (b); [(1/n, 0)] of order exactly n in (c); open head |
| 1.3 | EllipticCurveEnvironments §4.12 | yes, "4.12 Bases, levels and heights" | yes | ℓ ≥ 11, 𝔅 finite containing ℓ, C ≥ 100 with p ≤ C on 𝔅; open head |
| 1.3 | EllipticCurveEnvironments §4.13 | yes, "4.13 Adequate fields, environments and jobs" | yes | the collection's unramifiedness in (a); [S : ℚ] dividing C·ℓ^(kC) in (b); jobs with k ≥ C and a point of order d⁸ in (c); i and total complexity in (d); open head |
| 1.3 | HyperfiniteLengthCategories 2.5 | yes, "2.5 Transfer and the quotation" | yes | transfer in (a)–(d), the quotation ★ read from a model in (e); board design |
| 1.3 | HyperfiniteLengthCategories 3.6 | yes, "3.6 Internal maps, predicates, finiteness, the index" | yes | →ᵢ and ×ᵢ in (a); internal finiteness, the internal cardinality with the junk value 0, [n] with cardinality n in (c); board design |
| 1.3 | HyperfiniteLengthCategories 3.7 | yes, "3.7 Hyper arithmetic and internal arrays" | yes | arithmetic of αˢ in (a), exp, log, floor, ceiling and √ in (c), index data and internal vectors in (d); board design |
| 1.3 | HyperfiniteLengthCategories 3.8 | yes, "3.8 The horizon and testable index types" | yes | horizonN in (a); testable = internally finite with cardinality ≤ Hⁿ in (b); closure under ×ᵢ in (c); board design |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.1 | yes, "1.1 Laws of orders of magnitude" | yes | x ≼_g y, and x ≺_g y as the failure of y ≼_g x, with s_g = max(2, abs g) (so 1 ≺ x says x > 2ⁿ for every n); board design |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.2 | yes, "1.2 The horizon and the scales" | yes | below the horizon, scales, v, the order, moderate and tiny with closure under powers in (d), testability by cardinality for internally finite types in (e); board design |
| 1.3 | HyperfiniteLengthCategoriesPartII 5.14 | yes, "5.14 The collection's sequences of scales; internal permutations" | yes | (a)–(e) give (C1)–(C5) clause for clause, with 1 ≺_(log Q_i) log Q_j for i < j in (b) and exp L ≤ H ≤ exp L + 1 in (c); internal permutations in (f); board design |
| 1.4 | EllipticCurveEnvironments §1.1 | yes, "1.1 The torus and its grids" | yes | G_n the kernel of n, #G_n = n² for n ≥ 1 in (b); [(1/n, 0)] of order exactly n in (c); open head |
| 1.4 | HyperfiniteLengthCategories 2.5 | yes, "2.5 Transfer and the quotation" | yes | transfer in (a)–(d), the quotation ★ read from a model in (e); board design |
| 1.4 | HyperfiniteLengthCategories 3.6 | yes, "3.6 Internal maps, predicates, finiteness, the index" | yes | →ᵢ and ×ᵢ in (a); internal finiteness, the internal cardinality with the junk value 0, [n] with cardinality n in (c); board design |
| 1.4 | HyperfiniteLengthCategories 3.7 | yes, "3.7 Hyper arithmetic and internal arrays" | yes | arithmetic of αˢ in (a), exp, log, floor, ceiling and √ in (c), index data and internal vectors in (d); board design |
| 1.4 | HyperfiniteLengthCategoriesPartII 5.14 | yes, "5.14 The collection's sequences of scales; internal permutations" | yes | (a)–(e) give (C1)–(C5) clause for clause, with 1 ≺_(log Q_i) log Q_j for i < j in (b) and exp L ≤ H ≤ exp L + 1 in (c); internal permutations in (f); board design |
| 1.4 | HyperfiniteLengthCategoriesPartVI 4.13 | yes, "4.13 Midpoints, quadrilateral gaps, rectangles, tapes" | yes | (e): bits, packets on a type, lanes [n] → packets × bits, relay keeping the extra bit; board design |
| 1.5 | HyperfiniteLengthCategories 3.6 | yes, "3.6 Internal maps, predicates, finiteness, the index" | yes | →ᵢ and ×ᵢ in (a); internal finiteness, the internal cardinality with the junk value 0, [n] with cardinality n in (c); board design |
| 1.5 | HyperfiniteLengthCategories 3.7 | yes, "3.7 Hyper arithmetic and internal arrays" | yes | arithmetic of αˢ in (a), exp, log, floor, ceiling and √ in (c), index data and internal vectors in (d); board design |
| 1.5 | HyperfiniteLengthCategories 3.8 | yes, "3.8 The horizon and testable index types" | yes | horizonN in (a); testable = internally finite with cardinality ≤ Hⁿ in (b); closure under ×ᵢ in (c); board design |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes, "1.1 Laws of orders of magnitude" | yes | x ≼_g y, and x ≺_g y as the failure of y ≼_g x, with s_g = max(2, abs g) (so 1 ≺ x says x > 2ⁿ for every n); board design |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes, "1.2 The horizon and the scales" | yes | below the horizon, scales, v, the order, moderate and tiny with closure under powers in (d), testability by cardinality for internally finite types in (e); board design |
| 1.5 | HyperfiniteLengthCategoriesPartII 5.14 | yes, "5.14 The collection's sequences of scales; internal permutations" | yes | (a)–(e) give (C1)–(C5) clause for clause, with 1 ≺_(log Q_i) log Q_j for i < j in (b) and exp L ≤ H ≤ exp L + 1 in (c); internal permutations in (f); board design |
| 2.7 | EllipticCurveEnvironments §1.1 | yes, "1.1 The torus and its grids" | yes | G_n the kernel of n, #G_n = n² for n ≥ 1 in (b); [(1/n, 0)] of order exactly n in (c); open head |
| 2.7 | ArithmeticDynamics §5.36 | yes, "5.36 Wreath recursion" | yes | the convention (a, q)·(b, r) with a(i)·b(q⁻¹i); main |
| 2.7 | ArithmeticDynamics §5.36c | yes, "5.36c Self-similar groups" | yes | the pairs with product (στ, (a_(τ(x))·b_x)) and the isomorphism onto TauCeti.WreathProduct; main |
| 2.7 | HyperfiniteLengthCategories 2.5 | yes, "2.5 Transfer and the quotation" | yes | transfer in (a)–(d), the quotation ★ read from a model in (e); board design |
| 2.7 | HyperfiniteLengthCategories 3.6 | yes, "3.6 Internal maps, predicates, finiteness, the index" | yes | →ᵢ and ×ᵢ in (a); internal finiteness, the internal cardinality with the junk value 0, [n] with cardinality n in (c); board design |
| 2.7 | HyperfiniteLengthCategories 3.8 | yes, "3.8 The horizon and testable index types" | yes | horizonN in (a); testable = internally finite with cardinality ≤ Hⁿ in (b); closure under ×ᵢ in (c); board design |
| 2.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes, "1.1 Laws of orders of magnitude" | yes | x ≼_g y, and x ≺_g y as the failure of y ≼_g x, with s_g = max(2, abs g) (so 1 ≺ x says x > 2ⁿ for every n); board design |
| 2.7 | HyperfiniteLengthCategoriesPartII 1.2 | yes, "1.2 The horizon and the scales" | yes | below the horizon, scales, v, the order, moderate and tiny with closure under powers in (d), testability by cardinality for internally finite types in (e); board design |
| 2.7 | HyperfiniteLengthCategoriesPartII 5.14 | yes, "5.14 The collection's sequences of scales; internal permutations" | yes | (a)–(e) give (C1)–(C5) clause for clause, with 1 ≺_(log Q_i) log Q_j for i < j in (b) and exp L ≤ H ≤ exp L + 1 in (c); internal permutations in (f); board design |
| 3.8 | EllipticCurveEnvironments §4.12 | yes, "4.12 Bases, levels and heights" | yes | ℓ ≥ 11, 𝔅 finite containing ℓ, C ≥ 100 with p ≤ C on 𝔅; open head |
| 3.8 | EllipticCurveEnvironments §4.13 | yes, "4.13 Adequate fields, environments and jobs" | yes | the collection's unramifiedness in (a); [S : ℚ] dividing C·ℓ^(kC) in (b); jobs with k ≥ C and a point of order d⁸ in (c); i and total complexity in (d); open head |
| 3.8 | RestrictionSpacesOfStations §1.4 | yes, "1.4 Kits" | yes | kits, scaleCost = 2 + log n_K + R_K, Calibrates over Galois number fields; open head |
| 3.8 | RestrictionSpacesOfStations §1.5 | yes, "1.5 Station fields and internal primes" | yes | kits(k), kitCost, dg = ★n_K ≥ 1, rd = ★R_K, Ram, Arch; num, and log p ≤ num(p) in (b); open head |
| 3.8 | RestrictionSpacesOfStationsPartIII §0.14 | yes, "0.14 Inertia at an embedding and the local differents of a number field" | yes | (a)(iii): for K Galois, p ∤ disc K iff only the identity is inertial at v; status T1; open head |
| 3.8 | LocalDifferentsThroughEmbeddings 3.8 | yes, "3.8 The class of place data and its consequences" | yes | (b): nine statements, the second (I), the eighth (R); (g) proves the class; board design |
| 3.8 | ExplicitNumberFields §0.7 | yes, "0.7 Serre's bound for relative discriminants" | yes | the root-discriminant form; at the base ℚ it reads log ρ_E ≤ (1 − 1/n)·Σ log p + log n; main |
| 3.8 | HyperfiniteLengthCategories 2.5 | yes, "2.5 Transfer and the quotation" | yes | transfer in (a)–(d), the quotation ★ read from a model in (e); board design |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes, "1.1 Laws of orders of magnitude" | yes | x ≼_g y, and x ≺_g y as the failure of y ≼_g x, with s_g = max(2, abs g) (so 1 ≺ x says x > 2ⁿ for every n); board design |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.2 | yes, "1.2 The horizon and the scales" | yes | below the horizon, scales, v, the order, moderate and tiny with closure under powers in (d), testability by cardinality for internally finite types in (e); board design |
| 3.8 | HyperfiniteLengthCategoriesPartII 5.14 | yes, "5.14 The collection's sequences of scales; internal permutations" | yes | (a)–(e) give (C1)–(C5) clause for clause, with 1 ≺_(log Q_i) log Q_j for i < j in (b) and exp L ≤ H ≤ exp L + 1 in (c); internal permutations in (f); board design |
| 3.9 | RestrictionSpacesOfStations §1.5 | yes, "1.5 Station fields and internal primes" | yes | kits(k), kitCost, dg = ★n_K ≥ 1, rd = ★R_K, Ram, Arch; num, and log p ≤ num(p) in (b); open head |
| 3.9 | RestrictionSpacesOfStations §1.6 | yes, "1.6 Stamps, slots and cells" | yes | stamps with b ≤ 2a and their order, ℓ = hlog(b/a), Mod_g and Good_g; open head |
| 3.9 | RestrictionSpacesOfStations §1.7 | yes, "1.7 Roofs and the parameters of a station" | yes | ambient data in (b), the settings and their conditions in (c), fits and station parameters in (d); open head |
| 3.9 | EllipticCurveEnvironments §4.12 | yes, "4.12 Bases, levels and heights" | yes | ℓ ≥ 11, 𝔅 finite containing ℓ, C ≥ 100 with p ≤ C on 𝔅; open head |
| 3.9 | InterpolationAtRetainedPlacesPartII §1.1 | yes, "1.1 Views, stage data and soundstages" | yes | U, R, H, floorG, ceilG in (a); the ten clauses of StageLimits in (b); params, T = QN_(7·10^8) and finish in (c); open head |
| 3.9 | HyperfiniteLengthCategories 2.5 | yes, "2.5 Transfer and the quotation" | yes | transfer in (a)–(d), the quotation ★ read from a model in (e); board design |
| 3.9 | HyperfiniteLengthCategories 3.6 | yes, "3.6 Internal maps, predicates, finiteness, the index" | yes | →ᵢ and ×ᵢ in (a); internal finiteness, the internal cardinality with the junk value 0, [n] with cardinality n in (c); board design |
| 3.9 | HyperfiniteLengthCategories 3.7 | yes, "3.7 Hyper arithmetic and internal arrays" | yes | arithmetic of αˢ in (a), exp, log, floor, ceiling and √ in (c), index data and internal vectors in (d); board design |
| 3.9 | HyperfiniteLengthCategories 3.8 | yes, "3.8 The horizon and testable index types" | yes | horizonN in (a); testable = internally finite with cardinality ≤ Hⁿ in (b); closure under ×ᵢ in (c); board design |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.1 | yes, "1.1 Laws of orders of magnitude" | yes | x ≼_g y, and x ≺_g y as the failure of y ≼_g x, with s_g = max(2, abs g) (so 1 ≺ x says x > 2ⁿ for every n); board design |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.2 | yes, "1.2 The horizon and the scales" | yes | below the horizon, scales, v, the order, moderate and tiny with closure under powers in (d), testability by cardinality for internally finite types in (e); board design |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes, "4.12 Residue sums and averages at a scale" | yes | light = hyperfinite with moderate cardinality, in (a); board design |
| 3.9 | HyperfiniteLengthCategoriesPartII 5.14 | yes, "5.14 The collection's sequences of scales; internal permutations" | yes | (a)–(e) give (C1)–(C5) clause for clause, with 1 ≺_(log Q_i) log Q_j for i < j in (b) and exp L ≤ H ≤ exp L + 1 in (c); internal permutations in (f); board design |
| 3.10 | RestrictionSpacesOfStations §1.7 | yes, "1.7 Roofs and the parameters of a station" | yes | ambient data in (b), the settings and their conditions in (c), fits and station parameters in (d); open head |
| 3.10 | EllipticCurveEnvironments §4.13 | yes, "4.13 Adequate fields, environments and jobs" | yes | the collection's unramifiedness in (a); [S : ℚ] dividing C·ℓ^(kC) in (b); jobs with k ≥ C and a point of order d⁸ in (c); i and total complexity in (d); open head |
| 3.10 | RankAndOrderOfVanishing §4.1 | yes, "4.1 The prime count with one constant on [1, ∞)" | yes | P(σ), and RiemannHypothesis gives P(1/2) in (b); open head |
| 3.10 | HyperfiniteLengthCategories 3.7 | yes, "3.7 Hyper arithmetic and internal arrays" | yes | arithmetic of αˢ in (a), exp, log, floor, ceiling and √ in (c), index data and internal vectors in (d); board design |
| 3.10 | HyperfiniteLengthCategories 3.8 | yes, "3.8 The horizon and testable index types" | yes | horizonN in (a); testable = internally finite with cardinality ≤ Hⁿ in (b); closure under ×ᵢ in (c); board design |
| 3.10 | HyperfiniteLengthCategoriesPartII 1.1 | yes, "1.1 Laws of orders of magnitude" | yes | x ≼_g y, and x ≺_g y as the failure of y ≼_g x, with s_g = max(2, abs g) (so 1 ≺ x says x > 2ⁿ for every n); board design |
| 3.10 | HyperfiniteLengthCategoriesPartII 1.2 | yes, "1.2 The horizon and the scales" | yes | below the horizon, scales, v, the order, moderate and tiny with closure under powers in (d), testability by cardinality for internally finite types in (e); board design |
| 3.10 | HyperfiniteLengthCategoriesPartII 5.14 | yes, "5.14 The collection's sequences of scales; internal permutations" | yes | (a)–(e) give (C1)–(C5) clause for clause, with 1 ≺_(log Q_i) log Q_j for i < j in (b) and exp L ≤ H ≤ exp L + 1 in (c); internal permutations in (f); board design |
| 3.11 | RestrictionToSynchronizedIntervals §4.12 | yes, "4.12 Pocket scales, solvent chassis, anchorages and stations" | yes | pocket scales in (a); anchorages, stations, compactness and box stock below G in (c); open head |
| 3.11 | RestrictionSpacesOfStationsPartII §1.4 | yes, "1.4 Motors, chassis and sheets" | yes | motors and chassis in (a), liners and sheets, plain or not, in (b); open head |
| 3.11 | RestrictionSpacesOfStationsPartII §2.7 | yes, "2.7 Printings and plates" | yes | printings with their legality, resY and fly in (a); plates and Flies in (b); open head |
| 3.11 | RestrictionSpacesOfStationsPartII §3.13 | yes, "3.13 The mask page and the price page" | yes | PricePage for plain plates in (c); open head |
| 3.11 | RestrictionSpacesOfStationsPartII §3.16 | yes, "3.16 Pages, trials and factories" | yes | Pages; a trial is plates with Pages; a factory is a plain trial with unit = 1, val(rate) ≺_v(h) 1 and PricePage; open head |
| 3.11 | RestrictionSpacesOfStationsPartIII §2.7 | yes, "2.7 Grids and grid actions" | yes | grid actions on sheets in (c); open head |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.1 | yes, "1.1 Laws of orders of magnitude" | yes | x ≼_g y, and x ≺_g y as the failure of y ≼_g x, with s_g = max(2, abs g) (so 1 ≺ x says x > 2ⁿ for every n); board design |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.2 | yes, "1.2 The horizon and the scales" | yes | below the horizon, scales, v, the order, moderate and tiny with closure under powers in (d), testability by cardinality for internally finite types in (e); board design |
| 3.11 | HyperfiniteLengthCategoriesPartII 5.14 | yes, "5.14 The collection's sequences of scales; internal permutations" | yes | (a)–(e) give (C1)–(C5) clause for clause, with 1 ≺_(log Q_i) log Q_j for i < j in (b) and exp L ≤ H ≤ exp L + 1 in (c); internal permutations in (f); board design |
| 4.12 | RestrictionSpacesOfStations §1.5 | yes, "1.5 Station fields and internal primes" | yes | kits(k), kitCost, dg = ★n_K ≥ 1, rd = ★R_K, Ram, Arch; num, and log p ≤ num(p) in (b); open head |
| 4.12 | RestrictionSpacesOfStations §1.6 | yes, "1.6 Stamps, slots and cells" | yes | stamps with b ≤ 2a and their order, ℓ = hlog(b/a), Mod_g and Good_g; open head |
| 4.12 | RestrictionSpacesOfStations §1.7 | yes, "1.7 Roofs and the parameters of a station" | yes | ambient data in (b), the settings and their conditions in (c), fits and station parameters in (d); open head |
| 4.12 | RestrictionSpacesOfStationsPartII §1.1 | yes, "1.1 Widths and live slots" | yes | live slots (bounded by slotCap); open head |
| 4.12 | RestrictionSpacesOfStationsPartII §1.2 | yes, "1.2 Matrices at a station" | yes | branch families and local families at p in (a); open head |
| 4.12 | RestrictionSpacesOfStationsPartII §1.6 | yes, "1.6 Lattice modes and notches" | yes | canon = (0, 0) in (a); open head |
| 4.12 | RestrictionSpacesOfStationsPartII §2.7 | yes, "2.7 Printings and plates" | yes | printings with their legality, resY and fly in (a); plates and Flies in (b); open head |
| 4.12 | RestrictionSpacesOfStationsPartIII §2.12 | yes, "2.12 Rooted and watered plates, spans and rebased sheets" | yes | Rooted in (b), spans and amounts in (d), rebased sheets keeping G in (e); open head |
| 4.12 | RestrictionSpacesOfStationsPartIII §2.13 | yes, "2.13 Rolling families and the laws of rebasing" | yes | rolling families and trial(Φ, b) in (a), sound in (b); open head |
| 4.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, "3.12 Maps, images and kernels" | yes | composites with the composite relation as graph in (a); rank f = dim range f in (b); board design |
| 4.12 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, "4.15 Hyperfinite products and meets" | yes | Πf with eval_i∘Πf = f_i over a G-small index in (c); its Check on the empty index; board design |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.6 | yes, "2.6 The residue field and the residue map" | yes | R_G an ordered field with val : R_G → ℝˢ in (a), res in (b); board design |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.7 | yes, "2.7 Legal residue families; small types" | yes | small at G = internally finite with moderate cardinality, in (d); board design |
| 4.12 | HyperfiniteLengthCategories 4.9 | yes, "4.9 Spaces, laws, plots, legal elements" | yes | legal elements and legal functions; board design |
| 4.12 | HyperfiniteLengthCategories 4.11 | yes, "4.11 Closure rules of legality" | yes | evaluation and composition of internal maps are legal; board design |
| 4.13 | InterpolationAtRetainedPlacesPartII §1.1 | yes, "1.1 Views, stage data and soundstages" | yes | U, R, H, floorG, ceilG in (a); the ten clauses of StageLimits in (b); params, T = QN_(7·10^8) and finish in (c); open head |
| 4.13 | RestrictionSpacesOfStations §1.7 | yes, "1.7 Roofs and the parameters of a station" | yes | ambient data in (b), the settings and their conditions in (c), fits and station parameters in (d); open head |
| 4.13 | HyperfiniteLengthCategoriesPartII 1.1 | yes, "1.1 Laws of orders of magnitude" | yes | x ≼_g y, and x ≺_g y as the failure of y ≼_g x, with s_g = max(2, abs g) (so 1 ≺ x says x > 2ⁿ for every n); board design |
| 4.13 | HyperfiniteLengthCategoriesPartII 4.12 | yes, "4.12 Residue sums and averages at a scale" | yes | light = hyperfinite with moderate cardinality, in (a); board design |
| 4.13 | HyperfiniteLengthCategoriesPartII 5.14 | yes, "5.14 The collection's sequences of scales; internal permutations" | yes | (a)–(e) give (C1)–(C5) clause for clause, with 1 ≺_(log Q_i) log Q_j for i < j in (b) and exp L ≤ H ≤ exp L + 1 in (c); internal permutations in (f); board design |
| 4.14 | RestrictionToSynchronizedIntervals §5.15 | yes, "5.15 Scopes, kit parts and renders" | yes | scopes h < L ≤ G, drop, kit parts and out in (a); renders in (c); open head |
| 4.14 | RestrictionToSynchronizedIntervals §6.18 | yes, "6.18 Albums" | yes | an album of a station for a concert; open head |
| 4.14 | RestrictionSpacesOfStationsPartII §3.16 | yes, "3.16 Pages, trials and factories" | yes | Pages; a trial is plates with Pages; a factory is a plain trial with unit = 1, val(rate) ≺_v(h) 1 and PricePage; open head |
| 4.14 | RestrictionSpacesOfStationsPartII §4.18 | yes, "4.18 Tensor units, universal orders and the gauge law" | yes | Gauges(z) for plain plates in (c); open head |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.12 | yes, "2.12 Rooted and watered plates, spans and rebased sheets" | yes | Rooted in (b), spans and amounts in (d), rebased sheets keeping G in (e); open head |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.13 | yes, "2.13 Rolling families and the laws of rebasing" | yes | rolling families and trial(Φ, b) in (a), sound in (b); open head |
| 4.14 | ExtractionOfGaussianFlags §2.9 | yes, "2.9 Templates, concerts and the statement of the stackable test" | yes | concerts and books in (b); open head |
| 4.14 | HyperfiniteLengthCategories 2.5 | yes, "2.5 Transfer and the quotation" | yes | transfer in (a)–(d), the quotation ★ read from a model in (e); board design |
| 4.14 | HyperfiniteLengthCategories 3.8 | yes, "3.8 The horizon and testable index types" | yes | horizonN in (a); testable = internally finite with cardinality ≤ Hⁿ in (b); closure under ×ᵢ in (c); board design |
| 4.14 | HyperfiniteLengthCategoriesPartII 1.2 | yes, "1.2 The horizon and the scales" | yes | below the horizon, scales, v, the order, moderate and tiny with closure under powers in (d), testability by cardinality for internally finite types in (e); board design |

Named in prose and opened as well: VerticalFluxReductionPartII §1.3, VerticalFluxReductionPartIII §4.18, ExtractionOfGaussianFlags §§2.9(e) and 3.14, InterpolationAtRetainedPlacesPartIII §3.11, InterpolationAtRetainedPlacesPartV §5.27, RestrictionToSynchronizedIntervals §6.17, LocalDifferentsThroughEmbeddings §3.7(a) and EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1 (its bound for K = ℚ is Σ_(p|m) log p + log lcm(1, …, n), with no Galois hypothesis, as the comparison in 3.8 says). Each heading exists under the id cited.

**Library declarations at the pins.** Mathlib: `Matrix.fromBlocks_multiply`, `Matrix.fromBlocks_one`, `Matrix.fromBlocks_inj`; `Matrix.fromBlocksZero₂₁Invertible` and `Matrix.invOf_fromBlocks_zero₂₁_eq`, in a section over a commutative ring, as the README says; `Matrix.GeneralLinearGroup` over a semiring; `Equiv.Perm.viaEmbeddingHom`, `Equiv.Perm.viaEmbedding_apply`, `Function.Embedding.nonempty_of_card_le`, `Equiv.prodShear`, `Nat.card_prod`, `Nat.card_fun`, `Nat.clog`, `ZMod.card`, `NumberField.Embeddings.card`, `NumberField.not_dvd_discr_iff_isUnramifiedIn`, `IsAlgClosed.lift`, `PadicComplex`, `RiemannHypothesis`, and the real exponential and logarithm lemmas. Tau Ceti: `TauCeti.PermutationWreathProduct.mul_left` ((a·b).left x = a.left x · b.left(a.right⁻¹ • x)) and `inv_left`, `TauCeti.WreathProduct`, `TauCeti.WreathProduct.imprimitiveToPerm` and `imprimitiveToPerm_apply` (the image of (i, x) is (w.right i, w.left(w.right i) • x)), `TauCeti.GL2Mirabolic.affineGroupMulEquiv` over a ring. All present with the statements the README gives.

**Ownership.** No roadmap on main or at an open head states filings, docks, the camp, fluency or the sound scan. The design of RestrictionToSynchronizedIntervalsPartVII, later in the merge order, restates rays, fluency and the sound scan in a section that says it belongs in Layer 4 here, with the same statement; this roadmap is the owner. No declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap. The package makes no supplier addition (`additions.json` is empty), has no gap, and the pull request changes nothing outside the package's folder.

**Policy.** No pull-request number, process narrative, machine path, `lemma`, `set_option` or line-number locator in the README, the Lean file or the manifest; every section has a line of needs and a Locators line; no layer is named after a part of a source.

**Dependency check.**

```text
depcheck: 174 roadmaps, 1024 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

**Section check.**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); RankAndOrderOfVanishing (#7620 at 12317da); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionToSynchronizedIntervals (#9486 at 25ea784); ExtractionOfGaussianFlags (#9330 at 33b19a5)
sections: 0 finding(s) against ece30e3883f1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Sources.** Serre1981: Proposition 5 stands in §1.3 on the page before the one headed 130, and Proposition 6 in §1.4 on that page (Serre1981 lines 248 and 273); its Galois case is log d_E ≤ (n − 1)·Σ log p + n·log n over the primes dividing d_E, the form the route of 3.8(c′)–(e′) uses. OAI26BSD: Definition 3.63 has lists of packets each with one further inert bit and a permutation of the packet alphabet fixing those bits (item 1); Theorem 3.80 concludes a single system (item 2); Theorem 3.82 has the hypotheses and conclusions of items 3 and 4, and its proof takes G = e_.2 and names P₀, s₀, F₀, N₀ for the elliptic data (item 7; OAI26BSD lines 5280 and 5286). OAI26lib RC/Archive/Foundation.lean: the structure Filing has the fields of 3.10(a) (the environment, effective of type PNT.Effective, Spect in the lowest universe with index data, nonempty, even, its logarithm moderate at gS, a staff, K0 with 1 ≤ K0 ≼ 1), lanes is Spect ×ᵢ (Active ×ᵢ Pack), spect_card and lanes_card carry Cloud 680000000 and Cloud 640000000, and the file has no sorry, axiom or native_decide.

**Arrangement.** OAI26lib has the largest share of the locators and no table of contents. By its folders, as the Locators lines give them: Layer 1 draws on the root of RankCircuits and on Grid, Igneous, Frames, Freeze and Ramp, and on Oscillator and XTR of EllipticRank; Layer 2 on Marker and Archive; Layer 3 on Archive, Place, Leaf and Analytic; Layer 4 on Down and Desk. No layer is one folder and Archive is split between two layers. The order of the layers is forced by the needs 1.3 → 1.4 → 1.5 → 2.7 → 3.9 → 3.10 → 3.11 → 4.14 and 3.8 → 3.9.

**The filed text** (board issue 42328). Its 20 sections: Scope, Deep terms, the meaning of the statuses, Notation and conventions, §§1–15 and "Why it matters". Scope, Deep terms, the statuses, the conventions, §§6, 8, 11, 12, 13, 14 and the end goal were read beside the README in full; for §§1–5, 7, 9, 10 and 15 every formula, constant and index of the filed statements was matched against the README (none is missing; only section numbers differ, by the rule of the Conventions), after the README's own sections had been read and recomputed. Statuses are as filed ((c)–(e) of §8 "T1 given PlaceAPI"; §§12 and 14 definitions). The differences, none a departure: the testability convention carries the correction recorded as `corrected: F02` (internal finiteness added; right, since ℤ/0 has internal cardinality 0 and is not testable); the class PlaceAPI, filed at "RSS-III Scope and §2", is cited at LocalDifferentsThroughEmbeddings §3.8(b), where the board placed the class of place data, and the inertia criterion at RestrictionSpacesOfStationsPartIII §0.14, where that roadmap's text now has it; job(E) names its torsion point. The end goal of "Why it matters" is in the Summary in the README's words. 2.6(c), 3.8(g)–(i), 3.8(c′)–(e′), the Checks and the comparisons are additions, true and sourced as checked above.

Filed text: 20 sections compared; departures: none

## Not verifiable

- That each restated theorem has a closed term in the file its Locators line names, and that none of those files contains sorry, an axiom or native_decide (Conventions, line 45): only RC/Archive/Foundation.lean is held as text this round; for it the claim is true. Round 1 opened three further files.
- What RestrictionToSynchronizedIntervalsPartVIII proves and uses (the Summary, 4.12, 4.14, Downstream consumers, Scope and ownership): that roadmap has a filed text on the board and no design or README, so there is no section to open.
- That `Suggested.lean` elaborates: no Lean was run in this pass. The file is unchanged since the repair of round 1 elaborated it, and the elaborated signatures recorded for this head agree with it.
- Ownership against packages under review on other branches of the board: none is listed for this roadmap's objects.

## Source issues

- none

## For the human reviewers

- **Licence.** Both OpenAI sources are unrefereed and machine-written, read from the authors' repository under Apache-2.0 (`packages/RestrictionToSynchronizedIntervalsPartII/sources.toml`); the filed text records that the licence's copyright placeholder is not filled in.
- **Licence.** `Payload` in `packages/RestrictionToSynchronizedIntervalsPartII/Suggested.lean` shares its name with a structure of OAI26lib RC/Marker/Panels.lean; the definitions differ (a Mathlib semidirect product over any ring here).
- **Not tested.** OAI26lib, the source with the largest share of locators, has no table of contents; the arrangement was compared with its folder tree as the Locators lines give it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c5021156fb2aa3de471e2fcd96e76bf3559c5bb2", "job": "RT-RestrictionToSynchronizedIntervalsPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->

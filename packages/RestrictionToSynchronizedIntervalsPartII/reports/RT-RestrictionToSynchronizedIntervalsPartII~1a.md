<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47588#issuecomment-8115411496 -->
Red team round 1 pass a (claude) of 935f363

Verdict: accepted

**Source independence:** 10 passages compared with 3 sources (OAI26BSD, OAI26lib, Serre1981); the longest shared run is 13 words, in item 4 of the Relation to the manuscript (C03), nothing else shared beyond technical names; largest share OAI26lib, 40 of 62 locators; contents compared with OAI26lib (it has no table of contents: its folder tree, as the Locator lines give it) and with OAI26BSD §§3.1–3.8: independent.

**Research link:** The statement of the arrangement (4.14(b)) is the formal counterpart, in the OpenAI collection's library, of Theorem 3.82 of OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*; 3.8 rests on Serre (1981), Proposition 6. Rests on the README's Relation to the manuscript and on both texts, which I opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the unrefereed library openai/math, lean/OAI/NumberTheory, which carries filings, the station-field bounds, payloads and the arrangement's statement (four files opened). Field: number theory. No cited author matches the pull request's author. Serre's bound: Publ. Math. IHÉS 54 (1981), read on Numdam.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Four small corrections and one format note, none blocking. Every line of `README.md` (593 lines) and of `Suggested.lean` (110 lines) was read; the 108 supplier citations on the lines of needs were resolved against the suppliers as they stand now; the arithmetic of the Checks and of the route inequalities was recomputed; four files of the source library, the manuscript at its nine locators and Serre's article at Proposition 6 were opened.

Source independence: 10 passages compared with 3 sources (OAI26BSD, OAI26lib, Serre1981); the longest shared run is 13 words, in item 4 of the Relation to the manuscript (C03), nothing else shared beyond technical names; largest share OAI26lib, 40 of 62 locators; contents compared with OAI26lib (it has no table of contents: its folder tree, as the Locator lines give it) and with OAI26BSD §§3.1–3.8: independent.

Research link: The statement of the arrangement (4.14(b)) is the formal counterpart, in the OpenAI collection's library, of Theorem 3.82 of OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*; 3.8 rests on Serre (1981), Proposition 6. Rests on the README's Relation to the manuscript and on both texts, which I opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the unrefereed library openai/math, lean/OAI/NumberTheory, which carries filings, the station-field bounds, payloads and the arrangement's statement (four files opened). Field: number theory. No cited author matches the pull request's author. Serre's bound: Publ. Math. IHÉS 54 (1981), read on Numdam.

## C01 — Two lines of needs omit a section that the statement uses directly

A reader who builds 3.11 or 4.12 from its line of needs alone does not find where two of its objects are defined. In 3.11(c), line 396, the statement is about "the scale G = SlackS_600000000 of the camp", and its route uses (C3) for that scale; the camp is defined in 3.9(a), but the line of needs of 3.11 (line 402) lists §3.10 only among this roadmap's sections. In 4.12, lines 427–429, the statement quantifies over slots with their order t_i ≤ s, over internal primes and over "the menu of the parameters of z"; these are RestrictionSpacesOfStations §§1.5, 1.6 and 1.7, which the line of needs (line 437) and the Dependencies of Layer 4 do not name (they reach them only through RestrictionSpacesOfStationsPartII). No order of build changes, since 3.10 needs 3.9 and RestrictionSpacesOfStationsPartII needs RestrictionSpacesOfStations. The smallest change: add §3.9 to the needs of 3.11, and RestrictionSpacesOfStations §§1.5, 1.6 and 1.7 to the needs of 4.12, with the same additions in the two Dependencies paragraphs.

## C02 — The supplier contract for HyperfiniteLengthCategoriesPartII does not list §2.6, which 4.12 cites

The line of needs of 4.12 (line 437) and the Dependencies of Layer 4 (line 488) cite HyperfiniteLengthCategoriesPartII 2.6, the residue field R_G in which fluency takes its value (4.12(a), "fluency(z, s, p, t, A) ∈ R_G"). The contract "From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII" (line 535) lists §§1.1, 1.2, 2.7, 4.12 and 5.14 and not §2.6, and the Conventions never say where R_G comes from, so the one place of the README that says what is taken from each supplier is incomplete for this section. I opened §2.6 in that roadmap's design: it defines R_G with val : R_G → ℝˢ, which is what 4.12 uses. The smallest change: add "§2.6 (the residue field R_G and val)" to that contract.

## C03 — Items 3 and 4 of the Relation to the manuscript follow the statement of the manuscript's Theorem 3.82 clause by clause

Item 4 (line 497) lists the conclusions as "two-sided degree bounds, the dyadic index bound, the matching of cuts and computations, and the reward rules Q"; the manuscript's Theorem 3.82 (p. 107; OAI26BSD line 5275–5277) has the same list in the same order, 13 consecutive words in common, and item 3 (line 496) keeps the order and most of the words of its hypotheses (OAI26BSD lines 5269–5274: the run "log n, log[K : ℚ], the logarithmic root discriminant and" is shared). The four conclusions are the manuscript's own names for its results and a comparison has to name them, so I do not hold this to be a copied passage; but the two sentences are closer to the source than the rest of the README, which is in its own words throughout. The smallest change would be to break the order and the connecting words, for example in item 4: "its conclusion is that of its Theorem 3.80 for a single system: degree bounds from both sides, a dyadic bound on the index, cuts matched with computations, and its rules Q for rewards".

## C04 — The route of 4.12 no longer names the section that gives the composite of two maps

The filed text (§12 of board issue 42328, Route) derives the legality of ray "by composition of legal maps (HLC-III §12(a))". The README's route (line 435) cites HyperfiniteLengthCategories §§4.9 and 4.11 and RestrictionSpacesOfStationsPartII §2.7 instead. Those are the right homes for "legal in all its arguments" (4.11 is the closure rules, and 2.7 says the printed operations are legal), but the composite resY∘fly as a map, with its legal graph, is HyperfiniteLengthCategoriesPartIII §3.12(a) ("the composite g∘f has as graph the composite relation"), which the route no longer names; the section stays on the line of needs, where it reads as cited for the rank of (b) only. The smallest change: "ray is a map as a composite of maps (HyperfiniteLengthCategoriesPartIII §3.12(a)), legal in its arguments by …".

## N01 — RestrictionToSynchronizedIntervals now has an open head, so its citations can carry the section sign

The Conventions (line 32) list RestrictionToSynchronizedIntervals among the roadmaps cited by name and id without the sign on the lines of needs (3.11 and 4.14). That roadmap is now an open pull request of the roadmap repository, and its §§4.12, 5.15, 6.17 and 6.18 exist there under these ids with the content used; the signed form `RestrictionToSynchronizedIntervals §4.12`, `§§5.15 and 6.18` would let the section check read these three citations. The other five roadmaps of that list are still board designs.

## Verified sound

**Counts.** Declarations read: 4 of 4. README targets read: 14 sections (1.1–1.5, 2.6–2.7, 3.8–3.11, 4.12–4.14) with their 50 lettered clauses, and the 8 items of the Relation to the manuscript. Locators verified: 9 of 9 of OAI26BSD (each number and printed page, read from the running heads), 2 of 2 of Serre1981, 4 of 38 files of OAI26lib. Checks tested: the 44 Checks and the 4 witnesses of the Conventions, every one that carries a value recomputed (table below). Sibling citations checked: 108 on the lines of needs (table below), and the further ones of Scope and ownership, listed after it. Library declarations: the 6 Tau Ceti declarations of the contract and 30 of the Mathlib ones were looked up at the pins, and those whose statement the README describes were read there (the two block triangular inverses, which are under `CommRing`; `Matrix.fromBlocks_multiply`, `Matrix.fromBlocks_one`, `Matrix.fromBlocks_inj`; `Equiv.Perm.viaEmbeddingHom` and `Equiv.Perm.viaEmbedding_apply`; `Function.Embedding.nonempty_of_card_le`; `Nat.card_prod`, `Nat.card_fun`; `Equiv.prodShear`; `NumberField.Embeddings.card`; `NumberField.not_dvd_discr_iff_isUnramifiedIn`; `IsAlgClosed.lift` with the instance that ℂ_p is algebraically closed; the wreath product laws and `imprimitiveToPerm_apply`; `affineGroupMulEquiv`). The remaining Mathlib names are core notions (`Matrix`, `ZMod`, `Nat.card`, `SemidirectProduct`, `MulAut` and the like).

**Declarations of `Suggested.lean`.**

| declaration | context | README | computed | result |
| --- | --- | --- | --- | --- |
| `payloadAction` | no `variable`; binders `(I K R : Type*) [Ring R] [Fintype I] [DecidableEq I]` | 2.6(b)–(c), action by left multiplication | g = [−1], δ = [5]: g·δ = [−5]; map_mul by associativity | agrees |
| `Payload` | same binders | 2.6(b)–(c): `left` the delta, `right` the bend | Mathlib law (n, g)(n′, g′) = (n·φ_g n′, gg′): (−1, 3)(1, 5) has delta 3 + (−1)·5 = −2, bend −1 | agrees with 2.6(b) |
| `payloadMat` | adds `[Fintype K] [DecidableEq K]` | mat(s) = [bend, delta; 0, 1] | [b, δ; 0, 1]·[b⁻¹, −b⁻¹δ; 0, 1] = [1, −δ + δ; 0, 1] = 1, and the other product [1, b⁻¹δ − b⁻¹δ; 0, 1] = 1 | a unit over any ring |
| `payloadMat_mul_injective_range` | all five instance binders in its own signature | 2.6(c), same generality (any ring) | I empty: range {1} = {M : M₂₂ = 1}; K empty: range all of GL(I); zero ring: one point on both sides; [1, 0; 1, 1] over ℤ: a unit with M₂₁ = 1, excluded; [2, 0; 0, 1] over ℤ: not a unit; noncommutative R: M·M⁻¹ = 1 gives C′ = 0, D′ = 1, AA′ = 1 and M⁻¹·M = 1 gives A′A = 1 | true as typed |

The file has no `variable` block, no `set_option`, no sorry'd data, no `lemma`; `payloadAction` and `payloadMat` have complete bodies. The one-tactic probe: the three conjuncts need `fromBlocks_multiply`, `fromBlocks_inj` and the argument on the inverse's blocks, so the theorem is not one library lemma. The pins do not have it: Tau Ceti's `TauCeti.GL2Mirabolic.affineGroupMulEquiv` is the case of one-point I and K (it sends (b, a) to [a, b; 0, 1], read in `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Mirabolic.lean`), and no file of Tau Ceti pairs `fromBlocks` with a semidirect product.

**Headline theorems.** From the Summary: the station-field bounds (3.8(a), (c′)–(e′)), the testable lanes (3.10(c)) with finish(stage(z)) = params(z) (4.13), payloads over every ring (2.6(c)) and the action of moves on actors (2.7(c)–(d)). The first, second and last are not statable at the pins (no environments, internal types, scales, station parameters, cells) and the module docstring names each with what it lacks; 2.6(c) is stated. The root-discriminant bound (R) and the inertia criterion (I) are statable at the pins but are owned by ExplicitNumberFields §0.7 and RestrictionSpacesOfStationsPartIII §0.14, which the README cites; they are not this roadmap's to state. Nothing in the file is padding.

**The adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, exponential gap | (x, y) = (0, 1); (1/2, idx) | 0 ≺ 1 holds, s_(exp 0) = 2, e < 4 so 1 ≺_1 e fails; exp(1/2) ≈ 1.6487 < 2, cap 2, exp(idx) > 2ⁿ | the hypothesis 1 ≺ y is needed and stated | none |
| Conventions, tug | s = (1, 1), t = (−1, 0) | st = (−1, 1·0 + 1) = (−1, 1); (x, y)·mat(st) = (−x, x + y) = tug(t)(tug(s)(x, y)); tug(s)(tug(t)(x, y)) = (−x, −x + y) | contravariant | none |
| Conventions, wreath coordinates | T = {0, 1}, π the transposition, c = (x, y) | (π, c)² = (id, (c(1)c(0), c(0)c(1))) = (id, (yx, xy)); in Tau Ceti's coordinates a = (y, x), (a·a)(0) = a(0)·a(π⁻¹0) = yx; inverse: c(π⁻¹b)·c(π⁻¹b)⁻¹ = 1 | agrees with `PermutationWreathProduct.mul_left` | none |
| Conventions and 1.3(d), deck | ℓ = 11, k = 24, width 1, levels 2 and 3 | 24 ≤ 24: stride 1, cut(1) = 11^12, height(1) = 12, side·cut = 11^24; 36 > 24: stride 0, cut 1, side 11^24 | holds | none |
| 1.1(a) | n = 0, 2 | ZMod 0 = ℤ and G_0 = T² infinite, `Nat.card` 0 = 0²; G_2 has 4 points | n ≠ 0 needed for finiteness only | none |
| 1.1(b) | rows (1, 2), (3, 4) | det = 4 − 6 = −2 | holds | none |
| 1.2(a) | second clause at exp x < 2 and ≥ 2; third at (log x, log y) | exp x < 2: relation ≺, exp y > 2ⁿ for infinite y; exp x ≥ 2: (C5) | holds | none |
| 1.2(b)–(d) | each of the 12 gaps | U^(i+1) ≺ U^(j+1) (ratio ≥ U); log Q_i ≺ Q_0; Q_0^(i+1) ≺ Q_200; Q_200^(10^6+1) ≺ Q_201 ≺ L₀, 201 < K; U^6144 ≺ Q_200 ≤ J^4; Q_0^1024 ≺ Q_500; n·log Q_1260000 ≺ Q_0 ≤ J^1001; n·U^1025 ≺ L₀ | each follows from the clause of §5.14 named | none |
| 1.2 Check, the two T | Q_0^922 against QN_700000000 | Q_0^922 < Q_1 ≤ Q_700000000 | holds | none |
| 1.3(b) | the two counts | 2·Q_200·Q_450 < Q_451; Q_500^1000 + (2Q_0^1024 + 2)·Q_500^6·2 < Q_501 | holds | none |
| 1.3(c) | ℓ = 11 | log 11 ≈ 2.398 ≥ 1; J^7 ≺ J^8·log ℓ ≺ J^9; log expJ(7) = J^8 ≤ J^8·primeLog, so the window is sharp | holds | none |
| 1.3(e) | d = 0, 1, 2; d = 2ⁿ | radius(0) = 12288, radius(1) = 2^14, radius(2) = 128·2048·10 = 2621440 ≤ 2^22; 2048(2·2ⁿ + 6) ≤ 2^(14+n) with equality at n = 0; (b + 8m + 2)·2m² + 8m ≤ 20m³ + 8m ≤ m⁴ for m ≥ 21; `Nat.clog` 2 3 = 2 | holds | none |
| 1.4(b) | (S, P, B) = (Fin 2, Fin 9, 3); B = 0; (#S)^B > #P; S empty, B > 0 | copies 1, 8 placed points, four transpositions, one fixed point; one map Fin 0 → S; copies 0; 0^B = 0 and #P/0 = 0 | holds | none |
| 1.4(c) | cells (ρ′, ω) | observe(cellShift(ρ)(ρ′, ω)) = hear(advance(ρ + ρ′))ω = hear(advance ρ)(observe(ρ′, ω)); observe(pack(ρ, ω)) = ω; the two cells of the Check have equal observations | holds | none |
| 1.5(a) | A empty with card B = 3; B empty; both empty; A empty, B nonempty | 0 against log 3; 0 = card A·0; log 1 = 0 = 0·0; log 1 = 0 = 0·info B | nonemptiness needed for products only | none |
| 1.5(b) | the eleven bounds | (2m + echoes)·J^8·log ℓ ≤ Q_890² ≺ Q_891; Bank: (2^(4·flips))^slips; Feedstock (1 + rooms)·info(Feed); Reel: Slack_690000000·(wordLength + 1)·log 2 ≺ Slack_689000000 as 689000000 < 690000000 and 1401000 < K − 1 | holds | none |
| 1.5(c) | Slack_0 | Cloud_0 = exp(Q_K) > exp(Q_K^c) + 1 ≥ H | Slack_1 needed | none |
| 2.6(a)–(b) | [2, 1; 0, 3] over ℚ; s = (−1, 3), t = (1, 5) | inverse [1/2, −1/6; 0, 1/3]; st = (−1, −2) = the matrix product; the variant law gives (−1, 8); s² = (1, 0) | holds | none |
| 2.6(c) | as in the table of declarations | | holds | none |
| 2.7(a) | ℤ/5, A = [2], B = [3] | stir([6]) = id | holds | none |
| 2.7(b) | the six laws on a packet (x, b, y, e, a) and a cell (ρ′, ω) | modulate(repaint)(ρ) = Σ_c′ hue_c′·(tug(s)ρ)(row, c′), the bit rows of mat(s) being (0, 1); paintCell(s)∘cellShift(tug(s)ρ): tug(s⁻¹)(tug(s)ρ + ρ′) = ρ + tug(s⁻¹)ρ′, as tug(s⁻¹)∘tug(s) = tug(s·s⁻¹); observe∘paintCell from the conjugation law at σ = tug(s⁻¹)ρ′ | holds | none |
| 2.7(c)–(d) | move (π, c), actor (b, ρ, ω) | image (πb, paintCell(c(b))(ρ, ω)); Tau Ceti's a(πb) = c(π⁻¹πb) = c(b); shift law at each tile from (b) | agrees with `imprimitiveToPerm_apply` | none |
| 3.8(a) | a standard job k = C; depth J^8 | [S_k : ℚ] divides C·ℓ^(kC), every job has k ≥ C; log C + C²·log ℓ; (★log C + ★C·primeLog)·J^8 | holds | none |
| 3.8 (I) | ℚ(i) at 2 and 5; a non-Galois cubic | conjugation inertial at 2 and 2 divides 4; not inertial at 5; the Galois hypothesis is in (I) | the statement of RestrictionSpacesOfStationsPartIII §0.14(a)(iii) | none |
| 3.8 (R) | ℚ(√−7), ℚ(i), ℚ(ζ₈) | 0.973 ≤ 2.639, and s = ∅ would read 0.973 ≤ 0.693; 0.693 ≤ 1.040 ≤ 1.386; 1.386 ≤ 1.906 ≤ 2.079 | holds; weaker than Serre's bound by the factor 1 − 1/n | none |
| 3.8 Checks on approximation | ℚ(i), divisor 300 at both embeddings; ℚ, the 30 primes ≤ 113 | degree 300 against cost 100·(1 + log 2)² + log 2 ≈ 287.37; 10^131/e^300 ≈ 5.15 > 2; degree 100.3 − 0.30 = 100 = cost, θ(113) ≈ 107.07 > 100.3, e^(−0.01) is no p-adic value | both conditions are in LocalDifferentsThroughEmbeddings §§3.7(a) and 3.8(b) | none |
| 3.9(a) | the nine conditions of RestrictionSpacesOfStations §1.7(c) | G ≤ sharp (Slack_600000000 ≤ Q_K = Ej_0 ≤ Ej_54); r < h < G (400000000 < K − 1); 1 ≺_v(sharp) T (K + 1 ≤ 700000000); T⁴ ≺_v(sharp) n; log p ≤ num(p) ≤ roof; p ∈ 𝔅 has p ≤ C | all nine listed and derived | none |
| 3.9(b) | (1, 1, 1); the high slot | l = 1 > 1/2: default stamp; 1/t = Q_10000000^(1/2) moderate at QS_10000000, not at QS_i for i < 10000000 | holds | none |
| 3.9(d) | card Active = 2, card Facade = 3, addrPow = 8 | extra = 2, card Addr = 12 ∈ [8, 14]; log card Pack ≤ 4·Slack_649999989 ≤ Slack_649999988 | holds | none |
| 3.10 | Spect = [2], [1]; an internally infinite Spect | 2 even, 1 odd; index data carry ★(Fintype), so Spect is internally finite and 1.5(c) applies; log card lanes ≤ 2·Slack_680000000 + Slack_649999988 ≤ Slack_640000000 | holds | none |
| 3.11 | the scale of(L₀) | log H ≤ L₀ + 1 < L₀²: not a pocket; G: 1 ≺_(Slack_600000000) L₀ ≤ log H | holds | none |
| 4.12 | I empty; two identity rays; two projections | 0 ≤ 0; ranks 1 and 2 against sums 2 and 2 | a joint rank | none |
| 4.13 | K0 = 1; the ten stage limits | no stage; each limit of InterpolationAtRetainedPlacesPartII §1.1(b) is listed with its section here, Cloud_640000000 = Cloud_(6.4·10^8) | holds | none |
| 4.14(b) | order of quantifiers | ∃k ∀z ∀p ∃d as filed | holds | none |

**Citations of other roadmaps on the lines of needs.** Each was opened where the roadmap stands now: on main, at the head of its open pull request, or (for the six roadmaps that are neither) in its accepted design on the board.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 2.4 | yes, board design | yes | internal types |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and the quotation ★ with named parameters, in (e) |
| 1.1 | HyperfiniteLengthCategories 3.6 | yes, board design | yes | internal maps and products, internal finiteness, the internal cardinality, [n] |
| 1.1 | HyperfiniteLengthCategories 3.7 | yes, board design | yes | hyper arithmetic in (a)–(c), index data in (d) |
| 1.1 | EllipticCurveEnvironments §1.1 | yes, open head | yes | G_n the kernel of n on T², #G_n = n² for n ≥ 1 in (b), the point [(1/n, 0)] of order n in (c) |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | the relations ≼_g, ≺_g with s_g = max(2, abs g), and their laws |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | scales, v, moderate and tiny in (b)–(d), testability by cardinality for internally finite types in (e) |
| 1.2 | HyperfiniteLengthCategoriesPartII 5.14 | yes, board design | yes | the comparisons (C1)–(C5) in (a)–(e), internal permutations in (f); its Checks have Cloud_0 above the horizon |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and the quotation ★ with named parameters, in (e) |
| 1.2 | HyperfiniteLengthCategories 3.7 | yes, board design | yes | hyper arithmetic in (a)–(c), index data in (d) |
| 1.3 | EllipticCurveEnvironments §1.1 | yes, open head | yes | G_n the kernel of n on T², #G_n = n² for n ≥ 1 in (b), the point [(1/n, 0)] of order n in (c) |
| 1.3 | EllipticCurveEnvironments §4.12 | yes, open head | yes | ℓ ≥ 11, 𝔅 with p ≤ C, C ≥ 100 |
| 1.3 | EllipticCurveEnvironments §4.13 | yes, open head | yes | unramified in the collection's sense in (a), [S : ℚ] dividing C·ℓ^(kC) in (b), jobs with k ≥ C and a torsion point of order d⁸ in (c), i and total complexity in (d) |
| 1.3 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and the quotation ★ with named parameters, in (e) |
| 1.3 | HyperfiniteLengthCategories 3.6 | yes, board design | yes | internal maps and products, internal finiteness, the internal cardinality, [n] |
| 1.3 | HyperfiniteLengthCategories 3.7 | yes, board design | yes | hyper arithmetic in (a)–(c), index data in (d) |
| 1.3 | HyperfiniteLengthCategories 3.8 | yes, board design | yes | testable types in (b), closure under ×ᵢ in (c) |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | the relations ≼_g, ≺_g with s_g = max(2, abs g), and their laws |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | scales, v, moderate and tiny in (b)–(d), testability by cardinality for internally finite types in (e) |
| 1.3 | HyperfiniteLengthCategoriesPartII 5.14 | yes, board design | yes | the comparisons (C1)–(C5) in (a)–(e), internal permutations in (f); its Checks have Cloud_0 above the horizon |
| 1.4 | EllipticCurveEnvironments §1.1 | yes, open head | yes | G_n the kernel of n on T², #G_n = n² for n ≥ 1 in (b), the point [(1/n, 0)] of order n in (c) |
| 1.4 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and the quotation ★ with named parameters, in (e) |
| 1.4 | HyperfiniteLengthCategories 3.6 | yes, board design | yes | internal maps and products, internal finiteness, the internal cardinality, [n] |
| 1.4 | HyperfiniteLengthCategories 3.7 | yes, board design | yes | hyper arithmetic in (a)–(c), index data in (d) |
| 1.4 | HyperfiniteLengthCategoriesPartII 5.14 | yes, board design | yes | the comparisons (C1)–(C5) in (a)–(e), internal permutations in (f); its Checks have Cloud_0 above the horizon |
| 1.4 | HyperfiniteLengthCategoriesPartVI 4.13 | yes, board design | yes | bits, packets on a type, lanes [n] → packets × bits and relay in (e) |
| 1.5 | HyperfiniteLengthCategories 3.6 | yes, board design | yes | internal maps and products, internal finiteness, the internal cardinality, [n] |
| 1.5 | HyperfiniteLengthCategories 3.7 | yes, board design | yes | hyper arithmetic in (a)–(c), index data in (d) |
| 1.5 | HyperfiniteLengthCategories 3.8 | yes, board design | yes | testable types in (b), closure under ×ᵢ in (c) |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | the relations ≼_g, ≺_g with s_g = max(2, abs g), and their laws |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | scales, v, moderate and tiny in (b)–(d), testability by cardinality for internally finite types in (e) |
| 1.5 | HyperfiniteLengthCategoriesPartII 5.14 | yes, board design | yes | the comparisons (C1)–(C5) in (a)–(e), internal permutations in (f); its Checks have Cloud_0 above the horizon |
| 2.7 | EllipticCurveEnvironments §1.1 | yes, open head | yes | G_n the kernel of n on T², #G_n = n² for n ≥ 1 in (b), the point [(1/n, 0)] of order n in (c) |
| 2.7 | ArithmeticDynamics §5.36 | yes, main | yes | the convention (a, q)·(b, r) with a(i)·b(q⁻¹i) |
| 2.7 | ArithmeticDynamics §5.36c | yes, main | yes | the isomorphism (σ, (a_x)) ↦ ((a_(σ⁻¹y))_y, σ) for the product (στ, (a_(τx)·b_x)) |
| 2.7 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and the quotation ★ with named parameters, in (e) |
| 2.7 | HyperfiniteLengthCategories 3.6 | yes, board design | yes | internal maps and products, internal finiteness, the internal cardinality, [n] |
| 2.7 | HyperfiniteLengthCategories 3.8 | yes, board design | yes | testable types in (b), closure under ×ᵢ in (c) |
| 2.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | the relations ≼_g, ≺_g with s_g = max(2, abs g), and their laws |
| 2.7 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | scales, v, moderate and tiny in (b)–(d), testability by cardinality for internally finite types in (e) |
| 2.7 | HyperfiniteLengthCategoriesPartII 5.14 | yes, board design | yes | the comparisons (C1)–(C5) in (a)–(e), internal permutations in (f); its Checks have Cloud_0 above the horizon |
| 3.8 | EllipticCurveEnvironments §4.12 | yes, open head | yes | ℓ ≥ 11, 𝔅 with p ≤ C, C ≥ 100 |
| 3.8 | EllipticCurveEnvironments §4.13 | yes, open head | yes | unramified in the collection's sense in (a), [S : ℚ] dividing C·ℓ^(kC) in (b), jobs with k ≥ C and a torsion point of order d⁸ in (c), i and total complexity in (d) |
| 3.8 | RestrictionSpacesOfStations §1.4 | yes, open head | yes | kits, scaleCost = 2 + log n_K + R_K, Calibrates over Galois number fields |
| 3.8 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | internal station fields, kits, kitCost, dg ≥ 1, rd ≥ 0, Ram, Arch; log p ≤ num(p) in (b) |
| 3.8 | RestrictionSpacesOfStationsPartIII §0.14 | yes, open head | yes | the inertia criterion (a)(iii) for K Galois over ℚ, Unram(K, p) being p ∤ disc K |
| 3.8 | LocalDifferentsThroughEmbeddings 3.8 | yes, board design | yes | the class of nine statements in (b), (I) the second and (R) the eighth; (g) proves the class |
| 3.8 | ExplicitNumberFields §0.7 | yes, main | yes | Serre's bound in root-discriminant form; at K = ℚ: log ρ_E ≤ (1 − 1/n)·Σ log p + log n |
| 3.8 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and the quotation ★ with named parameters, in (e) |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | the relations ≼_g, ≺_g with s_g = max(2, abs g), and their laws |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | scales, v, moderate and tiny in (b)–(d), testability by cardinality for internally finite types in (e) |
| 3.8 | HyperfiniteLengthCategoriesPartII 5.14 | yes, board design | yes | the comparisons (C1)–(C5) in (a)–(e), internal permutations in (f); its Checks have Cloud_0 above the horizon |
| 3.9 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | internal station fields, kits, kitCost, dg ≥ 1, rd ≥ 0, Ram, Arch; log p ≤ num(p) in (b) |
| 3.9 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | stamps with b ≤ 2a, slots, ℓ = hlog(b/a), Good_g |
| 3.9 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | ambient data in (b), settings with the nine conditions in (c), fits and station parameters in (d) |
| 3.9 | EllipticCurveEnvironments §4.12 | yes, open head | yes | ℓ ≥ 11, 𝔅 with p ≤ C, C ≥ 100 |
| 3.9 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and the quotation ★ with named parameters, in (e) |
| 3.9 | HyperfiniteLengthCategories 3.6 | yes, board design | yes | internal maps and products, internal finiteness, the internal cardinality, [n] |
| 3.9 | HyperfiniteLengthCategories 3.7 | yes, board design | yes | hyper arithmetic in (a)–(c), index data in (d) |
| 3.9 | HyperfiniteLengthCategories 3.8 | yes, board design | yes | testable types in (b), closure under ×ᵢ in (c) |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | the relations ≼_g, ≺_g with s_g = max(2, abs g), and their laws |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | scales, v, moderate and tiny in (b)–(d), testability by cardinality for internally finite types in (e) |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | light sets in (a) |
| 3.9 | HyperfiniteLengthCategoriesPartII 5.14 | yes, board design | yes | the comparisons (C1)–(C5) in (a)–(e), internal permutations in (f); its Checks have Cloud_0 above the horizon |
| 3.10 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | ambient data in (b), settings with the nine conditions in (c), fits and station parameters in (d) |
| 3.10 | EllipticCurveEnvironments §4.13 | yes, open head | yes | unramified in the collection's sense in (a), [S : ℚ] dividing C·ℓ^(kC) in (b), jobs with k ≥ C and a torsion point of order d⁸ in (c), i and total complexity in (d) |
| 3.10 | RankAndOrderOfVanishing §4.1 | yes, open head | yes | P(σ), and RiemannHypothesis ⇒ P(1/2) in (b) |
| 3.10 | HyperfiniteLengthCategories 3.7 | yes, board design | yes | hyper arithmetic in (a)–(c), index data in (d) |
| 3.10 | HyperfiniteLengthCategories 3.8 | yes, board design | yes | testable types in (b), closure under ×ᵢ in (c) |
| 3.10 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | the relations ≼_g, ≺_g with s_g = max(2, abs g), and their laws |
| 3.10 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | scales, v, moderate and tiny in (b)–(d), testability by cardinality for internally finite types in (e) |
| 3.10 | HyperfiniteLengthCategoriesPartII 5.14 | yes, board design | yes | the comparisons (C1)–(C5) in (a)–(e), internal permutations in (f); its Checks have Cloud_0 above the horizon |
| 3.11 | RestrictionToSynchronizedIntervals 4.12 | yes, open head | yes | pocket scales in (a), anchorages and stations with box stock below G in (c) |
| 3.11 | RestrictionSpacesOfStationsPartII §1.4 | yes, open head | yes | motors, chassis, liners, sheets |
| 3.11 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | printings, plates, resY, fly, Flies |
| 3.11 | RestrictionSpacesOfStationsPartII §3.13 | yes, open head | yes | PricePage |
| 3.11 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | Pages, trials, factories (unit = 1, val(rate) ≺_v(h) 1, PricePage) in (a) |
| 3.11 | RestrictionSpacesOfStationsPartIII §2.7 | yes, open head | yes | grid actions in (c) |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | the relations ≼_g, ≺_g with s_g = max(2, abs g), and their laws |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | scales, v, moderate and tiny in (b)–(d), testability by cardinality for internally finite types in (e) |
| 3.11 | HyperfiniteLengthCategoriesPartII 5.14 | yes, board design | yes | the comparisons (C1)–(C5) in (a)–(e), internal permutations in (f); its Checks have Cloud_0 above the horizon |
| 4.12 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | live slots |
| 4.12 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | local families at an internal prime in (a) |
| 4.12 | RestrictionSpacesOfStationsPartII §1.6 | yes, open head | yes | the mode canon = (0, 0) |
| 4.12 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | printings, plates, resY, fly, Flies |
| 4.12 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | Rooted in (b), spans and amounts in (d), rebased sheets with the ambient data and fits of z in (e) |
| 4.12 | RestrictionSpacesOfStationsPartIII §2.13 | yes, open head | yes | rolling families and trial(Φ, b) in (a) |
| 4.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | composites in (a), rank f = dim range f in (b) |
| 4.12 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, board design | yes | the product map Πf in (c); its Checks have the empty product equal to 0 |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | the residue field R_G |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.7 | yes, board design | yes | small types in (d) |
| 4.12 | HyperfiniteLengthCategories 4.9 | yes, board design | yes | spaces, plots and legal elements |
| 4.12 | HyperfiniteLengthCategories 4.11 | yes, board design | yes | closure rules of legality |
| 4.13 | InterpolationAtRetainedPlacesPartII §1.1 | yes, open head | yes | U, R, H, floorG, ceilG in (a), StageLimits and soundstages in (b), params and finish in (c) |
| 4.13 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | ambient data in (b), settings with the nine conditions in (c), fits and station parameters in (d) |
| 4.13 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | the relations ≼_g, ≺_g with s_g = max(2, abs g), and their laws |
| 4.13 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | light sets in (a) |
| 4.13 | HyperfiniteLengthCategoriesPartII 5.14 | yes, board design | yes | the comparisons (C1)–(C5) in (a)–(e), internal permutations in (f); its Checks have Cloud_0 above the horizon |
| 4.14 | RestrictionToSynchronizedIntervals 5.15 | yes, open head | yes | scopes h < L ≤ G, drop(L), kit parts and out in (a), renders in (c) |
| 4.14 | RestrictionToSynchronizedIntervals 6.18 | yes, open head | yes | albums of a station for a concert |
| 4.14 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | Pages, trials, factories (unit = 1, val(rate) ≺_v(h) 1, PricePage) in (a) |
| 4.14 | RestrictionSpacesOfStationsPartII §4.18 | yes, open head | yes | Gauges |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | Rooted in (b), spans and amounts in (d), rebased sheets with the ambient data and fits of z in (e) |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.13 | yes, open head | yes | rolling families and trial(Φ, b) in (a) |
| 4.14 | ExtractionOfGaussianFlags §2.9 | yes, open head | yes | concerts in (b) |
| 4.14 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer and the quotation ★ with named parameters, in (e) |
| 4.14 | HyperfiniteLengthCategories 3.8 | yes, board design | yes | testable types in (b), closure under ×ᵢ in (c) |
| 4.14 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | scales, v, moderate and tiny in (b)–(d), testability by cardinality for internally finite types in (e) |

**Supplier statements read in prose.** VerticalFluxReductionPartII §1.3 ("Answers to a template; the flux theorem", open head), VerticalFluxReductionPartIII §4.18 (board design), ExtractionOfGaussianFlags §§2.9(e) and 3.14 (open head), InterpolationAtRetainedPlacesPartIII §3.11 and InterpolationAtRetainedPlacesPartV §5.27 (open heads), RestrictionToSynchronizedIntervals §6.17 (open head), EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1 (main), LocalDifferentsThroughEmbeddings §3.7(a) (board design): each heading exists under the id cited. The consumers' own lists agree with this roadmap's: EllipticCurveEnvironments, InterpolationAtRetainedPlacesPartII, PartIII and PartV, VerticalFluxReductionPartII and RestrictionToSynchronizedIntervals each name RestrictionToSynchronizedIntervalsPartII with the sections it cites.

**Sources.** Serre1981: §1.4, Proposition 6, is on the page headed 130 (Serre1981 line 260 for the head, line 273 for the statement), and its Galois case is log d_E ≤ (n − 1)·Σ log p + n·log n over the p dividing d_E, as the route of 3.8(c′)–(e′) uses it. OAI26BSD: §3.3.1 (p. 31), Theorem 3.26 (p. 46), Proposition 3.43 (p. 63), §3.7 (p. 86), Definitions 3.63 and 3.64 (p. 87), Theorems 3.65 (p. 88), 3.75 (p. 96), 3.80 (p. 102) and 3.82 (p. 107) are at these printed pages, and items 1, 2, 3, 4 and 7 of the Relation to the manuscript say what the text at these places says (the range (3.9), G = e_.2, the single system, P₀, s₀, F₀, N₀). OAI26lib: in RC/Place/API.lean the class PlaceAPI has nine fields, unram_iff the second and rdLog_le the eighth, and adelicCost is 100·(1 + log[K : ℚ])² + rdLog; in RC/Archive/Field.lean, field, field_complex, field_i, deg_est, field_deg, job_unram, Staff, field_rd, field_ram and staffed are stated as 3.8 restates them, the last four under the instance PlaceAPI (and Calibrates for staffed); in RC/Archive/Foundation.lean, Filing has the fields of 3.10(a) and lanes_card is the bound of 3.10(c); in RC/Marker/Panels.lean, panels is over any ring and Payload and mat over ℤ, with the law of 2.6(b). None of these four files contains `sorry`, an axiom or `native_decide`.

**Ownership.** Searched by object on main and at the open heads: no roadmap states the sound scan, fluency, filings, docks, the camp or the payload groups. The words "filing", "dock" and "payload" occur in SimultaneousFeasibilityOfPricesPartII, TwistedBundlesAndHermitianPencilsPartIII, NoPatchRuleByDiagonalizationPartV and PressureLawsAndTaggedPacketsPartXII for unrelated objects. The design of RestrictionToSynchronizedIntervalsPartVII states rays, fluency and the sound scan in a section that says it belongs in this roadmap's Layer 4; this roadmap is earlier in the merge order and is the owner. No declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap. The package makes no supplier addition, and the pull request changes nothing outside the package's folder.

**Policy.** No pull-request number, process narrative, machine path, `lemma`, `set_option`, `line N` locator or supplier gap in the README, the Lean file or the manifest; every section has a line of needs and a Locator line; the layers (internal residues and cell types; block triangular groups and moves; the station field, camp, filings and docks; the scan, the stage and the statement) are worked back from 4.14(b) and from the lanes of a filing, and no layer is named after a part of a source.

**Dependency check.**

```text
depcheck: 173 roadmaps, 1015 edges, 0 problem(s)
```

**Section check.**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RankAndOrderOfVanishing (#7620 at 12317da); RestrictionSpacesOfStationsPartII (#9230 at c369113); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); ExtractionOfGaussianFlags (#9330 at 33b19a5)
sections: 0 finding(s) against 2aad708ff872 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**The filed text**, section by section (board issue 42328). Scope, Deep terms, the meaning of the statuses, Notation and conventions, §§1–15 and "Why it matters": 20 sections. Each statement is carried with its hypotheses, constants and order of quantifiers (the 15 radio and rack sizes, the indices of every Q_i, Slack_i and Cloud_i, the bound Cloud_640000000, K0 ≥ 10^12, ∃k ∀z ∀p ∃d were compared number by number), and each status as filed ((c)–(e) of §8 "T1 given PlaceAPI", §§12 and 14 definitions). Three places where the README differs, none a departure:

- the testability convention is `corrected: F02` (the filed "a type is testable iff its internal cardinality is ≼_H 1" admits ℕˢ, whose internal cardinality is the junk value 0); I checked the correction against HyperfiniteLengthCategories §3.8(b), which asks internal finiteness;
- the class PlaceAPI, filed as "RSS-III Scope and §2", is cited at LocalDifferentsThroughEmbeddings §3.8(b), whose filed text (board issue 42586) makes "the class of place data" its own headline and which states the nine statements; RestrictionSpacesOfStationsPartIII, at its open head, names the class (its Conventions and 1.2(c)) without stating it, and its §0.14, cited here for (I), holds what its §2 was filed with. This is the citation of the owner, not a second roadmap covering similar ground. (The package report's sentence that RestrictionSpacesOfStationsPartIII "names" LocalDifferentsThroughEmbeddings as the owner is not borne out by that roadmap's text, which does not mention it; the citation is right on the grounds above.)
- job(E) in 1.3(c) names its auxiliary torsion point, because a job of EllipticCurveEnvironments §4.13(c) carries one as a datum, where the filed text, like the library, leaves it to a choice.

The route citation of §12 is C04. The end goal of "Why it matters" is the first two sentences of the Summary, in the README's own words.

Filed text: 20 sections compared; departures: none

## Beyond the filed text

2.6(c) with its Lean statement; 3.8(g)–(i) and 3.8(c′)–(e′), with Serre1981 and Mathlib `NumberField.not_dvd_discr_iff_isUnramifiedIn` for the discharge; the 44 Checks and 4 witnesses; the comparisons with `TauCeti.GL2Mirabolic.affineGroupMulEquiv` and with EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1; the citations of LocalDifferentsThroughEmbeddings §§3.7–3.8; the supplier contracts and the consumers. Each was checked above and is true and sourced.

## Not verifiable

- The 34 files of OAI26lib that I did not open: that each restated theorem has a closed term there, and that none of them contains `sorry`, an axiom or `native_decide` (Conventions, line 45), is verified for the four files named above only. The names placeAPI, unram_iff_inertia and PadTrace.rd_bound of RC/Place/Complete.lean (3.8, Locators) were not opened.
- What RestrictionToSynchronizedIntervalsPartVIII proves (the arrangement from five hypotheses, soundness of the rolling): that roadmap has a filed text on the board and no design or README yet, so there is no section to open; the README cites it by name only, as the filed text does by its §§19–21.
- That `Suggested.lean` elaborates: I ran no Lean. The elaborated signatures supplied with the package agree with the file, binder by binder.
- Ownership against board packages that are under review on other branches: the index of such packages lists none.

## Source issues

- none

## For the human reviewers

- **Licence.** Both OpenAI sources are recorded as read from the authors' repository under Apache-2.0 (`sources.toml`, `version_note`); the filed text says the licence's copyright placeholder is not filled in and the Lean files carry no copyright line.
- **Licence.** `Payload` in `Suggested.lean` shares its name and the type names I, K, R with the structure Payload of OAI26lib RC/Marker/Panels.lean; the statements differ (a Mathlib semidirect product over any ring here, a structure over ℤ there).
- **Not tested.** OAI26lib, the source with the largest share of locators, has no table of contents; the arrangement was compared with its folder tree as the Locator lines give it (Layer 1 draws on nine folders, Archive is split between Layers 2 and 3).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "935f3633ba1a2a054020f01b66382d4964f86a8c", "job": "RT-RestrictionToSynchronizedIntervalsPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->

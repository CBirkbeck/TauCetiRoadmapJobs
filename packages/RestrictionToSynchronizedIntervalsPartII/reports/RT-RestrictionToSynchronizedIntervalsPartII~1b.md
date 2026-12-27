<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47588#issuecomment-8115374762 -->
Red team round 1 pass b (claude) of 935f363

Verdict: needs_changes

**Source independence:** 10 passages compared with 3 sources, none copied (the longest shared run is the list of the named conclusions of Theorem 3.82 in item 4 of the Relation to the manuscript, which names them in the manuscript's terms); largest share OAI26lib, which every one of the 14 Locators lines cites; contents compared with OAI26lib's folders: independent (Layer 1 draws on seven folders, Layer 3 on three, and the order is forced by the lines 1.3 → 1.4 → 1.5 → 2.7 → 3.9 → 3.10 → 3.11 → 4.14); OAI26BSD enters the comparison section only, and its §3.7 maps to no layer.

**Research link:** The roadmap states the arrangement that the OpenAI 2026 manuscript on the Birch and Swinnerton-Dyer conjecture formalises in place of its Theorem 3.82, with the discriminant bound of Serre (1981) for the station field; README Summary and Relation to the manuscript, OAI26BSD Theorems 3.80 and 3.82, Serre1981 Proposition 6.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the headline targets, carried by the unrefereed OpenAI collection (openai/math, Lean files read at one file). Field: number theory, passes. Personal mathematics: the sources' author is OpenAI, no match with the pull request's author. Fit: Serre, Publ. Math. IHÉS 54 (1981), verified from its text; 2.6(c) is stated against Mathlib.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The Summary says that the root discriminant of the internal station field is moderate at QS_200; it is the logarithm of the root discriminant that is, and the root discriminant itself is not

   A reader who takes the headline bullet "Station fields" of the Summary (line 9: "the internal station field has log-degree ≼ J^8 and root discriminant moderate at QS_200") as the statement of 3.8 gets a false statement, and a consumer who quotes the Summary quotes it. What 3.8(b), (d), (h) and (d′) state and prove is that rd(field E) is moderate at QS_200, where rd is the transfer of R_K = log|disc K|/[K : ℚ] (RestrictionSpacesOfStations §1.5: "rd = ★R_K"; RestrictionSpacesOfStationsPartIII §0.14(b): R_K is the logarithm of the root discriminant).

   The root discriminant itself is not moderate there. A field adequate for k contains every root of unity of order d^(256+ℓ), d = ℓ^k (EllipticCurveEnvironments §4.13(b)), so S_k contains ℚ(ζ_(ℓ^m)) with m = k·(256 + ℓ). The root discriminant does not decrease in an extension (|d_L| ≥ |d_K|^[L:K]), and that of ℚ(ζ_(ℓ^m)) is ℓ^(m − 1/(ℓ−1)): its discriminant is ±ℓ^(ℓ^(m−1)·(m(ℓ−1) − 1)) in degree ℓ^(m−1)(ℓ − 1). Hence R_(S_k) ≥ (m − 1)·log ℓ ≥ k. At the internal job, k = J^8, so rd ≥ J^8 and exp(rd) ≥ exp(J^8) = expJ(7), which exceeds every standard power of Q_200 (1.2(b): 1 ≺_(Q_i) expU(j) and 1 ≺_(expU(i)) expJ(j)). So exp(rd) is not ≼_(v(QS_200)) 1, while rd ≤ (★log C + ★C·primeLog)·J^8 + ★Σ_(p∈𝔅) log p is, as 3.8(h) says. Two-term control of the convention: for ℚ(i), the root discriminant is 2 and R_K = log 2 ≈ 0.693, the value the Checks of 3.8 use.

   The smallest repair is in that one sentence: "and logarithmic root discriminant rd moderate at QS_200" (the word the README already uses in item 3 of the Relation to the manuscript). The instance above then reads rd ≼ J^8 = Q_200^8, which is moderate at QS_200. Nothing in 3.8 changes.

**Summary.** One finding (P2): a sentence of the Summary states the bound on the station field for the root discriminant, where the roadmap proves it, and it is only true, for the logarithm of the root discriminant. Two small corrections and three format notes, none blocking. Everything else I computed or opened held: the four declarations of `packages/RestrictionToSynchronizedIntervalsPartII/Suggested.lean`, the fourteen sections of the README with their Checks, every cross-roadmap citation of a `*Needs:*` line, the library declarations at the pins, and the printed locators of the manuscript and of Serre's article. The package changes nothing outside its folder and makes no supplier addition (`additions.json` is empty; no `gap:` token and no "must provide" line anywhere).

## C01 — The list of what is taken from HyperfiniteLengthCategoriesPartII omits §2.6, which the `*Needs:*` line of 4.12 cites

4.12(a) puts fluency in R_G, the residue field at the scale G, and its `*Needs:*` line (line 437) and the Dependencies of Layer 4 (line 488) cite HyperfiniteLengthCategoriesPartII 2.6 for it; that section exists and defines R_G with the residue map. Under `## Exact supplier contracts` the entry for that roadmap (line 535) lists §1.1, §1.2, §2.7, §4.12 and §5.14 only, so the list that is meant to say what the roadmap uses from each supplier is short by one section. Add "§2.6 (the residue field R_G at a scale and the residue map)" to that entry.

## C02 — The Check of 1.1 writes [H] for a type whose index must be a hypernatural, while the Conventions fix H in ℝˢ

In the second Check of 1.1 (line 78) the types "[0], [1] and [H]" are said to be internally finite with cardinalities 0, 1 and H. The Conventions define [n] = ★(Fin n) and say "H is the horizon in ℝˢ" (line 33), so [H] is not defined as written; the hypernatural is horizonN (HyperfiniteLengthCategories §3.8(a); HyperfiniteLengthCategoriesPartII §2.7, Checks, writes "[horizonN] is testable"). The statement meant is true: |[horizonN]|ₕ = horizonN ≤ H¹. Write [horizonN], or say once that H also denotes its hypernatural.

## N01 — "restated from the filed text" (Conventions, "Sources and statuses", line 45) names a document a reader of the roadmap repository does not have; "restated from the collection's library" says the same without it.

## N02 — Three `*Needs:*` lines omit a section their statement names directly, against the Conventions' own rule that each line names every section used: 3.11 uses the camp's scale G of 3.9(a) in clause (c); 4.12 uses slots, internal primes and the menu of the parameters (RestrictionSpacesOfStations §§1.5, 1.6 and 1.7); and the statement of 3.9(a), not only its Check, identifies the camp's constants with those of InterpolationAtRetainedPlacesPartII §1.1. Each omitted section is already reached through a listed one (3.10; RestrictionSpacesOfStationsPartII §1.1), so no order changes.

## N03 — The first clause of PlaceAPI is described inside the statement of 3.8 with a citation of LocalDifferentsThroughEmbeddings §3.7(a), while the Dependencies say that only the Checks of 3.8 use §3.7; "its Checks and the description of the class" would match the text.

## Verified sound

Counts: 4 declarations read (all of `Suggested.lean`, 110 lines); 14 numbered sections and the Relation to the manuscript read (all 593 lines of the README); 12 source locators verified; 44 Checks and 4 witnesses read, every numerical one recomputed; 108 supplier citations checked (table below); 32 library declarations opened at the pins.

**Declarations of `Suggested.lean`** (no `variable` block, every binder explicit; elaborated types compared with README 2.6):

| declaration | context | compared with | computed | result |
| --- | --- | --- | --- | --- |
| `payloadAction` (def, real body) | `(I K R : Type*) [Ring R] [Fintype I] [DecidableEq I]` | 2.6(c), action by left multiplication | g ↦ (δ ↦ g·δ); inverse δ ↦ g⁻¹·δ; map_mul by associativity | agrees |
| `Payload` (abbrev) | same | 2.6(b)–(c) | `Multiplicative (Matrix I K R) ⋊ GL I R`; Mathlib law (n, g)(n′, g′) = (n·φ_g n′, gg′) gives delta_s + bend_s·delta_t | agrees with the stated law |
| `payloadMat` (def, real body) | adds `[Fintype K] [DecidableEq K]` | mat(s) = [bend, delta; 0, 1] | [b, δ; 0, 1]·[b⁻¹, −b⁻¹δ; 0, 1] = [1, −δ + δ; 0, 1] = 1, and the other order | agrees |
| `payloadMat_mul_injective_range` (theorem, `sorry`) | same | 2.6(c) | product: [b_s, δ_s; 0, 1][b_t, δ_t; 0, 1] = [b_s b_t, b_s δ_t + δ_s; 0, 1]; range: M = [A, B; 0, 1] with inverse [A′, B′; C′, D′] gives C′ = 0, D′ = 1, AA′ = 1 and A′A = 1 over any ring; I empty: both sides {1}; K empty: range is all of GL(I, R); zero ring: one element on each side | true as typed, at the README's generality (any ring) |

One-tactic probe: the theorem needs block multiplication, `fromBlocks_inj` and the argument on the inverse; it is not a library lemma, and Tau Ceti's `TauCeti.GL2Mirabolic.affineGroupMulEquiv` (over `[Ring R]`, in `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Mirabolic.lean`) is the 1 + 1 case only. No padding, no `set_option`, no `lemma`, no sorry'd data. Headlines: the three bullets of the Summary; the only one statable at the pins is stated; the module docstring names the others (3.8, 2.7(c)–(d), 3.10(c), 4.13) and 4.14(b) with the carriers each lacks, and those carriers are indeed absent from both pinned libraries. The statements (I) and (R) are statable at the pins but belong to RestrictionSpacesOfStationsPartIII §0.14 and ExplicitNumberFields §0.7, which the README cites.

**The adversarial pass** (values on each side):

| statement | instances | values | result |
| --- | --- | --- | --- |
| 1.1 counts | n = std 2; n = 0 | |G_2|ₕ = 4; G_0 = T² (kernel of multiplication by 0, EllipticCurveEnvironments §1.1(b)), cardinality 0 = 0², not internally finite | holds; n ≠ 0 needed as stated |
| 1.1 determinant | rows (1, 2), (3, 4) | 1·4 − 2·3 = −2 | holds |
| 1.2(a) second clause | (x, y) = (0, 1); (1/2, infinite) | 2ⁿ ≤ e fails; exp(1/2) ≈ 1.6487 < 2 so the cap is 2 | 1 ≺ y needed, as stated |
| 1.2(b)–(d) | exponents | U^6144 ≺ Q_200 ≤ J⁴; J^(10^6+1) ≺ Q_201 ≺ L₀; n·U^1025 ≺ L₀ | hold from §5.14(b)–(d) |
| 1.3(c) window | expJ(6), expJ(7), expJ(8) | logs J^7 ≺ J^8·primeLog ≺ J^9; ratio at expJ(7) is primeLog, finite | holds; sharp |
| 1.3(d) deck | ℓ = 11, k = 24, width 1; 2 and 3 levels | 24 ≤ 24: cut(1)·side(1) = 11^12·11^12; 36 > 24: stride 0 | holds; no natural subtraction below 0 |
| 1.3(e) radius | d = 1, 2, 3 | 2^14 = 16384; 128·2048·10 = 2621440 ≤ 2^22; clog 2 3 = 2 | holds |
| 1.3(e) exponent | b ≤ m | (9m + 2)·2m² + 8m ≤ 20m³ + 8m ≤ m⁴ for m ≥ 21 | holds |
| 1.4 block action | (S, P, B) = (Fin 2, Fin 9, 3); (#S)^B > #P; B = 0; S empty | copies 1, four transpositions and a fixed point; copies 0; onBlock trivial; 0/0 = 0 | holds |
| 1.4(c) pack | cell (ρ, ω) | observe(pack(ρ, ω)) = hear(adv ρ)(hear(adv ρ)⁻¹ω) = ω | holds |
| 1.5(a) | A empty, |B| = 3; B empty; both empty | 0 against log 3; 0 = |A|·0; log 1 = 0 = 0·0 | nonemptiness needed for products only, as stated |
| 1.5(b) | each line | (2m + echoes)·J^8·log ℓ, Bits, Letters, 48·W^8·log ℓ each ≺ Q_891; Reel: Slack_690000000·(wordLength + 1)·log 2 ≺ Slack_689000000 | hold from (C1), (C2) |
| 1.5(c) | Slack_0 | Cloud_0 = exp(Q_K) > exp(L₀) + 1 ≥ H | Slack_1 needed, as stated |
| 2.6 law | s = (−1, 3), t = (1, 5) | s·t = (−1, −2) = product of matrices; variant law gives (−1, 8) | holds; excludes the variant |
| 2.6 inverse | [2, 1; 0, 3] over ℚ | [1/2, −1/6; 0, 1/3] | holds |
| 2.6(c) image | [2, 0; 0, 1] over ℤ; [1, 0; 1, 1] | not a unit; unit with lower left block 1 | both conditions needed, as stated |
| 2.7(b) tug | s = (1, 1), t = (−1, 0) | tug(t)tug(s)(x, y) = (−x, x + y) = (x, y)·mat(st); other order (−x, −x + y) | tug(st) = tug(t)∘tug(s) |
| 2.7(b) laws | shift, observe, conjugation | recomputed from modulate∘tug and tug(s⁻¹)∘tug(s) = id | hold |
| 2.7(c) coordinates | T = {0, 1}, π the transposition, c = (x, y) | (π, c)² = (id, (yx, xy)); `mul_left`: a(0)·a(π⁻¹0) = y·x with a = c∘π⁻¹ | agrees with `TauCeti.PermutationWreathProduct.mul_left` and `inv_left` |
| 2.7(d) action | (b, x) | `imprimitiveToPerm_apply`: (π b, a(π b)·x) = (π b, c(b)·x) | agrees; shift law recomputed |
| 3.8 (R) | ℚ(i), ℚ(ζ₈), ℚ(√−7), ℚ | 0.693 ≤ 1.040 ≤ 1.386; 1.386 ≤ 1.906 ≤ 2.079; s = ∅ gives 0.973 ≤ 0.693, false; 0 ≤ 0 | holds; s must contain the ramified primes |
| 3.8 Check, ℚ(i) | divisor 300 at σ, σ̄; N = 10^131 | cost ≈ 287.37; e^300 ≈ 1.94·10^130, N/e^300 ≈ 5.15 > 2 | Check correct |
| 3.8 Check, ℚ | 30 primes ≤ 113 | degree 100.3 − 0.3 = 100; Σ log p ≈ 107.07 > 100.3; 1/2 < e^(−0.01) ≈ 0.990 < 1 | Check correct |
| 3.8(a) | job of depth k; k = C | [S_k : ℚ] divides C·ℓ^(kC); log C + C²·log ℓ | holds |
| 3.8 headline in the Summary | ℚ(ζ_(ℓ^m)) ⊆ S_k | exp(rd) ≥ exp(J^8) | **R01** |
| 3.9(a) settings | each clause of RestrictionSpacesOfStations §1.7(c) | Slack_6·10^8 ≤ Q_K = Ej_0 ≤ Ej_54; Q_(7·10^8) ≥ Q_(K+1); T⁴·Ej_54ⁿ ≤ Q_(10^9) | hold |
| 3.9(b) | high slot; (1, 1, 1) | 1/t = Q_(10^7)^(1/2), not ≤ Q_iⁿ for i < 10^7; l = 1 > 1/2 gives the default | holds |
| 3.9(d) | Addr | x ≤ y⌈x/y⌉ ≤ x + y; Slack_649999998 ≤ Slack_649999997·log 2 | holds |
| 3.10(c) | lanes | 2·Slack_680000000 + Slack_649999988 ≤ Slack_640000000 | holds |
| 3.11(c) | G; of(L₀) | 1 ≺_(Slack_6·10^8) L₀ ≤ log H; log H ≤ L₀ + 1 | holds; Check correct |
| 4.12 | I empty; two rays | 0 ≤ 0; ranks 1 and 2 against sums 2 and 2 | Checks correct |
| 4.13 | fields of StageLimits | each of the ten clauses of InterpolationAtRetainedPlacesPartII §1.1(b) matched; finish = params(SlackS_(6·10^8), EjS_54, false) | holds by definition |
| 4.14(b) | quantifiers | ∃k ∀z ∀p ∃d, K0 = ★k, as in InterpolationAtRetainedPlacesPartIII §3.11(f) for its constant | as filed |

**Supplier citations** (every item of every `*Needs:*` line; "HLC" abbreviates HyperfiniteLengthCategories in this table only, the README writing the names in full). The six roadmaps of the HLC family cited here, LocalDifferentsThroughEmbeddings and VerticalFluxReductionPartIII are read in their accepted designs on the board, the others at the heads of their open pull requests or on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 2.4 | yes | yes | internal types |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer; (e) the quotation |
| 1.1 | HyperfiniteLengthCategories 3.6 | yes | yes | finiteness, internal maps and products |
| 1.1 | HyperfiniteLengthCategories 3.7 | yes | yes | (d) index data and internal vectors |
| 1.1 | EllipticCurveEnvironments §1.1 | yes | yes | (b): G_n the kernel of n, #G_n = n² for n ≥ 1 |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | ≼_g, ≺_g with s_g |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | horizon, scales, moderate, tiny |
| 1.2 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | (a)–(e) give (C1)–(C5) word for word |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes | yes | |
| 1.2 | HyperfiniteLengthCategories 3.7 | yes | yes | (c) exp, log, floor, ceiling, √ |
| 1.3 | EllipticCurveEnvironments §1.1 | yes | yes | (c): [(1/n, 0)] of order n |
| 1.3 | EllipticCurveEnvironments §4.12 | yes | yes | ℓ ≥ 11, 𝔅 finite, p ≤ C |
| 1.3 | EllipticCurveEnvironments §4.13 | yes | yes | (c): environments, jobs with k ≥ C and a point of order d⁸ |
| 1.3 | HyperfiniteLengthCategories 2.5 | yes | yes | |
| 1.3 | HyperfiniteLengthCategories 3.6 | yes | yes | |
| 1.3 | HyperfiniteLengthCategories 3.7 | yes | yes | |
| 1.3 | HyperfiniteLengthCategories 3.8 | yes | yes | (b) testable: internally finite and |A|ₕ ≤ Hⁿ |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | (e) testability by cardinality |
| 1.3 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | (b), (c): Qbits, Q_i below the horizon |
| 1.4 | EllipticCurveEnvironments §1.1 | yes | yes | |
| 1.4 | HyperfiniteLengthCategories 2.5 | yes | yes | |
| 1.4 | HyperfiniteLengthCategories 3.6 | yes | yes | |
| 1.4 | HyperfiniteLengthCategories 3.7 | yes | yes | |
| 1.4 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | (f) internal permutations |
| 1.4 | HyperfiniteLengthCategoriesPartVI 4.13 | yes | yes | (e): packets on U, lanes [n] → packets × bits, relay |
| 1.5 | HyperfiniteLengthCategories 3.6 | yes | yes | |
| 1.5 | HyperfiniteLengthCategories 3.7 | yes | yes | |
| 1.5 | HyperfiniteLengthCategories 3.8 | yes | yes | |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | |
| 1.5 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | (d) and its Check on Cloud_0 |
| 2.7 | EllipticCurveEnvironments §1.1 | yes | yes | |
| 2.7 | ArithmeticDynamics §5.36 | yes | yes | the law (a, q)(b, r) with a(i)·b(q⁻¹i) |
| 2.7 | ArithmeticDynamics §5.36c | yes | yes | the isomorphism (σ, (a_x)) ↦ ((a_(σ⁻¹y))_y, σ) |
| 2.7 | HyperfiniteLengthCategories 2.5 | yes | yes | |
| 2.7 | HyperfiniteLengthCategories 3.6 | yes | yes | |
| 2.7 | HyperfiniteLengthCategories 3.8 | yes | yes | |
| 2.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | |
| 2.7 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | |
| 2.7 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | |
| 3.8 | EllipticCurveEnvironments §4.12 | yes | yes | |
| 3.8 | EllipticCurveEnvironments §4.13 | yes | yes | (a)–(b) adequacy, (d) total complexity and i |
| 3.8 | RestrictionSpacesOfStations §1.4 | yes | yes | kits; Calibrates with scaleCost = 2 + log n_K + R_K |
| 3.8 | RestrictionSpacesOfStations §1.5 | yes | yes | dg = ★n_K, rd = ★R_K, Ram, dg ≥ 1 |
| 3.8 | RestrictionSpacesOfStationsPartIII §0.14 | yes | yes | (a)(iii) is (I), status T1 |
| 3.8 | LocalDifferentsThroughEmbeddings 3.8 | yes | yes | (b): nine statements, (I) second, (R) eighth; (g) proves the class |
| 3.8 | ExplicitNumberFields §0.7 | yes | yes | root-discriminant form; at K = ℚ gives the bound used |
| 3.8 | HyperfiniteLengthCategories 2.5 | yes | yes | |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | (d) powers of moderate elements |
| 3.8 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | (c) v(QS_i) equivalent to Q_i |
| 3.9 | RestrictionSpacesOfStations §1.5 | yes | yes | (b) log p ≤ num(p) |
| 3.9 | RestrictionSpacesOfStations §1.6 | yes | yes | stamps with b ≤ 2a; Good_g |
| 3.9 | RestrictionSpacesOfStations §1.7 | yes | yes | (c) the settings, clause by clause |
| 3.9 | EllipticCurveEnvironments §4.12 | yes | yes | |
| 3.9 | HyperfiniteLengthCategories 2.5 | yes | yes | |
| 3.9 | HyperfiniteLengthCategories 3.6 | yes | yes | |
| 3.9 | HyperfiniteLengthCategories 3.7 | yes | yes | |
| 3.9 | HyperfiniteLengthCategories 3.8 | yes | yes | (c) closure under ×ᵢ |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | (a) light sets |
| 3.9 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | |
| 3.10 | RestrictionSpacesOfStations §1.7 | yes | yes | (b) ambient data, (d) fits |
| 3.10 | EllipticCurveEnvironments §4.13 | yes | yes | |
| 3.10 | RankAndOrderOfVanishing §4.1 | yes | yes | P(σ); (b): `RiemannHypothesis` implies P(1/2) |
| 3.10 | HyperfiniteLengthCategories 3.7 | yes | yes | |
| 3.10 | HyperfiniteLengthCategories 3.8 | yes | yes | |
| 3.10 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | |
| 3.10 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | |
| 3.10 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | |
| 3.11 | RestrictionToSynchronizedIntervals 4.12 | yes | yes | (a) pocket scales; (c) anchorages, stations, box stock below G |
| 3.11 | RestrictionSpacesOfStationsPartII §1.4 | yes | yes | motors, chassis, liners, sheets |
| 3.11 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | printings and plates |
| 3.11 | RestrictionSpacesOfStationsPartII §3.13 | yes | yes | (c) PricePage |
| 3.11 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | (a): a factory is a plain trial with unit 1, the rate bound and PricePage |
| 3.11 | RestrictionSpacesOfStationsPartIII §2.7 | yes | yes | grid actions |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | |
| 3.11 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | (c), (d): exp L ≤ H ≤ exp L + 1 |
| 4.12 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | live slots |
| 4.12 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | (a) local families at p |
| 4.12 | RestrictionSpacesOfStationsPartII §1.6 | yes | yes | the mode canon |
| 4.12 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | resY, fly, Flies |
| 4.12 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | (b) Rooted, (d) spans and amounts, (e) rebased sheets keep G |
| 4.12 | RestrictionSpacesOfStationsPartIII §2.13 | yes | yes | (a) rolling families, trial(Φ, b); (b) sound |
| 4.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | (b) rank f = dim range f |
| 4.12 | HyperfiniteLengthCategoriesPartIII 4.15 | yes | yes | (c) Πf; Check on the empty index |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | R_G; missing from the contracts list (C01) |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.7 | yes | yes | (d) small types |
| 4.12 | HyperfiniteLengthCategories 4.9 | yes | yes | legal elements |
| 4.12 | HyperfiniteLengthCategories 4.11 | yes | yes | closure rules |
| 4.13 | InterpolationAtRetainedPlacesPartII §1.1 | yes | yes | (a) constants, (b) StageLimits, (c) finish |
| 4.13 | RestrictionSpacesOfStations §1.7 | yes | yes | |
| 4.13 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | |
| 4.13 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | |
| 4.13 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | |
| 4.14 | RestrictionToSynchronizedIntervals 5.15 | yes | yes | (a) scopes h < L ≤ G, drop, kit parts, out; (c) renders of plates that are not plain |
| 4.14 | RestrictionToSynchronizedIntervals 6.18 | yes | yes | albums of a station for a concert |
| 4.14 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | |
| 4.14 | RestrictionSpacesOfStationsPartII §4.18 | yes | yes | (c) Gauges |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.13 | yes | yes | |
| 4.14 | ExtractionOfGaussianFlags §2.9 | yes | yes | (b) concerts |
| 4.14 | HyperfiniteLengthCategories 2.5 | yes | yes | |
| 4.14 | HyperfiniteLengthCategories 3.8 | yes | yes | |
| 4.14 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | |

Outside the `*Needs:*` lines I also opened the sections that the Scope names for the five hypotheses (VerticalFluxReductionPartII §1.3(b), VerticalFluxReductionPartIII §4.18, ExtractionOfGaussianFlags §§2.9(e) and 3.14(e), RestrictionToSynchronizedIntervals §6.17, InterpolationAtRetainedPlacesPartIII §3.11(f), InterpolationAtRetainedPlacesPartV §5.27) and the comparison EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1: each exists and says what the README says of it.

**Library declarations at the pins.** Mathlib: `Matrix.fromBlocks_multiply`, `Matrix.fromBlocks_one`, `Matrix.fromBlocks_inj`, `Matrix.fromBlocksZero₂₁Invertible` and `Matrix.invOf_fromBlocks_zero₂₁_eq` (in a `CommRing` section, as the README says), `SemidirectProduct`, `Equiv.Perm.viaEmbeddingHom`, `Equiv.Perm.viaEmbedding_apply`, `Function.Embedding.nonempty_of_card_le`, `Equiv.prodShear`, `Nat.card_prod`, `Nat.card_fun`, `Nat.clog`, `ZMod.card`, `dotProduct`, `Matrix.mulVec`, `Real.exp_log`, `Real.log_exp`, `Real.log_mul`, `Real.log_pow`, `Real.exp_le_exp`, `NumberField.not_dvd_discr_iff_isUnramifiedIn`, `NumberField.Embeddings.card`, `NumberField.IsTotallyComplex`, `PadicComplex`, `RiemannHypothesis`. Tau Ceti: `TauCeti.WreathProduct`, `TauCeti.PermutationWreathProduct.mul_left` ((a·b).left x = a.left x · b.left (a.right⁻¹ • x)), `inv_left`, `TauCeti.WreathProduct.imprimitiveToPerm`, `imprimitiveToPerm_apply`, `TauCeti.GL2Mirabolic.affineGroupMulEquiv`. All present with the statements the README gives.

**Ownership.** No other roadmap I can read (main, the open heads, the designs on the board) restates the library files this roadmap is located in. The design of RestrictionToSynchronizedIntervalsPartVII, later in the merge order, states rays and fluency in a section of its own that says it belongs in Layer 4 here; when it is packaged it cites 4.12. No declaration of `Suggested.lean` shares a fully qualified name with another roadmap's.

**Dependency check.** Output: `depcheck: 173 roadmaps, 1015 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line; this roadmap stands after InterpolationAtRetainedPlacesPartII, its last supplier.

**Section check.** Output: `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS and UNSECTIONED all clear), the citations of roadmaps not on main being read at the heads of the open pull requests that add them.

**Policy.** The pull request changes only this package's folder; no pull-request number, date or machine path in the README or the Lean file; every section has a locator and a `*Needs:*` line; `theorem` only.

**Sources.** OAI26BSD: §3.3.1 (p. 31), Theorem 3.26 (p. 46), Proposition 3.43 (p. 63), §3.7 (p. 86), Definitions 3.63 and 3.64 (p. 87), Theorem 3.65 (p. 88), Theorem 3.75 (p. 96), Theorem 3.80 (p. 102), Theorem 3.82 (p. 107): each found on the page whose running head carries that number (OAI26BSD lines 1448, 2218, 3077, 4246, 4263, 4283, 4317, 4740, 5046, 5269), and items 1, 3, 4 and 7 of the Relation to the manuscript agree with the text there (the inert bit of Definition 3.63; the hypotheses and conclusions of Theorem 3.82; G = e_.2 at line 5286). Serre1981: Proposition 5 in §1.3 on p. 129 and Proposition 6 in §1.4 on p. 130 (Serre1981 lines 248 and 273), the Galois case of Proposition 6 being log d_E ≤ (n − 1)·Σ log p + n·log n as the route of 3.8 reads it. OAI26lib: the one file held (RC/Archive/Foundation.lean) has Filing with the fields of 3.10(a), paramsAt, lanes, params, spect_card and lanes_card with the constants 680000000 and 640000000, and no sorry.

Source independence: 10 passages compared with 3 sources, none copied (the longest shared run is the list of the named conclusions of Theorem 3.82 in item 4 of the Relation to the manuscript, which names them in the manuscript's terms); largest share OAI26lib, which every one of the 14 Locators lines cites; contents compared with OAI26lib's folders: independent (Layer 1 draws on seven folders, Layer 3 on three, and the order is forced by the lines 1.3 → 1.4 → 1.5 → 2.7 → 3.9 → 3.10 → 3.11 → 4.14); OAI26BSD enters the comparison section only, and its §3.7 maps to no layer.

Research link: The roadmap states the arrangement that the OpenAI 2026 manuscript on the Birch and Swinnerton-Dyer conjecture formalises in place of its Theorem 3.82, with the discriminant bound of Serre (1981) for the station field; README Summary and Relation to the manuscript, OAI26BSD Theorems 3.80 and 3.82, Serre1981 Proposition 6.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the headline targets, carried by the unrefereed OpenAI collection (openai/math, Lean files read at one file). Field: number theory, passes. Personal mathematics: the sources' author is OpenAI, no match with the pull request's author. Fit: Serre, Publ. Math. IHÉS 54 (1981), verified from its text; 2.6(c) is stated against Mathlib.

Filed text: 20 sections compared (Scope, Deep terms, the statuses, Notation and conventions, §§1–15, and Why it matters); departures: none. The rows `corrected: F02` (testability, in the Conventions) and the citation of the class PlaceAPI at LocalDifferentsThroughEmbeddings §3.8(b) were checked: the correction is right (ℤ/0 has internal cardinality 0 and is not internally finite), and RestrictionSpacesOfStationsPartIII itself says that the class belongs to LocalDifferentsThroughEmbeddings, so the citation follows the text and is not re-pointed. The statuses of board issue 42328, §8 ((c)–(e) T1 given PlaceAPI) are carried; 2.6(c), 3.8(g)–(i) and 3.8(c′)–(e′) are additions and are true.

## Not verifiable

- That each theorem has a closed term in the file its Locator line names, and that none of those files contains sorry, an axiom or native_decide (Conventions, "Sources and statuses"): only RC/Archive/Foundation.lean of the thirty-odd files is held as text; for that file it is true.
- That PNT.Effective of the library is P(1/2): the file RC/Analytic/PNT.lean is not held; RankAndOrderOfVanishing §4.1 says so of the library's form.
- What RestrictionToSynchronizedIntervalsPartVIII proves and uses (the Summary, 4.12, 4.14, Downstream consumers): that roadmap has no text yet beyond its filed target; the sentences are carried from the filed text.
- The elaboration of `Suggested.lean` was not rerun (no build in this pass); the elaborated types I compared are those recorded for this head.

## Source issues

- none

## For the human reviewers

- **Licence.** Both OpenAI sources are unrefereed and machine-written; the repository's licence file is Apache-2.0 with the copyright placeholder unfilled (as the filed text records). `Suggested.lean` shares the name `Payload` with RC/Marker/Panels.lean but not its definition or statements.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "935f3633ba1a2a054020f01b66382d4964f86a8c", "job": "RT-RestrictionToSynchronizedIntervalsPartII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->

<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47588#issuecomment-8116943518 -->
Red team round 2 pass b (claude) of c502115

Verdict: accepted

**Source independence:** 9 passages compared with 3 sources (OAI26BSD: Definitions 3.63 and 3.64, Theorems 3.80 and 3.82 with the proof of 3.82; Serre1981: Propositions 5 and 6; OAI26lib: the one file held as text, against 3.10), none copied; one sentence close to its source (C01); largest share OAI26lib, cited on all 14 Locators lines; contents compared with OAI26lib's folders: independent (Layer 1 draws on seven folders, Layer 3 on three; the order is forced by the lines 1.3 → 1.4 → 1.5 → 2.7 → 3.9 → 3.10 → 3.11 → 4.14); OAI26BSD enters the comparison section only, and its §3.7 maps to no layer.

**Research link:** The roadmap states the arrangement that the OpenAI 2026 manuscript on the Birch and Swinnerton-Dyer conjecture formalises in place of its Theorem 3.82, with the discriminant bound of Serre (1981) for the station field; README Summary and Relation to the manuscript, OAI26BSD Theorems 3.80 and 3.82, Serre1981 Proposition 6.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the headline targets, carried by the unrefereed OpenAI collection (openai/math, Lean files read at one file). Field: number theory, passes. Personal mathematics: the sources' author is OpenAI, no match with the pull request's author. Fit: Serre, Publ. Math. IHÉS 54 (1981), verified from its text; 2.6(c) is stated against Mathlib.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Source independence:** 9 passages compared with 3 sources (OAI26BSD: Definitions 3.63 and 3.64, Theorems 3.80 and 3.82 with the proof of 3.82; Serre1981: Propositions 5 and 6; OAI26lib: the one file held as text, against 3.10), none copied; one sentence close to its source (C01); largest share OAI26lib, cited on all 14 Locators lines; contents compared with OAI26lib's folders: independent (Layer 1 draws on seven folders, Layer 3 on three; the order is forced by the lines 1.3 → 1.4 → 1.5 → 2.7 → 3.9 → 3.10 → 3.11 → 4.14); OAI26BSD enters the comparison section only, and its §3.7 maps to no layer.

**Research link:** The roadmap states the arrangement that the OpenAI 2026 manuscript on the Birch and Swinnerton-Dyer conjecture formalises in place of its Theorem 3.82, with the discriminant bound of Serre (1981) for the station field; README Summary and Relation to the manuscript, OAI26BSD Theorems 3.80 and 3.82, Serre1981 Proposition 6.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the headline targets, carried by the unrefereed OpenAI collection (openai/math, Lean files read at one file). Field: number theory, passes. Personal mathematics: the sources' author is OpenAI, no match with the pull request's author. Fit: Serre, Publ. Math. IHÉS 54 (1981), verified from its text; 2.6(c) is stated against Mathlib.

**Summary.** No finding. The ten remarks of round 1 are repaired at this head and no repair introduced an error. The second full pass, with every numerical Check recomputed, every `*Needs:*` citation opened where the cited roadmap stands now, and the library declarations opened at the pins, found one small correction (a sentence of the comparison section that stays close to the manuscript's wording) and two format notes, none blocking. The package changes nothing outside its folder and makes no supplier addition; there is no gap anywhere in it.

## The remarks of round 1, at this head

| Remark | Repaired passage at this head | Result |
| --- | --- | --- |
| pass b, F01 (P2): the Summary gave the bound for the root discriminant itself | Summary, "Station fields" (line 9): "the internal station field has log-degree ≼ J^8 and logarithmic root discriminant rd = log\|disc\|/degree moderate at QS_200" | repaired. It is now what 3.8(d′) states; RestrictionSpacesOfStationsPartIII §0.14 defines R_K = log\|disc K\|/n_K, the same quantity. Control: ℚ(i) has R = log 2 ≈ 0.693, the value the Checks of 3.8 use |
| pass a, C01 and pass b, N02: three lines of needs omitted a section used | 3.11 (line 402): "§§3.9 and 3.10"; 4.12 (line 437): "RestrictionSpacesOfStations §§1.5, 1.6 and 1.7; …"; 3.9 (line 354): "InterpolationAtRetainedPlacesPartII §1.1"; the Dependencies of Layers 3 and 4 (lines 419, 488) repeat them | repaired. No cycle: InterpolationAtRetainedPlacesPartII §1.1 needs no section of this roadmap, and the section check reports 0 findings |
| pass a, C02 and pass b, C01: the contract omitted HyperfiniteLengthCategoriesPartII §2.6 | line 535: "§2.6 (the residue field R_G at a scale G, the ordered field in which fluency takes its values, with its value map val : R_G → ℝˢ)" | repaired; §2.6 there is "The residue field and the residue map" and has R_G as an ordered field with val |
| pass a, C03: items 3 and 4 of the Relation followed Theorem 3.82 clause by clause | items 3 and 4 (lines 496–497), regrouped as "three kinds" of hypotheses and "everything its Theorem 3.80 concludes" | repaired. Against OAI26BSD lines 5269–5279 the longest shared run outside the quoted title is 4 words; every hypothesis and conclusion of the theorem is still named, and the added "in the range of its Theorem 3.65" is in the theorem (line 5273) |
| pass a, C04: the route of 4.12 did not name the section giving composites | line 435: "ray is a map as the composite of the maps resY and fly, its graph the composite relation (HyperfiniteLengthCategoriesPartIII §3.12(a)), and it is legal in all its arguments as a composite of legal maps" | repaired; §3.12(a) there says the composite has the composite relation as graph and that these are legal |
| pass a, N01: RestrictionToSynchronizedIntervals could carry the section sign | lines 402 and 471: "RestrictionToSynchronizedIntervals §4.12", "RestrictionToSynchronizedIntervals §§5.15 and 6.18"; the Conventions no longer list it among the unsigned | repaired; the four headings 4.12, 5.15, 6.17, 6.18 exist at that roadmap's open head |
| pass b, C02: the Check of 1.1 wrote [H] | line 78: "[0], [1] and [horizonN], … horizonN ∈ ℕˢ being the hypernatural whose image in ℝˢ is H (HyperfiniteLengthCategories §3.8(a))" | repaired; §3.8(a) there defines horizonN ∈ ℕˢ. \|[horizonN]\|ₕ = horizonN ≤ horizonN¹ |
| pass b, N01: "restated from the filed text" | line 45: "Every theorem of 1.1–4.14 restated from the collection's library" | repaired; no other occurrence |
| pass b, N03: the Dependencies said only the Checks of 3.8 use LocalDifferentsThroughEmbeddings 3.7 | line 419: "Its Checks and its description of the class PlaceAPI also use LocalDifferentsThroughEmbeddings 3.7" | repaired |

The repair also added two sentences to the Dependencies (the Checks of 1.1 use HyperfiniteLengthCategories 3.8; the Checks of 3.10 use RestrictionSpacesOfStations §1.4). Both are true: the Check of 1.1 cites §3.8(a) for horizonN, and the second Check of 3.10 cites §1.4 for Calibrates. No new section, target or Lean line came with the repair, and `Suggested.lean` is unchanged.

## C01 — Item 1 of the Relation to the manuscript describes Definition 3.63 in nearly the definition's own sentence

The first item of the comparison (line 494) says that the definition "works with lists of packets of bits, each with one inert bit, on which a permutation of the packet alphabet acts fixing the inert bits". The manuscript's Definition 3.63 (p. 87; OAI26BSD lines 4265–4266) has the same two clauses in the same order: the README shares with it a run of 7 consecutive words, then one of 4 after a phrase is left out, and "each with one … inert bit" before them. Round 1 rewrote items 3 and 4 for the same reason and did not look at item 1. The words "packet alphabet" and "inert bit" are the manuscript's terms and may stay; the sentence around them need not. For instance: "the objects of the manuscript's Definition 3.63 … are lists of bit packets, every packet carrying one further bit that stays fixed (its inert bit) while permutations of the packet alphabet act packet by packet". Nothing else in the item changes, and the statement of the comparison stays as filed.

## N01 — The Conventions (line 44) say the rack, deck and radio "are not those of InterpolationAtRetainedPlacesPartIII or PressureLawsAndTaggedPacketsPartV"; at their open heads the first has racks and neither decks nor radios, the second decks and radios and no racks. "The rack is not that of InterpolationAtRetainedPlacesPartIII, the deck and the radio not those of PressureLawsAndTaggedPacketsPartV" would tell a reader where to look.

## N02 — Two notations of HyperfiniteLengthCategoriesPartII are used without saying whose they are: idx in the first witness of the Conventions (line 48; the infinite hypernatural of its §5.14(d)) and of(L₀) in the first Check of 3.11 (line 409; the scale of an element, its §1.2(b)). A citation at each would do.

## Verified sound

Counts: 4 declarations read (all 110 lines of `packages/RestrictionToSynchronizedIntervalsPartII/Suggested.lean`); 14 numbered sections, the Conventions, the Relation to the manuscript, the consumers, the scope and the contracts read (all 593 lines of the README); 12 source locators verified (10 of OAI26BSD, 2 of Serre1981); 44 Checks and 4 witnesses read, every numerical one recomputed; 112 supplier citations checked (table below); 40 library declarations opened at the pins.

**Dependency check** (run on this head):

```text
depcheck: 174 roadmaps, 1024 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. In the merge order this roadmap stands right after InterpolationAtRetainedPlacesPartII, its last supplier, and before InterpolationAtRetainedPlacesPartIII; the later roadmaps the README names (RestrictionToSynchronizedIntervalsPartVII and PartVIII, InterpolationAtRetainedPlacesPartIII and PartV) are named as consumers or as homes of hypotheses of the consumer's proof, never on a line of needs.

**Section check** (run on this head):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); RankAndOrderOfVanishing (#7620 at 12317da); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionToSynchronizedIntervals (#9486 at 25ea784); ExtractionOfGaussianFlags (#9330 at 33b19a5)
sections: 0 finding(s) against ece30e3883f1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**What the pull request changes:** the package's folder only (README.md, Suggested.lean, additions.json with no addition, metadata.toml, sources.toml, two reports). No `gap:` token, no "must provide" line, no `set_option`, no `lemma`, no pull-request number or process word in the README or the docstrings, no line number of a source or of a library file, no machine path.

**Declarations of `Suggested.lean`** (no `variable` block; every binder is in the declaration's own signature; the elaborated types recorded for this head were compared with README 2.6, and no Lean was run in this pass):

| declaration | binders | compared with | values computed | result |
| --- | --- | --- | --- | --- |
| `payloadAction` (def, real body) | `(I K R) [Ring R] [Fintype I] [DecidableEq I]` | 2.6(c), left multiplication | g ↦ (δ ↦ g·δ), inverse δ ↦ g⁻¹·δ; g = 1 gives the identity; (gh)·δ = g·(h·δ) | agrees |
| `Payload` (abbrev) | the same | 2.6(b)–(c) | Mathlib's law (n, g)(n′, g′) = (n·φ_g n′, gg′) gives delta_s + bend_s·delta_t; at s = (−1, 3), t = (1, 5): (−1, 3 − 5) = (−1, −2) | the law of 2.6(b) |
| `payloadMat` (def, real body) | adds `[Fintype K] [DecidableEq K]` | mat(s) = [bend, delta; 0, 1] | [b, δ; 0, 1]·[b⁻¹, −b⁻¹δ; 0, 1] = [1, −δ + δ; 0, 1] = 1; [b⁻¹, −b⁻¹δ; 0, 1]·[b, δ; 0, 1] = [1, b⁻¹δ − b⁻¹δ; 0, 1] = 1 | agrees |
| `payloadMat_mul_injective_range` (theorem, `sorry`) | the same | 2.6(c) | product [b_s, δ_s; 0, 1][b_t, δ_t; 0, 1] = [b_s b_t, b_s δ_t + δ_s; 0, 1] = mat(st); range: M = [A, B; 0, 1] with inverse [A′, B′; C′, D′] gives C′ = 0, D′ = 1, AA′ = 1 from M·M⁻¹ and A′A = 1 from M⁻¹·M, over any ring; [1, 0; 1, 1] over ℤ is a unit outside both sides; I empty: both sides {1}; K empty: both sides all of GL(I, R); zero ring: one element on each side | true as typed, at the README's generality |

Headlines (the three bullets of the Summary and 4.14(b)): the one statable at the pins, 2.6(c), is stated; the module docstring names 3.8, 2.7(c)–(d), 3.10(c), 4.13 and 4.14(b) with the carriers each lacks, and none of those carriers (environments, internal types, scales, station parameters, soundstages, stations) is in Mathlib or Tau Ceti at the pins. One-tactic probe: the theorem needs block multiplication, `Matrix.fromBlocks_inj` and the argument on the inverse; Tau Ceti's `TauCeti.GL2Mirabolic.affineGroupMulEquiv` (`[Ring R]`, lower row (0, 1), sending (b, a) to [a, b; 0, 1]) is its case of one-point I and K only, and no declaration of either pinned library or of an open roadmap states the general case. No padding.

**The adversarial pass** (values on each side):

| statement | instances | values | result |
| --- | --- | --- | --- |
| 1.1 counts | n = std 2; n = 0 | 4 = 2²; ℤ/0 = ★ℤ and G_0 = ★T², cardinality 0 = 0 = 0², not internally finite | holds; n ≠ 0 needed for finiteness only |
| 1.1 Check on testability | [0], [1], [horizonN], ℤ/0 | 0 ≤ H⁰, 1 ≤ H⁰, horizonN ≤ H¹; ℤ/0 has count 0 but is internally infinite | as stated |
| 1.2(a), second clause | (0, 1); (1/2, infinite); x < 0 with \|x\| ≺ y | e is finite, so the clause fails without 1 ≺ y; exp(1/2) ≈ 1.6487 < 2, cap 2; exp x < 1, cap 2, and 1 ≺ exp y | holds with 1 ≺ y |
| 1.2(b)–(d) | exponents | U^(i+1) ≺ U^(j+1); log Q_i ≺ Q_0; Q_0^6144 ≺ Q_200 ≤ J⁴; Q_200^(10^6+1) ≺ Q_201 ≺ L₀; n·U^1025 ≺ L₀ | hold from HyperfiniteLengthCategoriesPartII §5.14(b)–(d) |
| 1.3(b) | counts | Q_200·2·Q_450 < Q_451; Q_500^1000 + (2Q_0^1024 + 2)·Q_500^6·2 < Q_501 | holds |
| 1.3(c) | windows | J^7 ≺ J^8·primeLog ≺ J^9, primeLog ≥ log 11 ≈ 2.398; ratio to log expJ(7) is primeLog, finite | holds; sharp |
| 1.3(d) | ℓ = 11, k = 24, width 1; 2 and 3 levels; i = 0 | 24 ≤ 24: stride 1, cut(1)·side(1) = 11^12·11^12 = 11^24; 36 > 24: stride 0; cut(0) = 1 and 1 ≺ expJ(1) at cap 2; 12·i·stride ≤ k, so no truncated subtraction | holds |
| 1.3(e) | d = 0, 1, 2, 3; exponent | radius(0) = 0⁰·2048·6 = 12288; radius(1) = 16384 = 2^14; radius(2) = 128·2048·10 = 2621440 ≤ 2^22; `Nat.clog` 2 3 = 2; (9m + 2)·2m² + 8m ≤ 20m³ + 8m ≤ m⁴ for m ≥ 21 | holds (radius is positive at 0 as well) |
| 1.4(b) | (Fin 2, Fin 9, 3); (#S)^B > #P; B = 0; S empty, B > 0 | copies ⌊9/8⌋ = 1, four transpositions and one fixed point; copies 0; onBlock trivial; 0/0 = 0 | holds |
| 1.4(c) | (ρ, ω) | observe(cellShift ρ (ρ′, ω)) = hear(adv(ρ + ρ′))ω = hear(adv ρ)(hear(adv ρ′)ω); observe(pack(ρ, ω)) = ω | holds |
| 1.5(a) | A empty, \|B\| = 3; B empty; both empty | 0 against log 3; 0 = \|A\|·0; log 1 = 0 = 0·0 | nonemptiness needed for products only |
| 1.5(b) | each bound | Packet: (2m + Q_890)·J^8·log ℓ + … ≺ Q_891; Bank: Q_1100000·Q_975·4·log 2; Reel: Slack_690000000·(wordLength + 1)·log 2 ≺ Slack_689000000; Registry ≤ Q_451·Q_501·2·J^8·log ℓ ≺ Q_502 | hold; the radio sizes agree between 1.3(a), 1.4(d) and 1.5(b) |
| 2.6 | s = (−1, 3), t = (1, 5); [2, 1; 0, 3] over ℚ; [2, 0; 0, 1] over ℤ | (−1, −2) = product of matrices, the variant law gives (−1, 8); inverse [1/2, −1/6; 0, 1/3]; not a unit | holds |
| 2.7(b) | s = (1, 1), t = (−1, 0), row (x, y) | st = (−1, 1); tug(t)(tug(s)(x, y)) = (−x, x + y) = (x, y)·mat(st); the other order gives (−x, −x + y) | tug(st) = tug(t)∘tug(s) |
| 2.7(b) laws | conjugation, shift, observe | both sides of paintPacket(s)∘advance(tug(s)ρ) = advance(ρ)∘paintPacket(s) give marks repaint(s, x, z) and letters y + modulate(x, z)(tug(s)ρ); tug(s⁻¹)∘tug(s) = tug(s·s⁻¹) = id | hold |
| 2.7(c) | T = {0, 1}, π the transposition, c = (x, y) | (π, c)² = (id, (y·x, x·y)); `TauCeti.PermutationWreathProduct.mul_left`: a(0)·a(π⁻¹0) = y·x for a = c∘π⁻¹; (π, c)·(π⁻¹, b ↦ c(π⁻¹b)⁻¹) = 1 | agrees |
| 2.7(d) | (b, x); product st | `TauCeti.WreathProduct.imprimitiveToPerm_apply`: (π b, a(π b)·x) = (π b, c(b)·x); st sends (b, x) to (π_s π_t b, c_s(π_t b)·c_t(b)·x) | agrees; shift law recomputed |
| 3.8 (I) | ℚ(i) at 2 and at 5 | conjugation moves i by 2i: norm 1/2 at 2 (inertial, 2 divides disc), norm 1 at 5 (not inertial) | as stated, for K Galois |
| 3.8 (R) | ℚ(i), ℚ(ζ₈), ℚ(√−7), ℚ | 0.693 ≤ 1.040 ≤ 1.386; 1.386 ≤ 1.906 ≤ 2.079; s = ∅ gives 0.973 ≤ 0.693, false, and is excluded; 0 ≤ 0 | holds |
| 3.8 Checks on PlaceAPI | ℚ(i); ℚ with the primes ≤ 113 | cost 100·(1.6931)² + 0.693 ≈ 287.37 < 300; e^300 ≈ 1.94·10^130, N/e^300 ≈ 5.15 > 2; 30 primes, θ(113) ≈ 107.07 > 100.3, degree 100.3 − 0.3 = 100 | both Checks correct |
| 3.8(a) | a job of depth k; k = C | [S_k : ℚ] divides C·ℓ^(kC), as k ≥ C for a job; log C + C²·log ℓ | holds |
| 3.9(a) | each condition of RestrictionSpacesOfStations §1.7(c) | Slack_(6·10^8) ≤ Q_K = Ej_0 ≤ Ej_54; Q_(4·10^8) ≤ Q_(K−1), K − 1 = 509999999; Q_(7·10^8) ≥ Q_(K+1); Q_(10^9) above the powers of Q_(7·10^8) and of Ej_54 | hold |
| 3.9(b) | high slot; (1, 1, 1) | a = Q_2000000 > 0, l = 1/Q_3000000 ≤ 1/2, t = Q_(10^7)^(−1/2) > 0; l = 1 > 1/2 gives the default | holds |
| 3.9(d) | Addr, Pack | x ≤ y⌈x/y⌉ ≤ x + y; log\|Pack\| ≤ Slack_680000000 + 2·Slack_649999996 + Slack_649999989 ≤ Slack_649999988 | holds |
| 3.10 | Spect | index data make Spect internally finite, so nonempty gives \|Spect\| ≥ 1 (an internally infinite Spect, with count 0, even, is excluded by the index data); [std 2] admissible, [std 1] odd | holds |
| 3.10(c) | lanes | 2·Slack_680000000 + Slack_649999988 ≤ Slack_640000000 | holds |
| 3.11(c) | G; of(L₀) | 1 ≺_(Slack_(6·10^8)) L₀ ≤ log H; log H ≤ L₀ + 1 | holds; Check correct |
| 4.12 | I empty; two rays | 0 ≤ 0; joint ranks 1 and 2 against sums 2 and 2 | Checks correct |
| 4.13 | StageLimits | the ten clauses of InterpolationAtRetainedPlacesPartII §1.1(b) against the listed facts; lanes nonempty (Spect nonempty, \|Active\| ≥ 1, \|Pack\| > 0); finish = params(floorG, ceilG, false) | holds by definition |
| 4.14(b) | quantifiers | ∃k ∀z ∀p ∃d, with K0 = ★k | as filed |

**Sources.** OAI26BSD: the printed page of each cited item was read from the running head: §3.3.1 (p. 31), Theorem 3.26 (p. 46), Proposition 3.43 (p. 63), §3.7 (p. 86), Definitions 3.63 and 3.64 (p. 87), Theorem 3.65 (p. 88), Theorem 3.75 (p. 96), Theorem 3.80 (p. 102), Theorem 3.82 (p. 107); items 2, 3, 4 and 7 of the Relation say what those statements say (the three conditions of Theorem 3.80, the hypotheses and conclusions of Theorem 3.82, and G = e_.2 in its proof, OAI26BSD line 5286). Serre1981: Proposition 5 is on p. 129 and Proposition 6 on p. 130, and the Galois case of Proposition 6 is the inequality the route of 3.8(c′) quotes. OAI26lib: the one file held as text, RC/Archive/Foundation.lean, has the fields of 3.10(a) and the declarations its Locators line names.

**Library declarations at the pins** (name, file, hypotheses): the Mathlib names of the lines of needs exist with the hypotheses used, among them `NumberField.not_dvd_discr_iff_isUnramifiedIn` (`Mathlib/NumberTheory/NumberField/Discriminant/Different.lean`), `Matrix.fromBlocksZero₂₁Invertible` and `Matrix.invOf_fromBlocks_zero₂₁_eq` (over a commutative ring, as the README says), `Matrix.GeneralLinearGroup` (over a semiring, as 1.1(b) uses it), `Nat.card_fun` (finite domain), `NumberField.Embeddings.card`, `Equiv.Perm.viaEmbeddingHom`, `Function.Embedding.nonempty_of_card_le`, `Equiv.prodShear`, `IsAlgClosed.lift`, `PadicComplex`, `RiemannHypothesis`; the five Tau Ceti wreath-product names in `TauCeti/GroupTheory/Perm/WreathProduct/Basic.lean` and `TauCeti.GL2Mirabolic.affineGroupMulEquiv` in `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Mirabolic.lean`, each with the formula the contracts give.

**Ownership.** Filings, docks, the sound scan, payloads and moves are defined in no roadmap on main and in no open roadmap pull request (searched by object in the open heads and on main); the homonyms the Conventions disclaim exist where they are said to (N01 for the pairing). ArithmeticDynamics §§5.36 and 5.36c, ExplicitNumberFields §0.7 and EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1 are on main and state what is cited. TateShafarevichFiniteness is on main; ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open pull requests.

**Supplier citations** (every item of every `*Needs:*` line, opened this round: HyperfiniteLengthCategories and its Parts II, III and VI and LocalDifferentsThroughEmbeddings in their accepted designs on the board, ArithmeticDynamics and ExplicitNumberFields on main, the others at the heads of their open pull requests):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 2.4 | yes | yes | internal types |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer; (e) the quotation ★ |
| 1.1 | HyperfiniteLengthCategories 3.6 | yes | yes | internally finite types, ×ᵢ, [n] |
| 1.1 | HyperfiniteLengthCategories 3.7 | yes | yes | (d): index data are elements of ★(Fintype I) and ★(DecidableEq I) and make I internally finite |
| 1.1 | EllipticCurveEnvironments §1.1 | yes | yes | (b): G_n the kernel of n, #G_n = n² for n ≥ 1 |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | ≺_g with the cap s_g |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | below the horizon, scales, of, v, moderate, tiny |
| 1.2 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | (a)–(e) read clause by clause against (C1)–(C5) |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer |
| 1.2 | HyperfiniteLengthCategories 3.7 | yes | yes | (c): exp, log, ⌊·⌋, ⌈·⌉, √ on ℝˢ |
| 1.3 | EllipticCurveEnvironments §1.1 | yes | yes | (c): [(1/n, 0)] has order exactly n |
| 1.3 | EllipticCurveEnvironments §4.12 | yes | yes | ℓ ≥ 11; bad primes at most C |
| 1.3 | EllipticCurveEnvironments §4.13 | yes | yes | (c): a job is k ≥ C with a point of order d⁸ |
| 1.3 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer |
| 1.3 | HyperfiniteLengthCategories 3.6 | yes | yes | counts of products |
| 1.3 | HyperfiniteLengthCategories 3.7 | yes | yes | casts ℕˢ → ℝˢ |
| 1.3 | HyperfiniteLengthCategories 3.8 | yes | yes | (b): testable = internally finite with count ≤ Hⁿ |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes |  |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | (e): testability by cardinality |
| 1.3 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | (b), (c): Qbits_i, every Q_i below the horizon |
| 1.4 | EllipticCurveEnvironments §1.1 | yes | yes | d·P = 0 on G_d |
| 1.4 | HyperfiniteLengthCategories 2.5 | yes | yes |  |
| 1.4 | HyperfiniteLengthCategories 3.6 | yes | yes |  |
| 1.4 | HyperfiniteLengthCategories 3.7 | yes | yes |  |
| 1.4 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | (f): internal permutations |
| 1.4 | HyperfiniteLengthCategoriesPartVI 4.13 | yes | yes | (e): bits, packets on U, lanes [n] → packets × bits, relay keeping the extra bit; the heading names midpoints and tapes, the clause is there |
| 1.5 | HyperfiniteLengthCategories 3.6 | yes | yes |  |
| 1.5 | HyperfiniteLengthCategories 3.7 | yes | yes |  |
| 1.5 | HyperfiniteLengthCategories 3.8 | yes | yes |  |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes |  |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | (e) |
| 1.5 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | (d): Slack_i, Cloud_i, Cloud_i below the horizon for i > 0 |
| 2.7 | EllipticCurveEnvironments §1.1 | yes | yes | n kills G_n |
| 2.7 | ArithmeticDynamics §5.36 | yes | yes | on main; the convention of `TauCeti.WreathProduct` |
| 2.7 | ArithmeticDynamics §5.36c | yes | yes | on main; the pairs (σ, (a_x)) with product (στ, (a_(τ(x))·b_x)) and the isomorphism onto `TauCeti.WreathProduct` |
| 2.7 | HyperfiniteLengthCategories 2.5 | yes | yes |  |
| 2.7 | HyperfiniteLengthCategories 3.6 | yes | yes |  |
| 2.7 | HyperfiniteLengthCategories 3.8 | yes | yes |  |
| 2.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes |  |
| 2.7 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes |  |
| 2.7 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | (d), for (C2) |
| 3.8 | EllipticCurveEnvironments §4.12 | yes | yes | bases: ℓ, 𝔅, C |
| 3.8 | EllipticCurveEnvironments §4.13 | yes | yes | (a) unramified in the collection's sense; (b) [S : ℚ] divides C·ℓ^(kC); (d) total complexity and i |
| 3.8 | RestrictionSpacesOfStations §1.4 | yes | yes | kits, Calibrates |
| 3.8 | RestrictionSpacesOfStations §1.5 | yes | yes | dg, rd, Ram, Arch |
| 3.8 | RestrictionSpacesOfStationsPartIII §0.14 | yes | yes | (a)(iii) is (I), for K Galois over ℚ, Unram(K, p) being p ∤ disc K |
| 3.8 | LocalDifferentsThroughEmbeddings 3.8 | yes | yes | (b): nine statements; the first, second and eighth are as 3.8 describes them |
| 3.8 | ExplicitNumberFields §0.7 | yes | yes | on main; root-discriminant form, which at the base ℚ gives R_K ≤ (1 − 1/n)·Σ log p + log n |
| 3.8 | HyperfiniteLengthCategories 2.5 | yes | yes |  |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes |  |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | powers of moderate elements |
| 3.8 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | (c): v(QS_i) equivalent to Q_i |
| 3.9 | RestrictionSpacesOfStations §1.5 | yes | yes | internal primes, num |
| 3.9 | RestrictionSpacesOfStations §1.6 | yes | yes | stamps with b ≤ 2a, Good |
| 3.9 | RestrictionSpacesOfStations §1.7 | yes | yes | (c): every condition on the settings matched against the route of 3.9(a) |
| 3.9 | EllipticCurveEnvironments §4.12 | yes | yes |  |
| 3.9 | InterpolationAtRetainedPlacesPartII §1.1 | yes | yes | (a): U, R, H, floorG, ceilG; (c): T = QN_(7·10^8); values equal to the camp's |
| 3.9 | HyperfiniteLengthCategories 2.5 | yes | yes |  |
| 3.9 | HyperfiniteLengthCategories 3.6 | yes | yes |  |
| 3.9 | HyperfiniteLengthCategories 3.7 | yes | yes |  |
| 3.9 | HyperfiniteLengthCategories 3.8 | yes | yes | (c): closure under ×ᵢ |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes |  |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes |  |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | light sets |
| 3.9 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | (b)–(e) |
| 3.10 | RestrictionSpacesOfStations §1.7 | yes | yes | (b) ambient data with 1 ≤ K0 ≼ 1; (d) fits |
| 3.10 | EllipticCurveEnvironments §4.13 | yes | yes | (c) environments |
| 3.10 | RankAndOrderOfVanishing §4.1 | yes | yes | P(σ), read at σ = 1/2 |
| 3.10 | HyperfiniteLengthCategories 3.7 | yes | yes | (d): index data |
| 3.10 | HyperfiniteLengthCategories 3.8 | yes | yes |  |
| 3.10 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes |  |
| 3.10 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes |  |
| 3.10 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes |  |
| 3.11 | RestrictionToSynchronizedIntervals §4.12 | yes | yes | (a) pocket scales; (c) anchorages, stations, full stock, box stock below G |
| 3.11 | RestrictionSpacesOfStationsPartII §1.4 | yes | yes | motors, liners, chassis |
| 3.11 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | printings, plates |
| 3.11 | RestrictionSpacesOfStationsPartII §3.13 | yes | yes | PricePage |
| 3.11 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | pages, factories, rate |
| 3.11 | RestrictionSpacesOfStationsPartIII §2.7 | yes | yes | grid actions |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes |  |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes |  |
| 3.11 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | (c), (d): exp L ≤ H ≤ exp L + 1; 1 ≺_(Slack_i) L for i > 0 |
| 4.12 | RestrictionSpacesOfStations §1.5 | yes | yes | internal primes |
| 4.12 | RestrictionSpacesOfStations §1.6 | yes | yes | slots |
| 4.12 | RestrictionSpacesOfStations §1.7 | yes | yes | the set primes of the settings |
| 4.12 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | live slots |
| 4.12 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | local families |
| 4.12 | RestrictionSpacesOfStationsPartII §1.6 | yes | yes | canon |
| 4.12 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | resY, fly, Flies; legality of the operations of a printing |
| 4.12 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | Rooted, spans, amounts, rebased sheets |
| 4.12 | RestrictionSpacesOfStationsPartIII §2.13 | yes | yes | rolling families, trial, sound |
| 4.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | (a): the composite has the composite relation as graph and is legal; (b): rank f = dim range f |
| 4.12 | HyperfiniteLengthCategoriesPartIII 4.15 | yes | yes | the product map; the empty index |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | R_G an ordered field with val |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.7 | yes | yes | small types |
| 4.12 | HyperfiniteLengthCategories 4.9 | yes | yes | legal elements |
| 4.12 | HyperfiniteLengthCategories 4.11 | yes | yes | (a): evaluation of internal maps is legal |
| 4.13 | InterpolationAtRetainedPlacesPartII §1.1 | yes | yes | (b): the ten clauses of StageLimits matched one by one; (c): finish = params(floorG, ceilG, false) |
| 4.13 | RestrictionSpacesOfStations §1.7 | yes | yes |  |
| 4.13 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes |  |
| 4.13 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes |  |
| 4.13 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes |  |
| 4.14 | RestrictionToSynchronizedIntervals §5.15 | yes | yes | (a): scope = scale L with h < L ≤ G, drop, kit parts, out; renders |
| 4.14 | RestrictionToSynchronizedIntervals §6.18 | yes | yes | albums |
| 4.14 | RestrictionSpacesOfStationsPartII §3.16 | yes | yes | plain trials |
| 4.14 | RestrictionSpacesOfStationsPartII §4.18 | yes | yes | Gauges |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes |  |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.13 | yes | yes |  |
| 4.14 | ExtractionOfGaussianFlags §2.9 | yes | yes | (b) concerts |
| 4.14 | HyperfiniteLengthCategories 2.5 | yes | yes |  |
| 4.14 | HyperfiniteLengthCategories 3.8 | yes | yes |  |
| 4.14 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes |  |

The sections named outside the lines of needs were opened as well: VerticalFluxReductionPartII §1.3(b), VerticalFluxReductionPartIII §4.18, ExtractionOfGaussianFlags §§2.9(e) and 3.14(e), RestrictionToSynchronizedIntervals §6.17, InterpolationAtRetainedPlacesPartIII §3.11(f) and InterpolationAtRetainedPlacesPartV §5.27 exist under those ids.

Filed text: 20 sections compared (Scope, Deep terms, the statuses, Notation and conventions, §§1–15 of board issue 42328, and Why it matters); departures: none. The row `corrected: F02` (testability, in the Conventions) is as the earlier reports record it, and the class PlaceAPI, filed under RestrictionSpacesOfStationsPartIII, is cited where that text now stands, LocalDifferentsThroughEmbeddings §3.8(b), whose nine statements are the ones 3.8 describes. The repairs of round 1 changed no filed statement: the Summary's sentence on the station field is now the filed §8(d), and the route of 4.12 again names the section the filed §12 names.

## Not verifiable

- That each theorem has a closed term in the file its Locators line names, and that none of those files contains sorry, an axiom or native_decide (Conventions, "Sources and statuses"): of the thirty-odd files only RC/Archive/Foundation.lean is held as text; for that file it is true.
- That PNT.Effective of the library is P(1/2): RC/Analytic/PNT.lean is not held; RankAndOrderOfVanishing §4.1 says so of the library's form.
- What RestrictionToSynchronizedIntervalsPartVII and PartVIII prove and use (the Summary, 4.12, 4.14, Downstream consumers): neither has a text beyond its filed target; the sentences are carried from the filed text.
- The section check reads only the citations that carry the section sign; the unsigned citations of the five roadmaps that exist as board designs only were checked by hand (table above), not by the tool.
- The elaboration of `Suggested.lean` was not rerun (this pass runs no Lean); the elaborated types compared are those recorded for this head, and the file is unchanged since round 1.

## Source issues

- none

## For the human reviewers

- **Licence.** Both OpenAI sources are unrefereed and machine-written; the repository's licence file is Apache-2.0 with the copyright placeholder unfilled (as the filed text records). `Suggested.lean` shares the name `Payload` with RC/Marker/Panels.lean, not its definition or statements.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c5021156fb2aa3de471e2fcd96e76bf3559c5bb2", "job": "RT-RestrictionToSynchronizedIntervalsPartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->

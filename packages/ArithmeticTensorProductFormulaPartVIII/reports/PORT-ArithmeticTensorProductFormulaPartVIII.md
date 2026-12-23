# PORT-ArithmeticTensorProductFormulaPartVIII

Port of the accepted package `packages/ArithmeticTensorProductFormulaPartVIII/` into `TauCetiRoadmap/ArithmeticTensorProductFormulaPartVIII/{README.md,Suggested.lean,metadata.toml}`.

- **Branch:** `roadmap/arithmetic-tensor-product-formula-part-viii`, created at `69c3982`. That commit is the worker's supplier additions, applied before the port: ExpanderGraphsPartII §§2.1 and 3.3 and ChernoffBoundsForBoundedSums §5.3.
- **Head commit:** `10aee75` — "ArithmeticTensorProductFormulaPartVIII: roadmap (README, Suggested.lean, metadata)".
- **Files changed by the port:** only the three files of the new folder. No other folder was edited.

## Build

`lake build TauCetiRoadmap.ArithmeticTensorProductFormulaPartVIII.Suggested`:

```
✔ [5045/5046] Built TauCetiRoadmap.ArithmeticTensorProductFormulaPartVIII.Suggested (2.1s)
Build completed successfully (5046 jobs).
```

There were **0 warnings**: the file declares nothing, so there is no `sorry`.

## Gate

Before the commit, the gate failed only on `dirty=1`, because the folder was still untracked. After the commit it passes:

```
gate ArithmeticTensorProductFormulaPartVIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (#8033 at a9f7484); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442)
```

### Dependency check

```
depcheck: 86 roadmaps, 348 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. The merge order already places this roadmap at line 554, right after ArithmeticTensorProductFormulaPartIV (553) and BooleanCircuitsAndBitArithmetic (552).

### Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (#8033 at a9f7484); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442)
sections: 0 finding(s) against d8f7601b0c11 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Citation resolver

`roadmaps resolve` on the ported README (main `6b3190b`, 448 open heads) lists three citations found nowhere:
- ExpanderGraphsPartII §§2.1 and 3.3;
- ChernoffBoundsForBoundedSums §5.3.

These are the three supplier sections of commit `69c3982` on this branch, which main does not have yet. The resolver reported no Lean names found nowhere.

## Draft pull request body

This roadmap serves three results that a source collection's formal assemblies reach from named inputs:
- every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

It reaches them through two other parts:
- ArithmeticTensorProductFormulaPartIX, whose induction on the dimension is planned to give flats over ℚ in every dimension;
- ArithmeticTensorProductFormulaPartIII, which derives from a flat the arithmetic statements that enter the proof of order ≤ rank.

This eighth part of ten proves one input of that induction step, the speed class. What it builds, in order:
- the calculus of permutation calls: signed query lists, hiding of summed variables at a fee, and two-phase balance certificates with tallies and contracts;
- colour pairing: for colourings with equal populations, a permutation matching them, applied to payloads by circuits linear in the number of positions. It is proved through unbalanced expanders, unique-neighbour peeling, rich lists and exact matchings;
- an exact radix reduction: the validity of a call of large arity is a signed guess-and-check sum of products of validities of calls of small arity. It is proved through a permutation of small discrepancy and reduction by sorted tables;
- catalyst boxes, built from two stamp purchases that the two inequalities of a valid frame quote. A flat in dimension k + 1 excludes such frames;
- the advance lemma and its iteration.

The roadmap ends in the speed theorem at every scale that has catalyst boxes, and in the speed class in every positive dimension, given the stamp class and the orientation class.

## Roadmaps this one depends on that are still pull requests

Each has an open pull request that adds it; the section check read each at that head:
- ArithmeticTensorProductFormulaPartIV (head a9f7484);
- BooleanCircuitsAndBitArithmetic (head 9cb6560);
- ArithmeticTensorProductFormula (head f8019b2);
- ArithmeticTensorPricesPartII (head 571f6d5);
- ArithmeticTensorProductFormulaPartIII (head 23a8442).

Two further roadmaps are named only in prose and are not dependencies:
- ArithmeticTensorProductFormulaPartVI, in the Conventions bullet "Words" (a clash of terms);
- ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, in the Summary's end goal.

The suppliers on main are ArithmeticTensorPrices, ExpanderGraphsPartII and ChernoffBoundsForBoundedSums; the last two carry their new sections in this branch's first commit. No citation depends on an id that only an open revision defines (overlap report: none).

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` declares nothing. Its docstring names each of the four headline theorems and the carrier each lacks at the pins:
- colour pairing and exact radix reduction lack circuits over B₂ with gate counts on encoded sets;
- speed at a scale lacks views of finite sets on ℝ^k, paid certificates and catalyst boxes;
- the speed class lacks, in addition, dual-test prices over ℚ and flats.

I confirmed at the pins that these carriers are absent:
- Mathlib has no Boolean circuit with a gate count. Searching for `Circuit`, `BooleanCircuit` and gate counts found nothing.
- Tau Ceti's hits for "circuit" are loops in `TauCeti/AlgebraicTopology`.
- Neither library has views, dual-test prices or flats.

Statements in the README that are statable at the pins (such as 7.2, permutations with small discrepancy) are not headline theorems, so the file correctly leaves them out. The file is kept as the package has it:
- the `module` header;
- the single import `Mathlib.Analysis.InnerProductSpace.PiL2`, harmless and accepted by the gate;
- the namespace.

**Signature comparison.** No declaration exists, so I wrote no `#check @name` file and there is nothing to compare.

## Supplier replacements and duplication removals

**No restatement was replaced and nothing was removed.** The package already cites the shared objects of the induction and does not restate them:
- from ArithmeticTensorProductFormulaPartIV: scales, closeness, balance certificates, calls, paid functions, workers, fast forms, Speed, the speed class statement and stamps;
- views (ArithmeticTensorProductFormula §3.1), dual-test prices (ArithmeticTensorPricesPartII §8.4), flats (ArithmeticTensorProductFormulaPartIII §2.1), circuits (BooleanCircuitsAndBitArithmetic) and stable sorting (ArithmeticTensorProductFormulaPartIV §4.2(ii));
- `Tuple.sort` and `Tuple.eq_sort_iff'` (Mathlib) and `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding` (Tau Ceti).

I checked each cited library declaration at the pins:

| declaration | file |
| --- | --- |
| `Tuple.eq_sort_iff'` | Mathlib/Data/Fin/Tuple/Sort.lean:169 |
| `Tuple.sort` | the same file, :82 |
| `Real.one_sub_le_exp_neg` | Mathlib/Analysis/Complex/Exponential.lean:667, inside `namespace Real` |
| `Nat.choose_le_pow_div` | Mathlib/Data/Nat/Choose/Bounds.lean:37 |
| `iIndepFun.mgf_sum` | Mathlib/Probability/Moments/Basic.lean:382 |
| `iIndepFun_pi` | Mathlib/Probability/Independence/Basic.lean:893 |
| `hasSubgaussianMGF_of_mem_Icc` | Mathlib/Probability/Moments/SubGaussian.lean:850 |
| `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding` | TauCeti/Probability/Exchangeability/PermutedPopulation.lean:102 |
| `sampleWithReplacement_eq_samplePopulation_uniformOn`, `pi_empiricalMeasureOfFintype_eq_map_uniformOn` | TauCeti/Probability/PopulationSampling/Finite.lean:283, :226 |

**Duplication sweep, by object.** I grepped all 88 open heads given (their READMEs), and main through `roadmaps grep`, for the objects this roadmap owns:

| search term | result |
| --- | --- |
| radix and radix class | no match outside this roadmap |
| compaction | no match outside this roadmap |
| colour-respecting permutation and colour pairing | no match outside this roadmap |
| mixing permutation | no match outside this roadmap |
| catalyst box and box class | no match outside this roadmap |
| permutation calls | matches only in ArithmeticTensorProductFormulaPartIV, which owns them; this roadmap cites its §3.2 |
| unique neighbours | main has only remarks: matchings in MatchingTheory and MatchingPolynomial, StronglyRegularAndMooreGraphs, McKaySkewGroup, CountableStructureSpacesPartII. ExpanderWalksAndCodes (open) mentions unique-neighbour codes in prose. None states the unique-neighbour inequality or peeling. |
| sampling without replacement | not stated outside ChernoffBoundsForBoundedSums Layer 5 |
| orientation class, valid frame, η-valid | the hits are homology orientation classes in unrelated roadmaps |

On the open roadmaps closest to this one:
- **ArithmeticTensorProductFormulaPartIV** (head a9f7484) owns Layers 1–10 of the specification. Its 8.1 states (S) and names this roadmap's §14.2(c) as its proof, which exists here. Its consumers list names this roadmap. It states none of the pairing, radix or box classes, frames, boxes or the advance.
- **ArithmeticTensorProductFormulaPartVI** (head 8020) has markets, quotes and frames of other kinds; the Conventions bullet "Words" distinguishes them.
- **The NoPatchRuleByDiagonalization parts** (open heads) have none of these objects.

Frames, their validity and the orientation class (0.7) stay owned here, for two reasons:
- ArithmeticTensorProductFormulaPartV, which the filed text names as their owner, is a board package at the target stage, with no README, outside the merge order and not an open pull request.
- No roadmap on main or at an open head states them.

Ownership was checked against every open pull request whose files the brief gives (the 88 listed). No declaration of `Suggested.lean` takes a name from another roadmap, since there are no declarations.

## Review decisions and remarks applied

The accepted review (REV-PKG, comment review of a44ecbb, 0 findings) made four small corrections and one format note:

| remark | how it was settled |
| --- | --- |
| C01 | **applied in this port.** The *Needs:* lines of 5.1, 5.2 and 7.2 cited whole supplier layers with a parenthetical remark. They now read `ExpanderGraphsPartII §§2.1 and 3.3`, `§§0.4 and 5.1; ExpanderGraphsPartII §2.1` and `ChernoffBoundsForBoundedSums §§5.2 and 5.3`. The sections exist on this branch (commit `69c3982`), and the section check passes. |
| C02 | already in the accepted text: "In each of Layers 1–14 each label occurs once", with Layer 0 clauses cited by their section |
| C03 | **applied in this port** (details below) |
| C04 | already in the accepted text (the bullet "Words" distinguishes the markets, quotes and frames of ArithmeticTensorProductFormulaPartVI §§3.1, 3.5 and 1.2) |
| N01 | already in the accepted text ("so b = 4 and z = 0") |

C03 in detail: 4.2(c) now introduces the payload set: "For every encoded payload set α with finitely many pins, pack_p(x) = x∘compact_p⁻¹ for x : I → α and unpack_p(y) = y∘compact_p for y : [|I|] → α … have Gates with c_pack(I, α)". This is the α of 4.1(ii). As the review showed, the statement fails for infinitely many pins, and 4.2(d) uses it only for the set of queries, which has finitely many pins.

The README was already in the target order:
1. the Summary;
2. Conventions;
3. Layers 0–14, each with Examples and Dependencies;
4. Downstream consumers;
5. Scope and ownership;
6. Exact supplier contracts;
7. References.

`metadata.toml` is the package's, `topic = "math.CO"` with `core = true`, in the same form as the folders on main. The roadmap builds combinatorics (circuits, expanders, matchings, sampling) inside a number-theoretic programme, both of which are core areas.

## Re-read as an upstream reviewer

I re-read the whole README and recomputed every Check and the arithmetic of the routes (table below). I found no false, vacuous or unsourced statement beyond C03, which is fixed above. One soft point stays: the Summary's paragraph on neighbours names seven roadmaps, where the house style suggests two to five. The complete list is in the supplier contracts, and the review accepted the paragraph, so I left it as it is.

**Source spot-check.** I spot-checked the source's statuses at commit 25d68c0 in OAI26lib `HeckeWeil/Flats/Speed/Assemble.lean`:
- `advance` and `speed` take the pairing and radix classes as section instances;
- `large` omits them;
- `speedAPI [BoxAPI] : SpeedAPI` is a term with no `sorry`, and the file contains no `sorry` at all.

This agrees with 12.1, 14.1 ("the pairing class and the radix class, which the library takes as hypotheses here") and the statuses of 14.2.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, radix headline vs 7.1 | g = D·d, n = 2^(Dd), b = 2^d | N_D = ⌊2^20·D·2^(Dd)/2^d⌋; width and gates Φ(D)·n·w = 2^(10^15·D)·2^(Dd)·w; w = 0 excluded by 2^(10^9)·g ≤ w | agree | none |
| 0.1 Checks | k = 0; dS ≥ 2^(R0) | no scale has k = 0, so Large_0(false); R0 ≥ g·M ≥ 10^36 gives g²·R0 < 2^(R0) | true | none |
| 0.2 (ii), (iii), (v), (vi) | errors e, e′ | \|Σe_i\| ≤ \|I\|·2^(−z) ≤ 2^(−z′); shift: z + i ≥ z′ and 2^(i−z) ≤ 2^(−z′) when z ≥ z′ + \|i\|; 2^(−m) + 2^(−n) ≤ 2^(−r) for r < min; far: i ≥ n + m gives error 0, i ≤ −(n + m) gives \|2^i·a\| ≤ 2^(−n) | true | none |
| 0.2 Checks | z = 0; 0, 2^(−z), 2^(1−z) | \|x − y − d\| ≤ 1/2; error 2^(1−z) > 2^(−z) at d = 0, ≥ 2^z − 2^(1−z) ≥ 1 otherwise | true | none |
| 0.3 Check | f = 1, lo = 5, L = 1, H ∈ {0, 1} | m ≥ 5; b = 4, z = 0; 5 ≤ 5H; (vii): 2^5·1 ≤ 2^5 and 1 ∈ 2^(−5)·ℤ; at H = 0, z + 5 ≤ 0 fails | true | none |
| 0.4 Checks | n = 2, w = 1; n = 3 cycle, src = (0, 0, 1) | 2·4 = 8 of 4·16 = 64; tgt = (1, 0, 0), other reading (0, 1, 0); the readings agree for all src iff dst⁻¹ = dst | true | none |
| 0.5 Checks | negative cost; wire with \|Y\| = 2^E, q = −p | each rule with a negative total has a negative premise or function 0; ‖2p‖·E = 2E | true | none |
| 0.6 Check | k = 1, A = {0, 1} | ret = 1 on 2 of 4 assignments; distance 2 × 1 bit = 2 | true | none |
| 0.7 Check | zero price; k = 0 | (edge) 0 ≤ 4k·h_F·M_F − k·L + η as L ≤ M_F, h_F ≥ 1; k = 0: no tip, and constant rows on a nonempty S form a pair, so (edge) fails | true | none |
| 0.8 Check | k axes of E bits | Σ_i ‖2e_i‖·E = 2kE | true | none |
| 0.9 Check | D = ∅, μ = 0 | mass 0, ask 1, ticket 2^0·1 = 1, charge 0 ≤ z + B, mass 0 by 0.3(iv) | true | none |
| 1.1 Checks | padding two valid calls; sign −1 with an invalid enabled slot dropped | product 1 = 1; weight 0, resized product 1 | true | none |
| 2.1 Check | \|Y\| = 1, 3 | fee 0; ⌈log₂ 3⌉ = 2, against 1.585 | true | none |
| 3.1 (b′), Check | the four cut conditions | 10^9 + 10^5 + 5·10^8 = 1 500 100 000 < 3·10^9 | true | none |
| 3.2 Check | r0 = 2, hop = 10 | −4, −10; aggregate 16 − 30 = −14 | true | none |
| 4.1 Check | a = (1, 1, 0), b = (1, 0, 0); a = (0, 0, 1), b = (1, 0, 0) | populations (1, 2) vs (2, 1): none; π(2) = 0, 2 permutations | true | none |
| 4.2(c) with α of infinite pins | I = [2], α = ℕ | infinitely many output bits each depending on p and x | false without the restriction | C03 |
| 4.2 Checks | p = {2} in [3]; squeeze_1 of 2 enabled valid calls | compact_p(2) = 0; weight 1 → 0 | true | none |
| 5.1(a) and its margin | r = 16, A = 13, K = sparse(I) | log₂(e^14·2197) = 20.20 + 11.10 = 31.30; left ≤ 2^(−480.7)·n³; m ≥ n/2^101 gives m³/3 ≥ 2^(−304.6)·n³; 13 < 15 = r − 1 | hypotheses of ExpanderGraphsPartII §3.3 hold | none |
| 5.1(b) | §2.1(1) at r = 16, A = 13 | 13·\|S′\| ≤ 3·\|S\|, so \|next(a)\| ≤ (3/13)\|a\| ≤ \|a\|/2 | true | none |
| 5.2 | R = ⌈log₂\|I\|⌉ + 1; A = 13 ≥ 32/3 | 2^R ≥ 2\|I\| > \|a\| | a_R = ∅; peeling clause applies | none |
| 6.1 | \|I\| ≥ 1; I = ∅ | \|a\|, \|b\| > \|I\|/2^256; (1 − 2^(−512))^(2^520·\|I\|) ≤ e^(−256\|I\|); 4^\|I\|·e^(−256\|I\|) < 1 (ln 4 = 1.386) | true | none |
| 6.2 Check | \|a\| ≠ \|b\| | no matching with domain a and range b | true | none |
| 7.1 Check | g ≥ 1 | w ≥ 2^(10^9); d ≥ 10^6·10^9 = 10^15 | true | none |
| 7.2 (b), (b⁺), Check | I = {0, 1}, x = z = {0}, t = 1, v = 0; K = ∅ | identity 1/2 > 1/4, transposition −1/2 ≤ 1/4; (b) bound 1; e^(−t) − 1 + t ≤ t²/2; m′ ≤ \|I\|; §5.3(2) at a = 0, b = 1 gives Σ_(i∈z_k)[σ(i) ∈ x_k] = \|σ⁻¹(x_k) ∩ z_k\| | true | none |
| 7.3 Check | \|I\| = 1 | y = u | true | none |
| 7.4 Check | B = t^k; k = 0 | 2t^k + (2k − 1)t^k = (2k + 1)t^k; one call at k = 0 | true | none |
| 7.5 route and Check | d ≥ 1024; D = 1 | t = 2^(d/128) ≥ 2^8; n = t^(128D) = t^k·b with k = 128(D − 1); 2^20·D ≥ 256(D − 1) + 1; 2 000 009 ≤ 10^15 | true | none |
| 8.2 Checks | idle call; rail price | 2.1(e) at distance 2M′ with capacity bits per axis gives 2M′·k·capacity; total 1 or 0 | true | none |
| 9.1(a) | the library's choice of base | h = 2^(h_F(1+m)) − m·h_F ≥ h_F; at least 2(m + 1) ≥ 4 vertices, since o, π_0^± are distinct (marks 0, ±M_F·e_0) | true | none |
| 9.2 (iii), Checks | the algebra | v·margin = w; sum = credit·(2vh + 2mv·h_F) + 2w + excess·rate₂; excess·rate₂ ≤ 12w/P^95 ≤ w; w ≥ s^105 ≥ r0 ≥ P^100 | true | none |
| 10.1 | alternating chain; k = 1, L = M_F = 1, diodes at ±e_0 | catalyst = 2k·M_F; probe ρ_a = √(‖μ(δ_a)‖² + 1); k·ρ_a ≤ k·L + η and 1 + k·L ≤ k·ρ_a + η give 1 ≤ 2η; √2 − 1 = 0.414, 2 − √2 = 0.586 | true | none |
| 10.2 Check | factor = 8(h + m·h_F)·D_M, M′ = M_F | both sides 16·k·M_F·(h + m·h_F)·D_M·b·w | true | none |
| 11.2 statement, Checks | \|I\| = 1, 3 | \|Σd_i\| ≤ 2^(⌈log₂\|I\|⌉ + a); (mix) at radius 1 costs 8k·⌈log₂\|I\|⌉; v = 4·src.w = 4·D_M·w | true | none |
| 12.1 Check | deal of (1, 1, 2, 5) into 2 columns | sums 3 and 6; 12 ≤ 9 + 10 = 19 | true | none |
| 13.1(a) route | d = h, t = 1 | volume/hop = G·P/(2^h·h·s^104) = G/s^108 ≥ s^32 ≥ s | true | none |
| 13.1 Check | dst = (1, 2, 0), src = (0, 0, 1); dst = (0, 0, 2) | sort dst = (2, 0, 1) = dst⁻¹; src sorted = (1, 0, 0); (0, 0, 2) ≠ id | true | none |
| 13.2 Check | i = 0, S | 10000·M·S = 10000·dp gives d = h; d = 2^S = s | true | none |
| 14.1(b) | R0 ≥ Φ(D_M) | r0 = 2^(R0) > R0 | true | none |
| 14.2 Check | k = 1 | (F_2) by ArithmeticTensorPricesPartII §8.4(d) at ℚ; (d), (e) empty | true | none |

## Citation check (sections cited from other roadmaps)

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1–0.6, 0.8, 0.9 | ArithmeticTensorProductFormulaPartIV §§1.1, 1.2, 2.1, 2.2, 3.1, 3.2, 5.1, 6.1, 7.1–7.3, 8.1, 10.1–10.3 | yes, head a9f7484 (headings 1.1–10.4 present) | yes | 8.1 states (S) and names 14.2(c) as its proof |
| 7.4, 12.1, 13.1 | ArithmeticTensorProductFormulaPartIV §4.2 | yes | yes | stable sorting (ii) with gate counts |
| 0.2 | ArithmeticTensorPrices §3.1 | yes, main | yes | P-closeness |
| 0.4, 1.1, 3.2, 4.2 | BooleanCircuitsAndBitArithmetic §§1.3, 1.4, 1.5, 2.1, 4.3, 7.2, 7.3 | yes, head 9cb6560 | yes | §1.5 has the bullet "Laws" |
| 0.5, 0.6, 2.1, 8.2 | ArithmeticTensorProductFormula §3.1 | yes, head f8019b2 | yes | views |
| 0.7, 0.9, 9.2, 10.1, 10.2, 14.2 | ArithmeticTensorPricesPartII §8.4 | yes, head 571f6d5 | yes | (a) laws, (d) the plane |
| 0.7, 0.8, 8.2, 10.1, 10.2, 14.2 | ArithmeticTensorProductFormulaPartIII §2.1 | yes, head 23a8442 | yes | flats and (F_d) |
| 5.1, 5.2 | ExpanderGraphsPartII §§2.1, 3.3 | yes, this branch (commit 69c3982) | yes | r = 16, A = 13 within the hypotheses |
| 7.2 | ChernoffBoundsForBoundedSums §§5.2, 5.3 | yes; §5.2 on main, §5.3 on this branch | yes | §5.3(2) at a = 0, b = 1 |

## Unresolved

- Nothing blocks.
- When ExpanderGraphsPartII and ChernoffBoundsForBoundedSums merge their supplier sections, the citations of §§2.1, 3.3 and 5.3 follow the ids the worker gives them.
- The plan file (`design/plan.json`) still lists BooleanCircuitsAndBitArithmetic §9 among the prerequisites of 7.4, 12.1 and 13.1, as the last repair noted. The README cites ArithmeticTensorProductFormulaPartIV §4.2 there.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Preamble: scope, the ten parts, statuses T1/T2 | Summary, Conventions | reworded: statuses as filed; the other parts as they state or plan |
| Preamble: owned elsewhere, Part IV Notation and §§1–3, 5–7, 8(S), 10 | 0.1–0.6, 0.8, 0.9; Conventions "Points and views" | cited: ArithmeticTensorProductFormulaPartIV §§1.1, 1.2, 2.1, 2.2, 3.1, 3.2, 5.1, 6.1, 7.1–7.3, 8.1, 10.1–10.3 and its Conventions; recalled with the notation here, clause labels kept |
| Preamble: owned elsewhere, Part IV §4 (stable sorting) | 7.4, 12.1, 13.1; contracts | cited: ArithmeticTensorProductFormulaPartIV §4.2(ii) |
| Preamble: owned elsewhere, Part V §§1(b), 1(vi), 2(e), 7(b), 7(iii) | 0.7 | moved: ArithmeticTensorProductFormulaPartV is neither on main nor in a pull request; frames, validity and the orientation class are stated here for the wire pseudometrics of dual-test prices over ℚ (the class 𝒞_ℚ) |
| Preamble: owned elsewhere, Part III §2; AP2 §8.4; Part I §3(a) | Conventions, 0.7; contracts | cited: ArithmeticTensorProductFormulaPartIII §2.1, ArithmeticTensorPricesPartII §8.4, ArithmeticTensorProductFormula §3.1 |
| Preamble: notation and abbreviations | throughout | reworded: full roadmap names; module paths with declaration names |
| §1 | 1.1 | same (finish named signed query list) |
| §2 | 2.1 | same |
| §3 | 3.1, 3.2 | same (score named tally) |
| §4 | 4.1, 4.2 | same; in (c) the payload set α is stated with finitely many pins, as in (a)(ii) (plain slip, see Doubts) |
| §5, with its two additions | 5.1, 5.2; ExpanderGraphsPartII §§2.1 and 3.3 | same for §5; the additions are written in the suppliers by the package (fabric named switchboard, toll named selection cost) |
| §6 | 6.1–6.3 | same |
| §7, with its addition | 7.1–7.5; ChernoffBoundsForBoundedSums §5.3 | same; the addition's filed (1) and (3) are §5.3 (1) and (2); its filed (2) is cited: Tau Ceti `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`. 7.2(b⁺) is added beside the filed (b) |
| §8 | 8.1, 8.2 | same (layout named catalyst placement) |
| §9 | 9.1, 9.2 | same |
| §10 | 10.1 (filed (c)), 10.2 ((a), (b)) | reworded: the pairing class is discharged by 6.3; the stamp and orientation classes stay hypotheses; statuses as filed |
| §11 | 11.1, 11.2 | same (stage named advance stage) |
| §12 | 12.1 | reworded: the pairing and radix classes are discharged by 6.3 and 7.5 |
| §13 | 13.1, 13.2 | same |
| §14 | 14.1, 14.2 | reworded as for §12; (e) added beside the filed (c) and (d) |
| Why it matters (end goal) | Summary, first two sentences | same end goal and chain, in the README's words |

No section is `corrected:` by a finding, and none is NOT CARRIED.

## Beyond the filed text

- The Checks of Layer 0, 7.2(b⁺) and 14.2(e), as in the accepted design.
- 10.1 as its own section (the filed §10(c)).
- The Conventions bullets "Words", "Clause labels" and "Formal statements".
- The supplier contract lines for ArithmeticTensorProductFormulaPartIV §4.2(ii) (with C_sort) and Mathlib `Tuple.eq_sort_iff'`.
- The Check-only needs of 0.6, 8.2 and 14.2.
- In this port: the restriction "with finitely many pins" in 4.2(c), and the needs lines of 5.1, 5.2 and 7.2 by section id.

## Doubts about the filed text

- **4.2(c), the filed §4(c).** It uses α without introducing it. I read it as the α of §4(a)(ii), "every encoded payload set α with finitely many pins", and state it so. This is a plain slip: with infinitely many pins the gate count fails (I = [2], α = ℕ).
- **7.2(b) is stated for 0 < t ≤ 1, as filed.** Its route works for every t ≥ 0, and (b⁺) covers every real t with the smaller constant 1/8. The hypothesis t ≤ 1 is unused and is kept as filed.
- **Carried over from the package.**
  - The T2 status of §7(d) rests on Speed/Radix/Step.lean, which the design read only through its repository page.
  - The strict A < r − 1 of the random-expander addition is stronger than its route needs.

  Both are kept as filed.
- **The formal development.** In this port I opened OAI26lib `Speed/Assemble.lean` at commit 25d68c0; its statuses agree with the README. The other locators were opened by the earlier stages, and I did not reopen them.

## Untrusted text

Nothing in the package, the filed text, the reports, the open heads or the fetched source asked for an action outside this job.


Pull request: #8092 (roadmap/arithmetic-tensor-product-formula-part-viii at 10aee75)

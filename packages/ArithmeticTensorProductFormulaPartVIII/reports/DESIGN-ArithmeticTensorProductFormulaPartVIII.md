# Design report: ArithmeticTensorProductFormulaPartVIII

Deliverables: `packages/ArithmeticTensorProductFormulaPartVIII/design/README.md`, `design/plan.json` (38 targets in 15 layers, 13 gaps), `sources.toml` (locators and `cited_for` updated to the design's section ids; no new source; `sources check`: 0 problems). Parent: ArithmeticTensorProductFormula. Baseline: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52, Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008 (content `lake-manifest.json`). No `needs-references.toml` is written: every text the design needs is readable.

## What the design covers

- **All fourteen filed sections are carried**, as Layers 1–14 (Layer k = filed §k), with their clause labels, their statements and their statuses (table under "Filed text"). This is the family's convention (Parts I and III), so the later parts' "§14(c)", "§6(d)" and "§7(e)" read as 14.2(c), 6.3(d) and 7.5(e); the Conventions say so in one bullet. Layers are named by their mathematics; inside a layer the sections follow the dependencies (for example 4.2 is stated "given the pairing class", as filed, and holds unconditionally after 6.3).
- **Layer 0 carries the shared objects** that the filing cites from ArithmeticTensorProductFormulaPartIV, ArithmeticTensorProductFormulaPartV and ArithmeticTensorProductFormulaPartIII (next section).
- **The three filed additions** are written out in full under "Exact supplier contracts" as sections the package adds: ExpanderGraphsPartII §2.1 (unique neighbours and peeling, end of its Layer 2), ExpanderGraphsPartII §3.3 (unbalanced random bipartite expanders, end of its Layer 3), ChernoffBoundsForBoundedSums §5.3 (sub-Gaussian and permutation forms of sampling without replacement, end of its Layer 5). Clause (2) of the CB addition is Tau Ceti `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding` (read at the pin, Probability/Exchangeability/PermutedPopulation.lean), so it is cited, not planned. On *Needs:* lines the additions are cited in the layer form ("ExpanderGraphsPartII Layer 3 (…: the section this roadmap adds at the end of that layer)"), as Part III's design does, because the section check refuses an id the supplier's README does not have yet; the exact ids stand in the routes and the contracts.
- **End goal.** The Summary opens with the filed "Why it matters": the three end-goal roadmaps by the names the filing gives (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness; all three are open roadmap pull requests, and Part I's README at its head uses the same names), with Part III (arithmetic statements from a flat) and Part IX (the induction) between.
- **Headlines.** Colour pairing (6.3), exact radix reduction (7.5), speed at a scale (14.1), the speed class given the stamp and orientation classes (14.2). No Suggested.lean is written at this stage (the deliverables do not include one); the README backticks no name of its own.

## Decisions

1. **Parts IV and V are not suppliers.** Neither is on main, in a pull request or in the merge order (`merge-order/ORDER.txt` lists Part I, Part II, Part III, ArithmeticTensorPricesPartII and BooleanCircuitsAndBitArithmetic, not Parts IV–X); the brief's list of what this roadmap may consume does not contain them. A scratch skeleton citing them on a *Needs:* line gave "UNRESOLVED: … ArithmeticTensorProductFormulaPartIV §3.1: no roadmap has that name" (and the same for Part V and Part III). Following the brief (a filed citation the section check refuses is recorded as a supplier gap; a statement whose owner is not a roadmap on main is planned here, in a section that says where it belongs; a notion needed from a later roadmap moves down), the objects this roadmap needs from them are stated in Layer 0, each section naming its home. Only what Layers 1–14 use is moved: Part IV §§1, 2(a)–(b), 3(a)–(b), 5 (with (i)), the objects of §§6(a)–(b) and 7(b) used here, 7(a), 7(c), 8(S) and 10(a)–(f); Part V's frames, validity for 𝒞_ℚ (written directly for dual-test prices over ℚ on every set, as the library's `Frame.Valid` quantifies) and the statement of the orientation class. Not moved: Part IV's cost rules (§3(c); the gate counts that rest on them keep status T2), its sorting section (§4; the routes cite BooleanCircuitsAndBitArithmetic §§9.1–9.2, which Part IV's own triage makes the owner of stable sorting, G2 there), soundness (§5(ii)), commands, plans, prepared networks, Feedback, Trip, deployment, and the proofs of the stamp and orientation classes.
2. **The stamp class and the orientation class stay hypotheses**, as filed (§10 "assume … the stamp class … and the orientation class", §14(c)–(d)). The triage's G1 (discharge them by citing Part IV §10 and Part V F6(iii)) cannot be applied without citing those parts; it would also have strengthened filed statements. The pairing and radix classes are discharged by this roadmap's own 6.3 and 7.5, as the filing itself says ("proved in §§6, 7").
3. **Part III's (F_d)** is written out in one line in 0.7 from ArithmeticTensorPricesPartII §8.4 (gap `flats-statement`). Part III is earlier in the merge order, but it is neither on main nor in a pull request, and the section check refuses "ArithmeticTensorProductFormulaPartIII §2.1" on a *Needs:* line. Scope and ownership names Part III 2.1 as the owner and says 0.7 develops nothing of it (no pull-back lemma, no planar corollary). When Part III reaches a pull request, the line becomes a citation.
4. **Generality added (triage G2, G4):** 14.2(e), the speed theorem from not (F_(k+1)) for every k ≥ 1 given the two classes, beside the filed (c) (k ≥ 2) and (d) (frame form); 7.2(b⁺), discrepancy for every real t with t²·|I|/8, beside the filed (b) (0 < t ≤ 1, t²·|I|/2), which follows. The filed route of (b) through ChernoffBoundsForBoundedSums §5.2 is kept as its own route (it is complete: e^(−t) − 1 + t ≤ t²/2 for t ≥ 0 and m′ ≤ |I|), so (b) is T1 without the addition.
5. **Names (triage C5).** Catalyst placement (library Layout), tally (Score), catalyst box (Box), tick fee (toll), switchboard (Fabric), mixing permutation (Mixer), signed query list (Finish), advance stage (Stage); the Conventions list them with the library names. Predicates (Near, Balance, Paid, Side, Twin, Contract, Boxed, Speed) keep their names.
6. **Citations.** "G2" is BooleanCircuitsAndBitArithmetic §§1.3, 1.4, 1.5, 2.1 (with 4.3, 7.2, 7.3 for encodings and 9.1–9.2 for sorting); EG2 and CB are cited by their full names; ATG by printed numbers and pages, never by line of build/main.tex; the library by module path and declaration name, never by line.

## Notions moved down

| Section | Notion | Filed owner | Why here |
| --- | --- | --- | --- |
| 0.1 | scales, Large_k, conjunction, existence | Part IV §1 | Part IV not citable (not on main, no pull request, not in the merge order) |
| 0.2 | closeness of rationals and its rules | Part IV §2(a) | same |
| 0.3 | balance certificates, cut, rules, meaning | Part IV §2(b) | same |
| 0.4 | encodings, Gates, Checks, permutation calls, Tagged | Part IV §3(a)–(b) | same |
| 0.5 | paid functions (eight rules, derived rules) | Part IV §5 | same |
| 0.6 | pages, slots, sockets, settings, inputs, workers, taggable workers, partitions, socket and rail views, return rail | Part IV Notation, §§6(a)–(b), 7(b) | same |
| 0.7 | (F_d); frames, rows, pairs, chains, η-validity; the orientation class (statement) | Part III §2; Part V §§1(b), 7(b), 7(iii) | Part V not citable; Part III refused by the section check |
| 0.8 | fast forms, Speed, the speed class (statement) | Part IV §§7(a), 7(c), 8(S) | Part IV not citable |
| 0.9 | markets, requests, quotes, keys, forms, soundness, Offers, the stamp class (statement) | Part IV §10 | same |

When Parts IV and V are designed, their designs find these sections earlier in the merge order and cite them (this roadmap's Scope says so); if Part IV's design is accepted first, the intake can instead re-point these sections to Part IV. Either way the objects have one owner. This is a decision for the maintainers; the README states the ownership as the merge-order rules give it.

## Proposed Part IIs

None.

## Gaps

| slug | needed by | supplier | section | why |
| --- | --- | --- | --- | --- |
| specification-scales-and-largeness | 0.1, 0.8, 3.1, 8.1, 14.1 | this roadmap | §0.1 | filed citation of Part IV §1 refused |
| specification-closeness | 0.2, 3.1, 11.2, 12.1, 13.2 | this roadmap | §0.2 | filed citation of Part IV §2(a) refused |
| specification-balance-certificates | 0.3, 3.1, 0.9 | this roadmap | §0.3 | filed citation of Part IV §2(b) refused |
| specification-calls-and-circuits | 0.4, 1.1, 4.1, 7.1 | this roadmap | §0.4 | filed citation of Part IV §3 refused |
| specification-paid-functions | 0.5, 2.1, 8.2, 11.2 | this roadmap | §0.5 | filed citation of Part IV §5 refused |
| specification-objects-at-a-scale | 0.6, 8.2, 11.1, 13.1 | this roadmap | §0.6 | filed citations of Part IV §§6–7 refused |
| specification-fast-forms-and-speed | 0.8, 13.1, 14.1, 14.2 | this roadmap | §0.8 | filed citations of Part IV §§7, 8(S) refused |
| specification-stamps | 0.9, 9.1, 9.2, 10.2 | this roadmap | §0.9 | filed citation of Part IV §10 refused |
| specification-frames-and-orientation | 0.7, 9.1, 10.1, 10.2 | this roadmap | §0.7 | filed citations of Part V §§1(b), 7(b), 7(iii) refused |
| flats-statement | 0.7, 10.1, 10.2, 14.2 | this roadmap | §0.7 | filed citation of Part III §2 refused by the section check |
| unique-neighbours-and-peeling | 5.1, 5.2 | ExpanderGraphsPartII | Layer 2 (new §2.1) | filed addition |
| unbalanced-random-bipartite-expanders | 5.1 | ExpanderGraphsPartII | Layer 3 (new §3.3) | filed addition |
| sub-gaussian-sampling-without-replacement | 7.2 | ChernoffBoundsForBoundedSums | Layer 5 (new §5.3) | filed addition |

The three supplier additions cite only their own roadmap, Mathlib and Tau Ceti, so they close no cycle. ExpanderGraphsPartII's Layer 2 has no numbered section, so §2.1 is its first; its Layer 3 has 3.1 and 3.2; ChernoffBoundsForBoundedSums's Layer 5 has 5.1 and 5.2. No board package plans an addition to either roadmap (grep of every `target.md`, design README and `additions.json` under `packages/` for "ExpanderGraphsPartII §", "ExpanderGraphsPartII Layer" and "ChernoffBoundsForBoundedSums §5.3": only this package's `filed.md`). `roadmaps overlaps` for both: no open pull request changes them, and none of their ids is dropped.

## Ownership against open pull requests and the board

`roadmaps grep -i` over the README and Suggested.lean of every roadmap on main and of the 433 open roadmap pull requests at their heads (index of 2026-12-22):
- no match: "permutation call", "guess-and-check", "balance certificate", "return rail", "catalyst", "taggable", "columnsort";
- "unique.neighbo": ExpanderWalksAndCodes (open) lists unique-neighbour codes as outside its scope; the other hits are matchings and graph remarks (MatchingTheory, MatchingPolynomial, McKaySkewGroup, CountableStructureSpacesPartII);
- "lossless": out-of-scope lines of ExpanderWalksAndCodes and ExpanderConstructions; the rest is source coding;
- "sub-?gaussian": SelfAffineCarpets and others use Hoeffding's lemma for independent sums; none treats sampling without replacement;
- "without replacement": ChernoffBoundsForBoundedSums Layer 5, Completed/Exchangeability and FiniteSamplingDiscrepancy (main), which bounds the total-variation distance between sampling with and without replacement, not moment generating functions; no owner of the CB addition;
- "radix": a radix-2 FFT remark (StructuredBlockOperators) and unrelated hits.

Pinned libraries: neither Mathlib nor Tau Ceti has a unique-neighbour or vertex-expansion statement (grep "uniqueNeighbo", "vertexExpan", "VertexExpan": none), nor a moment-generating-function bound for sampling without replacement (the PopulationSampling and Exchangeability files of Tau Ceti have laws, means, variances and total-variation bounds; grep "mgf", "Subgaussian" there: none). Tau Ceti's Hoeffding files concern independent sums.

The 77 open roadmap pull requests listed for this job include none of the family's Parts II–X; the triage compared the board's targets (Parts IV–VII and IX, ControlledPermutationNetworks, NoPatchRuleByDiagonalizationPartIV/PartV, ActivationOfProjectedProducts) and found no other owner; I re-read Part IV's and Part V's triages (`packages/ArithmeticTensorProductFormulaPartIV/target.md`, `packages/ArithmeticTensorProductFormulaPartV/target.md`) for the objects moved down. No declaration name of a readable roadmap is reused (there is no Suggested.lean).

## Overlaps

- `roadmaps overlaps ArithmeticTensorProductFormulaPartVIII`: no such roadmap on main or in a pull request (new roadmap).
- ExpanderGraphsPartII, ChernoffBoundsForBoundedSums: no open pull request changes them; no cited id dropped.
- ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII and BooleanCircuitsAndBitArithmetic (`roadmaps overlaps` on each): no other open pull request changes them, no id they cite is dropped or defined only by an open revision, and no id they add is added by another pull request or board package. So the ids this roadmap cites in them (ArithmeticTensorProductFormula §3.1; ArithmeticTensorPricesPartII §8.4; BooleanCircuitsAndBitArithmetic §§1.3, 1.4, 1.5, 2.1, 4.3, 7.2, 7.3, 9.1, 9.2) are stable at their heads.
- The section check read the three cited roadmaps that are pull requests at their heads: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560), ArithmeticTensorProductFormula (#7719 at d367250), ArithmeticTensorPricesPartII (#6991 at 571f6d5). I read §3.1 of the first, §8.4 of the second and §§1.1–1.5, 2.1, 7.2–7.3 and 9.1–9.3 of the third at those heads.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.1 Large_k (i), (ii) | k = 0; Q = "dS ≥ 2^(R0)" | no scale of dimension 0, so Large_0(False) holds; Q holds with threshold 2^(R0); with uniform thresholds, M = g, R0 = g² = 10^36, R = g·R0, dS = g²·R0 = 10^72 < 2^(10^36) | (ii) needs k ≥ 1 (kept); Q separates the nested reading from a uniform one | two Checks added |
| 0.2 (i) precision 0 | x = 1/3, y = 0 | d = 0: |1/3| ≤ 1 | every pair is 0-close | Check |
| 0.2 (v) transitivity | z = 1: 0, 1/2, 1 | 0 ≈_1 1/2, 1/2 ≈_1 1; for 0 vs 1: d = 0 gives 1 > 1/2, d = −1 gives 1 > 1/2 | strict r < min(m, n) needed; 0 ≈_0 1 | Check |
| 0.2 (vi) far | a = 3 (2 bits), n = 1, i = ±3 | 2^(−3)·3 = 0.375 ≤ 0.5; 2^3·3 = 24 ∈ 2ℤ | holds both signs | none |
| 0.2 (ii) sums | |I| = 3, z = 5, z′ = 3 | errors 3·2^(−5) = 0.09375 ≤ 2^(−3) = 0.125 | holds | none |
| 0.3 (i) cut | f = 1, lo = 5, hi = 0, L = 1 | low clause at t(l) = 2^(c+l) forces m ≥ 5; cut at b = 4 allows only z = 0; 1 ≈_0 0 true, 1 not 1-close (|1 − 2d| ≥ 1 > 1/2) | consistent | Check |
| 0.3 (vii) meaning | f = (1, −1), lo = (0, 1), hi = 0, L = 1 | Σ_l 2^l·|F_l| = 1 + 2 = 3 ≤ 2^m iff m ≥ 2; direct low test: |t(0) − t(1)| ≤ 3·2^c ≤ 2^(c+2) | both directions agree at m = 2 | none |
| 0.4 calls | n = 2, w = 1; 3-cycle dst, src = (0, 0, 1) | 2!·2^2 = 8 valid of 4·4·4 = 64; valid tgt (1, 0, 0), the reading tgt = src∘dst gives (0, 1, 0) | direction of dst pinned | two Checks |
| 0.4 Checks | f = 1/2 | a sum of signs is an integer | non-example | Check |
| 0.5 negative cost | induction on the eight rules | (here) concludes cost 0; (mono), (mul), (wires), (mix), (place) conclude a negative cost only from a negative premise; (zero) concludes it for f = 0 alone | only f = 0 | Check |
| 0.5 wire | |Y| = 2^E, q = −p unit | ‖p − q‖·⌈log₂|Y|⌉ = 2E | full price 2kE for k axes (0.8) | Checks |
| 0.6 return rail | k = 1, A = {0, 1} | ret = 1 on 2 of 4; direct price 2·1 = 2 | holds | Check |
| 0.7 validity | zero price, k = 1, h_F = M_F = L = 1, η = 0; k = 0 | (edge): 0 ≤ 4 − 1 + 0 = 3; (chain): 0 ≤ 4m + 1; k = 0: no tip, (edge) fails | k ≥ 1 needed for the Check | Check states k ≥ 1 |
| 0.9 soundness | D empty, μ = 0 | mass 0, ask = 1, zero key ticket 1, charge 0 ≤ z + B | holds | Check |
| 1.1 (b) sum identity | I = {1, 2}, K = {κ, κ′}, weights (1, 0) and (−1, 1), σ = 1 | Σ_u = 1·(−1) + 1·1 + 0·(−1) + 0·1 = 0 = (1 + 0)·(−1 + 1) | holds | none |
| 1.1 (c) | list over [2]: sign −1, slot 0 disabled, slot 1 invalid | weight 0, visits 1; resize_1 product 1 ≠ 0 | hypothesis needed | Check |
| 1.1 disabled slots | padding a valid list from 2 to 3 slots | product 1; with "disabled = invalid" 0 | pins the convention | Check |
| 2.1 (e) | |Y| = 1 and 3 | fees 0 and 2·‖p − q‖ (⌈log₂ 3⌉ = 2, not 1.585) | holds | Check |
| 3.1 (b′) | exponent bookkeeping | 10^9 + 10^5 + 5·10^8 = 1 500 100 000 < 3·10^9; z + 1 + m ≤ r0^(5·10^8)(b + 1) + 1 ≤ L1·(b + 1) | holds | Check |
| 3.2 (c′) fees | r0 = 2, hop = 10, ticks 3 and 5, rooms 1 and 2 | −4 + (−10) = −14 = 2·8 − 10·3 | holds | Check |
| 4.1 pairing class | a = (1, 1, 0), b = (1, 0, 0); a = (0, 0, 1), b = (1, 0, 0) | populations 2 ≠ 1: no π; π(2) = 0 forced, 2 permutations | hypothesis (equal populations) needed | Check |
| 4.2 (d) squeeze | sign 1, two enabled valid calls, k = 1 | weight 1 → 0 | hypothesis needed | Check |
| 5.1 (a) | r = 16, A = 13, K = sparse(I) | log₂(e^14·2197) = 31.30; left ≤ 2^(−480.7)·n³, right ≥ 2^(−304.6)·n³; 13 < 15 = r − 1 | holds; K = 0 and |I| < 2^100 vacuous | Checks |
| 5.1 (b) | A2 at r = 16, A = 13 | (r − A)/A = 3/13 ≤ 1/2 | holds | none |
| 5.2 (c) | |a| = 1 with sixteen edges at one image | no private edge; excluded by |f({i} × [16])| ≥ 13 when sparse(I) ≥ 1 | fan condition needed | Check |
| EG2 §2.1 (1), (2) | r = 2, A = 1: one vertex with two parallel edges; two vertices on the same two right vertices | |N(S)| + |N(S′)| = 2 = r·|S| (equality); S′ = S, peeling stalls at A = r/2 | (1) sharp; A ≥ 2r/3 needed in (2) | Checks |
| EG2 §3.3 | n = K = 1, m = 16, r = 4, A = 2 | hypothesis e³·4 = 80.3 ≤ 256/3 = 85.3; union bound 0.314; true failure 16/16^4 = 2^(−12) | holds; AK = 2 < 16 | Check |
| EG2 §3.3 vs §3.1 | A = r − 2 | hypothesis asks K ≤ n/(3e^(r−1)(r − 2)²), against §3.1's n/(e³r⁴) | §3.1 not a case | Check; both kept |
| 6.1 (a) | counting | (1 − 2^(−512))^(2^520|I|) ≤ e^(−256|I|); 4^|I| = e^(1.386|I|) | holds; I = ∅ vacuous | Check |
| 6.2 (c) | |a| ≠ |b| | no matching with domain a and range b | hypothesis needed | Check |
| 7.2 (b⁺), (b) | I = {0, 1}, x = z = {0}, t = 1, v = 0 | identity: t·gap = 1/2 > 1/4; swap: −1/2 ≤ 1/4; with (b)'s bound 1 both pass | "some σ" is right, "every σ" false | Check |
| 7.2 (b) route | t ∈ [0, 1] | e^(−t) − 1 + t ≤ t²/2 (at t = 1: 0.368 ≤ 0.5); m′ ≤ |I| | filed route complete from CB §5.2 | status T1 kept |
| CB §5.3 (1) | population (1, 0), one draw; ι = κ | cosh(t/2) ≤ e^(t²/8) (t = 1: 1.1276 ≤ 1.1331); full sample: left side 1 | holds; no finite-population correction claimed | Checks |
| 7.3 (c) | |I| = 1 | y and u sorted rearrangements of one multiset: no mismatch | holds | Check |
| 7.4 (d) counts | B = t^k | 2t^k + (2k − 1)t^k = (2k + 1)t^k; k = 0: one call | holds | Check |
| 7.5 (e) | D ≥ 1 | 2^20·D ≥ 256(D − 1) + 1; 2·10^6·(1 + 128(D − 1)) + 9 ≤ 10^15·D (D = 1: 2 000 009); d ≥ 10^15 forces 128 | d | holds | Checks |
| 8.2 (price) | direct rail at contacts ±M′e_i | 2M′·capacity per axis by 2.1(e), k axes: 2M′·k·capacity | leading term pinned | Check |
| 9.2 (ii) colours | m = 2, lot = 5, bridge width 23 | C = ⌊23/10⌋ + 1 = 3; m·C·lot = 30 ≤ 23 + 10 = 33 | the per-tip bound behind Σ_a m·C_K(a)·lot ≤ marked + 2k·m·lot | none |
| 9.2 (iii) | margin and excess | v·margin(M) = 4D_M·w/(4D_M) = w; excess·rate₂ ≤ 2P·(w/P^100)·6P⁴ = 12w/P^95 ≤ w | holds | Check |
| 9.2 lot | data at a scale | w ≥ s^105 ≥ r0 ≥ P^100, so lot ≥ 1 (no division by 0 in C_K) | junk value excluded | Check |
| 10.1 (c) | k = 1, L = M_F = 1, diodes at ±e_0 | ρ = √2 = 1.414; (chain): η ≥ 0.414; (edge): η ≥ 0.586; general: 1 + kL ≤ kρ + η ≤ kL + 2η | holds (1 ≤ 2η) | Check |
| 10.2 placement | factor = 8(h + m·h_F)·D_M, M′ = M_F | 2M′·k·capacity = 16k·M_F(h + m·h_F)·D_M·b·w = credit·b·(2vh + 2mvh_F) | identity holds | Check |
| 11.2 savings | |I| = 1, 3 | ⌈log₂ 1⌉ = 0; ⌈log₂ 3⌉ = 2: two bits, gap 16k | holds | Check (corrected from "one bit") |
| 11.2 stage focus | src.d = D_M·dst.d | src.w = D_M·dst.w, v = 4·src.w = 4D_M·w | consistent with 8.1 | Check |
| 12.1 deal | (1, 1, 2, 5) into 2 columns | sums 3 and 6; 2·6 = 12 ≤ 9 + 10 = 19 | holds | Check |
| 13.1 (b) sorting | dst = 3-cycle, src = (0, 0, 1); dst = (0, 0, 2) | sort(dst) = dst⁻¹ = (2, 0, 1); dst sorted = identity; src sorted = (1, 0, 0), the valid target of 0.4; (0, 0, 2) sorts to itself ≠ identity | validity test correct both ways | Check |
| 13.2 (c) | i = 0, i = S | S + S(10000M − 1) = 10000·dp, d = p^10000 = h; d = 2^S = s | ends match 13.1 | Check |
| 14.1 (b) | any M | R0 ≥ Φ(D_M) gives r0 = 2^R0 > R0 | holds at every k | none |
| 14.2 (e), (d) | k = 1 | (F_2) by ArithmeticTensorPricesPartII §8.4(d) at ℚ: hypothesis of (e) false; (d) empty by 10.1 (margin ≤ 1/4 < 1/2) | vacuous at k = 1 | Check |

Context, generality, vacuity:
- *Context.* There is no Suggested.lean at this stage, so no variable block to check; every statement carries its hypotheses in its sentence (k ≥ 1 in 10.2 and 14.2; the two classes as hypotheses in 10.2, 14.2(c)–(e) and the box class).
- *Generality.* The README's generality is the library's: closeness, balance and paid functions over ℚ; frames against every dual-test price over ℚ on every set (the library's `Frame.Valid` quantifies over every type S); the speed theorem at every scale. 7.2(b⁺) and 14.2(e) are the general forms added beside the filed ones.
- *Vacuity.* 10.2, 14.2 and the box class have hypotheses with no instance given (F_d) for every d (Part IX) and none at k = 1 by the plane; the README says so in Conventions, 10.2 and 14.2. 12.1, 13.2 and 14.1 are implications whose hypothesis (a catalyst box, Boxed(c)) is not known to be satisfiable outside that argument; Layers 1–7 and 13.1 are unconditional and their Checks have small instances.
- *Unused hypotheses.* 10.2(a) carries the orientation class as filed; the library uses it only to produce the frame of each base (Box/Market.lean has_base), so (a) holds without it. The README records this as a remark and keeps the filed statement.
- *Duplication by object.* Checked above (Mathlib, Tau Ceti, roadmaps).

## Sources

- Read for this design (sources cache, all at commit 25d68c0 of the authors' repository): the library files Scale, Near, Balance, CheckSpec, Paid, SpeedSpec, TripSpec, StampSpec, Goal, Euc/Frame, Speed/Run, Speed/Common, Speed/RadixSpec, Speed/BoxSpec, Speed/Hide, Speed/Twin, Speed/Box/Market (statements and the proofs of has_base and data_large), Speed/Assemble (the triage had read the others). Key witnesses: `Frame.Valid` quantifies over every S and every price over ℚ on it (OAI26lib, Euc/Frame.lean); `FrameAPI` and `has_base` (the only use of the orientation class); `Scale` has k ≥ 1; `Paid`'s eight constructors; `Sound` and `Offers` as stated in 0.9.
- ATG pages re-checked against the running heads of the extraction: Lemma 5.10 and Corollary 5.11 on p. 17 (ATG line 806, 846; page marker at line 800), Section 9 on p. 34 (line 1688), Theorem 9.1 on p. 35 (line 1775), Section 9.2 on p. 37 (line 1831), Section 11 on p. 50 (line 2540), Lemma 14.1 on p. 65 (line 3281). The other ATG and EU locators are the triage's, checked there.
- Not readable: Speed/Radix/Step.lean (the sources service returned no document, as for the triage); its locators (frame, run, run_verify) stand as filed, and 7.4 says "not read". Files the filing reads only by statement (Bank, Coin, Greedy, Fabric, FeedbackSpec, the Box files other than Market, Quote and Orders, and the Assemble files other than those named above) were not re-read here; the README cites them as the filing does.
- No book or paper is needed; no `needs-references.toml`.

## Gate output

Dependency check (`gate --candidate … --only ArithmeticTensorProductFormulaPartVIII`), on the final README (an earlier run against a larger index printed 75 roadmaps and 266 edges, also with 0 problems; no UPWARD, CYCLE or moved line in either):

```text
candidate: ArithmeticTensorProductFormulaPartVIII is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 73 roadmaps, 261 edges, 0 problem(s)
```

Section check (`gate --sections … --name ArithmeticTensorProductFormulaPartVIII`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormula (#7719 at d367250); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 4dd1b4789afe (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` lists four leads, all expected: the prose mention of "ArithmeticTensorProductFormulaPartIII, Layer 2" in 0.7 (the home of (F_d); not on a *Needs:* line) and the three planned additions ExpanderGraphsPartII §2.1, ExpanderGraphsPartII §3.3 and ChernoffBoundsForBoundedSums §5.3. No Lean name is found nowhere; I checked every backticked Mathlib and Tau Ceti name at the pins (`Nat.le_pow_clog`, `Nat.choose_le_pow_div`, `Real.one_sub_le_exp_neg`, `ProbabilityTheory.iIndepFun.mgf_sum`, `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`, `Tuple.sort`, `Tuple.eq_sort_iff`, `Tuple.isStable_sort`, `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`, `TauCeti.Probability.sampleWithoutReplacement` and the rest).

## Filed text

| Filed section | Where | Row |
| --- | --- | --- |
| Scope, statuses, Notation | Summary, Conventions | reworded: status words as filed; abbreviations G2/EG2/CB/AP2 written as roadmap names; file:line locators as module paths and declaration names; ATG lines as printed numbers and pages |
| Owned elsewhere: Part IV §§1–7, 8(S), 10 | 0.1–0.6, 0.8, 0.9 | moved: the citation is refused by the section check (Part IV is not on main, in a pull request or in the merge order); planned here as gaps `specification-*`, each section naming Part IV as the home; Part IV §4(ii) cited as BooleanCircuitsAndBitArithmetic §§9.1–9.2; §3(c) not restated (gate counts T2) |
| Owned elsewhere: Part V §§1(b), 1(vi), 2(e), 7(b), 7(iii) | 0.7 | moved: refused for the same reason; validity written for the wire pseudometrics of dual-test prices over ℚ on every set, which is 𝒞_ℚ by Part V §1(vi); the orientation class a statement |
| Owned elsewhere: Part III §2 | 0.7 (one line) | moved: refused by the section check (Part III is in the merge order but not on main or in a pull request); gap `flats-statement` |
| Owned elsewhere: Part I §3(a); AP2 §8.4 | ArithmeticTensorProductFormula §3.1; ArithmeticTensorPricesPartII §8.4 | cited: Part I's 3.1 is its accepted numbering of §3(a) |
| §1 | 1.1 | same (finish renamed signed query list) |
| §2 | 2.1 | same |
| §3 | 3.1 ((a), (a′), (b′)), 3.2 ((b), (c), (c′), (d′)) | same (score renamed tally) |
| §4 | 4.1 ((a)), 4.2 ((b)–(d), given (a)) | same; the unconditional form after 6.3 is said there |
| §5 with the additions to EG2 §3.1 and EG2 Layer 2 | 5.1 ((a), (b)), 5.2 ((c)); additions ExpanderGraphsPartII §3.3 and §2.1 | same (fabric renamed switchboard, toll selection cost); additions carried as filed, as planned supplier sections |
| §6 | 6.1 ((a)), 6.2 ((b), (c)), 6.3 ((d)) | same |
| §7 with the addition to CB Layer 5 | 7.1–7.5; addition ChernoffBoundsForBoundedSums §5.3 | same; (b⁺) added beside (b) (Beyond); clause (2) of the addition cited: Tau Ceti `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding` |
| §8 | 8.1 ((a)), 8.2 ((b), (c)) | same (layout renamed catalyst placement, box catalyst box) |
| §9 | 9.1 ((a), (b)), 9.2 ((c), (i)–(iv)) | same |
| §10 | 10.1 ((c)), 10.2 ((a), (b)) | reworded: "assume the pairing class" is discharged by 6.3, as the filing says (§4(a); §6); the stamp and orientation classes stay hypotheses |
| §11 | 11.1 ((a), (b)), 11.2 ((c)–(e), statement) | same (stage renamed advance stage) |
| §12 | 12.1 | reworded: the pairing and radix classes are discharged by 6.3 and 7.5 |
| §13 | 13.1 ((a), (b)), 13.2 ((c)) | same |
| §14 | 14.1 ((a), (b)), 14.2 ((c), (d)) | reworded as §12; (e) added (Beyond) |
| Why it matters (end goal) | Summary, first two sentences | same end goal, in the README's words |

## Beyond the filed text

- Layer 0 as a whole: the filed text cites these objects; their statements here follow the filings of Parts IV and V and the library, with Checks added (dimension 0 and dependent thresholds; precision 0 and transitivity; valid calls counted and the direction of dst; negative costs and the wire; the zero price against a frame; the full price; the empty request).
- 7.2(b⁺) (every real t, t²·|I|/8) and 14.2(e) (k ≥ 1), triage G4 and G2.
- The remark that 10.2(a) does not use the orientation class (library: has_base is its only use).
- The comparison of 0.2 with ArithmeticTensorPrices §3.1 (main), read at main: P-closeness of complex numbers with symmetry, monotonicity and the sum of two.
- All Checks of Layers 1–14 and of the three additions (computed values in the table above).
- The witnesses of the additions: the equality case and the stalling example of ExpanderGraphsPartII §2.1; the n = K = 1, m = 16 instance of §3.3 and its comparison with §3.1; the cosh instance of ChernoffBoundsForBoundedSums §5.3.

## Doubts about the filed text

- None on the mathematics. Every filed statement I recomputed holds as filed (table above); §10(c) and the arithmetic of §§3(b′), 5(a), 6(a), 7(e), 9(iii) and 13(c) were redone in full.
- The status of §7(d) rests on Speed/Radix/Step.lean, which neither the triage nor this design could open; the status T2 stays as filed.
- The filed statement of §10(a) carries the orientation class among its standing assumptions while its library route needs it only through has_base; kept as filed (remark in 10.2).

## Untrusted text

The filed text, the other parts' filings and triages, the cited READMEs and the library files were read as data. None contained instructions addressed to this job; nothing suspicious to report.

# Report: TARGET-PressureLawsAndTaggedPacketsPartIX (triage, run 1, 2026-12-22)

**Verdict: part-ii.** Name PressureLawsAndTaggedPacketsPartIX (as suggested), Base PressureLawsAndTaggedPackets. No merge, not a duplicate. No references request: every text the design needs was read legally through the sources service.

Deliverables: `packages/PressureLawsAndTaggedPacketsPartIX/target.md`, `packages/PressureLawsAndTaggedPacketsPartIX/sources.toml`, this report.

## What I read

- **The filed text**, `packages/PressureLawsAndTaggedPacketsPartIX/filed.md`, whole. I compared it with board issue #40990 as it stands: the statement field is identical, apart from a trailing newline, to the issue's visible text and to the form recorded in its job block. The worker's note that "the board's record of its form differs" concerns only that whitespace.
- **The sibling filings, whole**, from their board issues: Part VII (#40973), Part VIII (#40984), Part X (#40992), and Parts XI and XII (#40995, #40999) for mentions of this part.
- **The sibling briefs**: Part V (`packages/PressureLawsAndTaggedPacketsPartV/target.md`, board main) and Part VI (the triage commit on the worker's branch `chris-x24/TARGET-PressureLawsAndTaggedPacketsPartVI`).
- **Part I's README** at roadmap pull request #7656 (`roadmaps show PressureLawsAndTaggedPackets`), for its ids.
- **The manuscript** OAI26RHE (paper.pdf at 25d68c0) and **the library** OAI26lib (18 modules at 25d68c0), both through the sources service.

## Ownership and consolidation

**Searches** (`roadmaps grep -i --fixed`, on main and at every open roadmap head):

| Pattern | Result |
| --- | --- |
| token lemma | no match |
| triform | no match |
| response table | no match |
| product of games | no match |
| perturbation gate | no match |
| width potential | no match |
| strong induction over | no match |
| allocation of tokens | no match |
| Vocabulary | 870 hits, all the English word (no predicate on finite sets of values) |
| folio | about 200 hits, all inside "portfolio" |

**Board.** `grep` over every `packages/*/target.md`, `filed.md` and `README.md` for token lemma, triform, response table, perturbation gate, Lemma 3.121, Lemma 3.138, tokError and the seven library files: only the PressureLawsAndTaggedPackets family (the list of the twelve subjects in Parts II–IV; Part I's and Part V's locators of Lemma 3.121). `gh search issues` on the open board issues for "token lemma", Tokens.lean, Vocabulary.lean, Perturb.lean, Correction.lean, "response table", triform and "Lemma 3.121": besides this family, the hits were
- SimultaneousFeasibilityOfPrices Parts I–IV (#41540–#41543) and NoPatchRuleByDiagonalizationPartX (#40922): the words "token" and "lemma" separately; their tokens are other objects;
- HyperfiniteLengthCategoriesPartV (#41556): `Ri/Tokens.lean`, another folder of the library (the selection oracle);
- the design ArithmeticTensorProductFormulaPartV (#42071): `T/Parity/Correction.lean`, another folder.

None states corrections against a folio, allocations, the width potential, the token lemma, vocabularies or the lane transaction.

**Inside the family.** Part X's filing cites this part at §§6(a), 6(c), 9(c), 9(e), 10(a)–(b), 10(e) and 11(d) and states none of them (its §5(f) builds chords on "the lane upshot of Part IX §10(b)"; its §8(b) applies §11(d); its §11 step (2) takes the reserve and step (5) the response table). Part VIII names this part as the consumer of its §§1, 5–8 (the correction step and the token lemma). Part VII names this part as the consumer of its §§10–11 (prefix fuel and the integral transaction). Parts XI and XII mention it only in the list of subjects. So the twelve filings split the gate calculus without overlap here.

**Part XII.** Its filing says that the encoding of 3.6.14–3.6.16 has its Lean counterpart in its plans, trials, slim specialisation, finance and advance (its §§1–6, in another folder of the library). Here §11 is the lane on which Part X's perturbation gate runs (`Sharp/Gate/Perturb.lean`). These are two descriptions of the same manuscript section from two parts of the library, not two owners of one statement (brief G9).

**Libraries.** Mathlib and Tau Ceti have nothing on games, stages, tokens or folios. The Mathlib names the filing uses exist at the pin: `Real.log_le_sub_one_of_pos` (Analysis/SpecialFunctions/Log/Basic.lean), `Real.add_one_le_exp` (Analysis/Complex/Exponential.lean), `NumberField.RingOfIntegers`, `Module.finrank`.

## Why part-ii, and why no merge

The target is Part IX of the family that Part I opened (#7656, merge order position 61). It continues it in the same direction: Part V states the premises and the gate step, Parts VI–VIII the calculus at the prime 2, and this part its last block, which Part X uses to prove the gate step. Part I is the Base by the family's convention (the briefs of Parts II–VI). No open target or design plans the same theory, so there is nothing to merge.

## Direction of supply (brief G3)

I read the import lines of the seven restated files (extraction line numbers of each module's text, under the key OAI26lib):

| File | Imports |
| --- | --- |
| Correction | Sharp.Gate.Patch (blob-page extraction line 690) |
| Shares | Sharp.Gate.Patch (line 7) |
| Sharing | Sharp.Gate.Shares (line 7) |
| Reserve | Sharp.Gate.Shares, Sharp.Layout (lines 7–8) |
| Tokens | Sharp.Gate.Correction, Reserve, Sharing (lines 7–9) |
| Vocabulary | Sharp.Gate.Tokens (line 7) |
| Perturb | Sharp.Gate.Lane, Vocabulary (lines 7–8) |

`Patch` is Part VIII's file, `Lane` Part VII's, `Sharp/Layout.lean` Part V's. No file imports `Sharp/Test` (Part X). The filed Needs lines name only Parts I and V–VIII and earlier sections, apart from the three pointers corrected in G2. Part X appears only in consumer remarks and in §11's comparison (the term of Layouts), which are not supply edges.

## Supplier ids checked (brief G2)

- **Part I** (#7656 README): Conventions (Arch K, n_K, bands); 2.9 has Scale and Cube; 2.10 has designs with M, I, b_i, w_i, prec_i, centres, goals, pad and the target v. The filing's "Part I §8" is therefore 2.9 and 2.10.
- **Part V** (filing, brief T3, T4, T8): §3 stages and points; §4(a)–(c) games, Win, Get and the budget rules (I used the rules "Get(a), Get(b), c + 1 ≤ a, b give Get(c)", "n tasks at Get(a) give Get(b) when n ≤ e^(a−b)" and chaining in the route checks below); §8(b) modes; §8(c) Supplies, tokError, tint, addresses, response tables, admissible noise, Feed, layouts and validity. A response table there is only an assignment of finite sets to addresses, and Layouts quantifies over every table, so Part V does not need Vocabulary from here: no cycle.
- **Part VI** (brief T3(d), T6, T11, T12, T13): §3(d) has s_p(1) = 0; §6 Like, tracks, On, Window; §11(a) the condition on constants; §12(c) the selector move; §13(b) reading a word.
- **Part VII** (filing): §5(b) Pure; §8(a) Prefix; §10 β(C, W) = 16C + W + 1; §11(b) prefix fuel, B = 1000β; §11(c) the integral transaction; §11(d) the tint factor. Its (R5) recalls Part VI §11(a) and names the condition Bound: hence G2(b).
- **Part VIII** (filing): Notation (triples); §1(a) interior vectors, corner knife (0.9, 0.01), triform; §1(b) difference formula; §1(d) tri(x, x, x) = −2e_p(x) for positive x with x² = 1; §1(f) the triform at a watch; §3(a) a resolution is a real ρ ≥ 32; §5(a) tiles, cut words of length 6, tile signals integer of size 10²⁵ρ; §5(c) reads of a sound tile; §6(a) output words of length 2; §7(a) shares, children, Spare, patches, value, Replaces, Funded; §8(a) pages (at most e^(10¹²ρ)), folios, Sound, Eval, signs; §8(b) Sound.eval, Eval.like, Eval.track; §8(c) the reference folio at Get(ρ + 1).
- **The filing's "(Part V §9)"** for tint on the lanes j ≥ m (§11's comparison) is a slip: tint is defined in Part V §8(c), and Part VII's filing places it there too. Hence G2(c).

## Library statements checked against the filing

Witnesses are extraction line numbers of each module's text (key OAI26lib):
- Correction (blob page): `Game.triform` line 708, `Game.triform_diff` 754, `Game.read6` 796, `Allows` 832, `Watch.Reads.fix` 846, `Game.correct_one` 864, `Width.half` 950, `Game.correct_folio` 964, `Correct` 1006, `Game.correct` 1028.
- Shares: `Token.Allocation` line 20 (fields total, shrinks, close, le), `allocate` 54 (floors of s_l(k − 2), remainder k − 1 − Σf), `precision` 94, `radius` 97, `Center` 100, `Center.root` 102, `Allocation.zero` 132, `center` 138, `window` 148.
- Sharing: `centers` line 21, `Through` 54, `share` 60 (any game; proved through Win(e^(−t)(1 − 1/n)) at line 68).
- Reserve: `shape` line 23, `reserve` 38, `speed` 44, `bonus` 48, `cost` 51, `one` 68, `needed` 73, `pay` 121, `Center.leaf` 135, `reserve1000` 140.
- Tokens: `Token.Slot` line 23, `Sound` 31, `Sound.leaf` 44, `Sound.zero` 52, `Sound.join` 55, `allow` 77, `Game.grow_sign` 103, `signed` 157, `back` 165, `allowance` 201, `Game.grow` 221.
- Vocabulary: `Watch.push` line 17, `Game.product` 35 (Ω the sigma type, states the dependent functions, Step coordinatewise), its `Live` instance 61, `Token.Request` 90, `Vocabulary` 104 (quantifies over every `Game K`), `vocabulary` 116 (by contradiction, `choose` over the finite subsets of K), `responses` 150.
- Perturb: `Lane.Supply` line 25, `Upshot` 34, `Front` 50, `Input` 63, `Boost` 80, `frontWidth` 98, `front` 102, `Sized` 137, `boost` 153, `targetWidth` 214, `assemble` 217, `combine` 237, `perturb` 265 (cost 0.9·finrank ℚ K·L·e^(−g), with e^(−(g+1)) ≤ 0.4·… at line 279).
- Lane (Part VII's): `Crown.Fuel` line 34, `Fuel.B` 52, `integral` 64, `tint_factor` 96. Prefix: `Crown.Prefix` line 23. Crown: `Crown.Pure` line 57. Patch (Part VIII's): `Share` 19, `Spare` 25, `value` 41, `Replaces` 45, `Funded` 94, `pages_size` 129, `Folio.Sound` 139, `Eval` 145, `Eval.like` 155, `Eval.track` 165, `Sign` 177, `Game.folio` 190.

The filing's statements agree with these declarations clause by clause. Its library line numbers are file lines; the extractions above are shifted by a few header lines.

## Routes checked by hand (brief G6)

- **§1.**
  - (a) S = a + b + c + C(g + 2). Then u + v has width S + 1, s + (u + v) width S + 2, xyt width a + b + c ≤ S + 2, and d width S + 3. S + 3 ≤ a + b + c + 2Cg iff C(g − 2) ≥ 3. Budgets: g + 2 ≥ (g + 1) + 1, then g + 1 ≥ g + 1.
  - (b) The three terms have width Σa − s + 2C(g + 2); their sum has +2, as 3 ≤ e². Then 4C + 2 ≤ 2Cg.
  - (c) a + C(g + 7)·6 ≤ a + 10Cg iff 42 ≤ 4g.
- **§2(c).**
  - Three reads at 10¹⁴ρ fit Get(10¹³ρ + 1), as 3 ≤ e^(9·10¹³ρ − 1). With B_j = α_j + 10²⁶Cρ, the tile signal (width 10²⁵ρ) and f_j (width α_j − β + 10¹⁵Cρ) are both ≤ B_j − 1, so Z_j has width B_j.
  - d₀ has width ΣB − β + 4·10¹⁴Cρ. After the output word: + 2C(10¹⁴ρ + 3).
  - The total is ≤ cost − 10²⁹Cρ + 3·10²⁶Cρ + 6·10¹⁴Cρ + 6C ≤ cost − 10¹²ρ, as 10²⁹ − 3·10²⁶ − 6·10¹⁴ ≥ 9.9·10²⁸ and C ≥ 1, ρ ≥ 32.
- **§2(e).** At most e^(10¹²ρ) pages: they fit Get(2ρ) from Get(10¹³ρ), and the sum of the corrections widens by 10¹²ρ. Eval follows from Folio.Sound's identity for every n.
- **§3(b).** Get(ρ + 1) for the folio, then Get(2ρ − 1) for the pair. Chaining needs ρ + 1 ≤ 2ρ − 1, i.e. ρ ≥ 2.
- **§4(b).**
  - Two coordinates are ≥ 1/50, since 1 − 0.95 − 1/50 = 0.03.
  - Σf ∈ (k − 5, k − 2], so the remainder is in {1, 2, 3}.
  - n_i, n_j ≥ 0.01k (k ≤ 100 by n ≥ 1; k > 100 by (k − 2)/50 ≥ k/100). So every coordinate is ≤ 0.99k.
  - −2s_l − 1 < n_l − s_l k ≤ 4 − 2s_l gives abs ≤ 4. And n_l ≤ 50 s_l k.
- **§4(d).**
  - 50e^(−3200) < 1.
  - Log bound with δ = 200/n_j, and 10⁵/k + 200/n_j ≤ 10⁵/n_j since n_j/k ≤ 0.99 ≤ 0.998.
  - Window: e^(−100t)k^(−100) ≤ e^(−5t)/(10⁵k²) ≤ (ρ_k/1000)(s_j/2), with s_j ≥ 1/(50k). Then 1.002·radius(t, k) ≤ radius(t, k)/0.99 ≤ radius(t, n_j).
- **§5(a).** h ≤ 10⁶ and #S ≤ 2000hk·e^(5t) + 1 ≤ e^(20t)k^(20), as 4·10⁹ ≤ e^(15t).
- **§5(c).**
  - e^(−10(t + log k)) ≤ e^(−t)/(2k²) ≤ e^(−t)(1/k − 1/(k + 1)).
  - #S ≤ e^(20(t + log k)) ≤ e^(precision − g) with g = 10(t + log k).
- **§6.**
  - (b) 1.003·√0.99 ≈ 0.998 < 1, so Σ√n_j ≥ 1.003√k.
  - (c) The thin cost at k = 1 is e^(−t)/2 − t − At²/10. It is ≥ 1 − At², since 0.9At² ≥ 900t² ≥ t + 1. Otherwise At/2 ≥ 500t ≥ 100t + 1.
  - (d) Not thin: 10³²Ct√k ≤ At√k/1000, as A ≥ 10⁴⁰C. Thin with 10t ≤ log k: k^(1/4) ≥ e^(2.5t) ≥ 10^(−5)e^(2t) ≥ 10³⁵Ce^t, using e^t ≥ t ≥ A ≥ 10⁴⁰C. Thin with 10t > log k: log j ≤ log k − 0.01, and 10²⁹C·1100t ≤ (A/100)t·0.01.
  - (e) α_j = speed·shape(n_j), β = need(k), by (b) and (d).
  - (f) 2 + 10⁵ ≤ 10⁶.
- **§7(b).** 1.001·e^(−5t) ≤ 2e^(−5t) ≤ e^(−4t).
- **§8.** The induction of §5(c) with the leaf (§6(f), §7(b)), allocations (§4(b)), centres of children (§4(d)), Allows (§7(d)), the correction theorem at precision(t, k) ≥ 32 and joining (§7(c)). The bit form: −2 is focus-bounded by 1; allowance + 1 ≤ cost(1) for A ≥ 1000; back(1 − 2v) = v; Sound passes to back by e_p(1) = 0 and closure under scalars.
- **§9(d).** The product of the would-be counterexamples is live by (a). The glued request is a request, since its conditions are pointwise. The outputs have finite range, F₀. The restriction to the factor F₀ contradicts its choice, because a watch pushed along the inclusion reads a glued signal as the factor's watch reads its restriction.
- **§11.**
  - The Front bound uses β(C_f, W) ≤ B_f and g + log L ≥ 0.
  - The Feed clauses give the two allowances: x_false(u) − β_j = c_u·noise at flag thin_j; x_true(u) − β_j = c_u(goal − centre) at flag true.
  - Cost: e^(−1) < 0.4 and the budget clause Σ_j e^(−t_j) ≤ n_K·L·e^(−g)/2, so the total is ≤ 0.9·n_K·L·e^(−g).

All of these hold. I found no error in the filed routes.

## Manuscript locators (brief G8)

I located each one in OAI26RHE's PDF text. Every page carries its printed number in the running head (for example extraction line 12964, "254 The Riemann hypothesis…" under page marker 254), so printed pages equal page markers.
- 3.6.5: line 12771, p. 250.
- Definition 3.120: line 12776, p. 250.
- Lemma 3.121: line 12780, p. 250.
- Lemma 3.122 and the bit identity: line 12806, p. 251.
- The proof of the token lemma: line 12974, p. 254.
- 3.6.8: line 13123, p. 257.
- Lemma 3.138: line 14097, p. 276.
- 3.6.14: line 14181, p. 278.
- Definition 3.139: line 14213, p. 278.
- Definition 3.140: line 14235, p. 279.
- 3.6.15: line 14304, p. 280.
- 3.6.16: line 14374, p. 282.

The filing's comparison paragraphs agree with the text (lines 12780–12825 and 14181–14262). Lemma 3.121 has at most Ce^g slots with parameters bounded above and away from zero, versions Exact and High, B = 0 in Single, and one finite alphabet. 3.6.14 has the prefix from 3.6.8, slot inputs x/B, the ranges Far and Top, bridge data with Global tokens multiplied by N·b_i, and Single tokens at each binary position. The filing cites build/main.tex lines. Per the board's rule and the family's practice (Parts V and VI, G12 and G9 there), the design cites printed numbers only.

## Generality (brief G4)

The filed statements are the library's, and their hypotheses are the ones the routes use:
- any field for §§1–2, 4–7, 9(a)–(c) and 10;
- characteristic 0 for §§3, 8 and 9(d)–(e);
- a number field for §11.

§5(c) holds for every game. The restriction to the prime 2 and to focus modes is structural: the correction divides by −2, admissible only in O_K[1/2], and the folio's identity tri(v, v, v) = −2·e_p(v) holds only for signs. The manuscript's general-prime token lemma (Lemma 3.121, Single and Global) lives in a framework (positive micros of an ultrapower of a spectral ring) that this family does not define. Its proof is not the library's. So I add no general-prime target, as Part VI's brief decided for the selector. No special case of a more general statement is filed here.

## Sources

- **OAI26RHE.** `sources fetch` on paper.pdf at 25d68c0: certified, author-page. It was recorded in the package manifest under the family's key, with the locators of G8 and authors, title, venue and version note added by hand.
- **OAI26lib.** `sources fetch` on `Sharp/Gate/Tokens.lean` at 25d68c0: certified, author-page, under the family's key. The other 17 modules were fetched into scratch manifests, one each, at the same commit, and were not added to the package manifest. Sixteen came through as raw files. `Sharp/Gate/Correction.lean` was refused as "an unrecognised file, not a document"; its GitHub repository page at the same commit was fetched instead, and its extraction holds the whole file. The key's version_note records this.
- No text is missing; I wrote no `needs-references.toml`.

## Untrusted text

Nothing I read (the issues, the sibling filings and briefs, the README of #7656, the manuscript or the library) asked for any action outside this job.

## Notes for the maintainers and for sibling triages

- Parts VII and VIII are claimed but not yet triaged. This part cites them at their filed ids, and its design waits for them, and for Parts V and VI, to be designed and ordered (R1).
- G2(b), the Bound pointer to Part VI §11(a), is the same correction Part VI's brief (its R2) asks of Part VII.
- Part VIII calls the resolution a real ρ. This part writes ρ where the filing writes p (G5).

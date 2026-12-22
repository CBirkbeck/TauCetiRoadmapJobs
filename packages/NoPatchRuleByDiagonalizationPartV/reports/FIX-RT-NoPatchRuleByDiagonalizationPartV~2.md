# FIX-RT-NoPatchRuleByDiagonalizationPartV~2

Both passes of red-team round 2 accepted the roadmap and raised no finding (no R or F item): pass a has one small correction and one format note, pass b three small corrections and one format note. All of them were checked against the suppliers at their heads and the filed text, found true, and applied. Each has its section below. Only `packages/NoPatchRuleByDiagonalizationPartV/README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` (still `{"additions": []}`) are unchanged.

## RT-NoPatchRuleByDiagonalizationPartV~2a/C01, RT-NoPatchRuleByDiagonalizationPartV~2b/C01 (small correction) — applied

Needs lines now name the supplier sections that the statements name. 8.1: "NoPatchRuleByDiagonalization §§3.1 and 4.2" → "§§1.1, 3.1 and 4.2". 7.5: "§3.1" → "§§3.1 and 4.2". 3.4 and 4.5 gain NoPatchRuleByDiagonalization §1.4. The Dependencies paragraphs of Layers 3, 4, 7 and 8 match. The contract for §1.4 now lists 3.4, 4.5, 5.4 and 7.2.

Verification: at the head of NoPatchRuleByDiagonalization, §1.1 defines readings, §1.4 the bit language (derivability, presentations, fastness, easy maps), and §4.2 HD_φ with its pin form (b). Their needs lines do not reach Part V: 1.1 needs Mathlib `ZMod` only; 1.4 needs ArithmeticTensorPricesPartII §8.1; 4.2 needs 1.2, 1.4, 3.1, ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.4. So no cycle arises.

Pattern: the same omission was in 5.4 ("V is derivable with width B(50) and cost B(10^1200)") and 7.2 ("legality is derivable with width q̄ and cost k̄"). Both gain NoPatchRuleByDiagonalization §1.4, with their Dependencies sentences. 4.1 and 5.1 state lengths of presentations built by NoPatchRuleByDiagonalizationPartIV §2.1, which they cite, and their counts use no fastness, so they are unchanged.

## RT-NoPatchRuleByDiagonalizationPartV~2b/C02 (small correction) — applied

7.1, statement: "all the specials and note amounts above are amounts" → "all the specials above and the amounts of all the notes above are amounts". The route proves exactly this: slot amounts at most 2^ā ≤ 2^span. It matches the filed §7(a) ("All these are amounts: the slot amounts and |e(r)| …"). The sum at one box, at most ā·2^ā, is also below 2^span, but nothing uses it.

## RT-NoPatchRuleByDiagonalizationPartV~2b/C03 (small correction) — applied

That Comparison (at its head) lists valid multisets, values, group sparsity, smallness and fastness, not signed counts. Layer 7 opening: "same valid multisets, signed counts, smallness and fastness" → "same valid multisets, smallness and fastness …, hence the same signed counts, the rows, their weights and their exponents being unchanged". 7.5 route: "which keeps the valid multisets, hence the signed counts". §3.1 contract: likewise.

## RT-NoPatchRuleByDiagonalizationPartV~2a/N01 (format note) — applied

Conventions, Routes: "NoPatchRuleByDiagonalizationPartIV Layers 1–3 and §7.4" → "… Layers 1–3 and NoPatchRuleByDiagonalizationPartIV §7.4". Scope list: the roadmap's name now stands before each sign in the NoPatchRuleByDiagonalization item (which also gains "§1.1: readings") and the BooleanCircuitsAndBitArithmetic clauses. Pattern: the Part IV item's "(its §4.1)" and siblings, and the consumers' "in its §4.3", likewise.

## RT-NoPatchRuleByDiagonalizationPartV~2b/N01 (format note) — applied

Conventions, Numbering: "Three places differ: …; and 7.5, the pin form of the host diagonal, has no letter." → "Four places differ: …; 7.5, the pin form of the host diagonal, has no letter; and §8, which has no lettered parts, is 8.1." The filed text was checked: §§1–4, 6 and 7 carry letters matching N.m (§2(e) = 2.5, §4(e) = 4.5, §7(d) = 7.4), §8 has none, so the list is complete.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 7.1, "the specials above and the amounts of all the notes above are amounts" | row(r); exterior at the all-zero processor and elsewhere; blank; a slot of amount 2^ā | row specials 1, e(r), −e(r) with \|e(r)\| ≤ 2^ā; exterior −cap, i, −i with cap ≤ N·B(peak − gap/10) = 2^(L+qh) ≤ 2^span and i ≤ D = 2^(2L) ≤ 2^span; blank 0, 0, 0 and notes ((0, 0), 0); slot amount 2^ā ≤ 2^span as ā = B(10^600) < span = B(10^610) | holds; the per-box sum ā·2^ā has log₂ = 10^600·T + B(10^600) < B(10^610), also below 2^span, but is not claimed | wording only |
| Layer 7 opening, 7.5 route, §3.1 contract: same valid multisets, hence same signed counts | soup with no coordinate, one row r of weight −1 and exponent −1, cap 1; then with the added coordinate (threshold 0, no charge) | valid multisets before: ∅ and {r} (card ≤ 1, −D ≤ e ≤ 0); after: the new condition reads 0 ≤ 0, so again ∅ and {r}; c_0 = 1, c_1 = −1 on both sides | equal, since c_i(x) depends only on the valid multisets, the weights and the exponents, none of which change | wording only |
| needs lines 3.4, 4.5, 5.4, 7.2, 7.5, 8.1 | each new item against the statement it serves | 3.4, 4.5, 5.4, 7.2 assert fastness, easiness or derivability (NoPatchRuleByDiagonalization §1.4); 7.5 names §4.2(b); 8.1 quantifies over readings (§1.1) | each item is used by its statement | needs only; no statement changed |
| Numbering convention | filed §§1–9 headings and letters | §1(a)–(c) = 1.1–1.3; §2(a)–(e) = 2.1–2.5; §3(a)–(d) = 3.1–3.4; §4(a)–(e) = 4.1–4.5; §5(a), (b) = 5.1, 5.2, §5(c)(ii) in 5.3, §5(c)(i) = 5.4; §6(a)–(c) = 6.1–6.3; §7(a)–(d) = 7.1–7.4; §8 = 8.1; §9 = Layer 0 | four exceptions, as now written | clause added |

No Check or worked example uses the changed wording. The Check "Only one processor carries the cap and the pin" of 7.1 and the Check "Two readings at once" of 8.1 were recomputed: −cap at the all-zero processor alone gives the total #contents − cap; Σ_i 2^(−i)([i = 0] + c_i) = 1 + S_φ and C_0 = 1 + c_0. Both are unchanged.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.4 | NoPatchRuleByDiagonalization §1.4 | yes (head 665c444) | yes | derivability with width and cost, fast presentations, easy maps |
| 4.5 | NoPatchRuleByDiagonalization §1.4 | yes | yes | fastness of presentations, easy maps, derivability |
| 5.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability from the bits of the argument |
| 7.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability with width q̄ and cost k̄ |
| 7.5 | NoPatchRuleByDiagonalization §4.2 | yes | yes | (b), the pin form, in every reading with the same host |
| 8.1 | NoPatchRuleByDiagonalization §1.1 | yes | yes | readings φ, dyadic or modulo m ≥ 2, with ω_φ |
| Layer 7, 7.5, contract | NoPatchRuleByDiagonalization §3.1, its Comparison | yes | yes, with the signed counts derived here | lists valid multisets, values, group sparsity, smallness and fastness |

The head of NoPatchRuleByDiagonalizationPartIV is now ebd31d1 (the reviews read c6307c4). The diff between them changes one line of its Summary, so every section cited here (§§1.3–1.5, 1.8, 2.1–2.4, 3.3–3.5, 4.1, 7.3, 7.4, 8.1) is as the reviews read it.

## Checks

- Elaboration: `lake env lean packages/NoPatchRuleByDiagonalizationPartV/Suggested.lean`, run from the content checkout. Exit 0, with five warnings "declaration uses `sorry`" (lines 143, 171, 188, 446, 457: `Network.check_iff`, `checkSorted_iff`, `scan_iff`, `exists_fast_host_pinCount`, `hostDiagonal`). The file is unchanged this round, so no `#check @name` comparison was rerun. The 49 elaborated signatures of the round's `signatures.md` stand, none having lost a section binder.
- Dependency check: `depcheck: 81 roadmaps, 303 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).
- Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); ArithmeticTensorPricesPartII (#6991 at 571f6d5)` and `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Citations: `roadmaps resolve` on the edited README reports "Cross-roadmap citations found nowhere: None" and "Lean names found nowhere: None".
- No gate failures were listed for this round.

## For the maintainer

- No Lean name and no section id changed. No other roadmap's citation of this one is affected.
- No supplier addition and no new source. `needs-references.toml` was not written.
- The new needs edges all point at NoPatchRuleByDiagonalization, already a supplier, so the merge order is unchanged.
- No new construction was added, so no ownership search was needed this round.

## Beyond the filed text

- Needs items NoPatchRuleByDiagonalization §1.4 on 3.4, 4.5, 5.4 and 7.2; §4.2 on 7.5; §1.1 on 8.1.
- The clause of the Numbering convention for §8.
- The derivation "same valid multisets, hence the same signed counts" in three places.

## Doubts about the filed text

None.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §2(e), §3(d), §4(e), §5(c)(i), §7(b) | 2.5, 3.4, 4.5, 5.4, 7.2 | same; needs lines of 3.4, 4.5, 5.4 and 7.2 completed |
| §7 (opening) | Layer 7 opening | reworded: the soup without coordinates is replaced as before, its signed counts now derived from its valid multisets |
| §7(a) | 7.1 | reworded, closer to the filed "All these are amounts": the amounts of the notes, not the sums at a box |
| §8 | 8.1; Conventions, Numbering | same; needs line completed; the convention says §8 is 8.1 |

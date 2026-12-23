# Review of PressureLawsAndTaggedPacketsPartIX (pull request #8339 at a520178)
**Verdict:** needs changes

**Summary.** Changes are still needed, and again for the order of supply, not for the mathematics: the head is the one the previous review read, so neither of its findings is repaired. Layers 1, 3 and 4 rest on sections of PressureLawsAndTaggedPacketsPartVII and PressureLawsAndTaggedPacketsPartVIII, which are not on main, not in an open pull request and not in the merge order (R01), and every citation of Parts V–VIII is written without a section sign, so the repository's checks read none of them (R02). The mathematics holds on a fresh check: the eleven sections agree with the seven library files they restate, every Check and every inequality of the Layer 2 routes recomputes, and `Suggested.lean` elaborates with `sorry` as its only warning. There is one small correction (the description, unchanged) and no format note; the human reviewers have one licence question about the Lean names.

## Earlier findings

- R01 of the previous review (citations of Parts VII and VIII): not repaired. The needs line of 1.2 still reads "PressureLawsAndTaggedPacketsPartVIII 2.3; PressureLawsAndTaggedPacketsPartVIII 2.5; …", and neither part has become readable. Raised again as R01.
- R02 of the previous review (no section sign): not repaired. The needs line of 1.1 still reads "PressureLawsAndTaggedPacketsPartV 2.3; PressureLawsAndTaggedPacketsPartV 2.4; …". Raised again as R02.
- C01 of the previous review (the description): not repaired; the sentence is unchanged. Raised again as C01.

## R01 (P1) — Layers 1, 3 and 4 cite sections of Parts VII and VIII, which no reader of the repository can open

If this merged now, seventeen needs items in 1.1, 1.2, 1.3, 2.4, 3.7, 3.8, 4.10 and 4.11 would point at texts that are not in the repository, and the correction theorem 1.3(b), the token lemma 3.8 and the lane theorem 4.11(d) would have no stated inputs: from Part VIII the triform, resolutions, tiles, output words, children with Funded, folios and the reference folio of a sign (its 1.1, 2.3, 2.5, 3.6, 3.7, 3.8, thirteen items); from Part VII Pure, the prefix relation, prefix fuel and the integral transaction (its 2.5, 3.8, 4.11, four items).

I looked for both parts again at this round. Neither is a folder on main, neither is among the open roadmap pull requests (the family has four open: PressureLawsAndTaggedPackets, this part, Part XI and Part XII), and the merge order lists PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartVI and then this roadmap, with no Part VII or VIII. On the board each has a filed text and two design reviews, both asking for changes, and no accepted design, so their section ids can still move. Parts V and VI are different: they come earlier in the merge order, their designs are accepted, and each of the nine ids cited from them is there and states what is used (table below).

The smallest repair is one of order, as before: hold this pull request until Parts VII and VIII are open as roadmap pull requests (or on main), then check the seventeen citations against those texts and name the parts in the description's merge-order paragraph. If their ids stand, the README needs no change for this finding. Restating the triform, the folios or the prefix code here instead would plan Part VII's and Part VIII's work a second time and is not asked for.

## R02 (P2) — The citations of Parts V–VIII carry no section sign, so the repository's tools read none of them and the supplier edges are lost

The merge order and the dependency checks are built from the needs lines. An id written with no sign of its own, as in `PressureLawsAndTaggedPacketsPartVIII 3.7` (needs line of 1.2, line 72), is read as possibly this roadmap's own and dropped; this roadmap has sections 2.4, 3.7, 3.8 and 4.11, which are exactly ids it cites from the other parts. The result is that 65 of the 68 cross-roadmap needs items (24 to Part V, 24 to Part VI, 4 to Part VII, 13 to Part VIII) make no edge, and the clean result of the checks says nothing about R01.

How I know: on the README as it stands the check of the needs of sections reports 0 findings. On a copy in which only the needs lines of 1.1, 1.2 and 4.11 (lines 47, 72 and 328) carry `§`, the same check reports 65 unresolved citations, every one of Parts V–VIII ("no roadmap has that name"), the unsigned lines included.

Repair: write each citation of the four parts with its sign, on the needs lines (47, 72, 94, 129, 149, 183, 219, 243, 265, 305, 328) and in the four Dependencies paragraphs (106, 199, 279, 342): `PressureLawsAndTaggedPacketsPartVIII §3.7`, `PressureLawsAndTaggedPacketsPartVI §§3.11, 3.12 and 3.13`, as `PressureLawsAndTaggedPackets §2.9` is already written. The signed citations resolve only against a roadmap that is on main or open as a pull request adding it (that is how the two citations of PressureLawsAndTaggedPackets resolve today), so this repair and R01's are one step: once Parts V–VIII are open, the signs go in and the checks pass on what they actually read. Until then the signed README shows 65 unresolved lines, which is the true state.

## C01 — The description says that nothing the README names outside main is a prerequisite

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite". The README names PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartVII and PressureLawsAndTaggedPacketsPartVIII as suppliers of every layer (its Summary, line 12: "PressureLawsAndTaggedPacketsPartV supplies games, modes and layouts; …"), none of them is on main, and none appears in the description's merge-order paragraph. Its validation sentence, "the dependency gate shows 0 problem(s) for this roadmap", holds only because the unsigned citations are not read (R02). Text that would be right: "The README also cites, as suppliers, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartVII and PressureLawsAndTaggedPacketsPartVIII, which are not yet roadmaps of the repository; this pull request merges after them."

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 realised triforms | g = 32, C = 1; library Game.triform, triform_diff, read6 | (a) S + 3 = Σa + Cg + 2C + 3 ≤ Σa + 2Cg as C(g − 2) ≥ 30; (b) 2C(g − 2) − 2 = 58; (c) 6·39·C = 234C ≤ 320C, 192C fails | holds; widths 2Cg, 4Cg, 10Cg as in the library | none |
| 1.2 allowances, one patch, folio | C = 1, ρ = 32; constant children; K = ℚ wide vs focus | (c) ΣB − β + 6·10^14·Cρ + 6C against c − 10^29·Cρ + 3·10^26·Cρ: slack ≈ 3.2·10^30; 3 ≤ e^(9·10^13·ρ − 1); (d) abs(σ(−1/2)) = 1/2 ≤ e^0, −1/2 ∉ ℤ | holds; = Allows, Reads.fix, correct_one, Width.half, correct_folio | none |
| 1.3(b) correction theorem (headline) | library Correct, Game.correct; positive x with x² = 1 | hypotheses CharZero, Live, Fuel(focus σ, C), 32 ≤ p, Sign, Allows for both: equal; tri(x, x, x) = e − 3e = −2e; factor 1/2 would give −e | holds | none |
| 2.4(b) allocations exist | 168 shares (5 fixed, 163 random with 3-digit entries) × k = 2…399, 1000, 12345, 10^6: 67368 cases; k = 1 | 0 failures, ρ′ ∈ {1, 2, 3} always; (1/2, 1/2, 0), k = 2 → (1, 1, 0); k = 1: n = 0, total 0 ≠ 1 | holds | none |
| 2.4(e) centre and window laws | every n ∈ ℕ³ with total k ≤ 150 and n_j ≤ 0.99k, extreme s_j·k ∈ {max(n_j − 4, n_j/50), n_j + 4}, a = log k ± (2 + 10^5/k), t = 32 | centre: largest lhs/rhs = 0.99006; window: largest deviation/radius(t, n_j) = 0.99099 | holds for every triple, as the Lean states | none |
| 2.5(a), (c) nets and sharing | t = 32, k = 1; step k → k + 1 | ln #S = ln(2·10^8) + 160 = 179.11 ≤ 640; e^(−10t)k^(−10) ≤ e^(−t)/(k(k + 1)); 20(t + log k) = precision − g | holds; = Token.centers, Through, share | none |
| 2.6(b)/(g) square-root gap | every n with total k ≤ 150, n_j ≤ 0.99k; (34, 33, 33) | least slack 0.2915 (k = 2); 1.003·√0.99 = 0.99797 < 1; 91.34 ≤ 94.99 | holds | none |
| 2.6(c), (d), (f) | k = 0, 1; thin and not; 10t ≤ log k and not | cost(0) = −t − At²/10 ≤ −t; fat needs A ≥ 10^35·C; thin small k needs A ≥ 1.1·10^36·C; thin large k: k^(1/4) ≥ e^(2.5t) ≥ t·e^t ≥ 10^40·C·e^t; abs(a) ≤ 100002 ≤ 10^6 | holds; = cost_le, one, fat, large_k, covered, Center.leaf | none |
| 2.6(e)/(g) payment (headline, in Lean) | library Token.pay; α_j = speed·shape(n_j), β = need | hypotheses 1 ≤ C, reserve C ≤ A, A ≤ t, 1 ≤ k: equal; uses n_j ≤ 0.99k and the total only, so any triple | holds | none |
| 3.7 slots and soundness | t = 32; library Sound, leaf, zero, join, allow | 1.001·e^(−160) ≤ 2e^(−160) ≤ e^(−128); join and allow hypotheses equal (t ≥ 32; C ≥ 1, k ≥ 1) | holds | none |
| 3.8 token lemma (headline) | library grow_sign, grow; bits 0, 1; A = t = 1000 | hypotheses equal; signed 1, −1; back gives 0, 1; (y + 1)/2 swaps; allowance + 1 = 100001 ≤ At/2 = 500000 | holds | none |
| 3.9 vocabularies (headline) | library product, Request, Vocabulary, vocabulary, responses; empty family; Ω = ℕ, x = 2^(−ω) | hypotheses equal (reserve C ≤ A ≤ t_A; table for t_A ≥ A); empty product: no watches, one state; infinite range has no width | holds | none |
| 4.10 pieces of a lane | L = 1; L = 2, g = 32; library Supply, Upshot, Front, Input, Boost, Sized, targetWidth | frontWidth = z_l + Bg; v_d + 64C and v_d + 2e^(−32); clause `soft && !special` as stated | holds | none |
| 4.11 lane transaction (headline) | n_K = L = 1; C_f = 10^6 + 1, W = 0; m = 1, L = 2 | e^(−1) + 1/2 = 0.868 ≤ 0.9; B_f = 16000017000; tint = (1, ϖ), n = 0; library Win(0.9·(finrank ℚ K·L·e^(−g))) | holds; = Lane.front, boost, assemble, combine, perturb | none |
| citations of Parts VII, VIII | 17 needs items | on main 0; open pull requests 0; merge order: absent; board: no accepted design | not openable | R01 |
| form of supplier citations | check of needs as written; `§` on lines 47, 72, 328 of a copy | 0 findings; then 65 unresolved | edges not read | R02 |
| `Suggested.lean`, 15 declarations | elaborated types against 2.4(a), (b), (e), 2.5(a), 2.6(a), (g); seven one-tactic attempts on each of the 6 theorems | types equal the README; 0 of 6 closed (`rfl`, `simp`, `simp`/`norm_num` with the definitions unfolded, `infer_instance`, `positivity`, anonymous constructor) | no padding | none |

**Supplier citations** (every cross-roadmap needs item of every section; all sections are new).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design on the board, earlier in the merge order; id 2.3 present | yes | points (i, r) with r > 0, slices, "lies on", hues |
| 1.1 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design on the board, earlier in the merge order; id 2.4 present | yes | watches, games, Win, Get; live games (b); rules (c) with pairs and batches n ≤ e^(a−b) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI 2.7 | accepted design on the board, earlier in the merge order; id 2.7 present | yes | knives, the selector, Cuts for all large N |
| 1.1 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design on the board, earlier in the merge order; id 3.11 present | yes | widths; two of width a sum to width a + 1; integer signal of size a has width a |
| 1.1 | PressureLawsAndTaggedPacketsPartVI 3.12 | accepted design on the board, earlier in the merge order; id 3.12 present | yes | Fuel; selector output of width a + b + Cg at every watch |
| 1.1 | PressureLawsAndTaggedPacketsPartVI 3.13 | accepted design on the board, earlier in the merge order; id 3.13 present | yes | cut words; reading at width a + C(g + |u| + 1)|u| |
| 1.1 | PressureLawsAndTaggedPacketsPartVIII 1.1 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 1.2 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design on the board, earlier in the merge order; id 2.3 present | yes | points (i, r) with r > 0, slices, "lies on", hues |
| 1.2 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design on the board, earlier in the merge order; id 2.4 present | yes | watches, games, Win, Get; live games (b); rules (c) with pairs and batches n ≤ e^(a−b) |
| 1.2 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design on the board, earlier in the merge order; id 4.8 present | yes | modes (b); tokError, tint, addresses, Feed, layouts, validity with tokens and budget clauses (c) |
| 1.2 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design on the board, earlier in the merge order; id 3.11 present | yes | widths; two of width a sum to width a + 1; integer signal of size a has width a |
| 1.2 | PressureLawsAndTaggedPacketsPartVI 3.12 | accepted design on the board, earlier in the merge order; id 3.12 present | yes | Fuel; selector output of width a + b + Cg at every watch |
| 1.2 | PressureLawsAndTaggedPacketsPartVI 3.13 | accepted design on the board, earlier in the merge order; id 3.13 present | yes | cut words; reading at width a + C(g + |u| + 1)|u| |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 2.3 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 2.5 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 3.6 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 3.7 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 3.8 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 1.3 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design on the board, earlier in the merge order; id 2.3 present | yes | points (i, r) with r > 0, slices, "lies on", hues |
| 1.3 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design on the board, earlier in the merge order; id 2.4 present | yes | watches, games, Win, Get; live games (b); rules (c) with pairs and batches n ≤ e^(a−b) |
| 1.3 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design on the board, earlier in the merge order; id 4.8 present | yes | modes (b); tokError, tint, addresses, Feed, layouts, validity with tokens and budget clauses (c) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI 1.6 | accepted design on the board, earlier in the merge order; id 1.6 present | yes | Like, tracks, On, Window; windows closed under sums and scalars, pass to smaller radii |
| 1.3 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design on the board, earlier in the merge order; id 3.11 present | yes | widths; two of width a sum to width a + 1; integer signal of size a has width a |
| 1.3 | PressureLawsAndTaggedPacketsPartVI 3.12 | accepted design on the board, earlier in the merge order; id 3.12 present | yes | Fuel; selector output of width a + b + Cg at every watch |
| 1.3 | PressureLawsAndTaggedPacketsPartVIII 3.7 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 1.3 | PressureLawsAndTaggedPacketsPartVIII 3.8 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 1.3 | PressureLawsAndTaggedPacketsPartVI 1.3 (for the Check only) | accepted design on the board, earlier in the merge order; id 1.3 present | yes | (d): the slice of 1 is 0 at every point |
| 1.3 | PressureLawsAndTaggedPacketsPartVIII 1.1 (for the Check and the paragraph on the manuscript only) | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 2.4 | PressureLawsAndTaggedPacketsPartVIII 1.1 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 2.4 | PressureLawsAndTaggedPacketsPartVIII 3.7 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 2.5 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design on the board, earlier in the merge order; id 2.4 present | yes | watches, games, Win, Get; live games (b); rules (c) with pairs and batches n ≤ e^(a−b) |
| 2.6 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design on the board, earlier in the merge order; id 4.8 present | yes | modes (b); tokError, tint, addresses, Feed, layouts, validity with tokens and budget clauses (c) |
| 3.7 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design on the board, earlier in the merge order; id 2.3 present | yes | points (i, r) with r > 0, slices, "lies on", hues |
| 3.7 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design on the board, earlier in the merge order; id 2.4 present | yes | watches, games, Win, Get; live games (b); rules (c) with pairs and batches n ≤ e^(a−b) |
| 3.7 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design on the board, earlier in the merge order; id 4.8 present | yes | modes (b); tokError, tint, addresses, Feed, layouts, validity with tokens and budget clauses (c) |
| 3.7 | PressureLawsAndTaggedPacketsPartVI 1.6 | accepted design on the board, earlier in the merge order; id 1.6 present | yes | Like, tracks, On, Window; windows closed under sums and scalars, pass to smaller radii |
| 3.7 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design on the board, earlier in the merge order; id 3.11 present | yes | widths; two of width a sum to width a + 1; integer signal of size a has width a |
| 3.7 | PressureLawsAndTaggedPacketsPartVIII 3.7 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 3.8 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design on the board, earlier in the merge order; id 2.3 present | yes | points (i, r) with r > 0, slices, "lies on", hues |
| 3.8 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design on the board, earlier in the merge order; id 2.4 present | yes | watches, games, Win, Get; live games (b); rules (c) with pairs and batches n ≤ e^(a−b) |
| 3.8 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design on the board, earlier in the merge order; id 4.8 present | yes | modes (b); tokError, tint, addresses, Feed, layouts, validity with tokens and budget clauses (c) |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 1.3 | accepted design on the board, earlier in the merge order; id 1.3 present | yes | (d): the slice of 1 is 0 at every point |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 1.6 | accepted design on the board, earlier in the merge order; id 1.6 present | yes | Like, tracks, On, Window; windows closed under sums and scalars, pass to smaller radii |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design on the board, earlier in the merge order; id 3.11 present | yes | widths; two of width a sum to width a + 1; integer signal of size a has width a |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 3.12 | accepted design on the board, earlier in the merge order; id 3.12 present | yes | Fuel; selector output of width a + b + Cg at every watch |
| 3.8 | PressureLawsAndTaggedPacketsPartVIII 3.8 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 3.9 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design on the board, earlier in the merge order; id 2.3 present | yes | points (i, r) with r > 0, slices, "lies on", hues |
| 3.9 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design on the board, earlier in the merge order; id 2.4 present | yes | watches, games, Win, Get; live games (b); rules (c) with pairs and batches n ≤ e^(a−b) |
| 3.9 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design on the board, earlier in the merge order; id 4.8 present | yes | modes (b); tokError, tint, addresses, Feed, layouts, validity with tokens and budget clauses (c) |
| 3.9 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design on the board, earlier in the merge order; id 3.11 present | yes | widths; two of width a sum to width a + 1; integer signal of size a has width a |
| 3.9 | PressureLawsAndTaggedPacketsPartVI 3.12 | accepted design on the board, earlier in the merge order; id 3.12 present | yes | Fuel; selector output of width a + b + Cg at every watch |
| 4.10 | PressureLawsAndTaggedPackets §2.10 | open head 4300cfd, §2.10 | yes | designs: M, I, bands, centres, goals, pad, v |
| 4.10 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design on the board, earlier in the merge order; id 2.3 present | yes | points (i, r) with r > 0, slices, "lies on", hues |
| 4.10 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design on the board, earlier in the merge order; id 2.4 present | yes | watches, games, Win, Get; live games (b); rules (c) with pairs and batches n ≤ e^(a−b) |
| 4.10 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design on the board, earlier in the merge order; id 4.8 present | yes | modes (b); tokError, tint, addresses, Feed, layouts, validity with tokens and budget clauses (c) |
| 4.10 | PressureLawsAndTaggedPacketsPartVI 1.6 | accepted design on the board, earlier in the merge order; id 1.6 present | yes | Like, tracks, On, Window; windows closed under sums and scalars, pass to smaller radii |
| 4.10 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design on the board, earlier in the merge order; id 3.11 present | yes | widths; two of width a sum to width a + 1; integer signal of size a has width a |
| 4.10 | PressureLawsAndTaggedPacketsPartVII 2.5 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 4.10 | PressureLawsAndTaggedPacketsPartVI 1.3 (for the third Check only) | accepted design on the board, earlier in the merge order; id 1.3 present | yes | (d): the slice of 1 is 0 at every point |
| 4.11 | PressureLawsAndTaggedPackets §2.9 | open head 4300cfd, §2.9 | yes | Scale(m, L, a): m > 0, L a power of 2, m ≤ L ≤ 2m, a > 0; Cube(w) |
| 4.11 | PressureLawsAndTaggedPackets §2.10 | open head 4300cfd, §2.10 | yes | designs: M, I, bands, centres, goals, pad, v |
| 4.11 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design on the board, earlier in the merge order; id 2.4 present | yes | watches, games, Win, Get; live games (b); rules (c) with pairs and batches n ≤ e^(a−b) |
| 4.11 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design on the board, earlier in the merge order; id 4.8 present | yes | modes (b); tokError, tint, addresses, Feed, layouts, validity with tokens and budget clauses (c) |
| 4.11 | PressureLawsAndTaggedPacketsPartVI 1.6 | accepted design on the board, earlier in the merge order; id 1.6 present | yes | Like, tracks, On, Window; windows closed under sums and scalars, pass to smaller radii |
| 4.11 | PressureLawsAndTaggedPacketsPartVI 3.12 | accepted design on the board, earlier in the merge order; id 3.12 present | yes | Fuel; selector output of width a + b + Cg at every watch |
| 4.11 | PressureLawsAndTaggedPacketsPartVII 2.5 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 4.11 | PressureLawsAndTaggedPacketsPartVII 3.8 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 4.11 | PressureLawsAndTaggedPacketsPartVII 4.11 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |

- Source locators checked: the 11 Locator lines against the 8 library files they name at commit 25d68c0 (Correction, Shares, Sharing, Reserve, Tokens, Vocabulary, Perturb, Layout; every headline declaration opened; none contains `sorry`, `admit` or `axiom`), and 11 manuscript locators of OAI26RHE (Definition 3.120, Lemmas 3.121, 3.122, the proof of the token lemma, 3.6.8, Lemma 3.138, 3.6.14, Definitions 3.139, 3.140, 3.6.15, 3.6.16) at pp. 250, 251, 254, 257, 276, 278, 279, 280, 282.
- Library declarations opened at the pin: none new is needed beyond those the README names (`Real.log_le_sub_one_of_pos`, `Real.add_one_le_exp`, `Nat.floor`); `Suggested.lean` imports `Mathlib.Analysis.SpecialFunctions.Log.Basic` only and elaborates against it. No near-match of its 15 declarations in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations: 68 needs items. 51 resolve (3 to PressureLawsAndTaggedPackets §§2.9 and 2.10 at its open head 4300cfd; 48 to Parts V and VI in their accepted designs). 17, to Parts VII and VIII, cannot be opened (R01).
- Automatic checks: all passed at this head. My runs: `depcheck: 98 roadmaps, 419 edges, 0 problem(s)` (no UPWARD or CYCLE line) and `sections: 0 finding(s)`; neither reads the citations of Parts V–VIII (R02).
- Elaboration: `lake env lean` on `Suggested.lean` gives six `declaration uses 'sorry'` warnings and nothing else; no `set_option`, no sorried data; the 15 elaborated types were compared with the README and none lost a binder.
- Filed text: 11 sections compared (with Scope, Notation and conventions, Owned elsewhere and Why it matters; board issue 40990); departures: none. Beyond the filed text: 2.4(e), 2.6(g), the Checks and `Suggested.lean`. One route step differs and is right in both forms (2.6(d): `e^(2.5t) ≥ t·e^t` here, `≥ 10^(−5)·e^(2t)` as filed).
- Metadata: `topic = "math.NT"`, `core = true`. Nothing outside the folder changes.
- End goals named in the Summary: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open roadmap pull requests, TateShafarevichFiniteness is on main; the Summary and the description's summary block name the same chain.

Downstream use: lane theorem 4.11(d) (Part X's perturbation game, per Downstream consumers), 11 clauses: number field → Mathlib `NumberField`; live G → PressureLawsAndTaggedPacketsPartV 2.4(b); input of d → 4.10(c), designs from PressureLawsAndTaggedPackets §2.10, admissible noise from PressureLawsAndTaggedPacketsPartV 4.8(c); Scale → PressureLawsAndTaggedPackets §2.9; valid layout → PressureLawsAndTaggedPacketsPartV 4.8(c); prefix fuel and B_f → PressureLawsAndTaggedPacketsPartVII 4.11(b) (not openable, R01); 32 ≤ A ≤ g → reals; vocabularies at t_A ≥ A → 3.9(c), supplied by 3.9(e); Win and n_K → PressureLawsAndTaggedPacketsPartV 2.4(a), Mathlib `Module.finrank`; Cube(targetWidth) → PressureLawsAndTaggedPackets §2.9 and 4.10(e); Upshot → 4.10(b), with Pure from PressureLawsAndTaggedPacketsPartVII 2.5(b) (not openable, R01).
Downstream use: response table 3.9(e) (the constants of Part X's gate step), 7 clauses: characteristic 0 → Mathlib `CharZero`; Fuel(focus σ, C) for every σ → PressureLawsAndTaggedPacketsPartVI 3.12; reserve → 2.6(a); 1 ≤ m ≤ L ≤ 2m → naturals; response table and address → PressureLawsAndTaggedPacketsPartV 4.8(c); Vocabulary → 3.9(c), with request 3.9(b), Sound 3.7(a), allowance 2.6(a), tokError PressureLawsAndTaggedPacketsPartV 4.8(c); route through 3.8(b) and 1.3(b) → PressureLawsAndTaggedPacketsPartVIII 3.7, 3.8 (not openable, R01).
Downstream use: payment theorem 2.6(e)/(g), 6 clauses: C, A, t → ℝ; reserve → 2.6(a) `reserve`; allocation → 2.4(a) `Allocation`; cost with speed, bonus, shape → 2.6(a); precision → 2.4(a); existence of α, β → `Allocation.payment`, which elaborates.

Overlap check: read PressureLawsAndTaggedPacketsPartXII, PressureLawsAndTaggedPacketsPartXI, ArithmeticTensorProductFormulaPartVII, ArithmeticTensorProductFormulaPartIV and PressureLawsAndTaggedPackets (the lists of roadmaps on main and by results are empty). Shared objects: designs, Scale and Cube, owned by PressureLawsAndTaggedPackets §§2.9–2.10 and cited here. The lanes of Part XI are lanes of batches, another object. A search of main and of the heads of the three open pressure-law roadmaps for the token lemma, triforms, the reference folio, the width potential, the response table and the perturbation gate finds this roadmap alone, and no other `Suggested.lean` defines an allocation, shape, reserve, precision, radius, centre, speed, bonus or cost of these kinds.

Source independence: 11 passages compared with 2 sources (the comparison paragraphs of 1.3, 3.8, 3.9, 4.11 and the Scope against OAI26RHE at Lemmas 3.121, 3.122, the proof of the token lemma, 3.6.14 with Definitions 3.139–3.140 and 3.6.15; the definitions of 2.4, 2.6, 3.7, 3.9, 4.10 and the docstrings of `Suggested.lean` against the docstrings of Shares.lean, Reserve.lean, Tokens.lean, Vocabulary.lean and Perturb.lean), none shared beyond formulas, declaration names and technical phrases of at most four words; largest share OAI26lib, 11 of 11 Locator lines, against 11 manuscript locators; contents compared with OAI26lib, a folder of modules with no table of contents: sections 1.1–1.3, 2.4, 2.5, 2.6, 3.7–3.8, 3.9, 4.10–4.11 correspond to its seven Gate files, in the order the needs force (1.2, 1.3, 2.4, 2.6 → 3.7; 2.5, 3.7 → 3.8 → 3.9 → 4.11), with Layers 1 and 2 independent of each other, and they are the sections of the filed text: independent.

Research link: the token lemma (3.8) and the lane transaction (4.11) are the Lean form, at the prime 2, of the token lemma (Lemma 3.121, 3.6.5) and the perturbation lemma (Lemma 3.138, 3.6.14) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed), feeding that collection's gate step. Rests on the README and both sources.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published, personal and fit for openai/math, whose Gate files (commit 25d68c0, read as text) carry every headline (Game.correct, Token.pay, Game.grow, Token.vocabulary, Token.responses, Lane.perturb) without sorry. Field: number theory. Authors OpenAI; none matches the pull request's author.

## Not verifiable

- The 17 citations of PressureLawsAndTaggedPacketsPartVII (2.5, 3.8, 4.11) and PressureLawsAndTaggedPacketsPartVIII (1.1, 2.3, 2.5, 3.6, 3.7, 3.8): neither part has an accepted design or a pull request, and no text of either is anywhere I could read.
- The ids of PressureLawsAndTaggedPacketsPartX named in Downstream consumers, in Scope and in the comparison paragraph of 4.11 (its 1.5(f)–(h), 2.7, 2.8(b), 3.9, 3.10(f), 4.11): Part X has no readable design.
- The trivial hue of the third Check of 4.10 (that {0} is a hue) rests on the definition of hues in PressureLawsAndTaggedPacketsPartV 2.3, which I read only in its accepted design.
- Printed page numbers of OAI26RHE beyond the running heads of pp. 251, 254, 279 and 280, which I read and which equal the page positions; the other cited pages were located by position.

## Source issues

- none

## For the human reviewers

- Licence: in `Suggested.lean`, `precision`, `radius`, `Center`, `shape`, `reserve`, `speed`, `bonus`, `cost`, `Allocation.center` and `Allocation.window` share names and statements with `Token.*` in openai/math, Sharp/Gate/Shares.lean and Reserve.lean (commit 25d68c0; the repository states Apache-2.0).

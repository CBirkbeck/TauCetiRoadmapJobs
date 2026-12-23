# Review of PressureLawsAndTaggedPacketsPartIX (pull request #8339 at a520178)
**Verdict:** accepted

**Summary.** Accepted: this review raises no finding. The head is the one the previous review read; its two findings, on the citations of Parts V–VIII, are deferred to changes outside this folder and stand as recorded, and its small correction on the description is repaired. On a fresh check the mathematics holds: the eleven sections agree with the eight library files they restate, every inequality of the Layer 2 routes and every Check recomputes, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections and no format note; the human reviewers have one licence question about the Lean names.

## Earlier findings

- R01 — not repaired: deferred (D01)
- R02 — not repaired: deferred (D02)
- C01 of the previous review (the description) — repaired. The sentence "everything else named in the README is a consumer, not a prerequisite" is gone; the description now reads "The README also cites, as suppliers, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartVII and PressureLawsAndTaggedPacketsPartVIII, which are not yet roadmaps of the repository".

## Deferred findings

- D01 — stands
- D02 — stands

## C01 — The Taylor step of the manuscript's token lemma is on p. 255, not p. 254

The comparison paragraph of 3.8 (line 239) says the manuscript's proof "attaches a polynomial in z to each node and takes a Taylor step in High" and locates it at "the proof of the token lemma, p. 254"; the References entry repeats "(p. 254)". The proof begins on p. 254 (the grid and the polynomial at each node are there) and runs onto p. 255, where the Taylor polynomial at 1 of degree less than m is taken in High (OAI26RHE lines 12974–13035, the running head of p. 255 at line 13013). A reader who looks for the Taylor step on p. 254 does not find it. Writing "pp. 254–255" in both places is enough; the Scope paragraph's "pp. 250–254" for Lemmas 3.121 and 3.122 is right as it stands.

## C02 — The description says that everything but the lane transaction is stated over any field

The summary block of the description ends: "All but the lane transaction is stated over any field." The correction theorem 1.3(b), the token lemma 3.8(a)–(b) and the vocabulary and response-table theorems 3.9(d)–(e) each begin "Let K have characteristic 0", and each but 3.9(e) names an embedding σ : K → ℂ; only Layer 2 and the definitions hold over every field. Text that would be right: "All but the lane transaction is stated over a field, of characteristic 0 for the correction theorem, the token lemma and the vocabulary theorems."

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 realised triforms | g = 32, C = 1; library Game.triform, triform_diff, read6 | (a) S + 3 = Σa + Cg + 2C + 3 ≤ Σa + 2Cg iff C(g − 2) ≥ 3; (b) 2C(g − 2) − 2 = 58; (c) 6·39 = 234 ≤ 320, 192 < 234 | holds; widths 2Cg, 4Cg, 10Cg as the library has them | none |
| 1.2 allowances, one patch, folio | C = 1, ρ = 32; constant children; K = ℚ wide vs focus | read: α_j − β + 6·10^14·Cρ + 42C ≤ α_j − β + 10^15·Cρ; total Σα − β + 3·10^26·Cρ + 6·10^14·Cρ + 6C against c − 10^29·Cρ; abs(−1/2) ≤ e^0, −1/2 ∉ ℤ | holds; = Allows (spare, paid), correct_one, Width.half, correct_folio | none |
| 1.3(b) correction theorem (headline) | library Correct, Game.correct; chain ρ + 1 ≤ 2ρ − 1 | hypotheses CharZero, Live, Fuel(focus σ, C), 32 ≤ p, Sign, Allows for both: equal; tri(x, x, x) = e − 3e = −2e, factor 1/2 gives −e | holds | none |
| 2.4(b) allocations exist | 306 shares × k = 2…299, 1000, 12345, 10^6 (92106 cases); k = 1; (1/2, 1/2, 0), k = 2 | 0 failures, ρ′ ∈ {1, 2, 3}; (1, 1, 0) with ρ′ = 1; k = 1: n = 0, total 0 ≠ 1 | holds | none |
| 2.4(d)/(e) centre and window laws | every n with total k ≤ 120, n_j ≤ 0.99k, s_j·k ∈ {max(n_j − 4, n_j/50), n_j + 4}, a = log k ± (2 + 10^5/k), t = 32 | centre: max lhs/rhs 0.99006; window: max deviation/radius(t, n_j) 0.99099; 99000 + 200 ≤ 10^5 | holds for every triple, as the Lean states | none |
| 2.5(a) nets, 2.5(c) sharing | t = 32, k = 1; step k → k + 1 | ln #S = ln(2.00004·10^8) + 160 = 179.11 ≤ 640; e^(−10t)k^(−10) ≤ e^(−t)/(2k²) ≤ e^(−t)/(k(k + 1)); precision − g = 90(t + log k) ≥ 20(t + log k) | holds; = Token.centers, Through, share | none |
| 2.6(b)/(g) square-root gap | every n with total k ≤ 120, n_j ≤ 0.99k; (34, 33, 33) | least slack 0.2915; 1.003·√0.99 = 0.99797; 91.340 ≤ 94.99 | holds | none |
| 2.6(c), (d), (f) | k = 0, 1; thin and not; 10t ≤ log k and not | cost(0) = −t − At²/10 ≤ −t; fat needs A ≥ 10^35·C; thin small k needs A ≥ 1.1·10^36·C, log 0.99 = −0.01005; thin large k: 10^35·C·e^t ≤ k^(1/4); 100002 ≤ 10^6 | holds; = cost_le, one, fat, large_k, covered, Center.leaf | none |
| 2.6(e)/(g) payment (headline, in Lean) | library Token.pay; α_j = speed·shape(n_j), β = need | Σα − β + X ≤ speed·(shape(k) − √k/1000) − bonus(k) − X + speed·√k/1000 + X = cost(k); uses n_j ≤ 0.99k and the total only | holds for every triple | none |
| 3.7 slots and soundness | t = 32; library Sound, leaf, zero, join, allow | 1.001·e^(−160) ≤ 2e^(−160) ≤ e^(−128); join: t ≥ 32; allow: C ≥ 1, reserve ≤ A ≤ t, k ≥ 1: equal | holds | none |
| 3.8 token lemma (headline) | library grow_sign, grow; bits 0, 1; A = t = 1000 | hypotheses equal; signed 1, −1, back gives 0, 1, (y + 1)/2 swaps; 100001 ≤ 500000 | holds | none |
| 3.9 vocabularies (headline) | library push, product, Request, Vocabulary, vocabulary, responses; empty family; Ω = ℕ, x = 2^(−ω) | reserve C ≤ A ≤ t_A and table for t_A ≥ A: equal; push(push(w, f), f′) = push(w, f′ ∘ f); infinite range has no width | holds | none |
| 4.10 pieces of a lane | L = 1; L = 2, g = 32; library Supply, Upshot, Front, Input, Boost, Sized, targetWidth | z_l + Bg; v_d + 64C and v_d + 2e^(−32); clause `soft && !special` | holds | none |
| 4.11 lane transaction (headline) | n_K = L = 1; C_f = 10^6 + 1, W = 0; m = 1, L = 2 | e^(−1) + 1/2 = 0.8679 ≤ 0.9; B_f = 16000017000; tint = (1, ϖ), n = 0; library Win(0.9·(finrank ℚ K·L·e^(−g))), 32 ≤ A ≤ g | holds; = Lane.front, boost, assemble, combine, perturb | none |
| locator of the token lemma's proof (C01) | OAI26RHE pp. 254–255 | polynomial per node on p. 254; Taylor polynomial in High on p. 255 | locator one page short | C01 |
| description's summary block (C02) | 1.3(b), 3.8, 3.9(d)–(e) | each assumes characteristic 0 | sentence too wide | C02 |
| `Suggested.lean`, 15 declarations | elaborated types against 2.4(a), (b), (e), 2.5(a), 2.6(a), (g); nine one-tactic attempts on each of the 6 theorems | types equal the README; 0 of 6 closed (`rfl`, `simp`, `simp`/`norm_num` with the definitions unfolded, `infer_instance`, `positivity`, `exact ⟨_, rfl⟩`, `aesop`, `grind`) | no padding | none |

**Supplier citations** (every cross-roadmap needs item of every section; all sections are new).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design on the board, earlier in the merge order; id 2.3 present | yes | points (i, r), r > 0; "lies on"; a hue is an All ideal port, trivial hue {0} |
| 1.1 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design on the board, earlier in the merge order; id 2.4 present | yes | watches, games, live games (b); chain c + 1 ≤ a, pairs, batches n ≤ e^(a−b) (c) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI 2.7 | accepted design on the board, earlier in the merge order; id 2.7 present | yes | knives (t, η), corner knife (0.9, 0.01), Cuts_d for all large N |
| 1.1 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design on the board, earlier in the merge order; id 3.11 present | yes | widths: products add, two of width a give a + 1, #s ≤ e^(b−a), integer signal of size a |
| 1.1 | PressureLawsAndTaggedPacketsPartVI 3.12 | accepted design on the board, earlier in the merge order; id 3.12 present | yes | Fuel; selector: g ≥ 32, e^(−g) ≤ η, output of width a + b + Cg |
| 1.1 | PressureLawsAndTaggedPacketsPartVI 3.13 | accepted design on the board, earlier in the merge order; id 3.13 present | yes | reading a word: width a + C(g + |u| + 1)|u| |
| 1.1 | PressureLawsAndTaggedPacketsPartVIII 1.1 | no: not on main, in no open pull request, not in the merge order | not verifiable | deferred (D01) |
| 1.2 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design on the board, earlier in the merge order; id 2.3 present | yes | points (i, r), r > 0; "lies on"; a hue is an All ideal port, trivial hue {0} |
| 1.2 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design on the board, earlier in the merge order; id 2.4 present | yes | watches, games, live games (b); chain c + 1 ≤ a, pairs, batches n ≤ e^(a−b) (c) |
| 1.2 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design on the board, earlier in the merge order; id 4.8 present | yes | modes (b), stated for a number field; Supplies, tokError, tint, Feed, layouts, validity (c) |
| 1.2 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design on the board, earlier in the merge order; id 3.11 present | yes | widths: products add, two of width a give a + 1, #s ≤ e^(b−a), integer signal of size a |
| 1.2 | PressureLawsAndTaggedPacketsPartVI 3.12 | accepted design on the board, earlier in the merge order; id 3.12 present | yes | Fuel; selector: g ≥ 32, e^(−g) ≤ η, output of width a + b + Cg |
| 1.2 | PressureLawsAndTaggedPacketsPartVI 3.13 | accepted design on the board, earlier in the merge order; id 3.13 present | yes | reading a word: width a + C(g + |u| + 1)|u| |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 2.3 | no: not on main, in no open pull request, not in the merge order | not verifiable | deferred (D01) |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 2.5 | no: not on main, in no open pull request, not in the merge order | not verifiable | deferred (D01) |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 3.6 | no: not on main, in no open pull request, not in the merge order | not verifiable | deferred (D01) |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 3.7 | no: not on main, in no open pull request, not in the merge order | not verifiable | deferred (D01) |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 3.8 | no: not on main, in no open pull request, not in the merge order | not verifiable | deferred (D01) |
| 1.3 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design on the board, earlier in the merge order; id 2.3 present | yes | points (i, r), r > 0; "lies on"; a hue is an All ideal port, trivial hue {0} |
| 1.3 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design on the board, earlier in the merge order; id 2.4 present | yes | watches, games, live games (b); chain c + 1 ≤ a, pairs, batches n ≤ e^(a−b) (c) |
| 1.3 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design on the board, earlier in the merge order; id 4.8 present | yes | modes (b), stated for a number field; Supplies, tokError, tint, Feed, layouts, validity (c) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI 1.6 | accepted design on the board, earlier in the merge order; id 1.6 present | yes | Like, tracks with T(0, 0) = A and products; 1 and 0 alike in the trivial hue |
| 1.3 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design on the board, earlier in the merge order; id 3.11 present | yes | widths: products add, two of width a give a + 1, #s ≤ e^(b−a), integer signal of size a |
| 1.3 | PressureLawsAndTaggedPacketsPartVI 3.12 | accepted design on the board, earlier in the merge order; id 3.12 present | yes | Fuel; selector: g ≥ 32, e^(−g) ≤ η, output of width a + b + Cg |
| 1.3 | PressureLawsAndTaggedPacketsPartVIII 3.7 | no: not on main, in no open pull request, not in the merge order | not verifiable | deferred (D01) |
| 1.3 | PressureLawsAndTaggedPacketsPartVIII 3.8 | no: not on main, in no open pull request, not in the merge order | not verifiable | deferred (D01) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI 1.3 (for the Check only) | accepted design on the board, earlier in the merge order; id 1.3 present | yes | (d): the slice of 1 is 0 at every point |
| 1.3 | PressureLawsAndTaggedPacketsPartVIII 1.1 (for the Check and the paragraph on the manuscript only) | no: not on main, in no open pull request, not in the merge order | not verifiable | deferred (D01) |
| 2.4 | PressureLawsAndTaggedPacketsPartVIII 1.1 | no: not on main, in no open pull request, not in the merge order | not verifiable | deferred (D01) |
| 2.4 | PressureLawsAndTaggedPacketsPartVIII 3.7 | no: not on main, in no open pull request, not in the merge order | not verifiable | deferred (D01) |
| 2.5 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design on the board, earlier in the merge order; id 2.4 present | yes | watches, games, live games (b); chain c + 1 ≤ a, pairs, batches n ≤ e^(a−b) (c) |
| 2.6 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design on the board, earlier in the merge order; id 4.8 present | yes | modes (b), stated for a number field; Supplies, tokError, tint, Feed, layouts, validity (c) |
| 3.7 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design on the board, earlier in the merge order; id 2.3 present | yes | points (i, r), r > 0; "lies on"; a hue is an All ideal port, trivial hue {0} |
| 3.7 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design on the board, earlier in the merge order; id 2.4 present | yes | watches, games, live games (b); chain c + 1 ≤ a, pairs, batches n ≤ e^(a−b) (c) |
| 3.7 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design on the board, earlier in the merge order; id 4.8 present | yes | modes (b), stated for a number field; Supplies, tokError, tint, Feed, layouts, validity (c) |
| 3.7 | PressureLawsAndTaggedPacketsPartVI 1.6 | accepted design on the board, earlier in the merge order; id 1.6 present | yes | Like, tracks with T(0, 0) = A and products; 1 and 0 alike in the trivial hue |
| 3.7 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design on the board, earlier in the merge order; id 3.11 present | yes | widths: products add, two of width a give a + 1, #s ≤ e^(b−a), integer signal of size a |
| 3.7 | PressureLawsAndTaggedPacketsPartVIII 3.7 | no: not on main, in no open pull request, not in the merge order | not verifiable | deferred (D01) |
| 3.8 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design on the board, earlier in the merge order; id 2.3 present | yes | points (i, r), r > 0; "lies on"; a hue is an All ideal port, trivial hue {0} |
| 3.8 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design on the board, earlier in the merge order; id 2.4 present | yes | watches, games, live games (b); chain c + 1 ≤ a, pairs, batches n ≤ e^(a−b) (c) |
| 3.8 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design on the board, earlier in the merge order; id 4.8 present | yes | modes (b), stated for a number field; Supplies, tokError, tint, Feed, layouts, validity (c) |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 1.3 | accepted design on the board, earlier in the merge order; id 1.3 present | yes | (d): the slice of 1 is 0 at every point |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 1.6 | accepted design on the board, earlier in the merge order; id 1.6 present | yes | Like, tracks with T(0, 0) = A and products; 1 and 0 alike in the trivial hue |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design on the board, earlier in the merge order; id 3.11 present | yes | widths: products add, two of width a give a + 1, #s ≤ e^(b−a), integer signal of size a |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 3.12 | accepted design on the board, earlier in the merge order; id 3.12 present | yes | Fuel; selector: g ≥ 32, e^(−g) ≤ η, output of width a + b + Cg |
| 3.8 | PressureLawsAndTaggedPacketsPartVIII 3.8 | no: not on main, in no open pull request, not in the merge order | not verifiable | deferred (D01) |
| 3.9 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design on the board, earlier in the merge order; id 2.3 present | yes | points (i, r), r > 0; "lies on"; a hue is an All ideal port, trivial hue {0} |
| 3.9 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design on the board, earlier in the merge order; id 2.4 present | yes | watches, games, live games (b); chain c + 1 ≤ a, pairs, batches n ≤ e^(a−b) (c) |
| 3.9 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design on the board, earlier in the merge order; id 4.8 present | yes | modes (b), stated for a number field; Supplies, tokError, tint, Feed, layouts, validity (c) |
| 3.9 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design on the board, earlier in the merge order; id 3.11 present | yes | widths: products add, two of width a give a + 1, #s ≤ e^(b−a), integer signal of size a |
| 3.9 | PressureLawsAndTaggedPacketsPartVI 3.12 | accepted design on the board, earlier in the merge order; id 3.12 present | yes | Fuel; selector: g ≥ 32, e^(−g) ≤ η, output of width a + b + Cg |
| 4.10 | PressureLawsAndTaggedPackets §2.10 | open head 4300cfd, §2.10 | yes | designs: owner, M, I, bands, centres, goals, pad, v |
| 4.10 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design on the board, earlier in the merge order; id 2.3 present | yes | points (i, r), r > 0; "lies on"; a hue is an All ideal port, trivial hue {0} |
| 4.10 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design on the board, earlier in the merge order; id 2.4 present | yes | watches, games, live games (b); chain c + 1 ≤ a, pairs, batches n ≤ e^(a−b) (c) |
| 4.10 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design on the board, earlier in the merge order; id 4.8 present | yes | modes (b), stated for a number field; Supplies, tokError, tint, Feed, layouts, validity (c) |
| 4.10 | PressureLawsAndTaggedPacketsPartVI 1.6 | accepted design on the board, earlier in the merge order; id 1.6 present | yes | Like, tracks with T(0, 0) = A and products; 1 and 0 alike in the trivial hue |
| 4.10 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design on the board, earlier in the merge order; id 3.11 present | yes | widths: products add, two of width a give a + 1, #s ≤ e^(b−a), integer signal of size a |
| 4.10 | PressureLawsAndTaggedPacketsPartVII 2.5 | no: not on main, in no open pull request, not in the merge order | not verifiable | deferred (D01) |
| 4.10 | PressureLawsAndTaggedPacketsPartVI 1.3 (for the third Check only) | accepted design on the board, earlier in the merge order; id 1.3 present | yes | (d): the slice of 1 is 0 at every point |
| 4.11 | PressureLawsAndTaggedPackets §2.9 | open head 4300cfd, §2.9 | yes | Scale(m, L, a): m > 0, L a power of 2, m ≤ L ≤ 2m, a > 0; Cube(w): abs(har_σ(y)) ≤ e^w/2 |
| 4.11 | PressureLawsAndTaggedPackets §2.10 | open head 4300cfd, §2.10 | yes | designs: owner, M, I, bands, centres, goals, pad, v |
| 4.11 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design on the board, earlier in the merge order; id 2.4 present | yes | watches, games, live games (b); chain c + 1 ≤ a, pairs, batches n ≤ e^(a−b) (c) |
| 4.11 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design on the board, earlier in the merge order; id 4.8 present | yes | modes (b), stated for a number field; Supplies, tokError, tint, Feed, layouts, validity (c) |
| 4.11 | PressureLawsAndTaggedPacketsPartVI 1.6 | accepted design on the board, earlier in the merge order; id 1.6 present | yes | Like, tracks with T(0, 0) = A and products; 1 and 0 alike in the trivial hue |
| 4.11 | PressureLawsAndTaggedPacketsPartVI 3.12 | accepted design on the board, earlier in the merge order; id 3.12 present | yes | Fuel; selector: g ≥ 32, e^(−g) ≤ η, output of width a + b + Cg |
| 4.11 | PressureLawsAndTaggedPacketsPartVII 2.5 | no: not on main, in no open pull request, not in the merge order | not verifiable | deferred (D01) |
| 4.11 | PressureLawsAndTaggedPacketsPartVII 3.8 | no: not on main, in no open pull request, not in the merge order | not verifiable | deferred (D01) |
| 4.11 | PressureLawsAndTaggedPacketsPartVII 4.11 | no: not on main, in no open pull request, not in the merge order | not verifiable | deferred (D01) |

- Source locators checked: the 11 Locator lines against 8 library files at commit 25d68c0 (Correction, Shares, Sharing, Reserve, Tokens, Vocabulary, Perturb, Layout; no `sorry`, `admit` or `axiom` in any), and 11 manuscript locators of OAI26RHE (Definition 3.120, Lemmas 3.121, 3.122, the token lemma's proof, 3.6.8, Lemma 3.138, 3.6.14, Definitions 3.139, 3.140, 3.6.15, 3.6.16), running heads read on pp. 250, 251, 254, 255, 257, 278, 279, 280.
- Library declarations opened at the pin: none beyond those the README names; `Suggested.lean` imports `Mathlib.Analysis.SpecialFunctions.Log.Basic` only, and no near-match of its 15 declarations is in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations: 68 needs items; 51 resolve (3 to PressureLawsAndTaggedPackets §§2.9 and 2.10 at its open head 4300cfd, 48 to Parts V and VI in their accepted designs); 17, to Parts VII and VIII, are the subject of D01.
- Automatic checks: all passed at this head. My runs: `depcheck: 102 roadmaps, 445 edges, 0 problem(s)` (no UPWARD or CYCLE line) and `sections: 0 finding(s)`; neither reads the unsigned citations of Parts V–VIII (D02).
- Elaboration: `lake env lean` on `Suggested.lean` gives six `declaration uses 'sorry'` warnings and nothing else; no `set_option`, no sorried data, no binder lost.
- Filed text: 11 sections compared (with Scope, Notation and conventions, Owned elsewhere and Why it matters; board issue 40990); departures: none. Beyond the filed text: 2.4(e), 2.6(g), allocations to any triple in 2.4(a), the Checks and `Suggested.lean`; one route step differs and is right in both forms (2.6(d): `e^(2.5t) ≥ t·e^t` here, `≥ 10^(−5)·e^(2t)` as filed).
- Metadata: `topic = "math.NT"`, `core = true`; nothing outside the folder changes; no fingerprint of a unit on main changes.
- End goals of the Summary: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open roadmap pull requests, TateShafarevichFiniteness is on main; the Summary and the description name the same chain.

Downstream use: lane theorem 4.11(d) (Part X's perturbation game, per Downstream consumers), 11 clauses: number field → Mathlib `NumberField`; live G → PressureLawsAndTaggedPacketsPartV 2.4(b); input of d → 4.10(c), designs from PressureLawsAndTaggedPackets §2.10, admissible noise from PressureLawsAndTaggedPacketsPartV 4.8(c); Scale → PressureLawsAndTaggedPackets §2.9; valid layout → PressureLawsAndTaggedPacketsPartV 4.8(c); prefix fuel and B_f → PressureLawsAndTaggedPacketsPartVII 4.11(b) (D01); 32 ≤ A ≤ g → reals; vocabularies at t_A ≥ A → 3.9(c), supplied by 3.9(e); Win and n_K → PressureLawsAndTaggedPacketsPartV 2.4(a), Mathlib `Module.finrank`; Cube(targetWidth) → PressureLawsAndTaggedPackets §2.9 and 4.10(e); Upshot → 4.10(b), with Pure from PressureLawsAndTaggedPacketsPartVII 2.5(b) (D01).
Downstream use: response table 3.9(e) (the constants of Part X's gate step), 7 clauses: characteristic 0 → Mathlib `CharZero`; Fuel(focus σ, C) for every σ → PressureLawsAndTaggedPacketsPartVI 3.12; reserve → 2.6(a); 1 ≤ m ≤ L ≤ 2m → naturals; response table and address → PressureLawsAndTaggedPacketsPartV 4.8(c); Vocabulary → 3.9(c), with request 3.9(b), Sound 3.7(a), allowance 2.6(a), tokError PressureLawsAndTaggedPacketsPartV 4.8(c); route through 3.8(b) and 1.3(b) → PressureLawsAndTaggedPacketsPartVIII 3.7, 3.8 (D01).
Downstream use: payment theorem 2.6(e)/(g), 6 clauses: C, A, t → ℝ; reserve → 2.6(a) `reserve`; allocation → 2.4(a) `Allocation`; cost with speed, bonus, shape → 2.6(a); precision → 2.4(a); existence of α, β → `Allocation.payment`, which elaborates.

Overlap check: read PressureLawsAndTaggedPacketsPartXII, PressureLawsAndTaggedPacketsPartXI, PressureLawsAndTaggedPacketsPartII, ArithmeticTensorProductFormulaPartIV and PressureLawsAndTaggedPackets (ArithmeticTensorProductFormulaPartVII has no head I could read; the lists of roadmaps on main and by results are empty). Shared objects: designs, Scale and Cube, owned by PressureLawsAndTaggedPackets §§2.9–2.10 and cited here; nothing else shared. A search of main and of every open head for the token lemma, the width potential and the perturbation gate finds this roadmap alone, and none of the five `Suggested.lean` files declares an allocation, precision, radius, centre, shape, reserve, speed, bonus or cost.

Source independence: 12 passages compared with 2 sources (the comparison paragraphs of 1.3, 3.8, 3.9, 4.11 and the Scope against OAI26RHE at Lemmas 3.121, 3.122, the token lemma's proof, Lemma 3.138, 3.6.14 with Definitions 3.139–3.140 and 3.6.15; the definitions of 1.2, 2.4, 2.6, 3.7, 3.9, 4.10 and the docstrings of `Suggested.lean` against the docstrings of the Gate files), none shared beyond formulas, declaration names and one phrase of six words; largest share OAI26lib, 11 of 11 Locator lines, against 11 manuscript locators; contents compared with OAI26lib, a folder of modules with no table of contents: eleven sections in four layers against seven files, in the order the needs force (1.2, 1.3, 2.4, 2.6 → 3.7; 2.5, 3.7 → 3.8 → 3.9 → 4.11), Layers 1 and 2 independent of each other: independent.

Research link: the token lemma (3.8) and the lane transaction (4.11) are the Lean form, at the prime 2, of the token lemma (Lemma 3.121, 3.6.5) and the perturbation lemma (Lemma 3.138, 3.6.14) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed), feeding that collection's gate step. Rests on the README and both sources.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published, personal and fit for openai/math, whose Gate files (commit 25d68c0, read as text) carry every headline (Game.correct, Token.pay, Game.grow, Token.vocabulary, Token.responses, Lane.perturb) without sorry. Field: number theory. Authors OpenAI; none matches the pull request's author.

## Not verifiable

- The 17 citations of PressureLawsAndTaggedPacketsPartVII (2.5, 3.8, 4.11) and PressureLawsAndTaggedPacketsPartVIII (1.1, 2.3, 2.5, 3.6, 3.7, 3.8): neither part is on main or in an open pull request, and neither has an accepted design (D01).
- The ids of PressureLawsAndTaggedPacketsPartX named in Downstream consumers, in Scope and in the comparison paragraph of 4.11 (its 1.5(f)–(h), 2.7, 2.8(b), 3.9, 3.10(f), 4.11): Part X has no readable design.
- The statements cited from Parts V and VI were read in their accepted designs on the board, not in a pull request; their ids can still move before those parts are opened.
- The library was read as text at commit 25d68c0 and not built; that each cited declaration has a closed proof term rests on the absence of `sorry`, `admit` and `axiom` in the eight files.

## Source issues

- none

## For the human reviewers

- Licence: in `Suggested.lean`, `precision`, `radius`, `Center`, `shape`, `reserve`, `speed`, `bonus`, `cost`, `Allocation.center` and `Allocation.window` share names and statements with `Token.*` in openai/math, Sharp/Gate/Shares.lean and Reserve.lean (commit 25d68c0; the repository states Apache-2.0).

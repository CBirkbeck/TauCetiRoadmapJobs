<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43534#issuecomment-8019847786 -->
Review (claude) of 77a9d64

Verdict: accepted

**Source independence:** 18 passages compared with 6 source texts (OAI26lib: Tie.lean, Crown.lean, Prefix.lean and Lane.lean read in full, Hartley.lean at norm_le_har and abs_har_le; OAI26RHE at pp. 246, 247, 249, 259 and 260), none shared beyond formulas and declaration names; largest share OAI26lib, 12 of the 12 Locators lines (OAI26RHE in 7 of them); contents compared with OAI26RHE 3.6.4 and 3.6.8: independent. The four layers correspond to the four library files in order; that order is forced by the needs (2.5 needs 1.2 and 1.3; 3.8 needs 2.5 and 2.6; 4.11 needs 3.10), and it is the order of the filed text.

**Research link:** the tie, rows, the prefix relation and the seed transaction are the case P = 2 of the power lemma (Lemma 3.118) and of the encoding of initial digits (3.6.8) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed), in the form its Lean library states. Rests on the README and on both sources as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics, and importance and fit for the OpenAI collection, whose library (openai/math, lean/OAI/NumberTheory/RankCircuits/Sharp/Gate, commit 25d68c0, read as text) carries all four headline targets. Field: number theory. No source author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: no finding. Both findings of the earlier round are repaired (the Check "Why t = 1/2" of 1.1 now states which implication fails on each side of 1/2, and the name Bound is cited from PressureLawsAndTaggedPacketsPartVI §3.11 and owned there alone), and its small correction is applied. All twelve sections were read again against the four library files and the manuscript, every route was recomputed, and every citation of Parts V and VI was resolved against their present texts. There are two small corrections and one format note, none blocking.

Source independence: 18 passages compared with 6 source texts (OAI26lib: Tie.lean, Crown.lean, Prefix.lean and Lane.lean read in full, Hartley.lean at norm_le_har and abs_har_le; OAI26RHE at pp. 246, 247, 249, 259 and 260), none shared beyond formulas and declaration names; largest share OAI26lib, 12 of the 12 Locators lines (OAI26RHE in 7 of them); contents compared with OAI26RHE 3.6.4 and 3.6.8: independent. The four layers correspond to the four library files in order; that order is forced by the needs (2.5 needs 1.2 and 1.3; 3.8 needs 2.5 and 2.6; 4.11 needs 3.10), and it is the order of the filed text.

Research link: the tie, rows, the prefix relation and the seed transaction are the case P = 2 of the power lemma (Lemma 3.118) and of the encoding of initial digits (3.6.8) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed), in the form its Lean library states. Rests on the README and on both sources as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics, and importance and fit for the OpenAI collection, whose library (openai/math, lean/OAI/NumberTheory/RankCircuits/Sharp/Gate, commit 25d68c0, read as text) carries all four headline targets. Field: number theory. No source author matches the pull request's author.

## C01 — The plan's supplier entries still say that Parts V and VI are "triaged, not yet designed".

In `design/plan.json`, the `what` text of the supplier entries for PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI ends "triaged, not yet designed", and describes the cited sections by "its filed §3", "its filed §4" and so on. Both texts now exist: Part V as an accepted package on the board (its README has 2.3 "Tripods, normals and stages", 2.4 "Watches and games" and 4.8 "The three premises"), and Part VI as an open roadmap pull request (head 513bead) with the sections 1.2, 1.3, 1.5, 1.6, 2.7, 3.11 and 3.12. A reader of the plan would conclude that the cited ids are still expectations. Drop the clause "triaged, not yet designed" from both entries; nothing else in the plan depends on it.

## C02 — The locators of 4.12 say that the seed gate of PressureLawsAndTaggedPackets §2.9 "plays" the transaction, which that section does not say.

The sentence after the locators of 4.12 reads "This is the lane task that the seed gate of PressureLawsAndTaggedPackets §2.9 plays on every lane". In PressureLawsAndTaggedPackets §2.9 (head of its open pull request), SeedGate(D) is a statement about desks, with no game in it; the text that plays the seed transaction on all lanes is the route of the gate step, PressureLawsAndTaggedPacketsPartV §4.9, step "The seed gate". A reader looking in §2.9 for a move on lanes finds none. Would "the lane task that the proof of the seed gate SeedGate of PressureLawsAndTaggedPackets §2.9 plays on every lane (PressureLawsAndTaggedPacketsPartV §4.9)" do? No statement changes.

## N01 — The letter h stands both for the horizontal normal and for a hue.

In the Conventions, "below(c) = cut_h(c)" and "the horizontal normal h" use h for the normal, while "x ≡ y mod h" and "A *hue* h" use it for a hue; PressureLawsAndTaggedPacketsPartVI writes hues χ for this reason. One clause in the bullet "Stages, points and ports" saying that h is a hue except in cut_(±h) would do.

## The earlier findings, one by one

- **F01 (P2), the Check "Why t = 1/2" of 1.1: repaired.** The passage now reads "for r > 0 one of the two implications of the route of (c) fails: a < lo(r) gives b > (1 − t + η)r, which is at least hi(r) only when t ≤ 1/2, and a > hi(r) gives b < (1 − t − η)r, which is at most lo(r) only when t ≥ 1/2", with the second instance d = (0.4, 0.1). Recomputed: (1 − t + η) ≥ (t + η) iff t ≤ 1/2; (1 − t − η) ≤ (t − η) iff t ≥ 1/2; at (0.4, 0.1), r = 1: lo = 0.3, hi = 0.5, a = 0.2 gives b = 0.8 > 0.5, a = 0.6 gives b = 0.4 ∈ [0.3, 0.5]. No other sentence states either implication off t = 1/2.
- **F02 (P2), two owners of Bound: repaired.** Conventions: "*Bound(z, b, c)* is that of PressureLawsAndTaggedPacketsPartVI §3.11: c is admissible in z and abs(σ(c)) ≤ e^b at every active σ"; "Scope and ownership" lists "widths and Bound (PressureLawsAndTaggedPacketsPartVI §3.11)" under what is cited and no longer under what is owned; the contract reads "the condition Bound(z, b, c)". Part VI §3.11 at the head of its pull request has the same definition word for word in content and owns "Width and Bound with their laws". The pattern elsewhere: Pure, the prefix relation, prefix fuel and the integral prefix code are cited by PressureLawsAndTaggedPacketsPartIX (head of its pull request) from this roadmap's 2.5(b), 3.8(a) and 4.11(b)–(d) and stated nowhere else; tint is owned by Part V §4.8(c) and cited here; no second owner found.
- **C01 of that round (modes over a field that is not a number field): applied.** The Conventions now read modes "as in PressureLawsAndTaggedPacketsPartVI §3.11, with O_K the integral closure of ℤ in K and the active embeddings among the ring maps K → ℂ, of which a field of positive characteristic has none"; Part VI §3.11 opens with exactly this reading ("Modes of a field").
- **The first round's finding on the missing texts of Parts V and VI** was answered as not actionable in this package and is settled; it is not raised again. The facts have moved further: Part VI is now an open roadmap pull request and its 28 citations resolve in the section check; Part V is an accepted package on the board, not yet a roadmap pull request, and its 13 citations are the only lines the section check still prints.

## Citations of other roadmaps, resolved now

Part V read at its accepted package on the board; Part VI, PressureLawsAndTaggedPackets and RankAndOrderOfVanishing at the heads of their open pull requests.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1–1.3, 2.5, 3.8, 3.9 | PressureLawsAndTaggedPacketsPartV §2.3 | yes, "2.3 Tripods, normals and stages" | yes: (d) stage over a field, commutative K-algebra, Tot, K-linear slices; (e) ports, All, ideal, Ge, Le, rate, positive, point with r > 0, "lies on", hue = All ideal port | |
| 1.4, 2.7, 3.10, 4.11, 4.12 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, "2.4 Watches and games" | yes: (a) watch values positive (and rooted), Get(g) = Win(e^(−g)); (c) Win of a predicate true on every scope at c ≥ 0, weakening, composition with a + b ≤ c, finite families, Get(a) and Get(b) with c + 1 ≤ a, b | |
| 3.10, 4.11 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, "4.8 The three premises" | yes: (b) modes, admissible, active, of a number field; (c) tint(ϖ, m, j) = 1 for j < m and ϖ for j ≥ m | |
| 1.2, 1.3, 2.6 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes: (b) finite sums, a port containing every s_i x contains x, ⊤ and ⊥ All ideals, ideal ports scalar | |
| 1.1–1.3, 2.5, 2.6, 3.8, 3.9 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes: (a) below, above, Lt, Gt All and scalar, products for c, d ≠ 0, cuts fix their own port and kill the other; (c) location of a rate; (d) slab laws, slab criterion both ways, s_p(1) = 0, closure of "lies on" | |
| 1.1–1.3 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes: forms are linear in each variable and carry the form property; (a) All ports Hardy; (b) product, flip, differences, blade after a form; (d) Double and its port clause | |
| 2.6, 3.8, 3.9 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes: Like an equivalence compatible with sums and scalars; tracks All and scalar with the product law; On gives every window; a window passes to δ ≤ ε | hues written χ there |
| 1.1, 1.3, 1.4, 2.7 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes: knife, lo, hi; (b) select a form of rate r_p; (c) s_p(xy) for rate a > hi(r), 0 for a < lo(r); Cuts_d for all large N | |
| 1.4, 2.7, 3.10, 4.11 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes: modes of any field; Width (finite range, admissible, bounds at active σ); Bound; (a) monotone, products add, difference a + 1, Bound gives b + a to cx, #s ≤ e^(b − a) | |
| 1.4, 2.7, 3.10, 4.11 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes: Fuel(z, C): C ≥ 1, D ≥ 1, 10⁶ + D ≤ C; (c) g ≥ 32, e^(−g) ≤ η, widths a, b give Get(g) of v of width a + b + Cg with Cuts_d | |
| 4.11, 4.12 | PressureLawsAndTaggedPackets §§1.10 and 2.9 | yes | yes: §2.9 Scale and Cube of y ∈ O_K; §1.10 a cube at w bounds abs(σ(y)) by e^w/2 through the coordinates at σ and σ̄ | 4.12 uses the weaker e^w |

Named for comparison only and found with the cited headings: PDE §7.3 (Paraproducts), DispersiveHarmonicAnalysis §2.2 (Bilinear Fourier multipliers and the Coifman–Meyer theorem), EntropyAndSourceCoding §2.1 (Prefix codes), TypeTwoComputability §0.2 (Prefix codes), RankAndOrderOfVanishing §4.1 (the prime count).

## Adversarial table

Values computed in this round. "lib" is OAI26lib at commit 25d68c0, read as text.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(c) and the repaired Check "Why t = 1/2" | (1/2, 0.1), (0.6, 0.1), (0.4, 0.1) at r = 1 | t = 1/2: lo + hi = 0.4 + 0.6 = 1; a = 0.3 gives b = 0.7 > 0.6 and tie = s_p(xy) − 0 − s_p(yx) = 0. t = 0.6: lo = 0.5, hi = 0.7, a = 0.4, b = 0.6 in the band. t = 0.4: lo = 0.3, hi = 0.5; a = 0.2, b = 0.8 > 0.5; a = 0.6, b = 0.4 in the band, tie = −select(y, x) | true; lib `near` has hd : t = 1/2 | none |
| 1.1 Checks "Near at r ≤ 0", "The unit" | r = 0, r = −1; x = y = 1 | lo(0) = hi(0) = 0; lo(−1) = −0.4 > −0.6 = hi(−1); s_p(1) = 0, rate 0 < lo(r_p), 0 − 0 − 0 | true | none |
| 1.1(d), 1.2(a)–(d) | ports (P, A, P), (A, P, P); a = b = 2 | tie(x − x′, y) + tie(x′, y − y′) = tie(x, y) − tie(x′, y′); P·A ⊆ P for an ideal; tie(2x, 2y) = 4·tie(x, y), so Tied(2x, 2y, 2z) would force 2·s_p z = 0 | as stated; lib tie_port (V any port), localize (V All), on, ideal, congr, scale | none |
| 1.3 diagonal lemma (headline) | route at c = b, then c = a; ℤ with ϖ = 2, k = 1, x = 4, 2; ϖ = 4, k = 0, x = 2 | tie(x, x) − 2·tie(u, v) = tie(u, u) + tie(v, v) with parts in Lt(2c), Gt(2c), 2c ≠ 0; above(a)∘below(b) = slab(a, b); s_p(y²) = tie(y, y) + 2·select(y, y); rates of y² in [2a, 2b], 2a > 0; 16 ∈ 8ℤ, 4 ∈ 4ℤ; 4 ∉ 8ℤ; 4 ∈ 4ℤ and 2 ∉ 4ℤ | as stated; lib diagonal: P, Q All, V, W ports, twice, strict | none |
| 1.4 ties in a live game | C = 1, g = 32; C = 1, g = 2; Get rule at a = b = g + 1, c = g | a + b + C(g + 1) + 2 ≤ a + b + 2Cg iff C + 2 ≤ Cg: 3 ≤ 32; 3 > 2; c + 1 = g + 1 ≤ g + 1; e^(−(g+1)) ≤ e^(−g) ≤ η | as stated; lib Game.tie, width a + b + 2Cg | none |
| 2.5 layers, Pure, purity under a diagonal tie | B_n = A, {0}; 3^nℤ₃; ports (B_Ln, B_2Ln, B_(2Ln+1), B_(Ln+1)) | four laws hold for A and {0}; 2 ∉ 3ℤ₃; twice at 2Ln lands in B_(2Ln+1), strict at Ln gives B_(Ln+1); Pure(1, p, p): 1·n = n | as stated; lib Layers, Pure (quiet, level, next), Pure.tie | none |
| 2.6(c), (d) rows | η = 1/8, r = 1, a = 3/8, 5/8; knife (1/2, 0.45), a = 0.05; L = 1 | r ≤ (8/3)a ≤ 4a; 2a/r ≤ 1 + 2η; r/(2a) ≤ 1 + 4η; abs(log 0.75) = 0.2877, log 1.25 = 0.2231 ≤ 0.5; log 10 = 2.3026 > 1.8; 4η + ε − 8ηL ≤ ε − 4ηL iff L ≥ 1 | as stated; lib log_near, Row.double (L ≥ 1, i, j ≤ L, i + j = m) | none |
| 2.7 power lemma at 2 (headline) | L = 1, 2, 4, 8; indices at 2L = 2 | 4L + 2L + 1 = 7, 13, 25 ≤ 8, 16, 32; 2(Lw + (L − 1)·2Cg) + 2Cg = 2Lw + (2L − 1)·2Cg; widths w, 2w + 2Cg, 4w + 6Cg, 8w + 14Cg; (min(m, 1), m − 1) = (0, 0), (1, 0), (1, 1); ties 2L − 2 + k = 3, 8; factors of x in y_m: m for m ≤ L and L + (m − L) for m > L | as stated; lib make: cost 4L·e^(−g), 2L + 1 ties, min i L and i − L | none |
| 3.8 prefix relation | L = 4, m = 2, tint = (1, 1, ϖ, ϖ); L = 1, g = 32 | c = (1, ϖ, 1, ϖ): 1, ϖ, ϖ², ϖ³; row window at centre log r_o with radius e^(−4g) − 4ηL ≥ 0; 4e^(−256) ≤ e^(−128) | as stated; lib Prefix, of_rows, quiet | none |
| 3.9 decoding and recovery (headline) | i < L, j < i, j > i; 2^nℤ₂ with ϖ = 2, 4, 1; (u_0, u_1) = (1, −1), (4, 4), (4, 1) | L(n + 1) ≥ Ln + 1 + i iff i ≤ L − 1; L(n + 1) + j ≥ Ln + 1 + i; Ln + j ≥ Ln + 1 + i for j > i; ϖ = 4, n = 1, u = 1: 4 ∈ 4ℤ₂ but 1 ∉ 2ℤ₂; ϖ = 1: 1 ∉ 2ℤ₂; sums −1 (level 0), 12 (level 2), 6 (level 1) | as stated; lib Decode (quiet, step), transfer, power, unpower, recover, decode | none |
| 3.10 prefix code | g = 32; L = 1, 2, 4; C = 1, W = 0 | 4L²e^(−t) = 4L^(−6)e^(−8g); log cost −254.61 (L = 1), −262.93 (L = 4) ≤ −33; 4ηL = 4L^(−7)e^(−8g) ≤ e^(−4g); slack 16C(g + log L) + LW(g + log L − 1) + L(g + log L) = 544, 588.48 ≥ log L | as stated; lib budget = 16C + W + 1, code (wide mode) | none |
| 4.11 integral signals, prefix fuel | ℚ(√2), (√2 − 1)^n; ℚ(i), ϖ = 1 + i; (m, L) = (1, 4); L = 4, m = 2 | 0.414^n and 2.414^n; √2 = 1.414 ≤ e, log √2 = 0.3466; abs(σϖ)^n ≤ e^(nW) ≤ e^(LW); β ≥ 17, B ≥ 17000; Scale(1, 4, a) fails as 4 > 2; n = (0, 1, 0, 1) | as stated; lib Width.integer, Crown.Fuel, integral (uses hs.lower, hs.dyadic only), tint_factor | none |
| 4.12 seed transaction (headline) | ε = 1, e^(−1), 10^(−3), e^10; L = 1, 4; z = 1 + i | g_ε = 32, 33, 38.91, 22; e^(−128)ε⁴ ≤ ε/100; e^(−33) = 4.66·10^(−15) ≤ 0.9; 34 ≤ 69.31; 42.29 ≤ 898.72; β(g + log L) + 2 ≤ 100β·log(2L/ε) − 2β + 2; (2² + 0²)/2 = 2 = abs(1 + i)²; 2e^X ≤ e^(X+2)/2 as 4 ≤ 7.39 | as stated; lib seed: cost 0.9·(L·ε), Cube(L·w + L·(D·log(2L/ε))) | none |
| Conventions: Bound cited from Part VI (repair) | ℚ(i), c = 1 + i, (1 + i)/2 | √2 ≤ e; (1 + i)/2 is a root of x² − x + 1/2, not integral | true; one owner | none |
| Conventions: modes over any field (repair) | 𝔽₃(t); ℚ | no ring map 𝔽₃(t) → ℂ (3 ↦ 0), so no active embedding; over ℚ the reading is Part V's | agrees with Part VI §3.11 | none |

## Checks run

The dependency check:

```
candidate: PressureLawsAndTaggedPacketsPartVII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)
note: supplier PressureLawsAndTaggedPacketsPartVI of PressureLawsAndTaggedPacketsPartVII is not in the merge order; it must be inserted before PressureLawsAndTaggedPacketsPartVII
depcheck: 108 roadmaps, 491 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. This roadmap goes after Parts V and VI.

The section check prints 13 lines of one form, on lines 73, 103, 121, 137, 184, 234, 275, 302, 324 (2), 366 (2) and 393, then a line saying that the citations of PressureLawsAndTaggedPacketsPartVI (head 513bead) and PressureLawsAndTaggedPackets (head 4300cfd) were read at the heads of their open pull requests, and its summary:

```
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVII/README.md:73: PressureLawsAndTaggedPacketsPartV §2.3: no roadmap has that name
sections: 13 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 13 are citations of Part V (§2.3 six times, §2.4 five, §4.8 twice): the settled first-round finding. Each cited section exists in Part V's accepted package (table above). No CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

No Lean file exists at the design stage: this lane does not elaborate, and nothing was elaborated.

## Verified sound

- **Sampled targets (all twelve sections), against the library.** Tie.lean (1.1–1.4), Crown.lean (2.5–2.7), Prefix.lean (3.8–3.10) and Lane.lean (4.11–4.12) read in full: every declaration named on the twelve Locators lines is there, with the hypotheses and constants of the README (among them: tie_port for any port V, Tied.localize for an All port V; diagonal with P, Q All and V, W ports; Row with radius ε − 4ηL; make with cost 4L·e^(−g) and width Lw + (L − 1)·2Cg; Prefix with centre log r_o − log L and radius e^(−4g); Decode with its two clauses; code with Get(g + 1) and budget 16C + W + 1; Fuel.B = 1000·budget; seedPrecision = 32 − log ε; seed with 0.9·(L·ε)). Hartley.lean has norm_le_har and abs_har_le (abs(har) ≤ 2·norm). 3.10(b), 4.11(e) and 4.12(c) go beyond the library, as the README says, and their routes were recomputed.
- **Manuscript locators (7 places).** Definitions 3.116, 3.117 and Lemma 3.118 on the page printed 246 (0 < ε < 1/10, 0 < δ ≤ 1, width Pw + C·log(2/(εδ)), level(S) = P·level(x)); Example 3.119 and "Selecting frequencies above the mean" on 247 (operations K_k, P − 1 reserved axes, inclusion–exclusion); "Exact divisibility" on 249; "Multiplying the order at a prime P" on 259; "Encoding the initial digits" on 259–260 (multipliers π^i, min_i(P·l_i + i), 0 < β < 1/10, cost Lβ, width Lw + C·L·log(2/β)). Page numbers read from the running heads.
- **Mathlib at the pin (5 declarations opened).** `NumberField.Embeddings.finite_of_norm_le` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean; K a number field, A a normed algebraically closed field with a normed ℚ-algebra structure; the set of integral x with every K →+* A bounded by B is finite); `Real.log_le_sub_one_of_pos` (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean); `Real.add_one_le_exp` (Mathlib/Analysis/Complex/Exponential.lean); `AddValuation.map_add_of_distinct_val` (Mathlib/RingTheory/Valuation/Basic.lean, with the minimum); `NumberField.RingOfIntegers` (Mathlib/NumberTheory/NumberField/Basic.lean).
- **Supplier order.** No `*Needs:*` line names a later part; Parts IX, X and XII occur as consumers only; every list of another roadmap's sections carries the roadmap's full name and `§§`. The plan declares no gap, and the README has no "must provide" line.
- **Duplication.** The pinned Tau Ceti has no stage, knife, tie or prefix relation (its declarations with "Tie" in the name concern cocycles); "From Tau Ceti: no declaration is consumed" is right. Among the roadmaps, Tied, Row, Decode and the seed transaction are stated here alone.

Overlap check: read PressureLawsAndTaggedPacketsPartIX, PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartXI, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartIII (no roadmap on main is listed as close), and Part V's accepted package; nothing shared: Bound, Width, Fuel and the selector are owned by PressureLawsAndTaggedPacketsPartVI and cited here; tint and modes by PressureLawsAndTaggedPacketsPartV; Pure, the prefix relation and prefix fuel by this roadmap and cited by PressureLawsAndTaggedPacketsPartIX.

- **Organisation and completeness.** Four layers named by their mathematics; twelve numbered sections, each with its hypotheses, a locator, a status and a `*Needs:*` line; no sentence says that the roadmap follows a source. The 34 Checks are true and each tests something (values in the table).
- Downstream use: the seed transaction 4.12(b) (the lane task of the seed gate; from the Downstream consumers and the filed "Why it matters"), 9 clauses: number field and O_K → Mathlib; prefix fuel and B → 4.11(b); Fuel(wide, C) → PressureLawsAndTaggedPacketsPartVI §3.12; live game, Win, watch → PressureLawsAndTaggedPacketsPartV §2.4; Scale, Cube → PressureLawsAndTaggedPackets §2.9; Prefix → 3.8(a); Pure → 2.5(b); stage, hue, track, point → PressureLawsAndTaggedPacketsPartV §2.3 and PressureLawsAndTaggedPacketsPartVI §1.6; g_ε → 4.12.
- Downstream use: decoding of a prefix relation 3.9(d) (the recovery PressureLawsAndTaggedPacketsPartX applies), 6 clauses: layers → 2.5(a); Decode → 3.9(a); Prefix → 3.8(a); congruence modulo a hue → PressureLawsAndTaggedPacketsPartVI §1.6; Level → 2.5(a); hue → PressureLawsAndTaggedPacketsPartV §2.3.
- Downstream use: the integral prefix code with tint, 4.11(c)–(d) (the front of the perturbation gate of PressureLawsAndTaggedPacketsPartIX, which cites 4.11(b)–(d) at its head), 7 clauses: prefix fuel → 4.11(b); live game, Get → PressureLawsAndTaggedPacketsPartV §2.4; Scale → PressureLawsAndTaggedPackets §2.9; bounds at Arch K → Mathlib and PressureLawsAndTaggedPackets, Conventions; tint → PressureLawsAndTaggedPacketsPartV §4.8(c); Prefix → 3.8(a); the exponent n ≤ L → 4.11(d).
- Filed text: 13 sections compared (§§1–13, with the recalled statements (R1)–(R5) and "Why it matters", board issue 40973); departures: none. §§1–12 are carried clause by clause with the same hypotheses and constants; §13 is the comparison section; (R5)'s name Bound is carried as `cited: PressureLawsAndTaggedPacketsPartVI §3.11`; "Part I §8", "Part V §§3, 4, 8" and "Part VI §§2, 3, 5, 6, 7, 11, 12" follow those texts to the ids they have now.

## Beyond the filed text

3.10(b), 4.11(e) and 4.12(c), each beside the filed clause and implying it; the reading of modes over a field that is not a number field (cited to Part VI §3.11); the witness for Bound; 34 Checks.

## Not verifiable

- Part V is an accepted package on the board and not yet a roadmap pull request, and Part VI's pull request is a draft: their ids can still move. The citations were resolved against those texts as they are now.
- "Near(l, ε, a, x) of PressureLawsAndTaggedPacketsPartVIII", and what Parts X and XII take: Parts VIII and X have filed texts only on the board.
- That a tie can be nonzero off the band when t ≠ 1/2: no stage was built; the Check claims only that no law of the selector forces it to vanish.
- The library was read as text and not built.
- Automatic checks set aside as false positives: none. The 13 UNRESOLVED lines are true of the content repository and are the settled first-round finding.

## Source issues

- none

## For the human reviewers

- Order: the section check cannot pass until PressureLawsAndTaggedPacketsPartV is in the content repository; its accepted board package has all three cited sections (2.3, 2.4, 4.8). This roadmap is placed after Parts V and VI.
- Licence: the four layers restate, declaration by declaration, four files of openai/math (lean/OAI/NumberTheory/RankCircuits/Sharp/Gate: Tie, Crown, Prefix, Lane; Apache-2.0 per `sources.toml`); routes are prose, no Lean is quoted.
- Licence: both sources are machine-written and unrefereed (`sources.toml` says so); the scope rests on the maintainers' decision 1 alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "77a9d640e6d8d6c72b0ed1daffa4d45fc1b55ce4", "job": "REV-DESIGN-PressureLawsAndTaggedPacketsPartVII~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->

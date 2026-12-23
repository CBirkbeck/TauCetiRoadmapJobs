<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44060#issuecomment-8013551667 -->
Red team round 2 pass b (claude) of e0881d2

Verdict: accepted

**Source independence:** 18 passages compared with 2 sources (13 with OAI26RHE at its locators, 5 with docstrings of OAI26lib), none shared beyond formulas and runs of at most four words; largest share OAI26lib, about 370 of about 400 locators; contents compared with OAI26lib: the thirteen sections correspond in order to its modules Planes, Stage, Rates, Boxes, Form, Track, Knife, Recipe, Game with Scatter, SmallSelector, Width with Zoom and Half, Selector, CutWord; the filed text fixes this sectioning and the needs lines force the order except for the places of 1.6, 3.9 and 3.11; the three layers are the roadmap's own (see the human reviewers' section).

**Research link:** The sections state the stage calculus and one-slot selector that OpenAI (2026) formalises for 3.6.3–3.6.5 of its preprint on the Riemann hypothesis for elliptic curves, the first step toward the gate step behind its results on zeros, rank and Tate–Shafarevich groups. Rests on the README Summary and on OAI26RHE 3.6.3–3.6.5, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the four headlines are declarations of github.com/openai/math, opened at commit 25d68c0 (`locate`, `Knife.top/bottom/middle`, `Prep.cuts`, `Game.selector`); the preprint is unrefereed. Field: mathematics (number theory). No cited author matches the pull request's author. Fit: no carrier at the pins.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two format notes, none blocking. All six remarks of round 1 are repaired at this head, and no repair introduced an error (table below). The full pass was run again: every clause and route of the thirteen sections was re-derived, all 43 Checks were re-evaluated, the supplier's sections were read clause by clause, the manuscript was read at every locator, and eighteen modules of the formal library were opened and every cited declaration name was found in the module named for it. No statement, route, Check or example failed.

Source independence: 18 passages compared with 2 sources (13 with OAI26RHE at its locators, 5 with docstrings of OAI26lib), none shared beyond formulas and runs of at most four words; largest share OAI26lib, about 370 of about 400 locators; contents compared with OAI26lib: the thirteen sections correspond in order to its modules Planes, Stage, Rates, Boxes, Form, Track, Knife, Recipe, Game with Scatter, SmallSelector, Width with Zoom and Half, Selector, CutWord; the filed text fixes this sectioning and the needs lines force the order except for the places of 1.6, 3.9 and 3.11; the three layers are the roadmap's own (see the human reviewers' section).

Research link: The sections state the stage calculus and one-slot selector that OpenAI (2026) formalises for 3.6.3–3.6.5 of its preprint on the Riemann hypothesis for elliptic curves, the first step toward the gate step behind its results on zeros, rank and Tate–Shafarevich groups. Rests on the README Summary and on OAI26RHE 3.6.3–3.6.5, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the four headlines are declarations of github.com/openai/math, opened at commit 25d68c0 (`locate`, `Knife.top/bottom/middle`, `Prep.cuts`, `Game.selector`); the preprint is unrefereed. Field: mathematics (number theory). No cited author matches the pull request's author. Fit: no carrier at the pins.

## Round 1 remarks at this head

Round 1 raised no finding; its two passes made three small corrections (two of them the same remark) and three format notes. Each is checked here against the text of this head.

| round-1 remark | state | the passage at this head | new error? |
| --- | --- | --- | --- |
| pass a C01 and pass b C01: the Check "Bins telescope" of 3.9 called f_0 a box and f_1 a high cut without the slope hypotheses | repaired | 3.9, Checks, line 375: "At every watch, Take_w(l, t_1, x, f_1) … At a watch with the two slopes of (d), f_0 matches the box of x between t_0 and t_1, and f_1 the box between t_1 and t_2. Without the first slope the box fails: …" | none. The added negative control was recomputed: a point slice in Mark(−l, −c·r_p) with c < t_0 has c·r_p < t_0·r_p ≤ t_1·r_p, so both high cuts kill it by 1.3(e); the box gives 0 while s_p e(f_0) = s_p e(x) − 0 ≠ 0 |
| pass a C02: the Layer 3 Example said one digit expansion "gives" a fuel constant | repaired (with the hypothesis D ≥ 1 the suggestion lacked) | Layer 3, Examples, line 500: "a mode z that digitizes at (10⁶, D) with D ≥ 1 has Fuel(z, 10⁶ + D) (3.12, Checks)" | none. Fuel(z, C) asks C ≥ 1 and some D′ ≥ 1 with 10⁶ + D′ ≤ C at which z digitizes; D′ = D serves. Without D ≥ 1 it fails at D = 1/2, C = 10⁶ + 1/2 |
| pass a N01: 1.5(a) did not say that above, below and slab are linear for R | repaired | 1.5(a), line 186: "… s_i and e_(G,U) for every frame G and U ⊆ M_G, hence below(c), above(c) and slab(a, b) for all reals, are linear for R"; route, line 202 | none. Each e_(G,U) is K-linear by the definition of an action and keeps admissible sums by the law of a stage (the supplier's 2.3(d)); the library proves linearity of above(c) for every c and asks c ≠ 0 only for the blade (Form.lean, Blade.above), as the README now has it |
| pass b N01: the last clause of the Check "Scalar is a condition" of 1.2 read backwards | repaired | 1.2, Checks, line 111: "it is not scalar (1/2·1 ∉ ℤ), hence not an ideal, since by (b) every ideal port is scalar" | none |
| pass b N02: the route of 3.9(d) spoke of b − a cuts, one of them unused | repaired | 3.9, route of (d), line 365: "The b − a − 1 cuts of (b) at the levels t_k, a < k < b (none when b = a + 1) … run together at budget g since b − a − 1 ≤ e^(2g − g)" | none. At b = a + 1: f_a = z_a − z_(a+1) = x − 0, and at a watch with the two slopes the box is id − 0 on point slices. The statement of (d) is as filed |

## N01 — The Check "Likeness is not equality" of 1.6 says 1 ≠ 0 without the qualifier its twin in 1.3 carries

The Check of 1.3 ("Lies on" is not membership, line 148) says "in a nonzero A"; the Check of 1.6 (line 238) says "although 1 ≠ 0" outright, and a stage may have A = 0. Add the same three words.

## N02 — Two citations in the filed texts of later parts have no entry in the list of consumers

The filed text of PressureLawsAndTaggedPacketsPartVIII names 2.8(b) beside 2.7 in its comparison with multipliers, and that of PressureLawsAndTaggedPacketsPartX names 1.1(a) (equal cuts of equivalent normals, which this roadmap cites from PressureLawsAndTaggedPacketsPartV §2.3(f)); the bullets of "Downstream consumers" (lines 510 and 512) list neither. Would add them, or leave the list as it is until those parts are written.

## The adversarial pass: values computed

`Suggested.lean` declares nothing (one module docstring, one import, an empty namespace), so the table of declarations has no row: there is no variable or instance context to record. The rows below are the README's bold targets. "PS" is the point stage of the Layer 1 Examples (A = K, e_(G,U) = id when 0 ∈ U, else 0).

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) clash, c + d ≤ 0 | c = 2, d = −2; PS | d ≤ −c = −2 ≠ 0, so x is below (−n, −2) and cut_(−n)(−2)x = 0 = x; PS: below (n, c) iff c > 0, so c, d > 0 and c + d ≤ 0 never meet | holds | none |
| 1.1(b) products, change of direction | c = 1, d = −3, b = −2; U ∩ V ⊆ W | {<1} + {<−3} = {<−2} ⊆ {<b}; e_W e_(U∩V) = e_(W∩U∩V) = e_(U∩V), the intersection of two cells being a cell (PressureLawsAndTaggedPackets §1.1, stated there) | holds | none |
| 1.1(c) clash, products, unit | c = d = 0 in PS; b = c + d + 1 | PS: 1 under (n, 0) and (−n, 0), 1 ≠ 0, c + d = 0; products: t ∈ (c, b − d), s ∈ (d, b − t), t + s < b; unit: 0 ∈ {<d} for d > 0 | holds; strict clash needed | none |
| 1.1(c) mixing | t = 0; t = 3 with c = 1, d = 2, b = 8; t = −1 in PS | t = 0: ⟨z, k⟩ = ⟨v, k⟩ < a < b; t = 3: a ∈ (1, 2), take a = 3/2, s ∈ (2, (8 − 3/2 + 2)/4 = 2.125), a + ts < 1.5 + 6.375 < 8; t = −1: bound −1 < 0, 1 not under | holds; Check true | none |
| 1.1(d), (e) | l = (α; 0, 1), m = (α; 0, 2); d < c with c = 2, d = −1, t = 5, b = 0 | sites (t, ray(α, 0)) for both; (−1, 1) = (2, 1) + 3·(−1, 0), bound 0 + 3·(−5) = −15 = b + (d − c)t | holds | none |
| 1.2(a)–(c) | c + d = 0; ℤ ⊂ ℚ in PS | under(n, 0) = A; ℤ has the five closure laws, 1/2·1 ∉ ℤ | holds; Check true | none |
| 1.3(a) | c = 0; d < c | Lt(0) = A; ceilings (h, d), (−h, −c) with d − c < 0 give 0 | holds | none |
| 1.3(b) | x = 0; PS | 0 has every rate; PS: Ge(r) = A iff r ≤ 0, Le(r) = A iff r ≥ 0, so rate 0 only | holds | none |
| 1.3(c) locating a rate | PS with a = b = 0; zero slice; A = 0 | PS: S = [0, ∞), sInf S = 0 ∈ S, rate 0; zero slice or A = 0: S = ℝ, the first hypothesis fails for every a; abs(b) + 1 ∈ S, else abs(b) + 1 ≤ b | holds | none |
| 1.3(d) | a = 0; a < r < b; a ≥ b | Gt(0) = A; Le(r) ⊆ Lt(b), Ge(r) ⊆ Gt(a); s_p(1) has rates 0 and r_p > 0, so is 0 | holds | none |
| 1.3(e) and the witness of the Conventions | rate 2, Mark(l, 3), t = 1 | 1·2 < 3: high(l, 1)x = x; on −l with t = −1: −3 < −2: high(−l, −1)x = 0; sum x, as the split requires; clash: −a − b < 0 | holds; orientation fixed | none |
| 1.4(a) | l = (α; 0, 1); l = (α; 1, 0) | other (1, 2), away (1, 2), (2, 1), meet (0, 1), (0, 2); for (1, 0): other (2, 0), meet (1, 2), (1, 0) | holds | none |
| 1.4(b)–(d) | a = b; b < c < a; separation a = b = 1, t = 0 | box(l, a, a) = 0; box(l, a, b)x = −x while the reversed clause would give Mark(l, ar) ∩ Mark(−l, −br) = {0}; −1 < 0 < 1 keeps x, kills y | holds | none |
| 1.5(a)–(b) | f = multiplication; f(x, y) = x·s_i(y); c = 0 in below(c) | rates add to a + b; below(0) is an e_(G,U), linear, not claimed a blade | holds | none |
| 1.5(c) | bounds 0 and r in 1.3(c) | Ge(0) ∩ Le(c) ∋ s_i x ≠ 0 gives 0 ≤ c; z ∈ Ge(c) ∩ Le(r), z ≠ 0 gives c ≤ r; join: a + b = r, b ≥ 0, so a ≤ r | holds | none |
| 1.5(d), (e) | joined pair with a = 0; empty family of doubles | b = r_p > 0, (j, b) is a point, s_j y ∈ χ; Double(r, 0, 0) from Tot(0, 0) | holds | none |
| 1.6 | hue track; T(k, r) = Ge(r); ε < 0; A = 0 | product with j + k ≥ 1 has a factor in χ; A·T(k, r) = T(0, 0)·T(k, r) ⊆ T(k, r); no point in an empty window; in A = 0, 1 = 0 | Checks true in a nonzero A | N01 |
| 2.7(a) grid | η = 0.01, 0.49 | e^0.00125 = 1.0012508 ≤ 1.0025; e^0.06125 = 1.063165 ≤ 1.1225 | holds | none |
| 2.7(a) thresholds | (1/2, 1/4), r = 1, (k, j) = (0, 0), (3, −2); a = t·r | g_1 = 1.031743; 0.75 − 0.257936 = 0.492064 ≥ 0.4375; second −0.492064 < 0; threshold(3, −2) = 0.5·(1.098285 − 0.939413) = 0.079436 < 0.823714 − 0.242308 = 0.581406; at a = t·r: (1 − t)r(g_j − g_(j+1)) = −0.015872 | holds; t + η needed | none |
| 2.7 lines | all u, v | north (0,1), (1,0); line (0,1), (0,2), (1,2), (1,0); south (1,2), (2,1), (2,0), (0,2); union all six lines of ι | Check and Example true | none |
| 2.7(c) | slice at a = lo(r); at a = hi(r) | at lo: Lt(lo) gives 0 with a ≤ lo, Gt(lo) then Le(a) ⊆ Lt(hi) gives the scan; at hi: Lt(hi) scan, Gt(hi) product | holds | none |
| 2.7(d) | x = 1; joined pair with s_j 1 ≠ 0 | select(1, y) = 0 (rate 0 < lo); s_j 1 has rates b and 0, so b = 0, a = r_p > hi(r_p), top regime | agree | none |
| 2.8(a)–(c) | n = 0; N > n; empty index sets; a = 2, b = 3 | Range(0) forces x = 0; pieces vanish for k ∉ board(n), so the sum over board(N) is that over board(n); Cuts(0, 0, 0); Cuts(2x, 3y, 6z) | holds | none |
| 3.9(a) | values ±1 in characteristic 0, 2, 3, 5 | 2 ≤ e; 2 = −1 (char 3), 0 (char 2); integers ≡ 2 mod 5 are 2, −3, 7, … | Check true | none |
| 3.9(b), (c) | split at t; on −l at 0 | −(−t + ε) = t − ε < t < t + ε; −ε < 0 < ε | holds | none |
| 3.9(d) | b = a + 1; a = 0, b = 2; k < a | no cut, f_a = x; f_0 = x − y_1, f_1 = y_1; f_k = x − x = 0 and both takes give x; size 64g + 1 ≤ 65g | holds | none |
| 3.10 | q = 32 | 2n ≤ 4e^128 ≤ e^160; e^96/8 = 6.15·10^40 > 102400; binds 33 ≤ 64, 34 ≤ 63, 35 ≤ 2878, 36 ≤ 2878, 36 ≤ 31998, each of the form c + 1 ≤ a of the supplier's bind rule at levels c = q, q + 1, q + 2, q + 3; size 25600002 ≤ 32000000 | holds | none |
| 3.11(a), (b) | Ω = ∅; positive characteristic; S = {0, 1, 2, 3} | every signal has every width on ∅; no active embedding, 2 has width 0; 3·2^H ≤ 3e^D iff D ≥ H log 2 | Checks true | none |
| 3.12(a) | H = 10⁶ in DigitSupply | supplier: for every H ≥ 1 some D ≥ 1 for all focus modes, D′ depending on K for the wide mode; C = 10⁶ + D₀, C′ = 10⁶ + D′; the library's `fuel_supply` has these quantifiers (OAI26lib lines 24–28) | holds | none |
| 3.12(b), (b′), (c) | g = 1, 2; C = 10⁶ + D | 32(g + κ) ≤ 32g + 10⁶κ; Cg ≥ 32g + D at g = 1; Cg ≥ 10⁶g + 2D fails at g = 1, holds from g = 2; q = g + κ_i + κ′_j ≥ 32 | holds | none |
| 3.13(a)–(b′) | lengths 1 and 1 + 1 | a + Cg ≤ a + C(g + 2); box: a + C(g + 1) + 1 ≤ a + C(g + 2); (g + 3) + (g + 3) = (g + 3)·2 | holds | none |
| Layer 1 Examples, the point stage | the supplier's laws of a stage, one by one | slice decides c: below (h, c) for c > 0, below (−h, −c) for c < 0; exactly one of l, −l has r < r′; every x under (n, 0); no slice at a rate > 0 | a stage with no point | none |

## Supplier citations of the sections

PressureLawsAndTaggedPacketsPartV was read at its accepted design on the board (`packages/PressureLawsAndTaggedPacketsPartV/design/README.md`), the only place it can be read; PressureLawsAndTaggedPackets at the head of its open pull request.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes | yes: cells as iterated cuts with nonzero bound when 0 is inside; the intersection of two cells is a cell | |
| 1.1 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (b) actions over a commutative ring with the unit, products and one-sided tandem laws, below, ceilings; (c) tilts; (f)(i)–(iv) are 1.1(a) and the first sentence of 1.1(d) | |
| 1.2 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d) Tot with Tot(0, 0), sums, uniqueness, products, the action; (e) ports (horizontal cuts at c ≠ 0), safe, All, ideal, cap is a port | |
| 1.3 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d) each slice decides every c ≠ 0; (e) Ge, Le, rates, points, "lies on", Mark | |
| 1.4 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (c) lines; (d) the split of high cuts; (e) Slope, rooted (Mark(l, 0) at rate 0) | |
| 1.5 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d), (e) hues as All ideal ports | |
| 1.6 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (e) hues and the trivial hue | |
| 2.7 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d) the slice decides c, used at a = lo(r) and a = hi(r) | |
| 2.8 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d) high cuts commute with slices | |
| 3.9 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: (a) integer signals, Slope_e; (b) compact and split for g ≥ 1 with the constants e^(32g), e^(−32g), 32g; (c) n tasks when n ≤ e^(a−b) | |
| 3.10 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: (a) watches have positive rooted values; (c) bind with c + 1 ≤ a, the pair rule, the batch rule | |
| 3.11 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: (a) signals, integer signals of size w | |
| 3.11 | PressureLawsAndTaggedPacketsPartV 4.8 | yes | yes for a number field: (b) modes, admissible, active, Digits, digitizes; 3.11 states the same clauses for every field and says so | the library states them for a field (Sharp/Zoom.lean) |
| 3.12 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: (c) tasks at a + c_i with Σ e^(−c_i) ≤ 1 | |
| 3.12 | PressureLawsAndTaggedPacketsPartV 4.8 | yes | yes: (b) DigitSupply, for every H ≥ 1, with D uniform over focus modes and D′ depending on K | matches 3.12(a) |
| 3.13 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d) high cuts of compatible lines commute | |
| 3.13 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: (c) bind and the pair rule | |

In prose, also opened: PressureLawsAndTaggedPackets Conventions (Arch K, the ring maps K → ℂ), §2.10 (designs, gates and engines), §5.1 (Hue_K(c)); PressureLawsAndTaggedPacketsPartV Conventions (line apartments, any set J of axes in its Layer 2), §3.6(a) (still functions), §4.9 (the gate step); DispersiveHarmonicAnalysis §2.2 on main (bilinear Fourier multipliers). Each exists and says what is attributed to it. PressureLawsAndTaggedPacketsPartV names this roadmap in its consumers, its scope and an outline marked as orientation, and on no needs line (its 4.9 needs 2.3, 3.7, 4.8 and other roadmaps), so the two do not cite each other as suppliers. PressureLawsAndTaggedPacketsPartIX at its open head cites 3.11(a), 3.12(c) and 3.13(b) with the statements made here (3.12(c) at g + 2 ≥ 32 with e^(−g−2) ≤ 0.01; 3.13(b) with a + C(g + |u| + 1)·|u|).

## Dependency and section checks

```
moved: PressureLawsAndTaggedPacketsPartV moved in the merge order up before PressureLawsAndTaggedPacketsPartVI (supplier of it listed after it); checked as moved (the worker moves it there when it submits)
depcheck: 104 roadmaps, 460 edges, 0 problem(s)
```

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

## Verified sound

- Declarations read: 0. `Suggested.lean` declares nothing; its docstring names the four headlines (locating a rate 1.3(c), the three regimes 2.7(c), recipes realise the selector 2.8(b), the selector move 3.12(c)) as not statable, each with the carriers it lacks. The pinned Mathlib and Tau Ceti have no scene, tripods datum, action, stage, game or mode (searched by object), and a stage is a structure with some twenty laws over three further structures, not a simple definition. The arithmetic of 2.7(a), the one statement statable at the pins, is about bare reals and is rightly not a headline. No `set_option`, no `lemma`, no sorry'd data, no padding.
- Targets read: 13 sections, 50 lettered clauses, every route line; 32 rows of computed values above.
- Checks tested: 43 of 43 recomputed; none false, vacuous or a restatement (one wording note, N01).
- Manuscript locators verified: 16 of 16, each on the printed page given (OAI26RHE lines 12482–12894; the running heads at lines 12455 and 12503 show that printed pages equal page positions): Definitions 3.114, 3.115, 3.116, 3.120, 3.123; Lemmas 3.118, 3.121, 3.122 with "Reduction to bits"; the paragraphs "Frequency and slope on a fine grid", "Binning and sign choices", "Uniform formulas and costs", "Selecting one fraction", "Two slots". Each description was compared with the text (h = η/100, precision h/10, t in [.1, .9], the part above tX + (1 − t)Y; widths by an integral basis and by embeddings; product support in the paragraph on the fine grid).
- Library locators verified: 18 modules of OAI26lib at commit 25d68c0 opened; about 370 cited declaration names, each found in the module named for it. Statements compared in full: Knife.lean (Knife, g, threshold, lo, hi, north, south, line, board, the pieces, gate, the scan, select, cases_slice, unit, Cuts), Boxes.lean (turn, other, away, meet, the forks), Recipe.lean (Range, Scatter, Prep, cuts), Rates.lean (locate, bounded_slice, slab_gt, slab_lt, On), Form.lean (Lin, Blade, Form, input, Join), Track.lean (Like, Track, On, Window), Selector.lean (the whole file). The README's remarks on where it goes beyond the library (a ≤ r in 1.5(c); g ≥ 1 in 3.12(b′) and 3.13(b′); any axis set and spindle) are accurate.
- Mathlib at the pin: 16 names resolved by search (`exists_between`, `csInf_le` and `exists_lt_of_csInf_lt` as generated duals in Order/ConditionallyCompleteLattice/Basic.lean, `Real.add_one_le_exp`, `Real.one_sub_le_exp_neg`, `Real.exp_one_gt_two`, `Finset.sum_insert`, `Finset.abs_sum_le_sum_abs`, `Int.card_Ico`, `Nat.le_ceil`, `Filter.eventually_all` for a finite index type, `Filter.eventually_ge_atTop`, `norm_sum_le`, `norm_add_le`, `NumberField.IsTotallyComplex`), and `NumberField.RingOfIntegers` read: it is `integralClosure ℤ K` for any field K, as 3.11 says.
- Sibling citations checked: 17 on needs lines (table above) and 9 in prose.
- Ownership: no roadmap on main, open pull request or board package states the stage calculus, knives, recipes, widths, fuel or cut words; PressureLawsAndTaggedPacketsPartIX only cites them. The package makes no supplier addition (`additions.json` is empty) and the README has no gap wording. The change is the package's folder alone.
- Policy: no pull-request number, process narrative, machine path or extraction line number in the README or the docstring; every section has a needs line and locators.
- The remark of the package review on the unsigned form of the PressureLawsAndTaggedPacketsPartV citations on the needs lines was settled as not actionable in this package; the reason given (the signed form cannot resolve until that roadmap has a folder, and the bare form, a full name before one id, loses no edge) still holds and it is not re-raised.
- Filed text: 13 sections compared; departures: none. Each of §§1–13 of the filed text (board issue 40971) is carried under the minor id of the same number with its hypotheses, quantifiers, constants and status. §1(a) and the first sentence of §1(d) are carried as citations of PressureLawsAndTaggedPacketsPartV §2.3(f). §5(a) keeps the filed list inside the clause that round 1 extended; §5(c) keeps a ≥ 0 beside the added a ≤ r; §§12(b) and 13(b) keep g ≥ 32 beside (b′); the filed spindle "axis 6 of seven" stays as 1.5(f), 2.7(e), 2.8(d), 3.10(b), 3.12(d). The route of §9(d) now takes b − a − 1 cuts where the filed route takes b − a; the statement of (d) is as filed. Filed "Part V §§3, 4, 6, 8" and "Part I's Notation" follow those texts to 2.3, 2.4, 3.6, 4.8 and Conventions. The filed end goal is in the Summary.

## Not verifiable

- That the library's declarations compile: nothing was built; "proved in the collection's Lean development" was checked as "a declaration with a proof term stands in the module".
- The final form of PressureLawsAndTaggedPacketsPartV: it was read in its accepted design. If its package changes a clause of 2.3, 2.4 or 4.8(b), the seventeen citations need rereading.
- The consumer entries for PressureLawsAndTaggedPacketsPartVII, PressureLawsAndTaggedPacketsPartVIII and PressureLawsAndTaggedPacketsPartX: those parts are filed targets with no roadmap text; the entries were compared with the section numbers their filed texts cite (N02).
- The repository's licence file was not opened; the manifest records Apache-2.0.

## Source issues

- none

## For the human reviewers

- Arrangement: sections 1.1–3.13 match thirteen modules of the cited formal library one to one and in order (the `Source independence:` line). The filed text (board issue 40971) fixes this sectioning, so no reorganisation was asked for.
- Licence: both sources are machine-written, unrefereed texts of the repository openai/math, recorded as Apache-2.0 (`sources.toml`); the README keeps the library's names (Knife, Fuel, Range, Scatter, Width). `Suggested.lean` declares nothing.
- Sequencing: the supplier PressureLawsAndTaggedPacketsPartV is an accepted design on the board, with no package or content pull request; this roadmap's citations of it can be resolved mechanically only once it has one.
- Beyond the development: the statements for any axis set J and spindle ι, the bound a ≤ r of 1.5(c) and the clauses (b′) for g ≥ 1 are the roadmap's own; the library carries the seven-axes, a ≥ 0 and g ≥ 32 forms, kept beside them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e0881d234a7548c3c95ff68c7f3063bc75809c00", "job": "RT-PressureLawsAndTaggedPacketsPartVI~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->

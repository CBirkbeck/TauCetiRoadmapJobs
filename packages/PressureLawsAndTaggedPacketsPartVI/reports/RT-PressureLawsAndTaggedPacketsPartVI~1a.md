<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44060#issuecomment-8010590671 -->
Red team round 1 pass a (claude) of 0bee914

Verdict: accepted

**Source independence:** 21 passages compared with 2 sources (15 of OAI26RHE at its locators, 6 docstrings and statements of OAI26lib), none shared beyond formulas; largest share OAI26lib, named in 13 of 13 Locators paragraphs (OAI26RHE in 11); contents compared with OAI26RHE 3.6.3–3.6.5: independent; against OAI26lib the thirteen sections correspond to its module files, in an order the `*Needs:*` lines force (see the human reviewers' section).

**Research link:** The sections restate the stage calculus and selector of the formal library of OpenAI (2026), which its preprint on the Riemann hypothesis for elliptic curves uses in 3.6.3–3.6.5 toward the gate step; the selector is compared with bilinear Fourier multipliers of Coifman–Meyer type. Rests on the README Summary, 2.7, and OAI26RHE 3.6.5.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit, since all four headlines are declarations of the OpenAI collection's library (read at commit 25d68c0: locate, Knife top/bottom/middle, Prep.cuts, Game.selector) and the preprint is unrefereed. Field: mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Two small corrections and one format note, none blocking. Every statement of the thirteen sections was recomputed at its boundary cases, every Check was evaluated, every supplier citation was opened at the supplier's current text, every Mathlib name was resolved at the pin, and every source locator was read. The supplier PressureLawsAndTaggedPacketsPartV exists only as an accepted design on the board; this is reported to the human reviewers and under "Not verifiable", and is not raised again as a finding (it was settled as not actionable in the last repair, and the reason given there holds).

Source independence: 21 passages compared with 2 sources (15 of OAI26RHE at its locators, 6 docstrings and statements of OAI26lib), none shared beyond formulas; largest share OAI26lib, named in 13 of 13 Locators paragraphs (OAI26RHE in 11); contents compared with OAI26RHE 3.6.3–3.6.5: independent; against OAI26lib the thirteen sections correspond to its module files, in an order the `*Needs:*` lines force (see the human reviewers' section).

Research link: The sections restate the stage calculus and selector of the formal library of OpenAI (2026), which its preprint on the Riemann hypothesis for elliptic curves uses in 3.6.3–3.6.5 toward the gate step; the selector is compared with bilinear Fourier multipliers of Coifman–Meyer type. Rests on the README Summary, 2.7, and OAI26RHE 3.6.5.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit, since all four headlines are declarations of the OpenAI collection's library (read at commit 25d68c0: locate, Knife top/bottom/middle, Prep.cuts, Game.selector) and the preprint is unrefereed. Field: mathematics. No cited author matches the pull request's author.

## C01 — The Check "Bins telescope" of 3.9 calls f_0 the box of x between t_0 and t_1 without the slope hypotheses under which that holds

A reader takes from the Check (in the Checks of 3.9, line 375) that f_0 = x − y_1 matches box(l, t_0, t_1) of x at every watch. It does so only at a watch with Slope_w(l, s, x) for some s > t_0, which is the hypothesis of 3.9(d): there high(l, t_0) fixes every point slice of e(x), so x − y_1 matches high(l, t_0) − high(l, t_1). At a watch where some point slice of e(x) lies in Mark(−l, −c·r) with c < t_0 and is nonzero, high(l, t_0) and high(l, t_1) both kill it (1.3(e)), the box gives 0, and the slice of e(f_0) = e(x) − e(y_1) is the slice of e(x), not 0. The same sentence calls f_1 "the high cut of x at t_1", which is true at every watch, and is box(l, t_1, t_2) only where Slope_w(−l, r, x) with −r < t_2.

The smallest change: end the Check with "at every watch with the two slopes of (d), f_0 matches the box of x between t_0 and t_1 and f_1 the box between t_1 and t_2; f_1 matches the high cut of x at t_1 at every watch".

## C02 — The second Example of Layer 3 says that one digit expansion "gives" a fuel constant

The Example (Layer 3, Examples, line 500) reads "A digit expansion in the wide mode (3.11, Checks), and the fuel constant C = 10⁶ + D it gives at H = 10⁶ (3.12(a))". The Check of 3.11 exhibits one family Digits(wide, H, D, log 3, {0, 1, 2, 3}); Fuel(z, C) asks that z digitizes at (10⁶, D), that is a family for every real w and every finite S (3.11, 3.12). One family gives no fuel constant, so "it gives" misleads; what the Check gives is the relation D ≥ H log 2 for that one family.

The smallest change: "A digit expansion in the wide mode (3.11, Checks); a mode that digitizes at (10⁶, D) has the fuel constant C = 10⁶ + D (3.12)".

## N01 — 1.5(a) lists above(c), below(c) and slab(a, b) as blades without saying that they are linear for R

A blade is by definition linear for R; the list of maps linear for R in 1.5(a) (line 186) and its route (line 202) name high cuts, slices and products but not the horizontal cuts. One clause suffices: "e_(G,U), hence below(c), above(c) and slab(a, b), is linear for R (K-linear, and it keeps admissible sums by 1.2(a))".

## Verified sound

Counts: declarations of `Suggested.lean` read, 0 (the file declares nothing; its docstring's four "not statable" entries were read); bold README targets read, 13 sections with 50 lettered clauses; source locators verified, 31 page locators of OAI26RHE (17 distinct numbered items and paragraphs) and 18 module files with 344 declaration names of OAI26lib; Checks tested, 43; sibling and supplier citations checked, 17 on `*Needs:*` lines and 11 further in prose; Mathlib names resolved at the pin, 19.

Filed text: 13 sections compared; departures: none. Each of §§1–13 of the filed text (board issue 40971) is carried with its hypotheses, quantifier order and constants under the minor id of the same number; the status T1 is kept everywhere. §1(a) and the first sentence of §1(d) are carried as citations of PressureLawsAndTaggedPacketsPartV §2.3(f), which proves them with the filed route. §5(c) is stated with 0 ≤ a ≤ r and keeps the filed a ≥ 0 beside it. The seven-axes statements stay as clauses 1.5(f), 2.7(e), 2.8(d), 3.10(b), 3.12(d) beside the statements for any axis set and spindle; 3.12(b) and 3.13(b) stay beside (b′). The filed "Part I, Notation" is followed to the heading "Conventions" that PressureLawsAndTaggedPackets has at its open head.

**Suggested.lean.** The headlines of the README are: locating a rate (1.3(c)), the three regimes (2.7(c)), recipes realise the selector (2.8(b)), the selector move (3.12(c)). Each is about a stage; the pinned Tau Ceti has no scene, frame, tripods datum, action or stage (searched by object), and Mathlib has none. A stage is a structure with an action of a scene, admissible sums, slices and high cuts and about twenty laws; stating it in the file would be an API, not a simple definition. The docstring names each headline and what it lacks. No padding (nothing is declared), no `set_option`, no `lemma`, no sorry'd data.

**Dependency check** (output):

```
moved: PressureLawsAndTaggedPacketsPartV moved in the merge order up before PressureLawsAndTaggedPacketsPartVI (supplier of it listed after it); checked as moved (the worker moves it there when it submits)
depcheck: 103 roadmaps, 447 edges, 0 problem(s)
```

**Section check** (output):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against 2d69cd00049e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. The package changes only its own folder and its reports; `additions.json` is empty and no `gap:` or "must provide" occurs.

**Supplier citations of the sections.** PressureLawsAndTaggedPacketsPartV was read at its accepted design on the board (`packages/PressureLawsAndTaggedPacketsPartV/design/README.md`), PressureLawsAndTaggedPackets at the head of its open pull request.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes | yes: cells; half-spaces with nonzero bound are cuts of M_F; intersections of cells are cells | |
| 1.1 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (b) actions over a commutative ring with the unit, products and one-sided tandem laws, below, ceilings; (f)(i)–(iv) the split, equal cuts, commuting, tilts and sites | (a) and (d), first sentence, are (f)(i)–(iv) word for word in content |
| 1.2 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d) the laws of Tot, slices, high cuts; (e) ports, safe, All, ideal, cap as a port | |
| 1.3 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d) "each s_i decides every c ≠ 0"; (e) Ge, Le, rates, points, lies on, Mark | |
| 1.4 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (c) lines; (d) high(l, t) + high(−l, −t) = id; (e) Slope, rooted | |
| 1.5 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d), (e) hues as All ideal ports | |
| 1.6 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (e) hues, the trivial hue | |
| 2.7 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d) the slice decides c, used at a = lo(r), hi(r) | |
| 2.8 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d) high cuts commute with slices | |
| 3.9 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: (a) integer signals, Slope_e; (b) compact and split for g ≥ 1 with 32g; (c) n tasks when n ≤ e^(a−b) | |
| 3.10 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: (c) bind with c + 1 ≤ a, the pair rule, the batch rule; (a) watches have positive rooted values | |
| 3.11 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: (a) signals, integer signals of size w | |
| 3.11 | PressureLawsAndTaggedPacketsPartV 4.8 | yes | yes: (b) modes, admissible, active, Digits, digitizes, for a number field; 3.11 states the same clauses for a field | the library states them for a field (Sharp/Zoom.lean, read) |
| 3.12 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: (c) the rule Σ e^(−c_i) ≤ 1 | |
| 3.12 | PressureLawsAndTaggedPacketsPartV 4.8 | yes | yes: (b) DigitSupply with D for all focus modes and D′ depending on K for the wide mode | matches 3.12(a) |
| 3.13 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d) high cuts of compatible lines commute | |
| 3.13 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: (c) bind and the pair rule | |

In prose: PressureLawsAndTaggedPacketsPartV Conventions (line apartments), §3.6(a) (still functions) and its boundary sentence giving the subalgebra claim to PressureLawsAndTaggedPacketsPartX; PressureLawsAndTaggedPackets Conventions (Arch K), §2.10 (Gates), §5.1 (Hue_K(c)); DispersiveHarmonicAnalysis §2.2 on main (bilinear Fourier multipliers, the Coifman–Meyer class); RankAndOrderOfVanishing and ZerosOfEllipticLFunctions (open), TateShafarevichFiniteness (main), named as end goals only. All exist and say what is attributed to them. PressureLawsAndTaggedPacketsPartIX at its open head cites 1.3(d), 1.6(b), 2.7, 3.11(a), 3.12(c), 3.13(b) with the hypotheses stated here (it calls 3.12(c) at g + 2 ≥ 32 with e^(−g−2) ≤ 0.01). No second owner of the selector, recipes, widths, fuel or cut words was found among the open roadmaps, the roadmaps on main and the board's packages (searched by object).

**Mathlib at the pin.** `exists_between` (Order/Basic.lean), `csInf_le` and `exists_lt_of_csInf_lt` (Order/ConditionallyCompleteLattice/Basic.lean, generated as duals of `le_csSup` and `exists_lt_of_lt_csSup`), `Real.add_one_le_exp`, `Real.one_sub_le_exp_neg`, `Real.exp_one_gt_two`, `Finset.sum_insert`, `Finset.abs_sum_le_sum_abs`, `Int.card_Ico` (#(Ico a b) = (b − a).toNat, so 2N for board(N)), `Nat.le_ceil`, `Filter.eventually_all` (for `[Finite ι]`), `Filter.eventually_ge_atTop`, `norm_sum_le`, `norm_add_le`, `norm_mul`, `IsGalois`, `NumberField.IsTotallyComplex`, `NumberField.RingOfIntegers` (defined as `integralClosure ℤ K` for `[Field K]`, which bears out "defined for every field" in 3.11).

**The adversarial pass.** One row per statement; "PS" is the point stage of the Layer 1 Examples.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) clash, c + d ≤ 0 | c = 1, d = −1; PS | d ≤ −c ≠ 0, so x below (−n, −c) and cut_(−n)(−c)x = 0; PS: below needs c > 0 and d > 0, impossible | holds | none |
| 1.1(b) products | c = 1, d = −3, b = −2 | half-spaces add to {<c + d} ⊆ {<b}, b ≠ 0 | holds | none |
| 1.1(c) clash strict | PS, c = d = 0 | 1 under (n, 0) and (−n, 0), 1 ≠ 0 | Check true; strictness needed | none |
| 1.1(c) products | b > c + d | t ∈ (c, b − d), s ∈ (d, b − t) nonzero, t + s < b | holds | none |
| 1.1(c) mixing | t = 0; t = 2; t = −1 in PS | (t + 1)s < b − a + d < b − a + s gives ts < b − a; t = 0 gives ⟨z, k⟩ < a < b; t = −1: bound −1 < 0 fails for 1 | holds; Check true | none |
| 1.1(d), (e) | l = (α; 0, 1), m = (α; 0, 2); d < c | sites (t, ray(α, 0)) both; b + (c − d)(−t) = b + (d − c)t | holds | none |
| 1.2(a)–(c) | c + d = 0; c = 0; PS with ℤ ⊂ ℚ | under(n, 0) = A; ℤ closed under the five port laws, 1/2·1 ∉ ℤ | holds; Check true | none |
| 1.3(a) | c = 0; d < c | Lt(0) = A; ceilings (h, d), (−h, −c), d − c < 0 give 0 | holds | none |
| 1.3(b) | x = 0; PS | 0 has every rate (so "nonzero" is needed); PS nonzero has rate 0 only | holds | none |
| 1.3(c) locating | zero slice; PS with a = b = 0; a > b | zero slice: every c passes both tests, the hypotheses fail; PS: S = [0, ∞), inf 0; abs(b) + 1 ∈ S | holds | none |
| 1.3(d) | a = 0; rate r = a | Gt(0) = A; slab(a, b)x = x needs a < r strictly | holds | none |
| 1.3(e) and the marker witness | rate 2, Mark(l, 3), t = 1 | 1·2 < 3 gives high(l, 1)x = x; −3 < −2 gives high(−l, −1)x = 0; sum x | holds; orientation pinned | none |
| 1.4(a) forks | l = (α; 0, 1), both u | meet = (0, 1), (0, 2); −meet = (1, 0), (2, 0); away = (1, 2), (2, 1) | holds | none |
| 1.4(c) boxes | a = b; a > b with slope c between | box(l, a, a) = 0; box(l, a, b)x = −x while the reversed clause gives {0} | Check true | none |
| 1.4(d) separation | a = b = 1, t = 0; a + b = 0 | −1 < 0 < 1; no t when a + b ≤ 0 | holds | none |
| 1.5(b) forms | f = mult; f(x, y) = x·s_i(y) | rates add: a + b | holds | none |
| 1.5(c) location | bounds 0 and r in 1.3(c) | Ge(0) ∩ Le(c) ∋ s_i x ≠ 0 gives 0 ≤ c; z ∈ Ge(c) ∩ Le(r), z ≠ 0 gives c ≤ r | holds, with a ≤ r | none |
| 1.5(d), (e) | trivial hue; joined pair with a = 0 | b = r_p > 0, so (j, b) is a point and s_j y ∈ χ | holds | none |
| 1.6 tracks | hue track; T(k, r) = Ge(r); ε < 0 | j + k ≥ 1 has a factor in χ; A·T(k, r) ⊆ T(k, r); empty window | Checks true | none |
| 2.7(a) grid | η = 0.01, 0.49 | e^(0.00125) = 1.0012508 ≤ 1.0025; e^(0.06125) = 1.0631647 ≤ 1.1225 | holds | none |
| 2.7(a) thresholds | (1/2, 1/4), r = 1, (k, j) = (0, 0), (3, −2); a = t·r; 400000 random knives and (k, j, a) | 0.492064 > 0; −0.492064 < 0; 0.079436 < 0.581406; at a = t·r: −0.015872 < 0; no failure in the random test | holds; tolerance needed | none |
| 2.7 lines | all u, v | north (0,1), (1,0); line (0,1), (0,2), (1,2), (1,0); south (1,2), (2,1), (2,0), (0,2); six lines in all | Check and Example true | none |
| 2.7(c) | slice at a = lo(r), a = hi(r) | decided: Lt gives bottom with a ≤ lo, Gt then Lt(hi) gives middle; at hi, Lt gives middle, Gt gives top | holds | none |
| 2.7(d) unit | x = 1 | select(1, y) = 0 as rate 0 < lo; select(1, 1) = s_p(1) = 0 | agree | none |
| 2.8(a)–(c) | n = 0; N ≥ n; one-point index sets | Range(0) forces x = 0; pieces vanish off board(n), so scan_N = scan_n; Cuts(2x, 3y, 6z) | holds | none |
| 3.9(a) | values ±1, characteristic 0, 2, 3, 5 | 2 ≤ e; 2 = −1 in characteristic 3, 0 in characteristic 2 | Check true | none |
| 3.9(b), (c) | split at t and at 0 | −(−t + ε) < t < t + ε; on −l: −ε < 0 < ε | holds | none |
| 3.9(d) | a = 0, b = 2 | f_0 = x − y_1, f_1 = y_1; sizes 64g + 1 ≤ 65g | holds; Check wording | C01 |
| 3.10 | q = 32 | e^96/8 = 6.15·10⁴⁰ > 102400; 4e^128 ≤ e^160; binds 33 ≤ 64, 34 ≤ 63, 35 ≤ 2878, 36 ≤ 2878, 36 ≤ 31998; size 25600002 ≤ 32000000 | holds | none |
| 3.11(a), (b) | Ω = ∅; positive characteristic; S = {0, 1, 2, 3} | every signal has every width on ∅; no active embedding, 2 has width 0; 3·2^H ≤ e^(D + log 3) iff D ≥ H log 2 | Checks true | none |
| 3.12(a)–(c) | g = 1, g = 2, C = 10⁶ + D | Cg ≥ 32g + D at g = 1; Cg ≥ 10⁶g + 2D fails at g = 1, holds from g = 2 | holds | none |
| 3.13(a), (b) | lengths 1, 1 + 1 | a + C(g + 2); (g + 3) + (g + 3) = (g + 3)·2 | holds | none |
| Layer 3 Examples | the digit expansion | one family, not "digitizes" | wording | C02 |

**Sources.** OAI26RHE was read at Definitions 3.113–3.118 (printed pp. 244–246), 3.120–3.123 and the named paragraphs (pp. 250–252): every definition and lemma number, paragraph title and printed page in the README is where it says, and each description (the comparison of ranges when one line of a frame changes, micros with limiting frequency and slope, bins as differences of upper pieces, the line through the other two branches, widths by an integral basis and by embeddings, the threshold in [0.1, 0.9] with h = η/100 and precision h/10, the retained part above tX + (1 − t)Y, recombination of bits with summable budgets) matches the text. OAI26lib: the eighteen cited modules were opened; all 344 cited declaration names occur in the module named for them; Knife.lean, Zoom.lean, Half.lean and Selector.lean were read whole and Rates.lean (locate, slab, Point, On, Mark), Form.lean (Form, input, Join, Double), Track.lean, Scatter.lean (take_int, scatter, bin), Recipe.lean (Range, Scatter, Prep, cuts), SmallSelector.lean (small), CutWord.lean (read) and Game.lean (Live) at the statements. The README's statements agree with them, including the two remarks that the library's `input` concludes only a ≥ 0 and that it states the cut and the reading for g ≥ 32 only.

## Not verifiable

- PressureLawsAndTaggedPacketsPartV has no package README, no folder on main and no open pull request: its sections 2.3, 2.4, 3.6 and 4.8 were checked in its accepted design only. If its package renumbers or changes a clause, the seventeen `*Needs:*` citations here must be checked again.
- PressureLawsAndTaggedPacketsPartVII, PressureLawsAndTaggedPacketsPartVIII and PressureLawsAndTaggedPacketsPartX are filed targets on the board with no roadmap text: the "Downstream consumers" entries for them were compared only with the section numbers their filed texts cite (they agree in the sections named).
- The licence statements in `sources.toml` (Apache-2.0 for both sources) were not checked against the repository's licence file, which was not among the texts available.
- The claim that the library's declarations have closed terms was read from the text of the modules opened (none of the eighteen contains `sorry` or `axiom`); nothing was built.

## Source issues

- none

## For the human reviewers

- Licence: both sources are unrefereed, machine-written texts of the repository openai/math, recorded as Apache-2.0 with class author-page (`sources.toml`); the README restates the library's statements section by module file. `Suggested.lean` declares nothing, so no declaration is taken from it.
- Arrangement: sections 1.1–3.13 correspond to the library modules Planes, Stage, Rates, Boxes, Form, Track, Knife, Recipe, Game with Scatter, SmallSelector, Width with Zoom and Half, Selector, CutWord. The filed text fixes these thirteen sections, and the `*Needs:*` lines force the order.
- Sequencing: the supplier PressureLawsAndTaggedPacketsPartV is an accepted design on the board, not yet a package; this roadmap's citations of it are written without the section sign until that roadmap can be read by the section check.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0bee91456c430c169d52ff3b18222bd0eda95c25", "job": "RT-PressureLawsAndTaggedPacketsPartVI~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->

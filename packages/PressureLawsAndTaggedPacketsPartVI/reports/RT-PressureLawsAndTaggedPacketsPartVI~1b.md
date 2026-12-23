<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44060#issuecomment-8011213916 -->
Red team round 1 pass b (claude) of 0bee914

Verdict: accepted

**Source independence:** 14 passages compared with 2 sources (11 with OAI26RHE at its locators, 3 with comments of OAI26lib), none shared beyond paragraph titles and formulas; largest share OAI26lib, about 330 of about 350 locators; contents compared with OAI26lib: sections 1.1–1.6, 2.7, 2.8, 3.9–3.13 correspond in order to its modules Planes, Stage, Rates, Boxes, Form, Track, Knife, Recipe, Scatter, SmallSelector, Width, Selector, CutWord; this sectioning is the filed text's, and the `*Needs:*` lines force the order except for the places of 1.6, 3.9 and 3.11; the three layers are the roadmap's own.

**Research link:** The stage calculus and binary selector formalise the frequency projections and one-slot selector of OpenAI (2026), 3.6.3–3.6.5, the first step toward the gate step used for the zeros of elliptic L-functions, rank equals order of vanishing, and finiteness of Tate–Shafarevich groups; rests on the README Summary and OAI26RHE 3.6.3–3.6.5, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics and importance tests: all four headlines are declarations of github.com/openai/math (`locate`, `Knife.top/bottom/middle`, `Prep.cuts`, `Game.selector`), opened at commit 25d68c0; the manuscript is an unrefereed preprint. Field: number theory. Personal mathematics: no author match. Fit: no carrier at the pins.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; one small correction and two format notes, none blocking. Every statement, route and Check of the thirteen sections was recomputed (table below) and none failed. All manuscript locators and all library declaration names were opened and found. Every citation of PressureLawsAndTaggedPacketsPartV resolves in that roadmap's accepted design on the board, which is the only place it can be read today.

No finding (R-numbered remark) is raised.

## C01 — The Check "Bins telescope" of 3.9 identifies f_0 and f_1 with a box and a high cut without saying that this holds only at a watch with the two slope hypotheses

A reader takes "f_0 is the box of x between t_0 and t_1, and f_1 the high cut of x at t_1" (3.9, Checks, line 375) as identities of signals. They are not: f_0 = x − y_1 and f_1 = y_1 always, but x − y_1 matches box(l, t_0, t_1) only where high(l, t_0) fixes the point slices of e(x), that is at a watch with Slope_w(l, s, x) for some s > t_0; and y_1 matches high(l, t_1), which equals box(l, t_1, t_2) only where high(l, t_2) kills them, that is with Slope_w(−l, r, x) for some r with −r < t_2. These are exactly the hypotheses of 3.9(d). Append "at every watch with the two slope hypotheses of (d)" to the sentence.

## N01 — The last clause of the Check "Scalar is a condition" of 1.2 reads backwards

"it is not an ideal, as (b) requires of an ideal" (line 111) is meant as: by (b) an ideal port is scalar, so ℤ, not being scalar, is not an ideal. Would read more clearly in that form.

## N02 — 3.9(d) speaks of b − a cuts, of which one is never used

The route (line 365) takes cuts at the levels t_k for a ≤ k < b but sets z_a = x, so the cut at t_a is not used; b − a − 1 cuts at a < k < b suffice. The count bound b − a ≤ e^g covers either number, so nothing changes.

## Adversarial pass: values computed

`Suggested.lean` declares nothing (module docstring only, one import, empty namespace), so there is no declaration row; the rows are the README's bold targets.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) clash of "below" | point action, x = 1, (c, d) = (1, −1), (1, 1) | below (n, c) iff c > 0; (1, −1): below (−n, −1) fails, so hypothesis false; c + d ≤ 0 never has both c, d > 0 | holds | none |
| 1.1(b) products | point action, c = d = 1, b = 2; b = 0 excluded | 1·1 = 1 below (n, 2) as 2 > 0; W = {⟨v,·⟩ < b} is a cell only for b ≠ 0 (PressureLawsAndTaggedPackets §1.1) | holds | none |
| 1.1(c) clash of ceilings | point action, c = d = 0; c = −1, d = 0 | under (n, c) iff c ≥ 0; (0, 0): 1 ≠ 0, c + d = 0 not < 0; (−1, 0): hypothesis false | holds, strictness needed as the Check says | none |
| 1.1(c) products of ceilings | b = c + d + ε, route's t ∈ (c, b − d), s ∈ (d, b − t) | t + s < b; both intervals nonempty | holds | none |
| 1.1(c) mixing | t = 0; t = −1 with v ≠ w, c = 0, d = 1; route's s < (b − a + d)/(t + 1) | t = 0: ⟨z, k⟩ = ⟨v, k⟩ < a < b; (t + 1)d < b − a + d iff td < b − a; (t + 1)s < b − a + s gives ts < b − a; t = −1: bound −1 < 0, 1 not under | holds; fails at t = −1 as the Check says | none |
| 1.1(d) forks | l = (α; 0, 1), m = (α; 0, 2) | sites (t, ray(α, 0)) both; negatives (−t, ray(α, 1)) and (−t, ray(α, 2)) | holds; no equivalence | none |
| 1.1(e) tilting | d ≥ c and d < c | (d, 1) = (c, 1) + (d − c)(1, 0): bound b + (d − c)t; (d, 1) = (c, 1) + (c − d)(−1, 0): b + (c − d)(−t) = b + (d − c)t | holds | none |
| 1.2(a) Tot laws | point stage | Tot(f, x) iff x = f(∗); all laws are identities of K | holds | none |
| 1.2(b), (c) ports, under, cap | c + d = 0; n horizontal; ℤ ⊂ ℚ in the point stage | under(n, 0) = A; under(n, c)·under(n, d) ⊆ A trivially; ℤ is a port, 1/2·1 ∉ ℤ | holds | N01 |
| 1.3(a) horizontal bounds | point stage; c = 0; d < c | Ge(r) = A for r ≤ 0, {0} for r > 0; Le(r) = A for r ≥ 0, {0} else; Lt(0) = A ⊄ Le(0) in general; Ge(c) ∩ Le(d): −c + d < 0 gives 0 | holds | none |
| 1.3(b) rates | point stage; x = 0 | nonzero elements: rate 0 only; 0 has every rate (hence "nonzero") | holds | none |
| 1.3(c) locating a rate | point stage a = b = 0; zero slice; route | S = [0, ∞), sInf = 0, rate 0; zero slice: S = ℝ, first hypothesis fails for every a, statement vacuous; abs(b) + 1 ∈ S else abs(b) + 1 ≤ b; r ∈ S so a ≤ r | holds | none |
| 1.3(d) slabs, "lies on", s_p(1) = 0 | a = 0; point p of rate r_p > 0 | Gt(0) = A; s_p(1) has rates 0 and r_p ≠ 0, so is 0 | holds | none |
| 1.3(e) markers | x of rate 2 in Mark(l, 3), t = 1; and l′ = −l, t′ = −1 | 1·2 < 3: high(l, 1)x = x; −3 < −2: high(−l, −1)x = 0; sum x; clash: −a − b < 0 | holds, agrees with the split | none |
| 1.4(a) forks | l = (α; 0, 1) | other (1, 2); away (1, 2), (2, 1); meet (0, 1), (0, 2); −meet (1, 0), (2, 0) with first rays 1, 2 | holds | none |
| 1.4(c) boxes | a = b; b < c < a with x of slope c | box(l, a, a) = 0; box(−l, −b, −a) = (id − high(l, b)) − (id − high(l, a)); wrong order: −x ∈ Mark(l, ar) ∩ Mark(−l, −br) = {0}, false | holds for a ≤ b | none |
| 1.4(d) separation | a = b = 1, t = 0; a + b ≤ 0 | −1 < 0 < 1: keeps x, kills y; no t exists when a + b ≤ 0 | holds | none |
| 1.5(c) location and joins | bounds 0 and r in 1.3(c); join a + b = r, b ≥ 0 | 0 ≤ c from Ge(0) ∩ Le(c) ≠ {0}; c ≤ r from Ge(c) ∩ Le(r) ≠ {0}; a ≤ r consistent | holds; library `input` concludes a ≥ 0 only, as the README says | none |
| 1.5(d), (e) doubles, hue product | joined pair with a > 0; a = 0 | a > 0: (i, a) a point, s_i x ∈ χ; a = 0: b = r_p > 0, s_j y ∈ χ; product in the ideal χ | holds | none |
| 1.6 tracks | hue track; T(k, r) = Ge(r) | T(0, r) = A, T(k ≥ 1, r) = χ: product with j + k ≥ 1 has a factor in χ; Ge-track needs Ge(0) = A; ε < 0: window empty | holds | none |
| 2.7(a) grid | η = 0.01, 0.49 | e^0.00125 = 1.0012508 ≤ 1.0025; e^0.06125 = 1.063165 ≤ 1.1225; (1 + η/4)(1 − η/8) = 1 + η/8 − η²/32 ≥ 1 for η ≤ 4 | holds | none |
| 2.7(a) thresholds | knife (1/2, 1/4), r = 1, (k, j) = (0, 0), (3, −2); a = t·r | g_1 = 1.031743; 0.75 − 0.257936 = 0.492064 > 0 ≥ margin 0.4375; second: −0.492064 < 0; threshold(3, −2) = 0.079436 < 0.823714 − 0.242308 = 0.581406; at a = tr: (1 − t)r(g_j − g_(j+1)) = −0.015872 < 0 | holds; t + η needed | none |
| 2.7 lines | all (u, v) | line: (0,1), (0,2), (1,2), (1,0); south: (1,2), (2,1), (2,0), (0,2); all six lines of ι; north(u) forks line(u, v), south(u, v) forks −line(u, v) in all four cases | holds | none |
| 2.7(c) regimes | x ∈ Gt(hi); Lt(lo); rate a = lo(r) exactly | above(lo)x = above(hi)x = x, scan(0, y) = 0; both 0; a = c decided by the slice into Lt(c) or Gt(c) | holds | none |
| 2.7(d) unit | x = 1 | (c): rate 0 < lo(r_p), selector 0; (d): s_p(1) = 0 | agree | none |
| 2.8(a), (b) recipes | n = 0; cases hi ≤ a, a ≤ lo, middle with b = r − a | n = 0 forces x = y = 0, Cuts(0, 0, 0); Mark(line, g_k a − g_(m+1) b) above threshold·r; Mark(−line, g_m b − g_(k+1) a), −(·) < threshold·r; middle: b ≥ r − hi(r) > 0, both slices at points | holds | none |
| 2.8(c) bilinearity | one-point index sets, a = 2, b = 3 | Cuts(2x, 3y, 6z) | holds | none |
| 3.9(a) sizes | values {−1, 0, 1}; characteristic 2, 3, 5 | 2e^a ≤ e^(a+1); 2 has size 0 in characteristic 3 (image of −1) and 2 (image of 0), not for p ≥ 5 (2 + pk ∈ {−1, 0, 1} impossible) | holds | none |
| 3.9(b), (c) cut, scatter | split at t; at 0 on −l | −(−t + ε) < t < t + ε with ε = e^(−32g) | holds | none |
| 3.9(d) bins | a = 0, b = 2; sizes | f_0 = x − y_1, f_1 = y_1; 64g + 1 ≤ 65g for g ≥ 1; b − a ≤ e^(2g − g) | holds | C01, N02 |
| 3.10 small selector | q = 32 | 2n ≤ 4e^128 ≤ e^160; e^96/8 ≈ 6.2·10^40 > 102400; binds 33 ≤ 64, 34 ≤ 63, 35 ≤ 2878, 36 ≤ 2878, 36 ≤ 31998; 4 ≤ e² for four tasks; size 25600002 ≤ 32000000 | holds | none |
| 3.11(a) widths | Ω empty; positive characteristic; constant 1/2 | empty Ω: every signal has every width; no active embedding: 2 has width 0; 1/2 ∈ O_K[1/2] ∖ O_K, abs = e^(−log 2) | holds | none |
| 3.11(b) digits | S = {0, 1, 2, 3}, w = log 3 | b_0 + 2b_1 = x on S; Σ e^(−κ) = 1; 3·2^H ≤ 3e^D iff D ≥ H log 2 | holds | none |
| 3.12(a) fuel supply | H = 10^6 | C = 10^6 + D₀, C′ = 10^6 + D′; library `fuel_supply` has the same quantifiers (OAI26lib line 24) | holds | none |
| 3.12(b), (b′) one cut | g = 1 | 32(g + κ) ≤ 32g + 10^6 κ; Cg ≥ (10^6 + D)g ≥ 32g + D | holds for g ≥ 1 | none |
| 3.12(c) selector move | g = 1, 2 | width D + a + D + b + 10^6 g; needs Cg ≥ 10^6 g + 2D: false at g = 1 with C = 10^6 + D, true for g ≥ 2; q = g + κ + κ′ ≥ 32 | holds for g ≥ 32 | none |
| 3.13(a), (b), (b′) cut words | length 1 and 1 + 1 | a + Cg ≤ a + C(g + 2); box: a + C(g + 1) + 1 ≤ a + C(g + 2); (g + 3) + (g + 3) = (g + 3)·2 | holds | none |
| Examples, the point stage | stage laws one by one | slice decides c: h-side for c > 0, −h-side for c < 0; exactly one of l, −l has r < r′; every element under every (n, 0); no slice at a rate r > 0 since 1 ≠ 0 has rate 0 only | is a stage with no points | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes, at the head of its open pull request | yes: cells, half-spaces with nonzero bound are cells, intersections of cells | |
| 1.1 | PressureLawsAndTaggedPacketsPartV 2.3 | yes, in its accepted design on the board | yes: (b) normals, actions with the unit, products and one-sided tandem laws, cuts, below, ceilings; (c) lines and tilts; (f)(i)–(iv) the facts 1.1(a) and 1.1(d) recall | read in the design: that roadmap has no package or content pull request yet |
| 1.2 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d) stages with Tot, slices, high cuts; (e) ports, safe, All, ideal, cap is a port | |
| 1.3 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d) the slice decides c ≠ 0; (e) Ge, Le, rates, points, "lies on", Mark | |
| 1.4 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (c) lines; (e) Slope, rooted | |
| 1.5 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d), (e) hues | |
| 1.6 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (e) hues, the trivial hue | |
| 2.7 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d) | |
| 2.8 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d), (e) | |
| 3.9 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: (a) watches, Get, integer signals, Slope_e; (b) compact and split with the constants e^(32g), e^(−32g), size 32g; (c) the four rules | |
| 3.10 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: (b), (c) | |
| 3.11 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: (a) signals, integer signals | |
| 3.11 | PressureLawsAndTaggedPacketsPartV 4.8 | yes | yes for a number field: (b) modes, admissible, active, Digits, digitizes; 3.11 states the same clauses for every field and says so | |
| 3.12 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: (c) summable costs | |
| 3.12 | PressureLawsAndTaggedPacketsPartV 4.8 | yes | yes: (b) DigitSupply, with the quantifiers 3.12(a) uses | |
| 3.13 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d) high cuts of compatible lines commute | |
| 3.13 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: (c) bind and pair rules | |

Prose citations also opened: PressureLawsAndTaggedPackets Conventions (Arch K), §2.10 (gates), §5.1 (Hue_K(c)); PressureLawsAndTaggedPacketsPartV §3.6(a) (still functions); DispersiveHarmonicAnalysis §2.2 on main (bilinear Fourier multipliers, the Coifman–Meyer class). All exist and say what is attributed to them. PressureLawsAndTaggedPacketsPartIX at its open head cites this roadmap at 1.3(d), 1.6(a)–(b), 2.7, 3.11(a), 3.12(c), 3.13(b); each exists here with the statement that roadmap quotes, and the Downstream consumers entry agrees.

## Dependency and section checks

```
moved: PressureLawsAndTaggedPacketsPartV moved in the merge order up before PressureLawsAndTaggedPacketsPartVI (supplier of it listed after it); checked as moved (the worker moves it there when it submits)
depcheck: 103 roadmaps, 447 edges, 0 problem(s)
```

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. The accepted design of PressureLawsAndTaggedPacketsPartV names this roadmap only in its Downstream consumers and in an outline marked as orientation, on no `*Needs:*` line, so there is no cycle between the two.

## Verified sound

- Declarations read: 0 (`Suggested.lean` declares none; its docstring names the four headlines as not statable, each with the missing carriers, and the pinned Mathlib and Tau Ceti have no stage, scene action, game or mode). No `set_option`, no `lemma`, no sorry'd data. No padding. The one statement that is statable at the pins, the arithmetic of 2.7(a), is about bare reals and is correctly not treated as a headline.
- Targets read: 13 sections, 50 lettered clauses, every route line; 37 rows of computed values above.
- Checks tested: 43 of 43 recomputed; none false or vacuous. One is worded loosely (C01).
- Manuscript locators verified: 16 of 16 (OAI26RHE 3.6.3, 3.6.4, 3.6.5; Definitions 3.114, 3.115, 3.116, 3.120, 3.123; Lemmas 3.118, 3.121, 3.122 with "Reduction to bits"; the paragraphs "Frequency and slope on a fine grid", "Binning and sign choices", "Uniform formulas and costs", "Selecting one fraction", "Two slots"), each on the printed page the README gives (OAI26RHE lines 12469–12894). Each description of the manuscript was compared with the text and is accurate, including h = η/100, bins of precision h/10 and t ∈ [.1, .9] at OAI26RHE lines 12850–12861.
- Library locators verified: about 330 declaration names in 18 modules of OAI26lib at commit 25d68c0, all found in the file named. Statements compared in full for Knife.lean (the whole file), Zoom.lean (modes, Bound, Digits, Digitizes for any field), Selector.lean (OAI26lib lines 20–65), and for `locate`, `bounded_slice`, `input`, `Form`, `Blade`, `Range`, `Scatter`, `Prep`, `Prep.cuts`, `scatter`, `bin`, `small`, `read`, `Width`, `combine`. Constants agree (32, 65, 10^6, the width a + C(g + |u| + 1)|u|). The README's three remarks on where it goes beyond the library (a ≤ r in 1.5(c); g ≥ 1 in 3.12(b′) and 3.13(b′)) are accurate.
- Mathlib names: 23 of 23 found at the pin, among them `Real.add_one_le_exp`, `Real.one_sub_le_exp_neg`, `Real.exp_one_gt_two`, `exists_lt_of_csInf_lt`, `Int.card_Ico`, `Filter.eventually_all` (finite index type), `NumberField.RingOfIntegers` (defined as `integralClosure ℤ K` for any field K), `NumberField.IsTotallyComplex`.
- Sibling citations checked: 17 on `*Needs:*` lines (table above) and 5 in prose.
- Ownership: no roadmap on main or open pull request states the stage calculus, knives, recipes, widths, fuel or cut words; PressureLawsAndTaggedPacketsPartIX only cites them. The package makes no supplier addition (`additions.json` is empty; the plan has no gap) and the README has no gap wording.
- Policy: no pull-request number, process narrative, machine path or extraction line number in the README or the docstring; every section has a `*Needs:*` line and locators.
- The finding of the package review about the unsigned form of the Part V citations on the `*Needs:*` lines was settled as not actionable in this package. The reason given holds: Part V has no folder the section check can read, each citation has the full roadmap name directly before one id, and this roadmap has no section 2.3, 2.4 or 4.8. It is not re-raised.
- Filed text: 13 sections and the preamble compared (board issue 40971); departures: none. Every clause of §§1–13 is carried with its hypotheses, constants and status T1. §1(a) and the first sentence of §1(d) are carried as citations of PressureLawsAndTaggedPacketsPartV §2.3(f), which states them as filed. §5(c) keeps a ≥ 0 beside the added a ≤ r. §§12(b) and 13(b) keep g ≥ 32 beside the added (b′). The filed spindle "axis 6 of seven" is kept as the clauses 1.5(f), 2.7(e), 2.8(d), 3.10(b), 3.12(d) beside the statement for any axis set. Filed "Part V §§3, 4, 8(b)" and "Part I's Notation" follow those texts to their present ids 2.3, 2.4, 4.8(b) and Conventions. The filed end goal is in the Summary.

Source independence: 14 passages compared with 2 sources (11 with OAI26RHE at its locators, 3 with comments of OAI26lib), none shared beyond paragraph titles and formulas; largest share OAI26lib, about 330 of about 350 locators; contents compared with OAI26lib: sections 1.1–1.6, 2.7, 2.8, 3.9–3.13 correspond in order to its modules Planes, Stage, Rates, Boxes, Form, Track, Knife, Recipe, Scatter, SmallSelector, Width, Selector, CutWord; this sectioning is the filed text's, and the `*Needs:*` lines force the order except for the places of 1.6, 3.9 and 3.11; the three layers are the roadmap's own.

Research link: The stage calculus and binary selector formalise the frequency projections and one-slot selector of OpenAI (2026), 3.6.3–3.6.5, the first step toward the gate step used for the zeros of elliptic L-functions, rank equals order of vanishing, and finiteness of Tate–Shafarevich groups; rests on the README Summary and OAI26RHE 3.6.3–3.6.5, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics and importance tests: all four headlines are declarations of github.com/openai/math (`locate`, `Knife.top/bottom/middle`, `Prep.cuts`, `Game.selector`), opened at commit 25d68c0; the manuscript is an unrefereed preprint. Field: number theory. Personal mathematics: no author match. Fit: no carrier at the pins.

## Not verifiable

- That the library's declarations compile: nothing was built, as the README itself says; "proved in the collection's Lean development" was checked only as "a declaration with a proof term stands in the file".
- The statements of PressureLawsAndTaggedPacketsPartV in their final form: read in its accepted design, since it has no package yet. If its package changes the clauses of 2.3, 2.4 or 4.8(b), the contracts here need rereading.
- The repository's licence file was not opened; the filed text reports Apache-2.0.

## Source issues

- none

## For the human reviewers

- **Arrangement.** The thirteen sections match thirteen modules of the cited formal library one to one and in order (list in the `Source independence:` line). The filed text (board issue 40971) fixes this sectioning, so no reorganisation was asked for.
- **Sequencing.** Every supplier citation of PressureLawsAndTaggedPacketsPartV was checked against its design on the board; that roadmap has no package or content pull request, and the section check reads no edge to it until it does.
- **Scope beyond the development.** The statements for an arbitrary axis set J and spindle ι, the bound a ≤ r of 1.5(c), and the clauses (b′) for g ≥ 1 are the roadmap's own generalisations; the library carries the seven-axes, a ≥ 0 and g ≥ 32 forms, which the README keeps beside them.
- **Licence.** Sources are machine-written and unrefereed; the README restates the library's definitions and keeps its names (Knife, Fuel, Range, Scatter, Width). Licence as filed: Apache-2.0, not opened in this pass.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0bee91456c430c169d52ff3b18222bd0eda95c25", "job": "RT-PressureLawsAndTaggedPacketsPartVI~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->

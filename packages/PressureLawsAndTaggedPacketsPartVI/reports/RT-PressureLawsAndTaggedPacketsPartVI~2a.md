<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44060#issuecomment-8013347822 -->
Red team round 2 pass a (claude) of e0881d2

Verdict: accepted

**Source independence:** 15 passages compared with 2 sources (12 with OAI26RHE at its locators, 3 with docstrings of OAI26lib, Sharp/Gate/Knife.lean), none shared beyond formulas and runs of at most five words; largest share OAI26lib, named in 13 of 13 Locators paragraphs (OAI26RHE in 11); contents compared with OAI26RHE 3.6.3–3.6.5: independent; against OAI26lib the thirteen sections correspond to its module files, a sectioning the filed text fixes and whose order the `*Needs:*` lines force except for the places of 1.6, 3.9 and 3.11 (see the human reviewers' section).

**Research link:** The stage calculus and the binary selector are those of the formal library of OpenAI (2026), which its preprint on the Riemann hypothesis for elliptic curves uses in 3.6.3–3.6.5 toward the gate step; the selector is compared with bilinear Fourier multipliers of Coifman–Meyer type. Rests on the README Summary and 2.7, and on OAI26RHE 3.6.5, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit, since all four headlines are declarations of the OpenAI collection's library (opened at commit 25d68c0: locate, Knife.top/bottom/middle, Prep.cuts, Game.selector) and the preprint is unrefereed. Field: mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Second round. The five distinct remarks of the first round (three small corrections, three format notes, two of them the same remark) are all repaired at this head, and no repair introduced an error. The full pass was run again on the whole README (13 sections, 50 lettered clauses, 43 Checks) and on `Suggested.lean` (no declaration): every statement, route and Check was recomputed, the supplier citations were read in the suppliers, the library names were opened at the pin, and the manuscript locators were read in the text. No finding, no new small correction and no new format note.

Source independence: 15 passages compared with 2 sources (12 with OAI26RHE at its locators, 3 with docstrings of OAI26lib, Sharp/Gate/Knife.lean), none shared beyond formulas and runs of at most five words; largest share OAI26lib, named in 13 of 13 Locators paragraphs (OAI26RHE in 11); contents compared with OAI26RHE 3.6.3–3.6.5: independent; against OAI26lib the thirteen sections correspond to its module files, a sectioning the filed text fixes and whose order the `*Needs:*` lines force except for the places of 1.6, 3.9 and 3.11 (see the human reviewers' section).

Research link: The stage calculus and the binary selector are those of the formal library of OpenAI (2026), which its preprint on the Riemann hypothesis for elliptic curves uses in 3.6.3–3.6.5 toward the gate step; the selector is compared with bilinear Fourier multipliers of Coifman–Meyer type. Rests on the README Summary and 2.7, and on OAI26RHE 3.6.5, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit, since all four headlines are declarations of the OpenAI collection's library (opened at commit 25d68c0: locate, Knife.top/bottom/middle, Prep.cuts, Game.selector) and the preprint is unrefereed. Field: mathematics. No cited author matches the pull request's author.

## Earlier remarks, verified at this head

The first round had no finding. Its small corrections and format notes, each checked in the text:

| earlier remark | state | the repaired passage (README) | checked how |
| --- | --- | --- | --- |
| pass a C01 and pass b C01: the Check "Bins telescope" of 3.9 called f_0 a box without the slope hypotheses | repaired | "At every watch, Take_w(l, t_1, x, f_1) … At a watch with the two slopes of (d), f_0 matches the box of x between t_0 and t_1, and f_1 the box between t_1 and t_2. Without the first slope the box fails: …" | With a = 0, b = 2: z_0 = x, z_1 = y_1, z_2 = 0, so f_1 = y_1 and f_0 = x − y_1. Negative control: a point slice in Mark(−l, −c·r_p) with c < t_0 is killed by high(l, t_0) and high(l, t_1) by the third law of 1.3(e) (c·r_p < t_0·r_p ≤ t_1·r_p), so the box is 0 there while s_p e(f_0) = s_p e(x) − 0 ≠ 0. True as written. |
| pass a C02: an Example of Layer 3 said one digit expansion gives a fuel constant | repaired | "a mode z that digitizes at (10⁶, D) with D ≥ 1 has Fuel(z, 10⁶ + D) (3.12, Checks)" | Fuel(z, C) asks C ≥ 1 and some D′ ≥ 1 with 10⁶ + D′ ≤ C at which z digitizes; D′ = D, C = 10⁶ + D. At D = 1/2 the sentence without "D ≥ 1" would be false; with it, true. |
| pass a N01: 1.5(a) did not say the horizontal cuts are linear for R | repaired | "… s_i and e_(G,U) for every frame G and U ⊆ M_G, hence below(c), above(c) and slab(a, b) for all reals, are linear for R", with the reason in the route | e_(G,U) is K-linear (action) and keeps admissible sums (stage law, PressureLawsAndTaggedPacketsPartV §2.3(d)); below(c) = cut_h(c) is an e_(G,U) also at c = 0. The blade clause still asks c ≠ 0, which port closure needs. No new error. |
| pass b N01: a clause of the Check "Scalar is a condition" of 1.2 read backwards | repaired | "it is not scalar (1/2·1 ∉ ℤ), hence not an ideal, since by (b) every ideal port is scalar" | ℤ in the point stage over ℚ: closed under sums, negatives, the one slice (identity), horizontal cuts (identity or 0), admissible sums (x = f(∗)); 1/2·1 ∉ ℤ. |
| pass b N02: the route of 3.9(d) counted one cut too many | repaired | "The b − a − 1 cuts of (b) at the levels t_k, a < k < b (none when b = a + 1) … since b − a − 1 ≤ e^(2g − g)" | z_a = x needs no cut; b − a − 1 ≤ b − a ≤ e^g; with no cut the purchase is trivial (first rule of PressureLawsAndTaggedPacketsPartV §2.4(c)). The statement of (d) is unchanged. |

The one finding of the package review that its repair marked not actionable in this package (the `*Needs:*` citations of PressureLawsAndTaggedPacketsPartV are written without the section sign while that roadmap is only an accepted design) is settled and is not raised again: its reason still holds at this head, since that roadmap is still neither on main nor in an open pull request. It is repeated for the human reviewers below.

## Running table: declarations and targets

`Suggested.lean` declares nothing (48 lines: a header, one import, the module docstring, an empty namespace). Its docstring names the four headlines as not statable and what each lacks; I confirmed by search of the pinned Mathlib and Tau Ceti that neither has stages, actions of a scene on an algebra, games or modes (the only "stages" in Tau Ceti are those of filtrations and towers). The knife arithmetic of 2.7(a), which is statable over the reals, is algebra on bare scalars and is rightly kept out. No sorry'd data, no `set_option`, no `lemma`.

Headline theorems (README Summary): locating a rate (1.3(c)); the three regimes of the selector (2.7(c)); recipes realise the selector (2.8(b)); the selector move (3.12(c)). None is statable at the pins; each is named in the module docstring. Nothing is padding, there being no declaration.

Bold targets and the values computed on each (model used throughout: a momentum (k₁, k₂) in the frame of a line, "below (n, c)" as support in ⟨v, k⟩ < c, ceilings as ⟨v, k⟩ ≤ c; and the point stage of the README's Examples, where a nonzero element is below (n, c) exactly for c > 0):

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) clash, c + d ≤ 0 | point action, c = 1, d = −1 | below (−n, −1) fails for 1 (−1 < 0); so no nonzero element meets both | holds | none |
| 1.1(c) clash strict | point action, c = d = 0 | 1 under (n, 0) and (−n, 0), 1 ≠ 0 | c + d < 0 needed, as stated | none |
| 1.1(c) mixing route | t = 0; t = 2, c = 0, d = 1, b = 3 | interval for a: (0, 1); a = 1/2 gives s ∈ (1, 3.5/3); s = 1.1: a + ts = 2.7 < 3 | holds | none |
| 1.1(c) mixing, t = −1 | v ≠ w, c = 0, d = 1 | bound −1 < 0, 1 not under it | negative control true | none |
| 1.1(e) tilting at a rate | k₁ = t, c·k₁ + k₂ ≤ b | d·k₁ + k₂ ≤ b + (d − c)t, both for d ≥ c and d < c (coefficient c − d on −h, bound b + (c − d)(−t)) | holds | none |
| 1.2(c) under·under | c = 1, d = −1 (c + d = 0) | under(n, 0) = A | holds by the junk value, as the Check says | none |
| 1.3(a) Ge(c) ∩ Le(d) = {0}, d < c | ceilings (h, d), (−h, −c) | d − c < 0, clash of 1.1(c) | holds | none |
| 1.3(c) locating | zero slice; point stage a = b = 0 | zero slice: every c passes both tests, so no a bounds them below, hypotheses fail (no false conclusion); point stage: S = [0, ∞), inf = 0 | holds; abs(b) + 1 ≠ 0 is decided, lies in S | none |
| 1.3(d) slab | a = 0; a, b ≠ 0 | slab(0, b)x ∈ Gt(0) = A; membership in Lt(b) asked only for a ≠ 0, where above(a) is a cut at a cell | hypotheses exactly what the route uses | none |
| 1.3(e) markers | rate 2, Mark(l, 3), t = 1 | high(l, 1)x = x (2 < 3); high(−l, −1)x = 0 (−3 < −2); sum x | agrees with the split | none |
| 1.4(a) forks | l = (α; 0, 1) and l = (α; 1, 0) | meet = (0,1), (0,2), resp. (1,2), (1,0); away = (1,2), (2,1), resp. (2,0), (0,2); first rays of −meet and away agree in all four cases | holds | none |
| 1.4(c) box flip and markers | b < c < a at slope c, rate r > 0 | box(l, a, b)x = −x; wrong-order marker clause would force −x ∈ {0} | Check true | none |
| 1.4(d) separation | a = b = 1, t = 0 | keeps x, kills y | holds | none |
| 1.5(c) location and joins | bounds 0 and r in 1.3(c) | 0 ≤ c from Ge(0) ∩ Le(c); c ≤ r from Ge(c) ∩ Le(r) on z ≠ 0; a + b = r by uniqueness of rates | holds | none |
| 1.5(e) product on a hue | joined pair with a = 0 | then b = r_p > 0, s_j y ∈ χ, product in the ideal | holds | none |
| 1.6 tracks | hue track; T(k, r) = Ge(r) | hue track passes all laws; Ge-track needs Ge(0) = A | Checks true | none |
| 2.7(a) grid | η = 0.01, 0.49 | e^0.00125 = 1.0012508 ≤ 1.0025; e^0.06125 = 1.063165 ≤ 1.1225 | holds | none |
| 2.7(a) first inequality | knife (1/2, 1/4), r = 1, (k, j) = (0, 0), (3, −2) | 0.492064 > 0 (margin 0.4375); 0.581406 > 0.079436 | holds | none |
| 2.7(a) second inequality | same knife, a = 1/4 | g_1/4 − 3/4 = −0.492064 < 0 = threshold | holds | none |
| 2.7(a) without the tolerance | a = t·r | difference (1 − t)r(g_j − g_(j+1)) < 0; −0.015872 at the knife above | negative control true | none |
| 2.7 the six lines | u, v ∈ {false, true} | line: (0,1), (0,2), (1,2), (1,0); south: (1,2), (2,1), (2,0), (0,2); south forks −line in all four | Check true; the six lines of the axis all occur | none |
| 2.7(c) regimes | rate a = hi(r) exactly | slice decides hi(r): top case (hi ≤ a) or middle case (a ≤ hi); both listed | the three-way statement covers ties | none |
| 2.7(d) unit | y = 1 | joined pair with s_j 1 ≠ 0 has b = 0, a = r > hi(r); select(1, 1) = s_p(1) = 0 both ways | holds | none |
| 2.8(b) recipes | a = hi(r) tie; N > n; n = 0 | at the tie both computations of T(i, j) are valid, so either case of 2.7(c) matches; terms off board(n) vanish because F_k = 0 there and Matches holds for every k; n = 0 forces x = y = 0 | holds | none |
| 3.9(a) sizes | values ±1 | difference 2 ≤ e; in characteristic 3, 2 = −1 has size 0 | Check true | none |
| 3.9(b)–(d) | ε = e^(−32g); b = a + 1 | −(−t + ε) < t < t + ε; one bin, no cut, f_a = x | holds | none |
| 3.10 | q = 32 | 2n ≤ 4e^128 ≤ e^160; e^96/8 ≈ 6.2·10⁴⁰ > 102400; binds 33 ≤ 64, 34 ≤ 63, 35 ≤ 2878, 36 ≤ 2878, 36 ≤ 31998; size 25600002 ≤ 32000000 | holds | none |
| 3.11 widths and digits | S = {0, 1, 2, 3}, w = log 3 | Σ e^(−κ) = 1; 3·2^H ≤ 3e^D iff D ≥ H log 2; positive characteristic: no active embedding | Checks true | none |
| 3.12(b), (b′), (c) | g = 1, g = 2 | cut: Cg ≥ 32g + D at g = 1; selector: Cg ≥ 10⁶g + 2D from g = 2, fails at g = 1 for C = 10⁶ + D | holds; the Check is right | none |
| 3.13(b), (b′) | abs(u) = abs(v) = 1 | (g + 3) + (g + 3) = 2(g + 3); box: C(g + 1) + 1 ≤ C(g + 2) as C ≥ 1 | holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes, at the head of its open pull request | yes: frames, momentum spaces, sites, cells with the nonzero bound, intersections of cells | |
| 1.1 | PressureLawsAndTaggedPacketsPartV 2.3 | yes, in its accepted design on the board | yes: (b) actions and cuts, (c) lines and tilts, (f)(i)–(iv) | (a) and the first sentence of (d) are recalled from (f) |
| 1.2 | PressureLawsAndTaggedPacketsPartV 2.3 | yes, design | yes: (d) the laws of Tot, slices and high cuts; (e) ports, cap is a port | |
| 1.3 | PressureLawsAndTaggedPacketsPartV 2.3 | yes, design | yes: (d) "each slice decides every c ≠ 0"; (e) Ge, Le, rates, points, Mark | |
| 1.4 | PressureLawsAndTaggedPacketsPartV 2.3 | yes, design | yes: (e) Slope and rooted; (d) the split of high cuts | |
| 1.5 | PressureLawsAndTaggedPacketsPartV 2.3 | yes, design | yes: (d), (e) hues as All ideal ports | |
| 1.6 | PressureLawsAndTaggedPacketsPartV 2.3 | yes, design | yes: (e) hues, "lies on" | |
| 2.7 | PressureLawsAndTaggedPacketsPartV 2.3 | yes, design | yes: (d) deciding, used at a = lo(r), hi(r) | |
| 2.8 | PressureLawsAndTaggedPacketsPartV 2.3 | yes, design | yes: (d) high cuts commute with slices | |
| 3.9 | PressureLawsAndTaggedPacketsPartV 2.4 | yes, design | yes: (a) integer signals, Slope_e; (b) compact and split moves with the bounds 32g; (c) the batch rule | |
| 3.10 | PressureLawsAndTaggedPacketsPartV 2.4 | yes, design | yes: (c) bind with c + 1 ≤ a, the pair rule, the batch rule; (b) the compact move | |
| 3.11 | PressureLawsAndTaggedPacketsPartV 2.4 | yes, design | yes: (a) signals and integer signals | |
| 3.11 | PressureLawsAndTaggedPacketsPartV 4.8 | yes, design | yes: (b) modes, admissible values, active embeddings, Digits, digitizing, for a number field | 3.11 restates them for every field and says so |
| 3.12 | PressureLawsAndTaggedPacketsPartV 2.4 | yes, design | yes: (c) the rule of summable costs | |
| 3.12 | PressureLawsAndTaggedPacketsPartV 4.8 | yes, design | yes: (b) DigitSupply, with D for all focus modes and D′ depending on K for the wide mode | matches 3.12(a) |
| 3.13 | PressureLawsAndTaggedPacketsPartV 2.3 | yes, design | yes: (d) high cuts of compatible lines commute | |
| 3.13 | PressureLawsAndTaggedPacketsPartV 2.4 | yes, design | yes: (c) the pair rule and bind | |

In prose: PressureLawsAndTaggedPackets §2.10 (Gates) and §5.1 (Hue_K) exist at the head of its open pull request with those notions; its Conventions define Arch K as the ring maps K → ℂ; PressureLawsAndTaggedPacketsPartV §3.6(a) defines the still functions; DispersiveHarmonicAnalysis §2.2 on main is "Bilinear Fourier multipliers and the Coifman–Meyer theorem". The one open consumer, PressureLawsAndTaggedPacketsPartIX, cites 1.3(d), 1.6(a)–(b), 2.7, 3.11(a), 3.12(c) and 3.13(b) with the statements these sections make.

## Dependency and section checks

Dependency check:

```
moved: PressureLawsAndTaggedPacketsPartV moved in the merge order up before PressureLawsAndTaggedPacketsPartVI (supplier of it listed after it); checked as moved (the worker moves it there when it submits)
depcheck: 104 roadmaps, 460 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The `moved:` line is not a defect.

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

I also read every `*Needs:*` line against its section's statement, route and Checks: each lists what the section uses (1.1–1.6, 2.7, 2.8, 3.9–3.13), with no forward reference and no cycle.

## Verified sound

- Declarations read: 0 (the file declares none); module docstring read whole.
- Targets read: 13 sections, 50 lettered clauses, with every route; all recomputed, 30 rows above with values.
- Checks tested: 43 of 43, each recomputed; none false, none vacuous. The Checks of the point stage are sound because it is a stage: the split of high cuts, the ceiling law and the deciding of slices were verified for it.
- Locators verified: all 14 printed locators of OAI26RHE (Definitions 3.114, 3.115, 3.116, 3.120, 3.123; Lemmas 3.118, 3.121, 3.122 and its proof; the paragraphs "Frequency and slope on a fine grid", "Binning and sign choices", "Uniform formulas and costs", "Selecting one fraction", "Two slots"), each on the printed page the README gives, and each supporting what it is cited for (for example the threshold range [0.1, 0.9], h = η/100 and relative precision h/10 at OAI26RHE lines 12849–12863). In OAI26lib: Knife.lean whole (Knife, g, g_upper, threshold_lt, threshold_gt, partX, partY, gate, geo, select, cases_slice, unit, Cuts), and the statements of Rates.lean locate, Form.lean Lin, Blade, Form, input, Recipe.lean Prep.cuts, SmallSelector.lean Knife.small, Selector.lean fuel_supply, take, selector, CutWord.lean read. They agree with 1.3(c), 1.5, 2.7, 2.8(b), 3.10(a), 3.12 and 3.13(b); the README's remarks that the library's input concludes only a ≥ 0 and that its cut and reading are stated for g ≥ 32 are right.
- Library names: all 23 Mathlib names of the supplier contracts exist at the pin (`Real.add_one_le_exp`, `Real.one_sub_le_exp_neg`, `Real.exp_one_gt_two`, `csInf_le`, `exists_lt_of_csInf_lt`, `exists_between`, `Int.card_Ico`, `Finset.sum_insert`, `Finset.abs_sum_le_sum_abs`, `Nat.ceil`, `Nat.le_ceil`, `Filter.eventually_all` with a `Finite` index, `Filter.eventually_ge_atTop`, `NumberField.RingOfIntegers`, `IsGalois`, `NumberField.IsTotallyComplex`, `norm_mul`, `norm_add_le`, `norm_sum_le`, and `Real.exp`, `sInf`, `Finset.Ico`, `Filter.atTop`). `NumberField.RingOfIntegers` is `integralClosure ℤ K` for any field K, as 3.11 says.
- Sibling citations checked: 17 on `*Needs:*` lines (table above) and 6 in prose.
- Policy: no pull-request number, process narrative, machine path, line number of a source or of a library file in the README or the Lean file; `additions.json` is empty and the plan declares no gap; the pull request changes only this folder.
- Ownership: no roadmap on main or open states stages, ports, markers, the selector, recipes, widths, fuel or cut words; the stage, the games and the modes are cited from PressureLawsAndTaggedPacketsPartV, and the restatement of modes for every field in 3.11 says where it belongs.
- Filed text: 13 sections compared; departures: none. The clauses on seven axes (1.5(f), 2.7(e), 2.8(d), 3.10(b), 3.12(d)) carry the filed statements with spindle 6 beside the statements for a general spindle; 3.12(b′) and 3.13(b′) are additions beside the filed (b); the filed end goal (board issue 40971, "Why it matters for the library") is in the Summary in the README's own words.

## Not verifiable

- PressureLawsAndTaggedPacketsPartV has no package README, no folder on main and no open pull request: its sections 2.3, 2.4, 3.6 and 4.8 were read in its accepted design only. If its package changes a clause or a number, the seventeen `*Needs:*` citations here must be checked again.
- PressureLawsAndTaggedPacketsPartVII, PressureLawsAndTaggedPacketsPartVIII and PressureLawsAndTaggedPacketsPartX have no roadmap text yet: their entries under "Downstream consumers" could not be compared with a README.
- Of OAI26lib, the modules Planes, Stage, Boxes, Track, Game, Scatter, Width, Zoom, Half, Frozen and Action were not reopened this round beyond what is listed above; the first round read them. Nothing was built from the library: that its declarations have closed terms was read from the text (no `sorry` or `axiom` in the modules opened).
- The Apache-2.0 statement in `sources.toml` was not checked against the repository's licence file.

## Source issues

- none

## For the human reviewers

- Licence: both sources are unrefereed, machine-written texts of the repository openai/math, recorded as Apache-2.0 with class author-page (`sources.toml`); the README restates the library's statements. `Suggested.lean` declares nothing, so no declaration is taken from it.
- Arrangement: sections 1.1–3.13 correspond one to one to the library modules Planes, Stage, Rates, Boxes, Form, Track, Knife, Recipe, Game with Scatter, SmallSelector, Width, Selector, CutWord; the filed text (board issue 40971) fixes these thirteen sections.
- Sequencing: PressureLawsAndTaggedPacketsPartV, the main supplier, is an accepted design on the board only; the `*Needs:*` lines cite it without the section sign until it can be read, a point the package repair recorded as not actionable here.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e0881d234a7548c3c95ff68c7f3063bc75809c00", "job": "RT-PressureLawsAndTaggedPacketsPartVI~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->

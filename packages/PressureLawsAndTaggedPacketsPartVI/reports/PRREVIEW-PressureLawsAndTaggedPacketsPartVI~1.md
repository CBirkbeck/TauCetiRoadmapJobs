# Review of PressureLawsAndTaggedPacketsPartVI (pull request #8419 at 513bead)
**Verdict:** accepted

**Summary.** Accepted with no findings: every statement, route, Check and computed value of the thirteen sections holds, each sampled locator says what the README attributes to it, and every citation of PressureLawsAndTaggedPacketsPartV resolves in that roadmap's board package. Both small corrections are about the pull request's description. It calls every non-main roadmap in the README a consumer, although the main supplier PressureLawsAndTaggedPacketsPartV is neither on main nor in a pull request, and it does not say that `Suggested.lean` declares nothing. There are two format notes and one question for the author; the human reviewers have a licence fact (the sectioning follows the cited library's modules) and a merge dependency on PartV to note.

## C01 — The description's dependency paragraph calls every roadmap the README names, other than those on main or in the listed pull requests, a consumer, but the main supplier is neither

A maintainer reading the merge-order block would merge this pull request once #7831, #7620 and #7656 are in, and then every Needs line would cite a roadmap that main does not have. The description says that "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite", and its merge order lists only ZerosOfLFunctions, RankAndOrderOfVanishing and PressureLawsAndTaggedPackets. PressureLawsAndTaggedPacketsPartV is not on main and is not an open pull request. Yet the README cites it as a supplier on sixteen Needs lines and Dependencies paragraphs (its 2.3, 2.4 and 4.8, for example at lines 76, 287, 428 and 459). The "0 problems" of the dependency check also reflects only that PartV is absent from the tree. The paragraph also promises the roadmaps the README cites "and what they in turn need", but names none. A sentence that would be right: "PressureLawsAndTaggedPacketsPartV, which the README cites for stages, games and digits (its 2.3, 2.4 and 4.8), is not yet a pull request; this pull request merges after it reaches main." Since the merge-order block is generated, the fix goes in the prose.

## C02 — The description does not say that `Suggested.lean` declares nothing

The description says "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti". That is vacuously true, because the file has no declaration at all. A reader expecting an acceptance test learns that only by opening it. Its module docstring gives the reason correctly: none of the four headlines (1.3(c), 2.7(c), 2.8(b), 3.12(c)) is statable, because neither pinned library has stages, scene actions, games or modes. A sentence that would be right: "`Suggested.lean` declares nothing: none of the four headline theorems is statable at the pins, as its docstring explains."

## N01 — Needs lines and Dependencies paragraphs cite `PressureLawsAndTaggedPacketsPartV 2.3` (and 2.4, 4.8) without the section sign

Lines 76, 103, 140, 171, 209, 231, 251, 287, 325, 343, 367, 398, 428, 459, 486 and 504. House style is `PressureLawsAndTaggedPacketsPartV §2.3`. I checked this against the content repository's own citation parser on a copy of the tree that includes PartV's README. It reads every bare form as PartV's section, even when the id is given one of this roadmap's own numbers, so no edge is lost; this is form only.

## N02 — The Conventions declare u, v to be Booleans, but the letters also name a real, signals and cut words

In 1.1(d), u is a real ("all reals t, u"). The route of 3.9(b) uses u and v for the two signals of the split. In 3.13, u and v are cut words. Each use is clear in place; the Conventions' letter list would cover it with "u, v are Booleans in Layer 2".

## Questions for the author

- The Boundaries (line 542) and the PressureLawsAndTaggedPacketsPartX entry of the downstream consumers say that the still functions of a hue form a K-subalgebra, and that this is stated by PressureLawsAndTaggedPacketsPartX. That agrees with PartV's accepted design, which hands the claim to Part X. PartV's package README, at the head of its board pull request (45c8bf9), now also states it, as its 3.6(a)(v). Its outline route goes through the hue product law of this roadmap's 1.5(e), a roadmap later than PartV in the merge order. Which roadmap is to own the claim? If PartV keeps it, the sentence here would name PressureLawsAndTaggedPacketsPartV §3.6(a)(v). Part X has no README yet, so I could not see whether it still plans the claim.

## Verified sound

| statement | instances tried | values computed (README / check) | result | change |
| --- | --- | --- | --- | --- |
| 1.1 half-spaces, ceilings | point action; clash at c + d = 0; mixing at t = −1; forks (α;0,1), (α;0,2) | 1 under (n,0), (−n,0), 1 ≠ 0; not under ((G,v−w),−1); sites (t,ray 0) both; negatives (−t,ray 1) ≠ (−t,ray 2) | true, Checks true | none |
| 1.1 mixing route | b > c + td, a ∈ (c, b − td), d < s < (b−a+d)/(t+1) | interval nonempty ⇔ td < b − a; (t+1)s < b−a+s ⇒ ts < b − a; ⟨z,k⟩ < a + ts < b | true | none |
| 1.2 ports | ℤ ⊂ ℚ in point stage; product law at c + d = 0 | ℤ a port, ½·1 ∉ ℤ: not scalar, not ideal; under(n,0) = A | true | none |
| 1.3 rates, markers | marker witness rate 2, Mark(l,3), t = 1; coordinates k₂ ≤ −3 | 1·2 < 3 keeps x; −3 < −2 kills high(−l,−1)x; 2 + k₂ ≤ 0 holds; sum x | true | none |
| 1.3(c) locating a rate (headline) | zero slice; s_i x ≠ 0 in Ge(a) ∩ Le(b); point stage a = b = 0 | zero slice: S = ℝ breaks hypothesis 1; else r = inf S ∈ [a,b]; point stage r = 0; matches OAI `locate` | true | none |
| 1.4 boxes | l = (α;0,1) forks; box(l,a,b), b < c < a, slope c | meet = (α;0,1), (α;0,2); box(l,a,b)x = −x ≠ 0; wrong-order marker set {0} as (a−b)r > 0 | true | none |
| 1.5 forms, doubles | x·s_i(y); trivial hue; location bound | rate a + b both ways; joined a + b = r, b ≥ 0 ⇒ a ≤ r; filed "a ≥ 0" kept as "in particular" | true | none |
| 1.6 tracks | hue track; Ge(r) family; ε < 0 | j + k ≥ 1 gives a factor in χ; needs Ge(0) = A; empty window holds for all x | true | none |
| 2.7(a) knife (½,¼) | k = j = 0; (3,−2); a = tr | g₁ ≈ 1.031743; 0.492064 ≥ margin 0.4375; thr ≈ 0.079436 < 0.581406; a = tr gives −0.015872 | true | none |
| 2.7 grid step, lines | η = 0.01, 0.49; north/line/south | e^0.00125 ≈ 1.0012508 ≤ 1.0025; e^0.06125 ≈ 1.063165 ≤ 1.1225; six lines of ι, forks hold | true | none |
| 2.7(c) three regimes (headline) | x ∈ Gt(hi), Lt(lo), between; a = hi decided by slice | above(lo)x = above(hi)x = x → s_p(xy); both 0 → 0; middle scan; = OAI top/bottom/middle/cases_slice | true | none |
| 2.7 Cuts_d | quantifier order | "for all large N … at every point p" = OAI `∀ᶠ n, ∀ p` | true | none |
| 2.8(b) recipes (headline) | a ≥ hi; a ≤ lo; lo ≤ a ≤ hi; k ∉ board(n) | margins ηr·g_k + ¾ηr·g_j > 0 and ¾ηr·g_k + ηr·g_j > 0; a, b > 0 in middle; = OAI `Prep.cuts` | true | none |
| 2.8 Checks | n = 0; scalars 2, 3 | Range forces x = 0, Prep forces y = 0, Cuts(0,0,0); 16n² cuts; Cuts(2x,3y,6z) | true | none |
| 3.9 integer signals | value 2 in char 0, ≥ 5, 3, 2; bins a = 0, b = 2 | min abs 2 > 1; 2 = image of −1 (char 3), of 0 (char 2); f₀ + f₁ = x | true | none |
| 3.9(d) bins route | b − a − 1 cuts at 2g batched at g | b − a − 1 ≤ e^g; size 64g + 1 ≤ 65g; = OAI `Game.bin` hypotheses | true | none |
| 3.10 small selector, q = 32 | budgets, sizes | 2n ≤ e^160; e^96/8 ≈ 6.15·10⁴⁰ > 102400; 33 ≤ 64, 34 ≤ 63, 35, 36 ≤ 2878, 36 ≤ 31998; 25600002 ≤ 3.2·10⁷ | true | none |
| 3.11 widths, digits | wide ℚ, S = {0,…,3}, w = log 3; ½ in focus; empty Ω | 3·2^H ≤ 3e^D ⇔ D ≥ H log 2; Bound(focus,−log 2,½), no wide width; empty Ω every width | true | none |
| 3.12(a) fuel supply | quantifier order | C uniform over K for focus, C′ per K; = OAI `fuel_supply`; DigitSupply needs H = 10⁶ ≥ 1 | true | none |
| 3.12(c) selector move (headline) | width D + a + D + b + 10⁶g vs a + b + Cg | (10⁶+D)g ≥ 10⁶g + 2D iff g ≥ 2 (fails at g = 1); = OAI `Game.selector` | true | none |
| 3.13 cut words | two words of length 1; box at g + 1 | (g+3) + (g+3) = (g+3)·2; a + C(g+1) + 1 ≤ a + C(g+2); = OAI `Game.read` | true | none |
| Boundaries, still functions (question) | PartV package 3.6(a)(v) vs README | README: stated by Part X; PartV package: states K-subalgebra itself | texts disagree | question |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes, #7656 at 4300cfd | yes: half-spaces with v ≠ 0, c ≠ 0 are cells; intersections are cells | |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.3 | yes, board package | yes: actions, tandem/product/unit laws (b); (f)(i)–(iv) | 1.1(a), (d) cited from (f) |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes: Tot laws (d); ports, cap a port (e) | |
| 1.3 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes: slices decide c ≠ 0 (d); Ge, Le, rates, points, lies on, Mark (e) | |
| 1.4 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes: Slope, rooted (e); high split (d) | |
| 1.5 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes: slices, high cuts keep Tot (d) | |
| 1.6 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes: hues, trivial hue (e) | |
| 2.7 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes: slice decides a = c (d) | |
| 2.8 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes: high cuts commute with slices (d) | |
| 3.9 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes: integer signals (a); compact, split (b); batch rule (c) | |
| 3.10 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes: bind with c + 1 ≤ a, pair, batch (c); compact (b) | |
| 3.11 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes: signals, integer signals (a) | |
| 3.11 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes: modes, Digits, digitizes for number fields (b) | every-field form stated here, said to belong with §4.8(b) |
| 3.12 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes: Σ e^(−c_i) ≤ 1 rule (c) | |
| 3.12 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes: DigitSupply for H ≥ 1 (b) | |
| 3.13 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes: high cuts of compatible lines commute (d) | |
| 3.13 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes: pair and bind rules (c) | |

Downstream use: the selector move 3.12(c) (Summary headline; used by PartVII and PartIX), 9 clauses: live game over K → PressureLawsAndTaggedPacketsPartV §2.4(b); watches, stages on J → PressureLawsAndTaggedPacketsPartV §§2.3(d), 2.4(a); mode z → 3.11; Fuel(z, C) → 3.12; knife → 2.7; g ≥ 32, e^(−g) ≤ η → Mathlib `Real.exp`; Width → 3.11; Get → PressureLawsAndTaggedPacketsPartV §2.4(a); Cuts_d → 2.7 with points of PressureLawsAndTaggedPacketsPartV §2.3(e). Not statable at the pins (no stage or game carrier), as the docstring says.
Downstream use: reading a cut word 3.13(b) (PartVIII, PartIX), 6 clauses: words and act → 3.13 with high (PressureLawsAndTaggedPacketsPartV §2.3(d)) and box (1.4); Reads_w → 3.13; Fuel → 3.12; Width → 3.11; Get → PressureLawsAndTaggedPacketsPartV §2.4; g ≥ 32 → Mathlib.
Downstream use: the fuel supply 3.12(a) (PartX), 5 clauses: DigitSupply → PressureLawsAndTaggedPacketsPartV §4.8(b); K Galois and totally complex → Mathlib `IsGalois`, `NumberField.IsTotallyComplex`; Arch K → PressureLawsAndTaggedPackets Conventions; modes → 3.11; Fuel → 3.12.

- Source locators: OAI26lib: all 384 declaration names of the 13 Locators paragraphs found in 18 cached files at 25d68c0. The statements of Knife, Recipe, SmallSelector, Selector, Zoom, Width, Scatter, CutWord, Rates (`locate`), Form (`input`) and Test/Frozen (`Stage.Hue.closed`) were read and match. OAI26RHE: 14 locators (Definitions 3.114–3.116, 3.120, 3.123; Lemmas 3.118, 3.121, 3.122; six named paragraphs) are on printed pp. 244–252, and the markers equal the printed pages.
- Library: 22 Mathlib names `#check`ed at the pin, among them `Real.one_sub_le_exp_neg`, `Real.exp_one_gt_two`, `Int.card_Ico`, `Filter.eventually_all` and `NumberField.RingOfIntegers` (any field). Pinned Tau Ceti has no stage, scene action, game or mode; its only `Stage` is the unrelated CW-tower one (Topology/CWComplex/Classical/Tower/Model.lean).
- Cross-roadmap citations resolved: PressureLawsAndTaggedPackets §§1.1, 2.10, 5.1 and Conventions at #7656 (4300cfd). PartV §§2.3(a)–(f), 2.4(a)–(c), 3.6(a), 4.8(b) and Conventions in its board package (board pull request 44112, head 45c8bf9) and accepted design. DispersiveHarmonicAnalysis §2.2 on main. The PartVII, VIII and X consumer lines were checked against their filed texts.
- Dependency check: `depcheck: 102 roadmaps, 470 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 5006ff29e224`, PressureLawsAndTaggedPackets read at #7656 (4300cfd). Neither sees the PartV edges while PartV is absent from the tree. A parser probe on a copy with PartV's README resolves every PartV citation (§§2.3, 2.4, 4.8); PartV precedes this roadmap in the merge order (lines 567, 568).
- Elaboration: `lake env lean` on `Suggested.lean` gives no output; it declares nothing, so there is nothing to `#check`. Worktree unchanged.
- Filed text: 13 sections compared; departures: none. 1.1(a) and the first sentence of 1.1(d) are carried as citations of PressureLawsAndTaggedPacketsPartV §2.3(f). Beyond the filed text: any axis set J and spindle ι (seven-axis clauses 1.5(f), 2.7(e), 2.8(d), 3.10(b), 3.12(d)), 3.12(b′) and 3.13(b′) for g ≥ 1, the bound a ≤ r of 1.5(c), modes for every field, the Checks and the point stage. All are true.

Overlap check: read PressureLawsAndTaggedPacketsPartIX (#8339), PressureLawsAndTaggedPacketsPartIII (#8415), PressureLawsAndTaggedPacketsPartII (#8410), ArithmeticTensorProductFormulaPartX (#8408) and PressureLawsAndTaggedPacketsPartXI (#8338); the lists on main and by results are empty. Nothing is shared: PartIX cites this roadmap's 1.3(d), 1.6, 2.7, 3.11, 3.12(c) and 3.13(b) as their owner, and PartV defines no forks, turns, boxes or knives.

Source independence: 20 passages compared with 2 sources: 14 OAI26RHE locators, plus 6 OAI26lib docstrings and statements (Knife `select`, Recipe `Range` and `Prep`, Zoom `Digits`, `Width`, `Fuel`) and the module docstring. None is shared beyond formulas and runs of at most six words the mathematics forces. Largest share: OAI26lib, 384 declaration names in 13 of 13 Locators paragraphs (OAI26RHE in 11). Against OAI26RHE 3.6.3–3.6.5 the contents are independent. Against OAI26lib Sharp/Gate, the 13 sections match its modules one to one in import order. The filed text fixes that sectioning, and the Needs lines force the order except for the places of 1.6, 3.9 and 3.11 (see the human reviewers).

Research link: the roadmap states the stage calculus and the binary selector of OpenAI's 2026 preprint on the Riemann hypothesis for elliptic curves over ℚ (OAI26RHE 3.6.3–3.6.5, Definition 3.123), as its Lean library has them. Through PressureLawsAndTaggedPacketsPartV's gate step they feed the packet estimates behind that preprint's zero theorem. This rests on the README and on both texts as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for openai/math. Its RankCircuits Sharp/Gate files carry all four headlines (`locate`, Knife regimes, `Prep.cuts`, `Game.selector`; seven-axis clauses kept) and every central notion. Field: mathematics (number theory). No cited author matches the pull request's author.

## Not verifiable

- PressureLawsAndTaggedPacketsPartVII, PartVIII and PartX have no README (only board filed texts), so the consumer lines were checked against filed texts.
- PartV's text is not final (its red team asked for changes at 45c8bf9); the citations hold for that head and for its accepted design.

## Source issues

- none

## For the human reviewers

- Licence: the 13 sections match OAI26lib's Sharp/Gate modules one to one in import order, keeping the library's names; the filed text (board issue 40971) fixes this sectioning. Apache-2.0; the Lean files carry no copyright line.
- Merge order: the main supplier PressureLawsAndTaggedPacketsPartV exists only as a board package (board pull request 44112; its red team asked for changes). This pull request cannot merge before PartV reaches main.

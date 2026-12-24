# Review of PressureLawsAndTaggedPacketsPartVI (pull request #8419 at 513bead)
**Verdict:** accepted

**Summary.** Accepted with no findings. The head is the one the previous review read, and a second full pass recomputed every statement, route and Check of the thirteen sections, read the cited library declarations and the manuscript at each locator, and resolved every supplier citation; all hold. There are three small corrections, all to the pull request's description (the two of the previous review, which the unchanged description still needs, and one new), two format notes and one question for the author. The human reviewers have a licence fact and a merge dependency on PressureLawsAndTaggedPacketsPartV to note.

## C01 — The description's dependency paragraph calls every roadmap the README names, other than those on main or in the listed pull requests, a consumer, but the main supplier is neither

A maintainer who follows the merge-order block would merge this pull request after #7831, #7620 and #7656, and every Needs line would then cite a roadmap main does not have. The description says "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite". PressureLawsAndTaggedPacketsPartV is not on main and is not an open pull request, yet all thirteen Needs lines and the three Dependencies paragraphs cite it (its 2.3, 2.4 and 4.8; for example lines 76, 367 and 428), and the supplier contracts give it six entries. The paragraph also promises the cited roadmaps "and what they in turn need" and names none.

A sentence that would be right, in the prose since the merge-order block is generated: "PressureLawsAndTaggedPacketsPartV, which the README cites for stages, games and digits (its 2.3, 2.4 and 4.8), is not yet a pull request; this pull request merges after it reaches main."

## C02 — The description does not say that `Suggested.lean` declares nothing

"the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" is true only vacuously: the file has a module docstring and an empty namespace. Its docstring gives the reason correctly (no stage, scene action, game or mode exists at the pins, so none of 1.3(c), 2.7(c), 2.8(b), 3.12(c) can be written). A sentence that would be right: "`Suggested.lean` declares nothing: none of the four headline theorems is statable at the pins, as its docstring explains."

## C03 — The description states the three end results without the condition the README attaches to them

The summary block opens with "a family whose packet estimates yield three results", and the prose after it lists them (zeros on Re s = 1, rank equal to the order at s = 1, finiteness of Tate–Shafarevich groups) as plain facts. A reader of the description alone takes three open problems as settled. The README's Summary (line 3) says instead that the formal assemblies of a machine-written collection "reach" them "from named inputs", and TateShafarevichFiniteness on main states its result as a reduction to a period bound that enters as a predicate. The block and the paragraph would be right with the README's qualification, for example "three results that the collection's formal assemblies reach from named inputs".

## N01 — Needs lines and Dependencies paragraphs cite `PressureLawsAndTaggedPacketsPartV 2.3` (and 2.4, 4.8) without the section sign

Lines 76, 103, 140, 171, 209, 231, 251, 287, 325, 343, 367, 398, 428, 459, 486 and 504. House style is `PressureLawsAndTaggedPacketsPartV §2.3`. Each item names the roadmap and carries one id, so no supplier edge is lost in this form; it is form only, and the signs can go in when PressureLawsAndTaggedPacketsPartV is a roadmap of the repository and the signed citations can be resolved.

## N02 — The Conventions declare u, v to be Booleans, but the letters also name a real, signals and cut words

In 1.1(d) u is a real ("all reals t, u"), the route of 3.9(b) calls the two signals of the split u and v, and in 3.13 u and v are cut words. Each use is clear in place; "u, v are Booleans in Layer 2 and in the scatters" in the letter list would cover it.

## Questions for the author

- The Boundaries (line 542) and the PressureLawsAndTaggedPacketsPartX entry of the downstream consumers say that the K-subalgebra of still functions of a hue "is stated by PressureLawsAndTaggedPacketsPartX". The text of PressureLawsAndTaggedPacketsPartV now under review on the board states that claim itself, as its 3.6(a)(v), and leaves only its proof to Part X. Which roadmap states it? If Part V keeps the clause, the sentence here would read "stated in PressureLawsAndTaggedPacketsPartV §3.6(a)(v) and proved in PressureLawsAndTaggedPacketsPartX". I could not settle it: Part V's text is not final and Part X has no README.

## Verified sound

| statement | instances tried | values computed (README / check) | result | change |
| --- | --- | --- | --- | --- |
| 1.1 below, ceilings, mixing | point action; c + d = 0; t = −1; b > c + td | 1 under (n,0), (−n,0), 1 ≠ 0; (t+1)s < b−a+s ⇒ ts < b−a; not under ((G,v−w),−1) | true | none |
| 1.1(e) tilting at a rate | d ≥ c; d < c | (d,1) = (c,1) + (d−c)(1,0): b + (d−c)t; d < c: b + (c−d)(−t), equal | true | none |
| 1.2 sums and ports | ℤ ⊂ ℚ in point stage; c + d = 0 | ℤ a port, ½ ∉ ℤ, not scalar; under(n,0) = A so product law trivial | true | none |
| 1.3 rates, markers | rate 2 in Mark(l,3), t = ±1 | 1·2 < 3 keeps x; −3 < −2 kills high(−l,−1)x; sum x, as the split requires | true | none |
| 1.3(c) locating a rate (headline) | zero slice; nonzero s_i x in Ge(a) ∩ Le(b); point stage | zero slice: S = ℝ, hypothesis 1 fails; else r = inf S ∈ [a,b]; library `locate`, `bounded_slice` same hypotheses | true | none |
| 1.4 forks, boxes | l = (α;0,1); b < c < a, slope c | meet = (α;0,1), (α;0,2); box(l,a,b)x = 0 − x = −x; wrong-order markers clash as (a−b)r > 0 | true | none |
| 1.5 forms, joins, doubles | x·s_i(y); location bounds 0 and r; trivial hue | rate a + b both ways; a + b = r, b ≥ 0 ⇒ a ≤ r; filed a ≥ 0 kept beside it | true | none |
| 1.6 hues and tracks | hue track; T = Ge(r); ε < 0 | j + k ≥ 1 gives a factor in χ; needs Ge(0) = A; empty window holds for all x | true | none |
| 2.7(a) grid, thresholds | knife (½,¼), (k,j) = (0,0), (3,−2); a = tr | e^(1/32) = 1.031743; 0.492064 ≥ 0.4375; 0.079436 < 0.581406; a = tr: −0.015872 | true | none |
| 2.7 lines on the spindle | all u, v | six lines of ι each once; north forks line, south forks −line in all four cases | true | none |
| 2.7(c) three regimes (headline) | x ∈ Gt(hi), Lt(lo), between; slice at a = lo, hi | both above-cuts x → s_p(xy); both 0 → 0; middle scan; library `top`, `bottom`, `middle`, `cases_slice` | true | none |
| 2.7(d) unit | y = 1; x = 1 | s_j 1 ≠ 0 ⇒ b = 0, a = r > hi(r); select(1,1) = s_p(1) = 0 both ways | true | none |
| 2.8(b) recipes (headline) | a ≥ hi; a ≤ lo; between; n = 0 | margins ηr·g_k + ¾ηr·g_m > 0 and ¾ηr·g_k + ηr·g_m > 0; b ≥ r − hi(r) > 0; n = 0: Cuts(0,0,0) | true | none |
| 2.8(c) bilinearity | a = 2, b = 3 | Cuts(2x, 3y, 6z); library `Cuts.sum` with `Filter.eventually_all` | true | none |
| 3.9 integer signals | value 2 in char 0, 3, 2; bins a = 0, b = 2 | 2 > e^0 in char 0; image of −1, 0 in char 3, 2; f_0 + f_1 = x; 64g + 1 ≤ 65g | true | none |
| 3.10 small selector | q = 32; nesting of binds | e^96/8 ≈ 6.15·10⁴⁰ > 102400; 33 ≤ 64, 34 ≤ 63, 35, 36 ≤ 2878, 36 ≤ 31998; 25600002 ≤ 3.2·10⁷ | true | none |
| 3.11 widths, digits | S = {0,…,3}, w = log 3; ½ in focus; char p | 3·2^H ≤ 3e^D ⇔ D ≥ H log 2; ½ ∉ O_K; no active σ: 2 has width 0 | true | none |
| 3.12(a) fuel supply | quantifier order | C uniform in K for focus, C′ per K; library `fuel_supply` same order | true | none |
| 3.12(c) selector move (headline) | g = 1, 2; C = 10⁶ + D | needs (10⁶+D)g ≥ 10⁶g + 2D: fails g = 1, holds g ≥ 2; library `Game.selector` same statement | true | none |
| 3.13 cut words | lengths 1, 1 + 1; box at g + 1 | (g+3) + (g+3) = (g+3)·2; a + C(g+1) + 1 ≤ a + C(g+2) as C ≥ 1; library `Game.read` | true | none |
| Boundaries, still functions (question) | Part V 3.6(a)(v) against line 542 | README: stated by Part X; Part V's text under review: states it, proof to Part X | texts differ | question |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes, open pull request #7656 | yes: cut of M_F by (x, c), c ≠ 0, is a cell; intersections are cells | |
| 1.1 | PressureLawsAndTaggedPacketsPartV 2.3 | yes, its text on the board | yes: actions and laws (b); facts (f)(i)–(iv) | (a), (d) first sentence cited from (f) |
| 1.2 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: Tot laws (d); ports, cap a port (e) | |
| 1.3 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: slices decide c ≠ 0 (d); Ge, Le, rates, points, Mark (e) | |
| 1.4 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: Slope, rooted (e); split of high cuts (d) | |
| 1.5 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: slices and high cuts keep Tot (d) | |
| 1.6 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: hues, trivial hue (e) | |
| 2.7 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: a slice decides a = c (d) | |
| 2.8 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: high cuts commute with slices (d) | |
| 3.9 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: integer signals (a); compact, split (b); batch rule (c) | |
| 3.10 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: bind with c + 1 ≤ a, pair, batch (c); compact move (b) | |
| 3.11 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: signals, integer signals (a) | |
| 3.11 | PressureLawsAndTaggedPacketsPartV 4.8 | yes | yes: modes, Digits, digitizes for number fields (b) | every-field form stated here |
| 3.12 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: Σ e^(−c_i) ≤ 1 rule (c) | |
| 3.12 | PressureLawsAndTaggedPacketsPartV 4.8 | yes | yes: DigitSupply for H ≥ 1 (b) | |
| 3.13 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: high cuts of compatible lines commute (d) | |
| 3.13 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: pair and bind rules (c) | |

Downstream use: the selector move 3.12(c) (Summary headline; PressureLawsAndTaggedPacketsPartIX 1.1 runs three of them), 9 clauses: live game → PressureLawsAndTaggedPacketsPartV §2.4(b); watches and stages on J → PressureLawsAndTaggedPacketsPartV §§2.3(d), 2.4(a); mode → 3.11; Fuel → 3.12; knife → 2.7; g ≥ 32, e^(−g) ≤ η → Mathlib `Real.exp`; Width → 3.11; Get → PressureLawsAndTaggedPacketsPartV §2.4(a); Cuts_d → 2.7. Not statable at the pins (no carrier for stages or games), so no probe statement could be written.
Downstream use: reading a cut word 3.13(b) (PressureLawsAndTaggedPacketsPartIX 1.1(c), which computes a + 234C at g = 32, length 6, from it), 6 clauses: words and act → 3.13 with high (PressureLawsAndTaggedPacketsPartV §2.3(d)) and box (1.4); Reads_w → 3.13; Fuel → 3.12; Width → 3.11; Get → PressureLawsAndTaggedPacketsPartV §2.4; g ≥ 32 → Mathlib.
Downstream use: the fuel supply 3.12(a) (proof of the gate step), 5 clauses: DigitSupply → PressureLawsAndTaggedPacketsPartV §4.8(b); Galois, totally complex → Mathlib `IsGalois`, `NumberField.IsTotallyComplex`; Arch K → PressureLawsAndTaggedPackets Conventions; modes → 3.11; Fuel → 3.12.

- Source locators: OAI26lib, every declaration name of the 13 Locators paragraphs found in its file at 25d68c0 (0 missing); statements read and matched for `locate`, `bounded_slice`, the marker laws, Boxes, Form (`input`, `Join`, `Double`), Track, Knife (whole file), Recipe, Scatter (`take_int`, `scatter`, `bin`), `Knife.small`, Zoom (whole file), Selector, CutWord (`read`), `Stage.Hue.closed`. OAI26RHE: 14 locators read on printed pp. 244–252 (OAI26RHE lines 12482–12898); each says what the README attributes to it.
- Library: 23 Mathlib names checked at the pin by elaboration, among them `Real.add_one_le_exp`, `Real.exp_one_gt_two`, `Int.card_Ico`, `Filter.eventually_all`, `NumberField.RingOfIntegers` (any field). The pinned Tau Ceti and Mathlib have no scene, tripod, stage of this kind or knife.
- Cross-roadmap citations resolved: PressureLawsAndTaggedPackets §§1.1, 2.10, 5.1 and Conventions at #7656 (4300cfd); PressureLawsAndTaggedPacketsPartV 2.3(a)–(f), 2.4(a)–(c), 3.6(a), 4.8(b) and Conventions in its text on the board (head 45c8bf9); DispersiveHarmonicAnalysis §2.2 and TateShafarevichFiniteness on main; PressureLawsAndTaggedPacketsPartIX (#8339) cites 1.3, 1.6, 2.7, 3.11, 3.12, 3.13 here as their owner.
- Dependency check: `depcheck: 107 roadmaps, 490 edges, 0 problem(s)`; PressureLawsAndTaggedPacketsPartV stands directly before this roadmap in the merge order. Section check: `sections: 0 finding(s) against 5006ff29e224`, with PressureLawsAndTaggedPackets read at #7656 (4300cfd). Every automatic check passed.
- Elaboration: `lake env lean` on `Suggested.lean` prints nothing; the file declares nothing, so there is no signature to compare and no one-tactic probe to run. No change outside the folder; `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Previous review: no finding to repair; its C01, C02, N01, N02 stand unrepaired (same head, same description) and are repeated above; its question is repeated.
- Filed text: 13 sections compared; departures: none. §1(a) and the first sentence of §1(d) are carried as citations of PressureLawsAndTaggedPacketsPartV §2.3(f); the filed consumer remark of §5 follows the still functions as the board placed them (see the question). Beyond the filed text, all checked true: any axis set J and spindle ι (with the seven-axis clauses 1.5(f), 2.7(e), 2.8(d), 3.10(b), 3.12(d)), 3.12(b′) and 3.13(b′), the bound a ≤ r of 1.5(c), the Checks and the point stage.

Overlap check: read PressureLawsAndTaggedPacketsPartIX (#8339), PressureLawsAndTaggedPacketsPartIII (#8415), PressureLawsAndTaggedPacketsPartII (#8410), PressureLawsAndTaggedPacketsPartIV (#8422) and ArithmeticTensorProductFormulaPartX (#8408); the lists on main and by results are empty; nothing shared. Part IX cites this roadmap as owner of the selector, widths, fuel and cut words; tripods are ArithmeticTensorProductFormulaPartX §4.3, reached through Part V; Parts II–IV state no stage, selector or cut word.

Source independence: 20 passages compared with 2 sources (14 OAI26RHE locators; 6 OAI26lib docstrings: `select`, `Range`, `Prep`, `Digits`, `Rooted`, `scatter`), none shared beyond formulas and runs of at most five words; largest share OAI26lib, in 13 of 13 Locators paragraphs (OAI26RHE in 11); contents compared with OAI26RHE 3.6.3–3.6.5: independent; with OAI26lib Sharp/Gate: the 13 sections match its modules in import order, as the filed text fixes (see the human reviewers).

Research link: the roadmap states the stage calculus and the binary selector of OpenAI's 2026 preprint on the Riemann hypothesis for elliptic curves over ℚ (OAI26RHE 3.6.3–3.6.5, Definition 3.123) as its Lean library has them; through the gate step of PressureLawsAndTaggedPacketsPartV they feed that preprint's packet estimates. Rests on the README and both texts as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests: openai/math RankCircuits Sharp/Gate carries all four headlines (`locate`, Knife regimes, `Prep.cuts`, `Game.selector`), read there; the general axis set keeps the library's seven-axis clauses. Field: mathematics (number theory). No cited author matches the pull request's author.

## Not verifiable

- PressureLawsAndTaggedPacketsPartVII, PartVIII and PartX have no README, so the three consumer entries that name them were not checked against a text.
- PressureLawsAndTaggedPacketsPartV's text is not final (its last red-team pass asked for changes); the citations hold for the text as it stands on the board.

## Source issues

- none

## For the human reviewers

- Licence: the 13 sections match the modules of OAI26lib's Sharp/Gate folder one to one in import order and keep the library's names; the filed text (board issue 40971) fixes this sectioning. The repository is Apache-2.0; its Lean files carry no copyright line.
- Merge order: the main supplier PressureLawsAndTaggedPacketsPartV is not on main and has no pull request in the roadmap repository yet. This pull request cannot merge before it reaches main.

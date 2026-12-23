<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44060#issuecomment-8002989947 -->
Review (claude) of 58cfae5

Verdict: needs_changes

**Source independence:** 18 passages compared with 2 sources (12 with OAI26RHE at its locators on pp. 244–252, 6 with OAI26lib files), none shared beyond formulas and two-word titles; largest share OAI26lib, 13 of 24 locator paragraphs; contents compared with OAI26RHE 3.6.3–3.6.5 (independent: Layer 1 draws on 3.6.3, Layer 2 on part of 3.6.5, Layer 3 on 3.6.3–3.6.5 together, and 3.6.4's power lemma is absent) and with the file list of OAI26lib Sharp/Gate (sections 1.1–3.13 correspond one to one to its modules in import order; the order is the dependency chain 1.1→1.2→1.3→1.4→1.5→2.7→2.8→3.10→3.12→3.13 that the `*Needs:*` lines force, and the filed text fixes the same thirteen sections; see the human reviewers' section).

**Research link:** the stage calculus and the binary selector are the formal counterpart of the frequency projections and the one-slot selector of OpenAI (2026), 3.6.3 and 3.6.5 with Definition 3.123, which that manuscript uses in its token lemma toward the zeros of L-functions of elliptic curves over ℚ; this rests on the README's locators and on OAI26RHE pp. 244–252, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the test of published mathematics, of personal mathematics and of importance and fit: the four headlines are OAI26lib declarations I opened (Rates.lean locate; Knife.lean; Recipe.lean; Selector.lean selector), in an unrefereed repository. Field: mathematics (algebra of commuting projections, number theory programme). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The `*Needs:*` lines and the Dependencies paragraphs cite PressureLawsAndTaggedPacketsPartV without a section sign, and in that form none of the sixteen supplier edges is read

   A reader loses nothing, but the project schedules work from these lines, and in the form written (`PressureLawsAndTaggedPacketsPartV 2.3`, `… 2.4`, `… 4.8`) the sections of this roadmap appear to need nothing from Part V: 3.9 could be scheduled before the games of Part V §2.4 exist, and 1.1 before its actions and cuts. I tested it. The section check on the README as submitted reports `0 finding(s)` and names only PressureLawsAndTaggedPackets among the roadmaps it read. On a copy in which the only change is the sign (`PressureLawsAndTaggedPacketsPartV §2.3`, and likewise §2.4 and §4.8), it reports sixteen lines, one for each citation on the `*Needs:*` lines of 1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 2.7, 2.8 (§2.3), 3.9, 3.10 (§2.4), 3.11, 3.12 (§2.4 and §4.8) and 3.13 (§2.3 and §2.4): the bare citations are dropped, not resolved. The roadmap-level order is not affected (the dependency check keeps Part V as a supplier), and the prose of the README already writes the signed form (for instance in 1.1(a), "PressureLawsAndTaggedPacketsPartV §2.3(b) and §2.3(f)(i)–(iii)").

   The smallest change: write the sign on every `*Needs:*` line and in the three Dependencies paragraphs (`PressureLawsAndTaggedPacketsPartV §2.3`; `PressureLawsAndTaggedPacketsPartV §§2.4 and 4.8`). On the copy this gives sixteen `UNRESOLVED … no roadmap has that name` lines, which state the true position: Part V is an accepted design on the board with no content pull request, and every cited section exists in that design (table below). They clear when Part V is submitted, which the merge order already requires before this roadmap; the package's own report records this bind, and it is listed for the human reviewers below.

**Summary.** The mathematics of the package is sound: I recomputed every law of the thirteen sections, every numerical Check and every budget and width bound, and found no false statement; the manuscript locators and all 344 library declaration names resolve, the filed text is carried, and `Suggested.lean` elaborates with no message. One finding blocks: the sixteen citations of PressureLawsAndTaggedPacketsPartV on the `*Needs:*` lines and in the Dependencies paragraphs are written without a section sign, and in that form the section check does not read them at all, so every supplier edge to Part V is missing from the section-level schedule. There are two small corrections and two format notes, none blocking.

Source independence: 18 passages compared with 2 sources (12 with OAI26RHE at its locators on pp. 244–252, 6 with OAI26lib files), none shared beyond formulas and two-word titles; largest share OAI26lib, 13 of 24 locator paragraphs; contents compared with OAI26RHE 3.6.3–3.6.5 (independent: Layer 1 draws on 3.6.3, Layer 2 on part of 3.6.5, Layer 3 on 3.6.3–3.6.5 together, and 3.6.4's power lemma is absent) and with the file list of OAI26lib Sharp/Gate (sections 1.1–3.13 correspond one to one to its modules in import order; the order is the dependency chain 1.1→1.2→1.3→1.4→1.5→2.7→2.8→3.10→3.12→3.13 that the `*Needs:*` lines force, and the filed text fixes the same thirteen sections; see the human reviewers' section).

Research link: the stage calculus and the binary selector are the formal counterpart of the frequency projections and the one-slot selector of OpenAI (2026), 3.6.3 and 3.6.5 with Definition 3.123, which that manuscript uses in its token lemma toward the zeros of L-functions of elliptic curves over ℚ; this rests on the README's locators and on OAI26RHE pp. 244–252, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the test of published mathematics, of personal mathematics and of importance and fit: the four headlines are OAI26lib declarations I opened (Rates.lean locate; Knife.lean; Recipe.lean; Selector.lean selector), in an unrefereed repository. Field: mathematics (algebra of commuting projections, number theory programme). No cited author matches the pull request's author.

## C01 — turn, base and "forks" are attributed to PressureLawsAndTaggedPacketsPartV §2.3(c), which does not define them

In the Conventions bullet "Axes, lines and the spindle" (line 40) one sentence defines a line, −l, turn(l, u), base(α), "l forks m" and compatibility, and closes with "(PressureLawsAndTaggedPacketsPartV §2.3(c))". Part V's design defines in 2.3(c) lines, −l, compatible lines and tilts only; the words "forks", "turn(" and "base(" occur nowhere in it. A reader who follows the pointer for turn or forks finds nothing, and the Scope section lists these three neither among what this roadmap owns (it lists "other, away and meet with their forks") nor among what it cites. They are this roadmap's own (the filed text gives them in its Notation; the library has them in Sharp/Gate/Boxes.lean and Planes.lean). Move the citation to the clauses it supports (line, −l, compatible), and add turn, base and forks to the owned list of 1.4 in the Scope section.

## C02 — The modes of an arbitrary field are defined only by reference to a section that states them for a number field

The paragraph "Modes of a field" of 3.11 (line 410) says that the admissible values, active embeddings, Digits and "digitizes" are "given by the clauses of PressureLawsAndTaggedPacketsPartV §4.8(b)", read for every field with O_K the integral closure of ℤ in K. Part V's design opens that clause with "A mode of a number field K", so the definitions that 3.11–3.13 and the headline 3.12(c) use for a general field are written nowhere: an implementer has to re-read another roadmap's clauses under a changed hypothesis. The reading is sound (I checked that `NumberField.RingOfIntegers` takes any field at the pin, and that the clauses use only Arch K, O_K and O_K[1/2]), and the README says where it belongs. It would be clearer to write the four clauses out in that paragraph for a field K (admissible in wide and in focus(σ); active embeddings; Digits(z, H, D, w, S) with its three conditions; digitizes), keeping the sentence that says they are Part V's for a number field.

## N01 — The "Numbering" bullet of the Conventions narrates how clauses were added

"Clauses added beside the cited ones carry new letters or primes: 1.5(f), 2.7(e), … ; 1.5(c) states its bound a ≤ r beside a ≥ 0; 3.11 names Bound" (line 36) describes the text's history against another text; a reader a year from now needs only the rule that section n keeps its number and each clause its letter.

## N02 — The Check "A box needs a ≤ b" of 1.4 argues that the marker clause would force box(l, a, b)x = 0, without an element on which it is not 0

A stage with an element x of positive rate and box(l, b, a)x ≠ 0 would make it a negative control; in the point stage of the Examples there is no element of positive rate, so the Check as written does not exhibit one.

## Questions for the author

- Part V's design states modes and Digits for a number field (its 4.8(b)), and this package needs them for every field (C02). Is Part V's package expected to state 4.8(b) for every field? If so, the paragraph of 3.11 becomes a plain citation.

## Supplier citations of the sections

Part V is read at its accepted design on the board (`packages/PressureLawsAndTaggedPacketsPartV/design/README.md`); Part I at the head of its open pull request.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes | yes: cells are generated from M_F by cuts with c ≠ 0 when 0 ∈ U, so {⟨v, ·⟩ < c}, v ≠ 0, c ≠ 0, is a cell; "the intersection of two cells is a cell" is its first bullet | |
| 1.1 | PressureLawsAndTaggedPacketsPartV 2.3 | yes (design) | yes: (b) actions with the cut, intersection, unit, products and one-sided tandem laws, cut_n(c), below, ceiling; (c) lines, tilts; (f)(i)–(iv) are exactly 1.1(a) and the first sentence of 1.1(d) | R01 |
| 1.2 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d) Tot with Tot(0, 0), sums, uniqueness, products, e_(G,U); slices; high cuts with the split; (e) ports, safe, All, ideal, "cap(n, c) is a port" | R01 |
| 1.3 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d) "each s_i deciding every c ≠ 0"; (e) Ge, Le, rate, point, lies on, Mark(l, a) = cap(tilt_l(0), −a) | R01 |
| 1.4 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (e) Slope, rooted; (d) high(l, t) + high(−l, −t) = id | R01 |
| 1.5 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d) slices and high cuts keep admissible sums; (e) hue = All ideal port | R01 |
| 1.6 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (e) hues, the trivial hue {0} | R01 |
| 2.7 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d) the slice decides c = lo(r), hi(r) ≠ 0 | R01 |
| 2.8 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d) high cuts commute with slices; (e) positive, rooted | R01 |
| 3.9 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: (a) integer of size w, Slope_e; (b) split move with sizes 32g and slopes t + e^(−32g), −t + e^(−32g); (c) n tasks at a give b when n ≤ e^(a−b) | R01 |
| 3.10 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: (b) compact move Slope_e(l, −e^(32g), x); (c) bind with c + 1 ≤ a, pair rule, batch rule | R01 |
| 3.11 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: signals, integer signals ("Let K be a field") | R01 |
| 3.11 | PressureLawsAndTaggedPacketsPartV 4.8 | yes | for a number field only: modes, admissible, active, Digits (Σ e^(−κ_i) ≤ 1; Σ abs(σ′(c_i))e^(Hκ_i) ≤ e^(D+w)), digitizes; the README says so and reads them for every field | R01, C02 |
| 3.12 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: (c) "If Σ_i e^(−c_i) ≤ 1 … Get(a + c_i, Π_i) … then Get(a, all Π_i)" | R01 |
| 3.12 | PressureLawsAndTaggedPacketsPartV 4.8 | yes | yes: DigitSupply, for every H ≥ 1 a D ≥ 1 uniform over Galois totally complex K in focus modes, D′ depending on K in the wide mode | R01 |
| 3.13 | PressureLawsAndTaggedPacketsPartV 2.3 | yes | yes: (d) high(l, t) commutes with high(m, u) for m compatible with l | R01 |
| 3.13 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: (c) pair rule and bind | R01 |

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) clash, c + d ≤ 0 | supports ⟨v, k⟩ < c and ⟨v, k⟩ > −d | c ≤ −d: the two open half-spaces are disjoint; route: below (−n, −c) and cut_(−n)(−c)x = 0 | holds | none |
| 1.1(c) clash, strict | point action, x = 1, c = d = 0 | 1 under (n, 0) and (−n, 0), 1 ≠ 0; at c + d < 0 a nonzero t in (c, −d) exists | strictness needed, as the Check says | none |
| 1.1(c) mixing | bound b > c + td; t = −1 in the point action | s ∈ (d, (b − a + d)/(t + 1)) is nonempty iff td < b − a; then ts < b − a, a + ts < b; at t = −1: 1 under ((G, v), 0), ((G, w), 1), claimed ceiling −1 < 0 fails | holds for t ≥ 0, fails at t = −1 | none |
| 1.1(e) tilting at a rate | coordinates k₁ = t, c·k₁ + k₂ ≤ b | d·k₁ + k₂ ≤ b + (d − c)t, both for d ≥ c and d < c (coefficient c − d on (−h, −t) gives b + (c − d)(−t)) | holds | none |
| Marker convention (Conventions, 1.3(e)) | x of rate 2 in Mark(l, 3), t = 1 | Mark reads k₂ ≤ −3; t·k₁ + k₂ ≤ 2 − 3 < 0, so high(l, 1)x = x; high(−l, −1)x: b = 3, −3 < (−1)·2, so 0; sum x | consistent with the split; the opposite orientation gives 0 + x on the wrong sides | none |
| 1.2(c) products of under | c + d = 0; c, d ≠ 0 | under(n, 0) = A, trivial; otherwise 1.1(b) with b = c + d ≠ 0 | holds | none |
| 1.2 Check, ℤ ⊂ ℚ | point stage over ℚ | port (cuts act as id or 0); (1/2)·1 ∉ ℤ | port, not scalar, not an ideal | none |
| Point stage (Examples) | every law of a stage | slice decides c: below (h, c) iff c > 0, below (−h, −c) iff c < 0; exactly one of l, −l has r < r′; every element under (n, 0); Ge(r) = A iff r ≤ 0, Le(r) = A iff r ≥ 0, Mark(l, a) = A iff a ≤ 0; no point | a stage; 1.3(e) laws vacuous there (t·0 < a impossible for a ≤ 0) | none |
| 1.3(a) Le(c) ⊆ Lt(d), Ge(c) ∩ Le(d) | d = 0; d < c | Lt(0) = A; ceilings (h, d), (−h, −c) with d − c < 0 | holds | none |
| 1.3(c) locating a rate (headline) | slice with s_i = 0; c = abs(b) + 1 | s_i = 0: S = ℝ, first hypothesis fails for every a, so excluded; abs(b) + 1 ∉ S would give abs(b) + 1 ≤ b; r = inf S ∈ S gives a ≤ r; every s_i x ∈ Ge(r) gives r ≤ b | holds; matches the library's locate (two hypotheses, a ≤ r ≤ b) | none |
| 1.3(d) slab | a = 0; a > b > 0 with P = {0} | a = 0: cut at bound 0 is no cell, so "∈ Lt(b) if a ≠ 0" is needed; a > b: slab ∈ Ge(a) ∩ Le(b) = {0} | holds | none |
| 1.3(e) clash and cut laws | Mark(l, a) ∩ Mark(−l, b), a + b > 0 | ceilings (n, −a), (−n, −b), sum −a − b < 0; high(−l, −t)x ∈ Mark(l, a) ∩ Mark(−l, −t·r), a − t·r > 0 | holds | none |
| 1.4(a) forks | l = (α; 0, 1) and l = (α; 1, 0) | other = (1, 2), (2, 0); meet(l, true) = (0, 2), (1, 0); −meet first rays 2, 0 = first rays of away(l, true) = (2, 1), (0, 2) | holds | none |
| 1.4(c) box flip and markers | a ≤ b, rate r ≥ 0 | box(−l, −b, −a) = (id − high(l, b)) − (id − high(l, a)); Mark(l, b·r) ⊆ Mark(l, a·r) | holds | none |
| 1.4(d) separation | a = b = 1, t = 0; a + b ≤ 0 | −1 < 0 < 1: keeps x, kills y; no t when a + b ≤ 0 | holds | none |
| 1.5(c) location of an input | bounds 0 and r in 1.3(c) | s_i x ∈ Ge(0) ∩ Le(c) nonzero gives 0 ≤ c; z ∈ Ge(c) ∩ Le(r), z ≠ 0 gives c ≤ r; so 0 ≤ a ≤ r; the library's input keeps only 0 ≤ a | holds, and the filed a ≥ 0 follows | none |
| 1.5(e) product on a hue | joined pair (a, b), a + b = r_p | a > 0: (i, a) a point, s_i x ∈ χ; a = 0: b = r_p > 0, s_j y ∈ χ; ideal | holds | none |
| 1.6 tracks | T(k, r) = Ge(r); hue track | T(0, 0) = Ge(0) must be A; A·T(k, r) ⊆ T(k, r); hue track: j + k ≥ 1 has a factor in χ | Checks true | none |
| 2.7(a) grid step | η = 0.01, 0.49 | e^(0.00125) = 1.0012508 ≤ 1.0025; e^(0.06125) = 1.063165 ≤ 1.1225; (1 + η/4)(1 − η/8) = 1 + η/8 − η²/32 ≥ 1 for η ≤ 4 | holds | none |
| 2.7(a) first inequality | knife (1/2, 1/4), r = 1, (k, j) = (0, 0), (3, −2); a = t·r | 0.75 − 1.031743·0.25 = 0.492064 > 0, margin 0.4375; threshold(3, −2) = 0.5·(1.098285 − 0.939413) = 0.079436 < 0.823714 − 0.242308 = 0.581406; at a = 1/2: 0.5 − 0.515872 = −0.015872 < 0 | holds with t + η, fails with t | none |
| 2.7(a) second inequality | a = 1/4, b = 3/4, k = j = 0 | 0.257936 − 0.75 = −0.492064 < 0 = threshold; general bound (3/4)ηr·g_k + ηr·g_j > 0 | holds | none |
| 2.7 lines | all u, v | line: (0, 1), (0, 2), (1, 2), (1, 0); south: (1, 2), (2, 1), (2, 0), (0, 2); six distinct lines of the axis | as the Check says | none |
| 2.7(c) three regimes (headline) | rate a = hi(r), a = lo(r), a = 0 | at a = hi(r) the slice decides: Gt gives the top case, Lt (with a > lo(r)) the middle; at a = lo(r): Lt bottom, Gt middle; x = 1: rate 0 < lo(r), value 0 | holds with the closed overlaps stated | none |
| 2.7(d) unit | y = 1 on a joined pair | s_j 1 ≠ 0 has rates b and 0, so b = 0, a = r_p > hi(r_p): top case; select(1, 1) = s_p(1) = 0 agrees with (c) | holds | none |
| 2.8(b) recipes (headline) | n = 0; the three cases | n = 0 forces x = y = 0; top: product in Mark(line, g_k·a − g_(m+1)·b) with threshold·r below it; bottom: Mark(−line, g_m·b − g_(k+1)·a); middle: a > 0 and b ≥ r − hi(r) > 0, both points; terms outside board(n) vanish as F_k = 0 there | holds for N ≥ n | none |
| 3.9(a) sizes | values {−1, 0, 1}; characteristic 2, 3, 5 | 2 ≤ e; integers with image 2: char 5: 2, −3 (abs ≥ 2); char 3: −1; char 2: 0 | Check true | none |
| 3.9(b), (c) cut and scatter | split at t and at 0 | −(−t + ε) = t − ε < t < t + ε; on −l: Slope(−l, ε, v), Slope(l, ε, u), −ε < 0 < ε | holds | none |
| 3.9(d) bins | a = 0, b = 2; k < a, k ≥ b | f_0 = x − y_1, f_1 = y_1; outside [a, b) z_k = z_(k+1), box = 0 at points under the two slopes; size 64g + 1 ≤ 65g | holds | none |
| 3.10 small selector | q = 32 | 2n ≤ 4e^128 ≤ e^160; e^96/8 = 6.15·10⁴⁰ > 102400; binds 33 ≤ 64, 34 ≤ 63, 35 ≤ 2878, 36 ≤ 2878, 36 ≤ 31998; sizes 13000q ≤ 20000q, 32·20000q = 640000q, 800000·32 + 2 = 25600002 ≤ 32000000 | holds; the library's small has 32 ≤ p, exp(−p) ≤ η, size 1000000·p | none |
| 3.11(a), (b) widths, digits | wide mode, S = {0, 1, 2, 3}, w = log 3; char p | Σ e^(−κ) = 1; 3·2^H ≤ 3e^D iff D ≥ H log 2; combination H log 2 + log 3 + b equals the direct bound; in char p no active embedding, 2 has every width | Checks true | none |
| 3.12(a) fuel supply | H = 10⁶ | C = 10⁶ + D₀ ≥ 1, C′ = 10⁶ + D′; Fuel(z, 10⁶) impossible | holds; library fuel_supply identical | none |
| 3.12(b), (b′) one cut | g = 1 | 32(g + κ) ≤ 32g + 10⁶κ; D + 32g ≤ Cg since Cg ≥ 10⁶g + Dg | holds for g ≥ 1 | none |
| 3.12(c) selector move (headline) | g = 1, g = 2, g = 32 | width D + a + D + b + 10⁶g; needs 2D ≤ Dg, true from g = 2, false at g = 1; q = g + κ_i + κ′_j ≥ 32 and e^(−q) ≤ η need g ≥ 32 | holds; library selector: 32 ≤ g, exp(−g) ≤ η, width a + b + C·g | none |
| 3.13(b), (b′) reading | length 1, length 2 | high: a + Cg ≤ a + C(g + 2); box: a + C(g + 1) + 1 ≤ a + C(g + 2) since C ≥ 1; (g + 3) + (g + 3) = (g + 3)·2 | holds; library read has the same width | none |

## Verified sound

- Elaboration: `lake env lean` on `packages/PressureLawsAndTaggedPacketsPartVI/Suggested.lean` from the content checkout ends with no message at all (no `sorry` warning, since the file declares nothing). No `set_option`, no sorry'd data, no declaration to probe for padding; the binder check is empty for the same reason.
- Headline theorems (four, from the Summary): locating a rate 1.3(c); the three regimes 2.7(c); recipes realise the selector 2.8(b); the selector move 3.12(c). None is statable at the pins: each needs a stage (scene, tripods datum, action, admissible sums, slices, high cuts), which neither pinned library has (I searched the pinned Tau Ceti for tripods, admissible sums and a stage structure and found only the unrelated towers of CW complexes) and which belongs to PressureLawsAndTaggedPacketsPartV, a design with no Lean file. The module docstring names each headline and what it lacks; nothing stands in for them. The knife arithmetic 2.7(a) is about free real scalars and is rightly not offered as a headline.
- Mathlib names: all 22 cited declarations elaborated with `#check` at the pin (`Real.exp`, `Real.add_one_le_exp`, `Real.one_sub_le_exp_neg`, `Real.exp_one_gt_two`, `csInf_le`, `exists_lt_of_csInf_lt`, `exists_between`, `Finset.Ico`, `Int.card_Ico`, `Finset.sum_insert`, `Finset.abs_sum_le_sum_abs`, `Nat.ceil`, `Nat.le_ceil`, `Filter.atTop`, `Filter.eventually_all` (with `[Finite ι]`), `Filter.eventually_ge_atTop`, `NumberField.RingOfIntegers` (`(K) [Field K]`, the integral closure of ℤ, NumberTheory/NumberField/Basic.lean), `IsGalois`, `NumberField.IsTotallyComplex`, `norm_mul`, `norm_add_le`, `norm_sum_le`). No backticked name of the README is presented as this roadmap's own.
- Sources, the sampled sections 1.1–3.13 (all thirteen): every OAI26RHE locator read at its page. Definition 3.114 and the change of one line of a frame, p. 244 (OAI26RHE lines 12482–12501); "Frequency and slope on a fine grid", p. 245 (line 12504); Definition 3.115 and the two actions, p. 245 (12521–12532); "Binning and sign choices", pp. 245–246 (12542–12558); "Uniform formulas and costs", p. 246 (12559–12570); Definition 3.116 and Lemma 3.118, p. 246 (12574, 12584); Definition 3.120 and Lemma 3.121, p. 250 (12776, 12780); Lemma 3.122 and "Reduction to bits", p. 251 (12806, 12826); "Selecting one fraction", pp. 251–252 (12849–12880), with t ∈ [.1, .9], h = η/100 and precision h/10 as the README reports; Definition 3.123 and "Two slots", p. 252 (12881, 12894). The README's statements of what the manuscript does differently are accurate.
- OAI26lib: all 344 declaration names listed in the thirteen Locators paragraphs occur in the 18 files named (Planes 29, Action 2, Stage 34, Rates 58, Boxes 33, Form 48, Frozen 1, Track 23, Knife 40, Recipe 17, Game 8, Width 23, Scatter 6, SmallSelector 1, Zoom 1, Half 1, Selector 4, CutWord 15). Statements compared with the README: Fuel, fuel_supply, take, selector (Selector.lean); Knife, g, threshold, lo, hi, board, partX, partY, gate, geo, select, Cuts (Knife.lean); small (SmallSelector.lean); read (CutWord.lean); take_int, scatter (Scatter.lean); Width (Width.lean); Zoom over any field (Zoom.lean); spindle = 6 (Form.lean); input and locate (Form.lean, Rates.lean). The remarks "OAI26lib's input concludes only a ≥ 0" and "states the cut for g ≥ 32 only" are right.
- Manifest: both cited works are recorded, with the locators the README uses; no other work is cited.
- Duplication: no roadmap on main or open states stages, Hardy ports, forms, the selector, widths, fuel or cut words; the only other texts that use them are PressureLawsAndTaggedPacketsPartIX (which cites this roadmap's 1.3, 1.6, 2.7, 3.11, 3.12, 3.13, all present with the content cited) and Part V's design, whose Scope hands "the calculus on one stage" and fuel and the selector to this roadmap. Part V's outline of the proof of Transmission names this roadmap for Fuel in prose "for orientation", outside its `*Needs:*` line: no cycle. DispersiveHarmonicAnalysis §2.2 (bilinear Fourier multipliers, on main) is named for comparison only and is not a need.
- Overlap check: read PressureLawsAndTaggedPacketsPartIX, PressureLawsAndTaggedPacketsPartXI (by its place in the family), PressureLawsAndTaggedPackets; nothing shared: scenes, frames, cells and Arch K are owned by PressureLawsAndTaggedPackets and cited; Fuel, Width, cut words and the selector are owned here and cited by Part IX.
- Dependency check: `moved: PressureLawsAndTaggedPacketsPartV moved in the merge order up before PressureLawsAndTaggedPacketsPartVI (supplier of it listed after it); checked as moved (the worker moves it there when it submits)`; `depcheck: 98 roadmaps, 419 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check, as submitted: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (at its head 4300cfd)`; `sections: 0 finding(s)`. See R01 for what this output does not show.
- Needs lines: every own section a route uses is listed on its line (1.1–3.13 read one by one); no forward pointer or remark stands in a `*Needs:*` paragraph; no supplier gap, no addition (`additions.json` is empty, and the plan declares none).
- Residue: no machine path, pull-request number, date or round label in the README or the Lean file. `metadata.toml` has `topic = "math.NT"` and `core = true`, as the other parts of the family.
- Downstream use: the selector move 3.12(c), 9 clauses: field K → Conventions; live game → PressureLawsAndTaggedPacketsPartV §2.4(b); mode z → Part V §4.8(b) as read in 3.11; Fuel(z, C) → 3.12; knife (t, η) → 2.7; g ≥ 32 with e^(−g) ≤ η → 3.12(c); Width(z, a, x), Width(z, b, y) → 3.11; Get(g, ·) → Part V §2.4(a); Cuts_d(e(x), e(y), e(v)) at every watch → 2.7 and Part V §2.4(a).
- Downstream use: recipes realise the selector 2.8(b), 5 clauses: stage R → Part V §2.3(d); positive x, y → Part V §2.3(e); recipe Prep(n, x, y) → 2.8 (Scatter, Range, with 1.4 and 2.7); Matches at the thresholds → 1.4 and 2.7; Cuts_d → 2.7.
- Downstream use: reading a cut word 3.13(b), 5 clauses: Fuel → 3.12; Width → 3.11; cut word and |u| → 3.13; Get → Part V §2.4(a); Reads_w at every watch → 3.13. Not written in Lean: the carriers exist in no Lean file of a roadmap or library, as the docstring says.
- Filed text: 13 sections and the preamble compared (board issue 40971); departures: none. §1(a) and the first sentence of §1(d) are carried as citations of PressureLawsAndTaggedPacketsPartV §2.3(f), which states them word for word; "Part V §3, §4, §8(b)" follow that text to its ids 2.3, 2.4, 4.8(b); §5(c) keeps a ≥ 0 beside the added a ≤ r; axis 6 is carried as the clauses 1.5(f), 2.7(e), 2.8(d), 3.10(b), 3.12(d) beside the statement for a general spindle; §12(b) and §13(b) stand as filed beside (b′); §10's p is renamed q; every status is T1 as filed; the consumers are carried by part in "Downstream consumers" (Parts VII, VIII and X have no README against which their section numbers could be resolved).

## Not verifiable

- OAI26lib was read as text, file by file; nothing was built, so "has a declaration with a closed term" was checked by reading the declarations I list above, not by compiling.
- PressureLawsAndTaggedPacketsPartXI has no README on the board (a design only); its overlap was judged from its subject as the family describes it.
- Automatic checks set aside as false positives: the lead "PressureLawsAndTaggedPacketsPartV §2.3: no roadmap … on main or in an open pull request": the section exists in Part V's accepted design on the board.

## Source issues

- none

## For the human reviewers

- **Sequencing.** With the section signs R01 asks for, the section check reports 16 unresolved citations until PressureLawsAndTaggedPacketsPartV has a content pull request; the package cannot pass both the sign rule and that check before then.
- **Arrangement.** Sections 1.1–3.13 correspond one to one to the modules of OAI26lib Sharp/Gate (Planes … CutWord), as the filed text of board issue 40971 prescribes; the repository is Apache-2.0. Whether that arrangement is acceptable is yours to decide.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "58cfae524769a42f0458ce49b7c810a78c9ac83d", "job": "REV-PKG-PressureLawsAndTaggedPacketsPartVI", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->

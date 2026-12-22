# Triage report: TARGET-SimultaneousFeasibilityOfPricesPartIV

**Verdict: `part-ii`.** Name SimultaneousFeasibilityOfPricesPartIV, Base SimultaneousFeasibilityOfPrices.
The brief is `packages/SimultaneousFeasibilityOfPricesPartIV/target.md`. The sources are in
`packages/SimultaneousFeasibilityOfPricesPartIV/sources.toml`, and `sources check` reports 0
problems. No references request was written: every text was readable.

## What I read

- The whole filed text (`filed.md`): §§1–21, the "why", Known sources and the licence field.
- The triages of Part I (`packages/SimultaneousFeasibilityOfPrices/target.md`, verdict design) and
  Part II (`packages/SimultaneousFeasibilityOfPricesPartII/target.md`, verdict part-ii). I aligned
  this brief with them: ids, keys, homonyms and the boundary at SimultaneousArithmeticRealizationPartV.
- The filed text of Part III, board issue #41542. It has no board file. I read it with
  `gh issue view`, read-only. Especially:
  - §3 (trampolines);
  - §§4–7 (machines, expeditions, the sixteen hypotheses, quotes);
  - §§11–15 (motions, the wallet of a stage, the translator calculus, cuts and deals, the laws at
    a state).
- The filed text of Part I: §4 (read and proj blocks), §11 (err ≥ 0), §12 (Production,
  Execution, the bank) and §18 (nonnegativity of werr and we).
- The filed text of ActivationOfProjectedProducts Part I, §§10–11 (the secant bound,
  publication, entropy at a foot), and its triage (ids, G1 table).
- PressureLawsAndTaggedPacketsPartV's triage, G11: statement (ii) of the addition to
  EntropyAndSourceCoding.
- The bodies of SimultaneousArithmeticRealization I–V (#41546, #41548–#41551), read-only, for
  how they cite this part.

## Searches, and what they found

- `roadmaps grep` (main and every open roadmap head) for "wallet bank", "expedition", "armed
  split", "peel cut", "trampoline", "IPC/", "Simultaneous feasibility" and "inventory theorem"
  found nothing. "Secant" matches only GeometricTopology and AlgebraicTopologyPartII, which are
  unrelated geometry.
- The board packages' `filed.md`, `target.md` and `README.md`, searched for wallet bank, ready
  expedition, armed split, press cut, peel cut and the `IPC/` headline files, gave:
  - this family;
  - three homonym notes, in ActivationOfProjectedProductsPartIII, PartIV and
    ArithmeticTensorProductFormulaPartX.
- `gh issue list --search "SimultaneousFeasibilityOfPricesPartIV in:body"` (read-only) found only
  this target and SimultaneousArithmeticRealization I–V. All of them cite §20 and none restates
  it:
  - Part V (#41551) applies it in §24(b)–(c), after proving readiness of the expedition of a play
    in its §§17–20;
  - Parts I–IV name it in their Scope and Notation.
- `merge-order/ORDER.txt` holds PressureLawsAndTaggedPackets only (line 61). No member of this
  family, and no ActivationOfProjectedProducts part, is ordered.
- `board-packages-index.txt` lists no package under review.

**Conclusion.** There is no duplicate and no merge. The target continues the family: Part I states
the bank structure, Part III states readiness, stages and the laws, and this part builds the moves
and the bank. Hence `part-ii` on Part I, by the family convention.

## Findings that became corrections (target.md G3–G5)

1. **Filed §3(a) restates Part I §18(f).** Part I §18(f) says "werr, toll, bill and we are ≥ 0",
   and Part I §11(a) has err ≥ 0. The library has the fact twice: in `Inv/Price`, and in
   `IPC/Slide.lean` as `err_nn` and `we_nn` (file lines 44, 49). The brief makes §3(a) a citation.
2. **Filed §12(a) is Part III §14(a)'s main bound** at X = foot_T + u@1 and Y = foot_post + u@1.
   The library term `Cut.Feasible.pass` (`IPC/Together.lean`, file lines 19–27) is literally
   `h.through` applied to those tests. The brief makes §12(a) a corollary, or a citation if Part
   III's README states the bare form.
3. **Filed §15(a) is Part III §13(a).** `Ready.T_zip` (`IPC/Floor.lean`, file lines 19–28) is
   `T_left` and `T_right` added. Same treatment.
4. **Trace-level lemmas planned nowhere else.**
   - §4(a): `dpi`, `IPC/DPI.lean` 22–44.
   - §12(c): `public_add`, `IPC/Together.lean` 40–46. It holds for every trace and every good
     test. APP I's filed §11 has no public-read clause; its §10(d) only makes frozen reads
     public.
   - §18(a): `Tab`, `IPC/Tab.lean` 20–47.
   These are owned here, stated for every trace, and to be reported to APP I's design.
5. **APP I's triage G1 table is incomplete.** It lists this part as citing APP §1(a) and §10(d)
   only. The filing cites APP I §§1(a), 3(d), 7(b)–(c), 8(a)–(e), 10(b)–(e), 11(a)–(d), 12(d) and
   13(c).
6. **Generality, G5a.** The library's `dpi` is stated for `right` on (K × I)-labels only. I
   re-ran the filed route with a general group homomorphism φ : F → F′ between additive
   commutative groups. Each stitch uses only three facts:
   - φ∘(x − y) = φ∘x − φ∘y;
   - φ∘g@d ≤ g@d;
   - liveness of functions of live signals.

   So the general statement holds, and it is new clause §4(c). The comparison with statement
   (ii) of the PressureLawsAndTaggedPacketsPartV addition, with B trivial, Y := X and X := −Y,
   gives H(φ(X − Y)) + H(X) ≤ H(X − Y) + H(φ(X)). This is the filing's form, so the
   classification is correct.
7. **Generality, G5b (conditional).** Hypothesis (1) of readiness (clock weights = 1/[K : ℚ])
   occurs in no route of Parts III–IV as filed.
   - Part III's routes cite §6 (5), (8), (9), (10), (11), (13), (15), (16), plus Forward and
     Active. Its "weights ≥ 0" in §14(e) is the palette's law.
   - Of the library, I read 30 files: `Bank.lean`, the 28 files of this part's *Source:* lines,
     and `IPC/Expedition.lean`. The field `weights` of `Ready` (`IPC/Expedition.lean`, file line
     69) occurs only in its declaration.

   The design checks Part III's files. If (1) is unused, it states the bank under (2)–(16) as
   5.20(b).

## Mathematics checked for this triage

I re-derived these steps from the filed routes and the supplier statements:
- **The error budgets:**
  - §7(b), G ≥ 5;
  - §10(c)–(d): kernel d·wr + we + (1 − d)b ≤ score + d·rate + 2we; image −wr + we + (d + 1)b ≤
    score + d·b + 2we, by §10(a);
  - §11(c)–(d);
  - §12(d): 3we, 4we ≤ error, and 7 ≤ G;
  - §15(b): the bounce at I × I with b = −1, err = fee(2vol I) + 6dust, gives
    spark + dues ≤ charge + 8dust + 2vol I/G^64 ≤ charge + 16fee(vol I);
  - §16(d): 22 ≤ G and fee monotone in the volume;
  - §17(c)–(d): 21·l·B ≤ G;
  - §19(a), (c): G ≥ 26.
- **§5(c)–(e).** These are the hypotheses of the triangle estimate and of §4(a): A@0 = A, G
  equivalent to the foot, the liveness of β_y at base(box x) by disjointness, and the totals
  wr + 3we + 7fee, h + 4we + 7fee, h + 2we.
- **§6(d).** It follows from the definition of loss as a maximum with 0. At n = 2 it uses the
  empty block.
- **§19(c) against Part I §12(c).** The rate, the error we(a) + purse, the spent bound with
  bill(a) = Σ tolls, and the diff bound with the alternative wallet W all match.
- **§20 against Part I §12(e).** The fields good, start, sound, peel, produce and execute match
  `IPC/Bank.lean`.

## Locators checked

### Manuscript (key OAI26TSF)

I checked each passage in the worker's extraction, and read the printed page from the running
head of the page. Printed numbers equal page positions.

| Passage | Witness | Printed page | Running head |
| --- | --- | --- | --- |
| Theorem 9.9 | OAI26TSF line 11824 | 238 | line 11823 |
| "Realizing expressions on the chosen inputs" | line 11939 | 240 | line 11917 |
| Definition 9.16 | line 11953 | 240 | |
| "Linearity and repeated translation" | line 11960 | 240 | |
| "A score bound for several demands on one input" | line 11984 | 241 | |
| Section 9.3 | line 12032 | 242 | |
| Definition 9.20 | line 12227 | 246 | line 12222 |
| (9.1) | line 12237 | 246 | |
| Definition 9.24 | line 12391 | 249 | line 12380 |
| "Rates within a tier and sums across tiers" | line 12486 | 251 | line 12478 |
| (9.3) | line 12490 | 251 | |
| "Isolating the contributions of one or two copies" | line 12504 | 251 | |
| "Comparing two copies at the same tier" | line 12569 | 252 | line 12530 |
| "Passing to images and kernels simultaneously" | line 12654 | 254 | line 12629 |
| "The local correction at a split" | line 12672 | 254 | |
| "The discrepancy after a split" | line 12702 | 255 | line 12679 |

The filing's `build/main.tex` lines are converted in target.md G8.

### Library (key OAI26lib, commit 25d68c0)

The keyed file is `IPC/Bank.lean`: `Expedition.Ready.bank` is at OAI26lib line 21, which is file
line 17. The conclusion is `Nonempty (P.Bank D.extra)` under `D.Ready`, with no other argument.

The 28 other files were fetched through the sources service into a scratch manifest, so the
package manifest keeps one OAI26lib key. In every extraction, file line = extraction line − 4.
Every filed range agrees with the declarations at that commit:

| Filed range | Declarations found |
| --- | --- |
| Peel 22–103, 105–114 | `read_pull`, …, `Pair.peel` (80); `Stage.State.peel` (105) |
| Survey 23–51 | `Draw.film_read`, `survey`, `Model.survey` |
| Slide 27–102 | `tap_left`, …, `slide_price` (100) |
| DPI 22–83 | `dpi`, `light_good`, `light`, `light_lower`, `light_price` (80) |
| Plank 25–87 | `Safe.wire_equiv`, `Sound.bundle`, `Sound.bundle_diag` (65) |
| Shadow 26–65 | `Sound.shadow`, `Sound.image` |
| Slice 23–62 | `boxes`, …, `perm_box` (60) |
| Patch 21–123 | `retain_right`, …, `bid_erase` (115) |
| Press 22–127 | `loss_nn`, …, `Fit` (120) |
| Tile 24–133 | `film_eq`, …, `refit` (127) |
| Carousel 24–68 | `rotate`, `stable`, `Fit.swap` |
| Temper 24–94 | `kernel_score`, …, `linear` (82) |
| Wedge 25–116 | `live_src`, …, `kernel_abs` (109) |
| Flash 29–75 | `cable`, `image_abs`, `sound` |
| Together 19–122 | `Cut.Feasible.pass`, …, `wire` (114) |
| Produce 22–55 | `Press.Fit.produce`, `Stage.State.produce` |
| Arm 21–196 | `serial`, …, `reload` (189) |
| Deck 28–127 | `foyer`, …, `do_tape` (121) |
| Floor 19–111 | `Ready.T_zip`, `recoup`, `floor` (67) |
| Launch 27–96 | `send`, …, `sound` (91) |
| Collect 19–89 | `Stage.Model.project`, …, `rebate` (64) |
| Tab 20–47 | `Tab`, …, `grow` (44) |
| Trio 22–124 | `Trio`, …, `cable_Y` (123) |
| Match 28–79 | `match_bid` (62) |
| Recoup 28–76 | `recoup` (61) |
| Hybrid 28–59 | `hybrid` |
| Estimate 25–80 | `Arm.one`, …, `estimate` (73) |
| Execute 26–99 | `deal`, …, `Stage.State.execute` (89) |

## Untrusted text

Nothing in the filing, the issue bodies, the sibling triages or the fetched texts asked me to run
a command, change files outside this job or contact a service. I found no suspicious passage.

## What the worker should relay

- **To Part I's design (#41540).** This part cites Part I §18(f) in place of its own filed §3(a).
  It cites §§1(a), (c), 4(a)–(c), 5(a), 6(c), 11(a)–(b), 12(a)–(e) by filed number.
- **To Part III's design (#41542):**
  - this part treats filed §12(a) and §15(a) as corollaries of Part III §14(a) and §13(a);
  - if Part III states the bare (unfuelled) H form of §14(a), or zip for the translator, this
    part cites it;
  - Part III is asked to confirm whether readiness hypothesis (1) is used anywhere in its routes
    (G5b).
- **To APP I's design (#42699):**
  - this part cites APP I §§1(a), 3(d), 7(b)–(c), 8(a)–(e), 10(b)–(e), 11(a)–(d), 12(d) and
    13(c), not only §1(a) and §10(d);
  - this part owns three trace-level lemmas (the data-processing bound for a homomorphism, the
    public-read bound, anchored bids), which APP I should not plan again.

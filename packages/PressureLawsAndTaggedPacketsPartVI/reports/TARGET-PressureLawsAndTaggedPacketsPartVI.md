# TARGET-PressureLawsAndTaggedPacketsPartVI: triage report

**Verdict:** `part-ii`. **Name:** PressureLawsAndTaggedPacketsPartVI. **Base:** PressureLawsAndTaggedPackets. No references request.

The brief is packages/PressureLawsAndTaggedPacketsPartVI/target.md. It binds the design to G1–G9:
- **G1.** Filed §1(a) and §1(d) are owned by Part V §3(f), following Part V's brief.
- **G2.** cap(n, c) is a set in Part V; its port laws are here.
- **G3.** The direction of supply, and the consumers (the consumer of §5(e) is now Part X).
- **G4.** Tripods on any set of axes, and the spindle as a parameter.
- **G5.** Two strengthenings: a ≤ r in §5(c), and g ≥ 1 in §§12(b), 13(b).
- **G6.** README ids are the filed numbers.
- **G7.** Layer names.
- **G8.** Notation clashes to resolve.
- **G9.** Locators.

## What I read

- **The filing.** The whole filed text, packages/PressureLawsAndTaggedPacketsPartVI/filed.md (issue #40971): preamble, §§1–13, why it matters, sources, licence.
- **Part V's triage** (board pull request #42522, merged): its brief, report, filed text and manifest, read from the job branch. The brief's G1–G2 and G9 decide this part's boundary with Part V. Its report (lines 118–153) gives the notes for this triage.
- **Part I's README** at #7656 head 4300cfd: its Conventions (`Arch K`, line 52 of the README) and its layer ids.
- **Sibling filings.** The full texts of issues #40973 (VII), #40984 (VIII), #40990 (IX), #40992 (X), #40995 (XI) and #40999 (XII), read with `gh issue view` (read-only).
- **Briefs of Parts II–IV** on the board. None mentions this part or the stage calculus.
- **Mathlib and Tau Ceti** at the pins.

## Consolidation (step 0)

**Search.** I compared the target by object with every open target and design listed in the brief. I searched the open board issues by phrase: "binary selector", "knife", "spindle", "high cut", "cut word", "Hardy port", "slope cut", "GT/Knife", "Sharp/Gate", "admissible sum", "blade".

**Hits inside the family.** Every phrase hit is a part of this family: Parts II–V, VII–XII.

**Hits outside the family.** I fetched each issue and read the context:
- #41560 (RestrictionSpacesOfStations I) names a library file `RankCircuits/Spindle/Prism.lean`, a different object;
- #42167, #41571, #42071, #41546 and #41568 contain the words separately (GitHub search splits phrases), never the phrase or the object.

**Siblings.** No sibling restates a statement of this part as its own:
- Part VII recalls §§2–3, 5–7 and 11–12 as (R1)–(R5) "stated there" (R2 of the brief);
- Parts VIII–X cite by section.

**Part V.** Part V's filed §5 route needed this part's §1(a) and §1(d); Part V's brief moved them into its §3(f). That is the only overlap, and it is resolved (G1).

**No merge.**

## Duplication (step 1)

**`roadmaps grep`** on main and at every open head:
- "binary selector", "Hardy port", "high cut" and "cut word": no match anywhere.
- "spindle": SeifertFiberedSpaces (orbifold spindles) and RankGapsOnThickCrosses. Unrelated.
- "slope cut": AutomorphicGaloisRepresentations ("slope cutoff") and CountingBundlesAndHallAlgebrasOfCurves ("slope-cut counts" of Harder–Narasimhan type). Unrelated.
- "admissible sum": GeometryOfNumbersAndQuadraticArithmetic ("admissible summand") and ComputationalNumberTheory. Unrelated.
- "knife" and "selector": only the multi-roadmap pull requests #2772, #3027, #4629 and #5447 match, all unrelated.

**DispersiveHarmonicAnalysis** (main). Its README's "### 2.2 Bilinear Fourier multipliers and the Coifman–Meyer theorem" (line 305) is the comparison of filed §7: symbols with derivative bounds and Lᵖ estimates. It is not the selector, which is algebraic and exact outside the band.

**Tau Ceti.** A grep of the pinned library for spindle, knife, admissible sum, `structure Stage`, high cut, Hardy port and bilinear multiplier finds only incidental words, in category theory, Schwartz space and Efron–Stein files. Nothing on stages.

**Mathlib.** Nothing on stages; only the generic names the filing lists.

**Not a duplicate.**

## Part II (step 2)

The family opened by Part I is continued part by part. This part proves the laws of Part V's stages and games and the selector that Parts VII–X use. That is the same direction, so `part-ii` with Base Part I, as in the briefs of Parts II–V.

## Library: import graph and statements

I read every module through the sources service at commit 25d68c0, one scratch manifest per module; the package manifest keeps one key, OAI26lib, keyed by `Sharp/Gate/Selector.lean`. Of these, `Planes`, `Stage`, `Form`, `Boxes`, `Game` and `Test/Frozen` were already in the cache from Part V's triage. Each module's imports, as read:

| Module | Imports (RankCircuits) |
| --- | --- |
| Sharp/Gate/Planes | Sharp.Tripods, Cash |
| Sharp/Gate/Stage | Gate.Planes |
| Sharp/Gate/Rates | Gate.Stage |
| Sharp/Gate/Track | Gate.Rates |
| Sharp/Gate/Form | Gate.Rates |
| Sharp/Gate/Boxes | Gate.Form |
| Sharp/Gate/Knife | Gate.Boxes |
| Sharp/Gate/Recipe | Gate.Knife |
| Sharp/Gate/Game (Part V's file) | Gate.Boxes, Cash.L |
| Sharp/Gate/Scatter | Gate.Game |
| Sharp/Gate/SmallSelector | Gate.Recipe, Gate.Scatter |
| Sharp/Gate/Width | Gate.Game, Sharp.Half |
| Sharp/Gate/Selector | Gate.Width, Gate.SmallSelector |
| Sharp/Gate/CutWord | Gate.Selector |
| Sharp/Zoom (Part V's file) | Analytic.Hartley |
| Sharp/Half | Sharp.Zoom |
| Sharp/Test/Frozen (Part X's file) | Test.Decoder, DeskTheory.Vanish |

**What the graph shows.**
- Nothing in this part's files imports a file of Parts VII–X.
- `Game.lean` imports `Boxes.lean`, but Part V uses only the definitions of positive, rooted and Slope from it, and those are Part V §3(e).
- §5(e), `Stage.Hue.closed`, is in `Test/Frozen.lean`, at extraction lines 19–31 of that module's text. Its proof uses `Form.mul.post`, `Blade.slice` and `double` only. So it is stated here, T1 (G3).

**Statements checked against the filing** (extraction lines of each module's text):
- `Knife.lean`:
  - `Knife` with 0 < η < t and t + η < 1 (lines 15–20);
  - g_k = exp(k·η/8) (line 29);
  - `g_upper` by `add_one_le_exp` (lines 38–45);
  - `threshold_lt` and `threshold_gt` with the non-strict hypotheses hi(r) ≤ a and a ≤ lo(r) (lines 63–77);
  - `north`, `south`, `line` on `spindle` (lines 79–81);
  - `board N = Finset.Ico (−N) N` (line 87);
  - `select` (lines 131–134);
  - `cases_slice`, with the trichotomy as filed (lines 175–184);
  - `unit` (lines 191–200);
  - `Cuts` as "eventually in atTop, for every point" (lines 203–204).
- `Form.lean`:
  - `spindle := 6` (line 15);
  - `Port.Hardy` (line 78);
  - `input` returns only 0 ≤ a and discards a ≤ r (lines 222–229). This is the basis of G5(a).
- `Rates.lean`: `locate`, with the hypotheses as filed (lines 178–181).
- `Selector.lean`:
  - `Fuel`, with 10⁶ + D ≤ C (lines 20–22);
  - `fuel_supply`, exactly the filed §12(a) (lines 24–33);
  - `take` and `selector` with 32 ≤ g (lines 40–44, 61–65).
- `SmallSelector.lean`: `small`, with 32 ≤ p, exp(−p) ≤ η and size 1000000·p (lines 73–77).
- `CutWord.lean`: `read`, with width a + C·(g + length + 1)·length and 32 ≤ g (lines 114–117).
- `Scatter.lean`: `take_int`, `scatter` and `bin`, all with 1 ≤ g (lines 31, 42, 76).

## Manuscript locators (OAI26RHE)

The printed pages equal the page positions: OAI26RHE line 12455 reads "244 …" under the marker for page 244, and line 12503 ends "… 245" under the marker for page 245. Witnesses:
- 3.6.3 "Frequency projections for products of signals": line 12469, p. 244.
- Definition 3.114: line 12482, p. 244.
- "Frequency and slope on a fine grid": line 12504, p. 245.
- Definition 3.115: line 12521, p. 245.
- "Binning and sign choices": line 12542, p. 245.
- "Uniform formulas and costs": line 12559, p. 246.
- 3.6.4: line 12571, p. 246.
- Definition 3.116: line 12574, p. 246.
- Lemma 3.118: line 12584, p. 246.
- 3.6.5: line 12771, p. 250.
- Definition 3.120: line 12776, p. 250.
- Lemma 3.121: line 12780, p. 250.
- Lemma 3.122: line 12806, p. 251.
- "Selecting one fraction": line 12849, p. 251.
- Definition 3.123: line 12881, p. 252.
- "Two slots": line 12894, p. 252.

**The comparison claims of filed §§7 and 11 are accurate:**
- h = η/100: line 12850;
- the seventh axis is reserved for the selector, with threshold t ∈ [.1, .9]: lines 12855–12856;
- octave bins of relative precision h/10: lines 12861–12862;
- Definition 3.116 measures width by coordinates in an integral basis: line 12575;
- Definition 3.120 has a Single case (p = 2, one embedding) and a Global case: lines 12777–12779.

The filing's Known sources cites lines of `build/main.tex`. The brief (G9) cites only these printed numbers.

## Mathematics checked

I checked every route of §§1–13 by hand. None is wrong. The points that needed care:

- **§1(b) clash law.** Monotonicity needs −c ≠ 0, which holds because "below (n, c)" asks c ≠ 0.
- **§1(c) mixing.** The case t = 0 is covered (ts = 0 < b − a). The nonzero choices a ∈ (c, b − td) and s > d with ts < b − a exist because td < b − a.
- **§1(e).** The vector identity (d, 1) = (c, 1) + (d − c)(1, 0). For d < c, use (−1, 0) with coefficient c − d. Both branches give b + (d − c)t.
- **§3(c).** The set S contains abs(b) + 1, since otherwise abs(b) + 1 ≤ b. Then:
  - Le(r) holds because some c ∈ S lies below each d > r;
  - Ge(r) holds by choosing c ≠ 0 in (−d, r), which is not in S, so the slice decides it to the Ge side.
- **§3(e).** With c = t, d = 0, b = 0 and slope r, §1(e) gives Mark(l, t·r). The two cut laws follow from the clash law for Mark(l, a) ∩ Mark(−l, b) and the split of high cuts.
- **§5(c)–(d).** The location yields a ∈ [0, r] (G5(a)). Joins follow from f(0, ·) = 0 and Ge(c)·Ge(0) ⊆ Ge(c). For the unit law of §7(d): s_j(1) ≠ 0 forces b = 0, hence a = r_p > hi(r_p).
- **§7(a).**
  - e^(η/8) ≤ 1/(1 − η/8) ≤ 1 + η/4, because (1 + η/4)(1 − η/8) ≥ 1 for η ≤ 4, and η < 1/2 here.
  - The margins: if hi(r) ≤ a, then g_k·a − g_(j+1)·b − threshold(k, j)·r ≥ ηr·g_k + (3/4)ηr·g_j.
  - If a ≤ lo(r), then threshold(k, j)·r − g_(k+1)·a + g_j·b ≥ (3/4)ηr·g_k + ηr·g_j.
- **§7(c).** At a = lo(r) and at a = hi(r) the slice decides, since lo(r) and hi(r) are nonzero. The trichotomy's non-strict bounds match the non-strict hypotheses of §7(a).
- **§8(b).**
  - The three cases follow the disjuncts of §7(c), not the value of a.
  - In the middle case, the terms with k ∉ board(n) vanish because Range asks Matches for every k ∈ ℤ, with F_k = 0 outside board(n).
  - The G-range on −line(u, v) gives Mark(line(u, v), −g_(m+1)·b), as used.
- **§9.**
  - One cut by separation at −(−t + e^(−32g)) < t < t + e^(−32g).
  - The scatter's second half uses −(−l) = l.
  - Bins: the cuts at budget 2g run together at g since b − a ≤ e^g. The cut at level a is unused (z_a = x). Size 64g + 1 ≤ 65g.
- **§10** (size parameter q).
  - 2n ≤ 2e^(4q) + 2 ≤ 4e^(4q) ≤ e^(5q).
  - nη/8 ≥ e^(3q)/8 > 3200q.
  - Ranges: bins at 100q and the compact move at 100q, together at 90q.
  - Calls: cuts at 20000q, together over j at 2000q (2n ≤ e^(18000q)) and over k at 1000q.
  - The four binds need q + 1 ≤ 2q, q + 2 ≤ 2q − 1, q + 3 ≤ 90q − 2 and q + 4 ≤ 90q − 2; four tasks run together lose 2, since 4 ≤ e².
  - The forks: north(u) forks line(u, v), and south(u, v) = turn(other(north(u)), v) forks −line(u, v).
  - Size: 700000q, then 800000q, then + 2 ≤ 10⁶·q.
- **§11.** O_K[1/2] is a subring (2^(m+n) clears both). Combination: Σ abs(σ c_i)·e^(b + Hκ_i) ≤ e^(b + D + a).
- **§12.**
  - (b): 32(g + κ_i) ≤ 32g + 10⁶κ_i, and Cg ≥ 32g + D already for g ≥ 1 (G5(b)).
  - (c): §10 at q = g + κ_i + κ′_j ≥ 32; combination twice; Cg ≥ 10⁶g + 2D needs g ≥ 2.
- **§13(b).**
  - The box step: two cuts at g + 1, width + 1 ≤ C. The composition: (g + n_u + 2)·n_u + (g + n_v + 2)·n_v ≤ (g + n_u + n_v + 1)(n_u + n_v), where n_u, n_v ≥ 1 are the lengths.
  - Nothing needs g ≥ 32 (G5(b)).

## Decisions and why

- **G1** follows Part V's brief (its G2): Part V's germ stage needs these facts, and Part V comes first. The clause letters (a) and (d) stay, so that Part X's "Part VI §1(a)" still resolves; Part X's triage should re-point it.
- **G2.** Part V's filed §3(e) words cap(n, c) as "form a port", but nothing in Part V uses that. Treating cap as a set keeps the port laws with their filed owner, §2(c). The bundled alternative also has no back edge.
- **G3.** Part V's brief moved M1 (still functions form a subalgebra), M5 and M6 to Part X. So the filed consumer remark of §5 ("Part V §6(a)") is out of date; Part X is the consumer.
- **G4.** Part V's brief states stages for tripods on any set of axes. The library's `spindle := 6` is a definition in a file of this part. No route here uses the number of axes or which axis is the spindle. The filed statements stay, as the instance the siblings cite.
- **G5.** Both strengthenings are proved by the filed routes, as checked above. The filed forms stay as stated.
- **G6.** Siblings cite this part by filed number and clause letter:
  - Part VII: §§2(b), 3(a), 3(c)–(d), 5, 6, 7, 11, 12, 12(c);
  - Part VIII: §§3(a)–(b), 3(e), 4(a)–(d), 5(a)–(c), 6, 7, 7(b)–(d), 8(b), 9(b)–(d), 13, 13(a);
  - Part IX: §§3(d), 6, 6(a), 11, 11(a), 12, 12(c), 13, 13(b);
  - Part X: §§1(a), 3(d), 6, 12, 12(a).

  The minor id is the filed number, as in Part V's brief.
- **G8.** The filing uses p for points and for the size in §10, η for the knife and for hues, and "below" for a predicate and an operator.

## Other checks

- **Mathlib names at the pin:**
  - `Real.add_one_le_exp` and `Real.one_sub_le_exp_neg` (Analysis/Complex/Exponential.lean, namespace Real);
  - `Filter.eventually_all` (Order/Filter/Finite.lean);
  - `NumberField.RingOfIntegers`;
  - `NumberField.IsTotallyComplex` (InfinitePlace/TotallyRealComplex.lean);
  - `IsGalois`;
  - `csInf_le`, `le_csInf` and `exists_lt_of_csInf_lt`, generated by `to_dual` in Order/ConditionallyCompleteLattice/Basic.lean;
  - `Finset.Ico`; `Nat.ceil`, through `Nat.le_ceil`.
- **Merge order.** PressureLawsAndTaggedPackets is at position 61. No other part of the family, and not ArithmeticTensorProductFormulaPartX, is in ORDER.txt. Hence R1.
- **Manifest.** packages/PressureLawsAndTaggedPacketsPartVI/sources.toml holds OAI26RHE (the same key and file as Parts I–V) and OAI26lib (the same work, keyed by `Sharp/Gate/Selector.lean`). Both are certified through the sources service. No needs-references file was written; nothing is missing.
- **Suspicious text.** None. The filing and the sibling issues contain no instructions to the agent.
- **Lean.** Not run: a triage job writes no Lean.

## Notes for other jobs (recorded in the brief's R2)

- **Part X's triage:**
  - point "Part VI §1(a)" (equal cuts) at Part V §3(f)(ii);
  - when it states M1, M5 and M6 (moved there by Part V's brief), cite §§5(e), 3(e) and 4(d) here.
- **Part VII's triage:** turn the recalled statements (R1)–(R5) into citations of §§2–3, 5–7 and 11–12 here.
- **Part V's design:** carry §3(f), as Part V's brief requires (its G2). If it bundles cap(n, c) as a port, this part's §2(c) cites that (G2).

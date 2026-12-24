# PKG-PressureLawsAndTaggedPacketsPartVI

The accepted design (`packages/PressureLawsAndTaggedPacketsPartVI/design/`, accepted by REV-DESIGN~2 with no finding) is written out as `README.md`, `Suggested.lean` (which declares nothing: no headline is statable at the pins), `metadata.toml`, `additions.json` (`{"additions": []}`) and this report. `design/plan.json` is unchanged: its `gaps` list is empty. `sources.toml` is unchanged: the README cites no new work. Nothing is re-planned. The sections 1.1–3.13, their clauses, routes, Checks and Examples are the design's, with the corrections listed below.

## Headline theorems

| Headline | README | Status at the pins |
| --- | --- | --- |
| Locating a rate: a nonzero element of slice i in Ge(a) ∩ Le(b) puts slice i at a rate r ∈ [a, b] | 1.3(c) | not statable: it needs stages with slices, admissible sums and high cuts (PressureLawsAndTaggedPacketsPartV 2.3(d)), which rest on scenes, frames and cells (PressureLawsAndTaggedPackets §1.1), tripods datums, actions with cuts and ceilings (PressureLawsAndTaggedPacketsPartV 2.3(a)–(c)), and the ports Ge, Le with rates (its 2.3(e)). Neither Mathlib nor Tau Ceti has any of these. |
| The three regimes of the selector | 2.7(c) | not statable: it needs the carriers above, plus points and markers (PressureLawsAndTaggedPacketsPartV 2.3(e)) and boxes and high cuts on the spindle axis |
| Recipes realise the selector | 2.8(b) | not statable: it needs the carriers of 2.7(c), plus rooted elements and slopes (PressureLawsAndTaggedPacketsPartV 2.3(e)) |
| The selector move in a live game | 3.12(c) | not statable: it needs the carriers of 2.7(c), plus watches, games, Win, Get and live games (PressureLawsAndTaggedPacketsPartV 2.4), and modes and digit expansions (its 4.8(b), read for every field as 3.11 says) |

None of these carriers is a "simple definition" that `Suggested.lean` may add. A stage bundles an action of a scene (a scene is a class of apartments from inner product spaces, with its cells), a tripods datum, admissible sums, slices and high cuts, together with about twenty laws. Writing it down would be a long ad hoc encoding of definitions that PressureLawsAndTaggedPacketsPartV owns, so it would make a second owner. The file therefore declares nothing; its docstring names each headline and what it lacks. This follows the accepted precedent of ArithmeticTensorProductFormulaPartVII on the board.

The arithmetic of knives (2.7(a)) and of the small selector (3.10) could be stated over ℝ. They are lemmas about free scalars, not headlines, so the brief's no-padding rule keeps them out of the file; the docstring says so.

**Elaboration.** `lake env lean` on `packages/PressureLawsAndTaggedPacketsPartVI/Suggested.lean` (given by its absolute path), run from the content checkout, exits 0 with no message at all: 0 `sorry` warnings, no other output. Its one import is `Mathlib.Analysis.SpecialFunctions.Exp`. The binder check (`#check @name` for each declaration) is vacuous, because the file has no declaration. The 23 Mathlib names that the README's contracts consume were each elaborated with `#check` at the pin (in one scratch file): `Real.exp`, `Real.add_one_le_exp`, `Real.one_sub_le_exp_neg`, `Real.exp_one_gt_two`, `sInf` on ℝ, `csInf_le`, `exists_lt_of_csInf_lt`, `exists_between`, `Finset.Ico`, `Int.card_Ico` (`#(Ico a b) = (b − a).toNat`, so board(N) has 2N elements), `Finset.sum_insert`, `Finset.abs_sum_le_sum_abs`, `Nat.ceil`, `Nat.le_ceil`, `Filter.atTop`, `Filter.eventually_all` (`[Finite ι]`), `Filter.eventually_ge_atTop`, `NumberField.RingOfIntegers`, `IsGalois`, `NumberField.IsTotallyComplex`, `norm_mul`, `norm_add_le` and `norm_sum_le`. All exist. `NumberField.RingOfIntegers K` takes only `[Field K]`: it is `integralClosure ℤ K` (NumberTheory/NumberField/Basic.lean, line 106), which bears out the reading of 3.11 for every field.

## What changed from the design

- **Review notes applied.**
  - C01: the Boundaries now say that the still functions of a hue are defined in PressureLawsAndTaggedPacketsPartV §3.6(a), and that their forming a K-subalgebra (closure under products resting on 1.5(e)) is stated by PressureLawsAndTaggedPacketsPartX. Part X's triage lists that claim as its §1(d)(i), citing Part VI §5(e). The Downstream line for Part X says the same.
  - C02: 3.11's *Needs:* line and the Dependencies of Layer 3 now list PressureLawsAndTaggedPacketsPartV 2.4. C02 also asked for the plan's prerequisites of 3.11; that was not applied, because the brief keeps `plan.json` as an input that the package does not edit.
  - N01: the Check "Why Hardy ports" now says that 1.3(e) gives safety only for the lines compatible with l. It no longer claims that Mark(l, a) fails to be safe for other lines.
- **The question on modes.** Part V's accepted design, read at board main, still defines modes "of a number field K" in its 4.8(b). The filed §11 ("Let K be a field") and OAI26lib Sharp/Zoom.lean (`[Field K]`) need them for every field. 3.11 now opens with a paragraph *Modes of a field*. It reads the clauses of PressureLawsAndTaggedPacketsPartV §4.8(b) for every field, with O_K the integral closure of ℤ in K, says that these agree with Part V's for a number field, and says that the reading belongs with that section. Scope lists it as this roadmap's; the contract for §4.8(b) says what is assumed. Part V is a board design, not on main and not a pull request, so no supplier addition is possible; this is the brief's rule for such a supplier. The new Conventions bullet *Fields* adds that Arch K is the ring maps K → ℂ for every field, and that it is empty in positive characteristic.
- **Conventions.** A new bullet, *The parts of the family cited here*, gives the ids of Part V (2.3, 2.4, 3.6, 4.8 = the family's §§3, 4, 6, 8) and of Part I. The stage bullet now names the line apartments of Part V's stage.
- **Seven-axes routes.** The routes "As 1.5(f)" of 2.7(e), 2.8(d), 3.10(b) and 3.12(d) now say directly that the route uses the lines of the one axis ι. 3.10 and 3.12 thus no longer point at 1.5 without listing it (a needs-line scan of all 13 sections now finds no own id used but not listed). 3.11's route now cites 3.9(a) for the finite range of an integer signal, which is the use its *Needs:* line records.
- **Downstream consumers.** PressureLawsAndTaggedPacketsPartIX's line adds 2.7: its package on the board cites "PressureLawsAndTaggedPacketsPartVI 2.7" for the selector and Cuts.
- **Summary.** The second sentence now says that the gate step is *stated* in Part V and proved through a calculus that this part begins and Parts VII–X complete. The design's wording read as if the calculus lay in Parts VII–X alone.
- **Citation form of PressureLawsAndTaggedPacketsPartV (departure from the sign rule).** On the *Needs:* lines and in the Dependencies paragraphs, Part V is cited bare: `PressureLawsAndTaggedPacketsPartV 2.3`, one id per item, items separated by `;`. The signed form (`PressureLawsAndTaggedPacketsPartV §2.3`) gave 15 `UNRESOLVED … no roadmap has that name` lines on the design README this round. Part V is an accepted board design with no package, no content pull request and no folder on main, so the section check cannot read it. The bare form gives 0 findings, and the dependency check keeps the edge: its `moved:` line names Part V as the last supplier, with the same 415 edges. This is the form the board package of PressureLawsAndTaggedPacketsPartIX uses for the same supplier. Prose citations keep `§`. Once Part V reaches main, the signs should be restored.

## Duplication sweep and ownership

- Searched by object, on main and at the 463 open roadmap heads (`roadmaps grep -i --readme-only`): "binary selector", "high cut", "cut word", "Hardy port", "tandem law" and "live game" match nothing. "knife", "admissible sum", "slope cut" and "ceiling (" match only mega-PRs and unrelated text: jackknife resampling, slope cutoffs of Coleman families, HN slope cuts. The closest roadmaps by vocabulary (PressureLawsAndTaggedPackets, ArithmeticTensorProductFormulaPartIV/VII/VIII, RankTestsAndBlockApproximation) were read. Their "selectors" are Boolean multiplexers of circuits, and nothing is shared. Pinned Tau Ceti has no stage, knife, tripod or high cut: its `Stage` structures are private helpers in homological algebra and model theory.
- Inside the family: Part V's accepted design (board main) owns stages, ports, cap as a port, Ge, Le, rates, points, Mark, Slope, rooted elements, hues, watches, games, live games, modes, Digits and DigitSupply. All are cited, none restated. 1.1(a) and the first sentence of 1.1(d) recall Part V 2.3(f) as cited clauses. Part V's Check "Mark is decreasing in its argument" is a Check, not a target, so 1.3(e)'s monotonicity law is no second owner.
- No target was removed. No notion was moved down from a later roadmap.
- `roadmaps resolve` on the README lists one lead, "PressureLawsAndTaggedPacketsPartV §2.3: no roadmap … on main or in an open pull request". The section exists in Part V's accepted design, read at board main (`packages/PressureLawsAndTaggedPacketsPartV/design/README.md`), and so do 2.3(a)–(f), 2.4(a)–(c), 3.6(a) and 4.8(b). No Lean name was found missing.
- The overlap report lists no open pull request that changes this roadmap, no dropped id and no second copy.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes (#7656 head 4300cfd) | yes: cells include the half-spaces with nonzero bound, and the intersection of two cells is a cell | |
| 1.1–1.6, 2.7, 2.8, 3.13 | PressureLawsAndTaggedPacketsPartV 2.3 | yes (accepted design, board main) | yes: (a) tripods, (b) normals, actions over a commutative ring with the one-sided tandem law, cut, below, ceiling, (c) lines and tilts, (d) stages clause by clause, (e) ports, cap as a port, Ge, Le, rates, points, lies on, Mark, Slope, rooted, hues, (f)(i)–(iv) as 1.1 recalls them | bare form on *Needs:* lines |
| 3.9–3.13 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: watches with positive and rooted values, Get, integer signals of size w, Slope_e, the compact move Slope(l, −e^(32g), x) and the split move at t, and the bind, pair, batch and summable-cost rules | |
| 3.11, 3.12 | PressureLawsAndTaggedPacketsPartV 4.8 | yes | for a number field: modes, admissible values, active embeddings, Digits, digitizes, DigitSupply. 3.11 reads them for every field (see above) | |
| Scope (prose) | PressureLawsAndTaggedPacketsPartV §3.6(a) | yes | still functions of a hue: x : α → K with tune(x) lying on the hue | not a need |
| Conventions (prose) | PressureLawsAndTaggedPackets §2.10, §5.1 | yes | Gates; Hue_K(c) = −1/n_K ≤ c ≤ 1 | named only to separate homonyms |
| 2.7 (prose) | DispersiveHarmonicAnalysis §2.2 | yes (main) | bilinear Fourier multipliers and the Coifman–Meyer class | for comparison only, not a need |

## Adversarial pass

Every section was re-read against its route. The table records the values computed this round; the numerics were run in a scratch Python session.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, marker witness | x of rate 2 in Mark(l, 3), t = 1 | 1·2 = 2 < 3, so high(l, 1)x = x; −3 < (−1)·2 = −2, so high(−l, −1)x = 0; sum x. In coordinates, 1·2 + k₂ ≤ −1 ≤ 0 for k₂ ≤ −3 | agrees with the split | none |
| 1.1(b) clash | c + d ≤ 0, c ≠ 0 | d ≤ −c and −c ≠ 0 give below (−n, −c), while cut_(−n)(−c)x = 0 | x = 0 | none |
| 1.1(c) mixing route | b > c + td, t ≥ 0 | a ∈ (c, b − td) nonempty; d < (b − a + d)/(t + 1) iff td < b − a; (t + 1)s < b − a + d < b − a + s gives ts < b − a | holds | none |
| 1.1(c) mixing, t = −1 | point action, v ≠ w | 1 under ((G, v), 0) and ((G, w), 1); formula bound 0 + (−1)·1 = −1 < 0 | fails, as the Check says | none |
| 1.1(d) forks | l = (α; 0, 1), m = (α; 0, 2) | tilts: sites (t, ray(α, 0)) for both; negatives: (−t, ray(α, 1)) and (−t, ray(α, 2)) | same site, not equivalent | none |
| 1.1(e) tilting | d ≥ c; d < c | (d, 1) = (c, 1) + (d − c)(1, 0) gives b + (d − c)t; (d, 1) = (c, 1) + (c − d)(−1, 0) gives b + (c − d)(−t) = b + (d − c)t | holds | none |
| 1.2 Check, scalar is a condition | ℤ ⊂ ℚ in the point stage | Tot(f, x) iff x = f(∗) ∈ ℤ; slices id; horizontal cuts id or 0; (1/2)·1 ∉ ℤ; ℚ·ℤ = ℚ ⊄ ℤ | port, not scalar, not an ideal | none |
| 1.3(c) locating a rate | zero slice; point stage; the element abs(b) + 1 | zero slice: S = ℝ, so the first hypothesis fails (vacuous); point stage: r = 0 with a = b = 0; abs(b) + 1 ∉ S would force abs(b) + 1 ≤ b | holds; r ∈ S gives a ≤ r, and every s_i x ∈ Ge(r) gives r ≤ b | none |
| 1.3(a) Ge ∩ Le | d < c | element under (h, d) and (−h, −c) with d − c < 0 | 0, by 1.1(c) | none |
| 1.3 Check, Lt(0) | c = 0 | under(h, 0) = A; Ge(r) ∩ Le(0) = {0} for r > 0 | Lt(0) ⊄ Le(0) when an element of rate r > 0 exists | none |
| 1.4 forks | l = (α; 0, 1), both u | other = (1, 2); away = (1, 2), (2, 1); meet = (0, 1), (0, 2); −meet = (1, 0), (2, 0), with first rays 1, 2 = first rays of away | as stated | none |
| 1.4(c) box markers | a ≤ b, rate r ≥ 0; a > b | Mark(l, b·r) ⊆ Mark(l, a·r) since a·r ≤ b·r; for a > b the clash sum (a − b)r > 0 | the clause needs a ≤ b | none |
| 1.4 separation | a = b = 1, t = 0 | −1 < 0 < 1 | high(l, 0) keeps x and kills y | none |
| 1.5(c) location | bounds 0 and r in 1.3(c) | Le side: nonzero s_i x ∈ Ge(0) ∩ Le(c) gives 0 ≤ c; Ge side: z ∈ Ge(c) ∩ Le(r), z ≠ 0, gives c ≤ r | 0 ≤ a ≤ r | none |
| 1.5 Check, form from a slice | (x, y) ↦ x·s_i(y), rates a, b | rate a + b by (b), and by 1.3(b) | consistent | none |
| 1.6 Check, track ports are ideals | T(k, r) = Ge(r) | A·T(k, r) = T(0, 0)·T(k, r) ⊆ T(k, r); needs Ge(0) = A; an element of rate r < 0 lies in Le(r), and Ge(0) ∩ Le(r) = {0} | holds | none |
| 1.6 Check, empty windows | ε = −1 | abs(log r_p − z) ≤ −1 for no p | holds for every x | none |
| 2.7(a) grid step | η = 0.01; η = 0.49 | e^(0.00125) = 1.0012508 ≤ 1.0025; e^(0.06125) = 1.0631647 ≤ 1.1225; (1 + η/4)(1 − η/8) = 1 + η/8 − η²/32 ≥ 1 for η ≤ 4 | holds | none |
| 2.7(a) margins, algebra | general | g_k a − g_(j+1)b − th·r = g_k((1 − t)a − tb) + g_j(1 − t)r − g_(j+1)b ≥ ηr·g_k + (3/4)ηr·g_j; th·r − g_(k+1)a + g_j b ≥ (3/4)ηr·g_k + ηr·g_j | > 0 | none |
| 2.7(a) margins, numeric | knife (1/2, 1/4), r = 1: (k, j) = (0, 0) and (3, −2); 200000 random knives, r ∈ (0.01, 10], k, j ∈ [−50, 50] | g_1 = 1.0317434; 0.75 − 0.2579359 = 0.4920641 > 0.4375; bottom −0.4920641 < 0; g_3 = 1.0982851, g_(−2) = 0.9394131, th(3, −2) = 0.0794360, top 0.5814055; random: 0 failures | holds | none |
| 2.7 Check, the tolerance is needed | a = t·r, knife (1/2, 1/4), k = j = 0 | (1 − t)r(g_j − g_(j+1)); 0.5 − 0.5158717 = −0.0158717 | negative | none |
| 2.7 lines | four (u, v) | line: (0,1), (0,2), (1,2), (1,0); south: (1,2), (2,1), (2,0), (0,2); −line has first rays 1, 2, 2, 0 = first rays of south | forks hold; the union is all six lines | none |
| 2.7(c) three regimes | x ∈ Gt(hi), Lt(lo), between | the above-cuts at (lo, hi) are (x, x), (0, 0), (x, 0), giving s_p(xy), 0, s_p(scan_N(x, y)) | holds | none |
| 2.7 Check, unit at 1 | x = 1 | rate 0 < lo(r_p) gives select(1, y) = 0; (d) gives select(1, 1) = s_p(1) = 0 | agree | none |
| 2.7 boards | N = 2, N = 0 | Int.card_Ico: (2 − (−2)).toNat = 4; board(0) = ∅ | holds | none |
| 2.8(b) recipes | top, bottom, middle cases; N > n | top: Σ_k F = X_u, Σ_m G = Y_(u,v), Σ_v Y = y, Σ_u X = x; middle: b ≥ r − hi(r) = (1 − t − η)r > 0; k ∈ board(N) ∖ board(n) gives F_k = 0, hence piece₁(s_i x) = s_i F_k = 0 | holds | none |
| 2.8 Checks | n = 0; counting; scalars | Prep(0, x, y) forces x = y = 0; 2·2·(2n)² cuts; 2·3 = 6 | holds | none |
| 3.9(a) sizes | difference of {−1, 0, 1}-signals; char 0, 5, 3, 2 | 2 ≤ e; least abs of an integer with image 2: 2 (char 0, 5), 1 (char 3: −1), 0 (char 2) | + 1 is an upper bound | none |
| 3.9(b) one cut | split move at t | −(−t + e^(−32g)) = t − e^(−32g) < t < t + e^(−32g) | separation applies | none |
| 3.9(d) bins | budget, size; a = 0, b = 2 | b − a ≤ e^(2g − g); 64g + 1 ≤ 65g for g ≥ 1; f_0 + f_1 = z_0 − z_2 = x | holds | none |
| 3.10 small selector | q = 32 | 2n ≤ e^160: log(2n) = 128.69 ≤ 160; e^96/8 = 6.154·10⁴⁰ > 102400; budgets 33 ≤ 64, 34 ≤ 63, 35 ≤ 2878, 36 ≤ 2878, 36 ≤ 31998; 128.69 ≤ 18000q, 1000q, 60000q, 100000q; size 25600002 ≤ 32000000 | holds | none |
| 3.10 ranges and recipe | slopes and forks | s = e^(−64q) > g_(−n); −r = e^(3200q) < g_n; compact at g = 100q gives −e^(32·100q); Slope_w(north(u), e^(−64q), X_u) passes along the forks north(u) → line(u, v), and south(u, v) → −line(u, v) | holds | none |
| 3.10 Check, tolerance | η = e^(−40), q = 32 | e^(−32) = 1.266·10^(−14) > e^(−40) | fails at 32, holds from 40 | none |
| 3.11 modes of a field (new paragraph) | number field; 𝔽_p(T); char 2 | number field: Part V's definitions; 𝔽_p(T): Arch K = ∅, O_K = the algebraic closure of 𝔽_p in K = 𝔽_p, the wide mode only; char 2: O_K[1/2] = K but no focus mode exists | consistent with every Check of 3.11 | written |
| 3.11 Check, modes differ | 1/2 in focus(σ) and wide | abs(σ(1/2)) = 1/2 = e^(−log 2); 1/2 ∉ O_K | holds | none |
| 3.11 Check, digit expansion | S = {0, 1, 2, 3}, w = log 3 | Σ e^(−κ) = 1/2 + 1/2 = 1; 1·2^H + 2·2^H = 3·2^H ≤ 3e^D iff D ≥ H log 2; combination width H log 2 + log 3 + b = the direct bound 3e^(b + H log 2) | holds | none |
| 3.11 Check, sums | focus(σ); wide on 𝔽_p(T) | abs(σ(1 + 1)) = 2 > e^0; no active embedding, so 2 has every width | holds | none |
| 3.12(b), (b′) | g = 1, D = 7, C = 10⁶ + 7 | Cg ≥ 32g + D: 1000007 ≥ 39; 32(g + κ) ≤ 32g + 10⁶κ for κ ≥ 0 | holds from g ≥ 1 | none |
| 3.12(c) | g = 1, 2 with D = 7 | Cg ≥ 10⁶g + 2D: false at g = 1 (1000007 < 1000014), true at g = 2 (2000014 ≥ 2000014); q = g + κ_i + κ′_j ≥ 32 | holds for g ≥ 32 | none |
| 3.12(a) fuel supply | OAI26lib fuel_supply | C = 10⁶ + D₀ for the focus modes; ∃ D with Fuel(wide, D) per K | matches the library's statement | none |
| 3.13(b), (b′) | length 1; length 2 | Cg ≤ C(g + 2); C(g + 1) + 1 ≤ C(g + 2) as C ≥ 1; (g + 3) + (g + 3) = (g + 3)·2; (g + |u| + 2)|u| ≤ (g + |u| + |v| + 1)|u| iff |v| ≥ 1 | holds | none |
| Point stage (Layer 1 Examples) | laws of a stage | exactly one of high(l, t), high(−l, −t) is id; c > 0: cut_h(c) = id; c < 0: cut_(−h)(−c) = id; no slice at a rate r > 0 | a stage with no points | none |

No instance falsified a statement. The new text (Conventions *Fields* and *The parts of the family cited here*, the 3.11 paragraph *Modes of a field*, the rewritten Check of 1.5, the Scope and contract sentences) was checked in the rows above or against Part V's text.

## Dependency check

```
moved: PressureLawsAndTaggedPacketsPartVI moved in the merge order from #63 to #568, right after its last supplier PressureLawsAndTaggedPacketsPartV; checked as moved (the worker moves it there when it submits)
depcheck: 96 roadmaps, 415 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. The `moved:` line is expected: ORDER.txt lists this roadmap at 63, above PressureLawsAndTaggedPacketsPartV at 567.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against 6a08b506946b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Full gate (scratch clone of content at 6a08b50, the folder copied in, no additions)

```
gate PressureLawsAndTaggedPacketsPartVI: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
```

## Sources

No new source. The two works are OAI26RHE (manuscript, printed pages 244–252) and OAI26lib (formal library at commit 25d68c0). Both are in the worker's cache and both are machine-written. The locators were spot-checked this round: Definitions 3.114, 3.115, 3.116, 3.120 and 3.123, Lemmas 3.118, 3.121 and 3.122, and the paragraphs "Frequency and slope on a fine grid", "Binning and sign choices", "Uniform formulas and costs", "Reduction to bits", "Selecting one fraction" and "Two slots" sit on printed pp. 244, 245, 246, 250, 251 and 252 as cited (OAI26RHE lines 12482–12894). OAI26lib Sharp/Gate/Selector.lean (lines 20–65) states Fuel, fuel_supply, take with `32 ≤ g` and selector with `exp (-g) ≤ d.eta` and width `a+b+C*g`, as 3.12 does. No `needs-references.toml` was written.

These two texts, from one collection, are the README's only references. All the statements of 1.1–3.13 are new with them: stages, ports, rates, markers, boxes, forms, tracks, knives, the selector and recipes, and the live-game moves. Every standard fact the routes use is cited to Mathlib: 1 + x ≤ e^x, 2 < e, infima of sets of reals bounded below, density of ℝ, the triangle inequality and multiplicativity of the absolute value of ℂ, rings of integers. The rule on classical citations therefore asks for no further text.

## Filed text

| Filed section | Where | Verdict |
| --- | --- | --- |
| Preamble (scope, the prime 2, statuses, owned elsewhere, notation) | Summary, Conventions, Scope and ownership, contracts | reworded. Filed "Part V §3, §4, §8(b)" and "Part I's Notation" are cited at the ids that text has now, PressureLawsAndTaggedPacketsPartV 2.3, 2.4, 4.8(b) (the family's §N of a part in its Layer k is k.N) and PressureLawsAndTaggedPackets Conventions. Hues are written χ, the spindle is ι with the seven-axes case kept. |
| §1 Half-spaces and ceilings | 1.1 | (a) cited: PressureLawsAndTaggedPacketsPartV §2.3(f)(i)–(iii); first sentence of (d) cited: its §2.3(f)(iv); the rest reworded |
| §2 Admissible sums and ports | 1.2 | reworded; "cap(n, c) is a port" cited: PressureLawsAndTaggedPacketsPartV §2.3(e) |
| §3 Rates, slabs and markers | 1.3 | reworded |
| §4 Lines, boxes, slopes and matching | 1.4 | reworded |
| §5 Linear maps, blades, forms and doubles | 1.5 | reworded; (c) keeps a ≥ 0 and adds a ≤ r; (e) writes the hue χ; spindle axis 6 → ι, with 1.5(f) for J = {0, …, 6}, ι = 6 |
| §6 Hues and tracks | 1.6 | reworded (hue written χ) |
| §7 Knives and the selector kernel | 2.7 | reworded; 2.7(e) for the seven axes |
| §8 Recipes | 2.8 | reworded; 2.8(d) for the seven axes |
| §9 Integer signals: cuts, scatters, bins | 3.9 | reworded |
| §10 The selector on small integer signals | 3.10 | reworded (the parameter p renamed q, p being a point); 3.10(b) for the seven axes |
| §11 Widths and digits | 3.11 | reworded; modes read for every field, as filed ("Let K be a field"), with the reading stated in the paragraph *Modes of a field*; Bound named |
| §12 Fuel; one cut and the binary selector | 3.12 | reworded; (b) and (c) as filed (g ≥ 32); (b′) and (d) added beside them |
| §13 Cut words | 3.13 | reworded; (b) as filed (g ≥ 32); (b′) added beside it |
| Why it matters (end goal) | Summary, first two sentences | reworded |

No section is NOT CARRIED. No `corrected:` row exists in the package's reports.

## Beyond the filed text

- The general spindle ι beside the filed axis 6, with the clauses 1.5(f), 2.7(e), 2.8(d), 3.10(b) and 3.12(d) stating the seven-axes case; 3.12(b′) and 3.13(b′) for every g ≥ 1; the bound a ≤ r in 1.5(c); the name Bound in 3.11.
- The Conventions bullets *Fields* and *The parts of the family cited here*, the paragraph *Modes of a field* of 3.11, the Checks and Examples of every layer, the comparison of 2.7 with bilinear Fourier multipliers (DispersiveHarmonicAnalysis §2.2, not used), the Downstream consumers and the supplier contracts.

## Doubts about the filed text

- None about the truth of a statement. One point concerns the supplier, not the filed text: the filed §11 takes modes for any field, but Part V's accepted design states its 4.8(b) for number fields. 3.11 carries the filed generality and says where the reading belongs. If Part V's package states 4.8(b) for every field, the paragraph *Modes of a field* reduces to a citation.

## For the worker and the human reviewers

- Order: PressureLawsAndTaggedPacketsPartVI must move after PressureLawsAndTaggedPacketsPartV (the `moved:` line).
- The bare citation form of Part V on the *Needs:* lines and in the Dependencies should be signed again once Part V is on main.
- C02's request to add PressureLawsAndTaggedPacketsPartV §2.4 to the plan's prerequisites of 3.11 was not applied to `design/plan.json`, which this lane does not edit. The README carries it.

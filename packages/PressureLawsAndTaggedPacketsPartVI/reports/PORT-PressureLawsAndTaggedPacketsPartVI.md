# PORT-PressureLawsAndTaggedPacketsPartVI

- Branch: `roadmap/pressure-laws-and-tagged-packets-part-vi`, from main at `5006ff2`.
- Head commit: `513beadd1` — "PressureLawsAndTaggedPacketsPartVI: roadmap (README, Suggested.lean, metadata)".
- Files: `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVI/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder changed, and there are no supplier additions (`additions.json` is `{"additions": []}`).

## Build

`lake build TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVI.Suggested`:

```
✔ [3993/3994] Built TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVI.Suggested (2.0s)
Build completed successfully (3994 jobs).
```

There are 0 warnings. The file declares nothing, so it has no `sorry` either.

## Gate

```
gate PressureLawsAndTaggedPacketsPartVI: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
```

**Dependency check** (full output):

```
depcheck: 106 roadmaps, 481 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. The merge order lists PressureLawsAndTaggedPacketsPartV at line 567, directly above this roadmap at line 568.

**Section check** (full output):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Fingerprints.** `check_fingerprint_changes.py --base origin/main` reports 0 changed sections of 0 roadmaps. This is a new roadmap, so no fingerprint-change file is needed.

- The run with `--base main` reported 30493 changed sections. That count is spurious: this worktree has no local `main` ref.
- That run left `.github/scripts/__pycache__/`. I deleted it; it is not committed.

## Draft pull request body

PressureLawsAndTaggedPacketsPartVI serves three results:
- every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

The formal assemblies of a machine-written collection reach these from named inputs. They rest on the packet estimates of the family PressureLawsAndTaggedPackets. The family's gate step is stated in PressureLawsAndTaggedPacketsPartV and proved by a calculus at the prime 2, which this part begins and PressureLawsAndTaggedPacketsPartVII–X complete.

This roadmap builds the first piece of that calculus.
- **The laws of one stage.** A stage is a commutative algebra over a field on which a scene acts by projections onto cells, with slices and high cuts along tripod lines. Its laws cover half-spaces and ceilings, ports, rates and markers, boxes and slopes, bilinear forms with their double expansions over pairs of slices, and hues and tracks.
- **The binary selector of a knife (t, η).** This is a form that keeps a product where its first factor carries more than the share t + η of the rate, and kills it below t − η. Its theorem: recipes of scatters, bins and slope cuts on the spindle axis realise it.
- **Moves in a live game.** These are cuts, scatters and bins of integer signals; the selector on small integer signals; widths and digit expansions in the wide and focus modes of a field; fuel; and the selector move and the reading of cut words, each with explicit cost and width.

`Suggested.lean` states nothing. Every headline needs the stages of PressureLawsAndTaggedPacketsPartV, which neither pinned library has, and its docstring says so.

## Dependencies that are still pull requests

- **PressureLawsAndTaggedPackets** is an open pull request adding a new roadmap. This roadmap cites its §1.1 and its Conventions (Arch K) on *Needs:* lines and in prose, and its §§2.10 and 5.1 only to separate homonyms.
- **PressureLawsAndTaggedPacketsPartV** is not a pull request yet. It is an accepted design on the board (`packages/PressureLawsAndTaggedPacketsPartV/design/README.md`), with no package README, and is earlier in the merge order. This roadmap cites its 2.3, 2.4 and 4.8 (prose also names 2.3(a)–(f), 2.4(a)–(c), 3.6(a) and 4.8(b)).

## What moved from the Lean to the README

Nothing moved. `Suggested.lean` is the package's file, unchanged.
- It declares nothing. Each of the four headlines needs a stage of PressureLawsAndTaggedPacketsPartV. Those are the four from the Summary: locating a rate (1.3(c)), the three regimes of the selector (2.7(c)), recipes realise the selector (2.8(b)) and the selector move (3.12(c)).
- Neither Mathlib nor Tau Ceti at the pins has stages. The only `Stage` structures in pinned Tau Ceti are private helpers in homological algebra, model theory and descriptive set theory, plus the CW-tower `Stage`.
- A stage bundles a scene action, tripods, admissible sums, slices and high cuts with about twenty laws. Encoding it would be a long ad hoc definition of an object Part V owns, not a "simple definition".
- The docstring names each headline and what it lacks.
- Its one import, `Mathlib.Analysis.SpecialFunctions.Exp`, exists at the pin, and the file builds.
- With no declaration, the `#check @name` binder comparison has no rows.

I also checked the Mathlib names the README consumes. I put 23 `#check`s under a temporary `import Mathlib` header into `Suggested.lean`, built it with the brief's command, and restored the file byte for byte. All 23 exist at the pin, with the hypotheses the README states:
- `Real.exp`, `Real.add_one_le_exp`, `Real.one_sub_le_exp_neg`, `Real.exp_one_gt_two`;
- `sInf` on ℝ, `csInf_le`, `exists_lt_of_csInf_lt` (both in `Order/ConditionallyCompleteLattice/Basic.lean`, through `to_dual`), `exists_between`;
- `Finset.Ico`, `Int.card_Ico` (`(Finset.Ico a b).card = (b − a).toNat`), `Finset.sum_insert`, `Finset.abs_sum_le_sum_abs`;
- `Nat.ceil`, `Nat.le_ceil`;
- `Filter.atTop`, `Filter.eventually_all` (`[Finite ι]`), `Filter.eventually_ge_atTop`;
- `NumberField.RingOfIntegers` (`[Field K]` only), `IsGalois`, `NumberField.IsTotallyComplex`;
- `norm_mul`, `norm_add_le`, `norm_sum_le`.

## Changes made in the port

The package README was already in the upstream order:
1. Summary;
2. How to read the build;
3. Conventions;
4. Layers 1–3, each ending with Examples and Dependencies;
5. Downstream consumers;
6. Scope and ownership;
7. Exact supplier contracts;
8. References.

No reordering was needed. The upstream read led to two fixes, both in the opening; no statement, `*Needs:*` line, Dependencies paragraph, contract or id changed.

1. **Summary, first sentence.** "the formal assemblies of the source collection" now reads "the formal assemblies of a machine-written collection of manuscripts and Lean proofs". A reader coming to it cold has no referent for "the source collection". The Conventions already say both sources are machine-written, so this adds no claim.
2. **The guide paragraph.** "Layer 1 … Layer 3 …" moved from the end of the Summary to the head of `## How to read the build`, which directly follows the overview, as the brief allows for a long guide. It now reads "Layer 1 below …". This brings the Summary from 549 to 508 words, near the brief's ~500 for a long roadmap. The guide's content is unchanged.

`metadata.toml` is unchanged: `topic = "math.NT"` and `core = true`. The roadmap builds algebra (commuting projections, bilinear forms, rings of integers) for a number-theoretic programme, so it is core. The roadmaps on main in the same area (TateShafarevichFiniteness) carry the same two lines.

## Supplier replacements and duplication removals

None. The sweep was by object, on main and at the heads of the open roadmap pull requests (the `roadmaps grep` index of 472, later 474, heads), and in the board's packages:

| object | where found | verdict |
| --- | --- | --- |
| "binary selector", "cut word", "live game", `Cuts_d`, `select_(N`, `Fuel(z` | only PressureLawsAndTaggedPacketsPartIX (open) and its board package | Part IX cites this roadmap at 1.3(d), 1.6, 2.7, 3.11, 3.11(a), 3.12, 3.12(c), 3.13, 3.13(b), all of which exist here with that subject |
| "Hardy port", "high cut", `Width(z` | nowhere else | owned here |
| "tandem law", "spindle" | PressureLawsAndTaggedPacketsPartIII (open), in its own signal models; RankGapsOnThickCrosses (open), a "spindle" position of a warp | no shared object |
| "admissible sum", "knife", "slope cut" | aggregate pull requests and main, unrelated senses (jackknife, Coleman slope cutoffs, HN slopes) | no shared object |
| "blade", "Like_", "track T" in the board packages | only this package; unrelated texts for "Like_"/"track T" | no shared object |
| stages, tripods, knives, high cuts in pinned Tau Ceti | private `Stage` helpers and CW towers only | no match |

**Ownership.**
- PressureLawsAndTaggedPacketsPartV's accepted design hands "the calculus on one stage" and "the calculus at the prime 2 (fuel, the selector, …)" to this roadmap in its Scope.
- Part V owns stages, ports, Mark, Slope, hues, games, modes for a number field, Digits and DigitSupply. This roadmap cites all of them and restates none.
- PressureLawsAndTaggedPackets owns scenes, frames and cells, and Arch K.
- DispersiveHarmonicAnalysis §2.2 (on main) is named in prose for comparison only.

The overlap report lists no other pull request that changes this roadmap, no dropped id and no second copy. No notion was moved down from a later roadmap.

## Unresolved

- **The Part V citations have no section sign.** On the *Needs:* lines and in the Dependencies paragraphs they read `PressureLawsAndTaggedPacketsPartV 2.3` (and `2.4`, `4.8`).
  - I tested the signed form on the folder, then restored it. The section check gives 16 blocking lines of the form `UNRESOLVED: … PressureLawsAndTaggedPacketsPartV §2.3: no roadmap has that name`, because Part V is neither on main nor a pull request. The bare form gives 0 findings, and the dependency check keeps the edge.
  - This roadmap has no section numbered 2.3, 2.4 or 4.8, so the tools cannot read a bare id as its own.
  - The accepted review settled this finding as not actionable until Part V can be read. Once Part V is a pull request or on main, the 32 occurrences should be signed `PressureLawsAndTaggedPacketsPartV §2.3` (one mechanical substitution).
- **`roadmaps resolve` lead.** It reports one: "39: PressureLawsAndTaggedPacketsPartV §2.3: no roadmap … on main or in an open pull request". The section exists in Part V's accepted design; the lead is the same sequencing point.
- **Merge order.** This roadmap must not merge before PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPackets.

## Supplier citations

Part V was read at its accepted design on the board. PressureLawsAndTaggedPackets was read at the head of its open pull request. DispersiveHarmonicAnalysis was read on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes, "Scenes, frames and cells" | yes: cells are the smallest family closed under cuts U ∩ {⟨x, ·⟩ < c} (x ≠ 0, c ≠ 0 when 0 ∈ U), so a half-space with nonzero bound is a cell; "the intersection of two cells is a cell" | |
| 1.1–1.6, 2.7, 2.8, 3.13 | PressureLawsAndTaggedPacketsPartV 2.3 | yes, "Tripods, normals and stages" | yes: (a) tripods; (b) normals, actions, cut, below, ceiling; (c) lines, −l, compatible lines, tilts; (d) stages; (e) ports, cap, Ge, Le, rates, points, Mark, Slope, rooted, hues; (f)(i)–(iv), the split, equal cuts of equivalent normals, commuting cuts, tilts and sites, as 1.1(a) and 1.1(d) recall them | bare form |
| 3.9–3.13 | PressureLawsAndTaggedPacketsPartV 2.4 | yes, "Watches and games" | yes: (a) watches with positive and rooted values, games, Win, Get, integer signals, Slope_e; (b) live games; (c) rules | bare form |
| 3.11, 3.12 | PressureLawsAndTaggedPacketsPartV 4.8 | yes, "The three premises" | yes for a number field: (b) modes, admissible values, active embeddings, Digits, digitizes, and DigitSupply (for every H ≥ 1 some D ≥ 1, uniform over Galois totally complex K in focus modes; D′ depending on K in the wide mode). 3.11 states the definitions for every field and says where that belongs | bare form |
| Conventions (prose) | PressureLawsAndTaggedPackets Conventions; §2.10; §5.1 | yes | Arch K = ring maps K → ℂ; Gates(κ, C, D); Hue_K(c) | the last two only to separate homonyms |
| 2.7 (prose) | DispersiveHarmonicAnalysis §2.2 | yes, "Bilinear Fourier multipliers and the Coifman–Meyer theorem" | comparison only | not a need |

## Adversarial pass

I recomputed the values below in this port, with a scratch Python session for the numerics. Earlier rounds covered the same statements; this table is my own.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, marker witness | x of rate 2 in Mark(l, 3), t = 1 | k₁ = 2, k₂ ≤ −3: 1·2 + k₂ ≤ −1 ≤ 0, so high(l, 1)x = x; for −l, −3 < (−1)·2 = −2, so high(−l, −1)x = 0; sum x | agrees with high(l, 1) + high(−l, −1) = id | none |
| 1.1(b) clash, 1.1(c) clash | point action over ℚ, x = 1, c = d = 0 | (b): d ≤ −c makes x below (−n, −c), while cut_(−n)(−c)x = 0, so x = 0; (c): 1 lies under (n, 0) and (−n, 0) with c + d = 0 and 1 ≠ 0 | (c) needs c + d < 0, as stated | none |
| 1.1(c) products, mixing | b > c + d; t = −1 | t ∈ (c, b − d), s ∈ (d, b − t) give t + s < b; mixing: d < (b − a + d)/(t + 1) iff td < b − a. At t = −1, 1 lies under ((G, v), 0) and ((G, w), 1) but not under ((G, v − w), −1) | holds for t ≥ 0 and fails at t = −1, as the Check says | none |
| 1.1(e) | d ≥ c and d < c | (d, 1) = (c, 1) + (d − c)(1, 0) gives b + (d − c)t; (d, 1) = (c, 1) + (c − d)(−1, 0) gives b + (c − d)(−t) = b + (d − c)t | the same bound | none |
| 1.2(c) | c + d = 0; ℤ ⊂ ℚ in the point stage | under(n, 0) = A, so the product law is trivial; 1/2·1 ∉ ℤ, so not scalar, hence not an ideal | Checks true | none |
| 1.3(a) | d < c; c = 0 | Le(d) ∩ Ge(c): under (h, d) and (−h, −c), d − c < 0, so 0; Lt(0) = A ⊄ Le(0) when a nonzero element of positive rate exists | as stated | none |
| 1.3(c) (headline) | A = 0; S = {c : s_i x ∈ Le(c) ∀x}; point stage, a = b = 0 | abs(b) + 1 ∉ S would give abs(b) + 1 ≤ b, impossible; r = inf S ≥ a; for d > −r a nonzero c ∈ (−d, r) is not in S, so s_i x ∈ Ge(c), which is below (−h, d). Point stage: s(1) = 1 ∈ Ge(0) ∩ Le(0) gives rate 0 | holds | none |
| 1.3(d) | a = 0; s_p(1) | above(0) is the cut at bound 0, not a cell, so "Lt(b) if a ≠ 0"; s_p(1) has rates 0 and r_p > 0, so it is 0 | as stated | none |
| 1.3(e) | Mark(l, a) ∩ Mark(−l, b), a + b > 0 | under (tilt_l(0), −a) and (−tilt_l(0), −b), −a − b < 0, so 0 | as stated | none |
| 1.4(a), 2.7 lines | l = (α; 0, 1); all u, v on ι | other(l) = (α; 1, 2); meet(l, true) = (α; 0, 2); line = (0,1), (0,2), (1,2), (1,0); south = (1,2), (2,1), (2,0), (0,2); first rays of −line: 1, 2, 2, 0 = first rays of south; with north, all six lines | Checks and the Example true | none |
| 1.4(c) box flip; Check "A box needs a ≤ b" | b = 1 < c = 2 < a = 3, r = 1 | box(−l, −b, −a) = (id − high(l, b)) − (id − high(l, a)) = box(l, a, b); high(l, 1)x = x, high(l, 3)x = 0, box(l, 3, 1)x = −x; wrong order: Mark(l, 3) ∩ Mark(−l, −1) = {0} ∌ −x | Check separates the two versions | none |
| 1.5(c) | bounds 0 and r in 1.3(c) | nonzero s_i x ∈ Ge(0) ∩ Le(c) gives 0 ≤ c; z ∈ Ge(c) ∩ Le(r), z ≠ 0, gives c ≤ r; so 0 ≤ a ≤ r, and joins give a + b = r | holds | none |
| 1.5(e) | joined pair (a, b), a + b = r_p | a > 0: (i, a) is a point and s_i x ∈ χ; a = 0: b = r_p > 0 and s_j y ∈ χ; the product lies in the ideal χ | holds | none |
| 1.6 | hue track; T(k, r) = Ge(r); ε < 0 | A·T(k, r) = T(0, 0)·T(k, r) ⊆ T(k, r); Ge(r) is a track only if Ge(0) = A; empty window | Checks true | none |
| 2.7(a) grid | η = 0.01, 0.49 | e^(0.00125) = 1.0012508 ≤ 1.0025; e^(0.06125) = 1.0631647 ≤ 1.1225; (1 + η/4)(1 − η/8) = 1 + η/8 − η²/32 ≥ 1 for η ≤ 4 | holds | none |
| 2.7(a) thresholds | (1/2, 1/4), r = 1, k = j = 0 and (3, −2); 200000 random knives with k, j ∈ [−40, 40], r ∈ (0.01, 10) | g_1 = 1.0317434; top 0.4920641 > margin 0.4375; bottom −0.4920641 < 0; threshold(3, −2) = 0.0794360 < 0.8237139 − 0.2423083 = 0.5814055; 0 failures of either inequality or of g_1 ≤ 1 + η/4; at a = t·r: 0.5 − 0.5158717 = −0.0158717 < 0 | holds with t ± η, fails with t | none |
| 2.7(c) (headline) | a = hi(r), a = lo(r); x = 1 | a = c is decided by the slice into Lt(c) or Gt(c), so the closed overlaps of the three cases agree; 1 has rate 0 < lo(r), so the selector is 0 | holds | none |
| 2.7(d) unit | y = 1 on a joined pair | s_j 1 ≠ 0 has rates b and 0, so b = 0 and a = r_p > hi(r_p): top case; select(1, 1) = s_p(1) = 0 = select(1, y) | consistent | none |
| 2.8(b) (headline) | n = 0; the three cases | n = 0 forces x = y = 0 and Cuts_d(0, 0, 0); top: product ∈ Mark(line, g_k a − g_(m+1) b), above threshold·r, so gates are id; bottom: Mark(−line, g_m b − g_(k+1) a), gates 0; middle: b ≥ r − hi(r) > 0, so both slices are points | holds for N ≥ n | none |
| 2.8(c) | one-point index sets, a = 2, b = 3 | Cuts_d(2x, 3y, 6z) from Cuts_d(x, y, z) | Check true | none |
| 3.9(a) | characteristic 2, 3, 5, 0; value 2 | 2 is the image of 0, of −1, of 2 or −3 (abs ≥ 2), of 2; 2 ≤ e | + 1 is needed in characteristic 0 and ≥ 5 | none |
| 3.9(b), (d) | ε = e^(−32g); a = 0, b = 2 | −(−t + ε) = t − ε < t < t + ε; f_0 = x − y_1, f_1 = y_1, sum x; b − a − 1 = 1 cut; 64g + 1 ≤ 65g | holds | none |
| 3.10 (q = 32) | q = 32, corner knife | e^96/8 = 6.154·10⁴⁰ > 102400; 4e^128 ≤ e^160; binds 33 ≤ 64, 34 ≤ 63, 35 ≤ 2878, 36 ≤ 2878, 36 ≤ 31998; size 25600002 ≤ 32000000; e^(−32) = 1.266·10⁻¹⁴ ≤ 0.01 | holds | none |
| 3.11 Digits Check | wide mode, S = {0, 1, 2, 3}, w = log 3 | b_0 + 2b_1 gives 0, 1, 2, 3; Σe^(−κ) = 1/2 + 1/2 = 1; 1·2^H + 2·2^H = 3·2^H ≤ 3e^D iff D ≥ H log 2; combination width H log 2 + log 3 + b = log(3e^(b + H log 2)) | holds | none |
| 3.11 modes | 1/2 in focus(σ) and in wide; 𝔽_p(T) | abs(σ(1/2)) = e^(−log 2), 1/2 ∈ O_K[1/2] \ O_K; Arch 𝔽_p(T) = ∅, so the constant 2 has width 0 in the wide mode | Checks true | none |
| 3.12(b), (b′), (c) (headline (c)) | g = 1, 2, 32; C = 10⁶ + D | (b′): 32(g + κ) ≤ 32g + 10⁶κ and D + 32g ≤ Cg at g = 1; (c): width D + a + D + b + 10⁶g ≤ a + b + Cg iff 2D ≤ Dg, true from g = 2, false at g = 1 | holds | none |
| 3.12(a) | Part V's DigitSupply at H = 10⁶ | gives D₀ ≥ 1 for focus modes and D′ ≥ 1 per K for the wide mode, so C = 10⁶ + D₀ and C′ = 10⁶ + D′ | as filed: an implication from the proposition DigitSupply, which PressureLawsAndTaggedPacketsPartX proves | none |
| 3.13(b) | g ∈ {1, 2, 32}, lengths 1–5 | (g + u + 2)u + (g + v + 2)v ≤ (g + u + v + 1)(u + v) in all 75 cases; equality at u = v = 1 (70 = 70 at g = 32); box: a + C(g + 1) + 1 ≤ a + C(g + 2) as C ≥ 1 | holds | none |

No instance falsified a statement, and no Check contradicts a statement of its section.

## Filed text

| Filed section | Where | Verdict |
| --- | --- | --- |
| Preamble (scope, the prime 2, statuses, owned elsewhere, notation) | Summary, Conventions, Scope and ownership, Exact supplier contracts | reworded, as in the package. Filed "Part V §3, §4, §8(b)" and "Part I's Notation" follow that text to the ids it has now: PressureLawsAndTaggedPacketsPartV 2.3, 2.4, 4.8(b) and PressureLawsAndTaggedPackets Conventions. Hues are written χ, and the spindle is ι with the seven-axes case kept. |
| §1 Half-spaces and ceilings | 1.1 | (a) cited: PressureLawsAndTaggedPacketsPartV §2.3(f)(i)–(iii); first sentence of (d) cited: PressureLawsAndTaggedPacketsPartV §2.3(f)(iv); the rest reworded |
| §2 Admissible sums and ports | 1.2 | reworded; "cap(n, c) is a port" cited: PressureLawsAndTaggedPacketsPartV §2.3(e) |
| §3 Rates, slabs and markers | 1.3 | reworded |
| §4 Lines, boxes, slopes and matching | 1.4 | reworded |
| §5 Linear maps, blades, forms and doubles | 1.5 | reworded; (a) gains e_(G,U), below, above and slab among the linear maps, with the filed list kept; (c) keeps a ≥ 0 and adds a ≤ r; (f) is the seven-axes case |
| §6 Hues and tracks | 1.6 | reworded (the hue is written χ) |
| §7 Knives and the selector kernel | 2.7 | reworded; (e) is the seven-axes case |
| §8 Recipes | 2.8 | reworded; (d) is the seven-axes case |
| §9 Integer signals: cuts, scatters and bins | 3.9 | reworded; the statement of (d) as filed, its route with the b − a − 1 cuts that are used |
| §10 The selector on small integer signals | 3.10 | reworded (the parameter p is written q, p being a point); (b) is the seven-axes case |
| §11 Widths and digits | 3.11 | reworded; the modes are taken for every field, as filed ("Let K be a field"), and written out in the paragraph *Modes of a field* with the citation of PressureLawsAndTaggedPacketsPartV §4.8(b) kept for a number field; Bound is named |
| §12 Fuel; one cut and the binary selector | 3.12 | reworded; (b) and (c) as filed (g ≥ 32); (b′) and (d) beside them |
| §13 Cut words | 3.13 | reworded; (b) as filed (g ≥ 32); (b′) beside it |
| Why it matters (end goal) | Summary, first two sentences | reworded; this port changes only "the source collection" to "a machine-written collection of manuscripts and Lean proofs" |

No section is NOT CARRIED. No `corrected:` row exists in the package's reports. The statuses are T1 as filed.

## Beyond the filed text

All of these were in the accepted package; the port adds none.
- The general spindle ι beside the filed axis 6, with the seven-axes clauses 1.5(f), 2.7(e), 2.8(d), 3.10(b) and 3.12(d).
- 3.12(b′) and 3.13(b′) for every g ≥ 1.
- The bound a ≤ r in 1.5(c), and the linearity of e_(G,U), below, above and slab in 1.5(a).
- The name Bound in 3.11.
- The Conventions bullets *Fields* and *The parts of the family cited here*, and the paragraph *Modes of a field* of 3.11.
- The Checks and Examples of every layer.
- The comparison of 2.7 with bilinear Fourier multipliers (DispersiveHarmonicAnalysis §2.2, not used).
- The Downstream consumers and the supplier contracts.

## Doubts about the filed text

- **Modes for every field.** The filed §11 takes modes for any field ("Let K be a field, z a mode (Part V §8(b))"). Part V's accepted design states 4.8(b) for a number field only.
  - 3.11 keeps the filed generality, states the definitions for every field (O_K the integral closure of ℤ in K), and says that this belongs with PressureLawsAndTaggedPacketsPartV §4.8(b).
  - If Part V's package states 4.8(b) for every field, the paragraph reduces to a citation.
  - Part V is not a roadmap of the repository yet, so no supplier addition was possible.
  - This doubt is about the supplier, not about the truth of a filed statement.
- **The formal library.** I did not open OAI26lib in this port. The statuses stay T1 as filed: the routes are written out, and I recomputed them in the table above. The accepted package review read the declarations it lists: Rates.lean `locate`, Knife.lean, Selector.lean, Zoom.lean, SmallSelector.lean `small` and CutWord.lean `read`.

## Untrusted text

None. The review comments carry an HTML comment with JSON metadata (agent, head, job). It is data and holds no instruction.


Pull request: #8419 (roadmap/pressure-laws-and-tagged-packets-part-vi at 513bead)

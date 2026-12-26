# PORT-ExtractionOfGaussianFlagsPartVI

- Branch: `roadmap/extraction-of-gaussian-flags-part-vi`, from main at `f335d03` (which already carries the supplier addition PolyaUrnsAndExchangeableSequences §1.6).
- Head commit: `fe954ad` — "ExtractionOfGaussianFlagsPartVI: roadmap (README, Suggested.lean, metadata)". It adds only `TauCetiRoadmap/ExtractionOfGaussianFlagsPartVI/{README.md,Suggested.lean,metadata.toml}`.
- Build (`lake build TauCetiRoadmap.ExtractionOfGaussianFlagsPartVI.Suggested`, on the committed file): `Build completed successfully (2018 jobs).` One warning: `Suggested.lean:66:8: declaration uses 'sorry'` (`mean_sq_floor_sub_ramp_le`). No other warning.
- Gate (`gate … ExtractionOfGaussianFlagsPartVI --base origin/main --supplier-gaps add`, on the committed branch): `gate ExtractionOfGaussianFlagsPartVI: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`, with the note that citations of ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV are read at the heads of their open pull requests (#9330 at 33b19a5, #9337 at 82f4fb3).

## Draft pull request body

This roadmap serves three arithmetic results that a machine-written source collection proves from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Those proofs pass through the flux theorem of VerticalFluxReductionPartII and the vertical flux reduction of VerticalFluxReductionPartIII, which takes the extraction theorem for Gaussian flags as one of its two inputs. ExtractionOfGaussianFlags states that theorem and ExtractionOfGaussianFlagsPartIV proves its first half. This last part proves the second half: from the three fields of an object (a located cube, exact prefix sums of integral flags, and a vertical carry into objects satisfying the recipient) it builds a ray certificate, and it then composes the two halves into the theorem. The route has five layers. It first grades the stock of a located cube by shifted bins and rounds it to integral rays, averaging the hard rounding over equally spaced grid shifts and comparing it with a soft rounding. It then assembles families of opposed integral rays indexed by token names and reads off their first statistics. It chooses a band of positive variance on a probe bank, and transports the family by slicing, random 0/1 maps and the vertical carry. Finally it replaces the summands by Gaussians one at a time, carrying the variance still to come in a blurred squared-hinge test. `Suggested.lean` states the one headline that lives over ℝ: rounding averaged over shifted grids, for every integer S ≥ 1 and every nondecreasing 1-Lipschitz c, a mean-square bound of (c(⌊a⌋ + 1) − c(⌊a⌋))/S ≤ 1/S. The second half and the extraction theorem are named in its docstring as not statable at the pins, because the carriers of the HyperfiniteLengthCategories family (scales, residue fields, length categories and flags) are in neither library.

## Dependencies that are still pull requests or not yet roadmaps

- Open roadmap pull requests this roadmap cites as suppliers: **ExtractionOfGaussianFlags** (§§1.2 and 2.4–2.8) and **ExtractionOfGaussianFlagsPartIV** (§§1.1 and 6.20). The section check reads both at their open heads, and every cited id resolves there.
- Suppliers with no folder on main and no open pull request, cited as filed: the **HyperfiniteLengthCategories** family (HyperfiniteLengthCategories and its Parts II, III, IV and VI; designs on the board, earlier in the merge order) and **ExtractionOfGaussianFlagsPartV** (only a filed text and a triage on the board, and no line in the merge order). See "Unresolved".
- On main: PolyaUrnsAndExchangeableSequences (§1.6, the addition on this branch's base commit), cited for comparison only.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form. It has one module docstring that names the not-statable headlines 5.16(c) and 5.17 and the carriers they lack, one `def` with a real body (`ramp`), and one sorried headline (`mean_sq_floor_sub_ramp_le`, README 2.5(f)). It has no padding, no sorry'd data, no `set_option`, and its imports are minimal. The file is unchanged.

Mechanical signature check: I temporarily appended `#check @…ramp`, `#check @…mean_sq_floor_sub_ramp_le` and `#min_imports` to the file, built it once with the brief's build command, and then restored it. The elaborated types are `ℕ → ℝ → ℝ` and `∀ (S : ℕ), 1 ≤ S → ∀ (c : ℝ → ℝ), Monotone c → (∀ x y, x ≤ y → c y - c x ≤ y - x) → ∀ (a : ℝ), (↑S)⁻¹ * ∑ k ∈ Finset.range S, (c ↑⌊a + ↑k / ↑S⌋ - c (ramp S (a + ↑k / ↑S))) ^ 2 ≤ (c (↑⌊a⌋ + 1) - c ↑⌊a⌋) / ↑S`. Every hypothesis of README 2.5(f) is a binder, and the generality matches the README. `#min_imports` printed "Imports are minimal." Nothing changed.

## Supplier replacements and duplication removals

None needed, and nothing was deleted. Checked:

- Library near-matches. Loogle and LeanSearch give rounding lemmas (`round_eq`, `abs_sub_round`, …), and none of them is the averaged mean-square bound or the soft rounding `ramp`. The package review also confirmed that `Notch.pay` of the collection's library is the special case c = chop, S = skips, and that this case is not in Mathlib or Tau Ceti at the pins.
- The duplication sweep (`roadmaps grep`, on main and the open heads, by object) covered "stochastic rounding", "dither", "shifted grid", "soft rounding", "prediction identity", "finitely exchangeable", "located cube", "ray certificate", "variance band", "Lindeberg" and "squared hinge".
  - The family's own roadmaps (#9330, #9337, and #9380 for ExtractionOfGaussianFlagsPartIII) own their sections and cite this one for 5.16(c) and 5.17.
  - FloatingPointArithmetic puts stochastic rounding outside its scope, in its section "Beyond this roadmap", line 608 on main.
  - MartingaleCentralLimitTheorem (on main) is the asymptotic McLeish / Lindeberg–Feller theorem for martingale arrays. It is not a finite one-step replacement inequality, so the comparison in 4.13 stays as it is (RandomMatrices §2.5 for independent coordinates).
  - StatisticalLearningTheory uses "squared hinge" for a loss function, a different object.
  - No second owner was found for anything 1.1–5.17 owns.
- The Polya addition: Tau Ceti's `ExchangeableFamily.isRelativeCondExp_sampleMean` conditions on the sample mean alone, which is the k = 0 case. It is not the block-symmetric identity, so §1.6 stays as the cited statement.

## Changes made in the port (each a small correction or a non-blocking review remark)

1. **Summary, first two sentences.** "Those proofs reach it" became "reach them", since three results are named. The chain now names the flux theorem of VerticalFluxReductionPartII in front of the reduction of VerticalFluxReductionPartIII, as the package's Downstream consumers already said. I checked this against the board texts: VerticalFluxReductionPartII's filed text routes its flux theorem through its Part III §18, and that section uses the extraction theorem. No new claim was added.
2. **REV-PKG C01, second half.** The Downstream consumers said that ExtractionOfGaussianFlagsPartV "names 5.16(c) and 5.17". That roadmap has no text yet; only its filed text names Part VI §§16(c) and 17. The entry now says what Part V supplies to 5.16(c) and 5.17: the calculus of rays, and the one-step Gaussian expansions run in 4.13–4.14. Part V got a bullet of its own, as the review suggested. (The first half of C01, on the classification of 4.13, was already applied in the package.)
3. **Conventions, Numbering.** The bullet said that "the other parts of the family and the roadmaps that use this one cite its sections by the short references §1–§17". That is no longer true: ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV, at their open heads, cite `ExtractionOfGaussianFlagsPartVI §5.16(c)` and `§5.17`. The bullet now says that the family also names this roadmap's sections by those short references, and keeps the table.
4. **Timeless Polya citations.** The phrase "the section this roadmap adds at the end of that roadmap's Layer 1" became a plain citation of PolyaUrnsAndExchangeableSequences §1.6 (at the end of its Layer 1) in the classification of 4.12, in Scope and ownership, and in the supplier contract. The Summary says that roadmap "states" the identity, not that it "receives" it. Once merged, the addition is part of that roadmap, and "adds" would read as narrative.
5. **REV-PKG N01, the format note on signs: not applied, on purpose.** The needs lines and Dependencies cite the HyperfiniteLengthCategories family and ExtractionOfGaussianFlagsPartV as `Name 2.4`, with no section sign. ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV are signed. I probed a scratch copy with every such citation signed: the section check then gives `sections: 95 finding(s)`, all of the form `UNRESOLVED: … HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name`, which blocks. On the README as committed it gives 0 findings, and the package's edge test showed that the unsigned ids are read as those roadmaps' ids and not as this roadmap's own. The review itself says the signed form applies "once those roadmaps have folders in the tree". When they do, sign them.

## Unresolved

- **ExtractionOfGaussianFlagsPartV is not a roadmap yet.** 52 citations on the needs lines of all five layers point into it (its sections 1.4, 2.5, 2.9, 3.10–3.14, 3.16–3.23 and 4.24, with clause letters). It has a filed text and a triage on the board, no design, no folder, and no line in the merge order. The dependency check does not see it, so this edge is not enforced. The FIX-RT round 1 report marked this "not actionable in this package", and the package review left it to the humans who approve. This port does not change it. This roadmap cannot merge meaningfully before Part V exists with these ids. Part V should be designed with the ids and clause letters cited here; the review's "Questions for the author" lists them.
- **The HyperfiniteLengthCategories family** (the base and Parts II, III, IV and VI) exists only as designs on the board. These roadmaps are earlier in the merge order, so citing them is allowed, but they have no folders. Their citations are unsigned (see change 5), and the section check does not resolve them.
- **Merge order.** This roadmap must follow ExtractionOfGaussianFlags (#9330) and ExtractionOfGaussianFlagsPartIV (#9337), and the not-yet-filed roadmaps above.

## Dependency check

```
depcheck: 168 roadmaps, 951 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. (The same check on the package's README gives the same counts, so the port added no edge.)

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); ExtractionOfGaussianFlagsPartIV (#9337 at 82f4fb3)
sections: 0 finding(s) against c4568638a495 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Supplier citations checked in this port

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.17, 5.15, 5.16, 3.8, 1.2, 4.14 | ExtractionOfGaussianFlags §2.6 | yes, #9330 head | yes: σ, ray certificates (a), Output (b) (wording checked against the Summary), comparison of σ (c), testable lanes (d) | |
| 5.17, 3.10 | ExtractionOfGaussianFlags §2.5 | yes, #9330 head | yes: recipients (a); equipped (b): ledgerD ≤ G < H, vertical arrows from depth-complete objects whose windows satisfy P; no port (c): dim 1, id + id injective, a clock with q equivalent to v(ledgerD) at which Port fails | the Summary's unpacking matches |
| 5.17 | ExtractionOfGaussianFlags §2.8 | yes, #9330 head | yes: the headline statement, which names 5.16(c) and 5.17 here | |
| 1.3, 3.10, 5.16 | ExtractionOfGaussianFlags §2.7 | yes, #9330 head | yes: (f) Fields = ledgerD ≤ G, G ≤ H, Produces, Writes, Carries | |
| 2.4 | ExtractionOfGaussianFlagsPartIV §1.1 | yes, #9337 head | yes: (b) bill_g; (c) loss_g ≥ 0, the bound 16r·bill_g/ht + 2·excess(X, 0, r) + 2·excess(Y, 0, r) for ht > 0 and r ≥ 0, and the edge bound | |
| 5.17 | ExtractionOfGaussianFlagsPartIV §6.20 | yes, #9337 head | yes: equipped and no port give Fields(O, P) | |
| 4.12 (classification, prose) | PolyaUrnsAndExchangeableSequences §1.6 | yes, on main at this branch's base | yes, comparison only | no needs edge |
| 4.13 (classification, prose) | RandomMatrices §2.5 | yes, main ("Gaussian integration by parts and replacement") | comparison only | |
| 2.5 (classification, prose) | FloatingPointArithmetic, "Beyond this roadmap" | yes, main, its line 608 | comparison only | |
| all layers | HyperfiniteLengthCategories family; ExtractionOfGaussianFlagsPartV | no folder anywhere | read in the package's rounds against designs and filed texts only | see Unresolved |

Library names cited in the README and opened at the pins: Mathlib `Equiv.Perm.viaEmbedding`, `Equiv.Perm.viaEmbedding_apply`, `Equiv.Perm.viaEmbedding_apply_of_notMem` (Mathlib/GroupTheory/Perm/ViaEmbedding.lean, lines 32, 35, 39); `Int.floor`; Tau Ceti `TauCeti.Probability.ExchangeableAt` (TauCeti/Probability/Exchangeability/Basic.lean, line 43, in namespace `TauCeti.Probability`).

## Ownership against open work

I searched by object in the roadmaps on main, in the board packages of the family, and at the heads of the open roadmap pull requests (with `roadmaps grep` and `roadmaps show`). This roadmap owns 1.1–5.17, which are specific to the family's second half. The general statement it relies on that another roadmap could own, the finite prediction identity, is owned by PolyaUrnsAndExchangeableSequences §1.6, and no declaration of `Suggested.lean` reuses a roadmap's fully qualified name. The overlap report lists no other open pull request that changes this roadmap, no dropped id, and no second adder.

## Adversarial pass

Values were computed in exact rational arithmetic (Python `fractions`), except where marked (fl.) for floating point. The script is in the job's scratch directory (`scripts/adv.py`).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.5(f) and `mean_sq_floor_sub_ramp_le` (all three chains) | 3000 random: S ∈ 1..9; rational a; c ∈ {identity, constant 3, clamps to [−R, R] with R ≤ 3, random monotone piecewise-linear maps with slopes in [0, 1]} | 0 failures; largest mean/((c(⌊a⌋+1) − c(⌊a⌋))/S) = 0.978 | true, nearly sharp | none |
| 2.5 Check "soft rounding, computed" | S = 4, a = 1/2 and 9/10; S = 2, a = 3/5 and 11/10 | ramp_4(1/2) = 0; ramp_4(9/10) = 3/5 ≤ ⌊9/10 + 1/4⌋ = 1; ramp_2(3/5) = 1/5; ramp_2(11/10) = 1; mean = 1/50 ≤ 1/2 | true | none |
| `ramp` docstring: S = 1 gives the identity; S = 0 gives ⌊x⌋ + 1 | ramp_1 at all p/q with −20 ≤ p < 20, 1 ≤ q ≤ 6; ramp_0(1/2) | ramp_1(a) = a in every case; ramp_0(1/2) = 1 > 1/2 | true; the S ≥ 1 Check holds | none |
| 2.5 Check "Lipschitz bound is needed" | S = 1, c(x) = 10x, a = 9/10 | left side 81, right side 10 | the counterexample holds | none |
| 2.5(f) Lean edge case S = 0 | `(0:ℝ)⁻¹ * (empty sum) ≤ …/0` | both sides 0 | holds vacuously; excluded by `hS` anyway | none |
| 1.3 Check "gap is a square"; 1.3(b) equality in the bilinear case | 1000 random integer vectors in ℤ³ | gap − ‖X − Y + Z − W‖² = 0 and gap − d²(X + Z, Y + W) = 0 in every case; X = 1, Y = Z = W = 0 gives 1 = 1 | true | none |
| 2.7 / 3.9 Checks on peel | clip = 8; y ∈ [−40, 40] in steps of 1/10 (2000 samples) | peel_8(−16) = −12 = −3·clip/2; peel_8(16) = 12; peel_8(6) = 2 = clip/4; y² ≤ min(\|y\|, 8)² + 4·peel² fails 0 times | true | none |
| 4.13 Check "clipped square" | y = 2clip | 8·peel_clip(y)² = 18·clip² | matches the Check's t²(2/δ + 18clip²) | none |
| 4.13 Check "parameters of the curves" (fl.) | w(−1, x) = P(ξ ≥ x) at x = 0 and 1 | 1/2 and 0.158655 | decreasing, as the Check says | none |
| 3.11 Check, f = 1/J (fl.) | launch(1/J) = √(log 2) | 0.832555 | matches | none |
| 4.14 Check "one coordinate" (fl.) | htail(√(log 2), 0)² by quadrature of E max(σξ, 0)² | 0.3465736, and (log 2)/2 = 0.3465736 | matches ExtractionOfGaussianFlags §1.2(d) | none |
| 4.12 Check "some increment" | f = (0, 0, 3), n = 2 | i = 0: 3 ≤ 0 fails; i = 1: 3 ≤ 6 holds | (a) is existential, as the Check says | none |
| 1.1 Check on entr | x = 0, cap, cap + 1, −cap − 5 | entr = cap, 2cap, 2cap, 0, with val 0, cap, cap, −cap; 2cap + 1 never reached | true | none |
| 1.2 Check "direction of bankSpin" | I = {1, 2, 3}, p = (1 2 3), v = 1_{1} | at e(j, 1) via p: reads e(j, 2), value bucket(1) = δ_ℤ = stamp_e(quant v)(e(j, 1)); via p⁻¹: reads e(j, 3), value 0 | the convention is pinned | none |
| 1.2 Check "variance identity on one index" | I = {1}, v = 1, w = 0 | f·J·(launch/δ)²·δ_ℤ² = log 2 = σ(1, 0)² | true (δ_ℤ = δ) | none |
| 2.4 Check "bins symmetric" | a = −depth, n = height − 1, h = tread | b = −depth + 2·depth = depth | true | none |
| 2.5 Check "jog steps" and "opposite offsets" | k = 0, skips; generic k | jog(0) = 0, jog(skips) = 1/K, K·Δjog = 1/skips; offset sum = −center(j) | true | none |
| 3.9 Check "search for a band" | widths ≤ 1/δ² over δ_ℤ bins | total ≤ δ_ℤ/δ² = 1/δ < 1/catchMax, since δ = Q_503500000 > Q_502000000 | true | none |
| 3.10 Check "radii nest" | indices 504000000, 507000000, 507100000 → 507200000 → 507300000 → 507400000 | each sum or product is of Q_i with i below the target index, so (C1) applies | true | none |
| 5.16 Check "separation of the tilt" | res(height)/res(b*) with indices 509400000 < 509800000 | peak-negligible by (C1); b = height gives ratio 1 | true | none |
| Summary headlines vs the layers | 5.17, 5.16(c), 2.5(f) | the hypotheses match 5.17, 5.16(c) and 2.5(f) word for word, and the unpacked definitions match ExtractionOfGaussianFlags §§2.5(b)–(c) and 2.6(b) at #9330 | same generality | none |

No statement failed. Nothing was changed for the mathematics. The Context row does not apply, since the Lean file has no `variable` block and every binder is explicit.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope (six parts, headlines, layers, Lean status) | Summary; Conventions (Numbering, Standing hypothesis, Statuses and the collection's proofs) | reworded |
| What the statuses mean | Conventions, Statuses | reworded |
| Owned elsewhere; notation | Conventions (Notation from the suppliers, The family's objects); Scope and ownership; Exact supplier contracts | reworded (H.I–H.VI, Part I, IV and V carried at those roadmaps' k.N ids) |
| Conventions (precisions, constants) | Conventions, Precisions and Constants tables | same |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded |
| §4 | 2.4 | reworded |
| §5 | 2.5 | reworded; 2.5(f) added beside it (general form over ℝ) |
| §6 | 2.6 | reworded |
| §7 | 2.7 | reworded |
| §8 | 3.8 | reworded |
| §9 | 3.9 | reworded |
| §10 | 3.10 | corrected: F07 (first design round). Filed: "a glass gives a wed deck with the same box and budget 1". Now: for r ∈ ℤˢ with 0 ≤ r and r polish-moderate, a glass at peak sends a deck with Box(r) to a wed deck with Box(r) and budget 1 |
| §11 | 3.11 | reworded |
| §12 (a)–(f) | 4.12 | reworded |
| §12, addition to PolyaUrnsAndExchangeableSequences §1.2 | PolyaUrnsAndExchangeableSequences §1.6 (on main at this branch's base), cited in the classification of 4.12, Scope and ownership, and the supplier contracts | moved: statement, route and status as filed, under the next free id of that layer (Polya's own §1.2 is "Exchangeability") |
| §13 | 4.13 | corrected: F03 (first design round). Filed: "hot(a, s), slope(a, s), lamp(a, s) are the curves x ↦ htail(s, x + a), howe(s, x + a), curve(s, x + a)". Now: hot and slope for accuracy-moderate a, s; lamp for s > 0 |
| §14 | 4.14 | reworded |
| §15 | 5.15 | reworded |
| §16 | 5.16 | reworded |
| §17 | 5.17 | reworded |
| Why it matters (end goal) | Summary, first paragraph | reworded; the port names the chain through VerticalFluxReductionPartII and VerticalFluxReductionPartIII |
| Known sources | References; sources manifest | reworded |

Citations as filed: Part I, Part IV, Part V and the HyperfiniteLengthCategories parts are carried at those roadmaps' k.N ids (the Conventions bullet "The family's suppliers" gives the map). FloatingPointArithmetic and RandomMatrices §2.5 are carried as comparisons. No filed citation is refused by the dependency check or the section check. The Part V and HyperfiniteLengthCategories citations stay unsigned so that the section check does not refuse them.

## Beyond the filed text

- Port only: the Summary's chain now also names VerticalFluxReductionPartII's flux theorem. The source is the package's own Downstream consumers and VerticalFluxReductionPartII's filed text on the board.
- Port only: a Downstream consumers bullet for ExtractionOfGaussianFlagsPartV that says what it supplies.
- Everything else beyond the filed text is the package's and the design's, as their reports list: 2.5(f) and the Lean file; the Polya Lean theorem and its Checks; the Citation form bullet; the Int.floor contract.

## Doubts about the filed text

- **Part V.** The filed text makes ExtractionOfGaussianFlagsPartV the owner of the calculus of rays, and that roadmap does not exist yet (see Unresolved). The citations stay as filed.
- **Id of the addition.** The filed text says "Addition to PolyaUrnsAndExchangeableSequences §1.2". §1.2 on main is "Exchangeability", so the addition is §1.6, the next free id of that layer. This is a plain slip in the id, carried from the design.
- **Statuses.** "Proved in the collection's Lean development" is carried as filed. I did not open the collection's Lean files (openai/math at 25d68c0) in this port. The package review read 46 of the 56 files and found the named declarations as closed terms; ten files were not read (see that review's "Not verifiable").
- The doubts recorded in the design report are unchanged: the loose constant of 2.5(c), kept as filed, and the FloatingPointArithmetic locator, now checked at its line 608 on main.

## Suspicious passages

None. No file, review or fetched text contained an instruction addressed to me.


Pull request: #9390 (roadmap/extraction-of-gaussian-flags-part-vi at fe954ad)

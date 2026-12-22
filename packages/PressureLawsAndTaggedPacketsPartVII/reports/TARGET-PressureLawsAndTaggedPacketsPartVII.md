# Triage report: TARGET-PressureLawsAndTaggedPacketsPartVII (board issue #40973)

**Verdict: `part-ii`**, roadmap PressureLawsAndTaggedPacketsPartVII, Base PressureLawsAndTaggedPackets. The brief is packages/PressureLawsAndTaggedPacketsPartVII/target.md. The manifest is packages/PressureLawsAndTaggedPacketsPartVII/sources.toml: OAI26RHE and OAI26lib are both certified, with the same keys as in Parts I, II and V. No references request was needed.

## What I read

- The whole filed text (packages/PressureLawsAndTaggedPacketsPartVII/filed.md).
- The triages of the sibling parts on the board:
  - Part V, packages/PressureLawsAndTaggedPacketsPartV/target.md: G1 (supply direction), G3 (ids), G4 (Part I ids), G12 (locators);
  - Part III, which lists this part as a consumer of its §10;
  - Parts II and IV, for their Base lines.
- Part I's README on the board (packages/PressureLawsAndTaggedPackets/README.md), the same text as #7656 at head 4300cfd: Conventions, 1.10, 2.9, 2.10.
- The filed texts of the sibling targets, read as data from their board issues (read-only):
  - Part VI (#40971): §§2–3, 5–7, 11–12 in full;
  - Parts VIII (#40984), IX (#40990), X (#40992), XI (#40995) and XII (#40999): every citation of "Part VII".
- The filed texts of 69 other open targets on the board, searched by object (below).

## Consolidation and ownership

**Searches.** I used `roadmaps grep`, on main and at every open head, for:
- "power lemma", "Multiplying the order", "Example 3.119", "Lemma 3.118", "diagonal lemma", "prefix fuel", "seed transaction", "Hartley";
- `Tie.lean`, `Crown.lean`, `Prefix.lean`, `Lane.lean`, `Sharp/Gate`;
- "paraproduct", "resonant term".

**Results.**
- No owner exists of the tie, the power lemma, rows, the prefix relation, decoding or the seed transaction.
- "power lemma" hits BelyiMaps, ClassicalArithmeticCompletion and CompactGroupsPartII, each for an unrelated lemma.
- "diagonal lemma" hits the Kan–Quillen diagonal lemma (InfinityCategoryFoundations, UnstableMotivicHomotopyTheory), which is unrelated.
- "Hartley" hits only Part I (#7656) and unrelated uses (Hartley–Turull).
- `Tie.lean` and `Lane.lean` hits are other files (`ConvBackCertifiedTie.lean`, `RowSideTie.lean`, `LineHyperplane.lean`).
- "paraproduct" and "resonant term": PDE 7.3, DispersiveHarmonicAnalysis 2.2, CriticalDispersiveScattering and IncompressibleFlows. All are analytic objects with norms, and the filing names them for comparison only.
- Tau Ceti: `Analysis/Distribution/TemperedDistribution/Paraproduct.lean` is Bony's decomposition, the same analytic object. Tau Ceti has no knife, tie, crown or seed precision. Mathlib has none either.

**The comparison roadmaps the filing names exist on main at the cited ids:**
- PDE 7.3 "Paraproducts (X0.3)";
- DispersiveHarmonicAnalysis 2.2 "Bilinear Fourier multipliers and the Coifman–Meyer theorem";
- EntropyAndSourceCoding 2.1 "Prefix codes and the converse of Kraft's inequality";
- TypeTwoComputability 0.2 "Prefix codes".

**Open targets and designs.** I fetched the bodies of these board issues and grepped them for `Crown.lean`, `Gate/Tie`, `Gate/Prefix`, `Gate/Lane`, "Lemma 3.118", "power lemma" and "PressureLawsAndTaggedPacketsPartVII":
- 42327–42334, 42191–42193, 42163–42168, 41808–41812, 41706–41709, 41566–41572, 41560–41565, 41552–41559, 41546–41551, 41536–41545, 41530, 41528, 41518–41520;
- NoPatchRuleByDiagonalization IX and X (40917, 40922);
- Part V (40909).

The hits were:
- Part V (#40909), which names this part's subject as a later part (no overlap);
- ActivationOfProjectedProducts Part II and Part IV (#41536, #41538), which hit a different file (`DT/Crown.lean`) and a homonym (`tint`, which that roadmap says is its own object);
- NoPatchRuleByDiagonalization Part X (#40922), which cites "Part VII §1" of its own family, a homonym.

No open target or design plans the same theory, so the verdict is no merge and not a duplicate. Part VI (#40971, claimed) is the closest. It owns the selector that the tie is built from, and its filing names this part only as a consumer:
- "the tie of Part VII §1(a), built from two selectors";
- "(d) is used by … the ties of Part VII §1(d)";
- "(c) twice in each tie of Part VII §4";
- "Parts VII–IX build on it".

## Why part-ii

The target is Part VII of the twelve-part family whose Part I is PressureLawsAndTaggedPackets (#7656, merge order 61). It continues Part I in the same direction: Part I 2.9–2.10 state the seed gate and engines, and this part supplies the power lemma, prefix code and seed transaction that the later parts use to prove them. Parts II, III, IV and V were triaged `part-ii` with Base PressureLawsAndTaggedPackets (checked in their target.md files), and I follow that convention.

## Supply direction

- **Needs lines.** The filed Needs lines name only:
  - Part I §8 (2.9) and its Notation (Conventions);
  - Part V §§3, 4, 8(b), 8(c);
  - Part VI §§2–3, 5–7, 11–12;
  - Mathlib.

  I found no route that uses a later part.
- **Later parts in prose.** Parts VIII, IX and X appear only in Classification and Scope prose, and Part III §10 appears only as the source from which Part X builds the layers. G5 turns the forward mentions into mentions by roadmap name, with no section ids.
- **Part VI names this part only as a consumer.** Its Needs lines cite Part V and its own earlier sections, so there is no cycle.
- **The library agrees.**
  - `Tie.lean` imports `Selector.lean` (OAI26lib, Tie.lean extraction line 7).
  - `Crown.lean` imports `Track.lean` and `Tie.lean` (Crown.lean lines 7–8).
  - `Prefix.lean` imports `Crown.lean`.
  - `Lane.lean` imports `Prefix.lean` and `Sharp/Layout.lean` (Lane.lean lines 7–8). `Layout.lean` holds `tint`, which is Part V §8(c).

## The recalled statements (G1)

I compared (R1)–(R5) clause by clause with Part VI's filed §§2(b), 3(a), 3(c)–(d), 5(a)–(b), 5(d), 6(a)–(b), 7(b)–(c), 11(a) and 12(c), and with the library. They agree.

| Recall | Where Part VI has it |
| --- | --- |
| (R1), "a port containing every `s_i x` contains `x`" | §2(b) |
| (R1), the split, the commuting laws, `Lt`/`Gt` inclusions and slab laws | §3(a), (d) |
| (R1), locating a rate | §3(c) |
| (R2), the expansion over slices | §5(d), the third sentence on doubles, with the doubles of a form whose values have one rate |
| (R2), the closure laws | §5(b) |
| (R3) | §7(b)–(c) |
| (R4), likeness and tracks | §6(a)–(b) |
| (R5), the width laws | §11(a) |
| (R5), Fuel and the selector move | §12, (c) |

Restating them would plan Part VI a second time, so G1 makes them citations.

## Library locators

The filed Source lines give file lines. Each extraction line is the file line + 4, and every filed locator I checked matches.

| File | Declarations (extraction lines) |
| --- | --- |
| `Tie.lean` | `tie` 23, `Near` 27, `Near.pos` 29, `Tied` 33, `symmetric` 38, `tie_form` 41, `tie_rate` 44, `near` 50, `tie_port` 62, `tie_on` 75, `localize` 83, `on` 95, `ideal` 100, `congr` 104, `scale` 120, `split_diag` 136 (private), `diagonal` 175, `Game.tie` 218–234 |
| `Crown.lean` | `Layers` 22, `Level` 33, `lower`/`add`/`sub`/`sum` 39–46, `Pure` 57, `Pure.refl` 64, `Pure.tie` 68, `Row` 83, `Row.single` 91, `log_near` 105, `Row.double` 121, `make` 150 |
| `Prefix.lean` | `Prefix` 23, `of_rows` 36, `quiet` 53, `Decode` 67, `transfer` 75, `raise` 81, `power` 86, `unpower` 92, `recover` 107, `Prefix.decode` 138, `budget` 151, `code` 154; docstring "Writing in wide mode for simplicity" 153 |
| `Lane.lean` | `liftO` 20, `Watch.oe` 22, `Width.integer` 26, `Crown.Fuel` 34, `fuel` 43, `B` 52, `budget_ok` 55, `big` 59, `integral` 64, `tint_factor` 96, `seedPrecision` 103, `seed_big` 107, `seed_small` 110, `seed` 115 |
| `Sharp/Zoom.lean` | `Zoom.Bound` 43 (filed `SH/Zoom.lean:39–41`), after `Zoom.integral` and `Zoom.active` |
| `Sharp/Layout.lean` | `tint` 34 |
| `Width.lean` | `Width.const` 103, `Width.smul` 106 (both take `z.Bound`) |
| `Selector.lean` | `selector` 61 |

## The routes, checked

I checked every route of §§1–12 step by step against the library.

- **§1(c).** At `t = 1/2`, `lo(r) + hi(r) = r`. If `a < lo(r_p)`, then `b > hi(r_p)`; the selector values are 0 and `e_p(yx)`, so the tie is 0 by commutativity. The case `a > hi(r_p)` is symmetric.
- **§3.**
  - The diagonal split is `tie(x, x) = tie(u, u) + tie(v, v) + 2·tie(u, v)`, with `tie(u, v) ∈ Q` by §1(d) on P, P, Q.
  - `tie(u, u) ∈ Lt(2c)` and `tie(v, v) ∈ Gt(2c)` by the form property; then `below(2c)` and `above(2c)` separate them.
  - Two applications on `slab(a, b)x`. Then `e_p(y²) = tie(y, y) + 2·select(y, y)`, which lies in V by twice.
  - The nonzero slices of `y²` lie at rates in `[2a, 2b]`, which are positive.
  - strict gives `W ∋ y`, and the slab criterion gives "x lies on W".
- **§4.** `C + 2 ≤ Cg`, since `C(g − 1) ≥ 31`.
- **§6(c).**
  - `2a/r ≤ 1 + 2η`.
  - `(3/8)r ≤ a` gives `r ≤ 4a`.
  - `r ≤ 2a + 2ηr ≤ 2a + 8ηa`.
  - `log u ≤ u − 1` at `u = 2a/r` and at `u = r/(2a)`.
- **§6(d).** `4η + ε − 8ηL ≤ ε − 4ηL`, since `L ≥ 1`.
- **§7.**
  - `e^(−32) ≤ 1/8`.
  - `(1/2, e^(−g))` is a knife.
  - Cost: `4L + 2L + 1 ≤ 8L`.
  - Width: `2(Lw + (L − 1)2Cg) + 2Cg = 2Lw + (2L − 1)2Cg`.
- **§9(c).** The strong induction: `L(n + 1) + j ≥ Ln + 1 + i` for `j < i < L`, and `Ln + j ≥ Ln + 1 + i` for `j > i`.
- **§10.**
  - Cost: `4L²e^(−8g − 8 log L) = 4L^(−6)e^(−8g) ≤ e^(−g−1)`, since `7g ≥ 1 + log 4`.
  - Width slack: `16C(g + log L) + LW(g + log L − 1) + L(g + log L) ≥ log L`.
  - Prefix: `4ηL = 4L^(−7)e^(−8g) ≤ e^(−4g)`.
- **§11(b), (d).** `β ≥ 17`. `W = max(T, 0)` and `W + 1 ≤ e^W`. `tint`: `n = i` for `i < m`, and `n = i − m` otherwise.
- **§12(a).** `e^(−128)ε⁴ ≤ ε/100`.
- **§12(b).**
  - `|σ z| ≤ e^w/2` from the cube condition at σ and σ̄.
  - `e^(−33)ε ≤ 0.9Lε`.
  - `34 + log L − log ε ≤ 100 log(2L/ε)`, since `100 log 2 ≥ 34`.
  - `β(sp + log L) + 2 ≤ 100β log(2L/ε) ≤ D log(2L/ε)`, which gives `X + 2 ≤ Y`.
  - `2e^X ≤ e^(X+2)/2`, since `4 ≤ e²`.

All hold. One route uses less than its statement assumes: §§11(c) and 12(b) use only `m ≤ L` and that L is a power of 2 from `Scale(m, L, a)`. The library calls `hs.lower` and `hs.dyadic` (Lane.lean line 76), and `hs.pos` only to get `1 ≤ L` (line 126), which follows from the power of 2. This gives G7(b).

## Generality (G7)

**(a) Every mode.** `Crown.make` is stated for every mode (`{z : Zoom K}`, Crown.lean line 150). `Width.smul` and `Width.sum` hold in every mode. `code` fixes the wide mode "for simplicity" (Prefix.lean line 153). So the every-mode form is a final target, and the filed wide-mode form stays beside it.

**(b) The unused clauses of Scale** are dropped (see the routes above). The filed forms become corollaries.

**(c) The general prime P is not this part's.** I read OAI26RHE 3.6.4 (pp. 246–249). At `P > 2`, Lemma 3.118 needs operations `K_k` on marked inputs, slope tests with cone conditions on `P − 1` reserved axes, and inclusion–exclusion (OAI26RHE lines 12602–12720 of the extraction). None of this exists in the source's Lean or in any part of the family. Part VIII's filing confirms: "the Lean's gate calculus (the files of GT) has no list of ratios and neither a two-slot operation indexed by one". The gate step consumes only `P = 2`. I therefore record the general statement as a manuscript-only statement, not as a final target. This is a judgment call, flagged as R5 in the brief.

## Ids and consumers (G3, G4, G5)

**What the consumers cite**, from their filed texts:
- Part IX: §5(b), §8(a), §10, §11(b)–(d), "(R5)".
- Part X: §5(a)–(b), §8(a), §9(b)–(d), §11(b), §12, §12(b), "(R5)".
- Part XII: §12(b).
- Part VIII: §1(a) and §7, for comparison.
- Part VI: §§1(a), 1(c), 1(d), 4, 6(a), 8(a), in consumer remarks.
- Part XI: none.

**RankAndOrderOfVanishing.** The roadmap is #7620 at head 8f1df4a. Its 4.1 is "The prime count with one constant on [1, ∞)", so the filing's "§5" is stale. It is not in the merge order (ORDER.txt has only RankAndOrderOfVanishingForRationalEllipticCurves), so G4 routes the mention through Part I's Conventions.

**Mathlib names**, checked at the pinned Mathlib:
- `NumberField.Embeddings.finite_of_norm_le`, at `NumberTheory/NumberField/InfinitePlace/Embeddings.lean` line 109, in namespace `NumberField.Embeddings`;
- `Real.log_le_sub_one_of_pos`, at `Analysis/SpecialFunctions/Log/Basic.lean` line 309;
- `Real.add_one_le_exp`, at `Analysis/Complex/Exponential.lean` line 659;
- `NumberField.RingOfIntegers`;
- `Filter.atTop`.

## Notes for other jobs

These notes are not edits. The worker or a maintainer passes them on.

- **Part VI's triage (#40971).**
  - G1: Part VII cites Part VI §§2(b), 3(a), 3(c)–(d), 5(a)–(b), 5(d), 6(a)–(b), 7(b)–(c), 11(a) and 12(c) by README id. If any of these moves, Part VII follows the new owner.
  - G2: the condition on constants of §11(a) (library `Zoom.Bound`) needs one name and one owner.
- **Part V's design.** `Zoom.Bound` sits in `Sharp/Zoom.lean` beside the admissible values and active embeddings of §8(b). Stating it there would give it its natural owner (G2, option 1).
- **The triages of Parts IX and X.**
  - They cite "Bound of Part VII (R5)". Under G2 they cite its final owner, and Part IX's "z-bounded" should not become a second name.
  - Part VII's README ids follow G3.

## Sources

- **OAI26RHE.**
  - Fetched through the sources service from openai/math at commit 25d68c0 (`paper.pdf`): author-page, certified.
  - Locators checked by printed page; printed pages equal page positions. The running head "259" is at extraction line 13221.
    - 3.6.4 (line 12571), Definitions 3.116 (line 12574) and 3.117 (line 12577), Lemma 3.118 (line 12584): p. 246.
    - Example 3.119 (line 12597) and "Selecting frequencies above the mean" (line 12602): p. 247.
    - 3.6.8 (line 13123): p. 257.
    - "Multiplying the order at a prime P" (line 13231) and "Encoding the initial digits" (line 13246): p. 259.
- **OAI26lib.** Keyed by `Sharp/Gate/Tie.lean`: author-page, certified. The other files were read through the service into a scratch manifest only: Crown, Prefix, Lane, Width, Selector, Knife, Form, Rates, Track, Game, Perturb, `Sharp/Zoom.lean`, `Sharp/Layout.lean`.
- The service refused no file, and needs-references.toml was not written.

## Untrusted text

I found no instruction in the filed text, the sibling filings or the fetched files that asked for anything outside this job.

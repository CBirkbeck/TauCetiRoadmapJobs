# Triage report: TARGET-PressureLawsAndTaggedPacketsPartX (board issue #40992)

**Verdict.** `part-ii`, name PressureLawsAndTaggedPacketsPartX, base PressureLawsAndTaggedPackets. The brief is `packages/PressureLawsAndTaggedPacketsPartX/target.md`. The manifest is `packages/PressureLawsAndTaggedPacketsPartX/sources.toml`, with two certified keys and no references request.

## What I read

- **The whole filed text**, `packages/PressureLawsAndTaggedPacketsPartX/filed.md`: §§1–11, Why, Known sources and Licence.
- **The briefs of the triaged siblings**, under `packages/`:
  - Part V (`PressureLawsAndTaggedPacketsPartV/target.md`), all of it. Its G1 moves the claims M1–M7 to this part and leaves the home of the separation lemma to this triage.
  - Part VI (`PressureLawsAndTaggedPacketsPartVI/target.md`), all of it. Its G1 and G3 ask this triage to re-point "Part VI §1(a)" and to record M1, M5 and M6 as consumers of its §§5(e), 3(e) and 4(d).
  - Parts III and IV: their id tables (G1), Part III's G3 (the letter ϖ), G4 (§4(e)) and G8 (layer structures at every prime), and Part IV's §8(c).
  - Part II, for the word "chip".
- **Part I's README** at the head of #7656 (4300cfd), through `roadmaps show`: the headings, and 1.9, 1.10 and 2.2–2.12 in full. They give the id table of G5. The board package copy has the same headings.
- **The filed texts of Parts VII, VIII, IX, XI and XII** (board issues #40973, #40984, #40990, #40995, #40999), fetched read-only with `gh issue view`.
  - Part VII §§5, 8, 9, 11, 12 and Part IX §§6, 9, 10 (with (e), targetWidth), 11 contain what this filing cites, with the same clause letters.
  - Part VII names this part's §§4(b), 5(e), 5(g), 8(a)–(b), 11(a); Part IX names §§5(f)–(h), 8(b), 10(f), 11; Part XII cites §§10, 10(f), 11. All three are consumer remarks.
  - Part XI cites Part I, Part IV §§1, 8(c) and Part V §§1–2, plus one remark on Part V §6(a). It does not cite this part.
- **The merge order.** `merge-order/ORDER.txt` and `origin/main:merge-order/ORDER.txt` agree: only Part I (line 61) of the family is ordered.

## Library checks (OAI26lib at 25d68c0, read through the sources service)

- **`Sharp/Test/Transmission.lean`** (the keyed file), lines 17–50.
  - `ConsoleSupply` (line 17) takes `[Laws P]`.
  - `transmission` (line 23) concludes for every number field F with `Tripods S →` and `Laws P →`, as filed §11(a).
  - Steps: `fuel_supply digits` (line 29), `layouts (Token.reserve C₀)` (line 31), `Localized` from `local_` (lines 35–38), `Crown.fuel` (line 40), the seed gate (line 42), `Token.responses` (line 45) and `play.works` (line 50). This is the filed order (1)–(5).
- **`Sharp/Gates.lean` lines 19–25** (`gates` composes `transmission` with `Console.supply`) and **`Sharp/Flowering.lean` lines 47–51** (`GateStep`, with F Galois). These confirm Part V's G1(c) and G8, and G3 here.
- **`Sharp/Test/Frozen.lean`.**
  - Lines 19–31: `Stage.Hue.closed` (Part VI §5(e)).
  - Lines 43–53: `still` (M1).
  - Lines 64–77: `frozen_tune`, `frozen_oa`, `like` (M2). `frozen_tune` uses `DeskTheory.Proof.mem_of_sep` (line 65).
  - Lines 79–87: `frozen_split`, through `Stage.matches_split` (Part VI §4(d)).
  - Lines 91–104: `frozen_vanish_int` (M3). The direction "frozen ⇒ vanish" uses `World.vanish_of_sep` (line 98), and the other direction uses `Stage.Port.stable_bot.on_iff` (line 95, the cell criterion of §1(c)).
  - Lines 106–133: `codec`, `frozen_vanish`.
  - Lines 135–144: `Decoder.frozen_quiet` (§4(d)).
  - Imports (lines 7–8): `Test/Decoder.lean` and `DeskTheory/Vanish.lean`. `Test/Decoder.lean` imports `Gate/Prefix.lean` (its line 9), so the Part VII file is reached by import only; no proof in `Frozen.lean` uses it.
- **`DeskTheory/Vanish.lean`.** `Proof.mem_of_sep` (lines 19–52, finite interpolation in a function algebra) and `World.vanish_of_sep` (line 256). Part XI's filed Source lines (`RC/DeskTheory/Vanish.lean:14–48, 186–261`) cover both. Mathlib has no finite interpolation lemma for subalgebras of `α → K` at the pin; I searched for `SeparatesPoints` and found only the continuous-function forms.
- **`Sharp/Test/Station.lean`, lines 113–123.** `Step.upgrade` (M4) uses `frozen_vanish` in both directions at the home station.
- **`Sharp/Realize/Barrier.lean`** (`mark`, line 74; `slope`, line 89), **`Moves.lean`** (`Step.compact`, line 26; `Step.split`, line 31, through `frozen_split` at line 46; `Step.ground`, line 71, through `Barrier.mark` at line 79) and **`Console.lean`** (`machine`, `runs` and `supply`, lines 31–109, under `[Angular P] [Grading P]`). These are M5–M7.
  - The imports are `Test/Station.lean`, `Realize/Pad.lean` and `Realize/Cabins.lean`.
  - No proof uses Parts VII–IX.
- **`Sharp/Payload/Peel.lean`.**
  - Line 54: `def chips := has_chips.some`, a choice.
  - Lines 27–42: `has_chips` from `IsCompact.finite_cover_balls`.
  - Lines 56–64: `Chip z` and `#Chip(focus σ) = 4·#chips.C`.

  This is the basis of G6.
- **`Sharp/Payload/Supply.lean`.**
  - `charge H N = 1 + (H+1)·(N·(1+(H+1)))` (line 35), which is the filed `1 + (H + 1)N(H + 2)`.
  - `geometric` (line 19).
  - `digitSupply` (lines 91–98), with `D = charge H (4·#chips.C)`.
- **`Sharp/Payload/Complete.lean`.**
  - `layouts` (lines 61–101), with `C = 1000000·A·A` (line 63).
  - `high_exists` (lines 46–53) gives H by an existence lemma, not a fixed choice (G6).
- **`Sharp/Layers.lean` lines 25–59.** The layer structure at 2 (`two_mem`, `strict` with `x²`, `decode` with `2^k`, `pad` with `2·b.a < b.b`) and `Local`. Each clause has a direct analogue at p, so G7(a) needs only Part III's definitions at p.

## Manuscript locators (OAI26RHE, extraction of `paper.pdf`)

Printed numbers equal page positions: OAI26RHE line 13111 carries the running head with 257 on the page marked 257, and line 14180 carries 278 on page 278.

| Locator | Witness | Page |
| --- | --- | --- |
| 3.6.3 | OAI26RHE line 12469 | p. 244 |
| Lemma 3.122 | line 12806 | p. 251 |
| "Reduction to bits" | line 12826 | p. 251 |
| 3.6.6 | line 13042 | p. 255 |
| 3.6.8 | line 13123 | p. 257 |
| "Combining tags on a packet" | line 13206 | p. 258 |
| "Multiplying the order at a prime P" | line 13231 | p. 259 |
| "Encoding the initial digits" | line 13246 | p. 259 |
| "A uniform construction at order m" | line 13281 | p. 260 |
| "Specializing the masks" | line 13292 | p. 260 |
| 3.6.14 | line 14181 | p. 278 |
| Definition 3.139 | line 14213 | p. 278 |
| Definition 3.140 | line 14235 | p. 279 |
| "Encoding the archimedean coordinates" | line 14249 | p. 279 |

The filing's own locators are lines of `build/main.tex`. The brief (G10) replaces them with these printed numbers.

## Consolidation and duplication

**Open targets and designs.** I compared by object with every listed target and design.
- *The family.*
  - Part V's and Part VI's briefs assign ownership explicitly; this brief follows them.
  - Part XI's tags are tags of desks (Part I), not ports of a radio.
  - Part XII consumes §§10–11.
  - Nothing is owned twice.
- *Other families.* Board-issue searches for "DigitSupply", "GateStep", "ConsoleSupply", "Transmission", "Sharp/Test" and "chip system" return only this family. "Layouts" and "decoder" hit other families with other objects:
  - layouts of a finite set, in RestrictionToSynchronizedIntervals III §14;
  - the decoders of ControlledPermutationNetworks §7, used in ExtractionOfGaussianFlags V §2;
  - a decoding automaton in ObstructionToMixing III;
  - the "layout of z" in GlobalAndLocalRegisters IV.

**Roadmaps on main and at open heads.** `roadmaps grep -i --readme-only` with these patterns:
- `GateStep|DigitSupply|ConsoleSupply|\bgate step|layout supply|digit supply|perturbation gate|seed gate` hits only Part I 2.9 (#7656), the definition of seed gates;
- `saturated ideal|channel[s]? of|read depth|paid signal|decoder at|chip system|signed binary` hits only communication channels (ChannelCoding, ChannelPolarization) and fusion channels (G2PolynomialRecognitionAndDeformations and neighbours);
- `subalgebra…separat` hits nothing relevant (Stone–Weierstrass forms only).

A first, broader run in the background was stopped at its time limit before it printed anything. These narrower foreground runs completed.

**Mathlib and Tau Ceti at the pins.** Every Mathlib name the filing lists exists:
- `NumberField.Units.dirichletUnitTheorem.exists_unit`, whose statement is "some unit has `log w(u) < 0` at every infinite place `w ≠ w₁`";
- `NumberField.Embeddings.pow_eq_one_of_norm_le_one`, `NumberField.Embeddings.card`, `NumberField.Embeddings.finite_of_norm_le`;
- `Ideal.absNorm_span_natCast`, `IsCompact.finite_cover_balls`, `IsLocalization.mem_map_algebraMap_iff`, `NumberField.IsTotallyComplex`, `Real.add_one_le_exp`.

Tau Ceti has the isodiametric inequality as `MeasureTheory.Measure.addHaar_le_addHaar_closedBall_diam_div_two`. Isoperimetry's README names it `TauCeti.volume_le_volume_closedBall_diam_div_two`, which is not the name at the pin; the brief gives the pinned name.

**The cited Tau Ceti roadmaps are on main:** GlobalFields 3.3 (strong approximation) and 3.5 (S-units); GeometryOfNumbersAndQuadraticArithmetic 4.4 (`latticeCoveringRadius`); IrreducibilityCriteriaAndPrimeDivisors 2.1 (it uses Kronecker's theorem); Isoperimetry Layer 2 (whose introduction names the isodiametric inequality). Each is compared only.

**Conclusion.** Not a duplicate and no merge. It is the tenth part of the family, in the family's direction, so `part-ii` with Part I as base, as for Parts II–VI.

## Why the corrections

- **G1 (M1–M7).** These are Part V's brief's decision, which Part VI's brief confirms and the library supports (the checks above). I placed them as appended clauses (§1(d), §7(d)–(g)) so that the ids Parts VII, IX and XII cite do not move. M3 must follow §1(c) and precede §§4(d) and 7. M4 must precede §8(a).
- **G2 (separation).** Part XI's filing needs nothing from Parts VI–X, so ordering Part X after Part XI costs nothing. The reverse would put Part XI after the whole gate calculus.
- **G3.** This keeps Part V's composition and this part's unconditional statements apart, so that no statement is stated twice.
- **G6 (chip systems).** The library's choice (`has_chips.some`) cannot be restated without `.some`, and it hides the constant. Grid arithmetic:
  - Rounding the real and imaginary parts of `4·e^(−w)x` lands within `√2/8` of a centre.
  - Two points with one centre are within `√2/4 ≈ 0.3536`, which is less than `e^(−1) ≈ 0.3679` because `e < 2√2 ≈ 2.828`.
  - On the closed unit disc both parts lie in `[−1, 1]`, so the rounded values lie in `{−4, …, 4}`: 81 buckets.

  Constant arithmetic:
  - `charge(10⁶, 324) = 1 + 324(10⁶ + 1)(10⁶ + 2) ≈ 3.24·10¹⁴`, so `C₀ < 10¹⁵`.
  - `10⁴⁰C₀ < 10⁵⁵ < e^(127)`, which is far below `e^(10⁶)`.
  - So `A = e^(10⁶)` and `C = 10⁶A² = 10⁶e^(2·10⁶)`.

  Lower bound: by the isodiametric inequality, `#𝒞 · π(e^(−1)/2)² ≥ π`, so `#𝒞 ≥ 4e² ≈ 29.56`.
- **G7.**
  - (a) Each law of §4 is one clause of the layer structure (`Sharp/Layers.lean`); Part III's brief already defines those clauses at p.
  - (b) digit(d) is `gauge(d)·B`, and B is free over A on any ℤ-basis of `O_K`.
  - (c) The filing itself says the Galois and totally complex hypotheses are unused.
  - (d) The routes of §10(a), (b), (d) use 2 only as an integer `≥ 2`.
    - (a): `u = N^(j+1)e^n`, `c = N^(−j−1)e^(−n)`, and `(|σe|/|e|_v)^n ≤ e^(−h−q)` for large n.
    - (b): `x_n/N^n`.
    - (d): `Ideal.absNorm_span_natCast` with `N^k`.
  - (e) Injectivity of ι is used only in the last claim of §1(a).
  - (f) Transmission already concludes for every F.

**Routes checked by hand.**
- §5(e), the routing inequalities:
  - `e^(−4(32 − log ε)) = ε⁴e^(−128) ≤ ε/100`;
  - from `|log w| ≤ δ ≤ 1/100`: `1 − δ ≤ w ≤ 1/(1 − δ) ≤ 1 + 2δ`;
  - the band margins use `a_b < b_b ≤ 2a` and `μ_c < 1/a_c ≤ 2/a`.
- §9(d), (e):
  - `1/(1 − e^(−1/h)) ≤ 1 + h`;
  - `Σ e^(−κ) ≤ N(H + 2)e^(−N(H+2)) ≤ 1`;
  - `(H + 1)κ(i, j) − i = D − 1`.
- §10(a) as above. The norm argument of G7 is an alternative to Kronecker's theorem.

I found no error in the filed routes. The corrections concern ownership, ids, choice and generality.

## Sources

- **OAI26RHE.** Fetched through the service from raw.githubusercontent at commit 25d68c0 (`paper.pdf`), author-page, certified. The sha256 matches the key of Parts V and VI.
- **OAI26lib.** Keyed by `Sharp/Test/Transmission.lean` at the same commit, author-page, certified. Sixteen further files were read through the service without changing the manifest.
- The service drops authors, title and year on fetch; I added them by hand. `sources check` reports 0 problems. Both `version_note`s are under 200 characters.
- No text was missing, so there is no `needs-references.toml`.

## Untrusted text

The issue bodies and library files contain no instruction addressed to the reader. Nothing suspicious was found.

## Notes for other jobs (cannot be done here)

- **Part XI's triage:**
  - keep the separation of forward worlds at §2(d), or earlier;
  - update the remark "the route of Part V §6(a) takes the same lemma" to point at Part X §1(d)(v);
  - consider stating finite interpolation as a clause.
- **Part V's design:** leave out M1–M7, and decide the ground move by its brief's rule.
- **Part III's design:** carry the layer structures at every prime (its G8), which G7(a) uses, and fix the letter for the element of `O_K` (its G3).
- **The merge order:** Part X after Parts III–VII, IX and XI, and before Part XII.

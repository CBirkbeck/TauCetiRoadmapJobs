# PORT-PressureLawsAndTaggedPacketsPartVII

- Branch: `roadmap/pressure-laws-and-tagged-packets-part-vii`, from main at `9627820`.
- Head commit: `5d7b69037` — "PressureLawsAndTaggedPacketsPartVII: roadmap (README, Suggested.lean, metadata)".
- Files: `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVII/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder changed. There are no supplier additions: `additions.json` is `{"additions": []}`, and the design declared no gaps.

## Build

`lake build TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVII.Suggested`:

```
✔ [4319/4320] Built TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVII.Suggested (2.4s)
Build completed successfully (4320 jobs).
```

There are 0 warnings. The file declares nothing, so it has no `sorry` either.

## Gate

```
gate PressureLawsAndTaggedPacketsPartVII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead); PressureLawsAndTaggedPackets (#7656 at 4300cfd)
```

**Dependency check** (full output):

```
depcheck: 110 roadmaps, 504 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. In the merge order, PressureLawsAndTaggedPackets is at line 62, PressureLawsAndTaggedPacketsPartV at 571 and PressureLawsAndTaggedPacketsPartVI at 572. This roadmap is at 573.

**Section check** (full output):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead); PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against 962782003c3a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations.** `roadmaps resolve` on the ported README lists no cross-roadmap citation and no Lean name that is found nowhere.

**Fingerprints.** `check_fingerprint_changes.py --base origin/main` reports `0 sections of 0 roadmaps change fingerprint`. This is a new roadmap, so no fingerprint-change file is needed. I ran it without writing bytecode, and the worktree is clean.

## Draft pull request body

PressureLawsAndTaggedPacketsPartVII serves three results that the formal assemblies of a machine-written collection of manuscripts and Lean proofs reach from named inputs:
- every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

All three rest on the packet estimates of the family PressureLawsAndTaggedPackets. The family's gate step is stated in PressureLawsAndTaggedPacketsPartV and proved in PressureLawsAndTaggedPacketsPartX, through a calculus at the prime 2 that PressureLawsAndTaggedPacketsPartVI begins. This seventh part supplies three pieces of that calculus: the power lemma at 2, the prefix code and the seed transaction. PressureLawsAndTaggedPacketsPartIX builds the prefix of its perturbation gate on them, and PressureLawsAndTaggedPacketsPartX the seed gate of the gate step.

The roadmap builds:
- **Ties at one half.** For a knife (1/2, η) on a stage over a field, the tie of x and y is their product cut to a point, minus the two selections of the binary selector. It is a symmetric form that vanishes on every pair of slices whose rates are not both near half the output rate. The *diagonal lemma* reads one more layer of an element from a tie of the element with itself. A tie of two signals is bought in a live game from two selector moves.
- **Layers, pure outputs and rows.** Layers are decreasing All ports B_n on a stage with a product law, a doubling law and a strictness law. An output is *pure* of order L over an input when its level on any layers is exactly L times the input's. Rows are outputs of iterated ties of an input and a filler, carrying tag orders through every track in log frequency. The *power lemma at 2* buys, at cost 4L·e^(−g), a row of every length L = 2^k, by doubling.
- **The prefix code.** The prefix relation combines L rows into one output Σ_i c_i·u_i(m). Decoding structures on layers *recover* the levels of all L inputs from the level of that one output. The code itself is bought in a live game, in every mode.
- **The seed transaction.** Integral signals of a number field, prefix fuel at an element ϖ of its ring of integers, and the transaction that the seed gate plays on every lane: at cost 0.9·Lε, inputs and fillers in a Hartley cube of side e^w give an output in the cube of side e^(Lw + LD·log(2L/ε)).

`Suggested.lean` states nothing. Every headline needs the stages of PressureLawsAndTaggedPacketsPartV, which neither pinned library has, and its docstring says so.

## Dependencies that are still pull requests

- **PressureLawsAndTaggedPackets** is an open pull request that adds a new roadmap.
  - *Needs:* lines cite its §1.10 (the Hartley bound) and §2.9 (Scale and Cube).
  - Prose cites its Conventions (Arch K, the Hartley coordinate).
- **PressureLawsAndTaggedPacketsPartV** is an open pull request that adds a new roadmap.
  - *Needs:* lines cite its §§2.3, 2.4 and 4.8.
  - Prose also names 2.3(e), 2.4(a)–(c), 2.5 (the germ stage), 4.8(b), 4.8(c) and 4.9.
- **PressureLawsAndTaggedPacketsPartVI** is an open pull request that adds a new roadmap.
  - *Needs:* lines cite its §§1.2, 1.3, 1.5, 1.6, 2.7, 3.11 and 3.12, with the clauses listed in the Conventions.

All three are earlier in the merge order.

Some roadmaps are named only outside *Needs:* lines, as end goals, consumers, boundaries or homonyms:
- RankAndOrderOfVanishing §4.1 and ZerosOfEllipticLFunctions are open pull requests;
- PressureLawsAndTaggedPacketsPartIII §4.10, PressureLawsAndTaggedPacketsPartIX §§4.10–4.11 and PressureLawsAndTaggedPacketsPartXII are open pull requests;
- PressureLawsAndTaggedPacketsPartVIII and PressureLawsAndTaggedPacketsPartX are board texts only;
- TateShafarevichFiniteness, PDE §7.3, DispersiveHarmonicAnalysis §2.2, EntropyAndSourceCoding §2.1 and TypeTwoComputability §0.2 are on main.

None of these is a dependency.

## What moved from the Lean to the README

Nothing moved. `Suggested.lean` is the package's file, byte for byte.
- It declares nothing. The docstring names the four headlines and says why none is statable:
  - the diagonal lemma (1.3);
  - the power lemma at 2 (2.7);
  - recovery (3.9(c));
  - the seed transaction (4.12(b), with its form 4.12(c)).
- Each headline needs a stage of PressureLawsAndTaggedPacketsPartV §2.3: a scene action, tripods, admissible sums, slices and high cuts, with about twenty laws. Neither Mathlib nor Tau Ceti has one at the pins. Encoding it here would be a long ad hoc definition of an object Part V owns, not a "simple definition". The sibling Part VI's `Suggested.lean` is empty for the same reason.
- The one import, `Mathlib.NumberTheory.NumberField.Basic`, exists at the pin and provides `NumberField.RingOfIntegers`. The docstring says so.
- With no declaration, the `#check @name` binder comparison has no rows. I did not run it.
- I checked the Mathlib names the README cites by grep at the pinned Mathlib:
  - `NumberField.Embeddings.finite_of_norm_le` (`Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean:109`). It needs K a number field and A an algebraically closed field over ℚ, and says the set of x integral over ℤ with ‖φ x‖ ≤ B for all φ : K →+* A is finite.
  - `Real.log_le_sub_one_of_pos` (`Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:309`).
  - `Real.log_zero` (same file, line 105).
  - `Real.add_one_le_exp` (`Mathlib/Analysis/Complex/Exponential.lean:659`).
  - `AddValuation.map_add_of_distinct_val` (`Mathlib/RingTheory/Valuation/Basic.lean:1255`, value min).
  - `NumberField.RingOfIntegers` (`Mathlib/NumberTheory/NumberField/Basic.lean:106`, the integral closure of ℤ in any field).
  - `Filter.atTop`, `Filter.Eventually` and `Real.log` are core Mathlib.

## Changes made in the port

The package README was already in the upstream order: Summary, How to read the build, Conventions, Layers 1–4 (each ending with Examples and Dependencies), Comparison with the manuscript, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No reordering was needed, and no id, *Needs:* line or Dependencies paragraph changed.

The accepted review's three non-blocking remarks are applied:
1. **C01, small correction.** The Conventions bullet "What does not occur" now ends with: "The ultrafilter of the programme enters in the germ stage on which the gate step evaluates its watches, PressureLawsAndTaggedPacketsPartV §2.5." This carries the filed parenthesis on Part V §5. Part V at its head has "2.5 The germ stage".
2. **N01, format.** The Summary's recovery headline now says "outputs u_i pure of order L over inputs p_i of level 0", as 3.9(c) has Pure(L, p_i, u_i).
3. **N02, format.** The Conventions bullet on logarithms now says that log 0 is read as 0, as Mathlib's `Real.log` has it. It also says that this occurs only in Row (2.6(a)) and Prefix (3.8(a)) at L = 0, where no stated result depends on it. `Real.log` and `Real.log_zero` are added under `### From Mathlib`.

The upstream read led to four further fixes. None changes a statement.
4. **Summary, second sentence.** "whose gate step is assembled in its later parts" now reads "whose gate step PressureLawsAndTaggedPacketsPartV states and PressureLawsAndTaggedPacketsPartX proves". The end of the sentence now reads "PressureLawsAndTaggedPacketsPartX the seed gate of that proof". This names the chain to the end goal by roadmap, as the brief asks of a supplier roadmap. It rests on PressureLawsAndTaggedPacketsPartV 4.9, whose status leaves the proof to Part X, and on the filed text, which gives Part X the proof of the gate step.
5. **Summary, power lemma headline.** "y_0 has L times the level of p on any layers" now reads "y_0 is pure of order L over p: on any layers, an exact level l of p gives y_0 the exact level Ll". The old phrase is ambiguous for an input with every level. The new one is the content of Pure(L, p, y_0), as the Check "Pure is the level equality" of 2.5 shows.
6. **A missing citation.** The Check "The unit" of 1.1 uses "1 has rate 0" with no source. That fact is PressureLawsAndTaggedPacketsPartVI §1.3(a). The Check now cites it, the Conventions list of what is taken from §1.3 includes it, and the Part VI §1.3 contract names it.
7. **Summary length.** The Summary is about 640 words, longer than the brief's rough 500 for a long roadmap. I kept it: the four headlines are stated with their real hypotheses, and the guide to the layers already stands under `## How to read the build`.

`metadata.toml` is unchanged: `topic = "math.NT"` and `core = true`. The roadmap builds algebra (forms on a commutative algebra, valuative layers, rings of integers of number fields) for a number-theoretic programme, so it is core. Its siblings Part V and Part VI carry the same two lines.

## Supplier replacements and duplication removals

None. The package restates no supplier statement: the Conventions recall what Part VI's sections give, with their ids, and the routes cite them.

The sweep was by object, with `roadmaps grep` over main and the heads of the open roadmap pull requests, and in the board's packages:

| object | where found | verdict |
| --- | --- | --- |
| `Tied(`, `tie_(N`, `Decode(`, `Row(L` | nowhere outside this folder | owned here |
| `Pure(L`, `Prefix(m`, "prefix fuel" | only PressureLawsAndTaggedPacketsPartIX (open) | Part IX cites this roadmap at 2.5(b), 3.8(a) and 4.11(b)–(d), which all exist here with that subject |
| "seed transaction" | PressureLawsAndTaggedPacketsPartV 4.9 (outline step 4), PressureLawsAndTaggedPacketsPartXII (comparison) | both name this roadmap as the place of the seed transaction |
| "power lemma" | PressureLawsAndTaggedPacketsPartV and PartVI scopes (hand it here); PartIII and PartV locators (the manuscript's Definition 3.117); BelyiMaps (an unrelated "strict-elliptic power lemma") | no second owner |
| "diagonal lemma" | InfinityCategoryFoundations, an aggregate K-theory pull request | other notions |
| layers on a stage against layer structures | PressureLawsAndTaggedPacketsPartIII §4.10 (layer structures at 2 on Witt rings) | another object; the Conventions keep them apart, and PressureLawsAndTaggedPacketsPartX builds layers from layer structures |
| prefix codes | EntropyAndSourceCoding §2.1, TypeTwoComputability §0.2 (main), PressureLawsAndTaggedPacketsPartV §4.8(c) (a layout's prefix code) | other notions, kept apart in the Conventions |
| board: PressureLawsAndTaggedPacketsPartVIII design, PressureLawsAndTaggedPacketsPartX filed text | Part VIII says the tie and the power lemma at 2 are planned here; Part X cites Part VII §§5, 8, 9, 11, 12 and (R5) | consumers, not owners |

**Ownership.** Several texts hand the objects of this roadmap to it:
- PressureLawsAndTaggedPacketsPartV's Scope leaves "ties and the power lemma at 2, prefixes and the seed transaction" to the later parts, this one among them.
- PressureLawsAndTaggedPacketsPartVI's Boundaries say that the tie and the power lemma at 2 belong here.
- PressureLawsAndTaggedPacketsPartVIII's design (board) says so too.

This roadmap restates none of what those roadmaps own:
- stages, ports, hues, games and modes (PressureLawsAndTaggedPacketsPartV);
- cuts, forms, tracks, the selector, widths, Bound and fuel (PressureLawsAndTaggedPacketsPartVI);
- Scale, Cube and the Hartley bound (PressureLawsAndTaggedPackets).

I checked ownership against all 72 open roadmap pull requests listed for this job, through `roadmaps grep` at their heads.

**Overlaps.** The overlap report lists no open pull request that changes this roadmap, no cited id that an open pull request drops, and no addition that another adds. I rechecked the cited ids at the current heads. The Part IX ids this README names (§§4.10, 4.11), Part III §4.10 and RankAndOrderOfVanishing §4.1 exist with the subjects named.

## Supplier citations at the heads

Every *Needs:* citation was read at the supplier's head and states what is used:
- **PressureLawsAndTaggedPackets** (head 4300cfd):
  - §1.10 says that a cube condition at w bounds abs(σ(y)) ≤ e^w/2, through σ and σ̄.
  - §2.9 defines Scale(m, L, a), Cube(w) and SeedGate.
- **PressureLawsAndTaggedPacketsPartV** (head aa68aba):
  - §2.3(d)–(e) gives stages, ports, All and ideal ports, Ge, Le, rates, positive elements, points, "lies on" and hues.
  - §2.4(a)–(c) gives watches (positive and rooted), games, Win, Get, live games and the rules. These include "Get(a, Π) and Get(b, Π′) with c + 1 ≤ a, b give Get(c, Π ∧ Π′)" and finite families.
  - §2.5 is the germ stage.
  - §4.8(b) gives modes, admissible elements and active embeddings. §4.8(c) gives tint(ϖ, m, j) = 1 for j < m and ϖ for j ≥ m.
- **PressureLawsAndTaggedPacketsPartVI** (head 513bead):
  - §1.2(b) has the port laws.
  - §1.3(a), (c), (d) has the cuts, slabs, products of Lt, Gt, Le, Ge, "1 has rate 0", the location of a rate, the slab criterion, s_p(1) = 0 and the laws of "lies on".
  - §1.5(a), (b), (d) has All ports Hardy, forms with their closure laws, and doubles. The expansion used in 1.1(d) is the first and third sentences of (d).
  - §1.6(a), (b) has likeness and tracks.
  - §2.7(b), (c) has the selector as a form with values of rate r_p, and its regimes s_p(xy) above hi and 0 below lo.
  - §3.11(a) has the width laws: a difference of two signals of width a has width a + 1; Bound scaling; #s signals give width b when #s ≤ e^(b−a).
  - §3.12(c) has the selector move with width a + b + Cg.
  - Part VI's own Downstream consumers list exactly these clauses for this roadmap.

## Adversarial pass

I computed these values myself, with a short Python run for the transcendental ones.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, knives | (1/2, 0.1), (0.6, 0.1), r = 1 | lo + hi = 0.4 + 0.6 = 1; 0.5 + 0.7 = 1.2 | lo + hi = r only at t = 1/2 | none |
| Conventions, Bound | ℚ(i): 1 + i, (1 + i)/2 | abs = 1.41421 ≤ e = 2.71828; norm of (1 + i)/2 is 1/2, not integral | true | none |
| Conventions, log 0 (new) | L = 0 in 2.6(a), 3.8(a); 3.8(b) at L = 0 | Mathlib `Real.log_zero`: log 0 = 0; empty sum y = 0, s_o 0 lies in every port | no stated result affected | N02 applied |
| 1.1(b) symmetry, form, rate; Near.pos | r = 0, a = 0; r = −1 | lo(0) = hi(0) = 0, so Near(0, 0) holds with a = 0, not positive; lo(−1) = −0.4 > hi(−1) = −0.6, so Near(−1, ·) is empty | r > 0 needed | none |
| 1.1(c) near legs | t = 1/2, η = 0.1, a = 0.3; t = 0.6, a = 0.4; t = 0.4, a = 0.6 | b = 0.7 > 0.6, tie = s_p(xy) − s_p(yx) = 0; b = 0.6 ∈ [0.5, 0.7]; b = 0.4 ∈ [0.3, 0.5]; (1 − t + η) ≥ t + η iff t ≤ 1/2, (1 − t − η) ≤ t − η iff t ≥ 1/2 | t = 1/2 necessary for the route | none |
| 1.1(d) localisation | zero and nonzero joined pairs | nonzero tie(s_i x, s_j y) at a + b = r_p gives Near(r_p, a), Near(r_p, b) by (c) and symmetry, so a, b > 0 and (i, a), (j, b) are points | true | none |
| 1.1 Check, the unit | x = y = 1 | 1 has rate 0 < lo(r_p) (Part VI §1.3(a)), select(1, 1) = 0; s_p(1) = 0 (§1.3(d)); tie = 0 | true | citation added |
| 1.2(a)–(c) transport | (c) with P, A, P and A, P, P | tie(x − x′, y) + tie(x′, y − y′) = tie(x, y) − tie(x′, y′) by bilinearity | true | none |
| 1.2(d) scalars | a = b = 2 | Tied(2x, 2y, 4z); a linear law would also give Tied(2x, 2y, 2z), so 2·s_p z = 4·s_p z, false where s_p z ≠ 0 and char K ≠ 2 | bilinear, not linear | none |
| 1.3 diagonal lemma (headline) | Step 1 with x = u + v; Step 3 slices | tie(x, x) = tie(u, u) + tie(v, v) + 2tie(u, v); Lt(c)·Lt(c) ⊆ Lt(2c), 2c ≠ 0, below(2c) separates; y ∈ Ge(a) ∩ Le(b) gives y² ∈ Ge(2a) ∩ Le(2b), nonzero slices at rate ≥ 2a > 0 | route closes | none |
| 1.3 Checks | ℤ, ϖ = 2, k = 1: x = 4, 2; ϖ = 4, k = 0: x = 2 | 16 ∈ 8ℤ and 4 ∈ 4ℤ; 4 ∉ 8ℤ; 4 ∈ 4ℤ but 2 ∉ 4ℤ | the hypothesis is real | none |
| 1.4 tie in a live game | C = 1, g = 32; C = 1, g = 2 | C(g + 1) + 2 = 35 ≤ 64 = 2Cg; at g = 2, 5 > 4; two tasks at g + 1 cost 2/e = 0.7358 of e^(−g) | g ≥ 32 suffices | none |
| 2.5(a) layers | B_n = A; B_n = {0}; 3^nℤ₃ | all four laws hold in the first two; twice fails at n = 0, u = 1 (2 ∉ 3ℤ₃) | twice pins 2 | none |
| 2.5(b), (c) Pure | exact level l; indices of 1.3 | Level(Ll) holds and Level(Ll + 1) fails; P = B_(Ln), Q = B_(2Ln), V = B_(2Ln+1), W = B_(Ln+1): strict at n′ = Ln has 2n′ + 1 = 2Ln + 1 | true; output 0 not pure over finite level | none |
| 2.6(b) rows of length one | m = 0, 1 | log 1 = 0, ε − 4η ≤ ε for η ≥ 0 | true | none |
| 2.6(c) log bound | η = 1/8, r = 1, a = 3/8, 5/8; knife (1/2, 0.45), a = 0.05 | 0.28768 and 0.22314 ≤ 0.5; log 10 = 2.30259 > 1.8 | η ≤ 1/8 needed | none |
| 2.6(d) doubling | radii at L = 1, 2 | 4η + ε − 8ηL ≤ ε − 4ηL iff 4η ≤ 4ηL; radii ε − 4η, ε − 8η, ε − 16η | true for L ≥ 1 | none |
| 2.7 power lemma (headline) | L = 1, 2, 4, 8; k = 1, 2, 3 | e^(−32) = 1.27·10^(−14) ≤ 1/8; costs 4, 8, 16, 32; doubling 7 ≤ 8, 13 ≤ 16, 25 ≤ 32; width 2(Lw + (L − 1)2Cg) + 2Cg = 2Lw + (2L − 1)2Cg; ties 2L − 2 + k = 3, 8, 17 | true | headline wording sharpened |
| 3.8(b) from rows | L = 4, m = 2, tint (1, 1, ϖ, ϖ), c = (1, ϖ, 1, ϖ); L = 1, g = 32, η = e^(−256) | c_i·tint_i² = 1, ϖ, ϖ², ϖ³; log(4e^(−256)) = −254.61 ≤ −128 | true | none |
| 3.8(c) quietness | Pure quiet, ideal hue | Σ ϖ^i u_i on h by scalars and sums | true | none |
| 3.9(a), (b) Decode | 2^nℤ₂ with ϖ = 2, 4, 1 | 2u ∈ 2^(n+1)ℤ₂ iff u ∈ 2^nℤ₂; 4 ∈ 4ℤ₂ but 1 ∉ 2ℤ₂; 1 ∈ ℤ₂ but 1 ∉ 2ℤ₂ | step clause pins ϖ | none |
| 3.9(c) recovery (headline) | exponents for i < L; 2-adic, L = 2: (1, −1), (4, 4), (4, 1) | L(n + 1) ≥ Ln + 1 + i; L(n + 1) + j ≥ Ln + 1 + i (j < i); Ln + j ≥ Ln + 1 + i (j > i); u_0 + 2u_1 = −1, 12, 6 of 2-adic order 0, 2, 1; 1 − 1 = 0 | true; multipliers needed | Summary wording (N01) |
| 3.9(d) decoding a prefix | specialize, then (b), (c) | Σϖ^i u_i ≡ y ≡ b, level 0 from Pure at n = 0 | true | none |
| 3.10 prefix code, (a) and (b) | g = 32, C = 1, W = 0, L = 1, 2, 4 | t = 256, 261.55, 267.09; log cost −254.61, −258.77, −262.93 ≤ −33; slack 544, 588.48, 667.73 ≥ log L; 4e^(−8g) ≤ e^(−g−1) iff 7g ≥ 1 + log 4; 4ηL ≤ e^(−4g) iff 4g ≥ log 4 (at L = 1) | true | none |
| 4.11(a) integral widths | ℚ(√2), (√2 − 1)^n | 0.4142^n at one embedding, 2.4142^n at the other, pairwise distinct, no finite range | bound at every σ needed | none |
| 4.11(b) prefix fuel | ϖ = 1 + i | √2 ≤ e^W for W = 1 and W = log √2 = 0.34657; β ≥ 17, B ≥ 17000 | true | none |
| 4.11(c), (e) integral code | (m, L) = (1, 4); c = ϖ^n | Scale(1, 4, a) fails (4 > 2); abs(σ(ϖ^n)) ≤ e^(nW) ≤ e^(LW) for n ≤ L, W ≥ 0 | (e) strictly more general | none |
| 4.11(d) tint | L = 4, m = 2; m = 0 | n = (0, 1, 0, 1); at m = 0, t_i^0 = 1 and n = i | true | none |
| 4.12(a) seed precision | ε = 1, e^(−1), e^10 | g_ε = 32, 33, 22; e^(−128) = 2.57·10^(−56) ≤ 0.01 | ε ≤ 1 needed | none |
| 4.12(b), (c) seed transaction (headline) | L = 1, ε = 1; L = 4, ε = 10^(−3); z = 1 + i | 34 ≤ 69.31; 42.29 ≤ 898.72; X + 2 ≤ Y from β(g + log L) + 2 ≤ 100β log(2L/ε) ≤ D log(2L/ε); 2e^X ≤ e^Y/2 as log 4 = 1.386 ≤ 2; (har², har̄²) = (4, 0), (4 + 0)/2 = 2 = abs(1 + i)²; cost e^(−33)ε = 4.66·10^(−15)ε ≤ 0.9Lε | true | none |

**Context and generality.** No Lean statement exists, so there is no `variable` context to check. The README's generality is the filed one:
- Layers 1–3 hold over any field;
- Layer 4 holds over a number field;
- 3.10(b), 4.11(e) and 4.12(c) are the general forms beside the filed statements.

**Vacuity.** Every hypothesis ties its data to the construction. In 1.3, P, Q, V and W are related by the three laws, and 2.5(c) instantiates them with layers.

## Anything unresolved

- I did not open the formal library or the manuscript myself; the network was not needed. The accepted review compared every section with OAI26lib at commit 25d68c0 and OAI26RHE at its printed pages. The statuses here are T1 by the routes written, and I rechecked every route and Check above. No section claims the status "proved in the collection's Lean development".
- The Summary is about 640 words (item 7 above).
- PressureLawsAndTaggedPacketsPartX has only a filed text on the board. The Downstream consumers' account of what it takes follows that filed text.
- No suspicious passage was found in the texts I read.

## Filed text

| filed section | where in the roadmap | verdict |
| --- | --- | --- |
| Preamble: scope, the twelve parts, the four layers | Summary; Conventions (The family; Numbering); How to read the build | reworded |
| Preamble: the analytic input, with "the germ stage … is Part V §5" | Conventions, "What does not occur" | reworded; the pointer is carried as PressureLawsAndTaggedPacketsPartV §2.5 (review C01) |
| Preamble: what the statuses mean | Conventions, "Sources and status" | reworded |
| Preamble: owned elsewhere | Scope and ownership; Exact supplier contracts | reworded, with citations followed (below) |
| Preamble: (R1)–(R5), recalled from Part VI | Conventions, "What is taken from Part VI" and "Modes, widths and Bound"; contracts under `### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVI` | cited: PressureLawsAndTaggedPacketsPartVI §§1.2(b), 1.3(a), (c), (d), 1.5(a), (b), (d), 1.6(a), (b), 2.7(b), (c), 3.11(a), 3.12(c) |
| Preamble: notation and conventions | Conventions | reworded |
| §1 The tie at one half | 1.1 | reworded (e_p written s_p) |
| §2 What a tie carries | 1.2 | reworded |
| §3 The diagonal lemma | 1.3 | reworded |
| §4 Ties in a live game | 1.4 | reworded |
| §5 Layers on a stage and pure outputs | 2.5 | reworded |
| §6 Rows | 2.6 | reworded |
| §7 The power lemma at 2 | 2.7 | reworded |
| §8 The prefix relation | 3.8 | reworded |
| §9 Decoding | 3.9 | reworded |
| §10 The prefix code | 3.10(a); general form 3.10(b) added beside it | reworded |
| §11 Integral signals and prefix fuel | 4.11(a)–(d); general form 4.11(e) added beside (c) | reworded |
| §12 The seed transaction | 4.12(a)–(b); general form 4.12(c) added beside (b) | reworded |
| §13 What the manuscript states | `## Comparison with the manuscript`, after the layers | moved, from Layer 4 to its own section; items (1)–(7) reworded |
| Why it matters: the end goal | Summary, first two sentences | reworded |

**Citations followed to the names the board gave the texts.** The filed numbering is the family's common numbering; the README ids are the cited roadmaps' own:
- Part I §8 is PressureLawsAndTaggedPackets §§1.10 and 2.9, and Part I's Notation is its Conventions.
- Part III §10 is PressureLawsAndTaggedPacketsPartIII §4.10.
- Part V §§3, 4, 5 and 8 are PressureLawsAndTaggedPacketsPartV §§2.3, 2.4, 2.5 and 4.8.
- Part VI §§2, 3, 5, 6, 7, 11 and 12 are PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5, 1.6, 2.7, 3.11 and 3.12.
- Part IX §§10–11 is PressureLawsAndTaggedPacketsPartIX §§4.10–4.11.
- RankAndOrderOfVanishing §5 is its §4.1, the statement P(σ).
- Parts VIII and X are named by roadmap name only. Part VIII has a design and Part X a filed text on the board, and neither has a README id yet.

Statuses are carried as filed: definitions and T1, with "T1 from the selector move of Part VI §12(c)" for 1.4 and 2.7, "T1 from §7" for 3.10, and "comparison" for §13. The filed status of §12, "definition; (a)–(b) T1", is carried as "(a) definition and T1; (b), (c) T1". No statement was corrected after a finding, so there is no `corrected:` row. No filed statement is absent from the accepted design, so there is no NOT CARRIED row.

## Beyond the filed text

- 3.10(b), the prefix code in every mode. 3.10(a) is said to follow from it.
- 4.11(e), the integral prefix code for every m ≤ L with L a power of 2. 4.11(c) follows from it.
- 4.12(c), the seed transaction for every such pattern. 4.12(b) follows from it.
- The Checks of every section, and the Examples of every layer.
- Witnesses for the knife convention and for Bound over ℚ(i) in the Conventions.
- The reading of log 0 (review N02, from Mathlib `Real.log_zero`).
- The citation of PressureLawsAndTaggedPacketsPartVI §1.3(a) for "1 has rate 0".
- The ultrametric equality `AddValuation.map_add_of_distinct_val`, named for comparison in the locators of 3.9.
- The Downstream consumers, the Scope and ownership, and the Exact supplier contracts.

## Doubts about the filed text

- No filed statement seems false to me, and none seems impossible to state once stages exist. That none is statable at the pins comes from the missing carriers (stages, PressureLawsAndTaggedPacketsPartV §2.3), not from a defect of the statements.
- Plain slips in the filed routes, which the package already corrected:
  - the route of §11(b) says "so B ≥ 1000"; 1000·β ≥ 1000·17 gives B ≥ 17000, and the statement asks only B ≥ 1;
  - the route of §12 writes "L ≥ m ≥ 1"; the general form 4.12(c) uses only L = 2^k ≥ 1.
- The filed §11 cites `NumberField.Embeddings.finite_of_norm_le` at a Mathlib copy other than the collection's pin. The README cites it at this worktree's pin, where it is at `Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean:109` with the hypotheses stated under `### From Mathlib`.
- I did not open the named formal development (OAI26lib) myself. The filed statuses are T1 by the written routes, which I rechecked, and no section claims a status from that development.


Pull request: #8434 (roadmap/pressure-laws-and-tagged-packets-part-vii at 5d7b690)

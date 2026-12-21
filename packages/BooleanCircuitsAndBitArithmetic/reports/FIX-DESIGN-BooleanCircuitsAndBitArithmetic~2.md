# FIX-DESIGN-BooleanCircuitsAndBitArithmetic~2: repair of the design review, round 2

Files changed: `packages/BooleanCircuitsAndBitArithmetic/design/README.md`,
`packages/BooleanCircuitsAndBitArithmetic/design/plan.json`,
`packages/BooleanCircuitsAndBitArithmetic/sources.toml`.

All findings, small corrections and notes were checked against the sources and the sibling texts.
Every one holds, so nothing is disputed.

## F01 (P2) — applied

Summary, gate-equations bullet: "for one output, a row … is accepted exactly when …" → "for a
circuit with one output and at least one input or gate, a row … is accepted exactly when …".
Arithmetic bullet: "Over B₂, n-bit addition …" → "For n ≥ 1, over B₂, n-bit addition …", which also
covers 6.1 and 6.2. Both bullets now carry the hypotheses of 3.5, 5.1, 5.3, 6.1 and 6.2.

The other Summary bullets were checked for the same gap: 2.1 has n ≥ 2, 2.5 has n ≥ 6, 2.3 has its
finiteness hypothesis, and 8.3–8.4 hold at h = 0 and h = 1. One related fix (N03): "its depth the
longest chain of gates" → "… ending at an output".

Evidence: at n + s = 0 the empty row passes vacuously and 𝒯 = ∅, as the Check of 3.5 shows. At
n = 0 the formulas give 5n − 3 = −3, 2n − 1 = −1 and 4n − 3 = −3.

## F02 (P2) — applied

7.4, rationals: "The rationals p/r in lowest terms with …" → "For a ≥ 0 and b ≥ 1, the rationals …".
The route now says which products are taken: each numerator, repeated in its top bit to W bits,
times a denominator's word (6.1 with lengths W and b), keeping the W low bits. These bits are the
two's-complement words because |p·r′| < 2^(W−1). A new Check covers b = 0 (bound −6a − 3).

Evidence: at b = 0 the bound is 2(0 − (5W − 3)) + 4W − 3 = −6W + 3 = −6a − 3, and no r satisfies
1 ≤ r < 1. Also, 6.1 is stated only for lengths ≥ 1.

**Same pattern elsewhere.** I checked every count with a subtraction in the README. Three more
bounds become negative, or rest on 6.1 outside its range, when a parameter is 0. All three are
repaired the same way:

- **7.2, first bullet:** "For N ≤ 2^w" → "For 1 ≤ N ≤ 2^w".
  - At N = 0, w = ⌈log₂ 0⌉ = 0 and N < 2^0, so the "w − 1" clause gives −1.
  - Check added: N = 0 gives −1; N = 3, w = 2 gives ¬(u₁ ∧ u₀), one gate.
- **8.1, numeral instance:** now reads "For w ≥ 1 and the numeral order … at most 8w − 3 gates and
  depth at most 2w + 1". At w = 0 the old text gave −3, and 5.3 needs n ≥ 1.
- **6.3:** "For w ≥ 1, the w low bits …".
  - The route uses 6.1, whose lengths are ≥ 1.
  - The range [−2^(w−1), 2^(w−1)) means nothing at w = 0.
  - Lean core's `BitVec.toInt_mul` is stated through `Int.bmod (2^w)` (Init/Data/BitVec/Lemmas.lean
    at the pinned toolchain); with w ≥ 1 that reading gives exactly this range.

plan.json follows each change: statements and hypotheses of 6.3, 7.2, 7.4 and 8.1, and the tests
"b = 0" and "N = 0".

## Small corrections and format notes

All applied; none disputed.

- **C01.** The comparison under Scope and ownership was checked against NEXPNotSubsetPPoly at its
  open head. Its Conventions and Layer 1 fix no basis. The comparison now says that its circuits are
  finite and acyclic, with one output and size the number of gates, and that it fixes no basis. A
  one-output circuit of 1.1 over a basis containing negation satisfies the Checks on circuits of that
  layer, which are listed.
- **C02.** NoPatchRuleByDiagonalization (Parts I, IV, V), ArithmeticTensorProductFormulaPartIV and
  PartVIII, and LocalCertificationOfGraphProperties are in none of these places: content main, the
  open roadmap pull requests, the board packages, or the merge order. Changes:
  - Downstream consumers now opens by saying these six entries are planned roadmaps, and that each
    entry says only what it is to take. The two sentences that described their contents are
    removed: "its triangular systems …" and "derivability … of Part I is 1.5".
  - The PartVIII line was merged by mistake into the PartIV bullet; it is now its own bullet.
  - The Scope comparison keeps only ArithmeticTensorPricesPartII §8.1, read at its head: a step adds
    a Boolean function of at most max(4, w) bits at hand, and constants are free.
  - plan.json `consumers` now says "planned; is to take …".
- **C03.** I fetched and read three OAI26lib files below lean/OAI/NumberTheory/HeckeWeil/Flats
  (`OAI26lib` lines are lines of the worker's extraction):

  | File | Declarations read | Form of | Where in OAI26lib |
  |---|---|---|---|
  | Sort/Reorder.lean | `route_data` with `packet` and `key` | 9.1 | lines 93–127 |
  | Sort/Reorder.lean | `Gates.reorder_wire` | 9.2 | lines 154–171 |
  | Sort/Batch.lean | `fill`, `deliver`, `deliver_batch` | 10.1 | lines 16–72, 119–139 |
  | Sort/Batch.lean | `Gates.batch_wire` | 10.1 | lines 147–166 |
  | Deploy/LoadTag.lean | `ordered_iff`, `verify_iff` | 10.4 | lines 43–74, 193–196 |

  These are now cited as locators at 9.1, 9.2, 10.1 and 10.4, each saying how the form differs. The
  Sources convention now reads "'Proved here' means that no published source states the statement or
  the count; where OAI26lib is cited beside it, that development has a form of the statement". This
  also settles the earlier mismatch with 3.5, 4.2, 7.2 and 7.3, which were already "Proved here;
  OAI26lib: …". The path convention, the References entry and the manifest's OAI26lib entry are
  updated to match (locator, cited_for, version_note with the three SHA-256 values).
- **C04.** Checked in DSL.lean (OAI26lib lines 141–156):
  - `Codec.option` has flag `isSome`, so 1 marks an element.
  - `Codec.sum` restricts the product of the two option codes, on 2 + w + w′ bits.

  The locator of 7.3 now says this, and adds that the three bounds also hold for those codes:
  - option: c + (w − 1) + 3 = c + w + 2;
  - sum: (c + w + 2) + (c′ + w′ + 2) + 3 = c + c′ + w + w′ + 7, from one ⊕ of the flags and two ∧.
- **C05.** §8.2 is dropped from the needs of 8.3 and 9.1, and §2.1 from 2.5, in the README Needs
  lines, the Dependencies paragraphs of Layers 2, 8 and 9, and plan.json.
  - 9.1 now needs ComparisonSortingAndSelection §§4.1 and 4.2 (the zero–one principle).
  - Its route names that step: "by the zero–one principle the network sorts the records".
- **N01.** 8.3: "stays bitonic when split anywhere and the two parts interchanged" (seven words
  shared with batcher1968 line 366) → "remains so under every cyclic rotation".
- **N02.** "Later:" is removed; that bullet now begins "Roadmaps that meet these objects without
  citing this one:". "toolchain v4.37.0-rc1" → "at the toolchain of the pin".
- **N03.** 3.3: x_1, …, x_n → x_0, …, x_(n−1). 1.1 gets a clause (Savage, Definition 2.2.3,
  savage1998 line 233): Savage's depth counts the longest path through the whole circuit. It exceeds
  the output depth used here only when a gate is unused, and deleting such gates makes the two equal,
  so D_Ω(f) is the same under both. plan.json 1.1 carries the same note.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary 3.5 with n + s ≥ 1 | (n,s) = (0,0); (0,1), gate ¬(0) as output; (1,0), output x₀ | (0,0): 𝒯 = ∅ and the empty row passes, so excluded; (0,1): 𝒯 = {(0,0…)}, a row passes iff y₁ = (0,…); (1,0): 𝒯 = {(1)}, (0) fails | holds | Summary |
| Summary arithmetic, n ≥ 1 | n = 0, 1 | n = 0: −3, −1, −3, 3, 0; n = 1: 2 gates and depth 1, 1, 1, 11 | holds for n ≥ 1 | Summary |
| 7.4 rationals | (a,b) = (0,0), (1,0), (0,1), (1,1), (1,2) | b = 0: −3, −9; (0,1): W = 2, bound 9, set {0}; (1,1): W = 3, bound 15, \|p·1\| ≤ 1 < 4; (1,2): W = 4, bound 2(8 + 17) + 13 = 63, \|p·r′\| ≤ 3 < 8 | holds for b ≥ 1 | hypothesis, route, Check |
| 7.2, first bullet | N = 0, 1, 3, 4 with w = clog N or w = 2 | N = 0: w − 1 = −1; N = 1, w = 0: constant 1, 0 gates; N = 1, w = 2: NOR, 1 ≤ 2; N = 3, w = 2: ¬(u₁ ∧ u₀), 1 = w − 1; N = 4, w = 2: 0 gates | holds for N ≥ 1 | hypothesis, Check |
| 8.1, numeral instance | w = 0, 1, 2 | −3; 5 gates, depth 3 (as the Check says); 13 gates, depth 5 | holds for w ≥ 1 | hypothesis |
| 6.3 | w = 0, 1, 2 | w = 0: 3 gates, range meaningless; w = 1: 1 gate, (−1)(−1) = 1 outside [−1, 1), low bit 1 has toInt −1; w = 2: as the Check | holds for w ≥ 1 | hypothesis |
| 7.3 for the OAI26lib codes | option with w = 1, 2; sum with c = c′ = 0, w = w′ = 1 | option: c + 3 for both w = 1 and w = 2; sum: f ∨ ¬u per side (1 gate) + 3, so 5 ≤ 9 | holds | locator sentence |
| 1.1 depth versus Savage | inputs x; G₁ = ¬x; G₂ = ¬G₁; output x | output depth 0, Savage depth 2; after deleting G₁ and G₂, both 0 | holds | clause |
| 8.3, 9.1, 2.5 needs | routes reread | 8.3: CSS §4.2 and `apply_comp_of_monotone` only; 9.1: zero–one principle and `Tuple.eq_sort_iff`; 2.5: log₂ bound 59.55 < 64 at n = 6 uses 2.4 only | no circuit or 2.1 input | needs dropped |
| NEXP comparison | 1.1 over a basis containing ¬ | identity: 0 gates; ¬x: C = 1, neither constant nor a coordinate; constant on 0 inputs: 0 gates; a gate reads l < k only | holds | text |

## Checks run

Dependency check:

    candidate: BooleanCircuitsAndBitArithmetic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 63 roadmaps, 224 edges, 0 problem(s)

No UPWARD and no CYCLE line.

Section check:

    sections: 0 finding(s) against be383f16f886 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Other checks:

- **Citations** (`roadmaps resolve` on the edited README): cross-roadmap citations found nowhere:
  none. Lean names found nowhere: none. The tool notes it did not check Lean names outside
  TauCetiRoadmap. No backticked name was added in this round.
- **Manifest** (`sources check`): 0 problems.
- **Lean:** a design has no `Suggested.lean`, so no `#check` comparison was run and nothing was
  elaborated.

## For the maintainer

- **No ids changed.** No section, layer or heading was renumbered or renamed.
- **Scheduling edges removed:** 8.3 → 8.2, 9.1 → 8.2 and 2.5 → 2.1. 9.1 gains ComparisonSortingAndSelection §§4.1–4.2, which the depcheck already counted through 8.2. The bitonic networks (8.3, 8.4) and the key fact 9.1 are no longer scheduled behind the arithmetic of Layers 4–5.
- **Ownership:** no new construction was added. The two comparisons were checked against NEXPNotSubsetPPoly and ArithmeticTensorPricesPartII at their open heads.
- **Manifest:** OAI26lib now covers six files of openai/math (three under Transcendence, three under HeckeWeil/Flats), still under one key.
- **Text not acted on:** none was suspicious.

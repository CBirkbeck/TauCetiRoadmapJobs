# FIX-RT-NoPatchRuleByDiagonalizationPartVI~2: repair of red-team round 2

Both passes of round 2 (RT-NoPatchRuleByDiagonalizationPartVI~2a and ~2b) accept the roadmap and raise no finding (no R or F item). They raise one small correction (~2b/C01) and three format notes (~2a/N01, ~2a/N02, ~2b/N01). Three are applied. ~2a/N02 asks for a change to a part of `design/plan.json` that this round may not edit, so it gets the section below. Changed files: `packages/NoPatchRuleByDiagonalizationPartVI/README.md` (two sentences) and `packages/NoPatchRuleByDiagonalizationPartVI/additions/noncrossing-split.md` (one line). `Suggested.lean`, `additions.json`, `additions/noncrossing-split.lean`, `sources.toml`, `metadata.toml` and `design/plan.json` are unchanged.

## RT-NoPatchRuleByDiagonalizationPartVI~2a/N02 (format note) — not actionable in this package: the brief lets a repair edit only the top-level `gaps` list of `design/plan.json`, and the stale "§6.5" is in its `suppliers` list

The note is true. In `design/plan.json` the `suppliers` entry for SymbolicMethodAndCombinatorialClasses still reads "§6.5 (addition at the end of Layer 6)", and its `what` field reads "§6.5, the section this roadmap adds …". The `gaps` entry `noncrossing-split` already says "§6.6, after §6.5", which matches `additions.json` (`"id": "6.6"`), the unit and the README.

This round may edit only the plan's top-level `gaps` list ("nothing else in it changes"). The `suppliers` list is the accepted design's record, so it is left as it is. Nothing the worker or a reader uses is affected:

- `additions.package_problems` reads the `gaps` list and returns `[]` (below).
- The README, the unit and `additions.json` all carry 6.6.

A maintainer who edits the design record can change both strings to "§6.6".

## Small corrections and format notes applied

- **~2b/C01 (small correction), applied.** In the Uses paragraph of 5.4, "the bounds of pieces (5.3)" → "the bounds of pieces (the definition that opens 5.3)". Also "it replaces 5.1, 5.2(b)–(c) and 5.3 by exact expansions" → "… and 5.3(a)–(c) by exact expansions".
  - This now matches filed §14(c): "the bounds of pieces (§13, first paragraph)" and "replaces §§11, 12(b)–(c) and 13(a)–(c)".
  - Checked in the library: the cached `AlgebraicGeometry/FunctionFieldBSD/SpectralPrices/Exact.lean` of OAI26lib at 25d68c0 imports PatchFinish and applies `Piece.Bounds.masked` (OAI26lib Exact.lean line 178). That is the definition opening 5.3, through 5.4(a)(iv). The same file has its own `depth_lemma` (line 105) and `straighten` (line 143) modulo m, and calls none of `clip`, `edge_expansion` or `Polygon.Approx.exact_expansion` (5.3(a)–(c)).
  - Pattern search: no other sentence of the README cites "5.3" for the bounds of pieces. The Scope bullet "(5.3)" lists the whole section's content, and the Needs line of 5.4 cites 5.3 because the route uses 5.3(c); both stay.
- **~2b/N01 (format note), applied.** The Check "Equality is no rectangle" of 3.1 now opens "For w ≥ 1, on s = 2 positions …".
  - At w = 0 the only w-message is (0, 0), so y = ((1, 0), (1, 0)) is not a boundary value, and [x_0 = x_1] is the constant 1, which is a rectangle.
  - Pattern search: the other Checks that use the signal (1, 0) are of different kinds and need no bound on w. Those are the area witnesses of the Conventions and 2.1, the flow Check of 2.2 (signals in ℚ²), and the Check of 2.3, which uses a signal that does not fit. The Check "One bit" of 1.1 already says w = 1.
- **~2a/N01 (format note), applied.** In `additions/noncrossing-split.md`, "*Needs:* 6.1." → "*Needs:* §6.1.", the form the last unit of that layer (6.5, "*Needs:* §§6.3–6.4; …") writes. The id and its meaning are unchanged; `additions.package_problems` still returns `[]`.

## Checks

- Elaboration, `lake env lean packages/NoPatchRuleByDiagonalizationPartVI/Suggested.lean` from the content checkout: exit 0. The only output is five warnings "declaration uses `sorry`", at lines 159, 384, 408, 441 and 455: the five theorems `crossingRule_iff_twoErrorCrossingRule`, `Polygon.isThin_eval`, `Polygon.straighten`, `crossingRule_imp_patchRule` and `crossingRule_imp_patchRule_darts`. There are no errors and no `TauCeti.*` imports to build. The file is unchanged in this round.
- Signatures: the worker's scratch file with `#check @name` for all 48 declarations was elaborated once (exit 0, 48 types printed). The body of that file is `Suggested.lean` as it stands, and no declaration changed in this round, so the elaborated types are those recorded in the worker's signature list. None has lost a binder. Nothing changed.
- Dependency check:

      depcheck: 80 roadmaps, 298 edges, 0 problem(s)

  No UPWARD or CYCLE line.
- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalization (#7807 at 665c444); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
      sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Additions: `tauceti_roadmap_worker.additions.package_problems(package, "NoPatchRuleByDiagonalizationPartVI", plan, content/TauCetiRoadmap)` returns `[]`.

No gate failure was listed for this round.

## Adversarial pass on what changed

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.1, Check "Equality is no rectangle" | w = 0; w = 1 with x = ((0, 0), (0, 0)), y = ((1, 0), (1, 0)), l = (0); the decomposition into rectangles at w = 1 | w = 0: Msg_0 = {(0, 0)}, y is no boundary value, π ≡ 1 and π(splice_l(x, y))·π(splice_l(y, x)) = 1 = π(x)·π(y), a rectangle. w = 1: splice_l(x, y) = ((0, 0), (1, 0)) and splice_l(y, x) = ((1, 0), (0, 0)), both π = 0, product 0, against π(x)·π(y) = 1·1 = 1. Σ over the 4^1 = 4 messages a of [x_0 = a]·[x_1 = a] = [x_0 = x_1] | true for w ≥ 1, false as a non-rectangle at w = 0 | "For w ≥ 1" added |
| 5.4 Uses: what the residue proof takes from 5.3 | the cached Exact.lean against the declarations of 5.3: `Piece.Bounds` (definition), `clip` (a), `edge_expansion` (b), `Polygon.Approx.exact_expansion` (c) | `Piece.Bounds.masked` occurs (OAI26lib Exact.lean line 178); `clip`, `edge_expansion`, `exact_expansion` occur 0 times; its own `depth_lemma` and `straighten` (modulo m) occur at lines 105 and 143 | uses the definition, replaces (a)–(c), as the corrected sentence says | two phrases of the Uses paragraph |
| Unit 6.6, Needs line | the supplier's Layer 6 on main: its Needs lines "*Needs:* 4.1.", "*Needs:* 5.1." and, for the last unit 6.5, "*Needs:* §§6.3–6.4; …" | both forms occur in the supplier; "§6.1" is that roadmap's own section 6.1 (Triangulations), the same id as before | same need, written as the layer's last unit writes it | sign added |

## Citations of the changed sections

The two README sentences changed in 3.1 and 5.4 add or change no citation of another roadmap. The Uses paragraph is prose outside the Needs line, and its citations of PlanarPricesInPositiveCharacteristic §§2.3 and 3.2 are unchanged. The unit's Needs line cites its own roadmap's section:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| unit SymbolicMethodAndCombinatorialClasses §6.6 | SymbolicMethodAndCombinatorialClasses §6.1 | main, `### 6.1 Triangulations` | yes | crossing diagonals of the convex polygon and triangulations as maximal sets of pairwise noncrossing diagonals; written "§6.1" in place of "6.1" |

## For the maintainer

- No name of `Suggested.lean` changed, and no section id of this roadmap changed; no other roadmap's citation is affected.
- `design/plan.json` still names the addition "§6.5" in its `suppliers` list (~2a/N02 above). The worker's tooling reads only the `gaps` list, which is correct.
- Ownership against open pull requests was not re-checked in this round: no statement or construction was added.

## Beyond the filed text

- Nothing new. The Check of 3.1 whose scope is now stated (w ≥ 1) was added by the package beyond the filed text. Filed §5 has only the Check of the margin.

## Doubts about the filed text

- None.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §5 Signed representatives on a cut | 3.1 | same. Only the package's own Check "Equality is no rectangle", which is beyond the filed text, gained "For w ≥ 1" |
| §6 Non-crossing chords and interval trees | 3.2, and the unit SymbolicMethodAndCombinatorialClasses §6.6 | moved, as before. The unit's Needs line now writes "§6.1" in place of "6.1"; statement and route are the same |
| §14 Masks and the step from the crossing rule to the patch rule | 5.4 | reworded. The Uses paragraph (filed §14(c)) now says "the definition that opens 5.3" and "5.3(a)–(c)", as filed §14(c) says "§13, first paragraph" and "13(a)–(c)"; statements (a)–(d) are unchanged |

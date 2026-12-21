# Triage report: TARGET-NoPatchRuleByDiagonalization (#40685)

Verdict: **design**. Name NoPatchRuleByDiagonalization, no base. The binding decisions are in `packages/NoPatchRuleByDiagonalization/target.md` (D1–D7).

## What was searched

- **The filed text.** `packages/NoPatchRuleByDiagonalization/filed.md`, read whole (§§1–13 and the form fields).
- **Open targets and designs on the board**, compared by object:
  - Parts II–X of this roadmap (#40722, #40844, #40748, #40750, #40782, #40785, #40846, #40917, #40922);
  - BooleanCircuitsAndBitArithmetic (`packages/BooleanCircuitsAndBitArithmetic/target.md`);
  - EdgeSeparatorsOfMinorSparseGraphs (`packages/EdgeSeparatorsOfMinorSparseGraphs/target.md`);
  - LocalCertificationOfGraphProperties (#40836; its issue text, read only);
  - ControlledPermutationNetworks (#41520; its issue text);
  - the ArithmeticTensorProductFormula parts IV–X and the PressureLawsAndTaggedPackets parts (from their board statements).
- **Roadmaps, main and open pull requests,** with `roadmaps grep` for "patch rule", "compression property", "host diagonal|HostDiagonal", "soup", "Tensor/Diagonal|D/Flavor|Diagonal/Final", "NoPatchRule" and the citations of ArithmeticTensorPricesPartII §8.1. Hits:
  - #6991 (ArithmeticTensorPricesPartII) and #7654 (PlanarPricesInPositiveCharacteristic, with ArithmeticTensorPrices);
  - nothing relevant on main; the "soup" and "compression property" hits there are unrelated.
  - "NoPatchRule" matches nothing, so the name is free.
- **The two supplier READMEs, read in full at their heads.**
  - ArithmeticTensorPricesPartII at #6991: §8.1, §5.3, Scope and ownership, `Suggested.lean`.
  - PlanarPricesInPositiveCharacteristic at #7654: Conventions, Layers 2–3, Downstream consumers, Scope and ownership, Exact supplier contracts, `Suggested.lean`.

  Each was compared with the board's package copy; the numbering is the same.
- **Merge order** (`merge-order/ORDER.txt`): ArithmeticTensorPrices at 516, ArithmeticTensorPricesPartII at 517, PlanarPricesInPositiveCharacteristic at 520. BooleanCircuitsAndBitArithmetic, EdgeSeparatorsOfMinorSparseGraphs and LocalCertificationOfGraphProperties are not in it.
- **Main.** PlanarMaps §1.1 and LaplacianSpectraAndSpanningTrees §11.3 exist (the filing's comparisons).
- **Mathlib at the pin.** Confirmed `AddCircle.norm_eq` (Analysis/Normed/Group/AddCircle.lean), `Int.testBit` (used in Data/Int/Bitwise.lean), `Nat.clog` (Data/Nat/Log.lean), `ZMod`, `Multiset`, `finsum`.
- **Tau Ceti at the pin.** No port maps, soups, patch rule or derivability.

## What was found

1. **ArithmeticTensorPricesPartII §8.1 (#6991)** already states the dyadic argument:
   - every definition of the filed §§2, 3 (derivability, presentations), 4 (maps, area identity) and 5–7 (hosts, soups, patches, kits, cost gates, slabs, compression), in the dyadic reading;
   - inputs (a)–(e) with locators only;
   - the assembly, route steps 1–3.

   Its headline is `not_crossingRule`. The failure of the patch rule in the dyadic reading is used inside its route but never stated.
2. **PlanarPricesInPositiveCharacteristic (#7654)** already states the residue reading:
   - the residue reading at m with five changes (§2.1);
   - the port-map vocabulary and the seven classes as its §2.2(a)–(g): (OL), (SR), (NS), (PC), (CS), (GA), (MS), with route outlines;
   - polygons (§2.3);
   - the inputs at m (§2.4);
   - the failure at every m (§2.5).

   Its Scope and ownership claims §§2.2 and 2.3 "for both readings". The filing does not mention §2.2 at all, and its Part I §§9–10 restate it.
3. **The filed PP locators are stale.** They follow an earlier numbering: §1(a) is now §2.1, §1(b) is §2.4, §1(c) is §2.5, §2 is Layer 3, §2(a) is §3.2, §2(b) is §3.3, and §3 is Layer 4. target.md D4 has the table.
4. **Three general suppliers filed for this family** each name Part I as a consumer:
   - BooleanCircuitsAndBitArithmetic, whose triage asks Part I §3 to import derivations (§1(c)) and presentations (§7(b)) and to state the bridge;
   - EdgeSeparatorsOfMinorSparseGraphs, whose minor-sparsity is the comparison for k-sparsity;
   - LocalCertificationOfGraphProperties (port maps with k ports, environments, name and sum schemes).

   None plans the diagonal argument.
5. **ControlledPermutationNetworks** is written for other assemblies (zeros, rank, Ш) and does not touch this argument.
6. **The Lean locators of the filed Source lines agree with the files at openai/math commit 25d68c0.** Witnesses, in the worker's extractions:
   - `OAI26lib` (Flavor.lean) lines 15–47: the reading, `cash`, `modulus`, `Expands`; this is file lines 11–43.
   - Near.lean: `Near` and `err` at file lines 22–25; `trans` 73, `trans_budget` 81, `sum_budget` 107, `diag` 112.
   - Final.lean: `PhaseA` 24–27, `diagonal_impossible` 33–43, `NoCrossing.assemblyStep` 46–55.
   - SpectralPrices/NoPatch.lean: `no_patch` 19–31, with the seven class terms and four step terms.
   - Soup.lean: `Soup` 70, with a nonempty coordinate set at 76; `Valid` 102; `val` 116; `val_by_pin` 143; `Paired` 181; `Host` 189; `val_eq_one_add` 203.
   - SoupFast.lean: `Emissions` 57, `FastData` 83, `FastA`/`FastB` 100–102, `PhaseB` 112.
   - Host.lean: `Fast` 60–62, `HostDiagonal` 67.
   - GrammarSpec.lean: `Slab` 36, `Compression` 80, `HasCompression` 114–120, with the family indexed by any `Type`; `PatchImpliesCompression` 123.
   - PatchSpec.lean: `Piece` 32, `Bounds` 52, `CanExpand` 61, `PatchRule` 76, `CrossingImpliesPatch` 82.

   The other files were read through the sources service into a scratch manifest, not into the package manifest.
7. **Mathematical checks**, redone by hand:
   - the scale construction: 2uf ≤ u² < 2^(2u) for f ≤ u/2;
   - nearness (iii): 2^(−a) + 2^(−b) ≤ 2^(−c) for a, b ≥ c + 1;
   - nearness (iv): |1 − μz| ≥ 1 for μ ≥ 2, and it fails at μ = 1;
   - the budget f(n) = B(10^24·32^n) satisfies f(n)^32 = f(n + 1);
   - 1/4 + 1/4 < 1;
   - the `AddCircle` comparison, by `AddCircle.norm_eq`: the norm is the distance to μℤ, and that distance is attained.

   No error found.

## Why this verdict

- **Not a duplicate.** The reading as one parameter, the nearness calculus in every reading, sockets and decks, looms, the pin regrouping, the conditional named inputs with their class hypotheses, and the dyadic failure of the patch rule are owned nowhere. The nine filed Parts need this hub.
- **Not a Part II.** The target continues two roadmaps at once. Its subject is not tensor prices, and nine Parts already carry its name.
- **Not a merge.** No open target or design plans the argument. The general suppliers share single definitions only.
- **Binding change.** The filing's "stated there and here" for the definitions of AP2 §8.1 and PP §2.1, and its restatement of the classes, are overruled. Part I cites ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §§2.1, 2.2, 2.4 and 2.5. It owns only the reading-parametrised layer over that imported data, plus the formats and statements listed in D3.
- **Direction of supply.** The roadmap is placed after position 520, as a consumer. Moving ownership the other way is offered to the maintainers in Risks 2, with its cost.
- **Unconditional theorem.** It is Part X's final target (Part X §10, per its filing), so Part I keeps only the conditional form and a pointer.

## Sources

- **Recorded and certified** in `packages/NoPatchRuleByDiagonalization/sources.toml` (licence class author-page, openai/math, Apache-2.0):
  - `OAI26lib` (fetched file Flavor.lean at commit 25d68c0);
  - `OAI26` (paper.pdf at the same commit; same sha256 as ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic record). §16 begins on printed p. 77: `OAI26` line 244 (table of contents) and line 3578 (heading).
- **Missing texts:** none, so no `needs-references.toml` was written. The service's first attempt, made before `--licence-class author-page` was given, wrote a missing entry; I removed it once the fetch succeeded.
- **Untrusted text.** Nothing in the fetched files or the issue texts asked for any action; nothing suspicious to report.

## Not done here

- No README, `Suggested.lean` or plan was written. That is the design's job.
- The general suppliers' merge-order positions are undecided. target.md D5 and Risks 3 say how the design should cite them in the meantime.

# Triage report: TARGET-ArithmeticTensorProductFormulaPartVIII (board issue #40870)

**Verdict: `part-ii`.** Name ArithmeticTensorProductFormulaPartVIII, base ArithmeticTensorProductFormula. The brief for the design is `packages/ArithmeticTensorProductFormulaPartVIII/target.md`. The manifest `packages/ArithmeticTensorProductFormulaPartVIII/sources.toml` checks with 0 problems. No `needs-references.toml` request is made.

## Why this verdict

- **Not a merge.** No open target or design plans permutation calls with guess-and-check, colour pairing by circuits, radix reduction of calls, unique-neighbour peeling, catalyst boxes or the advance. The other parts of the family are suppliers (Parts I, III, IV, V) or consumers (Parts IV and IX). ControlledPermutationNetworks (#41520) treats switch networks and puts routing algorithms outside its scope. Details below.
- **Not a duplicate.** No roadmap on main, no open roadmap pull request, no board package and neither pinned library owns these objects (searches below). Three general statements have partial owners on main: EG2 3.1 and Layer 2, and CB 5.1–5.2. They become additions there, and one clause is already in Tau Ceti.
- **`part-ii` of ArithmeticTensorProductFormula.**
  - Part I's accepted design assigns "the press and the speed theorem" to the later parts, and names this part as a user of its 3.1.
  - Part IV's filing states the speed class with this part as its route.
  - The target starts where Parts I–V stop.
  - Base Part I, as for Parts II–V.

## What was read

- **The filing.** `packages/ArithmeticTensorProductFormulaPartVIII/filed.md`, read whole: §§1–14, Scope, statuses, Owned elsewhere, Notation, Needs, Source lines, "Why it matters", Known sources, Licence.
- **Part I's accepted design.** `packages/ArithmeticTensorProductFormula/design/README.md`: Conventions, Layer 3 (3.1 views), "Downstream consumers" (it lists "ArithmeticTensorProductFormulaPartVIII uses 3.1"), "Scope and ownership".
- **Part IV.**
  - Its filing (board issue #40862, read as data): §§1–8 and 10, Notation, Owned elsewhere. §8(S) reads "Route: Part VIII §14(c)".
  - Its triage, which is on its board branch and not yet merged (commit d44c6d916, `packages/ArithmeticTensorProductFormulaPartIV/target.md`): numbering tables (Part I, Part III, BCBA), G1–G5, C1–C10, Consumers. It lists this part's citations of §§1–7, 8(S), 9, 10(e)–(f).
- **Part V's triage.** `packages/ArithmeticTensorProductFormulaPartV/target.md` and its report: F1, F6(iii), F7, G1–G6, C1–C12. Its Consumers line for Part VIII (§§1(b), 1(vi), 2(e), 7, 7(b), 7(iii) for 𝒞_ℚ) matches this filing.
- **Part III's triage.** `packages/ArithmeticTensorProductFormulaPartIII/target.md`: §2 is flats, 2.1 in the submitted design, as tabulated by Part V's triage at #41682.
- **The filings of Parts VI, VII, IX and X** (board issues #40867, #40869, #40875, #40876, read as data). Every mention of Part VIII, and every use of the words fabric, mixer, finish, query, bank, call, hide, twin, contract, stage and Speed/.
- **ControlledPermutationNetworks** (board issue #41520, read as data): its Scope, §5 (rearrangeable networks, partitions) and §9 (comparison with comparator networks and circuits). Its "Not in this roadmap" lists routing algorithms and their running time.
- **BooleanCircuitsAndBitArithmetic.** `packages/BooleanCircuitsAndBitArithmetic/design/README.md`: headings, 10.4, "Downstream consumers" (it lists "ArithmeticTensorProductFormulaPartVIII: Layers 1 and 2"), "Scope and ownership". It has no permutation routing.
- **On main:**
  - ExpanderGraphsPartII: README Layers 1–3, Scope; Suggested.lean `isBipartite_n_r_vleft`, which forces `#G.vertices = 2 * n`, and `isBipartiteVertexExpander`, `Ω`, `allGraphs`, `allGraphsH`, `bipartite_vertex_expanders_exist`.
  - ChernoffBoundsForBoundedSums: Layer 5 (5.1, 5.2) and Scope, which says Hoeffding's sub-Gaussian inequality for independent sums is Mathlib's.
  - ExpanderCodes: Scope, which excludes Sipser–Spielman codes and vertex expansion.
  - ExpanderConstructions: Scope, which excludes lossless expanders.
- **ExpanderWalksAndCodes** (#3017, at its head, `roadmaps show`): its "Not treated here" lists lossless expanders and unique-neighbour codes.
- **The merge order** (`merge-order/ORDER.txt`): AP2 519, Part I 520, PP 522, Part II 524, BCBA 544. Parts III–V are not in it yet.

## Searches (ownership and duplication)

`roadmaps grep` (README and Suggested.lean, main and every open roadmap head), case-insensitive:
- **No match:** "permutation call", "guess-and-check", "columnsort", "catalyst", "return rail", "fast function", "taggable", "Benes", "Beneš", "unique neighbor".
- **"radix":** only a radix-2 FFT remark (StructuredBlockOperators #260) and unrelated hits.
- **"unique-neighbour" / "unique neighbour":** ExpanderWalksAndCodes's out-of-scope line, plus matching and graph-theory remarks (MatchingTheory, MatchingPolynomial, StronglyRegularAndMooreGraphs, McKaySkewGroup, CountableStructureSpacesPartII). None is a unique-neighbour property of expanders.
- **"lossless":** the out-of-scope lines of ExpanderWalksAndCodes and ExpanderConstructions; the rest is unrelated (source coding, operator ideals).
- **"sub-Gaussian" / "subgaussian":** SelfAffineCarpets (#3909), ApproximateNashEquilibria, BestArmIdentification, AlmostPeriodicityAndBohrSets. All concern independent sums or Hoeffding's lemma; none concerns sampling without replacement.
- **"sampling without replacement":** only CB Layer 5 and Completed/Exchangeability.
- **"routing", "sign sum":** unrelated hits.
- **The name "ArithmeticTensorProductFormulaPartVIII":** no match on main or in any open pull request. There is no such folder on main, and the open-pull-request index has no roadmap of the family.

`roadmaps overlaps`:
- ExpanderGraphsPartII: no open pull request changes it.
- ChernoffBoundsForBoundedSums: no open pull request changes it.

Board packages:
- No package plans additions to EG2 or CB (grep of every `additions.json`, `target.md` and design README).
- The board packages index lists no package under review.

Libraries:
- **Tau Ceti:** `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding` and `prefixLaw_permutedPopulation_of_le` (Probability/Exchangeability/PermutedPopulation.lean): a uniformly permuted population read along an embedding is a sample without replacement. That is the filed addition's clause (2).
- **Tau Ceti:** `sampleWithoutReplacement` (Probability/PopulationSampling/Finite.lean).
- **Tau Ceti:** expanders only as rotation maps and spectral statements (Combinatorics/Expanders/RotationMap).
- **Mathlib:** `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc` (Probability/Moments/SubGaussian.lean), Hoeffding's lemma.
- Neither library has permutation calls, sign sums over calls, pairing circuits or unique-neighbour statements.

## Overlap with open targets and designs (step 0)

- **Parts IV and V.** Suppliers. Part IV states the speed class; this part proves it (brief C4, the same boundary Part V's triage set for soundness and the barrier). Part V owns frames and the orientation class; this part uses them in §§9–10 only.
- **Part VI.** Its fabric is a frame with widths at positions and ports, and its mixer is an additive bijection of 𝔽₂-spaces. These objects differ from §5's fabric (relations indexed by encoded knobs with circuits) and §7(c)'s mixer (a permutation of I × [b]). That is a name clash (brief C5), not an overlap.
- **Part VII.** Its finish is the finish map of a processor (Part IV §9), and its stages belong to stocks. Again a name clash.
- **Part IX.** Consumer. It cites §14(c) and the instances of the pairing and radix classes (Speed/Radix/Pair.lean:145, Speed/Radix/Proof.lean:138, as filed there).
- **ControlledPermutationNetworks.**
  - Its objects: rearrangeable switch networks (every permutation of 2^n points from 2n − 1 fixed layers), controlled reversible gates, and permutations respecting a partition by a network (its §5(f)).
  - It does not have: a circuit computing a permutation from two colourings with given populations and applying it to payloads with a gate count, or calls with a validity predicate. It also excludes routing algorithms.
  - A comparison for F1, not a merge.
- **NoPatchRuleByDiagonalizationPartIV/PartV, ActivationOfProjectedProducts, SimultaneousFeasibilityOfPrices, PressureLawsAndTaggedPackets** and the other open targets: other objects, as Part IV's triage also found.

## Locators checked

**OAI26lib.** Fetched through the sources service from the authors' repository at commit 25d68c0 (author-page; the service checked that the URL names the author). The extraction has four header lines, so extraction line = file line + 4. Checked against the filed Source lines; every filed number matched.
- **Goal.lean:** `SpeedAPI` :12 (k ≥ 2, ¬Flat (k + 1)), `DiagonalAPI` :15, `BarrierAPI` :19.
- **Speed/Assemble.lean:**
  - `advance` :14 (extraction line 18);
  - `speed` :26, which takes `radixFee (radixD c.M) ≤ c.r0` and `Boxed c`;
  - `large` :36;
  - `speedAPI` :45 (extraction 49): `[BoxAPI]`, with `[PairAPI] [RadixAPI]` as section variables.
- **Speed/Box.lean:**
  - `boxed` :18 (private);
  - `boxAPI` :33, which takes `[PairAPI] [Stamp.API] [Euc.FrameAPI]`. Its proof uses `data_large (by omega) fail`.
  - The file sets an instance-size option (brief Risk 5).
- **Speed/BoxSpec.lean:** `Layout.contact` :14, `portView` :20, `Catalyst` :23, `BoxInput` :25, `boxView` :27, `Box` :35 (fields coeff, total, balance, price, bank, small, run, gates, spec, visited), `Boxed` :50, `BoxAPI` :53 (k ≥ 2).
- **Speed/RadixSpec.lean:** `pairCost` :9, `PairAPI` :16, `radixFee` :27, `radixExtra` :28, `radixSlots` :29, `RadixAPI` :33.
- **Speed/Common.lean:** `radixD` :11, `Focus` :15, `Layout` :31, `slots` :52, `boxGuess` :54, `boxCost` :56, `toll` :60, `Score` :64, `Score.meter` :75, `ticks` :78, `BoxScore` :80.
- **Speed/Run.lean:** `Query` :10, `called` :14, `valid` :18, `Finish` :25, `weight` :27, `visits` :30.
- **Speed/Hide.lean:** `Hide` :15, `free` :22, `mono` :26, `edge` :29, `atom` :43, `via` :46, `prod` :54, `pi` :70, `piZero` :93, `paidEq` :102.
- **Speed/Twin.lean:** `Side` :17, `L1`–`H2` :119–122, `boost` :123, `Twin` :129, `cut` :218.
- **Speed/Compact.lean:** `pop` :15, `pop_gates` :32, `matchColor` :45, `compact` :88, `pack` :101, `unpack` :104, `pack_gates` :111, `unpack_gates` :121.
- **Speed/Assemble/Finish.lean:** `resize` :18, `combine` :41, `weight_combine` :53, `visits_combine_le` :64, `sum_weight_combine` :73, `weight_coeff` :81, `squeeze` :95, `weight_squeeze` :99, `squeeze_gates` :116.
- **Speed/Radix/Pair.lean:** `pair` :28, `balanced` :66, `glue` :70, `transport` :115, instance `pairAPI` :145. The instance takes no class argument.
- **Speed/Radix/Proof.lean:** `cost` :12, `Reduced` :17, `base` :30, `step` :50, `routes` :87, `realise` :122, instance `radixAPI` :138. The instance takes no class argument; its proof sets t = 2^(d/128) and k = 128·(D − 1), as the filed route of §7(e) says.
- **Speed/Radix/Expand.lean:** `sparse` :22, `richSize` :24, `Rich` :27, `rich_exists` :64, `children` :88, `Fan` :92, `fan_exists` :132. It needs `Nat.card J = children I`; its proof is a union bound of probability < 1.
- **Speed/Radix/Peel.lean:** `privateMask` :61, `nextMask` :66, `take` :71, `drop` :76, `rounds` :92, `states` :95, `pick` :99, `finish` :118, `matching` :141, `dom` :156, `peel` :178. The statement has toll ≤ 2^100·|I| and pick gates 2^100·|I|·(1 + ⌈log₂|I|⌉).
- **Speed/Radix/Potential.lean:** `gap` :26, `potential` :106. The statement has 0 < t ≤ 1, |K| ≤ exp v and the bound v + t²·|I|/2; the proof minimises Σ_k exp(t·gap_k) over permutations and averages over transpositions.
- **Speed/Radix/Greedy.lean:** `Almost` :44, `greedy` :140.
- **Speed/Radix/Fabric.lean:** `Fabric` :168 (filed 167–177).
- **Speed/Radix/Mixer.lean:** `Mixer` :23, `mixer` :134.
- **Speed/Radix/Local.lean:** `verify` :81.
- **Speed/Radix/Repair.lean:** `repair` :83, `prefix_size` :109.
- **Speed/Box/Market.lean:**
  - `margin` :16, 1/(4·radixD M);
  - `Base` :27;
  - `has_base` :47, `[Euc.FrameAPI]`, with 1 ≤ k and ¬Flat (k + 1). It is the only use of the hypothesis, through `FrameAPI.orientation`, and it makes the filed choice of d, h and P.
  - `market` :166, `Data` :192;
  - `data_large` :207, `[Euc.FrameAPI] [Stamp.API]`, with 1 ≤ k;
  - `layout` :235, factor 2·(h + m·h_F)·(4·radixD M).
- **Speed/Box/Quote.lean:** `rate₁` :23, `rate₂` :25, `quote₁` :85, `quote₂` :114, `meter` :153, `credit` :162, `system_credit` :165, `cancel` :183, `charge_pair` :206.
- **Speed/Box/Orders.lean:** `spool` :20, `book₁` :23, `rail` :30, `order₁` :36, `lot` :44, `order₂` :51, `stamp₁` :75, `stamp₂` :81, `color` :113, `Safe` :129, `safe` :132.
- **Speed/Assemble/:**
  - Advance.lean: `populate` :17, `Saving` :22, `Saving.sum` :43, `savingBits` :54 (E·s^320), `savingGap` :55 (E / r^80, natural quotient), `Advance` :59.
  - Iterate.lean: `Track` :20, `first` :25, `nextStage` :47, `last` :96, `iterate` :103.
  - End.lean: `lane` :28, `fast` :85, `exact_eval` :112.
  - Start.lean: `start` :18.
  - Aggregate.lean: `aggregate` :24 … `sum_quote` :69.
  - Contract.lean: `Contract` :19, `pi` :30, `sum` :46, `sign` :59, `push` :69.
  - Solve.lean: `valid_test` :19, `settle_gates` :60.
  - Refine.lean: `Mid` :19, `mid` :29.
- **SpeedSpec.lean** (Part IV's spec): `Partition` :16, `Fast` :47, `Fast.eval` :61, read for the floors.
- **Not read: Speed/Radix/Step.lean.** The sources service could not read it ("returned an unrecognised file, not a document"), so its filed locators (`frame` :50, `run_verify` :249) were not checked. The brief says so at F3. The other files the filing reads only by statement were not fetched: Bank, the remaining Box files, Assemble/{Cell, Grid, GridCalc, Report, Tickets, CellProof, Paths, Lengths, GridView, GridProof, Cut, Waste, Deal, Compile}, and Coin.

**ATG** (`ATG`, author-page, certified; printed pages equal PDF positions, with the running heads at ATG lines 1734, 2514 and 3268 reading 35, 50 and 65):

| Filed locator | Found | Page |
| --- | --- | --- |
| Section 9 | ATG line 1688 | p. 34 |
| Theorem 9.1 (Acceleration under cube exclusion) | ATG line 1775 | p. 35 |
| Lemma 10.2 (Linear-time sparse compaction) | ATG line 2524 | p. 50 |
| Lemma 10.3 (Lifting a short sorter) | ATG line 2533 | p. 50 |
| Theorem 12.1 (Distance changes forced by probes) | ATG line 2798 | p. 55 |
| Lemma 13.1 (One layer of tagged routing) | ATG line 2882 | p. 57 |
| proof of Lemma 13.1: sort by a single call with unique witnesses | ATG lines 3216–3218 | p. 64 |
| proof of Lemma 13.1: "Keeping the order through a radix pass" | ATG line 3229 | p. 64 |
| Lemma 14.1 (Descent to a smaller trivalent stage) | ATG line 3281 | p. 65 |
| paragraph "Distributing the calls" | ATG line 3305 | p. 65 |
| paragraph "Using the original rails" | ATG line 3333 | p. 66 |

ATG's columnsort citation (its reference [25], at ATG line 2529) is not cited, as filed.

**EU** (`OAI26`, author-page, certified; running heads at OAI26 lines 2128 and 3270 read 47 and 71):
- Lemma 10.2 (Compaction with slack): OAI26 line 2148, p. 47.
- Lemma 14.2 (Lifting the length of a sort): OAI26 line 3284, p. 71.

## Mathematics checked by hand

- **The filed addition to EG2 3.1** (unbalanced random expanders):
  - The union bound gives, for each size s, at most [e^(1+A)·A^(r−A)·n·s^(r−A−1)/m^(r−A)]^s.
  - This uses C(n, s) ≤ (en/s)^s, that (em/t)^t increases in t < m, and (t/m)^(rs) ≤ (As/m)^(rs). It is at most 3^(−s) under the hypothesis, since r − A − 1 > 0 and s ≤ K. The sum is at most 1/2.
  - The case r = 16, A = 13 needs e^14·13³·n·K² ≤ m³/3; with K ≤ n/2^256 and m ≥ n/2^101 this holds (2^(−480) ≤ 2^(−303)/3).
  - EG2 3.1's constants (K = n/(e³r⁴), A = r − 2, m = n) do not follow from the addition (brief G5).
- **The filed addition to EG2 Layer 2** (peeling):
  - Every right vertex of N(S′) receives at least two edges of S, so r·|S| ≥ |N(S)| + |N(S′)|.
  - With A ≥ 2r/3 the sets at least halve in each round.
  - A chosen edge's right end receives exactly one edge from the current set, and later sets are subsets. So no two chosen edges share a right end, and the chosen edges form a matching.
- **§6(a):**
  - A set larger than sparse(I) has more than |I|/2^256 elements. So one random pair misses a × b with probability at most 1 − 2^(−512).
  - (1 − 2^(−512))^(2^520·|I|) ≤ e^(−256·|I|), and there are at most 4^|I| pairs (a, b).
- **§7(b) from the CB addition (brief G4).** |σ⁻¹(x) ∩ z| = Σ_(i∈z) 1_x(σ(i)), with mean |x|·|z|/|I|.
  - Clause (1) with b − a = 1, together with Tau Ceti's permuted-population law, gives E exp(t·gap) ≤ exp(t²·|z|/8) for every real t.
  - The union bound then gives v + t²·|I|/8. This is stronger than the filed t²·|I|/2 and holds for all real t.
- **§10(c)** as filed: the chain gives k·ρ_a ≤ k·L + η, and (edge) gives 1 + k·L ≤ k·ρ_a + η. Hence 1 ≤ 2η.

## Sources and requests

- Three sources, all in the authors' own repository at commit 25d68c0, under the keys used by Parts I–V and AP2: OAI26lib, ATG and OAI26 (EU).
- All are certified `author-page`. Each was fetched through the sources service, with `--licence-class author-page --authors "OpenAI"`; the service checked the URL against the author.
- Optional and dropped: Hoory, Linial and Wigderson (Bull. AMS 2006), DOI 10.1090/S0273-0979-06-01126-8. The service got HTTP 403 at the publisher's landing page. No other host was tried, as the rules require. It is not needed, since the filed additions carry complete routes, so no request is filed.
- No text the design needs is missing. `needs-references.toml` is not written.

## Untrusted text

The filing and the other issues were read as data. None of them contained instructions addressed to the triage, commands or requests to change how the work is done. Nothing suspicious to report.

## What the design should do first

1. Read the filing whole, and Part IV's and Part V's triages for their ids.
2. Apply G1–G5 and C1–C9 of the brief: discharge the class hypotheses, extend to k ≥ 1, write the three additions, make the citation and name changes, and convert statuses.
3. Re-check Part III's 2.1, Part IV's and Part V's ids, and BCBA's numbering at their current heads (`roadmaps overlaps`).
4. Choose Suggested.lean headlines from the unconditional statements (brief Risk 5).

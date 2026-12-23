# PKG-NoPatchRuleByDiagonalizationPartX

This package writes out the accepted design of NoPatchRuleByDiagonalizationPartX (phase B and the final statements). The deliverables are:

- `packages/NoPatchRuleByDiagonalizationPartX/README.md`, written from `design/README.md`;
- `Suggested.lean`, new;
- `metadata.toml`, new (`topic = "math.CO"`, `core = true`, as for Parts I–VIII);
- `additions.json`, new (`{"additions": []}`).

`design/plan.json` and `sources.toml` are unchanged. The plan's `gaps` list is empty, so there is no supplier addition and no entry to remove. The mathematics is the design's. The changes are:

- the Lean file;
- one added general clause, 1.3(f), which the Lean statement needs;
- one Check that tests 1.3(f);
- "Lean: …" sentences and a rewritten "Formal statements" convention;
- a Mathlib contract line;
- small wording fixes, listed below.
- the citations of NoPatchRuleByDiagonalizationPartIX on *Needs* and Dependencies lines, now in the bare form (see the section check).

## Headline theorems

| headline | README | at the pins | Lean |
| --- | --- | --- | --- |
| Phase B from one clause: if CP_φ(10^1400, z₀, 10000) holds with threshold T₀, then PB_φ holds with threshold T₀ | 3.4(b) | stated | `phaseB_of_compressionClause` (sorry) |
| (I4_φ): CP_φ implies PB_φ, every reading | 3.4(a) | stated | `phaseB_of_compressionProperty`, proved in the file from the previous theorem (no sorry) |
| Exact factorisation of A_φ(x) over allowed profiles, for a soup small and fast of type A | 1.3(d), stated in the general form 1.3(f) | stated | `value_eq_sum_profiles` (sorry) |
| The patch rule fails in every reading | 4.1(b) | statable, not restated | the statement of NoPatchRuleByDiagonalization §5.2 (`not_patchRule` in that roadmap's file) |
| The crossing rule fails, and so does the two-error crossing rule | 4.2 | statable, not restated | the statement of ArithmeticTensorPricesPartII §8.1 (`not_crossingRule` in that roadmap's file) |

Every headline is statable at the pins. The two closing statements are not stated a second time: each has an owner that states it (the design's choice, which the accepted review confirmed). The module docstring names both owners.

## Suggested.lean

**Contents.** Three theorems, two of them `sorry`. Before them come the definitions they need:

- The restated objects of NoPatchRuleByDiagonalization:
  - readings, nearness and `err` (§§1.1, 1.2);
  - scales (§1.3);
  - the bit language (§1.4);
  - soups with their smallness and fastness (§3.1, as ArithmeticTensorPricesPartII §8.1 defines them);
  - `PhaseB` (§4.2);
  - for the compression property, port maps, disks and panels (§2.1), local rules (§3.2), sockets, the assembly condition and kits (§3.3), and configurations, cost gates, bundle values, slabs, `HasCompression` and `CompressionProperty` (§3.4).
- One definition of this part, `CompressionClause` (the clause CP_φ(p, z, t) of 2.2 with its threshold).
- The objects of 1.2 and 1.3:
  - public coordinates (`Extra`, `Soup.PublicCoord`);
  - public rows, sums, exterior charges and thresholds;
  - `Soup.Admits`, `Soup.Packet` and `Soup.Job`, with `Job.summary` and `Job.Sorted`;
  - `Soup.net`, `Soup.temperature`, `Soup.volume` and `Soup.Allowed`;
  - `Soup.contents`, `Soup.IsExecution` and `Soup.factor`.

Every definition has a real body; there is no sorry'd datum, no `set_option`, and no `Prop` placeholder.

**The accepted review's C01 (applied).** NoPatchRuleByDiagonalization's own Lean file does not restate kits, configurations, cost gates, bundle values, slabs or compressions. The package therefore restates them from that roadmap's §§2.1, 3.2, 3.3 and 3.4, as the review asked; the convention and the docstring now say so. The stack is about 200 lines of plain definitions on native carriers (finite types, multisets, `finsum`), so the review's fallback ("name 3.4 as not statable") was not needed. Kits are written without heat; NoPatchRuleByDiagonalization §3.4 (Comparison) says forgetting the heat changes nothing.

**Change of form for the factorisation.** The design planned (d) "the orders of 1.3 being read from the presentations of the fast data". But a presentation's index set at the pins has no order, so "the number of a code" (NoPatchRuleByDiagonalizationPartIV §3.5) cannot be written without an extra numbering. Two things follow:

- **In the Lean file.** It states (d) for any injective numbering of the public coordinates and any injective numbering of the rows with none added.
- **In the README.** The new clause 1.3(f) ("Every order") states this form beside (d), says (d) is its case where the numbering is the codes' numbers, gives a route (step 6), and adds a Check that both injectivity hypotheses are needed.

The README and the Lean file now have the same generality.

**A Lean detail.** A field `index : Fin P` with P = B(10^960) made the structure elaboration evaluate 10^960 ("maximum recursion depth"). The job therefore carries `index : ℕ` with `index_lt : index < P`; the mathematics is the same.

**Imports.** `#min_imports` suggested `Batteries.Data.Int` (another package) along with Mathlib modules. The header is:

- `Mathlib.Algebra.BigOperators.Finprod`;
- `Mathlib.Basic.Real.Basic`;
- `Mathlib.Data.Int.Bitwise`, which re-exports `Int.testBit`, as in NoPatchRuleByDiagonalization's file;
- `Mathlib.SetTheory.Cardinal.Finite`.

The one `norm_num` became `decide`, so no tactic import is needed.

**Elaboration.** `lake env lean` on the file, run from the content checkout at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c; no Tau Ceti import), took 4.5 s. Output, verbatim (the package path relative to the board):

```
packages/NoPatchRuleByDiagonalizationPartX/Suggested.lean:692:8: warning: declaration uses `sorry`
packages/NoPatchRuleByDiagonalizationPartX/Suggested.lean:705:8: warning: declaration uses `sorry`
```

Exactly 2 `sorry` warnings and no other message.

**Signature check.** I put `#check @name` for every declaration the README names in one scratch file (a copy of the file under `import Mathlib`) and elaborated it once. Every elaborated type matches its README statement:

- `value_eq_sum_profiles` carries `A.SmallA`, `A.FastA`, both numberings with their injectivity, and the input;
- `phaseB_of_compressionClause` carries the clause at (10^1400, 10^1000 − 5·10^899, 10000) with T₀;
- the defs carry exactly their binders.

Nothing changed after the check.

The same scratch file proves 1.2(a) for the restated definitions: `A.Admits x (A.publicSum μ) ↔ A.Valid x μ`. It elaborated without error, which tests that `publicRow`, `publicExt` and `publicThreshold` determine validity as the README says. The proof stays in scratch: by the brief it is a README target, not a headline.

## What the README could not support; notions moved down

- Nothing in the design was dropped. No notion was moved down from a later roadmap.
- The design's Lean plan for (d) ("orders read from the presentations") is realised through 1.3(f), as above.

## Duplication sweep

I searched by object (`roadmaps grep`, README and Lean, on main and at the heads of the open roadmap pull requests) for sorted packet lists, starters, jobs and profiles, temperatures and allowed profiles, stages, output soups, decorated rows and socket charges, Recut and PhaseB*. I also searched the pinned Mathlib and Tau Ceti.

- **Roadmaps.** The phase-B construction appears elsewhere only as locators: ArithmeticTensorPricesPartII §8.1(e), PlanarPricesInPositiveCharacteristic §2.4 and NoPatchRuleByDiagonalization §§4.2–4.3, each stating the implication with a locator and no route. "Allowed profiles" on main is an unrelated LocalGaloisDeformationRingsPartII Check.
- **Tau Ceti.** The pinned Tau Ceti has no soups, kits or readings. Its hits on "compression" are a CW-complex lemma.
- **Mathlib.** Mathlib has the order isomorphisms used in 1.1 (`Fintype.orderIsoFinOfCardEq`, `Finset.sortedLT_sort`, `StrictMono.orderIsoOfSurjective`, all checked at the pin). It does not state the bijection of 1.1 between finitely supported integer vectors and sorted lists of nonzero entries.

**Removals: none.** The two closing statements were already cited to their owners in the design. Socket charges (NoPatchRuleByDiagonalizationPartIX §§4.1, 4.2) and tapes, emissions and capsules (NoPatchRuleByDiagonalizationPartV §§6.1–6.3) stay cited.

## Ownership against open pull requests

Checked against the open roadmap pull requests (`roadmaps grep`/`show`/`overlaps`, index of 2026-12-23) and the board's packages. `overlaps.md` lists no pull request that changes this roadmap and no dropped id. The closest roadmaps are NoPatchRuleByDiagonalization, its Parts IV, V and VIII, and PlanarPricesInPositiveCharacteristic. Each was read for what it owns:

- the failure of the patch rule: NoPatchRuleByDiagonalization §5.2 owns it; it is closed here by 4.1;
- (I4_φ) as a named statement: NoPatchRuleByDiagonalization §4.3 owns it; it is proved here by 3.4;
- the failure modulo m: PlanarPricesInPositiveCharacteristic §2.5; compared only.

No declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap: all are under `TauCetiRoadmap.NoPatchRuleByDiagonalizationPartX`.

## Supplier citations (resolved at the heads)

The suppliers not on main were read at their open heads, unchanged since the design review:

- NoPatchRuleByDiagonalization #7807 at 665c444;
- Part II #7944 at 43e69c7;
- Part III #8230 at 8427a1f;
- Part IV #7992 at ebd31d1;
- Part V #8014 at a594509;
- Part VI #8013 at 65875e2;
- Part VII #8160 at a61e54b;
- Part VIII #8049 at 843b75d;
- ArithmeticTensorPricesPartII #6991 at 571f6d5;
- PlanarPricesInPositiveCharacteristic #7654.

ArithmeticTensorPrices is on main. NoPatchRuleByDiagonalizationPartIX is an accepted design on the board (`packages/NoPatchRuleByDiagonalizationPartIX/design/README.md`) and stands before this part in the merge order.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.2 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes: loads, and load and entry bounds for fast soups with cost k | |
| 1.2, 1.3, 3.2, 3.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes: soups, validity, group sparsity, types A and B | |
| 1.2, 1.3, 2.1–4.1 | NoPatchRuleByDiagonalization §§1.1–1.4, 2.1, 3.1–3.4, 4.1–4.3, 5.1, 5.2 | yes | yes: read in full | |
| 1.3, 2.1, 3.3 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8, 2.1–2.3, 3.3–3.5, 4.1–4.3, 4.5, 6.4, 7.4, 8.2 | yes | yes: §3.5 numbers codes injectively (used by 1.3(f)); §6.4 gives size (b + k + 6)^4 and width w + 10 | |
| 1.3, 3.1, 3.2, 4.1 | NoPatchRuleByDiagonalizationPartV §§6.1–6.3, 8.1 | yes | yes: §6.1 holds for any linear order on rows with none added (used by 1.3(f)) | |
| 3.1 | NoPatchRuleByDiagonalizationPartVII §§1.1, 1.3 | yes | yes: §1.3, a nonzero balanced multiset with at most one root is a configuration at exactly one x | |
| 3.1, 3.3, 4.1 | NoPatchRuleByDiagonalizationPartIX §§4.1, 4.2, 1.3, 3.3, 11.1 | design only (board) | yes, in the accepted design | bare form on *Needs* and Dependencies lines (see the section check); `§` in prose |
| 4.1 | NoPatchRuleByDiagonalizationPartII §§3.2, 4.3; PartIII §§2.4, 3.4, 7.4; PartVIII §§12.1, 13.1 | yes | yes: §3.2(b) is the class (OL); §4.3 (SR); §§2.4, 3.4, 7.4 (NS), (PC), (CS); §13.1 (I2_φ) | |
| 4.2 | NoPatchRuleByDiagonalizationPartVI §§1.1, 5.4 | yes | yes: §5.4(b), CR implies the dyadic patch rule; §1.1(a), the comparison | |
| 4.2 | ArithmeticTensorPrices §5.1 | yes (main) | yes: the two-error crossing rule | |
| 3.4, 4.1, 4.2 | PlanarPricesInPositiveCharacteristic §§2.4, 2.5, 3.2, 3.3 | yes | yes: compared only | |

## The plan, additions and sources

- **Plan and additions.** `gaps` is empty: no unit, no record in `additions.json`, no `gap:` and no "must provide" anywhere. `plan.json` is byte-identical to the accepted design.
- **Sources.** No new source. `sources.toml` is unchanged (OAI26lib, cited for 1.1–4.2). The only reference is OAI26lib, the machine-written formal library this roadmap is read from. Every statement of 1.2–3.4 (starters, jobs, profiles, the factorisation, stages, decorated rows, the output soup and phase B) and the assembly of 4.1–4.2 originates with it. 1.1 is elementary order theory, routed through the Mathlib declarations named there, so no classical text is owed.

## Adversarial pass (statements written or changed by the package)

All values were computed exactly. The scripts are in the job's scratch: `inst13.py` and `injcheck.py`, brute force with the Lean definitions.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.3(d) and (f), `value_eq_sum_profiles`, the instance of the Check | the five-row soup; inputs 00, 01, 10, 11 | both sides −5/2, −5/4, 1/4, −1/2 dyadic; −2, −1, −1, −1 modulo 3; largest grouped load 8 | holds | none |
| same, Q = 7 | same | right side −2, −5/4, 5/4, −1/2 dyadic; −1, −1, 0, −1 modulo 3 | Q needed, as the Check says | none |
| same, offsets from both processors | same | −47/8, −69/16, −1, −3/2 dyadic (modulo 3: −3, −2, −1, −1) | wrong model excluded | none |
| 1.3(f), coordinate numbering not injective | one row with charge 1 at c; c and count numbered alike | left 2, right 1 (both readings) | hypothesis needed | Check added |
| 1.3(f), row numbering not injective | two rows r, r′ with charge 0; cap 2; r and r′ numbered alike | left 6; right 1 + 2 + 3 = 6 when injective, 1 + 2 + 4 = 7 when not | hypothesis needed | Check added |
| 1.3(f), degenerate | soup without rows | left [∅ valid at x]; right: ∅ allowed exactly when ∅ valid (1.2(a)); a nonempty profile has factor 0, since π(∅) = 0 has load 0 and a sorted summary load n + 1 ≥ 1 | equal | none |
| 1.3(f), job with n = 0 | one packet (a, z), z ≠ 0 | Sorted holds (StrictMono on one point); summary load 1; volume 1 | consistent with 1.1(a) | none |
| 1.2(a) for `Soup.Admits`, `publicExt`, `publicThreshold` | any soup, input, multiset | Lean proof in scratch of Admits(publicSum μ) ↔ Valid μ; the offset sum over processors is −cap at count and −D at negexp | holds | none |
| `Soup.contents` | b₀ = 3, tape (none, r, none) | contents {r}; tapes (r, none) and (none, r) have equal contents, and with none numbered lowest only (none, r) is ascending | matches NoPatchRuleByDiagonalizationPartV §6.1 | none |
| `Soup.Job`, `Soup.volume` | the index n with n < P | volume of {j} is n + 1, the capsule length | matches NoPatchRuleByDiagonalizationPartV §6.3 | index as ℕ with bound |
| `CompressionClause`, `CompressionProperty` | definition against NoPatchRuleByDiagonalization §3.4 | CP holds exactly when, for all p, z and t ≥ 100, some T₀ gives the clause; 100 ≤ 10000 by `decide` | faithful | new def |
| `phaseB_of_compressionClause` | the constants | z₀ = 10^1000 − 5·10^899 > 0, so the natural subtraction does not truncate; z₀ + 1 ≤ 10^1000 − 10^899 (4·10^899 ≥ 1), so the cap Ω·B(1) is of type B | holds | none |
| `phaseB_of_compressionProperty` | proof | obtained from the clause at (10^1400, z₀, 10000) and `phaseB_of_compressionClause`; elaborates with no sorry | (a) follows from (b), as the README says | none |
| `Kit` without heat | NoPatchRuleByDiagonalization §3.4 Comparison | `HasCompression` never reads heat; giving every record heat 0 recovers the kits with heat | same CP_φ | none |
| `HasCompression`, empty family | r = 0, j = 0 | left ω(0)·1 = 1; bundle value κ(0, 0); 1 is not err-near 0, so every limit is ≥ 0 | consistent with 2.2 and 3.2 Checks | none |
| Context of the Lean statements | `#check @` | SmallA, FastA, injectivity and the clause are all binders of the theorems; no section variable is lost | holds | none |

The design's other statements are unchanged. Their Checks were found true, with computed values, by the two design reviews. Of these, I recomputed the 1.3 instance (above) and the 3.1 address Check by hand: the total at (0, 0, 0) is 1 − 0 = 1 > 0, and with the slot forgotten every (b, z) total is 0.

## Dependency check

```
depcheck: 98 roadmaps, 429 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. This part comes after all its suppliers in the merge order, Part IX included (ORDER.txt lines 576 and 578). The edge count is the same before and after the citation change below.

## Section check

Output against content main df3f1aa593a5:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartV (#8014 at a594509); NoPatchRuleByDiagonalizationPartVII (#8160 at a61e54b); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalizationPartIII (#8230 at 8427a1f); NoPatchRuleByDiagonalizationPartVIII (#8049 at 843b75d); NoPatchRuleByDiagonalizationPartVI (#8013 at 65875e2)
sections: 0 finding(s) against df3f1aa593a5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**What changed.** Earlier runs of this job were refused for five lines of this check:

- `UNRESOLVED … NoPatchRuleByDiagonalizationPartIX §4.1: no roadmap has that name`;
- the same for §4.2, §1.3, §3.3 and §11.1.

NoPatchRuleByDiagonalizationPartIX is earlier in the merge order (line 576). But it is an accepted board design only: it has no README on content main and no roadmap pull request. So the check could not read a signed citation of it.

This run writes those citations in the bare form, with the supplier's full name before each id. That is the board's repair for a supplier that exists only on the board; DimensionModulesAndDefinableSubspaces, ContinuousRankLatticesAndFiltrationsPartIV and TwistedBundlesAndHermitianPencilsPartIII are precedents. The change covers every statement of dependency:

- *Needs* of 3.1: `NoPatchRuleByDiagonalizationPartIX 4.1`;
- *Needs* of 3.3: `NoPatchRuleByDiagonalizationPartIX 4.2`;
- *Needs* of 4.1: `NoPatchRuleByDiagonalizationPartIX 1.3; NoPatchRuleByDiagonalizationPartIX 3.3; NoPatchRuleByDiagonalizationPartIX 11.1`;
- the Dependencies of Layer 3, for 3.1 and 3.3: the same ids in the same form;
- the Dependencies of Layer 4, for 4.1: `NoPatchRuleByDiagonalizationPartIX 1.3, NoPatchRuleByDiagonalizationPartIX 3.3 and NoPatchRuleByDiagonalizationPartIX 11.1`.

The prose, the table of 4.1 and `## Exact supplier contracts` keep the `§` form. No other line of the README changed, and the other deliverables are unchanged. The signs can go back on these lines once Part IX's README is on main or in an open roadmap pull request.

**No edge is lost.** I ran the worker's copy of the content reader (`citereader.reading`, `read_citations`, `statement_spans`, `drop_ambiguous`) over the statements of dependency, with every name of the merge order as a possible supplier:

- Before the change: 51 edges. After: 51 edges, the same set.
- Both include the five Part IX sections 1.3, 3.3, 4.1, 4.2 and 11.1.
- No id is dropped as possibly this roadmap's own. Each Part IX id follows its own opener, so none is read implicitly from a list. This matters because this roadmap also has sections 1.3, 3.3, 4.1 and 4.2.
- `depgraph.sign_problems` gives `[]`.

**The cited ids hold.** Each still heads the cited section in Part IX's accepted design:

- `### 1.3 The class (GA)`
- `### 3.3 The class (MS)`
- `### 4.1 Balance as inequalities`
- `### 4.2 Emission of socket charges`
- `### 11.1 Compression implies phase A`

So do the sections the route of 4.1 names in prose: `### 9.3 The loom of a small bus is fast` and `### 10.1 The soup of a fast regular loom`.

## Other checks

- **Full gate.** I ran it on a scratch clone of content main df3f1aa593a5 with this package as `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartX` (`gate --base df3f1aa59 <clone> NoPatchRuleByDiagonalizationPartX`). It passed: every count is 0, among them `section-needs`, `section-check`, `depcheck`, `readme-ids-missing`, `statement-hygiene`, `imports`, `dropped`, `latex`, `residue`, `gaps`, `metadata` and `outside-folder`.
- **Elaboration.** I re-ran `lake env lean` on `Suggested.lean` from the content checkout at the pins; it took 4.8 s. It gave 2 `sorry` warnings, at lines 692 and 705, and no other message. The file is unchanged.
- **Worker checks run locally:**
  - `additions.package_problems` gave `[]`;
  - `board.file_problems` gave `[]` for each of README.md, Suggested.lean, metadata.toml, sources.toml, additions.json and this report;
  - `gates.readme_identifiers_missing` gave `[]`.
- **`roadmaps resolve` on the README.** Its one cross-roadmap lead is "NoPatchRuleByDiagonalizationPartIX §4.1 found nowhere". That is a prose citation of 3.1, and it reflects the same fact as above: Part IX is not yet readable outside the board. Its "Lean names found nowhere" leads (`Soup.Admits`, `Kit.IsConfig` and others) are all declarations of this package's `Suggested.lean`, which the resolver does not read; `readme_identifiers_missing` confirms that each is declared. The resolver does not check Lean names outside TauCetiRoadmap on this host, so I checked the Mathlib names of the contracts at the pin by hand.

## Filed text

The filed text is that of board issue #40922. Its citations of other parts use the parts' former lettered numbering. Each citation follows its text to the id that text has now (the README's "Numbering" convention):

- Part I §§1, 2, 3, 5, 6(c), 7, 9–12 → NoPatchRuleByDiagonalization §§1.1–1.2, 1.3, 1.4, 3.1, 3.2, 3.3–3.4, 4.1–4.3, 5.1–5.2;
- Part IV §§1(d), 1(h), 2, 3(c)–(e), 4, 6(d), 7(d), 8(b) → §§1.4, 1.8, 2.1–2.3, 3.3–3.5, 4.1–4.6, 6.4, 7.4, 8.2;
- Part V §§6(a)–(c), 8 → §§6.1–6.3, 8.1;
- Part VI §§1(b), 14(b) → §§1.1, 5.4(b);
- Part VII §1(a), (c) → §§1.1, 1.3;
- Part VIII §§12, 13 → §§12.1, 13.1;
- Part II §§3(d), 5(c) → §§3.2(b), 4.3;
- Part III §§3(c), 5, 10 → §§2.4, 3.4, 7.4;
- Part IX §§1(c), 3(c), 4(a), 4(b), 11 → §§1.3, 3.3, 4.1, 4.2, 11.1;
- PlanarPricesInPositiveCharacteristic §§1(b), 1(c), 2 → §§2.4, 2.5, 3.2–3.3.

Statuses: T1 is carried as "Route detail: in full" and T2 as "an outline".

| filed section | in the roadmap | carried |
| --- | --- | --- |
| §1 Sorted packet lists | 1.1 (a)–(c), with (d) added | reworded |
| §2 Starters and public coordinates | 1.2 (a)–(d); Lean restates its definitions | reworded |
| §3 Jobs, profiles and the factorisation | 1.3 (a)–(e), with (f) added; (d) is in `Suggested.lean` in the form (f) | reworded |
| §4 One slab per job length | 2.1 (a), (b), with the outline of the cost clauses | reworded |
| §5 The compressed stage | 2.2 (a)–(d), with (e) added; the clause as `CompressionClause` | reworded |
| §6 Decorated records and their decoding | 3.1 (a)–(d); the Lemma on socket charges is cited | cited: NoPatchRuleByDiagonalizationPartIX §4.1 (the filed text itself places it there) |
| §7 The output soup | 3.2 (a)–(e) | reworded |
| §8 The output soup is fast of type B | 3.3, an outline | reworded |
| §9 Phase B (I4_φ) | 3.4(a), with (b) added; `phaseB_of_compressionProperty` and `phaseB_of_compressionClause` | reworded |
| §10 The patch rule fails in either reading | 4.1 (a) the table of the eleven named statements, (b) the failure; the statement itself as that of NoPatchRuleByDiagonalization §5.2 | reworded; the Lean statement is cited: NoPatchRuleByDiagonalization §5.2 (`not_patchRule`), identical to the filed one |
| §11 The crossing rule fails in the dyadic reading | 4.2, with the two-error corollary | reworded; the corollary's statement is cited: ArithmeticTensorPricesPartII §8.1 (`not_crossingRule`), identical to it |

The end goal of the filed "Why it matters" is carried in the Summary's first two sentences: divisor classes and Ш over function fields, and zeros, rank and Ш, through PlanarPricesInPositiveCharacteristic and ArithmeticTensorProductFormula. It is written in the README's own words.

## Beyond the filed text

- **1.3(f).** The factorisation and (a)–(e) for any injective numberings of the public coordinates and of the rows. It comes with its route step and the Check "Injective numberings in (f)" (two computed negative controls), and is what `value_eq_sum_profiles` states. Its sources are 1.1, NoPatchRuleByDiagonalizationPartIV §3.5 and NoPatchRuleByDiagonalizationPartV §6.1, all cited at the claim.
- **Kept from the accepted design:** 1.1(d), 2.2(e) and 3.4(b) (general forms), the Checks, the Comparisons and the supplier contracts. The accepted reviews list them.
- **`Suggested.lean`:** the restated objects of NoPatchRuleByDiagonalization, `CompressionClause` and the three theorems.
- **README additions:** "Lean: …" sentences in 1.2, 1.3, 2.2 and 3.4, and a Mathlib contract line (`Multiset.filterMap`, `Pi.single`, `StrictMono`, `Monotone`).
- **Wording fixes:**
  - the Tau Ceti contract now reads "this roadmap uses no declaration of Tau Ceti" instead of a claim about the library;
  - the Numbering convention now names 1.3(f) among the general forms.

## Doubts about the filed text

None. I found no filed statement false and no filed status that the locators read in the design rounds fail to bear out; no new locator was read in this package.

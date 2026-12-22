# Triage report: TARGET-NoPatchRuleByDiagonalizationPartX (#40922)

**Verdict: `part-ii`** on NoPatchRuleByDiagonalization (Part I), name NoPatchRuleByDiagonalizationPartX. The brief is `packages/NoPatchRuleByDiagonalizationPartX/target.md`.

## What was read

- The filed text in full (`packages/NoPatchRuleByDiagonalizationPartX/filed.md`, 48 kB; the brief of the job truncates it in §5).
- Part I at its roadmap pull request #7807 (head bc4377d), README and `Suggested.lean`, through `roadmaps show`.
- The other parts at their board pull request heads (read-only, through the GitHub contents API): Part II package #42355 (70a6c48), Part III design #42363 (c1f131f), Part IV #42199 (80f3dbc; same headings as the local branch copy a71aa13), Part V #42238 (fba3cc2), Part VI #42233 (b1d1dea), Part VII #42239 (be706bc), Part VIII #42364 (407c559). Part IX has no file on the board; its issue text (#40917) was read for its §§1(c), 3(c), 4(a)–(c), 5(c) and 11 and for its exclusions.
- The triage briefs of Part I and Parts II–VIII on the board (`packages/NoPatchRuleByDiagonalization*/target.md`), for the family's decisions.
- ArithmeticTensorPricesPartII at #6991 (head 571f6d5), §8.1; PlanarPricesInPositiveCharacteristic at #7654 (head 36ed10d), Layers 2–3.
- OAI26lib at commit 25d68c0, through the sources service (`author-page`, authors OpenAI): PhaseBOutput (recorded in the package's `sources.toml`), and PhaseBProfile, PhaseBSlabs, PhaseBRows, SocketCharge, Jobs, Soup, SoupFast, GrammarKnit, Flavor, Final, PatchCrossing, PatchSpec, PatchFinish, HostSimulate, GrammarStep, PhaseA, DiskRouting, DiskPanel, SeparatorTree, SeparatorConstruction, SeparatorNumeric, SeparatorMeso (folder D); FF/NoPatch.lean, FF/Exact.lean; ExtendedRiemannHypothesis/Price/TensorHeight.lean, Transcendence/PadicLogarithms/Theorems.lean, HeckeWeil/T/Exact/Laws.lean. In the service's extractions a file line is the extraction line minus 4 (three header lines and a page marker); the anchors below are file lines.
- Mathlib at the pin, for the names the filing and the brief cite.

## Searches

- `roadmaps grep` (main and all 437 open roadmap heads):
  - `Recut|output soup|PhaseBOutput`: only AP2 #6991 (README lines 38, 704, 706), PP #7654 (233, 237), Part I #7807 (439). Case-insensitive `recut` adds only DiagrammaticCoherence ("recutting" a ribbon), unrelated.
  - `small and fast of type B`: only AP2, PP, Part I.
  - `phase B|Phase B|PhaseB`: besides those three, generic uses of the words (no soups).
  - `no_patch|not_patchRule|patch rule fails`: only PP and Part I.
  - `crossing rule fails|failure of the (two-error )?crossing rule`: only AP2, PP, Part I.
  - `decorat(ed|ion) (of )?records?`, `socket charge`, `sorted (packet )?list`: no soup, kit or socket objects (the sorted-list hits are SequencingAndScheduling, DelaunayTriangulations and the combinatorics families, other objects).
  - `PartX` restricted to NoPatch: none outside the family's board briefs.
- `roadmaps overlaps NoPatchRuleByDiagonalization`: no other open pull request changes Part I; no id it cites is dropped; closest vocabulary PP (0.44), AP2 (0.30), BooleanCircuitsAndBitArithmetic, EdgeSeparatorsOfMinorSparseGraphs, RankTestsAndBlockApproximation; nothing on main.
- Board: every open target and design of the brief's list compared by object (target.md, "No merge"). The only real contact is Part IX (socket charges, the classes and (I3_φ)), a supplier; the rest are suppliers in the family or homonyms ("packets", "worker", "stage", "profiles").
- Mathlib at the pin: `Fintype.orderIsoFinOfCardEq` (Mathlib/Data/Finset/Sort.lean:348), `StrictMono.orderIsoOfSurjective` (Mathlib/Order/Hom/Set.lean:160, in namespace StrictMono), `Finset.sort` and `Finset.sortedLT_sort` (Mathlib/Data/Finset/Sort.lean:34, 141), `List.Perm.eq_of_sortedLE` (Mathlib/Data/List/Sort.lean:642), `Finset.prod_sum` and `Fintype.prod_sum` (Mathlib/Algebra/BigOperators/Ring/Finset.lean:127, 308). The Tau Ceti pin has no soups, kits, slabs or readings (Part I's supplier contracts say the same).

## Findings

### Line anchors

A script compared every "name :line" anchor of the filed Source lines with the library files at 25d68c0: 224 names sit at or inside their anchors. The nine the script flagged are list members written before an anchored name and are nearby: `word_easy` (PhaseBProfile:477) and `bits_terminal` (:486) before `bits :482`/`bits_inj :490`; `kit`, `gate` (PhaseBSlabs:249–250) before `bundle :252`; `pulse`, `socketCharge`, `sum_pulse` (SocketCharge:21, 25, 32) inside the range 20–56. Checked by hand:

- Flavor.lean:15–17 is the class `Working` and its default dyadic instance; the flavour is an inductive type with the constructors dyadic and residue m (2 ≤ m).
- SoupFast.lean:112–115 is `PhaseB`; Final.lean:31 `CompressionImpliesPhaseB`, :33 `diagonal_impossible`, :46–55 `NoCrossing.assemblyStep`; PatchCrossing.lean:70–81 `CrossingRule` and the class `NoCrossing`; PatchSpec.lean:82–83 `CrossingImpliesPatch`; GrammarKnit.lean:132 `existsUnique_valid`; Soup.lean:123–141 `group`, `sparsity`, `SmallA` (with the group bound B(10^950)), `SmallB`; Jobs.lean:193, 236, 327, 432, 451 `tally`, `tally_prod`, `profile_bound`, `contents_inj`, `exists_contents_eq`.
- The eleven terms of §10: DiskRouting:384 `HasOpenLift.assemblyStep`, :834 `SparseGenus.assemblyStep`; SeparatorTree:495 `HasNames.assemblyStep`; DiskPanel:301 `HasPanelCert.assemblyStep [HasNames]`; SeparatorConstruction:93 `HasSeparator.assemblyStep`; SeparatorNumeric:28 `Numeric.assemblyStep` (namespace Graded); SeparatorMeso:81 `HasMeso.assemblyStep [Numeric]`; HostSimulate:453 `stepFlavor` (namespace Host); GrammarStep:705–713 `PatchImpliesCompression.stepFlavor`; PhaseA:139 `CompressionImpliesPhaseA.stepFlavor [SparseGenus] [HasMeso]`; PhaseBOutput:536 `stepFlavor` (namespace Recut). The dyadic forms HostSimulate:464, PatchFinish:233, GrammarStep:719–721, PhaseA:146–147, PhaseBOutput:550–551 are the `assemblyStep`s.
- FF/NoPatch.lean:19–31 is `no_patch` (flavour a parameter; the seven class terms, then `PatchImpliesCompression.stepFlavor`, `diagonal_impossible` with `Host.stepFlavor`, `CompressionImpliesPhaseA.stepFlavor`, `Recut.stepFlavor`). FF/Exact.lean:159–163 is `impossible`, which applies `no_patch` at the flavour residue m. TensorHeight.lean:37–44 is the private `noCrossing`; Theorems.lean:142–149 is `NoCrossing.assembled`; Laws.lean:31–43 lies inside `hwAssembled` (lines 26 on), whose step `cross` is `NoCrossing.assemblyStep`.

### The phase B route against the library

- `obtain_stage` (PhaseBSlabs:239–245) applies the compression hypothesis once, at `(10^1400) recutIndex 10000`, with `recutIndex = peak − gap/2` (PhaseBProfile:435) and `volume = N·B(recutIndex)` (:437), `quota = 3·(N·B(peak − gap))` (:141). This is G1 of the brief.
- `stepFlavor` (PhaseBOutput:536–544) is the filed §9: a stage, the output soup, `small`, `fast`, `value_eq` and `value_near`.
- `value_eq` (PhaseBOutput:266–273) is `Faithful.tally` with outer = allowed, inner = accepted, the per-worker decoding `localize` and `aggregate_valid`, then `bundle_eq`: the filed §7(e).
- `aggregate_valid` (:248–255) combines `charges_iff`, `key_checks` (at most one root per key iff distinct keys), `tax_checks` (the ∗ and Δ coordinates iff volume ≤ Q and acceptance) and the compression `bounds` for size and exponent: the filed §7(c).
- `exists_sorted` (PhaseBProfile:99) takes `[Finite C]`; `Sorted.unique` (:89) and `Sorted.load_eq` (:86) take only a linear order. Hence G2.

### Budget goals (filed counts confirmed)

`diag_bound` occurs 9 times in PhaseBProfile, 18 in PhaseBSlabs, 0 in PhaseBRows and 35 in PhaseBOutput: 62 in all, as filed. By declaration:

- Ten are in routes: `public_bounds` ×4 (§2(c)), `profile_card` (§3(e)), `sum_terminals` (§4(b)), `slabs` ×2 (§4(a), size and width), `value_near` (§5(c)), `small` (§7(a)).
- 52 are in cost clauses: `public_fast`, `packet_fast`, `pair_fast`; `codec_fast`, `test_sorted`, `test_ordered`, `test_pure`, `emissions_row` ×6, `emissions_guessed`, `emissions_summary`, `test_pass` ×2, `wt_easy`; and the 34 of PhaseBOutput after line 275.

The filed "34 budget goals … the 35th of the file is the inequality of §7(a)" is right.

### Checks by exponents (recomputed)

- §2: b₀·B(10^200) + 3 = B(10^950 + 10^200) + 3 < B(10^960) = P. log₂(b₀·k·2^k) = (10^950 + 10^200)·T + B(10^200) < B(10^220) = a₀, as B(10^220) ≥ 2·B(10^200) and B(10^200) > (10^950 + 10^200)·T.
- §3(e): Q·log₂(2^(B(10^200))·P·2^(B(10^225)) + 1) ≤ Q·(B(10^200) + B(10^225) + 10^960·T + 1) ≤ 3N·B(peak − gap + 10^226), and 3·B(peak − gap + 10^226) < B(peak − gap/2) because (gap/2 − 10^226)·T > log₂ 3.
- §4: terminals(n) ≤ P·t₀ = B(10^960 + 10^230) ≤ B(10^1100); (terminals(n) + B(10^1100) + 6)^4 ≤ (3·B(10^1100))^4 = 81·B(4·10^1100) < B(4·10^1100 + 1) ≤ B(10^1400). Q·t₀ = 3N·B(peak − gap + 10^230) < N·B(peak − gap/2) = Ω, since gap/2 > 10^230 + 2.
- §5(c): at most 2^Ω profiles, each err(Ω·B(1))-near; Part I 1.2(b)(ii) with k = Ω, l = 2, n = Ω·B(1) needs Ω + 2 ≤ Ω·B(1), true; err(2) = 1/4.
- §7(a): Ω·B(1) = N·B(peak − gap/2 + 1) ≤ N·B(peak − gap/10), since gap/2 − gap/10 = 4·10^899 ≥ 1.
- §8: log₂(P·2^(B(10100))) = 10^960·T + B(10100) < B(20000); 3·(B(20000) + 3) < B(21000).

### Routes re-derived

Every step of §§2–7 and 9–11 was followed from the filing and checked against the declarations above:

- §2(a)–(d): the offsets sit at the all-zero processor; the group bound comes from `SmallA.group`.
- §3(a)–(d): faithfulness from the uniqueness of sorted lists and of ascending tapes (Part V 6.1), then the re-indexing of Part V 6.2(iv).
- §4(a): at x = bits(j), lab(g) = bits(j) exactly for the guesses carrying j's key and packets, because padding is injective (Part IV 7.4).
- §5(b): the compression's list condition holds, since its terminals total at most Ω (§4(b)) and temperature(J) ≤ 0.
- §6(b): per slot i, the records at position b contribute [x(i, b) = z] (one record per terminal, Part VII 1.1), and the single anchor of slot i contributes [bits(j)(i, b) = z].
- §6(d): Part VII 1.3 gives the configuration, then the anchors give the packets.
- §7(b)–(e): the four blocks of charges; the library's `charges_iff`, `key_checks` and `tax_checks` are exactly these.
- §§10–11: Part I 5.1(b) with the table, and Part VI 5.4(b).

No gap was found outside the T2 cost clauses, which the filing marks as outlines.

### Ownership

- **Phase B.** Stated with a locator only by AP2 §8.1(e), with a route outline (the library's term, "uses no statement of 2.2") by PP 2.4 (e_m), and named as (I4_φ) by Part I 4.3, which assigns the route to Part X. Nobody writes the route. Since (I4_φ) takes no class, AP2 §8.1(e) and PP 2.4 (e_m) are exactly its two instances (Part I 4.3(a)–(b)).
- **The failure of the patch rule.** Part I 5.2 at #7807 states it for every reading ("Prove: for every reading φ, PR_φ fails"; `not_patchRule` in its `Suggested.lean`), with a route through AP2 §8.1(a), (c)–(e), "assumed as theorems" in its supplier contracts, and PP 2.5. AP2 and PP state those inputs with locators or outlines only. Part I's triage (its target 8) had given the unconditional theorem to Part X with a pointer in Part I; Part I's design did otherwise. The brief keeps the earlier roadmap's statement and gives Part X the closure (C4, Risks 2).
- **The failure of the crossing rule.** It is AP2 §8.1's statement (the negation of the two-error crossing rule of ATP §5.1), with a route through its inputs. Part VI's design excludes it ("the statement of AP2 §8.1") and names Part X as the assembler, citing its 1.1 and 5.4(b). Part VI 1.1(a) makes CR (integer errors) equivalent to the rule of ATP §5.1, so the filed "CR fails" and AP2's statement are one statement in two forms.
- **Socket charges.** Part IX's filing (§4(a)–(c), SocketCharge.lean) owns them; Part VII 5.2 ("counting a socket", GrammarZipper) is a different statement. The brief tells the design to cite Part IX (C6).
- **Tapes, emissions, aggregates, capsules.** Part V 6.1–6.3, whose triage assigned them there for Part X's use (Part V's brief, F8 and Risks 5). The filed "Part V §6(b)(iii), (iv)" are Part V 6.2(iii), (iv).

### Numbering

The filing cites PP by its stale numbering (§1(b) → 2.4, §1(c) → 2.5, §2 → Layer 3, §2(a) → 3.2, §2(b) → 3.3), as the family's earlier filings did. It cites the other parts by their filed ids; their designs renumbered by the rule "§N(x) is N.m" (Parts IV, V, VII, VIII) or by tables (Parts II, III, VI). The brief gives the three tables. Part VI's design has no filed-id table; its own consumer line names 1.1 and 5.4(b) for Part X, which settles §1(b) → 1.1 and §14(b) → 5.4(b).

### Statements of the filing that are corrected

- "they could cite this section" (§9 Uses, §10 Uses): AP2, PP and Part I are earlier in the merge order, so the relation is prose only (C5).
- §9 Uses says PP states (e_m) "with locators only". PP 2.4 gives a route outline; only AP2 §8.1(e) is a locator alone (C5).
- The homonyms of C8 ("stage", "tile", "colour", "packet", "quota", and "volume" for both volume(J) and Ω).

## Why `part-ii`

The target writes the route that Part I 4.3 assigns to Part X, in Part I's vocabulary, and closes the statements of Part I 5.2 and AP2 §8.1 by discharging Part I's eleven named statements through the parts that prove them. It continues Part I in the same direction and starts where Part I stops. Its profiles, slabs per job length, stages, decorated records and output soup are planned nowhere else. It overlaps no open target or design: Part IX shares one cited tool and is a supplier. So the verdict is neither `duplicate` nor `merge-into`, and the base is Part I, as for Parts II–VIII.

## Sources

One work, OAI26lib, as for the rest of the family; `author-page`, certified, Apache-2.0, recorded in `packages/NoPatchRuleByDiagonalizationPartX/sources.toml` with the fetched file PhaseBOutput.lean (sha256 c1e36754…). The other files were read under scratch keys at the same commit and are summarised in the entry's `version_note`. No book or paper is cited, and nothing is requested: no `needs-references.toml` was written.

## Untrusted text

Nothing read (the filed text, the board briefs, the designs, the roadmap READMEs, the library files, the issue text of #40917) asked for a command or a change of procedure. Nothing is quoted as suspicious.

Verdict: part-ii
Name: NoPatchRuleByDiagonalizationPartIII
Base: NoPatchRuleByDiagonalization
Owner: none

# No patch rule by diagonalization, Part III: local certificates at radius one, the panel certificate and certified separators

Filed as board issue #40844. It is the third entry of the ten-part family that restates the collection's Lean proof that the patch rule fails.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | NoPatchRuleByDiagonalization | target triaged `design`. Design job #41591, repaired at review round 3 (board commit 8ac6d3f). Not yet in the merge order |
| II | NoPatchRuleByDiagonalizationPartII | target triaged `part-ii` on Part I. Design job #41909 available, not written |
| III | this roadmap | target #40844 |
| IV–VII | NoPatchRuleByDiagonalizationPartIV, …, PartVII | targets triaged `part-ii` on Part I. Designs available |
| VIII–X | NoPatchRuleByDiagonalizationPartVIII, PartIX, PartX | targets #40846 (claimed), #40917, #40922 |

**Why `part-ii`.** The target continues Part I in the direction Part I fixed, and it starts where Part I stops.
- Part I's design names three classes in its 4.1 and gives "Part III" as the part that writes their routes:
  - (NS), which is PlanarPricesInPositiveCharacteristic §2.2(c);
  - (PC), which is §2.2(d) there;
  - (CS), which is §2.2(e) there.
- PlanarPricesInPositiveCharacteristic (PP, open pull request #7654) states the three with "Route detail: an outline of the library's steps" (its §2.2, route outline steps 3–5). So the complete routes are new, and they belong to this target.
- The base is Part I, the family's first part, as for Parts II and IV–VII.

**No merge.** Each open target and design on the board was compared by object: the structures, the statements, and the suppliers their files name.
- *LocalCertificationOfGraphProperties (LC; target #40836, filed first).* Its triage, at board pull request #42024 (head cd89b03), has verdict `design`.
  - LC owns, for k ports and sums in any commutative monoid, everything that this target's Layer 1 (filed §§1–3) and filed §8 rest on. Filed text and owner, side by side:

    | Filed text of this target | LC (filed numbering) |
    | --- | --- |
    | §1(a), triangular systems | §10(a) |
    | §1(c), parent labels | §11(a)–(e) |
    | §2, subtree totals and interval numbers | §6(a)–(b) |
    | §3(a)–(b), sum and name schemes with their counts and the comparison with the Lean's bounds | §12(a)–(b) |
    | §8, the masked environment, block sums, and systems in block totals compiled to a test of radius one | §13 |
    | the composition step of filed §5 | §10(b) |

  - LC's triage lists this target as a consumer. It leaves the four-port classes of the diagonal argument (panel certificates, separators) to the NoPatchRuleByDiagonalization parts.
  - The overlap is a supplier relation, which the filed text itself declares ("cited for the routes of §§1–3 and 8(a)"). It is not two plans of one theory, provided the design cites LC and does not restate it (correction C5).
  - Most of this target is outside LC's scope: panels at radius one, the panel certificate, merging steps, the deterministic rule, certified rounds and the certified separator.
- *EdgeSeparatorsOfMinorSparseGraphs (ES).* Its design (job #41167) was accepted at review round 5. Its package is under review with changes requested, at merge order 544.
  - It owns general merging rounds on labelled partitions (8.1–8.3) and their iteration (9.1). Its triage generalised 8.2(c) to every labelled partition so that this target can use it.
  - Filed §6 is the specialisation of ES 8.1–9.1 to the constants C = 1024, c = 100 and Δ = 4. ES lists this target as a consumer. That makes ES a supplier, not a merge.
- *Parts VIII, IX and X* consume this target:
  - Part VIII (#40846) uses filed §§3(c), 5 and 10, the last at shrink 12a.
  - Part IX (#40917) uses filed §§1(b), 3(a), 7(a), 8, 9(a), 9(c) and 10, the last at constants that grow with the scale. It writes the cost of these tests in the bit language and does not restate them.
  - Part X (#40922) cites §§3(c), 5 and 10, where the classes close.
- *Part II* supplies the run structures and the criterion by labels (its filed §2(c)–(d)), which filed §4 reads at radius one. Part II's triage says that Part II does not plan the radius-one certificate.
- *No other open target or design* states labellings tested at radius one on port maps, panels certified by labels, or merging rules.

**Not planned elsewhere, not a duplicate.** The report gives the searches.
- `roadmaps grep` was run on main and at every open roadmap head, for: separator scheme, name scheme, sum scheme, panel certificate, merging round, local certification, proof labelling, locally checkable, masked environment, interval number, subtree total, parent label, quantile.
  - Only PP §2.2 matches, with its statements (c)–(e) and the outline steps 3–5.
  - Nothing else matches, apart from unrelated uses of "quantile" and "radius one".
- The pinned Mathlib and Tau Ceti have no port maps and no labelling schemes.

## Numbering used in this brief

**This target.** "Filed §n" is the filed numbering (packages/NoPatchRuleByDiagonalizationPartIII/filed.md). The design renumbers into Layer.section ids, as Part I's design does. Parts VIII–X cite the filed numbers, so the README keeps a table from the filed ids to its own, covering at least §§1(b), 3(a), 3(c), 5, 7(a), 8, 9(a), 9(c) and 10.

**Part I.** The filing cites Part I by Part I's filed numbers. At Part I's design (round-3 repair, board commit 8ac6d3f) they are:

| Filed citation | Part I design |
| --- | --- |
| Part I §4(a): port maps, darts, stubs, peers, the induced map, partitions into connected blocks, environments | Layer 2 opening text and Conventions ("Inherited objects"). There, maps are ArithmeticTensorPricesPartII §8.1's; environments and tests, partitions into connected blocks and arcs are PP §2.2's |
| Part I §4(a), (d): k-sparse maps and the cut size cross(κ) | PP §2.2 ("sparse up to k", the crossing number), through Part I's Conventions; the minor reading is Part I 2.2(b) |
| Part I §4(c): panels | 2.1 (every b ∈ ℕ); PP §2.2 (b ≥ 1) |
| Part I §9(c): name schemes, sum schemes, (NS) | 4.1 (NS) = PP §2.2(c) |
| Part I §9(d): panel certificates, (PC) | 4.1 (PC) = PP §2.2(d) |
| Part I §10(a): cuts of shrink a and size K, separator schemes, (CS) | 4.1 (CS) = PP §2.2(e); cuts are defined in PP §2.2 ("Cuts") |

**Part II.** The filed "Part II §2(c)–(d)" (run structures, labels, the run check, orderedness, the criterion by labels; the face permutation) is target 4 of Part II's triage. Its design has not been written. Re-read it at its head when designing this part.

**EdgeSeparatorsOfMinorSparseGraphs.** The filing cites ES's filed numbering. At ES's accepted design:

| Filed citation | ES design |
| --- | --- |
| ES §1(a), the partition form; ES §1, Check (ordered pairs) | 1.1 (labelled form, (c, k)-sparse labelled partitions) |
| ES §7(a) (rounds), §7(b) (connectivity), §7(c) (loads) | 8.1, 8.2(b), 8.2(c) |
| ES §7(f) (progress) | 8.3 |
| ES §8(a) (iteration) and its Check (λ^4096 < 1/16) | 9.1 and its Checks |

**LocalCertificationOfGraphProperties.** The filing cites LC's filed numbering (§§1(c), (e), 6(a)–(b), 10(a), 11(a)–(e), 12 with its Comparison, 13). LC's triage keeps the filed layers. Re-read the ids at LC's design.

## Generality decisions (binding on the design)

- **G1. The deterministic rule for any number of trials.** The route of filed §7 never uses the value 1024, only that the number of trials equals the merging constant.
  - For every integer C ≥ 1, define the C-rule: Hit(i, k, d, x, β, μ) with C in place of 1024, trials k ∈ [C], and the predicate load(i) < C·Q·wt(i, j).
  - State: for every C ≥ 1, exactly one f follows the C-rule, and it is a merging round with constants (C, Q) in the sense of ES 8.1.
  - The quantile step holds verbatim. For heavy x (d < C·w(x)), take k = ⌊(C·t − 1)/d⌋ with t = below(x) + w(x). Then k < C and C·below(x) < k·d < C·t.
  - This is a final target beside the filed one. The filed C = 1024, with the merging step of filed §6, stays a final target: it is the instance §§9–10 and Part IX use.
  - It is the deterministic form of ES 8.1(a), which proves that a round exists by a greedy choice, without uniqueness.
- **G2. The certified separator at general constants.** State filed §10 for all (a, Q, b, K) with 2a ≤ Q, 4Q ≤ 2^b and 1025^(4096b)·(4Q + 1) ≤ K, as filed. Part IX takes it at Q° = B(10^902), b° = 10^905·T, and Part VIII at shrink 12a. (CS) is then its instance Q = 2a, b = 8a, which stays a final target.
- **G3. Block systems for any sum scheme.** Keep filed §8 for any sum scheme S for (M, B) in the sense of PP §2.2(c), as filed and as the Lean has it. LC §13 states the same compilation for the rows of LC §12 over any commutative monoid, so neither form contains the other. Their common route is LC §13's: the masking lemma of its preamble, then validity and soundness block by block.
  - The design states filed §8 as "LC §13 with S in place of LC §12's rows".
  - It writes only the one step that changes: S's validity on a nonempty block, which has at most M vertices because the names are injective, and S's soundness there.
  - It asks LC's design to state §13 for an abstract scheme with these two properties. If LC does, filed §8 becomes a citation of LC §13 at k = 4, I = [M] and A = ℕ.
- **G4. Four ports for the certificates.** General k is LC's, and the disc criterion on maps with stubs of any rotation is Part II's (its G1). Filed §§3–10 stay on four-port maps, which is the form every consumer cites. Where a filed statement is a special case of a cited general one, the general one is cited and not restated:
  - filed §1(c)(iv) is LC §11(b)–(c) at k = 4, whose last clause gives labels in [M] × [4];
  - filed §6(b) is ES 8.2(c).

## Corrections the design must make

- **C1. Part I locators.** Cite Part I's design by the table above, and re-check it at the design's head.
- **C2. The classes are statements of PP §2.2(c)–(e).**
  - Write "the class (NS) of Part I 4.1, which is PP §2.2(c), holds", and likewise for (PC) = §2.2(d) and (CS) = §2.2(e), with the complete route here.
  - Name schemes, sum schemes, panel certificates, separator schemes and cuts are the objects whose clauses PP §2.2 writes out. The design names them by those clauses and gives them no second definition.
  - The constant K = 1025^(32768a)·(8a + 1), which PP §2.2(e) already records, is cited.
- **C3. Part II locators.** Cite Part II's run structures and criterion by labels at its design. The design is not yet written, so the citation must be re-read before submission.
- **C4. ES locators.** Cite ES's design ids by the table above, not its filed numbers.
- **C5. Do not plan LC again.** Layer 1 of this part becomes the four-port reading of LC, with the forms the consumers cite:
  - *Filed §1.* Define the parent labels in [M] × [4] and the parent test, which Part IX cites. State (c)(i)–(iv) as LC §11(a)–(d) at k = 4, with a line saying that a labelling by [M] × [4] is valid here iff it is valid there. Filed §1(a) is LC §10(a), cited.
  - *Filed §2.* LC §6(a)–(b) over the forest of LC §11(e), cited. Keep an id only for the consumers' table.
  - *Filed §3.* Define the rows for (M, t, u), the sum check, the name check, the sum scheme for (M, B) (rows for (M, MB, MB + 1)) and the name scheme for M (rows for (M, M, M)). Part IX cites the sum check, and §§5 and 9 use the schemes. Their properties are LC §12(a)–(b) at k = 4 and A = ℕ. The step that rows over ℕ which pass lie in the bounded alphabet is LC §12's count. The bounds (M + B + 2)^10 and (M + 2)^10 are LC §12's Comparison. What this part owns is the closing of (NS): filed §3(c).
  - *Filed §5.* Uniqueness of the composite labelling is LC §10(b), composition. Cite it.
  - *Filed §8.* As G3.
- **C6. Filed §6(b) is now a citation.** ES's design states 8.2(c) for every labelled partition, without connectivity; its triage (D5(a)) made that change for this target. So the remark in filed §6(b) that the route of ES §7(c) must be repeated is obsolete. Cite ES 8.2(c) with C = 1024, and write only the step that is particular to this part: empty blocks are fixed, and f maps nonempty blocks to nonempty blocks.
- **C7. The starting labelling of the iteration.** ES 9.1 starts from the labelling of V by itself. Filed §6(d) starts from injective names n : V → I with possibly unused labels. Either:
  - ask ES to state 9.1 for any injective initial labelling (its labelled partitions already allow empty parts); or
  - write the transport along the injection: loads, cut edges and rounds are unchanged when unused labels are added, since they are fixed by every round.
- **C8. The port-map bridge.** ES works on Mathlib `Graph` multigraphs. State once, in filed §6, the facts its route lists:
  - the multigraph of a port map has one edge per two-element orbit {d, flip d}, degrees at most 4, and cross(p) = 2·e(P);
  - "k-sparse" (PP §2.2: at most 200(#s + k) ordered arcs) is (100, k)-minor-sparsity in the labelled form of ES 1.1, through Part I 2.2(b).

  The integer forms of filed §6(c)–(d) then follow from ES 8.3 and 9.1, as filed: 4096·y ≤ (130969/32)·x + (25/32)(#V + m·k), λ^4096 < 1/16, and 25/206 < 1.
- **C9. Lean locators.** Cite the collection's library by file and declaration at commit 25d68c0, for example "SeparatorRound.lean (census, solution_iff, valid, step)", not by line. Every filed line locator was checked at that commit and agrees (report), but lines move.
- **C10. The header of SeparatorSpec.lean** calls K polynomial in the shrink parameter. K is exponential in a. Keep the filed Check, and cite Part I 4.1, which records the same.

## Scope

This roadmap owns, on port maps with four ports and finite vertex sets:

- *Tree schemes in the Lean's form.* Parent labels in [M] × [4] and the parent test; rows for (M, t, u), the sum and name checks, the sum scheme for (M, B) and the name scheme for M, with their alphabets. The complete route of (NS) (filed §3(c)), with every general statement taken from LC §§6, 10–12 (C5).
- *The panel criterion at radius one* (filed §4):
  - marks and keys of darts from terminals and injective names, giving a run structure for the face permutation;
  - the criterion for panels in the counts of roots and of marked or ascending darts, with orderedness;
  - data of radius one (tags, Generate, left, right, Verify), the unique passing family of tags, and the panel criterion in these data.
- *The panel certificate* (filed §5): letters (x, tags, y, z), the test Fill ∧ Accept, its count (M + b + 2)^126. The complete route of (PC) given (NS), and of (PC).
- *Merging steps with the Lean's constants* (filed §6): leaders preserved, the load bound 1025, the integer progress inequality, and the iteration over 4096b rounds to a cut of shrink a and size K. Each is the specialisation of ES 8.1–9.1 (C6–C8), and leaders are this part's own.
- *The deterministic rule* (filed §7): quantiles, picks, the rule and its unique solution, which is a merging step. Also its form for every C ≥ 1 (G1).
- *Block systems for any sum scheme* (filed §8, G3).
- *One certified merging round* (filed §9): headers, the 3074 statistics, the system whose unique solution is the rule, the round labels and test with a unique passing labelling, and the count (M + 2)^93248.
- *The certified separator* (filed §10): labels, test and key for (M, t); the unique passing labelling; the keys form a cut, at every admissible (a, Q, b, K) (G2). The complete route of (CS), with e = 3,055,583,232·a + 1.

Boundaries:

- *Stated elsewhere and cited:*
  - LC §§1(c), (e), 6, 10–13: port maps with k ports, environments, rooted forests, triangular systems, composition, parent labels, sum and name schemes, masked environments and block systems.
  - ES 1.1, 8.1–8.3, 9.1: minor-sparsity in labelled form, merging rounds, progress, iteration.
  - Part II's run structures and criterion by labels.
  - Part I: Layer 2, panels (2.1), minors (2.2(b)), the classes (4.1).
  - PP §2.2: environments, tests, sparseness, crossing number, panels with b ≥ 1, cuts, and the statements (c)–(e).
  - ArithmeticTensorPricesPartII §8.1: maps.
- *Not in this part* (as filed):
  - the costs of these tests in the bit language, and the scheme at the mesoscopic scale (Part IX);
  - the uses of (PC) and (CS) in a compression round (Part VIII).
- *No reading:* nothing here depends on the reading of Part I 1.1.

## Final targets

Notation as filed: [m] = {0, …, m − 1}; ports modulo 4. Locators are OAI26lib at commit 25d68c0, folder D = lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal, by file and declaration.

1. **The four-port tree schemes and (NS)** (filed §3; filed §§1–2 are LC citations by C5).
   - (a) For all M, B ∈ ℕ, the rows for (M, MB, MB + 1), the sum check and the total τ form a sum scheme for (M, B) in the sense of PP §2.2(c), with 4M(MB + 1)² ≤ (M + B + 2)^10 letters. On a connected map with #V ≤ M, exactly one root and weights at most B, the unique passing labelling consists of the parent labels, the subtree totals and Σ_V w.
   - (b) For every M, the rows for (M, M, M), the name check and τ form a name scheme for M, with 4M²(M + 1) ≤ (M + 2)^10 letters.
   - (c) Hence the class (NS) of Part I 4.1, which is PP §2.2(c), holds.

   Route: LC §§11–12 at k = 4, A = ℕ. Lean: SeparatorTree.lean (Label, Valid, exists_valid, Valid.unique, Row, row_card, read, Check, sumScheme, nameScheme, HasNames.assemblyStep); SeparatorSpec.lean (NameScheme, SumScheme, HasNames). Status T1.
2. **The panel criterion at radius one** (filed §4). Hypotheses: M, b ≥ 1, a port map on a finite V, terminals t : V → {none} ∪ [b], injective names ν : V → [M].
   - (a) mark and key make (φ, mark, key) a run structure with injective keys in [8M], and marked keys lie below unmarked ones.
   - (b) If exactly one vertex has terminal 0 and G is connected, then G is a panel for t iff three things hold:
     - every vertex with a terminal has port 0 a stub;
     - #{d : root(d) = d} + #V = #{d : d marked or key(d) < key(flip d)} + 1;
     - the structure is ordered.
   - (d) Exactly one family of tags passes Generate at every vertex, namely the run labels. Under the hypotheses of (b), with tags that pass Generate everywhere, G is a panel iff Verify holds everywhere and Σ_v left = Σ_v right + 1.

   Route: Part II's criterion by labels, specialised (filed route). Lean: DiskPanel.lean (mark, key, runs, criterion, Generate, Verify, generate_iff, gen_unique, verify); DiskEuler.lean (Runs, criterion_runs). Status T1.
3. **The panel certificate and (PC)** (filed §5). For b ≥ 1, any name scheme N for M and any sum scheme S for (M, 5):
   - the letters (x, tags, y, z), the test Fill ∧ Accept and the N-names form a panel certificate for M and b (PP §2.2(d)), with at most (M + b + 2)^126 ≤ (M + b + 2)^1000 letters;
   - hence (PC) of Part I 4.1 holds given (NS), and by target 1 it holds outright.

   Lean: DiskPanel.lean (alphabet, Fill, Accept, fill_unique, fill_sound, cert, HasPanelCert.assemblyStep); DiskSpec.lean (PanelCert, HasPanelCert). Status T1.
4. **Merging steps with the Lean's constants** (filed §6). For a port map on a finite V, a finite set I, p : V → I, Q ∈ ℕ, and f a merging step (C = 1024):
   - (a) if p is led by n, so is f∘p;
   - (b) the loads of f∘p are at most 1025·load;
   - (c) for p connected, loads at most m and G k-sparse: x + 4096·y ≤ 4096·x + #V + m·k, with x = Q·cross(p) and y = Q·cross(f∘p);
   - (d) suppose n : V → I is injective, 2a ≤ Q, 4Q ≤ 2^b and 1025^(4096b)·(4Q + 1) ≤ K. Then 4096b steps from n give a cut of shrink a and size K for n.

   Route: ES 8.2(b)–(c), 8.3, 9.1 with C = 1024, c = 100, Δ = 4 (C6–C8); leaders here. Lean: SeparatorProgress.lean (Led, vol, wt, degree, load, Step, Step.led, Step.load_le, Step.centers, Step.cross_le, Step.progress, iterates); SeparatorSpec.lean (Sparse, cross, Cut). Status T1.
5. **The deterministic rule** (filed §7; G1).
   - (a) For every C ≥ 1, every fallback and every trial k ∈ [C], exactly one quantile exists, and every heavy name is a quantile.
   - (b) Exactly one pick exists.
   - (c) Exactly one f : [M] → [M] follows the C-rule, and it is a merging round with constants (C, Q) (ES 8.1).
   - At C = 1024 this is the filed statement: exactly one f follows the rule, and it is a merging step (target 4).

   Route: LC §10(a) for (c), with precedence well-founded on a finite set (Mathlib `Finite.wellFounded_of_trans_of_irrefl`). Lean: SeparatorDecision.lean (Trial, Hit, hit, quantile, heavy_quantile, Pick, Before, Rule, rule, Rule.step). Status T1.
6. **Block systems for any sum scheme** (filed §8; G3). Fix M, injective names n : V → [M], p led by n, and a sum scheme S for (M, B).
   - (a) For weights w ≤ B, exactly one labelling passes the masked S-tests, with root bit [n(v) = p(v)]. For every w, the S-total at v of a passing labelling is the sum of w over the block of v.
   - (b)–(c) If a solution exists, the headers of every passing labelling come from a solution. If exactly one solution exists, exactly one labelling passes.

   Route: LC §13 with S in place of LC §12's rows. Lean: SeparatorBlock.lean (mask, masked, fiberRoot, Checks, chk, total, System, Solution, Test, Valid, Valid.agree, Valid.solution, compile). Status T1.
7. **One certified merging round** (filed §9).
   - (b) For p : V → [M], H is a solution of the round system iff, for every i, the header H(i) records the volume, the degree and the targets of i, and i ↦ κ(H(i)) follows the rule. With injective names, the system has exactly one solution.
   - (c) If n is injective and p is led by n, exactly one labelling passes the round test, and its merge keys are f∘p for the merging step f that follows the rule. There are at most (M + 2)^93248 round labels.

   Lean: SeparatorRound.lean (Header, Stat, census, solution_iff, solved, Label, Test, valid, step, stat_card, card); SeparatorProgress.lean (hist). Status T1.
8. **The certified separator and (CS)** (filed §10; G2). Let 2a ≤ Q, 4Q ≤ 2^b, 1025^(4096b)·(4Q + 1) ≤ K and t = 4096b. On every port map on a finite V with injective names n : V → [M]:
   - exactly one labelling passes the test, and the keys of every passing labelling form a cut of shrink a and size K for n;
   - so the labels, test and key form a separator scheme for (M, a, K), with at most (M + 2)^(t + 1 + 93248·t) labels.

   With Q = 2a, b = 8a and K = 1025^(32768a)·(8a + 1), the class (CS) of Part I 4.1, which is PP §2.2(e), holds, with e = 3,055,583,232·a + 1.

   Lean: SeparatorConstruction.lean (Label, certificate, scheme, card, HasSeparator.assemblyStep); SeparatorSpec.lean (SepScheme, HasSeparator). Status T1.

**Acceptance test.** `Suggested.lean` states targets 1(c), 3, 5, 8 (both forms) and 4(d) with `sorry`. It uses simple definitions only:

- four-port maps as an involution of V × Fin 4, environments, connectedness, induced maps, partitions into connected blocks, arcs, Sparse, cross and Cut;
- the scheme structures, restated under their names because a roadmap file cannot import another;
- for target 3, panels, which need flows, areas and Disk (Part I 2.1).

It imports only the Mathlib modules it needs (finite types and cardinalities, big operators, well-founded relations). It has no sorry'd data, and the large constants stay unevaluated natural-number expressions. Target 2, and target 7 if its carriers stay small, may be added.

## Suppliers

- **The base:** NoPatchRuleByDiagonalization, a board design not yet in the merge order: Layer 2 opening text, 2.1 (panels), 2.2(b) (minors and k-sparsity), 4.1 (the classes). This roadmap goes after it.
- **NoPatchRuleByDiagonalizationPartII,** a board target whose design is not yet written: the run structures, labels, run check, orderedness and the criterion by labels (its filed §2(c)–(d); triage target 4). This roadmap goes after it.
- **Open roadmap pull requests earlier in the merge order:**
  - PlanarPricesInPositiveCharacteristic (#7654, position 522): §2.2, its vocabulary and the statements (c)–(e).
  - ArithmeticTensorPricesPartII (#6991, position 519): §8.1, maps.
- **EdgeSeparatorsOfMinorSparseGraphs** (board package, position 544): 1.1, 8.1, 8.2(b)–(c), 8.3, 9.1. This roadmap goes after it.
- **LocalCertificationOfGraphProperties** (triaged `design`, board pull request #42024; not yet in the merge order): §§1(c), (e), 6(a)–(b), 10(a)–(b), 11(a)–(e), 12 with its Comparison, and 13.
  - Its triage asks to be placed before position 519. All its suppliers are on main.
  - It must precede this roadmap (Risk 1).
- **Mathlib (confirmed at the pin):**
  - `Finite.wellFounded_of_trans_of_irrefl` (`Mathlib/Data/Fintype/Card.lean`);
  - `Finset.card_eq_sum_card_fiberwise`, `Finset.sum`, `Nat.card`, `Fin`, `Function.Injective`;
  - Lean core `WellFounded.fix`, `WellFounded.fix_eq`, through LC §10(a).
- **Tau Ceti:** nothing at the pin. It has no port maps, labelling schemes or merging rounds.

## Consumers

The later parts cite this target by its filed section numbers. The design's id table must cover each.

| Part | Cites |
| --- | --- |
| VIII (#40846), the compression round | §3(c), §5, §10, the last at shrink 12a with K = 1025^(393216a)·(96a + 1) |
| IX (#40917), graded arithmetic and the mesoscopic separator | §1(b), §3(a), §7(a), §8, §9(a), §9(c), §10, the last at Q° = B(10^902), b° = 10^905·T (G2) |
| X (#40922), the final statements | §3(c), §5, §10, as the closing terms of (NS), (PC) and (CS) |

The classes enter the input (I2_φ) through Part I 4.1 and 4.3, and from there the failure of the patch rule in every reading (Part I 5.2). That failure reaches the end goals named in Part I's Summary, through PlanarPricesInPositiveCharacteristic and ArithmeticTensorPricesPartII §8.1. PP §2.2(c)–(e) receive complete routes for statements they outline.

## Sources

- **OAI26lib.** OpenAI, the Lean 4 library of the authors' repository openai/math, folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal, at commit 25d68c0.
  - Licence class `author-page`, certified, Apache-2.0. It is machine-written and unrefereed; it was consulted as text and not built.
  - It is the same key, commit and licence class as Part I, Parts II and IV, and PlanarPricesInPositiveCharacteristic. It is recorded in packages/NoPatchRuleByDiagonalizationPartIII/sources.toml.
  - Files restated: SeparatorTree, DiskPanel, DiskEuler, SeparatorProgress, SeparatorDecision, SeparatorBlock, SeparatorRound and SeparatorConstruction. Definitions from SeparatorSpec, DiskSpec, Map and Disk.
  - All twelve files were read through the sources service at that commit, and every file:line locator of the filed Source lines agrees there (report).
- **No book or paper is cited,** as filed. The sections of LC and ES that this part uses are written there with complete routes, and their Source lines name no published text (LC §§6, 10–13; ES Layers 8–9, "written here"). So neither roadmap's literature sources are needed here.
- Every text is legally readable. No `needs-references.toml` request is made.

## Risks

1. **Order of suppliers.** This roadmap needs Part I, Part II, ES (544) and LC before it.
   - LC is not yet in the merge order. If it were placed after this roadmap, filed §§1–3 and 8 could not cite it, and the design would have to restate LC §§6, 10–13. That is the re-plan C5 forbids.
   - The design must confirm LC's placement (LC's triage asks for a place before position 519) before citing it on *Needs* lines, as Part I's triage does for unordered suppliers.
2. **Ownership of four-port certificates between LC and PP.** PP §2.2 claims "local certificates on port maps". LC's triage (its D2) states PP §2.2(c) as a special case of LC §12 and asks the maintainer to settle it. This part cites PP for the statements of the classes and LC for the general routes. It owns only the four-port closing of (NS), and that holds whichever way the question is settled.
3. **Moving ids.** Several suppliers are still under review and may renumber:
   - Part I's design (review round 3);
   - Part II's design (not written);
   - LC's design (not written);
   - ES's package (changes requested);
   - PP and ArithmeticTensorPricesPartII (open pull requests).

   Run `roadmaps overlaps` on each and re-read the cited ids before submitting.
4. **G3 coordination.** If LC's design keeps §13 for LC §12's rows only, filed §8 stays a statement of this part, with a one-step route over LC §13. If LC states §13 for an abstract scheme, filed §8 becomes a citation. Either is acceptable, but the design must not write the masking lemma or the solution transfer a second time.
5. **`Suggested.lean` size.** Target 3 needs panels, so flows, areas and Disk are restated from Part I 2.1. Target 8 needs the scheme structures and cuts. The constants 1025^(32768a) and (M + 2)^93248 must stay symbolic: no `decide` or `norm_num` evaluation. No carrier needs sorry'd data.
6. **Source quality.** The library is machine-written, unrefereed and not pinned; only the commit fixes it.
   - Every route of the filed text is written out (Status T1 throughout), or is the specialisation of a cited section with complete route.
   - The triage rechecked the arithmetic of every constant (filed §§3, 5, 6(c)–(d), 9, 10; report).
   - It did not rerun the filed random Checks. The design should keep them as computed Checks and may repeat them.

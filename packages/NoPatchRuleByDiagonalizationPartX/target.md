Verdict: part-ii
Name: NoPatchRuleByDiagonalizationPartX
Base: NoPatchRuleByDiagonalization
Owner: none

# No patch rule by diagonalization, Part X: phase B and the closure of the diagonal argument

Filed as board issue #40922. It is the last entry of a family of ten, which restates the part of the collection's Lean development that proves the failure of the patch rule. The whole filed text is in `packages/NoPatchRuleByDiagonalizationPartX/filed.md`; the brief of this job truncates it in §5, and the design reads it whole.

| Part | Roadmap | State on the board (2026-12-22) |
| --- | --- | --- |
| I | NoPatchRuleByDiagonalization | roadmap pull request #7807 (head bc4377d); merge order 526 |
| II | NoPatchRuleByDiagonalizationPartII | package in review (board pull request #42355, head 70a6c48); merge order 549 |
| III | NoPatchRuleByDiagonalizationPartIII | design submitted (board pull request #42363, head c1f131f) |
| IV | NoPatchRuleByDiagonalizationPartIV | design submitted (board pull request #42199, head 80f3dbc) |
| V | NoPatchRuleByDiagonalizationPartV | design submitted (board pull request #42238, head fba3cc2) |
| VI | NoPatchRuleByDiagonalizationPartVI | design submitted (board pull request #42233, head b1d1dea) |
| VII | NoPatchRuleByDiagonalizationPartVII | design submitted (board pull request #42239, head be706bc) |
| VIII | NoPatchRuleByDiagonalizationPartVIII | design submitted (board pull request #42364, head 407c559) |
| IX | NoPatchRuleByDiagonalizationPartIX | target #40917, claimed, not yet triaged |
| X | this roadmap | target #40922 |

**Why `part-ii`.** The target continues Part I in the direction Part I fixed, and starts where Part I stops.
- Part I (#7807) names the input (I4_φ) in its 4.3: in every reading φ, the compression property CP_φ implies phase B, PB_φ. It says there that Part X writes the route, and its Downstream consumers list Part X for "(I4_φ), 4.3, and 5.2".
- This target writes that route (filed §§1–9) once for both readings, using Part I's vocabulary without restating it: readings, ω_φ, μ_φ, nearness and its calculus (1.1–1.2), scales (1.3), the bit language (1.4), values of soups (3.1), the patch rule (3.2), sockets and kits (3.3), configurations, cost gates, bundle values, slabs, compressions and CP_φ (3.4), the classes (4.1), PA_φ, PB_φ, HD_φ (4.2), the four inputs (4.3), the diagonal and the conditional failure (5.1).
- It then closes the family (filed §§10–11): every named statement of Part I Layer 4 is discharged by the part that proves it, so that the failure of the patch rule in every reading (Part I 5.2) and, in the dyadic reading, the failure of the crossing rule hold with no hypothesis.
- The base is Part I, the board's convention for the later parts of this family (Parts II–VIII have the same base).

**No merge.** Compared by object (structures, statements, the suppliers their files name) with every open target and design on the board:
- *Part IX (#40917, claimed).* The nearest contact, and a supplier. Part IX proves phase A, PA_φ, from CP_φ given (SR) and (MS), by looms and the soup of a cut; this target proves phase B by profiles, slabs and an output soup of decorated kit records. The two share one tool, socket charges (Part IX filed §4(a)–(b)), which Part IX's filing owns and this filing cites (C6), and Part IX supplies (GA), (MS) and (I3_φ) to the closure (its filed §§1(c), 3(c), 11). Part IX's filing excludes "the supply of the classes and inputs to the final statement (Part X §10)". They plan no theory twice.
- *Parts II–VIII (packages and designs).* Suppliers only (tables below): Part IV the calculus of the bit language and the slab theorem, Part V tapes, faithful emissions, aggregates and capsules (6.1–6.3) and the host diagonal (8.1), Part VI the crossing rule and the step to the patch rule (1.1, 5.4(b)), Part VII configurations of kits (1.1, 1.3), Part VIII the compression input and its threshold (12.1, 13.1), Parts II and III the classes. None plans profiles, jobs, slabs per job length, a stage of a starter, decorated records or the output soup.
- *ArithmeticTensorProductFormulaPartIX (DESIGN #42102).* Its law class (HeckeWeil/T/Exact/Laws.lean, hwAssembled) contains the same assembly as one step; its triage (C6 there) does not restate it and takes this family only through the status of ArithmeticTensorPricesPartII §8.4(d). No shared statement.
- *Homonyms.* "Packets" (PressureLawsAndTaggedPackets, InterpolationAtRetainedPlaces, RestrictionToSynchronizedIntervalsPartII, SimultaneousArithmeticRealizationPartIV), "worker" (ArithmeticTensorProductFormula parts), "stage" (InterpolationAtRetainedPlacesPartII, RestrictionToSynchronizedIntervalsPartII) and "profiles" (EntropyProfilesAndGaussianModels) are other objects: none has soups, kits, slabs or the readings.

**Not planned elsewhere.** Details and patterns are in the report.
- `roadmaps grep` on main and at every open roadmap head finds the implication "compression implies phase B" only where the family's suppliers state it: ArithmeticTensorPricesPartII (AP2, #6991) §8.1(e), with a locator only, and PlanarPricesInPositiveCharacteristic (PP, #7654) 2.4 (e_m), with an outline that names the library's term and stops; Part I 4.3 names it. No roadmap defines starters, public sums, sorted packet lists, jobs as executions of key groups, profiles, the stage of a starter, decorated records, token charges or the output soup ("output soup" and "PhaseBOutput" have no match outside these three).
- The failure of the patch rule in every reading is stated in Part I 5.2 (route through AP2 §8.1(a), (c)–(e) and PP 2.5), and the failure of the two-error crossing rule is AP2 §8.1's statement (route through its inputs (a)–(e), "stated with locators only"). Neither has a complete route anywhere; this target supplies it (C4).
- The pinned Mathlib and Tau Ceti have no soups, kits, slabs or readings (Part I, Exact supplier contracts).

## Numbering used in this brief

**This target.** §§1–11 and their clauses are the filed numbering (`packages/NoPatchRuleByDiagonalizationPartX/filed.md`). No roadmap cites them yet. If the design renumbers into Layer.section ids, as the other parts' designs did, its README keeps a table from the filed ids to its own.

**Part I.** The filing cites Part I by Part I's filed numbering. Part I's README at #7807 (head bc4377d) has its own ids:

| Filed citation | Part I at #7807 |
| --- | --- |
| §1 readings, ω_φ, μ_φ; ε-nearness, err(n); rules (i)–(iv) of §1(c) | 1.1; 1.2 (err(n) in its Conventions); 1.2(b)(i)–(iv) |
| §1, Check (m = 1 is not a reading) | 1.2, Checks ("m = 1 is excluded") |
| §2 scales, B(i), L, N, D, processors, inputs; peak, gap | 1.3; peak and gap in its Conventions |
| §3 derivability, presentations, easy maps, fast presentations, emissions | 1.4 (the objects of AP2 §8.1) |
| §5 soups, validity, values S_φ(x), groups, group sparsity, small and fast of types A and B | AP2 §8.1 (Part I Conventions, "Inherited objects"); values 3.1; the Lean names 4.2 |
| §6(c) the patch rule PR_φ | 3.2 |
| §7(a)–(b) sockets, balance, kits on b ≥ 1 terminals over Δ, the assembly condition | 3.3 |
| §7(b)–(f) configurations, costs, weights, cost gates, acceptance, exponents, bundle values, slabs, compressions, CP_φ | 3.4 |
| §§9–10 the classes (OL), (SR), (NS), (PC), (CS), (GA), (MS); cuts and separator schemes | 4.1 (= PP 2.2(a)–(g)); cuts 2.3 |
| §11 PA_φ, PB_φ, HD_φ; the inputs (I1_φ)–(I4_φ) | 4.2; 4.3 |
| §12(a) the diagonal with its named statements; §12(b) the unconditional form | 5.1(a)–(b); 5.2 |
| §13 (the write-ups named in library headers) | the last paragraph of "Scope and ownership" |

**The other parts** (each design's rule is "§N(x) is N.m, x the m-th letter" unless stated):

| Filed citation | At the design or package named in the family table |
| --- | --- |
| Part II §3(d) (OL); §5(c) (SR) | Part II 3.2; 4.3 |
| Part III §3(c) (NS); §5 (PC); §10 (CS) | Part III 2.4; 3.4; 7.4 |
| Part IV §§1(d), 1(h); §2, 2(a), 2(b); §§3(c), 3(d), 3(e); §4, 4(b), 4(c), 4(e), 4(f); §6(d); §7(d); §8(b) | Part IV 1.4, 1.8; Layer 2, 2.1, 2.2; 3.3, 3.4, 3.5; Layer 4, 4.2, 4.3, 4.5, 4.6; 6.4; 7.4; 8.2 |
| Part V §6(a); §6(b)(i)–(iv); §6(c); §8 | Part V 6.1; 6.2(i)–(iv); 6.3; 8.1 |
| Part VI §1(b) (CR) and the Comparison of §1; §14(b) | Part VI 1.1 (CR) and 1.1(a) with its Comparison; 5.4(b) |
| Part VII §1(a); §1(c) | Part VII 1.1; 1.3 |
| Part VIII §12; §13 | Part VIII 12.1; 13.1 |
| Part IX §§1(c), 3(c), 4(a), 4(b), 11 | filed numbering of #40917 (not yet triaged) |

Part IV's own downstream list names 1.8, 2.1, 2.2, 3.3, 3.4, 4.2, 4.5, 4.6, 6.4, 7.4 and 8.2 for Part X; the filing adds 1.4 (quantifiers, filed §1(d)), 3.5 (orders of codes, filed §3(e)) and 4.3 (filed §4(c)). Part V's names 6.1, 6.2(i), (iii), (iv), 6.3 and 8.1; Part VI's names 1.1 and 5.4(b); Part VIII's names 12.1 and 13.1; Part III's names 2.4, 3.4 and 7.4. The designs are still in review, so the design of this part re-reads each at its head when writing.

**The suppliers outside the family.** The filing cites PP by a stale numbering (the family's known renumbering):

| Filed citation | PP at #7654 (head 36ed10d) |
| --- | --- |
| PlanarPricesInPositiveCharacteristic §1(b), with (a_m), (c_m), (d_m), (e_m) | 2.4 |
| §1(c), the failure of the patch rule modulo m | 2.5 |
| §2; §2(a) (an exact resolution gives the patch rule at m); §2(b) (no exact resolution modulo m) | Layer 3; 3.2; 3.3 |

AP2 §8.1, its inputs (a)–(e), its statement and its route step 1 are cited correctly at #6991 (head 571f6d5).

## Generality decisions (binding on the design)

- **G1. Phase B from compression at one parameter triple.**
  - The route of filed §§5(a) and 9 uses CP_φ once, at (p, z, t) = (10^1400, peak − gap/2, 10000), for the family (S_n)_(n<P) of §4(a). The library's `obtain_stage` (D/PhaseBSlabs.lean) calls the compression hypothesis at exactly this triple; the filing's own Checks say that every threshold CP_φ gives there serves.
  - Write CP_φ(p, z, t) for the clause of CP_φ (Part I 3.4) at one triple: there is T₀ such that at every scale with T ≥ T₀ every family of slabs, indexed by any set, each with at least one terminal, within size B(p) and width B(t), has a compression in reading φ with parameters z, t.
  - State as a final target beside the filed one: in every reading φ, CP_φ(10^1400, peak − gap/2, 10000) implies PB_φ, with the same threshold T₀. The filed (I4_φ) follows, since CP_φ gives CP_φ(p, z, t) for every t ≥ 100. Likewise filed §5(a) is stated with CP_φ(10^1400, peak − gap/2, 10000) as its hypothesis.
- **G2. Sorted packet lists over every linear order.**
  - Filed §1(a)–(b) hold for every linearly ordered set C. Filed §1(c) asks C finite only because load (Part IV 4.6) is defined there for vectors on finite sets.
  - State §1(c) also for every linear order C and every q : C → ℤ with finite support of n elements and |q(c)| ≤ 2^b: some sorted list of length n has summary q. Its route is the filed one, with the support enumerated increasingly (Mathlib `Finset.sort`, `Finset.sortedLT_sort`). The filed (c) is the case of finite C, where the support has load(q) elements.
- **Not adopted: readings beyond the two.** The route uses no property of ω_φ: §§3(d) and 7(e) re-index finite sums, and the reading enters only through ω_φ in the values and through nearness modulo μ_φ (filed §9, Check). Phase B therefore holds verbatim for any exponent weight ω : ℤ → ℝ and any modulus μ > 0. Part I 1.1 defines exactly two kinds of reading, the library's flavour is an inductive type with those two constructors (D/Flavor.lean), and no consumer needs more. The design records this in a Comparison paragraph only, as Part VII's design does for κ_φ.

## Corrections the design must make

- **C1. Part I locators.** Cite Part I by the first table above, and re-check it at its head when writing. Cite AP2 §8.1 directly for soups, validity, group sparsity, smallness and fastness of types A and B (Part I's design inherits them from there, and gives only their values and their Lean names).
- **C2. Locators of the other parts.** Cite each part by the second table. Part IX is not triaged: cite its filed numbering, and follow its design's table once it exists.
- **C3. PP numbering.** Use the third table. The filing's "PlanarPricesInPositiveCharacteristic §1(b)(e_m)", "§1(c)" and "§2(a)", "§2(b)" do not exist with that content at #7654.
- **C4. §§10–11 close statements that earlier roadmaps state.**
  - Part I 5.2 states "for every reading φ, PR_φ fails" (its `Suggested.lean` has `not_patchRule`), with a route through AP2 §8.1(a), (c)–(e) and PP 2.5, whose inputs AP2 and PP state with locators and outlines only. AP2 §8.1's statement is the failure of the two-error crossing rule of ArithmeticTensorPrices (ATP) §5.1, with a route through its inputs (a)–(e). Part VI 1.1(a) shows that CR (integer errors) holds iff that rule does.
  - So the design does not state these two failures as new statements of its own. It cites them by name and section (Part I 5.2; AP2 §8.1; Part VI 1.1(a)), and owns their *closure*: the discharge of every named statement of Part I Layer 4 by the part and section that proves it, the assembly through Part I 5.1(b), and, in the dyadic reading, the passage through Part VI 5.4(b) (targets 10 and 11 below).
  - `Suggested.lean` states the two failures as the theorems the finished family proves with no hypothesis (the acceptance test of the closure), with docstrings naming Part I 5.2 and AP2 §8.1 as the statements' home.
  - Part I's triage (its target 8) had made the unconditional theorem Part X's final target and kept a pointer in Part I; Part I's design states 5.2 instead. This brief follows the roadmap that is earlier in the merge order: Part I states, Part X closes (Risks 2).
- **C5. No back-edges.** The filed Uses paragraphs say that AP2 §8.1(e), PP 2.4 (e_m), PP 2.5 and AP2 §8.1 "could cite" §§9–11. They are earlier in the merge order, so they cannot cite this part: the relation is a Comparison paragraph here, never a Needs line there. Also, PP 2.4 states (e_m) with a route outline that names the library's step, not "with locators only" as filed §9 says; AP2 §8.1(e) is stated with a locator only.
- **C6. Socket charges.** The Lemma of filed §6 (a finite multiset of records is balanced iff its total socket charge is at most 0 at every socket) is Part IX filed §4(a), and the emission of socket charges at cost 8k used in §8(v) is Part IX filed §4(b). Cite both; state neither here. If Part IX's triage or design moves them (for instance next to Part I 3.3 or Part VII Layer 5), follow it. Part VII 5.2 ("counting a socket") is a different statement and does not replace them.
- **C7. Lean locators.** Cite the library by file and declaration name at commit 25d68c0, not by line, for example "D/PhaseBOutput.lean (Recut.stepFlavor)". The triage checked every line anchor of the filed Source lines at that commit, and all agree (report). Library identifiers appear only in locators, as filed.
- **C8. Homonyms inside the family.** Define each in Conventions and keep the senses apart:
  - "stage": a stage of a starter here (filed §5), a stage r of the compression schedule in Part VIII 11.1;
  - "tile": a pair (n, ρ) here (filed §6), the tiles of the reset in Part VIII 2.2;
  - "colour": a pair (n, κ) here, a pair (r, λ) in Part IX filed §5(c);
  - "packet": a pair (public coordinate, amount) here, the packets of hosts in Part V 0.3 and 4.1;
  - "quota": the constant Q = 3·N·B(peak − gap) here, the schedule quota(r) in Part VIII 10.1;
  - "volume": the volume of a set of jobs here and of capsules in Part V 6.3 (the same notion), and the constant Ω = N·B(peak − gap/2), which the filing also calls "the volume". Give Ω another word (for instance "the terminal budget").
- **C9. Statuses are kept as filed.**
  - §§1–3, 4(b), 5–7 and the assemblies of §§9–11 are T1. The cost clauses of §4(a) and §8 are T2: outlines in the library's order, composed from Part IV's rules and closed by budget inequalities through Part IV 8.2.
  - The filed count is right: the four library files of phase B have 62 budget goals (9 in PhaseBProfile, 18 in PhaseBSlabs, none in PhaseBRows, 35 in PhaseBOutput, of which one, before the cost clauses, is the cap inequality of §7(a)); see the report.
  - The Checks by exponents are the filer's and were recomputed by the triage (report). They stay Checks; no statement rests on them.
- **C10. Arrangement.** The filing says the part proves phase B "following the collection's Lean development". The README says what is proved and in what mathematical order. The library is where each route was checked, cited by file and declaration; it is not the plan's arrangement. The four layers of the filing are already named by their mathematics (profiles; slabs and the compressed stage; the output soup and phase B; the final statements) and are kept.

## Scope

This roadmap owns:

- sorted packet lists over a linear order, their summaries, uniqueness and existence (filed §1; G2);
- starters, public coordinates, public rows and sums, exterior public charges and thresholds, admission, and its lemma: validity as admission, loads and entry bounds of public sums, the bound Q on the grouped loads (filed §2);
- packets, jobs as capsules, profiles, net charges and temperatures, allowed profiles, the order of public coordinates and rows, executions of a job and their emissions, factors, and the factorisation of A_φ(x) over allowed profiles with the count 2^Ω (filed §3);
- the terminals of a job length, words of a key and a packet, the bits of a job, the slabs S_n with S_(n(j))(bits(j)) = factor(j), and the terminal bound of allowed profiles (filed §4);
- stages of a starter, bundle values of profiles, the compressed value, its 1/4-nearness to A_φ(x), and the bundle value as a sum over accepted choices (filed §5; G1);
- workers, tiles, colours, anchors, rows, decorations, token and socket charges per worker, goodness, roots, and the decoding theorem (filed §6);
- the output soup, its smallness of type B, its charge conditions, the validity of aggregates and the identity O_φ(x) = value(x) (filed §7);
- the fastness of the output soup of type B (filed §8, T2);
- (I4_φ) of Part I 4.3 in every reading, with the stronger form G1 (filed §9);
- the closure of the diagonal argument: the discharge of the eleven named statements of Part I Layer 4 and the failure of the patch rule in every reading with no hypothesis (filed §10, C4);
- the failure of the crossing rule in the dyadic reading with no hypothesis, and through Part VI 1.1(a) that of the two-error crossing rule of ATP §5.1 (filed §11, C4).

Boundaries:

- *Stated elsewhere and cited.*
  - Part I: 1.1–1.4, 3.1–3.4, 4.1–4.3, 5.1, and 5.2 as the statement that target 10 closes.
  - AP2 §8.1: soups, validity, group sparsity, smallness and fastness of types A and B, the inputs (a)–(e), the statement and its route step 1. PP 2.4–2.5 and Layer 3: comparison only (C5).
  - Part IV: the calculus of the bit language, emissions, loads, the slab theorem, padding and budget inequalities (second table).
  - Part V 6.1–6.3: tapes, faithful emissions, aggregates, the re-indexing (iii)–(iv) and the count of capsules; 8.1: (I1_φ).
  - Part VI 1.1 and 5.4(b): CR, its comparison with ATP §5.1, and the step CR ⇒ PR_φ (φ dyadic).
  - Part VII 1.1 and 1.3: configurations are realised by panels, and a nonzero balanced multiset with at most one root is a configuration at exactly one x.
  - Part VIII 12.1 and 13.1; Parts II, III and IX for the classes and (I3_φ); Part IX filed §4(a)–(b) for socket charges (C6).
- *Not in this part* (as filed): the routes of the classes and of (I1_φ)–(I3_φ) (Parts II, III, V, VIII, IX); the step from CR to the patch rule (Part VI); the residue counterpart of that step (PP 3.2) and the absence of exact resolutions modulo m (PP 3.3).
- *Not used:* any explicit threshold. CP_φ, and so PB_φ, ask for some T₀ only; the route returns the threshold of CP_φ at the triple of G1 (Part VIII 12.1 says why that one is not explicit).

## Final targets

Notation as filed: a scale (Part I 1.3), B(i) = 2^(iT), N, D, peak = 10^1000, gap = 10^900; a reading φ (Part I 1.1), dyadic or modulo an integer m ≥ 2; the constants b₀ = B(10^950), P = B(10^960), a₀ = B(10^220), Q = 3·N·B(peak − gap), t₀ = B(10^230) and Ω = N·B(peak − gap/2). Every locator is OAI26lib at commit 25d68c0, folder D = lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal or FF = lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SpectralPrices. Each statement is one declaration there for both readings.

1. **Sorted packet lists** (filed §1; G2). Let C be linearly ordered and b ∈ ℕ; a packet list of length n is a sequence (c_i, a_i)_(i<n) with |a_i| ≤ 2^b, its summary is Σ_i a_i·e_(c_i), and it is sorted when every a_i ≠ 0 and the c_i increase strictly.
   - (a) A sorted list has summary with entry a_i at c_i and load n.
   - (b) Two sorted lists with the same summary are equal (their lengths agree by (a)).
   - (c) For C finite, every q ∈ ℤ^C of load n with all |q(c)| ≤ 2^b is the summary of a sorted list of length n.
   - (c′) G2: the same for every linear order C and every q of finite support with n elements.

   Lean: D/PhaseBProfile.lean (Sparse.summary, Sparse.Sorted, Sorted.read, Sorted.load_eq, Sorted.unique, Sparse.exists_sorted). Status: T1.
2. **Public sums** (filed §2). Let A be a starter: a soup small of type A with fast data of width B(1000) and cost B(10^200) (AP2 §8.1). With its public coordinates (the coordinates and count, exp, negexp), public rows, public sums π(μ), exterior public charges and public threshold as filed:
   - (a) v is admitted at x iff the coordinate clauses hold and v(count) ≤ cap, v(negexp) ≤ D, v(exp) ≤ 0; so μ is valid at x iff π(μ) is admitted at x;
   - (b) load π(μ) ≤ load q(μ, ·) + 3;
   - (c) if μ ≠ 0 and #μ ≤ b₀, then 1 ≤ load π(μ) ≤ P and every entry of π(μ) is at most 2^(a₀) in absolute value;
   - (d) if μ is valid at some input, the loads of the public sums of its groups sum to at most Q.

   Lean: D/PhaseBProfile.lean (Starter, publicRow, publicExt, publicThreshold, Admits, publicSum_eq, admits_iff, valid_iff, load_publicSum, public_bounds, grouped_bound); D/Soup.lean (group, sparsity, SmallA). Status: T1.
3. **Profiles and the factorisation** (filed §3). With packets, jobs (capsules of Part V 6.3 over the keys of A and the packets, with bound P), profiles, net charges, temperatures, allowed profiles, executions and factor(j) as filed:
   - (a) emit is faithful (Part V 6.2) for the key of a job and the key of a row;
   - (b) a nonempty group, at a key k, of a multiset valid at x is emit(j, v) for a job j with key k and an execution v of j;
   - (c) for a profile J with distinct keys and executions v_j, Σ_j emit(j, v_j) is valid at x iff J is allowed at x;
   - (d) A_φ(x) = Σ over the profiles J allowed at x of ω_φ(temperature(J))·Π_(j∈J) factor(j);
   - (e) at most 2^Ω profiles are allowed at x.

   Lean: D/PhaseBProfile.lean (Packet, Job, Profile, net, temperature, Allowed, temperature_le, emit, faithful, localize, aggregate_valid, factor, weights_sum, val_eq, card_le, profile_card); D/Jobs.lean (contents_inj, exists_contents_eq, Faithful.tally, Faithful.tally_prod, Capsule.profile_bound). Status: T1.
4. **One slab per job length** (filed §4). With terminals(n) = (n + 1)·t₀, the words of a key and a packet padded to t₀ bits, and bits(j) as filed:
   - (a) there are slabs S_n (n < P), S_n with terminals(n) terminals, within size B(10^1400) and width B(10000), with S_(n(j))(bits(j)) = factor(j) for every job j;
   - (b) for every profile J allowed at some input, Σ_(j∈J) terminals(n(j)) ≤ Ω.

   Lean: D/PhaseBProfile.lean (terminals, terminal, sum_terminals, word, word_easy, bits, bits_terminal, bits_inj); D/PhaseBSlabs.lean (Guess, codec, lab, wt, codec_fast, test_sorted, test_ordered, test_pure, test_pass, wt_easy, wt_bound, compiled_sum, slabs). Status: (a) T1 given its cost clauses, which are T2 (the slab theorem, Part IV 6.4); (b) T1.
5. **The compressed stage** (filed §5; G1). A stage of a starter A is a family of slabs as in 4(a) (no size or width bound being part of it) with a compression of it with parameters z = peak − gap/2 and t = 10000 (Part I 3.4); bundle(J), value(x), choices, their costs, acceptance and terms are as filed.
   - (a) Given CP_φ(10^1400, peak − gap/2, 10000) (G1), and so given CP_φ, there is T₀ such that at every scale with T ≥ T₀ every starter has a stage; every threshold of that clause serves;
   - (b) if J is allowed at x, ω_φ(temperature(J))·Π_j factor(j) is err(Ω·B(1))-near bundle(J);
   - (c) A_φ(x) is 1/4-near value(x) at every input x;
   - (d) bundle(J) is the sum of the terms of the accepted choices; if J is allowed at some input and a choice c is accepted, then Σ_j #c_j ≤ Ω·B(1) and −D ≤ temperature(J) + cost(c)(τ) ≤ 0.

   Lean: D/PhaseBSlabs.lean (Stage, obtain_stage, bundle, value, bundle_near, value_near, cost, Accept, exponent, term, bounds, bundle_eq). Status: T1.
6. **Decorated records and their decoding** (filed §6). Fix a stage of a starter; workers, tiles, colours, anchors, rows, decorations, emit(j, c), token charges, socket charges, goodness and roots as filed.
   - (a) emit is faithful for the worker of a job and the worker of a row;
   - (b) for a configuration c of K_(n(j)) at x, the decorations by j have total token charge at most 0 everywhere iff x = bits(j);
   - (c) every emit(j, c) is good with exactly one root, and its anchors carry the packets of j, one per slot;
   - (d) a nonzero good multiset of rows of one worker w with at most one root is emit(j, c) for a job j with worker w and a configuration c of K_(n(j)) at bits(j).

   Lean: D/PhaseBRows.lean (Worker, Tile, Color, Anchor, Row, decorate, emit, emit_ne, faithful, position_sum, anchor_sum, token, TokensPass, tokens_iff, tint, roots, Balanced, bal_iff, balanced_emit, roots_emit, Good, good_iff, good_emit, decode); D/SocketCharge.lean (socketCharge_le_iff, Part IX's lemma, C6); D/GrammarKnit.lean (existsUnique_valid, Part VII 1.3). Status: T1, given Part IX filed §4(a).
7. **The output soup** (filed §7). For a stage E of a starter A, the soup O with the rows of target 6, the key of a row, the four blocks of coordinates (public coordinates of A; Δ ∪ {∗}; keys of A; pairs of a worker and a socket or token coordinate), the charges, exterior charges, thresholds, exponents and weights as filed, and cap Ω·B(1):
   - (a) O is small of type B;
   - (b) the charge conditions of a multiset of rows at x are: its posts admitted at x, at most Q anchors, the Δ-clauses of the gate, at most one root per key, and the rows of each worker good;
   - (c) for a profile J with distinct workers and a choice c, Σ_j emit(j, c_j) is valid at x for O iff J is allowed at x and c is accepted;
   - (d) the rows of each worker of a multiset valid for O form emit(j, c) for a job j of that worker;
   - (e) O_φ(x) = value(x) at every input x.

   Lean: D/PhaseBOutput.lean (post, output, small, ChargesOK, charges_iff, localize, key_checks, tax_checks, aggregate_valid, aggregate_term, value_eq). Status: T1.
8. **The output soup is fast** (filed §8). O is fast with width B(30000) and cost B(10^600), so fast of type B.

   Lean: D/PhaseBOutput.lean (rowCodec, coordCodec, tile_fast, coord_fast, threshold_easy, row_fast, post_emits, mix_fast, charge_emits, ext_emits, fast); D/SocketCharge.lean (emits_socketCharge, Part IX filed §4(b)). Status: T2 (the outline of the filing, Part IV's rules, Part IV 8.2 for the budget goals).
9. **Phase B** (filed §9; G1).
   - Filed form, (I4_φ) of Part I 4.3: in every reading φ, CP_φ implies PB_φ.
   - General form (G1): in every reading φ, CP_φ(10^1400, peak − gap/2, 10000) implies PB_φ, with the same threshold.
   - Comparison (C5): its instances are AP2 §8.1(e) (dyadic) and PP 2.4 (e_m) (modulo m), through Part I 4.3(a)–(b).

   Lean: D/PhaseBOutput.lean (Recut.stepFlavor, Recut.assemblyStep); D/Final.lean (CompressionImpliesPhaseB); D/SoupFast.lean (PhaseB). Status: T1 given the cost clauses of 4(a) and 8 (T2).
10. **The closure of the diagonal argument** (filed §10; C4).
    - (a) The eleven named statements of Part I Layer 4 hold, the inputs in every reading:

      | Statement | Proved in | Lean term |
      | --- | --- | --- |
      | (OL) | Part II 3.2 | D/DiskRouting.lean (HasOpenLift.assemblyStep) |
      | (SR) | Part II 4.3 | D/DiskRouting.lean (SparseGenus.assemblyStep) |
      | (NS) | Part III 2.4 | D/SeparatorTree.lean (HasNames.assemblyStep) |
      | (PC), given (NS) | Part III 3.4 | D/DiskPanel.lean (HasPanelCert.assemblyStep) |
      | (CS) | Part III 7.4 | D/SeparatorConstruction.lean (HasSeparator.assemblyStep) |
      | (GA) | Part IX filed §1(c) | D/SeparatorNumeric.lean (Graded.Numeric.assemblyStep) |
      | (MS), given (GA) | Part IX filed §3(c) | D/SeparatorMeso.lean (HasMeso.assemblyStep) |
      | (I1_φ) | Part V 8.1 | D/HostSimulate.lean (Host.stepFlavor) |
      | (I2_φ), given (PC), (OL), (SR), (CS) | Part VIII 13.1 | D/GrammarStep.lean (PatchImpliesCompression.stepFlavor) |
      | (I3_φ), given (SR), (MS) | Part IX filed §11 | D/PhaseA.lean (CompressionImpliesPhaseA.stepFlavor) |
      | (I4_φ) | target 9 | D/PhaseBOutput.lean (Recut.stepFlavor) |

    - (b) Hence, by Part I 5.1(b), the patch rule PR_φ fails in every reading φ: the statement of Part I 5.2, now with no hypothesis and every input routed through this family.
    - Comparison (C5): its instance modulo m is PP 2.5, on which PP 3.3 rests through PP 3.2 (the library's FF/Exact.lean, impossible, applies this theorem at m); with AP2 §8.1's route, its dyadic instance gives AP2 §8.1's statement (target 11).

    Lean: FF/NoPatch.lean (no_patch); D/Final.lean (diagonal_impossible). Status: T1 given the named statements, which the parts named prove; their statuses are those the filing lists (Parts II and III T1; Part V 8.1 T1 given its cost clauses; Part VIII 13.1 T1 given Part VII; Part IX as its triage will set; target 9 here).
11. **The crossing rule fails** (filed §11; C4). CR, the crossing rule with integer errors of Part VI 1.1, fails.
    - Route: Part VI 5.4(b) gives PR_φ at φ dyadic from CR, which target 10(b) excludes.
    - Corollary: by Part VI 1.1(a), the two-error crossing rule of ATP §5.1 fails. This is AP2 §8.1's statement, now with no hypothesis: its inputs (a), (c), (d), (e) are target 10(a)'s (I1_φ)–(I4_φ) at φ dyadic with the classes supplied, and its input (b) is Part VI 5.4(b). AP2's own route step 1 (real parts, ATP §3.1) gives the same corollary.
    - CR has no reading parameter; modulo m its place is taken by PP 3.3.

    Lean: D/Final.lean (NoCrossing.assemblyStep); D/PatchCrossing.lean (CrossingRule, NoCrossing); D/PatchSpec.lean (CrossingImpliesPatch); the dyadic forms Host.assemblyStep, CrossingImpliesPatch.assemblyStep (D/PatchFinish.lean), PatchImpliesCompression.assemblyStep, CompressionImpliesPhaseA.assemblyStep and Recut.assemblyStep. The library closes it in lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price/TensorHeight.lean (noCrossing, private to its file) and lean/OAI/NumberTheory/Transcendence/PadicLogarithms/Theorems.lean (NoCrossing.assembled); the same assembly is a step of lean/OAI/NumberTheory/HeckeWeil/T/Exact/Laws.lean (hwAssembled). Status: T1 given target 10 and Part VI 5.4(b).

`Suggested.lean` should state at least targets 9 (filed form and G1), 10(b) and 11 (the CR form and the corollary for the rule of ATP §5.1), the last two with the docstrings of C4. It may add 1 (with G2), 3(d) and 7(e) if the carriers stay small.
- It needs simple definitions only, restated under their names because a roadmap file imports no other: readings, ω_φ, μ_φ and nearness; scales; derivability, presentations, fastness, easy maps and emissions; soups, validity, values, groups, group sparsity, smallness and fastness of types A and B, and PB_φ; port maps and panels, local rules, partition functions, pieces and PR_φ; sockets, kits, configurations, cost gates, bundle values, slabs, compressions, CP_φ and CP_φ(p, z, t); labels, terms, contractions and CR; square terms and the two-error crossing rule for the corollary of 11.
- It states no class and no input of Part I Layer 4 as a hypothesis: targets 10(b) and 11 have none.
- It has no sorry'd data and no `set_option`.

## Suppliers

- **The base:** NoPatchRuleByDiagonalization (open roadmap pull request #7807, merge order 526), at the ids of the first table: 1.1–1.4, 3.1–3.4, 4.1–4.3, 5.1, and 5.2 as the statement closed by target 10. This roadmap goes after it.
- **The other parts** (this roadmap goes after each):
  - NoPatchRuleByDiagonalizationPartII (package #42355; merge order 549): 3.2 (OL), 4.3 (SR), in target 10 only.
  - NoPatchRuleByDiagonalizationPartIII (design #42363): 2.4 (NS), 3.4 (PC), 7.4 (CS), in target 10 only.
  - NoPatchRuleByDiagonalizationPartIV (design #42199): 1.4, 1.8, Layer 2 (2.1, 2.2), 3.3–3.5, Layer 4 (4.2, 4.3, 4.5, 4.6), 6.4 (the slab theorem), 7.4 (padding), 8.2 (budget inequalities).
  - NoPatchRuleByDiagonalizationPartV (design #42238): 6.1–6.3 in targets 3 and 7; 8.1 in target 10.
  - NoPatchRuleByDiagonalizationPartVI (design #42233): 1.1 and 1.1(a), 5.4(b), in target 11.
  - NoPatchRuleByDiagonalizationPartVII (design #42239): 1.1, 1.3, in target 6.
  - NoPatchRuleByDiagonalizationPartVIII (design #42364): 13.1 in target 10; 12.1 for the threshold remark.
  - NoPatchRuleByDiagonalizationPartIX (target #40917, not yet triaged): filed §§4(a)–(b) in targets 6 and 8; §§1(c), 3(c), 11 in target 10.
- **Earlier in the merge order:**
  - ArithmeticTensorPricesPartII (#6991, merge order 521) §8.1: soups, validity, group sparsity, smallness and fastness of types A and B, slabs and compressions in the dyadic reading (as Part I inherits them); its inputs (a)–(e), statement and route step 1, for the Comparisons of targets 9–11.
  - PlanarPricesInPositiveCharacteristic (#7654, merge order 524) 2.4, 2.5 and Layer 3: Comparisons only (C5).
  - ArithmeticTensorPrices (on main) §§3.1 and 5.1: P-closeness and the two-error crossing rule, for the corollary of target 11 (through Part VI 1.1(a)).
- **Mathlib (confirmed at the pin):**
  - `Fintype.orderIsoFinOfCardEq` (Mathlib/Data/Finset/Sort.lean) and `StrictMono.orderIsoOfSurjective` (Mathlib/Order/Hom/Set.lean), as filed in §1;
  - `Finset.sort` and `Finset.sortedLT_sort` (Mathlib/Data/Finset/Sort.lean), `List.Perm.eq_of_sortedLE` (Mathlib/Data/List/Sort.lean), for G2 and an alternative route of 1(b);
  - `Multiset`, `finsum`, and `Finset.prod_sum` and `Fintype.prod_sum` (Mathlib/Algebra/BigOperators/Ring/Finset.lean: a finite product of finite sums), for the factorisations.
- **Tau Ceti:** nothing used.

## Consumers

No roadmap later in the merge order cites this part yet; it is the last of the family. Its statements upgrade, in prose, the status of statements that earlier roadmaps make with locators only (C4, C5):

| Roadmap | What this part closes |
| --- | --- |
| NoPatchRuleByDiagonalization (Part I) | 4.3 (I4_φ), by target 9; 5.2, by target 10. Its Downstream consumers list Part X for both. |
| ArithmeticTensorPricesPartII | §8.1(e), by target 9 at φ dyadic; §8.1's statement, by target 11. |
| PlanarPricesInPositiveCharacteristic | 2.4 (e_m), by target 9 modulo m; 2.5, by target 10; through them 3.3. |

Through these, the closure reaches the end goals of Part I's Summary: DivisorClassesOnSurfacesOverFiniteFields modulo a prime (through PP), and ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness dyadically (through AP2 §8.1 and ArithmeticTensorProductFormula; ArithmeticTensorProductFormulaPartIX takes the family only through the status of AP2 §8.4(d)).

## Sources

- **OAI26lib.** OpenAI, the Lean 4 library of the authors' repository openai/math, commit 25d68c0 (the merge of the December 19, 2026 update the filing names). Folders: lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal and lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SpectralPrices, with the three files of target 11 elsewhere under lean/OAI.
  - Licence class `author-page`, certified, Apache-2.0. Machine-written and unrefereed; consulted as text, not built.
  - Same key, commit and licence as Part I, Parts II–VIII and PP. Recorded in `packages/NoPatchRuleByDiagonalizationPartX/sources.toml`.
  - Files read for the triage, all through the sources service at that commit:
    - restated: PhaseBProfile, PhaseBSlabs, PhaseBRows, PhaseBOutput, and SocketCharge (lines cited by the filing);
    - the notions and statements taken from earlier parts: Jobs, Soup, SoupFast, GrammarKnit, Flavor, Final, PatchCrossing, PatchSpec;
    - the terms of the closure: DiskRouting, SeparatorTree, DiskPanel, SeparatorConstruction, SeparatorNumeric, SeparatorMeso, HostSimulate, GrammarStep, PhaseA, PatchFinish, FF/NoPatch.lean and FF/Exact.lean, and the three files of target 11.

    Every line anchor of the filed Source lines agrees there (report).
- **No book or paper is cited**, as filed. The write-up on stabilizer rank that the header of PhaseBProfile compares with is not among the repository's manuscripts and is not cited (Part I, Scope and ownership).
- Every text is legally readable. No `needs-references.toml` request is made.

## Risks

1. **Suppliers are unfinished.**
   - Part IX is not yet triaged: its ids, and the home of socket charges (C6), may move. Parts III–VIII are designs in review and Part II a package in review; their ids may still move. The design re-reads each at its head and follows the board's citation forms for a supplier that is only a board design.
   - Part I is a roadmap pull request, not on main.
2. **Ownership of the unconditional failure (C4).** Part I's triage gave the theorem "PR_φ fails in every reading" to Part X and a pointer to Part I; Part I's design states it as 5.2, with `not_patchRule` in its `Suggested.lean`. This brief follows the earlier roadmap: Part I states it, Part X closes it. The maintainers may prefer the other assignment, which would move 5.2 to a pointer in Part I. Either way the Lean theorem has one proof, which needs every part: Part I's acceptance test `not_patchRule` can be closed only once this part is. That is the family's known exception to a single direction of supply (AP2 §8.1 and PP 2.4 state the inputs with locators and outlines only, and the parts that prove them come later).
3. **Merge order.** This roadmap must come after AP2 (521), PP (524), Part I (526), BooleanCircuitsAndBitArithmetic (547) and EdgeSeparatorsOfMinorSparseGraphs (548) through the parts, Part II (549) and Parts III–IX. Of the family only Parts I and II are ordered yet.
4. **Cost clauses (T2).** Targets 4(a) and 8 rest on outlines: 52 budget goals in the cost clauses and ten in the routes of §§2(c), 3(e), 4(a)–(b), 5(c) and 7(a), which the filing writes out. They are closed by Part IV 8.2 (grade arithmetic). A design that wanted T1 there would have to write each composition of Part IV's rules in full; the filing does not, and this brief does not ask it to.
5. **`Suggested.lean` size.** Targets 9–11 need most of Part I's vocabulary and AP2's soups and fastness, and target 11's corollary needs ATP §5.1's square terms. Elaboration cost, and fidelity to the wording of Part I, AP2, ATP and Part VI, are the formalisation risks. None of these carriers needs sorry'd data.
6. **Non-explicit threshold.** PB_φ asks only for some T₀, and the route returns the threshold of CP_φ at one triple, which Part VIII 12.1 does not make explicit. No statement is affected; a reviewer who asks for T₀ is answered by Part VIII 12.1.
7. **Source quality.** The library is machine-written, unrefereed and not pinned; only the commit fixes it. The triage re-derived the routes of §§2–7 and 9–11 by hand from the filing and the library and found them correct (report). So no statement rests on an unwritten step of the library, outside the T2 cost clauses.

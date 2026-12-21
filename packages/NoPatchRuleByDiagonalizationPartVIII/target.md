Verdict: part-ii
Name: NoPatchRuleByDiagonalizationPartVIII
Base: NoPatchRuleByDiagonalization
Owner: none

# No patch rule by diagonalization, Part VIII: one compression round and the schedule

Filed as board issue #40846. It is the eighth entry of a family of ten, which restates the part of the collection's Lean development that proves the failure of the patch rule:

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | NoPatchRuleByDiagonalization | design submitted (job #41591, board pull request #41683, head 920e277); review round 3 asked for changes; not yet in the merge order |
| II | NoPatchRuleByDiagonalizationPartII | triaged `part-ii`; design job #41909 available |
| III | NoPatchRuleByDiagonalizationPartIII | target #40844, claimed, not yet triaged |
| IV | NoPatchRuleByDiagonalizationPartIV | triaged `part-ii`; design job #41907 available |
| V, VI | NoPatchRuleByDiagonalizationPartV, PartVI | triaged `part-ii`; design jobs #41937, #41936 available |
| VII | NoPatchRuleByDiagonalizationPartVII | triaged `part-ii`; design job #41938 available |
| VIII | this roadmap | target #40846 |
| IX, X | NoPatchRuleByDiagonalizationPartIX, PartX | targets #40917, #40922, available |

**Why `part-ii`.** The target continues Part I in the direction Part I fixed, and it starts where Part I stops.
- Part I's design names the input (I2_φ) as a statement in its 4.3: given (PC), (OL), (SR) and (CS), the patch rule PR_φ implies the compression property CP_φ. It says there that Part VIII writes the route. Its Downstream consumers list Part VIII for "(I2_φ), 4.3".
- This target writes that route, in both readings at once. It uses Part I's vocabulary without restating it: readings, nearness and scales (1.1–1.3), panels (2.1), local rules, partition functions, pieces and PR_φ (3.2), sockets, kits with heat, decks and full kits (3.3), configurations, cost gates, κ_φ, bundle values, slabs, compressions and CP_φ (3.4), the names of the classes (4.1).
- What it adds is the compression machinery:
  - invariants of kits and cut decks, with volume accounting;
  - the reset of a kit into a cut deck certified by a panel certificate and a separator scheme;
  - slabs as kits;
  - a clipping lemma for products of expansions;
  - the extended gate;
  - alternatives from the patch rule or by cooling, and the catalog of a round;
  - the joint estimates and one round on a bundle;
  - the schedule, its eleven conditions at large scales, and the assembly.
- The base is Part I, which is the board's convention for the later parts of this family (Parts II and IV–VII have the same base).

**No merge.** Compared by object (structures, statements, the suppliers their files name) with every open target and design on the board:
- *Part VII (DESIGN #41938), grammars.* The real contact, and it is a supplier. This filing lists ten tools (G1)–(G10) with one-paragraph summaries and says each "is stated there, with its route". They are Part VII's filed §§1–4, 5(a)–(b), 7(a), 8(a), 8(b)(iii), 9, 11, 12 and 13. Part VII's triage (its C3) already assigns them to Part VII. This target's own subject is what Part VII's filing excludes: the construction of cut decks, the catalogs built from the patch rule, the gate and the schedule. So the two meet at one boundary and do not plan one theory twice (C3).
- *Part I (DESIGN-NoPatchRuleByDiagonalization).* The base. It states (I2_φ) and does not prove it.
- *Parts II (DESIGN #41909) and III (#40844).* Part II supplies windows and substitution (its filed §4(a)). Both close classes that this target takes as hypotheses: (OL) and (SR) in Part II, (NS), (PC) and (CS) in Part III. Neither plans a kit, a deck, a gate or a round.
- *Parts IX (#40917) and X (#40922).* Consumers. Part X's §10 cites this target's §13 for (I2_φ) and §12 for the threshold. Part IX's filing calls a step of its own route "the same step" as this target's §2(b)(i), the lemma on environment sockets (G1). Neither plans the compression round.
- *Parts IV, V, VI.* No shared object. Part VI clips a single expansion to an exponent window (its filed §13, library PatchFinish `clip`). That is a different lemma from this target's §4, which clips a product of expansions (library Clip.lean).
- *Homonyms.* ArithmeticTensorProductFormulaPartVI–VIII (#40867, #40869, #40870) have a "press" that compresses networks layer by layer, with panels of tickets, decks of mixers, clipped sums and cost gates of circuits. These are other objects: no kit, slab, patch rule or bundle value occurs there.

**Not planned elsewhere.** Details and patterns are in the report.
- `roadmaps grep` on main and at every open roadmap head finds the implication "patch rule implies compression" only in ArithmeticTensorPricesPartII (AP2, #6991) §8.1(c) and PlanarPricesInPositiveCharacteristic (PP, #7654) 2.4 (c_m). Both state it with a locator only. PP 2.4's route outline names the library term and stops.
- No roadmap states cut decks, the reset, the clipping of a product of expansions, extended gates, tariffs, catalogs from the patch rule, cooling, or a schedule of compression rounds. "Cooling" occurs only in SimulatedAnnealing, for temperature schedules of Markov chains.
- The pinned Mathlib and Tau Ceti have no port maps, kits, decks or partition functions of vertex rules (Part I, Exact supplier contracts).

## Numbering used in this brief

**This target.** §§1–13 and their clauses are the filed numbering (`packages/NoPatchRuleByDiagonalizationPartVIII/filed.md`). Part X's filing cites §§12 and 13, and Part IX's filing cites §2(b)(i). If the design renumbers into Layer.section ids, as Part I's design did, its README keeps a table from the filed ids to its own.

**Part I.** The filing cites Part I by Part I's filed numbering. Part I's design (board pull request #41683, head 920e277) renumbered, and it imports part of the vocabulary from AP2 §8.1 and PP 2.2:

| Filed citation | Where it is at Part I's design (head 920e277) |
| --- | --- |
| §1(a) readings, ω_φ, expansions | 1.1 |
| §1(b) nearness, err(n) | 1.2; err(n) in its Conventions |
| §1(c)(i)–(iv) rules of nearness | 1.2(b)(i)–(iv) |
| §1(d) the two proofs that split by the reading | 1.1, paragraph "Where the readings act" |
| §2 scales, B(i), L, N, D | 1.3 (the scales of AP2 §8.1) |
| §4(a) port maps, environments | Layer 2 opening text; environments and tests are PP 2.2 |
| §4(c) panels | 2.1 |
| §6(a)–(c) local rules, smallness, partition functions, patches, pieces, PR_φ | 3.2 |
| §7(a) sockets, balance, realisation | 3.3, 3.3(a) |
| §7(b) kits, heat, the assembly condition; configurations, costs, weights | 3.3; 3.4 |
| §7(c) cost gates, κ_φ, bundle values | 3.4 |
| §7(d) decks and full kits | 3.3, 3.3(b) |
| §7(e)–(f) slabs, compressions, CP_φ | 3.4 |
| §9(a), (b), (d) the classes (OL), (SR), (PC) | 4.1, which are PP 2.2(a), (b), (d) |
| §10(a) cuts, separator schemes, (CS) | 4.1 = PP 2.2(e); cuts are PP 2.2 |
| §11 the input (I2_φ) | 4.3 |

Part I's design is still under review, so the design of this part re-reads it at its head when writing.

**Part VII.** The filing cites Part VII by Part VII's filed numbering, which Part VII's triage binds its design to keep, or to map in a table (its C3). The tools (G1)–(G10) are at Part VII §§1 and 8(a) (G1); 2(a), (b), (d) and 3(a) (G2); 3(b) (G3); 3(c) (G4); 4 (G5); 9(a) (G6); 9(b)–(c) and 11(d) (G7); 7(a) and 11 (G8); 12–13 (G9); 8(b)(iii) (G10); and §5(a)–(b) is used in §3.

**Parts II and III.** Part II's triage keeps its filed ids, and its consumers table lists this target for §3(d), §4(a) and §5(c). Part III is not yet triaged; its filed §3 is (NS), §5 is (PC) and §10 is (CS).

## Generality decisions (binding on the design)

- **G1. Environment sockets over every alphabet.**
  - Filed §2(b)(i) says: a port map realises a family of tiles exactly when each tile is the environment, on that map, of the labelling by the tiles' centre labels. Its route uses nothing about the reset's labels. The library's lemma (GrammarSocket `Map.match_env`) is stated for an arbitrary label type.
  - State the general form as a final target beside the filed one. For a set Λ, a port map G on V and a family e of environments of labels in Λ (a centre label and, at each port, a label and a port), give the dart (v, i) the socket ((centre of e(v), i), (the label and port that e(v) records at i)). Then G realises these sockets iff e(v) is the environment at v of the labelling v ↦ centre of e(v), for every v. Also, the environment family of any labelling is realised by G.
  - The filed (i) is the instance in which Λ is the set of reset labels. Part IX's filing uses the same step for its looms and calls it "the same step for its tiles". It cites this general form, so the fact has one owner.
- **G2. Compression for every t.**
  - The route never uses t ≥ 100: filed §13 says so, and the library's `PatchImpliesCompression.stepFlavor` discards that hypothesis. Part I 3.4 defines compressions for every t ∈ ℕ.
  - State also the stronger conclusion as a final target: given the four classes, PR_φ implies that for all p, z, t ∈ ℕ there is T₀ such that, at every scale with T ≥ T₀, every family of slabs with at least one terminal each, within size B(p) and width B(t), has a compression with parameters z, t in reading φ.
  - The filed form, CP_φ as Part I 3.4 defines it (t ≥ 100), stays a final target. It is the instance that Part X cites.
- **No unconditional form here.** The filed statement is conditional on (PC), (OL), (SR) and (CS), as Part I 4.3 names (I2_φ). Part X's filing (its §10) supplies the four classes and assembles. Part I 4.3(b) says how the conditional inputs and the classes give AP2 §8.1(c) and PP 2.4 (c_m). So this target states no class-free form, and it makes no edge to the routes of the classes in Parts II and III.

## Corrections the design must make

- **C1. Part I locators.** Cite Part I's design numbering by the table above, and re-check it at the design's head when writing. Cite PP 2.2 directly for environments, tests, cuts, panel certificates and separator schemes, where Part I's design itself imports them.
- **C2. PlanarPricesInPositiveCharacteristic numbering.** The filing writes "PlanarPricesInPositiveCharacteristic §1(b)(c_m)". At #7654 the input (c_m) is in 2.4, the classes in 2.2(a)–(g) and the failure modulo m in 2.5; there is no §1(b) with that content. Cite PP 2.4 (c_m), and the classes by PP 2.2.
- **C3. Ownership against Part VII.** The summaries (G1)–(G10) restate Part VII's statements; Part VII owns them (its C3). Cite Part VII by section, and write no second statement, route or definition of masses, projections, refinements, recoding, trims, aggregate weights, cut decks, descriptors, exhibits, alternatives, catalogs, expanded decks or the counts.
  - Part VII's names may differ from this filing's: μ_q for mass_q, aggregate weight w_L(c), boundaries, expanded deck, u↓ for back(u), expansion of j. Write once, in Conventions, which of this filing's names stands for which of Part VII's.
  - The filing's (G3) is Part VII's four-port instance of its recoding lemma; Part VII's G2 states the general form on any finite set of slots. Cite the four-port instance.
- **C4. The classes.** The hypotheses (PC), (OL), (SR) and (CS) are the named statements of Part I 4.1, which are PP 2.2(d), (a), (b) and (e).
  - Filed §13 says where the classes are closed: Part II §§3(d) and 5(c), Part III §§3(c), 5 and 10. That is a comparison, not a *Needs* line: the conditional statement does not use those routes.
  - The separator constant of the §12 remark, K = 1025^(32768a)·(8a + 1) at shrink a, is stated in PP 2.2(e) and recalled in Part I 4.1 (CS). Cite it there, not from the untriaged Part III.
  - Part II stays a supplier, but only for windows and substitution (its §4(a)).
- **C5. The two readings' supplier forms.** Filed §13 says that AP2 §8.1(c) and PP 2.4 (c_m) state the same implication without the classes. That relation is Part I 4.3(a)–(b), with its route. Cite it; do not prove it again.
- **C6. Lean locators.** Cite the library by file and declaration name at commit 25d68c0 (for example "GrammarStep.lean (Plan.advance, plan, PatchImpliesCompression.stepFlavor)"), not by line. The triage checked every line anchor of the filed Source lines at that commit, and all agree (report), but lines move.
- **C7. The bound on partition functions.** §7(e) uses that a partition function with rules small at width W on n vertices has absolute value at most 2^(W·n) (library PatchLocal `abs_partition_le`). Part VI's route uses the same bound (its filed §13). Write it here as a one-line step of the route: at most 2^(W·n) choices of states, each with a product of weights in {−1, 0, 1}. Do not make it a numbered statement. If Part I's design adds it to the API of 3.2, cite it there instead.
- **C8. Checks are the filer's.** Keep the "Check (computed)" items of §§4, 5 and 10 as Checks only; no statement rests on them.
  - The "Recomputed" remark of §12 is right. With ρ = 12a, (CS) gives K = 1025^(393216a)·(96a + 1); at p = 0 (a = 2), log₂K lies in [7865435.03, 7865435.05] (report). Field (5) of the plan forces 37T > 2K·log₂K, so T > K once K ≥ 2^19.
  - The remark explains why T₀ is not explicit. It belongs in a Check or Comparison paragraph, not in a statement.
- **C9. Degenerate parameters.**
  - §11(d) uses the budget of stage T with T ≥ 1, through P_T. Every scale has T > 10^5000, so say so where the step is taken.
  - §1(e)(v) needs K ≥ 1 and w ≥ 1. §2 needs Δ finite (the library's `reset` assumes `Finite D`) and b ≥ 1. §5(a) has a, K ≥ 1. Keep these hypotheses visible.

## Scope

This roadmap owns:

- the invariants "well" for kits and "ready" for cut decks, the overhead function, volumes, bills, budgets, and their lemmas: the record bound, volume above size, invariance under projections, budgets on decks, the count of tuples, and the trim bound (filed §1);
- the reset of a kit into a cut deck, with its construction from a panel certificate, a separator scheme and recoded messages, and its statements (i)–(v) (filed §2), with environment sockets over every alphabet (G1);
- the kit of a slab, and bundle values and budgets at the initial gate Γ₀ (filed §3);
- the clipping predicate, its arithmetic lemma, and the clipping theorems for products of expansions in the dyadic reading and in every reading (filed §4);
- the parameters of a round, sound gates, the extended gate Γ⁺, tariffs and their lemma (filed §5);
- allowances, bounded alternatives, the expansion clause E as a predicate, the cooled and fresh alternatives, and correct catalogs (filed §6);
- the invariants of the output of a correct catalog (filed §7);
- the joint value and joint shrink estimates (filed §8);
- one round on a bundle: the fibre estimate, acceptance and volume bounds, the budget of the new kits, and the err(2N)-nearness of bundle values (filed §9);
- the schedule (area, width, cap, dim, quota), the plan with its eleven conditions and its lemma (filed §10);
- stages, the initial stage, the advance of a stage, the compression from stage T, and compression of every family of slabs under the plan (filed §11);
- the plan at all large scales, by the degree calculus (filed §12);
- the route of (I2_φ) in every reading, with the stronger form for every t (filed §13; G2).

Boundaries:

- *Stated elsewhere and cited.*
  - Part I: 1.1–1.3, the Layer 2 opening text, 2.1, 3.2–3.4, 4.1 (the names of the classes) and 4.3 (the input (I2_φ), with (a)–(b)).
  - Part VII: the tools (G1)–(G10) and §5(a)–(b) (C3).
  - Part II §4(a): windows and substitution.
  - PP 2.2: environments, tests, cuts, panel certificates, separator schemes, and the constant of (e).
  - AP2 §8.1: the dyadic carriers that Part I widens.
- *Not in this part* (as filed): the routes of (G1)–(G10) (Part VII); the routes of the classes (Parts II and III); the use of CP_φ in the phases (Parts IX and X); the discharge of the classes in the final statements (Part X §10).
- *Not used:* any explicit value of T₀. The statement asks for some T₀ only (C8).

## Final targets

Notation as filed: a reading φ (Part I 1.1); kits and decks on b ≥ 1 terminals over a set Δ (Part I 3.3); q, ρ, γ, β, λ, η, F, C and bits(w) as in target 5(a). Every locator is OAI26lib at commit 25d68c0, folder D = lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal. Every section is T1: its route is complete from Mathlib, the cited roadmaps, Part VII's statements and earlier sections.

1. **Invariants and accounting** (filed §1).
   - (a)–(d): define "well at (K, w, Z, A)" for kits; "ready at (w, Z, A)" for cut decks with rate ρ and cap K; overhead(K, σ, A, Z, d) = (ℓ·(4ℓ)^4 + 2)^K with ℓ = (A + 1)·2(K + 1)·(2Z + 1)^d·(2A + 2)^1000·(A + 2)^σ, nondecreasing in A, Z and d; volume_q, bill and "budgeted at (Γ, x, j, q, N, P)".
   - (e) the lemma:
     - (i) a well kit has at most 2^((K+1)w) records;
     - (ii) Σ_i #c_i ≤ volume_q(c) for q ≥ 1;
     - (iii) projections keep volume and bill, so budgets pass back along projections;
     - (iv) budgets of full kits bound the volume of the weighted structural tuples;
     - (v) for ready cut decks with K, q, w ≥ 1 and Σ b_i ≤ N, a set of tuples at fixed bits, each of volume at most N, has at most 2^(2wN) elements;
     - (vi) the trim of a well kit has at most 2^(W′) records, at most 2^(W′) keys and charges at most 2^h, when (K+1)w + 3 ≤ W′ and Z ≤ 2^h.

   Lean: D/GrammarReset.lean (Well, Well.card, Ready, overhead, overhead_mono, volume, bill, size_le_volume, volume_proj, bill_proj, Budgeted, Budgeted.of_proj, Budgeted.on_deck, card_le_terms, Ready.count, Well.tiny_trim); D/GrammarSpec.lean (Grammar.Tiny).
2. **The reset** (filed §2; G1). Given (PC): let U be a kit on b ≥ 1 terminals over a finite Δ, well at (K, w, Z, A), with w ≥ 4 and b ≤ A, and let 𝒮 be a separator scheme for (A, ρ, K) with at most (A + 2)^σ letters and overhead(K, σ, A, Z, #Δ) ≤ 2^w.
   - The reset deck (filed (a)) satisfies (b)(i)–(v).
   - Hence some cut deck with rate ρ and cap K, ready at (w, Z, A), has a full kit that refines U.
   - G1: environment sockets over every alphabet, as stated under Generality decisions.

   Lean: D/GrammarReset.lean (Reset, profile, Label, test, Tile, rule, realize, pass, sound, unique_lift, deck, proj, refines, deck_heat, states, footprint, ready, reset); D/GrammarSocket.lean (Env.sock, Map.match_env, Map.match_env_of).
3. **Slabs as kits** (filed §3). Let S be a slab with b ≥ 1 terminals, within size A and width u.
   - (a) Its kit satisfies the assembly condition. Its configurations at x are the state choices whose messages match at every dart, with bits x at the terminals, and the sum of their weights is S(x). The kit is well at (K, w, Z, A) for all K, Z when A·2^u ≤ 2^w.
   - (b) With Γ₀ (one coordinate, slope 1, limit 0) and j ≤ 0, the bundle value of slab kits is ω_φ(j)·Π_i S_i(x_i). If (Σ b_i)·A ≤ N, these kits are budgeted at (Γ₀, x, j, q, N, P) for every q and every P that holds everywhere.

   Lean: D/GrammarReset.lean (card_semidirect, Init.socket, Init.uniform, Init.canonical, Init.kit, Init.value, Init.size, Init.mass, Init.well, Init.cost, Init.gate, Init.bundle, Init.budgeted).
4. **Clipping a product of expansions** (filed §4).
   - (a) Clip(B, L, w, N; d, e) means: −LwN ≤ d, B·#{i : 2e_i ≤ −Lw} ≤ N, and d + Σ_i e_i ≤ 0.
   - (b) Under Clip, with every e_i ≥ −Lw and #I ≤ N: d + Σ e_i ≥ −2LwN; and if L, w ≥ 1 then B·#{i : 2BLw ≤ e_i} ≤ N.
   - (c) Dyadic. Assume B, w ≥ 1, 8B(C + 2) ≤ L, d ≤ 0 and #I ≤ N, and for each i: #J_i ≤ 2^(Cw), x_i real with absolute value at most 2^(Cw), and integers v_i(j) of absolute value at most 2^(Cw) with x_i = Σ_j 2^(e_i(j))·v_i(j). Then 2^d·Π_i x_i is err(CwN)-near modulo 2 to the sum of 2^(d + Σ e_i(j_i))·Π_i v_i(j_i) over the tuples that satisfy Clip.
   - (d) Every reading. The same with x_i ∈ ℤ expanding in φ, and ω_φ in place of the powers of 2.

   Lean: D/Clip.lean (prod_two_zpow, err_eq_zpow, abs_prod_le_two_zpow, abs_sum_le_two_zpow, Clip, Clip.lower, Clip.high_bound, Near.omit_pos, Near.omit_pos_sum, clip_prod, expands_prod).
5. **Parameters, the extended gate and tariffs** (filed §5).
   - (a) Parameters: a, K ≥ 1 and M. Put ρ = 12a, q = 4a(K + 1), β = 48aK·q^K, γ = 2β, F = 1000(K + 1), C = 12KF + 2F + 4, λ = max(8γ(C + 2), 2M + 1) and η = 2γλ; also bits(w) = F·2w, low_w, high_w and depth(w, N) = 2λ·2w·N.
   - (b) A gate sound at S has exponent at most 0 wherever it accepts.
   - (c) The extended gate Γ⁺(w, N) on Δ ⊔ {vol, neg, low, exp}, and tariffs.
   - (d) The lemma:
     - (i) the exponent of Γ⁺ at the summed tariffs is ex_Γ(j, Σ c_i) + Σ e_i;
     - (ii) Γ⁺ accepts the summed tariffs iff Γ accepts (j, Σ c_i), Σ m_i ≤ N and Clip(γ, λ, 2w, N; ex_Γ(j, Σ c_i), e);
     - (iii) if Γ is sound at S, w ≥ 1 and depth(w, N) ≤ S, then Γ⁺ is sound at S.

   Lean: D/GrammarExpand.lean (Params, rate, q, damage, B, F, C, L, H, bits, low, high, GateOK, GateOK.nonpos, Field4, Extended, four, gate, tariff, depth, gate_ok, exponent_sum, sum_low, sum_high, accept_sum).
6. **Alternatives and the catalog of a round** (filed §6). Let 𝒟 be a cut deck with rate ρ and cap K, ready at (w, Z, A).
   - (a)–(b): allowance(d, e), bounded alternatives, and the expansion clause E(K, M, λ, η, W) of PR_φ (Part I 3.2).
   - (c) If E(K, M, λ, η, 2w) holds, every descriptor has at most 2^(4w) bounded alternatives whose values expand value(d) in φ. These are the cooled alternative when d has a terminal record or positive heat, and the fresh alternatives from the pieces of E otherwise.
   - (d) Under the same hypothesis there is a catalog correct for (w, Z, A, Γ), for every gate Γ on Δ.

   Lean: D/GrammarExpand.lean (allowance, AltBounds, wide, cooled, cooled_shrink, cooled_bounds, fresh, mild, fresh_bounds, CanPatch, alternatives, Correct, catalog); D/PatchSpec.lean (Patch.Piece.Bounds, Patch.CanExpand).
7. **The output of a correct catalog** (filed §7). With buffer(w) = K·q^K + γ + (η + M)·2w:
   - (a) given (OL), configurations of the output have at most 12A records;
   - (b) if 12K ≤ w, the output has at most 2^(6w) records, and at most 2^((h+1)·4096w) full records of heat at most h;
   - (c) descriptor masses are at most K·q^K and costs at most KZ; if buffer(w) ≤ Z, charges are at most (K + 2)Z;
   - (d) given (OL), if 12K ≤ w and buffer(w) ≤ Z, the full kit of the output is well at (K, 4096w, (K + 2)Z, 12A);
   - (e) values of descriptors and of alternatives, and the number of alternatives, are at most 2^(C·2w).

   Lean: D/GrammarExpand.lean (buffer, Correct.size, Correct.tiles, Correct.records, Correct.desc_mass, Correct.desc_cost, Correct.charge_bound, Correct.well, Correct.factor_old, Correct.factor_alt, Correct.factor_count).
8. **Joint estimates** (filed §8).
   - (a) Joint value: κ_Γ(j, Σ c_i)·Σ_y Π_i x(y, i) is err(4·2w·N)-near the sum over choices z of κ_(Γ⁺)(j, Σ_i tariff(c_i, m_i, e_i(z_i)))·Σ_y Π_i v(y, i, z_i), under the hypotheses filed.
   - (b) Joint shrink: a·Σ m′_i ≤ N and d + Σ e_i ≥ −depth(w, N), under the hypotheses filed.

   Lean: D/GrammarExpand.lean (joint_value, joint_shrink).
9. **One round on a bundle** (filed §9).
   - (a) Given (SR): for an accepted tuple of volume at most N, the fibre estimate holds with error err(4·2w·N).
   - (b) Given (OL) (and (SR) for (ii)): acceptance by Γ⁺ gives acceptance by Γ and volume at most N; and if 4aK·Σ b_i ≤ N, also a·volume_q(u) ≤ N and an exponent of at least −depth(w, N).
   - (c) The full kits of the outputs are budgeted at (Γ⁺, x, j, q, N′, e ↦ e ≥ −S) when 4aK·Σ b_i ≤ N ≤ a·N′ and depth(w, N) ≤ S.
   - (d) Given (OL) and (SR), if Σ b_i ≤ N and the full kits of the 𝒟_i are budgeted, then BV_Γ(𝒟_i⁺; x, j) is err(2N)-near BV_(Γ⁺)(𝒪_i⁺; x, j).

   Lean: D/GrammarStep.lean (Step.Fiber, Parts, Choices, equiv, parts_le, sum_mass, sum_terms, sum_cost, arity, data_count, volume_next, bill_next, accept_next, weight_old, weight_next, fiber, bound_next, descend, bounds, budgeted, near); D/GrammarProject.lean (Grammar.sum_pi_fiber, CostGate.coeff, Deck.bundle_eq) for the regrouping, which is Part VII's statement (G5).
10. **The schedule and the plan** (filed §10).
    - Define area, width, cap, dim and quota as filed, and the plan (p, z, t, σ) at a scale by its eleven conditions (1)–(11).
    - Lemma (b): the monotonicities; quota(r) = a·quota(r+1) for r < T, and quota(T) = N·B(z)·B(1). Under the plan: the strict drop of quota; N·B(z)·B(p) ≤ quota(0); 4aK·N·B(z) ≤ quota(r) and 12K ≤ width(r) for all r; and, for r ≤ T, the bounds on buffer, overhead and depth.

    Lean: D/GrammarStep.lean (area, width, cap, dim, terminals, quota, Plan, width_mono, start_width, area_mono, cap_mono, dim_mono, quota_anti, quota_pos, quota_step, quota_end, Plan.quota_drop, quota_start, terminals_le_quota, basic_width, buffer_le_cap, labels_ok, depth_ok).
11. **Stages and the compression** (filed §11). Under the plan, with slabs S_x (b_x ≥ 1) indexed by any set:
    - (a) the definition of a stage r;
    - (b) stage 0 exists when every slab is within size B(p) and width B(t);
    - (c) given (PC), (OL) and (SR), stage r gives stage r + 1 for r < T, when b_x ≤ area(r) and some separator scheme for (area(r), ρ, K) has at most (area(r) + 2)^σ letters;
    - (d) stage T gives a compression with parameters z, t;
    - (e) given (PC), (OL) and (SR) and separator schemes for every A, the family has a compression.

    Lean: D/GrammarStep.lean (Stage, Plan.start, Plan.advance, Plan.finish, Plan.compress).
12. **The plan at large scales** (filed §12). If a = 2^(p+1) and E(K, M, λ, η, W) holds for all large W, there is T₀ such that the plan (p, z, t, σ) holds at every scale with T ≥ T₀. The route is the degree calculus; the remark of C8 is a Check.

    Lean: D/GrammarStep.lean (large, large_T, large_B, Cost, Cost.const, Cost.B, Cost.add, Cost.mul, Cost.pow, Cost.powT, Cost.below, Cost.close, dim_bound, width_end, width_slack, initial_slack, area_cost, cap_cost, label_slack, depth_slack, plan).
13. **The patch rule implies compression** (filed §13; G2).
    - Filed form: given (PC), (OL), (SR) and (CS), in every reading φ, PR_φ implies CP_φ. This is (I2_φ) of Part I 4.3.
    - General form (G2): the same hypotheses give compressions for all p, z, t ∈ ℕ, with no condition t ≥ 100.
    - Comparison (C5): AP2 §8.1(c) and PP 2.4 (c_m), through Part I 4.3(a)–(b).

    Lean: D/GrammarStep.lean (PatchImpliesCompression.stepFlavor, PatchImpliesCompression.assemblyStep); D/GrammarSpec.lean (HasCompression, PatchImpliesCompression); D/PatchSpec.lean (PatchRule). The library applies it in lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SpectralPrices/NoPatch.lean (no_patch).

`Suggested.lean` should state at least targets 4(b)–(d), 5(d), 8(b), 12 and 13 (filed form and G2). It may add 1(e), 2, 9(d) and 11(e) if the carriers stay small.
- It needs simple definitions only, restated under their names because a roadmap file cannot import another: readings, ω_φ, expansions and nearness; scales; port maps, environments and panels; local rules, partition functions, pieces and PR_φ; sockets, kits with heat, decks, cost gates, κ_φ, bundle values, slabs, compressions and CP_φ; and, for 13, the four classes as propositions: open lifts, limited maps and sparseness, panel certificates, cuts and separator schemes.
- It has no sorry'd data and no `set_option`.

## Suppliers

- **The base (a board design, not yet in the merge order):** NoPatchRuleByDiagonalization, at the ids of the table above:
  - 1.1–1.3, readings, expansions, nearness and its calculus, scales;
  - the Layer 2 opening text and 2.1, port maps and panels;
  - 3.2, local rules, partition functions, pieces, PR_φ;
  - 3.3–3.4, sockets, kits with heat, decks, full kits, configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ;
  - 4.1 (the names (PC), (OL), (SR), (CS)) and 4.3 ((I2_φ), and (a)–(b) for C5).

  This roadmap goes after it.
- **NoPatchRuleByDiagonalizationPartVII (a board design job, #41938, not yet written):** its filed §§1–4, 5(a)–(b), 7(a), 8(a), 8(b)(iii), 9, 11, 12 and 13, as (G1)–(G10) list them (C3). This roadmap goes after it.
- **NoPatchRuleByDiagonalizationPartII (a board design job, #41909, not yet written):** its filed §4(a), windows with ports and substitution (in §6(c)(ii)). This roadmap goes after it.
- **Earlier in the merge order (open roadmap pull requests):**
  - ArithmeticTensorPricesPartII (#6991, position 519) §8.1: the dyadic carriers of Part I 3.2–3.4, the scales, and the statement (c) (comparison, C5).
  - PlanarPricesInPositiveCharacteristic (#7654, position 522) §2.2: environments and tests, cuts, panel certificates and separator schemes, the classes (a), (b), (d) and (e), and the constant of (e); 2.4: (c_m) (comparison, C5).
- **Comparison only:** Part II §§3(d) and 5(c), and Part III §§3(c), 5 and 10, where the classes are closed (C4).
- **Mathlib (confirmed at the pin):**
  - `Fintype.prod_sum` (Mathlib/Algebra/BigOperators/Ring/Finset.lean), a finite product of finite sums;
  - `Filter.atTop`, `Filter.comap` (Mathlib/Order/Filter/AtTopBot/Defs.lean, Mathlib/Order/Filter/Defs.lean), "for all large T";
  - `Finset.abs_sum_le_sum_abs`, and `Multiset`, `Nat.card` and `Fintype`.
- **Tau Ceti:** nothing used.

## Consumers

| Part | Cites |
| --- | --- |
| X (#40922), phase B and the final statements | §13, for (I2_φ), with the classes supplied (its §10); §12, for the threshold that is not explicit |
| IX (#40917), compression implies phase A | §2(b)(i), as "the same step" for its looms; G1 makes it the general form |

Through Part X's assembly, this part enters the failure of the patch rule in every reading (Part I 5.2), which reaches the end goals of Part I's Summary through PP 2.5 and AP2 §8.1. AP2 §8.1(c) and PP 2.4 (c_m) are the supplier forms of the statement proved here (Part I 4.3(b)).

## Sources

- **OAI26lib.** OpenAI, the Lean 4 library of the authors' repository openai/math, commit 25d68c0 (the merge of the December 19, 2026 update the filing names). Folders: lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal and lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SpectralPrices.
  - Licence class `author-page`, certified, Apache-2.0. Machine-written and unrefereed; consulted as text, not built.
  - Same key, commit and licence as Part I, Parts II and IV–VII and PP. Recorded in `packages/NoPatchRuleByDiagonalizationPartVIII/sources.toml`.
  - Files read for the triage, all through the sources service at that commit:
    - restated: GrammarReset, Clip, GrammarExpand and GrammarStep, in full;
    - the notions and identities taken from earlier parts: GrammarSpec, PatchSpec, PatchLocal, GrammarSocket and GrammarProject;
    - the class terms: DiskPanel, DiskRouting and SeparatorConstruction;
    - the final statement: NoPatch.lean.

    Every line anchor of the filed Source lines agrees there (report).
- **No book or paper is cited**, as filed.
- Every text is legally readable. No `needs-references.toml` request is made.

## Risks

1. **Base and suppliers are unfinished designs.**
   - Part I's design (board pull request #41683) is in review after round 3 and not in the merge order, so its ids may still move. The designs of Part VII (#41938) and Part II (#41909) have not been written.
   - The design of this part must read Part I at its head, and Parts VII and II through their triages if their designs are not ready; both triages bind their designs to keep the filed ids or a table.
   - It must follow the board's citation forms for a supplier that is only a board design.
2. **Merge order.** This roadmap must come after AP2 (519), PP (522), Part I, Part II and Part VII, and before Parts IX and X. None of the family is ordered yet. It does not depend on Part III (C4).
3. **Ownership drift.**
   - With Part VII (C3): the filing summarises ten of Part VII's statements, and restating them would give one statement two owners.
   - With Part IX (G1): Part IX's design should cite §2(b)(i) in its general form rather than prove the environment-socket lemma again.
   - With Part VI (C7): the bound on partition functions is a route step in both.
4. **`Suggested.lean` size.**
   - Target 13 needs the vocabulary of Part I 1.1–3.4 and the four classes as propositions, all restated as simple definitions. That vocabulary is port maps, environments, panels, local rules, pieces, PR_φ, kits, decks, gates, bundle values, slabs, compressions, open lifts, limited and sparse maps, panel certificates, cuts and separator schemes.
   - Elaboration cost, and fidelity to the wording of Part I, AP2 and PP, are the formalisation risks. None of these carriers needs sorry'd data.
5. **Non-explicit threshold.** CP_φ asks only for some T₀, and the route gives one beyond a threshold larger than the separator constant K (C8). This is no risk to the statements, but a reviewer may ask for T₀; the answer is the §12 remark.
6. **Source quality.** The library is machine-written, unrefereed and not pinned; only the commit fixes it. Every route of the filed text is written out in full (T1 throughout). The triage re-derived each route of §§2 and 4–12 by hand and found them correct (report). So no statement rests on an unwritten step of the library.

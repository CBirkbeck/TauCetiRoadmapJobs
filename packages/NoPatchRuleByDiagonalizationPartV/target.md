Verdict: part-ii
Name: NoPatchRuleByDiagonalizationPartV
Base: NoPatchRuleByDiagonalization
Owner: none

# No patch rule by diagonalization, Part V: sorting on the cube and the host diagonal

This target was filed as board issue #40750. It is the fifth entry of a family of ten that writes out the diagonal argument by which the patch rule fails:

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | NoPatchRuleByDiagonalization | design #41591 submitted (board pull request #41683, head 8ac6d3f); round 2 of review asked for changes; not yet in the merge order |
| II | NoPatchRuleByDiagonalizationPartII | triaged `part-ii`; design #41909 available |
| III | NoPatchRuleByDiagonalizationPartIII | target #40844, available |
| IV | NoPatchRuleByDiagonalizationPartIV | triaged `part-ii`; design #41907 available |
| V | this roadmap | target #40750 |
| VI–X | NoPatchRuleByDiagonalizationPartVI, …, PartX | targets #40782, #40785, #40846, #40917, #40922, available |

**Why `part-ii`.** The target continues Part I in the direction Part I fixed, and it starts where Part I stops.
- Part I's design names the host diagonal HD_φ (its 4.2) and makes it the input (I1_φ) (its 4.3). It says there that the route is written by Part V.
- Part I's 4.2(b) already reduces HD_φ, in every reading at once, to a statement about pin counts. This target proves that statement. It uses Part I's vocabulary and plans nothing that Part I plans.
- The base is Part I, which is the board's convention for the later parts of a family (as for Parts II and IV).

**No merge.** The target was compared by mathematical object with every open target and design on the board.
- *Part I (DESIGN-NoPatchRuleByDiagonalization).* The two meet only at the pin form 4.2(b) and the regrouping 3.1(a), and this target cites both (C1). The overlap is a section boundary: it does not make two designs of one theory.
- *Part IV (DESIGN-NoPatchRuleByDiagonalizationPartIV).* It is a supplier. This target applies its rules of derivation, presentations, arithmetic on digits, emissions with exactly k slots, the requests and permissions of pairwise lifting, the image tests and the order of monomials. It proves none of them. Part IV's triage (its C8) assigns sorting on the cube to this part.
- *Parts IX and X.* They are consumers. Part IX cites §9 (the budgets of presentations of pins, headers, cables and invocations). Part X cites §6 (tapes, faithful emissions, aggregates, capsules) and, for (a_m), §8. Neither plans any object of this part.
- *Parts II, III, VI, VII and VIII.* None cites this target. Part II's §6(a) (a function on processors that is unchanged across every coordinate is constant) is cited by the filing, but it is library material (C5).
- *BooleanCircuitsAndBitArithmetic (BCBA; package #41747 accepted, merge order 541).* It is a supplier. It owns the bitonic networks (its 8.3, 8.4), cell-by-cell checking (3.4), two's complement (4.2) and totals per key (10.2). Its Downstream consumers already name this roadmap for exactly these sections. The specialisations written here (the cube, certificates of traces, the cargo) are not in it.
- *ArithmeticTensorProductFormulaPartIV (#40862).* Its §4 writes the mirror form of the bitonic network for another language of the collection, and it names this target "a comparison only". Both specialise BCBA 8.4, and they share no object. No merge.
- *ControlledPermutationNetworks (#41520) and LocalCertificationOfGraphProperties (#40836).* The first compares rearrangeable networks with sorting networks. The second certifies graph properties by labels. Neither plans networks checked on a hypercube, cargo, packets or hosts.

**Not planned elsewhere.** The searches and their patterns are in the report.
- `roadmaps grep` on main and at every open roadmap head finds the host diagonal only in two places, ArithmeticTensorPricesPartII (AP2, #6991) §8.1(a) and PlanarPricesInPositiveCharacteristic (PP, #7654) §2.4 (a_m). Both state it with locators only. PP adds a one-line outline ("Host.stepFlavor … uses no statement of 2.2").
- No roadmap states a network checked from the neighbours on a hypercube, a cargo check, plans of packets, a universal count, a host table or a simulation of soups.
- "bitonic" occurs on main only in the out-of-scope line of ComparisonSortingAndSelection. Mathlib and Tau Ceti at the pins have comparator networks (Tau Ceti `TauCeti.ComparatorNetwork`), the hypercube with its connectivity (Tau Ceti `SimpleGraph.hypercube`, `SimpleGraph.hammingGraph_connected`), `Tuple.sort` and `List.Perm.eq_of_sortedLE`. They have no bitonic network and no host.

## Numbering used in this brief

**This target.** §§1–9 and their clauses are the filed numbering (`packages/NoPatchRuleByDiagonalizationPartV/filed.md`). Part IX cites §9 and Part X cites §§6 and 8 by these numbers. The design may renumber into Layer.section ids, as Part I's and BCBA's designs did. If it does, the README keeps a table from the filed ids to its own.

**Part I.** The filing cites Part I by its filed numbering. Part I's design (board pull request #41683, head 8ac6d3f) has renumbered, and the design cites that numbering:

| Filed citation | Part I's design |
| --- | --- |
| §2 (scales, B(i), L, N, n, D, processors, neighbours, inputs) | 1.3 (the scales of AP2 §8.1, large scales); peak and gap: Conventions |
| §3 (derivable bits, presentations, easy and fast presentations, emissions) | 1.4 (derivability, presentations and fastness of AP2 §8.1; presentation bits, easy functions, emissions, standard presentations) |
| §5(a) (soups, validity, small of type B) | AP2 §8.1, through 3.1 |
| §5(b) (fast data of type B) | AP2 §8.1 (fast of type B: width B(30000), cost B(10^600)) |
| §5(c) (hosts, wirings, pin counts, fast hosts) | AP2 §8.1 (hosts, wirings, fast hosts); 3.1 (pin counts C_i(x), signed counts c_i(x)) |
| §5(d) (pin counts [i = 0] + c_i(x) give 1 + S_φ(x)) | 3.1(a), and its pin form 4.2(b) |
| §11 (HD_φ) | 4.2 (definition), 4.3 (input (I1_φ)) |
| §12(a) (order of quantifiers) | 5.1(a) and the Checks of 4.2 |
| §13 (the stabilizer-rank write-up) | Scope and ownership, last paragraph (not cited) |

**Part IV.** Part IV has no design yet, so the filed numbering of its target (`packages/NoPatchRuleByDiagonalizationPartIV/filed.md`) is cited. If its design renumbers, the README follows its table. The citations are:
- §1(c), (d), (h): one gate, ∀/∃, presented values;
- §2(a)–(b): products, families, options;
- §3(c), (e): bounded arithmetic, the code order;
- §4(a): emissions with exactly k slots;
- §7(c): requests Q_i and permissions;
- §7(d): images, extension by 0, padding;
- §8(a): the order of monomials.

**BCBA.** The filing cites BCBA's target numbering, and BCBA's package (#41747, head e219f87) uses this numbering:

| Filed citation | BCBA's package |
| --- | --- |
| §3(d), checking a layered computation cell by cell | 3.4 |
| §4(b), two's complement | 4.2 |
| §8, "the addition to ComparisonSortingAndSelection carried in the Needs of its §8 (a new §4.6 there)", with its cube clause | 8.3 (bitonic merge) and 8.4 (bitonic sorting network; its second bullet is the cube clause). These are BCBA's own sections, not an addition to ComparisonSortingAndSelection (C2) |
| §10(b), totals per key | 10.2 |
| §10(a), (c)–(d) (comparison in §4(d)) | 10.1, 10.3, 10.4 |

## Corrections to the filed text (binding for the design)

**C1. Part I is cited by its design's numbering, and §8 goes through the pin form.**
- Use the table above.
- The route of §8 is shorter than filed. The host V is fast (§5(c)(i)), and for every soup S that is small and fast of type B, §7(c) gives an input x with C_i(x) = [i = 0] + c_i(x) at every pin. Part I 4.2(b) then gives HD_φ in every reading, with the same host.
- §8 does not repeat Part I 3.1(a).

**C2. The bitonic network is BCBA 8.4, not an addition to ComparisonSortingAndSelection.**
- BCBA's triage kept the bitonic merge and sort in its own sections 8.3 and 8.4. Those sections record that they belong in ComparisonSortingAndSelection Layer 4 after its §4.5. BCBA carries no addition to ComparisonSortingAndSelection, and no "§4.6" exists there.
- Λ_b of §1 is the directed form of BCBA 8.4 with its h equal to b and its m equal to a. The layer (j, a) puts the minimum on the smaller index exactly when bit a of i is 0, as BCBA 8.4 directs its comparators.
- §1(a) cites BCBA 8.4, first bullet, which says that it sorts every linear order and has depth h(h + 1)/2. It also cites ComparisonSortingAndSelection §4.1 for the permutation and §4.2 for monotone maps.
- §1(c) cites the second bullet of BCBA 8.4 (its g equal to h here).
- Because §1(c) cites BCBA 8.4, the exception "the exact count b(b + 1)/2 … the Lean proves the bound b²" in the filed Status disappears. The count is BCBA's, and §2(c) keeps the bound b² that the costs use.
- One identification is written here: a layer of Λ_b acts as the composition of its 2^(b−1) disjoint comparators (Tau Ceti `TauCeti.ComparatorNetwork.apply_append`).

**C3. The requests are Part IV's.**
- The m-th request of (δ, y) in §4(b) is the word Q_m(δ, y) of Part IV §7(c), here with n = L, q = q̄, k = k̄ and c the presentation of data. κ = (ℓ_D + k̄)² is Part IV's (len c + k)².
- §4(b) cites that definition and fixes the parameters. It does not define the requests again.
- The Route of §7(c) cites Part IV §7(c) and does not restate it.

**C4. Soups without coordinates.**
- The Lean's soups have a nonempty set of coordinates (D/Soup.lean, `Soup.coord_ne`), and AP2 §8.1's soups need not.
- §7 uses a coordinate. Emissions with exactly ā slots (Part IV §4(a)) fill the list with slots of amount 0 at a fixed destination, so they need one.
- Before §7, the design applies the Comparison of Part I 3.1: add one coordinate with threshold 0 and no charge. This keeps the valid multisets, the values, smallness and fastness of type B. Then it runs §7 on that soup.

**C5. Hypercube connectivity is in the library.**
- The step in §5(c)(ii) that says "all processors are hot or none is" needs only this: a function on {0, 1}^L that is unchanged across every coordinate is constant.
- That follows from Tau Ceti `SimpleGraph.hammingGraph_connected` for `SimpleGraph.hypercube L`, which is the Hamming graph on `Fin L → Bool`. Part II's triage (its C6) routes its own §6(a) the same way.
- Cite the library, so that Part II is not a supplier of this part. If the design prefers Part II §6(a), Part II must precede it in the merge order. It does anyway, through Part IV.

**C6. Comparisons with BCBA Layer 10.** The sentence at the end of §4(d) compares the lookups of input bits checked by totals per key with BCBA 10.1 (batched lookup by a forward fill) and BCBA 10.3–10.4 (memory traces). It stays a comparison in prose and is not on a *Needs* line.

**C7. Order of the layers.**
- The filed text itself says that §9 is used from §3 on and needs nothing of §§1–8. So the order of building is not the filed order of the text.
- The design orders its layers by dependency. Either the budgets come first, or the scale-free statements (§§1, 2(a)–(d), 3(a)–(c), 6) form the first layer(s) and the budgets precede the first cost clause (§2(e) and §3(d)).
- No section may cite a later one. The table of filed ids (see Numbering) keeps Parts IX and X readable.

**C8. Lean locators.**
- Every filed file-and-line locator was checked at openai/math commit 25d68c0 (the commit Parts I, II and IV record for the same key) and agrees there. That covers Batcher, HostNetwork, HostCargo, HostPacket, HostVerify, HostCodec, Jobs, Soup, HostSimulate, Host, DSLLift, SoupFast and DiskCable. The checks are listed in the report.
- Cite the library by file and declaration at that commit, as Parts I, II and IV do. Line numbers move.

**C9. Part I's pointer.** Part I's design 1.4 says that "sorting" is written by Part IV. The sorting of this roadmap (on the cube, with its traces) is written here. The pointer is for Part I's maintainers, and Part IV's triage records the same thing (its C8 and Risk 6).

### Generality (binding)

**G1. Networks over any set of values.**
- The theorem of §2(b) holds for every set α. The Lean's α is an arbitrary type.
- BCBA 3.4 states cell-by-cell checking for finite sets of values and cells.
- The design proves §2(b) by the induction on t that is BCBA 3.4's route, which does not use finiteness. It cites BCBA 3.4 as the instance where α is finite. It does not cite 3.4 beyond its hypotheses.

**G2. Every hypercube.**
- §§1, 2(a)–(d), 3(a)–(c) and 6 use no scale. Their statements hold for every L ∈ ℕ (processors {0, 1}^L, neighbours across j < L), every h, and in §3 every ch and span, with accumulators bounded by 2^(L + ch + span).
- State them so; Part II's G3 does the same for cable assemblies. The filed forms at a scale (b = L + h with L = B(10^6), ch, span of the Notation) stay as their instances, and §§4–5 use them.
- The cost clauses §2(e) and §3(d) and everything from §4 on stay at a scale, as filed.

**G3. Reading-free headline.**
- The core of §8 is reading-free. At every scale, the host V is fast, and every soup that is small and fast of type B has an input x at which C_i(x) = [i = 0] + c_i(x) for every pin i.
- This is a final target beside the filed §8 (F12). The filed HD_φ for every reading, with the same V, follows from it by Part I 4.2(b) and stays a final target as filed.

**G4. Costs and budgets keep the filed values.** Every cost is an upper bound. Consumers cite the values (Part IX takes "headers fast at B(10^9)" from §9). A sharper bound may be added beside a filed one, never in its place.

## Scope

This roadmap owns:
- the bitonic list Λ_b read as layers (j, a), its trace and the characterisation of traces (§1, from BCBA 8.4);
- networks on 2^b positions given by bit indices and updates, their run, flattening of blocks over the cube, the check at a processor from the star of its neighbours' traces and its uniqueness theorem (§2(a)–(b));
- the sorter and the cyclic shift as such networks, with the sorted check (§2(c)–(d));
- the cost of these checks in the bit language (§2(e), T2);
- labels, boxes, addresses, letters and their order, cargo and fitting; the scan with accumulators; certificates and the cargo check with its uniqueness theorem; its cost (§3);
- payloads, data, scripts, packets and plans; permission, admissibility and the universal count score(x, i); the letters of a header and a plan, the cargo of a family of plans, and the reduction of admissibility to a sorted queue and a fitting cargo; the costs of their presentations (§4);
- states, sites, the site check, signs; cables, packing and hotness; the host V, its fastness (T2) and its pin counts C_i(x) = [i = 0] + score(x, i) (§5);
- tapes and their contents; jobs, faithful emissions, aggregates and the re-indexing of sums over valid multisets; capsules and their count (§6);
- legal data of a soup small and fast of type B, the cost of legality (T2), the session (input and scripts), the plans of a tape and score(x, i) = c_i(x) (§7);
- the host diagonal in every reading with one host, and its reading-free pin form (§8);
- the 48 size budgets at a scale (§9).

It does not own:
- scales, derivability, presentations and fastness, hosts, wirings, fast hosts, soups, validity, smallness and fastness of type B (AP2 §8.1, through Part I 1.3, 1.4, 3.1);
- values in a reading, pin counts, signed counts, regrouping by pins, HD_φ and its pin form (Part I 3.1, 4.2);
- the calculus of the bit language, emissions with exactly k slots, requests and permissions, image tests and padding, and the order of monomials (Part IV);
- comparator networks, the permutation of a network's output and monotone maps (ComparisonSortingAndSelection §§4.1–4.2);
- the bitonic networks and their partner coordinates (BCBA 8.3–8.4);
- cell-by-cell checking (BCBA 3.4), two's complement (BCBA 4.2) and totals per key (BCBA 10.2);
- hypercube connectivity (Tau Ceti).

§6(b)–(c) are not used in this part; Part X uses them in phase B (Risks 5). The library's assembly into the failure of the patch rule is Part I 5.1–5.2.

## Final targets

Notation as filed: a scale (Part I 1.3), B(i) = 2^(iT), processors p ∈ {0, 1}^L, ν(p, j) the neighbour across j, σ(p) = Σ_j p_j·2^j, ⊕ the exclusive or of binary digits. "Lean" locators are files of OAI26lib at commit 25d68c0: Bat = lean/OAI/NumberTheory/Transcendence/Shared/Batcher.lean, D = lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal. Every statement of §§1–8 is a closed theorem there, except three things: the cost clauses, the exact count b(b + 1)/2 (which is BCBA 8.4's) and the finiteness clause of §6(b)(iii). ck(ℓ, k, k′; h, d) and tr(k; h, d) are the cost expressions of filed §9.

1. **(F1) The bitonic list and its trace** (filed §1; Bat `sort`, `sort_perm`, `sort_map`, `sort_monotone`, `partner_local`, `partner_cross`, `comparatorLayer_eq`, `layers`, `length_layers`, `layers_fold`, `eq_logbook_iff`).

   For a linear order α and b ∈ ℕ, take Λ_b as filed: for a = 1, …, b in turn, the layers (a − 1, a), …, (0, a).
   - (a) The last array of the trace of x ∈ α^(2^b) is ascending and equals x∘π for a permutation π. For every monotone f into a linear order it commutes with f. Λ_b has b(b + 1)/2 ≤ b² layers.
   - (b) A sequence is the trace if and only if it starts at x and each term is the next layer applied to the previous one.
   - (c) For r < 2^h and i = 2^h·s + r, we have i ⊕ 2^j = 2^h·s + (r ⊕ 2^j) if j < h, and 2^h·(s ⊕ 2^(j−h)) + r if j ≥ h.

   Route: BCBA 8.4 with h = b, m = a (C2); ComparisonSortingAndSelection §§4.1–4.2. Status T1.
2. **(F2) Networks checked from the neighbours** (filed §2(a)–(b); D/HostNetwork.lean `Net`, `trace`, `Check`, `check_iff`, `site_neighbor`, `xorBit_slot`).

   Hypotheses (G1, G2): any set α, any L, h, d ∈ ℕ, b = L + h, and a network of depth d on 2^b positions (bit indices j_t < b, updates u_t).

   Statement: for every family x = (x_p) of blocks in α^(2^h) and every family of traces (v_p), the check at every p of x_p and the star (v_p, v_(ν(p,0)), …, v_(ν(p,L−1))) holds if and only if v_p is the true trace τ_p for every p.

   Route: σ(ν(p, j)) = σ(p) ⊕ 2^j and F1(c); induction on t (BCBA 3.4 for finite α). Status T1.
3. **(F3) The sorter and the shift** (filed §2(c)–(d); D/HostNetwork.lean `sorter`, `sorter_depth`, `sorter_monotone`, `sorter_sum`, `sorter_eq_iff`, `checkSorted_iff`, `shift`, `shift_output`).
   - (i) The sorter's output is ascending, its depth is at most b², and Σ_i f(R_d(i)) = Σ_i f(X(i)) into every additive commutative monoid. R_d = X if and only if X is ascending.
   - (ii) The sorted check holds at every p if and only if v_p = τ_p for every p and the flattened X is ascending.
   - (iii) The shift of depth b sends X to i ↦ X(i − 1), with 0 ↦ X(2^b − 1).

   Route: F1, F2, Mathlib `List.Perm.eq_of_sortedLE`; the induction of the filed route for (iii). Status T1.
4. **(F4) The cargo check** (filed §3(a)–(c); D/HostCargo.lean `Fits`, `addr_middle`, `Cut`, `Step`, `running`, `steps_iff`, `Check`, `cert`, `fits_sorted`, `pass_iff`, `check_iff`). Under the hypotheses of G2:
   - (i) The scan: for an ascending array of 2^b letters, the step holds at every position if and only if the accumulators are the running sums per address and every address d has total charge at most ℓ(d).
   - (ii) The cargo check holds at every p for a family of certificates if and only if the certificates are the canonical ones and the cargo fits.

   Route: BCBA 10.2 with addresses as keys (C2 table); F2, F3. Status T1.
5. **(F5) Costs of checks** (filed §2(e), §3(d); D/HostNetwork.lean `testCost`, `Quick`, `test`, `sorter_quick`, `test_sorted`, `shift_quick`; D/HostCargo.lean `fast_cert`, `test`).
   - (i) The check of a network costs ck(ℓ, k, k′; h, d) with width w, plus 2^h(ℓ(2k + 2) + 1) + 1 for the sorted check. The sorter's update is quick at 4k + c + 3 and the shift's at (L + h)(k + 2) + 2k + 1.
   - (ii) Certificates are fast at B(peak − gap/30). The cargo check is derivable with width w and cost B(10^1020) when the processor, block and star are easy at cost 1.

   Route detail: an outline naming the rules of Part IV §§1–3 in order, closed by §9. Status T2.
6. **(F6) The universal count** (filed §4; D/HostPacket.lean `Permitted`, `Admissible`, `score`, `letters`, `cargo`, `balance_pid`, `reqs_card_le`, `permitted_iff`, `admissible_iff`).

   At a scale, with requests as in C3:
   - (i) A family v of plans is permitted at (x, i) if and only if the total charge of its cargo at every processor is at most 0.
   - (ii) v is admissible at (x, i) if and only if its queue is ascending and its cargo fits.

   Status T1, given the budgets :236 and :303 of §9. The costs of (e) are T2: payloads, packets, data and plans are fast at B(10^615), B(10^710), B(10^620) and B(peak − gap/15).
7. **(F7) The host** (filed §5; D/HostVerify.lean `Check`, `sign`, `passed_iff`, `state_count`, `pack`, `pack_ne_hot`, `verifier`, `verifier_fast`, `wire_cases`, `verifier_count`; D/HostCodec.lean).
   - (i) The site check holds at every p if and only if the plans are admissible and every state is canonical. Hence Σ_z Π_p sign(header of p, star of z at p) = score(x, i).
   - (ii) Packing is injective and never hot.
   - (iii) For every input x and pin i, C_i(x) = [i = 0] + score(x, i) for the host V.
   - (iv) V is fast in the sense of AP2 §8.1: values in {−1, 0, 1}, derivable with width B(50) and cost B(10^1200).

   Route of (iii): C5 and (i). Status T1; (iv) T2.
8. **(F8) Tapes, jobs and capsules** (filed §6; D/Jobs.lean `contents_inj`, `exists_contents_eq`, `Faithful`, `aggregate`, `realizes`, `tally`, `tally_prod`, `profile_bound`; D/Soup.lean `finite_of_cardBound`).
   - (a) Ascending tapes with equal contents are equal. Every multiset m with #m ≤ #I is the contents of an ascending tape.
   - (b)(i)–(iv) For faithful emissions, aggregates determine (p, c). Every multiset satisfying the tag condition is an aggregate. Sums over valid multisets re-index as Σ_p Σ_c, and with weights they factor. In (iii) the set of valid multisets is finite; that clause is not in the Lean's statement, which uses `finsum`, and follows from the bijection of the route.
   - (c) At most (#K·e·#Q + 1)^t sets of capsules have a property that forces distinct keys and volume at most t.

   Route: Mathlib `List.Perm.eq_of_sortedLE`, `Tuple.sort`, `Tuple.monotone_sort`, `Fintype.sum_bijective`. Status T1.
9. **(F9) Simulation of a soup** (filed §7; D/HostSimulate.lean `Legal`, `test_legal`, `Session`, `exists_session`, `plans`, `permitted_plans`, `plans_surj`, `plans_injective`, `weights_plans`, `box_plans`, `tally_spec`, `admissible_plans`, `score_eq`, `score_pinCounts`).

   For a soup S at a scale, small and fast of type B (with a coordinate, C4):
   - (c) There are an input x and scripts H such that, for every tag t and packet u, u is allowed by x under t if and only if (t, payload of u) is legal and the script of u is H(t, payload of u).
   - (d) For every pin i, the permitted families at (x, i) are exactly the plans(a) of tapes a, one tape each. Hence score(x, i) = c_i(x), the signed count of the valid multisets of exponent sum −i (Part I 3.1).
   - (b) Legality is derivable with width q̄ and cost k̄.

   Route: Part IV §7(c) for (c), F6–F8 for (d). Status T1; (b) T2.
10. **(F10) The host diagonal** (filed §8; headline; D/HostSimulate.lean `diagonal`, `stepFlavor`; D/Host.lean `HostDiagonal`).

    For every reading φ, HD_φ (Part I 4.2) holds. At every scale, the host V of F7 is fast, and every soup S small and fast of type B has an input x with V_φ(x) = 1 + S_φ(x). V does not depend on φ or on S.

    Route: F12 and Part I 4.2(b). Status T1, given the T2 clauses F5, F6(e), F7(iv), F9(b) and Part IV §7(c).
11. **(F11) The budgets** (filed §9). Each of the 48 inequalities listed there holds at every scale. They are stated in the forms the cost clauses use, with the six written in the Lean source distinguished from the 42 reconstructed ones.

    Route: Part IV §8(a) (the order of monomials), and log₂ for the four with a power of two of a large number on the right. Status T1.
12. **(F12) The pin form of the host diagonal** (G3; reading-free).

    At every scale there is a fast host F (namely V) such that every soup S small and fast of type B has an input x with C_i(x) = [i = 0] + c_i(x) for every pin i ∈ {0, …, D}.

    Route: F7(iii), F9(d). Status T1, with the T2 clauses of F10.

`Suggested.lean` states:
- F12;
- F10 for a reading given as a parameter;
- the scale-free F1(a), F2, F3(iii), F4(i), F8(a) and F8(b)(iii).

It restates as simple definitions only what these need. For F12 and F10 that means the scales, derivability (an inductive predicate), presentations and fastness, easy maps and emissions, soups with validity, smallness and fastness of type B, hosts, wirings, pin counts, signed counts and, for F10, the values in a reading. It has no sorry'd data. It imports only the Mathlib modules it uses and the Tau Ceti modules for comparator networks and the hypercube. It keeps the constants (10^1000, 10^900 and the like) unevaluated.

## Suppliers

- **NoPatchRuleByDiagonalization, Part I** (design #41591 submitted, board pull request #41683; not yet in the merge order, to follow PP at 520): 1.3 (scales), 1.4 (bit language), 3.1 (values, pin counts, signed counts, regrouping, the Comparison for soups without coordinates), 4.2 (HD_φ and its pin form 4.2(b)), 4.3 ((I1_φ)), 5.1 (order of quantifiers, Checks).
- **NoPatchRuleByDiagonalizationPartIV** (design #41907 available; to follow BCBA, Part I and Part II): filed §§1(c), (d), (h); 2(a)–(b); 3(c), (e); 4(a); 7(c), (d); 8(a).
- **BooleanCircuitsAndBitArithmetic** (package #41747 accepted, merge order 541): 3.4, 4.2, 8.3, 8.4, 10.2; comparisons only: 10.1, 10.3, 10.4.
- **ComparisonSortingAndSelection** (on main): §§4.1, 4.2.
- **ArithmeticTensorPricesPartII** (#6991, merge order 517), through Part I: §8.1 scales, derivability, presentations, fastness, hosts, wirings, fast hosts, soups, validity, small and fast of type B.
- **Mathlib at the pin:**
  - `Tuple.sort`, `Tuple.monotone_sort` (`Mathlib/Data/Fin/Tuple/Sort.lean`);
  - `List.Perm.eq_of_sortedLE` (`Mathlib/Data/List/Sort.lean`);
  - `Fintype.sum_of_injective`, `Fintype.sum_bijective`;
  - `Multiset`, `finsum`.
- **Tau Ceti at the pin:**
  - `TauCeti.ComparatorNetwork` with `exists_perm_apply`, `apply_comp_of_monotone`, `sorts_of_sorts_bool` (`TauCeti/Combinatorics/ComparatorNetwork/Basic.lean`);
  - `SimpleGraph.hypercube`, `SimpleGraph.hammingGraph_connected` (`TauCeti/Combinatorics/SimpleGraph/Hamming.lean`).

This part goes after BCBA (541), Part I and Part IV in the merge order (and so after Part II, which Part IV needs).

## Consumers

- **NoPatchRuleByDiagonalization, Part I:** its 4.3 names Part V as the route of (I1_φ). This is a pointer, not a citation, because Part I is earlier.
- **NoPatchRuleByDiagonalizationPartIX** (#40917): §9, for the presentations of pins, headers, cables and invocations (HostCodec budgets), in the fastness of the host of a loom.
- **NoPatchRuleByDiagonalizationPartX** (#40922): §6 (tapes, faithful emissions, aggregates, re-indexing (iii)–(iv), capsules (c)) in phase B, and §8 as the route of (a_m) in its account of the final statements.
- **AP2 §8.1(a) and PP §2.4 (a_m)** state the host diagonal with locators only. F10 is their route in the dyadic reading and modulo m, through Part I 4.3(b). They are earlier in the merge order, so the relation is recorded on this side only.
- **Comparison only:** ArithmeticTensorProductFormulaPartIV (#40862) §4 (the mirror form of the bitonic network for another language).
- **Downstream, through Part I 5.1–5.2:** the failure of the patch rule in every reading. That reaches the end goals the filing names: DivisorClassesOnSurfacesOverFiniteFields modulo a prime through PP; ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness dyadically through ArithmeticTensorProductFormula.

## Sources

- `OAI26lib` is recorded in `packages/NoPatchRuleByDiagonalizationPartV/sources.toml`. It is the same work and key as the manifests of Parts I, II and IV: the collection's Lean development, openai/math at commit 25d68c0, folder lean/OAI/NumberTheory/Transcendence. The files used are Shared/Batcher.lean and, in Tensor/Diagonal, HostNetwork, HostCargo, HostPacket, HostVerify, HostCodec, Jobs, Soup, HostSimulate, Host, DSLLift, SoupFast and DiskCable.
- It was fetched through the sources service from the publisher's own repository (Apache-2.0, licence class author-page) and is certified. All thirteen files were read at that commit.
- It is machine-written and unrefereed, read as text and cited only as locators of forms, by file and declaration.
- This part has no manuscript source.
- Roadmaps cited:
  - NoPatchRuleByDiagonalization 1.3, 1.4, 3.1, 4.2, 4.3, 5.1;
  - NoPatchRuleByDiagonalizationPartIV filed §§1–4, 7, 8;
  - BooleanCircuitsAndBitArithmetic 3.4, 4.2, 8.3, 8.4, 10.1–10.4;
  - ComparisonSortingAndSelection §§4.1–4.2;
  - ArithmeticTensorPricesPartII §8.1;
  - PlanarPricesInPositiveCharacteristic §2.4 (a comparison).
- Not cited, as filed: the two write-ups that Lean docstrings name ("the stabilizer-rank reference" in Host.lean; "VP and VNP differ over every field" in Batcher.lean). No statement needs them.
- No book or paper is cited. Batcher's bitonic network enters through BCBA 8.4, which cites Batcher (1968) itself.
- No text is missing, and no `needs-references.toml` is written.

## Risks

1. **Base and suppliers are still moving.**
   - Part I's design is in review (round 2 asked for changes). The table of this brief must follow any renumbering of 1.3, 1.4, 3.1, 4.2 and 4.3.
   - Part IV has no design. Its design will likely renumber, and this part must cite its ids then.
   - BCBA's package is accepted but not yet ported; re-check 3.4, 4.2, 8.3, 8.4 and 10.2 at its port.
   - Run `roadmaps overlaps` before submitting.
2. **Merge order.** Part I and Part IV are not yet in the merge order, and BCBA is last (541). The design may cite only roadmaps that come earlier, so this part must be ordered after BCBA, Part I and Part IV.
3. **Restating instead of citing.** The filing writes in full the definitions of requests (C3), the statement of pairwise lifting (§7(c) Route), the vocabulary of hosts, soups and fastness, and the network clauses of BCBA 8.4. A review will flag each restatement. The design cites them and writes only the specialisations listed under Scope.
4. **`Suggested.lean` size.** F10 and F12 need scales, derivability, presentations, fastness, emissions, soups, hosts and wirings, all restated as simple definitions with real bodies and no sorry'd data. Elaboration cost and fidelity to AP2's wording are the main formalisation risks. The Lean of the source proves the budgets with an automation step (`diag_bound`) that never evaluates the huge constants, and `Suggested.lean` must not evaluate them either.
5. **§6(b)–(c) serve Part X only.** They are owned here as filed, because Part X's filing cites them as "Part V §6". A reviewer may ask why tools not used in this part live here. The answer is that §6 is the home of tapes and multisets of rows and that Part X consumes (b)–(c). Moving them would break Part X's citations and needs a decision for both parts, not this design alone.
6. **Source quality.**
   - The Lean development is machine-written and unrefereed, and nothing was built.
   - 42 of the 48 budget inequalities of §9 are reconstructions, not goals printed by Lean.
   - The cost clauses are outlines (T2).
   - The finiteness clause of §6(b)(iii) is not in the Lean's statement.
   - The design must not present a reconstructed inequality or an outline as a library theorem.
7. **A second bitonic form.** ArithmeticTensorProductFormulaPartIV uses the mirror form, and this part uses the directed form; both are in BCBA 8.4. A reviewer comparing them may ask for one form. That is a matter for BCBA 8.4, which already states both, not a merge.

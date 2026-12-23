# FIX-RT-PressureLawsAndTaggedPacketsPartIX~1

Repair of the red-team round 1 (passes a and b) of d74d615. Each finding, small correction and format note of the two reviews has its own section below. Overlapping items share a heading.

## RT-PressureLawsAndTaggedPacketsPartIX~1a/F01, RT-PressureLawsAndTaggedPacketsPartIX~1b/F01 (P1) — not actionable in this package: Parts V–VIII are board designs not yet admitted to the merge order, and placing them before this roadmap is the intake's decision

What changed: in Conventions "The other parts", "are cited by the family's common numbering, the one this part uses:" → "are parts of the family planned in the common numbering this part uses, and the ids cited here are the ones planned for their sections:". Both reviews ask for this sentence. It uses the wording of Part VIII's design. No citation changed.

Why no edit of this package settles the rest. The finding's premise that "no README of any of them exists … on the board" does not hold. Each of the four parts has a design README at an open board pull request:

- Part V: #43559, head 8eb8fb7
- Part VI: #43537, head 375e97e
- Part VII: #43534, head d3e6bb7
- Part VIII: #43516, head 26313c8

The reviews read only this branch's board checkout, where those folders hold a filing and a triage. At those heads every id this README cites is a heading, with the clause letters and the content used. The table under "Supplier citations of the changed sections" covers the changed sections. The unchanged 2.5 and 3.7 cite PartV 2.3, 2.4, 4.8, PartVI 1.6, 3.11 and PartVIII 3.7, which are verified there too.

None of the four designs cites this roadmap on a `*Needs:*` line. Part V names it only in the outline of 4.9 and in its consumers list, so there is no cycle.

What remains is the order: the four designs must be accepted and inserted into the merge order before this roadmap. That is the intake's decision, outside this folder. Restating the notions here would re-plan four roadmaps, which both reviews reject.

The simulation below shows that the order then repairs itself. With the four names appended after this roadmap in a scratch order, the dependency check prints `moved: PressureLawsAndTaggedPacketsPartIX moved in the merge order from #63 to #572, right after its last supplier PressureLawsAndTaggedPacketsPartVIII …`. With the four design READMEs placed in a scratch clone of content main, the section check gives `0 finding(s)`. So all cited ids resolve once the parts are admitted.

## RT-PressureLawsAndTaggedPacketsPartIX~1a/F02 (P2) — disputed

What changed: nothing in the citation form. The bare `PressureLawsAndTaggedPacketsPartV 2.4; …` form is kept on the `*Needs:*` lines and in the Dependencies paragraphs.

Evidence. The finding's cause is wrong: the missing sign does not hide the edges. Its repair would make the package fail the worker's check. Four probes, each run on a scratch copy:

1. **Dependency check now.** The current README and a copy with every Part V–VIII citation signed (`PressureLawsAndTaggedPacketsPartV §2.4`; 187 occurrences, 57 of them on `*Needs:*` lines) give the same result, `depcheck: 94 roadmaps, 399 edges, 0 problem(s)`, and again `95 roadmaps, 410 edges` in a later run (the counts move with the open-pull-request index between runs, never between the two forms). A name that is in no merge order, on main or in an open pull request adds no edge in either form. The early placement comes from F01, not from the sign.
2. **Dependency check after admission** (scratch order with Parts V–VIII inserted). Both forms give `403 edges, 0 problem(s)` (`414` in the later run), four more than before. With the parts appended after this roadmap, both forms give the `moved:` line quoted under F01. So the bare form is read as soon as the names are known.
3. **Section check now.** The signed copy gives `sections: 57 finding(s)`, every one `UNRESOLVED: … PressureLawsAndTaggedPacketsPartV §2.4: no roadmap has that name` (and so on). Those are blocking lines, and the worker's post-check refuses the package on them. The bare form gives 0.
4. **Section check after admission** (scratch clone of content main 8df1fb3 with the four design READMEs committed as `TauCetiRoadmap/<Name>/README.md`):
   - Both forms give `0 finding(s)`.
   - A bare fake id `PressureLawsAndTaggedPacketsPartV 9.9` is reported as `UNRESOLVED: … PressureLawsAndTaggedPacketsPartV §9.9: not in the README`.
   - A bare `PressureLawsAndTaggedPacketsPartVI 2.5` is reported the same way (`PressureLawsAndTaggedPacketsPartVI §2.5: not in the README`), although 2.5 is also a section of this roadmap.

So the bare ids, including those that coincide with this roadmap's own section numbers, are read as the supplier's sections and checked. They are not lost. The worker's sign check (`depgraph.sign_problems`) reports no problem in this form, on the whole file and on the changed lines (`[]`, `[]`).

When the parts are admitted, the signs can be added without changing any edge.

## RT-PressureLawsAndTaggedPacketsPartIX~1b/F02, RT-PressureLawsAndTaggedPacketsPartIX~1a/C05 (P2) — applied

What changed: 2.4(a), (d) and 2.6(b), (e) are stated for a share, as filed. New last clauses 2.4(e) and 2.6(g) state the same laws for any triple and carry `Allocation.center`, `Allocation.window`, `Allocation.shape_gap` and `Allocation.payment`. 2.4(a) defines `Allocation` for any triple. Routes, statuses and docstrings follow.

The Lean signatures are unchanged. The new clause letters come last, so (a)–(d) and (a)–(f) keep their subjects. The routes use only the total and the clauses n_j ≤ 0.99k, abs(n_j − s_j·k) ≤ 4 and n_j ≤ 50·s_j·k. The witnesses are in the adversarial table. The other places that read "allocation to a triple" were in the same four clauses (the pattern), and all are repaired. Statuses: 2.4 "(b)–(e) T1", 2.6 "(b)–(g) T1". The Junk-values convention names 2.6(g).

## RT-PressureLawsAndTaggedPacketsPartIX~1a/C01, RT-PressureLawsAndTaggedPacketsPartIX~1b/N01 (small correction) — applied

What changed: the Lean module docstring reads "Stated here, from Layer 2" and names the payment theorem and five results the token recursion rests on. Conventions "Formal statements" reads "the payment theorem 2.6(e) and five results of Layer 2 that the token recursion rests on" in place of "the headline theorems of Layer 2".

## RT-PressureLawsAndTaggedPacketsPartIX~1a/C02 (small correction) — applied

What changed: `PressureLawsAndTaggedPacketsPartV 2.3` is added, in the line's own form, to the `*Needs:*` lines of 1.1, 1.2, 1.3 and 3.8. It is also added to the Dependencies paragraphs of Layer 1 ("(points)", "(points and hues)") and Layer 3 (3.8, "(points and hues)"). Part V 2.3(e) defines points, hues and the trivial hue at its head. 3.7 and 3.9 already listed it.

## RT-PressureLawsAndTaggedPacketsPartIX~1a/C03, RT-PressureLawsAndTaggedPacketsPartIX~1b/C01 (small correction) — applied

What changed: Downstream consumers, the 4.11 comparison and, by the pattern, the Scope line give Part X's sections. Part X has a design at board pull request #43565, head c2ecfe8, in the family numbering, so filed §§11, 8(b), 5(f)–(h) and 10(f) are its 4.11, 2.8(b), 1.5(f)–(h) and 3.10(f). The Scope line adds its Layer 1, 2.7, 3.9 and 3.10.

Each of these ids was checked at that head:
- Part X 1.5(f) defines chords through this roadmap's 4.10(b).
- 2.8(b) uses 3.9(c), 4.10(e) and 4.11(d).
- 4.11 uses 2.6(a), (c) and 3.9(e).
- 3.10 holds the comparison with Definitions 3.139 and 3.140.

The reviewers' remark on tint asks for no change: Part V 4.8(c) is the definition, and the README already cites it.

## RT-PressureLawsAndTaggedPacketsPartIX~1a/C04 (small correction) — applied

What changed: in the third Check of 4.10, "every slice of Y − Z vanishes" → "the slice of Y − Z at every point vanishes", and "agree slice by slice" → "agree at every point" (twice). An added sentence: Y = 1 and Z = 0 are like on every hue, although 1 ≠ 0.

## RT-PressureLawsAndTaggedPacketsPartIX~1a/N01 (format note) — applied

What changed: the response table is written ℛ in place of R, in 12 places: 3.9(e), 4.10(e), 4.11 with (b)–(d) and route (c), and the Part V 4.8(c) contract. The stage keeps R and A_R. Conventions "Letters" records R, A_R, A and ℛ, noting that PressureLawsAndTaggedPacketsPartV 4.8(c) writes the table R.

## RT-PressureLawsAndTaggedPacketsPartIX~1a/N02 (format note) — applied

What changed: in the Summary's lane headline, "a layout valid for both" → "a layout valid for that table and for the constant of the prefix fuel". This matches 4.11, where l is valid for (ϖ, soft, m, a, b, g, A, B, C, ℛ) with B = B_f in (d).

## RT-PressureLawsAndTaggedPacketsPartIX~1b/C02 (small correction) — applied

What changed: Conventions "Fields and embeddings": "of 1.3(b), 3.8 and 3.9(d)–(e) holds as soon as the embedding σ they name exists" → "of 1.3(b), 3.8 and 3.9(d) holds as soon as the embedding σ they name exists, and that of 3.9(e) as soon as Arch K is nonempty (with Arch K empty, 3.9(e) has no address and holds trivially)".

## Supplier citations of the changed sections

Read at the heads named in the F01 section (Parts V–VIII), and at the head 4300cfd of the open pull request of PressureLawsAndTaggedPackets.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.3 | yes, at the board design head 8eb8fb7 | yes | 2.3 Tripods, normals and stages: (d) stages with slices, (e) ports, All, ideals, hues (All ideal ports) and the trivial hue, points (i, r) with r > 0, Slope |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, at the board design head 8eb8fb7 | yes | 2.4 Watches and games: (a) watches, games, Win, Get, integer signals; (b) live games; (c) pure tasks, weakening, chaining at c + 1 ≤ a, pairs, batches n ≤ e^(a−b), families |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes, at the board design head 375e97e | yes | 2.7 Knives and the selector kernel: select, its regimes, select(x, 1) = s_p x (d) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes, at the board design head 375e97e | yes | 3.11 Widths and digits: (a) monotonicity, 0, 1, negatives, products, sums, constants, integer signals |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes, at the board design head 375e97e | yes | 3.12 Fuel: (c) the binary selector at width a + b + Cg for g ≥ 32, e^(−g) ≤ η |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes, at the board design head 375e97e | yes | 3.13 Cut words: (b) reading a word at width a + C(g + abs(u) + 1)·abs(u) |
| 1.1 | PressureLawsAndTaggedPacketsPartVIII §1.1 | yes, at the board design head 26313c8 | yes | 1.1 Triforms: (a) interior triples, corner knife, tri; (b) difference formula; (d) tri(x, x, x) = −2·s_p(x); (f) the triform at a watch |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes, at the board design head 8eb8fb7 | yes | as for 1.1 |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, at the board design head 8eb8fb7 | yes | as for 1.1 |
| 1.2 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, at the board design head 8eb8fb7 | yes | 4.8 The three premises: (b) modes, admissibility, active embeddings; (c) Supplies, tokError, tint, addresses, response tables, admissible noise, Feed, layouts, validity with the output clause |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes, at the board design head 375e97e | yes | as for 1.1 |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes, at the board design head 375e97e | yes | as for 1.1 |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes, at the board design head 375e97e | yes | as for 1.1 |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII §2.3 | yes, at the board design head 26313c8 | yes | 2.3 Resolutions and preparation: (a) a resolution is a real ρ ≥ 32 |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII §2.5 | yes, at the board design head 26313c8 | yes | 2.5 Triangles and tiles: (a) tiles, integer of size, cut words of length 6, Sound(w, v); (c) reads of a sound tile |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII §3.6 | yes, at the board design head 26313c8 | yes | 3.6 Simplices: (a) out pairs and output words |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII §3.7 | yes, at the board design head 26313c8 | yes | 3.7 Patches: (a) shares, children, Spare, patches, value, Replaces, Funded |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII §3.8 | yes, at the board design head 26313c8 | yes | 3.8 Folios: (a) pages (at most e^(10¹²ρ)), folios, Eval, signs; (b) laws of Eval; (c) reference folio of a sign, characteristic 0, live game |
| 1.3 | PressureLawsAndTaggedPacketsPartV §2.3 | yes, at the board design head 8eb8fb7 | yes | as for 1.1 |
| 1.3 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, at the board design head 8eb8fb7 | yes | as for 1.1 |
| 1.3 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, at the board design head 8eb8fb7 | yes | as for 1.2 |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes, at the board design head 375e97e | yes | 1.6 Hues and tracks: Like, tracks, On, Window; (a) laws of likeness, (b) laws of tracks |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes, at the board design head 375e97e | yes | as for 1.1 |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes, at the board design head 375e97e | yes | as for 1.1 |
| 1.3 | PressureLawsAndTaggedPacketsPartVIII §3.7 | yes, at the board design head 26313c8 | yes | as for 1.2 |
| 1.3 | PressureLawsAndTaggedPacketsPartVIII §3.8 | yes, at the board design head 26313c8 | yes | as for 1.2 |
| 2.4 | PressureLawsAndTaggedPacketsPartVIII §1.1 | yes, at the board design head 26313c8 | yes | interior triples, the share condition |
| 2.4 | PressureLawsAndTaggedPacketsPartVIII §3.7 | yes, at the board design head 26313c8 | yes | shares |
| 2.6 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, at the board design head 8eb8fb7 | yes | (c) tokError(m, A, t, thin) = m·e^(−t) − t if thin, A·m·t otherwise |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.3 | yes, at the board design head 8eb8fb7 | yes | as for 1.1 |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, at the board design head 8eb8fb7 | yes | as for 1.1 |
| 3.8 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, at the board design head 8eb8fb7 | yes | as for 1.2 |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes, at the board design head 375e97e | yes | 1.3 Rates, slabs and markers: (d) s_p(1) = 0 at every point |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes, at the board design head 375e97e | yes | as for 1.3 |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes, at the board design head 375e97e | yes | as for 1.1 |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes, at the board design head 375e97e | yes | as for 1.1 |
| 3.8 | PressureLawsAndTaggedPacketsPartVIII §3.8 | yes, at the board design head 26313c8 | yes | as for 1.2 |
| 3.9 | PressureLawsAndTaggedPacketsPartV §2.3 | yes, at the board design head 8eb8fb7 | yes | slopes, for liveness |
| 3.9 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, at the board design head 8eb8fb7 | yes | as for 1.1 |
| 3.9 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, at the board design head 8eb8fb7 | yes | (c) addresses and response tables |
| 3.9 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes, at the board design head 375e97e | yes | as for 1.1 |
| 3.9 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes, at the board design head 375e97e | yes | fuel |
| 4.10 | PressureLawsAndTaggedPackets §2.10 | yes, at the open pull request head 4300cfd | yes | 2.10: designs with M, I, b_i, w_i, prec_i, center_i, goal_i, pad, v |
| 4.10 | PressureLawsAndTaggedPacketsPartV §2.3 | yes, at the board design head 8eb8fb7 | yes | as for 1.1 |
| 4.10 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, at the board design head 8eb8fb7 | yes | as for 1.1 |
| 4.10 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, at the board design head 8eb8fb7 | yes | as for 1.2 |
| 4.10 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes, at the board design head 375e97e | yes | as for 1.3 |
| 4.10 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes, at the board design head 375e97e | yes | as for 1.1 |
| 4.10 | PressureLawsAndTaggedPacketsPartVII §2.5 | yes, at the board design head d3e6bb7 | yes | 2.5 Layers on a stage and pure outputs: (b) Pure(L, p, y) |
| 4.11 | PressureLawsAndTaggedPackets §2.9 | yes, at the open pull request head 4300cfd | yes | 2.9: Scale(m, L, a) and Cube(w) |
| 4.11 | PressureLawsAndTaggedPackets §2.10 | yes, at the open pull request head 4300cfd | yes | as for 4.10 |
| 4.11 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, at the board design head 8eb8fb7 | yes | as for 1.1 |
| 4.11 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, at the board design head 8eb8fb7 | yes | as for 1.2, every clause of validity |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes, at the board design head 375e97e | yes | as for 1.3 |
| 4.11 | PressureLawsAndTaggedPacketsPartVII §2.5 | yes, at the board design head d3e6bb7 | yes | as for 4.10 |
| 4.11 | PressureLawsAndTaggedPacketsPartVII §3.8 | yes, at the board design head d3e6bb7 | yes | 3.8 The prefix relation: (a) track clause at centre log r_o − log L and specialize clause |
| 4.11 | PressureLawsAndTaggedPacketsPartVII §4.11 | yes, at the board design head d3e6bb7 | yes | 4.11 Integral signals and prefix fuel: (b) prefix fuel, B = 1000·β(C, W) with β = 16C + W + 1 (its 3.10); (c) the integral prefix code ("the integral transaction" here) at exp(Lw + β·L(g + log L)); (d) tint satisfies its hypothesis |

The bare ids are written here with a sign only to name the section; the README keeps the bare form (see 1a/F02).

## Adversarial pass of the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.4(e), centre law for any triple | s = (0.5, 0.5, 0.2) (total 1.2, not a share), k = 10, n = (5, 5, 0) | clauses: 5 ≤ 9.9; abs(5 − 5) = 0, abs(0 − 2) = 2 ≤ 4; 5 ≤ 250, 0 ≤ 100. a = log 10 = 2.3026 is a centre of 10; a + log 0.5 = log 5 = 1.6094, and abs(log 5 − log 5) = 0 ≤ 2 + 2·10⁴. General step: 10⁵/k + 200/n_j ≤ 10⁵/n_j iff n_j/k ≤ 0.998; here 0.5 | holds | none |
| 2.4(e), a negative coordinate | s = (2, −1, 0) | n_1 ≤ 50·(−1)·k forces n_1 = 0, so abs(0 + k) ≤ 4; n_2 ≤ 0 forces n_2 = 0; then n_0 = k ≤ 0.99k forces k = 0. Only the zero allocation of 0 exists, and no n_j > 0, as the second law says | holds (vacuous) | none |
| 2.4(e), window law at n_j = 0.99k | k = 100, n_j = 99, t = 32 | 1.002·radius(32, 100) = 0.01002·e^(−160) ≤ radius(32, 99) = 0.010101·e^(−160) | holds | none |
| 2.4(e), third law for any triple | s_j ≤ e^(−precision), any sign of s_j | 1 ≤ n_j ≤ 50·s_j·k ≤ 50k·e^(−100t)·k^(−100) ≤ 50e^(−3200) < 1 (k ≥ 1, since n_j ≤ 0.99k); s_j < 0 gives n_j ≤ 0 directly | holds | none |
| 2.4(d), share form (filed §4(d)) | s = (1/2, 1/2, 0), k = 2, n = (1, 1, 0) | j = 2: s_2 = 0 ≤ e^(−precision) and n_2 = 0; j = 0: Center(2, log 2) gives Center(1, log 2 + log 0.5 = 0), abs(0) ≤ 100002 | holds | none |
| 2.6(g), square-root gap for any triple | (5, 5, 0) of 10 to (0.5, 0.5, 0.2) | Σshape = 2(5 − √5/2) = 10 − √5 = 7.764; shape(10) − √10/1000 = 10 − 1.5811 − 0.0032 = 8.4157 | holds | none |
| 2.6(g), payment for any triple | same allocation, not thin, C = 1, A = t ≥ e^(10⁶) | need = 0 (2.6(d)); α_j = At·shape(n_j); second inequality: 10²⁹·100(t + 2.303) ≤ At(√5 − √10/2 − √10/1000) = 0.652·At, true as A ≥ 10⁴⁰ | holds | none |
| 2.6(b), (e), share form | (34, 33, 33) of 100 to (1/3, 1/3, 1/3) | 91.34 ≤ 94.99, as in the Check | holds | none |
| Conventions, characteristic 0 and 3.9(e) | K of characteristic 0 with no ring map to ℂ (ℚ adjoined more than continuum many indeterminates); K = 𝔽_p | first: Arch K = ∅, characteristic 0 is not implied, no address exists, so 3.9(e) holds with every table; second: the hypothesis fails | the new sentence is true; the old one was false for the first K | applied (b/C02) |
| 4.10 Check, trivial hue | h = {0}, Y = 1, Z = 0 | Like_h(1, 0) iff s_o(1) ∈ {0} at every point, true by PressureLawsAndTaggedPacketsPartVI 1.3(d); 1 ≠ 0 in a nonzero algebra | holds | wording (a/C04) |
| Summary, lane headline | the hypotheses of 4.11(d) | valid for (ϖ, soft, m, a, b, g, A, B_f, C, ℛ) with Vocabulary at ℛ: "that table" is ℛ, "the constant of the prefix fuel" is B_f | agrees with 4.11 | wording (a/N02) |
| ℛ renaming | every occurrence | 12 replaced; 5 remaining R are stages or watches (R, e) (Conventions "Games", "Stages", Layer 1 opening, 4.10 opening, the Part V 2.4 contract) | consistent | a/N01 |

## Checks run

- **Elaboration.** `lake env lean packages/PressureLawsAndTaggedPacketsPartIX/Suggested.lean`, run from the content checkout: six warnings "declaration uses `sorry`" (lines 77, 84, 93, 103, 129, 137), no error, 9 s.
- **Signatures.** A scratch copy of the file with `#check @…` for all 15 declarations was elaborated once. The elaborated types are unchanged by this round, since only docstrings changed. They agree with the README:
  - `Allocation`, `Allocation.center`, `Allocation.window`, `Allocation.shape_gap` and `Allocation.payment` take any `s : Fin 3 → ℝ`, as 2.4(a), 2.4(e) and 2.6(g) say.
  - `exists_allocation` carries the three share hypotheses of 2.4(b).
  - No declaration lost a binder: the file has no `variable`.
- **Dependency check** (the command of the brief), last run: `depcheck: 95 roadmaps, 410 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line. The unedited README gives the same line in the same run. Earlier runs of this job printed 94/399 and 96/413: the open-pull-request index moved between runs.
- **Section check** (the command of the brief):
  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
  sections: 0 finding(s) against 8df1fb33a3e8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```
  The same README against the scratch clone with Parts V–VIII admitted: `sections: 0 finding(s) against 2e49c862817f`. So every id cited on the edited `*Needs:*` lines, including the new PartV 2.3, resolves at the design heads.
- **Sign check.** `depgraph.sign_problems` on the edited README, against the base and on the whole file: `[]`, `[]`.
- **Placement after admission** (scratch orders, edited README):
  - Parts V–VIII inserted after PressureLawsAndTaggedPackets: `417 edges, 0 problem(s)` (run at 413 edges without them).
  - The same with Part X appended after this roadmap: `417 edges, 0 problem(s)`. The Part X ids added to Downstream consumers and Scope create no edge back.
  - Parts V–VIII appended after this roadmap: the `moved:` line quoted under 1a/F01.
- Scratch clone and probes: they lie in the job's scratch folder. Nothing outside the package changed.

## Gate failures listed in the brief

None were listed.

## For the maintainer

- This roadmap cannot reach main before PressureLawsAndTaggedPacketsPartV, PartVI, PartVII and PartVIII. Their designs are open board pull requests #43559, #43537, #43534 and #43516, and none is in the merge order. Once they are accepted and inserted, the worker moves this roadmap after Part VIII (simulated above). The 57 Part V–VIII citations on `*Needs:*` lines, and those of the Dependencies paragraphs, can then be signed without any change of edges.
- Ids this README cites are those of the four designs at their heads. A repair round of one of those designs that renumbers a section breaks the citation here. The REV-DESIGN reports of Parts VII and VIII on the board ask for no renumbering of a cited id.
- Names other roadmaps may cite:
  - New clause letters are 2.4(e) and 2.6(g). Nothing was renumbered.
  - `Allocation.center`, `Allocation.window`, `Allocation.shape_gap` and `Allocation.payment` now stand at 2.4(e) and 2.6(g).
  - Part X at head c2ecfe8 cites 2.6(a), (c), 3.9(c), (e), 4.10(b), (e) and 4.11(d), all unchanged.
- PressureLawsAndTaggedPacketsPartV 4.8(b) defines modes for a number field. Layers 1–3 here read them over any field K, with O_K the integral closure of ℤ (Conventions "Modes and widths"). No review raised this and nothing was changed for it; the next review of Part V or of this roadmap may want to align the two.

## Beyond the filed text

- The clauses 2.4(e) and 2.6(g): the laws of an allocation for every triple, beside the filed statements for a share, which are their case of a share.
- The needs item PressureLawsAndTaggedPacketsPartV 2.3 on 1.1, 1.2, 1.3 and 3.8 (the filed needs of §§1–3 and §8 do not name Part V §3).
- The sentence of the Conventions on 3.9(e) with Arch K empty, and the letters R, A_R, A and ℛ in Conventions "Letters".
- The added sentence of the 4.10 Check, with Y = 1 and Z = 0 alike on every hue.
- The Part X ids in the Scope line: "its Layer 1 and its 2.7" and "its 3.9 and 3.10" (the filed text names only §§5(f)–(h), 8(b), 10(f) and 11).

## Doubts about the filed text

None.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1 Realised triforms | 1.1 | reworded, as before; needs line adds PressureLawsAndTaggedPacketsPartV 2.3 (a/C02) |
| §2 Allowances and the correction of one patch | 1.2 | reworded, as before; needs line adds PressureLawsAndTaggedPacketsPartV 2.3 (a/C02) |
| §3 The correction theorem | 1.3 | reworded, as before; needs line adds PressureLawsAndTaggedPacketsPartV 2.3 (a/C02) |
| §4 Allocations, precisions and centres | 2.4 | reworded; (a) and (d) carried for a share, as filed (b/F02), with the general form for every triple added as (e) |
| §6 The width potential and the reserve | 2.6 | reworded; (b) and (e) carried for a share, as filed (b/F02), with the general form added as (g); tokError: cited: PressureLawsAndTaggedPacketsPartV 4.8(c) |
| §8 The token lemma | 3.8 | reworded, as before; needs line adds PressureLawsAndTaggedPacketsPartV 2.3 (a/C02) |
| §9 Products of games and finite vocabularies | 3.9 | reworded, as before; the response table is written ℛ (a/N01) |
| §10 Supplies, upshots and the pieces of a lane | 4.10 | reworded, as before; ℛ (a/N01); Check wording (a/C04) |
| §11 The lane transaction | 4.11 | reworded, as before; ℛ (a/N01); the filed citations of Part X carried with their sections: §11, §8(b), §5(f)–(h), §10(f) → its 4.11, 2.8(b), 1.5(f)–(h), 3.10(f), at its design head (a/C03, b/C01) |
| Citations of Parts V–VIII ("Owned elsewhere") | Conventions "The other parts" | same ids; the sentence now says they are the ids planned for the parts' sections (a/F01, b/F01) |

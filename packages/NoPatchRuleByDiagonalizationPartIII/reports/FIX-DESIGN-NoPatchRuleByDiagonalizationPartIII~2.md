# FIX-DESIGN-NoPatchRuleByDiagonalizationPartIII~2

Repair of the review REV-DESIGN-NoPatchRuleByDiagonalizationPartIII (one finding F01; small corrections C01–C05; format notes N01, N02). Files changed: `packages/NoPatchRuleByDiagonalizationPartIII/design/README.md` and `packages/NoPatchRuleByDiagonalizationPartIII/design/plan.json`. `sources.toml` is unchanged; no source was fetched.

## F01 (P2) — applied

Verified. The review's witness is right: two vertices named 0, 1 (M = b = 2), terminals 0 and 1, pairs (0,0)–(0,1), (0,2)–(1,0), (0,3)–(1,2), (1,1)–(1,3). φ has the 7-cycle (0,0) → (0,2) → (1,1) → (1,0) → (0,3) → (1,3) → (1,2) and fixes (0,1). The roots are (0,0), (1,0), (0,1), so the left side is 3 + 2 = 5. The right side counts the marked (0,0), (1,0) and also (0,3), (1,1), whose keys 11 and 13 are below the partners' keys 14 and 15: 4 + 1 = 5. The structure is ordered, yet (0,0) is not a stub, so the map is no panel. I recomputed the whole range with exact rational linear algebra on the flows, deciding the disk property from the definition in NoPatchRuleByDiagonalization §2.1. Over all connected maps on one or two vertices with b ≤ 2 and exactly one terminal 0 (20 + 3,984 cases), the three conditions of 3.2 agree with panelhood every time. The count and the order without the stub clause accept 138 non-panels, all at b = 2.

Change: Summary, *Panels*. Old: "A connected port map … is a panel exactly when one count and a local order condition hold …; this gives a test …". New: "For b ≥ 1, a test with at most (M + b + 2)^126 letters certifies panels …. It reads at radius one a criterion: … a panel exactly when port 0 of every vertex with a terminal is a stub, one count holds …, and these runs satisfy a local order condition."

The same pattern in the rest of the roadmap: 3.2 already has the clause, and 3.3 carries it as the first clause of Verify. I added the witness as a Check of 3.2 (*The stub clause is needed*), with the count of 138 non-panels, and a line in the Layer 3 Examples. No other text states the criterion.

## C01 (small correction) — applied

Verified at NoPatchRuleByDiagonalization §4.3 (open head): "(I2_φ) Given (PC), (OL), (SR) and (CS)". Its Check says that (NS) enters no input directly, only through the route of (PC). Downstream consumers now reads: "(PC) and (CS) of its §4.1 enter its input (I2_φ) (its §4.3), and (NS) enters through the route of (PC) (3.4(b))". The consumer entry in plan.json is changed the same way.

## C02 (small correction) — applied

Verified. NoPatchRuleByDiagonalization Conventions ("Areas") and §2.1 define area(p) = Σ_(i<j) wedge(p_i, p_j). That is twice the signed area: the witness unit square has area 2. For the flows (x, y, −x, −y) at w: wedge(x,y) + 0 − wedge(x,y) + wedge(x,y) + 0 + wedge(x,y) = 2(x₁y₂ − x₂y₁). The Check now writes 2(x₁y₂ − x₂y₁) and names the area of NoPatchRuleByDiagonalization §2.1. No other area value is written in the README.

## C03 (small correction) — applied

No folder for NoPatchRuleByDiagonalizationPartIX or PartX exists on main, in an open roadmap pull request or in the merge order. Both have only filed targets. Part VIII has only a filed target on the board. In Downstream consumers the heading now reads "*The later parts of this roadmap*, planned as roadmaps of their own". *Not in this part* now reads "Not in this part, and planned for later parts that are roadmaps of their own: …". The three consumer entries in plan.json say "planned as a roadmap of its own".

## C04 (small correction) — applied

Conventions, *Port maps*. Old: "A port map G on a finite set V is …". New: "A port map G on a set V is …. V is finite, as in PlanarPricesInPositiveCharacteristic §2.2 and NoPatchRuleByDiagonalization Layer 2, everywhere except in Layer 1 and 2.1, whose statements hold for every set V and name the finiteness they use."

I checked each statement in Layer 1 and 2.1:
- These hold for every V: 1.1; 1.2(i)–(iii); 1.3(a); existence and uniqueness in 1.3(b) and in 1.4 (the depths are below M, so the recursions are well founded); 2.1(a), (b) and (d).
- These name finiteness: 1.2(iv), the bounds in 1.3(b), the bijection in 1.4, and 2.1(c).
- 2.2(b) still says "V finite", which is now redundant but true.

The filed text ("Notions of Parts I and II") also has port maps "on a set V".

## C05 (small correction) — applied

Verified at the open head of EdgeSeparatorsOfMinorSparseGraphs. Its Conventions define e(G), deg(v), deg(A) and e(A, B); e(P) is defined in its §8.1. Changes:
- 4.1 now takes deg(A) and e(A, B) "as in EdgeSeparatorsOfMinorSparseGraphs Conventions" and e(P) "as in EdgeSeparatorsOfMinorSparseGraphs §8.1".
- The Needs line of 4.1 and the Layer 4 Dependencies now cite "EdgeSeparatorsOfMinorSparseGraphs §§1.1 and 8.1". The prerequisites in plan.json add §8.1.
- The contract for EdgeSeparatorsOfMinorSparseGraphs §8.1 names e(P) (4.1).

§8.1 needs only that roadmap's §1.1, so the new edge makes no cycle. 4.2 already needed §8.1.

## N01 (format note) — applied

Applied to 3.2 and 5.1, where I computed exhaustive ranges myself.
- 3.2: the random run is replaced by an exhaustive run: 20 + 3,984 cases with 4 + 406 panels, plus 47,808 two-vertex cases at M = 3 over every injective naming with b ≤ 3, all agreeing.
- 5.1: the random run is replaced by an exhaustive run: all 340 vectors on at most four names with entries ≤ 3, C ∈ {1, 2, 3, 4, 1024}, 1,294,568 (vector, C, fallback, trial) cases, every quantile unique and every heavy name found.

The other random-map Checks (1.2's three-vertex run, 1.4, 2.2, 4.2, 4.3, 5.3, 7.1, 7.3) are kept as written; the review found no failure when it re-ran them.

## N02 (format note) — applied

Settled by the F01 wording, the second option the note offers: the *Panels* bullet of the Summary now leads with the certificate of 3.4, which is in the list of formal statements. The criterion of 3.2 is stated as what the certificate reads at radius one.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Summary *Panels* (criterion with the stub clause) | every connected map on 1 and 2 vertices, M = #V, b ∈ {1, 2}, exactly one terminal 0; two vertices with M = 3, every injective naming, b ≤ 3 | 10 + 664 maps; 20 + 3,984 cases, 4 + 406 panels; criterion ⇔ panel in all; 47,808 more cases, all agree | holds | F01 |
| Same, without the stub clause | the review's witness; all two-vertex cases with b = 2 | witness: left 3 + 2 = 5, right 4 + 1 = 5, ordered, not a panel; 138 non-panels pass (b = 1 and one vertex: 0) | false without the clause | Check added to 3.2 |
| Summary *Panels* (certificate) | 3.4(a) | u = M + b + 2: u^10·u^36·u^80 = u^126 | holds | none |
| 3.2 Check, area | x = (1, 0), y = (0, 1) at w | area of (x, y, −x, −y) = 1 + 0 − 1 + 1 + 0 + 1 = 2 = 2(x₁y₂ − x₂y₁); boundary value area of the single vector u(v, 0) = 0 = 0 | holds | C02 |
| 3.2 one-vertex panels | the 10 involutions on 4 darts, terminal 0, b = 1 | (v, 0) a stub in 4 of them; flows (0, a, −a, 0) etc. have area wedge(a, −a) = 0 = boundary area 0: 4 panels | holds | none |
| Conventions, finite V | infinite V in 1.2(ii), 1.3(b), 1.4 | depths < M bound every recursion: well-founded by M − δ; at most 4 children per vertex | holds for every V | C04 |
| 4.1(b) cross(p) = 2·e(P) with e(P) of ES §8.1 | two parallel edges in singleton blocks | e(P) = 2 non-loop edges between parts; cross = 4 darts | holds | C05 |
| 5.1 Check | 340 vectors, C ∈ {1, 2, 3, 4, 1024}; w = (1, 3), C = 4 | 1,294,568 cases, 0 with ≠ 1 quantile, 0 heavy names missed; trials 0–3 ↦ 0, 1, 1, 1 | holds | N01 |
| Downstream, (I2_φ) | NoPatchRuleByDiagonalization §4.3 at its head | (I2_φ) takes (PC), (OL), (SR), (CS); (NS) only via (PC) (its Check; 3.4(b) here) | holds as reworded | C01 |

## Checks

Dependency check:

```
candidate: NoPatchRuleByDiagonalizationPartIII is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartII (the intake inserts it when its design is accepted)
depcheck: 79 roadmaps, 286 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check:

```
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartIII/README.md:247: NoPatchRuleByDiagonalizationPartII §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartIII/README.md:269: NoPatchRuleByDiagonalizationPartII §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartIII/README.md:269: NoPatchRuleByDiagonalizationPartII §2.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartIII/README.md:300: NoPatchRuleByDiagonalizationPartII §2.4: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); NoPatchRuleByDiagonalization (#7807 at 665c444); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3)
sections: 4 finding(s) against 24c1923d74b6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These are the same four lines the review set aside, unchanged by this round. NoPatchRuleByDiagonalizationPartII is earlier in the merge order, but so far it exists only as an accepted design on the board. Its §2.4 (run structures, labels with unique local checks) and §2.5 (the criterion by labels) are headings of that design and state what 3.1–3.3 use. The check reads only main and the open pull requests. The new citation EdgeSeparatorsOfMinorSparseGraphs §8.1 in 4.1 resolves.

Lean: a design has no `Suggested.lean`, so the `#check` comparison does not apply this round.

## For the maintainer

- No name or id that other roadmaps cite changed. No section was added, removed or renumbered.
- The scripts that computed the new Checks (exact rational arithmetic, run with `python3 -I`) are kept in the job's scratch directory, not in the package.
- Ownership against open pull requests: the edits add no new object; the one new supplier edge (EdgeSeparatorsOfMinorSparseGraphs §8.1 from 4.1) is to an existing supplier section.

## Beyond the filed text

- 3.2 Checks: the exhaustive run on one- and two-vertex maps, which replaces the design's random run, and the Check *The stub clause is needed*.
- 5.1 Checks: the exhaustive run on weight vectors, which replaces the random run.

## Filed text

| Filed | README | Status |
| --- | --- | --- |
| Scope ((PC), the panel certificate, given (NS), §5) | Summary, *Panels* | reworded (F01, N02): leads with the certificate; the criterion is stated with the stub clause of filed §4(b) |
| Notions of Parts I and II (port maps on a set V) | Conventions, *Port maps* | reworded (C04): port maps on a set V, as filed; V finite outside Layer 1 and 2.1 |
| §4(b) criterion | 3.2 | same; its Checks changed (exhaustive run, the stub clause, the area of NoPatchRuleByDiagonalization §2.1) |
| §6 Route (the multigraph, cross(p) = 2·e(P)) | 4.1 | moved, as in the design; e(P) now taken from EdgeSeparatorsOfMinorSparseGraphs §8.1 (C05) |
| §7 Check (computed) | 5.1 Checks | reworded: the quantile part is an exhaustive run (N01); 5.3 Checks unchanged |
| Not in this part (Parts VIII, IX) | Scope and ownership | reworded (C03): planned for later parts that are roadmaps of their own |

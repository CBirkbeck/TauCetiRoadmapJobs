# FIX-DESIGN-NoPatchRuleByDiagonalizationPartVII~4

This round repairs the findings of REV-DESIGN-NoPatchRuleByDiagonalizationPartVII~3, a review of head be706bc. The review lists two findings, F01 and F02, both P2. Its summary also calls them R01 and R02; each is settled once below under its F id. It also lists two small corrections (C01, C02) and one format note (N01). All three are applied, as listed after the findings.

Files changed:

- `packages/NoPatchRuleByDiagonalizationPartVII/design/README.md`
- `packages/NoPatchRuleByDiagonalizationPartVII/design/plan.json`
- `packages/NoPatchRuleByDiagonalizationPartVII/sources.toml`: section 0.4 removed from `cited_for`, and DiskBasic removed from the locator's file list, since no section cites it any more.

## F01 (P2) — applied

Change: sections 0.2–0.4 are now citations of NoPatchRuleByDiagonalizationPartII §§1.3 and 3.3. Layer 0 keeps only what Part II does not state:

- 0.2: realisation of sockets on the renamed map;
- 0.3: realisation on port maps on any set, plus the two facts on partners in glued maps.

0.4 is deleted. 5.1, 12.1 and 12.3 cite Part II directly. The plan's gap entry is dropped.

The finding is right; I verified it at the head of the open pull request that adds NoPatchRuleByDiagonalizationPartII (43e69c7):

- **Renaming.** Part II §1.3 states the renamed map for a bijection e : V → W, with involution d ↦ e(flip(e⁻¹ d)). Flows with boundary the image of a list, total areas, connectedness, Disk, OpenLift and panels all carry over. Our G^e for e : W → V is that map along e⁻¹. I checked the partner of (w, i) on both sides: it is e⁻¹ applied to the partner of (e(w), i).
- **Joins.** Part II §1.3 joins any family of port maps along injective families of stubs. It proves (a) components, (b) connectedness when the pieces are connected and nonempty, with no finiteness of I, and (c) additivity of total areas when I and the pieces are finite. These are the old 0.3(b) and (c).
- **Port maps on any set.** Part II's Conventions define a port map on a set V and its connectedness by chains, with vertex sets "finite unless a statement says otherwise". Its join of an arbitrary family is a port map on the disjoint union, so it covers the infinite carrier of the old 0.3.
- **Windows.** Part II §3.3 defines windows (nonempty, connected, distinct stub ports, the dart at port 0 of a terminal vertex a stub and not a port), substitution and the glued map as the join along the ports. Each matches the old 0.3 and 0.4 word for word in content. Its statement (a) is the old 0.4: same hypotheses (I finite, same b and k_i, W′_i substitutes for W_i), same conclusion, same locator (D/DiskWindow.lean `glue_subs`).
- **No cycle.** Part II cites this roadmap only in its Downstream consumers.

What Part II does not state, and this roadmap uses, stays here with its section id:

- **0.2.** G realises s if and only if G^e realises (w, i) ↦ s(e(w), i). Realisation is a socket notion, from NoPatchRuleByDiagonalization §3.3, and Part II has no sockets. 5.1 uses it. Locator: D/GrammarSocket.lean `Map.Match.rename` (OAI26lib line 259 of that file's extraction) and D/Map.lean `rename_flip` (line 149).
- **0.3.**
  - The reading of the Part II carriers.
  - Realisation on a port map on any set.
  - The fact that the partner of a non-port dart lies in its window and is not a port.
  - The fact that the dart (v, 0) of a terminal vertex stays a stub.

  Part II has the last two only inside its definition of the join and the route of its 3.3. 5.3, 6.1, 10.1 and 10.2 use them. Locator: D/DiskWindow.lean `flip_stub`, `flip_other`, `flip_term` (lines 116–127).

The Checks of the old sections:

- 0.2's "Ports are kept" and all four Checks of 0.3 stay. "Nonempty windows" and "An infinite family" now point to the connectedness criterion of Part II §1.3(b).
- 0.4's "The open lift is needed" moves to 12.3, as "The open lift of a layout is needed", as the reviewer suggests. In the setting of 12.3 it shows why 9.2 asks every descriptor's window to lift openly. I recomputed it: area(a, b, c) + area(c, b, a) = 0 with W, and 2·area((1, 0), (0, 1), (−1, −1)) = 2 ≠ 0 with W′.
- 0.4's "Terminals are kept" is not moved. Part II §3.3 has the same Check, and in this roadmap the 12.1 Check "A descriptor with a terminal" makes the same point.
- The Layer 0 Examples entry for the terminal window moves to Layer 12.

Pattern repaired everywhere:

- Summary: Part II is added to the sentence on suppliers, and the layer guide is updated.
- Conventions, "Maps": the carrier of glued maps of infinite families is now Part II's, read in 0.3.
- 5.1: Needs, route and Dependencies cite Part II §1.3 for panels carried along bijections.
- 5.3: its route cites 0.3 instead of 0.3(a).
- 12.1: "substitutes (0.4)" → "(NoPatchRuleByDiagonalizationPartII §3.3, read in 0.3)", in the statement, Needs and Dependencies.
- 12.3: the route's "a panel by 0.4" → "by NoPatchRuleByDiagonalizationPartII §3.3(a)", plus Needs and Dependencies.
- Scope and ownership: Layer 0's ownership is narrowed. The sentence that 0.2–0.4 are stated here "so that this roadmap rests on NoPatchRuleByDiagonalization alone" is replaced by a Part II entry under "Stated by other roadmaps".
- Supplier contracts:
  - new subsection "From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII" (Conventions, §1.3, §3.3);
  - the base §2.1 item no longer lists 0.2–0.4.
- plan.json:
  - targets 0.2 and 0.3 are rewritten and 0.4 is removed;
  - the prerequisites of 5.1, 12.1 and 12.3 are updated;
  - 12 `gap:windows-and-substitution-in-panels` prerequisites are removed;
  - `gaps` is now empty;
  - a supplier entry for Part II is added, and the summary is updated.

## F02 (P2) — applied

Change: the base is now cited with a sign in all 41 places on the Needs lines and in the Dependencies paragraphs, for example `NoPatchRuleByDiagonalization 3.3` → `NoPatchRuleByDiagonalization §3.3`. That is 70 citations before the F01 edits and 72 after them. Each id keeps its own roadmap name and sign, so no id stands after a bare opener.

The reviewer's evidence holds. Before the change, the section check named only PlanarPricesInPositiveCharacteristic among the roadmaps it read. After it, the check reads NoPatchRuleByDiagonalization at the head of its open pull request (665c444) and finds 0 problems. I also ran a negative test on a scratch copy, writing `NoPatchRuleByDiagonalization §3.99; NoPatchRuleByDiagonalizationPartII §1.99` on the Needs line of 0.2. It gave

```text
UNRESOLVED: …/README.md:67: NoPatchRuleByDiagonalization §3.99: not in the README
UNRESOLVED: …/README.md:67: NoPatchRuleByDiagonalizationPartII §1.99: not in the README
```

so the signed citations are now checked. The bare form was the board's form for a supplier that was only a board package, and that is no longer the case. Prose citations already carried the sign.

## Small corrections and format note (applied)

- **C01.** True. With cap K ≥ 2, {r, r} is a descriptor: two vertices, both carrying the terminal 0, the ports 1 paired, all other darts stubs, and no port. Its darts are inside-matched ((1, 1) against (1, 1), every other dart a self-reverse stub) and no socket is outer. The window lifts openly along the empty list, and 2 ≤ K. An alternative for it must be that window itself, which has terminals, with bits giving obs = {(0, 1), (0, 1)}. Its single tag t has old({t}) = {r, r} and new({t}) = {(t, v₁), (t, v₂)}, which has two roots. In the Check of 12.3 I added "and no alternative to any other descriptor", with one sentence explaining why the proviso matters for K ≥ 2. The Checks of 13.1 and 13.2 refer to that Check and stay true. In plan.json, the 12.3 test `one_part_catalog` is updated to match.
- **C02.** True: Part II has "The routing theorem and the class (OL)" as §3.2 and "The class (SR)" as §4.3, each saying it is a complete route to PlanarPricesInPositiveCharacteristic §2.2(a) or (b). The Conventions item "Classes" now ends with "their complete routes are written in NoPatchRuleByDiagonalizationPartII §§3.2 and 4.3". This is prose, not a Needs item. Scope and ownership names them in the Part II entry.
- **N01.** Applied in the statement of 7.4. The induced map now points to the opening of NoPatchRuleByDiagonalization Layer 2, with its definition in a parenthesis (partners inside the block kept, leaving darts made stubs). The parenthesis says that the connected partitions of PlanarPricesInPositiveCharacteristic §2.2 are read on the same map. That roadmap defines it only inside "a partition of V is connected when each part, with the darts leaving it made stubs, is a connected map", as N01 says. The Needs line of 7.4 is unchanged: the opening of a layer is not a section, and citing a whole layer for one sentence would add edges to §§2.1–2.3. plan.json 7.4 is updated to match.

## Checks

Dependency check (after all edits):

```text
candidate: NoPatchRuleByDiagonalizationPartVII is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalization (the intake inserts it when its design is accepted)
note: supplier NoPatchRuleByDiagonalizationPartII of NoPatchRuleByDiagonalizationPartVII is not in the merge order; it must be inserted before NoPatchRuleByDiagonalizationPartVII
depcheck: 80 roadmaps, 294 edges, 0 problem(s)
```

The output has no UPWARD and no CYCLE line. Before the edits the count was 293 edges; the one new edge is the one to Part II.

Section check (after all edits):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against f2396db6af42 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name is found nowhere. The brief lists no gate failure. This is a design and has no `Suggested.lean`, so nothing was elaborated and no `#check` comparison applies.

Ownership: this round adds no construction; it removes three. The removed objects are owned by NoPatchRuleByDiagonalizationPartII, an open pull request that adds its folder, and are cited there. No other roadmap or board package cites NoPatchRuleByDiagonalizationPartVII §§0.2–0.4: `roadmaps grep 'NoPatchRuleByDiagonalizationPartVII §'` matched nothing, and neither did a grep of the board's packages.

Supplier citations of the changed sections, resolved at the heads named above:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, realisation of records on a finite set |
| 0.2 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | renamed map; flows, total areas, connectedness, Disk, OpenLift and panels carried over |
| 0.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | realisation on finite sets, read dart by dart on any set |
| 0.3 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | joins of any family; (b) connectedness for connected nonempty pieces; (c) additivity for finite I and pieces |
| 0.3 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | windows, substitution, glued map as the join along the ports with inherited terminals |
| 5.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(ii) uniqueness of the realising map |
| 5.1 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | panels, with terminals transported, carried along bijections |
| 7.4 | NoPatchRuleByDiagonalization §3.2 | yes | yes | local rules, partition functions with legs and closed (unchanged citation, sign added) |
| 7.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | parts with leaving darts made stubs (unchanged) |
| 12.1 | NoPatchRuleByDiagonalization §3.2 | yes | yes | local rules with weights, partition functions with legs |
| 12.1 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | the relation "substitutes" |
| 12.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i), the assembly condition |
| 12.3 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | (a): for finite I, substitution keeps a glued panel a panel |
| all other Needs lines (sign added only) | NoPatchRuleByDiagonalization §§2.1, 2.3, 3.2, 3.3, 3.4, 4.1 | yes | yes | ids and content as resolved by the review at 665c444; the section check accepts each |

## Adversarial pass on the changed statements

The objects used: r is the one-record kit of 1.1 (b = 1, sockets (0, 0), (1, 1), (2, 2), (3, 3)). The terminal window T, the window W with ports (v, 2), (v, 1), (v, 0), and the window W′ with ports (v′, 0), (v′, 1), (v′, 2) are those of the Check moved to 12.3.

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| 0.2 realisation under renaming | G on {u, v}, (u, 1)↔(v, 3), s(u, 1) = (a, b), s(v, 3) = (b, a), stubs (c, c); e(1) = v, e(2) = u | G^e pairs (2, 1)↔(1, 3); s′(2, 1) = (a, b), s′(1, 3) = (b, a): realised on both sides. With s(v, 3) = (a, b), a ≠ b: G fails (needs (b, a)), and G^e fails at (1, 3) | iff holds both ways |
| 0.2, degenerate | V = W = ∅ | no dart: both sides realise | true |
| 0.2, direction | renaming along e⁻¹ | the result is on {u, v}, not {1, 2}, so s ∘ (e⁻¹ × id) is not even defined | the Check "Ports are kept" separates the two |
| 0.2 vs Part II §1.3 | partner of (w, i) | ours: (e⁻¹(v′), i′) for (v′, i′) = flip(e(w), i); Part II along e⁻¹: e⁻¹(flip(e(w, i))) | equal |
| 0.3 partner facts | two-vertex window, (v₁, 1)↔(v₂, 1), port (v₁, 2), terminal 0 at v₁; ψ fixing the port | (v₁, 1) → (v₂, 1), in W, not a port; (v₁, 3) fixed, not a port; (v₁, 0) a stub before and after gluing | true |
| 0.3 partner facts, wrong variant | a "window" whose port is not a stub, say (v₁, 1) | then (v₂, 1), not a port, has the port (v₁, 1) as partner | excluded by "ports are stubs" in Part II §3.3; the route uses it |
| 0.3 reading, infinite I | I = ℕ, one-vertex windows, no ports | an infinite union, all darts fixed; no chain of indices joins 0 and 1; not connected | agrees with Part II §1.3(b), which has no finiteness of I |
| 0.3 reading, finiteness | I finite / infinite; empty windows excluded | union finite exactly when I is (each window has ≥ 1 vertex) | true |
| 5.1 route citations | f = g ∘ e⁻¹ with ⟦f⟧ = ⟦g⟧ on one-record sets | panel transported with terminal ∘ f ∘ e = terminal ∘ g (Part II: terminals transported by e⁻¹ : V → W) | route unchanged in substance |
| 12.1, "substitutes" | descriptor {r} (terminal 0) | only W′ = W_{r}, as before; Part II's definition is the same as the old 0.4 | 12.1 Check unchanged and true |
| 12.3 route, Part II §3.3(a) | p = ⟦f⟧, f : I → tags, I finite; new windows of size k_d and b terminals | hypotheses of §3.3(a): I finite ✓, same b and k_i ✓, substitution ✓, old disc a panel (11.2(b)) ✓ | route valid |
| 12.3 Check (C01) | K = 1; K ≥ 2 with no alternative to {r, r}; K ≥ 2 with one alternative t for {r, r} | K = 1: records ((d, j), v), new(p) is a configuration iff #p = 1. K ≥ 2 with the proviso: the same. With t: old({t}) = {r, r} (2 roots), new({t}) has 2 roots, not a configuration, though {t} is a single tag | proviso added |
| 12.3 Check, open lift (moved) | T glued with W; T glued with W′; a = (1, 0), b = (0, 1), c = (−1, −1) | with W: area(0, a, b, c) + area(−c, −b, −a, 0) = wedge(a, b) − wedge(a, b) = 0 = area((0)); W along its ports: total = −area(l), and area(l) = 1 ≠ 0 for l = (a, b, c), so no open lift; with W′: 2·area(a, b, c) = 2 ≠ 0 | Check true; W fails 9.2's open-lift condition, as the Check says |
| 7.4 pointer (N01) | block B = {v} of two vertices joined at the ports 0 | base opening: (v, 0) becomes a stub of the induced map on B; PP §2.2's part "with the darts leaving it made stubs": the same map | same map; statement unchanged |
| C02 clause | Part II §3.2(b), §4.3 | §3.2: "(a) with 3.1 is a complete route" to PP §2.2(a); §4.3: "a complete route" to PP §2.2(b) | true |

## Filed text

| Filed section | Where in the roadmap | Result |
|---|---|---|
| Notions of earlier parts: Part II §4(a)–(c) (windows, substitution, glued map, substitution keeps panels), §1(c) (joins), §1(b) (panels carried along bijections) | 0.2, 0.3 reading; 5.1, 12.1, 12.3 | cited: NoPatchRuleByDiagonalizationPartII §§1.3 and 3.3. Filed §1(b)–(c) and §4(a)–(c) are followed to that roadmap's present numbering at the head of its open pull request: renaming and joins in §1.3, windows and substitution in §3.3(a). Part II's statements are the filed ones, with I any set for joins, and its §3.3(a) has the old 0.4's hypotheses. The design's earlier statement of these here is withdrawn (F01). |
| Scope: (OL) "proved in Part II §3", (SR) "proved in Part II §5" | Conventions, "Classes"; Scope and ownership | cited: NoPatchRuleByDiagonalizationPartII §§3.2 and 4.3, the filed §3 and §5 followed to their present numbers (C02) |
| §5 (Needs: Part II §§1(b)–(c), 4(a)–(b)) | 5.1, 5.3 | reworded citations only: 5.1 cites Part II §1.3, and 5.3 cites 0.3, which cites Part II §§1.3 and 3.3; statements unchanged |
| §12 (Needs: Part II §4(a)–(c)) | 12.1, 12.3 | reworded citations only: Part II §3.3 replaces 0.4; statements unchanged |

## Beyond the filed text

Nothing is added. This round removes the design's own statements of renaming, joins, windows, glued maps and the substitution theorem in favour of the filed citations. The new parts are a one-sentence proviso in the 12.3 Check (C01) and a moved Check, both computed above.

## Doubts about the filed text

None.

## Note for the maintainer

- NoPatchRuleByDiagonalizationPartII is now a supplier of this roadmap. It is an open roadmap pull request, a draft, that adds its folder. It is not in the merge order: the dependency check notes it must be inserted before NoPatchRuleByDiagonalizationPartVII. The citations read its head 43e69c7 (§§1.3 and 3.3, with §§3.2 and 4.3 in prose). If that pull request renumbers these sections before it merges, the citations here must follow.
- Section 0.4 is deleted, and 0.2 and 0.3 keep their ids with narrowed statements. No other roadmap or board package cites §§0.2–0.4.
- In plan.json, `gaps` is now empty. The planned statement `windows-and-substitution-in-panels` is supplied by Part II and needs no addition record.

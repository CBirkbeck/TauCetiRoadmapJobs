# FIX-DESIGN-NoPatchRuleByDiagonalizationPartVII~2

This round repairs the findings of REV-DESIGN-NoPatchRuleByDiagonalizationPartVII, a review of head 8cafdb6. Files changed:

- `packages/NoPatchRuleByDiagonalizationPartVII/design/README.md`
- `packages/NoPatchRuleByDiagonalizationPartVII/design/plan.json`

`sources.toml` is unchanged. The plan validator of the design lane returns `[]`. The design summary now reads "14 layers, 43 targets, 52 tests, 1 gap (1 for suppliers)". The one new test is the 0.3 Check on an infinite family.

## F01 (P2) — applied

The reviewer is right. Take the record with the sockets (0, 1), (2, 3), (4, 5), (6, 7) and P true.

- No socket is the reverse of another or of itself. So 0 of the 16 ordered pairs of slots match.
- Putting (0, 1) at all four ports gives 0 matching pairs as well. That assignment uses two keys.
- So the statement 3.2(c) does not need eight codes. "The bound 8·#P is attained" was false as a claim about matching patterns.

Change to the Check of 3.2: "*The bound 8·#P is attained* … needs eight codes" → "*The code on eight keys*". It now says that the route's code is injective on the eight keys and uses 0, …, 7, all below 8 = 8·#P. No smaller bound holds for an injective code. The bound belongs to the injective construction, not to the matching pattern: (0, 1) at all four ports keeps the pattern with two keys.

The suggested wording is applied, and one fact is added: the Check now also states the reviewer's two-key witness. Without it, the Check would only restate what injectivity means.

Same pattern, also repaired:

- the Layer 3 `### Examples` line: "the tight bound 8·#P" → "the injective code on eight keys, against two keys for the same matching pattern";
- the test `tight_8P` of target 3.2 in `plan.json`, renamed `injective_code_8P` with the same content.

No other occurrence exists: a search for "tight", "attained", "sharp" and "eight" finds none. The statements 3.2(a)–(c) are unchanged.

## F02 (P2) — applied

The reviewer is right. NoPatchRuleByDiagonalization takes vertex sets of maps finite:

- its Conventions, "Notation": "Vertex sets of maps are finite";
- the opening of its Layer 2: "an involution of the darts V × {0, 1, 2, 3} of a finite set V".

But 0.3, 5.3(i) and 10.2(a)–(b) allowed any index set I. For I = ℕ the disjoint union of one-vertex windows is infinite, so the glued map was outside the supplier's carrier.

The library bears out the reviewer's generality:

- in OAI26lib, `Map` of D/Map.lean has no finiteness field (OAI26lib D/Map.lean, extraction line 35);
- connectedness is `Map.Preconn`, reachability by `Relation.ReflTransGen`, so by finite chains (lines 77–81);
- `glue` and `glue_preconn_iff` of D/DiskWindow.lean (lines 103–131) take any index type I.

The filed text also states §5(c)(i) and §10(b) for any I, with finiteness only in §5(c)(ii) and the last sentence of §10(b). So restricting I to finite sets would have weakened filed statements. The repair is the general carrier, as the reviewer asks.

What changed:

- **0.3, definition.** A new first item defines a *port map on a set S*, finite or not. It is an involution of S × {0, 1, 2, 3}. It is connected when any two elements are joined by a finite chain of partner steps. It realises sockets dart by dart. On a finite S these are exactly the supplier's port maps, with the same connectedness and realisation.
- **0.3, glued map.** It is defined for "I any set", and the text adds: "the disjoint union is finite exactly when I is".
- **0.3(a).** It now says that the glued map is a port map on the disjoint union, and one of NoPatchRuleByDiagonalization Layer 2 when I is finite.
- **0.3(b).** It reads "finite chain".
- **0.3(c).** Unchanged: I finite.
- **0.3, route.** The route says the glued involution acts on a set that is finite when I is, and that finite chains go both ways.
- **0.3, Locator.** It adds D/Map.lean (`Map`, `Map.Reach`, `Map.Preconn`).
- **0.3, new Check "An infinite family".** It is the reviewer's witness: I = ℕ, one-vertex windows, ψ empty. The glued map is a port map on an infinite set but not one of the supplier's maps. Both sides of (b) are false.

Same pattern, also repaired:

- **5.3(i).** "For I any set, the glued map along ψ, a port map on the disjoint union (0.3), realises …". 5.3(ii) keeps "I finite".
- **10.2.** The opening reads "I any set", and (b) reads "the glued map, a port map on the disjoint union (0.3)". 10.2(c) keeps "I finite". 10.2 uses the glued map of 0.3, so 0.3 is added to its `*Needs:*` line, its `### Dependencies` sentence and its `plan.json` prerequisites.
- **Conventions, "Maps".** Port maps are on finite vertex sets. The only exceptions are the glued maps of infinite families (0.3(a)–(b), 5.3(i), 10.2(a)–(b)), which are port maps on infinite sets as 0.3 defines them.
- **Scope and ownership.** The Layer 0 item now lists "port maps on any set" and "glued maps of any family of windows".
- **plan.json.** Target 0.3 has a new statement, hypotheses, locator and the test `infinite_family`. The statements of 5.3 and 10.2 follow the README. The `needs` text of the gap record `windows-and-substitution-in-panels` now says that families are indexed by any set.

Every other glued family in the roadmap is already finite: 0.4, 6.2, 7.1–7.3, 11.1–11.4, 12.3 and 13.1–13.2. The keys of the zipper in 6.1 are the darts of a disjoint union, a plain set, and no map is formed on it. Neither needs a change.

Ownership. A search of main and the open heads finds port maps only in two places:

- EdgeSeparatorsOfMinorSparseGraphs, where port maps are a comparison;
- PlanarPricesInPositiveCharacteristic §2.2, where they are finite.

Neither has port maps on arbitrary sets. The submitted design of NoPatchRuleByDiagonalizationPartII (board, not in the merge order) uses port maps on any set: "Vertex sets are finite unless a statement says otherwise". So the carrier added to 0.3 is the generality that the 0.2–0.4 scope sentence already promises. It sits with the windows that this roadmap states under the gap record `windows-and-substitution-in-panels`.

## Small corrections

C01 is applied: "onto" → "to" for the forgetful projection of a full kit, in three places:

- 4.1(a);
- the item of Scope and ownership;
- the opening sentence of Layer 4 ("projects the full kit of a deck to its structural records"), the same wording;
- in `plan.json`, the statement of target 4.1.

The definition of a projection (2.1) has no surjectivity, and its API already says that a projection need not be onto. The remaining uses of "onto" are claims of bijections or surjections, which are true: (M6), 2.3 and its route, the Check of 2.4, 13.1, and the Layer 13 scope item.

The review has no format notes.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.3 port map on a set, agreement with the supplier for finite S | S = ∅; S one vertex with four stubs; S = ℕ, all stubs | ∅: connected in both readings, vacuously (the supplier's "empty map is connected"); one vertex: connected in both; ℕ: vertices 0 and 1 have no partner step between them, so no finite chain, not connected | finite cases agree; the infinite case is new | definition added |
| 0.3(a) | I = ∅; I = {1}, a window without ports; I = ℕ, one-vertex windows | ∅: the empty map, a finite port map; {1}: the window itself; ℕ: a port map on a countably infinite set, not one of the supplier's | holds; "of NoPatchRuleByDiagonalization Layer 2 when I is finite" is exact, since the union is finite iff I is (windows nonempty and finite) | statement made explicit |
| 0.3(b) | I = ∅; I = ℕ, no ports; I = ℤ, one-vertex windows with ports s₀ = (v, 1), s₁ = (v, 3), ψ pairing (i, 1) with (i + 1, 0); I = {1, 2}, no ports | ∅: both sides true; ℕ: both false (0 and 1 unjoined); ℤ: from i to j < i there is a chain of i − j steps, so both sides true for an infinite connected glued map; {1, 2}: both false | holds with finite chains | "finite chain" |
| 0.3(c) | I = ℕ | the sum of total areas over infinitely many windows is not a finite sum | "I finite" needed and kept | none |
| 5.3(i), any I | I = ℕ, one-vertex windows with no port; s = (a, a) at every dart; s with (a, b), a ≠ b, at the dart (0, v, 0) | first: every dart is a stub with a self-reverse socket, so the glued map realises s, and s is inside-matched on every window, both true; second: both false | holds dart by dart with no finiteness | wording names the carrier |
| 10.2(b), any I | I = ℕ, every d_i the descriptor {r} of 9.2 (no port) | the glued map fixes every dart; ℓ_i(v) = r carries (0, 0), (1, 1), (2, 2), (3, 3), all self-reverse, so it is realised | holds | wording names the carrier; Needs gains 0.3 |
| 10.2(c) | I = ℕ, the same family | Σ_i d_i would have r with infinite multiplicity, not a finite multiset | "I finite" needed and kept | none |
| 3.2(b)–(c), the new Check | sockets (0, 1), (2, 3), (4, 5), (6, 7), P true; D = D_P has 4 slots | 8 occurring keys numbered injectively below 2·#D_P = 8, so the codes are exactly 0–7 and the largest is 7 < 8 = 8·#P; overall bound 2·#D + 2·#D_P = 16 = 16·#X; no other occurring key; (0, 1) at all four slots: 0 of 16 ordered pairs match, before and after, using 2 keys | the route's bound is attained for injective codes; the statement's bound is not forced by the pattern | Check rewritten |
| 3.2(c), a smaller bound for injective codes | the same record | an injective code on 8 keys into ℕ has largest value ≥ 7, so no bound below 8 holds | the Check's "no smaller bound holds for an injective code" is true | none |
| 4.1(a) "to" | a deck whose one record has a rule with two states; one whose rule has no state | two states: both full records go to r, so the map is onto; no state: L⁺ has no record and L one, so the map is not onto | "onto" would be false in general; "to" is true in both | C01 |

Every Check that uses the changed objects was rerun:

- The 0.3 Checks "One window without ports" (I = {1}) and "A fixed port" do not depend on the size of I.
- The 0.3 Check "Nonempty windows" uses a family of two windows, where finite and general chains agree.
- The 0.4 Check uses a finite family.
- The 5.3 Check uses one window.
- The other two Checks of 3.2 ("Random systems" and "Injectivity on keys is needed") do not mention sharpness.

## Citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.3 | NoPatchRuleByDiagonalization 2.1 | yes (board package design, `### 2.1 Flows and the area identity`) | yes | flows and total areas used in (c); the opening of its Layer 2, the port maps on finite sets and their connectedness, is named in the 0.3 text and the Conventions |
| 10.2 | NoPatchRuleByDiagonalization 3.3 | yes (`### 3.3 Sockets and decks`) | yes | realisation and balance, §3.3(a)(i), used in (c) |

## Checks

Dependency check (`gate --candidate … --only NoPatchRuleByDiagonalizationPartVII`), exit 0:

```text
candidate: NoPatchRuleByDiagonalizationPartVII is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalization (the intake inserts it when its design is accepted)
depcheck: 73 roadmaps, 262 edges, 0 problem(s)
```

Section check (`gate --sections … --name NoPatchRuleByDiagonalizationPartVII`), exit 0:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against c3f98155b812 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Neither check reports an UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. There are no gate failures to repair. This design stage has no `Suggested.lean`, so there was no elaboration or `#check` pass.

## For the maintainer

- **Numbering.** No section id, layer id or headline changed. No other roadmap cites a name of this design that changed. In `plan.json` the test `tight_8P` became `injective_code_8P`.
- **Duplication with Part II.** The design report already records this. NoPatchRuleByDiagonalizationPartII's submitted design also states port maps on any set, joins of any family and windows. If Part II is ordered first, 0.2–0.4 here, now including the carrier on any set, become citations of Part II 1.3 and 3.3.
- **The question for the author on `Suggested.lean`.** The review asks which headlines are statable with a few simple definitions. This is a question, not a finding, and nothing changed for it. The package stage decides it by elaboration. The "Formal statements" paragraph of the Conventions stays as the design wrote it.

## Filed text

| Filed section | Roadmap location | Disposition |
| --- | --- | --- |
| §3 | 3.2 | same: the statement of filed §3(b) is unchanged; only a Check the design added changed (F01) |
| §4 | 4.1(a) | reworded: the filed "a projection of the unweighted kit of L⁺ onto that of L" reads "to that of L". The projection of filed §2(a) has no surjectivity, so this is the filed statement in words that do not suggest it (C01) |
| §5 | 5.3(i); window inputs 0.3 | reworded: (i) stays for any I, as filed, and the glued map is now a port map on a set (0.3), the carrier the filed statement needs for infinite I (F02); (ii) unchanged |
| §10 | 10.2 | reworded: (b) stays for any I, as filed, with the glued map on the carrier of 0.3 (F02); the finite-I clause unchanged |

## Beyond the filed text

- 0.3: the definition of a port map on any set and its agreement with NoPatchRuleByDiagonalization's port maps on finite sets. The filed text takes windows and glued maps from Part II §4(a)–(b), which takes vertex sets finite unless a statement says otherwise.
- 0.3: the Check "An infinite family".
- 3.2: the rewritten Check, "The code on eight keys", which includes the two-key witness.

## Doubts about the filed text

None.

# FIX-DESIGN-LocalCertificationOfGraphProperties~4: repair of the design review

Files changed:
- `packages/LocalCertificationOfGraphProperties/design/README.md`
- `packages/LocalCertificationOfGraphProperties/design/plan.json`

`sources.toml` is unchanged: no locator was added or changed.

The review has one finding (F01) and two small corrections (C01, C02). All three are right and all are applied. Nothing is disputed and nothing is marked not actionable.

## F01 (P2) — applied

The instance holds. Take k = 0 and V = {v} with v marked. The dart set V × [0] is empty, so the map is a port map, and it is connected. A label of (c) is (d, q, σ, ν) with q ∈ [0] = ∅, so v has no label and no labelling is accepted. Yet 2.6(c) said that an accepted labelling exists exactly when the instance is connected.

Old (2.6(c)): "On finite port maps with k ports, … take the same tests without the entry a".
New: "On finite port maps with k ≥ 1 ports, … take the tests of (b) without the entry a".

Further edits:
- **Route of 2.6(c).** It now says how completeness works on a connected instance: use a spanning tree rooted at the mark, and on a port map give the root the pointer 0, which is a port because k ≥ 1. This mirrors the route of 4.3.
- **New Check in 2.6.** It records the k = 0 instance as a negative control, and the k = 1 label (0, 0, 1, 0), which is accepted.
- **plan.json, 2.6.** The statement reads "on port maps with k ≥ 1 ports (pointer in [k])". The hypothesis "k ≥ 1 for port maps in (c)" and the test "no ports" are added.

"The tests of (b)" replaces "the same tests" because of the adversarial pass on the changed sentence. Read with the test of (a) for an arbitrary S (S = ∅, say), the existence clause fails on every connected instance. The clauses "σ is the subtree size" and "ν is a bijection" already refer to (b), where w ≡ 1 and S = ℕ.

Pattern:
- **2.2(d)** said "On port maps the pointer is a port in [k]". It now says "On port maps with k ≥ 1 ports …", matching 4.3, to which it points.
- 4.3–4.6 and 4.8 already say k ≥ 1, and 1.7 says k ≥ 2.
- 1.2–1.4 and 4.7 put no pointer in [k] and hold at k = 0: there are L·(L·0)⁰ = L environments.
- No other label set contains [k] for a k that may be 0: the rows of 4.5 and the labels of 4.8 have k ≥ 1.

## C01 — applied

Old (1.6(b)): "… and runs A on the star read from the labels".
New: "… rejects when the star read from the labels is the star of no instance of F under any labelling, and otherwise takes A's decision at any vertex of an instance of F, under a labelling, where the star is isomorphic to it".

The route adds two points:
- The decision is well defined because A agrees on isomorphic stars.
- The decision depends only on the proof-labelling star. In an accepted labelling, the star read from the labels is the true star, which is a star of an instance of F.

The Check of 1.6 adds the reviewer's instance:
- On K₂, let the label of the vertex 8 claim the identifier 3.
- The star read at the vertex 3 then has two vertices with identifier 3, which no instance has, so the vertex 3 rejects.

The plan's statement of 1.6 carries the same clause.

## C02 — applied

Old (2.6(a)): "… the labels lie in [N] × [n] × [max(Δ, 1)] × [nB + 1]".
New: "… the labels of the labelling built from a spanning tree, with q = 0 at the root, lie in …".

The plan's statement of 2.6 matches.

Pattern: every other count already names the labelling it bounds:
- 2.1(c) and 2.2(c): "the labels of (a)";
- 3.1: "the honest descriptions";
- 3.2: "for the honest labels";
- 4.3(c) and 4.5(a)–(b): the unique passing labelling. Its root pointer is fixed to 0 by (P2).
- 4.8: every passing labelling. Each block carries the unique labelling of 4.5(a) by (U) of 4.6.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.6(c) as it stood | k = 0, V = {v} marked | darts V × [0] = ∅; map connected; labels (d, q, σ, ν) need q ∈ ∅, so 0 labellings | fails | F01: k ≥ 1 |
| 2.6(c) amended | k = 1, one marked vertex | its dart is a stub, so it has no child; σ = w = 1, ν = 0, d = 0, q = 0 ∈ [1]: (0, 0, 1, 0) accepted | holds | Check added |
| 2.6(c) amended | k = 1, u marked, flip(u, 0) = (w, 0) | w: d = 1, q = 0, peer u with d = 0 ✓; at u, port 0 has peer w, back port 0 = q(w) and d(w) = 1, so w is a child; σ = (2, 1), ν = (0, 0 + 1 + 0) = (0, 1) | holds | none |
| 2.6(c) amended | k = 1, u marked, w unmarked, both darts stubs | the map is disconnected; w needs d(w) ≥ 1, but the peer at q(w) = 0 is w with d(w) − 1 ≠ d(w), so 0 labellings | holds | none |
| 2.6(c) amended | k = 2, parallel darts u ⇉ w, u marked | w points through one port j; at u only the port i with flip(u, i) = (w, j) has back port q(w); σ = (2, 1), ν = (0, 1) | holds | none |
| 2.6(c) amended | anonymous graph with port numbers, one vertex | q is unconstrained at d = 0 (condition 3 needs d ≥ 1); (0, 0, 1, 0) accepted | holds | none |
| 2.6(c) read with the test of (a) | connected instance, S = ∅ | σ(root) ∈ ∅ is impossible, so 0 labellings on a connected instance | the existence clause fails | names the test of (b) |
| 2.2(d) | k = 0 against 4.3 | 4.3 assumes k ≥ 1 and its route uses π = 0 at R | consistent once amended | k ≥ 1 |
| 2.6(a) count (C02) | path u – r – v, ids 1, 2, 3, N = 4, Δ = 2, B = 1, w ≡ 1; one vertex, id 0, Δ = 0, B = 1 | path: a = 2 < 4, d ≤ 1 < 3, q ≤ 0 < 2, σ = (1, 3, 1) ≤ 3 = nB; one vertex: (0, 0, 0, 1) ∈ [1] × [1] × [1] × [2]; the accepted (0, 0, 17, 1) is outside, and is no longer claimed | holds | C02 |
| 1.6(b) (C01) | K₂, ids 3, 8, A = "my label equals the larger identifier of my star" | ((8, 8, x), (8, 8, x)): rejected at 3 (8 ≠ 3); ((8, 3, x), (8, 8, x)): read stars are the true ones, max = 8 at both, accepted; ((8, 3, x), (8, 3, x)): rejected at 8 (3 ≠ 8) and at 3 (two identifiers 3, no instance) | holds, and the decision is defined | C01 |
| 1.6(b) soundness | I ∈ F ∖ P, λ accepted | entries equal id and x everywhere ⇒ the read star is the true star of I ⇒ A accepts λ₁ on I ⇒ I ∈ P, a contradiction | holds | none |
| 1.6(b) proof-labelling form | two isomorphic proof-labelling stars | the read star is built from id(v), x(v), λ(v) and the (y, ports, λ(u)) records, so isomorphic inputs give isomorphic read stars; "star of no instance" is invariant under isomorphism | holds | none |

## Checks

Dependency check (`gate --candidate`):

```
candidate: LocalCertificationOfGraphProperties is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartII (the intake inserts it when its design is accepted)
depcheck: 86 roadmaps, 340 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections`):

```
sections: 0 finding(s) against ee062190c0e1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other runs:
- `roadmaps resolve` on the README found no cross-roadmap citation and no Lean name that is found nowhere. The tool notes that Lean names outside TauCetiRoadmap were not checked on this host.
- `plan.json` parses as JSON.
- No elaboration was run. The design has no `Suggested.lean`, and no Lean name was added or removed.
- No gate failures were listed for this round.

## For the maintainer

- No section id, heading or Lean name changed, so no other roadmap's citation is affected.
- There is no supplier addition and no new supplier. Ownership against open pull requests was not re-examined, because no construction was added.
- The review's section for the human reviewers raises two questions: the licence of OAI26lib, and how close the planned names are to the library's. Neither changes anything here.
- No suspicious text was found in the review.

## Beyond the filed text

- 2.6: a Check on k = 0 and k = 1 for (c), and a sentence in the route of (c) on completeness with the root pointer 0.
- 1.6: a sentence in the Check showing the rejection of a star of no instance.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §7(c) | 2.6(c) | corrected: F01. Filed: "On finite port maps or finite anonymous graphs with port numbers … the same tests with the entry a removed …". New: "On finite port maps with k ≥ 1 ports, or on finite anonymous graphs with port numbers, … take the tests of (b) without the entry a …". At k = 0, with the pointer in [k] (filed §5(c)), the one-vertex map has no labelling. The tests are those of (b), which the filed conclusion (distinct names ν ∈ [n]) already uses. |
| §5(c) (pointer on port maps) | 2.2(d) | corrected: F01 (same pattern). Filed: "on a port map with k ports it is a port in [k]". New: "On port maps with k ≥ 1 ports the pointer is a port in [k]", as in 4.3 (filed §11). |
| §7(a) | 2.6(a) | reworded (C02). The bound "[N] × [n] × [max(Δ, 1)] × [nB + 1]" is now stated for the labelling built from a spanning tree, with q = 0 at the root. The root's pointer of an arbitrary accepted labelling is unconstrained. |
| §2(b) | 1.6(b) | reworded (C01). "Runs the star verifier on the star read from the labels" now also rejects a read star that is the star of no instance of F, so the verifier is a defined object. The statement it certifies is unchanged. |

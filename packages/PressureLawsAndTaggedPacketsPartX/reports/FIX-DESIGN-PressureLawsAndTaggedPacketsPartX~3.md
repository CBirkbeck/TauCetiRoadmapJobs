# FIX-DESIGN-PressureLawsAndTaggedPacketsPartX~3

Repair of round 2 of the design review (REV-DESIGN-PressureLawsAndTaggedPacketsPartX~2): one finding (F01, which the review's summary also calls R01) and two small corrections (C01, C02). All three are applied. Files changed: `packages/PressureLawsAndTaggedPacketsPartX/design/README.md`, `packages/PressureLawsAndTaggedPacketsPartX/design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

1.4(b), last law: "y ∈ port_0 lying on hue(𝔇) gives y ∈ port_n for every n" → "y ∈ port_0 with y ∈ hue(𝔇) gives y ∈ port_n for every n". I added a non-example Check under 1.4: y = 1 lies on hue(𝔇) but is not in it. The plan's 1.4 statement and tests follow the change.

Verification (the finding is right):
- *"Lies on" is not membership in this design.* PressureLawsAndTaggedPacketsPartVI 1.3(d), at the head of its design submission, says that s_p(1) = 0 at every point and that 0 and 1 lie on every port, with the Check "1 lies on the port {0} … although 1 ∉ {0}". So 1 = emb(1), which is in port_0 because L_0 = 𝔹, lies on hue(𝔇). The "lying on" law would then put emb(1) in every port_n, and so 1 in every L_n by the first law of (b).
- *1 ∉ L_1 for the layer structure of PressureLawsAndTaggedPacketsPartIII 4.10 at K = ℚ, p = 2.* There L_1 is the preimage of 2·Q, and for A ≠ 0, 2 is not a unit of Q. Part III's own Check on ℚ(i) says so: "the head of 1 − 2y is 1, of depth 0". So the "lying on" form is false.
- *The library has membership.* OAI26lib Sharp/Test/Decoder.lean: `quiet_port` (extraction line 132) has hypotheses `d.port 0 x` and `d.hue.ink x`, which is membership in the port. `ink_iff` (line 50) is the "on" form, `d.hue.ink.On (u.hear x)`. Sharp/Gate/Prefix.lean, `Stage.Layers.Decode` (extraction line 67): its field `quiet` takes `B.port 0 x → h.ink x → ∀ n, B.port n x`. PressureLawsAndTaggedPacketsPartVII 3.9(a) at its design head reads "if B_0 ∋ u and h ∋ u, then B_n ∋ u".
- *The filed text has membership.* Filed §4(b) reads "y ∈ port_0 lying in hue(d)". The design's "lying on" was a departure, and the repair undoes it.
- *The route needs no change.* "y_j = ι(z_j) with y_j ∈ rational(noise), so z_j ∈ noise by 1.1(a)" is the membership argument, index by index.

Pattern search: I checked every "lies on"/"lying on" in the README. 1.4(a), 1.4(c), 1.1(b) (hear x), 1.1(c), 1.1(d), 1.5(e)–(h) and 2.7 use "lies on" where the slices are meant, which is the library's `.On` form. No other law states membership in the "on" words. The clauses "at every prime" keep "the other laws of (b) unchanged", so they inherit the corrected law, and the same route proves it at p.

## Small corrections

- **C01 — applied.** PressureLawsAndTaggedPacketsPartV's design head (FIX-DESIGN~2 of that part) labels 4.9 as follows: (a) GateStep and GateStepAll; (b) the gate step from its premises (conclusion GateStep) and Transmission, both named statements; (c) "The composition" (conclusion GateStepAll). Changes:
  - The route of 4.11(b): "the composition of PressureLawsAndTaggedPacketsPartV 4.9(b) with (a) and 2.7(g)" → "the composition of PressureLawsAndTaggedPacketsPartV 4.9(c), applied with (a) and 2.7(g)".
  - The Part V contract: "(b) the named statement Transmission and the composition of the gate step" → "(b) the named statements of the gate step from its premises and Transmission; (c) the composition of the gate step".
  - Left unchanged, because they are correct against that head: the heading of 4.11(a) ("the named statement of … 4.9(b)"); the heading of 4.11(b) (4.11(b) proves the named statement of 4.9(b) and also its GateStepAll form); and "(3.7(e), 4.9(b) there)" in the Scope, since Transmission is stated in Part V 4.9(b).
- **C02 — applied.** Carries (PressureLawsAndTaggedPackets §1.5) transports vanishing only on horizontally bounded cells, while 1.1(d)(v) asks for every positive cell. The route of 2.7(a) now says:
  - vanishing passes along the carry on horizontally bounded cells, in particular on the slabs;
  - code the values of f ∘ sym into O_K (1.1(d)(iii)), so that e_(F, slab_F(b)) kills hear(enc ∘ f ∘ sym);
  - the slabs suffice: by the slab clause of 1.1(c) every slice is 0, so the element lies on the trivial hue, and f ∘ sym is frozen (1.1(d)(ii) and (iii)).

  Same pattern elsewhere:
  - 2.7(d) also cites 1.1(d)(v) after a carry, but there the station is the home station of z, whose world is z_v. Vanish_z(prev ∘ f) holds on every positive cell of z_v (PressureLawsAndTaggedPackets §1.9), so 1.1(d)(v) applies as stated. No change.
  - 2.7(b) uses only the direction from frozen to vanishing. No change.
  - 1.2(c) already restricts itself to the slabs.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.4(b), last law, membership form | y = 1 at K = ℚ, p = 2, A ≠ 0; y = 0; y = emb(x) with x ∈ noise; the layer structure L_n = 𝔹 for all n (possible only on a world where every map is Quiet) | y = 1: 1 ∉ L_1 ⊇ noise, so emb(1) ∉ port(noise) (1.1(b)), and the hypothesis fails. y = 0: 0 ∈ hue and 0 ∈ every port_n. emb(x): x ∈ noise ⊆ L_n gives emb(x) ∈ port_n, which agrees with the first law. L_n = 𝔹: hue = port_n = everything | true in every case; the general route: y_j = ι(z_j) with z_j ∈ L_0 U-most and y_j ∈ rational(noise) U-most give z_j ∈ noise ⊆ L_n (1.1(a), noise saturated) | statement corrected |
| 1.4(b), "lying on" form (the old text) | y = 1 as above | 1 ∈ port_0; s_o(1) = 0 at every point, so 1 lies on hue(𝔇); 1 ∉ L_1, so 1 ∉ port_1 | false | recorded as the new Check |
| New Check of 1.4 | K = ℚ, π = 2, r = 1 (PressureLawsAndTaggedPacketsPartIII 4.10) | L_1 = preimage of 2·Q; 1 ∈ L_1 ⇔ 2 is a unit of Q, false for A ≠ 0 (the head of 1 − 2y is 1); noise ⊆ L_1 | the Check is true, and it separates the two forms | added |
| Consumers of the law: 1.5(e) collapse, 1.5(g) resolution, through PressureLawsAndTaggedPacketsPartVII 3.9(b)–(d) | Part VII 3.9(b) transfer, as proved in the library (Sharp/Gate/Prefix.lean, `Decode.transfer`, OAI26lib extraction lines 75–79 of that file); the element 1 | Decode asks "B_0 ∋ u and h ∋ u ⇒ B_n ∋ u", which the corrected (b) gives. Transfer applies it slice by slice: `d.quiet (this p) (e p) n`, where `this p` puts the slice s_p(y − x) in port_0 and `e p` (from y alike x, i.e. y − x lying on h) puts the same slice in h. At the element 1 each slice is 0, which is in h and in every port_n, so Level n of 1 holds and nothing false follows | consistent: the routes of 1.5(e) and (g) take Decode from 1.4(b) as Part VII states it | none |
| 2.7(a) route, slabs suffice | station (w, sym) with Carries(x_v, id; w, sym); band b = (r_o/2, 2r_o) about a rate r_o > 0 | Vanish_x(f) gives proj(coord_i ∘ enc ∘ f) = 0 on every positive cell of x_v; the carry sends this to proj′(coord_i ∘ enc ∘ f ∘ sym) = 0 on slab_F(b) = {a_b < q₁ < b_b}, a positive, horizontally bounded cell; so rec_(F,slab) = 0 and e_(F,slab)(hear) = ε(0) = 0 ∈ {0}; 1.1(c), third clause, with the stable port {0} gives s_o = 0 | true; f ∘ sym is frozen for {0}, then for every hue (blind pairs) | route corrected |
| 2.7(d) route (same pattern) | home station (z_v, id) of z continued along Carries(y, id; z, f) | the station's world is z_v; Vanish_z(prev ∘ f) holds on every positive cell of z_v, which is the hypothesis of 1.1(d)(v) | true as written | none |
| 4.11(b) route citation | PressureLawsAndTaggedPacketsPartV 4.9(b) and (c) at its design head | 4.9(c): Transmission + ConsoleSupply ⇒ (premises ⇒ GateStepAll ⇒ GateStep); here (a) = Transmission and 2.7(g) = ConsoleSupply; 4.9(b)'s named statement has the conclusion GateStep, the one 4.11(b) proves | the label now matches | C01 |

## Checks

Dependency check:

```
candidate: PressureLawsAndTaggedPacketsPartX is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)
note: supplier PressureLawsAndTaggedPacketsPartIX of PressureLawsAndTaggedPacketsPartX is not in the merge order; it must be inserted before PressureLawsAndTaggedPacketsPartX
note: supplier PressureLawsAndTaggedPacketsPartXI of PressureLawsAndTaggedPacketsPartX is not in the merge order; it must be inserted before PressureLawsAndTaggedPacketsPartX
depcheck: 98 roadmaps, 418 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. The two notes are the merge-order placement the intake makes. They are the sequencing item the review leaves to the human reviewers.

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against 0a29998a5ca6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. `plan.json` parses as JSON. A design has no `Suggested.lean`, so nothing was elaborated.

Citations in the changed text, resolved this round:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 (new Check) | PressureLawsAndTaggedPacketsPartVI 1.3 | yes (design head of Part VI) | yes | (d): s_p(1) = 0 at every point; 0 and 1 lie on every port |
| 1.4 (new Check) | PressureLawsAndTaggedPacketsPartIII 4.10 | yes (accepted design on the board) | yes | L_n the preimage of π^n·(Q ⊗ O_K); for A ≠ 0, 2 is not a unit of Q |
| 1.4(b) | PressureLawsAndTaggedPacketsPartVII 3.9 | yes (design head of Part VII) | yes | (a) Decode in membership form |
| 2.7(a) route | PressureLawsAndTaggedPackets §1.5 | yes (#7656 head) | yes | Carries on horizontally bounded cells |
| 4.11(b) route, Part V contract | PressureLawsAndTaggedPacketsPartV 4.9 | yes (design head of Part V) | yes | (b) the named statements of the gate step from its premises and Transmission; (c) the composition |

## Notes for the maintainer

- No name or id that other roadmaps cite has changed. Only one clause of 1.4(b) changed, and it now says what PressureLawsAndTaggedPacketsPartVII 3.9(a) asks.
- C01 follows PressureLawsAndTaggedPacketsPartV's design as it stands at its submission head. If that design relabels 4.9 again, the two citations should follow it.
- The other notes of the earlier round still hold. Parts III–VII, IX and XI are cited by their expected ids, without a roadmap sign, and this roadmap enters the merge order after them.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §4 | 1.4 | reworded. The last law of (b) is back in the filed form ("y ∈ port_0 lying in hue(d)", membership); the design had written "lying on" (F01). A non-example Check is added. |
| §7 | 2.7 | reworded. The statements are unchanged. The route of (a) now has vanishing pass along the carry on horizontally bounded cells, with the slabs sufficing (C02). |
| §11 | 4.11 | reworded. The statements are unchanged. The route of (b) and the Part V contract cite PressureLawsAndTaggedPacketsPartV 4.9(c) for the composition, following Part V's current labels (C01). |

## Beyond the filed text

- The Check "The last law of (b) asks membership in the hue" in 1.4, and its entry among the plan's tests.

## Doubts about the filed text

None.

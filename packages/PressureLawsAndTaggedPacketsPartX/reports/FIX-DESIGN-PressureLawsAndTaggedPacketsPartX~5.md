# FIX-DESIGN-PressureLawsAndTaggedPacketsPartX~5

Repair of round 5 of the design, from the review REV-DESIGN-PressureLawsAndTaggedPacketsPartX~4: one finding (F01) and one small correction (C01). Files changed: `packages/PressureLawsAndTaggedPacketsPartX/design/README.md` and `packages/PressureLawsAndTaggedPacketsPartX/design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

**Verified.** PressureLawsAndTaggedPacketsPartVII is now an open roadmap pull request: `roadmaps list` shows #8434, a new roadmap at head 5d7b690. I opened its README at that head. Its sections 2.5, 3.8, 3.9, 4.11 and 4.12 carry the expected ids and state what this design uses:
- 2.5(a): the four laws of layers (decreasing, product, twice, strict). 2.5(b): Pure, with its clauses quiet, level and next.
- 3.8(a): the prefix relation, with its track and specialize clauses and tint.
- 3.9(a): Decode in membership form. 3.9(b)–(d): transfer, raising and lowering, recovery, and decoding a prefix relation.
- 4.11(b): prefix fuel, with B = 1000·β(C, W) and β = 16C + W + 1.
- 4.12: the seed precision g_ε = 32 − log ε, with (a) and (b) the seed transaction.

Its Downstream consumers paragraph names this roadmap for exactly these sections. The section check of round 4 did not list Part VII among the heads it read, so the unsigned items were not read.

**Change.** "PressureLawsAndTaggedPacketsPartVII 2.5; …VII 3.9" (and similar unsigned items) → one signed item per roadmap:
- `§§2.5 and 3.9` (1.4)
- `§§2.5, 3.8, 3.9 and 4.12` (1.5)
- `§§4.11 and 4.12` (2.8)
- `§4.11` (4.11)

These are on the Needs lines and in the Dependencies of Layers 1, 2 and 4.

**Same pattern elsewhere.** The prose citations of Part VII now carry the sign too:
- 1.4(b), its "at every prime" clause and its route (b);
- 1.5(e) and its routes (e) and (g);
- the preamble of 2.8 and its route (a);
- step 3 of the route of 4.11(a);
- the Scope bullet;
- the contract body under `### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVII`, which now opens each id with `§` like the other contracts;
- the two prose mentions in the plan's statements of 1.4 and 1.5. The plan's prerequisites were already signed.

In the Conventions, Part VII joins the parts cited by their README ids, and the sentence on expected ids is gone. It is replaced by a sentence I checked against the filed citations: in Parts III, IV, V, VI, VII and IX, as in this roadmap, the family's "§n" is the section k.n of Layer k. So "So 'Part V §6(a)' … is …" still has an antecedent. PressureLawsAndTaggedPackets is deliberately left out of that sentence, because its numbering differs: the filed "Part I §8(a)" is its §2.9.

After the change, the section check reads Part VII at 5d7b690 and reports 0 findings.

## C01 (small correction) — applied

**Verified at the head of PressureLawsAndTaggedPacketsPartV (aa68aba).** The six claims match as follows:

| This design | Part V | Route in Part V |
| --- | --- | --- |
| 1.1(d)(i) | §3.6(a)(v) | outline |
| 1.1(d)(ii), first claim | §3.6(a)(vi) | T1 given (v) |
| 1.1(d)(v) | §3.6(a)(vii) | outline |
| 2.7(d) | upgrade claim of §3.6(c) | T1 given (a)(vii) |
| 2.7(e) | slope claim of §3.7(a) | outline |
| 2.7(f) | split and ground moves of §3.7(b) | outline |

Part V's Scope leaves to this roadmap "the proofs through the calculus on one stage of the claims of 3.6 and 3.7 whose routes are outlines here".

**Changes.**
- *Scope paragraph.* "their objects are defined in … §§3.6–3.7, which states ConsoleSupply and Transmission … and proves the compact move" → it now names the six claims by clause and says they are stated there and proved here, as ConsoleSupply (2.7(g)) and Transmission (4.11(a)) are. It says that (vi) and the upgrade have complete routes there. It lists as this roadmap's own statements coding, splitting, the clauses of (ii) on maps to O_K and on likeness, and the liveness of the machine game.
- *Owns bullets.* These now read "proofs of the claims on still and frozen maps" and "the proofs that steps are upgrades and that barriers give slopes, of the split and ground moves and of ConsoleSupply".
- *Routes.* The route of 1.1(d)(ii) opens by citing PressureLawsAndTaggedPacketsPartV §3.6(a)(vi). The route of 2.7(d) is now a citation of Part V §3.6(c)'s route with a one-line summary. That summary keeps the home station with world z_v, on which round 3 relied.

**Applied differently in one point.** I did not drop the route of 1.1(d)(ii). Its written proof of finite interpolation is there at the triage's request (G1). It is not a copy of Part V's route, which only cites Part XI.

**Same pattern elsewhere.** The filed text cites Part V for some of these claims, and those routes now cite Part V again beside the local id:
- route 2.7(a): Part V §3.6(a)(vi), filed §7(a) "Part V §6(a)";
- route 2.7(b): Part V §3.6(a)(vii), filed §7(b);
- route 2.8(a): "The step is an upgrade (PressureLawsAndTaggedPacketsPartV §3.6(c), proved in 2.7(d))", filed §8 "Part V §6(c)".

No Needs line changes: 1.1, 2.7 and 2.8 already need PressureLawsAndTaggedPacketsPartV §3.6.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Signed Part VII ids on Needs lines | 1.4, 1.5, 2.8, 4.11; Part VII head 5d7b690 | 9 ids (2.5, 3.8, 3.9, 4.11, 4.12) each found as a `###` heading there; section check 0 findings, Part VII in the heads read | resolved | signed |
| 1.4(b) "layers in the sense of §2.5(a)" | doubling with r = 1 and r = 2 | y ∈ port_n ⇒ 2y ∈ port_(n+r) ⊆ port_(n+1) as r ≥ 1; strict at squares is 2.5(a)'s strict law (B_(2n+1) ∋ u²) | same laws | none |
| 1.4(b) "decodes … §3.9(a)" | K = ℚ, π = 2, y = 1 | Decode's first clause asks membership: 1 ∈ port_0, 1 on the hue, 1 ∉ port_1 (Check of 1.4); with membership 1 ∈ hue fails, so the clause is not triggered | consistent with 3.9(a) | none |
| 1.5(e) against §3.8(a), §4.12 | tint_i = 1, ε = 1/10 | specialize with tint 1 is "x_i alike p_i"; g_ε = 32 + log 10 = 34.302585; e^(−4g_ε) = 10⁻⁴e^(−128) ≈ 2.6·10⁻⁶⁰ ≤ 10⁻³ | as cited | none |
| 2.8 against §4.11(b), §4.12(b) | C_f = 1, W = 0 | β = 16 + 0 + 1 = 17, B_f = 17000; Part VII 4.11(b) route gives β ≥ 17 | same constant | none |
| Conventions: minor id n in Parts III, IV, V, VI, VII, IX | filed citations | III §10 = 4.10, §9(a) = 4.9(a), §7 = 3.7, §4(e) = 2.4(e); IV §8(c) = 4.8(c), §§2–3 = 2.2–2.3; V §6(a) = 3.6(a), §7(d) = 3.7(d), §5(c) = 2.5(c); VI §6 = 1.6, §12 = 3.12, §3(d) = 1.3(d); VII §11(b) = 4.11(b), §12(b) = 4.12(b), §5(b) = 2.5(b), §9(d) = 3.9(d); IX §6(a) = 2.6(a), §9(c) = 3.9(c), §10(e) = 4.10(e), §11(d) = 4.11(d) | true for the six; false for Part I (filed §8(a) = §2.9), which is excluded | sentence restricted |
| Scope: 1.1(d)(i) = V §3.6(a)(v) | statement texts | both: still functions of η form a K-subalgebra of α → K | identical | stated |
| Scope: 1.1(d)(ii) first = V §3.6(a)(vi) | statement texts | both: x : α → K frozen for η iff still | identical; (ii)'s O_K and likeness clauses are not in V | stated, extras named |
| Scope: 1.1(d)(v) = V §3.6(a)(vii) | statement texts | both: proj_(F,U)(g ∘ f) = 0 for every frame, every positive cell, every g : β → A_inf | identical | stated |
| Scope: 2.7(d) = V §3.6(c) upgrade | statement texts | both: under Probing, Step(x, y, prev, c) gives Upgrade(x, y, prev, c) | identical; V route T1 given (a)(vii) | route cites V |
| Scope: 2.7(e) = V §3.7(a) slopes | statement texts | both: s_i(tune(g ∘ f ∘ sym)) ∈ Mark(l, t·r), hence Slope(l, t, ·) | identical | stated |
| Scope: 2.7(f) = V §3.7(b) split, ground | g = 1, t = 0 | split: Pad(e⁸) × α, Step cost e^(−1), barriers at ±0 + e^(−32); ground: Step(x, y, id, c), stations safe; same in V | identical | stated |
| Route 2.7(d) summary | home station of z at v | world z_v; Vanish_z(prev ∘ f) holds on every positive cell of z_v (PressureLawsAndTaggedPackets §1.9), as 1.1(d)(v) asks | true | wording kept |
| Scope "liveness … this roadmap's statement" | Part V 3.7(c), (e) | V 3.7(c) claims only "it is a game"; liveness is step 1 of the outline of (e) | not a stated claim of V | stated |

## Checks after the edits

Dependency check (`gate --candidate … --only PressureLawsAndTaggedPacketsPartX`), output:

```
candidate: PressureLawsAndTaggedPacketsPartX is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)
note: supplier PressureLawsAndTaggedPacketsPartIII of PressureLawsAndTaggedPacketsPartX is not in the merge order; it must be inserted before PressureLawsAndTaggedPacketsPartX
note: supplier PressureLawsAndTaggedPacketsPartIV of PressureLawsAndTaggedPacketsPartX is not in the merge order; it must be inserted before PressureLawsAndTaggedPacketsPartX
note: supplier PressureLawsAndTaggedPacketsPartIX of PressureLawsAndTaggedPacketsPartX is not in the merge order; it must be inserted before PressureLawsAndTaggedPacketsPartX
note: supplier PressureLawsAndTaggedPacketsPartV of PressureLawsAndTaggedPacketsPartX is not in the merge order; it must be inserted before PressureLawsAndTaggedPacketsPartX
note: supplier PressureLawsAndTaggedPacketsPartVI of PressureLawsAndTaggedPacketsPartX is not in the merge order; it must be inserted before PressureLawsAndTaggedPacketsPartX
note: supplier PressureLawsAndTaggedPacketsPartVII of PressureLawsAndTaggedPacketsPartX is not in the merge order; it must be inserted before PressureLawsAndTaggedPacketsPartX
note: supplier PressureLawsAndTaggedPacketsPartXI of PressureLawsAndTaggedPacketsPartX is not in the merge order; it must be inserted before PressureLawsAndTaggedPacketsPartX
depcheck: 117 roadmaps, 528 edges, 0 problem(s)
```

No UPWARD and no CYCLE line.

Section check (`gate --sections …`), output:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); PressureLawsAndTaggedPacketsPartVII (#8434 at 5d7b690); PressureLawsAndTaggedPacketsPartIX (#8339 at 43f7e75); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
sections: 0 finding(s) against cbd04c20f87a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Part VII is now among the heads read.

Other checks:
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.
- `plan.json` parses as JSON. Only two statement strings changed; no prerequisite or target id changed.

No gate failures were listed for this round. The design has no `Suggested.lean`, so nothing was elaborated.

## For the maintainer

- No id, heading or Lean name of this roadmap changed, so nothing that other roadmaps cite is affected.
- This roadmap now depends section by section on PressureLawsAndTaggedPacketsPartVII at its pull request's head (§§2.5, 3.8, 3.9, 4.11 and 4.12). Like the six other sibling parts, it must reach the merge order before this one.
- The Scope's statement that six claims are "stated in PressureLawsAndTaggedPacketsPartV and proved here" depends on Part V keeping those clauses (3.6(a)(v)–(vii), 3.6(c), 3.7(a)–(b)) and the sentence of its Scope that leaves their proofs here. A later revision of Part V that moves them would have to be followed.
- Ownership against open work: checked for the family's open roadmaps (Parts V and VII read at their heads for this round). No other open roadmap was read, because no new object was introduced.

## Beyond the filed text

Nothing new this round. The Conventions sentence on minor ids and the Scope sentence identifying the six claims are bookkeeping about existing sections.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §4 | 1.4 | reworded, as before; only the sign before the Part VII ids (filed "Part VII §§5(a), 9(a)") changed |
| §5 | 1.5 | reworded, as before; citations of Part VII §§5(b), 8(a), 9(b)–(d), 12 now signed, as PressureLawsAndTaggedPacketsPartVII §§2.5(b), 3.8(a), 3.9(b)–(d), 4.12 |
| §7 | 2.7(a)–(c) | reworded, as before; the routes of (a) and (b) again cite Part V for the frozen-map claims as filed ("Part V §6(a)" → PressureLawsAndTaggedPacketsPartV §3.6(a)(vi) and (vii)), beside 1.1(d) |
| §8 | 2.8 | same, as before; filed "Part VII §11(b)", "§12(b)" now signed as PressureLawsAndTaggedPacketsPartVII §§4.11(b) and 4.12(b); the filed citation "Part V §6(c)" for the upgrade is carried as PressureLawsAndTaggedPacketsPartV §3.6(c) (proved in 2.7(d)) |
| §11 | 4.11 | same, as before; the Part VII prefix-fuel citation now signed |

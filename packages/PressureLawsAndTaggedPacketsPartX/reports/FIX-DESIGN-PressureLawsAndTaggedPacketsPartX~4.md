# FIX-DESIGN-PressureLawsAndTaggedPacketsPartX~4

This round repairs the design against round 3 of its review (REV-DESIGN-PressureLawsAndTaggedPacketsPartX~3). The review has one finding: F01, which its summary and table also call R01. It also has one small correction, C01. Both are applied.

Files changed:
- `packages/PressureLawsAndTaggedPacketsPartX/design/README.md`;
- `packages/PressureLawsAndTaggedPacketsPartX/design/plan.json`, one sign in a statement.

`sources.toml` is unchanged. No statement, hypothesis, section id or clause label changed.

## F01 (P2) — applied

Old → new: the citations of PressureLawsAndTaggedPacketsPartIII, PartIV, PartV, PartVI, PartIX and PartXI now carry a section sign. Examples:
- `PressureLawsAndTaggedPacketsPartV 2.3; PressureLawsAndTaggedPacketsPartV 2.5; PressureLawsAndTaggedPacketsPartV 3.6` → `PressureLawsAndTaggedPacketsPartV §§2.3, 2.5 and 3.6`;
- `PressureLawsAndTaggedPacketsPartXI 1.2` → `PressureLawsAndTaggedPacketsPartXI §1.2`.

PressureLawsAndTaggedPacketsPartVII stays unsigned. The Conventions sentence now says which parts are cited by their README ids and which by expected ids.

### Verification

The finding is right.
- **The six parts are open roadmap pull requests.** `roadmaps list` shows #8415 (Part III, bc161b8), #8422 (Part IV, 80c867c), #8425 (Part V, 89e6608), #8419 (Part VI, 513bead), #8339 (Part IX, 43f7e75) and #8338 (Part XI, 820666f). These are the heads the review read.
- **Part VII has no pull request and is not on main.** It appears neither in the list nor in the brief's open-pull-request file, so the signed form is still refused for it.
- **The section check did not read the unsigned citations.** On the README as it stood, it named only PressureLawsAndTaggedPackets (#7656 at 4300cfd) among the heads it read.
- **Every cited section exists at those heads.** I fetched each README with `roadmaps show` and read the headings:
  - III: 2.4, 3.7, 3.8, 4.9, 4.10;
  - IV: 2.2, 2.3, 4.8;
  - V: 2.3, 2.4, 2.5, 3.6, 3.7, 4.8, 4.9;
  - VI: 1.1–1.6, 3.12;
  - IX: 2.6, 3.9, 4.10, 4.11;
  - XI: 1.2.

  The clauses used were checked as listed in the table below.
- **The ambiguity is real.** This roadmap has its own 1.1–1.6, 2.7, 2.8, 3.9, 3.10 and 4.11, and Part VI also has 1.1–1.6, 2.7, 2.8 and 3.9. So an unsigned `PressureLawsAndTaggedPacketsPartVI 1.3` could be read as this roadmap's 1.3.

### What changed

The change was made by a script of exact replacements, each required to match once. A regex then signed the single citations that remained (80 of them). The script also checks that no unsigned citation of the six parts is left.

- **Needs lines (all eleven) and the four Dependencies paragraphs.** Each sibling part is now one signed item: `§` for one section, `§§` for a list. Part VII keeps its unsigned items, one per section.
- **Prose.** Statements, routes, Checks, Conventions and Scope now sign the six parts too, as this README already signed PressureLawsAndTaggedPackets. The forms are `PressureLawsAndTaggedPacketsPartV §3.6(a)` for one section and `PressureLawsAndTaggedPacketsPartV §§2.3–2.5, 3.6–3.7 and 4.8–4.9` for ranges.
  - In the Scope, "(3.7(e), 4.9(b) there)" became "(PressureLawsAndTaggedPacketsPartV §§3.7(e) and 4.9(b))".
  - In 1.4, "Route (T1), from PressureLawsAndTaggedPacketsPartIII 4.10, PressureLawsAndTaggedPacketsPartV 2.5 and 3.6, and 1.1." became "Route (T1), from 1.1, PressureLawsAndTaggedPacketsPartIII §4.10 and PressureLawsAndTaggedPacketsPartV §§2.5 and 3.6." The inputs are the same. The own id now comes first, so it can no longer be read as one of Part V's.
- **Supplier contracts.** The bodies under `### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII`, `PartIV`, `PartV`, `PartVI`, `PartIX` and `PartXI` now open their ids with a sign, as the PressureLawsAndTaggedPackets contract already does (`§2.4 (the ghost ring: …), §3.7 (…)`). The Part VII contract is unchanged.
- **Conventions, "The other parts of the family".**
  - The old text said "PressureLawsAndTaggedPackets is cited by its README's ids. The other parts are cited by the ids their sections are expected to take: …".
  - It now says that PressureLawsAndTaggedPackets and Parts III, IV, V, VI, IX and XI are cited by the ids their READMEs carry, with a section sign. It adds that PressureLawsAndTaggedPacketsPartVII is cited, without a sign, by the ids its sections are expected to take.
  - The rule "the section that the family cites as §n of that part is expected to be its section k.n of Layer k, with minor id n" is kept for Part VII. It now ends "as in this roadmap and in the six parts above". That is true: each of the six READMEs has a Numbering convention saying that the family's §n is its section with minor id n.
  - The last sentence now reads "So "Part V §6(a)" in the family is PressureLawsAndTaggedPacketsPartV §3.6(a), and so on".
- **`plan.json`.** Its prerequisites already used the signed form (`roadmap:PressureLawsAndTaggedPacketsPartV §3.6`). One prose citation in the statement of 1.5 now carries the sign: "the lane upshot of PressureLawsAndTaggedPacketsPartIX §4.10(b)". The two Part VII mentions in plan statements stay unsigned.

### No edge changed

Before and after, I parsed the 15 Needs and Dependencies lines into (roadmap, section) pairs. The sets are equal on every line. On every other line, deleting the `§` characters gives the old text. The exceptions are the lines rewritten by hand: the Conventions bullet, the 1.4 route, the 1.4 Check (C01) and the Scope sentence above.

### How the checks read the signed lists

These were probes on a scratch copy only.
- A false id inside a list (`PressureLawsAndTaggedPacketsPartV §§2.3, 2.5 and 9.6`) gives `UNRESOLVED: … PressureLawsAndTaggedPacketsPartV §9.6: not in the README`. So every id of a `§§` list is read against Part V's head.
- A false id in a Dependencies paragraph is not reported. The section check reads the Needs lines only, which is why every Needs line carries the full list.

## Small corrections

- **C01 — applied.** In the Check "The last law of (b) asks membership in the hue" of 1.4, "the quotient of 𝕎 by its elements deep through every number of digits" → "the quotient of 𝕎 by the elements that, for every k, are deep through k digits at some positive depth".
  - **The correction is right.** At PressureLawsAndTaggedPacketsPartIII's head, 4.10 has H_k = {x ∈ W(A) : Deep_k(h, x) for some h > 0}, N_w = ⋂_k H_k and Q = W(A)/N_w. L_n is the preimage of π^n·(Q ⊗ O_K).
  - **The old phrase did not fix the ideal.** In this roadmap's 1.3(a), "deep through every number of digits" at depth d is gauge(d), which is all of 𝕎 for d ≤ 0.
  - **The rest of the Check holds with the new wording.** The values are in the table below.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.4 Check, as reworded | K = ℚ, p = 2, π = 2, r = 1 (PressureLawsAndTaggedPacketsPartIII §4.10); world with A ≠ 0 | head(1) = 1 and ghost_0(1) = 1, so Deep_1(h, 1) iff 1 ≤ e^(−h) iff h ≤ 0; hence 1 ∉ H_1 ⊇ N_w. For every y, 2 divides (1 − 2y) − 1, so head(1 − 2y) = 1 and 1 − 2y ∉ H_1 ⊇ N_w. So 2 is not a unit of Q and 1 ∉ L_1 = preimage of 2·Q | true | C01 |
| 1.4 Check, the loose reading | depth 0 admitted in H_k | Deep_k(0, x) holds for every x (1.3, Check "Depths at most 0"), so H_k = 𝕎, N = 𝕎 and Q = 0. In the zero ring 2·0 = 0 = 1, so 2 is a unit, 1 ∈ L_1 and the Check would fail | the old wording admits a false reading | reworded |
| 1.4 Check, rest | the same instance | 1 ∈ port_0 since L_0 = 𝔹; s_o(1) = 0 at every point (PressureLawsAndTaggedPacketsPartVI §1.3(d) at 513bead: "s_p(1) = 0 at every point p"), so 1 lies on hue(𝔇); 1 ∉ port_1 by the first law of (b); noise ⊆ L_1, so 1 ∉ hue(𝔇) by 1.1(b) | true | none |
| Needs lines, signed lists | 11 Needs lines and 4 Dependencies paragraphs, old and new | (roadmap, section) pairs equal on all 15 lines; a probe id 9.6 in `§§2.3, 2.5 and 9.6` is reported UNRESOLVED against Part V's head | the lists are read item by item; no edge gained or lost | F01 |
| Unsigned id after a list, Dependencies | the probe sentence "3.9 needs PressureLawsAndTaggedPacketsPartV §9.7." in Layer 3's Dependencies | no line reported: the section check does not read Dependencies paragraphs | the Needs lines carry every edge | none |
| 1.4 route, reordered | inputs before and after | {1.1, Part III 4.10, Part V 2.5, Part V 3.6} on both sides | same inputs | F01 (pattern) |
| Conventions, "as in this roadmap and in the six parts above" | the Numbering conventions of the six READMEs at their heads | III: §1–§10 = minor id; IV: §1–§11 = minor id (2.12, 4.12 outside); V: §1–§9; VI: 1 to 13; IX: §N = k.N; XI: §1–§14 (0.15 outside) | true for every §n the family cites | F01 |
| "So Part V §6(a) … is PressureLawsAndTaggedPacketsPartV §3.6(a)" | Part V's Numbering at 89e6608 | §6 ↔ 3.6, clause letters kept; 3.6(a) is "Radios" | true | sign only |

## Checks

Dependency check (`gate --candidate … --order board/merge-order/ORDER.txt --content content`) on the edited README:

```
candidate: PressureLawsAndTaggedPacketsPartX is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)
note: supplier PressureLawsAndTaggedPacketsPartIII of PressureLawsAndTaggedPacketsPartX is not in the merge order; it must be inserted before PressureLawsAndTaggedPacketsPartX
note: supplier PressureLawsAndTaggedPacketsPartIV of PressureLawsAndTaggedPacketsPartX is not in the merge order; it must be inserted before PressureLawsAndTaggedPacketsPartX
note: supplier PressureLawsAndTaggedPacketsPartIX of PressureLawsAndTaggedPacketsPartX is not in the merge order; it must be inserted before PressureLawsAndTaggedPacketsPartX
note: supplier PressureLawsAndTaggedPacketsPartV of PressureLawsAndTaggedPacketsPartX is not in the merge order; it must be inserted before PressureLawsAndTaggedPacketsPartX
note: supplier PressureLawsAndTaggedPacketsPartVI of PressureLawsAndTaggedPacketsPartX is not in the merge order; it must be inserted before PressureLawsAndTaggedPacketsPartX
note: supplier PressureLawsAndTaggedPacketsPartXI of PressureLawsAndTaggedPacketsPartX is not in the merge order; it must be inserted before PressureLawsAndTaggedPacketsPartX
depcheck: 109 roadmaps, 503 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. The output is the same before and after the edit, with 503 edges both times. The six notes are the placement the intake makes.

Section check (`gate --sections … --name PressureLawsAndTaggedPacketsPartX --content content`) on the edited README:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartV (#8425 at 89e6608); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); PressureLawsAndTaggedPacketsPartIX (#8339 at 43f7e75); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Before the edit, the first line named PressureLawsAndTaggedPackets only. Now the check reads all seven heads and finds nothing.

`roadmaps resolve` on the edited README: no cross-roadmap citation and no Lean name found nowhere. `plan.json` parses as JSON. A design has no `Suggested.lean`, so nothing was elaborated.

## Citations in the changed text

Every `*Needs:*` line changed by its signs, so every sibling citation is listed. Each was resolved at the open head named in the section check, the same heads the review read.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.5 and 3.6 | yes (89e6608) | yes | 2.3(e)–(f) ports, equal cuts; 2.5(c) the germ stage; 3.6(a) radios, injectivity, emb, tune, still and frozen maps |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4 and 1.5 | yes (513bead) | yes | 1.3(d) slab laws, s_p(1) = 0, 0 and 1 lie on every port; 1.4(d) matching; 1.5(e) product on a hue |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (820666f) | yes | (d)(ii) finite interpolation over a field; (d)(iii) separation on a forward world, per frame and pair |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §§2.4, 3.7 and 4.9 | yes (bc161b8) | yes | 2.4(e) A_inf-linearity; 3.7 PrismAPI; 4.9(a) kernel generated by β(i), (b) tag rule under PrismAPI |
| 1.2 | PressureLawsAndTaggedPacketsPartV §3.6; PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | stations; tracks (1.6(b)) |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §2.4; PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | 2.4(c) Deep_k and the ideal (t, p^k); tracks |
| 1.4 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes | yes | layer structures at 2 and at p; the quotient Q = W(A)/N_w (C01) |
| 1.4 | PressureLawsAndTaggedPacketsPartV §§2.5 and 3.6 | yes | yes | germs at U-most indices; injectivity of ι |
| 1.5 | PressureLawsAndTaggedPacketsPartIII §4.10; PressureLawsAndTaggedPacketsPartV §§3.6 and 4.8 | yes | yes | padding clause; 4.8(c) layouts, Valid, Supplies |
| 1.5 | PressureLawsAndTaggedPacketsPartVI §1.6; PressureLawsAndTaggedPacketsPartIX §4.10 | yes | yes | likeness, On, Window; 4.10(b) the lane upshot |
| 1.6 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | 3.6(b) stations |
| 2.7 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4, 3.6 and 3.7; PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | slopes; live games 2.4(b); steps 3.6(c); barriers, moves, consoles, ConsoleSupply 3.7(a)–(e); markers 1.3(e) |
| 2.8 | PressureLawsAndTaggedPacketsPartIII §3.7; PressureLawsAndTaggedPacketsPartV §§2.4, 3.6, 3.7 and 4.8 | yes | yes | PrismAPI; games, stations, consoles, layouts |
| 2.8 | PressureLawsAndTaggedPacketsPartVI §3.12; PressureLawsAndTaggedPacketsPartIX §§3.9, 4.10 and 4.11 | yes | yes | Fuel; 3.9(c) Vocabulary; 4.10(e) target widths; 4.11(d) the lane transaction |
| 3.9 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | 4.8(b) modes, admissibility, Digits, DigitSupply |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §4.8; PressureLawsAndTaggedPacketsPartV §4.8 | yes (80c867c; 89e6608) | yes | 4.8(b)–(c) tilings of x ↦ (har_σ(x))_σ; 4.8(c) Layouts |
| 4.11 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.10 | yes | yes | PrismAPI and its proof; Local, (a) Local holds |
| 4.11 | PressureLawsAndTaggedPacketsPartV §§3.7, 4.8 and 4.9 | yes | yes | ConsoleSupply; DigitSupply, Layouts; 4.9(a) GateStep and GateStepAll, (b) named statement, (c) composition |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §3.12; PressureLawsAndTaggedPacketsPartIX §§2.6 and 3.9 | yes | yes | 3.12(a) fuel supply; 2.6(a) reserve(C) = max(e^(10⁶), 10⁴⁰C), (c) ≥ 1000; 3.9(e) the response table |

The Part VII citations (2.5, 3.8, 3.9, 4.11, 4.12) did not change. They still rest on the reading of its design recorded in the earlier rounds.

## Notes for the maintainer

- **Names other roadmaps cite.** No section id, clause label or name of this roadmap changed.
- **Part VII.** When PressureLawsAndTaggedPacketsPartVII has a README on main or in an open roadmap pull request, its citations (2.5, 3.8, 3.9, 4.11, 4.12) should be signed in the same way. The Conventions sentence on expected ids then goes.
- **Merge order.** This roadmap still enters the order after Parts III, IV, V, VI, VII, IX and XI.
- **Overlap I noticed but did not act on.** The review raises nothing here.
  - At PressureLawsAndTaggedPacketsPartV's head (89e6608), 3.6(a) lists among its claims (v)–(vii): still functions form a subalgebra, frozen iff still, and frozen for the trivial hue iff vanishing. Its 3.6(c) states that a step is an upgrade.
  - This roadmap's 1.1(d)(i), (ii), (v) and 2.7(d) state the same claims.
  - Part V's Scope leaves "the proofs through the calculus on one stage of the claims of 3.6 and 3.7 whose routes are outlines here" to this roadmap. This README's Scope records the same division.
- **Sources.** None were fetched this round, and no `needs-references.toml` was written.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §1 | 1.1 | same: citation signs only (F01) |
| §2 | 1.2 | same: citation signs only (F01) |
| §3 | 1.3 | same: citation signs only (F01) |
| §4 | 1.4 | same: citation signs only (F01); the route lists its inputs in another order; the wording of a Check is corrected (C01); the statements are unchanged |
| §5 | 1.5 | same: citation signs only (F01) |
| §6 | 1.6 | same: citation signs only (F01) |
| §7 | 2.7 | same: citation signs only (F01) |
| §8 | 2.8 | same: citation signs only (F01) |
| §9 | 3.9 | same: citation signs only (F01) |
| §10 | 3.10 | same: citation signs only (F01) |
| §11 | 4.11 | same: citation signs only (F01) |

The filed text cites the sibling parts in the family's numbering ("Part V §6(a)"). The Conventions map that numbering to the parts' README ids, as before.

## Beyond the filed text

None this round.

## Doubts about the filed text

None.

# FIX-RT-PressureLawsAndTaggedPacketsPartIV~2

Repair of red-team round 2. Pass a (RT-PressureLawsAndTaggedPacketsPartIV~2a) has one finding, F01 (P2). Pass b
(~2b) has one finding, F01 (P2), plus one small correction (C01) and one format note (N01). ~2a/F01 and ~2b/F01
are the same finding, so they are settled once below.

Only `packages/PressureLawsAndTaggedPacketsPartIV/README.md` changed: 60 lines, all of them citation
forms or `*Needs:*` items, plus one phrase for C01. `Suggested.lean`, `metadata.toml`, `sources.toml`,
`design/plan.json`, `additions.json` and the units under `additions/` are unchanged.

## RT-PressureLawsAndTaggedPacketsPartIV~2a/F01, RT-PressureLawsAndTaggedPacketsPartIV~2b/F01 (P2) — applied

Old → new: every citation of PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartIII now carries
its section sign. There were 99 citations of the form "Name id". On *Needs:* lines and in Dependencies
paragraphs, repeated names are merged: "PartII 1.1; PartII 1.2; PartII 1.3" becomes "PartII §§1.1, 1.2 and 1.3".
The Scope lists now read "§§1.2 and 1.3" and "§§1.1, 1.2, 1.3, 3.6, 3.7, 3.8 and 4.9".

## Evidence and scope of the repair

- **The earlier reason has lapsed.** FIX-PKG-PressureLawsAndTaggedPacketsPartIV~2/C01 kept the bare form
  because both parts were then only board designs, and a signed id gave blocking UNRESOLVED lines. Both
  are now open roadmap pull requests: `roadmaps list` shows PressureLawsAndTaggedPacketsPartII at head
  fa88cf9 and PressureLawsAndTaggedPacketsPartIII at head ceecbcd, both drafts. Both are earlier than
  this roadmap in the merge order. The re-raise (~2a) is therefore right, and the repair is applied.
- **Every cited id exists at those heads**, checked by heading:
  - Part II has §1.1 (sites, steps and mixes), §1.2 (configurations), §1.3 (the cost class) and §1.13
    (modular prices of a scene).
  - Part III has §1.1 (realizable profiles; (c) compactness), §1.2 (tests and arenas), §1.3 (arenas from
    chip agreement), §3.6 (places; (a) Frobenius elements, (b) residue maps for every number field),
    §3.7 (Witt prisms; the mesh e_j·μ = p^(−j)·log p), §3.8 (PrismAPI holds) and §4.9 ((a) branch
    kernels, (c) PrismAPI gives WAPI, (d) WAPI holds).
- **The pattern is repaired everywhere.** The prose citations in the Conventions and in 2.2, 2.3, 2.12,
  3.6, 3.7, 4.9, 4.12, 5.10 and 5.11 each take a single sign (for example "PressureLawsAndTaggedPacketsPartIII
  §4.9(d)"). The contract bullets under `### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartII` and
  `…PartIII` now open with § ("- §1.1:", "- §3.6(a): …; §3.6(b): …"), as every other `### From`
  subsection of the README already does. The MetricUltraproductsOfNormedRings contract's "through
  PressureLawsAndTaggedPacketsPartIII §1.1(c)" is signed too.
- **Nothing is left unsigned.** No unsigned "Name id" remains in the README. `Suggested.lean` already wrote
  "PressureLawsAndTaggedPacketsPartII §§1.2–1.3"; the units under `additions/` cite neither part.
- **No statement changes.** Only the form of the citations changed. The sections cited are the same, and
  so are the clauses and the order of the needs lines.

## Small corrections and format notes

- **~2b/C01 (hot lab, 2.2): applied.** The text read "Here j = j(l, d) is an integer, depending on l and d
  only, with p^j·(d − h)·q₁ ≤ log p on U". It now reads "Here j = j(l, d − h) is an integer, depending on
  l and d − h only, …".
  - Verified in OAI26lib DT/Translator.lean (extraction lines 35–37): `wick c` sets
    `dial l d := (l.eventually_ready v.1 0 (d-c)).exists.choose`, so the integer depends on the label and
    on d − c, where c is the anchor.
  - Witness: p = 2, U ⊂ {1 < q₁ < 2}, d = 1.
    - Anchor h = 0: j = −2 gives 2^(−2)·1·2 = 0.5 ≤ log 2 ≈ 0.693147, while j = −1 gives 1 > 0.693147.
    - Anchor h = −100 (d − h = 101): j = −9 gives 2^(−9)·101·2 ≈ 0.394531 ≤ 0.693147, while j = −8 gives
      ≈ 0.789063 > 0.693147.
    - So no single j works for a fixed (l, d) at every anchor.
  - The next sentence ("the cost does not depend on the integers j") is unchanged. No other occurrence
    exists: "j(l" and "depending on l" appear only in this sentence of the README, and nowhere in
    `Suggested.lean` or the units.
- **~2b/N01 (WAPI): applied.** The statements of 2.3, 2.12(a) and 5.11(a) assume WAPI, which is defined in
  PressureLawsAndTaggedPackets §2.1 (at head 4300cfd: "*WAPI* is the conjunction of the world rules and
  the tag rule at every scene and every prime"). Each needs line now lists §2.1:
  - 2.3: "PressureLawsAndTaggedPackets §§1.8, 2.1, 2.2, 2.3, 2.4 and 2.5";
  - 2.12: "PressureLawsAndTaggedPackets §§2.1 and 2.5";
  - 5.11: "PressureLawsAndTaggedPackets §§1.1, 1.5, 2.1 and 2.4".

  The Dependencies paragraphs of Layers 2 and 5 say the same. The pattern was checked across the README:
  - 2.2 and 3.6 already cited §2.1.
  - 4.12's statement does not assume WAPI. Its route obtains it from PressureLawsAndTaggedPacketsPartIII
    §4.9(d), which is cited.
  - No other section states anything under WAPI.

  This adds no supplier edge, because PressureLawsAndTaggedPackets §2.1 was already a need of 2.2.

## Adversarial pass (changed text)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 2.2 hot lab: j = j(l, d − h) with p^j·(d − h)·q₁ ≤ log p on U | p = 2, U ⊂ {1 < q₁ < 2}; (d, h) = (1, 0) and (1, −100) | largest j is −2 (0.5 ≤ 0.693147; j = −1 gives 1) and −9 (0.394531; j = −8 gives 0.789063) | j depends on d − h, not on d alone; the new wording is true, the old one false | C01 phrase |
| 2.2 hot lab: same (l, d − h), different anchors | (d, h) = (1, 0) and (101, 100) | both have d − h = 1, so the condition is the same and j = −2 serves both | consistent with `dial l d` depending on d − c only | none |
| 2.3, 2.12(a), 5.11(a) needs lines | does each statement use WAPI? | 2.3: "an estate of k under WAPI"; 2.12(a): "assume WAPI"; 5.11(a): "Under WAPI" | §2.1 is needed; 4.12 assumes no WAPI | §2.1 added |
| Merged signed lists on Needs lines | the ids read before and after | Part II {1.1, 1.2, 1.3} (2.2), {1.2, 1.3} (2.3), {1.13} (4.12); Part III {1.1, 1.2, 4.9} (2.2), {1.1, 1.2} (2.3), {1.2, 4.9} (2.12), {3.6, 3.7, 3.8, 4.9} (3.6, 3.7), {3.6} (4.9), {1.3, 4.9} (4.12), {4.9} (5.11) | same sets as before, per section | form only |

## Supplier citations changed

Parts II and III were read at the heads of the open pull requests that add them (fa88cf9, ceecbcd);
PressureLawsAndTaggedPackets at 4300cfd.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.2 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 | yes, each | yes | sites, core and Mix_t; configurations, holding, record; costs, flavours and their laws |
| 2.2 | PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 and 4.9 | yes, each | yes | 1.1(c) compactness; tests and arenas; 4.9(d) WAPI holds |
| 2.3 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI (new item, N01) |
| 2.3 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3 | yes, each | yes | rate; diag, cert, clusters |
| 2.3 | PressureLawsAndTaggedPacketsPartIII §§1.1 and 1.2 | yes, each | yes | 1.1(c); arenas |
| 2.12 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI (new item, N01) |
| 2.12 | PressureLawsAndTaggedPacketsPartIII §§1.2 and 4.9 | yes, each | yes | Arenas for C; 4.9(d) |
| 3.6 | PressureLawsAndTaggedPacketsPartIII §§3.6, 3.7, 3.8 and 4.9 | yes, each | yes | Frobenius elements; prisms and mesh; PrismAPI holds; 4.9(a), (c) |
| 3.7 | PressureLawsAndTaggedPacketsPartIII §§3.6, 3.7, 3.8 and 4.9 | yes, each | yes | as for 3.6 |
| 4.9 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes | yes | 3.6(b): a residue map r : O_K → ℤ/p for every number field, p > n |
| 4.12 | PressureLawsAndTaggedPacketsPartII §1.13 | yes | yes | modular prices of a scene |
| 4.12 | PressureLawsAndTaggedPacketsPartIII §§1.3 and 4.9 | yes, each | yes | 1.3(c) costs with Arenas; 4.9(d) |
| 5.11 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI (new item, N01) |
| 5.11 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | 4.9(d) |

## Checks

Section check on the README as repaired. Parts II and III are now read at their heads, and the result is
0 findings:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); PressureLawsAndTaggedPacketsPartII (#8410 at fa88cf9); PressureLawsAndTaggedPacketsPartIII (#8415 at ceecbcd); ArithmeticTensorProductFormula (#7719 at f8019b2); MetricUltraproductsOfNormedRings (#7675 at 7fcc237); PressureLawsAndTaggedPacketsPartXII (#8367 at 496b84b); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Dependency check: no UPWARD, CYCLE or moved line.

    depcheck: 104 roadmaps, 474 edges, 0 problem(s)

The reviews saw 103 roadmaps and 459 edges (pass a), and 104 roadmaps and 465 edges (pass b), on the
unsigned README. The totals drift between runs with the board state and the open-PR index. Pass b's
scratch copy with signs gave the same 0 problems.

Elaboration: `lake env lean packages/PressureLawsAndTaggedPacketsPartIV/Suggested.lean`, run from the
content checkout, gave no errors. It gave five warnings `declaration uses 'sorry'`, at lines 77, 87, 129,
138 and 148: the five theorems. The file is unchanged in this round, so the elaborated types in the job's
signature listing still stand (no section binder lost; every binder is in its own signature). I did not
run a new `#check @` pass because no declaration changed.

`roadmaps resolve` on the README lists only SieveMethodsAndPrimePatterns §0.12 and
LowRankRandomizedAndTensorApproximation §3.6. Those are the two sections this package adds as units under
`additions/`, unchanged from the earlier rounds.

## For the maintainer

- PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartIII are signed suppliers now, so
  the section check and the merge order see the two edges. Both pull requests are drafts, and this roadmap
  cannot reach main before they do. They were already its suppliers in substance (2.2, 2.3, 2.12, 3.6,
  3.7, 4.9, 4.12 and 5.11 rest on them). The signing only makes the edges visible.
- No name or id that other roadmaps cite changed. No section of this roadmap was renumbered.

## Filed text

| Filed section | Where in the roadmap | Row |
| --- | --- | --- |
| Statement or topic (notation, "Owned elsewhere") | Conventions, Scope and ownership, Exact supplier contracts | reworded: the citations of Parts II and III carry their signs; no statement changes |
| §2 construction, (a) | 2.2 | reworded: signs; the hot-lab sentence now says j depends on l and d − h (~2b/C01). That sentence was written at the last repair and is not filed text, so no filed statement changes |
| §2(b) | 2.12(a) | same statement; its needs line adds PressureLawsAndTaggedPackets §2.1 (~2b/N01) and signs Part III |
| §3 (a)–(d) | 2.3 | same statements; the needs line adds PressureLawsAndTaggedPackets §2.1 and signs Parts II and III |
| §6 | 3.6 | same; citations signed |
| §7 | 3.7 | same; citations signed |
| §9 | 4.9 | same; the replacement of the filed "Part I §16(d)" now reads PressureLawsAndTaggedPacketsPartIII §3.6(b) |
| §11 | 5.11 | same statements; the needs line adds PressureLawsAndTaggedPackets §2.1 and signs Part III |

No filed statement is corrected.

## Beyond the filed text

None added in this round: only citation forms and three `*Needs:*` items changed.

## Doubts about the filed text

None.

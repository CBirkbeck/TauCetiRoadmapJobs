# FIX-RT-PressureLawsAndTaggedPacketsPartVII~2

Both red-team passes of round 2 (`RT-PressureLawsAndTaggedPacketsPartVII~2a` and `~2b`) accepted the package. Neither raised a finding (no R or F item). Between them they raised three small corrections and one format note. Correction 2a/C01 is contained in 2b/C01, so the two are settled once below. I checked each item against the supplier sections at the heads of their open pull requests and against the filed text, and I applied all of them. No statement, hypothesis, constant, section id or Lean name changed.

## RT-PressureLawsAndTaggedPacketsPartVII~2a/C01, RT-PressureLawsAndTaggedPacketsPartVII~2b/C01 (small correction) — applied

Both reviewers are right. A knife (0 < η < t, t + η < 1, lo and hi) is defined in PressureLawsAndTaggedPacketsPartVI §2.7, read at the head of its open pull request. The statements of 1.2 ("a knife with t = 1/2", and in (d) "any knife"), 2.5(c) and 2.6(c), (d) take a knife as a hypothesis. Tied is defined in 1.1(a), and 2.5(c) assumes Tied(x, x, y). Prefix is defined in 3.8(a), and 4.11(c), (e) and 4.12(b), (c) conclude it.

Old → new:
- 1.2 *Needs:* "PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3 and 1.5" → "§§1.2, 1.3, 1.5 and 2.7".
- 2.5 *Needs:* "1.2, 1.3; … PressureLawsAndTaggedPacketsPartVI §§1.2 and 1.3" → "1.1, 1.2, 1.3; … §§1.2, 1.3 and 2.7".
- 2.6 *Needs:* gains PressureLawsAndTaggedPacketsPartVI §2.7.
- 4.11 *Needs:* "3.10" → "3.8, 3.10".
- 4.12 *Needs:* "4.11" → "3.8, 4.11".
- The Dependencies paragraphs of Layers 1, 2 and 4 now say the same.

Pattern. I checked every section's statement against its needs line, for this roadmap's own definitions (1.1 Tied and Near, 2.5 layers and Pure, 2.6 Row, 3.8 Prefix, 3.10 β, 4.11 prefix fuel) and for the supplier notions used by name. I did the check by hand, and a script listed the own ids each section mentions outside its needs line. Nothing else is missing:
- 1.1, 1.3, 1.4 and 2.7 already list PressureLawsAndTaggedPacketsPartVI §2.7.
- 2.6, 3.9 and 3.10 already list 1.1, 3.8 and 3.8 respectively.
- 4.12 takes β only in its route, and it does so through prefix fuel of 4.11(b), which lists 3.10.

The script found two other mentions, which are not needs:
- The Check of 1.3 ends with a forward remark on 2.5(a). 2.5 needs 1.3, so citing it from 1.3 would close a cycle.
- The Check of 2.7 explains why only powers of 2 occur by pointing to 2.5(c). 2.5 is reached through 2.6.

The new items are all earlier sections, or a supplier section the roadmap already cited, so the merge order and the edge count are unchanged.

## RT-PressureLawsAndTaggedPacketsPartVII~2a/C02 (small correction) — applied

The reviewer is right. PressureLawsAndTaggedPacketsPartVI, Conventions (bullet "Axes, lines and the spindle", at the head of its open pull request) fixes a set J of axes and a spindle ι ∈ J. Hardy ports, forms (1.5), the selector (2.7) and the selector move (3.12(c)) depend on that choice. Its clauses 1.5(f), 2.7(e) and 3.12(d) are the special case J = {0, …, 6}, ι = 6, so the clauses cited here hold for every choice. Filed (R2) names the spindle as axis 6 of the seven axes. Until now the README used the word "spindle" once, in a Check, without defining it.

Old → new (Conventions, Stages, points and ports, after its first sentence; new sentence): "The set J of axes on which stages carry their tripods, and the spindle ι ∈ J on which Hardy ports, forms and the selector depend, are those fixed in the Conventions of PressureLawsAndTaggedPacketsPartVI, whose cited sections hold for every such choice; the family uses J = {0, …, 6} with ι = 6."

Pattern. The letters J and ι occur nowhere else in the README or `Suggested.lean`, so they clash with nothing. The Check "Why t = 1/2" of 1.1 ("slope cuts on the spindle") now refers to a defined term.

## RT-PressureLawsAndTaggedPacketsPartVII~2b/N01 (format note) — applied

The note is right. Filed: "Part III §10 (layer structures at 2 and Local …)" and "Part IX §§10–11". The section ids at the open heads are as follows:
- PressureLawsAndTaggedPacketsPartIII has "### 4.10 Layer structures and Local". Its Definition (at 2) carries the strictness law that the clause strict of 2.5(a) abstracts.
- PressureLawsAndTaggedPacketsPartIX has "### 4.10 Supplies, upshots and the pieces of a lane" and "### 4.11 The lane transaction". 4.11 recalls prefix fuel of this roadmap's 4.11(b), with B_f = 1000(16C_f + W + 1) = 1000·β(C_f, W).

Old → new:
- "the layer structures at 2 of PressureLawsAndTaggedPacketsPartIII" → "… PressureLawsAndTaggedPacketsPartIII §4.10" (Conventions; Downstream consumers; Boundaries).
- "for the prefix of its perturbation gate" → "… (PressureLawsAndTaggedPacketsPartIX §§4.10 and 4.11)" (Downstream consumers).

The Summary's mention of PressureLawsAndTaggedPacketsPartIX stays without a section, since a Summary carries no locators. None of these sentences is a needs line. The dependency check shows no new edge or problem.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 1.2 needs PartVI §2.7 | 1.2 header "knife with t = 1/2"; 1.2(d) "any knife" | the knife (1/2, 0.1): 0 < 0.1 < 1/2 and 0.6 < 1, lo(1) + hi(1) = 0.4 + 0.6 = 1; both are the definitions of PartVI §2.7 (its "A knife is d = (t, η) with 0 < η < t and t + η < 1") | direct use; now listed |
| 2.5 needs 1.1 and PartVI §2.7 | 2.5(c) hypotheses "knife with t = 1/2", "Tied(x, x, y)" | Tied is 1.1(a) (s_p y = tie_(N,p)(x, x) for all large N at every point); the knife is PartVI §2.7 | direct uses; 1.1 is before 2.5, so no cycle |
| 2.6 needs PartVI §2.7 | 2.6(c) knife (1/2, η) with η ≤ 1/8; 2.6(d) | (1/2, 1/8): 0 < 1/8 < 1/2, 5/8 < 1 | direct use; now listed |
| 4.11 needs 3.8 | 4.11(c), (e) conclude Prefix(m, g, ϖ, t, …) | Prefix is 3.8(a) (track and specialize clauses); 3.8 is before 4.11 | direct use; now listed |
| 4.12 needs 3.8 | 4.12(b), (c) conclude Prefix(m, g_ε, ϖ, (1)_(i<L), …) | Prefix is 3.8(a); at ε = 1, g_ε = 32 | direct use; now listed |
| Conventions, J and ι | J = {0, …, 6}, ι = 6; any other J and ι ∈ J | PartVI Conventions: "J is a fixed set of axes … A spindle ι ∈ J is fixed"; the seven-axes clauses 1.5(f), 2.7(e), 3.12(d) say that (a)–(e), (a)–(d) and (c) "hold as stated" at J = {0, …, 6}, ι = 6, so the general clauses are stated for every J and ι | the sentence is true, and so is "whose cited sections hold for every such choice" |
| PartIII §4.10 citation | heading and Definition (at 2) at the open head | "### 4.10 Layer structures and Local"; strictness: x ∈ L_n and x² ∈ L_(2n+1) give x ∈ L_(n+1), the shape of the clause strict of 2.5(a) | the id names the cited text |
| PartIX §§4.10 and 4.11 citation | headings at the open head; 4.11 opening | "### 4.10 Supplies, upshots and the pieces of a lane", "### 4.11 The lane transaction"; B_f = 1000(16C_f + W + 1), and at C_f = 1, W = 0 this is 17000 = 1000·β(1, 0) | the ids name the lane of the perturbation gate, which takes 4.11(b)–(d) |

No statement, hypothesis or constant changed. No Check or worked example uses an object that changed, so nothing needed recomputing. The Check of 1.1 that names the spindle stays true: the band [lo, hi] is where PartVI §2.7(c) gives slope cuts on the lines of the axis ι.

## Checks

- **Elaboration.** I ran `lake env lean` on `packages/PressureLawsAndTaggedPacketsPartVII/Suggested.lean` from the content checkout. It exited 0 with no output. The file is unchanged: one import (`Mathlib.NumberTheory.NumberField.Basic`), the module docstring and an empty namespace. It has no `TauCeti.*` import.
- **Signatures.** The file declares nothing, so there is nothing to compare with `#check @`. Its docstring names the four headlines as not statable at the pins: 1.3, 2.7, 3.9(c) and 4.12(b)/(c). None of them changed.
- **Dependency check** (command of the brief):
  ```
  depcheck: 110 roadmaps, 504 edges, 0 problem(s)
  ```
  There is no UPWARD, CYCLE or `moved:` line.
- **Section check** (command of the brief):
  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead); PressureLawsAndTaggedPackets (#7656 at 4300cfd)
  sections: 0 finding(s) against 14af52f3e018 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```
- **Full gate on a scratch copy** (README, `Suggested.lean`, `metadata.toml`):
  ```
  gate PressureLawsAndTaggedPacketsPartVII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  ```
  `git=1` fails only because the scratch copy is not a git repository.

## For the maintainer

- **Names.** No section id, layer id, clause letter or Lean name changed. The ids that PressureLawsAndTaggedPacketsPartIX cites (2.5(b), 3.8(a), 3.10, 4.11(b)–(d)) keep their subjects.
- **Edges.** The new needs items point to this roadmap's earlier sections (1.1, 3.8) or to PressureLawsAndTaggedPacketsPartVI §2.7, which the roadmap already cited. The merge order is unaffected.
- **Plan and additions.** `design/plan.json` is unchanged and declares no gaps. `additions.json` stays `{"additions": []}`.
- **Sources.** No source was fetched and no key was added. `sources.toml` and `metadata.toml` are unchanged. No `needs-references.toml` was written.
- **Ownership.** No construction was added, so ownership against the open pull requests stands as the package report gives it.
- **Suspicious text.** None in either review.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Preamble, (R2) (the spindle as axis 6 of the seven axes) | Conventions, Stages, points and ports | reworded: J and ι are those that PressureLawsAndTaggedPacketsPartVI fixes, and the family uses J = {0, …, 6}, ι = 6 (2a/C02) |
| Preamble, Owned elsewhere: "Part III §10" | Conventions (Words with other meanings); Downstream consumers; Scope and ownership (Boundaries) | same: cited as PressureLawsAndTaggedPacketsPartIII §4.10, the id that section has at its head (2b/N01) |
| Why it matters: "Part IX §§10–11" | Downstream consumers | same: cited as PressureLawsAndTaggedPacketsPartIX §§4.10 and 4.11 (2b/N01) |
| §2 | 1.2 | same; the needs line gains PressureLawsAndTaggedPacketsPartVI §2.7 |
| §5 | 2.5 | same; the needs line gains 1.1 and PressureLawsAndTaggedPacketsPartVI §2.7 |
| §6 | 2.6 | same; the needs line gains PressureLawsAndTaggedPacketsPartVI §2.7 |
| §11 | 4.11 | same; the needs line gains 3.8 |
| §12 | 4.12 | same; the needs line gains 3.8 |

## Beyond the filed text

- The Conventions sentence on the set of axes and the spindle. It rests on the Conventions of PressureLawsAndTaggedPacketsPartVI, which I read at its head.
- The needs items 1.1 (in 2.5), 3.8 (in 4.11 and 4.12) and PressureLawsAndTaggedPacketsPartVI §2.7 (in 1.2, 2.5 and 2.6).

## Doubts about the filed text

None.

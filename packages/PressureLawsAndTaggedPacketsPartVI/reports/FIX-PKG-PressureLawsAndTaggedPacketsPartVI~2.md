# FIX-PKG-PressureLawsAndTaggedPacketsPartVI~2

This round repairs the package of PressureLawsAndTaggedPacketsPartVI after the review REV-PKG-PressureLawsAndTaggedPacketsPartVI (head 58cfae5). The review raised one finding (F01, P2), two small corrections (C01, C02) and two format notes (N01, N02). Its finding list numbers the finding F01, and its citation table calls the same finding R01; they are one finding, settled once below.

- F01 is not actionable in this package. The review itself says the signed form cannot pass before Part V has a content pull request, and it lists that sequencing for the human reviewers.
- C01, C02, N01 and N02 are applied. None is disputed.

Files changed:
- `packages/PressureLawsAndTaggedPacketsPartVI/README.md`: the Summary, the Conventions bullets "Numbering" and "Axes, lines and the spindle", one Check of 1.4, the opening of 3.11, one bullet of the Scope, and the §4.8(b) contract.
- `packages/PressureLawsAndTaggedPacketsPartVI/Suggested.lean`: one sentence of the module docstring. It still declares nothing.

`metadata.toml`, `sources.toml`, `additions.json` (`{"additions": []}`) and `design/plan.json` (its `gaps` list is empty) are unchanged. No `*Needs:*` line and no Dependencies paragraph changed.

## F01 (P2) — not actionable in this package: signing the Part V citations needs PressureLawsAndTaggedPacketsPartV to be a roadmap the section check can read (on main or in a content pull request), which is that roadmap's package and submission, a step of the board's sequencing outside this folder

The facts the finding states are true. I do not dispute them.
- The sixteen citations of Part V on the `*Needs:*` lines of 1.1–1.6, 2.7, 2.8 and 3.9–3.13, and the sixteen in the Dependencies paragraphs, are written bare (`PressureLawsAndTaggedPacketsPartV 2.3`).
- The section check, run against the content checkout at 09708d4, reads no edge from them.

**The signed form gives sixteen blocking defects.** I made a scratch copy of the README in which the only change is the sign: 32 substitutions, 16 on the `*Needs:*` lines and 16 in the Dependencies paragraphs. `gate --sections` on that copy reports `sections: 16 finding(s)`. Every one has the form `UNRESOLVED: …/README.md:<line>: PressureLawsAndTaggedPacketsPartV §2.3: no roadmap has that name` (lines 76, 103, 140, 171, 209, 231, 287, 325 for §2.3; 367, 398, 422, 453, 480 for §2.4; 422, 453 for §4.8; 480 for §2.3). The brief makes an `UNRESOLVED:` line a defect of the README. The review's "smallest change" would therefore replace an edge the check cannot read now with sixteen defects that block the gate.

**Why no edit of this folder settles it.**
- PressureLawsAndTaggedPacketsPartV is an accepted design on the board. It is listed directly above this roadmap in the merge order (lines 63 and 64 of the order this job was given).
- It has no package, no content pull request and no folder on main. `roadmaps list` shows the family's content pull requests as PressureLawsAndTaggedPackets (#7656), PartIX, PartXI and PartXII only. `packages/PressureLawsAndTaggedPacketsPartV/` holds `design/` and no README of its own.
- The citations can be signed and resolved only once Part V reaches main or a content pull request. That is Part V's package and submission, not anything this package can do.
- Restating Part V's stages, games and modes here would plan that roadmap a second time, which the principles forbid. The review does not ask for it.

**The bare form loses no edge wherever Part V can be read.** This is the state in which the schedule matters: this roadmap reaches main only after Part V. I tested it on a scratch clone of the content repository at 09708d4 with three READMEs added:
- Part V's accepted design README as `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md`;
- the base PressureLawsAndTaggedPackets at the head of #7656;
- this README.

On that clone I read the stated edges of this roadmap's units with the content repository's own reader (`gen_goals.Closure(...).stated_edges`):
- The bare README gives 51 stated edges. Sixteen go to Part V: 1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 2.7, 2.8 → 2.3; 3.9, 3.10 → 2.4; 3.11, 3.12 → 2.4 and 4.8; 3.13 → 2.3 and 2.4. These are exactly the sixteen the review lists.
- The signed README gives the identical list: 51 = 51, the same pairs.
- Neither form has an unresolved reference or a held unit, and neither has a false internal edge. Every bare citation is the full roadmap name before a single id; this roadmap has no section 2.3, 2.4 or 4.8.
- `check_sections.py --roadmap PressureLawsAndTaggedPacketsPartVI` on that clone, with the README of this round, reports `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`.

So the case the finding names, "3.9 could be scheduled before the games of Part V §2.4 exist", cannot arise from the README as it stands. Restoring the sign is one mechanical substitution once Part V can be read, because each bare citation has the name directly before one id. Prose citations of Part V already carry `§`.

The dependency check keeps Part V as a supplier in either form: `depcheck: … 0 problem(s)`, with no UPWARD or CYCLE line.

## Small corrections and format notes (all applied)

- **C01.** In the Conventions bullet "Axes, lines and the spindle", the citation PressureLawsAndTaggedPacketsPartV §2.3(c) now closes the clauses that section defines: lines, −l and compatible lines. These were checked against Part V's design, 2.3(c), which defines lines, −l, compatibility and tilts, and nothing named turn, base or forks. turn(l, u), base(α) and "l forks m" follow in a sentence of their own with no citation. The Scope's owned bullet for 1.4 now begins "turn(l, u), base(α) and the relation "l forks m" of lines (Conventions)".
  - Pattern search: every other "(PressureLawsAndTaggedPacketsPartV §2.3(…))" in the README was compared with the clause it closes. §2.3(a) covers tripods on J; §2.3(b) covers cut_n(c), below, ceilings and the horizontal normal; §2.3(d) covers stages and the slice deciding c; §2.3(e) covers cap, hues and Mark. All are correct. The §2.3(a)–(c) contract already lists only lines, −l, compatible lines and tilts.
- **C02.** The paragraph *Modes of a field* of 3.11 now states, for a field K, O_K (the integral closure of ℤ, Mathlib `NumberField.RingOfIntegers`), O_K[1/2], the modes, and four clauses: admissible values, active embeddings, Digits(z, H, D, w, S) with its three conditions, and "z digitizes at (H, D)". It then says that for a number field these are the definitions of PressureLawsAndTaggedPacketsPartV §4.8(b), that OAI26lib states them for every field, and that the statement belongs with that section. Part V's clause was read at its accepted design (board main). The new clauses follow its conditions one for one, with "number field" replaced by "field".
  - Pattern repair: the Summary, the Scope bullet, the §4.8(b) contract ("3.11 states the definitions") and the docstring of `Suggested.lean` said that 3.11 "reads" Part V's clauses. They now say that 3.11 states them for every field, and that they are Part V's for a number field. The bit-signal sentence keeps its citation of PressureLawsAndTaggedPacketsPartV §4.8(b), now "for a number field".
  - 3.11 keeps PressureLawsAndTaggedPacketsPartV 4.8 on its `*Needs:*` line, because its identification with Part V's definitions for a number field is what 3.12(a) uses with DigitSupply.
- **N01.** The "Numbering" bullet now gives the rule and says what the added clauses state: 1.5(f), 2.7(e), 2.8(d), 3.10(b) and 3.12(d) are the seven-axes case, and 3.12(b′) and 3.13(b′) are the cut and the reading for every g ≥ 1. The narration "Clauses added beside the cited ones …; 1.5(c) states its bound a ≤ r beside a ≥ 0; 3.11 names Bound" is gone. Those facts stand in 1.5(c) and 3.11 themselves.
- **N02.** The Check "A box needs a ≤ b" of 1.4 now exhibits the element at which the wrong-order clause fails.
  - Take b < c < a, r > 0 and x ≠ 0 of rate r in Mark(l, c·r) ∩ Mark(−l, −c·r). By the two cut laws of 1.3(e), high(l, b)x = x and high(l, a)x = 0, so box(l, a, b)x = −x ≠ 0.
  - The wrong-order clause puts −x in Mark(l, a·r) ∩ Mark(−l, −b·r) = {0}.
  - The clause as stated puts x and −x in Mark(l, b·r) ∩ Mark(−l, −a·r).
  - The Check says that such an x exists wherever a stage has an element of slope exactly c, and that the point stage of the Examples cannot tell the two versions apart, because no element there has positive rate.

## Checks

**Elaboration.** `lake env lean` on `packages/PressureLawsAndTaggedPacketsPartVI/Suggested.lean` (given by its absolute path), run from the content checkout, exits 0 with no message. The file declares nothing, so the `#check @name` binder check is vacuous: there is no declaration to compare with the README. Only the docstring changed this round.

**Dependency check** (`gate --depcheck … --movable`):

```
depcheck: 99 roadmaps, 421 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line; the order given to this job already lists this roadmap right after PressureLawsAndTaggedPacketsPartV. The totals move with the live index of open pull requests. On one run of the index, the README of this round and the README at 58cfae5, run back to back, both gave `95 roadmaps, 405 edges, 0 problem(s)`.

**Section check** (`gate --sections`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against 09708d47dc4f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Full gate** (scratch clone of content at 09708d4, with README.md, Suggested.lean and metadata.toml copied into `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVI/`, `--base` that commit):

```
gate PressureLawsAndTaggedPacketsPartVI: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
```

**Citations** (`roadmaps resolve`): one lead, the same as before, "PressureLawsAndTaggedPacketsPartV §2.3: no roadmap PressureLawsAndTaggedPacketsPartV on main or in an open pull request" (README line 39). The section exists in Part V's accepted design (`packages/PressureLawsAndTaggedPacketsPartV/design/README.md`, heading "2.3 Tripods, normals and stages"), as do 2.3(c) and 4.8(b), which this round cites anew. No Lean name was found missing.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions (axes, lines) | PressureLawsAndTaggedPacketsPartV §2.3(a) | yes (accepted design, board main) | yes: a tripods datum on a set J of axes, rays ray(i, r), r ∈ {0, 1, 2} | unchanged |
| Conventions (axes, lines) | PressureLawsAndTaggedPacketsPartV §2.3(c) | yes | yes: lines l = (i, r, s) with r ≠ s, −l = (i, s, r), compatible if l = ±m or the axes differ; nothing more is attributed to it now (C01) | prose |
| 3.11 | PressureLawsAndTaggedPacketsPartV 2.4 | yes | yes: signals Ω → K, integer signals of size w ("Let K be a field") | *Needs:*, bare form (F01) |
| 3.11 | PressureLawsAndTaggedPacketsPartV 4.8 | yes | yes, for a number field: modes, admissible values (O_K, O_K[1/2]), active embeddings, Digits with its three conditions, digitizes. 3.11 states the same clauses for every field and cites this section for the number-field case | *Needs:*, bare form (F01) |
| 3.11 (prose) | PressureLawsAndTaggedPacketsPartV §4.8(b) | yes | as above | |
| Scope, contracts | PressureLawsAndTaggedPacketsPartV §4.8(b), §§2.3(a)–(c) | yes | as above | not needs |

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: turn, base | north(u) = turn(base(ι), u) | turn((ι; 0, 1), false) = (ι; 0, 1), turn((ι; 0, 1), true) = (ι; 1, 0), as in the 2.7 Check "The lines, computed" | consistent | citation moved only |
| Conventions: forks | l = (α; 0, 1), m = (α; 0, 2) | same axis, first ray 0 for both: l forks m; −l = (α; 1, 0) and −m = (α; 2, 0) differ in first ray, as the 1.1 Check "Forks give one site" uses | consistent | none |
| 1.4 Check, box order | b = 1, c = 2, a = 3, r = 1 | high(l, 1)x = x (1 < 2); high(l, 3)x = 0 (−(−2) = 2 < 3); box(l, 3, 1)x = −x. Wrong order: Mark(l, 3) ∩ Mark(−l, −1), clash sum 3 − 1 = 2 > 0, so {0} ∌ −x. As stated: Mark(l, 2) ⊆ Mark(l, 1) (1 ≤ 2) and Mark(−l, −2) ⊆ Mark(−l, −3) (−3 ≤ −2), so x and −x lie in Mark(l, 1) ∩ Mark(−l, −3). In coordinates (k₁, k₂) = (1, −2): t·k₁ + k₂ = −1 ≤ 0 at t = 1 (kept), 1 > 0 at t = 3 (cut) | the wrong version fails, the stated one holds | Check rewritten |
| 1.4 Check, the point stage | the point stage | every nonzero element has rate 0, so no x with r > 0 exists | the Check's last sentence is right | written |
| 3.11 modes: ℚ | 3/4, 1/3, 1/2 | 4·(3/4) = 3 ∈ ℤ, so admissible in focus, not in wide (Part V's Check); 2^n/3 ∉ ℤ for every n, so neither; 2·(1/2) = 1, so 1/2 is admissible in focus(σ) only | agrees with Part V 4.8(b) and with the 3.11 Check "Modes differ" | written |
| 3.11 modes: 𝔽_p(T) | wide mode, finite S | Arch K = ∅ (char ℂ = 0); O_K = the elements integral over 𝔽_p = 𝔽_p; Digits: I = S ∩ 𝔽_p, b_s = indicator of s, c_s = s, κ_s = log #I, Σ e^(−κ) = 1, representation Σ_s s·1_(x=s) = x, third condition vacuous | the wide mode digitizes at every (H, D) | none |
| 3.11 modes: char 2 | O_K[1/2] | 2 = 0, so 2·x = 0 ∈ O_K and O_K[1/2] = K; Arch K = ∅, so focus(σ) does not occur | as the paragraph says | none |
| 3.11 Digits: S = ∅ | any H, D, w | the empty family: Σ e^(−κ) = 0 ≤ 1, Σ abs(σ′(c))e^(Hκ) = 0 ≤ e^(D+w), representation vacuous | Digits exist | none |
| 3.11 Check "A digit expansion" | wide mode, S = {0, 1, 2, 3}, w = log 3 | b_0 + 2b_1: 0 ↦ 0, 1 ↦ 1, 2 ↦ 2, 3 ↦ 1 + 2 = 3; Σ e^(−κ) = 1/2 + 1/2 = 1; 1·2^H + 2·2^H = 3·2^H ≤ 3e^D iff D ≥ H log 2 | the Check holds under the clauses as written | none |
| 3.11 (b) expansion route | S = range of x | each x(ω) ∈ S is admissible with abs(σ′(x(ω))) ≤ e^a at the active σ′, so the first condition of Digits gives Σ c_i b_i(x(ω)) = x(ω) | the route matches the written clause | none |
| 3.12 Fuel, (a) | DigitSupply at H = 10⁶ | Part V's "digitizes" for a Galois totally complex number field = 3.11's for that field; C = 10⁶ + D₀ | consistent | none |

## Beyond the filed text

Nothing is added beyond the filed text that the earlier package did not already have. C02 writes out, in 3.11, definitions that filed §11 takes from "Part V §8(b)" for "a field K". They are carried as before: cited from PressureLawsAndTaggedPacketsPartV §4.8(b) for a number field, and stated for every field as the filed "Let K be a field" needs.

## For the maintainer

- PressureLawsAndTaggedPacketsPartV's package should state 4.8(b) for every field, as OAI26lib's Sharp/Zoom.lean does. That is the question the review puts to the author, and 3.11 says the statement belongs there. The paragraph of 3.11 can then become a plain citation.
- When Part V reaches main or a content pull request, the 32 bare citations of Part V on the `*Needs:*` lines and in the Dependencies paragraphs should take the sign (`PressureLawsAndTaggedPacketsPartV §2.3`). No id was renamed and no name that other roadmaps cite changed.
- Ownership against open pull requests: unchanged from the package. The only other texts that use these objects are Part V's design and Part IX's package, and this round moves no ownership except turn, base and forks, which were already this roadmap's (filed Notation) and are now listed as such.

## Filed text

| Filed section | Where | Verdict |
| --- | --- | --- |
| Preamble (Notation: turn, base, forks, lines) | Conventions, "Axes, lines and the spindle"; Scope | reworded: the citation of Part V's lines (filed "Part V §3") now closes only the clauses PressureLawsAndTaggedPacketsPartV §2.3(c) defines; turn, base and forks, which the filed Notation defines, are stated as this roadmap's (C01) |
| §4 Lines, boxes, slopes and matching | 1.4 | reworded (the statements are unchanged; one Check rewritten, N02) |
| §11 Widths and digits | 3.11 | reworded: modes and Digits, filed as cited from "Part V §8(b)" for a field K, are written out for every field. The citation is carried as PressureLawsAndTaggedPacketsPartV §4.8(b) for a number field, in the paragraph, in the bit-signal sentence and on the *Needs:* line (C02) |

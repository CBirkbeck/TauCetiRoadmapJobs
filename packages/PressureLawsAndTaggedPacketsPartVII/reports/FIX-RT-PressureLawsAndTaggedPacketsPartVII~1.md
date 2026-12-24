# FIX-RT-PressureLawsAndTaggedPacketsPartVII~1

Both first-round red-team passes (`RT-PressureLawsAndTaggedPacketsPartVII~1a` and `~1b`) accepted the package. Neither raised a finding (no R or F item). Between them they raised four small corrections and two format notes. One correction appears in both reviews (the Hartley locator), so it is settled once below. I checked every item against the supplier at its open head, the manuscript and the library file before applying it. All six are true, and all are applied. Neither review's `## For the human reviewers` section changes anything here.

## RT-PressureLawsAndTaggedPacketsPartVII~1a/C01 (small correction) — applied

The reviewer is right. PressureLawsAndTaggedPacketsPartV §2.3(e), read at the head of its open pull request, defines *positive* (x ∈ Ge(0)), *point* ((i, r) with r > 0 and slice i at rate r) and *hue* (an All ideal port). Section 2.6 uses all three directly: (a) quantifies over hues, (d) asks every u_m to be positive, and the route of (d) takes a point o. The route of 1.4 equates slices "at every point p". Neither needs line listed §2.3.

Old → new:
- 1.4 *Needs:* "PressureLawsAndTaggedPacketsPartV §2.4" → "PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4".
- 2.6 *Needs:* gains "PressureLawsAndTaggedPacketsPartV §2.3".
- The Dependencies paragraphs of Layers 1 and 2 changed in the same way.

Pattern: I checked every section's needs line against the §2.3 notions its statement and route use directly. 2.7 had the same gap, because its route uses that every e(u_m) is positive. Its needs line and its Dependencies sentence now read "PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4". Sections 1.1–1.3, 2.5, 3.8 and 3.9 already list §2.3. Sections 3.10, 4.11 and 4.12 use hues and points only through Prefix (3.8) and watches (§2.4), so they are unchanged. No new roadmap edge arises: the roadmap already depended on PressureLawsAndTaggedPacketsPartV §2.3.

## RT-PressureLawsAndTaggedPacketsPartVII~1a/C02, RT-PressureLawsAndTaggedPacketsPartVII~1b/C01 (small correction) — applied

Both reviewers are right. I read the file at commit 25d68c0 through the sources service, using a scratch manifest so that the package manifest gains no second key. It is lean/OAI/NumberTheory/RankCircuits/Analytic/Hartley.lean. `abs_har_le` is at OAI26lib (RankCircuits/Analytic/Hartley.lean) line 58 and `norm_le_har` at line 64. Nothing of that name lies under Sharp/Gate.

Old → new:
- Conventions, Sources and status: "paths under lean/OAI/NumberTheory/RankCircuits/Sharp/Gate (written Gate/) followed by declaration names" → "… (written Gate/), and, for the two Hartley bounds of 4.12, under lean/OAI/NumberTheory/RankCircuits (written RankCircuits/), followed by declaration names".
- 4.12, Locators: "OAI26lib Analytic/Hartley.lean" → "OAI26lib RankCircuits/Analytic/Hartley.lean".

Pattern: every other OAI26lib locator of the README (lines for 1.1–4.12) is a Gate/ path. The References entry and the `sources.toml` locator already name RankCircuits/Analytic/Hartley.lean.

## RT-PressureLawsAndTaggedPacketsPartVII~1a/N01 (format note) — applied

The note is right and the clause makes the text clearer. I checked every use of z in the README:
- a mode in the Conventions (Width, Fuel, Bound), 1.4, 2.7, 3.10(b) and the supplier contracts;
- a real centre of a window in 2.6, including its route and Check;
- an element in 1.1–1.3 (Tied(x, y, z)) and in the route and Check of 4.12 (z ∈ O_K).

3.8, which the note names, does not use z: its centre is log r_o − log L.

Old → new (Conventions, Words with other meanings, appended): "The letter z names a mode in Width(z, ·, ·), Fuel(z, ·) and Bound(z, ·, ·) (1.4, 2.7, 3.10), a real number, the centre of a window, in Window_T(·, z, ·, ·) (2.6), and an element elsewhere (1.1–1.3, 4.12)."

## RT-PressureLawsAndTaggedPacketsPartVII~1b/C02 (small correction) — applied

The reviewer is right, and a more exact locator exists. The manuscript gives the encoding of the initial digits of 3.6.8 on L = P^j inputs the name "the prefix" in Definition 3.128, "Encoding the initial digits", in 3.6.9 on printed p. 262 (OAI26RHE line 13389; the running head at line 13366 reads 262). It goes on to use the word in that sense in 3.6.9–3.6.16 (OAI26RHE lines 13402, 13420, 13491, 14198).

Old → new (3.8, Locators): "The word prefix is the library's, for the part of an encoded output that carries the initial digits." → "The word prefix is the manuscript's and the library's, for the part of an encoded output that carries the initial digits: the manuscript gives that name to its encoding of the initial digits of L = P^j inputs (OAI26RHE, Definition 3.128, p. 262)."

The References entry for OAI26RHE and the `sources.toml` locator of OAI26RHE gain "3.6.9, Definition 3.128 (p. 262)". Pattern: no other sentence of the README credits a term of the manuscript to the library alone. The Words with other meanings bullet only separates the prefix relation from other prefix codes.

## RT-PressureLawsAndTaggedPacketsPartVII~1b/N01 (format note) — applied

The note is right. By 1.2(d) with a = b = 2, a linear law would ask s_p(2z) = s_p(4z), that is 2·s_p z = 0. This forces s_p z = 0 exactly when 2 is invertible in K. In characteristic 2 both sides are 0 and the Check would test nothing. So "other than 2" is the exact range.

Old → new (1.2, Checks): "Over a field of characteristic 0" → "Over a field of characteristic other than 2".

Pattern: no other Check states a characteristic. The Check of 2.5 ("Twice pins the prime 2") works in ℤ₂ and ℤ₃, not over K.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 1.2 Check, characteristic other than 2 | K of characteristic 0, 3 and 2; s_p z = 1 | char 0: s_p(2z) − s_p(4z) = −2 ≠ 0. char 3: −2 = 1 ≠ 0, and 4z = z, so the linear law asks 2 = 1, false. char 2: 2z = 4z = 0, so both laws read Tied(0, 0, 0) and agree | the Check separates the two laws exactly in characteristic other than 2 |
| 1.4 needs line with PartV §2.3 | route of 1.4, "every point p" | a point is (i, r) with r > 0 and slice i at rate r (PartV §2.3(e)); the slices s_p e(q) are compared at each such p | §2.3 is a direct need; section check 0 findings |
| 2.6 needs line with PartV §2.3 | (a) specialize; (d) positivity; route of (d) | hue = All ideal port; positive = Ge(0); point o with abs(log r_o − (z + log 2L)) ≤ ε − 8ηL | three direct uses, all in §2.3(e) |
| 2.7 needs line with PartV §2.3 | route, step from L to 2L | e(u_m) ∈ Ge(0), from the watch values being positive (PartV §2.4(a)), which is the hypothesis "every u_m positive" of 2.6(d) | direct use of "positive" |
| Library path, 4.12 | the Conventions' two prefixes read as written | Gate/Lane.lean = lean/OAI/NumberTheory/RankCircuits/Sharp/Gate/Lane.lean; RankCircuits/Analytic/Hartley.lean = lean/OAI/NumberTheory/RankCircuits/Analytic/Hartley.lean, holding abs_har_le (line 58) and norm_le_har (line 64) | both resolve to existing files at 25d68c0 |
| Prefix as the manuscript's word | OAI26RHE Definition 3.128; 3.6.8 itself | Definition 3.128 names the encoding of 3.6.8 on L = P^j inputs "the prefix" (p. 262); 3.6.8, "Encoding the initial digits" (pp. 259–260), describes the encoding without naming it | the new sentence is true, with the locator where the name is given |
| The letter z | every occurrence | mode: Conventions, 1.4, 2.7, 3.10(b), contracts; real: 2.6 (centre z, z + log L, z + log 2L); element: 1.1(a), 1.2, 1.3, 4.12 route and Check | the clause lists each use |

No statement, hypothesis, constant or Lean name changed. No Check or worked example uses an object that changed, so there is nothing to recompute beyond the 1.2 Check above.

## Checks

- **Elaboration.** `lake env lean packages/PressureLawsAndTaggedPacketsPartVII/Suggested.lean`, run from the content checkout, exited 0 with no output. The file is unchanged: one import (`Mathlib.NumberTheory.NumberField.Basic`), the module docstring and an empty namespace. No `TauCeti.*` import is used.
- **Signatures.** The file declares nothing, so there is no `#check @` comparison to make. Its docstring names the four headlines (1.3, 2.7, 3.9(c), 4.12(b)/(c)) as not statable at the pins. None of them changed this round.
- **Dependency check** (command of the brief):
  ```
  depcheck: 110 roadmaps, 504 edges, 0 problem(s)
  ```
  There is no UPWARD, CYCLE or `moved:` line.
- **Section check** (command of the brief):
  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartV (#8425 at 89e6608); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead); PressureLawsAndTaggedPackets (#7656 at 4300cfd)
  sections: 0 finding(s) against 14af52f3e018 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```
- **Full gate on a scratch copy** (README, `Suggested.lean`, `metadata.toml`):
  ```
  gate PressureLawsAndTaggedPacketsPartVII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  ```
  `git=1` fails only because the scratch copy is not a git repository.

## For the maintainer

- **Names.** No section id, layer id, clause letter or Lean name changed. The ids other parts of the family cite (PressureLawsAndTaggedPacketsPartIX cites 2.5(b), 3.8(a), 3.10 and 4.11) keep their subjects.
- **Edges.** The new needs-line items all point to PressureLawsAndTaggedPacketsPartV §2.3, which the roadmap already cited. The merge order is unaffected.
- **Plan and additions.** `design/plan.json` is unchanged (it declares no gaps). `additions.json` stays `{"additions": []}`.
- **Sources.** No new key. The OAI26RHE locator gains Definition 3.128 (p. 262). The Hartley file was read under a temporary key in a scratch manifest, which is not part of the package. No `needs-references.toml` was written.
- **Ownership.** No construction was added, so ownership against the open pull requests is as the package report gives it.
- **Suspicious text.** None in either review.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Notation and conventions | Conventions (Words with other meanings) | reworded: a clause on the letter z added (1a/N01); no filed convention changed |
| Known sources (library locators) | Conventions (Sources and status); 4.12, Locators | reworded: the filed "Analytic/Hartley.lean" is now written RankCircuits/Analytic/Hartley.lean, and the Conventions name that prefix (1a/C02, 1b/C01) |
| §2(a)–(d) | 1.2(a)–(d) | same; only the roadmap's own Check changed (characteristic other than 2), and the filed text has no such Check |
| §4 | 1.4 | same; the needs line gains PressureLawsAndTaggedPacketsPartV §2.3 |
| §6(a)–(d) | 2.6(a)–(d) | same; the needs line gains PressureLawsAndTaggedPacketsPartV §2.3 |
| §7 | 2.7 | same; the needs line gains PressureLawsAndTaggedPacketsPartV §2.3 |
| Classification of §8 | 3.8, Locators | corrected: RT-PressureLawsAndTaggedPacketsPartVII~1b/C02. Filed: "The word prefix is the library's, for the part of an encoded output that carries the initial digits". New: "the manuscript's and the library's", with OAI26RHE Definition 3.128, p. 262 |

## Beyond the filed text

- The clause on the three uses of the letter z (Conventions).
- The locator OAI26RHE, Definition 3.128, p. 262, which I opened, for the manuscript's use of the word prefix.

## Doubts about the filed text

None.

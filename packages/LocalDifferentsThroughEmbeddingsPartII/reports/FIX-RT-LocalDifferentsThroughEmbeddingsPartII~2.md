# FIX-RT-LocalDifferentsThroughEmbeddingsPartII~2

This round repairs red-team round 2. Both passes (`RT-LocalDifferentsThroughEmbeddingsPartII~2a`, `~2b`) were accepted with no finding (no R or F item). Each raised one format note, and both notes are applied.

Files edited:
- `packages/LocalDifferentsThroughEmbeddingsPartII/README.md`: wording, six lines;
- `Suggested.lean`: the module docstring only.

Unchanged: `design/plan.json`, `additions.json`, the unit `additions/normalised-differents-perfect-residue.md`, `metadata.toml` and `sources.toml`. No statement, hypothesis, Lean declaration or citation target changed.

## RT-LocalDifferentsThroughEmbeddingsPartII~2a/N01 (format note) — applied

Change. Summary: "receives a section on normalized differents" → "gives … the normalized differents". "that this roadmap adds at the end of" (Conventions) → "at the end of". "which this roadmap adds to that roadmap as §4a.4" (Scope) → "cited as (A2) (§4a.4)". "This roadmap adds the section §4a.4 …" (contract) → "§4a.4 … is cited as (A2)".

Evidence and pattern. The note is right. Once the unit stands in RamificationOfCompleteDiscretelyValuedFields, "this roadmap adds" narrates a past act. Citing §4a.4 like any other supplier section is the form the brief asks for ("Cite it from this roadmap as `<Supplier> §<id>`"). A section check outside the needs lines accepts that form: the Dependencies paragraph already cites §4a.4, and the check passes.

I searched the whole package for the same construction ("adds", "receives"). Two more places used it, and both are repaired:
- **Needs lines of 1.2 and 1.3** (README lines 183 and 220). The parenthesis "(its section on normalized differents of finite separable extensions, which this roadmap adds at the end of that layer)" becomes "(its section on normalized differents of finite separable extensions)". The layer-and-title form stays: the signed id `RamificationOfCompleteDiscretelyValuedFields §4a.4` on a needs line gives `UNRESOLVED: … §4a.4: not in the README`, because the section overlay applies no package addition. Round 1 showed this, and it is the reason the reviewer accepts. The Conventions sentence that says a needs line names §4a.4 by its layer and title is kept.
- **Module docstring of `Suggested.lean`.** "the section RamificationOfCompleteDiscretelyValuedFields §4a.4 that the roadmap adds stay README targets" becomes "the normalized differents the routes use are RamificationOfCompleteDiscretelyValuedFields §4a.4, which the README cites".

The other occurrence of "adds", in the "Already in the libraries" bullet ("(A2)(iv) … adds the subadditivity for composita"), compares two statements and narrates nothing. It stays as written.

## RT-LocalDifferentsThroughEmbeddingsPartII~2b/N01 (format note) — applied

Change. Conventions bullet "Citations of other roadmaps": "(its filed §6 is PressureLawsAndTaggedPacketsPartIII §3.6)" → "(its §6 in the family's numbering is PressureLawsAndTaggedPacketsPartIII §3.6)".

Evidence. PressureLawsAndTaggedPacketsPartIII, read at the head of its open pull request, has the table row "§§6–8 | 3.6–3.8" in its Conventions. It also says that a citation "§n" of that roadmap in the other parts of the family means its section with minor id n. So §6 in the family's numbering is its §3.6. The phrase "the family's numbering" is the one this same bullet already uses for LocalDifferentsThroughEmbeddings. I took the wording a little closer to the bullet's own phrasing than the reviewer's suggestion; the content is the same. Nothing else in the README or the unit uses "filed".

## Adversarial pass (sentences changed)

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Summary: RamificationOfCompleteDiscretelyValuedFields gives the normalized differents (towers, bounds, composita, the last break, displacements for nested subgroups) | The unit 4a.4, clauses (i)–(vi), on ℚ_2 ⊆ ℚ_2(√2) ⊆ ℚ_2(ζ_8) | (i) 2/4 + 3/2 = 2 = ν(ℚ_2(ζ_8)/ℚ_2); (iii) r = 2: 1/4 ≤ 1/2 ≤ 1/4 + 1; (iv) composita, U = {1,7}, {1,5}: 2 ≤ 3/2 + 1; (v) j = 3, g = 5: 2 ≤ 2·(3/2); (vi) U = 1 ⊆ U′ = {1,7}, σ = 5: 6 = 4 + 2 | each item of the parenthesis is a clause of the unit, stated there | wording only |
| Conventions: PressureLawsAndTaggedPacketsPartIII §6 in the family's numbering is its §3.6 | Its Conventions table and the sentence after it | §§6–8 ↦ 3.6–3.8, so 6 ↦ 3.6; clauses (c) and (d′), which 1.2 cites, are in its §3.6 | holds | wording only |
| Conventions, Scope, contract: (A2) is RamificationOfCompleteDiscretelyValuedFields §4a.4, at the end of Layer 4a, in that layer's setting | `additions.json` (id 4a.4, layer "Layer 4a: the absolute upper filtration over a perfect residue field"); supplier on main: Layer 4a ends at 4a.3 | next free id 4a.4; the setting of Layer 4a (perfect residue field, finite subextensions of a fixed separable closure) is the unit's hypothesis | holds | wording only |
| Needs lines of 1.2 and 1.3: RamificationOfCompleteDiscretelyValuedFields Layer 4a (its section on normalized differents of finite separable extensions) | Dependencies paragraph (§4a.4 signed for 1.1 Checks, 1.2 and 1.3); `gate --depcheck` before and after | 1028 edges with the original README, 1028 after the edit | the supplier edge is unchanged | wording only |
| Docstring of `Suggested.lean` | Declarations unchanged; elaboration | 9 `sorry` warnings, no error, the same lines as round 1 | holds | wording only |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | RamificationOfCompleteDiscretelyValuedFields Layer 4a (its section on normalized differents of finite separable extensions) | the unit §4a.4 of this package. On main, Layer 4a ends at 4a.3 | yes: (i)–(vi) cover (a)–(h), as both passes checked | only the parenthesis was reworded |
| 1.3 | RamificationOfCompleteDiscretelyValuedFields Layer 4a (same) | the unit §4a.4 | yes: (i)–(iv) for laws 4–7 | only the parenthesis was reworded |

The other items on these two needs lines are unchanged, and both passes rechecked them this round.

## Suggested.lean

- **Elaboration.** `lake env lean packages/LocalDifferentsThroughEmbeddingsPartII/Suggested.lean`, run from the content checkout, gives no error. It gives 9 warnings, each "declaration uses `sorry`", at lines 172, 184, 193, 201, 210, 219, 228, 236 and 246, one per theorem.
- **Signatures.** No declaration changed: the diff touches only the module docstring, lines 36–37. So the 18 elaborated types are those in the supplied signatures file, which I compared with the README in round 1. I did not run a new `#check` file for this round.
- **Gate scans.** I ran the worker's Python read-only. All of these are empty: `readme_identifiers_missing`, `scan_process_residue`, `scan_tex_residue`, `scan_latex`, `scan_private_paths`, and every list of `lean_text_hits`.

## Dependency check

```
depcheck: 175 roadmaps, 1028 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. The same command on the README as it stood before this round gives the same line: 1028 edges, so no edge was lost.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against 60f25446edf7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Notes for the maintainer

- **Lean names.** None changed. Consumers that cite this roadmap's sections are unaffected.
- **For the port** (once LocalDifferentsThroughEmbeddings and §4a.4 stand on main), the round-1 list stands:
  - sign the ids on the needs lines of 1.1–1.3: `RamificationOfCompleteDiscretelyValuedFields §4a.4` in place of "RamificationOfCompleteDiscretelyValuedFields Layer 4a (its section on normalized differents of finite separable extensions)", and the LocalDifferentsThroughEmbeddings ids that the Dependencies list;
  - drop the last sentence of the Conventions bullet "Citations of other roadmaps";
  - add the consumer line for this roadmap in the supplier when the unit is applied.
- **Ownership against open pull requests.** This round added no construction, so ownership was not searched again. Both passes searched by object this round and found no other owner.
- **Untrusted text.** Nothing suspicious was found in the reviews or the files read.

## Beyond the filed text

- none added in this round (wording only).

## Filed text

none touched. The changes are wording only. No filed statement, status or citation target changed: the citation of PressureLawsAndTaggedPacketsPartIII §3.6 and the addition (A2) as RamificationOfCompleteDiscretelyValuedFields §4a.4 are carried as before.

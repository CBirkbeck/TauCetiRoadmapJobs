# FIX-RT-CoarseGeometryOfGroupsDictionary~2: repair of red-team round 2 (passes a and b)

Both passes accept the roadmap. Pass a raises no finding and no small correction, and one format
note (N01). Pass b raises nothing. Its "Source issues" (four misprints in DK18 and BV25, each
"affects nothing") and both passes' "For the human reviewers" sections ask for no edit, and none
was made. Only `packages/CoarseGeometryOfGroupsDictionary/README.md` changed.

## RT-CoarseGeometryOfGroupsDictionary~2a/N01 (format note) — applied

6.2 *Needs:* "3.1, 5.4, 6.1" → "1.4, 3.1, 4.1, 5.4, 6.1". The relative-to-`∅` API bullet is proved
here and uses 4.1 and 1.4. The Layer 6 Dependencies now read "6.2 uses 1.4, 3.1, 4.1, 5.4 and 6.1;
its Checks use Tau Ceti's coned-off Cayley graphs". Pattern scan: Layer 1 Dependencies also gained
"its Baumslag–Solitar Check uses 1.3".

## Pattern scan

A script split the README at its `### k.n` headings and listed every in-roadmap section number in
each section body that the section's own *Needs:* line omits. I classified each hit by reading the
line:

| section | hit | kind | action |
|---|---|---|---|
| 1.4 | 1.3 | Check (`BS(1, 2)` is not a discrete quasi-geodesic) | Layer 1 Dependencies omitted it; added |
| 2.2 | 1.4 | Check (word metric isometric) | already in Layer 2 Dependencies |
| 3.1 | 1.3 | ContinuumRandomTrees' 1.3, not this roadmap's | none |
| 4.3 | 1.5 | Check (ends of the Cayley tree) | already in Layer 4 Dependencies |
| 5.1 | 1.1, 1.2 | locators Bow99, Proposition 1.1 and Lemma 1.2 | none |
| 5.2 | 2.1 | locator Bow99, Lemma 2.1 | none |
| 5.3 | 2.2 | locator Bow99, Lemma 2.2 | none |
| 5.4 | 4.3 | Check (free group on its boundary) | already in Layer 5 Dependencies |
| 6.1 | 2.1, 2.2 | locators Bow12, Proposition 2.1 and Lemma 2.2 | none |
| 6.2 | 1.4, 4.1 | API proved here | added to *Needs:* (N01) |
| 6.2 | 5.2 | Check (a finite group has no conical point) | 5.4 needs 5.2 |
| 7.1 | 1.2, 1.3, 2.1 | locators SpW13, Definitions 1.2, 1.3, 2.1 | none |

So 6.2 was the only API statement whose *Needs:* line omitted a section it uses. The forward
pointers (1.4's Check names 2.2, 1.5 names 4.1, 4.3 names 5.4) say where a remark is recorded. They
are not needs, and both passes accepted them.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.2, API: a hyperbolic group is hyperbolic relative to `∅` (graph form), now with *Needs:* 1.4, 4.1 | free group on `{a, b}` with `S = {a, b}`; `ℤ/2 = ⟨s⟩` with `S = {s}` | `F₂`: degree `4`, locally finite so fine; edge orbits `{1, a}`, `{1, b}`, so `2 = |S|`; edge and vertex stabilisers trivial, so `𝒫 = ∅`. `ℤ/2`: one edge `{1, s}` with `s·{1, s} = {s, 1}`, stabiliser of order `2` | true; uses 4.1 (hypothesis) and 1.4 (`SimpleGraph.dist` = `d_S`) | *Needs:* now lists both |
| no new cycle from the added needs | needs of 4.1 and 1.4 | 4.1 needs 1.4, 3.1, 3.3; 1.4 needs 1.1, 1.2; none of them needs Layer 5 or 6 | acyclic, all earlier | none |
| Layer 1 Dependencies: 1.4's Check uses 1.3 | `BS(1, 2)`, `t^k a t^(−k) = a^(2^k)` | `|a^(2^k)| ≤ 2k + 1` against `2^k`, so `n ↦ aⁿ` breaks the lower bound of a discrete quasi-geodesic (1.3); 1.3 needs only 1.2 | true, earlier in the layer | sentence added |
| Layer 6 Dependencies | the 6.2 Checks | the coned-off Check uses `TauCeti.Group.conedOffCayleyGraph`; the free-group Check uses 1.4 and 4.1, now in *Needs:* | true | sentence reworded |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 1 Dependencies (line changed by an appended clause) | GraphSymmetryAndCayleyGraphs 3.1 | yes, on main (`### 3.1 Cayley graphs`) | yes: for every `S`, `mulCayley S` is connected iff `Subgroup.closure S = ⊤` (its `connected_mulCayley_iff`) | citation unchanged |

6.2 cites no other roadmap in its *Needs:* line. Its Check names FreeGroupsAndLimitGroups 4.7,
which is unchanged and was confirmed by both passes.

## Checks

- Elaboration: `lake env lean packages/CoarseGeometryOfGroupsDictionary/Suggested.lean`, run from
  the content checkout: 10 warnings "declaration uses `sorry`" (lines 68, 75, 105, 128, 135, 141,
  159, 197, 205, 224), no error, 1.3 s. `Suggested.lean` is unchanged.
- `#check @name` for all 24 declarations in one scratch copy: 24 types printed, no error. They
  agree with the README statements and with the supplied `signatures.md`. The file has no
  `variable` line, so no binder is lost. Nothing changed.
- Dependency check, output in full: `depcheck: 27 roadmaps, 113 edges, 0 problem(s)`. No UPWARD or
  CYCLE line.
- Full gate on a scratch git copy (base: the unedited README): every count `0`, `OK`.
- `roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere. Mathlib and
  Tau Ceti names were not checked by the tool, and none changed.
- No source fetched; `needs-references.toml` not written. `additions.json` stays
  `{"additions": []}`; no supplier addition, no gap.
- Ownership: no new construction, so no new ownership question. Open pull requests were not
  searched again in this round.

## For the maintainer

- No Lean name, layer id or section id changed. The edits are bookkeeping in 6.2's *Needs:* line
  and in two Dependencies paragraphs, so no other roadmap is affected.

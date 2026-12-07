# Review of SelmerIwasawaCohomology (pull request #4656 at 18b4017)

**Verdict:** needs changes

**Summary.** An incremental re-review: the folder has not changed since `a7a9df2`, so the one finding of the previous review stands. Three citations of PadicPeriodRings still write "4.1–4.3" for the period carriers, functors and fixed fields, which at this head is the divided-power envelope, so Layer 4 does not cite the sections that define `B_cris`, `D_cris` and the fixed fields (one finding, P2). One format note is carried; nothing is left for a human to decide.

## R01 (P2) — Three citations of PadicPeriodRings keep the old "4.1–4.3" for the period carriers, functors and fixed fields, which this pull request moves to §§5.1–5.6, 6.1–6.3 and 7.1–7.4

An implementer of Layer 4 who follows its Dependencies is sent to the principal divided-power envelope and to nothing that defines `B_cris`, `B_st`, the functors `D_cris`, `D_st`, `D_dR`, the fixed fields or the crystalline predicate, all of which §§4.8–4.12 and §4.26 use. The same list stands, unchanged at this head, in three places: the Dependencies of Layer 4 (line 2999, "PadicPeriodRings §§1.1–1.9, 3.1–3.3, `2`–3, 4.1–4.3 (period carriers, functors and fixed fields)"), the sentence on regulator arguments under Downstream consumers (line 3007), and the contract "From NeronModelsAndSemistableAbelianVarieties" (line 3118).

On `main` the list read "§§1.1–1.5, `2`–3, 4.1–4.3", where §§4.1–4.3 were the period carriers, the invariant functors and the fixed fields. Only the first item was converted. In PadicPeriodRings at this head §§4.1–4.3 are "The principal algebraic divided-power envelope", "The universal property and independence of presentation" and "Completion and the integral logarithmic period"; the crystalline, maximal and semistable carriers are §§5.1–5.6, the period functors §§6.1–6.3, and fixed fields, regularity, the predicate `IsCrystalline` (§7.3) and the fundamental exact sequence §§7.1–7.4. The list as written therefore covers Layers 1–4 and omits Layers 5–7, against its own gloss, against this roadmap's contract "From PadicPeriodRings" (line 3110, which names Layers 5–6 and §§7.1–7.4), and against the route of §4.26 (line 2718, "§§6.1–6.3, 7.1–7.4"). NeronModelsAndSemistableAbelianVarieties §5.3 at this head writes "§§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4".

The smallest change: in the three sentences write "PadicPeriodRings §§1.1–1.9, 2.1–2.8, 3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4".

## N01 — Code spans in the changed citations

The contract "From PadicPeriodRings" (line 3110) writes O_C without the code span the sentence had on `main`; and the fragment "`2`–3" in the three sentences of R01 puts a bare layer number in code font. The repair of R01 removes the second.

## Previous findings

- R01 — not repaired: lines 2999, 3007 and 3118 still read "PadicPeriodRings §§1.1–1.9, 3.1–3.3, `2`–3, 4.1–4.3"; the folder is byte-identical to `a7a9df2`. Written again as R01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Layer 4 Dependencies (line 2999) | cited list against PadicPeriodRings headings at this head | list = Layers 1–4; carriers §§5.1–5.6, functors §§6.1–6.3, fixed fields §§7.1–7.4 not cited | Layers 5–7 omitted | R01 |
| Downstream consumers, regulator sentence (line 3007) | same list | same as the row above | Layers 5–7 omitted | R01 |
| Contract "From NeronModels…" (line 3118) | same list; supplier §5.3 at this head | supplier writes §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4; this sentence stops at 4.1–4.3 | Layers 5–7 omitted | R01 |
| §4.26 route (line 2718): "PadicPeriodRings §§6.1–6.3, 7.1–7.4" | head headings; §7.3 text | §6.1 invariant modules and comparison maps; §7.3 defines `IsCrystalline`; §7.1 fixed fields | resolves | none |
| Contract "From PadicPeriodRings" (line 3110) | each clause against layer titles at this head | Layers 1–2 Tate/Tate–Sen; 3 de Rham; 4 envelope; 5 carriers; 6 functors; §§7.1–7.3, 7.4 as titled | every clause matches | none |
| Contract "From FiniteFlatGroups…" (line 3114) | supplier headings at this head | §§R07.P2, P3, P4, P5, P5a and R07.3.3a all present with the cited subjects | resolves | none |

The rows for all other statements stand as in the previous review, of `a7a9df2`: the diff changes no statement.

- Source locators checked against the text: 0; the change since `a7a9df2` is empty and touches no locator. The seeded sample lies in no changed passage and was not reopened.
- Library declarations opened: 0; `Suggested.lean` is unchanged by the pull request.
- Cross-roadmap citations resolved: 9 (PadicPeriodRings Layers 1–7 by section, FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P2–R07.P5a and R07.3.3a, NeronModelsAndSemistableAbelianVarieties §5.3). The changes to these three suppliers since `a7a9df2` rename or renumber no heading; NeronModelsAndSemistableAbelianVarieties narrows one of its own citations to §7.3.
- Record comparison: against the merge base `ffd6ddd` no layer, heading or item is removed, retitled or renumbered; six sentences change. The files changed outside the folder are all in roadmap folders the pull request owns.
- Dependency check: `depcheck: 50 roadmaps, 227 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass at this head. `lake env lean` on `Suggested.lean`: six `sorry` warnings and nothing else.
- Pull request text: its statement that consumer citations of PadicPeriodRings were updated across the roadmaps covers this folder's change; the head contradicts no sentence of it beyond what R01 reports.

Overlap check: read PadicPeriodRings (this head), ArithmeticGaloisDuality (main), EulerSystemsAndKolyvaginSystems (main), ModularIwasawaMainConjectures (main); nothing shared: the change moves no object and alters only section numbers. The other open pull requests that touch this pull request's files conflict in other folders, not in this one, and no id this README cites is dropped by any of them.

Source independence: changed passages only; 0 passages compared with 0 sources since the previous review (no line changed; the six sentences this pull request changes are cross-roadmap citations with no source wording), none shared; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap builds Selmer groups, Selmer complexes and Iwasawa cohomology with control and duality theorems, in the form used by Mazur–Rubin (2013), Nekovář (2006) and Bloch–Kato for Euler-system bounds and main conjectures. Rests on the README overview and its references.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none

# Review of SelmerIwasawaCohomology (pull request #4656 at a7a9df2)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 12 changed lines since `ffd6ddd`. The six changed sentences, all citations of PadicPeriodRings under its new numbering, were each resolved against PadicPeriodRings, FiniteFlatGroupsAndIntegralPadicHodgeTheory and NeronModelsAndSemistableAbelianVarieties at this head. Three of them are only half converted: they still write "4.1–4.3" for the period carriers, functors and fixed fields, which at this head is the divided-power envelope, so Layer 4 no longer cites the sections that define `B_cris`, `D_cris` and the fixed fields (one finding, P2). The other three sentences are right. One format note; nothing is left for a human to decide.

## R01 (P2) — Three citations of PadicPeriodRings keep the old "4.1–4.3" for the period carriers, functors and fixed fields, which this pull request moves to §§5.1–5.6, 6.1–6.3 and 7.1–7.4

An implementer of Layer 4 who follows its Dependencies is sent to the principal divided-power envelope and to nothing that defines `B_cris`, `B_st`, the functors `D_cris`, `D_st`, `D_dR`, the fixed fields or the crystalline predicate, all of which §§4.8–4.12 and §4.26 use. The same list stands in three places: the Dependencies of Layer 4 (line 2999, "PadicPeriodRings §§1.1–1.9, 3.1–3.3, `2`–3, 4.1–4.3 (period carriers, functors and fixed fields)"), the paragraph on regulator arguments under Downstream consumers (line 3007), and the contract "From NeronModelsAndSemistableAbelianVarieties" (line 3118).

On `main` the list read "§§1.1–1.5, `2`–3, 4.1–4.3", where §3 was the principal envelope and §§4.1–4.3 were "Period carriers and their structure maps", "The general-base invariant functors" and "Fixed fields, regularity and the fundamental period identity". The head converts only the first item (old §§1.1–1.5 became §§1.1–1.9 and 3.1–3.3) and leaves "`2`–3, 4.1–4.3" as it was. In PadicPeriodRings at this head §§4.1–4.3 are "The principal algebraic divided-power envelope", "The universal property and independence of presentation" and "Completion and the integral logarithmic period"; the crystalline, maximal and semistable carriers are Layer 5 (§§5.1–5.6), the period functors Layer 6 (§§6.1–6.3), and fixed fields, regularity, the predicate `IsCrystalline` and the fundamental exact sequence Layer 7 (§§7.1–7.4). So the list as written covers Layers 1–4 and omits Layers 5–7, against its own gloss and against the roadmap's own contract "From PadicPeriodRings" (line 3110), which names Layers 5–6 and §§7.1–7.4 correctly. The two suppliers the sentences mention write the full list at this head (NeronModelsAndSemistableAbelianVarieties §5.3: "§§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4").

The smallest change: in the three sentences write "PadicPeriodRings §§1.1–1.9, 2.1–2.8, 3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4".

## N01 — Code spans in the changed citations

The rewritten contract "From PadicPeriodRings" (line 3110) writes O_C without the code span the sentence had on `main`; and the fragment "`2`–3" in the three sentences of R01 puts a bare layer number in code font. The repair of R01 removes the second.

## Previous findings

The previous report had no finding, no small correction and no format note; there is nothing to repair.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.26 proof route (line 2718): carriers "supplied by PadicPeriodRings §§6.1–6.3, 7.1–7.4" | old §§4.2–4.3 against head headings | §6.1 defines `D_cris`, `D_st`, `D_dR`; §7.3 defines `IsCrystalline`, keeps de Rham and semistable predicates; §7.1 fixed fields | resolves to the same content | none |
| Layer 4 Dependencies (line 2999) | old "1.1–1.5, 2–3, 4.1–4.3" against head | head list = Layers 1, 2, 3, 4; old §§4.1–4.3 content now §§5.1–5.6, 6.1–6.3, 7.1–7.4, not cited | Layers 5–7 omitted | R01 |
| Downstream consumers, regulator sentence (line 3007) | same list | same as the row above | Layers 5–7 omitted | R01 |
| Contract "From PadicPeriodRings" (line 3110) | each clause against head layer titles | Layers 1–2: `ℂ_p`, Ax–Sen–Tate, traces, Tate–Sen (§§1.1–1.9, 2.1–2.8); Layer 3 de Rham; Layer 4 envelope, `θ_cris`, `log[ε]` (§4.3); Layers 5–6; §§7.1–7.3; §7.4 | every clause matches | none |
| Contract "From FiniteFlatGroups…" (line 3114): "§§3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4" | old "§§3–4"; supplier §§R07.P2–R07.P5 at head | old §3 → §§4.1–4.3; old §4 → Layers 5–7 with §§3.1–3.3; supplier cites §§4.1–4.3, 3.1–3.3, 5.1–5.6, 7.1–7.4, 6.1–6.3 | matches | none |
| Contract "From NeronModels…" (line 3118) | same list as line 2999; supplier §5.3 at head | supplier writes §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4; this sentence stops at 4.1–4.3 | Layers 5–7 omitted | R01 |
| Conventions (line 33, untouched): PadicPeriodRings §1.1 | head §1.1 | "The Galois action on `ℂ_p`" at base and head | unaffected | none |

- Source locators checked against the text: 0; the diff changes no source locator and no statement.
- Seeded sample: none of the fifteen sampled targets lies in a changed passage, and none cites PadicPeriodRings (the README names it only at lines 33, 2718, 2999, 3007, 3108–3118); they were not reopened.
- Library declarations opened: 0; `Suggested.lean` is unchanged by the pull request.
- Cross-roadmap citations resolved: 9 (PadicPeriodRings §§1.1–1.9, 2.1–2.8, 3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 at this head and §§1–4 at the merge base; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P2–R07.P5; NeronModelsAndSemistableAbelianVarieties §5.3).
- Record comparison: no layer, heading or item of the README at `ffd6ddd` is removed, retitled or renumbered; six sentences change. The files changed outside the folder are all in roadmap folders the pull request owns.
- Dependency check: `depcheck: 52 roadmaps, 237 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass at this head. `lake env lean` on `Suggested.lean`: six `sorry` warnings and nothing else.
- Description: its statement that consumer citations of PadicPeriodRings were updated across the roadmaps describes this folder's change; nothing in it is contradicted by the head beyond R01.

Overlap check: read PadicPeriodRings (this head and the merge base), ArithmeticGaloisDuality (main), EulerSystemsAndKolyvaginSystems (main), ModularIwasawaMainConjectures (main); nothing shared: the change moves no object and alters only section numbers. The other open pull requests that touch this pull request's files conflict in other folders, not in this one.

Source independence: changed passages only; 6 passages compared with 0 sources (the changed sentences are cross-roadmap citations and carry no source wording), none shared; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap builds Selmer groups, Selmer complexes and Iwasawa cohomology with control and duality theorems, in the form used by Mazur–Rubin (2013), Nekovář (2006) and Bloch–Kato for Euler-system bounds and main conjectures. Rests on the README overview and its references.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none

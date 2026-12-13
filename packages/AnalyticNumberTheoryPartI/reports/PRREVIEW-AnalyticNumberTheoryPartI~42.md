# Review of AnalyticNumberTheoryPartI (pull request #3027 at 9b33c79)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `61d121e`. Accepted: the one change, which arrived with the merge of `main`, rewrites the supplier citation in the `*Needs:*` line of §0.7 from "ImaginaryQuadraticClassNumber H2.2" to "ImaginaryQuadraticClassNumber §2.2", and §2.2 of that roadmap is the section that states the class-number formula §0.7 uses. The previous review had no findings to carry. There are no findings and no small corrections; one format note, not blocking, and one licence question remains for a human.

## N01 — The README now cites one supplier section under two labels

The `*Needs:*` line of §0.7 (line 165) says "ImaginaryQuadraticClassNumber §2.2", while the statement of §0.7 six lines above it, the Check of §0.9, the Check of §2.7, §2.13, the merge-order paragraph and the subsection `### From ImaginaryQuadraticClassNumber` still say H2.2, H2.3 and H2.4. Both resolve (convention 9 of ImaginaryQuadraticClassNumber maps H2.1–H2.4 to §§2.1–2.4), so nothing is broken; writing §2.2–§2.4 throughout would spare a reader the detour through that table.

## Previous findings

- none: the previous review, of `61d121e`, had no findings, small corrections or format notes.

## Verified sound

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| A | §0.7, class-number input through ImaginaryQuadraticClassNumber §2.2 (`h=w√|D|L(1,χ_D)/(2π)`) | `q>319867`, `w=2`, `h≥46`; `D=−4`, `w=4` | `√q·L(1,χ)=2πh/w=πh≥46π≈144.5>12`; `D=−4`: `4·2·(π/4)/(2π)=1=h` | true; the cited section gives the formula used |
| B | §0.7, constant 40 from `L(1,χ)≥12/√q` and `|L′|<0.27356 log²q` | zero `β` in `[1−1/(4√q),1]`; `β` farther left, `q=400000` | `1−β≥12/(0.27356√q log²q)=43.87/(√q log²q)>40/(√q log²q)`; `log²(400000)=166.4>160`, so `1/(4√q)>40/(√q log²q)` | true |

The rows of the previous reviews for the statements this change does not touch stand as in the previous review, of `61d121e`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.7 | ImaginaryQuadraticClassNumber §2.2 | yes ("2.2 Analytic specialization and the exact constants", on main and at this head, identical headings) | yes: `h(D)=w_D√|D|L(1,χ_D)/(2π)` with exact `w_D`, and `L(1,χ_D)=2πh(D)/(w_D√|D|)` positive real | formerly cited as H2.2; that roadmap's convention 9 maps H2.2 to §2.2; its consumer list names this roadmap for "§2.2 only" |

- Change since `61d121e`: 2 lines (1 insertion, 1 deletion), the `*Needs:*` line of §0.7; the head and `main` agree on that line. `Suggested.lean` is unchanged.
- Source locators checked against the text: 0; none of the seeded sample's fifteen targets lies in the changed passage (§0.7), and the change touches no locator.
- Cross-roadmap citations resolved: 1 (table above), in ImaginaryQuadraticClassNumber on main and at this head (this pull request does not change that folder).
- Record against the merge base: 4 layers, none removed or retitled; 0 headings removed, 5 added (§§1.4e, 1.6a, 1.7a, 1.7b, 2.42a); 0 Lean declarations removed, 1 added (`deuring_heilbronn_repulsion`); unchanged since the previous review.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 64 warnings, all `declaration uses sorry`, as in the previous review.
- Pull request text: its sentences on this roadmap (the five sections gained, no section lost or renumbered, no supplier gained, the one declaration received) agree with the head; the citation rewrite came from `main` and needs no mention.
- Overlap leads: no id this roadmap cites is dropped by an open pull request, this pull request drops none of this roadmap's ids, and the one other open pull request that changes this folder merges cleanly with this one.

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, ZerosOfLFunctions and ExplicitNumberFields as in the previous review, and ImaginaryQuadraticClassNumber for the changed citation; nothing shared beyond what that review recorded: Linnik's theorem has one owner statement here (§1.10), and the class-number formula is owned by ImaginaryQuadraticClassNumber §2.2 and cited, not restated, here.

Source independence: changed passages only; 1 passage (the `*Needs:*` line of §0.7, a citation with no prose) compared with 0 sources, none shared; contents not compared, since no layer is added, removed or reordered.

Research link: §§1.7a–1.7b and 1.10 are the Deuring–Heilbronn repulsion and Linnik's least-prime theorem (Linnik 1944; Knapowski 1962; Gallagher 1970; Bombieri, Astérisque 18, §6); §1.4e is the conductor-uniform character prime-number estimate (Iwaniec–Kowalski 2004, Theorem 5.27, as used by Bennett–Siksek 2020). Rests on the README and on `bombieri1987` and `bennettsiksek2020`.

## Not verifiable

- As in the previous review: Iwaniec–Kowalski [117], Davenport [112], Linnik [118], Knapowski [119], Gallagher [120], Bach [121] and Belabas–Diaz y Diaz–Friedman [122] (no text held); the printed page 374 of Bennett–Siksek (the text held is the preprint).
- Bennett–Martin–O'Bryant–Rechnitzer [48], cited by §0.7: no text held, and this change touches none of its locators; the constants of row B were recomputed from the README's own figures only.

## Source issues

- none

## For the human reviewers

- Licence: Bach [121] and Belabas–Diaz y Diaz–Friedman [122] (Math. Comp., cited by §2.42a) and Jutila [R97] (Math. Scand., cited by §1.7) are cited by publisher locator with no text held; whether the publishers' pages are open archives is yours to settle.
- The two recorded decisions concern roadmaps under RiemannHypothesisForDirichletLFunctions; this folder removes nothing, so neither was needed here.

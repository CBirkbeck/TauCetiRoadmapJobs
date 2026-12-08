# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `18b4017`, with the pull request's title and description read against this head. The folder is unchanged; its six citations of PadicPeriodRings (§§3.1–3.3, 4.1–4.3, 5.1, 7.4) and its citation of DerivedDeRhamCohomology §PD.7 were resolved again, because both suppliers were edited since `18b4017`, and each still points to the section that states what is cited. The description agrees with the folder's change. There is no finding and no small correction; one format note is carried over on untouched text, and two points of bookkeeping are left for the human reviewers.

## N01 — Untouched text: working line references to source extractions stand in the README

`TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/README.md`, throughout (for example "Kisin17 lines 474–476" in the PadicPeriodRings contract, line 1615): a reader holding the published paper cannot resolve a line number of a private text extraction. The printed locator beside each (there "proof of Lemma 1.1.17, p.11") suffices; the line references can go in a separate change.

## Previous findings

- The previous report (of `18b4017`) had no finding (no R-numbered remark); its verdict was accepted.
- N01 (earlier format note) — not repaired; written again above.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §5.2 Check, line 1172: for R=W(k), φ agrees with PadicPeriodRings §5.1 and φ(t)=pt | t=log[ε]; supplier §5.1 at this head | φ[ε]=[ε]ᵖ, log([ε]ᵖ)=p·log[ε]=pt; §5.1 still says "Construct Witt Frobenius on `A_cris`… Prove `φ(t)=pt`" | true; citation exact | none |
| §5.2 `*Needs:*` (line 1178), Layer 5 Dependencies (1433), scope bullet (1578), contract (1611): PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1 | each heading at this head, after the supplier's edits | 3.1–3.3 de Rham completion, topology, t and graded; 4.1 `D(I)` with principal presentation embedded in `A[1/p]`; 4.2 universal property; 4.3 completion, `θ_cris`, log; 5.1 carriers, φ, map to `B_dR` | resolves; nothing consumed from 5.2–5.6 | none |
| Contract, line 1615: relative constants extend PadicPeriodRings §7.4's identity | R=W(k) | ∪ₙ t⁻ⁿFilⁿA_cris = Fil⁰B_cris; its φ-fixed part = ker(B_cris^{φ=1}→B_dR/B_dR^+) = ℚ_p, the sequence and second Check of §7.4 (k arbitrary: ℚ_p, not K₀) | specialises correctly; §7.4 is the section | none |
| §5.2 `*Needs:*`: DerivedDeRhamCohomology §PD.7 with `Crystalline.fontaineEnvelope_initial`, `Crystalline.fontaineEnvelope_periodPDEnvelope` | supplier at this head | PD.7 heading present; both names stated in that README (the API bullet of PD.7; the comparison with PadicPeriodRings §§4.1–4.3's envelope on O_C) | resolves | none |
| Description's migration table against the folder's six changes | old §3, old §4.1, old §4.3 | table: §3→§§4.1–4.3; §4.1→§§3.1–3.3 and §§5.1–5.6 by subject; §4.3 fundamental sequence→§7.4. Folder: "§§3 and 4.1"→"§§3.1–3.3, 4.1–4.3, 5.1"; "§4.3"→"§7.4" | agrees; 5.1 is the narrowing the description announces | none |
| Description: "eight layers with 42 numbered sections" | PadicPeriodRings headings at head | Layers 0–7; sections 6+9+8+3+3+6+3+4 = 42 | agrees | none |

The rows of the previous review for untouched statements stand as in the previous review, of `18b4017`.

- Record: 7 layers at the merge base (`e13c39f`), 7 at this head; no heading, layer, item or Lean declaration removed, added or retitled; the folder's change against the base is 6 lines replaced, all citations of PadicPeriodRings.
- Cross-roadmap citations resolved at this head: 5 distinct (PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1, 7.4; DerivedDeRhamCohomology §PD.7), in 6 passages. The two Lean names the citation tool does not find in the pinned libraries are the supplier roadmap's proposed names, cited as such.
- Source locators checked against the text: none new (no passage changed; the seeded sample has no target in changed text). Library declarations opened: none.
- Dependency check: `depcheck: 45 roadmaps, 164 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The worker's automatic checks: every check passed.
- `lake env lean` on `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/Suggested.lean`: exit 0, no output (the file declares nothing, so no signature comparison and no one-tactic probe apply).
- Pull request text: the title and description name PadicPeriodRings' new division, say that consumer citations are migrated and narrowed, give the old-to-new table, state that no Lean declaration changes, and say that overlapping pull requests merging later keep the migrated references (which covers the other open pull request that edits this README). For this folder each holds. The 48 changed files all lie in roadmap folders that are the pull request's own; none outside `TauCetiRoadmap/`.
- Overlap check: read ShimuraVarietiesPartII, GeometricSatakeAndFusionPartII, BunGAndNewtonStrata; nothing shared (the absolute crystalline rings stay with PadicPeriodRings, the relative evaluation with §5.2 here, as on `main`).
- Source independence: changed passages only; no passage changed since `18b4017`, so none compared; the six passages the pull request changes cite one source (Kisin17), compared in the previous review, none shared; no layer added, removed or reordered, so the arrangement was not compared.
- Research link: The roadmap states the tensor-adapted deformation theory of p-divisible groups behind integral models of Shimura varieties of Hodge and abelian type: Kisin 2017, Kisin–Pappas 2018, Kisin–Pappas–Zhou 2026, with ordinary lifts as in Kisin–Zhou 2025; this rests on the README's summary and its sources.

## Not verifiable

- The description's statements about its own validation runs and audits (topic and whitespace checks, the structural reader, the open-pull-request snapshot, the trial merge) are about tools and states not reproduced here.
- The description's "This repair changes two READMEs" names no commit range; the head commit alone changes one README (PadicHodgeTheory), outside this folder.

## Source issues

- none

## For the human reviewers

- Decision applied: PadicPeriodRings' new layer and section numbers stand; this folder's citations were checked by subject against the new numbering (§§3.1–3.3, 4.1–4.3, 5.1, 7.4) and each states what is cited.
- `packages/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/design/plan.json` records `relative-crystalline-constants` against PadicPeriodRings section 4.3; at this head that identity is §7.4 and §4.3 is the completed envelope. The plan is outside the pull request.
- Standing from the earlier reviews: the plan lists 11 gaps while the README states four further GeometricSatakeAndFusion contracts, and two `needs` sentences in the plan are older than the README's.

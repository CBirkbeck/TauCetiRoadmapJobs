# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII (pull request #4656 at a7a9df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `ffd6ddd`. The six changed passages only re-point citations of PadicPeriodRings to its new numbering; each new citation was resolved against PadicPeriodRings at this head and contains the cited content, no statement of this roadmap changes, and there is no finding. There are two small corrections (three of the new ranges are wider than what the sentence cites; the description gives no order against the other open pull request that edits this README) and one format note on untouched text, none blocking. One point of bookkeeping is left for the human reviewers.

## C01 — Three of the new citations name a whole layer where one section holds the cited fact

A reader who follows "φ agrees with PadicPeriodRings §§3.1–3.3, 5.1–5.6" (the fourth Check of §5.2, line 1172) lands first in the de Rham layer, which has no Frobenius: §§3.1–3.3 at this head construct `B_dR^+`, its topology and `t`, and the Witt Frobenius on `A_cris(O_C)` with `φ(t)=pt` is constructed in §5.1 alone ("Construct Witt Frobenius on `A_cris` … Prove `φ(t)=pt`"). Likewise "PadicPeriodRings §§7.1–7.4’s fundamental identity" (supplier contracts, line 1615): the identity that the φ-fixed part of `Fil⁰ B_cris` is `ℚ_p` is the kernel statement of §7.4 only (its exact sequence and its second Check); §§7.1–7.3 are fixed fields, regularity and admissibility criteria. And the `*Needs:*` line of §5.2 (line 1178) and the Layer 5 Dependencies now list §§5.2–5.6 (maximal, ramified maximal and semistable rings, period topologies), none of which §5.2 or any other section of this README uses: it never mentions `B_max` or `B_st`.

The ranges are true as supersets, so nothing stated is wrong; but the pull request's stated aim is that consumers depend on no more than they use, and its own edit of PadicHodgeTheory §0.4 cites "§5.1's Witt Frobenius extension". The smallest change: "φ agrees with PadicPeriodRings §5.1"; "PadicPeriodRings §7.4’s fundamental identity"; and, if the author agrees, "§§3.1–3.3, 4.1–4.3, 5.1" in the two dependency lines, the ownership bullet and the supplier-contract sentence.

## C02 — The description names the overlapping pull requests but not which goes first

The description says of the sectioning pull requests that "their changes are not included here". One of them, #4629, edits this roadmap's README, and its head conflicts with this one in that file, so one must be rebased on the other before either merges and a reader cannot tell which. A sentence in the description stating the order (for example that this change merges first and #4629 re-points its citations afterwards, or the reverse) would settle it.

## N01 — Untouched text: working line references to source extractions stand in the README

Untouched text, `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/README.md`, throughout (52 places, for example "Kisin17 lines 474–476" in the PadicPeriodRings contract, line 1615): a reader holding the published paper cannot resolve a line number of a private text extraction. The printed locator beside each (there "proof of Lemma 1.1.17, p.11") suffices; the line references can go in a separate change.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §5.2 Check, line 1172: for R=W(k), φ agrees with PadicPeriodRings' Frobenius and φ(t)=pt | t=log[ε]; supplier §5.1 at head | φ[ε]=[ε]ᵖ, log([ε]ᵖ)=p·log[ε]=pt; §5.1 states `φ(t)=pt`; §§3.1–3.3 contain no φ | true; range wider than needed | C01 |
| §5.2 Check, line 1173 (untouched, same object): φ does not preserve ker θ | x=[p♭]−p; p=2, 3 | θ(x)=p−p=0; θ(φ(x))=pᵖ−p = 2 (p=2), 24 (p=3); never 0 | true | none |
| §5.2 `*Needs:*`, line 1178: PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1–5.6 (was §§3 and 4.1) | base §3 → head Layer 4; base §4.1 → head Layers 3 and 5 | head 4.1–4.3: principal envelope, universal property, completion; 5.1: `A_cris`, φ, embedding in `B_dR`; 3.1–3.3: filtration source; 5.2–5.6 unused | resolves; superset | C01 |
| Layer 5 Dependencies, line 1433 | same mapping | same sections; every heading exists at head | resolves | C01 |
| Scope bullet, line 1578: absolute period-ring structures belong to PD.7 and PadicPeriodRings | supplier scope at head | PadicPeriodRings scope: owns de Rham, principal envelope, crystalline rings (Layers 3–5); DerivedDeRhamCohomology §PD.7 exists, line 2702 | agrees; no second owner | none |
| Supplier contract, line 1611: PadicPeriodRings supplies O_C envelope, Frobenius, filtered crystalline rings | head §§4.3, 5.1 | 4.3 defines `A_cris(O_C)`; 5.1 gives φ and filtration as pullback of the de Rham one | true | none |
| Supplier contract, line 1615: relative constants extend the supplier's fundamental identity | R=W(k): A_cris[1/t]=B_cris since t^(p−1)∈pA_cris | ∪ₙ t⁻ⁿFilⁿA_cris = B_cris∩B_dR^+ = Fil⁰B_cris; φ-fixed part = ker(B_cris^{φ=1}→B_dR/B_dR^+) = ℚ_p by head §7.4 | specialises correctly; identity is in §7.4 | C01 |
| Same line, source locator: Kisin17, proof of Lemma 1.1.17, p.11 | Kisin17 lines 465–477 | running head prints page 11; line 475 uses the equality of the φ-fixed part of Fil⁰A_cris(R_G)[1/t] tensor factor with ℚ_p, credited to Faltings | locator and hypotheses agree | none |
| Declared gap `relative-crystalline-constants` | README contract against the plan | same slug and `needs` in both; README names no section in the contract line; plan says section 4.3 | precise, single statement; plan's section number stale | human reviewers |

- Previous review (of this folder on its original pull request): accepted with no finding, so nothing to repair; its two deferred points on the plan stand and are repeated for the human reviewers.
- Record: 7 layers at the merge base, 7 at the head; no heading, layer, item or Lean declaration removed, added or retitled.
- Cross-roadmap citations resolved at this head: 9 (PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1–5.6, 7.1–7.4; DerivedDeRhamCohomology §PD.7 with `Crystalline.fontaineEnvelope_initial` and `Crystalline.fontaineEnvelope_periodPDEnvelope` at its README lines 2733 and 2856; PadicHodgeTheory §5.5; CrystallineCohomology §CR.7.1; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.16, R07.4.20, R07.4.25). No remaining citation of the old PadicPeriodRings numbering in the folder.
- Source locators checked against the text: 1 (Kisin17). The seeded sample has no target in the changed passages. Library declarations opened: none needed (the change touches no library claim).
- Dependency check: `depcheck: 51 roadmaps, 238 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The worker's automatic checks: every check passed.
- `lake env lean` on `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/Suggested.lean`: exit 0, no output (the file declares nothing, so there is no signature to compare and no one-tactic probe to run).
- Pull request text: title and description describe a reorganisation of PadicPeriodRings with consumer citations updated; for this folder the head agrees (citations only, no declaration changed). Changes outside the folder are all in roadmap folders that are the pull request's own.
- Overlap check: read ShimuraVarietiesPartII, GeometricSatakeAndFusionPartII, BunGAndNewtonStrata; nothing shared (none mentions `A_cris` or a relative period ring; the absolute crystalline rings stay with PadicPeriodRings, the relative evaluation with §5.2 here, as on `main`).
- Source independence: changed passages only; 6 passages compared with 1 source (Kisin17, the only source cited in them), none shared; the diff adds, removes or reorders no layer, so the arrangement was not compared.
- Research link: The roadmap states the tensor-adapted deformation theory of p-divisible groups behind integral models of Shimura varieties of Hodge and abelian type: Kisin 2017, Kisin–Pappas 2018, Kisin–Pappas–Zhou 2026, with ordinary lifts as in Kisin–Zhou 2025; this rests on the README's summary and its sources.

## Not verifiable

- The description's statements about its own validation runs (topic and whitespace checks, the structural reader) are about tools not run here.

## Source issues

- none

## For the human reviewers

- `packages/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/design/plan.json` records `relative-crystalline-constants` against PadicPeriodRings section 4.3; at this head that identity is §7.4 and §4.3 is the completed envelope. The plan is outside the pull request.
- Standing from the earlier review: the plan lists 11 gaps while the README states four further GeometricSatakeAndFusion contracts, and two `needs` sentences in the plan are older than the README's.

# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII (pull request #4656 at 18b4017)

**Verdict:** accepted

**Summary.** An incremental re-review of 12 changed lines since `a7a9df2`. The six changed passages narrow the citations of PadicPeriodRings exactly as the previous review's first small correction proposed (§5.1 for the Frobenius, §7.4 for the fundamental identity, §§3.1–3.3, 4.1–4.3, 5.1 in the dependency lines); each was resolved again against PadicPeriodRings at this head, whose §§4.3 and 5.1 were rewritten since, and still holds. There is no finding, no small correction, and one format note carried over on untouched text; two points of bookkeeping are left for the human reviewers.

## N01 — Untouched text: working line references to source extractions stand in the README

`TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/README.md`, throughout (for example "Kisin17 lines 474–476" in the PadicPeriodRings contract, line 1615, a line this change edits without removing the reference): a reader holding the published paper cannot resolve a line number of a private text extraction. The printed locator beside each (there "proof of Lemma 1.1.17, p.11") suffices; the line references can go in a separate change.

## Previous findings

- The previous report (of `a7a9df2`) had no finding (no R-numbered remark); its verdict was accepted.
- C01 (earlier small correction) — repaired: "φ agrees with PadicPeriodRings §5.1"; "PadicPeriodRings §7.4’s fundamental identity"; "§§3.1–3.3, 4.1–4.3, 5.1" in the `*Needs:*` line of §5.2, the Layer 5 Dependencies, the ownership bullet and the supplier contract. No new problem introduced.
- C02 (earlier small correction) — settled: the description states the order ("Prefer landing this renumbering first, then rebasing the overlapping PRs onto main and retaining these section numbers"), which covers the other open pull request that edits this README.
- N01 (earlier format note) — not repaired; written again above.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §5.2 Check, line 1172: for R=W(k), φ agrees with PadicPeriodRings §5.1 and φ(t)=pt | t=log[ε]; supplier §5.1 at this head | φ[ε]=[ε]ᵖ, log([ε]ᵖ)=p·log[ε]=pt; §5.1 says "Construct Witt Frobenius on `A_cris`… Prove `φ(t)=pt`"; §4.3 adds Frobenius scaling by p on the Tate line | true; citation exact | none |
| §5.2 Check, line 1173 (untouched, same object): φ does not preserve ker θ | x=[p♭]−p; p=2, 3 | θ(x)=0; θ(φ(x))=pᵖ−p = 2, 24; nonzero | true | none |
| §5.2 `*Needs:*`, line 1178: PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1 | each heading at this head | 3.1–3.3 de Rham completion, topology, t and graded; 4.1–4.3 envelope, universal property, completion; 5.1 carriers, φ, embedding in `B_dR`; §5.1's own Needs is §§2.1, 3.1–3.3, 4.1–4.3 | resolves; nothing used from 5.2–5.6 | none |
| Layer 5 Dependencies, line 1433 | same | same sections; no section of Layer 5 mentions `B_max` or `B_st` | resolves | none |
| Scope bullet, line 1578: absolute period-ring structures belong to PD.7 and PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1 | supplier scope at head | PD.7 exists in DerivedDeRhamCohomology (heading at its README line 2702); PadicPeriodRings Layers 3–5 own de Rham, envelope, crystalline carriers | agrees; one owner | none |
| Supplier contract, line 1611: PadicPeriodRings supplies O_C envelope, Frobenius, filtered crystalline rings | head §§4.3, 5.1 after their rewrite | 4.3: `A_cris` = p-adic completion of `D(I)`, I=ker θ, with principal presentation for I=(ξ); 5.1: φ, filtration pulled back from `B_dR` | true; the ideal-based carrier changes nothing consumed, since PD.7's comparison is with the principal presentation, kept | none |
| Supplier contract, line 1615: relative constants extend PadicPeriodRings §7.4's identity | R=W(k) | ∪ₙ t⁻ⁿFilⁿA_cris = Fil⁰B_cris; φ-fixed part = ker(B_cris^{φ=1}→B_dR/B_dR^+) = ℚ_p, the sequence and second Check of §7.4 | specialises correctly; §7.4 is the right section | none |
| Same line, locator: Kisin17, proof of Lemma 1.1.17, p.11 | Kisin17 lines 470–477 | line 475: φ-fixed part of Fil⁰A_cris(R_G)[1/t] gives ℚ_p-coefficients, credited to Faltings | locator agrees | none |
| Declared gap `relative-crystalline-constants` | README contract against the plan | same slug and `needs`; plan names section 4.3, the identity is §7.4 at this head | precise, single statement | human reviewers |

The rows of the previous review for untouched statements stand as in the previous review, of `a7a9df2`.

- Record: 7 layers at the merge base, 7 at this head; no heading, layer, item or Lean declaration removed, added or retitled.
- Cross-roadmap citations resolved at this head: 6 (PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1, 7.4; DerivedDeRhamCohomology §PD.7 with `Crystalline.fontaineEnvelope_initial` and `Crystalline.fontaineEnvelope_periodPDEnvelope`, both stated in that README). No citation of "5.1–5.6" or "7.1–7.4" remains in the folder. The two Lean names the citation tool does not find in the pinned libraries are the supplier roadmap's proposed names, cited as such.
- Source locators checked against the text: 1 (Kisin17). The seeded sample has no target in the changed passages. Library declarations opened: none (the change touches no library claim).
- Dependency check: `depcheck: 52 roadmaps, 241 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The worker's automatic checks: every check passed.
- `lake env lean` on `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/Suggested.lean`: exit 0, no output (the file declares nothing, so there is no signature to compare and no one-tactic probe to run).
- Pull request text: for this folder the description holds ("narrowed dependencies to the sections actually consumed"; no declaration changed). Every file the pull request changes lies in a roadmap folder that is its own; none outside `TauCetiRoadmap/`.
- Overlap check: read ShimuraVarietiesPartII, GeometricSatakeAndFusionPartII, BunGAndNewtonStrata; nothing shared (the absolute crystalline rings stay with PadicPeriodRings, the relative evaluation with §5.2 here, as on `main`).
- Source independence: changed passages only; 6 passages compared with 1 source (Kisin17, the only source cited in them), none shared; the diff adds, removes or reorders no layer, so the arrangement was not compared.
- Research link: The roadmap states the tensor-adapted deformation theory of p-divisible groups behind integral models of Shimura varieties of Hodge and abelian type: Kisin 2017, Kisin–Pappas 2018, Kisin–Pappas–Zhou 2026, with ordinary lifts as in Kisin–Zhou 2025; this rests on the README's summary and its sources.

## Not verifiable

- The description's statements about its own validation runs (topic and whitespace checks, the structural reader) are about tools not run here.

## Source issues

- none

## For the human reviewers

- `packages/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/design/plan.json` records `relative-crystalline-constants` against PadicPeriodRings section 4.3; at this head that identity is §7.4 and §4.3 is the completed envelope. The plan is outside the pull request.
- Standing from the earlier reviews: the plan lists 11 gaps while the README states four further GeometricSatakeAndFusion contracts, and two `needs` sentences in the plan are older than the README's.

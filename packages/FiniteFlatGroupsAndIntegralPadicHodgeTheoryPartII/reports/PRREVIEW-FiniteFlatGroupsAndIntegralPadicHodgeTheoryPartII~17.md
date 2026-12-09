# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII (pull request #4880 at 8ee6911)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `a7c9b7b`. The change removes the supplier contract `gap:perfect-residue-bt-realization` from §5.17's proof route, its `*Needs:*` line and the contract section, and cites FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.20 directly; that section, at the merge base and at this head, already states the weight-{0,1} realization for every K finite and totally ramified over `W(k)[1/p]` with k perfect, so the contract asked for what the supplier provides and the direct citation is exact. The remaining period-torsor contract is still needed, since PadicHodgeTheory §5.5 at this head keeps its torsor-class theorem at K/ℚ̆_p finite. There is no finding and no small correction; one format note on untouched text is carried over, and one point of bookkeeping is left for the human reviewers.

## N01 — Untouched text: working line references to source extractions stand in the README

`TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/README.md`, throughout (for example "deJong95 lines 2952 and 2988" in the FiniteFlatGroupsAndIntegralPadicHodgeTheory contract, and "Kisin17 line 484" in §5.17): a reader holding the published paper cannot resolve a line number of a private text extraction. The printed locator beside each ("Proposition 1.1.19 and proof, pp.11–12") suffices; the line references can go in a separate change.

## Previous findings

- The previous report (of `dbc05b1`, for an earlier pull request) had no finding; its verdict was accepted.
- Its format note N01 is not repaired; it lies in untouched text and is written again above.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §5.17 `*Needs:*` and route: realization is FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.20, no contract | supplier at `a7c9b7b` and at head; K=ℚ₃; K=`W(F̄_p)[1/p]`; K=`W(k)[1/3]`, k an algebraic closure of 𝔽₃(t); p=2 | §R07.4.20: "every prime p (including p = 2)", K finite totally ramified over `W(k)[1/p]`, k perfect; its Check names `W(F̄_p)[1/p]`; third K has e=1, in range | supplier states it; identical at base and head | none |
| Removed contract (extend §R07.4.20 beyond finite K/ℚ_p) | minimality | asks for §R07.4.20's own stated range; supplier diff in this pull request does not touch §R07.4.20 | contract was redundant; removal right | none |
| §5.17 Check: G_m, b=3, μ⁻¹(z)=z, jump one, Frobenius 3σ, t_H=t_N=1 | against supplier §R07.4.20 route and §R07.3.0 Check | contravariant module of ℚ_p(1)=V_p(μ_{p^∞}): φ=pσ, jump 1 (supplier: "`D*_cris` has φ = pσ and jump 1"); v₃(3)=1=t_H | conventions agree | none |
| §5.17 route keeps `gap:perfect-residue-period-torsor-comparison` | PadicHodgeTheory §5.5 at head; k algebraic closure of 𝔽₃(t) | §5.5: torsor class theorem "For K/ℚ̆_p finite"; residue field of K̆=K contains t, so not finite over ℚ̆₃ | contract still needed; not provided by this pull request | none |
| Contract sentence: §§R07.4.16–R07.4.21 give all-weight functor, height-one category, group equivalence, weight-[0,1] realization over perfect residue fields | headings at head | R07.4.16 all-weight functor; R07.4.17 Barsotti–Tate type and `BT^φ`; R07.4.20 realization; R07.4.21 classification; setting §R07.4.1 "k is a perfect field" | each resolves | none |
| §5.17 locator: Kisin17, Proposition 1.1.19 and proof | Kisin17 lines 484–499; (1.1.1) line 242 | statement: finite K′/K, residue k′, quasi-isogeny, g with g⁻¹bσ(g) in the double coset, adapted; proof opens with [Ki 1, 2.2.6]; k perfect | supports §5.17 and the direct realization citation | none |
| Description: "Four consumer gap markers are replaced by direct citations, including the existing height-one Barsotti–Tate realization over perfect residue fields" | this folder's diff | one marker removed here (`gap:perfect-residue-bt-realization`), replaced by §R07.4.20; "existing" agrees with the supplier at the merge base | agrees for this folder | none |

- Record: 7 layers at the merge base, 7 at this head; no heading, layer, item or Lean declaration removed, added or retitled. The change is three edited passages (§5.17 route, §5.17 `*Needs:*`, the FiniteFlatGroupsAndIntegralPadicHodgeTheory contract).
- Cross-roadmap citations resolved at this head: FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, R07.4.16–R07.4.21 and PadicHodgeTheory §5.5 (both folders are changed by this pull request and were read at its head). No other README still names the removed contract.
- Source locators checked against the text: 1 (Kisin17, Proposition 1.1.19 and its proof). The seeded sample has no target in changed or affected text. Library declarations opened: none (no Lean change).
- Dependency check: `depcheck: 36 roadmaps, 165 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Both suppliers named in the changed lines are on `main`.
- The worker's automatic checks: every check passed. `lake env lean` on `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/Suggested.lean`: exit 0, no output; the file is unchanged and declares nothing, so no signature comparison and no one-tactic probe apply.
- Other open pull requests listed as touching this pull request conflict in PadicHodgeRegulators, PadicHodgeTheory and two other folders' READMEs, not in this folder's files.
- Overlap check: read ShimuraVarietiesPartII, GeometricSatakeAndFusionPartII, BunGAndNewtonStrata; nothing shared (the weight-{0,1} realization `crystalline01IsBt` is stated only by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.20; ShimuraVarietiesPartII cites this roadmap for very-goodness and adapted lifts).
- Source independence: changed passages only; 3 passages compared with 1 source (Kisin17, Proposition 1.1.19), none shared; the change deletes two sentences and adds one clause; no layer added, removed or reordered, so the arrangement was not compared.
- Research link: The roadmap states the tensor-adapted deformation theory of p-divisible groups behind integral models of Shimura varieties of Hodge and abelian type: Kisin 2017, Kisin–Pappas 2018, Kisin–Pappas–Zhou 2026, with ordinary lifts as in Kisin–Zhou 2025; this rests on the README's summary and its sources.

## Not verifiable

- Kisin 2006, Corollary (2.2.6), the supplier's source for §R07.4.20, is not among the texts held for this roadmap; its range (k perfect) was read from the supplier's statement and from Kisin17's use of it in the proof of Proposition 1.1.19.

## Source issues

- none

## For the human reviewers

- `packages/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/design/plan.json` still lists the gap `perfect-residue-bt-realization` (supplier FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.4.20); the README at this head no longer states it. The plan is outside the pull request.

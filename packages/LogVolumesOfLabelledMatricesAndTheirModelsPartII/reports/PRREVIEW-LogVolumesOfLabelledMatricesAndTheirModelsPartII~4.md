# Review of LogVolumesOfLabelledMatricesAndTheirModelsPartII (pull request #7647 at f03ca3b)
**Verdict:** accepted

**Summary.** Possibly out of scope: the previous unrefereed-source flag remains, although a maintainer has decided that this pull request is in scope. The eight changed lines repair the citation and attribution errors without changing any mathematical statement; no blocking finding remains. The title and description agree with the addition, including the newly explicit prerequisite on the base roadmap. There are no small corrections and one nonblocking format note; the previous scope and licence questions remain for human reviewers.

## N01 — Two suppliers' section citations still omit the section sign

In the Needs lines of 9.2 and 10.4, lines 85 and 212 of `TauCetiRoadmap/LogVolumesOfLabelledMatricesAndTheirModelsPartII/README.md`, each bare id follows its supplier's full name, so no listed edge is lost. Adding § before those ids would make the notation uniform with the other suppliers.

## Previous findings

The previous review had no blocking findings. Its corrections and format note are accounted for here:

- C01 — repaired: README lines 80, 511 and 551 now cite LogVolumesOfLabelledMatricesAndTheirModels §6.2(a), whose statement is the convex line lemma used.
- C02 — repaired: README line 210 now says “only if” and explicitly identifies order ≥ e as implying inclusion, matching `smul_mem_hom`.
- C03 — repaired: the description now explicitly names LogVolumesOfLabelledMatricesAndTheirModels (#7653) among the pull requests that must merge first. This supplies the missing prerequisite in prose.
- N01 — not repaired: supplier names still precede bare section ids on the affected Needs lines; this remains a format note only.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 9.2 route, corrected §6.2(a) | F = max of four coordinates; w = (2,2,2,2), γ = 2, b₀ = (3,0,3,0) | F(tw) = 2t; F(b₀+w) = 5 = F(b₀)+γ = 3+2 | correct line lemma | reference repaired |
| 9.2(a), (b) | u(a) = (a,−a), val = coordinate sum; p = −1, q = 1, r = 0, b = 2 | join inclusion: (2,−1) ≤ (2,0); meet inclusion: (0,−2) ≤ (1,−2) | both hold | none |
| 10.4(a), source direction | Δ₂, a = 12; e = 2 and 3 | e=2: max(−2,−2)=−2, 12∈4ℤ; e=3: max(−2,−3)=−2≠−3, 12∉8ℤ | order gives inclusion; negative control fails both | attribution repaired |

The rows for untouched statements stand as in the previous review of `b59f7bc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.2 | LogVolumesOfLabelledMatricesAndTheirModels §6.2 | yes | yes | (a): F(b+w)=F(b)+γ |
| 9.2 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | yes | yes | (a) strictness; (c) dual valuation |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §6.3 | yes | yes | orders and their elementary laws |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §7.1 | yes | yes | local coefficient condition (O) |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §8.1 | yes | yes | strict complete realisation and value formula |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §8.3 | yes | yes | exact shifts and their action |
| 10.4 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | hom submodules, composition, relative image bound |
| 10.4 | DimensionModulesAndDefinableSubspaces §2.1 | yes | yes | strictness from comparable equal values |
| 10.4 | DimensionModulesAndDefinableSubspaces §3.3 | yes | yes | relative image bound iff hom membership |
| 10.4 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | exact maps are lax |

- Sources: 3 declaration locators rechecked in LSABC26 at 6b1a33c: Convexity.lean, `sup_inf_sup_le_of_convexOn` and its dual (lines 65–91); Realization.lean, `smul_mem_hom` (lines 251–256).
- Supplier citations: all 10 Needs citations of the two changed sections resolved against their supplied open heads; the three corrected references to §6.2(a) agree.
- Library: 3 declarations reopened at the pin in `Mathlib/Analysis/Convex/Function.lean`: `ConvexOn.translate_right` (319), `ConvexOn.comp_linearMap` (494), `neg_convexOn_iff` (823).
- Lean: unchanged file elaborates with 13 `sorry` warnings and no errors; the four elaborated signatures associated with 9.2 and 10.4 retain their required hypotheses. The previous padding probes stand.
- Automatic checks: every supplied check passed at this head, including the targeted build, dependency, section and supplier-gap checks; no false positives set aside.
- Repeated dependency check: `depcheck: 63 roadmaps, 227 edges, 0 problem(s)`.
- Repeated section check: `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Change and description: 4 inserted and 4 deleted README lines; 0 changed Lean declarations, 0 new targets or sources, 0 outside-folder changes, and `core = true`; PR prose and roadmap-summary checked against the new folder.

Overlap check: read the scope of LogVolumesOfLabelledMatricesAndTheirModels (convex log volumes and their completed realisation), LatticeSystemsAtAPlaceAndIntegralStructures (generic windows, rays and counts), DimensionModulesAndDefinableSubspaces (calculi), DimensionModulesAndDefinableSubspacesPartII (completion and general log-volume realisation), and ContinuousRankLatticesAndFiltrationsPartIV (L² filtrations). The specialised lattice system and steps remain this roadmap's; the changed passages transfer no ownership.

Source independence: changed passages only — 4 passages compared with 1 source, LSABC26, and the corrected supplier §6.2(a); no copied expression introduced. LSABC26 retains the largest share, 15 of 15 section locators. No layer was added, removed or reordered; the previous arrangement comparison stands.

Research link: Layers 12 and 13 are the steps, their dimensions and counts from which LSABC26 (Sernau, with Claude, 2026, a rewriting of the release of Alpöge et al.) builds its Gaussian model, and 10.4(c) the orders used by its adelic lattices; README, Downstream consumers, and LSABC26 Steps.lean, module docstring.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails: every headline and central notion is located only in LSABC26, the GitHub repository lsernau/abc-lean (2026, unrefereed, read at commit 6b1a33c); 10.4(b), 13.2(a) and 13.3(c) are the roadmap's own. Decision 1 names the alpoge-anon-claude release and openai/math, not this rewriting, and the release's files searched hold none of these notions. Field: mathematics. Authors: Sernau, Alpöge et al., Claude; none is the pull request's author. A maintainer has decided that it is in scope.

## Not verifiable

- Carried forward: whether the Alpöge et al. release contains these notions under other names; the previous review searched its cached files by identifier. No source needed for these repairs remains unread.

## Source issues

- none

## For the human reviewers

- Scope: all headline notions come from lsernau/abc-lean alone (unrefereed; a rewriting of the release that decision 1 names, which does not hold them by name). A maintainer has decided that this pull request is in scope.
- Licence: the two theorems of 9.2 in `Suggested.lean` agree in statement and in the binders u, p, q, r, b with `sup_inf_sup_le_of_convexOn` and its dual in lsernau/abc-lean, src/New/Model/Gaussian/LogVolume/Convexity.lean; the names differ.

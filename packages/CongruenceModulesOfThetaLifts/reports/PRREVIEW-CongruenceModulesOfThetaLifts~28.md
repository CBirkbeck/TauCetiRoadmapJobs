# Review of CongruenceModulesOfThetaLifts (pull request #4629 at 5ec944d)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/CongruenceModulesOfThetaLifts/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 25 lines changed since `84083f4`. The pull request's own part of that change repairs the one small correction of the previous review: the *Needs* line of 7.4 and the supplier contract now cite AutomorphicGaloisRepresentationsPartII §AG2.6.3 and §AG2.0.4, both of which exist under those ids and titles and state what 7.4 and 7.5 use. The rest of the change (the reworded contract for MetaplecticAutomorphicForms §3.14 and the `Suggested.lean` docstring) is `main`'s text, brought in by a merge. Accepted, with no finding, no small correction and one format note on untouched text; three points are left for the human reviewers.

## N01 — Untouched text: Layer 7, Dependencies, line 1771 of `README.md`

"and on main" is process wording that goes out of date; "and outside this family" says the same thing. This is for a separate pull request.

## Previous findings

- C01 — repaired: line 451 reads "AutomorphicGaloisRepresentationsPartII §AG2.6.3 *Polarized admissibility at the coefficient prime*"; the supplier contract (lines 1982–1984) reads "§AG2.0.4 (…), §AG2.5.4 …, §AG2.6.3 …". The description now says the remaining citations stay layer citations.
- N01 — not repaired (untouched text, not the pull request's): line 1771 still reads "and on main"; written again as N01 above.

<details><summary>What was checked</summary>

- Automatic checks: all passed on this head in the worker's run. The check that every supplier stands earlier in the merge order and that no two roadmaps cite each other reports no problem. `Suggested.lean` declares nothing and elaborates with exit 0 and no output.
- The change since `84083f4`: of the 25 lines, the pull request's own are line 451 and lines 1982–1984 of `README.md` (the folder differs from `main` in 12 README lines, all citations of AutomorphicGaloisRepresentationsPartII). The contract entry for MetaplecticAutomorphicForms §3.14 and the docstring of `Suggested.lean` are identical to `main`.
- Record: no heading, layer, section or Lean declaration is removed, added or renumbered.
- Outside the folder: apart from the roadmap folders the pull request names as its own and its fingerprint-change record, the pull request changes nothing; it changes no file of the family index.
- The pull request's text: its statement that in this README only citations change holds at this head, and its sentence on citations (a single section's title or object names the section; the rest stay layer citations) agrees with lines 451, 470 and 1772.
- Not verifiable: see below.
</details>

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.4 *Needs*, line 451: §AG2.6.3 gives the behaviour at the coefficient prime | §AG2.6.3 at head; rank `n = 1` | §AG2.6.3: de Rham, `HT_τ = {a_{τ,i}+n−i}`, crystalline at spherical `π_v`. `n = 1`: `{a_τ}`, equal to §AG2.0.4's `HT_τ = {a_{ι∘τ}}` | holds | none |
| Contract, line 1982: §AG2.0.4 is the `ℓ`-adic character with local components, de Rham and explicit idele formula | §AG2.0.4 at head; `χ = ‖·‖` | §AG2.0.4 states all three; `r(‖·‖) = ε_ℓ`, `HT(ε_ℓ) = {−1}`, `a = −1`: consistent. Arithmetic `Art` would give `ε_ℓ^{−1}` | holds | none |
| 7.5 (1), twist of the `c`-th character (cites §AG2.0.4, line 497) | `c = 1, 2`; `t = 1` | `(t−1)/2 − (c−1) − (n−1)/2` with `n = r+t`: `−r/2 − (c−1)`; `c=1`: `−r/2`; `c=2`: `−r/2 − 1`; `t=1` gives one character | holds | none |
| Contract for MetaplecticAutomorphicForms §3.14 (main's text, line 2002) | §3.14 at head | §3.14: split pair `GL_m × GL_n`, small theta zero or irreducible, injective on nonzero domain, Mínguez unequal-rank formula a further input. Contract says the same | holds | none |
| Same contract: "the relation of the parameters is ThetaKernelsForUnitaryDualPairs §3.21a (iii)" | §3.21a (iii), `d = n`; `d = n+1` | (iii): `π′` has `(cα_1,…,cα_n, χ_V(ϖ)q^{(d−n−1)/2},…)`; `d = n`: no segment; `d = n+1`: one entry `χ_V(ϖ)` | holds | none |
| `Suggested.lean` docstring (main's text): three Tau Ceti carriers named | declarations at the pin | `TauCeti.FramedHermitianSpace.algebraicModularForms` (`…/UnitaryGroup/AlgebraicModularForm.lean`), `Subgroup.heckeAlgebraAwayFromLevel` (`RepresentationTheory/HeckeAlgebra/AwayFromLevel.lean`), `AlgHom.congruenceModule` (`RingTheory/CongruenceModule/Basic.lean`): all exist | holds | none |

The rows of the previous review for untouched statements stand as in that review, of `84083f4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.4 | AutomorphicGaloisRepresentationsPartII AG2.0 | yes (layer, sections AG2.0.1 onwards) | yes | layer citation, unchanged |
| 7.4 | AutomorphicGaloisRepresentationsPartII §AG2.5.4 | yes | yes: unramifiedness and the good-prime polynomial | roadmap name now repeated before the id |
| 7.4 | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes | yes: de Rham with the Hodge–Tate numbers, crystalline at spherical places | changed this round |
| 7.4 | ArithmeticGaloisRepresentations §5.1 | yes (*Density of Frobenius elements*) | yes: the Frobenius lifts at a density-one set of places are dense in `G_K`, which is the density 7.4 uses for the split places | unchanged item, read at this head |
| 7.4 | AutomorphicLFunctionsAndLocalFactors AL.3.3.8 | yes (*The Jacquet–Shalika Satake bound*) | yes: the absolute value of each Satake root lies strictly between `q^(−1/2)` and `q^(1/2)` for unitary generic unramified components of `GL_n(F)`, the bound of 7.4 (6) | unchanged item, read at this head |
| 7.4 (other items of the *Needs* line) | ThetaChainsOnDefiniteUnitaryGroups, RowTowerAndRallisIdentities, BaseChangeAndGaloisRepresentationsForUnitaryGroups, EndoscopicTransferAndUnitaryTraceComparison, FiniteReductiveGroups, IntegralHeckeAndGaloisDeterminants, SmoothRepresentationsOfLocalGroups and the rest | not re-read this round | resolved in the earlier reviews; items unchanged | unchanged items |
| Exact supplier contracts | AutomorphicGaloisRepresentationsPartII §§AG2.0.4, AG2.5.4, AG2.6.3 | yes, all three | yes | changed this round |
| Exact supplier contracts (main's text) | MetaplecticAutomorphicForms §3.14 | yes | yes: the type-II theta input as the entry describes it | from `main` |
| Exact supplier contracts (main's text) | ThetaKernelsForUnitaryDualPairs §3.21a (iii) | yes | yes: the Satake parameter of the lift | from `main` |

- Source locators checked against the text: 0; the changed lines hold supplier section ids only. Of the seeded sample only 7.4 and 7.5 fall in the change, through their citations.
- Cross-roadmap citations resolved: 8 (AutomorphicGaloisRepresentationsPartII AG2.0, §§AG2.0.4, AG2.5.4, AG2.6.3; ArithmeticGaloisRepresentations §5.1; AutomorphicLFunctionsAndLocalFactors AL.3.3.8; MetaplecticAutomorphicForms §3.14; ThetaKernelsForUnitaryDualPairs §3.21a), each read at this head.
- Library declarations opened: 3, the Tau Ceti declarations the docstring names, at the pin.
- Automatic checks: all passed in the worker's run. Dependency check output: `depcheck: 152 roadmaps, 799 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, no output. No declarations, so no `#check` comparison and no one-tactic probe.
- Overlap check: read the overlap facts for LengthBoundsInPadicFamilies, ThetaChainsOnDefiniteUnitaryGroups and RowTowerAndRallisIdentities; the change adds no object, nothing newly shared. No open pull request drops an id this README cites; the other open pull request that changes this roadmap's family does not conflict in this folder.
- Filed text: none found.
- Source independence: changed passages only; 4 changed lines compared with 0 sources (they hold supplier section ids and titles, no source text), none shared; largest share [FormalProof], a Lean repository cited by file path; contents not compared, since no layer is added, removed or reordered.
- Research link: the targets bound congruence modules of theta lifts between definite unitary groups, in the line of Hida (1981) and Ribet (1976) with Bloch–Kato (1990) and Bellaïche–Chenevier (2009), as steps of Alpöge's announced proof (2026) of GRH for Dirichlet L-functions; rests on the README's summary and References.
- Scope: mainstream mathematics — the change adds no section, target or source (citations re-pointed only), so it passes as a repair. The README cites Ribet (Invent. Math. 34, 1976), Hida (Invent. Math. 63, 1981), Bellaïche–Chenevier (Astérisque 324, 2009), venues as the README gives them, not verified; its headline bounds rest on [FormalProof] and [Announcement], unrefereed (see the human reviewers' bullets).

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds given in the pull request's fingerprint-change record were not checked.
- The check of the sections' needs, run again for this review, did not finish within its time limit and checked nothing; the worker's own run of it on this head passed.
- The sampled targets other than 7.4 and 7.5 lie outside the change and were not re-read.

## Source issues

- none

## For the human reviewers

- Scope: most sections of Layer 7 carry a *NEW* origin label, and the README's main references are [FormalProof] (a Lean repository) and [Announcement] (Alpöge, 2026); neither is refereed (README, References). The text is on `main`; this change adds no target.
- Licence: [FormalProof] is a Lean repository whose licence was not read.
- Not tested: wording and arrangement were not compared with [FormalProof], which holds most locators; the change adds no prose and no layer.

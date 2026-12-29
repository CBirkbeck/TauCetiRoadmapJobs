# Review of AdicSpacesPartIV (pull request #9941 at 6c4f0aa)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 8 lines added to `Suggested.lean` since `e1bce95` (one import and four `#check` lines pinning Tau Ceti declarations that §F1.19 cites), and of the pull request's title and description against this head. The file elaborates, the four declarations exist at the pin with the hypotheses §F1.19 uses, and the description now describes the change correctly. No finding; one small correction on untouched text and three format notes are carried from the previous review, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: three PerfectoidSpaces citation lists in README.md omit the plural section sign

The *Needs:* line of the perfectoid-times-smooth product (README.md line 1590) has “PerfectoidSpaces P1.10 and P2.10”, and the Dependencies at lines 2652 and 2654 likewise list several ids after a bare roadmap name, so a dependency reader can lose those supplier edges. These passages are not this pull request's. In a separate pull request, write `PerfectoidSpaces §§P1.10 and P2.10`, `PerfectoidSpaces §§P1.10, P2.9–P2.10 and P3.17a.1–P3.17b`, and `PerfectoidSpaces §§P1.1, P1.30–P1.31 and P3.17a.1–P3.17a.4`.

## N01 — The Nakayama declaration on §F1.19's Needs line has a replacement at the pin

At README.md line 6518, `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot` is deprecated at the pinned Mathlib in favour of `Submodule.eq_bot_of_le_smul_of_le_jacobson` (`Mathlib/RingTheory/Nakayama.lean`). Naming the replacement would spare an implementer the deprecation warning.

## N02 — The downstream-consumer list does not mention the new section's consumer

A sentence under `## Downstream consumers` (README.md line 6635) could name AbelianDualityAndLiftingPartII §1.1 as using §F1.19(a)–(b).

## N03 — Functoriality is a consequence of clause (a), but is named only in the route

The route of §F1.19 lists “functoriality” (README.md line 6489), and AbelianDualityAndLiftingPartII §1.1(a)(ii) cites it. A sentence “Consequently weak completion is functorial” after the extension property in (a) would make it a stated consequence.

## Deferred findings

- D01 — resolved: the description's shared-folder order now reads “`AdicSpacesPartIV`: this pull request → #9802”, and #9802 has left the must-merge-first chain; #9802, merging second, renumbers its own §F1.19.

## Previous findings

The previous report (of `e1bce95`) had no finding (R). Its other remarks at this head:

- C01 (competing §F1.19 and the merge order) — deferred (D01), now resolved as above.
- C02 — repaired: the Validation paragraph now says “outside the new roadmap's folder, the diff changes only the four named supplier folders, in six files”, and the six files are those the diff shows.
- C03 — not repaired, untouched text: written again as C01.
- N01, N02, N03 — not repaired: the README is unchanged since `e1bce95`; written again above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Pinned `weakCompletion.isUnit_one_sub_algebraMap_mul` and `algebraMap_mem_jacobson`, cited by §F1.19(a) | `O = S = ℤ`, `π = 2`, `z = 2`; control in `ℤ` | In `ℤ† = ℤ₂`: `1 − 4 = −3`, inverse `−1/3 ∈ ℤ₂`; in `ℤ`, `−3` is no unit. Elaborated type: `IsUnit (1 − π·z)` for finite-type `S`. | Agrees with the README's clause and sign. | none |
| Pinned `weakCompletion.faithfullyFlat_piAdicCompletion`, cited by §F1.19(b) | `S = ℤ`, prime `p`; `S = ℤ[1/p]` | Map `ℤ_p → ℤ_p` (identity) and `0 → 0`; the elaborated type carries `[IsNoetherianRing (weakCompletion π S)]`, which §F1.19(b) supplies from `isNoetherianRing`. | Hypotheses of the use are covered. | none |
| Pinned `weakCompletion.algHom_ext`, cited by §F1.19(a) uniqueness | `ℤ → ℤ₂`, two extensions agreeing on `ℤ` | Difference is `0 mod 2ⁿ` for all `n`; elaborated type requires `IsHausdorff (span {π}) B`, the separatedness §F1.19 assumes. | Agrees. | none |

The rows for every other statement stand as in the previous review, of `e1bce95`: the diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| F1.19 | no other roadmap on its Needs line | — | — | §F1.5 is this roadmap's own; the rest are pinned Tau Ceti and Mathlib declarations, four of them now checked in `Suggested.lean`. |

- Changed passages: `TauCetiRoadmap/AdicSpacesPartIV/Suggested.lean` gains `import TauCeti.RingTheory.Dagger.WeakCompletion.FaithfullyFlat` and four `#check @…` lines under a section comment for §F1.19; no declaration is added, removed or restated, and the README is unchanged since `e1bce95`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdicSpacesPartIV/Suggested.lean` exits 0 with 43 `sorry` warnings and the four `#check` outputs only; no error, no other warning. Each `#check` pins a library declaration (the permitted use); no `set_option`, no sorry'd data.
- Library declarations opened: 4, by their elaborated types at the pin (`algHom_ext`, `isUnit_one_sub_algebraMap_mul`, `algebraMap_mem_jacobson`, `faithfullyFlat_piAdicCompletion`, all in `TauCeti.Dagger.weakCompletion`, each with `[Algebra.FiniteType O S]`).
- Automatic checks: all passed at this head, including the targeted build, the dependency check, the section check and the supplier-gap check. Rerun here:

```text
depcheck: 169 roadmaps, 1170 edges, 0 problem(s)
sections: 0 finding(s) against c6225219a4ac (CYCLE, UNRESOLVED and HELD block)
```

- Pull request text: title and description read against this head. The supplier-additions sentence states the new import and the four checks; the Validation count of six files outside the new roadmap's folder matches the diff (two each in AbelianSchemesAndArithmeticModuli and AdicSpacesPartIV, one each in PadicDifferentialEquationsAndRigidCohomology and SchemeAndStackFoundations) with the one fingerprint record it names; no file changes outside the named folders. No sentence about this folder is contradicted by the head.
- Record and fingerprints: against the merge base the folder has 96 added lines and no removed line; no layer, heading or item is removed or retitled; no unit of this folder changes fingerprint; `metadata.toml` keeps `core = true`.
- Seeded sample: none of the 15 sampled targets lies in or depends on the changed lines; not re-reviewed.
- Filed text: none found.

Overlap check: read AdicSpacesPartII, AdicEtaleGeometry, ClassicalAdicEtaleCohomology and AdicSpacesPartIII as in the previous review; nothing shared beyond the two additions of §F1.19 (this pull request and #9802), whose order the description now states: the second to merge renumbers its addition and its citations.

Source independence: changed passages only; the 8 added lines are an import, a section comment and four `#check` lines, with no prose taken from any source; 0 passages to compare; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The README places Layer F1 in dagger geometry and overconvergent de Rham cohomology. Van der Put (1986), §§1–2, connects its weakly complete algebras to Monsky–Washnitzer cohomology and Frobenius formulas for zeta functions. The added relative construction supplies the lifting and test-ring consumers named in the previous review.

Scope: mainstream mathematics — §F1.19 extends §F1.5's Monsky–Washnitzer weak completion (van der Put, Mém. Soc. Math. France 23 (1986), venue read on Numdam) to subrings, its clauses derived in its route. The headline sources are unchanged: Grosse-Klönne, J. reine angew. Math. 519 (2000), verified on arXiv. A maintainer ruled the pull request in scope.

## Not verifiable

- MW68 §§1–2 was not obtained in the previous round and was not needed for the changed lines; the earlier question on identifying the relative definition with Monsky–Washnitzer's touches no proof route of §F1.19.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none

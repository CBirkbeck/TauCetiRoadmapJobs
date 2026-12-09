# Review of ModularIwasawaMainConjecturesPartII (pull request #4800 at 9e9b31c)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `7de5ab8` (0 lines), and this round read the pull request's title and description against this head. No sentence of the description is contradicted by the head, and it states what the pull request does to this roadmap: §0.1 additionally consumes IntegralIwasawaTheory §§0.2a–0.2b and 2.7a, the dependencies and supplier contracts are updated, and nothing is removed or renumbered. Accepted, with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous review had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other / wrong model | Result; change |
|---|---|---|---|---|
| §0.1 and "From IntegralIwasawaTheory": rank two of the maximal multivariate ℤ_p-extension of imaginary quadratic `K`, from IntegralIwasawaTheory §2.7a (`r₂ + 1 + δ`) | imaginary quadratic `K` (`r₁ = 0`, `r₂ = 1`), every `p` including 2; `K = ℚ` | Unit-image rank `r₁ + r₂ − 1 − δ = −δ ≥ 0` forces `δ = 0`; rank `1 + 1 + 0 = 2` | §0.1: `G/Δ ≅ ℤ_p²`, rank `r₂ + 1 = 2`. `ℚ`: `0 + 1 + 0 = 1`, not 2 | Agree; none |
| IntegralIwasawaTheory §0.2a as cited by §0.1 (the passage changed outside the folder): the dual of discrete `ℚ_p/ℤ_p` is `ℤ_p` | `p = 2`, `n = 1, 2`; general `n` | `p⁻ⁿℤ_p/ℤ_p` cyclic of order `pⁿ` has `pⁿ` circle characters `x ↦ e(ax)`, `a mod pⁿ`; orders 2, 4 | Restriction from level `n+1` to `n` keeps `a mod pⁿ`: reduction; limit `ℤ_p`. Wrong model "self-dual `ℚ_p/ℤ_p`": infinite discrete, not compact | Consistent with "the multivariate ℤ_p-extension structure and its uniform layers"; none |
| Description: "`ModularIwasawaMainConjecturesPartII` (§0.1) additionally consumes the rank-two description … No existing section of either roadmap is removed or renumbered" | the folder's change against the merge base | 8 lines (5 inserted, 3 removed), all in §0.1, the Dependencies of Layer 0 and "From IntegralIwasawaTheory" | Headings removed 0, added 0; 9 layers at the merge base, 9 at the head, none retitled; Lean declarations changed 0 | True; none |

The rows of the previous review for untouched statements stand as in the previous review, of `7de5ab8`.

- Changed passages in the folder: none (0 lines since `7de5ab8`); no target of the seeded sample falls in a changed passage, and no source locator is added, removed or altered.
- Cross-roadmap citations resolved: 3 (IntegralIwasawaTheory §0.2a, §0.2b, §2.7a are headings of that roadmap's README at this head, with the content the contracts paragraph attributes to them; §2.7a still deduces rank two for an imaginary quadratic field).
- Change outside the folder since `7de5ab8`: `TauCetiRoadmap/IntegralIwasawaTheory/README.md` only (§0.2a makes the Prüfer-group duality a target there, and its contracts paragraph says so); it leaves what this roadmap cites from §0.2a unchanged. Against the base the pull request changes only the three roadmap folders it owns.
- Pull request text: title and every sentence of the description read against the head; none contradicted. The description says that the pull request revises this roadmap, which section consumes what, that dependencies and supplier contracts are updated, and that no section is removed or renumbered; the dependency pins are unchanged (no manifest in the diff).
- Dependency check output: `depcheck: 36 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with no output (exit 0); it has no declaration, so no signature comparison and no one-tactic probe applies.
- Another open pull request (dividing the large layers of this roadmap into sections) merges cleanly with this head; no order is needed.

Overlap check: read InertAnticyclotomicCMMainConjecture, NonordinaryCMSpecialValues, KatoEulerSystems (scopes as in the previous review; nothing in the folder changed), and IntegralIwasawaTheory at this head. Shared object: the multivariate ℤ_p-extension structure and rank two of the maximal one for imaginary quadratic fields, owner IntegralIwasawaTheory §§0.2b, 2.7a; the identification of `G/Δ` of the ray tower with its Galois group, owner this roadmap §0.1. Nothing has two owners.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources; largest share Kato, 33 of about 98 locators (count of the earlier full review); contents not compared: no layer added, removed or reordered.

Research link: Layer 8 is Theorem 2.6 of Burungale–Tian (2025), resting on Kato (2004) §15, Johnson-Leung–Kings (2011) and Rubin (1991); Layer 5 supplies Castella–Grossi–Lee–Skinner (2022). Rests on the README's summary and sources, with BT §2.1 read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none

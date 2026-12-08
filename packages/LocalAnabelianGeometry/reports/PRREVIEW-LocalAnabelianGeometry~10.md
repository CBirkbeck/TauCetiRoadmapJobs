# Review of LocalAnabelianGeometry (pull request #4656 at 97abea8)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `0898baf`. Accepted: the nine changed lines only move citations of PadicPeriodRings to its new section numbers, and each of them was read against PadicPeriodRings at this head and points to the section that states what is cited (§0.6 the cyclotomic character, §1.9 Tate's `H⁰` and `H¹`, §§1.1 and 2.1 the action on `ℂ_p` and its comparison with Mathlib's carrier); the untouched citations of §§1.1 and 1.2 still resolve, with their Checks. There are no findings, no small corrections and no format notes; one decision of the human reviewers was applied.

## Previous findings

- The previous review raised no finding, small correction or format note; nothing to repair.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 0.1: "the `G_K` of PadicPeriodRings §2.1" | `K` finite, `ι : K → ℂ_p` | §2.1 takes the relative algebraic closure `L` of `ι(K)` in `ℂ_p` and transports `G_K`; for finite `K`, `L` is the image of `PadicAlgCl p`; §2.1 Check names this case | resolves |
| 0.1: cyclotomic character of PadicPeriodRings §0.6 | pinned `localCyclotomicCharacter`; §0.6 | pin: `cyclotomicCharacter (AlgebraicClosure K) p` composed with the Galois action; §0.6: `χ` on the full tower, Needs Mathlib `cyclotomicCharacter` and LocalGaloisGroups Layer 5 | both Mathlib's character; resolves |
| 4.1 Check, `[[1, log χ],[0,1]]`, citing §1.9 | `i = 0`; `i ≠ 0` | `i = 0`: invariants `K → inv → K → H¹(ℂ_p)`, boundary of `1` is `[log χ] ≠ 0` (§1.9 Check), so `d^0 = 1`; `i ≠ 0`: both graded pieces `ℂ_p(−i)`, invariants `0`; sum `1 < 2` | true; §1.9 states it |
| 4.1 Check, `ℚ_p(1) ⊕ ℚ_p` | `i = 0, 1` | `ℂ_p(1 − i) ⊕ ℂ_p(−i)`: `d^1 = 1`, `d^0 = 1`, sum `2 = dim V` | true |
| 4.2 orbit count, `tateSen_H0` from §1.9 | `E/ℚ_p` Galois, `K ⊆ E` | `[E : ℚ_p]` embeddings `E → ℂ_p`; `G_K`-orbits are the fibres of restriction to `K`: `[K : ℚ_p]` orbits of size `[E : K]`; §1.9 proves `tateSen_H0` | true; resolves |
| 4.6 Check (sign), `tateSen_H0` | `K = E = ℚ_p`, `ρ = χ⁻¹` | `ℂ_p ⊗ ρ(χ^{−i}) = ℂ_p(−1 − i)`, invariants nonzero iff `i = −1`: `d^{−1} = 1`, `d^0 = 0 = 1·(1 − 1)` | agrees with §1.9 (`H⁰ = K` iff twist `0`) |
| Supplier contracts, §§1.1, 2.1 / §1.2 / §1.9 | names in PadicPeriodRings at head | §1.1 names `completedGaloisAction`, `completedGaloisAction_continuous` "under the comparison of §2.1"; §1.2 names `padicComplex_fixed_eq`, `padicComplex_fixed_closure_eq`; §1.9 names `tateSen_H0`, `tateSen_H1` | all present, same subjects |
| Untouched citations of §1.1 Checks and §1.2 Checks (0.6, 3.x) | head §§1.1, 1.2 | §1.1 Check: `ℂ_p` has discontinuous field automorphisms; §1.2 Check: countable-dimension (Baire) argument for the completion of `ℚ_p(μ_{p^∞})` | still there |

- Citations of PadicPeriodRings in the folder resolved at this head: 23 lines of the README and 1 docstring line of `Suggested.lean`; sections used: §§0.6, 1.1, 1.2, 1.9, 2.1. The base cited §1 (twice), §§1.1, 1.2 and 1.4; every one is carried to a section of the head.
- Other suppliers this pull request edits, read at this head: FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P7.1 (only its PadicPeriodRings citations change; `HT_τ(χ_cyc) = +1` kept) and §R07.P7.3 (unchanged); AnabelianGeometryAndNonabelianChabauty §3.5 (heading and subject unchanged).
- Library declarations opened at the pin: `localCyclotomicCharacter` (`TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/Cyclotomic/Character.lean`).
- Source locators checked in the affected Layer 4 (seeded sample 4.4–4.6 and 4.3): 4 (mochizuki1997 Def. 3.2 at line 228 and the criterion after it at line 233; hyeon2025 Lem. 5.1 at line 671, Ex. 5.4 at line 762, Prop. 5.5 at line 768). The remaining sampled targets lie in untouched text the change does not affect.
- Dependency check: `depcheck: 47 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: ten `declaration uses sorry` warnings, nothing else; the file is unchanged from `main`.
- Record against the merge base: no layer, section, item or Lean declaration removed or renumbered; the diff touches only section numbers of PadicPeriodRings. The other open pull request that touches this folder (the pin bump) merges cleanly with this one.
- Pull request text: the description says consumer citations are migrated by subject and names LocalAnabelianGeometry; its correspondence table (§1.4 → §1.9, §1.6 → §§0.4–0.6, §1.1 → §1.1 with §2.1) agrees with the nine changed lines. No sentence contradicted for this folder.

Overlap check: read FilteredLocalGaloisGroups, LocalAnabelianGeometryPartII, FieldOfNorms (scope as in the previous review; the change adds no object); nothing shared.

Source independence: changed passages only; the nine changed lines alter section numbers of a supplier and no prose, so there is no wording to compare; 5 locators of the affected Layer 4 read against 2 sources (hyeon2025, mochizuki1997), none shared; largest share hyeon2025; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 6 is Mochizuki 1997, Thm. 4.2, and Hyeon 2025, Thms. 1.4–1.5 (the `m`-step solvable local Grothendieck conjecture), local counterparts of Saïdi–Tamagawa's `m`-step solvable theorems; Layer 5 states the geometricity criteria of Mochizuki 2012 and Hoshi 2013. Rests on the README and hyeon2025 §1.

## Not verifiable

- Serre, *Abelian ℓ-adic representations*, III, App. §5 (cited in 4.2, whose supplier citation changed): not readable here; the orbit count was computed directly instead.

## Source issues

- none

## For the human reviewers

- The decision on the new numbering of PadicPeriodRings was applied: the changed citations were checked by subject against the new sections (§§0.6, 1.1, 1.2, 1.9, 2.1), and no remark was raised on the numbers of `main`.

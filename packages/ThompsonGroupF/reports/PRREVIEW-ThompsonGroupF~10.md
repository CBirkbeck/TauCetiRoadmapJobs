# Review of ThompsonGroupF (pull request #7280 at 61292a5)
**Verdict:** accepted

**Summary.** An incremental re-review of the 53 lines changed since `e177323`: accepted, with no findings, no small corrections and no format notes. The roadmap's own text did not change: `README.md`, `Suggested.lean` and `metadata.toml` are as the previous review read them, and the 53 lines are the generated `PROGRESS.md` and `STATUS.md`, which arrived with the merge of `main` and equal `main`'s copies. The file still elaborates, the suppliers of §4.5 still state what it uses, and the description's account of this folder still agrees with the head. The source locators and the suppliers of AsymptoticDimension §4.3 stay with the human reviewers, as before.

## Previous findings

- none to account for: the previous report, of `e177323`, made no finding, no small correction and no format note.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.2 relation `(x k)⁻¹ * x n * x k = x (n + 1)`, `k < n` (cited by the changed record text; `exists_inv_mul_mul_eq`) | `k = 1`, `n = 2`, `t = 15/16`, product as composition, `x0Fun`, `x1Fun` of `Suggested.lean` | left: `x₁(15/16) = 7/8`, `x₂(7/8) = 13/16`, `x₁⁻¹(13/16) = 29/32`; right: `x₀(15/16) = 7/8`, `x₂(7/8) = 13/16`, `x₀⁻¹(13/16) = 29/32` | equal; both sides supported on `[7/8, 1]` | none |
| §4.5 `not_isHyperbolicGroup` against its suppliers (re-resolved after the merge) | four-point display of §4.5 against `IsHyperbolicGroup`; `ℤ²` square of side `n` | Lean and README both `d(x,z) + d(w,y) ≤ max(…) + 2δ` over `∃ n, P, δ`; square gives `4n ≤ 2n + 2δ`, false for large `n` | agree; non-vacuous | none |

The rows for the untouched statements stand as in the previous review, of `e177323`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.5 | AsymptoticDimension §4.1 | on `main` | yes: the asymptotic dimension of a finitely generated group | README unchanged since `e177323` |
| 4.5 | AsymptoticDimension §4.2 | on `main` | yes: `ℤⁿ` embedded for every `n` gives infinite asymptotic dimension | unchanged |
| 4.5 | AsymptoticDimension §4.3 | on `main` | yes: a hyperbolic group has finite asymptotic dimension | unchanged |
| 4.5 | CoarseGeometryOfGroupsDictionary §4.1 | on `main` | yes: hyperbolicity by the four-point condition on a word metric | unchanged |

- Changed passages: none in `README.md`, `Suggested.lean` or `metadata.toml` (empty diff against `e177323`). `PROGRESS.md` (+9) and `STATUS.md` (+26, −18) are identical to `main`'s copies: generated text of `main`, not the pull request's.
- Source locators checked against the text: 0; the change adds none (see Not verifiable).
- Declarations opened: `x0Fun`, `x1Fun`, `thompsonSeq`, `exists_inv_mul_mul_eq`, `IsHyperbolicGroup`, `not_isHyperbolicGroup` in `TauCetiRoadmap/ThompsonGroupF/Suggested.lean`. The pinned Tau Ceti has no `ThompsonF` (searched the whole pinned tree), so no `*In Tau Ceti:*` line is owed.
- Cross-roadmap citations resolved: 4 of 4 on `main`; the READMEs of AsymptoticDimension and CoarseGeometryOfGroupsDictionary did not change since `e177323` (only their generated record files did).
- Dependency check: `depcheck: 162 roadmaps, 1076 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: 15 `sorry` warnings and nothing else; no `set_option`, no sorried data. `metadata.toml` has `topic = "math.GR"` and `core = true`.
- Fingerprints: 19 units of this folder classified, 0 unclassified, read as recorded; Layer 4, §4.3 and §4.5 `strengthened`, the 16 `editorial` ones as at `e177323` (their text is unchanged since). Record: no layer, section or item removed or renumbered (0 headings removed, 12 Lean declarations added, 0 removed).
- Pull request's text: its paragraph on this folder (the three suppliers no longer cited, the definitions of 4.3 and 4.5, CoarseGeometryOfGroupsDictionary §4.1 as a new supplier, the statements added to `Suggested.lean`) agrees with the head. Filed text: none found.

Overlap check: read LamplighterGroups, RightAngledArtinGroups, DehnFunctions, GrowthOfGroups, HyperbolicGroups, EndsOfGroups, AsymptoticDimension, CoarseGeometryOfGroupsDictionary. Nothing changed in what is shared: restricted wreath products in general stay with LamplighterGroups and growth with GrowthOfGroups (open); hyperbolic groups are owned by CoarseGeometryOfGroupsDictionary §4.1, which §4.5 cites. The one other open pull request that changes this roadmap merges cleanly with this head.

Source independence: changed passages only. 0 passages compared with 0 sources: the roadmap's text did not change, and none of the 3 sources could be read. Largest share: clayMargalit17, 12 of 22 locators. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: Thompson's group `F` is the standard test case for the amenability of finitely presented groups without free subgroups of rank two (README, Downstream consumers). Its presentations, normal form and simple commutator subgroup are those of Cannon, Floyd and Parry (1996), and its lack of free subgroups is due to Brin and Squier (1985), as the README cites them.

Scope: mainstream mathematics — geometric group theory; the change adds no section, target or source. Headlines: Cannon–Floyd–Parry, Enseign. Math. 42 (1996) (journal archive's record reached, text behind a login); Brin–Squier, Invent. Math. 79 (1985); Clay–Margalit (eds.), Princeton University Press (2017), as cited.

## Filed text

Filed text: none found.

## Not verifiable

- clayMargalit17, every locator: no legal copy of the book was found.
- cannonFloydParry96, every locator, among them Theorem 3.4 in the docstring of the two-relator presentation: the journal archive's copy of volume 42 (1996) requires a login, and no other legal copy was found.
- brinSquier85, Theorem 3.1: the publisher's copy is paywalled.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders listed `goals/GRH-items.md` and `goals/LMFDB-items.md`. Both are generated lists, and at this head each is identical to `main`'s present copy; they differ only from the older merge base, so merging changes neither file.

## Source issues

- none

## For the human reviewers

- Not tested: clayMargalit17 carries 12 of 22 locators and could not be read, so neither the wording nor the arrangement was compared with it. No locator of cannonFloydParry96 or brinSquier85 was checked.
- §4.5 rests on AsymptoticDimension §§4.1–4.3, on `main`. Those sections in turn need QuasiIsometries, EndsOfGroups and HyperbolicGroups (`TauCetiRoadmap/AsymptoticDimension/README.md`, *Needs:* lines of §§4.1 and 4.3), none of which is on `main`.
- `TauCetiRoadmap/ThompsonGroupF/STATUS.md` (from `main`) records Layer 1 and parts of Layers 2 and 4 as done in Tau Ceti beyond the pin; the pinned Tau Ceti has no `ThompsonF`, so the README carries no `*In Tau Ceti:*` lines and `Suggested.lean` still defines the group itself.

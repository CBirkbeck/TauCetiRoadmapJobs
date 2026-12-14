# Review of ArithmeticStatisticsPartII (pull request #4629 at 87bbd45)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `ff785d3`, with the pull request's title and description read against this head. The folder's one change against `main` (§1.7 cites EllipticCurves §8.1 in place of Layer 8) is covered by the description's sentence on citations that name a single section, and nothing the description says of this folder or of the sections it cites is contradicted by the head. No finding; one small correction on untouched text, carried from the previous review and not blocking, and nothing is left for a human to decide.

## C01 — Untouched text: README.md, §1.7, line 1171 cites EllipticCurves Layers 6–7 for variable-change naturality of the explicit 2-Selmer group, and neither layer states it

The proof route of the binary quartic parametrization carries the bijection from `E_{I',J'}` to `E_{A,B}` (rescaling by `u = 1/6`) with "(EllipticCurves Layers 6–7, variable-change naturality)", and the supplier contract at line 2166 lists "variable-change naturality" among what it requires from EllipticCurves Layers 1, 5–8. An implementer looking for that step finds no provider: in EllipticCurves at this head no line of Layer 6 or Layer 7 (§§7.1–7.3) mentions a change of variables, and in the pinned Tau Ceti none of the three files that mention `selmerGroup₂` has a variable-change lemma.

The step is elementary: under `x = u²x'`, `θ = u²θ'`, the class of `x − θ` changes by the square `u²`. A repair would state that compatibility as a target here (in §1.6) or as a unit at the end of EllipticCurves Layer 6, and cite it from line 1171 and from the contract at line 2166. This text is outside the change, so it belongs in a separate pull request and does not block.

## Previous findings

- The review of `ff785d3` had no finding (R-numbered). Its small correction C01 — not repaired: line 1171 still reads "(EllipticCurves Layers 6–7, variable-change naturality)"; untouched text, carried above as C01.

## Verified sound

**Adversarial table.** The folder did not change since `ff785d3`; the rows are for the statement that the one sentence changed against `main` qualifies, with values computed this round on a new instance.

| Statement | Instances and computed values | Result |
|---|---|---|
| Line 1169: "the minimal-pair condition is not needed" | `(A,B) = (0,64)`, not minimal (`2⁴∣0`, `2⁶∣64`): `I' = −48·0 = 0`, `J' = −1728·64 = −110592`; `4A³+27B² = 110592 ≠ 0`; `48∣I'`, `1728∣J'`. | Holds |
| Line 1169: minimality pins the curve in its class, as in EllipticCurves §8.1 | `(0,1)` minimal; `u = 2` gives `(0,64)`, not minimal; `u = 1/2` gives `(0,1/64)`, not integral; only `u = ±1` keep a minimal pair. | Holds; §8.1 states the predicate and uniqueness |
| Line 1166: `E_{2⁴I,2⁶J}` is `y² = x³ + 1296Ax + 46656B`, carried by `x ↦ 36x`, `y ↦ 216y` | `−27·(−48A) = 1296A`, `−27·(−1728B) = 46656B`; `216² = 36³ = 46656`, `1296·36 = 46656`; dividing gives `y² = x³ + Ax + B`. | Holds |
| `BinaryQuartic.mem_selmerGroup₂_iff` (Suggested.lean) | File unchanged; stated on `curveIJ I J`, no transport needed; elaborates with `sorry` warnings only. | Unchanged |

The rows of the previous review for the other statements stand as in the previous review, of `ff785d3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.7, binary quartic parametrization (line 1169) | EllipticCurves §8.1 | yes at this head (`#### 8.1 The minimal-pair integral short equation`); Layer 8 has §§8.1–8.7, as the description's "8 → 7" says | yes: minimal pair (no ℓ with `ℓ⁴∣A`, `ℓ⁶∣B`), existence and uniqueness in the ℚ-class | §8.1 unchanged since `ff785d3` |
| §1.7, same unit (*Needs:* line 1173) | ArithmeticStatisticsPartI §0.4, invariants height and eligible pairs | yes (PartI line 807) | yes: `ofCurve`, `E_{A,B} ↦ (−3A, −27B)` | PartI §0.4 changed since `ff785d3` only in how it cites EllipticCurves (§§8.1–8.2); the statement used is the same |
| §1.7, same unit (line 1171) | EllipticCurves Layers 6–7, variable-change naturality | layers exist | no | untouched text, C01 |

- Folder: `git diff ff785d3 87bbd45` is empty for it; against `main` the one changed line is README line 1169. No heading, layer or Lean declaration removed, renumbered or retitled against the merge base `66d1f26`.
- Pull-request text, read against this head: title (the pull request as a whole; no layer of this roadmap is divided, and the description claims none); "Citations elsewhere that name a single section's title or object now name that section … the rest stay layer citations" covers line 1169 and the layer citations this README keeps (EllipticCurves Layers 5, 6–7, 7, 1 and 5–8); "EllipticCurves: … 8 → 7" matches §§8.1–8.7; "against `main` it changes 87 READMEs" matches (87 READMEs among 91 files, the other four `Suggested.lean` files of other folders); the shared-folders block names #5417 for this folder with the rebase rule. No section, headline, declaration or supplier of this roadmap is removed or added, so nothing is left unstated. The quoted description is cut inside the shared-folders block; what follows was not read.
- Source locators: none fall in changed text this round (no line changed since `ff785d3`); the seeded sample's §1.7 passage was checked against [1] Lemma 3.4 and Theorem 3.5 in the previous review and is unchanged.
- Library declarations opened at the pins: the three Tau Ceti files mentioning `selmerGroup₂` (`AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/EtaleTwoDescent.lean`, `MordellWeil/SelmerGroup.lean`, `MordellWeil/RankBound.lean`), none with a variable-change lemma.
- Cross-roadmap citations resolved: 4 (EllipticCurves §8.1, Layers 6 and 7; ArithmeticStatisticsPartI §0.4).
- Automatic checks: all passed on this head; the one note is the bare `import Mathlib`, form only. Dependency check: `depcheck: 29 roadmaps, 130 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. Elaboration of Suggested.lean: nine `sorry` warnings (lines 152, 162, 173, 180, 189, 198, 205, 229, 243), nothing else.
- Overlaps: #5417 also changes this folder and merges cleanly with this pull request; no cited id dropped or defined only by an open revision.

Overlap check: read ArithmeticStatisticsPartIII, GenusOneCurvesAndJacobians, ArithmeticStatisticsPartI, ArithmeticStatisticsPartVI; nothing shared. The minimal-pair condition is owned by EllipticCurves §8.1 and cited from there by PartI §0.4 and by this README.

Source independence: changed passages only; no passage changed since `ff785d3`, so 0 passages compared this round (the previous review compared 1 passage with ref-1, none shared); largest share of locators [6] (Bhargava, Higher composition laws III), about 19 of 136; no layer added, removed or reordered, so contents not compared.

Research link: §§1.6–1.7 are the Birch–Swinnerton-Dyer correspondence between 2-Selmer elements and locally soluble integral binary quartics, which Bhargava–Shankar (2010, [1] Theorem 3.5) use to bound the average size of 2-Selmer groups and the average rank of elliptic curves over ℚ; rests on the README's statement of purpose and ref-1.

## Not verifiable

- #5417's change to this folder: no checkout of its head was given; the overlap report says it and this pull request merge cleanly.
- The part of the description after the cut of the quoted text (inside the shared-folders block): not read.

## Source issues

- none

## For the human reviewers

- none

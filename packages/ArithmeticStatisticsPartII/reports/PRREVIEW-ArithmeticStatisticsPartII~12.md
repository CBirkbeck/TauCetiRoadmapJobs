# Review of ArithmeticStatisticsPartII (pull request #4629 at ff785d3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The one changed sentence (§1.7, the binary quartic parametrization of the 2-Selmer group) cites EllipticCurves §8.1 instead of EllipticCurves Layer 8; §8.1 is the minimal-pair section this pull request creates by sectioning that layer, and the sentence's claims were recomputed on a non-minimal pair against [1] Lemma 3.4 and Theorem 3.5. The folder's text is the same as at the previously reviewed head, and the cited section, the dependency check and the elaboration were checked again at this head. No finding; one small correction on untouched text, for a separate pull request, and nothing is left for a human to decide.

## C01 — Untouched text: README.md, §1.7, line 1171 cites EllipticCurves Layers 6–7 for variable-change naturality of the explicit 2-Selmer group, and neither layer states it

The proof route of the binary quartic parametrization carries the bijection from `E_{I',J'}` to `E_{A,B}` (rescaling by `u = 1/6`) with "(EllipticCurves Layers 6–7, variable-change naturality)", and the supplier contract at line 2166 lists "variable-change naturality" among what it requires from EllipticCurves Layers 1, 5–8. An implementer looking for that step finds no provider: in EllipticCurves at this head, Layer 6 and Layer 7 (§§7.1–7.3) contain no statement about a change of variables acting on `selmerGroup₂`, `μ` or the local conditions (the phrase occurs only in Layers 4.5, 5 and later text), and in the pinned Tau Ceti none of the three files that mention `selmerGroup₂` has a variable-change lemma.

The step is elementary: under `x = u²x'`, `θ = u²θ'`, the class of `x − θ` changes by the square `u²`. A repair would state that compatibility as a target here (in §1.6) or as a unit at the end of EllipticCurves Layer 6, and cite it from line 1171 and from the contract at line 2166. This text is outside the change and does not block.

## Verified sound

**Adversarial table.** The diff changes one sentence of commentary; the rows cover that sentence, the statement it qualifies and the Lean headline for it. Values computed this round.

| Statement | Instances and computed values | Result |
|---|---|---|
| Line 1169: "the minimal-pair condition is not needed" | `(A,B) = (−16,0)`, not minimal (`2⁴∣16`, `2⁶∣0`): `I' = −48A = 768 = 48·16`, `J' = 0`; `4A³+27B² = −16384 ≠ 0`; Lemma 3.4's `48∣I'`, `1728∣J'` hold. | Holds |
| Line 1169: minimality pins the curve in its class, as in EllipticCurves §8.1 | `(−1,0)` minimal; `u = 2` gives `(−16,0)`, not minimal; `u = 1/2` gives `(−1/16,0)`, not integral; only `u = ±1` remain, as §8.1's uniqueness milestone says. | Holds; cited section matches |
| Line 1169: Lemma 3.4's hypotheses hold for `(2⁴I, 2⁶J)`, not in general for `(I,J)` | `A = 1`: `I = −3`, `48 ∤ 3`. Always `2⁴I = −48A`, `2⁶J = −1728B`, divisible by `2⁴·3`, `2⁶·3³` ([1] Lemma 3.4). | Holds |
| Line 1166: rescaled curve `y² = x³ + 1296Ax + 46656B`, carried by `x ↦ 36x`, `y ↦ 216y` | `curveIJ I J : y² = x³ − 27Ix − 27J`; `−27·(−48) = 1296`, `−27·(−1728) = 46656`; `36³ = 216² = 1296·36 = 46656`, giving `y² = x³ + Ax + B`. | Holds |
| Check at line 1179: `y² = x³ − x` has `#Sel₂ = 4` | `E(ℚ)[2] = {O,(0,0),(±1,0)}`, order 4; rank 0 and `Ш[2] = 0`, so `Sel₂ = E(ℚ)/2E(ℚ)` of order 4. | Holds |
| `BinaryQuartic.mem_selmerGroup₂_iff` (Suggested.lean) | Stated on `curveIJ I J`, so no transport is needed in Lean; file unchanged, elaborates with `sorry` warnings only. | Unchanged |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.7, binary quartic parametrization (line 1169) | EllipticCurves §8.1 | yes at this head (`#### 8.1 The minimal-pair integral short equation`), added by this pull request; Layer 8 on main is unsectioned | yes: `IsMinimalPairNF` (no ℓ with `ℓ⁴∣a₄`, `ℓ⁶∣a₆`), uniqueness of the equation in its ℚ-class | merges with its target |
| §1.7, same unit (*Needs:* line 1173) | ArithmeticStatisticsPartI §0.4, invariants height and eligible pairs | yes (PartI line 807) | yes: `ofCurve`, `E_{A,B} ↦ (−3A, −27B)` | — |
| §1.7, same unit (line 1171) | EllipticCurves Layers 6–7, variable-change naturality | layers exist | no | untouched text, C01 |

- Downstream use: binary quartic parametrization of the 2-Selmer group (line 1166), 7 clauses: `A, B ∈ ℤ`, `4A³+27B² ≠ 0` → Mathlib; invariants `(−3A, −27B)` → PartI §0.4; local solubility and `PGL2(ℚ)`-classes → §1.5; `z(g)` → §1.6; `selmerGroup₂` → Tau Ceti `WeierstrassCurve.Affine.selmerGroup₂`; transport to `E_{A,B}` → no provider (C01, untouched text); stabilizer → §1.6.
- Earlier review: it closed with no finding, so nothing needed repair; its one small correction (C01) is on untouched text and is carried here. The folder is identical at the head it read and at this head; the commit since then changes only AdicCoefficientsAndComparisons.
- Record: the merge base and this head have the same headings and Lean declarations; no layer or item removed, renumbered or retitled.
- Source locators checked against the text: 2 ([1] Lemma 3.4 and Theorem 3.5 with its second paragraph, printed p. 23; ref-1 lines 1272–1281). The seeded sample falls in the changed text only at §1.7.
- Library declarations opened at the pins: Tau Ceti `WeierstrassCurve.IsMinimalPairNF` (`AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean`); the files mentioning `selmerGroup₂` (`GaloisCohomology/Selmer/EtaleTwoDescent.lean`, `MordellWeil/SelmerGroup.lean`, `MordellWeil/RankBound.lean`), none with a variable-change lemma; `curveIJ` in Suggested.lean.
- Cross-roadmap citations resolved: 4 (EllipticCurves §8.1, Layers 6 and 7; ArithmeticStatisticsPartI §0.4).
- Automatic checks: all passed; the one note is the bare `import Mathlib`, form only. Dependency check: `depcheck: 35 roadmaps, 154 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. Elaboration of Suggested.lean: nine `sorry` warnings (lines 152, 162, 173, 180, 189, 198, 205, 229, 243), nothing else.
- Pull-request text: "Citations elsewhere that name a single section's title or object now name that section" covers this folder's only change; "against `main` it changes 87 READMEs" matches the head (87 files, all READMEs). No section, headline or supplier of this roadmap is removed or added. #5417 also changes this folder; the description's shared-folders block states that whichever merges second is rebased.

Overlap check: read ArithmeticStatisticsPartIII, GenusOneCurvesAndJacobians, ArithmeticStatisticsPartI, ArithmeticStatisticsPartVI; nothing shared. The minimal-pair condition is owned by EllipticCurves §8.1 and cited from there by PartI §0.4 and by this README.

Source independence: changed passages only; 1 passage compared with 1 source (ref-1 at Lemma 3.4 and Theorem 3.5), none shared; largest share of locators [6] (Bhargava, Higher composition laws III), about 19 of 136; no layer added, removed or reordered, so contents not compared.

Research link: §§1.6–1.7 are the Birch–Swinnerton-Dyer correspondence between 2-Selmer elements and locally soluble integral binary quartics, which Bhargava–Shankar (2010, [1] Theorem 3.5) use to bound the average size of 2-Selmer groups and the average rank of elliptic curves over ℚ; rests on the README's statement of purpose and ref-1.

## Not verifiable

- #5417's change to this folder: no checkout of its head was given; the overlap report says it and this pull request merge cleanly.

## Source issues

- none

## For the human reviewers

- none

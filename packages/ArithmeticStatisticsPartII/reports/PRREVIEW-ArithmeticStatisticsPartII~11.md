# Review of ArithmeticStatisticsPartII (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The one changed sentence (§1.7, the binary quartic parametrization of the 2-Selmer group) now cites EllipticCurves §8.1 instead of EllipticCurves Layer 8. This pull request creates §8.1 by sectioning that layer, and it is the minimal-pair section the sentence means. The sentence's claim that minimality is not needed holds: it was checked on a non-minimal pair against [1] Lemma 3.4 and Theorem 3.5. No finding. There is one small correction, on untouched text, for a separate pull request, and nothing is left for a human to decide.

## C01 — Untouched text: README.md, §1.7, line 1171 cites EllipticCurves Layers 6–7 for variable-change naturality of the explicit 2-Selmer group, and neither layer states it

The proof route of the binary quartic parametrization moves the bijection from `E_{I',J'}` to `E_{A,B}` (rescaling by `u = 1/6`) "(EllipticCurves Layers 6–7, variable-change naturality)". The supplier contract at line 2166 also lists "variable-change naturality" among what it requires from EllipticCurves Layers 1, 5–8. An implementer looking for that step finds no provider. EllipticCurves Layer 6 (the Mordell–Weil, height and explicit 2-descent bullets) and Layer 7 (§§7.1–7.3) say nothing about a change of variables acting on `selmerGroup₂`, `μ` or the local conditions. Layer 6's explicit-descent bullet names only the explicit/cohomological comparison. In the pinned Tau Ceti, no file that defines or uses `selmerGroup₂` or `μ` has a variable-change lemma. The point-group isomorphism `WeierstrassCurve.Affine.Point.addEquivVariableChange` is the only variable-change result nearby.

The step itself is elementary: under `x = u²x'`, `θ = u²θ'`, the class of `x − θ` changes by the square `u²`. A repair would state that compatibility as a target here (in §1.6, beside the stabilizer and point-quartic statements) or as an addition at the end of EllipticCurves Layer 6, and cite it from line 1171 and from the contract at line 2166. This text is outside the change and does not block.

## Verified sound

**Adversarial table.** The diff changes one sentence of commentary. The rows cover that sentence, the statement it qualifies, and the Lean headline for that statement. All values were computed this round.

| Statement | Instances and computed values | Result |
|---|---|---|
| Line 1169: "the minimal-pair condition is not needed" | `(A,B) = (−16,0)`, not minimal (`2⁴∣16`, `2⁶∣0`). `I' = 768 = 48·16`, `J' = 0`, so Lemma 3.4's `48∣I'`, `1728∣J'` hold. `4A³+27B² = −16384 ≠ 0`. `E_{−16,0} ≅ E_{−1,0}` (`u = 2`), and `#Sel₂ = 4` for both. | Holds |
| Line 1169: minimality "pins the curve within its isomorphism class", as in EllipticCurves §8.1 | `(−1,0)` is minimal. `u = 2` gives `(−16,0)`, not minimal; `u = 1/2` gives `(−1/16,0)`, not integral. Only `u = ±1` keeps it, as §8.1's uniqueness milestone states. | Holds; cited section matches |
| Line 1169: Lemma 3.4's hypotheses hold for `(2⁴I, 2⁶J)` and not in general for `(I,J)` | `A = 1`: `I = −3`, and `48 ∤ 3`. In general `2⁴I = −48A` and `2⁶J = −1728B`, divisible by `2⁴·3` and `2⁶·3³` ([1] Lemma 3.4, p. 23). | Holds |
| Line 1166: rescaled curve `y² = x³ + 1296Ax + 46656B`, carried over by `x ↦ 36x`, `y ↦ 216y` | Convention `curveIJ I J : y² = x³ − 27Ix − 27J` (Suggested.lean). `−27·(−48) = 1296`, `−27·(−1728) = 46656`, `36³ = 216² = 46656`, `1296·36 = 46656`, which gives `y² = x³ + Ax + B`. | Holds |
| Check at line 1179: `y² = x³ − x` has `#Sel₂ = 4` | `E(ℚ)[2] = {O,(0,0),(±1,0)}`, order 4. Rank 0 (1 is not congruent) and `Ш[2] = 0`, so `Sel₂ = E(ℚ)/2E(ℚ)`, order 4. | Holds |
| `BinaryQuartic.mem_selmerGroup₂_iff` (Suggested.lean, §1.6/§1.7 headline) | Stated on `curveIJ I J` with `NeZero (4I³ − J²)`, so no transport is needed in Lean. It elaborates unchanged, with a `sorry` warning at its line. | Unchanged |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.7, binary quartic parametrization (line 1169) | EllipticCurves §8.1 | yes, at this head (`#### 8.1 The minimal-pair integral short equation`), added by this pull request; Layer 8 on main is unsectioned | yes: `IsMinimalPairNF` (no ℓ with `ℓ⁴∣a₄`, `ℓ⁶∣a₆`) and uniqueness of the equation in its ℚ-class | merges together with its target |
| §1.7, same unit (*Needs:* line 1173) | ArithmeticStatisticsPartI §0.4, invariants height and eligible pairs | yes (PartI line 807); ids unchanged by this pull request | yes: `ofCurve`, `E_{A,B} ↦ (−3A, −27B)` | — |
| §1.7, same unit (line 1171) | EllipticCurves Layers 6–7, variable-change naturality | layers exist | no | untouched text, C01 |
| §1.7, quartic of a plane cubic (*Needs:* line 1095) | ArithmeticStatisticsPartI §0.3, binary quartic form and invariants | yes (PartI lines 409, 463) | yes | — |

- Downstream use: binary quartic parametrization of the 2-Selmer group (line 1166), 7 clauses. `A, B ∈ ℤ` with `4A³+27B² ≠ 0` → Mathlib. Invariants `(−3A, −27B)` → PartI §0.4. Local solubility and `PGL2(ℚ)`-classes → §1.5. `z(g)` → §1.6 cubic invariant. `selmerGroup₂` → Tau Ceti `WeierstrassCurve.Affine.selmerGroup₂`. Transport to `E_{A,B}` → no provider (C01). Stabilizer → §1.6.
- Earlier review: the last review of this folder closed with no open finding, so nothing needed repair this round.
- Record: the merge base and this head have the same headings and Lean declarations; no layer or item was removed, renumbered or retitled. Main has not changed this folder or EllipticCurves since `66d1f26`.
- Source locators checked against the text: 2 ([1] Lemma 3.4 and Theorem 3.5 with its second paragraph, printed p. 23; ref-1 lines 1272–1286). The seeded sample falls in the changed text only at §1.7.
- Library declarations opened at the pins: Tau Ceti `WeierstrassCurve.IsMinimalPairNF` (`AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean`), `WeierstrassCurve.selmerGroupTwoMulEquivSelmerGroup₂` (`GaloisCohomology/Selmer/EtaleTwoDescent.lean`), `Point.addEquivVariableChange` (used in `MordellWeil/FinitelyGenerated.lean`); `curveIJ` in Suggested.lean.
- Cross-roadmap citations resolved: 5. They are EllipticCurves §8.1, Layer 6 and Layer 7, and ArithmeticStatisticsPartI §0.3 and §0.4. This pull request's edits to PartI and GeometryOfNumbersAndQuadraticArithmetic change only citations, not ids this README cites, and its EllipticCurves edit only adds section headings.
- Automatic checks: all passed; the one note is the bare `import Mathlib`, form only. Dependency check (the brief's command): `depcheck: 35 roadmaps, 154 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. Elaboration: `lake env lean` on Suggested.lean gives nine `sorry` warnings (lines 152, 162, 173, 180, 189, 198, 205, 229, 243) and nothing else.
- Pull-request text: the description's sentence that citations naming a single section's object now name that section covers this folder's only change. "Against `main` it changes 87 READMEs" matches the head (87 files, all READMEs). No section, headline or supplier of this roadmap was removed or added. #5417 also changes this folder; the description's merge-order block says whichever merges second is rebased.

Overlap check: read ArithmeticStatisticsPartIII, GenusOneCurvesAndJacobians, ArithmeticStatisticsPartI, ArithmeticStatisticsPartVI; nothing shared. The minimal-pair condition is owned by EllipticCurves §8.1 and cited from there by PartI §0.4 and by this README. GenusOneCurvesAndJacobians and PartIII cite §§1.5–1.7 and §1.14 here as owner.

Source independence: changed passages only; 1 passage compared with 1 source (ref-1 at Lemma 3.4 and Theorem 3.5), none shared. The largest share of locators is [6] (Bhargava, Higher composition laws III), about 19 of 136. No layer was added, removed or reordered, so the contents were not compared.

Research link: §§1.6–1.7 are the Birch–Swinnerton-Dyer correspondence between 2-Selmer elements and locally soluble integral binary quartics. Bhargava–Shankar (2010, [1] Theorem 3.5, §3.1) use it to bound the average size of 2-Selmer groups and the average rank of elliptic curves over ℚ. This rests on the README's statement of purpose and on ref-1.

## Not verifiable

- #5417's change to this folder: no checkout of its head was given. The overlap report says it and this pull request merge cleanly.

## Source issues

- none

## For the human reviewers

- none

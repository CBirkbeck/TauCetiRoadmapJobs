# Review of PotentialAutomorphyDworkMotivesPartII (pull request #5059 at 89b57a9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `b1afaa5`. The change replaces the declared supplier gap for twisted modular curves over number fields by citations of the new ModularCurvesPartII §6.8 in §§9.11–9.12, the Layer 9 dependencies and the supplier contract; the folder and §6.8 are the same as at the head the previous review read. §6.8 states everything §§9.11–9.12 take from it (over any field of characteristic zero, any level `r ≥ 3`, geometric irreducibility, `SL₂(𝔽_p)` monodromy for `p ∤ r`), and both uses meet its hypotheses. Accepted with no findings and three small corrections, none blocking: the two of the previous review, which this head does not repair, and one remark on the four supplier gaps the roadmap already had on `main`. Nothing is left for a human to decide.

## C01 — The description states no order against the seven open pull requests that rewrite the same lines of this README

Whoever merges second has to resolve the conflict by hand, and the description settles the order for AnticyclotomicLocalUnits, FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII and GeometricSatakeAndFusionPartII but not for this README. At their heads, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 each rewrite the *Needs:* lines of §9.11 (line 1511) and §9.12 (line 1535), turning "ModularCurves §5C" into "ModularCurves §5.3" (ModularCurves' table of former labels maps Layer 5C to 5.3), and each still carries the gap sentences and the "must provide" contract that this pull request replaces (lines 1513, 1537, 1735); #4629 also changes "EllipticCurves Layer 3" to "EllipticCurves §3.3" in the proof sketches. One sentence in the description would do, of the kind it already has for the other READMEs: whichever merges second keeps both edits on each line (`ModularCurves §5.3; ModularCurvesPartII §§5.14, 6.8`) and keeps the gap removed.

## C02 — The scope bullet on the twisted modular curve does not name ModularCurvesPartII §6.8

`## Scope and ownership` is where a reader looks for what the roadmap takes from others, and its bullet at line 1631 still reads "the twisted modular curve `Y(ρ)`: ModularCurves §5C and ModularCurvesPartII §5.14". Both of those are over `ℚ` (ModularCurves §5.3 builds `V_ρ/ℚ`; ModularCurvesPartII §5.14 opens with `V_ρ/ℚ`), while §§9.11–9.12 use the curve over `F₄` and `F₅`, and since this change they take it from ModularCurvesPartII §6.8. Would add to the bullet "and, over a field of characteristic zero, with the mod-`p` monodromy of its universal curve, ModularCurvesPartII §6.8".

## C03 — Untouched text: four supplier contracts remain declared as gaps (README lines 388, 1233, 1266 and the contracts at lines 1683, 1705, 1719, 1721)

The roadmap had these on `main` and this change does not touch them: the Griffiths residue description of the Hodge filtration (addressed to ComplexComparisonPartII), the specialization of the tame character at a local point (LefschetzPencilsAndVanishingCycles), and crystalline companions on curves and the slope bound for indecomposable convergent `F`-isocrystals (both PadicDifferentialEquationsAndRigidCohomology). Each is used as if supplied, in §2.1, in step (2) of §7.10 and in §7.12. For a separate pull request, the same repair as here: state each in its supplier as a new section at the end of the layer whose subject it is and cite it, or state it in this roadmap if it is special to it.

<details><summary>What was checked</summary>

The diff was read in full (the *Needs:* lines and use sentences of §§9.11 and 9.12, the proof sketch of §9.12(2), the Layer 9 dependencies, the ModularCurvesPartII contract) against ModularCurvesPartII §6.8 at this head, items (1)–(4), its route and its Checks; the untouched text it affects (the statement and proof sketch of §9.11, §9.9 for the primes, the scope and contract sections) was read as well. The seeded sample does not fall in the changed text; the locators of §§9.11–9.12 were checked against the arXiv v3 text of Boxer–Calegari–Gee–Newton–Thorne (pp. 40, 62, 66–67). Automatic checks: every text check passes, the dependency check reports no problem, and `Suggested.lean`, unchanged, elaborates with nine `sorry` warnings and nothing else. Earlier findings: the previous review had none; its two small corrections are not repaired (C01, C02).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §9.11, §9.12 | ModularCurvesPartII §6.8 | yes, added by this pull request at the end of Layer 6 | yes | (1) curve and universal pair over a char-0 field, (3) geometric irreducibility, (4) `SL₂(𝔽_p)` for `p ∤ r` |
| §9.11, §9.12 | ModularCurvesPartII §5.14 | yes | yes, over `ℚ` | `X(ρ)` and the connectedness comparison; the number-field case is §6.8 |
| §9.11, §9.12 | ModularCurves §5C | yes, as §5.3 through the table of former labels | yes, over `ℚ` | `Y(ρ)` for `N ≥ 3` |
| §9.11, §9.12 | EllipticCurves Layers 3–4 | yes | yes | ordinary/supersingular; potentially good reduction and Néron–Ogg–Shafarevich |
| §9.11, §9.12 | PotentialModularityAndCompatibleSystems §2.20 | yes | yes | `T` smooth, geometrically irreducible; `S₀`, `L_v`, `Ω_v`, avoidance field, surjective `f` |
| §9.12 | PotentialModularityAndCompatibleSystems §1.7 | yes | yes | linear-algebra operations on families |
| §9.11, §9.12 | LocalGaloisDeformationRings §§6.8, 6.19 | yes | yes | the relation "connects"; the models `ρ_{n,m,0}` |

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Contract line 1735 (changed) against ModularCurvesPartII §6.8 | `F` a number field; `r = 3`; `r = pq`; `p ∤ r` | Contract: smooth, geometrically connected, monodromy `SL₂(𝔽_p)`. §6.8: (1) smooth affine, (3) connected and irreducible, (4) `e_p`-preserving group | §6.8 covers every clause, for any char-0 field | none |
| §9.11 use of §6.8 | `T = Y(r̄_{CM,𝔯}^∨)` over `F₄`, `m = 2`, `n ≥ 1` | `r > 2nm+1 ≥ 5` prime, so `r ≥ 7 ≥ 3`; `N > 100nm+100 ≥ 300`, `p ≡ −1`, `r ≡ 1 (mod N)` force `p ≠ r`; `det = (ε̄_r⁻¹)⁻¹ = ε̄_r` | hypotheses of §6.8 met; (3), (4) give what the sketch uses | none |
| §9.12(2) use of §6.8 | `ρ = (H¹(A_aux, 𝔽_p) × ρ̄_{A,q})^∨`, level `pq` | determinants `ε̄_p⁻¹`, `ε̄_q⁻¹` (§9.9), dual gives `ε̄_p · ε̄_q`, the mod-`pq` character; `q ∉ {p, r, p₀}`, `pq ≥ 7·11 ≥ 3`; only (1), (3) used | hypotheses met | none |
| §6.8(4), degenerate cases | `p = 2`, `r` odd; `p ∣ r`; `r = 2`; over `F` not `F̄` | `#SL₂(𝔽₂) = 6 = #GL₂(𝔽₂)`; `p ∣ r`: trivial; `r = 2`: `[−1]` fixes the level, not free; over `F` determinant `ε̄_p ≠ 1` | agree with the contract's `p ∤ r`, `r ≥ 3`, "geometric" | none |
| §6.8(4), change of level | `r = 3`, `p = 5`, `x, y ∈ E[3] ⊂ E[15]` | `e₁₅(x, y) = e₃(x, y)⁵ = e₃(x, y)²`, primitive since `5` is prime to `3`; mixed terms of coprime order are `1` | `rp`-frame value fixed by its components; `S_p ≅ Y(rp, ζ″)` | none |
| §9.12 locators | BCGNT25 proof of Thm 6.2.4, p. 67; §4.1, p. 40 | `S_aux`, `S_UA` at lines 3318–3338, avoidance field `B′·F₅` (line 3323); §4.1 takes `n > 2` (line 1977) | supported; the README's remark on the avoidance field matches | none |
| §9.11 locators | BCGNT25 Prop. 6.2.3(13), p. 62; proof of Thm 6.2.4, pp. 66–67 | `m = 2`: image `GL₂(𝔽_p)`, disjoint projective fields (lines 3079–3083); level-`r` case left to the reader (lines 3293–3296) | supported | none |
| Scope bullet line 1631 (C02) | curve over `F₄`, `F₅` | names ModularCurves §5C and ModularCurvesPartII §5.14 (both over `ℚ`); §6.8 absent | incomplete pointer | C02 |

Downstream use: the level-`r` curve of §9.11, 4 clauses: the curve over `F₄` and its moduli → ModularCurvesPartII §6.8(1); smooth and geometrically irreducible → §6.8(1), (3); `SL₂(𝔽_p)` geometric monodromy of the universal curve → §6.8(4); local points from `D_v` → §9.7(vi), §9.13.

- Source locators checked against the text: 5 (BCGNT25 printed pp. 40, 62, 66, 67; the printed numbers agree with the running heads).
- Cross-roadmap citations resolved: 7 rows above; ModularCurvesPartII has one unit 6.8 and its Downstream consumers name this roadmap; ModularCurves maps "Layer 5C" to 5.3.
- `main` has moved since the merge base but changed neither this folder, ModularCurves nor ModularCurvesPartII; the head merges into it without conflict. Neither folder changed since the head the previous review read.
- Dependency check: `depcheck: 34 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Checks rerun: every text check 0; only the check for files outside the folder reports lines, in the pull request's other folders. Elaboration with `lake env lean`: nine `sorry` warnings (lines 83, 116, 172, 191, 211, 230, 265, 276, 286), nothing else. No Lean declaration changed, so the padding probe and the `#check @name` comparison stand as before.
- Overlaps: no open pull request drops an id this README cites; this pull request drops none; seven open heads rewrite lines 1511 and 1535 (C01), read at their heads.
- Record: no layer or item removed, renumbered or retitled against the README at the merge base (0 headings removed or added).

Overlap check: read PotentialAutomorphyInfrastructurePartII, EllipticCurveModularityImaginaryQuadratic, ModularityAndLanglandsExtensions; the one object the change touches, the twisted modular curve over a number field, is owned by ModularCurvesPartII §6.8 and cited here; nothing shared with this roadmap's own targets.

Source independence: changed passages only; 4 passages compared with 1 source (BCGNT25), none shared (the contract line repeats the README's own earlier sentence); largest share QIAN23, 53 of 179 locators, as counted in the previous review; no layer added, removed or reordered, so contents not compared again.

Research link: Layer 9 builds the switching theorems and auxiliary compatible systems of Qian (2021), potential automorphy for `GL_n`, and of Boxer–Calegari–Gee–Newton–Thorne (2023), proof of Theorem 6.2.4, toward Ramanujan and Sato–Tate for Bianchi modular forms; rests on the README's summary and on BCGNT25 §6.2.

## Not verifiable

- none (the changed text cites only roadmaps and BCGNT25, whose text was read).

Automatic checks set aside as false positives: the check for files changed outside the folder, rerun by hand, reported changed lines in the other roadmap folders of this pull request, which are its own and have their own reviews.

## Source issues

- **Gap** in BCGNT25 at proof of Theorem 6.2.4, printed pp. 67–68: the source says the avoidance field for the construction of `S_UA` is `B′·F₅`, and later uses that the image of the mod-`p` auxiliary representation is unchanged over `F₆`; it should be `B′·F₅` enlarged by the field that representation cuts out; affects the proof.

## For the human reviewers

- none

# Review of PotentialAutomorphyDworkMotivesPartII (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `b1afaa5`. The change replaces the declared supplier gap for twisted modular curves over number fields with citations of the new ModularCurvesPartII §6.8 (in §§9.11–9.12, the Layer 9 dependencies and the supplier contract). §6.8 states everything §§9.11–9.12 take from it, at a greater generality: a field of characteristic zero, any level `r ≥ 3`, geometric irreducibility, and `SL₂(𝔽_p)` monodromy for `p ∤ r`. Both uses meet its hypotheses. Accepted with no findings and two small corrections (the order against seven open pull requests that rewrite the same lines, and a scope bullet that does not name §6.8); nothing new is left for a human to decide. The previous review had no findings to check.

## C01 — The description states no order against seven open pull requests that rewrite the same lines of this README

When both sides merge, the conflict has to be resolved by hand, and the description's only remark on it ("The new units sit at the ends of layers, away from existing text") covers the new supplier units, not the edits to this README, which sit in the middle of existing lines. At their heads, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 each rewrite the *Needs:* lines of §9.11 (line 1511) and §9.12 (line 1535), changing "ModularCurves §5C" to "ModularCurves §5.3", the label ModularCurves now uses (its renumbering table maps 5C to 5.3). #4629 also rewrites the §9.12 proof sketch (line 1539, "EllipticCurves Layer 3" to "EllipticCurves §3.3"), and this pull request edits that line too. A sentence in the description saying which side is rebased on the other would settle it, for instance that whichever merges second keeps both edits (`ModularCurves §5.3; ModularCurvesPartII §§5.14, 6.8`).

## C02 — The scope bullet on the twisted modular curve does not name ModularCurvesPartII §6.8

`## Scope and ownership` is where the README lists what it takes from other roadmaps, and its bullet at line 1631 still gives "the twisted modular curve `Y(ρ)`: ModularCurves §5C and ModularCurvesPartII §5.14". Both of those cover only curves over `ℚ`. Since this change, §§9.11–9.12 and the supplier contract take the curve over a number field, with its mod-`p` monodromy, from ModularCurvesPartII §6.8. Would add "and, over a field of characteristic zero with the mod-`p` monodromy of its universal curve, ModularCurvesPartII §6.8".

<details><summary>What was checked</summary>

The diff was read in full: the *Needs:* lines and use sentences of §§9.11 and 9.12, the proof sketch of §9.12(2), the Layer 9 dependencies and the ModularCurvesPartII contract. It was checked against ModularCurvesPartII §6.8 at this head, items (1)–(4). The untouched text it affects was read as well: the proof sketch of §9.11 and the scope and contract sections. The seeded sample falls in the changed text only at §9.12. Its locators, and those of §9.11, were checked against the arXiv v3 text of Boxer–Calegari–Gee–Newton–Thorne (pp. 40, 62, 66–67). Automatic checks: every text check passes; the dependency check reports no problem; `Suggested.lean` is unchanged and elaborates with nine `sorry` warnings and nothing else. Earlier findings: none were open.

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Contract line 1735 (changed) against ModularCurvesPartII §6.8 | `F` a number field; `r = 3`, `r = pq`; `p ∤ r` | Contract: smooth, geometrically connected, monodromy `SL₂(𝔽_p)`. §6.8: (1) smooth affine curve, (3) geometrically connected and irreducible, (4) `e_p`-preserving group | §6.8 is more general (any char-0 field) and covers every clause | none |
| §9.11 use of §6.8 (changed use sentence) | `T = Y(r̄_{CM,𝔯}^∨)` over `F₄` | `r > 2nm+1 = 5` prime, so `r ≥ 7 ≥ 3`; `p ≡ −1`, `r ≡ 1 (mod N)`, `N > 500`, so `p ≠ r`; `det = (ε̄_r^{−1})^{−1} = ε̄_r`; coefficients `𝔽_r` (BCGNT25 line 3298) | Hypotheses of §6.8 met; (3), (4) give what the sketch uses | none |
| §9.12(2) use of §6.8 (changed sketch) | `ρ = (H¹(A_aux,𝔽_p) × ρ̄_{A,q})^∨`, level `pq` | `det = ε̄_p · ε̄_q`, the mod-`pq` cyclotomic character; `pq ≥ 7·7 ≥ 3`; only (1), (3) are used | Hypotheses met | none |
| §6.8(4) monodromy, degenerate cases | `p = 2`, `r` odd; `p = 3`; `p ∣ r`; `r = 2` | `|SL₂(𝔽₂)| = 6 = |GL₂(𝔽₂)|`; `|SL₂(𝔽₃)| = 24` of `48`; `p ∣ r`: trivial monodromy over `F̄`; `r = 2`: `[−1]` fixes level, excluded by `r ≥ 3` | Consistent with the contract's `p ∤ r`, `r ≥ 3` | none |
| §6.8(4) proof, change of level | `x, y ∈ E[r] ⊂ E[rp]`, `r = 3`, `p = 5` | `e₁₅(x,y) = e₃(5x,y) = e₃(x,y)²`, primitive; cross terms trivial (coprime orders) | Frame value `ζ″` determined; `S_p ≅ Y(rp,ζ″)` holds | none |
| §9.12 (sampled) locators | BCGNT25 proof of Thm 6.2.4, p. 67; §4.1, p. 40 | `S_aux`, `S_UA` built at lines 3318–3338, avoidance field `B′·F₅` (line 3323); §4.1 assumes `n > 2` (line 1977) | Supported; the README's remark on the avoidance field matches the text | none |
| §9.11 locators | BCGNT25 Prop. 6.2.3(13), p. 62; proof of Thm 6.2.4, pp. 66–67 | `m = 2`: image `GL₂(𝔽_p)` and disjoint projective fields (lines 3079–3083); level-`r` modular curve case left to reader (lines 3293–3296) | Supported | none |
| Scope bullet line 1631 (C02) | the twisted curve over `F₄`, `F₅` | Lists ModularCurves §5C (over `ℚ`), ModularCurvesPartII §5.14 (over `ℚ`); §6.8 not named | Incomplete pointer | C02 |

Downstream use: §9.11's level-`r` curve, 4 clauses: curve over `F₄` and its moduli → ModularCurvesPartII §6.8(1); smooth and geometrically irreducible → §6.8(1), (3); `SL₂(𝔽_p)` geometric monodromy of the universal curve → §6.8(4); local points from `D_v` → §9.7(vi), §9.13.

- Source locators checked against the text: 5 (BCGNT25 pp. 40, 62, 66, 67, and the p. 68 verification of (13)).
- Cross-roadmap citations resolved: ModularCurvesPartII §6.8 (added at this head, heading "Twisted curves over a field of characteristic zero and their mod-p monodromy") and §5.14; ModularCurves §5C, which ModularCurves' renumbering table maps to §5.3. No other "6.8" unit exists in ModularCurvesPartII; its Downstream consumers now name §§9.11–9.12 here.
- Main has not changed this folder or ModularCurvesPartII since the merge base. The head merges into current main cleanly.
- Dependency check: `depcheck: 34 roadmaps, 179 edges, 0 problem(s)`. No UPWARD or CYCLE line. ModularCurvesPartII is line 79 of the merge order, this roadmap line 275; both are on main.
- Gate rerun: every text check 0; only the check for files outside the folder flags the 22 sibling folders, which are this pull request's own. Elaboration with `lake env lean`: nine `sorry` warnings (lines 83, 116, 172, 191, 211, 230, 265, 276, 286), nothing else. No Lean declaration was changed, so the padding probe and the `#check @name` comparison stand as in the previous review.
- No gap counts remain to update. The four remaining contracts (lines 1683, 1705, 1719, 1721) keep their tokens. The board's design plan still lists the closed slug `twisted-modular-curve-over-number-fields`.
- Overlaps: no open pull request drops an id this README cites. This pull request drops no id. Seven open heads conflict in lines 1511 and 1535 (C01).

Overlap check: read PotentialAutomorphyInfrastructurePartII, EllipticCurveModularityImaginaryQuadratic and ModularityAndLanglandsExtensions. The object the change touches is the twisted modular curve over a number field. This roadmap does not own it: it cites ModularCurvesPartII §6.8. ModularityAndLanglandsExtensions §2.23 also states the curve over a number field, for prime level `q ≥ 7` and without monodromy, which is a second statement for ModularCurvesPartII's review to settle. EllipticCurveModularityImaginaryQuadratic §0.2 owns only levels 3 and 5. Nothing is shared with this roadmap's own targets.

Source independence: changed passages only; 4 passages compared with 1 source (BCGNT25), none shared. The contract line repeats the README's own earlier sentence for the gap. Largest share QIAN23, 53 of 179 locators, as in the previous review. The diff adds, removes or reorders no layer, so the contents were not compared again (previous result: independent of QIAN23).

Research link: Layer 9 builds the switching theorems and auxiliary compatible systems used in Qian (2021) for potential automorphy of `GL_n` and in Boxer–Calegari–Gee–Newton–Thorne (2023), proof of Theorem 6.2.4, toward Ramanujan and Sato–Tate for Bianchi modular forms. This rests on the README's summary and on BCGNT25 §6.2.

## Not verifiable

- none (the changed text cites only roadmaps and BCGNT25, which is in the cache).

Automatic checks set aside as false positives: when rerun, the check for files changed outside the folder flagged the 22 other roadmap folders that this pull request changes, which are its own.

## Source issues

- **Gap** in BCGNT25 at proof of Theorem 6.2.4, printed pp. 67–68: when it constructs `S_UA` the source avoids only `B′·F₅`, yet later asserts that the image of `r_aux,p` does not shrink on `G_{F₆}`; the avoidance field should also contain the field cut out by `r_aux,p`; affects the proof.

## For the human reviewers

- none

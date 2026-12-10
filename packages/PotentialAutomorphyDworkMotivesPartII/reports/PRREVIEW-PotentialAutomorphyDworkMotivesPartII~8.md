# Review of PotentialAutomorphyDworkMotivesPartII (pull request #5289 at e8a2a56)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 10 changed lines since `e63e000`. The change replaces the declared gap for the Drinfeld–Kedlaya slope bound with citations of the new PadicDifferentialEquationsAndRigidCohomology §RD.3.55 in §7.12, the Layer 7 dependencies, the scope section and the supplier contract. These were read against §RD.3.55 at this head and against Drinfeld–Kedlaya Theorem 1.1.5, §4.2 and §5. One finding (P2): §RD.3.55 covers only F-isocrystals over `W(k)[1/p]`, but §7.12 applies it to Abe's companions, which have `ℚ̄_p`-coefficients. Drinfeld–Kedlaya need a separate argument for that step (Proposition 4.2.3, Corollary 4.2.4), and neither §7.12 nor §RD.3.55 states it. There is one small correction (the three supplier gaps inherited from `main`, in untouched text) and no format note. Nothing is left for a human to decide.

## R01 (P2) — §7.12 applies §RD.3.55 to companions with `ℚ̄_p`-coefficients, which §RD.3.55 does not cover

Part (iii) of §7.12 now rests on a supplier section that does not state what it is used for. An implementer who follows the citation reaches a theorem whose hypotheses the objects in hand do not meet. The use sentence at line 1266 says §RD.3.55 is applied "for the indecomposable convergent `F`-isocrystals obtained from the companions". The new contract at line 1721 and §RD.3.55 itself (its statement and its second *Hypotheses* bullet) fix `K = W(k)[1/p]` with the Witt-vector Frobenius. They also take indecomposability in the category of convergent F-isocrystals on `X`, with no coefficient action.

The companions are not such objects. The contract at line 1719 asks for an overconvergent F-isocrystal whose Frobenius polynomials are the images of the `ℓ`-adic ones under `ℚ̄_ℓ ≅ ℚ̄_p`. Drinfeld–Kedlaya §5.1 (p. 11) takes them from Abe as objects of `F-Isoc†(X) ⊗_{ℚ_p} ℚ̄_p`, that is, objects with an action of a finite extension `L/ℚ_p`. Applying §RD.3.55 to the underlying object does not work directly, because forgetting the `L`-action does not preserve indecomposability. The unit object with its `L`-action has rank one over `L` and is indecomposable, but for `[L : ℚ_p] = d` its underlying object is the direct sum of `d` copies of the unit object. Drinfeld–Kedlaya prove the coefficient case separately (Remark 4.2.2 and Proposition 4.2.3 with Corollary 4.2.4, p. 11). Their argument goes through the central-idempotent form, Propositions 4.1.1 and 4.1.3 (pp. 10–11), and their own proof of Theorem 1.3.3 invokes Corollary 4.2.4 at exactly this point (§5.1, p. 11). The description of the pull request says this step is left with the consumer, but the README states it nowhere: not in the statement, the proof sketch or the use sentence of §7.12.

Either of two changes would repair it:

- **State the step in §7.12.** Add after the use sentence of line 1266: "The companions lie in `F-Isoc(C) ⊗_{ℚ_p} L` for a finite `L/ℚ_p`. If their generic slopes had a gap greater than one, then by §RD.3.55 the indecomposable summands of the underlying object would fall on the two sides of the gap. The underlying object has the same slopes, with multiplicities multiplied by `[L : ℚ_p]`. No nonzero map runs between the two parts, so the projector onto one part is central, hence `L`-linear, and splits the companion (Drinfeld–Kedlaya, Remark 4.2.2, Propositions 4.1.1, 4.1.3 and 4.2.3, Corollary 4.2.4, pp. 10–11)." Add the Hom vanishing between disjoint slopes, PadicDifferentialEquationsAndRigidCohomology §RD.1.37, to the *Needs:* line.
- **Widen §RD.3.55.** In this pull request, add to §RD.3.55 a clause for `F-Isoc(X) ⊗_{ℚ_p} L` and for its colimit over `L`, with the same locators. Then let the contract at line 1721 and the sentence at line 1266 say that this clause is the one used.

## C01 — Untouched text: three supplier contracts are still declared as gaps (README lines 388–390, 1233 and 1266; contracts at lines 1683, 1705 and 1719)

These gaps were already on `main`, and this change does not alter them. The first is Griffiths' residue description of the Hodge filtration (ComplexComparisonPartII), used in §2.1. The second is the specialization of the tame character at a local point (LefschetzPencilsAndVanishingCycles), used in step (2) of §7.10. The third is crystalline companions on curves (PadicDifferentialEquationsAndRigidCohomology), used in §7.12. The previous review raised four such gaps; this pull request closes the slope-bound one. The repair, in a separate pull request, is the same as here: state each one in its supplier as a new section at the end of the layer whose subject it is, and cite it. A statement special to this roadmap would instead be stated here.

<details><summary>What was checked</summary>

The diff was read in full against PadicDifferentialEquationsAndRigidCohomology §RD.3.55 at this head (its statement, hypotheses, proof sketch and Checks) and against Drinfeld–Kedlaya arXiv v11. The diff covers the *Needs:* line, use sentence and Dependencies of §7.12 and Layer 7, the scope bullet at line 1628 and the contract at line 1721. The untouched text it affects was read as well: the statement, proof sketch and Checks of §7.12, §7.13, which consumes §7.12, the ownership bullet at line 1608, and the companions contract at line 1719. The seeded sample does not fall in the changed or affected text. Instead, the locators of the changed and affected text were checked against the sources: Drinfeld–Kedlaya Theorem 1.1.5 (p. 3), §1.3.2 and Theorem 1.3.3 (pp. 4–5), §5 (pp. 11–13), and Boxer–Calegari–Gee–Newton–Thorne Proposition 4.2.6 with its proof (arXiv v3, pp. 43–45).

Automatic checks: every text check passes and the dependency check reports no problem. `Suggested.lean` is unchanged and elaborates with nine `sorry` warnings and nothing else.

Earlier remarks:

- C01 of the previous review concerned the description of an earlier pull request, now merged. It does not apply here: the seven open pull requests that change this README do so only in Layer 9 (lines 1511–1551), and none touches the lines this change edits.
- C02 is repaired on `main`. Line 1631 now adds "over a field of characteristic zero, with the mod-`p` monodromy of its universal curve, ModularCurvesPartII §6.8".
- C03 is partly repaired: one of its four gaps is closed here, and the other three are C01 above.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.12 (iii) | PadicDifferentialEquationsAndRigidCohomology §RD.3.55 | yes, added by this pull request as the last unit of Layer RD.3 | no, only over `W(k)[1/p]` without coefficients | the companions carry `ℚ̄_p`-coefficients (R01) |
| §7.12 | PadicDifferentialEquationsAndRigidCohomology §RD.3.34 | yes | yes | convergent `F^a`-isocrystals over general `K` |
| §7.12 | PadicDifferentialEquationsAndRigidCohomology §RD.3.37 | yes | yes | restriction `j^*` from overconvergent to convergent |
| §7.12 | PadicDifferentialEquationsAndRigidCohomology §RD.5.8 | yes | yes | `j^*` fully faithful for `X` smooth separated of finite type; with Lemma 1.1.3 this keeps indecomposability |
| §7.12 (ii) | PadicDifferentialEquationsAndRigidCohomology §RD.3.43 | yes | yes | Grothendieck–Katz specialization over any `K`, `v_p(p) = 1` |
| §7.12 (ii) | PadicDifferentialEquationsAndRigidCohomology §RD.2.3 | yes | yes, locally | special HN polygon on or above the generic one for `σ`-modules over `Γ_con[π⁻¹]` |
| §7.12 | PadicDifferentialEquationsAndRigidCohomology §RD.7.7 | yes | not used by the statement or the route | Katz–Messing for smooth projective varieties; harmless, already on `main` |
| §7.12 | PadicDifferentialEquationsAndRigidCohomology, companions contract (line 1719) | declared gap, inherited | — | C01 |

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Contract line 1721 = §RD.3.55, against DK17 Thm 1.1.5 | `n = 1`; constants with Frobenius `1` ⊕ `p²`; Legendre `H¹`, `p` odd | `n = 1`: no `i`, empty; sum: slopes `2, 0`, decomposable; Legendre: generic `1, 0`, gap `1` | agrees with DK17 p. 3 (absolute Frobenius, footnote 1) and §RD.3.55 | none |
| §7.12 use (line 1266) of §RD.3.55 on companions | `L/ℚ_p` of degree `d = 2`; unit object `1_L` | `1_L` rank 1 over `L`, indecomposable; underlying object `1 ⊕ 1`, decomposable | §RD.3.55's hypothesis fails for underlying objects; DK17 Prop. 4.2.3 needed | R01 |
| DK17 Prop. 4.2.3 at §7.12's generality | `M = M₀ ⊗ L`, `M₀` indecomposable, slopes `1, 0` | underlying `M₀^{⊕d}`: slopes `1, 0` each `d` times; distinct-value gap `1`; central idempotents of `M_d(End M₀)` are `0, 1` | argument holds; it must be stated | R01 |
| §7.12 normalisation (affected) | Kummer extension on `𝔾_m`, points of degree 1 and 2 over `𝔽_p` | eigenvalues `1, p^{deg x}`: slopes `0, 1` with `v(p) = 1`; `0, 2` with `v(p) = 2` | matches §RD.3.55 (`v_p(p) = 1`, `q = p`) and DK17 §1.3.2 | none |
| §7.12 (iii), decomposable control | `ℚ̄ ⊕ ℚ̄(−2)` | slopes `0, 2`, gap `2 > 1`; decomposable, so (iii) says nothing | Check stands | none |
| §7.13 via §7.12 (iii) (affected) | `n = 3`: `(2, 1, 0)` and `(3/2, 3/2, 0)` | gaps `1, 1` and `0, 3/2`; sums `3 = n(n−1)/2` for both | only the first passes (iii); inference unchanged | none |
| *Needs:* line 1262, Dependencies line 1296 | §RD.3.55 at this head | heading follows §RD.3.54, last unit of Layer RD.3; supplier earlier in the merge order | resolves; no upward edge | none |
| Scope bullets, lines 1608 and 1628 | ownership of the slope bound | 1608: lisse-sheaf bound (§7.12) owned here; 1628: convergent-isocrystal bound → §RD.3.55 | one owner each | none |
| §7.12 locators | DK17 Thm 1.1.5; §1.3.2; Thm 1.3.3; §5 | p. 3 (DK17 line 122); p. 4 (line 204); pp. 4–5 (lines 217–230); pp. 11–13 (lines 540–654) | printed pages correct | none |
| §7.12 and §7.13 locator | BCGNT25 Prop. 4.2.6 with proof | statement p. 43 (BCGNT25 line 2126), DK17 Thm 1.3.3 used at line 2139, computation through p. 45 | supported | none |

Downstream use: §7.13, generic crystalline ordinarity, 4 clauses: `W^ℚ_μ` indecomposable → §3.6; generic slopes and dense open `V` → §7.12(i) (companions gap, §RD.3.43); consecutive gaps `≤ 1` → §7.12(iii) via §RD.3.55 plus the coefficient step, which has no provider (R01); locus `s_n = 0` → §§3.1, 3.4.

- Source locators checked against the text: 7. These are DK17 Theorem 1.1.5 (p. 3); §1.3.2 (p. 4); Theorem 1.3.3 (pp. 4–5); Remark 4.2.2, Proposition 4.2.3 and Corollary 4.2.4 (p. 11); §5 (pp. 11–13); and BCGNT25 Proposition 4.2.6 (pp. 43–45). Printed pages agree with the running heads.
- Cross-roadmap citations resolved: 8 rows above. The supplier's Downstream consumers list names this roadmap for §RD.3.55 (supplier README line 14042). No other roadmap, on `main` or open, states the coefficient version.
- `main` has moved since the merge base but has changed neither this folder nor PadicDifferentialEquationsAndRigidCohomology.
- Dependency check: `depcheck: 30 roadmaps, 164 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration with `lake env lean`: nine `sorry` warnings (lines 83, 116, 172, 191, 211, 230, 265, 276, 286) and nothing else. No Lean declaration changed, and `Suggested.lean` mentions neither slopes nor isocrystals, so the padding probe and the `#check @name` comparison stand as before.
- Overlaps: seven open heads (#4186, #4189, #4349, #4355, #4396, #4628, #4629) change this README only at lines 1511–1551, which this change does not touch. The description orders #4355 and #4629 after this pull request. No open pull request drops an id this README cites, and this one drops none.
- Record: no layer or item removed, renumbered or retitled (0 headings removed or added; 10 layers kept).

Overlap check: read PotentialAutomorphyInfrastructurePartII, EllipticCurveModularityImaginaryQuadratic and ModularityAndLanglandsExtensions. None of them states the Drinfeld–Kedlaya slope bound or companions. The object the change touches has one owner on each side: PadicDifferentialEquationsAndRigidCohomology §RD.3.55 for convergent F-isocrystals, and this roadmap's §7.12 for lisse sheaves. Nothing else is shared with the changed text.

Source independence: changed passages only. 5 passages (lines 1262, 1266, 1296, 1628, 1721) were compared with 1 source (DK17 Theorem 1.1.5, line 122) and share nothing beyond the forced "indecomposable" and "of rank `n`". The largest share is QIAN23 (Qian is named 120 times in the README, more than any other source). No layer is added, removed or reordered, so the contents were not compared again.

Research link: §§7.12–7.13 obtain generic crystalline ordinarity of Dwork motives from Drinfeld–Kedlaya's slope theorem (2017), as Boxer–Calegari–Gee–Newton–Thorne (2023, Proposition 4.2.6) do toward Ramanujan and Sato–Tate for Bianchi modular forms. Layer 9 builds Qian's (2023) switching argument for potential automorphy. This rests on the README's summary, BCGNT25 §4.2 and DK17 §5.

## Not verifiable

- none (the changed text cites DK17 and one roadmap, both read).

Automatic checks set aside as false positives: the check for files changed outside the folder, rerun by hand, reported changed lines in the other roadmap folders of this pull request, which are its own and have their own reviews.

## Source issues

- none

## For the human reviewers

- none

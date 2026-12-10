# Review of EnhancedDerivedSheaves (pull request #5304 at 840ca8d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 112 changed lines since `88b1f7a`. I checked the four added units (§E3.5, §E5:presentability.5, §E5:presentability.6, §E2.9), the seven added list lines and the description against the head, and I checked that the previous review's finding and remarks are repaired. All four are: §E3.5 now cites Liu–Zheng Proposition 2.2.4 for the left-adjoint form and its dual, Remark 2.2.5(1), for the right-adjoint form, and its route no longer uses an opposite involution of `Cat∞`. No finding remains. There is one small correction, no format note, and nothing is left for a human to decide.

## C01 — §E3.5 restricts I to finite sets, while the cited Proposition 2.2.4 is stated for an arbitrary set I

A reader comparing the unit with its source finds a narrower statement and no reason for it. Liu–Zheng (arXiv v4, Proposition 2.2.4, p. 79) take "I a set, J ⊆ I", and neither the diagonal `δ*_I X` nor the reversal `X^{op_J}` of the first paragraph (line 1249) uses finiteness: the n-simplices of the diagonal are the value of X at the constant family `[n]`. The statement as written is true, and the consumer (VStackSheavesAndLisseCategoriesPartII §§7.4–7.5) uses finite I only. The unit would match its source with "sets" in place of "finite sets" in the definition and in the two theorems (lines 1249 and 1253), or with a clause saying that the finite case is the one stated.

## Verified sound

| Statement | Instances tried | Values computed (README side / independent side) | Result |
| --- | --- | --- | --- |
| §E3.5 *partialLeftAdjoint*, source | LZ v4 Prop. 2.2.4, hypotheses (1)–(2), conclusions (1)–(3) | README: left adjoints, left mates, same restriction on unselected directions / source p. 79: `f(e)` has a left adjoint, squares left adjointable, `f_J(e)` left adjoint | matches |
| §E3.5 *partialRightAdjoint*, source | LZ v4 Rem. 2.2.5(1) | README: "dual version … for right adjoints", p. 81 / source: remark (1) on p. 81, directly after the proof ending there | matches |
| §E3.5 proof route, dual | LZ proof pp. 79–81: `Y(s) → N(T)` Cartesian, fibre maps with left adjoints, hence coCartesian (HTT 5.2.2.5) | dual: fibre maps with right adjoints make a coCartesian fibration over `N(T)ᵒᵖ` Cartesian; the two kinds exchange, as the README says | holds |
| §E3.5, I = J = point, X = Δ[1] | f(0→1) = L ⊣ R | restriction fixes only the vertices; g(1→0) = R / dual conclusion (2) | Check true |
| §E3.5, J = ∅ | I arbitrary | unselected part is all of X, so g = f / conclusion (1) with `J^c = I` | Check true |
| §E3.5 condition (2) needed | ℤ → ℤ/p self-base-change square, M = ℤ/p | mate `ℤ/p ⊗ᴸ ℤ/p → ℤ/p` has `H⁻¹` of the source = Tor₁(ℤ/p, ℤ/p) = ℤ/p ≠ 0 | Check true |
| §E3.5 generality | I infinite | README: finite I / source: any set I; diagonal defined for any I | C01 |
| §E5:presentability.5 *SSet.IsCofiltered*, *proCompletion* | C = Δ[0]; C = ∅ | Ind(Δ[0]) ≃ ∗ so Pro(Δ[0]) ≃ Δ[0]; Pro(∅) = ∅, no terminal object, cofiltered diagrams nonempty | Checks true |
| *proCompletion_mapping* | I = J = Δ[0]; J = Δ[0], Y = c | Map(ιx, ιy) = Map_C(x, y); Map(X̂, ιc) = colim_{Iᵒᵖ} Map(X_i, c) = Map_{Ind}(y c, colim y X_i) | holds |
| *proCompletion_universe*, not essentially surjective | T v-small, not u-small; finite S ⊆ T | colim_S Hom({0,1}^S, {0,1}) contains |T| distinct coordinate functions; image objects give u-small colimits | Check true |
| §E5:presentability.6 spaces | κ = ω, J = N(ℕ), K = discrete ℕ; F(n,k) = ∗ (k<n), ∅ (k≥n) | colim_n ∏_k = ∅ / ∏_k colim_n = ∗ | Check true |
| §E5:presentability.6 spectra | F(n,k) = S (k<n), 0 else | π₀ colim_n S^{⊕n} = ⊕_ℕ ℤ / π₀ ∏_ℕ S = ∏_ℕ ℤ | Check true |
| §E2.9 *IsReplete.spacePostnikovComplete* | X = Set | hypercomplete topos = Spaces; convergence and effectivity are the classical Postnikov statements; Postnikov complete ⇒ hypercomplete | Checks true |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §E5:presentability.5 | BordismFormalGroups §F6.5 | yes, on main, §6.5 | yes: ω-Ind, Yoneda, filtered-colimit universal property, compact representables, Kan-space model | — |
| §E5:presentability.5 | GeneralizedCohomology §G2.11 | yes, on main, "2.11 Enriched, quasicategorical and monoidal foundations (G2.11)" | yes: change-of-universe comparisons, model homotopy limits and colimits, end/bar mapping formula | now in the supplier table and the layer's Dependencies |
| §E2.9 (Check) | SchemeAndStackFoundations §2.17 | yes, on main, §2.17 | yes: replete topoi, locally weakly contractible ⇒ replete | — |

- Previous review, finding by finding. R01 (§E3.5 source and route): repaired; "(Liu–Zheng, arXiv v4, Remark 2.2.5(1), p. 81, the dual version of Proposition 2.2.4 for right adjoints.)" and "(Liu–Zheng, arXiv v4, Proposition 2.2.4, p. 79.)", and the route is the source's proof and its dual, with no opposite involution; `SSet.quasicategory_op_iff` left the *Needs:* line with it. C01 (G2.11 unlisted): repaired, by a supplier-table row and a sentence at the end of the Dependencies of Layer E5:presentability. C02 (order against #1330): repaired in the description ("this pull request merges first, and #1330 is then rebased onto `main`"), which also orders #4172, #4355 and #4629 after this one. N01 (*IsCofiltered*): repaired, now *SSet.IsCofiltered*; no declaration of that name exists at the pins.
- Source locators checked against the text: 4 this round (Liu–Zheng v4 Proposition 2.2.4 at LiuZheng line 3906, printed p. 79; its proof, lines 3919–3976, printed pp. 79–81; Remark 2.2.5(1), line 3978, printed p. 81; hypothesis "I is a set", line 3906). The locators of Mondal–Reinecke and HTT are unchanged since the previous review read them. The seeded sample (§§0.1–0.4) lies in untouched text that the change does not affect and was not re-read.
- Library declarations opened at the pins: 6 (`SSet.IsCardinalFiltered`, `SSet.IsCardinalFiltered.of_le`, `SSet.coslice.isColimit_iff_isLimit_op`, `SSet.quasicategory_op_iff`, `SSet.catInfty` in Tau Ceti; `SimplexCategory.rev` in Mathlib).
- Added list lines read: 7 (lines 1849, 3029–3032, 3188, 3220). Each consumer line was confirmed at this head: VStackSheavesAndLisseCategoriesPartII §§7.4–7.5 cite §E3.5; MotivesAndAlgebraicCyclesPartII §0.7 cites §E2.9; EtaleHomotopyTypes §§6.1–6.3, 6.5 and 6.9 cite §E5:presentability.5; SolidAnalyticRings §4.1 cites §E5:presentability.6. None carries a statement, a proof, an instruction or a gap.
- Record: 0 lines removed from the layers, 0 layers removed or retitled; the one changed old line (Dependencies of Layer E5:presentability) only grows at its end. No `gap:` token in the README.
- Dependency check: `depcheck: 28 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean` (unchanged by this pull request): exit 0, ten `sorry` warnings and nothing else. The headline theorems are unchanged and the four new units are not headlines; none has a signature in `Suggested.lean`, as for the other units of these layers.
- The downstream-use check is not run: this is a review of the change.
- Overlap check: read DerivedModuleAlgebra, AnalyticStacks, DiamondEtaleCohomology (main), QuasicoherentSheavesOnPrestacks (open); nothing shared among the four added units. The previous review's one shared object stands: the interchange of κ-filtered colimits with κ-small limits (HTT 5.3.3.3) is also in PresheavesAndCompletions at the head of #2270, and its owner is EnhancedDerivedSheaves §E5:presentability.6, the roadmap on main.

Source independence: 4 passages compared (changed passages only) with 1 source this round (Liu–Zheng), none shared beyond forced statements of under a dozen words; the 9 passages the previous review compared with Liu–Zheng, Mondal–Reinecke and HTT are otherwise unchanged; largest share in the changed passages Liu–Zheng and HTT, 3 each of 8 locators; contents not compared (no layer added, removed or reordered).

Research link: §E2.9 is Mondal–Reinecke's theorem (2022/2025) on Postnikov completeness for the replete topoi of Bhatt–Scholze, and §E3.5 is the partial-adjoint construction behind Liu–Zheng's enhanced six operations (2012). The roadmap serves the six-operation and adic-coefficient roadmaps. This rests on the README's summary and references and on Liu–Zheng §2.2.

## Not verifiable

- The journal pagination of Mondal–Reinecke (Homology Homotopy Appl. 27 (2025), 179–196) was not opened; the README's locators use arXiv v2.
- The conflicts with #1330 and #4629 in this README are taken from the computed overlap of the heads; no local merge was made.

## Source issues

- none

## For the human reviewers

- none

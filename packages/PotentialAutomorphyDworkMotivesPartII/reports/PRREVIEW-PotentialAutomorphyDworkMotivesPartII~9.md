# Review of PotentialAutomorphyDworkMotivesPartII (pull request #5289 at 95512ee)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `e63e000`. The change cites PadicDifferentialEquationsAndRigidCohomology §RD.3.55 in place of the declared gap for the Drinfeld–Kedlaya slope bound, and adds to §7.12 the step that carries the bound from convergent `F`-isocrystals to companions with `ℚ̄_p`-coefficients. That step was recomputed and read against Drinfeld–Kedlaya §§4.1, 4.2 and 5.1 and against §§RD.1.32, RD.3.33, RD.3.34 and RD.3.55 at this head: it is correct, and the previous review's finding is repaired. No finding; two small corrections (one sentence of §7.12 and one of the description disagree with §RD.3.55 as this pull request now states it; three gaps inherited from `main` in untouched text) and no format note. Nothing is left for a human to decide.

## C01 — §7.12 says §RD.3.55 "is stated without coefficients", but §RD.3.55 at this head also states the coefficient form, and the description says §7.12 applies that form

A reader who follows the citation finds a supplier section that already covers companions and cannot tell which form §7.12 rests on. The use sentence of §7.12 (line 1266) reads: "It also uses PadicDifferentialEquationsAndRigidCohomology §RD.3.55 …, which is stated without coefficients, through the following step." In this pull request §RD.3.55 now continues "The same bound holds with coefficients: let `L` be a finite extension of `ℚ_p` and `M` a convergent F-isocrystal with an action of `L` … and so also for objects with coefficients in `ℚ̄_p`", with Drinfeld–Kedlaya's Proposition 4.2.3 and Corollary 4.2.4 as its source. The description says the opposite of line 1266: "§RD.3.55 also states Drinfeld–Kedlaya's coefficient form …, which is the form PotentialAutomorphyDworkMotivesPartII §7.12 applies to companions." The two repairs of the previous finding were both made, and each text describes only its own.

Nothing stated becomes false: the step in §7.12 uses only the first sentence of §RD.3.55 and is a correct derivation of the second. The smallest change is in line 1266: replace "which is stated without coefficients, through the following step" by "in its form without coefficients; §RD.3.55 also states the form with coefficients, and the following step derives it". Then change the description's clause to "which PotentialAutomorphyDworkMotivesPartII §7.12 derives from the form without coefficients for its companions". The contract of line 1723, which quotes only the form without coefficients, is then consistent with both. The other way round also works: let line 1266 and the contract cite the coefficient form of §RD.3.55, and keep the paragraph as the route.

## C02 — Untouched text: three supplier contracts are still declared as gaps (README lines 388, 1233 and 1266; contracts at lines 1685, 1707 and 1721)

These were on `main` and the change does not alter them: Griffiths' residue description of the Hodge filtration (ComplexComparisonPartII), used in §2.1; the specialization of the tame character at a local point (LefschetzPencilsAndVanishingCycles), used in step (2) of §7.10; crystalline companions on curves (PadicDifferentialEquationsAndRigidCohomology), used in §7.12. The repair, for a separate pull request, is the one made here for the slope bound: state each in its supplier as a new section at the end of the layer whose subject it is, and cite it; a statement special to this roadmap would be stated here instead.

<details><summary>What was checked</summary>

The diff was read in full: the *Needs:* line, the use sentence and the new paragraph of §7.12, the Layer 7 dependencies, the scope bullet and the two contract sentences. The untouched text it affects was read with it: the statement, proof sketch and Checks of §7.12, and §7.13, which consumes §7.12(iii). Of the seeded sample only §7.12 falls in changed text; its locators were read in Drinfeld–Kedlaya (arXiv v11) and Boxer–Calegari–Gee–Newton–Thorne (arXiv v3).

Earlier finding R01 (§7.12 applied §RD.3.55 to companions with `ℚ̄_p`-coefficients, which it did not cover): repaired. §7.12 now states the step ("A companion has coefficients in `ℚ̄_p` … which contradicts the indecomposability of `𝓔`"), with §§RD.1.32 and RD.3.33 added to its *Needs:* line, and §RD.3.55 itself now states the coefficient form (C01 is what remains of doing both). Earlier C01 (inherited gaps) stands as C02.

Automatic checks: all pass. The check that every supplier this roadmap cites comes before it in the merge order, so that no roadmap waits on a later one, read 28 roadmaps and 147 edges and found no problem: no upward citation and no cycle. `Suggested.lean` is unchanged and elaborates with nine `sorry` warnings and nothing else.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.12 (coefficient step) | PadicDifferentialEquationsAndRigidCohomology §RD.3.55 | yes, last unit of Layer RD.3, added by this pull request | yes | first sentence (no coefficients) is what the step uses; the section also states the conclusion of the step (C01) |
| §7.12 (coefficient step) | PadicDifferentialEquationsAndRigidCohomology §RD.1.32 | yes | yes | `κ` algebraically closed, `Hom(M_s, M_{s′}) = 0` for `s ≠ s′`; Witt case `q = p`, `π = p` included |
| §7.12 (coefficient step) | PadicDifferentialEquationsAndRigidCohomology §RD.3.33 | yes | yes | abelian category; every object locally free of finite rank on the tube |
| §7.12 | PadicDifferentialEquationsAndRigidCohomology §RD.3.34 | yes | yes | fibre at a perfect point, in `W(Ω)[1/p]` with Witt Frobenius for `K = W(k)[1/p]`; slope multiset by Dieudonné–Manin |
| §7.12 | PadicDifferentialEquationsAndRigidCohomology §RD.3.37 | yes | yes | restriction `j^*` with Frobenius structures |
| §7.12 | PadicDifferentialEquationsAndRigidCohomology §RD.5.8 | yes | yes | `j^*` fully faithful for `X` smooth separated of finite type |
| §7.12 (ii) | PadicDifferentialEquationsAndRigidCohomology §RD.3.43 | yes | yes | Grothendieck–Katz over a perfect field |
| §7.12 (ii) | PadicDifferentialEquationsAndRigidCohomology §RD.2.3 | yes | yes, locally | special polygon above the generic one over `Γ_con[π⁻¹]` |
| §7.12 | PadicDifferentialEquationsAndRigidCohomology §RD.7.7 | yes | not used by the statement or the route | Katz–Messing; already on `main` |
| §7.12 | PadicDifferentialEquationsAndRigidCohomology, companions contract | declared gap, inherited | — | C02 |

The pull request's head on the host has moved past `95512ee` since this job started; the later commits do not touch this folder's line 1266, which reads the same there.

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §7.12 step: gap `> 1` splits `𝓔` `L`-linearly | `[L:ℚ_p] = 2`, `L`-slopes `(2, 0)` | underlying slopes `2,2,0,0`; summands with gaps `≤ 1` have slopes all `2` or all `0`; `𝓔₁`, `𝓔₂` of rank 2 each; projector central | contradiction as claimed | none |
| Same step, no gap (control) | `𝓔 = M₀ ⊗ L`, `M₀` indecomposable, slopes `1, 0`, degree 2 | underlying `M₀ ⊕ M₀`: slopes `1,1,0,0`; consecutive gaps `0, 1, 0`; no grouping forced | step says nothing; consistent | none |
| "Forgetting the action does not preserve indecomposability" | `𝟙 ⊗ L`, `[L:ℚ_p] = 2` | `End_L = ℚ_p ⊗ L = L`, idempotents `0, 1`; underlying End `M₂(ℚ_p)`, idempotent `diag(1, 0)` | true (`End(𝟙) = ℚ_p`, the Frobenius-fixed field) | none |
| "`L`-linear idempotent … remains one after extending to `ℚ̄_p`" | `e ≠ 0, 1` in `End_L(𝓔)` | `e ⊗ 1` in `End_L(𝓔) ⊗_L L′`, still `≠ 0, 1` since `L → L′` is injective | true | none |
| Hom vanishing between the groups (§RD.1.32) | rank one over `W(F̄_p)[1/p]`: Frobenius `p²` to Frobenius `1` | `f(1) = c` needs `σ(c) = p² c`, so `v(c) = v(c) + 2`: `c = 0` | fibre map zero; image of rank 0, zero on an irreducible curve | none |
| Multiplicity of slopes under forgetting `L` | `L` unramified of degree 2, `𝟙 ⊗ L` with Frobenius `p` | rank 1 over `L`, slope `1`; underlying rank 2, slopes `1, 1` | "each repeated `[L:ℚ_p]` times" holds; agrees with DK17 Remark 4.2.2 | none |
| Contract sentence for §RD.3.55 (line 1723) | `n = 1`; constants `1 ⊕ p²` | no index `i`; slopes `2, 0`, decomposable | agrees with §RD.3.55 first sentence and DK17 Theorem 1.1.5 | C01 (form used) |
| §7.12 (iii) and §7.13 (affected) | `n = 3`: `(2, 1, 0)`, `(3/2, 3/2, 0)` | gaps `1, 1` and `0, 3/2`; both sum to `3` | only the first passes (iii); inference of §7.13 unchanged | none |
| §7.12 normalisation (affected) | eigenvalue `p^{deg x}`, `deg x = 1, 2` | slope `v(α)/deg x = 1` in both; matches §RD.3.55 (`q = p`, `v_p(p) = 1`) | consistent with DK17 §1.3.2 | none |
| §7.12 locators (seeded sample) | DK17 §1.3.2; Theorem 1.3.3; §4.2.1; Propositions 4.1.1, 4.1.3, 4.2.3; Remarks 4.1.2, 4.2.2; Corollary 4.2.4; §5.1 | p. 4 (DK17 line 204); pp. 4–5 (217–230); p. 10 (505); p. 11 (513–556) | printed pages as cited | none |
| §7.12 locator | BCGNT25 Proposition 4.2.6 | p. 43 (BCGNT25 line 2126), DK17 Theorem 1.3.3 used at line 2139 | supported | none |

Downstream use: §7.13, generic crystalline ordinarity, 4 clauses: `W^ℚ_μ` indecomposable → §3.6; generic slopes and the dense open `V` → §7.12(i), (ii) (companions contract, §RD.3.43); consecutive gaps `≤ 1` → §7.12(iii) via §RD.3.55 and the coefficient step now stated in §7.12; locus `s_n = 0` → §§3.1, 3.4.

- Source locators checked against the text: 11 (DK17 Theorem 1.1.5 p. 3; §1.3.2 p. 4; Theorem 1.3.3 pp. 4–5; Proposition 4.1.1 p. 10; Remark 4.1.2, Proposition 4.1.3, §4.2.1, Remark 4.2.2, Proposition 4.2.3, Corollary 4.2.4 and §5.1 p. 11; BCGNT25 Proposition 4.2.6 p. 43).
- Cross-roadmap citations resolved: 10 rows above; the supplier's consumer list names this roadmap for §RD.3.55.
- Library declarations opened: none; no Lean declaration changed, and `Suggested.lean` mentions neither slopes nor isocrystals.
- Dependency check: `depcheck: 28 roadmaps, 147 edges, 0 problem(s)`.
- Elaboration with `lake env lean`: nine `sorry` warnings (lines 83, 116, 172, 191, 211, 230, 265, 276, 286), nothing else. The one-tactic probe and the `#check @name` comparison were not rerun: the file is identical to `main`'s.
- Record: 10 layers at the merge base, 10 at the head; no heading removed, added or retitled.
- Overlaps: seven other open pull requests share files with this one only in other folders (EnriquesSurfacesAndIntegralNonexistence, CstConjectureForDaggerVarieties, AutomorphicCongruences); none changes this folder's changed lines. No id this README cites is dropped by an open pull request, and this change drops none. `main` has moved since the merge base without changing this folder or the supplier. The id AlgebraicModuliForArithmeticGeometry §7.10.3, which two pull requests add, is not cited by this roadmap; the description already says the second to merge renumbers.

Overlap check: read PotentialAutomorphyInfrastructurePartII, EllipticCurveModularityImaginaryQuadratic, ModularityAndLanglandsExtensions; nothing shared with the changed text. The slope bound for convergent `F`-isocrystals, with and without coefficients, is owned by PadicDifferentialEquationsAndRigidCohomology §RD.3.55; the bound for lisse sheaves by §7.12 here.

Source independence: changed passages only; 7 passages (the six sentences of the new paragraph of §7.12 and the contract sentence for §RD.3.55) compared with 1 source (DK17 Theorem 1.1.5, Propositions 4.1.1, 4.1.3 and 4.2.3 with their proofs, Remarks 4.1.2 and 4.2.2, §§4.2.1 and 5.1), none shared beyond forced terms ("indecomposable", "of rank `n`", "idempotent"); largest share Qian (named 120 times in the README, against 59 for Barnet-Lamb et al.); contents not compared again, since no layer is added, removed or reordered.

Research link: §§7.12–7.13 obtain generic crystalline ordinarity of Dwork motives from Drinfeld–Kedlaya's slope theorem (2017), as Boxer–Calegari–Gee–Newton–Thorne (2023, Proposition 4.2.6) do toward Ramanujan and Sato–Tate for Bianchi modular forms; Layer 9 builds Qian's switching argument for potential automorphy. Rests on the README's summary, BCGNT25 §4.2 and DK17 §5.

## Not verifiable

- none (the changed text cites Drinfeld–Kedlaya and one roadmap, both read).

## Source issues

- none

## For the human reviewers

- none

# Review of BraidedFusionAndModularData (pull request #6418 at 0e3dde0)

**Verdict:** accepted

**Summary.** An incremental re-review of the 30 lines changed since `0ea6730`. The one finding of the previous review is repaired: §3.2 states the presentation `SL₂(ℤ)=⟨s,t | (st)³=s², s⁴=1⟩` again and names the pinned declarations that realise it, with the change of generators `r=st` written out. The three small corrections and two format notes are repaired as well. One small correction and one format note remain, neither blocking: a declaration is said to be "recorded" in a supplier section that does not name it, and one library name lacks its namespace. Nothing is left for a human beyond the facts listed at the end.

## C01 — `TauCeti.leftDim_ne_zero_of_surjective` is not recorded in PivotalSpherical §6.1

Under "From Mathlib and Tau Ceti" (lines 279–280): "`TauCeti.leftDim_ne_zero_of_surjective`, recorded in PivotalSpherical §6.1, supplies the simple-dimension nonvanishing used in §1.1." A reader who opens PivotalSpherical §6.1 for that name does not find it: the section's `Lean:` line lists `doubleDualTrace`, `squaredNorm`, `squaredNorm_congr` and `squaredNorm_pivotalIsoApp`, and the name occurs nowhere in that README. What §6.1 has is the statement (the double-dual trace of a simple object is a unit and equals `leftDim ≫ rightDim` for a pivotal structure); the declaration is in the pinned library (`TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean`). Say, for instance, "`TauCeti.leftDim_ne_zero_of_surjective` realises at the pin the simple-dimension nonvanishing that PivotalSpherical §6.1 states and §1.1 uses".

## N01 — `ModularGroup.R` is `TauCeti.ModularGroup.R`

In §3.2 (line 171) the generators are "sent to `ModularGroup.S` and `ModularGroup.R`": `S` is Mathlib's `ModularGroup.S`, but `R = S * T` is declared in the Tau Ceti namespace (`TauCeti/NumberTheory/Modular/Generators.lean`).

## Previous findings

- R01 — repaired: "The presentation is SL₂(ℤ)=⟨s,t | (st)³=s², s⁴=1⟩ ([EGNO] (8.63)). Its native realization `TauCeti.ModularGroup.slPresentation` uses generators s and r=st … with relations s⁴=1 and s²=r³".
- C01 — repaired: "It is a related comparison, not a supplier of §3.2"; the two declarations are named under "From Mathlib and Tau Ceti".
- C02 — repaired: "using simple-dimension nonvanishing from PivotalSpherical §6.1", and §6.1 is in the *Needs:* line of §1.1. The contract sentence added with it is C01 above.
- C03 — repaired: the description names no head and says the revision "restores the explicit SL₂(ℤ) generators/relations while reusing the native presentation and dropping FuchsianOrbifolds as its supplier".
- N01 — repaired: §4.2 has one *Needs:* line per paragraph; the dimension formulas wait only for §§0.1–0.3, 1.2 and FiniteTensorAndExactModuleCategories §0.5.
- N02 — repaired: `TauCeti.ModularGroup.slPresentation`, `TauCeti.ModularGroup.slLift`, `TauCeti.drinfeldNatIso` in code font with namespace; the docstring of `twist_pow_eq_one` says it is the complex spherical instance. N01 above for the one name left.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.2 presentation, two forms | `S=[[0,−1],[1,0]]`, `T=[[1,1],[0,1]]`, `R=ST=[[0,−1],[1,1]]` in `SL₂(ℤ)` | `R²=[[−1,−1],[1,0]]`, `R³=−I=S²`, `S⁴=I`; `t=s⁻¹r` turns `(st)³=s²` into `r³=s²` | the two presentations agree; matches `slRelators` (`s⁴`, `s²r⁻³`) | none |
| §3.2 projective relations on `s↦S/√dim`, `r↦(S/√dim)T` | semion: `S=[[1,1],[1,−1]]`, `T=diag(1,−i)`, `dim=2`, `τ₋=1−i`; rank one | semion: `a⁴=I`, `a²=I`, `b³=e^(−iπ/4)I`, equal in PGL only; rank one: `a=b=1` | `slLift`'s hypotheses `a⁴=1`, `a²=b³` hold on the projective classes | none |
| §1.1 nonvanishing of `d_j` (§6.1 citation) | semion; Fibonacci | `d=(1,−1)` or `(1,1)`; `d=(1,φ)`, squared norms `1, φ²` nonzero | `S_ij/d_j` defined; `leftDim_ne_zero_of_surjective` needs `X` nonzero with scalar endomorphisms, true of simples | C01 (wording only) |
| §4.2 dimension formulas (first *Needs:* line) | semion, `D=C` and `D=Vec`; super vector spaces, `D=C` and `D=Vec` | `2·1=2`, `1·2=2`; `2·2=2·2`, `1·2=2·1` | both formulas hold; DGNO §3.6 proves (37) with FP dimensions only, no pivotal structure | none |
| `twist_pow_eq_one` (docstring changed) | semion; super vector spaces | `T_ii=(1,−i)`, `N=4`; `T_ii=(1,−1)`, `N=2` with `S` singular | true without modularity, as the docstring says | none |

The rows for the untouched statements stand as in the previous review, of `0ea6730`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | PivotalSpherical §6.1 | yes, on main | yes | double-dual trace of a simple is a unit, equal to `leftDim ≫ rightDim` for a pivotal structure |
| §4.2 | FiniteTensorAndExactModuleCategories §0.5 | yes, on main and at this head | yes | finite tensor Frobenius–Perron theory |
| §4.2 | PivotalSpherical §6.3 | yes, on main | yes | pseudo-unitarity and the canonical spherical structure |
| §4.2 | PivotalSpherical §6.8 | yes, on main | yes | pivotalization |
| §4.2 | PivotalSpherical §6.9 | yes, on main | yes | positivity and algebraicity of squared norms |
| §4.3 | PivotalSpherical §6.1 | yes, on main | yes | `doubleDualTrace` of `b : Y ⟶ Yᘁᘁ`, a unit on a simple; squared norm independent of the chosen isomorphism |
| §4.3 | PivotalSpherical §6.8 | yes, on main | yes | pivotalization: spherical, each simple has exactly two lifts `(S, ±f_S)`; characteristic not two |
| §4.3 | PivotalSpherical §6.9 | yes, on main | yes | squared norms of simples nonzero and algebraic in characteristic zero, so the division by `d₊` is defined |

- Source locators read at the text: 4 (EGNO (8.63) and Theorem 8.16.1, printed p. 231, EGNO line 11559 and line 11568; EGNO Theorem 8.21.1, printed pp. 244–245, EGNO line 12291; DGNO Theorem 3.14 and its proof in §3.6, DGNO line 1097 and line 1477). Of the seeded targets, 1.1, 3.2 and 4.2 fall in changed text and were read; the others are unchanged.
- Library declarations opened at the pin: `TauCeti.ModularGroup.slRelators`, `slPresentation`, `slPresentation_of_zero`, `slPresentation_of_one`, `slLift` (`TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`); `TauCeti.ModularGroup.R` (`TauCeti/NumberTheory/Modular/Generators.lean`); `TauCeti.leftDim_ne_zero_of_surjective` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean`).
- Cross-roadmap citations resolved: 8 (table). FuchsianOrbifolds Layer 2 does give `⟨S, T | S², (ST)³⟩` for `PSL(2, ℤ)` from the modular triangle, as the contract says. The citations of §3.2 from ModularDataClassificationCertificates §3.3 and ModularRepresentationCertificates now meet a stated presentation.
- Dependency check: `depcheck: 36 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 9 `sorry` warnings, nothing else. The diff changes two docstrings and no statement, so the one-tactic probes and elaborated types stand as before.
- Record: no layer or item added, removed or renumbered since `0ea6730`; the item of §3.2 that the previous head had reduced is restored. No file changes outside the eight folders of the pull request.
- Description against the head: its sentences about this folder agree with the head.

Overlap check: read QuantumGroupModularData, ConcreteFusionCategories, PivotalSpherical, TensorGroupActionsAndEquivariantization, and ModularRepresentationCertificates and ModularDataClassificationCertificates for §3.2; the `SL₂(ℤ)` presentation is the pinned library's, stated and cited by §3.2, nothing else shared. The other open pull request that adds a section to Layer 3 conflicts in this README and `Suggested.lean`; the second to merge is rebased on the first, both sets of sections kept.

Source independence: changed passages only: 4 passages compared with 2 sources (EGNO, DGNO), none shared beyond the formula of the presentation and standard names; largest share EGNO, 20 of 24 locators; no layer added, removed or reordered since the previous review, so the contents were not compared again (there: independent).

Research link: Layer 4 states Vafa's finite-order theorem (Vafa 1988, Anderson–Moore; EGNO §8.18), the centralizer dimension formulas and projective centralizers of Drinfeld–Gelaki–Nikshych–Ostrik 2010, and the coprime-dimension lemma behind the Burnside theorem for fusion categories of EGNO §9.15, which FusionArithmeticAndLifting uses. Rests on the README and on EGNO and DGNO as read.

## Not verifiable

- Vafa, "Toward classification of conformal theories", Physics Letters B 206 (1988): not read; §4.1 was checked against EGNO §8.18 only.
- Open pull requests other than those named in the overlap line were not read.

## Source issues

- none

## For the human reviewers

- **Scope / sources.** 20 of the README's 24 source locators are to one textbook (EGNO 2015), read from an author's page; three are to DGNO (arXiv:0906.0620v3); one is to Vafa 1988, not read.
- **Authorship.** The README (lines 20–23) states that drafting was AI-assisted; the description says its checks are "source/interface checks, not human mathematical approval" and that no Lean was run locally.

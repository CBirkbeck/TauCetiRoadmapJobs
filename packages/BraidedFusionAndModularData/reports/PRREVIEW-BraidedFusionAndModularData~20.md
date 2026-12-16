# Review of BraidedFusionAndModularData (pull request #6418 at 949015e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `0e3dde0`. Both remarks of the previous review are repaired: the supplier contract now says that `TauCeti.leftDim_ne_zero_of_surjective` realises at the pin the nonvanishing that PivotalSpherical §6.1 states, and §3.2 writes `TauCeti.ModularGroup.R` with its namespace. No finding; one small correction (the description does not say in which order this pull request and the other open one that changes this roadmap merge) and no format note. Nothing is left for a human beyond the facts listed at the end.

## C01 — The description states no order against the other open pull request that changes this roadmap

Pull request #5627 ("Supply the general modular-category congruence and Galois theorem") also changes `TauCetiRoadmap/BraidedFusionAndModularData/README.md` and `TauCetiRoadmap/BraidedFusionAndModularData/Suggested.lean`, and the two heads conflict in both files. The description of this pull request names neither that change nor an order, so whoever merges second finds the conflict without knowing which text is the base. One sentence would do, for instance: "#5627 also adds sections to Layer 3 of BraidedFusionAndModularData; whichever merges second is rebased on the first, keeping both sets of sections."

## Previous findings

- C01 — repaired: "`TauCeti.leftDim_ne_zero_of_surjective` in `TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean` realizes at the pinned library the simple-dimension nonvanishing stated by PivotalSpherical §6.1 and used in §1.1."
- N01 — repaired: §3.2 has "sent to `ModularGroup.S` and `TauCeti.ModularGroup.R`, with relations s⁴=1 and s²=r³".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.2 presentation with `r=st ↦ TauCeti.ModularGroup.R` (name changed) | `S=[[0,−1],[1,0]]`, `T=[[1,1],[0,1]]` in `SL₂(ℤ)` | `R=ST=[[0,−1],[1,1]]`, `R²=[[−1,−1],[1,0]]`, `R³=−I=S²`, `S⁴=I` | `R` is the Tau Ceti `S * T`; `slPresentation` sends generator 1 to it; relations `s⁴=1`, `s²=r³` hold | none |
| §1.1 nonvanishing of `d_j` (contract sentence changed) | semion; Fibonacci; the zero object | `d=(1,±1)`; `d=(1,φ)`, `φ≈1.618`; zero object: `leftDim=0` | declaration assumes `X` nonzero with scalar endomorphisms, true of simples; §6.1: double-dual trace of a simple is a unit, equal to `leftDim ≫ rightDim` | none |

The rows for the untouched statements stand as in the previous review, of `0e3dde0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| From Mathlib and Tau Ceti (for §1.1) | PivotalSpherical §6.1 | yes, on main | yes | for a simple object the double-dual trace is a unit and equals `leftDim ≫ rightDim` for a pivotal structure, hence `leftDim ≠ 0`; the section's own `Lean:` line is no longer claimed to hold the name |

- Source locators read at the text: 0 new; the diff adds or changes no locator. The seeded targets 1.1 and 3.2 fall in or beside the changed text; their source locators ([EGNO] Proposition 8.14.2; Theorem 8.16.1 and (8.63)) are unchanged and stand as read in the previous review. The other seeded targets are untouched.
- Library declarations opened at the pin: 5. `TauCeti.ModularGroup.R` (`def R : SL(2, ℤ) := S * T`, namespace `TauCeti.ModularGroup`) and `R_pow_three` in `TauCeti/NumberTheory/Modular/Generators.lean`; `slPresentation_of_one` and `slLift` in `TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`; `TauCeti.leftDim_ne_zero_of_surjective` (`¬IsZero X`, `Function.Surjective (algebraMap R (End X))` ⊢ `leftDim X ≠ 0`) in `TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean`.
- Cross-roadmap citations resolved: 1 (table). PivotalSpherical §6.1 read on main.
- Dependency check: `depcheck: 36 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 9 `sorry` warnings, nothing else. The diff changes no Lean line, so the one-tactic probes and elaborated types stand as before.
- Record: no layer, item or heading added, removed or renumbered since `0e3dde0`. No file changes outside the eight folders of the pull request.
- Description against the head: its sentences about this folder agree with the head ("the modular R generator has its TauCeti namespace, the nonvanishing contract distinguishes its statement from its native declaration"); C01 for what it leaves unstated.

Overlap check: read PivotalSpherical (§6.1), QuantumGroupModularData, ConcreteFusionCategories and TensorGroupActionsAndEquivariantization as in the previous review; the changed lines move no ownership: the nonvanishing statement is PivotalSpherical's, its declaration and the `SL₂(ℤ)` presentation are the pinned library's; nothing else shared. No cited id is dropped by an open pull request and none is defined only by an open revision.

Source independence: changed passages only: 2 passages compared with 2 sources (EGNO, DGNO), none shared (the changed sentences cite library declarations and a supplier section, no source text); largest share EGNO, 20 of 24 locators; no layer added, removed or reordered since the previous review, so the contents were not compared again (there: independent).

Research link: Layer 4 states Vafa's finite-order theorem (Vafa 1988, Anderson–Moore; EGNO §8.18), the centralizer dimension formulas and projective centralizers of Drinfeld–Gelaki–Nikshych–Ostrik 2010, and the coprime-dimension lemma behind the Burnside theorem for fusion categories of EGNO §9.15, which FusionArithmeticAndLifting uses. Rests on the README and on EGNO and DGNO as read.

## Not verifiable

- Vafa, "Toward classification of conformal theories", Physics Letters B 206 (1988): not read; §4.1 was checked against EGNO §8.18 only (previous review).
- Open pull requests other than those named in C01 and in the overlap line were not read.

## Source issues

- none

## For the human reviewers

- **Scope / sources.** 20 of the README's 24 source locators are to one textbook (EGNO 2015), read from an author's page; three are to DGNO (arXiv:0906.0620v3); one is to Vafa 1988, not read.
- **Authorship.** The README (lines 20–23) states that drafting was AI-assisted; the description says its checks are "source/interface checks, not human mathematical approval" and that no Lean was run locally.

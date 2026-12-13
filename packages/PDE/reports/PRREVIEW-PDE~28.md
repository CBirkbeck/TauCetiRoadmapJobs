# Review of PDE (pull request #3027 at 9b33c79)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `61d121e`: the `*Needs:*` line of §9.2 now cites its Schauder supplier as "BanachAlgebras Layer 8" instead of "BanachAlgebras A8". Both names denote the same layer of BanachAlgebras, whose §8.2 states the compact-map fixed-point theorem that §9.2 uses, with hypotheses that cover the use. No finding: accepted, with one small correction (in untouched text, for a separate pull request) and two format notes, all carried from the previous review and none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: `TauCetiRoadmap/PDE/README.md`, section "From Tau Ceti" and §§1.6, 3.2, 5.4, cites six library names that the pinned libraries do not contain

A reader who searches the pinned Tau Ceti (`f98bd9c`) or Mathlib for `TauCeti.sq_le_integral_Ioi_sq_add_deriv_sq` and `TauCeti.sq_le_integral_sq_add_deriv_sq` (line 356), `TauCeti.W1p.isCompactOperator_valueL_restrictL` (line 362), `MeasureTheory.Lp.exists_w1p_value_eq_of_memSobolev_one` (line 383), `TauCeti.exists_neg_constant_laplacian_eq_mul_eq_zero_on_frontier_pos` (line 596) and `TauCeti.PDE.exists_ae_value_le_add_mul_rpow_mul_sqrt_setIntegral_of_inv_add_eq_inv` (line 2450) finds nothing: a search of both pinned source trees for each name returns no file. The change neither touches nor relies on these passages; for a separate pull request: give the names the pin has.

## N01 — Two line numbers in the Mathlib contract bullet are one off at the pin

In the bullet under "From Mathlib" (lines 242–243), `UpperSemicontinuous` is at line 316 of `Mathlib/Topology/Semicontinuity/Defs.lean` and `EReal` at line 36 of `Mathlib/Data/EReal/Basic.lean` at the pinned Mathlib, not 317 and 35. A line number after a declaration's name drifts with each commit; the name and the file alone would stay true.

## N02 — Untouched text: `TauCetiRoadmap/PDE/Suggested.lean`, line 190, elaborates with a warning that is not a `sorry`

In the body of `w1pVanishingOnSubmodule`, the `simpa using …` is closed by `simp` alone, and the linter says so. The pull request does not change this file; for a separate pull request: write `simp` there.

## Previous findings

- No finding (P1 or P2) was open: the previous review accepted.
- C01 of the previous review (six library names absent at the pin) — not repaired, in untouched text the change does not affect; it is C01 above.
- N01 of the previous review (two line numbers one off) — not repaired: lines 242–243 still read `Defs.lean:317` and `Basic.lean:35`; it is N01 above.
- N02 of the previous review (a `simpa` that `simp` closes) — not repaired: `Suggested.lean` is unchanged; it is N02 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §9.2 `*Needs:*` line, "BanachAlgebras Layer 8" | BanachAlgebras "How to read the build"; its `## Layer 8`; §8.2 | "The symbols A1–A8 denote these same layers"; Layer 8 heading exists; §8.2 proves `schauder_fixedPoint` | "Layer 8" and "A8" (lines 109, 674, 3460, 3536) name one layer; citation resolves | none |
| §9.2 use of Schauder against §8.2's hypotheses | `C` = closed sup-norm ball of `C(Ω̄)`, `T` continuous with range in one bounded `C^β` ball | `C` nonempty, closed, bounded, convex in a real Banach space; `T(C)` relatively compact by Arzelà–Ascoli; §8.2 asks exactly this | hypotheses cover the use | none |
| §9.2 first Check (`A = 1 + u²/(1+u²)`, `d = 1`) | `u(x) = ∫_0^x (c − s)/a`, `a ∈ [1, 2]` | `u(1) = 0` gives `c = ∫s/a / ∫1/a ∈ [0,1]`; `|u| ≤ ∫_0^1 |c − s| ds = (c² + (1−c)²)/2 ≤ 1/2` | radius-`1/2` ball mapped into itself; true | none |
| §9.2 truncation Check | `‖T(v)‖ ≤ R`; `‖T(v)‖ > R` | factor `1`, map equals `T`; fixed point has `‖v‖ = R`, `v = θT(v)`, `θ = R/‖T(v)‖ < 1`, contradicting `‖v‖ < R` | holds | none |

The rows for the untouched statements stand as in the previous review, of `61d121e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.2 | BanachAlgebras Layer 8 | yes (on main, identical at this head) | yes: §8.2, Schauder's theorem for a continuous self-map with relatively compact range of a nonempty closed bounded convex set in a real Banach space | "A8" is the same layer by BanachAlgebras' own convention |
| §9.2 | AlgebraicTopology Stage 2, item 7 | yes (on main, identical at this head) | yes: Brouwer's theorem with its finite-span form `TauCeti.brouwerFixedPoint_compactConvex_finiteSpan`, which BanachAlgebras §8.2 consumes | used through §8.2 only |

- Source locators checked against the text: 0; the changed line carries no source locator. Of the seeded sample only §9.2 falls in the change; its statement and Checks were recomputed (rows above).
- Library declarations opened at the pins: `UpperSemicontinuous` (`Mathlib/Topology/Semicontinuity/Defs.lean`), `EReal` (`Mathlib/Data/EReal/Basic.lean`); the six names of C01 searched in both pinned trees, none found; `CalderonZygmundOperator.weakType_one` is declared in `TauCetiRoadmap/PDE/Suggested.lean`.
- Cross-roadmap citations resolved: 2 (table above); `TauCetiRoadmap/BanachAlgebras/README.md` and `TauCetiRoadmap/AlgebraicTopology/README.md` at this head are identical to main's.
- Record of the README at the merge base (`66d1f26`): no layer removed, retitled or added; the folder's change against main is still §§3.2a and 3.4a with their list lines (141 insertions, 4 lines extended in place). The changed `*Needs:*` line is main's own wording, taken in by merging main; the pull request changes no file outside the roadmap folders it names.
- Dependency check: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PDE/Suggested.lean`: no error; the warnings are `declaration uses sorry` and the one of N02. The file is unchanged since `61d121e`, so the `#check @name` comparison and the one-tactic probe were not run again.
- The description's text on PDE ("PDE gains §3.2a … and §3.4a") agrees with the head; the change since `61d121e` alters nothing it describes.

Overlap check: read CapacityAndFinePotentialTheory, EllipticSystemsAndElasticity, RealVariableHarmonicAnalysis; nothing shared by the changed passage (Schauder's fixed-point theorem is owned by BanachAlgebras §8.2 and cited, not restated). The other open pull request that touches this folder merges cleanly with this one.

Source independence: changed passages only; 1 passage (the `*Needs:*` line of §9.2) compared with 0 sources, since it is a list of supplier names with no source wording; none shared; largest share of the README's citations Gilbarg–Trudinger; contents not compared (no layer added, removed or reordered).

Research link: Layers 3–5 are the classical elliptic theory of Gilbarg–Trudinger (1983). The added §§3.2a and 3.4a supply the subharmonic-function input (Demailly's book, Ch. I §4; Hörmander 1990, Theorem 4.1.9) to the pluripotential theory of ComplexComparisonPartII and to CapacityAndFinePotentialTheory. Rests on the README's overview and references and on `demailly-agbook`.

## Not verifiable

- Hörmander, *The Analysis of Linear Partial Differential Operators I*, Theorem 4.1.9 (§3.4a (b)): no legal open copy and no text in the sources cache; not opened, as in the previous review.
- The seeded sample targets other than §9.2 (1.2, 1.3, 1.8, 3.4a, 4.2, 4.4, 5.6, 5.7, 6.3, 6.7, 7.3, 8.1, 8.2, 9.3) lie in text unchanged since `61d121e` and are outside an incremental re-review.

Automatic checks set aside as false positives: the check that the roadmap's Lean files build with `sorry` as the only warning reported a failure, but the build does not fail: every module compiles with no error, and the one extra warning is a style linter's remark (a `simpa` that `simp` alone closes) at line 190 of `TauCetiRoadmap/PDE/Suggested.lean`, in a file this pull request does not change. It is format note N02, not a finding.

## Source issues

- **Misprint** in demailly-agbook at Theorem 4.18, proof, printed page 35: the source derives the inequality between the mollification and the function from (4.19), a corollary stated after 4.18 and deduced from it; it should be formula (4.11) with the sub-mean-value inequality 4.12; affects nothing.

## For the human reviewers

- none

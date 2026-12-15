# Review of FiniteTensorAndExactModuleCategories (pull request #6418 at 44006b4)

**Verdict:** needs changes

**Summary.** An incremental re-review: the folder is identical to the one read at `5f1fd72` (0 changed lines; the new commit touches only two other roadmaps of the pull request), so both findings of the previous review stand as written. §0.6 still takes QuasiHopfAlgebrasAndTwists §1.2 as a supplier while that section takes this roadmap's §0.1, and it still asks for a comparison with a "sum-of-units" API that is about a different notion. The two small corrections and the format note also stand; nothing is left for a human to decide.

## R01 (P2) — §0.6 takes QuasiHopfAlgebrasAndTwists §1.2 as a supplier, while that section takes this roadmap's §0.1: the two roadmaps supply each other

Supply must run one way. On `main`, QuasiHopfAlgebrasAndTwists §1.2 ends "*Needs:* 0.2, 1.1; FiniteTensorAndExactModuleCategories §0.1 for finite algebra models" (its README, line 192), and its supplier contracts have a subsection "From FiniteTensorAndExactModuleCategories" (line 641). The *Needs:* line of §0.6 here (line 180) still reads "QuasiHopfAlgebrasAndTwists §1.2 for the one-sided-rigidity comparison", so Layer 0 here needs Layer 1 there, which needs Layer 0 here; whichever is built first waits for the other. The README on `main` does not name QuasiHopfAlgebrasAndTwists at all, so the edge is new in this pull request.

The edge also carries nothing. The sentence it serves (line 178), "Compare the one-sided-rigidity theorem for finite linear ring categories with simple unit with QuasiHopfAlgebrasAndTwists §1.2, which owns that construction", compares a theorem with the section that states it; §0.6 states no second form, so an implementer has no target.

Smallest change: delete that sentence and the last clause of the *Needs:* line. If a pointer is wanted, it belongs in `## Scope and ownership`, as a statement of what this roadmap does not own.

## R02 (P2) — The "native sum-of-units API" is about direct sums of copies of `𝟙`, not about the summands `𝟙_i` of `𝟙`; there is no comparison to prove

The last sentence of the first paragraph of §0.6 (line 176), "Use the native sum-of-units API and prove its comparison with this decomposition", and the *Needs:* item "Tau Ceti CategoryTheory.Monoidal.SumOfUnits" (line 180) send an implementer to a module that says nothing about the decomposition `𝟙 = ⊕ 𝟙_i`. At the pin, `TauCeti.IsSumOfUnits X` (`TauCeti/CategoryTheory/Monoidal/SumOfUnits.lean`) says that `X` is isomorphic to a finite direct sum of copies of the whole unit `𝟙_ C`. For `X = 𝟙` it holds trivially (one copy). For a summand it fails as soon as the unit is not simple: in `Vec_k ⊕ Vec_k` with componentwise tensor product, `𝟙 = (k, k)` and `𝟙_1 = (k, 0)`, while `𝟙^n = (kⁿ, kⁿ)`, so `𝟙_1 ≅ 𝟙^n` for no `n` (`n = 0` gives `0`, `n ≥ 1` has nonzero second component). The file has no idempotent of `End(𝟙)`, no summand of the unit and no component subcategory.

Smallest change: delete the sentence and the *Needs:* item. If a statement about that predicate is meant, state it with its hypotheses, for example: in the ring category `C_ii` (unit `𝟙_i`), the objects that are sums of units are those isomorphic to `𝟙_i^n`.

## C01 — [EGNO] §4.8 supports nothing in §0.6, and the component statements have exact locators

The Source line (line 184) cites "§§4.3–4.4 and 4.8". §4.8 is on semisimple multitensor categories (Proposition 4.8.1: `*V ≅ V*` in the semisimple case), which §0.6 does not state. The component decomposition is Remark 4.3.4 with Exercises 4.3.3 and 4.3.6; the nonzero product with matched middle index is Exercise 4.3.11(1); the one-sided-rigidity theorem is Proposition 4.2.10. Drop "and 4.8" and name those items.

## C02 — "characterize indecomposable multitensor blocks" names a theorem without stating it

An implementer cannot tell which characterization is the target (line 176); [EGNO] Definition 4.1.1 only defines indecomposability. A statement that follows from the items of the same section: on the index set of the `𝟙_i`, the relation `C_ij ≠ 0` is an equivalence relation; `C` is the direct sum of the multitensor categories spanned by its classes; and `C` is indecomposable iff `C_ij ≠ 0` for all `i, j`. Write the statement that is meant.

## N01 — Form of §0.6

The formulas of §0.6 stand outside code spans (`𝟙_i⊗𝟙_j=0`, `C_ij=𝟙_i⊗C⊗𝟙_j`, `Ext¹_C(𝟙,𝟙)=0`, `Rep_k(C_p)`), unlike §§0.1–0.5; the [EGNO] entry of `## References` does not list §§4.3–4.4, which §0.6 cites.

## Previous findings

- R01 — not repaired: line 180 still reads "QuasiHopfAlgebrasAndTwists §1.2 for the one-sided-rigidity comparison"; QuasiHopfAlgebrasAndTwists §1.2 on `main` still needs this roadmap's §0.1. Written again as R01.
- R02 — not repaired: line 176 still reads "Use the native sum-of-units API and prove its comparison with this decomposition". Written again as R02.
- C01, C02, N01 — not repaired: lines 176 and 184 are unchanged. Written again.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.6: comparison with the "sum-of-units API" | `Vec_k ⊕ Vec_k`, `X = 𝟙_1 = (k,0)`; `X = 𝟙` | `IsSumOfUnits (k,0)` needs `(k,0) ≅ (kⁿ,kⁿ)`: `n = 0` gives `0`, `n ≥ 1` second component `kⁿ ≠ 0`; `X = 𝟙`: `n = 1` | no comparison exists | R02 |
| §0.6: one-sided-rigidity comparison with QuasiHopfAlgebrasAndTwists §1.2 | the two *Needs:* lines | here §0.6 → there §1.2; there §1.2 → here §0.1 (README on `main`, line 192) | mutual supply | R01 |
| §0.6: "characterize indecomposable multitensor blocks" | `Vec_k ⊕ Vec_k`; `(k×k)`-bimodules | `C_12 = 0`: decomposable; all four `C_ij = Vec_k ≠ 0`: indecomposable | statement not written | C02 |
| §0.6: `C_ij ⊗ C_kl` zero unless `j = k`; duals in `C_ji` | `(k×k)`-bimodules | `k_{12} ⊗ k_{21} = k_{11} ≠ 0`; `k_{12} ⊗ k_{12} = 0`; `(k_{12})* = k_{21}` | holds; EGNO lines 3765–3772, 3812–3814 | C01 (locators) |

The rows for the untouched statements stand as in the previous review, of `5f1fd72`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.6 | QuasiHopfAlgebrasAndTwists §1.2 | yes, on `main` (unchanged by this pull request) | yes: it owns the one-sided-rigidity theorem ([EGNO] Proposition 4.2.10) | its own *Needs:* cites this roadmap's §0.1: mutual supply (R01) |

- Change since `5f1fd72`: 0 lines in this folder; the new commit changes `TauCetiRoadmap/BraidedFusionWittAndCores/README.md` and `TauCetiRoadmap/FusionArithmeticAndLifting/README.md`, both the pull request's own folders. No file outside its seven roadmap folders changes.
- Source locators: none re-read (no changed passage); those of §0.6 stand as checked at `5f1fd72` (11 in EGNO). The seeded targets 0.1–0.5 and 1.1–3.3 are untouched text; 0.6 is as reviewed before.
- Library declarations opened at the pin: `TauCeti.IsSumOfUnits` in `TauCeti/CategoryTheory/Monoidal/SumOfUnits.lean` (still "a finite direct sum of copies of `𝟙_ C`").
- Cross-roadmap citations resolved: 1 (above), against `main` at `fa105be`.
- Elaboration of `TauCetiRoadmap/FiniteTensorAndExactModuleCategories/Suggested.lean` (unchanged by this pull request): four `sorry` warnings (lines 66, 72, 82, 90), nothing else.
- Dependency check output: `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. It does not see the mutual supply of R01, which is read from QuasiHopfAlgebrasAndTwists §1.2 and its supplier contracts on `main`. Automatic checks: all passed; one note about form (`import Mathlib`), not raised.
- Pull request text: "supplies FiniteTensorAndExactModuleCategories §0.6 … units and unit self-extensions" and "Published IDs are preserved" agree with the head; it does not mention the new supplier, which R01 removes.
- Overlap: the one other open pull request changing this folder merges cleanly with this head; no cited id dropped, none dropped here.

Overlap check: read TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, ConcreteFusionCategories, BraidedFusionAndModularData, QuasiHopfAlgebrasAndTwists; the one-sided-rigidity theorem is named here and owned by QuasiHopfAlgebrasAndTwists §1.2 (R01); nothing else shared.

Source independence: changed passages only; 0 passages changed since `5f1fd72`, so none compared anew (5 passages of §0.6 compared with EGNO at `5f1fd72`, none shared); largest share EGNO, 22 of 28 bracketed citations; contents not compared (no layer added, removed or reordered).

Research link: §0.6 is the Deligne–Milne semisimplicity of the unit and the Etingof–Ostrik absence of unit self-extensions as given in Etingof–Gelaki–Nikshych–Ostrik (2015, §§4.3–4.4); Layers 2–3 are their exact module categories, with Douglas–Schommer-Pries–Snyder (2014), prerequisites of tensor Morita theory; rests on the README's sources, both read.

## Not verifiable

- None.

## Source issues

- none

## For the human reviewers

- none

# Review of QuadraticFormInvariants (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `f141f54`. The change takes 6C's item 13 (the Hilbert symbol as the sign of Class Field Theory's local symbol) out of 6C's *Needs:* line and records it as 7C's local identification. That breaks the 6C ↔ 7C cycle. The pinned Tau Ceti proves `TauCeti.hilbertSymbol_eq_cohomological` through the cup-norm theorem, as the new text says, and the item keeps its id and its statement in 6C. Nothing blocks: there is one small correction, the order against the other open pull request that edits this README, and no format notes; the only point left for a human is the usual one, that the largest source is uncertified.

## C01 — The description does not say how this change is ordered against the IntegralLattices pull request, which also edits this README and conflicts with it

The IntegralLattices pull request (#1411) also revises `TauCetiRoadmap/QuadraticFormInvariants/README.md`. It rewrites the opening overview and moves Scope and ownership and Exact supplier contracts after the layers. A three-way merge of the two READMEs against the merge base leaves one conflict, at "How to read the build" (line 390 here), because #1411 moves the block just before it. Whichever pull request merges second has to apply the other's change again. #1411 keeps the three passages edited here word for word, so these edits carry over unchanged. One sentence in the description would settle it, for example: "QuadraticFormInvariants is also revised by the IntegralLattices pull request (#1411); whichever merges second re-applies the other's change, and the three passages edited here are unchanged there."

<details><summary>What was checked</summary>

- The previous AI review of this folder (of another pull request) raised no finding, so there was nothing to check for repair.
- The three changed passages: the build guide (lines 389–395), the new paragraph after 6C's *Needs:* line (lines 1663–1670) and Layer 6's Dependencies (lines 1845–1850). Also the untouched passages they cite: 6C item 13, the 6C paragraph on the symbol, 6E Milestones 1 and 2 and the cup compatibility, 7C's local identification, and the Layer 7 Dependencies.
- Seeded sample in the affected text: "The symbol", "The classical construction, before any cohomological normalization", "Milestone 1", "Milestone 2" and "Compatibility with the cup product". The other eight targets of the sample are in Layers 2, 3, 5 and 9, which the change does not touch or affect.
- Automatic checks: the worker's run passes. The dependency check reports no problem. `Suggested.lean` elaborates with no output, and the change touches no Lean.
- Not verifiable: Serre, *Local Fields* XIV §2, Gille–Szamuely 4.7 and O'Meara 63:17–18 are settled as uncertified.
- Automatic checks set aside as false positives: the check for edits outside the folder, run by hand against the base branch, lists 41 files in the other roadmap folders this pull request revises. They are the pull request's own.

</details>

## Verified sound

| # | Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|---|
| A1 | New 6C paragraph: item 13 is 7C's identification and "runs through the cup-norm theorem" | proof terms at the pinned Tau Ceti | `hilbertSymbol_eq_cohomological` ← `localSymbol_eq_zero_iff_hilbertSymbol_eq_one` ← `cup_kummerClass_eq_zero_iff_hilbertSymbol_eq_one` ← `cup_kummerClass_eq_zero_iff` (CupNorm.lean) | holds | none |
| A2 | The cycle the change breaks | *Needs:* lines at `f141f54` and at head | base: 6C → 7C (item 13); 7C identification → five-fold criterion → 6C symbol: a two-section cycle. Head: 6C names no 7C; 7C → 6C item 1 only | holds | none |
| A3 | Build guide: 7C needs Layers 2 and 7B and 6C's definition, for the five-fold criterion and the identification | 7C's three *Needs:* lines | cup-norm: Layer 2, 7B milestone 6, 7A; four descriptions: 6C symbol; identification: five-fold criterion, ClassFieldTheory Layer 5; 7A lies under 7B | holds | none |
| A4 | Layer 6 Dependencies: "no other part of Layer 6 needs Layer 7" | every *Needs:* line of 6A–6E | only 6E Milestone 2 (7B milestones 4, 6 and item 3); 6E's cup paragraph cites 7C as agreement, not need; 6C item 4 uses ClassFieldTheory Layer 5 | holds | none |
| A5 | Item 13: `(a,b)_K = hilbertSign(localSymbol_tr((a),(b)))` for every `tr : H²(G_K, μ₂) ≃+ ZMod 2` | `ℚ_2`, `ℚ_3`, `ℝ` at `(−1,−1)` | `ℚ_2`: symbol −1, cup ≠ 0, `tr` gives 1, sign −1; `ℚ_3`: +1, cup 0, sign +1; `ℝ`: −1, `H² = ℤ/2`, sign −1 | holds | none |
| A6 | Item 13: "no instance" over finite and number fields; independence of `tr` | `𝔽_q` with q odd, `ℚ`; `Aut(ZMod 2)` | `H²(𝔽_q, μ₂) = Br(𝔽_q)[2] = 0`; `Br(ℚ)[2]` infinite: no `tr`; `ZMod 2` has one additive automorphism, so the sign is independent of `tr` | holds | none |
| A7 | 7C cup-norm theorem (headline) | `ℝ`, `(−1,−1)`; `ℚ`, `(2,−1)` | `−1 = x² + y²` has no real solution: cup ≠ 0; `−1 = 1² − 2·1²`: cup 0 (Steinberg, `2 + (−1) = 1`) | holds | none |
| A8 | Layer 2 four-fold criterion (headline) | `ℚ_2`: `(2,5)`, `(5,5)` | `ω(5) = 3` odd, so `(2,5)_2 = −1`: division, `⟨1,−2,−5⟩` anisotropic; `5 = 5² − 5·2²`: `(5,5)` splits | holds | none |
| A9 | 6D classification by `(dim, d, s)` (headline) | `ℝ`: `⟨1,1,1,1⟩`, `⟨−1,−1,−1,−1⟩`; `ℚ_2`: `⟨1,1⟩`, `⟨−1,−1⟩` | `ℝ`: `d = 1`, `s = (−1)⁶ = +1` for both, not isometric (local hypothesis needed); `ℚ_2`: `s = +1` against `−1` | holds | none |
| A10 | Layer 9 relative formula (headline) | `ℚ`, `L = ℚ(i)`, `a = 1+i` | `T⟨1+i⟩ = 2(u−v)² − 4v² ≅ ⟨2,−1⟩`, `w₂ = 0`; RHS: `w₂⟨2,−2⟩ = 0`, `N^Ev = (2)∪(2)+(2)∪(−1) = 0`, `(−1)∪(2) = 0` | holds | none |
| A11 | Layer 9 Evens-norm value (headline) | `ℝ`, `L = ℂ`, `a = i` and `a = 1` | `Tr i = 0`: `(2)∪(−1) = 0`, since 2 is a square; `a = 1`: `(2)∪(1)+(2)∪(−1) = 0`; matches `x = 0` in `H¹(ℂ)` | holds | none |
| S1 | "The symbol" (6C) | `TauCeti.hilbertSymbol` at the pin; `ℚ_2`, `(−1,2)` | defined over every field in `HilbertSymbol/Basic.lean`; `2 = 1² + 1²` gives +1 | holds | none |
| S2 | "The classical construction" (6C) | its 10 named declarations; `ℚ_2`, `a = 5` | all found at the pins; unramified `ℚ_2(√5)` has norm group of even valuation, index 2, and 2 is no norm | holds | none |
| S3 | "Milestone 1" (6E) | EKM Fact 98.13(3),(4), p. 391; `⟨−1,−1⟩` over `ℚ_2` | ekm2008 lines 20510–20534, printed 391: square trivial, norm criterion; `ε[ℍ_{ℚ_2}] = −1 = (−1,−1)_2` | holds | none |
| S4 | "Milestone 2" (6E) | `[(−1,−1)]` over `ℚ_2`; its six named declarations | division, so `invMap = 1/2`, `h2MuEquivZMod ↦ 1`, sign −1 = `(−1,−1)_2`; its six declarations found in `Invariant.lean`, `LocalSymbol.lean`, `ULift.lean` | holds | none |
| S5 | "Compatibility with the cup product" (6E) | EKM Example 99.5, p. 395 | ekm2008 lines 20849–20877, printed 395: `(a) ∪ (b)` is the class of `(a,b)` in `Br₂` when char ≠ 2 | holds | none |

- Incremental review: 16 changed lines since `f141f54`, in three passages; no heading, layer, item or Lean declaration added, removed or renumbered. 6C item 13 keeps its id and statement.
- Source locators checked against the text: 3 (EKM Fact 98.13(3), (4), p. 391; Example 99.5, p. 395).
- Library declarations opened at the pinned Tau Ceti: `TauCeti/FieldTheory/GaloisCohomology/MuTwo/LocalSymbol.lean` (`localSymbol_eq_zero_iff_cup`, `localSymbol_eq_zero_iff_hilbertSymbol_eq_one`, `hilbertSymbol_eq_cohomological`) and `CupNorm.lean` (`cup_kummerClass_eq_zero_iff`, `cup_kummerClass_eq_zero_iff_hilbertSymbol_eq_one`). Another 25 names of 6C, 6E and 7C were located, including Mathlib's `QuadraticAlgebra.det_toLinearMap_eq_norm`.
- Cross-roadmap citations resolved: ClassFieldTheory Layers 5 and 14 (this pull request's ClassFieldTheory edit splits one paragraph in Layer 8). K2SymbolsBrauerPartII, QuaternionArithmetic and IntegralLattices cite the comparison as 6C/6E material; those ids stay.
- Overlap facts: no id dropped and none defined only by an open revision. One other open pull request (#1411) changes this README, and a three-way merge of the two READMEs against the merge base conflicts in one hunk (C01).
- Automatic checks: the worker's run passes. My run with `--base origin/main` reports only `outside-folder=41`, the pull request's own folders. The three-dot diff outside the named folders is empty.
- Dependency check, verbatim: `depcheck: 51 roadmaps, 246 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output (its theorems are proved). The four signatures are those of the previous review; the change touches no Lean. The downstream-use check is not run in an incremental review.

Overlap check: read QuadraticFormInvariantsPartII, GlobalQuadraticForms, ProfiniteCohomology, OrthogonalSpinGroups, QuaternionArithmetic; nothing shared. The comparison `TauCeti.hilbertSymbol_eq_cohomological`, which the change reassigns from 6C to 7C within this roadmap, is owned here alone (QuaternionArithmetic and IntegralLattices consume it), and ClassFieldTheory still owns the local symbol (its Layer 5).

Source independence: changed passages only: 3 passages compared with 1 source (ekm2008, at the locators of the affected passages), none shared; the changed passages cite no source and are dependency prose. The largest share is lam2005, 33 of 99 locators (the change adds none). Contents were not compared, since no layer is added, removed or reordered, and lam2005's text cannot be read.

Research link: Layer 9 is the degree-two case of Kahn's relative Stiefel–Whitney formula (Kahn 1984, Théorème 2), proved through Serre's trace-form theorem (Serre 1984, Théorème 1′). Layers 5 and 7 give the invariant `e₂` of Elman–Karpenko–Merkurjev (2008, Theorem 14.3). This rests on the README's References and on `kahn1984`, `serre1984cmh` and `ekm2008`.

## Not verifiable

- Serre, *Local Fields* XIV §2 (Props. 4–5), cited in 7C and 6E Milestone 2: `serre1979lf` is settled as uncertified, so there is no text to read.
- Gille–Szamuely 4.7, cited in 7C: `gilleszamuely2017` is settled as uncertified.
- O'Meara 63:17–18, cited in 6E Milestone 1: `omeara1963` is settled as uncertified.

Automatic checks set aside as false positives: the check for edits outside the folder, run by hand against the base branch, lists 41 files in the other roadmap folders this pull request revises; the pull request owns those folders.

## Source issues

- none

## For the human reviewers

- **Not tested.** `lam2005` carries 33 of the README's 99 locators and is uncertified. Its wording was not compared with the roadmap, and its contents were compared only through the chapter numbers the README's References give.

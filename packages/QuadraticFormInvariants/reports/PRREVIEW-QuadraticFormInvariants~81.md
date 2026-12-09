# Review of QuadraticFormInvariants (pull request #1411 at 97e9c63)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 637 changed lines since `29845f9`. The change is a rewritten opening overview, five added Checks blocks (Witt ring, quadratic defect, Hilbert symbol, sign dictionary, Stiefel–Whitney classes), a restated ProfiniteCohomology supplier contract, two Dependencies lines, and the scope and supplier contracts moved after the layers; every statement of the overview was read against the layer that makes it and every Check was recomputed, and no finding results. Accepted; four small corrections and no format note, none blocking: one added Checks heading names a Tau Ceti declaration the pin no longer has, the same stale names stand in untouched text, and the description omits the rewritten overview and the order with five conflicting pull requests. Nothing beyond the usual untested uncertified source is left for a human.

## C01 — The added Checks in 6C are headed by `TauCeti.hilbertSign`, which the pinned Tau Ceti does not declare

A reader who searches the library for the declaration the Checks say they test finds nothing. In 6C, after item 14 (README line 1514), the added heading reads "**Checks** for the dictionary `TauCeti.hilbertSign`". At the pin the name occurs nowhere in Tau Ceti: the sign of `x : ZMod 2` is Mathlib's power `(-1 : ℤˣ) ^ x`, and `TauCeti/Data/ZMod/IntUnitsPower.lean` characterises it by `TauCeti.neg_one_uzpow_eq_one_iff` and `TauCeti.eq_neg_one_uzpow_iff`; `TauCeti.hilbertSymbol_eq_cohomological` (`TauCeti/FieldTheory/GaloisCohomology/MuTwo/LocalSymbol.lean`) is stated with that power. The three Checks themselves are true of this map (`0 ↦ +1`, `1 ↦ −1`, sums to products).

The smallest change: head the block "**Checks** for the sign dictionary `x ↦ (-1 : ℤˣ) ^ x`", and in the description replace "the sign dictionary `TauCeti.hilbertSign` (6C)" by "the sign dictionary `0 ↦ +1`, `1 ↦ −1` (6C)".

## C02 — Untouched text: `README.md`, Conventions, 6A, 6C item 13, 6E and Scope and ownership cite five Tau Ceti names the pin no longer has

For a separate pull request; the text is main's. At the pin the following names occur nowhere: `TauCeti.hilbertSign` (Conventions, line 167; 6C item 13, line 1495; 6E, line 1625; Scope and ownership, lines 2682 and 2686), `TauCeti.hilbertSign_add` and `TauCeti.hilbertSign_sum` (line 2687), `TauCeti.hilbertSymbol_eq_hilbertSign_kummerBrauerClass` (6E, line 1628) and `TauCeti.unitFiltrationGradedSuccEquivResidueField` (6A, line 1181). What the pin has instead: Mathlib's `(-1 : ℤˣ) ^ x` with `uzpow_add` (`Mathlib/Data/ZMod/IntUnitsPower.lean`) and `Finset.prod_uzpow_eq_uzpow_sum` (`TauCeti/Data/ZMod/IntUnitsPower.lean`); `TauCeti.hilbertSymbol_eq_neg_one_uzpow_kummerBrauerClass` (`TauCeti/FieldTheory/GaloisCohomology/MuTwo/LocalSymbol.lean`); and `TauCeti.unitFiltrationGradedSuccEquivResidueFieldOfUniformizer` (`TauCeti/NumberTheory/LocalField/UnitFiltration/Graded.lean`). No statement changes; each line needs only the name the pin has.

## C03 — The description's QuadraticFormInvariants paragraph does not say that the opening is rewritten and two sections moved

A reader of the description expects 88 added lines of Checks and contract wording, and meets a 637-line diff. The paragraph lists the Checks, the ProfiniteCohomology contract, the introduction of Layer 7 and the Dependencies of Layers 3 and 5, and nothing else. The head also replaces the opening Summary (the paragraph with its three "high points") by a five-paragraph overview with a guide to the layers, and moves §*Scope and ownership* and §*Exact supplier contracts* from before the layers to after *Downstream consumers*, with "Layers 0 to 9 below" become "above". The description says this of IntegralLattices only.

Text that would be right, added to the paragraph: "The opening Summary is rewritten as an overview that states the splitting criterion, the local classification, the cup-norm theorem and Kahn's formula with their hypotheses; §*How to read the build* and §*Conventions* now follow it, and §*Scope and ownership* and §*Exact supplier contracts* move after the layers, unchanged apart from the ProfiniteCohomology contract."

## C04 — Five open pull requests conflict with this head in this README and the description gives no order for them

Whoever merges second must rebase, and the description does not say who. It gives the order for #4355, #4396, #4628 and #4629 ("This pull request merges first, and they rebase on it"). A trial merge of this head with each of #4172 (`9bca6c3`), #4186 (`3341474`), #4189 (`a581829`), #4349 (`42fc318`) and #4811 (`7a12418`) also reports a content conflict in `TauCetiRoadmap/QuadraticFormInvariants/README.md`; the reordering of the sections makes this likely for any revision of the scope or the contracts. Add the five to the sentence that gives the order, on whichever side the author intends.

## Verified sound

| # | Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|---|
| O1 | Overview: `(a,b)` splits iff `b = x² − ay²`; three further equivalents; `(5,5)` splits and `(2,5)` is division over `ℚ₂` | Layer 2's five conditions; `a` a square; `ℚ₂` | Same five conditions as Layer 2; `25 − 5·4 = 5`; `(2,5)₂ = (−1)^((25−1)/8) = −1`; `a` square: all hold | holds | none |
| O2 | Overview: local classification by `(dim, d, s)`, `s = ∏_{i<j}`, `2` invertible; `ℝ` control | 6D statement and Layer 6 scope; `⟨1,1,1,1⟩`, `⟨−1,−1,−1,−1⟩` over `ℝ` | 6D: plain `d`, same hypotheses, dyadic included; both forms: dim 4, `d = 1`, `s = (−1,−1)⁶ = +1`, signatures `4 ≠ −4` | holds | none |
| O3 | Overview: cup-norm theorem; `Br[2] ≃ H²` sends `[(a,b)]` to `(a) ∪ (b)` and Hasse to `w₂` | 7B milestones 4, 6; 7C; Layer 8 | `TauCeti.cup_kummerClass_eq_zero_iff`, `brauer2EquivH2_quaternionClass`, `brauer2EquivH2_hasseInvariant` exist at the pin; `∏_{i<j}` goes to `∑_{i<j}` | holds | none |
| O4 | Overview: `w₂(T⟨a⟩) = w₂(T⟨1⟩) + N^Ev(x) + w₁(T⟨1⟩) ∪ cor(x)` for `L = K(√d)` | `a = p + q√d`, `Tr a ≠ 0` and `= 0` | `T⟨1⟩ ≅ ⟨2,2d⟩`: `w₂ = (2)∪(d)`, `w₁ = (d)`; Gram det `4d·N a`; LHS `(t)∪(−d·N a)`; `(d)∪(N a) = 0`; RHS equal. `Tr a = 0`: `0 = 0` | holds | none |
| O5 | Overview: `N^Ev((a)) = (Tr a)∪(−d·N a) + (2)∪(d)`, or `(2)∪(d)` when `Tr a = 0` (seeded target) | Kahn Lemme II.2.1 (kahn1984 line 763); `a ∈ K` | Source gives both cases as stated. `a ∈ K`: value `(a)∪(a) + (a)∪(d)`, the known `N(res z) = z² + zχ`; restriction to `L`: `(t)∪(−N a) = (a)∪(σa)` | holds | none |
| W | Layer 4 Checks: `⟨1,−1⟩ ↦ 0`; `W(ℂ)` has 2 elements; `⟨1,1⟩ ≠ 0` in `W(ℝ)`; `⟨a⟩ + ⟨−a⟩ = 0` | `ℂ`, `ℝ`, general `K` | `⟨1,1⟩ ≅ ⟨1,−1⟩` over `ℂ`; signature 2 over `ℝ` while dim mod 2 gives 0; `⟨a,−a⟩` isotropic at `(1,1)` | holds | none |
| D | 6B Checks: defects over `ℚ₂`, `ℚ₃` | `1, 5, −1, 2, 5/4, 20, −5` in `ℚ₂`; `−1` in `ℚ₃` | `v(−1−1) = 1`, `−1` not a square mod 4; `v(2−ξ²) ≤ 1`; `5/4 − 1/4 = 1`; `δ(20) = 2 + 2 = 4`; `v(−5−1) = 1`, `2 ≠ 8`; `−1−ξ²` a unit mod 3 | holds | none |
| H | 6C Checks: symbol values, non-bimultiplicativity over `ℚ` | `(1,b)`, `(a,−a)`; `ℚ₂`, `ℝ`, `ℚ₃`; `(−1,3)`, `(−1,7)`, `(−1,21)` over `ℚ` | `((b+1)/2)² − ((b−1)/2)² = b`; wrong sign: `−1 = 0² − 1²`; `1+1 ≡ −1 mod 3`; `3`, `7`, `21 = 3·7` not sums of two squares: `−1`, `−1`, `−1 ≠ (+1)` | holds | none |
| HS | 6C Checks of the sign dictionary | `a = b = 1` and `a = b = −1` over `ℚ` | Pin's formula: finite `∏ᶠ` times real places; all-zero invariants give `1·1`; Hamilton: `1` at `2`, `∞`: `(−1)(−1) = +1` | holds; name stale | C01 |
| S | Layer 8 Checks: `w₁`, `w₂` on `⟨1,−1⟩`, `⟨−1,2⟩`, `⟨−1,−1⟩`, `⟨1⟩ ≅ ⟨4⟩` | `ℚ`, `ℚ₂`, `ℝ`, `ℚ₃` | `(−1,2)₂ = +1` as `2 = 1+1`; `(2,2)₂ = (2,−1)₂ = +1`, `(−1,−1)₂ = −1`, so `i ≤ j` sum is nonzero; `(−1,−1)₃ = +1` | holds | none |
| P | Supplier contract and Layer 7 introduction: ProfiniteCohomology's names | that roadmap's `Suggested.lean`, identical to main's | 17 `abbrev`s found (lines 118–521); `cup` a `def` (352) on `TopPairing`; no declaration named `res`, `infl`, `kummerMap`, `kummerIso`, `kummerShortExact`, `hilbert90`, `B2`, `explicitCup11` | holds | none |
| L | Dependencies of Layers 3 and 5 name Layer 1 | *Needs:* lines of the two layers | Layer 3: "Layer 1's hyperbolic class"; Layer 5: "Layer 1's Witt cancellation" | holds | none |

- Previous review (of `60aa3a4`): no finding to check; its one earlier finding was already repaired there.
- Seeded sample: of the thirteen targets, "The value of the Evens norm on a Kummer class" falls in changed text (the overview restates it) and was read at Kahn Lemme II.2.1 and Prop. II.3.5 (kahn1984 lines 763–765, 1044–1058); the other twelve lie in text the change neither alters nor affects.
- Record: no layer, section heading or item of the README at the merge base is removed or retitled; the old Summary's list of three high points is replaced by the overview, which states all three.
- Library declarations opened at the pinned Tau Ceti: `nonempty_algEquiv_matrix_tfae` (`Algebra/Quaternion/SplittingCriterion.lean`), `cup_kummerClass_eq_zero_iff` (`FieldTheory/GaloisCohomology/MuTwo/CupNorm.lean`), `brauer2EquivH2_quaternionClass` (`Algebra/CrossedProduct/CupProduct.lean`), `brauer2EquivH2_hasseInvariant` (`FieldTheory/QuadraticForm/StiefelWhitney/Hasse.lean`), `galoisEvens2_kummerClass` and its trace-zero form (`…/StiefelWhitney/Evens/Kummer/Value.lean`), `sw2Class_formClass_traceTransfer_smul_sq` (`…/StiefelWhitney/QuadraticExtension.lean`), `hilbertSymbol_productFormula`, `hilbertSymbol_eq_cohomological`; the four file paths the merge of main renamed exist.
- Cross-roadmap citations resolved: ProfiniteCohomology (26 names, row P; Layer 13 is its Evens norm), ClassFieldTheory Layer 5, `LocalFieldsRamification.map_norm_unitFiltration_zero` (`Completed/LocalFieldsRamification/Suggested.lean`).
- Automatic checks: all pass on the folder; outside it the pull request changes only `TauCetiRoadmap/IntegralLattices/`, which is its own. Dependency check, verbatim: `depcheck: 34 roadmaps, 156 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output (no `sorry`: its two theorems are proved); the file is unchanged by this pull request and its four elaborated signatures carry every binder the README names. No one-tactic probe applies, there being no sorried theorem.
- Downstream use: local classification (Global Quadratic Forms' input), 4 clauses: nonarchimedean local field with `2` invertible → Layer 6 scope; plain `d` → Layer 3; `s` → 6C `localHasse`; the equivalence → 6D `QuadraticForm.equivalent_iff_finrank_eq_and_discr_eq_and_localHasse_eq`.

Overlap check: read QuadraticFormInvariantsPartII, GlobalQuadraticForms, ProfiniteCohomology, K2SymbolsBrauerPartII, GeometryOfNumbersAndQuadraticArithmeticPartII; nothing shared: each cites this roadmap as owner of the Hilbert symbol, the local classification, the Brauer comparison and the transfer, and the change adds no object. OrthogonalSpinGroups, which this README records as importing three names, was not read at its open head.

Source independence: changed passages only: 4 passages compared with 3 sources (the overview's Kahn and Evens-norm sentences with kahn1984 Théorème 2 and Lemme II.2.1, its `Br[2]` paragraph with ekm2008 Examples 99.1 and 99.5, its `w₂` sentence with the introduction of serre1984cmh), none shared beyond the formulas; largest share lam2005, 33 of 99 locators; contents not compared, since no layer is added, removed or reordered; lam2005's text could not be read.

Research link: Layer 9 is the degree-two, rank-one case of Kahn's relative Stiefel–Whitney formula (Kahn 1984, Théorème 2), through Serre's trace-form theorem (Serre 1984, Théorème 1′); Layers 5 and 7 give the invariant `e₂` of Elman–Karpenko–Merkurjev (2008). Rests on the README's References and on `kahn1984`, `serre1984cmh`, `ekm2008`.

## Not verifiable

- Locators into `lam2005`, `serre1973cia`, `serre1979lf`, `omeara1963`, `scharlau1985`, `gilleszamuely2017`, `milnor1970`, `delzant1962` and `omeara1955`: settled as uncertified, no text to read; none is in a changed passage.

## Source issues

- none

## For the human reviewers

- **Not tested.** `lam2005` carries 33 of the README's 99 locators and is uncertified: its wording was not compared with the roadmap. The changed passages cite no locator into it.

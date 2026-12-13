# Review of RiemannHypothesisStatementsAndConsequences (pull request #3027 at f9436a3)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/RiemannHypothesisStatementsAndConsequences/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 16 lines changed since `61d121e`: the three citations of the equivalence for primitive Dirichlet characters in ZerosOfLFunctions now read §9.5, where that section stands at this head, and the modulus `(n)` of `ℚ` without the real place is named `Modulus.spanNat` in the five places that used a name the pinned Tau Ceti does not have. Both changes are correct (the section and the declaration were opened), so there is no finding and the folder is accepted. One format note, carried over, remains and does not block; one decision of the human reviewers was applied, and nothing new is left for them.

## N01 — `Deduction.ch_balance` is cited without its file

In the method line of 8.8a (line 463) `Deduction.ch_balance` is still the only [FormalProof] declaration cited without a path. It is in `Development/AutomorphicArithmetic/DedekindLFunctions/LandauTheorems/ChBalance.lean`.

## Previous findings

- The previous review (at `61d121e`) had no finding (no R-numbered remark). Its other remarks:
- C01 (`ratFiniteModulus` is not at the pin) — repaired: lines 1618, 1629, 1649, 1658 and 1885 now read `Modulus.spanNat` (`Modulus.spanNat ℚ 5` in the two Checks), the declaration of the pinned Tau Ceti; no statement changed.
- N01 (`Deduction.ch_balance` without its file) — not repaired: line 463 is unchanged (N01 above).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 9.3, `ζ` clause, `RiemannHypothesis ↔ ZeroFreeRightOf (1/2) riemannZeta`, as the case `q = 1` of ZerosOfLFunctions §9.5 (iii) | `s = 1`; `s = −2`; a hypothetical zero `ρ = 0.3 + it` | Order of `ζ` at `1` is `−1 ≤ 0`: allowed. `−2` has `Re < 1/2`: not read. `1 − ρ̄ = 0.7 + it`, `Re > 1/2`: excluded by (iii) | holds; §9.5 (iii) is literally `ZeroFreeRightOf (1/2)` of `L(·, χ)` |
| 11.1 Check: conductor of the image of the even quadratic character mod 5 is `Modulus.spanNat ℚ 5` | `(−1/5)`; `χ₋₄(−1)` | `(−1/5) = 1` (`5 ≡ 1 mod 4`): even, infinite part empty, finite part `(5)` = `ofIdeal (span {5})`. `χ₋₄(−1) = −1`: odd, `ratModulus 4` keeps the real place | holds; `NeZero 5` is met |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `61d121e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.3 | ZerosOfLFunctions §9.5 | yes, "Primitive Dirichlet characters: the completed and the uncompleted hypothesis" | yes: for primitive `χ` mod `q ≥ 1`, (i) hypothesis on `Λ_χ` ⇔ (iii) order of `L(·, χ)` at most `0` on `Re s > 1/2`; `q = 1` gives `completedRiemannZeta` | main gained §§9.1–9.4 in that layer, so the section this pull request adds takes the next free id, 9.5 |
| 9.3 | ZerosOfLFunctions Layer 9 (`ζ` bridge, *AllOnCriticalLine*, *GRH*) | yes, §§9.2–9.3 | yes: §9.3 proves *GRH* at the `ζ` instance is Mathlib's `RiemannHypothesis` | as on main |
| 9.3 | LFunctions Layer 0 (`AnalyticLFunctionData.dual_completed`, `HasMeromorphicContinuation`, `HasFunctionalEquation.eventuallyEq`, field `norm_rootNumber`) | yes, on main, "completed L-function data" | yes: the layer hands the record, its dual and the three predicates to Tau Ceti; all four names at the pin in `TauCeti/NumberTheory/LFunctions/Data/Basic.lean` | untouched since `61d121e`; the layer's text does not print `dual_completed`, the pinned file declares it |
| 11.1 | AnalyticNumberTheoryPartI §0.30 | yes, "Rational Dirichlet-to-ray-class dictionary", on main and at this head | yes: for `q ≥ 1`, narrow ray class group of `ℚ` mod `(q)∞` ≅ `(ℤ/qℤ)ˣ`, value `χ(n)` at `(n)`, `n > 0`; finite conductor `f`; real place iff `χ(−1) = −1` | used at `q = ψ.level`, `ψ` primitive, which `q ≥ 1` covers |
| 11.1 | LFunctions Layers 0, 3, 4, 5, 8 (`EqOffZero`, `ofSeries`; continuation from a half-plane; `dirichletData`; `PrimitiveRayClassCharacter`, `.of`, `heckeLFunctionC`, `heckeData`; comparison cards) | yes, on main: Layers 0, 3, 4, §§5.1–5.4, Layer 8 | yes: Layer 8 has the Check comparing `heckeData` of the odd character mod `4∞` with `dirichletData` of `χ₄`; the 9 `TauCeti.*` names of the line are at the pin | `heckeData` is LFunctions §5.4's own card, not a pinned declaration; cited as such |
| 11.1 | GlobalNumberFields (completed), namespace `TauCeti.GlobalNumberFields` | 8 of 8 names at the pin | yes | `Modulus.spanNat (n : ℕ) [NeZero n] : Modulus K`, with `K` explicit |

- **Source locators checked against the text:** none; the changed lines carry no source locator. From the seeded sample, 11.1 (its `*Needs:*` line and Check) and the layer dependencies of 9.2–9.9 fall in the changed passages; both rows above.
- **Library declarations opened at the pin:** `TauCeti.GlobalNumberFields.Modulus.spanNat` (`TauCeti/NumberTheory/NumberField/Global/RayClass/Modulus.lean`); its use for the conductor in `TauCeti/NumberTheory/DirichletCharacter/Primitive/RayClass.lean`; `ratFiniteModulus` occurs nowhere in the pinned Tau Ceti and no longer in the README.
- **Cross-roadmap citations resolved at this head:** 6 (table above). No citation `ZerosOfLFunctions §9.1` for the Dirichlet equivalence is left in the folder; the supplier's own cross-references and its `Suggested.lean` docstring read 9.5 as well.
- **Record:** no heading, layer or Lean declaration removed, renumbered or retitled since `61d121e`; `Suggested.lean` is untouched. Outside `TauCetiRoadmap/` the pull request differs from main in nothing.
- **Automatic checks:** all passed. Dependency check output: `depcheck: 35 roadmaps, 152 edges, 0 problem(s)`.
- **Elaboration:** `lake env lean` on `Suggested.lean`: 13 `sorry` warnings, nothing else.
- **Overlap check:** read ZerosOfLFunctions (Layer 9 at this head and on main), GeneralizedRiemannHypothesisFromWindowBounds and RieszSumsOverPrimesAndExceptionalZeros at what the changed passages cite; nothing shared beyond what the previous reviews record (the Dirichlet equivalence: owner ZerosOfLFunctions §9.5, cited here as a corollary source). No open pull request changes this roadmap or drops an id it cites.
- **Source independence:** changed passages only: 8 changed lines (citation numbers and one library name) compared with 0 sources, nothing to share; largest share [FormalProof], a code repository cited by file and declaration name, as in the previous review; arrangement not compared, no layer being added, removed or reordered.
- **Research link:** 9.2–9.5 and the Riesz remainders of 8.4a are the statements in which the formal proof of the Riemann hypothesis for Dirichlet L-functions (Alpöge, announced 20 November 2026) is stated; 9.7–9.9 are the classical conditional consequences (Littlewood 1928; Titchmarsh 1986, Ch. XIV; Lagarias–Odlyzko 1977; Carneiro–Chandee–Milinovich 2015). Rests on the README's Summary and References.

## Not verifiable

- The end of the pull request's description: the copy given to this review is cut off after the paragraph on AdelicHeightsAndSuccessiveMinima; the part read does not cite the renumbered section and agrees with this head.
- The other sources of the sample (Robinson 1944, Ihara 2006, Ihara–Murty–Shimura 2009, Lagarias–Odlyzko 1977, Littlewood 1928, the books): outside the changed passages; as in the previous reviews.

## Source issues

- none

## For the human reviewers

- Decision applied (a section stated in full in a general roadmap may leave the family): unchanged since the previous review; the routes and Checks of 3.2a and 8.8 and one definition of 8.4a (b) are in AnalyticNumberTheoryPartIII §8.2a and ZerosOfLFunctions §§8.6a, 8.7a; statements stay.
- Not tested: the source cited most is [FormalProof], a code repository; its wording was compared at the cited declarations only, in the previous reviews.

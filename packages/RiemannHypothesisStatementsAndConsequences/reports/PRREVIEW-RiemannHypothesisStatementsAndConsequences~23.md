# Review of RiemannHypothesisStatementsAndConsequences (pull request #3027 at 61d121e)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/RiemannHypothesisStatementsAndConsequences/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `f0da4ff`: the `*Needs:*` line of 11.1 now names LFunctions before each of its layers and cites the germ comparison as the Tau Ceti declaration it is, and `Suggested.lean` imports the module that holds the logarithmic integral at the new pin. Both changes are correct (the declaration and the module were opened at the pin, the file elaborates), so there is no finding and the folder is accepted. One small correction (a library name the new pin no longer has) and one format note (carried over) remain, neither blocking; one decision of the human reviewers was applied, and nothing new is left for them.

## C01 — `ratFiniteModulus` is not a declaration of the pinned Tau Ceti

The `*Needs:*` line of 11.1 (line 1618) lists `ratFiniteModulus` among the declarations "in the namespace `TauCeti.GlobalNumberFields`", and the supplier contracts (line 1885) name `TauCeti.GlobalNumberFields.ratFiniteModulus`; the Checks of 11.1 and 11.2 (lines 1629 and 1649) and line 1658 use the name too. A reader who searches the library at the pin of this head finds nothing under it. At this pin the modulus `(n)` of `ℚ` with empty infinite part is `Modulus.spanNat ℚ n` (`TauCeti/NumberTheory/NumberField/Global/RayClass/Modulus.lean`, in the namespace `TauCeti.GlobalNumberFields`), and the pinned file on primitive Dirichlet characters as ray-class characters (`TauCeti/NumberTheory/DirichletCharacter/Primitive/RayClass.lean`) states its conductor results with it. The other names of the list (`ratModulus`, `ratDirichletEquiv`, `ratDirichletEquiv_absNorm`, `ratDirichletEquiv_induced`, `ratModulus_dvd_ratModulus_iff`, `RayClassCharacter.conductor_finitePart_eq_span`, `RayClassCharacter.conductor_infinitePart_eq_empty_iff_even`) are there.

The smallest change: write `Modulus.spanNat ℚ` for `ratFiniteModulus` in these five places (`Modulus.spanNat ℚ 5` in the two Checks). No statement changes: the object is the same modulus `(n)` without the real place.

## N01 — `Deduction.ch_balance` is cited without its file

In the method line of 8.8a (line 463) `Deduction.ch_balance` is still the only [FormalProof] declaration cited without a path. It is in `Development/AutomorphicArithmetic/DedekindLFunctions/LandauTheorems/ChBalance.lean`.

## Previous findings

- The previous review (at `f0da4ff`) had no finding (no R-numbered remark). Its other remarks:
- C01 (description silent on the linear bound of 8.4a (b)) — repaired: the description now reads "the bound `C·y²` for the remainder of the Riesz sum (RiemannHypothesisStatementsAndConsequences 8.4a (b) and GeneralizedRiemannHypothesisFromWindowBounds 0.4)".
- N01 (`Deduction.ch_balance` without its file) — not repaired: line 463 is unchanged (N01 above).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 11.1, the comparison the changed `*Needs:*` line serves: equal punctured germs, values may differ at poles | `ψ = 1` at `s = 1`: Mathlib's `completedRiemannZeta` against the normal form | `completedRiemannZeta 1 = (γ − log 4π)/2 = (0.57722 − 2.53102)/2 = −0.97690`; normal form `0`. Germs equal, values differ | holds; consistent with `EqOffZero` failing only at conductor one |
| `TauCeti.eventuallyEq_of_meromorphic_of_eqOn_halfPlane`, as now cited | the declaration at the pin (`TauCeti/Analysis/Meromorphic/Continuation.lean`, namespace `TauCeti`) | Hypotheses: `Meromorphic f`, `Meromorphic g`, `EqOn f g {s | σ < s.re}`; conclusion `f =ᶠ[𝓝[≠] z] g` for every `z`; no claim at `z` itself | states what 11.1 uses |
| 11.1 Check: conductors of the images of `χ₋₄` and of the even quadratic character mod 5 | `χ₋₄(−1)`, `(−1/5)` | `χ₋₄(−1) = −1`: odd, real place in the conductor, `(4)·∞`. `(−1/5) = 1` since `5 ≡ 1 mod 4`: even, conductor `(5)` with empty infinite part | holds (the name of `(5)` is C01) |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `f0da4ff`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.1 | AnalyticNumberTheoryPartI §0.30 | yes, "Rational Dirichlet-to-ray-class dictionary" | yes: value `χ(n)` on `(n)`, `n > 0`; real place in the conductor exactly when `χ(−1) = −1` | text of §0.30 unchanged by this pull request |
| 11.1 | LFunctions Layer 0 (`EqOffZero`, `ofSeries`) | yes | yes: invariance under `EqOffZero` in Layer 0; `ofSeries` in its Tau Ceti contracts | LFunctions is as on main |
| 11.1 | LFunctions Layer 3 | yes, "Dedekind zeta" | yes: value agreement off poles and germ agreement through the Tau Ceti declaration now named | the name was attributed to the layer before; now to Tau Ceti, correctly |
| 11.1 | LFunctions Layer 4 (`dirichletData`) | yes | yes | the four Tau Ceti lemmas named exist at the pin |
| 11.1 | LFunctions Layer 5 (`PrimitiveRayClassCharacter`, `.of`, `heckeLFunctionC`, `heckeData`) | yes | yes | `PrimitiveRayClassCharacter.of_induced` exists at the pin |
| 11.1 | LFunctions Layer 8 (comparison cards) | yes, §8.1 | yes: `heckeData` of the ray-class character of a nontrivial primitive `χ` and `dirichletData χ` agree off the zeroth coefficient | — |
| 11.1 | GlobalNumberFields (completed), namespace `TauCeti.GlobalNumberFields` | 7 of 8 names at the pin | yes for the 7 | `ratFiniteModulus` is not at the pin (C01) |

- **Source locators checked against the text:** none; the changed lines carry no source locator. From the seeded sample only 11.1 falls in the changed passages, through its `*Needs:*` line.
- **Library declarations opened at the pin:** `TauCeti.eventuallyEq_of_meromorphic_of_eqOn_halfPlane` (`TauCeti/Analysis/Meromorphic/Continuation.lean`); `ofSeries_eq_normalized` (`TauCeti/NumberTheory/LFunctions/Data/Series.lean`), `ofSeries_riemannZetaData` (`…/Data/RiemannZeta.lean`); `TauCeti.Real.logIntegral` in `TauCeti/Analysis/SpecialFunctions/LogIntegral/Basic.lean` (the former single file is a directory at this pin); `ratModulus`, `Modulus.spanNat` (`…/RayClass/Rat.lean`, `…/RayClass/Modulus.lean`); Mathlib `changeLevel_primitiveCharacter`, `conductor_dvd_level`, `completedRiemannZeta_one`.
- **Cross-roadmap citations resolved at this head:** 7 (table above). LFunctions is identical to main; nothing outside `TauCetiRoadmap/` differs from main, and every changed folder is one the pull request owns.
- **Record:** no heading, layer or Lean declaration removed, renumbered or retitled since `f0da4ff`; against main the folder's `Suggested.lean` is unchanged (the import line is main's).
- **Automatic checks:** all passed. Dependency check output: `depcheck: 37 roadmaps, 169 edges, 0 problem(s)`.
- **Elaboration:** `lake env lean` on `Suggested.lean`: 13 `sorry` warnings, nothing else.
- **Overlap check:** read ZerosOfLFunctions, GeneralizedRiemannHypothesisFromWindowBounds and LFunctions at the sections the changed passage cites; nothing shared beyond what the previous reviews record (the explicit formula and the Euler–Kronecker constant: owner ZerosOfLFunctions §8.6a, cited here). No open pull request changes this roadmap or drops an id it cites.
- **Source independence:** changed passages only: 1 passage (the `*Needs:*` line of 11.1, a list of citations) compared with 0 sources, nothing to share; largest share [FormalProof], a code repository cited by file and declaration name, as in the previous review; arrangement not compared, no layer being added, removed or reordered.
- **Research link:** 9.2–9.5 and the Riesz remainders of 8.4a are the statements in which the formal proof of the Riemann hypothesis for Dirichlet L-functions (Alpöge, announced 20 November 2026) is stated; 9.7–9.9 are the classical conditional consequences (Littlewood 1928; Titchmarsh 1986, Ch. XIV; Lagarias–Odlyzko 1977; Carneiro–Chandee–Milinovich 2015). Rests on the README's Summary and References.

## Not verifiable

- The end of the pull request's description: the copy given to this review is cut off after the paragraph on AdelicHeightsAndSuccessiveMinima, so its sentence on this roadmap's new supplier (AnalyticNumberTheoryPartIII §8.2a) was not read again; the part read agrees with this head.
- The other sources of the sample (Robinson 1944, Ihara 2006, Ihara–Murty–Shimura 2009, Lagarias–Odlyzko 1977, Littlewood 1928, the books): outside the changed passages; as in the previous reviews.

## Source issues

- none

## For the human reviewers

- Decision applied (a section stated in full in a general roadmap may leave the family): unchanged since the previous review; the routes and Checks of 3.2a and 8.8 and one definition of 8.4a (b) are in AnalyticNumberTheoryPartIII §8.2a and ZerosOfLFunctions §§8.6a, 8.7a; statements stay.
- Not tested: the source cited most is [FormalProof], a code repository; its wording was compared at the cited declarations only, in the previous reviews.

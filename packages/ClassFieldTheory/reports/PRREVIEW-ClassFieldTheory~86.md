# Review of ClassFieldTheory (pull request #6714 at abaf36a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 263 changed lines since `4600424`. The two new sections, §7.2 (the norm character of a quadratic étale algebra over a local field) and §11.3 (the quadratic character of a quadratic extension of number fields), were read in full with the scope, supplier-contract, Dependencies and Downstream consumers lines added for them: every Tau Ceti and Mathlib declaration their routes rest on was opened at the pin, Milne's six locators were read in the text, the cross-roadmap citations were resolved and every Check was recomputed. No finding. Accepted with four small corrections and five format notes (two of them on untouched text), none blocking: two routes do not name the Tau Ceti declarations that already give the step, one comparison sentence of §11.3 calls the relative discriminant the conductor where item 4 of the same section shows an infinite part, and one sentence of the description does not hold at this head. Nothing is left for the human reviewers.

## C01 — §7.2 does not name Tau Ceti's sign-indicator character, which already is the norm character as a homomorphism

An implementer of §7.2 would build the ±1 character of the norm group and prove it multiplicative, although the pinned library has both. `Subgroup.signIndicator` and `Subgroup.signIndicatorHom` (`TauCeti/GroupTheory/Index/Indicator.lean`) give the function that is `+1` on a subgroup and `−1` off it, as a homomorphism to `ℤˣ` when the index divides two; `index_normGroup_of_isMulCommutative` (`TauCeti/NumberTheory/ClassFieldTheory/Local/Reciprocity.lean`) gives the index of the norm group of an abelian extension, in either characteristic. For a field `L`, η is therefore `(normGroup K L).signIndicatorHom`. For `char K ≠ 2` there is also `ker_hilbertSymbolHom` (`TauCeti/NumberTheory/HilbertSymbol/NormSubgroup.lean`).

The definition (lines 1074–1077) would say so, and the names would go in the *Needs:* line (line 1134) and in the §7.2 row of the Tau Ceti table.

## C02 — §11.3, item 1: the step at a real place cites the kernel of the Artin map of `ℝ`, where Tau Ceti has the statement for the local symbol in `Gal(E/F)`

Lines 1621–1622 say that at a real place with `E_v ≅ ℂ` the symbol `infiniteLocalArtinAt` is nontrivial exactly when `η_v = −1`, "by `infiniteArtinAt_eq_one_iff_of_isReal`". That theorem (`TauCeti/NumberTheory/ClassFieldTheory/Brauer/Archimedean/ArtinMap.lean`) describes `infiniteArtinAt w`, the Artin map of the completion alone; the passage to `infiniteLocalArtinAt F E v` is a step the route leaves unstated. The exact statement exists: `infiniteLocalArtinAt_eq_one_iff_mem_normGroup` (`TauCeti/NumberTheory/ClassFieldTheory/Global/LocalArtin/InfinitePlace.lean`), for abelian `L/K` and a place `w` above `v`, identifies the kernel of `infiniteLocalArtinAt K L v` with `normGroup v.Completion w.Completion`, at every infinite place. It is the twin of `localArtinAt_eq_one_iff_mem_normGroup`, which the route already uses at the finite places.

Citing it at line 1622, in the *Needs:* line and in the Layer 11 row of the Tau Ceti table would close the step, and would cover the split case that the sentence now settles in prose.

## C03 — §11.3's closing paragraph gives the conductor of the character as the relative discriminant, without its infinite part

Lines 1670–1672 say that AnalyticNumberTheoryPartI §2.7 reads the character as "the primitive quadratic ray class character whose conductor is the relative discriminant". In this README a conductor is a modulus with an infinite part: item 4 of the same section gives `η_{ℚ(i)/ℚ}` the conductor with finite part `(4)` that contains the real place. A reader who sets the two sentences side by side finds them at odds for every extension in which a real place becomes complex.

"whose conductor has finite part the relative discriminant" would agree with item 4.

## C04 — The description says this branch changes AnalyticNumberTheoryPartI §2.7, and the head does not

The description says: "the one change here that `main` lacks is in AnalyticNumberTheoryPartI §2.7", whose statement "says that `D_(E/F)` is the finite part of the conductor of `η`". At this head that README is identical to `main`'s (at `10e0092`), and its §2.7 still reads "the primitive quadratic ray character of conductor `D_(E/F)`"; the phrase "finite part of the conductor" occurs nowhere in it. The same holds for the other four READMEs, this one included: `main` already has every line of the 263. The sentence matters here because §2.7 is the text that §11.3 cites (C03).

The description would say that the five READMEs at this head are `main`'s text, or the branch would carry the correction to §2.7 that it describes.

## N01 — Name Tau Ceti's quadratic character of a Galois group

§7.2 (line 1085) and §11.3 (lines 1600, 1611, 1634) compose with "the unique isomorphism" `Gal ≅ {±1}`. Tau Ceti has it as `Algebra.IsQuadraticExtension.quadraticCharacter` (`TauCeti/FieldTheory/Galois/Basic.lean`); naming it would tell an implementer that it exists.

## N02 — Downstream consumers names no consumer of §11.3

The added sentence (line 2267) names FunctionFieldArithmetic §4.11 for §7.2. AnalyticNumberTheoryPartI §§2.7 and 2.17a and IdelicReciprocityCountsAndCyclotomicClassGroups §7.2 cite §11.3 and appear only in §11.3's closing paragraph.

## N03 — The Dependency order table's Layer 11 row omits GlobalNumberFields

The Layer 11 Dependencies block now names GlobalNumberFields Layers 2, 7, 8, 9 and 10 for §11.3 (line 1727); the Layer 11 row of the table (line 2471) still reads "Layers 1–4, 6, 7 (`localArtinAt`), 10; NumberFieldArithmetic".

## N04 — Untouched text: `README.md`, Layer 13's Dependencies block

It names GlobalNumberFields Layers 7, 8 and 11 and omits Layer 2, which §13.2's *Needs:* line cites.

## N05 — Untouched text: `README.md`, §§11.2 and 13.3, Tau Ceti's relative norm of classes

The norm of §13.3 lifts the relative norm of ideal classes of `TauCeti/RingTheory/ClassGroup/RelNorm.lean`, which neither section names.

## Previous review

The previous review read this same head and had no finding. Its remarks, all still as they were:

- C01 (sign indicator, §7.2 lines 1074–1077): not repaired; written again as C01.
- C02 (real place, §11.3 lines 1621–1622): not repaired; written again as C02.
- N01 ("the unique isomorphism", line 1085): not repaired; N01.
- N02 (Downstream consumers, line 2267): not repaired; N02.
- N03 (Layer 11 row, line 2471): not repaired; N03.
- N04, N05 (untouched text): not repaired; N04, N05.

## Verified sound

| Statement | Instance | Values computed on each side | Result |
|---|---|---|---|
| §7.2 definition: kernel `N`, nontrivial iff field | `ℚ₃ × ℚ₃`; `ℚ₃(√3)` | split: `N(x,y) = xy` onto, η ≡ 1. Ramified: `N(√3) = −3`, unit norms are squares mod 3, so η(−1) = −1, η(3) = η(−1)η(−3) = −1 | agrees |
| §7.2 archimedean | `ℂ/ℝ`, `a = −2`; `ℂ × ℂ` | `|z|² > 0`: η(−2) = −1 = sign; `hilbertSymbol (−1) (−2)`: `−2 = x² + y²` unsolvable, −1. Over ℂ only the split algebra, η ≡ 1 | agrees |
| §7.2 reciprocity | `localArtinMap_quadratic_eq_nontrivial_iff_not_norm` at the pin | symbol `= τ` iff `a ∉ normGroup K L`, for `finrank = 2`, `τ ≠ 1`, any `ι`; no characteristic hypothesis | as cited |
| §7.2 conductor | `ℚ₂(i)` | `U(2) = 1 + 4ℤ₂ ⊆ N`; `−1 ∈ U(1)`, not a norm: `c = 2`; `conductorExponent_le_iff`: `c ≤ n ↔ U(n) ≤ N` | agrees |
| §7.2 unramified, and its failure when ramified | `a = 3` in `ℚ₃(i)`, `ℚ₃(√3)` | unramified: `f = 2 ∣ v(a)` criterion, `(−1)^1 = −1 = η(3)`; ramified: `v_L(3) = 2` gives `+1`, η(3) = −1 | agrees |
| §7.2 Hilbert symbol | `ℚ₃`, `d = −1`, `a = −1, 3` | `−1 = 1² + 1²` mod 3 lifts: symbol 1 = η(−1); `3 = x² + y²` has no solution in `ℚ₃`: −1 = η(3) | agrees |
| §7.2 cohomological form | `localArtinMap_quadratic_eq_hilbertSymbol` at the pin | symbol `= τ` iff `localSymbol (kummerCupPairing ζ hζ) tr (a) (d) = 1` in `ZMod 2`; arguments in the order `(a, d)` | as cited |
| §7.2 characteristic 2 | `𝔽₂((t))` | `X² − d = (X − √d)²` nonreduced or purely inseparable: never étale | agrees |
| §7.2 `GL_n` | `n = 2`, `ℝ`, `g = diag(−1, 1)` | `η(det g) = η(−1) = −1`; `n = 1` returns η | agrees |
| §7.2 Check 1 | `ℚ₃(i)` | η(3) = −1 (odd valuation), η(−1) = 1 (unit), `−1 ∉ ℚ₃ˣ²` | agrees |
| §7.2 Check 2 | `ℚ₂(i)` | `2 = 1² + 1²`; unit norms `≡ 1 mod 4`; index `[ℚ₂ˣ : 2^ℤ(1+4ℤ₂)] = 2`; η(−1) = −1 | agrees |
| §7.2 Check 3 | `𝔽₂((t))`, `y² + y = t⁻¹` | `N(y) = y(y+1) = t⁻¹`, so η(t) = 1; pole order 1 gives `c = 2`; `U(1)/U(2)` generated by `1 + t`: η(1+t) = −1 | agrees |
| §11.3 item 1, trivial on `Fˣ` | `ℚ(i)`, `x = −1`; `ℚ(√5)`, `x = 2` | `(−1)_∞(−1)_2 = 1`; `η₂(2) = −1` (inert), `η₅(2) = (2/5) = −1`, `η_∞ = 1`: product 1 | agrees |
| §11.3 item 2 | `ℚ(i)/ℚ` | `ker_globalArtinMap`, `surjective_globalArtinMap`: index `|Gal| = 2` | agrees |
| §11.3 item 3 | `ℚ(i)`, `ℓ = 5, 3` | `5 = (2+i)(2−i)`: 1; 3 inert: −1; `globalArtinMap_quadratic_prime`: `= τ` iff residue degree 2 | agrees |
| §11.3 item 4 | `D = −4`, `D = 5` | χ₋₄(3) = −1, χ₋₄(−1) = −1 = sign D, conductor `(4)·∞`; χ₅(2) = −1, conductor `(5)`, no real place | agrees (Milne V Example 3.11) |
| §11.3 item 5 and Check 3 | `ℚ(ζ₁₂)/ℚ(√3)` | `disc = 144 = 12²`: relative discriminant trivial; at `−1`: `(−1)(−1) = 1` over two real places | agrees; same character as §13.3 |
| C01 | `ℚ₂(i)/ℚ₂` | `signIndicatorHom` of the norm group sends `−1 ↦ −1`, `2 ↦ 1`: η of Check 2 | library gives η |
| C02 | `ℚ(i)/ℚ`, `v = ∞`, `x = −1` | `infiniteLocalArtinAt_eq_one_iff_mem_normGroup`: symbol ≠ 1 since `−1 ∉ N(ℂˣ)` | exact statement exists |
| C03 | `ℚ(i)/ℚ` | relative discriminant `(4)`; conductor by item 4 `(4)·∞` | sentence drops `∞` |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §11.3 | NumberFieldArithmetic §2.5 | yes (main, Completed) | yes: the ideal-theoretic Artin map `artinHomAway` | *Needs:* |
| §11.3 | GlobalNumberFields Layer 2 | yes (main, Completed) | yes: moduli, `narrowModulus` | *Needs:* |
| §11.3 | GlobalNumberFields Layer 7 | yes | yes: `rayClassQuotient` | *Needs:* |
| §11.3 | GlobalNumberFields Layer 8 | yes | yes: finite extension of adeles and ideles | *Needs:* |
| §11.3 | GlobalNumberFields Layer 9 | yes | yes: `HeckeCharacter`, ray class characters | *Needs:* |
| §11.3 | GlobalNumberFields Layer 10 | yes | yes: `ratModulus` | *Needs:* |
| §7.2 | QuadraticFormInvariants §6C | yes (main) | yes: the Hilbert symbol | comparison, not a need |
| §7.2 | ClassicalArithmeticCompletion §§1.14–1.15 | yes (main) | yes: the norm-residue symbol, local and over ℝ, ℂ | comparison |
| §7.2, §11.3, Downstream consumers | FunctionFieldArithmetic §4.11 | yes (this head and main) | yes: builds its character from §7.2 | consumer |
| §11.3 | ImaginaryQuadraticClassNumber §2.1 | yes (main) | yes: χ_D | comparison |
| §11.3 | EllipticCurveModularity, Quadratic base change factorization | yes (main) | yes: the Galois character over ℚ | comparison |
| §11.3 | ExplicitNumberFields §0.4 | yes (main) | yes: η_K of a CM field | comparison |
| §11.3 | IdelicReciprocityCountsAndCyclotomicClassGroups §7.2 | yes (this head and main) | yes: η by its kernel on ideles, citing §11.3 | comparison |
| §11.3 | AnalyticNumberTheoryPartI §2.7 | yes (this head and main) | yes, with the wording of C03 | comparison |

- Source locators checked against the text: 6, all in Milne, *Class Field Theory*: III Theorem 3.1 p. 107 (milne-cft line 4822, `r = −2` case stated); III Theorem 4.4(d) p. 113 (line 5119); III Remark 4.5 p. 114 (line 5140); V Proposition 5.2 p. 178 (line 8075); V Theorem 5.3 pp. 178–179 (line 8123); V Example 3.11 p. 159 (line 7121). Printed pages read from the running heads.
- Library declarations opened at the pins: 38 Tau Ceti and 4 Mathlib by name and file, the statements read for the 14 that the routes turn on (the two quadratic tests of `Local/Quadratic.lean`, `conductorExponent_le_iff`, `characterConductorExp`, `mem_normGroup_iff_dvd_normalizedValuation`, `normalizedValuation_algebraMap`, `hilbertSymbol_eq_one_iff_exists_unit_norm_eq`, `apply_globalArtinMap_eq_finsum`, the two local-kernel theorems, `infiniteArtinAt_eq_one_iff_of_isReal`, `globalArtinMap_quadratic_prime`, `globalArtinMap_ideal`, `signIndicatorHom`).
- Cross-roadmap citations resolved: 14 (table above).
- Record check: 15 layers at the merge base, none removed or retitled; two headings added, none removed; no Lean declaration changed.
- Pull request text: read against the head; C04. The folder's two reviewed files are identical to `main` at `10e0092`; no file changes outside the five named folders.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 39 roadmaps, 143 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of the unchanged `Suggested.lean`: ten `declaration uses sorry` warnings and nothing else; binders not re-checked, no declaration having changed.
- Seeded sample: §§7.2 and 11.3 are the sampled targets in changed text (six locators above); §13.3 was read for its agreement with item 5; the other sampled sections are untouched and unaffected.

Overlap check: read LocalGaloisGroups, FilteredLocalGaloisGroups, GlobalNumberFields and FunctionFieldArithmetic; nothing shared. FunctionFieldArithmetic §4.11 owns the function-field character and builds it from §7.2; QuadraticFormInvariants §6C keeps the norm-equation symbol, of which §7.2 is the fixed-first-argument case; ExplicitNumberFields §0.4 and IdelicReciprocityCountsAndCyclotomicClassGroups §7.2 state CM special cases. The other open pull request that changes this folder (the marking of the core roadmaps) merges cleanly with this head.

Source independence: changed passages only; 12 passages compared with 1 source (§7.2's definition and its reciprocity, conductor and Hilbert-symbol bullets; §11.3's introduction, items 1, 2 and 4 and closing paragraph; both sets of Checks; the scope addition), none shared beyond formulas; largest share milne-cft, about 28 of 75 locators; contents not compared, no layer added, removed or reordered.

Research link: §11.3 is the quadratic idele class character behind `ζ_E = ζ_F·L(s, η)` (AnalyticNumberTheoryPartI §2.7); its item 5 is §13.3's `χ_(E/F)`, used by Andreatta, Goren, Howard and Madapusi Pera (2018) for Faltings heights of CM abelian varieties; §7.2 feeds FunctionFieldArithmetic §4.11. Rests on the README and agmp.

## Not verifiable

- The description's account of the checks its author ran (a section script, the reader's graph) was not reproduced.

## Source issues

- none

## For the human reviewers

- none

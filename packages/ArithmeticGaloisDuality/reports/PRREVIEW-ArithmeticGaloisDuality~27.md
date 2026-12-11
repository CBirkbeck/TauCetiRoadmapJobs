# Review of ArithmeticGaloisDuality (pull request #4811 at c8fbd94)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged (0 lines) since `eda7449`, whose review had no findings, and this round read the pull request's title and description against the head. The description states the folder's change correctly: the new §R02.4.8 (a central division algebra of degree `n` over a number field has a cyclic maximal subfield of degree `n` and is the cyclic algebra `(E/F, σ, a)`), built on §R02.4.7, with RepresentationTheory/SemisimpleAlgebras §§6.1–6.2 as a new supplier and FaltingsFinitenessAndIsogenyTheoremsPartII §3.4 as its consumer. No findings; two small corrections and three format notes carried from the previous review, all on text this pull request leaves as it was or on form, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: `Suggested.lean`, line 150, uses the deprecated alias `continuous_subtype_val`

The file elaborates at the pins, but with one warning besides the `sorry` warnings: the continuity proof inside the real-place restriction statement uses `continuous_subtype_val`, which the pinned Mathlib keeps only as a deprecated alias of `continuous_subtypeVal` (`Mathlib/Topology/Constructions.lean`). The file stops building when the alias is removed. Writing `continuous_subtypeVal` changes no statement. This pull request makes that replacement in the `Suggested.lean` of AlgebraicTopologyPartII and StableHomotopyKTheory and does not touch this file; the same one-word repair would fit here, or in a separate pull request.

## C02 — Untouched text: two Tau Ceti names in Layers R02.3–R02.4 and the Tau Ceti contracts are not declared at the pin

`TauCeti.ClassFieldTheory.muNRepH2Equiv` (README lines 1781, 2738, 2769, 7757) and `TauCeti.semilocalEquiv` (lines 1910, 1931) are declared nowhere in the pinned Tau Ceti, so an implementer who searches for them finds nothing. The pin has `TauCeti.ClassFieldTheory.h2MuEquivZMod` (`ClassFieldTheory/Brauer/RootsOfUnity.lean`), `unitsRepH2Equiv` (`ClassFieldTheory/Brauer/Basic.lean`) and `adicCompletionSemilocalEquiv` (`RingTheory/DedekindDomain/AdicValuation/Semilocal.lean`). Name the declarations the routes use, or describe the maps in words. For a separate pull request.

## N01 — The added Dependencies bullet of Layer R02.4 (lines 4508–4509) reads as if SemisimpleAlgebras named the Brauer–cohomology comparison

In "§§6.1–6.2, and Tau Ceti's Brauer–cohomology comparison and crossed-product declarations named in its *Needs:* line, for §R02.4.8", "its" reads as SemisimpleAlgebras', which names neither `TauCeti.brauerCohomologyEquiv` nor the crossed-product declarations. "named in the *Needs:* line of §R02.4.8" would be unambiguous.

## N02 — Three steps of the §R02.4.8 route are in the pinned libraries but named only in words

"The two cocycles are cohomologous" is `TauCeti.TwoCocycle.cohomologyClass_eq_iff`; "by Wedderburn's theorem" is Mathlib `IsSimpleRing.exists_algEquiv_matrix_divisionRing_finite`; `uⁿ = a` in the cyclic crossed product is `TauCeti.CrossedProduct.basis_pow_eq_algebraMap`. Adding them to the *Needs:* line would point an implementer to them.

## N03 — In §R02.4.8 the letter `a` stands for two things

The statement has `uⁿ = a` with `a ∈ Fˣ`, and step (2) invokes §R02.4.7 "with `a = n`", where `a` is that section's degree. "§R02.4.7 with its degree equal to `n`" would avoid the clash.

## Previous findings

- none: the review of `eda7449` accepted the folder with no findings (no R01); its two small corrections and three format notes concern text that this head leaves as it was, and are written again above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §R02.4.8, Check 1 (cited by the description as the new unit) | `(−1,−1)_ℚ`, E = ℚ(i), u = j | `ji = −k`, `(−k)j = i`, `j⁻¹ = −j`, so `j i j⁻¹ = −i = σ(i)`; `j² = −1 ∈ ℚˣ`; `dim = 4 = 2²` | true | none |
| §R02.4.8, Check 2 | powers of 2 mod 9 | 2, 4, 8, 7, 5, 1: order 6 in `(ℤ/9)ˣ`, order 3 modulo ±1 (`2³ = 8 ≡ −1`); `3·(1/3) = 3·(−1/3) = 0` in ℚ/ℤ | true | none |
| Description: "built on its §R02.4.7 (cyclic extensions with full local degrees …)" | README lines 4352–4361, 4429, 4444 | §R02.4.7 states cyclic `L/F` of degree `a`, local degree `a` on S, R complex, `R = ∅` for odd `a`; §R02.4.8 uses it with `a = n` | description true | none |
| Description: "ArithmeticGaloisDuality §R02.4.8 on RepresentationTheory/SemisimpleAlgebras §§6.1–6.2" | supplier README at this head and on main | `### 6.1` (line 591), `### 6.2` (line 618); folder on main | description true | none |
| Description: FaltingsFinitenessAndIsogenyTheoremsPartII "on ArithmeticGaloisDuality §R02.4.8, in place of ClassFieldTheory Layer 10" | consumer README at this head | §R02.4.8 cited at lines 548, 550, 558, 608, 1197; ClassFieldTheory named once, line 1197, as inside the proof of §R02.4.8 and not consumed | description true | none |
| Description: table "New sections", row "ArithmeticGaloisDuality — §R02.4.8"; "New sections in 27 supplier roadmaps" | table rows counted; folder diff against main | 27 rows; folder: 70 insertions, 0 deletions, one heading added (`### R02.4.8`), no Lean declaration changed | description true | none |
| Description: "No existing statement of a supplier is moved or renumbered"; other added lines are Dependencies, contract and consumer lines | folder diff against main | 0 deleted lines; besides the unit: one Dependencies bullet, one Downstream consumers bullet, one Tau Ceti contract bullet, one roadmap contract bullet | description true for this folder | none |
| `Suggested.lean` line 150 | elaboration at the pins | exit 0; `sorry` warnings and one deprecation warning | builds | C01 |

Every other statement stands as in the previous review, of `eda7449`: the folder has not changed since.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R02.4.8 | ArithmeticGaloisDuality §R02.4.7 | yes, README line 4352 | yes: cyclic L/F of degree a, local degree a on finite S, R complex, R = ∅ for odd a | used with a = n |
| R02.4.8 | ClassFieldTheory Layer 5 | yes, this head (line 659) | yes: local invariant and its restriction law (`invMap_brRes` at the pin) | real places treated in the route itself |
| R02.4.8 | ClassFieldTheory Layer 10 | yes, this head (line 1264) | yes: global invariants, `brLocalization_injective` at the pin | |
| R02.4.8 | RepresentationTheory/SemisimpleAlgebras §6.1 | yes, main and this head | yes: division representative, unique up to isomorphism | |
| R02.4.8 | RepresentationTheory/SemisimpleAlgebras §6.2 | yes, main and this head | yes: separable splitting subfield of degree deg D; split ⇔ kernel of base change | |
| FaltingsFinitenessAndIsogenyTheoremsPartII §3.4 (consumer) | ArithmeticGaloisDuality §R02.4.8 | yes | yes: number-field centre, every index | |

- Change since `eda7449`: 0 lines in the folder; the pins are unchanged. Of the neighbours §R02.4.8 touches, only one README changed since, and the sections cited (ClassFieldTheory Layers 5 and 10, SemisimpleAlgebras §§6.1–6.2) and the consumer's citations were resolved again at this head.
- Library declarations opened at the pin: 10 in Tau Ceti (the nine names of the §R02.4.8 *Needs:* line, with `TwoCocycle.cyclic` in `Algebra/CrossedProduct/Cyclic.lean`, and `brLocalization_injective`, `invMap_brRes`), 1 in Mathlib (`continuous_subtypeVal`, `Topology/Constructions.lean`); all declared.
- Pull request text: title and full description read against the head. Five passages name this roadmap (the table of new sections, the paragraph on FaltingsFinitenessAndIsogenyTheoremsPartII, the list of new dependencies, the citation of §R02.3.2 by MappingClassGroupsAndCanonicalRepresentations §5.10, the shared-folder order); none is contradicted by the head, and the folder's change (one new section, one new supplier, one consumer, no removal) is stated. §R02.3.2 exists and states the compactness and degree splitting of the degree-zero idele classes of a global function field.
- Record: no layer or item removed, retitled or renumbered against the merge base; §R02.4.8 follows §R02.4.7 at the end of Layer R02.4. No other open pull request changes this folder, drops an id it cites, or adds §R02.4.8.
- Dependency check: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: exit 0, `sorry` warnings and the deprecation warning of C01.
- Seeded sample: none of the 15 targets lies in a changed passage (there is none); none was rechecked.

Overlap check: read SelmerIwasawaCohomology, ArithmeticGaloisRepresentations, InverseGaloisAndArithmeticFundamentalGroups; nothing shared

Source independence: changed passages only; the folder has no changed passage since `eda7449`, so 0 passages were compared this round (the previous review compared 6 passages of §R02.4.8 with MilneCFT VIII §2, none shared). Largest share of the README's locators: Milne, *Arithmetic Duality Theorems*; contents not compared, as the change adds, removes or reorders no layer.

Research link: Poitou–Tate duality and Tate's Euler characteristic feed the Greenberg–Wiles formula and Taylor–Wiles primes (Layers R02.5–R02.6); §R02.4.8 is the Albert–Brauer–Hasse–Noether cyclicity theorem, used for the Masser–Wüstholz isogeny estimates in FaltingsFinitenessAndIsogenyTheoremsPartII §3.4. Rests on the README and MilneCFT VIII §2.

## Not verifiable

- none

Automatic checks set aside as false positives: the report that the roadmap's Lean file does not build. It elaborates with exit status 0; the one warning besides `sorry` is a deprecated alias that still resolves at the pin, in a file this pull request does not change (C01).

## Source issues

- none

## For the human reviewers

- none

# Review of PolynomialGaloisGroupsPartIII (pull request #7045 at 8ddf6af)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 1929 changed lines since `7b4b437`. It is accepted with no findings: the new section 3.4, Layers 5 to 7 and their twelve Lean targets hold on degenerate instances and negative controls, agree with Milne, Conrad and Stevenhagen–Lenstra at their locators and with every cited Tau Ceti declaration and cross-roadmap section, and the 7.2 proportions reproduce for the primes below 20000. There are three small corrections and one format note, none blocking: one correction is in the changed text, and two concern untouched text that is out of date at the pin. The human reviewers have two questions to decide: the licence of lean-POLY, which shares many declaration names with `Suggested.lean`, and whether 3.4 should stay.

## C01 — The first paragraph of Layer 5's Dependencies lists only the targets of 5.1 and 5.2, although 5.3–5.5 have four more

The sentence "The targets are the inversion formula of 5.1 and the generation statement of 5.2" (README line 980) comes from the old layer, which held only 5.1–5.2. In the merged Layer 5 it reads as the full list. A reader would therefore miss the sorried targets of 5.3–5.5: `adjoin_pow_eq_algebraMap_eq_top`, `kummerField_le_kummerField_iff`, `exists_eq_kummerField_iff` and `exists_algEquiv_kummerField_mulEquiv` (`Suggested.lean` lines 569, 583, 594, 606). Either of two edits would fix it: add "; those of 5.3, 5.4 and 5.5 are the generation statement, the correspondence and the pairing isomorphism", or begin the sentence "For 5.1–5.2, the targets are …".

## C02 — Untouched text: the pinned Tau Ceti proves 3.1–3.3 and 4.1–4.3, but no item names the declarations, and `Suggested.lean` restates them with `sorry`

A reader of the record sees these items as open, and an implementer finds seven `sorry` theorems (`Suggested.lean` lines 136, 146, 158, 168, 407, 419, 428) that the library already proves. The elaborated statements at the pin match these seven, and the pinned separation theorem is more general, since it drops the separability hypothesis. The pinned declarations are:
- 3.1 and 3.2: `TauCeti.isSolvable_iff_forall_mem_solvableByRad` and `TauCeti.isSolvable_gal_iff_forall_rootSet_mem_solvableByRad` (`TauCeti/FieldTheory/AbelRuffini.lean` lines 234 and 254);
- 3.3: `separable_specialize_quinticF20Spec` (`TauCeti/FieldTheory/GaloisGroups/Resolvent/Quintic/Separable.lean` line 271) and `forall_rootSet_mem_solvableByRad_iff_exists_isRoot_specialize_quinticF20Spec` (`Radicals.lean` in the same directory, line 48);
- 4.1: `dedekindZetaCoeff_fixedField_eq_of_almostConjugate` (`TauCeti/NumberTheory/NumberField/ArithmeticEquivalence/Basic.lean` line 102);
- 4.2: `nonempty_fixedField_algEquiv_iff_exists_map_conj_eq` (`TauCeti/FieldTheory/Galois/ConjugateFields.lean` line 247);
- 4.3: `exists_dedekindZetaCoeff_eq_not_isomorphic` (`S16.lean` in the same directory as 4.1, line 43).

In a separate pull request, an `*In Tau Ceti:*` line under each item would name these declarations, keeping every statement, and the seven restatements would leave `Suggested.lean`.

## C03 — Untouched text: 1.3, the Tau Ceti supplier contract and the module docstring describe a transitive-group family that is empty above degree five, which the pin no longer has

The pin has degree six:
- `TauCeti/GroupTheory/Perm/TransitiveGroupLabel/Basic.lean` has `numTransitiveGroups_six : numTransitiveGroups 6 = 16` (line 101) and `numTransitiveGroups_eq_zero_of_six_lt` (line 106);
- the three column theorems already assume `n ≤ 5` (`Primitive.lean` line 134, `Solvable.lean` line 161, `Parity.lean` line 44).

Three passages still describe the older state:
- 1.3 (README lines 260 and 271–272) says these statements are not expressible at the pin;
- the contract (lines 1573–1580) gives the values "`0, 1, 1, 2, 5, 5` … then `0`", names `numTransitiveGroups_eq_zero_of_five_lt`, and calls the column theorems "quantified over every degree" at lines 114, 142 and 37;
- the docstring of `Suggested.lean` (lines 25–35).

A separate pull request would bring these passages up to date. The `6T6` comparison of 1.3, the row of index 5, then becomes statable.

## N01 — Besides its twelve targets, `Suggested.lean` has seventeen proved API statements

Among them are `lagrangeResolvent_apply`, which unfolds the definition, the three `IsSplittingField` extension lemmas and `sum_natCard_carrier_filter`. The acceptance file is for headline theorems. The README already describes these lemmas as API of 3.4, 5.1, 6.1, 6.3 and 7.2, so they could stay there only; they are true, and they came over unchanged with the carried sections.

## Previous findings

- none: the previous report (of `19de72e`) raised no finding.

## Verified sound

| Statement | Instances | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.4 `cardano`, `exists_cardano`, `exists_cardano_of_roots` | `X³+6X−20`; `X³−3X+1`; `X³−X−1` | `u, v = 1 ± √3`: `uv = −2`, `u³+v³ = 20`; roots `2`, `−1 ± 3i`; discriminants `81`, `−23` | holds; swapping `ω, ω²` in one root is off by `±(α₀+2α₁)` | none |
| 3.4 `vieta_of_X_pow_four_add`, `ferrari_prod_X_sub_C_sq`, `ferrari_prod`, `ferrari_sum`, `ferrari_factorization` | `X⁴−10X²+1`, roots `±√2 ± √3` | Ferrari cubic `X(X−8)(X−12)`; the squares `(α₁+αⱼ)²` are `0, 8, 12`; product `−c = 0`; sum `2α₁` | holds | none |
| 5.1 resolvents, `sum_inv_pow_mul_lagrangeResolvent` | `ℚ(i)(β)`, `β⁴ = 2`, `σβ = iβ`, `n = 4` | `(−i,β) = 4β`, `(i,β³) = 4β³`, `(i,β) = 0`, `(1,3) = 12`, `(4β)⁴ = 512`; `¼∑(η,β) = β`; `∑η⁻¹(η,β) = 4σβ` | holds | none |
| 5.2 `adjoin_lagrangeResolvent_eq_top` | same field | `η = −i`: `ℚ(i)(4β) = E`; `η = −1`, not primitive: `(−1,β²) = 4β²` gives only `ℚ(i)(√2)` | holds; primitivity needed | none |
| 5.3 `adjoin_pow_eq_algebraMap_eq_top` | `ℚ(√2,√3)`; `ℚ(ζ₅)` | generated by `√2, √3`, squares in `ℚ`; `ℚ(ζ₅)` has exponent 4 but `i ∉ ℚ` | holds; root-of-unity hypothesis needed | none |
| 5.4 `kummerField_le_kummerField_iff`, `exists_eq_kummerField_iff` | `n = 2` over `ℚ` | `⟨2⟩ℚ^{×2} = ⟨2,9⟩ℚ^{×2}`, one field `ℚ(√2)`; `⟨2⟩ ≤ ⟨2,3⟩` matches `ℚ(√2) ≤ ℚ(√2,√3)` | holds both ways | none |
| 5.5 `exists_algEquiv_kummerField_mulEquiv` | `B = ⟨2,3⟩ℚ^{×2}`; `X³−2` | `#Hom(B/ℚ^{×2}, μ₂) = 4 = #Gal(ℚ(√2,√3)/ℚ)`; the `S₃` field is not abelian | holds | none |
| 6.1 `IsSplittingField.exists_ringHom_extend`, `exists_ringEquiv_extend`, `of_map_eq_mul` | `ℚ(2^{1/4}) → ℚ(i2^{1/4})`, `X⁴−2` | both splitting fields `ℚ(2^{1/4}, i)`, degree 8 | holds | none |
| 6.2 `finrank_dvd_factorial_natDegree` | `X³−2`; `X⁴−2`; `X^p−t` over `𝔽_p(t)`; constant or `0` | `6 ∣ 6`; `8 ∣ 24`; `p ∣ p!`, inseparable; `1 ∣ 0!` | holds without separability | none |
| 6.3 `permAlgEquivHom_injective`, `fixedField_range_permAlgEquivHom`, `isGalois_symmetricSubfield` | `n = 0, 1, 2`, characteristic 2 | `X² − s₁X + s₂` has derivative `s₁ ≠ 0`; degree `2 = 2!`, Galois; `n ≤ 1`: degree 1 | holds | none |
| 6.4 `irreducible_genericPolynomial`, `hasFullSymmetricGaloisGroup_genericPolynomial`, `notMem_solvableByRad_…` | `n = 0` to `5` | `n = 0`: `1`, excluded by `1 ≤ n`; `n = 2`, characteristic 2: `S₂`; `n = 3`: discriminant not a square, also characteristic 3; `S₄` solvable | holds; `5 ≤ n` needed | none |
| 7.1 `tendsto_card_filter_div_of_hasNaturalDensity` | `p ≡ 1 mod 4`; `P = True` | ratio → `1/2`; with `P = True` density 1 but `(N+1)/π(N) → ∞`, excluded by `hP` | holds | none |
| 7.2 `tendsto_card_primes_factorDegrees`, `sum_natCard_carrier_filter` | 2262 primes below 20000; `f = 1`; `S₃` | `.497/.502`, `.163/.502/.334`, `.330/.669`, `.243/.756` against `½½`, `⅙½⅓`, `⅓⅔`, `¼¾`; `f = 1`: 1 at `λ = 0`; `3 = 3` | holds | none |
| Layer 5 Dependencies | README 980–983 | targets named 2; sorried targets in 5.1–5.5: 6 | out of date | C01 |

- Elaboration of `TauCetiRoadmap/PolynomialGaloisGroupsPartIII/Suggested.lean`: exit 0. The only warnings are 20 `declaration uses sorry` (8 old, 12 new). The file has no `set_option` and no definition with a `sorry` body.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `decide`, `trivial`) on the 12 new targets: none closes. `#check @` on 25 new declarations (the 12 targets, the 2 derived statements and 11 of the proved ones): no binder lost, and the generality is the README's.
- Dependency check: `depcheck: 39 roadmaps, 128 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- Source locators checked against the text: 12, all as stated. Ten are milne-fields (Prop. 2.7, 5.27; Thm 5.30, 5.34, 5.38, 5.40; Rem. 5.32; Cor. 5.39; footnote 6; remark on p. 80; lines 1218–3610). The others are conrad-splitting-fields Thm 3.1 (line 120) and stevenhagen-lenstra-chebotarev §3, Theorem of Frobenius, printed p. 11 (lines 447–449).
- Library declarations opened at the pin: every Tau Ceti, Mathlib and Archive name the changed text uses was found. Among them are `TauCeti.kummerField` (`Kummer/Degree.lean` 175), `Polynomial.factorDegrees` (`FactorDegrees.lean` 70), `hasNaturalDensity_frobeniusPrimeSet` (`FrobeniusPrimeCount.lean` 108) and `Theorems100.quartic_eq_zero_iff` (Archive, 198). None of the 12 targets is in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved on main (`b269c75`): 18 of 18 (table below).
- Pull request text against the head: 11 sentences checked, none contradicted. They cover the section table, the counts 12/17/2/4, the 20 `sorry` warnings, 857 of 863 old README lines unchanged, 11 → 23 sections, and no earlier id renumbered.
- Fidelity to the decision: each carried section was compared with SolvingPolynomialEquationsByRadicals at `7b4b437`. The only differences are ids, cited ids, two namespaced names, and its 5.1 absorbed into 6.4.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 (*Needs* 527; 532, 566, 615) | PolynomialGaloisGroups, Layers 3, 4, 6 | yes (`Completed/PolynomialGaloisGroups/README.md` 711, 777, 1172) | yes | discriminant test; `V₄` by the resolvent cubic |
| summary, 7.2 | Galois groups of polynomials, Layer 5 | yes (1054; `factorDegrees` at 1065) | yes | |
| 6.4 | Galois groups of polynomials, Layer 9 | yes (1385) | yes | |
| 7.2 (*Needs* 1257; 1298), Dependencies (1317), scope (1395) | NumberFieldArithmetic §3.10 | yes (`Completed/NumberFieldArithmetic/README.md` 1039) | yes | Dedekind for `p ∤ disc` |
| 7.2, scope (1419) | Chebotarev | yes (`Completed/Chebotarev/README.md` 612, Layer 14) | yes | natural density |
| 5.1 (813), scope (1410), contract (1775) | ClassicalArithmeticCompletion 7.71 | yes (15414) | yes | resolvent, equivariance, trace |
| scope (1438), contract (1780) | Inverse Galois IG.2.4, IG.2.6 | yes (1641, 1841) | yes | |
| scope (1417), contract (1782) | Local Galois groups | yes (`Completed/LocalGaloisGroups`) | yes | named, not used |
| 6.4 (1172–1173), scope (1449), contract (1783–1785) | Arithmetic dynamics 5.59, 5.42 | yes (7686, 7417) | yes | `d ≥ 2`, `(d, char) ≠ (2,2)`, level 1 `S_d` |
| 6.3 (1069), scope (1430), contract (1769) | Reflection invariant theory 2.4, Layer 2 Examples | yes (324) | yes | `esymmSymmetricAlgebraInvariantsEquiv` |
| scope (1459), contract (1790) | PolynomialsOverFiniteFields 6.1 | yes (646) | yes | its line 763 now points to 7.2 here |
| scope (1462), contract (1792) | SymmetricPolynomialsAndBinaryForms, Layers 1, 3 | yes (3.3 at 375) | yes | no fixed field of rational functions there |

Downstream use: 7.2, Frobenius density of factorization patterns, 6 clauses: monic separable `f ∈ ℤ[X]` → Mathlib `Monic`, `Separable`; proportion among primes `p ≤ N` → 7.1; `f mod p` separable with pattern `λ` → Tau Ceti `Polynomial.factorDegrees`; `Gal(f/ℚ)` on the complex roots → `Gal.galActionHom`; cycle type → `Equiv.Perm.fullCycleType`; density → `hasNaturalDensity_frobeniusPrimeSet` with Number field arithmetic 3.10 (`fullCycleType_galActionHom_restrict_eq_factorDegrees`).

Downstream use: 6.4, Abel–Ruffini for the general polynomial, 4 clauses: general polynomial → `genericPolynomial` from Mathlib `Polynomial.freeMonic`; irreducible → `irreducible_genericPolynomial`; group `Sₙ` → `hasFullSymmetricGaloisGroup_genericPolynomial` through 6.3 and 6.1; no radical root for `n ≥ 5` → Mathlib `solvableByRad`, `isSolvable_gal_of_irreducible`, `Equiv.Perm.not_isSolvable`.

Overlap check: read on main SolvingPolynomialEquationsByRadicals (removed here by decision), PolynomialGaloisGroups, FiniteGroupInvariants, ClassicalArithmeticCompletion, ArithmeticDynamics and Chebotarev; shared with this roadmap: the general resolvent, owned by ClassicalArithmeticCompletion 7.71; the level-1 Galois group `S_d`, owned by ArithmeticDynamics 5.59; Chebotarev in natural density, owned by Chebotarev. Each is cited here, and nothing else is shared. #5417 and #5447 also change this README and merge cleanly, and no cited id is dropped.

Source independence: changed passages only; 12 locator passages read side by side with 3 sources, and all 642 changed README lines plus the added Lean docstrings compared mechanically with milne-fields, conrad-splitting-fields and stevenhagen-lenstra-chebotarev; the longest shared run is 7 words, with Conrad, which the mathematics forces; largest share Escofier, 14 of 52 citations in the changed passages, whose text and contents page could not be read; contents compared with milne-fields Ch. 5: independent. Layer 5 and 6.3–6.4 share Milne's order (cyclic extensions, Kummer theory, symmetric polynomials, the general polynomial), but the *Needs* lines force that order: 5.2 on 5.1, 5.3 on 5.1–5.2, 5.4 on 5.3, 5.5 on 5.4, 6.4 on 6.3 and 6.1. Milne has nothing corresponding to 3.4, 6.1 or Layer 7.

Research link: Layer 7 is Frobenius' density theorem, the polynomial form of Chebotarev's density theorem (Stevenhagen–Lenstra, Math. Intelligencer 1996, §3, read). Layer 5's Kummer correspondence is the field-theoretic form of the cohomological Kummer theory of the Local Galois groups roadmap (README scope, line 1417).

Scope: mainstream mathematics — the headline targets are in Lang, *Algebra*, GTM 211, Springer 2002; Escofier, *Galois Theory*, GTM 204, Springer 2001; Stewart, *Galois Theory*, CRC 2015; and Stevenhagen–Lenstra, Math. Intelligencer 18(2) (1996). The venues of Lang, Escofier and Stevenhagen–Lenstra were verified through Crossref; Stewart's is as the README gives it.

## Not verifiable

- Escofier §10.5–10.8 and §12.5.4: paywalled (Springer); cited by locator.
- Lang V Thm 3.1, V Ex. 8, VI §2 Ex. 4, and Thms 6.2, 8.1, 8.2: paywalled (Springer).
- Stewart §1.4, Lemma 9.5, and Thms 9.6, 18.13, 18.15, 18.16, together with the README's report of a misprint in Stewart's (1.12): paywalled (CRC Press).
- Pohst–Zassenhaus p. 130 with Example (9.43), and Prasolov p. 218: paywalled.

Automatic checks set aside as false positives: the check that nothing outside the roadmap folder changes flagged the deleted SolvingPolynomialEquationsByRadicals folder (its README, `Suggested.lean` and `metadata.toml`), whose removal the human reviewers decided. The changes to RulerAndCompassConstructions and to line 763 of PolynomialsOverFiniteFields are in folders the pull request carries as its own.

## Source issues

- none

## For the human reviewers

- **Decision.** The dissolution of SolvingPolynomialEquationsByRadicals was applied as decided. Its sections are carried with only ids and citations changed, its 5.1 is cited in 6.4, and its 5.4 is dropped.
- **Licence.** lean-POLY (github.com/bjbraams/lean-POLY, commit `ee86ee8`, README lines 1802–1825) is said there to be Apache-2.0; I did not read its licence file. It shares declaration names with `Suggested.lean`, for example `cardano`, `ferrari_prod`, `kummerField_le_kummerField_iff`, `genericPolynomial` and `tendsto_card_primes_factorDegrees`.
- **Scope.** The description asks whether 3.4 (Cardano, Ferrari) should stay. The Mathlib Archive has `Theorems100.cubic_eq_zero_iff` and `quartic_eq_zero_iff`, which require 2 and 3 to be invertible; 3.4 states factorizations instead.
- **Not tested.** The source with the largest share of the changed locators, Escofier (14 of 52), could not be read, neither its text nor its contents page.

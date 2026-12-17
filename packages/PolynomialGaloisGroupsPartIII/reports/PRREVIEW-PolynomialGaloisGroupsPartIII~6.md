# Review of PolynomialGaloisGroupsPartIII (pull request #7045 at bf967db)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 1932 changed lines since `7b4b437`. It is accepted with no findings: since the head of the previous review the folder gained only one Scope bullet (multiquadratic extensions belong to the Multiquadratic roadmap), which agrees with that roadmap's Layer 0, and the carried sections 3.4 and Layers 5 to 7 with their twelve Lean targets were recomputed on degenerate instances, re-elaborated and rechecked against Milne and Conrad at their locators and against every cited section on main. There are four small corrections and two format notes, none blocking; two corrections and one note concern untouched text. The human reviewers have the licence of lean-POLY and the place of 3.4 to decide.

## C01 — The first paragraph of Layer 5's Dependencies lists only the targets of 5.1 and 5.2, although 5.3–5.5 have four more

The sentence "The targets are the inversion formula of 5.1 and the generation statement of 5.2" (README line 980) reads, in the merged Layer 5, as the layer's full list, so a reader misses the four `sorry` targets of 5.3–5.5: `adjoin_pow_eq_algebraMap_eq_top`, `kummerField_le_kummerField_iff`, `exists_eq_kummerField_iff` and `exists_algEquiv_kummerField_mulEquiv` (`Suggested.lean` lines 569, 583, 594, 606). Beginning the sentence "For 5.1–5.2, the targets are …", or adding "; those of 5.3, 5.4 and 5.5 are the generation statement, the correspondence and the pairing isomorphism", would fix it.

## C02 — The description says that no file of the tree names the old roadmap, but the top-level list of roadmaps still links its folder

The sentence "No file of the tree names the old roadmap any more" is contradicted by line 1026 of the repository's top-level `README.md`, which still links `TauCetiRoadmap/SolvingPolynomialEquationsByRadicals/README.md`, a folder this head removes. That list is regenerated after the merge and is not edited by hand, so only the sentence needs the change: "No roadmap file names the old roadmap any more; the generated list of the top-level README still links it until it is regenerated." The description also does not mention the Scope bullet on multiquadratic extensions that this head adds; "the Scope gains a bullet naming the Multiquadratic roadmap" would cover it.

## C03 — Untouched text: the pinned Tau Ceti proves 3.1–3.3 and 4.1–4.3, but no item names the declarations, and `Suggested.lean` restates them with `sorry`

A reader of the record sees these items as open, and an implementer finds seven `sorry` theorems (`Suggested.lean` lines 136, 146, 158, 168, 407, 419, 428) for statements the library has. The pinned declarations, each opened at the pin:
- 3.1 and 3.2: `TauCeti.isSolvable_iff_forall_mem_solvableByRad` and `TauCeti.isSolvable_gal_iff_forall_rootSet_mem_solvableByRad` (`TauCeti/FieldTheory/AbelRuffini.lean`);
- 3.3: `separable_specialize_quinticF20Spec` (`TauCeti/FieldTheory/GaloisGroups/Resolvent/Quintic/Separable.lean`) and `forall_rootSet_mem_solvableByRad_iff_exists_isRoot_specialize_quinticF20Spec` (`Radicals.lean`, same directory);
- 4.1: `dedekindZetaCoeff_fixedField_eq_of_almostConjugate` (`TauCeti/NumberTheory/NumberField/ArithmeticEquivalence/Basic.lean`);
- 4.2: `nonempty_fixedField_algEquiv_iff_exists_map_conj_eq` (`TauCeti/FieldTheory/Galois/ConjugateFields.lean`);
- 4.3: `exists_dedekindZetaCoeff_eq_not_isomorphic` (`S16.lean`, same directory as 4.1).

In a separate pull request, an `*In Tau Ceti:*` line under each item would name these, keeping every statement, and the seven restatements would leave `Suggested.lean`.

## C04 — Untouched text: 1.3, the Tau Ceti supplier contract and the module docstring describe a transitive-group family that is empty above degree five, which the pin no longer has

At the pin `TauCeti/GroupTheory/Perm/TransitiveGroupLabel/Basic.lean` has `numTransitiveGroups_six : numTransitiveGroups 6 = 16` and `numTransitiveGroups_eq_zero_of_six_lt`, there is no `numTransitiveGroups_eq_zero_of_five_lt`, and the three column theorems already assume `n ≤ 5` (`Primitive.lean`, `Solvable.lean`, `Parity.lean`). Three passages describe the older state: 1.3 (README lines 258–260 and 271–272, "not expressible at the pinned Tau Ceti"), the contract (lines 1575–1582: values "`0, 1, 1, 2, 5, 5` … then `0`", the name `numTransitiveGroups_eq_zero_of_five_lt`, and "each quantified over every degree `n`"), and the docstring of `Suggested.lean` (lines 25–33). A separate pull request would bring them up to date; the `6T6` comparison of 1.3 with the row of index 5 then becomes statable.

## N01 — Besides its twelve targets, the added part of `Suggested.lean` has seventeen proved API statements

Among them `lagrangeResolvent_apply`, which unfolds the definition, the three `IsSplittingField` extension lemmas and `sum_natCard_carrier_filter`. The file is for headline theorems; the README already describes these as API of 3.4, 5.1, 6.1, 6.3 and 7.2, so they could stay there only. They are true and came over unchanged with the carried sections.

## N02 — Untouched text: some locators name lines of a text extraction or of a library file, which a reader cannot resolve

README lines 331, 402, 473–494, 647, 725, 748 and the References (1844–1880) give places such as "`milne-fields` line 3409" beside the theorem and page, and the Tau Ceti contract (lines 1579–1582) gives line numbers of `Primitive.lean`, `Solvable.lean` and `Parity.lean` that are no longer right at the pin (114, 142, 37 against 134, 161, 44). The theorem number and printed page, and the declaration's name and file, suffice. None of this is in the changed text.

## Previous findings

- none: the previous report (of `8ddf6af`) raised no finding. Of its remarks, the one on Layer 5's Dependencies is not repaired (C01 here); the two on untouched text stand as C03 and C04; its format note is N01.

## Verified sound

| Statement | Instances | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Scope bullet on multiquadratic extensions (new) | Multiquadratic, standing hypotheses and Layer 0 | degree `2ⁿ` under square-class independence, group `(ℤ/2)ⁿ`, radicands `d : ι → K`; `ℚ(√2,√3)`: degree 4 = `|⟨2,3⟩ℚ^{×2}/ℚ^{×2}|` of 5.5 | agrees; no target of Layer 5 restates it | none |
| 3.4 `cardano`, `exists_cardano` | `X³+6X−20` | `u³, v³ = 10 ± 6√3 = (1 ± √3)³`; `uv = −2 = −p/3`; root `u+v = 2`: `8+12−20 = 0` | holds | none |
| 3.4 `ferrari_prod`, `ferrari_sum`, `ferrari_factorization` | `X⁴−10X²+1`, roots `±√2±√3` | `(α₁+αⱼ)² = 8, 12, 0`; cubic `Y³−20Y²+96Y = Y(Y−8)(Y−12)`; product `−c = 0` | holds | none |
| 5.1 `sum_inv_pow_mul_lagrangeResolvent` | `ℚ(i)(β)`, `β⁴=2`, `σβ=iβ`; `n = 0`; `σ` of other order | `(−i,β) = 4β`, `(i,β) = 0`, `(1,β)=0`; `¼·4β = β`; `n=0`: no `r<0`; sum over `η` of `η^{k−r}` is `n·[k=r]` for any `σ` | holds | none |
| 5.2 `adjoin_lagrangeResolvent_eq_top` | same field; `σ = 1` | `ℚ(i)(4β) = E`, `(4β)⁴ = 512 ∈ F`; `η=−1`: `(−1,β²)=4β²` gives `ℚ(i,√2)` only; `σ=1`: `E=F`, `F⟮y⟯=⊤` | holds; primitivity needed | none |
| 5.3 `adjoin_pow_eq_algebraMap_eq_top` | `ℚ(√2,√3)`, `n=2`; `ℚ(ζ₅)`, `n=4` | generated by `√2, √3`; in `ℚ(ζ₅)` elements with fourth power in `ℚ` generate `ℚ(√5)`, degree 2 < 4, and `i ∉ ℚ` | holds; roots of unity needed | none |
| 5.4 `kummerField_le_kummerField_iff`, `exists_eq_kummerField_iff` | `n=2` over `ℚ`; `n=1`; infinite `L` | `⟨2⟩ℚ^{×2} ≤ ⟨2,3⟩ℚ^{×2}` ↔ `ℚ(√2) ≤ ℚ(√2,√3)`; `n=1`: `B'=⊤`, both sides true; exponent `0 ∤ n` excludes non-torsion groups | holds both ways | none |
| 5.5 `exists_algEquiv_kummerField_mulEquiv` | `B = ⟨2,3⟩ℚ^{×2}`; `ℚ(∛2, ω)/ℚ` | `#Hom(B/ℚ^{×2}, μ₂) = 4 = #Gal`; over `ℚ`, `μ₃(ℚ)=1`, group `S₃` of order 6 ≠ 1 | holds | none |
| 6.2 `finrank_dvd_factorial_natDegree` | `X³−2`; `X⁴−2`; `Xᵖ−t` over `𝔽_p(t)`; `f = 0` | `6 ∣ 6`; `8 ∣ 24`; `p ∣ p!`; `1 ∣ 0! = 1` | holds without separability | none |
| 6.3 `fixedField_range_permAlgEquivHom`, `isGalois_symmetricSubfield` | `n = 0, 1, 2`, characteristic 2 | `n ≤ 1`: degree `1 = n!`; `n=2`: `X²−s₁X+s₂`, derivative `−s₁ ≠ 0`, degree `2` | holds | none |
| 6.4 `irreducible_genericPolynomial`, `hasFullSymmetricGaloisGroup_…`, Abel–Ruffini | `n = 0, 1, 2, 4, 5` | `n=0`: polynomial `1`, excluded by `1 ≤ n`; `Xⁿ+t₀` Eisenstein at `t₀`; `S₄` solvable, `A₅ ≤ S₅` not | holds; `5 ≤ n` needed | none |
| 7.1 `tendsto_card_filter_div_of_hasNaturalDensity` | `p ≡ 1 mod 4`; `P n ↔ n` odd; small `N` | limit `1/2`; odd `n`: `(N/2)/π(N) → ∞`, excluded by `hP`; `N<2`: `0/0 = 0`, limit unaffected | holds | none |
| 7.2 `tendsto_card_primes_factorDegrees` | `S₃` cubic; `f = 1` | cycle types `1³, 2·1, 3`: `1/6, 1/2, 1/3`, sum 1; `f=1`: trivial group, density 1 at `λ = 0` | holds | none |
| Layer 5 Dependencies | README 980–981 | targets named 2; `sorry` targets in 5.1–5.5: 6 | out of date | C01 |

- Elaboration of `TauCetiRoadmap/PolynomialGaloisGroupsPartIII/Suggested.lean` at this head: exit 0, no error, 20 `declaration uses sorry` warnings (8 old, 12 carried); no `set_option`, no definition with a `sorry` body. The file is byte-identical to the one the previous review probed (one-tactic probe and `#check @` comparison there: none closes, no binder lost); the twelve target signatures were read again against their README statements.
- Dependency check: `depcheck: 39 roadmaps, 127 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Source locators checked against the text: 10 — milne-fields Prop. 2.7 p. 29 (line 1218, bound `≤ n!` only, as the README says), Prop. 5.27 p. 74 (3267, Dedekind route at 3273), Thm 5.30 pp. 75–76 (3339–3375), Rem. 5.32 p. 76 (3393), Thm 5.34 p. 77 (3409), Thm 5.38 p. 79 (3522), Cor. 5.39 p. 80 (3529), Thm 5.40 pp. 80–81 (3562–3578), footnote 6 p. 81 (3610); conrad-splitting-fields Thm 3.1 p. 3 (line 120).
- Library declarations opened at the pin: the seven of C03, the transitive-group declarations of C04, and the `#check`-pinned names of the added part (all elaborate).
- Cross-roadmap citations of the changed text resolved on main (`81c55ec`): 13 of 13 (table below).
- Pull request text against the head: the section table, the counts 12/17/2/4, the 20 warnings and "no earlier id renumbered" hold; one sentence is contradicted (C02).
- Fidelity to the decision: the folder differs from the head of the previous review, which compared each carried section with its original at `7b4b437`, only by the Scope bullet and its link; the bullet is the first sentence of the same bullet of the dissolved roadmap's Scope.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | PolynomialGaloisGroups, Layers 3, 4, 6 | yes (`Completed/PolynomialGaloisGroups/README.md` 711, 777, 1172) | yes | discriminant, resolvents, labels |
| summary, 7.2 | PolynomialGaloisGroups, Layer 5 | yes (1054) | yes | Frobenius specialization |
| 6.4 | PolynomialGaloisGroups, Layer 9 | yes (1385) | yes | `Sₙ` over `ℚ` |
| 7.2 | NumberFieldArithmetic §3.10 | yes (`Completed/NumberFieldArithmetic/README.md` 1039) | yes | arbitrary monic `f` |
| 7.2, scope | Chebotarev, Layer 14 | yes (`Completed/Chebotarev/README.md` 612) | yes | natural density |
| 5.1, scope | ClassicalArithmeticCompletion 7.71 | yes (15414) | yes | resolvent, equivariance |
| scope | InverseGaloisAndArithmeticFundamentalGroups IG.2.4, IG.2.6 | yes (1641, 1841) | yes | named, not used |
| scope | LocalGaloisGroups | yes (`Completed/LocalGaloisGroups`) | yes | named, not used |
| 6.4, scope | ArithmeticDynamics 5.59, 5.42 | yes (7686, 7417) | yes | not used by a route |
| 6.3, scope | ReflectionInvariantTheory 2.4 | yes (324) | yes | |
| scope | PolynomialsOverFiniteFields 6.1 | yes (646) | yes | its Scope (763) points to 7.2 here |
| scope | SymmetricPolynomialsAndBinaryForms, Layers 1, 3 | yes (92, 312, 375) | yes | not used |
| scope (new bullet) | Multiquadratic | yes (`Completed/Multiquadratic/README.md` 84–95) | yes | Layer 0: degree `2ⁿ`, group `(ℤ/2)ⁿ` |

Downstream use: 7.2, Frobenius density of factorization patterns, 6 clauses: monic separable `f ∈ ℤ[X]` → Mathlib `Monic`, `Separable`; proportion among primes `p ≤ N` → 7.1; `f mod p` separable with pattern `λ` → Tau Ceti `Polynomial.factorDegrees`; `Gal(f/ℚ)` on the roots → Mathlib `Polynomial.Gal`; cycle type → `Equiv.Perm.fullCycleType`; density → Tau Ceti `NumberField.Chebotarev.hasNaturalDensity_frobeniusPrimeSet` with NumberFieldArithmetic §3.10.

Downstream use: 6.4, Abel–Ruffini for the general polynomial, 4 clauses: general polynomial → `genericPolynomial`; irreducible → `irreducible_genericPolynomial`; group `Sₙ` → `hasFullSymmetricGaloisGroup_genericPolynomial` through 6.3 and 6.1; no radical root for `n ≥ 5` → Mathlib `solvableByRad`.

Overlap check: read on main PolynomialGaloisGroups, FiniteGroupInvariants, Multiquadratic, ClassicalArithmeticCompletion and ArithmeticDynamics, and SolvingPolynomialEquationsByRadicals (removed at this head by decision; at the open head of RulerAndCompassConstructions' pull request it is the same dissolution); shared objects: the general resolvent, owner ClassicalArithmeticCompletion 7.71; the level-1 group `S_d`, owner ArithmeticDynamics 5.59; multiquadratic fields, owner Multiquadratic; each is cited here and nothing else is shared. Two other open pull requests change this README (a pin bump and a marking of core roadmaps); both merge cleanly with this head, and no cited id is dropped.

Source independence: changed passages only; 10 locator passages read side by side with 2 sources (milne-fields, conrad-splitting-fields), none shared beyond what the mathematics forces; the new bullet has no source; largest share of the changed locators Escofier, whose text and contents could not be read; no layer added, removed or reordered since the previous review, so the arrangement was not compared again (Layer 5 and 6.3–6.4 share Milne's Chapter 5 order, which the *Needs* lines force).

Research link: Layer 7 is Frobenius' density theorem, the polynomial form of Chebotarev's theorem (Stevenhagen–Lenstra 1996, as the README's References give it); Layer 5's Kummer correspondence is the field-theoretic form of the cohomological Kummer theory of the Local Galois groups roadmap (README Scope). Rests on the README.

Scope: mainstream mathematics — the headline targets are in Lang, *Algebra*, GTM 211, Springer 2002; Escofier, *Galois Theory*, GTM 204, Springer 2001; Stewart, *Galois Theory*, CRC 2015; and Stevenhagen–Lenstra, Math. Intelligencer 18(2) (1996). The venues of Lang, Escofier and Stevenhagen–Lenstra were verified through Crossref; Stewart's is as the README gives it.

## Not verifiable

- Stevenhagen–Lenstra, §3, Theorem of Frobenius, p. 11 (7.2): the linked preprint is on a page whose address carries only initials, which the sources service does not accept as an author's page; not read this round.
- Escofier §10.5–10.8 and §12.5.4: paywalled (Springer); cited by locator.
- Lang V Thm 3.1, V Ex. 8, VI §2 Ex. 4, and Thms 6.2, 8.1, 8.2: paywalled (Springer).
- Stewart §1.4, Lemma 9.5, and Thms 9.6, 18.13, 18.15, 18.16: paywalled (CRC Press).
- Pohst–Zassenhaus p. 130 and Prasolov p. 218: paywalled.

Automatic checks set aside as false positives: the check that nothing outside the roadmap folder changes flagged the three deleted files of SolvingPolynomialEquationsByRadicals (its README, `Suggested.lean` and `metadata.toml`); the human reviewers decided that removal.

## Source issues

- none

## For the human reviewers

- **Decision.** The dissolution of SolvingPolynomialEquationsByRadicals was applied as decided: its sections are carried with only ids and citations changed, its 5.1 is cited in 6.4, its 5.4 is dropped, and the folder is removed.
- **Licence.** lean-POLY (github.com/bjbraams/lean-POLY, commit `ee86ee8`, README *Prior formalization*) is called Apache-2.0 there; its licence file was not read. `Suggested.lean` shares declaration names with it, for example `cardano`, `ferrari_prod`, `kummerField_le_kummerField_iff`, `genericPolynomial`.
- **Scope.** The description asks whether 3.4 (Cardano, Ferrari) should stay. The Mathlib Archive has `Theorems100.cubic_eq_zero_iff` and `quartic_eq_zero_iff` under invertibility of 2 and 3; 3.4 states factorizations instead.
- **Not tested.** Escofier, the source with the largest share of the changed locators, could not be read, neither its text nor its contents page.

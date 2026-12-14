# Review of BernoulliBoundsForClassGroupEigenspaces (pull request #3027 at 7a67de5)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/BernoulliBoundsForClassGroupEigenspaces/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 17 lines changed since `f0da4ff`. Accepted: no finding. The change makes 14.1, the opening overview, the supplier contract and the module docstring carry the hypotheses that KatoEulerSystems §7.9 makes for forms with complex multiplication, and the new sentences agree with §7.9 as it stands at this head and on main. Two small corrections (the first Check and the Example of 14.1 do not say that the form has no complex multiplication; the description still does not name this roadmap) and one format note, none blocking; one question for the author is carried, and three items are left for the human reviewers.

## C01 — The first Check and the Example of 14.1 conclude the vanishing for forms that may have complex multiplication

With the new hypothesis, 14.1 gives `H¹_f(K, V_λ(f)(r)) = 0` unconditionally only for `f` without complex multiplication. The first Check (line 1138) and the Example of Layer 14 (line 1146) still conclude it for every "`f` of odd weight `k = 2e + 1` with quadratic nebentypus `η_K`, `K` imaginary quadratic", and that class contains forms with complex multiplication: for `e = 1` and `K = ℚ(√−7)`, the space `S₃(Γ₀(7), η_K)` is spanned by `η(z)³η(7z)³ = q − 3q² + 5q⁴ − 7q⁷ + …`, which has complex multiplication by `K` (its coefficients at the inert primes 3 and 5 vanish) and is admissible over `K` by the definition of KatoEulerSystems §7.9. For such a form 14.1 as now written needs the hypotheses of §7.9. A reader of the Check alone would take the instance to follow from 14.1 with no further input.

The new sentence of 14.1 says the instance used downstream is without complex multiplication, and UniformWildKernelBounds 4.3 (iii) confirms it (`W` is irreducible on every open subgroup of `G_K`). The smallest repair is to say so in both places: "`f` without complex multiplication, of odd weight `k = 2e + 1` …".

## C02 — The description does not mention this roadmap's changes

The description's prose never names this roadmap. A reader cannot tell that 9.8 (a) now cites StableHomotopyKTheory §4.24a in place of its own route, that the supplier subsections for AlgebraicTopology and GeneralizedCohomology are removed, that ArithmeticGaloisDuality §D7.6a, ArithmeticKTheory §9.1, IntegralIwasawaTheory §12.3a and KatoEulerSystems §4.1a become suppliers, or, since this head, that headline (4) and 14.1 are stated for forms with complex multiplication only under the hypotheses of KatoEulerSystems §7.9. Two sentences under part 2 would cover it, for example: "In BernoulliBoundsForClassGroupEigenspaces, 9.8 (a) now cites StableHomotopyKTheory §4.24a, so AlgebraicTopology and GeneralizedCohomology are no longer suppliers; 6.17, 9.1, 9.2, 10.1 and 13.1 cite ArithmeticGaloisDuality §D7.6a, ArithmeticKTheory §9.1, IntegralIwasawaTheory §12.3a and KatoEulerSystems §4.1a. Its 14.1 assumes, for forms with complex multiplication, the hypotheses of KatoEulerSystems §7.9." Carried from the previous review and extended by this head's change.

## N01 — Some citations of 9.3 and 9.4 lack locators or point slightly off

Koecher (1960), in the Origin line of 9.3 (line 315) and the References (line 1279), has no theorem or section number. As an earlier review read de la Torre Durán (2026), the orbit count cited in 9.3 is its Theorem 3.9, and its Theorem 4.5, cited in 9.4 (line 399), bounds `K_m(𝒪_F)_tors`, the homology bound being (26) in its §4.2. Carried; not re-read this round.

## Questions for the author

- Carried and unanswered; the statement of 12.1 is unchanged. When `p` divides `[E : F]`, which "`χ⁻¹`-part" of `H²(𝒪_{E′,S}, ℤ_p(n))` is meant? For `F = ℚ`, `p = 5`, `E = ℚ(ζ₁₁)^+`, `n = 2`, `χ = 1`, `S = {5, 11, ∞}` an earlier review computed `v₅ = 1` from the formula, `v₅ = 2` for the part cut out by the idempotent of the prime-to-5 subgroup, and `v₅ = 1` for the invariants or coinvariants of all of `Gal(E′/ℚ)`. If the second reading is intended, would the Origin line say so? Invariants for a non-cyclic Sylow subgroup could not be settled.

## Previous findings

- The previous review raised no finding. Its remarks stand at this head as follows:
- Its C01 (description) — not repaired: the prose of the description does not name this roadmap. Now C02.
- Its N01 — not repaired: "adapted from Koecher (1960) and Braun, Coulangeon, Nebe and Schönnenbeck (2015)" (line 315), no locator for Koecher. Now N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 14.1 with the new hypothesis, against KatoEulerSystems §7.9 | `f` without complex multiplication; `f` with it | §7.9 (line 2907 of its README): "For CM forms assume" the vanishing of §4.4 and the bound and comparison of §7.2; none for other forms | agrees, clause by clause; same text on main |
| 14.1, first Check and Example | `e = 1`, `K = ℚ(√−7)`, `f = η(z)³η(7z)³` | weight 3, nebentypus `η_K`, `a₃ = a₅ = 0`: complex multiplication by `K`; `1 ≤ 1 ≤ 2`, `1 ≠ 3/2`; admissible by definition | the Check's class contains a form needing the new hypotheses: C01 |
| 14.1, "the case of the instance used downstream" | UniformWildKernelBounds 4.3 (iii) | line 3248: `f` has no complex multiplication since `W` is irreducible on every open subgroup of `G_K` | true |
| 14.1, Route | finite `Sel(K, T)`, divisible image | a divisible subgroup of a finite group is 0; image of `H¹_f(K, V)` is `(ℚ_p/ℤ_p)^d ⊗ O`, so `d = 0` | sound under §7.9 (1) with its hypotheses |
| Headline (4) in the overview and the module docstring | against 14.1 | both now read "for `f` with complex multiplication under the hypotheses stated in 14.1" | agree with 14.1 |
| Supplier contract for KatoEulerSystems §7.9 | against §7.9 | "for a form with complex multiplication under the hypotheses stated there" | agrees |

The rows of the untouched statements stand as in the previous review, of `f0da4ff`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 14.1 | KatoEulerSystems §7.9 | yes (line 2886) | yes | finiteness of `Sel(K, T)` for admissible pairs at non-central twists, with the hypotheses for complex multiplication that 14.1 now repeats |
| 14.1 | KatoEulerSystems §4.4 (through §7.9) | yes (line 1710) | yes | "In the CM case assume `H²(T)[1/p]` vanishes at the generic point of each cyclotomic character component": the degree-two vanishing |
| 14.1 | KatoEulerSystems §7.2 (through §7.9) | yes (line 2618) | yes | the elliptic-unit inequality and its comparison with `Z(f)` in the case of complex multiplication |
| 14.1 | SelmerIwasawaCohomology §4.9 | yes (line 2324) | yes | the Bloch–Kato local condition; citation unchanged |

- Source locators checked against the text: 0 this round; Kato 2004, Theorem 14.2, the one source of the changed passage, is not in the sources cache (below). The seeded sample falls in the change only at 14.1.
- Cross-roadmap citations resolved at this head: 4 (the table above), and UniformWildKernelBounds 4.3 (iii) and its supplier contract for §14.1 (line 4670), which uses 14.1 for a form without complex multiplication only.
- `lake env lean` on `Suggested.lean` gives only the `sorry` warning at line 79; the change touches the module docstring alone, and the elaborated type of the one declaration is as in the previous review.
- Dependency check: `depcheck: 29 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check passed.
- Changes outside the folders the pull request names as its own: none new since the previous review.
- The two ids this pull request and other open pull requests both add (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7) are not cited by this roadmap; the second to merge renumbers its addition and its citations.

Overlap check: read UniformWildKernelBounds, HeckeIdealsAndTaylorWilesRelations, SelmerLengthBoundsAndLocalLifting and KatoEulerSystems; the change adds no object. Shared objects and owners are unchanged: Sha kernels with lattice coefficients and their duality, HeckeIdealsAndTaylorWilesRelations §10.1 and ArithmeticGaloisDuality §D7.6a; Gabber's lemma, ArithmeticKTheory §9.1; the exponent of the kernel of the Hurewicz map, StableHomotopyKTheory §4.24a; the finiteness of Selmer groups over abelian fields, KatoEulerSystems §7.9.

Source independence: changed passages only; 4 passages compared with 0 sources (the changed sentences restate a hypothesis of KatoEulerSystems §7.9 and cite no source text; Kato 2004 could not be read); largest share [FormalProof], a Lean repository, not compared this round; the arrangement was not compared, no layer being added, removed or reordered.

Research link: Layer 9 continues Soulé's perfect-form method for torsion in the K-theory of rings of integers (Soulé 1999; Bayer-Fluckiger, Emery and Houriet 2014); Layer 10 carries Kolyvagin's and Rubin's Euler system of Gauss sums (1990, 1991) to twists; Layer 14 rests on Kato's finiteness theorem (2004). Basis: README, References, and the two sources read.

## Not verifiable

- Kato 2004, Theorem 14.2 and its treatment of forms with complex multiplication (14.1): not in the sources cache; the changed sentences were checked against KatoEulerSystems §7.9 only.
- That the main theorems of [FormalProof] do not depend on `UpperTheory.V.K.TorsBound` or on `KHurewicz` (9.4, 9.8): not traced, as in the previous review.
- Kolster 2009, Brown–Ghate 2003 Theorem 3.3.1, Soulé 2003, Emery 2014, Koecher 1960, de la Torre Durán 2026: not in the sources cache, as in the previous review.
- Arlettaz 1991, Theorem 1.5 (9.8 (a)): recorded as uncertified, cited by its locator.

## Source issues

- none

## For the human reviewers

- Scope: de la Torre Durán 2026 (arXiv:2611.06300) is an unrefereed preprint; the README cites it in 9.3, 9.4 and the References, and at line 368 calls it "the published result nearest to (e)".
- Licence: Kolster 2009 (lecture notes cited in the Origin lines of 6.18, 10.1 and 12.1, and in the Labels paragraph): no legal copy was found, and the venue given in the References was not confirmed.
- Not tested: [FormalProof] has the largest share of the locators; the wording and arrangement were not compared with it beyond the seven declarations opened in the previous review.

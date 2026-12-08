# Review of SolvingPolynomialEquationsByRadicals (pull request #4777 at 732fa51)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or proof route was found false, and the suppliers all resolve on main with no upward or cyclic edge. Every identity and numerical Check was recomputed (table in the report), and none of the 19 admitted statements closes with one tactic. There are three small corrections and four format notes, none blocking, and one question for the author. None of the five cited books could be read legally, so no source locator was checked against its text; that, the scope of a roadmap whose sources are textbooks, and the reuse of two earlier formalisations are left to the human reviewers.

## C01 — The route to Abel–Ruffini waits on Odoni's theorem, although 5.1 and 5.2 already give the Galois group for every `n` and every field

An implementer of 5.3 is sent to ArithmeticDynamics 5.59 for the group `Sₙ` of the general polynomial (the *Needs* line of 5.3, line 561, and the route, lines 607–610). That section is Odoni's theorem for all iterates; its own *Needs* are Juul's critical-orbit theorem and the inertia theory of its 5.7–5.8, 5.17a, 5.18 and 5.54, and `TauCetiRoadmap/ArithmeticDynamics/Suggested.lean` does not state it (its module docstring lists 5.59 among the results it does not state). The README's own Check "Every `n` and `F`" (lines 623–628) derives the same group from 5.1, 5.2 and `Polynomial.hasFullSymmetricGaloisGroup_iff_natCard_gal_eq_factorial_natDegree`, with no exception at `n ≤ 1` or `(n, char F) = (2, 2)`.

The citation is correct and nothing stated is false. The smallest change would be to name that derivation in the route and the *Needs* line of 5.3 as an alternative ("or 5.1 and 5.2 with the criterion by the order `n!`"), so that the headline theorem is not held behind Layer 5 of another roadmap; the three cases under "The Galois group" could then be one argument.

## C02 — *Scope* hands symmetric polynomials to a roadmap it does not name

The last bullet of *Not owned here* (lines 1005–1006) says that symmetric polynomials beyond algebraic independence "belong to a roadmap on symmetric polynomials and binary forms". A reader cannot find an owner from that phrase. A roadmap `SymmetricPolynomialsAndBinaryForms` is now an open pull request (#4778); its Layer 1 has the generation of the symmetric polynomials by the complete homogeneous polynomials and by power sums, and its Layer 3 the alternating polynomials. It shares no object with this roadmap: it states neither the fixed field of `Sₙ` on rational functions nor the general polynomial. Name that roadmap by its name, or say that the subject is outside this roadmap.

## C03 — The description says the symmetric-polynomials roadmap is not filed

The description has: "The README also describes by content a roadmap on symmetric polynomials and binary forms, which is not filed." It is filed as pull request #4778. The text that would be right: "The README names, in *Scope*, the roadmap SymmetricPolynomialsAndBinaryForms (open), and uses nothing from it." The first 20,000 characters of the description, which is what was read, otherwise agree with the head: 41 theorems and 6 definitions, 19 admitted, 20 proved, 2 derived, five Tau Ceti imports, the suppliers as listed.

## N01 — A `haveI` stands inside the statement of the density theorem

In `tendsto_card_primes_factorDegrees` (`Suggested.lean`, line 952) the filter predicate is `∃ hp : p.Prime, haveI := Fact.mk hp; …`. `Polynomial.factorDegrees` takes `[Fact p.Prime]`, so an instance is needed; binding it directly, `∃ _ : Fact p.Prime, …`, would say the same without a `haveI` in the type (not elaborated here).

## N02 — `Suggested.lean` carries twenty proved statements

The file is meant to state what the finished roadmap is tested against. Twenty of its theorems are proved API, among them `constructibleField_le` (the term `sInf_le hK`), `mem_constructibleField_of_sq_mem` (one term) and `MvPolynomial.permAlgEquivHom_algebraMap` (`simp [permAlgEquivHom]`), which ask an implementer for nothing. The module docstring already marks them as API and not targets; the three one-line facts would sit as well in the README as prose API of the definitions.

## N03 — Three sentences of process narrative

In 5.4, "the work is to bring that proof into Tau Ceti" (line 652); in *Prior formalization*, "by the author of this roadmap, at commit `ee86ee8`" (lines 1215–1216) and "5.4 is a port of that proof" (line 1248). A reader a year on needs only the citation and the route.

## N04 — "The separable statement of Tau Ceti" has no separability hypothesis

In the second Check of 1.2 (line 164). `TauCeti.natCard_gal_dvd_factorial_natDegree` holds for every polynomial; for `(X² − s)(X² − t)` over `𝔽₂(s, t)` it applies and says `1 ∣ 24`, which is not the degree `4`. "Tau Ceti's statement bounds the group, of order `1` here, not the degree" would be exact.

## Questions for the author

- 5.4 cites Stewart, Lemma 15.9 and Theorem 15.10, and Lang, Chapter VI, §2, Example 6, for the family "`p ∣ a`, `p ∣ b`, `p² ∤ b`, `b < a`". Do these state the family, or the prime-degree criterion with single quintics? If the latter, the item should say that the sources give the criterion and an instance and that the family with these hypotheses is the Mathlib Archive's `AbelRuffini.irreducible_Phi` and `AbelRuffini.gal_Phi` (which do have exactly these hypotheses at the pin). Neither book could be read.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 extension of isomorphisms | `ℚ(√2)`, `σ: √2 ↦ −√2`, `f = X² − √2`; `f` constant | `σ(f) = X² + √2`; fields `ℚ(β)`, `ℚ(iβ)`, `β⁴ = 2`, both degree 4 over `ℚ`, neither contains `i`; constant: `τ = σ` | true; proved in Lean | none |
| 1.2 degree divides `n!` | `X³ − 2`; `(X²−s)(X²−t)` over `𝔽₂(s,t)`; `X^p − t`; `f = 0` | 6 ∣ 6; 4 ∣ 24; `p ∣ p!`; `f = 0`: `L = K`, 1 ∣ 0! | true; route's two cases give `n·(n−1)!` and `k!(n−k)! ∣ n!` | N04 |
| 2.1 resolvents | `β⁴ = 2` over `ℚ(i)`, `σβ = iβ`; `n = 0` | `(−i,β) = 4β`; `(i,β³) = 4β³`; `(i,β) = β∑(−1)ᵏ = 0`; `(1,y) = 12`; `(i,1) = 0`; shift: `ησ((η,y)) = (η,y) − y + ηⁿσⁿy`; `n = 0`: resolvent 0, `r < 0` empty | true | none |
| 2.1 inversion | exchange of sums | `∑_η η^{k−r} = n` if `k = r`, else 0, for `k, r < n`; no hypothesis on `σ` needed | true | none |
| 2.2 generation by a resolvent | `E = F`; `ℚ(i)(β)`; `X³ − 3X + 1` over `ℚ(ω)` | `E = F`: order 1, `(1,y) = y`; `r = 4β`, `r⁴ = 512`; `(ω,α)(ω²,α) = −3p = 9 ≠ 0`; conjugates `ζ⁻ᵏr` distinct, so degree ≥ `n` | true | none |
| 3.1 generation by `n`-th roots | `ℚ(√2,√3)`, `n = 2`; `ℚ(ζ₅)/ℚ`, `n = 4` | `V₄`; in `ℚ(ζ₅)` the 4th roots of unity are `±1`, so `x⁴ ∈ ℚ` forces `x² ∈ ℚ`, giving only `ℚ(√5)` | true; control fails as claimed | none |
| 3.2 inclusions and image | `⟨2⟩`, `⟨2,9⟩` without `ℚ^{×2}`; `⟨2,8⟩ℚ^{×2}`; route with `Δ = ⟨B₂, b⟩` | both give `ℚ(√2)`; `[L:F] = [Δ:F^{×n}] = [B₂:F^{×n}]`, so `Δ = B₂` | true; hypothesis `F^{×n} ⊆ B` needed | none |
| 3.3 Galois group and pairing | `⟨2,3⟩ℚ^{×2}`; `ℚ(ω)`, `⟨2⟩`; `ℚ`, `n = 3` | 4 characters, `V₄`; `(τ₁τ₂)β = χ₁χ₂β`, a homomorphism; over `ℚ`: degree 6, `S₃`, `Hom` trivial | true | none |
| 4.1 Cardano | expansion; resolvent form | product `= X³ − 3uvX − (u³+v³)`; `u+v = α₀`, `ω²u+ωv = α₁`, `ωu+ω²v = α₂`; `α₁ − α₂ = α₀ + 2α₁`; discriminants 81, −23 | true; proved in Lean | none |
| 4.2 Ferrari | `X⁴ − 10X² + 1`; general | cubic `X³ − 20X² + 96X = X(X−8)(X−12)`; squares 8, 12, 0; product `e₃ = −c`; sum `2αᵢ`; constant term `(p/2+u)² − q²/(8u) = r` iff `8u³+8pu²+(2p²−8r)u−q² = 0`; shift of resolvent cubic by `b` agrees | true; proved in Lean | none |
| 5.2 fixed field of `Sₙ` | `n = 0, 1, 2`; `Aₙ` | trivial; degree 2 in every characteristic; `[F(t):F(t)^{Aₙ}] = n!/2` | true | none |
| 5.3 irreducibility, Abel–Ruffini | `n = 0, 1`; char 2; `n = 3` | `n = 0`: polynomial 1, not irreducible; image `Xⁿ + t` Eisenstein at `(t)`; `isSolvable_gal_of_irreducible` has no characteristic hypothesis at the pin; discriminant formula for `n = 3` standard | true | C01 |
| 5.4 quintics | `(4,2)`, `(6,3)`, `(10,5)`; all `a ≤ 60`; `X⁵−2X+2`; `X⁵+15X+12` | discriminants `256p⁵+3125q⁴`: −212144, −1737531, −23646875; 430 pairs, all with local minimum `< 0`; `X⁵−2X+2`: minimum 0.728 > 0, patterns include `(1,1,1,2)` and `(5)`; `X⁵+15X+12` over 427 primes: 0.515, 0.237, 0.204, 0.044 | all as stated | question |
| 6.1 ruler and compass | one step from `{0,1}`; `i` | `−1`, `2`, `(1 ± i√3)/2`; circles of radius 2 at `±1` meet at `±i√3`, the line meets the unit circle at `±i` | true | none |
| 6.2 towers and degrees | `r = 0`; `X⁴ + X + 1` | `adjoin ℚ ∅ = ℚ`; discriminant 229, resolvent `y³ − 4y − 1` irreducible, group `S₄`, closure of degree 24 | true | none |
| 6.3 Galois of degree `2ᵏ` | `ℚ(ζ₁₇)`; `ℚ(α)`, `α⁴+α+1 = 0` | degree 16; degree 4, not Galois, not constructible | true | none |
| 6.4 Gauss–Wantzel | `n ≤ 100000`; `n = 0, 1, 2, 7, 9` | 147 values, equal to the set `2ᵏ·`(distinct among 3, 5, 17, 257, 65537); list in `[3,40]` as stated; `φ(0) = 0`, and `0 ≠ 2ᵏ∏p`, both sides false at 0; `φ(7) = φ(9) = 6` | true | none |
| 7.1 primes over `ℚ` | `P` = odd | ideal density 1, ratio `#{odd n ≤ N}/π(N) → ∞`; hypothesis `P p → p` prime is in the Lean signature | true | none |
| 7.2 Frobenius density | 2262 primes below 20000; `f = 1` | `X²+1`: 0.4973, 0.5022; `X³−2`: 0.1627, 0.5022, 0.3342; `X³−3X+1`: 0.3302, 0.6693; `X⁴−10X²+1`: 0.2431, 0.7560; `f = 1`: empty pattern, proportion 1 on both sides | all as stated | N01 |

Downstream use: Abel–Ruffini for the general polynomial, 5 clauses: general polynomial → 5.3 definition on Mathlib `Polynomial.freeMonic`; `n ≥ 5` → hypothesis; root in an algebraic closure → Mathlib; expressible by radicals → Mathlib `solvableByRad`; group `Sₙ` in the route → ArithmeticDynamics 5.59 read through 5.42 (or 5.1 and 5.2, C01).
Downstream use: Gauss–Wantzel, 4 clauses: constructible point → 6.1 inductive definition; `e^{2πi/n}` → Mathlib; Fermat primes → Mathlib `Nat.fermatNumber`; equivalence → 6.1, 6.4 (two admitted halves).
Downstream use: density of factorization patterns, 6 clauses: monic `f ∈ ℤ[X]` separable over `ℚ` → Mathlib; factor degrees → Tau Ceti `Polynomial.factorDegrees`; cycle type → Tau Ceti `Equiv.Perm.fullCycleType`; action on complex roots → Mathlib `Polynomial.Gal.galActionHom`; density → Tau Ceti Chebotarev and Dedekind declarations at the pin; proportion of rational primes → 7.1.

Overlap check: read PolynomialGaloisGroups (main and the open revision #986), PolynomialGaloisGroupsPartIII, NumberFieldArithmetic; nothing shared. Chebotarev (main) and SymmetricPolynomialsAndBinaryForms (#4778) were read as well: neither states the polynomial density theorem, the fixed field of `Sₙ` or the general polynomial.

Dependency check: `depcheck: 45 roadmaps, 154 edges, 0 problem(s)`.

- Source locators checked against the text: 0 of the README's locators (no cited text could be read).
- Library declarations opened at the pin: 20, in `TauCeti/FieldTheory/GaloisGroups/Degree.lean`, `Symmetric/Basic.lean`, `Orbits.lean`, `TauCeti/FieldTheory/Kummer/Degree.lean`, `Character.lean`, `IntermediateField.lean`, `TauCeti/RingTheory/Polynomial/FactorDegrees.lean`, `TauCeti/NumberTheory/NumberField/Frobenius/CycleType.lean`, `TauCeti/NumberTheory/ArithmeticDirichletSeries/NaturalDensity.lean`, `Mathlib/FieldTheory/AbelRuffini.lean`, `Mathlib/GroupTheory/FiniteAbelian/Duality.lean`, `Mathlib/RingTheory/Polynomial/UniversalFactorizationRing.lean`, `Mathlib/RingTheory/MvPolynomial/Symmetric/FundamentalTheorem.lean`, and the two Archive files the README names.
- All 92 dotted library names in the README were searched at the pin; none is missing.
- Cross-roadmap citations resolved on main: 17 (ArithmeticDynamics 5.42, 5.59; ClassicalArithmeticCompletion 7.71; PolynomialGaloisGroupsPartIII 3.1–3.3; NumberFieldArithmetic 3.10; ReflectionInvariantTheory 2.4 and Layer 2 Examples; InverseGalois IG.2.4, IG.2.6; Multiquadratic Layer 0; PolynomialGaloisGroups Layers 3, 4, 5, 6, 9), and PolynomialsOverFiniteFields 6.1 with its Scope at its open head.
- Duplication by object: no Lagrange resolvent, constructible number, Cardano or Ferrari formula, general polynomial, Kummer correspondence or polynomial density theorem at the pinned Mathlib or Tau Ceti, nor in another roadmap on main or open.
- Elaboration: a scratch copy with each `sorry` replaced by `first | rfl | (simp; done) | infer_instance | omega | tauto | trivial` gave 19 failures (18 tactic failures and one timeout), so none closes; `#check @name` of every declaration showed no lost binder.
- Automatic checks: the targeted build and the dependency check passed; the one hit of the form scanner is N01.
- The pull request changes nothing outside the folder.

Source independence: 0 passages compared with 0 sources (none of the five books could be read); largest share Stewart, 26 of 55 source mentions in the layers; contents not opened: by the README's own locators the layers cite Stewart's chapters 9, none, none, 1, 18 and 15, 7 and 20, none, which is not a run of chapters.

Research link: Layer 7 states Frobenius's density theorem as a consequence of Chebotarev (Pohst–Zassenhaus 1989, per the README); the general polynomial of Layer 5 is level one of Odoni's theorem (Odoni 1985, in ArithmeticDynamics 5.59, read). The other layers are textbook Galois theory; no research article is cited.

## Not verifiable

- Stewart, *Galois Theory*, 4th ed.: every locator (1.1, 4.1, 4.2, 5.1–5.4, 6.1–6.4); the sources service found no legal copy.
- Escofier, *Galois Theory*: every locator (2.1, 2.2, 4.1, 4.2, 5.2, 5.3, 6.1, 6.2); paywalled publisher.
- Lang, *Algebra*: every locator (1.1, 1.2, 2.2, 3.1–3.3, 5.2–5.4); no legal copy found.
- Pohst–Zassenhaus, p. 130, and Prasolov, p. 218 (7.2): no legal copy found.
- The two misprints the README reports in Stewart, at (1.12) and at Theorem 20.13: not confirmed, for the same reason. The corrected coefficient `2p² − 8r` was recomputed and is right.
- The author's repository lean-POLY: not opened.
- The end of the pull request's description, after its first 20,000 characters: not read.

Automatic checks set aside as false positives: the sixteen names reported as found nowhere are eleven declarations of this roadmap's own `Suggested.lean`, declared under a nested namespace, and five names of the Mathlib Archive, which the README cites as not importable.

## Source issues

- none

## For the human reviewers

- Scope: the sources are five books, three of them textbooks (Stewart, Escofier, Lang); no research article is cited. Layers 4 and 6 are the cubic and quartic formulas and ruler-and-compass constructions. The only consumer named is the Scope of PolynomialsOverFiniteFields (#4762).
- Licence: `README.md`, *Prior formalization*, says most statements are formalised in the author's lean-POLY (Apache-2.0); the repository was not opened, so names and statements were not compared.
- Licence: `hasFullSymmetricGaloisGroup_X_pow_five_sub_C_mul_X_add_C` has the hypotheses and binder names (`hpa`, `hpb`, `hp2b`, `hab`) of `Archive/Wiedijk100Theorems/AbelRuffini.lean` in the Mathlib repository; the README says 5.4 is that proof.
- Not tested: Stewart has the largest share of the locators and could not be read; neither its wording nor its table of contents was compared with the roadmap.

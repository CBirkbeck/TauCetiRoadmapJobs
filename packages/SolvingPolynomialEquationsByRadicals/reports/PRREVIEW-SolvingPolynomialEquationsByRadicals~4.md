# Review of SolvingPolynomialEquationsByRadicals (pull request #4777 at b60de7c)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or proof route was found false, the Galois group `Sₙ` of the general polynomial is now a Lean target from which Abel–Ruffini is derived, and every supplier resolves with no upward or cyclic edge. All identities and numerical Checks were recomputed and none of the 19 admitted statements closes with one tactic. There is one small correction and no format note, not blocking. None of the five cited books could be read legally, so no source locator was checked against its text; that, the scope of a roadmap whose sources are textbooks, and the reuse of two earlier formalisations are left to the human reviewers.

## C01 — The Summary asks only that `F` "contains the `n`-th roots of unity", where the layers ask for a primitive `n`-th root of unity

In the Summary (lines 7 and 11) the resolvent and Kummer statements are made "where `F` contains the `n`-th roots of unity". Read literally this holds for `n = p` in characteristic `p`, where the only `p`-th root of unity is `1`: there `F(B^{1/p})` is purely inseparable, not abelian, and `(1/n) ∑_η (η, y)` has no meaning. The layers have the right hypothesis: Layer 3 opens with "`F` contains a primitive `n`-th root of unity (`HasEnoughRootsOfUnity F n`), which forces `n ≠ 0` in `F`", and 2.1 and 2.2 take a primitive root `ζ ∈ F`.

Writing "contains a primitive `n`-th root of unity" in the two sentences of the Summary gives them the hypotheses of the layers. The docstring of `adjoin_pow_eq_algebraMap_eq_top` uses the same short form beside the instance `HasEnoughRootsOfUnity F n`, which already fixes its meaning.

## Verified sound

Earlier remarks at eed5353 (three small corrections, no finding):

- C01 (the Galois group `Sₙ` of the general polynomial had no Lean statement): repaired. `Suggested.lean` now has `hasFullSymmetricGaloisGroup_genericPolynomial : (genericPolynomial F n).HasFullSymmetricGaloisGroup`, for every `n` and `F`; 5.3 lists it as an item, Abel–Ruffini is derived from it and from the irreducibility without a `sorry` of its own, and *Scope* says how it differs from ArithmeticDynamics 5.59 ("it holds for every `n` and every field … it has a Lean statement … its route is the fixed field of `Sₙ`").
- C02 (README and docstring disagreed on whether the sources state irreducibility): repaired. README: "The sources do not state it; it follows from the Galois group `Sₙ` of the next item"; docstring: "The sources do not state it; it follows from the Galois group `Sₙ` of Lang's Example 4".
- C03 (description said a Check of 5.3 uses 5.1): repaired. The description now reads "5.1 states it in prose … and 5.3 uses it for the Galois group of the general polynomial".

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 extension of isomorphisms | `ℚ(√2)`, `√2 ↦ −√2`, `f = X² − √2`; `f = 0` | `σ(f) = X² + √2`; `(iβ)² = −√2` for `β⁴ = 2`; `i` in either field would force degree 8; `f = 0`: `L = K` | true; proved in Lean | none |
| 1.2 degree divides `n!` | `X³ − 2`; `(X²−s)(X²−t)` over `𝔽₂(s,t)`; `X^p − t`; `f = 0` | 6 ∣ 6; 4 ∣ 24, group of order 1; `p ∣ p!`; `f = 0`: 1 ∣ 0! | true | none |
| 2.1 resolvents, inversion | `β⁴ = 2` over `ℚ(i)`, `σβ = iβ`; `n = 0, 1` | `(η,β) = β∑(ηi)ᵏ`: `4β` at `η = −i`, 0 at `η = i`; `(i,β³) = 4β³`; `(1,y) = 12`; `∑_η η^{k−r} = n[k = r]`; `n = 1`: `y = y` | true | none |
| 2.1 remarks against 7.71 | `χ(σᵏ) = η⁻ᵏ` | `∑χ(σ⁻ᵏ)σᵏ(y) = ∑ηᵏσᵏ(y)`; `⟨τa∣χ⟩ = ∑_ρ χ(τρ⁻¹)ρ(a) = χ(τ)⟨a∣χ⟩`; so `σ((η,y)) = η⁻¹(η,y)` | consistent | none |
| 2.2 generation by a resolvent | `ℚ(i)(β)`; `X³−3X+1` over `ℚ(ω)`; over `ℚ` | `r = 4β`, `r⁴ = 256·2 = 512`; conjugates `ζ⁻ᵏr` distinct, so `[F(r):F] ≥ n`; real cubic field has no pure cube root | true | none |
| 3.1 generation by `n`-th roots | `ℚ(√2,√3)`, `n = 2`; `ℚ(ζ₅)/ℚ`, `n = 4` | `V₄`; `x⁴ ∈ ℚ`, `x ∉ ℚ(√5)` gives `X⁴ − a` irreducible with root `ix`, but `i ∉ ℚ(ζ₅)` | true; control fails as claimed | none |
| 3.2 inclusions, image | `⟨2⟩`, `⟨2,9⟩`; `⟨2,8⟩ℚ^{×2}`; `Δ = ⟨B₂,b⟩`; infinite `B` | both `ℚ(√2)`; `[L:F] = [Δ:F^{×n}] = [B₂:F^{×n}]` so `Δ = B₂`; `(ℤ/2)^ℕ` has exponent 2 | true | none |
| 3.3 Galois group, pairing | `⟨2,3⟩ℚ^{×2}`; `ℚ(ω)`, `⟨2⟩`; `ℚ`, `n = 3` | 4 characters, `V₄`; `(τ₁τ₂)β = χ₁(b)χ₂(b)β`; over `ℚ`: degree 6, `S₃`, `Hom` trivial | true | none |
| Summary, Kummer sentence | `n = p` in characteristic `p` | `μ_p = {1} ⊆ F`; `F(B^{1/p})` purely inseparable; layers require a primitive root | wording | C01 |
| 4.1 Cardano | expansion; resolvent form; `p = 0`; `3 = 0` | `X³ − 3uvX − (u³+v³)`; `α₁ − (ωu+ω²v) = α₁ − α₂ = α₀ + 2α₁`; discriminants `81`, `−23` | true; proved in Lean | none |
| 4.2 Ferrari | `X⁴ − 10X² + 1`; shift of the resolvent cubic; `w = 0` | `X³ − 20X² + 96X = X(X−8)(X−12)`; `R(X+b) = X³+2bX²+(b²−4d)X−c²`; `−(α₀+α₁)(α₂+α₃) = θ − b` | true; proved in Lean | none |
| 5.1 independence | `n = 0`; `n = 2`; `𝔽₂` power sums | empty family; `X² − s₁X + s₂`; `p₂ = p₁²` | true | none |
| 5.2 fixed field of `Sₙ` | `n = 0, 1, 2`; `Aₙ` | `n = 0`: `⊥ = ⊤` in `F`; degree 2 in every characteristic; `Aₙ` has fixed field of index `n!/2` | true | none |
| 5.3 Galois group `Sₙ` | `n = 0, 1`; `(n, char) = (2,2)` | `n = 0`: polynomial 1, separable, no roots, `1 = 0!`; `∏(X−tᵢ)` separable; char 2 discriminant `∏(tᵢ+tⱼ)²` square, group still `S₂` | true for every `n`, `F` | none |
| 5.3 irreducibility, Abel–Ruffini | `n = 0, 1`; variable order | `n = 0`: 1 is a unit; image `Xⁿ + t₀`, Eisenstein at `(t₀)`; Mathlib's direction has no characteristic hypothesis; derivation compiles | true | none |
| 5.4 quintics | `(4,2)`, `(6,3)`, `(10,5)`; `a ≤ 60`; `X⁵−2X+2`; `X⁵+15X+12` | `−212144`, `−1737531`, `−23646875`; 430 pairs, all with `3125b⁴ < 256a⁵`; patterns `(2,3)`, `(1,4)` occur; 427 primes: 0.515, 0.237, 0.204, 0.044 | all as stated | none |
| 6.1 ruler and compass | one step from `{0,1}`; `i` | `−1`, `2`, `(1 ± i√3)/2`; circles of radius 2 at `∓1` meet at `±i√3` | true | none |
| 6.2 towers, degrees | `r = 0`; `X⁴ + X + 1` | `adjoin ℚ ∅ = ℚ`; discriminant `256 − 27 = 229`, resolvent `y³ − 4y − 1` irreducible, group `S₄`, closure of degree 24 | true | none |
| 6.3 Galois of degree `2ᵏ` | `ℚ(ζ₁₇)`; root of `X⁴+X+1` | degree 16; degree 4, not Galois, not constructible | true | none |
| 6.4 Gauss–Wantzel | `n ≤ 100000`; `n = 0, 1, 2, 7, 9` | 147 values, equal to `2ᵏ·`(distinct among 3, 5, 17, 257, 65537); `[3,40]` list as stated; `φ(0) = 0`, right side false at 0; `φ(7) = φ(9) = 6` | true | none |
| 7.1 primes over `ℚ` | `P` = odd; `N < 2` | ideal density 1, ratio `(N/2)/π(N)` unbounded; `0/0 = 0` for two `N` | true | none |
| 7.2 Frobenius density | 2262 primes below 20000; `f = 1` | `X²+1`: 0.4973, 0.5022; `X³−2`: 0.1627, 0.5022, 0.3342; `X³−3X+1`: 0.3302, 0.6693; `X⁴−10X²+1`: 0.2431, 0.7560; `f = 1`: 1 = 1 | all as stated | none |

Downstream use: Abel–Ruffini for the general polynomial, 5 clauses: general polynomial → 5.3 definition on Mathlib `Polynomial.freeMonic`; `n ≥ 5` → hypothesis; root in an algebraic closure → Mathlib `AlgebraicClosure`; expressible by radicals → Mathlib `solvableByRad`, `isSolvable_gal_of_irreducible`; group `Sₙ` and irreducibility → the two targets of 5.3, with Tau Ceti `Polynomial.HasFullSymmetricGaloisGroup.nonempty_mulEquiv`.
Downstream use: Gauss–Wantzel, 4 clauses: constructible point → 6.1 inductive definition; `e^{2πi/n}` → Mathlib; Fermat primes → Mathlib `Nat.fermatNumber`; equivalence → 6.1 and the two admitted halves of 6.4.
Downstream use: density of factorization patterns, 6 clauses: monic `f ∈ ℤ[X]` separable over `ℚ` → Mathlib; factor degrees → Tau Ceti `Polynomial.factorDegrees`; cycle type → Tau Ceti `Equiv.Perm.fullCycleType`; action on complex roots → Mathlib `Polynomial.Gal.galActionHom`; density → Tau Ceti Chebotarev and Dedekind declarations at the pin; proportion of rational primes → 7.1.

Overlap check: read PolynomialGaloisGroups, PolynomialGaloisGroupsPartIII, NumberFieldArithmetic; nothing shared. ClassFieldTheory (Layer 5, cohomological Kummer theory), ClassicalArithmeticCompletion 7.71, ArithmeticDynamics 5.59 and, at their open heads, PolynomialsOverFiniteFields and SymmetricPolynomialsAndBinaryForms were read as well: none states the field-theoretic Kummer correspondence, constructibility, Cardano or Ferrari, the fixed field of `Sₙ` on rational functions, the group of the general polynomial for every `n` and field, or the polynomial density theorem.

Dependency check: `depcheck: 49 roadmaps, 187 edges, 0 problem(s)`.

- Source locators checked against the text: 0 (no cited text could be read legally); the seeded sample was checked for mathematics and at the pins only.
- Library declarations opened at the pin: 24, in `Mathlib/RingTheory/Polynomial/UniversalFactorizationRing.lean`, `GaussLemma.lean`, `Eisenstein/Criterion.lean`, `Mathlib/FieldTheory/AbelRuffini.lean`, `PolynomialGaloisGroup.lean`, `Mathlib/Analysis/Complex/Polynomial/Basic.lean`, `Mathlib/GroupTheory/Index.lean`, `TauCeti/FieldTheory/GaloisGroups/Symmetric/Basic.lean`, `Degree.lean`, `TauCeti/FieldTheory/Kummer/Degree.lean`, `IntermediateField.lean`, `Character.lean`, `TauCeti/NumberTheory/ArithmeticDirichletSeries/NaturalDensity.lean`; the five Archive declarations the README names exist in `Archive/Wiedijk100Theorems/` with the stated hypotheses.
- Cross-roadmap citations resolved: 17 on main (ArithmeticDynamics 5.42, 5.59; ClassicalArithmeticCompletion 7.71; PolynomialGaloisGroupsPartIII 3.1–3.3; NumberFieldArithmetic 3.10; ReflectionInvariantTheory 2.4 and Layer 2; InverseGalois IG.2.4, IG.2.6; Multiquadratic Layer 0; PolynomialGaloisGroups Layers 3, 4, 5, 6, 9) and 2 at open heads (PolynomialsOverFiniteFields 6.1 and its Scope; SymmetricPolynomialsAndBinaryForms Layers 1 and 3). The ten relative links of the README exist on main.
- Duplication by object: no Lagrange resolvent, constructible number, Cardano or Ferrari formula, degree bound `[L:K] ∣ n!` for splitting fields, Kummer correspondence or isomorphism of the Galois group with the character group, or polynomial density theorem at the pinned Mathlib or Tau Ceti.
- Elaboration: 19 `sorry` warnings and nothing else. A copy with each `sorry` replaced by `first | rfl | (simp; done) | infer_instance | omega | tauto | trivial | decide | (exact?; done)` gave 19 errors at the 19 sites, so none closes. The elaborated types of the declarations were compared with the README; no section binder is lost.
- Counts of the description against the head: 39 theorems, 6 definitions, 19 admitted, 17 proved, 3 derived; pins Mathlib `1b1ccf4`, Tau Ceti `2fd255d`; all agree.
- Automatic checks: all passed, the targeted build and the dependency check among them. The pull request changes nothing outside the folder.

Source independence: 0 passages compared with 0 sources (none of the five books could be read); largest share Stewart, 19 of 44 locators in the layers; contents not opened: by the README's own locators the layers cite Stewart's chapters 9, none, none, 1, 18 and 15, 7 and 20, none, which is not a run of chapters in order.

Research link: Layer 7 states Frobenius's density theorem as a consequence of Chebotarev (Pohst–Zassenhaus 1989, per the README); the general polynomial of Layer 5 is level one of Odoni's theorem (Odoni 1985, as ArithmeticDynamics 5.59 on main states it). The other layers are textbook Galois theory; the README cites no research article.

## Not verifiable

- Stewart, *Galois Theory*, 4th ed.: every locator (1.1, 4.1, 4.2, 5.1–5.4, 6.1–6.4, Conventions); the sources service found no legal copy (the publisher's page is in no licence class).
- Escofier, *Galois Theory*: every locator (2.1, 2.2, 4.1, 4.2, 5.2, 5.3, 6.1, 6.2); it resolves only to a paywalled page.
- Lang, *Algebra*: every locator (1.1, 1.2, 2.2, 3.1–3.3, 5.2–5.4); no legal copy found.
- Pohst–Zassenhaus, p. 130, and Prasolov, p. 218 (7.2): no legal copy found.
- The two misprints the README reports in Stewart, at (1.12) and at Theorem 20.13: not confirmed, for the same reason. The coefficient `2p² − 8r` was recomputed and is right, and `3 = 2^{2^0} + 1` needs the exponent `0`.
- The author's repository lean-POLY: not opened.

## Source issues

- none

## For the human reviewers

- Scope: the sources are five books, three of them textbooks (Stewart, Escofier, Lang); no research article is cited. Layers 4 and 6 are the cubic and quartic formulas and ruler-and-compass constructions. The only consumer named is the Scope of PolynomialsOverFiniteFields (open).
- Licence: `README.md`, *Prior formalization*, says most statements are formalised under the same names in the author's lean-POLY (Apache-2.0); the repository was not opened, so names and statements were not compared.
- Licence: `hasFullSymmetricGaloisGroup_X_pow_five_sub_C_mul_X_add_C` has the hypotheses and binder names (`hpa`, `hpb`, `hp2b`, `hab`) of `Archive/Wiedijk100Theorems/AbelRuffini.lean` in the Mathlib repository; the README says that proof is the route of 5.4.
- Not tested: Stewart has the largest share of the locators and could not be read; neither its wording nor its table of contents was compared with the roadmap. The description says the author checked every locator against local copies.

# Review of SolvingPolynomialEquationsByRadicals (pull request #4777 at eed5353)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or proof route was found false, the new derivation of the Galois group `Sₙ` of the general polynomial from 5.1, 5.2 and 1.1 is sound for every `n` and every field, and all suppliers resolve with no upward or cyclic edge. Every identity and numerical Check was recomputed, and none of the 19 admitted statements closes with one tactic. There are three small corrections and no format note, none blocking. None of the five cited books could be read legally, so no source locator was checked against its text; that, the scope of a roadmap whose sources are textbooks, and the reuse of two earlier formalisations are left to the human reviewers.

## C01 — The Galois group `Sₙ` of the general polynomial is now proved in every case by this roadmap, and still has no Lean statement

In 5.3 (the paragraph "The Galois group", lines 580–593) the group is derived for every `n` and every field, and the route of Abel–Ruffini rests on it, yet it "is not a target with a Lean name". So the implementer of `notMem_solvableByRad_of_mem_rootSet_genericPolynomial` must prove a statement whose form the acceptance test does not fix, and nobody can cite it afterwards. It is statable at the pins in one line: on a copy of the file,

    theorem probe (F : Type*) [Field F] (n : ℕ) :
        (genericPolynomial F n).HasFullSymmetricGaloisGroup := by sorry

elaborates with no extra hypothesis.

Stating it would not duplicate ArithmeticDynamics 5.59, whose first level needs `d ≥ 2` and `(d, char k) ≠ (2, 2)` and is not stated in Lean there; one clause in *Scope* saying how the two differ (every `n`, every field, by the fixed field of `Sₙ`) would settle ownership. If the choice to keep it in prose stands, nothing is false as written.

## C02 — The README says the sources do not state the irreducibility of the general polynomial; the docstring cites Lang for it

In the route of 5.3 (line 595): "the route is not taken from the sources, which do not state it", and the irreducibility bullet (lines 573–574) carries no locator. The docstring of `irreducible_genericPolynomial` (`Suggested.lean`, lines 699–700) gives "Lang, Chapter VI, §2, Example 4, p. 272, where it follows from the Galois group". A reader cannot tell whether Lang is a source for the statement. Lang's text could not be read here, so which of the two is right is not settled by this review; make the two places say the same thing (for instance, in both: "not stated in the sources; it follows from the Galois group `Sₙ` of Lang's Example 4").

## C03 — The description still says that a Check of 5.3 uses the algebraic independence of 5.1

Under "Related Tau Ceti work after the pin", on `MvPolynomial.algebraicIndependent_esymm`: "5.1 states it in prose, from the two Mathlib lemmas it composes, and a Check of 5.3 uses it." At this head the Check is gone and the main paragraph of 5.3 uses 5.1 for the Galois group (line 582; the *Needs* line of 5.3 lists 5.1). The text that would be right: "…and 5.3 uses it for the Galois group of the general polynomial." The rest of the description (read in full) agrees with the head: 38 theorems and 6 definitions, 19 admitted, 17 proved, 2 derived, five Tau Ceti imports, the suppliers as listed.

## Verified sound

Earlier findings at 732fa51 (three small corrections, four format notes, one question; no finding):

- C01 (route to Abel–Ruffini waits on Odoni's theorem): repaired. 5.3 now reads "it follows from 5.1, 5.2 and 1.1 by the criterion by the order `n!`" and "the route here does not use it".
- C02 (unnamed owner of symmetric polynomials): repaired. *Scope* names "the roadmap SymmetricPolynomialsAndBinaryForms: its Layer 1 … and its Layer 3".
- C03 (description says that roadmap is not filed): repaired. The description names it as open.
- N01 (`haveI` in the density statement): repaired. The filter is `∃ _ : Fact p.Prime, …`.
- N02 (twenty proved statements): partly. The three facts that hold by unfolding are prose; 17 proved statements remain, marked as API in the module docstring. Not raised again.
- N03 (process narrative): repaired. "That proof is the route of 5.4"; "by the author of this roadmap" is gone.
- N04 ("the separable statement"): repaired. "Tau Ceti's statement bounds the group, of order `1` here, not the degree".
- Question on 5.4: answered in the text. "The sources state the criterion … and one quintic each"; the family is attributed to the Mathlib Archive.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 extension of isomorphisms | `ℚ(√2)`, `√2 ↦ −√2`, `f = X² − √2` | `σ(f) = X² + √2`; fields `ℚ(β)`, `ℚ(iβ)`, `β⁴ = 2`; `(iβ)² = −√2`; neither contains `i` (else degree 8) | true; proved in Lean | none |
| 1.2 degree divides `n!` | `X³ − 2`; `(X²−s)(X²−t)` over `𝔽₂(s,t)`; `X^p − t` | 6 ∣ 6; 4 ∣ 24 with trivial group; `p ∣ p!`; route: `n·(n−1)!`, `k!(n−k)! ∣ n!` | true | none |
| 2.1 resolvents, inversion | `β⁴ = 2` over `ℚ(i)`, `σβ = iβ`; `n = 0` | `(−i,β) = 4β`; `(i,β³) = 4β³`; `(i,β) = β∑(−1)ᵏ = 0`; `(1,y) = 12`; `∑_η η^{k−r} = n·[k = r]`; `n = 0`: `r < 0` empty | true | none |
| 2.1 remarks against 7.71 | `χ(σᵏ) = η⁻ᵏ` | `∑ χ(σ⁻ᵏ)σᵏ(y) = ∑ ηᵏσᵏ(y)`; `σ((η,y)) = (η,σy) = χ(σ)(η,y) = η⁻¹(η,y)`; 7.71 has `χ(σ⁻¹)` | consistent | none |
| 2.2 generation by a resolvent | `ℚ(i)(β)`; `X³ − 3X + 1` over `ℚ(ω)`; `η = 0` | `r = 4β`, `r⁴ = 512`; `(ω,α)(ω²,α) = e₁² − 3e₂ = 9`; conjugates `ζ⁻ᵏr` distinct; `(0,y) = y` | true | none |
| 3.1 generation by `n`-th roots | `ℚ(√2,√3)`, `n = 2`; `ℚ(ζ₅)/ℚ`, `n = 4` | `V₄`; `x⁴ ∈ ℚ`, `x ∉ ℚ(√5)` would make `X⁴ − a` irreducible with `ix` in the field, but `i ∉ ℚ(ζ₅)` | true; control fails as claimed | none |
| 3.2 inclusions and image | `⟨2⟩`, `⟨2,9⟩`; `⟨2,8⟩ℚ^{×2}`; `Δ = ⟨B₂, b⟩` | both give `ℚ(√2)`; `[L:F] = [Δ:F^{×n}] = [B₂:F^{×n}]`, so `Δ = B₂`; infinite `L`: exponent `0 ∤ n` | true | none |
| 3.3 Galois group and pairing | `⟨2,3⟩ℚ^{×2}`; `ℚ(ω)`, `⟨2⟩`; `ℚ`, `n = 3` | 4 characters, `V₄`; `(τ₁τ₂)β = χ₁χ₂β`; over `ℚ`: degree 6, `S₃`, `Hom` trivial | true | none |
| 4.1 Cardano | expansion; resolvent form; discriminants | `X³ − 3uvX − (u³+v³)`; `u+v = α₀`, `ω²u+ωv = α₁`; wrong pairing gives `α₂`, difference `α₀ + 2α₁`; 81, −23 | true; proved in Lean | none |
| 4.2 Ferrari | `X⁴ − 10X² + 1`; general | cubic `X(X−8)(X−12)`; product `e₃ = −c`; sum `2αᵢ`; `X²`: `p`, `X`: `q`, constant `= r` iff `8u³+8pu²+(2p²−8r)u−q² = 0`; `R(X+b)` is Ferrari's cubic | true; proved in Lean | none |
| 5.1 independence | `n = 0`; `𝔽₂`, `n = 2`; zero ring | empty family; `p₂ = p₁²`; over the zero ring every map is injective | true | none |
| 5.2 fixed field of `Sₙ` | `n = 0, 1, 2`; `Aₙ` | `n = 0`: `⊤ = ⊥` in `F/F`; degree 2 in every characteristic; `Aₙ` gives index `n!/2` | true | none |
| 5.3 Galois group `Sₙ` (prose) | `n = 0, 1`; `(2, 2)`; general | `aⱼ ↦ (−1)ʲsⱼ` gives `∏(X − tᵢ)`; degree `n!` transported by 1.1; `card Gal = finrank` for separable; `n = 0`: `1 = 0!` | true for every `n`, `F` | C01 |
| 5.3 irreducibility, Abel–Ruffini | `n = 0, 1`; char 2; variable order | `n = 0`: polynomial 1; image `Xⁿ + t`, Eisenstein at `(t)`; `freeMonic`: variable `k` is the coefficient of `Xᵏ`; Mathlib's theorem has no characteristic hypothesis | true | C02 |
| 5.4 quintics | `(4,2)`, `(6,3)`, `(10,5)`; all `a ≤ 60`; `X⁵−2X+2`; `X⁵+15X+12` | `256p⁵+3125q⁴`: −212144, −1737531, −23646875; 430 pairs, 0 without three real roots; one real root; 427 primes: 0.515, 0.237, 0.204, 0.044 | all as stated | none |
| 6.1 ruler and compass | one step from `{0,1}`; `i` | `−1`, `2`, `(1 ± i√3)/2`; circles of radius `2 = dist(−1,1)` meet at `±i√3` | true | none |
| 6.2 towers and degrees | `r = 0`; `X⁴ + X + 1` | `adjoin ℚ ∅ = ℚ`; discriminant `256 − 27 = 229`, group `S₄`, closure of degree 24 | true | none |
| 6.3 Galois of degree `2ᵏ` | `ℚ(ζ₁₇)`; root of `X⁴+X+1` | degree 16; degree 4, not Galois, not constructible | true | none |
| 6.4 Gauss–Wantzel | `n ≤ 100000`; `n = 0, 1, 2, 7, 9` | 147 values, equal to the set of `2ᵏ·`(distinct among 3, 5, 17, 257, 65537); list in `[3,40]` as stated; `φ(0) = 0`, both sides false; `φ(7) = φ(9) = 6` | true | none |
| 7.1 primes over `ℚ` | `P` = odd; `N < 2` | ideal density 1, ratio unbounded; `0/0 = 0` at finitely many `N` | true | none |
| 7.2 Frobenius density | 2262 primes below 20000; `f = 1` | `X²+1`: 0.4973, 0.5022; `X³−2`: 0.1627, 0.5022, 0.3342; `X³−3X+1`: 0.3302, 0.6693; `X⁴−10X²+1`: 0.2431, 0.7560; `f = 1`: 1 on both sides | all as stated | none |

Downstream use: Abel–Ruffini for the general polynomial, 5 clauses: general polynomial → 5.3 definition on Mathlib `Polynomial.freeMonic`; `n ≥ 5` → hypothesis; root in an algebraic closure → Mathlib; expressible by radicals → Mathlib `solvableByRad`, `isSolvable_gal_of_irreducible`; group `Sₙ` in the route → 5.1, 5.2, 1.1 with `Polynomial.Gal.card_of_separable` and Tau Ceti's criterion by the order (prose; C01).
Downstream use: Gauss–Wantzel, 4 clauses: constructible point → 6.1 inductive definition; `e^{2πi/n}` → Mathlib; Fermat primes → Mathlib `Nat.fermatNumber`; equivalence → 6.1, 6.4 (two admitted halves).
Downstream use: density of factorization patterns, 6 clauses: monic `f ∈ ℤ[X]` separable over `ℚ` → Mathlib; factor degrees → Tau Ceti `Polynomial.factorDegrees`; cycle type → Tau Ceti `Equiv.Perm.fullCycleType`; action on complex roots → Mathlib `Polynomial.Gal.galActionHom`; density → Tau Ceti Chebotarev and Dedekind declarations at the pin; proportion of rational primes → 7.1.

Overlap check: read PolynomialGaloisGroups (main and its open revisions), PolynomialGaloisGroupsPartIII (main and its open revisions), NumberFieldArithmetic; nothing shared. Chebotarev (main), ArithmeticDynamics 5.59, PolynomialsOverFiniteFields and SymmetricPolynomialsAndBinaryForms (open) were read as well: none states the polynomial density theorem, the fixed field of `Sₙ` on rational functions, the Kummer correspondence, constructibility, or the group of the general polynomial for every `n` and field (5.59 has it for `d ≥ 2`, `(d, char k) ≠ (2, 2)`, which the README says).

Dependency check: `depcheck: 47 roadmaps, 173 edges, 0 problem(s)`.

- Source locators checked against the text: 0 of the README's locators (no cited text could be read); the seeded sample was checked for mathematics and at the pins only.
- Library declarations opened at the pin: 31, in `Mathlib/FieldTheory/AbelRuffini.lean`, `PolynomialGaloisGroup.lean`, `Mathlib/RingTheory/Polynomial/UniversalFactorizationRing.lean`, `GaussLemma.lean`, `Mathlib/RingTheory/MvPolynomial/Symmetric/FundamentalTheorem.lean`, `Mathlib/GroupTheory/FiniteAbelian/Duality.lean`, `Sylow.lean`, `Mathlib/NumberTheory/Fermat.lean`, `Mathlib/Analysis/Complex/Polynomial/Basic.lean`, `TauCeti/FieldTheory/Kummer/Degree.lean`, `IntermediateField.lean`, `Character.lean`, `TauCeti/FieldTheory/GaloisGroups/Symmetric/Basic.lean`, `Degree.lean`, `TauCeti/FieldTheory/IntermediateField/Quadratic.lean`, `TauCeti/RingTheory/Polynomial/FactorDegrees.lean`, `TauCeti/GroupTheory/Perm/Partition.lean`, `TauCeti/NumberTheory/NumberField/Frobenius/CycleType.lean`, `TauCeti/NumberTheory/ArithmeticDirichletSeries/NaturalDensity.lean`, `Counting.lean`, `TauCeti/NumberTheory/Chebotarev/PrimeCounting/SplittingType.lean`.
- All dotted library names in the README were searched at the pins; none is missing, and the 17 Tau Ceti files it names exist.
- Cross-roadmap citations resolved: 17 on main (ArithmeticDynamics 5.42, 5.59; ClassicalArithmeticCompletion 7.71; PolynomialGaloisGroupsPartIII 3.1–3.3; NumberFieldArithmetic 3.10; ReflectionInvariantTheory 2.4 and Layer 2 Examples; InverseGalois IG.2.4, IG.2.6; Multiquadratic Layer 0; PolynomialGaloisGroups Layers 3, 4, 5, 6, 9) and 2 at open heads (PolynomialsOverFiniteFields 6.1 and its Scope; SymmetricPolynomialsAndBinaryForms Layers 1 and 3).
- Duplication by object: no Lagrange resolvent, constructible number, Cardano or Ferrari formula, irreducibility of the free monic polynomial, Kummer correspondence or isomorphism of the Galois group with the character group, or polynomial density theorem at the pinned Mathlib or Tau Ceti, nor in another roadmap on main or open.
- Elaboration: the file gives 19 `sorry` warnings and nothing else; a copy with each `sorry` replaced by `first | rfl | (simp; done) | infer_instance | omega | tauto | trivial | (exact?; done)` gave 19 errors at the 19 sites, so none closes; the elaborated types of all declarations were compared with the README and no binder is lost.
- Automatic checks: all passed, the targeted build and the dependency check among them. The pull request changes nothing outside the folder.

Source independence: 0 passages compared with 0 sources (none of the five books could be read); largest share Stewart, 26 of 58 source mentions in the layers; contents not opened: by the README's own locators the layers cite Stewart's chapters 9, none, none, 1, 18 and 15, 7 and 20, none, which is not a run of chapters.

Research link: Layer 7 states Frobenius's density theorem as a consequence of Chebotarev (Pohst–Zassenhaus 1989, per the README); the general polynomial of Layer 5 is level one of Odoni's theorem (Odoni 1985, in ArithmeticDynamics 5.59, read). The other layers are textbook Galois theory; no research article is cited.

## Not verifiable

- Stewart, *Galois Theory*, 4th ed.: every locator (1.1, 4.1, 4.2, 5.1–5.4, 6.1–6.4); the sources service found no legal copy (the publisher's page is in no licence class).
- Escofier, *Galois Theory*: every locator (2.1, 2.2, 4.1, 4.2, 5.2, 5.3, 6.1, 6.2); no legal copy found.
- Lang, *Algebra*: every locator (1.1, 1.2, 2.2, 3.1–3.3, 5.2–5.4); no legal copy found.
- Pohst–Zassenhaus, p. 130, and Prasolov, p. 218 (7.2): no legal copy found.
- The two misprints the README reports in Stewart, at (1.12) and at Theorem 20.13: not confirmed, for the same reason. The corrected coefficient `2p² − 8r` was recomputed and is right, and `3 = 2^{2^0} + 1` needs the exponent `0`.
- The author's repository lean-POLY: not opened.

## Source issues

- none

## For the human reviewers

- Scope: the sources are five books, three of them textbooks (Stewart, Escofier, Lang); no research article is cited. Layers 4 and 6 are the cubic and quartic formulas and ruler-and-compass constructions. The only consumer named is the Scope of PolynomialsOverFiniteFields (open).
- Licence: `README.md`, *Prior formalization*, says most statements are formalised in the author's lean-POLY (Apache-2.0); the repository was not opened, so names and statements were not compared.
- Licence: `hasFullSymmetricGaloisGroup_X_pow_five_sub_C_mul_X_add_C` has the hypotheses and binder names (`hpa`, `hpb`, `hp2b`, `hab`) of `Archive/Wiedijk100Theorems/AbelRuffini.lean` in the Mathlib repository; the README says that proof is the route of 5.4.
- Not tested: Stewart has the largest share of the locators and could not be read; neither its wording nor its table of contents was compared with the roadmap. The description says the author checked every locator against local copies.

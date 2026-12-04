# Review of GlobalFields (pull request #3571 at 19ef977)

**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings and all nine minor remarks of the previous review, and a second computation of every statement and Check found no false mathematics. The S-unit theorem, the image of the idele norm in each characteristic and self-duality as a homeomorphism are now in `Suggested.lean`, which elaborates with `sorry` as its only warning. There is one small correction and two format notes, none blocking. No cited source could be read legally, so the locators and the comparison of wording and arrangement with Cassels and Weil are left to the human reviewers.

## C01 — The Checks of §1.2 are introduced as five examples that each fail one requirement, but the fifth satisfies all of them

The sentence that opens the Checks of §1.2 (line 507) reads "Each of the following satisfies all of the requirements but one." The first four bullets are such examples: `ℚ` without the 2-adic place, `ℂ(t)`, `ℚ(t)`, and a finite field with the empty family. The fifth is `ℚ` with all its places, which the bullet itself says is global, so it fails nothing. A reader who takes the opening sentence at its word looks for the requirement that `ℚ` fails. Write "Each of the first four satisfies all of the requirements but one; the last satisfies all of them", or move the fifth bullet before the sentence.

## N01 — Five theorems of `Suggested.lean` have no docstring

`Place.normAbs_mul`, `IsGlobalField.finite_isArchimedean`, `IsGlobalField.finite_mulSupport_normAbs`, `ideleNorm_mul` and `continuous_ideleNorm` (lines 138, 203, 207, 345, 349) carry no statement of the mathematics and no README section; one line each would do.

## N02 — The Summary's decomposition of the idele class group is neither in `Suggested.lean` nor in its docstring's list

The Summary states `C_K ≅ C_K¹ × ℝ_(>0)` and `C_K ≅ C_K¹ × ℤ` (§3.4). The Lean file states the two ingredients (the range of the norm and the compactness of the classes of norm one), and what remains is the continuous section of §3.4. Either add that section as a statement, or say in the module docstring that the decomposition is left to the README.

## Questions for the author

- The pull request description says that every locator was written from memory. Has any been checked against a copy since? None of the six cited works could be read legally here (see below), so the section and theorem numbers in Cassels, Weil, Tate, Artin and the two notes of Artin and Whaples remain unchecked by anyone.

## Previous findings

- R01 (the S-unit theorem absent from `Suggested.lean`): repaired. `sIntegers` and `sUnits_rank` are declared (lines 419–428), with `S.Nonempty` and the archimedean places in `S`; the docstring no longer lists the theorem as unstated.
- R02 (two Checks of Layer 3): repaired. §3.4 now has "`1 + √2` has norm `−1` … carries the line with signs `(+, +)` to the line with signs `(+, −)`" and the shift `2 log(1 + √2)`; §3.5 now has "`ord_∞ (c (t² + 1)^k) = −2k` vanishes only for `k = 0`".
- C01 repaired (Conventions point to §4.3). C02 repaired ("The first three are instances of one statement … The fourth is not an isomorphism"). C03 repaired (README and Lean use one name for each statement). C04 repaired (§1.1 "exactly the remaining places as its members"; §3.6 "the clause on `c` holds vacuously, and the first clause fails"). C05 repaired (`adeleRing_selfDual` gives a `≃ₜ*`).
- N01 repaired (no backticked own name is undeclared). N02 repaired (no `haveI` in a statement). N03 repaired (`placeSetoid` is `Setoid.comap Subtype.val` of Mathlib's setoid). N04 repaired (the two uncited references are gone).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.1 Places | `|·|²` on ℚ; 2- vs 3-adic; finite field; Dedekind `A` | `|1+1|² = 4 > 2`; `|2|_2 = 1/2`, `|2|_3 = 1`; `x^(q−1) = 1`; centre of `O ⊇ A` is height one, `O = A_𝔭` | holds | none |
| 0.2 weak approximation | ℚ at ∞, 5; equivalent pair; empty index | `1/26 = 0.0385`, `|−25/26|_5 = 1/25`; `|x−1| < 1/4` forces `x > 3/4`; one-point target | holds | none |
| 0.3 normalized absolute value | complex place; inert 3; `𝔽_3(t)`; `x = 0`; Artin's lemma | `‖1+i‖ = 2`, `‖2‖ = 4 > 2`; `1/9`; `‖t‖_∞ = 3`; `0 = 0^c`; `(2(n+1))^(1/(cn)) → 1` | holds | none |
| 0.4 places above a place | ℚ(i) at 5, 3, 2, ∞; `𝔽_2(s)/𝔽_2(t)` | `(1/5)·1 = ‖5‖_5`; `1/9`; `‖1+i‖_w = 1/2`; `P(s)² = P(t)`, `e = 2`, `Σ n_w = 2` | holds | none |
| 1.1 product formula families | `−12/5`; `3/(1+i)`; `(t²+1)/t`; archimedean member at 2 | `(12/5)(1/4)(1/3)5 = 1`; `(9/2)·2·(1/9) = 1`; `3·(1/9)·3 = 1`; `v(2) = 2^c > 1` | holds | none |
| 1.2 `IsGlobalField` | finite field; `ℂ(t)`; `ℚ(t)`; ℚ | empty family has no member; residue fields ℂ, ℚ infinite; ℚ passes every clause | holds | C01 wording |
| 1.3 number and function fields | `𝔽_3(t)` | `(9−3)/2 = 3` quadratics; `t²+t−1` at 0, 1, 2 gives 2, 1, 2; `t²−t−1` gives 2, 2, 1 | holds | none |
| 1.4 characterization | ℚ(i), 𝔮 above 3; ℚ; step 4 count | `|3|_𝔮 = 9^(−1/2)`, `κ = 2`; `2⌊A⌋+1` vs `M·A`; `A^n ≤ M(DA)^κ` gives `n ≤ κ` | holds | none |
| 1.5 places of a global field | `𝔽_9(t)` over `𝔽_3`, `𝔽_9`; `ℤ[1/6]`; `𝔽_3[t,1/t]` | `3² = 9¹`; `S_A = {∞, 2, 3}`; `S_A = {0, ∞}` | holds | none |
| 1.6 finite extensions | `K^(1/p)`; tower; trace in an inseparable extension | `u = Σ a_i^p π^i` not in `K_v^p`; `L ⊗ ∏ M_w` reduced; every `L_w/K_v` inseparable, trace 0 | holds | none |
| 2.1 local fields | ℚ(i) at `2+i`; `𝔽_3(t)` at `t²+1` | `K_v = ℚ_5`; `𝔽_9((π))`, `q_v = 9` | holds | none |
| 2.2 adele ring | `(1/p)_p`; `ℤ_3 + 3ℤ_3[i]`; `ℝ × ∏ℤ_p` | not an adele; index 3, same ring; open, not a product-topology neighbourhood | holds | none |
| 2.3 comparisons | `𝔽_3[t]`, `𝔽_3[1/t]`; `Σ t^(n!)`; `D = 0` | `S_A = {∞}`, `{t}`; not rational; both quotients 0, genus 0 | holds | none |
| 2.5 base change, norm | basis `1, i` and `1, 2i`; `1+i` above 2; `s ↦ s²` | `ℤ_2 ⊕ 2ℤ_2 i ≠ ℤ_2[i]`; norm is 2 at place 2; `t` at place `t` | holds | none |
| 3.1 idele norm, ranges | principal 2; `1+i` at ∞; `t` at place `t`; `P(a) = c > 1` | `2·(1/2) = 1`; 2; `1/3`, image `3^ℤ`; factor `≤ 1/q_v < 1/(2c)` gives `P(b) < 1` | holds | none |
| 3.2 discreteness, compactness | `1/2` at 2; `1/t` at `t`; set `U` | sum `(1/2, 1, 1/2, …)`; `−1/t ∈ 𝔪_∞`; product `< 1` on `U ∩ K^×` | holds | none |
| 3.3 Minkowski, strong approximation | ℚ; `𝔽_3(t)`; `5/2`; `116/81` | `μ(T) = 1/2`, `C = 2`; `C = 1/3`, `a = t` has no `x`; `2 ∈ 2ℤ_2`, `3/2 ∈ 3ℤ_3`; `0.01789` | holds | none |
| 3.4 compactness of `C_K¹` | ℚ; `𝔽_3(t)`; ℚ(√2); section `t^(1/n)` | `∏ℤ_p^×`; `σ₂(1+√2) = −0.414`, shift `2 log(1+√2)`; `t^((r₁+2r₂)/n) = t` | holds | none |
| 3.5 class groups, `S`-units | `ℤ[1/6]`; `S = {t²+1}`; `y² = x³−x`; `ℤ[√−5, 1/2]`; `A = K` | rank 2; `ord_∞ = −2k`, order `1·2`; 4 points, `(ℤ/2)²`; class group 1, rank 1; trivial | holds | none |
| 3.6 uniqueness | second family on ℚ(i); empty family; `x = 0` | `c = 1/2`; `c`-clause vacuous, map not onto; `0^e = 0^c` | holds | none |
| 4.1 self-duality, conductors | `ψ(2·)`; ℚ(i); `dt`; `exp(2πi x_∞)`; `𝔪_∞²` | `d_2 = 1`; `d = 2`; `d_∞ = −2`; value `−1` at `1/2`; 3 characters, `|𝔪/𝔪²| = 3` | holds | none |
| 4.2 additive measures (README only) | ℚ(i); `𝔽_3(t)`; `ψ(2·)`; Minkowski constant | mass 2, `D = 4`; `1/3`, `D = 3^(−2)`; `2·(1/2) = 1`; `(π/2)^(r₂)`, `4/π` | holds | none |
| 4.3 multiplicative measures (README only) | ℚ; ℚ(i); ℚ(√2); `𝔽_3(t)`; annulus | `2·1·1/2 = 1`; `2π/4`; `2 log(1+√2)`; `1/2`; `2·1·2π = 4π` | holds | none |
| Conventions against suppliers | AdelicAlgebraicGroups §0.4; AnalyticNumberTheoryPartII §5.3j | both give `dx/|x|`, `2 dx dy/|z|²`; masses `1` and `N(𝔇_v)^(−1/2)`; ratio `|d_K|^(1/2)` | agree | none |

- Downstream use: self-duality of `𝔸_K` with the self-dual measure (Tate's thesis; README, Downstream consumers), 9 clauses: global field → §1.2 `IsGlobalField`; `𝔸_K` → §2.2 `AdeleRing`, Mathlib `RestrictedProduct`; `K ⊂ 𝔸_K` → `diagonal`; ψ → Mathlib `AddChar`, `Circle`; dual → Mathlib `PontryaginDual` through `Multiplicative`; topological isomorphism → `adeleRing_selfDual`; `K^⊥ = K` → `adeleRing_selfDual`; dual and quotient measures → LocallyCompactAbelianGroups §§4.1, 4.2, 4.4, AnalyticNumberTheoryPartII §5.3k; volume 1 → §4.2 (README; not statable, as the docstring says).
- Downstream use: compactness of `C_K¹` and the structure of `C_K/C_K¹` (explicit formula, class field theory; README, Downstream consumers), 7 clauses: ideles → §2.4 `IdeleGroup`; `K^×` → `principalIdele`; norm → `ideleNorm`, `ideleNorm_mul`; descent → `ideleNorm_principalIdele`; norm-one subgroup containing the principal ideles → written from these on a copy of the file, and it elaborated; compactness → §3.4; image → `range_ideleNorm_of_charZero`, `range_ideleNorm_of_charP` with FunctionFieldArithmetic §0.2.
- Source locators checked against a text: 0 of 37 (no legal copy readable; see below).
- Library declarations at the pins: every backticked library name of the README was searched in the pinned sources and found; opened 14 in Mathlib (among them `Height.AdmissibleAbsValues` in `Mathlib/NumberTheory/Height/Basic.lean`, `MonoidHom.isOpenMap_of_sigmaCompact`, `RestrictedProduct.unitsEquiv`, `AbsoluteValue.denseRange_algebraMap_pi`) and 24 in Tau Ceti (among them the instance `IsDedekindDomain (S.integer K)`, `TauCeti.Divisor.degree_principal`, `TauCeti.GlobalNumberFields.ideleNorm`).
- Cross-roadmap citations resolved on main: 47 sections and 5 named units in 13 roadmaps, none missing; FunctionFieldArithmetic §0.2, ArithmeticGaloisDuality §R02.3.2, AutomorphicLFunctionsAndLocalFactors §AL.0.6.1, AnalyticNumberTheoryPartII §§5.3f, 5.3h, 5.3j and AdelicAlgebraicGroups §0.4 were read against the statements made of them.
- Dependency check: `depcheck: 22 roadmaps, 103 edges, 0 problem(s)`. No change outside the folder. The worker's automatic checks all passed on this head.
- Elaboration: `lake env lean` on `Suggested.lean` gives 35 `sorry` warnings and nothing else. Elaborated types of all 57 declarations compared with the README: the theorems of Layers 3 and 4 all carry `[IsGlobalField K]`; the definitions `ideleNorm` and `sIntegers` do not take it, and their types do not need it.
- One-tactic probe on a copy of the file: `Place.normAbs_mul` and `ideleNorm_mul` do not close with `simp`, `continuous_ideleNorm` not with `fun_prop`, `Place.denseRange_pi` not with Mathlib's `AbsoluteValue.denseRange_algebraMap_pi`, and the four instance-shaped theorems and `IsGlobalField.finite_classGroup` not with `infer_instance`. Nothing is padding.
- Overlap check: read GlobalNumberFields (main and its open revision), AdelicAlgebraicGroups, AlgebraicCurves, ArithmeticGaloisDuality, HermitianFormsAndLattices; number-field adeles and ideles are GlobalNumberFields' (compared here); number-field adelic measures are AdelicAlgebraicGroups §0.4's (compared); function-field places and Riemann–Roch are AlgebraicCurves' (consumed); `J_F`, `C_F` and the degree are ArithmeticGaloisDuality §R02.3.2's (compared); the class of global fields and its adelic carrier have no other owner on main or in an open pull request; HermitianFormsAndLattices shares nothing.
- Source independence: 0 passages compared, because no text of the 6 cited works could be read legally; largest share Cassels, "Global fields", 14 of 37 locators (Weil 13); contents not compared with Cassels, whose table of contents could not be read.
- Research link: Layers 1 and 3 are the theorems of Artin and Whaples (1945) and the adelic compactness theorems as in Cassels (1967) and Weil (1974); Layer 4 is the additive input of Tate's thesis (1950) for every global field. The README's Downstream consumers names the explicit formula and function-field class field theory as users. Rests on the README.

## Not verifiable

- Artin and Whaples 1945 (§1; §§2–3, Theorems 2 and 3; §3), cited in 0.2, 1.4, 3.6: the journal's own PDF address answered HTTP 403, and no other legal copy was found.
- Artin and Whaples 1946, cited in 3.6: the same.
- Cassels, "Global fields" (§§1–18, Appendix B), cited in 0.1–0.4, 1.6, 2.2, 2.4, 2.5, 3.1–3.5, 4.1: published by Academic Press; no legal open copy.
- Weil, *Basic Number Theory* (Chapters I, III, IV, VII), cited in 0.3, 0.4, 2.2, 2.4, 2.5, 3.1–3.5, 4.1–4.3: paywalled, recorded as uncertified.
- Tate's thesis (§§2.2, 2.3, 3.3, 4.1, 4.3), cited in 4.1–4.3: the only copy at hand is on a third party's course page, which is not a legal place to read it.
- Artin, *Algebraic Numbers and Algebraic Functions* (Chapters 1, 12), cited in 0.1, 1.4, 1.6: paywalled.
- The sampled targets 0.1, 0.4, 1.4, 1.6, 2.2, 2.5, 3.3, 3.4, 3.5, 4.1 and 4.3 cite only these works, so none of their locators was checked against a text; 1.1, 1.5, 2.1 and 2.3 carry no source locator.

## Source issues

- none

## For the human reviewers

- Not tested: Cassels, "Global fields", has the largest share of the locators (14 of 37) and Weil, *Basic Number Theory*, 13. Neither text nor Cassels's table of contents could be read legally, so wording and arrangement were not compared with either.
- Licence, as a fact: the pull request description states that all 37 locators were written from memory and are unverified; `sources.toml` records only Weil, as uncertified.
- Ownership, as a fact: after this merges, function-field adeles and ideles have two carriers, those of AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 and ArithmeticGaloisDuality §R02.3.2 and this roadmap's `AdeleRing`; README §§2.3–2.4 compare them and Scope and ownership leaves any redefinition to those roadmaps.

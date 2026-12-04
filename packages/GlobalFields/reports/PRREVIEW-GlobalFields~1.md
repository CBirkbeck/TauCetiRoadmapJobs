# Review of GlobalFields (pull request #3571 at 4b3daf4)

**Verdict:** needs changes

**Summary.** I checked the mathematics by computation and found it sound: every headline statement and nearly every Check. Two findings remain. The S-unit theorem is one of the results the Summary says the roadmap proves, and it can be stated in a few lines at the pins, but `Suggested.lean` leaves it out (R01). Two Checks of Layer 3 get the behaviour of units at infinity wrong: the period of the unit circle of `ℚ(√2)`, and the divisor of `(t² + 1)^k` (R02). There are five small corrections and four format notes, none blocking. No cited source could be read legally, so the locators and the comparison of wording and arrangement with the sources are left to the human reviewers.

## R01 (P2) — The S-unit theorem is a headline that can be stated at the pins, and `Suggested.lean` omits it

The Summary lists the theorem that `O_S^×` is finitely generated of rank `|S| − 1` (§3.5) among the results the roadmap proves. The acceptance test does not contain it, so the finished roadmap is not tested against it. The module docstring (lines 37–39) leaves it to the README "for want of a short statement at the pins and not for want of a carrier". A short statement does exist. I appended the following to a copy of `Suggested.lean` and elaborated it with `lake env lean`. The only warnings were for `sorry`.

```lean
def sIntegers (S : Finset (Place K)) : Subring K :=
  ⨅ (v : Place K) (_ : v ∉ S), (v.integerSubring).comap (algebraMap K v.Completion)

theorem sUnits_rank (S : Finset (Place K)) (hS : S.Nonempty)
    (harch : ∀ v : Place K, v.IsArchimedean → v ∈ S) :
    Module.Finite ℤ (Additive (sIntegers S)ˣ) ∧
      Module.finrank ℤ (Additive (sIntegers S)ˣ) = S.card - 1 := by
  sorry
```

This needs `[IsGlobalField K]` in scope, as in the Layer 3 section. `Module.finrank` of a ℤ-module with torsion is the rank of its free part, and `S.card - 1` carries no junk value because `S` is nonempty. The smallest repair is to add the ring of `S`-integers and this statement, under whatever names the author prefers (the README already uses `sUnits_rank`), and to remove the S-unit theorem from the docstring's list. The author may also want to state the image of the idele norm (§3.1), which the Summary states as well. In characteristic zero, `Set.range ideleNorm = {t | 0 < t}` elaborates the same way.

## R02 (P2) — Two Checks of Layer 3 compute the action of units at infinity wrongly

A reader uses these Checks to test §§3.4 and 3.5. Both assert something false, and the first contradicts the roadmap's own `ℚ(√2)` Check in §4.3.

The Check for `ℚ(√2)` in §3.4 (lines 1172–1174) says the image of the elements `(e^u, e^(−u))` is compact "only because the unit 1 + √2 identifies u with u + log(1 + √2)". That is wrong in two ways:

- The unit `1 + √2` has norm `(1 + √2)(1 − √2) = −1`. Its second embedding `1 − √2 ≈ −0.414` is negative, so multiplication by it sends `(e^u, e^(−u))` to `(e^(u+log ε), −e^(−u−log ε))`, off the positive line. The positive line is preserved by the totally positive unit `(1 + √2)² = 3 + 2√2`, which shifts `u` by `2 log(1 + √2)`.
- With every finite component `1`, the line maps injectively to `C_K¹`, because a principal idele whose finite components are all `1` is `1`. Its image is therefore a non-closed one-parameter subgroup, not a compact set.

The §4.3 Check (lines 1471–1473) does the computation correctly: four lines, with fundamental domain `0 ≤ u < log(1 + √2)` on two of them. A correct version would read: "`C_K¹` contains the image of (the norm-one part of `ℝ^× × ℝ^×`) `× ∏_v O_v^×`. It is compact because the units `±(1 + √2)^n` act cocompactly on the four lines: `1 + √2` has norm `−1` and changes the sign at the second place, and `(1 + √2)² = 3 + 2√2` shifts `u` by `2 log(1 + √2)` on the positive line."

The Check in §3.5 with `S = {v₀}`, `v₀ = t² + 1` (lines 1226–1227), says the units are `𝔽_3^×` "since c (t² + 1)^k has a pole at infinity for k ≠ 0". For `k < 0`, `ord_∞ (t² + 1)^k = −2k > 0`, which is a zero at infinity. The element lies in `O_S`, but its inverse does not. The repair is to replace the reason with "since `ord_∞ c (t² + 1)^k = −2k ≠ 0` for `k ≠ 0`".

## C01 — The Conventions point to a §4.4 that does not exist

The Conventions (line 136) say "§4.4 gives the factor to the one derived from self-dual additive measures". Layer 4 ends at §4.3, and that factor, `D_K^(1/2)`, is computed there. Replace "§4.4" with "§4.3".

## C02 — §2.3 says its four comparisons are all isomorphisms of restricted products, but the fourth is not

Line 854 says "All four are instances of one statement", namely the isomorphism of restricted products induced by a bijection of indices. The fourth bullet compares the repartition ring `A_K` with `𝔸_K`. That map is an injection with dense image, induced factorwise by `K → K_v`, not an isomorphism. Write "The first three", and add that the fourth is the functoriality of restricted products.

## C03 — Lean and the README use different names for the same statements

Because of this, a prose statement cannot be matched to its formal one, and the docstring's sentence "Names are the README's, without the prefixes …" (lines 17–18) is untrue for these pairs:

| README | `Suggested.lean` |
| --- | --- |
| §1.3 `NumberField.isGlobalField` | `isGlobalField_of_numberField` |
| §1.3 `TauCeti.IsFunctionField.isGlobalField` | `isGlobalField_of_isFunctionField` |
| §1.5 `placeEquivNumberField` | `exists_placeEquivNumberField` |
| §1.5 `placeEquivFunctionField` | `exists_placeEquivFunctionField` |
| §2.3 `adeleRingEquivNumberField` | `exists_adeleRingEquivNumberField` |
| §3.1 `ideleNorm_algebraMap` | `ideleNorm_principalIdele` |
| §3.2 `discreteTopology_algebraMap_range` | `discreteTopology_range_diagonal` |
| §3.2 `compactSpace_quotient` | `exists_isCompact_forall_exists_sub_diagonal_mem` |
| §3.4 `IdeleClassGroup.compactSpace_normOne` | `exists_isCompact_forall_normOne_exists_principalIdele_mul_mem` |

In all, 28 declarations of the Lean file do not occur in the README. Either use one name for each statement, or list the correspondences in the docstring. The `exists_…` forms are a reasonable choice where the README names an equivalence.

## C04 — Two Checks overlook the empty family

By the roadmap's own bullet in §1.1, the empty family is a product formula family on every field.

- §1.1, lines 443–445: "ℚ with the 2-adic place left out carries no product formula family supported on the remaining places". The empty family is supported on them. The argument given assumes that the real place is a member. Say "no product formula family whose members are all the remaining places".
- §3.6, line 1275: "The empty family … has no c". For an empty index type the clause with `c` holds vacuously for every `c > 0`. What fails is that `i ↦ mk (v i)` maps onto `Field.Place K`. Say that.

## C05 — `adeleRing_selfDual` states only a bijection, though the homeomorphism can be stated

The README's headline in §4.1 is that `a ↦ ψ(a ·)` is an isomorphism of topological groups, and Tate's thesis consumes it in that form. The Lean statement (lines 384–389) gives the bijection onto continuous characters, together with the annihilator. The topological form elaborates at the pins:

```lean
∃ e : Multiplicative (AdeleRing K) ≃ₜ* PontryaginDual (Multiplicative (AdeleRing K)),
  ∀ a x : AdeleRing K, e (Multiplicative.ofAdd a) (Multiplicative.ofAdd x) = ψ (a * x)
```

It would be better stated in that form, beside the annihilator clause.

## N01 — The README puts in code font several names of its own that `Suggested.lean` does not declare

Examples are `IsGlobalField.charZero_iff` and `isGlobalField_iff_exists_isLocallyCompact` (§1.2), `completionTensorHom` and `normAbs_eq_normAbs_norm` (§0.4), `AbsoluteValue.rpow_inv_of_natCast` (§0.3), `sUnits_rank` (§3.5), `selfDualMeasure` (§4.2) and `measure_normOne` (§4.3). Either write them as proposed names in prose or declare them.

## N02 — `exists_placeEquivFunctionField` builds an instance with `haveI` inside its statement

The `haveI` is at line 211. An `[IsGlobalField K]` binder does the same job, and since the class is a `Prop` it creates no diamond.

## N03 — `placeSetoid` restates Mathlib's `AbsoluteValue.instSetoid` on a subtype

Mathlib's `AbsoluteValue.instSetoid` (`Mathlib/Analysis/AbsoluteValue/Equivalence.lean`) is already equivalence by `IsEquiv`. Its `Setoid.comap Subtype.val` on the nontrivial absolute values would serve.

## N04 — Two references are never cited

Ramakrishnan–Valenza and Stichtenoth appear in the References, but no locator in the text cites either of them.

## Questions for the author

- The pull request description says that every locator was written from memory and is unverified. Which, if any, have been checked against a copy since? I could not read any of the cited texts (see below).
- §3.6 cites Artin and Whaples 1946 for the uniqueness of the product formula. Which statement of that note is meant? Its relation to the route, which goes through the `S`-unit theorem, is not stated, and the note could not be read.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.1 places, `Place.mk` | `|·|^(1/2)`, `|·|²` on ℚ; 2- vs 3-adic; finite field | `|1+1|² = 4 > 2`; `|2|_2 = 1/2`, `|2|_3 = 1`; `x^(q−1)=1` forces trivial | holds | none |
| 0.2 `Place.denseRange_pi` | ℚ at ∞ and 5, targets 0, 1; two equivalent values | `x = 1/26`: `0.0385 < 0.04`, `|−25/26|_5 = 1/25`; `|x|<1/2 ∧ |x−1|<1/4` impossible | holds, injectivity needed | none |
| 0.3 `normAbs` direction | `p` on `ℚ_p`; Mathlib `distribHaarChar_mul` at pin | `μ(g•s) = Δ(g)μ(s)`; `μ(pℤ_p) = 1/p` ⇒ `‖p‖ = 1/p` | holds | none |
| 0.3 values | complex place of ℚ(i); inert 3; `𝔽_3(t)` | `‖1+i‖ = 2`, `‖2‖ = 4 > 1+1`; `‖3‖ = 1/9` not `1/3`; `‖t²+1‖ = 1/9`, `‖t‖_∞ = 3` | holds | none |
| 0.3 `isLocallyCompact_iff` | `ord_t` on ℚ(t); `ℚ_p(p^(1/p^∞))` | residue field ℚ infinite; value group `ℤ[1/p]` not discrete; both fail Axiom 2 | holds | none |
| 0.3 `normAbs_eq_rpow`, x = 0 | `c > 0` | `0 = 0^c` | holds | none |
| 0.4 places in extensions | ℚ(i) at 5, 3, 2, ∞; `𝔽_2(s)/𝔽_2(t)` | `(1/5)·1 = ‖5‖_5`; `‖3‖_w = 1/9`; `P(s)² = P(t)`, `e=2,f=1`, sum 2 | holds | none |
| 1.1 product formula Checks | −12/5; `3/(1+i)`; `(t²+1)/t` | `(12/5)(1/4)(1/3)5 = 1`; `(9/2)·2·(1/9) = 1`; `3·(1/9)·3 = 1`; wrong exponents give 3 | holds | C04 wording |
| 1.2 `IsGlobalField` | finite field; ℂ(t); ℚ(t) | no nontrivial values; `(t−1)²/t` orders `2−1−1 = 0`, residue fields ℂ, ℚ infinite | holds, Axiom 2 needed | none |
| 1.3 number/function fields global | `𝔽_3(t)` places | `(9−3)/2 = 3` quadratics; `t²+1`, `t²+t−1`, `t²−t−1` have no roots mod 3 | holds | none |
| 1.4 characterization | ℚ(i) with 𝔮 above 3; ℚ | `|3|_𝔮 = 1/3 = 9^(−1/2)` ⇒ `κ = 2`; `2⌊A⌋+1` integers vs `M·A` | holds | none |
| 1.5 `exists_placeEquivFunctionField` | `𝔽_9(t)` over `𝔽_3` and `𝔽_9` | place `t`: `3² = 9¹` | holds | N02 |
| 1.6 permanence, inseparable | `𝔽_2(s)`; subfield `𝔽_3 ⊂ 𝔽_3(t)` | `Σ n_w = 2 = [L:K]`; infinite index excluded by `FiniteDimensional` | holds | none |
| 2.1 local fields | ℚ(i) at `2+i`; `𝔽_3(t)` at `t²+1` | `K_v = ℚ_5`; `𝔽_9((π))`, `q_v = 9` | holds | none |
| 2.2 adele ring | `π_v O_v` at all places; `ℤ_3 + 3ℤ_3[i]` | `(1)_v` excluded; index 3 subring, same ring | holds | none |
| 2.4 units topology | `a⁽ⁿ⁾ = p_n` at `p_n` | `a⁽ⁿ⁾ → 1` in `𝔸_ℚ`; `1/p_n ∉ ℤ_(p_n)` so inverses diverge | holds | none |
| 3.1 idele norm, product formula | principal 2; `1+i` at ∞; `[0,1)×∏ℤ_p` | `2·(1/2) = 1`; `|1+i|² = 2`; image box mass `2·(1/2) = 1` | holds | C03 names |
| 3.1 closedness of `𝕀¹` | `P(a) > 1` case | factor `≤ 1/q_v < 1/(2c)` outside `S` forces `P(b) < 1` | holds | none |
| 3.2 discreteness, compactness | `1/2` at 2 in `𝔸_ℚ`; `1/t` in `𝔸_(𝔽_3(t))` | `a + 1/2 = (1/2, 1, 1/2, …)`; `−1/t ∈ 𝔪_∞` | holds | none |
| 3.3 Minkowski | ℚ; `𝔽_3(t)` with `a = t` at `t` | `μ(T) = 1/2`, `C = 2`; `C = 1/3`, `|a| = 1/3` gives no `x` | holds | none |
| 3.3 strong approximation | ℚ away from ∞, away from 3 | `5/2`: `2 ∈ 2ℤ_2`, `3/2 ∈ 3ℤ_3`; `116/81 − √2 = 0.0179` | holds | none |
| 3.4 compactness of `C_K¹` | ℚ; `𝔽_3(t)`; ℚ(√2) | `∏ℤ_p^×`; `h = 1`; `σ₂(1+√2) = −0.414`, period `2 log(1+√2)` | statement holds; Check false | R02 |
| 3.5 class groups | `ℤ[√−5]`; `S = {t²+1}`; `y² = x³−x` over `𝔽_3` | `Cl = 2`, `𝔭² = (2)`; `h·deg = 2`; `#E(𝔽_3) = 4` | holds | R02 (units) |
| 3.5 `finite_classGroup` | `A = ℤ_(p)`, `A = K` | `S_A` infinite, `Cl = 0`; field, `Cl = 0` | holds | none |
| 3.5 S-units | `ℤ[1/6]`; `𝔽_3[t,1/t]` | rank `2 = 3−1`; rank `1` | holds; Lean absent | R01 |
| 3.6 uniqueness | ℚ, `x = ℓ`; second ℚ(i) family; empty family | `ρ_ℓ = ρ_∞`; `c = 1/2`; c-clause vacuous, map not onto | holds | C04 |
| 4.1 self-duality, conductors | ℚ `ψ(2·)`; ℚ(i); `𝔽_3(t)`, `dt` | `d_2 = 1`; `d = 2`; `d_∞ = −2 = 2g−2`; `ψ_∞(1/2) = −1` | holds | C05 |
| 4.2 additive measures, `D_K` | ℚ(i); `𝔽_3(t)`; ℚ `ψ(2·)` | vol 2, `D = 4`; `1/3`, `D = 3^(−2)`; `2·(1/2) = 1`; Minkowski `4/π` | holds | none |
| 4.3 multiplicative measures | ℚ, ℚ(i), ℚ(√2), `𝔽_3(t)`, `y²=x³−x` | `2·1·1/2 = 1`; `2π/4`; `4 log ε/2`; `1/2`; `4/2` | holds | none |
| Conventions measures | complex annulus `1 ≤ |z| ≤ e` | `2 dr dθ/r`: mass `4π` | holds | C01 pointer |
| 2.3 repartitions | `Σ t^(n!)` at `t` | lacunary series, not rational, so not in image | holds | C02 |

- Downstream use: self-duality of `𝔸_K` with the self-dual measure (Tate's thesis), 9 clauses: global field → §1.2 `IsGlobalField`; `𝔸_K` with topology → §2.2 `AdeleRing`, Mathlib `RestrictedProduct`; `K ⊂ 𝔸_K` → §2.2 `diagonal`; ψ → Mathlib `AddChar`, `Circle`; dual → Mathlib `PontryaginDual` via `Multiplicative`; topological iso → §4.1 (statable, probed, C05); `K^⊥ = K` → §4.1 `adeleRing_selfDual`; self-dual and quotient measures → §4.2, LocallyCompactAbelianGroups §§4.1–4.4, AnalyticNumberTheoryPartII §5.3k; volume 1 → §4.2.
- Downstream use: compactness of `C_K¹` and `C_K/C_K¹` (explicit formula, class field theory), 8 clauses: ideles with units topology → §2.4 `IdeleGroup`, Mathlib `Units`; `K^×` → `principalIdele`; `C_K` → Mathlib quotient group; norm → §3.1 `ideleNorm`, `ideleNorm_mul` (the norm-one subgroup can be built from these two alone; checked by elaboration); descent → `ideleNorm_principalIdele`; compactness → §3.4; image of the norm → §3.1 with FunctionFieldArithmetic §0.2; splitting → §3.4.
- Source locators checked against a text: 0 of 37 (no legal copy readable; see below).
- Library declarations at the pins: 15 opened in Mathlib (8 files: `DistribChar.lean`, `AbsoluteValue/Equivalence.lean`, `GelfandMazur.lean`, `Valued/LocallyCompact.lean`, `Height/Basic.lean`, `NumberField/AdeleRing.lean`, `RestrictedProduct/Units.lean`, `Completion/FinitePlace.lean`) and 12 more located by name; 33 Tau Ceti declarations opened in 26 files, all present under the names the README gives.
- Cross-roadmap citations resolved on main: 47 sections and 5 named units (AlgebraicCurves 15 sections, ArithmeticGaloisDuality §R02.3.2, AutomorphicLFunctionsAndLocalFactors §§AL.0.3.1, AL.0.6.1, FunctionFieldArithmetic §0.2, AnalyticNumberTheoryPartII §§5.3f–5.3k, AdelicAlgebraicGroups §§0.1, 0.3, 0.4 with five named units, LocallyCompactAbelianGroups 7 sections, VonNeumannAlgebras V11.DoubleDualEmbedding, HeightsAndUnits 4.2, NumberFieldArithmetic 5.1, HeightsRationalPointsAndObstructions §0.9, GlobalNumberFields Layers 0, 1, 4, 5, 6, 8, RestrictedProducts Layers 0–2); none missing.
- Dependency check: `depcheck: 22 roadmaps, 103 edges, 0 problem(s)`; every supplier is on main or earlier in the merge order; no change outside the folder.
- Elaboration: `lake env lean Suggested.lean` gives 33 `sorry` warnings and nothing else. I compared the elaborated types of all 53 declarations with the README: no binder is lost, and the 13 flagged by the signature scan carry `[IsGlobalField K]` as an instance argument.
- One-tactic probe: `Place.normAbs_mul` does not close with `simp`, nor with `split_ifs` and `simp_all`. No declaration restates a definition or mirrors a Check.
- Overlap check: I read GlobalNumberFields (main and the open revision), AdelicAlgebraicGroups, ArithmeticGaloisDuality, HermitianFormsAndLattices and AlgebraicCurves, plus AutomorphicLFunctionsAndLocalFactors §AL.0.6.1. Shared objects and their owners: number-field adeles and ideles and their theorems belong to GlobalNumberFields (compared here); number-field adelic measures and the idele Haar character to AdelicAlgebraicGroups §0.4 (compared); function-field places and Riemann–Roch to AlgebraicCurves (consumed); `J_F`, `C_F` and the degree to ArithmeticGaloisDuality §R02.3.2 (compared); curve adeles and their volume to AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 (compared). The carrier for a general global field has no other owner. HermitianFormsAndLattices shares nothing.
- Source independence: 0 passages compared, because no text of the 6 cited works could be read. The largest share is Cassels, "Global fields", with 14 of 37 locators (Weil 13). The contents were not compared with Cassels because its table of contents could not be read legally.
- Research link: Layers 3–4 are the adelic inputs of Tate's thesis (Tate 1950) and of Weil's *Basic Number Theory* (Weil 1974) for every global field. The README's Downstream consumers names the explicit formula and function-field class field theory as users. This rests on the README.

## Not verifiable

- Artin and Whaples 1945, *Bull. Amer. Math. Soc.* 51 (§1; §§2–3, Theorems 2, 3; §3). It is cited in 0.2, 1.4 and 3.6. The AMS refused access (HTTP 403) and Project Euclid refused it too (bot block).
- Artin and Whaples 1946, *Bull. Amer. Math. Soc.* 52, cited in 3.6. Same hosts; the DOI was not found.
- Cassels, "Global fields" (Cassels–Fröhlich, Ch. II), §§1–18, cited in 0.1–0.4, 1.6, 2.2–2.5, 3.1–3.5 and 4.1. It is published by Academic Press, and no legal open copy exists.
- Weil, *Basic Number Theory*, Chapters I, III, IV, VII, cited in 0.3, 0.4, 2.2–2.5, 3.1–3.5, 4.1–4.3. It is Springer and paywalled (recorded as uncertified elsewhere on the board).
- Tate's thesis (Cassels–Fröhlich, Ch. XV), §§2.2, 2.3, 3.3, 4.1, 4.3, cited in 4.1–4.3. It is paywalled.
- Artin, *Algebraic Numbers and Algebraic Functions*, Chapters 1, 12, cited in 0.1, 1.4, 1.6. It is paywalled.
- The sampled targets 0.1, 0.2, 0.3, 1.2, 1.3, 1.4, 2.1, 2.4, 3.1, 3.2, 3.4, 3.6, 4.1, 4.2 and 4.3 cite only these works, so none of their locators was checked against a text.

Automatic checks set aside as false positives: five instances whose body is `sorry` are flagged as sorry'd data, but they are instances of `Prop`-valued classes (`LocallyCompactSpace`, `Countable`, `IsGlobalField`, a `Fact`) and carry no data. Four README names flagged as undeclared own names (`TauCeti.Place.finiteDimensional_residueField`, `TauCeti.Place.exists_forall_mem_ord_sub_eq`, `TauCeti.Place.restrict_bijective_of_isPurelyInseparable`, `TauCeti.Place.sum_ramificationIdx_mul_relativeDegree_eq_finrank_of_isFunctionField`) are Tau Ceti declarations present at the pin.

## Source issues

- none

## For the human reviewers

- Not tested: Cassels, "Global fields", has the largest share of the locators (14 of 37), and Weil, *Basic Number Theory*, has 13. Neither text nor Cassels's table of contents could be read legally, so wording and arrangement were not compared against either.
- Ownership, as a fact: after this merges, function-field adeles and ideles have two carriers. One is AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 together with ArithmeticGaloisDuality §R02.3.2; the other is this roadmap's `AdeleRing`. README §§2.3–2.4 compare them, and Scope and ownership (lines 1545–1556) leaves any redefinition to those roadmaps.

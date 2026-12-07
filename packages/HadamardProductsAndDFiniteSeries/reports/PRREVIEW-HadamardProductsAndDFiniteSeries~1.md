# Review of HadamardProductsAndDFiniteSeries (pull request #4334 at a252ab1)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or proof route was found false. Every identity in the Checks that was recomputed agrees, the degenerate cases (order 0, empty variable set, characteristic 2 and 3, the junk inverse, a non-domain coefficient algebra) hold, the Weierstrass route for the diagonal theorem was followed step by step, and `Suggested.lean` elaborates at the pins with 45 `sorry` warnings and no error. There are two small corrections and one format note, none blocking. Left for a human: of the six cited books only Flajolet–Sedgewick could be read legally, so the 31 locators into Stanley's Volume 2 (and those into Volume 1, Lando, Melczer and Kauers–Paule) are not checked against the text.

## C01 — About fifteen sorried statements of `Suggested.lean`, and the six proved ones, ask an implementer for nothing

The module docstring and the README's overview call all 51 theorems "headlines", but the Layer 1 statements are coefficient comparisons (the README's own proof route for 1.1 says so), so a reader cannot tell the roadmap's acceptance test from its API list. On a scratch copy, `hadamard_assoc`, `monomial_hadamard` and `mk_natCast_hadamard` close with `ext n` followed by one `simp` call; `hadamard_comm`, `mk_one_hadamard`, `one_hadamard`, `mk_pow_hadamard`, `map_hadamard`, `diagonal_one`, `isRational_coe`, `IsRational.add/neg/mul` in several variables and `isDFinite_of_charP` are of the same kind, and `coeff_hadamard`, `hadamardBilin_apply`, `coeff_diagonal`, `diagonalLinearMap_apply`, `diagonal_powerSeries` and `mem_dfiniteSubalgebra` are proved by `rfl`, `Iff.rfl` or `simp`.

The smallest repair: say in the docstring which declarations are the headline theorems (2.1 shifts, 2.2, 3.1, 4.1, 4.2, 5.1, 5.2 orders, 6.1–6.3) and mark the rest as sanity statements of the definitions; or keep those in the README only, where they already stand as API bullets.

## C02 — The route of 4.1 writes a "`K`-combination" after it has passed to the algebraic closure `L`

In the proof route of 4.1 (line 365) the partial-fraction step takes a root `β ≠ 0` of the denominator in `L` and then decomposes `f` into "a `K`-combination of the series `(1 − β⁻¹X)^{−j−1}`". The coefficients of that combination lie in `L`, not `K` (for `f = (1 − 2X²)⁻¹` over `ℚ` they are `1/2` at `β = ±1/√2`, but for `(1 − X − X²)⁻¹` they are `φ/√5` and `−ψ/√5`, with `φ, ψ = (1 ± √5)/2`). Write "`L`-combination".

## N01 — `Suggested.lean` opens with `module` and fourteen `public import Mathlib.<submodule>` lines instead of the single `import Mathlib`

The house form is one line `import Mathlib` followed by the individual `TauCeti.*` modules (the three named here exist at the pin and are used). The file elaborates as it stands; replacing lines 1–16 by `import Mathlib` and dropping `@[expose] public section` brings it into the form the repository's other roadmaps use.

## Questions for the author

- The printed page of Stanley, Volume 1, 2nd ed.: this README puts §4.2, Proposition 4.2.5 on p. 471, while ClassicalArithmeticCompletion §2.26 cites §4.1 of the same edition at p. 535. Both cannot be printed pages of one printing. Which did you read from the book? I could not open a legal copy.
- The proof route of 4.2 says Stanley "remarks that it holds over every field". Is that remark at Theorem 6.3.3 of the 2024 edition, and with which locator? The README gives none for the remark, and I could not read the text.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Hadamard product | `(1−X)⁻² ⊙ (1−X)⁻²`; `1 ⊙ f`; `7X³ ⊙ exp` | coefficients `(n+1)²` = those of `(1+X)/(1−X)³` through `X¹³`; `C(f₀)`; `(7/6)X³` | agree | none |
| 1.1 Euler operator, CommSemiring | `n = 0` and `n+1` | both sides `n·aₙ` at `Xⁿ`, `0` at `X⁰`; probe closes by `ext n; cases n; simp` | true | C01 |
| 1.2 diagonal | `σ` empty; `σ = Unit`; `x`, `xy` | empty: `c·mk 1`, so `diagonal 1 ≠ 1`; Unit: `f`; `diag x = 0`, `diag xy = X` | `Nonempty σ` needed and present | none |
| 2.1 arbitrary denominators | `(1−X)⁻¹` with `Q = X − X²`; `Q = 0` | reduces to `Q₀ = 1−X`, `P = 1`; `Q = 0` admits every series | iff holds both ways | none |
| 2.1 shifts | `(1−2X)⁻¹`; `X²`; `exp ℚ` | span dim 1; dim 3 (`Q = 1`); any dependence gives a recurrence, hence rationality, so independent | agree | none |
| 2.2 rational ⊙ rational | Fibonacci squares | `0,1,1,4,9,25,64,…` = `X(1−X)/(1−2X−2X²+X³)` through `X¹³` | agree | none |
| 2.3 several variables | `F` with zero constant term; unit `F` | `F⁻¹ = 0`, rational with `Q = 1, P = 0`; unit: `P F⁻¹ = Q`, `P ≠ 0` | true with junk value | none |
| 3.1 algebraic closure | `a = 0`; `g(0) = 0`; `h = 0`; Catalan, Motzkin | `rescale 0 g` constant; `g⁻¹ = 0`; `g.subst 0` constant; `1/C = 1 − XC`; Motzkin `1,1,2,4,9,21,51` = `C(X²/(1−X)²)/(1−X)` | agree | none |
| 4.1 binomial identity | `m = 2, a = 3, g = C`; `m = 0` | `2·C(n+2,2)3ⁿCₙ` = coefficients of `(X²C(3X))″` through `X¹¹`; `m = 0` is rescaling | agree | none |
| 4.1 rational ⊙ algebraic | `(1−X)⁻² ⊙ C` | `(n+1)Cₙ` = coefficients of `(XC)′` | agree | C02 |
| 4.2 diagonal theorem | `(1−x−y)⁻¹`; `(1−x−y−xy)⁻¹`; char 2, 3; `y ∣ Q` | `B²(1−4X) = 1`; Delannoy `1,3,13,63,321`, `y²(1−6X+X²) = 1`; mod 2 `B = 1`; mod 3 `(1−X)B² = 1` | agree; route's induction on `j` and three division facts rechecked | none |
| 5.1 `IsPRecursive`, equivalence | `q = 0`; `n!`; `√2ⁿ` over `ℚ ⊂ ℝ`; char `p` | `q_r ≠ 0` excludes `q = 0`; `X²y″+(3X−1)y′+y` vanishes; `2n²−2n−2(n+1)(n+2)+8n+4 = 0`; `Xᵖ − X` vanishes on `ℕ` | agree | none |
| 5.1 products, shifts, tails, sums | `Cₙ²`; `Cₙ₊₁`; harmonic numbers; indicator of `2ⁿ` | `(n+2)²a(n+1) = (4n+2)²a(n)`; `(n+3)b(n+1) = (4n+6)b(n)`; harmonic relation sums to `0`; zeros on `513..1023` | agree | none |
| 5.2 orders `r+s`, `rs` | `r = 0`; `eˣ + e²ˣ`; `eˣ/(1−X)` | `r = 0` forces `f = 0` (image of `p₀` is `Xᵐ`·unit, also for non-domain `K`); `y″−3y′+2y = 0`; `(1−X)y′ = (2−X)y` | bounds hold at the edge | none |
| 5.2 characteristic `p` | `p = 3, n = 4` | `5·6·7 = 210 = 3·70`; `(n+1).ascFactorial p` divisible by `p!` | agree | none |
| 6.1 Hadamard closure | `exp ⊙ exp` | `(n+1)n a₍ₙ₊₁₎ + (n+1)a₍ₙ₊₁₎ − aₙ = (n+1)²a₍ₙ₊₁₎ − aₙ = 0` | agree | none |
| 6.2 algebraic ⇒ D-finite, order bound | `natDegree P = 0`; degree 1; Catalan | degree 0: hypothesis `aeval f P = 0` impossible; degree 1: `f` rational, order ≤ 1; Catalan: `(n+1)[(n+2)C₍ₙ₊₁₎ − (4n+2)Cₙ] = 0`, `C′/C = s/(2X(1−4X)) − 1/(2X)` | agree; bound attained | none |
| 6.3 algebraic substitution | `exp(X/(1−X))`; `1/(1−(1−cos X))` | `y′ = y/(1−X)²`; substitution is sec, infinitely many poles | agree | none |

- Source locators checked against the text: 6 of 55 (FS: Hadamard product and sec, p. 748, FS line 37495; Definition B.1, p. 748, FS line 37453; Theorem B.2 and Note B.12, p. 749, FS lines 37500 and 37513). FS states its results over `ℂ`; the README cites it beside Stanley, not for the general-field statements.
- Library declarations opened at the pin: Tau Ceti `PowerSeries.IsDFinite`, `IsDFinite.add/neg/mul`, `isDFinite_polynomial`, `isDFinite_algebraMap`, `isDFinite_exp`, `isDFinite_iff_exists_smul_iterate_mem_span` (`TauCeti/RingTheory/PowerSeries/DFinite.lean`), `PowerSeries.smul_derivative_mem` (`.../Derivative.lean`), `Submodule.exists_smul_mem_of_forall_exists_smul_mem` (`TauCeti/Algebra/Module/Torsion/Basic.lean`); Mathlib Weierstrass declarations (`Mathlib/RingTheory/PowerSeries/WeierstrassPreparation.lean`), `PowerSeries.toMvPowerSeries` (`Mathlib/RingTheory/MvPowerSeries/Equiv.lean`), `linearIndependent_le_span'`, `Nat.factorial_dvd_ascFactorial`, `PowerSeries.derivative_subst`. All 60 `#check` lines of the file elaborate.
- The pinned Tau Ceti has no P-recursive predicate, no Hadamard product of power series and no diagonal (searched `TauCeti/RingTheory/PowerSeries/` by object); Mathlib has none of the three for power series.
- Cross-roadmap citations resolved on main: ClassicalArithmeticCompletion §§2.26, 2.34, 2.59, 2.67, 2.68; DiophantineApproximationAndTranscendence §5.1; DiophantineApproximationAndTranscendencePartII §§0.4, 4.1. §2.26 states the predicate, the subring, the inverse and the linear-generation characterisation as cited, and its `Suggested.lean` has the predicate copied here word for word.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HadamardProductsAndDFiniteSeries/Suggested.lean`, 45 `sorry` warnings, no error, no `set_option`, no sorried definition. Every declaration's binders were compared with its README statement; none lost a section variable and nothing changed.
- Downstream use: diagonal theorem (4.2), 4 clauses: field `K` → Mathlib; `F` in two variables rational → 2.3 `MvPowerSeries.IsRational`; diagonal → 1.2 `MvPowerSeries.diagonal`; algebraic over `K[X]` → Mathlib `IsAlgebraic` with `PowerSeries.algebraPolynomial`.
- Downstream use: Hadamard closure of D-finite series (6.1), 3 clauses: field `k`, commutative `k`-algebra `K` → Mathlib; D-finite over `k` → Tau Ceti `PowerSeries.IsDFinite`; Hadamard product → 1.1. Algebraic ⇒ D-finite (6.2), 2 clauses: `IsAlgebraic K[X] f` → Mathlib; `IsDFinite K f` → Tau Ceti. All three are stated in `Suggested.lean` and elaborate without extra hypotheses.

Overlap check: read HypergeometricTermsAndCreativeTelescoping, FormalLagrangeInversion, SymbolicMethodAndCombinatorialClasses, DiophantineApproximationAndTranscendence, DiophantineApproximationAndTranscendencePartII, ExponentialFormulaAndLabelledStructures; one shared object: the equivalence of D-finiteness with a polynomial recurrence, an API item of DiophantineApproximationAndTranscendence §5.1 for a subfield of `ℂ` and coefficients in it, owned here (5.1) for every field and every commutative algebra, and the README's scope section says how the two differ. HypergeometricTermsAndCreativeTelescoping leaves P-recursive sequences in general and their closure outside its scope; SymbolicMethodAndCombinatorialClasses §2.1 states the recurrence form of a rational series with fixed denominator, not the shift characterisation of 2.1.

Source independence: 5 passages compared with 1 source (FS, pp. 748–749: the definition of the Hadamard product, the closure theorem, integration, algebraic ⇒ holonomic, the sec example), none shared; largest share EC2, 31 of 55 locators; contents compared with EC2: not read (no legal copy of the text or its contents page was found), so parts 1 and 2 were not tested against it.

Research link: the closure theorems are those of holonomic function theory as Flajolet–Sedgewick 2009 (Theorem B.2, p. 749, crediting Stanley and Lipshitz) and Stanley 2024 (Ch. 6) state them; DiophantineApproximationAndTranscendence §5.1 uses the same D-finite series for Siegel's E- and G-functions. Rests on the README's overview and on FS.

## Not verifiable

- EC2 (Stanley, Volume 2, 2nd ed., 2024), all 31 locators: no legal copy found (publisher page only).
- EC1 (Stanley, Volume 1, 2nd ed.), Proposition 4.2.5, p. 471: the copy on the author's MIT page was refused because its address does not show an author's name.
- Me (Melczer 2021), 9 locators: the request to the author's site did not complete.
- La (Lando 2003), 4 locators: publisher page returned an error; no open copy.
- KP (Kauers–Paule 2011), Theorem 6.3, p. 124: paywalled, cited by locator alone.
- The author's lean-COMB repository named under "Prior formalization" was not opened.
- Ownership against the board's packages was checked from the package index only.

Automatic checks set aside as false positives: the list of 36 Lean names "found nowhere" in the pinned libraries; each is one of this roadmap's own declarations and is declared in its `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- **Not tested.** EC2 carries 31 of the README's 55 source locators; neither its text nor its table of contents could be read, so wording and arrangement were compared with Flajolet–Sedgewick only.
- **Licence.** The README's "Prior formalization" section says the Layer 1, 2, 4 and 6 theorems are proved in the author's own `github.com/bjbraams/lean-COMB` (Apache-2.0), `COMB/DFinite/*.lean`; names such as `hadamard`, `hadamardBilin`, `IsRational.hadamard` agree. The repository was not opened.
- **Pin.** The pull request's description reports that Tau Ceti after the pin already has the equivalence of 5.1 (`PowerSeries.isDFinite_iff_pRecursive`) and the integration item of 5.2; at the pin neither exists (searched). Whether 5.1 stays a target when the pin moves is yours.

# Review of HadamardProductsAndDFiniteSeries (pull request #4334 at 8d5c75a)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or proof route was found false. Every identity in the Checks was recomputed and agrees, the degenerate cases hold (order 0, empty variable set, characteristic 2 and 3, the junk inverse, a coefficient algebra that is not a domain), and the Weierstrass route of the diagonal theorem was followed step by step. `Suggested.lean` elaborates at the pins with 27 `sorry` warnings and no error, and none of the 27 closes under a one-tactic probe. The three remarks of the previous review are repaired. There is one small correction and no format note. Left for a human: of the six cited books only Flajolet–Sedgewick could be read legally, so the locators into Stanley's two volumes, Lando, Melczer and Kauers–Paule are not checked against the text.

## C01 — The derivative route of 3.1 cites the inverse item for a division that Mathlib's inverse does not perform

In the proof route of 3.1 (line 331) the step from `P_Y(X, g) · g′ = −P_X(X, g)` to the algebraicity of `g′` reads "dividing in the domain `K⟦X⟧` by an algebraic nonzero element preserves algebraicity (the inverse item)". The inverse item is about Mathlib's `g⁻¹`, which is `0` when the constant coefficient vanishes, and `P_Y(X, g)` need not be a unit: for `g = X √(1 + X)` over `ℚ`, with `P = Y² − X² − X³`, one has `P_Y(X, g) = 2g` with constant coefficient `0`, so `(2g)⁻¹ = 0` and the inverse item gives `0`, not `g′`. An implementer who follows the pointer is stuck in exactly the non-unit case. The claim itself is true, and the argument of the substitution item gives it: `g′` is a root of the nonzero linear polynomial `P_Y(X, g) · Y + P_X(X, g)` with algebraic coefficients, so it is algebraic over the algebraic series and hence over `K[X]` (Mathlib `IsAlgebraic.restrictScalars`). Replacing "(the inverse item)" by that sentence is enough. The route of 6.2 refers back to this step and needs no change.

## Verified sound

The previous review's remarks at this head: the split of `Suggested.lean` into headline theorems, supporting targets and proved API is now stated in the module docstring and in the README's overview ("Its theorems are of three kinds"), and the 24 API statements are proved (repaired); the route of 4.1 now reads "an `L`-combination of the series `(1 − β⁻¹X)^{−j−1}`" (repaired); the file opens with `import Mathlib` and the three Tau Ceti modules (repaired). Its two questions were answered in the text: References now fixes the printing ("Chapter 4 begins on p. 464"), and the remark at Theorem 6.3.3 carries the locator "first paragraph of the proof [EC2, p. 195]"; neither could be checked against the book.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Hadamard product | `(1−X)⁻² ⊙ (1−X)⁻²`; `1 ⊙ exp`; `7X³ ⊙ exp`; `X ⊙ (1+2X+3X²)` | coefficients `(n+1)²` = those of `(1+X)/(1−X)³`; `1`; `(7/6)X³`; `2X` | agree | none |
| 1.1 Euler operator | coefficient at `X⁰` and `Xⁿ⁺¹` | both sides `0` and `(n+1)a₍ₙ₊₁₎`; proved in the file over a commutative semiring | true | none |
| 1.2 diagonal | `σ` empty; `σ = Unit`; `x`; `x y`; `f(xy)` | empty: `c·mk 1`, so `diagonal 1 ≠ 1`; Unit: `f`; `0`; `X`; `f` | `Nonempty σ` needed and present | none |
| 2.1 arbitrary denominators, shifts | `(1−X)⁻¹` with `Q = X−X²`; `Q = 0`; `(1−2X)⁻¹`; `exp ℚ` | reduces to `Q₀ = 1−X`, `P = 1`; `Q = 0` admits all; span dimension 1; a dependence of shifts is a recurrence, so independent | iff holds both ways | none |
| 2.2 rational ⊙ rational | Fibonacci squares | `0,1,1,4,9,25,64` = coefficients of `X(1−X)/((1+X)(1−3X+X²))`; denominator degree `3 ≤ 4` | agree | none |
| 2.3 several variables | `F` not a unit; unit `F`; `f(X i)` with `Q` involving other variables | `F⁻¹ = 0` rational; `P F⁻¹ = Q`, `P ≠ 0`; part of `Q` at a monomial `μ` gives `Q_μ f = P_μ` | true with junk value, any `σ` | none |
| 3.1 closure of algebraic series | `a = 0`; `g(0) = 0`; `h = 0`; Catalan; Motzkin; `g = X√(1+X)` | `rescale 0 g` constant; `g⁻¹ = 0`; constant; `1/C = 1−XC`; `M = C(X²/(1−X)²)/(1−X)`, `X²M²+(X−1)M+1 = 0`; `P_Y(X,g) = 2g` not a unit | statements true; one route pointer imprecise | C01 |
| 4.1 binomial identity | coefficient at `Xⁿ`; `m = 0`; `(1−X)⁻² ⊙ C` | both sides `(n+1)⋯(n+m) aⁿ bₙ = m!·C(m+n,m) aⁿ bₙ`; `m = 0` is rescaling; `(n+1)Cₙ` = coefficients of `(XC)′` | agree over any commutative ring | none |
| 4.1 rational ⊙ algebraic, route | `Q = cXᵏ`; root `β ≠ 0` of multiplicity `m` | `f` polynomial; Bézout gives `f = f₁ + Pv/(X−β)ᵐ`, `f₁` a series with denominator `Q₁`, the second an `L`-combination plus polynomial | route sound | none |
| 4.2 diagonal theorem | `(1−x−y)⁻¹`; `(1−x−y−xy)⁻¹`; char 2, 3; `y ∣ Q` | `(1−4X)B² = 1`; Delannoy `1,3,13,63,321`, `(1−6X+X²)y² = 1`; mod 2 `B = 1`; mod 3 `(1−X)B² = 1`; `R(s,0) = sᴰQ(s,0) ≠ 0` iff `y ∤ Q` | agree | none |
| 4.2 route | coefficient of `s^(d+k)tʲ` in `E·φ(g)`; three division facts | `E` at `s^d tʲ` plus terms with `j′ < j` and `s`-exponent `d+k−m > 0`; `h = R/g`, `h r′ + g v = 1`, `N − rh = g·qh` each by uniqueness of division | induction on `j` and algebraicity of `q(0,t)` hold | none |
| 5.1 `IsPRecursive`, equivalence | `q = 0`; `n!`; `√2ⁿ` over `ℚ ⊂ ℝ`; char `p`; zero ring `K` | excluded by `q_r ≠ 0`; `X²y″+(3X−1)y′+y = 0`; `2n²−2n−2(n+1)(n+2)+8n+4 = 0`; `Xᵖ−X` vanishes on `ℕ`; trivially true | agree | none |
| 5.1 products, shifts, tails, sums | `Cₙ²`; `Cₙ₊₁`; harmonic numbers; backward shift at `m = 0`; indicator of `2ⁿ` | `(n+2)²a(n+1) = (4n+2)²a(n)`; `(n+3)b(n+1) = (4n+6)b(n)`; `1 + 0·Hₙ₊₁ − 1 = 0`; factor `m` kills `m = 0`; zeros on `513..1023` then `1` | agree; module route needs no torsion-freeness beyond the rank bound | none |
| 5.2 orders `r+s`, `rs` | `r = 0`; `eˣ + e²ˣ`; `eˣ/(1−X)`; `K` not a domain | `p₀` maps to `Xᵐ`·unit, so `f = 0`; `y″−3y′+2y = 0`, `y′/y = (1+2eˣ)/(1+eˣ)` not rational; `(1−X)y′ = (2−X)y`; `K⟦X⟧` still torsion-free over `k[X]` | bounds hold at the edge | none |
| 5.2 characteristic `p`, integration | `p = 3, n = 4`; equation for `f′` shifted | `5·6·7 = 210 = 3·70`; `Fin.cons 0 p` has the same last coefficient | agree; both proved in the file | none |
| 6.1 Hadamard closure | `exp ⊙ exp`; `rescale a` with `a ∉ k` | `(n+1)n a₍ₙ₊₁₎ + (n+1)a₍ₙ₊₁₎ − aₙ = (n+1)²a₍ₙ₊₁₎ − aₙ = 0`; `exp(aX)`, `a` transcendental, not D-finite over `ℚ`, so "`a` in the image of `k`" is needed and stated | agree | none |
| 6.2 algebraic ⇒ D-finite, order bound | `natDegree P = 0`; degree 1; Catalan | hypothesis `aeval f P = 0` impossible; `f` rational, order ≤ 1; `(n+1)[(n+2)C₍ₙ₊₁₎ − (4n+2)Cₙ] = 0`, `C′/C = s/(2X(1−4X)) − 1/(2X)` with `s = √(1−4X)` | agree; bound attained | none |
| 6.3 algebraic substitution | `exp(X/(1−X))`; `1/(1−(1−cos X))`; `g = 0` | `y′ = y/(1−X)²`; sec; constant | agree | none |
| Beyond: algebraic series as diagonals | `f = X/(1−X)`, `P = (1−X)Y − X` | coefficient of `xⁿyⁿ` in `y(1−xy)/(1−x−xy)` is `n − (n−1) = 1` for `n ≥ 1`, `0` at `n = 0` | agrees with `f` | none |

- Source locators checked against the text: 6 of 56 (FS: the Hadamard product and sec, p. 748, FS line 37471 and 37473; Definition B.1, p. 748, FS line 37453; Theorem B.2, p. 749, FS line 37479; Note B.12, p. 749, FS line 37493). FS works over `ℂ`; the README cites it beside Stanley and not for the general-field statements.
- Library declarations opened at the pin: Tau Ceti `PowerSeries.IsDFinite`, `isDFinite_iff_exists_smul_iterate_mem_span`, `isDFinite_polynomial`, `isDFinite_algebraMap`, `isDFinite_exp` (`TauCeti/RingTheory/PowerSeries/DFinite.lean`), `PowerSeries.smul_derivative_mem` (`TauCeti/RingTheory/PowerSeries/Derivative.lean`), `Submodule.exists_smul_mem_of_forall_exists_smul_mem` (`TauCeti/Algebra/Module/Torsion/Basic.lean`); Mathlib `PowerSeries.derivative_subst`, `IsIntegral.isUnit`, the Weierstrass declarations of `Mathlib/RingTheory/PowerSeries/WeierstrassPreparation.lean`. All 60 `#check` lines of the file elaborate.
- Duplication by object at the pins: Tau Ceti has no Hadamard product, diagonal, P-recursive predicate or rationality predicate of power series, and its only statements about `IsAlgebraic K[X] f` are the Ore relation and automaticity over finite fields; Mathlib has none of the owned objects.
- Cross-roadmap citations resolved on main: ClassicalArithmeticCompletion §§2.26, 2.34, 2.59, 2.67, 2.68; DiophantineApproximationAndTranscendence §5.1; DiophantineApproximationAndTranscendencePartII §§0.4, 4.1. §2.26 states the predicate, the subring, the inverse, the rational-function and linear-generation characterisations and the Check on `exp ℚ`, as cited; its `Suggested.lean` has the predicate copied here, under a different namespace.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HadamardProductsAndDFiniteSeries/Suggested.lean`: 27 `sorry` warnings, no error, no `set_option`, no sorried definition, 51 theorems (24 proved). One-tactic probe (`simp`, `ext n; simp`, `rfl`, `infer_instance`, `simp` with the definitions unfolded) on a scratch copy: none of the 27 closes. The elaborated type of every declaration was compared with its README statement: no binder lost, nothing changed.
- Downstream use: diagonal theorem (4.2), 4 clauses: field `K` → Mathlib; `F` in two variables rational → 2.3 `MvPowerSeries.IsRational`; diagonal → 1.2 `MvPowerSeries.diagonal`; algebraic over `K[X]` → Mathlib `IsAlgebraic` with `PowerSeries.algebraPolynomial`.
- Downstream use: Hadamard closure of D-finite series (6.1), 3 clauses: field `k` and commutative `k`-algebra `K` → Mathlib; D-finite over `k` → Tau Ceti `PowerSeries.IsDFinite`; Hadamard product → 1.1. Algebraic ⇒ D-finite with the order bound (6.2), 3 clauses: `IsAlgebraic K[X] f` → Mathlib; `IsDFinite K f` → Tau Ceti; equation of order `≤ P.natDegree` → the family `Fin (n+1) → K[X]` of the Conventions. All three are in `Suggested.lean` and elaborate with no hypothesis beyond the README's.

Overlap check: read HypergeometricTermsAndCreativeTelescoping, FormalLagrangeInversion, SymbolicMethodAndCombinatorialClasses, AnalyticCombinatoricsSingularityAnalysis, TransferMatrixMethod, DiophantineApproximationAndTranscendence, DiophantineApproximationAndTranscendencePartII, ExponentialFormulaAndLabelledStructures; one shared object: the equivalence of D-finiteness with a polynomial recurrence, an API item of DiophantineApproximationAndTranscendence §5.1 for a subfield `k ⊂ ℂ` and coefficients in `k`, owned here (5.1) for every field and every commutative algebra, with the difference stated in the scope section. HypergeometricTermsAndCreativeTelescoping names 5.1 here as the owner of P-recursive sequences in general; SymbolicMethodAndCombinatorialClasses §2.1 treats rational series over a commutative ring and leaves the rationality predicate over a field to ClassicalArithmeticCompletion §2.26; AnalyticCombinatoricsSingularityAnalysis lists analytic Hadamard closure outside its scope. Ownership against the board's packages was checked from the package index only.

Source independence: 6 passages compared with 1 source (FS, pp. 748–749: the definition of the Hadamard product, the P-recurrence remark, the closure theorem against 5.2 integration, 6.1 and 6.3, Note B.12 against the route of 6.2, the sec example), none shared; largest share EC2, 32 of 56 locators; contents compared with EC2: its text and contents page could not be read, but the README's own locators put §6.1 in Layers 1, 3 and 4, §6.3 in Layers 1, 2 and 4, and §6.4 in Layers 5 and 6, which is not a one-to-one map.

Research link: the closure theorems are those of holonomic function theory as Flajolet–Sedgewick 2009 (Theorem B.2, p. 749, crediting Stanley and Lipshitz) and Stanley 2024 (Ch. 6) state them; DiophantineApproximationAndTranscendence §5.1 uses the same D-finite series for Siegel's E- and G-functions. Rests on the README's overview and on FS.

## Not verifiable

- EC2 (Stanley, Volume 2, 2nd ed., 2024), 32 locators, among them the remark at Theorem 6.3.3 that the diagonal theorem holds over every field: no legal copy found (publisher page only).
- EC1 (Stanley, Volume 1, 2nd ed., 2012), Proposition 4.2.5, p. 471: the copy on the author's MIT page was refused because its address does not show an author's name.
- Me (Melczer 2021), 9 locators: the request to the author's site did not complete.
- La (Lando 2003), 4 locators: the publisher's page returned an error; no open copy.
- KP (Kauers–Paule 2011), Theorem 6.3, p. 124: paywalled, cited by locator alone.
- The author's lean-COMB repository named under "Prior formalization" was not opened.
- The description's account of Tau Ceti after the pin was not checked: the review reads the pinned commit only.

Automatic checks set aside as false positives: the list of 36 Lean names "found nowhere" in the pinned libraries; each is one of this roadmap's own declarations and is declared in its `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- **Not tested.** EC2 carries 32 of the README's 56 source locators; neither its text nor its contents page could be read, so wording and arrangement were compared with Flajolet–Sedgewick only.
- **Licence.** The README's "Prior formalization" section says the Layer 1, 2, 4 and 6 theorems are proved in the author's own `github.com/bjbraams/lean-COMB` (Apache-2.0); names such as `hadamard`, `hadamardBilin`, `IsRational.hadamard` agree. The repository was not opened.
- **Pin.** The description reports that Tau Ceti after the pin has the equivalence of 5.1 (`PowerSeries.isDFinite_iff_pRecursive`), the integration item of 5.2 and a file `DFinite/Algebraic.lean`; at the pin none exists. Whether those targets stay when the pin moves is yours.

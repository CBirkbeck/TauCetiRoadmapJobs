# Review of PositivstellensatzAndHilbertSeventeenth (pull request #4776 at c1d51b4)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or route sentence was found false, every degenerate case computed agrees with the stated hypotheses, the suppliers resolve, and `Suggested.lean` elaborates with `sorry` as its only warning. There are four small corrections and two format notes, none blocking. The four books that carry almost every locator (Bochnak–Coste–Roy, Marshall, Prestel–Delzell, Prasolov) could not be read legally, so their theorem numbers and pages are unverified and the wording and arrangement were not compared with them; that is left to the human reviewers.

## C01 — The supplier of Layer 6 is never named, so the dependency cannot be followed from the README

Layer 6, *Scope and ownership* and the last supplier contract cite "the roadmap on multivariate moment problems and Positivstellensätze" (lines 584, 588–589, 611–612, 929, 1049) and never its name. A reader cannot look the supplier up, and the dependency of 6.1 and 6.2 on its §1.1, §1.2 and §3.2 is invisible to anything that reads supplier names; every other supplier is cited by name.

The roadmap is MultivariateMomentProblemsAndPositivstellensatze. At its open head §1.1 defines `IsArchimedeanCone` with the body copied here, §1.2 is the criterion `N − ∑ xᵢ² ∈ Q`, §3.2 is the representation theorem for a set that is a quadratic module or a preprime, and its *Beyond this roadmap* leaves Schmüdgen's theorem to the roadmap that owns the Positivstellensatz, so the two texts agree on ownership. Replace the description by the name in those five places.

## C02 — "They are not targets" reads as if the fifteen proved statements needed no work in Tau Ceti

*Conventions* (lines 80–89) and the module docstring say that fourteen statements proved in `Suggested.lean`, and the bound derived from 5.2, "are not targets". They are proved in the roadmap's namespace, not in the library, and the routes use them: 1.3 needs the extension of a preordering of a ring to an ordering, 3.2 and 3.3 need the API of real ideals. An implementer who takes "not targets" literally leaves them out.

Say instead that they are targets whose proofs are given and are to be moved to Tau Ceti as they stand. Four of them hold by unfolding the definition and ask for nothing (`preorderingClosure_le_iff` closes by one `simp`; `isPreordering_preorderingClosure_iff`, `Ideal.isReal_realRadical` and `Ideal.realRadical_le_iff` are one term each): those would be better as prose API bullets in the README than as declarations of the acceptance test, or marked as sanity checks of the definitions.

## C03 — 7.2 and 7.3 have exact locators in the paper that the README cites "by title"

7.2 and 7.3 give no locator; the References say the paper of Pfister and Scheiderer is "cited by title" and that "no statement here rests on it". The open version of that paper (arXiv:1009.3144v1) states both: Proposition 1.1 (a) is the norm-form step of 7.2 (every nonnegative polynomial is `η² + q ξ²` for a positive definite quadratic `q`; PS10 lines 184–188), §2.1–2.3 are the three cases of 7.2 with the same `h₁`, `h₂` (PS10 lines 253–296), and Proposition 2.4 is 7.3 over `ℝ` (PS10 lines 297–299). The paper attributes the zero case to Pfister's earlier article (its reference [4], PS10 lines 107–110), not to itself.

Cite these at the two targets, "over `ℝ`; the route here is over every ordered real closed field", after checking the numbering of the published version, and drop "no statement here rests on it". The README's routes are written independently (the discriminant of `q − s p₂` in place of the normalization `q = x² + 1`, a real divisibility argument in place of the factorization over `ℂ`), so this is a matter of locators only.

## C04 — The description places 7.1 in Layer 8

The description says "Layer 8 at `R = ℝ` contains statements of NonnegativePolynomialsAndSumsOfSquares: its §2.1 without the degree bounds (7.1)". Section 7.1 is in Layer 7; the README's own scope paragraph has it right ("Section 7.1 and Layer 8 state over ordered real closed fields …"). The text that would be right: "Section 7.1 and Layer 8 at `R = ℝ` contain …".

## N01 — One binder name is used twice in the quartic decomposition

In `Polynomial.exists_quartic_decomposition` the hypothesis `h₂ : ∀ t, 0 ≤ p₂.eval t` and the polynomial `h₂` of the conclusion share a name; it elaborates by shadowing, but the docstring's `h₂` then has two meanings. Rename the hypotheses (`hp₂`, `hp₄`).

## N02 — Two statements carry no locator and do not say that they are derived here

8.2 (Pólya's theorem over Archimedean real closed fields) and the roots statement of 7.1 have no source locator. Both are derived in the README; one clause saying so ("derived here from §4.1 of NonnegativePolynomialsAndSumsOfSquares", "route written here") would tell a reader not to look for a source.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `mem_preorderingClosure_iff` | empty `ι`; `g = (x, 1−x)`; product of two terms | empty: `p = s_∅`; four products; `s s′ ∏_{e∩e′} g² ∏_{eΔe′} g` stays in the set | holds | none |
| 1.1 Checks | `ℤ/3`; `ℤ → ℚ`; `T(−1−x²)` | `−1 = 1²+1²`; image `ℕ ≠ ℚ≥0`; `−1 = g + x²` | true | none |
| 1.2 `exists_le_isOrdering_of_isPreordering` | identity of the route | `−1 = p₁+p₂+p₁p₂+q₁q₂(−ab)` from `(1+p₁)(1+p₂) = q₁q₂ab`; proved in the file | holds | none |
| 1.2 `isOrdering_iff_exists_ringHom` | zero ring; `ℤ`; `{f | f(0) ≥ 0}`; universe | zero ring: neither side; `ℕ` = pullback along `ℤ → ℝ`; support `(x)`; `exists_realClosure` returns `Type u` | holds | none |
| 1.3 formal Positivstellensatz | zero ring; empty families; `g = h = (x)`; `f = g = (x)` | `0+1²+0 = 0`, no ordering; identity ⇔ not semireal; `0 + x² − x² = 0`; ordering at `x = 1`, no identity | holds both ways | none |
| 2.1 general form | `f = (x, −x−1)`; `h = (x²+1)`; infinite `σ`; infinite `ν` with `h_l = x_l − x_{l+1}² − 1` | `x+(−x−1)+1 = 0`; `x²+1−(x²+1) = 0`; reduces to finitely many variables; no real solution, every finite subsystem solvable | holds; `Finite ν` needed | none |
| 2.2 three forms | families `(g,−f),∅,∅`; `(g,−f),(f),∅`; `g,(f),∅`; `m = 0` | `q − fp + 1 = 0`; `q − fp + f^{2m} = 0`; `p + f^{2m} = 0`; `(pf²)f = f² + qf²` | holds | none |
| 3.1 real ideals | unit ideal; `(xy)`; `(x²+1)`; `(x²)` | zero ring formally real (`IsSumNonzeroSq 0` fails); restrict to `x = 0`, `y = 0`; `x²+1² ∈ I`, `1 ∉ I`; `x ∉ I` | holds | none |
| 3.2 `Ideal.mem_realRadical_iff` | `m = 0`; `(x²+y²)`; `(x²)`; closure under sums | `1+s ∈ I` gives unit ideal; `(x,y)`; `(x)`; each term of `(a+a′)^{2n}+(a−a′)^{2n}` has `a^{2m}` or `a′^{2m′}` times a square | holds | none |
| 3.3 real Nullstellensatz | `(x²+y²)`; `(x²+1)`; `ℚ`, `(x²−2)`; infinite `σ` | `(x,y)`; unit ideal; real ideal with empty zero set; `Finite σ` is in the elaborated type | holds | none |
| 4.1 Artin | zero variables; constant; Motzkin identity; infinite `σ` | squares of `R`; `c ≥ 0`; `(x²+y²)²M − [x²y²(x²+y²+1)(x²+y²−2)² + (x²−y²)²] = 0` | holds | none |
| 4.2 subfield form | `K = R`; `ℚ(√2)`, `f = √2`; zero terms | weights are squares; `√2 = √2·1²`, not a sum of squares (conjugation); `f = 0` | holds | none |
| 4.3 Archimedean form | `ℚ`: `x²−2x+3`; `ℝ(t)`: `(x²−t)²−t³` | `(x−1)²+1+1`; `v((x²−t)²) ≤ 2 < 3` so positive on `K`, `−t³` at `√t` | holds; hypothesis needed | none |
| 5.1 `pythagorasNumber` | zero ring; `ℂ`; `ℚ` | `0`; `1`; `4` (`7` needs four) | determined | none |
| 5.2 Pfister | `n = 0`; `a = −1`; `b = 0`; convention | form `⟨1⟩`, sums of squares are squares; weights all `1` (proved); `v = 0`; `1 − 4a₀ = aₙ` at `a₀ = (1−aₙ)/4` | holds | none |
| 5.3 Cassels' lemma | `m = 0`; `ℚ`, `m = 1`, `a = 1, 2`; `ℚ(i)`; characteristic 2; route | square ⇔ `a = 0`; `2 = (ad−bc)²` impossible; explicit two squares; `X²+1 = (X+1)²`; `e(1∓c₁) = ±d₁` solvable as `2 ≠ 0` | holds both ways | none |
| 5.3 lower bound and growth | `n = 0, 1`; `p(F) = ∞`; `ℂ` | `1` not an empty sum; `1+x²` not a square; bound in `ℕ∞`; `p(ℂ(x₁,x₂)) ≤ 2 < 3` | holds | none |
| 6.1 Wörmann | zero variables; empty `K(g)`; `g = (1−x²)`; `g = (x)`; route identities | `ℝ≥0` or `ℝ`; `−1 ∈ T(g)`; `1−x = (1−x)²/2 + (1−x²)/2`; `c−x<0` for `x>c`; `(m−q)(1+q)+(m/2−q)² = m+m²/4−q` | holds | none |
| 6.2 Schmüdgen | `x+2` on `[−1,1]`; `g = (x³)`; `g = ((1−x²)³)` | `(x+1)²/2+1+(1−x²)/2`; degree parity; orders of vanishing `≥2`, `≥3` against `1` | holds; both hypotheses needed | none |
| 7.1 one variable | zero polynomial; positive constant; `(x²+1)(x−1)²`; `−x²` | first alternative; multiplicities `0`; `(x²−x)²+(x−1)²`; negative leading coefficient | holds | none |
| 7.2 quartic decomposition | `p₂ = 0`; `p₂ = l²` (constant and linear `l`); positive definite; no degree bound on `p₃`, `p₄` | `p₃ = 0`; `p₄−g² ≥ 0`; `h₁l₁+h₂l₂ = p₃/2`, `h₁²+h₂² = (p₃²+η²)/(4p₂)`, remainder `ξ²/4`; `s₁ = 1/2` for `t²+1`, `t²+2` | holds as stated | C03 (locator) |
| 7.3 quartics with a zero | `x²y²+y²z²+z²x²`; `x⁴`; `x⁴+y⁴−z⁴`; degrees after rehomogenizing | three monomial squares; `(x²,0,0)`; negative at `(0,0,1)`; `deg lᵢ ≤ 1`, `deg hᵢ, ξ ≤ 2` forced | holds | C03 (locator) |
| 7.4 linear step | `(x²,y²,z²)`; `(x²+y²−z², xy, yz+xz)`; `(x²,y²,xy)`; any characteristic | ranks `15`, `15`, `12` (exact arithmetic); Hilbert series `(1+t)³`, degree-4 part `0` | holds | none |
| 7.5 Hilbert's theorem | `(x²+y²+z²)²`; `7x⁴` over `ℚ`; parameter count | difference of the two sides `0`; `7` not three rational squares; `2+2+1+2+6 = 13`, cone `≤ 14 < 15` | holds | none |
| 8.1 classification | `n = 0, 1`; odd `d`; `(3,6)`, `(4,4)`; counts | both sides hold; left vacuous, right fails at `(3,5)`; Motzkin `1+1−3+1 = 0`; `C(n+1,1) = n+1` | holds | none |
| 8.2 Pólya | `ε = 1/10`, `1/40`; `x²−xy+y²`; `n = 0`; `d = 0`; infinitesimal `ε`; `ℚ` | least `N = 9`, `39`, `3` (computed); vacuous with `N = 1`; `N = 0`; coefficient `≤ −1`; zero at `y = 1/(1+√2)` | holds; hypotheses needed | N02 |
| `IsArchimedeanCone` | body against the supplier's §1.1 at its head | identical: `∀ a, ∃ c : ℝ, algebraMap ℝ A c − a ∈ Q` | same object | C01 |
| Fifteen proved statements | one-tactic reading | `preorderingClosure_le_iff` is one `simp`; three are one term; the others are real proofs | proved | C02 |


Downstream use: Krivine–Stengle (2.1), 6 clauses: ordered real closed `R` → Mathlib `IsRealClosed` with order classes; finite families → `Finite`; `T(f)` → 1.1; monoid and ideal → Mathlib `Submonoid.closure`, `Ideal.span`; points → RealSurfacePeriodIndex §0.5a; ordering → 1.2, 1.3. Stated in `Suggested.lean` and elaborates.

Downstream use: Artin (4.1), 4 clauses: `R` → Mathlib; rational functions → `FractionRing (MvPolynomial σ R)`; sums of squares → `IsSumSq`; ordering making `f` negative → Tau Ceti `Subsemiring.IsPreordering.exists_le_isOrdering_mem`, then §0.5a. Stated and elaborates.

Downstream use: Schmüdgen (6.2), named as awaited by the supplier of Layer 6, 4 clauses: compact `K(g)` → Mathlib `IsCompact` on `σ → ℝ`; `T(g)` → 1.1; Archimedean → 6.1 with the supplier's §1.1, §1.2; representation → its §3.2 (`Q : Set A`, quadratic module or preprime; `T(g)` is both). Stated and elaborates.
- Source locators checked against the text: 3 (Pfister–Scheiderer, Proposition 1.1 (a), §2.1–2.3, Proposition 2.4; PS10 lines 184–188, 253–299); all locators into the four books: 0.
- Library declarations opened at the pin (Mathlib 1b1ccf4, Tau Ceti 2fd255d): 19, among them `Subsemiring.IsOrdering`, `Subsemiring.IsPreordering` (Mathlib/Algebra/Order/Ring/Ordering/Defs.lean), `IsFormallyReal`, `IsRealClosed`, `MvPolynomial.zeroLocus`, `MvPolynomial.vanishingIdeal`, `TauCeti.pfisterForm`, `TauCeti.RealClosure.exists_realClosure`, `RingHom.strictMono_of_isRealClosed`, `Subsemiring.IsPreordering.exists_le_isOrdering_mem`, `isAlgClosed_of_isQuadraticExtension`. No pinned declaration states a target (searched for real radical, real ideal, Pythagoras number, Positivstellensatz, Schmüdgen, Pólya).
- Cross-roadmap citations resolved: 32 (RealSurfacePeriodIndex §0.1, §0.3, §0.5a, §0.6a, §0.7, §0.8, §0.14; K3BlochGroups §5.8; QuadraticFormInvariantsPartII §1.1, §1.4, §2.2, §2.3, §5.1, §5.6, §6.0; QuadraticFormInvariants Layer 1; NonnegativePolynomialsAndSumsOfSquares §1.3, §2.1, §2.2, §3.4, §4.1; the Layer 6 supplier §1.1, §1.2, §3.2, §3.3; UniformQuantifierEliminationForRealClosedFields 4.1, 4.2, 5.2, 6.1–6.4; PadicallyClosedFields Layer 6; Completed/RealAlgebraicGeometry Layer 1). All exist with the cited content.
- Dependency check: `depcheck: 45 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line. It does not see the Layer 6 supplier, which the README does not name (C01); that supplier is an open pull request adding a new roadmap, which is allowed.
- Elaboration: `lake env lean` on `Suggested.lean` gives 26 `sorry` warnings and no error. One-tactic probe (`rfl`, `simp`, `tauto`, `trivial`) on a copy: none of the 26 admitted statements closes. Elaborated types compared with the README for all 46 declarations: no binder lost (`Finite σ` in 3.3 and Layer 6, `IsRealClosed R` without order in 3.3 and 5.2, `Archimedean R` in 8.2 are present).
- Automatic checks: all passed at this head. No change outside the roadmap folder. Pins of the description agree with the manifest.

Overlap check: read MultivariateMomentProblemsAndPositivstellensatze, UniformQuantifierEliminationForRealClosedFields, NonnegativePolynomialsAndSumsOfSquares, RealSurfacePeriodIndex, QuadraticFormInvariantsPartII (on main), and searched RealRootCountingAndIsolation; Schmüdgen's theorem: here (the moment roadmap leaves it out); the Archimedean property and the representation theorem: the moment roadmap; Artin–Lang: RealSurfacePeriodIndex; two squares in one variable and Pólya with a bound over `ℝ`: NonnegativePolynomialsAndSumsOfSquares, with the forms over real closed fields here; the Positivstellensatz and the real Nullstellensatz: here (the elimination roadmap lists them as beyond it). No object has two owners.

Source independence: 6 passages compared with 1 source (Pfister–Scheiderer), none shared (longest common run about 4 words, the case split and the formulas for `h₁`, `h₂` are forced by the mathematics); largest share Bochnak–Coste–Roy, 53 of 82 source mentions, text and contents page not readable; by the section numbers of the README's own locators the layers do not follow its order (its §4.1 is Layer 3, behind §4.2–4.4 in Layers 1–2 because 3.3 uses 2.1; its §6.3 is in Layer 8 behind §6.4 in Layer 5; Layers 6 and 7 rest on other sources): independent as far as could be tested.

Research link: The Positivstellensatz and Schmüdgen's theorem are what the moment-problem literature builds on (Schmüdgen 2017, as the roadmap on multivariate moment problems states in its *Beyond this roadmap*); Pfister's bound and Cassels–Pfister belong to the algebraic theory of quadratic forms. Rests on the README and that roadmap's text.

## Not verifiable

- Bochnak–Coste–Roy 1998: every locator of the sample (1.1, 1.2, 1.3, 2.1, 2.2, 3.2, 4.1, 4.2, 4.3, 5.3, 8.1) and all others; the publisher's page is paywalled and no legal copy was found.
- Marshall 2008 (1.1, 2.2, 6.1 of the sample; Theorem 5.4.4, Theorem 6.1.1, Corollary 6.1.2): the publisher's page refused access; no legal copy found.
- Prestel–Delzell 2001 (1.1, 2.2, 4.2 of the sample; 4.2.9–4.2.12, p. 90): paywalled.
- Prasolov 2004 (7.4 of the sample: proof of Lemma 7.1.10, pp. 256–258; Theorems 7.1.6, 7.1.8, 7.3.4): no legal copy found.
- 8.2 of the sample has no source locator (N02); its supplier section was checked instead.
- Pfister–Scheiderer: only the arXiv version was read; whether the published version keeps the numbering was not checked.
- The description's sentence that every locator of the four books was checked against local copies.

## Source issues

- none

## For the human reviewers

- **Not tested.** Bochnak–Coste–Roy carries 53 of the 82 source mentions; neither its text nor its contents page could be read, so wording and arrangement were compared only through the section numbers in the README's locators.
- **Licence.** The README says most of Layers 2–8 are formalized in the author's own repository lean-POLY (Apache-2.0 per its page); the Lean statements here were not compared with it name by name.
- **Not tested.** Marshall, Prestel–Delzell and Prasolov could not be read either; every page number and theorem number into them rests on the author's statement.

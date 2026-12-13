# Review of PositivstellensatzAndHilbertSeventeenth (pull request #4776 at 99f6ae0)

**Verdict:** accepted

**Summary.** Accepted on a full review of this head: no statement, Check, route step or scope sentence was found false, every supplier section cited exists on main and states what is used, and `Suggested.lean` elaborates with `sorry` as its only warning. The open-access sources added at this head could be read for the first time: all 20 locators into Schweighofer's notes, the 5 into Benoist's survey and the 4 into the paper of Pfister and Scheiderer agree with the texts. There are two small corrections (a locator of 5.2 that supports only the rational function field, and the *Needs:* line of 7.4) and one format note, none blocking. Left to the human reviewers: three of the four books and Scheiderer's preprint could not be read, and several Lean names coincide with the author's own lean-POLY.

## C01 — Prasolov's theorem cited for 5.2 is the case `F = R(x₁, …, xₙ)`, and the citation does not say so

A reader who opens the second locator of 5.2 ("Prasolov, Theorem 7.3.4, p. 275", line 527, and the same locator in the docstring of `exists_sum_pfisterForm_mul_sq_eq_of_isSumSq`) expects the statement for an extension field of transcendence degree at most `n`, and finds it only for the field of rational functions. In the third Russian edition on the author's page, the fourth numbered item of the section on Pfister's theory, which is Theorem 7.3.4 of the English numbering, takes `R` real closed and a nondegenerate form `⟨⟨a₁, …, aₙ⟩⟩` over `R(x₁, …, xₙ)` and concludes that it represents every sum of squares of that field. The first locator carries its qualification ("there for transcendence degree `n`") and Benoist's carries one too ("for `ℝ(x₁, …, xₙ)`"); this one has none.

The smallest change: "Prasolov, Theorem 7.3.4, p. 275, for `F = R(x₁, …, xₙ)`", in the README and in the docstring.

## C02 — The *Needs:* line of 7.4 does not list what its route uses

An implementer of the linear step reads "no other section and no supplier roadmap; Mathlib's linear algebra of forms" (line 779) and then meets a route whose main step is commutative algebra: three ternary forms without a common nonzero zero form a regular sequence, and the quotient by them has Hilbert series `(1 + t)³`. Neither fact is linear algebra, and neither is named with a declaration; the pinned Mathlib has regular sequences (Mathlib/RingTheory/Regular/RegularSequence.lean) and Hilbert's Nullstellensatz (`MvPolynomial.vanishingIdeal_zeroLocus_eq_radical`, Mathlib/RingTheory/Nullstellensatz.lean), but I found there no statement that forms with only the trivial common zero are a regular sequence, and none on the Hilbert series of such a quotient. The statement of 7.4 itself is sound in every characteristic (the degree-4 part of `(1 + t)³` is zero), and the argument in Prasolov's proof that the route cites needs the Nullstellensatz only.

The smallest change: list in the *Needs:* line what the route uses, for example "Mathlib `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical`", and say in the route that the regular-sequence step is proved within 7.4 (from the Nullstellensatz, as in the cited proof), since no library declaration gives it.

## N01 — One Tau Ceti supplier of 5.2 is named by its file only

The *Needs:* line of 5.2 (line 519), the route (line 552) and the entry under *From Tau Ceti* (line 1062) cite "the algebraic closedness of quadratic extensions of real closed fields" by file. The declaration is `TauCeti.RealClosure.isAlgClosed_of_isQuadraticExtension` (TauCeti/FieldTheory/RealClosure/QuadraticExtension.lean); naming it, as the other suppliers are named, lets a reader search for it.

## Questions for the author

- The locator "Prasolov, Theorem 7.1.6, p. 251" in 5.3 stands beside a statement over every semireal field `F`. In the Russian third edition the corresponding theorem (the second of its section on sums of squares) is stated over a field written `R` that the section does not introduce, which I read as `ℝ`; the optical recognition of that edition does not let me tell `ℝ` from `R`, and the English edition could not be read. If the English statement is over `ℝ`, the locator would take "over `ℝ`", as the neighbouring ones do.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `mem_preorderingClosure_iff` | empty `ι`; `g = (x, 1 − x)`; `ℤ/3` | powerset `{∅}`, `p = s_∅`; 4 products; `−1 = 1² + 1²` in `ℤ/3`; closure under products uses `gᵢ²` square | holds | none |
| 1.1 Checks | `ℤ → ℚ`, empty family; `T(−1 − x²)` | image of sums of squares of `ℤ` is `ℕ ⊊ ℚ≥0`; `−1 = g + x²` | hold | none |
| 1.2 extension to an ordering (proved) | route identity | `(1 + p₁)(1 + p₂) = q₁q₂ab` gives `−1 = p₁ + p₂ + p₁p₂ + q₁q₂(−ab)` | holds; file proves it | none |
| 1.2 `isOrdering_iff_exists_ringHom` | zero ring; `ℤ`; `ℝ[x]`, `f(0) ≥ 0` | no ordering and no map to a field; `ℕ` = pullback along `ℤ → ℝ`; support `(x)`; `F` in `Type u`: `exists_realClosure` keeps the universe | holds | none |
| 1.3 `exists_add_sq_add_eq_zero_iff` (sampled) | zero ring; `ℤ`, empty families; `g = h = (x)`; `f = g = (x)` | `0 + 1² + 0 = 0`, no ordering; `p + 1 = 0` impossible, ordering `ℕ`; `b = x, c = −x²`; ordering `f(1) ≥ 0`, support `(x − 1)` | both sides agree in each | none |
| 2.1 `exists_add_sq_add_eq_zero_iff_forall_eval` (sampled) | `f = (x, −x − 1)`; `h = (x² + 1)`; `ℚ`, `h = (x² − 2)`; infinite `σ` | `x + (−x − 1) + 1 = 0`; `x² + 1 − (x² + 1) = 0`; identity would give `p(√2) + 1 = 0` over `ℝ`; extend a point by zeros | holds | none |
| 2.2 three forms (sampled) | routes; `m = 0`; `g = (−x²), f = x` | `t₁ − f t₂ + 1 = 0 ⇒ t₂ f = 1 + t₁`; `t₁ − f t₂ + f^{2m} = 0`; `m = 0` gives `f > 0`; `−f² = g` | hold | none |
| 3.1 real ideals (proved) | unit ideal; `(xy)`; `(x² + 1)`; `(x²)` | real; real (axes Zariski dense); `x² + 1² ∈ I`, `1 ∉ I`; `x ∉ I` | hold | none |
| 3.2 `Ideal.mem_realRadical_iff` (sampled) | `(x² + y²)`; `(x² + 1)`, `m = 0`; addition identity | `(x, y)`; `1 + x² ∈ I` so unit ideal; terms `a^k a′^{2N−k}`, `k` even: `k ≥ 2m` or `2N − k > 2m′`, coefficients `2·C(2N, k)` | holds | none |
| 3.3 `vanishingIdeal_zeroLocus_eq_realRadical` (sampled) | `σ` empty, `I = 0`; `ℚ`, `(x² − 2)`; route | point, ideal `0`, `rrad 0 = 0`; real ideal with empty zero set; `p + f^{2m} + c = 0` from 2.1 with `(∅, (f), (h_l))` | holds; `[Finite σ]` in scope | none |
| 4.1 `isSumSq_algebraMap_fractionRing_iff` | Motzkin identity at 5 random rational points; zero variables | both sides equal each time; `x²y²(x² + y² + 1)` is 3 squares, so 4 squares | holds | none |
| 4.2 `exists_sum_pos_mul_sq_of_nonneg` | `f = 0`; `K = ℚ(√2)`, `f = √2`; route | `n = 0`; `√2 = ∑rᵢ²` and conjugate sum to `0` in a formally real field; cone contains `−1` ⇒ contains `a = ((a+1)/2)² − ((a−1)/2)²` | holds | none |
| 4.3 Archimedean form (sampled) | `ℚ`, `x² − 2x + 3`; `ℝ(t)`, `(x² − t)² − t³` | `(x − 1)² + 1 + 1`; `v(x² − t) ≤ 1 < 3/2` for `x ∈ ℝ(t)`, so `f > 0` on `K`; `f(√t) = −t³` | holds; control fails as stated | none |
| 5.1 `pythagorasNumber` (sampled) | zero ring; `ℂ`; `ℚ` | `0`; `1`; `7d² ≡ 7·4^a (mod 8·4^a)`, so `4` | hold | none |
| 5.2 `exists_sum_pfisterForm_mul_sq_eq_of_isSumSq` (sampled) | `n = 0`; `b = 0`; `F = R(i)(x)`; `a = −1`; minimal polynomial step | form `⟨1⟩`, sums of squares are squares; `v = 0`; `C_n` gives universality; weights all `1`; `β² − 2b₁β + b = 0` gives `φ(u) = bφ(v)` | holds for degree `≤ n` | C01 (locator) |
| 5.2 comparison with QuadraticFormInvariantsPartII §1.1 | `a₀ = (1 − aₙ)/4` | `1 − 4a₀ = aₙ ≠ 0`; `x² + xy + a₀y² = (x + y/2)² − (aₙ/4)y²`, so `⟨1, −aₙ⟩` | conventions agree | none |
| 5.3 `exists_X_sq_add_C_eq_sum_sq_iff` (sampled) | `m = 0`; `ℚ`, `X² + 2`, `m = 1`; `ℚ(i)`; characteristic 2 | square iff `a = 0`; `2 = (ad − bc)²` impossible; identity with `i`; `X² + 1 = (X + 1)²` | holds; `2 ≠ 0` needed | none |
| 5.3 lower bounds | `n = 0, 1`; `ℂ(x₁, x₂)` | `1` not an empty sum, `1 + x²` not a square; `p ≤ 2 < 3` | hold | none |
| 6.1 Wörmann | zero variables; route identities; `g = (1 − x²)` | `ℝ≥0` or `ℝ`; `(m − q)(1 + q) + (m/2 − q)² = m + m²/4 − q`; `k(1 + M) − r = (k − r)(1 + q) + k(M − q) + qr`; `1 − x = (1 − x)²/2 + (1 − x²)/2` | holds | none |
| 6.2 Schmüdgen | `x + 2` on `[−1, 1]`; `g = (x³)`; `g = ((1 − x²)³)` | `(x + 1)²/2 + 1 + (1 − x²)/2`; degrees even or odd `≥ 3`; orders of vanishing at `1`: `≥ 2`, `≥ 3`, against `1` | holds | none |
| 7.1 two statements (sampled) | `0`; positive constant; `x³`; `−x²` | first alternative; multiplicities `0`; negative at `−1`; leading coefficient `−1` | hold | none |
| 7.2 quartic decomposition | `q = t² + 1`, `p₂ = t² + 2`; the divisibility step | discriminant `−4(1 − s)(1 − 2s)`, `s₁ = 1/2`; `η²l₂² − p₃²l₁² ≡ −p₃²p₂`; `h₁² + h₂² = (p₃² + η²)/(4p₂)` | holds | none |
| 7.3 zero case (sampled) | `x²y² + y²z² + z²x²`; `x⁴ + y⁴ − z⁴` | zero `(0, 0, 1)`; coefficient of `z³` must vanish; control is `−1` at `(0, 0, 1)` | holds | none |
| 7.4 linear step (sampled) | `(x², y², z²)`; `(x², y², xy)`; `(x² + y² − z², xy, yz + xz)` | every quartic monomial has an exponent `≥ 2`: rank 15; `15 − 3 = 12`; no common zero, rank 15 | holds in every characteristic | C02 (*Needs:*) |
| 7.5 Hilbert's theorem (sampled) | `(x² + y² + z²)²`; `7x⁴` over `ℚ`; parameter count | expands correctly; `7` not three rational squares; `2 + 2 + 1 + 2 + 6 = 13`, cone `14 < 15` | holds | none |
| 8.1 classification (sampled) | `n = 0, 1`; odd `d`; `d = 2`; remaining cases | form `0`; `c ≥ 0` a square; left side vacuous; `C(n + 1, 1) = n + 1`; `(3, ≥ 6)`, `(≥ 4, ≥ 4)` are the supplier's cases | holds | none |
| 8.2 Pólya | `ε = 1/10`, `1/40`; `x² − xy + y²`; `n = 0`; `d = 0` | least `N` computed `9` and `39`; `(x + y)²f` has `0` at `x²y²`, least `N = 3`; `N = 1`; `N = 0` | holds | none |

- Downstream use: Positivstellensatz of Krivine and Stengle (2.1; the README's Summary), 5 clauses: finite families → `[Finite ι] [Finite κ] [Finite ν]`; ordered real closed `R` → instance binders; cone `T(f)` → `preorderingClosure` (1.1); monoid and ideal → Mathlib `Submonoid.closure`, `Ideal.span`; points → RealSurfacePeriodIndex §0.5a. Stated in `Suggested.lean`.
- Downstream use: Artin's theorem (4.1; Summary), 3 clauses: sum of squares in `R(x)` → Mathlib `IsSumSq`, `FractionRing`; nonnegativity on `Rⁿ` → `MvPolynomial.eval`; real closed `R` → instance binders. Stated in `Suggested.lean`.
- Downstream use: Schmüdgen's Positivstellensatz (6.2; named in the scope text of MultivariateMomentProblemsAndPositivstellensatze), 3 clauses: compact `K(g)` → Mathlib `IsCompact`; strict positivity → `eval`; membership in `T(g)` → 1.1, with 6.1 and that roadmap's §3.2. Stated in `Suggested.lean`.
- Source locators checked against the text: 33. Schweighofer (arXiv:2205.04211v1) 20, numbers, printed pages and statements all agreeing; Benoist 5; Pfister–Scheiderer (PS10 lines 109, 184, 248, 253–299, 1086) 4; Prasolov 4, by content in the Russian third edition only. Of the 15 sampled targets, 12 have at least one locator read; 1.1, 4.3 and 8.1 cite only unreadable books.
- Library declarations opened at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): 53 names resolved, 47 by `#check` in a probe and 6 in the source of modules without object files (`Subsemiring.IsOrdering.comap`, the two `TauCeti.OrderingSpace` theorems, `algebraicClosure.isRealClosed`, `Polynomial.exists_eq_sq_add_sq_of_nonneg`, `TauCeti.not_isSumSq_motzkin`). No target of this roadmap is in either library.
- Elaboration: `lake env lean` on `Suggested.lean`: 26 `sorry` warnings, no other warning, no error. The 46 elaborated types were compared with the README statements; no binder lost, nothing changed.
- One-tactic probe (`rfl`, `simp`, `tauto`, `exact?`) on the 26 admitted statements: none closes. The four statements that hold by unfolding are proved and marked as sanity checks.
- Dependency check: `depcheck: 31 roadmaps, 133 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the roadmap folder. Automatic checks: all passed.
- Pull request text read against this head: the counts (41 theorems: 26 admitted, 14 proved, 1 derived; 5 definitions; 8 `#check` lines; three Tau Ceti imports), the pins and the supplier list agree with the files; no sentence is contradicted.
- Previous review (of `c0802cc`): no finding, no small correction and no format note to follow up.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | RealSurfacePeriodIndex §0.5a | yes | yes | Artin–Lang for a finitely generated domain, an ordering and finitely many positive elements |
| 4.1 | RealSurfacePeriodIndex §0.5a | yes | yes | applied to `R[x]` and `−f` |
| 4.2 | RealSurfacePeriodIndex §0.5a | yes | yes | applied over `R₀` |
| 4.2 | QuadraticFormInvariantsPartII §6.0 | yes | yes | extension of an order-preserving embedding to a real closure |
| 5.2 | QuadraticFormInvariantsPartII §1.4 | yes | yes | roundness in every fold |
| 5.2 | QuadraticFormInvariantsPartII §1.1 | yes | yes | comparison with `⟨⟨a₁, …, aₘ, 1 − 4a₀⟩⟩`, minus-sign convention |
| 5.2 | QuadraticFormInvariantsPartII §5.1 | yes | yes | monotonicity, isotropy above `2ⁱ` variables |
| 5.2 | QuadraticFormInvariantsPartII §5.6 | yes | yes | transcendence degree `t` over algebraically closed is `C_t` |
| 5.2 | QuadraticFormInvariants Layer 1 | yes | yes | a regular isotropic form is universal |
| 5.3 | QuadraticFormInvariantsPartII §2.2 | yes | yes | Cassels–Pfister for an arbitrary form |
| 5.3 | QuadraticFormInvariants Layer 1 | yes | yes | universality |
| 6.1 | MultivariateMomentProblemsAndPositivstellensatze §1.1 | yes | yes | `IsArchimedeanCone`, copied character for character |
| 6.1 | MultivariateMomentProblemsAndPositivstellensatze §1.2 | yes | yes | criterion `N − ∑xᵢ² ∈ Q` for quadratic modules |
| 6.2 | MultivariateMomentProblemsAndPositivstellensatze §3.2 | yes | yes | representation theorem for an Archimedean quadratic module |
| 7.5 | K3BlochGroups §5.8 | yes | yes | completeness for sentences; the paragraph stands inside a section titled for the real detector |
| 8.1 | NonnegativePolynomialsAndSumsOfSquares §1.3 | yes | yes | `C(n + d, d)` squares |
| 8.1 | NonnegativePolynomialsAndSumsOfSquares §2.2 | yes | yes | degree at most two |
| 8.1 | NonnegativePolynomialsAndSumsOfSquares §3.4 | yes | yes | `n ≥ 3, d ≥ 3` or `n ≥ 4, d ≥ 2`, degree `2d` |
| 8.1 | K3BlochGroups §5.8 | yes | yes | completeness |
| 8.2 | NonnegativePolynomialsAndSumsOfSquares §4.1 | yes | yes | hypotheses `λ`, `L`, `d(d − 1)/2 · L < λ(N + d)` as quoted |
| 8.2 | K3BlochGroups §5.8 | yes | yes | embeddings of real closed fields are elementary, with parameters |

Overlap check: read RealSurfacePeriodIndex, NonnegativePolynomialsAndSumsOfSquares, MultivariateMomentProblemsAndPositivstellensatze (main) and UniformQuantifierEliminationForRealClosedFields (open); one variable and Hilbert's negative half over `ℝ` are owned by NonnegativePolynomialsAndSumsOfSquares, and 7.1 and 8.1 are the statements over every real closed field; the Archimedean property and the representation theorem are owned by the moment roadmap; the Artin–Lang theorem by RealSurfacePeriodIndex; the quantifier-elimination roadmap names this one as owner of the Positivstellensatz and the real Nullstellensatz; no object has two owners.

Source independence: 10 passages compared with 4 sources (Schweighofer, Benoist, Pfister–Scheiderer, Prasolov in Russian), none shared beyond statements the mathematics forces (longest run 7 words, the definition of the Pythagoras number); largest share Bochnak–Coste–Roy, 53 of about 123 source mentions, text and contents page not readable; by the section numbers of its locators the layers do not follow it in order (Layer 3 ↔ §4.1 after Layers 1–2 ↔ §§4.2–4.4; Layer 8 ↔ §6.3 after Layer 5 ↔ §6.4; Layers 6 and 7 from other sources): independent as far as that shows.

Research link: Pfister's question whether `p(ℝ(x₁, …, xₙ)) = 2ⁿ` is open, with `n + 2 ≤ p ≤ 2ⁿ` the state of the art (Benoist 2017, p. 10, read); Schmüdgen's theorem is the entry to the moment-problem literature (Schmüdgen 2017, per the scope text of MultivariateMomentProblemsAndPositivstellensatze). Rests on a source read and on that README.

## Not verifiable

- Bochnak–Coste–Roy 1998, Marshall 2008, Prestel–Delzell 2001: no legal copy readable; every locator into them rests on the author's statement.
- Prasolov 2004, English edition: unreadable; statements were read in the Russian third edition on the author's page, so the English page numbers and the correspondence of numbers (by position within each section) are not confirmed.
- Scheiderer's preprint: the sources service does not accept its address as an author's page (the address does not spell the author's name) and the published chapter is paywalled; its 7 locators were not checked.
- Pfister–Scheiderer: arXiv version only, which is the version the README cites.
- The description's sentence that every locator of the four books was checked against local copies.

## Source issues

- none

## For the human reviewers

- **Not tested.** Bochnak–Coste–Roy carries 53 of about 123 source mentions; neither its text nor its contents page could be read, so wording and arrangement were compared with it only through the section numbers in the README's locators.
- **Not tested.** Marshall, Prestel–Delzell and the English edition of Prasolov could not be read; their page numbers rest on the author's statement.
- **Licence.** Scheiderer's preprint is linked at an address on the Konstanz mathematics host that the sources service could not classify as the author's page; its text was not read.
- **Licence.** `Ideal.IsReal`, `Ideal.realRadical`, `Ideal.IsReal.isRadical`, `Ideal.mem_realRadical_iff`, `Ideal.isReal_realRadical` and `vanishingIdeal_zeroLocus_eq_realRadical` carry the names used in POLY/Positivity/Positivstellensatz.lean of lean-POLY (commit ee86ee8, Apache-2.0, the pull request author's repository, credited in the README).

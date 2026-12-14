# Review of QuasipolynomialsAndEhrhartTheory (pull request #6060 at abb8baf)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings, all repairable in a few lines each. The graded-poset carrier named in §3.3 cannot exist on a poset with a top element and is the one its supplier explicitly declines; Prop 4.4.1 is false over a field where `Q` does not split if "root" is read in `K`; the triangulation lemma of §3.2 plans again, for one cone, what ConeComplexesAndSubdivisions §8.1 on main already owns; and two headline theorems are stated in `Suggested.lean` only in a weaker form than the Summary gives. There are four small corrections and four format notes, none blocking; the human reviewers are asked about a naming overlap with the Axiom formalization and the single-source share.

## R01 (P2) — `GradeBoundedOrder ℕ` cannot hold on `Γ̂`, and GradedPosetsAndGeometricLattices §1.1 says it is not used

An implementer of §3.3 (a) is asked for an instance that does not exist, and the convention is attributed to a supplier that rejects it. The Conventions (lines 103–104) say graded posets "follow GradedPosetsAndGeometricLattices §1.1 (Mathlib `GradeBoundedOrder ℕ`)", §3.3 (a) (lines 465–466) asks for `Γ̂` graded of rank `d + 1` as a `GradeBoundedOrder ℕ`, and the supplier contract (lines 1098–1099) repeats it. Mathlib's `GradeBoundedOrder 𝕆 α` extends `GradeMaxOrder`, whose field asks `IsMax a → IsMax (grade a)`; `Γ̂ = WithTop Φ.cones` has the maximal element `1̂`, and `ℕ` has no maximal element, so no such instance exists (already for the quadrant, `d = 2`). The Conventions of GradedPosetsAndGeometricLattices at this head say exactly this: a grading is a `GradeMinOrder ℕ P` instance, "graded of rank `n`" means every maximal element has grade `n`, and `GradeBoundedOrder ℕ` "is not used".

The mathematics of (a) is right (grade `dim σ` on `Φ`, `d + 1` at `1̂`; quadrant: grades 0, 1, 1, 2, 3). Replace `GradeBoundedOrder ℕ` by `GradeMinOrder ℕ` with "every maximal element has grade `d + 1`" in the Conventions, in §3.3 (a) and its *Needs:* line, in the Mathlib contract list (line 1038) and in the contract for GradedPosetsAndGeometricLattices.

## R02 (P2) — Prop 4.4.1 as written fails over `K = ℚ` with `N = 2` when the roots of `Q` are read in `K`

§2.2 (lines 350–355) assumes only that `X^N − 1` splits in `K` and takes as second condition "every root of `Q` an `N`-th root of unity". The section works with roots in `K` throughout (`Polynomial.nthRootsFinset`, `rootMultiplicity`), and with that reading the equivalence is false: over `ℚ`, `N = 2`, `Q = 1 + x²`, `P = 1` satisfy `Q(0) ≠ 0`, `deg P < deg Q`, and `Q` has no root in `ℚ`, so the condition holds vacuously; but the coefficients `1, 0, −1, 0, 1, …` take the values `1, −1, 1, …` on even `n`, which no polynomial does, so `f` has no quasiperiod 2. Stanley states the result over `ℂ`, where every root exists.

State the condition so that it does not depend on the reading: "`Q` divides `(1 − x^N)^m` for some `m`", or "`Q` splits over `K` and every root is an `N`-th root of unity". The multiplicity clause is unaffected. A negative-control Check with `1/(1 + x²)` over `ℚ` would pin it.

## R03 (P2) — EC1 Lemma 4.5.1 in §3.2 is planned again although ConeComplexesAndSubdivisions §8.1 owns it

§3.2 (lines 438–442) asks to prove that every toric cone has a triangulation whose rays are the rays of the cone, with its own route (a pulling triangulation). ConeComplexesAndSubdivisions, on main and earlier in the merge order, proves in §8.1 that star subdivisions at the primitive generators of all rays of a finite cone complex give a simplicial subdivision with the same rays; its §1.4 makes the fan of faces `TauCeti.Toric.Fan.ofCone C` a cone complex, and its §2.1 identifies the subdivisions of the complex of a fan `Ψ` with the fans `Φ` satisfying `TauCeti.Toric.Fan.IsSubdivision Φ Ψ`. Applied to `Ψ = Fan.ofCone C` this is the lemma, on the same Tau Ceti carrier. The Scope section names §8.1 and then says "§3.2 proves the single-cone statement on Tau Ceti fans", which is the restatement the project does not allow.

Keep the statement of Lemma 4.5.1 (and `exists_isTriangulation`) as the form this roadmap uses, but derive it: replace the pulling route by "ConeComplexesAndSubdivisions §8.1 applied to the complex of `Fan.ofCone C` (§§1.4, 2.1 there)", add those sections to the *Needs:* line of §3.2 and to the supplier contracts, and reword the Scope sentence accordingly.

## R04 (P2) — Two headline theorems are stated in `Suggested.lean` without the clause that makes them headlines

The Summary's denominator theorem says the denominator `∏ (1 − x^β)` "is the least one", and its Ehrhart theorem says the quasiperiod divides the least common denominator of the vertices and that the series has a pole of order exactly `d + 1` at `1`. The file states `exists_genFun_solutionMonoid_mul_prod` (line 491), which only says `E(x) · D` is a polynomial (nothing for `Ē`, nothing on leastness), and `exists_isQuasipolynomial_ehrhartCount` (line 554), which asks for some quasipolynomial with no quasiperiod and no degree; Theorem 4.6.8 (c) is absent. Each of these is satisfied by much weaker results than the headline, and the module docstring lists Theorems 4.5.11 and 4.6.8 as stated.

All three are statable at the pins with the file's own definitions; these elaborate against it:

```lean
theorem dvd_of_mul_genFun {K : Type*} [Field K] (Φ : Matrix κ' ι ℤ) {Q P : MvPolynomial ι K}
    (hQ : Q ≠ 0)
    (h : (Q : _root_.MvPowerSeries ι K) * genFun K (solutionMonoid Φ : Set (ι → ℕ)) = P) :
    (∏ β ∈ (finite_completelyFundamental Φ).toFinset,
      (1 - MvPolynomial.monomial (Finsupp.equivFunOnFinite.symm β) (1 : K))) ∣ Q := by sorry
theorem ehrhart_quasiperiod (s : Finset (ι → ℚ)) (hs : s.Nonempty) :
    ∃ (N : ℕ) (_ : NeZero N), N ∣ s.lcm den ∧ ∃ q ∈ quasipolynomials ℚ N, ∀ n : ℕ,
      q n = ehrhartCount (convexHull ℝ ((fun q i => (q i : ℝ)) '' (s : Set (ι → ℚ)))) n := by sorry
theorem ehrhart_pole {P : Set (ι → ℝ)} (hP : IsRationalPolytope P) (hne : P.Nonempty)
    {N D : ℚ[X]} (hND : IsCoprime N D) (hD : D.coeff 0 ≠ 0)
    (h : PowerSeries.mk (fun n => (ehrhartCount P n : ℚ)) * (D : PowerSeries ℚ) = N) :
    D.rootMultiplicity 1 = dim P + 1 := by sorry
```

Add them (and the `Ē` half of Theorem 4.5.11 under positivity), or strengthen the two existing statements.

## C01 — The Summary states two headlines without a hypothesis their layers carry

The denominator theorem (lines 15–19) says `E(x)` and `Ē(x)` both have least denominator `∏ (1 − x^β)` for every integer matrix. For `Φ = (0, 0, 1)` the monoid is `{(a, b, 0)}`, `Ē = ∅`, `Ē(x) = 0` with least denominator `1`, while `D = (1 − x₁)(1 − x₂)`; §5.2 correctly restricts the claim for `Ē` to positive `E_Φ`. The magic-square headline (lines 30–32) gives degree `(n − 1)²` for every `n`; for `n = 0`, `H_0 = 1` has degree `0`, not `1`, and §8.3 has `n ≥ 1`. Add "when `Φ α = 0` has a positive solution" for `Ē` and "for `n ≥ 1`".

## C02 — The Tau Ceti lemma on isomorphic intervals is `OrderIso.mu_map`

The *Needs:* line of §3.3 (line 481) and the Tau Ceti contract list (line 1068) cite `IncidenceAlgebra.mu_map`. In the pinned `TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.lean` the theorem `mu_map (e : α ≃o β) (a b : α)` stands in `namespace OrderIso`; no `IncidenceAlgebra.mu_map` exists at the pin. Write `OrderIso.mu_map`.

## C03 — "EC1 Lemma 4.2.23" and "EC1 (4.4.8)" are not numbers of the book

§1.1 (lines 125 and 158) and the docstring of `Sequences.IsRational.of_mul` cite "EC1 Lemma 4.2.23" for the rationality of an exact quotient. §4.2 of EC1 ends at Prop 4.2.5; the fact is the unnumbered remark on p. 542 before Prop 4.2.5. §2.2 (line 345) and the docstring of `exists_quasipolynomial_iff` cite "EC1 (4.4.8)" for the denominator `(1 − x^N)^(d+1)`; §4.4 has only equation (4.9), and the statement is not in the section (it follows from Prop 4.4.1 or directly, as the README's own argument does). Cite "EC1 §4.2, p. 542" for the first and drop the equation number of the second, saying it is derived here.

## C04 — The description gives the source of this roadmap as "EC1 §§4.1–4.6"

The row for this roadmap in the description's table reads "EC1 §§4.1–4.6". At the head the roadmap takes nothing from §4.1 or §4.3 (Theorem 4.1.1 and Cor 4.3.1 are left to SymbolicMethodAndCombinatorialClasses and ClassicalArithmeticCompletion in the Scope section) and adds Lemma 3.15.11. The cell that matches is "EC1 §§4.2, 4.4–4.6 and Lemma 3.15.11".

## N01 — A hidden comment and two sentences about future library states

The References carry an HTML comment marked UNVERIFIED about page numbers; the page locators checked here all agree with the author's version of 15 July 2011 that the next bullet names, so the comment can go. "After the pinned Mathlib" (`IsPolytope`, lines 96–98 and 1046–1048) and "the open Mathlib refactor … renames `ZLattice.covolume`" (lines 1048–1050) describe a library state a reader cannot check at the pin; state what is used at the pin only.

## N02 — Layer headings carry source section numbers

Each layer heading ends with "(EC1 §4.x)", and the Scope says "That is EC1 Chapter 4 except §4.7 …". The layers are named by their mathematics and the order is forced by the *Needs:* lines, so the parentheticals would read better as locators inside the sections.

## N03 — Names and docstrings in the Lean file

§1.1 defines `RatFunc.invX` and names `RatFunc.invXEquiv` in code font; the file declares `invX` in the roadmap's namespace and no equivalence. The docstring of `Sequences.IsRational.ratFunc_eq` says `Q(0) ≠ 0` where the hypothesis is `Q ≠ 0`. `transcendental_inv_X`, `parallelepiped_finite` and `finite_completelyFundamental` have no docstring. The signature of `mu_coe_coe` installs its `Fintype` and `LocallyFiniteOrder` instances with `letI`; instance binders would let it be applied with any instance.

## N04 — Cor 4.2.4 (ii) is silently corrected

§1.4 gives `f(−s) = −α_d⁻¹ β_(d−s)`, which is right (Check: `Q = (1 − x)³`, `P = 1`, `f(−3) = 1`); the book prints `β_s`. Elsewhere the README marks its corrections ("with `n > 1`", "corrected form"); a word here would spare a reader the comparison.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 polynomial reciprocity | `f = m`, `p = 1`; `f = m²`, `p = 2` | `P = x`: `−x·reflect₁ x = −x`; `P = x + x²`: `x(1 + x)`; both equal `∑ f(−m)xᵐ (1−x)^(p+1)` | holds | none |
| 1.1 degree of `r(1/x)` | `1/(1 − x)`, `k = 0` | image `−x/(1 − x)`, intDegree `0 = −k`; source degree `−1` | holds | none |
| 1.2 unique extension | Fibonacci; `p = X`, `δ₀` | `p₀ = −1` unit, `F(−n) = (−1)^(n+1)F(n)`; `X` forces `g = 0` on `ℤ` | holds; control fails as stated | none |
| 1.3 exceptional set | `(1 + x²)/(1 − x − x²)` | `L = −1`, series `1,1,3,4,7`; `f(2)−f(1)−f(0) = 1`; corrected `2,1,3,4,7` | holds | none |
| 1.4 Popoviciu, cleared form | `f = n`, `Q = (1−x)²` | `F̄·(1−x)² = −x = −reflect₂ x`; general coefficient identity checked for `m ≤ d` and `m > d` | holds over any ring | none |
| 1.4 Cor 4.2.4 | `C(n+2, 2)` | `r = 0`, `s = 3`, `f(−3) = 1 = −(−1)⁻¹β₀`; `F = −x⁻³F(1/x)`, `f(n) = f(−n−3)` | holds with `β_(d−s)` | N04 |
| 2.1 quasipolynomials | `n mod 2`; `⌊n/2⌋+1`; `ZMod 0` | constituents `0,1`; `n/2+1`, `(n+1)/2`; every function passes for `N = 0` | holds | none |
| 2.2 denominator `(1−x^N)^(d+1)` | `(1+x²)/(1−x²)` | coefficients `1,0,2,0,2`; `deg P = 2 ≮ 2`; not `1+(−1)ⁿ` at 0 | holds; char 0 needed for ⇐ | none |
| 2.2 Prop 4.4.1 | `ℚ`, `N = 2`, `1/(1+x²)` | no root in `ℚ`; coefficients `1,0,−1,0,1` not of quasiperiod 2 | false under the `K`-root reading | R02 |
| 3.1 boundary, faces | quadrant; zero cone; line | 4 faces, 2 rays; `∂0 = ∅`; a line has no proper face | holds | none |
| 3.2 triangulations | square cone | two without new rays; `1+4+5+2 = 12` cones each | holds; lemma owned elsewhere | R03 |
| 3.3 Möbius values | quadrant; square cone with diagonal; `d = 0` | `μ(C,1̂) = −1`; diag: `1−2 = −1`, `μ = 1`; zero: `1−4+5−2 = 0`; `d = 0`: `μ(0,1̂) = −1` | holds; carrier wrong | R01 |
| 4.1 solution monoid | `(1,−1)`; `(1,1)`; `ι = ∅` | `dim 1 = 2−1`; `E = 0`; `ι = ∅`: positive, `dim 0 = 0 − 0` | holds | none |
| 4.2 (4.17) | quadrant; general | `∑_σ μ(σ,1̂)E_σ = ∑_τ Ē_τ·(−1) = −E`; quadrant `E = E_C` | holds over any ring | none |
| 5.1 (4.24), Lemma 4.5.12 | `((2,0),(0,1))`; `κ = ∅`; dependent family | `D = {0,(1,0)}`, product `1 + x₁`, `D̄ = {(2,1),(1,1)}`; `κ = ∅`: `1 = 1`; no truncation in `∑α − β` | holds | none |
| 5.2 Theorem 4.5.11 | `(1,1,−2)`; `(1,1,−1,−1)`; `(0,0,1)` | `CF = {(2,0,1),(0,2,1)}`, numerator `1 + x₁x₂x₃`; four factors, numerator `1 − x₁x₂x₃x₄`; `Ē = 0` | holds; Summary overstates `Ē` | C01, R04 |
| 6.1 Theorem 4.5.14 | `(1,−1)`; empty system on `Fin m`, `m = 0, 1` | `−E(1/x) = x₁x₂/(1−x₁x₂) = Ē`; `m = 0`: `1 = 1`; `m = 1`: `x/(1−x)` | holds | none |
| 6.2 specializations | `Fin 1`, `a = 1`; `(1,−1)`, `a = (1,1)` and `(1,−1)` | `Ḡ(1−λ) = λ`, degree `1 = ∑L(β)`; `G = 1/(1−λ²)`; level `0` infinite | holds; hypothesis equivalence proved both ways | none |
| 7.1 rational polytopes, `den` | `(1/2, 1/4)`; `ι = ∅`; `∅` | lcm `4`; empty lcm `1`; `s = ∅` gives `∅` | holds | none |
| 7.2 cone over `P` | empty polytope; `[0,1]×{0}`; a point | monoid `{((0,c),0)}`; positive part empty, `ī(P,2) = 1`; point: `dim C = 1` | holds | none |
| 7.3 Ehrhart, reciprocity | `[0,1/2]`; unit square; a rational point | `q(−3) = −1`, `ī(3) = 1`; `(n−1)²`; point: `N = 1`, `0 < den` | holds; Lean form weaker | R04 |
| 7.4 integral polytopes | `[0,1]`; segment to `(2,2)`; a point | `i(−n) = 1−n = −ī(n)`, printed form `2 ≠ 0`; `ν = 2`; `p = 1` | holds | none |
| 8.1 magic squares | `H_3`, `S_3`, `n = 0` | `H_3(1) = 6`, `H_3(2) = 21`; `S_3(1) = 4`; `H_0 ≡ 1` | holds | C01 |
| 8.3 Props 4.6.2, 4.6.4 | `H_3`, `S_3` closed forms; `n = 1` | `H_3(−3−r) = H_3(r)`; `S_3 = 1,4,11,23,42`, `S(−1) = S(−2) = 0`, `S(−3) = −1` | holds | none |
| Worked example `H_3` | `C(r+2,2) + 3C(r+3,4)` | `6`, `21`; leading coefficient `3/24 = 1/8` | holds | none |

Downstream use: Ehrhart–Macdonald reciprocity (README Summary), 6 clauses: rational polytope → §7.1 `IsRationalPolytope`; nonempty → hypothesis; `dim` → `dim`; `i(P,n)` → `ehrhartCount`; relative interior count → `interiorEhrhartCount` (Mathlib `intrinsicInterior`); quasipolynomial extension → §2.1 `IsQuasipolynomial`. Stated as `interiorEhrhartCount_eq`.

Downstream use: Stanley's reciprocity theorem (README Summary), 6 clauses: `E_Φ` → `solutionMonoid`; `Ē_Φ` and positivity → `positiveSolutions`; `d` → span of `solutionCone`; rationality → HadamardProductsAndDFiniteSeries §2.3 (copied predicate); value → §1.1 `frac`; `1/x` → §1.1 `invVars`. Stated as `frac_positiveSolutions`.

Downstream use: the inversion of variables used by PPartitionsAndBinomialPosets §2.3, 3 clauses: `invVars` → §1.1; value `frac` → §1.1; polynomial reciprocity → §1.1 `negSeries_eval_mul_one_sub_X_pow`. Its `Suggested.lean` imports this module and elaborated in the targeted build.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ClassicalArithmeticCompletion §2.26 | yes | yes | predicate, subring, Laurent characterization |
| 1.1 | SymbolicMethodAndCombinatorialClasses §2.3 | yes | yes | characteristic 0; the README says so |
| 1.1 | HadamardProductsAndDFiniteSeries §§2.1, 2.3 | yes | yes | arbitrary denominators; `MvPowerSeries.IsRational` |
| 1.2 | ClassicalArithmeticCompletion §2.27 | yes | yes | `LinearRecurrence.ofMonic` |
| 1.2 | SymbolicMethodAndCombinatorialClasses §2.2 | yes | yes | closed form |
| 1.3 | ClassicalArithmeticCompletion §2.1 | yes | yes | minimal polynomial |
| 1.3 | SymbolicMethodAndCombinatorialClasses §§2.1–2.2 | yes | yes | |
| 1.4 | ClassicalArithmeticCompletion §2.26 | yes | yes | |
| 1.4 | SymbolicMethodAndCombinatorialClasses §2.1 | yes | yes | |
| 2.2 | SymbolicMethodAndCombinatorialClasses §§2.1–2.2 | yes | yes | |
| 3.3 | GradedPosetsAndGeometricLattices §1.1 | yes | no | supplier declines `GradeBoundedOrder ℕ` (R01) |
| 3.3 | MobiusFunctionsOfLattices §§1.1–1.2 | yes | yes | isomorphic intervals, finite products |
| 5.2 | HadamardProductsAndDFiniteSeries §2.3 | yes | yes | |
| 7.1 | IntegerHullsAndChvatalGomoryCuts §§1.2–1.3 | yes, at its open head | yes | named in the description |
| 7.4 | SymbolicMethodAndCombinatorialClasses §2.3 | yes | yes | |
| Scope | ConeComplexesAndSubdivisions §8.1 | yes | yes | owns Lemma 4.5.1 (R03) |
| Scope | GroebnerGeometry §§2.6–2.7 | yes | yes | variant stated in one clause |
| Scope | TensorProductCombinatorics §1.5 | yes | yes | cites §5.1 at this head |
| Scope | IntegerHullsAndChvatalGomoryCuts §1.4 | yes | yes | |
| Scope | ClassicalArithmeticCompletion §§2.46, 2.59, 2.61 | yes | yes | |

Overlap check: read ConeComplexesAndSubdivisions, UnimodularTriangulationsAndKnudsenMumfordWaterman, ToricWeakFactorization, IntegerHullsAndChvatalGomoryCuts, CombinatorialConvexPolytopes, GroebnerGeometry, OrderAndChainPolytopes; simplicial subdivision without new rays → ConeComplexesAndSubdivisions §8.1 (R03); Ehrhart count of a saturated semigroup generated in degree one → GroebnerGeometry §2.7, general integral and rational polytopes → this roadmap §§7.3–7.4; minimal Hilbert basis → IntegerHullsAndChvatalGomoryCuts §1.4; nothing else shared.

Dependency check output: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`.

Source independence: 30 passages compared with 1 source (EC1, author's version of 15 July 2011), none shared (the routes of §§3.2, 3.3, 7.2 and the relative volume of §7.4 differ from the book's); largest share EC1, 68 of 68 locators (14 further pointers are to Axiom files); contents compared with EC1 Chapter 4: Layers 1, 2 ↔ §§4.2, 4.4, Layers 3–6 ↔ §4.5, Layer 7 ↔ §4.6.2, Layer 8 ↔ §4.6.1, not one to one and the order forced by the *Needs:* lines of §§2.2, 4.2, 5.1, 6.1, 7.3, 8.3: independent.

Research link: Layers 5–7 are the reciprocity and rationality theorems of Stanley (Combinatorial reciprocity theorems, 1974), Ehrhart (1962) and Macdonald (1971), used by the vector-partition counting of TensorProductCombinatorics and the P-partition reciprocity of PPartitionsAndBinomialPosets; README references and consumers (the three papers were not opened).

- Source locators checked against the text: 31 (15 sampled targets and every page locator of Layers 1–8), EC1 lines 16385–16395 and 24955–26270.
- Library declarations opened at the pin: 9, and 40 further names of the contract lists resolved to their files (Tau Ceti `Fan`, `IsToricCone`, `latticePoints`, `OrderIso.mu_map`, `Fan.IsSubdivision`; Mathlib `GradeBoundedOrder` in `Order/Grade.lean`, `AddSubmonoid.NSMulSaturated`, `Equiv.Perm.permMatrix`, and the lists of the contracts); `IsPolytope` is absent at the pin, as the README says.
- Cross-roadmap citations resolved: 20, table above.
- Objects searched in pinned Mathlib and Tau Ceti (Ehrhart, quasipolynomial, completely fundamental, magic square, inversion of `RatFunc`): no existing statement.
- Elaboration of `Suggested.lean`: `sorry` the only warning (35). All 68 elaborated signatures compared with the README; the dropped `DecidableEq ι` and `Fintype ι` binders are unused by the statements.
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: no sorried theorem closes.
- Automatic checks: dependency check clean; the choice and `letI` hits looked at (below and N03).

## Not verifiable

- Ehrhart 1962, Macdonald 1971, Stanley 1974, Beck–Robins 2015: not opened; the README cites none of them with a locator.
- The printed 2012 edition of EC1: not read; pages were checked against the author's version the README names.
- Axiom files of the Provenance table: only `Polyhedral/EhrhartQuasipolynomial.lean` was opened; the other 13 paths were not checked.

Automatic checks set aside as false positives: the two values `ratFunc` and `frac` are defined by choosing a presentation, but the file states right after each that the value is the same for every presentation, so nothing is left undetermined.

## Source issues

- **Misprint** in EC1 at Corollary 4.2.4 (ii), p. 542: the source says the first nonzero value at negative arguments is `−α_d⁻¹ β_s`; it should be `−α_d⁻¹ β_(d−s)`, as its own proof computes; affects a stated result.
- **Misprint** in EC1 at Proposition 4.5.10 (iii), p. 555: the source says the element is not `nβ′` "for some `n ≥ 1`"; it should be for every `n > 1`, as in item (iv); affects a stated result.
- **Misprint** in EC1 at Corollary 4.6.11, p. 569: the source says `i(P, n) = (−1)^d ī(P, n)`; it should be `i(P, −n) = (−1)^d ī(P, n)`, as the proof of Corollary 4.6.14 uses; affects a stated result.
- **Gap** in EC1 at Lemma 4.6.6, p. 567: the source says boundedness makes the level-zero part of the monoid trivial; it should assume the polytope nonempty, since an empty description can leave a free direction; affects the proof.
- **Gap** in EC1 at Theorem 4.6.9, proof, p. 568: the source says positive elements of the monoid of a description are the interior points; it should use facet inequalities in the affine span after a translation off the coordinate hyperplanes; affects the proof.

## For the human reviewers

- Licence: `ehrhartCount`, `interiorEhrhartCount`, `IsRationalPolytope`, `IsIntegralPolytope` in `Suggested.lean` share their names with `EnumerativeCombinatorics/Polyhedral/EhrhartQuasipolynomial.lean` of AxiomMath/EnumerativeCombinatorics (commit 21382f1, stated Apache-2.0); theorem names differ.
- Scope: every one of the 68 source locators is to Stanley's EC1; the four other references carry no locator.
- Not tested: EC1 was read in the author's version of 15 July 2011, not the printed 2012 edition.
- TensorProductCombinatorics, on main and earlier in the merge order, cites §5.1 of this new roadmap at this head; that edge belongs to its own review.

# Review of BernsteinKushnirenkoRootCounts (pull request #4860 at 25b0d4f)

**Verdict:** accepted

**Summary.** Accepted: no finding. The new Layer 2 states, with hypotheses and locators, the inputs whose absence the previous review raised (branches and curve selection, multiplicities and the order formula on a curve, one-parameter families, the two facet formulas), and every statement of Layers 1 to 3 was recomputed on degenerate and small instances or read at its locator in both arXiv versions of the source and found correct as stated. There are four small corrections (a predicate the pinned Tau Ceti already has, a definition attributed to the source in a weaker form, one sentence of the description, one neighbour not named) and five format notes, none blocking. Four points are left for the human reviewers.

## C01 — `IsPrimitiveVector` restates a predicate the pinned Tau Ceti already has, with the completion lemma 2.5 and 2.6 rely on

An implementer who follows 2.0 adds a second notion of primitive integer vector to the library, and the existence of the rows `A ν` completing `ν` to a unimodular matrix (assumed through `hA` in 2.5 and 2.6) is left without a provider, although the pin has it. `TauCeti.IsPrimitive v` (`TauCeti/Algebra/Module/Primitive.lean`) says that some integer-valued linear functional takes the value `1` on `v`; on `Fin N → ℤ` this is `gcd = 1` by Bézout, and both fail for the zero vector and in `ℤ⁰`. The same file proves `TauCeti.IsPrimitive.exists_basis` (a primitive vector of a finite free integer module belongs to an integral basis) and `Module.Basis.exists_basis_eq_iff`. I checked that `IsPrimitiveVector ν ↔ TauCeti.IsPrimitive ν` is statable beside the file's declarations once that module is imported.

The smallest change: define the predicate of 2.0 as `TauCeti.IsPrimitive ν` (or keep the `gcd` form and say in 2.0 that it is `TauCeti.IsPrimitive` on `Fin N → ℤ`), and list `TauCeti.IsPrimitive` and `TauCeti.IsPrimitive.exists_basis` under "From Tau Ceti" as what supplies the matrices `A ν`.

## C02 — "Properly non-degenerate" is attributed to Mondal, whose definition also allows the trivial weight

In 2.0 (line 260) the condition is asked "for every set `J` of indices and every nonzero `ν`", with the locator Mondal §3.4.3 (v5, §VII.4). Mondal's definition quantifies over every weighted order and its footnote says that, unlike for BKK non-degeneracy, the trivial order is allowed (Mondal line 1479; v5 line 6387). The two notions differ: for `n = 1`, `f₁ = f₂ = x − 1` satisfies the README's condition (for `ν = ±1` the initial forms are monomials) and fails Mondal's (`J = {1, 2}`, `ν = 0`: the sum of Newton polytopes has dimension `1 < 2` and the two polynomials have the common zero `1`). Every use in the README (3.2, the diagonal step of 3.3, the hypotheses of 2.5) needs only nonzero `ν`, so no statement is affected. Say in 2.0 that the condition is Mondal's restricted to nonzero weights, which is what the routes use, or drop `ν ≠ 0` from the definition.

## C03 — The description says every mixed-volume statement assumes nonempty polytopes; symmetry does not

"Narrowed: 3.6's criterion adds `vol P ≠ 0`; every mixed-volume statement assumes nonempty polytopes." At this head 1.3 states symmetry for all families of sets, `mixedVolume_comp_perm` has no polytope hypothesis, and the Conventions say "except symmetry". The text that would be right: "every mixed-volume statement except symmetry assumes nonempty polytopes".

## C04 — The Neighbours paragraph does not name GroebnerGeometry 1.9, which defines weight-initial forms on the polynomial ring

GroebnerGeometry (on main), 1.9, defines `weightInitialForm w f` for `f` in `MvPolynomial σ k` and `w : σ → ℕ`, the terms of greatest weight, and proves that it is multiplicative over a domain. `initialForm ν f` of 2.0 is the same construction on the Laurent ring with integer weights and least weight, and the route of 3.3 proves multiplicativity again ("proved here"). The carriers differ, so neither can be cited for the other, but a reader placing the roadmap should be told: one sentence in Neighbours saying that 2.0 is the Laurent form with integer weights and least-weight convention of GroebnerGeometry 1.9, and that the two agree on polynomials after `ν ↦ −ν`.

## N01 — Six Checks report runs on random instances that a reader cannot recompute

The third Check of 2.1, the fourth of 2.3, the first of 2.4, the third of 2.5, the fourth of 2.6 and the first of 3.3 give a number of random cases and "equal in each", with no instance. Each would test something if it gave one explicit instance with its two values; the record of the runs fits the description, where it already is.

## N02 — Two `*Needs:*` lines omit inputs their routes name

The route of 3.4 uses nonnegativity of the mixed volume ("`MV(Q) > 0` (1.3)") and its line lists no 1.3. The route of 2.2 names `finite_of_finite_type_of_isJacobsonRing` and `TauCeti.Place.valuation_laurentSeriesExpansion`, which its line does not list.

## N03 — "no compactification enters … a route" follows a sentence saying the route of 2.5 uses a partial compactification

Scope, lines 1081–1084, and the opening of Layer 2. "No complete compactification" or "no toric variety" says what is meant.

## N04 — Two sentences say which texts were read

"the global form read here is arXiv v5" (2.4, line 517) and "Both arXiv versions were read" (References). The locators already say which version each refers to.

## N05 — The product step of 2.3 has a pinned name

The exact sequence `0 → B/g′ → B/(g g′) → B/g → 0` for a non-zero-divisor is Mathlib's `Ring.ord_mul` (with `Ring.ord R x` the length of `R/(x)`); the pinned Tau Ceti states the two-equation case as `TauCeti.length_quotient_span_pair_mul_eq_add_of_mem_nonZeroDivisors` (`TauCeti/RingTheory/Intersection.lean`). Naming them in the route would spare an implementer the search.

## Earlier findings

- R01 (routes of the root counts rest on unplanned results): repaired. Layer 2 now states them as targets: "This layer holds the inputs of the routes of Layer 3: initial forms along branches of curves in the torus, the existence of branches, the properties of multiplicities, orders of functions on curves, the behaviour of root counts in one-parameter families, and the two facet formulas." Each has hypotheses, a locator and a `*Needs:*` line, and each route of Layer 3 names them.
- R02 (factor `n!` in the route of 1.3): repaired. "Nonnegativity: `MV` is the coefficient `v_{(1,…,1)} ≥ 0` of Theorem D.8".
- C01 (file of `Finset.sum_powerset_neg_one_pow_card`): repaired, `Mathlib/Data/Nat/Choose/Sum.lean`, "it is integer valued".
- C02 (fourth Check of 2.0): repaired, "the multiplicity is `⊤` at every common zero".
- C03 (Conventions on nonempty polytopes): repaired in the README, "except symmetry"; the description still has the old sentence (C03 above).
- N01, N02: repaired ("restated so that the file elaborates"; the module docstring opens "The roadmap is the README of this folder").

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.0 `mixedVolume` | `n = 0`; interval; unit square; cube; PaperLib definition at its commit | `1`; `b − a`; `4 − 2 = 2`; `6`; same sum divided by `n!` | agrees with Checks and (6), (7) |
| 1.1–1.3 | multiadditivity coefficient of `λ∏τᵢ`; `P₁ = ∅`; non-symmetric `ρ` | `n!·MV` both sides; `−1`; `2 ≠ 1` | true; R02 sentence now right |
| 2.0 definitions | `ν = 0`; `f = 0`; `S = ∅`; `(2,4)`, `(−1,0)`, `ℤ⁰`; `f₁ = f₂ = x − 1` | `f`; `0`; `sInf ∅ = 0`; no, yes, none; README-proper, not Mondal-proper | definitions determined; C01, C02 |
| 2.1 initial forms on a branch | `F = 1+x+y`, branch `(s⁻¹, −1−s⁻¹)`; `F = t x⁻¹ − 1`; `r F = 0` | coefficient of `s⁻¹`: `1 − 1 = 0`; `φF = 0` but form `−1`; forces `F = 0` | true over any field; hypothesis needed |
| 2.2 branches | `φx = 1+s`, `s`; `F = Xx − 1`, `c = 0`; `W = ∅`; `n = 0`; `m = 0` | weights `0`, `1`; branch `(s, s⁻¹)`; hypothesis empty; `W` closed, constant branch; constant branch | Lemma 2.16 (2), B.4, B.6 as cited |
| 2.3 multiplicities | `m = 0`; unit `g`; `((x−1)², x−1)`; inversion, `x − 2`; real `(x−1)²+(y−1)²` | `≥ 1` vs no `j`; `[g′] = 0 + [g′]`; `1 ≠ 2`; `1 = 1`; `⊤` | true; product and automorphism hold over any field |
| 2.3 orders on a curve | `((x²−y²+y³)²)`, `g = y`; `(x², xy)`, `g = y`; `g ∉ p` | `4 = 2·(1+1)`; `2 ≠ 1`, `g` a zero divisor; `0 = 0` | matches C.5 (78), v5 IV.24 (36); places normalized at the pin |
| 2.4 families | `x − t`; `(x−1)(x−1−t)`; `xᵖ − 1 − t`, char `p`; Mondal (12) pair; `(g, g)`, `g = 1+(t−1)x`; `n = 0` | hypothesis fails; `2 ≤ 2`; `p ≤ p`; `h₀ = (−5f₁, −f₂)`, counts `0 < 1`; all counts `0`; `1 ≤ 1`, vacuous | both true; C.9 (3), (4), v5 IV.32 (4), (5) |
| 2.5 facet formula | `n = 0`; `(x−2, y−3)`; `(y−x, (x−1)(x−2))`; `(x+y−1, y−3)`; `(f₀, 0, xᵃ)` | `max − min`; `1 = −(0 − 1)`; `2 = −(0 − 2)`; `1 = 1`; `0 = 0` | matches Corollary 3.21 (14) with `n → n+1` |
| 2.6 lattice facet formula | `{2, 5}`; unit square; cube; pentagon; segment in a hyperplane | `3 = 3`; `2 = 2`; `3 = 3`; `12 = 12`; `−(cV − cV) = 0` | E.9 with `ν ↦ −ν`; v5 V.43 states both forms |
| 3.1 finiteness | `m = 0, n ≥ 1`; `(1+x+y, 1+x+y)` | degenerate, infinite; `x + y` vanishes at `(1,−1)` | Corollary 3.13 |
| 3.2 genericity | `m = 0`; `n = 0`; `a + bx` in two variables; constant | excluded by `hm`; no `ν ≠ 0`; degenerate, properly non-degenerate; non-degenerate | hypothesis is `m ≥ min{n, dim + 1}` of 3.9, 3.18 |
| 3.3 bound (headline) | `A₁ = ∅`; `n = 0`; hypotheses of 2.5 from proper non-degeneracy; `I = ∅` | `(0, xᵃ)`: `0 ≤ 0`; `1 ≤ 1`; `J` of size `n`, `n+1`, face dimension `≤ n`; `0 = vol{0}` | route closes; 3.14, (8) |
| 3.4 criterion (headline) | Claim: `ℓⱼ` on `L_b`; curve (11) at `t = 0, 1`; `(1+x+y, 2+x+y)` | proportional only if `Bⱼ = Aⱼ`, `(a/b)^{α−α′} = 1`; `h₀ = −in(gⱼ)(a) fⱼ`, `h₁ = fⱼ(b) gⱼ`; `0 < 1` | Theorem 3.7; hypotheses of 2.4 (second) met at `ε₁ = 1` |
| 3.5 Bernstein (headline) | `MV = 0`; `A₁ = ∅`; `n = 0` | count `0`; `⊤ ≠ 0`, excluded; `1 = 1` | (9); first conjunct follows from the second |
| 3.6 Kushnirenko (headline) | `n = 0`; `f₁ = f₂ = 1+x`; pentagon | `P = univ`, `1 = 1`; `0 = 0` but degenerate; `2!·6 = 12` | v1 3.27 lacks `Vol P > 0`, v5 VII.10 has it |
| 3.7 strict inequality | `f₁ = 0`; `f₁ = f₂ = 1+x+y` | `0 < MV`; `0 < 1` | Proposition 3.28 |

- Source locators checked against the text: 44 (v1: Lemmas 2.16, 2.20, 3.12, B.4, C.4, F.1, F.3; Propositions 3.14, 3.18, 3.20, 3.23, 3.28, B.6, C.3, C.8, C.9, E.8; Corollaries 3.13, 3.16, 3.21, C.6, E.9, F.4; Claims 3.15, 3.17, 3.19, 3.21.1, 3.22; Theorems 3.9, 3.11, 3.27; §3.4.3; Fact B.3; (14), (80), (83). v5: III.83, III.87, IV.23, IV.24, IV.25, IV.28, IV.32, V.36, V.43, VI.28, VI.33, VII.7, VII.10, VII.25).
- Library declarations opened at the pin: every Mathlib and Tau Ceti name of the supplier contracts was found (39 Mathlib, 15 Tau Ceti; `MeasureTheory.measure_preimage_add` is the additive form of `measure_preimage_mul`); `TauCeti.Place` (surjective valuation, trivial on `k`), `TauCeti.Place.ord` (`ord 0 = 0`), `TauCeti.IsFunctionField`, `TauCeti.IsPrimitive`, `Ring.ord_mul` read in full.
- Cross-roadmap citations resolved: 9 (IrreducibilityCriteriaAndPrimeDivisors 1.4 at its open head, with `AddMonoidAlgebra.newtonPolytope_mul`; ConvexAnalysisAndDuality 1.3 on main; NonnegativePolynomialsAndSumsOfSquares 1.2; ZeroDimensionalIdeals 2.1; GroebnerGeometry 2.7; MixedHodgeModulesAndIrregularHodgeTheory Layer 10; IntegralGeometryOfConvexBodies; ConeComplexesAndSubdivisions; GroebnerEliminationAndBezout, "Beyond this roadmap").
- Outside credits: 19 declarations found at the cited commits of formal-papers (`91adefe6`, Apache-2.0 licence file read), formal-papers-2023 and formal-papers-2025.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration of `Suggested.lean`: 29 warnings, all `declaration uses sorry`, no error. `#check @name` on the definitions and the Layer 2 theorems: types agree with the README; no binder lost (`k` is absent from 2.6 and from the lattice definitions, as it should be); no `set_option`, no sorry'd data. One-tactic probe (`rfl`, `simp`, `simp_all`, `infer_instance`, `exact?`) on the 29 theorems: none closes.
- Downstream use: Bernstein's theorem (3.5, from the Summary), 7 clauses: algebraically closed `k` → Mathlib `IsAlgClosed`; Laurent ring → Mathlib `AddMonoidAlgebra k (Fin n →₀ ℤ)`; nonempty finite supports → `Finset`, `hA`; generic coefficients → 2.0 `sparseSystem`, `MvPolynomial`; multiplicity and counts → 2.0, 2.3; all zeros isolated → equality of the two counts; mixed volume of lattice polytopes → 1.0, 2.0.
- Downstream use: Kushnirenko's criterion (3.6, from the Summary), 5 clauses: Newton polytope → IrreducibilityCriteriaAndPrimeDivisors 1.4; `vol P ≠ 0` → Mathlib `volume`; isolated count → 2.0; `n! vol P` in `ℝ≥0∞` → Mathlib; non-degeneracy → 2.0. Both are in `Suggested.lean` and elaborate.

Overlap check: read CombinatorialConvexPolytopes, IrreducibilityCriteriaAndPrimeDivisors, UnimodularTriangulationsAndKnudsenMumfordWaterman, IntegerHullsAndChvatalGomoryCuts, IntegralClosureOfIdealsAndReductions (the lists of roadmaps on main and by results are empty), and GroebnerGeometry, ZeroDimensionalIdeals, GroebnerEliminationAndBezout; shared: the Newton polytope of a Laurent polynomial and Ostrowski's theorem for it, owner IrreducibilityCriteriaAndPrimeDivisors 1.4 (cited); weight-initial forms, GroebnerGeometry 1.9 on the polynomial ring and this roadmap on the Laurent ring (C04); nothing else shared.

Source independence: 12 passages compared with 1 source in two versions (Mondal v1, v5), none shared beyond formulas and statements of a dozen words, and the routes of 2.3 (orders), 2.5, 2.6 and Claim 3.19 differ from the source's proofs; largest share Mondal, all of about 115 locators; contents compared with Mondal Chapters 2–3 and Appendices B–F: independent (Layer 2 gathers Chapter 2 §5, Appendices B, C, E and Chapter 3 §5.1; Layer 3 orders 3.13, 3.18, 3.14, 3.7, 3.5, 3.27, 3.28 as its `*Needs:*` lines force, where the source states 3.5 and 3.7 first).

Research link: The headline targets are the theorems of Bernstein (1975) and Kushnirenko (1976) in the characteristic-free form of Mondal (2021, Chapter VII; arXiv v1 Chapter 3), which that book uses for weighted Bézout theorems and counts on affine space; rests on the README's references and the source read.

## Not verifiable

- Bernstein (1975) and Kushnirenko (1976): cited for attribution only; the texts were not read, so the page ranges in the References were not checked.
- The description's statements about Tau Ceti after the pin (`TauCeti.LaurentRing`): not at the pin, not checked.
- The Checks that report runs on random instances (N01): the instances are not given, so they were not recomputed.

## Source issues

- **Error** in Mondal at Theorem 3.27 of arXiv v1 (Chapter 3, §7): the source says that when every Newton polytope is `P` the bound is attained exactly for non-degenerate systems, with no condition on `P`; it should be assumed that `P` has positive volume (for `f₁ = f₂ = 1 + x` in two variables both sides are `0` and the system is degenerate); affects a stated result; corrected in print at arXiv v5, Corollary VII.10.
- **Misprint** in Mondal at Proposition 3.23 of arXiv v1 (Chapter 3, §6): the source says the larger mixed volume has first argument indexed `j`; it should be indexed `1`; affects nothing.

## For the human reviewers

- Scope and boundary: GroebnerEliminationAndBezout (open, another author) lists the BKK bound under "Beyond this roadmap"; the description asks that author whether this roadmap may take it. No answer is recorded in the files.
- Licence: `mixedVolume` and the names `mixedVolume_const`, `mixedVolume_comp_perm`, `mixedVolume_nonneg` coincide with google-deepmind/formal-papers, `PaperLib/Geometry/Convex/MixedVolume/` (commit `91adefe6`, Apache-2.0 licence file present), on another carrier and normalization; the README discloses it.
- Reuse inside the project: `AddMonoidAlgebra.newtonPolytope` in `Suggested.lean` (lines 104–105) is a verbatim copy of the declaration of the open roadmap IrreducibilityCriteriaAndPrimeDivisors, on which this pull request depends.
- Sources: every locator is to one book (Mondal, Springer 2021, read as arXiv v1 and v5); the original papers of Bernstein and Kushnirenko are cited for attribution and were not read.

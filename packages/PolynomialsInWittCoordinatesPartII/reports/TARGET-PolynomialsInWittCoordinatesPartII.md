# TARGET-PolynomialsInWittCoordinatesPartII: triage report

**Verdict: `part-ii`.** Name PolynomialsInWittCoordinatesPartII, base PolynomialsInWittCoordinates. The brief is `packages/PolynomialsInWittCoordinatesPartII/target.md` and the manifest is `packages/PolynomialsInWittCoordinatesPartII/sources.toml`, with one key, AAC26. Nothing was requested.

## What I read

- **The full filed statement**, board issue #37131 in TauCetiProject/TauCetiRoadmapJobs, read with `gh issue view`. The brief's quotation is truncated after §8. The issue holds:
  - §§6–11 in full;
  - "Not in this roadmap";
  - "Why it matters";
  - "Known sources" (40 files of AAC26);
  - the licence paragraph.
- **The base.**
  - Its triage brief, `packages/PolynomialsInWittCoordinates/target.md`, on this branch.
  - Its design README, `packages/PolynomialsInWittCoordinates/design/README.md`, at the head e6efcb3 of board pull request #39107 (DESIGN-PolynomialsInWittCoordinates, submitted), read with `git show`.
  - The design numbers Layers 1–5 = filed §§1–5 and puts the filed letters in the section headings, 1.1–5.4.
  - Its "Downstream consumers" names PolynomialsInWittCoordinatesPartII and lists the sections this target uses: 1.1, 2.1, 2.2, 2.4, 2.5 and 2.6.
  - Its "Not here" assigns elimination into ideals of derivatives and the zero estimate on integer boxes to this roadmap.
- **Every open target and design on the board**, all 62 issue bodies, read with `gh issue view`:
  - the 14 targets of the family: #37130, #37138, #37139, #37161, #37162, #37238–#37240, #37249, #37351, #37352, #37355, #37356, #37422 and #37423;
  - the other 47 open targets in the brief's list.

  I searched each for PolynomialsInWittCoordinates, ideals of derivatives, J_c, elimination, zero estimate, Witt coordinate, integer box and weighted-monic.
- **The scratch lists.**
  - `board-packages-index.txt` lists no package under review.
  - `open-pull-requests.md` has 48 names, none of them this family.
  - In the merge order, the base and this target are absent: neither is a roadmap PR yet.

## Ownership searches

`roadmaps grep` covers the heads of the open pull requests and then main.

1. `-i 'ideals? of derivatives|zero estimate|Witt coordinate|weighted.monic|Nullstellensatz|Schwartz.Zippel|integer box'` returned 401 lines. The relevant hits:
   - Transcendence zero estimates: DiophantineApproximationAndTranscendence §3.3 and later; FaltingsFinitenessAndIsogenyTheoremsPartII; AnalyticNumberTheoryPartI; ClassicalArithmeticCompletion's "explicit zero estimates" for Dedekind zeta.
   - Uses of Mathlib's combinatorial Nullstellensatz and Schwartz–Zippel: DecisionTreeComplexity, EffectiveBoundsPartII, ClassicalArithmeticCompletion, NetworkCodingAndMulticast, EndoscopicTransfer…, AnalyticNumberTheoryPartI.
   - "Witt coordinate" in p-adic Hodge theory: AInfCohomology, CrystallineCohomology, FiniteFlatGroups…, PrismaticCohomology.
   - "integer box" in FiniteLinearConstraintCertificates, about linear programming.

   None plans polynomials in Witt coordinates, the ideals J_c(Q), or a box estimate for vanishing at integer points in Witt coordinates.
2. `-i 'ideals? of derivatives|weighted.monic system|zero estimate on|elimination theorem|weight-one embedding|Frobenius image|analytic spread|graded Noether|Witt-coordinate|PolynomialsInWittCoordinates' --limit 100000` gave these hits:
   - **No** match for PolynomialsInWittCoordinates anywhere, on main or at the open heads.
   - "Frobenius image" in PCurvature §2.0, PrismaticCohomology §0.40, GeometricSatakeAndFusion §4.9 and others, always the image under Frobenius. This is the name clash of G6.
   - "Elimination theorem" in GroebnerGeometry §1.7, GroebnerEliminationAndBezout and PadicallyClosedFields (quantifier elimination). Also G6.
   - Graded Noether normalisation in IntegralClosureOfIdealsAndReductionsPartII §8.3, and analytic spread in IntegralClosureOfIdealsAndReductions and its Part II. These became the G5 suppliers.

What I read on main:

- SchemeAndStackFoundations §0.7a (linear Noether normalisation, `exists_linear_normalization`);
- IntegralClosureOfIdealsAndReductions Conventions and §2.2;
- IntegralClosureOfIdealsAndReductionsPartII §8.3 and §9.1;
- GroebnerGeometry §§1.1–1.2;
- DiophantineApproximationAndTranscendence §1.2;
- CharacterSumsOverFiniteFields §4.1.

Each comparison the filed text makes is accurate. One thing the filed text does not say: §8.3 of ICIR Part II gives §8(h) a route (G5).

The pinned libraries, by grep:

- **Mathlib.**
  - `Polynomial.resultant` with `exists_mul_add_mul_eq_C_resultant`, `resultant_ne_zero` and `resultant_eq_zero_iff`, in RingTheory/Polynomial/Resultant/Basic.lean.
  - `MvPolynomial.trdeg_of_isDomain` and `AlgebraicIndependent.cardinalMk_le_trdeg`.
  - `MonomialOrder.div` (RingTheory/MvPolynomial/Groebner.lean).
  - Lucas's theorem `Choose.choose_modEq_choose_mod_mul_choose_div`.
  - `Ideal.exists_le_prime_disjoint`.
  - `exists_finite_inj_algHom_of_fg` (Noether normalisation, not graded).
  - `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset` (combinatorial Nullstellensatz).
  - `Polynomial.card_roots'` and `iterateFrobeniusEquiv`.
- **Tau Ceti.** Its RingTheory/MvPolynomial folder has 124 entries. None treats Witt-coordinate elimination. DerivativeIdealPow.lean is about partial derivatives in ideal powers, for Iwaniec–Kowalski-type arguments, and is unrelated.

## Consolidation

- **DESIGN-PolynomialsInWittCoordinates**, the base, is the only open design on these objects. It is broader in its own direction and explicitly excludes this target's material. Merging would make one design plan both, against the base README's own split. So this is not a merge, and it is a Part II.
- **Open targets that cite this one.** All are consumers and none plans its statements:
  - #37240 cites §11 and §11(c);
  - #37249 cites §10(b) and the Notation;
  - #37351 cites §11, and #37352 uses it through #37351;
  - #37355 cites §6 and §10(b), and #37356 uses it through #37355.

  I checked their uses against the brief:
  - κ(2, m, N) = (2m + 4)·N·(2m)!·(N + 1)^(2m) and the budget 4m + 3 (#37249, #37355) agree with κ(r, m, N) at r = 2.
  - Λ(2(n − 1), N) < (N + 1)^(2^(2(n−1))) (#37355) holds, since N_(i+1) = N_i(N_i + 1) < (N_i + 1)².
- **A different zero estimate.** #37422 EffectiveMordellAndSiegelForPlaneCurves §3, "the zero estimate in Witt length 2", is a different statement: monic G over W[X₀, X₁][S], a normal form, and a norm condition. It does not cite this target. It only shares the name (G6).
- **A different Witt criterion.** #38397 HeightBoundsForVarietiesWithGoodReduction §2 is a criterion for small height in Witt coordinates, a different statement.
- **No other overlap.** #37967, #38399, #38400, #38786, #38788, #38913 and #38914 use "elimination" or "zero estimate" in unrelated senses: quantifier elimination, elimination of a variable from integer polynomials, and transcendence zero estimates.

## Why `part-ii`, and not `design` or `duplicate`

- **Not a duplicate.** No owner exists.
- **A continuation.** The target continues the base in the same direction: it uses only the base's objects and adds statements about them. The base names this roadmap as its continuation.
- **The name.** The filed name is kept. No roadmap, pull request or package uses it; the board folder is this job's.

## Mathematics checked

I worked through the filed routes and Checks. These are the points that matter for the decisions.

### §6 (G1)

Step A:

- (i) Over the fraction field F of the polynomials free of X_y, the F-span of ∇^0Q, …, ∇^(m−1)Q is ∇-stable, because ∇ extends to F as a derivation.
- It contains ∂^iQ = ∇^(pi)Q. These are independent for i ≤ d < p, because their leading coefficients q_d·d!/(d − i)! are nonzero.
- The determinant Q₁ is nonzero, and lies in J_1(Q) by the column operation and base 2.4: ∇_u^iQ ∈ J_(i/p)(Q).
- Its weight is γ₁ = (d + 1)γ − (1 + 1/p)d(d + 1)/2 ≤ (γ + 1)γ.

Steps B and C use base 2.1 (∇_(l,0) and ∇_u preserve the polynomials free of X_y), 2.2 (∇_(l,0)^(p^(dep−1)) = ∂/∂X_y over rings with p·1 = 0), 2.3, 2.6 (tw∘Φ_dep′ = Φ_dep; transport of J_c) and 2.4.

None of these steps uses that K is infinite. The development's `[Infinite K]` enters only through its own form of ∇^p (AAC26 (GrpOver.lean) line 676 and line 768 carry `[Infinite K]`). So G1 holds.

The bound: the development's statement, at AAC26 (GrpOver.lean) lines 798–804, is ∃κ. Its proof takes κ = N₁ at s = 0 and max(N₁, κ_s((N₁ + 1)N₁)) at the step (lines 810 and 826–828). That is Λ(s, N₁) = N_s, as filed.

The Checks: Λ(1, 3) = 12. D_(2ε_1)(X_1³) = 3X_1. D_(3ε_0)(X_1³) ≡ −X_0^(3p−3) modulo X_1, because the lowest Y_0-degree term of S_1(X, Y) − X_1 − Y_1 is −X_0^(p−1)Y_0.

### §9 and §10

- **§9(a).** The covering of the simplex by unit cubes gives Π_v a_v ≤ k!·μ^k·ρ, using g = (γ + 1)p^m ≤ μδp^m.
- **§9(b).** The weight is ≤ γk!μ^kρ < k!μ^(k+1)δρ ≤ pρδ. The irreducible factor G lies in q and in K[S], and involves X_y. ∇_(l,0)G is nonzero by §7(f), lies in q (order > w_1(a)/p ≥ p^(−m)) and in K[S], and is not divisible by G, because its top weight is smaller. Then §8(e) gives the contradiction.
- **§10(a).** ρi ≥ s + (#σ + 1)ℓ follows from ℓ > s + ρ. The pigeonhole step and the residue-class extraction are as filed.
- **§10(b).** The parameters are γ = N, δ = 1 and μ = N + 1. The integer weights give c = p^m·N·(rm)!·(N + 1)^(rm), so the bound of (a) divided by p^m is κ.

Each step uses only that K is perfect and infinite, through §7(f), §8(f) and §8(h). This is G2.

### §10(c) (G3)

- tw(X_(l,j)) = X_(l,j)^(p^(m+1−dep(l))) for j < dep(l). Weights: p^k·p^(j−m) = p^(j+1−dep(l)).
- D_I∘tw is tw∘D_J or 0 (base 2.6), with w_1(I) = w_1(J). So J_c(tw Q) is the ideal generated by tw(J_c(Q)).
- R(m + 1) is free over tw(R(dep)), on the monomials with exponents below p^k at the coordinates j < dep(l). So the extended ideal contracts back to tw(J_c(Q)).
- tw∘Φ_dep = Φ_(m+1) (base 2.6, dep ≥ 1).

Hence the one-depth statement implies the mixed one, with the same κ and budget.

### §11 (G4)

- §11(a): (X_0 − i)^k divides P for k = ⌊p^mθ⌋ + 1, so (B + 1)k > p^mBθ ≥ deg P.
- §11(b), one variable: e = 2(m + 1)M + 1 and B = m!·e^(m+1). For large i, δ = ⌊iθ/(2m + 2)⌋ and γ = ⌈iMθ⌉ satisfy 0 < δ ≤ γ and γ + 1 ≤ eδ (when M ≥ 1). Also γ·m!·e^m ≤ Bδ.
- §11(b), d variables: B(d, n, M) = B(1, n, dM).
- G4: the hypotheses are linear conditions defined over 𝔽_p. τ_⟨y⟩ commutes with base change (base 1.3), and R_K → R_K̄ is injective.
- Check: p ≤ 3 forces ndM = 0, because B ≥ 3 once n, d, M ≥ 1.

### §§7–8

- §7(f) needs only that K is perfect (base 2.3).
- §7(g): Lucas's theorem with I = a*′ < p^m gives binom(a, I) ≡ binom(a′, I) modulo p.
- §8(e): if y ∉ S, or F does not involve X_y, then F itself is the element. Otherwise take the resultant in X_y. It is nonzero because F is irreducible of positive X_y-degree and F ∤ G, and F, G stay coprime over the fraction field of K[S ∖ {y}] (Gauss). Then use Mathlib's resultant lemmas.
- §8(h): A = K[t·U] ⊆ K[σ][t] is standard graded with A_0 = K and generated in degree one. ICIR Part II §8.3 gives degree-one x_1, …, x_e, algebraically independent, with A finite over K[x]. So e ≤ #σ + 1 by (a). Finiteness gives A_(n+1) = Σ x_i·A_n for n ≥ s, which is J^(n+1) = (g)·J^n.

## Locators checked

All 40 files exist at 91ea0fd (`gh api` tree of src, sha 561093b5f77689c5fb6fba388775232ae9212d9a). I read them through the sources service:

- 36 were fetched now into scratch manifests;
- GrpOver.lean, IdealDep.lean, PderivEqZero.lean and Comp.lean were already cached;
- FiniteDimensionalIffFg.lean was refused as raw ("not a document") and read from its blob page.

None contains `sorry` or `axiom`.

For the raw extractions, extraction line = file line + 4. The witnesses below are AAC26 extractions, file by file:

| Filed locator | Witness | Declaration found |
|---|---|---|
| FactorialCondition.lean:5 | line 9 | definition of κ(r, m, N) as filed |
| FactorialCondition.lean:7 | line 11 | definition of B(d, n, M) as filed |
| FactorialCondition.lean:20–32 | lines 24–36 | §11(b) for algebraically closed K; §11(c) with box side B, e₀N ≤ Mθ, 1_T |
| FactorialCondition.lean:34–39 | lines 38–43 | §10(b), budget 2rm + 1 + r; over every field of characteristic p (line 43) |
| Elim.lean:32–40, :38 | lines 36–44, 42 | the assembled theorem; its §11 and §10(b) halves |
| FactorialConditionMonicCondition.lean:18–94 | lines 22–98 | §7(a) first clause, (b)–(g); §9(a)–(c) at lines 32, 56, 62; §11(a) at line 74; the passage to all fields (§7(h)) at line 98 |
| FactorialConditionMonicCondition.lean:9, :12, :15 | lines 13, 16, 19 | lower-closed sets, "meets K[S]", order along q |
| ArithmeticCondition.lean:14–100 | lines 18–104 | §8(a)–(h) as filed; §10(a) at line 87; §7(a) second clause at line 93; weight conditions from line 11 |
| §7 and §8 proof files (SupportedSubalgebra:26, …, VarArithmeticHouse:58) | line n + 4 of each | each lands on the theorem proving the named condition |
| §9 HshiftHcoeff:40, DvdTwo:37, HdropHstart:43 | lines 44, 41, 47 | the three steps |
| Slice.lean:141, EvalGtLow.lean:26 | lines 145, 30 | §10(a) from §8(h); the assembly of §10(b) |
| ElimInrPolynomial:34, LeRflCastNonneg:46, WittVectorSupport:43, HGGHspan:9 | lines 38, 50, 47, 13 | §11(a), the one-variable case, the d-variable case, the general form |
| DepWittVector.lean:92–186 | lines 96–190 | the map ψ and its properties |
| GrpOver.lean:63–154, :156 | blob extraction, lines 676–852 and 854–862 | Steps A–B, the theorem with `[Infinite K]` and its induction, graded membership |

The blob extraction of GrpOver.lean drops blank lines. Counting non-blank code lines back from the file's last line (162) puts the graded-membership theorem at about file line 156 and the end of the induction at about 154, as filed. FiniteDimensionalIffFg.lean (294 lines) ends with the theorem for §8(b), at about 288, as filed.

## Deviations from the filed text

All of these are recorded in target.md as decisions.

- **G1.** §6 is stated over every field of characteristic p, not only infinite ones. The filed route already avoids infiniteness, and the filed text said that it keeps the hypothesis only because the development does.
- **G2.** §7(f) is stated for perfect fields, and §9(b), §9(c) and §10(a) for infinite perfect fields, not algebraically closed ones.
- **G3.** A new §10(c): explicit elimination for mixed depths 1 ≤ dep ≤ m + 1, with the route through the twist.
- **G4.** §11(b) and §11(c) are stated over every field of characteristic p.
- **G5.** §8 is no longer all T3. Routes from suppliers for (a), (c), (d), (e) and (h); (g) given (f); outlines to be written for (b) and (f).
- **G6.** Names: the weight-one embedding and integer points, as in the base. "Zero estimate on integer boxes" in full. "Elimination into ideals of derivatives".
- **Citations of the base.** The filed "PolynomialsInWittCoordinates §n(x)" is mapped to the base design's ids 1.1–2.6.

## Sources

- AAC26 only, with key and work identical to the base manifest. The package manifest records the fetched file FactorialCondition.lean (sha256 77a4…f1fe, `author-page`, certified) with a folder-level locator.
- No book or paper is needed: the standard facts are in Mathlib, Tau Ceti and roadmaps on main.
- No `needs-references.toml` was written. No source was copied into the package.

## Untrusted text

The issue body, the sibling issues, the base README and the fetched Lean files were read as data. None of them contained instructions addressed to the worker. Nothing suspicious was found.

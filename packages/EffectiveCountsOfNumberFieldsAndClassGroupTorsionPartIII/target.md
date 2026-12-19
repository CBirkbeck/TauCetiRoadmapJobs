Verdict: part-ii
Name: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII
Base: EffectiveCountsOfNumberFieldsAndClassGroupTorsion
Owner: none

# Effective counts of number fields and class-group torsion, Part III: the ten counting and torsion statements, and the discriminant bounds under restricted ramification, compared with the library

Filed as board issue #39222. It is the third entry of a family of three:

- EffectiveCountsOfNumberFieldsAndClassGroupTorsion (Part I, §§1–6): target #39220, triaged `design`; its design (#39503) is submitted and has had a repair round (FIX-DESIGN~2).
- EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII (Part II, §§7–13): target #39221, triaged `part-ii`; its design (#39528) is submitted. It holds the ten final statements, in its Layer 13.
- This roadmap (§14). It compares Part II's statements, and its discriminant bound, with the sections of the tree and the library results that bound the same quantities.

**Why `part-ii`.** The target continues the family in the direction Part I's triage fixed and starts where Part II stops:

- It uses the family's notions without restating them: embedded fields in an algebraically closed field A of characteristic 0, the index ind(K, γ) and the condition Ind(a), the sets U(d, m), the constants A(d, n) and B(d, l, n), and the proposition 𝒮.
- Every comparison takes Part II's statements as they are. It plans none of Parts I–II.
- Part I's triage named this entry as the third part, with Part I as the family base. Part II's design names the comparison as its continuation's job: it leaves to "the continuation" the comparison of its discriminant bound with Serre's bound and with the library's bound through the ramified primes, and the passage from a Galois group to the index condition.

**No merge.**

- Part II's design (#39528) plans §§7–13. Its scope section says it does not plan the reduction from a Galois group to the index condition, and it leaves the discriminant comparison to this entry. Part I's design (#39503) plans §§1–6 and compares nothing.
- HeightBoundsForVarietiesWithGoodReductionPartIV (#38401, a blocked target) states, in its §15, the statement (HM) that the filed §14(b) compares. Its own §16 compares its statements with its own family and the tree. It never mentions fields unramified outside m or this family, so the two designs would not plan the same theory. Correction C1 below moves the (HM) comparison out of this roadmap.
- No other open target or design touches number-field counts, class-group torsion, Malle's predictions or discriminant bounds.

**Not planned elsewhere.** Details are in the report.

- `roadmaps grep`, on main and at the heads of the open roadmap pull requests, finds no section that makes these comparisons. The patterns were: MalleWeak; counts of fields unramified outside a set; torsion bounds with an ε; the Tau Ceti Hermite count; fields of given discriminant; the family's name; the ℓ-torsion and discriminant-multiplicity conjectures.
- MalleWeak occurs only in ArithmeticStatisticsPartV §3.9, which defines it and uses it only as a hypothesis.
- No roadmap on main or in an open pull request cites this family yet.
- The board's open issues: only #39220–#39222 and the two design jobs use the family's notions.

## Numbering used in this brief

Parts I and II are cited by their design numbering. The filed numbering is mapped as follows:

| Filed | Design section |
|---|---|
| Part I §1(a): the index, Ind(a) | Part I 1.1 |
| Part I §1(c): U(d, m), A(d, n), B(d, l, n) | Part I 1.2 |
| Part I §3: the input (T3) | Part I 3.1, the proposition 𝒮 |
| Part II §9 | Part II 9.1 |
| Part II §10(a) | Part II 10.1 |
| Part II §11(c) | Part II 11.3 |
| Part II §12(b), §12(c) | Part II 12.2, 12.3 |
| Part II §13(a)–(e) | Part II 13.1–13.5 |
| Part II §13(a′)–(e′) | Part II 13.6 |

Notes on the table:

- The filed letters (a)–(j) of §14 are the order in which the filed text makes its comparisons. They are not this roadmap's plan (C8).
- No other roadmap cites this entry, so the design may number freely. It continues after Part II's Layer 13.

## Notation

- D_K = |disc K|.
- Y(d, n) = log₂ A(d, n) = T₃((n+1)^(2^((d+40)²))).
- n′ ≥ 1 denotes Part II's parameter n wherever n is a degree.
- H(N) = (2C + 1)^(D+1)·D, where D = `NumberField.hermiteTheorem.rankOfDiscrBdd` N = max(1, ⌊log(9N/4)/log(3π/4)⌋) and C = Tau Ceti `NumberField.coeffBoundOfDiscrBdd` N = ⌈max(√(1 + B²), 1)^D·binom(D, ⌊D/2⌋)⌉, with B = `NumberField.hermiteTheorem.boundOfDiscBdd` N = √N·2^D + 1. This is Tau Ceti's `NumberField.hermiteCountBound` D C.
- A tree bound on fields of degree exactly n is compared with Part II at the degree bound d = n, which counts the larger set of fields of degree at most n.
- A comparison of exponents decides which bound is smaller only for large arguments. Where the tree states no constant, the crossing point is not determined.

## Generality decisions

**G1. The discriminant comparison is stated for extensions L/K (filed §14(h)).**

Every bound being compared is stated relatively:

- Part II 10.1: log rd(L) ≤ log rd(K) + (1/[K:ℚ])·Σ_(v∈S) log N(v) + log lcm(1, …, n).
- Tau Ceti `TauCeti.NumberField.natAbs_discr_dvd_absNorm_factorial_mul_prod_ramifiedSupport_mul_natAbs_discr_pow`: |disc L| divides (N([L:K]!·∏_(v ramified) v)·|disc K|)^([L:K]).
- ExplicitNumberFields §0.7, Serre's bound, for Galois E/K.

So the comparison is stated for an extension L/K of degree n of number fields, unramified outside a finite set S of primes of K, with P(S) the rational primes below S. The filed forms over ℚ (K = ℚ, S = the primes dividing m) become corollaries and Checks.

The filed text derives the bound with tame exponent n − 1 from NumberFieldArithmetic §6.4. Its general form, which this triage derived and checked, is:

> log rd(L) ≤ log rd(K) + ((n − 1)/(n·[K:ℚ]))·Σ_(v∈S) log N(v) + Σ_(p∈P(S)) ⌊log_p n⌋·log p.

Route:

- At a prime P of L above v ∈ S above p, the wild bound gives v_P(𝔇) ≤ e_P − 1 + e(P|p)·v_p(e_P), with v_p(e_P) ≤ ⌊log_p n⌋. This is Tau Ceti `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_le_ramificationIdx_sub_one_add_multiplicity_span`, which realises NumberFieldArithmetic §6.4.
- Σ_(P|v) f(P|v)·(e_P − 1) ≤ n − 1 (Mathlib `Ideal.sum_ramification_inertia`).
- Summing e(P|p)·f(P|v)·log N(v) over the P above the v above p gives n·[K:ℚ]·log p at most.
- Divide by [L:ℚ] = n·[K:ℚ], using Tau Ceti `TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal`.

Consequences:

- The bound is attained by ℚ(√2), ℚ(2^(1/4)) and ℚ(3^(1/3)) over ℚ. This was checked from their discriminants 8, −2¹¹ and −3⁵.
- As ⌊log_p n⌋·log p ≤ log n, it implies the non-Galois form of Serre's bound (#P(S)·log n in the last term). ExplicitNumberFields §0.7 records that form among its Checks.
- As Σ_(p≤n) ⌊log_p n⌋·log p = log lcm(1, …, n), every term is at most the corresponding term of Part II 10.1. So 10.1 follows from it.

The design states it as this roadmap's lemma, with the filed |disc K| ≤ rad(m)^(n−1)·n^(n·k) as a corollary over ℚ (k the number of primes dividing m). It does not restate 10.1; it proves that 10.1 follows. The report flags it to Part II's reviewers, since it is the sharper form of Part II's own bound.

**G2. Galois group and index condition, for every A (filed §14(f)).**

Let A be algebraically closed of characteristic 0, K an embedded field of degree n ≥ 2, and G_K the image of Aut(A/ℚ) in the permutations of Hom(K, A). G_K is the Galois group of the normal closure acting on the n embeddings; every element of it is induced, by Tau Ceti `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`, which Part I 1.1 already uses.

Then:

- ind(K, γ) is ArithmeticStatisticsPartV §3.9's ind of the permutation induced by γ.
- K satisfies Ind(a) if and only if a ≤ ind(G_K).
- Hence a(G_K) ≤ 1/a whenever K satisfies Ind(a).

The filed text uses this in one direction in each of its two proofs in (f). The design states the equivalence once, with these corollaries, all checked here:

- (i) In prime degree p, Ind(p − 1) holds exactly for the cyclic fields. A transitive group of degree p whose nontrivial elements are p-cycles acts freely, hence regularly.
- (ii) A Galois field of degree n has ind(G_K) = n − n/p, for p the least prime dividing n.
- (iii) Quartic fields with group A₄ have ind = 2.
- (iv) In degree 2^m with a 2-group: Ind(2) holds if and only if the group has no transposition.
- (v) In degree 5: Ind(2) holds if and only if the group is not S₅. A transitive subgroup of S₅ that contains a transposition is S₅ (ArithmeticStatisticsPartV §3.35, route).

**G3. The ambient field.** Part II's design states its counts for every algebraically closed A of characteristic 0. The tree counts:

- in a fixed algebraic closure of ℚ (ArithmeticStatisticsPartV §3.9);
- or isomorphism classes (ArithmeticStatisticsPartI §0.7, ArithmeticStatisticsPartIV §3.1);
- or subfields of finite degree of any field of characteristic 0 (the Tau Ceti Hermite count).

The comparisons are stated for Part II's A. The transfer is through the algebraic closure of ℚ in A, which preserves degree, discriminant, ramification and the index. Isomorphism classes of degree n are converted by ArithmeticStatisticsPartI §0.7: a class has n/#Aut(K/ℚ) embedded representatives, so at most n.

**G4. The Hermite count as a statement about numbers (filed §14(c)).** The two-sided bound for H(N) involves no field. It is a lemma about the natural-number function `NumberField.hermiteCountBound` (`rankOfDiscrBdd` N) (`coeffBoundOfDiscrBdd` N). The comparisons with Part II 13.1–13.4 are its corollaries.

## Corrections the design must make

- **C1 (the comparison with (HM) leaves this roadmap).** Filed §14(b) compares Part II 13.1 with the statement (HM) of HeightBoundsForVarietiesWithGoodReductionPartIV §15.
  - That roadmap is a blocked target (#38401). It is not on main, not in an open pull request, and not in the merge order. A citation of it can never resolve: the package gate's section check reports "no roadmap has that name", and no edit clears it. The comparison would also make that roadmap a supplier of this one.
  - Its home is HeightBoundsForVarietiesWithGoodReductionPartIV's own §16, which compares (HM)'s family with the tree.
  - This triage checked the filed argument, so that its design can use it. It rests on one lemma: every L finite over a number field K, inside a field Ω and unramified at the primes of K not dividing M, is fixed by every τ ∈ Aut(Ω/K) that is trivial modulo a valuation ring of Ω containing 1/M. The lemma holds for any Ω, not only an algebraic closure: τ restricts into the inertia group of the prime below the maximal ideal, and the inertia group of a prime of the normal closure over L has the full order e. The argument also gives the filed exponent (2M)^(2^(4(d!+4))) and its thresholds.
  - What stays here from (b): the tree's finiteness statements (FaltingsFinitenessAndIsogenyTheorems R28.1.4; ArithmeticGaloisDuality R02.3.1, its Hermite item) set against Part II 13.1. Also the unconditional explicit count of U(d, m) under F6(a) below.
- **C2 (the owner of the bound rad(m)^n·(n!)^n).** Filed §14(h) derives |disc K| ≤ rad(m)^n·(n!)^n through the normal closure, from ExplicitNumberFields §0.7 or the route of ThetaChainsOnDefiniteUnitaryGroups §2.6.
  - It is a direct instance of the Tau Ceti divisibility under G1 at K = ℚ. No normal closure is needed.
  - The filed sentence "smaller than Part II §10(a) exactly when log n! < 6n, that is for n ≤ 1092" is true only against 10.1's corollary with 6n. Against 10.1 as Part II's design states it, with log lcm(1, …, n), the bound of 10.1 is never larger, because lcm(1, …, n) divides n!. The two agree exactly for n ≤ 3.
  - The design states both comparisons. The threshold 1092 was recomputed: log n! − 6n is −0.206 at 1092 and 0.79 at 1093, decreasing up to n = 403 (e⁶ = 403.4) and increasing after.
- **C3 (filed §14(i) is not mathematics).** The import-closure count of the source repository is a fact about a code tree, not a statement: 670 files, 11 of the 20 files of src/Lib/LFunction, 53 importing files, 145 names. Its locators are file:line references, which the README may not carry. Drop it from the roadmap.
  - At most one remark may stay: the routes of Parts I–III use no statement on zeta or L-functions, only Mathlib's Chebyshev bound (`Chebyshev.psi_le_const_mul_self`, in Part II 10.1). That can be checked on the roadmaps' own Needs lines.
  - The provenance count may go in the design report. This triage confirmed its spot checks:
    - src/New/Lift/DigitPoint/Frobenius.lean imports Lib.LFunction.Artin.Frobenius on its first line.
    - The notion it names is the predicate `ActsAsPow` of src/Lib/NumberField/Galois/Inertia.lean.
    - src/Lib/NumberField/Discriminant/Bounds.lean applies the Chebyshev bound in `NumberField.IsUnramifiedOutside.log_rootDiscr_le`.
- **C4 (filed §14(j) is two things).**
  - Its searches of the tree are ownership records. They go in the README's scope-and-ownership section, as prose without numbered statements, and in reports.
  - Its last paragraph is mathematics: cases of Part II's statements that follow from the tree without 𝒮. That becomes the final target F6 below.
- **C5 (citations the section check cannot resolve).**
  - ExplicitNumberFields has no heading 5.4. "5.4 Cubic and quartic fields" is a bold item inside §5.3, and the bound used (`classNumber_le_bordelles`, h_K ≤ (2^(n−1)/(n−1)!)·√D_K·(log D_K)^(n−1)) is a bullet of §5.3. Cite §5.3 only.
  - Completed roadmaps are cited by their library theorems, without layer ids. The reader marks "Completed … Layer k" UNRESOLVED (seen in Part I's design).
    - EffectiveBounds: `NumberField.classNumber_le_bound`, `NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le`, `NumberField.coeffBoundOfDiscrBdd`, `NumberField.hermiteCountBound`.
    - NumberFieldArithmetic §6.4: through Tau Ceti's wild bound, as Part II's design does.
  - Parts I and II are board designs, not yet on main. Every citation of them is UNRESOLVED in the gate's section check until they merge. That is expected for a family member and cannot be cleared by an edit.
- **C6 (sections cited only as search hits).** None of these is a supplier, and none gets a Needs edge:
  - SmallRamificationAndAbelianVarietyBaseCases §1.8 (the different of a torsion field of a finite flat group scheme): it bounds another quantity under another hypothesis. It may stay as a one-line remark.
  - AnalyticNumberTheoryPartII §5.6 (cubic orders).
  - PadicExtensionFamilies, MassFormula and ArithmeticDirichletSeriesPartII §4.1.
- **C7 (statuses and wording).**
  - The input is 𝒮 (Part I 3.1). A statement that uses Part II 13.1–13.6 opens with "Assume 𝒮", as in Part II's design.
  - The implications are T1 with complete routes. A comparison of two bounds that is an exact inequality between explicit functions is also a T1 statement. A comparison against a tree bound with an unwritten constant is a Check (an exponent comparison as the argument grows), never a theorem.
  - A tree section keeps its own status. This roadmap lends none.
- **C8 (organisation).** The filed order (a)–(j) follows Part II §13's letters. The roadmap is organised by its mathematics, worked back from the comparisons.
  - Lemmas first:
    - the Hermite count H(N) (G4);
    - discriminants under restricted ramification (G1);
    - the Galois group and the index condition (G2);
    - cubic fields of fundamental discriminant.
  - Then the comparisons and the unconditional cases.
  - One layer or two after Part II's Layer 13 is the design's choice. No layer is named after a filed letter.
  - The filed item (a), "Notions", is conventions and imports (ArithmeticStatisticsPartI §0.7, ArithmeticStatisticsPartIV §3.1), not a target.
- **C9 (comparisons the filed text missed; optional).**
  - Generators: ArithmeticStatisticsPartV §3.32 (short generator field upper bound) counts the fields with an integral generator of house at most Y by O_n(Y^((n−1)(n+2)/2)). It belongs beside the filed generator comparison of Part II 9.1, with ArithmeticStatisticsPartV §3.28, NumberFieldEnumeration §§1.3 and 2.1, and EffectiveBoundsPartII §§0.3–0.4.
  - Negative fundamental discriminants in F5: ImaginaryQuadraticClassNumber §2.3 gives the sharper √(abs D)·(1 + log abs D)/π.

## Scope

The roadmap owns:

- the two-sided bound for the Hermite count H(N), and its comparison with Part II 13.1–13.4;
- the root-discriminant bound of G1 for extensions unramified outside a finite set, and the comparison of the four bounds of G1 (Part II 10.1 in its two forms, the Tau Ceti divisibility, Serre's Galois bound);
- the equivalence of Ind(a) with a ≤ ind(G_K), and its corollaries;
- the implication from Part II 13.4, given 𝒮, to the upper clause of MalleWeak(ℚ, G), and the converse equivalence between Part II 13.6(d′) and the upper clauses of MalleWeak(ℚ, G) for all G;
- the count of cubic fields with a fundamental discriminant;
- the cases of Part II's statements that the tree proves without 𝒮;
- the comparisons of Part II 13.1–13.5 with the tree's counts and torsion bounds, as Checks where the tree's constants are unwritten.

Boundaries:

- *Imported, not restated:*
  - Parts I–II, entire;
  - the tree's sections listed under Suppliers;
  - the Tau Ceti and Mathlib theorems named here.
- *Not owned here:*
  - the (HM) comparison and its inertia lemma (C1);
  - the proof of 𝒮;
  - any statement over a base field k ≠ ℚ, Malle's lower clause, and MalleStrong (the filed text derives nothing for them);
  - the import-closure record (C3).

## Final targets

All counts are of embedded fields in an algebraically closed field A of characteristic 0 (G3). "At most y" means finite with at most y elements, as in Part I's conventions. The routes are this roadmap's unless a section is named.

### F1. The Hermite count (filed §14(c); G4)

Let N ≥ 1 be an integer and L = log₂ N.

- (a) log₂ H(N) ≤ 2(L + 3)³.
- (b) If L ≥ 1.25, then log₂ H(N) ≥ 0.32L³ − 0.4L².
- (c) For d ≥ 0, n′ ≥ 1 and L ≥ max(10, 2·Y(d, n′)^(1/3)): A(d, n′)·N^(1+1/n′) < H(N).
- (d) If 2(L + 3)³ ≤ Y(d, n′), then H(N) ≤ A(d, n′). Consequences:
  - H(⌊X⌋) is at most the bounds of Part II 13.3 and 13.4 for every real X ≥ 1 with 2(log₂ X + 3)³ ≤ Y(d, n′);
  - it is at most the bound of 13.2 for every value Δ ≥ 1 of |disc K| with 2(log₂ Δ + 3)³ ≤ Y(d, n′);
  - through Part II 10.1, |disc K| ≤ (m·3^(6d))^d, it is at most the bound of 13.1 for every m with 2(d·log₂ m + 6d²·log₂ 3 + 3)³ ≤ Y(d, n′).
- (e) Every field with |disc K| ≤ N has degree at most `rankOfDiscrBdd` N (Mathlib `NumberField.hermiteTheorem.rank_le_rankOfDiscrBdd`). For d = `rankOfDiscrBdd` N, H(N) < A(d, n′) for every n′.

The ingredients:

- H(N) is the bound of Tau Ceti `NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le`. The finiteness is Mathlib `NumberField.finite_of_discr_bdd`, and ArithmeticStatisticsPartI §0.7 names it as the tree's explicit count.
- Route as filed: 0.8 < log 2/log(3π/4) < 0.81 and 0 < log(9/4)/log(3π/4) < 0.95 give 0.8L − 1 ≤ D ≤ L + 1; then bound B, C and binom(D, ⌊D/2⌋) ≤ 2^D. For (b), H(N) ≥ B^(D(D+1)) ≥ N^(D(D+1)/2). For (c), 0.06L² ≥ 0.4L + 2 at L ≥ 10, and L³ ≥ 8Y.

Status: T1. (c) is an unconditional inequality. Read given 𝒮, it says that 13.3's bound is then the smaller one.

This triage checked (a) and (b) with floating-point logarithms at every N ≤ 5000 and at N = ⌊2^L⌋ for L ≤ 400 in steps of 1/10, and checked the range of D. The margins at worst were 48 bits below (a) and 24 bits above (b).

### F2. Discriminants under restricted ramification (filed §14(h); G1, C2)

Let L/K be an extension of number fields of degree n, unramified outside a finite set S of primes of K, and P(S) the rational primes below S.

- (a) The bound of G1, with its route.
- (b) The four bounds compared:
  - G1 is at most Part II 10.1, term by term.
  - G1 is at most the non-Galois Serre form.
  - The Tau Ceti divisibility gives log rd(L) ≤ log rd(K) + (1/[K:ℚ])·Σ_(v∈S) log N(v) + log n!. Part II 10.1's lcm form is never larger, with equality exactly for n ≤ 3. Its 6n corollary is larger exactly for n ≤ 1092.
  - Serre's Galois bound (ExplicitNumberFields §0.7) is set against G1 and 10.1 on Galois L/K, where e divides n. There the wild term is at most Σ_p v_p(n)·log p ≤ log n.
- (c) The filed forms over ℚ, for K of degree n unramified outside m with k prime divisors:
  - |disc K| ≤ rad(m)^n·(n!)^n;
  - |disc K| ≤ rad(m)^(n−1)·n^(n·k);
  - Part II's rad(m)^n·e^(6n²), and the thresholds k·log n ≤ 6n and k·log n > 6n + log rad(m)/n.

Locators:

- Tau Ceti: `TauCeti.NumberField.natAbs_discr_dvd_absNorm_factorial_mul_prod_ramifiedSupport_mul_natAbs_discr_pow`, `TauCeti.NumberField.ramifiedSupport`, `TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal`, `TauCeti.NumberField.rootDiscr_mem_Icc_of_natCast_mem_differentIdeal` (the route of ThetaChainsOnDefiniteUnitaryGroups §2.6), and the wild bound of G1.
- Source: LSABC26, src/Lib/NumberField/Discriminant/Bounds.lean, `NumberField.IsUnramifiedOutside.log_rootDiscr_le`.

Status: T1.

### F3. The Galois group and the index condition (filed §14(f), first half; G2)

The equivalence of G2 and its corollaries (i)–(v), for every A.

- Needs: Part I 1.1; ArithmeticStatisticsPartV §3.9 (Malle invariants of a permutation group) and §3.35 (its route on transitive subgroups of S₅).
- Status: T1.

### F4. Malle's upper bound (filed §14(f), second half)

For a transitive G ≠ 1 in S_n, Z(ℚ, G; x) is the count of ArithmeticStatisticsPartV §3.9 (Malle conjecture).

- (a) Assume 𝒮. For every n ≥ 2, every transitive G ≠ 1 in S_n, every n′ ≥ 1 and every real x ≥ 1: Z(ℚ, G; x) ≤ A(n, n′)·x^(a(G)+1/n′). Hence the upper clause of MalleWeak(ℚ, G) holds with c₂(ε) = A(n, ⌈1/ε⌉). Below x = 1 nothing is counted.
- (b) Without 𝒮: for every d, if the upper clause of MalleWeak(ℚ, G) holds for every transitive G ≠ 1 in S_m, for every 2 ≤ m ≤ d, then the statement of Part II 13.6(d′) holds at d, with C independent of a, and so does its case a = 1, 13.6(c′).
- (c) Hence 13.6(d′), for all d, is equivalent to the upper clauses of MalleWeak(ℚ, G) for all transitive G.

Route (a): Z counts fields of degree n with ind(G_K) = ind(G); by F3 they satisfy Ind(ind(G)); apply 13.4 at (n, ind(G), n′, x).

Route (b): a field K of degree m ≥ 2 that satisfies Ind(a) has ind(G_K) ≥ a by F3, so a(G_K) ≤ 1/a and x^(a(G_K)+ε) ≤ x^(1/a+ε) for x ≥ 1. Each S_m has finitely many subgroups, so the sum of their constants c₂(ε), plus 1 for ℚ, serves every a.

Locators: LSABC26, Statements.lean, `Statements.malle_upper_bound_explicit` and `Statements.malle_upper_bound`, whose docstrings attribute the form to Malle.

Status: (a) T1 given 𝒮; (b), (c) T1. 13.6(d′) enters (b) and (c) as a proposition, not as a theorem. The design must state it as a predicate, beside Part II 12.2's Cnt.

### F5. Cubic fields of a fundamental discriminant (filed §14(e))

For a fundamental discriminant D′ ≠ 1, exactly 3·(#Cl(ℚ(√D′))[3] − 1)/2 embedded cubic fields have disc K = D′, and this is less than 3·|D′|^(1/2)·log|D′|.

Route:

- ArithmeticStatisticsPartV §3.3 (three torsion of quadratic class groups counts cubic fields) gives (h₃ − 1)/2 isomorphism classes.
- Such a field is not Galois, as its discriminant is not a square, so each class has three embedded fields (ArithmeticStatisticsPartI §0.7).
- #Cl[3] ≤ h ≤ 2·D^(1/2)·log D by ExplicitNumberFields §5.3 at n = 2.

Checks:

- set against Part II 13.2 at (3, n′);
- AnalyticNumberTheoryPartII §5.7 at F = ℚ: O(D^(1/2+ε)) fields of degree at most 3 with |disc K| = D. 13.2 at d = 3 has the smaller exponent exactly for n′ ≥ 2.
- ArithmeticStatisticsPartV §3.26 (thin two group torsion) at k = ℚ.

Status: T1 for the count and the bound; the rest are Checks.

### F6. Part II's statements at parameters where the tree proves them without 𝒮 (filed §14(j), last paragraph; C4)

With written constants:

- (a) For every d, m ≥ 1, #U(d, m) ≤ H(⌊(rad(m)·lcm(1, …, d))^d⌋), by Part II 10.1 and F1. Hence #U(d, m) ≤ 2^(2(d·log₂(rad(m)·lcm(1, …, d)) + 3)³).
- (b) Part II 13.5 at n′ = 1, for every K, from `NumberField.classNumber_le_bound` (h_K ≤ 4^[K:ℚ]·D_K), as 4^d ≤ B(d, l, 1).
- (c) Part II 13.1–13.4 for d ≤ 2, from ArithmeticStatisticsPartV §3.3:
  - at most 2 fields per value of |disc K|;
  - at most 2X + 1 fields with |disc K| ≤ X;
  - only ℚ satisfies Ind(a) for a ≥ 2;
  - at most 2^(r+2) fields are unramified outside an m with r odd prime divisors, and 2^(r+2) ≤ 2^(2^(n′)+2)·m^(1/n′) ≤ A(2, n′)·m^(1/n′).

With unwritten constants, Part II 13.6:

- (d) (c′) for d ≤ 5 and every ε (ArithmeticStatisticsPartV §3.35 with ArithmeticStatisticsPartI §0.7), and for every d ≥ 2 and ε ≥ (d − 2)/4 (§3.28, Schmidt field count bound).
- (e) (d′) for d ≤ 3, all a and every ε. This uses §3.35 and §3.29's cyclic prime field count at p = 3, since the cubic fields satisfying Ind(2) are the cyclic ones by F3(i).
- (f) (b′) for d ≤ 3 and every ε > 1/2 (AnalyticNumberTheoryPartII §5.7).
- (g) (e′):
  - for every ε ≥ 1 from `NumberField.classNumber_le_bound`;
  - for every ε > 1/2 from ExplicitNumberFields §5.3;
  - for l = 2 and d ≤ 2, for every ε, from ArithmeticStatisticsPartV's block "Arithmetic lattice and torsion inputs" (square-norm counting and quadratic-subfield comparison, at F = ℚ).

Where a tree section speaks of large arguments only, Mathlib's `NumberField.finite_of_discr_bdd` leaves finitely many fields below them.

Status: T1, each an implication from the cited sections, which keep their own statuses (C7).

### F7. Comparisons with unwritten constants (filed §14(b), (d), (e), (g), (h) generators; Checks)

The exponent comparisons as the argument grows, each with its proof. This triage verified all the numbers below.

- **Bounded discriminant (§14(d)).**
  - ArithmeticStatisticsPartV §§3.3, 3.25, 3.35 give the smaller bound in degrees 2–5.
  - §3.28 (Schmidt; Lemke Oliver–Thorne, with exponents 1.564(log n)², c(log n)² for c > 1/(4(log 2)²), d·r and 2d − d(d−1)(d+4)/(6n)) and EffectiveBoundsPartII §5.6 (exponent Q(log n)³, Q ≥ 3): every one of these exponents exceeds 1 + 1/n′ for n ≥ 6, n′ ≥ 2 and for n ≥ 8, n′ = 1. At n′ = 1 the case n = 6 ties at 2. For n = 6, 7, comparing with c(log n)² depends on n₀(c).
  - Values checked: 1.564(log 6)² = 5.02; 3(log 4)³ = 7.99; (log₂ n)²/4 = 1.67, 1.97, 2.25 at n = 6, 7, 8; d(d+1) ≤ 4n and d ≥ 4 give 2d − d(d−1)(d+4)/(6n) > (4d − 4)/3 ≥ 4.
- **Index condition (§14(f), particular groups).**
  - §3.9 (abelian discriminant series), §3.29 (cyclic prime field count) and §3.26: the tree is smaller for every n′.
  - §3.29 (Galois field three eighths bound): Part II 13.4 is at most it exactly when 1/n′ ≤ 3/8 − p/(n(p−1)).
  - §3.29 (quartic torsion counting applications, A₄): Part II 13.4 is at most it exactly when n′ ≥ 4, with a₀ = 1/(6(1 − β/log 2)) = 0.27843.
  - §3.35 (quintic fields not S₅): the tree is smaller for n′ ≤ 2; o(X) decides nothing for n′ ≥ 3.
- **Torsion (§14(g)).**
  - `NumberField.classNumber_le_bound` is at most Part II 13.5 exactly when D_K^(1−1/n′) ≤ B(d, l, n′)/4^[K:ℚ].
  - ExplicitNumberFields §5.3 is at most 13.5 exactly when (2^(n−1)/(n−1)!)·D_K^(1/2−1/n′)·(log D_K)^(n−1) ≤ B(d, l, n′).
  - AnalyticNumberTheoryPartII §5.7 at F = ℚ: 13.5's exponent is smaller for n′ ≥ 3; equal for n′ = 2, where the tree's bound carries the factor (1 + log D)^(m−1); larger for n′ = 1.
  - The block "Arithmetic lattice and torsion inputs":
    - two-torsion power saving: 13.5 is smaller exactly for n′ ≥ 3;
    - cubic two-torsion bound: 13.5 is smaller exactly for n′ ≥ 4;
    - quadratic comparison: the tree is smaller for each n′;
    - relative small-split-prime bound at K = ℚ: M < D^θ and θ < 1/4. 13.5 has the smaller exponent for n′ ≥ 4, and for n′ = 3 when ℓ(N − 1) ≥ 2. It has the larger for n′ = 1. For n′ = 2 the answer depends on θ and M.
- **Unramified outside a finite set (§14(b) without (HM)).** R28.1.4 and R02.3.1 state finiteness only. Part II 13.1 bounds the number, for a finite set S of places of ℚ, through m = the product of its finite places.
- **Generators (§14(h)).**
  - Part II 9.1 against ArithmeticStatisticsPartV §3.28 (small trace zero element), NumberFieldEnumeration §1.3 (Hunter's theorem) with §2.1 (primitive fields), EffectiveBoundsPartII §§0.3–0.4, and optionally §3.32 (C9).
  - What 9.1 adds is that its generator is a relative minimum, the property Part II 8.3 uses.

## Suppliers

| Roadmap / library | Where | Merge order | Used for |
|---|---|---|---|
| EffectiveCountsOfNumberFieldsAndClassGroupTorsion (Part I, the base) | board design #39503 | not placed | conventions; 1.1 (index, Ind(a)); 1.2 (U(d, m), A, B); 3.1 (𝒮) |
| EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII | board design #39528 | not placed | 9.1, 10.1, 11.3, 12.2, 12.3, 13.1–13.6 |
| ArithmeticStatisticsPartI | main | 122 | §0.7: embedded fields, n/#Aut representatives per class |
| ArithmeticStatisticsPartIV | main | 127 | §3.1: N_n(P; ξ, η), h_m(K) |
| ArithmeticStatisticsPartV | main | 64 | §3.9 (Malle invariants, MalleWeak); §§3.3, 3.25, 3.26, 3.28, 3.29, 3.35; block "Arithmetic lattice and torsion inputs"; optionally §3.32 |
| AnalyticNumberTheoryPartII | main | 58 | §5.7 |
| EffectiveBoundsPartII | main | 123 | §§0.3, 0.4, 5.6 |
| ExplicitNumberFields | main | 306 | §0.3 (class-number lemma), §0.7 (Serre), §5.3 |
| ImaginaryQuadraticClassNumber | main | not placed | §2.3 |
| NumberFieldEnumeration | main | not placed | §§1.3, 2.1 |
| FaltingsFinitenessAndIsogenyTheorems | main | 180 | R28.1.4 (finiteness only) |
| ArithmeticGaloisDuality | main | 71 | R02.3.1, its Hermite item (finiteness only) |
| ThetaChainsOnDefiniteUnitaryGroups (inside RiemannHypothesisForDirichletLFunctions) | main | not placed | §2.6, the different of a Galois extension unramified outside an integer (an alternative route in F2) |
| EffectiveBounds (completed) | main | — | `NumberField.classNumber_le_bound`, `NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le` (C5) |
| NumberFieldArithmetic (completed) | main | — | §6.4, through the Tau Ceti wild bound (C5) |

Library carriers:

- **Mathlib:**
  - Hermite's theorem: `NumberField.finite_of_discr_bdd`, `NumberField.hermiteTheorem.rankOfDiscrBdd`, `NumberField.hermiteTheorem.boundOfDiscBdd`, `NumberField.hermiteTheorem.rank_le_rankOfDiscrBdd`;
  - discriminants and ramification: `NumberField.rootDiscr`, `Algebra.IsUnramifiedIn`, `Ideal.sum_ramification_inertia`;
  - `Chebyshev.psi_eq_log_lcmUpto`, `Chebyshev.psi_le_const_mul_self`, `Equiv.Perm.cycleType_conj`, `ClassGroup`.
- **Tau Ceti:**
  - the Hermite count: `NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le`, `NumberField.hermiteCountBound`, `NumberField.coeffBoundOfDiscrBdd`;
  - the class-number bound: `NumberField.classNumber_le_bound`;
  - discriminants and differents: `TauCeti.NumberField.natAbs_discr_dvd_absNorm_factorial_mul_prod_ramifiedSupport_mul_natAbs_discr_pow`, `TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal`, `TauCeti.NumberField.rootDiscr_mem_Icc_of_natCast_mem_differentIdeal`, `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_le_ramificationIdx_sub_one_add_multiplicity_span`;
  - Hermite's finiteness: `TauCeti.NumberField.finite_of_finrank_le_of_ramifiedSupport_subset` (named by R28.1.4);
  - extension of automorphisms: `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`;
  - towers: `Nat.tower`.

Notes:

- All tree suppliers are on main or completed. None of them cites this family, so there is no cycle.
- This roadmap goes after Part II in the merge order, and after ExplicitNumberFields (306).
- HeightBoundsForVarietiesWithGoodReductionPartIV is not a supplier (C1).

## Consumers

- No roadmap of the family uses this entry; the filed text says so.
- ArithmeticStatisticsPartV §3.9 (why only): F4 gives, given 𝒮, the upper clause of MalleWeak(ℚ, G) with an explicit constant. Without 𝒮, it shows that Part II 13.6(d′) is equivalent to the upper clauses for all G.
- HeightBoundsForVarietiesWithGoodReductionPartIV §16, when designed, may cite Part II 13.1 and F6(a) for the (HM) comparison (C1). (HM) is polynomial in M; F6(a) is exp(O(d³·(log M)³)) without 𝒮.
- Part II's reviewers: F2(a) is the sharper form of Part II 10.1 (G1). It is noted in the report, not imposed.

## Sources

**LSABC26** is the only source. It is the same work and key as the manifests of Parts I and II: GitHub repository lsernau/abc-lean at commit 6b1a33c1a32933e35fb9584b09ac00f74f4eea16, its single commit ("Initial release", 18 December 2026).

- **Licence.** Apache-2.0; NOTICE gives the copyright as Anthropic, PBC.
- **Licence class:** author-page. The repository belongs to Luke Sernau, whom the README names as an author of the rewriting. It is machine-written and unrefereed, and is cited for statements and declarations only.
- **What was read.**
  - The README was fetched for the package manifest.
  - Read from the sources cache: Statements.lean, src/Theorems/NumberFields.lean, src/Lib/NumberField/Discriminant/Bounds.lean and src/Lib/NumberField/Galois/Inertia.lean.
  - Fetched here under scratch keys: src/New/Lift/DigitPoint/Frobenius.lean and the listing of src/Lib/LFunction.
  - The ten statements were compared with Part II's design (13.1–13.6) by Part II's triage. This triage relies on that comparison.

No book or paper is cited. Every comparison rests on the tree's sections and on the libraries, so no text is missing and nothing is requested.

The tree's own sources (Malle, Schmidt, Lemke Oliver–Thorne, Couveignes, Bordellès, Serre, Lemke Oliver–Wang–Wood, Bhargava) are cited by the tree's sections. This roadmap cites only those sections.

## Risks

- **The bases are designs, not roadmaps.**
  - Part III cites Part I 1.1, 1.2, 3.1 and Part II 9.1–13.6 by numbers that their submitted designs fix.
  - The design must wait for both to settle, Part II especially, since its review may still renumber.
  - Until both merge, the gate's section check marks every citation of them UNRESOLVED (C5).
- **13.6(d′) and MalleWeak as propositions.**
  - F4(b), (c) need 13.6(d′) as a predicate and the upper clause of MalleWeak(ℚ, G) as a definition. ArithmeticStatisticsPartV states MalleWeak in its README only; its Suggested.lean has no Lean form.
  - A Lean headline for F4 must define both in Suggested.lean, with Part I's Ind(a) and the index copied from Part I's package. That is heavy.
  - The headlines that need no family carrier are F1 (natural numbers and Tau Ceti's `NumberField.hermiteCountBound`) and F2(a), (b) (Mathlib's `NumberField.rootDiscr` and `Algebra.IsUnramifiedIn`).
- **Comparisons against unwritten constants.** Many items of F7 decide nothing at a given argument. The design must keep them as Checks with exact exponent claims. It must never state "the tree's bound is smaller" as a theorem without a written constant (C7).
- **Status inflation.** None of the ten statements is proved here. Every "Assume 𝒮" must stay. A statement like F4(a) must not be read as MalleWeak's upper clause unconditionally.
- **Scope drift.** The filed text holds non-mathematical records: the import count of (i) and the searches of (j). A design that keeps them as numbered statements would fail review (C3, C4). The (HM) comparison would add an unresolvable supplier (C1).

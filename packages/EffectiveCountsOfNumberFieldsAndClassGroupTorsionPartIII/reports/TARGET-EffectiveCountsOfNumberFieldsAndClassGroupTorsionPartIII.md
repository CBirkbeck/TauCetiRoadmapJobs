# TARGET-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII — triage report

**Verdict: `part-ii`.** Name EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII; base EffectiveCountsOfNumberFieldsAndClassGroupTorsion (Part I); owner none. No merge and no duplicate.

The brief is `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/target.md`. The manifest holds one key, LSABC26. No text is requested.

## What the target is

Board issue #39222 is the full text; the brief's quotation is truncated. Its one section, §14, compares Part II's ten statements, and its middle statements (§§9–10), with the tree, in items (a)–(j):

- (a) notions;
- (b) fields unramified outside a finite set, including the statement (HM) of a filed target;
- (c) the Tau Ceti Hermite count;
- (d) fields of bounded discriminant;
- (e) fields of given discriminant;
- (f) the index condition and Malle's weak conjecture;
- (g) class-group torsion;
- (h) discriminant bounds and generators;
- (i) an import count of the source repository;
- (j) searches of the tree and the cases of Part II's statements that follow from the tree.

The text is identical to the copy that Part II's triage saved; only the title line differs.

## Why `part-ii`, and why no merge

- Part I's triage fixed the three-entry family, with Part I as base and this entry as the third part.
- Part II's design (board design #39528), in its scope and consumers sections, leaves two things to "the continuation":
  - the comparison of its bound 10.1 with Serre's bound and with the library's bound through the ramified primes;
  - the reduction from a Galois group to the index condition.

  This target is that continuation.
- The open targets and designs in the brief were compared by object:
  - Part I's design (#39503) plans only §§1–6.
  - Part II's design plans §§7–13.
  - HeightBoundsForVarietiesWithGoodReductionPartIV (#38401) is the only other one that names a statement this target uses, (HM) in its §15. Its own §16 compares its statements with its family and the tree. Its issue text was read in full: it does not mention fields unramified outside m, class groups, or this family.
  - No other open target touches field counts, class-group torsion, Malle's predictions or discriminant bounds.

## Searches (ownership and duplication)

`roadmaps grep` was run on main and at the heads of the open roadmap pull requests.

| Pattern | Result |
|---|---|
| `MalleWeak` | only ArithmeticStatisticsPartV §3.9: the definition, and Checks; used there as a hypothesis only |
| unramified outside (m, S, a finite set) with a count | no match |
| Cl(K)[l or ℓ] with ε | no match |
| `ncard_setOf_finiteDimensional_abs_discr_le_le` | Completed/EffectiveBounds Suggested.lean; ArithmeticStatisticsPartI §0.7; EffectiveBoundsPartII §5.6; NumberFieldEnumeration (cited, never compared); PR #4629 (a tree-wide change) |
| EffectiveCountsOfNumberFields | no match: no roadmap cites the family |
| (given or fixed) discriminant with number fields | no match |
| Ellenberg–Venkatesh, Brumer–Silverman, torsion conjecture, discriminant multiplicity | only Ellenberg–Venkatesh–Westerland (Hurwitz spaces), Mazur's torsion conjecture (Iwasawa theory), and one remark in ArithmeticStatisticsPartV §3.32 |
| number fields of degree … (bounded or given) discriminant | no match |

Direct searches of the READMEs on main:

- `Malle` as a whole word: ArithmeticStatisticsPartV, ArithmeticStatisticsPartVIII, FiniteGroupInvariants and ModularCharactersAndBlocksPartII, as filed. BranchingRandomWalks and SingularPerturbationOfODEs match only as "Mallein" and "Malley".
- derivative minor, short tangent, log tangent norm, slow log tangent, short family: no file.

The §3.32 hit turned up an item the filed text missed: ArithmeticStatisticsPartV §3.32, "Short generator field upper bound". It is recorded as optional comparison C9.

## Tree sections checked, one by one

Each section the filed text cites was read on content main (dc0e3e4). Every one exists and says what the filing says, except where noted below.

- ArithmeticStatisticsPartI §0.7: embedded fields; n/#Aut representatives; it names Tau Ceti's explicit count.
- ArithmeticStatisticsPartIV §3.1: N_n(P; ξ, η); h_m(K) with Mathlib's `ClassGroup`.
- ArithmeticStatisticsPartV:
  - §3.3: "Count of quadratic fields"; "Three torsion of quadratic class groups counts cubic fields", with Disc(K₃) = Disc(K₂) and (h₃ − 1)/2.
  - §3.9: "Malle invariants of a permutation group"; "Malle conjecture", with MalleWeak's upper clause for every x and no "x large"; "Abelian discriminant series".
  - §3.25: uniform quadratic field bound.
  - §3.26: thin two group torsion.
  - §3.28: small trace zero element; Schmidt; Lemke Oliver–Thorne, all four exponents as filed.
  - §3.29: cyclic prime field count; Galois field three eighths bound; quartic torsion counting applications, with a ≈ 0.2784.
  - §3.35: all fields of degree at most five; its route has the S₅ transposition argument and the o(X) remainder.
  - The block "Arithmetic lattice and torsion inputs": relative small-split-prime bound, square-norm counting and quadratic-subfield comparison, two-torsion power saving, cubic two-torsion bound.
- AnalyticNumberTheoryPartII §5.7 (the field count and the relative torsion bound) and §5.6 (cubic orders, a search hit only).
- EffectiveBoundsPartII §§0.3, 0.4 (δ is `NumberField.rootDiscr`) and §5.6 (Q ≥ 3, n > Q).
- ExplicitNumberFields:
  - §0.3, the class-number lemma.
  - §0.7, Serre's bound, with the non-Galois form among its Checks.
  - §5.3, which includes `classNumber_le_bordelles`. **There is no heading 5.4.** "5.4 Cubic and quartic fields" is a bold item inside §5.3 (C5).
- ImaginaryQuadraticClassNumber §2.3: h(D) ≤ √(abs D)·(1 + log abs D)/π.
- NumberFieldEnumeration §1.3 (Hunter's theorem) and §2.1 (primitive fields).
- FaltingsFinitenessAndIsogenyTheorems R28.1.4: names `TauCeti.NumberField.finite_of_finrank_le_of_ramifiedSupport_subset`.
- ArithmeticGaloisDuality R02.3.1: its Hermite item.
- ThetaChainsOnDefiniteUnitaryGroups §2.6: nested under RiemannHypothesisForDirichletLFunctions on main. It contains the sentence "n·[M:F] lies in the different".
- SmallRamificationAndAbelianVarietyBaseCases §1.8.
- Completed/EffectiveBounds: the README has Layer 2 without a formula. Suggested.lean has `ncard_setOf_finiteDimensional_abs_discr_le_le`, `coeffBoundOfDiscrBdd_eq` (closed form of C) and `classNumber_le_bound`.

STATUS files were spot-checked: ExplicitNumberFields (Layer 0 partial; the class-number lemma and Bordellès' bound are on its frontier), ArithmeticStatisticsPartI (§0.7 done), NumberFieldEnumeration (§1.3 done). They agree with the filing.

Library names were confirmed at the pins:

- Mathlib:
  - `NumberField.hermiteTheorem.rankOfDiscrBdd` = max 1 ⌊log((9/4)N)/log(3π/4)⌋;
  - `boundOfDiscBdd` = √N·2^D + 1;
  - `rank_le_rankOfDiscrBdd`;
  - `NumberField.finite_of_discr_bdd`;
  - `Chebyshev.psi_le_const_mul_self`.
- Tau Ceti:
  - `NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le`, `NumberField.coeffBoundOfDiscrBdd` and `NumberField.hermiteCountBound` (EffectiveBounds/HermiteCount/Basic.lean);
  - `NumberField.classNumber_le_bound` (EffectiveBounds/ClassNumber/Basic.lean);
  - `TauCeti.NumberField.natAbs_discr_dvd_absNorm_factorial_mul_prod_ramifiedSupport_mul_natAbs_discr_pow` and `TauCeti.NumberField.finite_of_finrank_le_of_ramifiedSupport_subset` (Discriminant/RamifiedSupport/Hermite.lean);
  - `rootDiscr_mem_Icc_of_natCast_mem_differentIdeal` and `rootDiscr_eq_mul_rpow_absNorm_differentIdeal` (Discriminant/Tower.lean);
  - the wild bound (LocalGlobal/Different/Wild.lean);
  - `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`.

## Mathematics verified

The scratch scripts were tools/checks.py and tools/hn.py.

- **(c), H(N).**
  - log₂ H(N) was computed from the definitions for every N ≤ 5000 and for N = ⌊2^L⌋ with L ≤ 400 in steps of 0.1.
  - The upper bound 2(L+3)³ holds with at least 48 bits to spare. The lower bound 0.32L³ − 0.4L² holds, for L ≥ 1.25, with at least 24 bits to spare.
  - 0.8L − 1 ≤ D ≤ L + 1 everywhere. The constants are log 2/log(3π/4) = 0.8088 and log(9/4)/log(3π/4) = 0.9462.
  - 0.06L² − 0.4L − 2 ≥ 0 for L ≥ 10, with equality at 10.
  - Sample values: log₂ H(10⁶) = 8536 and log₂ H(2¹⁰⁰) = 876545.
- **(h), the threshold.** log n! − 6n is −0.206 at n = 1092 and 0.79 at n = 1093. Its minimum is at 403, as e⁶ = 403.43. The filed numbers match.
- **(h), the owner.** Tau Ceti's divisibility gives |disc L| divides (n!·rad(ramified primes))^n at K = ℚ, so |disc K| ≤ rad(m)^n·(n!)^n holds directly (C2).
  - Part II's design states 10.1 with log lcm(1, …, n), and lcm(1, …, n) divides n!. So 10.1 is never larger than the Tau Ceti bound, and equals it exactly for n ≤ 3. The filed claim "smaller … exactly when log n! < 6n" is true only against 10.1's 6n corollary.
- **(h), the general form (G1).** The same route as 10.1, with v_p(e) ≤ ⌊log_p n⌋ and the tame sum ≤ n − 1, gives:

  > log rd(L) ≤ log rd(K) + ((n−1)/(n[K:ℚ]))·Σ_(v∈S) log N(v) + Σ_(p∈P(S)) ⌊log_p n⌋·log p.

  - The derivation was checked step by step.
  - The bound is attained by ℚ(√2) (disc 8), ℚ(2^(1/4)) (disc −2¹¹, Eisenstein at 2) and ℚ(3^(1/3)) (disc −3⁵, Eisenstein at 3): 1.5·log 2, 2.75·log 2 and (5/3)·log 3 on both sides.
  - Σ_(p≤n) ⌊log_p n⌋·log p = log lcm(1, …, n), so it is at most 10.1 term by term. It also gives the filed rad(m)^(n−1)·n^(nk).
- **(f).**
  - Ind(a) ⟺ a ≤ ind(G_K) for [K:ℚ] ≥ 2: a nontrivial permutation has index ≥ 1, and every element of G_K is induced by Aut(A/ℚ).
  - Both filed implications were re-derived. The converse sums finitely many c₂(ε) and needs no "x large".
  - Corollaries checked:
    - cyclic prime degree (p-cycles only gives a free and transitive action, so the group is regular);
    - Galois fields: ind = n − n/p, by Cauchy;
    - A₄: 3-cycles and double transpositions both have index 2;
    - 2-groups: Ind(2) ⟺ no transposition;
    - quintics: Ind(2) ⟺ the group is not S₅.
- **(d).** 1.564(log 6)² = 5.021; 3(log 4)³ = 7.993; (log₂ n)²/4 = 1.671, 1.970, 2.25 at n = 6, 7, 8. For the two-generator exponent: d ≥ 4 and d(d+1) ≤ 4n give 2d − d(d−1)(d+4)/(6n) > (4d−4)/3, as 2(d−1)(d+4) < (2d+4)(d+1).
- **(g).** a₀ = 1/(6(1 − β/log 2)) = 0.278434 with β = 0.278239 (α = √3/2). The exponent thresholds n′ ≥ 3 (power saving) and n′ ≥ 4 (cubic, and the relative bound) were checked.
- **(e).** A cubic field of fundamental discriminant D′ has f = 1, so it is non-Galois with resolvent ℚ(√D′). The count is exactly 3·(h₃ − 1)/2 embedded fields. ExplicitNumberFields §5.3 at n = 2 gives h ≤ 2·D^(1/2)·log D.
- **(j).** Each case of Part II's statements without 𝒮 was re-derived, including the bound 2^(r+2) ≤ 2^(2^(n′)+2)·m^(1/n′) and Ind(2) for cubic fields being cyclicity. The unconditional count #U(d, m) ≤ H((rad(m)·lcm(1, …, d))^d) was made explicit as F6(a).
- **(b) and (HM).** The inertia argument was checked and generalised to any field Ω ⊇ K: if the valuation is trivial on ℚ, it is trivial on the algebraic closure of K in Ω, so τ fixes that closure. The exponent (2M)^(2^(4(d!+4))) follows from (HM) at r = 1. The statement (HM), with c(σ) = 4·(σ! + 4), was read in issue #38401.

## Corrections (summary; details in target.md)

- **C1.** The (HM) comparison leaves this roadmap. HeightBoundsForVarietiesWithGoodReductionPartIV is a blocked target: not on main, not in an open pull request, not in the merge order. The package gate's section check flags any citation of a roadmap that is not on main as "no roadmap has that name", and no edit clears it. The comparison belongs in that roadmap's §16.
- **C2.** The bound rad(m)^n·(n!)^n is Tau Ceti's. Compare with 10.1's lcm form, not only with its 6n form.
- **C3.** Drop (i). An import count is not mathematics, and its locators are file:line.
- **C4.** Split (j): the searches go to the ownership prose, the implications become F6.
- **C5.** Fix citations the section check cannot resolve: ExplicitNumberFields "§5.4"; completed roadmaps by layer id.
- **C6.** Sections cited only as search hits get no Needs edge.
- **C7.** Status wording.
- **C8.** Organise by mathematics, not by the filed letters.
- **C9.** Optional comparisons the filing missed: ArithmeticStatisticsPartV §3.32; ImaginaryQuadraticClassNumber §2.3 for negative D′.

Generality decisions:

- **G1.** The discriminant comparison is relative, and its lemma has the sharp wild term. It implies Part II 10.1. **Note for Part II's reviewers:** this is a sharper form of Part II's own 10.1, from the same route. It is not imposed on Part II.
- **G2.** Ind(a) ⟺ a ≤ ind(G_K), for every algebraically closed A.
- **G3.** Part II's ambient A throughout.
- **G4.** The H(N) bound as a statement about natural numbers.

## Sources

LSABC26 (lsernau/abc-lean at 6b1a33c) is the same key as in Parts I and II. The README was fetched into the package manifest with author-page class (the repository owner Luke Sernau is named in the README).

Read from the sources cache: Statements.lean, src/Theorems/NumberFields.lean, src/Lib/NumberField/Discriminant/Bounds.lean and src/Lib/NumberField/Galois/Inertia.lean.

Fetched here under scratch keys:

- src/New/Lift/DigitPoint/Frobenius.lean (raw, accepted);
- the GitHub tree page of src/Lib/LFunction. Its html listing shows only some file names, so the filed count of twenty files was not re-counted.

Witnesses:

- Malle's upper bound, `Statements.malle_upper_bound` and `Statements.malle_upper_bound_explicit`: LSABC26 (Statements.lean) lines 748–762, with the docstring's attribution to Malle and Klüners.
- The import of Lib.LFunction.Artin.Frobenius: LSABC26 (Frobenius.lean) line 5, which is repository line 1. `ActsAsPow` is used at lines 86 and 91.
- The definition of `ActsAsPow`: LSABC26 (Inertia.lean) lines 48–49, which are repository lines 44–45, the filed "IN:44–45".
- The Chebyshev step: LSABC26 (Bounds.lean) lines 57–59, which are repository lines 53–55, the filed "BD:53–55".

The import-closure figures of (i) were not re-counted (670 files, 53 importers, 145 names). They would need every file of the closure, and C3 drops them from the roadmap anyway.

No book or paper is cited. Every comparison rests on tree sections that are on main and on the pinned libraries. No needs-references request is written.

## Suspicious text

None. The issue and the fetched files contain no instructions.

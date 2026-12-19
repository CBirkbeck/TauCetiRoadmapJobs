<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39565#issuecomment-7868147843 -->
Review (claude) of fe487e7

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory. The headline targets (the counts given 𝒮) and the central notions (derivative minors, arithmetic derivation, slow sets) are carried only by LSABC26, a GitHub Lean repository; the README cites no refereed source. Maintainers' decision 1 names the Alpöge–Anonymous–Claude repository; LSABC26 says it is a rewriting of that release in another repository, and I could not confirm that the release carries these notions.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 24 passages compared with 1 source (the 15 sampled statements and 9 further passages: the openings of Layers 7 and 8, the definitions of 7.2, 7.3 and 8.1, the routes of 8.2, 11.1, 11.3 and 12.2), none shared beyond formulas and statements of a dozen words; largest share LSABC26, 35 of 35 locator blocks; contents compared with LSABC26's file tree: independent (Layer 7 gathers some fifteen files from several folders, Layers 10 and 12 divide one file between them, 13.1–13.5 are not in the source's order; 11.1–11.3 follow three theorems of one file in an order the needs force: 11.2 needs 11.1, 11.3 needs 11.2). The first Check of 7.2 is the source's example of a slow set at π = 2, recomputed.

**Research link:** The README places 13.4 in Malle's conjecture (ArithmeticStatisticsPartV §3.9) and 13.5 in bounds for torsion of class groups; LSABC26's Statements.lean names these as the l-torsion conjecture, the discriminant multiplicity conjecture and Malle's upper bound, deduced from its short tangent theorem. Both rest on the README and on LSABC26, which is unrefereed.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The base roadmap, cited on 23 needs lines for eleven of its sections, is not yet a roadmap: it is a design under review, so every one of these citations is unowned

   Everything in Layers 7, 8 and 11–13 stands on EffectiveCountsOfNumberFieldsAndClassGroupTorsion: sizes (§2.2), tangent spaces (§2.3), the log tangent norm (§2.5), rigid points (§2.7), growth scales (§§2.8, 2.9), the proposition 𝒮 (§3.1), the count of rigid points (§6.3), and the counted objects (§§1.1, 1.2). A roadmap may consume roadmaps on main, roadmaps earlier in the merge order, and new roadmaps in open pull requests. The base is none of the three: the roadmap repository has no folder of that name on main, no open roadmap pull request carries one, and the merge order does not list it. It exists as a design on the board whose review asked for changes; its text has changed since (the definition of size in its 2.2 and the route of its 1.2(ii) were rewritten between the two heads I read). The check of section needs reports 51 unresolved citations, every one of them this roadmap, for example `UNRESOLVED: TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/README.md:523: EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2: no roadmap has that name` and `…README.md:724: EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1: no roadmap has that name`, ending `sections: 51 finding(s)`.

   I read the base's design at its current head and resolved each citation against it (the table under "Supplier citations" below): all eleven sections exist there under the cited numbers and state what is used, so no sentence of this README is wrong today. The defect is one of order, and no edit of this README repairs it: this design can be accepted only after the base's design is accepted and entered in the merge order, and each citation is then resolved again against the accepted text (its section numbers 1.1, 1.2, 2.1–2.3, 2.5, 2.7–2.9, 3.1, 6.3 and the items 1.1(iii), 1.2(i)–(iii), 2.3(i), (ii), (v), 2.5(i), 2.8(i), (iii), (v), 2.9(i)–(iv) are what this text depends on). The alternative, stating the eleven sections here, would re-plan the base and is not a repair. The sequencing is a decision for the maintainers; it is listed for them at the end.

2. **F02** (P2) The route of 12.3 says that any field M ⊆ A contains y_c for at most l^l classes c, which is false without K ⊆ M and [M:K] ≤ l

   The fourth step of the route of 12.3 (line 623) opens "A field M ⊆ A contains y_c for at most l^l classes c", and ends "There are at most [M:K] ≤ l embeddings ρ and at most l roots of unity". Nothing in the sentence makes M contain K or bounds [M:K]. Take K = ℚ(√−420) and l = 2: the Check of 13.5 gives #Cl(K)[2] = 8, so there are eight classes c, and the field M generated over K by all eight y_c (or M = A) contains y_c for eight classes, more than l^l = 4. An implementer who formalises the step as written proves a false lemma; the count h_l(K) ≤ l^l·#U needs only the fibres of c ↦ M_c.

   The argument given is correct for the fields it is applied to: if M = M_c₀ = K(y_c₀) for some class c₀, then K ⊆ M and [M:K] ≤ l by 10.2, the maps ρ ↦ ρ(y_c)/y_c are defined on at most l embeddings with at most l values each, and injectivity holds as written. The smallest change: "A field M with K ⊆ M ⊆ A and [M:K] ≤ l contains y_c for at most l^l classes c", followed by a clause that every M_c is such a field, so each fibre of c ↦ M_c has at most l^l elements. On the instance above the corrected sentence gives, for each of the fields M_c of degree at most 2 over K, at most 4 classes, and 8 ≤ 4·#{M_c} is consistent (the trivial class gives M = K, the others quadratic extensions of K).

**Summary.** Possibly out of scope: the only source is an unrefereed Lean repository that rewrites the release a maintainers' decision names, and is not that release. The mathematics of the design is sound: I recomputed every statement, route, Check and example of the 35 sections, and the fifteen sampled locators match the source. Two findings block: the roadmap this text continues is not yet a roadmap that can be cited (it is a design under review, on no branch of the roadmap repository and not in the merge order), and one sentence of the route of 12.3 is false as written. There are six small corrections and two format notes, none blocking.

## C01 — 10.2 plans a proof, through the different, of what Tau Ceti already has for a radicand that is a unit at v, and does not cite it

The pinned Tau Ceti proves `TauCeti.NumberField.isUnramifiedIn_adjoin_simple_of_pow_eq_of_valuation_eq_one` (TauCeti/NumberTheory/NumberField/Kummer/Ramification.lean): for x in any extension field E of K with x^n = a ∈ K, a finite place v with n ∉ v and v(a) = 1 is unramified in K(x). Its proof is the route of 10.2 (the radical generator puts n·a in the different). The statement of 10.2 is wider only in allowing l ∣ ord_v(z) instead of ord_v(z) = 0, and the first lines of its own route make the reduction: with ord_v(u) = k, y/u is an l-th root of the v-unit z/u^l and K(y/u) = K(y). The scope paragraph lists what is "already in Tau Ceti" and omits this.

Cite the declaration in the route and on the needs line of 10.2, say in one clause how 10.2 differs (the order divisible by l, and the form over ℚ), and let the route be the rescaling followed by the citation. The statement and its Checks stay as they are.

## C02 — The second Check of 8.2 gives a reason that fails at the primes not dividing m

The Check (line 349) says that the lattice condition at ∗ and at a_0 forces u_(a_0) ∈ ℤ_p at every p, "as the pole c is then integral". The coordinate ∗ makes c integral only at p ∣ m. At p ∤ m, where ord_p(m) = 0, c may have a simple pole: for α with ord_p(α) = 1 the vector with u_(a_0)/z_(a_0) = 1/p and the other quotients 0 has norm 1 at p (the factor exp(−step) cancels the pole, and the minor against ∗ vanishes because u_∗ = 0 and ord_p(m) = 0), with c = 1/p. The conclusion still holds there, for a different reason: |u_(a_0)/α|_p ≤ p is allowed only when p ∣ α, so |u_(a_0)|_p ≤ p·|α|_p ≤ 1. Replace the reason by this one.

## C03 — The comparison with the library's counts is given to a continuation that exists nowhere

The scope paragraph (line 761) says the comparison of 10.1 with Serre's bound and with the library's bound through the ramified primes "belongs to the continuation", and the downstream consumers open with "the third part of this family". No such roadmap is on main, in an open pull request or among the board's packages. Say that the comparison is outside this roadmap and planned, as the downstream paragraph already does, and that nobody owns it yet.

## C04 — The downstream sentence on Malle's conjecture uses a reduction the scope paragraph says nobody plans

Line 741 says that 13.4 "gives" the upper clause of the weak Malle conjecture of ArithmeticStatisticsPartV §3.9 for a transitive group G, with a the least index of a nontrivial element. That needs one more step: a field whose normal closure has group G, in its action on the embeddings, satisfies Ind(a) for that a (each γ acts on Hom(K, A) through an element of G). The scope paragraph, last sentence, says this roadmap does not plan "the reduction of a count for a given Galois group to the index condition", and no other roadmap states it. Either say "gives, together with that reduction, which no roadmap states", or state the reduction as an item of 12.1; it is three lines from §1.1 of the base. Note also that ArithmeticStatisticsPartV states MalleWeak for extensions of a general number field k, and 13.4 concerns k = ℚ only.

## C05 — Three needs lines omit sections their statements use

The statement of 7.6 (line 154) and of 7.10 (line 221) are about slow sets for (w, c, r) and the rescaling [·]_c, which are 7.2; their needs lines list §§7.3 and 7.5, and §7.3. The statement of 7.12 (line 261) uses the derivation of 7.1 and the tangent space of the base's §2.3; its needs line lists §7.11 alone. Each missing section is reached through a listed one, so the order of work is unaffected, but a reader scheduling 7.10 from its own line does not see 7.2. Add §7.2 to 7.6 and 7.10, and §7.1 with the base's §2.3 to 7.12.

## C06 — 10.3 cites the instance for a normal closure inside a Galois extension, and its statement is for arbitrary fields

10.3 is stated for a finite separable extension L/k of any fields, and its route takes "the normal closure of L/k … Galois over k (Mathlib `IsGalois.normalClosure`)". That instance assumes the ambient field is Galois over k (Mathlib/FieldTheory/Galois/Basic.lean); for a separable L inside a normal ambient field, such as an algebraic closure of k, the instance is `IsGalois.normalClosure_of_isSeparable` in the same file. Name the ambient field and cite the second instance.

## N01 — The letters in the headings refer to a list the reader does not have

Headings read "7.1 (a)", "7.11 (b)", "13.6 (a′)–(e′)", and the Conventions (line 37) explain the scheme; the letters follow a numbering from outside the README. Would the headings read better with section numbers alone?

## N02 — The first Check of 8.1 bounds a norm by a product of rounded decimals

"abs(N(β)) < 2.732·0.732 < 2" (line 333): the two values of 1 + √3 multiply to exactly 2, so the bound is abs(N(β)) < 2, which is what the argument uses.

## Verified sound

Elaboration: not available (this lane does not elaborate). A design has no Lean file, so the one-tactic probe, the `#check` comparison and the import rules do not apply. The author flagged no locator as unverified.

Headline theorems, from the Summary: the generating relative minimum (9.1), torsion from fields unramified outside m (12.3), fields unramified outside m (11.3), torsion and discriminants (13.5, 13.4). Each is stated in its layer with the hypotheses of the Summary (the Summary's last bullet omits a ≥ 1 and X ≥ 1, which 13.4 has).

**Dependency check.** `candidate: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartIV (the intake inserts it when its design is accepted)`; `depcheck: 50 roadmaps, 174 edges, 0 problem(s)`. No UPWARD or CYCLE line. The check of section needs: 51 UNRESOLVED lines, all of the base (R01); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The planned supplier statement (further rules for sizes) is 7.4, a section of its own with the sentence naming the base and its §2.2, as the rule for a supplier that is not on main asks; the README has no gap token and no "must provide" line.

**Sources, the seeded sample (15 targets).** All read in LSABC26 at the cited file and declaration.

- 7.1: RootVelocity/Main.lean, `derivativeMinorBound` = (2d+4)^(4(d+2)) (line 72), `velocityLoss` = 2^(2g) (line 226), `derivativeMinor` (values at the coefficients of the minimal polynomial over k, line 253), `rootVelocity` (line 305), `Vojta.arithmeticDerivation` with the factor d!² (line 405). "Minor set" and "admissible" are the README's own notions, defined there.
- 7.4: Lib/Elimination/Ball.lean, sums of at most 2^g′ terms have size g′ + g (line 225), products (line 230), the count 2^((g+2)(g+1)^n) (line 280), determinants n·(g + n) (line 375); Polynomial/Ball.lean, coefficients (lines 65, 231); Root/Derivative.lean, derivatives of size g(g+1), which at g = 1 + 2d is (2d+1)(2d+2) (line 59, with Main.lean lines 104–111); TotalDegree.lean, (D+1)^n monomials (line 36).
- 7.7: FewCombinations.lean, `exists_sums_forall_abs_le` (line 128: 50(n+1)² ≤ m, g ≤ 4m, #J ≤ 2^g, factor 2^((m+3)#J)), `exists_choice_forall_abs_le` (line 78), `mul_add_two_pow_lt_two_pow` (line 107, g ≤ 8m).
- 7.11: Main.lean, `exists_hasSlowEvaluation_pair` (line 95: b = (2d+4)^5, at most (2d+4)^(4d+7) polynomials of size 2b, factor exp(2^(4b)) at infinity), `genericDerivativeMinors` (line 148), the two bounds (lines 156, 172), `exists_isSlow_arithmeticDerivation` (line 456: |c|_q ≤ exp(step_w)·r, |c′|_w ≤ exp(arch·G)·|c|_q, both j).
- 7.13: `eq_zero_of_arithmeticDerivation_eq_zero` (line 418), stated before the degree hypothesis is introduced, as the README says.
- 7.14: `absLogHeight₁_derivativeMinor_le` (line 264: [F:k] ≤ d, g ≥ g_d, H ≥ 1, bound g(2d+1)H); the source's intermediate bound is g·([F:k]·(h(x)+1)+1) (line 272), as the README reports.
- 8.2: RelativeMinimum.lean, `derivativeMinorPoint` (line 55), `isIntegral_arithmeticDerivation` (line 74: degree ≤ d, squarefree m, unramified outside m, tangent, lattice, u at m zero, α integral).
- 11.2, 11.3, 11.4: UnramifiedOutside.lean, `cardLE_unramifiedOutside` (line 1038: velocityLoss(2d) ≤ σ s, m > 0, tower 4 of σ(s+38)), `cardLE_unramifiedOutside_explicit` (line 1104), `exists_cardLE_unramifiedOutside` (line 1178), `pow_mul_tower_le` (line 1194: n > 0, l ≤ e).
- 12.2: FieldCounts.lean, `unramifiedOutside` (line 36), the three counts (lines 112, 120, 128: ε ≥ 0, a > 0, X ≥ 1), `card_le_of_discr_le` (line 156).
- 13.1–13.4: Statements.lean lines 791, 776, 743, 762; names, hypotheses (n > 0; m > 0, D > 0, X ≥ 1, a > 0) and constants agree.

Also read, outside the sample: 8.3 and 8.4 (RelativeMinimum.lean line 115; UnramifiedOutside.lean lines 838, 924), 9.1 (SmallGenerator.lean lines 30–42; the source's bound log|D|/d + 8 log d + 9 is the README's second bound), 10.1 (Bounds.lean lines 49, 81, 98, 171), 10.2 and 12.3 (Kummer.lean lines 130, 153; FieldCounts.lean lines 62, 90), 12.1 (FieldCounts.lean line 43; Index.lean line 36), 13.5 (Statements.lean line 729).

**Adversarial table** (sampled targets, headlines, and targets a remark touches).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.1, Checks | d = 2, x = √2, u = e_(a_0); x = 3, d = 1; x ∈ k; deg μ > d | δ = −4/(2√2) = −√2; without sign √2, without (d!)² −1/(2√2); δ(3,u) = −(u₀ + 3u₁); p(x + ϑy) = ϑ(μ′(x)y + (d!)²ν(x)) | holds; root with position x unique as μ′(x) ≠ 0 | none |
| 7.2(i)–(iv), Checks | prime 2, c = 0, {1, 4+ϑ}; prime p, c = 1, {p+ϑp}; ∞, {2+ϑ}; Z = ∅; a = 0 | vel(a(4+ϑ)) = a, |a|₂ ≤ 1; a = 1/4 gives 4 > 1; [1/p]₁(p+ϑp) = 1; largest a = 1/2; vel([a]z) = as(s′/s − c·ord s) + as·c·ord(as) | holds; empty set slow for every r, nonempty forces r ≥ 0 | none |
| 7.3, Check | ℚ, p, c = 1, y = p, family {X} | evaluation: vel([1/p]₁·p) = −1; λ(X) = p − ϑ·ord(a)·p gives vel 0; I = ∅ needs r ≥ 0 | holds | none |
| 7.4(i)–(iv), Checks | S = {y}, g = 0; 1 + 1; n = 0 determinant; d = 0 | −1, 0, 1 (3 ≤ 4); ℓ¹(2) = 2 > 1; n! ≤ 2^(n²); (g+1)^n monomials × 2^(g+2) coefficients; Σ i!/(i−l)! ≤ (d+1)! | holds | none |
| 7.5, 7.6 | n = 1; ι = ∅, N = 0; y = 0 | pos(v) = y·N·adj(N)/γ = y; entry at κ(l) has position x_l; row (1, [η]); l₀ = 0, η = 1 | holds | C05 |
| 7.7, route, Check | n = 0, m = 1, g′ = 8; threshold n ≤ 6 | 11 > 2; (m(g′+1)+2)^(n+1) < 2^m exact for n ≤ 6 at m = 50(n+1)²; sizes G = m + m·g′, (G+2)(G+1)^n < 2^m; factors 2^(m+1), 2^(m+2), 2^(m+3) | holds | none |
| 7.8, 7.9, Checks | g = 1, 2; d = 1 | 9 > 8, 22 ≤ 64; ♯ has size (g+1)2^g ≤ 2^(2g+2); 200·9 = 1800, 3·29 = 87 ≤ 7776; classes (N+2)^(n_ι+1), choices ≤ 2^b | holds | none |
| 7.10, route | d = 1, Q = X − x̂; rows of T; first column | T rows (a(y−j), a/γ₁, 0…), (0,1,…,1), C(s_m, s_(i−1)); vel Φ(Z) = −f_T·vel Z₀, f_T a multinomial dividing d!; 2^(n+2)·2^(3(d+1)²) ≤ 2^(4(d+1)²) | holds | C05 |
| 7.11, route, Checks | d = 0, 1, …, 8; x = 3 over ℚ at w = 3, c = 1/3 | t = 6: b = 7776, 2b ≤ 46656, 3·6^11 = 1088391168 ≤ 6^12; every inequality exact for d ≤ 8; d = 0 vacuous with #𝒟 ≤ 4097 ≤ 4^8; at a = 1/3 the value 3 > 1 | holds | none |
| 7.12, 7.13, Checks | x = j; u = (−2, 0, 1) at √2; deg μ > d | c = 0 forces c′ = 0; ν = X² − 2 vanishes at √2, excluded by X_(a_2) − 1 | holds | C05 |
| 7.14, Checks | x = 0, d = 1, f = 2a₁; x = 2 | z = 2, h = log 2 > 0·bound; g(n+1)log 2 + g·n·h(x) ≤ g(2d+1)H for H ≥ 1 | holds; H ≥ 1 needed | none |
| 8.1, Checks | ℚ(√3), 1 + √3; 2 ∈ ℚ; 1 + i | values 2.732…, 0.732…, product 2; units ±(2+√3)^k: none below both | holds | N02 |
| 8.2, route, Checks | m = p²; p ∤ m with ord_p(α) = 1 | at ∗: |2c|_p ≤ 1; ξ = 1/p at a₀ has norm 1 with c = 1/p; |u₀|_p ≤ p·|α|_p ≤ 1 | statement holds; the Check's reason fails at p ∤ m | C02 |
| 8.3, 8.4 | K = ℚ, α = ±1; transcendental α; d = 0 | coordinates m, ∓1, 1; 1 + g_d ≤ G_d < σ(s); Σ η ≤ σ(s)² ≤ σ(s+1); d·2^(2σ(s+1)) ≤ 2^(σ(s+26)) | holds | none |
| 9.1, Checks | ℚ; ℚ(√2); ℚ(i) with k = ℚ | Y = e; Y(w₀) = e²√8 ≈ 20.9, candidates of norm ±1, ±2: minimum 3 + 2√2 (5.83, 0.17), h = 0.881 ≤ 1.520; e√2 ≈ 3.84, α = 1 fails to generate | holds; e^(m₀) > (2/π)^(r₂) | none |
| 10.1, Checks | ℚ(ζ₈)/ℚ(i); ℚ(√2); m = 1 | rd 4 and 2; log 4 ≤ log(2·√2·2); different exponents 4 ≤ 5 and 3 = 3; log 4 + 4 ≈ 5.39 ≤ 6 | holds | none |
| 10.2, 10.3, Checks | z = −1, 3, 12 with l = 2; ℚ(√2, √3); ℚ(ζ₇) | ℚ(i) ramified at 2 only; 5 subfields ≤ 16; 4 subfields | holds | C01, C06 |
| 11.1, route | σ = m = 2 | 32·8·5 = 1280 ≤ 2048; 30.7 ≤ 44.4; H/R₀ = log m/σ(s) | holds | none |
| 11.2, Check | U(2, 2) | ℚ(i), ℚ(√2), ℚ(√−2) ⊆ ℚ(ζ₈), disc 256, five subfields; 2^(2d+1) ≤ 2^(σ(s+37)) | holds | none |
| 11.3, Checks | d = 0, …, 60; m ≤ 300; m = 2310 | 2·(4d+4)^(8d+8) ≤ 2^((d+1)(d+79)), least margin 62 bits at d = 0; (d+1)(d+79) + 1521 = (d+40)²; #U(2, m) = 2^r or 2^(r+2) for every m ≤ 300; 1, 4, 2, 8, 16, 32, 64 | holds | none |
| 11.4, Checks | n = 0, l = d′ = 2; l = 0, 1 | 8·65536 > 65536; l(l+1) ≤ (d′+40)²; y + b ≤ y² | holds; n ≥ 1 needed | none |
| 12.1, Checks | disc 49, −23, −108 | floor roots 7, 1, 108 (a = 2, 2, 1); ind ≤ Σ(e−1)f; `Nat.floorRoot` is the product of p^(k/n) | holds | none |
| 12.2, Checks | a = 1; D = 1; d = 0 | at most X^(1/a) moduli, each C·r^ε ≤ C·X^ε; C ≥ 0 from m = 1 | holds; ε ≥ 0 and X ≥ 1 needed | none |
| 12.3, route, Checks | ℚ; ℚ(√−5), l = 2; ℚ(√−420), l = 2, M the compositum | (2, 1+√−5)² = (2), M = ℚ(√−5, √2), 40; eight classes in one M against l^l = 4 | statement holds; one route sentence false as written | R02 |
| 13.1–13.4, Checks | d = 0, 1; degree ≤ 2 | 6, 61, 607, 6086 fundamental discriminants ≠ 1 up to 10, 10², 10³, 10⁴; at most two per absolute value, first pair at 8; 2^r ≤ 2^(2^n)·m^(1/n) | holds | none |
| 13.5, 13.6, Checks | l = 1; discriminants −15, −84, −420, −5460 | 2^(t−1) = 2, 4, 8, 16; 45² = 2025, 47² = 2209; l^(1/n) ≤ l; C = l^l·l^ε·A(d·l, n) | holds | none |
| Layer examples | ℚ(√3), m = 6; degree ≤ 2 at m = 6; A(2,1) | (1+√3)² = 2(1+√3) + 2; eight fields; 42² = 1764; B(1,1,1) = A(2,1) | holds | none |

**Supplier citations** (base = EffectiveCountsOfNumberFieldsAndClassGroupTorsion, read in its design at its current head; the others on main).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1 | base §2.2 | in the base's design only | yes: sizes of integer polynomials | R01 |
| 7.2 | base §2.1 | in the base's design only | yes: \|x\| = exp(−ord·step), value group, ord = 0 at infinity | R01 |
| 7.4 | base §2.2 | in the base's design only | yes: sum of two (max + 1), products, renaming | R01 |
| 7.11 | base §2.1 | in the base's design only | yes: restriction, ord_w = e·ord_q | R01 |
| 7.11 | base §2.2 | in the base's design only | yes | R01 |
| 7.11 | base §2.3 | in the base's design only | yes: (ii) for g ≥ 1 | R01 |
| 7.13 | base §2.2 | in the base's design only | yes | R01 |
| 7.13 | base §2.3 | in the base's design only | yes: (ii) | R01 |
| 8.2 | base §1.2 | in the base's design only | yes: unramified outside m | R01 |
| 8.2 | base §2.1 | in the base's design only | yes: integrality as \|x\|_𝔭 ≤ 1 | R01 |
| 8.2 | base §2.5 | in the base's design only | yes: (i) with ρ = 1, the lattice | R01 |
| 8.3 | base §2.3 | in the base's design only | yes: (i), (ii), (v) | R01 |
| 8.3 | base §2.7 | in the base's design only | yes: slow vectors, R(g, C, η, H) | R01 |
| 8.4 | base §2.7 | in the base's design only | yes | R01 |
| 8.4 | base §2.9 | in the base's design only | yes: (i), (iii) | R01 |
| 8.4 | base §3.1 | in the base's design only | yes: 𝒮 as a proposition | R01 |
| 8.4 | base §6.3 | in the base's design only | yes: any growth scale, #ι ≤ σ(s), g ≤ σ(s), C ⊆ ℚ, η ≥ 0, H ≥ 0 | R01 |
| Layer 10, opening | ArithmeticGaloisDuality §R02.3.1 | yes, on main | yes: the convention through `Algebra.IsUnramifiedIn` | — |
| 10.1 | base §1.2 | in the base's design only | yes | R01 |
| 10.2 | base §1.2 | in the base's design only | yes | R01 |
| 10.3 | ArithmeticStatisticsPartI §0.7 | yes, on main | yes: embedded fields in a field of characteristic 0 | — |
| 11.1 | base §1.2 | in the base's design only | yes | R01 |
| 11.1 | base §2.9 | in the base's design only | yes: (ii) | R01 |
| 11.1 | base §3.1 | in the base's design only | yes | R01 |
| 11.2 | base §1.2 | in the base's design only | yes: U(d, m) | R01 |
| 11.2 | base §2.9 | in the base's design only | yes: (iii) | R01 |
| 11.2 | base §3.1 | in the base's design only | yes | R01 |
| 11.3 | base §1.2 | in the base's design only | yes: A(d, n) | R01 |
| 11.3 | base §2.8 | in the base's design only | yes: (i), (iii) for X ≥ 2 | R01 |
| 11.3 | base §2.9 | in the base's design only | yes: (iv) | R01 |
| 11.3 | base §3.1 | in the base's design only | yes | R01 |
| 11.4 | base §1.2 | in the base's design only | yes: (iii) | R01 |
| 11.4 | base §2.8 | in the base's design only | yes: (v) | R01 |
| 12.1 | base §1.1 | in the base's design only | yes: ind(K, γ), Ind(a) | R01 |
| 12.1 | base §1.2 | in the base's design only | yes: (i) | R01 |
| 12.2 | base §1.1 | in the base's design only | yes: (iii) | R01 |
| 12.2 | base §1.2 | in the base's design only | yes: (i) | R01 |
| 12.2 | ArithmeticStatisticsPartI §0.7 | yes, on main | yes | — |
| 12.3 | ArithmeticStatisticsPartIV §3.1 | yes, on main | yes: h_m(K) on Mathlib's `ClassGroup` | — |
| 12.3 | base §1.2 | in the base's design only | yes: (i), (ii) | R01 |
| 13.1 | base §1.2 | in the base's design only | yes | R01 |
| 13.1 | base §3.1 | in the base's design only | yes | R01 |
| 13.2 | base §1.2 | in the base's design only | yes | R01 |
| 13.2 | base §3.1 | in the base's design only | yes | R01 |
| 13.3 | base §1.1 | in the base's design only | yes: Ind(1) | R01 |
| 13.3 | base §1.2 | in the base's design only | yes | R01 |
| 13.3 | base §3.1 | in the base's design only | yes | R01 |
| 13.4 | base §1.1 | in the base's design only | yes | R01 |
| 13.4 | base §1.2 | in the base's design only | yes | R01 |
| 13.4 | base §3.1 | in the base's design only | yes | R01 |
| 13.5 | ArithmeticStatisticsPartIV §3.1 | yes, on main | yes | — |
| 13.5 | base §1.2 | in the base's design only | yes: B = A(d·l + 1, n) | R01 |
| 13.5 | base §3.1 | in the base's design only | yes | R01 |
| 13.6 | ArithmeticStatisticsPartIV §3.1 | yes, on main | yes | — |
| 13.6 | base §1.1 | in the base's design only | yes | R01 |
| 13.6 | base §1.2 | in the base's design only | yes | R01 |
| 13.6 | base §3.1 | in the base's design only | yes | R01 |

Citations in Checks and in the scope paragraph, resolved on main: ArithmeticStatisticsPartV §3.3 (the count of quadratic fields by fundamental discriminants), ArithmeticStatisticsPartV §3.9 (MalleWeak, C04), ImaginaryQuadraticClassNumber §1.3 and §2.3 (the bound √|D|·(1 + log|D|)/π for D ≠ −3, −4), ExplicitNumberFields §0.7 (Serre's bound, for Galois extensions), the completed NumberFieldArithmetic (tame and wild exponents).

**Library declarations opened at the pins.** Every backticked library name of the README exists at the pins (79 code spans checked). Those whose statement the routes rely on, read in full: Mathlib `Nat.floorRoot` (0 if n = 0 or a = 0, else the product of p^(k/n)) and `Nat.pow_dvd_iff_dvd_floorRoot` (Data/Nat/Factorization/Root.lean); `Chebyshev.psi_le_const_mul_self` (ψ x ≤ (log 4 + 4)·x for x ≥ 0) and `Chebyshev.psi_eq_log_lcmUpto` (NumberTheory/Chebyshev.lean); `NumberField.mixedEmbedding.exists_ne_zero_mem_ringOfIntegers_lt` (strict inequality between the Minkowski bound and the volume, strict bounds w a < f w; NumberTheory/NumberField/CanonicalEmbedding/ConvexBody.lean); `NumberField.abs_discr_gt_two`; `aeval_derivative_mem_differentIdeal` (needs the generator to generate) and `pow_sub_one_dvd_differentIdeal` (RingTheory/DedekindDomain/Different.lean); `Ideal.card_inertia_eq_ramificationIdxIn` (separable residue fields; NumberTheory/RamificationInertia/Galois.lean); `IsArithFrobAt.exists_of_isInvariant` (finite residue field); `NumberField.not_dvd_discr_iff_isUnramifiedIn`; `NumberField.logHeight₁_eq` (NumberTheory/Height/NumberField.lean); `IsGalois.normalClosure` (C06). Tau Ceti `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_le_ramificationIdx_sub_one_add_multiplicity_span` (the bound e − 1 plus the multiplicity of w in (e); NumberField/LocalGlobal/Different/Wild.lean), `TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal` (NumberField/Discriminant/Tower.lean), `NumberField.absLogHeight₁_eq_of_minpoly_eq`, `NumberField.absLogHeight₁_natCast` (NumberTheory/Height/NumberField.lean), `Height.mulHeight₁_le_pow_mul_prod_mulHeightAff`, `Nat.tower`, `Nat.monotone_tower`, `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`.

**Duplication audit.** By object, at the pins and across main and the open heads: nobody states derivative minors, an arithmetic derivation, slow sets or slow evaluations, relative minima, the discriminant-multiplicity count, or a bound for #Cl(K)[l] from fields unramified outside m. Tau Ceti has the ramification of radical extensions at unit radicands (C01) and a discriminant bound through the ramified primes inside its proof of Hermite's theorem (NumberField/Discriminant/RamifiedSupport/Hermite.lean: the different divides [L:K]!·∏𝔭), which 10.1 sharpens to lcm(1, …, n) and the scope paragraph names. NumberFieldArithmetic §6.5 is the exact exponent formula for the discriminant under a permutation action; 12.1 is the weaker divisibility p^ind ∣ disc and uses none of it. EffectiveBoundsPartII owns Couveignes's unconditional count by discriminant, a different theorem from the conditional 13.3. No id this README cites is dropped by an open pull request, no open pull request changes this roadmap, and the base's design hands exactly these subjects to this continuation.

Overlap check: read ArithmeticTensorPrices, SubspaceTheorem, ExplicitConsequencesOfAbcPartII, TruncatedCountingAndTheAbcConjecture, NumberFieldArithmetic, EffectiveBoundsPartII; nothing shared.

Downstream use: fields unramified outside m (11.3, from the Summary and the source's Statements.lean), 6 clauses: 𝒮 → base §3.1 (R01); d, n ≥ 1, m ≥ 1 → stated; embedded fields in A → ArithmeticStatisticsPartI §0.7; unramified outside m and U(d, m) → base §1.2 (R01); A(d, n) → base §1.2 with Tau Ceti `Nat.tower`; "at most" → base Conventions.

Downstream use: class-group torsion (13.5), 5 clauses: 𝒮 → base §3.1; number field of degree ≤ d → Mathlib `NumberField`; #Cl(K)[l] → ArithmeticStatisticsPartIV §3.1; abs(disc K)^(1/n) → Mathlib `NumberField.discr`; B(d, l, n) → base §1.2.

Downstream use: Malle's upper bound (13.4), 5 clauses: 𝒮 → base §3.1; abs(disc K) ≤ X, X ≥ 1 → stated; Ind(a) → base §1.1; A(d, n)·X^(1/a+1/n) → base §1.2; the form for a given Galois group → no provider (C04; it is a consumer's statement, not one of this roadmap's ten).

Source independence: 24 passages compared with 1 source (the 15 sampled statements and 9 further passages: the openings of Layers 7 and 8, the definitions of 7.2, 7.3 and 8.1, the routes of 8.2, 11.1, 11.3 and 12.2), none shared beyond formulas and statements of a dozen words; largest share LSABC26, 35 of 35 locator blocks; contents compared with LSABC26's file tree: independent (Layer 7 gathers some fifteen files from several folders, Layers 10 and 12 divide one file between them, 13.1–13.5 are not in the source's order; 11.1–11.3 follow three theorems of one file in an order the needs force: 11.2 needs 11.1, 11.3 needs 11.2). The first Check of 7.2 is the source's example of a slow set at π = 2, recomputed.

Research link: The README places 13.4 in Malle's conjecture (ArithmeticStatisticsPartV §3.9) and 13.5 in bounds for torsion of class groups; LSABC26's Statements.lean names these as the l-torsion conjecture, the discriminant multiplicity conjecture and Malle's upper bound, deduced from its short tangent theorem. Both rest on the README and on LSABC26, which is unrefereed.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory. The headline targets (the counts given 𝒮) and the central notions (derivative minors, arithmetic derivation, slow sets) are carried only by LSABC26, a GitHub Lean repository; the README cites no refereed source. Maintainers' decision 1 names the Alpöge–Anonymous–Claude repository; LSABC26 says it is a rewriting of that release in another repository, and I could not confirm that the release carries these notions.

## Not verifiable

- Whether the release that LSABC26 rewrites states the same notions and theorems: its text was not read.
- LSABC26 TangentLifting/OneVariable.lean and TaylorRelation.lean (cited in 7.10), ScalingFactors.lean and SlowFamilies.lean (7.8, 7.9), MovingSpaces.lean and BestBasis.lean (7.5, 7.6) were opened only for the names cited; these sections are outside the sample, and their statements and routes were checked by computation instead (7.10's route is the README's own, and was recomputed in full).
- The base's sections were read in a design that is still under review; the table of supplier citations holds for that text only (R01).
- Elaboration: not available in this lane.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Scope: the sole source, LSABC26, is an unrefereed Lean repository (lsernau/abc-lean), a rewriting of the release that maintainers' decision 1 names; the decision names another repository. Does it cover this roadmap?
- Scope: every count of Layers 11 and 13 and 8.4 assumes the proposition 𝒮 of the base's §3.1; neither this README nor any roadmap plans a proof of it.
- Order: this design cites a base roadmap that is itself a design under review, in no merge order (R01). Should it wait for the base's acceptance, or be reviewed again then?
- Licence: LSABC26's manifest entry is recorded as an author's page; its README credits the proofs to Alpöge et al. and the rewriting to Luke Sernau, with Claude. The repository's licence was not read here.
- Personal mathematics: the source's owner and credited authors match no author named to me for this work.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fe487e7a60fe3b08dc32f66faf4b5408e805846b", "job": "REV-DESIGN-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->

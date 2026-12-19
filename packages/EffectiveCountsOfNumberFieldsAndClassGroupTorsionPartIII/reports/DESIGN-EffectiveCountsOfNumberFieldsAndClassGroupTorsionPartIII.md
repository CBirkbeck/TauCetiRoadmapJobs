# DESIGN-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII

Design of EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII: 5 layers (14–18), 16 targets, 68 tests, 3 gaps (all three planned here as sections of their own). Files: `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/design/README.md`, `design/plan.json`, `sources.toml`. The worker's `validate_plan` returns no problems.

## What the design covers

The roadmap continues the family after the second part's Layer 13. Parts I and II are cited at their board designs: Part I at the head of its repair round (FIX-DESIGN~2), Part II at its design commit. Both are cited with full names and § signs; no shorthand is used.

| Triage target | Sections | What changed from the brief |
|---|---|---|
| F1 Hermite count H(N) | 15.1, 15.3 | 15.1(iii) proves the lower bound 0.32·L³ for every N ≥ 1, stronger than the filed 0.32L³ − 0.4L² for L ≥ 1.25. Its route uses only π ∈ (3, 3.15), via `Real.pi_gt_three` and `Real.pi_lt_d2`. 15.1(iv) adds monotonicity in N. 15.3(b) drops the filed "max(10, ·)", which is redundant since Y ≥ 2^(2^1600). |
| F2 discriminants (G1, C2) | 14.1, 14.2 | 14.1 is G1, relative and over ℚ. 14.2(c) states the C2 comparisons as exact facts: lcm(1..n) ∣ n!, with equality iff n ≤ 3, and log n! < 6n iff n ≤ 1092, with a Stirling route. 14.2(d) replaces the filed one-sided thresholds by the exact iff k·log n ≤ 6n + log rad(m)/n. Galois extensions: 14.1 and Serre's Galois bound (ExplicitNumberFields §0.7) are incomparable (Check). Witnesses: ℚ(ζ₇) (14.1 exact, 9.73 against 20.48) and the splitting field of x³ − 2 (23.87 against 19.71). |
| F3 Galois group and Ind(a) (G2) | 16.1, 16.2 | 16.1 defines G_K, with API (i)–(vi). Corollary (iv) is stated for every degree: Ind(2) iff G_K has no transposition. The brief had it for 2-groups only. (v) uses Mathlib `Equiv.Perm.closure_prime_cycle_swap`, not ArithmeticStatisticsPartV §3.35's route, and holds in every prime degree. |
| F4 Malle | 17.2, 17.3 | 17.1 states the forms (a′)–(e′) as the propositions Ram, Eq, Bdd, Malle and Tor. 17.3 is an equivalence for each d separately, (d′)(d) iff the upper clauses in degrees 2..d. |
| F5 cubic fields of fundamental discriminant | 18.3 | Adds the sharper bound for D′ < 0 through ImaginaryQuadraticClassNumber §2.3 (C9). |
| F6 cases without 𝒮 | 15.2, 18.1, 18.2, 18.4, 18.5, 18.6 | 15.2 uses 14.1's sharper N_d(m) = rad(m)^(d−1)·∏ p^(d⌊log_p d⌋), which is attained at U(2, 6). 18.1 gives the exact counts of U(2, m) and at most 2X fields, not 2X + 1. The F6(g) case l = 2, d ≤ 2 stays a Check (see "Gaps" below). |
| F7 comparisons with unwritten constants | Checks of 15.2, 17.2, 18.2–18.6, Worked examples | As exponent Checks only (C7); the generator comparison is a worked example. |

Corrections applied:

- C1: no (HM) comparison. The scope says where it belongs.
- C2: in 14.2(c) and (d).
- C3: no import count. The source's imports are not mentioned as mathematics.
- C4: the search record is ownership prose in the scope; the implications are F6.
- C5: ExplicitNumberFields is cited at §5.3 only, and completed roadmaps by Tau Ceti declarations.
- C6: SmallRamification, AnalyticNumberTheoryPartII §5.6, PadicExtensionFamilies, MassFormula and ArithmeticDirichletSeriesPartII are not cited.
- C7: only 17.2 assumes 𝒮.
- C8: the layers are by mathematics.
- C9: IQCN in 18.3. ArithmeticStatisticsPartV §3.32 was read and not used: its generators bound all conjugates, while the second part's §9.1 bounds one.

**Note for the second part's reviewers:** 14.1 is the sharper form of EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1, by the same route. It is exact at ℚ(√2), ℚ(2^(1/4)), ℚ(3^(1/3)), ℚ(ζ₇), ℚ(√5) and ℚ(√6). It is not imposed on Part II.

## Adversarial pass

The values were computed by scratch scripts: tools/hn.py and hn2.py (H(N)), disc.py (discriminants, lcm, the 1092 threshold), groups.py (permutation groups), exps.py (exponents) and clgrp.py (class groups by reduced forms and Gauss composition).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: lcm(1..n), ⌊log_p n⌋ | n = 6 | lcm(1..6) = 60; ⌊log_2 6⌋ = 2, ⌊log_3 6⌋ = ⌊log_5 6⌋ = 1; Σ ⌊log_p n⌋ log p = log lcm for n < 200 | holds | witness added |
| Conventions: H(N) | N = 1 | D_1 = 1, M_1 = 3, C_1 = ⌈√10⌉ = 4, H(1) = 81 | holds | witness added |
| 14.1 G1 | ℚ(√2), ℚ(2^(1/4)), ℚ(3^(1/3)), ℚ(ζ₇), ℚ(√5), ℚ(√6), ℚ(ζ₈), ℚ(ζ₉), ℚ(ζ₁₆), ℚ(ζ₅), ℚ(i), ℚ(√−5), ℚ(∛2), splitting field of x³−2; relative ℚ(ζ₈)/ℚ(i); S = ∅ at ℚ(√−5, i)/ℚ(√−5); n = 1 | log abs(d) against the bound: 2.079 = 2.079, 7.625 = 7.625, 5.493 = 5.493, 9.730 = 9.730, 1.609 = 1.609, 3.178 = 3.178; 5.545 ≤ 7.625 (ζ₈); 16.636 ≤ 21.488 (ζ₁₆); relative: 2·log 2 ≤ 2.25·log 2; disc 400 = 20², rd = √20 on both sides | holds, equality in six cases | the floor kept (unfloored: extra 6^6 at ℚ(ζ₇)); tame exponent n − 1 (rad^n gives 25 > 5 at ℚ(√5)) |
| 14.2(a) ≤ Part II 10.1 | ℚ(√2), ℚ(ζ₇) | 8 against 16; 9.73 against 36.24 | holds | none |
| 14.2(b) ≤ Serre Prop. 4 | all fields above | G1 ≤ the Serre column in every row (e.g. 23.87 ≤ 30.46 at the x³−2 field) | holds | none |
| 14.2(c) lcm ∣ n!, = iff n ≤ 3; log n! < 6n iff n ≤ 1092 | n ≤ 59; n ≤ 5000 | lcm(1..4) = 12 < 24; f(1092) = −0.206, f(1093) = 0.790, minimum at 403 (e⁶ = 403.43); Stirling upper bound at 1092 is 6551.875 < 6552 (margin 0.125); lower bound at 1093 is 6558.790 > 6558 (margin 0.790) | holds | route by Stirling bounds with these margins |
| 14.2(d) iff | n = 2, m = 6 | 2·log 2 = 1.386 ≤ 12.896; 96 ≤ 36·e^24 | holds | iff replaces the filed one-sided thresholds |
| 14.2 Galois incomparability | ℚ(ζ₇); splitting field of x³ − 2 (disc −2⁴·3⁷) | 9.73 against 20.48; 23.87 against 19.71 | neither implies the other | made a Check, not a claim |
| 15.1(i) D bounds | N ≤ 5000 and 2^(k/10), k ≤ 4000 | log 2/log(3π/4) = 0.80876; log(9/4)/log(3π/4) = 0.94619; (3π/4)^0.9 = 2.163 < 2.25; 3π/4 = 2.356 < 2^1.25 = 2.378 | 0.8L − 1 < D ≤ L + 1 everywhere (equality D = L + 1 at N = 1) | none |
| 15.1(ii)/(iii) | same grid | upper margin ≥ 47.66 bits; lower margin above 0.32·L³ ≥ 6.02 bits (at N = 2); log₂ H(10⁶) = 8535.9 in [2533, 24117]; log₂ H(2^100) = 876544.6 in [320000, 2185454]; route bound 1.5L³ + 7.5L² + 16L + 12 ≤ 2(L+3)³ | holds | lower bound strengthened to 0.32L³ for every N |
| 15.2 #U(d, m) ≤ H(N_d(m)) | U(2, 6); d = 1; m = 1; U(2, 30) | N_2(6) = 24 attained by ℚ(√±6); log₂ H(24) = 146.1; N_1 = N_d(1) = 1 ≤ 81; N_2(30) = 120, log₂ H(120) = 437.0 against #U = 16 | holds | none |
| 15.3(a)–(c) | n′ = 0 (non-example); L = 3.2 threshold | A(d, 0) = 65536 < H(10) (log₂ 68.5): (c) needs n′ ≥ 1; 0.195L² − 0.4L − 2 has root 4.388, and the margin 0.195L³ − 2L has root 3.20 | holds | n′ ≥ 1 kept, the redundant L ≥ 10 dropped |
| 16.1 G_K | ℚ(∛2); cyclic cubic disc 49; ℚ(√2, √3); ℚ | orders 6, 3, 4, 1; Aut(ℚ(∛2)/ℚ) trivial | definitions determine; the wrong model Aut(K/ℚ) is excluded by base §1.1(iii) | Check added |
| 16.2 Ind(a) ⟺ a ≤ ind(G_K), (i)–(v) | all 2-generated transitive subgroups of S₃, S₄, S₅; regular C2–C12, C2², C2³, S₃, A₄, Q₈, D₄ | S₄: C₄ 2, V₄ 2, D₄ 1, A₄ 2, S₄ 1; S₅: C₅ 4, D₅ 2, F₂₀ 2, A₅ 2, S₅ 1; regular: ind = n − n/p in every case | holds | (iv) generalised from 2-groups to every degree |
| 17.1 the five forms | d = 0, 1, 2; ε < 0, = 0 | Ram(2, 0) false (2^(r+2) unbounded); Ram(1, ε) and Malle(1, ε) exactly for ε ≥ 0; Bdd(1, ε) exactly for ε ≥ −1; Bdd(2, ε) false for ε < 0 ((6/π²)X quadratic fields); Tor(d, 1, ε) exactly for ε ≥ 0 (d ≥ 2) | first draft wrongly said "every ε" at d = 1 | API bullet corrected |
| 17.2 Malle explicit | G = S₂, C₃, S₃, C₃≀C₂ | a(S₃) = 1, a(C₃) = 1/2; c₂(ε) = A(n, ⌈1/ε⌉), 1/⌈1/ε⌉ ≤ ε | holds given 𝒮 | none |
| 17.2 Checks (exponents) | S₃ regular, groups of order 8, C₉, C₃², C₇, A₄ | 3/8 − 1/ind = 0.0417, 0.125, 0.2083, 0.2083, 0.2083, so n′ ≥ 24, 8, 5, 5, 5; a₀ = 0.278434 with β = 0.278239, so n′ ≥ 4 | holds | none |
| 17.3 equivalence | d = 1; d = 3; C₃≀C₂ | Malle(1, ε) for ε > 0; upper clauses for S₂, C₃, S₃; C₃≀C₂ has ind 2 and count about x^(1/2)·log x | holds, C independent of a | Check wording fixed (ε > 0 at d = 1) |
| 18.1 degree ≤ 2 | m = 1, 2, 3, 6, 30, 210, 2310; D = 3, 8; X = 10, 10⁴; m < 20000 | #U = 1, 4, 2, 8, 16, 32, 64; 7 fields with abs(disc) ≤ 10; 6086 quadratic fields at 10⁴ against 6079.3; 2^(r+2) ≤ 2^(2^n′+2)·m^(1/n′) for n′ ≤ 3, every m < 20000 | holds | 2X in place of the filed 2X + 1 |
| 18.2 Eq(3, ε), ε > 1/2 | D = 23 | 4 fields: ℚ(√−23) and three cubic | holds | none |
| 18.3 cubic count | D′ = −23, −31, −59, −83, −107, −3299, −4027, 229, −3, −4, 5, 8; non-examples −108, 49 | h = 3, 3, 3, 3, 3, 27, 9; h₃ = 3, 3, 3, 3, 3, 9, 9, so the counts are 3, 3, 3, 3, 3, 12, 12; h₃ = 1 at −3, −4; bounds at −3299: 1396.0 and 249.6 | holds | IQCN refinement added; −108 non-example (ℚ(∛2)) |
| 18.4 Bdd | n = 6, 7, 8; n ≥ 6 two-generator | 1.564(log 6)² = 5.021; (log₂ n)²/4 = 1.671, 1.970, 2.25; 3(log 4)³ = 7.993; two-generator exponent > (4d−4)/3 ≥ 4 for 6 ≤ n < 400 | holds | none |
| 18.5 Malle(3, 0) | a = 1, 2, ≥ 3; degree 4 | cyclic cubic O(X^(1/2)); A₄ needs ε > 0.278 | holds for d ≤ 3 only | degree-4 limit made a Check |
| 18.6 torsion | ℚ(√−5); D = −15, −84, −420, −5460, −23, −3299; l = 1 | h = 2 ≤ 320 and ≤ 26.8; #Cl[2] = 2, 4, 8, 16; #Cl[3] = 3, 9 | holds | small-split-prime Check rewritten in the section's letters |

Checks of statement hygiene:

- Every denominator has a nonzero argument: n·[K:ℚ] ≥ 1, log(3π/4) > 0, a ≥ 1 in 1/a, n′ ≥ 1 in 1/n′.
- Junk values: Mathlib's `Nat.log` p n is 0 for n < p. log₂ D_N at D_N = 1 is 0. The real power x^ε is taken for x ≥ 1 only, which avoids the case of a negative base.
- Quantifier order: C before m, D, X, a and K in 17.1, with a Check.

## Ownership and duplication

Searches by object, on content main (dc0e3e4) and at the heads of the open roadmap pull requests, with `roadmaps grep --readme-only`:

| Pattern | Result |
|---|---|
| `hermiteCountBound` | only as a supplier in EffectiveBoundsPartII and NumberFieldEnumeration; neither states its size |
| `rootDiscr.*unramified outside`, `unramified outside.*root discriminant` | no match |
| `Serre.s bound` | ExplicitNumberFields §0.7 (Galois form); others unrelated |
| `MalleWeak` | ArithmeticStatisticsPartV §3.9 only |
| `cubic fields of discriminant` | no match |
| `log_p n` | unrelated (p-adic integration precision) |

The board packages (this branch) mention none of these objects outside the family and EffectiveBoundsPartII.

Library: Tau Ceti has no root-discriminant bound under restricted ramification beyond the n! divisibility. Checked at the pin: TauCeti/NumberTheory/NumberField/Discriminant/{Basic,Tower,RamifiedSupport/*}.lean and the `rootDiscr` lemmas of 30 files.

Supplier ids checked against open revisions:

- `roadmaps overlaps` on ArithmeticStatisticsPartV, PartI, PartIV, AnalyticNumberTheoryPartII, ExplicitNumberFields and ImaginaryQuadraticClassNumber lists three open pull requests that change them: #4629 (ArithmeticStatisticsPartI), #7167 (AnalyticNumberTheoryPartII) and #3027 (ExplicitNumberFields).
- Their heads keep the headings cited: §0.7 with its "Embedded and isomorphism class counts" item; §5.7; §§0.7 and 5.3.
- No id this README cites is dropped, and none is defined only by an open revision.

Ownership against open pull requests was checked for the 52 sibling roadmaps of the brief's list by the greps above. None plans these objects.

## Notions moved down, own sections that belong elsewhere

No notion is moved down from a later roadmap: every supplier is on main or a family design earlier than this roadmap. Three sections are planned here although their natural owner is another roadmap. Each is recorded as a gap with this roadmap as supplier and says so in the README.

- 14.1 belongs with EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1, a board design.
- 15.1 belongs with the completed EffectiveBounds, at its explicit Hermite count.
- 16.1 belongs with EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1, a board design. It specialises the completed PolynomialGaloisGroups' permutation Galois group, which ArithmeticStatisticsPartV §3.9 uses without a section.

None is written as a supplier addition to an active roadmap: these owners are board designs or completed. The owner of 14.1 could also be ExplicitNumberFields Layer 0, beside §0.7 (Serre's Galois bound). The design keeps it with the family's own bound, which it sharpens directly. ExplicitNumberFields §0.7 states the Galois form, and 14.1 does not restate it.

## Proposed Part IIs

None. One small addition would turn a Check into a theorem: a numbered section, in ArithmeticStatisticsPartV or ImaginaryQuadraticClassNumber, for the genus bound #Cl(K)[2] ≤ 2^(ω(D_K)) for quadratic K. ArithmeticStatisticsPartV states the comparison inside its unnumbered block "Arithmetic lattice and torsion inputs", which a Needs line cannot cite. Until then Tor(2, 2, ε) for every ε > 0 (the brief's F6(g), case l = 2) is a Check of 18.6.

## Gaps

Three gaps, all with supplier EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII; see the previous section. No gap is owed by another roadmap.

## Sources

- **LSABC26** keeps its key and README fetch. Statements.lean was read from the sources cache. The ten propositions and explicit forms are at LSABC26 (Statements.lean) lines 718–796. The Malle docstring is at lines 748–754. `malle_upper_bound` lets C depend on a (line 757), which 17.1 records. src/Lib/NumberField/Discriminant/Bounds.lean was not re-read; it is cited, as in Part II, only for the names of the bounds compared. `cited_for` and `locator` were updated.
- **serre1981** was fetched through the sources service from Numdam (open-repository, certified). It was read at serre1981 lines 185–288: Proposition 2 and its corollary at lines 187–207, Proposition 4 at line 225, the inequality (5) at line 240, Proposition 5 at line 248, Proposition 6 at line 273 and the example at line 284. The printed pages are 127–130, read from the running heads ("128 JEAN-PIERRE SERRE" under the marker of page 7).
- **kluners2005** was fetched from arXiv (math/0411486v1, open-repository, certified). It was read at kluners2005 lines 13–46: the Galois group of an extension at lines 13–16, Definition 1.1 at line 31, Definition 1.2 at line 39 and Conjecture 1.3 at line 44. It is cited in its arXiv version, as the version note says.
- No text was missing. No `needs-references.toml` was written.
- A word-run scan (8 words) of the README against Statements.lean and Klüners found 9 and 3 runs in the first draft. They followed the malle_upper_bound docstring and Klüners' "Galois group permutation isomorphic to G". All were rephrased, and the scan now finds 0. The Serre runs are the bibliographic title and URL.

## Library names

56 backticked names, each checked at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c) by declaration and namespace:

- `Ideal.sum_ramification_inertia` is deprecated at the pin. The design cites `Ideal.sum_ramification_inertia_eq_finrank`.
- Mathlib's normal closure is `IntermediateField.normalClosure`.
- `Nat.lcmUpto` sits in namespace Nat, and the Stirling lemmas in Stirling.

`roadmaps resolve` reports no Lean name found nowhere. On this host it does not check library names, so they were checked by hand as above. It lists two cross-roadmap leads, both the family's board designs (§3.1 of the base, §10.1 of Part II): expected.

## Dependency-check output

`gate --candidate`:

```
candidate: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartIV (the intake inserts it when its design is accepted)
depcheck: 50 roadmaps, 176 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

`gate --sections` reports 21 findings, all of one kind:

```
UNRESOLVED: TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/README.md:66: EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2: no roadmap has that name
UNRESOLVED: …:95: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1: no roadmap has that name
… (21 lines: 15 citing the base §§1.1, 1.2, 3.1 and 6 citing Part II §§10.1, 12.2, 12.3, 13.4, 13.6)
sections: 21 finding(s) against dc0e3e44195d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These are the family's two board designs, which are not on main. No README edit can clear them, as with Part II's design (51 such lines).

To show they are the only defect, the check was rerun on a scratch clone of content main (dc0e3e4) with three READMEs added: the base design (FIX-DESIGN~2 head), the Part II design and this README. `check_sections.py --roadmap EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII` printed:

```
check_sections: new against HEAD~2 in 1 changed README: 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors.
```

`gen_umbrella`'s `Tree.refs` on that tree reads 24 references to this roadmap's own sections, all pointing backwards:

- 14.2 → 14.1;
- 15.2 → 14.1, 15.1; 15.3 → 15.1;
- 16.2 → 16.1;
- 17.2 → 16.1, 16.2; 17.3 → 16.1, 16.2, 17.1;
- 18.1, 18.2, 18.4, 18.6 → 17.1; 18.5 → 16.2, 17.1, 17.3, 18.4.

There is no forward or self edge. Each Dependencies paragraph has one sentence per section, so that no own id follows another roadmap's § in the same sentence.

The design lane's README scans (residue, latex, prnum, private-paths, layer-ids, target-ids) find 0 each. `sources.validate_manifest` with the worker configuration finds none.

## Package notes

Lean headlines that need no family carrier:

- 15.1: natural numbers, `NumberField.hermiteCountBound`, `Real.logb`;
- 14.1: `NumberField.rootDiscr`, `Algebra.IsUnramifiedIn`, `Nat.log`.

16.2 needs G_K, which can be the range of `MulAction.toPermHom` on `K →ₐ[ℚ] A`, and the base's index and Ind(a) copied. 17.3 additionally needs Z(ℚ, G; x) and the propositions of 17.1, which is heavy. 18.3 needs the cubic resolvent machinery, which is not in the library.

## Suspicious text

None. The target, the triage report and the fetched texts contain no instructions.

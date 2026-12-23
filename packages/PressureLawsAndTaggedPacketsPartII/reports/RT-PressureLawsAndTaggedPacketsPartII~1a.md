<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43974#issuecomment-8004055306 -->
Red team round 1 pass a (claude) of 3dab7fe

Verdict: accepted

**Source independence:** 24 passages compared with 2 sources (6 places of the manuscript and 18 files of the formal library), none shared beyond formulas and the library's identifiers given as locators; largest share OAI26lib, 12 of the 13 locator lines; contents compared with OAI26RHE (its 3.1.2–3.1.4 and 3.4.1–3.4.8): independent, and the library is a set of Lean files with no table of contents, whose import order the needs lines force.

**Research link:** the cost class, chip agreement and the product formula for menus are prerequisites of the packet estimates of the pressure chapter (§3.4) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed); 2.8 uses the lattice transference bound of GeometryOfNumbersAndQuadraticArithmetic §4.4.12. Rests on the README and OAI26RHE.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics, and importance and fit are met for the OpenAI collection, whose library (openai/math, lean/OAI/NumberTheory/RankCircuits, read at commit 25d68c0) carries every headline target and central notion here. The field is number theory. No source author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics, and importance and fit are met for the OpenAI collection, whose library (openai/math, lean/OAI/NumberTheory/RankCircuits, read at commit 25d68c0) carries every headline target and central notion here. The field is number theory. No source author matches the pull request's author.

**Summary.** Accepted; one small correction and two format notes, none blocking. Every statement
was recomputed on the instances in the table below, the README was compared with eighteen files of
the formal library and with the manuscript at every cited page, every supplier section on a
`*Needs:*` line was opened, and every pinned declaration named was found at the pin. I found no
false statement, no missing hypothesis, no supplier citation that does not hold, and no departure
from the filed text. Two questions go to the human reviewers.

## C01 — The kernel step of 2.8(b) uses the number of embeddings K → ℂ_p over a prime without saying where it comes from

In the route of 2.8(b), first bullet (README line 423), the inequality log N(𝔟) ≥ Σ_(v∈s) β(v)
rests on the sentence "At most e_𝔭·f_𝔭 embeddings K → ℂ_p lie over 𝔭". The status of (b) is T1
(complete from Mathlib, the cited sections and earlier sections), and no declaration on the
`*Needs:*` line states this count: I found none in the pinned Mathlib, and the Tau Ceti file the
step cites (`TauCeti/NumberTheory/NumberField/FinitePlace/Padic/Embedding.lean`) has
`RingHom.padicPrime`, `RingHom.mem_padicPrime_iff` and `RingHom.norm_pow_localDegree` but no
cardinality statement. An implementer has to find the argument.

The count does follow from what the section already cites, so one sentence closes it. Choose
x ∈ O_K with v_𝔭(x) = 1 and v_𝔮(x) = 0 at the other primes 𝔮 over p. By
`Algebra.norm_eq_prod_embeddings` into ℂ_p (step 1 of the route of (a)),
Π_ι |ι(x)| = |N(x)|_p = p^(−f_𝔭); by the formula |ι(x)| = p^(−v_𝔭(x)/e_𝔭) of the same bullet the
left side is p^(−m/e_𝔭), m the number of embeddings over 𝔭. So m = e_𝔭·f_𝔭. Tested on ℚ(i),
p = 2, x = 1 + i: both embeddings lie over (1 + i), e = 2, f = 1, |ι(1 + i)|² = 1/2 for each, the
product is 1/2 = |N(1 + i)|_2, and m = 2 = e·f. Adding "(by the norm identity of step 1 at an
element of valuation 1 at 𝔭 and 0 at the other primes over p)" after the sentence is enough.

## N01 — The module docstring of Suggested.lean writes the threshold as `log 16 ^ (2 n_K)`

Read with Lean's precedence this is (log 16)^(2n_K); the theorem below it has
`Real.log ((16 : ℝ) ^ (2 * Module.finrank ℚ K))`. Writing `log (16 ^ (2 n_K))` in the docstring
removes the ambiguity.

## N02 — Three Checks point forward to sections their `*Needs:*` lines do not list

The Check *Steps need not determine distances* of 1.1 uses 1.13; the Check *No representatives
without determined steps* of 2.6 uses 1.4 and 2.7; the Status line of 1.3 names 3.11. None creates
a cycle. Marking each as "(used by the Check only)" would keep the needs lines exact.

## Declarations and targets, with the values computed

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `IsMean` (1.4) | I = ∅; I = {1, 2} | ∅: the functions 0 and 1 coincide, so E 1 = 1 fails with E 0 = 0; no mean. {1, 2}: E f = λ f(1) + (1 − λ) f(2), monotone iff 0 ≤ λ ≤ 1 | determines the object; the unnormalised and the signed functionals are excluded | none |
| `exists_isMean_of_tests`, 1.4(a) | T = {0}; T = {0, −1, −2, …}; I = ∅ | {0}: any mean works. Constants: −1 has upper bound −1 < 0, hypothesis fails, and E(−1) = −1 < 0 for every mean. ∅: f = 0, b = −1 is an upper bound vacuously, 0 ≤ −1 false, hypothesis fails | true; hypothesis needed | none |
| `exists_isMean_add_invariant`, 1.4(c) | M = ℕ; M = positive integers; M = ∅; the right-zero semigroup {u, w} | ℕ: E(δ_0) = E(δ_0(· + 1)) = E(0) = 0, point mass at 0 gives 1 ≠ 0. Telescoping: average of g(· + a) − g over x, x + a, …, x + (N − 1)a is (g(x + Na) − g(x))/N ≥ −2C/N. ∅: excluded by `Nonempty`. {u, w} with x + y = y: f(· + a) is the constant f(a), invariance would force f(u) = f(w); not commutative, so not an instance | true; commutativity and nonemptiness needed | none |
| `PadicEmbedding` | two embeddings ℚ(i) → ℂ_5 | distinct ι give distinct terms although both primes (2 ± i) are different here; over p = 2 the two embeddings share the prime (1 + i) and are distinct terms | as the README says (finer than `NumberField.FinitePlace`) | none |
| `AdmittedAt` | ψ(z) = Re(z)/2 on ℂ at β = 0 and β = −1 | ‖ψ(z)‖ ≤ \|z\|/2 ≤ \|z\|; at z = 1, 1/2 > e^(−1) ≈ 0.3679 | admitted at 0, not at −1 | none |
| `exists_decomposition_of_budget`, 2.8(b) | ℚ, s = ∅, χ = x/2; ℚ, s = {3}, β_3 = 8, β_∞ = −8; ℚ(i), s = ∅; the 3-adic place listed twice | s = ∅: β ≥ 0 = 2·1·log 1, ψ = Re(z)/2. s = {3}: ψ_3 vanishes on \|z\|_3 < e^(−8), so on 3⁸ℤ (3⁸ = 6561 > e⁸ ≈ 2981); ψ_∞ = Re(cz) with c ∈ 1/2 + 6561⁻¹ℤ, \|c\| ≤ 1/13122 ≤ e^(−8) ≈ 1/2981. ℚ(i): 2β ≥ 4 log 2, R_w = e^β/2 ≥ 2 ≥ √2/4. Twice: 2e⁴·3^(−6) ≈ 0.1498 < 1/4 and e^(−8)·729 ≈ 0.2446 < 1/2, no decomposition; the Lean takes a `Finset`, so the instance is excluded | true on all; the `Finset` is needed | none |
| the bound of the route of (b) | r₁ real and r₂ complex places | Σ_σ \|ℓ_σ\| ≤ r₁/n + 2r₂/n = 1; u(F(x)) = Σ_real c_σσ(x) + Σ_pairs 2 Re(c_σσ(x)) = Tr(cx); N(𝔟)·e^(Σ m_wβ*(w)) ≥ n^(2n) is the normalised hypothesis of ArithmeticTensorPrices §2.5 with finite radii N(𝔟)·\|d_K\| | holds | none |
| `exists_decomposition_of_gap_budget`, 2.8(a) | n = 1, 2; s = ∅ | #spots ≥ n and n log 16 ≥ log n give #spots·2n log 16 ≥ 2n² log 16 ≥ 2n log n; n = 1: 5.545 ≥ 0; n = 2: 22.18 ≥ 2.77. Route (a): 2r√n/gap ≤ 4n^(3/2)/16^(2n) ≤ 1 (n = 1: 4/256) | follows from (b), and by its own route | none |
| 1.1 laws and Checks | Euclidean scene; scene of linear functionals on ℝ | Euclidean: Step(core 0, (0, (3, 4)), 5). Functionals: a(v) = v/d, p = (0, 0), q = (0, d) give Step((0, 0), (0, 1), d) for every d > 0 | as stated | none |
| 1.2 | rate(1, 2); validity of 0; record(q, id) at p ≠ q | log(9/8) ≈ 0.117783, half of it 0.058892; Sep(0) forces #α ≤ 1; no record at p, so only constants are held | as stated | none |
| 1.3 laws against the library's `Costs` | all 21 fields, hypotheses included | field by field equal (nonneg, prod, pull, mono with y good, free, shift, convex, move, diag, pair, copy, held_sensor, mask_zero under NA, scale, arch_held, fees, fin_le, arch_le, pf, cert) | agrees | none |
| 1.3 API and Checks | sensor-free valid x; two points; the functional scene | pf at ∅: 0 ≤ Σ_σ(C_σ − C_cold) with each term ≤ 0; pf at {v} with fin_le gives equality. w({p, q}) = √(2π)·‖p − q‖/√(2π) = ‖p − q‖; 5 log 2 ≈ 3.465736, without √(2π) 1.382629. log 2 = 2 log 2 is false | as stated | none |
| 1.5 engines against the library's `Engine`, `Free`, `TapGood`, `SplitGood`, `AtMost`, `Agree` | every law; constants 0 and +∞ | laws equal to the library's. +∞: laws with a real hypothesis vacuous, ∞ + x = ∞. 0: d ≥ 0, rangeLog ≥ 0, w(r) ≥ w(s), log((2a + b)/(a + b)) > 0, AtMost of nonnegative bills forces b ≥ 0 | as stated; chip agreement excludes both | none |
| 1.5 Check, a tap bill | M_F = ℝ, A = row (0, 1) with (1, 0), p = (1, 1/2) | ∫_(1/2)^1 (k − 1/2)/k² dk = log 2 − 1/2; ∫_1^∞ (1/2)/k² dk = 1/2; total log 2 ≈ 0.693147 | as stated | none |
| 1.5 API, tail mass | dimension m, radius ρ | \|x\| > ρ forces some \|x_j\| > ρ/√m; 2m half-spaces of mass √m/ρ | 2m√m/ρ | none |
| 1.13 against the library's `Small`, `Pure`, `Mixture`, `Error`, `Approx`, `Comparison`, `Respects`, `Distances`, `ModularPrices` | each definition; reflexivity; t with an entry 1 against u = 0 | equal, with (cn, kn, ⌊n/c⌋). Reflexivity: layouts separate (ArithmeticTensorProductFormulaPartII §3.1), so Π_s[x ~_s y] is the identity kernel, height 0, one term, and off the support the factors are 1, so the `finprod` is a finite product. Non-example: \|1 − 2^n z\| ≥ 1 > 2^(−n) for n ≥ 1 | as stated | none |
| 1.13(b) against ⪯₂ | c = 3, n = 3, 5, 6; ε = 0.3, c = 2, c′ = 4 | ⌊y⌋ ≥ y/2 for y ≥ 1; ⌊n/c′⌋ ≤ εn | the two substitutions hold | none |
| 2.6 | zoom by r > 0; a scene with Step(x, y, r), Step(x, y, r′), r ≠ r′ | d′(x, y) = d(rx, ry)/r → rρ/r = ρ; core distances exact on [−R, R] from [−rR, rR]; no proper filter is good | as stated | none |
| 2.7 against the library's `Round`, `Card`, `Menu`, `eval`, `Means`, `Formula` | empty menu; the round with entry 1; scale_r | c = f = a = floor, four laws with equality; P(1) = 2P(1) and P(1) ≠ −∞ give 0; bill/rate unchanged, r·y = 0 only for y = 0 | as stated | none |
| 2.9, 3.11(a), 3.11(c) against the library's `exists_formula`, `Config.exists_costs` | hypotheses and conclusion | `S.ModularPrices` and a number field give `Nonempty (Formula S K)`; a formula gives costs agreeing at every `FinEmb K p` | agrees | none |
| 3.10 against the library's `Inner`, `cold`, `fin`, `engine`, `engine_empty`, `agree` | charge 1; p = 3, t = 2; sensor of size 0; hc(2, 1) | charge 1 forces the finite mode, so the datum is fin(v); 3^(−1/2) ≈ 0.577350; hc(0, 0) = 0; 2·(−ln(1 − e^(−1/2))) ≈ 1.865504, and model(r, {p}) of ArithmeticTensorProductFormulaPartII §6.4(f) has the arguments d(site p, site r) and score r − score p = s(a + b)/t | as stated | none |
| 3.11 Check | band (1, 2), one value | 4(log 2 + log 1 + 1)/1 ≈ 6.772589 | as stated | none |
| AmenableGroups §9.7 (the addition) | ℕ; ∅; the right-zero semigroup; a commutative group | δ_k(· + k + 1) = 0; on ∅ the space is 0 and 1 = 0; f(· + a) ≡ f(a) forces f(u) = f(w); f(g⁻¹x) = f(xg⁻¹) | true; follows from §9.2 on the weak-* compact convex set of normalised positive functionals | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | open head | yes: scenes, apartments, frames, M_F, site_F | |
| 1.3 | PressureLawsAndTaggedPackets §2.5 | open head | yes: certificates and their bound; the reading r is unrestricted | |
| 1.3 | ArithmeticTensorProductFormula §1.1 | open head | yes: w(S) = √(2π)·∫ max ⟨g, x⟩ dγ, w(∅) = 0 | |
| 1.4 | ArithmeticTensorPricesPartII §4.1 | open head | yes: the minimax lemma, with the hypotheses quoted in the route | |
| 1.4 | AmenableGroups §9.2 | main | yes: Markov–Kakutani for a commuting family, any index set | |
| 1.4 | AmenableGroups Layer 9 (the section this package adds, §9.7) | the package's addition | yes | main ends Layer 9 at §9.6 and names no 9.7; the line takes the section number once the unit is applied |
| 1.5 | PressureLawsAndTaggedPackets §§1.1 and 1.2 | open head | yes: frames; Λ with half-space mass 1/c | |
| 1.5 | ArithmeticTensorProductFormula §1.1 | open head | yes | |
| 1.5 | ArithmeticTensorProductFormulaPartII §6.1 | open head | yes: pairs, fitting, profiles, books | |
| 1.13 | ArithmeticTensorPrices §§3.1 and 4.1 | main | yes: P-closeness, dyadic height, ⪯₂ | |
| 1.13 | ArithmeticTensorProductFormulaPartII §§3.1, 3.2 and 4.1 | open head | yes: layouts that separate and glue, prices at a width, the pseudometric of 4.1(a) | |
| 2.6 | ArithmeticTensorProductFormulaPartII §3.3 | open head | yes: crude prices of charge k with a flag, width and distance | |
| 2.7 | ArithmeticTensorProductFormulaPartII §§3.1 and 3.3 | open head | yes | |
| 2.8 | GeometryOfNumbersAndQuadraticArithmetic §4.4.12 | main | yes: λ₁(L) > √n forces every translate of L* to meet the closed √n-ball | |
| 2.8 | ArithmeticTensorPrices §2.5 | main | yes: covering by adelic balls, with the normalised form used | |
| 2.8 | LocallyCompactAbelianGroups §§0.5 and 1.4 | main | yes: closed subgroups of ℝⁿ, discrete iff a = 0; extension of characters | |
| 2.9 | ArithmeticTensorProductFormulaPartII §§3.1–3.5, 4.1–4.6 and 5.1–5.4 | open head | yes: 4.2(b), 4.4(d), 4.6(c) opened; the other headings exist | route is an outline (T2) |
| 3.10 | ArithmeticTensorProductFormulaPartII §§3.3, 3.5, 4.1, 5.1–5.4 and 6.1–6.5 | open head | yes: 3.5(v), 4.1(a), 5.2(a), 6.1, 6.2, 6.3(a), 6.4(f), 6.5(h) opened | |
| 3.11 | ArithmeticTensorProductFormulaPartII §§4.2, 4.4, 4.6, 6.1–6.5 and 9.1 | open head | yes: 9.1(a) opened | route is an outline (T2) |
| AmenableGroups §9.7 | AmenableGroups §9.2 | main | yes | the unit's own needs line |

Dependency check: `depcheck: 98 roadmaps, 421 edges, 0 problem(s)`; no UPWARD, CYCLE or moved
line.

Section check: `sections: citations of roadmaps not on main read against the head of the open pull
request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd);
ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorPricesPartII (#6991 at 571f6d5);
ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)` and `sections: 0 finding(s) against
d11957507b00`.

## Verified sound

- Declarations read: 7 of 7 in `packages/PressureLawsAndTaggedPacketsPartII/Suggested.lean` (2
  definitions, 1 structure, 4 theorems), each against its README statement and its elaborated
  type; no binder is lost, no `set_option`, no `lemma`, no sorry'd data, imports by module. The one
  declaration of the addition was read against the unit.
- Targets read: 13 sections (1.1–1.5, 1.13, 2.6–2.9, 3.10–3.12) and the unit AmenableGroups §9.7,
  every line.
- Headline theorems: characters over places (stated, 2.8(a) and (b)); means (stated, 1.4(a) and
  (c)); the product formula from modular prices and costs with chip agreement (not statable: scenes,
  crude prices, the Gaussian width, Λ and devices are in roadmaps, not at the pins; the module
  docstring names each and what it lacks). No padding: 2.8(a) is the filed form of the headline and
  stays beside the stronger (b).
- Locators verified: all 18 printed-number locators of OAI26RHE (Theorem 3.5 and (3.1) p. 114;
  3.1.2 p. 115; (3.2) p. 116; 3.1.3 p. 117; 3.1.4 p. 119; Definition 3.19 p. 120; 3.4.1 p. 173;
  3.4.1.2 p. 174; 3.4.2 p. 175; 3.4.3 p. 176; Definition 3.56 p. 177; 3.4.4 and Definition 3.57
  p. 178; the basis formula p. 179; 3.4.5 p. 181; 3.4.6 p. 183; 3.4.7 and 3.4.8 p. 184; the printed
  page numbers equal the running heads). Of OAI26lib, 18 files opened at commit 25d68c0 and the
  named declarations found in each: Scene.lean, Scene/Prices.lean, Modular/Comparison.lean,
  MNP.lean, Config/Syntax.lean, Config/Cost.lean, Mean.lean, Chip/Syntax.lean, Chip/Engine.lean,
  Chip/Interface.lean, PF/Rep.lean, PF/Menu.lean, PF/Characters.lean, PF/Query.lean, PF.lean,
  Aero/Inner.lean, Aero/Chipped.lean, Aero/Result.lean.
- Checks tested: 38 of 38 in the README and the 3 of the unit, recomputed (table above for the
  numerical ones); none false, none vacuous.
- Sibling and supplier citations checked: 20 rows above, and the prose citations
  (PressureLawsAndTaggedPackets §§1.9 and 2.10, ArithmeticTensorProductFormula §3.3,
  ArithmeticTensorPrices §4.2, ArithmeticTensorPricesPartII §2.2, AmenableGroups §§2.1 and 6.3,
  GeometryOfNumbersAndQuadraticArithmetic §4.4.14, ConvexAnalysisAndDuality §3.2,
  ArithmeticTensorProductFormulaPartII §§7.4 and 9.1): each section exists and is what the README
  says it is.
- Pinned declarations found: `LinearMap.exists_extend`, `riesz_extension`,
  `Module.Baer.of_divisible`, `Module.Baer.extension_property_addMonoidHom`,
  `Algebra.norm_eq_prod_embeddings`, `NumberField.prod_abs_eq_one`, `FractionalIdeal.dual`,
  `NumberField.FinitePlace.mk`, `MvPolynomial.vars_map`, `MvPolynomial.vars_map_of_injective`,
  `WeakDual.isCompact_closedBall`, `BoundedContinuousFunction.compContinuous`, the `DivisibleBy`
  instance of `AddCircle`, `PadicComplex.isAlgClosed`; Tau Ceti `RingHom.padicPrime`,
  `RingHom.mem_padicPrime_iff`, `RingHom.norm_pow_localDegree`, `TauCeti.Amenable`,
  `TauCeti.Mean`.
- Ownership: no roadmap on main or open states invariant means on commutative semigroups, means
  from tests, the decomposition of characters over places, configurations, engines or chip
  agreement; no `Suggested.lean` I can read declares one of the seven names. The two-error
  comparison has one owner on main (ArithmeticTensorPrices §4.1), cited by 1.13. The names
  ArithmeticTensorProductFormulaPartX, PressureLawsAndTaggedPacketsPartIII to PartV and
  ActivationOfProjectedProducts are packages on the board, so "planned" is accurate; none is on a
  `*Needs:*` line.
- The addition: AmenableGroups on main ends Layer 9 at §9.6 and mentions no 9.7; the unit has the
  form of §9.6 (a `###` heading, an inline needs line, a Route, Checks), carries no record line and
  no source, and its statement follows from §9.2 by the route written. The supplier's
  `Suggested.lean` states its Layer 9 theorems in the namespace the declaration uses.
- The settled remark of the last repair (the needs line of 1.4 names Layer 9, not §9.7) is not
  raised again: main has no §9.7 for the section check to resolve.
- Policy: the pull request changes only the package folder, its two reports and the addition; no
  pull-request number, process narrative or machine path in the README or the docstrings; every
  target has a locator.
- Filed text: 12 sections compared (and the scope, statuses, notation and "owned elsewhere"
  paragraphs); departures: none. §1 and the modular prices that the filed text cites from
  ArithmeticTensorProductFormulaPartX are stated here (1.1, 1.13), because that roadmap is a target
  on the board and cannot be cited; §4's addition "to §9.2" is the unit §9.7; §8 is carried as
  2.8(a) with (b) added beside it; §10(a) is stated for every field, as the filed text says the
  library has it; §11 is carried as 3.11(a) and (b). Every status is as filed.

Source independence: 24 passages compared with 2 sources (6 places of the manuscript and 18 files of the formal library), none shared beyond formulas and the library's identifiers given as locators; largest share OAI26lib, 12 of the 13 locator lines; contents compared with OAI26RHE (its 3.1.2–3.1.4 and 3.4.1–3.4.8): independent, and the library is a set of Lean files with no table of contents, whose import order the needs lines force.

Research link: the cost class, chip agreement and the product formula for menus are prerequisites of the packet estimates of the pressure chapter (§3.4) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed); 2.8 uses the lattice transference bound of GeometryOfNumbersAndQuadraticArithmetic §4.4.12. Rests on the README and OAI26RHE.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics, and importance and fit are met for the OpenAI collection, whose library (openai/math, lean/OAI/NumberTheory/RankCircuits, read at commit 25d68c0) carries every headline target and central notion here. The field is number theory. No source author matches the pull request's author.

## Not verifiable

- Elaboration of `Suggested.lean` and of the addition's declaration: this pass runs no Lean. The
  elaborated types recorded by the worker's last elaboration were compared with the README; the addition's
  declaration was read by hand only (`compContinuous` applied to a `ContinuousMap` built from
  `continuous_of_discreteTopology`).
- The T2 routes of 2.9, 3.10(a) and 3.11(a), (b): the end declarations (`exists_formula`, `engine`,
  `engine_empty`, `agree`, `Config.exists_costs`) were opened and agree; the intermediate files of
  PF and Aero named in the outlines were not opened one by one.
- Definition 3.57 of OAI26RHE: the extraction prints the factor of ν_t as "2t" with the fraction
  bar lost; the sentence after it (a Riemann sum of mesh 1/t for Λ) agrees with the README's 2/t.

## Source issues

- none

## For the human reviewers

- Ownership: the board target of ArithmeticTensorProductFormulaPartX was filed as owner of sites, steps, mixes and modular prices of a scene; this package states them (1.1, 1.13) and says that roadmap is to cite them. One of the two has to change.
- Licence: `Suggested.lean` restates, under other names and binders, declarations of openai/math (RankCircuits/Mean.lean `exists_by_tests`, `invariant`; RankCircuits/PF/Characters.lean `decompose`), Apache-2.0 with the copyright placeholder unfilled; 2.8(b) and 1.4(c) are the roadmap's own strengthenings.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3dab7fe22d617b72ced764cae02ef5c8925f67dd", "job": "RT-PressureLawsAndTaggedPacketsPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->

<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37719#issuecomment-7825004417 -->
Review (claude) of 926d730

Verdict: accepted

**Source independence:** 17 passages compared with 1 source (AAC26, 31 of its 56 cited files opened), no prose shared (the source is Lean code with one docstring per statement file); three definitions and the 9.1 statements of `Suggested.lean` have the form of the source's (C02 and the human reviewers' section); largest share AAC26, 30 of 30 locators; contents compared with AAC26's folder structure: independent (its folder ConsecutiveSquareValues is spread over Layers 1, 3, 5, 6, 7 and 8, and its folder DiophantineCorollaries over Layers 4, 8 and 10).

**Research link:** The headline targets are explicit forms of classical consequences of abc (bounds for sums of k-full numbers, Büchi's problem, asymptotic Fermat over number fields) as the Alpöge–Anonymous–Claude development (AAC26, 2026) states them; Büchi's problem is also a statement of the Formal Conjectures collection (AAC26, further/formal-conjectures/BuchiBridge.lean). This rests on the AAC26 statement files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the tests of published and of personal mathematics for AAC26 (unrefereed GitHub formalisation; its statement files carry all four headline targets, read there). Field: number theory. Fit: the lowest rung is the pinned Mathlib and Tau Ceti (heights, Mahler measure, discriminants, the index formula); no author of AAC26 is the package's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted: no finding. Every stated result, route and Check of the README was recomputed and held, the thirteen theorems of `Suggested.lean` say what the README says and none is padding, every supplier section cited exists and states what is used, and the fifteen sampled sections agree with the source at their locators. Four small corrections and two format notes, none blocking.

Source independence: 17 passages compared with 1 source (AAC26, 31 of its 56 cited files opened), no prose shared (the source is Lean code with one docstring per statement file); three definitions and the 9.1 statements of `Suggested.lean` have the form of the source's (C02 and the human reviewers' section); largest share AAC26, 30 of 30 locators; contents compared with AAC26's folder structure: independent (its folder ConsecutiveSquareValues is spread over Layers 1, 3, 5, 6, 7 and 8, and its folder DiophantineCorollaries over Layers 4, 8 and 10).

Research link: The headline targets are explicit forms of classical consequences of abc (bounds for sums of k-full numbers, Büchi's problem, asymptotic Fermat over number fields) as the Alpöge–Anonymous–Claude development (AAC26, 2026) states them; Büchi's problem is also a statement of the Formal Conjectures collection (AAC26, further/formal-conjectures/BuchiBridge.lean). This rests on the AAC26 statement files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the tests of published and of personal mathematics for AAC26 (unrefereed GitHub formalisation; its statement files carry all four headline targets, read there). Field: number theory. Fit: the lowest rung is the pinned Mathlib and Tau Ceti (heights, Mahler measure, discriminants, the index formula); no author of AAC26 is the package's author.

## C01 — The citation "EllipticCurves §8.6" names a section that the roadmap on main does not have

In the comparison list of "Scope and ownership" (line 747) the README cites EllipticCurves §8.6 for asymptotic Fermat from Szpiro's conjecture. EllipticCurves on main has no numbered sections in its Layer 8: the statement is the bullet "Asymptotic Fermat from Szpiro" of "Layer 8: selected ℚ-specific database adapters". The number 8.6 exists only at the head of an open revision of that roadmap, which this package does not name. Nothing depends on the citation (it is a comparison, not a supplier), so the smallest change is to cite it as it is on main: "EllipticCurves, Layer 8 (asymptotic Fermat from Szpiro)".

## C02 — The manifest says that no identifier or line of the source is reused, and two identifiers and several bodies of `Suggested.lean` are the source's

The version note of `sources.toml` says "no identifier or line of it is reused", and the Conventions of the README (line 32) say that none of the source's machine-made identifiers is used. Two names of `Suggested.lean` are the source's: `IsBuchiSequence` (AAC26, further/statements/BuchiSquaringDefinable.lean, its line 100, with the same body) and `fermatExponentBound` (further/statements/AsymptoticFermatCoefficients.lean, line 58, there with natural-number arguments). The bodies of `IsKFull`, `IsPowerfulOutside` and `runStep` are those of the source's definitions at further/statements/ExplicitAbcConsequences.lean line 38, P5/CSV/CorollariesCondition2.lean lines 46–47 and further/statements/BuchiProblem.lean lines 90–92, up to the names. The mathematics forces these forms, and both names are the natural ones, so nothing needs to change in the Lean file; the two sentences should say what is true, for example "none of the source's numbered identifiers is used; `IsBuchiSequence` and `fermatExponentBound` are also the source's names, and the definitions of k-full numbers, of integers powerful outside an integer and of the step function have the form of the source's".

## C03 — 10.3 calls a conditional theorem "the source's published statement", while the source states the conclusion with no hypothesis

In 10.3 (line 692) and in the docstring of `mul_eq_zero_or_isOfFinOrder_of_discrOutsideAbcBound`, the sentence "With A(e) = A₅(e, 0) … this is the source's published statement" stands after a theorem whose hypothesis is N(e, 1, A(e)). The source's statement (AAC26, further/statements/AsymptoticFermatCoefficients.lean, lines 63–65) is the conclusion alone, with the constant `C_F` at A₅(e, 0); the source asserts it as proved. A reader who opens the source finds no hypothesis there and cannot tell which of the two the README means. Say "its conclusion is then the source's published statement, which the source asserts without the hypothesis"; the same wording fits "the published bounds" of 2.2(c) and "its published run bound" of 9.2.

## C04 — The hypothesis ε > 0 of 2.1 is not used by its route

The route of 2.1 applies Q± (ExplicitConsequencesOfAbc §2.2(c), which holds for all real ε), bounds a radical by `abs(ABC)·X^(1/p + 1/q + 1/r)` and raises it to the power 1 + ε; this needs only 1 + ε ≥ 0. I recomputed the route with ε = 0 and with ε = −1/2 and no step changes. The hypothesis is harmless (Q(ε, K) with ε ≤ 0 is false for every K, as the supplier's own non-example shows, so the theorem loses nothing), and the source has it; a clause "ε > 0 is kept for agreement with the source; the route uses 1 + ε ≥ 0 only" would tell an implementer not to look for its use.

## N01 — Three library names in *Needs:* lines are not in the list of supplier contracts, and one is not what the Lean statement uses

`Int.gcd`, `Int.natAbs` (1.2, 2.1) and `Monotone` (5.1) are not listed under "From Mathlib". The Lean statement of 2.1 writes gcd(u, v, w) = 1 with the `gcd` of a normalised gcd monoid, not `Int.gcd`; name the one that is meant.

## N02 — The first locator of 5.1 does not contain the two definitions

Run-admissible functions and lifts are defined in the second file cited at 5.1 (P5/EffectiveFaltingsCosets/EffectiveSpecialisation/Bounded.lean); further/statements/BuchiProblem.lean has only the iterate `G^[99^k]`. A parenthesis after each file saying what it holds, as the other sections have, would do.

## Verified sound

Counts: 30 README sections read (all); 24 declarations of `Suggested.lean` read (11 definitions, 13 theorems); 31 of the 56 cited source files opened, all 56 fetched and found at the cited commit; every numerical value in the 79 Check items recomputed; 26 cross-roadmap citations resolved (table below); the 66 library names of the supplier contracts (44 Mathlib, 22 Tau Ceti) found at the pins in the files the README names.

**Elaboration.** `lake env lean` on `packages/ExplicitConsequencesOfAbcPartII/Suggested.lean` from the content repository: 13 warnings "declaration uses `sorry`", nothing else. No `set_option`, no `lemma`, no sorry'd data, no `#eval`, no machine path in any file; `additions.json` is empty and nothing outside the folder changes.

**Elaborated signatures.** `#check @name` for all 24 declarations in one file, each type compared with its README statement: no binder lost, the exponents 1/p, 1/q, 1/r of 2.1 are real divisions of casts, `∑ …, B(e) + 1` in `fermatExponentBound` parses as (Σ B(e)) + 1 as the README's g_B requires, and the universe of `DiscrOutsideAbcBound` in 10.3 is that of F. Nothing changed.

**One-tactic probe.** A copy of the file with every `sorry` replaced by `first | rfl | simp | infer_instance | trivial | simp [the eleven definitions] | omega | positivity`: all 13 theorems fail. None restates a definition, mirrors a Check or computes a value. 2.2(a), (b) are the source's published corollaries of 2.1 with their own constants, not instances closed by unfolding.

**Headline theorems.** The Summary lists four groups; each is stated: sums of k-full numbers (2.1, 2.2(a), 2.2(b)); discriminants and heights (3.4); runs of values (9.1(a)–(e), seven theorems); asymptotic Fermat (10.3, 10.2(b)). The docstring says 10.1 and 9.2 are README-only and why; both reasons hold (10.3 is 10.1 with 3.4 and 4.2 substituted; 9.2 is 9.1 at the constant of the supplier's §3.3).

**Dependency check (output).** `depcheck: 40 roadmaps, 131 edges, 0 problem(s)`. No UPWARD or CYCLE line. ExplicitConsequencesOfAbc is an accepted package on the board, earlier in the merge order; I read its README and Lean file at its latest board revision. The other suppliers are on main.

**Adversarial table.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 k-full, (b) rad(n)^k ≤ n | n = 72, 8, 12, 0, 1 | 72: 2-full, not 3-full, 36 ≤ 72; 8: 8 = 8; 12: 3 ∥ 12; 0 excluded by n ≥ 1; 1 is k-full for all k | holds | none |
| 1.2 powerful outside D | (D, m) = (3, 12), (2, 6), (2, 18), (0, m), (D, 0), (D, −m) | 4 ∣ 12 ✓; 3 ∥ 6 ✗; 9 ∣ 18 ✓; no prime is prime to 0; ℓ² ∣ 0 | holds; Lean body is the README's | none |
| 2.1 | 1 + 8 = 9 at (3, 100, 2); u = v = w = 2^(4N); p = 0; p = q = r = 1; route at ε = 0 | exponent 217/3000, 9^(217/3000) = 1.172 ≤ K against K ≥ 9/6^1.1 = 1.254; without gcd X = 2^(4N+1) unbounded; p = 0 gives 2^(N−2−2ε) ≤ K, false; exponent −2−3ε, left ≤ 2^(−2−3ε) < 2^(−ε) ≤ K; g ≤ abs(ABC) checked prime by prime | holds | C04 |
| 2.2(a) | (3, 100, 3), A·B·C = 2 | 1 − 1.1·203/300 = 767/3000 > 1/4; 2^2.1 = 4.287 < 5; 5K ≥ 5·2^(−0.1) = 4.66 ≥ 1; 3000/767 = 3.91 ≤ 4 | holds | none |
| 2.2(b), (c) | (2, 100, 3) and (3, 100, 2); n = 9, m = 8 | 217/3000 > 1/14 = 214.3/3000; 3000/217 = 13.82 ≤ 14; K₉ = T₃(198), K′₉ = T₃(504) = source's tower at 36·9 + 180 | holds; source's bounds (5K)⁴, (K + 1)^14 at the same hypotheses | none |
| 3.1 (a), (b) | X² + 1, X² − 2, e = 1, X^e − 1, e = 6, 7 | 4 ≤ 16; 8 ≤ 64 (𝓜 = 2); 1 = 1; e^e ≤ e^(2e), equality 4 = 4 in (b) at e = 2; 2^30 = 1.07·10⁹ < 6^12 = 2.18·10⁹; 2^42 = 4.4·10^12 > 7^14 = 6.8·10^11 | holds; (b) is the source's theorem for complex f of positive degree | none |
| 3.2 | X² + 1, 2X² + 1, 2X³ − 1, e = 1 | disc of a^(e−1)q(X/a) is a^((e−1)(e−2))·disc q: −432 = 2²·(−108); −8 = disc ℚ(√−2); coefficient (e−1)(e−2) + 2e − 2 = e(e−1) | holds | none |
| 3.3 | ℚ(√2, √3) (n = 4), ℚ(i) with α = i, β = −i, n = 1 | c = 0 fails, c = 1 works; one bad c of at most n(n−1)/2 = 1, so two elements needed; S = {0} | holds; at most one c per pair i < j, in both orders of σᵢ(β) = σⱼ(β) | none |
| 3.4 | d = 1, 2, 3; ℚ(i) with J = 1 and J = 0; Σ = ∅ with F = ℚ | c_gen = 0, 32, 300; c_disc = 7, 180, 1683; four terms sum to d(d−1)(2d³ − d² + d + 2); c_disc − c_gen = 2d⁶ − 2d⁵ + 5d⁴ + 2d; log 4 = 1.386 ≤ 32; J = 0 would give log 4 ≤ 0 | holds; J ≥ 1 needed; source states c_disc with the same hypotheses | none |
| 4.1 | (ℚ, J = 1), (ℚ(i), J = 0), d = 0 | 7 elements against B_TC = (2·5 + 1)² = 121 and B = 3·37² = 4107; 5 elements against 2·9³ = 1458 = B(2, 0); exp(J) ≤ 9^(dJ) | holds; Tau Ceti's count is `d·(2⌊B⌋₊ + 1)^(d+1)` with finiteness, as cited | none |
| 4.2(a), (b) | d = 1 with the source's B; x = 2^(1/n); non-integral x | g_B(1) = 2·(0 + 4107 + 1) = 8216; e·(B(e,1) + 1) < g_B(d) since e < d + 1; λ(1) = log 2/10 = 0.0693; h = (log 2)/n → 0; h ≥ (log 2)/d ≥ λ(d)/d | holds; matches the source's g and Tau Ceti's constant | none |
| 4.2 comparison with Dobrowolski | d = 1, 2 | log(1 + 1/(4e)) = 0.088 > 0.0693; log(1 + 1/(16e))/2 = 0.0114 against λ(2)/2 = log 2/(2·2188) = 0.00016 | "sharper in every degree" holds | none |
| 4.3 | (x, s) = (4, {2, 3}), (2, {2}), (1/9, {2, 3}) | log 6 ≤ 2 log 6; log 2 ≤ 2 log 2; log 6 ≤ 2 log 6 | holds; the source's statement, same hypotheses | none |
| 5.1, 5.2 | G = (b+2)^(b+2), identity, C = 0 | step(0) = 4, step(1) = 27; M_C(2) ≥ 256; G^[99] > G^[2] pointwise; (f^[a])^[b] = f^[ab] with 99^(j−i) ≥ 99 | holds; source: monotone and ≥ (b+2)^(b+2), lift = ≥ G^[99], run bound G^[99⁵] | none |
| 6.1 | X² + 1 at i = 7 and i = 2, v = (2 − i); 2X − 1 at 2 | (i − 7)/(2 − i)² = −1 − i, so ord_v = 2; i − 2 = −(2 − i), ord_v = 1 and p(2) = 5 not powerful outside 4; x = 1/2 not 2-integral | holds | none |
| 6.2–6.4 | J = 0, J ≤ 2, J ≤ 4; P₃; p = 2X − 1, x = 1/2 | left sides ≤ 0; 1 + 3 + 2 = 3!; J! ≤ (g+2)^(g+2); N_(P₂)(1/2) = log 2 = log abs(D); (g/2)·log(2g) ≤ g² ≤ G(g); 2G(g) ≤ G(G(g)) | holds; (R2) is the source's property, clause for clause | none |
| 7.1 | r = 1, 2; deg p = 0 | J = 12 ≤ 27, 30 ≤ 256; coefficient r + (2r−2)r + r(r−1) = 3r² − 2r against J/2 − 2 = 3r² + 1, difference 2r + 1; 13 ≤ 27, 32 ≤ 256; log(a+2) ≥ G(r) ≥ (r+2)^(r+2) for a = G(G(r)) | holds; source takes J = 6r³(r+1) + 6 | none |
| 7.2 | r = 1, B = 27 | 29³ = 24389 ≥ 2·82; j + i < 3B + 1 for j = 2B + 1, i < B; 2B + 1 ≤ 2B is the contradiction | holds; the source's property with "zero or" | none |
| 8.1–8.3 | X², X² + 2; 6², 23², 32², 39²; X²(X + 1) | 2 not powerful; differences 493, 495, 497; a = 492, b = 36, a² ≠ 4b; (1 ± 6)² ≠ 529, so G(2) ≥ 5; every e_k < r when deg g ≥ 2 | holds | none |
| 8.4–8.6 | f = X; λ = 12; r = 0; x = 3; (x, y, z) = (2, 3, 6) | 2 is not a square; c = 3; a non-square constant fails at 0; u(0) = 9; 25 = 4 + 9 + 12; a prime ℓ > r dividing c gives r + 1 roots mod ℓ | holds | none |
| 9.1 | chain L₀ … L₅ | (R0) at L₀, (R1) at L₁, (R2) at L₂, (R3) at L₃, (R4) at L_j for j ≥ 4; squares at L₅ from (R4) at L₄; M_C(2) ≥ 256 | holds; the source's chain uses the same indices 0–5 | none |
| 9.2 | constant | C₅(d, D_pol(e, H, n)) + C_pol(e, H, n) is the source's constant; C₅(d, n) = T_(100(d+1))(d + n) | holds given the supplier's §3.3 | none |
| 10.1 | route recomputed; n = 0; ℚ(√−3) with sixth roots of unity | n·μ ≤ (5 + S + S²d)(1 + σ); μ(n − R) ≤ (R/2)(1 + β); n − R ≥ (Rg + 1)(1 + β); μ < 1/(2g); C_F ≥ 11 excludes n = 0; x^n + y^n = 2cos(nπ/3) = 1 for n ≡ ±1 (mod 6) | holds; real constants and hypotheses up to degree d are a mild generalisation of the source's natural-number form | none |
| 10.2(b) | K = 1, K ≤ e, K < 1 | L = 0, R = 10, n ≥ 31; R ≤ 14, n ≥ 43; g(1) = 2 since log 2 ≥ 1/2; C_F(1) = 3R + 1; x, y ∈ {±1} gives x^n + y^n ∈ {0, ±2} | holds | none |
| 10.3 | d = 1, A = 0 | S₁ = 7, R₁ = 122, g_B(1) = 8216, C_F(1) = 122·8216 + 123 = 1002475; A₅(e, 0) = T₂(5000·2^e) | holds; constants are the source's | C03 |

**Citations of other roadmaps.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ExplicitConsequencesOfAbc §2.2(c) | yes | yes | Q ⇒ Q± for all real ε, K |
| 2.2 | ExplicitConsequencesOfAbc §2.1(b) | yes | yes | K_n ≤ K′_n |
| 2.2 | ExplicitConsequencesOfAbc §2.2(a), (b) | yes | yes | monotonicity; K ≥ 2^(−ε) |
| 3.2, 7.1 | DiophantineApproximationAndTranscendence §0.2 | yes | yes | M(x), log M = deg·h, field independence |
| 3.4 | ExplicitConsequencesOfAbc §1.1(c) | yes | yes | h of sums, products, integers |
| 4.1 | DiophantineApproximationAndTranscendence §0.2, §0.3 | yes | yes | naive height ≤ 2^d·M; the count `d(2⌊B⌋₊+1)^(d+1)` |
| 4.2 | ExplicitConsequencesOfAbc §1.1 | yes | yes | h = h_fin + h_∞, h(x^k) = k·h(x) |
| 4.3 | ExplicitConsequencesOfAbc §1.1–§1.3 | yes | yes | h_fin, norm sums, rad_F |
| 6.2, 6.3, 9.1 | ExplicitConsequencesOfAbc §3.1 | yes | yes | P(C) and N_f, with d ≥ 1 |
| 6.4 | ExplicitConsequencesOfAbc §1.1(c), §1.2 | yes | yes | §1.2(a) for integers, (b) for zeros |
| 9.2 | ExplicitConsequencesOfAbc §2.1, §2.3, §3.2, §3.3 | yes | yes | C₅, S, D_pol, C_pol, the reduction with C′ |
| 10.1 | ExplicitConsequencesOfAbc §1.1(c), §2.3 | yes | yes | N(d, ε, A), discriminant not divided by d |
| 10.2 | ExplicitConsequencesOfAbc §2.2(a), §2.3(e) | yes | yes | N(1, ε, C) ⇔ Q(ε, e^C) |
| 10.3 | ExplicitConsequencesOfAbc §2.1, §2.3 | yes | yes | A₅(d, n) = T₂(2500·2^d·(n+2)) |
| 4.2, 10.3 (comparison) | ClassicalArithmeticCompletion §6.49, §6.6, §6.60 | yes | yes | house bound for algebraic integers; house ≤ M; d ≥ 2 and below 1 at d = 2 |
| 4.2 (comparison) | HeightsAndUnits §1.3 | yes | yes | Kronecker and the ineffective gap |
| Scope (comparison) | EllipticCurves §8.6 | no such number on main | the content is in Layer 8 | C01 |
| 8.6, Scope (comparison) | LogicAndDefinabilityInNumberTheory §4.15–§4.16 | yes | yes | MRDP; Hilbert's tenth problem |
| Scope (vocabulary) | HabiroCohomologyFoundations §5.26 | yes | yes | "powerful" integers m for ℤ/m |

**Duplication audit.** Searched by object in the pinned Mathlib and Tau Ceti and in the roadmaps on main and open: k-full and powerful integers (none; Tau Ceti's `TauCeti.IsPowerful` is a powerful p-group, as the README says), a discriminant bounded by a Mahler measure (only Tau Ceti's bound through the derivative at a root, which the README names and distinguishes), a primitive element with bounded coefficients (none), the discriminant of a field against heights of generators (none), Büchi sequences (none), asymptotic Fermat (EllipticCurves from Szpiro over ℤ, and the definition `TauCeti.AsymptoticFermat`, both cited). 4.1 is stated as a corollary of the library's count and 4.2(b) extends Tau Ceti's gap from integers to all elements; neither restates a library theorem. TruncatedCountingAndTheAbcConjecture (open) states none of these objects. No declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap; `AbcBound` and `logRadical` repeat the parent's bodies exactly, in this roadmap's namespace, as the README says. No other open pull request changes this roadmap and it drops no id.

Overlap check: read CyclotomicPolynomialsAndMahlerMeasure, DiophantineApproximationAndTranscendence, HeightsAndUnits; nothing shared (the first owns the discriminant of `Φₙ` only; the count and the Mahler measure of the second and the gap of the third are cited, not restated).

**Sources.** The sampled sections against AAC26 at the cited files: 3.1 (the bound (b) for complex polynomials of positive degree); 3.3 and 3.4 (a primitive element with natural coefficients; the statement with c_disc, J ≥ 1 and the relative height); 4.2 (the gap from a count, with g = (d+1)(Σ B(e, 1) + 1)); 4.3 (identical hypotheses); 5.1, 5.2 (definitions and the box sum); 6.1–6.4 (the local step with D divisible by lc·disc, the three properties, the bound g(g+1) in the source's route); 7.1 (the source's J = 6r³(r+1) + 6); 9.1 (the chain and the five conclusions at the run bound); 10.1 and 10.3 (the constants, the hypotheses on g, the discriminant bound and the predicate at ε = 1). All agree. The files beyond the one the manifest records were read through the sources service at the same commit without adding entries: they are the same work under the same key.

**Arrangement.** The source is a repository of Lean files, not a text with chapters; the layers follow the dependencies (1 → 2; 3, 4 → 10; 5, 6, 3 → 7 → 8 → 9) and no layer is named after a folder.

Downstream use: Büchi's problem with an explicit length under P(C) (Summary and 9.1(b)), 4 clauses: P(C) → ExplicitConsequencesOfAbc §3.1, written here as `PolynomialValueBound`; the length M_C(2) → 5.2 `runBound`; the second-difference condition → 8.2; the conclusion x(i)² = (i + c)² → 8.2 through 8.1 and (R4) of 7.2. Stated in Lean.

Downstream use: asymptotic Fermat with coefficients (Summary and 10.3), 6 clauses: N(e, 1, A(e)) → ExplicitConsequencesOfAbc §2.3, written here as `DiscrOutsideAbcBound`; the discriminant bound → 3.4; the height gap → 4.2(a) with 4.1; the radical bound → 4.3; h → Mathlib `NumberField.absLogHeight₁`; roots of unity → Mathlib `IsOfFinOrder`. Stated in Lean; the elaborated statement needed no hypothesis the README lacks.

Downstream use: sums of k-full numbers under Q (Summary and 2.1), 4 clauses: Q(ε, K) → ExplicitConsequencesOfAbc §2.2, written here as `AbcBound`; k-full → 1.1 `IsKFull`; gcd(u, v, w) = 1 → the Lean hypothesis on the gcd of a normalised gcd monoid; the bound → 2.1. Stated in Lean.

## Not verifiable

- 25 of the 56 cited source files were not opened beyond confirming that they exist at the commit (the sections outside the sample: parts of 1.1, 1.2, 2.1, 2.2, 4.1, 7.2, 8.3–8.6).
- The fully qualified Tau Ceti names were confirmed by reading each declaration and its enclosing namespace in the pinned files, not by elaboration: `Suggested.lean` imports no Tau Ceti module, and one of the modules has no object file.
- The one-field statement of ExplicitConsequencesOfAbc §3.3, on which 9.2 rests, is that package's and was not reviewed again here.

Automatic checks set aside as false positives: the report that ExplicitConsequencesOfAbc is on main or in an open pull request nowhere. It is an accepted package on the board, earlier in the merge order, and its README has the nine cited sections.

## Source issues

- none

## For the human reviewers

- Scope: AAC26 states the consequences with no hypothesis and asserts them as proved (each statement file's docstring); the roadmap states only the implications from the predicates. Decision 1 is applied for the source.
- Licence: three definitions and the 9.1 statements of `Suggested.lean` have the form of AAC26's Lean (github.com/AndrewVSutherland/alpoge-anon-claude, further/statements/, Apache-2.0 per its NOTICE), with two names shared (C02).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "926d73090975b32e1752a53b130665ede46e944a", "job": "REV-PKG-ExplicitConsequencesOfAbcPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->

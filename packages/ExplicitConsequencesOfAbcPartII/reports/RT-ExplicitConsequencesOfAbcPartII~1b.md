<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37719#issuecomment-7825540848 -->
Red team round 1 pass b (claude) of 926d730

Verdict: accepted

**Source independence:** 16 passages compared with 1 source (33 files of AAC26: the docstrings of the eleven statement files and of the bridge file and the Lean statements behind 24 sections); one statement (9.1(a)) shares a run of nine words with a docstring (C04), the others share only formulas and short runs that the mathematics forces; largest share AAC26, 30 of 30 locator lines; contents compared with the file tree of AAC26: independent (the folder ConsecutiveSquareValues feeds Layers 1, 3, 5, 6, 7 and 8, DiophantineCorollaries feeds Layers 4, 8 and 10; the order of the layers is forced by the needs lines 2.1 → 1.1, 3.4 → 3.2 and 3.3, 6.3 → 5.2, 7.1 → 3.1, 3.2 and 6.2, 8.1 → 7.2, 9.1 → 8.1–8.6, 10.3 → 3.4 and 4.2).

**Research link:** the headline targets are the conditional forms of statements of the Alpöge–Anonymous–Claude Lean development (Alpöge; readable edition Sutherland, 2026): sums of k-full numbers, Büchi's problem and values of polynomials at consecutive integers, and asymptotic Fermat with coefficients over number fields of bounded degree, each deduced from an abc-type predicate with explicit constants. Rests on the README and on AAC26, read at its files.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: 2.1, 2.2, 9.1 and 10.3 are carried by AAC26 as read in its files; 3.4 is carried with the larger constant c_disc, and 10.2(b) is the degree-one instance of 10.1. Field: number theory, which passes on its own. No author of AAC26 matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** I read every line of `packages/ExplicitConsequencesOfAbcPartII/README.md` (30 sections) and of `Suggested.lean` (24 declarations), recomputed every statement, route, constant and Check, and found no false or unsupported stated result. Every cited library declaration exists at the pins with the statement the routes use, every cited section of the suppliers exists and states what is used, and the statements agree with the source's Lean files where the README says they are the source's. Four small corrections and one format note remain, none blocking: a source line that credits the source with a statement that is this roadmap's (10.2(b)); a sentence that says no identifier of the source is used while two are; a citation of a section that only an open revision of EllipticCurves defines; and one statement whose wording follows the source's docstring.

Source independence: 16 passages compared with 1 source (33 files of AAC26: the docstrings of the eleven statement files and of the bridge file and the Lean statements behind 24 sections); one statement (9.1(a)) shares a run of nine words with a docstring (C04), the others share only formulas and short runs that the mathematics forces; largest share AAC26, 30 of 30 locator lines; contents compared with the file tree of AAC26: independent (the folder ConsecutiveSquareValues feeds Layers 1, 3, 5, 6, 7 and 8, DiophantineCorollaries feeds Layers 4, 8 and 10; the order of the layers is forced by the needs lines 2.1 → 1.1, 3.4 → 3.2 and 3.3, 6.3 → 5.2, 7.1 → 3.1, 3.2 and 6.2, 8.1 → 7.2, 9.1 → 8.1–8.6, 10.3 → 3.4 and 4.2).

Research link: the headline targets are the conditional forms of statements of the Alpöge–Anonymous–Claude Lean development (Alpöge; readable edition Sutherland, 2026): sums of k-full numbers, Büchi's problem and values of polynomials at consecutive integers, and asymptotic Fermat with coefficients over number fields of bounded degree, each deduced from an abc-type predicate with explicit constants. Rests on the README and on AAC26, read at its files.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: 2.1, 2.2, 9.1 and 10.3 are carried by AAC26 as read in its files; 3.4 is carried with the larger constant c_disc, and 10.2(b) is the degree-one instance of 10.1. Field: number theory, which passes on its own. No author of AAC26 matches the pull request's author.

## C01 — The source line of 10.2 credits the source with (b), which is this roadmap's own corollary

A reader who looks for Fermat's last theorem over ℚ with the bound n ≥ 3R + 1, R = 2(5 + L + L²), in the two files cited after 10.2 (line 683) finds neither. `FS/AsymptoticFermat.lean` states only the number-field form xⁿ + yⁿ = 1 with the exponent bound C(d) (AAC26, that file, lines 33–35 and 51–53), which is 10.2(a), and `P5/DC/CorollariesCondition2.lean` holds the same predicates (its lines 30–48). I searched the 84 files of the source that I could read for `FermatLastTheorem` and for an equation aⁿ + bⁿ = cⁿ and found none. The statement (b) is correct (10.1 at d = 1 with A(1) = L, c(1) = 0 and g(1) = 2 gives C_F(1) = 3R + 1, which I recomputed), and its route is complete; only the attribution is off, for a statement that is a headline of the Summary and of `Suggested.lean`. Say in the source line that the files give (a), and that (b), with its constants c(1) = 0 and g(1) = 2, is this roadmap's.

## C02 — Two identifiers of `Suggested.lean` are the source's, while the Conventions and the manifest say that none is used

The Sources paragraph of the Conventions (line 32) says that none of the source's machine-made identifiers is used, and the `version_note` of `sources.toml` says that no identifier or line of the source is reused. `IsBuchiSequence` (`Suggested.lean`, lines 187–189) has the name, the binders `(M : ℕ) (x : ℤ) (u : ℕ → ℤ)` and, up to the binder type of the last quantifier, the body of the definition of the same name in `FS/BuchiSquaringDefinable.lean` and `FS/BuchiMultiplicationDefinable.lean` (AAC26, lines 100–102 of each); `fermatExponentBound` (line 265) carries the name of the source's function in `FS/AsymptoticFermatCoefficients.lean` (line 58), with other arguments. Both names are descriptive, and a three-clause definition can hardly be written otherwise, so nothing mathematical is at stake; but the two sentences are untrue as they stand. Either say that these two names (and the definition of a Büchi sequence) are the source's, or rename the two declarations. The reuse itself is reported to the human reviewers below.

## C03 — EllipticCurves has no §8.6 on main; the section exists only at the head of an open revision

Under "For comparison only" (line 747) the README cites EllipticCurves §8.6 for asymptotic Fermat from Szpiro's conjecture. On main the README of EllipticCurves has no unit 8.6: the statement is the bullet "Asymptotic Fermat from Szpiro" of its "Layer 8: selected ℚ-specific database adapters" (`TauCetiRoadmap/EllipticCurves/README.md`, line 2267). A heading `8.6 Asymptotic Fermat from Szpiro` is introduced by an open revision of that roadmap, so the citation resolves only once that revision merges, and it makes this roadmap wait for it. Nothing here uses the section (it is a comparison, and the Tau Ceti declaration `TauCeti.AlgorithmicSzpiroConjecture.asymptoticFermat` named beside it exists at the pin). Cite it as main has it: EllipticCurves, Layer 8, "Asymptotic Fermat from Szpiro".

## C04 — The statement of 9.1(a) follows the wording of the source's docstring

The sentence of 9.1(a) (line 598), and with it the docstring of `not_forall_lt_runBound_isPowerful` in `Suggested.lean` (lines 193–195), runs clause by clause as the module docstring of `FS/PowerfulValues.lean` does (AAC26, that file, lines 11–12): the two share the opening seven tokens on the polynomial, then a run of nine consecutive words from "that is separable" to "powerful values", then the closing "at all of 0, …". It is a single theorem statement of about twenty-five words, most of which the mathematics forces, so I do not hold it as a finding; but the roadmap already has the same statement in its own words in 8.1 ("the values f(0), …, f(G(r) − 1) are not all powerful"). Writing 9.1(a) and the docstring in that form removes the resemblance. The other fifteen passages I compared (the Summary's four headline bullets, 8.2, 8.3, 8.4, 8.5, 8.6, 9.1(b)–(e), 10.1 and the docstrings of 9.1(b) and 10.3) share only formulas and runs of at most seven words.

## N01 — Two dependency lines do not match the needs lines of their sections

The Dependencies of Layer 7 (line 476) name Layers 3, 5 and 6, while 7.2 needs 1.2 (line 461): Layer 1 is missing. The needs line of 8.5 (line 552) lists 8.4, which neither its statement nor its route uses (the hypothesis on M is abstract; 8.4 enters only at 9.1).

## Verified sound

Counts: 24 declarations read and compared with their elaborated types (as elaborated at this head; I ran no Lean, the pass being read-only, and nothing changed), 30 sections read in full, 33 of the 57 cited files of AAC26 opened, for the locators of 24 sections, 79 Checks and 13 examples evaluated, 66 library declarations opened at the pins, 27 cross-roadmap citations resolved.

The dependency check on this README against the merge order prints `depcheck: 40 roadmaps, 131 edges, 0 problem(s)`; no UPWARD and no CYCLE line.

The adversarial pass, one row per statement (values computed by me):

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 k-full, (a), (b) | n = 72, 8, 12, 1, 0; k = 0, 1 | 72 = 2³·3²: 2-full, not 3-full, rad² = 36 ≤ 72; rad(8)³ = 8; 3 ∥ 12; 0 excluded by n ≥ 1; every n ≥ 1 is 0-full and 1-full | true | none |
| 1.2 powerful outside D, (a)–(d) | (D, m) = (3, 12), (2, 6), (2, 18), (0, m), (D, 0), (D, ±1); c·m square with m = 0 | 4 ∣ 12; 3 ∥ 6; 9 ∣ 18; no prime is prime to 0; ℓ² ∣ 0 | true | none |
| 2.1 | 1 + 8 = 9 at (3, 100, 2); u = v = w = 2^(4N); p = 0; p = q = r = 1; K < 1 | exponent 1 − 1.1·253/300 = 217/3000, 9^(217/3000) ≈ 1.172 ≤ K against K ≥ 9/6^1.1 ≈ 1.254; without gcd X = 2^(4N+1), abs(ABC) = 2; p = 0 gives 2^(N−2−2ε) ≤ K; exponent −2 − 3ε, X ≥ 2; route g ≤ abs(ABC) checked prime by prime | true; three hypotheses shown needed | none |
| 2.2(a), (b), (c) | exponents; K = 2^(−1/10); n = 9, m = 8 | 1 − 1.1·203/300 = 767/3000 > 750/3000; 2^2.1 ≈ 4.287 < 5; 5K ≥ 4.66 ≥ 1; 217·14 = 3038 > 3000; K₉ = T₃(198), K′₉ = T₃(504); source constants (5·K(9))⁴ and (K(9) + 1)^14 with K(n) = T₃(36n + 180) | true | none |
| 3.1(a), (b) | X² + 1, X² − 2, X^e − 1, e = 1, e = 2, 6, 7 | 4 ≤ 16; 8 ≤ 64; e^e ≤ e^(2e); e = 1 both sides 1; 2·log e against (e − 1)·log 2: 3.58 > 3.47 at e = 6, 3.89 < 4.16 at e = 7 | true | none |
| 3.2(a), (b) | X² + 1, 2X² + 1, 2X³ − 1, e = 1 | disc(a^(e−1)q(X/a)) = a^((e−1)(e−2))·disc q; −432 = 2²·(−108); coefficient ((e−1)(e−2) + 2e − 2)·e = e²(e − 1) | true | none |
| 3.3 | ℚ(√2, √3) with c = 0, 1; ℚ(i) with α = i, β = −i; n = 1; m = 0 | at most one bad c per pair, n(n − 1)/2 pairs; bad c = 1, S needs 2 elements | true | none |
| 3.4 | d = 1, 2, 3; ℚ(i) with J = 0 and 1; Σ = ∅ | four terms sum to d(d − 1)(2d³ − d² + d + 2); c_gen = 0, 32, 300; c_disc = 7, 180, 1683; c_disc − c_gen = 2d⁶ − 2d⁵ + 5d⁴ + 2d; log 4 > 0 at J = 0 | true; J ≥ 1 needed | none |
| 4.1 | (F, J) = (ℚ, 1), (ℚ(i), 0) | 7 elements against B_TC = 121 and B = 4107; 5 against 1458 = 1458; 2⌊2^d·e^J⌋ + 1 ≤ 2^(d+1)·9^(dJ) + 1 | true | none |
| 4.2(a), (b), comparison | d = 1, 2; x non-integral | g_B(1) = 2·4108 = 8216; λ(1) = (log 2)/10; Dobrowolski house gap log(1 + 1/(4e)) ≈ 0.088 > 0.069 at d = 1, 0.0114 > 0.00016 at d = 2; (log log 2 < 0) | true | none |
| 4.3 | x = 4 with s = {2, 3}; x = 2 with s = {2}; x = 1/9 | log 6 ≤ 2·log 6; log 2 ≤ 2·log 2 | true | none |
| 5.1, 5.2 | G = identity, G^[2], C = 0, b = 0, 1 | identity fails G(b) ≥ (b + 2)^(b+2); G^[99] > G^[2]; step₀(0) = 4, step₀(1) = 27; L_j = L_i^[99^(j−i)] | true | none |
| 6.1(a), (b) | deg p = 1; X² + 1 at 2 − i with i = 7 and i = 2; 2X − 1 at 2 | i − 7 = (2 − i)²·(−1 − i), ord 2; i − 2 = −(2 − i), ord 1 with p(2) = 5 not powerful outside 4 | true | none |
| 6.2–6.4 | J ≤ 2, J ≤ 4, J = 0, g = 0; P₃; p = 2X − 1 | Σ abs(coeff P_J) = J! ≤ (g + 2)^(g+2); (g/2)·log(2g) ≤ g² ≤ G(g); 2G(g) ≤ G(G(g)); N_(P₂)(1/2) = log 2 | true | none |
| 7.1 | r = 1, 2; deg p = 0; h(β) = 0 | coefficient r + (2r − 2)r + r(r − 1) = 3r² − 2r against J/2 − 2 = 3r² + 1; 13 ≤ 27, 32 ≤ 256 | true | none |
| 7.2 | r = 1, B = 27; p = 1 | (B + 2)³ = 24389 ≥ (r + 1)(3B + 1) = 164; 2B + 1 ≤ 2B contradiction | true | none |
| 8.1–8.3 | X², X² + 2; 6², 23², 32², 39²; M ≤ 2; X²(X + 1) | differences 493, 495, 497; a = 492, b = 36, a² ≠ 4b; second form x = c, a = 0 from i = 0, 1 | true | none |
| 8.4, 8.5 | f = X; λ = 12; r = 0; f = 0; f = X²(X + 2) | c = 3; ℓ > r gives r + 1 roots mod ℓ; block count r + 1 against deg e ≤ r/2 | true | none |
| 8.6, 9.1, 9.2 | x = 3; (2, 3, 6); M = 1; chain L₀ … L₅ | 25 = 4 + 9 + 12; M_C(2) ≥ 256; source's run bound is the 99⁵-fold iterate of the same step | true | none |
| 10.1 | ℚ(√−3) with sixth roots of unity; (3/5, 4/5, n = 2) | n·μ ≤ (R_d/2)(1 + σ); μ ≤ R_d/(2(R_d·g + 1)) < 1/g; 2·cos(nπ/3) = 1 for n ≡ ±1 mod 6 | true | none |
| 10.2(b), 10.3 | K = 1; K ≤ e; d = 1 with A = 0 | R = 10, n ≥ 31; R ≤ 14, n ≥ 43; S₁ = 7, R₁ = 122, 122·8216 + 123 = 1002475 | true | none |
| Lean forms of Q, rad_F, N, N_f, P | bodies against the parent's file and §2.3, §3.1 | `AbcBound`, `logRadical` identical to the parent's; N with the discriminant outside the bracket; N_f counts poles of x and zeros of f(x); universe fixed, sound by invariance | agree | none |
| Lean headline theorems | 2.1 (real division by cast exponents, cast of the integer maximum), 3.4 (real subtraction), 10.3 (the sum for g_B parses as (Σ B) + 1) | each elaborated type equals its README statement | agree | none |

Supplier citations of the sections (all sections are new):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | ExplicitConsequencesOfAbc §2.2(c) | yes | yes | Q ⇒ Q± for all real ε, K |
| 2.2 | ExplicitConsequencesOfAbc §2.1(b), §2.2(a), (b) | yes | yes | K_n ≤ K′_n, monotonicity, K ≥ 2^(−ε) |
| 3.2 | DiophantineApproximationAndTranscendence §0.2 | yes | yes | log M = deg·h |
| 3.4 | ExplicitConsequencesOfAbc §1.1(c) | yes | yes | heights of sums and of integers |
| 4.1 | DiophantineApproximationAndTranscendence §0.2, §0.3 | yes | yes | H ≤ 2^d·M; count d(2⌊B⌋ + 1)^(d+1) |
| 4.2 | ExplicitConsequencesOfAbc §1.1 | yes | yes | h ≥ h_fin |
| 4.2 (comparison) | ClassicalArithmeticCompletion §6.6, §6.49, §6.60; HeightsAndUnits §1.3 | yes | yes | house ≤ M for integers with a conjugate outside the unit circle; §6.60 for degree ≥ 2 |
| 4.3 | ExplicitConsequencesOfAbc §1.1–§1.3 | yes | yes | |
| 6.2, 6.3 | ExplicitConsequencesOfAbc §3.1 | yes | yes | P(C) and N_f |
| 6.4 | ExplicitConsequencesOfAbc §1.1(c), §1.2 | yes | yes | |
| 7.1 | DiophantineApproximationAndTranscendence §0.2 | yes | yes | |
| 9.1 | ExplicitConsequencesOfAbc §3.1 | yes | yes | |
| 9.2 | ExplicitConsequencesOfAbc §2.1, §2.3, §3.2, §3.3 | yes | yes | reduction with C′ = C₅ |
| 10.1 | ExplicitConsequencesOfAbc §1.1(c), §2.3 | yes | yes | |
| 10.2 | ExplicitConsequencesOfAbc §2.2(a), §2.3(e) | yes | yes | N(1, ε, C) ⇔ Q(ε, e^C) |
| 10.3 | ExplicitConsequencesOfAbc §2.1, §2.3 | yes | yes | A₅(e, 0) = T₂(5000·2^e) |
| Scope (comparison) | EllipticCurves §8.6 | not on main | yes, as a Layer 8 bullet | C03 |
| Scope (comparison) | LogicAndDefinabilityInNumberTheory §4.15–§4.16; HabiroCohomologyFoundations §5.26 | yes | yes | |

Library declarations: all 44 Mathlib and 22 Tau Ceti names of the supplier contracts exist in the files named, in the namespaces written; I read the statements of the ones a route leans on (the count `TauCeti.finite_setOf_naiveHeight_le`, the gap `TauCeti.NumberField.Units.unitHeightLowerBound` with its sum over k ≤ d of k(2·4^k + 1)^k, the index formula, the root formula, the ℓ¹ row bound of the determinant, the two forms of `Polynomial.discr_ne_zero_iff`, `discr_C`, `resultant_deriv`). Neither library has k-full or powerful integers, Büchi sequences, a discriminant bound by the Mahler measure in the forms of 3.1, a counted primitive element, or asymptotic Fermat from the abc predicate; no roadmap on main or open states them (searched by object).

Sources: the constants and statements of 2.1 (the source's general relation with exponents p, q, r), 2.2, 3.1(b), 3.4 (c_disc, real J ≥ 1, relative height), 4.1 (B), 4.3, 5.1 (monotone with (b + 2)^(b+2), lifts through the 99-fold iterate), 5.2, (R1)–(R4) of 6.2, 7.1 and 7.2, the source's J = 6r³(r + 1) + 6 in 7.1 and its g(g + 1) in 6.4, 8.1–8.6, 9.1, 9.2 and 10.3 agree with the files cited.

Padding and headlines: the four headline groups of the Summary are all stated; no declaration follows by one tactic or one library lemma, restates a definition or mirrors a Check. The five definitions repeated from the parent are needed to state the theorems and live in this roadmap's namespace.

Ownership: the parent's Downstream consumers and Scope name this roadmap for exactly these subjects; no other roadmap on main or open owns them.

## Not verifiable

- ExplicitConsequencesOfAbc is neither on main nor an open roadmap pull request; I resolved every citation of it against the board's latest text of the package (its README and `Suggested.lean`). Its numbering may still change before it is ported.
- I did not open 24 of the cited source files, which the locators name as auxiliary steps (for example `CoprimeConditionCondition.lean`, `HpPrime.lean`, `ValuationValuationLeOne.lean`, `HdiscAddBound.lean`, `EqOrLtCoeff.lean`, `AddGt.lean`, `ComputableJump.lean`, `CastNonneg.lean`, `IccFilter2.lean`, `MultiplesSquaresAndPowers.lean`); the statements they are cited for were recomputed independently.
- No Lean was run: the comparison of signatures rests on the types as elaborated at this head, not on a run of mine.
- Ownership against open pull requests was checked with the search over the open heads; of the 42 sibling checkouts none is a supplier or a neighbour of this roadmap.

## Source issues

- none

## For the human reviewers

- Licence: `IsBuchiSequence` (name, binders, body) and the name `fermatExponentBound` in `packages/ExplicitConsequencesOfAbcPartII/Suggested.lean` agree with `further/statements/BuchiSquaringDefinable.lean` and `AsymptoticFermatCoefficients.lean` of AndrewVSutherland/alpoge-anon-claude (Apache-2.0 per the manifest).
- Licence: the manifest classes the GitHub repository as an author page and records it as unrefereed, machine-written Lean; it is the only source.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "926d73090975b32e1752a53b130665ede46e944a", "job": "RT-ExplicitConsequencesOfAbcPartII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->

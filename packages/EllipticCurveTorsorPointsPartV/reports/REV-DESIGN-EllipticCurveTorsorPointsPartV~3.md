<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47512#issuecomment-8115120461 -->
Review (claude) of 7634a16

Verdict: accepted

**Source independence:** 23 passages compared with 2 sources this round (the statements of the 15 sampled sections and 8 docstrings of OAI26lib, read in 17 of its files; the locators of the closing section against OAI26TSF), none shared; largest share OAI26lib, 20 of 21 locator lines; contents compared with the file tree of OAI26lib (folders Jets, Op, Spec): independent (the layers are not the folders, and the order of Layers 1–5 is forced by the needs lines: 3.15 needs 2.4 and 3.9–3.14, Layer 4 needs 3.15, 5.20 needs 4.17–4.19).

**Research link:** 3.15(d) and 5.20 are the step "one field for all switches" (OAI26TSF, Proposition 2.24) and the reduction `reduceToSeed` of the formal proof of finiteness of Ш for elliptic curves over ℚ (OpenAI, 2026, OAI26lib); the conclusion is compared with TateShafarevichFiniteness §3.1(b). Rests on the README and on OAI26lib, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the OpenAI collection's Lean (commit 25d68c0, unrefereed, read) carries arenas, switches, SeedOutput, Wide and the reduction to seeds; this meets the tests of published mathematics, personal mathematics and importance. Field: number theory, passes on its own. No cited author matches the design's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted. The one finding of the second round (the Check of 3.11 that called 2311 the first prime of its progression) is repaired, and the repaired sentences are true as computed below. The fifteen sampled sections were read again against the declarations of the formal library and agree with them in every hypothesis and constant. There are no findings, no small corrections and no format notes this round; two facts for the human reviewers are repeated at the end.

Source independence: 23 passages compared with 2 sources this round (the statements of the 15 sampled sections and 8 docstrings of OAI26lib, read in 17 of its files; the locators of the closing section against OAI26TSF), none shared; largest share OAI26lib, 20 of 21 locator lines; contents compared with the file tree of OAI26lib (folders Jets, Op, Spec): independent (the layers are not the folders, and the order of Layers 1–5 is forced by the needs lines: 3.15 needs 2.4 and 3.9–3.14, Layer 4 needs 3.15, 5.20 needs 4.17–4.19).

Research link: 3.15(d) and 5.20 are the step "one field for all switches" (OAI26TSF, Proposition 2.24) and the reduction `reduceToSeed` of the formal proof of finiteness of Ш for elliptic curves over ℚ (OpenAI, 2026, OAI26lib); the conclusion is compared with TateShafarevichFiniteness §3.1(b). Rests on the README and on OAI26lib, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the OpenAI collection's Lean (commit 25d68c0, unrefereed, read) carries arenas, switches, SeedOutput, Wide and the reduction to seeds; this meets the tests of published mathematics, personal mathematics and importance. Field: number theory, passes on its own. No cited author matches the design's author.

## Verified sound

**The second round's remarks, one by one.**

- The finding on the Check "S = {2, 3}" of 3.11: repaired. The Check now reads "the residue is 7, itself a prime, which the route's bound l > max T + b + 2 = 11 (for T = S) excludes. The prime 7 satisfies the statement nonetheless, by the argument of the route at s = 0: v = 6, v(v + 2) = 48 = a, and #GL₂(ℤ/7) = 2016 divides 48²·7 with quotient v + 2 = 8; the bound belongs to the route, not to the statement. The first prime of the progression beyond the bound is l = 7 + 2304 = 2311, with s = 1". Each clause is true (first three rows of the table). The Examples of Layer 3 now say "the fresh prime 2311 of the route", and the plan's test for 3.11 carries the same values. I looked for the pattern elsewhere ("first", "smallest", "least" before a prime or a term): the README has no other claim of this kind; the Check "S empty" of 3.11 claims no firstness.
- The small correction on the needs lines (the ids of the ten roadmaps of the family stand in the Dependencies paragraphs, not on the needs lines): answered "not actionable in this package", because none of the ten has a roadmap text. The reason holds: none of the ten is on main, in an open roadmap pull request or in the merge order, and the nine that are packages on the board hold a filed text and a triage only. The point is settled and not raised again.

**Sources: the seeded sample (15 sections), each read in OAI26lib at commit 25d68c0.**

- 1.1, 1.2: Jets/Arena.lean. Param.cap = 2^(100A·t) with cap = X^(100A); Index the option type over cap; dF = r^5; lvl and allowance (X^22, 1/X^(50B)); the structure Arena with its fields (good p, P ≤ log p ≤ 2P, Unram, a square root of −1, θ with norm 1 at every finite embedding and ≤ exp 1 at every complex one, exc with cost ≤ L², grid D inside the points over K, the isomorphism with the grid, b15 of order 15, action with the inertia law outside exc); h σ = σ⁻¹θ; Hot; Avoid at p and the hot primes for every 2^k; Follows (g τ fixes L, the difference identity on the σ with στ⁻¹ inertial, the integral polynomial evaluated at h σ); Light as an expectation over the embeddings, bounded by P^A; Switch with |β| ≤ r, heights, the pole b of finite order, the two avoidance fields, lightness and the alternative at hot primes; Hit; CanShift with sh m = action σ (−Σ β t) + χ(tag m). The README states each as it stands.
- 1.3: Switches.lean. Realizes: card FinEmb ≤ #ev·(2·X^40), and for w ∈ ev a set A with (1 − 1/X)·#Gal ≤ #A and CanShift at the tags of mk(w∘σ); Realizes.mono composes χ with f; Offsets, target (horiz plus b·τ when ℓ), Prepared (one switch for both ℓ, an ev for each), SeedOutput. As stated.
- 2.4: Spec/Starter.lean (starter = gridField 15 ⊔ ℚ(i); Suitable: 5 ∈ S, good and Unram(starter) outside S; exists_suitable).
- 2.5: Spec/Cube.lean (Job, bitWeight 2^i, Job.weight, Requests, scale, scale_bounds: scale ≠ 0 and |scale| < 2^d).
- 2.6: Spec/Timing.lean (Timing with its six clauses; Timing.input for T of period m killed by m and any request; dyadic with ⌊log log m/(10200·log 2)⌋; pick_prime by Bertrand at ⌈exp P⌉; timing).
- 2.7: Spec/Encoding.lean (Row with |c| ≤ W; Encodes; Encoding indexed by cap; the rows (i, 2^s, 0) for s < 6000100·t and the two families of 100·B·t offset rows, padded) and Spec/Keys.lean (Job.shift, hor, ver, keys with β at ∗ equal to b m).
- 3.10: Spec/Closure.lean (batch = hull of the compositum; batch_bound with 2r; batch_unram).
- 3.11: Spec/Fresh.lean (gl₂: the order of GL₂(ℤ/l) divides (v(v+2))²·l; cost; fee; fresh, with Dirichlet applied beyond sup T + b + 2).
- 3.12: Spec/Reduction.lean (near, red, red_eq, red_order under p ∤ n, red_bound, red_all) and Spec/Avoid.lean (obstruction, avoid_single, avoid_pair with both primes > 2 and distinct).
- 3.13: Spec/Pole.lean (pole: K ⊇ L Galois, calm at T ∖ S, cost diffLog L + 2·fee on S, b of finite order, avoidance for every z ∈ Z at q ∉ S with q ∈ T or K ramified).
- 3.15: Spec/Stage.lean (Source with its five fields; mark; Centered; Ready; Pole; Wide over a finite nonempty family; starter_exc; room with L ≥ (#S)⁴ and L ≥ Σ 2·fee; wide, which applies pole to Z ∪ {0}, takes exc = S and T = {p} ∪ S ∪ U).
- 4.17: Spec/Table.lean (Table; Pole.table for at most d + 1 ready fields; Stamp; Stamp.transfer to e∘above σ with offset action(σ)⁻¹x; Table.shift with t = v − action(σ)⁻¹w and χ = action σ).
- 4.19: Spec/Events.lean (both, every, branches, event with the rates 1 − P^(−100) and X^(−40)) and Spec/Stamps.lean (Stamp.scale for n ∈ ℤ, Stamp.offset, Success, Flash, Success.ver, Success.hor, Rated.flash, Rated.success with rate 1 − P^(−200) per ordinary request).
- 5.20: Spec/Main.lean (the private realize; reduceToSeed from Seed.Approx and the failure of SeedOutput at large u for every E, concluding MainStatement).

The author flagged no locator as unverified. The locators of the closing section were checked against OAI26TSF: Lemma 2.18 on p. 37, Definition 2.19 on p. 38, Definitions 2.20–2.22 on p. 39, Definition 2.23 and Proposition 2.24 on p. 40, §30 "Proof of finiteness and applications" at p. 599 in the contents.

**Adversarial pass** (the repaired passage, the sampled sections, the headlines).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.11 Check, the residue and the bound | S = T = {2, 3} | b = 6, a = 48, a² = 2304 = 2⁸·3²; b + 1 = 7; max T + b + 2 = 3 + 6 + 2 = 11; 7 < 11 | 7 is prime, in the progression, below the bound | none |
| 3.11 Check, l = 7 satisfies the statement | q = 2, 3; s = 0 | 7 ∉ T, 7 > 2; v = 6, v(v + 2) = 48; #GL₂(ℤ/7) = 48·42 = 2016 = 2⁵·3²·7; 48²·7 = 16128 = 8·2016; ‖2016‖₂ = 2⁻⁵ ≥ 2⁻⁸, ‖2016‖₃ = 3⁻² = ‖2304‖₃ | true | none |
| 3.11 Check, l = 2311 | s = 1 and the next terms | 2311 prime; 4615 = 5·13·71; 6919 = 11·17·37; 2310·2312 = 5340720 = 48·111265; δ = 1 + 48·2318 = 111265, gcd(δ, 6) = 1; #GL₂(ℤ/2311) = 28510953055200, quotient 2312, remainder 0 | first prime beyond 11 | none |
| 3.11 Check, fees | q = 2, 3 | fee(S, 2) = 0.6931 + 7.7424 = 8.4355; fee(S, 3) = 8.8410; 8·log 2 = 5.5452 ≤ 7.7424 | true | none |
| 3.11 Check, S empty | S = ∅ | b = 1, a = 3, residue 2 mod 9; no q ∈ S, so only l ∉ T, l > 2 is asked | true | none |
| 1.1(a) scales | A = 2000, B = 2·10⁸ | 100A = 200000; 50B = 10¹⁰; D = X^(100B) = X^(2·10¹⁰) | agrees with the library | none |
| 1.1(c) avoidance | z = 0; order 2; order 6; order 3 | δ_e(0) = 0 ≠ 1; order 2: 2z = 0; order 6: 2^k·z has order 6 (k = 0) or 3 (k ≥ 1); order 3: 2^k·z = ±z | Checks true; the variant δ_e(z) = 1 alone is excluded by order 2 | none |
| 1.2 one marker | χ constant; χ additive with tag 0 | constant χ meets sh(m) = action(σ)(−Σβt) + χ(a(m)); additive χ gives χ(0) = 0 | the Check separates the variant | none |
| 1.3(b) mass and passage | ev = ∅; a′(c)(m) = m | [K : ℚ] ≥ 1 > 0 = #∅·2X^40; χ∘f_c with the same A and t | true | none |
| 1.3 weights | ℚ(i) at 2, 3, 5 | one place of local degree 2 at 2 and at 3, weight 1; two of degree 1 at 5, weights 1/2 | sum 1 | none |
| 2.4 | y² = x³ − x | 4a³ + 27b² = −4; good primes are p ≥ 5; 2, 3 not good | {2, 3, 5} suitable, and minimal | none |
| 2.5 | d = 3 | 26 edges; the scales are exactly {±1, …, ±7}; all ones gives 2^d − 1 = 7 | nonzero, < 2^d | none |
| 2.6(b) | exponents | log(2^d·P^(10B)) = X^10000·log 2 + 2·10¹¹·log X ≤ X^10100 = P^101 | true | none |
| 2.6(c) | t = 101, 102; P = 7 | 10200·103 = 1050600 = 10300·102; 10200·102 = 1040400 > 1040300 = 10300·101; ⌈e⁷⌉ = 1097 ≥ 512; 2y + 2 ≤ y² for y ≥ 1 + √3 | true; t ≥ 102 is needed | none |
| 2.7(a) count | t ≤ X | d·n + 200·B·t = X^10000·6000100·t + 4·10¹⁰·t ≤ X^10001·6000100 + 4·10¹⁰·X ≤ X^200000 | true | none |
| 2.7(b) keys | expansion | tag = horiz(o, x) + b·Σ ε_i o_i + y; Σ_k β_k(c_k o(i_k) + t_k) = horiz + y; β_∗ = b < r | both identities hold | none |
| 3.10(b) from (a) | c = 0 | Unram gives localDiff = 0 at every pad, so diffLog(batch, q) ≤ 2·0 | true | none |
| 3.12(b) Check | y² = x³ + x, p = 3 | ψ₃ = 3x⁴ + 6x² − 1; x² = −1 ± (2/3)√3; \|(2/3)√3\|₃ = 3^(1/2); \|x\|₃ = 3^(1/4); ρ = 3^(−1/8) < 1 | p ∤ n is needed | none |
| 3.12(d) | l′ = 2, q = l = 3, n₀ = 1, z = 0; n₀ = 0 | 2·(P + y) = 2P ∈ near(e); n₀ = 0: x = y = 0, ord(red z) = 0, so 2^k·red z ≠ 0 | l′ > 2 is needed; the degenerate case holds | none |
| 3.13 | Z = ∅; Z = {0}; q ∉ V ∪ {l, l′} | "for every z ∈ ∅" is empty; with 0 ∈ Z the clause gives δ_e(2^k·b) = 1; outside V ∪ {l, l′}, K is calm over L and L is unramified, so K is | the Check "Empty data" and the route agree with the statement | none |
| 3.15(d) room | L = 256 = 4⁴ | #S·2L^(3/2) ≤ 2L^(7/4) when #S ≤ L^(1/4); 2·16384 + 256 = 33024 ≤ 65536 | true | none |
| 3.15(d) readiness | hot q with F_i ramified | q ∈ U ⊆ T, q ∉ S; c = log q + P^110 bounds localDiff(starter, e) = 0 and localDiff(F_j, e) ≤ log q + log[F_j : ℚ] | diffLog(K, q) ≤ 2c | none |
| 4.17(c) | algebra with s = μ − action(σ)⁻¹ν | action(σ)(−Σβ(μ − action(σ)⁻¹ν)) + action(σ)(Σβμ) = Σβν | equals sh | none |
| 4.17 Check | two stamps x, x′ at good p | red_e(mark(x − x′)) = 0; p ∤ D = 2^(100Bt), so ord(mark(x − x′)) = 1 by 3.12(b) | x = x′ | none |
| 4.19(a), (c) | X ≥ 2 | d·P^(−200) = P^(−100); X^(−40) − X^(−10000) ≥ X^(−40)/2; 1 − P^(−100) ≥ 1 − 1/X | true | none |
| 4.19(d) | n = 0; coarse vertical point | stamp 0 of (0·T, 0); Σ ε_i P_i − scale(j)·ctr = Σ ε_i (P_i − 2^i·ctr) | true | none |
| 5.20(c) | N = 4 | periods ≤ 3 divide 3! and so 4! = 24; a class of period 3 has 24·x = 0 | finitely many classes by EllipticCurveTorsorPoints §4.17(c) | none |
| 5.20(b), (d) | hypothesis against conclusion | (H2) quantifies arenas and switches over number fields; twists enter only through 2.6 and 4.18 | not circular | none |

**Library declarations opened at the pins.** Mathlib: `Nat.exists_prime_lt_and_le_two_mul_eventually` (NumberTheory/Bertrand.lean, hypothesis 512 ≤ n, conclusion n < p ≤ 2n), `Nat.forall_exists_prime_gt_and_modEq` (NumberTheory/LSeries/PrimesInAP.lean, q ≠ 0 and a coprime to q), `Matrix.card_GL_field` (LinearAlgebra/Matrix/GeneralLinearGroup/Card.lean), the instance for the compositum of two Galois intermediate fields (FieldTheory/Galois/GaloisClosure.lean). Tau Ceti: `WeierstrassCurve.sha` (AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/NumberField.lean), `WeierstrassCurve.Affine.Point.reduction` (AlgebraicGeometry/EllipticCurve/Affine/Point/Reduction.lean).

**Supplier citations, resolved this round.** On main: TateShafarevichFiniteness §2.1 (clause (iii), the period bound) and §3.1 (clause (b)); HeightsRationalPointsAndObstructions §1.18 (torsion specialization); EllipticCurves §4.2 (the reduction filtration). At the heads of the open pull requests that add them: EllipticCurveEnvironments §1.1 ((b) grids, (c) a point of order n) and §4.11 ((b) good primes: p ≥ 5 and p ∤ 4a³ + 27b²; (c) metrized theta models; (d) δ_w(0) = 0) and §4.13 (jobs, in the table of words); PressureLawsAndTaggedPackets, Conventions (R_K, Arch K) and §§5.4 and 5.8; PressureLawsAndTaggedPacketsPartIII, Conventions, §1.2 and §3.6. The ten roadmaps of the family have no roadmap text; nine are packages on the board with a filed text and a triage, and their ids here are the ids those filed texts give. The plan declares no planned addition (`gaps` is empty), and the README has no gap and no "must provide" line.

**Dependency check** (output):

```
candidate: EllipticCurveTorsorPointsPartV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 170 roadmaps, 988 edges, 0 problem(s)
```

**Section check** (output):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against 2aad708ff872 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD and no CYCLE line. The section check does not read the ten roadmaps of the family, which the needs lines name without ids.

**Duplication audit.** Searched the roadmaps on main and at the open heads for SeedOutput, reduceToSeed, prepared offsets, the starter field, the torsion pole and fresh primes, and the pinned Tau Ceti for SeedOutput. The only hits on this roadmap's objects are in the open revision of TateShafarevichFiniteness, which names the reduction of Spec/Main.lean and its two joints and says that these statements "are the collection's and are not planned here". Nothing in Mathlib or Tau Ceti states an object this roadmap owns.

Overlap check: read EllipticCurveEnvironments, PressureLawsAndTaggedPacketsPartIII and TateShafarevichFiniteness (main and its open revision) by scope; nothing shared. ArithmeticTensorProductFormulaPartIV and InterpolationAtRetainedPlaces were read by the first round, nothing shared; the lists of roadmaps on main and of roadmaps close in results are empty.

**Completeness.** Every section has a needs line, a status and locators. The Checks I evaluated (all of the sampled sections) are true and each tells the definition from a named variant or a degenerate case. The organisation is the roadmap's own. No LaTeX delimiters, no machine paths, no pull-request numbers in the README.

**Headline theorems.** 3.15(d) and 5.20(b)–(d); the Summary's two headlines agree with 3.15(c)–(d) and 5.20(c)–(d) clause by clause (in the first, "the ramified primes outside S" are the hot primes, exc being S). A design has no `Suggested.lean`; nothing was elaborated (this lane does not elaborate).

Downstream use: 3.15(d) "S suitable ⇒ Wide(E, S, u) for all large u", 7 clauses: suitable → 2.4; large u → EllipticCurveTorsorPoints §1.1; source field → 3.15(a); arena → 1.1(b); centered, ready, pole → 3.15(b); opens → 3.9; diffLog → PressureLawsAndTaggedPacketsPartIII Conventions.

Downstream use: 5.20(c) "SeedOutput fails at large u ⇒ periods of twists of E bounded ⇒ finitely many classes ⇒ Ш_loc(W/ℚ) finite for W framed on E", 6 clauses: SeedOutput → 1.3(d); twist, period, killed → EllipticCurveTorsorPoints §§3.6, 4.14; finitely many classes → its §4.17(c); frame → its §4.15(a); Ш_loc → its §4.16; approximation → EllipticCurveTorsorPointsPartIV §5.21.

Downstream use: 5.20(d) "(H2) ⇒ `WeierstrassCurve.sha` of W over ℚ finite", 3 clauses: (H2) → 1.3(d) quantified over E; (LE) → 5.20(b) with EllipticCurveTorsorPoints §4.17(d); Tau Ceti's Ш → `WeierstrassCurve.sha` through EllipticCurveTorsorPoints §4.16(g).

Filed text: 21 sections compared (the 21 sections and the preamble by the first round; this round §11 in full against the repaired 3.11, and the statements of §§1, 5, 9, 10, 13, 15, 18, 19 and 20 with the end goal, board issue 42647); departures: none. The repaired Check of 3.11 is the design's own: the filed §11 has no example, and its statement and route are carried unchanged. The Summary opens with the filed end goal in its own words.

## Not verifiable

- The sentence of 5.20 that the only known route to (H2) passes through PressureLawsAndTaggedPackets §5.4: it is the filed status. I read Spec/Main.lean and the headings of §§5.4 and 5.8 of that roadmap, not the chain through Initial/Launch.lean.
- The ids of the ten roadmaps of the family (and the section 6.23 of ExistenceOfInitialSquares named in the paragraph on (H2)) are those their filed texts give; no accepted design fixes them.
- Sections 3.8, 3.9, 3.14, 4.16 and 4.18 were not reread against the library this round; the second round's table carries computed rows for each of them.
- Elaboration: not available in this lane.
- Automatic checks set aside as false positives: the ten citations listed as found nowhere are the ten roadmaps of the family, which exist as targets on the board.

## Source issues

- none

## For the human reviewers

- Ten of the thirteen supplier roadmaps exist only as board targets; none is in the merge order. The design cites section ids their designs have not fixed, and its needs lines name them without ids (design/README.md, Conventions, "Citations of other roadmaps").
- The headline is conditional on (H2); the README says (5.20, the paragraph on (H2)) that the only known route to (H2) passes through a statement on zeros of zeta functions (PressureLawsAndTaggedPackets §5.4).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7634a16cf87d68bf61b128db8d9eed2e5e77ff7f", "job": "REV-DESIGN-EllipticCurveTorsorPointsPartV~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->

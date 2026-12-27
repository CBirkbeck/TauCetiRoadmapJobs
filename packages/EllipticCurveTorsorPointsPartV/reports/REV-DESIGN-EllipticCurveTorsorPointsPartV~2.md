<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47512#issuecomment-8113280409 -->
Review (claude) of 65f9a36

Verdict: needs_changes

**Source independence:** 21 passages compared with 1 source this round (the statements of the 15 sampled sections and 6 docstrings of OAI26lib, read in 31 of its files), none shared; the closing comparison with OAI26TSF is unchanged since the first round, which compared 6 passages of it, none shared. Largest share OAI26lib, 20 of 21 locator lines; contents compared with the file tree of OAI26lib (folders Jets, Op, Spec): independent (the layers are not the folders, and the order of Layers 1–5 is forced by the needs lines: 3.15 needs 2.4 and 3.9–3.14, Layer 4 needs 3.15, 5.20 needs 4.17–4.19).

**Research link:** 3.15(d) and 5.20 are the step "one field for all switches" (OAI26TSF, Proposition 2.24) and the reduction `reduceToSeed` of the formal proof of finiteness of Ш for elliptic curves over ℚ (OpenAI, 2026, OAI26lib); the conclusion is compared with TateShafarevichFiniteness §3.1(b). Rests on the README and on OAI26lib, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the OpenAI collection's Lean (commit 25d68c0, unrefereed, read) carries arenas, switches, SeedOutput, Wide and the reduction to seeds; this meets the tests of published mathematics, personal mathematics and importance. Field: number theory, passes on its own. No cited author matches the design's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "S = {2, 3}" of 3.11 says the first prime of the progression is 2311; the prime 7 lies in the same progression

   A reader who takes the Check at its word concludes that no prime below 2311 can serve as a fresh prime for S = {2, 3}, and that the statement costs a prime of four digits already in the smallest case. The Check (line 313) reads "the residue is 7. The first prime of the progression is l = 7 + 2304 = 2311, with s = 1". The progression of the route is l ≡ b + 1 = 7 modulo a² = 2304, that is l = 7 + 2304·s with s ∈ ℕ (the route writes "v = l − 1 = b + a²·s for some s ∈ ℕ"), and its first prime is 7, at s = 0. What excludes 7 is not primality but the route's size condition l > max T + b + 2, which for T = S is l > 11. The prime 7 even satisfies the statement of 3.11 for S = T = {2, 3}: 7 ∉ T, 7 > 2, v = 6, v(v + 2) = 48 = a with δ = 1, and #GL₂(ℤ/7) = 48·42 = 2016 = 2⁵·3²·7 divides 48²·7 = 16128 (quotient 8 = v + 2), so ‖2016‖_2 = 2⁻⁵ ≥ 2⁻⁸ = ‖a²‖_2 and ‖2016‖_3 = 3⁻² = ‖a²‖_3. The other values of the Check are right (2311 is prime; 2310·2312 = 5340720 = 48·111265; δ = 1 + 48·2318 = 111265; #GL₂(ℤ/2311) = 28510953055200 with quotient 2312; fee(S, 2) ≈ 8.436). The sentence is the design's own: the filed text (§11, board issue 42647) has no such example, and the plan's test for 3.11 gives the values at 2311 without the word "first".

   The smallest change, in that Check: "The residue is 7, itself a prime, which the route's bound l > max T + b + 2 = 11 (for T = S) excludes; the first prime of the progression beyond the bound is l = 7 + 2304 = 2311, with s = 1, …". In the Examples of Layer 3 (line 423), "the fresh prime 2311" would then read "the fresh prime 2311 of the route". Tested on the instance: 7 ≡ 7 (mod 2304) is prime and 7 < 11; the next term 2311 is prime and exceeds 11.

**Summary.** Both findings of the first round are repaired, and the four small corrections and the format note are applied. The fifteen sampled sections were read again against the formal library, declaration by declaration, and agree with it. One finding remains, and it is small: a Check of 3.11 calls 2311 the first prime of its progression, where 7 is a prime of the same progression. There is one small correction (the form the needs lines now take) and no format note.

Source independence: 21 passages compared with 1 source this round (the statements of the 15 sampled sections and 6 docstrings of OAI26lib, read in 31 of its files), none shared; the closing comparison with OAI26TSF is unchanged since the first round, which compared 6 passages of it, none shared. Largest share OAI26lib, 20 of 21 locator lines; contents compared with the file tree of OAI26lib (folders Jets, Op, Spec): independent (the layers are not the folders, and the order of Layers 1–5 is forced by the needs lines: 3.15 needs 2.4 and 3.9–3.14, Layer 4 needs 3.15, 5.20 needs 4.17–4.19).

Research link: 3.15(d) and 5.20 are the step "one field for all switches" (OAI26TSF, Proposition 2.24) and the reduction `reduceToSeed` of the formal proof of finiteness of Ш for elliptic curves over ℚ (OpenAI, 2026, OAI26lib); the conclusion is compared with TateShafarevichFiniteness §3.1(b). Rests on the README and on OAI26lib, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the OpenAI collection's Lean (commit 25d68c0, unrefereed, read) carries arenas, switches, SeedOutput, Wide and the reduction to seeds; this meets the tests of published mathematics, personal mathematics and importance. Field: number theory, passes on its own. No cited author matches the design's author.

## C01 — The needs lines name ten supplier roadmaps without their sections and refer to the Dependencies for them; the ids belong back on the needs lines once those roadmaps have a text

The repair of the first round's finding on unsigned citations replaced, on all 20 needs lines, the ids of the ten roadmaps of the family by a clause such as "and the sections of EllipticCurveTorsorPoints and LocalDifferentsThroughEmbeddings that the Dependencies of this layer list for this section" (needs line of 2.4, line 180), and the five Dependencies paragraphs carry the ids, signed and with the full names ("2.4 needs EllipticCurveTorsorPoints §§2.4 and 3.9, LocalDifferentsThroughEmbeddings §§1.2 and 3.8, …", line 255). Nothing is lost: for 12 sections (2.4, 2.6, 3.11–3.15, 4.16–4.19, 5.20) I set every supplier section that the route cites beside the section's entry in its Dependencies, and each is there. The unsigned form, which was the hazard, is gone from the whole README. But a needs line is where a reader, and the schedule, look for what one section needs, and a line that says "see the Dependencies" asks them to look twice. The ten roadmaps have no roadmap text yet (they are targets on the board; see the first bullet for the human reviewers), which is why a signed id of theirs cannot stand on a needs line today. When they have one, write the ids on the needs lines in the house form (`EllipticCurveTorsorPoints §§2.4 and 3.9`) and shorten the sentence of the Conventions (line 50) that describes the present form.

## Verified sound

**The first round's remarks, one by one.**

- F01 (unsigned supplier ids): repaired, in another form than the one asked (C01). No id of another roadmap stands without a sign on a needs line or in a Dependencies paragraph; I searched the README for a roadmap name followed by a bare id and found none outside the table of the Conventions, which is not a needs line.
- F02 (the Check "Empty data" of 3.13): repaired. It now reads "For T empty and Z nonempty the avoidance clause still concerns the primes q ∉ S at which K ramifies. For Z empty it asserts nothing, not even of b; this is why 3.15 applies 3.13 to Z ∪ {0}, so that b = b + 0 avoids the pole places." This agrees with the statement (third clause, "for every z ∈ Z"), with OAI26lib Spec/Pole.lean (theorem pole, last conjunct `∀ z ∈ Z`) and with Spec/Stage.lean (theorem wide applies pole to `insert 0 Z`). The plan's test `empty_data` says the same.
- C01 (Statuses): applied; "A theorem marked T1, other than 5.20(c) and 5.20(d), restates a declaration …; those two are argued here from the sections their routes cite." True: Spec/Main.lean has only the private realize and reduceToSeed.
- C02 (letters): applied; s_i in the route of 4.17(c), κ for a request in 2.5, 2.6(b) and the route of 5.20(a), "|e(w)| = rad(K, e)" in 3.8(e) (Spec/Uniform.lean: rad_eq and simultaneous give exactly this for K Galois).
- C03 (table row and the route of 4.16(d)): applied; the row lists (b), (f), (i), and the route names what LocalDifferentsThroughEmbeddingsPartIII §3.11(c) composes. Spec/Follow.lean (Opens.expand with the private int_poly) is that composition with X^n − 1.
- C04 (generality of 2.7(a)): applied; "For the d, W, r and Γ of u", the filed generality (§7(a), board issue 42647).
- N01: applied.

**Sources: the seeded sample (15 sections), each read in OAI26lib at commit 25d68c0.** 1.1 and 1.2: Jets/Arena.lean (Param.cap, Index, dF, lvl, allowance; Arena with its fields; Arena.h, Hot, Avoid, Follows, Light; Switch, Hit, CanShift). 1.3: Switches.lean (Realizes with mass `card(FinEmb) ≤ #ev·(2·X^40)` and tags at `mk(w∘σ)`, Realizes.mono, Offsets, target, Prepared, SeedOutput), Op/VPlace.lean (weight, weight_pos, sum_weight_mul, sum_weight). 2.4: Spec/Starter.lean (starter, Suitable, exists_suitable). 3.8: Spec/Trinomial.lean (Root.arch under `‖w‖ + 1 ≤ exp 1 ^ (n−1)`, Root.unit, Root.unique under ‖w‖ < 1, 1 < n, p ∤ n), Spec/Uniform.lean. 3.10: Spec/Closure.lean (batch_bound with 2r, batch_unram). 3.11: Spec/Fresh.lean (fee, fresh; Dirichlet at `T.sup + b + 2`). 3.12: Spec/Reduction.lean (near, red_eq, red_order, red_all), Spec/Avoid.lean (avoid_pair, both primes > 2). 3.13: Spec/Pole.lean (pole). 3.14: Spec/Lifts.lean (lift_inertia, lifts_vertical covering σ⁻¹τ), Spec/Action.lean (action_def, action_eq). 3.15: Spec/Stage.lean (Source, Centered, Ready, Pole, Wide, wide). 4.16: Spec/Term.lean, Spec/Light.lean (Term.Over.pay with P^111, light with `card ι ≤ d + 1`), Spec/Follow.lean. 4.18: Spec/Catalog.lean (targetHeight, Catalog, Rates, Supplied, supplied), Spec/Terms.lean (ordinary, fekete, allArgs, finite_allArgs, alg_allArgs), Spec/Heights.lean (proper). 4.19: Spec/Events.lean (both, every, branches, event), Spec/Stamps.lean. 5.20: Spec/Main.lean (realize, reduceToSeed), Statement.lean (MainStatement: `∀ E : WeierstrassCurve ℚ, E.IsElliptic → Finite (Sha E)`). I also read Spec/Table.lean for 4.17, which 5.20 uses. Every statement, hypothesis and constant of these sections agrees with the declarations. The author flagged no locator as unverified.

**Adversarial pass** (sampled sections, headlines, and what the repairs changed).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.11 Check | S = T = {2, 3}; l = 7; l = 2311 | 7 ≡ 7 (mod 2304), prime, 7 < 11; #GL₂(ℤ/7) = 2016 divides 48²·7 = 16128; 2311 prime (no divisor ≤ 47); 2310·2312 = 5340720 = 48·111265; #GL₂(ℤ/2311) = 28510953055200, quotient 2312 | "first prime" false | R01 |
| 3.11 route | v = b + a²s | v(v + 2) = a + a²s(v + b + 2) = a·(1 + as(v + b + 2)); fee({2,3}, 2) = 0.693 + 7.742 = 8.436 ≥ 8·log 2 = 5.545 | holds | none |
| 1.1(c) avoidance | z = 0; order 3 | δ_e(0) = 0 ≠ 1; 2^k·z = ±z, δ even (EllipticCurveEnvironmentsPartII, filed §14(a)) | Check and Example true | none |
| 1.2 one marker | tag 0, additive χ | χ(0) = 0 forces sh(m) + action(σ)(Σβt) = 0 | variant excluded | none |
| 1.3(b) mass, passage | ev = ∅; a′(c)(m) = m | [K : ℚ] ≥ 1 > 0; χ′ = χ∘f_c, same A and t | holds | none |
| 1.3 weights | ℚ(i) at 2, 3, 5 | local degrees 2, 2, (1, 1): weights 1, 1, (1/2, 1/2) | holds | none |
| 2.4 | y² = x³ − x | 4a³ + 27b² = −4; 2, 3 not good (good asks p ≥ 5) | {2, 3, 5} suitable | none |
| 3.8(c), (d) | n > 1 | if \|x\| > e: \|x\|^n ≤ \|w\|\|x\| + 1 < (\|w\| + 1)\|x\| ≤ \|x\|^n | contradiction, as stated | none |
| 3.12(b) | y² = x³ + x, p = 3 | ψ₃ = 3x⁴ + 6x² − 1; x² = −1 ± (2/3)√3, abs 3^(1/2); ρ = max(1, \|x\|)^(−1/2) = 3^(−1/8) | p ∤ n needed | none |
| 3.12(d) | l′ = 2, q = l = 3, n₀ = 1, z = 0; n₀ = 0 | 2·(P + y) = 2P ∈ near(e); n₀ = 0: x = y = 0 and ord(red z) = 0 | l′ > 2 needed; degenerate case holds | none |
| 3.13 Check | Z = ∅; Z = {0}, T = ∅ | "∀ z ∈ ∅" empty; with Z = {0}: δ_e(2^k·b) = 1 at ramified q ∉ S | repaired Check true | none |
| 3.14(b) | products of lifts | g covers στ⁻¹, above(τ) covers τ, product covers σ; equal to above(σ) on E[D] ⊆ E(K) | holds | none |
| 3.15(d) room | L = 256, L ≥ (#S)⁴ | #S·2L^(3/2) ≤ 2L^(7/4); 2·16384 + 256 = 33024 ≤ 65536 | holds | none |
| 3.15(d) readiness | hot q, F_i ramified at q | q ∈ U ⊆ T, q ∉ S; c = log q + P^110 bounds localDiff(F, e) = 0 and localDiff(F_j, e) | diffLog(K, q) ≤ 2c | none |
| 4.16(b) | q = 2, P·log 2 = 8; large q | log q·(P^111/2 − 2) − 2P^110 ≥ P^110·(P·log 2/2 − 2) − 2·log 2 ≥ 2P^110 − 1.39 > 0, increasing in log q | holds; fails with P^110 | none |
| 4.16(c) | d + 1 ≤ 2P^100 | P^111·2P^100·P^900 = 2P^1111 ≤ P^2000 | holds | none |
| 4.16(d) | identity for A | g·A − A = (ctr − c(g)) − g·Q − ctr + Q = Q − g∗Q, Q = above(τ)⁻¹∗hor; g(σ)·above(τ)⁻¹ covers σ⁻¹ | z(σ) − z(τ) = g(σ)·A − A; gauge h(σ) | none |
| 4.17(c) with s_i | algebra | action(σ)(−Σβ(μ − action(σ)⁻¹ν)) + action(σ)(Σβμ) = Σβν | = sh | none |
| 4.18(d) | exponents of X | 2·6000100 + 200 − 4·10^10 = −39987999600 ≤ −2·10^10; 4X^(−2·10^10) ≤ X^(−10^10); d²/D = X^(20000 − 2·10^10) ≤ 1 | holds | none |
| 4.19(c) | X ≥ 2 | X^(−40) − X^(−10000) ≥ X^(−40)/2, so [K : ℚ] ≤ #ev·2X^40; 1 − P^(−100) ≥ 1 − 1/X | holds | none |
| 4.19(d) coarse vertical | scale(j) = Σ ε_i 2^i | Σ ε_i P_i − scale(j)·ctr = Σ ε_i (P_i − 2^i·ctr); offset Σ ε_i o_i = ver_j(o)(∗) | holds | none |
| 2.6(c), used by 5.20(c) | t = 101, 102; P = 7 | 10200·103 = 1050600 = 10300·102; 10200·102 = 1040400 > 1040300; ⌈e^7⌉ = 1097 ≥ 512; y² − 2y − 2 ≥ 0 for y ≥ 2.74 | holds | none |
| 5.20(c) | N = 4 | periods ≤ 3 divide 24; class of period 3 has 24·x = 0 | finitely many classes by Part I §4.17(c) | none |
| 5.20(b), (d) | hypothesis against conclusion | (H2) speaks of arenas and switches; twists enter through 2.6 and 4.18 only | not circular | none |

**Library declarations opened at the pins.** Mathlib: `Nat.exists_prime_lt_and_le_two_mul_eventually` (NumberTheory/Bertrand.lean, hypothesis 512 ≤ n), `Nat.forall_exists_prime_gt_and_modEq` (NumberTheory/LSeries/PrimesInAP.lean, q ≠ 0 and a coprime to q), `Matrix.card_GL_field` (LinearAlgebra/Matrix/GeneralLinearGroup/Card.lean). Tau Ceti: `WeierstrassCurve.sha` (AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/NumberField.lean), `WeierstrassCurve.Affine.Point.reduction` (AlgebraicGeometry/EllipticCurve/Affine/Point/Reduction.lean).

**Supplier citations.** On main: TateShafarevichFiniteness §§2.1(iii) and 3.1(b), HeightsRationalPointsAndObstructions §1.18, EllipticCurves §4.2 exist under those ids. The ten roadmaps of the family have no roadmap text; nine are targets on the board with a filed text and a triage, and this round I read again, in those, EllipticCurveEnvironmentsPartII filed §§7 and 14 (the disc function ρ = max(1, |x|)^(−1/2), δ even, δ = ρ at good primes) and the triage of EllipticCurveTorsorPoints, which fixes the comparison with Tau Ceti's Ш as its 4.16(g) ("G5 is 4.16(f)–(g)"); the first round's question on that clause is thereby answered as far as a design can be. For the other cited sections of the ten I rely on the first round's list, which names each section it read. LocalDifferentsThroughEmbeddingsPartIII is not among the board's packages in the tree I read; its ids are expected ids. No supplier addition is planned (the plan's `gaps` is empty), and the README has no gap and no "must provide" line.

**Dependency check** (output):

```
candidate: EllipticCurveTorsorPointsPartV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 954 edges, 0 problem(s)
```

**Section check** (output):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against 41ded93226f8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD and no CYCLE line. The section check does not read the ten roadmaps of C01, which are named without ids on the needs lines.

**Duplication audit.** Searched the roadmaps on main and at the open heads for SeedOutput, reduceToSeed, prepared offsets, the starter field, the torsion pole and fresh primes. The only hits on this roadmap's objects are in the open revision of TateShafarevichFiniteness, which names the reduction of Spec/Main.lean and its two joints and says of them "the statements are the collection's and are not planned here". Nothing in Mathlib or Tau Ceti states an object this roadmap owns.

Overlap check: read EllipticCurveEnvironments, PressureLawsAndTaggedPacketsPartIII and TateShafarevichFiniteness (main and its open revision) by scope; nothing shared. ArithmeticTensorProductFormulaPartIV and InterpolationAtRetainedPlaces were read by the first round, nothing shared.

**Completeness.** Every section has a needs line, a status and locators; the Checks are true except the one of R01, and each tests something. The organisation is the roadmap's own. No LaTeX delimiters, no machine paths, no pull-request numbers in the README.

**Headline theorems.** 3.15(d) and 5.20(b)–(d), as the Summary states them; the Summary's two headlines agree with 3.15(c)–(d) and 5.20(c)–(d) clause by clause. A design has no `Suggested.lean`; nothing was elaborated (this lane does not elaborate).

Downstream use: 3.15(d) "S suitable ⇒ Wide(E, S, u) for all large u", 7 clauses: suitable → 2.4; large u → EllipticCurveTorsorPoints §1.1; source field → 3.15(a); arena → 1.1(b); centered, ready, pole → 3.15(b); opens → 3.9; diffLog → PressureLawsAndTaggedPacketsPartIII Conventions.

Downstream use: 5.20(c) "SeedOutput fails at large u ⇒ periods of twists of E bounded ⇒ finitely many classes ⇒ Ш_loc(W/ℚ) finite for W framed on E", 6 clauses: SeedOutput → 1.3(d); twist, period, killed → EllipticCurveTorsorPoints §§3.6, 4.14; finitely many classes → its §4.17(c); frame → its §4.15(a); Ш_loc → its §4.16; approximation → EllipticCurveTorsorPointsPartIV §5.21.

Downstream use: 5.20(d) "(H2) ⇒ `WeierstrassCurve.sha` of W over ℚ finite", 3 clauses: (H2) → 1.3(d) quantified over E; (LE) → 5.20(b) with EllipticCurveTorsorPoints §4.17(d); Tau Ceti's Ш → `WeierstrassCurve.sha` through EllipticCurveTorsorPoints §4.16(g).

Filed text: 21 sections and the preamble compared by the first round, and §§5–8, 11, 13, 14, 16, 17 and 20 with the end goal again this round against the repaired passages (board issue 42647); departures: none. 2.7(a) is back at the filed generality; the letters s and κ and the dropped "ρ_p" are rewordings; the Summary opens with the filed end goal in its own words.

## Not verifiable

- The sentence of 5.20 that the only known route to (H2) passes through PressureLawsAndTaggedPackets §5.4: it is the filed status; I read Statement.lean and Spec/Main.lean, not the chain through Initial/Launch.lean.
- The ids of the ten roadmaps of the family are those their filed texts and triages give; no accepted design fixes them, and for LocalDifferentsThroughEmbeddingsPartIII I had no text this round.
- OAI26TSF was not reread this round; the closing section is unchanged and its locators were checked in the first round.
- Elaboration: not available in this lane.
- Automatic checks set aside as false positives: the ten citations listed as found nowhere are the ten roadmaps of the family, which exist as targets on the board.

## Source issues

- none

## For the human reviewers

- Ten of the thirteen supplier roadmaps exist only as board targets; none is in the merge order. The design cites section ids their designs have not fixed, and its needs lines name them without ids (C01).
- The headline is conditional on (H2); the README says (5.20, last paragraph) that the only known route to (H2) passes through a statement on zeros of zeta functions (PressureLawsAndTaggedPackets §5.4).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "65f9a36d8509dea3a88516eca373b0116d035bce", "job": "REV-DESIGN-EllipticCurveTorsorPointsPartV~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->

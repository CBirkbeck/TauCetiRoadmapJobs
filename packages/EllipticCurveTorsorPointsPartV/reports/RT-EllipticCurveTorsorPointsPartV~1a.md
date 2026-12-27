<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47711#issuecomment-8118525053 -->
Red team round 1 pass a (claude) of 4b89702

Verdict: needs_changes

**Source independence:** 24 passages compared with 2 sources (12 definitions and docstrings of the library's Arena, Switches, Stage and Assembly files; the 12 items of the closing comparison against OAI26TSF §2.9), none shared beyond single standard words; largest share OAI26lib, 20 of 21 locator passages (the locator line of every section, against the one closing section for OAI26TSF); contents compared with OAI26lib: Layers 1–5 are the README's own grouping, but sections 1.1–5.20 correspond one to one, in order, to the library's files (Jets/Arena, Switches, Spec/Starter … Spec/Main), an order the needs lines force and the filed text fixes; reported to the human reviewers.

**Research link:** 5.20 reduces the finiteness of Ш(W/ℚ) for elliptic curves over ℚ to the hypothesis (H2); it is the elliptic case over ℚ of the step of OpenAI (2026), Proposition 2.24 and §30, whose general reduction TateShafarevichFiniteness states. Rests on the README's Summary and on OAI26TSF §§2.9 and 30, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: both sources are OpenAI's unrefereed collection (openai/math, preprint and Lean library, 2026), which carries arenas, switches, Wide and reduceToSeed. Field: number theory, the Tate–Shafarevich group. No source author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) 3.12(b) is proved from EllipticCurveEnvironmentsPartIII 1.1(e), a roadmap this one may not consume: it is in no merge order and its design is not accepted

   An implementer who follows the needs line of 3.12 arrives at a supplier that is not there. The route of 3.12(b) (line 387) is one sentence: a nonzero point of E[n] has ρ_e = 1 when |n|_e = 1, "by EllipticCurveEnvironmentsPartIII §1.1(e)". The merge order (`merge-order/ORDER.txt`) has EllipticCurveEnvironments at line 93 and EllipticCurveEnvironmentsPartII at line 173 and no line for EllipticCurveEnvironmentsPartIII; that roadmap is not on main and is no open pull request; on the board it has a filed text and a design whose third review asked for changes (`packages/EllipticCurveEnvironmentsPartIII/reports/`, last entry "needs_changes"). The clause I could read (its design, 1.1(e)) says what 3.12(b) uses, but it is the last step of a chain there, (a)–(d) on the local parameter t = x/y resting on that design's own 1.1a, so nothing short can be quoted in its place. What hangs on it here: 3.12(b), hence 3.12(d) (the order l^(n₀) of red_e(x)), hence the avoidance clause of 3.13, the pole of 3.15(d), the first Check of 4.17, and so 5.20(a)–(d). The dependency check does not see the edge, the supplier being in no order.

   The smallest repair that leaves no supplier outside the order: state the clause in 3.12 as this roadmap's own statement, in the generality the supplier's design gives it (for an integral short model and a pad e at any prime: if ρ_e(P) < 1 and p ∤ n then ρ_e(nP) = ρ_e(P); hence a nonzero P ∈ E[n] has ρ_e(P) = 1), with its route from EllipticCurveEnvironmentsPartII 2.7 written out, and one sentence saying that it belongs with Layer 1 of EllipticCurveEnvironmentsPartIII, as 1.3(a), 3.8–3.10 and 2.5 already do for their owners; then drop EllipticCurveEnvironmentsPartIII from the needs line of 3.12, the Dependencies of Layer 3, the Conventions table and the supplier contracts. Tested on the instances of the README: at p = 3 and n = 3 for y² = x³ + x the hypothesis p ∤ n fails and ρ_e(P) = 3^(−1/8) (first Check of 3.12), so the statement must keep p ∤ n; at a good prime and n = D it gives the uniqueness of stamps (first Check of 4.17). The alternative, to leave the citation and hold the package until that roadmap's design is accepted and it enters the order before this one, is for the board, not for a repair of this text.

**Summary.** One finding (R01, P2): the route of 3.12(b), and through it 3.13, 3.15(d) and both headlines, rests on a clause of EllipticCurveEnvironmentsPartIII, a roadmap that is in no merge order and has no accepted design. Everything else I could compute or open holds: the routes of all twenty sections were recomputed, 106 supplier citations were opened, and the definitions were read against the source library's files. Five small corrections and three format notes, none blocking.

## C01 — The convention on statuses says that every theorem marked T1 other than 5.20(c)–(d) restates a declaration the collection's library proves; two stated items are not in the files named

A reader who opens the locators to find the formal counterpart will not find it for: the bijection of VPlace(K, p) with the primes of O_K above p and the class size e_𝔭·f_𝔭 in 1.3(a) (the file of the locator, SF/Op/VPlace.lean, has the quotient, mk, the weight as a fraction of ring maps, weight_pos, sum_weight_mul and sum_weight only; OAI26lib, VPlace.lean lines 16–58 of the extraction); 2.5 for every d and every finite abelian Γ (Sp/Cube.lean states scale_bounds for the d and Γ of a parameter). Both are true (the first by the route written, from LocalDifferentsThroughEmbeddings 3.5(e) and 3.9(b); the second by the route of 2.5, which uses nothing of a parameter). In the Statuses bullet of the Conventions (line 54), add these to the exceptions as argued here, or say in 1.3 and 2.5 which part the library has.

## C02 — Seven passages say that statements "belong with" LocalDifferentsThroughEmbeddingsPartIII, a roadmap that has no text on main, in an open pull request or on the board

In 1.3(a), 3.8, 3.9, 3.10, 3.14(a), 4.19 and in Scope and ownership (lines 131, 278, 310, 339, 430, 582 and 690), the reader is pointed to an owner that cannot be opened: the board has no package of that name and the merge order no line. The statements themselves are stated and routed here, so nothing is unowned. Say that they are general statements on number fields inside ℂ, stated here, which a planned roadmap of that name would take over.

## C03 — The monotonicity of Often in the field, used in 4.19(e), is cited from EllipticCurveTorsorPointsPartIV 1.8(a), whose own route there is a citation of the same absent roadmap

EllipticCurveTorsorPointsPartIV 1.8(a) states the monotonicity with the hypotheses 4.19(e) needs (K ⊆ K′), so the citation holds; but its route there reads "the statements are cited" from LocalDifferentsThroughEmbeddingsPartIII 2.8(a). Since 4.19(a)–(b) already prove the counting statements on Often here, the monotonicity could be a third clause with its two-line route (the restriction from the ring maps K′ → ℂ_p to those of K has fibres of [K′ : K] elements, so the preimage of a set s for K has #s·[K′ : K] ≥ a·[K′ : ℚ] elements, and a pad restricting into the preimage restricts into s). This is offered, not required.

## C04 — The paragraph on (H2) cites ExistenceOfInitialSquares "its section 6.23", an id no text defines

In 5.20 (line 642). ExistenceOfInitialSquares has a filed text and a triage on the board and no design, so no section carries the id 6.23; the filed text of this roadmap (the section "§20", board issue 42647) names its §23. Write "the closing statement of ExistenceOfInitialSquares (its filed §23)" until that roadmap has ids.

## C05 — "The unit trinomial" of 3.8 is not a unit trinomial in Mathlib's sense

Mathlib's `Polynomial.IsUnitTrinomial` (Algebra/Polynomial/UnitTrinomial.lean) is a trinomial over ℤ whose three coefficients are units; X^n − wX − 1 has middle coefficient −w, a uniformiser in the application of 3.9. A reader who searches the library for the term finds the other notion (IrreducibilityCriteriaAndPrimeDivisors on main uses it in Mathlib's sense). The name is the filed one; add a row to the table "Words with other meanings": the unit trinomial (3.8), a trinomial whose roots are units, against Mathlib's `Polynomial.IsUnitTrinomial`.

## N01 — Needs lines that omit a section the text uses

4.18(b) uses "suitable" (2.4) and 4.18(c)–(d) the index set, levels and allowances of 1.1(a); 3.15 uses fee (3.11) in its route; neither needs line lists them. Checks use sections not on the needs line of their section and not marked as used by the Check only: EllipticCurveTorsorPoints 3.9 in 1.1, EllipticCurveTorsorPoints 3.10 in 2.4, 3.14 in 4.17; the Examples of Layer 1 use EllipticCurveEnvironmentsPartII 4.14(a). None creates a cycle.

## N02 — Six suppliers are cited on the needs lines by name and id without the section sign

The Conventions say so (line 46). When the roadmap is ported, each becomes `Name §id`, as the other three suppliers are written; "EllipticCurveTorsorPoints 3.9" beside this roadmap's own 3.9, 3.10, 3.11 and 3.13 is easy to misread.

## N03 — The definition of an inertial element is cited at LocalDifferentsThroughEmbeddings §3.8(b), statement 2

Statement 2 uses the notion; its definition is in that roadmap's Conventions (and RestrictionSpacesOfStationsPartIII §0.14, which it cites). In the Conventions, line 50.

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, parameters | D, P^B, X^(−50B), window of 2.6 | D = X^(100B) = X^(2·10^10) = P^B; 50B = 10^10; P^101 = 2^(10100t) ≤ 2^(10200t) ≤ 2^(10300t) = P^103 | holds | none |
| 1.1(b)–(c) arena, avoidance | z = 0; z of order 2, 6, 3; θ = 1 | δ_e(0) = 0 ≠ 1; orders of 2^k·z: 6, 3, 3, …; 2^k·z = ±z for order 3; θ = 1 meets both conditions | Checks true; read against Arena, Hot, Avoid, Follows, Light of the library | none |
| 1.2 switch, shifting | one marker; equal tags; additive χ with tag 0 | χ(a(m)) = sh(m) + action(σ)(Σβt) is forced; additive χ gives χ(0) = 0 | Checks true; matches Switch, Hit, CanShift | none |
| 1.3(a) places above p | ℚ(i) at 2, 3, 5 | classes 1, 1, 2; weights 1, 1, 1/2 + 1/2; Σ weights = 1 | holds; bijection with primes not in the library (C01) | C01 |
| 1.3(b)–(d) | ev = ∅; M = ∅; tags a′ = identity | [K : ℚ] ≥ 1 > 0; χ(m) free | holds; matches Realizes, Realizes.mono, Prepared, SeedOutput | none |
| 2.4 suitable sets | y² = x³ − x | 4a³ + 27b² = −4; good primes p ≥ 5; {2, 3, 5} suitable | holds | none |
| 2.5 scales | d = 3; ε = (1, …, 1); ε = 0 | 26 edges, scales in ±{1..7}; 2^d − 1; least nonzero digit gives an odd multiple of 2^(i₀) | holds | none |
| 2.6(b) | exponent of the hardness bound | log(2^d·P^(10B)) = X^10000·log 2 + 2·10^11·log X ≤ X^10100 | holds; matches Timing, Timing.input | none |
| 2.6(c) | t = 101, 102; Bertrand at ⌈e^P⌉ | 10200·(t + 1) ≤ 10300·t iff t ≥ 102; log(2e^P + 2) ≤ 2P for e^P ≥ 3 | holds | none |
| 2.7 | row count; b = 0; x = 0, y = 0 | d·n + 200Bt ≤ 6000100·X^10001 + 4·10^10·X ≤ X^200000; tag = horiz + b·Σε_i·o_i + y | holds | none |
| 3.8(c) | n = 2, w = 10; w = e − 1 | roots 10.099 > e; 2.1775 ≤ e | holds | none |
| 3.8(d) | ℂ_2, n = 2, w = 0; ℂ_5, n = 2, w = 1 | roots ±1 with |2| = 1/2; roots (1 ± √5)/2 with |√5| = 5^(−1/2) | both hypotheses needed | none |
| 3.8(e) | ℚ(i), S = {2, 5}; S = ∅ | w = 5(1 + i): 2^(−1/2) at 2, 1/5 at both places over 5; 2 + i: 1/5 and 1 | route by the Chinese remainder theorem recomputed: |e(w − x_𝔭)| ≤ rad² < rad | none |
| 3.9(a)–(b) | ℚ(i)/ℚ at 2 and 5; θ^n − 1 = 2 + i | diffLog(ℚ(i), 2) = log 2, at 5: 0; |2 + i| = 1/5 or 1 | holds; conjugation of stab by z keeps the index | none |
| 3.10(a) | ℚ(2^(1/3)) at 3 | (x − 1)³ − 2 Eisenstein; disc −108; c = log 3; batch exponent 1 + 2·3 = 7, diffLog (7/6)·log 3 ∈ (c, 2c] | holds | none |
| 3.11 | S = ∅; S = {2, 3}; k = 0 | b = 1, a = 3, residue 2 mod 9; b = 6, a = 48, a² = 2304, l = 7: #GL₂ = 2016 divides 48²·7 = 16128 (quotient 8); l = 2311 prime, v(v + 2) = 5340720 = 48·111265, #GL₂ = 28510953055200; fee(S, 2) = 8.436 | holds | none |
| 3.12(b) | y² = x³ + x at p = 3 = n | x² = −1 ± (2/3)√3, |x|_3 = 3^(1/4), ρ = 3^(−1/8) | p ∤ n needed; supplier of the route: R01 | R01 |
| 3.12(d) | l′ = 2; n₀ = 0; q = l | 2·(x + y) = 2P ∈ near(e); n₀ = 0 forces infinite order; q = l handled by exchanging | holds | none |
| 3.13 | T = ∅; Z = ∅; q = l | avoidance still at ramified q ∉ S; nothing asserted of b when Z = ∅; q = l lies in V ∪ {l, l′} | holds; matches pole of the library | none |
| 3.14 | σ = τ; composition of lifts | g(τ) = 1; g·above(τ) covers σ when g covers στ⁻¹ | holds | none |
| 3.15(d) | L = 256; empty family; trivial action | 2·L^(7/4) + L = 33024 ≤ 65536; nothing gives E[D] ⊆ E(K); centred only if ℚ(E[D]) = ℚ | route recomputed clause by clause against the fields of an arena; matches Source, Centered, Ready, Pole, Wide | none |
| 4.16(b)–(c) | P = 8/log 2; P^110 for P^111 at q = 2 | 4·P^110 ≤ (P^111 − 4)·log 2 once P·log 2 ≥ 8; (d + 1)·P^1011 ≤ 2·P^1111 ≤ P^2000 | holds | none |
| 4.16(d) | g(σ)·A − A; f = P(X^n − 1) | = H − g(σ)∗H = z(σ) − z(τ) with H = above(τ)⁻¹∗hor; f(σ⁻¹θ) = P(g(σ)y) = g(σ)x | holds | none |
| 4.17(b)–(c) | σ = 1; two stamps at a good prime | s_i = μ_i − action(σ)⁻¹ν_i; action(σ)(−Σβs) + action(σ)(Σβμ) = Σβν | holds | none |
| 4.18(d) | exponents of X | 12000400 − 4·10^10 = −39987999600 ≤ −2·10^10; 4/D ≤ X^(−10^10); d²·P²/D² ≤ d²/D ≤ 1; 2(1 + X^20.5) ≤ X^22 | holds; a twist of period 0 is excluded by period ≥ 1 | none |
| 4.19(a)–(c) | n = 4, sets of 3 and 2; ℚ(i) at 5 | intersection ≥ 1 = (b − a)·n; one branch of two; X^(−40) − X^(−10000) ≥ X^(−40)/2 | holds | none |
| 4.19(d)–(e) | n = 0; job with edge ε | stamp 0 of (0·T, 0); Σε_i·P_i − scale(j)·ctr = Σε_i·(P_i − 2^i·ctr) | holds | none |
| 5.20(a)–(d) | N = 4; one switch for both ℓ; curve y² = x³ − x | periods < N divide N!; β of 2.7(b) does not depend on ℓ; route of (c) followed hypothesis by hypothesis | holds; (a), (b) match realize and reduceToSeed | none |

## Supplier citations

EllipticCurveTorsorPoints, EllipticCurveTorsorPointsPartIV and EllipticCurveEnvironmentsPartII were read in their accepted designs on the board, LocalDifferentsThroughEmbeddings and its Part II in their packages on the board (the first also at its open head), EllipticCurveEnvironments and the two PressureLawsAndTaggedPackets roadmaps at their open heads.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | EllipticCurveTorsorPoints 1.1 | yes (accepted design on the board) | yes | (a) parameter and scales, (b) limits, (c) horiz, edges, tags |
| 1.1 | EllipticCurveTorsorPoints 2.2 | yes (accepted design on the board) | yes | E(K), algebraic points, (a) number field of an algebraic point |
| 1.1 | EllipticCurveEnvironments §1.1 | yes (open head) | yes | (b) G_n ≅ (ℤ/n)², (c) a point of order exactly n |
| 1.1 | EllipticCurveEnvironments §4.11 | yes (open head) | yes | (b) good primes, (c) metrized theta models with δ_w, (d) δ_w(0) = 0 |
| 1.1 | LocalDifferentsThroughEmbeddings 1.1 | yes (open head and package on the board) | yes | (e) fixing composita and generated fields |
| 1.1 | LocalDifferentsThroughEmbeddings 1.2 | yes (open head and package on the board) | yes | (a) number fields, alg; (b) restrictions onto ring maps; (c) index; (e) hull |
| 1.1 | LocalDifferentsThroughEmbeddings 2.3 | yes (open head and package on the board) | yes | pads, (a) padQ, padAlg; (d) the isometry fixing K |
| 1.1 | LocalDifferentsThroughEmbeddings 3.8 | yes (open head and package on the board) | yes | (c) diffLog ≥ 0, cofiniteness of Unram, R_K as a sum; (g) the class holds; inertial elements are defined in its Conventions (N03) |
| 1.1 | PressureLawsAndTaggedPackets (Conventions) | yes (open head) | yes | R_K, Arch K, finite places as ring maps K → ℂ_p |
| 1.1 | PressureLawsAndTaggedPacketsPartIII (Conventions) | yes (open head) | yes | Unram, diffLog |
| 1.2 | EllipticCurveTorsorPoints 2.2 | yes (accepted design on the board) | yes | E(K), algebraic points, (a) number field of an algebraic point |
| 1.2 | EllipticCurveTorsorPoints 2.4 | yes (accepted design on the board) | yes | (a) cofinitely many good primes; (b) quadratic, invariant under AutC and torsion, bounds for sums |
| 1.2 | EllipticCurveEnvironments §4.11 | yes (open head) | yes | (b) good primes, (c) metrized theta models with δ_w, (d) δ_w(0) = 0 |
| 1.2 | LocalDifferentsThroughEmbeddings 2.3 | yes (open head and package on the board) | yes | pads, (a) padQ, padAlg; (d) the isometry fixing K |
| 1.3 | EllipticCurveTorsorPoints 1.1 | yes (accepted design on the board) | yes | (a) parameter and scales, (b) limits, (c) horiz, edges, tags |
| 1.3 | LocalDifferentsThroughEmbeddings 3.5 | yes (open head and package on the board) | yes | (d) integrality; (e) n_𝔭 ring maps induce 𝔭 |
| 1.3 | LocalDifferentsThroughEmbeddings 3.9 | yes (open head and package on the board) | yes | (a) the centre, (b) equal centres iff equal absolute values |
| 1.3 | PressureLawsAndTaggedPackets (Conventions) | yes (open head) | yes | R_K, Arch K, finite places as ring maps K → ℂ_p |
| 2.4 | EllipticCurveTorsorPoints 2.4 | yes (accepted design on the board) | yes | (a) cofinitely many good primes; (b) quadratic, invariant under AutC and torsion, bounds for sums |
| 2.4 | EllipticCurveTorsorPoints 3.9 | yes (accepted design on the board) | yes | (a) ℚ(E[m]) ⊆ K iff G_m ⊆ E(K); (b) Galois, degree divides #GL₂(ℤ/m) |
| 2.4 | EllipticCurveEnvironments §4.11 | yes (open head) | yes | (b) good primes, (c) metrized theta models with δ_w, (d) δ_w(0) = 0 |
| 2.4 | LocalDifferentsThroughEmbeddings 1.2 | yes (open head and package on the board) | yes | (a) number fields, alg; (b) restrictions onto ring maps; (c) index; (e) hull |
| 2.4 | LocalDifferentsThroughEmbeddings 3.8 | yes (open head and package on the board) | yes | (c) diffLog ≥ 0, cofiniteness of Unram, R_K as a sum; (g) the class holds; inertial elements are defined in its Conventions (N03) |
| 2.5 | EllipticCurveTorsorPoints 1.1 | yes (accepted design on the board) | yes | (a) parameter and scales, (b) limits, (c) horiz, edges, tags |
| 2.6 | EllipticCurveTorsorPoints 1.1 | yes (accepted design on the board) | yes | (a) parameter and scales, (b) limits, (c) horiz, edges, tags |
| 2.6 | EllipticCurveTorsorPoints 3.6 | yes (accepted design on the board) | yes | (a) twists, killed, hard; (b) dependence on g|_K, centres and their transport, ctr(e) ∈ T(padQ e) |
| 2.6 | EllipticCurveTorsorPoints 3.13 | yes (accepted design on the board) | yes | (a) Input, (b) Fine, (c) Often, (d) Approx; hypotheses of (d) are those 4.18(b) supplies |
| 2.6 | EllipticCurveTorsorPoints 4.14 | yes (accepted design on the board) | yes | (b) period ≥ 1 and hardness, (d) a twist of the class killed by m, (e) scaling |
| 2.7 | EllipticCurveTorsorPoints 1.1 | yes (accepted design on the board) | yes | (a) parameter and scales, (b) limits, (c) horiz, edges, tags |
| 3.8 | LocalDifferentsThroughEmbeddings 1.2 | yes (open head and package on the board) | yes | (a) number fields, alg; (b) restrictions onto ring maps; (c) index; (e) hull |
| 3.8 | LocalDifferentsThroughEmbeddings 3.5 | yes (open head and package on the board) | yes | (d) integrality; (e) n_𝔭 ring maps induce 𝔭 |
| 3.8 | LocalDifferentsThroughEmbeddings 3.9 | yes (open head and package on the board) | yes | (a) the centre, (b) equal centres iff equal absolute values |
| 3.8 | LocalDifferentsThroughEmbeddingsPartII 1.2 | yes (package on the board) | yes | stab, Orbit, idx, rad; (a), (b), (b′)(i), (f), (h), (i), (k) as used |
| 3.9 | LocalDifferentsThroughEmbeddings 1.2 | yes (open head and package on the board) | yes | (a) number fields, alg; (b) restrictions onto ring maps; (c) index; (e) hull |
| 3.9 | LocalDifferentsThroughEmbeddings 2.3 | yes (open head and package on the board) | yes | pads, (a) padQ, padAlg; (d) the isometry fixing K |
| 3.9 | LocalDifferentsThroughEmbeddings 2.4 | yes (open head and package on the board) | yes | (b) ur e, inertia e, inertia fixes padQ e |
| 3.9 | LocalDifferentsThroughEmbeddingsPartII 1.1 | yes (package on the board) | yes | laws 2, 3, 4, 8, 9, 10 of (a); the consequences (c) |
| 3.9 | LocalDifferentsThroughEmbeddingsPartII 1.2 | yes (package on the board) | yes | stab, Orbit, idx, rad; (a), (b), (b′)(i), (f), (h), (i), (k) as used |
| 3.9 | LocalDifferentsThroughEmbeddingsPartII 1.3 | yes (package on the board) | yes | the class of laws holds |
| 3.10 | LocalDifferentsThroughEmbeddings 1.1 | yes (open head and package on the board) | yes | (e) fixing composita and generated fields |
| 3.10 | LocalDifferentsThroughEmbeddings 1.2 | yes (open head and package on the board) | yes | (a) number fields, alg; (b) restrictions onto ring maps; (c) index; (e) hull |
| 3.10 | LocalDifferentsThroughEmbeddingsPartII 1.1 | yes (package on the board) | yes | laws 2, 3, 4, 8, 9, 10 of (a); the consequences (c) |
| 3.10 | LocalDifferentsThroughEmbeddingsPartII 1.2 | yes (package on the board) | yes | stab, Orbit, idx, rad; (a), (b), (b′)(i), (f), (h), (i), (k) as used |
| 3.10 | LocalDifferentsThroughEmbeddingsPartII 1.3 | yes (package on the board) | yes | the class of laws holds |
| 3.11 | EllipticCurveTorsorPoints 3.9 | yes (accepted design on the board) | yes | (a) ℚ(E[m]) ⊆ K iff G_m ⊆ E(K); (b) Galois, degree divides #GL₂(ℤ/m) |
| 3.11 | EllipticCurveTorsorPoints 3.11 | yes (accepted design on the board) | yes | (b) the bound of diffLog(ℚ(E[m^k]), p) for p ∤ m |
| 3.12 | EllipticCurveEnvironmentsPartII 2.7 | yes (accepted design on the board) | yes | (a) ρ_w, evenness, ρ = 0 only at 0; (b) ultrametric law, ρ < 1 iff |x| > 1 |
| 3.12 | EllipticCurveEnvironmentsPartIII 1.1 | only in a design under review, in no merge order | yes | (e) as used; the supplier may not be consumed: R01 |
| 3.12 | EllipticCurveTorsorPoints 2.2 | yes (accepted design on the board) | yes | E(K), algebraic points, (a) number field of an algebraic point |
| 3.12 | EllipticCurveTorsorPoints 2.3 | yes (accepted design on the board) | yes | (e) ρ_(w·g)(P) = ρ_w(g·P), Over K, and the last clause for pads with |g(x(P))|_(w′) = |x(P)|_w |
| 3.12 | LocalDifferentsThroughEmbeddings 1.2 | yes (open head and package on the board) | yes | (a) number fields, alg; (b) restrictions onto ring maps; (c) index; (e) hull |
| 3.13 | EllipticCurveTorsorPoints 3.9 | yes (accepted design on the board) | yes | (a) ℚ(E[m]) ⊆ K iff G_m ⊆ E(K); (b) Galois, degree divides #GL₂(ℤ/m) |
| 3.13 | EllipticCurveTorsorPoints 3.10 | yes (accepted design on the board) | yes | (c) ℚ(E[m]) unramified at good p ∤ m |
| 3.13 | EllipticCurveEnvironments §1.1 | yes (open head) | yes | (b) G_n ≅ (ℤ/n)², (c) a point of order exactly n |
| 3.13 | EllipticCurveEnvironmentsPartII 4.14 | yes (accepted design on the board) | yes | (a) δ even; (c) δ = ρ at a place over a good prime |
| 3.13 | LocalDifferentsThroughEmbeddings 3.8 | yes (open head and package on the board) | yes | (c) diffLog ≥ 0, cofiniteness of Unram, R_K as a sum; (g) the class holds; inertial elements are defined in its Conventions (N03) |
| 3.13 | LocalDifferentsThroughEmbeddingsPartII 1.1 | yes (package on the board) | yes | laws 2, 3, 4, 8, 9, 10 of (a); the consequences (c) |
| 3.13 | LocalDifferentsThroughEmbeddingsPartII 1.2 | yes (package on the board) | yes | stab, Orbit, idx, rad; (a), (b), (b′)(i), (f), (h), (i), (k) as used |
| 3.13 | LocalDifferentsThroughEmbeddingsPartII 1.3 | yes (package on the board) | yes | the class of laws holds |
| 3.14 | EllipticCurveTorsorPoints 2.2 | yes (accepted design on the board) | yes | E(K), algebraic points, (a) number field of an algebraic point |
| 3.14 | EllipticCurveTorsorPoints 3.9 | yes (accepted design on the board) | yes | (a) ℚ(E[m]) ⊆ K iff G_m ⊆ E(K); (b) Galois, degree divides #GL₂(ℤ/m) |
| 3.14 | EllipticCurveTorsorPoints 3.10 | yes (accepted design on the board) | yes | (c) ℚ(E[m]) unramified at good p ∤ m |
| 3.14 | EllipticCurveEnvironments §4.11 | yes (open head) | yes | (b) good primes, (c) metrized theta models with δ_w, (d) δ_w(0) = 0 |
| 3.14 | LocalDifferentsThroughEmbeddings 1.2 | yes (open head and package on the board) | yes | (a) number fields, alg; (b) restrictions onto ring maps; (c) index; (e) hull |
| 3.14 | LocalDifferentsThroughEmbeddings 2.4 | yes (open head and package on the board) | yes | (b) ur e, inertia e, inertia fixes padQ e |
| 3.14 | LocalDifferentsThroughEmbeddings 3.5 | yes (open head and package on the board) | yes | (d) integrality; (e) n_𝔭 ring maps induce 𝔭 |
| 3.14 | LocalDifferentsThroughEmbeddings 3.8 | yes (open head and package on the board) | yes | (c) diffLog ≥ 0, cofiniteness of Unram, R_K as a sum; (g) the class holds; inertial elements are defined in its Conventions (N03) |
| 3.14 | LocalDifferentsThroughEmbeddingsPartII 1.1 | yes (package on the board) | yes | laws 2, 3, 4, 8, 9, 10 of (a); the consequences (c) |
| 3.14 | LocalDifferentsThroughEmbeddingsPartII 1.2 | yes (package on the board) | yes | stab, Orbit, idx, rad; (a), (b), (b′)(i), (f), (h), (i), (k) as used |
| 3.14 | LocalDifferentsThroughEmbeddingsPartII 1.3 | yes (package on the board) | yes | the class of laws holds |
| 3.15 | EllipticCurveTorsorPoints 1.1 | yes (accepted design on the board) | yes | (a) parameter and scales, (b) limits, (c) horiz, edges, tags |
| 3.15 | EllipticCurveTorsorPoints 3.9 | yes (accepted design on the board) | yes | (a) ℚ(E[m]) ⊆ K iff G_m ⊆ E(K); (b) Galois, degree divides #GL₂(ℤ/m) |
| 3.15 | EllipticCurveTorsorPoints 3.13 | yes (accepted design on the board) | yes | (a) Input, (b) Fine, (c) Often, (d) Approx; hypotheses of (d) are those 4.18(b) supplies |
| 3.15 | EllipticCurveEnvironments §1.1 | yes (open head) | yes | (b) G_n ≅ (ℤ/n)², (c) a point of order exactly n |
| 3.15 | LocalDifferentsThroughEmbeddings 1.2 | yes (open head and package on the board) | yes | (a) number fields, alg; (b) restrictions onto ring maps; (c) index; (e) hull |
| 3.15 | LocalDifferentsThroughEmbeddings 3.8 | yes (open head and package on the board) | yes | (c) diffLog ≥ 0, cofiniteness of Unram, R_K as a sum; (g) the class holds; inertial elements are defined in its Conventions (N03) |
| 3.15 | LocalDifferentsThroughEmbeddingsPartII 1.1 | yes (package on the board) | yes | laws 2, 3, 4, 8, 9, 10 of (a); the consequences (c) |
| 3.15 | LocalDifferentsThroughEmbeddingsPartII 1.3 | yes (package on the board) | yes | the class of laws holds |
| 4.16 | EllipticCurveTorsorPoints 3.6 | yes (accepted design on the board) | yes | (a) twists, killed, hard; (b) dependence on g|_K, centres and their transport, ctr(e) ∈ T(padQ e) |
| 4.16 | LocalDifferentsThroughEmbeddings 1.2 | yes (open head and package on the board) | yes | (a) number fields, alg; (b) restrictions onto ring maps; (c) index; (e) hull |
| 4.16 | LocalDifferentsThroughEmbeddings 2.4 | yes (open head and package on the board) | yes | (b) ur e, inertia e, inertia fixes padQ e |
| 4.16 | LocalDifferentsThroughEmbeddings 3.8 | yes (open head and package on the board) | yes | (c) diffLog ≥ 0, cofiniteness of Unram, R_K as a sum; (g) the class holds; inertial elements are defined in its Conventions (N03) |
| 4.16 | LocalDifferentsThroughEmbeddingsPartII 1.1 | yes (package on the board) | yes | laws 2, 3, 4, 8, 9, 10 of (a); the consequences (c) |
| 4.16 | LocalDifferentsThroughEmbeddingsPartII 1.2 | yes (package on the board) | yes | stab, Orbit, idx, rad; (a), (b), (b′)(i), (f), (h), (i), (k) as used |
| 4.16 | LocalDifferentsThroughEmbeddingsPartII 1.3 | yes (package on the board) | yes | the class of laws holds |
| 4.17 | EllipticCurveTorsorPoints 2.3 | yes (accepted design on the board) | yes | (e) ρ_(w·g)(P) = ρ_w(g·P), Over K, and the last clause for pads with |g(x(P))|_(w′) = |x(P)|_w |
| 4.17 | EllipticCurveTorsorPoints 3.6 | yes (accepted design on the board) | yes | (a) twists, killed, hard; (b) dependence on g|_K, centres and their transport, ctr(e) ∈ T(padQ e) |
| 4.17 | EllipticCurveEnvironmentsPartII 4.14 | yes (accepted design on the board) | yes | (a) δ even; (c) δ = ρ at a place over a good prime |
| 4.18 | EllipticCurveTorsorPoints 2.4 | yes (accepted design on the board) | yes | (a) cofinitely many good primes; (b) quadratic, invariant under AutC and torsion, bounds for sums |
| 4.18 | EllipticCurveTorsorPoints 3.6 | yes (accepted design on the board) | yes | (a) twists, killed, hard; (b) dependence on g|_K, centres and their transport, ctr(e) ∈ T(padQ e) |
| 4.18 | EllipticCurveTorsorPoints 3.7 | yes (accepted design on the board) | yes | (c) finite orbits of algebraic points |
| 4.18 | EllipticCurveTorsorPoints 3.13 | yes (accepted design on the board) | yes | (a) Input, (b) Fine, (c) Often, (d) Approx; hypotheses of (d) are those 4.18(b) supplies |
| 4.18 | EllipticCurveTorsorPoints 4.14 | yes (accepted design on the board) | yes | (b) period ≥ 1 and hardness, (d) a twist of the class killed by m, (e) scaling |
| 4.18 | EllipticCurveTorsorPointsPartIV 5.21 | yes (accepted design on the board) | yes | the approximation property of Part I 3.13(d), same hypotheses |
| 4.19 | EllipticCurveTorsorPoints 2.3 | yes (accepted design on the board) | yes | (e) ρ_(w·g)(P) = ρ_w(g·P), Over K, and the last clause for pads with |g(x(P))|_(w′) = |x(P)|_w |
| 4.19 | EllipticCurveTorsorPoints 3.6 | yes (accepted design on the board) | yes | (a) twists, killed, hard; (b) dependence on g|_K, centres and their transport, ctr(e) ∈ T(padQ e) |
| 4.19 | EllipticCurveTorsorPoints 3.13 | yes (accepted design on the board) | yes | (a) Input, (b) Fine, (c) Often, (d) Approx; hypotheses of (d) are those 4.18(b) supplies |
| 4.19 | EllipticCurveTorsorPoints 4.14 | yes (accepted design on the board) | yes | (b) period ≥ 1 and hardness, (d) a twist of the class killed by m, (e) scaling |
| 4.19 | EllipticCurveTorsorPointsPartIV 1.8 | yes (accepted design on the board) | yes | (a) monotonicity in the field; its own route cites a roadmap that has no text: C03 |
| 4.19 | LocalDifferentsThroughEmbeddings 2.3 | yes (open head and package on the board) | yes | pads, (a) padQ, padAlg; (d) the isometry fixing K |
| 5.20 | EllipticCurveTorsorPoints 3.13 | yes (accepted design on the board) | yes | (a) Input, (b) Fine, (c) Often, (d) Approx; hypotheses of (d) are those 4.18(b) supplies |
| 5.20 | EllipticCurveTorsorPoints 4.14 | yes (accepted design on the board) | yes | (b) period ≥ 1 and hardness, (d) a twist of the class killed by m, (e) scaling |
| 5.20 | EllipticCurveTorsorPoints 4.15 | yes (accepted design on the board) | yes | (a) frames, (b) existence |
| 5.20 | EllipticCurveTorsorPoints 4.16 | yes (accepted design on the board) | yes | (LE), (d) injection of Ш_loc into classes of twists, (g) Tau Ceti’s sha |
| 5.20 | EllipticCurveTorsorPoints 4.17 | yes (accepted design on the board) | yes | (c) finitely many classes killed by m, (d) reduction to unbounded periods |
| 5.20 | EllipticCurveTorsorPointsPartIV 5.21 | yes (accepted design on the board) | yes | the approximation property of Part I 3.13(d), same hypotheses |

## Checks of the direction and of the sections

The dependency check printed `depcheck: 177 roadmaps, 1053 edges, 0 problem(s)`: no UPWARD and no CYCLE line. It is silent on EllipticCurveEnvironmentsPartIII because that roadmap is in no order (R01). The section check said that it read the citations of EllipticCurveEnvironments against the head 597216f of the open pull request that adds it, and printed `sections: 0 finding(s) against cde074ff3b10 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. It does not resolve the citations written without the section sign (N02); I read those by hand (the table above).

Ownership against open work: `SeedOutput`, `VPlace`, arenas and switches in this sense occur in no roadmap on main, at no open head and in no other package I could read; "unit trinomial" occurs on main in Mathlib's sense only (C05). The second-copy and dropped-id lists for this roadmap are empty.

## Verified sound

- Declarations read: `Suggested.lean` has no declaration; its one `#check` pins `WeierstrassCurve.sha`, which exists at the pin (TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/NumberField.lean, on `AddSubgroup (H1 (AbsoluteGaloisGroup K) W.PointCoeff)`, places finite and infinite). No `set_option`, no `lemma`, no sorry'd data, one import of the Tau Ceti module it uses. No Lean was elaborated in this pass.
- Headline theorems (four: 3.15(d), 5.20(a), 5.20(b)–(c), 5.20(d)): none is statable at the pins, and the module docstring names each with the carriers it lacks. I confirmed that metrized theta models, places of ℂ, local differents at a pad, arenas and `SeedOutput` are in neither pinned library. No padding.
- Targets read: 20 sections with all their clauses, every route recomputed (the table of the adversarial pass); 53 Checks evaluated, none false, none vacuous.
- Locators verified: 8 into OAI26TSF (§2 on printed p. 16; §2.9 and Lemma 2.18 on p. 37; Definitions 2.19–2.23 on pp. 38–40; Proposition 2.24 and (2.4) on p. 40; the constants of p. 38; §30 on p. 599), all correct; 14 files of OAI26lib opened at the paths the locators give (Jets/Arena, Switches, Op/VPlace, Spec/Starter, Cube, Timing, Fresh, Pole, Stage, Catalog, Events, Main; Assembly/Top; Statement) and the declarations named found there with the statements the README gives; the seven class arguments of Assembly.impossible counted.
- Sibling citations checked: 106 on the needs lines (table above), and in prose TateShafarevichFiniteness §§2.1(iii) and 3.1(b), HeightsRationalPointsAndObstructions §1.18, EllipticCurves §4.2, PressureLawsAndTaggedPackets §§5.4 and 5.8, PressureLawsAndTaggedPacketsPartIII §3.6(d′), all present and saying what is said of them.
- Mathlib names: 9 statement-bearing declarations opened at the pin (`Nat.exists_prime_lt_and_le_two_mul_eventually` with n ≥ 512, `Nat.forall_exists_prime_gt_and_modEq`, `Nat.exists_infinite_primes`, `Matrix.card_GL_field`, `IsDedekindDomain.exists_forall_sub_mem_ideal`, `NumberField.Embeddings.card`, `IsGalois.card_aut_eq_finrank`, `PadicComplex`, `Polynomial.IsUnitTrinomial`); `WeierstrassCurve.Affine.Point.reduction` sends the point at infinity and the affine points with v(x) > 1 to (0 : 1 : 0), as the comparison of 3.12 says.
- Policy: the pull request changes only the package folder; no addition to a supplier (none declared, none needed apart from R01); no pull-request number, process word or machine path in the README or the Lean file; every target has a locator.
- Filed text: 21 sections compared; departures: none. The statements filed as cited from LocalDifferentsThroughEmbeddingsPartIII §§8–12 and AbelianTorsorPointsPartVI §7 (filed §§3(a), 5, 8–10, 14(a), 19(a)–(b), board issue 42647) are stated here with routes, those roadmaps being in no merge order; the filed citations of AbelianTorsorPointsPartV §1 and of Part III §11(e) follow their content to EllipticCurveTorsorPoints 1.1 and 2.3(e), which state it; statuses are carried ((b) given (H1), (H2) and the instance of the class of place data). 5.20(c)–(d), the routes of 3.8(e) and 1.3(a), and the Checks are additions; I found them true.

## Not verifiable

- EllipticCurveEnvironmentsPartIII 1.1(e) at an accepted version: there is none (R01); I read the clause in the design under review only.
- The three suppliers read in their designs (EllipticCurveTorsorPoints, EllipticCurveTorsorPointsPartIV, EllipticCurveEnvironmentsPartII) may differ at their package heads, which this checkout does not carry; the ids and clauses cited exist in the designs.
- The proofs inside the collection's library were not built or read line by line; I compared statements, and recomputed the README's routes independently.
- Whether `Suggested.lean` elaborates was not rerun here; the recorded elaboration printed the type of `WeierstrassCurve.sha`.
- ExistenceOfInitialSquares has no text beyond its filed one, so what the paragraph on (H2) says of its closing statement could not be opened (C04).

## Questions for the author

- EllipticCurveTorsorPointsPartIV 5.21, on which 4.18(b) and 5.20(c)–(d) rest, cites LocalDifferentsThroughEmbeddingsPartIII and EllipticCurveTorsorPointsPartIII in its own routes, neither of which is in a merge order. That is a matter for that roadmap; is this part meant to be ported before it is settled?

## Source issues

- none

Source independence: 24 passages compared with 2 sources (12 definitions and docstrings of the library's Arena, Switches, Stage and Assembly files; the 12 items of the closing comparison against OAI26TSF §2.9), none shared beyond single standard words; largest share OAI26lib, 20 of 21 locator passages (the locator line of every section, against the one closing section for OAI26TSF); contents compared with OAI26lib: Layers 1–5 are the README's own grouping, but sections 1.1–5.20 correspond one to one, in order, to the library's files (Jets/Arena, Switches, Spec/Starter … Spec/Main), an order the needs lines force and the filed text fixes; reported to the human reviewers.

Research link: 5.20 reduces the finiteness of Ш(W/ℚ) for elliptic curves over ℚ to the hypothesis (H2); it is the elliptic case over ℚ of the step of OpenAI (2026), Proposition 2.24 and §30, whose general reduction TateShafarevichFiniteness states. Rests on the README's Summary and on OAI26TSF §§2.9 and 30, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: both sources are OpenAI's unrefereed collection (openai/math, preprint and Lean library, 2026), which carries arenas, switches, Wide and reduceToSeed. Field: number theory, the Tate–Shafarevich group. No source author matches the pull request's author.

## For the human reviewers

- Each of the sections 1.1–5.20 restates one or two files of the Apache-2.0 library openai/math (lean/OAI/NumberTheory/ShaFiniteness, commit 25d68c0) and keeps its names for the objects; `Suggested.lean` has no declaration, so no Lean is adapted.
- Both sources are machine-written and unrefereed (README, Conventions, "Sources"); the scope rests on the maintainers' decision alone, and 5.20(c)–(d) are argued in the README, not in the library.
- The lowest rung is far above the pins: nine supplier roadmaps, none on main, five of them with no text in the roadmap repository yet.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4b89702de8d680b0f047bb26c767e7ab4940f451", "job": "RT-EllipticCurveTorsorPointsPartV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->

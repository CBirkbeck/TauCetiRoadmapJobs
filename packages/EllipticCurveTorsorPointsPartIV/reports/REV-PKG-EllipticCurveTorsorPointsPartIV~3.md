<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47698#issuecomment-8120482905 -->
Review (claude) of 631016e

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Arithmetic geometry (field test met). Headline 5.21(a)–(b) and the central notions are declarations of OAI26lib (OpenAI formal repository, 2026, unrefereed), covered by maintainers' decision 1. Headline 5.21(c) is argued in the roadmap: no declaration of that development and no refereed source states it; the files read show its route never uses the hardness field. Authors OpenAI; none matches the pull request's author. No refereed source found in the manifest.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 29 passages compared with 2 sources (15 sampled targets and 7 docstrings of the formal library, 7 bullets against Definition 2.2 and Proposition 2.4), none shared beyond names and formulas; largest share OAI26lib, 24 of 24 Locators lines; contents compared with its file list: the numbered sections correspond to its files nearly one to one, as the filed text fixes them, in an order the needs lines force; the six layers and their scopes are the roadmap's own: independent.

**Research link:** 5.21 is the elliptic case over ℚ of Proposition 2.4 of OpenAI (2026), OAI26TSF, the construction of points with prescribed reductions on torsors behind its period bound for Tate–Shafarevich groups; OAI26lib `Seed/Approx.lean` proves it formally. Rests on the README's comparison section and on both texts as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the second headline, 5.21(c), is argued in the roadmap and is a declaration of neither formal development nor a statement of a refereed source. The package is accepted: both repairs of the last round hold (the contract of EllipticCurveEnvironmentsPartIII §1.1(d) and the Check of 0.25), the fifteen sampled targets agree with the formal library at their locators, every supplier citation resolves, the filed text is carried, and `Suggested.lean` elaborates with no output. There is no finding; one small correction and one format note, neither blocking. One supplier, EllipticCurveTorsorPointsPartIII, is still a design under review and not in the merge order; the last repair settled that as not actionable in this package, its reason holds, and it is recorded for the human reviewers.

## C01 — The Check "μ ≥ 1 is needed even without marks" of 3.11 shows that the hypothesis fails at μ = 0, not that the theorem does

A reader takes the Check as a negative control for the strict count of 3.11(b) and of 0.25(d), and it is not one: in the instance it names the conclusion holds. In the second Check of 3.11 (`packages/EllipticCurveTorsorPointsPartIV/README.md`, line 513), ι is empty and μ = 0, so the count `0 < μ·d` is false. But for ι empty tightness constrains no point (the Check "Degree 0" of 1.3 says so), cheap sections of degree d and cost κd span `Sects(1, d)`, of dimension d > 0, so a nonzero cheap, hence tight, section of cost κd exists; and κd ≤ H because the other terms of the budget, `log d + adelicCost K + 1 + log[K : ℚ] + log 2`, are nonnegative (adelicCost K ≥ 100). Likewise 0.25(d) at ι empty, μ = 0 and Λ nonempty has the solution z = (1, 0, …, 0). So the hypothesis forces μ ≥ 1, while the statement is true without it in this case.

The smallest change: retitle the Check "the count forces μ ≥ 1 even without marks" and say that the box of the proof of 0.25(d) has the single point 0 at μ = 0, so the route gives nothing there although a cheap section exists. A Check in which the conclusion fails is the one 0.25 already has for (c) (Ξ = {0, 1}, k = 1 at p = 2), and it can be cited here.

## N01 — The Check "k ≤ p is needed" of 1.1 computes the route's samples only

The Check (line 208) shows that the samples Q + iV of the route fail at k = p + 1. That the statement itself fails would be one more sentence: for K = padQ e, differences of points of E(K) within r_p of Q have ρ_e in {0, p^(−1), p^(−2), …}, and those of ρ_e ≤ r_p modulo those of ρ_e ≤ r_p² form a group of order p, so p + 1 points pairwise at distance exactly r_p do not exist. Offered, not required.

## Verified sound

### The findings of the last round

| earlier remark | result | the passage now |
| --- | --- | --- |
| F01 (two suppliers outside the permitted supply) | settled, not re-raised | EllipticCurveEnvironmentsPartIII is now in the board's merge order on its main branch, at line 639, before this roadmap at line 642 (the order of this branch does not have it yet); I read its accepted design there and §§1.1(a), (d), (e) and 1.2(d) state what is used. EllipticCurveTorsorPointsPartIII is still the design of board pull request 47505 (open, head 681e4c1, label needs-review) and in no merge order. The repair's reason, that placing it follows the acceptance of its design and that restating its eleven sections here would re-plan it, is correct; every citation of it was resolved at that head (table below). |
| F02 (the unit law without ρ(P) < 1) | repaired | Contracts, line 924: "ρ(nP) = ρ(P) when ρ(P) < 1 and \|n\| = 1", which is EllipticCurveEnvironmentsPartIII §1.1(d) word for word in substance. New Check of 1.1, line 209: on y² = x³ − x at 5 the nonzero point with x = y = 0 has ρ = 1 and ρ(2P) = 0. Recomputed: 4a³ + 27b² = −4, 5 good; max(1, 0)^(−1/2) = 1; 2P = 0. |
| C01 (F in the Check of 0.25) | repaired | Line 170: "F(z, i, e) = z_j for the element j of Λ, a rational number read in ℂ"; F is ℂ-valued, additive and lies in ℚ, as (d) asks. |

The repaired pattern (a supplier's hypothesis dropped in a paraphrase) was looked for in every contract line and every use: the four uses of §1.1(d) (1.1(b), the Check "k ≤ p", 4.14(c), 4.15(a)) have ρ < 1 with a unit multiplier or ρ⁴ < |n|; the uses of §1.1(a) (1.7) and §1.1(e) (1.2(c), 1.6, 4.15(a)) carry ρ < 1 and |n| = 1 respectively; EllipticCurveTorsorPointsPartIII §§2.7(b)–(c), 2.10(b), 3.11(c)–(d) are applied with every hypothesis of the supplier (radius < 1, 3 ≤ m²d, orbit at most m²d, fewer than N² points). No other instance.

### Sampled targets against the formal library

OAI26lib, commit 25d68c0, paths under `lean/OAI/NumberTheory/ShaFiniteness/`. All 146 declaration names on the README's Locators lines were searched in the cached files: all are there, the eight marked private are private.

| target | declarations read | agreement |
| --- | --- | --- |
| 0.24 | Adelic/Sections.lean: Covariant, covariant_iff, basis_bound_fin, basis_bound_arch, section_target | arbitrary `act`; D finite-dimensional, equal to the span of the equivariant set; targets in D, equivariant over K ⊔ padQ e, at representative pads; the three conclusions for all x and all w, B ≥ 0; archimedean factor exp(log dim D + adelicCost K + Σ n_p log p) |
| 0.25 | Adelic/Small.lean: round_integer, small_span; Adelic/Entropy.lean: approx_int, local_collision, coefficient_box, local_samples | span of the integers of cost adelicCost K + 1; strict r > 0 in approx_int; collision under p^(k·[K:ℚ]·#ι) < #α; local_samples under k·#ι < m·#κ with archimedean cost m log p + (adelicCost K + 1) + log[K:ℚ] + log 2 |
| 1.1 | Seed/Distance.lean: rad, dst, dst_far, samples; Seed/Sizes.lean | rad p = 1/p; dst_far with the strict hypothesis; samples for padQ e ≤ K, k ≤ p; the three laws of log degrees |
| 1.2 | Seed/Marks.lean: Marks, pins, auto_pins, marks_pins | three fields of Marks; pins = m(ctr e − U) + t i; correction m(U − twist g U); ¬ p ∣ D, grid D ≤ Defined E K, t injective into grid D |
| 1.3 | Seed/Cheap.lean: Cheap, Tight, Tight.mul, fee_iso, CheapSpan (with 0 ≤ C), free (2 ≤ d), TightSpan, trivial, pencil (0 < d < n) | as stated, costs k log p + Cd and H + Cn |
| 1.4 | Seed/Prescribe.lean: Near, Near.uniform, CanForce, prescribe, prescribe_pair | 0 < J; factor rad p ^ 3; cost log J + (adelicCost K + Σ 3 log p) + H; conclusion at representative pads |
| 1.6 | Seed/Landing.lean: Landed, Landed.transport, force_landing | Good p, Marks, k ≤ p, ¬ p ∣ D, 2J < D², #ι·k + 2 ≤ J, any H, relative to the tight sections |
| 1.8 | Twist/Approx.lean: Often; Seed/Often.lean: Often.imp, Often.mono, often_cover | stability under g.trans e for g fixing K; ι finite and nonempty; r·#ι ≤ #s at every pad |
| 3.11 | Seed/Sparse.lean: disk_bound, sparse | Good p; k·(#ι·k) < m·d; 0 < d; the budget term by term |
| 4.14 | Seed/Auxiliary/Blocks.lean: squares, squares_param, Blocks, exists_blocks | 0 < ℓ, n < (ℓ²)^d, at most ℓ²d numbers; #ι + 2 ≤ P^104 and 2 + Σ k² = m²; the eleven fields of Blocks; 2 ≤ m, killed, log m ≤ P^103 |
| 4.16 | Seed/Auxiliary/Local.lean: LocalSplit, prec, Target, LocalSplit.transport, Blocks.target, targets | prec = ⌊P^210⌋; target over padQ e against twist-equivariant sections over ℚ; 1 + (depth + 2b)·N ≤ n |
| 4.17 | Seed/Auxiliary.lean: Auxiliary; Seed/Auxiliary/Proof.lean: auxiliary | quantifiers and the five conclusions of 4.13(a); the word hard occurs nowhere in Proof.lean |
| 5.18 | Seed/Prep.lean: Game, Wallet, Ready, Ready.cost, Wallet.sup, Wallet.map, prepare | eight fields of Game; wallet constants P^104, P^220, 10^15·L; weight 4; cost P^230; F and every joinConj F g ready |
| 5.19 | Seed/Stage.lean: firstDeg, stageDeg, Game.stage | 8·X^30000; n ≤ D, no prime outside S dividing n, 1 ≤ b ≤ P, span cost 10^6·J·b; height 2(e^(−P) + 10^9·b/n²); fraction k/J |
| 5.20 | Seed/Approx.lean: Game.single; Seed/Pair.lean: pairCount, sparseCount, pair_span, Game.pair | P²/D² and 1 − P^(−200); 8·X^29960 and 512·X^29920; W = 1000·firstDeg; 2d + 6d = stage degree; X^20·√X and X^(−40) twice |

The two texts "located only" were opened: RankCircuits/Place/Complete.lean has `theorem placeAPI : PlaceAPI` (OAI26lib line 88 of that file's extraction), and Twist/Approx.lean has Input (seven fields, the last the hardness), Fine (six fields) and Approx. Hardness on the ordinary route: the word occurs in none of Twist/ZeroCost, Seed/Harvest, Release, Auxiliary/Proof, Prep, Stage, Approx, and once in Seed/Pair.lean (the call of span_moved), which is what 4.17(b), 5.18(e), 5.19(b), 5.20(c) and 5.21(c) rest on.

OAI26TSF: Definition 2.2 (p. 17) and Proposition 2.4 with (2.1) (p. 18) were read in full against the first seven bullets of "Relation to the manuscript" (splitting p with P of size (log M)^(1/102), l = ⌈P^300⌉, f = P^(−2/5), 1 ≤ D ≤ P^B, the period threshold for switches only, the two height bounds, P^103 and the normal closure, conditioning on embeddings of F′): all as stated. Lemma 2.13 (p. 28, height (log n)/n², a Jacobian in its proof), Lemma 2.14 (p. 32, one closed point, a single Frobenius orbit), Lemma 2.16 (p. 34, with a Koszul complex in the proof), §2.7 (pp. 35–36, rescaling and Hensel's lemma), Definition 2.17 and the end of the proof (p. 37) are at the pages cited; printed page numbers equal page positions.

### Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.24(a), conjugates | act multiplicative; g fixing K | conj_g(conj_h f)(x) = g(h(f(act_(h⁻¹) act_(g⁻¹) x))) = conj_(gh) f(x); for g fixing K, g(g⁻¹(f(x))) = f(x) with no multiplicativity used | holds; first claim needs no law on act | none |
| 0.24(b)–(c) | constants with bases 1, √2; D = 0; r = 0, 1, 2 | 1 = (1/√2)·√2, coordinate outside ℚ; r ≤ exp(log r): 0 ≤ 1, 1 ≤ 1, 2 ≤ 2 | holds, log 0 = 0 harmless | none |
| 0.25(a) | N = 0; step N → N + 1 | 5/2 < e; B₀ + B₀(6 + N)/4 = B₀(10 + N)/4 ≤ B₀(5 + N)/2 iff N ≥ 0 | induction closes | none |
| 0.25(c) | K = ℚ, p = 2, k = 1, Ξ = {0, 1} | #Ξ = 2 = 2^1, \|0 − 1\|₂ = 1 > 1/2 | strictness is real | none |
| 0.25(d) | K = ℚ, p = 2, k = 3, μ = 4; ι empty, μ = 0, Λ one point | 3 < 4, 16 values in 8 classes, \|8\|₂ = 1/8, 8 ≤ 32·e^101; second case: hypothesis 0 < 0 false, yet z = 1 satisfies the conclusion | theorem holds; the strict count is not necessary at ι empty | C01 |
| 1.1 | y² = x³ − 2, Q = (3, 5) at 5; y² = x³ − x, P of order 2; k = p + 1 | slope 27/10, x(2Q) = 729/100 − 6 = 129/100, y(2Q) = 4617/1000 − 5 = −383/1000, \|x(2Q)\|₅ = 25, ρ = 1/5; ρ(P) = 1, ρ(2P) = 0; ρ(pV) = p^(−2) as p^(−4) < p^(−1) | witness, new Check and old Check true | N01 |
| 1.2(b)–(c) | n = 0; g fixing K; ω_i ≠ ω_j in E[N] | n(ctr(e′) − c(g) − g·U) + ω_i = pin(e′, i) + n(U − g∗U); at n = 0 both sides ω_i; ρ(ω_i − ω_j) = 1 by \|N\|_e = 1 | sign and separation right | none |
| 1.3 | d = 0, k ≥ 1; d = 1 at the origin; p^k·f | constant 1 has value 1 > r_p^k at a mark; σ_E(0) = 0; \|p^k\| is 1 at pads off p, r_p^k at p, p^k at archimedean worlds | (c) fails at d = 1 only; (e) cost k log p + κd | none |
| 1.4 | S′ empty; exponent 2 in place of 3 | cost log J + adelicCost K + H; r_p² < r_p² false, r_p³ < r_p² true | strict comparison needs 3 | none |
| 1.6 | normalisation at Y₁ with green = r_p, J = 2, k = 0 | γ = r_p^J, test value r_p^(J+2+k) = r_p⁴ < r_p³ | Check true | none |
| 1.8 | ℚ(i) ⊂ ℚ(i, √2) at 5; J = 2P^200 and 2P^200 − 1; ι empty | #s′ = 2 = (1/2)·4; 1 − 2/J equals, then is below, 1 − P^(−200); hypothesis of (b) vacuous while Often(θ, false) fails for θ > 0 | holds; nonemptiness needed | none |
| 3.11 | (a) with k = 0, 1; (b) with k = 2, #ι = 2, μd = 9 and 8; ι empty, μ = 0 | r_p⁰ = 1; injectivity of i ↦ zero from r_p-separation; 8 < 9 holds, 8 < 8 fails; at ι empty a cheap section of cost κd ≤ H is tight | theorem holds; Check overstates | C01 |
| 4.14 | ℓ = 2, c = 2, n = 13; m = 2; q = 2 and q odd in the pair | 13 = 1 + 4·3, 3 = 3·1: family 1, 2, 2, 2, squares 1 + 4 + 4 + 4, 4 ≤ 8; Σk² = 2 forces two ones, four centres; ρ(2ℓ^c U′) = \|2\|·r_q is r_q² at q = 2 (1/16 < 1/2) and r_q otherwise, both ≥ r_q²; depths r_q^(i′+5) ≤ r_q⁵ < r_q³ | digits, weights 1 + 1 + Σk² = m², separation above r_q^(#ι+6) | none |
| 4.16 | m = 2, ν = 4, b = 1; large u | 1 + (4 + 4 + 2)·4 = 41; 1 + (P^104 + 4 + 2P)·P^104 ≤ P^210 − 1 | holds | none |
| 4.17 | the chain of costs; M = 2 | 2P^210 + P + 2P^103 ≤ P^212; 2P^103 + P + 3P^211 + P^212 ≤ P^214; 2(2(P^212 + P^214) + P + 1 + P^104) ≤ P^216; 100(1 + P^104)² + P^216 ≤ P^220; P^214·e^(−2P) ≤ e^(−P); at M = 2 only P^214/4 | holds; p ≤ M is what gives e^(−P) | none |
| 5.18 | weights; G = ℚ(E[D]) | 1 + 1 = 2, 2 + 2 = 4; log p′ + 4 log D ≤ (1 + 8·10^8)·L ≤ 10^15·L; 100(1 + 4P^104)² + 4P^220 ≤ P^230 = X^23000 < 8X^30000 | holds | none |
| 5.19 | budget; local differents | log(8X^30000) + P^230 + 6P + 3L ≤ J_u, so the sum is at most 10^9·J_u·b for b ≥ 1; (4·10^15 + 1 + 4·10^8 + 400)·L = 4000000400000401·L ≤ 10^16·L ≤ L·√L; one application of law 7 with d = n²·J_u | holds | none |
| 5.20 | counts and exponents | 2k_u² = 128X^59920 < 512X^59920; 2m_u·P = 1024·d_u·X^20; 60000 + 8·10^10 < 2·10^11; 2d_u + 6d_u = J_u; 2k_u + 2 ≤ J_u; 2(e^(−P) + 10^9·X^20) ≤ X^20·√X | holds | none |
| 5.21(a)–(b) | τ = 0; powers | one offset, the two events coincide; X^20.5 = P^0.205, X^(−40) = P^(−2/5), P²/D² = P^(2−2B) | holds | none |
| 5.21(c) | n = 1, n = D; trivial twist | 2e^(−P)·n² + 2·10^9·P ≤ 2 + 2·10^9·P ≤ P² for every n ≤ D; orbit of 0 is {0}, so the twist is η-hard only for η ≤ 1 | uniform in n; Input′ strictly weaker | none |
| contract of EllipticCurveEnvironmentsPartIII §1.1(d) | y² = x³ − x, p = 5, P of order 2, n = 2 | ρ(P) = 1 is not < 1: the clause no longer applies | repaired | none |

### Library declarations opened at the pins

`IntermediateField.finrank_sup_le` (Mathlib/FieldTheory/IntermediateField/Adjoin/Basic.lean), `IntermediateField.equivMap` (Mathlib/FieldTheory/IntermediateField/Basic.lean), `NumberField.house` (Mathlib/NumberTheory/NumberField/House.lean, the norm of the canonical embedding, with `house_eq_sup'` after it), `exists_linearIndependent` (Mathlib/LinearAlgebra/LinearIndependent/Lemmas.lean), `NumberField.Embeddings.card` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean, for an algebraically closed field of characteristic 0; `PadicComplex.isAlgClosed` in Mathlib/NumberTheory/Padics/Complex.lean supplies ℂ_p), `NumberField.RingOfIntegers.basis` and `NumberField.RingOfIntegers.rank` (Mathlib/NumberTheory/NumberField/Basic.lean), `Fintype.exists_ne_map_eq_of_card_lt` (Mathlib/Data/Fintype/Pigeonhole.lean), `WeierstrassCurve.Affine.Point.canonicalHeight` (TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Basic.lean). All exist. Neither pinned library has a metrized theta model, padQ, PadIso, a local different at a pad or a real torus (searched by those names in both trees: no file); Tau Ceti's integer Siegel lemmas (TauCeti/NumberTheory/ThueSiegel.lean) carry no congruence and no number field, so 0.25 restates nothing.

### Headlines and `Suggested.lean`

Headlines: 5.21(a)–(b) and 5.21(c). Neither is statable at the pins: the carriers named in the module docstring (the model, twists, ρ_e, the height, Input, Fine, Often) are in neither library, and a roadmap's module may not be imported. The docstring names both and says what is missing. The file has no declaration, so the one-tactic probe and the signature comparison have nothing to run on. `lake env lean` on the file from the content checkout: exit 0, no output. No `set_option`, no sorry'd data. No backticked name in the README is presented as the roadmap's own.

Downstream use: two prescribed reductions (5.21(a)–(b); the filed statement, and what EllipticCurveTorsorPointsPartV cites as §5.21), 8 clauses: model and good primes → EllipticCurveEnvironments §4.11; parameter and sizes → EllipticCurveTorsorPoints §1.1; twist, centre, killed, hard → its §3.6; Input, Fine, Often → its §3.13(a)–(c); height → its §2.4; ρ_e → EllipticCurveEnvironmentsPartII §2.7; local differents and R_K → LocalDifferentsThroughEmbeddings §§2.4 and 3.8 with LocalDifferentsThroughEmbeddingsPartII §1.3; the proof → 5.18(c), 5.20(a)–(b).

Downstream use: ordinary request without hardness (5.21(c); the Summary), 4 clauses: Input′ → 4.13(b); level n with prime factors in S → 5.19(b), 5.20(c); E[n] and the division at a good pad → EllipticCurveTorsorPointsPartIII §3.11(c); the proof → 4.17(b), 5.18(e), 5.20(c).

Downstream use: covering criterion (1.8(b); the consumer SmallSectionsOnAmbientAbelianVarietiesPartIII), 3 clauses: Often → EllipticCurveTorsorPoints §3.13(c); extensions of embeddings → LocalDifferentsThroughEmbeddings §§1.2(b) and 4.11(c); stability, finite nonempty index and the count → 1.8(b) itself.

### Supplier citations

Read at: LocalDifferentsThroughEmbeddings, its Part II, EllipticCurveEnvironments and PressureLawsAndTaggedPacketsPartIII at the heads of their open pull requests; EllipticCurveTorsorPoints and EllipticCurveEnvironmentsPartII in their accepted designs on this branch; EllipticCurveEnvironmentsPartIII in its accepted design on the board's main branch; EllipticCurveTorsorPointsPartIII in its design at board pull request 47505, head 681e4c1. All 147 citations of the five Dependencies paragraphs name sections that exist; a script compared every citation in a section's body with its Dependencies entry and found none missing (the only body citations outside them are the Status lines' reference to LocalDifferentsThroughEmbeddings §3.8(g) and the comparison with NewtonPolygons §6.1, neither a need).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | EllipticCurveEnvironmentsPartIII §1.1 | yes | yes | (d) both clauses with their hypotheses; (e) for the new Check |
| 1.1 | EllipticCurveEnvironmentsPartII §2.7 | yes | yes | (a)–(b): even, in [0, 1], ultrametric over a prime, ρ(nP) ≤ ρ(P) |
| 1.1 | EllipticCurveTorsorPoints §§1.1 and 2.5 | yes | yes | D = 2^(100Bt); a point of E(padQ e) of depth p^(−n), n ≥ 1 |
| 1.1 | EllipticCurveTorsorPointsPartIII §3.11 | yes, design under review | yes | (e): ρ_d(g·P) = ρ_e(P) under PadIso(e, d, g) |
| 1.1 | LocalDifferentsThroughEmbeddings §4.10 | yes | yes | (a): \|n\|_w = 1 iff p ∤ n |
| 0.24 | LocalDifferentsThroughEmbeddings §1.1 | yes | yes | (d): z ∈ K iff fixed by every g fixing K |
| 0.25 | LocalDifferentsThroughEmbeddings §§2.3, 3.5, 3.7 and 3.8 | yes | yes | density; integrality; arch r and equal values at equal absolute values; statement 1 with adelicCost K ≤ deg a, and (f), (g) |
| 0.25 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes | yes | (c): y ∈ O_K close to x at the maps inducing v, small at the others |
| 1.2 | EllipticCurveTorsorPoints §§2.2 and 3.6 | yes | yes | both laws of centres; ctr(e) ∈ T(padQ e); P − Q ∈ E(K) for P, Q ∈ T(K) |
| 1.2 | EllipticCurveEnvironmentsPartIII §1.1; LocalDifferentsThroughEmbeddings §4.10 | yes | yes | (e) with \|N\|_e = 1 |
| 1.3 | EllipticCurveTorsorPointsPartIII §§2.1, 2.5, 2.6 and 3.11 | yes, design under review | yes | products of canonical values; (f) with C ≥ 0; 2.6(a) for 2 ≤ m²d and 2.6(c) for d < n; 3.11(e) |
| 1.4 | EllipticCurveTorsorPointsPartIII §2.1; LocalDifferentsThroughEmbeddings §3.8 | yes | yes | dim Sects(1, J) = J for J > 0; ultrametric law at finite worlds |
| 1.6 | EllipticCurveTorsorPointsPartIII §§2.1, 2.2, 2.4, 2.5, 2.7 and 3.11 | yes, design under review | yes | 2.2(c) sum 0 and value 1 off the zeros; 2.7(c) with r < 1, #ι = m²d; 3.11(d) for fewer than N² points |
| 1.6 | EllipticCurveTorsorPoints §2.2; LocalDifferentsThroughEmbeddings §§1.1 and 2.3; EllipticCurveEnvironmentsPartII §§2.7 and 4.14; EllipticCurveEnvironmentsPartIII §1.1 | yes | yes | 2.3(e) on padAlg e; δ = ρ at a good pad |
| 1.8 | EllipticCurveTorsorPoints §3.13; LocalDifferentsThroughEmbeddings §§1.2 and 4.11 | yes | yes | Often as defined there; exactly [L : K] extensions |
| 3.11 | EllipticCurveTorsorPointsPartIII §§2.1, 2.2, 2.7 and 3.11 | yes, design under review | yes | 2.7(b) with ρ(Q − P) < 1; 3.11(a) |
| 3.11 | EllipticCurveTorsorPoints §2.2; LocalDifferentsThroughEmbeddings §1.1; EllipticCurveEnvironmentsPartII §4.14; EllipticCurveEnvironmentsPartIII §1.2 | yes | yes | packing with s = 1 and loss 1 at a good pad |
| 4.14 | EllipticCurveTorsorPoints §§1.1, 2.5 and 3.6; LocalDifferentsThroughEmbeddings §4.10; EllipticCurveEnvironmentsPartII §2.7; EllipticCurveEnvironmentsPartIII §1.1 | yes | yes | second law of centres; (d) with r_q⁴ < \|2\|_e |
| 4.16 | EllipticCurveTorsorPointsPartIII §§2.1, 2.4, 2.7, 2.8 and 3.11 | yes, design under review | yes | 2.8(b): transport of canonical values under the twisted action for T killed by m |
| 4.16 | EllipticCurveTorsorPoints §3.6; LocalDifferentsThroughEmbeddings §2.3; EllipticCurveEnvironments §4.11; EllipticCurveEnvironmentsPartII §4.14 | yes | yes | s_w ≤ max(2, C_geo) |
| 4.17 | EllipticCurveTorsorPointsPartIII §§2.4, 2.7, 2.8, 2.9 and 2.10 | yes, design under review | yes | 2.9(c) with H ≥ log[K : ℚ] + adelicCost K + C + 2 log m; 2.10(b) with 3 ≤ m²d and #O ≤ m²d |
| 4.17 | EllipticCurveTorsorPoints §§1.1, 2.4, 3.6 and 3.7; LocalDifferentsThroughEmbeddings §3.8 | yes | yes | [field_T(K, P) : ℚ] = #O_K(P)·[K : ℚ] |
| 5.18 | EllipticCurveTorsorPoints §§1.1, 2.4, 3.6, 3.9, 3.10, 3.11, 3.12 and 3.13 | yes | yes | 3.11(b): log p + 4 log m for p ∤ m; 3.11(d); 3.12(d) for M ≥ 1 without Input |
| 5.18 | LocalDifferentsThroughEmbeddings §2.4; LocalDifferentsThroughEmbeddingsPartII §§1.1 and 1.3 | yes | yes | laws 4, 6, 8, 11, 13; localDiff ≤ log p + log[K : ℚ] |
| 5.19 | EllipticCurveTorsorPoints §§1.1 and 3.13; LocalDifferentsThroughEmbeddingsPartII §§1.1 and 1.3 | yes | yes | law 7 for K ⊆ L with [L : ℚ] ≤ d·[K : ℚ] |
| 5.20 | EllipticCurveTorsorPoints §§1.1, 2.4, 3.6, 3.8, 3.9 and 3.13; EllipticCurveTorsorPointsPartIII §3.11 | yes | yes | 3.8(c) needs r/[K : ℚ] > #A·#B; 3.11(c) for every n at a good pad |
| contracts | EllipticCurveEnvironmentsPartIII §§1.1 and 1.2 | yes | yes | (d) now with ρ(P) < 1 |

The dependency check printed:

```text
depcheck: 180 roadmaps, 1079 edges, 0 problem(s)
```

The section check printed (pull-request numbers written out):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (pull request 8415 at 2c122f3); EllipticCurveEnvironments (pull request 9292 at 597216f)
sections: 0 finding(s) against 68e1f2ade172 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or moved line. `additions.json` holds an empty list and the design's plan declares no gap; the README has no gap and no "must provide" line.

### Duplication and ownership

No other open pull request changes this roadmap, drops an id it cites, or adds the same supplier id; it is no second copy (the folder is not on main). The objects of Layer 0 and 1.8 were searched by object in the roadmaps on main, the open heads and the board's packages: representative pads, PadIso, equivariant functions with the approximation of sections, Siegel's lemma with congruences and the covering criterion are stated nowhere else. LocalDifferentsThroughEmbeddings owns isometric transport (§2.3(d)) and approximation (§3.8), which 0.23 cites; EllipticCurveTorsorPoints owns Often (§3.13(c)), which 1.8 cites. LocalDifferentsThroughEmbeddingsPartIII, where the README says these statements belong, is on main, in an open pull request, in the merge order and on the board nowhere; the README says it is planned and states them here, which is the rule for an owner that does not exist.

Overlap check: read LocalDifferentsThroughEmbeddings, LocalDifferentsThroughEmbeddingsPartII, EllipticCurveEnvironments, PressureLawsAndTaggedPacketsPartVII, PressureLawsAndTaggedPacketsPartIII (the other two lists are empty); nothing shared: pads, places and the place-data class are LocalDifferentsThroughEmbeddings', the laws of local differents its Part II's, the torus and the model EllipticCurveEnvironments', integral weak approximation PressureLawsAndTaggedPacketsPartIII's, each cited; the stages, games and harvest of the pressure family are other objects, as the README's table of words says.

### Principles, form and metadata

No route-specific shortcut (the primes 2 and 3 are covered by ℓ(q)), no re-planned roadmap, no algorithm, no machine path, no pull-request number, no LaTeX delimiter in the README, the Lean file or the manifest. `metadata.toml` has `topic = "math.NT"` and `core = true`. The manifest has one key for each of the two works. The Summary names the end goal (finiteness of Tate–Shafarevich groups, TateShafarevichFiniteness) and the chain through EllipticCurveTorsorPointsPartV, as the filed text gives them.

### Filed text

The 22 numbered sections of the filed text (board issue 42646) were compared with 1.1–5.21 and "Relation to the manuscript": every statement, constant and quantifier is carried; the added clauses (1.4(d), 4.13(b), 4.17(b), 5.18(d)–(e), 5.19(b), 5.20(c), 5.21(c)) stand beside the filed ones, which stay targets. The filed citations of LocalDifferentsThroughEmbeddingsPartIII (preamble, §§4, 6, 8, 9, 11, 12, 16, 17) are carried as 0.23–0.25 and 1.8 by the rows `corrected: F01` of the round-2 repair report, checked against that finding; §8, filed as cited, is stated with its proof by the same row. This round touched the filed §1 only by one added Check.

Filed text: 22 sections compared; departures: none.

### Copyright, licences and scope

Source independence: 29 passages compared with 2 sources (15 sampled targets and 7 docstrings of the formal library, 7 bullets against Definition 2.2 and Proposition 2.4), none shared beyond names and formulas; largest share OAI26lib, 24 of 24 Locators lines; contents compared with its file list: the numbered sections correspond to its files nearly one to one, as the filed text fixes them, in an order the needs lines force; the six layers and their scopes are the roadmap's own: independent.

Research link: 5.21 is the elliptic case over ℚ of Proposition 2.4 of OpenAI (2026), OAI26TSF, the construction of points with prescribed reductions on torsors behind its period bound for Tate–Shafarevich groups; OAI26lib `Seed/Approx.lean` proves it formally. Rests on the README's comparison section and on both texts as read.

Scope: POSSIBLY OUT OF SCOPE — Arithmetic geometry (field test met). Headline 5.21(a)–(b) and the central notions are declarations of OAI26lib (OpenAI formal repository, 2026, unrefereed), covered by maintainers' decision 1. Headline 5.21(c) is argued in the roadmap: no declaration of that development and no refereed source states it; the files read show its route never uses the hardness field. Authors OpenAI; none matches the pull request's author. No refereed source found in the manifest.

## Beyond the filed text

Layer 0 (0.23–0.25) and the proofs of 1.8, stated here after the first round; the clauses without hardness and at every admissible level listed above; the Checks, among them this round's "The unit law needs a small radius" in 1.1.

## Not verifiable

- OAI26lib was read as text and not built; agreement is of statements, and of proof steps where a route was followed.
- EllipticCurveTorsorPointsPartIII was read in a design that is still under review; its section ids and statements can change before it is accepted.
- In OAI26TSF, the proofs of Lemmas 2.11, 2.13, 2.14 and 2.16 were opened at their statements and at the sentences the comparison names, not read through.
- Automatic checks set aside as false positives: the four citations reported as found nowhere (EllipticCurveTorsorPoints §2.2, EllipticCurveEnvironmentsPartII §2.7, EllipticCurveEnvironmentsPartIII §1.1, EllipticCurveTorsorPointsPartIII §2.1) are sections of designs on the board, which that search does not read; each was opened.

## Source issues

- none

## For the human reviewers

- Scope: README 5.21(c) (line 806) is a headline argued in the roadmap; OAI26lib declares only the form with hardness (`Seed/Approx.lean`, approx). Whether decision 1 covers a headline obtained by dropping a hypothesis its route never uses is yours to decide.
- Supply: EllipticCurveTorsorPointsPartIII, cited in 14 sections, is the design of board pull request 47505 (open) and absent from `merge-order/ORDER.txt`; the last repair settled this as not actionable in the package.
- Ownership to come: the designs of EllipticCurveTorsorPoints (§3.13(c)) and EllipticCurveTorsorPointsPartIII (for instance §§2.3, 2.8, 2.9, 3.11) cite LocalDifferentsThroughEmbeddingsPartIII for statements this README states in 0.23–0.25 and 1.8; that roadmap exists nowhere yet.
- Arrangement: sections 1.1–5.21 match the files of OAI26lib `ShaFiniteness/Seed` nearly one to one; the filed text prescribes these sections, and the library is Apache-2.0 (manifest, `version_note`).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "631016e176a5c0848cbd0ca0b1aa8d0abc1021f2", "job": "REV-PKG-EllipticCurveTorsorPointsPartIV~3", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->

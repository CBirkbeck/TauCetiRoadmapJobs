<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47660#issuecomment-8117017859 -->
Red team round 1 pass b (claude) of 2cfe5a6

Verdict: accepted

**Source independence:** 15 passages compared with 2 sources (the docstrings and declarations of SF/Twist/Defs.lean, SF/Twist/Approx.lean, SF/Base.lean and SF/Descent/Bounded.lean against 3.6, 3.13, 1.1, 4.17 and the docstrings of `Suggested.lean`; Definitions 1.2 and 2.2 and Proposition 2.4 of the manuscript against the eight differences), none shared beyond formulas and names; largest share OAI26lib, 17 of 17 section locator lines (the manuscript's 5 locators serve the comparison only); contents compared with OAI26lib: the four layers correspond to its file Base and its folders Green with Pad, Twist, and Descent with Statement, and the sections to its files, a division the filed text fixes and whose order the Needs lines force (reported to the human reviewers).

**Research link:** The headlines are the first steps of the formal proof, in the OpenAI Math Release collection (OpenAI, 2026; unrefereed), of the finiteness of Tate–Shafarevich groups of elliptic curves over ℚ, the case of TateShafarevichFiniteness the collection formalises; they meet the classical Ш of Tau Ceti (after Silverman, X.4). Rests on the README Summary and OAI26lib SF/Descent/Bounded.lean and SF/Statement.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for the OpenAI collection (openai/math, lean/OAI/NumberTheory/ShaFiniteness, read at commit 25d68c0; no refereed source carries the headlines). Field: number theory. Personal mathematics: source author OpenAI, no match with the pull request's author. Fit: lands on Tau Ceti's `WeierstrassCurve.sha` and canonical height.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; five small corrections and two format notes, none blocking. No finding (P1 or P2) survived verification. One supplier, EllipticCurveEnvironmentsPartIII, could not be read at this head; the design review settled its availability as not actionable in this package, the reason still holds, and it is not re-raised: it stands under `## Not verifiable` and `## For the human reviewers`.

## C01 — The Conventions say that this roadmap is placed after all five family suppliers, and one of them has no place

The last sentence of the bullet "Citations of the family" (line 24) reads "Each of these roadmaps is a supplier of this one, and this roadmap is placed after all of them." Four of the five are in the merge order before this roadmap (EllipticCurveEnvironments, EllipticCurveEnvironmentsPartII, LocalDifferentsThroughEmbeddings and its Part II). EllipticCurveEnvironmentsPartIII is in no line of `merge-order/ORDER.txt`, is not on main, has no open roadmap pull request, and `packages/EllipticCurveEnvironmentsPartIII/` at this head holds a triage and three design reviews but no design. A reader takes the sentence as a fact about the order and it is not one yet.

The smallest change: end the bullet at "Each of these roadmaps is a supplier of this one." The placement is the merge order's to state, not the README's.

## C02 — The Needs line of 2.4 cites the new supplier section by its layer and a description, while the statement cites it by its id

2.4(c) and the supplier contracts cite "HeightsRationalPointsAndObstructions §0.36"; the Needs line of 2.4 (line 157) and the Dependencies paragraph of Layer 2 (line 198) cite "HeightsRationalPointsAndObstructions Layer 0 (its section on Cauchy–Schwarz for nonnegative quadratic functions)". That is the form a design uses for a section not yet written. The unit now exists with the id 0.36 (`additions/quadratic-cauchy-schwarz.md`, `additions.json`), and a citation by layer does not follow the id if main takes 0.36 first.

Write `HeightsRationalPointsAndObstructions §0.36` in both places.

## C03 — Two routes use the torus and its grids without listing EllipticCurveEnvironments §1.1

The route of 4.14(d) (line 446) uses that T² is divisible and that m·Z = Q has finitely many solutions; the route of 4.17(b) (line 554) codes a cocycle by a map into "the finite G_m". Both facts are EllipticCurveEnvironments §1.1(b)–(c) (grids of order n², T² divisible), which the Needs lines of 4.14 and 4.17 (lines 448 and 556) do not list; 3.9, which uses the same fact, does list it. No cycle arises: the edge is to a supplier already cited.

Add `EllipticCurveEnvironments §1.1` to the two Needs lines and to the Dependencies paragraph of Layer 4.

## C04 — The first Lean headline records only that two sets have the same cardinality, while 4.16(f) proves a group isomorphism

`nonempty_equiv_sha_twistClasses` states `Nonempty (W.sha ≃ Set.range Twist.cls)`, and 4.16(i) says "in bijection". By 4.16(c), (f) and (g) the map is additive and the classes of twists form a subgroup of Class(W), so the roadmap proves more than the acceptance test asks: an implementer who produces any bijection (for a finite Ш, a count) passes it. The stated theorem is true and agrees with the README, so this is no finding.

The author would lose nothing by stating the subgroup and the additive equivalence, for example: there is `H : AddSubgroup (TwistClassGroup W)` with `(H : Set _) = Set.range Twist.cls` and `Nonempty (W.sha ≃+ H)`, and by saying "isomorphic as groups" in 4.16(i). With that form, the first statement of 4.17(e) is the transport of the pinned `WeierstrassCurve.finite_torsionBy_sha`, as the Remark of 4.17 already observes for the classes that come from Ш_loc.

## C05 — "(0 is smooth)" in 3.6(a) uses a term this roadmap does not define at that point

In the definition of a twist (line 206) the parenthesis "(0 is smooth)" follows the vanishing of c on the fixer of K_T. "Smooth" is the word of LocalDifferentsThroughEmbeddings §1.2(f) for a point defined over some number field, for an action; here the action is the twisted one, which is introduced two sentences later. A reader cannot tell what is asserted.

Either move the remark after the twisted action ("so 0 is defined over K_T for ∗, that is, smooth in the sense of LocalDifferentsThroughEmbeddings §1.2(f)") or drop it: 3.6(b) states 0 ∈ T(alg) and the route gives 0 ∈ T(K_T).

## N01 — Four suppliers are cited without a section sign on the Needs lines, one with

`LocalDifferentsThroughEmbeddings 1.1; LocalDifferentsThroughEmbeddings 1.2` stands beside `EllipticCurveEnvironments §§1.1 and 3.10` (line 99 and throughout). The bare ids 1.1, 2.3, 2.4, 3.8, 3.10, 3.11, 3.13, 4.14 and 4.17 are also ids of this roadmap. Sign them (`LocalDifferentsThroughEmbeddings §§1.1 and 1.2`) when the four suppliers have heads the citations can be read against.

## N02 — Two adders of HeightsRationalPointsAndObstructions §0.36

This package adds §0.36 (Cauchy–Schwarz for nonnegative quadratic functions); the board design of EllipticCurveEnvironmentsPartII plans its own §0.36 in the same layer (Tate's limit under an approximate upper parallelogram inequality). The second to merge renumbers its addition and its citations.

## Questions for the author

- 3.10(b) and the second clause of 3.10(d) ask that P be algebraic. The routes written use only P ∈ E(padAlg e) (through (a)) and that a nonzero point of G_m has ρ_e = 1. Is the hypothesis kept because the collection's declaration has it? I did not open SF/Twist/Inertia.lean at the declaration auto_inertia, so I raise no remark.

## Headline theorems and padding

Headlines of the README: 4.16(d)–(e) (Ш_loc inside the classes of twists; finitely many classes of twists for every E gives (LE)), 4.17(c) (bounded periods), 4.17(d) (reduction to unbounded periods). None is statable at the pins on a metrized theta model: `ThetaModel`, `MetrizedThetaModel` and the places of ℂ are objects of EllipticCurveEnvironments, which is not in the pinned Tau Ceti; the module docstring says so for each. Their transports to Mathlib's W(ℂ), 4.16(i) and the two statements of 4.17(e), are README targets and are stated, with eight definitions that have real bodies. No sorry'd data, no `set_option`, `theorem` throughout, imports by module. One-tactic probe: none of the three theorems follows from the definitions or one library lemma (the third needs the first two and the transport of 4.14(d)). The two proved `example`s (left action of `autAct`; the trivial twist) test the kept definitions.

Declarations of `Suggested.lean` against the README (no section variables; every binder is in the signature):

| declaration | context | README | compared |
| --- | --- | --- | --- |
| `ComplexPoint` | `W : WeierstrassCurve ℚ` | 4.15(d) W(ℂ) | Mathlib points of the base change to ℂ; same |
| `autAct` | `W`, `g : ℂ ≃+* ℂ` | 4.15(d) | `Point.map` along `toRatAlgHom g`; additive; (h.trans g) acts as g after h: left action, as c(gh) = c(g) + g·c(h) needs |
| `IsAlgebraicPoint` | `{W}` | 4.15(d) | zero ↦ True; (x, y) ↦ both algebraic; on y² = x³ + 1, (2, 3) passes, x = π fails |
| `Twist` | `W` | 4.15(d), 3.6(a) | eight fields: cocycle law at `h.trans g` = g∘h; algebraic values; vanishing on the fixer of a finite-dimensional `IntermediateField ℚ ℂ`; centres per prime and `ℂ ≃+* ℂ_[p]`; first law at `g.trans e` = e∘g; second law for g fixing e⁻¹(ℚ_p); a real point exists. Same as 3.6(a) and as the collection's structure (OAI26lib line 25–33) |
| `boundary` | `W` | 4.15(d), 4.14(a) | Q ↦ (g ↦ g·Q − Q), additive; same |
| `TwistClassGroup` | `W` | 4.15(d) | all maps modulo boundaries; same |
| `Twist.cls`, `Twist.KilledBy` | `{W}` | 4.15(d) | class of the cocycle; m • c(g) = 0 for all g; same |
| `nonempty_equiv_sha_twistClasses` | `W`, `[W.IsElliptic]` | 4.16(i) | same (C04) |
| `finite_twistClasses_nsmul_eq_zero` | `W`, `[W.IsElliptic]`, `1 ≤ m` | 4.17(e) | same; m = 0 would be finiteness of all classes, so `1 ≤ m` is needed |
| `finite_sha_of_not_killedBy_period` | `W`, `[W.IsElliptic]` | 4.17(e) | same; N ≤ 1 makes the hypothesis false (trivial twist: order 1, killed by 1); `addOrderOf = 0` never occurs since periods are ≥ 1 |

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) sizes | t = 1 | 100B = 2·10^10; D = 2^(2·10^10) = X^(2·10^10) = P^B with P = X^100; #Γ = D²; g = 2·100B·log 2 = 4·10^10·log 2 = 200B·h | holds; constants a = 200, A = 2000, C = 2·10^7, B = 2·10^8 as in SF/Base.lean | none |
| 1.1(c) tag | b = 0 | Σ x_i q_i + z = horiz + z; difference b·Σ e_i q_i | holds | none |
| Conventions, cocycle side | ∂Q under the right-action law | needs ghQ = hgQ; g conjugation, h(∛2) = ζ₃∛2: x(ghQ) = ζ₃²∛2, x(hgQ) = ζ₃∛2 | witness correct | none |
| Conventions, normalisation | P = 0; Z ∈ [1/s, s] | −log green − ½log max(1, \|x\|) = −½log Z, absolute value ≤ ½log s; height ≈ ½ht(x); Tau Ceti naive height = [K : ℚ]·ht(x) | height = ĥ_K/(2[K : ℚ]) consistent with 4.15(c), the Remark of 2.4 and HeightsRationalPointsAndObstructions §§0.19, 0.24 ((O)-height = canonicalHeight/2) | none |
| 2.2(a) | P = 0; b = 0 with the point (0, 0) | both have x = y = 0 ∈ every K and are fixed by every g (g· additive bijection) | iff holds in both cases | none |
| 2.2 Checks | y² = x³ + 1 | roots −1, (1 ± √−3)/2; 2·(2, 3): slope 12/6 = 2, x = 4 − 4 = 0, y = −(2·(−2) + 3) = 1 | (0, 1), order 6 for (2, 3) | none |
| 2.3(a) | P = 0 | green = 1, Z = 1·max(1, 0) = 1, 1 ≤ s_w | holds | none |
| 2.3(b) lifts | move u by l; move v by l | μ(l, u+v)μ(l, u−v)/μ(l, u)² = φ(l, 2u)/φ(l, u)² = 1; for v: ε(−l)/ε(l) = 1 since ε(a, b) = (−1)^(a+b+ab) is even | chord independent of both lifts | none |
| 2.3(b), Q = 0 | chord(P, 0) | lead(P̃)²/(lead(P̃)²·lead(0)²) with lead(0) = 1 | 1; (c) reads green² = green² | none |
| 2.3 Check on the two-factor quotient | l = (1, 0), v = (0, 1/2) | μ(l, u+v)/μ(l, u) = φ(l, v) = i | not lift-independent, as claimed | none |
| 2.3(d) rigidity | constant 1; q(x) > 0 | 2 = 4 fails at x = y = 0; q(nx) = n²q(x) > c for large n | holds; quadratic law needed | none |
| 2.3(e) | K = ℂ, w′ = w, world w·g | \|g(z)\|_w = \|z\|_(w·g) gives green_w(g·P) = green_(w·g)(P); 2\|f\| ≤ log s_w + log s_(w′) | holds | none |
| 2.4(b) sums | empty family; one point | 0 ≤ 0; √h ≤ √h, h ≤ 1·h | holds | none |
| 2.4(c) and the unit §0.36 | ℤ, n²; ℤ², x² − y²; b(x, x) | (2xy)² = 4x²y²; b((1,0),(0,1)) = 0 > −4 fails the bound; b(x, x) = 2q(x), (2q)² = 4q·q | holds; q ≥ 0 needed; `discrim_le_zero` has no a ≠ 0 hypothesis, so q(x) = 0 is covered | none |
| 2.5(a) | y² = x³ + 1 | 4a³ + 27b² = 27, bad primes 2, 3; at 5, \|N\|_e = 1 = s_e; at bad p, \|N\|_e ≤ 2^(−n) < 1/s_e | holds | none |
| 2.5(b) | p = 2, n = 1; p = 5, n = 1 | \|t\| = 2: \|t\|⁶/4 = 16 > 4 = \|t\|², so g·P = −P is impossible; ρ = 25^(−1/2) = 1/5 | holds at p = 2 as well | none |
| 3.6(b) centres | \|e(z)\| = \|e′(z)\| for all z | g = e′⁻¹∘e fixes padQ e; second law at e, first law at e′: ctr(e) = g∗ctr(e) = ctr(e′) | holds | none |
| 3.7 Check, shift | cocycle −∂Q | g∗Q = g·Q − (g·Q − Q) = Q | field of definition ℚ | none |
| 3.8(d) | H = ℤ/2 on {1, 2}, A = {1}, B = {2} and {1, 2}; A empty | 2 > 1 and h = 1 works; 2 = 2 and no h works; h = 1 | sharp | none |
| 3.9(b) | m = 1; m = 2 on x³ + x + 1 | #GL₂ of the zero ring = 1; disc = −4 − 27 = −31, degree 6 > 4 | holds | none |
| 3.10(e) | y² = x³ + x at 3; y² = x³ + 1 at 3 | Δ = −64, 3 ∤ Δ, 3 not good; Δ = −432, 3 \| Δ | the added primes are exactly the odd p ∤ 4a³ + 27b² with p < 5, that is p = 3 | none |
| 3.11(b) | k = 0 | diffLog(ℚ, p) = 0 ≤ log p | holds | none |
| 3.11(c) | ℚ(i), S = {2}, m = 1 | R = (log 4)/2 = log 2 ≤ log 2 + log 2 + 0 | holds | none |
| 3.12(b) Galois | f fixing split, any g | c(g⁻¹fg) = c(g⁻¹) + g⁻¹·(c(f) + f·c(g)) = c(g⁻¹) + g⁻¹·c(g) = c(1) = 0 | holds | none |
| 3.12(d) | M = 1; the constant | adelicCost ℚ = 100; 100·49 + 8 = 4908 < 2^400 ≤ P⁴ | holds | none |
| 3.13 | r ≤ 0; r = 1; exponents | s = ∅; s all maps; X^20.5 = P^0.205, X^(−40) = P^(−2/5) | as in SF/Twist/Approx.lean, field by field | none |
| 4.14(b) | orbit of 0; trivial twist | Σ_O g∗y = g·s + n·c(g) = s; period 1 | period divides n, ≥ 1 | none |
| 4.14(c) first law of the shift | any g, e | g·(ctr(e∘g) + P) + c(g) − (g·P − P) = ctr(e) + P | holds | none |
| 4.14(e) | n = 0 | 0·T trivial, period 1; the inequality would read period(T) ≤ 0 | n ≠ 0 needed | none |
| 4.15(c) | P = 0; K ⊇ ℚ for rational Q | both sides 0; ĥ_K = [K : ℚ]·ĥ_ℚ | division by [K : ℚ] needed; q − naive bounded by [K : ℚ]·asum(log s) | none |
| 4.16(c) cocycle side | ρ_j a homomorphism | ι(a(ρg·ρh)) = ι(a(ρg)) + g·ι(a(ρh)) | left cocycle | none |
| 4.16(d) centres | h_e = e⁻¹∘e₀ | h_(e∘g) = g⁻¹h_e; g∗(g⁻¹h_e)∗P₀ = h_e∗P₀; h_e⁻¹gh_e fixes e₀⁻¹(ℚ_p) when g fixes e⁻¹(ℚ_p) | both laws hold | none |
| 4.16(h) | j′ = j∘τ; a = ∂Q | σ\|′ = τ⁻¹σ\|τ; difference of restrictions = coboundary of j(a(τ)) = j(τQ − Q) | holds | none |
| 4.17(a) Check | d = 2, r = (log 13)/2 | discriminants −3, −4, −7, −8, −11, 5, 8, 12, 13 and ℚ | ten fields | none |
| 4.17(d), (e) | N = 0, 1, 2 | hypothesis false at N ≤ 1; at N = 2 every period is 1 | periods < N divide N! | none |

## Supplier citations of the Needs lines

Found: "main" on the roadmap repository's main; "head" at the head of the roadmap's open pull request; "design" in the accepted design under `packages/<Name>/design/README.md` of this board head.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.2 | LocalDifferentsThroughEmbeddings 1.1 | design | yes | (d) z ∈ K iff fixed by the fixer of K; (e) |
| 2.2 | LocalDifferentsThroughEmbeddings 1.2 | design | yes | (a) number fields, finite orbit under the fixer of alg |
| 2.2 | EllipticCurveEnvironments §§1.1 and 3.10 | head | yes | grids; action through coordinates, 3.10(c)–(d) |
| 2.3 | EllipticCurveEnvironments §§1.1, 2.5, 2.6, 3.10 and 4.11 | head | yes | lead, μ = ε·φ (2.5); lead has no zero, lead(0) = 1, period law (2.6(c)); 4.11(c)–(d) |
| 2.3 | EllipticCurveEnvironmentsPartII 2.7 | design | yes | (a)–(b) disc function |
| 2.3 | EllipticCurveEnvironmentsPartII 2.8 | design | yes | (a) quadratic functions |
| 2.3 | EllipticCurveEnvironmentsPartII 3.11 | design | yes | (a) r = g(lead(u))/lead(u′); (b) r(x+y)r(x−y) = r(x)²r(y)² |
| 2.3 | EllipticCurveEnvironmentsPartII 4.14 | design | yes | (b) slack; (c) Z; (d) |
| 2.3 | LocalDifferentsThroughEmbeddings 1.1 | design | yes | (d) |
| 2.3 | LocalDifferentsThroughEmbeddings 4.10 | design | yes | absolute values at worlds |
| 2.3 | LocalDifferentsThroughEmbeddings 4.11 | design | yes | (a) place_K(w) = place_K(w′) iff w = w′·g, g fixing K |
| 2.4 | LocalDifferentsThroughEmbeddings 4.12 | design | yes | (b) monotone, invariant; (c) asum(log\|x\|) = 0 |
| 2.4 | EllipticCurveEnvironmentsPartII 2.8 | design | yes | (a) |
| 2.4 | EllipticCurveEnvironmentsPartII 4.14 | design | yes | (b) |
| 2.4 | HeightsRationalPointsAndObstructions Layer 0 (§0.36) | added by this package | yes | the unit; last unit of the layer on main is 0.35, no 0.36 on main (C02) |
| 2.5 | LocalDifferentsThroughEmbeddings 2.3 | design | yes | (e) isometry on padAlg e; (f) density for every K ∈ Amb |
| 2.5 | LocalDifferentsThroughEmbeddings 4.10 | design | yes | (a) \|n\|_w |
| 2.5 | EllipticCurveEnvironments §§3.9 and 3.10 | head | yes | 3.9(c) x(P) = x(Q) iff P = ±Q |
| 2.5 | EllipticCurveEnvironmentsPartII 2.7 | design | yes | (a); (d) every ξ is x(P) |
| 2.5 | EllipticCurveEnvironmentsPartII 4.14 | design | yes | (b) |
| 3.6 | LocalDifferentsThroughEmbeddings 1.1 | design | yes | (e) |
| 3.6 | LocalDifferentsThroughEmbeddings 1.2 | design | yes | (f)–(g) actions |
| 3.6 | LocalDifferentsThroughEmbeddings 2.3 | design | yes | (a); (d) e′⁻¹∘e fixes padQ e |
| 3.7 | LocalDifferentsThroughEmbeddings 1.2 | design | yes | (e), (f)–(h) with F = ℚ a number field |
| 3.8 | LocalDifferentsThroughEmbeddings 1.2 | design | yes | (b)–(c) |
| 3.9 | EllipticCurveEnvironments §1.1 | head | yes | (b) |
| 3.9 | LocalDifferentsThroughEmbeddings 1.1 | design | yes | (e) |
| 3.9 | LocalDifferentsThroughEmbeddings 1.2 | design | yes | (c) index = degree |
| 3.10 | LocalDifferentsThroughEmbeddings 2.3 | design | yes | (e) |
| 3.10 | LocalDifferentsThroughEmbeddings 2.4 | design | yes | (b) inertia e fixes padQ e |
| 3.10 | LocalDifferentsThroughEmbeddings 4.10 | design | yes | (a) \|n\|_w = 1 iff p ∤ n |
| 3.10 | LocalDifferentsThroughEmbeddingsPartII 1.1 | design | yes | law 2; consequence "Unram iff inertia fixes K" |
| 3.10 | LocalDifferentsThroughEmbeddingsPartII 1.3 | design | yes | the class holds |
| 3.10 | EllipticCurveEnvironmentsPartII 2.7 | design | yes | (b); (c) with √\|Δ\|_w, stated at every place over a prime, which 3.10(e) needs; (d) |
| 3.10 | EllipticCurveEnvironmentsPartIII 1.1 | not readable at this head | not checked | see Not verifiable |
| 3.11 | LocalDifferentsThroughEmbeddings 3.8 | design | yes | (b) statements 7 and 8, as quoted |
| 3.11 | LocalDifferentsThroughEmbeddingsPartII 1.1 | design | yes | law 9 |
| 3.11 | LocalDifferentsThroughEmbeddingsPartII 1.2 | design | yes | (e′) |
| 3.11 | LocalDifferentsThroughEmbeddingsPartII 1.3 | design | yes | |
| 3.11 | EllipticCurveEnvironmentsPartIII 2.9 | not readable at this head | not checked | see Not verifiable |
| 3.12 | LocalDifferentsThroughEmbeddings 3.8 | design | yes | (a) adelicCost |
| 3.12 | LocalDifferentsThroughEmbeddingsPartII 1.1 | design | yes | |
| 3.12 | LocalDifferentsThroughEmbeddingsPartII 1.3 | design | yes | |
| 3.13 | LocalDifferentsThroughEmbeddings 1.2 | design | yes | (b) ring maps K → ℂ_p are restrictions of pads |
| 3.13 | LocalDifferentsThroughEmbeddings 2.3 | design | yes | pads |
| 3.13 | LocalDifferentsThroughEmbeddings 2.4 | design | yes | (a) localDiff |
| 3.13 | EllipticCurveEnvironmentsPartII 2.7 | design | yes | ρ |
| 3.13 | PressureLawsAndTaggedPackets Conventions | head | yes | R_K |
| 3.13 | PressureLawsAndTaggedPacketsPartIII Conventions | head | yes | Unram, diffLog |
| 4.14 | LocalDifferentsThroughEmbeddings 1.2 | design | yes | (a)–(c) |
| 4.15 | EllipticCurveEnvironments §§3.9, 3.10 and 4.11 | head | yes | 3.9(c)–(d); 3.10(a)–(d) |
| 4.15 | EllipticCurveEnvironmentsPartII 3.13 | design | yes | every theta model carries a metric datum |
| 4.15 | EllipticCurveEnvironmentsPartIII 3.10 | not readable at this head | not checked | |
| 4.15 | EllipticCurveEnvironmentsPartIII 3.11 | not readable at this head | not checked | |
| 4.15 | EllipticCurveEnvironmentsPartIII 3.13 | not readable at this head | not checked | |
| 4.15 | EllipticCurveEnvironmentsPartIII 4.17 | not readable at this head | not checked | |
| 4.15 | LocalDifferentsThroughEmbeddings 1.1 | design | yes | |
| 4.15 | LocalDifferentsThroughEmbeddings 3.5 | design | yes | (c) ht = psum of log⁺ |
| 4.15 | LocalDifferentsThroughEmbeddings 4.12 | design | yes | (a)–(b) |
| 4.16 | LocalDifferentsThroughEmbeddings 1.1 | design | yes | |
| 4.16 | LocalDifferentsThroughEmbeddings 1.2 | design | yes | (b) a pad e₀ with e₀∘j₀ = i |
| 4.16 | LocalDifferentsThroughEmbeddings 2.3 | design | yes | |
| 4.16 | PadicPeriodRings §1.1 | main | yes | isometric extension of a Galois automorphism to ℂ_p |
| 4.17 | LocalDifferentsThroughEmbeddings 1.2 | design | yes | (b) |

Compared-only citations, all found on main with the content the README gives them: HeightsRationalPointsAndObstructions §§0.19–0.21 (the form of §0.21 is unhalved, as the unit's last sentence needs), 0.24 and 1.18; EllipticCurves Layer 2, §§4.2, 4.3(i) and 7.1; ExplicitNumberFields §0.7; SchemeAndStackFoundations §3.6; TateShafarevichFiniteness §3.1 and its Checks.

The dependency check:

```text
depcheck: 174 roadmaps, 1018 edges, 0 problem(s)
```

The section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against ece30e3883f1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The section check read only EllipticCurveEnvironments at its head; the four suppliers cited without a sign (N01) were checked by hand, in the table above.

## The supplier addition

`additions/quadratic-cauchy-schwarz.md`, HeightsRationalPointsAndObstructions §0.36. It belongs to Layer 0 (it complements §0.21 and rests on nothing later); the layer's last unit on main is §0.35 and no heading, label or sentence of that README names 0.36; the unit has the form of §0.35 (a `###` heading, one paragraph ending in an inline `*Needs:*`, a `**Checks.**` list), no source line and no record line. Its statement follows from what its Needs line cites: `TauCeti.QuadraticMap.ofParallelogram` (pin, TauCeti/LinearAlgebra/QuadraticForm/OfParallelogram.lean), `Rat.denseRange_cast` and `discrim_le_zero` (pin; the latter asks only ∀ x, 0 ≤ a·(x·x) + b·x + c). It is in the supplier's generality (any abelian group, any nonnegative real quadratic function). Not already stated: `LinearMap.BilinForm.apply_sq_le_of_symm` is for a form over an ordered ring with values in that ring, and no Cauchy–Schwarz for the canonical height or for a polar form is in the pinned Tau Ceti or in the supplier. The supplier's `Suggested.lean` states headlines only, so no declaration is owed. The three Checks were recomputed (table above; on a finite group n²q(x) = q(nx) = q(0) = 0).

## Copyright, licences and scope

Source independence: 15 passages compared with 2 sources (the docstrings and declarations of SF/Twist/Defs.lean, SF/Twist/Approx.lean, SF/Base.lean and SF/Descent/Bounded.lean against 3.6, 3.13, 1.1, 4.17 and the docstrings of `Suggested.lean`; Definitions 1.2 and 2.2 and Proposition 2.4 of the manuscript against the eight differences), none shared beyond formulas and names; largest share OAI26lib, 17 of 17 section locator lines (the manuscript's 5 locators serve the comparison only); contents compared with OAI26lib: the four layers correspond to its file Base and its folders Green with Pad, Twist, and Descent with Statement, and the sections to its files, a division the filed text fixes and whose order the Needs lines force (reported to the human reviewers).

Research link: The headlines are the first steps of the formal proof, in the OpenAI Math Release collection (OpenAI, 2026; unrefereed), of the finiteness of Tate–Shafarevich groups of elliptic curves over ℚ, the case of TateShafarevichFiniteness the collection formalises; they meet the classical Ш of Tau Ceti (after Silverman, X.4). Rests on the README Summary and OAI26lib SF/Descent/Bounded.lean and SF/Statement.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for the OpenAI collection (openai/math, lean/OAI/NumberTheory/ShaFiniteness, read at commit 25d68c0; no refereed source carries the headlines). Field: number theory. Personal mathematics: source author OpenAI, no match with the pull request's author. Fit: lands on Tau Ceti's `WeierstrassCurve.sha` and canonical height.

## Verified sound

- Declarations read: 11 of 11 in `Suggested.lean`, with the two examples; each compared with its README clause and with the elaborated type.
- Targets read: all 17 sections (1.1–4.17) with every clause, Check and route, the Conventions, the comparison with the manuscript and the supplier contracts; 719 lines.
- Library declarations: 36 Mathlib and Tau Ceti names opened at the pins (14 and 22), all present with the statements the README gives them; the basic Mathlib carriers it also names (`ZMod`, `Filter.comap`, `Filter.atTop`, `IntermediateField.adjoin`, `Matrix.GeneralLinearGroup`, `AlgebraicClosure`, `krullTopology`, `IsLocallyConstant`, `addOrderOf`, `QuotientAddGroup.mk`) were not opened one by one (opened, among others: `Filter.tendsto_pow_atTop`, `Subgroup.exists_index_le_card_of_leftCoset_cover`, `MulAction.index_stabilizer`, `NumberField.finite_of_discr_bdd`, `WeierstrassCurve.Affine.Point.naiveHeight_eq_logHeight₁`, `WeierstrassCurve.Affine.canonicalHeightQuadratic_eq_iff`, `NumberField.absLogHeight₁_eq_div`, `WeierstrassCurve.sha`, `WeierstrassCurve.mem_sha_iff`, `WeierstrassCurve.finite_torsionBy_sha`, `TauCeti.groupCohomology.index_nsmul_eq_zero_of_map_eq_zero`).
- Locators verified: OAI26lib SF/Base.lean (all names of 1.1; constants and tag, horiz, IsEdge), SF/Twist/Defs.lean (Twist, twist, Defined, Killed, Hard, field), SF/Twist/Approx.lean (Input, Fine, Often, Approx, field by field), SF/Seed/Approx.lean (approx), SF/Descent/Class.lean (the names of 4.14), SF/Descent/Frame.lean (Frame, exists_frame), SF/Descent/Bounded.lean (four names; the statements of finite_period and reduceToUnbounded), SF/Statement.lean (Sha, MainStatement: finiteness for every elliptic W, as (LE)), SF/Twist/Hard.lean and SF/Twist/ZeroCost.lean (names), SF/Descent/Local.lean (names); OAI26TSF (1.1) and Definition 1.2 on printed p. 2, Definition 2.2 on p. 17, Proposition 2.4 on p. 18, and differences 2–7 against those two statements.
- Checks tested: the 49 Check bullets of the README and the 3 of the unit were each read against their section; those that carry a value were recomputed (table above); none false, none vacuous.
- Sibling citations checked: 64 Needs-line citations, 58 found and stating what is used, 6 not readable (one supplier); 5 compared-only suppliers on main.
- Policy: no pull-request number, no `lemma`, no `set_option`, no machine path, every section with a Needs line and a locator; the change is the folder and one supplier unit.
- Filed text: 18 sections compared; departures: none (§§1, 6, 8 and 14 are carried as `corrected: F01` of the design repair, checked against that finding: the filed owners AbelianTorsorPointsPartV and AmbientAbelianVarietiesPartV take these notions from this roadmap; §4(c) is carried as the citation of the addition, §13(c) states Often here because no roadmap LocalDifferentsThroughEmbeddingsPartIII exists on main, at an open head or on the board; statuses T1 and "definitions" as filed; the end goal opens the Summary).

## Not verifiable

- The six clauses cited from EllipticCurveEnvironmentsPartIII (1.1(e), 2.9(d), 3.10, 3.11, 3.13(b)–(c), 4.17(a)): no text of that roadmap exists on main, at an open head or in this board head's packages (its folder holds a triage and three design reviews). 3.10(b) and (e), 3.11(a) and 4.15(a)–(b) rest on them, and through the frame of 4.15(b) so do 4.16(d)–(i) and 4.17(d)–(e). The statements themselves are classical (prime-to-p torsion meets the kernel of reduction trivially; an index lemma; a short integral model after a rational change of variables) and I found nothing false in how they are used.
- "Proved by a closed term" for the collection's declarations (Conventions, Statuses): nothing was built; I read statements, not proofs.
- OAI26lib files not opened: Green/Local, Green/Height, Green/Clear, Green/Defined, Pad/Sample, Pad/Dense, Twist/Basic, Twist/Field, Twist/Hull, Twist/Grid, Twist/Inertia, Twist/GridBounds, Twist/Zero, Descent/Eval, Descent/Lift, Comparator, RankCircuits/Place/Wild: their declaration names were not checked one by one.
- The clauses argued here with no counterpart in the collection (2.3 and 2.4 Remarks, 3.8(d), 3.10(e), 3.12(d), 4.15(c)–(d), 4.16(f)–(i), 4.17(e)) were checked by hand only, as recorded in the table.

## Source issues

- none

## For the human reviewers

- **Not tested / supplier.** EllipticCurveEnvironmentsPartIII is cited in 3.10, 3.11 and 4.15 but is in no line of `merge-order/ORDER.txt` and has no design at this head (three design reviews, each asking for changes); its six cited clauses were not read.
- **Scope.** Both sources (OAI26TSF, OAI26lib) are machine-written and unrefereed (`sources.toml`, References); the scope rests on maintainers' decision 1 alone.
- **Scope.** The three Lean statements (4.16(i), 4.17(e)) and the definitions of 4.15(d) are the roadmap's own transports to Mathlib's W(ℂ), "argued here", with no counterpart in the collection's Lean.
- **Licence.** `Twist` in `Suggested.lean` has the same eight fields in the same order as the structure Twist of openai/math, lean/OAI/NumberTheory/ShaFiniteness/Twist/Defs.lean (Apache-2.0), with other names and Mathlib's W(ℂ) as carrier.
- **Arrangement.** Layers 1–4 correspond to the library's Base file and its Green/Pad, Twist and Descent folders, and sections to its files; the filed text (board issue 42643, §§1–17) prescribes this division.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2cfe5a61c9eaad9c0cbe6c297fcbec6e4134c2d3", "job": "RT-EllipticCurveTorsorPoints~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->

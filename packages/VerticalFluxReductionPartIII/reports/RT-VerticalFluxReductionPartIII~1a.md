<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47451#issuecomment-8113451107 -->
Red team round 1 pass a (claude) of 87d0922

Verdict: accepted

**Source independence:** 8 passages compared with 2 sources (five of OAI26TSF: Theorem 12.3, "Lifting cuts to the original category", Definitions 12.4 and 12.6, "Additivity of flux on intervals"; the docstrings of three files of OAI26lib), none shared beyond formulas; OAI26BSD compared by its three titles only; largest share OAI26lib, 18 of 33 section locators; contents compared with OAI26lib (it has no table of contents; its 26 files against the 18 sections): independent, the sections are not one to one with the files (2.7 and 2.8 divide one file, 2.4 and 2.5 share one, 3.11 takes three) and their order is forced by the needs lines 1.1 → 1.2 → 1.3 → 2.4 → … → 3.12 → 4.13 and 4.14 → … → 4.18.

**Research link:** 4.18 is the reduction that the formal proofs accompanying OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields" (its Theorem 12.3) and "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ" (its Theorem 3.65) apply; both are unrefereed. Rests on the README's Summary and OAI26TSF §12.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for OAI26lib (openai/math, folder lean/OAI), which carries every section; the two preprints are unrefereed. Field: mathematics. No author of a cited text matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Four small corrections and two format notes, none blocking. Every statement of 1.1–4.18 and of the unit added to RegretMinimizationAndEquilibria was recomputed (table below); every supplier section cited on a `*Needs:*` line was opened and states what is used; every source locator was opened.

## C01 — Sections 3.10 and 3.11 use the stone and the one-point wire pt of 2.9, which their needs do not list

An implementer who builds 3.10 or 3.11 from its `*Needs:*` line has no definition of two objects in its statement. 3.10 defines eye : V → V^pt and its clause (c) concludes "every element of the stone is act(α)(y)"; 3.11(b) defines compile(f) : stone → stone, 3.11(d) says id + id is injective on the stone, and the third Check of 3.11 uses dim stone = 1. The wire pt = ★Unit and the stone = room(pt) are defined in the opening of 2.9, and dim stone = 1 is 2.9(a). The needs of 3.10 (line 359) are 1.2, 1.3, 2.7 and 2.8, and those of 3.11 (line 385) are 2.8 and 3.10, so 2.9 is reached by neither, directly or through the other.

The smallest change: add 2.9 to the `*Needs:*` line of 3.10 and to the sentence for 3.10 in the Dependencies of Layer 3 (3.11 then reaches it through 3.10). No cycle arises: 2.9 needs 1.1, 1.3 and 2.7 only.

## C02 — The second half of the Check "The rounds are enough" of 4.16 does not show that fewer rounds fail

The Check says that with Ej_9 rounds the bound Ej_9^(1/2)·|tests|ₕ^(1/2)·Ej_8 exceeds Ej_9/Ej_9 = 1 "and the comparison would fail". That sentence is true of the comparison with rounds/Ej_9, but a reader takes it as a negative control for the choice of Ej_10, and it is not one: what 4.17(c) needs is pay_j(y) ≤ 4·target_j·width(y), and with Ej_9 rounds width(y) ≥ Ej_9/Ej_8, so it suffices that (Ej_9·|tests|ₕ)^(1/2)·Ej_8 ≤ 4·Ej_5^(−k)·Ej_9/Ej_8, that is |tests|ₕ·Ej_8⁴·Ej_5^(2k)/16 ≤ Ej_9, which holds by (Z1) and (Z2). So the mixing would go through with Ej_9 rounds.

The smallest change: say in the Check that it is the stated threshold tier_10/tier_9 of 4.16(c) that the bound meets, and drop "and the comparison would fail", or replace the control by one that does fail (a number of rounds below |tests|ₕ·Ej_8⁴·Ej_5^(2k)/16, for instance Ej_7 rounds).

## C03 — The hypothesis M ≥ 1 of the second statement of the added section is not needed, as its own last Check shows

In the unit added to RegretMinimizationAndEquilibria (§1.6, "histograms suffice", and `hM : 1 ≤ M` of `pureResponse_of_histogram`), and in the contract for §1.6 at the end of the README, the hypothesis M ≥ 1 is carried as filed. At M = 0 the only h is 0, the histogram hypothesis gives a response c with 0 ≤ −n·R, so R ≤ 0, and |u(c, x)| ≤ R forces R = 0 and u = 0; every weight then has that response with weighted payoff 0. The implication therefore holds for every M ∈ ℕ, which the unit's Check "M = 0" already says. The route written (μ = M/Σ w) is the one that needs M ≥ 1, not the statement.

Would the author drop `hM` and treat M = 0 in the route by that Check, or keep the hypothesis and say in the statement that it is kept only because the case M = 0 is degenerate? Either is true; the filed text has M ≥ 1.

## C04 — The route of 4.14(b) says that slips are browsable without naming how the dependent pair is reached

A slip at I is a pair (σ, u) with u : N → Sub obj(σ), a type that depends on σ. The route (line 468) says "sectors and tables of cuts are browsable (VerticalFluxReductionPartII §4.16(c))"; that clause gives Sub X, the sectors of X, I → Sub X for testable I, products, and images under legal maps that reach every legal point, and a type of dependent pairs is none of these as it stands. A section whose status says the route is complete leaves the reader to find the map.

It exists: send (σ, w), with w : N → Sub V^I, to (σ, i ↦ down_σ(w(i))); it is legal, and it reaches every legal slip because down(up U) = U (HyperfiniteLengthCategoriesPartVI §4.14(a), which the Conventions already cite for sectors). The smallest change is that sentence in the route of (b), with HyperfiniteLengthCategoriesPartVI 4.14 added to the needs of 4.14.

## N01 — The row for tier_n in the table of constants gives its range as 4.13–4.17, while tier_6 enters at 1.1(b) (the gain of the band) and in 1.3.

## N02 — RegretMinimizationAndEquilibria says under its downstream consumers that no roadmap on main consumes its targets; once the unit is applied and this roadmap is ported that sentence is out of date. The supplier's list of consumers may take a sentence naming this roadmap and §1.6 when the unit is applied.

## The statements, recomputed

Suggested.lean declares nothing (one module docstring, five headline theorems named as not statable, each with the carriers it lacks; I searched the pinned Mathlib and Tau Ceti for length categories, plates and strictifications: the only hit is the strictification of A∞-algebras under `TauCeti/Algebra/Homology/AInfinity/Algebra/Strictification`, an unrelated notion; and no open roadmap or roadmap on main states tight codes, the compiled graph or the one-cell room). The two declarations of the package are those of the unit added to RegretMinimizationAndEquilibria; both carry all their binders in their own signatures (`{X C : Type*} [Fintype X] [Nonempty X]`, `u`, `R`, `hu`, and `hresp`, `K`, respectively `M`, `hM`, `hhist`), and no section variable is in scope where they are appended.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.6 (i), `pureResponse_approach` | K = 0; n = 1, u ≡ −1, R = 1, K = 5; C = {c}, u ≡ 1; C empty | 0 ≤ 0; (max(−5, 0))² = 0 ≤ 5; hypothesis fails at w = 1 (n > 0) and the conclusion n·K² ≤ K·n fails for K ≥ 2; hypothesis fails at w = 0 (no response) | true; the induction step is (max(a + y, 0))² ≤ max(a, 0)² + 2·max(a, 0)·y + y², summed with cross term ≤ 0 and Σ y² ≤ n·R² | none |
| §1.6 (ii), `pureResponse_of_histogram` | X = Fin 2, M = 3, w = (1, 1); M = 1 with payoffs (0, 1), (1, 0) and no slack; M = 0 | μw = (3/2, 3/2), h = (2, 1), \|h − μw\| = 1/2, μ·Σ w·u ≤ Σ h·u + n·R ≤ 0; without the slack both responses give 1 > 0 at w = (1, 1); at M = 0, R = 0 and u = 0 | true, also without M ≥ 1 | C03 |
| 1.1(a)–(c) | x = s^I, x = n^I, I = ∅, I = [2] | slack(s^I) − 0 − 0 = slack(s^I); level(n^I) = res\|I\|ₕ·step/step; rival(n^I) = slack(s^I) − res\|I\|ₕ; identity (c) is (pot(n^I) − pot(s^I) − (pot(x) − pot(s^I)))/step | true | none |
| 1.1(b), (d) | the bounds on step | step ≥ Ej_5^(−k)/(40·Ej_6) ≥ Ej_6^(−3) since 40·Ej_5^k ≤ Ej_6²; step ≤ dim V − sf(s.lo); slack(s^I) ≤ res\|I\|ₕ·(8/tier_6 + ε/step) with Ej_5^k·8/Ej_6 tiny at EjS_5 | true | none |
| 1.2(a)–(d) | (x, x ⊓ w; w, x ⊔ w); x = w = n^I; lengths of s^pt, n^pt, n^[2] | supermodularity of left on lower and of right on upper cuts; defect of level in [0, 0]; 0, 1, 2 | true | none |
| 1.3(a) | w = (y.lo ⊓ x.hi, y.lo ⊔ x.hi); I = ∅ | right = left + pr − 2·dim (from left_t = sf + (1 − t)·dim, right_t = sf + pr − (1 + t)·dim), so pot(w) − pot(x) ≥ left(y.lo) − left(x.lo) + excess; 0 = 16·0 | true | none |
| 1.3(b) | x = y; x ≤ y with y.lo = x.lo | width: 0 ≤ₐ 0; absorption with D(y.lo, x.lo) = 0 gives equal lengths; cash from bank since a positive residue is not tiny; 2·D/step < 2·Ej_6³·Ej_8^(−j) | true | none |
| 2.4(a)–(c) | U = ⊥, ⊤; I = ∅; x with x.lo not above s^I.lo | reveal(⊥) = env(s^I), reveal(⊤) = env(n^I); up(down env x) = env(s^I) ⊔ (env(n^I) ⊓ env x) = env x for s^I ≤ x ≤ n^I; no code for x outside; for meets W = wrap(release ⋀v) ≤ ⋀v and reveal(⋀v) ≤ reveal(W) | true | none |
| 2.5(a)–(d) | α = 0, α = id | ⊥ codes s^J and U codes x, length(x) + 0 = length(x); U codes x and ⊥ codes s^I, 0 + length(x) = length(x); μ(q + j) ≤ μ(q) + tiny by submodularity | true | none |
| 2.6 | plate axioms of VerticalFluxReduction §3.7(a) one by one; α = 0, id in the split | ℓ(⊥) = length(s^A) = 0; ℓ(⊤) = res\|A\|ₕ; split = 2.5(c); products = 2.5(c)–(d) | true | none |
| 2.7 | A = ∅, pt; x = s^A; x, y with x.lo = y.lo | dim room = 0, 1; read(s^A) = ⊥; D(x.lo, x.lo ⊓ y.lo) = dim x.lo − dim(x.lo ⊓ y.lo) = D(x.lo, y.lo), so post(x) = post(y) | true | none |
| 2.8 | α = id, α = 0 | post(x ⊔ s^A) = post(x), kernel of dimension 0; post(s^B) = ⊥, kernel of dimension length(x) | true | none |
| 2.9 | I = ∅, pt, [2]; the clauses of a vertical arrow and of equipment in ExtractionOfGaussianFlags §§2.3(b), 2.5(b) one by one | dims 0, 1, 2 on both sides; ledgerD ≤ EjS_5 < G; D(n^A.lo, s^A.hi)/unit ≤ 16·res\|A\|ₕ; width from 1.3(b); iterCap ≼ A from the regime | true | none |
| 3.10 | F = eye, F = 0, f = 0 | track = n^pt, trace = ⊤; track = s^A, trace = ⊥; return fails for f = 0 where dim ker = dim V is not tiny; D(P, y.lo) ≤ dim ker f + D(y.lo, P) | true | C01 |
| 3.11 | f = id, 0, c·id for standard c | compile = id, 0, c·id; injectivity excluded for 0 on the stone of dimension 1; bijection of act(fst) from the kernel clause at f = id and the onto clause | true | C01 |
| 3.12 | zero action; identity + identity; the clock | not active once a ready table exists; entry 2 is no scalar (entries bounded by 1 in ObstructionToMixingPartII §0.24(a)); q_c^(2^20) = Q_510000000 = Ej_0, 2^20 = 1048576 | true | none |
| 4.13 | the size and the price of a delivery | dim obj(x) ≥ (Ej_6^(−3)/2)·(Ej_0^(−k)/2) > 2/Ej_7; pr(x.hi) − pr(x.lo) ≤ 2·D(w₁.lo, w₀.hi) is cash for (w₀, w₁) | true | none |
| 4.14 | N = ∅, N = {i}; I = pt in (c); I = ∅ in (c) | β; max(β, φ(i)); padding; the empty stack has all four quantities 0 | true | C04 |
| 4.15 | the five comparisons of (a); (b); (c) | 1/Ej_7 − 1/Ej_9 ≥ 1/(2·Ej_7) ≥ 1/Ej_8; (1/Ej_7 − 1/Ej_9)/100 ≥ 1/Ej_9 iff 101·Ej_7 ≤ Ej_9; sales = (pr(σ.hi) − pr(σ.lo) − 6·width)·denom ≤ −4·width·denom ≤ −4·Ej_19·Ej_5^(−k)/Ej_7 ≤ −Ej_11 | true | none |
| 4.16 | (a) against §1.6 with C the histograms; the count of histograms; (c) | hypothesis at c = h is Σ_x h(x)·u(h, x) ≤ −n·R; (EjN_19 + 1)^\|tests\| ≤ exp(2·\|tests\|·log Ej_19) ≤ exp(Slack_550000000^(k+21)) ≤ Cloud_2, using Ejbits_19 = Qbits_K^20 and Qbits_K ≤ 2·log Q_K ≤ Q_0 ≤ Q_(K−1) ≤ Slack_i; (Ej_10·\|tests\|)^(1/2)·Ej_8 ≤ Ej_10/Ej_9 − 1 follows from \|tests\|·Ej_8²·Ej_9² + 2·Ej_9 ≤ Ej_10 | true | C02 |
| 4.17 | (a), (b), (c) | warn ≤ 2·tier_10·tier_15 ≤ tier_16; charge ≤ Ej_16·Ej_19/Ej_21, spill ≤ Ej_16·Ej_19/(2·Ej_14·Ej_20), both tiny at EjS_17; 4·target_j·width ≥ 4·Ej_5^(−k)·Ej_10/Ej_8 ≥ Ej_10/Ej_9 | true | none |
| 4.18 | the two conjuncts against VerticalFluxReductionPartII §1.3(b); the job built from a setup | (P) is its §2.8; (A) is Answer(a, θ) of its §1.3(a) clause for clause (synchronized ends and emitted cuts, 10·target_j·dim, 1 ≤ dim, penalty ≤ dim/100) | true | none |
| Conventions, three witnesses | level of the north at pt and [2]; the matrix with entry 1 at row 0, column 1; ⊥ and ⊤ as codes | 1 and 2; (x₁, 0), the transposed reading (0, x₀); s^I and n^I | true | none |

## The supplier citations of the needs lines

"board design" means the design of that roadmap in the board's packages folder; "open head" the head of the open pull request that adds the roadmap.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | VerticalFluxReduction 2.5 | yes (board design) | yes | sector image/preimage/power, mass, tl, dim obj(through) ≤ tl; env, open; up/down; pavilion |
| 1.1 | VerticalFluxReductionPartII 1.1 | yes (board design) | yes | regime (a); synchronized, good, price_j, total (d) |
| 1.1 | VerticalFluxReductionPartII 1.2 | yes (board design) | yes | validity (dim V, tests, targets); setups with the doubling clause |
| 1.1 | VerticalFluxReductionPartII 3.9 | yes (board design) | yes | jobs, berths, base^I, moves, act(F) a move, good maps are moves |
| 1.1 | VerticalFluxReductionPartII 3.10 | yes (board design) | yes | score axiom along moves, supermodular, v(a^I, U^I) = res|I|·v(a, U), packings |
| 1.1 | VerticalFluxReductionPartII 3.11 | yes (board design) | yes | prices, security, safe closed under ⊓ ⊔, test pages, rated berths (|I| ≤ EjN_12) |
| 1.1 | VerticalFluxReductionPartII 4.12 | yes (board design) | yes | left_t, right_t = left_t + pr − 2·dim, pot_t, peaks on powers, criterion (e) |
| 1.1 | VerticalFluxReductionPartII 5.18 | yes (board design) | yes | guarded sectors; page band with its four clauses |
| 1.1 | HyperfiniteLengthCategories 4.11 | yes (board design) | yes | closure rules of legality |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | yes (board design) | yes | orders of magnitude |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes (board design) | yes | scales, moderate and tiny (d) |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes | R_G, val, res |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.7 | yes (board design) | yes | lifts of legal residue families (b); small types (d) |
| 1.1 | HyperfiniteLengthCategoriesPartII 5.14 | yes (board design) | yes | Q_i, Slack_i, Cloud_i, Ej_j; Ej_0 = Slack_0 = Q_K; Ejbits_j = Qbits_K^(j+1) |
| 1.2 | VerticalFluxReduction 2.5 | yes (board design) | yes | sector image/preimage/power, mass, tl, dim obj(through) ≤ tl; env, open; up/down; pavilion |
| 1.2 | VerticalFluxReductionPartII 3.9 | yes (board design) | yes | jobs, berths, base^I, moves, act(F) a move, good maps are moves |
| 1.2 | VerticalFluxReductionPartII 3.10 | yes (board design) | yes | score axiom along moves, supermodular, v(a^I, U^I) = res|I|·v(a, U), packings |
| 1.2 | VerticalFluxReductionPartII 4.12 | yes (board design) | yes | left_t, right_t = left_t + pr − 2·dim, pot_t, peaks on powers, criterion (e) |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | yes (board design) | yes | orders of magnitude |
| 1.2 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes | R_G, val, res |
| 1.2 | HyperfiniteLengthCategoriesPartII 2.7 | yes (board design) | yes | lifts of legal residue families (b); small types (d) |
| 1.3 | VerticalFluxReduction 2.5 | yes (board design) | yes | sector image/preimage/power, mass, tl, dim obj(through) ≤ tl; env, open; up/down; pavilion |
| 1.3 | VerticalFluxReductionPartII 3.11 | yes (board design) | yes | prices, security, safe closed under ⊓ ⊔, test pages, rated berths (|I| ≤ EjN_12) |
| 1.3 | VerticalFluxReductionPartII 4.12 | yes (board design) | yes | left_t, right_t = left_t + pr − 2·dim, pot_t, peaks on powers, criterion (e) |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.2 | yes (board design) | yes | scales, moderate and tiny (d) |
| 1.3 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes | R_G, val, res |
| 1.3 | HyperfiniteLengthCategoriesPartII 5.14 | yes (board design) | yes | Q_i, Slack_i, Cloud_i, Ej_j; Ej_0 = Slack_0 = Q_K; Ejbits_j = Qbits_K^(j+1) |
| 1.3 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | D(U, V) = dim U − dim(U ⊓ V) defined here; detection (a), (b), modularity (d) |
| 1.3 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (board design) | yes | dim ΠU = Σ dim U_i (c); dim Π A_i = Σ dim A_i (d) |
| 1.3 | HyperfiniteLengthCategoriesPartVI 4.14 | yes (board design) | yes | sectors, obj, up, through; dim obj(through(a, b)) = D(b.lo, a.hi) |
| 2.4 | ExtractionOfGaussianFlags §1.1 | yes (open head) | yes | powers (a); isomorphisms of powers incl. X^pt ≅ X (d) |
| 2.4 | VerticalFluxReduction 2.5 | yes (board design) | yes | sector image/preimage/power, mass, tl, dim obj(through) ≤ tl; env, open; up/down; pavilion |
| 2.4 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | objects, cuts, hull (d) |
| 2.4 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | rank–nullity on subobjects (c); D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.4 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | injective and surjective maps |
| 2.4 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (board design) | yes | subobjects as objects, quotients, dims (a) |
| 2.4 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (board design) | yes | hyperfinite products and meets |
| 2.5 | VerticalFluxReduction 1.1 | yes (board design) | yes | Mat_D(I, J), act, naturality f^I∘act(A) = act(A)∘f^J |
| 2.5 | VerticalFluxReduction 1.2 | yes (board design) | yes | wires, A × B, ΠW, knobs, run, ψ_W with run(eval_i) |
| 2.5 | VerticalFluxReduction 2.5 | yes (board design) | yes | sector image/preimage/power, mass, tl, dim obj(through) ≤ tl; env, open; up/down; pavilion |
| 2.5 | VerticalFluxReductionPartII 3.9 | yes (board design) | yes | jobs, berths, base^I, moves, act(F) a move, good maps are moves |
| 2.5 | HyperfiniteLengthCategoriesPartII 4.13 | yes (board design) | yes | telescoping over internal predicates (c) |
| 2.6 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes | mills: (ii) depth complete at N ≼ A; (iii) browse |
| 2.6 | VerticalFluxReduction 1.2 | yes (board design) | yes | wires, A × B, ΠW, knobs, run, ψ_W with run(eval_i) |
| 2.6 | VerticalFluxReduction 2.5 | yes (board design) | yes | sector image/preimage/power, mass, tl, dim obj(through) ≤ tl; env, open; up/down; pavilion |
| 2.6 | VerticalFluxReduction 3.7 | yes (board design) | yes | plate axioms, strictification, theorem (c), identification (d) |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | objects, cuts, hull (d) |
| 2.6 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (board design) | yes | hyperfinite products and meets |
| 2.7 | RestrictionSpacesOfStations §3.13 | yes (open head) | yes | whole objects; zone as subobject; byMap and its laws |
| 2.7 | VerticalFluxReduction 3.7 | yes (board design) | yes | plate axioms, strictification, theorem (c), identification (d) |
| 2.7 | HyperfiniteLengthCategories 3.8 | yes (board design) | yes | testable types are retracts of probes (d) |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | D(U, V) = dim U − dim(U ⊓ V) defined here; detection (a), (b), modularity (d) |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (board design) | yes | subobjects as objects, quotients, dims (a) |
| 2.8 | RestrictionSpacesOfStations §3.13 | yes (open head) | yes | whole objects; zone as subobject; byMap and its laws |
| 2.8 | VerticalFluxReductionPartII 3.9 | yes (board design) | yes | jobs, berths, base^I, moves, act(F) a move, good maps are moves |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | rank–nullity on subobjects (c); D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.9 | ExtractionOfGaussianFlags §2.3 | yes (open head) | yes | bands, vertical arrows (pass, unit, width bound), windows, live |
| 2.9 | ExtractionOfGaussianFlags §2.5 | yes (open head) | yes | recipients; equipment (ledgerD ≤ G < H, iterCap); no port |
| 2.9 | GlobalAndLocalRegisters §4.11 | yes (open head) | yes | depth completeness |
| 2.9 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes | mills: (ii) depth complete at N ≼ A; (iii) browse |
| 2.9 | RestrictionSpacesOfStations §3.13 | yes (open head) | yes | whole objects; zone as subobject; byMap and its laws |
| 2.9 | VerticalFluxReduction 1.2 | yes (board design) | yes | wires, A × B, ΠW, knobs, run, ψ_W with run(eval_i) |
| 2.9 | VerticalFluxReductionPartII 1.1 | yes (board design) | yes | regime (a); synchronized, good, price_j, total (d) |
| 2.9 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer and quotation |
| 2.9 | HyperfiniteLengthCategoriesPartII 5.14 | yes (board design) | yes | Q_i, Slack_i, Cloud_i, Ej_j; Ej_0 = Slack_0 = Q_K; Ejbits_j = Qbits_K^(j+1) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | D(U, V) = dim U − dim(U ⊓ V) defined here; detection (a), (b), modularity (d) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (board design) | yes | dim ΠU = Σ dim U_i (c); dim Π A_i = Σ dim A_i (d) |
| 3.10 | VerticalFluxReduction 1.1 | yes (board design) | yes | Mat_D(I, J), act, naturality f^I∘act(A) = act(A)∘f^J |
| 3.10 | VerticalFluxReductionPartII 1.2 | yes (board design) | yes | validity (dim V, tests, targets); setups with the doubling clause |
| 3.10 | VerticalFluxReductionPartII 3.9 | yes (board design) | yes | jobs, berths, base^I, moves, act(F) a move, good maps are moves |
| 3.10 | VerticalFluxReductionPartII 5.18 | yes (board design) | yes | guarded sectors; page band with its four clauses |
| 3.10 | HyperfiniteLengthCategoriesPartIII 1.1 | yes (board design) | yes | precisions, ⊆[s] |
| 3.10 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | D(U, V) = dim U − dim(U ⊓ V) defined here; detection (a), (b), modularity (d) |
| 3.10 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | rank–nullity on subobjects (c); D(f(U), V) = D(U, f⁻¹V) (d) |
| 3.11 | VerticalFluxReduction 1.2 | yes (board design) | yes | wires, A × B, ΠW, knobs, run, ψ_W with run(eval_i) |
| 3.11 | VerticalFluxReductionPartII 3.9 | yes (board design) | yes | jobs, berths, base^I, moves, act(F) a move, good maps are moves |
| 3.12 | ObstructionToMixing §0.28 | yes (open head) | yes | environments (a) |
| 3.12 | ObstructionToMixingPartII §0.23 | yes (open head) | yes | stocks (d) |
| 3.12 | ObstructionToMixingPartII §0.24 | yes (open head) | yes | signed cell tables, scalars (a); Missing (b); Ready asks a signed cell table (e) |
| 3.12 | ObstructionToMixingPartII §1.1 | yes (open head) | yes | actions of an internal stock, laws asked on their classes only |
| 3.12 | ObstructionToMixingPartII §1.2 | yes (open head) | yes | closure (c)–(d) |
| 3.12 | ObstructionToMixingPartIII §6.20 | yes (open head) | yes | clock_G for EjS_2 ≤ G; n^(2^20) = Q_K; a clock of G |
| 3.12 | ObstructionToMixingPartIII §6.21 | yes (open head) | yes | Active (a); Veto (b) |
| 3.12 | ExtractionOfGaussianFlags §2.5 | yes (open head) | yes | recipients; equipment (ledgerD ≤ G < H, iterCap); no port |
| 3.12 | SamplingFromExpandingNets §1.1 | yes (open head) | yes | clocks at a scale, q = 2^L |
| 3.12 | SamplingFromExpandingNets §1.6 | yes (open head) | yes | nets, expansion, Port(c, V) (c) |
| 3.12 | VerticalFluxReductionPartII 1.1 | yes (board design) | yes | regime (a); synchronized, good, price_j, total (d) |
| 3.12 | VerticalFluxReductionPartII 1.2 | yes (board design) | yes | validity (dim V, tests, targets); setups with the doubling clause |
| 3.12 | VerticalFluxReductionPartII 3.9 | yes (board design) | yes | jobs, berths, base^I, moves, act(F) a move, good maps are moves |
| 3.12 | HyperfiniteLengthCategoriesPartII 5.14 | yes (board design) | yes | Q_i, Slack_i, Cloud_i, Ej_j; Ej_0 = Slack_0 = Q_K; Ejbits_j = Qbits_K^(j+1) |
| 4.13 | ExtractionOfGaussianFlags §2.3 | yes (open head) | yes | bands, vertical arrows (pass, unit, width bound), windows, live |
| 4.13 | ExtractionOfGaussianFlags §2.5 | yes (open head) | yes | recipients; equipment (ledgerD ≤ G < H, iterCap); no port |
| 4.13 | ExtractionOfGaussianFlags §2.6 | yes (open head) | yes | Output(P) (b) |
| 4.13 | ExtractionOfGaussianFlags §2.8 | yes (open head) | yes | no port and equipped imply Output(P) |
| 4.13 | ExtractionOfGaussianFlags §2.9 | yes (open head) | yes | templates: N, emit, penalty, stack, lift |
| 4.13 | VerticalFluxReduction 3.7 | yes (board design) | yes | plate axioms, strictification, theorem (c), identification (d) |
| 4.13 | VerticalFluxReductionPartII 3.11 | yes (board design) | yes | prices, security, safe closed under ⊓ ⊔, test pages, rated berths (|I| ≤ EjN_12) |
| 4.13 | VerticalFluxReductionPartII 5.18 | yes (board design) | yes | guarded sectors; page band with its four clauses |
| 4.13 | VerticalFluxReductionPartII 5.19 | yes (board design) | yes | band theorem (e) |
| 4.13 | HyperfiniteLengthCategoriesPartII 5.14 | yes (board design) | yes | Q_i, Slack_i, Cloud_i, Ej_j; Ej_0 = Slack_0 = Q_K; Ejbits_j = Qbits_K^(j+1) |
| 4.13 | HyperfiniteLengthCategoriesPartVI 4.14 | yes (board design) | yes | sectors, obj, up, through; dim obj(through(a, b)) = D(b.lo, a.hi) |
| 4.14 | ExtractionOfGaussianFlags §2.9 | yes (open head) | yes | templates: N, emit, penalty, stack, lift |
| 4.14 | VerticalFluxReduction 2.5 | yes (board design) | yes | sector image/preimage/power, mass, tl, dim obj(through) ≤ tl; env, open; up/down; pavilion |
| 4.14 | VerticalFluxReductionPartII 3.9 | yes (board design) | yes | jobs, berths, base^I, moves, act(F) a move, good maps are moves |
| 4.14 | VerticalFluxReductionPartII 3.10 | yes (board design) | yes | score axiom along moves, supermodular, v(a^I, U^I) = res|I|·v(a, U), packings |
| 4.14 | VerticalFluxReductionPartII 3.11 | yes (board design) | yes | prices, security, safe closed under ⊓ ⊔, test pages, rated berths (|I| ≤ EjN_12) |
| 4.14 | VerticalFluxReductionPartII 4.16 | yes (board design) | yes | n ≤ Cloud_2 gives n ≤ tinyHorizon (a); browsable types (c); choice (d) |
| 4.14 | HyperfiniteLengthCategoriesPartII 3.8 | yes (board design) | yes | maxima on nonempty testable types (e), selections (f) |
| 4.14 | HyperfiniteLengthCategoriesPartII 4.12 | yes (board design) | yes | residue sums; small types |
| 4.14 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (board design) | yes | dim ΠU = Σ dim U_i (c); dim Π A_i = Σ dim A_i (d) |
| 4.15 | VerticalFluxReductionPartII 1.1 | yes (board design) | yes | regime (a); synchronized, good, price_j, total (d) |
| 4.15 | VerticalFluxReductionPartII 1.2 | yes (board design) | yes | validity (dim V, tests, targets); setups with the doubling clause |
| 4.15 | VerticalFluxReductionPartII 3.9 | yes (board design) | yes | jobs, berths, base^I, moves, act(F) a move, good maps are moves |
| 4.15 | VerticalFluxReductionPartII 3.11 | yes (board design) | yes | prices, security, safe closed under ⊓ ⊔, test pages, rated berths (|I| ≤ EjN_12) |
| 4.15 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes | R_G, val, res |
| 4.15 | HyperfiniteLengthCategoriesPartII 4.12 | yes (board design) | yes | residue sums; small types |
| 4.15 | HyperfiniteLengthCategoriesPartII 5.14 | yes (board design) | yes | Q_i, Slack_i, Cloud_i, Ej_j; Ej_0 = Slack_0 = Q_K; Ejbits_j = Qbits_K^(j+1) |
| 4.16 | RegretMinimizationAndEquilibria §1.6 | yes (unit of this package) | yes | both statements; elaboration not rerun here |
| 4.16 | VerticalFluxReductionPartII 1.2 | yes (board design) | yes | validity (dim V, tests, targets); setups with the doubling clause |
| 4.16 | VerticalFluxReductionPartII 4.16 | yes (board design) | yes | n ≤ Cloud_2 gives n ≤ tinyHorizon (a); browsable types (c); choice (d) |
| 4.16 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer and quotation |
| 4.16 | HyperfiniteLengthCategoriesPartII 2.7 | yes (board design) | yes | lifts of legal residue families (b); small types (d) |
| 4.16 | HyperfiniteLengthCategoriesPartII 4.12 | yes (board design) | yes | residue sums; small types |
| 4.16 | HyperfiniteLengthCategoriesPartII 5.14 | yes (board design) | yes | Q_i, Slack_i, Cloud_i, Ej_j; Ej_0 = Slack_0 = Q_K; Ejbits_j = Qbits_K^(j+1) |
| 4.17 | VerticalFluxReductionPartII 1.1 | yes (board design) | yes | regime (a); synchronized, good, price_j, total (d) |
| 4.17 | VerticalFluxReductionPartII 1.2 | yes (board design) | yes | validity (dim V, tests, targets); setups with the doubling clause |
| 4.17 | VerticalFluxReductionPartII 1.3 | yes (board design) | yes | Answer (a); flux theorem (P) and (A) (b) |
| 4.17 | VerticalFluxReductionPartII 3.11 | yes (board design) | yes | prices, security, safe closed under ⊓ ⊔, test pages, rated berths (|I| ≤ EjN_12) |
| 4.17 | HyperfiniteLengthCategoriesPartII 5.14 | yes (board design) | yes | Q_i, Slack_i, Cloud_i, Ej_j; Ej_0 = Slack_0 = Q_K; Ejbits_j = Qbits_K^(j+1) |
| 4.18 | InterpolationAtRetainedPlaces §6.21 | yes (open head) | yes | pools, paints, yield(d, m), Prediction |
| 4.18 | ExtractionOfGaussianFlags §2.8 | yes (open head) | yes | no port and equipped imply Output(P) |
| 4.18 | VerticalFluxReduction 3.7 | yes (board design) | yes | plate axioms, strictification, theorem (c), identification (d) |
| 4.18 | VerticalFluxReductionPartII 1.3 | yes (board design) | yes | Answer (a); flux theorem (P) and (A) (b) |
| 4.18 | VerticalFluxReductionPartII 2.8 | yes (board design) | yes | Prediction(m, r), no regime |
| 4.18 | VerticalFluxReductionPartII 3.9 | yes (board design) | yes | jobs, berths, base^I, moves, act(F) a move, good maps are moves |

## Verified sound

- **Read whole.** The README (711 lines), `Suggested.lean` (0 declarations, one module docstring), the unit added to RegretMinimizationAndEquilibria (its text and its 2 declarations), the manifest of sources and the record of additions. 18 sections and 1 added unit read; 46 Checks of the README, 3 witnesses of the Conventions and 6 Checks of the unit evaluated against the statements of their sections (values in the table above); none is false, none is a restatement of a definition.
- **Headline theorems and padding.** The five headlines (4.18, 4.13(b), 3.11 with 3.12, 1.2(d), 4.17) are each named in the module docstring as not statable, with the carriers each lacks; none is statable at the pins, and nothing stands in for one. The one statement of the subject that is statable, the finite approachability statement, is stated where it belongs, in the supplier's file. No padding: the file declares nothing.
- **The added unit.** RegretMinimizationAndEquilibria on main ends its Layer 1 at 1.5; no heading, label or sentence of its README uses 1.6, on main or at the heads of the two open revisions of it; the unit has the form of 1.5 (a level-three heading, "Prove:", Checks, a needs line) and no record line. Its two statements are true (table), follow from its needs (`TauCeti.max_add_sq_sub_bounds` is at `TauCeti/Algebra/Order/Ring/PosPart/Sq.lean` and is the coordinatewise inequality used), and are stated nowhere at the pins: Tau Ceti's `TauCeti/GameTheory/Regret/Matching.lean` has the potential argument for regret matching only, and Mathlib has no approachability statement. The sentence comparing it with the Check on regret matching of 1.5 agrees with that Check as it stands on main.
- **Suppliers.** 135 citations on the 18 needs lines, each opened (table above); every section exists and states what is used. Beyond the needs lines: ObstructionToMixingPartIII §6.20(a)–(b) and §6.21(a)–(b), ExtractionOfGaussianFlags §2.3 Checks, ExtractionOfGaussianFlagsPartII §2.3(d), ExtractionOfGaussianFlagsPartVI §5.17, VerticalFluxReduction §5.13(c), DimensionModulesAndDefinableSubspacesPartII §12.1, ActivationOfProjectedProductsPartII §4.14, SamplingFromExpandingNets §1.5 and SimultaneousFeasibilityOfPrices §1.7 (menus) exist and say what the README says of them. `TauCeti.IsSubmodular` and `TauCeti.IsSubmodular.isMinOn_sup_inf` are at `TauCeti/Order/Lattice/Submodular.lean`.
- **Consumers and end goals.** RestrictionToSynchronizedIntervalsPartII and RestrictionToSynchronizedIntervalsPartVIII are packages on the board whose filed texts name the flux theorem, proved in this roadmap's §18, as one of the five hypotheses of the arrangement; TateShafarevichFiniteness is on main, ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open. They are named as consumers only.
- **Ownership.** No roadmap on main, open or on the board states the tray, the plate of a band, the compiled operator, deliveries or slips; the nearest objects (the tray mold of VerticalFluxReductionPartII §4.13(e), the slack bands of ExtractionOfGaussianFlags §2.3, the subquotients of DimensionModulesAndDefinableSubspacesPartII §12.1) are named and distinguished in the README. `Suggested.lean` declares no name, so none collides.
- **Sources.** 18 locators into the two preprints opened and found on the printed pages given (OAI26TSF: Theorems 10.7, 12.3, 12.9, 18.5, Proposition 18.3, Definitions 12.4–12.7, inequality (12.1), four titled paragraphs, §18.4; OAI26BSD: Theorem 3.65, §3.7.2, Definition 3.66; printed page numbers read from the running heads of pp. 329 and 484, and of p. 88). 26 files of OAI26lib opened and all 182 declaration names the README cites found in the file named; the statements compared in full for `reduction`, `Motion`, `loss`, `Fair`, `Strategy`, `File`, `Deck`, `pay`, `warn`, `step_size`, `mix` and `bound`, with the constants of the README (1/tier_7, tier_11, tier_15, 2·tier_7, 1/tier_9, EjN_10, EjN_19 + 1, the factor 6, 16·res|I|ₕ) as there.
- **Policy.** No pull-request number, process word, machine path, `lemma`, `set_option`, gap or "must provide" line in the README, the Lean file or the unit; every section has a locator and a needs line; the pull request changes only the package folder.
- **Dependency check:** `depcheck: 169 roadmaps, 964 edges, 0 problem(s)`.
- **Section check:** `sections: 0 finding(s) against 41ded93226f8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; it read the eight suppliers that are open pull requests at their heads.
- Filed text: 18 sections compared, with the five opening paragraphs and the addition (board issue 42193); departures: none. The citations filed as SimultaneousArithmeticRealization §§1–2 follow that text to ObstructionToMixing §0.28 and ObstructionToMixingPartII §§0.23–0.24, where the board placed it (those sections say so themselves); the filed addition "to §1.5" is the new §1.6 after it. Routes differ from the filed ones in two places without touching a statement (step ≥ Ej_6^(−3) for Ej_6^(−k−2), true since 40·Ej_5^k ≤ Ej_6²; joins in 2.7(a) from VerticalFluxReduction §3.7(d) instead of a count of dimensions).

Source independence: 8 passages compared with 2 sources (five of OAI26TSF: Theorem 12.3, "Lifting cuts to the original category", Definitions 12.4 and 12.6, "Additivity of flux on intervals"; the docstrings of three files of OAI26lib), none shared beyond formulas; OAI26BSD compared by its three titles only; largest share OAI26lib, 18 of 33 section locators; contents compared with OAI26lib (it has no table of contents; its 26 files against the 18 sections): independent, the sections are not one to one with the files (2.7 and 2.8 divide one file, 2.4 and 2.5 share one, 3.11 takes three) and their order is forced by the needs lines 1.1 → 1.2 → 1.3 → 2.4 → … → 3.12 → 4.13 and 4.14 → … → 4.18.

Research link: 4.18 is the reduction that the formal proofs accompanying OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields" (its Theorem 12.3) and "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ" (its Theorem 3.65) apply; both are unrefereed. Rests on the README's Summary and OAI26TSF §12.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for OAI26lib (openai/math, folder lean/OAI), which carries every section; the two preprints are unrefereed. Field: mathematics. No author of a cited text matches the pull request's author.

## Not verifiable

- VerticalFluxReduction, VerticalFluxReductionPartII and HyperfiniteLengthCategories with its Parts II, III and VI are neither on main nor open pull requests; they were read as the designs the board holds. Whether the package of each, on its own board pull request, keeps these ids could not be read here. Each design states that its minor ids are the family's short references, which is what this README relies on.
- No Lean was run in this pass. That the unit's two declarations elaborate when appended to the supplier's file is taken from the package's own report; read against the supplier's header (`import Mathlib`, `open Finset Matrix`, the namespace closed before the end of the file), nothing in them depends on a variable or an open namespace beyond `Finset`.
- OAI26lib was read as text; that its declarations are proved (closed terms, no `sorry`) was not checked by building it. The status "proved in the collection's Lean development" is carried as filed.
- The proofs of the cited supplier sections themselves (the band theorem, the veto, the strictification theorem) are outside this pass.

## Source issues

- none

## For the human reviewers

- Licence: all 18 sections restate declarations of the Apache-2.0 formal library openai/math (lean/OAI/NumberTheory/EllipticRank/Flux, 26 files, commit 25d68c0), named at each section; the texts are the roadmap's own wording.
- Licence: the two Lean statements added to RegretMinimizationAndEquilibria generalise `strategy` of Flux/Game.lean of that library (arbitrary response set, other names; the binder names `u`, `R`, `X`, `M` coincide).
- Not tested: the six family suppliers (VerticalFluxReduction and Part II, HyperfiniteLengthCategories and Parts II, III, VI) exist only as board designs; their citations were checked against those designs, not against a text on main.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "87d0922c23769ea759024c33aebf8a584af0bd5b", "job": "RT-VerticalFluxReductionPartIII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->

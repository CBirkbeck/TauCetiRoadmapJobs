<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47451#issuecomment-8113578849 -->
Red team round 1 pass b (claude) of 87d0922

Verdict: accepted

**Source independence:** 11 passages compared with 3 sources, none shared (longest common run 4 words); largest share OAI26lib, 29 of 55 locators; contents compared with OAI26lib (the 26 files of its folder EllipticRank/Flux that the roadmap cites): the 18 sections pair with those files one to one or one to a few, the folder has no order of its own, and the order of the sections is the chain of their needs lines (each of 1.2–4.13 and 4.15–4.18 needs its predecessor); the four layers are the roadmap's own grouping: independent.

**Research link:** 4.18 is the theorem `reduction` of OAI26lib (ER/Flux/Main.lean), which the formal proofs behind OpenAI (2026), "Finiteness of Tate–Shafarevich groups…" and "On the Birch and Swinnerton-Dyer Conjecture…", apply; the mixing uses approachability in the sense of Blackwell (1956), as RegretMinimizationAndEquilibria §1.5 cites it. Rests on the README and on OAI26lib and OAI26TSF as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: OAI26lib (openai/math, commit 25d68c0) carries every statement of 1.1–4.18; the two manuscripts are unrefereed. Field: mathematics (number theory by nonstandard methods). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Two small corrections and two format notes, none blocking. The 18 sections were recomputed clause by clause, their 135 supplier citations opened at the suppliers' current texts, every source locator opened, and the supplier addition to RegretMinimizationAndEquilibria checked as a statement and as a signature. Six of the suppliers have no README on main or at an open head; their sections were read in the design texts on the board (see "Not verifiable" and "For the human reviewers").

Source independence: 11 passages compared with 3 sources, none shared (longest common run 4 words); largest share OAI26lib, 29 of 55 locators; contents compared with OAI26lib (the 26 files of its folder EllipticRank/Flux that the roadmap cites): the 18 sections pair with those files one to one or one to a few, the folder has no order of its own, and the order of the sections is the chain of their needs lines (each of 1.2–4.13 and 4.15–4.18 needs its predecessor); the four layers are the roadmap's own grouping: independent.

Research link: 4.18 is the theorem `reduction` of OAI26lib (ER/Flux/Main.lean), which the formal proofs behind OpenAI (2026), "Finiteness of Tate–Shafarevich groups…" and "On the Birch and Swinnerton-Dyer Conjecture…", apply; the mixing uses approachability in the sense of Blackwell (1956), as RegretMinimizationAndEquilibria §1.5 cites it. Rests on the README and on OAI26lib and OAI26TSF as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: OAI26lib (openai/math, commit 25d68c0) carries every statement of 1.1–4.18; the two manuscripts are unrefereed. Field: mathematics (number theory by nonstandard methods). No cited author matches the pull request's author.

## Findings

None.

## C01 — The needs line of 4.16 cites the whole first layer of RegretMinimizationAndEquilibria although one section is used

The needs line of 4.16 (line 520) reads "RegretMinimizationAndEquilibria Layer 1 (its section §1.6, approaching the nonpositive orthant with pure responses)", while the Dependencies paragraph of Layer 4 (line 583) and the route of 4.16(a) cite §1.6 alone. A reader of the needs line, and any tool that builds the order of work from it, takes 4.16 to rest on regret, Hedge, regret matching and Blackwell approachability as well, none of which the route uses: it uses the two statements of the new section and nothing else (the route of that section needs only `Nat.floor`, `Finset.sum` and `TauCeti.max_add_sq_sub_bounds`). The layer form is there because §1.6 is not a heading of that roadmap on main until the addition is applied. Once the unit stands in the supplier, the line should read `RegretMinimizationAndEquilibria §1.6`, as the Dependencies paragraph already does.

## C02 — The Conventions say that every statement of 1.1–4.18 has a declaration in the collection, and one sentence of 3.11(d) has none

"Statuses and the collection's proofs" (line 72) says that every statement of 1.1–4.18 has a declaration with a closed term in the collection's development and lists what is written here (the Checks, the witnesses, the classification lines). The last sentence of 3.11(d), "So compile is a homomorphism of semirings from the mobile endomorphisms of V … to the endomorphisms of the stone" (line 377), is the roadmap's own: the files named at 3.11 have `compile_id`, `compile_zero`, `compile_add`, `compile_comp` and `stone_double`, and no declaration of a semiring homomorphism. The sentence is true (it is those four laws with the closure of moves under 0, id, sums and composites, VerticalFluxReductionPartII §3.9(c)), so nothing is wrong in 3.11; the list of what is written here would add "and the closing sentence of 3.11(d)".

## N01 — The Lean file imports a module that nothing in it uses

`Suggested.lean` declares nothing, correctly (no carrier of a headline exists at the pins), yet imports `Mathlib.Order.ModularLattice`; the docstring's sentence for it ("the structure that the zones of a length category carry and that the length of tight sectors makes exact") does not say what a reader should do with the import. Would drop the import and the sentence, or keep one plain sentence saying that the import pins `IsModularLattice`, which HyperfiniteLengthCategoriesPartIII §2.7(d) uses for zones.

## N02 — Six suppliers are cited on the needs lines without the section sign, so nothing but a reader checks those citations

The Conventions ("How the suppliers are cited", line 23) say that sections of VerticalFluxReduction, VerticalFluxReductionPartII and HyperfiniteLengthCategories with its Parts II, III and VI are written on needs lines as the full name and a bare id. These six have no README on main or at an open head, and with a sign the same citation is reported as naming no roadmap (tried on a copy: `VerticalFluxReduction §2.5` in the needs line of 2.4). When the six are in the tree, the 107 citations of them would take the sign like the other suppliers', so that they are checked with the rest.

## Verified sound

Counts: 0 declarations in `Suggested.lean` (the module docstring names 5 headline results as not statable, each with its missing carriers; none of them is statable at the pins: plates, length categories, residue fields R_G, jobs, templates and stocks are in neither pinned library); 2 declarations of the supplier addition read; 18 sections with 52 lettered clauses read, every line; 46 Checks and the 3 witnesses of the Conventions recomputed; 135 supplier citations on needs lines checked (55 distinct sections of 15 roadmaps, table below); 15 locators of OAI26TSF, 3 of OAI26BSD and 181 declaration names in 26 files of OAI26lib verified; 3 pinned declarations opened.

**Sources.** OAI26TSF: Theorem 10.7 (line 13687, printed p. 274), Theorem 12.3 (line 16396, p. 329), "Lifting cuts to the original category" and "Computing with cuts and adding flags" (lines 16417 and 16436, p. 330), Definition 12.4 (line 16480, p. 331), (12.1) (line 16556, p. 332), Definitions 12.5 and 12.6 and "Additivity of flux on intervals" (lines 16565, 16577, 16593, p. 333), Definition 12.7 (line 16615, p. 334), "The quotient by objects of flux zero" (line 16675, p. 335), Theorem 12.9 (line 16847, p. 338), Proposition 18.3 (line 23822, p. 477), Theorem 18.5 and §18.4 (lines 24156 and 24169, p. 484). The comparisons say what the text says: the single-bin bound with the constant 2 (lines 16587–16590), the rank bound in the first bullet of Theorem 12.3 (line 16403), the mean degree at most 3000 (line 24674), minimax and Carathéodory (lines 24170, 24222). OAI26BSD: Theorem 3.65 and §3.7.2 (lines 4317, 4338, p. 88), Definition 3.66 (line 4475, p. 91). OAI26lib: `reduction` in ER/Flux/Main.lean has the shape of 4.18 (two hypotheses, the conclusion a pair whose first component is the prediction; OAI26lib lines 20–24); the other 25 files were fetched from the same commit and every declaration name of the 18 locator lines is declared in the file named, with no `sorry`, `axiom` or `admit` in any of them. Statements compared with the library's: step, slack, level, rival, Crisp, Tight (Stratum), unit, bound, excess, bank, width, cash, absorb (Width), Delivery (Delivery), loss, trial, Fair, fair (Trial), sales_eq, pay_bound, quiet, yields (Yield), reel, pad (Reel), File, Deck, Strategy, few (Sessions), strategy (Game), Motion, scalar, gate (Action), mix, clear, answer (Answer): the README's statements, constants and hypotheses agree with them.

**Pinned libraries.** `TauCeti.max_add_sq_sub_bounds` (TauCeti/Algebra/Order/Ring/PosPart/Sq.lean) states both bounds the contract quotes. `TauCeti.IsSubmodular.isMinOn_sup_inf` (TauCeti/Order/Lattice/Submodular.lean) exists. Neither pinned library has approachability with pure responses (the only hits for the words are renewal theory), and no roadmap on main or at an open head states it.

**The supplier addition.** RegretMinimizationAndEquilibria is on main; its Layer 1 ends at `### 1.5 Blackwell approachability`, followed by `### Examples`; the id 1.6 is used nowhere in its README, and the two open revisions of that roadmap add nothing to Layer 1. The unit is a `###` heading in the form of 1.5 (a "Prove:" list with backticked names, the route, Checks, a needs line last), carries no record line, cites no source and derives both statements in its route. (i): by induction on K with w = (S_K)⁺, Σ_x ((S + y)⁺)² ≤ Σ_x (S⁺)² + 2Σ_x S⁺·y + Σ_x y² ≤ K·n·R² + 0 + n·R². (ii): for w ≠ 0 and μ = M/Σw, the floors of μw sum to an integer in (M − n, M], so fewer than n points are raised, |h − μw| ≤ 1, and μ·Σ w·u ≤ Σ h·u + n·R ≤ 0; for w = 0 any response serves, and one exists because X is nonempty and M ≥ 1. Its six Checks are right (K = 0; n = 1; the constant response, where K²n ≤ Kn fails from K = 2; the rounding (3/2, 3/2) → (2, 1); the two-response example where the slack is needed; M = 0). The two Lean statements say what the unit says: `max (∑ k, u (c k) x) 0 ^ 2` is the square of the positive part, both sums bind tighter than `≤` and `=`, and `Fintype.card X` is cast to ℝ; the names collide with nothing in that roadmap's file, whose last line closes its namespace. Not elaborated in this pass (no Lean was run).

**Dependency direction.**

```text
depcheck: 169 roadmaps, 964 edges, 0 problem(s)
```

**Needs of the sections.**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); GlobalAndLocalRegisters (#9167 at 6b5bb27); RestrictionSpacesOfStations (#9131 at cbeab32); ObstructionToMixing (#9253 at b5de37a); ObstructionToMixingPartII (#9331 at d9348c3); ObstructionToMixingPartIII (#9311 at d047899); SamplingFromExpandingNets (#9158 at afc263f); InterpolationAtRetainedPlaces (#9373 at 88480e4)
sections: 0 finding(s) against 41ded93226f8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Ownership.** No roadmap on main or at an open head, and neither pinned library, states slack, level, tight sectors of a page band, the tray, the plate of a band, compile, deliveries or slips; the nearest statements are the ones the README itself compares (ExtractionOfGaussianFlags §2.3(d) for the sublattice of tight sectors of a band, which covers tight but not crisp sectors nor exchanges between different powers; ExtractionOfGaussianFlagsPartII §2.3(d) for joins; DimensionModulesAndDefinableSubspacesPartII §12.1). VerticalFluxReductionPartII §3.11(b) has "a safe subobject of base^I is synchronized"; 4.17(b) is not that statement (its hypothesis, security ≤ tier_16, is weaker than safety). The change of the pull request is the package folder alone, with the addition.

**Policy.** No `set_option`, no `lemma`, no sorry'd data, no pull-request number or process word in the README or the docstring, no machine path; every section has a locator and a needs line; no computational algorithm.

Filed text: 23 sections compared (Scope, Statuses, Owned elsewhere, Sizes, Standing data and §§1–18 of board issue 42193, with the addition and the end goal); departures: none. Two things differ from the filed wording and are no departure: the citations of SimultaneousArithmeticRealization §§1–2 (filed §12) read ObstructionToMixing §0.28(a) and ObstructionToMixingPartII §§0.23(d), 0.24(a), (e), a row `corrected: F01` of the repair report, checked: that roadmap has no README on main, at an open head or in the merge order, and ObstructionToMixingPartII states those sections itself, saying that they belong with its Layer 1; and the addition filed as an addition "to §1.5" of RegretMinimizationAndEquilibria is the new section §1.6 at the end of that layer, statement as filed. The end goal of the filed "Why it matters" opens the Summary.

### The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(c) conservation, level(n^I) | x = s^I, n^I; I = ∅, pt, [2] | slack(s^I) − (level + rival) = (pot(n^I) − pot(x))/step; at n^I: 0 = slack(s^I) − res‖I‖ − rival(n^I); level(n^I) = res‖I‖·step/step = 0, 1, 2 | holds | none |
| 1.1(b) size of step | dim V ≥ Ej_5^(−k) | step ≥ Ej_5^(−k)/(40·Ej_6) ≥ Ej_6^(−3) iff Ej_6² ≥ 40·Ej_5^k; step ≤ dim V − sf(s.lo) | holds | none |
| 1.1(d) | y = s^I, y = (y.lo, x.hi) | slack(s^I) ≤ res‖I‖·(8/tier_6 + ε/step), and Ej_5^k·8/Ej_6 < Ej_5^(−n) for all n; level(y) + rival(x) ≤ₐ level(x) + rival(x) | holds | none |
| 1.2(b) | Exchange(x, x ⊓ w; w, x ⊔ w) | upper bound = Σlevel + Σslack(x, y) − Σslack(x′, y′), from conservation and the inequality for rival | holds | none |
| 1.2(d) | x = s^I, n^I; x ≤ w | 0 ≤ₐ level(x) ≤ₐ res‖I‖; lengths 0 and res‖I‖; level sums differ by an amount in [0, tiny] | holds | none |
| 1.3(a) | w = (y.lo ⊓ x.hi, y.lo ⊔ x.hi) | pot(w) − pot(x) = left(y.lo ⊓ x.hi) + left(y.lo ⊔ x.hi) − left(x.hi) − left(x.lo) + excess, with right = left + pr − 2·dim and D(U, V) = dim(U ⊔ V) − dim V; D(n.lo, s.hi) ≤ tl(n, s) = mass n − mass s ≤ 8·step = 16·unit | holds | none |
| 1.3(b) cash, absorption | x = y; x ≤ y with y.lo = x.lo | x = y: 0 ≤ D(x.lo, x.hi)/unit = 0; positive length gap δ forces excess/step ≤ tiny − δ < 0; 2·D/step < 2·Ej_8^(−j)·Ej_6^3 | holds | none |
| 2.4(a)–(b) | U = ⊥, ⊤; x outside [s^I, n^I]; I = ∅ | up(down(env x)) = env(s^I) ⊔ (env(n^I) ⊓ env(x)) = env(x) exactly for s^I ≤ x ≤ n^I; dim tray = mass n − mass s > 0 as step > 0 forces dim n.lo > dim s.lo | holds | none |
| 2.5(b)–(c) | α = 0, α = id | image: (α × α)(env x) ⊔ env(s^J) = env(α(x) ⊔ s^J); α = 0: ⊥ codes s^J, U codes x, length(x) + 0 = length(x); α = id: 0 + length(x) = length(x) | holds | none |
| 2.5(d) | one step q → q + j | μ(q + j) ≤ μ(q) + slack(v_j) − slack(join) ≤ₐ μ(q); μ(∅) = slack(n^I) = 0 | holds | none |
| 2.6(b) plate axioms | α = 0, id; A = ∅, pt | ℓ(⊥) = 0, ℓ(⊤) = res_(EjS_5)‖A‖ = 0, 1; split reads ℓ(U) + 0 = ℓ(U) | all axioms of VerticalFluxReduction §3.7(a) matched | none |
| 2.7(c) | x.lo = y.lo | D(x.lo, x.lo ⊓ y.lo) = D(x.lo, y.lo); absorption for (x ⊓ y, x) gives length(x) ≤ length(x ⊓ y); post(x) = post(y) | holds | none |
| 2.8(b) | α = 0, id | dim(post x ⊓ ker act(α)) = length(x) − length(α(x) ⊔ s′) = length(x ⊓ α⁻¹(s′)): length(x) and 0 | holds | none |
| 2.9 | I = ∅, pt, [2] | dim stone^I = 0, 1, 2 = dim room(coil I); D(n^A.lo, s^A.hi)/unit ≤ 16·res‖A‖; ledgerD ≤ EjS_5 < EjS_50 ≤ G | clauses of ExtractionOfGaussianFlags §§2.3(a)–(b), 2.5(b) matched | none |
| 3.10 | F = eye, F = 0, f = 0 | track(eye) = n^pt, trace = ⊤; track(0) = s^A, trace = ⊥; for f = 0 the return fails and dim ker = dim V is not tiny at EjS_8 (not tiny at EjS_5 implies it) | holds | none |
| 3.11(d) | f + g, f∘g, c·id, 0, id | pair(pair(eye, eye∘f), eye∘g) reads id, f, g and snd∘fst + snd reads f + g; compile(2·id) = id + id injective as ker(id_V + id_V) = ⊥ | holds | none |
| 3.12 | gate ≡ 0; identity + identity; the clock | ker 0 = ⊤ ≠ ⊥ on dimension 1; entry 2 > 1; q_c^(2^20) = Q_510000000 = Ej_0, 2^20 = 1048576 | clauses of ExtractionOfGaussianFlags §2.5(c) and ObstructionToMixingPartIII §6.21(b) matched | none |
| 4.13(a) | the window (w₀, w₁) | dim obj(x) = D(w₁.lo, w₀.hi) ≥ unit·(val λ − ε) ≥ Ej_6^(−3)·Ej_0^(−k)/4 > 2/Ej_7 iff Ej_7 > 8·Ej_6^3·Ej_0^k; price bound = cash for (w₀, w₁) | holds | none |
| 4.14 | N = ∅, N = {i}; I = pt | alarm = β; max(β, φ(i)); pay ≤ 4·target·width iff price gain ≤ 10·target·width | holds | none |
| 4.15(a)–(c) | e = 1/tier_9 | 1/Ej_7 − 1/Ej_9 ≥ 1/(2·Ej_7) ≥ 1/Ej_8; 100/Ej_9 ≤ 1/Ej_7 − 1/Ej_9 iff 101·Ej_7 ≤ Ej_9; sales = (pr(hi) − pr(lo) − 6·width)·denom ≤ −4·denom/tier_7 ≤ −tier_11; ‖pay‖ ≤ 7·target·res‖I‖·dim V + 1 | holds | none |
| 4.16(a) | h of total M as its own response; totals ≠ M | Σ_x h(x)·u(h, x) = hsum over Page of u(h, L(h)(i)); (EjN_19 + 1)^‖tests‖ ≤ exp(2·‖tests‖·log Ej_19) ≤ exp(Slack_550000000^(k+21)) ≤ Cloud_2 | holds | none |
| 4.16(c) | R = Ej_8 | with a = Ej_10 and T·Ej_8²·Ej_9² + 2·Ej_9 ≤ a: √(aT)·Ej_8·Ej_9 ≤ √(a(a − 2·Ej_9)) ≤ a − Ej_9, so the sum is ≤ a/Ej_9 − 1 | holds | none |
| 4.17 | thresholds tier_16, tier_21 | warn ≤ 2·tier_10·tier_15 ≤ tier_16; charge ≤ Ej_16·Ej_19/Ej_21 < Ej_17^(−n); with tier_21 only charge ≤ Ej_19; 4·target·width ≥ 4·Ej_5^(−k)·Ej_10/Ej_8 ≥ Ej_10/Ej_9 | holds | none |
| 4.18 | (P) alone; (A) | (P) is VerticalFluxReductionPartII §2.8 word for word; (A) is Answer(a, θ) of its §1.3(a) with the constants 10, 1, 1/100 | equals the flux theorem of §1.3(b) | none |
| RegretMinimizationAndEquilibria §1.6 (i), (ii) | K = 0, 1, 2; C empty; C = {c}, u = 1; M = 0; X = Fin 2 | K = 0: 0 ≤ 0; C empty: the hypothesis fails at w = 0; u = 1: K²n ≤ Kn fails from K = 2 and the hypothesis fails; M = 0 forces R = 0; (3/2, 3/2) → (2, 1) | holds | none |
| Conventions: rows index the target | the matrix with entry 1 at (0, 1) | (x₀, x₁) ↦ (x₁, 0), as in the Check of VerticalFluxReductionPartII §3.9 | holds | none |

(‖I‖ stands for the internal size |I|ₕ, and ‖pay‖ for |pay_j|, to keep the table's columns.)

### Supplier citations of the sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | VerticalFluxReduction 2.5 | design text on the board | yes | (a) images, powers, mass, tl, dim obj(through) ≤ tl; (b) env, open; (c) up, down, the two squares; (d) pavilion |
| 1.1 | VerticalFluxReductionPartII 1.1 | design text on the board | yes | (a) regime with EjS_50 ≤ G and Slack_680000000 ≼ A; (d) synchronized, good, total = V^Big |
| 1.1 | VerticalFluxReductionPartII 1.2 | design text on the board | yes | (a) validity: dim V and targets moderate, not tiny at EjS_5, tests small at SlackS_550000000 and nonempty; (b) setups with the doubling clause |
| 1.1 | VerticalFluxReductionPartII 3.9 | design text on the board | yes | (a) jobs; (b) berths, base^I; (c) moves closed under 0, id, sums, composites; good maps and act(F) are moves |
| 1.1 | VerticalFluxReductionPartII 3.10 | design text on the board | yes | score inequality along moves; (a) supermodular; (d) packings, v(a^I, U^I) = res|I|ₕ·v(a, U); (f) packing of I copies of base^J into base^H |
| 1.1 | VerticalFluxReductionPartII 3.11 | design text on the board | yes | (a) prices, leaks; (b) security, safe closed under ⊓, ⊔; (c) test pages, sf, pr, denom; (d) rated, base^I rated for |I|ₕ ≤ EjN_12 |
| 1.1 | VerticalFluxReductionPartII 4.12 | design text on the board | yes | (a) left_t = sf + (1 − t)·dim, right_t = sf + pr − (1 + t)·dim, pot supermodular, splice; (b) peaks and powers; (e) the potential criterion |
| 1.1 | VerticalFluxReductionPartII 5.18 | design text on the board | yes | (a) guarded sectors (tl(f(x), x) tiny at EjS_8) and the four clauses of a page band |
| 1.1 | HyperfiniteLengthCategories 4.11 | design text on the board | yes | closure rules of legality |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | design text on the board | yes | (a) the relations ≼, ≺, ≤ₐ, =ₐ |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | design text on the board | yes | (c) order of scales; (d) moderate and tiny |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.6 | design text on the board | yes | (a) R_G; (b) res |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.7 | design text on the board | yes | (b) lifts of legal residue families; (d) small types |
| 1.1 | HyperfiniteLengthCategoriesPartII 5.14 | design text on the board | yes | (b)–(e): Q_i, Slack_i, Cloud_i, Ej_j; Ej_0 = Q_K = Slack_0, Ejbits_j = Qbits_K^(j+1), 1 ≺_(Q_(K−1)) Slack_i |
| 1.2 | VerticalFluxReduction 2.5 | design text on the board | yes | (a) images, powers, mass, tl, dim obj(through) ≤ tl; (b) env, open; (c) up, down, the two squares; (d) pavilion |
| 1.2 | VerticalFluxReductionPartII 3.9 | design text on the board | yes | (a) jobs; (b) berths, base^I; (c) moves closed under 0, id, sums, composites; good maps and act(F) are moves |
| 1.2 | VerticalFluxReductionPartII 3.10 | design text on the board | yes | score inequality along moves; (a) supermodular; (d) packings, v(a^I, U^I) = res|I|ₕ·v(a, U); (f) packing of I copies of base^J into base^H |
| 1.2 | VerticalFluxReductionPartII 4.12 | design text on the board | yes | (a) left_t = sf + (1 − t)·dim, right_t = sf + pr − (1 + t)·dim, pot supermodular, splice; (b) peaks and powers; (e) the potential criterion |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | design text on the board | yes | (a) the relations ≼, ≺, ≤ₐ, =ₐ |
| 1.2 | HyperfiniteLengthCategoriesPartII 2.6 | design text on the board | yes | (a) R_G; (b) res |
| 1.2 | HyperfiniteLengthCategoriesPartII 2.7 | design text on the board | yes | (b) lifts of legal residue families; (d) small types |
| 1.3 | VerticalFluxReduction 2.5 | design text on the board | yes | (a) images, powers, mass, tl, dim obj(through) ≤ tl; (b) env, open; (c) up, down, the two squares; (d) pavilion |
| 1.3 | VerticalFluxReductionPartII 3.11 | design text on the board | yes | (a) prices, leaks; (b) security, safe closed under ⊓, ⊔; (c) test pages, sf, pr, denom; (d) rated, base^I rated for |I|ₕ ≤ EjN_12 |
| 1.3 | VerticalFluxReductionPartII 4.12 | design text on the board | yes | (a) left_t = sf + (1 − t)·dim, right_t = sf + pr − (1 + t)·dim, pot supermodular, splice; (b) peaks and powers; (e) the potential criterion |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.2 | design text on the board | yes | (c) order of scales; (d) moderate and tiny |
| 1.3 | HyperfiniteLengthCategoriesPartII 2.6 | design text on the board | yes | (a) R_G; (b) res |
| 1.3 | HyperfiniteLengthCategoriesPartII 5.14 | design text on the board | yes | (b)–(e): Q_i, Slack_i, Cloud_i, Ej_j; Ej_0 = Q_K = Slack_0, Ejbits_j = Qbits_K^(j+1), 1 ≺_(Q_(K−1)) Slack_i |
| 1.3 | HyperfiniteLengthCategoriesPartIII 2.7 | design text on the board | yes | D(U, V) = dim U − dim(U ⊓ V); (a) ⊆[s]; (b) a zone below another of no smaller dimension equals it; (d) D(U, V) = dim(U ⊔ V) − dim V |
| 1.3 | HyperfiniteLengthCategoriesPartIII 4.17 | design text on the board | yes | (c) dim ΠU = Σ dim U_i; (d) dim Π A_i = Σ dim A_i |
| 1.3 | HyperfiniteLengthCategoriesPartVI 4.14 | design text on the board | yes | sectors, obj, up, through; (a) dim obj(through(a, b)) = D(b.lo, a.hi) |
| 2.4 | ExtractionOfGaussianFlags §1.1 | head of its open pull request | yes | (a) powers, ker f^I = (ker f)^I, range likewise; (c) I ⊔ J; (d) the isomorphisms of powers, X^pt ≅ X |
| 2.4 | VerticalFluxReduction 2.5 | design text on the board | yes | (a) images, powers, mass, tl, dim obj(through) ≤ tl; (b) env, open; (c) up, down, the two squares; (d) pavilion |
| 2.4 | HyperfiniteLengthCategoriesPartIII 3.9 | design text on the board | yes | (d) the hull of a zone |
| 2.4 | HyperfiniteLengthCategoriesPartIII 3.12 | design text on the board | yes | (c) rank–nullity on every subobject; (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.4 | HyperfiniteLengthCategoriesPartIII 3.13 | design text on the board | yes | (a) injective iff ker = ⊥, surjective iff range = ⊤ |
| 2.4 | HyperfiniteLengthCategoriesPartIII 3.14 | design text on the board | yes | (a) subobjects as objects, quotients, dim X/U = dim X − dim U |
| 2.4 | HyperfiniteLengthCategoriesPartIII 4.15 | design text on the board | yes | (a) products; membership in ΠU coordinatewise for index types small at the precision |
| 2.5 | VerticalFluxReduction 1.1 | design text on the board | yes | (c) matrices Mat_G(I, J); (d) act on powers, natural in the object |
| 2.5 | VerticalFluxReduction 1.2 | design text on the board | yes | (a) wires, A × B, ΠW and the knobs; (c) run, ψ_W with components run(eval_i) |
| 2.5 | VerticalFluxReduction 2.5 | design text on the board | yes | (a) images, powers, mass, tl, dim obj(through) ≤ tl; (b) env, open; (c) up, down, the two squares; (d) pavilion |
| 2.5 | VerticalFluxReductionPartII 3.9 | design text on the board | yes | (a) jobs; (b) berths, base^I; (c) moves closed under 0, id, sums, composites; good maps and act(F) are moves |
| 2.5 | HyperfiniteLengthCategoriesPartII 4.13 | design text on the board | yes | (c) telescoping with errors over a type small at F ≤ G |
| 2.6 | GlobalAndLocalRegisters §5.13 | head of its open pull request | yes | (ii) every object of C depth complete at every N ≼ A; (iii) browse |
| 2.6 | VerticalFluxReduction 1.2 | design text on the board | yes | (a) wires, A × B, ΠW and the knobs; (c) run, ψ_W with components run(eval_i) |
| 2.6 | VerticalFluxReduction 2.5 | design text on the board | yes | (a) images, powers, mass, tl, dim obj(through) ≤ tl; (b) env, open; (c) up, down, the two squares; (d) pavilion |
| 2.6 | VerticalFluxReduction 3.7 | design text on the board | yes | (a) plate axioms as 2.6(b) lists them; (b) strictification; (c) the theorem; (d) pass(U) ≤ pass(V) iff ℓ(U ⊓ V) = ℓ(U), joins kept |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.9 | design text on the board | yes | (d) the hull of a zone |
| 2.6 | HyperfiniteLengthCategoriesPartIII 4.15 | design text on the board | yes | (a) products; membership in ΠU coordinatewise for index types small at the precision |
| 2.7 | RestrictionSpacesOfStations §3.13 | head of its open pull request | yes | (a) whole objects; (b) subobject of a zone, byMap legal, additive, functorial, byMap(0) = 0 |
| 2.7 | VerticalFluxReduction 3.7 | design text on the board | yes | (a) plate axioms as 2.6(b) lists them; (b) strictification; (c) the theorem; (d) pass(U) ≤ pass(V) iff ℓ(U ⊓ V) = ℓ(U), joins kept |
| 2.7 | HyperfiniteLengthCategories 3.8 | design text on the board | yes | (b) testable types and probes; (d) every testable type an internal retract of a probe |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.7 | design text on the board | yes | D(U, V) = dim U − dim(U ⊓ V); (a) ⊆[s]; (b) a zone below another of no smaller dimension equals it; (d) D(U, V) = dim(U ⊔ V) − dim V |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.14 | design text on the board | yes | (a) subobjects as objects, quotients, dim X/U = dim X − dim U |
| 2.8 | RestrictionSpacesOfStations §3.13 | head of its open pull request | yes | (a) whole objects; (b) subobject of a zone, byMap legal, additive, functorial, byMap(0) = 0 |
| 2.8 | VerticalFluxReductionPartII 3.9 | design text on the board | yes | (a) jobs; (b) berths, base^I; (c) moves closed under 0, id, sums, composites; good maps and act(F) are moves |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.12 | design text on the board | yes | (c) rank–nullity on every subobject; (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.9 | ExtractionOfGaussianFlags §2.3 | head of its open pull request | yes | (a) bands; (b) vertical arrows with D ≤ G ≤ H, pass, unit, width bound; (c) windows and live subobjects |
| 2.9 | ExtractionOfGaussianFlags §2.5 | head of its open pull request | yes | (a) recipients; (b) equipment with ledgerD ≤ G < H and depth completeness at iterCap; (c) no port: dim 1, id + id injective, a clock with q equivalent to v(ledgerD) |
| 2.9 | GlobalAndLocalRegisters §4.11 | head of its open pull request | yes | depth completeness at D ∈ ℕˢ |
| 2.9 | GlobalAndLocalRegisters §5.13 | head of its open pull request | yes | (ii) every object of C depth complete at every N ≼ A; (iii) browse |
| 2.9 | RestrictionSpacesOfStations §3.13 | head of its open pull request | yes | (a) whole objects; (b) subobject of a zone, byMap legal, additive, functorial, byMap(0) = 0 |
| 2.9 | VerticalFluxReduction 1.2 | design text on the board | yes | (a) wires, A × B, ΠW and the knobs; (c) run, ψ_W with components run(eval_i) |
| 2.9 | VerticalFluxReductionPartII 1.1 | design text on the board | yes | (a) regime with EjS_50 ≤ G and Slack_680000000 ≼ A; (d) synchronized, good, total = V^Big |
| 2.9 | HyperfiniteLengthCategories 2.5 | design text on the board | yes | transfer, clauses (a)–(d) |
| 2.9 | HyperfiniteLengthCategoriesPartII 5.14 | design text on the board | yes | (b)–(e): Q_i, Slack_i, Cloud_i, Ej_j; Ej_0 = Q_K = Slack_0, Ejbits_j = Qbits_K^(j+1), 1 ≺_(Q_(K−1)) Slack_i |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.7 | design text on the board | yes | D(U, V) = dim U − dim(U ⊓ V); (a) ⊆[s]; (b) a zone below another of no smaller dimension equals it; (d) D(U, V) = dim(U ⊔ V) − dim V |
| 2.9 | HyperfiniteLengthCategoriesPartIII 4.17 | design text on the board | yes | (c) dim ΠU = Σ dim U_i; (d) dim Π A_i = Σ dim A_i |
| 3.10 | VerticalFluxReduction 1.1 | design text on the board | yes | (c) matrices Mat_G(I, J); (d) act on powers, natural in the object |
| 3.10 | VerticalFluxReductionPartII 1.2 | design text on the board | yes | (a) validity: dim V and targets moderate, not tiny at EjS_5, tests small at SlackS_550000000 and nonempty; (b) setups with the doubling clause |
| 3.10 | VerticalFluxReductionPartII 3.9 | design text on the board | yes | (a) jobs; (b) berths, base^I; (c) moves closed under 0, id, sums, composites; good maps and act(F) are moves |
| 3.10 | VerticalFluxReductionPartII 5.18 | design text on the board | yes | (a) guarded sectors (tl(f(x), x) tiny at EjS_8) and the four clauses of a page band |
| 3.10 | HyperfiniteLengthCategoriesPartIII 1.1 | design text on the board | yes | (a) precisions, vanishing at s |
| 3.10 | HyperfiniteLengthCategoriesPartIII 2.7 | design text on the board | yes | D(U, V) = dim U − dim(U ⊓ V); (a) ⊆[s]; (b) a zone below another of no smaller dimension equals it; (d) D(U, V) = dim(U ⊔ V) − dim V |
| 3.10 | HyperfiniteLengthCategoriesPartIII 3.12 | design text on the board | yes | (c) rank–nullity on every subobject; (d) D(f(U), V) = D(U, f⁻¹V) |
| 3.11 | VerticalFluxReduction 1.2 | design text on the board | yes | (a) wires, A × B, ΠW and the knobs; (c) run, ψ_W with components run(eval_i) |
| 3.11 | VerticalFluxReductionPartII 3.9 | design text on the board | yes | (a) jobs; (b) berths, base^I; (c) moves closed under 0, id, sums, composites; good maps and act(F) are moves |
| 3.12 | ObstructionToMixing §0.28 | head of its open pull request | yes | (a) environments: d with s, zmin, M, ε |
| 3.12 | ObstructionToMixingPartII §0.23 | head of its open pull request | yes | cells, bricks and stocks, read at (d) as 3.12 cites it |
| 3.12 | ObstructionToMixingPartII §0.24 | head of its open pull request | yes | (a) signed cell tables and scalars (entries of absolute value ≤ 1); (b) Missing; (e) Ready asks a signed cell table |
| 3.12 | ObstructionToMixingPartII §1.1 | head of its open pull request | yes | actions of an internal stock on an object, the seven laws |
| 3.12 | ObstructionToMixingPartII §1.2 | head of its open pull request | yes | (c) identity and products of scalars; (d) post and pre of a signed cell table by a scalar |
| 3.12 | ObstructionToMixingPartIII §6.20 | head of its open pull request | yes | clock_G for EjS_2 ≤ G, q_c = n = 2^bit; (a) n^(2^20) = Q_K; (b) clock_G is a clock of G |
| 3.12 | ObstructionToMixingPartIII §6.21 | head of its open pull request | yes | (a) Active(L, ρ); (b) Veto(L, e, S) over all G ≥ EjS_2, objects of dimension 1 with ker(id + id) = ⊥ |
| 3.12 | ExtractionOfGaussianFlags §2.5 | head of its open pull request | yes | (a) recipients; (b) equipment with ledgerD ≤ G < H and depth completeness at iterCap; (c) no port: dim 1, id + id injective, a clock with q equivalent to v(ledgerD) |
| 3.12 | SamplingFromExpandingNets §1.1 | head of its open pull request | yes | clocks, q = 2^L |
| 3.12 | SamplingFromExpandingNets §1.6 | head of its open pull request | yes | (c) Port(c, V) |
| 3.12 | VerticalFluxReductionPartII 1.1 | design text on the board | yes | (a) regime with EjS_50 ≤ G and Slack_680000000 ≼ A; (d) synchronized, good, total = V^Big |
| 3.12 | VerticalFluxReductionPartII 1.2 | design text on the board | yes | (a) validity: dim V and targets moderate, not tiny at EjS_5, tests small at SlackS_550000000 and nonempty; (b) setups with the doubling clause |
| 3.12 | VerticalFluxReductionPartII 3.9 | design text on the board | yes | (a) jobs; (b) berths, base^I; (c) moves closed under 0, id, sums, composites; good maps and act(F) are moves |
| 3.12 | HyperfiniteLengthCategoriesPartII 5.14 | design text on the board | yes | (b)–(e): Q_i, Slack_i, Cloud_i, Ej_j; Ej_0 = Q_K = Slack_0, Ejbits_j = Qbits_K^(j+1), 1 ≺_(Q_(K−1)) Slack_i |
| 4.13 | ExtractionOfGaussianFlags §2.3 | head of its open pull request | yes | (a) bands; (b) vertical arrows with D ≤ G ≤ H, pass, unit, width bound; (c) windows and live subobjects |
| 4.13 | ExtractionOfGaussianFlags §2.5 | head of its open pull request | yes | (a) recipients; (b) equipment with ledgerD ≤ G < H and depth completeness at iterCap; (c) no port: dim 1, id + id injective, a clock with q equivalent to v(ledgerD) |
| 4.13 | ExtractionOfGaussianFlags §2.6 | head of its open pull request | yes | (b) Output(P) |
| 4.13 | ExtractionOfGaussianFlags §2.8 | head of its open pull request | yes | no port and equipped imply Output(P), for all scales G, H and both categories |
| 4.13 | ExtractionOfGaussianFlags §2.9 | head of its open pull request | yes | (a) templates: N testable, emit, penalty, (stack) along an isomorphism, (lift) from Output(P) |
| 4.13 | VerticalFluxReduction 3.7 | design text on the board | yes | (a) plate axioms as 2.6(b) lists them; (b) strictification; (c) the theorem; (d) pass(U) ≤ pass(V) iff ℓ(U ⊓ V) = ℓ(U), joins kept |
| 4.13 | VerticalFluxReductionPartII 3.11 | design text on the board | yes | (a) prices, leaks; (b) security, safe closed under ⊓, ⊔; (c) test pages, sf, pr, denom; (d) rated, base^I rated for |I|ₕ ≤ EjN_12 |
| 4.13 | VerticalFluxReductionPartII 5.18 | design text on the board | yes | (a) guarded sectors (tl(f(x), x) tiny at EjS_8) and the four clauses of a page band |
| 4.13 | VerticalFluxReductionPartII 5.19 | design text on the board | yes | (e) every test page of a job has a page band |
| 4.13 | HyperfiniteLengthCategoriesPartII 5.14 | design text on the board | yes | (b)–(e): Q_i, Slack_i, Cloud_i, Ej_j; Ej_0 = Q_K = Slack_0, Ejbits_j = Qbits_K^(j+1), 1 ≺_(Q_(K−1)) Slack_i |
| 4.13 | HyperfiniteLengthCategoriesPartVI 4.14 | design text on the board | yes | sectors, obj, up, through; (a) dim obj(through(a, b)) = D(b.lo, a.hi) |
| 4.14 | ExtractionOfGaussianFlags §2.9 | head of its open pull request | yes | (a) templates: N testable, emit, penalty, (stack) along an isomorphism, (lift) from Output(P) |
| 4.14 | VerticalFluxReduction 2.5 | design text on the board | yes | (a) images, powers, mass, tl, dim obj(through) ≤ tl; (b) env, open; (c) up, down, the two squares; (d) pavilion |
| 4.14 | VerticalFluxReductionPartII 3.9 | design text on the board | yes | (a) jobs; (b) berths, base^I; (c) moves closed under 0, id, sums, composites; good maps and act(F) are moves |
| 4.14 | VerticalFluxReductionPartII 3.10 | design text on the board | yes | score inequality along moves; (a) supermodular; (d) packings, v(a^I, U^I) = res|I|ₕ·v(a, U); (f) packing of I copies of base^J into base^H |
| 4.14 | VerticalFluxReductionPartII 3.11 | design text on the board | yes | (a) prices, leaks; (b) security, safe closed under ⊓, ⊔; (c) test pages, sf, pr, denom; (d) rated, base^I rated for |I|ₕ ≤ EjN_12 |
| 4.14 | VerticalFluxReductionPartII 4.16 | design text on the board | yes | (a) tinyHorizon, n ≤ Cloud_2 suffices; (c) browsable types; (d) choice with ε > 0 |
| 4.14 | HyperfiniteLengthCategoriesPartII 3.8 | design text on the board | yes | (e) maxima on nonempty testable types; (f) legal selections |
| 4.14 | HyperfiniteLengthCategoriesPartII 4.12 | design text on the board | yes | (a) small types; (b) residue sums |
| 4.14 | HyperfiniteLengthCategoriesPartIII 4.17 | design text on the board | yes | (c) dim ΠU = Σ dim U_i; (d) dim Π A_i = Σ dim A_i |
| 4.15 | VerticalFluxReductionPartII 1.1 | design text on the board | yes | (a) regime with EjS_50 ≤ G and Slack_680000000 ≼ A; (d) synchronized, good, total = V^Big |
| 4.15 | VerticalFluxReductionPartII 1.2 | design text on the board | yes | (a) validity: dim V and targets moderate, not tiny at EjS_5, tests small at SlackS_550000000 and nonempty; (b) setups with the doubling clause |
| 4.15 | VerticalFluxReductionPartII 3.9 | design text on the board | yes | (a) jobs; (b) berths, base^I; (c) moves closed under 0, id, sums, composites; good maps and act(F) are moves |
| 4.15 | VerticalFluxReductionPartII 3.11 | design text on the board | yes | (a) prices, leaks; (b) security, safe closed under ⊓, ⊔; (c) test pages, sf, pr, denom; (d) rated, base^I rated for |I|ₕ ≤ EjN_12 |
| 4.15 | HyperfiniteLengthCategoriesPartII 2.6 | design text on the board | yes | (a) R_G; (b) res |
| 4.15 | HyperfiniteLengthCategoriesPartII 4.12 | design text on the board | yes | (a) small types; (b) residue sums |
| 4.15 | HyperfiniteLengthCategoriesPartII 5.14 | design text on the board | yes | (b)–(e): Q_i, Slack_i, Cloud_i, Ej_j; Ej_0 = Q_K = Slack_0, Ejbits_j = Qbits_K^(j+1), 1 ≺_(Q_(K−1)) Slack_i |
| 4.16 | RegretMinimizationAndEquilibria Layer 1 (§1.6) | the unit this package adds at the end of Layer 1 (main ends at 1.5; 1.6 is free there and at the two open revisions) | yes | (i) and (ii) as 4.16(a) uses them; see C01 for the form of the citation |
| 4.16 | VerticalFluxReductionPartII 1.2 | design text on the board | yes | (a) validity: dim V and targets moderate, not tiny at EjS_5, tests small at SlackS_550000000 and nonempty; (b) setups with the doubling clause |
| 4.16 | VerticalFluxReductionPartII 4.16 | design text on the board | yes | (a) tinyHorizon, n ≤ Cloud_2 suffices; (c) browsable types; (d) choice with ε > 0 |
| 4.16 | HyperfiniteLengthCategories 2.5 | design text on the board | yes | transfer, clauses (a)–(d) |
| 4.16 | HyperfiniteLengthCategoriesPartII 2.7 | design text on the board | yes | (b) lifts of legal residue families; (d) small types |
| 4.16 | HyperfiniteLengthCategoriesPartII 4.12 | design text on the board | yes | (a) small types; (b) residue sums |
| 4.16 | HyperfiniteLengthCategoriesPartII 5.14 | design text on the board | yes | (b)–(e): Q_i, Slack_i, Cloud_i, Ej_j; Ej_0 = Q_K = Slack_0, Ejbits_j = Qbits_K^(j+1), 1 ≺_(Q_(K−1)) Slack_i |
| 4.17 | VerticalFluxReductionPartII 1.1 | design text on the board | yes | (a) regime with EjS_50 ≤ G and Slack_680000000 ≼ A; (d) synchronized, good, total = V^Big |
| 4.17 | VerticalFluxReductionPartII 1.2 | design text on the board | yes | (a) validity: dim V and targets moderate, not tiny at EjS_5, tests small at SlackS_550000000 and nonempty; (b) setups with the doubling clause |
| 4.17 | VerticalFluxReductionPartII 1.3 | design text on the board | yes | (a) Answer with the constants 10, 1 and 1/100; (b) the flux theorem (P) and (A), as 4.18 restates it |
| 4.17 | VerticalFluxReductionPartII 3.11 | design text on the board | yes | (a) prices, leaks; (b) security, safe closed under ⊓, ⊔; (c) test pages, sf, pr, denom; (d) rated, base^I rated for |I|ₕ ≤ EjN_12 |
| 4.17 | HyperfiniteLengthCategoriesPartII 5.14 | design text on the board | yes | (b)–(e): Q_i, Slack_i, Cloud_i, Ej_j; Ej_0 = Q_K = Slack_0, Ejbits_j = Qbits_K^(j+1), 1 ≺_(Q_(K−1)) Slack_i |
| 4.18 | InterpolationAtRetainedPlaces §6.21 | head of its open pull request | yes | pools, paints, yield, Prediction |
| 4.18 | ExtractionOfGaussianFlags §2.8 | head of its open pull request | yes | no port and equipped imply Output(P), for all scales G, H and both categories |
| 4.18 | VerticalFluxReduction 3.7 | design text on the board | yes | (a) plate axioms as 2.6(b) lists them; (b) strictification; (c) the theorem; (d) pass(U) ≤ pass(V) iff ℓ(U ⊓ V) = ℓ(U), joins kept |
| 4.18 | VerticalFluxReductionPartII 1.3 | design text on the board | yes | (a) Answer with the constants 10, 1 and 1/100; (b) the flux theorem (P) and (A), as 4.18 restates it |
| 4.18 | VerticalFluxReductionPartII 2.8 | design text on the board | yes | Prediction(m, r) for every input, mill and pool, no regime |
| 4.18 | VerticalFluxReductionPartII 3.9 | design text on the board | yes | (a) jobs; (b) berths, base^I; (c) moves closed under 0, id, sums, composites; good maps and act(F) are moves |

The first six suppliers of the table (107 rows) were read in their design texts on the board, the others at the heads of their open pull requests, and RegretMinimizationAndEquilibria on main with the unit this package adds.

## Not verifiable

- The section ids of VerticalFluxReduction, VerticalFluxReductionPartII and HyperfiniteLengthCategories with its Parts II, III and VI: these six roadmaps are in the merge order before this one but have no README on main or at an open head. Each cited section exists, with the clauses used, in the design text the board holds for it; whether it keeps its id when that roadmap is written out cannot be known here.
- That the stocks, signed cell tables and readiness of a setup in VerticalFluxReductionPartII §1.2(b), which that text cites from SimultaneousArithmeticRealization §§1.1 and 1.2, are those of ObstructionToMixingPartII §§0.23 and 0.24, which 3.12 uses: ObstructionToMixingPartII says its sections belong with that roadmap's Layer 1 and the clause letters agree ((a) tables, (e) readiness), but SimultaneousArithmeticRealization has no README to compare.
- That the collection's development builds: its files were read as text, none has `sorry`, and nothing was built. The statuses "proved in the collection's Lean development" rest on the declarations being there with closed terms.
- The two signatures of the supplier addition were not elaborated in this pass; they were read against the supplier's file on main.
- How the formal proofs of the three end goals apply the reduction (the Summary's second sentence): the board's text for RestrictionToSynchronizedIntervalsPartII names the flux theorem "proved in VerticalFluxReductionPartIII §18" among its inputs; the proofs themselves were not opened.

## Source issues

- none

## For the human reviewers

- **Suppliers not yet in the tree.** Six suppliers (VerticalFluxReduction, its Part II, HyperfiniteLengthCategories and its Parts II, III, VI) exist only as design texts on the board; 107 of the 135 citations on needs lines point to them. The port has to follow them.
- **Licence.** All three sources are files of the repository openai/math at commit 25d68c0, recorded in `sources.toml` as Apache-2.0 with the copyright line of the licence's appendix not filled in; the roadmap restates 181 declarations of its folder lean/OAI/NumberTheory/EllipticRank/Flux in prose, under other names. `Suggested.lean` declares nothing.
- **Arrangement.** The 18 sections correspond to the 26 cited files of that folder (README lines 104–573, the locator lines). The order is forced by the needs lines; whether a section-per-file restatement of a formal development is acceptable is the maintainers' to say.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "87d0922c23769ea759024c33aebf8a584af0bd5b", "job": "RT-VerticalFluxReductionPartIII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->

<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45077#issuecomment-8073998448 -->
Review (claude) of 53d99ce

Verdict: accepted

**Source independence:** 7 passages compared with 4 sources, none reproduced (longest shared run 10 words, OAI26TSF line 22089); largest share OAI26lib, 14 of 27 locators; contents compared with OAI26lib (a file tree) and with OAI26TSF §16.1: independent.

**Research link:** the consequences and contracts are steps of the two OpenAI Math Release preprints (OpenAI, 2026), on finiteness of Tate–Shafarevich groups (§16.1) and on the Birch and Swinnerton-Dyer conjecture over ℚ (§3.4.1), and of their Lean library; Layer 0 is classical ramification theory (Milne, 2020, Theorems 3.35 and 7.58). Rests on the README and on the four texts, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: every headline has a declaration in the OpenAI collection's library (Rectangle/Eval.lean, Rectangle/Gap.lean, Place/Inertia.lean, Place/API.lean, read at commit 25d68c0). The field test passes on its own: number theory.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted: no statement, Check or route was found false, every sampled locator holds, every filed section is carried, and the direction of supply is sound. Seven small corrections and five format notes are listed for the package stage; none blocks. The most important one is that the citations of the five family suppliers are written without a section sign, and those of Parts I and II by the filed numbers rather than by ids a heading will carry, so they must be rewritten when those roadmaps can be read. Parts I and II of the family have no design yet, so their clauses could be checked only against their filed texts.

## C01 — The citations of the five family suppliers carry no section sign, and those of Parts I and II use numbers that no heading will carry

A reader of the `*Needs:*` lines, and the tools that build the merge order from them, cannot resolve `RestrictionSpacesOfStations 5` or `RestrictionSpacesOfStationsPartII 8`: the Conventions (the bullet "Citations of the family", line 32) say that such a number means "section k.n, k the layer that holds section n", and the triage of Part II (`packages/RestrictionSpacesOfStationsPartII/target.md`, item C1) plans the ids 1.1–1.6, 2.7, 3.8–3.16, 4.17–4.18 and 5.19–5.20. So Part II's section page will be §3.8, its cold page §3.9, its flight page §3.10, its mask and price pages §3.13, Pages §3.16 and plus slots §5.19, while the lines say 8, 9, 10, 13, 16 and 19. The citations of HyperfiniteLengthCategories and its Parts II and III do use the ids of their designs (I checked all 23 against the headings of the three designs), but also without `§`. As long as none of the five is in the tree, no check sees these edges, and the merge order built from the lines does not know that this roadmap stands after them.

The smallest change, at the package stage, when the five can be read: write each citation on the `*Needs:*` lines and in the three Dependencies paragraphs with the sign and the id of the heading (`RestrictionSpacesOfStationsPartII §3.9`, `HyperfiniteLengthCategoriesPartII §2.6`), and replace the rule "k the layer that holds section n" in the Conventions by the two-column table from the family's short references to those ids. The prose may keep the short references once the table is there.

## C02 — The Conventions promise a companion Lean file that imports the companion files of other roadmaps

The bullet "Formal statements" (line 56) says that the statements of Layers 1 and 2 are stated "against the companion files of those roadmaps". A companion file may import only Mathlib and Tau Ceti modules at the pins; the supplier PressureLawsAndTaggedPacketsPartIII says so of its own file ("imports no roadmap's file", module docstring of its `Suggested.lean`). The carriers of Layers 1 and 2 (plates, printings, pages, length categories) exist in no pinned library, so those statements are not statable at the pins. The same bullet plans "the elementary core of the toll bound of 1.6(d) for real numbers", which is an inequality between free real variables and names none of the roadmap's objects.

The smallest change: say that the companion file states 0.14 (statable from Mathlib with one-line definitions of Unram, diffLog, the root discriminant logarithm and "inertial at v"), and that its module docstring names 1.5(e), 1.6(d)–(f) and the contracts of Layer 2 as not statable at the pins, the missing carriers being station plates and length categories; and drop the real-number core of the toll bound.

## C03 — The guide to the layers says the order is forced by dependencies that the `*Needs:*` lines do not have

"How to read the build" (line 19) ends: "The order is forced: 1.2 uses 0.14, 1.3–1.6 use 1.1–1.2, and the definitions of Layer 2 use the evaluations, branch actions and sections of Layer 1". The `*Needs:*` lines say otherwise: 1.3 lists no section of this roadmap; 1.4 lists 1.1 only; 1.5 lists 1.3 and 1.4; 1.6 lists 1.2; and no section of Layer 2 lists a section of Layer 0 or 1 (2.7–2.13 use ev, br and the sections as operations of a printing, from RestrictionSpacesOfStationsPartII, not the theorems of Layer 1). An implementer reading the guide would schedule Layer 2 behind Layer 1 for no reason.

The smallest change: "1.2 uses 0.14 and 1.1; 1.4 uses 1.1; 1.5 uses 1.3 and 1.4; 1.6 uses 1.2; Layer 2 uses no section of Layers 0 and 1, and inside it 2.9 uses 2.8, 2.10 uses 2.7, and 2.11–2.13 use the sections before them."

## C04 — The Check "The coefficients 2 and 3 are needed" shows only that the pair (1, 1) fails

In the second Check of 1.6 (line 301) the instance is ℚ(i), p = 2, n·s.t integral, where diff(2) = log 2 and the toll is exactly 3·s.t·log 2. The Check compares it with s.t·(diff + log p) = 2·s.t·log 2, which is too small, and with s.t·(2·diff + 3·log p) = 5·s.t·log 2. But on this instance 2·diff + 1·log p = 3·log 2 and 1·diff + 2·log p = 3·log 2 also reach the toll, so the instance does not show that the coefficient 3, or the coefficient 2, is needed. (For ℚ(√−3) at p = 3, diff = (log 3)/2, ⌈diff/log p⌉ = 1 and the toll is 3·s.t·log 3; there 2·diff + 2·log p = 3·log 3 still suffices.)

The smallest change: retitle the Check "The bound s.t·(diff(p) + log p) is too small" and keep its body; or add the reason for the 3, that ⌈diff/log p⌉·log p can come arbitrarily close to diff + log p from below when diff/log p is just above an integer.

## C05 — Three `*Needs:*` lines omit the section that defines the objects of their statements

The statement of 1.3 is about vx, vy₂ and vy, that of 1.5 about ev and resX, and 1.6 defines its predicates by "Flies(s, p, m, m′, A) is the flight predicate of the printing … (RestrictionSpacesOfStationsPartII §7)"; all are operations of a printing, defined in that §7, which the `*Needs:*` lines of 1.3 (line 192), 1.5 (line 256) and 1.6 (line 294) do not list (that of 1.4 does). 1.5(e) is a statement about a map into the hyperfinite product Π_i X(s_i), which is HyperfiniteLengthCategoriesPartIII §4.15; the line lists §4.17 (its dimension) but not §4.15. No schedule changes, since the pages cited need the printing themselves; the lines are just incomplete. Add the two items, and repeat them in the Dependencies paragraph of Layer 1.

## C06 — The pinned Tau Ceti states half of 0.14(a)(iii), and the README does not cite it

"Already in the library" (line 555) names Mathlib only, and there is no "From Tau Ceti" entry. At the pin, `Ideal.isUnramifiedIn_iff_forall_inertia_eq_bot` (TauCeti/NumberTheory/RamificationInertia/Unramified.lean) says that a maximal ideal of the base is unramified in a finite flat invariant extension exactly when every inertia group above it is trivial, and `Ideal.isUnramifiedAt_iff_inertia_eq_bot_of_isMaximal` (same file) is the statement at one prime. With Mathlib `NumberField.not_dvd_discr_iff_isUnramifiedIn` this is 0.14(a)(iii) read at the prime 𝔭_v. What 0.14 adds is the reading at an embedding, (a)(i); that is worth saying, and an implementer should start from these declarations. Add the two names to "Already in the library" and a "From Tau Ceti" entry.

## C07 — The plan records no entry for 0.14, which the README says belongs with another roadmap

The Scope (line 543) says that the facts of 0.14 "belong with the places of number fields of PressureLawsAndTaggedPacketsPartIII §3.6 and are stated here"; that roadmap is still a pull request, so stating them here, in a section of their own that says where they belong, is right. The plan's list of statements planned for suppliers is empty; it should carry one entry for 0.14 with this roadmap as the place where it is written and PressureLawsAndTaggedPacketsPartIII Layer 3 as the roadmap it belongs to, so that the package stage records it.

## N01 — In the Check "The zero cut" of 2.10, "it is synchronised exactly when height(⊥) = 0" leaves open what the supplier settles: the height of a gauge vanishes at ⊥ (RestrictionSpacesOfStations §19(a) of the family's numbering), so the zero cut of plain plates is always synchronised.

## N02 — The list "Words with other meanings elsewhere" could name three more homonyms at open roadmaps: the toll of an inner datum (PressureLawsAndTaggedPacketsPartII §3.10), the flights, bills and quotes of reels (PressureLawsAndTaggedPacketsPartIV §2.2), and the rebasing, minting and upgrades of reels (SimultaneousArithmeticRealizationPartIII §§0.19, 2.12).

## N03 — The précis of the source's natural pair of cuts in 2.10 (line 397) shares a run of ten words with OAI26TSF, Definition 16.12 (OAI26TSF line 22089); it is a summary for comparison and not a reproduction, but a rewording ("two cuts, one inside the other, in each section and each slot …") would remove the run.

## N04 — In the Conventions (line 33), "ht, price, htB and priceB are the sizes of RestrictionSpacesOfStationsPartII §2(b), divided by n" reads as a second division; those sizes are already the row heights and prices divided by n.

## N05 — The Check "Both sides of the critical width" of 1.5 uses dim V(x) = 3·unit and the dimension of X(s) × X(t), which need the section page as well as the cold page of (c); say "with both pages".

## Questions for the author

- RestrictionToSynchronizedIntervalsPartII is filed as stating the inertia field "with a classical proof" in its §8 (the filed text of LocalDifferentsThroughEmbeddings says so). It has no design yet, so I could not check that it will cite 0.14(a)(iii) and not state it again. Is that settled in its triage?
- Is the coefficient 3 of log p in 1.6(d) attained in the limit for station fields? For a Galois field a ramified p has diff(p) ≥ (log p)/2 (PressureLawsAndTaggedPacketsPartIII §3.6(e)), so the ratio diff/log p avoids (0, 1/2); I did not look for a field where it is just above an integer.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.14 "inertial at v" | ℚ(i), conjugation c, p = 2, 3, 5 | p = 2: the valuation ring is {a + bi : a, b ∈ ℤ_(2)}, cx − x = −2bi, norm ≤ 1/2 < 1; p = 3: c(i) − i = −2i, norm 1; p = 5, 𝔭_v = (2 + i): c(2 + i) − (2 + i) = −2i, norm 1 | inertial at 2 only | none |
| 0.14(a)(i) | σ with σy − y ∈ 𝔭_v on O_K; x = a/b, b ∉ 𝔭_v | σx − x = ((σa − a)b − a(σb − b))/(b·σb); numerator in 𝔭_v, norm of b·σb equal to 1 | both directions hold | none |
| 0.14(a)(ii), (iii) | ℚ(i) at 2, 3, 5; cubic α³ = α + 1 | inertia orders 2, 1, 1 against e = 2, 1, 1; disc −4; cubic: (x − 3)(x − 10)² = x³ − 23x² + 160x − 300 ≡ x³ − x − 1 mod 23, disc −23, automorphism group trivial, 23 ramified | holds for Galois K; the cubic refutes it without "Galois" | none (the Check is there) |
| 0.14(b) | ℚ; ℚ(i); ℚ(√−3); s = {3, 5} for ℚ(i) | 0 = empty sum; 2·log 2/2 = log 2 = (log 4)/2; (log 3)/2 = 0.549306; s = {3, 5}: 0 ≠ 0.693147 | holds exactly when s contains the primes of the discriminant | none |
| 1.1(a) | x = 1/2 in ℚ(i); x = 0 | row norm 1/2, log⁺ = 0 = home(1/2); scalar(0) = 0 is not Full, excluded by x ≠ 0 | holds | none |
| 1.1(b), (b′) | x = 1/2; A = 0, r > 0 | clearers of scalar(1/2) are 2ℤ[i] ∖ {0}, house ≥ log 2, price (log 2)/n; b = 2: (log 2)/n ≤ price + 1/n, home(1) = 0; A = 0: b = 1, 0 ≤ r | holds; (b) is r = price + 1/n | none |
| 1.2(a)–(c′) | A = 1 at the identity, 0 at c, for ℚ(i) at 2 and 5 | at 2: A(v, c·1) = 0 ≠ 1 = A(v, 1), and 2 ramifies; at 5 only g = 1 is inertial | incoherent at 2, coherent at 5 | none |
| 1.2(d) | ℚ(i), a menu containing 2 | Σ diff = log 2 = rd; diff(2) = rd, so diff ≤ rd is attained | holds | none |
| 1.3(c) | x ≤ y; y < x with x ≲_G y | x ≤ y: Pass(x, y, 1), v(x) ≤ v(y); y < x: v(y) ≤ v(x) and unit·res x ≤ unit·res y, common den, so equality of zones | holds | none |
| 1.3(e) | m = 1; the triple (ℓ, x, ℓ + x) in clause (9) of the section page | logSize(1) = 0 and (e) is the injectivity of (c); ℓ + x ≤ y + 1 is a width; the copair restricted to (0, u) is injective; Pass(x, ℓ + x, natMat m) from ht ≤ ℓ | holds | none |
| 1.4(a), (b) | A = 0; b = 0; b = 2 | br(s, 0) = 2·br(s, 0); ver(s, scalar 0) = 0 is not bijective, excluded by b ≠ 0; price(scalar 2) ≤ (log 2)/n | holds | none |
| 1.5(a), (b) | x = μ_s; t = s; t′ ≤ t ≤ s | ev(s, μ_s) = id; resX(s, s) = ev(s, μ_s) = id; resX(t, t′)∘ev(t, μ_s) = ev(t′, μ_s) | holds | none |
| 1.5(c)–(g) | t = s; res μ = 1 with res x = 3, 2; one-point I; empty I | t = s: rank unit·1 against the formula's 2·unit at res x ≥ 2; apart: ranks 2·unit, 2·unit against dimensions 3·unit, 2·unit; empty I: target zero, rank 0, surjective, injective only if unit·res x = 0 | apartness needed; (e) on one slot is (g) | N05 |
| 1.6(a), (b) | powMat(p, −1); e = 0 | norm of 1/p is p > 1: not m → m; twist(m, 1) → m by clause (9) at −1; powMat(p, 0) = 1 | holds | none |
| 1.6(d) | n = 10, s.t = 1/4, p = 2 in ℚ(i); n·s.t integral; ℚ(√−3) at 3 | ord 3; fares 0.207944 and 0.415888; toll 0.623832 ≤ 0.35·5·0.693147 = 1.213008; integral case 3·s.t·log 2 against (1,1): 2, (2,1): 3, (1,2): 3, (2,3): 5 times s.t·log 2; ℚ(√−3): toll 3·s.t·log 3 ≤ 4·s.t·log 3 | bound holds; the Check's title claims more than it shows | C04 |
| 1.6(e), (f) | X ≤ 0; X = (1/2)·log p/n; m = m′ | step 0, fare 0; step 1, fare log p/n ∈ [X, X + log p/n]; m = m′: X = toll > 0, gap bill ≥ 1 | holds | none |
| 2.7 | identity; zero; κ < 0 | row weight of 1 is 1 ≤ e^κ exactly for κ ≥ 0; zero rows 0 ≤ e^κ; strut(0) = 2·strut(0) | Checks true; 1.3(c) gives clause (c) for M = 1 | none |
| 2.8 | I empty; I a point | copi over ∅ is 0, mask of ⊥ is (zero object) × ker ev(s, y); one column: {(u, v) : ev(s, y)v = br(s, A)ev(s, x)u}, the relation of MM | Checks true | none |
| 2.9 | band (1, 2), t = 1; A = 0 | b = 2 ≤ 2a, ℓ = log 2 < 1, μ = 0.693147 ≥ 1/quoteMesh, t, b, 1/a ≤ 2 ≤ slotCap; htB(0) = 0 ≤ c.y | clients exist; (e) holds | none |
| 2.10 | U = ⊥ on plain plates; x = 1 | restrict(⊥, x) = ⊥, mass 0, 0 = 0·res x; clause (3) at x = 1 is the definition of mass | Checks true; height(⊥) = 0 always | N01 |
| 2.11 | unit = 0; good cut on plain plates | 0 ≤ₐ limit(c) with limit > 0; clauses (2), (3), (5), (6), (7) give Sync (1)–(4), (6) | Checks true | none |
| 2.12 | span (U, U); x < 0, x > ledge; G = EjS_17 | amount 0, mints nothing; v′ constant outside [0, ledge] and ≥ U₀; Ej_14 ≤ Ej_17, moderate at of(Ej_17); Ej_12 ≥ 2 not tiny, so res(Ej_12) > 0 | (f) holds; Checks true | none |
| 2.13 | trivial span; clause (3) of the mesh law; roomy and not roomy | gain 0; cashBound − floor = μν + target/10⁶, so (3) says μν ≤ 99·target/10⁶; (5), (6) follow from 2.9(e), vacuous when not roomy | (f) holds; Checks true | none |
| Constants of Layer 2 | each row of the table against the library's files | Quota = [2^(Ejbits_14)]; mesh Slack_590000000; sheet bound Slack_580000000; accuracies Slack_600000000 and Ej_12; factors 1/100, 1/10⁸, 1, 50, 1/10⁴; scales EjS_17, EjS_54 | agree with Rebase/Offer.lean, Result.lean, Contract.lean | none |

## Supplier and dependency audit

Dependency check:

```
candidate: RestrictionSpacesOfStationsPartIII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 137 roadmaps, 669 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against 8a9057bb5f84 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. The plan declares no statement for a supplier (see C07). No roadmap of the list of roadmaps never to be cited as suppliers is cited.

Citations resolved:

- IdelicReciprocityCountsAndCyclotomicClassGroups §1.2(e), on main under ShortGRH: the integers x with ‖σ(x)‖ < 1 form a prime above p and the valuation of σ is equivalent to that prime's, for an embedding into an ultrametric normed ℚ_p-algebra. States what 0.14 uses.
- PressureLawsAndTaggedPacketsPartIII, at the head of its open pull request: the Conventions define Unram(K, p) as p ∤ disc K and diffLog(K, p) = −log|disc K|_p/n_K = v_p(disc K)·log p/n_K; §3.6(a) has "Unram(K, p) holds if and only if e_p = 1" for K Galois. It states neither diffLog ≥ 0, nor its vanishing, nor the sum formula, so 0.14(b) duplicates nothing there (its §3.6(e) is the lower bound at ramified primes).
- PressureLawsAndTaggedPackets, at the head of its open pull request: the Conventions define R_K = log|d_K|/n_K.
- HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 4.9; HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 1.4, 2.6, 2.7, 4.10, 4.12, 5.14; HyperfiniteLengthCategoriesPartIII §§2.4, 2.7, 3.9, 3.10, 3.12, 3.13, 3.14, 4.15, 4.16, 4.17: each heading exists in the design of that roadmap on the board. Clauses read: PartII §1.2(b)–(d) (v(of(x)) equivalent to x; tiny at G gives tiny at every smaller scale), §2.6(b) (res x ≤ res y if and only if x ≤ₐ y for moderate x, y; res of a non-moderate element is 0), §2.7(b), (d), §4.12(a) (transfers of finite standard types and [n] for moderate n are small), §4.12(b) (Σ_s(res ∘ g) = res of the hyperfinite sum for g moderate on a light s), §5.14(d)–(e); PartIII §2.7(b), §3.9(c)–(d), §3.10(a)–(b), §3.12(a), (c), §3.13(a), §3.14(a), §4.16(c), §4.17(d). Each states what the route that cites it uses.
- RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartII: read in their filed texts (see Not verifiable). Part I §2(c) has the strict form "commonPrice(A) < r gives one b clearing every A_i at r" that 1.1(b′) uses; §5(a)–(b), §6(a)–(b), §7(c)–(d), §18(a), §19(c) state what 1.1, 1.2, 1.3 and 1.6 use. Part II §§1, 2(b)–(d), 4, 6(b), 7, the nine clauses of the section page, the thirteen of the cold page and the twelve of the flight page, §13, §16, §19: every clause number that a route of 1.3–1.6 cites carries the statement the route uses.

Mathlib at the pin: `Ideal.inertia` and `Ideal.mem_inertia` (Mathlib/RingTheory/Ideal/Defs.lean), `Ideal.card_inertia_eq_ramificationIdxIn` and `Ideal.ramificationIdxIn` (Mathlib/NumberTheory/RamificationInertia/Galois.lean; the hypotheses are a finite flat extension of domains, primes P over p, separable residue fields), `NumberField.discr_ne_zero` (Mathlib/NumberTheory/NumberField/Discriminant/Defs.lean), `NumberField.not_dvd_discr_iff_isUnramifiedIn` (Mathlib/NumberTheory/NumberField/Discriminant/Different.lean), `Nat.prod_factorization_pow_eq_self` (Mathlib/Data/Nat/Factorization/Defs.lean), `padicValInt` (Mathlib/NumberTheory/Padics/PadicVal/Basic.lean), `PadicComplex` (Mathlib/NumberTheory/Padics/Complex.lean). All exist as named.

Duplication by object: a search of the roadmaps on main and at the open heads for "inertial at", diffLog, gap bills, synchronised cuts, rolling families, critical width, grid actions, GoodCut and MeshSale finds only PressureLawsAndTaggedPacketsPartIII (diffLog and Unram, cited) and, on main, SelmerBoundsForAnticyclotomicTwists (elements of a Galois group inertial at a place, another notion). The pinned Tau Ceti has the ideal-theoretic half of 0.14(a)(iii) (C06).

Overlap check: read SimultaneousArithmeticRealizationPartIII, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartIV; nothing shared (homonyms only: toll, flight, bill, quote, rebasing, minting, upgrade; see N02).

## Copyright, licences and scope

Wording: seven passages set beside their sources (the summaries of OAI26TSF §16.1.3 in 1.3 and 2.7, of Definition 16.9 in 1.6, of Definition 16.12 in 2.10, of Theorem 16.13 in 2.13, of OAI26BSD Definition 3.31 in 1.5, and the sentence on Milne's inertia group in 0.14), and the definitions of 2.9–2.13 beside the docstrings of the library's structures. The longest shared run is ten words (N03); the others are at most six, formulas aside. The library's own comments are not taken over.

Arrangement: OAI26lib carries 14 of the 27 source locators (one per section), OAI26TSF 8, Mil20 3, OAI26BSD 2. The library has no table of contents but a tree of files; the 14 sections group 21 of its files, Permit.lean being split between 1.2 and 1.6 and Contract.lean between 2.12 and 2.13. The section numbers are those of the filed text, which the consumers cite. The `*Needs:*` lines force 0.14 → 1.2 → 1.6, 1.1 → 1.4 → 1.5, 1.3 → 1.5, 2.8 → 2.9 → 2.11 → 2.13 and 2.7 → 2.10 → 2.11; the layers are named by their mathematics.

Reuse: the table of constants in the Conventions states values the contracts need, in the roadmap's own form, each with the clause that uses it.

Source independence: 7 passages compared with 4 sources, none reproduced (longest shared run 10 words, OAI26TSF line 22089); largest share OAI26lib, 14 of 27 locators; contents compared with OAI26lib (a file tree) and with OAI26TSF §16.1: independent.

Research link: the consequences and contracts are steps of the two OpenAI Math Release preprints (OpenAI, 2026), on finiteness of Tate–Shafarevich groups (§16.1) and on the Birch and Swinnerton-Dyer conjecture over ℚ (§3.4.1), and of their Lean library; Layer 0 is classical ramification theory (Milne, 2020, Theorems 3.35 and 7.58). Rests on the README and on the four texts, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: every headline has a declaration in the OpenAI collection's library (Rectangle/Eval.lean, Rectangle/Gap.lean, Place/Inertia.lean, Place/API.lean, read at commit 25d68c0). The field test passes on its own: number theory.

## Verified sound

- Sources, the seeded sample (14 targets): every locator of the README was opened. OAI26TSF §16.1 (printed p. 436), §16.1.3 (p. 438), Definition 16.9 (p. 441), §16.1.8 (p. 442), Definition 16.12 and Theorem 16.13 (p. 443), §16.4 (the proof of Theorem 16.13); OAI26BSD §3.4.1 (p. 50), Definition 3.31 (p. 52); Mil20 Theorem 3.35 (p. 60), the subsection "Ramification groups" with the group G₀ and Theorem 7.58 (pp. 130–131), Proposition 8.10 and the diagram after it (pp. 139–140). Page numbers read from the running heads. Each supports the sentence that cites it.
- OAI26lib: the 21 files of the locators opened. Every declaration name the README gives for 0.14, 1.2(c), 1.5, 1.6(d)–(f) and 2.7–2.13 exists in the file named, with the statement of the README: Place/Inertia.lean (mem_padInertia, card_padInertia, unram_iff_padE, unram_iff_inertia, under IsGalois ℚ K and no class), Place/API.lean (the class PlaceAPI with nine fields, unram_iff the second; diffLog_nonneg, Unram.diffLog_eq, rdLog_sum with the hypothesis that every prime outside s is unramified), Place/Complete.lean (placeAPI), Rectangle/Permit.lean (coherent_unram with the instance argument PlaceAPI), Rectangle/Eval.lean (15 theorems; ev_pair_dim_mass under the cold page alone), Rectangle/Gap.lean (toll_le for p in the menu, gapBill, gapBill_fare, mod_gapBill, sub_toll, sub_gapBill), Dense/Grid.lean, Dense/Bill.lean, Rebase/Offer.lean, Sync.lean, Result.lean, Contract.lean (every field of every structure of 2.7–2.13, with the constants), Desk/Finale.lean (RebaseDone) and Desk/Exit.lean (rebase_done). The filed status of 2.13 is borne out.
- Adversarial pass: 24 rows above, all with computed values; no instance refutes a statement, a Check or a route. All 34 Checks evaluated; all true; one title overclaims (C04).
- Principles: no route-specific shortcut (0.14 is stated for every number field, 1.1(b′) at every bound above the price, 1.2(c′) without the class); nothing of another roadmap is planned again; supply runs one way; no algorithm; no copied passage; no machine path, date of work or pull-request number in the README.
- Downstream use: 1.5(e), 9 clauses: plates → RestrictionSpacesOfStationsPartII §7; section and cold pages → its §§8, 9; width, live → its §1; apart, μ → RestrictionSpacesOfStations §6; G-small I → HyperfiniteLengthCategoriesPartII §2.7(d); legal family → HyperfiniteLengthCategories §4.9; res and the residue sum → HyperfiniteLengthCategoriesPartII §§2.6, 4.12(b); the product and its map → HyperfiniteLengthCategoriesPartIII §4.15 (missing from the Needs line, C05); injective, surjective → its §3.13.
- Downstream use: 1.6(d) and (f), 8 clauses: slot, ord → RestrictionSpacesOfStations §6; menu, log p → its §§5, 7; fare, step, diff → RestrictionSpacesOfStationsPartII §2; sepBill, ratioBill, the flight page → its §10; modes, twist, shift → its §6; Sub → its §7 (C05); toll, gap bill → 1.6(d), (e); ≲_G → HyperfiniteLengthCategoriesPartII §1.1.
- Downstream use: a sound rolling family, 2.13(a)–(b), 12 clauses: rooted → 2.12(b); span, g-stable, mints → 2.12(d); rebased sheets → 2.12(e); printing, Pages, trial → RestrictionSpacesOfStationsPartII §§7, 16; Total, Bounded, GoodCut, MeshSale → 2.11; grid action → 2.7(c); RadixSync → 2.10; watered → 2.12(c); quote sheet → 2.9(d). Every clause has a provider.
- In Lean: the design has no companion file; this lane does not elaborate. What the README plans for it is C02.
- Filed text: 13 numbered sections and the preamble compared; departures: none. §2(c) is carried with its hypothesis written as the one field of PlaceAPI that the filed route names, with the sentence that every instance of the class gives it, so the filed statement follows; its status "T1 given its hypothesis" is the filed one. The class is defined in a roadmap that is to cite this section, so it cannot be cited here.

## Beyond the filed text

0.14 (inertia at an embedding and the three laws of diffLog, for every number field, with the citation of Milne), 1.1(b′), 1.2(c′), 2.12(f), 2.13(f), the table of constants, and all Checks. Each was verified above: 0.14 against Mathlib, the library's Place/Inertia.lean and Mil20; 1.1(b′) against the strict form of the supplier's clearing lemma; 1.2(c′) from 0.14(a)(iii); 2.12(f) and 2.13(f) by the computations in the table.

## Not verifiable

- RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartII have no design and no README on the board, only their filed texts and triages. Their clauses were checked against the filed texts; the ids their headings will carry are not fixed (C01).
- The designs of HyperfiniteLengthCategories, PartII and PartIII were read at their heads on the board; they are not accepted yet and may change.
- The downstream consumers (RestrictionSpacesOfStationsPartV and PartVI, InterpolationAtRetainedPlaces II–V, RestrictionToSynchronizedIntervals I–VIII, LocalDifferentsThroughEmbeddings) have no design; what the README says each "is to use" was not checked.
- Nothing was elaborated: this lane does not elaborate, and the library of OAI26lib was read as text, not built.
- Ownership against open pull requests was checked through the search of their READMEs, not by reading each of the 139.

## Source issues

- none

## For the human reviewers

- Licence: the three OpenAI texts are read from the repository openai/math; the filed text says its LICENSE is Apache-2.0 with the copyright line not filled in. I did not open that file. Mil20 is on its author's page and is cited by locator only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "53d99ce8bfbddbb0aa1d12240b63d527ef482b80", "job": "REV-DESIGN-RestrictionSpacesOfStationsPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->

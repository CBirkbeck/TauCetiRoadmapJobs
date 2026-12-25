<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45624#issuecomment-8075417633 -->
Review (claude) of ef14615

Verdict: accepted

**Source independence:** 10 passages compared with 4 sources, none shared beyond formulas and standard terms (longest shared run 6 words, "the sum of the fine lengths", OAI26BSD line 2511); largest share OAI26lib, named in 14 of 26 section-level locators; contents compared with the file tree of OAI26lib and with OAI26TSF §16.1 (16.1.1–16.1.8): independent (1.2, 1.3, 1.6 and 2.9 each gather two or three files, Permit.lean and Contract.lean are each split over two sections, Layer 0 has no file, and the order is the one the needs 1.2 → 1.6, 1.3, 1.4 → 1.5, 2.8 → 2.9, 2.7 → 2.10 → 2.11–2.13 force).

**Research link:** Layers 1 and 2 restate steps of the two OpenAI Math Release preprints (OpenAI, 2026) on finiteness of Tate–Shafarevich groups (§16.1) and on the Birch and Swinnerton-Dyer conjecture over ℚ (§3.4.1), and of their Lean library; Layer 0 is classical ramification theory (Milne, 2020, Theorems 3.35 and 7.58). Rests on the README and on the four texts, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: the three headlines have declarations in the OpenAI collection's library (Rectangle/Eval.lean, Rectangle/Gap.lean, Place/Inertia.lean and Place/API.lean, read at commit 25d68c0). The field test passes on its own: algebraic number theory.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: no statement, route, Check or Lean signature was found false, the companion file elaborates with `sorry` as its only warning, every filed section is carried as filed, and every cited section of the eight suppliers exists where it is cited and states what is used. There are three small corrections (the family suppliers are kept off the `*Needs:*` lines, a closer Mathlib lemma for the sum of local differents, and a pointer to the wrong section of HyperfiniteLengthCategories for the closure of legality) and one format note; none blocks. Four of the five family suppliers are designs whose reviews ask for changes, so their clauses were read at heads that may still move (see Not verifiable).

**Source independence:** 10 passages compared with 4 sources, none shared beyond formulas and standard terms (longest shared run 6 words, "the sum of the fine lengths", OAI26BSD line 2511); largest share OAI26lib, named in 14 of 26 section-level locators; contents compared with the file tree of OAI26lib and with OAI26TSF §16.1 (16.1.1–16.1.8): independent (1.2, 1.3, 1.6 and 2.9 each gather two or three files, Permit.lean and Contract.lean are each split over two sections, Layer 0 has no file, and the order is the one the needs 1.2 → 1.6, 1.3, 1.4 → 1.5, 2.8 → 2.9, 2.7 → 2.10 → 2.11–2.13 force).

**Research link:** Layers 1 and 2 restate steps of the two OpenAI Math Release preprints (OpenAI, 2026) on finiteness of Tate–Shafarevich groups (§16.1) and on the Birch and Swinnerton-Dyer conjecture over ℚ (§3.4.1), and of their Lean library; Layer 0 is classical ramification theory (Milne, 2020, Theorems 3.35 and 7.58). Rests on the README and on the four texts, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: the three headlines have declarations in the OpenAI collection's library (Rectangle/Eval.lean, Rectangle/Gap.lean, Place/Inertia.lean and Place/API.lean, read at commit 25d68c0). The field test passes on its own: algebraic number theory.

## C01 — Thirteen `*Needs:*` lines leave out the sections of the five family suppliers that their statements and routes use

A reader who schedules a section from its `*Needs:*` line does not see that it rests on RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII or HyperfiniteLengthCategories and its Parts II and III: the lines of 1.3 and 2.8 say "only sections of the family's suppliers, listed in the Dependencies of this layer", and those of 1.1, 1.2, 1.4, 1.5, 1.6, 2.7 and 2.9–2.13 name only this roadmap's sections or Mathlib, while for instance the route of 1.3 cites clauses (2) and (4)–(9) of the section page (RestrictionSpacesOfStationsPartII §3.8). The Conventions say so openly (bullet "Needs lines and Dependencies", line 40), and the two Dependencies paragraphs (lines 325 and 545) carry the full lists; I compared those lists with the routes of 1.1, 1.2, 1.3, 1.5, 1.6, 2.8, 2.9 and 2.12 and found every cited section in them.

The supply direction is not lost by this: with the five names appended to a copy of the merge order, the dependency check answers "moved … right after its last supplier RestrictionSpacesOfStationsPartII (HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII, RestrictionSpacesOfStations also came after it)", so the edges are read from the Dependencies paragraphs and the contract headings. What is missing is only the section-level record. The smallest change, to be made when the five roadmaps can be resolved in the tree: copy each section's list from its Dependencies paragraph onto its `*Needs:*` line, in the signed form the paragraphs already use. Nothing needs changing before then.

## C02 — The route of 0.14(b) starts from the product formula for a natural number, where Mathlib already has its logarithm

The route (line 88) takes `Nat.prod_factorization_pow_eq_self` and then passes to logarithms by hand. Mathlib at the pin has the logarithmic form directly: `Real.log_nat_eq_sum_factorization` (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean) says `Real.log n = n.factorization.sum fun p t => t * Real.log p` for every natural n. With it, `log_rootDiscr_eq_sum` is that lemma at n = |disc K|, the definition of `NumberField.rootDiscr`, and the extension of the sum from the support of the factorisation to s. An implementer should start there. Name the lemma in the route of 0.14(b), on its `*Needs:*` line and under "From Mathlib"; the statement stays (it is not one tactic from the library: `simp`, `rfl`, `aesop` and `infer_instance` all fail on it).

## C03 — The closure of legality under legal operations is cited at HyperfiniteLengthCategories §4.9, and that roadmap states it in §4.11

The Conventions (bullet "Index types and legality", line 45) say that "a family built by composing legal operations with legal families is legal (HyperfiniteLengthCategories §4.9)", and the supplier contract (line 612) describes §4.9 as "legal families and the closure of legality under legal operations". In the design of HyperfiniteLengthCategories on the board, §4.9 is "Spaces, laws, plots, legal elements": it defines plots and legal elements and proves stability under internal reindexing. The closure rules (families given by ★ from plots, evaluation of internal maps, logic, data) are §4.11 "Closure rules of legality", and §4.10 is legality on internal types. The Scope paragraph already cites §§4.9–4.11 (line 564). Cite §4.11 beside §4.9 in the Conventions and in the contract, and add it to the Dependencies entries of 1.5 and 2.7, which list §4.9 alone.

## N01 — In the first Check of 1.5 (line 274), "the pair … has the kernel of ev(s, x), whose rank is unit·min(res x, res μ_s)" reads as the rank of a kernel; "has the same kernel, hence the same rank, as ev(s, x), which is …" says what is meant.

## Questions for the author

- RestrictionToSynchronizedIntervalsPartII and LocalDifferentsThroughEmbeddings are named as users of 0.14(a)(iii). Both are targets with no design, so I could not check that they will cite 0.14 and not state the inertia criterion a second time. Is that recorded in their triages?

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `IsInertialAt` (0.14) | σ = 1; ℚ(i), conjugation c at p = 2, 3, 5 | σ = 1: norm of v(x) − v(x) is 0 < 1 (closes by `intro; simp` on a copy); p = 2: integral x = a + bi has a, b ∈ ℤ_(2), cx − x = −2bi of norm ≤ 1/2; p = 3: c(i) − i = −2i of norm 1; p = 5 at (2 + i): −2i of norm 1 | inertial at 2 only; the definition is the inertia group, not the decomposition group (c fixes the prime 3) | none |
| `card_isInertialAt_eq_ramificationIdxIn` (0.14(a)(ii)) | ℚ; ℚ(i) at 2, 3; ℚ(ζ₈) at 2 | ℚ: 1 = e = 1 (the ramification index of pℤ in the integers of ℚ is 1, not a junk 0); ℚ(i): 2 = e₂, 1 = e₃; ℚ(ζ₈): 2 totally ramified, residue field 𝔽₂, all 4 automorphisms inertial, e = 4 | holds | none |
| `not_dvd_discr_iff_forall_isInertialAt_eq_one` (0.14(a)(iii)) | ℚ(i) at 2, 3; ℚ(ζ₈) at 2; the cubic α³ = α + 1 at 23 | 2 divides −4 and c is inertial (both sides false); 3 ∤ −4 and only 1 (both true); 2 divides 256 and 4 inertial; cubic: disc = 4 − 27 = −23, (x − 3)(x − 10)² = x³ − x − 24 ≡ x³ − x − 1 mod 23, automorphism group trivial, so the right side holds and the left fails | holds for Galois K; fails without `IsGalois`, which the Lean carries | none |
| `log_rootDiscr_eq_sum` (0.14(b)) | ℚ, s = ∅; ℚ(√5), s = {5}; ℚ(ζ₈), s = {2} and {2, 3}; ℚ(i), s = {3, 5} and {2, 4} | 0 = 0; (log 5)/2 = 0.804719 both sides; log 256/4 = 1.386294 = 8·log 2/4, the prime 3 adds 0; s = {3, 5}: 0 ≠ 0.693147; s = {2, 4}: 0.693147 + 0.693147 ≠ 0.693147 | holds; both hypotheses on s are needed | none |
| 1.1(a), (b), (b′) | x = 1/2 in ℚ(i); x = 0 | rows of scalar(1/2) have norm 1/2, log⁺ = 0 = home(1/2); clearers are 2ℤ[i] ∖ {0}, house ≥ log 2, price (log 2)/n, b = 2 gives home(b)/n = (log 2)/n ≤ price + 1/n; scalar(0) is not Full | holds; RestrictionSpacesOfStations §1.2(c) has the strict form "commonPrice < r gives one b" that (b′) uses | none |
| 1.2(a)–(d) | A = 1 at the identity and 0 at c, ℚ(i), p = 2 and 5; OkLocal at (w∘σ⁻¹, σ) | p = 2: A(v, c) = 0 ≠ 1 = A(v, 1) with c inertial; p = 5: coherent; v(σ(A_σ)) with v = w∘σ⁻¹ is w(A_σ), the supplier's definition of OkLocal; Σ diff over a menu containing 2 is log 2 = rd | holds | none |
| 1.3(c), (e) | y < x with x ≲_G y; unit = 0; m = 1; clause (9) of the section page at (ℓ, x, ℓ + x) | v(y) ≤ v(x) and unit·res x ≤ unit·res y, so equal dimensions and equal zones (also at unit = 0); logSize(1) = 0 gives (c); the supplier's clause (9) is "x + y ≈ w and logSize(m) ≈ x: copair(vx(x, w, 1), vx(y, w, natMat m)) bijective", read with x := ℓ, y := x | holds | none |
| 1.4(a), (b) | A = 0; b = 0; b = 2 | br(s, 0) = 2·br(s, 0); ver(s, scalar 0) = 0 is not bijective, excluded; price(scalar 2) ≤ (log 2)/n; clauses (3), (4), (5), (6), (9), (13) of the cold page are the ones cited | holds | none |
| 1.5(a)–(g) | x = μ_s; t = s; empty I; res μ_s = res μ_t = 1 with res x = 3, 2; unit = 0 | ev(s, μ_s) = id by clauses (7), (1); pair at t = s has rank unit·1 against the formula's 2·unit; empty I: surjective always, injective exactly when unit·res x = 0; ranks 2·unit against dimensions 3·unit and 2·unit; unit = 0: all dimensions 0 | apartness needed; (e) on one slot is (g) | none |
| 1.6(d) | n = 10, s.t = 1/4, p = 2 in ℚ(i); n·s.t integral | ord = 3, fares 0.207944 + 0.415888 = 0.623832 ≤ 0.35·5·0.693147 = 1.213008; integral case: toll = 3·s.t·log 2 against 2·s.t·log 2 (too small) and 5·s.t·log 2 | bound holds | none |
| 1.6(a), (b), (e), (f) | powMat(p, −1); X ≤ 0; m = m′; the chain of (f) | norm of 1/p is p > 1, so no flight m → m; clause (9) at twist(m, 1) and −1 gives twist(m, 1) → m; step = 0 at X ≤ 0; m = m′: X = toll > 0; clauses (12), (11), (10) give shapes 2 → 1 → 0 with shift ratioBill + sepBill + shift m′ ≤ shift m | holds | none |
| 2.7 | M = 1, M = 0, κ < 0 | the row of 1 has weight max(1, 1) = 1 ≤ e^κ exactly for κ ≥ 0; rows of 0 weigh 0; strut(0) = 2·strut(0) | Checks true | none |
| 2.8 | I empty; I a point | copi over ∅ is 0, the mask of ⊥ is (zero object) × ker ev(s, y); one column gives the relation of MM in RestrictionSpacesOfStationsPartII §3.13 | Checks true | none |
| 2.9 | band (1, 2), t = 1; A = 0; the constants | μ = log 2 = 0.693147, live by the supplier's own Check; htB(0) = 0; Quota = HFin (EjN 14), quoteMesh = Slack 590000000, K0/100, K0/100000000, Ej 0, Ej 12, Slack 580000000 in Rebase/Offer.lean | (e) holds; constants agree | none |
| 2.10 | U = ⊥ on plain plates; x = 1 | restrict(⊥, x) = ⊥, mass 0 = 0·res x, height 0 by RestrictionSpacesOfStations §5.19(a) ("ht(0) = 0") | the zero cut is synchronised | none |
| 2.11 | unit = 0; the four structures against Rebase/Result.lean | height/0 = 0 ≤ limit(c); GoodCut has 8 fields, Total 4, Bounded 6, MeshSale at Slack 600000000 with limit = c.y·ν + K0·self | Checks true; fields agree | none |
| 2.12 | span (U, U); G = EjS_17; the class against Rebase/Contract.lean | amount 0; Ej_14 ≤ Ej_17 moderate at of(Ej_17), so Quota is small; ten fields of Rooted beyond the pages (1000000000 ≤ K0, EjS 17, EjS 54, T⁴); liner (U ⊓ v(min ledge (max 0 x))) ⊔ L, den = L, unit = amount | (f) holds; fields agree | none |
| 2.13 | trivial span; clause (3) of the mesh law; Sound, GainLaw, MeshLaw, Upgrade against Contract.lean | gain 0; cashBound − floor = μν + target/10⁶, so (3) says μν ≤ 99·target/10⁶; "cuts" assumes RadixSync of U′ only; MeshLaw has 6 fields with /10000 and Slack 580000000 | (f) holds; fields agree | none |

Context: the Lean file has no `variable` line; each declaration carries its binders, and the elaborated types (read with `#check`) agree with 0.14: (a) for a Galois number field, every prime and every ring map into `ℂ_[p]`, (b) for every number field. The type `K ≃ₐ[ℚ] K` in `IsInertialAt` needs only the scalar action of ℚ on a field, so the definition needs no number-field hypothesis.

## Duplication audit

Searched by object in the roadmaps on main, at the heads of the open roadmap pull requests and in the pinned libraries: "inertial at" (only SelmerBoundsForAnticyclotomicTwists, elements of an absolute Galois group, another notion); the sum of local differents and the root discriminant (EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII states an upper bound for the logarithm of a root discriminant, not this identity; PressureLawsAndTaggedPacketsPartIII defines Unram and diffLog and states Unram ⟺ e_p = 1 and the lower bound at ramified primes in §3.6, neither nonnegativity nor the sum); gap bills, synchronised cuts, good cuts, rolling families and cart costs (no match anywhere). Mathlib has the inertia group, its order and the discriminant criterion, Tau Ceti the inertia criterion for maximal ideals (TauCeti/NumberTheory/RamificationInertia/Unramified.lean, `Ideal.isUnramifiedAt_iff_inertia_eq_bot_of_isMaximal` and `Ideal.isUnramifiedIn_iff_forall_inertia_eq_bot`, hypotheses read: finite flat extension of domains with a Galois group, the ideal maximal); the README cites all of them and states only the reading at an embedding. Pinned declarations opened: `Ideal.card_inertia_eq_ramificationIdxIn`, `Ideal.mem_inertia`, `NumberField.rootDiscr`, `NumberField.not_dvd_discr_iff_isUnramifiedIn` (Mathlib/NumberTheory/NumberField/Discriminant/Different.lean), `NumberField.discr_ne_zero`, `Nat.prod_factorization_pow_eq_self`, `Matrix.smul_eq_diagonal_mul`, `Matrix.smul_eq_mul_diagonal`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`: all exist with the hypotheses the README gives. No open pull request changes this roadmap, drops an id it cites, or adds the same id.

Overlap check: read SimultaneousArithmeticRealizationPartIII, SimultaneousArithmeticRealizationPartII, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartIII; nothing shared (homonyms only, listed in the README's "Words with other meanings elsewhere"; Unram and diffLog are owned by PressureLawsAndTaggedPacketsPartIII and cited).

## Supplier and dependency audit

Dependency check:

```
depcheck: 138 roadmaps, 679 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (at 2c122f3)
sections: 0 finding(s) against ef641917ab37 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. `additions.json` has one record, 0.14 as a section of this roadmap (it belongs at the end of Layer 3 of PressureLawsAndTaggedPacketsPartIII, which is still a pull request, and 0.14 says so); the plan declares no statement for a supplier. No roadmap of the never-cite list is cited.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.14 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | main, under ShortGRH | yes: (e) the integers x with ‖σ(x)‖ < 1 form a prime above p and the valuation of σ is equivalent to that prime's, for an ultrametric normed ℚ_p-algebra | ℂ_p is such a field |
| 0.14 | PressureLawsAndTaggedPacketsPartIII §3.6 | head of its open pull request | yes: (a) "Unram(K, p) holds if and only if e_p = 1" for K Galois; the Conventions define Unram and diffLog; Layer 3 is "places and Witt prisms" | |
| 0.14 | PressureLawsAndTaggedPackets (Conventions) | head of its open pull request | yes: R_K = log abs(d_K)/n_K | |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | as above | yes, through 0.14 | |
| 1.2 | PressureLawsAndTaggedPackets (Conventions) | as above | yes: rd is the transfer of R_K | |
| Dependencies of Layers 1 and 2 | RestrictionSpacesOfStations §§1.1–1.7, 5.18, 5.19 | design at its head on the board (0f1cd90) | yes: §1.2(c), §1.5(b) (1/2 ≤ log p), §1.6(b) (nt ≤ m(n) < nt + 1), §1.7(c)–(d) (settings, fits: every ramified prime in the menu), §5.18(a), §5.19(a), (c) read | review asks for changes |
| Dependencies of Layers 1 and 2 | RestrictionSpacesOfStationsPartII §§1.1–1.6, 2.7, 3.8–3.10, 3.13, 3.16, 5.19 | design at its head on the board (def1996) | yes: the headings carry these ids; the nine clauses of the section page, thirteen of the cold page and twelve of the flight page have the numbers the routes cite; §1.2(c)–(d), §1.4(a)–(c), §1.5(a), (c), §1.6(b), §3.13(b)–(c), §3.16(a), §5.19(a)–(c) read | review asks for changes |
| Dependencies of Layers 1 and 2 | HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 4.9 | accepted design on the board | yes, except the closure rule (C03) | |
| Dependencies of Layers 1 and 2 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 1.4, 2.6, 2.7, 4.10, 4.12, 5.14 | design at its head on the board (c84f4eb) | yes: §1.2(b)–(d), §1.4(b), §2.6(b), §2.7(b), (d), §4.12(a)–(b) ("for g moderate on s, Σ_s(res ∘ g) = res hsum_s g"), §5.14(d)–(e) read | review asks for changes |
| Dependencies of Layers 1 and 2 | HyperfiniteLengthCategoriesPartIII §§2.4, 2.6, 2.7, 3.9, 3.10, 3.12–3.14, 4.15–4.17 | design at its head on the board (67ae22b) | headings exist with these subjects; clauses not reread | review asks for changes |

## Headline theorems, padding and form

Headlines of the Summary: evaluation below and above the critical width (1.5(e)–(g)); tolls and gap bills (1.6(d)–(f)); inertia at an embedding and the local differents (0.14). The third is stated (`card_isInertialAt_eq_ramificationIdxIn`, `not_dvd_discr_iff_forall_isInertialAt_eq_one`, `log_rootDiscr_eq_sum`, with the one definition `IsInertialAt`); the first two and the contracts of Layer 2 are named in the module docstring as not statable, the carriers (station plates, internal types, scales, length categories) being in no pinned library and in no roadmap on main. That reason holds.

Elaboration: `lake env lean` on the companion file from the content checkout gives exactly three warnings, `declaration uses 'sorry'` at the three theorems, and nothing else. One-tactic probe on a copy, every sorried theorem: `simp` ("made no progress", three times), `rfl`, `infer_instance` and `aesop` all fail on all three. No padding, no `set_option`, no sorry'd data, no `lemma`, imports are three Mathlib modules. The four backticked names the README gives as its own are the four declarations of the file. No pull-request number, date of process, machine path or LaTeX delimiter in the README or the Lean file. `metadata.toml` has `topic = "math.NT"` and `core = true`, which is right for algebraic number theory.

## Verified sound

- Sources, sampled targets 0.14, 1.1–1.6, 2.7–2.13 (all fourteen): Mil20 Theorem 3.35 (printed p. 60), the groups G_i with G_0 defined by |σα − α| < 1 and Theorem 7.58 (pp. 130–131), Proposition 8.10 (p. 139) read at Mil20 lines 2667, 5728–5759 and 6066; OAI26TSF §16.1.3 (p. 438), Definition 16.9 (p. 441), §16.1.8 (p. 442), Definition 16.12 and Theorem 16.13 (p. 443), §16.4 read at lines 21851, 21989, 22055, 22089–22102, 22502; OAI26BSD §3.4.1 (p. 50) and Definition 3.31 (p. 52) at lines 2433 and 2509. Each supports the sentence that cites it, and each is a comparison, not an input of a route.
- OAI26lib: all 21 files of the References are in the cache at commit 25d68c0; 191 declaration names on the locator lines were each found declared in the file named. Statements read and compared with the README: Place/Inertia.lean and Place/API.lean (0.14, 1.2(c)), Rectangle/Eval.lean and Slice.lean (1.3, 1.5), Rectangle/Gap.lean (1.6), Rebase/Offer.lean, Result.lean and Contract.lean (2.9, 2.11–2.13).
- The package differs from the accepted design only in the form of the supplier citations, the sentences on the companion file, and the design review's corrections; no statement, route or constant changed (compared line by line).
- Downstream use: 1.5(e) (the product of evaluations is injective below and surjective above the critical width), 6 clauses: plates with a printing → RestrictionSpacesOfStationsPartII §2.7; both pages → §§3.8, 3.9 there; width, live, apart → §1.1 there and RestrictionSpacesOfStations §1.6; G-small I and legal family → HyperfiniteLengthCategoriesPartII §§2.7, 4.12; the product and its dimension → HyperfiniteLengthCategoriesPartIII §§4.15, 4.17; injective and surjective by rank → §3.13 there.
- Downstream use: 1.6(f) (a mode twisted by its gap bill flies into any other), 5 clauses: Flies and Sub → RestrictionSpacesOfStationsPartII §2.7; the flight page → §3.10 there; twist and shift → §1.6 there; step and fare → §1.2(d) there; toll → 1.6(d) here.
- Downstream use: 2.13(b) (a sound rolling family), 6 clauses: rooted plates → 2.12(b); spans and rebased sheets → 2.12(d)–(e); grid actions → 2.7; RadixSync → 2.10; Bounded, GoodCut, MeshSale → 2.11; watered and minting → 2.12(c)–(d). Not statable in Lean for the reason the docstring gives.
- Downstream use: the inertia criterion 0.14(a)(iii) as 1.2(c′) uses it, 3 clauses: K Galois → Mathlib `IsGalois`; inertial at v → `IsInertialAt`; p ∤ disc K → Mathlib `NumberField.discr`. Written against the file: `example … (v : K →+* ℂ_[p]) : IsInertialAt p v 1 := by intro x hx; simp` elaborates with the binders `[Field K] [NumberField K] [IsGalois ℚ K] [Fact p.Prime]` and no other.
- Filed text: 13 sections compared, with the paragraphs on scope, statuses, ownership and notation (board issue 41562); departures: none. §2(c) is carried with the one field of the class PlaceAPI that the filed route uses written out as its hypothesis ("every instance of that class gives it"), status "T1 given its hypothesis" as filed; 1.1(b′), 1.2(c′), 2.12(f), 2.13(f) and 0.14 are additions beside the filed statements. The end goal of the filed purpose is named in the first sentences of the Summary.

## Not verifiable

- RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are designs whose reviews ask for changes; none is in the merge order. Their clauses were read at the heads named in the table and may change; the citations must be resolved again when they are accepted.
- The downstream consumers named in the README have no design; what each "is to use" was not checked.
- The library of OAI26lib was read as text, not built.
- Ownership against open pull requests was checked by search of their READMEs and companion files, not by reading each of the 140.

## Source issues

- none

## For the human reviewers

- Licence: the three OpenAI texts are read from the repository openai/math, which the manifest records as Apache-2.0; the filed text says the copyright line of its LICENSE is not filled in. I did not open that file.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ef14615d913d5b73965e3bf9e137c1501a2f2087", "job": "REV-PKG-RestrictionSpacesOfStationsPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->

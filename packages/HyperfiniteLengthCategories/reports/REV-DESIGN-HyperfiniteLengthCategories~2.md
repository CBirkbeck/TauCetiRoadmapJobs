<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45021#issuecomment-8074695310 -->
Review (claude) of b8bf133

Verdict: accepted

**Source independence:** 15 passages compared with 3 sources (6 of OAI26TSF, 7 of DGL, 2 of OAI26lib: the structure of a source of fresh coordinates and the statements of the saturation file), none shared beyond formulas and standard terms (longest run 5 words, in the condition of Definition 7.10); largest share OAI26lib, cited in 13 of 15 sections; contents compared with the file list of OAI26lib: sections gather one to seven files each along an order that the *Needs:* chain 2.4 → 2.5 → 3.6 → … → 4.13 forces, and Layer 0, §§1.2(c), 1.3(f), 2.4(e) and 4.15 have no file: independent.

**Research link:** The layers restate the nonstandard universe of the formal development behind OpenAI's 2026 preprint on finiteness of Tate–Shafarevich groups (README and OAI26lib), with classical counterparts (overspill, countable saturation, bounded ultrapowers) in Di Nasso–Goldbring–Lupini 2018, §§2.5–2.8 and Appendix A (read).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: the openai/math Lean library (folder RankCircuits/NSA, read) carries Layers 1–4 in its universe. Field: mathematical logic, passes. No cited author matches the pull request's author. Classical counterparts read in arXiv:1709.04076v2; no venue verified.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted. The one finding of round 1 (the overview claimed for every stage system what holds only for directed ones) is repaired, and so are its seven small corrections and two format notes; I recomputed every passage the repair changed or added, read all fifteen sections in full again, and found no false or unsupported statement. There are no findings and no small corrections; two format notes, neither blocking.

## Repair of the round 1 remarks

| Round 1 remark | Repaired passage (README) | Status |
|---|---|---|
| F01 (P2): overview asserted "directed union, elementary substructure" for every stage system | Summary, second paragraph: "When the stages are directed (any two have a common upper bound), it is a directed union of the ultrapowers … and an elementary substructure of the full ultrapower", and "The internal vocabulary, testable types and legality are built for directed stage systems."; fourth paragraph: "the bounded universe of a directed stage system" | repaired |
| C01: 3.6 used order and successor before 3.7 | head of 3.6: "The order and the successor of ℕˢ and ℤˢ used in (c), (e) and (f) are the quotations ★(x < y), ★(x ≤ y) and ★(x + 1) of the ordinary ones (§2.5(e))" | repaired |
| C02: level of C not fixed | §1.2(a): "a nonempty linearly ordered type C of the level of K"; route of (c): "C = ℕ, lifted to the level of K" | repaired |
| C03: comparison omitted the supplier's general nonstandard extensions | relation paragraphs of 3.6 and 4.13 name NonstandardExtensionsAndTransfer §§1.14(a), 1.14(d), 5.15(b); both lists of comparisons extended | repaired |
| C04: transfer_rep is a tactic | record line of 2.5: "the tactic transfer_rep, which applies these rules" | repaired |
| C05: §2.5 missing from three *Needs:* lines | 3.8: "§§2.5, 3.6 and 3.7"; 4.9: "§§2.5, 3.6 and 3.8"; 4.10: "§§2.5, 3.6, 3.8 and 4.9"; both Dependencies paragraphs agree | repaired |
| C06: two Checks true only with a horizon | second Check of 4.9 and first Check of 4.13 open "Let H be a horizon, as in 𝒞(σ)" and say what happens for a principal ultrafilter | repaired |
| C07: Check of 4.15 argued only the principal case | "If U is countably complete, every map h : W → ℕ is constant on a set of U: the countably many sets {h = n} cover W, …" | repaired |
| N01: Check separating directed from countably directed | fourth Check of 4.13, "Countable directedness cannot be weakened to directedness" | repaired |
| N02: wording in the second Check of 2.5 | "represented at stage 3 and not at stage 1" | repaired |

The repaired patterns elsewhere: "elementary substructure" and "directed union" occur only under a directedness hypothesis (Summary, §2.4(e), the record line of 3.7, which lies in the directed Layer 3); every ordinal pointer to a Check was recounted after the two Checks were added ("second Check of 0.14" twice, "first Check of 3.8", "first Check of §4.13" twice, "second Check of §4.13", "last Check of NonstandardExtensionsAndTransfer §5.15") and each points at the Check meant; every route that says "by transfer" now has §2.5 on its *Needs:* line (3.6, 3.7, 3.8, 4.9–4.13).

## N01 — The Check of 4.11 points to the first Check of §4.13 for a fact now proved directly in the second Check of §4.9

The Check of 4.11 (line 473) says the indicator of standard values over [idx] "is not internal, by the first Check of §4.13". That Check shows that "k is standard" is not a legal predicate on ℕˢ, from which non-internality follows with one more step; the direct argument (a largest element of standard value contradicts its successor) now stands in the second Check of 4.9. Pointing there would be shorter. Nothing is false.

## N02 — The fourth Check of 4.13 names a Check of the supplier by its position

"The last Check of NonstandardExtensionsAndTransfer §5.15" (line 541) is right at that roadmap's present head, but an ordinal into another roadmap's list goes stale when that list grows. Naming it by its title there ("Saturation is a hypothesis, not a consequence of properness") would survive.

## Adversarial table

Values computed in this round. Rows for the passages the repair changed or added come first, then the sampled sections and the headline theorems.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Summary: directed union and elementary substructure, for directed stages | V ⊗ V on ℕ × ℕ with the two projections; one-stage system | class of a + b = g_1(z) needs the singleton {z(a) − a} ∈ V; = g_2(z) needs disjoint sets {b : z(b) − b = a} ∈ V for two a; system is not directed, so the sentence no longer speaks of it; one stage: union of one ultrapower | true as repaired | none |
| 1.2(a), (c): C of the level of K | K = requests; K = ∅; K = {0, 1} | collection's structure has `Coord : Type` for `K : Type`; K = ∅: Fin(∅) = {∅}, one map C → Fin(∅), any point of C bounds the empty map; K = {0, 1}: hypothesis at a = K is the conclusion at the constant map | holds | none |
| 1.2(b) | K = ℕ | ℵ₀ ≤ #K, 1 < 2 give #K < cof((2^#K).ord); {a : s ⊆ a} ∈ atTop, so W-most a; supplier §1.1(e) right to left with p depending on coordinates below i | holds | none |
| 3.6 head: <, ≤, + 1 are quotations | (c) k < n; (e) std 3 < idx; (f) x < y ⇔ x + 1 ≤ y | each transfers at a common stage to the samplewise relation on ℕ or ℤ | holds | none |
| 3.6, 4.13 relation: bounded universe is a nonstandard extension (supplier §1.14(d)), proper with a horizon | directed 𝒮 with horizon H; principal one-stage system | sorts of the full structure are nonempty sets, as §2.4(e) asks; H ∈ sort ℕ and H ≠ std(n), so *ℕ ≠ e(ℕ); principal: G(ℕ) = std(ℕ), not proper, no horizon | holds | none |
| 4.13 relation: supplier §§5.15(b), 3.4(a) give (c) for internal predicates; §1.14(a) gives (d) | internal B ⊇ std(ℕ) | §3.4(a): B ∩ ℕ infinite ⇒ B has an infinite element, which exceeds every std(n) by §1.14(b); §1.14(a): k ≤ e(n) ⇒ k = e(m), m ≤ n | holds | none |
| 4.9 second Check | H a horizon, f = std 1 on standard values of [H]; H = std 5; principal U | f internal ⇒ {f = std 1} internal, nonempty (value std 0), largest value std(m), but std(m + 1) < H is a member; H = std 5: probes have standard cardinality, in internal bijection with a finite [std n], every family internal | holds; horizon needed | none |
| 4.13 first Check | H a horizon; principal U | "k standard" holds at each std(n), fails at every k above all (std(n + 1) > std(n)); principal: constantly true, internal, legal | holds | none |
| 4.13 fourth Check (new) | W = ℕ^ℕ, product of V along ℕ, truncations | c = k, p := a > n: a_k > std(n); c = k + 1, p := x(k) > a: a_k > a_(k+1) since a_k > std(a) for every a; c = k, p := y(x restricted to k) ≤ a: g_k(y) ≤ a_k ⇔ g_k(y) ≤ std(a) for V-most a, false for infinite g_k(y); a_n satisfies P_0, …, P_n (std(m) ≤ a_n ≤ a_m); a common x = g_k(y) is infinite, so x > a_k, against P_k; all stages have no upper bound l (a_l would be g_l(y) > a_l) | (e) fails; directed, not countably directed | N02 |
| 4.15 Check | U countably complete; hyperfilter on ℕ | fibres {h = n} cover W, complements cannot all lie in U; so ℕˢ = std(ℕ), predicates k ≥ std(n) have no common point; hyperfilter: class of id > std(n) | holds | none |
| 2.5 second Check | J = {1, 3}, trims a and 2^a·3^b | 1 ≤ 3 by decoding; e = class of b at stage 3; at stage 1 needs {z(a)} ∈ V; P(x) := x ≠ e true on stage 1, false at e | holds | none |
| 0.14 (a)–(c), Checks | principal U; V ⊗ V | constant r = trim_j(w₀) gives j ≤ k for all j, k; 1 ≤ 2 needs disjoint {b : r(b) = a} ∈ V for two a; 2 ≤ 1 needs a singleton in V | hold | none |
| 1.1(b)–(d) | inputs (2, id, ∅, id), (0, f, ∅, id), (0, id, ∅, f), (0, s + 1, {f}, id) | sample (2, 2, 2, [[], []]); m = n(a) ≥ f(a), b ≥ m; c′ = c(b) ≥ f(b); m ≥ s(a) + 1, row s(a) + 1 of T_m holds f(a, b, c′, T_(s(a))) = f(trim_s i); flattened T_m has m·#l ≤ b scrolls | hold | none |
| 1.3(c)–(e) | n = 0, 1; sequence of stages | d = 2: e^(1.000395) ≈ 2.7194, ceiling 3, rootCount(0) = 3; d = 4: e^(1.00079) ≈ 2.7204, ceiling 3, rootCount(1) = 1 (2² > 3); code < b^(Σ_(k<m) E_m(k)) with b = rootCount(idx), m = outer, both kept by trims; c above every c_(j_m) by the constant request m | hold | none |
| 2.4(a)–(e) | j ≤ k by r; empty α; principal U; non-directed J | r⁻¹(T) ∈ base_k ⇔ trim_j⁻¹(T) ∈ U; G(∅) = ∅; g_j(x) = const x(trim_j w₀); fibre injects into Σ k, ∀ s, Option β_k(s), of level u | hold | none |
| 2.5(c) | I empty; ∀ as ¬∃¬ | both sides of ∃ false; α(s) empty base_j-most | holds with every reindexing | none |
| 3.6(b), (c), (f) | Propˢ; [0]; [std 3]; k ≤ std 0 | Propˢ = {std True, std False}; [0] empty; (Fin 3)ˢ has 3 elements of values std 0, 1, 2; k = std 0 | hold | none |
| 3.7(a), (b) | x/0; CharZero; casts | 0 by transfer of div_zero; cast n = std(cast n) and std injective; cast(x^y) = cast(x)^y by transfer of Nat.cast_pow | hold | none |
| 3.8(b)–(d), Checks, Example | H = 0, std 1, a horizon; empty index; [idx] →ᵢ [idx] | one-point type: 1 ≤ H^0 = 1 also for H = 0; H = std 1: 1^n = 1; H^H ≥ H^(n+1) > H^n; empty Σ has cardinality 0; idx^idx ≤ horizonCount(idx) since 2^(0.00057·2^(n^510000001)) ≥ n·log n for n ≥ 2 | hold | none |
| 4.9(a)–(d) | p everywhere; p mixed; empty probe; relation space; witness space | r = id; ρ = (i if i ∈ p else j), ρ′ = (j′ if i ∈ p else i), x patches x ∘ ρ and x ∘ ρ′; only an empty probe maps internally to an empty one; witness w patched from w₁, w₂ | axioms and locality hold | none |
| 4.10(b), (c) (headline) | A empty; A testable via retract r, s | map out of ∅ internal; f = (f ∘ r) ∘ s with f ∘ r a plot on a probe, hence internal | holds for directed 𝒮 | none |
| 4.11(b) | function on Prop | f(p) = if p then f(True) else f(False) | holds | none |
| 4.12(a), (e) | f internal; I empty | pack(f) acts as f; empty family legal | hold | none |
| 4.13(a), (c)–(e) (headline) | countably directed, horizon; principal U | sequence at one stage j, f represented by s ↦ (n ↦ a_n(s)); P ⊆ [H] has a largest value ≥ every std(n); q(k) = ★(∃x ∀m ≤ k, p_m(x)) holds at std(n) by (d); principal: no horizon and (e) fails | hold with the stated hypotheses | none |
| 4.15(a), (b) | 𝒞(σ); one-stage system of a countably incomplete U | §1.3(e), (f) and §4.13(b) give the hypotheses; class of h > std(n) ⇔ {h > n} ∈ U | hold | none |

## Supplier and order audit

Dependency check:

```
candidate: HyperfiniteLengthCategories is not in the merge order yet; checked as if placed after NonstandardExtensionsAndTransfer (the intake inserts it when its design is accepted)
depcheck: 138 roadmaps, 678 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NonstandardExtensionsAndTransfer (#8484 at 5eb3800)
sections: 0 finding(s) against ef641917ab37 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED or HELD line. The one supplier roadmap, NonstandardExtensionsAndTransfer, is an open pull request that adds a new roadmap folder and stands in the merge order. Read at its head: §1.1(d) states the image ultrafilter, the elementary embedding [y] ↦ [y ∘ p], and the elementary substructure formed by a nonempty family of maps in which any two factor through a third on a set of U (what §2.4(e) uses, with directedness as that hypothesis); §1.1(e) states the product ultrafilter along a well-order with the equivalence for properties depending on earlier coordinates (what §1.2(b) uses, right to left). The comparison sections the repair added exist and say what is attributed to them: §1.14(a) (transfer; an element of *ℕ below e(n) is e(m), m ≤ n), §1.14(d) (an elementary substructure containing e(𝔉) is a nonstandard extension, among them those of §1.1(d)), §5.15(b) (its §3.4(a) in a proper extension), §3.4(a) (an internal B with B ∩ ℕ infinite has an infinite element), and the last Check of 5.15 (the system of truncations on ℕ^ℕ). Its Downstream consumers paragraph names this roadmap's universe as an extension in the sense of §1.14(d). The plan declares no gap, and the README has no "must provide" line. Every *Needs:* citation of the supplier is written with its full name and a sign.

Duplication by object: searches of main and the open roadmaps for stage systems, bounded universes, internal types of every level, the plane ultrafilter, fresh coordinates, testable types and legal families found these objects in no other roadmap; overspill, hyperfinite sets and countable saturation occur in NonstandardExtensionsAndTransfer for the full ultrapower and for general nonstandard extensions, and are cited as comparisons. Library declarations reopened at the pins: `Ultrafilter.map`, `Ultrafilter.bind` (`Mathlib/Order/Filter/Ultrafilter/Defs.lean`), `Cardinal.lt_cof_ord_power` with hypotheses ℵ₀ ≤ a and 1 < b (`Mathlib/SetTheory/Cardinal/Cofinality/Ordinal.lean`), `RingHom.mapGerm` (`TauCeti/Order/Filter/Germ/RingHom.lean`); the others were opened one by one in round 1 and the repair names no new one.

Overlap check: read NonstandardExtensionsAndTransfer, MeasurableCardinalsAndUltrapowers, ValuationsOfOrderedFields; nothing shared (the first owns the full ultrapower and nonstandard extensions in general and names this roadmap as the owner of the bounded universe; the second owns the ultrapower of the universe of sets and iterated ultrapowers; the third owns convex valuation rings of ordered fields).

Source independence: 15 passages compared with 3 sources (6 of OAI26TSF, 7 of DGL, 2 of OAI26lib: the structure of a source of fresh coordinates and the statements of the saturation file), none shared beyond formulas and standard terms (longest run 5 words, in the condition of Definition 7.10); largest share OAI26lib, cited in 13 of 15 sections; contents compared with the file list of OAI26lib: sections gather one to seven files each along an order that the *Needs:* chain 2.4 → 2.5 → 3.6 → … → 4.13 forces, and Layer 0, §§1.2(c), 1.3(f), 2.4(e) and 4.15 have no file: independent.

Research link: The layers restate the nonstandard universe of the formal development behind OpenAI's 2026 preprint on finiteness of Tate–Shafarevich groups (README and OAI26lib), with classical counterparts (overspill, countable saturation, bounded ultrapowers) in Di Nasso–Goldbring–Lupini 2018, §§2.5–2.8 and Appendix A (read).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: the openai/math Lean library (folder RankCircuits/NSA, read) carries Layers 1–4 in its universe. Field: mathematical logic, passes. No cited author matches the pull request's author. Classical counterparts read in arXiv:1709.04076v2; no venue verified.

## Verified sound

- All 15 sections (the whole seeded sample) were read in full in this round, with every Check (32 bullets) and Example; the table gives the values recomputed. The mathematics of the repaired and added passages is correct, including the new Check of 4.13, each step of which I recomputed from the supplier's §1.1(e).
- Source locators re-read: OAI26TSF Definitions 5.21 and 5.24 (p. 80; OAI26TSF lines 3950, 3977), §7.3.1 and Definition 7.4 (p. 130; lines 6414, 6425), Definitions 7.8 and 7.10 (p. 132; lines 6507, 6527); DGL Definition 2.44 (p. 15; DGL line 912), Proposition 2.66 (p. 19; line 1111), Definition 2.71 and Exercise 2.72 (p. 20; lines 1156, 1158), Theorem 2.78 (p. 21; line 1197), Definition A.10 and Theorem A.12 (p. 110; lines 5107, 5133), with printed pages read from the running heads (pp. 15 and 110). Each says what the README attributes to it. In the collection's Lean text: the structure `Source (K : Type)` with `Coord : Type` in `NSA/Fresh.lean`; `transfer_rep` declared as a tactic in `NSA/Sequences.lean`; and in `NSA/Saturation.lean` the statements extend_fixed, extend_seq, overspill (for a legal predicate on ℕˢ), initial_std, saturation_ipred and saturation, which agree with §4.13(a), (c), (d), (e). The author flagged no locator as unverified. All three cited works are in the manifest, which the repair left unchanged and which needed no change.
- Principles: general statements with the collection's universe as an instance (§4.15(a)); nothing re-planned; one direction of supply; no copied passage; no algorithm; no layer named after a source and no sentence that says the roadmap follows one. No machine path, pull-request number or process narrative in the README or the plan.
- Headline theorems (for the package stage): transfer for ∃ and ∀ (§2.5(c)); legal maps on testable types are internal (§4.10(c)); overspill and countable saturation (§4.13(c), (e)); existence of sources and countable directedness of the collection's stages (§§1.2(b), 1.3(e)–(f)). Each is stated in the Summary with the hypotheses the layers give it. A design has no `Suggested.lean`.
- Downstream use: transfer for an internal type (§2.5(c)), 6 clauses: stage system → 0.14; directedness → 0.14; internal type and representation at j → §2.4(c), (d); reindexing → 0.14 and §2.4(a); "transfers at k" → opening of 2.5; base_j → 0.14 with Mathlib `Ultrafilter.map`.
- Downstream use: a legal map on a testable type is internal (§4.10(c)), 5 clauses: bound H and testable → §3.8(b); probe → §3.8(b); law and legal → §4.9(b), with the function law of §4.9(c); internal map → §3.6(a); internal type → §2.4(c).
- Downstream use: countable saturation in the collection's universe (§4.15(a) from §4.13(e)), 6 clauses: 𝒞(σ) → §1.3(f); a source σ exists → §1.2(b); countably directed → §1.3(e); horizonN is a horizon → §§3.8(a), 4.13(b); internal and legal predicates → §§3.6(b), 4.9(b); internal type → §2.4(c).
- Filed text: 13 sections compared (with the opening paragraphs, "Why it matters" and "Known sources"; board issue 41552); departures: none. Round 1 compared every section; in this round I read the whole change of the repair against the filed §§2, 5, 6, 8, 9, 10 and 13. The level of C in §1.2(a) states precisely what the filed §2(a) leaves open and agrees with the Lean structure the filed status names; the filed Checks of §§5, 6, 9 and 13 are carried, the one of §13 with its horizon named, which the filed setting (the collection's universe) has; the forward pointer of §3.6(f) to §4.13(d) is the filed one; the filed *Needs:* of §§8–10 are carried with §2.5 added. The comparison with the supplier's §§1.14 and 5.15 is beyond the filed text and true.

## Not verifiable

- Elaboration: this lane does not elaborate, and a design has no `Suggested.lean`.
- The published version of DGL (Lecture Notes in Mathematics 2239) was not compared with the arXiv version, which is the version the README cites.
- The instances of §3.7 are cited by file only (`NSA/Algebra.lean`, `NSA/Cast.lean`, `NSA/Real.lean`, `NSA/Analytic.lean`, `Grid/Index.lean`, `Grid/Array.lean`); I did not match each class to a declaration.

## Source issues

- none

## For the human reviewers

- Stage systems (0.14), §1.2(c), §2.4(e) and §4.15 are this roadmap's own general forms; the collection's Lean works in one concrete model. Decision 1 was read as covering them as general forms of notions it carries.
- Both collection sources are machine-written and unrefereed (manifest, `version_note`); the manifest records the repository's licence as Apache-2.0, which I did not re-read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b8bf133f197d6825805ca9b7a97d65d8500bd392", "job": "REV-DESIGN-HyperfiniteLengthCategories~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->

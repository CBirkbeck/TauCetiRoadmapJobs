<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47575#issuecomment-8116477370 -->
Red team round 2 pass a (claude) of 3f3eda5

Verdict: needs_changes

**Source independence:** 15 passages compared with 4 sources (the doc comments and statements of eight files of OAI26lib against the titles, statements and routes of 1.6, 1.8, 1.9, 1.11, 2.12, 2.13, 2.15, 2.16 and 2.17; OAI26TSF lines 22096, 22607, 22629, 22726 and 23382–23383; OAI26BSD lines 5046 and 5068; Vas90 lines 74–79), none shared beyond the six words of a section title of OAI26TSF (line 22629) and the library's own names of results; largest share OAI26lib, 17 of 32 locators; contents compared with OAI26lib (a file tree, no table of contents) and with OAI26TSF §§16.4.1–16.4.5: independent in wording; the 17 sections follow the library's 21 files as the filed text of board issue 42332 fixes them, in an order the needs lines force except for the places of 1.2 and 1.10 (reported to the human reviewers).

**Research link:** Layers 1 and 2 are the formal library's form of the proof of Theorem 16.13 "Slicing" of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, §16.4, used through Parts VII and VIII for the collection's statements on elliptic L-functions; 1.4(a′) is the commutative case of a criterion of Vaserstein (1990). Rests on the README's comparison section and both texts as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: openai/math at 25d68c0 carries the five headlines (21 files opened, unrefereed, no `sorry`). Field: mathematics (number theory). 1.4(a′): Compositio Mathematica 74 (1990), read on Numdam.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) Eighteen needs and Dependencies lines cite sections of RestrictionToSynchronizedIntervalsPartV by the roadmap's name and a bare number, although that roadmap now has an open head at which the signed citations resolve

   A citation written `RestrictionToSynchronizedIntervalsPartV 2.9` is read by nobody but a reader: the tools of the roadmap repository take an id for a supplier's section only when it carries a section sign, so the eighteen citations of this supplier (the roadmap's closest one, which builds the bindings this part is about) contribute no section edge, and a later renumbering at that head would break them with no warning. The first round accepted the bare form for five suppliers on the ground that none of them had a text the tools could resolve, and the repair signed the two that had gained one. That ground no longer holds for a third: RestrictionToSynchronizedIntervalsPartV now has an open head (0973ba4) with the sections 1.4 and 2.6–2.10 under the ids cited. I read each of the six sections there against its use here (the rows of this supplier in the table of citations below; all state what is used), and on a copy of the README with the sign added on these lines the check of the sections read the citations against that head and reported nothing.

   The lines are the needs lines of 1.1, 1.3, 1.6, 1.11, 2.13, 2.14, 2.15, 2.16 and 2.17 (lines 105, 156, 240, 377, 453, 483, 516, 544 and 566) and the rows for the same sections in the two Dependencies paragraphs (lines 393, 395, 398, 403 and 582–586). The smallest repair: write these citations with the sign, the name once before the list (`RestrictionToSynchronizedIntervalsPartV §§2.7 and 2.9`; `RestrictionToSynchronizedIntervalsPartV §§1.4 and 2.9`; `RestrictionToSynchronizedIntervalsPartV §§2.6, 2.7, 2.8 and 2.9`; `RestrictionToSynchronizedIntervalsPartV §2.9`), and take this roadmap out of the last sentence of the bullet on citations in the Conventions (line 35), which names it among those written without a sign. HyperfiniteLengthCategories, its Parts II and III and RestrictionToSynchronizedIntervalsPartIV keep the bare form as the first round settled it: they are still accepted designs on the board with no head to resolve against.

**Summary.** One finding, of form with a real consequence: since the first round, RestrictionToSynchronizedIntervalsPartV has gained an open head, and the eighteen lines that cite its sections without a section sign are now citations the tools could read and do not. Everything else holds: every remark of the first round is repaired at this head, no repair introduced an error, every statement, route and Check was recomputed or read against its supplier, and the computed counts of the Checks reproduce. One finding (P2), one small correction, no format note.

Source independence: 15 passages compared with 4 sources (the doc comments and statements of eight files of OAI26lib against the titles, statements and routes of 1.6, 1.8, 1.9, 1.11, 2.12, 2.13, 2.15, 2.16 and 2.17; OAI26TSF lines 22096, 22607, 22629, 22726 and 23382–23383; OAI26BSD lines 5046 and 5068; Vas90 lines 74–79), none shared beyond the six words of a section title of OAI26TSF (line 22629) and the library's own names of results; largest share OAI26lib, 17 of 32 locators; contents compared with OAI26lib (a file tree, no table of contents) and with OAI26TSF §§16.4.1–16.4.5: independent in wording; the 17 sections follow the library's 21 files as the filed text of board issue 42332 fixes them, in an order the needs lines force except for the places of 1.2 and 1.10 (reported to the human reviewers).

Research link: Layers 1 and 2 are the formal library's form of the proof of Theorem 16.13 "Slicing" of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, §16.4, used through Parts VII and VIII for the collection's statements on elliptic L-functions; 1.4(a′) is the commutative case of a criterion of Vaserstein (1990). Rests on the README's comparison section and both texts as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: openai/math at 25d68c0 carries the five headlines (21 files opened, unrefereed, no `sorry`). Field: mathematics (number theory). 1.4(a′): Compositio Mathematica 74 (1990), read on Numdam.

## The first round, remark by remark

Both passes of the first round were acceptances with small corrections and format notes only. Each is checked here against the head.

| First-round remark | State at this head | Witness |
| --- | --- | --- |
| Pass a C01 and pass b C03(ii): the route of 1.11 cited the definition of load for its additivity | repaired | Route of 1.11, Seat step (line 369): "load is additive (RestrictionSpacesOfStationsPartII §1.6(b))"; that clause reads "load(0) = 0 and load is additive" at the open head c369113 |
| Pass a C02 and pass b N03 (first half): the Check of 1.6 presented vector spaces as an instance | repaired | Check of 1.6 (line 245): "with ℕ in place of ℕˢ: that model has no hypernaturals and no legal families, so this tests the algebra of (b) and is not an instance of it" |
| Pass a N01 and pass b C05 (last sentence): two family suppliers with open heads cited without a sign | repaired | Needs of 2.14 (line 483): "RestrictionToSynchronizedIntervals §4.11"; Needs of 1.9 (line 321): "RestrictionToSynchronizedIntervalsPartIII §1.2"; both resolve at the open heads 25ea784 and 538a9fc |
| Pass a N02: two needs lines left the leakage calculus to cited sections | repaired | Needs of 1.9 lists "HyperfiniteLengthCategoriesPartIII 3.9" and its route cites §3.9(c) at F(i₀) = 0; Needs of 2.16 lists "HyperfiniteLengthCategoriesPartIII 3.14" and its route cites §3.14(b) |
| Pass b C01: the finite form in `Suggested.lean` was the special case of the semilocal form | repaired | `Suggested.lean` declares `exists_isUnit_add_eq_of_semilocal` alone; README 1.4(a) keeps the filed statement, "Statement (a) follows" in 1.4(a′) |
| Pass b C02: the module docstring called 1.4(a) and 1.4(a′) headlines | repaired | Module docstring: "none of the five headlines is statable at the pins (below). It also states 1.4(a′), a general ring-theoretic statement of the README that no later section of the roadmap uses" |
| Pass b C03(i): sepBill placed in the wrong supplier section | repaired | Contract for RestrictionSpacesOfStationsPartII (line 651): "§3.10 (sepBill(s, p) = 2·ord(s)·⌈diff(p)/log p⌉)"; contract for Part III (line 655): "the bound on fare(p, sepBill(s, p)) of 1.6(d), the toll and gapBill"; both agree with the open heads |
| Pass b C04: the pairing Check left out the menu | repaired | Check of 2.14 (line 488): "With 2 in the menu, the slots with bands (1, 2) and (2, 4) and thickness 1 satisfy Pairing(s, t, 2, 1)" |
| Pass b C05 (main part): seven suppliers cited without a sign on the needs lines | partly repaired | Two of the seven are signed (above). Of the five left, four still have no text the tools can read; the fifth, RestrictionToSynchronizedIntervalsPartV, now has one: S01 below |
| Pass b N01: three needs lines differed from their routes | repaired | Needs of 1.6 and of 1.7 list "RestrictionSpacesOfStationsPartII §§1.1, …"; the id 2.22 on the needs line of 1.6 stays unmarked, which the repair explains and which is no defect |
| Pass b N02: the needs line of 1.8 omits an id the filed text lists | no change needed | The route of 1.8 does not use HyperfiniteLengthCategoriesPartII 4.13 (it uses §3.8(e) and §4.12); checked again |
| Pass b N03 (second half): the Check of 2.15(c) written outside R_G | repaired | Check of 2.15 (line 521): "f(x) = (γ − C)·res x … when res(a′ − a) > 0" |
| Pass b N04: Part VII's design restates these results | no change asked | The consumer paragraph (line 602) describes it; its §§0.27 and 0.28 exist in that design and say that they belong in this part |

No repair introduced an error: each changed sentence was recomputed (the rows for 1.6, 1.9, 1.11, 2.14, 2.15 and 2.16 in the table of the adversarial pass below).

## C01 — The Summary's sentence on suffix saturation leaves out that the two sub-bars have the length of the ambient bars

In the Summary (line 12) the statement reads: f maps a free bar X of length β to a free bar Y of the same length and mass, and "carries every free sub-bar U of X into a free sub-bar V of Y of the same mass exactly onto V ⊓ range f". Statement 2.12(b) asks that U and V be free of length β, the length of X and Y, and the formal declaration it cites (`saturation` in RC/HX/BarSaturation.lean) has `U.Free B m` and `V.Free B m` with the same B. Free bars of other lengths inside a bar are part of this family's vocabulary (K_m(U) of length B beside K₂(U) of length 2B; Free(ρ_t U, (B − t⁺)⁺, m) in RestrictionSpacesOfStations §2.9(a)), so a reader may take "free sub-bar" at any length, and then the sentence fails: in the integer-time model of the Checks of 2.12, with X = Y = ℤ/4 (β = 2), f multiplication by 2 (so c = 1 < β) and U = V = 2ℤ/4, a bar of length 1 and mass 1, f(U) = 0 while V ⊓ range f = 2ℤ/4. Adding "of length β" after "every free sub-bar U of X" and after "a free sub-bar V of Y" makes the sentence the statement of 2.12(b).

## Questions for the author

- none

## Verified sound

**Counts.** Declarations read: 1 (the whole of `Suggested.lean`, 60 lines). Targets read: 17 sections with 56 lettered clauses, the Conventions with their 5 witnesses, 33 Checks, the comparison, consumer, scope and contract sections (the whole README, 682 lines). Locators verified: 4 sources; OAI26TSF at 9 places (Theorem 16.13 on p. 443, §16.4 from p. 451, §16.4.3 and the unramified primes on p. 453, §16.4.4 on p. 453, §16.4.5 on p. 455, §17.3.2 and Theorem 17.15 on p. 467, the factor (q + 1)/q on pp. 468–469, §18 from p. 476; printed page numbers read from the running heads), OAI26BSD at 3 (§3.7, Theorem 3.80 on p. 102, §3.7.5 from p. 103), Vas90 at 1 (Introduction, p. 158, lines 74–79, journal and volume read from the Numdam cover page), OAI26lib at 21 files (all exist at commit 25d68c0; none contains `sorry` or an `axiom`; the declarations named in the Locator lines of 1.4, 1.6, 1.8, 1.9, 1.11, 2.12, 2.13, 2.15, 2.16 and 2.17 were opened and their statements compared). Checks tested: 33, each against the statement it tests; the computed counts of the Checks of 1.4 (the rings ℤ/N), 2.12 (five counts on (ℤ/4)²) and 2.13 (the lattice of 𝔽₂³) were recomputed and agree (below). Sibling citations checked: 184 on the needs lines (table below), and the citations of the Conventions, the routes and the contracts against the same texts. Mathlib declarations opened at the pin: 10 (the nine of the needs lines of 1.4 and 1.8 with the instance for Artinian rings, and `NumberField.house`), each in the file the contract names, with the hypotheses the README states (`Ideal.finiteQuotientOfFreeOfNeBot` in a section with `[IsDomain S]`).

**Suggested.lean.**

| Declaration | Section, variables, instances | Elaborated type as recorded for this head | README | Values |
| --- | --- | --- | --- | --- |
| `exists_isUnit_add_eq_of_semilocal` | namespace `TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartVI`; no `variable`, no `include`; binders `(R : Type*) [CommRing R] [Finite (MaximalSpectrum R)] (hres : ∀ m, Nat.card (R ⧸ m.asIdeal) ≠ 2) (a : R)` | `∀ (R : Type u_1) [inst : CommRing R] [Finite (MaximalSpectrum R)], (∀ (m : MaximalSpectrum R), Nat.card (R ⧸ m.asIdeal) ≠ 2) → ∀ (a : R), ∃ u v, IsUnit u ∧ IsUnit v ∧ u + v = a` | 1.4(a′), binder for binder | zero ring: no maximal ideal, 0 = 0 + 0 with 0 a unit; an infinite residue field has `Nat.card` 0 ≠ 2 and is admitted, rightly (ℚ: a = (a − 1) + 1, and 1 = 2 + (−1)); 𝔽₂ and ℤ/4 excluded (cardinal 2); 𝔽₃[X] excluded (infinitely many maximal ideals); not in the pinned Mathlib or Tau Ceti (searched for sums of two units, by statement) |

No `set_option`, no `def`, no sorry'd data, no `lemma`; the imports are three Mathlib modules that exist at the pin. Headlines: 1.9(d), 1.11(d), 2.15(e), 2.16(d) and 2.12(b); none is statable (plates, airs, internal types and length categories with a rolling action are in neither library), and the module docstring names each with what it lacks. The one declaration is not padding: it needs the Chinese remainder theorem over the finitely many maximal ideals and is not one library lemma.

**The adversarial pass.**

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) and the sign witness | X = Y = Z = ℤ/3, f, x, y identities; x = 0; x injective | defect(1, 1) = 1 − 1 = 0; with the other sign 1 + 1 = 2 ≠ 0; both sides of the codimension formula 0 at x = 0, dim U at injective x | holds | none |
| 1.1(c), (d) | A = 0; x = y = 0 | at A = 0 the image under rel is ev(s, y)(restrict(U, y)) = restrict(U, μ_s) and fly₂ of the zero family is 0, image ⊥; at x = y = 0 the image is ⊥ of dimension 0 against mass(U)·res μ_s; in (d) both dimension counts are 2B·mass(U)·res μ_s | holds; the wide y is needed | none |
| 1.2 | P = 1, x = x′, y = y′ | both claims reduce to identities, ver(s, 1) = id and ver₂(s, p, 1) = id | holds | none |
| 1.3 | e = 0; the inequality of (c); k of (d) | fare(p, 0) = 0 < bar², wind₂(0) = id; bar² − slotCap·(log p + bar) ≥ bar²/2 given slotCap·(bar + log p) ≤ bar²/2; k·log p ≥ bar³/2 ≥ bar² for bar ≥ 2, and the conclusion is at 2k, moderate | holds | none |
| 1.4(a) | ℤ/45 at a = 1; ℤ/4; the zero ring; ℤ/N for N < 80 | u = −1, a − u = 2, both units; in ℤ/4 sums of units are {0, 2}; 0 = 0 + 0; every element a sum of two units exactly for N odd (recomputed, 79 rings) | holds | none |
| 1.4(a′) | 𝔽₄; ℤ/3 × ℤ/5 × ℤ/9; 𝔽₃[X]; 𝔽₂ | 1 = ω + ω² (= 2ω + 1), ω = 1 + ω²; residue cardinals 3, 5, 3 and u = (2, 2, 2) for a = (1, 1, 1) gives a − u = (2, 4, 8), units; X is not a sum of two constants; 1 + 1 = 0 in 𝔽₂ | holds | none |
| 1.4(b), (c) | K = ℚ, N = 10, class of 37; N = 1 | b = 7, log 7 ≤ log 10; at N = 1, b = 0 and 0 ≤ log n_K + C₀ since the cost of a kit is ≥ 0 (RestrictionSpacesOfStations §1.4); the bound uses |σ(b)| ≤ n_K·e^cost·N from coordinates < N | holds | none |
| 1.5 | the zero family; the expansion of peelCost | Peels(p, e, 0, 0) with C = F = 0; (n + e)·log p/n = log p + load(e)·log p, four terms ≥ 0 | holds | none |
| 1.6(a), (b) | U = V; the K² example; k = 0 | D(V, U) = dim(V ⊔ U) − dim U ≤ dim(W ⊔ U) − dim U; f(0)(U) = K·e₂ ⊄ K·e₁ with g(V) = K·e₂; at k = 0, φ(0) = id = 0 forces Y = 0 | holds; g(V) ≤ V needed | none |
| 1.6(c) | the digit identity; the load of sepBill | atPrime(p, C + vert(powMat(p, n))·A′) = atPrime(p, C) + vertical(p, powMat(p, n))·atPrime(p, A′), so branch₂(A_i) = t + wind₂(n)∘branch₂(A_(i+1)); load(sepBill) ≤ 2(s.t + 1/n)(diff(p)/log p + 1) from ord(s) ≤ n·s.t + 1; agrees with `Sync.branch₂` of the library, read | holds | none |
| 1.7 | i = 0, 1; i = p^(k·n) | count₂(0) = 0, count₂(1) = id, count₂(i) − count₂(j) = ±count₂(|i − j|); count₂(p^(k·n)) = wind₂(k·n) = 0 is compatible with (b) only because p^(k·n) is not G-moderate | holds | none |
| 1.8(a) | λ = 0; κ = 0; κ = 1; the two-point tree; the index of a child | λ = 0: |W| = 1, g constant; κ = 0: one node, b = g, m = 0, no child asked; κ = 1: one child f = b; root b = (x₁, x₁), m = x₂ − x₁, children x₁ and x₂; t + κc ≤ κ(κ^d − 1) + κ − 1 < κ^(d+1); Card(2, 3) has 13 ≤ 27 nodes | holds | none |
| 1.8(c), (d) | the two-node example with |J| = 1; the algebra of the route | (ω + 1)(N − 1)f(i) ≤ N·ω·f(i) gives N ≤ ω + 1; at N = 1 the step reads 0 ≤ 0 with f(i₀) = 1; ω + 1 = res(level + 2) ≤ res(Slack_4 + 2) < res(Slack_3) | holds; the bound on |J| needed | none |
| 1.9 | (a) expanded; (c) at K = ℚ, p = 3, x = 1/2, e = 1; (d) | cleared(a + c·a′) = fly₂(V·a) + fly₂(c)∘fly₂(V·a′), V central; 1/2 = 2 + 3·(−1/2) with |−1/2|₃ = 1, and 1/2 = 1 + 3·(−1/6) with |−1/6|₃ = 3; cleared(g) = cleared(a₀) + wind₂(k·n)∘cleared(a₁) = cleared(a₀); the pencil step matches RestrictionToSynchronizedIntervalsPartIII §1.2(d) with A = Φ₀, B = Φ₁, t_i = count₂(i), n = 0 | holds | none |
| 1.10(d) | e = 0; the sign | unit·B·res μ_s = dim Y(s, p, m); HotPage (23) with (22) gives B·unit·res μ_s − unit·res(fare(p, e)·ν_s) | holds | none |
| 1.11 | m′ = m; e = 0 in (c); the order of the arguments of gapBill | liftBill(s, p, m, m′) = sepBill + gapBill(s, p, m′, m), and RestrictionSpacesOfStationsPartIII §1.6(f) gives Sub(twist(m′, g), m) for g = gapBill(s, p, m′, m), the direction the lift needs; gapBill(s, p, m, m) = step(p, toll(s, p)) ≥ 0; (c) at e = 0 is id | holds | none |
| 2.12 | f = 2 on ℤ/4 at t = 1; all endomorphisms of (ℤ/4)² | both sides of (a) are 0; 526 pairs (f, c) for the kernel claim, 5156 cases of the preimage claim, 22196 of tiling, 2340 of saturation at c < 2, all holding; at c = 2, 252 of 2816 cases fail (all recomputed) | holds; c < β needed | none |
| 2.13 | the line example; 𝔽₂³; ℤ/4 at δ = 2; the two spans of (d) | 1 against 0; 8641 quadruples with the hypothesis, all holding, and 3214 failures among the other 8255 (recomputed; 66 chains × 256 = 16896); 2·1 ≤ D(ℤ/4, 0) = 2; mass(U)·k ≤ D(K_m(U), E) ≤ unit·k − (unit − mass(U))·k | holds | none |
| 2.14 | (1, 2) in (ℤ/4)²; the shares; the pairing at 2 | P(U) generated by (0, 2), of length 1, with 2·P(U) = 0; x·share(p, s.a, s.b) = μ_s + μ_t for x = (s.t + t.t)·log p, the ratios of the bands agreeing; t.a = 2·1, t.b = 2·2, ℓ = log 2 | holds | none |
| 2.15 | the algebra from (b) to (d); the linear-slack example; the largest cut | (t.t − δ)(log p/t.b)·δ·ℓ_t = δ·log p·μ_t/t.b − δ²·ℓ_t·log p/t.b with μ_t = t.t·ℓ_t; tightening turns res(μ_m/m.b) into res ν_t, ν = t(1/a − 1/b); f = (γ − C)·res x gives f(a′) − f(a) − γ·res(a′ − a) = −C·res(a′ − a); glaze of the largest cut has dimension unit·res(s.t·ν_t·log p), LensPage (3) | holds | none |
| 2.16 | the chain of (a); h = 0; e = 0; the largest cut | D(V, g(range h)) = D(V, range g) + D(V, range h) and D(V, h(range f)) = D(V, range h) + D(U, range f) with g(range h) = h(range f); at h = 0, 1 ≠ 0; at e = 0 both sides 0; at the largest cut (d) is 1.10(d) | holds | none |
| 2.17 | e = 0; the left side of (b) | both sides 0; by 2.16(d) the left side is (mass(U₁) − mass(U₀))·res(fare(p, e)·ν_s) | holds | none |
| The Summary's sentence on suffix saturation | X = Y = ℤ/4, f = 2, U = V = 2ℤ/4 | f(U) = 0, V ⊓ range f = 2ℤ/4 | fails for sub-bars of another length | C01 |

**Sources of the general statements.** Vas90, Introduction, p. 158 lists, for a semilocal ring, the absence of a factor ring of two elements and "every element is the sum of two units" among conditions equivalent to its condition (1), as 1.4(a′) says; the README gives its own proof for the commutative case and uses the source for the classification only.

**Checks of the direction and of the sections.**

```text
depcheck: 170 roadmaps, 999 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionToSynchronizedIntervalsPartIII (#9483 at 538a9fc); RestrictionToSynchronizedIntervals (#9486 at 25ea784)
sections: 0 finding(s) against d7fc9bad331a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or `moved:` line. The second output does not list RestrictionToSynchronizedIntervalsPartV among the roadmaps read, which is S01; on the copy with the signs it is listed, at 0973ba4, with 0 findings.

**Ownership.** Every supplier is earlier in the merge order; none is on the list of roadmaps not to be cited. The objects this part introduces (graph defects and relation maps, wind₂, count₂, cleared, the sky, spreads, glaze, the tilt, the crop gap) occur in no roadmap on main and in no open roadmap; the open head of RestrictionToSynchronizedIntervalsPartV names this part as their owner in its consumer and scope paragraphs. No roadmap on main or open states the two-units statement. The accepted design of RestrictionToSynchronizedIntervalsPartVII restates Layers 1 and 2 in its §§0.27 and 0.28 and says there that they belong here, as the consumer paragraph reports. `additions.json` is empty and the pull request changes this folder only.

**Policy.** No machine path, pull-request number, process narrative, extraction line number or gap in the README, the Lean file or the manifest; every section has a Locator and a needs line; no computational algorithm.

**Supplier citations.** One row for each citation on a needs line; the Dependencies paragraphs repeat them. Sections of roadmaps with an open head were read at that head, the four designs in their accepted designs on the board.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §5.17 | yes, open head cbeab32 | yes | (a) red_p(U) a free bar of length D and mass dim U, carried by arrows |
| 1.1 | RestrictionSpacesOfStations §5.18 | yes, open head cbeab32 | yes | (c) red_p(U × V) = red_p U × red_p V |
| 1.1 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head c369113 | yes | widths, wide, live; (b) 1 ≺_v(basic) bar, u < d, 1 ≺_v(d) bar, ledge; (c) live s: s.t moderate at d, μ_s < floorWide |
| 1.1 | RestrictionSpacesOfStationsPartII §3.13 | yes, open head c369113 | yes | MM(s, x, y, A) as the zone of (ev × ev)⁻¹(graph br(s, A)) |
| 1.1 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head c369113 | yes | (c) air of plain plates; AirPage (2)–(9) |
| 1.1 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head cd41dea | yes | (a) br(s, 0) = 0, ver(s, 1) = id |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head cd41dea | yes | restrict, mass, Sync (1)–(6) |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10) Rooted; (d) spans and amount |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.6 | yes, accepted design on the board | yes | zones and their lattice |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.7 | yes, accepted design on the board | yes | (b) equality from dimension; (c) rank–nullity; (d) D(U, V) = dim(U ⊔ V) − dim V |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | (a)–(c) monotonicity, D(U, V ⊓ W) = D(U, V) + D(U ⊓ V, W), D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W), products |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (c) D = 0 iff ≤, equality from dimension; (d) hulls |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (b) images, preimages, f⁻¹(f(U)) = ker f ⊔ U; (c) rank–nullity on every subobject; (d) D(f(U), V) = D(U, f⁻¹V) |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | (a) injective with dim Y ≤ dim X is bijective; (c) isomorphisms preserve the order |
| 1.1 | RestrictionToSynchronizedIntervalsPartIV 3.7 | yes, accepted design on the board | yes | (a) membership of pins in MM; (b) MM at the zero family |
| 1.1 | RestrictionToSynchronizedIntervalsPartV 2.7 | yes, open head 0973ba4 | yes | zone of restrict and of onDouble, mass monotone; (a) freeness of bind₂ and bind, ev(s, x)(restrict(U, x)) = restrict(U, μ_s) for μ_s ≲ x |
| 1.1 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, open head 0973ba4 | yes | ver₂(s, p, 1) = id, Seat 0, knot₂, knot; (c) freeness and images of bindings; (d) res₂, ver₂ at heights moderate at d |
| 1.2 | RestrictionSpacesOfStations §5.17 | yes, open head cbeab32 | yes | (a) red_p(U) a free bar of length D and mass dim U, carried by arrows |
| 1.2 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head c369113 | yes | families, OkLocal, htB, priceB, CheapB, Pass, fare, load; (c) closure rules, powMat(p, e) = natMat(p^e), ht ≤ logSize |
| 1.2 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head c369113 | yes | SectionPage (2): dim V(x) = unit·res x |
| 1.2 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head c369113 | yes | ColdPage (5) and (7) |
| 1.2 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head c369113 | yes | Seat, Mounts; TrayPage (1), (2), (4), (6), (9), (12) |
| 1.2 | RestrictionSpacesOfStationsPartII §3.13 | yes, open head c369113 | yes | MM(s, x, y, A) as the zone of (ev × ev)⁻¹(graph br(s, A)) |
| 1.2 | RestrictionSpacesOfStationsPartIII §1.3 | yes, open head cd41dea | yes | (a) vx and vy₂ are the maps of the track; (e) injectivity at natMat(m) |
| 1.2 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head cd41dea | yes | (a) br(s, 0) = 0, ver(s, 1) = id |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (c) D = 0 iff ≤, equality from dimension; (d) hulls |
| 1.2 | RestrictionToSynchronizedIntervalsPartIV 3.7 | yes, accepted design on the board | yes | (a) membership of pins in MM; (b) MM at the zero family |
| 1.3 | RestrictionSpacesOfStations §1.5 | yes, open head cbeab32 | yes | (a) dg ≥ 1, kitCost ≥ 0, home, rd; (b) log p ≥ 1/2 |
| 1.3 | RestrictionSpacesOfStations §1.7 | yes, open head cbeab32 | yes | (c) 1 ≺_v(u) bar, log p moderate at u, n > 0, |L|ₕ ≥ 1; (d) the fits |
| 1.3 | RestrictionSpacesOfStations §2.8 | yes, open head cbeab32 | yes | (c) leak under rolls; (d) Im_t, Ker_t; (e) f(Im_t X) = ρ_t(range f) |
| 1.3 | RestrictionSpacesOfStations §2.9 | yes, open head cbeab32 | yes | Free(U, B, m); (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t(U), leak(U, Im_t) = min(t⁺, B)·m; (c) Nakayama |
| 1.3 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head c369113 | yes | widths, wide, live; (b) 1 ≺_v(basic) bar, u < d, 1 ≺_v(d) bar, ledge; (c) live s: s.t moderate at d, μ_s < floorWide |
| 1.3 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head c369113 | yes | families, OkLocal, htB, priceB, CheapB, Pass, fare, load; (c) closure rules, powMat(p, e) = natMat(p^e), ht ≤ logSize |
| 1.3 | RestrictionSpacesOfStationsPartII §1.4 | yes, open head c369113 | yes | motors, B = res(bar) > 0, red₂ free of length 2B; the route of (c) derives that bar is moderate at G |
| 1.3 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head c369113 | yes | sepBill(s, p) = 2·ord(s)·⌈diff(p)/log p⌉; FlightPage (1)–(11) as used |
| 1.3 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head c369113 | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) as used |
| 1.3 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head c369113 | yes | Seat, Mounts; TrayPage (1), (2), (4), (6), (9), (12) |
| 1.3 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head c369113 | yes | (c) air of plain plates; AirPage (2)–(9) |
| 1.3 | RestrictionSpacesOfStationsPartIII §1.2 | yes, open head cd41dea | yes | (a) OkB gives OkLocal(atPrime), atPrime and vertical multiplicative, vertical powers central; (d) diff(p) ≤ rd, moderate at u |
| 1.3 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head cd41dea | yes | (a)–(c) FliesV for OK matrices and powers, closure; (d) fare(p, sepBill) ≤ 2(s.t + 1/n)(diff(p) + log p), toll; (e) gapBill, its Seat; (f) Sub(twist(m, gapBill(s, p, m, m′)), m′) |
| 1.3 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10) Rooted; (d) spans and amount |
| 1.3 | RestrictionToSynchronizedIntervalsPartV 1.4 | yes, open head 0973ba4 | yes | (c) crop form: dim g(drip(π, U)) = dim ρ_B(f(U)) for S = Im_A(X), 0 ≤ A ≤ B |
| 1.3 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, open head 0973ba4 | yes | ver₂(s, p, 1) = id, Seat 0, knot₂, knot; (c) freeness and images of bindings; (d) res₂, ver₂ at heights moderate at d |
| 1.4 | RestrictionSpacesOfStations §1.1 | yes, open head cbeab32 | yes | logHouse = log⁺ of the house, ≥ 0; logHouse(x) ≤ r iff r ≥ 0 and every |σ(x)| ≤ e^r; rowHt |
| 1.4 | RestrictionSpacesOfStations §1.4 | yes, open head cbeab32 | yes | kits with cost ≥ 0; (a): coordinates ≤ B give |σ(x)| ≤ n_K·e^cost·B |
| 1.5 | RestrictionSpacesOfStations §1.1 | yes, open head cbeab32 | yes | logHouse = log⁺ of the house, ≥ 0; logHouse(x) ≤ r iff r ≥ 0 and every |σ(x)| ≤ e^r; rowHt |
| 1.5 | RestrictionSpacesOfStations §1.5 | yes, open head cbeab32 | yes | (a) dg ≥ 1, kitCost ≥ 0, home, rd; (b) log p ≥ 1/2 |
| 1.5 | RestrictionSpacesOfStations §1.7 | yes, open head cbeab32 | yes | (c) 1 ≺_v(u) bar, log p moderate at u, n > 0, |L|ₕ ≥ 1; (d) the fits |
| 1.5 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head c369113 | yes | widths, wide, live; (b) 1 ≺_v(basic) bar, u < d, 1 ≺_v(d) bar, ledge; (c) live s: s.t moderate at d, μ_s < floorWide |
| 1.5 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head c369113 | yes | families, OkLocal, htB, priceB, CheapB, Pass, fare, load; (c) closure rules, powMat(p, e) = natMat(p^e), ht ≤ logSize |
| 1.5 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10) Rooted; (d) spans and amount |
| 1.5 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer of propositions and quantifiers |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | (a)–(b) the relations ≼, ≺, ≤ₐ, =ₐ and their laws |
| 1.6 | RestrictionSpacesOfStations §1.5 | yes, open head cbeab32 | yes | (a) dg ≥ 1, kitCost ≥ 0, home, rd; (b) log p ≥ 1/2 |
| 1.6 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head c369113 | yes | widths, wide, live; (b) 1 ≺_v(basic) bar, u < d, 1 ≺_v(d) bar, ledge; (c) live s: s.t moderate at d, μ_s < floorWide |
| 1.6 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head c369113 | yes | families, OkLocal, htB, priceB, CheapB, Pass, fare, load; (c) closure rules, powMat(p, e) = natMat(p^e), ht ≤ logSize |
| 1.6 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head c369113 | yes | sepBill(s, p) = 2·ord(s)·⌈diff(p)/log p⌉; FlightPage (1)–(11) as used |
| 1.6 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head c369113 | yes | (c) air of plain plates; AirPage (2)–(9) |
| 1.6 | RestrictionSpacesOfStationsPartIII §1.2 | yes, open head cd41dea | yes | (a) OkB gives OkLocal(atPrime), atPrime and vertical multiplicative, vertical powers central; (d) diff(p) ≤ rd, moderate at u |
| 1.6 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head cd41dea | yes | (a)–(c) FliesV for OK matrices and powers, closure; (d) fare(p, sepBill) ≤ 2(s.t + 1/n)(diff(p) + log p), toll; (e) gapBill, its Seat; (f) Sub(twist(m, gapBill(s, p, m, m′)), m′) |
| 1.6 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head cd41dea | yes | restrict, mass, Sync (1)–(6) |
| 1.6 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10) Rooted; (d) spans and amount |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes | (e) monotone legal families on [0, n], n moderate |
| 1.6 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | (a)–(c) monotonicity, D(U, V ⊓ W) = D(U, V) + D(U ⊓ V, W), D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W), products |
| 1.6 | HyperfiniteLengthCategoriesPartIII 2.22 | yes, accepted design on the board | yes | (c) finite-dimensional vector spaces as an algebraic length category (used by the Check) |
| 1.6 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | (a) subobjects as objects, quotients; (b) D(⊤, U) = dim X − dim U and the comparison of leakages |
| 1.6 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, open head 0973ba4 | yes | ver₂(s, p, 1) = id, Seat 0, knot₂, knot; (c) freeness and images of bindings; (d) res₂, ver₂ at heights moderate at d |
| 1.7 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head c369113 | yes | widths, wide, live; (b) 1 ≺_v(basic) bar, u < d, 1 ≺_v(d) bar, ledge; (c) live s: s.t moderate at d, μ_s < floorWide |
| 1.7 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head c369113 | yes | families, OkLocal, htB, priceB, CheapB, Pass, fare, load; (c) closure rules, powMat(p, e) = natMat(p^e), ht ≤ logSize |
| 1.7 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head c369113 | yes | sepBill(s, p) = 2·ord(s)·⌈diff(p)/log p⌉; FlightPage (1)–(11) as used |
| 1.7 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head c369113 | yes | Seat, Mounts; TrayPage (1), (2), (4), (6), (9), (12) |
| 1.7 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head c369113 | yes | (c) air of plain plates; AirPage (2)–(9) |
| 1.7 | RestrictionSpacesOfStationsPartIII §1.3 | yes, open head cd41dea | yes | (a) vx and vy₂ are the maps of the track; (e) injectivity at natMat(m) |
| 1.7 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head cd41dea | yes | (a)–(c) FliesV for OK matrices and powers, closure; (d) fare(p, sepBill) ≤ 2(s.t + 1/n)(diff(p) + log p), toll; (e) gapBill, its Seat; (f) Sub(twist(m, gapBill(s, p, m, m′)), m′) |
| 1.7 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10) Rooted; (d) spans and amount |
| 1.7 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes | (e) monotone legal families on [0, n], n moderate |
| 1.7 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | (a) injective with dim Y ≤ dim X is bijective; (c) isomorphisms preserve the order |
| 1.8 | RestrictionSpacesOfStations §1.5 | yes, open head cbeab32 | yes | (a) dg ≥ 1, kitCost ≥ 0, home, rd; (b) log p ≥ 1/2 |
| 1.8 | RestrictionSpacesOfStations §1.7 | yes, open head cbeab32 | yes | (c) 1 ≺_v(u) bar, log p moderate at u, n > 0, |L|ₕ ≥ 1; (d) the fits |
| 1.8 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head c369113 | yes | families, OkLocal, htB, priceB, CheapB, Pass, fare, load; (c) closure rules, powMat(p, e) = natMat(p^e), ht ≤ logSize |
| 1.8 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10) Rooted; (d) spans and amount |
| 1.8 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer of propositions and quantifiers |
| 1.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | (a)–(b) the relations ≼, ≺, ≤ₐ, =ₐ and their laws |
| 1.8 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | (a)–(b) horizon and scales, of(·); (e) testable |
| 1.8 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | (a) R_G; (b) res, additive on moderate elements |
| 1.8 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted design on the board | yes | (d) small types |
| 1.8 | HyperfiniteLengthCategoriesPartII 3.8 | yes, accepted design on the board | yes | (e) a legal family on a nonempty testable type attains its maximum |
| 1.8 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small and light; (b) residue sums |
| 1.8 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes | (a) exponential gaps, log 2 ≥ 1/2; (d) Slack_i, Cloud_i; (e) Ej_j, Ej_0 = Q_K |
| 1.9 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head c369113 | yes | sepBill(s, p) = 2·ord(s)·⌈diff(p)/log p⌉; FlightPage (1)–(11) as used |
| 1.9 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head c369113 | yes | (c) air of plain plates; AirPage (2)–(9) |
| 1.9 | RestrictionSpacesOfStationsPartIII §1.2 | yes, open head cd41dea | yes | (a) OkB gives OkLocal(atPrime), atPrime and vertical multiplicative, vertical powers central; (d) diff(p) ≤ rd, moderate at u |
| 1.9 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head cd41dea | yes | (a)–(c) FliesV for OK matrices and powers, closure; (d) fare(p, sepBill) ≤ 2(s.t + 1/n)(diff(p) + log p), toll; (e) gapBill, its Seat; (f) Sub(twist(m, gapBill(s, p, m, m′)), m′) |
| 1.9 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head cd41dea | yes | restrict, mass, Sync (1)–(6) |
| 1.9 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10) Rooted; (d) spans and amount |
| 1.9 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open head 2c122f3 | yes | (c), second sentence: y ∈ O_K within r_w of x at the embeddings inducing |v(·)| |
| 1.9 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer of propositions and quantifiers |
| 1.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (c) D = 0 iff ≤, equality from dimension; (d) hulls |
| 1.9 | RestrictionToSynchronizedIntervalsPartIII §1.2 | yes, open head 538a9fc | yes | (c) hypotheses on the pencil; (d) inner points: (#I − 1)(D((A + z∘B)(S), X) − n) ≤ Σ D(P_i(S), X) |
| 1.10 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head c369113 | yes | families, OkLocal, htB, priceB, CheapB, Pass, fare, load; (c) closure rules, powMat(p, e) = natMat(p^e), ht ≤ logSize |
| 1.10 | RestrictionSpacesOfStationsPartII §1.6 | yes, open head c369113 | yes | (a) modes, flag, valid; (b) twists keep the shape, load additive, valid twists, fare = load·log p |
| 1.10 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head c369113 | yes | (b) Sub, changeY = fly(·, 1), powY, mask, Pairing (s, t live, p in the menu, t = p^k·s on bands) |
| 1.10 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head c369113 | yes | sepBill(s, p) = 2·ord(s)·⌈diff(p)/log p⌉; FlightPage (1)–(11) as used |
| 1.10 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head c369113 | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) as used |
| 1.10 | RestrictionSpacesOfStationsPartIII §1.2 | yes, open head cd41dea | yes | (a) OkB gives OkLocal(atPrime), atPrime and vertical multiplicative, vertical powers central; (d) diff(p) ≤ rd, moderate at u |
| 1.10 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head cd41dea | yes | (a)–(c) FliesV for OK matrices and powers, closure; (d) fare(p, sepBill) ≤ 2(s.t + 1/n)(diff(p) + log p), toll; (e) gapBill, its Seat; (f) Sub(twist(m, gapBill(s, p, m, m′)), m′) |
| 1.11 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head c369113 | yes | families, OkLocal, htB, priceB, CheapB, Pass, fare, load; (c) closure rules, powMat(p, e) = natMat(p^e), ht ≤ logSize |
| 1.11 | RestrictionSpacesOfStationsPartII §1.6 | yes, open head c369113 | yes | (a) modes, flag, valid; (b) twists keep the shape, load additive, valid twists, fare = load·log p |
| 1.11 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head c369113 | yes | sepBill(s, p) = 2·ord(s)·⌈diff(p)/log p⌉; FlightPage (1)–(11) as used |
| 1.11 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head c369113 | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) as used |
| 1.11 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head c369113 | yes | (c) air of plain plates; AirPage (2)–(9) |
| 1.11 | RestrictionSpacesOfStationsPartII §5.20 | yes, open head c369113 | yes | (a) drips; a mount with f(U) ≤ V gives g(drip(π, U)) ≤ drip(π′, V), and lifts elements |
| 1.11 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head cd41dea | yes | (a)–(c) FliesV for OK matrices and powers, closure; (d) fare(p, sepBill) ≤ 2(s.t + 1/n)(diff(p) + log p), toll; (e) gapBill, its Seat; (f) Sub(twist(m, gapBill(s, p, m, m′)), m′) |
| 1.11 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head cd41dea | yes | restrict, mass, Sync (1)–(6) |
| 1.11 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10) Rooted; (d) spans and amount |
| 1.11 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (c) D = 0 iff ≤, equality from dimension; (d) hulls |
| 1.11 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | (a) injective with dim Y ≤ dim X is bijective; (c) isomorphisms preserve the order |
| 1.11 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, open head 0973ba4 | yes | ver₂(s, p, 1) = id, Seat 0, knot₂, knot; (c) freeness and images of bindings; (d) res₂, ver₂ at heights moderate at d |
| 2.12 | RestrictionSpacesOfStations §2.8 | yes, open head cbeab32 | yes | (c) leak under rolls; (d) Im_t, Ker_t; (e) f(Im_t X) = ρ_t(range f) |
| 2.12 | RestrictionSpacesOfStations §2.9 | yes, open head cbeab32 | yes | Free(U, B, m); (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t(U), leak(U, Im_t) = min(t⁺, B)·m; (c) Nakayama |
| 2.12 | RestrictionSpacesOfStations §2.10 | yes, open head cbeab32 | yes | (c) third clause (kernel of a map of free bars); (d) quotients and subobjects as objects; (e) complementary summands |
| 2.12 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | (a)–(c) monotonicity, D(U, V ⊓ W) = D(U, V) + D(U ⊓ V, W), D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W), products |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (b) images, preimages, f⁻¹(f(U)) = ker f ⊔ U; (c) rank–nullity on every subobject; (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | (a) subobjects as objects, quotients; (b) D(⊤, U) = dim X − dim U and the comparison of leakages |
| 2.13 | RestrictionSpacesOfStations §2.9 | yes, open head cbeab32 | yes | Free(U, B, m); (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t(U), leak(U, Im_t) = min(t⁺, B)·m; (c) Nakayama |
| 2.13 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head c369113 | yes | SectionPage (2): dim V(x) = unit·res x |
| 2.13 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head c369113 | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) as used |
| 2.13 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head cd41dea | yes | restrict, mass, Sync (1)–(6) |
| 2.13 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10) Rooted; (d) spans and amount |
| 2.13 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | (a)–(c) monotonicity, D(U, V ⊓ W) = D(U, V) + D(U ⊓ V, W), D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W), products |
| 2.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (b) images, preimages, f⁻¹(f(U)) = ker f ⊔ U; (c) rank–nullity on every subobject; (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.13 | RestrictionToSynchronizedIntervalsPartV 2.7 | yes, open head 0973ba4 | yes | zone of restrict and of onDouble, mass monotone; (a) freeness of bind₂ and bind, ev(s, x)(restrict(U, x)) = restrict(U, μ_s) for μ_s ≲ x |
| 2.13 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, open head 0973ba4 | yes | ver₂(s, p, 1) = id, Seat 0, knot₂, knot; (c) freeness and images of bindings; (d) res₂, ver₂ at heights moderate at d |
| 2.13 | RestrictionToSynchronizedIntervalsPartV 2.10 | yes, open head 0973ba4 | yes | carving, SplitCell; (a) tight intervals; (b) tightening; (c)–(d) reeds, resY(knot at s) = knot at t |
| 2.14 | RestrictionSpacesOfStations §1.6 | yes, open head cbeab32 | yes | μ = t·ℓ, ν = t(1/a − 1/b), ord = ⌈nt⌉; (b) μ/b ≤ ν ≤ μ/a |
| 2.14 | RestrictionSpacesOfStations §2.8 | yes, open head cbeab32 | yes | (c) leak under rolls; (d) Im_t, Ker_t; (e) f(Im_t X) = ρ_t(range f) |
| 2.14 | RestrictionSpacesOfStations §2.9 | yes, open head cbeab32 | yes | Free(U, B, m); (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t(U), leak(U, Im_t) = min(t⁺, B)·m; (c) Nakayama |
| 2.14 | RestrictionSpacesOfStations §2.10 | yes, open head cbeab32 | yes | (c) third clause (kernel of a map of free bars); (d) quotients and subobjects as objects; (e) complementary summands |
| 2.14 | RestrictionSpacesOfStations §3.11 | yes, open head cbeab32 | yes | (a) projector identities, p(U) ⊓ (1 − p)(V) = 0; (c) radial views give projectors |
| 2.14 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head c369113 | yes | widths, wide, live; (b) 1 ≺_v(basic) bar, u < d, 1 ≺_v(d) bar, ledge; (c) live s: s.t moderate at d, μ_s < floorWide |
| 2.14 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head c369113 | yes | (b) Sub, changeY = fly(·, 1), powY, mask, Pairing (s, t live, p in the menu, t = p^k·s on bands) |
| 2.14 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head c369113 | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) as used |
| 2.14 | RestrictionSpacesOfStationsPartII §3.14 | yes, open head c369113 | yes | DigitPage (3) and (6) |
| 2.14 | RestrictionSpacesOfStationsPartII §3.15 | yes, open head c369113 | yes | LensPage (1), (3)–(6), (10), (11) |
| 2.14 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head cd41dea | yes | restrict, mass, Sync (1)–(6) |
| 2.14 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10) Rooted; (d) spans and amount |
| 2.14 | RestrictionToSynchronizedIntervals §4.11 | yes, open head 25ea784 | yes | (b) Free(U, B, m) and Free(V, B, n) give Free(U × V, B, m + n) |
| 2.14 | RestrictionToSynchronizedIntervalsPartV 2.6 | yes, open head 0973ba4 | yes | SliceOK, share, Slim; (a) s.t·log p·share(p, s.a, s.b) = μ_s, shares moderate; (c) Slim gives a width |
| 2.14 | RestrictionToSynchronizedIntervalsPartV 2.7 | yes, open head 0973ba4 | yes | zone of restrict and of onDouble, mass monotone; (a) freeness of bind₂ and bind, ev(s, x)(restrict(U, x)) = restrict(U, μ_s) for μ_s ≲ x |
| 2.14 | RestrictionToSynchronizedIntervalsPartV 2.8 | yes, open head 0973ba4 | yes | (f) heat = B·mass(U)·res x·res share; arcs keep bind(U, p, x) |
| 2.14 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, open head 0973ba4 | yes | ver₂(s, p, 1) = id, Seat 0, knot₂, knot; (c) freeness and images of bindings; (d) res₂, ver₂ at heights moderate at d |
| 2.15 | RestrictionSpacesOfStations §1.6 | yes, open head cbeab32 | yes | μ = t·ℓ, ν = t(1/a − 1/b), ord = ⌈nt⌉; (b) μ/b ≤ ν ≤ μ/a |
| 2.15 | RestrictionSpacesOfStations §2.8 | yes, open head cbeab32 | yes | (c) leak under rolls; (d) Im_t, Ker_t; (e) f(Im_t X) = ρ_t(range f) |
| 2.15 | RestrictionSpacesOfStations §2.9 | yes, open head cbeab32 | yes | Free(U, B, m); (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t(U), leak(U, Im_t) = min(t⁺, B)·m; (c) Nakayama |
| 2.15 | RestrictionSpacesOfStations §2.10 | yes, open head cbeab32 | yes | (c) third clause (kernel of a map of free bars); (d) quotients and subobjects as objects; (e) complementary summands |
| 2.15 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head c369113 | yes | widths, wide, live; (b) 1 ≺_v(basic) bar, u < d, 1 ≺_v(d) bar, ledge; (c) live s: s.t moderate at d, μ_s < floorWide |
| 2.15 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head c369113 | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) as used |
| 2.15 | RestrictionSpacesOfStationsPartII §3.15 | yes, open head c369113 | yes | LensPage (1), (3)–(6), (10), (11) |
| 2.15 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head cd41dea | yes | restrict, mass, Sync (1)–(6) |
| 2.15 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10) Rooted; (d) spans and amount |
| 2.15 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | (a)–(c) monotonicity, D(U, V ⊓ W) = D(U, V) + D(U ⊓ V, W), D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W), products |
| 2.15 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (b) images, preimages, f⁻¹(f(U)) = ker f ⊔ U; (c) rank–nullity on every subobject; (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.15 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, open head 0973ba4 | yes | ver₂(s, p, 1) = id, Seat 0, knot₂, knot; (c) freeness and images of bindings; (d) res₂, ver₂ at heights moderate at d |
| 2.15 | RestrictionToSynchronizedIntervalsPartV 2.10 | yes, open head 0973ba4 | yes | carving, SplitCell; (a) tight intervals; (b) tightening; (c)–(d) reeds, resY(knot at s) = knot at t |
| 2.16 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head c369113 | yes | widths, wide, live; (b) 1 ≺_v(basic) bar, u < d, 1 ≺_v(d) bar, ledge; (c) live s: s.t moderate at d, μ_s < floorWide |
| 2.16 | RestrictionSpacesOfStationsPartII §1.6 | yes, open head c369113 | yes | (a) modes, flag, valid; (b) twists keep the shape, load additive, valid twists, fare = load·log p |
| 2.16 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head c369113 | yes | sepBill(s, p) = 2·ord(s)·⌈diff(p)/log p⌉; FlightPage (1)–(11) as used |
| 2.16 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head c369113 | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) as used |
| 2.16 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head cd41dea | yes | (a)–(c) FliesV for OK matrices and powers, closure; (d) fare(p, sepBill) ≤ 2(s.t + 1/n)(diff(p) + log p), toll; (e) gapBill, its Seat; (f) Sub(twist(m, gapBill(s, p, m, m′)), m′) |
| 2.16 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head cd41dea | yes | restrict, mass, Sync (1)–(6) |
| 2.16 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10) Rooted; (d) spans and amount |
| 2.16 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | (a) subobjects as objects, quotients; (b) D(⊤, U) = dim X − dim U and the comparison of leakages |
| 2.16 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, open head 0973ba4 | yes | ver₂(s, p, 1) = id, Seat 0, knot₂, knot; (c) freeness and images of bindings; (d) res₂, ver₂ at heights moderate at d |
| 2.16 | RestrictionToSynchronizedIntervalsPartV 2.10 | yes, open head 0973ba4 | yes | carving, SplitCell; (a) tight intervals; (b) tightening; (c)–(d) reeds, resY(knot at s) = knot at t |
| 2.17 | RestrictionSpacesOfStations §2.8 | yes, open head cbeab32 | yes | (c) leak under rolls; (d) Im_t, Ker_t; (e) f(Im_t X) = ρ_t(range f) |
| 2.17 | RestrictionSpacesOfStations §2.9 | yes, open head cbeab32 | yes | Free(U, B, m); (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t(U), leak(U, Im_t) = min(t⁺, B)·m; (c) Nakayama |
| 2.17 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head c369113 | yes | Seat, Mounts; TrayPage (1), (2), (4), (6), (9), (12) |
| 2.17 | RestrictionSpacesOfStationsPartII §5.20 | yes, open head c369113 | yes | (a) drips; a mount with f(U) ≤ V gives g(drip(π, U)) ≤ drip(π′, V), and lifts elements |
| 2.17 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head cd41dea | yes | restrict, mass, Sync (1)–(6) |
| 2.17 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10) Rooted; (d) spans and amount |
| 2.17 | HyperfiniteLengthCategoriesPartIII 2.7 | yes, accepted design on the board | yes | (b) equality from dimension; (c) rank–nullity; (d) D(U, V) = dim(U ⊔ V) − dim V |
| 2.17 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (c) D = 0 iff ≤, equality from dimension; (d) hulls |
| 2.17 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | (a) subobjects as objects, quotients; (b) D(⊤, U) = dim X − dim U and the comparison of leakages |
| 2.17 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, open head 0973ba4 | yes | ver₂(s, p, 1) = id, Seat 0, knot₂, knot; (c) freeness and images of bindings; (d) res₂, ver₂ at heights moderate at d |

Filed text: 18 sections compared (and the preamble: scope, statuses, owned elsewhere, standing data); departures: none. The statements for every air α with AirPage(α) stand beside the filed case α = air(z), which 1.1 and the standing data name as that case; 1.4(a′) stands beside the filed 1.4(a), said to follow from it; the renamed objects are tabled in the Conventions with the family's names; the filed citation "Part V §1" of §18 of board issue 42332 is RestrictionToSynchronizedIntervalsPartV §1.1, which holds that comparison at its open head.

## Not verifiable

- Elaboration of `Suggested.lean`: this pass runs no Lean; the elaborated type was read as recorded for this head.
- HyperfiniteLengthCategories, its Parts II and III and RestrictionToSynchronizedIntervalsPartIV have neither a package nor an open head; their 40 citations were read in the accepted designs on the board, whose section ids may still move.
- The seeded runs of the Checks of 1.8 (random integer data, λ ≤ 3, κ ≤ 3) and of 2.17 (300 seeded endomorphisms, 51600 cases), the 45 residues of the Check of 1.4, the 160 cases of the identity of 2.12(a) between small groups, the 621 choices of the rolled form of 2.13(a), the 112 pairs of the Check of 2.14 and the 194832 cases of the Check of 2.16: these counts were not rerun (the README gives no seeds for the first two); the identities behind them were checked by their routes.
- That the formal library builds: its files were read as text, as the README says of itself.
- The single order comparisons that routes take from the clause lists of RestrictionSpacesOfStationsPartII §1.1(b) and HyperfiniteLengthCategoriesPartII §5.14(d) (for example 2·slotCap·log p ≤ ledge, Slack_3² < Slack_2): I read the clauses and that each comparison is of the kind they give, not each derivation.

## Source issues

- none

## For the human reviewers

- **Licence.** The 17 sections restate, file by file, 21 files of the formal library of openai/math (commit 25d68c0), as §§1–17 of the filed text of board issue 42332 specify; the filed text records Apache-2.0 and that the Lean files carry no copyright line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3f3eda587b3be0038f6a74008ae1fc73311e4f4a", "job": "RT-RestrictionToSynchronizedIntervalsPartVI~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->

<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47575#issuecomment-8115117562 -->
Red team round 1 pass b (claude) of bece377

Verdict: accepted

**Source independence:** 40 passages compared with 4 sources (the 30 doc comments of the 21 library files against the titles and statements of the 17 sections, the statement and proof of `winddown` against the route of 1.6(b), 5 passages of OAI26TSF at lines 22096, 22561, 22605–22608, 23382–23383 and 23435, 3 of OAI26BSD at lines 4246, 5046 and 5068, and Vas90 lines 74–79), none shared, the longest run in common being 4 words (OAI26TSF line 22606), apart from the library's own names of results ("suffix saturation", "local covariance", "tiling"); largest share OAI26lib, 17 of 30 locators; contents compared with the file list of OAI26lib: the 17 sections follow its 21 files, several files to one section in 1.8, 1.9 and 2.15, one file over two sections in 1.4–1.5 and three files from another directory, in an order that the Needs lines force (1.4 → 1.5 → 1.6 → 1.7 → 1.9 → 1.11 → 2.16 → 2.17, 1.3 → 1.6, 1.8 → 1.9, 1.10 → 1.11, 2.12 → 2.14 → 2.15, 2.13 → 2.15) except for the places of 1.2 and 1.10, and which the filed text fixes section by section: reported to the human reviewers, no finding.

**Research link:** The layers are the formal library's form of the proof of Theorem 16.13 "Slicing" of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, §16.4, used through Parts VII and VIII for that collection's statements on elliptic L-functions; 1.4(a′) is the commutative case of a criterion in Vaserstein (1990). Rests on the README's comparison section and both texts as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: openai/math carries the five headlines (21 files opened, unrefereed). Field: mathematics (number theory). 1.4(a′): Compositio Mathematica 74 (1990), read on Numdam.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Every statement I could compute or open agrees with its route, with the suppliers at their current texts and with the formal library at the 21 files the Locator lines name; every computed count of the Checks that can be recomputed was recomputed and agrees. Accepted; five small corrections and four format notes, none blocking.

## Findings

None.

## Small corrections

## C01 — The finite form in `Suggested.lean` is the special case of the semilocal form stated three lines above it

`exists_isUnit_add_eq_of_finite` follows from `exists_isUnit_add_eq_of_semilocal` by the two library facts that the README's 1.4(a′) already names (`isArtinian_of_finite` with the instance `Finite (MaximalSpectrum R)` for Artinian rings, and a residue field in which 2 is a unit has more than two elements), as its own docstring says ("It follows from 1.4(a′)"). As a line of the acceptance test it asks an implementer for nothing beyond the first theorem. The README keeps 1.4(a) as the filed statement, said to follow from 1.4(a′); the Lean file would lose nothing by stating the semilocal form alone (delete the second theorem and its bullet in the module docstring, and the second name in the *Formal statements* bullet of the Conventions, line 71).

## C02 — The module docstring calls 1.4(a) and 1.4(a′) headline theorems, but no section of the roadmap uses either

A reader of `Suggested.lean` takes its two theorems for the results the finished roadmap is tested against. In the README, 1.5 is the only section whose Needs line names 1.4, and its route (line 207) applies 1.4(c), which rests on 1.4(b); nothing applies 1.4(a) or 1.4(a′), the consumer paragraph for Part VII (line 602) does not list 1.4, and among the 21 files of the formal library that the Locator lines name the declaration `two_units` occurs only in the file that proves it. The statements are true and are general ring theory, so they may stay; the docstring's first paragraph would be accurate if it said that the file states the one statement of the roadmap that is statable at the pins, a ring-theoretic statement of 1.4 that no later section uses, and that none of the five headlines is statable (which the docstring already explains well).

## C03 — Two pointers name a supplier section that does not hold the fact cited

(i) The contract for RestrictionSpacesOfStationsPartIII (line 655) lists "sepBill" under its §1.6, and no other place of the README says where sepBill is defined. At that roadmap's open head §1.6(d) only bounds fare(p, sepBill(s, p)); the definition sepBill(s, p) = 2·ord(s)·⌈diff(p)/log p⌉, which the Check of 1.11 quotes (line 382), is in RestrictionSpacesOfStationsPartII §3.10, before the statement of FlightPage. Name §3.10 for the definition (the Needs lines of 1.3, 1.6, 1.9 and 1.11 already list it). (ii) The route of 1.11 (line 369) cites "load is additive (RestrictionSpacesOfStationsPartII §1.2(a))"; §1.2(a) defines load(e) = e/n, and the sentence "load(0) = 0 and load is additive" is §1.6(b) there, which is also what the filed text cites (§11 of board issue 42332: "RSS-II §6(b)"). Cite §1.6(b); the Needs line of 1.11 already lists §1.6.

## C04 — The Check "A pairing at 2" of 2.14 leaves out that 2 must be in the menu

Pairing(s, t, p, k) includes "p is in the menu" (RestrictionSpacesOfStationsPartII §2.7(b)), and the supplier's own Check, which the README cites, reads "With 2 in the menu, the slots with bands (1, 2) and (2, 4) …". The README's sentence (line 488) asserts Pairing(s, t, 2, 1) for these slots with no proviso; read under the standing data (p a prime of the menu) it is correct, read alone it is not, since the menu of a given z need not contain 2. Add "with 2 in the menu".

## C05 — On the Needs lines seven suppliers, five of which exist only as accepted designs, are cited without a section sign, which undoes a repair of the design stage, and the section check then reads none of those citations

The accepted design cited HyperfiniteLengthCategories, its Parts II and III and RestrictionToSynchronizedIntervals with its Parts III, IV and V with signs on every Needs line, after the second design review had asked for exactly that. The package writes them again as `Name 2.6, Name 2.7` (Conventions, line 35, last sentence; all Needs lines and both Dependencies paragraphs). I checked what this does. On a copy of the README, adding the bare citation "HyperfiniteLengthCategoriesPartII 1.6" to the Needs line of 1.1 changes nothing in the output of the section check: no cycle through this roadmap's own 1.6 and no unresolved line. So a bare id after a roadmap's name is not mistaken for a section of this roadmap (no false edge), and it is not resolved either: the 58 section citations of these seven roadmaps on the Needs lines are checked by nobody but a reader. The roadmap-level edges are not affected: on copies, the edge to RestrictionToSynchronizedIntervalsPartIII survives when its two bare citations (1.9 and the Dependencies of Layer 1) are removed, and disappears only when the name is removed from the whole README (1011 against 1010 edges of the dependency check).

This is not a finding here because the cause lies outside the package (HyperfiniteLengthCategories, its Parts II and III and RestrictionToSynchronizedIntervalsPartIV and PartV are neither on main nor in an open pull request, so a signed citation cannot be resolved by the tool today), because the open head of RestrictionSpacesOfStationsPartII cites the same suppliers in the same bare form on its Needs lines (for example those of its §§3.15 and 5.19), and because I resolved every one of these citations by hand against the accepted designs and the open heads (the table under "Supplier citations"; all 180 exist and state what is used). What should change: the sentence of the Conventions would say why the form is used and that the signs return when these roadmaps are published, and the port restores them (`HyperfiniteLengthCategoriesPartIII §§2.6, 2.7, 2.8, 3.9, 3.12 and 3.13` and so on), since the ids of a design may still move when it is packaged. RestrictionToSynchronizedIntervals and its Part III do have open pull requests, and the cited §4.11 and §1.2 exist at those heads, so these two citations (2.14 and 1.9) need not wait.

## Format notes

## N01 — Three Needs lines differ from what their routes use

The route of 1.6(c) uses "s.t is moderate at d (s live)", which is RestrictionSpacesOfStationsPartII §1.1(c), and the route of 1.7(b) uses that floorWide is wide (same §1.1); neither Needs line lists §1.1 (that roadmap is a supplier of both sections already, so no edge changes). HyperfiniteLengthCategoriesPartIII 2.22 on the Needs line of 1.6 is used by the Check only and could be marked so.

## N02 — The Needs line of 1.8 omits one id the filed text lists

Section 8 of the filed text (board issue 42332) lists "HLC-II §§1–2, 6–8, 12–14"; the Needs line of 1.8 has 1.1, 1.2, 2.6, 2.7, 3.8, 4.12 and 5.14, without 4.13. The route of 1.8 does not use 4.13, so the README's line is the accurate one; the row for §8 in the package's table of the filed text could say so.

## N03 — Two Checks are stated a little outside the setting of their statements

The Check of 1.6 (line 245) is set in finite-dimensional vector spaces, where there are no hypernaturals and no legal families, so it is a model of the algebra at the standard k = 2 and not an instance of 1.6(b); the Check of 2.12 says this of its own model and the same half-sentence would serve here. The Check of 2.15(c) (line 521) writes f(x) = (γ − C)·x and "when a < a′"; in R_G the function is (γ − C)·res x and the strict inequality needs res(a′ − a) > 0, since for a′ − a tiny both sides are 0.

## N04 — The accepted design of RestrictionToSynchronizedIntervalsPartVII states these results again

Its §§0.27 and 0.28 state, under the family's names, what 1.1–1.3, 1.6, 1.10, 1.11 and 2.12–2.17 state here, each with the sentence that the section belongs in this part; I compared them clause by clause and found no difference of convention or hypothesis (same sign of the graph defect, same liftBill, same power cost, same wind gap). The consumer paragraph (line 602) describes this correctly. Nothing changes here; when Part VII is packaged it can cite this part instead.

## Verified sound

Counts: 2 Lean declarations read; 17 sections (56 lettered clauses and the unlettered statements of 1.2, 1.7 and 1.11) read in full with their routes, Checks, Needs lines and Dependencies; 180 supplier citations on Needs lines resolved (table below); 9 Mathlib declarations and 1 instance opened at the pin; 31 source locators verified (21 library files with every declaration name of the 17 Locator lines, 9 page locators of the two manuscripts, 1 of Vas90); 33 Checks and 5 convention witnesses evaluated, 12 computed counts recomputed.

**Lean declarations.**

| declaration | context | README | instances and values | result |
| --- | --- | --- | --- | --- |
| `exists_isUnit_add_eq_of_semilocal` | no section variables; `(R) [CommRing R] [Finite (MaximalSpectrum R)] (hres : ∀ m, Nat.card (R ⧸ m.asIdeal) ≠ 2) (a)` | 1.4(a′), same generality | zero ring: no maximal ideal, 0 = 0 + 0 with 0 a unit; 𝔽₂: card 2, excluded (1 ≠ u + v); 𝔽₄: 1 = ω + ω²; ℤ/4: residue field 𝔽₂, excluded, 1 not a sum (units 1, 3; sums 0, 2); infinite residue field: `Nat.card` = 0 ≠ 2, covered by the route (at least three classes); 𝔽₃[X]: infinitely many maximal ideals, instance fails, X not a sum | true as typed |
| `exists_isUnit_add_eq_of_finite` | no section variables; `[Finite R] (h2 : IsUnit 2)` | 1.4(a) | ℤ/45, a = 1: u = −1, a − u = 2; ℤ/1: trivial; ℤ/2N: 2 not a unit; route's two cases give u(a − u) ≡ −2 and ≡ a − 1 modulo a maximal ideal, both nonzero | true as typed; see C01 |

The elaborated types agree with the README word for word (both carry all binders in their own signatures). Tau Ceti at the pin has `IsCoprime.exists_isUnit_add_mul` for `[Finite (MaximalSpectrum R)]` in `TauCeti/RingTheory/StableRange/Commutative.lean` (a unit of the form a + b·c for coprime a, b): the same carrier for "semilocal", a different statement, no duplication. No roadmap on main or open states the two-units theorem.

**Statements of the README (the adversarial pass).**

| statement | instances tried | values on each side | result |
| --- | --- | --- | --- |
| Sign of the graph defect (Conventions, 1.1(a)) | ℤ/3, identities, (1, 1) | 1 − 1 = 0; opposite sign 1 + 1 = 2 ≠ 0 | holds |
| 1.1(a) codimension | x = 0; x injective | 0 = 0; dim U = dim U | holds |
| 1.1(c) | x = y = 0 (not wide) | image ⊥, right side mass(U)·res μ_s | negative control holds |
| 1.1(d) dimensions | general | dim T₂ − dim red₂(…) = 2B·dim rel(T) = 2B·mass(U)·res μ_s = dim K₂(U) | route closes |
| 1.1(d) at A = 0 | zero family | fly₂(atPrime 0) = 0 by AirPage (3) with FlightPage (1); image ⊥ | holds |
| 1.3(b) | e = 0; e + e′ | wind₂(0) = ver₂(1) = id; powMat additive | holds |
| 1.3(c) | e = 0 | bar² ≤ 0 false; wind₂(0) = id ≠ 0 | hypothesis needed |
| 1.3(c) inequality | general | fare − s.t·log p − bar·s.b ≥ bar² − slotCap(log p + bar) ≥ bar²/2 | holds |
| 1.3(d) | k ∈ [bar³, bar³ + 1] | fare(p, k·n) = k·log p ≥ bar³/2 ≥ bar² for bar ≥ 2 | holds |
| 1.4(b) | K = ℚ, N = 10, 37 | b = 7, log 7 ≤ log 10 | holds |
| 1.4(b), domain | ℤ × ℤ, ideal ℤ × 0 | quotient ℤ, infinite | control holds |
| 1.5(b) | general | (n + e)·log p/n = log p + load(e)·log p; four terms ≥ 0 | holds |
| 1.5 Check | A = 0 | Peels(p, e, 0, 0) with C = F = 0, htB 0 = 0 | holds |
| 1.6(a) | general | D(V, U) ≤ D(W ⊔ U, U) = dim(W ⊔ U) − dim U = D(W, U) | holds |
| 1.6(b) | K², g(e₁) = e₂, g(e₂) = 0, V = K·e₁, k = 2 | f(0)(U) = K·e₂ ⊄ V with g(V) ⊄ V | control holds |
| 1.6(c) recursion | general | branch₂(A_i) = branch₂(C) + wind₂(n)∘branch₂(A_(i+1)); φ(i) = wind₂(i·n), φ(k) = 0 | matches (b) |
| 1.7(a) | i = 0, 1 | count₂(0) = 0, count₂(1) = id | holds |
| 1.7(b) | i = p^(k·n) | count₂ = wind₂(k·n) = 0, log i = k·n·log p not moderate | control holds |
| 1.8(a) | λ = 1, κ = 2, two points; κ = 0; λ = 0 | children x₁, x₂; root with empty j; constant | holds |
| 1.8(a) recursion | general | f(d + 1, t + κc)(w) = b(w) + t·m(w); ⌊ix/2^d⌋ ∈ {2k, 2k + 1} | holds |
| 1.8(b) count | Card(2, 3) | 13 ≤ 27 | holds |
| 1.8(c) | J = [1], ω = 1, 2 | step 0·1 ≤ 0, f(i₀) = 1 > 0, ω + 1 = 2 > 1 | hypothesis needed |
| 1.8(c) route | general | (ω + 1)(N − 1)f ≤ Nωf gives N ≤ ω + 1 | holds |
| 1.8(d) | general | Slack_3^(Slack_4) < exp(Slack_3²) < Cloud_2; log dg < Slack_4/2 ≤ treeDepth·log 2 | holds |
| 1.9(c) | ℚ, p = 3, x = 1/2, e = 1 | 2 + 3·(−1/2), |−1/2|₃ = 1; 1 + 3·(−1/6), |−1/6|₃ = 3 | holds, control holds |
| 1.9(d) | general | cleared(g) = cleared(a₀) + wind₂(k·n)∘cleared(a₁) = cleared(a₀) | holds |
| 1.10(d) | e = 0; sign | unit·B·res μ_s = dim Y; with + exceeds dim Y | holds |
| 1.11(c), (d) | e = 0; m′ = m | verY(1) = id; liftBill ≥ sepBill ≥ 0 | holds |
| 2.12(a) identity | general; 160 cases of the Check | both sides depth_X(t) − dim(range f ⊓ Ker_t Y); 40 homomorphisms × 4 times | holds |
| 2.12(a) kernel, (b) | (ℤ/4)², all 256 endomorphisms | 526 pairs (96 + 174 + 256), 5156, 22196, 2340 cases, 0 failures; at c = 2, 252 of 2816 fail | recomputed, equal |
| 2.12 times out of range | c > β; c < 0 | Im_c = ⊥ and Im_(β−c) = ⊤; f onto, ker f = ⊥ | holds |
| 2.13(a) | line, U = ⊥, V = Q = X, R = ⊥; 𝔽₂³ | 1 > 0; 8641 hold, 3214 of 8255 fail | recomputed, equal |
| 2.13(a) rolled | (ℤ/4)², δ = 0, 1, 2 | 621 cases, 0 failures | recomputed, equal |
| 2.13(d) | U = ⊥; U the largest cut | 0 = 0·k; D(⊤, E) = unit·k | holds |
| 2.14(a) | (ℤ/4)², U = ⟨(1, 2)⟩, P second projection | P(U) = ⟨(0, 2)⟩, length 1, not free; 112 cases with P(U) ≤ U, 0 failures | recomputed, equal |
| 2.14(d) masses | general | x·share = (s.t + t.t)·ℓ_s = μ_s + μ_t on both sides | holds |
| 2.15(a) leak identity | general | two rank–nullities subtract to D(K_s ⊓ ker resY, ker lo) | holds |
| 2.15(d) algebra | general | (t.t − δ)(log p/t.b)·δ·ℓ_t = δ·log p·μ_t/t.b − δ²·ℓ_t·log p/t.b | holds |
| 2.15(e) | largest cut | dim Lens = unit·res(s.t·ν_t·log p), LensPage (3) | holds |
| 2.16(a) | (ℤ/4)², f = id, g = 2, h = 0; all cases | 1 ≠ 0; 194832 cases, 0 failures | recomputed, equal |
| 2.16(d) | e = 0; largest cut | 0 = 0; reduces to 1.10(d) | holds |
| 2.17(a) | general; case count | D(A, A′ ⊔ C) = D(A, C) − D(A′, C) for A′ ≤ A; 86 pairs (U, L) × 2 × 300 = 51600 | identity holds; count consistent, seeded runs not rerun |
| 2.17(b) | e = 0 | both sides 0 | holds |

**Mathlib at the pin.** `Finite.exists_ne_map_eq_of_infinite` (Mathlib/Data/Fintype/Pigeonhole.lean), `exists_max_ideal_of_mem_nonunits` (Mathlib/RingTheory/Ideal/Nonunits.lean, for commutative semirings), `isArtinian_of_finite` and the instance `Finite (MaximalSpectrum R)` (Mathlib/RingTheory/Artinian/Module.lean), `Ideal.IsMaximal.coprime_of_ne`, `Ideal.isCoprime_iff_sup_eq`, `Ideal.quotientInfToPiQuotient_surj`, `Ideal.finiteQuotientOfFreeOfNeBot` (its file carries `[IsDomain S]`, as the README says), `NumberField.Embeddings.card` and `NumberField.house` (the sup norm of the canonical embedding, the maximum itself) all exist in the files named.

**Sources.** Vas90: the Introduction, printed p. 158, lists for a semilocal ring "no factor rings of two elements" and "every element is the sum of two units" among conditions equivalent to its condition (1) (Vas90 lines 74–79), stated there without proof, as the README's verb "lists" says; the README's own route proves the commutative case. OAI26TSF: Theorem 16.13 on p. 443 (line 22096), §16.4 from p. 451 (line 22502), the lifting of basis matrices and the local vertical matrices at unramified primes on p. 453 (lines 22605–22608), §16.4.5 on p. 455 (line 22712), Theorem 17.15 on p. 467 (line 23332), the factor (q + 1)/q per replacement on pp. 468–469 (lines 23379–23441), §18 from p. 476 (line 23772). OAI26BSD: §3.7 from p. 86 (line 4246), Theorem 3.80 on p. 102 (line 5046), §3.7.5 from p. 103 (line 5068). OAI26lib: all 21 files opened at commit 25d68c0; every declaration name of the 17 Locator lines is declared in its file; no file contains `sorry` or an axiom; the signatures of `winddown`, `two_units`, `trunc_lift`, `grow`, `tree_zero`, `Arbor.zero`, `cleared_line`, `Sync.cleared`, `Sync.fly`, `suffix_index`, `saturation`, `tiling`, `spread_roll`, `split_spread`, `Sync.exact_if_spread`, `sub_saturation`, `Sync.joint`, `res_lo`, `free_layer`, `layer_gap`, `slope_interval`, `low_slope`, `dim_glaze`, `tilt`, `ratio_bound`, `Sync.pow_cost`, `crop_gap`, `wind_gap`, `dim_powY` and `cheap_peel` carry the hypotheses the README states, no more and no fewer (the library's are for its chosen air, as the README says).

**Policy.** The pull request changes only the package's folder (six files); `additions.json` is empty and the plan declares no supplier statement; no gap, no pull-request number, no machine path, no `lemma`, no `set_option`, no sorry'd data; every section has a Locator and a Needs line. Headlines: the five of the README (1.9(d), 1.11(d), 2.15(e), 2.16(d), 2.12(b)) need plates, internal types and length categories with a rolling action, which neither pinned library has; the module docstring names each with the carrier it lacks; none is statable, and nothing stands in for one.

**Dependency check.**

```text
depcheck: 172 roadmaps, 1003 edges, 0 problem(s)
```

**Section check.**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against a09ffd867eb4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

It does not read the bare citations of seven suppliers (C05).

**Ownership.** Searched main, the open roadmap pull requests and the board's packages for suffix saturation, winding down, the tree bound, interpolation trees, the crop gap, liftBill, peelCost, wind₂ and sums of two units: the only other text that states these objects is the accepted design of RestrictionToSynchronizedIntervalsPartVII (N04), which says they belong here. All suppliers are earlier in the merge order; none is on the list of roadmaps never to cite. RestrictionToSynchronizedIntervalsPartVIII, named in the Summary and in the scope section as the place of the family's headlines, is a triaged target on the board without a design.

Filed text: 18 sections compared, with the four preamble paragraphs; departures: none (the renamings of the Names table, the form for every air with the filed form as its case α = air(z), the added 1.4(a′) beside the filed 1.4(a), and the root padding 0 in the route of 1.8(a) are as the package's report lists them; N02 records one Needs id).

## Supplier citations

"Open head" is the head of the open pull request that adds the roadmap; "accepted design on the board" is `packages/<Name>/design/README.md` of this checkout, the only text these five roadmaps have. Citations without a sign are written as the Needs lines write them.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §5.17 | yes, open head | yes | (a) reductions free of the depth and of mass dim U; arrows carried |
| 1.1 | RestrictionSpacesOfStations §5.18 | yes, open head | yes | (c) reduction of a product |
| 1.1 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | live, widths, wide; (b) comparisons of bar, slotCap, floorWide, ledge; (c) μ_s < floorWide |
| 1.1 | RestrictionSpacesOfStationsPartII §3.13 | yes, open head | yes | MM as the zone of the preimage of graph br(s, A) |
| 1.1 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (c) air of plain plates; AirPage (2)–(9) |
| 1.1 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head | yes | (a) br(s, 0) = 0, ver(s, 1) = id |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6) |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | (a) mesh parameters; (b) Rooted (1)–(10) for plain plates; (d) spans and amount |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.6 | yes, accepted design on the board | yes | zones and their order |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.7 | yes, accepted design on the board | yes | (b) equality from dimension, (c) rank–nullity; modularity |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | (a)–(c) leakage rules |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (c) dim, D, equality from dimension; (d) hulls |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (b) images and preimages, (c) rank–nullity on a subobject, (d) D(f(U), V) = D(U, f⁻¹V) |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | (a) injective, surjective, bijective by dimension; (c) isomorphisms preserve order |
| 1.1 | RestrictionToSynchronizedIntervalsPartIV 3.7 | yes, accepted design on the board | yes | (a) membership of pins in MM, (b) MM at the zero family |
| 1.1 | RestrictionToSynchronizedIntervalsPartV 2.7 | yes, accepted design on the board | yes | Preliminaries (zone of onDouble, monotone mass); (a) freeness, ev(restrict) = restrict |
| 1.1 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, accepted design on the board | yes | Preliminaries (ver₂(1) = id, tray at 0, Seat 0); (c) freeness and images; (d) restrictions, short vertical actions |
| 1.2 | RestrictionSpacesOfStations §5.17 | yes, open head | yes | (a) reductions free of the depth and of mass dim U; arrows carried |
| 1.2 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | (a) fare = e·log p/n, load = e/n; (b) OK, OkB, OkLocal, Cheap, Pass; (c) closure rules, powMat = natMat(p^e) |
| 1.2 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage (2) |
| 1.2 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (5), (7) |
| 1.2 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head | yes | Seat, Mounts; TrayPage (1), (2), (4), (6), (9), (12) |
| 1.2 | RestrictionSpacesOfStationsPartII §3.13 | yes, open head | yes | MM as the zone of the preimage of graph br(s, A) |
| 1.2 | RestrictionSpacesOfStationsPartIII §1.3 | yes, open head | yes | (a) section maps on views; (e) injectivity for natMat |
| 1.2 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head | yes | (a) br(s, 0) = 0, ver(s, 1) = id |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (c) dim, D, equality from dimension; (d) hulls |
| 1.2 | RestrictionToSynchronizedIntervalsPartIV 3.7 | yes, accepted design on the board | yes | (a) membership of pins in MM, (b) MM at the zero family |
| 1.3 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | (a) dg ≥ 1, kitCost ≥ 0; (b) log p ≥ 1/2 |
| 1.3 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) n > 0, |L|ₕ ≥ 1, log p moderate at u, 1 ≺_v(u) bar; (d) the fits |
| 1.3 | RestrictionSpacesOfStations §2.8 | yes, open head | yes | rolls; (c)–(e) as used (ρ_t = id for t ≤ 0) |
| 1.3 | RestrictionSpacesOfStations §2.9 | yes, open head | yes | (a) free bars, Ker_t = Im_(B−t), leak(U, Im_t) = min(t⁺, B)·m; (c) Nakayama |
| 1.3 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | live, widths, wide; (b) comparisons of bar, slotCap, floorWide, ledge; (c) μ_s < floorWide |
| 1.3 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | (a) fare = e·log p/n, load = e/n; (b) OK, OkB, OkLocal, Cheap, Pass; (c) closure rules, powMat = natMat(p^e) |
| 1.3 | RestrictionSpacesOfStationsPartII §1.4 | yes, open head | yes | motors; (c) bar moderate at G and res(bar) > 0 |
| 1.3 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head | yes | FlightPage (1)–(11); sepBill is defined here |
| 1.3 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) |
| 1.3 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head | yes | Seat, Mounts; TrayPage (1), (2), (4), (6), (9), (12) |
| 1.3 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (c) air of plain plates; AirPage (2)–(9) |
| 1.3 | RestrictionSpacesOfStationsPartIII §1.2 | yes, open head | yes | (a) atPrime, vertical multiplicative, OkB gives OkLocal, powers central; (d) diff(p) ≤ rd |
| 1.3 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head | yes | (a)–(f): FliesV for OK matrices, Sub rules, the bound on sepBill, gapBill, Sub at the gap bill |
| 1.3 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | (a) mesh parameters; (b) Rooted (1)–(10) for plain plates; (d) spans and amount |
| 1.3 | RestrictionToSynchronizedIntervalsPartV 1.4 | yes, accepted design on the board | yes | (c) crop form of drips under mounts |
| 1.3 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, accepted design on the board | yes | Preliminaries (ver₂(1) = id, tray at 0, Seat 0); (c) freeness and images; (d) restrictions, short vertical actions |
| 1.4 | RestrictionSpacesOfStations §1.1 | yes, open head | yes | (a): logHouse, rowHt ≥ 0 and the criterion logHouse(x) ≤ r |
| 1.4 | RestrictionSpacesOfStations §1.4 | yes, open head | yes | kits; (a): coordinates below B give conjugates below n_K·e^cost·B |
| 1.5 | RestrictionSpacesOfStations §1.1 | yes, open head | yes | (a): logHouse, rowHt ≥ 0 and the criterion logHouse(x) ≤ r |
| 1.5 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | (a) dg ≥ 1, kitCost ≥ 0; (b) log p ≥ 1/2 |
| 1.5 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) n > 0, |L|ₕ ≥ 1, log p moderate at u, 1 ≺_v(u) bar; (d) the fits |
| 1.5 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | live, widths, wide; (b) comparisons of bar, slotCap, floorWide, ledge; (c) μ_s < floorWide |
| 1.5 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | (a) fare = e·log p/n, load = e/n; (b) OK, OkB, OkLocal, Cheap, Pass; (c) closure rules, powMat = natMat(p^e) |
| 1.5 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | (a) mesh parameters; (b) Rooted (1)–(10) for plain plates; (d) spans and amount |
| 1.5 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer rules (a)–(c); the internal forms are applications of them |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | (a) the four relations, (b) their laws |
| 1.6 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | (a) dg ≥ 1, kitCost ≥ 0; (b) log p ≥ 1/2 |
| 1.6 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | (a) fare = e·log p/n, load = e/n; (b) OK, OkB, OkLocal, Cheap, Pass; (c) closure rules, powMat = natMat(p^e) |
| 1.6 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head | yes | FlightPage (1)–(11); sepBill is defined here |
| 1.6 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (c) air of plain plates; AirPage (2)–(9) |
| 1.6 | RestrictionSpacesOfStationsPartIII §1.2 | yes, open head | yes | (a) atPrime, vertical multiplicative, OkB gives OkLocal, powers central; (d) diff(p) ≤ rd |
| 1.6 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head | yes | (a)–(f): FliesV for OK matrices, Sub rules, the bound on sepBill, gapBill, Sub at the gap bill |
| 1.6 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6) |
| 1.6 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | (a) mesh parameters; (b) Rooted (1)–(10) for plain plates; (d) spans and amount |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes | (e) both monotone halves, for moderate n |
| 1.6 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | (a)–(c) leakage rules |
| 1.6 | HyperfiniteLengthCategoriesPartIII 2.22 | yes, accepted design on the board | yes | (c) finite-dimensional vector spaces (used by the Check of 1.6 only) |
| 1.6 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | (a) subobjects as objects, quotients; (b) the comparison of leakages |
| 1.6 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, accepted design on the board | yes | Preliminaries (ver₂(1) = id, tray at 0, Seat 0); (c) freeness and images; (d) restrictions, short vertical actions |
| 1.7 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | (a) fare = e·log p/n, load = e/n; (b) OK, OkB, OkLocal, Cheap, Pass; (c) closure rules, powMat = natMat(p^e) |
| 1.7 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head | yes | FlightPage (1)–(11); sepBill is defined here |
| 1.7 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head | yes | Seat, Mounts; TrayPage (1), (2), (4), (6), (9), (12) |
| 1.7 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (c) air of plain plates; AirPage (2)–(9) |
| 1.7 | RestrictionSpacesOfStationsPartIII §1.3 | yes, open head | yes | (a) section maps on views; (e) injectivity for natMat |
| 1.7 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head | yes | (a)–(f): FliesV for OK matrices, Sub rules, the bound on sepBill, gapBill, Sub at the gap bill |
| 1.7 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | (a) mesh parameters; (b) Rooted (1)–(10) for plain plates; (d) spans and amount |
| 1.7 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes | (e) both monotone halves, for moderate n |
| 1.7 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | (a) injective, surjective, bijective by dimension; (c) isomorphisms preserve order |
| 1.8 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | (a) dg ≥ 1, kitCost ≥ 0; (b) log p ≥ 1/2 |
| 1.8 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | (c) n > 0, |L|ₕ ≥ 1, log p moderate at u, 1 ≺_v(u) bar; (d) the fits |
| 1.8 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | (a) fare = e·log p/n, load = e/n; (b) OK, OkB, OkLocal, Cheap, Pass; (c) closure rules, powMat = natMat(p^e) |
| 1.8 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | (a) mesh parameters; (b) Rooted (1)–(10) for plain plates; (d) spans and amount |
| 1.8 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer rules (a)–(c); the internal forms are applications of them |
| 1.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | (a) the four relations, (b) their laws |
| 1.8 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | (a) below the horizon, (b) scales and values, (d) moderate and tiny, (e) testable |
| 1.8 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | residue field; res x = 0 off the moderate elements |
| 1.8 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted design on the board | yes | (d) small types |
| 1.8 | HyperfiniteLengthCategoriesPartII 3.8 | yes, accepted design on the board | yes | (e) maxima on a nonempty testable type |
| 1.8 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (b) residue sums, monotone, Σ_s c = res(card s)·c |
| 1.8 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes | (a) log 2 ≥ 1/2; (d) Slack_i, Cloud_i and their gaps; (e) Ej_j |
| 1.9 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head | yes | FlightPage (1)–(11); sepBill is defined here |
| 1.9 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (c) air of plain plates; AirPage (2)–(9) |
| 1.9 | RestrictionSpacesOfStationsPartIII §1.2 | yes, open head | yes | (a) atPrime, vertical multiplicative, OkB gives OkLocal, powers central; (d) diff(p) ≤ rd |
| 1.9 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head | yes | (a)–(f): FliesV for OK matrices, Sub rules, the bound on sepBill, gapBill, Sub at the gap bill |
| 1.9 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6) |
| 1.9 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | (a) mesh parameters; (b) Rooted (1)–(10) for plain plates; (d) spans and amount |
| 1.9 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open head | yes | (c), second sentence, with arbitrary radii |
| 1.9 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer rules (a)–(c); the internal forms are applications of them |
| 1.9 | RestrictionToSynchronizedIntervalsPartIII 1.2 | yes, open head | yes | (c) hypotheses on the pencil, (d) inner points with n = 0 |
| 1.10 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | (a) fare = e·log p/n, load = e/n; (b) OK, OkB, OkLocal, Cheap, Pass; (c) closure rules, powMat = natMat(p^e) |
| 1.10 | RestrictionSpacesOfStationsPartII §1.6 | yes, open head | yes | modes, twist, flag, valid; (b) twists keep the shape, load additive |
| 1.10 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | (b) changeY = fly(·, 1), powY = verY(powMat), mask, Pairing (both slots live, p in the menu) |
| 1.10 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head | yes | FlightPage (1)–(11); sepBill is defined here |
| 1.10 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) |
| 1.10 | RestrictionSpacesOfStationsPartIII §1.2 | yes, open head | yes | (a) atPrime, vertical multiplicative, OkB gives OkLocal, powers central; (d) diff(p) ≤ rd |
| 1.10 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head | yes | (a)–(f): FliesV for OK matrices, Sub rules, the bound on sepBill, gapBill, Sub at the gap bill |
| 1.11 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | (a) fare = e·log p/n, load = e/n; (b) OK, OkB, OkLocal, Cheap, Pass; (c) closure rules, powMat = natMat(p^e) |
| 1.11 | RestrictionSpacesOfStationsPartII §1.6 | yes, open head | yes | modes, twist, flag, valid; (b) twists keep the shape, load additive |
| 1.11 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head | yes | FlightPage (1)–(11); sepBill is defined here |
| 1.11 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) |
| 1.11 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (c) air of plain plates; AirPage (2)–(9) |
| 1.11 | RestrictionSpacesOfStationsPartII §5.20 | yes, open head | yes | (a) drips; mounts carry drips; lifting through a mount |
| 1.11 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head | yes | (a)–(f): FliesV for OK matrices, Sub rules, the bound on sepBill, gapBill, Sub at the gap bill |
| 1.11 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6) |
| 1.11 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | (a) mesh parameters; (b) Rooted (1)–(10) for plain plates; (d) spans and amount |
| 1.11 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (c) dim, D, equality from dimension; (d) hulls |
| 1.11 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | (a) injective, surjective, bijective by dimension; (c) isomorphisms preserve order |
| 1.11 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, accepted design on the board | yes | Preliminaries (ver₂(1) = id, tray at 0, Seat 0); (c) freeness and images; (d) restrictions, short vertical actions |
| 2.12 | RestrictionSpacesOfStations §2.8 | yes, open head | yes | rolls; (c)–(e) as used (ρ_t = id for t ≤ 0) |
| 2.12 | RestrictionSpacesOfStations §2.9 | yes, open head | yes | (a) free bars, Ker_t = Im_(B−t), leak(U, Im_t) = min(t⁺, B)·m; (c) Nakayama |
| 2.12 | RestrictionSpacesOfStations §2.10 | yes, open head | yes | (c) third clause, (d) quotients and subobjects as objects, (e) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | (a)–(c) leakage rules |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (b) images and preimages, (c) rank–nullity on a subobject, (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | (a) subobjects as objects, quotients; (b) the comparison of leakages |
| 2.13 | RestrictionSpacesOfStations §2.9 | yes, open head | yes | (a) free bars, Ker_t = Im_(B−t), leak(U, Im_t) = min(t⁺, B)·m; (c) Nakayama |
| 2.13 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage (2) |
| 2.13 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) |
| 2.13 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6) |
| 2.13 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | (a) mesh parameters; (b) Rooted (1)–(10) for plain plates; (d) spans and amount |
| 2.13 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | (a)–(c) leakage rules |
| 2.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (b) images and preimages, (c) rank–nullity on a subobject, (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.13 | RestrictionToSynchronizedIntervalsPartV 2.7 | yes, accepted design on the board | yes | Preliminaries (zone of onDouble, monotone mass); (a) freeness, ev(restrict) = restrict |
| 2.13 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, accepted design on the board | yes | Preliminaries (ver₂(1) = id, tray at 0, Seat 0); (c) freeness and images; (d) restrictions, short vertical actions |
| 2.13 | RestrictionToSynchronizedIntervalsPartV 2.10 | yes, accepted design on the board | yes | (a) tight intervals, (b) tightening, (c)–(d) reeds, resY of knots |
| 2.14 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | μ = t·ℓ, ν = t(1/a − 1/b), b ≤ 2a |
| 2.14 | RestrictionSpacesOfStations §2.8 | yes, open head | yes | rolls; (c)–(e) as used (ρ_t = id for t ≤ 0) |
| 2.14 | RestrictionSpacesOfStations §2.9 | yes, open head | yes | (a) free bars, Ker_t = Im_(B−t), leak(U, Im_t) = min(t⁺, B)·m; (c) Nakayama |
| 2.14 | RestrictionSpacesOfStations §2.10 | yes, open head | yes | (c) third clause, (d) quotients and subobjects as objects, (e) |
| 2.14 | RestrictionSpacesOfStations §3.11 | yes, open head | yes | (a) projectors, (c) radial views give projectors |
| 2.14 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | live, widths, wide; (b) comparisons of bar, slotCap, floorWide, ledge; (c) μ_s < floorWide |
| 2.14 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | (b) changeY = fly(·, 1), powY = verY(powMat), mask, Pairing (both slots live, p in the menu) |
| 2.14 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) |
| 2.14 | RestrictionSpacesOfStationsPartII §3.14 | yes, open head | yes | DigitPage (3), (6) |
| 2.14 | RestrictionSpacesOfStationsPartII §3.15 | yes, open head | yes | LensPage (1), (3)–(6), (10), (11) |
| 2.14 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6) |
| 2.14 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | (a) mesh parameters; (b) Rooted (1)–(10) for plain plates; (d) spans and amount |
| 2.14 | RestrictionToSynchronizedIntervals 4.11 | yes, open head | yes | (b) products of free bars |
| 2.14 | RestrictionToSynchronizedIntervalsPartV 2.6 | yes, accepted design on the board | yes | (a) shares, every slot is an arc; (c) Slim gives a width |
| 2.14 | RestrictionToSynchronizedIntervalsPartV 2.7 | yes, accepted design on the board | yes | Preliminaries (zone of onDouble, monotone mass); (a) freeness, ev(restrict) = restrict |
| 2.14 | RestrictionToSynchronizedIntervalsPartV 2.8 | yes, accepted design on the board | yes | (f) exact balance; arcs keep bindings |
| 2.14 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, accepted design on the board | yes | Preliminaries (ver₂(1) = id, tray at 0, Seat 0); (c) freeness and images; (d) restrictions, short vertical actions |
| 2.15 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | μ = t·ℓ, ν = t(1/a − 1/b), b ≤ 2a |
| 2.15 | RestrictionSpacesOfStations §2.8 | yes, open head | yes | rolls; (c)–(e) as used (ρ_t = id for t ≤ 0) |
| 2.15 | RestrictionSpacesOfStations §2.9 | yes, open head | yes | (a) free bars, Ker_t = Im_(B−t), leak(U, Im_t) = min(t⁺, B)·m; (c) Nakayama |
| 2.15 | RestrictionSpacesOfStations §2.10 | yes, open head | yes | (c) third clause, (d) quotients and subobjects as objects, (e) |
| 2.15 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | live, widths, wide; (b) comparisons of bar, slotCap, floorWide, ledge; (c) μ_s < floorWide |
| 2.15 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) |
| 2.15 | RestrictionSpacesOfStationsPartII §3.15 | yes, open head | yes | LensPage (1), (3)–(6), (10), (11) |
| 2.15 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6) |
| 2.15 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | (a) mesh parameters; (b) Rooted (1)–(10) for plain plates; (d) spans and amount |
| 2.15 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | (a)–(c) leakage rules |
| 2.15 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (b) images and preimages, (c) rank–nullity on a subobject, (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.15 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, accepted design on the board | yes | Preliminaries (ver₂(1) = id, tray at 0, Seat 0); (c) freeness and images; (d) restrictions, short vertical actions |
| 2.15 | RestrictionToSynchronizedIntervalsPartV 2.10 | yes, accepted design on the board | yes | (a) tight intervals, (b) tightening, (c)–(d) reeds, resY of knots |
| 2.16 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | live, widths, wide; (b) comparisons of bar, slotCap, floorWide, ledge; (c) μ_s < floorWide |
| 2.16 | RestrictionSpacesOfStationsPartII §1.6 | yes, open head | yes | modes, twist, flag, valid; (b) twists keep the shape, load additive |
| 2.16 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head | yes | FlightPage (1)–(11); sepBill is defined here |
| 2.16 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) |
| 2.16 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head | yes | (a)–(f): FliesV for OK matrices, Sub rules, the bound on sepBill, gapBill, Sub at the gap bill |
| 2.16 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6) |
| 2.16 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | (a) mesh parameters; (b) Rooted (1)–(10) for plain plates; (d) spans and amount |
| 2.16 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, accepted design on the board | yes | Preliminaries (ver₂(1) = id, tray at 0, Seat 0); (c) freeness and images; (d) restrictions, short vertical actions |
| 2.16 | RestrictionToSynchronizedIntervalsPartV 2.10 | yes, accepted design on the board | yes | (a) tight intervals, (b) tightening, (c)–(d) reeds, resY of knots |
| 2.17 | RestrictionSpacesOfStations §2.8 | yes, open head | yes | rolls; (c)–(e) as used (ρ_t = id for t ≤ 0) |
| 2.17 | RestrictionSpacesOfStations §2.9 | yes, open head | yes | (a) free bars, Ker_t = Im_(B−t), leak(U, Im_t) = min(t⁺, B)·m; (c) Nakayama |
| 2.17 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head | yes | Seat, Mounts; TrayPage (1), (2), (4), (6), (9), (12) |
| 2.17 | RestrictionSpacesOfStationsPartII §5.20 | yes, open head | yes | (a) drips; mounts carry drips; lifting through a mount |
| 2.17 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6) |
| 2.17 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | (a) mesh parameters; (b) Rooted (1)–(10) for plain plates; (d) spans and amount |
| 2.17 | HyperfiniteLengthCategoriesPartIII 2.7 | yes, accepted design on the board | yes | (b) equality from dimension, (c) rank–nullity; modularity |
| 2.17 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (c) dim, D, equality from dimension; (d) hulls |
| 2.17 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | (a) subobjects as objects, quotients; (b) the comparison of leakages |
| 2.17 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, accepted design on the board | yes | Preliminaries (ver₂(1) = id, tray at 0, Seat 0); (c) freeness and images; (d) restrictions, short vertical actions |

## Not verifiable

- The five suppliers HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII, RestrictionToSynchronizedIntervalsPartIV and RestrictionToSynchronizedIntervalsPartV have no package and no pull request; their citations were checked against their accepted designs, whose section ids may still move when they are packaged.
- The seeded count of the Check of 2.17 (300 endomorphisms, 51600 cases) and the random runs of the Check of 1.8 (λ ≤ 3, κ ≤ 3) depend on seeds the README does not give; I checked the identities behind them by hand and the case count 86 × 2 × 300, not the runs.
- "The route's u and a − u are units for each of the 45 residues" (Check of 1.4) depends on the exponents i < j chosen; the route proves it for every choice, and I did not rerun the 45 cases.
- Nothing was built: the formal library was read as text, as the README says of itself; that its files compile is the collection's claim.
- The supplier clauses I did not open one by one are those that a route cites only for a standard closure rule inside a section I did open (for example the single comparisons of RestrictionSpacesOfStationsPartII §1.1(b)); I read the clause list and checked that the comparison follows from it, not each derivation.

## Questions for the author

- None.

## Beyond the filed text

Not applicable to a review; the package's report lists what it adds (1.4(a′) with Vas90, the form for every air, the witnesses and Checks, the contracts, the Lean file), and each of these was reviewed above.

## Source issues

- none

Source independence: 40 passages compared with 4 sources (the 30 doc comments of the 21 library files against the titles and statements of the 17 sections, the statement and proof of `winddown` against the route of 1.6(b), 5 passages of OAI26TSF at lines 22096, 22561, 22605–22608, 23382–23383 and 23435, 3 of OAI26BSD at lines 4246, 5046 and 5068, and Vas90 lines 74–79), none shared, the longest run in common being 4 words (OAI26TSF line 22606), apart from the library's own names of results ("suffix saturation", "local covariance", "tiling"); largest share OAI26lib, 17 of 30 locators; contents compared with the file list of OAI26lib: the 17 sections follow its 21 files, several files to one section in 1.8, 1.9 and 2.15, one file over two sections in 1.4–1.5 and three files from another directory, in an order that the Needs lines force (1.4 → 1.5 → 1.6 → 1.7 → 1.9 → 1.11 → 2.16 → 2.17, 1.3 → 1.6, 1.8 → 1.9, 1.10 → 1.11, 2.12 → 2.14 → 2.15, 2.13 → 2.15) except for the places of 1.2 and 1.10, and which the filed text fixes section by section: reported to the human reviewers, no finding.

Research link: The layers are the formal library's form of the proof of Theorem 16.13 "Slicing" of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, §16.4, used through Parts VII and VIII for that collection's statements on elliptic L-functions; 1.4(a′) is the commutative case of a criterion in Vaserstein (1990). Rests on the README's comparison section and both texts as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: openai/math carries the five headlines (21 files opened, unrefereed). Field: mathematics (number theory). 1.4(a′): Compositio Mathematica 74 (1990), read on Numdam.

## For the human reviewers

- **Licence.** `exists_isUnit_add_eq_of_finite` of `packages/RestrictionToSynchronizedIntervalsPartVI/Suggested.lean` states the theorem `two_units` of openai/math, `lean/OAI/NumberTheory/RankCircuits/SQ/Units.lean` (Apache-2.0), under another name, with `IsUnit` for units.
- **Licence.** The 17 sections correspond to the 21 files of the formal library OAI26lib in dependency order, as the filed text of board issue 42332 specifies section by section.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "bece377f77dcb7545fedc542172c7f5b6c7817a4", "job": "RT-RestrictionToSynchronizedIntervalsPartVI~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->

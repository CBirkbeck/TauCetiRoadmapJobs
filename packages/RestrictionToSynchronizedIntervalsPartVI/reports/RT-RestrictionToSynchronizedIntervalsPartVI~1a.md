<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47575#issuecomment-8115047708 -->
Red team round 1 pass a (claude) of bece377

Verdict: accepted

**Source independence:** 12 passages compared with 4 sources (OAI26TSF, OAI26BSD, OAI26lib, Vas90), none shared beyond a six-word section title; largest share OAI26lib, 17 of 33 locators; contents compared with OAI26lib (a file tree, no table of contents) and with OAI26TSF §16.4.1–16.4.5: independent. The 17 sections correspond to the library's files as the filed text numbers them; the two layers and their scope are the roadmap's own, and the order inside each layer is forced by the needs lines (1.5 ← 1.4; 1.6 ← 1.1, 1.3, 1.5; 1.7 ← 1.6; 1.9 ← 1.7, 1.8; 1.11 ← 1.9, 1.10; 2.14 ← 2.12; 2.15 ← 2.13, 2.14; 2.16 ← 2.12, 2.13; 2.17 ← 2.16).

**Research link:** Layers 1 and 2 are the stability and length statements behind Theorem 16.13 "Slicing" of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, §16.4, which the collection's formal proofs on zeros and ranks of elliptic curves over ℚ apply; 1.4(a′) is the commutative case of Vaserstein (1990). Rests on the README and OAI26TSF §16.4.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): the published-mathematics test fails for the binding headlines and suffix saturation, carried only by the unrefereed OpenAI collection (openai/math at 25d68c0, files opened); 1.4(a′) is in Compositio Math. 74 (1990), read on Numdam. Field: mathematics. No cited author matches the pull request's author. Fit: far above Mathlib.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Every statement, route, Check and convention witness was recomputed or read against its supplier, the three source texts and the 21 cited files of the formal library; all nine computed counts in the Checks reproduce exactly. Two small corrections and two format notes, none blocking.

Source independence: 12 passages compared with 4 sources (OAI26TSF, OAI26BSD, OAI26lib, Vas90), none shared beyond a six-word section title; largest share OAI26lib, 17 of 33 locators; contents compared with OAI26lib (a file tree, no table of contents) and with OAI26TSF §16.4.1–16.4.5: independent. The 17 sections correspond to the library's files as the filed text numbers them; the two layers and their scope are the roadmap's own, and the order inside each layer is forced by the needs lines (1.5 ← 1.4; 1.6 ← 1.1, 1.3, 1.5; 1.7 ← 1.6; 1.9 ← 1.7, 1.8; 1.11 ← 1.9, 1.10; 2.14 ← 2.12; 2.15 ← 2.13, 2.14; 2.16 ← 2.12, 2.13; 2.17 ← 2.16).

Research link: Layers 1 and 2 are the stability and length statements behind Theorem 16.13 "Slicing" of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, §16.4, which the collection's formal proofs on zeros and ranks of elliptic curves over ℚ apply; 1.4(a′) is the commutative case of Vaserstein (1990). Rests on the README and OAI26TSF §16.4.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): the published-mathematics test fails for the binding headlines and suffix saturation, carried only by the unrefereed OpenAI collection (openai/math at 25d68c0, files opened); 1.4(a′) is in Compositio Math. 74 (1990), read on Numdam. Field: mathematics. No cited author matches the pull request's author. Fit: far above Mathlib.

## C01 — The route of 1.11 cites the definition of load for its additivity, which the supplier states in another section

A reader who opens RestrictionSpacesOfStationsPartII §1.2(a) to find "load is additive" finds only the definition load(e) = e/n. In the Seat step of the route of 1.11 (line 369) the citation reads "load is additive (RestrictionSpacesOfStationsPartII §1.2(a))"; at the supplier's open head, additivity is stated in §1.6(b) ("load(0) = 0 and load is additive"), and the filed text (board issue 42332, §11, route) cites that place, as "RSS-II §6(b)". Write §1.6(b) there. The needs line of 1.11 already lists §1.6, so nothing else changes.

## C02 — The Check of 1.6 presents finite-dimensional vector spaces as a setting of the winding-down statement, which they are not

The Check (line 245) says "In finite-dimensional vector spaces (HyperfiniteLengthCategoriesPartIII §2.22(c)) take …" and then uses φ : i ↦ g^i, k = 2 and a family f(i). In §2.22 of that design an algebraic length category "has no laws and no legality … and no index types", so there is no ℕˢ, no legal family and no G-moderate k in that model: the example tests the algebra of 1.6(b) with ℕ in place of ℕˢ, and is not an instance of the statement. The computation itself is right (g² = 0, f(0)(U) = K·e₂ ⊄ K·e₁ = V, g(V) = K·e₂ ⊄ V; recomputed). The Check of 2.12 already says this of its own model ("they test the formulas at integer times and are not instances of the statement"); one such clause here would do, for example "with ℕ in place of ℕˢ; a test of the algebra, not an instance".

## N01 — Two family suppliers written without a section sign are open pull requests now

The Conventions (line 35) write seven suppliers on the needs lines as `Name 2.6`. RestrictionToSynchronizedIntervals and RestrictionToSynchronizedIntervalsPartIII have open roadmap pull requests (heads 25ea784 and 538a9fc), so at the port their citations (2.14: 4.11; 1.9: 1.2) can be tried in the signed form `Name §4.11`; the other five are still board designs.

## N02 — Two needs lines leave the leakage calculus to the sections they cite

The routes of 1.9(b) and 2.16(d) use the leakage D and "D = 0 exactly when ≤" (HyperfiniteLengthCategoriesPartIII §§3.9 and 3.14), which their needs lines reach only through 1.6 and 2.12. Listing them directly would match the other sections.

## Questions for the author

- none

## Verified sound

**Suggested.lean, declaration by declaration** (2 declarations read, with their elaborated types as recorded for this head; no Lean was run in this pass).

| declaration | context | README | instances and values | result |
| --- | --- | --- | --- | --- |
| `exists_isUnit_add_eq_of_semilocal` | no section variables; `(R : Type*) [CommRing R] [Finite (MaximalSpectrum R)]`, `hres : ∀ m, Nat.card (R ⧸ m.asIdeal) ≠ 2`, `a : R` | 1.4(a′) | zero ring: `MaximalSpectrum` empty, `hres` vacuous, 0 = 0 + 0 with 0 a unit; infinite residue field: `Nat.card` = 0 ≠ 2, covered; 𝔽₂: `Nat.card` = 2, excluded (1 ≠ u + v with u = v = 1); 𝔽₄: 0 = 1 + 1, 1 = ω + ω², ω = 1 + ω²; ℤ/3 × ℤ/5 × ℤ/9: all 135 elements; 𝔽₃[X]: `Finite (MaximalSpectrum)` fails and X is not a sum of two constants | true as typed, at the README's generality |
| `exists_isUnit_add_eq_of_finite` | `(R : Type*) [CommRing R] [Finite R]`, `h2 : IsUnit (2 : R)`, `a : R` | 1.4(a) | ℤ/N, N < 80: every element is a sum of two units exactly for odd N (recomputed, N = 1 included); ℤ/4: sums of units are {0, 2}; the route's u = 2(a − 1)^(j−i) − 1 and a − u are units for all 45 residues of ℤ/45 | true as typed; not one tactic from (a′) (it needs the Artinian instance and the cardinality step), the filed statement |

Not statable, as the module docstring says: 1.9(d), 1.11(d), 2.15(e), 2.16(d), 2.12(b); none of plates, airs, length categories at a scale or rolling actions exists in the pinned Mathlib or Tau Ceti (searched by object). Imports are three Mathlib modules that exist at the pin; no `set_option`, no `lemma`, no sorry'd data. No padding found.

**The adversarial pass** (17 sections and 1.4(a′) read in full; 33 Checks and 5 convention witnesses evaluated).

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, sign of the graph defect | X = Y = Z = ℤ/3, identities | kernel of v − u is the diagonal ∋ (1, 1); of v + u the antidiagonal, 1 + 1 = 2 ≠ 0 | holds | none |
| 1.1(a) | x = 0; x injective; U × V | 0 = 0; dim U = dim U; image {y(v) − f(x(u))} = f(x(U)) ⊔ y(V) | holds | none |
| 1.1(c), (d) | A = 0; x = y = 0 | fly₂(atPrime 0) = 0 from 0 = 0 + 0 and FlightPage (1); image ⊥ against dim mass(U)·res μ_s > 0 | holds; the wide y is needed | none |
| 1.1(d) dimensions | zone T₂ = red₂(zone T) | dim T₂ − dim red₂(zone(T ⊓ ker)) = 2B·dim rel(T) = 2B·mass(U)·res μ_s = dim K₂(U) | holds | none |
| 1.3(a) | FlightPage (7), (9), (4), (11) | shapes 0 ≤ 1, shifts 0 ≤ 0; canon → sep → twist(sep, sepBill) → canon | holds | none |
| 1.3(c), (d) | e = 0; e = k·n with bar³ ≤ k ≤ bar³ + 1 | fare(p, 0) = 0 < bar², wind₂(0) = id; fare(p, k·n) = k·log p ≥ bar³/2 ≥ bar² for bar ≥ 2; bar² − slotCap(log p + bar) ≥ bar²/2 | holds | none |
| 1.4(b), (c) | K = ℚ, N = 10, a = 37; ℤ × ℤ | b = 7, log 7 ≤ log 10; quotient by ℤ × 0 is ℤ, infinite | holds; the domain is needed | none |
| 1.5 | A = 0; the four terms of peelCost | Peels(p, e, 0, 0) with C = F = 0; log\|L\|ₕ/n + fieldCost/n + log p + load(e)·log p, each ≥ 0 | holds | none |
| 1.6(a), (b) | K² with g(e₁) = e₂, g(e₂) = 0, k = 2 | f(0)(U) = K·e₂ ⊄ K·e₁ when g(V) ⊄ V; with g(V) ≤ V, φ(i)f(i)(U) ≤ φ(i+1)f(i+1)(U) ⊔ V telescopes to D(⊥, V) = 0 | holds | C02 |
| 1.6(c) | the digit identity | fly₂(atPrime C + vertical(powMat n)·atPrime A_(i+1)) = t + wind₂(n)∘branch₂(A_(i+1)); load(sepBill) ≤ 2(s.t + 1/n)(diff(p)/log p + 1) | holds | none |
| 1.7 | i = 0, 1; i = p^(k·n) | count₂(0) = 0, count₂(1) = id; count₂(p^(k·n)) = wind₂(k·n) = 0, not injective, p^(k·n) not G-moderate | holds; moderation is needed | none |
| 1.8(a) | λ = 1, κ = 2, two points; κ = 0; λ = 0; Card(2, 3) | children x₁ and x₁ + (x₂ − x₁) = x₂; root has no child to supply; \|W\| = 1 constant; 13 ≤ 27 | holds | none |
| 1.8(c) | I = {i₀, i₁}, J = [1] | step 0·1 ≤ 0 holds, f(i₀) = 1 > 0, ω(i₀) + 1 = 2 > 1; in general (ω + 1)(N − 1) ≤ Nω forces N ≤ ω + 1 | holds; the bound on \|J\| is needed | none |
| 1.8(d) | the exponent chain | Slack_3^(Slack_4) < exp(Slack_3²) < exp(Slack_2) = Cloud_2; Slack_3 − Slack_4 − 2 ≥ 1 | holds | none |
| 1.9(a), (c), (d) | K = ℚ, p = 3, x = 1/2, e = 1 | 1/2 = 2 + 3·(−1/2), \|−1/2\|₃ = 1; 1/2 = 1 + 3·(−1/6), \|−1/6\|₃ = 3 | holds | none |
| 1.10(d) | e = 0; sign | range = Y, dim B·unit·res μ_s; cost(twist(m, e)) = cost(m) − unit·res(fare·ν_s) gives B·unit·res μ_s − unit·res(fare·ν_s) | holds | none |
| 1.11 | e = 0 in (c); m′ = m in (d) | verY(m, m, 1) = id; gapBill(m, m) = step(p, toll) ≥ 0, sepBill = 2·ord(s)·⌈diff(p)/log p⌉ | holds | C01 |
| 2.12(a), (b) | (ℤ/4)², all 256 endomorphisms; c = β | 526 pairs (f, c), 0 failures; preimage 5156, tiling 22196, saturation at c < 2 2340, 0 failures; at c = 2, 252 of 2816 fail | holds; c < β is needed | none |
| 2.13(a) | a line; 𝔽₂³; (ℤ/4)² at δ = 0, 1, 2 | 1 against 0; 8641 quadruples hold, 3214 of the other 8255 fail; 621 rolled cases hold | holds; V ⊓ Q ≤ R is needed | none |
| 2.13(d) | U = ⊥; U = largest cut | 0 = 0·k; D(⊤, E) = unit·k | holds | none |
| 2.14(a) | U = ⟨(1, 2)⟩, P second projection; all idempotents | P(U) = ⟨(0, 2)⟩ ⊄ U, 2·P(U) = 0; 112 pairs with P(U) ≤ U hold | holds | none |
| 2.14(d) | masses | x·share = (s.t + t.t)·ℓ_s = μ_s + μ_t | holds | none |
| 2.15(c), (d) | f = (γ − C)x; the product identity | linear slack fails the conclusion; (t.t − δ)(log p/t.b)·δ·ℓ_t = δ·log p·μ_t/t.b − δ²·ℓ_t·log p/t.b | holds | none |
| 2.15(e) | largest cut | dim Lens = unit·res(s.t·ν_t·log p), LensPage (3) | holds | none |
| 2.16(a) | f = id, g = 2, h = 0 on (ℤ/4)²; all triples | 1 ≠ 0 without Im_(β/2)(Y) ≤ range h; 194832 cases hold | holds | none |
| 2.16(d) | e = 0; largest cut | 0 = 0; dim Y − rank powY = unit·res(fare·ν_s), which is 1.10(d) | holds | none |
| 2.17 | e = 0; the case count | both sides 0; 86 pairs (U, L) × 2 times × 300 maps = 51600 | holds | none |

**Sources** (read in legal copies: Numdam for Vas90, the public repository openai/math at 25d68c0 for the other three). Vas90, Introduction, p. 158 (Vas90 lines 74–79; printed page read from line 61): the two conditions stand in the list of equivalents for semilocal rings, as 1.4(a′) says. OAI26TSF: Theorem 16.13 on p. 443, §16.4 from p. 451, §16.4.2 on pp. 451–452, §16.4.3 on pp. 452–453 with the unramified lift on p. 453, §16.4.4 from p. 453, §16.4.5 on p. 455, Theorem 17.15 and §17.3.2 on p. 467, the grid replacement on pp. 468–469, §18 from p. 476; printed page numbers agree with the running heads. OAI26BSD: §3.7 from p. 86, Theorem 3.80 on p. 102, §3.7.5 from p. 103. OAI26lib: all 21 cited files opened; signatures of every declaration read in 13 of them (Toll, Global, Sky, Spread, Joint, Layer, Slope, Glaze, Ratio, CropGap, TreeZero, Units, BarSaturation) and found to state what the README states, hypothesis by hypothesis; the cited names found in the other 8; none of the 21 contains `sorry` or an axiom; Units.lean has no counterpart of 1.4(a′). 13 manuscript and Vas90 locators and 17 library locator lines verified.

**Mathlib at the pin.** All nine cited declarations and the instance `Finite (MaximalSpectrum R)` for Artinian rings exist in the files the contracts name; `Ideal.finiteQuotientOfFreeOfNeBot` carries `[IsDomain S]`, as the README says. Mathlib has ℂ_p (`Mathlib/NumberTheory/Padics/Complex.lean`). Neither Mathlib nor Tau Ceti has a sum-of-two-units statement.

**Ownership.** No roadmap on main, open pull request or board package states 1.4(a′), winding down, the tree bound or suffix saturation (searched by object). RestrictionToSynchronizedIntervalsPartVII's design restates what it uses of this part in its §§0.27 and 0.28, each of which says it belongs here, as this README's consumer paragraph reports; that roadmap is later in the merge order and cites this one when it is packaged. Nothing is declared in `Suggested.lean` under a name another roadmap has. `additions.json` is empty and the plan declares no supplier statement; the pull request changes only the package folder.

**Policy.** No pull-request number, process word, machine path, `lemma` or `set_option` in the README or the Lean file; every section has a Locator line and a needs line.

**Dependency check.**

    depcheck: 172 roadmaps, 1003 edges, 0 problem(s)

**Section check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
    sections: 0 finding(s) against 14f43417fd09 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Supplier citations** (180 citations on the needs lines, 59 distinct sections, each opened at the place named in the third column and compared with the clauses the route uses).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.6 | yes, accepted design on the board | yes | zones and their order |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.7 | yes, accepted design on the board | yes | D = 0 iff ≤; equality from dimension; modularity |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | (a) monotonicity, (b) chain rules, (c) products |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (c) U ≤ V with dim V ≤ dim U gives U = V; D(U, V) = dim(U ⊔ V) − dim V; (d) hulls |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (b) image/preimage identities, (c) rank–nullity on every subobject, (d) D(f(U), V) = D(U, f⁻¹V) |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | (a) injective/surjective criteria by dimension, (c) isomorphisms preserve ≤ |
| 1.1 | RestrictionSpacesOfStations 5.17 | yes, open head cbeab32 | yes | (a) red_p(U) free of length D and mass dim U; reductions carry arrows |
| 1.1 | RestrictionSpacesOfStations 5.18 | yes, open head cbeab32 | yes | (c) reduction of a product |
| 1.1 | RestrictionSpacesOfStationsPartII 1.1 | yes, open head c369113 | yes | live, width, wide; (b) 1 ≺_v(basic) bar, 1 ≺_v(d) bar, u < d; (c) μ_s < floorWide, 0 is a width |
| 1.1 | RestrictionSpacesOfStationsPartII 3.13 | yes, open head c369113 | yes | MM as the zone of (ev × ev)⁻¹(graph br) |
| 1.1 | RestrictionSpacesOfStationsPartII 5.19 | yes, open head c369113 | yes | (c) air of plain plates, AirPage (2)–(9) |
| 1.1 | RestrictionSpacesOfStationsPartIII 1.4 | yes, open head cd41dea | yes | (a) br(s, 0) = 0, ver(s, 1) = id |
| 1.1 | RestrictionSpacesOfStationsPartIII 2.10 | yes, open head cd41dea | yes | restrict, mass, Sync (1)–(6) |
| 1.1 | RestrictionSpacesOfStationsPartIII 2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10); (d) spans, amount |
| 1.1 | RestrictionToSynchronizedIntervalsPartIV 3.7 | yes, accepted design on the board | yes | (a) membership of pins in MM; (b) MM at the zero family |
| 1.1 | RestrictionToSynchronizedIntervalsPartV 2.7 | yes, accepted design on the board | yes | restrict has zone U ⊓ v(x) for plain sheets; onDouble; (a) freeness of bind₂, bind; ev(restrict(U, x)) = restrict(U, μ_s) |
| 1.1 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, accepted design on the board | yes | ver₂(1) = id, tray at 0, Seat 0; (c) freeness and ey₂(bind₂) = knot₂ for wide x; (d) res₂, short vertical actions, drip at any Seat |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (c) U ≤ V with dim V ≤ dim U gives U = V; D(U, V) = dim(U ⊔ V) − dim V; (d) hulls |
| 1.2 | RestrictionSpacesOfStations 5.17 | yes, open head cbeab32 | yes | (a) red_p(U) free of length D and mass dim U; reductions carry arrows |
| 1.2 | RestrictionSpacesOfStationsPartII 1.2 | yes, open head c369113 | yes | fare = e·log p/n, load = e/n, powMat(p, e) = scalar(p^e); (b) OkLocal, CheapB, Pass; (c) price ≤ ht, natMat, powMat laws. Additivity of load is stated at §1.6(b), not here (C01) |
| 1.2 | RestrictionSpacesOfStationsPartII 3.8 | yes, open head c369113 | yes | SectionPage (2) dim V(x) = unit·res x |
| 1.2 | RestrictionSpacesOfStationsPartII 3.9 | yes, open head c369113 | yes | ColdPage (5), (7) |
| 1.2 | RestrictionSpacesOfStationsPartII 3.12 | yes, open head c369113 | yes | Seat, Mounts; TrayPage (1), (2), (4), (6), (9), (12) |
| 1.2 | RestrictionSpacesOfStationsPartII 3.13 | yes, open head c369113 | yes | MM as the zone of (ev × ev)⁻¹(graph br) |
| 1.2 | RestrictionSpacesOfStationsPartIII 1.3 | yes, open head cd41dea | yes | (a) section maps act as the track on views; (e) injectivity for natMat(m) |
| 1.2 | RestrictionSpacesOfStationsPartIII 1.4 | yes, open head cd41dea | yes | (a) br(s, 0) = 0, ver(s, 1) = id |
| 1.2 | RestrictionToSynchronizedIntervalsPartIV 3.7 | yes, accepted design on the board | yes | (a) membership of pins in MM; (b) MM at the zero family |
| 1.3 | RestrictionSpacesOfStations 1.5 | yes, open head cbeab32 | yes | home, dg ≥ 1, kitCost ≥ 0, rd; (b) log p ≥ 1/2 |
| 1.3 | RestrictionSpacesOfStations 1.7 | yes, open head cbeab32 | yes | (c) 1 ≺_v(u) bar, log p moderate at u, n > 0, |L|ₕ ≥ 1; (d) the fits |
| 1.3 | RestrictionSpacesOfStations 2.8 | yes, open head cbeab32 | yes | ρ_t = id for t ≤ 0; (c) leak(ρ_t U, ρ_t V) ≤ leak(U, V); (d); (e) f(Im_t X) = ρ_t(range f) |
| 1.3 | RestrictionSpacesOfStations 2.9 | yes, open head cbeab32 | yes | (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U, leak(U, Im_t) = min(t⁺, B)·m; (c) Nakayama |
| 1.3 | RestrictionSpacesOfStationsPartII 1.1 | yes, open head c369113 | yes | live, width, wide; (b) 1 ≺_v(basic) bar, 1 ≺_v(d) bar, u < d; (c) μ_s < floorWide, 0 is a width |
| 1.3 | RestrictionSpacesOfStationsPartII 1.2 | yes, open head c369113 | yes | fare = e·log p/n, load = e/n, powMat(p, e) = scalar(p^e); (b) OkLocal, CheapB, Pass; (c) price ≤ ht, natMat, powMat laws. Additivity of load is stated at §1.6(b), not here (C01) |
| 1.3 | RestrictionSpacesOfStationsPartII 1.4 | yes, open head c369113 | yes | motors; bar moderate |
| 1.3 | RestrictionSpacesOfStationsPartII 3.10 | yes, open head c369113 | yes | FlightPage (1)–(11) as used: (4), (5), (6), (7), (8), (9), (10), (11); sepBill |
| 1.3 | RestrictionSpacesOfStationsPartII 3.11 | yes, open head c369113 | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) with the hypotheses the routes meet |
| 1.3 | RestrictionSpacesOfStationsPartII 3.12 | yes, open head c369113 | yes | Seat, Mounts; TrayPage (1), (2), (4), (6), (9), (12) |
| 1.3 | RestrictionSpacesOfStationsPartII 5.19 | yes, open head c369113 | yes | (c) air of plain plates, AirPage (2)–(9) |
| 1.3 | RestrictionSpacesOfStationsPartIII 1.2 | yes, open head cd41dea | yes | (a) OkB gives OkLocal(atPrime); vertical(p, powMat) central; (d) diff(p) ≤ rd, moderate at u |
| 1.3 | RestrictionSpacesOfStationsPartIII 1.6 | yes, open head cd41dea | yes | (a) OK/IntegralAt give FliesV, Sub composes; (b); (c); (d) bound on fare(p, sepBill); (e) gapBill ≥ 0, d-moderate load; (f) Sub(twist(m, gapBill(m, m′)), m′) |
| 1.3 | RestrictionSpacesOfStationsPartIII 2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10); (d) spans, amount |
| 1.3 | RestrictionToSynchronizedIntervalsPartV 1.4 | yes, accepted design on the board | yes | (c) crop form: dim g(drip(π, U)) = dim ρ_B(f(U)) |
| 1.3 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, accepted design on the board | yes | ver₂(1) = id, tray at 0, Seat 0; (c) freeness and ey₂(bind₂) = knot₂ for wide x; (d) res₂, short vertical actions, drip at any Seat |
| 1.4 | RestrictionSpacesOfStations 1.1 | yes, open head cbeab32 | yes | logHouse = log⁺ of the house, (a) logHouse(x) ≤ r iff r ≥ 0 and |σx| ≤ e^r; rowHt |
| 1.4 | RestrictionSpacesOfStations 1.4 | yes, open head cbeab32 | yes | kit = ℤ-basis of O_K indexed by Arch K with cost ≥ 0; (a) |c_τ| ≤ B gives |σx| ≤ n_K e^cost B; Check: kit (1) of ℚ, cost 0 |
| 1.5 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer and the quotation |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | the relations ≼, ≺, ≤ₐ, =ₐ and their laws |
| 1.5 | RestrictionSpacesOfStations 1.1 | yes, open head cbeab32 | yes | logHouse = log⁺ of the house, (a) logHouse(x) ≤ r iff r ≥ 0 and |σx| ≤ e^r; rowHt |
| 1.5 | RestrictionSpacesOfStations 1.5 | yes, open head cbeab32 | yes | home, dg ≥ 1, kitCost ≥ 0, rd; (b) log p ≥ 1/2 |
| 1.5 | RestrictionSpacesOfStations 1.7 | yes, open head cbeab32 | yes | (c) 1 ≺_v(u) bar, log p moderate at u, n > 0, |L|ₕ ≥ 1; (d) the fits |
| 1.5 | RestrictionSpacesOfStationsPartII 1.1 | yes, open head c369113 | yes | live, width, wide; (b) 1 ≺_v(basic) bar, 1 ≺_v(d) bar, u < d; (c) μ_s < floorWide, 0 is a width |
| 1.5 | RestrictionSpacesOfStationsPartII 1.2 | yes, open head c369113 | yes | fare = e·log p/n, load = e/n, powMat(p, e) = scalar(p^e); (b) OkLocal, CheapB, Pass; (c) price ≤ ht, natMat, powMat laws. Additivity of load is stated at §1.6(b), not here (C01) |
| 1.5 | RestrictionSpacesOfStationsPartIII 2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10); (d) spans, amount |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes | (e) monotone legal families on [0, n], n moderate, both directions |
| 1.6 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | (a) monotonicity, (b) chain rules, (c) products |
| 1.6 | HyperfiniteLengthCategoriesPartIII 2.22 | yes, accepted design on the board | yes | (c) finite-dimensional vector spaces; used by the Check of 1.6 only (see C02) |
| 1.6 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | (a) subobjects as objects, quotients; (b) D on subobjects, D(f(U), f(V)) ≤ D(U, V) |
| 1.6 | RestrictionSpacesOfStations 1.5 | yes, open head cbeab32 | yes | home, dg ≥ 1, kitCost ≥ 0, rd; (b) log p ≥ 1/2 |
| 1.6 | RestrictionSpacesOfStationsPartII 1.2 | yes, open head c369113 | yes | fare = e·log p/n, load = e/n, powMat(p, e) = scalar(p^e); (b) OkLocal, CheapB, Pass; (c) price ≤ ht, natMat, powMat laws. Additivity of load is stated at §1.6(b), not here (C01) |
| 1.6 | RestrictionSpacesOfStationsPartII 3.10 | yes, open head c369113 | yes | FlightPage (1)–(11) as used: (4), (5), (6), (7), (8), (9), (10), (11); sepBill |
| 1.6 | RestrictionSpacesOfStationsPartII 5.19 | yes, open head c369113 | yes | (c) air of plain plates, AirPage (2)–(9) |
| 1.6 | RestrictionSpacesOfStationsPartIII 1.2 | yes, open head cd41dea | yes | (a) OkB gives OkLocal(atPrime); vertical(p, powMat) central; (d) diff(p) ≤ rd, moderate at u |
| 1.6 | RestrictionSpacesOfStationsPartIII 1.6 | yes, open head cd41dea | yes | (a) OK/IntegralAt give FliesV, Sub composes; (b); (c); (d) bound on fare(p, sepBill); (e) gapBill ≥ 0, d-moderate load; (f) Sub(twist(m, gapBill(m, m′)), m′) |
| 1.6 | RestrictionSpacesOfStationsPartIII 2.10 | yes, open head cd41dea | yes | restrict, mass, Sync (1)–(6) |
| 1.6 | RestrictionSpacesOfStationsPartIII 2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10); (d) spans, amount |
| 1.6 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, accepted design on the board | yes | ver₂(1) = id, tray at 0, Seat 0; (c) freeness and ey₂(bind₂) = knot₂ for wide x; (d) res₂, short vertical actions, drip at any Seat |
| 1.7 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes | (e) monotone legal families on [0, n], n moderate, both directions |
| 1.7 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | (a) injective/surjective criteria by dimension, (c) isomorphisms preserve ≤ |
| 1.7 | RestrictionSpacesOfStationsPartII 1.2 | yes, open head c369113 | yes | fare = e·log p/n, load = e/n, powMat(p, e) = scalar(p^e); (b) OkLocal, CheapB, Pass; (c) price ≤ ht, natMat, powMat laws. Additivity of load is stated at §1.6(b), not here (C01) |
| 1.7 | RestrictionSpacesOfStationsPartII 3.10 | yes, open head c369113 | yes | FlightPage (1)–(11) as used: (4), (5), (6), (7), (8), (9), (10), (11); sepBill |
| 1.7 | RestrictionSpacesOfStationsPartII 3.12 | yes, open head c369113 | yes | Seat, Mounts; TrayPage (1), (2), (4), (6), (9), (12) |
| 1.7 | RestrictionSpacesOfStationsPartII 5.19 | yes, open head c369113 | yes | (c) air of plain plates, AirPage (2)–(9) |
| 1.7 | RestrictionSpacesOfStationsPartIII 1.3 | yes, open head cd41dea | yes | (a) section maps act as the track on views; (e) injectivity for natMat(m) |
| 1.7 | RestrictionSpacesOfStationsPartIII 1.6 | yes, open head cd41dea | yes | (a) OK/IntegralAt give FliesV, Sub composes; (b); (c); (d) bound on fare(p, sepBill); (e) gapBill ≥ 0, d-moderate load; (f) Sub(twist(m, gapBill(m, m′)), m′) |
| 1.7 | RestrictionSpacesOfStationsPartIII 2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10); (d) spans, amount |
| 1.8 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer and the quotation |
| 1.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | the relations ≼, ≺, ≤ₐ, =ₐ and their laws |
| 1.8 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | horizon, scales, v(of x) ~ x (b), moderate/tiny (d), testable iff |I|ₕ ≼_H 1 (e) |
| 1.8 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | R_G, val, res; x ≠ y gives a non-tiny difference |
| 1.8 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted design on the board | yes | small types (d) |
| 1.8 | HyperfiniteLengthCategoriesPartII 3.8 | yes, accepted design on the board | yes | (e) a legal family on a nonempty testable type attains its maximum |
| 1.8 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | residue sums over small types |
| 1.8 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes | (a) log 2 ≥ 1/2; (d) Slack_i, 1 ≺_(Slack_j) Slack_i for i < j, Cloud_i below the horizon for i > 0; (e) Ej_0 = Q_K ≤ Ej_j |
| 1.8 | RestrictionSpacesOfStations 1.5 | yes, open head cbeab32 | yes | home, dg ≥ 1, kitCost ≥ 0, rd; (b) log p ≥ 1/2 |
| 1.8 | RestrictionSpacesOfStations 1.7 | yes, open head cbeab32 | yes | (c) 1 ≺_v(u) bar, log p moderate at u, n > 0, |L|ₕ ≥ 1; (d) the fits |
| 1.8 | RestrictionSpacesOfStationsPartII 1.2 | yes, open head c369113 | yes | fare = e·log p/n, load = e/n, powMat(p, e) = scalar(p^e); (b) OkLocal, CheapB, Pass; (c) price ≤ ht, natMat, powMat laws. Additivity of load is stated at §1.6(b), not here (C01) |
| 1.8 | RestrictionSpacesOfStationsPartIII 2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10); (d) spans, amount |
| 1.9 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer and the quotation |
| 1.9 | PressureLawsAndTaggedPacketsPartIII 3.6 | yes, open head 2c122f3 | yes | (c), second sentence: integral approximation with radii r_w, as the contract quotes it |
| 1.9 | RestrictionSpacesOfStationsPartII 3.10 | yes, open head c369113 | yes | FlightPage (1)–(11) as used: (4), (5), (6), (7), (8), (9), (10), (11); sepBill |
| 1.9 | RestrictionSpacesOfStationsPartII 5.19 | yes, open head c369113 | yes | (c) air of plain plates, AirPage (2)–(9) |
| 1.9 | RestrictionSpacesOfStationsPartIII 1.2 | yes, open head cd41dea | yes | (a) OkB gives OkLocal(atPrime); vertical(p, powMat) central; (d) diff(p) ≤ rd, moderate at u |
| 1.9 | RestrictionSpacesOfStationsPartIII 1.6 | yes, open head cd41dea | yes | (a) OK/IntegralAt give FliesV, Sub composes; (b); (c); (d) bound on fare(p, sepBill); (e) gapBill ≥ 0, d-moderate load; (f) Sub(twist(m, gapBill(m, m′)), m′) |
| 1.9 | RestrictionSpacesOfStationsPartIII 2.10 | yes, open head cd41dea | yes | restrict, mass, Sync (1)–(6) |
| 1.9 | RestrictionSpacesOfStationsPartIII 2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10); (d) spans, amount |
| 1.9 | RestrictionToSynchronizedIntervalsPartIII 1.2 | yes, open head 538a9fc | yes | (c)–(d): inner points, (#I − 1)(D((A + z∘B)(S), X) − n) ≤ Σ_i D(P_i(S), X) |
| 1.10 | RestrictionSpacesOfStationsPartII 1.2 | yes, open head c369113 | yes | fare = e·log p/n, load = e/n, powMat(p, e) = scalar(p^e); (b) OkLocal, CheapB, Pass; (c) price ≤ ht, natMat, powMat laws. Additivity of load is stated at §1.6(b), not here (C01) |
| 1.10 | RestrictionSpacesOfStationsPartII 1.6 | yes, open head c369113 | yes | (b) twist keeps the shape; valid m and load(e) d-moderate give valid twist(m, e); load additive; fare = load·log p |
| 1.10 | RestrictionSpacesOfStationsPartII 2.7 | yes, open head c369113 | yes | derived operations changeY = fly(·, 1), powY, mask, Pairing (t.a = p^k s.a, t.b = p^k s.b) |
| 1.10 | RestrictionSpacesOfStationsPartII 3.10 | yes, open head c369113 | yes | FlightPage (1)–(11) as used: (4), (5), (6), (7), (8), (9), (10), (11); sepBill |
| 1.10 | RestrictionSpacesOfStationsPartII 3.11 | yes, open head c369113 | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) with the hypotheses the routes meet |
| 1.10 | RestrictionSpacesOfStationsPartIII 1.2 | yes, open head cd41dea | yes | (a) OkB gives OkLocal(atPrime); vertical(p, powMat) central; (d) diff(p) ≤ rd, moderate at u |
| 1.10 | RestrictionSpacesOfStationsPartIII 1.6 | yes, open head cd41dea | yes | (a) OK/IntegralAt give FliesV, Sub composes; (b); (c); (d) bound on fare(p, sepBill); (e) gapBill ≥ 0, d-moderate load; (f) Sub(twist(m, gapBill(m, m′)), m′) |
| 1.11 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (c) U ≤ V with dim V ≤ dim U gives U = V; D(U, V) = dim(U ⊔ V) − dim V; (d) hulls |
| 1.11 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted design on the board | yes | (a) injective/surjective criteria by dimension, (c) isomorphisms preserve ≤ |
| 1.11 | RestrictionSpacesOfStationsPartII 1.2 | yes, open head c369113 | yes | fare = e·log p/n, load = e/n, powMat(p, e) = scalar(p^e); (b) OkLocal, CheapB, Pass; (c) price ≤ ht, natMat, powMat laws. Additivity of load is stated at §1.6(b), not here (C01) |
| 1.11 | RestrictionSpacesOfStationsPartII 1.6 | yes, open head c369113 | yes | (b) twist keeps the shape; valid m and load(e) d-moderate give valid twist(m, e); load additive; fare = load·log p |
| 1.11 | RestrictionSpacesOfStationsPartII 3.10 | yes, open head c369113 | yes | FlightPage (1)–(11) as used: (4), (5), (6), (7), (8), (9), (10), (11); sepBill |
| 1.11 | RestrictionSpacesOfStationsPartII 3.11 | yes, open head c369113 | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) with the hypotheses the routes meet |
| 1.11 | RestrictionSpacesOfStationsPartII 5.19 | yes, open head c369113 | yes | (c) air of plain plates, AirPage (2)–(9) |
| 1.11 | RestrictionSpacesOfStationsPartII 5.20 | yes, open head c369113 | yes | (a) drips; mounts lift elements and carry drips |
| 1.11 | RestrictionSpacesOfStationsPartIII 1.6 | yes, open head cd41dea | yes | (a) OK/IntegralAt give FliesV, Sub composes; (b); (c); (d) bound on fare(p, sepBill); (e) gapBill ≥ 0, d-moderate load; (f) Sub(twist(m, gapBill(m, m′)), m′) |
| 1.11 | RestrictionSpacesOfStationsPartIII 2.10 | yes, open head cd41dea | yes | restrict, mass, Sync (1)–(6) |
| 1.11 | RestrictionSpacesOfStationsPartIII 2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10); (d) spans, amount |
| 1.11 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, accepted design on the board | yes | ver₂(1) = id, tray at 0, Seat 0; (c) freeness and ey₂(bind₂) = knot₂ for wide x; (d) res₂, short vertical actions, drip at any Seat |
| 2.12 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | (a) monotonicity, (b) chain rules, (c) products |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (b) image/preimage identities, (c) rank–nullity on every subobject, (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | (a) subobjects as objects, quotients; (b) D on subobjects, D(f(U), f(V)) ≤ D(U, V) |
| 2.12 | RestrictionSpacesOfStations 2.8 | yes, open head cbeab32 | yes | ρ_t = id for t ≤ 0; (c) leak(ρ_t U, ρ_t V) ≤ leak(U, V); (d); (e) f(Im_t X) = ρ_t(range f) |
| 2.12 | RestrictionSpacesOfStations 2.9 | yes, open head cbeab32 | yes | (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U, leak(U, Im_t) = min(t⁺, B)·m; (c) Nakayama |
| 2.12 | RestrictionSpacesOfStations 2.10 | yes, open head cbeab32 | yes | (c) third clause, (d) X/U free (B, k − m), injective images, (e) |
| 2.13 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | (a) monotonicity, (b) chain rules, (c) products |
| 2.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (b) image/preimage identities, (c) rank–nullity on every subobject, (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.13 | RestrictionSpacesOfStations 2.9 | yes, open head cbeab32 | yes | (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U, leak(U, Im_t) = min(t⁺, B)·m; (c) Nakayama |
| 2.13 | RestrictionSpacesOfStationsPartII 3.8 | yes, open head c369113 | yes | SectionPage (2) dim V(x) = unit·res x |
| 2.13 | RestrictionSpacesOfStationsPartII 3.11 | yes, open head c369113 | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) with the hypotheses the routes meet |
| 2.13 | RestrictionSpacesOfStationsPartIII 2.10 | yes, open head cd41dea | yes | restrict, mass, Sync (1)–(6) |
| 2.13 | RestrictionSpacesOfStationsPartIII 2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10); (d) spans, amount |
| 2.13 | RestrictionToSynchronizedIntervalsPartV 2.7 | yes, accepted design on the board | yes | restrict has zone U ⊓ v(x) for plain sheets; onDouble; (a) freeness of bind₂, bind; ev(restrict(U, x)) = restrict(U, μ_s) |
| 2.13 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, accepted design on the board | yes | ver₂(1) = id, tray at 0, Seat 0; (c) freeness and ey₂(bind₂) = knot₂ for wide x; (d) res₂, short vertical actions, drip at any Seat |
| 2.13 | RestrictionToSynchronizedIntervalsPartV 2.10 | yes, accepted design on the board | yes | (a) tight intervals, (b) tightening, (c)–(d) reeds: ⟨r_l, r_t⟩ maps u_s onto u_l × u_t; resY(K_s) = K_t in canon |
| 2.14 | RestrictionSpacesOfStations 1.6 | yes, open head cbeab32 | yes | ℓ = log(b/a), μ = tℓ, ν = t(1/a − 1/b) |
| 2.14 | RestrictionSpacesOfStations 2.8 | yes, open head cbeab32 | yes | ρ_t = id for t ≤ 0; (c) leak(ρ_t U, ρ_t V) ≤ leak(U, V); (d); (e) f(Im_t X) = ρ_t(range f) |
| 2.14 | RestrictionSpacesOfStations 2.9 | yes, open head cbeab32 | yes | (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U, leak(U, Im_t) = min(t⁺, B)·m; (c) Nakayama |
| 2.14 | RestrictionSpacesOfStations 2.10 | yes, open head cbeab32 | yes | (c) third clause, (d) X/U free (B, k − m), injective images, (e) |
| 2.14 | RestrictionSpacesOfStations 3.11 | yes, open head cbeab32 | yes | (a) U ≤ p(U) ⊔ (1 − p)(U), p(U) ⊓ (1 − p)(V) = 0; (c) radial views are projectors |
| 2.14 | RestrictionSpacesOfStationsPartII 1.1 | yes, open head c369113 | yes | live, width, wide; (b) 1 ≺_v(basic) bar, 1 ≺_v(d) bar, u < d; (c) μ_s < floorWide, 0 is a width |
| 2.14 | RestrictionSpacesOfStationsPartII 2.7 | yes, open head c369113 | yes | derived operations changeY = fly(·, 1), powY, mask, Pairing (t.a = p^k s.a, t.b = p^k s.b) |
| 2.14 | RestrictionSpacesOfStationsPartII 3.11 | yes, open head c369113 | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) with the hypotheses the routes meet |
| 2.14 | RestrictionSpacesOfStationsPartII 3.14 | yes, open head c369113 | yes | DigitPage (3), (6) |
| 2.14 | RestrictionSpacesOfStationsPartII 3.15 | yes, open head c369113 | yes | LensPage (1), (3), (4), (5), (6), (10), (11) |
| 2.14 | RestrictionSpacesOfStationsPartIII 2.10 | yes, open head cd41dea | yes | restrict, mass, Sync (1)–(6) |
| 2.14 | RestrictionSpacesOfStationsPartIII 2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10); (d) spans, amount |
| 2.14 | RestrictionToSynchronizedIntervals 4.11 | yes, open head 25ea784 | yes | (b) Free(U × V, B, m + n) |
| 2.14 | RestrictionToSynchronizedIntervalsPartV 2.6 | yes, accepted design on the board | yes | (a) share, s.t·log p·share = μ_s; (c) Slim gives a width |
| 2.14 | RestrictionToSynchronizedIntervalsPartV 2.7 | yes, accepted design on the board | yes | restrict has zone U ⊓ v(x) for plain sheets; onDouble; (a) freeness of bind₂, bind; ev(restrict(U, x)) = restrict(U, μ_s) |
| 2.14 | RestrictionToSynchronizedIntervalsPartV 2.8 | yes, accepted design on the board | yes | (f) exact balance; arcs keep bindings |
| 2.14 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, accepted design on the board | yes | ver₂(1) = id, tray at 0, Seat 0; (c) freeness and ey₂(bind₂) = knot₂ for wide x; (d) res₂, short vertical actions, drip at any Seat |
| 2.15 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted design on the board | yes | (a) monotonicity, (b) chain rules, (c) products |
| 2.15 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (b) image/preimage identities, (c) rank–nullity on every subobject, (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.15 | RestrictionSpacesOfStations 1.6 | yes, open head cbeab32 | yes | ℓ = log(b/a), μ = tℓ, ν = t(1/a − 1/b) |
| 2.15 | RestrictionSpacesOfStations 2.8 | yes, open head cbeab32 | yes | ρ_t = id for t ≤ 0; (c) leak(ρ_t U, ρ_t V) ≤ leak(U, V); (d); (e) f(Im_t X) = ρ_t(range f) |
| 2.15 | RestrictionSpacesOfStations 2.9 | yes, open head cbeab32 | yes | (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U, leak(U, Im_t) = min(t⁺, B)·m; (c) Nakayama |
| 2.15 | RestrictionSpacesOfStations 2.10 | yes, open head cbeab32 | yes | (c) third clause, (d) X/U free (B, k − m), injective images, (e) |
| 2.15 | RestrictionSpacesOfStationsPartII 1.1 | yes, open head c369113 | yes | live, width, wide; (b) 1 ≺_v(basic) bar, 1 ≺_v(d) bar, u < d; (c) μ_s < floorWide, 0 is a width |
| 2.15 | RestrictionSpacesOfStationsPartII 3.11 | yes, open head c369113 | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) with the hypotheses the routes meet |
| 2.15 | RestrictionSpacesOfStationsPartII 3.15 | yes, open head c369113 | yes | LensPage (1), (3), (4), (5), (6), (10), (11) |
| 2.15 | RestrictionSpacesOfStationsPartIII 2.10 | yes, open head cd41dea | yes | restrict, mass, Sync (1)–(6) |
| 2.15 | RestrictionSpacesOfStationsPartIII 2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10); (d) spans, amount |
| 2.15 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, accepted design on the board | yes | ver₂(1) = id, tray at 0, Seat 0; (c) freeness and ey₂(bind₂) = knot₂ for wide x; (d) res₂, short vertical actions, drip at any Seat |
| 2.15 | RestrictionToSynchronizedIntervalsPartV 2.10 | yes, accepted design on the board | yes | (a) tight intervals, (b) tightening, (c)–(d) reeds: ⟨r_l, r_t⟩ maps u_s onto u_l × u_t; resY(K_s) = K_t in canon |
| 2.16 | RestrictionSpacesOfStationsPartII 1.1 | yes, open head c369113 | yes | live, width, wide; (b) 1 ≺_v(basic) bar, 1 ≺_v(d) bar, u < d; (c) μ_s < floorWide, 0 is a width |
| 2.16 | RestrictionSpacesOfStationsPartII 1.6 | yes, open head c369113 | yes | (b) twist keeps the shape; valid m and load(e) d-moderate give valid twist(m, e); load additive; fare = load·log p |
| 2.16 | RestrictionSpacesOfStationsPartII 3.10 | yes, open head c369113 | yes | FlightPage (1)–(11) as used: (4), (5), (6), (7), (8), (9), (10), (11); sepBill |
| 2.16 | RestrictionSpacesOfStationsPartII 3.11 | yes, open head c369113 | yes | HotPage (1), (6), (12)–(16), (19), (20), (22), (23) with the hypotheses the routes meet |
| 2.16 | RestrictionSpacesOfStationsPartIII 1.6 | yes, open head cd41dea | yes | (a) OK/IntegralAt give FliesV, Sub composes; (b); (c); (d) bound on fare(p, sepBill); (e) gapBill ≥ 0, d-moderate load; (f) Sub(twist(m, gapBill(m, m′)), m′) |
| 2.16 | RestrictionSpacesOfStationsPartIII 2.10 | yes, open head cd41dea | yes | restrict, mass, Sync (1)–(6) |
| 2.16 | RestrictionSpacesOfStationsPartIII 2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10); (d) spans, amount |
| 2.16 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, accepted design on the board | yes | ver₂(1) = id, tray at 0, Seat 0; (c) freeness and ey₂(bind₂) = knot₂ for wide x; (d) res₂, short vertical actions, drip at any Seat |
| 2.16 | RestrictionToSynchronizedIntervalsPartV 2.10 | yes, accepted design on the board | yes | (a) tight intervals, (b) tightening, (c)–(d) reeds: ⟨r_l, r_t⟩ maps u_s onto u_l × u_t; resY(K_s) = K_t in canon |
| 2.17 | HyperfiniteLengthCategoriesPartIII 2.7 | yes, accepted design on the board | yes | D = 0 iff ≤; equality from dimension; modularity |
| 2.17 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (c) U ≤ V with dim V ≤ dim U gives U = V; D(U, V) = dim(U ⊔ V) − dim V; (d) hulls |
| 2.17 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted design on the board | yes | (a) subobjects as objects, quotients; (b) D on subobjects, D(f(U), f(V)) ≤ D(U, V) |
| 2.17 | RestrictionSpacesOfStations 2.8 | yes, open head cbeab32 | yes | ρ_t = id for t ≤ 0; (c) leak(ρ_t U, ρ_t V) ≤ leak(U, V); (d); (e) f(Im_t X) = ρ_t(range f) |
| 2.17 | RestrictionSpacesOfStations 2.9 | yes, open head cbeab32 | yes | (a) Ker_t = Im_(B−t), U ⊓ Im_t = ρ_t U, leak(U, Im_t) = min(t⁺, B)·m; (c) Nakayama |
| 2.17 | RestrictionSpacesOfStationsPartII 3.12 | yes, open head c369113 | yes | Seat, Mounts; TrayPage (1), (2), (4), (6), (9), (12) |
| 2.17 | RestrictionSpacesOfStationsPartII 5.20 | yes, open head c369113 | yes | (a) drips; mounts lift elements and carry drips |
| 2.17 | RestrictionSpacesOfStationsPartIII 2.10 | yes, open head cd41dea | yes | restrict, mass, Sync (1)–(6) |
| 2.17 | RestrictionSpacesOfStationsPartIII 2.12 | yes, open head cd41dea | yes | (a) mesh parameters; (b)(1)–(10); (d) spans, amount |
| 2.17 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, accepted design on the board | yes | ver₂(1) = id, tray at 0, Seat 0; (c) freeness and ey₂(bind₂) = knot₂ for wide x; (d) res₂, short vertical actions, drip at any Seat |

In the route of 2.13(b) the zone of restrict is cited at RestrictionToSynchronizedIntervalsPartV §2.7 (which states it for plain sheets) beside RestrictionSpacesOfStationsPartIII §2.10, the filed citation, which stays in the same step and on the needs line: carried.

Filed text: 18 sections compared (and the preamble: scope, statuses, owned elsewhere, standing data); departures: none. The statements for every air α with AirPage(α) are additions beside the filed case α = air(z), which 1.1 and the standing data name as that case; 1.4(a′) is an addition beside the filed 1.4(a); the root padding 0 in 1.8(a) is the plain slip the package report lists.

## Not verifiable

- Elaboration of `Suggested.lean`: this pass runs no Lean; the elaborated types were read as recorded for this head.
- The Check of 2.17(a) uses 300 seeded endomorphisms that the README does not give; the case count was confirmed (86 × 2 × 300), the inequality was checked by the route only.
- The Check of 1.8 "for every λ ≤ 3 … with random integer data" was not rerun; the recursion was verified by hand for general λ and κ, with κ = 0 and λ = 0.
- The five suppliers that are board designs (HyperfiniteLengthCategories and its Parts II and III, RestrictionToSynchronizedIntervalsPartIV and PartV) were read in their accepted designs; their packaged texts do not exist yet, so section ids and clause letters are as the designs give them.
- That the formal library builds: the files were read as text, as the README says.

## Source issues

- none

## For the human reviewers

- **Licence.** `exists_isUnit_add_eq_of_finite` has the hypotheses and binder order of `two_units` in openai/math, lean/OAI/NumberTheory/RankCircuits/SQ/Units.lean (conclusion there with `Rˣ`); the filed text records the repository as Apache-2.0.
- **Licence.** Sections 1.1–2.17 correspond file by file to the formal library (OAI26lib), restated in the roadmap's words from machine-written, unrefereed Lean files that carry no copyright line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "bece377f77dcb7545fedc542172c7f5b6c7817a4", "job": "RT-RestrictionToSynchronizedIntervalsPartVI~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->

<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47575#issuecomment-8116398416 -->
Red team round 2 pass b (claude) of 3f3eda5

Verdict: needs_changes

**Source independence:** 16 passages compared with 4 sources (OAI26lib: the statement and proof of `winddown` and of `Sync.branch₂` in Global.lean lines 27–126, the doc comments of BarSaturation.lean lines 21, 43, 62–65 and 95, Sky.lean line 91, Ratio.lean lines 25 and 115, Units.lean line 88; OAI26TSF lines 22096–22098, 22523–22525, 22605–22608, 22629–22631, 22712–22715, 23380–23384 and 23435; OAI26BSD lines 5046–5048 and 5068–5071; Vas90 lines 74–79), none shared; the longest run in common is 4 words (OAI26TSF line 22606), apart from the library's names of results ("suffix saturation", "local covariance", "tiling"). Largest share OAI26lib, 17 of 30 locators; it is a tree of files with no table of contents. The 17 sections correspond to its 21 files as the filed text numbers them (board issue 42332); the two layers are the roadmap's own, and the order inside them is forced by the needs lines (1.4 → 1.5 → 1.6 → 1.7 → 1.9 → 1.11; 1.3 → 1.6; 1.8 → 1.9; 1.10 → 1.11; 2.12 → 2.14 → 2.15; 2.13 → 2.15; 2.12, 2.13 → 2.16 → 2.17) except the places of 1.2 and 1.10: independent.

**Research link:** Layers 1 and 2 are the formal library's form of the proof of Theorem 16.13 "Slicing" of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, §16.4, used through Parts VII and VIII of the family for that collection's statements on elliptic L-functions; 1.4(a′) is the commutative case of Vaserstein (1990). Rests on the README's comparison section and both texts as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: openai/math carries the five headlines (21 files opened, unrefereed). Field: mathematics (number theory). 1.4(a′): Compositio Mathematica 74 (1990), venue read on the Numdam scan. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The Summary states suffix saturation for sub-bars "of the same mass" only, and without their length the statement is false

   The Summary is where a reader meets the two general statements of the roadmap, and its sentence on suffix saturation (line 12) reads: f maps a free bar X of length β to a free bar Y of the same length and mass, its range contains the image of Y under the roll at some time c < β, and then "f carries every free sub-bar U of X into a free sub-bar V of Y of the same mass exactly onto V ⊓ range f, as soon as it carries U into V". Nothing says that U and V have length β, and "sub-bar" is defined nowhere in the roadmap or its suppliers, so the sentence covers sub-bars of any length.

   It fails for shorter ones. Take X = Y free of length β > 0 and mass k > 0, f = ρ_(β/2) and c = β/2 < β, so that range f = Im_(β/2)(Y) contains Im_c(Y). Take U = V = Im_(β/2)(X), which is free of length β/2 and mass k (RestrictionSpacesOfStations §2.9(a): Free(ρ_t U, (B − t⁺)⁺, m)), so the two have the same mass. Then f(U) = ρ_β(X) = ⊥ ≤ V, while V ⊓ range f = Im_(β/2)(X) has dimension βk/2 > 0. At integer times the same example is X = Y = ℤ/4, f = multiplication by 2, U = V = 2·ℤ/4.

   Section 2.12(b) has the hypothesis ("U and V are free of length β and mass m"), and so does the library's `saturation` (OAI26lib RC/HX/BarSaturation.lean: both sub-bars `Free B m`, with the same B as X and Y). The smallest repair is in the Summary: "every free sub-bar U of X of length β into a free sub-bar V of Y of length β and the same mass". With the length β the example is excluded: a sub-bar of length β inside Im_(β/2)(X) has ρ_(β/2) of it equal to ⊥, hence mass 0.

**Summary.** One finding (P2), one small correction and one format note. The finding is a sentence of the Summary: it states suffix saturation without the length of the two sub-bars, and in that form it is false; section 2.12(b) states it correctly. Every repair of round 1 is in place except one part that the state of the suppliers has since overtaken (the small correction). The 17 sections, the Lean declaration, the Checks and the conventions were recomputed or reread; nothing else was found.

Source independence: 16 passages compared with 4 sources (OAI26lib: the statement and proof of `winddown` and of `Sync.branch₂` in Global.lean lines 27–126, the doc comments of BarSaturation.lean lines 21, 43, 62–65 and 95, Sky.lean line 91, Ratio.lean lines 25 and 115, Units.lean line 88; OAI26TSF lines 22096–22098, 22523–22525, 22605–22608, 22629–22631, 22712–22715, 23380–23384 and 23435; OAI26BSD lines 5046–5048 and 5068–5071; Vas90 lines 74–79), none shared; the longest run in common is 4 words (OAI26TSF line 22606), apart from the library's names of results ("suffix saturation", "local covariance", "tiling"). Largest share OAI26lib, 17 of 30 locators; it is a tree of files with no table of contents. The 17 sections correspond to its 21 files as the filed text numbers them (board issue 42332); the two layers are the roadmap's own, and the order inside them is forced by the needs lines (1.4 → 1.5 → 1.6 → 1.7 → 1.9 → 1.11; 1.3 → 1.6; 1.8 → 1.9; 1.10 → 1.11; 2.12 → 2.14 → 2.15; 2.13 → 2.15; 2.12, 2.13 → 2.16 → 2.17) except the places of 1.2 and 1.10: independent.

Research link: Layers 1 and 2 are the formal library's form of the proof of Theorem 16.13 "Slicing" of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, §16.4, used through Parts VII and VIII of the family for that collection's statements on elliptic L-functions; 1.4(a′) is the commutative case of Vaserstein (1990). Rests on the README's comparison section and both texts as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: openai/math carries the five headlines (21 files opened, unrefereed). Field: mathematics (number theory). 1.4(a′): Compositio Mathematica 74 (1990), venue read on the Numdam scan. No cited author matches the pull request's author.

## Earlier findings

Round 1 had no finding; both passes gave small corrections and format notes. Each is checked at this head.

| Round 1 remark | Status | Witness at this head |
| --- | --- | --- |
| pass a C01, pass b C03(ii): additivity of load cited at the definition | repaired | Route of 1.11, Seat step (line 369): "load is additive (RestrictionSpacesOfStationsPartII §1.6(b))". The supplier's §1.6 has "load(0) = 0 and load is additive". |
| pass b C03(i): sepBill placed under the wrong supplier section | repaired | Contract for RestrictionSpacesOfStationsPartII (line 651): "§3.10 (sepBill(s, p) = 2·ord(s)·⌈diff(p)/log p⌉)"; contract for RestrictionSpacesOfStationsPartIII (line 655): "the bound on fare(p, sepBill(s, p)) of 1.6(d), the toll and gapBill". Both agree with the suppliers' §3.10 and §1.6(d)–(e) as read. |
| pass a C02, pass b N03 (first half): the Check of 1.6 presented as an instance | repaired | Line 245: "with ℕ in place of ℕˢ: that model has no hypernaturals and no legal families, so this tests the algebra of (b) and is not an instance of it". |
| pass b N03 (second half): the Check of 2.15(c) written outside R_G | repaired | Line 521: "f(x) = (γ − C)·res x … when res(a′ − a) > 0". Recomputed: f(y) − f(x) = (γ − C)·res(y − x), equal to the linear bound, and f(a′) − f(a) − γ·res(a′ − a) = −C·res(a′ − a). |
| pass b C04: the pairing at 2 without the menu | repaired | Line 488: "With 2 in the menu, the slots with bands (1, 2) and (2, 4) …". |
| pass b C01: the finite form restated in the Lean file | repaired | `Suggested.lean` declares one theorem, `exists_isUnit_add_eq_of_semilocal`; 1.4(a) carries no Lean name; line 71 says it "is stated in this README only". |
| pass b C02: the docstring called 1.4(a) and (a′) headlines | repaired | Module docstring: "none of the five headlines is statable at the pins (below). It also states 1.4(a′), a general ring-theoretic statement of the README that no later section of the roadmap uses". |
| pass a N01, pass b C05: suppliers cited without a section sign | partly repaired | RestrictionToSynchronizedIntervals §4.11 (2.14) and RestrictionToSynchronizedIntervalsPartIII §1.2 (1.9) are signed and the section check reads them. The repair kept the bare form for five suppliers because none had an open pull request. That reason no longer holds for RestrictionToSynchronizedIntervalsPartV: see C01. |
| pass a N02: two needs lines without the leakage sections | repaired | Needs of 1.9: "HyperfiniteLengthCategoriesPartIII 3.9"; needs of 2.16: "HyperfiniteLengthCategoriesPartIII 3.14"; the routes cite §3.9(c) and §3.14(b) at the steps. |
| pass b N01: §1.1 missing on 1.6 and 1.7 | repaired | Both needs lines list RestrictionSpacesOfStationsPartII §1.1. The second half (marking 2.22 as used by the Check only) was answered with a reason that holds; settled. |
| pass b N02, N04 | no change was asked | — |

No repair introduced an error: the 17 needs lines and the 17 rows of the two Dependencies paragraphs list the same ids (compared mechanically), and the one Lean declaration is unchanged.

## C01 — RestrictionToSynchronizedIntervalsPartV now has an open pull request, so its 18 citations on the needs lines need no longer be written without a section sign

The Conventions (line 35, last sentence) write the sections of five suppliers as `Name 2.9`, without a sign, and round 1's repair kept that form because none of the five could be resolved. RestrictionToSynchronizedIntervalsPartV has since been opened as a roadmap pull request (head 0973ba4). In the bare form the section check does not read its citations: its output at this head names six suppliers read at their open heads and RestrictionToSynchronizedIntervalsPartV is not among them.

I checked what signing does. On a copy of the README with `RestrictionToSynchronizedIntervalsPartV 2.9` rewritten as `RestrictionToSynchronizedIntervalsPartV §2.9` throughout (36 places: 18 on the needs lines of 1.1, 1.3, 1.6, 1.11, 2.13, 2.14, 2.15, 2.16 and 2.17 and the same 18 in the rows of both Dependencies paragraphs), the section check reads that roadmap at 0973ba4 and reports 0 findings. I also reread the cited statements at that head: §§1.4(c), 2.6(a) and (c), 2.7 (Preliminaries and (a)), 2.8(f), 2.9 (Preliminaries, Definition, (c), (d)) and 2.10 (carving, (a)–(d)) each state what the routes here use. So the signed form holds today. Write these citations with the sign, and take RestrictionToSynchronizedIntervalsPartV out of the list of the Conventions sentence; the other four (HyperfiniteLengthCategories, its Parts II and III, RestrictionToSynchronizedIntervalsPartIV) are still without an open pull request and stay as they are.

## N01 — In the Summary "has length" means the dimension in one bullet and the length of a bar two lines above

The lens-binding bullet (line 9) says the image "has length mass(U)·res(s.t·ν_t·log p)", which is dim glaze of 2.15(e); the paragraph above uses "length" for the bar length B. "has dimension" would match 2.15(e).

## Declarations and targets

| Declaration or target | Context | Values computed | Result |
| --- | --- | --- | --- |
| `exists_isUnit_add_eq_of_semilocal` (Lean, the only declaration) | no section variables; binders `(R : Type*) [CommRing R] [Finite (MaximalSpectrum R)] (hres : ∀ m, Nat.card (R ⧸ m.asIdeal) ≠ 2) (a : R)` | zero ring: no maximal ideal, 0 = 0 + 0 with 0 a unit; 𝔽₂: card 2, excluded, and 1 ≠ 1 + 1; infinite residue field: `Nat.card` = 0 ≠ 2, and the field has at least 3 elements; 𝔽₃[X]: instance fails; ℤ/3 × ℤ/5 × ℤ/9: all 135 elements are sums of two units (computed) | true as typed; equals README 1.4(a′) |
| README 1.1–1.11 (Layer 1), 2.12–2.17 (Layer 2) | standing data of the Conventions; hypotheses named in each clause | see the adversarial table | sound |
| Summary, five headline sentences and two general statements | — | see S01 for suffix saturation; the other six agree with 1.9(d), 1.11(d), 2.15(e), 2.16(d) and 1.4(a′) (Seat e is "load(e) moderate at d", RestrictionSpacesOfStationsPartII §3.12; OkLocal is the entrywise bound, its §1.2) | one sentence false (S01) |

Headline theorems: 1.9(d), 1.11(d), 2.15(e), 2.16(d) and 2.12(b). None is statable at the pins (plates, internal types, scales and length categories with a rolling action are in neither library), and the module docstring names each with the carrier it lacks. The one declaration is not padding: it needs the Chinese remainder theorem over the maximal spectrum and is not in Mathlib (searched for "two units" and in Mathlib/RingTheory/LocalProperties/Semilocal.lean) or in Tau Ceti.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Convention: sign of the graph defect | ℤ/3, f = x = y = id | (1, 1) ↦ 1 − 1 = 0; with the other sign 1 + 1 = 2 ≠ 0 | holds | none |
| 1.1(a) | U × V ↦ y(V) + f(x(U)); x = 0; x injective | kernel is {y(v) = f(x(u))}; dim U − dim(U ⊓ ker x) = 0 at x = 0 and dim U for injective x | holds | none |
| 1.1(d) | A = 0 | fly₂(atPrime(p, 0)) = 0 by FlightPage (1) and AirPage (3); image ⊥ ≤ K₂(U) | holds | none |
| 1.3(c), (d) | e = 0; k = ⌈bar³⌉ | fare(p, 0) = 0 < bar², and wind₂(0) = id ≠ 0; fare(p, k·n) = k·log p ≥ bar³/2 ≥ bar² for bar ≥ 2; margin bar² − slotCap·(log p + bar) ≥ bar²/2 | holds | none |
| 1.4(a) | ℤ/45, all 45 residues; ℤ/N for N < 80 | route's u and a − u are units for every a; every element is a sum of two units exactly for odd N | holds | none |
| 1.4(a′) | 𝔽₄; ℤ/3 × ℤ/5 × ℤ/9; 𝔽₃[X]; 𝔽₂; zero ring | 0 = 1 + 1, 1 = ω + ω², ω = 1 + ω²; all 135 elements; X is no sum of two constants; 1 ≠ 0; 0 = 0 + 0 | holds; hypotheses needed | none |
| 1.4(b), (c) | K = ℚ, N = 10, class of 37; ℤ × ℤ | b = 7, log 7 ≤ log 10; (ℤ × ℤ)/(ℤ × 0) = ℤ infinite | holds | none |
| 1.5 | zero family; the four terms of peelCost | (log\|L\|ₕ + fieldCost + (n + e)·log p)/n = log\|L\|ₕ/n + fieldCost/n + log p + load(e)·log p; htB 0 = 0 | holds | none |
| 1.6(a), (b) | K², g(e₁) = e₂, g(e₂) = 0, k = 2 | D(W ⊔ U, U) = D(W, U); f(0)(U) = K·e₂ ⊄ K·e₁ when g(V) ⊄ V; with g(V) ≤ V the sum Σ gⁱtᵢ(U) lies in V | holds; hypothesis needed | none |
| 1.6(c) | the digit identity | branch₂(A_i) = branch₂(C) + wind₂(n)∘branch₂(A_(i+1)) by AirPage (3)–(4), (8); load(sepBill) ≤ 2(s.t + 1/n)(diff(p)/log p + 1) from RestrictionSpacesOfStationsPartIII §1.6(d) divided by log p | holds | none |
| 1.7 | i = 0, 1; i = p^(k·n) | count₂(0) = 0 from additivity; count₂(p^(k·n)) = wind₂(k·n) = 0, not injective, the argument not G-moderate | holds; moderation needed | none |
| 1.8(a) | λ = 0; κ = 0; children of (d, c) | λ = 0 forces \|W\| = 1, constant; κ = 0 leaves the root with an empty family of children; ⌊(t + κc)/κ⌋ = c and (t + κc) mod κ = t give f(j(t)) = b + t·m; Card(2, 3) has 13 ≤ 27 nodes | holds | none |
| 1.8(c) | I = {i₀, i₁}, J = [1] | step at i₀ reads 0·1 ≤ 0, yet f(i₀) = 1; in general (ω + 1)(N − 1) ≤ Nω forces N ≤ ω + 1 | holds; bound on \|J\| needed | none |
| 1.9(c), (d) | x = 1/2, p = 3, e = 1 | 1/2 = 2 + 3·(−1/2), \|−1/2\|₃ = 1; real rounding gives \|−1/6\|₃ = 3; cleared(g) = cleared(a₀) + wind₂(k·n)∘cleared(a₁) = cleared(a₀) | holds | none |
| 1.10(d) | e = 0; sign | HotPage (23) at Sub(twist(m, e), m) with (22): B·unit·res μ_s − unit·res(fare·ν_s); at e = 0 it is dim Y(s, p, m) | holds | none |
| 1.11(a)–(d) | m′ = m; e = 0 | Sub(twist(m′, gapBill(m′, m)), m) is RestrictionSpacesOfStationsPartIII §1.6(f) with its two modes exchanged; gapBill(m, m) = step(p, toll) ≥ 0; (c) at e = 0 is the identity | holds | none |
| 2.12(a), (b) | integer-time model on (ℤ/4)², all 256 endomorphisms; c ≥ β; c < 0 | kernel claim 526 of 526 pairs (f, c); preimage 5156 of 5156; tiling 22196 of 22196; saturation at c < 2: 2340 of 2340; at c = 2: 252 of 2816 fail | holds; c < β needed | none |
| 2.12(b) as the Summary states it | X = Y free (β, k), f = ρ_(β/2), U = V = Im_(β/2)(X) free (β/2, k) | f(U) = ⊥, V ⊓ range f of dimension βk/2 | false without the length of U and V | S01 |
| 2.13(a) | 𝔽₂³, all 16896 quadruples U ≤ V, Q, R; a line with U = R = ⊥, V = Q = X; δ ≤ 0 | holds for all 8641 with V ⊓ Q ≤ R, fails for 3214 of the other 8255; 1 ≤ 0 fails on the line; for δ ≤ 0 the left side is ≤ 0 ≤ the right | holds; hypothesis needed | none |
| 2.13(d) | U = ⊥; U the largest cut | 0 = mass(⊥)·k; D(⊤, E) = unit·k is the hypothesis; the two spans give both inequalities | holds | none |
| 2.14(a)–(d) | (ℤ/4)², U = ⟨(1, 2)⟩, P the second projection; masses in (d) | P(U) = ⟨(0, 2)⟩ ⊄ U, not free; x·share(p, s.a, s.b) = μ_s + μ_t, so E and the product have mass unit·(res μ_s + res μ_t) and the two sub-bars mass(U)·(res μ_s + res μ_t) | holds | none |
| 2.15(a)–(e) | t.t < s.t − s′.t; the largest cut; the expansion in (d) | δ < 0 is covered by 2.13(a); (t.t − δ)·(log p/t.b)·δ·ℓ_t = δ·log p·μ_t/t.b − δ²·ℓ_t·log p/t.b; leak identity by rank–nullity twice; at the largest cut (e) is LensPage (3) | holds | none |
| 2.16(a)–(d) | (ℤ/4)², f = id, g = 2, h = 0; e = 0 | D(V, range g) = 1 ≠ 0 = D(U, range f) when Im_(β/2)(Y) ⊄ range h; with the three conditions g(range h) = h(range f) gives the identity; at e = 0 both sides of (d) are 0 | holds; hypothesis needed | none |
| 2.17(a), (b) | e = 0; the identity D(A, A′ ⊔ C) = D(A, C) − D(A′, C) | both sides of (b) vanish; dim(A ⊔ C) − dim(A′ ⊔ C) for A′ ≤ A | holds | none |

Not recomputed this round: the 194832 cases of the tilt, the 112 pairs of 2.14 and the 51600 cases of 2.17 (round 1 reproduced them; the statements they test are derived above).

## Supplier citations

Every heading below was resolved this round against the text named in the third column. Open heads: RestrictionSpacesOfStations cbeab32, its Part II c369113, its Part III cd41dea, PressureLawsAndTaggedPacketsPartIII 2c122f3, RestrictionToSynchronizedIntervals 25ea784, its Part III 538a9fc, its Part V 0973ba4; the other four are accepted designs on the board. All but Part V are the texts round 1 read, at the same commits; where the note says so, the clause-level reading is round 1's.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §5.17 | yes, open head cbeab32 | yes | Reduction data and gauges; clauses as read in round 1, text unchanged |
| 1.1 | RestrictionSpacesOfStations §5.18 | yes, open head cbeab32 | yes | Reduction operations; clauses as read in round 1, text unchanged |
| 1.1 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head c369113 | yes | Widths and live slots; clauses as read in round 1, text unchanged |
| 1.1 | RestrictionSpacesOfStationsPartII §3.13 | yes, open head c369113 | yes | The mask page and the price page; clauses as read in round 1, text unchanged |
| 1.1 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head c369113 | yes | Plus slots and air; AirPage (2)–(9) read |
| 1.1 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head cd41dea | yes | Branch actions under the cold page; clauses as read in round 1, text unchanged |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head cd41dea | yes | Synchronised cuts; restrict read |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | Rooted and watered plates, spans and rebased sheets; clauses as read in round 1, text unchanged |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.6 | yes, board design | yes | Zones and their lattice; clauses as read in round 1, text unchanged |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.7 | yes, board design | yes | Detection, length, rank–nullity and modularity for zones; clauses as read in round 1, text unchanged |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, board design | yes | Leakage of zones; clauses as read in round 1, text unchanged |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | Objects, elements and subobjects; clauses as read in round 1, text unchanged |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | Maps, images and kernels; clauses as read in round 1, text unchanged |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | Injective and surjective maps; isomorphisms; clauses as read in round 1, text unchanged |
| 1.1 | RestrictionToSynchronizedIntervalsPartIV 3.7 | yes, board design | yes | Graph masks; (a)–(b) read |
| 1.1 | RestrictionToSynchronizedIntervalsPartV 2.7 | yes, open head 0973ba4 | yes | Bindings and their freeness; statement read at the open head |
| 1.1 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, open head 0973ba4 | yes | Slot bindings (knots); statement read at the open head |
| 1.2 | RestrictionSpacesOfStations §5.17 | yes, open head cbeab32 | yes | Reduction data and gauges; clauses as read in round 1, text unchanged |
| 1.2 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head c369113 | yes | Matrices at a station; OkLocal, Pass, Cheap read |
| 1.2 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head c369113 | yes | The section page; clauses as read in round 1, text unchanged |
| 1.2 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head c369113 | yes | The cold page; clauses as read in round 1, text unchanged |
| 1.2 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head c369113 | yes | The tray page and the edge page; Seat, Mounts, clauses (1), (2), (4), (9), (12) read |
| 1.2 | RestrictionSpacesOfStationsPartII §3.13 | yes, open head c369113 | yes | The mask page and the price page; clauses as read in round 1, text unchanged |
| 1.2 | RestrictionSpacesOfStationsPartIII §1.3 | yes, open head cd41dea | yes | Section maps under the section page; (e) read |
| 1.2 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head cd41dea | yes | Branch actions under the cold page; clauses as read in round 1, text unchanged |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | Objects, elements and subobjects; clauses as read in round 1, text unchanged |
| 1.2 | RestrictionToSynchronizedIntervalsPartIV 3.7 | yes, board design | yes | Graph masks; (a)–(b) read |
| 1.3 | RestrictionSpacesOfStations §1.5 | yes, open head cbeab32 | yes | Station fields and internal primes; clauses as read in round 1, text unchanged |
| 1.3 | RestrictionSpacesOfStations §1.7 | yes, open head cbeab32 | yes | Roofs and the parameters of a station; scales line read |
| 1.3 | RestrictionSpacesOfStations §2.8 | yes, open head cbeab32 | yes | Rolls; clauses as read in round 1, text unchanged |
| 1.3 | RestrictionSpacesOfStations §2.9 | yes, open head cbeab32 | yes | Depth and free bars; definition, (a), (c), (d) read |
| 1.3 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head c369113 | yes | Widths and live slots; clauses as read in round 1, text unchanged |
| 1.3 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head c369113 | yes | Matrices at a station; OkLocal, Pass, Cheap read |
| 1.3 | RestrictionSpacesOfStationsPartII §1.4 | yes, open head c369113 | yes | Motors, chassis and sheets; clauses as read in round 1, text unchanged |
| 1.3 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head c369113 | yes | The flight page; sepBill and clauses (1)–(12) read |
| 1.3 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head c369113 | yes | The hot page; clauses (1)–(23) read |
| 1.3 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head c369113 | yes | The tray page and the edge page; Seat, Mounts, clauses (1), (2), (4), (9), (12) read |
| 1.3 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head c369113 | yes | Plus slots and air; AirPage (2)–(9) read |
| 1.3 | RestrictionSpacesOfStationsPartIII §1.2 | yes, open head cd41dea | yes | Integrality at a prime, coherence and the local differents; clauses as read in round 1, text unchanged |
| 1.3 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head cd41dea | yes | Flights, tolls and gap bills; (d)–(f) read |
| 1.3 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | Rooted and watered plates, spans and rebased sheets; clauses as read in round 1, text unchanged |
| 1.3 | RestrictionToSynchronizedIntervalsPartV 1.4 | yes, open head 0973ba4 | yes | Ports, rolls and wraps under descent; statement read at the open head |
| 1.3 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, open head 0973ba4 | yes | Slot bindings (knots); statement read at the open head |
| 1.4 | RestrictionSpacesOfStations §1.1 | yes, open head cbeab32 | yes | Sizes of numbers and matrices; clauses as read in round 1, text unchanged |
| 1.4 | RestrictionSpacesOfStations §1.4 | yes, open head cbeab32 | yes | Kits; (a) coordinate bounds read |
| 1.5 | RestrictionSpacesOfStations §1.1 | yes, open head cbeab32 | yes | Sizes of numbers and matrices; clauses as read in round 1, text unchanged |
| 1.5 | RestrictionSpacesOfStations §1.5 | yes, open head cbeab32 | yes | Station fields and internal primes; clauses as read in round 1, text unchanged |
| 1.5 | RestrictionSpacesOfStations §1.7 | yes, open head cbeab32 | yes | Roofs and the parameters of a station; scales line read |
| 1.5 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head c369113 | yes | Widths and live slots; clauses as read in round 1, text unchanged |
| 1.5 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head c369113 | yes | Matrices at a station; OkLocal, Pass, Cheap read |
| 1.5 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | Rooted and watered plates, spans and rebased sheets; clauses as read in round 1, text unchanged |
| 1.5 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | Transfer and the quotation; clauses as read in round 1, text unchanged |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | Laws of orders of magnitude; clauses as read in round 1, text unchanged |
| 1.6 | RestrictionSpacesOfStations §1.5 | yes, open head cbeab32 | yes | Station fields and internal primes; clauses as read in round 1, text unchanged |
| 1.6 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head c369113 | yes | Widths and live slots; clauses as read in round 1, text unchanged |
| 1.6 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head c369113 | yes | Matrices at a station; OkLocal, Pass, Cheap read |
| 1.6 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head c369113 | yes | The flight page; sepBill and clauses (1)–(12) read |
| 1.6 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head c369113 | yes | Plus slots and air; AirPage (2)–(9) read |
| 1.6 | RestrictionSpacesOfStationsPartIII §1.2 | yes, open head cd41dea | yes | Integrality at a prime, coherence and the local differents; clauses as read in round 1, text unchanged |
| 1.6 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head cd41dea | yes | Flights, tolls and gap bills; (d)–(f) read |
| 1.6 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head cd41dea | yes | Synchronised cuts; restrict read |
| 1.6 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | Rooted and watered plates, spans and rebased sheets; clauses as read in round 1, text unchanged |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.13 | yes, board design | yes | Telescoping over internal subsets; (e), both monotone forms, read |
| 1.6 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, board design | yes | Leakage of zones; clauses as read in round 1, text unchanged |
| 1.6 | HyperfiniteLengthCategoriesPartIII 2.22 | yes, board design | yes | Algebraic length categories; (a)–(c) read |
| 1.6 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | Subobjects as objects, quotients, leakage of subobjects; clauses as read in round 1, text unchanged |
| 1.6 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, open head 0973ba4 | yes | Slot bindings (knots); statement read at the open head |
| 1.7 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head c369113 | yes | Widths and live slots; clauses as read in round 1, text unchanged |
| 1.7 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head c369113 | yes | Matrices at a station; OkLocal, Pass, Cheap read |
| 1.7 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head c369113 | yes | The flight page; sepBill and clauses (1)–(12) read |
| 1.7 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head c369113 | yes | The tray page and the edge page; Seat, Mounts, clauses (1), (2), (4), (9), (12) read |
| 1.7 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head c369113 | yes | Plus slots and air; AirPage (2)–(9) read |
| 1.7 | RestrictionSpacesOfStationsPartIII §1.3 | yes, open head cd41dea | yes | Section maps under the section page; (e) read |
| 1.7 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head cd41dea | yes | Flights, tolls and gap bills; (d)–(f) read |
| 1.7 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | Rooted and watered plates, spans and rebased sheets; clauses as read in round 1, text unchanged |
| 1.7 | HyperfiniteLengthCategoriesPartII 4.13 | yes, board design | yes | Telescoping over internal subsets; (e), both monotone forms, read |
| 1.7 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | Injective and surjective maps; isomorphisms; clauses as read in round 1, text unchanged |
| 1.8 | RestrictionSpacesOfStations §1.5 | yes, open head cbeab32 | yes | Station fields and internal primes; clauses as read in round 1, text unchanged |
| 1.8 | RestrictionSpacesOfStations §1.7 | yes, open head cbeab32 | yes | Roofs and the parameters of a station; scales line read |
| 1.8 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head c369113 | yes | Matrices at a station; OkLocal, Pass, Cheap read |
| 1.8 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | Rooted and watered plates, spans and rebased sheets; clauses as read in round 1, text unchanged |
| 1.8 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | Transfer and the quotation; clauses as read in round 1, text unchanged |
| 1.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes, board design | yes | Laws of orders of magnitude; clauses as read in round 1, text unchanged |
| 1.8 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | The horizon and the scales; clauses as read in round 1, text unchanged |
| 1.8 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | The residue field and the residue map; clauses as read in round 1, text unchanged |
| 1.8 | HyperfiniteLengthCategoriesPartII 2.7 | yes, board design | yes | Legal residue families; small types; clauses as read in round 1, text unchanged |
| 1.8 | HyperfiniteLengthCategoriesPartII 3.8 | yes, board design | yes | Extrema of legal families; clauses as read in round 1, text unchanged |
| 1.8 | HyperfiniteLengthCategoriesPartII 4.12 | yes, board design | yes | Residue sums and averages at a scale; clauses as read in round 1, text unchanged |
| 1.8 | HyperfiniteLengthCategoriesPartII 5.14 | yes, board design | yes | The collection's sequences of scales; internal permutations; clauses as read in round 1, text unchanged |
| 1.9 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head c369113 | yes | The flight page; sepBill and clauses (1)–(12) read |
| 1.9 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head c369113 | yes | Plus slots and air; AirPage (2)–(9) read |
| 1.9 | RestrictionSpacesOfStationsPartIII §1.2 | yes, open head cd41dea | yes | Integrality at a prime, coherence and the local differents; clauses as read in round 1, text unchanged |
| 1.9 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head cd41dea | yes | Flights, tolls and gap bills; (d)–(f) read |
| 1.9 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head cd41dea | yes | Synchronised cuts; restrict read |
| 1.9 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | Rooted and watered plates, spans and rebased sheets; clauses as read in round 1, text unchanged |
| 1.9 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open head 2c122f3 | yes | Places; (c) read |
| 1.9 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | Transfer and the quotation; clauses as read in round 1, text unchanged |
| 1.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | Objects, elements and subobjects; clauses as read in round 1, text unchanged |
| 1.9 | RestrictionToSynchronizedIntervalsPartIII §1.2 | yes, open head 538a9fc | yes | Pencils of maps: the leakage form; (b)–(d) read |
| 1.10 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head c369113 | yes | Matrices at a station; OkLocal, Pass, Cheap read |
| 1.10 | RestrictionSpacesOfStationsPartII §1.6 | yes, open head c369113 | yes | Lattice modes and notches; load additive read |
| 1.10 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head c369113 | yes | Printings and plates; derived operations read |
| 1.10 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head c369113 | yes | The flight page; sepBill and clauses (1)–(12) read |
| 1.10 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head c369113 | yes | The hot page; clauses (1)–(23) read |
| 1.10 | RestrictionSpacesOfStationsPartIII §1.2 | yes, open head cd41dea | yes | Integrality at a prime, coherence and the local differents; clauses as read in round 1, text unchanged |
| 1.10 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head cd41dea | yes | Flights, tolls and gap bills; (d)–(f) read |
| 1.11 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head c369113 | yes | Matrices at a station; OkLocal, Pass, Cheap read |
| 1.11 | RestrictionSpacesOfStationsPartII §1.6 | yes, open head c369113 | yes | Lattice modes and notches; load additive read |
| 1.11 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head c369113 | yes | The flight page; sepBill and clauses (1)–(12) read |
| 1.11 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head c369113 | yes | The hot page; clauses (1)–(23) read |
| 1.11 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head c369113 | yes | Plus slots and air; AirPage (2)–(9) read |
| 1.11 | RestrictionSpacesOfStationsPartII §5.20 | yes, open head c369113 | yes | Drips, mounts and wraps; (a) read |
| 1.11 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head cd41dea | yes | Flights, tolls and gap bills; (d)–(f) read |
| 1.11 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head cd41dea | yes | Synchronised cuts; restrict read |
| 1.11 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | Rooted and watered plates, spans and rebased sheets; clauses as read in round 1, text unchanged |
| 1.11 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | Objects, elements and subobjects; clauses as read in round 1, text unchanged |
| 1.11 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | Injective and surjective maps; isomorphisms; clauses as read in round 1, text unchanged |
| 1.11 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, open head 0973ba4 | yes | Slot bindings (knots); statement read at the open head |
| 2.12 | RestrictionSpacesOfStations §2.8 | yes, open head cbeab32 | yes | Rolls; clauses as read in round 1, text unchanged |
| 2.12 | RestrictionSpacesOfStations §2.9 | yes, open head cbeab32 | yes | Depth and free bars; definition, (a), (c), (d) read |
| 2.12 | RestrictionSpacesOfStations §2.10 | yes, open head cbeab32 | yes | Exactness of free bars; clauses as read in round 1, text unchanged |
| 2.12 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, board design | yes | Leakage of zones; clauses as read in round 1, text unchanged |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | Maps, images and kernels; clauses as read in round 1, text unchanged |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | Subobjects as objects, quotients, leakage of subobjects; clauses as read in round 1, text unchanged |
| 2.13 | RestrictionSpacesOfStations §2.9 | yes, open head cbeab32 | yes | Depth and free bars; definition, (a), (c), (d) read |
| 2.13 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head c369113 | yes | The section page; clauses as read in round 1, text unchanged |
| 2.13 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head c369113 | yes | The hot page; clauses (1)–(23) read |
| 2.13 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head cd41dea | yes | Synchronised cuts; restrict read |
| 2.13 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | Rooted and watered plates, spans and rebased sheets; clauses as read in round 1, text unchanged |
| 2.13 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, board design | yes | Leakage of zones; clauses as read in round 1, text unchanged |
| 2.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | Maps, images and kernels; clauses as read in round 1, text unchanged |
| 2.13 | RestrictionToSynchronizedIntervalsPartV 2.7 | yes, open head 0973ba4 | yes | Bindings and their freeness; statement read at the open head |
| 2.13 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, open head 0973ba4 | yes | Slot bindings (knots); statement read at the open head |
| 2.13 | RestrictionToSynchronizedIntervalsPartV 2.10 | yes, open head 0973ba4 | yes | Radial families (reeds); statement read at the open head |
| 2.14 | RestrictionSpacesOfStations §1.6 | yes, open head cbeab32 | yes | Stamps, slots and cells; clauses as read in round 1, text unchanged |
| 2.14 | RestrictionSpacesOfStations §2.8 | yes, open head cbeab32 | yes | Rolls; clauses as read in round 1, text unchanged |
| 2.14 | RestrictionSpacesOfStations §2.9 | yes, open head cbeab32 | yes | Depth and free bars; definition, (a), (c), (d) read |
| 2.14 | RestrictionSpacesOfStations §2.10 | yes, open head cbeab32 | yes | Exactness of free bars; clauses as read in round 1, text unchanged |
| 2.14 | RestrictionSpacesOfStations §3.11 | yes, open head cbeab32 | yes | Projectors and radial views; clauses as read in round 1, text unchanged |
| 2.14 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head c369113 | yes | Widths and live slots; clauses as read in round 1, text unchanged |
| 2.14 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head c369113 | yes | Printings and plates; derived operations read |
| 2.14 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head c369113 | yes | The hot page; clauses (1)–(23) read |
| 2.14 | RestrictionSpacesOfStationsPartII §3.14 | yes, open head c369113 | yes | The digit page; clauses as read in round 1, text unchanged |
| 2.14 | RestrictionSpacesOfStationsPartII §3.15 | yes, open head c369113 | yes | The lens page; clauses (1)–(12) read |
| 2.14 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head cd41dea | yes | Synchronised cuts; restrict read |
| 2.14 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | Rooted and watered plates, spans and rebased sheets; clauses as read in round 1, text unchanged |
| 2.14 | RestrictionToSynchronizedIntervals §4.11 | yes, open head 25ea784 | yes | Rolls and free bars on products; clauses as read in round 1, text unchanged |
| 2.14 | RestrictionToSynchronizedIntervalsPartV 2.6 | yes, open head 0973ba4 | yes | Shares of arcs; recentring; guards of the rebased sheets; statement read at the open head |
| 2.14 | RestrictionToSynchronizedIntervalsPartV 2.7 | yes, open head 0973ba4 | yes | Bindings and their freeness; statement read at the open head |
| 2.14 | RestrictionToSynchronizedIntervalsPartV 2.8 | yes, open head 0973ba4 | yes | Heat: the exact balance of a binding on arcs; statement read at the open head |
| 2.14 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, open head 0973ba4 | yes | Slot bindings (knots); statement read at the open head |
| 2.15 | RestrictionSpacesOfStations §1.6 | yes, open head cbeab32 | yes | Stamps, slots and cells; clauses as read in round 1, text unchanged |
| 2.15 | RestrictionSpacesOfStations §2.8 | yes, open head cbeab32 | yes | Rolls; clauses as read in round 1, text unchanged |
| 2.15 | RestrictionSpacesOfStations §2.9 | yes, open head cbeab32 | yes | Depth and free bars; definition, (a), (c), (d) read |
| 2.15 | RestrictionSpacesOfStations §2.10 | yes, open head cbeab32 | yes | Exactness of free bars; clauses as read in round 1, text unchanged |
| 2.15 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head c369113 | yes | Widths and live slots; clauses as read in round 1, text unchanged |
| 2.15 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head c369113 | yes | The hot page; clauses (1)–(23) read |
| 2.15 | RestrictionSpacesOfStationsPartII §3.15 | yes, open head c369113 | yes | The lens page; clauses (1)–(12) read |
| 2.15 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head cd41dea | yes | Synchronised cuts; restrict read |
| 2.15 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | Rooted and watered plates, spans and rebased sheets; clauses as read in round 1, text unchanged |
| 2.15 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, board design | yes | Leakage of zones; clauses as read in round 1, text unchanged |
| 2.15 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | Maps, images and kernels; clauses as read in round 1, text unchanged |
| 2.15 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, open head 0973ba4 | yes | Slot bindings (knots); statement read at the open head |
| 2.15 | RestrictionToSynchronizedIntervalsPartV 2.10 | yes, open head 0973ba4 | yes | Radial families (reeds); statement read at the open head |
| 2.16 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head c369113 | yes | Widths and live slots; clauses as read in round 1, text unchanged |
| 2.16 | RestrictionSpacesOfStationsPartII §1.6 | yes, open head c369113 | yes | Lattice modes and notches; load additive read |
| 2.16 | RestrictionSpacesOfStationsPartII §3.10 | yes, open head c369113 | yes | The flight page; sepBill and clauses (1)–(12) read |
| 2.16 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head c369113 | yes | The hot page; clauses (1)–(23) read |
| 2.16 | RestrictionSpacesOfStationsPartIII §1.6 | yes, open head cd41dea | yes | Flights, tolls and gap bills; (d)–(f) read |
| 2.16 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head cd41dea | yes | Synchronised cuts; restrict read |
| 2.16 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | Rooted and watered plates, spans and rebased sheets; clauses as read in round 1, text unchanged |
| 2.16 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | Subobjects as objects, quotients, leakage of subobjects; clauses as read in round 1, text unchanged |
| 2.16 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, open head 0973ba4 | yes | Slot bindings (knots); statement read at the open head |
| 2.16 | RestrictionToSynchronizedIntervalsPartV 2.10 | yes, open head 0973ba4 | yes | Radial families (reeds); statement read at the open head |
| 2.17 | RestrictionSpacesOfStations §2.8 | yes, open head cbeab32 | yes | Rolls; clauses as read in round 1, text unchanged |
| 2.17 | RestrictionSpacesOfStations §2.9 | yes, open head cbeab32 | yes | Depth and free bars; definition, (a), (c), (d) read |
| 2.17 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head c369113 | yes | The tray page and the edge page; Seat, Mounts, clauses (1), (2), (4), (9), (12) read |
| 2.17 | RestrictionSpacesOfStationsPartII §5.20 | yes, open head c369113 | yes | Drips, mounts and wraps; (a) read |
| 2.17 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head cd41dea | yes | Synchronised cuts; restrict read |
| 2.17 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head cd41dea | yes | Rooted and watered plates, spans and rebased sheets; clauses as read in round 1, text unchanged |
| 2.17 | HyperfiniteLengthCategoriesPartIII 2.7 | yes, board design | yes | Detection, length, rank–nullity and modularity for zones; clauses as read in round 1, text unchanged |
| 2.17 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | Objects, elements and subobjects; clauses as read in round 1, text unchanged |
| 2.17 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | Subobjects as objects, quotients, leakage of subobjects; clauses as read in round 1, text unchanged |
| 2.17 | RestrictionToSynchronizedIntervalsPartV 2.9 | yes, open head 0973ba4 | yes | Slot bindings (knots); statement read at the open head |

## Checks of direction and of sections

Dependency check:

```text
depcheck: 168 roadmaps, 978 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionToSynchronizedIntervalsPartIII (#9483 at 538a9fc); RestrictionToSynchronizedIntervals (#9486 at 25ea784)
sections: 0 finding(s) against d7fc9bad331a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. On the copy with the Part V citations signed (C01) the first line also names RestrictionToSynchronizedIntervalsPartV at 0973ba4, and the count is again 0.

## Verified sound

- Declarations read: 1 of 1; its elaborated type compared with 1.4(a′), binder for binder; no section variable, no `set_option`, no sorry'd data, three Mathlib imports that exist at the pin.
- Targets read: all 17 sections with their 56 lettered clauses, the Conventions, the comparison section, the consumers, the scope and the contracts; every line of both files.
- Mathlib declarations opened at the pin: 9 of 9 named (`Finite.exists_ne_map_eq_of_infinite`, `exists_max_ideal_of_mem_nonunits`, `isArtinian_of_finite`, the instance `Finite (MaximalSpectrum R)` in Mathlib/RingTheory/Artinian/Module.lean, `Ideal.IsMaximal.coprime_of_ne`, `Ideal.isCoprime_iff_sup_eq`, `Ideal.quotientInfToPiQuotient_surj`, `Ideal.finiteQuotientOfFreeOfNeBot`, `NumberField.Embeddings.card`), and `NumberField.house`; each is in the file the contract names.
- Locators verified: 30 of 30. OAI26lib: the 21 files opened, all 145 declaration names of the 17 Locator lines found in the file named, no `sorry` and no `axiom` in any of them; the five headline statements (`Sync.cleared`, `Sync.fly`, `Sync.dim_glaze`, `Sync.pow_cost`, `saturation`) and `two_units` compared with the README. OAI26TSF: Theorem 16.13 (p. 443), §16.4.2 (p. 451), §16.4.3 (p. 452, the unramified sentence on p. 453), §16.4.4 (p. 453), §16.4.5 (p. 455), §17.3.2 and Theorem 17.15 (p. 467), the q + 1 points (pp. 468–469), §18 (p. 476). OAI26BSD: Theorem 3.80 (p. 102), §3.7.5 (p. 103). Vas90: p. 158, the list of equivalent conditions for a semilocal ring.
- Checks tested: 33 Checks read; counts recomputed for 1.4 (three), 2.12 (five) and 2.13 (two), all equal to the README's; the others evaluated by hand in the adversarial table.
- Sibling citations checked: 184 on the needs lines, all headings present; 18 of them (Part V) reread in full at the new open head; the clauses of the hot, flight, tray, lens and air pages that the routes cite reread.
- Ownership: no roadmap on main, open head or board package states 1.4(a′) or the 17 sections, other than the design of RestrictionToSynchronizedIntervalsPartVII, whose §§0.27 and 0.28 say that they belong in this part; the consumer paragraph describes this correctly. No supplier addition is made (`additions.json` is empty) and the pull request changes only the package folder.
- Policy: no pull-request number, process word, machine path, `lemma`, `set_option`, gap or line-number locator in the README, the Lean file or the manifest.
- Filed text: 18 sections compared; departures: none.

## Not verifiable

- The four suppliers that exist only as accepted designs on the board (HyperfiniteLengthCategories, its Parts II and III, RestrictionToSynchronizedIntervalsPartIV): their section ids may still move when they are packaged; the citations hold against the designs as they are.
- The claim of the Conventions that the general form for every air α with AirPage(α) holds "by the same routes": the routes as written use the air only through AirPage (2)–(9), which I checked clause by clause; no formal development states that form.
- Whether the library's proofs compile: nothing was built, as the README says.

## Source issues

- none

## For the human reviewers

- Arrangement: the 17 sections correspond, in order, to the 21 files of openai/math that the filed text (board issue 42332) lists section by section; the order is forced by the needs lines except for 1.2 and 1.10.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3f3eda587b3be0038f6a74008ae1fc73311e4f4a", "job": "RT-RestrictionToSynchronizedIntervalsPartVI~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x72"} -->

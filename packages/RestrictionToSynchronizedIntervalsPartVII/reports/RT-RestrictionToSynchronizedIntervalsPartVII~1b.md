<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47519#issuecomment-8114662783 -->
Red team round 1 pass b (claude) of c32419f

Verdict: needs_changes

**Source independence:** 10 passages of the comparison section compared with 2 manuscripts at 12 locators, and 28 statements with the formal library; none shared (longest run in common is the four-word term "natural pair of cuts"); largest share OAI26lib, 29 of 41 locator lines; contents compared with OAI26lib, which is a folder of Lean files with no table of contents: the 25 filed sections correspond to its files in the order of their imports, which the needs lines force; no finding.

**Research link:** The rebased trial is the formal form of the interval between a natural pair of cuts in OpenAI 2026 (Theorem 16.13, Tate–Shafarevich preprint; Theorem 3.40, Birch–Swinnerton-Dyer preprint), used through Part VIII in the formal proofs for zeros and ranks of elliptic L-functions and finiteness of Ш; rests on the README Summary and those locators.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: every headline is a declaration of openai/math (Rebase/Roll.lean and the files it imports, read at commit 25d68c0). Field: mathematics (number theory). No source is refereed; no cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) 2.12(a) takes a Seat of z_b from 0.27(g), which gives the Seat only for rooted z

   An implementer of the edge page gets from the route of 2.12(a) ("e = liftBill(s, p, m, m′), a Seat, and the climb to the sky (0.27(g))", line 594) a Seat of z, and 2.12(a) asserts a Seat of z_b. The second is the stronger condition and the text supplies no step from one to the other.

   How I know. Layer 0 opens with "In 0.27 and 0.28, unless a statement says otherwise, z is rooted" (line 93), and 0.27(g) (line 152) says only "liftBill(s, p, m, m′) is a Seat", so it is a statement about rooted z, whose scale of moderation is d = bigger. z_b is not rooted and has d = basic (Conventions, "The span and the rebased plates"). A Seat is an exponent whose load is moderate at d (RestrictionSpacesOfStationsPartII §3.12), and moderate at bigger does not give moderate at basic: j = ⌈loft·n⌉ has load between loft and loft + 1/n, moderate at bigger and not at basic, since 1 ≺_v(basic) loft (RestrictionSpacesOfStationsPartII §1.1(b) and its first Check). The guards of RestrictionToSynchronizedIntervalsPartV §2.6(d) go from z_b to z only. The Seat of z_b is used: 2.12(d) needs twist(m′, e) valid for z_b to speak of verY′, and 2.13(d)–(e) take "a Seat e of z_b" from 2.12(a). The needs line of 2.12 lists nothing else that gives it (no RestrictionSpacesOfStationsPartIII §1.6).

   The claim itself is true, and the collection proves it in the general form: OAI26lib RB/Sky.lean states seat_liftBill for station parameters (live s, p in the menu, valid m and m′), and RB/Tide.lean, raise, applies it to the settings of the rebased plates with m and m′ valid there. The route of 0.27(g) uses nothing more than RestrictionSpacesOfStationsPartIII §1.6(d)–(e), which are stated for station parameters.

   Smallest repair: in 0.27(g) write "for station parameters, live s, p in the menu and valid modes m and m′, liftBill(s, p, m, m′) is a Seat" (the rest of (g) stays under the standing hypotheses), and in the route of 2.12(a) write "a Seat of z_b by 0.27(g) for the settings of z_b, m and m′ being valid for z_b; and the climb to the sky (0.27(g)) for z, m and m′ being valid for z". Tested on the instance: for z_b, s.t ≤ slotCap and rd are moderate at u < basic, so load(sepBill(s, p)) is moderate at basic, and load(gapBill(s, p, m′, m)) is moderate at basic by RestrictionSpacesOfStationsPartIII §1.6(e) read with d = basic; their sum is the load of liftBill.

**Summary.** One finding (P2), three small corrections and one format note. The finding is a hypothesis mismatch between 0.27(g) and its use in 2.12(a); the repair is two sentences. Everything else that was computed, opened in a supplier or opened in a source agrees with the text.

## C01 — The needs of 2.13 omit 2.6 and 2.7, which the shadow push in 2.13(d) uses

The route of 2.13(d) applies the shadow push of 0.27(d) to shadow′ at the widths x + floorWide and y + floorWide + |fare(p, e)|, "with ver₂′(s, p, 1) = id": this is the push for the plates z_b, and 0.27(d) asks its plates for ColdPage, SectionPage and TrayPage, that is 2.7(d), 2.6(b) and 2.11(b). (The collection does the same: RB/Emits.lean, muted, calls the push on the rebased plates.) The needs line of 2.13 (line 632) and the Dependencies of Layer 2 list 2.11 but neither 2.6 nor 2.7. No cycle arises, both being earlier; add "2.6; 2.7" to the needs line and to the sentence on 2.13 in the Dependencies.

In the same paragraph of the Dependencies, the Check of 2.12 uses TrayPage (10) and (2) of z_b, that is 2.11, and is not among the Checks listed there as using a section beyond the needs line.

## C02 — The injection inr is not in the list of spelled maps of VerticalFluxReduction §2.3

4.20(e) says "i = inr (spelled, VerticalFluxReduction §2.3)" and the supplier contract names "inr" among the closure properties of that section. The design of VerticalFluxReduction §2.3 lists id, 0, fst, snd, composites, pairings, sums, negatives, differences, products, eval, single, codiag and copi; it does not list inr. The map is spelled all the same, as the pairing ⟨0, id⟩ of two listed maps. Say so in 4.20(e) ("spelled as the pairing of 0 and id"), and drop "inr" from the list in the contract or replace it by "pairings (hence inr)".

## C03 — The scale u in the route of 2.16(a) is never introduced

"floorWide ≥ 2, as 1 ≺_v(u) floorWide" (line 696) uses the scale u of the settings (RestrictionSpacesOfStations §1.7(c)), which the Notation of z does not list, in a README where letters are otherwise accounted for one by one. Add u to the Notation, or write "the scale u of the settings (RestrictionSpacesOfStations §1.7(c))" at this place.

## N01 — One citation of the leakage under a map points at the zone form

In 4.19(f) the leakage "decreases under ey₂(s, q, y) (HyperfiniteLengthCategoriesPartIII §2.8)": §2.8(e) is the statement for zones and arrows; the statement for subobjects and maps is HyperfiniteLengthCategoriesPartIII §3.14(b). Either reads; the second is the one used.

## Verified sound

Counts: 0 declarations in `Suggested.lean` (it declares nothing; its docstring names the four headline theorems and their missing carriers, and matches the Summary and the bullet "Formal statements"); 29 README targets read (0.26–0.29, 1.1–1.5, 2.6–2.16, 3.17–3.18, 4.19–4.24, 5.25), every line of the README and of the Lean file; 12 manuscript locators verified; 250 declaration names of the locator lines verified in 49 library files; 52 Checks and 5 convention witnesses evaluated against the statements of their sections; 73 distinct supplier sections opened for 292 citations.

**Headline theorems and `Suggested.lean`.** The four headlines of the Summary are 1.5 with 2.6–2.16, 3.18(c), 4.21(e)/4.22(b)/4.23(g)/4.24(d) and 5.25. None is statable at the pins: neither pinned library has length categories at a scale, plates, traces or synchronised cuts (the Tau Ceti `TauCeti.SubquotientPresentation`, `TauCeti.SubquotientPresentation.MapsTo`, `TauCeti.SubquotientPresentation.mapInduced` and `CategoryTheory.length_eq_add_of_shortExact` exist at the pin in the files named and are abelian-category comparisons only). The numeric clauses 2.16(c), 4.21(f)–(h) and 4.24(e) name no object of the roadmap and are rightly kept out. No padding, no `set_option`, no `sorry`, no stand-in. No declaration, so there was no elaborated signature to compare.

**Mathlib names at the pin.** `Nat.floor_le` (Mathlib/Algebra/Order/Floor/Semiring.lean), `Int.natCast_floor_eq_floor` and `Int.abs_sub_lt_one_of_floor_eq_floor` (Mathlib/Algebra/Order/Floor/Ring.lean), `Real.log_two_gt_d9` (Mathlib/Analysis/Complex/ExponentialBounds.lean), `Real.log_le_sub_one_of_pos` (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean), `Submodule.mapQ`, `Submodule.ker_mapQ`, `Submodule.range_mapQ` (Mathlib/LinearAlgebra/Quotient/Basic.lean), `LinearMap.finrank_range_add_finrank_ker` (Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean), `Module.length_eq_add_of_exact` (Mathlib/RingTheory/Length.lean): all found with the statements the routes use.

**The adversarial pass** (statement; instances; values on each side; result; change).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.26 Checks, peers | bands (1, 2), (1 + ε, 2), t = 1; bands (1, 1 + ε), (1 + 2ε, 1 + 3ε) | ν differ by 1 − 1/(1 + ε) ≤ ε, ℓ by log(1 + ε) ≤ ε; second pair: max a = 1 + 2ε > min b = 1 + ε, μ = log(1 + ε) tiny | as stated | none |
| 0.27(a) toll | X = Y = Z = ℤ/3, f = x = y = id | kernel of (u, v) ↦ v − u is the diagonal; of v + u the antidiagonal, (1, 1) ↦ 2 ≠ 0 | as stated | none |
| 0.27(c) row₂ identity | codimension count | reduced zone of codimension 2B·mass(U)·res μ_s = dim knot₂(U, s, p) inside a zone of codimension dim row₂(T₂) ≥ dim knot₂(U, s, p) | equality forced | none |
| 0.27(f) | e = 0 | dim range = unit·B·res μ_s = dim Y(s, p, m) | consistent with HotPage (1) | none |
| 0.27(g) Seat | z_b with d = basic | load(liftBill) moderate at basic, but the statement is for rooted z | R01 | repair in R01 |
| 0.27(h), third claim | composition order in HotPage (14) | verY(m′ → twist(m′, e))∘fly(m, m′, A) = fly(m, twist(m′, e), vertical·A) | as stated | none |
| 0.28(a) saturation | k[t]/t², c = 1: f(e₁) = te₁, f(e₂) = e₂, U = V = ⟨e₁⟩; (ℤ/4)² at c = β = 2 | V ⊓ range f = ⟨te₁⟩ = f(U); at c = β: V ⊓ range f = V ≠ 0 = f(U); at c = 1 in the Check's model Im_1(Y) is not in range f | theorem holds, Check as stated | none |
| 0.28 Check, half roll on ℤ/4 | a² mod 4 | squares are 0, 1; 2 is not a square | as stated | none |
| 0.28(d), (e) at the full cut | U = top | dim glaze = unit·res(s.t·ν_t·log p) = dim Lens (LensPage (3)); D(Y, range powY) = unit·res(fare·ν_s), the complement of 0.27(f) | consistent | none |
| 0.29 Check | two rays id, id on k; two projections of k² | joint ranks 1 and 2; sums of ranks 2 and 2 | as stated | none |
| 1.1 Check, slots not live | a > 0, res(clamp μ_s) > 0 | dim Vy′(μ_s, p) = B·a·res(clamp μ_s) ≠ 0 | HotPage (18) needs the window | none |
| 1.2 Checks | x slim; x = 2·ledge | a·res x both sides; a·res(ledge) against 2a·res(ledge) | as stated | none |
| 1.4 Checks | tray′ = Im_(B/2), tray′ = Y₂′, tray′ = 0 | (3B/2)·aμ = (3/4)·2B·aμ; cost′ = (B/2)·aμ; −(3B/2)·aμ | as stated | none |
| 1.5 Check, the count | table rows | 3 + 4 + 4 + 3 + 2 + 4 = 20; 20 + 7 = 27, the count of RestrictionSpacesOfStationsPartII §2.7(a) | as stated | none |
| Pairs witness | bands (1, 2), (2, 4), (3, 6), p = 2 | t.a = 2¹·s.a, t.b = 2¹·s.b; 3 is no power of 2 | as stated | none |
| 2.6(b) | clauses (1)–(9) against RestrictionSpacesOfStationsPartII §3.8 | nine clauses, each covered; ledge < loft < v(bigger) < bar | as stated | none |
| 2.7(d), 2.8(b), 2.10(e), 2.11(b), 2.14(d), 2.15(d) | clause lists against the pages | 13, 12, 23, 14, 12, 13 clauses, each number covered once | complete; 9 + 13 + 12 + 23 + 14 + 1 + 1 + 13 + 12 = 98 | none |
| 2.8(a) mount rule | X = ℤ/p⁴, S = pX, T = X, B = 2 | dim Z − dim range g = 2 − 1; dim T − dim S = 4 − 3; a² ≡ p mod p⁴ has no solution | as stated | none |
| 2.9 Checks | e ≥ 0 at canon; j = 0 | cost′ = −a·res(fare·ν_s) ≤ 0, range of dimension B·aμ − a·res(fare·ν_s); c₀ = 0 | consistent with HotPage (21)–(23), TrayPage (7) | none |
| 2.11 Check | wide x | 2B·(a·res x − a·res μ_s) = dim V₂′ − dim Y₂′ | as stated | none |
| 2.12 statement against EdgePage | hypotheses | 2.12(d) has no hypothesis Flies(s, p, canon, canon, A); EdgePage has it | 2.12(d) is stronger, gives (e) | none |
| 2.14(a) and its Check | k², L₀ = K₀ = ke₁, f(e₁) = 0, f(e₂) = e₁, E = ke₂ | down_r(E) ⊓ ker f′ = k²/ke₁; down_r(E ⊓ ker f) = 0; K₀ ⊓ f(E) = ke₁, f(L₀ ⊓ E) = 0 | hypothesis needed, proof correct | none |
| 2.16(c) | a = μ = B = 1, T = 0; B = 2μ at T = 0 and T = 2B·aμ | 3/2 > 1; 3aμ² and aμ² against 4aμ² | as stated | none |
| 3.17(c) and Check | T = L, T = U | (L ⊓ v(x)) ⊔ L = L; (U ⊓ v(x)) ⊔ L = v′(x) | as stated | none |
| 3.18(a) and Check | k², ker f = ke₂, U₀ = ke₁ or ke₂, L₀ = 0 | bound 1 − 0 = 1 = rank f′; bound 1 − 1 = 0 | as stated | none |
| 3.18(c) | telescoping | mass L + (mass U − mass L) + (unit − mass U) = unit; spreads sum to D(knot(top), ker f) − 0 ≤ rank f | as stated, for every slot and prime | none |
| 4.20(a)–(c), (f) | derivation; f = g, i = id; w = dim | (c) is the sum of two instances of (b); equality at w = dim by rank–nullity | as stated | none |
| 4.21(f), (b) and Checks | N = 2, M = 5, x = 0.3, y = 0.45; N = 2, M = 4, x = 0, y = 2 | floors 0, 0, 0.15 < 0.5; floors 0 and 4 ≡ 0, 2 > 0.5 | as stated | none |
| 4.21(g) | N = 64; N = 2 | 2·4097⁵ ≈ 2.31·10¹⁸ ≤ 2⁶⁶ ≈ 7.38·10¹⁹; 6250 > 2048 | as stated | none |
| 4.21(h), (d) | band (1, 2), t = 1 | μ = 0.6931, ν = 0.5, self = 0.5298; 0.3466 ≤ 1.0597 | as stated | none |
| 4.21(e)(3) | target = K0·self/100 | μν + K0·self·(10⁻⁸ − 10⁻⁶) ≤ (2 − 990)·self | as stated | none |
| 4.22(b) | φ ≤ h; φ > h | gain ≥ 0; φ − h ≤ δh ≤ δφ, val(δφ) ≤ Ej_12^(2−k) | as stated | none |
| 4.23(a), (e) and Checks | I one point; the model of 2.14 | copair(0, v) both sides; f⁻¹K₀ = k² descends to ker f′ | as stated | none |
| 4.23(c), (d) | the two applications of 4.20 | costs match costCart at L, U, ⊥; floor + 50·target ≤ limit | as stated | none |
| 4.24(e), (b) and Checks | N = 100 instance; shift removed | 1.52 ≤ 1.58; u + ε = x + 2/N > v = x − 1/N | as stated | none |
| 4.24(c), (d) | not roomy: is c′.x a width; μ_s tiny | c′.x within 1/quoteMesh of x, so moderate at basic; res μ_s = 0, MM = v(x) × v(y) of height 0 | as stated | none |
| 5.25(c) against 0.29(b) | the quantifiers of SoundScan | three applications of 3.18(b), then 3.18(c); the hypothesis on the trials' flights unused | as stated | none |

**Supplier citations.** Every cited section exists and states what is used. In the table, "head" means the head of the supplier's open pull request and "design" its accepted design on the board; a note is written once for each cited section, at its first row, and a later row with the same use refers to it. RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII and PressureLawsAndTaggedPacketsPartIII were read at the heads of their open pull requests; HyperfiniteLengthCategories, its Parts II, III and VI, VerticalFluxReduction, RestrictionToSynchronizedIntervalsPartIII and RestrictionToSynchronizedIntervalsPartV in their accepted designs on the board (`packages/<Name>/design/README.md`). All eleven are earlier in the merge order. Parts II, IV and VI of this family are filed targets with no design, so Layer 0 states their statements here, each section saying where it belongs, and `additions.json` records the four; 0.27 and 0.28 agree with the filed text of Part VI at its §§10–13 and 16–17 (saturation with c < B, the power cost, the wind gap, Seat of liftBill), which I opened. No sibling or roadmap on main states the Layer 0 objects (searched for the sound scan, fluency, liftBill, glaze, peers and the winding map).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.26 | HyperfiniteLengthCategories §2.5 | yes (design) | yes | transfer of propositions and of equalities along the quotation |
| 0.26 | HyperfiniteLengthCategoriesPartII §1.1 | yes (design) | yes | the relations ≼, ≺, ≤ₐ, =ₐ at a scale |
| 0.26 | HyperfiniteLengthCategoriesPartII §1.2 | yes (design) | yes | scales, their values, moderate and tiny |
| 0.26 | HyperfiniteLengthCategoriesPartII §2.6 | yes (design) | yes | R_G, val and res with their laws |
| 0.26 | HyperfiniteLengthCategoriesPartIII §3.9 | yes (design) | yes | objects, views, subobjects, hulls; a pin lies in the zone of a subobject exactly when its view lies in it |
| 0.26 | HyperfiniteLengthCategoriesPartIII §3.13 | yes (design) | yes | injective, surjective; a surjection between objects of one dimension is bijective |
| 0.26 | RestrictionSpacesOfStations §1.6 | yes (head) | yes | stamps with b ≤ 2a; (b) 0 < ℓ < 1, μ/b ≤ ν ≤ μ/a, tν/2 ≤ self ≤ 2t²/a |
| 0.26 | RestrictionSpacesOfStations §5.19 | yes (head) | yes | (a) ht additive on products; (b) grading on pairs with rebate; (c) height 0; (d) every weight |
| 0.26 | RestrictionSpacesOfStationsPartII §1.1 | yes (head) | yes | widths, live (independent of roomy), floorWide, slotCap, loft, ledge; (b) the gaps; (c) μ_s < floorWide |
| 0.26 | RestrictionSpacesOfStationsPartII §3.8 | yes (head) | yes | SectionPage, clauses (1)–(9) as used |
| 0.26 | RestrictionSpacesOfStationsPartII §3.9 | yes (head) | yes | ColdPage, clauses (1)–(13) as used |
| 0.26 | RestrictionSpacesOfStationsPartII §3.13 | yes (head) | yes | MM, emit, booked; MaskPage; PricePage (1) and (2) |
| 0.26 | RestrictionSpacesOfStationsPartII §3.16 | yes (head) | yes | Pages = the nine classes, 98 clauses |
| 0.26 | RestrictionSpacesOfStationsPartIII §1.3 | yes (head) | yes | (a) vx acts on views through track |
| 0.26 | RestrictionSpacesOfStationsPartIII §1.4 | yes (head) | yes | (a) br(s, 0) = 0, ver(s, 1) = id, ver(s, A) bijective for Cheap and Full A |
| 0.26 | RestrictionSpacesOfStationsPartIII §1.5 | yes (head) | yes | (a) ev onto above μ_s; (b) resX onto; (d) dim X(s) = unit·res μ_s; (e) injective at total width |
| 0.27 | HyperfiniteLengthCategoriesPartII §4.13 | yes (design) | yes | (e): telescoping and the two monotone forms for moderate n |
| 0.27 | HyperfiniteLengthCategoriesPartIII §2.7 | yes (design) | yes | leakage D, modularity, equality of nested zones of one dimension |
| 0.27 | HyperfiniteLengthCategoriesPartIII §3.9 | yes (design) | yes | as in its first row |
| 0.27 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (design) | yes | maps, images, kernels; (c) rank–nullity on every subobject |
| 0.27 | HyperfiniteLengthCategoriesPartIII §3.13 | yes (design) | yes | as in its first row |
| 0.27 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes (head) | yes | (c) approximation at the embeddings above one place, small at the others |
| 0.27 | RestrictionSpacesOfStations §1.4 | yes (head) | yes | kits and their coordinate bounds |
| 0.27 | RestrictionSpacesOfStations §5.17 | yes (head) | yes | (a) reduction data, f(red_p U) ≤ red_p V; (b) the height of a gauge is a weight, grading with rebate |
| 0.27 | RestrictionSpacesOfStations §5.18 | yes (head) | yes | (c) reductions of products |
| 0.27 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes | fare, load, Pass, Full, CheapB, OkLocal, asHigh; (d) step with fare(p, step(p, x)) ≈_G x |
| 0.27 | RestrictionSpacesOfStationsPartII §1.6 | yes (head) | yes | modes, twist, validity at d; (b) load additive, fare = load·log p |
| 0.27 | RestrictionSpacesOfStationsPartII §3.8 | yes (head) | yes | as in its first row |
| 0.27 | RestrictionSpacesOfStationsPartII §3.9 | yes (head) | yes | as in its first row |
| 0.27 | RestrictionSpacesOfStationsPartII §3.10 | yes (head) | yes | FlightPage, clauses (1)–(12); coherent; sepBill and ratioBill |
| 0.27 | RestrictionSpacesOfStationsPartII §3.11 | yes (head) | yes | HotPage, clauses (1)–(23) as used; (18) for slots that are not live |
| 0.27 | RestrictionSpacesOfStationsPartII §3.12 | yes (head) | yes | Seat, unwind, Mounts, edge; TrayPage (1)–(14); EdgePage |
| 0.27 | RestrictionSpacesOfStationsPartII §5.19 | yes (head) | yes | (a) plus slots; (b) onDouble, onMiddle; (c) airs and AirPage (1)–(9) |
| 0.27 | RestrictionSpacesOfStationsPartII §5.20 | yes (head) | yes | (a) drips and mounts; (b) wraps of length B |
| 0.27 | RestrictionSpacesOfStationsPartIII §1.2 | yes (head) | yes | (a) vertical(p, A) = atPrime(p, vert A), OkLocal and centrality |
| 0.27 | RestrictionSpacesOfStationsPartIII §1.3 | yes (head) | yes | as in its first row |
| 0.27 | RestrictionSpacesOfStationsPartIII §1.4 | yes (head) | yes | as in its first row |
| 0.27 | RestrictionSpacesOfStationsPartIII §1.6 | yes (head) | yes | (a), (b) flights; (d) sepBill and the toll; (e) gapBill moderate at d for station parameters; (f) Sub |
| 0.27 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | restrict, mass, Sync (1)–(6), RadixSync; the Check on the zero cut |
| 0.27 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | mesh parameters, Rooted (1)–(10), watered, spans, gain, pays, mints, rebased sheets; (f) |
| 0.27 | RestrictionToSynchronizedIntervalsPartIII §1.2 | yes (design) | yes | (d) inner points of a pencil |
| 0.27 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (design) | yes | Preliminaries, Definition of bind₂ and bind; (a), (b) |
| 0.27 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | Definition of knot₂ and knot; (b)–(e) |
| 0.28 | HyperfiniteLengthCategories §4.11 | yes (design) | yes | closure rules of legality |
| 0.28 | HyperfiniteLengthCategoriesPartIII §2.7 | yes (design) | yes | as in its first row |
| 0.28 | HyperfiniteLengthCategoriesPartIII §2.8 | yes (design) | yes | D monotone in its first and antitone in its second argument; (e) D(f U, f V) ≤ D(U, V) |
| 0.28 | HyperfiniteLengthCategoriesPartIII §3.10 | yes (design) | yes | descending wire arrows; binary products with dim(U × V) = dim U + dim V |
| 0.28 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (design) | yes | as in its first row |
| 0.28 | HyperfiniteLengthCategoriesPartIII §3.14 | yes (design) | yes | subobjects as objects, quotients; (b) leakage under maps |
| 0.28 | RestrictionSpacesOfStations §2.8 | yes (head) | yes | rolling actions for every t ∈ R_G, every zone stable |
| 0.28 | RestrictionSpacesOfStations §2.9 | yes (head) | yes | free bars: (a) dimensions and roll images; (c) Nakayama |
| 0.28 | RestrictionSpacesOfStations §2.10 | yes (head) | yes | (c) freeness of kernels and images of free bars |
| 0.28 | RestrictionSpacesOfStations §3.11 | yes (head) | yes | projectors and radial views with slices |
| 0.28 | RestrictionSpacesOfStationsPartII §1.1 | yes (head) | yes | as in its first row |
| 0.28 | RestrictionSpacesOfStationsPartII §1.6 | yes (head) | yes | as in its first row |
| 0.28 | RestrictionSpacesOfStationsPartII §3.11 | yes (head) | yes | as in its first row |
| 0.28 | RestrictionSpacesOfStationsPartII §3.12 | yes (head) | yes | as in its first row |
| 0.28 | RestrictionSpacesOfStationsPartII §3.14 | yes (head) | yes | DigitPage, clauses (1)–(13) as used |
| 0.28 | RestrictionSpacesOfStationsPartII §3.15 | yes (head) | yes | LensPage, clauses (1)–(12) as used |
| 0.28 | RestrictionSpacesOfStationsPartII §5.20 | yes (head) | yes | as in its first row |
| 0.28 | RestrictionSpacesOfStationsPartIII §1.6 | yes (head) | yes | as in its first row |
| 0.28 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | as in its first row |
| 0.28 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | as in its first row |
| 0.28 | RestrictionToSynchronizedIntervalsPartV §2.6 | yes (design) | yes | (a) arcs and shares; (c) Slim; (d) the guards, between the settings of z_b and of z |
| 0.28 | RestrictionToSynchronizedIntervalsPartV §2.8 | yes (design) | yes | (f) the exact balance on arcs |
| 0.28 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | as in its first row |
| 0.28 | RestrictionToSynchronizedIntervalsPartV §2.10 | yes (design) | yes | (a) tight intervals; (b) tightening; (c) reeds; (d) for synchronised cuts |
| 0.29 | HyperfiniteLengthCategories §4.9 | yes (design) | yes | spaces, plots and legal elements |
| 0.29 | HyperfiniteLengthCategories §4.11 | yes (design) | yes | as in its first row |
| 0.29 | HyperfiniteLengthCategoriesPartII §2.7 | yes (design) | yes | legal residue families; small types in (d) |
| 0.29 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (design) | yes | as in its first row |
| 0.29 | HyperfiniteLengthCategoriesPartIII §4.15 | yes (design) | yes | hyperfinite products, eval and pi |
| 0.29 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes | as in its first row |
| 0.29 | RestrictionSpacesOfStationsPartII §1.6 | yes (head) | yes | as in its first row |
| 0.29 | RestrictionSpacesOfStationsPartII §2.7 | yes (head) | yes | (a) the 27 operations; (b) Pairing with t.a = p^k·s.a, t.b = p^k·s.b |
| 0.29 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | as in its first row |
| 0.29 | RestrictionSpacesOfStationsPartIII §2.13 | yes (head) | yes | rolling families, soundness, the gain law, the mesh law (1)–(6), the upgrade; (f) |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.9 | yes (design) | yes | as in its first row |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.14 | yes (design) | yes | as in its first row |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.14 | yes (design) | yes | sectors, obj(s) = hi/lo, (a) dim obj(s) = dim hi − dim lo; (d) gain_s |
| 1.1 | RestrictionSpacesOfStationsPartII §1.4 | yes (head) | yes | (b) sheets, den₂, films, windows; (c) free bars of mass dim V(x) |
| 1.1 | RestrictionSpacesOfStationsPartII §2.7 | yes (head) | yes | as in its first row |
| 1.1 | RestrictionSpacesOfStationsPartII §3.11 | yes (head) | yes | as in its first row |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | as in its first row |
| 1.1 | RestrictionToSynchronizedIntervalsPartV §1.3 | yes (design) | yes | (a) restriction and push-forward; (b) products; (c) many targets; (d) stitches and anchors |
| 1.1 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | as in its first row |
| 1.2 | RestrictionSpacesOfStations §5.19 | yes (head) | yes | as in its first row |
| 1.2 | RestrictionSpacesOfStationsPartII §1.4 | yes (head) | yes | as in its first row |
| 1.2 | RestrictionSpacesOfStationsPartII §3.8 | yes (head) | yes | as in its first row |
| 1.2 | RestrictionSpacesOfStationsPartII §5.20 | yes (head) | yes | as in its first row |
| 1.2 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | as in its first row |
| 1.2 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | as in its first row |
| 1.2 | RestrictionToSynchronizedIntervalsPartV §1.3 | yes (design) | yes | as in its first row |
| 1.2 | RestrictionToSynchronizedIntervalsPartV §1.4 | yes (design) | yes | (a) mounting ported maps, drips; (b) rolls, free quotients and wraps under descent |
| 1.2 | RestrictionToSynchronizedIntervalsPartV §2.6 | yes (design) | yes | as in its first row |
| 1.2 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (design) | yes | as in its first row |
| 1.3 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes | as in its first row |
| 1.3 | RestrictionSpacesOfStationsPartII §2.7 | yes (head) | yes | as in its first row |
| 1.3 | RestrictionSpacesOfStationsPartII §3.10 | yes (head) | yes | as in its first row |
| 1.3 | RestrictionSpacesOfStationsPartII §3.15 | yes (head) | yes | as in its first row |
| 1.3 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | as in its first row |
| 1.3 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | as in its first row |
| 1.4 | RestrictionSpacesOfStationsPartII §3.12 | yes (head) | yes | as in its first row |
| 1.4 | RestrictionSpacesOfStationsPartII §5.20 | yes (head) | yes | as in its first row |
| 1.4 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | as in its first row |
| 1.4 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | (a) uniqueness, sums, composites; (b) image, kernel, range, bijection rules; (c) projectors; (d) the descended map |
| 1.4 | RestrictionToSynchronizedIntervalsPartV §1.3 | yes (design) | yes | as in its first row |
| 1.4 | RestrictionToSynchronizedIntervalsPartV §2.6 | yes (design) | yes | as in its first row |
| 1.4 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | as in its first row |
| 1.5 | RestrictionSpacesOfStationsPartII §1.1 | yes (head) | yes | as in its first row |
| 1.5 | RestrictionSpacesOfStationsPartII §2.7 | yes (head) | yes | as in its first row |
| 1.5 | RestrictionSpacesOfStationsPartII §3.12 | yes (head) | yes | as in its first row |
| 1.5 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | as in its first row |
| 1.5 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | as in its first row |
| 1.5 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | as in its first row |
| 1.5 | RestrictionToSynchronizedIntervalsPartV §2.6 | yes (design) | yes | as in its first row |
| 1.5 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (design) | yes | as in its first row |
| 1.5 | RestrictionToSynchronizedIntervalsPartV §2.8 | yes (design) | yes | as in its first row |
| 1.5 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | as in its first row |
| 1.5 | RestrictionToSynchronizedIntervalsPartV §2.10 | yes (design) | yes | as in its first row |
| 2.6 | HyperfiniteLengthCategoriesPartII §2.6 | yes (design) | yes | as in its first row |
| 2.6 | RestrictionSpacesOfStations §5.17 | yes (head) | yes | as in its first row |
| 2.6 | RestrictionSpacesOfStations §5.19 | yes (head) | yes | as in its first row |
| 2.6 | RestrictionSpacesOfStationsPartII §1.1 | yes (head) | yes | as in its first row |
| 2.6 | RestrictionSpacesOfStationsPartII §3.8 | yes (head) | yes | as in its first row |
| 2.6 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | as in its first row |
| 2.6 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | as in its first row |
| 2.6 | RestrictionToSynchronizedIntervalsPartV §1.1 | yes (design) | yes | (c) dim r(D) = dim(D ⊓ U) − dim(D ⊓ L), dim X′ − dim r(D) through the leakage |
| 2.6 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | as in its first row |
| 2.6 | RestrictionToSynchronizedIntervalsPartV §1.3 | yes (design) | yes | as in its first row |
| 2.6 | RestrictionToSynchronizedIntervalsPartV §1.4 | yes (design) | yes | as in its first row |
| 2.6 | RestrictionToSynchronizedIntervalsPartV §2.6 | yes (design) | yes | as in its first row |
| 2.6 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (design) | yes | as in its first row |
| 2.7 | HyperfiniteLengthCategoriesPartII §4.12 | yes (design) | yes | small types, light sets and residue sums |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.13 | yes (design) | yes | as in its first row |
| 2.7 | HyperfiniteLengthCategoriesPartIII §4.17 | yes (design) | yes | weights; (c) dim is a weight; (d) dim Π = Σ dim |
| 2.7 | RestrictionSpacesOfStations §3.11 | yes (head) | yes | as in its first row |
| 2.7 | RestrictionSpacesOfStationsPartII §3.9 | yes (head) | yes | as in its first row |
| 2.7 | RestrictionSpacesOfStationsPartIII §1.5 | yes (head) | yes | as in its first row |
| 2.7 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | as in its first row |
| 2.7 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | as in its first row |
| 2.7 | RestrictionToSynchronizedIntervalsPartV §1.3 | yes (design) | yes | as in its first row |
| 2.7 | RestrictionToSynchronizedIntervalsPartV §1.5 | yes (design) | yes | (a) the hem rule; (b) the cold balance |
| 2.7 | RestrictionToSynchronizedIntervalsPartV §2.10 | yes (design) | yes | as in its first row |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (design) | yes | as in its first row |
| 2.8 | RestrictionSpacesOfStations §2.8 | yes (head) | yes | as in its first row |
| 2.8 | RestrictionSpacesOfStations §2.9 | yes (head) | yes | as in its first row |
| 2.8 | RestrictionSpacesOfStationsPartII §3.10 | yes (head) | yes | as in its first row |
| 2.8 | RestrictionSpacesOfStationsPartII §3.11 | yes (head) | yes | as in its first row |
| 2.8 | RestrictionSpacesOfStationsPartII §3.12 | yes (head) | yes | as in its first row |
| 2.8 | RestrictionSpacesOfStationsPartII §5.20 | yes (head) | yes | as in its first row |
| 2.8 | RestrictionSpacesOfStationsPartIII §1.6 | yes (head) | yes | as in its first row |
| 2.8 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | as in its first row |
| 2.8 | RestrictionToSynchronizedIntervalsPartV §1.4 | yes (design) | yes | as in its first row |
| 2.8 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | as in its first row |
| 2.9 | RestrictionSpacesOfStations §2.9 | yes (head) | yes | as in its first row |
| 2.9 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes | as in its first row |
| 2.9 | RestrictionSpacesOfStationsPartII §1.6 | yes (head) | yes | as in its first row |
| 2.9 | RestrictionSpacesOfStationsPartII §3.12 | yes (head) | yes | as in its first row |
| 2.9 | RestrictionToSynchronizedIntervalsPartV §1.1 | yes (design) | yes | as in its first row |
| 2.9 | RestrictionToSynchronizedIntervalsPartV §1.4 | yes (design) | yes | as in its first row |
| 2.10 | RestrictionSpacesOfStations §2.9 | yes (head) | yes | as in its first row |
| 2.10 | RestrictionSpacesOfStationsPartII §3.11 | yes (head) | yes | as in its first row |
| 2.10 | RestrictionSpacesOfStationsPartIII §1.6 | yes (head) | yes | as in its first row |
| 2.10 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | as in its first row |
| 2.10 | RestrictionToSynchronizedIntervalsPartV §1.4 | yes (design) | yes | as in its first row |
| 2.10 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | as in its first row |
| 2.10 | RestrictionToSynchronizedIntervalsPartV §2.10 | yes (design) | yes | as in its first row |
| 2.11 | RestrictionSpacesOfStationsPartII §3.12 | yes (head) | yes | as in its first row |
| 2.11 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | as in its first row |
| 2.11 | RestrictionToSynchronizedIntervalsPartV §1.3 | yes (design) | yes | as in its first row |
| 2.11 | RestrictionToSynchronizedIntervalsPartV §1.4 | yes (design) | yes | as in its first row |
| 2.11 | RestrictionToSynchronizedIntervalsPartV §1.5 | yes (design) | yes | as in its first row |
| 2.11 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | as in its first row |
| 2.12 | RestrictionSpacesOfStations §2.10 | yes (head) | yes | as in its first row |
| 2.12 | RestrictionSpacesOfStationsPartII §3.11 | yes (head) | yes | as in its first row |
| 2.12 | RestrictionSpacesOfStationsPartII §3.12 | yes (head) | yes | as in its first row |
| 2.12 | RestrictionSpacesOfStationsPartII §5.19 | yes (head) | yes | as in its first row |
| 2.12 | RestrictionSpacesOfStationsPartII §5.20 | yes (head) | yes | as in its first row |
| 2.12 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | as in its first row |
| 2.12 | RestrictionToSynchronizedIntervalsPartV §1.4 | yes (design) | yes | as in its first row |
| 2.12 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | as in its first row |
| 2.13 | RestrictionSpacesOfStationsPartII §3.12 | yes (head) | yes | as in its first row |
| 2.13 | RestrictionSpacesOfStationsPartII §3.13 | yes (head) | yes | as in its first row |
| 2.13 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | as in its first row |
| 2.13 | RestrictionToSynchronizedIntervalsPartV §1.3 | yes (design) | yes | as in its first row |
| 2.13 | RestrictionToSynchronizedIntervalsPartV §1.5 | yes (design) | yes | as in its first row |
| 2.14 | RestrictionSpacesOfStationsPartII §1.1 | yes (head) | yes | as in its first row |
| 2.14 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes | as in its first row |
| 2.14 | RestrictionSpacesOfStationsPartII §1.6 | yes (head) | yes | as in its first row |
| 2.14 | RestrictionSpacesOfStationsPartII §3.15 | yes (head) | yes | as in its first row |
| 2.14 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | as in its first row |
| 2.15 | RestrictionSpacesOfStationsPartII §3.11 | yes (head) | yes | as in its first row |
| 2.15 | RestrictionSpacesOfStationsPartII §3.14 | yes (head) | yes | as in its first row |
| 2.15 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | as in its first row |
| 2.15 | RestrictionToSynchronizedIntervalsPartV §1.4 | yes (design) | yes | as in its first row |
| 2.15 | RestrictionToSynchronizedIntervalsPartV §2.6 | yes (design) | yes | as in its first row |
| 2.15 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (design) | yes | as in its first row |
| 2.15 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | as in its first row |
| 2.16 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (design) | yes | as in its first row |
| 2.16 | HyperfiniteLengthCategoriesPartIII §3.13 | yes (design) | yes | as in its first row |
| 2.16 | RestrictionSpacesOfStationsPartII §1.1 | yes (head) | yes | as in its first row |
| 2.16 | RestrictionSpacesOfStationsPartIII §2.11 | yes (head) | yes | GoodCut (1)–(8), Total (1)–(4), Bounded (1)–(6), limit, MeshSale |
| 2.16 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | as in its first row |
| 3.17 | HyperfiniteLengthCategoriesPartIII §2.7 | yes (design) | yes | as in its first row |
| 3.17 | HyperfiniteLengthCategoriesPartIII §3.9 | yes (design) | yes | as in its first row |
| 3.17 | RestrictionSpacesOfStations §5.19 | yes (head) | yes | as in its first row |
| 3.17 | RestrictionSpacesOfStationsPartII §5.19 | yes (head) | yes | as in its first row |
| 3.17 | RestrictionSpacesOfStationsPartIII §2.7 | yes (head) | yes | grids, grid motors, grid actions |
| 3.17 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | as in its first row |
| 3.17 | RestrictionSpacesOfStationsPartIII §2.11 | yes (head) | yes | as in its first row |
| 3.17 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | as in its first row |
| 3.17 | RestrictionToSynchronizedIntervalsPartV §1.1 | yes (design) | yes | as in its first row |
| 3.17 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | as in its first row |
| 3.17 | RestrictionToSynchronizedIntervalsPartV §1.3 | yes (design) | yes | as in its first row |
| 3.17 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (design) | yes | as in its first row |
| 3.17 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | as in its first row |
| 3.18 | HyperfiniteLengthCategoriesPartIII §2.8 | yes (design) | yes | as in its first row |
| 3.18 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (design) | yes | as in its first row |
| 3.18 | RestrictionSpacesOfStationsPartII §3.8 | yes (head) | yes | as in its first row |
| 3.18 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | as in its first row |
| 3.18 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | as in its first row |
| 3.18 | RestrictionToSynchronizedIntervalsPartV §1.1 | yes (design) | yes | as in its first row |
| 3.18 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | as in its first row |
| 4.19 | HyperfiniteLengthCategoriesPartIII §2.7 | yes (design) | yes | as in its first row |
| 4.19 | HyperfiniteLengthCategoriesPartIII §2.8 | yes (design) | yes | as in its first row |
| 4.19 | RestrictionSpacesOfStations §5.17 | yes (head) | yes | as in its first row |
| 4.19 | RestrictionSpacesOfStations §5.19 | yes (head) | yes | as in its first row |
| 4.19 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes | as in its first row |
| 4.19 | RestrictionSpacesOfStationsPartII §1.4 | yes (head) | yes | as in its first row |
| 4.19 | RestrictionSpacesOfStationsPartII §3.8 | yes (head) | yes | as in its first row |
| 4.19 | RestrictionSpacesOfStationsPartII §3.9 | yes (head) | yes | as in its first row |
| 4.19 | RestrictionSpacesOfStationsPartII §5.19 | yes (head) | yes | as in its first row |
| 4.19 | RestrictionSpacesOfStationsPartIII §1.1 | yes (head) | yes | (a) scalar(x) is Full for x ≠ 0 |
| 4.19 | RestrictionSpacesOfStationsPartIII §1.4 | yes (head) | yes | as in its first row |
| 4.19 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | as in its first row |
| 4.19 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | as in its first row |
| 4.19 | RestrictionToSynchronizedIntervalsPartV §1.5 | yes (design) | yes | as in its first row |
| 4.19 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (design) | yes | as in its first row |
| 4.19 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | as in its first row |
| 4.20 | HyperfiniteLengthCategoriesPartIII §3.10 | yes (design) | yes | as in its first row |
| 4.20 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (design) | yes | as in its first row |
| 4.20 | HyperfiniteLengthCategoriesPartIII §4.17 | yes (design) | yes | as in its first row |
| 4.20 | RestrictionSpacesOfStations §5.17 | yes (head) | yes | as in its first row |
| 4.20 | RestrictionSpacesOfStations §5.19 | yes (head) | yes | as in its first row |
| 4.20 | RestrictionSpacesOfStationsPartIII §1.5 | yes (head) | yes | as in its first row |
| 4.20 | RestrictionSpacesOfStationsPartIII §2.8 | yes (head) | yes | emitCols as the copair used in 4.20(d) |
| 4.20 | RestrictionSpacesOfStationsPartIII §2.9 | yes (head) | yes | quotes, clients, bought, target, cashBound, carts, costCart, nets; (e); the Check that clients exist |
| 4.20 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (design) | yes | as in its first row |
| 4.20 | VerticalFluxReduction §2.3 | yes (design) | yes | spellings and their closure; inr is not listed, it is the pairing of 0 and id (C02) |
| 4.21 | HyperfiniteLengthCategories §2.5 | yes (design) | yes | as in its first row |
| 4.21 | HyperfiniteLengthCategoriesPartII §5.14 | yes (design) | yes | (d) Slack_i decreasing in i with Slack_0 = Q_K; (e) Ej_j increasing with Ej_0 = Q_K |
| 4.21 | RestrictionSpacesOfStations §1.6 | yes (head) | yes | as in its first row |
| 4.21 | RestrictionSpacesOfStations §1.7 | yes (head) | yes | (b) 1 ≤ K0 ≼ 1; (c) settings, n > 0, 1 ≺_v(u) bar |
| 4.21 | RestrictionSpacesOfStationsPartII §1.1 | yes (head) | yes | as in its first row |
| 4.21 | RestrictionSpacesOfStationsPartIII §2.9 | yes (head) | yes | as in its first row |
| 4.21 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | as in its first row |
| 4.21 | RestrictionSpacesOfStationsPartIII §2.13 | yes (head) | yes | as in its first row |
| 4.22 | HyperfiniteLengthCategoriesPartII §1.1 | yes (design) | yes | as in its first row |
| 4.22 | HyperfiniteLengthCategoriesPartII §2.6 | yes (design) | yes | as in its first row |
| 4.22 | HyperfiniteLengthCategoriesPartII §5.14 | yes (design) | yes | as in its first row |
| 4.22 | RestrictionSpacesOfStationsPartII §3.8 | yes (head) | yes | as in its first row |
| 4.22 | RestrictionSpacesOfStationsPartIII §2.9 | yes (head) | yes | as in its first row |
| 4.22 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | as in its first row |
| 4.22 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | as in its first row |
| 4.22 | RestrictionSpacesOfStationsPartIII §2.13 | yes (head) | yes | as in its first row |
| 4.23 | HyperfiniteLengthCategoriesPartII §1.1 | yes (design) | yes | as in its first row |
| 4.23 | HyperfiniteLengthCategoriesPartII §5.14 | yes (design) | yes | as in its first row |
| 4.23 | HyperfiniteLengthCategoriesPartIII §4.15 | yes (design) | yes | as in its first row |
| 4.23 | HyperfiniteLengthCategoriesPartIII §4.16 | yes (design) | yes | codiagonal, hyperfinite sums, copi |
| 4.23 | RestrictionSpacesOfStations §5.19 | yes (head) | yes | as in its first row |
| 4.23 | RestrictionSpacesOfStationsPartIII §1.4 | yes (head) | yes | as in its first row |
| 4.23 | RestrictionSpacesOfStationsPartIII §2.9 | yes (head) | yes | as in its first row |
| 4.23 | RestrictionSpacesOfStationsPartIII §2.11 | yes (head) | yes | as in its first row |
| 4.23 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | as in its first row |
| 4.23 | RestrictionSpacesOfStationsPartIII §2.13 | yes (head) | yes | as in its first row |
| 4.23 | RestrictionToSynchronizedIntervalsPartV §1.1 | yes (design) | yes | as in its first row |
| 4.23 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | as in its first row |
| 4.23 | RestrictionToSynchronizedIntervalsPartV §1.3 | yes (design) | yes | as in its first row |
| 4.23 | VerticalFluxReduction §2.3 | yes (design) | yes | as in its first row |
| 4.24 | HyperfiniteLengthCategoriesPartII §1.1 | yes (design) | yes | as in its first row |
| 4.24 | HyperfiniteLengthCategoriesPartII §1.2 | yes (design) | yes | as in its first row |
| 4.24 | HyperfiniteLengthCategoriesPartII §5.14 | yes (design) | yes | as in its first row |
| 4.24 | RestrictionSpacesOfStationsPartII §1.1 | yes (head) | yes | as in its first row |
| 4.24 | RestrictionSpacesOfStationsPartII §3.8 | yes (head) | yes | as in its first row |
| 4.24 | RestrictionSpacesOfStationsPartII §3.13 | yes (head) | yes | as in its first row |
| 4.24 | RestrictionSpacesOfStationsPartIII §1.5 | yes (head) | yes | as in its first row |
| 4.24 | RestrictionSpacesOfStationsPartIII §2.9 | yes (head) | yes | as in its first row |
| 4.24 | RestrictionSpacesOfStationsPartIII §2.11 | yes (head) | yes | as in its first row |
| 4.24 | RestrictionSpacesOfStationsPartIII §2.13 | yes (head) | yes | as in its first row |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | as in its first row |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.13 | yes (head) | yes | as in its first row |

**Dependency and section checks.** The dependency check, run on the README against the merge order, prints `depcheck: 164 roadmaps, 935 edges, 0 problem(s)`: no UPWARD, CYCLE or `moved:` line. The section check prints `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line), reading the four suppliers that are open pull requests at their heads. Every cross-roadmap citation on a needs line or in a Dependencies paragraph carries the roadmap's full name and a section sign.

**Sources.** OAI26TSF: Definition 16.12 and Theorem 16.13 on printed p. 443 (OAI26TSF lines 22089 and 22096; the hypothesis that the primes of the menu are uniformly moderate is there), Definition 18.2 and Proposition 18.3 on p. 477 (lines 23806 and 23822), Definition 18.9 on p. 489 (line 24496, where the word "wrapper" is the manuscript's), Theorem 18.10 on p. 490 (line 24504). OAI26BSD: Definition 3.39 and Theorem 3.40 on p. 56 (lines 2739 and 2746), the block elimination in the proof on p. 57 (line 2797), Theorem 3.80 on p. 102 (line 5046) with the restriction of a predicate to an interval on p. 103 (line 5093), Definition 3.81 on p. 104 (line 5155). OAI26lib: each of the 250 declaration names in the 29 locator lines is declared in the file named (49 files, read at commit 25d68c0), and the statements of roll, roll_sound, roll_soundScan, SoundScan, Peer, Plates.MM_peer, seat_liftBill, raise, Frames.rank_stripe, current, fill, fee_bound, Wants, buy_gap, Net.fills, upgrade, hi_safe, prox_std, net_exists, slot_waste, guard_gen, guard_floor, clear_shadow, Span.amount_le, Watered.gainLaw, value, sale and half_joint were compared with the README: same hypotheses and conclusions, except where the README says it differs (the form for every air) and at R01.

**Policy.** The pull request changes only the package folder (README, Suggested.lean, additions.json, metadata.toml, sources.toml and two reports). No pull-request number, machine path, line-of-extraction locator, `lemma`, `set_option` or algorithm in the README, the Lean file or the manifest.

**Filed text.** Compared with the filed text of board issue 42333, section by section: its opening paragraphs (scope, pages of the rebased trial, standing hypotheses, statuses and classification, owned elsewhere, notation), its §§1–25 and its paragraph on the manuscripts. Each statement is carried with its hypotheses, constants and status. Reworded only: Wraps is named Pairs, relations are traces, slices are proj. Cited to their owner and checked there: §21(a) (the client, RestrictionSpacesOfStationsPartIII §2.9, its Check) and the zero cut of §18(c) (RestrictionSpacesOfStationsPartIII §2.10, its Check), both `corrected: F04` of the second review of the package; the hypothesis of uniformly moderate primes in the comparison with Theorem 16.13, `corrected: F03` of the same review, which the manuscript bears out. The citation for clauses (5) and (6) of the mesh law moved from §2.9(e) to §2.13(f) of the same supplier, where those two clauses are stated. §12(b) and §13(c), filed for the air that Rooted provides, are stated for every air with the air page, that air among them. Citations of Parts II, IV and VI follow their text to 0.29, 0.26, 0.27 and 0.28.

Filed text: 25 sections compared (with the opening paragraphs and the paragraph on the manuscripts); departures: none

Source independence: 10 passages of the comparison section compared with 2 manuscripts at 12 locators, and 28 statements with the formal library; none shared (longest run in common is the four-word term "natural pair of cuts"); largest share OAI26lib, 29 of 41 locator lines; contents compared with OAI26lib, which is a folder of Lean files with no table of contents: the 25 filed sections correspond to its files in the order of their imports, which the needs lines force; no finding.

Research link: The rebased trial is the formal form of the interval between a natural pair of cuts in OpenAI 2026 (Theorem 16.13, Tate–Shafarevich preprint; Theorem 3.40, Birch–Swinnerton-Dyer preprint), used through Part VIII in the formal proofs for zeros and ranks of elliptic L-functions and finiteness of Ш; rests on the README Summary and those locators.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: every headline is a declaration of openai/math (Rebase/Roll.lean and the files it imports, read at commit 25d68c0). Field: mathematics (number theory). No source is refereed; no cited author matches the pull request's author.

## Beyond the filed text

Layer 0 (0.26–0.29), restating what Parts II, IV and VI of the family are filed to state; the clauses 2.16(c), 4.20(f), 4.21(f)–(h) and 4.24(e); the form of 0.27 for every air; the Checks, the conventions with witnesses and the table of words with two meanings. Each was reviewed above; R01 concerns 0.27(g).

## Not verifiable

- The seven suppliers that have no content pull request (HyperfiniteLengthCategories and its Parts II, III and VI, VerticalFluxReduction, RestrictionToSynchronizedIntervalsPartIII, RestrictionToSynchronizedIntervalsPartV) were read as accepted designs on the board, not as packaged text; section ids and statements can still change when they are packaged.
- RestrictionToSynchronizedIntervalsPartVIII, named as the consumer, is a filed target only; I checked its filed text, which cites §§21(e), 22(b), 24(d) and 25 of this part, and nothing more.
- The T2 routes name the steps of the collection's proofs; I compared statements and names with the library, not the proofs step by step, and built nothing.
- The file of the Lean core library given for `Nat.mod_eq_of_lt` (Init/Data/Nat/Div/Basic.lean) was not opened; the name is the core library's.

## Questions for the author

- none

## Source issues

- none

## For the human reviewers

- Licence: the three sources are machine-written, unrefereed texts of the repository openai/math (Apache-2.0, copyright placeholder not filled in, per the filed text); `Suggested.lean` declares nothing, so no formalisation is reused.
- Arrangement: sections 1.1–5.25 correspond one to one, in import order, to the 30 files of the library's Rebase folder, as the filed text of board issue 42333 fixes them; reported as a fact, not raised as a finding.
- Suppliers: seven of the eleven supplier roadmaps exist only as accepted designs on the board; the earlier repair left their availability to a human, and this pass does not raise it again.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c32419f3211483a5b0a2fdc95841a2c008c485b4", "job": "RT-RestrictionToSynchronizedIntervalsPartVII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x72"} -->
